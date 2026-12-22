# Hard Drivin' (C64): speeding up the 3D code on a stock PAL C64 with a 2 MB REU

Target: an original PAL C64 (6510 at 0.985 MHz) with a 2 MB REU. There is no accelerator, so every gain comes from fewer cycles.

The cycle counts below are worked out from the listing. They have **not** been measured: VICE is not installed here. Percentages are of the heavy scene from `HardDrivin_notes.md` (about 493,000 cycles per frame, about 450 scanline spans) unless marked otherwise.

## Summary
| # | Change | Where | Est. saving (heavy) | Same picture? | Effort |
|---|---|---|---|---|---|
| 1 | Edge steppers: one step per scanline, not one per sub-pixel | `step_left_a/b`, `step_right_a/b` | **5-10%** (to be measured) | Yes, exactly | Medium to high |
| 2 | Look up `signed_scale` calls that use the constant 12 in a table | `transform_world` $31D4 | ~3% (light scene ~7%) | Yes, exactly | **Low** |
| 3 | Quarter-square multiply in place of `mul8x16` | $A91B, used by `signed_scale`/`perspective_scale` | ~1.5% (light ~4%) | Yes, exactly | Low |
| 4 | Work out each vertex's screen position once per object | `project_x_*`, `project_y`, `setup_*_edge`, `next_*_segment`, `setup_clip_points` | 3-5% | Yes | Medium |
| 5 | Fast path for column crossings away from the screen edges | all 8 steppers | 1.5-3% | Yes | Low |
| 6 | Reuse the edge setup of edges that two faces share | `setup_*_edge` | 1-2% | Yes | Medium |
| — | Span loop changes from the first notes (row-pointer cache and others) | $0F14 | ~8-10% | Yes | Medium |

**Overall:** together these come to roughly **20-30%** in the heavy scene, about 2.0 → 2.5-2.7 fps. The light scene gains more from 2 and 3, because transforms are a larger share of a light frame.

**What the REU is for:** it doesn't speed any of this up directly. It holds about 4-6 KB of code that never runs during a race, which frees RAM for the new tables and code (see the last section).

---

## 1. Edge steppers: one step per scanline, not one per sub-pixel (largest gain)

### The problem
Edges are traced Bresenham-style. Each byte column has 8 sub-pixel positions (`left_mask`/`right_mask` hold a single bit), so one multicolour pixel is 2 positions.

- **Steep edges** (`step_left_c/d`, `step_right_c/d`) already run once per scanline. They cost about 30 cycles a line, plus the cost of crossing a column.
- **Shallow edges** (`step_left_a/b`, `step_right_a/b`) **loop once per sub-pixel** until the error term overflows. Each pass round the loop, e.g. `step_left_b` $15D3, is:
  ```
  ldx $EF / bne / dec $EF        ; segment length counter, tested every sub-pixel
  asl left_mask / bcc            ; next sub-pixel
  clc / adc $F4 / sta $CF        ; error += dy
  bcs / cmp $D8 / bcc            ; not yet a new line?
  lda $CF / jmp step_left_b      ; round again
  ```
  That is about **41 cycles per sub-pixel**, plus about 60 more each time it crosses a byte column. A road edge near the horizon that moves 20 bytes in 5 lines takes 160 passes, about 6,500 cycles for 5 scanlines. Shallow edges are common: the road edges, the horizon and the faces of distant objects.

### The fix: run-slice stepping, exact for the given dx/dy
In the shallow case the error starts at `e < D` (D = `$D8`, the normalised dx; d = `$F4`, the normalised dy). The loop takes k steps, where k is the first value with `e + k·d ≥ D`, and then `e ← e + k·d − D`.

Let `Q = D div d` and `rem = D mod d`. From the second scanline on, k is always Q or Q+1, and a single comparison decides which:
```
if e < rem :  k = Q+1 ;  e = e + d - rem
else       :  k = Q   ;  e = e - rem
```
This gives the **same k and the same e as the current loop on every line**. The 8-bit carry case (`bcs`) in the current code only fires when the sum is ≥ 256 > D, so it doesn't break this. The steps for each line:
- **First line of an edge**, where e = D/2 (`lsr` at $111D): use the current loop once.
- **Every later line:** do the comparison above, then add k to a 16-bit sub-pixel position `X = col*8 + bit`.
- Work out `mask = MASKTAB[X & 7]` and `col = X >> 3`.
- **Only if col changed:** recompute the column-dependent state from tables, not by stepping 3 bytes and 8 bytes at a time:
  - `$C8/$C9` (bitmap pointer) = `ROWBASE[row] + col*8`
  - `$DC` / `$DA` (speedcode pointer) = `SPDROW[row] + col*3`
  - the clipping opcode patches, from a small table indexed by col
- **Segment counter:** `$EF -= k`. If it would reach zero inside this line, use the old loop for that one line, so `next_left_segment` is reached at exactly the same pixel as now.

