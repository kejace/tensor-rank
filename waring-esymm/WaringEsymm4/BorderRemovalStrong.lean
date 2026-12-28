module

public import WaringEsymm4.BorderRemoval

/-!
# Middle catalecticants and squarefree border removal

This file establishes the middle flattening and its unconditional `+2` bound.
It does not establish B-STRONG in symmetric degrees greater than two.
The general squarefree monomial border bound and the compact frame construction
needed for that strengthening are not consequences of the exact Waring bound.
-/

@[expose] public section

namespace WaringEsymm4

open Matrix MvPolynomial Filter Topology

/-- The pure-power middle catalecticant is an outer product, with factorial scale. -/
theorem catalecticantMatrix_pure_power {n k : ℕ} (v : Fin n → ℂ)
    (α β : ExpDeg n k) :
    catalecticantMatrix ℂ k (linearForm v ^ (2 * k)) α β =
      symmetricEval v α * ((2 * k).factorial : ℂ) * symmetricEval v β := by
  unfold catalecticantMatrix
  have hdeg : (∑ i : Fin n, (expDegToFinsupp α + expDegToFinsupp β) i) = 2 * k := by
    simp only [Finsupp.add_apply, expDegToFinsupp_apply, Finset.sum_add_distrib, α.2, β.2]
    omega
  have h := factorial_mul_coeff_linearForm_pow v (2 * k)
    (expDegToFinsupp α + expDegToFinsupp β) hdeg
  simpa only [Finsupp.add_apply, expDegToFinsupp_apply, pow_add,
    Finset.prod_mul_distrib, symmetricEval, mul_left_comm, mul_comm, mul_assoc] using h

/-- Full middle catalecticant, including the nonsquarefree rows and columns. -/
noncomputable def middleSymmetricFlattening (n k : ℕ) :
    SymmetricFlattening n (2 * k) k k 1 Unit Unit where
  toLinearMap := {
    toFun := fun F row col => catalecticantMatrix ℂ k F row.1 col.1
    map_add' := fun F G => by
      ext row col
      change catalecticantMatrix ℂ k (F + G) row.1 col.1 =
        catalecticantMatrix ℂ k F row.1 col.1 + catalecticantMatrix ℂ k G row.1 col.1
      simp [catalecticantMatrix, mul_add]
    map_smul' := fun c F => by
      ext row col
      change catalecticantMatrix ℂ k (c • F) row.1 col.1 =
        c * catalecticantMatrix ℂ k F row.1 col.1
      simp [catalecticantMatrix, mul_left_comm] }
  coefficientFormula := fun row col => ⟨{expDegToFinsupp row.1 + expDegToFinsupp col.1},
    fun _ => ∏ i : Fin n, (((row.1.1 i : ℕ) + (col.1.1 i : ℕ)).factorial : ℂ),
    fun F => by
      change catalecticantMatrix ℂ k F row.1 col.1 = _
      simp [catalecticantMatrix]⟩
  pureFactor := fun v => ⟨fun _ _ => ((2 * k).factorial : ℂ),
    fun α _ β _ => catalecticantMatrix_pure_power v α β⟩
  pureRank := fun v => by
    have heq : (fun (row col : ExpDeg n k × Unit) =>
        catalecticantMatrix ℂ k (linearForm v ^ (2 * k)) row.1 col.1) =
        Matrix.vecMulVec (fun row => symmetricEval v row.1 * ((2 * k).factorial : ℂ))
          (fun col => symmetricEval v col.1) := by
      ext row col
      exact catalecticantMatrix_pure_power v row.1 col.1
    change Matrix.rank (fun (row col : ExpDeg n k × Unit) =>
      catalecticantMatrix ℂ k (linearForm v ^ (2 * k)) row.1 col.1) ≤ 1
    rw [heq]
    exact Matrix.rank_vecMulVec_le _ _

/-- Adding singleton auxiliary factors preserves the matrix rank. -/
theorem middleSymmetricFlattening_rank {n k : ℕ} (F : MvPolynomial (Fin n) ℂ) :
    ((middleSymmetricFlattening n k).toLinearMap F).rank =
      (catalecticantMatrix ℂ k F).rank := by
  exact Matrix.rank_submatrix (catalecticantMatrix ℂ k F)
    (Equiv.prodUnique (ExpDeg n k) Unit) (Equiv.prodUnique (ExpDeg n k) Unit)

/-- Every nonsquarefree row of the elementary symmetric catalecticant vanishes. -/
theorem catalecticantMatrix_esymm_nonsquarefree_row {n k : ℕ}
    (α β : ExpDeg n k) (hα : ¬ isSquarefreeExp α) :
    catalecticantMatrix ℂ k (esymm (Fin n) ℂ (2 * k)) α β = 0 := by
  rw [catalecticantMatrix_esymm]
  have hnot : ¬ ∀ i : Fin n, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 := by
    intro h
    apply hα
    intro i
    have := h i
    omega
  simp only [hnot, ↓reduceIte]

/-- Every nonsquarefree column also vanishes. -/
theorem catalecticantMatrix_esymm_nonsquarefree_col {n k : ℕ}
    (α β : ExpDeg n k) (hβ : ¬ isSquarefreeExp β) :
    catalecticantMatrix ℂ k (esymm (Fin n) ℂ (2 * k)) α β = 0 := by
  simpa only [catalecticantMatrix_esymm, add_comm] using
    catalecticantMatrix_esymm_nonsquarefree_row β α hβ

