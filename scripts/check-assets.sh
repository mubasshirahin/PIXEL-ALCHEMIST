#!/usr/bin/env bash
# Verifies that every image/sound path referenced in the game source exists in the repo.
# The game loads assets by relative path at runtime, so a missing file only shows up
# as a blank sprite while playing. This catches it at build time instead.
#
# Windows file lookups are case-insensitive, so a reference that only differs in case
# (for example Images//right1.bmp vs Images/Right1.bmp) still works in the game. Those
# are reported as warnings; truly missing files fail the job.
set -euo pipefail

cd "$(dirname "$0")/.."

sources=(iMain.cpp StartPage.h MainGameStart.h Credits.h Help.h FireIcon.h waterIcon.h \
         windIcon.h FogAnimation.h Inventory.h instruction.h levelTwoTransition.h \
         level2.h level3.h charachterplot.h)

all_files=$(git ls-files 2>/dev/null || find . -type f | sed 's#^\./##')

missing=0
case_only=0
count=0
while IFS= read -r ref; do
  path=$(printf '%s' "$ref" | sed -E 's#[\/]+#/#g')
  count=$((count + 1))
  if [[ -f "$path" ]] && grep -qxF -- "$path" <<<"$all_files"; then
    continue
  elif actual=$(awk -v p="$path" 'tolower($0) == tolower(p) { print; exit }' <<<"$all_files") && [[ -n "$actual" ]]; then
    echo "::warning::Case mismatch (works on Windows only): $path -> $actual"
    case_only=$((case_only + 1))
  else
    echo "::error::Missing asset: $path"
    missing=$((missing + 1))
  fi
done < <(grep -ohE '"(Images|Level3|Animation|Music)(//|\\)[^"]+"' "${sources[@]}" | tr -d '"' | sort -u)

echo "Checked $count unique asset references: $missing missing, $case_only case-only mismatches."
[[ $missing -eq 0 ]]
