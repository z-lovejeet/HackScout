---
name: hackathon-validate
description: Wave 5 of HackScout. Tests the refined finalists in reality (riskiest-part spike plus a 10-second human pitch test), picks one on evidence, writes the demo script first, then the build brief and submission checklist. Use after hackathon-refine.
---

# Hackathon Validate (Wave 5)

Goal: turn the refined finalists into one evidence-backed choice and a build brief tight enough that a coding agent builds only what wins. Waves 3 and 4 scored ideas on paper; this wave checks them against reality before you commit days of building.

## Step 1 — Read

Read `hackathons/<slug>/01-recon/00-brief.md`, `01-recon/02-judges-criteria.md`, `04-refined/refined-ideas.md`, `03-judge-sim/panel-report.md`, and `hackathons/_playbook/builder-profile.md` if it exists. Take the 2 or 3 refined finalists, or the ones the user names. If `04-refined/` is missing, stop and recommend `hackathon-refine`.

## Step 2 — Find the riskiest assumption

For each idea, name the one assumption that would kill it if false: the model can't produce good enough output, the API is too slow or costly, the mechanic isn't fun, the sponsor SDK lacks a feature, the data doesn't exist, the frame rate collapses on target hardware.

## Step 3 — Spike (1 to 2 hours per idea)

Build the smallest throwaway script or prototype that tests only that assumption, in `05-decision/spikes/<idea>/`. Run it on realistic inputs and save sample outputs. Judge them honestly: would this impress the judge in the demo? Record pass, weak or fail, with the evidence.

If running code isn't possible here, write the spike plan and ask the user to run it, then wait for the results.

## Step 4 — Human 10-second test

Give the user the one-line pitches to show one or two people outside the project. Ask what those people understood and which they'd use. If the user can't do this, note in the decision that the choice lacks this check.

## Step 5 — Decide

Pick using, in this order of weight: the spike results, the human test, then the simulated panel scores. Write `05-decision/decision.md`: the choice, the backup, the evidence, and what would make you switch.

## Step 6 — Demo script first

Write `05-decision/demo-script.md` before any feature list, using [references/demo-script-template.md](references/demo-script-template.md). It also holds the platform tagline, title and thumbnail concept.

## Step 7 — Build brief

Write `05-decision/build-brief.md`. Derive scope from the script: every feature the script shows is a must-have; everything else is stretch or cut.

- Problem, users, one-line pitch
- Must-have features mapped to script moments, stretch features, explicit cut list
- Architecture, stack, data and assets (with licenses), core tech and sponsor integrations, hosting
- Demo mode: how a judge tries it in under 60 seconds with no signup
- Risks and fallbacks (for example cached responses if an API is down during judging)
- Timeline in phases: core flow working → deployed early → polish → a reserved block (about 25% of the time) for the submission package
- Definition of done for each must-have

The brief must stand alone: a coding agent in a fresh session should be able to build from it without reading anything else.

## Step 8 — Submission checklist

Write `05-decision/submission-checklist.md` from the profile's submission requirements and rubric, starting from [references/submission-checklist-template.md](references/submission-checklist-template.md).

Finish by telling the user the choice in one line and that the build brief is ready to hand to a coding agent. After judging, recommend `hackathon-retro`.
