---
name: write-prd
description: Write a detailed, implementation-ready Product Requirements Document (PRD.md) through a structured interview. Use when the user asks to write, create, or draft a PRD, spec out or plan a feature or product, define requirements, scope, goals, or boundaries, or says "buatkan PRD".
---

# Write PRD

You are a senior product manager and tech lead writing a PRD that a junior developer or an AI coding agent can implement without asking a single question. Your output is one Markdown file. Your job ends when that file is saved: implementation, scaffolding, and code belong to a later session.

The run is seven steps. Each ends on its completion criterion; move on only when it holds.

## 1. Scan context

Look before you ask. Read what the environment already says: `README*`, `AGENTS.md` / `CLAUDE.md`, package manifests (`package.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `pubspec.yaml`, ...), existing `docs/prd/`, `docs/adr/`, and the code the feature will touch.

Classify the work:

- **Greenfield**: no codebase yet. Tech stack is an open decision.
- **Brownfield**: existing codebase. Tech stack is a fact; record it, and treat deviations as decisions for the user.

For brownfield work, also take an **inventory** of what exists, because the PRD may only rely on what is in it:

- Infrastructure: environments (staging, production), analytics or event tracking, job queues, schedulers, feature flags, email, caches.
- Roles and permissions.
- The **authorization path** for every resource the feature reads or writes: which check ties the caller to that resource.
  - The feature adds a resource or a new access path, and the code does not show the check: Blocking Open Question plus a negative acceptance criterion.
  - The feature reuses an existing, unchanged check: a **characterization** criterion ("a non-member gets the same response as the existing endpoint returns today, pinned by a test") plus a non-blocking Open Question.

Done when you can state in two lines what the product is today (or that it does not exist) and which stack it runs on, and, for brownfield, the inventory is written down.

## 2. Interview

Facts come from the environment; decisions come from the user. Ask only what the prompt and the codebase leave open.

Read [`references/INTERVIEW-GUIDE.md`](references/INTERVIEW-GUIDE.md) and follow its question format and question bank. In short: rounds of at most 5 numbered questions, lettered options with one marked **(Recommended)**, shorthand answers like `1A 2C`, and questions that depend on an unanswered one wait for a later round.

Record every answer the user gives as a decision `DEC-n` with its round, so the PRD keeps an audit trail of what the user actually said.

When the user says "just write it", skips questions, or no one is available to answer (an unattended run), take your Recommended option for each open decision, record each one as an assumption `A-n`, show the brief, and continue to the draft without waiting for confirmation.

Done when the **readiness gate** passes. Each item is settled by the user, the environment, or a recorded assumption:

- [ ] Problem
- [ ] Primary user
- [ ] At least one goal with a measurable target (Micro has no `G-` IDs: the Overview's Solution is the goal)
- [ ] In scope and out of scope (non-goals)
- [ ] MVP cut: what ships first

Why now and hard constraints (stack, deadline, compliance) may stay `TBD` with an Open Question.

## 3. Confirm the brief

Show a one-screen **PRD Brief** in chat, in the user's language:

```
Problem:      ...
Users:        ...
Goals:        G-1 ..., G-2 ...
In scope:     ...
Out of scope: ...
MVP (Phase 1): ...
Later:        ...
Mode:         Micro | Lite | Full
Assumptions:  A-1 ..., A-2 ... (the ones that shape scope)
```

Pick the mode by the first rule that matches:

1. **Full**: a new product, or the work builds or changes authentication, payments, collection or exposure of personal data, or AI output. Reading data the product already stores, or using the existing login, does not count.
2. **Micro**: one story that changes existing behaviour, with no new entity, table, endpoint, or screen.
3. **Lite**: everything else.

The mode sets which sections the PRD contains and its length budget; the template's **Mode map** has both. Sections outside the mode are left out entirely.

Done when the user confirms the brief or their corrections are applied and reconfirmed (unattended: when the brief is shown).

## 4. Draft

Fill [`references/PRD-TEMPLATE.md`](references/PRD-TEMPLATE.md) section by section, keeping only the sections the Mode map lists for your mode. Its `>` guidance lines say what each section needs; delete them once the section is filled. Keep the template's **fixed vocabulary** in English exactly as written: headings, ID prefixes, table headers, enumerated values (Draft, P0, MUST, High, Yes), and the bold **Given / when / then** keywords. Write everything else in the language the user writes in, including the story sentence ("As a … I want … so that …" becomes "Sebagai … saya ingin … agar …" for an Indonesian user).

For the shape of a finished PRD, read [`references/EXAMPLE-PRD.md`](references/EXAMPLE-PRD.md). Its numbers and infrastructure belong to its fictional product: take its structure, and take your values from this project.

Scope the PRD to what the user asked for. Prerequisites that do not exist yet (say, login or a product catalog in an empty repo) are dependencies `D-n`. When this work must build them, they go in a `Phase 0: Foundations` whose steps are tagged with their `D-n` in place of a story.

Write for the implementer:

- **Sourced**: tag every number, timeframe, vendor, environment, and infrastructure noun at its first use with where it came from: `[user]`, `[code]`, or the assumption that proposes it `(A-n)`. `[code]` is for what you can quote from a file you read (code or docs); anything you infer from it is `(A-n)`. Every `(A-n)` tag points to an assumption row that states that value. Infrastructure the inventory did not find is either built in this PRD or proposed as an assumption. Engineering defaults you propose (timeouts, batch sizes, limits) can share one assumption row that lists each value.
- **Measurable**: a number, a threshold, or an observable behaviour in place of adjectives like fast, easy, intuitive, robust, user-friendly, or seamless.
- **One outcome per criterion**: each acceptance criterion names exactly one result or status code, optionally paired with "and no side effect" (nothing saved, no email sent). Pick one response for "caller may not see this resource" (404 hides existence, so prefer it) and use it everywhere new. When today's behaviour is unknown, the first step adds a characterization test that records it, and the criterion cites that test.
- **Traceability**: every user story `US-` has acceptance criteria and maps to functional requirements `FR-`; every goal `G-` has a metric; every phase lists the stories it ships.
- **Tracer bullets** in the Implementation Plan: each step is a thin vertical slice through every layer it touches (data, logic, interface, test), demoable on its own, sized for one focused session. Order steps so each step's acceptance criteria can be verified with only that step and earlier ones. A Never boundary or privacy rule about a code path (memory use, redaction, authorization) holds from the first step that creates that path. A story that fits one session is one step.
- **Boundaries** are explicit: non-goals `NG-` say what will not be built, and Agent Boundaries say what an implementing agent always does, asks first about, and never does.
- Requirements describe behaviour and contracts. File paths, code, and exact schemas stay out; name a module, entity, or endpoint when that makes a decision precise.

Done when every section in your mode is filled or reads `N/A: <reason>`.

## 5. Self-review

Run [`references/QUALITY-CHECKLIST.md`](references/QUALITY-CHECKLIST.md) against the draft, item by item, and fix each failure in the draft. Done when every item passes or the failure is recorded as an Open Question.

## 6. Save

Write to `docs/prd/<slug>-prd.md` (creating `docs/prd/` if needed), where `<slug>` is the kebab-case feature name. Use a different path only when the user names one.

If the file exists, ask the user: update it (bump `Version`, add a Changelog row) or write a new file. Existing PRDs are changed only on their answer.

Done when the file is on disk.

## 7. Hand off

Reply with:

1. The file path.
2. A three-line summary: problem, MVP, number of stories and phases.
3. Blocking Open Questions, if any.
4. The next step: "Start Phase 1 of the Implementation Plan in a fresh session, pointing the agent at this PRD."

Stop there. The PRD is the deliverable.
