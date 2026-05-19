#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Install Micky Podcast agentic engineering skills for Claude Code and/or OpenCode.

Usage:
  scripts/install-agentic-engineering-skills.sh [--global|--project PATH] [--claude|--opencode|--all]

Defaults:
  --project . --all

Examples:
  # Install into the current project for both Claude Code and OpenCode
  scripts/install-agentic-engineering-skills.sh

  # Install globally for both tools
  scripts/install-agentic-engineering-skills.sh --global

  # Install into another project for Claude Code only
  scripts/install-agentic-engineering-skills.sh --project /path/to/app --claude
EOF
}

MODE="project"
TARGET="."
TOOL="all"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --global)
      MODE="global"
      TARGET=""
      shift
      ;;
    --project)
      MODE="project"
      TARGET="${2:-}"
      if [[ -z "$TARGET" ]]; then
        echo "error: --project requires a path" >&2
        exit 2
      fi
      shift 2
      ;;
    --claude|--opencode|--all)
      TOOL="${1#--}"
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "error: unknown argument: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SKILLS_DIR="$REPO_ROOT/skills"

install_for_tool() {
  local tool="$1"
  local dest_base

  case "$tool" in
    claude)
      if [[ "$MODE" == "global" ]]; then
        dest_base="$HOME/.claude/skills"
      else
        dest_base="$(cd "$TARGET" && pwd)/.claude/skills"
      fi
      ;;
    opencode)
      if [[ "$MODE" == "global" ]]; then
        dest_base="$HOME/.config/opencode/skills"
      else
        dest_base="$(cd "$TARGET" && pwd)/.opencode/skills"
      fi
      ;;
    *)
      echo "error: unsupported tool: $tool" >&2
      exit 2
      ;;
  esac

  mkdir -p "$dest_base"
  for skill_dir in "$SKILLS_DIR"/*; do
    [[ -d "$skill_dir" ]] || continue
    local name
    name="$(basename "$skill_dir")"
    mkdir -p "$dest_base/$name"
    cp "$skill_dir/SKILL.md" "$dest_base/$name/SKILL.md"
    echo "installed $tool skill: $dest_base/$name/SKILL.md"
  done
}

if [[ "$MODE" == "project" ]]; then
  mkdir -p "$TARGET"
fi

case "$TOOL" in
  all)
    install_for_tool claude
    install_for_tool opencode
    ;;
  claude|opencode)
    install_for_tool "$TOOL"
    ;;
esac
