---
type: concept
title: "Tyre Temperature Analysis"
aliases: ["tyre temps", "tire temps", "thermal analysis"]
category: tyres
tags: [tyres, telemetry, setup, fundamentals]
created: 2026-05-24
updated: 2026-05-24
---

# Tyre Temperature Analysis

One of the most information-dense channels in telemetry. Three readings per tyre (inner/middle/outer) reveal both setup and driver information simultaneously.

## The Three-Column Read

Each tyre has inner / middle / outer sensors. Read the **gradient** first, then the **absolute level**.

| Pattern | What it means | Fix |
|---------|--------------|-----|
| Inner >> Outer | Too much negative camber | Reduce camber (closer to 0°) |
| Outer >> Inner | Too little negative camber | Increase negative camber |
| Even gradient, all high | Tyre overloaded / overworked | Raise cold pressure, reduce wing, check load distribution |
| Even gradient, all low | Tyre underworked — not in window | Lower cold pressure, check aero balance |
| Left side hot, right cold | Left-hand-dominated track layout | Normal for some tracks; also check brake bias symmetry |

## Absolute Temperature Targets

Temperature windows vary by tyre compound and car class. General reference:

| Class | Optimal range |
|-------|--------------|
| GT3 (slick) | 80–100°C |
| GT4 | 75–95°C |
| GTP/LMP | 85–105°C |
| Formula (slick) | 90–110°C |
| Road/Endurance | 70–90°C |

> **Note:** These are mid-stint steady-state targets. First lap will always be lower.

## iRacing Channel Names

```
LFtempCL / LFtempCM / LFtempCR   — Left Front (Left/Centre/Right of contact patch)
RFtempCL / RFtempCM / RFtempCR   — Right Front
LRtempCL / LRtempCM / LRtempCR   — Left Rear
RRtempCL / RRtempCM / RRtempCR   — Right Rear
```

Note: iRacing uses "CL/CM/CR" as Centre-Left, Centre, Centre-Right of the tyre width. Inner = CL (left side of the car), Outer = CR for left-side tyres. Flip for right-side tyres.

## Pressure Relationship

Hot tyre pressure depends on cold starting pressure and tyre temp. As a rough rule:
- **+1 PSI cold** → **+2–3°C** tyre temperature across the tread
- iRacing reports hot pressure live; use post-session to calibrate cold pressure settings

## Cross-Corner Diagnosis

Compare **diagonal pairs** to detect weight distribution issues:
- **LF + RR** hot vs **RF + LR** cool → cross-weight imbalance (if adjustable)
- Front pair hotter than rear → front-biased setup or brake bias too far forward
- Rear pair hotter than front → overworked rears (too much throttle, too much rear load)

## Related Concepts

- [[wiki/concepts/camber-and-alignment]]
- [[wiki/concepts/tyre-pressure-management]]
- [[wiki/concepts/brake-balance]]
