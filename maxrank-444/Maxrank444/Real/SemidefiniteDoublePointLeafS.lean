module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
import Maxrank444.Real.SemidefiniteNonERClosure
import Maxrank444.Real.NonConicalIrredOvaloidBridge
import Maxrank444.Real.SemidefiniteTripleTransferAndLeafSSealed
import Maxrank444.Real.RealQuarticFactorizationDispatch
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.Tactic

noncomputable section
namespace Maxrank444.Real
namespace DoublePointLeafS

open Matrix

private lemma eq_single_one_of_degree_eq_one {d : Fin 4 →₀ ℕ} (hd : Finsupp.degree d = 1) :
    ∃ i : Fin 4, d = Finsupp.single i 1 := by
  have hsum : d 0 + d 1 + d 2 + d 3 = 1 := by
    have : d.sum (fun _ k ↦ k) = ∑ i : Fin 4, d i := Finsupp.sum_fintype d _ (fun _ ↦ rfl)
    rw [show Finsupp.degree d = d.sum (fun _ k ↦ k) from rfl, this, Fin.sum_univ_four] at hd; linarith
  have hcases : d 0 = 1 ∨ d 1 = 1 ∨ d 2 = 1 ∨ d 3 = 1 := by omega
  rcases hcases with h | h | h | h
  · exact ⟨0, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨1, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨2, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨3, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩

private lemma eq_single_add_single_of_degree_eq_two {d : Fin 4 →₀ ℕ} (hd : Finsupp.degree d = 2) :
    ∃ i j : Fin 4, d = Finsupp.single i 1 + Finsupp.single j 1 := by
  have hsum : d 0 + d 1 + d 2 + d 3 = 2 := by
    have : d.sum (fun _ k ↦ k) = ∑ i : Fin 4, d i := Finsupp.sum_fintype d _ (fun _ ↦ rfl)
    rw [show Finsupp.degree d = d.sum (fun _ k ↦ k) from rfl, this, Fin.sum_univ_four] at hd; linarith
  have hc : d 0 = 2 ∨ d 1 = 2 ∨ d 2 = 2 ∨ d 3 = 2 ∨ (d 0 = 1 ∧ d 1 = 1) ∨ (d 0 = 1 ∧ d 2 = 1) ∨
      (d 0 = 1 ∧ d 3 = 1) ∨ (d 1 = 1 ∧ d 2 = 1) ∨ (d 1 = 1 ∧ d 3 = 1) ∨ (d 2 = 1 ∧ d 3 = 1) := by omega
  rcases hc with h | h | h | h | h | h | h | h | h | h
  · exact ⟨0, 0, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨1, 1, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨2, 2, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨3, 3, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨0, 1, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨0, 2, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨0, 3, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨1, 2, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨1, 3, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩
  · exact ⟨2, 3, Finsupp.ext fun k ↦ by fin_cases k <;> simp <;> omega⟩

private def linearFormOfHom1 (L : MvPolynomial (Fin 4) ℝ) : (Fin 4 → ℝ) →ₗ[ℝ] ℝ where
  toFun x := ∑ i : Fin 4, L.coeff (Finsupp.single i 1) * x i
  map_add' x y := by simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' r x := by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ ↦ by ring

