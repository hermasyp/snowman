# PRD Template

Copy everything below the line into the PRD file. Replace each `<placeholder>`. Delete every `>` guidance line once its section is filled. Keep the fixed vocabulary exactly as written, in English: headings, ID prefixes, table headers, and enumerated values (Draft, Lite, P0, MUST, Low/Med/High, Yes/No). Write everything else in the user's language.

A number the user did not give (a target, a limit, a budget) may be proposed; reference the assumption that records it, e.g. `≥ 15% (A-3)`.

A section that does not apply stays, with the single line `N/A: <reason>`.

ID prefixes: `G` goal, `NG` non-goal, `US` user story, `FR` functional requirement, `NFR` non-functional requirement, `A` assumption, `D` dependency, `R` risk, `Q` open question. Numbers are never reused, even after an item is removed.

---

# PRD: <Feature or Product Name>

| Field | Value |
|---|---|
| Status | Draft |
| Version | 0.1 |
| Owner | <name or TBD> |
| Last updated | <YYYY-MM-DD> |
| Mode | Lite \| Full |
| Related | <links to designs, tickets, ADRs, or "none"> |

## 1. Overview

> Three short paragraphs a stakeholder can read in 30 seconds.

**Problem:** <1–2 sentences: who hurts, and how.>

**Solution:** <1–2 sentences: what we will build.>

**Why now:** <1 sentence: the trigger.>

## 2. Problem & Context

> Current state, the pain, and evidence. Unknown evidence is written as `TBD` and gets an Open Question.

- **Current state:** <how it works today, or "does not exist">
- **Pain points:**
  - <pain 1>
  - <pain 2>
- **Evidence:** <tickets, metrics, quotes, or TBD>

## 3. Goals & Success Metrics

> Every goal has a metric with a baseline, target, method, and timeframe. One metric is marked Primary. A guardrail is a metric that must not get worse.

| ID | Goal | Metric | Baseline | Target | Measured by | Timeframe |
|---|---|---|---|---|---|---|
| G-1 | <goal> | <metric> (Primary) | <value or TBD> | <value> | <event, query, survey, benchmark> | <e.g. 30 days after launch> |
| G-2 | <goal> | <metric> | | | | |

**Guardrails:** <metric that must not regress, with its threshold>

## 4. Non-Goals & Boundaries

### 4.1 Non-Goals

> At least three concrete exclusions that someone could reasonably assume are included. Each says what is excluded and, if deferred, when it might return.

- **NG-1:** <excluded thing> (<deferred to Phase N / not planned>)
- **NG-2:** ...
- **NG-3:** ...

### 4.2 Agent Boundaries

> Rules for the developer or AI agent implementing this PRD. Specific to this project, not generic advice.

- ✅ **Always:** <e.g. run the test suite before marking a story done; follow the existing API error format>
- ⚠️ **Ask first:** <e.g. adding a dependency; changing the database schema of existing tables; touching auth>
- 🚫 **Never:** <e.g. commit secrets; modify the billing module; delete user data in migrations>

## 5. Users & Personas

| Persona | Description | Primary need |
|---|---|---|
| <name / role> | <who they are, context, technical level> | <what they need from this feature> |

**Roles & permissions:**

| Action | <Role A> | <Role B> |
|---|---|---|
| <action> | ✅ | ❌ |

## 6. User Stories & Acceptance Criteria

> One story per user-visible capability, sized for one focused implementation session. Priority: P0 = MVP, must ship; P1 = important, next phase; P2 = nice to have. Acceptance criteria use Given/When/Then and describe observable behaviour a test can check. Cover at least one failure or edge case per P0 story.

### US-001: <Short title>

- **Priority:** P0
- **Story:** As a <persona>, I want <capability> so that <benefit>.
- **Acceptance criteria:**
  - [ ] **Given** <context>, **when** <action>, **then** <observable result>.
  - [ ] **Given** <failure context>, **when** <action>, **then** <error behaviour>.
- **Requirements:** FR-001, FR-002

### US-002: <Short title>

...

## 7. Functional Requirements

> What the system must do. Use MUST / SHOULD / MAY (RFC 2119). Each requirement is one testable statement and traces to at least one story.

| ID | Requirement | Level | Story |
|---|---|---|---|
| FR-001 | The system <does X> when <condition>. | MUST | US-001 |
| FR-002 | | SHOULD | US-001 |

## 8. Non-Functional Requirements

> Quality attributes, each with a number or a named standard. Include only categories that apply; the rest go in one `N/A` line.

| ID | Category | Requirement |
|---|---|---|
| NFR-001 | Performance | <e.g. p95 response time ≤ 300 ms at 50 req/s> |
| NFR-002 | Security | <e.g. endpoint requires authenticated session; rate limit 5 attempts / 15 min / IP> |
| NFR-003 | Privacy | <e.g. no personal data in logs; retention 30 days> |
| NFR-004 | Accessibility | <e.g. WCAG 2.2 AA; full keyboard operation> |
| NFR-005 | Reliability | <e.g. 99.9% monthly availability; retries with backoff> |
| NFR-006 | Observability | <e.g. events X, Y emitted; error rate alert above 2%> |

