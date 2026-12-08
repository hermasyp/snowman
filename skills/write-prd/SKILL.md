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
- The **authorization path** for every resource the feature reads or writes: which check ties the caller to that resource. A product with no accounts or access control (an offline single-player game, a local tool) says so once in 10.4, and the 401 and 404 criteria below do not apply. Otherwise, two cases, decided by what the feature adds:
  - **New access path**: any new endpoint, screen, event consumer, or resource, even one placed behind existing middleware. The PRD names an explicit resource-level check in 10.4, written as data relations (for example, "the project's workspace is one of the caller's memberships, otherwise 404"), plus a 401 criterion for no session and a 404 criterion for a caller outside the resource. A path that is public by design (sign-up, password reset) says so and names what limits it (rate limit, single-use token). Write the check from the data model even when the existing middleware's source is not in the repo; how the caller's identity is read then becomes a discovery task in the first step, not a Blocking question. Raise a Blocking Open Question only when the data model itself cannot tell you who may see the resource.
  - **Unchanged existing path**: an existing endpoint whose access rules this work leaves alone (a new sort value, a new field on an existing response). A **characterization** criterion pins today's response for an outside caller with a test, and that test also asserts the response carries no data from the resource. When the recorded response is a leak or a 5xx, the criterion states the correct response instead and the gap gets an Open Question.

