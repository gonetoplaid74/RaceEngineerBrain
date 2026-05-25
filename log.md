# RaceEngineerBrain — Operation Log

_Append-only. Most recent entry at the top. Never delete past entries._

---

## [2026-05-24] ingest | 1010 iRacing files copied from V:\ NAS

- Script: `scripts/gather-iracing-files.ps1`
- Source: V:\ (NAS — all year folders across V:\Other, V:\Code, V:\Other\iRacing)
- Setups copied: 68 .sto files → `raw/setups/` organised by year (2023, 2024, Unknown)
- Sessions copied: 942 files → `raw/sessions/` organised by year (2020–2026, Unknown)
  - 203 x .ibt (5.90 GB raw telemetry)
  - 378 x .ld + 361 x .ldx (2.73 GB MoTeC data)
- Errors: 0
- Originals on V:\ not deleted
- Watkins Glen setups found: `watkins.sto` (2023), `24S2 SLI DF324 WGC Q01.sto`, `24S2 SLI DF324 WGC S01.sto` (2024)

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