## 9. User Experience & Flows

### 9.1 Primary flow

1. <User does ...>
2. <System responds ...>
3. ...

### 9.2 States & edge cases

> Every screen or endpoint in the primary flow: what the user sees in each state.

| Screen / endpoint | Loading | Empty | Error | Success |
|---|---|---|---|---|
| <name> | <...> | <...> | <...> | <...> |

**Edge cases:** <concurrent edits, expired session, offline, duplicate submit, very large input, ...>

**Design references:** <links, existing components to reuse, or "none">

## 10. Technical Considerations

> Decisions and constraints that shape the implementation, written as behaviour and contracts. No code. For brownfield work, name the existing modules and patterns to follow. Every stack choice has a reason sourced from the user or the codebase.

### 10.1 Tech stack

| Layer | Choice | Reason |
|---|---|---|
| <Frontend / Backend / Database / Hosting / ...> | <technology, version if it matters> | <existing stack / user requirement / trade-off> |

### 10.2 Architecture overview

<Components involved and how data flows between them, in a few sentences or a short list. A Mermaid diagram is fine.>

### 10.3 Data model

| Entity | Key fields | Notes |
|---|---|---|
| <entity> | <field: type, ...> | <new / changed / constraints> |

### 10.4 Interfaces & integrations

| Interface | Direction | Contract |
|---|---|---|
| <endpoint, event, external API> | <in / out> | <inputs, outputs, errors, auth> |

### 10.5 Constraints

- <performance budget, platform limits, backwards compatibility, migration rules, ...>

## 11. AI System Requirements

> Only for features that use an LLM or ML model; otherwise `N/A: no AI component`.

- **Model & tools:** <model, tools/APIs it may call, context sources>
- **Inputs → outputs:** <what goes in, what comes out, format>
- **Evaluation:** <eval set size and source, metric, pass threshold>
- **Guardrails:** <what it must refuse or never output; human-in-the-loop points>
- **Failure behaviour:** <low confidence, timeout, provider outage>
- **Budget:** <cost and latency per request>

## 12. Testing & Verification

> How we prove the PRD is met. Map test levels to what they cover.

| Level | Covers | Notes |
|---|---|---|
| Unit | <business rules in FR-...> | |
| Integration | <API contracts, DB, external services> | |
| End-to-end | <primary flow in 9.1> | |
| Manual / UAT | <what a human checks, who signs off> | |

**Definition of Done (every story):** acceptance criteria pass as automated tests where feasible; lint, type check, and test suite pass; no new errors in logs; docs updated where behaviour changed.

## 13. Assumptions & Dependencies

| ID | Type | Statement | If wrong |
|---|---|---|---|
| A-1 | Assumption | <what we believe is true> | <impact> |
| D-1 | Dependency | <team, service, vendor, or decision we rely on> | <impact if late or unavailable> |

## 14. Risks & Mitigations

| ID | Risk | Likelihood | Impact | Mitigation | Owner |
|---|---|---|---|---|---|
| R-1 | <risk> | Low / Med / High | Low / Med / High | <action> | <name or TBD> |

## 15. Implementation Plan

> Phases in delivery order. Phase 1 is the MVP and contains every P0 story. Each step is a tracer bullet: a thin vertical slice through every layer it touches, demoable on its own, sized for one focused session, ordered so each step only depends on earlier ones. Add Phase 0 only when prerequisites from section 13 must be built first; otherwise delete it.

### Phase 0: Foundations

- **Goal:** <the prerequisites Phase 1 needs, e.g. project setup, login, product catalog>
- **Dependencies:** D-1
- **Steps:**
  1. <minimal end-to-end foundation slice> (D-1)
- **Exit criteria:** <e.g. a user can sign in and see the product list in staging; test suite runs in CI>

### Phase 1: <MVP name>

- **Goal:** <what is true when this phase ships>
- **Stories:** US-001, US-002
- **Steps:**
  1. <slice 1: e.g. "Persist and fetch X end to end (schema, API, minimal UI, tests)"> (US-001)
  2. <slice 2> (US-001)
  3. <slice 3> (US-002)
- **Exit criteria:** <observable, checkable: e.g. all P0 acceptance criteria pass in staging; G-1 metric is being recorded>

### Phase 2: <name>

- **Goal:** ...
- **Stories:** ...
- **Steps:** ...
- **Exit criteria:** ...

## 16. Release & Rollout

- **Rollout:** <feature flag, % rollout, beta group, or "all at once">
- **Migration:** <data or schema migration, backfill, or "none">
- **Rollback:** <how to undo safely>
- **Communication:** <changelog, docs, support briefing, or "none">

## 17. Open Questions

| ID | Question | Owner | Blocking? | Due |
|---|---|---|---|---|
| Q-1 | <question> | <name or TBD> | Yes / No | <date or TBD> |

## 18. Glossary

| Term | Definition |
|---|---|
| <term> | <meaning in this product> |

## 19. Changelog

| Version | Date | Change |
|---|---|---|
| 0.1 | <YYYY-MM-DD> | Initial draft |
