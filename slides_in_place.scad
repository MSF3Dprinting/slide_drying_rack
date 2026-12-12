// Stand-in slides as placed in the rack (for section drawings only; never printed)
use <slide_drying_rack.scad>
sl = rack_slide();
for (s = rack_slides()) translate(s) rotate([-rack_lean(), 0, 0]) translate([-sl[0] / 2, -sl[1], 0]) cube(sl);
