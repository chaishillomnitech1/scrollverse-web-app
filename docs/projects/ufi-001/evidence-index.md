# UFI-001 Evidence Index
**Status:** G1 CONDITIONAL DESIGN BASELINE — 2026-12-23
**Rule:** This is an index, not a claim that physical testing has occurred.

## Canonical project records
| ID | Record | Location | Current status |
|---|---|---|---|
| UFI-DOC-001 | Project charter and gates | README.md | DESIGNED |
| UFI-RES-001 | Initial research register | research-register.md | DESIGNED / source review initiated |
| UFI-ARCH-001 | System architecture | system-architecture.md | DESIGNED |
| UFI-PRA-001 | Prototype A concept | prototype-a.md | DESIGNED |
| UFI-RISK-001 | Initial risk register | risk-register.md | INITIAL |
| UFI-ROAD-001 | Agent 25 roadmap | agent25-roadmap.md | DESIGNED |
| UFI-BOM-001 | Prototype A component options | prototype-a-bom.md | PROPOSED |
| UFI-PRB-001 | Prototype B room-scale architecture | prototype-b.md | DESIGNED |
| UFI-G1-001 | G1 modular tabletop design baseline | g1-design-freeze.md | CONDITIONAL DESIGN FREEZE |
| UFI-G1-002 | Dimensioned layout and wiring topology | g1-wiring-and-layout.md | PRELIMINARY / NOT FOR FABRICATION |

## Source register
| ID | Source | What it supports | Limitation |
|---|---|---|---|
| SRC-001 | https://www.laurens.art/case-study/parabox/ | Mirrored enclosure, LED/control and interactive art precedent | One case study; not a UFI craft or propulsion validation |
| SRC-002 | https://www.imaginationthatworks.com/work/otherworld-philadelphia/ | Professional immersive attraction integration precedent | Vendor case study; attraction scale not a prototype bill of materials |
| SRC-003 | https://polygonfuture.studio/Gabriel-Pulecio-Infinity-Portal | Infinity portal design and interaction precedent | Studio case study; component details require confirmation |
| SRC-004 | https://lightswitch.net/portfolio/view/numbers-in-nature | Museum lighting, projection and reflected-space precedent | Project-specific lighting design |
| SRC-005 | https://anthonysfeir.com/spectral-resonance-matrix | Modular mirrored installation precedent | Artist portfolio; not a safety certification |
| SRC-006 | https://kno.wled.ge/basics/compatible-controllers/ | ESP32-family controller support and level-shifting guidance | Compatibility guidance includes version/board caveats; verify exact firmware build |
| SRC-007 | https://docs.espressif.com/projects/esp-dev-kits/en/latest/esp32/esp32-devkitc/user_guide.html | ESP32-DevKitC V4 / ESP32-WROOM-32E board identity and power options | Exact board revision and supplier SKU must be verified |
| SRC-008 | https://www.adafruit.com/product/2506 | 60 LED/m 5 V RGB strip, 60 mA/pixel maximum, 3 m product option | Confirm reel revision, pixel pitch and cut marks on receipt |
| SRC-009 | https://learn.adafruit.com/adafruit-neopixel-uberguide | NeoPixel current estimation at maximum white | Use product-specific data and actual measurements |
| SRC-010 | https://www.meanwell.com/Upload/PDF/LRS-100/LRS-100-spec.pdf | LRS-100-5 output rating, protections and derating information | Component supply; final equipment installation and mains connection require qualified review |
| SRC-011 | https://assets.nexperia.com/documents/data-sheet/74AHC_AHCT125.pdf | 74AHCT125 logic-buffer specifications | Confirm exact package, pinout and layout |
| SRC-012 | https://www.st.com/resource/en/datasheet/vl53l1x.pdf | VL53L1X ToF sensor range, timing and electrical characteristics | Breakout board may add regulator/level shifting; verify module variant |
| SRC-013 | https://plaskolite.com/catalog/see-thru-mirror-acrylic | FABBACK see-through mirror acrylic, thickness/transmission options | Coupon test required; exact grade/transmission not selected |
| SRC-014 | https://www.raspberrypi.com/products/raspberry-pi-5/ | Optional media-host capabilities | Pi 5 not required for first LED/optics proof |
| SRC-015 | https://science.nasa.gov/uap/faqs/ | Evidence discipline for UAP-related public claims | Does not evaluate UFI-001 installation hardware |

## Decision log
| ID | Date | Decision | Rationale | Status |
|---|---|---|---|---|
| DEC-001 | 2026-12-23 | Build tabletop demonstrator before room-scale installation | Reduce cost and uncertainty; validate optics, controls, thermal and power behavior first | APPROVED AS SEQUENCE |
| DEC-002 | 2026-12-23 | Use non-imaging presence sensing for first prototype | Minimize privacy risk and simplify interaction | PROPOSED |
| DEC-003 | 2026-12-23 | Treat UFI-757A technical labels as fictional inspiration | No independent engineering evidence supplied | ADOPTED EVIDENCE RULE |
| DEC-004 | 2026-12-23 | Separate LED controller from media computer | Deterministic lighting and independent media playback/fallback | PROPOSED ARCHITECTURE |
| DEC-005 | 2026-12-23 | Make 600 mm Prototype A a modular museum-quality demonstrator and future control core | Preserve reusable interfaces and avoid disposable miniature | ACCEPTED DESIGN DIRECTION |
| DEC-006 | 2026-12-23 | Use two concentric LED tracks, Ø500 and Ø250 mm, with 141 pixels total | Fits within a 600 mm envelope and keeps replaceable ring modules | CONDITIONAL ON CAD / STRIP FIT |
| DEC-007 | 2026-12-23 | Use ESP32-DevKitC V4 / WROOM-32E candidate rather than ESP32-S3 for first WLED build | WLED docs list S3 as experimental; classic ESP32 is the lower-risk candidate | PROPOSED |
| DEC-008 | 2026-12-23 | Separate media-host power from high-current LED rail | Reduce interaction between media and LED load; simplify fault isolation | DESIGN RULE |

## Preliminary power calculation
- 141 RGB pixels × 0.060 A/pixel = 8.46 A maximum LED estimate.
- 8.46 A × 5 V = 42.3 W LED estimate.
- Reserve 1.0 A at 5 V for controller/sensor allowance pending measurement.
- Preliminary DC load allowance = 9.46 A / 47.3 W.
- Candidate LRS-100-5 = 18 A / 90 W; estimated utilization = 52.6% of nameplate.
These are design estimates only. They are not measured values or a final fuse/wire calculation.

## Physical test ledger
No physical build or measurements are recorded as of this index date.
| Test ID | Test | Result | Evidence |
|---|---|---|---|
| — | — | NOT RUN | No prototype exists yet |

## G1 exit status
- [x] Modular 600 mm design direction accepted.
- [x] Provisional dimensions and ring geometry documented.
- [x] Candidate components and sourced datasheets recorded.
- [x] Preliminary power estimate recorded.
- [ ] Mirror coupon comparison and final optical grade.
- [ ] CAD/2D fabrication drawing and tolerance review.
- [ ] Final wire/fuse/connector calculations by qualified reviewer.
- [ ] PSU thermal/derating and enclosure ventilation review.
- [ ] Safety and accessibility review.
- [ ] Owner approval of final BOM and budget.

## Change control
Append new records; do not rewrite past test outcomes. If a source changes, add a dated review entry and preserve the prior citation. Any status promotion requires evidence and reviewer/date.
