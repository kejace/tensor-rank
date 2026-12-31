module

public import MaxrankLinearErrorFull.ExplicitBlockSpecialization
public import Mathlib.Combinatorics.Nullstellensatz

/-!
# Simultaneous regular specialization on a finite rational grid

A separate local witness certifies each determinant polynomial. Their product
is nonzero in the polynomial domain. The finite-grid vanishing criterion then
supplies one assignment at which every block has full row rank.
-/

@[expose] public section
noncomputable section
namespace BMAsymptotics
open TensorRankCore MvPolynomial

/-- Generic polynomial block Jacobian. -/
def blockJacPoly (m : ℕ) (i j : Fin m) :
    Matrix (BlockRow m) (BlockCol m) (MvPolynomial (ParamIdx m) ℚ) :=
  blockJac i j (fun c => X c)

/-- Evaluation commutes with the block Jacobian formula. -/
theorem eval_blockJacPoly {m : ℕ} (i j : Fin m) (z : LocalParams m ℚ) :
    (blockJacPoly m i j).map (eval z) = blockJac i j z := by
  ext r c
  rcases c with ⟨q, a | (b | k)⟩ <;>
    simp only [Matrix.map_apply, blockJacPoly, blockJac, localU, localV, localW] <;>
    split_ifs <;> simp

/-- Polynomial for a full-size minor. Sizes below two are handled separately
by the five-point seed, so their polynomial is the unit polynomial. -/
def blockMinorPoly (m : ℕ) (i j : Fin m) : MvPolynomial (ParamIdx m) ℚ :=
  if hm : 2 ≤ m then ((blockJacPoly m i j).submatrix id (minorColumns hm i j)).det else 1

/-- Evaluation of the selected polynomial is the corresponding rational minor. -/
theorem eval_blockMinorPoly {m : ℕ} (hm : 2 ≤ m) (i j : Fin m)
    (z : LocalParams m ℚ) :
    eval z (blockMinorPoly m i j) =
      ((blockJac i j z).submatrix id (minorColumns hm i j)).det := by
  rw [blockMinorPoly, dite_eq_left hm, RingHom.map_det_submatrix, eval_blockJacPoly]

/-- The explicit local assignment certifies polynomial nonvanishing. -/
theorem eval_localWitness_blockMinorPoly_ne_zero {m : ℕ} (hm : 2 ≤ m) (i j : Fin m) :
    eval (localWitness i j) (blockMinorPoly m i j) ≠ 0 := by
  rw [eval_blockMinorPoly hm]
  exact localWitness_minor_ne_zero hm i j

/-- Each determinant polynomial is nonzero. -/
theorem blockMinorPoly_ne_zero {m : ℕ} (hm : 2 ≤ m) (i j : Fin m) :
    blockMinorPoly m i j ≠ 0 := by
  intro h
  have he := eval_localWitness_blockMinorPoly_ne_zero hm i j
  rw [h, map_zero] at he
  exact he rfl

/-- Product of the block minor certificates. -/
def blockMinorProduct (m : ℕ) : MvPolynomial (ParamIdx m) ℚ :=
  ∏ p : Fin m × Fin m, blockMinorPoly m p.1 p.2

/-- Local certificates combine because the polynomial ring is a domain. -/
theorem blockMinorProduct_ne_zero {m : ℕ} (hm : 2 ≤ m) : blockMinorProduct m ≠ 0 := by
  exact Finset.prod_ne_zero_iff.mpr (fun p _ => blockMinorPoly_ne_zero hm p.1 p.2)

/-- Every generic Jacobian entry has total degree at most two. -/
theorem blockJacPoly_entry_degree {m : ℕ} (i j : Fin m)
    (r : BlockRow m) (c : BlockCol m) :
    (blockJacPoly m i j r c).totalDegree ≤ 2 := by
  classical
  rcases c with ⟨q, a | (b | k)⟩ <;>
    simp only [blockJacPoly, blockJac, localU, localV, localW] <;>
    split_ifs <;> first
    | exact (totalDegree_mul _ _).trans (by simp)
    | simp

