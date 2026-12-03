# HackScout

**From hackathon link to the idea most likely to win, for any theme.**

HackScout is a pack of agent skills that finds the project idea with the maximum chance of winning a *specific* hackathon: AI/ML, agents, games, 3D/XR, crypto, hardware, social good or sponsor-tech challenges. Point your coding agent at a hackathon link and it researches the rules, judges and past winners, generates ideas, **simulates the judging panel** to score and criticise them, improves them from that feedback, tests the finalists in reality, and hands you a build brief. After judging, it compares its predictions with the real winners and gets more accurate every time.

Built on the open [Agent Skills](https://agentskills.io) format (`SKILL.md`), so the same files work in **Claude Code, OpenAI Codex, Cursor, Google Antigravity, Gemini CLI**, DeepSeek-powered agents and many more.

## How it works

```mermaid
flowchart LR
    L[Hackathon link] --> R[1 Recon]
    R --> I[2 Ideation]
    I --> S[3 Judge sim]
    S --> F[4 Refine]
    F -->|re-score| S
    F --> V[5 Validate]
    V -->|build brief| B[Build]
    B --> J[Real judging]
    J --> T[6 Retro]
    T -->|lessons + judge calibration| R
    T -.-> S
```

| Wave | Skill | What it does | Output |
|---|---|---|---|
| — | `hackscout` | Entry point. Checks which waves are done and runs the next one. | — |
| 1 | `hackathon-recon` | Verified research: rules, deadline, prizes, judges (sourced, with confidence tags), past winners, overused ideas, winnable problems, fresh tech capabilities. Merges conflicting rubrics into one scorecard. | `01-recon/` |
| 2 | `hackathon-ideation` | 40+ raw ideas from eight angles → hard-constraint filter → scoring → uniqueness check against real products → 6 idea cards. | `02-ideas/` |
| 3 | `hackathon-judge-sim` | Builds judge personas from the real judges (or from the rubric when judge data is thin), **calibrates them on real past winners**, then scores every idea blind with independent sub-agents: first impression, scores, drawbacks, criticism, ways to improve. | `03-judge-sim/` |
| 4 | `hackathon-refine` | Applies the feedback without feature-creep: every change must stay buildable and sharpen the idea. Re-scores with the same panel (max two rounds) and keeps the top 2–3. | `04-refined/` |
| 5 | `hackathon-validate` | Reality check: spike-tests each finalist's riskiest part and runs a 10-second human pitch test, picks one, writes the demo script **first**, then the build brief and submission checklist. | `05-decision/` |
| 6 | `hackathon-retro` | After results: compares the entry *and the simulated judges' predictions* with the real winners, saves lessons and persona corrections. | `retro.md`, playbook |

### Why it finds better ideas than one big prompt

- **Judge simulation you can trust.** Personas are grounded in recon evidence, labelled real or synthetic, run as independent sub-agents on blind, shuffled cards, and checked against real past winners before their scores count. A "busy judge with 3 minutes and 100 entries" sits on every panel.
- **Critique and fixing are separate.** Wave 3 criticises; Wave 4 improves. An agent fixing its own critique goes easy on itself.
- **Paper scores shortlist, reality decides.** Waves 3–4 rank ideas; Wave 5's throwaway prototype and real-person test make the final call.
- **Theme playbook.** Judges ask a different core question per theme ("is the AI essential?", "is it fun in 30 seconds?", "why does this need a blockchain?"). Every wave scores by the right rules.
- **Truth rules.** Every claim about judges, sponsors and statistics needs a source and a `[Verified]`/`[Likely]`/`[Unverified]` tag. Nothing is filled in from memory.
- **Builder profile.** Your skills, stack, hardware, budget and time are saved once and used as hard filters, so ideas are buildable by *you*.
- **Sponsor prizes on purpose.** Less contested sponsor prizes are mapped and ideas are scored for prize stacking.
- **It learns.** Retro writes `lessons.md` and `judge-calibration.md`; future runs read both, so the simulated judges get closer to real ones with every event.

## Install

Pick one method.

### Any agent: the `skills` CLI (recommended)

```bash
npx skills add z-lovejeet/HackScout
```

The [skills CLI](https://github.com/vercel-labs/skills) detects your installed agents and copies the skills into each one's folder. Add `-g` for a global install and `-a <agent>` to target one agent.

### Claude Code: plugin marketplace

```text
/plugin marketplace add z-lovejeet/HackScout
/plugin install hackscout@hackscout
```

Plugin skills are namespaced, for example `/hackscout:hackathon-recon`.

### Gemini CLI: built-in installer

```bash
for s in hackscout hackathon-recon hackathon-ideation hackathon-judge-sim hackathon-refine hackathon-validate hackathon-retro; do
  gemini skills install https://github.com/z-lovejeet/HackScout.git --path "plugins/hackscout/skills/$s"
done
```

### Any agent: install script (macOS/Linux)

```bash
git clone https://github.com/z-lovejeet/HackScout.git
cd HackScout
scripts/install.sh                         # all supported agents, globally
scripts/install.sh -a claude,codex --link  # chosen agents; symlinks so `git pull` updates them
scripts/install.sh -a cursor -p ~/code/my-hack   # into one project only
scripts/install.sh --uninstall
```

Run `scripts/install.sh --help` for all options. On Windows, use the `skills` CLI or copy the folders manually.

### Manual

Copy each folder in `plugins/hackscout/skills/` into your agent's skills folder. See [docs/agents.md](docs/agents.md) for every path.

## Use

Make one parent folder for all your hackathons (for example `~/hackathons/`), open your agent there, and say:

> HackScout: find a winning project idea for this hackathon: https://example.devpost.com

The entry-point skill runs Wave 1. When a wave finishes, **start the next wave in a fresh session in the same folder** and say "next wave": the saved files carry the context, and a clean context gives better results. Waves 3 and 4 can share a session.

| Agent | Invoke a skill explicitly |
|---|---|
| Claude Code | `/hackathon-recon` (or `/hackscout:hackathon-recon` as a plugin) |
| Codex | `$hackathon-recon`, or pick it from `/skills` |
| Cursor | `/hackathon-recon` in Agent chat |
| Antigravity | `/hackathon-recon` in the prompt panel |
| Gemini CLI | ask naturally; it activates skills by description |
| DeepSeek-powered agents | depends on the agent; most activate by description |

All agents also pick the right skill automatically from a plain request.

**Requirements:** web search and page fetching (recon, ideation, retro), sub-agents for the best judge simulation (falls back to sequential personas), and the ability to run code for validation spikes. If your agent lacks one, the skills say so and fall back gracefully.

### Workspace layout

```text
hackathons/
├── _playbook/
│   ├── builder-profile.md     # saved once, reused every event
│   ├── lessons.md             # grows after every retro
│   └── judge-calibration.md   # persona corrections from real results
└── slay-hacks-2026/
    ├── 01-recon/      00-brief.md, 00-profile.md, 01-hackathon-theme.md,
    │                  02-judges-criteria.md, 03-winners-ideas.md, 04-opportunities.md
    ├── 02-ideas/      project-ideas.md
    ├── 03-judge-sim/  personas.md, panel-report.md
    ├── 04-refined/    refined-ideas.md
    ├── 05-decision/   decision.md, demo-script.md, build-brief.md,
    │                  submission-checklist.md, spikes/
    └── retro.md
```

## About DeepSeek

DeepSeek is a model family, not a coding agent. Use it through an agent that supports Agent Skills, such as Deep Code CLI, OpenCode, Cline or Roo Code configured with a DeepSeek model. Install with `scripts/install.sh -a agents` (the shared `~/.agents/skills` folder) or the agent's own skills folder.

## Repo layout

```text
plugins/hackscout/         # the plugin (what the Claude directory and plugin installs use)
  .claude-plugin/          # plugin.json + icon
  skills/                  # one folder per skill: SKILL.md + references/ + agents/openai.yaml
.claude-plugin/            # marketplace manifest pointing at plugins/hackscout
scripts/install.sh         # multi-agent installer
scripts/validate.py        # checks skills and manifests (runs in CI)
docs/agents.md             # per-agent paths and notes
docs/fallback-AGENTS.md    # for agents without skill support
```

## Contributing

Improvements to the theme playbook, judge persona archetypes, uniqueness sources and templates are especially welcome. See [CONTRIBUTING.md](CONTRIBUTING.md). Run `python3 scripts/validate.py` before opening a pull request.

## License

[MIT](LICENSE)
