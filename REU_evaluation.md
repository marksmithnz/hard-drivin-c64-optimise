# Hard Drivin' (C64): can an REU (MOS 8726 REC) help?

This follows on from `HardDrivin_notes.md` and uses its profile. The figures below are worked out from the code in `harddrivin.asm`. They have **not** been measured: VICE is not installed on this machine, so nothing was run.

## The short answer
- **Yes, but only for one job.** The REC is a DMA engine. It copies at 1 byte per cycle, or fills from a fixed address, while the CPU waits. It cannot work at the same time as the CPU, and it cannot do maths, edge stepping or scanline logic.
- **Best fit: rebuilding the backdrop each frame** (sky clear, rotating horizon, dithered ground). This costs about **27,000 cycles per frame on the CPU** and would cost about **4,500-5,000 with DMA**.
  - Light scene: roughly **5.0 → 5.6 fps (+13%)**.
  - Heavy scene: roughly **2.0 → 2.1 fps (+5%)**.
- **Polygon spans gain almost nothing.** A horizontal line in a VIC bitmap has its bytes 8 apart. The REC only steps by +1 or 0, so it cannot draw a span. Even a block-fill scheme would gain only about 2-4% for a large rewrite of the rasteriser.
- **Second use: spare RAM.** The game is short of memory: it keeps data in the hidden columns of the bitmap (see below). Moving code that never runs during a race into the REU would free RAM for the table-based speed-ups the first notes could not fit, such as the quarter-square multiply (~2%) and the inlined edge steppers (~2.5%).
- The heavy scenes are slow because of CPU work per scanline and per face. That is about 70% of the frame, and the REU cannot help with it. With the REU work *and* the CPU rewrites from the first notes, the heavy scene would reach about 2.3-2.5 fps, not 5.

## What the REC can and cannot do
| Feature | Relevance here |
|---|---|
| C64↔REU transfer, 1 cycle/byte (about 0.98 MB/s on PAL) | Copying is 5-15× faster than the CPU's 5-15 cycles/byte |
| Fixed REU address (`$DF0A` bit 7) | A fill: one byte in the REU written over a C64 range |
| Fixed C64 address (`$DF0A` bit 6) | Not useful here |
| C64→C64 copy (stash then fetch) | 2 cycles/byte, still about 4× faster than `LDA/STA` |
| Address steps of +1 or 0 only | **Cannot step by 8.** A row of pixels in a bitmap is 8 bytes apart per cell, so no scanline spans |
| CPU stops during DMA | No parallel work. The gain is only bytes/cycle |
| Autoload (`$DF01` bit 5) | Registers reload after each transfer, so repeat transfers need just 2-3 register writes |
| Waits for VIC badlines and sprite DMA | About 5-8% overhead inside the display area |

## Where the backdrop time goes
`draw_backdrop` ($ABF7) runs every frame and rebuilds the whole 3D window in the back buffer. The window is 15 character rows × 32 columns (cols 4-35). Each row is a **contiguous 256-byte strip**: buffer 0 starts at `$4020 + row*320`, buffer 1 at `$6020 + row*320`.

| Part | Code | How it's done now | CPU cost/frame |
|---|---|---|---|
| Sky, rows 0-4 | `L_B415` speedcode with an RTS planted at `$B610`, called 8 times (X = line 0-7) with A = 0 | 1,280 bytes via `STA abs,X` at 5 cycles each | about 6,900 |
| Horizon, rows 5-7 | `copy_horizon_buf0` ($7400) / `_buf1` ($770F), 8 calls | 768 bytes via `LDY abs / LDA ($90),Y / STA abs,X`, about 14 cycles each | about 11,000 |
| Ground, rows 8-14 | `L_B742` speedcode with an RTS at `$BA0C`, 8 calls, alternating `$036A`/`$036C` | 1,792 bytes at 5 cycles each | about 9,700 |
| **Total** | | 3,840 bytes | **about 27,600** |

At about 197k cycles per frame in the light scene, that is about 14% of the frame. That fits the "Backdrop, dashboard, fills" share of 21% in the earlier profile.

### The horizon suits DMA well
- The source is 3 pages from `($05BF/$05C0)` (set to `$FC28` at race start), one page per character row.
- Each page is already in **bitmap cell order**: byte = column*8 + line, and the column tables `D_A65C/A67C/A69C` hold `col*8`.
- Turning only rotates which column comes first. `L_0600` fills `D_A6BC..` with `(col - heading/8) & 31`.
- So the horizon is a 256-byte strip rotated in 8-byte steps. Keep each page **twice in a row** in the REU (512 bytes). Then each row is **one 256-byte fetch** from `REU_base + 8*k`. That is 3 transfers in place of about 11,000 cycles of CPU work.

