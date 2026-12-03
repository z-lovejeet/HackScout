# Changelog

## 1.1.0 — 2026-12-03

- Moved the plugin into `plugins/hackscout/` so it meets the Claude directory's file rules; install script, validator and docs stay at the repo root.
- Added a plugin icon, a plugin README, and documentation and support links in `plugin.json`.
- Validator now checks the directory's file-type, file-name and icon rules.

## 1.0.0 — 2026-12-03

- First release of HackScout, a six-wave pipeline: `hackscout` (entry point), `hackathon-recon`, `hackathon-ideation`, `hackathon-judge-sim`, `hackathon-refine`, `hackathon-validate` and `hackathon-retro`.
- Judge simulation with evidence-grounded or synthetic personas, calibration on real past winners, blind independent scoring, and a retro loop that saves persona corrections.
- Theme playbook, document templates, idea card, uniqueness sources, persona and panel-report templates, demo script and submission checklist templates.
- Claude Code plugin and marketplace manifests, Codex metadata, multi-agent install script, validator and CI.
