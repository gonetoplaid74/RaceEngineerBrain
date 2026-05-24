# RaceEngineerBrain — Hot Cache

_~500-word present-tense snapshot. Rewrite sections when they change. Not a changelog._
_Last updated: 2026-05-24_

---

## Current State

**Phase:** Knowledge scaffolded — ready for first session ingest.
**Active combo:** BMW M4 GT3 @ Watkins Glen Full Boot with Bus Stop (iRacing)
**Primary sim:** iRacing
**Secondary sims:** ACC, LMU (future)
**Owner:** Allan — thousands of laps at WGI, this combo is the baseline proving ground.

Both the car and track wiki pages are now written with real engineering specifics. No sessions have been ingested yet. The next step is feeding in a setup file, telemetry export, or driver feedback.

---

## Active Car: BMW M4 GT3

**Key character traits:**
- Rear-happy RWD; responds to trail braking but can snap on bumpy entries
- ARB is the primary balance tool (not spring rate)
- Diff preload governs exit traction quality at T1 and Boot loop

**Setup starting ranges (WGI):**
- Rear wing: 4–6
- Front/Rear ride height: 55–58mm / 65–70mm (12mm rake)
- Front ARB: 4–6, Rear ARB: 3–5 (front 1 step stiffer than rear)
- Front spring: 95–115 kN/m, Rear spring: 120–145 kN/m
- Tyre pressures: 27.0–28.5 PSI cold → ~30.5–32.0 hot
- Brake bias: 56–57% front starting point

---

## Active Track: Watkins Glen Full Boot with Bus Stop

**Key corners (priority for setup):**
1. **T1 (The Ninety)** — heavy braking, bumpy approach, off-camber exit. Traction out = Esses entry speed.
2. **T8 (Boot loop)** — biggest traction zone mid-lap. Diff and rear ARB critical here.
3. **T2–T4 (The Esses)** — fast and bumpy. Aero balance + springs must be right. Push here = not enough front wing or front ARB too stiff.
4. **T7 (Boot entry)** — fast right sweeper, mid-corner load. Front ARB sensitivity.
5. **Bus Stop** — heavy braking, kerb-riding, exit feeds The Heel.

**Critical setup tensions at WGI:**
- Esses want front ARB stiffer for stability; T1/Boot loop want it softer for rotation
- Resolution: keep front ARB 1 step stiffer than rear; tune balance with wing angle
- Springs soft enough for bumpy Esses surface; stiff enough for aero platform

---

## What To Do Next

1. **Share a setup file** — drop a `.sto` from your iRacing setups folder into `raw/setups/` or paste it. I'll parse the parameters and compare against the reference ranges.
2. **Describe how it drives** — any corner, any complaint. I'll translate to specific setup changes.
3. **Share telemetry** — MoTeC CSV or IBT export from a session. I'll analyse tyre temps, brake trace, and balance across the lap.
4. **Decide architecture** — standalone app vs. Claudian-native? Still open (Q1).

---

## Open Questions

| # | Question | Priority |
|---|----------|----------|
| Q1 | Standalone app or Claudian-native? | High |
| Q2 | What is Allan's current setup baseline for M4 GT3 @ WGI? | High |
| Q3 | What is the primary complaint with the current car feel at WGI? | High |
| Q4 | What is the target use: hotlap, endurance, or both? | Medium |
| Q5 | Live iRacing SDK: Python bridge script? or post-session only? | Low |

---

## Key Files

| File | Purpose |
|------|---------|
| [[RaceEngineerBrain/CLAUDE.md]] | Full operating constitution + domain reference |
| [[RaceEngineerBrain/wiki/cars/bmw-m4-gt3-iracing]] | M4 GT3 setup parameters, character, WGI notes |
| [[RaceEngineerBrain/wiki/tracks/watkins-glen-full-boot]] | Corner-by-corner engineering + setup philosophy |
| [[RaceEngineerBrain/index.md]] | Master catalog |
