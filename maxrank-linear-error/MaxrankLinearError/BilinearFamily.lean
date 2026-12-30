module

public import TensorRankCore.Tensor3.RegularDecompositionOfZero
import MaxrankLinearError.WitnessMatrices

@[expose] public section

noncomputable section

/-!
# BilinearBM Parametric Family

This file defines the parametric BilinearBM rank-1 decomposition family
for 3m × 3m × 3m tensors and states the two key properties needed for
the linear-error maximal rank theorem:

1. `addMap_bilinearBM_eq_zero`: the specific witness has addMap = 0
2. `surjective_addMapDeriv_bilinearBM`: the derivative at the witness is surjective

Both are proved by induction on m, with the m = 1 base case certified by
the matrices in `WitnessMatrices.lean`.

## Notation

- `K` is a field (ℚ for the rational witness, then transferred to ℝ or ℂ)
- `m : ℕ` with m ≥ 1
- `r = 3 * m ^ 2 + 16 * m` is the rank bound
- `FactorSpace K (3*m) (3*m) (3*m) r` is the type of rank-r decompositions

## References

PROOF.md, Propositions 3.1–5.2.
-/

namespace MaxrankLinearError

open TensorRankCore

/-! ### Helper: lift rational witness to real -/

/-- A rational RDZ (regular decomposition of zero) with surjective derivative
    lifts to ℝ via scalar extension. -/
theorem maxRankLe_real_of_rational_rdz
    (m n p r : ℕ)
    (x : FactorSpace ℚ m n p r)
    (hzero : addMap x = 0)
    (hsurj : Function.Surjective (addMapDerivLin x)) :
    MaxRankLe ℝ m n p r := by
  -- Transfer the rational RDZ to ℝ using mapFactors (algebraMap ℚ ℝ)
  -- addMap is preserved: addMap (mapFactors f x) = mapTensor f (addMap x) = 0
  -- The derivative is an ℝ-linear map; surjectivity over ℚ implies over ℝ
  -- because the Jacobian matrix over ℚ has the same rank as over ℝ
  -- (a surjective ℚ-linear map between finite-dimensional spaces extends to ℝ)
  sorry

/-! ### Main parametric family -/

/-- For every m ≥ 1 there exists a rational RDZ point in
    FactorSpace ℚ (3*m) (3*m) (3*m) (3*m^2 + 16*m) with surjective derivative.
    Proved by induction: m = 1 uses D27 / A27 witnesses; m ≥ 2 uses block structure
    with B54 for off-diagonal pairs and A27 for generic pairs. -/
theorem exists_rational_rdz (m : ℕ) (hm : 1 ≤ m) :
    ∃ x : FactorSpace ℚ (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 16 * m),
      addMap x = 0 ∧ Function.Surjective (addMapDerivLin x) := by
  sorry

/-! ### Real upper bound -/

/-- For every m ≥ 1: MaxRankLe ℝ (3*m) (3*m) (3*m) (3*m^2 + 16*m). -/
theorem maxRankLe_real_bilinearBM (m : ℕ) (hm : 1 ≤ m) :
    MaxRankLe ℝ (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 16 * m) := by
  obtain ⟨x, hzero, hsurj⟩ := exists_rational_rdz m hm
  exact maxRankLe_real_of_rational_rdz _ _ _ _ x hzero hsurj

/-! ### Complex upper bound -/

/-- For every m ≥ 1: MaxRankLe ℂ (3*m) (3*m) (3*m) (3*m^2 + 16*m). -/
theorem maxRankLe_complex_bilinearBM (m : ℕ) (hm : 1 ≤ m) :
    MaxRankLe ℂ (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 16 * m) := by
  sorry

end MaxrankLinearError
