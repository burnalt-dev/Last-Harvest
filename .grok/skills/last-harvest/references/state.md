# Current tree

**Makers lock (Ivan 2026-09-05):** `last-harvest-makers` — FOLLOW BEFORE ANY CHANGE. Stats stur/avo/Wits; Survival under Wits; ¼-grid shared stepper (skill live, runtime may still be parked); Bay = bare sockets; Gasket mute over ship VO; no expiration; no Perception label.

**Hybrid (Ivan 2026-09-05):** Solace = **3D** armature in Bay **and** drop (`Drop3D`). Terrain = **2D iso** textures on occupancy diamonds. Gasket = 3D mesh both places. Enemies = `buildFoe`. Dual renderer dated. Do not Imagine new crate dirs.

**Load (S61):** Title empty boot. Bay/ship = 3D parts only (no forest, no foes). Drop streams the live biome — Board does not wait 1.4s. Concepts lazy. No enemy PNGs.

**Trim (2026-09-07):** Dead `enemiesAct` (drop uses `tickKernel`) · dead `nestGasketAct` (Nest uses `nestRound`) · orphan 2D `MechParts.tsx`. Kept 2D `render.ts`/`solace/compose` (restore/hot vault, not future). Playable v0.0033 untouched.

**Story (2026-09-07):** Title `v0.0036`. Story = beefy Gasket + regen via frozen derive. Default numbers never read Story. Plate `difficulty-mode` = story|default. No Hard. Copy locked.

**Hound pounce (2026-09-07):** Title `v0.0037`. 1-turn pounce telegraph before latch. Plates `nest-hound-pounce` + `nest-hound-latch` `pounce=on|off`. Latch 1 max 2 unchanged.

**Wits chrome (2026-09-07):** Title `v0.0038`. Player-facing labels in `statLabels.ts` — Wits only, no Perception copy. Survival under Wits. Plate `wits-value`.

**Foe examine (2026-09-07):** Title `v0.0039`. Thin select card. Surv 0 = portrait+name/role+green bar. ≥2 HP · ≥4 dmg band · ≥6 def. Kills 3 skill / 8 lore. Nest plates stay above. `foe-examine`.

**Nest lineup (2026-09-07):** Title `v0.0041`. Forest boot + teach-order lineup. Combat off until toggle. Plates `nest-lineup` + `nest-roster`. Idle foe-examine on teach row.

**Nest gold (2026-09-07):** Title `v0.0049`. S66 in-place last* stamp (Bay hold). Dump/line read last after Reset. Plate `nest-keeper-gold`. Gold-reset button still catalogs.

**Rootwarden (2026-09-07):** Title `v0.0051`. Shell 5 Pin-eq (Charge 2 / Pin 1). Break → 1 daze + ≤2 punish → 1-turn leap → armor=on return. Meat ~6 chips of live HP. Plate `nest-warden-armor` armor/phase/shell|hp=before→after. Extract open. One boss mesh.

**Enemy armor (2026-09-07):** Title `v0.0052`. Shared pools in `enemies.ts`. Light 0. Barkback 8. Elite 12 (Pin-flat, not HP). 20% HP / 80% armor then Piercing. Pin/Scythe 20% tickle · Arc 30% · Charge 65% · Rootbreaker 80% · Beam 45% · Sonic 22%. Plate `nest-armor-hit`. Pierce tip is not Piercing.

**Armor + Warden CLOSE (2026-09-07):** Title `v0.0059`. Pack 2 of 2. Closes 0.0052 armor FAIL + Rootwarden PARTIAL. Plate `nest-armor-hit` piercing=% armor=b→a hp=b→a mode=. Plate `nest-warden-armor` armor=on|off phase=daze|punish|leap|return shell|hp=b→a. Break → 1 daze (skip same-tick) → ≤2 punish → 1 leap → return armor=on. Elite shell ~4–6 Pin-eq breaker (pool 30). Meat Nest 36 not one-shot. Extract stays. Requires 0.0058 Nest lab vis.

**Nest lab stats (2026-09-07):** Title `v0.0058`. Pack 1 of 2. Nest select always shows exact hp/armor/dmg. Plate `nest-foe-stats`. Drop foe-examine still Survival-gated. Armor math not this paste.

**Nest kit (2026-09-07):** Title `v0.0047`. Combat ON = equipped snapshot (shells+tools+Gasket). Combat OFF = grey Solace. Plate `nest-kit` equipped|grey. Bay warehouse stays Bay.

**Nest tips (2026-09-07):** Title `v0.0043`. Lineup boots Lancer. Pin/Arc/Pierce/Sonic one-click with Combat off. Tip ladder Arc 6 / Pierce 7 / Sonic 8. Shoot stays Pin.

**Nest lineup closer (2026-09-07):** Title `v0.0048`. Tight ring x=-2,0,2 / |y|=1 around Gasket. 1 empty between keepers. Not on 0,0. Plates `nest-lineup` / `nest-roster`.

