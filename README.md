# Micky Podcast — Agentic Engineering Skills

Resources from David Ondrej's interview with Micky / Michael Shimeles about serious AI building and agentic engineering.

These are packaged as real `SKILL.md` files, not loose prompts, and are now directly usable by **Claude Code** and **OpenCode**.

## What is included

- Canonical skills in `skills/*/SKILL.md`.
- Claude Code project skills in `.claude/skills/*/SKILL.md`.
- OpenCode project skills in `.opencode/skills/*/SKILL.md`.
- `CLAUDE.md` with Claude Code project instructions.
- `AGENTS.md` with OpenCode / agent-compatible project instructions.
- `opencode.json` that allows the included skills for OpenCode.
- `scripts/install-agentic-engineering-skills.sh` to install the skills into any project or globally.

## Skills

1. [Agentic Engineering Workflow](skills/agentic-engineering-workflow/SKILL.md)  
   The full workflow: harness, context, structure, review loop, launch, and security.

2. [Source Code as Agent Context](skills/source-code-context/SKILL.md)  
   How to stop guessing from docs and make the agent reference actual package/repo code.

3. [Code Structure Cleanup](skills/code-structure-cleanup/SKILL.md)  
   Refactor repeated mechanics into reusable service-layer modules after a feature works.

4. [Grep Loop Review Workflow](skills/grep-loop-review-workflow/SKILL.md)  
   Small PR, AI/human review, fix feedback, run tests, repeat until merge-ready.

## Use with Claude Code

From this repository:

```bash
claude -p "Use the agentic engineering workflow skill to plan a small reviewable implementation for <task>."
```

In another project, install the skills first:

```bash
/path/to/micky-podcast-agentic-engineering/scripts/install-agentic-engineering-skills.sh --project /path/to/your/project --claude
cd /path/to/your/project
claude -p "Use the source-code-context skill before integrating <library>."
```

For global Claude Code usage:

```bash
scripts/install-agentic-engineering-skills.sh --global --claude
```

This installs to `~/.claude/skills/*/SKILL.md`.

## Use with OpenCode

From this repository:

```bash
opencode run "Use the agentic-engineering-workflow skill to plan <task>."
```

In another project, install the skills first:

```bash
/path/to/micky-podcast-agentic-engineering/scripts/install-agentic-engineering-skills.sh --project /path/to/your/project --opencode
cd /path/to/your/project
opencode run "Use the grep-loop-review-workflow skill to handle this review feedback: <feedback>."
```

For global OpenCode usage:

```bash
scripts/install-agentic-engineering-skills.sh --global --opencode
```

This installs to `~/.config/opencode/skills/*/SKILL.md`.

## Install into the current project for both tools

```bash
scripts/install-agentic-engineering-skills.sh
```

The default installs both Claude Code and OpenCode skills into the current directory:

- `.claude/skills/*/SKILL.md`
- `.opencode/skills/*/SKILL.md`

## External Resource

- [Michael Shimeles' public skills repo](https://github.com/michaelshimeles/skills/tree/main)
