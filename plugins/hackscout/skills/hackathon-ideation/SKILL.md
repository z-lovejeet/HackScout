---
name: hackathon-ideation
description: Wave 2 of HackScout. Reads the recon pack and finds the top winning project ideas (default 6) through diverge, filter, score and uniqueness check. Use after hackathon-recon has produced 01-recon/.
---

# Hackathon Ideation (Wave 2)

Goal: find the top N project ideas (default 6, or what the user asks for) with the maximum chance of winning, judged against the real judges, the merged scorecard, the theme and the tracks.

Every idea must be unique, uncommon, very creative and innovative (not what judges see at every event), solve a real problem or fulfil a real desire, be impactful, have a wide audience, and be instantly understandable and usable by judges and users alike, with a problem statement both relate to. Only genuine top-prize contenders survive.

## Step 0 — Read the recon pack

Read every file in `hackathons/<slug>/01-recon/`, starting with `00-brief.md`, plus `hackathons/_playbook/builder-profile.md` and `lessons.md` if they exist. If any recon file is missing or thin, stop and say so (recommend running `hackathon-recon`).

Then write **"What recon told me"** (max 15 bullets): merged scorecard, judges' strongest signals, avoid list, best opportunities, prize targets, hard constraints, theme-playbook rows.

## Step 1 — Hard constraints

Derive them from the profile and builder profile. An idea that fails any of them is out.

1. Inside the theme and tracks; uses every piece of mandatory tech.
2. The theme's core is essential: remove the AI / blockchain / 3D / game mechanic / sponsor tech and the product stops making sense.
3. Buildable by this builder (skills, team size, hardware, budget) in the available time, keeping about 25% of that time for the submission package (video, screenshots, write-up, README, demo mode).
4. A judge reaches the "wow" in under 60 seconds from the live link or video: no install, no signup (or a one-click demo mode with sample data).
5. Legal and responsible: licensed data and assets only, privacy respected, no authority claims in medical, legal or financial domains, honest limitations.
6. Audience scope as set in recon (global, weighted to the evidence-based regions, relatable to the judges).
7. Not on the overused list, and not a copy of a popular existing product unless the angle is clearly new.

## Step 2 — Diverge (at least 40 raw ideas, one line each)

Use every lens below for a few ideas each:

- **Opportunity-first:** one per top opportunity in `04-opportunities.md`.
- **Fresh capability:** built on something that became possible in the last 12 months.
- **Inversion:** take an overused idea and flip who it serves, when, or how.
- **Sponsor-prize-first:** designed to win a less contested sponsor prize and the main prize at once.
- **Judges' world:** problems the judges live with in their own field.
- **Day-in-the-life friction:** moments ordinary people hit every week.
- **Domain mashup:** combine the theme with an unexpected domain.
- **Constraint flip:** offline-first, voice-only, one-button, works in 10 seconds, for kids, for elders.

## Step 3 — Filter

Apply the hard constraints. Show a table of cut ideas with a one-line reason each.

## Step 4 — Score the shortlist (about 12)

Score each on the merged scorecard plus fixed extras: 10-second relatability, wow moment, audience size, feasibility, uniqueness, prize-stacking value. Show the scores with one line of reasoning each; don't hide the arithmetic.

## Step 5 — Uniqueness check (top 8 or so)

Search for the closest existing products and hackathon projects, with links, using the sources for the theme in [references/uniqueness-sources.md](references/uniqueness-sources.md). State the differentiator for each match. Reshape or drop anything already common.

## Step 6 — Self-check

Before writing the cards, re-check each finalist against every hard constraint and the overused list. Don't run a judge-style critique here: Wave 3 (`hackathon-judge-sim`) does that with an independent, calibrated panel, and critiquing your own ideas now only biases that step.

## Step 7 — Final ideas and document

Save `hackathons/<slug>/02-ideas/project-ideas.md` (or output it in full), using the idea card in [references/idea-card-template.md](references/idea-card-template.md) for each idea.

Then add:

- a comparison table of all final ideas (scores, feasibility, uniqueness, relatability, audience size, prize targets)
- your own provisional ranking with honest reasoning (Wave 3 will test it)
- any questions for the user

Don't build. Recommend `hackathon-judge-sim` next, in a fresh session.
