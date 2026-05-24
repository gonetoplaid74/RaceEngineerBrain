---
type: car
title: "BMW M4 GT3"
sim: iRacing
class: GT3
aliases: ["M4 GT3", "BMW GT3", "M4"]
tags: [GT3, BMW, iRacing, RWD, turbocharged]
setup_parameters: [front-wing, rear-wing, ride-height, spring-rate, arb, camber, toe, caster, brake-bias, tyre-pressure, differential]
created: 2026-05-24
updated: 2026-05-24
---

# BMW M4 GT3 (iRacing)

## Car Overview

| Attribute | Detail |
|-----------|--------|
| Class | GT3 |
| Drive | Rear-wheel drive |
| Engine | 3.0L I6 Twin-Turbo (S58) |
| Aero | Front splitter + flap / Rear adjustable wing |
| Suspension | Double-wishbone front and rear |
| Brakes | Carbon-ceramic, adjustable bias |
| Diff | Mechanical LSD (adjustable preload + ramp) |
| Tyre | Pirelli DHD2 (iRacing GT3 spec) |

## Character and Tendencies

The BMW M4 GT3 in iRacing leans **rear-happy** relative to mid-field GT3 cars like the Ferrari 296 or Porsche 992. Key traits:

- **Entry rotation**: Strong — responds well to trail braking. Can snap into oversteer if brake bias is too far rearward on rough/bumpy entries.
- **Mid-corner**: Planted when aero is dialled in; sensitive to ride height changes at speed.
- **Exit**: Needs careful diff management. Too-open diff produces wheelspin and exit oversteer in slow corners; too-locked kills rotation.
- **Sensitivity**: The M4 GT3 responds more to **ARB changes** than spring rate compared to some GT3 peers. Front ARB is the primary balance tool.

## Setup Parameter Ranges (iRacing)

### Aerodynamics

| Parameter | Min | Max | Typical WGI | Notes |
|-----------|-----|-----|-------------|-------|
| Front flap angle | Low | High | Medium | Adjust via front aero setting |
| Rear wing angle | 0 | 9+ | 4–6 | Higher = more downforce + drag |
| Front ride height | 50mm | 65mm | 55–58mm | Lower = more front aero grip |
| Rear ride height | 60mm | 78mm | 65–70mm | Controls rake and aero balance |

> **Rake**: Rear ride height > front ride height = positive rake. The M4 GT3 benefits from moderate rake (10–15mm difference). Too much rake loads the rear aerodynamically but can induce push at high speed.

### Suspension — Springs

| Corner | Soft range | Stiff range | Typical WGI |
|--------|-----------|-------------|-------------|
| Front spring | ~80 kN/m | ~140 kN/m | 95–115 kN/m |
| Rear spring | ~100 kN/m | ~180 kN/m | 120–145 kN/m |

- WGI has bumpy sections (Esses, Boot infield) → don't go too stiff
- Rear stiffer than front is normal for RWD GT3 for aero platform stability

### Suspension — Anti-Roll Bars

| Parameter | Range | Typical WGI | Direction |
|-----------|-------|-------------|-----------|
| Front ARB | 0–9 | 4–6 | Lower = more front grip, more roll |
| Rear ARB | 0–9 | 3–5 | Lower = more rear grip on exit |

> **Primary balance tool**: Start with ARB before touching springs. +1 front ARB = more understeer. +1 rear ARB = more oversteer (less rear traction).

### Alignment

| Parameter | Typical range | Typical WGI | Notes |
|-----------|--------------|-------------|-------|
| Front camber | -3.0° to -4.5° | -3.5° to -4.0° | More negative = more grip in fast corners, more inner wear |
| Rear camber | -2.0° to -3.5° | -2.5° to -3.0° | |
| Front toe | -0.05° to +0.15° | ~0.05° out | Small toe-out adds turn-in response |
| Rear toe | +0.10° to +0.30° | ~0.15° in | Toe-in = stability; too much = sluggish rotation |
| Front caster | Fixed or narrow range | — | Higher caster = more camber gain in steering; better feel |

### Tyres

| Parameter | Cold pressure target | Notes |
|-----------|---------------------|-------|
| Front | 27.0–28.5 PSI | Aim for 30.5–32.0 PSI hot |
| Rear | 27.0–28.5 PSI | Aim for 30.5–32.0 PSI hot |

> **Tyre window (Pirelli DHD2):** 80–100°C optimal. Monitor inner/middle/outer gradient.
> iRacing reports hot pressure in real-time — use post-session to back-calculate cold targets.

### Brakes

| Parameter | Range | Typical start | Notes |
|-----------|-------|--------------|-------|
| Brake bias | 50–62% front | 55–57% | Higher = better stopping power, risk of front lock |
| Brake pressure | Adjustable | Max or near-max | Adjust bias, not pressure, for balance |

### Differential

| Parameter | Range | Typical WGI | Effect |
|-----------|-------|-------------|--------|
| Preload (coast) | Low–High | Medium-low | Higher = more stable on entry, less rotation |
| Power ramp | Low–High | Medium | Higher = more traction on exit |
| Coast ramp | Low–High | Medium-low | Affects braking rotation |

> **Rule of thumb**: Start with medium preload. If exit oversteer persists, increase preload. If the car won't rotate at all, reduce preload and check rear ARB first.

## Known Issues and Gotchas

1. **Bumpy corners**: The M4's suspension can get caught out over kerbs and bumps with a stiff setup. Softer springs help on tracks with poor surfaces.
2. **Tyre heat in rears**: RWD + turbocharged = rear tyres tend to overheat first in long runs. Monitor rear inner temps.
3. **Brake balance shifts**: As tyres heat up and brakes bed in during a stint, the car can become slightly more nose-heavy. Many drivers add 1 click of rear bias after the first few laps.
4. **Dirty air sensitivity**: In traffic, the reduced front downforce means more understeer. Be aware the setup may feel different in clean air vs. traffic.

## Baseline Setup Philosophy for WGI Full Boot

→ See [[wiki/tracks/watkins-glen-full-boot]] for corner-by-corner detail.

**Balance target:** Neutral to very slightly oversteering on entry, neutral on exit.
**Downforce level:** Medium-high (the track rewards both high-speed stability in the Esses/Boot and mechanical grip in slow corners).
**Key sensitivities:** Front ARB controls Esses balance; diff controls Boot loop exit and T1 exit.

## Related Pages

- [[wiki/tracks/watkins-glen-full-boot]]
- [[wiki/concepts/understeer-oversteer-diagnosis]]
- [[wiki/concepts/tyre-temperature-analysis]]
- [[wiki/concepts/setup-change-protocol]]
