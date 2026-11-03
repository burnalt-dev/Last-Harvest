#!/bin/bash
# Restore src/game + public/game from the newest local stamp, then hot files.
# If local stamps are gone AND the live tree is missing, overlay GitHub.
# Does not touch platform chrome (vite, server, public/__grok).
set -euo pipefail
ROOT=/workspace
BASE=$ROOT/backups/last-harvest
HOT=$BASE/hot/latest
FULL=$BASE/latest
GH=$ROOT/.grok/skills/last-harvest/scripts/restore-github.sh

if [[ ! -d $FULL ]]; then
  FORCE="${LH_FORCE_GH:-${LH_FORCE:-}}"
  if [[ -s $ROOT/src/game/LastHarvest.tsx && "$FORCE" != "1" ]]; then
    echo "skip: no full stamp, live tree present — not overlaying GitHub"
    exit 0
  fi
  echo "no full stamp at $FULL — falling back to GitHub" >&2
  exec bash "$GH"
fi

cp -a "$FULL/game/." "$ROOT/src/game/"
if [[ -d $FULL/public-game ]]; then
  mkdir -p "$ROOT/public/game"
  cp -a "$FULL/public-game/." "$ROOT/public/game/"
fi
[[ -f $FULL/router.tsx ]] && cp -a "$FULL/router.tsx" "$ROOT/src/router.tsx"
[[ -f $FULL/styles.css ]] && cp -a "$FULL/styles.css" "$ROOT/src/styles.css"
[[ -d $FULL/routes ]] && cp -a "$FULL/routes/." "$ROOT/src/routes/"
# never clobber a good startup.sh with a stale stamp that pkill's vite
# [[ -f $FULL/startup.sh ]] && cp -a "$FULL/startup.sh" "$ROOT/startup.sh"

if [[ -d $HOT ]]; then
  [[ -f $HOT/game/sim.ts ]] && cp -a "$HOT/game/sim.ts" "$ROOT/src/game/sim.ts"
  [[ -f $HOT/game/LastHarvest.tsx ]] && cp -a "$HOT/game/LastHarvest.tsx" "$ROOT/src/game/LastHarvest.tsx"
  [[ -d $HOT/game/solace3d ]] && cp -a "$HOT/game/solace3d/." "$ROOT/src/game/solace3d/"
  echo "hot overlay $(readlink "$BASE/hot/latest")"
fi

echo "restored from $(readlink "$FULL")"
