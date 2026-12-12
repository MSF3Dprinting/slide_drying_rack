# Lessons learned — Slide drying rack, 10 slides (v1.0)

**Date:** 2026-12-12 · **Workflow / skill version used:** msf-3dp-design v1.5.0 · **Purpose:** what this design taught, and the rule changes it proposes.
**Personal data:** none (no uploads; the request is identified by its item description and date).

## 1. Original request
> Design a lab slide drying rack according to the specs below: Laboratory · [catalogue code left out: the printed rack is a different item] · RACK FOR DRYING SLIDES, vertical, plastic 10 slides · Where slide racks are missing or insufficient, laboratory staff leave slides flat on benches or improvised supports to dry, increasing breakage, mix-ups and handling difficulties. · Picture · Check slide fit, stability, edge finish, drainage and compatibility with the laboratory cleaning procedure.  ·  attachments: none

### Conversation trail
| # | User input | What Claude did |
|---|---|---|
| 1 | The request above | Silent research: the catalogue rack in UNICAT (≈ 250 × 50 × 30 mm, slanting groove, picture seen through the built-in browser — Printables blocked the sandbox and showed a Cloudflare check; the image host worked), MSF Printables 513756, WHO MM-SOP-07a (thick film down, never scraped), ISO 8037-1, MSF slides ELABSLID1--. Picker 1 with ASCII previews of three layouts |
| 2 | "provide better visualization I do not understand these with ASCII symbols" (other questions skipped) | Rendered concept pictures A/B/C with true-scale sections and contact marked; picker 1 again |
| 3 | Catalogue principle, one part, shorter if needed; 513756 not related; drip tray; MSF slides + test strip | Picture of 4 capacities (6, 2 × 5, 8, 10) of the catalogue principle with a drip tray; picker 2 |
| 4 | 2 × 5; safety: none; cleaning: wipe, soak, detergent; PETG; tray closed, tipped out; cut corner; quantity "not sure and irrelevant" | Quick model (posts with a seat per slide), rough slice, tipping; concept card v1 + summary; confirmation picker |
| 5 | "Not good, the slides should have the grove not each slides specific stand just a ling grove" | Remodelled: one long groove per row with drain windows; concept card v2 with the changed numbers in bold; confirmation picker |
| 6 | "Yes, model it" | Brief, plan, sweeps (fixed the cut corner, a window-pitch bug, a rail-top guard), random probes, T24, tipping, review pictures; review picker |
| 7 | "Looks right, make the files" | Customizer file, export, README, DATASHEET, fresh-reader check, zip |
| 8 | "where are the files?" | Sent the zip again, with the two STLs, the Customizer file, README and DATASHEET as separate files |
| 9 | "In the datasheet and document you cannot use the UNICAT code, because it is a different item essentially." | Removed the catalogue code from every file (titles, Internal Ref. N/A, Customizer @name, file headers, brief); geometry unchanged; package rebuilt |

### Requester feedback (verbatim)
| # | Round / version | What the requester said (verbatim) | Topic | What it changed |
|---|---|---|---|---|
| 1 | questionnaire | "provide better visualization I do not understand these with ASCII symbols" | communication | ASCII previews replaced by rendered pictures with true-scale sections |
| 2 | questionnaire | "Same as unicat as of principle, but made of one printed part, if needed make it shorter for printability." | concept | catalogue principle; one part ≤ 200 mm; capacity options shown as pictures |
| 3 | questionnaire | "Not related to the design at all" (Printables 513756) | concept | earlier MSF model ignored |
| 4 | questionnaire | "Not sure and irrelevant" (quantity) | communication | quantity questions are noise for an advisor-level requester |
| 5 | concept card v1 | "Not good, the slides should have the grove not each slides specific stand just a ling grove" | concept | continuous groove per row; drainage moved into windows at the groove floor |
| 6 | package v1.0 | "where are the files?" | package | main files sent as separate cards next to the zip |
| 7 | package v1.0 | "In the datasheet and document you cannot use the UNICAT code, because it is a different item essentially." | package | catalogue code removed from every file; Internal Ref. N/A |

