# Unified complex and real maximal tensor ranks

Lean 4.36.0 / Mathlib v4.36.0 formalization of four headline results:

- `exactMaxRank_444_eight`: `ExactMaxRank ℂ 4 4 4 8`.
- `exactMaxRank_real_444_eight`: `ExactMaxRank ℝ 4 4 4 8`.
- `exactMaxRank_real_443_seven`: `ExactMaxRank ℝ 4 4 3 7`.
- `m2c_universal_real_rank_le_eight`: every four complex 2×2 slices, realified in 4×4 matrices, have real tensor rank at most eight.

All four are exposed in namespace `Maxrank444Challenge`. The companion manuscript is `paper/maxrank-444.tex`.

## Pattern B

`Challenge.lean` is a standalone Mathlib-only statement file. `Solution.lean` repeats its elementary definitions and proves the exact same statements using `Maxrank444` and its real theorem modules. The three shared foundation modules are re-export shims over the pinned Git dependency `kejace/tensor-rank-core` (`15f04a48e9641ff3be3d3258fc39fd1ca8a3a4d0`) in both Lake configuration and manifest. This package supersedes `PALOMAR-2026-12-18-000149` (retaining `exactMaxRank_444_eight` and `m2c_universal_real_rank_le_eight`, and newly adding `exactMaxRank_real_444_eight` and `exactMaxRank_real_443_seven`).

## Verification

From this directory:

```sh
aimax math build --allow-cascade Maxrank444 Maxrank444.Real.MaxRankReal444Theorem Maxrank444.Real.MaxRankReal443Theorem Maxrank444.Real.RealInvariantPlaneFinal Challenge Solution
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
bash scripts/audit-axioms.sh
bash scripts/verify-comparator.sh
```

The comparator rechecks all four statements with Lean, con-ron, and nanoda_bin using an 8 MB stack. The permitted axioms are `propext`, `Classical.choice`, and `Quot.sound`. Only the statement placeholders in `Challenge.lean` use `sorry`.

The enclosing repository owns LICENSE and Git configuration. Its sealed `waring-esymm` package is independent of this package.
