#!/usr/bin/env bash
# Verifies that every image/sound path referenced in the game source exists in the repo.
# The game loads assets by relative path at runtime, so a missing file only shows up
# as a blank sprite while playing. This catches it at build time instead.
set -euo pipefail

cd "$(dirname "$0")/.."

sources=(iMain.cpp StartPage.h MainGameStart.h Credits.h Help.h FireIcon.h waterIcon.h \
         windIcon.h FogAnimation.h Inventory.h instruction.h levelTwoTransition.h \
         level2.h level3.h charachterplot.h)

missing=0
count=0
while IFS= read -r ref; do
  path=$(printf '%s' "$ref" | sed -E 's#(//|\\\\)#/#g')
  count=$((count + 1))
  if [[ ! -f "$path" ]]; then
    echo "::error::Missing asset: $path"
    missing=$((missing + 1))
  fi
done < <(grep -ohE '"(Images|Level3|Animation|Music)(//|\\\\)[^"]+"' "${sources[@]}" | tr -d '"' | sort -u)

echo "Checked $count unique asset references, $missing missing."
[[ $missing -eq 0 ]]