## 2. Outcome in numbers
| Item | Value |
|---|---|
| Question rounds before the Request Summary | 4 picker calls (one repeated with pictures) with 11 decisions; no measurements |
| Concepts built / rejected (and why) | 5 shown (A edge-held, B A-frame, C catalogue copy, posts-and-seats, long groove); C chosen as principle; posts-and-seats rejected (individual stands instead of a long groove) |
| Design review rounds before the files | 1 |
| Values confirmed by coupon / first article | not printed yet |
| Concepts that came from the requester | the long continuous groove (catalogue principle) |
| Worst overhang · bridges documented · thinnest wall · thinnest loaded section | 45.0° (bottom chamfer) · none · 3.0 mm (rim chamfer zone at the top section; 4.0 mm elsewhere) · front rail root 4.15 mm (skin model, across the layers) |
| Tools used | openscad-fast 2025.07.18 (Manifold) for exports, native 2021.01 for pictures; skill scripts; PrusaSlicer 2.7.2; project scripts `stability_check.py`, `t24_rail_estimate.py`, `rock_angle.py` |

## 3. Lessons
### A. Intake and communication
1. ASCII previews inside the picker were not understood, the same as the flange pin "provide visualization then ask". The first picker of a layout question needs rendered pictures in their own message, never ASCII. ↺ FPC 2026, R1
2. A catalogue line with "Picture" in it pointed at the catalogue picture. Research found it on UNICAT: its image host was reachable from the built-in browser while Printables showed a Cloudflare check.
3. "Same as the catalogue principle" meant one continuous groove. A drainage idea that cut the groove into seats was read as "each slide a specific stand" and rejected. When a requester names a reference principle, keep its defining feature visibly intact and solve the extra requirement (drainage) inside it.
4. Unanswered picker questions came back as "the user did not answer". The requester stopped at the first question he could not judge. Put decisive picture questions alone in the first call.
5. A capacity question shown as 4 rendered sizes with their printer limits (6 · 2 × 5 · 8 · 10) was answered in one click.
### B. Design
1. Drip tray plus continuous groove: drain windows through both rails at the groove floor, with the window floor 1 mm below the groove floor and pointed 45° roofs. The water leaves the groove and there is no bridge.
2. A position mark cut at a corner must stay clear of features near that corner. A 15 mm cut corner brought the cavity wall within about 1 mm of the front groove's end (a crevice no check flagged). The cut is now limited by a formula and keeps ≥ 3 mm plus the rounding; its own corner radii are small, so the 45° flat reads as a mark.
3. Tipping of a light rack with tall glass slides: 0.7 N front/back, 1.4 N sideways at a slide top (133 g), so stand it against the wall. Rails bending across the layers have margin 14 at the tipping load; under misuse the glass slide breaks first (margin 2.2–3.2). ↺ TUB 2026 (light racks tip)
### C. OpenSCAD and tooling
1. The random probe found 3 real defects that 103 single-slider cases had passed. Small cut corners gave crossing fillets (82.5° faces, bridges). The windows were placed with the user's pitch instead of the widened one (touching windows, floating rails, islands). A rail top went below 1 mm of flat. ↺ R19
2. `section_from_stl.py` marked the stand-in slide (1.2 mm) as the "thinnest wall" when drawing a part with stand-ins. It now measures walls on the first STL only (local tools/ copy changed).
3. `lint_customizer.py` asks for `all` and `assembly` when a coupon is an entry of the `part` menu. A separate coupon file that `use`s the part file and calls its coupon module keeps the coupon built from the same features and passes the lint. ↺ PRP / ECG 2026
4. Parameters that do not change the geometry (slide length, slide thickness) came back NO EFFECT and moved to [Hidden].
### D. Verification and deliverables
1. The forward-rock angle on the concept card (9–10°) ignored the 0.8 mm lead-in and the slide thickness. A first hand correction (9.3–11.5°) was wrong as well. A pivot model in a script (`tools/rock_angle.py`) gives 9.4° (1.2 mm), 11.0° (1.0 mm) and 11.8° (0.9 mm). It was corrected in the DATASHEET and the brief, and in bold at the hand-off. Script every geometric claim before it goes into a document. ↺ R4
2. The fresh reader found 22 documentation issues while the geometry was right: figures left from earlier runs (83.9 g, "5 g per slide", 0.07 N), "MK4S" for an estimate made with the MK4 Input Shaper profile, estimates not labelled as estimates, "works with the default profile" for a part not printed yet, missing evidence files (test strip check, tool versions, design-review record), and handling claims true only at rest ("the film face touches nothing", "lift straight up"). Write every figure from its evidence file, and run the reader before zipping.
3. A slide lifted straight up out of a slanted groove drags its front-bottom edge on the front rail after 5.8–7.2 mm. The README tells users to lift along the slant.
4. The grooves are open at both ends for pipe-cleaner access, so an end slide pushed along its groove tips into the tray. This is documented as risk R8. Groove-end stops that keep a pipe-cleaner gap are the v1.1 option.
5. The request named a catalogue item by its code, and v1.0 carried that code in its title, Internal Ref., Customizer name and file headers. The requester: the printed rack is essentially a different item, so it must not use the catalogue code. A catalogue code in a request says which catalogue item the print stands in for; it is research input, never the printed item's identity.
6. One zip card was not found ("where are the files?"). Send the STLs, the Customizer file, README and DATASHEET as separate cards next to the zip.

