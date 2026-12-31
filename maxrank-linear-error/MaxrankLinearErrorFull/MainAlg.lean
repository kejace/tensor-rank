module

public import MaxrankLinearErrorFull.MainK
public import MaxrankLinearErrorFull.BMTensor

/-!
# The main theorem over algebraically closed fields of characteristic not 2

Together with `Main.lean` (ℝ, ℂ, real closed fields, characteristic zero), this
covers every field named in the paper's main theorem.
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
open TensorRankCore MaxrankLinearError

/-- `MaxR(3m,3m,3m) ≤ 3m² + 16m` over every algebraically closed field with `2 ≠ 0`. -/
theorem maxRankLe_algClosed_three_mul (K : Type*) [Field K] [IsAlgClosed K]
    (h2 : (2 : K) ≠ 0) (m : ℕ) :
    MaxRankLe K (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 16 * m) := by
  obtain ⟨x, h0, hs⟩ := exists_rdz_of_two_ne_zero h2 m
  exact BMAlg.maxRankLe_of_rdz_algClosed x h0 hs

/-- **Main theorem**, every algebraically closed field of characteristic `≠ 2`:
with `m = ⌈n/3⌉`, `MaxR(n,n,n) ≤ 3m² + 16m ≤ n²/3 + 20n/3 + 12`. -/
theorem maxRankLe_algClosed (K : Type*) [Field K] [IsAlgClosed K] (h2 : (2 : K) ≠ 0)
    (n : ℕ) : MaxRankLe K n n n (3 * ((n + 2) / 3) ^ 2 + 16 * ((n + 2) / 3)) :=
  maxRankLe_format_le (three_mul_ceil_div_three_ge n) (maxRankLe_algClosed_three_mul K h2 _)

/-- The same with the explicit quadratic bound. -/
theorem main_algClosed (K : Type*) [Field K] [IsAlgClosed K] (h2 : (2 : K) ≠ 0) (n : ℕ) :
    ∃ r : ℕ, MaxRankLe K n n n r ∧ (r : ℝ) ≤ (n : ℝ) ^ 2 / 3 + 20 * n / 3 + 12 :=
  ⟨_, maxRankLe_algClosed K h2 n, bound_le_real n⟩

end MaxrankLinearErrorFull
