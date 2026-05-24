---
type: concept
title: "Setup Change Protocol"
aliases: ["setup process", "engineering workflow", "change management"]
category: operational
tags: [process, setup, methodology, fundamentals]
created: 2026-05-24
updated: 2026-05-24
---

# Setup Change Protocol

A systematic approach to setup development that ensures changes are legible and reversible.

## The Golden Rules

1. **One problem at a time.** Fix the worst issue first. Do not chase secondary problems until the primary one is resolved.
2. **Change one thing at a time.** Maximum two related parameters per outing (e.g. front and rear tyre pressure together is fine; tyre pressure + spring rate + wing angle is not).
3. **Baseline before experimenting.** Record the current setup before changing anything. If it all goes wrong, you can return.
4. **Understand the trade-off.** Every change that helps one thing hurts another. Know what you're sacrificing.
5. **Validate over multiple laps.** Don't judge a change on a single flying lap. Tyre temp data needs 3+ laps to stabilise.

## The Change Loop

```
OBSERVE (telemetry + driver feedback)
    ↓
DIAGNOSE (which phase, which axle, which parameter)
    ↓
HYPOTHESISE (one change, expected effect)
    ↓
CHANGE (record before/after)
    ↓
VALIDATE (minimum 3 laps)
    ↓
EVALUATE (did it fix the primary symptom without creating a new one?)
    ↓
→ YES: update setup baseline, move to next issue
→ NO: revert and try alternative hypothesis
```

## Setup File Versioning

Within the vault, name setup files as:

```
raw/setups/[car]/[track]/[YYYY-MM-DD]-v[N]-[descriptor].sto
```

Examples:
```
raw/setups/gt3-911/spa/2026-05-24-v1-baseline.sto
raw/setups/gt3-911/spa/2026-05-24-v2-softer-rear-arb.sto
raw/setups/gt3-911/spa/2026-05-25-v3-more-front-wing.sto
```

Every version gets a corresponding session page documenting what changed and why.

## Communicating Setup Changes

When Claudian recommends a change, it will always include:

| Field | Example |
|-------|---------|
| **Parameter** | Rear anti-roll bar |
| **Direction** | Softer (reduce) |
| **Magnitude** | -1 click (from 4 to 3) |
| **Expected effect** | Less mid-corner exit oversteer; more rear compliance on kerbs |
| **Trade-off** | Slightly more body roll; may increase mid-corner understeer if front ARB is already stiff |
| **Confidence** | High / Medium / Low |
| **Source** | Tyre temp data / Driver feedback / Engineering theory |

## Post-Session Review Checklist

After every session, answer these questions before closing the session page:

- [ ] What was the primary handling complaint at the start of the session?
- [ ] What changes were made and in what order?
- [ ] Did each change produce the expected effect?
- [ ] What is the final balance like (understeer/neutral/oversteer)?
- [ ] Are tyre temperatures in window and even across the contact patch?
- [ ] What is the #1 remaining issue to address in the next session?
- [ ] Is the current setup saved and labelled?

## Related Concepts

- [[wiki/concepts/understeer-oversteer-diagnosis]]
- [[wiki/concepts/tyre-temperature-analysis]]
