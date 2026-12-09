# Quality Checklist

Run every item against the draft in step 5 of `write-gdd`. Items about sections outside your mode are skipped. A Concept GDD runs only the *Concept* group and the *Language* group. The *Economy* group applies whenever section 4 lists a currency with a sink; the *Update* group applies when an existing GDD was changed. For each failure, fix the draft; when a fix needs the user, add an Open Question. The draft passes when every item is ✅ or covered by an Open Question.

## Concept (Concept GDD only)

- [ ] It contains exactly the Concept sections of the Mode map.
- [ ] Section 1 offers 2–3 options `C-1`…`C-3`, each with a fantasy, a loop, a reference game, and a rough scope and session length; one is Recommended with a reason.
- [ ] `Q-1` "Choose a concept" is Blocking, and nothing beyond the options is invented (no rules, numbers, or milestones).
- [ ] The request is recorded as `DEC-1` with source `request`.

## Structure

- [ ] The mode matches the rule in step 3 of `SKILL.md` (Micro, then Full, then Lite), and the draft contains exactly the sections the Mode map lists, with no `>` guidance lines left.
- [ ] The file is within its mode's length range, or the extra length is rules, worked checks, and MVP content rather than prose.
- [ ] The vision is three sentences, and there are 2–4 pillars (Micro: one).
- [ ] Every MVP feature serves at least one pillar.
- [ ] For each pillar, the degenerate strategy that would break it (mashing, turtling, idling, buying one thing only) is named, its best case is computed, and it earns at most about 70% of intended play.
- [ ] Every choice a rule offers has a situation, shown with numbers, where each option wins, or is labelled cosmetic.
- [ ] Only the GDD file was written: no backups or scratch copies.

## Rules and IDs

- [ ] Every design rule is one sentence of behaviour the player can observe, with a unique `GD-nnn` ID; data formats and code structure are in section 8, not in rules.
- [ ] Every keyword used in a content table (a status, a card type, an effect) is defined by a rule.
- [ ] No ID is reused, and every MVP feature in section 6 and every milestone lists the `GD` rules it covers.

## Sources and decisions

- [ ] Every number, timeframe, price, rate, and engine version carries `[user]`, `[code: <path>]`, or `(A-n)` at its first use (a column-header or caption tag covers a table column); `[code]` always names its path; a value that matches a project file carries `[code: <path>]`.
- [ ] Every derived number (an average, a total, a rate) shows how it was derived where it first appears.
- [ ] Everything the user stated (request, Listen reply, critique answers, rounds) is a `DEC-n` with its source, and appears in the brief's `Decided:` line, not as an assumption.
- [ ] Every design choice you made, numeric or not (genre, setting, fantasy, a rule), is an `A-n` row, and every `(A-n)` tag points to a row that states that value.
- [ ] Each question round had at most 5 questions, and critique items were answered on their own; in an unattended run, each critique item is its own `A-n` row quoting the concern and the fix.
- [ ] An unattended fix that defers or removes something the user asked for, or supersedes an Approved rule, has a Blocking Open Question.
- [ ] The engine and version are a decision, a `[code: <path>]` fact, or an assumption; never `TBD` outside a Concept GDD.

## Core loop

- [ ] The loop is a text diagram of player actions and rewards that closes back on itself.
- [ ] The 30-second test fits in three sentences, names what makes the player continue, and agrees with the rules' timings.
- [ ] The session length and what ends a session are stated.

## Economy (when section 4 lists a currency with a sink)

The capacity, payoff, hire-speed, and income-lever items apply to throughput economies (income from customers served or units produced). Other economies (in-run gold, meta-progression, character power) use the *Other economies* item instead.

