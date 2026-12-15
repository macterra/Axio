#!/usr/bin/env bash
# Run with Lean 4.37.0 and its standard library.
set -euo pipefail
cd -- "$(dirname -- "$0")"
out=$(mktemp -d)
trap 'rm -rf -- "$out"' EXIT
export LEAN_PATH="$out"
lean --version
for module in Sikora SikoraCounterexample SikoraInterval SikoraDecimal SikoraCF SikoraCompetition SikoraRecords; do
  lean -DwarningAsError=true -o "$out/$module.olean" "$module.lean"
done
