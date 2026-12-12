/* ===== DESIGN SUMMARY =====
 * Part / purpose:    Rack for drying microscope slides after staining, laboratory. A 3D printed rack - a different
 *                    item from the catalogue rack, whose principle it follows: the slides stand on
 *                    their short end, side by side, in one long slanting groove per row (lean 12 deg back) and can
 *                    be put anywhere along it. Printed as ONE part with a built-in drip tray: each groove runs
 *                    along a ridge, open at both ends, with drain windows at the groove floor, so rinse water
 *                    runs out of the groove into the tray. 10 slides in two rows of 5 keep it within 200 mm.
 * Version:           1.0 2026-12-12   Designer: Claude, msf-3dp-design skill v1.5.0
 * Critical part:     yes - new item in the hospital laboratory (scope gate 4.2): draft for review
 * Material:          PETG, white or natural (light colour: soiling stays visible - IPC); PLA acceptable indoors
 * Environment:       laboratory bench, room temperature; wiped with Surfanios, bleach 1:10 or IPA, soaked in
 *                    disinfectant (e.g. 0.5 % chlorine), washed with detergent and water; never autoclaved
 * Loads:             slide weight (4.9-5.9 g each for 1.0-1.2 mm slides, 49-59 g for 10) on the groove floor; the
 *                    lean presses each slide on the back rail (0.057 N per slide). A push on a slide top bends a rail
 *                    about its root, across the layers; the free-standing rack tips over first (margin 13.9 on the
 *                    layer bond); a slide levered with the rack held breaks before the rail (margin 2.2-3.2) - T24 in
 *                    the DATASHEET. Everything else is compression of the floor and the ridges.
 * Print orientation: tray floor on the plate (as used); supports: none; brim: none
 * Test piece:        groove test strip (slide_drying_rack_groove_test.scad) - same ridge, groove and window
 * Construction:      tray = one lofted outline (bottom chamfer, rounded corners, top chamfer) minus one lofted
 *                    cavity (floor fillet, top lead-in); ridges = lofted outlines with a base fillet and a top
 *                    chamfer; groove = one lofted cutter with a top lead-in and chamfered open ends; drain windows
 *                    = pointed-arch prisms (45 deg roofs, no bridge); no minkowski(), no 3D hull()
 * Mating hardware:   none
 * Fits used:         groove width groove_w (default 2.4 mm for 0.9-1.2 mm slides, to be set from the test strip)
 * Interfaces:        microscope slides ISO 8037-1 76 x 26 mm, 1.0-1.2 mm (MSF ELABSLID1-- / ELABSLID1FT); also
 *                    BS 7011 slides 75.5 x 25.5 mm (nominal 75 x 25) and 0.9 mm slides
 * Unverified values: groove_w (groove test strip)
 * Flags:             disinfection / soaking (IPC advisor)
 * Deviations:        (1) closed tray floor without a drainage hole - the requester chose a drip tray emptied over
 *                    the sink (owner rule 8.1 exception "unless the brief says the floor must be closed"); (2) the
 *                    2.4 mm groove cannot be wiped inside - it is open at both ends (8 mm room for a pipe cleaner)
 *                    and drained by 24 windows; (3) rail bending under misuse is across the layers with a margin of
 *                    2.2-3.2 - the glass slide breaks first; told to the advisor (T24)
 * Verified:          see docs/verification/export/EXPORT_LOG.txt
 * Not verified:      physical print, groove fit (test strip), drainage and cleaning in use, tipping forces
 *                    (estimated), first article in the laboratory
 * Approval:          laboratory advisor + IPC advisor
 * ========================== */
include <common.scad>
include <helpers.scad>

/* [Slides] */
// Slide width, mm (ISO 8037-1: 26; BS 7011: 25.5)
slide_w = 26; // [24:0.5:27]
// Slides in each row
per_row = 5; // [2:1:5]
// Number of rows
rows = 2; // [1:One row, 2:Two rows]
// Gap between two slides in the groove, mm (sets the groove length; slides go anywhere along it)
slide_gap = 3; // [1:0.5:6]

/* [Groove] */
// Lean of the slides from vertical, degrees (the catalogue rack's slanting groove)
lean = 12; // [5:1:20]
// Groove width, mm - take it from the groove test strip
groove_w = 2.4; // [1.6:0.1:3.2]
// Groove depth - how high the rails hold the slides, mm
groove_d = 8; // [5:0.5:12]
// Rail thickness on each side of the groove, mm
rail_t = 5; // [3.5:0.5:8]
// Extra groove length beyond the end slides, mm (each end)
groove_end = 4; // [2:0.5:10]
// Drip space under the slides, mm (groove floor above the tray floor)
drip_h = 6; // [3:0.5:12]
// Row spacing, groove to groove, mm (two rows only)
row_dy = 34; // [26:1:50]

