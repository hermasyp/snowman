# Quality Checklist

Run every item against the draft in step 5 of `write-gdd`. Items about sections outside your mode are skipped. The *Economy* group applies to simulation, tycoon, and management games. For each failure, fix the draft; when a fix needs the user, add an Open Question. The draft passes when every item is ✅ or covered by an Open Question.

## Structure

- [ ] The mode matches the rule in step 3 of `SKILL.md`, and the draft contains exactly the sections the Mode map lists, with no `>` guidance lines left.
- [ ] The vision is three sentences, and there are 2–4 pillars (Micro: one).
- [ ] Every MVP feature serves at least one pillar.

## Rules and IDs

- [ ] Every design rule is one sentence of behaviour the player can observe, with a unique `GD-nnn` ID.
- [ ] No ID is reused, and an updated GDD keeps every existing `GD-nnn` number for the same rule.
- [ ] Every MVP feature in section 6 lists the `GD` rules it covers, and every milestone lists the rules it makes playable.

## Sources

- [ ] Every number, timeframe, price, and rate carries `[user]` or `(A-n)` at its first use.
- [ ] Every `(A-n)` points to an assumption row that states that value; every user answer is a `DEC-n` with its round.

## Core loop

- [ ] The loop is a text diagram of player actions and rewards that closes back on itself.
- [ ] The 30-second test fits in three sentences and names what makes the player continue.
- [ ] The session length and what ends a session are stated.

## Economy (simulation, tycoon, management)

- [ ] Every currency has at least one source and one sink, and the table gives amounts and costs with tags.
- [ ] The first upgrade is affordable within the target time stated in 4.1, worked out from the table's numbers.
- [ ] No sink is so cheap that a currency piles up with nothing left to buy, and no early sink needs more than the target pacing allows.
- [ ] Every upgrade pressure point names the limit the player feels and the upgrade that relieves it.
- [ ] The simulation script is specified with its inputs, outputs, and the question it answers.

## Content and data

- [ ] Every content table has a `key` column of unique snake_case keys, and every unlock condition refers to something that exists (a level, an item key, a milestone).
- [ ] The MVP content rows match the MVP scope in section 6.

## Scope, assets, and technical rules

- [ ] Scope separates MVP from Later; every Later item names what would bring it in, and "Not planned" lists at least one tempting exclusion.
- [ ] Every asset source names its licence; free or open-licence sources come first where they fit the style.
- [ ] Technical rules name the engine, the folder structure, where data lives, and how game logic stays separate from scenes and UI.

## Related skills

- [ ] When section 8.1 is present, every GDD section that has a matching skill in `RELATED-SKILLS.md` for this game's engine is named there, by name and link.
- [ ] No text is copied from an external skill collection; any adapted passage names its source and licence (Apache-2.0 for awesome-gamedev-agent-skills).

## Milestones

- [ ] Every milestone produces something playable or testable, with an observable "done when" check.
- [ ] The first milestone plays the core loop end to end, however rough.

## Language

- [ ] Fixed vocabulary (headings, ID prefixes, table headers, enumerated values) is in English; everything else is in the user's language.
- [ ] Every Open Question has an owner (or `TBD`) and a Blocking flag.
