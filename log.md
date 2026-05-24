# RaceEngineerBrain — Operation Log

_Append-only. Most recent entry at the top. Never delete past entries._

---

## [2026-05-24] wiki | BMW M4 GT3 + Watkins Glen Full Boot pages created

- Car page: [[wiki/cars/bmw-m4-gt3-iracing]] — character, setup ranges, WGI-specific notes
- Track page: [[wiki/tracks/watkins-glen-full-boot]] — corner-by-corner engineering, setup philosophy, known gotchas
- Index updated with both pages
- hot.md updated with active combo summary
- Status: ready for first session ingest (setup file, telemetry, or driver feedback)

## [2026-05-24] init | Brain created

- Structure scaffolded: `raw/`, `wiki/cars/`, `wiki/tracks/`, `wiki/concepts/`, `wiki/sessions/`, `wiki/synthesis/`
- CLAUDE.md written with full domain reference: iRacing telemetry channels, .sto format, .json ACC format, LMU overview, driver feedback translation table, tyre temp analysis, setup parameter engineering table
- Brain scope: iRacing (primary), ACC, LMU
- Telemetry inputs planned: iRacing SDK live, MoTeC/CSV exports, setup file uploads
- `index.md`, `log.md`, `hot.md` initialised
- Status: awaiting first session ingest or setup file upload
