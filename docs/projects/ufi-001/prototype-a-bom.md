# Prototype A — Component Options and Candidate BOM
**Status:** PROPOSED — no exact parts approved, no purchases authorized
**Design envelope:** nominal 600 mm diameter x 180–250 mm high; provisional only.

## 1. Selection strategy
Build the minimum compelling demonstrator: one controllable LED ring, one small infinity-mirror optical module, a microcontroller, one non-imaging proximity sensor, a local media source, and a protected low-voltage supply. Add complexity only after the basic optical and control behavior is measured.

## 2. Candidate bill of materials
| Qty | Subsystem | Candidate / option | Selection notes | Status |
|---:|---|---|---|---|
| 1 | Base/frame | CNC-cut plywood or modular 3D-printed frame | Prototype geometry and service access first; review material fire/heat suitability before public use | TBD |
| 1 | Diffuser/LED channel | Aluminum LED profile with diffuser | Mechanical protection and heat spreading; profile temperature must be checked | TBD |
| 1 set | Portal optics | Plaskolite FABBACK see-thru mirror acrylic or small two-way mirror coupon + conventional rear mirror | Vendor lists 5–20% light transmission; compare samples at intended brightness/viewing angle | Candidate |
| 1 | LED ring | Addressable 5 V strip/ring, selected after LED chipset and current datasheet review | Avoid selecting by appearance alone; document pixel count, maximum current and injection points | TBD |
| 1 | Controller | ESP32 development board supported by current WLED release, or equivalent custom firmware board | Confirm exact board support and data-level requirements; no board model locked yet | Candidate |
| 1 | Data interface | Logic-level shifter appropriate to selected LED voltage/data protocol | WLED notes level shifting is required for reliable data transmission in relevant setups | Required if specified by LED/controller combination |
| 1 | Media computer | Existing mini PC / Raspberry Pi 5 option | Pi 5 offers dual 4Kp60 HDMI; official guidance recommends 5V/5A and active cooling for demanding use | Optional for first optical test |
| 1 | Sensor | Non-imaging time-of-flight/proximity module | Confirm range, field of view, ambient-light behavior and interface voltage | TBD |
| 1 | Power | Certified enclosed low-voltage DC supply sized from measured load | Separate LED and logic power domains where appropriate; supply rating not guessed | TBD |
| As needed | Protection | Branch fuses, correctly rated conductors/connectors, master disconnect, strain relief, enclosure | Engineer from load calculation and applicable standards | Required |
| As needed | Storage/media | microSD/SSD and local playback assets | Offline-first operation; avoid cloud dependency | TBD |
| 1 | Audio | Small powered speaker or existing audio output | Adjustable level and mute control | Optional |

## 3. Controller and media recommendation
**Preferred architecture:** ESP32-class controller for LEDs and simple sensors; a separate local computer for visuals/audio if projection is needed. This avoids asking a microcontroller to render high-resolution media. Start with controller-only lighting and a small optical coupon; add Raspberry Pi 5 only when the portal needs independent high-resolution video or dual display. Pi 5 supports dual 4Kp60 HDMI but needs an adequate 5V/5A supply and cooling under sustained loads.

WLED is a strong candidate for the first LED proof-of-concept. Its controller guidance calls out level shifting, appropriate cable cross-section/contact quality, fusing, intermediate power feeds, and heat management. Exact values depend on the chosen strip and installation.

## 4. Optical selection test
Compare at least three coupons:
A. Standard rear mirror + see-through mirror acrylic.
B. Standard rear mirror + optical infinity-mirror film.
C. Projection/display aperture without front mirror.

Record:
- apparent depth and number/clarity of reflections;
- transmission and reflected brightness;
- viewing angle and ambient-light sensitivity;
- color shift, haze, scratches and distortion;
- glare and accessibility observations;
- cleaning method, edge protection and temperature.

The Plaskolite product page lists 5–20% light transmission for its see-through mirror acrylic. Do not assume that percentage alone determines the best result; test physical samples in the actual enclosure.

## 5. Power and wiring design inputs
No wattage, fuse, conductor gauge, or supply model is approved until the exact LED product and pixel count are selected.

Calculate LED load from the manufacturer's maximum-current specification:
- I_LED,max = pixel_count × manufacturer_max_current_per_pixel (or use the vendor's specified maximum for the complete strip).
- Add controller, sensor and media loads as separate line items.
- Choose supply capacity and branch protection using applicable engineering margin and local electrical requirements.
- Determine power injection locations from strip voltage-drop/current guidance; do not feed a long high-current strip only through controller terminals.
- Use the required logic-level interface, common reference where the chosen architecture requires it, strain relief, insulated enclosures, and a physical disconnect.
- Verify actual current and temperature with instruments during staged bench tests.

The first prototype remains low-voltage DC using a certified enclosed supply. No exposed mains wiring.

## 6. Purchase gate
Before ordering, complete exact manufacturer part numbers, datasheets, supplier/price/date, quantity, shipping/tax, compatibility check, returnability, and owner approval. This document is a candidate BOM, not an authorization to buy.
