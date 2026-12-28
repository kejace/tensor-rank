module

public import Maxrank444.Real.FourSliceRealAbsorptionFinal
public import Maxrank444.Real.RealC3ToRank8Bridge

/-!
# Null witnesses: elementary prerequisites for real absorption

This module proves prerequisites of R27 §7.1: nonvanishing and cyclicity
from strict negativity, independence of the moment normals, the scalar
three-root criterion, four-root extraction from five signs, real eigenvector
extraction, and ambient continuity of the general recurrence coefficient.

The universal null-witness-to-absorption implication is not proved here.
The remaining formal obligations are the null-cone perturbation with negative
first moment and positive quadratic discriminant; the feedback determinant
identity and its large-parameter endpoint signs; the residual asymptotic limit
and boundary characteristic-polynomial factorization; and the simultaneous
kernel perturbation giving cyclicity, normalization, and a transverse frame.
The rank theorem `hasRankLe_eight_of_simpleRoot_null_eta_neg` is not declared.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.FourSlice
open Matrix Polynomial

/-- The real quadratic moment used by the null-curve construction. -/
def nullMoment (Ω M : SliceMatrix) (v : SliceVector) (j : ℕ) : ℝ :=
  v ⬝ᵥ (Ω *ᵥ ((M ^ j) *ᵥ v))

/-- The residual coefficient is zero at the zero adaptive vector. -/
public theorem null_eta_zero_adaptive (M Ω A : SliceMatrix) (v : SliceVector) :
    realC3Eta M Ω A v 0 = 0 := by
  have hz : realC3R M Ω v 0 = 0 := by
    ext i j
    fin_cases j <;> simp [realC3R]
  simp [realC3Eta, realC3Leading, hz]


/-- A negative coefficient forces the adaptive vector to be nonzero. -/
public theorem null_eta_neg_adaptive_ne_zero (M Ω A : SliceMatrix)
    (v x : SliceVector) (hη : realC3Eta M Ω A v x < 0) : x ≠ 0 := by
  rintro rfl
  simp [null_eta_zero_adaptive] at hη


/-- Singular inverse conventions do not supply spurious negative witnesses:
strict negativity already forces the original Krylov matrix to be invertible. -/
public theorem null_eta_neg_cyclic (M Ω A : SliceMatrix)
    (v x : SliceVector) (hη : realC3Eta M Ω A v x < 0) :
    (Div443.realKrylov M v).det ≠ 0 := by
  intro hz
  have hi : (Div443.realKrylov M v)⁻¹ = 0 :=
    Matrix.nonsing_inv_apply_not_isUnit _ (by simp [hz])
  have he : realC3Eta M Ω A v x = 0 := by
    simp [realC3Eta, realC3Leading, hi]
  linarith


/-- Consequently the null witness itself is nonzero. -/
public theorem null_eta_neg_vector_ne_zero (M Ω A : SliceMatrix)
    (v x : SliceVector) (hη : realC3Eta M Ω A v x < 0) : v ≠ 0 := by
  intro hv
  apply null_eta_neg_cyclic M Ω A v x hη
  exact Matrix.det_eq_zero_of_column_eq_zero 0 (by simp [Div443.realKrylov, hv])


/-- A nonzero vector cannot be a real eigenvector of a matrix with no
real spectrum. -/
public theorem null_no_real_eigenvector (M : SliceMatrix)
    (hM : ∀ r : ℝ, (M - r • 1).det ≠ 0)
    (v : SliceVector) (hv : v ≠ 0) (r : ℝ) : M *ᵥ v ≠ r • v := by
  intro he
  apply hv
  apply Matrix.mulVec_injective_of_det_ne_zero (hM r)
  simp [Matrix.sub_mulVec, Matrix.smul_mulVec, he]


