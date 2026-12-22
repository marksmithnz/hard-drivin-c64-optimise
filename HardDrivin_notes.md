# Hard Drivin' (C64): engine notes and speed-up options

Files: `harddrivin.asm` (ca65 source, reassembles byte-identical to RAM $0600-$FFFF during a race) and `fastfill_patch.mon` (small VICE patch).

## The short answer
- The game renders about **2 to 5 frames per second** in the scenes measured. It caps itself at 10 fps (PAL).
- Most of the time goes on **filling solid faces one scanline at a time**: span loop, edge stepping and face setup.
- The code is better than it looks: it uses unrolled and self-modifying code. There is waste, but no single fix that doubles the speed.
- On stock hardware I estimate **10-15%** from careful rewrites that look the same. More needs a visual compromise or faster hardware.

## Where the time goes
Share of all cycles, measured in VICE (cycle-exact PAL) on the stunt track, first gear.

| Part | Light scene (~5 fps) | Heavy scene (~2 fps) | Third scene (~2.6 fps) |
|---|---|---|---|
| Span loop $0F14-$0FD4 | 10% | 25% | 22% |
| Edge steppers | 18% | 21% | 21% |
| Edge and face setup | 13% | 17% | 15% |
| Backdrop, dashboard, fills | 21% | 10% | 12% |
| 3D maths and clipping | 13% | 6% | 7% |
| Object and vertex handling | 6% | 7% | 8% |
| Raster interrupts | 7% | 7% | 7% |
| Waiting for raster | 5% | 2% | 3% |
| Other | 8% | 6% | 6% |

The heavy scene averages about 493,000 cycles per frame and 450 scanline spans per frame.

## How it works

### Main loop ($0A03)
Input and car state, backdrop, gearbox, steering, world transform ($319F), sorted object drawing ($2E14), wait until at least 5 ticks have passed ($0AD7), then flip $D018 ($0B13). The raster IRQ ($AFD2) handles the screen splits and counts ticks in $C0D6.

### Drawing a face ($0E7D)
1. Fetch vertices and project the left and right edges ($228A-$2408).
2. $0FD5 and $1158 compute edge slopes and pick one of 8 steppers (vector table at $1A3F: x-major or y-major, each direction).
3. $0F14 runs once per scanline: step both edges, then draw left partial byte, right partial byte and middle.

### The fill trick
$B415-$C0D4 is unrolled `STA abs,X` code, one 102-byte row (34 stores) per character row, one set per display buffer. To fill a span the game writes `RTS` at the right end, `JSR`s in at the left end, then restores the `STA`. That costs 5 cycles per byte, which is about as fast as the 6510 can do it. The operands of those stores double as the screen address table ($DA/$DC point at them).

### Variables used by the span loop
| Address | Meaning |
|---|---|
| $99 / $9A | two dither bytes, swapped each line |
| $9D / $9C | left / right byte column |
| $9E | character row (0-14) |
| $57 / $EA | left / right pixel mask |
| $97 / $96 | left / right offset into the fill row |

## Waste found, and what to do about it
Savings are estimates for the heavy scene, except the first row.

| # | Change | Saving | Effort and risk |
|---|---|---|---|
| 1 | Remove a dead save/restore of X around the fill call, a redundant `AND` and `CLC`, and shorten the dither swap | **1.7-2.0% measured** | Done (patch) |
| 2 | Cache the row pointers: the loop reloads them on every line at $0F2A-$0F3D and rebuilds the end pointer at $0FB2-$0FC1, though they only change with column or character row | ~4% | Medium: every place that moves $DA/$DC must update the cache |
| 3 | Replace the shift-and-add multiply at $A91B with a table (quarter-square) multiply | ~2% | Medium: needs ~1 KB of free RAM, which I have not located |
| 4 | Flip buffers from the IRQ instead of busy-waiting at $CBC0 | ~2% | Medium: risk of tearing |
| 5 | Inline the edge steppers into the span loop (drops `JSR`/`RTS` and repeat loads) | ~2.5% | High: many variants |
| 6 | Unroll the loop into even and odd lines, and merge its two or three on/off switches | ~1.5% | Medium |

These overlap a little and add up to roughly 10-15%, about 2.0 to 2.3 fps in the heavy scene.

### Bigger gains, with a cost
- **Half vertical resolution** (compute every other line, copy or blank the other): perhaps 20% or more, with a visibly coarser picture. Not tried.
- **Smaller 3D window or shorter draw distance:** saves in proportion to what is dropped. Not tried.
- **Faster hardware** (Ultimate 64 turbo, SuperCPU): by far the largest gain for the least work, up to the 10 fps cap. Not tested.

**Check before chasing higher frame rates:** some state is advanced once per frame (for example $05D5 is added to $05D7 at $0A16). If the car physics works the same way, a faster renderer also makes the car respond faster. I have not verified either way.

## Using the patch
1. Start the game in VICE and wait for the title screen.
2. Open the monitor (Alt+H).
3. Type `playback "fastfill_patch.mon"` (use the full path if needed).

Tested by rendering one frame with and without it from five saved states: the visible picture was identical. One byte differed at $7FFF, outside the displayed bitmap. I also loaded the patch file at the title screen, started a race and drove for a few seconds without trouble. It has not been tested over a full lap, the speed track or on real hardware.

## Limits of this analysis
- The `.zip` held a cracked release with an intro and several layers of packing. The listing is of the unpacked game, not the file as distributed.
- Routine names and comments cover the render path. Much of the rest has only automatic labels (`L_xxxx` code, `D_xxxx` data), and names outside the hot paths are provisional.
- Code the game rewrites while running is shown as it was at the moment of the snapshot.
