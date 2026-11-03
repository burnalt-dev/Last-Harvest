#!/bin/bash
# Overlay playable tree from GitHub burnalt-dev/Last-Harvest.
# Wipe recovery ONLY. Headed feeds must not run this.
# Live tree present → skip (exit 0, not a crash). Force: LH_FORCE_GH=1
# Clone is time-boxed so the command cannot hang the turn.
set -euo pipefail
ROOT=/workspace
REPO=https://github.com/burnalt-dev/Last-Harvest.git
WORKDIR=${LH_WORKDIR:-/tmp/lh-head}
LIVE="$ROOT/src/game/LastHarvest.tsx"
FORCE="${LH_FORCE_GH:-${LH_FORCE:-}}"
CLONE_TIMEOUT="${LH_CLONE_TIMEOUT:-60}"

if [[ -s $LIVE && $FORCE != 1 ]]; then
  echo "skip: live tree present — not overlaying GitHub"
  echo "Headed feed uses hot/stamp. Wipe recovery only. Force: LH_FORCE_GH=1"
  exit 0
fi

export GIT_TERMINAL_PROMPT=0
export GIT_OPTIONAL_LOCKS=0

git_to() {
  timeout --signal=TERM --kill-after=5s "$CLONE_TIMEOUT" "$@"
}

clone_or_fetch() {
  if [[ -d $WORKDIR/.git ]]; then
    git -C "$WORKDIR" remote set-url origin "$REPO"
    git_to git -C "$WORKDIR" fetch --depth 1 origin main
    git -C "$WORKDIR" checkout --force FETCH_HEAD
    git -C "$WORKDIR" sparse-checkout set src public || true
  else
    rm -rf "$WORKDIR"
    git_to git clone --depth 1 --filter=blob:none --sparse "$REPO" "$WORKDIR"
    git -C "$WORKDIR" sparse-checkout set src public
  fi
  git -C "$WORKDIR" checkout HEAD -- PUBLIC.md .gitignore 2>/dev/null || true
}

clone_or_fetch
HEAD=$(git -C "$WORKDIR" rev-parse HEAD)
[[ -d $WORKDIR/src/game ]] || { echo "GitHub clone missing src/game" >&2; exit 1; }

mkdir -p "$ROOT/src/game" "$ROOT/public/game" "$ROOT/src/routes"
cp -a "$WORKDIR/src/game/." "$ROOT/src/game/"
if [[ -d $WORKDIR/public/game ]]; then
  mkdir -p "$ROOT/public/game"
  cp -a "$WORKDIR/public/game/." "$ROOT/public/game/"
fi
[[ -f $WORKDIR/src/routes/index.tsx ]] && cp -a "$WORKDIR/src/routes/index.tsx" "$ROOT/src/routes/index.tsx"
if [[ -f $WORKDIR/src/routes/\$.tsx ]]; then
  cp -a "$WORKDIR/src/routes/\$.tsx" "$ROOT/src/routes/\$.tsx"
fi
[[ -f $WORKDIR/src/router.tsx ]] && cp -a "$WORKDIR/src/router.tsx" "$ROOT/src/router.tsx"
[[ -f $WORKDIR/src/styles.css ]] && cp -a "$WORKDIR/src/styles.css" "$ROOT/src/styles.css"
[[ -f $WORKDIR/PUBLIC.md ]] && cp -a "$WORKDIR/PUBLIC.md" "$ROOT/PUBLIC.md"
[[ -f $WORKDIR/.gitignore ]] && cp -a "$WORKDIR/.gitignore" "$ROOT/.gitignore"

rm -rf "$ROOT/public/art" "$ROOT/public/lookdev" "$ROOT/public/game/enemies"
rm -f "$ROOT/public/game/companion/gasket.png"
rmdir "$ROOT/public/game/companion" 2>/dev/null || true

mkdir -p "$ROOT/.grok"
printf '{"repo":"burnalt-dev/Last-Harvest","sha":"%s","restoredAt":"%s"}\n' \
  "$HEAD" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" > "$ROOT/.grok/last-harvest-base.json"

echo "restored GitHub Last-Harvest $HEAD"
