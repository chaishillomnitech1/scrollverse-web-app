# UFI-001 Risk Register
Status: INITIAL — review required before fabrication.

| ID | Risk | Initial control | Gate |
|---|---|---|---|
| R-01 | LED load exceeds supply/wire/connector/fuse ratings | Datasheet calculation, branch fusing, current limit, measurement | G1/G2 |
| R-02 | Heat accumulates in dome | Ventilation, sustained-run thermal test, manufacturer limits | G1/G2 |
| R-03 | Mains exposure | Certified low-voltage DC for prototype; electrician for mains | All |
| R-04 | Mirror breakage/sharp edges | Protected acrylic for early build; edge trim/guarding | G1/G2 |
| R-05 | Tip/collapse/climbing | Stable weighted base; structural review at scale | G3/G4 |
| R-06 | Trip hazards/blocked egress | Cable management and venue egress review | G3/G4 |
| R-07 | Flashing/glare/disorientation | Low-motion, non-flash mode, brightness control, warnings | G1/G4 |
| R-08 | Privacy intrusion | Non-imaging sensors; no biometrics; data minimization | G1/G4 |
| R-09 | Network/media failure | Local playback, safe idle, physical disconnect, offline test | G2/G4 |
| R-10 | Concept art mistaken for verified UAP engineering | Label speculative inspiration; separate art from test evidence | All |
| R-11 | Premature procurement/unverified vendor claims | No purchase before requirements and sourced BOM approval | G1 |
| R-12 | Public installation lacks approvals | Venue-specific fire, accessibility, electrical, structural, insurance review | G3/G4 |

## Mandatory stop-work triggers
Smoke, odor, arcing, damaged insulation, liquid ingress, abnormal heat, repeated power cycling, any load beyond documented ratings, unstable structure, compromised egress, unreviewed mains wiring, or unapproved public access.

## Change control
Changes to power, materials, geometry, firmware, or visitor access trigger review of affected risks. Every mitigation links to a test, inspection, or approved design artifact. Unknowns remain OPEN, not silently resolved.
