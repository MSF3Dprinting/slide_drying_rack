// context_scene.scad — context-of-use renders for any part (MSF "3D Printing for All")
// OpenSCAD 2021.01 or newer.
//
// HOW TO USE: copy this file next to <item>.scad as <item>_context.scad, then edit the three marked
// places: (1) the `use` line, (2) the part modules, (3) the stand-ins. `use` loads the item's modules
// and functions without running its top-level build, so nothing here can leak into the item's STL, and
// every -D override given to this file reaches the item too (render_views.py passes the variant's).
// Stand-in parameters start with ctx_ so they never collide with a part parameter of the same name.
// Size the stand-ins from functions of the item (ex_device() below) where it offers them, so a variant
// shows the right device; plain ctx_ sliders otherwise. This file is never exported — the guard below
// refuses to render outside preview mode.
//
// Render (native 2021.01 needs xvfb-run -a in a headless sandbox) — scripts/render_views.py does it all:
//   python3 tools/render_views.py item.scad --out img --name item --context item_context.scad --section-axis x

include <common.scad>
include <helpers.scad>
use <slide_drying_rack.scad>                 // (1) <item>.scad

/* [Scene] */
// Scene to render
scene = "installed"; // [installed:Installed, exploded:Exploded, section:Section]
// Separation between the parts in the exploded view, mm
ctx_explode = 40; // [0:5:100]
// Normal of the section plane
section_axis = "x"; // [x:X - cut from left to right, y:Y - cut from front to back]
// Position of the section plane along its normal, mm
ctx_section_at = 0; // [-100:1:100]

// Large parts: the exported assembled view instead of rendering the modules again in the installed and section
// scenes (seconds instead of minutes per scene) — e.g. "stl/view_only/<item>_assembly_v1.0.stl", exported with
// the same overrides as the picture; "" = render the modules
ctx_installed_stl = "";

/* [Stand-ins - illustration only] */
// Show the slides
ctx_slides = true;
// Show the stained films on the slides
ctx_films = true;

assert($preview, "context_scene.scad is for preview renders only — export the part from its own file");
assert(scene == "installed" || scene == "exploded" || scene == "section", str("unknown scene: ", scene));
assert(section_axis == "x" || section_axis == "y", str("section_axis must be x or y, not ", section_axis));

// (2) the rack as used, with its slides (stand-ins); the exploded view lifts the slides out of their seats
module part_installed() { if (ctx_installed_stl != "") import(ctx_installed_stl, convexity = 10); else rack(); }
module part_exploded(e) { rack(); }

// (3) stand-ins: microscope slides with a thick film at the bottom end, a thin film and a frosted label end on
// the front face, standing in their seats and leaning back on the back rail (accessor functions of the rack)
sl = rack_slide();                                             // [width, thickness, length]
module one_slide() {
    color([0.62, 0.80, 0.95, 0.55]) translate([-sl[0] / 2, -sl[1], 0]) cube(sl);
    color([0.97, 0.97, 0.97]) translate([-sl[0] / 2, -sl[1] - 0.04, sl[2] - 20]) cube([sl[0], sl[1] + 0.08, 20]);
    if (ctx_films) {
        color([0.48, 0.18, 0.48]) translate([0, -sl[1] - 0.05, 15]) rotate([90, 0, 0]) cylinder(d = 11, h = 0.05, center = true);
        color([0.80, 0.45, 0.75]) translate([0, -sl[1] - 0.05, 0]) rotate([90, 0, 0]) linear_extrude(0.05, center = true)
            hull() { translate([0, 31]) circle(d = 17); translate([0, 52]) circle(d = 11); }
    }
}
module slides_standin(dz = 0) if (ctx_slides) for (s = rack_slides()) translate(s + [0, 0, dz]) rotate([-rack_lean(), 0, 0]) one_slide();

module scene_installed() {
    color("white") render() part_installed();
    slides_standin();
}
module scene_exploded() {
    color("white") render() part_exploded(ctx_explode);
    slides_standin(ctx_explode);
}
module scene_section() {
    cutter = section_axis == "x" ? [ctx_section_at, -1000, -1000] : [-1000, ctx_section_at - 2000, -1000];
    color("white") render() difference() { part_installed(); translate(cutter) cube(2000); }
    difference() { slides_standin(); translate(cutter) cube(2000); }
}

if (scene == "installed") scene_installed();
else if (scene == "exploded") scene_exploded();
else scene_section();
