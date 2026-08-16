# Velocity 2 SE (2026)

An early teenage attempt at a racing game as per
https://github.com/mattkimber/velocity_2_se_1998 but
this time mildly updated and extended with a 1:1 (ish) reimplementation in
C.

This probably makes most sense if you've already watched the video in which
the creation of this code happened (https://youtu.be/RStOmCkqrfs)

![Preview](repo/preview.png)

## caveat emptor

Neither version here is particularly "good". The aim here is to replicate
what a teenager in the UK in the mid 1990s would have been able to achieve,
i.e. with limited understanding of the tools and no recourse to the Internet,
meaning the only programming information available is what someone else has
ripped out and left in the hedges down by the canal.

Then make a C version following exactly the same logic. The video explains
it, honest. If nothing else, it explains why this code has been done quickly
and badly to the demands of a video production schedule.

I will not be accepting issues for "everything is static global variables",
"the code structure is terrible" or "why even is car_data?" at this time.

## Compiling/running

Whatever you run will require the support files from the `support_files`
directory. It is assumed you are using some variant of DOS as your operating
system. MS-DOS 6.x and FreeDOS have been tested.

The QBASIC version in `qb45_version` is likely the easier to get running.
You will need QuickBasic 4.5 or similar as it allocates more than 64KB of 
arrays in total, beyond what is allowable in QBASIC 1.x

For the C version in `c_version`, you will need OpenWatcom or a compatible
compiler which uses the same headers, register definitions and interrupt/out
functions. Providing everything is available on the PATH, running
`BUILD.BAT` should produce an executable.

A second video (https://youtu.be/P6hHLn0Q3A4) covered using CALL ABSOLUTE
and SCREEN 13 to create a VGA version with a system memory back buffer.
This can be found in the `qb45_call_absolute_version` directory.

## Other notes

The C version presented here is the final version from the video which clips
its sprites when outputting them to the screen rather than taking the
draw-then-overdraw approach of the BASIC version. This can be restored
by altering draw_track()/run_game() as necessary.
