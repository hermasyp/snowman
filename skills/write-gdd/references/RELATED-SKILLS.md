# Related Skills

Skills from another collection that help when a GDD section moves into implementation. They are optional: `write-gdd` works without them, and this file holds only their names and links, no text from them.

**Source:** [gamedev-skills/awesome-gamedev-agent-skills](https://github.com/gamedev-skills/awesome-gamedev-agent-skills), licensed under Apache-2.0 (see its `LICENSE` and `NOTICE`). Inventory taken from commit `38c4a02`: 79 skills (50 engine, 15 discipline, 9 genre, 5 workflow). Anyone who adapts text from that repository into this one keeps its attribution and ships its `NOTICE` with the adapted file.

**Install (optional):**

```bash
npx skills add gamedev-skills/awesome-gamedev-agent-skills
```

Their Godot skills target Godot 4.7; check that against the version in the GDD's Engine field.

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
| 5 Content & Data | [godot-resources](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-resources) | Turning content tables into custom Resources and `.tres` files |
| 7 Art | [create-game-assets](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/disciplines/create-game-assets) | Sourcing or making consistent sprites, tilesets, and icons, with licence checks |
| 7 Audio | [audio-design](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/disciplines/audio-design) | Planning buses, volume, music, and sound variation |
| 7 Audio | [godot-audio](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-audio) | Wiring that plan into Godot |
| 8 Technical Rules (Godot) | [godot-gdscript](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-gdscript) | Writing typed GDScript |
| 8 Technical Rules (Godot) | [godot-nodes-scenes](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-nodes-scenes) | Structuring scenes and autoloads |
| 8 Technical Rules (Godot) | [godot-signals-groups](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-signals-groups) | Letting logic and scenes talk through signals |
| 8 Technical Rules (Godot) | [godot-gdscript-headless-testing](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-gdscript-headless-testing) | Testing game logic without scenes, and running the balancing simulation headless |
| 8 Technical Rules (Godot) | [godot-2d-movement](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-2d-movement) | Moving characters top-down or side-on |
| HUD and menus (sections 2, 3) | [game-ui-ux](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/disciplines/game-ui-ux) | Designing the HUD, shop menus, and scaling |
| HUD and menus (sections 2, 3) | [godot-ui-control](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-ui-control) | Building them with Godot Control nodes |
| 9 Milestones: release | [godot-export](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot/godot-export) | Exporting desktop, web, or Android builds |
| 9 Milestones: release | [itch-publish](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/workflows/itch-publish) | Publishing a build on itch.io |
| 9 Milestones: release | [steam-publish](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/workflows/steam-publish) | Publishing on Steam |
| After code exists | [game-docs](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/workflows/game-docs) | Keeping a short design index in sync with the code; `write-gdd` stays the design that PRDs cite |

## Gaps

What that collection does not cover, so `write-gdd` covers it itself:

- **Simulation, tycoon, and management genre.** Its nine genre skills are card game, FPS, platformer, puzzle, roguelike, RPG, survival-crafting, tower defense, and visual novel. `write-gdd` therefore keeps its own economy group in `QUALITY-CHECKLIST.md` and the balancing check in the template's section 4.1. For economy ideas only, three skills touch the topic: [roblox-simulator-economy](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/other-engines/roblox-simulator-economy) (cost curves and income per second, written for Roblox and Luau), [rpg](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/genres/rpg) (progression curves), and [tower-defense](https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/genres/tower-defense) (a gold economy).
- **Monetization.** No skill covers in-app purchases, ads, or store economies.
- **Flutter and Flame.** No skill covers them; the engines covered are Godot, Unity, Unreal, Bevy, Defold, LÖVE, pygame, Roblox, Ebitengine, Phaser, PixiJS, and three.js.
