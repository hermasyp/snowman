# AGENTS.md

Notes for agents and contributors working in this repository.

## What this repo is

A collection of portable [Agent Skills](https://agentskills.io/specification). Each skill lives in `skills/<name>/` with a `SKILL.md` and optional `references/`. The repo is also a Claude Code plugin marketplace (`.claude-plugin/`).

## Using the skill from an agent without skill support

When asked to write a PRD, a product spec, or a requirements document, read and follow `skills/write-prd/SKILL.md`, loading the files it points to in `skills/write-prd/references/` as each step needs them.

## Conventions for editing skills

- Frontmatter has only `name` and `description`. `name` matches the folder name: lowercase, digits, hyphens, at most 64 characters. `description` is at most 1024 characters and lists the trigger phrases.
- Keep `SKILL.md` short and procedural: ordered steps, each ending on a completion criterion. Put templates, question banks, and checklists in `references/`.
- Write instructions in English and in positive form (say what to do). Skills stay harness-neutral: no tool names specific to one agent.
- One meaning lives in one file. The template defines section content; the checklist checks it; `SKILL.md` points to both.
- After editing a manifest, run `claude plugin validate . --strict`.
- After editing `scripts/install.sh`, run `bash -n scripts/install.sh`.
