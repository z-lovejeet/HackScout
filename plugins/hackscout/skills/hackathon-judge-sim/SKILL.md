---
name: hackathon-judge-sim
description: Wave 3 of HackScout. Simulates the hackathon's judging panel with personas built from the real judges (or from the rubric when judge data is thin), calibrates them on past winners, then scores and critiques every Wave 2 idea. Use after hackathon-ideation.
---

# Hackathon Judge Simulation (Wave 3)

Goal: predict how this hackathon's judges will react to each idea, and turn that into specific criticism and ways to improve. The simulation is only useful if it is grounded in evidence and checked against reality, so this skill builds personas from recon findings, calibrates them on real past winners, and keeps every persona independent.

Simulated scores are estimates. Never present them as what the real judges think.

## Step 0 — Read

Read `hackathons/<slug>/01-recon/` (especially `00-brief.md`, `02-judges-criteria.md`, `03-winners-ideas.md`), `02-ideas/project-ideas.md`, and `hackathons/_playbook/judge-calibration.md` if it exists (corrections learned from past events). If recon or ideas are missing, stop and say which wave to run.

## Step 1 — Build the panel (`03-judge-sim/personas.md`)

Use [references/persona-template.md](references/persona-template.md).

**Real-judge personas.** For each listed judge with [Verified] or [Likely] evidence in recon, build one persona: background, what they value, likely pet peeves, how much time they'll spend per entry, what they look at first. Every trait cites the recon finding it rests on. Never add traits recon doesn't support.

**Synthetic personas.** When judge data is missing, thin or [Unverified], or when there are fewer than three grounded personas, add synthetic ones built from the rubric and the event (label each **[Synthetic]**). Choose 3 to 5 that cover the merged scorecard:

- **Busy generalist:** 3 minutes per entry, 100+ entries, decides in the first 30 seconds of the video and the tagline. Include this persona in every panel, because it reflects how most judging actually happens.
- **Theme expert:** knows the field deeply, punishes buzzwords and shallow use of the core tech, rewards depth.
- **Impact and user advocate:** asks who this helps, how much, and whether real people would use it next week.
- **Technical skeptic:** looks for whether it really works, whether the AI or core tech is essential, and how fragile the demo is.
- **Sponsor representative:** only when sponsor prizes or mandatory sponsor tech exist; cares about deep, idiomatic use of their product.
- **Design and storytelling judge:** when the rubric weights UX or presentation; judges clarity, polish and the demo narrative.

Apply any persona corrections from `judge-calibration.md`. Give each persona a weight: grounded real-judge personas carry more weight in proportion to the strength of their evidence. Panel size: 3 to 6.

## Step 2 — Prepare blind cards

Turn every idea into a **judge card**: what a judge would actually see. Title, tagline, a 120-word description, the demo's wow moment, the tech used. Strip internal scores, rankings and notes.

Make 2 to 3 **calibration cards** from real past winners in `03-winners-ideas.md` (prefer the same event, organizer or theme), and, if recon found any, 1 to 2 strong non-winners. Write them in the same format, without names that reveal them.

Shuffle all cards together and give each a neutral code (A, B, C…).

## Step 3 — Simulate

If sub-agents are available, run **one sub-agent per persona**. Give each only its persona, the merged scorecard, the theme-playbook rows and the shuffled cards. Personas must not see each other's output. Without sub-agents, run personas one at a time, write each persona's verdicts before starting the next, and don't revise earlier verdicts; note the reduced independence in the report.

For every card, each persona returns:

1. **First impression (10 seconds):** would they keep reading? One line.
2. **Score per criterion** (1 to 10) with one line of reasoning each.
3. **Biggest drawback.**
4. **Criticism:** what they'd say in a feedback form, plainly.
5. **What would raise the total by 2 or more points.**
6. **Verdict:** shortlist / maybe / reject.

## Step 4 — Check calibration

Reveal the calibration cards. If the panel ranked the real winners in the top part of the field (and below them any known non-winners), the panel is **calibrated**. If not, work out which persona misjudged and why, adjust that persona (record the change in `personas.md`), and re-run Step 3 once. If it still fails, mark the whole simulation **low confidence** and say so prominently.

## Step 5 — Aggregate (`03-judge-sim/panel-report.md`)

Use [references/panel-report-template.md](references/panel-report-template.md). For our ideas only:

- **Scoreboard:** weighted total per idea, rank, each persona's verdict, and the spread between personas. A high spread means the idea is divisive: note it as risk.
- **Per-idea feedback:** consolidated drawbacks, criticism, and a ranked list of improvements, each with expected score gain, rough build cost, and which persona asked for it.
- **Kill signals:** any idea most personas would reject in the first 10 seconds.
- **Calibration result and overall confidence.**
- **Patterns across ideas:** what the panel consistently rewarded or punished.

Finish by recommending `hackathon-refine` (it may run in the same session).
