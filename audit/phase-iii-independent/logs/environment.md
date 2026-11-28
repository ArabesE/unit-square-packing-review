# Execution record

The audited archive was obtained from the private GitHub repository by its full commit SHA. Its Git tree was independently retrieved and the canonical Git blob digest of every tracked file was recomputed. The compared tree was complete. The prior research checksum manifest also passed. The build ran on Linux x86-64 in a fresh source and toolchain directory on the audit host. Earlier Phase II project builds were outside its Lean and Lake paths.

| Input or check | Observed result |
|---|---|
| Research commit | 63d96d7ece0390ef5e80917611ff2e12a8e5c0d6 |
| Research tree | dd3a1f47c731416742bd5540418b84e996a5b7d7 |
| Research blob comparison | 128 of 128 matched |
| Lean release | 4.24.0, compiler commit 797c613eb9b6d4ec95db23e3e00af9ac6657f24b |
| Official Linux archive SHA-256 | b14f5e5159219dd1a1956c3b806813319f5e94ccd5bdfd56f54520609a5bb5ec |
| Mathlib | f897ebcf72cd16f89ab4577d0c826cd14afaafc7 |
| Public dependencies | All nine fetched at pinned revisions, listed in pinned.log |
| Library cache | 2,552 external artifacts downloaded. The first widget lookup in the shallow clone lacked its release tag. Fetching the pinned v0.0.74 tag fixed it. |
| Clean project build | Completed successfully, ending at Lake job 2,636. The build log contains linter warnings. |
| Axiom comparison | Generated Dependencies.lean output equals submitted dependencies.txt byte for byte |
| Submitted replay | Both target theorem types recovered in an environment initially containing the external libraries |
| Independent replay | All three targets recovered from an empty kernel. Exactly three named axioms were allowed. |
| Independent clients | Cutoff, Exterior and Semantics compiled, with all reported axiom lists limited to the same three |
| Submitted manuscript | Regenerated with the documented Pandoc/pdflatex invocation. The seven-page PDFs have identical output from pdftotext -layout. |
| SHA-256 of layout text | 5dee83bd10ef9c0e3c46e8f52d7bd45a50fe8d88620ae367f1d6e6e780817a0b |

The standard imported-environment replay API maintains a normalized private-name index. An exploratory attempt to use that wrapper for all of Mathlib encountered collisions between distinct, fully qualified private library declarations. The independent driver uses the underlying checking kernel API directly, preserves the full names and checks the declaration bodies. Its empty-base check, axiom allowlist and successful log are included. The longer replay neither preloads Mathlib nor trusts project tactic output.

The source blob manifest, reproduce script, build, axiom and replay logs accompany this record. The release and lockfile identify the external inputs. [Lean release](https://github.com/leanprover/lean4/releases/tag/v4.24.0) · [locked dependencies](../../../formalization/lake-manifest.json)

The packaged reproduction workflow also completed using the clean project build, including a further successful empty-kernel replay. The additional alternating-angle geometry test ran independently with Python standard-library rational arithmetic.
