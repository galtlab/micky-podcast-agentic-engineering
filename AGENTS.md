# Micky Podcast — Agentic Engineering Skills

This repo is meant to be usable by OpenCode and other AGENTS.md-aware coding agents.

## Available skills

OpenCode can load the native skills from `.opencode/skills/*/SKILL.md`.

Use them as follows:

- `agentic-engineering-workflow`: apply when planning or executing AI-assisted software work.
- `source-code-context`: apply when integrating packages/frameworks; search actual local source before guessing APIs.
- `code-structure-cleanup`: apply after a working feature to remove duplicated mechanics without changing behavior.
- `grep-loop-review-workflow`: apply when iterating on PR review feedback until tests/checks pass.

## Agent operating rules

1. Keep work PR-sized and reviewable.
2. Search existing code before creating new abstractions.
3. Prefer source-code references over stale docs when integrating external tools.
4. Build the smallest working version first, then do cleanup.
5. Run relevant tests/typechecks, or state clearly why they cannot run.
6. Summarize changes, checks, and remaining human decisions.
