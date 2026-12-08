# PRD Template

Copy the sections your mode needs (see the Mode map) into the PRD file. Replace each `<placeholder>` with a value from this project; placeholders carry no defaults. Delete every `>` guidance line once its section is filled. Keep the fixed vocabulary exactly as written, in English: headings, ID prefixes, table headers, and enumerated values (Draft, Micro, Lite, Full, P0, MUST, Low/Med/High, Yes/No). Write everything else in the user's language.

**Source tags.** Tag every number, timeframe, named standard (RFC, WCAG), vendor, environment, and infrastructure noun at its first use: `[user]` (the user said it), `[code]` (found in the codebase or its docs), or `(A-n)` (you propose it; the assumption is in section 13). When another document owns the value, its cross-document reference is the tag: `[cafe-gdd#GD-004]`.

**IDs.** `G` goal, `NG` non-goal, `US` user story, `FR` functional requirement, `NFR` non-functional requirement, `DEC` user decision, `A` assumption, `D` dependency, `R` risk, `Q` open question. Numbers are never reused, even after an item is removed. A bare ID (`FR-012`) means this document. An ID in another document is written `<stem>#<ID>`, where `<stem>` is that file's name without `.md`: `cafe-contracts-prd#FR-012`, `cafe-gdd#GD-004`.

## Mode map

| Section | Micro | Lite | Full |
|---|---|---|---|
| Metadata, 1 Overview | ✓ | ✓ | ✓ |
| 2 Problem & Context | | ✓ | ✓ |
| 3 Goals & Success Metrics | | ✓ | ✓ |
| 4 Non-Goals & Boundaries | ✓ | ✓ | ✓ |
| 5 Users & Personas | | ✓ | ✓ |
| 6 User Stories & Acceptance Criteria | ✓ (one story) | ✓ | ✓ |
| 7 Functional Requirements | | ✓ | ✓ |
| 8 Non-Functional Requirements | | ✓ | ✓ |
| 9 User Experience & Flows | | ✓ | ✓ |
| 10 Technical Considerations | 10.4 only | ✓ | ✓ |
| 11 AI System Requirements | | | ✓ when AI is involved |
| 12 Testing & Verification | ✓ | ✓ | ✓ |
| 13 Decisions, Assumptions & Dependencies | ✓ | ✓ | ✓ |
| 14 Risks & Mitigations | | ✓ | ✓ |
| 15 Implementation Plan | ✓ (one step) | ✓ | ✓ |
| 16 Release & Rollout | | ✓ | ✓ |
| 17 Open Questions | ✓ | ✓ | ✓ |
| 18 Glossary | | ✓ | ✓ |
| 19 Changelog | ✓ | ✓ | ✓ |
| **Length budget** | ~80 lines | ~250 lines | ~450 lines |

Sections outside the mode are left out entirely; keep the original section numbers for the ones you include. Inside an included section, a part that does not apply reads `N/A: <reason>`.

**Length budget** is a target that catches bloat, with 15% tolerance; sections 13 and 17 do not count toward it. Over budget, trim restated content first: requirements that repeat a criterion, prose that repeats a table, detail the implementer can infer. The **never-trim list** stays whatever the length: acceptance criteria (including 401 and 404 criteria), privacy and security requirements, authorization and High-impact risks, memory or streaming bounds for bulk output, failure-state rows, and any interface or story that another story's inputs depend on. If the PRD is still over budget, keep the content and note the reason in the Changelog. When trimming removed something, list it on a `Deferred:` line under 4.1; when nothing was removed, there is no such line.

---

# PRD: <Feature or Product Name>

| Field | Value |
|---|---|
| Status | Draft |
| Version | 0.1 |
| Owner | <name or TBD> |
| Last updated | <YYYY-MM-DD> |
| Mode | <Micro, Lite, or Full> |
| Related | <links to designs, tickets, ADRs, or "none"> |
| parent | <stem of the PRD this one details, e.g. `cafe-master-prd`> |
| depends_on | <stems of PRDs that must be agreed first, e.g. `cafe-contracts-prd`> |
| source_docs | <stems of design sources, e.g. `cafe-gdd`> |

> `parent`, `depends_on`, and `source_docs` are optional: include a row only when it has a value. A standalone PRD has none of them.

## 1. Overview

> Three short paragraphs a stakeholder can read in 30 seconds. Why now may be `TBD` with an Open Question.

**Problem:** <1–2 sentences: who hurts, and how.>

**Solution:** <1–2 sentences: what we will build.>

**Why now:** <1 sentence: the trigger, or TBD (Q-n).>

## 2. Problem & Context

> Current state, the pain, and evidence. Unknown evidence is `TBD` and gets an Open Question.

- **Current state:** <how it works today, or "does not exist">
- **Pain points:**
  - <pain>
- **Evidence:** <tickets, metrics, quotes with source tags, or TBD (Q-n)>

## 3. Goals & Success Metrics

