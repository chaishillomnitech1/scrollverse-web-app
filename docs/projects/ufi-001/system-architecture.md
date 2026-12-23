# UFI-001 System Architecture
Status: DESIGNED — conceptual only

## Control flow
Visitor/operator -> proximity sensor and physical controls -> ESP32-class controller -> LED rings and accent lighting.
The controller also sends bounded cue events over a local network to a Raspberry Pi or mini PC, which handles projection/media and audio.
Independent safety path: physical master disconnect for the low-voltage system.

## S1 — Mechanical structure
Modular circular base, ring segments, central dome, removable service panels. Provisional tabletop envelope: 600 mm diameter x 180–250 mm high; dimensions remain subject to stability and optical tests. Room-scale dimensions are TBD pending venue, occupancy, egress, and structural review. No unsupported overhead loads or visitor-climbable surfaces.

## S2 — Optical portal
Candidate stack: rear mirror, controlled LED perimeter, front two-way mirror or optical film. Compare with projection-only alternative. Test reflection depth, brightness, viewing angle, heat, cleaning, edge protection, and accessibility.

## S3 — Lighting and power
Individually addressable low-voltage LED strips/rings. Separate power zones; controller data pin is not a power source. Use correctly rated enclosed supply, fusing, conductor sizing, strain relief, and brightness/current limits. Calculate load from exact component datasheets and verify by measurement.

## S4 — Control and media
ESP32-class controller for deterministic light cues and simple sensors. Media computer for visuals, audio, logging, and orchestration. Local operation must continue without cloud access. Restart returns to low-brightness safe idle; physical disconnect remains available.

## S5 — Sensors and privacy
Begin with non-imaging proximity or time-of-flight sensing. No facial recognition, biometric identification, or visitor recording in the prototype. Store aggregate event counts only if needed; define retention and consent before data collection.

## S6 — Media and accessibility
Looping portal environment, binary/rainbow field, star-map, and craft silhouette. Include captions, low-motion mode, adjustable sound, and non-flashing cues. Pre-rendered local playback is fallback if real-time rendering fails.

## S7 — Evidence and telemetry
Record firmware version, cue version, power-supply model, LED configuration, measured current/temperature, test date/operator, and faults. No credentials or personal visitor data in the public repository.

## Boundaries and failure behavior
Sensor events are bounded inputs. Media computer sends cue IDs and bounded brightness/color parameters. LED controller enforces a maximum brightness/current configuration. Loss of network/media computer must not defeat the physical disconnect or cause full-brightness runaway.

## Open design decisions
LED family/density; reflective film versus two-way mirror; projection versus display; controller board/enclosure; audio hardware/volume; fabrication materials; exact power budget/connectors.