/-- The two moment normals are independent at every nonzero vector when
the symmetrizer is nonsingular and the matrix has no real eigenvalues.
For a self-adjoint matrix these are the gradients, up to the common factor two. -/
public theorem null_moment_normals_independent (Ω M : SliceMatrix)
    (hΩ : Ω.det ≠ 0) (hM : ∀ r : ℝ, (M - r • 1).det ≠ 0)
    (v : SliceVector) (hv : v ≠ 0) (a b : ℝ)
    (h : a • (Ω *ᵥ v) + b • (Ω *ᵥ (M *ᵥ v)) = 0) : a = 0 ∧ b = 0 := by
  have he : a • v + b • (M *ᵥ v) = 0 :=
    Matrix.mulVec_injective_of_det_ne_zero hΩ
      (by simpa [Matrix.mulVec_add, Matrix.mulVec_smul] using h)
  have hb : b = 0 := by
    by_contra hb
    have hm : b • (M *ᵥ v) = (-a) • v := by
      rw [neg_smul]
      exact eq_neg_of_add_eq_zero_right he
    apply null_no_real_eigenvector M hM v hv (-a / b)
    calc
      M *ᵥ v = b⁻¹ • (b • (M *ᵥ v)) := by
        rw [smul_smul, inv_mul_cancel₀ hb, one_smul]
      _ = (-a / b) • v := by
        rw [hm, smul_smul]
        congr 1
        ring
  have ha : a = 0 := (smul_eq_zero.mp (by simpa [hb] using he)).resolve_right hv
  exact ⟨ha, hb⟩


/-- The scalar real-root step at the adaptive boundary point. Negativity
of the quadratic constant term gives a root on each side of zero. -/
public theorem null_negative_eta_cubic_roots (τ η : ℝ) (hη : η < 0) :
    ∃ rneg rpos : ℝ, rneg < 0 ∧ 0 < rpos ∧
      (X * (X ^ 2 - C τ * X + C η) : Polynomial ℝ) =
        (X - C rneg) * (X - C (0 : ℝ)) * (X - C rpos) := by
  let d := Real.sqrt (τ ^ 2 - 4 * η)
  have hdisc : 0 < τ ^ 2 - 4 * η := by nlinarith [sq_nonneg τ]
  have hd : d ^ 2 = τ ^ 2 - 4 * η := Real.sq_sqrt hdisc.le
  have hdpos : 0 < d := Real.sqrt_pos.mpr hdisc
  have hm : (τ - d) / 2 < 0 := by nlinarith
  have hp : 0 < (τ + d) / 2 := by nlinarith
  have he : ((τ - d) / 2) * ((τ + d) / 2) = η := by nlinarith
  refine ⟨(τ - d) / 2, (τ + d) / 2, hm, hp, ?_⟩
  have ht : (τ - d) / 2 + (τ + d) / 2 = τ := by ring
  calc
    X * (X ^ 2 - C τ * X + C η) =
        X * (X ^ 2 - C ((τ - d) / 2 + (τ + d) / 2) * X +
          C (((τ - d) / 2) * ((τ + d) / 2))) := by rw [ht, he]
    _ = _ := by rw [map_add, map_mul, map_zero]; ring


/-- Opposite endpoint signs give a strictly interior real root. -/
private theorem null_root_between (p : Polynomial ℝ) (a b : ℝ) (hab : a < b)
    (hs : (p.eval a < 0 ∧ 0 < p.eval b) ∨
      (p.eval b < 0 ∧ 0 < p.eval a)) :
    ∃ r, a < r ∧ r < b ∧ p.eval r = 0 := by
  have hex : ∃ r ∈ Set.Icc a b, p.eval r = 0 := by
    rcases hs with hs | hs
    · exact intermediate_value_Icc hab.le p.continuous.continuousOn ⟨hs.1.le, hs.2.le⟩
    · exact intermediate_value_Icc' hab.le p.continuous.continuousOn ⟨hs.1.le, hs.2.le⟩
  obtain ⟨r, hr, he⟩ := hex
  have hleft : a ≠ r := by
    intro h
    rw [← h] at he
    rcases hs with hs | hs <;> linarith
  have hright : r ≠ b := by
    intro h
    rw [h] at he
    rcases hs with hs | hs <;> linarith
  exact ⟨r, lt_of_le_of_ne hr.1 hleft, lt_of_le_of_ne hr.2 hright, he⟩

