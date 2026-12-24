# G1 — Prototype A Design Freeze Baseline
**Status:** CONDITIONAL DESIGN FREEZE — 2026-12-23  
**Project:** UFI-001 Omniverse Gateway  
**Build size:** 600 mm nominal museum-quality tabletop unit  
**Purchase status:** NOT AUTHORIZED  
**Physical status:** NOT BUILT / NOT TESTED

## 1. Design decision
Prototype A is a modular demonstrator intended to become the control/experience core of Prototype B. Preserve replaceable ring modules, removable portal cassette, serviceable electronics tray, standardized power/data interfaces, and an evidence-backed wiring harness. The tabletop unit is not a disposable scale model.

## 2. Dimension baseline (all dimensions nominal; fabrication drawing review required)
- Overall base/envelope: Ø600 mm.
- Base plinth: Ø600 mm × 60 mm high.
- Overall height: 220 mm (base 60 mm + central dome 160 mm).
- Central dome: Ø220 mm × 160 mm high, removable.
- Outer LED ring centerline: Ø500 mm.
- Inner LED ring centerline: Ø250 mm.
- Portal clear aperture: Ø180 mm.
- Portal optical cavity depth: 120 mm, removable cassette.
- LED strip: 60 pixels/m; outer ring 94 pixels (about 1.567 m); inner ring 47 pixels (about 0.783 m); total 141 pixels / about 2.350 m. Purchase candidate is a 3 m reel, leaving 39 pixels for cut samples/spares.
- Electronics tray: provisional 220 × 160 × 45 mm, isolated from optical cavity and ventilated; final fit check against chosen connector bend radii and PSU mounting.
- Service access: underside removable panel; no access requiring the unit to be turned over while powered.

These dimensions define the first CAD envelope. Do not fabricate from this text alone; generate and review dimensioned CAD/2D drawings, tolerance stack, stability, and service clearances before cutting material.

## 3. Optical stack — conditional selection
**Front-to-back candidate stack:**
1. Replaceable 3 mm (0.118 in) Plaskolite FABBACK see-through mirror acrylic, cut as a protected Ø200 mm disc behind a Ø180 mm bezel aperture.
2. Black, non-reflective spacer/tunnel, 120 mm deep, with internal LED spill control.
3. Rear conventional mirror disc, nominal Ø200 mm, mechanically retained and edge-protected.
4. Diffused low-voltage LED halo/ring outside the viewing aperture; no direct view of bare LED dies.

Plaskolite lists thickness choices including 0.118 in and a light-transmission range of 5–20%. Exact grade/transmission must be confirmed on a physical sample. The mirror ratio is not selected by catalog range alone. Run a three-coupon test (available low/mid/high transmission samples where obtainable) under the actual LED geometry and ambient light; score depth, contrast, glare, color, viewing-angle behavior, and readability. If no sample passes, use projection/display aperture as fallback.

**Optical acceptance:** convincing repeated-depth effect at seated and standing eye heights; no exposed sharp edges; no unacceptable glare or disorientation; cleanable and replaceable surfaces.

## 4. Component baseline — exact candidates, not purchase approvals
| Qty | Function | Candidate | Status / evidence |
|---:|---|---|---|
| 1 | Addressable RGB strip | Adafruit NeoPixel Digital RGB LED Strip, black, 60 LED/m, 3 m, Product ID 2506 | Candidate; 5 V; max 60 mA per pixel at full-white; 180 pixels on reel. Cut 141 pixels for two rings; verify delivered LED revision and cut marks. |
| 1 | LED supply | MEAN WELL LRS-100-5 | Candidate; 5 V, 18 A, 90 W. Must be installed inside guarded, ventilated equipment enclosure; final mains connection by qualified person. |
| 1 | LED controller | Espressif ESP32-DevKitC V4, variant ESP32-DevKitC-32E (ESP32-WROOM-32E) | Candidate; classic ESP32 path chosen over ESP32-S3 for WLED maturity; verify exact firmware build and board revision. |
| 1 | Data level shifter | 74AHCT125 quad buffer | Candidate; 3.3 V logic to 5 V LED data interface; verify exact package/pinout and board before assembly. |
| 1 | Presence sensor | ST VL53L1X time-of-flight sensor breakout from a reputable vendor | Candidate; chip supports up to 4 m and up to 50 Hz under specified conditions; actual breakout voltage regulation and I²C logic must be verified. |
| 1 | Media host | Existing mini-PC preferred; Raspberry Pi 5 only if needed | Optional; separate 5 V/5 A USB-C power supply if Pi 5 is selected. Do not load media host from LED rail. |
| 1 | Optical front | Plaskolite FABBACK see-through mirror acrylic, nominal 0.118 in | Sample/grade selection required; no sheet order until coupon test. |
| 1 | Rear mirror | Protected mirror acrylic or glass, nominal Ø200 mm | Compare optical quality, edge safety, flatness and distortion. |
| 2 | LED channels | Aluminum LED profile + diffuser, cut to ring geometry | Select exact profile after fit/thermal test. |
| 1 | Structure | CNC-cut plywood or aluminum subframe with replaceable panels | Material, finish and fire suitability to be reviewed before any public-use version. |
| As req. | Protection | DC disconnect, correctly rated branch fuse(s), terminal blocks, strain relief, enclosure, wire | Ratings and wire gauges TBD after final wiring layout and qualified review. |

