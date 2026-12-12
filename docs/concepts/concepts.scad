// Concept pictures only (not release geometry): three ways to hold 10 slides for drying.
concept = "A";     // A | B | C
view = "iso";      // iso | end
$fn = 40;

SL = 76; SW = 26; ST = 1.0;           // ISO 8037-1 slide, MSF ELABSLID1--
glass = [0.62, 0.80, 0.95, 0.55];
frost = [0.97, 0.97, 0.97, 0.85];
stain_thick = [0.55, 0.20, 0.55, 1];
stain_thin  = [0.80, 0.45, 0.75, 1];
rack_col = [0.93, 0.93, 0.90, 1];
paper_col = [1, 1, 1, 1];

// slide standing on its short end, origin = centre of the bottom edge, film on the +X face (faces down when leaning to +X)
module slide(film_face = 1) {
    color(glass) translate([-ST/2, -SW/2, 0]) cube([ST, SW, SL]);
    // frosted label end at the top
    color(frost) translate([-ST/2 - 0.03, -SW/2, SL - 20]) cube([ST + 0.06, SW, 20]);
    // thick film (bottom) and thin film on one face
    xf = film_face * (ST/2 + 0.04);
    color(stain_thick) translate([xf, 0, 16]) rotate([0, 90, 0]) cylinder(d = 12, h = 0.06, center = true);
    color(stain_thin) translate([xf, 0, 0]) rotate([0, 90, 0]) linear_extrude(0.06, center = true)
        hull() { translate([-30, 0]) circle(d = 18); translate([-50, 0]) circle(d = 12); }
}

module rounded_square(size, r) { offset(r) offset(-r) square(size, center = true); }

// ---------------- A: edge-held rack ----------------
A_n = 10; A_p = 12; A_lean = 10; A_ledge = 4; A_h = 28;
A_in = 10.5;            // inner wall face (half distance)
A_ch = 13.5;            // channel bottom (half distance) -> 27 mm for 26 mm slides
A_top_out = 18; A_base_out = 32;
A_x0 = 0; A_len_lo = -12; A_len_hi = (A_n - 1) * A_p + 12;
module A_rack() {
    color(rack_col) difference() {
        // body: battered side walls, full-length, as one extrusion along X
        intersection() {
            translate([A_len_lo, 0, 0]) rotate([90, 0, 90]) linear_extrude(A_len_hi - A_len_lo)
                offset(1) offset(-1) polygon([[-A_base_out, 0], [A_base_out, 0], [A_top_out, A_h], [-A_top_out, A_h]]);
            // rounded plan corners
            translate([(A_len_lo + A_len_hi)/2, 0, 0]) linear_extrude(A_h + 1)
                rounded_square([A_len_hi - A_len_lo, 2*A_base_out], 8);
        }
        // open middle between the walls (bottom open)
        translate([A_len_lo + 7, -A_in, -1]) cube([A_len_hi - A_len_lo - 14, 2*A_in, A_h + 2]);
        // slanted edge channels, 2 mm wide, 3 mm deep, floor (ledge) at A_ledge
        for (i = [0 : A_n - 1]) translate([A_x0 + i*A_p, 0, A_ledge]) rotate([0, A_lean, 0]) {
            for (s = [-1, 1]) translate([-1.0, s > 0 ? A_in - 0.5 : -A_ch, 0]) cube([2.0, A_ch - A_in + 0.5, 60]);
            // lead-in funnel at the top of each channel
            for (s = [-1, 1]) translate([0, s*(A_in + 1), (A_h - A_ledge)/cos(A_lean) - 2]) rotate([0, 0, 0])
                linear_extrude(4, scale = 2.2) square([2, 5], center = true);
        }
        // slot-1 corner cut and notches every 5th slot (position marks, no text)
        translate([A_len_lo, -A_base_out, A_h - 6]) rotate([0, 0, 45]) cube([12, 12, 12], center = true);
        for (i = [4, 9]) translate([A_x0 + i*A_p + (A_h - A_ledge)*tan(A_lean), A_base_out, A_h]) rotate([45, 0, 0]) cube([3, 40, 3], center = true);
    }
}
module A_slides() for (i = [0 : A_n - 1]) translate([A_x0 + i*A_p, 0, A_ledge]) rotate([0, A_lean, 0]) slide(1);
module A_scene() {
    A_rack(); A_slides();
    color(paper_col) translate([(A_len_lo + A_len_hi)/2, 0, -0.6]) cube([A_len_hi - A_len_lo + 30, 2*A_base_out + 30, 1], center = true);
}

