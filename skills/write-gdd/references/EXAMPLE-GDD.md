# Example GDD

A finished Lite GDD for a fictional management game, Laundry Lane, showing the bar each section should meet. Every number, name, and source belongs to this fictional game: copy the structure, the IDs, the tags, and the level of precision; take every value from your own game.

---

# GDD: Laundry Lane

| Field | Value |
|---|---|
| Status | Draft |
| Version | 0.1 |
| Owner | Dewi |
| Last updated | 2026-12-08 |
| Mode | Lite |
| Engine | Godot 4.3 [user] |
| Platforms | PC (Windows, macOS) [user] |

## 1. Vision & Pillars

**Vision:** Laundry Lane is a cozy 2D game about running a small neighbourhood laundromat. The player loads machines, folds clothes, and grows a tiny shop into the street's favourite stop. The fun is in keeping a gentle rush flowing and making the shop look like yours.

- **P-1:** Cozy over stressful: mistakes slow you down, they never end the game.
- **P-2:** Small decisions often: something worth doing every few seconds.
- **P-3:** Your shop, your style: what you place changes both the look and the flow.

**Pillar check:**
- P-1: ignoring customers costs only coins (GD-002); the day still ends normally.
- P-2: idling earns 0 coins against about 85 a day when serving (4.1), so waiting is never the best move.
- P-3: placing nothing leaves patience at 60 s (GD-008), which loses customers once the level-3 queue builds (4.1).

## 2. Core Loop

```
customer drops a basket -> wash -> dry -> fold -> customer pays coins + tip
        ^                                                   |
        +---- more customers <- buy machines / decor <-------+
```

**30-second test:** A customer walks in with a basket; the player clicks it onto a washer, then into the dryer, then folds it. The customer pays and smiles, a second customer is already waiting, and the shop's first upgrade is shown with its price.

**Session:** One shop day lasts 4 min (A-1) and ends at closing time with a summary of coins earned and customers served.

## 3. Core Systems

### 3.1 Customers

Customers create the steady rush behind P-2; patience keeps it cozy rather than punishing (P-1).

- **GD-001:** At reputation level 1 a customer arrives every 20 s (A-1); the interval drops at higher levels (section 4).
- **GD-002:** A waiting customer has 60 s of patience (A-1); when it runs out they leave without paying, and the day continues.
- **GD-003:** A customer pays the service price plus a tip of 0–3 coins (A-2), higher when their basket was finished quickly.

### 3.2 Machines and folding

- **GD-004:** A washer cycle takes 15 s and a dryer cycle 10 s (A-1); each machine holds one basket.
- **GD-005:** Folding a dried basket takes 5 s (A-1) at a folding table and is done by the player, not automatically.

### 3.3 Day and saving

- **GD-006:** New customers stop arriving 30 s (A-1) before closing, so the player can finish the baskets already in the shop.
- **GD-007:** Progress saves automatically at the end of each day to a single save slot.

### 3.4 Decoration

- **GD-008:** Each decor item placed in the shop adds 5 s of patience to every customer, up to a total of 20 s (A-3).

## 4. Economy & Progression

**Currencies:** coins.

| Currency | Source | Amount | Sink | Cost |
|---|---|---|---|---|
| coins | Basket service | 8 (A-2) | Second washer | 60 (A-2) |
| coins | Tip | 0–3 (A-2) | Second dryer | 60 (A-2) |
| coins | | | Decor items | 20–40 (A-2) |
| coins | | | Folding table upgrade | 120 (A-2) |

**Progression curve:** Reputation rises by one per customer served. Level 2 at 20 served and level 3 at 50 (A-4); the arrival interval drops from 20 s to 16 s to 12 s (A-4), and each level unlocks content (section 5).

**Capacity model:** throughput is the slowest machine's rate, and customers beyond that throughput in a day are lost (A-7).

**Upgrade pressure points:**
- At level 3 customers arrive every 12 s but one washer finishes a basket every 15 s, so a queue builds: the second washer relieves it.
- Patience runs short as the queue grows: decor buys back up to 20 s.

**Income levers:** serving faster (shorter waits raise tips, GD-003), adding machines (more baskets per day), decor (fewer customers lost), and the folding table+ (shorter folds).

### 4.1 Balancing check

- **Target pacing:** first upgrade affordable within the first day (4 min) (A-5); level 3 reached on day 5 (A-5).
- **Worked check, day 1:** about 10 arrivals in 210 s, about 9 served at an average of 9.5 coins (8 + 1.5 tip) ≈ 85 coins, above the 60-coin washer.
- **Worked check, levels:** about 9 served on days 1–2 and about 12 a day once arrivals speed up at level 2 gives 50 served during day 5.
- **Payoff, second washer:** at level 3 about 17 customers arrive in 210 s (210 / 12), but one washer finishes at most 14 baskets (210 / 15), so about 3 customers a day are lost (A-7). With a second washer the dryer becomes the slowest step at 21 baskets, so all 17 are served: marginal income 3 × 9.5 ≈ 28 coins a day, no running cost, and the 60 coins come back in about 2 days.
- **Payoff, decor:** each lost customer costs about 9.5 coins; a 20-coin plant pays back once it saves 2 customers, which the extra 5 s of patience does on a busy level-3 day.
- **Long-term sink:** all MVP upgrades are affordable by about day 6 (A-5), after which coins pile up; the second shop in Later is the intended sink (Q-2).
- **Simulation script:** inputs: arrival interval per level, cycle and fold times, patience, prices, costs, day length; outputs: coins per day, customers lost, idle time per machine, day on which each upgrade becomes affordable; question: "Does a player who buys the cheapest useful upgrade each day reach level 3 by day 5 without losing more than 2 customers a day (A-5)?"

