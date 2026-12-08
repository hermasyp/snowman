<p align="center">
  <img src="assets/banner.svg" alt="snowman: agent skill for writing structured, implementation-ready PRDs" width="100%">
</p>

<p align="center">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-2F80ED?style=flat-square"></a>
  <a href="https://agentskills.io/specification"><img alt="Agent Skills spec" src="https://img.shields.io/badge/Agent_Skills-spec-0F2A43?style=flat-square"></a>
  <img alt="Claude Code" src="https://img.shields.io/badge/Claude_Code-ready-D97757?style=flat-square&logo=claude&logoColor=white">
  <img alt="Codex" src="https://img.shields.io/badge/Codex-ready-412991?style=flat-square&logo=openai&logoColor=white">
  <img alt="OpenCode" src="https://img.shields.io/badge/OpenCode-ready-111111?style=flat-square">
  <img alt="Gemini CLI" src="https://img.shields.io/badge/Gemini_CLI-ready-8E75B2?style=flat-square&logo=googlegemini&logoColor=white">
  <img alt="GitHub Copilot" src="https://img.shields.io/badge/Copilot-ready-24292F?style=flat-square&logo=githubcopilot&logoColor=white">
</p>

<p align="center">
  <b>Turn a one-line idea into a PRD (or a game design document) an AI agent can build from.</b><br>
  Interview → Brief → <code>PRD.md</code> / <code>GDD.md</code> → Self-review. Goals you can measure, boundaries you can enforce, a plan you can ship step by step.
</p>

<p align="center">
  <a href="#-skills">Skills</a> ·
  <a href="#-install">Install</a> ·
  <a href="#-usage">Usage</a> ·
  <a href="#-how-it-works">How it works</a> ·
  <a href="#-whats-in-the-prd">What's in the PRD</a> ·
  <a href="#-linked-documents-and-game-projects">Linked documents</a> ·
  <a href="#-bahasa-indonesia">Bahasa Indonesia</a>
</p>

---

## ✨ Why snowman

Most PRD prompts produce a wall of nice-sounding text. `write-prd` produces a document a junior developer or a coding agent can implement **without asking a single question**.