private lemma eval_eq_linearFormOfHom1 {L : MvPolynomial (Fin 4) ℝ}
    (hL : L.IsHomogeneous 1) (x : Fin 4 → ℝ) :
    MvPolynomial.eval x L = linearFormOfHom1 L x := by
  have hrep : L = ∑ i : Fin 4, MvPolynomial.C (L.coeff (Finsupp.single i 1)) * MvPolynomial.X i := by
    ext d; rw [MvPolynomial.coeff_sum]
    by_cases hd : Finsupp.degree d = 1
    · obtain ⟨i, rfl⟩ := eq_single_one_of_degree_eq_one hd
      have hterm (j : Fin 4) :
          (MvPolynomial.C (L.coeff (Finsupp.single j 1)) * MvPolynomial.X j).coeff
            (Finsupp.single i 1) = if j = i then L.coeff (Finsupp.single i 1) else 0 := by
        rw [MvPolynomial.C_mul_X_eq_monomial, MvPolynomial.coeff_monomial]
        by_cases hji : j = i
        · subst hji; simp
        · have hne : Finsupp.single j 1 ≠ Finsupp.single i 1 := fun heq ↦ hji (by
            have := Finsupp.ext_iff.mp heq j; simp [Finsupp.single_eq_of_ne hji] at this)
          simp [hji, hne]
      simp_rw [hterm]; simp
    · rw [hL.coeff_eq_zero hd]
      symm; refine Finset.sum_eq_zero fun j _ ↦ ?_
      rw [MvPolynomial.C_mul_X_eq_monomial, MvPolynomial.coeff_monomial]
      have hne : Finsupp.single j 1 ≠ d := by rintro rfl; exact hd (by simp)
      simp [hne]
  conv_lhs => rw [hrep]
  simp [linearFormOfHom1]

