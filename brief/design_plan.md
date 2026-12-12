# Design plan — Slide drying rack, 10 slides

Confirmed on 2026-12-12 by the requester (Request Summary, concept card v2). One item family; the user clicks are the design review and the feedback after the print (SKILL.md §2).

| # | Sub-task | Output (file / picture / check result) | Check |
|---|---|---|---|
| 1 | Shared values, helpers, coupon | common.scad, helpers.scad; groove test strip as part="groove_test" (same ridge, groove and window modules) | strip exports and passes check_stl |
| 2 | Model the working file: rack + groove test strip, part menu | slide_drying_rack.scad | lint_customizer.py on the working file |
| 3 | Automated checks | sweep report (chunks merged), random probe, check_stl with sections auto | no FAIL; no specks at defaults |
| 4 | Structural review and tipping | load table, hand estimates, tipping table, section drawings | T24 |
| 5 | Design review — **user click** | render sheet, context view with 10 slides, sections, close-ups | "looks right" or changes → back to 2 |
| 6 | Build pass | slide_drying_rack_customizer.scad (exact header), export.sh release, README, DATASHEET, zip | T1–T27 table filled in |
| 7 | Test strip and first-article feedback (§2.2) — **user click** | confirmed-values table, v1.1 | values confirmed by print |

Rules: building ahead of a physical result is allowed, releasing is not; a change at the design review costs a model edit, never a documentation rewrite; when the turn or the context runs out, deliver what is verified and write STATUS.md.
