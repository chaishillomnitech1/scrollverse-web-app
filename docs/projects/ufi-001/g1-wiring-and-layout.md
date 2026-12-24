# UFI-001 G1 — Dimensioned Layout and Wiring Topology
**Status:** PRELIMINARY DRAWING NOTES — DESIGNED, not fabrication release  
**Units:** millimetres unless noted

## Plan view
```text
                 OUTER ENVELOPE Ø600
        ┌─────────────────────────────────┐
        │                                 │
        │   OUTER LED RING CL Ø500        │
        │      ┌───────────────────┐      │
        │      │                   │      │
        │      │   INNER LED       │      │
        │      │   RING CL Ø250    │      │
        │      │      ┌───────┐    │      │
        │      │      │ PORTAL│    │      │
        │      │      │ Ø180  │    │      │
        │      │      └───────┘    │      │
        │      │                   │      │
        │      └───────────────────┘      │
        │                                 │
        └─────────────────────────────────┘
```

Concentric centerlines:
- Outer ring diameter 500; radius 250.
- Inner ring diameter 250; radius 125.
- Portal clear aperture diameter 180; radius 90.
- Outer ring-to-envelope radial margin: 50.
- Inner ring-to-portal radial gap: 35.

## Side elevation (nominal)
```text
                 top of dome +220
                       /\
                      /  \     central dome Ø220
                     /    \
        LED ring  ___/______\___  LED plane (layout TBD)
                 |             |
                 | optical     |  120 deep removable cassette
                 | cavity      |
        _________|_____________|_________  top deck
        |                                  |
        |       electronics tray           |  base plinth 60 high
        |__________________________________|
        <------------- Ø600 --------------->
```

Overall height: 220. Base plinth: 60. Dome rises 160 above base. Portal cassette depth: 120. Exact vertical stack and clearances must be finalized in CAD, including optical panel retention, diffuser thickness, ventilation, connector bends, and service access.

## Power and signal block diagram
```text
       Qualified AC installation
                  |
           MEAN WELL LRS-100-5
                5 V / 18 A
                  |
          DC distribution block
          /         |          \
   protected LED   protected    protected
     branch        logic       sensor branch
      |              |             |
   ring injection  ESP32 DevKitC  VL53L1X
      |              |
   141 RGB pixels  GPIO data
                     |
                  74AHCT125
                     |
                LED DATA IN

Media host: separate certified supply; sends cue events over local interface.
All DC signal references common where required by component manuals.
Physical DC disconnect -> accessible operator control.
```

This is a functional topology only. It is not a terminal-by-terminal wiring diagram, does not specify fuse values or conductor gauges, and must not be used to wire AC mains. Those details require final part datasheets, cable lengths, installation conditions, and qualified review.

## Harness and modularity requirements
- Ring A and Ring B have keyed, labeled service connectors; connector current rating exceeds calculated branch load with engineering margin.
- Power distribution is star-fed; controller pins never carry LED load current.
- LED power injection points are defined after voltage-drop calculation and bench measurement.
- Data lead is kept short; level shifter located near LED data input; ground reference routed with data.
- Controller, sensor and media host use replaceable harnesses.
- Electronics tray can be removed without dismantling the optical cassette.
- Every connector, wire, fuse and module receives a unique label recorded in the as-built index.

## Drawing release requirements
A CAD file and dimensioned PDF are still required before fabrication. Confirm ring track widths, exact LED profile dimensions, base wall thickness, fasteners, mirror retention, ventilation openings, center of gravity, tip resistance, and accessible service clearances. Mark drawing revision, date, author, units and review status.