/* [Drain windows at the groove floor] */
// Window width, mm (0 = no windows)
win_w = 5; // [0:0.5:8]
// Distance between windows, mm
win_pitch = 12; // [8:1:30]

/* [Tray] */
// Floor thickness, mm
floor_t = 3; // [2:0.2:5]
// Wall thickness, mm
wall_t = 4; // [3:0.5:6]
// Room in front of the front ridge, mm
front_room = 10; // [6:1:25]
// Room behind the back ridge, mm (catches drips from the leaning slides)
back_room = 24; // [12:1:40]
// Room between the ridge ends and the end walls, mm (brush reaches the open groove ends)
end_room = 8; // [5:1:20]
// Outer corner radius, mm
corner_r = 8; // [5:0.5:15]
// Cut corner that marks position 1 (front left), mm (0 = none; kept clear of the front groove's end)
mark_cut = 10; // [0:1:16]

/* [Printability] */
// Fillet between the floor and the walls and ridges (cleaning), mm
fillet_r = 2; // [1:0.5:4]
// Vertical edge radius of the ridges, mm
ridge_r = 2.5; // [1.5:0.5:4]

/* [Hidden] */
// Slide length (standing height) and the thickest slide, mm - ISO 8037-1 / MSF ELABSLID1--; used for the pictures,
// the height echo and the contact estimate only (the rack does not depend on them)
slide_l = 76;
slide_t = 1.2;

// ===== Derived values =====
SW = slide_w; SL = slide_l; gp = slide_gap;
tn = tan(lean);
z_b = floor_t + drip_h;                       // groove floor: the slides stand here, drip space below
z_top = z_b + groove_d;                       // ridge tops = rim top (flush, nothing stands out)
rd = groove_w + 2 * rail_t;                   // ridge depth (Y)
Ls = per_row * SW + (per_row - 1) * gp;       // a row of slides at the nominal gap
Lr = Ls + 2 * groove_end;                     // ridge length; the groove runs its full length, open at both ends
L = Lr + 2 * (end_room + wall_t);             // outer length
W = 2 * wall_t + front_room + back_room + rd + (rows - 1) * row_dy;
ct = top_chamfer(wall_t);                     // top chamfer of the rim and the ridge tops
cs = 0.8;                                     // lead-in chamfer along the groove top
cm = 0.6;                                     // chamfer at the open groove ends
win_drop = 1.0137;                            // window floor below the groove floor, so the groove drains into it
// ridge centre Y per row: centred on the groove's mid-height line
ry0 = -W / 2 + wall_t + front_room + rd / 2;
function row_ry(j) = ry0 + j * row_dy;
function row_yc(j) = row_ry(j) - groove_d / 2 * tn;     // groove centre line at the groove floor
function slide_x(i) = -Ls / 2 + i * (SW + gp);           // left edge of slide i at the nominal spacing
win_p = max(win_pitch, win_w + 4);                      // at least 4 mm of ridge between two windows
n_win = win_w > 0 ? max(1, floor((Lr - 2 * (win_w / 2 + 6)) / win_p) + 1) : 0;
function win_x(k) = (k - (n_win - 1) / 2) * win_p;
inner_r = max(corner_r - wall_t, fillet_r + 1);          // cavity corner radius (kept above the floor fillet)
cut_t = wall_t + 1;                                      // wall thickness along the cut
// the cut corner keeps 3 mm (plus the corner rounding) between its inner wall and the front groove's end
cut_max = 2 * wall_t + end_room + front_room - 2 * fillet_r - cut_t * sqrt(2) - 3 * sqrt(2);
cut_try = min(mark_cut, cut_max);
cut_in_len = sqrt(2) * (cut_try + cut_t * sqrt(2) - 2 * wall_t);   // inner cut edge length
t225 = tan(22.5);                                        // a 135 deg corner of radius r uses r * tan(22.5) of each edge
cut_r_o = min(3, 0.8 * cut_try * sqrt(2) / (2 * t225));     // small radii keep the 45 deg flat crisp - the mark
cut_r_i = min(inner_r, 0.8 * cut_in_len / (2 * t225));
cut = (cut_try >= 4 && cut_r_i >= fillet_r + 0.5 && cut_r_o >= max(chamfer_bottom, top_chamfer(wall_t)) + 0.5) ? cut_try : 0;

