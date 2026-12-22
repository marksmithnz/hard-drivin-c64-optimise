# Hard Drivin’ C64: what was changed and why

Dec 23, 2026

## Summary

Parked on the same start line, the game went from 2.67 fps to 3.44 fps on a C64 with an REU (+29%), and to 4.51 fps on a C128 (+69%). The bigger change is in how it plays: steering, car speed, the jump and the loop now follow real time, not the frame rate.

The work went through seven stages, each kept as its own build:

1. Remove the cracker intro
2. Tidy the polygon fill loop (“fastfill”)
3. Add an on-screen frame rate counter
4. Use an REU for the backdrop and the 3D scaling
5. Put steering and speed on a real clock, and allow 20 seconds off-road
6. Use the C128’s 2 MHz mode in the screen border, and raise the frame limit to 20 fps
7. Rewrite the polygon filler, and put the bridge jump and loop on the clock

## Why the original struggles

The original draws about 2 to 5 frames a second, and nearly everything in it advances once per drawn frame. That one design choice causes both problems: it is slow, and it handles badly.

- **Slow drawing.** Solid faces are filled one screen line at a time by a CPU running at about 1 MHz. In a heavy scene, filling and edge-tracing take over 60% of a frame that costs about 493,000 cycles.
- **Janky steering.** The joystick was only looked at once per drawn frame. At 2 to 5 fps, quick taps were missed and the wheel moved in coarse jumps.
- **Speed tied to frame rate.** The car moved a fixed distance per frame, so it slowed down whenever the scene got busy. Making the drawing faster would also have made the car faster.

This is why the work alternated between making frames cheaper and moving the game onto a real clock. Neither would have been enough alone.

## What changed, and why

### 1. Clean start

**Why:** the only copy was a cracked release with an intro and several layers of packing. That got in the way of both playing and testing.

**Change:** the game was unpacked, the intro removed, and the result repacked with Exomizer.

**Difference:** it starts at the game’s own title screen. Speed is unchanged, so this build is the baseline for every comparison here.

### 2. Fastfill

**Why:** the span loop runs once for every line of every polygon, about 450 times in a heavy frame. Even a few wasted cycles there add up.

**Change:** a pointless save and restore around the fill call was removed, along with a redundant `AND` and `CLC`. The dither pattern swap was also shortened.

**Difference:** about 2% faster, with an identical picture. It is a small gain at no cost.

### 3. Frame rate counter

**Why:** without a number on screen, nobody could tell whether a change had helped.

**Change:** a small counter was added to the dashboard. It shows tenths below 10 fps and whole numbers from 10 up.

**Difference:** no speed gain, but it showed the game reaching the 10 fps limit later on, which led to that limit being raised.

### 4. REU support

An REU cannot draw polygons. It is very good at copying blocks of memory, at one byte per cycle, and at holding large tables. Both suited this game.

- **Backdrop.** Sky, mountains and ground are redrawn every frame. The CPU took about 27,000 cycles to do it. Now 15 block copies do the job, at an estimated 5,000 cycles.
- **3D scaling.** Placing the road needs many slow multiplications. The answers are now worked out once at start-up and looked up from the REU.

**Difference:** about 46,000 cycles saved per frame. Because the saving is nearly fixed, light scenes gain most: 13% to 59% across ten saved scenes, 19% overall. This was the largest single gain on a C64.

**Cost:** the game now needs an REU of 512 KB or more, and takes about 8 seconds to build its tables at start-up.

### 5. Smooth driving

**Why:** the steering was janky in the original and no better after the speed-ups. More frames alone did not fix it.

**Change:**

- The joystick is read 50 times a second, so short taps count even when the picture is slow.
- The wheel moves at a steady rate, taking half a second from centre to full lock, and centres itself when released.
- Car speed, traffic and acceleration follow elapsed time. Fractions are carried over between frames so nothing is lost to rounding.
- The time allowed off-road is 20 real seconds, to give a fair chance of getting back on.

**Difference:** no change to the frame rate, but the largest change to how the game plays. The car covers the same ground in the same time whether the scene is busy or empty.

**Limit:** below 2.5 fps the game slows down instead of making very large jumps.

### 6. C128 2 MHz mode and the 20 fps limit

**Why:** a C128 can run at 2 MHz in C64 mode, using register `$D030`. The video chip cannot draw a proper picture at that speed, but it has nothing to draw in the top and bottom borders.

**Change:** the game switches to 2 MHz below the picture and back to 1 MHz above it, covering about a third of each screen refresh. It stays at 1 MHz for menus and REU transfers. The frame limit was raised from 10 to an average of 20 fps.

**Difference:** 36% more frames than the previous build on the same C128 (3.19 to 4.35 fps). An ordinary C64 ignores the switch, so one file serves both machines.

### 7. New polygon filler and real-time stunts

**Why the filler:** the loop reloaded its screen pointers on every line, although they only change when an edge crosses into a new character cell.

**Change:** the span loop was rewritten to keep those pointers and refresh them only when needed. The edge blending was shortened too.

**Difference:** about 7% less time per frame, and 6% to 9% in busy scenes, with an identical picture.

**Why the stunts:** the bridge jump and the loop still moved a fixed step per frame, so they were the last part of driving tied to the frame rate. They also had to stay capped at 10 fps.

**Change:** the climb, the fall and the loop now follow elapsed time, and the cap is gone.

