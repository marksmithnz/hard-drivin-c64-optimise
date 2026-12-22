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

- harddrivin_reu_fastfill.prg - fastfill with REU functions added to speed up a few things and allow code to be swapped out

- harddrivin_reu_smooth.prg - RUN THIS ONE.  Has the janky controls smoothed out, is actually now a playable game .. sort of!

- harddrivin_c128_2mhz.prg - If you have a C128 or a system that uses $D030 to switch speeds give this a go


You will need a REU now, 512K+

If using vice run it with : 

x64sc.exe -reu -reusize 2048 -autostart harddrivin_reu_smooth.prg


This was a fun afternoon of just poking Claude to make changes and tell me how things were strung together in the code.
