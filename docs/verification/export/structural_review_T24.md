# Structural review (T24) — slide drying rack v1.0, defaults

Inputs: slide_drying_rack.scad defaults (lean 12°, groove 2.4 × 8 mm, rail_t 5 mm, windows 5 mm at 12 mm pitch),
rack 84.13 g PETG (slicer dry run, MK4S estimated with PrusaSlicer 2.7's MK4 Input Shaper profile), slides
76 × 26 mm, 1.0 mm (4.94 g) or 1.2 mm (5.93 g), glass 2.5 g/cm³. Stability and rail estimates recomputed on the
release STL (stl/slide_drying_rack_2x5_v1.0.stl) with the 84.13 g rack mass.
Print orientation: tray floor on the bed; layers horizontal. Skin model: 2 perimeters × 0.45 mm on each face,
infill neglected. PETG layer bond taken as 20 MPa (conservative); soda-lime slide breaks at about 50 MPa in bending.
Scripts: tools/stability_check.py (stability_full_1.0mm.json, stability_full_1.2mm.json), tools/t24_rail_estimate.py
(t24_rail_estimate.json).

| # | Load case | Path and layer direction | Estimate | Result |
|---|---|---|---|---|
| 1 | Weight of 10 slides (49–59 g) | groove floor → ridge → tray floor; compression, presses the layers together | < 0.01 MPa | OK |
| 2 | Lean of each slide on the back rail | back rail face; bending about the rail root, across the layers | 0.057 N per slide | negligible |
| 3 | Push on a slide top, front or back, rack free-standing | slide levers in the groove (arm 74 mm); the rail it bears on bends about its root at the groove floor — tension across the layers. Rail root under one slide: 15.2 mm long (windows taken out); front rail 4.15 mm, back rail 5.85 mm thick at the root; Z = 34.7 / 57.2 mm³ (skin model) | the rack tips first: 0.67 N forward, 0.71 N backward (1.0 mm slides) → rail stress 1.43 / 0.92 MPa | margin 13.9 / 21.7 on the layer bond — OK (≥ 10) |
| 4 | Misuse: levering a slide out with the rack held (or against a wall) | as 3, up to the push that breaks the slide | slide breaks at 2.9 N (1.0 mm) to 4.2 N (1.2 mm) at its top; front rail then 6.2–9.0 MPa | margin 2.2–3.2 on the layer bond: the glass breaks before the rail (rail fails at ≈ 9.3 N). Below 10 → advisor told; README: lift slides straight up, never lever them |
| 5 | Push on a slide top sideways (along the groove) | the slide slides along the groove; no rail bending | the rack tips at 1.36 N (1.0 mm) / 1.46 N (1.2 mm) | OK |
| 6 | Tipping, rack with 10 slides | footprint 174.0 × 88.4 mm (bed contact 98.7 % of the convex footprint); centre of mass 21–23 mm high | push at a slide top (83.3 mm): 0.67–0.76 N front/back, 1.36–1.46 N sideways; static tilt before tipping 61.7–76.3° (estimated, not tested) | placement advice: back against the wall |
| 7 | Carrying the loaded rack by its end walls | tray floor and walls in bending, in the layer plane | 133–143 g over 174 mm: < 0.1 MPa | OK |
| 8 | Fasteners | none | — | n/a |

Where could it bend, where could layers open? Only at the rail roots along the groove floor (cases 3–4), across the
layers; in normal use (case 3) the rack tips over long before the rails are loaded; under misuse (case 4) the glass
slide breaks first.
