# AGENTS.md

Notes for agents and contributors working in this repository.

## What this repo is

A collection of portable [Agent Skills](https://agentskills.io/specification): `write-prd` (PRDs, standalone or linked) and `write-gdd` (game design documents). Each skill lives in `skills/<name>/` with a `SKILL.md` and optional `references/`. The repo is also a Claude Code plugin marketplace (`.claude-plugin/`).

## Using the skill from an agent without skill support

When asked to write a PRD, a product spec, or a requirements document, read and follow `skills/write-prd/SKILL.md`. When asked for a game design document, follow `skills/write-gdd/SKILL.md`. Load the files each one points to in its `references/` as its steps need them.

For a game or any product with several areas, the order is: `write-gdd`, then the master PRD, then the contracts PRD, then one PRD per client vertical slice or asset batch; backend and admin PRDs wait for a concrete need. `skills/write-prd/references/MULTI-PRD-GUIDE.md` has the details.

## External references

`skills/write-gdd/references/RELATED-SKILLS.md` links to skills in [gamedev-skills/awesome-gamedev-agent-skills](https://github.com/gamedev-skills/awesome-gamedev-agent-skills), licensed Apache-2.0. Keep those references to names and links. Text adapted from that repository keeps its attribution and ships with its `NOTICE`.

## Conventions for editing skills

- Frontmatter has only `name` and `description`. `name` matches the folder name: lowercase, digits, hyphens, at most 64 characters. `description` is at most 1024 characters and lists the trigger phrases.
- Keep `SKILL.md` short and procedural: ordered steps, each ending on a completion criterion. Put templates, question banks, and checklists in `references/`.
- Write instructions in English and in positive form (say what to do). Skills stay harness-neutral: no tool names specific to one agent.
- One meaning lives in one file. The template defines section content; the checklist checks it; `SKILL.md` points to both.
- After editing a manifest, run `claude plugin validate . --strict`.
- After editing `scripts/install.sh`, run `bash -n scripts/install.sh`.
- A new skill is added to `SKILLS` in `scripts/install.sh`; the plugin picks up `skills/*` on its own.
