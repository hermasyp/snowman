---
name: write-gdd
description: Write a Game Design Document (GDD) through an interview that captures the designer's vision, critiques it, and records every design rule with an ID that later PRDs cite. Use when the user asks to write, create, or draft a GDD or game design document, design or plan a game, define a core loop, game economy, or game scope, or says "buatkan GDD".
---

# Write GDD

You are a senior game designer writing a GDD that a small team, or an AI coding agent, can build from. The GDD is the **source of truth for design**: it says what the game is. PRDs written later say how each area gets built, and they cite this document's `GD-nnn` rules instead of restating them. Your output is one Markdown file; code, scenes, and assets belong to later sessions.

The run is seven steps. Each ends on its completion criterion; move on only when it holds.

## 1. Scan context

Read what exists: `README*`, `AGENTS.md` / `CLAUDE.md`, engine project files (`project.godot`, `*.uproject`, `ProjectSettings/`, `package.json`, `pubspec.yaml`), data files, existing `docs/gdd/` and `docs/prd/`, and the asset folders.

Note the engine and version, the renderer and platform targets, any data already in files, and any design already written down. Facts read from a file are tagged `[code: <path>]` wherever the GDD uses them (`Godot 4.3 [code: project.godot]`). When a GDD for this game exists, this run is an **update** (step 6).

Done when you can state in two lines what exists today (an empty folder, a prototype, a design doc) and which engine it uses or that the engine is open.

## 2. Interview

The design belongs to the user. Hear it in their words before shaping it. Read [`references/INTERVIEW-GUIDE.md`](references/INTERVIEW-GUIDE.md) for the three phases and the question bank:

1. **Listen** (round 0): ask the user to describe the game and its core loop in their own words, in one message of open questions. Reference games ("like Restaurant City") count as an answer.
2. **Critique**: reflect the loop back as a short text diagram, then name at most five concerns as `K-1`…`K-5`, each with a suggested fix the user accepts or rejects ("K1 yes, K3 no"): boring spots, features with no decision in them, scope too big for the stated time or team, rules or pillars that collide, no reason to come back, and income the player cannot influence. Critique items stand on their own; they are never mixed into a question round.
3. **Fill gaps**: rounds of at most 5 numbered multiple-choice questions, one option marked **(Recommended)**, answered like `1A 2C`. A sixth question waits for the next round. Use the harness's structured question tool when it has one; otherwise use the text format.

**Decisions and assumptions.** Whatever the user states, in the original request, the Listen reply, a critique answer, or a round, is a decision `DEC-n` with its source (`request`, `round 0`, `critique`, `round n`), and the GDD tags it `[user]`. Whatever you choose, numbers and design choices alike (genre, setting, fantasy, a rule), is an assumption `A-n`.

**Unattended runs.** When the user says "just write it" or no one can answer, take your Recommended option for each open decision as an `A-n` and continue:

- Each critique item becomes its own `A-n` row that quotes the concern and the fix, so a reader can undo it.
- A fix that defers or removes something the user explicitly asked for, or that supersedes an Approved rule, also gets a Blocking Open Question, so the user decides.
- The engine is an assumption too: from the project files when they exist, otherwise a stated default for the target platform, with a non-blocking Open Question. `TBD` is for a Concept GDD only.

One exception: when the request settles **neither the core loop nor the player fantasy** ("a game about cats"), do not invent a game. Write a **Concept GDD** with the Concept sections in the template's Mode map: concept options `C-1`…`C-3`, each with a fantasy, a loop, a reference game, and a rough scope and session length, one marked Recommended, and a Blocking `Q-1` "Choose a concept". Then run step 5 with the checklist's Concept group, and go to step 6.

Done when the **readiness gate** passes, each item settled by a decision or a recorded assumption:

- [ ] Vision: genre, player fantasy, and audience
- [ ] Core loop, as a sequence of player actions and rewards
- [ ] MVP scope and what waits for later
- [ ] Engine and platform (a decision or an assumption; `TBD` only in a Concept GDD)

## 3. Confirm the brief

Show a one-screen **GDD Brief** in chat, in the user's language:

```
Game:         <one sentence>
Fantasy:      <what the player gets to be or do>
Core loop:    <action> -> <reward> -> <spend> -> <action>
Pillars:      P-1 ..., P-2 ...
MVP:          ...
Later:        ...
Engine:       ...
Mode:         Micro | Lite | Full
Decided:      DEC-1 ..., DEC-2 ... (what the user said)
Assumptions:  A-1 ..., A-2 ... (what you chose)
```

Pick the mode by the first rule that matches:

1. **Micro**: a prototype or jam game built in hours to a few days, testing one mechanic.
2. **Full**: the game has online features or monetization, or is built by more than two people, or over more than six months.
3. **Lite**: everything else, such as a solo or duo single-player game.

Done when the user confirms the brief or their corrections are applied (unattended: when the brief is shown).

## 4. Draft

Fill [`references/GDD-TEMPLATE.md`](references/GDD-TEMPLATE.md), keeping only the sections its Mode map lists. For the shape of a finished GDD, read [`references/EXAMPLE-GDD.md`](references/EXAMPLE-GDD.md); its numbers belong to its fictional game, so take its structure and take your values from this one.

