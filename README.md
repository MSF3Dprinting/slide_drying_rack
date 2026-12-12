# Slide drying rack, 10 slides — v1.0

![overview](img/slide_drying_rack_2x5_sheet.png)

**What it is:** a rack for draining and drying stained microscope slides upright: 10 slides stand on their short end, thick film down, in two long slanting grooves (catalogue principle). The rack is one printed part with a built-in drip tray. **Use:** on the laboratory bench, after rinsing off the stain. **Not for:** staining or soaking slides in the rack, long-term slide storage, transport outside the laboratory, heat-drying above 50 °C (slide warmer, oven), slides narrower than 24 mm, wider than 27 mm or thicker than about 2 mm, patient contact, autoclaving.
**Fits:** microscope slides 75–76 × 25–26 mm, 0.9–1.2 mm thick — ISO 8037-1 76 × 26 mm (MSF ELABSLID1-- and ELABSLID1FT, 1.0–1.2 mm) and BS 7011 75.5 × 25.5 mm. **Holds:** 10 slides, by gravity alone. Each slide leans 12° on the back rail of its groove. It is not locked: it lifts out, and a slide pushed sideways slides along the groove. **Critical item:** yes (new item in the hospital laboratory). The laboratory advisor and the IPC advisor approve it before use.

## Parts to print
| # | Part | File | Qty | Picture |
|---|---|---|---|---|
| T | Groove test strip: **print it first** (see below) | `stl/slide_drying_rack_coupon_v1.0.stl` | 1 | ![](img/slide_drying_rack_coupon.png) |
| 1 | Slide drying rack, 2 rows of 5 slides | `stl/slide_drying_rack_2x5_v1.0.stl` | 1 | ![](img/slide_drying_rack_2x5_iso.png) |

All files are in print position: import, slice, print. No supports and no brim. 2 racks fit on one MK4S plate.

## Hardware
None.

## Print
- Material: **PETG**, white or natural (a light colour shows soiling, an IPC rule). PLA white or natural is acceptable when there is no PETG, but only for racks that stay below 40 °C, including wash water.
- Settings: designed for the printer's default profile (0.2 mm layers, 2 perimeters, 15 % infill), with no supports and no brim. It slices without slicer warnings but has **not been printed yet**. For a longer life use 4 perimeters and 40–60 % infill; racks that are soaked in disinfectant should get 4 perimeters and 5 top and bottom layers, so the shell is closed. Slicer estimate for the MK4S (PrusaSlicer's MK4 Input Shaper profile, PETG, default profile): rack **3 h 2 min, 84 g**; test strip **41 min, 15 g**.
- **Groove test strip first.** It has 4 short grooves of 1.8, 2.1, 2.4 and 2.7 mm, named by 1–4 notches in its front edge. Use the thickest slide used on site (usually 1.2 mm). Stand its bottom end in each groove, thick film side to the front, and slide it from one end of the groove to the other. The right groove is the **narrowest** one in which the slide moves without catching and leans back on its own when let go. The rack already has groove 3 (2.4 mm): if groove 3 is the right one, print the rack as it is. If another groove is right, tell the 3D printing advisor its number of notches. The advisor (or the printer operator) sets `groove_w` in `slide_drying_rack_customizer.scad` to that width (1 = 1.8, 2 = 2.1, 4 = 2.7 mm) and exports the rack again.