// Accessors for the context scene and the checks (use <slide_drying_rack.scad> hides the variables)
function rack_size() = [L, W, z_top];
function rack_slides() = [for (j = [0 : rows - 1]) for (i = [0 : per_row - 1]) [slide_x(i) + SW / 2, row_yc(j) + groove_w / 2, z_b]];
function rack_lean() = lean;
function rack_slide() = [SW, slide_t, SL];

// ===== Input validation =====
assert(L <= max_part[0] + 0.001 && W <= max_part[1] + 0.001, str("rack ", L, " x ", W, " mm is larger than the 200 mm limit - fewer slides per row"));
assert(rail_t - groove_d / 2 * tn >= 2.6 - 0.001, "the back rail gets thinner than 2.6 mm at its top - raise rail_t or lower groove_d or lean");
if (win_w > 0 && win_p > win_pitch) echo(str("NOTE: win_pitch ", win_pitch, " widened to ", win_p, " mm - 4 mm of ridge between two windows"));
if (mark_cut > 0 && cut != mark_cut) echo(str("NOTE: mark_cut ", mark_cut, " reduced to ", round(cut * 10) / 10,
    " mm to keep the front groove's end clear", cut == 0 ? " - too small to show: no cut" : ""));
echo(str("RACK: ", rows * per_row, " slides, ", L, " x ", W, " x ", z_top, " mm; groove ", Lr, " mm long; slides stand ",
         round((z_b + SL * cos(lean)) * 10) / 10, " mm tall; ", n_win, " drain windows per groove"));
echo("HARDWARE: none");

// ===== Outline helpers =====
// Inner outline of a convex corner list: every edge moved inward by its own distance d[i] (edge i runs from
// corner i to corner i + 1); corners get the radii r.
function _isect(p, u, q, v) = let(den = u[0] * v[1] - u[1] * v[0], t = ((q[0] - p[0]) * v[1] - (q[1] - p[1]) * v[0]) / den) p + t * u;
function offset_corners(pts, d, r) = let(n = len(pts)) [for (i = [0 : n - 1])
    let(a = pts[(i - 1 + n) % n], b = pts[i], c = pts[(i + 1) % n],
        u0 = _unit(b - a), u1 = _unit(c - b), n0 = [-u0[1], u0[0]], n1 = [-u1[1], u1[0]])
    [_isect(a + n0 * d[(i - 1 + n) % n], u0, b + n1 * d[i], u1), r[i]]];

// Outer corners, counter-clockwise: front edge, right end, back edge, left end (+ the cut at position 1)
function outer_pts() = cut > 0
    ? [[-L / 2 + cut, -W / 2], [L / 2, -W / 2], [L / 2, W / 2], [-L / 2, W / 2], [-L / 2, -W / 2 + cut]]
    : [[-L / 2, -W / 2], [L / 2, -W / 2], [L / 2, W / 2], [-L / 2, W / 2]];
function outer_outline() = let(p = outer_pts()) cut > 0
    ? [[p[0], cut_r_o], [p[1], corner_r], [p[2], corner_r], [p[3], corner_r], [p[4], cut_r_o]]
    : [for (q = p) [q, corner_r]];
function inner_outline() = cut > 0
    ? offset_corners(outer_pts(), [wall_t, wall_t, wall_t, wall_t, cut_t], [cut_r_i, inner_r, inner_r, inner_r, cut_r_i])
    : offset_corners(outer_pts(), [wall_t, wall_t, wall_t, wall_t], [inner_r, inner_r, inner_r, inner_r]);

// ===== Part modules =====
// Cavity cutter: floor fillet (quarter circle), straight walls, 45 deg lead-in at the rim top
module cavity_cutter() {
    o = outline_ccw(inner_outline()); k = 6;
    loft(concat([for (s = [0 : k]) let(a = 90 * s / k) outline_ring(o, fillet_r * (1 - sin(a)), floor_t + fillet_r * (1 - cos(a)))],
                [outline_ring(o, 0, z_top - ct), outline_ring(o, -(ct + 0.2), z_top + 0.2)]));
}

// A ridge: rounded bar with a fillet skirt into the floor below it and a chamfered top
module ridge_solid(len, d, z0 = floor_t, h = z_top) {
    o = rect_outline([len, d], ridge_r); k = 6;
    loft(concat([outline_ring(o, -fillet_r, z0 - 0.3)],
                [for (s = [k : -1 : 0]) let(a = 90 * s / k) outline_ring(o, -fillet_r * (1 - cos(a)), z0 + fillet_r * (1 - sin(a)) - 0.05)],
                [outline_ring(o, 0, h - ct), outline_ring(o, ct, h)]));
}

