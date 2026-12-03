# HackScout

**From hackathon link to the idea most likely to win, for any theme.**

HackScout finds the project idea with the maximum chance of winning a specific hackathon: AI/ML, agents, games, 3D/XR, crypto, hardware, social good or sponsor-tech challenges. Share a hackathon link and it researches the rules, judges and past winners, generates ideas, simulates the judging panel to score and criticise them, improves them from that feedback, tests the finalists in reality, and hands you a build brief. After judging, it compares its predictions with the real winners so every run gets more accurate.

## Skills

| Wave | Skill | What it does |
|---|---|---|
| — | `hackscout` | Entry point. Checks which waves are done and runs the next one. |
| 1 | `hackathon-recon` | Verified research on rules, prizes, judges, past winners, overused ideas and winnable problems. |
| 2 | `hackathon-ideation` | 40+ ideas, filtered by what you can build, scored and checked against existing products. Keeps the top 6. |
| 3 | `hackathon-judge-sim` | Judge personas from the real judges (or the rubric), calibrated on past winners. Scores and critiques every idea. |
| 4 | `hackathon-refine` | Improves ideas from the panel's feedback without feature creep, then re-scores. Keeps the top 2–3. |
| 5 | `hackathon-validate` | Tests the finalists in reality, picks one, writes the demo script, build brief and submission checklist. |
| 6 | `hackathon-retro` | After results, compares predictions with the winners and saves lessons for next time. |

## Use

Open a folder for your hackathons and say:

> HackScout: find a winning project idea for this hackathon: https://example.devpost.com

When a wave finishes, start the next one in a fresh session in the same folder and say "next wave". Everything is saved under `hackathons/<event-name>/`.

The skills work best with web search, page fetching, sub-agents and the ability to run code. Without one of these they say so and fall back gracefully.

## More

Install instructions for other coding agents (Codex, Cursor, Antigravity, Gemini CLI and more), docs and source: https://github.com/z-lovejeet/HackScout

License: MIT
