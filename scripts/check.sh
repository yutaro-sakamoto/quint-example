#!/usr/bin/env bash
# Typecheck, test, and simulate (checking the `inv` invariant) every spec in specs/.
set -euo pipefail
cd "$(dirname "$0")/.."

for f in specs/*.qnt; do
  echo "::group::$f"
  npx quint typecheck "$f"
  npx quint test "$f"
  npx quint run --invariant=inv --max-samples=1000 --max-steps=20 --verbosity=1 "$f"
  echo "::endgroup::"
done
