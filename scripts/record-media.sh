#!/usr/bin/env bash
# Record the homepage media with a released jk, in throwaway repositories.
#
# usage: JK_BIN=/path/to/jk JK_SOURCE_REPO=/path/to/jk-checkout scripts/record-media.sh [TAPE...]
#
# The source checkout supplies the demo repository (scripts/try-repo.sh). Everything lands in
# target/media/. Look at each image before copying the ones the site uses to public/assets/.
# Betamax must be 0.6.1 or newer: older versions can't record without a margin and padding, and
# versions before 0.6 also hide the terminal's colors, so jk draws its plain fallback.
set -euo pipefail
cd "$(dirname "$0")/.."
export JK_BIN=${JK_BIN:-$(command -v jk)}
export JK_SOURCE_REPO=${JK_SOURCE_REPO:?set it to a jk checkout}
mkdir -p target/media
"$JK_BIN" --version

tapes=("$@")
(($#)) || tapes=(tapes/*.tape)
pids=()
for tape in "${tapes[@]}"; do
  "${BETAMAX:-betamax}" run --quiet "$tape" &
  pids+=("$!")
done
status=0
for index in "${!pids[@]}"; do
  wait "${pids[$index]}" || { echo "failed: ${tapes[$index]}" >&2; status=1; }
done
exit "$status"