## Use
![with slides](img/slide_drying_rack_2x5_with_slides.png)
1. Find the front: the **cut corner is at the front left**, so the far side is the back. Stand the rack on a level bench with its **back edge against the wall**, away from the bench edge. Estimated (calculated, not tested), with 10 slides it tips over when a slide top is pushed with about 0.7 N front or back (0.67–0.76 N, roughly the weight of 70 g) or 1.4 N sideways.
2. After rinsing, lower each slide into a groove along the groove's slant, on its short end, **thick film down and film facing the front (toward you)**. At rest the rack touches only the back face of the slide (its bottom 8 mm) and its bottom edge. If a slide is pushed forward, the front rail stops it about 7 mm above its bottom end, against the film face. Do not push the slides, and never put a slide in with the film facing the back rail: the back rail would rest on the thick film, which can scrape it (WHO MM-SOP-07a).
3. Keep the order. **Position 1 is the front row, left, next to the cut corner.** Count 1–5 along the front row from left to right, then 6–10 along the back row from left to right. Leave the end slides about 4 mm from the groove ends: the grooves are open at their ends, and a slide pushed past the end tips into the tray.
4. **Take a slide out along its own slant**: hold its frosted end and lift it up and slightly backward. Lifted straight up, its front edge rubs on the front rail after about 6 mm. Never lever a slide sideways.
5. Carry the loaded rack level, holding it by its end walls.
6. After each batch, take the slides out, tip the rinse water out over the sink, then wipe the tray.

![groove](img/slide_drying_rack_closeup_groove.png)

**Openings:** the 2 grooves hold the slides. 24 drain windows at the groove floor (12 per groove) let the rinse water run out of the grooves into the tray. The 8 mm gap at each groove end lets a brush or pipe cleaner pass right through the groove. The cut corner marks position 1. The tray floor is closed on purpose (it is the drip tray). Nothing else is open.

## Clean
Wipe with Surfanios, bleach 1:10 or IPA; or soak in disinfectant (e.g. 0.5 % chlorine) according to the laboratory procedure; or wash with detergent and water. Push a pipe cleaner or small brush through each groove from end to end and through the drain windows. Rinse, then dry the rack upside down. **Do not autoclave.** Keep the water below 60 °C for PETG and below 40 °C for PLA.

## Check
**Before use** (done by the laboratory staff who will use it, signed by the laboratory advisor):
- the test strip is done and the groove width chosen;
- 10 slides go in anywhere along the grooves, each leans back on its own and lifts out along its slant without catching;
- drainage works: 5 min after placing a rinsed slide there is no water left around its bottom edge, and the water is in the tray;
- the rack carries 10 slides by its end walls without anything moving;
- there is no sharp edge on the rim, groove tops or drain windows (run a gloved finger along them);
- one wipe, one pass with a pipe cleaner through each groove and one soak, as in the laboratory procedure, leave no residue.

**Hold limit:** gravity only, nothing is locked. The rack tips at an estimated 0.7 N front/back and 1.4 N sideways at a slide top.

**Then, validated by the 3D printing advisor:**

| When | Check | Date | Result | Validated |
|---|---|---|---|---|
| Installation day | fit of 10 slides, drainage, stability against the wall, no sharp edges, cleaned | | | |
| + 2 weeks | cracks, whitened areas, layers opening at the rail roots along the grooves, stain residue in the grooves and windows, still in intended use | | | |
| + 1 month | same + wear at the groove tops; slides still lean back on their own | | | |
| + 3 months | same + keep / reprint / redesign | | | |
| + 6 months, + 12 months, then every 6 months (critical item) | same | | | |

Replace the rack at the first crack, whitened area or opening layer. Reprinting is the normal fix.

## Details
`DATASHEET.md` holds the full specification, parameters, structural review, tests, risk assessment, readiness and version history. `slide_drying_rack_customizer.scad` is the one-file version for the OpenSCAD Customizer and the MSF customizer catalogue (sliders and menus, no code to edit). `slide_drying_rack.scad` is the working file.

| Role | Name | Date |
|---|---|---|
| Designed by | Claude (Anthropic), msf-3dp-design skill v1.5.0, for MSF laboratories | 2026-12-12 |
| Approved by (laboratory advisor) | | |
| Approved by (IPC advisor) | | |
| Tested by | | |

Version 1.0 — 2026-12-12. Designed by Claude using the MSF 3D printing design skill v1.5.0 — https://github.com/MSF3Dprinting/MSF-3DP-DESIGN-SKILL — for verification and accountability.
