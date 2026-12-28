# Waring, Cactus, and Complex Border Ranks of Elementary Symmetric Polynomials

Lean 4.36 formalization and companion manuscript (`paper/waring-rank-esymm.tex`) inside the [`kejace/tensor-rank`](https://github.com/kejace/tensor-rank) programme, unifying and substantially extending the earlier preprint [`hexagonmath.org/2612.04922`](https://hexagonmath.org/2612.04922) (`PALOMAR-2026-12-20-000076`, `kejace/waring-rank-esymm4`). Determines exact Waring ranks, exact cactus ranks, exact quartic and quintic complex border Waring ranks, sharp odd-degree complex border-rank asymptotics, and unconditional higher-degree border-rank lower bounds for elementary symmetric polynomials $\sigma_{D,n}$. `Challenge.lean` imports **Mathlib alone**, while `Solution.lean` and proof modules build on the pinned shared core [`kejace/tensor-rank-core`](https://github.com/kejace/tensor-rank-core) (`78c27b6c66120a5884b066b402f70c426cc508dc`).

## Main Formally Verified Theorems (`Challenge.lean` / `comparator.json`)

Every declaration below is stated in the standalone Mathlib-only contract [`Challenge.lean`](Challenge.lean), discharged with zero `sorry` in [`Solution.lean`](Solution.lean), and verified using only the three standard Lean foundational axioms (`propext`, `Quot.sound`, `Classical.choice`):

| Theorem (`WaringEsymm4Challenge.*`) | Result |
|---|---|
| `exactWaringRank_esymm_even` | Exact weighted Waring rank $\operatorname{rk}_K(\sigma_{2k,n}) = \binom{n}{k} + 2\sum_{i=0}^{k-2}\binom{n-1}{i}$ for all $k \ge 1$, $n \ge 2k$, $\operatorname{char} K = 0$. |
| `exactWaringRank_esymm_odd` | Exact weighted Waring rank $\operatorname{rk}_K(\sigma_{2k+1,n}) = \sum_{j=0}^{k}\binom{n}{j}$ for all $k \ge 1$, $n \ge 2k+1$, $\operatorname{char} K = 0$. |
| `exactWaringRank_esymm_even_complex` | Exact unweighted complex Waring rank of $\sigma_{2k,n}$ ($k \ge 1$, $n \ge 2k$). |
| `exactWaringRank_esymm_odd_complex` | Exact unweighted complex Waring rank of $\sigma_{2k+1,n}$ ($k \ge 1$, $n \ge 2k+1$). |
| `exactCactusRank_esymm_all` | Exact Waring rank and matching saturated apolar-scheme (cactus rank) lower bound for every $D \ge 2$, $n \ge D$, $\operatorname{char} K = 0$. |
| `exactBorderWaringRank_esymm_four_complex` | Exact complex border Waring rank $\underline{\operatorname{rk}}_{\mathbb{C}}(\sigma_{4,n}) = \binom{n}{2} + 2$ for all $n \ge 4$. |
| `exactBorderWaringRank_esymm_five_complex` | Exact complex border Waring rank $\underline{\operatorname{rk}}_{\mathbb{C}}(\sigma_{5,n}) = \binom{n}{2} + n + 1$ for all $n \ge 6$. |
| `esymm_six_borderRank_ge_cubicRemoval` | Uniform cubic-removal bound $\underline{\operatorname{rk}}_{\mathbb{C}}(\sigma_{6,n}) \ge \binom{n}{3} + 6$ for all $n \ge 6$. |
| `esymm_six_seven_borderRank_ge_46` | Unconditional complex border rank lower bound $\underline{\operatorname{rk}}_{\mathbb{C}}(\sigma_{6,7}) \ge 46$. |
| `esymm_six_eight_borderRank_ge_67` | Unconditional complex border rank lower bound $\underline{\operatorname{rk}}_{\mathbb{C}}(\sigma_{6,8}) \ge 67$. |
| `esymm_six_nine_borderRank_ge_94` | Unconditional complex border rank lower bound $\underline{\operatorname{rk}}_{\mathbb{C}}(\sigma_{6,9}) \ge 94$. |
| `esymm_six_ten_borderRank_ge_129` | Unconditional complex border rank lower bound $\underline{\operatorname{rk}}_{\mathbb{C}}(\sigma_{6,10}) \ge 129$. |
| `esymm_seven_borderRank_ge_of_36` | Explicit quadratic-bonus lower bound $\underline{\operatorname{rk}}_{\mathbb{C}}(\sigma_{7,n}) \ge \binom{n}{3} + n(n-5)/2$ for all $n \ge 36$. |
| `esymm_seven_borderRank_ge_of_40` | Theorem 1.7: $\underline{\operatorname{rk}}_{\mathbb{C}}(\sigma_{7,n}) \ge \binom{n}{3} + n(n-3)/2 + 1$ for all $n \ge 40$. |
| `esymm_eight_borderRank_ge_quarticRemoval` | Uniform quartic-removal bound $\underline{\operatorname{rk}}_{\mathbb{C}}(\sigma_{8,n}) \ge \binom{n}{4} + 14$ for all $n \ge 8$. |
| `esymm_odd_borderRank_eventually_sharp` | Eventual sharp normalized-growth bound for all odd degrees $2k+1$ ($k \ge 2$). |
| `esymm_odd_borderRank_asymptotic_exact` | Exact second-order asymptotics $\underline{\operatorname{rk}}_{\mathbb{C}}(\sigma_{2k+1,n}) = \binom{n}{k} + \frac{n^{k-1}}{(k-1)!} + O_k(n^{k-2})$ for every $k \ge 2$. |
| `exactBorderWaringRank_esymm_three_complex` | Exact complex cubic border Waring rank $\underline{\operatorname{rk}}_{\mathbb{C}}(\sigma_{3,n}) = n + 1$ for all $n \ge 3$. |
| `arbitraryDegreeGrobner` | Proposition 8.3: unique standard normal form and trivial intersection with the family ideal in every degree $d \ge 3$. |
| `higherDegreeMacaulay_pair` | Remark 6.2: cap-bounded Macaulay pair superadditivity for every $q \ge 1$. |
| `higherDegreeMacaulay_filtration_bound` | Remark 6.2: cyclic-filtration reduction transferring ordinary degree-$(d-2)$ Macaulay growth to $Q$-modules for every $d \ge 3$. |

All seven numbered manuscript theorems (Theorems 1.1–1.7) plus the cubic border rank, all-degree Proposition 8.3 normal form, and Remark 6.2 carry/filtration reductions—21 exported Lean declarations in total—are verified in Lean 4.36 and rechecked with con-ron (62,646 verified declarations) and nanoda_bin.

## Local Verification

```bash
aimax math build WaringEsymm4 Challenge Solution
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
bash scripts/verify-comparator.sh
```

## License

Apache-2.0 (see [`LICENSE`](LICENSE)).