private def symmMatrixOfHom2 (q : MvPolynomial (Fin 4) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.of fun i j ↦
    (MvPolynomial.eval (Pi.single i (1 : ℝ) + Pi.single j (1 : ℝ)) q -
     MvPolynomial.eval (Pi.single i (1 : ℝ)) q - MvPolynomial.eval (Pi.single j (1 : ℝ)) q) / 2

private lemma symmMatrixOfHom2_isSymm (q : MvPolynomial (Fin 4) ℝ) :
    (symmMatrixOfHom2 q).IsSymm := by
  ext i j; simp only [Matrix.transpose_apply, symmMatrixOfHom2, Matrix.of_apply, add_comm]; ring

private lemma eval_eq_quadEval_symmMatrixOfHom2 {q : MvPolynomial (Fin 4) ℝ}
    (hq : q.IsHomogeneous 2) (x : Fin 4 → ℝ) :
    MvPolynomial.eval x q = x ⬝ᵥ (symmMatrixOfHom2 q *ᵥ x) := by
  have hmono (a b : Fin 4) (c : ℝ) :
      MvPolynomial.eval x (MvPolynomial.monomial (Finsupp.single a 1 + Finsupp.single b 1) c) =
        x ⬝ᵥ (symmMatrixOfHom2 (MvPolynomial.monomial (Finsupp.single a 1 + Finsupp.single b 1) c) *ᵥ x) := by
    have hmeval (y : Fin 4 → ℝ) :
        MvPolynomial.eval y (MvPolynomial.monomial (Finsupp.single a 1 + Finsupp.single b 1) c) =
          c * (y a * y b) := by
      rw [MvPolynomial.eval_monomial, Finsupp.prod_add_index' (fun _ ↦ pow_zero _) (fun _ _ _ ↦ pow_add _ _ _)]
      simp [Finsupp.prod_single_index]
    rw [hmeval x]
    have hentry (i j : Fin 4) :
        symmMatrixOfHom2 (MvPolynomial.monomial (Finsupp.single a 1 + Finsupp.single b 1) c) i j =
          c * ((if a = i then (1 : ℝ) else 0) * (if b = j then 1 else 0) +
               (if a = j then 1 else 0) * (if b = i then 1 else 0)) / 2 := by
      simp only [symmMatrixOfHom2, Matrix.of_apply, hmeval, Pi.add_apply, Pi.single_apply]; ring
    simp only [dotProduct, Matrix.mulVec, hentry]
    have hterm (i j : Fin 4) :
        x i * (c * ((if a = i then (1 : ℝ) else 0) * (if b = j then 1 else 0) +
                    (if a = j then 1 else 0) * (if b = i then 1 else 0)) / 2 * x j) =
          (c / 2) * ((if a = i then x i else 0) * (if b = j then x j else 0) +
                     (if b = i then x i else 0) * (if a = j then x j else 0)) := by
      split_ifs <;> ring
    simp_rw [Finset.mul_sum, hterm, ← Finset.mul_sum, Finset.sum_add_distrib,
      ← Finset.mul_sum, ← Finset.sum_mul]
    simp only [Finset.sum_ite_eq, Finset.mem_univ, ite_true]; ring
  have hrep : q = ∑ d ∈ q.support, MvPolynomial.monomial d (q.coeff d) := MvPolynomial.as_sum q
  have hquad_sum (s : Finset (Fin 4 →₀ ℕ)) (f : (Fin 4 →₀ ℕ) → MvPolynomial (Fin 4) ℝ) :
      x ⬝ᵥ (symmMatrixOfHom2 (∑ d ∈ s, f d) *ᵥ x) = ∑ d ∈ s, x ⬝ᵥ (symmMatrixOfHom2 (f d) *ᵥ x) := by
    have hmat : symmMatrixOfHom2 (∑ d ∈ s, f d) = ∑ d ∈ s, symmMatrixOfHom2 (f d) := by
      ext i j; simp only [symmMatrixOfHom2, Matrix.of_apply, Matrix.sum_apply, map_sum]
      rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, Finset.sum_div]
    rw [hmat, Matrix.sum_mulVec, dotProduct_sum]
  conv_lhs => rw [hrep, map_sum]
  conv_rhs => rw [hrep, hquad_sum]
  refine Finset.sum_congr rfl fun d hd ↦ ?_
  obtain ⟨a, b, rfl⟩ := eq_single_add_single_of_degree_eq_two
    ((show Finsupp.degree d = Finsupp.weight (fun _ : Fin 4 => 1) d by
      simp [Finsupp.degree, Finsupp.weight_apply, Finsupp.sum]; rfl) ▸ hq (MvPolynomial.mem_support_iff.mp hd))
  exact hmono a b (q.coeff _)



/-- The nondegenerate non-ER branch has no repeated polynomial factor. -/
public theorem detPoly_squarefree (T : Tensor3 ℝ 4 4 4)
    (hnon : IsNonERNormalizedSemidefinite T) : Squarefree (detPoly T) := by
  classical
  obtain ⟨e, he⟩ := (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mp hnon.1
  have he' : leafMatrix T e = 1 := he
  have hF : detPoly T ≠ 0 := by
    intro h0
    have hev := eval_detPoly T e
    rw [h0, map_zero, he', Matrix.det_one] at hev
    exact zero_ne_one hev
  intro q hdvd
  by_contra hqu
  obtain ⟨g, hg⟩ := hdvd
  rw [← pow_two] at hg
  have hq : q ≠ 0 := by
    intro h0
    apply hF
    simp [hg, h0]
  have hprod : q * (q * g) = detPoly T := by rw [hg]; ring
  have hhom := isHomogeneous_of_mul (p := q) (q := q * g)
    (hprod.symm ▸ detPoly_isHomogeneous T) (hprod.symm ▸ hF)
  have hhom' := isHomogeneous_of_mul hhom.2.1 (right_ne_zero_of_mul (hprod.symm ▸ hF))
  have hdegrees : 2 * q.totalDegree + g.totalDegree = 4 := by omega
  have hqpos : 1 ≤ q.totalDegree := by
    by_contra hlt
    have hz : q.totalDegree = 0 := by omega
    have hC := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp hz
    apply hqu
    rw [hC]
    exact (isUnit_iff_ne_zero.mpr (fun hc => hq (by rw [hC, hc, map_zero]))).map MvPolynomial.C
  have hcases : q.totalDegree = 1 ∨ q.totalDegree = 2 := by omega
  rcases hcases with h1 | h2
  · have hq1 : q.IsHomogeneous 1 := h1 ▸ hhom.1
    apply hnon.2.2.1
    exact Or.inr (Or.inr (Or.inr (Or.inl ⟨linearFormOfHom1 q, fun x hx => by
      rw [← eval_detPoly, ← hprod, map_mul, eval_eq_linearFormOfHom1 hq1, hx, zero_mul]⟩)))
  · have hq2 : q.IsHomogeneous 2 := h2 ▸ hhom.1
    have hg0 : g.totalDegree = 0 := by omega
    have hgC := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp hg0
    apply hnon.2.2.2.1
    apply isEverywhereRepeatedNormalized_of_det_eq_sq_quadric T hnon.1
      (symmMatrixOfHom2 q) (g.coeff 0)
    intro x
    rw [← eval_detPoly, hg, hgC, map_mul, map_pow, MvPolynomial.eval_C,
      eval_eq_quadEval_symmMatrixOfHom2 hq2]
    simp only [MvPolynomial.coeff_C, ↓reduceIte]
    ring


/-- A nonzero quadratic coefficient cannot make the discriminant vanish identically. -/
public theorem discriminant_ne_zero (T : Tensor3 ℝ 4 4 4)
    (hnon : IsNonERNormalizedSemidefinite T)
    (a₂ a₃ : MvPolynomial (Fin 4) ℝ)
    (h₂ : a₂.IsHomogeneous 2) (ha₂ : a₂ ≠ 0) :
    a₃ ^ 2 - 4 * a₂ * detPoly T ≠ 0 := by
  intro hz
  have hsf := detPoly_squarefree T hnon
  have hsq : IsSquare (detPoly T * (4 * a₂)) := by
    refine ⟨a₃, ?_⟩
    linear_combination -hz
  have hdvd : detPoly T ∣ 4 * a₂ := hsf.dvd_of_isSquare_mul hsq
  have h4 : IsUnit (4 : MvPolynomial (Fin 4) ℝ) := by
    simpa only [map_ofNat] using
      (isUnit_iff_ne_zero.mpr (by norm_num : (4 : ℝ) ≠ 0)).map
        (MvPolynomial.C : ℝ →+* MvPolynomial (Fin 4) ℝ)
  have hd : detPoly T ∣ a₂ := h4.dvd_mul_left.mp hdvd
  obtain ⟨g, hg⟩ := hd
  have hsum := (isHomogeneous_of_mul (hg ▸ h₂) (hg ▸ ha₂)).2.2
  have hdeg := (detPoly_isHomogeneous T).totalDegree hsf.ne_zero
  omega

/-- Avoiding the rank-at-most-two rays persists on an open ball in the dual space. -/
public theorem rankThree_neighborhood (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T)
    (φ₀ : (Fin 4 → ℝ) →L[ℝ] ℝ)
    (havoid : ∀ x : Fin 4 → ℝ, x ≠ 0 → (leafMatrix T x).rank ≤ 2 → φ₀ x ≠ 0) :
    ∃ δ > 0, ∀ φ : (Fin 4 → ℝ) →L[ℝ] ℝ, ‖φ - φ₀‖ < δ →
      ∀ x : Fin 4 → ℝ, φ x = 0 → x ≠ 0 →
        (leafMatrix T x).det = 0 → (leafMatrix T x).rank = 3 := by
  classical
  obtain ⟨S, hS⟩ := SemidefiniteNonERClosure.finite_rankLeTwo_cover T hnd
  let S' := S.filter fun s => φ₀ s ≠ 0
  let U : Set ((Fin 4 → ℝ) →L[ℝ] ℝ) :=
    ⋂ s ∈ S', {φ : (Fin 4 → ℝ) →L[ℝ] ℝ | φ s ≠ 0}
  have hU : IsOpen U := S'.finite_toSet.isOpen_biInter fun s _ =>
    isOpen_ne_fun (ContinuousLinearMap.apply ℝ ℝ s).continuous continuous_const
  have hmem : φ₀ ∈ U := Set.mem_iInter₂.mpr fun _ hs => (Finset.mem_filter.mp hs).2
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hU φ₀ hmem
  refine ⟨δ, hδ, fun φ hφ x hx hx0 hdet => ?_⟩
  have hφU : φ ∈ U := hball (by simpa only [Metric.mem_ball, dist_eq_norm] using hφ)
  have hnot : ¬ (leafMatrix T x).rank ≤ 2 := by
    intro hr
    obtain ⟨s, hs, c, hc⟩ := hS x hx0 hr
    have hc0 : c ≠ 0 := fun h0 => hx0 (by simp [hc, h0])
    have hsφ₀ : φ₀ s ≠ 0 := by
      intro hs0
      apply havoid x hx0 hr
      rw [hc, map_smul, hs0, smul_zero]
    have hsφ : φ s ≠ 0 := Set.mem_iInter₂.mp hφU s (Finset.mem_filter.mpr ⟨hs, hsφ₀⟩)
    apply mul_ne_zero hc0 hsφ
    simpa only [hc, map_smul, smul_eq_mul] using hx
  have hle := matrix_rank_le_of_det_eq_zero (leafMatrix T x) hdet
  omega


set_option maxHeartbeats 800000 in
private theorem eval_charpoly_newton (X : Matrix (Fin 4) (Fin 4) ℝ) (t : ℝ) :
    X.charpoly.eval t =
      t ^ 4 - X.trace * t ^ 3 +
      ((X.trace ^ 2 - (X * X).trace) / 2) * t ^ 2 -
      ((X.trace ^ 3 - 3 * X.trace * (X * X).trace + 2 * (X * X * X).trace) / 6) * t +
      X.det := by
  rw [Matrix.eval_charpoly]
  rw [Matrix.det_succ_row_zero, Matrix.det_succ_row_zero]
  simp only [Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.sub_apply,
    Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove, Fin.sum_univ_four]
  norm_num
  ring

private theorem repeated_charpoly_invariants (X : Matrix (Fin 4) (Fin 4) ℝ)
    (α β : ℝ)
    (hchar : X.charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * α) * Polynomial.X + Polynomial.C β) ^ 2) :
    X.trace = 4 * α ∧
    (X.trace ^ 2 - (X * X).trace) / 2 = 4 * α ^ 2 + 2 * β ∧
    (X.trace ^ 3 - 3 * X.trace * (X * X).trace + 2 * (X * X * X).trace) / 6 = 4 * α * β ∧
    X.det = β ^ 2 := by
  have hev (t : ℝ) :
      t ^ 4 - X.trace * t ^ 3 +
        ((X.trace ^ 2 - (X * X).trace) / 2) * t ^ 2 -
        ((X.trace ^ 3 - 3 * X.trace * (X * X).trace + 2 * (X * X * X).trace) / 6) * t +
        X.det = (t ^ 2 - 2 * α * t + β) ^ 2 := by
    rw [← eval_charpoly_newton X t, hchar]
    simp [Polynomial.eval_pow, Polynomial.eval_add, Polynomial.eval_sub,
      Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_C]
  have h0 := hev 0
  have h1 := hev 1
  have hm1 := hev (-1)
  have h2 := hev 2
  have hm2 := hev (-2)
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩


private def determinantQuadric (T : Tensor3 ℝ 4 4 4) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  fun i j => (T i).trace * (T j).trace / 8 - (T i * T j).trace / 4

private theorem er_det_eq_quadric (T : Tensor3 ℝ 4 4 4)
    (hER : IsEverywhereRepeatedNormalized T) (x : Fin 4 → ℝ) :
    (leafMatrix T x).det = (x ⬝ᵥ (determinantQuadric T *ᵥ x)) ^ 2 := by
  let M := leafMatrix T x
  obtain ⟨α, β, hcp⟩ := hER.2 x
  have hcp' : M.charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * (-α / 2)) * Polynomial.X + Polynomial.C β) ^ 2 := by
    rw [hcp]
    congr 1
    apply Polynomial.funext
    intro t
    simp
    ring
  obtain ⟨htr, hsq, _, hdet⟩ := repeated_charpoly_invariants M (-α / 2) β hcp'
  have hβ : β = M.trace ^ 2 / 8 - (M * M).trace / 4 := by
    rw [htr] at hsq ⊢
    nlinarith
  have hQ : M.trace ^ 2 / 8 - (M * M).trace / 4 =
      x ⬝ᵥ (determinantQuadric T *ᵥ x) := by
    simp [M, determinantQuadric, leafMatrix, Matrix.add_mul, Matrix.mul_add,
      Matrix.trace_smul, Matrix.trace_add, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    ring
  exact hdet.trans (congrArg (fun r : ℝ => r ^ 2) (hβ.trans hQ))

private theorem er_of_mul_left (T : Tensor3 ℝ 4 4 4)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T))
    (L : Matrix (Fin 4) (Fin 4) ℝ) (hL : L.det ≠ 0)
    (hER : IsEverywhereRepeatedNormalized (fun k => L * T k)) :
    IsEverywhereRepeatedNormalized T := by
  apply isEverywhereRepeatedNormalized_of_det_eq_sq_quadric T h1
    (determinantQuadric (fun k => L * T k)) L.det⁻¹
  intro x
  apply mul_left_cancel₀ hL
  have hdet := er_det_eq_quadric (fun k => L * T k) hER x
  have hleaf : leafMatrix (fun k => L * T k) x = L * leafMatrix T x := by
    simp [leafMatrix, Matrix.mul_sum]
  rw [hleaf, Matrix.det_mul] at hdet
  rw [hdet, ← mul_assoc, mul_inv_cancel₀ hL, one_mul]