/-- Four consecutive sign changes give four strictly ordered real roots.
This is the IVT part of the large-feedback construction; establishing the
five endpoint signs from a null witness is a separate obligation. -/
public theorem null_four_roots_of_five_signs (p : Polynomial ℝ)
    (c : Fin 5 → ℝ) (hc : StrictMono c)
    (hs : ∀ i : Fin 4,
      (p.eval (c i.castSucc) < 0 ∧ 0 < p.eval (c i.succ)) ∨
      (p.eval (c i.succ) < 0 ∧ 0 < p.eval (c i.castSucc))) :
    ∃ r : Fin 4 → ℝ, StrictMono r ∧
      ∀ i, c i.castSucc < r i ∧ r i < c i.succ ∧ p.eval (r i) = 0 := by
  have hab (i : Fin 4) : c i.castSucc < c i.succ :=
    hc (by change i.val < i.val + 1; omega)
  choose r hr using fun i => null_root_between p _ _ (hab i) (hs i)
  refine ⟨r, ?_, hr⟩
  intro i j hij
  have hle : c i.succ ≤ c j.castSucc :=
    hc.monotone (by change i.val + 1 ≤ j.val; exact hij)
  exact lt_trans (hr i).2.1 (lt_of_le_of_lt hle (hr j).1)


/-- Real characteristic roots have actual nonzero real eigenvectors. -/
public theorem null_real_eigenvectors_of_charpoly_roots (F : SliceMatrix)
    (μ : SliceVector) (hμ : ∀ i, F.charpoly.eval (μ i) = 0) :
    ∃ v : Fin 4 → SliceVector, (∀ i, F *ᵥ v i = μ i • v i) ∧
      ∀ i, v i ≠ 0 := by
  have he (i : Fin 4) : Module.End.HasEigenvalue F.toLin' (μ i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin']
    exact hμ i
  choose v hv using fun i => (he i).exists_hasEigenvector
  exact ⟨v, fun i => (hv i).apply_eq_smul, fun i => (hv i).2⟩


/-- Once the five characteristic-polynomial signs have been established,
all eigenvalue and eigenvector data required by the final absorption theorem
are obtained over the real field. -/
public theorem null_feedback_spectral_data_of_five_signs (F : SliceMatrix)
    (c : Fin 5 → ℝ) (hc : StrictMono c)
    (hs : ∀ i : Fin 4,
      (F.charpoly.eval (c i.castSucc) < 0 ∧ 0 < F.charpoly.eval (c i.succ)) ∨
      (F.charpoly.eval (c i.succ) < 0 ∧ 0 < F.charpoly.eval (c i.castSucc))) :
    ∃ (μ : SliceVector) (v : Fin 4 → SliceVector),
      StrictMono μ ∧ (∀ i, F *ᵥ v i = μ i • v i) ∧ ∀ i, v i ≠ 0 := by
  obtain ⟨μ, hmono, hroot⟩ := null_four_roots_of_five_signs F.charpoly c hc hs
  obtain ⟨v, hv, hv0⟩ := null_real_eigenvectors_of_charpoly_roots F μ
    (fun i => (hroot i).2.2)
  exact ⟨μ, v, hmono, hv, hv0⟩


/-- The general recurrence coefficient is continuous at cyclic vectors,
including away from the two null-moment equations. The adaptive vector may
be any fixed linear function of the witness. -/
public theorem null_eta_continuousAt (M Ω A B : SliceMatrix) (v : SliceVector)
    (hc : (Div443.realKrylov M v).det ≠ 0) :
    ContinuousAt (fun y : SliceVector => realC3Eta M Ω A y (B *ᵥ y)) v := by
  have hk : Continuous (fun y : SliceVector => Div443.realKrylov M y) := by
    unfold Div443.realKrylov
    fun_prop
  have hi : ContinuousAt (fun y : SliceVector => (Div443.realKrylov M y)⁻¹) v :=
    (continuousAt_matrix_inv _
      (by simpa only [Ring.inverse_eq_inv'] using continuousAt_inv₀ hc)).comp
      hk.continuousAt
  have hz : ContinuousAt (fun y : SliceVector =>
      realC3Leading M Ω A y (B *ᵥ y)) v := by
    unfold realC3Leading realC3R
    fun_prop
  unfold realC3Eta
  fun_prop


/-- Strict negativity survives a small ambient perturbation; cyclicity
needed for inverse continuity follows from negativity itself. -/
public theorem null_eta_neg_eventually (M Ω A B : SliceMatrix) (v : SliceVector)
    (hη : realC3Eta M Ω A v (B *ᵥ v) < 0) :
    ∀ᶠ y in nhds v, realC3Eta M Ω A y (B *ᵥ y) < 0 := by
  exact (null_eta_continuousAt M Ω A B v
    (null_eta_neg_cyclic M Ω A v (B *ᵥ v) hη)).eventually (gt_mem_nhds hη)


end Maxrank444.Real.FourSlice