## 5. Geometry and ring calculations
Circumference = π × diameter.
- Outer ring: π × 0.500 m = 1.571 m; 94 pixels at 60/m = 1.567 m.
- Inner ring: π × 0.250 m = 0.785 m; 47 pixels at 60/m = 0.783 m.
- Total: 141 pixels; nominal installed strip length 2.350 m.
- 3 m reel: 180 pixels; 39 pixels remain for coupons/spares.

Pixel count and physical pitch must be checked against the actual reel and cut locations before final ring fabrication.

## 6. Power budget — conservative maximum-white estimate
Adafruit's published maximum is 60 mA per RGB pixel at full-white.
- LEDs: 141 × 0.060 A = **8.46 A at 5 V**.
- LED power: 5 V × 8.46 A = **42.3 W**.
- Controller/sensor allowance: reserve up to 1.0 A at 5 V (**5 W**) pending measured board/breakout consumption.
- Design DC load allowance: **9.46 A / 47.3 W**.
- Candidate PSU nameplate: 18 A / 90 W.
- Estimated design utilization: 9.46 ÷ 18 = **52.6% of nameplate current**.
- 80% planning ceiling (not a code rule or substitute for manufacturer derating): 14.4 A. Estimated design load is below this planning ceiling by 4.94 A.

This is a sizing estimate, not a measured load. Confirm MEAN WELL ambient-temperature/input-voltage derating curve, ventilation and mounting orientation. Add actual media-host load separately on its own manufacturer-approved supply. Firmware brightness limiting is an additional control, not a substitute for correctly sized wiring/fuses.

## 7. Wiring topology (functional diagram; not a mains wiring drawing)
- Qualified AC input -> guarded/enclosed LRS-100-5 installation -> 5 V DC distribution block.
- DC distribution -> individually protected LED power branch(es) -> outer and inner ring power injection points.
- DC distribution -> protected low-current controller branch -> ESP32 board.
- ESP32 GPIO -> 74AHCT125 buffer powered from 5 V -> LED data input.
- Common DC reference between controller, buffer, and LED data/power return as required by selected hardware.
- VL53L1X breakout -> ESP32 I²C, with breakout logic voltage confirmed.
- Media host -> separate certified supply; local Ethernet/Wi-Fi/USB or bounded cue protocol to controller.
- Physical DC disconnect accessible to operator; controller safe-idle state on restart or communication loss.

Do not route LED current through ESP32 board, USB connector, breadboard, or controller traces. Power-inject LED rings according to strip manufacturer guidance; use star distribution and short, adequately sized conductors. Place data resistor/capacitor only after confirming strip/controller manufacturer's recommendations and final cable length. Final fuse values, conductor gauge, connector ratings, terminal block ratings and branch topology require calculation against selected wire, installation method, temperature and applicable standards. No exposed mains wiring.

## 8. G1 design-freeze exit checklist
- [ ] CAD/2D drawing with all dimensions, tolerances, mounting points, access and ventilation.
- [ ] Physical mirror coupon test and selected transmission grade.
- [ ] Confirm exact LED reel revision, pixel pitch and cut points.
- [ ] Confirm exact controller firmware support and board pin mapping.
- [ ] Final single-line DC distribution diagram and wiring harness drawing.
- [ ] Fuse/wire/connector calculations reviewed by qualified electrical reviewer.
- [ ] PSU thermal/derating and enclosure ventilation review.
- [ ] Structural stability, tip resistance, material and edge review.
- [ ] Privacy/accessibility review for proximity sensor and visual effects.
- [ ] Project owner approves final BOM and budget before purchase.

## 9. Safety gate
The LRS-100-5 is an enclosed AC/DC supply component with terminal access, not a consumer plug-in adapter. Its AC input, protective earth, enclosure integration, strain relief, guarding and final electrical inspection are not DIY assumptions. Qualified electrical personnel must perform/review mains-side installation. Prototype stays indoors, supervised, low-voltage on the exposed user-facing side, and away from liquids. No public display until venue-specific fire, electrical, structural, accessibility and operating review is complete.

## 10. Status
This document is a conditional design baseline. It does not assert that a mirror coupon has passed, a final drawing exists, wiring has been inspected, parts are purchased, or the unit has been built/tested. A G1 freeze is granted only when the checklist evidence is attached and reviewed.
