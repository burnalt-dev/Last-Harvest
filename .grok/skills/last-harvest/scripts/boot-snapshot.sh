#!/bin/bash
# Full boot stamp. Run when preview is actually up.
set -euo pipefail
ROOT=/workspace
DEST_ROOT=$ROOT/backups/last-harvest
# skip if a stamp was written in the last 3 minutes
if [[ -L $DEST_ROOT/latest ]]; then
  latest=$(readlink "$DEST_ROOT/latest")
  latest_path=$DEST_ROOT/$latest
  if [[ -d $latest_path ]]; then
    age=$(( $(date +%s) - $(stat -c %Y "$latest_path" 2>/dev/null || echo 0) ))
    if [[ $age -lt 180 ]]; then
      echo "boot-snapshot skip (latest ${age}s old)"
      exit 0
    fi
  fi
fi
stamp=$(date -u +%Y%m%dT%H%M%SZ)
DEST=$DEST_ROOT/$stamp
mkdir -p "$DEST/routes"
cp -a "$ROOT/src/game" "$DEST/game"
cp -a "$ROOT/src/routes/." "$DEST/routes/"
cp -a "$ROOT/src/router.tsx" "$DEST/router.tsx"
cp -a "$ROOT/src/styles.css" "$DEST/styles.css"
cp -a "$ROOT/startup.sh" "$DEST/startup.sh"
cp -a "$ROOT/public/game" "$DEST/public-game"
ln -sfn "$stamp" "$DEST_ROOT/latest"
echo "boot-snapshot $stamp"
