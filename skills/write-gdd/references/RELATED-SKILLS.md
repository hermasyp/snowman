# Related Skills

Skills from another collection that help when a GDD section moves into implementation. They are optional: `write-gdd` works without them, and this file holds only their names and links, no text from them.

**Source:** [gamedev-skills/awesome-gamedev-agent-skills](https://github.com/gamedev-skills/awesome-gamedev-agent-skills), licensed under Apache-2.0 (see its `LICENSE` and `NOTICE`). Inventory taken from commit `38c4a02`: 79 skills (50 engine, 15 discipline, 9 genre, 5 workflow). Anyone who adapts text from that repository into this one keeps its attribution and ships its `NOTICE` with the adapted file.

**Install (optional):**

```bash
npx skills add gamedev-skills/awesome-gamedev-agent-skills
```

Their Godot skills target Godot 4.7. When the GDD's engine version differs, 8.1 says so in one line, because their API notes may not match an older version.

## By GDD section

Links point to `skills/<category>/<name>` in that repository. Base URL: `https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/`.

| GDD section | Skill | Use it when |
|---|---|---|
| 1 Vision, 9 Milestones (Micro) | [prototype-fast](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/workflows/prototype-fast) | Building a throwaway prototype to test whether the core mechanic is fun |
| 1 Vision, 9 Milestones | [game-jam](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/workflows/game-jam) | Scoping a build to a fixed deadline with a cut list |
| 2 Core Loop | [game-feel](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/disciplines/game-feel) | The loop works but feels flat: feedback, tweens, juice |
| 3 Core Systems: customers, staff, NPCs | [game-ai](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/disciplines/game-ai) | Choosing how agents decide and move (state machines, pathfinding) |
| 3 Core Systems: customers, staff, NPCs | [ai-behavior-trees-utility-ai](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/disciplines/ai-behavior-trees-utility-ai) | Agents choose between several needs (order, wait, leave, sit) |
| 3 Core Systems: layout and rooms | [level-design](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/disciplines/level-design) | Planning the floor plan, paths, and pacing of a space |
| 3 Core Systems: layout and rooms | [godot-tilemap](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-tilemap) | Building the floor plan on tiles in Godot |
| 3 Core Systems: saving | [save-systems](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/disciplines/save-systems) | Implementing autosave, slots, and save-format migration |
| 4 Economy & Progression | see **Gaps** below | |
| 3, 4 Systems and economy: card games, deckbuilders | [card-game](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/genres/card-game) | Cards as data, deck zones, effect resolution |
| 3, 4 Systems and economy: roguelikes and roguelites | [roguelike](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/genres/roguelike) | Run structure, meta-progression, seeded runs |
| 3, 4 Systems and economy: RPG progression | [rpg](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/genres/rpg) | Stats, XP curves, damage formulas, items |
| 3, 4 Systems and economy: tower defense | [tower-defense](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/genres/tower-defense) | Waves, targeting, the gold economy |
| 3 Core Systems: survival and crafting | [survival-crafting](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/genres/survival-crafting) | Gathering, recipes, needs, base building |
| 3 Core Systems: puzzles | [puzzle](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/genres/puzzle) | Grid logic, undo, solvability |
| 3 Core Systems: platformers | [platformer](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/genres/platformer) | Jump feel, hazards, level flow |
| 3 Core Systems: visual novels | [visual-novel](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/genres/visual-novel) | Routes, choices, save-anywhere |
| 3 Core Systems: shooters | [fps-shooter](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/genres/fps-shooter) | Weapons, time-to-kill, recoil |
| 5 Content & Data | [godot-resources](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-resources) | Turning content tables into custom Resources and `.tres` files |
| 7 Art | [create-game-assets](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/disciplines/create-game-assets) | Sourcing or making consistent sprites, tilesets, and icons, with licence checks |
| 7 Audio | [audio-design](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/disciplines/audio-design) | Planning buses, volume, music, and sound variation |
| 7 Audio | [godot-audio](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-audio) | Wiring that plan into Godot |
| 8 Technical Rules (Godot) | [godot-gdscript](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-gdscript) | Writing typed GDScript |
| 8 Technical Rules (Godot) | [godot-nodes-scenes](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-nodes-scenes) | Structuring scenes and autoloads |
| 8 Technical Rules (Godot) | [godot-signals-groups](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-signals-groups) | Letting logic and scenes talk through signals |
| 8 Technical Rules (Godot) | [godot-gdscript-headless-testing](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-gdscript-headless-testing) | Testing game logic without scenes, and running the balancing simulation headless |
| 8 Technical Rules (Godot) | [godot-2d-movement](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-2d-movement) | Moving characters top-down or side-on |
| 8 Technical Rules (Unity) | [unity-csharp-scripting](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/unity/unity-csharp-scripting), [unity-scriptableobjects](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/unity/unity-scriptableobjects), [unity-build-pipeline](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/unity/unity-build-pipeline) | Writing gameplay code, data assets, and builds in Unity |
| 8 Technical Rules (Unreal) | [unreal-cpp-gameplay](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/unreal/unreal-cpp-gameplay), [unreal-blueprints](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/unreal/unreal-blueprints), [unreal-packaging](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/unreal/unreal-packaging) | Gameplay code, Blueprints, and packaging in Unreal |
| 8 Technical Rules (web) | [phaser-core](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/web-engines/phaser-core), [pixijs-rendering](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/web-engines/pixijs-rendering) | Browser games with Phaser or PixiJS |
| 8 Technical Rules (other engines) | [love2d-core](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/other-engines/love2d-core), [pygame-core](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/other-engines/pygame-core), [defold-core](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/other-engines/defold-core), [bevy-ecs](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/other-engines/bevy-ecs) | LÖVE, pygame, Defold, or Bevy projects |
| HUD and menus (sections 2, 3) | [game-ui-ux](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/disciplines/game-ui-ux) | Designing the HUD, shop menus, and scaling |
| HUD and menus (sections 2, 3) | [godot-ui-control](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-ui-control) | Building them with Godot Control nodes |
| 9 Milestones: release | [godot-export](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-export) | Exporting desktop, web, or Android builds |
| 9 Milestones: release | [itch-publish](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/workflows/itch-publish) | Publishing a build on itch.io |
| 9 Milestones: release | [steam-publish](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/workflows/steam-publish) | Publishing on Steam |
| After code exists | [game-docs](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/workflows/game-docs) | Keeping a short design index in sync with the code; `write-gdd` stays the design that PRDs cite |

## Gaps

What that collection does not cover, so `write-gdd` covers it itself:

- **Simulation, tycoon, and management genre.** Its nine genre skills (linked above) are card game, FPS, platformer, puzzle, roguelike, RPG, survival-crafting, tower defense, and visual novel. `write-gdd` therefore keeps its own economy group in `QUALITY-CHECKLIST.md` and the balancing check in the template's section 4.1. For economy ideas only, three skills touch the topic: [roblox-simulator-economy](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/other-engines/roblox-simulator-economy) (cost curves and income per second, written for Roblox and Luau), [rpg](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/genres/rpg) (progression curves), and [tower-defense](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/genres/tower-defense) (a gold economy).
- **Monetization.** No skill covers in-app purchases, ads, or store economies.
- **Flutter and Flame.** No skill covers them; the engines covered are Godot, Unity, Unreal, Bevy, Defold, LÖVE, pygame, Roblox, Ebitengine, Phaser, PixiJS, and three.js.
