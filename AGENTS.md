# Working on this repo

This repo is a set of Agent Skills (`plugins/hackscout/skills/<name>/SKILL.md`) (HackScout) for finding the project idea most likely to win a specific hackathon, plus installers and manifests for several coding agents.

## Rules for changes

- Skills must stay agent-neutral: no tool names specific to one agent. Say "if sub-agents are available", "if you can write files", and give a fallback.
- Keep each `SKILL.md` under 500 lines. Put long tables and templates in that skill's `references/` folder and link to them one level deep.
- A skill must never link outside its own folder: installers copy skill folders one by one. If two skills need the same reference file, keep identical copies in both; `validate.py` fails if same-named reference files differ.
- Frontmatter `name` must equal the folder name; `description` says what the skill does and when to use it, max 1024 characters, no angle brackets.
- Every skill folder has `agents/openai.yaml` (Codex display metadata).
- When adding a skill, add it to the README table, `docs/fallback-AGENTS.md`, and the Gemini CLI loop in the README.
- Keep `plugins/hackscout/` directory-safe: only Markdown, text, JSON, YAML and images (no scripts, no AGENTS.md or CLAUDE.md). Tooling lives at the repo root.
- Bump `version` in `plugins/hackscout/.claude-plugin/plugin.json` and add a `CHANGELOG.md` entry for any user-visible change.

## Checks

```bash
python3 scripts/validate.py
bash scripts/install.sh --dry-run
```