**Difference:** the loop takes about 9 seconds whether it is drawn at 2.5 or 6 fps. The jump matches the original’s pacing to about 0.2 seconds at normal speeds.

## Measured results

Each build was timed for 60 seconds of game time, with the car parked on the stunt track start line.

| Build | C64 (fps) | C128 (fps) | C64 change from original |
| --- | --- | --- | --- |
| Original, intro removed | 2.67 | not run | baseline |
| Fastfill | 2.73 | not run | +2% |
| REU | 3.21 | not run | +20% |
| Smooth driving | 3.20 | 3.19 | +20% |
| C128 2 MHz | 3.10 | 4.35 | +16% |
| Real-time stunts | 3.44 | 4.51 | +29% |

The start line is a fairly heavy scene, and open road runs faster: the C128 2 MHz build reached 12.5 fps. Passing traffic differs between runs, so differences of 0.1 fps or so mean little. That may be all there is to the small dip in the C128 row on a C64.

**How it was checked**

- All testing was in the VICE emulator (PAL). Nothing has been run on real hardware.
- For the filler, 16 saved scenes were drawn with the old and new code. The pictures matched exactly.
- The bridge and the loop were driven on both the C64 and the C128.
- On the C128, about 47,800 REU transfers were watched. None happened at 2 MHz.
- A second race after time ran out was checked on the C128, but not on a C64 with the final build.

## Builds and how to run them

`harddrivin_realtime.prg` is the one to play, on either machine. The others are kept so each step can be compared.

| File in `builds` | Adds | Needs REU |
| --- | --- | --- |
| `harddrivin_clean.prg` | Intro removed | No |
| `harddrivin_clean_fps.prg` | Frame rate counter | No |
| `harddrivin_fastfill.prg` | Fastfill | No |
| `harddrivin_fastfill_fps.prg` | Fastfill and counter | No |
| `harddrivin_reu_fastfill_fps.prg` | REU backdrop and scaling | Yes |
| `harddrivin_reu_smooth.prg` | Real-time driving, 20 seconds off-road | Yes |
| `harddrivin_c128_2mhz.prg` | 2 MHz border mode, 20 fps limit | Yes |
| `harddrivin_realtime.prg` | New filler, real-time jump and loop | Yes |

The smooth build has a small flaw: stray dots by the dashboard clock’s colon. Later builds fix it.

Plug the joystick into port 1, then start VICE with one of these:

```
x64sc -reu -reusize 2048 -autostart harddrivin_realtime.prg
x128 -go64 -40col -reu -reusize 2048 -autostart harddrivin_realtime.prg
```

**Driving the stunts** (the original game’s rules, left unchanged)

- **Bridge:** be near full speed when you land, or you crash.
- **Loop:** enter slightly left of centre, then steer right to stay on the track. Going round hands-off throws you off the side.

## Technical reference

The game has almost no free memory, so new code sits in space that earlier changes freed. The driving code, for example, is copied from the REU each frame into the area the old mountain-drawing code used.

**Source files** (final versions in `src\realtime`)

| File | Contains |
| --- | --- |
| `span.s` | Polygon span loop |
| `drive.s` | Steering, speed, stunts, off-road timer, 2 MHz switching |
| `reu_game.s` | Backdrop copies and table-based scaling |
| `reu_boot.s` | REU check, table building, start-up |

**Where the code lives in the final build**

| C64 address | Use |
| --- | --- |
| `$0F14-$0FD4` | Span loop |
| `$02A8-$02FF` | 2 MHz on and off |
| `$5F58-$5F7F` | Loader for the driving code |
| `$7410-$771F` | Driving code, copied in each frame |
| `$ACDB-$AE54` | REU backdrop and scaling |
| `$AE55-$AE8D` | 50 Hz joystick reading and timers |

| REU location | Contents |
| --- | --- |
| Bank 0, `$0000-$09FF` | Blank, ground and mountain patterns |
| Bank 0, `$1010` | Driving code |
| Bank 0, `$1400-$17FF` | Table for scaling by 12 |
| Banks 2-3 | Scaling tables, fine part |
| Banks 4-7 | Scaling tables, main products |

**Timing values to adjust**, all in `drive.s`

| Name | Value | Effect |
| --- | --- | --- |
| `NOMINAL` | 12 | Overall pace, in 1/50 s per original frame. Lower is faster |
| `MAXDT` | 20 | Longest frame counted, in 1/50 s. Beyond it the game slows |
| `RATE` | `$2B` | How fast the wheel turns |
| `CENTRE` | `$30` | How fast the wheel centres itself |
| `LOOPSPEED` | 20 | Speed round the loop |

The `.s` files are ca65 source. Running python tools/build.py in the repository rebuilds every version, byte for byte the same as the released files. The README lists the tools it needs. It starts from the intro-free `.prg`.

## Known limits and ideas not done

Busy scenes are still slow. What remains is mostly tracing polygon edges, which neither the REU nor the 2 MHz mode removes.

- **Faster edge tracing.** Shallow edges are stepped a fraction of a pixel at a time. Stepping once per line is estimated to save 5% to 10%, and is the best remaining speed-up.
- **Wider loop entrance.** The original’s entry gate is narrow. It could be widened.
- **Frame counter position.** The first digit is slightly clipped. Moving it one column right would fix that.
- **Red computer cars.** Discussed, not built.
- **Turbo machines.** Ultimate 64, Turbo Chameleon and MEGA65 should gain far more than a C128. Detecting their speed modes has not been done or tested.
