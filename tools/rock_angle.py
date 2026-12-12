#!/usr/bin/env python3
"""rock_angle.py - slide drying rack: how far a slide can rock forward in its groove, and what lifting it straight
up does (2D, section across the groove; defaults of slide_drying_rack.scad).
A slide at rest lies on the back wall (lean 12 deg). Rocked forward it pivots about its back-bottom corner on the
groove floor until its front face meets the front wall's lip (the top of the straight wall, below the 0.8 mm
lead-in). Lifted straight up (vertically), its front-bottom edge meets the front wall, which slants back."""
import math, json
lean, w, d, cs = 12.0, 2.4, 8.0, 0.8
zl = d - cs                                   # lip height above the groove floor
tl = math.tan(math.radians(lean))
res = {}
for t in (0.9, 1.0, 1.2):
    rhs = -w + zl * tl                        # lip position relative to the back wall foot
    f = lambda a: -t * math.cos(a) + (zl - t * math.sin(a)) * math.tan(a) - rhs
    lo, hi = -0.3, math.radians(lean)         # stop angle alpha (lean left at the stop), bisection
    for _ in range(80):
        mid = (lo + hi) / 2
        (lo, hi) = (mid, hi) if f(mid) < 0 else (lo, mid)
    stop = math.degrees((lo + hi) / 2)
    # lifting vertically: the front-bottom corner starts at the floor, (w - t)/cos(lean) in front of the slanted
    # front wall's foot... the gap closes by tan(lean) per mm of lift
    gap = (w - t) / math.cos(math.radians(lean))
    res[f"{t} mm slide"] = {"stops_at_lean_deg": round(stop, 2), "rocks_forward_deg": round(lean - stop, 1),
                            "front_lip_height_above_slide_bottom_mm": zl,
                            "vertical_lift_before_front_edge_touches_front_wall_mm": round(gap / tl, 1)}
print(json.dumps(res, indent=1))
