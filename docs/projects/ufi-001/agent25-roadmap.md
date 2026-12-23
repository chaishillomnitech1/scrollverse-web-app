# UFI-001 Agent 25 Roadmap and Observatory Handoff
**Status:** DESIGNED / ROADMAP BASELINED — 2026-12-23
**Parent dossier:** docs/projects/ufi-001/README.md
**Tracking issue:** https://github.com/chaishillomnitech1/scrollverse-web-app/issues/32
**Merged foundation:** https://github.com/chaishillomnitech1/scrollverse-web-app/pull/33

## Purpose
Make UFI-001 discoverable in Agent 25 project coordination and preserve one evidence trail across research, prototype decisions, physical test results, and future installation commissioning.

## Agent 25 integration contract
Agent 25's initial responsibility is a read-only project index and evidence resolver. Until a dedicated runtime endpoint and scoped credential are independently configured and verified, this repository is the authoritative human-reviewed project record; no claim is made that Agent 25 has consumed or executed this roadmap.

Required index fields:
- project_id: UFI-001
- canonical_name: Omniverse Gateway
- repository: chaishillomnitech1/scrollverse-web-app
- tracking_issue: #32
- current_phase: G0 research + G1 prototype design
- status: DESIGNED
- evidence_root: docs/projects/ufi-001/
- next_gate: G1 tabletop design review
- prohibited_assumptions: zero-point reactor, antigravity, teleportation, interstellar range, Mach 8+ are fictional/unverified artwork labels, not build specs.

Agent 25 read path:
1. Read this roadmap and README.
2. Read research-register and evidence-index.
3. Read Prototype A BOM, wiring and acceptance tests.
4. Read Prototype B architecture only after tabletop evidence exists.
5. Surface blockers and missing evidence; never silently promote status labels.

## Roadmap and exit criteria

### G0 — Research and requirements (ACTIVE)
Deliverables:
- source register with primary sources and date checked;
- user experience requirements and venue assumptions;
- requirements traceability matrix;
- optical material comparison and LED/controller options;
- open-question and risk review.

Exit criteria:
- each material/component choice tied to source/datasheet or explicitly marked TBD;
- dimensions remain provisional until mockup review;
- no unsupported performance claims.

### G1 — Prototype A design freeze (NEXT)
Deliverables:
- dimensioned drawing and optical stack section;
- exact part-number BOM with datasheets and supplier quotes;
- wiring diagram and power budget;
- controller/media software plan;
- hazard review and build checklist.

Exit criteria:
- independent review of voltage/current/fusing/wire sizing/thermal design;
- final BOM approved by project owner;
- no purchase until approval.

### G2 — Prototype A build and validation
Evidence required:
- build photos/video and as-built drawing;
- measured voltage/current at idle and maximum configured brightness;
- temperature readings at steady state;
- optical depth/viewing-angle observations;
- sensor-to-cue latency;
- restart/network-loss/offline fallback tests;
- firmware/software revisions and defects.

### G3 — Prototype B room-scale design
Deliverables:
- venue survey and audience capacity assumptions;
- modular fabrication and transport plan;
- structural calculations and stamped review where required;
- electrical distribution plan by qualified professional;
- fire/materials, egress, accessibility, sensory and privacy plans;
- maintenance, staffing, emergency and operations handbook.

### G4 — Commissioning
Exit only with venue approvals, inspection records, acceptance test results, operator training, maintenance plan, and signed handover.

## Observatory record model
Every decision/event is append-only and records:
- record_id and project_id;
- event_type: source | decision | design | build | test | defect | change | approval | release;
- created_at (UTC) and author/reviewer;
- statement and status label;
- source URLs, manufacturer document revision, and access date;
- artifact path, commit SHA, or media reference;
- method, conditions, measured values and units (for tests);
- uncertainty/limitations;
- supersedes (if a later correction exists).

Never overwrite historical test results. Corrections are new linked records.

## Operating controls
- Read-only first; no production code or deployment changes in this project.
- No purchase, vendor commitment, or public installation without explicit approval.
- No mains wiring or structural/public-use signoff without qualified professionals.
- No credentials, visitor identity data, or private information in this public evidence folder.
- Keep DESIGNED / PROTOTYPED / TESTED / LIVE distinct and dated.
