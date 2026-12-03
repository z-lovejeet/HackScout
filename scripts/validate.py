#!/usr/bin/env python3
"""Validate the skills and manifests in this repo. Standard library only.

Checks:
- every skills/<name>/SKILL.md has frontmatter with `name` equal to the folder
  and a `description` (1-1024 chars, no angle brackets)
- skill names are lowercase letters, digits and hyphens, at most 64 chars
- SKILL.md bodies stay under 500 lines
- every relative Markdown link inside a skill points to an existing file
- agents/openai.yaml exists for each skill
- reference files with the same name in different skills are identical
- .claude-plugin/plugin.json and marketplace.json parse and agree on the name
"""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
errors: list[str] = []


def err(msg: str) -> None:
    errors.append(msg)


def parse_frontmatter(text: str) -> tuple[dict, str]:
    if not text.startswith("---\n"):
        return {}, text
    end = text.find("\n---", 4)
    if end == -1:
        return {}, text
    fm: dict = {}
    for line in text[4:end].splitlines():
        if ":" in line and not line.startswith(" "):
            key, _, value = line.partition(":")
            fm[key.strip()] = value.strip().strip('"').strip("'")
    return fm, text[end + 4:]


NAME_RE = re.compile(r"^[a-z0-9]+(-[a-z0-9]+)*$")
LINK_RE = re.compile(r"\[[^\]]*\]\(([^)#\s]+)\)")

skills_dir = ROOT / "skills"
skill_dirs = sorted(p for p in skills_dir.iterdir() if p.is_dir())
if not skill_dirs:
    err("no skills found in skills/")

for d in skill_dirs:
    skill_md = d / "SKILL.md"
    if not skill_md.exists():
        err(f"{d.name}: missing SKILL.md")
        continue
    text = skill_md.read_text(encoding="utf-8")
    fm, body = parse_frontmatter(text)
    name = fm.get("name", "")
    desc = fm.get("description", "")
    if name != d.name:
        err(f"{d.name}: frontmatter name '{name}' must equal folder name")
    if not NAME_RE.match(name) or len(name) > 64:
        err(f"{d.name}: invalid skill name '{name}'")
    if not desc:
        err(f"{d.name}: missing description")
    elif len(desc) > 1024:
        err(f"{d.name}: description is {len(desc)} chars (max 1024)")
    if "<" in desc or ">" in desc:
        err(f"{d.name}: description must not contain angle brackets")
    if len(body.splitlines()) >= 500:
        err(f"{d.name}: SKILL.md body should stay under 500 lines")
    for md in d.rglob("*.md"):
        for target in LINK_RE.findall(md.read_text(encoding="utf-8")):
            if "://" in target or target.startswith("mailto:"):
                continue
            if not (md.parent / target).exists():
                err(f"{md.relative_to(ROOT)}: broken link '{target}'")
    if not (d / "agents" / "openai.yaml").exists():
        err(f"{d.name}: missing agents/openai.yaml (Codex metadata)")

# Reference files shared between skills must stay identical copies.
seen: dict[str, Path] = {}
for ref in sorted(skills_dir.glob("*/references/*")):
    if ref.name in seen and ref.read_bytes() != seen[ref.name].read_bytes():
        err(f"{ref.relative_to(ROOT)} differs from {seen[ref.name].relative_to(ROOT)}; keep shared references identical")
    seen.setdefault(ref.name, ref)

plugin_path = ROOT / ".claude-plugin" / "plugin.json"
market_path = ROOT / ".claude-plugin" / "marketplace.json"
try:
    plugin = json.loads(plugin_path.read_text(encoding="utf-8"))
    market = json.loads(market_path.read_text(encoding="utf-8"))
    entry_names = [p.get("name") for p in market.get("plugins", [])]
    if plugin.get("name") not in entry_names:
        err("marketplace.json has no entry matching plugin.json name")
    for key in ("name", "owner", "plugins"):
        if key not in market:
            err(f"marketplace.json missing '{key}'")
    if "claude" in plugin.get("name", "").split("-"):
        err("plugin name must not use the reserved word 'claude'")
except (OSError, json.JSONDecodeError) as e:
    err(f"manifest problem: {e}")

if errors:
    print("Validation failed:")
    for e in errors:
        print(f"  - {e}")
    sys.exit(1)
print(f"Validation passed: {len(skill_dirs)} skills, manifests OK.")
