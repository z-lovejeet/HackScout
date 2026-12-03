# Fallback for agents without skill support

If your agent reads `AGENTS.md` but not `SKILL.md` folders, copy the `plugins/hackscout/skills/` folder from this repo into your hackathons folder as `.hackathon-skills/`, then paste the block below into the `AGENTS.md` at the root of that folder.

```markdown
## HackScout: hackathon idea finding

When I share a hackathon link or ask for a winning hackathon project idea, follow the
pipeline in `.hackathon-skills/`:

1. Read `.hackathon-skills/hackscout/SKILL.md` and follow it to decide which wave runs next.
2. For that wave, read and follow its `SKILL.md`:
   - Wave 1: `.hackathon-skills/hackathon-recon/SKILL.md`
   - Wave 2: `.hackathon-skills/hackathon-ideation/SKILL.md`
   - Wave 3: `.hackathon-skills/hackathon-judge-sim/SKILL.md`
   - Wave 4: `.hackathon-skills/hackathon-refine/SKILL.md`
   - Wave 5: `.hackathon-skills/hackathon-validate/SKILL.md`
   - Wave 6 (after results): `.hackathon-skills/hackathon-retro/SKILL.md`
3. Read any file a skill links to under its `references/` folder when that step needs it.
4. Save all outputs under `hackathons/<event-slug>/` as each skill describes.
```