### The REU version
| Part | Transfers | Method |
|---|---|---|
| Sky rows 0-4 | 5 × 256 | Fixed REU address pointing at one `$00` byte |
| Horizon rows 5-7 | 3 × 256 | Fetch from the doubled pages at offset 8k |
| Ground rows 8-14 | 7 × 256 | Fetch from a 256-byte `a,b,a,b…` pattern (lines alternate, and 8 is even, so the pattern stays in step across cells). There are only 8 ground phases (`$05E2 & 7` → `D_B2DB/D_B2E3`), so build all 8 at race start (2 KB of REU) |

**Cost:** 3,840 cycles of DMA, plus about 300 for badline stalls, plus 15 setups of about 25-30 cycles each. That is about **4,500-5,000 cycles**.

**Why it needs 15 transfers:** the bytes between rows (cols 36-39 and 0-3) are **not blank**. The game stores code and data there; for example `$4128-$415F` holds real bytes. One transfer over several rows would overwrite them.

`draw_backdrop` already sets `$01 = $35`, so I/O, and with it the REC registers at `$DF00`, is already visible. There is no banking cost.

## Polygon spans: why the REU doesn't help much
- **Spans run across the screen, but the REC can only step by +1.** The span loop ($0F14) writes one scanline at a time, and those bytes sit 8 apart. Only a block that is contiguous *in memory* can be DMA'd: a run of whole cells across all 8 lines of one character row.
- **Block fills only replace the cheap part.** You could split each face into, per character row, the block of cells it covers completely (DMA'd from a dither pattern) plus a CPU fill per line for the leftover bytes. But the middle fill is already cheap: about 5 cycles/byte plus about 70 cycles of RTS-plant/JSR overhead per line. Most of the 63% the profile gives to the span loop, steppers and setup is per-line logic that would still be needed. Block fills also need the edges buffered for 8 lines first (two passes).
- **The edges that matter most are the worst case.** Road edges near the horizon are almost flat, so the inner blocks are small.
- **Estimate: 2-4% in the heavy scene for a major rewrite.** Not worth it before the cheaper items.
- **Edge setup has no division to offload.** `setup_right_edge`/`setup_left_edge` normalise with shifts, then hand over to Bresenham-style steppers.

## The REU as spare RAM
The game is short of RAM. Code and data sit in the invisible bitmap columns, and the first notes could not find 1 KB for a multiply table. With an REU, code that never runs during a race (title screen, menus, track select, end-of-race and attract code, the other track's data) can be swapped out and fetched back at about 1 ms per KB. The freed RAM would allow:
- **Quarter-square multiply tables** for `mul8x16` ($A91B): about 2%.
- **Inlined or specialised edge steppers** (item 5 in the first notes): about 2.5%. That item needed room for many variants.
- **A second copy of the fill speedcode with pre-planted end points**, if more variants turn out to be useful.

Finding what is safe to swap out needs the non-race code mapped. Most of it is still unlabelled (`L_xxxx`/`D_xxxx`) in the listing.

## Things to watch for
1. **Raster interrupts.** The CPU cannot take an IRQ during DMA, so a 256-byte transfer delays it by up to about 4 raster lines. The game splits the screen at the top and above the dashboard (`$D012` values up to `$B8`). Before each transfer, read `$D012` and wait, or split the transfer, if a split is less than about 5 lines away. Otherwise the dashboard split will jitter.
2. **Hardware.** This needs a 1700/1764/1750 or a clone: Ultimate 64, 1541 Ultimate II, Turbo Chameleon, or VICE with `-reu`. Ground patterns and horizon pages need under 4 KB of REU, so even a 128 KB unit is enough. The game uses nothing at `$DF00`, so there is no conflict. If no REU is found at start, keep the original code path.
3. **The 10 fps cap** ($0AD7, 5 ticks) is far above any of these frame rates, so it doesn't limit anything here.
4. **Frame-tied physics** (flagged in the first notes): a faster frame rate may also change how the car handles.

## Suggested order
| Step | Gain | Effort |
|---|---|---|
| REU horizon copy (3 fetches) | ~11k cycles/frame | Low: replaces the two `copy_horizon_buf*` calls and their 8 call sites |
| REU sky and ground fills | ~12k cycles/frame | Low: replaces the speedcode calls in `draw_backdrop_buf0/1` |
| REU overlays to free RAM, then table multiply and inlined steppers | ~4-5% | Medium to high: first map the non-race code |
| Cell-block DMA for polygon faces | ~2-4% | High: rewrites the rasteriser |

The first two steps make a self-contained patch, similar in size to `fastfill_patch.mon`. Testing it needs VICE with an REU enabled (`x64sc -reu -reusize 512`) and frame timing from the same saved states the first analysis used.
