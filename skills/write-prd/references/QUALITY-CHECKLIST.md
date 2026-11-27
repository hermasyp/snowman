# Quality Checklist

Run every item against the draft in step 5 of `write-prd`. For each failure, fix the draft. If a fix needs information only the user has, add an Open Question `Q-n` and mark the gap `TBD`. The draft passes when every item is either ✅ or covered by an Open Question.

## Completeness

- [ ] The metadata table and every section 1–19 are present, each filled or `N/A: <reason>`, with no `>` guidance lines left.
- [ ] Metadata has status, version, date, and mode.
- [ ] Overview states problem, solution, and why now in at most six sentences.

## Goals & metrics

- [ ] Every goal `G-n` has a metric, baseline (or `TBD`), target, measurement method, and timeframe.
- [ ] Exactly one metric is marked Primary.
- [ ] Targets are numbers or binary observable outcomes; a target the user did not give references its assumption `A-n`.

## Boundaries

- [ ] At least three non-goals, each concrete enough that a reader could have assumed it was in scope.
- [ ] Agent Boundaries list at least one project-specific rule under each of Always, Ask first, Never.

## Stories & requirements

- [ ] Every story has priority, the "As a / I want / so that" sentence, and at least one Given/When/Then criterion.
- [ ] Every P0 story has at least one failure or edge-case criterion.
- [ ] Every acceptance criterion is observable: a test or a person can mark it pass or fail without interpretation.
- [ ] Every story fits one focused session; larger ones are split.
- [ ] Every `FR-n` traces to at least one story, and every story lists its FRs.
- [ ] Every `FR-n` uses MUST, SHOULD, or MAY and states one testable behaviour.
- [ ] Every `NFR-n` has a number, threshold, or named standard.

## Language

- [ ] Every vague adjective (fast, easy, simple, intuitive, robust, scalable, user-friendly, seamless, modern, secure) is replaced by a measurable statement.
- [ ] Every acronym and domain term is in the Glossary or defined on first use.
- [ ] Fixed vocabulary (headings, ID prefixes, table headers, enumerated values) is in English; everything else is in the user's language.

## Sources

- [ ] Every number, name, vendor, and stack choice traces to the user, the codebase, an assumption `A-n`, or a `TBD` with an Open Question.
- [ ] Brownfield: the Tech stack table matches what the codebase actually uses, and every new technology has a reason.
- [ ] Every assumption made on the user's behalf (skipped questions) is listed as `A-n`.

## Plan

- [ ] Phase 1 contains every P0 story, and every phase lists its stories (Phase 0 lists its dependencies).
- [ ] Every step in the Implementation Plan is a vertical slice tagged with its story ID, or with its `D-n` in Phase 0.
- [ ] Every story lists every FR that references it, and every FR's story lists it back.
- [ ] Steps are in dependency order: no step needs a later one.
- [ ] Every phase has checkable exit criteria.
- [ ] Every High-impact risk has a mitigation.

## Scope of the document

- [ ] The PRD describes behaviour and contracts; it contains no implementation code.
- [ ] Every Open Question has an owner (or `TBD`) and a Blocking flag.