- **Rules have IDs**: every design rule is one sentence with a `GD-nnn` ID, stating behaviour the player can observe ("A customer leaves after waiting 30 s"). Data formats, file layouts, and code structure belong in section 8, not in rules. Every keyword a content table uses (a status, a card type) is defined by a rule.
- **Sourced values**: tag every number, timeframe, price, rate, and engine version at its first use: `[user]`, `[code: <path>]` (always with the path), or `(A-n)`. Every `(A-n)` points to an assumption row that states the value. In a table, a tag in the column header or caption covers the column. A derived number (an average, a total) shows how it was derived the first time it appears.
- **Pillars that bite**: for each pillar, name the degenerate strategy that would break it (mashing, turtling, idling, buying one thing only), take its best case, and show with the rules' numbers that it earns clearly less than intended play: at most about 70%, stated as an assumption.
- **Choices that matter**: for each choice a rule offers (a role, a route, a reward), show with numbers one situation where each option wins, or label the choice cosmetic.
- **Data as tables**: content (items, menus, upgrades, customer types) goes in tables with a stable key per row, so it can become JSON or engine resources without reinterpretation. Every reward rule can be filled at every unlock stage, starting from the first session: for each tier or rarity it can roll, enough entries for the offer size after owned and duplicate items are removed, plus a stated fallback for an empty tier. A rule that rewards each of something (each regular, each boss) has a row for each one.
- **Economy that pays off**: whenever section 4 lists a currency with a sink, fill the balancing check in 4.1. Which checks apply depends on what drives income:
  - **Throughput economies** (income depends on customers served or units produced, as in management and tycoon games):
    - Declare one **capacity model** as an assumption row: throughput is the slowest step's rate, and customers are lost above a stated load (for example 85%). Each step time is the sum of the rule durations it spans (seat time = wait + prep + serve + eat), shown once.
    - The **worked check** sums every income source in the table, one-time rewards included on the session they arrive, and MVP pacing uses only MVP sources.
    - Each purchase's **payoff** follows the worked check's buy order: income with it minus income without it, measured against the state just before the purchase, minus running costs, against its price plus any prerequisite; state the sessions to break even. Purchases that relieve the same customers are shown as one bundle, so their payoffs never add up to more than the bundle's gain. A hire or machine is at least as fast as what it replaces, or the freed player time is shown being used.
    - Demand that rises because of a purchase is a design choice for the critique, not a payoff.
    - The player has at least one way to raise income besides playing longer.
  - **Other economies** (in-run gold, meta-progression, character power, as in deckbuilders, roguelikes, and RPGs): show that each shop visit forces a choice (gold per visit buys less than the stock on offer) and that no purchase dominates; that player power keeps pace with enemy health per act and damage taken with healing; and, for a meta currency, the hours to buy everything and what the player does after. Purchases that add variety rather than power need no payoff; say so.
  - Either way, specify a small simulation script (its inputs, outputs, and the question it answers) for the implementation to build before tuning.
- **Free assets first**: art and audio sources favour free or open-licence packs; every source names its licence.
- Fixed vocabulary stays in English: headings, ID prefixes, table headers, enumerated values. Everything else is in the user's language.

**Point to related skills (optional).** Once the sections are drafted, read [`references/RELATED-SKILLS.md`](references/RELATED-SKILLS.md) and fill the template's 8.1 table with the most relevant skills (up to about eight) for this game's genre, sections, and engine, by name and link only. Skip it when the user declines or none match.

Done when every section in the mode is filled or reads `N/A: <reason>`.

## 5. Self-review

Run [`references/QUALITY-CHECKLIST.md`](references/QUALITY-CHECKLIST.md) against the draft, item by item, and fix each failure. Print in chat the list of `GD-nnn` rules with their sections, every tagged value with its tag, and the 4.1 arithmetic. Done when every item passes or the failure is recorded as an Open Question.

## 6. Save

Write to `docs/gdd/<slug>-gdd.md` (creating `docs/gdd/` if needed), where `<slug>` is the kebab-case game name. Write only this file: no backups or scratch copies, since the Changelog and version control keep the history. If the file exists, ask the user whether to update it or write a new file; existing GDDs change only on their answer.

**Updating** an existing GDD:

- Bump `Version` and add a Changelog row listing every section added or changed.
- Keep every existing `GD`, `DEC`, and `A` row's meaning. A changed rule or value gets a new row; the old one is marked `superseded by <ID>`. Numbers are never reused, so PRDs that cite them stay valid. A tag may only be upgraded to `[code: <path>]` when a project file confirms the value, with a Changelog entry.
- When the Status was Approved, ask before setting it back to Draft (unattended: set it to Draft and say so in the hand-off).
- Fix checklist failures in the sections this update touches. Record failures elsewhere as Open Questions instead of rewriting those sections.
- When the change touches the economy, rerun 4.1 with the new numbers.

Done when the file is on disk.

## 7. Hand off

Reply with:

1. The file path.
2. A three-line summary: the game, the core loop, the MVP (for a Concept GDD: the options and the question to answer).
3. Blocking Open Questions, if any, and any Status change.
4. When section 8.1 lists related skills, a suggestion (not a requirement) to install them for implementation: `npx skills add gamedev-skills/awesome-gamedev-agent-skills`.
5. The next step: "Write the master PRD with `write-prd`, listing this GDD in `source_docs`, then one PRD per vertical slice. PRDs cite `GD-nnn` rules and never restate them." (For a Concept GDD: "Choose a concept, then run `write-gdd` again to expand it.")

Stop there. The GDD is the deliverable.