/-- The packaged middle flattening has the full squarefree rank. -/
theorem middleSymmetricFlattening_esymm_rank {n k : ℕ}
    (hk : 1 ≤ k) (hn : 2 * k ≤ n) :
    ((middleSymmetricFlattening n k).toLinearMap (esymm (Fin n) ℂ (2 * k))).rank =
      Nat.choose n k := by
  rw [middleSymmetricFlattening_rank]
  exact finrank_range_catalecticant_esymm hk hn

/-- The ordinary middle catalecticant bound, valid also in degree two. -/
theorem esymm_even_borderRank_ge_catalecticant (k n : ℕ)
    (hk : 1 ≤ k) (hn : 2 * k ≤ n) :
    ∀ r < Nat.choose n k,
      ¬ HasBorderWaringDecompℂ (2 * k) r (esymm (Fin n) ℂ (2 * k)) := by
  intro r hr hborder
  have h := (middleSymmetricFlattening n k).border_rank_bound _ hborder
  rw [middleSymmetricFlattening_esymm_rank hk hn, Nat.mul_one] at h
  omega

/-- Unconditional two-summand removal for all even elementary symmetric forms. -/
theorem esymm_even_borderRank_ge_catalecticant_plus_two (k n : ℕ)
    (hk : 2 ≤ k) (hn : 2 * k ≤ n) :
    ∀ r < Nat.choose n k + 2,
      ¬ HasBorderWaringDecompℂ (2 * k) r (esymm (Fin n) ℂ (2 * k)) := by
  intro r hr hborder
  have hrows : ∀ i (u : Unit) col,
      (middleSymmetricFlattening n k).toLinearMap (esymm (Fin n) ℂ (2 * k))
        (purePowExp (k := k) i, u) col = 0 := by
    intro i u col
    exact catalecticantMatrix_esymm_nonsquarefree_row _ _
      (not_isSquarefreeExp_purePowExp hk i)
  have hcols : ∀ j row (w : Unit),
      (middleSymmetricFlattening n k).toLinearMap (esymm (Fin n) ℂ (2 * k))
        row (purePowExp (k := k) j, w) = 0 := by
    intro j row w
    exact catalecticantMatrix_esymm_nonsquarefree_col _ _
      (not_isSquarefreeExp_purePowExp hk j)
  have h := (middleSymmetricFlattening n k).border_removal (by omega) _
    (fun _ => hrows) (fun _ => hcols) hborder
  rw [middleSymmetricFlattening_esymm_rank (by omega) hn] at h
  have hpos : 0 < Nat.choose n k := Nat.choose_pos (by omega)
  simp only [hk, ↓reduceIte, Nat.mul_one] at h
  omega

/-- The requested exponential bonus formula in the cases `k = 1, 2`. -/
theorem esymm_even_borderRank_ge_catalecticant_plus_border_of_le_two (k n : ℕ)
    (hk : 1 ≤ k) (hk' : k ≤ 2) (hn : 2 * k ≤ n) :
    ∀ r < Nat.choose n k + 2 ^ k - 2,
      ¬ HasBorderWaringDecompℂ (2 * k) r (esymm (Fin n) ℂ (2 * k)) := by
  intro r hr
  by_cases htwo : k = 2
  · subst k
    exact esymm_even_borderRank_ge_catalecticant_plus_two 2 n (by decide) hn r
      (by simpa using hr)
  · have hone : k = 1 := by omega
    subst k
    exact esymm_even_borderRank_ge_catalecticant 1 n (by decide) hn r
      (by simpa using hr)

/-- In as many variables as its degree, the elementary symmetric polynomial is a monomial. -/
theorem esymm_fin_self_eq_squarefree_monomial (k : ℕ) :
    esymm (Fin k) ℂ k = ∏ i : Fin k, (X i : MvPolynomial (Fin k) ℂ) := by
  have hsets : Finset.powersetCard k (Finset.univ : Finset (Fin k)) = {Finset.univ} := by
    simpa using Finset.powersetCard_self (Finset.univ : Finset (Fin k))
  simp only [esymm, hsets, Finset.sum_singleton]

/-- The degree-two squarefree monomial has border rank at least two. -/
theorem sqfree_monomial_two_not_hasBorderWaringDecompℂ (m : ℕ) (hm : m < 2) :
    ¬ HasBorderWaringDecompℂ 2 m (∏ i : Fin 2, (X i : MvPolynomial (Fin 2) ℂ)) := by
  rw [← esymm_fin_self_eq_squarefree_monomial]
  exact esymm_even_borderRank_ge_catalecticant 1 2 (by decide) (by decide) m hm

/-- The existing quartic border theorem proves the degree-four monomial bound eight. -/
theorem sqfree_monomial_four_not_hasBorderWaringDecompℂ (m : ℕ) (hm : m < 8) :
    ¬ HasBorderWaringDecompℂ 4 m (∏ i : Fin 4, (X i : MvPolynomial (Fin 4) ℂ)) := by
  rw [← esymm_fin_self_eq_squarefree_monomial]
  exact not_hasBorderWaringDecompℂ_esymm_four (by decide) hm


end WaringEsymm4