| | |
|---|---|
| 🎯 **Measurable goals** | Every goal has a metric, baseline, target, method, and timeframe. "Fast" and "intuitive" are rewritten as numbers. |
| 🧱 **Clear boundaries** | Explicit non-goals, plus ✅ Always / ⚠️ Ask first / 🚫 Never rules for the agent that implements the PRD. |
| 🗣️ **Interview first** | Short rounds of multiple-choice questions, each with a recommended answer. Uses your harness's clickable question cards when it has them (such as `AskUserQuestion` in Claude Code); otherwise reply with `1A 2C 3B`. |
| 🔍 **No hallucinated facts** | It inventories your codebase (stack, infrastructure, auth checks). Every number and tool is tagged `[user]`, `[code]`, or an assumption `(A-n)`; anything unknown becomes `TBD` plus an Open Question. |
| 🔗 **Full traceability** | Goals ↔ metrics, stories ↔ requirements ↔ acceptance criteria, phases ↔ stories. |
| 🪜 **Step-by-step plan** | Phased implementation plan built from vertical slices (tracer bullets), ordered by dependency, each sized for one session. |
| 🧰 **Tech stack when it matters** | A stack table with a reason for every choice; brownfield projects keep their existing stack. |
| ✅ **Self-review gate** | A quality checklist (sources, proportion, consistency, traceability, plan order) runs before the file is saved. |
| 📏 **Right-sized** | Three modes: **Micro** (~80 lines, one small change), **Lite** (~250 lines), **Full** (new products, auth, payments, personal data, AI). |
| 🌏 **Your language** | Headings and IDs stay in English for agents; the body follows the language you write in. |
| 🔌 **Works everywhere** | Plain [Agent Skills](https://agentskills.io/specification) format: Claude Code, Codex, OpenCode, Gemini CLI, Copilot, Cursor, and any agent that reads `AGENTS.md`. |

## 🧩 Skills

| Skill | Writes | Use it for |
|---|---|---|
| [`write-prd`](skills/write-prd/SKILL.md) | `docs/prd/<slug>-prd.md` | A feature or product PRD, standalone or one of a linked set |
| [`write-gdd`](skills/write-gdd/SKILL.md) | `docs/gdd/<slug>-gdd.md` | A game design document: vision, core loop, `GD-nnn` rules, economy, content tables, milestones |

## 📦 Install

### ⚡ Quick install (any agent)

Uses the `skills` CLI (Node.js 22.20+). It asks which agents to install for:

```bash
npx skills add hermasyp/snowman
```

Pick agents and scope up front:

```bash
npx skills add hermasyp/snowman -a claude-code -a codex -a opencode -g
```

`-g` installs for your user; omit it to install into the current project. Update later with `npx skills update`.

<details>
<summary><b><img src="https://cdn.simpleicons.org/claude/D97757" width="14" height="14"> Claude Code</b>: plugin marketplace</summary>

Inside Claude Code:

```text
/plugin marketplace add hermasyp/snowman
/plugin install snowman@snowman
```

Or from the shell:

```bash
claude plugin marketplace add hermasyp/snowman
```

```bash
claude plugin install snowman@snowman
```

Plugin skills are namespaced, so invoke it as `/snowman:write-prd`. To get the short `/write-prd`, install with `npx skills` or the script instead (pick one method, or you get the skill twice).

</details>

<details>
<summary><b><img src="https://cdn.simpleicons.org/openai/412991" width="14" height="14"> Codex</b></summary>

Codex discovers skills in `~/.agents/skills` (user) and `.agents/skills` (repo):

```bash
npx skills add hermasyp/snowman -a codex -g
```

Or with the script: `bash scripts/install.sh --agent agents --global`. In Codex, type `$` or `/skills` to see it.

</details>

<details>
<summary><b>⬛ OpenCode</b></summary>

OpenCode reads `~/.config/opencode/skills`, and also `.claude/skills` and `.agents/skills`, so any of the other installs work too:

```bash
npx skills add hermasyp/snowman -a opencode -g
```

</details>

<details>
<summary><b><img src="https://cdn.simpleicons.org/googlegemini/8E75B2" width="14" height="14"> Gemini CLI</b></summary>

```bash
gemini skills install https://github.com/hermasyp/snowman.git --path skills/write-prd
```

```bash
gemini skills install https://github.com/hermasyp/snowman.git --path skills/write-gdd
```

Gemini CLI also reads `~/.agents/skills`, so the quick install works as well.

</details>

<details>
<summary><b><img src="https://cdn.simpleicons.org/githubcopilot/24292F" width="14" height="14"> GitHub Copilot, Cursor, Windsurf, and 70+ others</b></summary>

```bash
npx skills add hermasyp/snowman -a github-copilot
```

Swap the agent id (`cursor`, `windsurf`, `cline`, `roo`, `kiro-cli`, ...). Run `npx skills add hermasyp/snowman --list` to preview.

</details>

<details>
<summary><b>🐚 Install script</b> (no Node.js needed)</summary>

```bash
curl -fsSL https://raw.githubusercontent.com/hermasyp/snowman/main/scripts/install.sh | bash
```

Non-interactive:

```bash
curl -fsSL https://raw.githubusercontent.com/hermasyp/snowman/main/scripts/install.sh | bash -s -- --agent all --global --yes
```

| `--agent` | Global path | Project path |
|---|---|---|
| `claude` | `~/.claude/skills` | `.claude/skills` |
| `agents` (Codex, OpenCode, Gemini CLI, ...) | `~/.agents/skills` | `.agents/skills` |
| `opencode` | `~/.config/opencode/skills` | `.opencode/skills` |
| `gemini` | `~/.gemini/skills` | `.gemini/skills` |

From a clone, add `--link` to symlink so `git pull` keeps you updated:

```bash
git clone https://github.com/hermasyp/snowman.git ~/snowman
```

```bash
bash ~/snowman/scripts/install.sh --agent all --global --link
```

</details>

<details>
<summary><b>🧩 Other harnesses</b> (DeepSeek-based agents, custom harnesses, anything without skill support)</summary>

1. Copy `skills/write-prd/` (and `skills/write-gdd/` for games) into your project, for example to `.agents/skills/`.
2. Add this to your `AGENTS.md` (or the system prompt your harness uses):

```markdown
## Writing PRDs and GDDs
When asked to write a PRD, product spec, or requirements document, read and follow
`.agents/skills/write-prd/SKILL.md`. When asked for a game design document, follow
`.agents/skills/write-gdd/SKILL.md`. Load the files each one references as its steps need them.
```

The skill uses no agent-specific tools, so any model that can read files and ask questions can run it.

</details>

## 🚀 Usage

Invoke it directly:

```text
/write-prd self-service password reset for our web app
```

Or just ask in your own words; the skill triggers on requests like these:

```text
Write a PRD for a team invite feature
Buatkan PRD untuk fitur notifikasi pembayaran
Spec out an AI summary feature for support tickets
Buatkan GDD untuk game manajemen kafe di Godot 4
```

What a session looks like:

```text
You:    /write-prd team invites by email

Agent:  Brownfield: Next.js 15 + Postgres (Prisma), existing auth via NextAuth.
        Round 1: answer like "1A 2B", or in your own words.

        1. Who can send invites?
           A. Workspace admins only (Recommended: matches current roles)
           B. Any member
           C. Other
        2. What ships first?
           A. Email invite + accept link (Recommended: smallest useful slice)
           B. Email invite + invite management page
           C. Other
        ...

You:    1A 2A 3C

Agent:  PRD Brief ... Mode: Lite. Confirm?

You:    ok

Agent:  Saved docs/prd/team-invites-prd.md
        5 stories, 2 phases. Blocking questions: Q-1 invite expiry.
        Next: start Phase 1 in a fresh session, pointing the agent at this PRD.
```

## 🔁 How it works

```mermaid
flowchart LR
    A[1. Scan context] --> B[2. Interview]
    B -->|readiness gate| C[3. Confirm brief]
    C --> D[4. Draft]
    D --> E[5. Self-review]
    E --> F[6. Save PRD.md]
    F --> G[7. Hand off]
```

| Step | What happens | Done when |
|---|---|---|
| 1. 🔍 Scan context | Reads README, `AGENTS.md`, manifests, existing PRDs. Greenfield or brownfield? | Product and stack stated in two lines |
| 2. 🗣️ Interview | Rounds of ≤ 5 lettered questions with a recommendation each | Readiness gate passes: problem, user, measurable goal, scope, MVP |
| 3. 📝 Confirm brief | One-screen summary; picks Micro, Lite, or Full mode | You confirm |
| 4. ✍️ Draft | Fills the template sections for its mode | Every section in the mode filled or `N/A: <reason>` |
| 5. ✅ Self-review | Runs the quality checklist and fixes failures | Every item passes or becomes an Open Question |
| 6. 💾 Save | Writes `docs/prd/<slug>-prd.md`; never overwrites without asking | File on disk |
| 7. 🤝 Hand off | Summary, blocking questions, next step | It stops; no code is written |

## 📄 What's in the PRD

| # | Section | Highlights |
|---|---|---|
| 0 | Metadata | Status, version, owner, mode |
| 1 | Overview | Problem, solution, why now |
| 2 | Problem & Context | Current state, pain points, evidence |
| 3 | Goals & Success Metrics | `G-n` with baseline → target, method, timeframe, guardrails |
| 4 | Non-Goals & Boundaries | `NG-n` + ✅ Always / ⚠️ Ask first / 🚫 Never |
| 5 | Users & Personas | Personas, roles and permissions matrix |
| 6 | User Stories & Acceptance Criteria | `US-nnn`, P0/P1/P2, Given/When/Then |
| 7 | Functional Requirements | `FR-nnn`, MUST/SHOULD/MAY, linked to stories |
| 8 | Non-Functional Requirements | `NFR-nnn`: performance, security, privacy, a11y, reliability, observability |
| 9 | UX & Flows | Primary flow, loading/empty/error/success states, edge cases |
| 10 | Technical Considerations | Tech stack table with reasons, architecture, data model, interfaces |
| 11 | AI System Requirements | Model, evals, guardrails, budget (only if AI is involved) |
| 12 | Testing & Verification | Test levels, Definition of Done |
| 13 | Decisions, Assumptions & Dependencies | `DEC-n` (what you said), `A-n` (what the agent proposed), `D-n`, each with its source |
| 14 | Risks & Mitigations | Likelihood, impact, mitigation, owner |
| 15 | Implementation Plan | Phases → vertical-slice steps → exit criteria |
| 16 | Release & Rollout | Flags, migration, rollback |
| 17 | Open Questions | `Q-n`, owner, blocking flag |
| 18–19 | Glossary, Changelog | |

Micro mode keeps only Overview, Boundaries, one story, Interfaces, Testing, Decisions, Plan, Open Questions, and Changelog. See finished Lite and Micro examples in [`EXAMPLE-PRD.md`](skills/write-prd/references/EXAMPLE-PRD.md).

## 🔗 Linked documents and game projects

A product that spans several areas gets a set of linked documents instead of one large PRD. Each fact lives in one document; the others cite it as `<file-stem>#<ID>` (for example `cafe-gdd#GD-004`, `cafe-contracts-prd#FR-012`). A PRD's metadata can name its `parent`, the PRDs it `depends_on`, and its `source_docs`; standalone PRDs need none of these.

Recommended order for a game:

1. `/write-gdd`: the game design document, the source of truth for design (`GD-nnn` rules).
2. `/write-prd` for the **master PRD** (Full): vision, scope, roadmap, cross-area decisions, with the GDD in `source_docs`.
3. `/write-prd` for the **contracts PRD** (Lite): data schemas, asset specs, save format, API contracts.
4. `/write-prd` for each **client vertical slice** (core loop, economy, decoration, save/load) and each asset batch, as children of the master PRD that depend on the contracts PRD.
5. Backend and admin PRDs later, when a real need appears (cloud save, purchase validation, live ops).

[`MULTI-PRD-GUIDE.md`](skills/write-prd/references/MULTI-PRD-GUIDE.md) explains what each document in the set owns, with an example document map.

### External references

`write-gdd` can point a finished GDD to skills from [gamedev-skills/awesome-gamedev-agent-skills](https://github.com/gamedev-skills/awesome-gamedev-agent-skills) (Apache-2.0) for implementation, such as `game-ai`, `save-systems`, and the Godot skills. This repository links to them by name only and copies none of their text; [`RELATED-SKILLS.md`](skills/write-gdd/references/RELATED-SKILLS.md) maps them to GDD sections and lists what they do not cover (simulation and tycoon economies, monetization).

## 🗂️ Repository layout

```text
snowman/
├── skills/write-prd/
│   ├── SKILL.md                    # the 7-step workflow
│   └── references/
│       ├── PRD-TEMPLATE.md         # template, mode map, inline guidance
│       ├── INTERVIEW-GUIDE.md      # question format + question bank
│       ├── QUALITY-CHECKLIST.md    # self-review gate
│       ├── MULTI-PRD-GUIDE.md      # linked document sets
│       └── EXAMPLE-PRD.md          # finished Lite and Micro examples
├── skills/write-gdd/
│   ├── SKILL.md                    # the 7-step GDD workflow
│   └── references/
│       ├── GDD-TEMPLATE.md         # template, mode map, inline guidance
│       ├── INTERVIEW-GUIDE.md      # listen, critique, fill gaps
│       ├── QUALITY-CHECKLIST.md    # self-review gate, economy checks
│       ├── RELATED-SKILLS.md       # links to external gamedev skills
│       └── EXAMPLE-GDD.md          # finished Lite example
├── .claude-plugin/                 # Claude Code plugin + marketplace manifests
├── scripts/install.sh              # multi-agent installer
├── assets/                         # logo and banner
└── AGENTS.md                       # contributor notes
```

## 🤝 Contributing

Issues and PRs are welcome. Read [`AGENTS.md`](AGENTS.md) for the conventions, and run before opening a PR:

```bash
claude plugin validate . --strict && bash -n scripts/install.sh
```

## 🇮🇩 Bahasa Indonesia

**snowman** berisi skill untuk agent AI (Claude Code, Codex, OpenCode, Gemini CLI, Copilot, dan lainnya): `write-prd` untuk PRD terstruktur yang siap diimplementasikan, dan `write-gdd` untuk Game Design Document.

**Install cepat:**

```bash
npx skills add hermasyp/snowman
```

**Cara pakai:** ketik `/write-prd <deskripsi fitur>` atau cukup minta "buatkan PRD untuk fitur ...". Agent akan:

1. 🔍 membaca konteks project (stack, dokumen yang sudah ada),
2. 🗣️ bertanya dalam beberapa ronde (jawab singkat seperti `1A 2C`),
3. 📝 menampilkan ringkasan (brief) untuk kamu konfirmasi,
4. ✍️ menulis PRD lengkap: goals terukur, non-goals, boundaries, user stories, requirements, tech stack, risiko, dan rencana implementasi bertahap,
5. ✅ me-review sendiri dengan checklist kualitas,
6. 💾 menyimpan ke `docs/prd/<slug>-prd.md`.

Heading PRD tetap dalam bahasa Inggris supaya konsisten untuk agent, sedangkan isinya mengikuti bahasa yang kamu pakai.

**Untuk game:** mulai dengan `/write-gdd` (GDD jadi sumber kebenaran desain), lalu `/write-prd` untuk PRD induk, PRD kontrak, dan satu PRD per vertical slice. PRD merujuk aturan GDD seperti `cafe-gdd#GD-004` tanpa menyalinnya.

## 📜 License

[MIT](LICENSE) © hermasyp
