module

public import Maxrank444.Real.PersistentPfaffianNetVarietyAndCentral

/-!
# Reality of sparse off-diagonal outer products

A three-edge rectangle determines its missing diagonal entry. The only
components without such a rectangle are single rows, single columns, and
pairs of opposite edges. Isolated diagonal entries can be deleted.

The final three results establish polynomial commutation and invariance of
polynomial kernels and images. They supply the invariant-subspace step of
the central-element argument. The spectral classification and resulting
central-element tensor-rank bound are not established here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.PersistentPfaffianNet
open Matrix

/-- Off-diagonal reality written directly in terms of the two factors. -/
private theorem product_offdiag_reality (u v : Fin 4 → ℂ)
    (h : SigmaRealOffdiag (offdiag (vecMulVec u v)))
    (i j : Fin 4) (hij : i ≠ j) :
    u (sigma i) * v (sigma j) = star (u i * v j) := by
  have hs : sigma i ≠ sigma j := fun he => hij (sigma.injective he)
  simpa only [offdiag, hij, hs, ↓reduceIte, vecMulVec_apply] using h i j hij

/-- The three off-diagonal corners of a rectangle force diagonal reality. -/
private theorem rectangle_diagonal_reality (u v : Fin 4 → ℂ)
    (h : SigmaRealOffdiag (offdiag (vecMulVec u v)))
    (k i j : Fin 4) (hki : k ≠ i) (hkj : k ≠ j) (hij : i ≠ j)
    (hi : u i ≠ 0) (hj : v j ≠ 0) :
    u (sigma k) * v (sigma k) = star (u k * v k) := by
  apply mul_right_cancel₀ (star_ne_zero.mpr (mul_ne_zero hi hj))
  calc
    (u (sigma k) * v (sigma k)) * star (u i * v j) =
        (u (sigma k) * v (sigma j)) * (u (sigma i) * v (sigma k)) := by
      rw [← product_offdiag_reality u v h i j hij]
      ring
    _ = star (u k * v j) * star (u i * v k) := by
      rw [product_offdiag_reality u v h k j hkj,
        product_offdiag_reality u v h i k hki.symm]
    _ = star (u k * v k) * star (u i * v j) := by
      simp only [← star_mul]
      congr 1
      ring

/-- Deleting a diagonal entry from a one-row factorization changes no edge. -/
private theorem single_row_completion (u v : Fin 4 → ℂ) (p : Fin 4)
    (hu : ∀ i, i ≠ p → u i = 0) :
    offdiag (vecMulVec u (fun j => if j = p then 0 else v j)) =
      offdiag (vecMulVec u v) := by
  ext i j
  by_cases hij : i = j
  · simp [offdiag, hij]
  by_cases hj : j = p
  · subst j
    simp [offdiag, vecMulVec_apply, hij, hu i hij]
  · simp [offdiag, vecMulVec_apply, hij, hj]

/-- Deleting a diagonal entry from a one-column factorization changes no edge. -/
private theorem single_column_completion (u v : Fin 4 → ℂ) (p : Fin 4)
    (hv : ∀ j, j ≠ p → v j = 0) :
    offdiag (vecMulVec (fun i => if i = p then 0 else u i) v) =
      offdiag (vecMulVec u v) := by
  ext i j
  by_cases hij : i = j
  · simp [offdiag, hij]
  by_cases hi : i = p
  · subst i
    simp [offdiag, vecMulVec_apply, hij, hv j (Ne.symm hij)]
  · simp [offdiag, vecMulVec_apply, hij, hi]

/-- A factorization with zero diagonal needs no further completion. -/
private theorem zero_diagonal_descent (u v : Fin 4 → ℂ)
    (h : SigmaRealOffdiag (offdiag (vecMulVec u v)))
    (hd : ∀ i, u i * v i = 0) :
    ∃ a b : Fin 4 → ℂ, SigmaReal a ∧ SigmaReal b ∧
      offdiag (vecMulVec a b) = offdiag (vecMulVec u v) := by
  apply reality_descent_product u v
  intro i j
  by_cases hij : i = j
  · subst j
    simp only [hd, star_zero]
  · exact product_offdiag_reality u v h i j hij

/-- Reality descent for a single active row, including the zero matrix. -/
private theorem single_row_descent (u v : Fin 4 → ℂ)
    (h : SigmaRealOffdiag (offdiag (vecMulVec u v)))
    (p : Fin 4) (hu : ∀ i, i ≠ p → u i = 0) :
    ∃ a b : Fin 4 → ℂ, SigmaReal a ∧ SigmaReal b ∧
      offdiag (vecMulVec a b) = offdiag (vecMulVec u v) := by
  have he := single_row_completion u v p hu
  obtain ⟨a, b, ha, hb, hab⟩ := zero_diagonal_descent u
    (fun j => if j = p then 0 else v j) (by rwa [he]) (by
      intro i
      by_cases hi : i = p
      · simp [hi]
      · simp [hi, hu i hi])
  exact ⟨a, b, ha, hb, hab.trans he⟩

