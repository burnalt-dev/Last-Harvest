# Rebuild / backups

Use when `src/game` is gone, preview is blank, or Ivan says `pass: restore`. Do **not** open this file on a headed game feed.

## Live tree

```
src/game/LastHarvest.tsx   screens
src/game/sim.ts            dungeon + combat
src/game/render.ts         iso draw
src/game/iso.ts            TW/TH, dirs
src/game/parts.ts          loadout, p000–p010
src/game/solace/           compose, registry, sockets
src/game/data.ts           biomes, derive stats
src/game/art.ts            /game/... preload
src/game/audio.ts
src/routes/index.tsx       mounts LastHarvest
src/routes/__root.tsx
src/router.tsx
src/styles.css             plates + iso-pad
startup.sh
public/game/tiles/forest.png          Veldt only (slice 1)
public/game/props/                    pr001–pr003, sh001
public/game/lookdev/                  Concepts roster (lazy)
public/game/parts/                    leftover B3 isolate if present
# NOT live (S63): public/art, root public/lookdev, public/game/enemies, companion/gasket.png
```

Do not recreate `vite.config.ts`. Keep PreviewHostBridge, grok PWA, no auth unless asked.

## Restore order

**Wipe** (missing `LastHarvest.tsx`):

1. If a **hot** file is empty/missing: copy from `/workspace/backups/last-harvest/hot/latest/` (map `game/` → `src/game/`, `parts/` → `public/game/parts/`).
2. If `/workspace/backups/last-harvest/` has a **full** snapshot newer than the wipe, copy it back (`src/game`, `public/game`, routes, CSS). Do **not** copy a stamped `startup.sh` over the live one.
3. Else restore from GitHub [`burnalt-dev/Last-Harvest`](https://github.com/burnalt-dev/Last-Harvest) (`src/game`, `public/game`). `npm run lh:restore-gh`.
4. Write `startup.sh`, `npm run dev` on `:8080`. `startup.sh` auto-clones GitHub if `LastHarvest.tsx` is missing.
5. When boot succeeds, full snapshot again. `npm run vault:hot` as well.

**Headed feed → never overlay GitHub.** GitHub is wipe-recovery, not boot. Live `LastHarvest.tsx` ⇒ `restore-github.sh` **skips (exit 0)** unless `LH_FORCE_GH=1`. Clone is time-boxed 60s.

## Hot vault (after editing a hot file)

`bash .grok/skills/last-harvest/scripts/hot-vault.sh`

See last-harvest SKILL. Do not skip because a boot stamp exists — boot stamps have been only `sim.ts`.

## Backup (after a successful boot)

Destination: `/workspace/backups/last-harvest/<UTC-stamp>/`

Copy: `src/game`, `public/game`, `src/routes`, `src/router.tsx`, `src/styles.css`, `startup.sh`.

Keep the last several stamps. Do not copy `node_modules`, `.grok`, or `/workspace/development`.

`startup.sh` should:

1. Stop stale `:8081`
2. Start `:8080` if needed
3. When curl to `:8080` succeeds, write the snapshot (even if the server was already up — once per stamp is enough; skip if a snapshot was written in the last few minutes)
