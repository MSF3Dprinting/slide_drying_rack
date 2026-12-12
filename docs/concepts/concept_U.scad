// Concept U (quick model for decision pictures): UNICAT principle - slides in a line in one slanting
// groove - printed as one part with a drip tray. The groove is cut open between posts under every slide,
// so rinse water drips straight into the tray.
n_row = 6;          // slides per row
rows = 1;           // 1 or 2 parallel grooves
show_slides = true;
$fn = 32;

SL = 76; SW = 26; ST = 1.2;
gap = 3; cx = 0.5; ov = 4.5;          // gap between slides, clearance, corner overlap on a post
fin = gap - 2*cx;                     // divider between two slides on a post
ws = 2.4; ds = 8; lean = 12; zb = 9;  // slot width, depth, lean, slot floor height
rail = 4.8; pd = ws + 2*rail;         // post depth (Y)
tf = 3; Hr = 12; tw = 4; Rc = 10; e_end = 4.5;
row_dy = 34;
P = SW + gap;
Lrow = n_row*SW + (n_row - 1)*gap;
L = Lrow + 2*(cx + e_end);
W = rows == 1 ? 58 : 58 + row_dy;
Hp = zb + ds*cos(lean);
ys = rows == 1 ? [-6] : [-6 - row_dy/2, -6 + row_dy/2];

glass = [0.62, 0.80, 0.95, 0.5]; frost = [0.97, 0.97, 0.97, 0.85];
thick = [0.48, 0.18, 0.48, 1]; thin = [0.80, 0.45, 0.75, 1];
rackc = [0.94, 0.94, 0.91, 1];

module rsq(s, r) { offset(r) offset(-r) square(s, center = true); }
module slide() {      // origin: back-bottom corner line centre; film on the front (-Y) face
    translate([0, 0, 0]) {
        color(glass) translate([-SW/2, -ST, 0]) cube([SW, ST, SL]);
        color(frost) translate([-SW/2, -ST - 0.03, SL - 20]) cube([SW, ST + 0.06, 20]);
        color(thick) translate([0, -ST - 0.05, 16]) rotate([90, 0, 0]) cylinder(d = 12, h = 0.06, center = true);
        color(thin) translate([0, -ST - 0.05, 0]) rotate([90, 0, 0]) linear_extrude(0.06, center = true)
            hull() { translate([0, 30]) circle(d = 18); translate([0, 52]) circle(d = 12); }
    }
}
module slot_cut(y0, x0, x1) {     // slanted slot segment between x0 and x1, floor at zb
    translate([x0, y0 - ws/2, zb]) multmatrix([[1, 0, 0, 0], [0, 1, tan(lean), 0], [0, 0, 1, 0]])
        cube([x1 - x0, ws, 30]);
}
module rack() color(rackc) difference() {
    union() {
        // tray: floor + rim
        difference() {
            linear_extrude(Hr) rsq([L, W], Rc);
            translate([0, 0, tf]) linear_extrude(Hr) rsq([L - 2*tw, W - 2*tw], Rc - tw);
        }
        // end blocks (handles) carrying the end slots, as tall as the posts
        for (s = [-1, 1]) translate([s*(L/2 - (cx + e_end + ov)/2), 0, 0])
            linear_extrude(Hp) rsq([cx + e_end + ov, W], 3);
        // middle posts
        for (y = ys) for (k = [1 : n_row - 1]) translate([-Lrow/2 + k*P - gap/2, y + 2.0, 0])
            linear_extrude(Hp) rsq([fin + 2*(cx + ov), pd], 2.5);
        for (y = ys) for (s = [-1, 1]) translate([s*(L/2 - (cx + e_end + ov)/2), y + 2.0, 0])
            linear_extrude(Hp) rsq([cx + e_end + ov, pd], 2.5);
    }
    // slot segments: each slide's two corners
    for (y = ys) for (i = [0 : n_row - 1]) {
        xl = -Lrow/2 + i*P;
        slot_cut(y, xl - cx, xl + ov + 0.01);
        slot_cut(y, xl + SW - ov - 0.01, xl + SW + cx);
    }
}
module slides() for (y = ys) for (i = [0 : n_row - 1])
    translate([-Lrow/2 + i*P + SW/2, y + ws/2, zb]) rotate([-lean, 0, 0]) slide();
rack();
if (show_slides) slides();
echo(str("CONCEPT L=", L, " W=", W, " Hp=", Hp));