**Per-edge setup:** one 8-bit by 8-bit division for Q and rem, once per edge.
- Shift-subtract division on the CPU: about 100-150 cycles.
- Or a 64K-entry (Q, rem) table in the REU, 128 KB. Fetching 2 bytes costs about 40-45 cycles including the `$01` switch, because `draw_object` runs with `$01 = $00`.

**Cost per line:** about 70-90 cycles whatever the slope. Today it is 41 cycles × steps + about 60 per column crossed. This is a win whenever a line takes more than 2 steps.

**Measure before building:** in VICE, count per frame how often `$15DA`, `$1678` and `$12DD` run, the entry points of the shallow-edge loops, against the number of spans. That tells you how much of the 21% stepper share is shallow-edge looping, and so whether this saves 5% or nearer 10%.

## 2. Look up `signed_scale` calls with the constant 12 (easiest gain)

`transform_world` ($319F) handles up to 8 road segments, with 4 points each. For every point it calls `signed_scale` twice:
- once with the point's x (`$0482/$0483,x` …)
- once with **the constant 12** (`lda #$0C / sta $92 / lda #$00 / sta $93`, at $3209, $3249, $3289, $32C1)

The result of the constant-12 call depends only on:
- the depth index Y (`$0484,x`, `$0488,x`, `$048C,x`, `$0490,x`)
- the flag `$047C`, which is either 0 or taken from `$0485,x & $80`

**So half of all `signed_scale` calls compute a function of 512 possible inputs.** Each call costs about 600 cycles: two `mul8x16` calls of about 250 cycles each, plus setup. Replace each one with a table lookup:
```
ldy $0484,x
lda T12A_LO,y : sta $036F        ; $047C = 0 table
lda T12A_HI,y : sta $03EF        ; result is always positive, so $05E1 = 0
```
Use `T12B_*` for the third and fourth points, where `$047C` is taken from `$0485,x`.

- **Tables:** 4 × 256 bytes. Build them at race start by calling the original `signed_scale` for Y = 0-255 with each flag value. That is 512 calls, under 0.4 s, once per race.
- **Watch out for one side effect:** `draw_object` reads `$50` at `$0C1A` (`lda $50 / and #$3F / sta $38`). That is the scale left behind by the **last** `signed_scale` call, which is a constant-12 call. After the last lookup, set `$50/$51` with `lda D_736E,y / sta $50 / lda D_73AE,y / sta $51`. The flag is set for that call, so these are the tables it would have used.
- **Saving:** about 2,400 cycles per visible segment, so about 10,000-19,000 per frame.

## 3. Quarter-square multiply in place of `mul8x16`

`mul8x16` ($A91B) is a fully unrolled shift-and-add: 16-bit `$54/55` × 8-bit `$56`, about 250 cycles. Two kinds of call remain after item 2:
- In `signed_scale`, a 16×8 multiply. As two 8×8 quarter-square multiplies plus an add, it costs about 90-100 cycles.
- In `perspective_scale`, the call has `$55 = 0`, so it is really 8×8. A quarter-square multiply costs about 40 cycles.

The standard method:
```
; product of A and Y (both unsigned 8-bit), with f(n) = floor(n*n/4)
        sta sm1+1 : sta sm2+1        ; tables indexed by a+y
        eor #$FF  : sta sm3+1 : sta sm4+1
        sec
sm1:    lda SQR_LO,y     ; f(a+y)
sm3:    sbc NSQ_LO,y     ; f(a-y), offset table
        sta prod_lo
sm2:    lda SQR_HI,y
sm4:    sbc NSQ_HI,y
        sta prod_hi
```
- **Tables:** 2 KB, page-aligned.
- **Saving per remaining call:** about 300 cycles in `signed_scale`. With 4 calls per segment, that is 7,000-10,000 cycles per frame.

The first notes estimated about 2% for this alone. Their estimate assumed all 8 calls were still made. After item 2 the saving is smaller, but the two together make transforms about 4× cheaper.

## 4. Work out each vertex's screen position once per object

Vertex offsets are stored **sign-magnitude** (bit 7 of `$03EE,x` / `$03EF,x` is the sign). Each use of a vertex:
- branches on the sign, then adds the offset to the object origin `$40/$41`, `$42/$43`
- in `project_x_*` and `project_y`, turns the result into a byte column with `clc / rol×5 … lsr×3 / ora`, then sets the clipping switches

The **same vertex is resolved again and again**:
- in `setup_clip_points` ($193A)
- in `draw_face` ($0E85-$0F08): for x, then again for `$F0`, then for y and `$F1`
- in `setup_*_edge`, which rebuilds dx/dy with a 4-way sign case (the `L_100A`/`L_102D`/`L_1043` and `L_1077`… blocks)
- in `next_*_segment` ($1857/$18E1), which repeats all of the `draw_face` work
- once more in every face that shares the vertex

