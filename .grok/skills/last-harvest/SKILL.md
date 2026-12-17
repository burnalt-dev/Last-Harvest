---
name: last-harvest
description: >
  ALWAYS OPEN THIS FIRST for Last Harvest / Solace crate / this game. Canon,
  current game state, QA log, performance, rebuild, and the map of sister
  skills. Use on every gameplay, UI, dungeon, ship, hangar, stats, combat,
  biome, companion, audio, parts, animation, tiles, fog, radar, boot, or
  rebuild change. Triggers on Last Harvest, Solace, labor crate, hangar,
  drop, biome, mech test, Gasket, Capt Rend, Liaison Halle, iso dungeon,
  p000 parts, shiny spots, nanobot, charge, forest tiles, fog of war,
  idle anim, Veldt-9, Ossuary, Brine-Khar, radar scope, deck slate,
  3D bay, three.js, harvest scythe.
---

# Last Harvest — always first

**Notion Canon Hub is design truth** when `bible:` is a topic. [Hub](https://app.notion.com/p/3d2b6682d92e8101a021cb8c43aeae7d?pvs=204). `bible: no` = do **not** rewrite Hub this paste. Durable store = GitHub `burnalt-dev/Last-Harvest`. Live session = hot then stamp. GitHub overlay only on wipe. Chat is not a backup. This skill owns vault / QA / sister map / rebuild.

**PASS** only when the feed’s done-when is 100% met (live proof). Grok never stamps PASS. **GasketDev** writes feeds + stamps PASS. **Gasket** = in-game companion. Never mix them.

**No `LAST HARVEST — <TOPIC>` header → DO NOT CODE.** Ask: “feed or vault evidence?” Screenshot ≠ rebuild. If Ivan’s words would change this process → ASK and wait for a plain-word override.

**31A:** this `src/game` is slice 1. Patch in place. Do not wipe. Do not stub LastHarvest.

---

## Restore (wipe vs feed)

**Wipe** (missing `LastHarvest.tsx`): hot → full stamp → GitHub (`lh:restore-gh`).
**Headed feed → never overlay GitHub.** GitHub is recovery, not boot. Live tree ⇒ script **skips (exit 0)** unless `LH_FORCE_GH=1`.
See [references/rebuild.md](references/rebuild.md) only on wipe / `pass: restore`.

---

## Open this turn

1. **this file through Stop**
2. [`../last-harvest-makers/SKILL.md`](../last-harvest-makers/SKILL.md) — **Locks only** (not `bay-sit.md`)
3. **one** Owner sister + [references/state.md](references/state.md)

Do **not** open: [qa.md](references/qa.md), [sustain.md](references/sustain.md), [rebuild.md](references/rebuild.md), [3d.md](references/3d.md), [future.md](references/future.md), [skills.md](references/skills.md), [commands.md](references/commands.md), makers `bay-sit.md` unless the feed names them, it is paid-for / restore / harden, or Owner is `last-harvest-3d` / `solace-rig` / `solace-gold` / `solace-parts3d` / `solace-mech-anim` / companion mesh.

Hub → Locks only when `bible:` is a topic. Do not re-crawl Hub.

---

## Bookkeeping (`bible: no`)

Code + plates + **one line** in [references/state.md](references/state.md).
Do **not** rewrite sister SKILL / catalog / qa.md / sustain.md unless the feed names them or it is a paid-for bug (then the paid-for loop below).

---

## Stop.

Open makers Locks, then the Owner sister + `state.md`. Rest of this file is vault / ids / paid-for — open only when Owner is `last-harvest` or the feed is restore / harden / paid-for.

---

## Hot vault (every edit to these files)

These get **overwritten to empty** or lost on wipe. Stamp them **in the same turn you edit them**, not only after boot.

```
src/game/sim.ts
src/game/LastHarvest.tsx
src/game/play.ts
src/game/parts.ts
src/game/pilot.ts
src/game/save.ts
src/game/skillgrams.ts
src/game/items.ts
src/game/solace/compose.ts
src/game/solace3d/
public/game/parts/
```

`kit.ts` also stamps `solace-rig/assets/kit.ts.bak`. Under 200 lines = wipe; `vault:hot` restores the bak.

```bash
bash .grok/skills/last-harvest/scripts/hot-vault.sh
# or: npm run vault:hot
```

Writes `/workspace/backups/last-harvest/hot/<utc>/` and updates `hot/latest`.

**Must not:** `StrReplace` / write a hot file with an **empty** `old_string` (that truncates the file). Restore from `hot/latest` if a hot file is 0 bytes.

Full tree snapshot still happens after boot ([rebuild.md](references/rebuild.md)).

## After every boot

When preview is actually up, snapshot:

`/workspace/backups/last-harvest/<utc>/` ← `src/game`, `public/game`, `src/routes`, `src/router.tsx`, `src/styles.css`, `startup.sh`

If the tree was wiped, restore from the newest stamp, then this skill.

## Paid-for bugs (always)

When Ivan reports a bug — **especially one we already shipped** — do all of this in the **same turn**. Do not only patch `src/game`.

1. **this file** still first.
2. Add or tick a row in [references/qa.md](references/qa.md) (symptom → cause we hit → fix).
3. Add or tighten a rule in [references/sustain.md](references/sustain.md) (owner skill, must / must not, **test that fails** on regress).
4. Put the same must/must-not in the **owner sister skill**.
5. Extend `scripts/qa-slice1.mjs` or `scripts/qa-seat.py` if the bug can come back.
6. Patch the live tree (31A). Do not wipe.

New bugs become paid-for the moment we fix them. Next time, apply the rule; do not invent a third fix.

## Sister skills (owned jobs)

Full map: [references/skills.md](references/skills.md). Open that file only if the Owner header is missing. Owner: header names the sister.

Every sister skill must say: open `last-harvest` first (through Stop), then `last-harvest-makers` Locks.

## Stack (frozen)

TanStack Start + React 19 + Vite. Preview `:8080`. `startup.sh` required. No Unity. No Phaser.

Hybrid one-liner: 3D actors (Bay + Drop3D + Gasket + `buildFoe`) on **2D** occupancy diamonds. No mesh floor. Long form: makers [bay-sit.md](../last-harvest-makers/references/bay-sit.md).

`/workspace/development` is reference-only unless Ivan asks. Never live-link it as runtime.

## Screens

**Slice 1 (now):** `title` (pick kit) → Veldt-9 **one floor** → drop-bay (Rend). Unarmed cannot Board.

Everything else: [references/future.md](references/future.md). Do not stub it.

No character generator. Classless. One stat point per level.

## Loadout (frozen ids)

Do **not** renumber. Next free crate part is **p021**. Gasket cores `g###` (next **g001**). Items `i###`. Resources `r###`. Skillgrams `sg###` (player: Programs). Legendary UI color is **orange**.

| Id | Slot |
|----|------|
| p000 | body wanzer + resource pack (locked to body) |
| p001 | **whole head** |
| p002 | legs piston (1 tile) |
| p014 | crane arms L+R (grey) |
| p015 / p012 | head stock / variant (NS occupancy) |
| p016 / p011 | body stock / variant |
| p017 / p013 | piston / RJ (same occupancy family) |
| p018 | scythe two-hand. **One id occupies both hand slots.** Not two items |
| p019 | bulky arms, **45A same wrists as p014** |
| p007 / p008 | off slab+grip (shield) / main saw+grip |
| p009 | scythe two-hand (Attack 3-wide) |
| p010 | cannon **either hand** (Aim/Shoot). Both hands = **Lancers** (stamps `p020`) |
| p020 | cell pack (dual-cannon power bus). **Not a mesh.** Body slot data only. |

**Stances** (skillgrams): `sawboard` `sawlance` `twohand` `lancer` `lancers`. Lance + slab is still **Lancer**.

`p003` hover / `p004` reverse-joint: **ids reserved**, no mesh, no leap code.

Parts and companion cosmetics change **only in hangar**. Never on a planet.

## Draw

**3D Bay:** shells + scythe, yaw, FM 3/4 camera. Crude plates parent onto sockets (armor `none` = shell). Gasket is `gasket.ts`.

**Dungeon:** 3D actors (`Drop3D`) on **2D** iso textures mapped to occupancy diamonds. Drop **streams the live biome**. No 3D mesh floor.

## Done means

- Title pick kit → Board; unarmed cannot drop; Rend is **after** the run (drop-bay)
- Drop session does not fetch ruins/mines
- Crate seats; HUD is plate + pie + Gasket bar; d-pad works
- Stairs return home
- `state.md` matches reality
- No console errors on the path you touched
