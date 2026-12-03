# Agent support

Every agent below reads the same `SKILL.md` folders; only the install location differs. Paths were checked against each tool's documentation in December 2026. Tools move fast, so if a skill doesn't show up, check the linked docs first.

| Agent | Project folder | Global folder | Invoke explicitly | Docs |
|---|---|---|---|---|
| Claude Code | `.claude/skills/` | `~/.claude/skills/` (or install as a plugin) | `/<skill>` | [Claude Code plugins](https://code.claude.com/docs/en/plugin-marketplaces) |
| OpenAI Codex | `.agents/skills/` (checked from the current folder up to the repo root) | `~/.agents/skills/` | `$<skill>` or `/skills` | [Codex skills](https://learn.chatgpt.com/docs/build-skills) |
| Cursor | `.cursor/skills/` or `.agents/skills/` | `~/.cursor/skills/`; also reads `~/.claude/skills/` and `~/.codex/skills/` | `/<skill>` | [Cursor skills](https://cursor.com/docs/skills) |
| Google Antigravity | `.agents/skills/` (legacy `.agent/skills/` still read) | `~/.gemini/config/skills/` (older builds: `~/.gemini/antigravity/skills/`) | `/<skill>` | [Antigravity skills](https://antigravity.google/docs/skills) |
| Gemini CLI | `.agents/skills/` or `.gemini/skills/` | `~/.agents/skills/` or `~/.gemini/skills/` | activates by description | [Gemini CLI skills](https://geminicli.com/docs/cli/skills/) |
| DeepSeek-powered agents (Deep Code CLI, OpenCode, Cline, Roo Code…) | usually `.agents/skills/` | usually `~/.agents/skills/` | varies | see the agent's docs |
| 50+ others (Copilot, Windsurf, Junie, Goose, Amp…) | see the skills CLI table | | | [skills CLI agents](https://github.com/vercel-labs/skills) |

## What `scripts/install.sh` does

| Flag | Folders written |
|---|---|
| `-a all` (default, global) | `~/.claude/skills`, `~/.agents/skills`, Antigravity's global folder. Cursor picks up `~/.claude/skills`; Gemini CLI picks up `~/.agents/skills`. |
| `-a all -p DIR` | `DIR/.claude/skills`, `DIR/.agents/skills` |
| `-a <agent>` | only that agent's folder from the table above |

Some agents read several folders. If a skill appears twice in a picker, remove one copy (for example `scripts/install.sh -u -a cursor`).

## Agent capabilities the skills use

| Capability | Used by | If missing |
|---|---|---|
| Web search and page fetch | recon, ideation, refine (uniqueness re-check), retro | works from pasted text and flags every gap |
| Writing files | all waves | prints each document as a separate section |
| Sub-agents | recon (parallel research), judge-sim and refine (one independent sub-agent per judge persona) | runs tracks and personas one after another and marks the simulation as less independent |
| Running code | validate (spikes) | writes the spike plan for you to run |

In Codex, make sure web search is turned on for the session (see the Codex docs for the current flag or setting).