Prefer mechanisms that already exist (the project's flag convention, its mailer, its logger) over new ones. A new setting, allow-list, or flag names where it is stored and who manages it.

**Linked documents.** When `docs/prd/` or `docs/gdd/` already holds documents, read each one's metadata table (title, Status, Mode, `parent`, `depends_on`, `source_docs`) and place this PRD in that map:

- **Child**: it details part of an existing PRD; set `parent` to that PRD's stem.
- **Parent**: existing PRDs detail parts of what this one covers; they keep pointing to it.
- **Standalone**: neither; the PRD carries none of the link fields.

Also note which PRDs must be agreed before this one (`depends_on`) and which design documents it draws on (`source_docs`, such as a GDD). Ask the user when the request and the metadata leave the place unclear. When the product spans several areas (design, assets, client, backend, admin), read [`references/MULTI-PRD-GUIDE.md`](references/MULTI-PRD-GUIDE.md) for the recommended document set and what each document owns.

Done when you can state in two lines what the product is today (or that it does not exist) and which stack it runs on, and, for brownfield, the inventory is written down; and, when other documents exist, this PRD's place among them is settled.

## 2. Interview

Facts come from the environment; decisions come from the user. Ask only what the prompt and the codebase leave open.

Read [`references/INTERVIEW-GUIDE.md`](references/INTERVIEW-GUIDE.md) and follow its question format and question bank. In short: rounds of at most 5 numbered questions, lettered options with one marked **(Recommended)**, shorthand answers like `1A 2C`, and questions that depend on an unanswered one wait for a later round. When the harness has a structured question tool (clickable multiple-choice cards, such as `AskUserQuestion` in Claude Code), ask each round through it, fitted to its limits as the guide describes; otherwise use the text format.

Record every answer the user gives as a decision `DEC-n` with its round, so the PRD keeps an audit trail of what the user actually said. An option the user picks becomes a `DEC` that states its full value (the number, the rule), and the PRD tags that value `[user]`. When the user accepts your assumptions wholesale ("the rest is fine"), those rows stay `A-n` and their Source becomes `accepted, round <n>`.

For a child PRD, read the parent's section 13 and the `source_docs` first. A decision already settled there is a fact here: cite it as `<parent-stem>#DEC-n` (or `<gdd-stem>#GD-nnn`) and ask only what those documents leave open.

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

1. **Full**: a new product, or the work builds or changes authentication, payments, collection or exposure of personal data, or AI output. Reading data the product already stores, using the existing login, or showing colleagues' names to members of the same workspace does not count.
2. **Micro**: one story that changes existing behaviour, with no new entity, table, endpoint, or screen.
3. **Lite**: everything else.

The mode sets which sections the PRD contains and its length budget; the template's **Mode map** has both. Sections outside the mode are left out entirely. For a PRD in a linked set, the multi-PRD guide shows where each kind of document usually lands; the rule above still decides.

Done when the user confirms the brief or their corrections are applied and reconfirmed (unattended: when the brief is shown).

## 4. Draft

Fill [`references/PRD-TEMPLATE.md`](references/PRD-TEMPLATE.md) section by section, keeping only the sections the Mode map lists for your mode. Its `>` guidance lines say what each section needs; delete them once the section is filled. Keep the template's **fixed vocabulary** in English exactly as written: headings, ID prefixes, table headers, enumerated values (Draft, P0, MUST, High, Yes), and the bold **Given / when / then** keywords. Write everything else in the language the user writes in, including the story sentence ("As a … I want … so that …" becomes "Sebagai … saya ingin … agar …" for an Indonesian user).

For the shape of a finished PRD, read [`references/EXAMPLE-PRD.md`](references/EXAMPLE-PRD.md). Its numbers and infrastructure belong to its fictional product: take its structure, and take your values from this project.

Scope the PRD to what the user asked for. Prerequisites that do not exist yet (say, login or a product catalog in an empty repo) are dependencies `D-n`. When this work must build them, they go in a `Phase 0: Foundations` whose steps are tagged with their `D-n` in place of a story.

Write for the implementer:

- **Sourced**: tag every number, timeframe, named standard (RFC, WCAG), vendor, environment, and infrastructure noun at its first use with where it came from: `[user]`, `[code]`, the assumption that proposes it `(A-n)`, or the document that owns it `[<stem>#<ID>]`. `[code]` is for what you can quote from a file you read (code or docs); anything you infer from it is `(A-n)`. Every `(A-n)` tag points to an assumption row that states that value. Infrastructure the inventory did not find is either built in this PRD or proposed as an assumption. Engineering defaults you propose can share an assumption row per topic (limits, timeouts), up to five values per row.
- **Measurable**: a number, a threshold, or an observable behaviour in place of adjectives like fast, easy, intuitive, robust, user-friendly, or seamless.
- **One outcome per criterion**: each acceptance criterion has one Given scenario and names one response (an API status, a message, or a screen state; an API response and a screen state are two) and at most one persisted effect (nothing saved, one email queued), all in the user's language. A criterion with more becomes two criteria. Pick one response for "caller may not see this resource" (404 hides existence, so prefer it) and use it everywhere new. When today's behaviour is unknown, the first step adds a characterization test that records it, and the criterion cites that test.
- **Sized stories**: a story with more than six acceptance criteria, or one that adds more than two interfaces, is split. The 401, 404, and flag-off criteria of an interface count once, outside the six. Every story's actor is a product user; logging, metrics, and other instrumentation are requirements (FR or NFR), not stories.
- **Blocking is rare**: an Open Question is Blocking only when a wrong guess could expose data, lose money, or force an irreversible change (a destructive migration, a published contract). Every other question gets an assumption with a default and stays non-blocking, even when a step uses its answer.
- **Traceability**: every user story `US-` has acceptance criteria and maps to functional requirements `FR-`; every goal `G-` has a metric; every phase lists the stories it ships.
- **Tracer bullets** in the Implementation Plan: each step is a thin vertical slice through every layer it touches (data, logic, interface, test), demoable on its own, sized for one focused session. Order steps so each step's acceptance criteria can be verified with only that step and earlier ones. A Never boundary or privacy rule about a code path (memory use, redaction, authorization) holds from the first step that creates that path. A story that fits one session is one step.
- **Boundaries** are explicit: non-goals `NG-` say what will not be built, and Agent Boundaries say what an implementing agent always does, asks first about, and never does.
- Requirements describe behaviour and contracts. File paths, code, and exact schemas stay out; name a module, entity, or endpoint when that makes a decision precise.
- **Referenced, not copied**: a fact another PRD or GDD owns (a parent decision, a design rule, a contract field) appears here as its `<stem>#<ID>` reference, with at most a few words of paraphrase beside it, so changing it stays a one-place edit.

Done when every section in your mode is filled or reads `N/A: <reason>`.

## 5. Self-review

Run [`references/QUALITY-CHECKLIST.md`](references/QUALITY-CHECKLIST.md) against the draft, item by item, and fix each failure in the draft.

Its three **audits** are worked through line by line, not done in your head:

1. **Tag audit**: every value and infrastructure noun → its tag → for `(A-n)`, the words of the row that states it; for `[code]`, the file and the quoted words. For every goal and guardrail: the data store and the query or tool that measures it, and where its denominator comes from.
2. **Input audit**: everything a behaviour reads → what supplies it. That covers each ID or list an interface in 10.4 takes, each token (CSRF, session, signature), each setting or allow-list (with who manages it), each current-user attribute (identity, role, workspace), and each screen in 9.2 (the read interface that fills it).
3. **Order audit**: every acceptance criterion → the earliest step after which it can be verified → the step tagged with its story. Every Never or privacy rule → the step that first creates its code path → the step that enforces it; the two are the same step.

Print the audits in chat before saving: in Micro and Lite, every line; in Full, the failing lines and the count of lines checked. Add one Changelog line with the counts (for example, "Audits: 64 tags, 18 inputs, 41 order lines checked; 0 open").

Done when every item and every audit line passes, or the failure is recorded as an Open Question.

## 6. Save

Write to `docs/prd/<slug>-prd.md` (creating `docs/prd/` if needed), where `<slug>` is the kebab-case feature name. Use a different path only when the user names one.

If the file exists, ask the user: update it (bump `Version`, add a Changelog row) or write a new file. Existing PRDs are changed only on their answer.

Done when the file is on disk.

## 7. Hand off

Reply with:

1. The file path.
2. A three-line summary: problem, MVP, number of stories and phases.
3. When `docs/prd/` or `docs/gdd/` holds other documents, the project's document map, one row per document:

   | Document | Type | Mode | Status | parent | depends_on |
   |---|---|---|---|---|---|

4. Blocking Open Questions, if any.
5. The next step: "Start Phase 1 of the Implementation Plan in a fresh session, pointing the agent at this PRD." When a document in `depends_on` is not yet Approved, the next step is to agree on that document first.

Stop there. The PRD is the deliverable.