// ---------------- B: twin-row A-frame ----------------
B_n = 5; B_gap = 4; B_lean = 12; B_base_t = 4; B_ridge_h = 32; B_ridge_top = 3;
B_len = B_n * SW + (B_n - 1) * B_gap + 12; B_w = 72;
B_rb = B_ridge_top + (B_ridge_h - B_base_t) * tan(B_lean);   // ridge half-width at the plate
module B_rack() {
    color(rack_col) {
        translate([B_len/2, 0, 0]) linear_extrude(B_base_t) rounded_square([B_len, B_w], 8);
        // ridge
        translate([0, 0, 0]) rotate([90, 0, 90]) linear_extrude(B_len)
            offset(0.8) offset(-0.8) polygon([[-B_rb, 0], [B_rb, 0], [B_ridge_top, B_ridge_h], [-B_ridge_top, B_ridge_h]]);
        // stop lips for the slide bottoms
        for (s = [-1, 1]) translate([3, s*(B_rb + 1.4 + 2.5) - 1.25, 0]) cube([B_len - 6, 2.5, B_base_t + 2.5]);
    }
}
module B_slides() for (s = [-1, 1]) for (i = [0 : B_n - 1])
    translate([6 + SW/2 + i*(SW + B_gap), s*(B_rb + 0.7), B_base_t]) rotate([0, 0, s > 0 ? 90 : -90]) rotate([0, B_lean, 0]) slide(1);
module B_scene() {
    B_rack(); B_slides();
    color(paper_col) translate([B_len/2, 0, -0.6]) cube([B_len + 30, B_w + 30, 1], center = true);
}

// ---------------- C: catalogue copy ----------------
C_n = 10; C_gap = 2; C_lean = 10; C_base_t = 4; C_w = 50; C_rw = 12; C_rh = 30; C_groove = 10;
C_len = C_n * SW + (C_n - 1) * C_gap + 8;
module C_rack() {
    color(rack_col) difference() {
        union() {
            translate([C_len/2, 0, 0]) linear_extrude(C_base_t) rounded_square([C_len, C_w], 4);
            translate([0, 0, 0]) rotate([90, 0, 90]) linear_extrude(C_len)
                offset(0.8) offset(-0.8) polygon([[-C_rw/2, 0], [C_rw/2, 0], [C_rw/2, C_rh], [-C_rw/2, C_rh]]);
        }
        // slanting groove along the bar
        translate([-1, 0, C_rh - C_groove]) rotate([C_lean, 0, 0]) translate([0, -1.0, 0]) cube([C_len + 2, 2.0, 30]);
        // split line (two printed halves)
        translate([C_len/2 - 0.25, -C_w, -1]) cube([0.5, 2*C_w, 50]);
    }
    // two kit M3 bolt heads per side of the joint, on the base flange
    color([0.45, 0.45, 0.5]) for (dx = [-8, 8]) for (s = [-1, 1]) translate([C_len/2 + dx, s*17, C_base_t]) cylinder(d = 5.5, h = 3);
}
module C_slides() for (i = [0 : C_n - 1])
    translate([4 + SW/2 + i*(SW + C_gap), 0, C_rh - C_groove + 0.2]) rotate([C_lean, 0, 0]) rotate([0, 0, 90]) slide(-1);
module C_scene() {
    C_rack(); C_slides();
    color(paper_col) translate([C_len/2, 0, -0.6]) cube([C_len + 30, C_w + 30, 1], center = true);
}

// ---------------- views ----------------
module scene() {
    if (concept == "A") A_scene();
    if (concept == "B") B_scene();
    if (concept == "C") C_scene();
}
module cut_scene() {   // end views: cut through the middle slide / slide row
    if (concept == "A") intersection() { union() { A_rack(); A_slides(); }
        translate([A_x0 + 5*A_p - 3.5, -100, -5]) cube([200, 200, 200]); }
    if (concept == "B") intersection() { union() { B_rack(); B_slides(); }
        translate([6 + SW/2 + 2*(SW + B_gap), -100, -5]) cube([200, 200, 200]); }
    if (concept == "C") intersection() { union() { C_rack(); C_slides(); }
        translate([4 + SW/2 + 4*(SW + C_gap), -100, -5]) cube([400, 200, 200]); }
}
if (view == "iso") scene(); else cut_scene();
