---
name: hackathon-retro
description: Wave 6 of HackScout. After results are announced, compares the entry and the simulated judges' predictions with the real winners, then saves lessons and judge-calibration notes so future runs start smarter. Use when the user shares hackathon results, win or lose.
---

# Hackathon Retro (Wave 6)

Goal: learn from every hackathon so the next one starts with better judgment. Two playbook files carry the learning forward: `lessons.md` (read by recon, ideation and validate) and `judge-calibration.md` (read by judge-sim to correct its personas).

## Step 1 — Gather

- Read `hackathons/<slug>/01-recon/`, `02-ideas/`, `03-judge-sim/`, `04-refined/` and `05-decision/` to recall what was predicted and decided.
- Ask the user for the outcome, any judge feedback or scores, and anything they noticed.
- Research the winning projects (the event's winners page or gallery): what each built, how it was presented, and which rubric criteria it clearly nailed.

## Step 2 — Compare

- What recon predicted about the judges and the rubric vs what actually won.
- Where our idea sat relative to the winners on each criterion.
- Which assumptions held, which failed, and what the spike or human test missed.
- What cost time during the build and the submission.
- **Simulation vs reality:** score the actual winners with the Wave 3 personas (same blind-card format). Did the panel rank them above our entry? Which persona's judgment matched the real outcome, and which missed? Compare any real judge feedback with what the personas said.

Stay honest and specific; avoid generic lessons like "polish more".

## Step 3 — Write `hackathons/<slug>/retro.md`

```markdown
# Retro — <event>
## Outcome
## Winners and why they likely won (with links)
## What recon got right / wrong
## What ideation and validation got right / wrong
## Simulated judges vs real result
## Build and submission: what cost time
## What we'd do differently
```

## Step 4 — Update the playbook

Append three to seven durable lessons to `hackathons/_playbook/lessons.md` (create it if missing). Write each as a rule a future run can apply, tagged with the context it came from:

```markdown
- [<theme>, <judge type>, <event size>] <rule>. (from <event>, <date>)
```

Examples of the right level: "Single-judge educator events reward clarity of the problem over technical depth." "Game jams on Reddit Devvit: daily-replay hooks beat larger content scope."

Before appending, merge with any existing lesson that says the same thing, and note when a new result contradicts an old lesson.

## Step 5 — Update judge calibration

Append persona corrections to `hackathons/_playbook/judge-calibration.md` (create it if missing), at the archetype level so they transfer to future events:

```markdown
- [<persona archetype or judge type>, <theme>] <correction>. (from <event>, <date>)
```

For example: "Busy generalist persona overweighted technical depth; real single-judge educator events rewarded problem clarity." Merge with existing corrections that say the same thing, and flag contradictions.

## Step 6 — Builder profile

If the builder's skills, stack or preferences changed, offer to update `hackathons/_playbook/builder-profile.md` too.