**The fix:** at the end of the vertex loop in `draw_object` ($0C5F-$0D9D), store each vertex **once** in two's complement, already added to the origin:
- 16-bit screen x and y
- `col` (x>>3), `char_row` (y>>3), the mask index (x&7) and the line within the cell (y&7)

Then:
- `project_*` become 2-3 loads from tables indexed by vertex.
- dx and dy become plain 16-bit subtractions with a sign test.
- `$F0/$F1` and the clipping switches come straight from the stored fields.
- `setup_clip_points` becomes a compare of stored values.

**Saving:** about 25-35 cycles per vertex access, with roughly 4-6 accesses per vertex per face, out of the "edge and face setup" share of 17%. **Cost:** the vertex arrays (about 64 vertices × 8 bytes = 512 bytes) and a rewrite of the routines above.

## 5. Fast path for column crossings away from the screen edges

Every time a stepper moves into a new byte column (e.g. `step_left_c` $1729-$178B), it reruns all the clipping logic:
- it patches `span_left_edge` (left/right ordering)
- it patches `L_0F42`, `L_0F72` and `L_0F8F` (left clip)
- it sets `left_fill_offset` and moves `$DC` by 3

These patches only change when the column **comes in from off-screen** (col `$FF`/`$20`) or **goes off it**. For a column 1-30 that was already on-screen, all that is needed is:
```
inc left_col
ldx left_col
cpx #$1F : bcs slow_path       ; unsigned compare: handles both edges and negatives
lda #$00 : sta left_fill_offset
lda $DC : adc #$03 : sta $DC : bcc + : inc $DD     ; carry is already clear after bcs
+  (right/left order check, if still needed here)
jmp after_left_step
```
That saves about 20-25 cycles on each of an estimated 500-1,000 crossings per frame. The same change applies to all 8 steppers. Item 1 makes this partly redundant, but it is a cheap first step to try on its own.

## 6. Reuse the edge setup of shared edges

Track strips and object faces share edges, and `setup_right_edge`/`setup_left_edge` work out the same edge for each face that uses it: dx/dy, the normalising shift loop at `L_10F9`, the stepper choice and the start error. A small cache, keyed by the vertex pair within the current object and cleared per object, could store the normalised values. Faces are filled top to bottom with left and right swapped, so only direction-independent values can be cached. Worth 1-2%; do it after item 4, which makes the cache key cheap.

---

## Things checked and left alone
- **Per-object vertex transform** ($0C5F-$0D9D) is already table-driven: it reads scaled values through `($52),y`/`($54),y` and a 64×64 fine-correction table through `($90),y`. Only its overhead could be trimmed (`php/plp`, `tya/pha/pla` round each coordinate), worth about 1%.
- **Edge setup does no division.** It shifts dx and dy right until both fit in 8 bits, then hands over to the steppers. Item 1 adds one small division per edge, which pays for itself after a few scanlines.
- **The 10 fps frame cap** and the physics tied to frame rate (see the first notes) still apply.

## Where the RAM comes from: the 2 MB REU
The new code and tables need about **4-6 KB**:
- quarter-square tables: 2 KB
- constant-12 tables: 1 KB
- vertex cache: 0.5 KB
- column and pointer tables: about 0.5 KB
- new stepper code: about 1-1.5 KB

The game has no free RAM. It even keeps data in the hidden bitmap columns (see `REU_evaluation.md`).

The listing has about **33 KB of code that never ran in the traced race**. The large blocks are at `$3AD9` (about 14.6 KB), `$7AA6` (about 9 KB), `$C06F` (about 2.5 KB) and `$2482` (about 1.4 KB). These sizes are rough: they come from address gaps and may include data tables.

**Caution:** "never ran in the trace" does not mean safe to move. Some of it will be crash and replay, checkpoint, end-of-race or other-track code. Before moving a block, trace a full session that covers:
- a crash and its instant replay
- passing a checkpoint
- running out of time
- finishing a lap
- both tracks
- the high-score screen

Then:
1. At race start, stash the chosen blocks in the REU.
2. Overwrite them with the new tables and code.
3. Before calling any of the moved code, fetch it back, at about 1 ms per KB.

The REU can also hold the 128 KB division table from item 1, and the backdrop data from `REU_evaluation.md`.

## Suggested order
1. **Item 2** (constant-12 table): small, exact, and easy to check by comparing frames.
2. **Item 3** (quarter-square multiply), once RAM has been freed via the REU.
3. **Measure** how often the shallow-edge loops run, to decide on item 1.
4. **Item 5**, then **item 1**, the largest gain.
5. **Item 4**, then **item 6**, together with the span loop work from the first notes.

Check each step the way the first notes did: render one frame from saved states before and after the change, and compare the bitmaps. Every item here is meant to give the identical picture.
