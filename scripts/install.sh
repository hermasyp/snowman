#!/usr/bin/env bash
# Install the snowman skills into one or more coding agents.
#
#   bash scripts/install.sh                      # interactive
#   bash scripts/install.sh --agent claude --global
#   curl -fsSL https://raw.githubusercontent.com/hermasyp/snowman/main/scripts/install.sh | bash -s -- --agent all --global
#
# Options:
#   --agent <id>   claude | agents | opencode | gemini | all   (repeatable)
#                  "agents" = .agents/skills, read by Codex, OpenCode, Gemini CLI and others
#   --global       install for your user (~/...)         [default: interactive choice]
#   --project      install into the current directory (./...)
#   --link         symlink instead of copy (stays updated with a git clone)
#   --yes          overwrite existing installs without asking
#   -h, --help     show this help
set -euo pipefail

REPO_URL="https://github.com/hermasyp/snowman.git"
SKILLS=("write-prd" "write-gdd")

agents=()
scope=""
mode="copy"
assume_yes=0

usage() {
  cat <<'EOF'
Usage: install.sh [--agent claude|agents|opencode|gemini|all]... [--global|--project] [--link] [--yes]
  --agent    target agent (repeatable); "agents" = .agents/skills (Codex, OpenCode, Gemini CLI, ...)
  --global   install for your user (~/...)
  --project  install into the current directory
  --link     symlink instead of copy (needs a local clone)
  --yes      overwrite existing installs without asking
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --agent) agents+=("${2:?--agent needs a value}"); shift 2 ;;
    --global) scope="global"; shift ;;
    --project) scope="project"; shift ;;
    --link) mode="link"; shift ;;
    --yes|-y) assume_yes=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

# Interactive prompts read from the terminal even when piped through curl.
ask() {
  local prompt="$1" default="$2" reply
  if [[ -r /dev/tty ]]; then
    read -r -p "$prompt" reply </dev/tty || reply=""
  else
    reply=""
  fi
  echo "${reply:-$default}"
}

# Locate the skills source: this checkout, or a fresh shallow clone.
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || echo "")"
src_root=""
if [[ -n "$script_dir" && -f "$script_dir/../skills/write-prd/SKILL.md" ]]; then
  src_root="$(cd "$script_dir/.." && pwd)"
else
  command -v git >/dev/null || { echo "git is required" >&2; exit 1; }
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' EXIT
  echo "Downloading snowman..."
  git clone --depth=1 --quiet "$REPO_URL" "$tmp/snowman"
  src_root="$tmp/snowman"
  if [[ "$mode" == "link" ]]; then
    echo "--link needs a persistent clone; falling back to copy." >&2
    mode="copy"
  fi
fi

if [[ ${#agents[@]} -eq 0 ]]; then
  echo "Which agent?"
  echo "  1) Claude Code            (.claude/skills)"
  echo "  2) Codex / generic agents (.agents/skills)"
  echo "  3) OpenCode               (.opencode/skills)"
  echo "  4) Gemini CLI             (.gemini/skills)"
  echo "  5) All of the above"
  case "$(ask 'Choose [1-5, default 5]: ' 5)" in
    1) agents=(claude) ;;
    2) agents=(agents) ;;
    3) agents=(opencode) ;;
    4) agents=(gemini) ;;
    *) agents=(all) ;;
  esac
fi

if [[ -z "$scope" ]]; then
  case "$(ask 'Install for [g]lobal user or this [p]roject? [g/p, default g]: ' g)" in
    p|P) scope="project" ;;
    *) scope="global" ;;
  esac
fi

if [[ " ${agents[*]} " == *" all "* ]]; then
  agents=(claude agents opencode gemini)
fi

target_dir() {
  local agent="$1"
  if [[ "$scope" == "global" ]]; then
    case "$agent" in
      claude) echo "$HOME/.claude/skills" ;;
      agents) echo "$HOME/.agents/skills" ;;
      opencode) echo "${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills" ;;
      gemini) echo "$HOME/.gemini/skills" ;;
      *) return 1 ;;
    esac
  else
    case "$agent" in
      claude) echo "$PWD/.claude/skills" ;;
      agents) echo "$PWD/.agents/skills" ;;
      opencode) echo "$PWD/.opencode/skills" ;;
      gemini) echo "$PWD/.gemini/skills" ;;
      *) return 1 ;;
    esac
  fi
}

installed=()
for agent in "${agents[@]}"; do
  dir="$(target_dir "$agent")" || { echo "Unknown agent: $agent" >&2; exit 1; }
  mkdir -p "$dir"
  for skill in "${SKILLS[@]}"; do
    dest="$dir/$skill"
    if [[ -e "$dest" || -L "$dest" ]]; then
      if [[ $assume_yes -eq 0 ]]; then
        case "$(ask "$dest exists. Overwrite? [y/N]: " n)" in
          y|Y) ;;
          *) echo "Skipped $dest"; continue ;;
        esac
      fi
      rm -rf "$dest"
    fi
    if [[ "$mode" == "link" ]]; then
      ln -s "$src_root/skills/$skill" "$dest"
    else
      cp -R "$src_root/skills/$skill" "$dest"
    fi
    installed+=("$dest")
  done
done

echo
if [[ ${#installed[@]} -eq 0 ]]; then
  echo "Nothing installed."
  exit 0
fi
echo "Installed (${mode}):"
printf '  %s\n' "${installed[@]}"
echo
echo "Restart your agent, then try:  /write-gdd <describe your game>  or  /write-prd <describe your feature>"
