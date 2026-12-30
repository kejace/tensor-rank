module

public import MaxrankLinearError

/-!
# Open Challenge: Linear-Error Maximal Tensor Rank

This file states the challenge theorem for the BilinearBM linear-error bound.
The challenge is to close all `sorry` in `BilinearFamily.lean`, specifically:

1. Prove `exists_rational_rdz m hm`: for every m ≥ 1 there exists a rational RDZ
   (addMap x = 0 with surjective derivative) in FactorSpace ℚ (3*m) (3*m) (3*m) r.

2. Prove `maxRankLe_real_of_rational_rdz`: a rational RDZ lifts to ℝ.

The witness matrices in `WitnessMatrices.lean` are fully proved and kernel-checked.
The lower bound in `DimensionLower.lean` is fully proved.

## The challenge statement

For all n ≥ 1 and m = ⌈n/3⌉:
  MaxRankLe ℝ n n n (3 * m^2 + 16 * m) ∧ ∀ r, MaxRankLe ℝ n n n r → n^3 ≤ r * (3*n - 2)
-/

namespace MaxrankLinearError

open TensorRankCore

/-- The linear-error bilinear-BM rank bound for all n ≥ 1. -/
theorem challenge_linear_error_maxrank (n : ℕ) (hn : 1 ≤ n) :
    let m := (n + 2) / 3
    MaxRankLe ℝ n n n (3 * m ^ 2 + 16 * m) ∧
    ∀ r, MaxRankLe ℝ n n n r → n ^ 3 ≤ r * (3 * n - 2) :=
  ⟨maxRankLe_real_all_n n hn, fun _ hr => maxRankLe_lower_bound hn hr⟩

end MaxrankLinearError
