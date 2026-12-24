# G1 Open Gates — Evidence Required Before Release
**Status:** OPEN — no purchase or fabrication authorization.

## 1. Optical coupon decision
Plaskolite confirms FABBACK See-Thru Mirror Acrylic is available in 0.118 in (3.0 mm) and 0.236 in (6.0 mm) thickness; published transmission range is 5–20%. Public data does not identify a specific transmission grade for this project. Compare 0.118 in acrylic coupons first, then 0.236 in if stiffness/flatness is inadequate; request a polycarbonate alternative for impact/scratch comparison. Compare rear mirror acrylic and glass for flatness, ghosting, weight and edge safety. Test identical LED brightness and enclosure geometry at 0°, 15°, and 30° viewing angles with ambient light recorded. Score depth, contrast, glare, color shift, haze, distortion, cleanability and scratch response. No optical stack is frozen until physical coupons are tested. Source: https://plaskolite.com/catalog/see-thru-mirror-acrylic

## 2. CAD and tolerances
Parametric concept model: cad/ufi001_prototype_a.scad. It is a design study, not a fabrication release. Confirm LED extrusion dimensions, optical retention, actual sheet thickness, fasteners, tray, cable bend radii, ventilation, center of gravity and stability. Provisional non-optical machining target may start at ±1.0 mm only after process review; optical aperture/concentricity tolerances must be based on supplier/process capability and coupon measurements. Generate a reviewed dimensioned drawing before fabrication.

## 3. Electrical calculations
141 pixels × 60 mA = 8.46 A / 42.3 W at 5 V using the published full-white maximum. Preliminary branches: outer 94 pixels = 5.64 A / 28.2 W; inner 47 pixels = 2.82 A / 14.1 W. Use separate protected star-fed ring branches; never route LED current through ESP32 pins, USB or breadboard. Final conductor size and fuse ratings cannot be released until cable lengths, insulation/temp rating, installation method, connector ratings, voltage-drop target and strip revision are known. Measure voltage at first/middle/end pixels at maximum configured load. No wire gauge or fuse value is authorized here.

## 4. PSU thermal/enclosure
LRS-100-5 candidate is 5 V, 18 A, 90 W, natural convection. Apply manufacturer ambient and input-voltage derating curves. The current 220 × 160 × 45 mm tray is unvalidated. Reserve airflow and clearance per exact datasheet/orientation; guard terminals, bond protective earth, provide strain relief and service access. Record ambient and case temperatures at steady state under worst-case load. Qualified reviewer required for mains-side installation.

## 5. Safety/accessibility
Require anti-tip stability, guarded edges, no accessible live terminals, no user-accessible mains wiring, protected optical edges, safe surface temperatures, cable management and fault-safe mode. Review glare, flicker/flashing, motion, sound, seated/standing viewing and sensory modes. Presence sensor is non-imaging; privacy notice required if logging is later introduced. Public venue use requires venue-specific fire/material, electrical, structural, accessibility and egress review.

## 6. BOM/budget approval
No current supplier quote or lead time has been verified. Obtain exact SKU/revision, datasheet, quantity, lead time, shipping/tax, substitution and return terms. Include enclosure, optical samples, machining, fasteners, wiring, connectors, fuses, testing, professional review and contingency. Owner approval required before order.

## Current disposition
G1 remains conditional. Optical selection, fabrication CAD release, final electrical protection, thermal signoff, safety/accessibility review and BOM approval remain OPEN.