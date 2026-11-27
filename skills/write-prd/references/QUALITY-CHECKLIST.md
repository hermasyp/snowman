# Quality Checklist

Run every item against the draft in step 5 of `write-prd`. Items marked *(Lite/Full)* are skipped in Micro; items about any section outside your mode are skipped too. For each failure, fix the draft. If a fix needs information only the user has, add an Open Question `Q-n` and mark the gap `TBD`. The draft passes when every item is either ✅ or covered by an Open Question.

## Sources (run this as a procedure, not a glance)

- [ ] List every numeral, timeframe, vendor, tool, environment name (staging, preview, production), and infrastructure noun (analytics, event log, queue, scheduler, cron, feature flag, cache, test suite, role) in the draft. Each one carries a source tag at its first use (`[user]`, `[code]`, or `(A-n)`), or is built by a story or Phase 0 step in this PRD.
- [ ] Every `[code]` claim can be quoted from a file read in step 1; inferences from code are `(A-n)`. Nothing the inventory did not find is tagged `[code]`.
- [ ] Every `(A-n)` tag points to an assumption row that states that exact value.
- [ ] Every product rule the user did not state is an assumption `A-n`; every user answer is a decision `DEC-n` with its round (unattended runs: the single "No user decisions" line, no `DEC` IDs).

## Mode & proportion

- [ ] The mode matches the rule in step 3 of `SKILL.md`, applied in order (Full, then Micro, then Lite).
- [ ] The draft contains exactly the sections the Mode map lists for its mode, with no `>` guidance lines left.
- [ ] The draft is within its length budget (sections 13 and 17 excluded), or the Changelog says why not.
- [ ] Nothing on the never-trim list was cut to meet the budget, and anything trimmed is on the `Deferred:` line.
- [ ] *(Lite/Full)* No functional requirement merely restates an acceptance criterion.

## Goals & boundaries

- [ ] *(Lite/Full)* Every goal `G-n` is an outcome (not "tests pass" and not a guardrail) and has a metric, baseline (a value or `TBD`), target, measurement method, and timeframe. Exactly one is Primary.
- [ ] *(Lite/Full)* Every guardrail has a threshold, a source tag, and a measurement method that exists or is built here.
- [ ] Non-goals meet the mode minimum (Micro 1, Lite and Full 3), are concrete, and none contradicts a story.
- [ ] Agent Boundaries name this project's real modules, data, or conventions under each of Always, Ask first, Never.

## Stories, criteria & interfaces

- [ ] Every story has priority, the story sentence, and Given/When/Then criteria; every P0 story has a failure or edge-case criterion.
- [ ] Every acceptance criterion states exactly one observable result (one status code, one message, or one state), optionally paired with "and no side effect". "403 or 404" fails; so does "unchanged from today" unless a characterization test records today's result.
- [ ] Every story that touches protected data has an unauthorized-caller criterion. A new resource or access path names its check in 10.4 or has a Blocking Open Question; a reused, unchanged check has a characterization criterion.
- [ ] Every input an interface requires (IDs, lists, tokens) has a source: an existing interface `[code]` or a story in this PRD.
- [ ] Every story fits one focused session; larger ones are split.
- [ ] *(Lite/Full)* Every `FR-n` traces to a story, every story lists its FRs, and every `FR-n` uses MUST, SHOULD, or MAY. Micro stories read `Requirements: none (Micro)`.
- [ ] *(Lite/Full)* Every `NFR-n` has a threshold or a named standard, with a source tag.

## Consistency

- [ ] *(Lite/Full)* Every actor named in a story or requirement appears in the roles table.
- [ ] Numbers that interact agree with each other: timeouts vs retries vs polling windows, hold or expiry times vs flows, pagination or cursor keys vs sort order, rate limits vs the infrastructure that stores them.
- [ ] No P0 requirement depends on behaviour delivered only in a later phase.
- [ ] The same thing has the same name everywhere (fields, roles, endpoints, events, statuses).

## Plan (run the first two items as a procedure)

- [ ] For each acceptance criterion, write down the earliest step after which it can be verified. That step is no later than the step tagged with the criterion's story; reorder or merge steps until it holds.
- [ ] For each Never boundary or privacy rule about a code path (memory use, redaction, authorization), find the first step that creates the path. The rule holds from that step on.
- [ ] Phase 1 contains every P0 story; every phase lists its stories (Phase 0 lists its dependencies).
- [ ] Every step is a vertical slice tagged with its story ID, or with its `D-n` in Phase 0.
- [ ] Every phase has checkable exit criteria that use environments and tools that exist or are built in this PRD.

## Risks

- [ ] *(Lite/Full)* Every High-impact risk has a mitigation, and a mitigation that needs building appears in a requirement or step.
- [ ] *(Lite/Full)* Every terminal state involving money (late payment, failed refund, lost webhook) and every partially delivered output (a stream that fails midway) has an operational path or an Open Question.
- [ ] *(Lite/Full)* When the PRD proposes cookie-based sessions, it covers CSRF; when it accepts webhooks, it covers signature checks and replays.

## Language & scope

- [ ] Every vague adjective (fast, easy, simple, intuitive, robust, scalable, user-friendly, seamless, modern, secure) is replaced by a measurable statement.
- [ ] *(Lite/Full)* Domain terms and project-specific acronyms are in the Glossary (common technical acronyms are exempt).
- [ ] Fixed vocabulary (headings, ID prefixes, table headers, enumerated values, bold Given/when/then keywords) is in English; everything else, including the story sentence, is in the user's language.
- [ ] The PRD describes behaviour and contracts and contains no implementation code.
- [ ] Every Open Question has an owner (or `TBD`) and a Blocking flag.
