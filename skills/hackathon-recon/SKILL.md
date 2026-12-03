---
name: hackathon-recon
description: Wave 1 of HackScout. Turns any hackathon page (AI, games, 3D, crypto, any theme) into a verified research pack covering rules, judges, past winners and winnable problems. Use when starting research on a new hackathon.
---

# Hackathon Recon (Wave 1)

Goal: turn a hackathon page into a verified, decision-ready research pack that `hackathon-ideation` uses to find ideas with the maximum chance of winning. Works for any theme or track: AI/ML, games, 3D/XR, crypto/web3, hardware, social good, sponsor-tech challenges, or mixes of these.

The idea this pipeline hunts for is: unique, uncommon, solves a real problem (or fulfils a real desire, for games and creative themes), impactful, useful, has a wide audience, is instantly understandable and relatable to judges and ordinary people, and sits fully inside the hackathon's theme and tracks. Nothing beyond the theme and tracks.

## Inputs

1. Read `hackathons/_playbook/builder-profile.md` and `hackathons/_playbook/lessons.md` if they exist.
2. Ask only for what's still missing, in one message:
   - Hackathon URL and/or pasted text (overview, requirements, rules, prizes, judges, judging criteria, updates).
   - Builder profile, if no profile file exists: team size, skills, stacks already shipped with, hardware, API/hosting budget, hours available, timezone. Offer to save it to `hackathons/_playbook/builder-profile.md` using [references/builder-profile-template.md](references/builder-profile-template.md), so it's never asked again.
   - Prize eligibility facts only the user knows (first-time hacker? student? country?).
3. Research everything else yourself.

Requires web search and page fetching. If the agent has neither, say so and work only from the pasted text, flagging every gap.

## Workspace

Create `hackathons/<slug>/01-recon/`. If you can't write files, output each document as a clearly separated section.

## Truth rules (non-negotiable)

- Everything about judges, organizers, sponsors and past winners must be true. No guesses presented as facts.
- Every factual claim gets a source link. Prefer sources from the last 18 months for problems and statistics.
- Tag judge claims **[Verified]** (official or university profile, Google Scholar, ORCID, publications, hackathon-platform profile), **[Likely]** (consistent secondary sources) or **[Unverified]**. Label any inference about what a judge values as inference, with the evidence.
- Names collide. Explain how you confirmed this is the same person who judges this event (platform judge profile, photo, affiliation). If you can't confirm, say so and report only what's certain.
- If a site blocks you (for example LinkedIn), say so and try other sources. Never fill gaps from memory.
- Re-read the live pages rather than trusting pasted text, and note every discrepancy (conflicting rubrics, prize totals, eligibility, deadlines, truncated text).

## Step 1 — Hackathon profile (`00-profile.md`)

A structured fact sheet:

- Deadline in the organizer's timezone and the builder's timezone; time remaining; judging and announcement dates.
- Eligibility, team rules, originality and IP rules, anything that can disqualify.
- Theme, tracks, theme tags, and **mandatory tech** (required sponsor SDK, chain, engine, platform, API).
- Submission requirements, each with what "complete and excellent" looks like.
- Every rubric shown anywhere (note conflicts) and every prize, including sponsor prizes and bounties.
- Judges listed, registrant count, whether the project gallery is visible.
- **Theme classification:** which theme types apply, using [references/theme-playbook.md](references/theme-playbook.md).

## Step 2 — Research tracks

If sub-agents are available, run these in parallel, then synthesize and fact-check the results yourself.

**A. Hackathon, organizers, sponsors.** Who runs it, previous editions and their winners, what each sponsor wants (their docs, bounty text, what they're promoting this year), whether sponsor tech is required or rewarded, and which prizes are likely less contested.

**B. Judges.** Scale depth to what exists: one well-documented judge deserves a deep profile; ten thin profiles get a few lines each. For each: role, institution, country, field, what they build, teach or write about, prior judging. Then estimate how they'll review: submissions divided by judges gives minutes per project, so state what they'll actually see (thumbnail, title, tagline, first 30 seconds of video, live link).

**C. Past winners.** Search in this order: previous editions of this hackathon → the same organizer's other events → the same sponsor's past prizes → the same platform and theme over the last two years → a few flagship events of the theme for the quality bar. Collect 25 to 40 winners. Extract patterns, the quality bar, and an **overused ideas list** (what judges see at nearly every event of this theme). For at least 3 winners (and any strong non-winners you can identify), capture enough detail for Wave 3 to rebuild them as blind judge cards: title, tagline, what it does, the demo's wow moment, tech used.

**D. Problems and opportunities.** 20 to 30 candidates, top 10 in depth. For problem-driven themes (AI, social good, productivity, crypto utility) these are real problems with sourced statistics. For experience-driven themes (games, 3D, art, music) these are audience desires and gaps: underused mechanics, underserved genres or audiences, trending formats, things players or viewers keep asking for.

**E. Fresh capability scan.** What became possible in this theme's tech in the last 12 months (new model abilities, SDK or engine features, chain features, platform APIs). Ideas built on fresh capabilities read as novel to judges.

## Audience geography

Infer the organizers', judges' and sponsors' locations from evidence. Prize currency alone is weak evidence. Default to a global audience weighted toward the regions the evidence points to, and make sure the judges themselves would relate. Don't limit problems to one country unless the hackathon is local.

## Step 3 — Documents (in `01-recon/`)

Use the skeletons in [references/document-templates.md](references/document-templates.md).

- `01-hackathon-theme.md` — the profile expanded: theme interpretation (in vs out of scope), submission checklist, disqualification risks, organizers, sponsors, prize strategy (which prizes to target and which can stack), competition estimate (labeled as an estimate).
- `02-judges-criteria.md` — judge profiles, review-behaviour estimate, and **one merged scorecard**: normalize every rubric to 100 points, reconcile conflicts with stated reasoning, and say which rubric is most likely used in practice. For each criterion: what a top score looks like, tactics, and point-losing mistakes. End with "the judge's 60-second test".
- `03-winners-ideas.md` — winners table, patterns, quality bar, overused list, and what separated winners from strong non-winners.
- `04-opportunities.md` — ranked problems or desires with sourced evidence, top 10 in depth, scored against the merged scorecard plus relatability, audience size and feasibility for this builder.
- `00-brief.md` — one page that ideation reads first: hard constraints, merged scorecard, the applicable theme-playbook rows copied in full, judges' strongest signals, avoid list, top 10 opportunities in one line each, prize targets, open questions.

End every document except the brief with **"What this means for ideation"** (5 to 10 actionable takeaways).

## Step 4 — Verify and finish

- Re-check every judge and statistic claim against its source; remove what you can't support.
- Confirm all files exist and are complete.
- Reply with: the 5 findings that matter most for winning, what you couldn't verify, and assumptions made. Recommend running `hackathon-ideation` next, in a fresh session.
