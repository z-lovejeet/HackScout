---
name: hackscout
description: Entry point of HackScout, which finds the project idea with the maximum chance of winning a specific hackathon, for any theme (AI, games, 3D, crypto, hardware). Use when the user shares a hackathon link or asks for a winning idea; runs the six waves in order.
---

# HackScout (pipeline entry point)

HackScout turns a hackathon page into the project idea with the maximum chance of winning that specific hackathon, plus a build brief, and then learns from the results. It runs in six waves. Each wave is its own skill so it can run in a fresh session with a clean context:

| Wave | Skill | Reads | Writes |
|---|---|---|---|
| 1 | `hackathon-recon` | hackathon link or text, builder profile | `01-recon/` research pack |
| 2 | `hackathon-ideation` | `01-recon/` | `02-ideas/project-ideas.md` |
| 3 | `hackathon-judge-sim` | `01-recon/`, `02-ideas/` | `03-judge-sim/` personas, calibration, scores, critique |
| 4 | `hackathon-refine` | `03-judge-sim/`, `02-ideas/` | `04-refined/refined-ideas.md` (top 2–3, re-scored) |
| 5 | `hackathon-validate` | `04-refined/` | `05-decision/` choice, demo script, build brief, checklist |
| 6 | `hackathon-retro` | results after judging | `retro.md`, playbook lessons and judge calibration |

## Workspace layout

Keep every hackathon under one parent folder (for example `~/hackathons/`) so the playbook is reused:

```text
hackathons/
├── _playbook/
│   ├── builder-profile.md     # who is building: skills, stack, hardware, budget, time
│   ├── lessons.md             # rules learned from past hackathons
│   └── judge-calibration.md   # how simulated judges differed from real results
└── <event-slug>/
    ├── 01-recon/
    ├── 02-ideas/
    ├── 03-judge-sim/
    ├── 04-refined/
    ├── 05-decision/
    └── retro.md
```

## What to do when this skill triggers

1. Find or create the workspace. Work out the event slug from the hackathon name.
2. Check which waves are done by looking for their output files:
   - no `01-recon/00-brief.md` → Wave 1
   - no `02-ideas/project-ideas.md` → Wave 2
   - no `03-judge-sim/panel-report.md` → Wave 3
   - no `04-refined/refined-ideas.md` → Wave 4
   - no `05-decision/build-brief.md` → Wave 5
   - results are out and no `retro.md` → Wave 6
3. Tell the user in one line which wave is next and why.
4. Run that wave by following its skill. If the skill isn't loaded, read it from the sibling folder (`../hackathon-recon/SKILL.md` and so on).
5. After each wave, stop and recommend starting the next wave in a **fresh session** in the same folder, so it works from the saved files rather than a long, compressed context. Waves 3 and 4 may share a session. Only run several waves back to back if the user asks.

## Principles shared by every wave

- **Win this hackathon.** Every output serves one goal: the maximum chance of winning the target prize(s) of this specific event, judged by these judges and this rubric.
- **Truth first.** Facts about judges, organizers, sponsors, winners and statistics carry source links and confidence tags. Simulated judge scores are estimates, never claims about what real judges think.
- **Theme-aware.** Recon classifies the theme; every later wave judges ideas by that theme's rules.
- **Builder-aware.** The builder's skills, time, hardware and budget are hard filters at every wave.
- **Evidence before commitment.** Paper scores (Waves 3–4) shortlist; real tests (Wave 5) decide.
- **Files over chat.** Every wave writes its results to the workspace. If the agent can't write files, output each document in full as a clearly separated section.