/-- Reality descent for a single active column. -/
private theorem single_column_descent (u v : Fin 4 → ℂ)
    (h : SigmaRealOffdiag (offdiag (vecMulVec u v)))
    (p : Fin 4) (hv : ∀ j, j ≠ p → v j = 0) :
    ∃ a b : Fin 4 → ℂ, SigmaReal a ∧ SigmaReal b ∧
      offdiag (vecMulVec a b) = offdiag (vecMulVec u v) := by
  have he := single_column_completion u v p hv
  obtain ⟨a, b, ha, hb, hab⟩ := zero_diagonal_descent
    (fun i => if i = p then 0 else u i) v (by rwa [he]) (by
      intro i
      by_cases hi : i = p
      · simp [hi]
      · simp [hi, hv i hi])
  exact ⟨a, b, ha, hb, hab.trans he⟩

/-- A nonzero pair of opposite edges has a conjugation-stable support. -/
private theorem two_point_descent (u v : Fin 4 → ℂ)
    (h : SigmaRealOffdiag (offdiag (vecMulVec u v)))
    (k l : Fin 4) (hkl : k ≠ l)
    (huk : u k ≠ 0) (hvk : v k ≠ 0)
    (hul : u l ≠ 0) (hvl : v l ≠ 0)
    (hs : ∀ i, i ≠ k → i ≠ l → u i = 0 ∧ v i = 0) :
    ∃ a b : Fin 4 → ℂ, SigmaReal a ∧ SigmaReal b ∧
      offdiag (vecMulVec a b) = offdiag (vecMulVec u v) := by
  have h01 := product_offdiag_reality u v h 0 1 (by decide)
  have h10 := product_offdiag_reality u v h 1 0 (by decide)
  have h02 := product_offdiag_reality u v h 0 2 (by decide)
  have h20 := product_offdiag_reality u v h 2 0 (by decide)
  have h12 := product_offdiag_reality u v h 1 2 (by decide)
  have h21 := product_offdiag_reality u v h 2 1 (by decide)
  have h03 := product_offdiag_reality u v h 0 3 (by decide)
  have h30 := product_offdiag_reality u v h 3 0 (by decide)
  have h13 := product_offdiag_reality u v h 1 3 (by decide)
  have h31 := product_offdiag_reality u v h 3 1 (by decide)
  have h23 := product_offdiag_reality u v h 2 3 (by decide)
  have hs0 := hs 0
  have hs1 := hs 1
  have hs2 := hs 2
  have hs3 := hs 3
  fin_cases k <;> fin_cases l <;>
    simp_all [sigma, Equiv.swap_apply_def, mul_eq_zero]
  all_goals first
    | solve
      | (obtain ⟨a, b, ha, hb, hab⟩ := reality_descent_real_pair
            (u 0 * v 1) (u 1 * v 0) (by simpa only [star_mul, starRingEnd_apply, mul_comm] using h01.symm)
            (by simpa only [star_mul, starRingEnd_apply, mul_comm] using h10.symm)
         refine ⟨a, ha, b, hb, hab.trans ?_⟩
         ext i j
         fin_cases i <;> fin_cases j <;> simp_all [offdiag, vecMulVec_apply])
    | solve
      | (obtain ⟨a, b, ha, hb, hab⟩ := reality_descent_complex_pair (u 2 * v 3)
         refine ⟨a, ha, b, hb, hab.trans ?_⟩
         ext i j
         fin_cases i <;> fin_cases j <;> simp_all [offdiag, vecMulVec_apply])

