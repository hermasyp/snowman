# Quality Checklist

Run every item against the draft in step 5 of `write-gdd`. Items about sections outside your mode are skipped. The *Economy* group applies whenever section 4 lists a currency with a sink; the *Update* group applies when an existing GDD was changed. For each failure, fix the draft; when a fix needs the user, add an Open Question. The draft passes when every item is ✅ or covered by an Open Question.

## Structure

- [ ] The mode matches the rule in step 3 of `SKILL.md` (Micro, then Full, then Lite), and the draft contains exactly the sections the Mode map lists, with no `>` guidance lines left.
- [ ] The file is within its mode's length range, or the extra length is rules, worked checks, and MVP content rather than prose.
- [ ] The vision is three sentences, and there are 2–4 pillars (Micro: one).
- [ ] Every MVP feature serves at least one pillar, and each pillar's promise holds under the rules as written.
- [ ] A Concept GDD offers 2–3 options with one Recommended, has a Blocking `Q-1` "Choose a concept", and invents nothing beyond the options.

## Rules and IDs

- [ ] Every design rule is one sentence of behaviour the player can observe, with a unique `GD-nnn` ID; data formats and code structure are in section 8, not in rules.
- [ ] Every keyword used in a content table (a status, a card type, an effect) is defined by a rule.
- [ ] No ID is reused, and every MVP feature in section 6 and every milestone lists the `GD` rules it covers.

## Sources and decisions

- [ ] Every number, timeframe, price, rate, and engine version carries `[user]`, `[code: <path>]`, or `(A-n)` at its first use; a value that matches a project file carries `[code: <path>]`.
- [ ] Everything the user stated (request, Listen reply, critique answers, rounds) is a `DEC-n` with its source, and appears in the brief's `Decided:` line, not as an assumption.
- [ ] Every design choice you made, numeric or not (genre, setting, fantasy, a rule), is an `A-n` row, and every `(A-n)` tag points to a row that states that value.
- [ ] Each question round had at most 5 questions, and critique items were answered on their own.

## Core loop

- [ ] The loop is a text diagram of player actions and rewards that closes back on itself.
- [ ] The 30-second test fits in three sentences, names what makes the player continue, and agrees with the rules' timings.
- [ ] The session length and what ends a session are stated.

## Economy (when section 4 lists a currency with a sink)

- [ ] Every currency has at least one source and one sink, and the table gives amounts and costs with tags.
- [ ] The worked check in 4.1 computes income per session at each stage from the table's numbers, and the first purchase is affordable within the target time.
- [ ] Every purchase with a gameplay effect pays off: the limit it relieves is actually reached at that stage (worked from the numbers), and it earns back its cost within the sessions stated. A purchase that lowers income or relieves nothing is redesigned or moved to Later.
- [ ] The player has at least one income lever besides playing longer.
- [ ] No currency piles up with nothing left to buy before the MVP's content runs out, or the pile-up is an Open Question.
- [ ] The simulation script is specified with its inputs, outputs, and the question it answers.
- [ ] *Full, when present:* the business model (paid, free-to-play, or both) is stated; rating gains and losses do not inflate at a 50% win rate; a battle pass completes in its season with the stated XP; PvP simulation includes a human attacker against the bot, not only bot against bot.

## Content and data

- [ ] Every content table has a `key` column of unique snake_case keys, and every unlock condition refers to something that exists.
- [ ] Every pool a reward rule draws from has entries at every unlock stage, including the very first session.
- [ ] The MVP content rows match the MVP scope in section 6.

## Scope, assets, and technical rules

- [ ] Scope separates MVP from Later; every Later item names what would bring it in, and "Not planned" lists at least one tempting exclusion.
- [ ] The MVP fits the stated team and time; if it does not, the critique said so and the user's answer is recorded.
- [ ] Every asset source names its licence; free or open-licence sources come first where they fit the style.
- [ ] Technical rules name the engine, the folder structure, where data lives, and how game logic stays separate from scenes and UI. Micro: the three build notes (target, biggest technical risk, key asset and licence) are filled.

## Related skills

- [ ] When section 8.1 is present, every GDD section that has a matching skill in `RELATED-SKILLS.md` for this game's genre and engine is named there, by name and link; when the engine version differs from the version those skills target, 8.1 says so.
- [ ] No text is copied from an external skill collection; any adapted passage names its source and licence (Apache-2.0 for awesome-gamedev-agent-skills).

## Milestones

- [ ] Every milestone produces something playable or testable, with an observable "done when" check.
- [ ] The first milestone plays the core loop end to end, however rough.

## Update (when an existing GDD was changed)

- [ ] `Version` is bumped and the Changelog lists every section added or changed.
- [ ] Every existing `GD`, `DEC`, and `A` row keeps its meaning and tag type; changes are new rows, with the old ones marked `superseded by <ID>`.
- [ ] A Status change from Approved was asked for, or (unattended) is reported in the hand-off.
- [ ] Sections the update did not touch are unchanged; their failures are Open Questions.
- [ ] When the change touches the economy, 4.1 was rerun with the new numbers.

## Language

- [ ] Fixed vocabulary (headings, ID prefixes, table headers, enumerated values) is in English; everything else is in the user's language.
- [ ] Every Open Question has an owner (or `TBD`) and a Blocking flag.