> Goals are outcomes for users or the business, never "acceptance criteria pass". Every goal has a metric with a baseline (a value or `TBD`), target, method, and timeframe. One metric is Primary. The method names the data store and the query or tool that reads it, which exist [code] or are built here; a ratio names where its denominator comes from ("active workspace" defined from stored data).

| ID | Goal | Metric | Baseline | Target | Measured by | Timeframe |
|---|---|---|---|---|---|---|
| G-1 | <outcome> | <metric> (Primary) | <value [source] or TBD> | <value [source]> | <tracking that exists or is built here> | <period> |

**Guardrails:** <an existing metric this feature could make worse, with its threshold, source tag, and the query or tool that measures it; or "none". A threshold on the new feature itself (its latency, its error rate) is an NFR, not a guardrail.>

## 4. Non-Goals & Boundaries

### 4.1 Non-Goals

> Concrete exclusions someone could reasonably assume are included (Micro: at least one; Lite and Full: at least three). Each says what is excluded and, if deferred, when it might return. No non-goal may contradict a story.

- **NG-1:** <excluded thing> (<deferred to Phase N / not planned>)

### 4.2 Agent Boundaries

> Rules for the developer or AI agent implementing this PRD, specific to this project: name its real modules, data, and conventions.

- ✅ **Always:** <rule>
- ⚠️ **Ask first:** <rule>
- 🚫 **Never:** <rule>

## 5. Users & Personas

> Every actor named in any story or requirement appears in the roles table.

| Persona | Description | Primary need |
|---|---|---|
| <role> | <who they are, context> | <what they need from this feature> |

**Roles & permissions:**

| Action | <Role A> | <Role B> |
|---|---|---|
| <action> | ✅ | ❌ |

## 6. User Stories & Acceptance Criteria

> One story per user-visible capability, sized for one focused implementation session. Priority: P0 = MVP, must ship; P1 = next phase; P2 = nice to have. The story sentence is in the user's language; the bold Given / when / then keywords stay in English. Each acceptance criterion names one response (a status code, a message, or a screen state) and at most one persisted effect (nothing saved, one email queued); a criterion with more becomes two. Cover at least one failure or edge case per P0 story, and for every new access path both the 401 (no session) and the 404 (caller outside the resource) criteria. A story with more than six criteria, or one that adds more than two interfaces, is split. The 401, 404, and flag-off criteria of an interface count once, outside the six. Every actor is a product user; instrumentation belongs in FR or NFR. Micro has no section 7, so its story reads `Requirements: none (Micro)`.

### US-001: <Short title>

- **Priority:** P0
- **Story:** As a <persona>, I want <capability> so that <benefit>.
- **Acceptance criteria:**
  - [ ] **Given** <context>, **when** <action>, **then** <one observable result>.
  - [ ] **Given** <failure context>, **when** <action>, **then** <one error result>.
- **Requirements:** FR-001

## 7. Functional Requirements

> System behaviour behind the stories, using MUST / SHOULD / MAY (RFC 2119). Each requirement adds a rule the acceptance criteria do not already state word for word (validation, limits, ordering, side effects, contracts). Each traces to at least one story, and each story lists it back.

| ID | Requirement | Level | Story |
|---|---|---|---|
| FR-001 | <The system does X when Y.> | MUST | US-001 |

## 8. Non-Functional Requirements

> Quality attributes this feature changes or puts at risk, each with a threshold and a source tag, or a binary rule plus the test that proves it ("no comment body appears in logs; checked by a log-capture test"). List only categories that apply (performance, security, privacy, accessibility, reliability, observability); one `N/A` line covers the rest.

| ID | Category | Requirement |
|---|---|---|
| NFR-001 | <category> | <measurable requirement with source tag> |

## 9. User Experience & Flows

### 9.1 Primary flow

1. <User does ...>
2. <System responds ...>

### 9.2 States & edge cases

> Each screen or endpoint in the primary flow, and what the user sees in each state; `N/A` where a state cannot occur.

| Screen / endpoint | Loading | Empty | Error | Success |
|---|---|---|---|---|
| <name> | <...> | <...> | <...> | <...> |

**Edge cases:** <the ones that apply: concurrent edits, expired session, duplicate submit, very large input, ...>

**Design references:** <links, existing components to reuse, or "none">

## 10. Technical Considerations

> Decisions and constraints that shape the implementation, written as behaviour and contracts. No code. For brownfield work, name the existing modules and patterns to follow.

### 10.1 Tech stack

| Layer | Choice | Reason |
|---|---|---|
| <layer> | <technology> | <[code], [user], or (A-n)> |

### 10.2 Architecture overview

<Components involved and how data flows between them, in a few sentences or a short list. A Mermaid diagram is fine.>

### 10.3 Data model

| Entity | Key fields | Notes |
|---|---|---|
| <entity> | <field: type, ...> | <new / changed / constraints / indexes> |

### 10.4 Interfaces & integrations

> Every interface the feature adds or changes: inputs, outputs, each error with its status, the authorization check, and ordering or pagination rules.

