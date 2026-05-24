# RaceEngineerBrain

**An AI-powered race engineer knowledge base for sim racing setup development.**

Designed to work with iRacing, Assetto Corsa Competizione (ACC), and Le Mans Ultimate (LMU). Feed in telemetry, setup files, and plain-English driver feedback — get specific, reasoned setup recommendations in return.

> **Status:** Active development. iRacing + BMW M4 GT3 is the current proving ground. ACC and LMU support in progress.

---

## What It Does

RaceEngineerBrain acts as an AI race engineer that can:

- **Analyse telemetry** — parse MoTeC/CSV exports or live iRacing SDK data; identify tyre temperature anomalies, balance issues, and time loss zones by corner
- **Review setup files** — read `.sto` (iRacing) or `.json` (ACC) setup files, cross-reference against known parameter ranges, and flag anything unusual
- **Translate driver feedback** — convert natural language ("the car snaps under braking at T1") into specific setup parameter changes with magnitude and trade-off explanation
- **Build session knowledge** — every session is documented: what the car was doing, what changed, what improved. Knowledge compounds over time.

---

## How It Works

RaceEngineerBrain is structured as an **AI second brain** — a knowledge base that an AI assistant (Claude via [Claudian](https://github.com/anthropics/claude-code) or the Anthropic API) can read and reason over.

```
You drop in:          The brain returns:
─────────────────     ──────────────────────────────────────────
.sto setup file   →   Parameter audit + setup philosophy summary
MoTeC/CSV export  →   Tyre temp analysis + corner-by-corner balance
Driver feedback   →   Specific setup changes (parameter, direction, magnitude, trade-off)
Live iRacing SDK  →   Real-time tyre/brake monitoring + alerts
```

No black-box magic. Every recommendation is explained and traceable to the underlying engineering principle.

---

## Repository Structure

```
RaceEngineerBrain/
├── CLAUDE.md              ← AI operating instructions + full domain reference
├── README.md              ← This file
├── hot.md                 ← Current-state snapshot (updated each session)
├── index.md               ← Master catalog of all knowledge pages
├── log.md                 ← Append-only session/change log
│
├── raw/                   ← Your local data (gitignored — not committed)
│   ├── sessions/          ← Drop telemetry exports here
│   ├── setups/            ← Drop .sto / .json setup files here
│   └── references/        ← Car manuals, setup guides, reference docs
│
└── wiki/
    ├── cars/              ← Per-car setup knowledge and parameter ranges
    ├── tracks/            ← Per-track corner notes, baseline setups, setup tensions
    ├── concepts/          ← Vehicle dynamics theory, engineering principles
    ├── sessions/          ← Session analysis pages (AI-generated after each session)
    └── synthesis/         ← Cross-session insights and setup evolution
```

---

## Getting Started

### Option A — Use with Claude / Claudian (no code required)

1. Clone this repo into your Obsidian vault, or open the folder in Claude Code
2. Drop a setup file into `raw/setups/[car]/[track]/`
3. Tell the AI: *"Read CLAUDE.md and analyse the setup file I just dropped in raw/setups/"*
4. Describe how the car drives. Get setup recommendations.

### Option B — Use with the Anthropic API (coming soon)

A Python tool is planned that will:
- Read from the wiki knowledge base
- Accept telemetry input (CSV/MoTeC, iRacing SDK live)
- Output structured setup recommendations via the Claude API

See the [Issues](../../issues) tab for the current development roadmap.

---

## Current Knowledge Base

### Cars
| Car | Sim | Status |
|-----|-----|--------|
| BMW M4 GT3 | iRacing | ✅ Detailed setup ranges + character notes |
| More to follow | — | Planned |

### Tracks
| Track | Sim | Status |
|-------|-----|--------|
| Watkins Glen — Full Boot with Bus Stop | iRacing | ✅ Corner-by-corner engineering |
| More to follow | — | Planned |

### Engineering Concepts
| Concept | Status |
|---------|--------|
| Tyre Temperature Analysis | ✅ |
| Understeer/Oversteer Diagnosis | ✅ |
| Setup Change Protocol | ✅ |

---

## Contributing

Contributions are very welcome — especially:

- **New car pages** (`wiki/cars/`) — setup parameter ranges, character notes, known quirks
- **New track pages** (`wiki/tracks/`) — corner-by-corner breakdown, setup philosophy
- **Engineering concept pages** (`wiki/concepts/`) — vehicle dynamics, aero theory, tyre science
- **Simulator support** — ACC and LMU parameter documentation, telemetry channel mappings

Please follow the frontmatter format defined in `CLAUDE.md` for all new wiki pages.

---

## Roadmap

- [x] Knowledge base scaffolding (CLAUDE.md, wiki structure)
- [x] BMW M4 GT3 — iRacing car page
- [x] Watkins Glen Full Boot — track page
- [x] Core concept pages (tyres, balance, protocol)
- [ ] Python telemetry parser (MoTeC/CSV)
- [ ] iRacing SDK live integration (`pyirsdk`)
- [ ] ACC setup file parser (JSON)
- [ ] Claude API setup recommendation engine
- [ ] Web UI for non-technical users
- [ ] More car and track pages

---

## License

MIT License — see [LICENSE](LICENSE).

Use it, fork it, build on it. If you make something useful for the sim racing community, share it back.

---

## Acknowledgements

Built with:
- [Anthropic Claude](https://anthropic.com) — the AI reasoning engine
- [iRacing](https://iracing.com) — primary simulator
- The sim racing engineering community whose shared knowledge this builds on
