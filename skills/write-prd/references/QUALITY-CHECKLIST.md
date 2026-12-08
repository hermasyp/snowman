# Quality Checklist

Run every item against the draft in step 5 of `write-prd`. Items marked *(Lite/Full)* are skipped in Micro; items about any section outside your mode are skipped too. The *Linked documents* group applies only when the PRD has a `parent`, `depends_on`, or `source_docs` row, or cites another document. For each failure, fix the draft. If a fix needs information only the user has, add an Open Question `Q-n` and mark the gap `TBD`. The draft passes when every item is either ✅ or covered by an Open Question.

The three **audits** (tag, input, order) are worked through line by line and printed as step 5 of `SKILL.md` describes (every line in Micro and Lite; failing lines plus counts in Full), with one Changelog line giving the counts.

## Sources

- [ ] **Tag audit.** List every numeral, timeframe, named standard (RFC, WCAG), vendor, tool, environment name (staging, preview, production), and infrastructure noun (analytics, event log, log aggregation, queue, scheduler, cron, feature flag, cache, CI, test suite, on-call, pilot or internal workspace, role). Each one carries a source tag at its first use (`[user]`, `[code]`, `(A-n)`, or a cross-document reference such as `[cafe-gdd#GD-004]`), or is built by a story or Phase 0 step in this PRD. Every goal and guardrail names its data store, the query or tool that reads it, and where a ratio's denominator comes from.
- [ ] Every `[code]` claim cites a file read in step 1 and the words it quotes; inferences from code are `(A-n)`. Nothing the inventory did not find is tagged `[code]`.
- [ ] Every `(A-n)` tag points to an assumption row that states that exact value; no row holds more than five values.
- [ ] Every product rule the user did not state is an assumption `A-n`. Every user answer is a decision `DEC-n` with its round and full value, and that value is tagged `[user]`. Wholesale acceptance shows as `accepted, round <n>` in the Source column. Unattended runs: the single "No user decisions" line, no `DEC` IDs.

## Mode & proportion

- [ ] The mode matches the rule in step 3 of `SKILL.md`, applied in order (Full, then Micro, then Lite).
- [ ] The draft contains exactly the sections the Mode map lists for its mode, with no `>` guidance lines left.
- [ ] The draft is within its length budget plus 15% (sections 13 and 17 excluded), or the Changelog says why not.
- [ ] Nothing on the never-trim list was cut to meet the budget; anything trimmed is on the `Deferred:` line, and the line is absent when nothing was trimmed.
- [ ] *(Lite/Full)* No functional requirement merely restates an acceptance criterion.

## Goals & boundaries

- [ ] *(Lite/Full)* Every goal `G-n` is an outcome (not "tests pass" and not a guardrail) and has a metric, baseline (a value or `TBD`), target, measurement method, and timeframe. Exactly one is Primary.
- [ ] *(Lite/Full)* Every guardrail is an existing metric the feature could make worse, with a threshold, a source tag, and the query or tool that measures it. Thresholds on the new feature itself are NFRs.
- [ ] Non-goals meet the mode minimum (Micro 1, Lite and Full 3), are concrete, and none contradicts a story.
- [ ] Agent Boundaries name this project's real modules, data, or conventions under each of Always, Ask first, Never.

## Stories, criteria & interfaces

