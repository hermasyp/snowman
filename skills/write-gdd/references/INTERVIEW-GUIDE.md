# Interview Guide

How to run step 2 of `write-gdd`. The design belongs to the user: hear it first, then sharpen it, then fill the gaps with the fewest questions.

## Phase 1: Listen

Ask once, openly, in the user's language. Skip what the prompt already answers. This is round 0: everything the user tells you here, and everything in the original request, becomes a `DEC` row.

```
Before I write anything, tell me the game in your own words:
1. What is it, and what does the player get to be or do?
2. What does the player do again and again (the core loop)?
3. Which games is it like, and what is different about yours?
4. Who is it for, on which platform, and how long is a play session?
5. What must the first playable version have?
```

Reference games are answers: "like Restaurant City" tells you genre, perspective, and loop. Ask what the user wants to keep from them and what to leave out.

## Phase 2: Critique

Reflect the loop back as a text diagram, then give an honest read. Number each concern `K-1`…`K-5`, give your suggested fix, and let the user accept or reject each one ("K1 yes, K2 no"):

- **Boring spots**: a loop step with no decision or no feedback, a wait with nothing to do, rewards that stop growing.
- **No decision**: a feature the player only watches or collects from (a visit that just pays out, a button that is always right to press).
- **Too big**: features that will not fit the stated time, team, or experience; suggest what moves to Later.
- **Collisions**: two rules or pillars that pull against each other (cozy pacing vs a hard fail state).
- **No reason to return**: nothing unlocks, changes, or accumulates between sessions.
- **Unclear economy**: a currency with a source but no sink, a sink nothing pays for, a purchase that relieves nothing or pays off only by raising demand, or income the player cannot influence.

```
K-1 Too big: friend visits need a server. Fix: local NPC cafés in the MVP, online visits Later. Accept?
K-2 Collision: free placement vs customers walking. Fix: grid with fixed seats. Accept?
```

Keep it to the 3–5 concerns that matter most. Send the critique as its own message; it never shares a message with a question round. Accepted and rejected items both become `DEC-n` rows with source `critique`.

## Phase 3: Fill gaps

Ask in rounds of at most 5 numbered questions, all answerable now.

```
Round 1: a few questions before I draft the GDD. Answer like "1A 2C", or in your own words.

1. How does a customer day end?
   A. A fixed day length of a few minutes (Recommended: gives sessions a clear end)
   B. When the player closes the shop
   C. No days; time runs continuously
   D. Other: please describe
```

- Each question has 2–4 concrete options, then a last "Other" option.
- Exactly one option is **(Recommended)**, with a reason of a few words.
- A round holds at most 5 questions; a sixth waits for the next round.
- Questions that depend on an unanswered one wait for the next round.
- When the harness offers a structured question tool (clickable multiple-choice cards), ask the round through it: respect its limits on questions and options, put the recommended option first, and leave out your own "Other" when the tool adds one.

## Question bank

Pick only what the user's description leaves open.

### Vision and feel
- What should the player feel: relaxed, busy, clever, proud?
- What is the theme and setting, and how much story is there?

### Core loop and session
- What happens in one cycle, and what is its reward?
- How long is a session, and what ends it?
- Is there a fail state, or only slower progress?

### Systems
- Who acts in the world (customers, staff, rivals), and how do they behave?
- What can the player build, place, or decorate, and does it change the rules or only the look?
- How does time work: days, real time, pause?

### Economy and progression (simulation, tycoon, management)
- Which currencies exist, how are they earned, and what are they spent on?
- What unlocks over time, and what is the first upgrade a player wants?
- How fast should early progress feel (first upgrade within how many minutes)?
- Is there monetization, and does it touch the economy?

### Content
- How many items, recipes, upgrades, and customer types does the MVP need?

### Art and audio
- Which visual style, perspective, and resolution?
- Will assets be made, bought, or taken from free or open-licence packs?

### Technical
- Which engine and version, and which platforms?
- Single-player and offline, or online features (accounts, cloud saves, leaderboards)?

### Scope and milestones
- What is the smallest version worth playing?
- What is the deadline or rhythm (weekend jam, monthly milestone)?

## Recommending well

A good recommendation follows the user's description and reference games, picks the smaller scope when in doubt, keeps early pacing generous, and prefers free assets and the engine's built-in features.
