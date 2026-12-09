# GDD Template

Copy the sections your mode needs (see the Mode map) into the GDD file. Replace each `<placeholder>` with a value from this game; placeholders carry no defaults. Delete every `>` guidance line once its section is filled. Keep the fixed vocabulary in English: headings, ID prefixes, table headers, and enumerated values (Draft, Micro, Lite, Full, MVP, Later, Yes/No). Write everything else in the user's language.

**Source tags.** In tables, a tag in the column header or caption covers the column; a derived number shows its derivation where it first appears. Tag every number, timeframe, price, rate, and engine version at its first use: `[user]` (the user said it), `[code: <path>]` (read from a project file, such as `project.godot` or `data/items.json`), or `(A-n)` (you propose it; the assumption is in section 10).

**IDs.** `C` concept option (Concept GDD only), `P` pillar, `GD` design rule (`GD-001`), `M` milestone, `DEC` user decision, `A` assumption, `Q` open question. Numbers are never reused, even after an item is removed, because PRDs cite them as `<this-file-stem>#GD-004`.

## Mode map

| Section | Concept | Micro | Lite | Full |
|---|---|---|---|---|
| Metadata | ✓ | ✓ | ✓ | ✓ |
| 1 Vision & Pillars | options table | ✓ (vision + one pillar) | ✓ | ✓ |
| 2 Core Loop | | ✓ | ✓ | ✓ |
| 3 Core Systems | | ✓ (up to 5 rules) | ✓ | ✓ |
| 4 Economy & Progression | | | ✓ | ✓ (with per-level curve) |
| 5 Content & Data | | | ✓ (MVP rows) | ✓ (all rows) |
| 6 Scope | Not planned only | ✓ | ✓ | ✓ |
| 7 Art, Audio & Asset Sources | | | ✓ | ✓ |
| 8 Technical Rules | | Build notes only | ✓ | ✓ |
| 8.1 Related skills | | optional | optional | optional |
| 9 Milestones | | ✓ (one) | ✓ | ✓ |
| 10 Decisions, Assumptions & Open Questions | ✓ | ✓ | ✓ | ✓ |
| 11 Changelog | ✓ | ✓ | ✓ | ✓ |
| **Length** | ~40–80 lines | ~60–90 lines | ~150–300 lines | as the game needs |

Sections outside the mode are left out; keep the original numbers for the ones you include. Length counts the whole file; over the range, trim prose and post-MVP content rows before rules, worked checks, or decisions. A **Concept GDD** (vague request, no one to answer) uses the Concept column: its section 1 is the options table below, with a Blocking `Q-1` "Choose a concept".

---

# GDD: <Game Name>

| Field | Value |
|---|---|
| Status | Draft |
| Version | 0.1 |
| Owner | <name or TBD> |
| Last updated | <YYYY-MM-DD> |
| Mode | <Concept, Micro, Lite, or Full> |
| Engine | <engine and version, or TBD (Q-n)> |
| Platforms | <PC, mobile, web, ...> |

## 1. Vision & Pillars

> Three sentences: what the game is, what the player gets to be or do, and why it is fun. Then 2–4 pillars: short principles that settle design arguments ("Cozy over stressful"). A feature that serves no pillar is a candidate for Later.

**Vision:** <three sentences>

- **P-1:** <pillar>: <what it means in one line>

**Pillar check:** <for each pillar, the degenerate strategy that would break it (mashing, idling, buying one thing only), its best case, and the rule and numbers showing it earns at most about 70% of intended play>

**Concept options** (Concept GDD only, replacing the vision and pillars):

| ID | Fantasy | Loop | Like | Scope and session |
|---|---|---|---|---|
| C-1 | <what the player is or does> | <action -> reward -> spend> | <reference game> | <rough size, session length> (Recommended: <reason>) |

## 2. Core Loop

> The loop as a text diagram of player actions and rewards, then the 30-second test: describe what a new player does in their first 30 seconds and why they want to keep going. If the test needs more than three sentences, the loop is too complex.

```
<action> -> <feedback / reward> -> <spend or decision> -> <action>
```

**30-second test:** <what the player does in the first 30 seconds, and what makes them continue>

**Session:** <typical session length and what ends it>

## 3. Core Systems

> One short paragraph per system, then its rules. Each rule is one sentence of observable behaviour with a `GD-nnn` ID and source tags on its numbers. Systems usually include: customers or agents, orders or tasks, time, economy, building or decoration, upgrades, save and load.

### 3.1 <System name>

<One paragraph: what this system does for the player and which pillar it serves.>

- **GD-001:** <rule>

## 4. Economy & Progression

> Every currency and resource, where it comes from (sources) and where it goes (sinks). Then how progression unlocks content, and the moments that push the player to upgrade.

**Currencies:** <coin, gems, reputation, ...>

| Currency | Source | Amount | Sink | Cost |
|---|---|---|---|---|
| <coin> | <selling an item> | <value (A-n)> | <buying an upgrade> | <value (A-n)> |

**Progression curve:** <how unlocks, levels, or reputation grow over play time; Full: a table per level>

