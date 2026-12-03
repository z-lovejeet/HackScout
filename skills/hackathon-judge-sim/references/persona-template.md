# Persona template

One block per persona in `03-judge-sim/personas.md`.

```markdown
## Persona: <name or archetype> — [Real judge] or [Synthetic]
**Weight:** <share of the panel, e.g. 0.30> · **Evidence strength:** strong / moderate / weak / none (synthetic)

**Background:** <role, field, country — real judges only, each with its recon source>
**What they value most:** <ranked list; each item cites a recon finding or the rubric>
**Pet peeves:** <what makes them mark down; cite evidence or mark as archetype assumption>
**Time per entry:** <minutes>, **looks at first:** <thumbnail / tagline / video / live link / repo>
**Scoring tendencies:** <harsh or generous on which criteria, and why>
**Corrections applied:** <from judge-calibration.md or Step 4 re-calibration, with reason>

**Instruction to the simulator:** You are <persona>. Judge only what is on each card, the way
this person would, within <minutes> minutes per entry. Use the merged scorecard. Don't be
polite; be accurate.
```