// Groove profile in the (u = Y from the groove centre at its floor, v = Z) plane, grown by g at the open ends
function groove_prof(w, g) = let(f = function(v) (v - z_b) * tn, zc = z_top - cs)
    [[-w / 2 - g, z_b - g], [w / 2 + g, z_b - g],
     [w / 2 + g + f(zc), zc], [w / 2 + g + f(zc) + cs + 1, z_top + 1],
     [-w / 2 - g + f(zc) - cs - 1, z_top + 1], [-w / 2 - g + f(zc), zc]];
function _ring(prof, w) = [for (p = prof) [p[0], p[1], w]];
// Groove cutter along a ridge of length len centred on x = 0, open and chamfered at both ends. Built along the
// local w axis and turned so (u, v, w) -> (x = w, y = u, z = v): a proper rotation, so the winding is kept.
module groove_cutter(len, w = groove_w) {
    multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
        loft([_ring(groove_prof(w, cm + 0.2), -len / 2 - 0.2), _ring(groove_prof(w, 0), -len / 2 + cm),
              _ring(groove_prof(w, 0), len / 2 - cm), _ring(groove_prof(w, cm + 0.2), len / 2 + 0.2)]);
}
// Drain window through both rails at the groove floor: pointed arch (45 deg roof, no bridge), its edges chamfered
// cmw at both faces of the ridge. Profile in (u = X, v = Z), grown by g; lofted along w and turned so
// (u, v, w) -> (x = u, y = -w, z = v) - a proper rotation, the winding is kept.
cmw = 0.5;
function win_prof(g) = [[-win_w / 2 - g, z_b - win_drop - g], [win_w / 2 + g, z_b - win_drop - g], [win_w / 2 + g, z_b + 0.5137],
                        [0, z_b + 0.5137 + win_w / 2 + g * sqrt(2)], [-win_w / 2 - g, z_b + 0.5137]];
module drain_window(depth) {
    multmatrix([[1, 0, 0, 0], [0, 0, -1, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
        loft([_ring(win_prof(cmw + 0.2), -depth / 2 - 0.2), _ring(win_prof(0), -depth / 2 + cmw),
              _ring(win_prof(0), depth / 2 - cmw), _ring(win_prof(cmw + 0.2), depth / 2 + 0.2)]);
}
// One grooved ridge, centred on (0, ry) with its groove centre line at yc
module grooved_ridge(len, ry, yc, w = groove_w, nwin = n_win, z0 = floor_t) {
    difference() {
        translate([0, ry, 0]) ridge_solid(len, rd, z0);
        translate([0, yc, 0]) groove_cutter(len, w);
        if (win_w > 0) for (k = [0 : nwin - 1]) translate([(k - (nwin - 1) / 2) * win_p, ry, 0]) drain_window(rd);
    }
}

module tray_body() {
    difference() {
        chamfered_outline(outer_outline(), z_top, chamfer_bottom, ct);
        cavity_cutter();
    }
}

module rack() {
    tray_body();
    for (j = [0 : rows - 1]) grooved_ridge(Lr, row_ry(j), row_yc(j));
}

// Groove test strip: 4 short grooved ridges with groove widths 1.8 / 2.1 / 2.4 / 2.7 mm on a base plate;
// 1 to 4 notches in the front edge name each ridge (1 = narrowest). Same ridge, groove and window as the rack.
test_w = [1.8, 2.1, 2.4, 2.7];
module groove_test() {
    n = len(test_w); lr = 22; pitch = lr + 8; tb = 2.4; dt = rd + 2 * (fillet_r + 3);
    lt = n * pitch + 2 * (fillet_r + 1.5);
    difference() {
        union() {
            chamfered_outline(rect_outline([lt, dt], 4), tb, chamfer_bottom, 0.5);
            for (i = [0 : n - 1]) translate([(i - (n - 1) / 2) * pitch, 0, 0])
                grooved_ridge(lr, 0, -groove_d / 2 * tn, test_w[i], 1, tb);
        }
        for (i = [0 : n - 1]) for (m = [0 : i])
            translate([(i - (n - 1) / 2) * pitch + (m - i / 2) * 3.1037, -dt / 2 - 0.0137, tb / 2])
                rotate([0, 0, 45]) cube([1.7, 1.7, tb + 1], center = true);
    }
}

// ===== Build (print position: Z = 0 is the bed) =====
// The groove test strip is exported from slide_drying_rack_groove_test.scad, which uses groove_test() above.
rack();
