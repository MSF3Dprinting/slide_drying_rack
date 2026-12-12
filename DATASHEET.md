# Slide drying rack, 10 slides — technical specification datasheet

*Full technical record for the 3D printing advisor and the approvers. The short, visual README.md is what users read; this file holds the details. Designed by Claude using the MSF 3D printing design skill v1.5.0 — https://github.com/MSF3Dprinting/MSF-3DP-DESIGN-SKILL — for verification and accountability.*

## General Information
| Field | Value |
|---|---|
| Internal Ref. | N/A — a 3D printed rack, a different item from the catalogue slide drying rack (it follows that rack's principle only) |
| Name | Slide drying rack, 10 slides — 3D printed, 2 rows of 5, with drip tray |
| Product stage | Product in development (draft for review — not yet printed) |

## FORM
### Product picture
![slide drying rack](img/slide_drying_rack_2x5_sheet.png)
![with 10 slides](img/slide_drying_rack_2x5_with_slides.png)

### Version / Category / Subcategory / Critical item / Dangerous goods / Short description
- Version: 1.0 (2026-12-12)
- Category: Laboratory
- Subcategory: Microscopy — slide preparation
- Critical item: Yes (scope gate §4.2 — new item in the hospital laboratory)
- Dangerous goods: No
- Short description: a rack that holds 10 stained microscope slides upright to drain and dry. The slides stand on their short end in two long slanting grooves (catalogue principle, lean 12°) and can be placed anywhere along them. It is one PETG part with a closed drip tray. Drain windows at the groove floor let the rinse water run out of the grooves into the tray.

### Dimensions / Use / Solution type
- Overall dimensions: 174.0 × 88.4 × 17.0 mm at the default parameters; slides stand 83.3 mm tall. Parametric: 2–5 slides per row, 1 or 2 rows; the 200 mm limit is guarded.
- Single/Multiple use: multiple use
- Permanent/Temporary solution: permanent, where catalogue racks are missing or insufficient

### Intended use and out-of-scope uses
- Intended situations of use: draining and drying stained microscope slides (Giemsa, Ziehl-Neelsen, Gram and similar smears) on the laboratory bench after rinsing, "in a vertical position with the thick film down" (WHO MM-SOP-07a), film facing the front; keeping the order of a batch of up to 10 slides; carrying the batch within the laboratory.
- Explicitly not intended for: staining or soaking slides in the rack; long-term storage of slides; transport outside the laboratory; heat-drying on a slide warmer or in an oven (above 50 °C); slides wider than 27 mm or narrower than 24 mm, or thicker than about 2 mm; patient contact; autoclaving.

### Readiness (Humanitarian Making scale — https://humanitarianmaking.org/resource/readiness-levels) — all levels **proposed**, to be confirmed by the 3D printing advisor
- Field readiness: 3 — "Item meets most criteria but still room for marked improvement" — it is a catalogue item, easy to use, robust and replicable, but quality and safety are not yet checked by a print and a field test.
- Maker readiness: 5 — "Very little to no training or prior knowledge required. Few if any tools or equipment needed. Knowledge on replication is passed on simply" — a single printed part, no hardware, no supports, default printer profile (MSF rule: single printed part → 5 or 4).
- User readiness: 3 — "Item meets most criteria but still room for marked improvement" — the catalogue rack's principle is kept (in an existing catalogue; the requester chose the principle), but laboratory staff have not used it yet.
- Technology readiness: 2 — "Active research and development is initiated. This includes analytical studies and laboratory studies to physically validate analytical predictions of separate elements of the technology." — the model, its checks and the hand estimates are done; the groove test strip and the first article will validate them physically.
- Risk level: 3 — "Elevated: Item and/or process has a few risk concerns." — tipping with wet glass slides, film contact if a slide is put in the wrong way round, cleaning of narrow grooves (MSF rule: critical item → 3, 2 or 1).

### Justification of using 3D printed item
Where slide racks are missing or insufficient, laboratory staff leave slides flat on benches or on improvised supports to dry, which increases breakage, mix-ups and handling difficulties. A rack printed on site, from PETG on the shelf, gives each batch of 10 slides an ordered, upright, draining place and lets it be carried in one piece.

### Approval required by
Laboratory advisor and IPC advisor.

## FIT
### Compatibility
#### Primary compatibility
- Microscope slides ISO 8037-1 76 × 26 mm, 1.0–1.2 mm thick — MSF ELABSLID1-- ("SLIDE, 76 x 26 mm, 1-1.2 mm thickness") and ELABSLID1FT ("SLIDE, frosted, 76 x 26 mm").
- Also BS 7011 slides 75.5 × 25.5 mm (nominal 75 × 25), and slides 0.9 mm thick.
- Groove: 2.4 mm wide (default, to be confirmed with the test strip), 8 mm deep, lean 12°, 150 mm long, open at both ends. Room for 5 slides per groove at a nominal 3 mm gap; slides can stand anywhere along it.
#### Compatible accessories
None (no hardware).

### Tolerance to misalignment
| Case | Variation | Result |
|---|---|---|
| Slide thickness | 0.9–1.2 mm in a 2.4 mm groove | clear: 1.2–1.5 mm play; the slide rests on the back rail at the 12° lean and can rock forward 9.4° (1.2 mm), 11.0° (1.0 mm) or 11.8° (0.9 mm) before the front rail's lip (7.2 mm above the groove floor) stops it, still leaning back 2.6°, 1.0° or 0.2° (`rock_angle.json`) |
| Slide width | 25–26 mm | clear: the grooves are continuous; any width fits |
| Slide length | 75–76 mm | clear: slides stand 82–83 mm tall |
| Position along the groove | anywhere | clear: windows (5 mm) are shorter than the groove floor between them (7 mm); a 25–26 mm slide always stands on at least two floor segments |

### Parameters (Customizer)
| Parameter | Default | Range | What it changes | Confirmed by test print |
|---|---|---|---|---|
| slide_w | 26 | 24–27 | slide width (groove length) | — |
| per_row | 5 | 2–5 | slides per row | — |
| rows | 2 | one · two | rows | — |
| slide_gap | 3 | 1–6 | nominal gap between slides (groove length) | — |
| lean | 12 | 5–20° | lean of the slides | not yet |
| groove_w | 2.4 | 1.6–3.2 | groove width | **pending — groove test strip** |
| groove_d | 8 | 5–12 | groove depth | not yet |
| rail_t | 5 | 3.5–8 | rail thickness either side of the groove | — |
| groove_end | 4 | 2–10 | groove length beyond the end slides | — |
| drip_h | 6 | 3–12 | drip space under the slides | not yet |
| row_dy | 34 | 26–50 | row spacing | not yet |
| win_w / win_pitch | 5 / 12 | 0–8 / 8–30 | drain windows (pitch widened automatically to keep 4 mm between windows) | not yet |
| floor_t / wall_t | 3 / 4 | 2–5 / 3–6 | tray floor and walls | — |
| front_room / back_room / end_room | 10 / 24 / 8 | 6–25 / 12–40 / 5–20 | room around the grooves | — |
| corner_r | 8 | 5–15 | outer corner radius | — |
| mark_cut | 10 | 0–16 | cut corner at position 1 (reduced automatically to keep the front groove's end clear; NOTE in the log) | — |
| fillet_r / ridge_r | 2 / 2.5 | 1–4 / 1.5–4 | cleaning fillets; ridge edge radius | — |
| (hidden) slide_l, slide_t | 76, 1.2 | — | pictures and the height echo only | — |

### Manufacturing Instructions
#### 3D printing optimization
- Pre-engineered: tray floor on the bed (as used); 0.4 mm bottom chamfer; no overhang above 45° (worst 45.0°, at the bottom chamfer); drain windows with pointed 45° roofs (no bridges); groove lean 12° from vertical; flat tops flush at 17 mm; no islands. Print as provided, with no added supports and no brim, and do not re-orient.
- Parts: `stl/slide_drying_rack_2x5_v1.0.stl` (the rack), `stl/slide_drying_rack_coupon_v1.0.stl` (groove test strip). No assembly.
#### Material and color
- PETG white or natural (on the shelf) — preferred: resists Surfanios, bleach and IPA and survives soaking; the light colour shows soiling (IPC).
- PLA white or natural — acceptable indoors below 40 °C when there is no PETG; less durable under repeated soaking.
- Not needed: PP-GF (only for heavy daily disinfection, advisor decision).
#### Hardware and other materials
None. Consumable for cleaning: pipe cleaner or small bottle brush (about 3 mm).
#### 3D Printer
Any FDM 3D printer with a bed of at least 180 × 95 mm. Reference: Original Prusa MK4S (and CORE One), 0.4 mm nozzle. Two racks fit on one MK4S plate.
#### Slicer settings
- Designed for the printer's default profile (0.2 mm layers, 2 perimeters, 15 % infill), no supports, no brim, PETG print sheet, no glue. It slices without warnings, but no rack has been printed yet: the test strip and the first article confirm it.
- Recommended for a longer life: 4 perimeters, 40–60 % infill; racks that are soaked in disinfectant should get 4 perimeters and 5 top and bottom layers.
- Slicer dry run (PrusaSlicer 2.7.2, which has no MK4S profile: MK4S estimated with the MK4 Input Shaper profile, PETG, default profile): rack 84.13 g, 3 h 1 min 38–39 s (two dry runs); test strip 14.90 g, 40 min 49 s (`docs/verification/export/*_slice.json`).
- Every STL is in its print position — do not rotate.
#### Post processing instructions
Remove any stringing; check the groove tops and the drain windows for strings or blobs and clear them with a pipe cleaner; deburr sharp edges.
#### Assembly instructions
None. Place the rack on a level bench with its back edge against the wall (the cut corner is at the front left), away from the bench edge; clean before first use.
#### QC procedures
- Visual inspection: no stringing in the grooves or windows; no gaps, cracks or warped corners; the four corners sit flat on the bench.
- Dimensional validation: groove width at three places per groove with a feeler or a slide (a 1.2 mm slide passes along the whole groove without catching); rack 174.0 × 88.4 × 17.0 mm ± 0.5 mm (calipers).
- Tolerance inspection: each slide goes in anywhere, leans back on its own, rocks forward and settles back, lifts out along its slant without catching.
- Safety validation: laboratory advisor and IPC advisor before use.
- Test before use (README "Check"): groove test strip; fit of 10 slides; drainage (no water left around a slide's bottom edge 5 min after placing a rinsed slide); carrying 10 slides by the end walls; edges (gloved finger along rims, groove tops, windows); cleaning (wipe, pipe cleaner, one soak per the lab procedure; no residue). Performed by the laboratory staff who will use it, signed by the laboratory advisor. A load test, drop test or test to failure is not needed: low-load item, no load-bearing function (§10.4) — the slides are held by gravity and the rails see at most 9 MPa before the glass breaks (T24).
- Follow-up after installation (critical item), each visit validated by the 3D printing advisor:

| When | What to check | Result | Checked by | Validated by (3D printing advisor) |
|---|---|---|---|---|
| Installation day | fit of 10 slides, drainage, stability against the wall, no sharp edges, cleaned | | | |
| + 2 weeks | cracks, whitened areas, layers opening at the rail roots along the grooves, stain residue in the grooves and windows, still in intended use | | | |
| + 1 month | same + wear at the groove tops; slides still lean back on their own | | | |
| + 3 months | same + decision: keep / reprint / redesign | | | |
| + 6 months, + 12 months, then every 6 months (critical item) | same | | | |

## FUNCTION
### Detailed description of the component/product/workflow and its use
A rectangular tray (floor 3 mm, walls 4 mm, rim 17 mm high, outer corners R8) carries two ridges, 150 × 12.4 mm, whose tops are flush with the rim. Each ridge carries one long groove, 2.4 mm wide and 8 mm deep, slanting 12° backward and open at both ends. The groove floor is 6 mm above the tray floor. Twelve pointed-arch drain windows per groove (5 mm wide, 12 mm apart, floor 1 mm below the groove floor, 45° roofs) pass through both rails at the groove floor, so rinse water runs out of the groove and down into the tray. A slide stands on its short end on the groove floor and leans back on the back rail; the front rail stops it from tipping forward. At rest the front face, where the film is, touches nothing; only a slide rocked forward touches the front rail's lip, 7.2 mm above its bottom end. A slide pushed along the groove past its open end tips into the tray (it stays in the rack). An 8 mm gap at each groove end lets a brush pass through the groove. A 45° cut corner at the front left marks position 1. Inside corners have 2 mm fillets; the rim and ridge tops are chamfered 0.8 mm, the groove tops have a 0.8 mm lead-in, the groove ends a 0.6 mm chamfer and the window edges a 0.5 mm chamfer.

Workflow: after rinsing off the stain, put each slide in a groove, thick film down and film facing the front, in order: positions 1–5 along the front row from left to right (position 1 next to the cut corner), 6–10 along the back row from left to right. Let the slides drain and dry. Take each out along its slant (up and slightly backward): lifted straight up, its front-bottom edge rubs on the front rail after 5.8–7.2 mm (1.2–0.9 mm slides, `rock_angle.json`). Tip the rinse water out over the sink and clean the rack per the laboratory procedure.

### Structural review (T24) — done before the design review
Sections at 2 perimeters / 15 % infill are estimated with a skin model (2 × 0.45 mm perimeters on each face, infill neglected); PETG layer bond taken as 20 MPa; soda-lime slide breaks at about 50 MPa in bending. Inputs and scripts: `docs/verification/export/structural_review_T24.md`, `t24_rail_estimate.json`, `stability_full_1.0mm.json`, `stability_full_1.2mm.json`.

| Load case (§5.5) | Value and where it acts | Path through the part · layer direction there | Thinnest loaded section | Hand estimate (inputs → force or stress) | Margin | Result |
|---|---|---|---|---|---|---|
| Weight of the held items | 10 slides, 49 g (1.0 mm) to 59 g (1.2 mm), on the groove floor | groove floor → ridge → tray floor · presses the layers together | groove floor between windows, 7 × 2.4 mm per segment | < 0.01 MPa | > 100 | OK |
| Lean of each slide | 0.057 N on the back rail per slide | back rail · bending about its root, across the layers | back rail root 5.85 mm | negligible | — | OK |
| Push on a slide top, front or back (rack free-standing) | up to the tipping force (estimated): 0.67 N forward, 0.71 N backward (1.0 mm slides), 74 mm above the groove floor | the slide levers in its groove; the rail it bears on bends about its root at the groove floor · tension across the layers | front rail root 4.15 mm, back rail root 5.85 mm, over 15.2 mm of rail under one slide (windows taken out): Z = 34.7 / 57.2 mm³ (skin model) | 0.67 N × 74 mm / 34.7 mm³ = 1.43 MPa (front); 0.92 MPa (back) | 13.9 / 21.7 | OK (≥ 10) |
| Misuse the shape invites: levering a slide with the rack held | up to the push that breaks the slide: 2.9 N (1.0 mm) to 4.2 N (1.2 mm) at its top | as above | as above | 6.2–9.0 MPa (front rail) | 2.2–3.2 | the glass breaks before the rail (rail fails at ≈ 9.3 N); below 10 → told to the advisor; README: lift slides along their slant, never lever them |
| Sideways push on a slide top | along the groove | the slide slides along the groove; no rail bending | — | the rack tips at 1.36 N (1.0 mm slides) / 1.46 N (1.2 mm) | — | OK |
| Tipping (free-standing) | push at a slide top, 83.3 mm high; full rack 133.5 g (1.0 mm slides) / 143.4 g (1.2 mm); centre of mass 21–23 mm high | — | — | 0.67–0.72 N forward, 0.71–0.76 N backward, 1.36–1.46 N sideways; static tilt before tipping 61.7–76.3° (estimates, not tested) | — | placement advice in the README: back against the wall, away from the bench edge |
| Carrying the loaded rack by its end walls | 133–143 g over 174 mm | tray floor and walls in bending, in the layer plane | floor 3 mm | < 0.1 MPa | > 100 | OK |
| Steady pull on a gravity lock / springs / bolts | none | — | — | — | — | n/a |
- Fastener pattern: no fasteners.
- Section of the load-bearing zone: ![section](img/slide_drying_rack_section_x0.png) ![groove](img/slide_drying_rack_section_x0_groove.png) ![window](img/slide_drying_rack_section_x6_window.png)
- Hold limit: gravity only — the slides are not locked. Estimated, not tested: the free-standing rack tips at 0.7 N front/back and 1.4 N sideways at a slide top. No load rating applies.

### Additional notes
- Unverified values: groove width `groove_w` 2.4 mm (groove test strip); everything else is printed geometry without a fit.
- Clearance direction: the groove is 2.4 mm for 0.9–1.2 mm slides — the slide rests on the back rail; the play is in front of the slide.
- Deviations from the MSF design rules: (1) closed tray floor without a drainage hole — the requester chose a drip tray emptied over the sink (§8.1 exception "unless the brief says the floor must be closed"); (2) the narrow groove (2.4 mm) is a channel a wipe cannot reach — it is open at both ends with an 8 mm gap for a pipe cleaner or brush, and drained by 24 windows; (3) rail bending under misuse is across the layers with a margin of 2.2–3.2 (the glass breaks first) — below the margin of 10, told to the advisor (T24).
- Known limits: the rack is light (84 g) and tips at a light push on a slide top; place it against the wall. A slide put in with the film facing the back rail has the bottom 8 mm of its film face resting on the rail. The grooves are open at both ends: a slide pushed past a groove end tips into the tray. A slide lifted straight up rubs its front-bottom edge on the front rail; lift along the slant.

### Cleaning and disinfection / sterilization procedures
- Agents: Surfanios, bleach 1:10, IPA (wipe); soaking in disinfectant (e.g. 0.5 % chlorine) according to the laboratory procedure; detergent and water. Follow the IPC guidelines.
- Grooves: push a pipe cleaner or small brush through each groove from end to end, and through the drain windows; rinse; dry upside down.
- Openings and their purpose: 2 grooves (hold the slides); 24 drain windows (rinse water from the grooves into the tray); 8 mm gap at each groove end (brush access); cut corner (position 1). Floors flat, tops flat and flush, nothing standing out of the outline (§8.1).
- Do not use an autoclave. Keep washing and soaking water below 60 °C for a PETG rack and below 40 °C for a PLA rack. Do not dry the rack on a slide warmer or in an oven (dry heat above 50 °C is out of scope).

### Packaging and storing instructions
Spare racks in sealable zip-lock bags, at room temperature, away from direct sunlight and humidity.

### Related links, standards, safety considerations
- No text or embossed symbols on the rack (it is cleaned): position 1 is marked by the cut corner.
- Warnings: do not autoclave; stand the rack against the wall; lift slides along their slant, never lever them; film facing the front; replace a cracked or whitened rack.
- References: MSF catalogue (UNICAT) slide drying rack, vertical, plastic, 10 slides — a different item; its principle and picture only; WHO Malaria microscopy SOP MM-SOP-07a, Giemsa staining (drying rack, thick film down, never scrape the thick film); ISO 8037-1 (slide dimensions); UNICAT ELABSLID1-- / ELABSLID1FT (MSF slides).
- No skin or mucosal contact (ISO 10993 not applicable).

### Spaulding Classification (IPC)
Non-critical — no patient contact; laboratory equipment in contact with stained slides. To be confirmed by the IPC advisor.

### Risk assessment (critical item)
| # | Hazard / failure point | Foreseeable harm | Likelihood | Severity | Mitigation (designed-in / procedural) |
|---|---|---|---|---|---|
| R1 | Rack knocked over or off the bench with wet slides | broken slides, cuts during clean-up, exposure to stained blood films; samples lost (patient re-sampled, results delayed) | low–medium | medium | wide footprint (static tilt 61.7–76.3°, estimated); flat tops, nothing to catch a sleeve; README: back against the wall, away from the bench edge, carry by the end walls |
| R2 | Slide put in with the film facing the back rail | the bottom 8 mm of the film face rests on the rail; scraped thick film, unreadable slide | medium | low–medium | at rest the front face touches nothing (only a slide rocked forward touches the front lip, 7.2 mm above its bottom end); README step 2 and training: film facing the front |
| R3 | Stain residue in the narrow grooves and windows | carry-over between batches, staining of the rack | medium | low | grooves open at both ends with an 8 mm gap for a pipe cleaner; drain windows; light colour shows residue; cleaning step in the README |
| R4 | Disinfectant entering the infill during soaking | retained bleach, residue, odour | low–medium | low | recommendation: 4 perimeters and 5 top and bottom layers for soaked racks; rinse and dry upside down |
| R5 | Rail cracked by levering a slide | slides lean further or slip; sharp edge | low | low | README: lift along the slant; the glass breaks first (T24); in-service checks; reprint |
| R6 | PETG ageing under repeated bleach | cracks or whitening | low | low | follow-up checks; replace at the first crack |
| R7 | Full drip tray sloshing when carried | spill of stained rinse water on the bench or user | low | low | empty after each batch; carry level |
| R8 | End slide pushed along the groove out of its open end | the slide tips into the tray; scratched film, order lost | low | low | 4 mm of groove beyond the end slides; README step 3; v1.1 option: groove-end stops that still let a pipe cleaner through |

## VERIFICATION (from the build)
| Test | Result | Evidence |
|---|---|---|
| Render at defaults + sweep + random probe (T1–T3) | 221 cases: both ends and 3 inner values of every slider, plus 120 random combinations (seeds 12 and 7). 201 PASS, 20 GUARD, 0 FAIL. Every guard is a random combination stopped with its message (7 × larger than the 200 mm limit, 13 × back rail thinner than 2.6 mm at its top); no slider position is stopped with the others at their defaults | docs/verification/export/sweep_report_2026-12-12.txt |
| Watertight, bodies, size, print position (T4–T6) | watertight, consistent winding, 1 body, 0 voids, 0 zero-area faces; 174.0 × 88.4 × 17.0 mm (≤ 200 mm); 8 176 triangles, 0.41 MB; min Z 0; bed contact 98.7 % of the convex footprint | docs/verification/export/2x5.check.json |
| Overhangs, bridges, ledges, islands (T7–T8, two passes) | worst 45.0° (bottom chamfer); bridges: none; islands: none; second pass (--min-area 0.02): PASS | docs/verification/export/2x5.check.json, EXPORT_LOG.txt |
| Sections and walls (T19) | sections every 2.5 mm from 0.3 mm and at top − 0.3 mm; smallest wall 3.0 mm (rim chamfer zone at the top section); 4.0 mm elsewhere; classified zones: none | docs/verification/export/2x5.check.json |
| Groove test strip (coupon) | watertight, 1 body, worst overhang 45.0°, no bridges or islands; 14.90 g, 40 min 49 s | docs/verification/export/coupon.check.json, coupon.check.txt, slide_drying_rack_coupon_v1.0_slice.json |
| Slicer dry run (T15) | rack 84.13 g, 3 h 1 min 38–39 s (two dry runs); MK4S estimated with PrusaSlicer 2.7.2's MK4 Input Shaper profile (PETG, 0.2 mm, 2 perimeters, 15 %); 2 racks per MK4S plate; slicer warnings: none | docs/verification/export/slide_drying_rack_2x5_v1.0_slice.json, EXPORT_LOG.txt, tool_versions.txt |
| G-code view of the grooves (T27) | layer at Z 12.4 mm (3.4 mm above the groove floor): both grooves are open slots along their whole length between rails of 2 perimeters with sparse infill; solid infill only above the window roofs | docs/verification/export/slide_drying_rack_2x5_v1.0_gcode_layer_z12.4.png |
| Slide rock and lift (geometry) | rocks forward 9.4° / 11.0° / 11.8° (1.2 / 1.0 / 0.9 mm slides) and stops 2.6° / 1.0° / 0.2° short of upright; lifted straight up, the front edge meets the front rail after 5.8 / 6.7 / 7.2 mm | docs/verification/export/rock_angle.json (tools/rock_angle.py) |
| Customizer file: exact five-line header, identical geometry (T22) | header exact; volume 116 447.7 mm³ and 8 176 triangles in both files; both STLs re-exported from the package files are identical to the shipped ones | docs/verification/export/customizer_verify.txt, stl_identity.txt |
| Customizer widgets (T25) | PASS — 22 parameters, sliders and menus, help text above each | docs/verification/export/customizer_verify.txt |
| Design review (§2.3) | pictures Review 1–4 approved by the requester on 2026-12-12: "Looks right, make the files" | docs/design_review/REVIEW_RECORD.md |
| All-parts plate and assembled view (T26) | n/a — one component | — |
| Structural review (T24) | see the section above | docs/verification/export/structural_review_T24.md |
| Not verified | physical print, groove fit (test strip), drainage and cleaning in use, tipping forces (estimated), first article in the laboratory | |

Every row was rebuilt after the last geometry change (2026-12-12). A fresh reader checked these documents against the evidence before release (§10.3); its findings were corrected (numbers, wording of estimates, handling instructions, evidence files). Tool versions: `docs/verification/export/tool_versions.txt`.

## ATTACHMENTS
- Files in the package: `slide_drying_rack.scad` (working file), `slide_drying_rack_customizer.scad` (one-file Customizer version), `slide_drying_rack_groove_test.scad` (groove test strip), `slide_drying_rack_context.scad` and `slides_in_place.scad` (pictures only), `common.scad`, `helpers.scad`, `variants.txt`, STLs, renders and sections in `img/`, verification in `docs/verification/export/`, concept and design-review pictures in `docs/`, brief and plan in `brief/`, the skill's scripts in `tools/` (plus `stability_check.py`, `t24_rail_estimate.py` and `rock_angle.py` written for this design; `section_from_stl.py` changed locally to measure walls on the first STL only, so stand-in slides are not reported as walls). None of them contain personal data.
- Designed by Claude (Anthropic) using the MSF 3D printing design skill v1.5.0 — https://github.com/MSF3Dprinting/MSF-3DP-DESIGN-SKILL — for verification and accountability; exporter OpenSCAD 2025.07.18 (Manifold) — recorded in docs/verification/export/EXPORT_LOG.txt and tool_versions.txt.

| Role | Name | Date |
|---|---|---|
| Designed by | Claude (Anthropic), msf-3dp-design skill v1.5.0, for MSF laboratories | 2026-12-12 |
| Product approved by (laboratory advisor) | | |
| Product approved by (IPC advisor) | | |
| Product tested by | | |

## VERSION HISTORY
| Version | Date modified | Modified by | Changes |
|---|---|---|---|
| 0.1 | 2026-12-12 | Claude | Questionnaire with ASCII previews of three layouts — rejected by the requester: "provide better visualization I do not understand these with ASCII symbols" → rendered concept pictures |
| 0.2 | 2026-12-12 | Claude | Concepts A (edge-held rack), B (twin-row A-frame) and C (catalogue copy) as pictures — the requester chose the catalogue principle: "Same as unicat as of principle, but made of one printed part, if needed make it shorter for printability"; then 10 slides in 2 rows of 5 with a built-in drip tray (closed floor), a cut corner at position 1 |
| 0.3 | 2026-12-12 | Claude | Rejected concept: posts with an individual seat per slide (the groove cut open between posts under every slide) — reason given by the requester: "the slides should have the grove not each slides specific stand just a ling grove" |
| 1.0 | 2026-12-12 | Claude | One long slanting groove per row with drain windows; design review approved by the requester; initial documentation, corrected after a fresh reader's check |
| 1.0 (documents revised) | 2026-12-12 | Claude | Catalogue code removed from every file: the printed rack is a different item from the catalogue rack (requester); Internal Ref. N/A; geometry and STLs unchanged |