- [ ] Every currency has at least one source and one sink, and the table gives amounts and costs with tags.
- [ ] 4.1 declares one capacity model (throughput is the slowest step's rate; customers are lost above a stated load) as an assumption row, and every payoff uses it; each step time equals the sum of the rule durations it spans.
- [ ] The worked check computes income per session at each stage by summing every source in the table (one-time rewards on the session they arrive; leaving a source out fails), using only MVP sources for MVP pacing; the first purchase is affordable within the target time.
- [ ] Every purchase with a gameplay effect pays off as marginal income (with it minus without it, against the state just before it in the buy order) minus running costs, against its price plus any prerequisite, with the sessions to break even. Purchases that relieve the same customers form one bundle whose payoffs do not add up to more than its gain. A purchase that lowers income, relieves nothing, or pays off only because it raises demand is redesigned or moved to Later.
- [ ] A hire or machine is at least as fast as what it replaces, or the freed player time is shown being used.
- [ ] The player has at least one income lever besides playing longer.
- [ ] No currency piles up with nothing left to buy before the MVP's content runs out, or the pile-up is an Open Question.
- [ ] *Other economies:* each shop visit forces a choice (gold per visit buys less than the stock on offer) and no purchase dominates; player power keeps pace with enemy health per act, and damage taken with healing; a meta currency states the hours to buy everything and what follows. Variety-only purchases are marked as needing no payoff.
- [ ] The simulation script is specified with its inputs, outputs, and the question it answers.
- [ ] *Full, when present:* the business model (paid, free-to-play, or both) is stated; rating gains and losses do not inflate at a 50% win rate; a battle pass completes in its season with the stated XP; PvP simulation includes a human attacker against the bot, not only bot against bot.

## Content and data

- [ ] Every content table has a `key` column of unique snake_case keys, and every unlock condition refers to something that exists.
- [ ] Every reward rule can be filled at every unlock stage from the first session: for each tier or rarity it can roll, entries at least equal the offer size after owned and duplicate items are removed, and a fallback is stated for an empty tier.
- [ ] A rule that rewards each of something (each regular, each boss, each level) has a table row for each one.
- [ ] The MVP content rows match the MVP scope in section 6.

## Scope, assets, and technical rules

- [ ] Scope separates MVP from Later; every Later item names what would bring it in, and "Not planned" lists at least one tempting exclusion.
- [ ] The MVP fits the stated team and time; if it does not, the critique said so and the user's answer is recorded.
- [ ] Every asset source names its licence; free or open-licence sources come first where they fit the style.
- [ ] Technical rules name the engine, the folder structure, where data lives, and how game logic stays separate from scenes and UI. Micro: the three build notes (target, biggest technical risk, key asset and licence) are filled.

## Related skills

- [ ] When section 8.1 is present, it names the most relevant matching skills from `RELATED-SKILLS.md` for this game's genre and engine (up to about eight), by name and link, including any genre skill that matches; when the engine version differs from the version those skills target, 8.1 says so.
- [ ] No text is copied from an external skill collection; any adapted passage names its source and licence (Apache-2.0 for awesome-gamedev-agent-skills).

## Milestones

- [ ] Every milestone produces something playable or testable, with an observable "done when" check.
- [ ] The first milestone plays the innermost loop end to end, however rough (one customer served, one combat won, one song played).

## Update (when an existing GDD was changed)

- [ ] `Version` is bumped and the Changelog lists every section added or changed.
- [ ] Every existing `GD`, `DEC`, and `A` row keeps its meaning; changes are new rows, with the old ones marked `superseded by <ID>`. A tag changed only by upgrading to `[code: <path>]` when a project file confirms the value, with a Changelog entry.
- [ ] A Status change from Approved was asked for, or (unattended) is reported in the hand-off.
- [ ] Sections the update did not touch are unchanged; their failures are Open Questions.
- [ ] When the change touches the economy, 4.1 was rerun with the new numbers.

## Language

- [ ] Fixed vocabulary (headings, ID prefixes, table headers, enumerated values) is in English; everything else is in the user's language.
- [ ] Every Open Question has an owner (or `TBD`) and a Blocking flag.