- [ ] Every story has priority, the story sentence, and Given/When/Then criteria; every P0 story has a failure or edge-case criterion.
- [ ] Every acceptance criterion has one Given scenario, one response, and at most one persisted effect, in the user's language. "403 or 404" fails; Givens joined by "or" fail; an API status plus a screen state fails; "unchanged from today" fails unless a characterization test records today's result.
- [ ] **Authorization.** A product with no accounts or access control states that once in 10.4 and skips this item. Otherwise, every new endpoint, screen, event consumer, or resource is a new access path, even behind existing middleware: 10.4 names its resource-level check as data relations, its story has a 401 and a 404 criterion, and section 14 has its authorization risk. The check is written from the data model even when existing middleware is unreadable; a Blocking question appears only when the data model cannot tell who may see the resource. A path that is public by design says so in 10.4 and names what limits it (rate limit, token) instead. An existing path whose access rules are unchanged, when a story changes its behaviour, gets a characterization criterion that asserts the outside caller receives no resource data; a recorded leak or 5xx is replaced by the correct response plus an Open Question.
- [ ] **Input audit.** Everything a behaviour reads has a supplier: every ID or list an interface takes, every token (CSRF, session, signature), every setting or allow-list (with its store and who manages it), every current-user attribute (identity, role, workspace), and every screen in 9.2 (its read interface). Suppliers are existing `[code]` or built here.
- [ ] New settings, flags, and allow-lists reuse an existing mechanism where one exists (`[code]`), and name their store and manager otherwise.
- [ ] Every story has at most six criteria (an interface's 401, 404, and flag-off criteria count once, outside the six) and adds at most two interfaces; larger ones are split. Every story's actor is a product user in the roles table; instrumentation is an FR or NFR, not a story.
- [ ] *(Lite/Full)* Every `FR-n` traces to a story, every story lists its FRs, and every `FR-n` uses MUST, SHOULD, or MAY. Micro stories read `Requirements: none (Micro)`.
- [ ] *(Lite/Full)* Every `NFR-n` has a threshold or named standard with a source tag, or is a binary rule with the test that proves it, and covers the full range the PRD allows (an NFR set at 20,000 rows does not cover a 50,000-row limit).

## Consistency

- [ ] *(Lite/Full)* Every actor named in a story or requirement appears in the roles table.
- [ ] Numbers that interact agree with each other, worked out arithmetically where they combine: timeouts vs retries vs polling windows, retry buttons vs rate-limit windows, hold or expiry times vs flows, pagination or cursor keys vs sort order, rate limits vs the infrastructure that stores them.
- [ ] Always and Never rules agree with the data model (a "store times in UTC" rule vs local-time slot keys fails).
- [ ] No P0 requirement depends on behaviour delivered only in a later phase.
- [ ] The same thing has the same name everywhere, and every cross-reference (FR, US, R, Q IDs) points to the item that says it.

## Plan

- [ ] **Order audit.** For each acceptance criterion, the earliest step after which it can be verified is no later than the step tagged with the criterion's story. For each Never boundary or privacy rule (memory use, redaction, logging of personal data, authorization), the step that first creates its code path is the step that enforces it. Reorder or merge steps until both hold.
- [ ] Phase 1 contains every P0 story; every phase lists its stories (Phase 0 lists its dependencies).
- [ ] Every step is a vertical slice tagged with its story ID, or with its `D-n` in Phase 0.
- [ ] Every phase has checkable exit criteria that use environments and tools that exist or are built in this PRD.

## Risks

- [ ] *(Lite/Full)* Every High-impact risk has a mitigation, and a mitigation that needs building appears in a requirement or step.
- [ ] *(Lite/Full)* When the feature moves money or produces bulk output, the failure-state table has a row for every terminal state, each with a detection mechanism, a role, and an action.
- [ ] *(Lite/Full)* Bulk output (exports, batch jobs) has a memory or streaming bound that holds at the largest size the PRD allows.
- [ ] *(Lite/Full)* When the PRD proposes cookie-based sessions, it covers CSRF; when it accepts webhooks, it covers signature checks and replays.

## Linked documents

- [ ] No fact owned by another PRD or GDD is restated here: it appears as a `<stem>#<ID>` reference, with at most a few words of paraphrase beside it.
- [ ] Every cross-document reference names a file that exists in `docs/prd/` or `docs/gdd/` (`<stem>.md`) and an ID that exists in that file.
- [ ] `parent`, `depends_on`, and `source_docs` name existing documents, and following `depends_on` from this PRD through the other PRDs never leads back to it.

## Language & scope

- [ ] Every vague adjective (fast, easy, simple, intuitive, robust, scalable, user-friendly, seamless, modern, secure) is replaced by a measurable statement.
- [ ] *(Lite/Full)* Domain terms and project-specific acronyms are in the Glossary (common technical acronyms are exempt).
- [ ] Fixed vocabulary (headings, ID prefixes, table headers, enumerated values, bold labels and Given/when/then keywords) is in English; everything else, including the story sentence and the Definition of Done sentence, is in the user's language.
- [ ] The PRD describes behaviour and contracts and contains no implementation code.
- [ ] Every Open Question has an owner (or `TBD`) and a Blocking flag. Blocking is used only where a wrong guess could expose data, lose money, or force an irreversible change; every other question has a default in an assumption row and is non-blocking.
