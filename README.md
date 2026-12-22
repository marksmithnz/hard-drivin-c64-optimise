This is just been done for fun so all the binaries and source on here not owned by myself in the slightest, I just wanted to see what Claude can do.

So this is a test to see what Claude can do with a bit of prompting.
The old C64 game "Hard Drivin" was basically awful!  A true horror show.

Why they thought that the Commodore 64 with it's 0.9Mhz CPU could run anything like what the arcade machine with its multi-proccessor setup I have no idea!
I think the arcade version had something like 5 CPUs and DSPs all running at a waaaaayyyyyyy higher clockspeed.

So anyway ... in the builds section you will see :

- harddrivin_clean.prg - this one had a cracker intro removed from it is all.

- harddrivin_clean_fps.prg - clean version with a FPS counter

- harddrivin_fastfill.prg - with the fastfill routing added

- harddrivin_fastfill_fps.prg - fastfill with fps counter

- harddrivin_reu_fastfill_fps.prg - fastfill with REU functions added to speed up a few things and allow code to be swapped out

- harddrivin_reu_smooth.prg - Has the janky controls smoothed out, is actually now a playable game .. sort of!

- harddrivin_c128_2mhz.prg - If you have a C128 or a system that uses $D030 to switch speeds give this a go

- harddrivin_realtime.prg - RUN THIS ONE.  Everything above, plus a faster polygon filler, and the bridge jump and loop now run in real time.  Works on a C64 or a C128


You will need a REU now, 512K+ (for the last four)

If using vice run it with (joystick in port 1) :

    x64sc.exe -reu -reusize 2048 -autostart harddrivin_realtime.prg

or as a C128, which is faster :

    x128.exe -go64 -40col -reu -reusize 2048 -autostart harddrivin_realtime.prg

It takes about 8 seconds to set up its REU tables before the game starts.

This was a fun afternoon of just poking Claude to make changes and tell me how things were strung together in the code.

## How much faster is it?

Parked on the stunt track start line, timed for a minute in VICE (not tested on real hardware) :

| Build | C64 | C128 |
| --- | --- | --- |
| harddrivin_clean_fps | 2.67 fps | not run |
| harddrivin_fastfill_fps | 2.73 fps | not run |
| harddrivin_reu_fastfill_fps | 3.21 fps | not run |
| harddrivin_reu_smooth | 3.20 fps | 3.19 fps |
| harddrivin_c128_2mhz | 3.10 fps | 4.35 fps |
| harddrivin_realtime | 3.44 fps | 4.51 fps |

[CHANGES.md](CHANGES.md) covers what was changed, why, and what difference each change made.

## Driving the stunts

- Bridge : be near full speed when you land, or you crash.
- Loop : enter slightly left of centre, then steer right to stay on the track.

## Building it yourself

You need :

- Python 3.8 or later
- [cc65](https://cc65.github.io/) (for ca65 and ld65)
- [Exomizer](https://github.com/bitshifters/exomizer) 2.0.9 (there is a Windows exe in its exomizer2/win32 folder)

Then, from this folder :

    python tools/build.py               builds every version into build-output
    python tools/build.py realtime      builds just that one
    python tools/build.py --check       builds, then compares with the builds folder

If the tools are not on your PATH, add `--cc65 <folder>` and `--exomizer <path to exomizer.exe>`.

It starts from builds/harddrivin_clean.prg, so keep that file.  With the versions above, --check should say every file is identical.  Other versions of cc65 or Exomizer may give files that differ, and have not been tried.

## What is where

| Path | What it is |
| --- | --- |
| CHANGES.md | What changed and why, with measurements and a memory map |
| builds | The games, ready to run |
| src | Source for the REU and smooth driving builds |
| src/c128 | Source for the 2 MHz build |
| src/realtime | Source for the latest build |
| tools/build.py | The build script |
| tools/depth_table.bin | A table the game makes at race start, needed by the build |
| harddrivin.asm | Disassembly of the original game |
| HardDrivin_notes.md, 3D_optimisations.md, REU_evaluation.md | Early analysis, from before most of the changes were made |
