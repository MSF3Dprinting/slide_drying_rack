# Design brief — Slide drying rack, 10 slides

**Request:** laboratory request for a printed vertical slide drying rack for 10 slides · 2026-12-12 · Brief version 1.0 · The printed rack is a different item from the catalogue rack, so no catalogue code is used for it.
**Written against:** msf-3dp-design skill v1.5.0 · **Personal data:** none (no uploads)

## 1. Item
- Purpose (one line): drain and dry stained microscope slides upright after staining, 10 slides per rack.
- Area of use and users: hospital laboratory, laboratory staff (malaria, TB and other stained smears).
- Criticality (§4): in scope; draft for review (§4.2 — new item in the hospital laboratory). Not on the DO NOT PRINT list: no patient contact, no fluid path to a patient, not part of a device. Safety gate: the requester selected none of the listed cases.
- Existing designs and OEM parts found (§3.1): the MSF catalogue (UNICAT) slide drying rack, vertical, plastic, 10 slides (a different item; its principle and picture only) — vertical rack, slanting groove for 10 slides, about 250 × 50 × 30 mm (catalogue picture: white bar, central ridge with a slanting groove, slides standing on their short end in a line). MSF Printables model 513756 "RACK FOR DRYING SLIDES" (2023) — the requester said it is not related to this design; not used. UNICEF S0001356 (12 positions, slides on blotting paper) seen as background. WHO MM-SOP-07a (Giemsa staining): after rinsing, the slide goes in the drying rack film side down, or vertical with the thick film down, to drain and dry; thick films must never be scraped against the edge of the rack. MSF slides: ELABSLID1-- (76 × 26 mm, 1–1.2 mm) and ELABSLID1FT (frosted, 76 × 26 mm).
- How it is done today, and what goes wrong (the request): where slide racks are missing or insufficient, laboratory staff leave slides flat on benches or improvised supports to dry, increasing breakage, mix-ups and handling difficulties. Validation asked: slide fit, stability, edge finish, drainage and compatibility with the laboratory cleaning procedure.
- Printer: MSF kit printer (Original Prusa MK4S / CORE One), one toolhead; one part within 200 mm.

## 2. Concept (confirmed with the concept card v2, 2026-12-12)
- Principle in one sentence: the slides stand on their short end side by side in one long slanting groove per row (catalogue principle), leaning 12° back on the back rail by gravity; the grooves run along two ridges in a drip tray, open at both ends, with arched drain windows at the groove floor.
- Three numbers (concept card v2, from the quick model and a rough slice): a slide can rock forward about 9–10° before the front rail stops it and comes out only when lifted · the slide's back face rests on the back rail over its bottom 8 mm, its front face (film) touches nothing · the full rack (133 g with 10 slides of 1.0 mm) tips over at 0.7 N front/back or 1.4 N sideways at a slide top. Rack 84 g, 3 h 0 min on an MK4S.
- **Correction after the build checks:** a slide rocks forward 9.4° (1.2 mm), 11.0° (1.0 mm) or 11.8° (0.9 mm), not 9–10°, and the front rail's lip touches the film face 7.2 mm above the slide's bottom end when a slide is rocked forward (at rest the front face touches nothing) — `docs/verification/export/rock_angle.json`. Release slice: 84.13 g, 3 h 1 min 38–39 s (MK4S estimated with the MK4 Input Shaper profile).
- What the current answers exclude: slides wider than 27 mm or narrower than 24 mm; slides thicker than about 2 mm; water flowing through the rack in a sink (closed floor); staining in the rack; more than 10 slides per rack.
- Rejected concepts and the requester's reason (never repeat them):
  1. Questions with ASCII previews of the layouts — "provide better visualization I do not understand these with ASCII symbols" → rendered concept pictures with true-scale sections.
  2. Edge-held rack (concept A, recommended) and twin-row A-frame (concept B) — not chosen; the requester chose the catalogue principle: "Same as unicat as of principle, but made of one printed part, if needed make it shorter for printability."
  3. Posts with an individual seat per slide (groove cut open between posts under every slide) — "Not good, the slides should have the grove not each slides specific stand just a ling grove".
- Design drivers:

| Requester said | Driver for the design |
|---|---|
| "Same as unicat as of principle, but made of one printed part, if needed make it shorter for printability" | one slanting groove, slides in a line; one part ≤ 200 mm → 2 rows of 5 (requester's choice from 4 sizes) |
| "the slides should have the grove not each slides specific stand just a ling grove" | one continuous groove per row, slides placed anywhere along it; no posts, no individual seats |
| drip tray built in, closed floor, tipped out over the sink | tray with a closed floor; the grooves must drain into it → drain windows at the groove floor |
| cut corner at position 1 | 45° cut corner at the front left; no text (IPC) |

- Reference supplied: the UNICAT catalogue picture (found by research); the requester's own idea: the long groove.

## 3. Design assumptions
- Function: hold 10 wet slides upright, leaning, so they drain to their bottom end and dry; rinse water goes into the tray; carry the batch.
- Loads: slide weight ≈ 5 g each (1.0 mm) to 6 g (1.2 mm) on the groove floor (compression of the ridge, along the layers); the lean presses the slide on the back rail with ≈ 0.07 N; a push on a slide top bends a rail about its root (tension across the layers) — limited by the rack tipping over first.
- Load cases for T24: weight; a push on a slide top (front/back, sideways) up to the tipping force, and with the rack held, up to the push that breaks the glass slide; misuse: levering a slide out of the groove; tipping of the free-standing rack (empty and full).
- Cleaned between patients: no — cleaned per laboratory procedure; there are no locks; gravity holds the slides.
- Where it is fixed: free-standing on the bench.
- Mating part: glass slide, rigid; nothing may scrape the film; the film faces the front.
- Fit: groove width 2.4 mm for 0.9–1.2 mm slides (to be confirmed by the groove test strip, 1.8 / 2.1 / 2.4 / 2.7 mm).
- Mating part varies: slide width 25–26 mm, thickness 0.9–1.2 mm; position along the groove free.
- Hardware: none.
- Materials acceptable, in order: PETG white or natural (on the shelf); PLA white or natural indoors below 40 °C when no PETG.
- Environment: room temperature; wiped with Surfanios, bleach 1:10 or IPA; soaked in disinfectant (e.g. 0.5 % chlorine); washed with detergent and water; never autoclaved.
- Print orientation: tray floor on the plate, as used — the slide weight presses the layers together; the rails bend across the layers only under a push on a slide top (T24).
- Components: one part (rack); the groove test strip is a coupon (part menu: rack, groove_test).
- Layout assumptions: film on the front face of each slide; thick film at the bottom end (WHO).

## 4. Shape and size
- Overall size: 174 × 88.4 × 17 mm (slides stand 83 mm tall).
- Features: tray (floor 3 mm, walls 4 mm, rim 17 mm high, R8 outer corners, 45° cut corner 15 mm at the front left = position 1); two ridges 150 × 12.4 mm, tops flush with the rim; one slanted groove per ridge (12°, 2.4 × 8 mm, open at both ends, 0.8 mm lead-in, 0.6 mm end chamfers); 12 pointed-arch drain windows per groove (5 mm wide, 45° roofs); 2 mm fillets floor-to-wall and floor-to-ridge; 8 mm room at the groove ends.

## 5. Parameters the user can change
| Parameter | Default | Range or menu | What it changes |
|---|---|---|---|
| part | rack | rack · groove_test | which part is exported |
| slide_l / slide_w / slide_t | 76 / 26 / 1.2 | 70–80 / 24–27 / 0.8–2 | slide size (sets the groove length and the minimum groove width) |
| per_row | 5 | 2–5 | slides per row (rack length) |
| rows | 2 | one · two | rack width |
| slide_gap | 3 | 1–6 | nominal gap between slides (groove length) |
| lean | 12 | 5–20 | lean of the slides |
| groove_w / groove_d | 2.4 / 8 | 1.6–3.2 / 5–12 | groove width and depth |
| rail_t | 5 | 3.5–8 | rail thickness |
| groove_end | 4 | 2–10 | groove length beyond the end slides |
| drip_h | 6 | 3–12 | drip space under the slides |
| row_dy | 34 | 26–50 | row spacing |
| win_w / win_pitch | 5 / 12 | 0–8 / 8–30 | drain windows |
| floor_t / wall_t | 3 / 4 | 2–5 / 3–6 | tray floor and walls |
| front_room / back_room / end_room | 10 / 24 / 8 | 6–25 / 12–40 / 5–20 | room around the ridges |
| corner_r / mark_cut | 8 / 15 | 5–15 / 0–18 | corners; position-1 mark |
| fillet_r / ridge_r | 2 / 2.5 | 1–4 / 1.5–4 | cleaning fillets; ridge edges |

## 6. Changed from the request
| Request said | Reading taken / change made | Constraint that forced it |
|---|---|---|
| 10 slides, about 250 × 50 × 30 mm | 10 slides in two rows of 5, 174 × 88 × 17 mm | one part ≤ 200 mm (MSF); requester chose 2 × 5 |
| slanting groove | one long groove per row, open at both ends, drain windows | built-in drip tray (requester) |
| plastic | PETG white or natural | shelf; IPC light colour |

## 7. Defaults relied on
- (default) lean 12°; groove 2.4 mm until the test strip; slide gap 3 mm (nominal, slides go anywhere); row spacing 34 mm (fingers reach the back row); drip space 6 mm; film facing the front; one rack STL (quantity not needed; 2 fit on one MK4S plate); approval lab advisor + IPC advisor.

## 8. Flags and approval
- Advisor-consultation flags (§4.3): disinfection and soaking (IPC advisor).
- Approval path: laboratory advisor + IPC advisor.

## 9. Failure consequence and test before use
- If it fails: knocked off the bench, up to 10 wet slides fall and break on the floor — glass splinters with stained blood films (cut and exposure risk during clean-up), samples lost (patients re-sampled, results delayed). A cracked rail lets slides lean further or slip; they stay over the tray.
- Test before use: fit (each groove takes a slide anywhere along it, no jamming, the slide leans back on its own, rocks forward and settles back); function (10 slides in, carry the rack across the room by its ends, nothing moves); drainage (rinse a slide, place it, water runs into the tray, no pool around the slide bottom after 5 min); cleaning (wipe with the site agent, pipe cleaner through each groove, soak once; look for residue in the grooves and windows); edges (run a gloved finger along the rims, groove tops and windows).
- Hold limit: gravity only; the rack tips at 0.7 N front/back, 1.4 N sideways at a slide top — stand it with its back against the wall.

## 10. Open questions
- Groove width — groove test strip result (code 1–4).