**Upgrade pressure points:** <the moments the player feels a limit (queue too long, too few seats) and the upgrade that relieves it>

**Income levers:** <what the player can do, besides playing longer, to earn more: faster service, more seats, better-paying items>

### 4.1 Balancing check

> For simulation, tycoon, and management games. Fill the targets, then specify the simulation script the implementation builds first.

> Throughput economies (income from customers served or units produced) fill the capacity model and payoff lines. Other economies (in-run gold, meta-progression, character power) replace them with the three "Other economies" lines.

- **Capacity model:** <throughput is the slowest step's rate; customers are lost above <load>% (A-n). Each step time is the sum of the rule durations it spans, shown once.>
- **Target pacing:** <time to first upgrade, time to unlock the next tier, coins per minute at each stage, with tags>
- **Worked check:** <income per session at each stage, summing every source in the table (MVP sources only, one-time rewards on the session they arrive), and when each purchase becomes affordable>
- **Payoff:** <in the worked check's buy order, for each purchase with a gameplay effect: income with it minus income without it, against the state just before the purchase, minus running costs, against its price plus prerequisites; sessions to break even. Purchases that relieve the same customers form one bundle. A purchase that relieves nothing, or that pays off only because it raises demand, is redesigned or moved to Later.>
- **Other economies:** <shop choice: gold per visit vs the stock on offer, and why no purchase dominates>; <power curve: player damage vs enemy health per act, damage taken vs healing>; <meta currency: hours to buy everything, and what the player does after; variety-only purchases need no payoff>
- **Simulation script:** inputs <prices, costs, customer rate, service time, session length>, outputs <coins over time, time to each unlock, idle time>, question it answers <"Can a player afford the second counter within 10 minutes (A-n)?">

## 5. Content & Data

> Tables that will become JSON files or engine resources. Every row has a stable `key` (snake_case) that code and PRDs use. Lite lists the MVP rows; Full lists all.

### 5.1 <Table name, e.g. Menu items>

| key | Name | <field> | <field> | Unlock |
|---|---|---|---|---|
| <item_key> | <display name> | <value (A-n)> | <value> | <condition> |

## 6. Scope

| MVP | Later |
|---|---|
| <feature, with its GD IDs> | <feature, with the trigger that brings it in> |

**Not planned:** <things someone could assume are included but are not>

## 7. Art, Audio & Asset Sources

- **Visual style:** <perspective, resolution, palette, references>
- **Audio:** <music mood, key sound effects>

| Asset need | Source | Licence | Notes |
|---|---|---|---|
| <tileset, characters, UI, sfx, music> | <free or open pack, or "to be made"> | <CC0, CC-BY 4.0, ...> | <attribution required?> |

## 8. Technical Rules

> Rules that keep the project buildable by agents and easy to change. Name the engine's real conventions.

- **Engine:** <engine and version>
- **Folder structure:** <top-level folders and what goes in each>
- **Logic vs presentation:** <game rules live in plain scripts or resources that run without scenes; scenes only display state and forward input>
- **Data:** <content from section 5 lives in <format> under <folder>; no magic numbers in scripts>
- **Saves:** <where and in what format; offline-first unless decided otherwise>

**Build notes** (Micro uses only these three lines in place of the list above):

- **Target:** <engine and version (an assumption when unstated), and export target, e.g. HTML5 for a jam page>
- **Biggest technical risk:** <the one thing most likely to break the build, e.g. audio sync, web export, input latency, and how to check it early>
- **Key asset:** <the one asset the game cannot ship without, its source, and its licence>

### 8.1 Related skills

> Optional. Skills from `RELATED-SKILLS.md` that help implement this game's sections, by name and link only. Leave the section out when none apply.

| GDD section | Skill | Use it when |
|---|---|---|
| <section> | [<skill-name>](<link>) | <the moment in implementation it helps> |

## 9. Milestones

> Each milestone is something a person can play or test, with a check that says it is done. The first milestone plays the innermost loop end to end (one customer served, one combat won, one song played).

| ID | Milestone | Playable result | Done when | Rules covered |
|---|---|---|---|---|
| M-1 | <name> | <what can be played> | <observable check> | <GD-001, GD-002> |

## 10. Decisions, Assumptions & Open Questions

> `DEC`: what the user stated, with its source: `request`, `round 0` (Listen), `critique`, or `round n`. `A`: what you chose, numbers and design choices alike (genre, setting, a rule); each row states every value its tags stand for. A row that changes in an update keeps its ID and gets `superseded by <ID>`. In an unattended run, write `No interview answers for this version's changes; new DEC rows come from the request.` above the table. Each unanswered critique item is its own `A-n` row quoting the concern and the fix.

| ID | Type | Statement | Source |
|---|---|---|---|
| DEC-1 | Decision | <what the user decided> | user, round <n> |
| A-1 | Assumption | <what we propose, with its values> | agent |

| ID | Question | Owner | Blocking? |
|---|---|---|---|
| Q-1 | <question> | <name or TBD> | <Yes / No> |

## 11. Changelog

| Version | Date | Change |
|---|---|---|
| 0.1 | <YYYY-MM-DD> | Initial draft |
