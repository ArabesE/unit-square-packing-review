# Reproduce the paper and proof

The release includes the complete local Lean source, the published Hexagon LaTeX, the bibliography, and the historical verification outputs used for comparison. Only public upstream downloads are required. The Linux procedure below uses an empty checkout. The historical review ZIP includes the instructions and manifest for that edition.

## Tools

Use Git, Bash 4 or later, Python 3, GNU Make and coreutils, curl, tar with zstd support, a C toolchain, Poppler (pdftotext), and TeX Live with pdfLaTeX, AMS classes, Latin Modern, microtype, mathtools, booktabs and hyperref. Allow several gigabytes for Lean and the compiled public libraries. The manifest records the checksum of the stored Hexagon PDF, and the rebuild checks its extracted text after removing the publisher’s identifier.

```sh
git clone --branch main --single-branch https://github.com/ArabesE/unit-square-packing-review.git
cd unit-square-packing-review
sha256sum --check --quiet SHA256SUMS
```

Install Lean 4.24.0 with elan (`elan toolchain install leanprover/lean4:v4.24.0`), or use the official Linux x86-64 archive directly. For example, run the following in the same Bash session as the verification command. [Lean 4.24.0 release](https://github.com/leanprover/lean4/releases/tag/v4.24.0)

```sh
toolchain_dir=$(mktemp -d)
curl -fL --retry 3 https://github.com/leanprover/lean4/releases/download/v4.24.0/lean-4.24.0-linux.tar.zst -o "$toolchain_dir/lean.tar.zst"
echo "b14f5e5159219dd1a1956c3b806813319f5e94ccd5bdfd56f54520609a5bb5ec  $toolchain_dir/lean.tar.zst" | sha256sum --check
tar --zstd -xf "$toolchain_dir/lean.tar.zst" -C "$toolchain_dir"
export PATH="$toolchain_dir/lean-4.24.0-linux/bin:$PATH"
```

## Full verification

```sh
bash scripts/verify.sh
```

The script verifies the SHA-256 manifest, typesets the paper in a temporary directory, compares its text with the official PDF, fetches nine dependency revisions from the locked public Git URLs, and retrieves the external Mathlib cache. It builds the local project and compares the axiom output, the submitted replay, three independent Lean clients and the independent empty-kernel replay with the recorded results. The cache contains external library artifacts. The local proof and clients compile from the included source. Mathlib is pinned at `f897ebcf72cd16f89ab4577d0c826cd14afaafc7`. [Script](scripts/verify.sh) · [Lake manifest](formalization/lake-manifest.json) · [Public pins](audit/phase-iii-independent/logs/pinned.log)

The expected final output includes `base module count: 0` and `Passed` for each of the following targets.

| Target in `PackingPhaseIII` | Reachable declarations | Meaning |
| --- | ---: | --- |
| `unrestricted_five_ninths` | 45,427 | Uniform inequality for every admissible geometric packing |
| `minimum_waste_lower_bound` | 45,439 | Inequality for the extremal waste |
| `half_integer_square_root` | 45,452 | Eventual violation of every fixed square-root constant on half-integers |

The union contains 45,452 declarations. The independent driver rechecks their proof bodies and verifies the recovered target types. It admits only `propext`, `Classical.choice` and `Quot.sound` as named axioms. The semantics client checks arbitrary indexing types, topological interiors and actual uncovered Lebesgue area. [Reference replay](audit/phase-iii-independent/logs/empty-kernel.log) · [Semantics output](audit/phase-iii-independent/logs/semantics.log)

## Inspect or run a single check

From the repository root, these are the Lean steps alone. The first cache command uses Bash and the pinned libraries. The submitted axiom commands include `#print axioms` for all three targets. Build messages can include existing linter warnings.

```sh
cd formalization
python3 ../scripts/fetch-pins.py
mapfile -t modules < <(awk '/^import Mathlib\./ {print $2}' ../audit/phase-ii/lean/Audit.lean PhaseIII/*.lean ../audit/phase-iii-independent/lean/*.lean | sort -u)
USE_FRO_CACHE=1 lake exe cache get "${modules[@]}"
lake build
lake env lean Dependencies.lean
lake env lean ../audit/phase-iii-independent/lean/Semantics.lean
lake env lean --run ../audit/phase-iii-independent/lean/Chain.lean
```

For the paper alone, run `make -B -C publication`. The local output is `publication/manuscript-local.pdf`; the publisher’s copy is `publication/manuscript.pdf` (SHA-256 `bf26e86fdcde2fe7eaece125d2767ecc442553e9aa571f623cabc340d27aac20`). The source includes the typeset bibliography. [Official PDF](https://hexagonmath.org/pdf/2611.01326v1) · [Makefile](publication/Makefile) · [LaTeX](publication/manuscript.tex) · [Bibliography](publication/references.bib)

[Manuscript-to-Lean index](publication/PROOF-MAP.md) · [Recorded Lean build](audit/phase-iii-independent/logs/build.log) · [Transitive axiom record](audit/phase-iii-independent/logs/axioms.log) · [Editorial PDF check](audit/publication/logs/final-editorial.log)
