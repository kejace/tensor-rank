# Unified complex, real, algebraically closed, and real-closed maximal tensor ranks

Lean 4.36.0 / Mathlib v4.36.0 formalization of twelve exported results (plus `quatMulTensor`):

- `exactMaxRank_444_eight`: `ExactMaxRank ℂ 4 4 4 8`.
- `exactMaxRank_real_444_eight`: `ExactMaxRank ℝ 4 4 4 8`.
- `exactMaxRank_real_443_seven`: `ExactMaxRank ℝ 4 4 3 7`.
- `m2c_universal_real_rank_le_eight`: every four complex 2×2 slices, realified in 4×4 matrices, have real tensor rank at most eight.
- `exists_444_not_hasRankLe_seven`: arbitrary-field exterior-algebra lower bound `MaxR_K(4,4,4) ≥ 8` over every `[Field K]`.
- `exists_443_exact_rank_seven`: arbitrary-field three-slice sharpness (`(I, N, D)` has exact rank `7` over every `[Field K]`).
- `maxRankLe_of_complex`: characteristic-zero algebraically closed upper-bound transfer (`ACF₀` completeness, arbitrary universes).
- `exactMaxRank_444_eight_algClosed`: `ExactMaxRank K 4 4 4 8` over every `[Field K] [CharZero K] [IsAlgClosed K]`.
- `exactMaxRank_443_seven_algClosed`: `ExactMaxRank K 4 4 3 7` over every `[Field K] [CharZero K] [IsAlgClosed K]`.
- `quatMulTensor_exact_rank_eight`: exact real rank `8` of quaternion multiplication (Corollary 3.9).
- `exactMaxRank_444_eight_realClosed`: `ExactMaxRank R 4 4 4 8` over every `[Field R] [IsRealClosed R]` via formally verified Cohen–Hörmander Tarski–Seidenberg quantifier elimination.
- `exactMaxRank_443_seven_realClosed`: `ExactMaxRank R 4 4 3 7` over every `[Field R] [IsRealClosed R]`.

All twelve are exposed in namespace `Maxrank444Challenge`. The companion manuscript is `paper/maxrank-444.tex`.

## Pattern B

`Challenge.lean` is a standalone Mathlib-only statement file. `Solution.lean` repeats its elementary definitions and proves the exact same statements using `Maxrank444` and its real and field-transfer theorem modules. The shared foundation modules (tensor primitives, complex pencils, exterior lower bounds, and Cohen–Hörmander Tarski–Seidenberg real-closed transfer) live in the pinned Git dependency `kejace/tensor-rank-core` (`fda1edec9a38ed97cb6cc39676f7f8b309015129`) in both Lake configuration and manifest. This package supersedes `PALOMAR-2026-12-18-000149`.

## Verification

From this directory:

```sh
aimax math build Maxrank444 Challenge Solution
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
bash scripts/audit-axioms.sh
bash scripts/verify-comparator.sh
```

The comparator rechecks all twelve statements (and `quatMulTensor`) with Lean, con-ron (92,219 verified declarations), and nanoda_bin using an 8 MB stack. The permitted axioms are `propext`, `Classical.choice`, and `Quot.sound`. Only the statement placeholders in `Challenge.lean` use `sorry`.

The enclosing repository owns LICENSE and Git configuration. Its sealed `waring-esymm` package is independent of this package.
