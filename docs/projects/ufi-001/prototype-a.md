# Prototype A — Tabletop Omniverse Gateway
Status: DESIGNED — no hardware purchased or assembled.
Provisional envelope: 600 mm diameter, 180–250 mm high.

## Objective
Prove the signature experience safely before room-scale fabrication: disc silhouette, central portal, concentric light rings, reflected depth, responsive visual cue.

## Physical layout
- Circular base with weighted, non-slip underside.
- Outer removable ring with low-voltage addressable LEDs.
- Central dome with a small infinity-mirror module or projection aperture.
- Removable top shell and ventilated electronics bay.
- Protected cable exit, strain relief, no exposed sharp edges.

## Candidate BOM categories
| Subsystem | Candidate | Selection rule |
|---|---|---|
| Structure | Plywood, acrylic, 3D-printed frame | Stable, repairable, surface/fire suitability reviewed |
| Optics | Mirror, two-way mirror acrylic/glass, film | Compare clarity, distortion, scratch/edge safety |
| Lighting | Addressable 5 V LED ring/strip | Select from datasheet: density, current, heat |
| Control | ESP32 development board | Confirm board/pin compatibility |
| Media | Raspberry Pi or mini PC | Local playback and output resolution |
| Sensors | Time-of-flight/proximity | No imaging or identity capture |
| Power | Certified enclosed low-voltage DC supply | Size after load calculation; fuse branches |
| Safety | Inline fuse, master switch, enclosure, strain relief | Protected wiring and accessible disconnect |

No vendor, price, or exact model is approved at this stage.

## Build sequence
1. Cardboard/foam geometry mockup.
2. Test mirror stack as a separate optical coupon.
3. Bench-test one LED segment with current-limited supply and brightness cap.
4. Add controller and one proximity input; verify deterministic idle/active states.
5. Integrate local media playback and controlled audio.
6. Enclose only after optical/electrical bench checks pass.
7. Photograph and record parts, wiring, firmware, measurements, and test results.

## Acceptance tests
- Optical depth visible from defined viewing positions; no exposed sharp edges.
- No unintended flicker; brightness cap works; restart returns to safe idle.
- Measured current within documented supply, connector, wire, and fuse ratings.
- Temperature remains within manufacturer limits during sustained operation.
- Presence event triggers cue within a documented latency target.
- Loss of media/network does not disable disconnect or cause runaway brightness.
- Low-motion, captions, adjustable audio, and non-flashing modes are usable.

## Required evidence
Assembly photos; wiring diagram/pinout; part numbers/datasheets; firmware/software commit IDs; measured voltage/current/temperature; test date/operator; pass/fail notes and corrective actions.

## Stop conditions
Disconnect power for abnormal heating, odor, smoke, damaged insulation, exposed conductors, liquid ingress, unstable structure, or repeated controller resets. Mains wiring, venue installation, structural attachment, and public use require qualified professionals and applicable code review.
