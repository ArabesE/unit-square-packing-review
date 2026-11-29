# Review release contents and source identity

Version `v1.0-review` is a standalone expert-review edition with a fresh Git history. The tag and GitHub Release identify the release commit. The release record attached alongside the PDF and ZIP gives its full SHA and the asset digests. The historical revisions below identify the source artifacts and are not needed to build the release.

| Historical object | Original Git revision |
| --- | --- |
| Phase I–II research archive | `0ef39a455c6d92e7e30973b43c51ff10cf826b72` |
| Independent mathematical audit | `92c92106c287e19cb722707b3b9217321ab11b65` |
| Verified mathematical source | `63d96d7ece0390ef5e80917611ff2e12a8e5c0d6` |
| Independent formal audit | `6ca614069c9fab8ca8af3e5db9b3d11b9178736c` |
| Earlier publication candidate | `046ad4a85ecf6bdb35f83d7afdbf02e3f20dc878` |
| Publication audit identifying the two editorial issues | `89a2b6f68b5a01312e846e4cddb30f29a73121e7` |
| Final corrected manuscript and disclosure | `0f10ab0555230e3ef80d3606e46d9510640a5712` |
| Final editorial verification | `55002c84531e1cba082b9f46895e535e01a35f9e` |

## Published manuscript on the default branch

The current PDF, TeX and bibliography are byte copies of the Hexagon v1 PDF and the two typesetting inputs in its source ZIP. Comparison with the review tag found identical TeX from the opening mathematical section through the formal-verification discussion, including every theorem and proof. The published source adds first-page verification links, expands the contributor disclosure and embeds the bibliography with revised link targets. Hexagon stamps its identifier on the distributed PDF. The preprint carries CC BY 4.0. Existing source-code licenses and notices retain their original scope. [Paper](https://hexagonmath.org/2611.01326v1) · [Official source ZIP](https://hexagonmath.org/src/2611.01326v1) · [Review tag](https://github.com/ArabesE/unit-square-packing-review/tree/v1.0-review)

## Preserved inputs in the review tag

- The complete [formalization tree](formalization) matches Git tree `9cfdc7fbe04e2bee02c5f6584953eccf6cf8db32` at the verified revision, including file modes, source, toolchain and dependency pins. Lake also imports the local library [Audit.lean](audit/phase-ii/lean/Audit.lean) via the original relative directory. This file matches the verified Git blob `f7e6b96ca3311bc02a25693ab7dac40e12b69bd0`.
- The [four independent Lean programs and Lean license notice](audit/phase-iii-independent/lean) match their formal-audit Git tree `07965f95da53f007b9424797cea06a49e492b0df`. The project entry point, axiom and replay drivers and independent clients transitively import 74 local Lean files in total. Their remaining imports are provided by Lean and Mathlib. These sources include the actual packing model, signed moment estimates, semantic client and independent replay.
- The [tagged paper and build files](https://github.com/ArabesE/unit-square-packing-review/tree/v1.0-review/publication) preserve the eleven-page corrected review manuscript and its draft disclosure byte for byte.
- The [SHA-256 manifest](SHA256SUMS) covers all tracked files except itself. The ZIP contains the source tree at the release commit, including this manifest. No Git object database, dependency checkout, compiler or compiled Lean cache is needed in the archive.

## Editorial and privacy treatment

The homepage, standalone verification guide, dependency-fetch wrapper and verification runner were prepared for the public edition. Reviewer-facing links use included files or public sources. The provenance record preserves the investigator-reported qualification and the separation between research, audit and academic authorship. The proof map retains its declaration correspondence.

The [Phase II report](audit/phase-ii/referee-report.md) is explicitly an extract. It includes the principal mathematical verdict and derivations through the exponent argument. Sections on companion results, exploratory work and earlier intermediate manuscripts were omitted. The [formal audit](audit/phase-iii-independent/referee-report.md), [publication audit](audit/publication/referee-report.md) and [final editorial report](audit/publication/final-editorial-verification.md) retain their historical verdicts. Release notes identify the reviewed versions and direct readers to the corrected paper. Archive-only links and obsolete private-checkout instructions have been removed or replaced. The limited rational and logical controls cited by the formal auditor remain with their outputs.

The archived Lean build, replay, semantic and axiom evidence is accompanied by the earlier editorial comparison logs. The TeX compilation transcript is an explicitly labeled excerpt retaining compiler calls, warnings and outcomes while omitting system font and package installation paths. The final editorial transcript records the corrected PDF comparison. Original conversations, unrelated experiments, accounts and intermediate research archives are outside the release.

## Third-party material

The independent empty-kernel driver retains the upstream copyright and author notice in its source and is accompanied by the original Apache 2.0 license text. Public library sources and toolchains are retrieved from their respective upstreams and retain their own licenses. Published papers are cited and linked. No new blanket license, academic byline or affiliation is assigned by this packaging. [Driver and attribution](audit/phase-iii-independent/lean/Chain.lean) · [Lean license notice](audit/phase-iii-independent/lean/LICENSE-Lean)
