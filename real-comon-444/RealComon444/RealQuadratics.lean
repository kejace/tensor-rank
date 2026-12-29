module

public import RealComon444.Defs
public import Mathlib.Analysis.Matrix.Spectrum

/-!
# Real quadratic decompositions and polar integration

The matrix convention for a square is `squareMat v i j = v i * v j`.
Contractions use tensor entries, so integrating a polar square divides by
`dotProduct v p`, without the factor three used for polynomial derivatives.
-/

@[expose] public section

namespace RealComon444

open TensorRankCore Matrix

/-- The symmetric matrix representing the square of a linear form. -/
def squareMat {n : ℕ} (v : Fin n → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  fun i j => v i * v j

theorem squareMat_isSymm {n : ℕ} (v : Fin n → ℝ) : (squareMat v).IsSymm := by
  ext i j
  exact mul_comm _ _

/-- Spectral expansion before deleting the zero eigenvalues. -/
theorem signed_diagonalization_full {n : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ)
    (hQ : Q.IsSymm) :
    ∃ (c : Fin n → ℝ) (L : Fin n → Fin n → ℝ),
      LinearIndependent ℝ L ∧ Q = ∑ a, c a • squareMat (L a) := by
  have hH : Q.IsHermitian := Matrix.isHermitian_iff_isSymm.mpr hQ
  refine ⟨hH.eigenvalues, fun a => ⇑(hH.eigenvectorBasis a), ?_, ?_⟩
  · exact hH.eigenvectorBasis.toBasis.linearIndependent.map'
      (WithLp.linearEquiv 2 ℝ (Fin n → ℝ)).toLinearMap
      (LinearMap.ker_eq_bot.mpr (WithLp.linearEquiv 2 ℝ (Fin n → ℝ)).injective)
  · conv_lhs => rw [hH.spectral_theorem]
    ext i j
    simp [Matrix.mul_apply, Matrix.diagonal, squareMat,
      Matrix.IsHermitian.eigenvectorUnitary_apply, Matrix.star_apply,
      mul_comm, mul_assoc]

/-- Signed diagonalization with exactly `Q.rank` nonzero, independent squares. -/
theorem signed_diagonalization {n : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ)
    (hQ : Q.IsSymm) :
    ∃ (c : Fin Q.rank → ℝ) (L : Fin Q.rank → Fin n → ℝ),
      LinearIndependent ℝ L ∧ (∀ a, c a ≠ 0) ∧
        Q = ∑ a, c a • squareMat (L a) := by
  classical
  have hH : Q.IsHermitian := Matrix.isHermitian_iff_isSymm.mpr hQ
  let S := {a : Fin n // hH.eigenvalues a ≠ 0}
  let e : Fin Q.rank ≃ S :=
    Fintype.equivOfCardEq (by simpa [S] using hH.rank_eq_card_non_zero_eigs)
  -- Use the spectral family itself so the support agrees with the eigenvalue count.
  have hi : LinearIndependent ℝ (fun a => ⇑(hH.eigenvectorBasis a)) :=
    hH.eigenvectorBasis.toBasis.linearIndependent.map'
      (WithLp.linearEquiv 2 ℝ (Fin n → ℝ)).toLinearMap
      (LinearMap.ker_eq_bot.mpr (WithLp.linearEquiv 2 ℝ (Fin n → ℝ)).injective)
  refine ⟨fun a => hH.eigenvalues (e a),
    fun a => ⇑(hH.eigenvectorBasis (e a)),
    hi.comp _ (Subtype.val_injective.comp e.injective), fun a => (e a).property, ?_⟩
  have hall : Q = ∑ a, hH.eigenvalues a • squareMat ⇑(hH.eigenvectorBasis a) := by
    conv_lhs => rw [hH.spectral_theorem]
    ext i j
    simp [Matrix.mul_apply, Matrix.diagonal, squareMat,
      Matrix.IsHermitian.eigenvectorUnitary_apply, Matrix.star_apply,
      mul_comm, mul_assoc]
  calc
    Q = _ := hall
    _ = _ := ?_
  let f := fun a => hH.eigenvalues a • squareMat ⇑(hH.eigenvectorBasis a)
  have hz : ∑ a : {a // ¬ hH.eigenvalues a ≠ 0}, f a = 0 := by
    apply Finset.sum_eq_zero
    intro a _
    have ha : hH.eigenvalues a = 0 := not_ne_iff.mp a.property
    simp [f, ha]
  have hs := Fintype.sum_subtype_add_sum_subtype (fun a => hH.eigenvalues a ≠ 0) f
  rw [hz, add_zero] at hs
  exact hs.symm.trans (e.sum_comp (fun a : S => f a)).symm

/-- Multiplication by a square matrix evaluates its defining linear form. -/
theorem squareMat_mulVec {n : ℕ} (v p : Fin n → ℝ) :
    (squareMat v).mulVec p = (dotProduct v p) • v := by
  ext i
  simp only [Matrix.mulVec, dotProduct, squareMat, Pi.smul_apply, smul_eq_mul,
    Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro j _
  ring

/-- A rank-two square expansion can be made transverse by an elementary mixing. -/
theorem transverse_pair {n : ℕ} (u v p : Fin n → ℝ) (c d : ℝ)
    (hc : c ≠ 0) (hd : d ≠ 0)
    (hp : dotProduct u p ≠ 0 ∨ dotProduct v p ≠ 0) :
    ∃ (e : Fin 2 → ℝ) (L : Fin 2 → Fin n → ℝ),
      c • squareMat u + d • squareMat v = ∑ a, e a • squareMat (L a) ∧
      ∀ a, dotProduct (L a) p ≠ 0 := by
  classical
  by_cases hboth : dotProduct u p ≠ 0 ∧ dotProduct v p ≠ 0
  · refine ⟨![c, d], ![u, v], by simp [Fin.sum_univ_two], ?_⟩
    intro a
    fin_cases a
    · exact hboth.1
    · exact hboth.2
  obtain ⟨t, ht, hden⟩ : ∃ t : ℝ, t ≠ 0 ∧ d + c * t ^ 2 ≠ 0 := by
    by_cases h : d + c ≠ 0
    · exact ⟨1, one_ne_zero, by simpa using h⟩
    · refine ⟨2, by norm_num, ?_⟩
      intro h₂
      apply hc
      have h₁ : d + c = 0 := not_ne_iff.mp h
      nlinarith
  refine ⟨![c * d / (d + c * t ^ 2), 1 / (d + c * t ^ 2)],
    ![u + t • v, (c * t) • u - d • v], ?_, ?_⟩
  · ext i j
    simp only [Fin.sum_univ_two, Matrix.sum_apply, Matrix.add_apply,
      Matrix.smul_apply, smul_eq_mul, squareMat, Matrix.cons_val_zero,
      Matrix.cons_val_one, Pi.add_apply, Pi.smul_apply, Pi.sub_apply]
    field_simp [hden]
    ring
  · have hu : dotProduct u p = 0 ∨ dotProduct v p = 0 := by tauto
    intro a
    fin_cases a
    all_goals
      rcases hu with hu | hv
      · have hv : dotProduct v p ≠ 0 := hp.resolve_left (not_ne_iff.mpr hu)
        simp [hu, hd, ht, hv]
      · have hu : dotProduct u p ≠ 0 := hp.resolve_right (not_ne_iff.mpr hv)
        simp [hv, hc, ht, hu]

/-- Transverse diagonalization for ranks at most two, with exactly the rank many terms. -/
theorem transverse_polar_diag {n h : ℕ} (Q : Matrix (Fin n) (Fin n) ℝ)
    (hQ : Q.IsSymm) (hrank : Q.rank = h) (hh : h ≤ 2)
    (p : Fin n → ℝ) (hp : Q.mulVec p ≠ 0) :
    ∃ (c : Fin h → ℝ) (L : Fin h → Fin n → ℝ),
      Q = ∑ a, c a • squareMat (L a) ∧ ∀ a, dotProduct (L a) p ≠ 0 := by
  classical
  have hd : ∃ (c : Fin h → ℝ) (L : Fin h → Fin n → ℝ),
      LinearIndependent ℝ L ∧ (∀ a, c a ≠ 0) ∧
        Q = ∑ a, c a • squareMat (L a) := by
    rw [← hrank]
    exact signed_diagonalization Q hQ
  obtain ⟨c, L, _, hc, hdiag⟩ := hd
  have hs : ∃ a, dotProduct (L a) p ≠ 0 := by
    by_contra hn
    push Not at hn
    apply hp
    rw [hdiag, Matrix.sum_mulVec]
    simp_rw [Matrix.smul_mulVec, squareMat_mulVec, hn, zero_smul, smul_zero]
    simp
  interval_cases h
  · obtain ⟨a, _⟩ := hs
    exact Fin.elim0 a
  · refine ⟨c, L, hdiag, ?_⟩
    obtain ⟨a, ha⟩ := hs
    intro b
    have hab : a = b := Subsingleton.elim _ _
    simpa only [hab] using ha
  · have hab : dotProduct (L 0) p ≠ 0 ∨ dotProduct (L 1) p ≠ 0 := by
      obtain ⟨a, ha⟩ := hs
      fin_cases a
      · exact Or.inl ha
      · exact Or.inr ha
    obtain ⟨e, M, hM, htrans⟩ := transverse_pair (L 0) (L 1) p (c 0) (c 1)
      (hc 0) (hc 1) hab
    refine ⟨e, M, ?_, htrans⟩
    exact hdiag.trans (by simpa only [Fin.sum_univ_two] using hM)

/-- Contracting a cube gives a square multiplied by evaluation at the direction. -/
theorem contractionMat_symCube {n : ℕ} (v p : Fin n → ℝ) :
    contractionMat (symCube v) p = (dotProduct v p) • squareMat v := by
  ext i j
  simp only [contractionMat, symCube, rankOne, Matrix.of_apply, squareMat,
    Matrix.smul_apply, smul_eq_mul, dotProduct, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro k _
  ring

/-- Contraction respects tensor subtraction. -/
theorem contractionMat_sub {n : ℕ} (T U : Tensor3 ℝ n n n) (p : Fin n → ℝ) :
    contractionMat (T - U) p = contractionMat T p - contractionMat U p := by
  ext i j
  simp [contractionMat, mul_sub, Finset.sum_sub_distrib]

/-- Contraction respects scalar multiplication. -/
theorem contractionMat_smul {n : ℕ} (c : ℝ) (T : Tensor3 ℝ n n n)
    (p : Fin n → ℝ) : contractionMat (c • T) p = c • contractionMat T p := by
  ext i j
  simp only [contractionMat, Matrix.of_apply, Pi.smul_apply, Matrix.smul_apply,
    smul_eq_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  ring

/-- Contraction commutes with a finite sum of tensors. -/
theorem contractionMat_sum {n h : ℕ} (T : Fin h → Tensor3 ℝ n n n)
    (p : Fin n → ℝ) : contractionMat (∑ a, T a) p = ∑ a, contractionMat (T a) p := by
  ext i j
  simp only [contractionMat, Matrix.of_apply, Finset.sum_apply, Matrix.sum_apply,
    Finset.mul_sum]
  exact Finset.sum_comm

/-- A weighted sum of cubes has symmetric rank at most its number of summands. -/
theorem hasSymRankLe_sum_weighted_cubes {n h : ℕ} (c : Fin h → ℝ)
    (L : Fin h → Fin n → ℝ) : HasSymRankLe (∑ a, c a • symCube (L a)) h := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨c, L, ?_⟩
  intro k i j
  simp [symCube, rankOne, Finset.sum_apply, Matrix.sum_apply]

/-- Finite sums of weighted cubes are symmetric tensors. -/
theorem isSymmetric_sum_weighted_cubes {n h : ℕ} (c : Fin h → ℝ)
    (L : Fin h → Fin n → ℝ) : IsSymmetric (∑ a, c a • symCube (L a)) :=
  hasSymRankLe_imp_isSymmetric (hasSymRankLe_sum_weighted_cubes c L)

/-- Integrating a transverse square expansion kills the prescribed contraction.

The tensor subtracted here has at most `h` real cubes. This statement makes the
residual and its vanishing contraction explicit, independently of coordinates.
-/
theorem exists_zero_contraction_residual {n h : ℕ} (T : Tensor3 ℝ n n n)
    (hT : IsSymmetric T) (p : Fin n → ℝ) (c : Fin h → ℝ)
    (L : Fin h → Fin n → ℝ)
    (hQ : contractionMat T p = ∑ a, c a • squareMat (L a))
    (hL : ∀ a, dotProduct (L a) p ≠ 0) :
    ∃ U : Tensor3 ℝ n n n, HasSymRankLe U h ∧ IsSymmetric (T - U) ∧
      contractionMat (T - U) p = 0 := by
  let d := fun a => c a / dotProduct (L a) p
  refine ⟨∑ a, d a • symCube (L a), hasSymRankLe_sum_weighted_cubes d L,
    isSymmetric_sub hT (isSymmetric_sum_weighted_cubes d L), ?_⟩
  rw [contractionMat_sub, contractionMat_sum]
  simp_rw [contractionMat_smul, contractionMat_symCube, smul_smul]
  have hd : ∀ a, d a * dotProduct (L a) p = c a := by
    intro a
    exact div_mul_cancel₀ _ (hL a)
  simp_rw [hd]
  rw [hQ, sub_self]

/-- Inclusion of the hyperplane annihilating `p`, using a nonzero pivot coordinate. -/
noncomputable def polarDropMatrix {n : ℕ} (p : Fin (n + 1) → ℝ) (q : Fin (n + 1)) :
    Matrix (Fin (n + 1)) (Fin n) ℝ :=
  fun i a => if i = q then -p (q.succAbove a) / p q
    else if i = q.succAbove a then 1 else 0

/-- A vector annihilated by `p` is reconstructed from its coordinates off the pivot. -/
theorem polarDropMatrix_reconstruct {n : ℕ} (p f : Fin (n + 1) → ℝ)
    (q : Fin (n + 1)) (hp : p q ≠ 0) (hf : ∑ i, p i * f i = 0)
    (i : Fin (n + 1)) :
    f i = ∑ a, polarDropMatrix p q i a * f (q.succAbove a) := by
  refine q.succAboveCases ?_ (fun a => ?_) i
  · simp only [polarDropMatrix, ite_true]
    simp_rw [div_mul_eq_mul_div, neg_mul]
    rw [← Finset.sum_div, Finset.sum_neg_distrib]
    apply (eq_div_iff hp).mpr
    rw [Fin.sum_univ_succAbove _ q] at hf
    linarith
  · simp [polarDropMatrix, Fin.succAbove_ne]

/-- A symmetric tensor with a zero contraction comes from one fewer variable. -/
theorem exists_symAction_of_zero_contraction {n : ℕ}
    (T : Tensor3 ℝ (n + 1) (n + 1) (n + 1)) (hT : IsSymmetric T)
    (p : Fin (n + 1) → ℝ) (hp : p ≠ 0) (hz : contractionMat T p = 0) :
    ∃ (A : Matrix (Fin (n + 1)) (Fin n) ℝ) (S : Tensor3 ℝ n n n),
      IsSymmetric S ∧ T = symAction A S := by
  classical
  obtain ⟨q, hq⟩ : ∃ q, p q ≠ 0 := Function.ne_iff.mp hp
  let A := polarDropMatrix p q
  let S : Tensor3 ℝ n n n := fun k i j => T (q.succAbove k) (q.succAbove i) (q.succAbove j)
  have rec₀ : ∀ k i j, T k i j = ∑ a, A k a * T (q.succAbove a) i j := by
    intro k i j
    apply polarDropMatrix_reconstruct p (fun k => T k i j) q hq
    exact congrFun (congrFun hz i) j
  have rec₁ : ∀ k i j, T k i j = ∑ a, A i a * T k (q.succAbove a) j := by
    intro k i j
    calc
      T k i j = T i k j := hT.swap01 _ _ _
      _ = _ := rec₀ i k j
      _ = _ := Finset.sum_congr rfl (fun _ _ => by rw [hT.swap01])
  have rec₂ : ∀ k i j, T k i j = ∑ a, A j a * T k i (q.succAbove a) := by
    intro k i j
    calc
      T k i j = T j i k := hT.swap02 _ _ _
      _ = _ := rec₀ j i k
      _ = _ := Finset.sum_congr rfl (fun _ _ => by rw [hT.swap02])
  refine ⟨A, S, ⟨fun _ _ _ => hT.swap12 _ _ _, fun _ _ _ => hT.swap01 _ _ _⟩, ?_⟩
  funext k i j
  change T k i j = ∑ c, ∑ a, ∑ b,
    A i a * A j b * A k c * T (q.succAbove c) (q.succAbove a) (q.succAbove b)
  calc
    T k i j = _ := rec₀ k i j
    _ = _ := by
      apply Finset.sum_congr rfl
      intro c _
      rw [rec₁ (q.succAbove c) i j, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro a _
      rw [rec₂ (q.succAbove c) (q.succAbove a) j, Finset.mul_sum, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro b _
      ring

/-- A zero contraction in a nonzero direction lowers the number of variables. -/
theorem hasSymRankLe_of_zero_contraction {n r : ℕ}
    (hm : MaxSymRankLe ℝ n r) (T : Tensor3 ℝ (n + 1) (n + 1) (n + 1))
    (hT : IsSymmetric T) (p : Fin (n + 1) → ℝ) (hp : p ≠ 0)
    (hz : contractionMat T p = 0) : HasSymRankLe T r := by
  obtain ⟨A, S, hS, hAS⟩ := exists_symAction_of_zero_contraction T hT p hp hz
  rw [hAS]
  exact hasSymRankLe_symAction A (hm S hS)

/-- A transverse polar of rank at most two costs at most two additional real cubes. -/
theorem hasSymRankLe_of_transverse_polar {n r : ℕ}
    (hm : MaxSymRankLe ℝ n r) (T : Tensor3 ℝ (n + 1) (n + 1) (n + 1))
    (hT : IsSymmetric T) (p : Fin (n + 1) → ℝ) (hp : p ≠ 0)
    (hr : (contractionMat T p).rank ≤ 2)
    (htrans : (contractionMat T p).mulVec p ≠ 0) : HasSymRankLe T (r + 2) := by
  have hQ : (contractionMat T p).IsSymm := by
    ext i j
    simp only [Matrix.transpose_apply, contractionMat, Matrix.of_apply]
    apply Finset.sum_congr rfl
    intro k _
    rw [hT.swap12]
  obtain ⟨c, L, hdiag, hL⟩ := transverse_polar_diag (contractionMat T p) hQ rfl hr p htrans
  obtain ⟨U, hU, hres, hz⟩ := exists_zero_contraction_residual T hT p c L hdiag hL
  have hsmall := hasSymRankLe_of_zero_contraction hm (T - U) hres p hp hz
  have hsum := hasSymRankLe_add hsmall (hasSymRankLe_mono hU hr)
  simpa only [sub_add_cancel] using hsum

end RealComon444