## 5. Content & Data

### 5.1 Machines

| key | Name | Cost | Cycle | Unlock |
|---|---|---|---|---|
| washer_basic | Washer | 60 (A-2) | 15 s | start (one owned) |
| dryer_basic | Dryer | 60 (A-2) | 10 s | start (one owned) |
| fold_table_pro | Folding table+ | 120 (A-2) | fold 3 s (A-2) | level 2 |

### 5.2 Decor

| key | Name | Cost | Patience bonus | Unlock |
|---|---|---|---|---|
| plant_pot | Potted plant | 20 (A-2) | +5 s | start |
| radio | Radio | 40 (A-2) | +5 s | level 2 |

### 5.3 Customer types

| key | Name | Patience | Tip | Unlock |
|---|---|---|---|---|
| student | Student | 60 s | 0–2 (A-2) | start |
| office_worker | Office worker | 45 s (A-2) | 1–3 (A-2) | level 3 |

## 6. Scope

| MVP | Later |
|---|---|
| Customers, patience, and tips (GD-001–GD-003) | Staff who fold automatically, once players ask for less clicking |
| Washers, dryers, folding (GD-004, GD-005) | Special stains and delicate items, once the basic loop is proven |
| Days and autosave (GD-006, GD-007) | A second shop location, after the first one feels complete |
| Decoration with patience bonus (GD-008) | |

**Not planned:** online features, in-app purchases.

## 7. Art, Audio & Asset Sources

- **Visual style:** top-down 2D pixel art, 16×16 tiles (A-6), warm palette.
- **Audio:** soft lo-fi music; washer hum, door bell, coin chime.

| Asset need | Source | Licence | Notes |
|---|---|---|---|
| Tiles, furniture, characters | Kenney free asset packs | CC0 | No attribution required |
| UI icons | Kenney free asset packs | CC0 | |
| Sound effects | Freesound | Per file (CC0 or CC-BY 4.0) | Record each file's licence; credit CC-BY files |
| Music | To be made | Own | |

## 8. Technical Rules

- **Engine:** Godot 4.3 [user], GDScript.
- **Folder structure:** `scenes/` (display only), `logic/` (game rules), `data/` (content), `assets/` (art and audio).
- **Logic vs presentation:** rules from section 3 live in `logic/` as scripts that run without any scene, so they can be tested and simulated headless; scenes read their state and forward clicks.
- **Data:** the tables in section 5 live as JSON in `data/`, keyed by `key`; scripts hold no prices or timings.
- **Saves:** one JSON file in the user data folder, written at the end of each day (GD-007).

## 9. Milestones

| ID | Milestone | Playable result | Done when | Rules covered |
|---|---|---|---|---|
| M-1 | Core loop graybox | One washer, one dryer, folding, customers, one day | A full day can be played with placeholder shapes | GD-001–GD-006 |
| M-2 | Economy and upgrades | Coins, shop menu, levels | The simulation script's day-1 coins match the worked check within 10% (A-5) | GD-003, section 4 |
| M-3 | Decor and saving | Decor placement, autosave | Quitting after day 2 and restarting resumes on day 3 | GD-007, GD-008 |

## 10. Decisions, Assumptions & Open Questions

| ID | Type | Statement | Source |
|---|---|---|---|
| DEC-1 | Decision | Godot 4.3 on PC (Windows, macOS). | user, round 1 |
| DEC-2 | Decision | No fail state: lost customers only cost coins. | user, round 1 |
| A-1 | Assumption | Timings: day 4 min, arrival every 20 s, patience 60 s, wash 15 s, dry 10 s, fold 5 s, arrivals stop 30 s before close. | agent |
| A-2 | Assumption | Prices: service 8, tips 0–3 (student 0–2, office worker 1–3), machines 60, decor 20–40, folding table+ 120 with 3 s folds, office worker patience 45 s. | agent |
| A-3 | Assumption | Decor adds 5 s patience each, capped at 20 s. | agent |
| A-4 | Assumption | Levels at 20 and 50 served; arrival interval 20, 16, 12 s. | agent |
| A-5 | Assumption | Pacing: first upgrade on day 1, level 3 on day 5, all MVP upgrades by day 6, at most 2 lost customers per day, simulation within 10%. | agent |
| A-6 | Assumption | 16×16 pixel tiles. | agent |
| A-7 | Assumption | Capacity model: throughput is the slowest machine's rate; customers beyond it in a day are lost. | agent |

| ID | Question | Owner | Blocking? |
|---|---|---|---|
| Q-1 | Should the folding step stay manual after staff are added? | Dewi | No |
| Q-2 | Is a coin pile-up after day 6 acceptable for the MVP, or does it need a small repeatable sink? | Dewi | No |

## 11. Changelog

| Version | Date | Change |
|---|---|---|
| 0.1 | 2026-12-08 | Initial draft |
