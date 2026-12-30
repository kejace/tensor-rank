module

public import TensorRankCore.Tensor3.Basic
import MaxrankLinearError.DimensionLower
import MaxrankLinearError.FormatMonotonicity
import MaxrankLinearError.BilinearFamily

@[expose] public section

noncomputable section

/-!
# Main theorem: Linear-error maximal tensor rank for all n ≥ 1

This file assembles the final theorem from the BilinearBM family upper bound
and the dimension-counting lower bound.

## Main results

- `maxRankLe_real_all_n`: For every n ≥ 1, letting m = ⌈n/3⌉:
    MaxRankLe ℝ n n n (3 * m^2 + 16 * m)
- `maxRankLe_lower_bound`: For every n ≥ 1 and r with MaxRankLe ℝ n n n r:
    n^3 ≤ r * (3 * n - 2)
-/

namespace MaxrankLinearError

open TensorRankCore

/-! ### Arithmetic lemmas -/

/-- m = ⌈n/3⌉ satisfies 3*m ≥ n -/
private lemma ceil_div3_times3_ge (n : ℕ) : n ≤ 3 * ((n + 2) / 3) :=
  three_mul_ceil_div_three_ge n

/-- For m = ⌈n/3⌉, m ≥ 1 when n ≥ 1 -/
private lemma ceil_div3_pos (n : ℕ) (hn : 1 ≤ n) : 1 ≤ (n + 2) / 3 := by
  omega

/-! ### Upper bound for all n -/

/-- For every n ≥ 1: MaxRankLe ℝ n n n (3 * m^2 + 16 * m) where m = ⌈n/3⌉.
    Proof: apply the BilinearBM bound at 3m × 3m × 3m, then
    restrict to n × n × n via format monotonicity. -/
theorem maxRankLe_real_all_n (n : ℕ) (hn : 1 ≤ n) :
    let m := (n + 2) / 3
    MaxRankLe ℝ n n n (3 * m ^ 2 + 16 * m) := by
  intro m
  have hm : 1 ≤ m := ceil_div3_pos n hn
  have hN : n ≤ 3 * m := ceil_div3_times3_ge n
  exact maxRankLe_format_le hN (maxRankLe_real_bilinearBM m hm)

/-- For every n ≥ 1: MaxRankLe ℂ n n n (3 * m^2 + 16 * m) where m = ⌈n/3⌉. -/
theorem maxRankLe_complex_all_n (n : ℕ) (hn : 1 ≤ n) :
    let m := (n + 2) / 3
    MaxRankLe ℂ n n n (3 * m ^ 2 + 16 * m) := by
  intro m
  have hm : 1 ≤ m := ceil_div3_pos n hn
  have hN : n ≤ 3 * m := ceil_div3_times3_ge n
  exact maxRankLe_format_le hN (maxRankLe_complex_bilinearBM m hm)

/-! ### Lower bound -/

/-- For every n ≥ 1: if MaxRankLe ℝ n n n r then n^3 ≤ r * (3 * n - 2). -/
theorem maxRankLe_lower_bound {n r : ℕ} (hn : 1 ≤ n)
    (h : MaxRankLe ℝ n n n r) : n ^ 3 ≤ r * (3 * n - 2) :=
  maxRankLe_real_lower hn h

end MaxrankLinearError
