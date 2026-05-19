# Micky Podcast — Agentic Engineering Skills

This repository packages four agentic engineering workflows as Claude Code/OpenCode skills.

## How Claude Code should use this repo

Claude Code can load the skills from `.claude/skills/*/SKILL.md` automatically when the task matches.

Prefer these skills when the user asks for AI-assisted software delivery workflows:

- `agentic-engineering-workflow` — end-to-end agentic engineering operating model.
- `source-code-context` — use local source code as agent context instead of guessing APIs.
- `code-structure-cleanup` — cleanup pass after a feature works.
- `grep-loop-review-workflow` — review/fix loop for small PRs.

Keep changes small, run relevant checks, and summarize what changed and what still needs human judgment.
