#!/usr/bin/env bash
# Run from any directory using the pinned Lean release and the tools in VERIFY.md.
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
cd "$root"
sha256sum --check --quiet SHA256SUMS
tmp=$(mktemp -d)
trap 'rm -r "$tmp"' EXIT
cp publication/Makefile publication/manuscript.tex publication/references.bib "$tmp/"
make -C "$tmp" -B > "$tmp/tex-build.log" || { cat "$tmp/tex-build.log"; exit 1; }
cmp publication/manuscript.pdf "$tmp/manuscript.pdf"
if grep -Eq '^!|^(LaTeX|Package [^ ]+) Warning:|Overfull' "$tmp/manuscript.log" ||
   grep -q 'Warning--' "$tmp/manuscript.blg"; then
    echo 'Unexpected diagnostics in the final manuscript build.' >&2
    exit 1
fi
echo 'Manuscript rebuilt byte for byte.'

cd formalization
lean --version
python3 ../scripts/fetch-pins.py
mapfile -t modules < <(awk '/^import Mathlib\./ {print $2}' \
    ../audit/phase-ii/lean/Audit.lean PhaseIII/*.lean \
    ../audit/phase-iii-independent/lean/*.lean | sort -u)
USE_FRO_CACHE="${USE_FRO_CACHE:-1}" lake exe cache get "${modules[@]}"
lake build
lake env lean Dependencies.lean > "$tmp/axioms.log"
diff -u dependencies.txt "$tmp/axioms.log"
grep -E "^'PackingPhaseIII\.(unrestricted_five_ninths|minimum_waste_lower_bound|half_integer_square_root)' depends" "$tmp/axioms.log"
audit=../audit/phase-iii-independent
lake env lean --run Recheck.lean > "$tmp/project-replay.log"
diff -u "$audit/logs/submitted-replay.log" "$tmp/project-replay.log"
for client in Cutoff Exterior Semantics; do
    lake env lean "$audit/lean/$client.lean" > "$tmp/$client.log"
    diff -u "$audit/logs/${client,,}.log" "$tmp/$client.log"
done
lake env lean --run "$audit/lean/Chain.lean" | tee "$tmp/chain.log"
diff -u "$audit/logs/empty-kernel.log" "$tmp/chain.log"
echo 'All three theorem targets, their reported axioms, and the independent clients passed.'