| Interface | Direction | Contract |
|---|---|---|
| <endpoint, event, external API> | <in / out> | <inputs, outputs, errors, auth> |

### 10.5 Constraints

- <constraint with source tag>

## 11. AI System Requirements

> Full mode only, for features that call an LLM or ML model.

- **Model & tools:** <model, tools it may call, context sources>
- **Inputs → outputs:** <what goes in, what comes out, format>
- **Data sent to the provider:** <fields, redaction rules that a test can check>
- **Evaluation:** <eval set size and source, metric, pass threshold>
- **Guardrails:** <what it must refuse or never output; human-in-the-loop points>
- **Failure behaviour:** <low confidence, timeout, provider outage: what the user sees>
- **Budget:** <cost and latency per request, with the cap that enforces it>

## 12. Testing & Verification

> How we prove the PRD is met, using the test tooling that exists [code] or is chosen here.

| Level | Covers | Notes |
|---|---|---|
| <Unit / Integration / End-to-end / Manual> | <FR or US IDs> | |

> The bold label is fixed vocabulary; write the sentence in the user's language.

**Definition of Done (every story):** <acceptance criteria pass as automated tests where feasible; the project's existing lint, type check, and test commands pass; docs updated where behaviour changed.>

## 13. Decisions, Assumptions & Dependencies

> `DEC`: settled by the user (source: round or message). `A`: proposed by you and not confirmed; every product rule the user did not state is one, and each row states every value its tags stand for. `D`: something this work relies on that it does not build in its own stories. With no user answers (an unattended run), write the single line `No user decisions: unattended run.` above the table and use no `DEC` IDs.

| ID | Type | Statement | Source | If wrong |
|---|---|---|---|---|
| DEC-1 | Decision | <what the user decided> | user, round <n> | |
| A-1 | Assumption | <what we believe or propose> | agent | <impact> |
| D-1 | Dependency | <team, service, vendor, or prerequisite> | <code / user / agent> | <impact if late or unavailable> |

## 14. Risks & Mitigations

> Include authorization risks for every new access path. When the feature moves money or produces bulk output, also fill the failure-state table.

| ID | Risk | Likelihood | Impact | Mitigation | Owner |
|---|---|---|---|---|---|
| R-1 | <risk> | <Low / Med / High> | <Low / Med / High> | <action, traced to an FR or step when it is built> | <name or TBD> |

**Failure states** (money and bulk output only; otherwise `N/A: <reason>`):

> One row per terminal state that leaves money or output in a bad place: late payment, payment for a slot that is gone, wrong amount, failed refund, lost webhook, a download or batch that stops midway. "Detected by" names a mechanism (a scheduled check, a reconciliation query, a row count or checksum in the output), not "the user notices".

| State | Detected by | Who acts | How |
|---|---|---|---|
| <state> | <mechanism> | <role> | <action, traced to an FR, step, or Open Question> |

## 15. Implementation Plan

> Phases in delivery order. Phase 1 is the MVP and contains every P0 story. Each step is a tracer bullet: a thin vertical slice through every layer it touches, demoable on its own, sized for one focused session. Order steps so each step's acceptance criteria can be verified with only that step and earlier ones, and so a Never boundary or privacy rule about a code path holds from the first step that creates it. A story that fits one session is one step. Add Phase 0 only when prerequisites from section 13 must be built first.

### Phase 0: Foundations

- **Goal:** <the prerequisites Phase 1 needs>
- **Dependencies:** D-1
- **Steps:**
  1. <minimal end-to-end foundation slice> (D-1)
- **Exit criteria:** <observable, checkable>

### Phase 1: <MVP name>

- **Goal:** <what is true when this phase ships>
- **Stories:** US-001
- **Steps:**
  1. <slice> (US-001)
- **Exit criteria:** <observable, checkable, in an environment that exists [code] or is set up in Phase 0>

## 16. Release & Rollout

- **Rollout:** <flag mechanism that exists [code] or is built here, staged rollout, or "all at once">
- **Migration:** <data or schema migration, backfill, or "none">
- **Rollback:** <how to undo safely>
- **Communication:** <changelog, docs, support briefing, or "none">

## 17. Open Questions

> A question is Blocking only when a wrong guess could expose data, lose money, or force an irreversible change (a destructive migration, a published contract). Every other question has an assumption with a default and is non-blocking, even when a step uses its answer; its Due column may still name that step.

| ID | Question | Owner | Blocking? | Due |
|---|---|---|---|---|
| Q-1 | <question> | <name or TBD> | <Yes / No> | <date or TBD> |

## 18. Glossary

> Domain terms and project-specific acronyms. Common technical acronyms (API, HTTP, JSON, SQL, UI, CI, p95, UTC, JWT, CSV) need no entry.

| Term | Definition |
|---|---|
| <term> | <meaning in this product> |

## 19. Changelog

| Version | Date | Change |
|---|---|---|
| 0.1 | <YYYY-MM-DD> | Initial draft |