/-- Determinants of matrices of quadratics have degree at most twice their size. -/
theorem determinant_degree_le {σ I : Type*} [Fintype I] [DecidableEq I]
    (M : Matrix I I (MvPolynomial σ ℚ)) (hM : ∀ r c, (M r c).totalDegree ≤ 2) :
    M.det.totalDegree ≤ 2 * Fintype.card I := by
  classical
  rw [Matrix.det_apply]
  apply totalDegree_finsetSum_le
  intro e _
  apply (totalDegree_smul_le _ _).trans
  apply (totalDegree_finsetProd _ _).trans
  calc
    _ ≤ ∑ _ : I, 2 := Finset.sum_le_sum (fun i _ => hM (e i) i)
    _ = _ := by simp [Nat.mul_comm]

/-- Each selected determinant has degree at most 18s. -/
theorem blockMinorPoly_degree_le {m : ℕ} (hm : 2 ≤ m) (i j : Fin m) :
    (blockMinorPoly m i j).totalDegree ≤ 18 * (3 * m) := by
  rw [blockMinorPoly, dite_eq_left hm]
  have h := determinant_degree_le ((blockJacPoly m i j).submatrix id (minorColumns hm i j))
    (fun r c => blockJacPoly_entry_degree i j r (minorColumns hm i j c))
  rw [card_blockRow] at h
  convert h using 1
  ring

/-- The product degree is bounded by the explicit integer 54m³. -/
theorem blockMinorProduct_degree_le {m : ℕ} (hm : 2 ≤ m) :
    (blockMinorProduct m).totalDegree ≤ 54 * m ^ 3 := by
  apply (totalDegree_finsetProd _ _).trans
  calc
    _ ≤ ∑ _ : Fin m × Fin m, 18 * (3 * m) :=
      Finset.sum_le_sum (fun p _ => blockMinorPoly_degree_le hm p.1 p.2)
    _ = _ := by simp; ring

/-- Rational grid with integer coordinates from zero through D. -/
def rationalGrid (D : ℕ) : Finset ℚ :=
  (Finset.range (D + 1)).image (fun n : ℕ => (n : ℚ))

/-- There are exactly D+1 distinct rational grid values. -/
theorem card_rationalGrid (D : ℕ) : (rationalGrid D).card = D + 1 := by
  rw [rationalGrid, Finset.card_image_of_injective _ Nat.cast_injective, Finset.card_range]

/-- Elementary finite-grid nonvanishing, using the multivariate finite-grid
vanishing criterion. The bound can be any upper bound on total degree. -/
theorem exists_eval_ne_zero_on_grid {σ : Type*} [Finite σ]
    (P : MvPolynomial σ ℚ) (hP : P ≠ 0) (D : ℕ) (hD : P.totalDegree ≤ D) :
    ∃ z : σ → ℚ, (∀ c, z c ∈ rationalGrid D) ∧ eval z P ≠ 0 := by
  classical
  by_contra! h
  apply hP
  apply eq_zero_of_eval_zero_at_prod_finset P (fun _ => rationalGrid D)
  · intro c
    rw [card_rationalGrid]
    exact Nat.lt_succ_of_le ((P.degreeOf_le_totalDegree c).trans hD)
  · intro z hz
    exact h z hz

/-- A nonsingular square column selection implies surjectivity of the full matrix. -/
theorem matrix_surjective_of_minor {I J : Type*} [Fintype I] [Fintype J]
    [DecidableEq I] [DecidableEq J] (M : Matrix I J ℚ) (c : I → J)
    (h : (M.submatrix id c).det ≠ 0) : Function.Surjective M.mulVec := by
  have hu := (M.submatrix id c).isUnit_iff_isUnit_det.mpr (isUnit_iff_ne_zero.mpr h)
  have hs := Matrix.mulVec_surjective_iff_isUnit.mpr hu
  have hspan : Submodule.span ℚ (Set.range (M.col ∘ c)) = ⊤ := by
    change Submodule.span ℚ (Set.range (M.submatrix id c).col) = ⊤
    rw [← Matrix.range_mulVecLin, LinearMap.range_eq_top]
    exact hs
  change Function.Surjective M.mulVecLin
  rw [← LinearMap.range_eq_top, Matrix.range_mulVecLin]
  apply top_unique
  rw [← hspan]
  exact Submodule.span_mono (Set.range_comp_subset_range _ _)