/-- The normalized non-ER Leaf S branch closes using precisely the box handler. -/
public theorem hasRankLe_eight_of_leafS_of_box (T : Tensor3 ℝ 4 4 4)
    (hnn : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T x).det)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T))
    (hner : ¬ IsEverywhereRepeatedNormalized T)
    (hS : Div443.IsLeafSExteriorDoublePoint T)
    (hBox : ∀ U : Tensor3 ℝ 4 4 4,
      (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix U x).det) →
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U) →
      ¬ IsDegenerateSemidefinite U →
      ¬ IsEverywhereRepeatedNormalized U →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox U → HasRankLe U 8) :
    HasRankLe T 8 := by
  rcases semidefinite_leafS_doublePoint_hasRankLe_eight_or_persistent_net T hS with
    h8 | ⟨L, hL, h1U, hnet⟩
  · exact h8
  let U : Tensor3 ℝ 4 4 4 := fun k => L * T k
  have hleaf (x : Fin 4 → ℝ) : leafMatrix U x = L * leafMatrix T x := by
    simp [U, leafMatrix, Matrix.mul_sum]
  obtain ⟨e, he⟩ := (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mp h1U
  have he' : leafMatrix U e = 1 := he
  have hprod : 0 < L.det * (leafMatrix T e).det := by
    rw [← Matrix.det_mul, ← hleaf, he', Matrix.det_one]
    norm_num
  have hLpos : 0 < L.det := pos_of_mul_pos_left hprod (hnn e)
  have hnnU : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix U x).det := by
    intro x
    rw [hleaf, Matrix.det_mul]
    exact mul_nonneg hLpos.le (hnn x)
  have hnerU : ¬ IsEverywhereRepeatedNormalized U :=
    fun hER => hner (er_of_mul_left T h1 L hL hER)
  have h8U : HasRankLe U 8 := by
    by_cases hdeg : IsDegenerateSemidefinite U
    · exact degenerate_semidefinite_hasRankLe_eight U hdeg
    · exact hBox U hnnU h1U hdeg hnerU hnet
  convert hasRankLe_mul_left L⁻¹ h8U using 1
  funext k
  simp [U, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul L (isUnit_iff_ne_zero.mpr hL)]

end DoublePointLeafS
end Maxrank444.Real