## 4. Proposed changes (tagged (project) until the owner accepts)
### §1 / §3.2 (questionnaire)
> Layout or principle questions are asked with rendered pictures sent in their own message, never ASCII previews in the picker; one decisive picture question per call when the requester is new to the concepts. (project)
### §8.1 (drainage)
> A drip tray with a continuous groove drains through windows in the groove walls at the groove floor (window floor below the groove floor, pointed 45° roofs); never through individual seats when the requester names a continuous-groove reference. (project)
### §9 (position marks on cleaned items)
> A cut-corner mark keeps a stated gap (≥ 3 mm plus the corner rounding) to every feature inside the corner, and small radii at its own corners so it reads as a mark. (project)
### §11–§12 (README, DATASHEET, Customizer header)
> A printed item never carries the catalogue code of the item it stands in for: no code in titles, file headers or the Customizer `@name`; DATASHEET Internal Ref. is N/A (or the printed item's own MSF code when one is assigned). The catalogue item may be named as a reference for its principle, without its code. (project)
### §11 (delivery)
> The hand-off sends the main files (STLs, Customizer file, README, DATASHEET) as separate cards next to the zip. (project)
### §10.3 (pre-review checklist)
> Handling claims in the README (what the held item touches, how it is put in and taken out) are checked with a small geometric script and their evidence file is cited. (project)
### §10.2 section_from_stl.py
> Walls are measured on the first STL (the part); further STLs are stand-ins or mating parts. (project)

## 5. Line for the lessons-learned register (references/lessons.md)
| Slide drying rack, 10 slides (lab, 2026-12) | ASCII picker previews "not understood" → rendered pictures in their own message (↺ FPC); catalogue principle kept literally: a long continuous groove — seats per slide rejected; drip tray + groove → drain windows at the groove floor; a cut-corner mark must stay clear of inner features; random probe found 3 defects 103 single-slider cases passed (↺ R19); coupon as a separate `use` file passes the lint; fresh reader found 22 documentation issues with the geometry right — write figures from evidence files, script handling claims (rock angle, lift path); a printed item never carries the catalogue code of the item it stands in for (Internal Ref. N/A); send the main files next to the zip |

## 6. Still open for this design
- Groove test strip result (code 1–4) and the first article in the laboratory: fit, drainage, tipping, cleaning.
- Readiness levels (proposed: field 3, maker 5, user 3, technology 2, risk 3) to be confirmed by the 3D printing advisor; approvals by the laboratory advisor and the IPC advisor.