/-- Full reality descent for the off-diagonal image, including sparse supports. -/
public theorem reality_descent_offdiag (u v : Fin 4 → ℂ)
    (hr : SigmaRealOffdiag (offdiag (vecMulVec u v))) :
    ∃ a b : Fin 4 → ℂ, SigmaReal a ∧ SigmaReal b ∧
      offdiag (vecMulVec a b) = offdiag (vecMulVec u v) := by
  classical
  by_cases hrow : ∃ p, ∀ i, i ≠ p → u i = 0
  · obtain ⟨p, hp⟩ := hrow
    exact single_row_descent u v hr p hp
  by_cases hcol : ∃ p, ∀ j, j ≠ p → v j = 0
  · obtain ⟨p, hp⟩ := hcol
    exact single_column_descent u v hr p hp
  push Not at hrow hcol
  by_cases hp : ∃ k l : Fin 4, k ≠ l ∧ u k ≠ 0 ∧ v k ≠ 0 ∧
      u l ≠ 0 ∧ v l ≠ 0 ∧
      ∀ i, i ≠ k → i ≠ l → u i = 0 ∧ v i = 0
  · obtain ⟨k, l, hkl, huk, hvk, hul, hvl, hs⟩ := hp
    exact two_point_descent u v hr k l hkl huk hvk hul hvl hs
  have hd (k : Fin 4) (huk : u k ≠ 0) (hvk : v k ≠ 0) :
      u (sigma k) * v (sigma k) = star (u k * v k) := by
    by_cases hb : ∃ i j : Fin 4,
        k ≠ i ∧ k ≠ j ∧ i ≠ j ∧ u i ≠ 0 ∧ v j ≠ 0
    · obtain ⟨i, j, hki, hkj, hij, hi, hj⟩ := hb
      exact rectangle_diagonal_reality u v hr k i j hki hkj hij hi hj
    obtain ⟨i, hik, hi⟩ := hrow k
    obtain ⟨j, hjk, hj⟩ := hcol k
    have hij : i = j := by
      by_contra hij
      exact hb ⟨i, j, hik.symm, hjk.symm, hij, hi, hj⟩
    subst j
    exfalso
    apply hp
    refine ⟨k, i, hik.symm, huk, hvk, hi, hj, ?_⟩
    intro t htk hti
    constructor
    · by_contra ht
      exact hb ⟨t, i, htk.symm, hik.symm, hti, ht, hj⟩
    · by_contra ht
      exact hb ⟨i, t, hik.symm, htk.symm, hti.symm, hi, ht⟩
  apply reality_descent_product u v
  intro i j
  by_cases hij : i = j
  · subst j
    by_cases hi : u i * v i = 0
    · by_cases hs : u (sigma i) * v (sigma i) = 0
      · simp only [hi, hs, star_zero]
      have hsu := (mul_ne_zero_iff.mp hs).1
      have hsv := (mul_ne_zero_iff.mp hs).2
      have he := hd (sigma i) hsu hsv
      have hinv : sigma (sigma i) = i := Equiv.swap_apply_self 2 3 i
      rw [hinv, hi] at he
      exact False.elim (hs (star_eq_zero.mp he.symm))
    · exact hd i (mul_ne_zero_iff.mp hi).1 (mul_ne_zero_iff.mp hi).2
  · exact product_offdiag_reality u v hr i j hij

/-- Polynomial evaluation preserves a central commutation relation. -/
public theorem central_polynomial_commutes (N X : Mat ℝ)
    (h : N * X = X * N) (p : Polynomial ℝ) :
    Polynomial.aeval N p * X = X * Polynomial.aeval N p := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    simp only [map_add, add_mul, mul_add, hp, hq]
  | monomial n c =>
    have hp : N ^ n * X = X * N ^ n := (Commute.pow_left h n).eq
    simp only [Polynomial.aeval_monomial, Algebra.algebraMap_eq_smul_one,
      Matrix.smul_mul, Matrix.one_mul, Matrix.mul_smul, hp]

/-- Every polynomial kernel of the central matrix is slice invariant.
This statement does not require an identity slice or a spectral hypothesis. -/
public theorem central_polynomial_kernel_invariant
    (T : Tensor3 ℝ 4 4 4) (N : Mat ℝ)
    (hcomm : ∀ k : Fin 4, N * T k = T k * N)
    (p : Polynomial ℝ) (k : Fin 4) (v : Fin 4 → ℝ)
    (hv : Polynomial.aeval N p *ᵥ v = 0) :
    Polynomial.aeval N p *ᵥ (T k *ᵥ v) = 0 := by
  rw [mulVec_mulVec, central_polynomial_commutes N (T k) (hcomm k) p,
    ← mulVec_mulVec, hv, mulVec_zero]

/-- Every polynomial image of the central matrix is slice invariant.
The witness is obtained by applying the same slice to a preimage. -/
public theorem central_polynomial_image_invariant
    (T : Tensor3 ℝ 4 4 4) (N : Mat ℝ)
    (hcomm : ∀ k : Fin 4, N * T k = T k * N)
    (p : Polynomial ℝ) (k : Fin 4) (v : Fin 4 → ℝ)
    (hv : ∃ w, Polynomial.aeval N p *ᵥ w = v) :
    ∃ w, Polynomial.aeval N p *ᵥ w = T k *ᵥ v := by
  obtain ⟨w, rfl⟩ := hv
  refine ⟨T k *ᵥ w, ?_⟩
  rw [mulVec_mulVec, central_polynomial_commutes N (T k) (hcomm k) p,
    ← mulVec_mulVec]

end Maxrank444.Real.PersistentPfaffianNet
