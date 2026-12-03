---
name: hackathon-refine
description: Wave 4 of HackScout. Improves the Wave 2 ideas using the simulated judges' feedback from Wave 3, within what the builder can actually ship, then re-scores them with the same panel and passes the top 2 or 3 to validation. Use after hackathon-judge-sim.
---

# Hackathon Refine (Wave 4)

Goal: turn judge feedback into stronger ideas without falling into the classic trap of piling on features to please imaginary judges. Improvements must sharpen the idea, stay buildable, and be proven by a re-score.

## Step 0 — Read

Read `03-judge-sim/panel-report.md` and `personas.md`, `02-ideas/project-ideas.md`, `01-recon/00-brief.md`, and `hackathons/_playbook/builder-profile.md` if it exists. If the panel report is missing, stop and recommend `hackathon-judge-sim`.

If the panel report says **low confidence**, weight recon evidence and the rubric more heavily than persona opinions in every decision below, and say so.

## Step 1 — Triage every idea

For each idea, decide one of:

- **Refine:** strong core, fixable drawbacks.
- **Merge:** two ideas whose strengths combine into one clearly better idea (for example idea C's audience with idea E's mechanic). Merge at most once.
- **Drop:** kill signals, or the fixes would take it outside the hard constraints.

Record the reason for each decision.

## Step 2 — Improve

For each idea you keep, work through the panel's ranked improvements, best expected gain per build-hour first. Accept an improvement only if all of these hold:

1. It passes every hard constraint from `00-brief.md`, including buildability within the available time minus the ~25% submission buffer. Re-estimate the build effort after the change.
2. It **sharpens rather than adds**: clearer problem, stronger wow moment, deeper use of the core tech, simpler flow, better story. Adding a feature requires removing or simplifying another, and the idea must still fit in one-line pitch.
3. It doesn't make the idea common: if the concept changed meaningfully, re-run the uniqueness check for it using [references/uniqueness-sources.md](references/uniqueness-sources.md) and record the closest matches.
4. It addresses the persona weights sensibly: don't chase one low-weight persona at the expense of the others.

Also fix the cheap things the panel flagged: unclear title, weak tagline, a wow moment that arrives too late.

## Step 3 — Re-score

Re-run the Wave 3 simulation on the refined ideas only: same personas, same weights, same blind-card format, sub-agents kept independent. Include one calibration card again so drift is visible.

- If the top idea is clear and stable, stop.
- If ranks flipped or a score moved by more than about 10 points for reasons that look shaky, do **one** more improve-and-re-score round. Never more than two rounds in total.
- If an "improvement" lowered the score, revert it.

## Step 4 — Write `04-refined/refined-ideas.md`

- The **top 2 or 3** ideas as full idea cards using [references/idea-card-template.md](references/idea-card-template.md), each with a **change log**: what changed, why, which persona asked for it, and before/after scores.
- A before/after scoreboard for every idea, including dropped and merged ones with their reasons.
- Remaining weaknesses the panel still sees in each finalist, honestly.
- A recommendation of which idea to validate first, and the one-line pitch for each finalist (for Wave 5's 10-second human test).

Recommend `hackathon-validate` next, in a fresh session.
