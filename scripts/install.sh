#!/usr/bin/env bash
# Install the HackScout skills into one or more coding agents.
# Works with macOS's default bash 3.2 and with Linux.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_SRC="$REPO_DIR/plugins/hackscout/skills"

AGENTS="all"
PROJECT=""
MODE="copy"
ACTION="install"
ONLY=""
DRY=0

usage() {
  cat <<'EOF'
Usage: scripts/install.sh [options]

Options:
  -a, --agent LIST     Comma-separated: claude, codex, cursor, antigravity,
                       gemini, agents (universal ~/.agents/skills, used by
                       Codex, Gemini CLI and many DeepSeek-based agents), all.
                       Default: all
  -p, --project DIR    Install into a project folder instead of your home folder
  -l, --link           Symlink instead of copy (a `git pull` then updates skills)
  -s, --skills LIST    Comma-separated subset of skills (default: all)
  -u, --uninstall      Remove these skills from the chosen agents
  -n, --dry-run        Show what would happen without changing anything
  -h, --help           Show this help

Examples:
  scripts/install.sh                         # every supported agent, globally
  scripts/install.sh -a claude,codex --link  # two agents, kept in sync with the repo
  scripts/install.sh -a cursor -p ~/code/my-hack
  scripts/install.sh -u                      # remove from every agent
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    -a|--agent) AGENTS="$2"; shift 2 ;;
    -p|--project) PROJECT="$2"; shift 2 ;;
    -l|--link) MODE="link"; shift ;;
    -s|--skills) ONLY="$2"; shift 2 ;;
    -u|--uninstall) ACTION="uninstall"; shift ;;
    -n|--dry-run) DRY=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
done

# Resolve the skills directory for one agent.
target_for() {
  local agent="$1"
  if [ -n "$PROJECT" ]; then
    case "$agent" in
      claude) echo "$PROJECT/.claude/skills" ;;
      cursor) echo "$PROJECT/.cursor/skills" ;;
      codex|antigravity|gemini|agents) echo "$PROJECT/.agents/skills" ;;
      *) return 1 ;;
    esac
  else
    case "$agent" in
      claude) echo "$HOME/.claude/skills" ;;
      codex|agents) echo "$HOME/.agents/skills" ;;
      cursor) echo "$HOME/.cursor/skills" ;;
      gemini) echo "$HOME/.gemini/skills" ;;
      antigravity)
        # Newer Antigravity uses ~/.gemini/config/skills; older builds used
        # ~/.gemini/antigravity/skills.
        if [ -d "$HOME/.gemini/antigravity/skills" ] && [ ! -d "$HOME/.gemini/config" ]; then
          echo "$HOME/.gemini/antigravity/skills"
        else
          echo "$HOME/.gemini/config/skills"
        fi ;;
      *) return 1 ;;
    esac
  fi
}

# "all" picks the smallest set of folders that covers every supported agent:
# Cursor also reads ~/.claude/skills, and Gemini CLI also reads ~/.agents/skills.
if [ "$AGENTS" = "all" ]; then
  if [ -n "$PROJECT" ]; then AGENTS="claude,agents"; else AGENTS="claude,codex,antigravity"; fi
fi

# Collect unique target folders.
TARGETS=""
OLDIFS="$IFS"; IFS=','
for a in $AGENTS; do
  t="$(target_for "$a")" || { echo "Unknown agent: $a" >&2; exit 2; }
  case ":$TARGETS:" in *":$t:"*) ;; *) TARGETS="${TARGETS:+$TARGETS:}$t" ;; esac
done
IFS="$OLDIFS"

# Collect skills.
SKILLS=""
for d in "$SKILLS_SRC"/*/; do
  name="$(basename "$d")"
  [ -f "$d/SKILL.md" ] || continue
  if [ -n "$ONLY" ]; then
    case ",$ONLY," in *",$name,"*) ;; *) continue ;; esac
  fi
  SKILLS="$SKILLS $name"
done
[ -n "$SKILLS" ] || { echo "No matching skills found." >&2; exit 1; }

run() { if [ "$DRY" = 1 ]; then echo "  [dry-run] $*"; else "$@"; fi; }

OLDIFS="$IFS"; IFS=':'
for t in $TARGETS; do
  IFS="$OLDIFS"
  echo "→ $t"
  [ "$ACTION" = "install" ] && run mkdir -p "$t"
  for s in $SKILLS; do
    dest="$t/$s"
    if [ "$ACTION" = "uninstall" ]; then
      if [ -e "$dest" ] || [ -L "$dest" ]; then run rm -rf "$dest"; echo "  removed $s"; fi
      continue
    fi
    if [ -e "$dest" ] || [ -L "$dest" ]; then run rm -rf "$dest"; fi
    if [ "$MODE" = "link" ]; then
      run ln -s "$SKILLS_SRC/$s" "$dest"
    else
      run cp -R "$SKILLS_SRC/$s" "$dest"
    fi
    echo "  installed $s ($MODE)"
  done
  IFS=':'
done
IFS="$OLDIFS"

if [ "$ACTION" = "install" ]; then
  echo
  echo "Done. Restart your agent, then try: \"Find a winning project idea for this hackathon: <link>\""
fi