/-- A nonzero evaluated block certificate supplies full row rank. -/
theorem blockJac_surjective_of_eval_minor {m : ℕ} (hm : 2 ≤ m) (i j : Fin m)
    (z : LocalParams m ℚ) (h : eval z (blockMinorPoly m i j) ≠ 0) :
    Function.Surjective (blockJac i j z).mulVec := by
  apply matrix_surjective_of_minor _ (minorColumns hm i j)
  rwa [eval_blockMinorPoly hm] at h

/-- Evaluation of the product splits as the product of evaluated minors. -/
theorem eval_blockMinorProduct {m : ℕ} (z : LocalParams m ℚ) :
    eval z (blockMinorProduct m) = ∏ p : Fin m × Fin m, eval z (blockMinorPoly m p.1 p.2) := by
  simp [blockMinorProduct]

/-- Nonzero product evaluation implies all the block conditions at once. -/
theorem all_blocks_surjective_of_product {m : ℕ} (hm : 2 ≤ m)
    (z : LocalParams m ℚ) (hz : eval z (blockMinorProduct m) ≠ 0) :
    ∀ i j, Function.Surjective (blockJac i j z).mulVec := by
  rw [eval_blockMinorProduct, Finset.prod_ne_zero_iff] at hz
  intro i j
  exact blockJac_surjective_of_eval_minor hm i j z (hz (i, j) (Finset.mem_univ _))

/-- One assignment on a finite rational grid simultaneously regularizes all
blocks. This bound is the degree of the explicit product polynomial. -/
theorem exists_simultaneous_grid_specialization {m : ℕ} (hm : 2 ≤ m) :
    ∃ z : LocalParams m ℚ,
      (∀ c, z c ∈ rationalGrid (blockMinorProduct m).totalDegree) ∧
      (∀ i j, Function.Surjective (blockJac i j z).mulVec) := by
  obtain ⟨z, hz, he⟩ := exists_eval_ne_zero_on_grid (blockMinorProduct m)
    (blockMinorProduct_ne_zero hm) (blockMinorProduct m).totalDegree le_rfl
  exact ⟨z, hz, all_blocks_surjective_of_product hm z he⟩

/-- The simultaneous assignment can be selected in the explicit grid
{0,…,54m³} in every scalar coordinate. -/
theorem exists_bounded_simultaneous_specialization {m : ℕ} (hm : 2 ≤ m) :
    ∃ z : LocalParams m ℚ,
      (∀ c, z c ∈ rationalGrid (54 * m ^ 3)) ∧
      (∀ i j, Function.Surjective (blockJac i j z).mulVec) := by
  obtain ⟨z, hz, he⟩ := exists_eval_ne_zero_on_grid (blockMinorProduct m)
    (blockMinorProduct_ne_zero hm) (54 * m ^ 3) (blockMinorProduct_degree_le hm)
  exact ⟨z, hz, all_blocks_surjective_of_product hm z he⟩

/-- The rational seed in every positive multiple-of-three format. -/
theorem exists_regularSeed_rat (m : ℕ) (hm : 1 ≤ m) :
    ∃ x : FactorSpace ℚ (3 * m) (3 * m) (3 * m) (3 * m * m + 2 * m),
      Function.Surjective (addMapDerivLin x) := by
  by_cases h : m = 1
  · subst m
    exact ⟨regularSeedThree, regular_seed_three⟩
  · have hm2 : 2 ≤ m := by omega
    obtain ⟨z, _, hz⟩ := exists_simultaneous_grid_specialization hm2
    exact ⟨embedParams z, block_diagonal_differential z hz⟩

/-- Extension of the rational seed to real factors preserves surjectivity. -/
theorem exists_regularSeed_real (m : ℕ) (hm : 1 ≤ m) :
    ∃ x : FactorSpace ℝ (3 * m) (3 * m) (3 * m) (3 * m * m + 2 * m),
      Function.Surjective (addMapDerivLin x) := by
  obtain ⟨x, hx⟩ := exists_regularSeed_rat m hm
  exact ⟨mapFactors (Rat.castHom ℝ) x, surjective_addMapDerivLin_map_rat_to_real x hx⟩

end BMAsymptotics
