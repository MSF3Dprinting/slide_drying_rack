#!/usr/bin/env python3
"""t24_rail_estimate.py - hand estimates for the slide drying rack (T24), defaults of slide_drying_rack.scad.
A push F on a slide top levers the slide in its groove; the rail it leans on bends about its root (the groove floor),
tension across the layers. Skin model: 2 perimeters of 0.45 mm on each face, infill neglected."""
import math, json, sys
lean = 12; groove_d = 8; rail_t = 5; win_w = 5; win_p = 12; SW = 26; SL = 76
layer_bond = 20.0          # MPa, PETG between layers (conservative; in-plane about 45-50)
glass = 50.0               # MPa, soda-lime slide in bending with edge flaws (typical 40-70)
skin = 0.9                 # 2 perimeters x 0.45 mm
arm = SL * math.cos(math.radians(lean))            # height of a push at the slide top above the groove floor
b = SW * (win_p - win_w) / win_p                   # rail root length under one slide, windows taken out
def z_skin(t):                                     # section modulus per mm of rail length, skin model
    return 2 * skin * (t / 2 - skin / 2) ** 2 / (t / 2)
t_front = rail_t - groove_d / 2 * math.tan(math.radians(lean))   # front rail at its root (groove floor)
t_back = rail_t + groove_d / 2 * math.tan(math.radians(lean))    # back rail at its root
tip = json.load(open(sys.argv[1])) if len(sys.argv) > 1 else None
res = {"arm_mm": round(arm, 1), "rail_root_length_mm": round(b, 1), "t_front_mm": round(t_front, 2), "t_back_mm": round(t_back, 2)}
Zf, Zb = z_skin(t_front) * b, z_skin(t_back) * b
res["Z_front_mm3"] = round(Zf, 1); res["Z_back_mm3"] = round(Zb, 1)
for slide_t in (1.0, 1.2):
    M_glass = glass * SW * slide_t ** 2 / 6          # moment that breaks the slide at the groove
    res[f"glass_break_push_N_{slide_t}"] = round(M_glass / arm, 2)
    res[f"rail_front_stress_at_glass_break_MPa_{slide_t}"] = round(M_glass / Zf, 1)
    res[f"rail_back_stress_at_glass_break_MPa_{slide_t}"] = round(M_glass / Zb, 1)
if tip:
    for name, case in tip["cases"].items():
        if "Y" in name:
            F = case["tip_force_N"]; Z = Zf if "forward" in name else Zb
            s = F * arm / Z
            res[f"{name}: tip force {F} N -> rail stress MPa"] = round(s, 2)
            res[f"{name}: margin on the layer bond"] = round(layer_bond / s, 1)
res["rail_front_fails_at_push_N"] = round(layer_bond * Zf / arm, 1)
res["lean_force_on_back_rail_N"] = round(76 * 26 * 1.2 * 2.5e-6 * 9.81 * (SL / 2 * math.sin(math.radians(lean))) / groove_d, 3)
print(json.dumps(res, indent=1))
