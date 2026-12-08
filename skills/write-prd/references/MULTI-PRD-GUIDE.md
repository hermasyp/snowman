# Multi-PRD Guide

How to split one product into a set of linked documents, so each fact lives in exactly one place. Read it when a product spans several areas (design, assets, client, backend, admin), or when step 1 finds other documents in `docs/prd/` or `docs/gdd/`. A product small enough for one PRD stays one PRD.

## Two kinds of document

- The **GDD** (or any design document) answers *what the product is*: its vision, loop, rules, content, and scope. It is the source of truth for design. Its rules carry `GD-nnn` IDs.
- A **PRD** answers *how one area gets built*: stories, criteria, contracts, plan. A PRD cites the GDD rule it implements (`cafe-gdd#GD-004`) and never restates it. When a design rule changes, only the GDD changes.

## Recommended set

| File | Mode | Owns | Links |
|---|---|---|---|
| `docs/gdd/<slug>-gdd.md` | per `write-gdd` | Vision, pillars, core loop, design rules `GD-nnn`, content tables, MVP scope | none |
| `docs/prd/<slug>-master-prd.md` | Full | Product vision for delivery, overall scope and non-goals, roadmap of slices, cross-area decisions (`DEC-n`), shared Agent Boundaries | `source_docs: <slug>-gdd` |
| `docs/prd/<slug>-contracts-prd.md` | Lite | Shared contracts: data schemas, asset specifications, save format, API contracts | `parent: <slug>-master-prd`, `source_docs: <slug>-gdd` |
| `docs/prd/<slug>-<slice>-prd.md` | Micro or Lite | One client vertical slice | `parent: <slug>-master-prd`, `depends_on: <slug>-contracts-prd`, `source_docs: <slug>-gdd` |
| `docs/prd/<slug>-assets-<set>-prd.md` | Micro or Lite | One batch of assets: list, specs, sources, licences | `parent: <slug>-master-prd`, `depends_on: <slug>-contracts-prd` |
| `docs/prd/<slug>-backend-prd.md`, `docs/prd/<slug>-admin-prd.md` | Full or Lite | Server and admin panel, once needed | `parent: <slug>-master-prd`, `depends_on: <slug>-contracts-prd` |

Write them in this order: GDD, master PRD, contracts PRD, then slice and asset PRDs as each is about to be built. Backend and admin PRDs come last, and only when needed.

## What goes where

- **Master PRD.** Decisions every area must follow (engine, platform, save strategy, offline-first, art direction) are its `DEC-n` rows. Child PRDs cite them (`cafe-master-prd#DEC-3`) and add only their own. Its Implementation Plan is a roadmap: one phase per slice, each naming the child PRD that details it.
- **Contracts PRD.** The interfaces several areas share: entity and field tables (name, type, constraint) in 10.3, file and API contracts in 10.4, asset specifications (size, format, naming, pivot) as tables. This is the one PRD where field-level detail belongs; it is still written as tables, never code. Slice, asset, and backend PRDs cite these IDs instead of redefining a field.
- **Slice PRDs.** The client is split by **vertical slice**, never as one "client" PRD. Each slice is a playable or testable increment through every layer it touches (data, logic, scene, UI, test). For a management or simulation game the usual slices are: core loop, economy, decoration, save/load.
- **Enabler PRDs.** Assets, backend, and admin enable slices; they follow the contracts PRD and list which slices they unblock. Their stories have a product user as actor (the player, an admin), as everywhere else.

## Defer backend and admin

Start offline-first: game data lives in the repo as JSON files or engine resources, and saves stay on the device. Write a backend or admin PRD only when a concrete need appears, such as cloud save across devices, purchase validation, or live operations (events, prices changed without a release). Until then, the master PRD lists them as non-goals with the trigger that would bring them in.

## Choosing a mode

The mode rule in `SKILL.md` step 3 still decides; for a document set it usually lands like this:

| Document | Usual mode | Why |
|---|---|---|
| Master PRD | Full | A new product |
| Contracts PRD | Lite | New entities and interfaces, no auth or money by itself |
| Small slice (one screen, one rule change) | Micro | One story, nothing new |
| Larger slice | Lite | New entities or screens |
| Asset batch | Micro or Lite | By size |
| Backend, admin, anything with login, payments, or personal data | Full | Auth, money, or user data |

## Example map: a cafe management game

| Document | Type | Mode | Status | parent | depends_on |
|---|---|---|---|---|---|
| `cafe-gdd` | GDD | Lite | Approved | | |
| `cafe-master-prd` | PRD | Full | Approved | | |
| `cafe-contracts-prd` | PRD | Lite | Approved | `cafe-master-prd` | |
| `cafe-core-loop-prd` | PRD | Lite | Draft | `cafe-master-prd` | `cafe-contracts-prd` |
| `cafe-economy-prd` | PRD | Lite | Draft | `cafe-master-prd` | `cafe-contracts-prd`, `cafe-core-loop-prd` |
| `cafe-assets-counter-prd` | PRD | Micro | Draft | `cafe-master-prd` | `cafe-contracts-prd` |

Each PRD lists `cafe-gdd` in `source_docs`. A slice may depend on an earlier slice (economy needs the core loop's orders), but `depends_on` never forms a cycle.