**Hold profiles CLOSE (2026-09-07):** Title `v0.0057`. Per-weapon×hand hold_seat/pitch/roll/yaw. Apply tool → tool_seat identity → hold → global grip. Reset gold keeps profiles (LAS-6). Plate `hold-profile-line` selected= + five dumps. Gold sit is 3D Bay (`kit.ts`).

**Bay skeleton (2026-09-07):** Title `v0.0055`. Bones ON: brass elbow/wrist/knee/ankle ~2× spine. Leg sliders thigh/shin/stance in Copy sit. weapon none hides snath+grip. Armor none = shells not dressed Solace. Plate `bay-skeleton-polish`. Hold profiles unchanged this paste.

**Sapjaw look (2026-09-07):** Title `v0.0056`. Scrap wood+metal crossbow + quiver. Spit launcher retired. Bolt/resin VFX. Plate `nest-sapjaw-look` `crossbow=on spit=off`. Legacy `for_spitter` under the hood.

**Workflow (2026-09-06):** Headed feeds only. Screenshot ≠ rebuild. PATCH CARD after every feed (**C2:** named pack finishes → one combined fence for every Title in that pack; feed must say pack / 1 of N. **C3:** first line `Patch version 0.00xxx` live Title; one fenced box, card + notes combined; FEEDS: N + each TOPIC when rolled up. **C4:** Title sequence never skips; PARTIAL/parked still get a card that turn; do not rewind or reuse). `bible: no` = no Hub; code + plates + state.md one-liner. Durable store = GitHub `Last-Harvest`. **Headed feed never overlays GitHub** (live + hot win; `lh:restore-gh` skips exit 0 unless `LH_FORCE_GH=1`). Open: last-harvest through Stop → makers Locks → one sister. Bay sit parked (open only for Bay/kit/gasket mesh Owners). Short feed + `Files:`. GitHub write is its own feed. Grok never stamps PASS. **Version:** live Title +0.0001 on headed game paste; ignore version numbers printed in feeds. Ops/docs/workflow do not bump.

**Base (2026-09-06):** Live `src/game` + `public/game` overlaid from GitHub HEAD. Pin `.grok/last-harvest-base.json`. Programs: `sg001` Nanobot (any) · `sg002` Charge (melee `twohand`/`sawboard`) · `sg014` Sonic Shot (tile, ranged `lancer`/`lancers`/`sawlance`, energy 8, CD 5). Lancer Shoot stays Pin. GasketDev stamps PASS on plate.

**Bay parts (crude):** armor default `none`. Weapon default **scythe** — one `p018` on **both** hand slots (UI + engine). Cycle onto `bucket` / `can`/`cell` / `piston` / `crane` / `saw`/`cannon`/`shield`. Dual cannons need body `cell` (`p020`). Plates parent to sockets, armature stays. Empty hands do not ship.

**Stances (skillgrams):** Sawboard (`p008`+`p007`, bump) · Sawlance (`p008`+`p010`, bump + Aim) · Two-handed (`p018`, Attack 3-wide) · Lancer (one `p010`; slab does not change it) · Lancers (both `p010`; play stamps invisible `p020`). Two lances without the pack are not a play loadout. Bay may show Lancers with no cell mesh. Title plates use those names. `stanceOf` / `kitOf`. Drop plants that loadout (no `kit.ts` import on title — S21).

**Dual volley:** 4 half-power pellets, per-pellet acc, `max(0, round(raw-def))` no 10% floor. Cyan lasers stagger L/R. Two cannons without the cell pack fire one bus.

**Mains:** Stur / Avo / **Wits** (`wits`). Wits sub: acc, radar, recovery, **Survival** (`survival + survivalBonus`). Not a fourth primary.

| Pick | Lock |
|------|------|
| 31A | **this tree is slice 1** |
| 32 | Gasket **one core** (`g###`): look+class+skills+behavior. Not modular |
| S21 | Title does not static-import dungeon. BOOT empty (no gasket.png) |

Live 3D perch is **`gasket_mount`**. PNG leftover `companion_mount` is on `sockets.json` only. Affixes/paint catalogs exist; no `+` in slice 1.

Boot: `import("./play")` after Board. `qa-slice1` asserts no sim/play/forest/p00 on title.

Grey hull **look** is Ivan’s 4-dir wanzer (`solace-mech-look`). Tool-chest **scrapped**. Live B1 is still the old drawers until a hull rebuild is asked. Backpack-on-body; back slot = skillgrams/stats only.

Grey arms locked to **crane**. Title Concepts = current pass only; ABC lineup archived.

**Gasket mesh:** charcoal pocket-industrial (concept `gasket-concept.png`). Peg-rollers, one cyan optic. No walking legs, no cream toy.

**Idle holds (Ivan 2026-09-05):** farmer-cut scythe (two fists on the snath, pole across the hips) · hanging saw + door slab · forearm lance presented. Sheets in `solace-parts3d/assets/stances/` (saw/lance). Scythe gold overrides the staff-carry sheet.
