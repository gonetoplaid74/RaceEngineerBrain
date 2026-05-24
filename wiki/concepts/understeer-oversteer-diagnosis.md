---
type: concept
title: "Understeer and Oversteer Diagnosis"
aliases: ["handling balance", "push", "loose", "tight", "rotation"]
category: vehicle-dynamics
tags: [handling, setup, balance, diagnosis, fundamentals]
created: 2026-05-24
updated: 2026-05-24
---

# Understeer and Oversteer Diagnosis

## Definitions

**Understeer (push/tight):** The front tyres reach their grip limit before the rears. The car goes wide of the intended line. Driver has to reduce throttle or increase lock but neither helps much.

**Oversteer (loose):** The rear tyres reach their grip limit before the fronts. The tail steps out. Driver corrects with opposite lock.

**Neutral:** Both axles reach their limit simultaneously. The ideal baseline to build from.

## Corner Phase Diagnosis

The **phase** of the corner where the symptom occurs tells you which parameter to change.

### Entry (turn-in / braking zone)

| Symptom | Most likely cause | Setup remedy |
|---------|-----------------|-------------|
| Understeer — won't rotate | Too much front downforce relative to rear, brake bias too far forward, front spring too stiff | Move brake bias rearward (-1 to -2 clicks), soften front ARB |
| Oversteer — snaps | Brake bias too far rearward, rear spring too stiff (bouncing off kerbs), rear ride height too high | Move brake bias forward (+1 to +2 clicks), reduce rear ARB |

### Mid-corner (steady-state)

| Symptom | Most likely cause | Setup remedy |
|---------|-----------------|-------------|
| Understeer | Insufficient front downforce, front ride height too high, front camber not optimised | Increase front wing/splitter, lower front ride height, check camber targets |
| Oversteer | Insufficient rear downforce, rear ride height too high, rear camber not generating grip | Increase rear wing, lower rear ride height, adjust rear camber |

### Exit (throttle application)

| Symptom | Most likely cause | Setup remedy |
|---------|-----------------|-------------|
| Understeer — won't drive off | Rear ARB too stiff (locking outside rear), diff too locked, front traction issue | Soften rear ARB, reduce diff preload, check rear camber |
| Oversteer — throttle spin | Diff too open, rear ARB too soft (too much squat), rear traction limited | Increase diff preload/power ramp, stiffen rear ARB slightly |

## Telemetry Indicators

### Understeer signal:
- **Steering angle** increases but **lateral G** does not increase proportionally
- Driver holds excess lock through the corner
- Front tyre temps: outer much hotter than inner (front overloaded, sliding)

### Oversteer signal:
- **Steering correction** (opposite lock) visible in trace
- **Lateral G** drops sharply then recovers (slide event)
- Rear tyre temps: both rears running very hot

## Driver Feedback Translation

Common phrases and their engineering interpretation:

| Driver says | Engineering meaning |
|-------------|-------------------|
| "The car pushes" | Front-limited understeer |
| "It won't turn in" | Entry understeer |
| "It goes wide mid-corner" | Mid-corner understeer |
| "I can't get the power down" | Exit oversteer (throttle) or front wheelspin |
| "The back comes around" | Oversteer (entry or exit) |
| "It snaps on brakes" | Entry oversteer — brake bias too rear |
| "It's nervous" | General oversteer tendency |
| "It's planted but slow" | Too much understeer, sacrificing rotation for stability |
| "I'm fighting it all the way round" | General imbalance, likely both symptoms at different phases |

## Priority of Changes

When diagnosing balance issues, change in this order (least disruptive first):

1. **Brake bias** (instant, free, driver adjustable) — if entry issue
2. **ARB** (front or rear) — broad balance tool
3. **Spring rate** — more targeted, affects ride too
4. **Ride height** — affects aero, handle carefully
5. **Wing angle** — high-speed corners only
6. **Differential** — exit traction specifically
7. **Camber/toe** — precise, affects tyre temps too

> **Rule:** Never change more than 2 things at once. You need to know which change caused which effect.

## Related Concepts

- [[wiki/concepts/tyre-temperature-analysis]]
- [[wiki/concepts/differential-setup]]
- [[wiki/concepts/aerodynamic-balance]]
- [[wiki/concepts/brake-balance]]
- [[wiki/concepts/spring-and-arb]]
