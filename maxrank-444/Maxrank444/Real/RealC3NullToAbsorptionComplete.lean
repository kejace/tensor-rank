module

public import Maxrank444.Real.RealC3NullToAbsorptionSealed
import Mathlib.LinearAlgebra.Dimension.Finrank

/-!
# Universal real C3 null-witness to rank-8 absorption theorem

Closes the analytic bridge from any cyclic null-cone C3 witness with negative
leading invariant (`realC3Eta < 0`) and transverse 2-dimensional skew kernel
to the full real four-slice feedback absorption theorem
(`fourSlice_real_absorption_hasRankLe_eight`), with no assumption on the second
null moment `μ₂`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.FourSlice
open Matrix Polynomial Filter
open scoped Topology
set_option maxHeartbeats 1600000

/-! ### Part 1: Elementary matrix, polynomial, and scaling helpers -/

private theorem selfadjoint_pow_transpose (Ω M : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (hself : M.transpose * Ω = Ω * M) (n : ℕ) :
    (Ω * M ^ n).transpose = Ω * M ^ n := by
  induction n with
  | zero => simpa using hΩ
  | succ n ih =>
    rw [pow_succ, ← Matrix.mul_assoc, Matrix.transpose_mul, ih,
      ← Matrix.mul_assoc, hself, Matrix.mul_assoc, ← pow_succ', pow_succ, Matrix.mul_assoc]

private theorem pair_symm (Q : SliceMatrix) (hQ : Q.transpose = Q)
    (x y : SliceVector) : x ⬝ᵥ (Q *ᵥ y) = y ⬝ᵥ (Q *ᵥ x) := by
  simpa only [hQ] using (Matrix.dotProduct_transpose_mulVec Q x y)

private theorem skew_self_zero (Q : SliceMatrix) (hQ : Q.transpose = -Q)
    (x : SliceVector) : x ⬝ᵥ (Q *ᵥ x) = 0 := by
  have h := Matrix.dotProduct_transpose_mulVec Q x x
  rw [hQ, Matrix.neg_mulVec, dotProduct_neg] at h
  linarith

private theorem skew_swap (Q : SliceMatrix) (hQ : Q.transpose = -Q)
    (x y : SliceVector) : x ⬝ᵥ (Q *ᵥ y) = -(y ⬝ᵥ (Q *ᵥ x)) := by
  have h := Matrix.dotProduct_transpose_mulVec Q x y
  rw [hQ, Matrix.neg_mulVec, dotProduct_neg] at h
  linarith

private theorem skew_form_transpose (Ω C : SliceMatrix) (hΩ : Ω.transpose = Ω) :
    (Ω * C - C.transpose * Ω).transpose = -(Ω * C - C.transpose * Ω) := by
  rw [Matrix.transpose_sub, Matrix.transpose_mul, Matrix.transpose_mul,
    Matrix.transpose_transpose, hΩ]
  abel

private theorem quadratic_expand4 (Q : SliceMatrix) (hQ : Q.transpose = Q)
    (v₀ d₁ d₃ d₂ : SliceVector) (a b c : ℝ) :
    (v₀ + a • d₁ + b • d₃ + c • d₂) ⬝ᵥ (Q *ᵥ (v₀ + a • d₁ + b • d₃ + c • d₂)) =
      v₀ ⬝ᵥ (Q *ᵥ v₀) +
      2 * a * (v₀ ⬝ᵥ (Q *ᵥ d₁)) + 2 * b * (v₀ ⬝ᵥ (Q *ᵥ d₃)) + 2 * c * (v₀ ⬝ᵥ (Q *ᵥ d₂)) +
      a ^ 2 * (d₁ ⬝ᵥ (Q *ᵥ d₁)) + 2 * a * b * (d₁ ⬝ᵥ (Q *ᵥ d₃)) + b ^ 2 * (d₃ ⬝ᵥ (Q *ᵥ d₃)) +
      2 * c * (a * (d₁ ⬝ᵥ (Q *ᵥ d₂)) + b * (d₃ ⬝ᵥ (Q *ᵥ d₂))) +
      c ^ 2 * (d₂ ⬝ᵥ (Q *ᵥ d₂)) := by
  simp only [Matrix.mulVec_add, Matrix.mulVec_smul, add_dotProduct,
    smul_dotProduct, dotProduct_add, dotProduct_smul, smul_eq_mul]
  rw [pair_symm Q hQ d₁ v₀, pair_symm Q hQ d₃ v₀, pair_symm Q hQ d₂ v₀,
    pair_symm Q hQ d₃ d₁, pair_symm Q hQ d₂ d₁, pair_symm Q hQ d₂ d₃]
  ring

/-- `realC3R` is homogeneous of degree 1 in its second vector argument. -/
public theorem realC3R_smul_right (M Ω : SliceMatrix) (w x : SliceVector) (c : ℝ) :
    realC3R M Ω w (c • x) = c • realC3R M Ω w x := by
  ext i j
  change realC3R M Ω w (c • x) i j = c * realC3R M Ω w x i j
  fin_cases j <;>
    simp [realC3R, Matrix.mulVec_smul, dotProduct_smul, smul_eq_mul] <;> ring


/-- `realC3Eta` scales quadratically in the adaptive vector argument. -/
public theorem realC3Eta_smul_right (M Ω A : SliceMatrix) (w x : SliceVector) (c : ℝ) :
    realC3Eta M Ω A w (c • x) = c ^ 2 * realC3Eta M Ω A w x := by
  have hL : realC3Leading M Ω A w (c • x) = c • realC3Leading M Ω A w x := by
    unfold realC3Leading
    rw [Matrix.mulVec_smul, realC3R_smul_right, realC3R_smul_right,
      Matrix.smul_mul, Matrix.smul_mul, Matrix.smul_mul, smul_sub]
  unfold realC3Eta
  dsimp only
  rw [hL, Matrix.trace_smul, Matrix.smul_mul, Matrix.mul_smul, Matrix.trace_smul,
    Matrix.trace_smul, smul_eq_mul, smul_eq_mul, smul_eq_mul]
  ring


private theorem krylovOperator_smul_right (F : SliceMatrix) (u y : SliceVector) (c : ℝ) :
    Div443.krylovOperator F u (c • y) = c • Div443.krylovOperator F u y := by
  simp [Div443.krylovOperator, Matrix.mulVec_smul, Finset.smul_sum, smul_smul]

private theorem charpoly_coeff_zero_of_kernel (T : SliceMatrix) (y : SliceVector)
    (hy : y ≠ 0) (hTy : T *ᵥ y = 0) : T.charpoly.coeff 0 = 0 := by
  have hdet : T.det = 0 := by
    by_contra h
    exact hy (Matrix.mulVec_injective_of_det_ne_zero h (by simpa using hTy))
  have hev : T.charpoly.eval 0 = 0 := by
    rw [Matrix.eval_charpoly]
    have hs : Matrix.scalar (Fin 4) (0 : ℝ) - T = -T := by
      ext i j; simp [Matrix.scalar_apply]
    rw [hs, Matrix.det_neg, hdet, mul_zero]
  rw [Polynomial.coeff_zero_eq_eval_zero]
  exact hev

private theorem charpoly_eq_X_mul_div (T : SliceMatrix) (h0 : T.charpoly.coeff 0 = 0) :
    T.charpoly = X * (T.charpoly / X) := by
  have hdvd : (X : Polynomial ℝ) ∣ T.charpoly := Polynomial.X_dvd_iff.mpr h0
  exact (EuclideanDomain.mul_div_cancel' Polynomial.X_ne_zero hdvd).symm

private theorem charpoly_div_X_monic_deg3 (T : SliceMatrix) (h0 : T.charpoly.coeff 0 = 0) :
    (T.charpoly / X).Monic ∧ (T.charpoly / X).natDegree = 3 := by
  have hmul := charpoly_eq_X_mul_div T h0
  have hmon : T.charpoly.Monic := Matrix.charpoly_monic T
  have hdeg : T.charpoly.natDegree = 4 := by simp
  have hqne : T.charpoly / X ≠ 0 := by
    intro h
    rw [h, mul_zero] at hmul
    exact hmon.ne_zero hmul
  have hqdeg : (T.charpoly / X).natDegree = 3 := by
    have := congrArg Polynomial.natDegree hmul
    rw [hdeg, Polynomial.natDegree_mul Polynomial.X_ne_zero hqne,
      Polynomial.natDegree_X] at this
    omega
  have hqmon : (T.charpoly / X).Monic := by
    have := congrArg Polynomial.leadingCoeff hmul
    rw [hmon.leadingCoeff, Polynomial.leadingCoeff_mul, Polynomial.leadingCoeff_X,
      one_mul] at this
    exact this.symm
  exact ⟨hqmon, hqdeg⟩

private theorem charpoly_div_X_eval (T : SliceMatrix) (h0 : T.charpoly.coeff 0 = 0)
    (z : ℝ) (hz : z ≠ 0) :
    (T.charpoly / X).eval z = (Matrix.scalar (Fin 4) z - T).det / z := by
  have hmul := congrArg (fun p : Polynomial ℝ => p.eval z) (charpoly_eq_X_mul_div T h0)
  simp only [Polynomial.eval_mul, Polynomial.eval_X, Matrix.eval_charpoly] at hmul
  exact (eq_div_iff hz).mpr (by linarith)

private theorem monic_cubic_eq_prod_of_three_roots (q : Polynomial ℝ)
    (hmon : q.Monic) (hdeg : q.natDegree = 3)
    (r₀ r₁ r₂ : ℝ) (h01 : r₀ < r₁) (h12 : r₁ < r₂)
    (hr₀ : q.eval r₀ = 0) (hr₁ : q.eval r₁ = 0) (hr₂ : q.eval r₂ = 0) :
    q = (X - C r₀) * (X - C r₁) * (X - C r₂) := by
  have hdvd₀ : X - C r₀ ∣ q := Polynomial.dvd_iff_isRoot.mpr hr₀
  obtain ⟨q₁, hq₁⟩ := hdvd₀
  have hq₁_ne : q₁ ≠ 0 := by
    intro h; rw [h, mul_zero] at hq₁; exact hmon.ne_zero hq₁
  have hq₁_mon : q₁.Monic := by
    have := congrArg Polynomial.leadingCoeff hq₁
    rw [hmon.leadingCoeff, Polynomial.leadingCoeff_mul,
      (Polynomial.monic_X_sub_C r₀).leadingCoeff, one_mul] at this
    exact this.symm
  have hq₁_deg : q₁.natDegree = 2 := by
    have := congrArg Polynomial.natDegree hq₁
    rw [hdeg, Polynomial.natDegree_mul (Polynomial.monic_X_sub_C r₀).ne_zero hq₁_ne,
      Polynomial.natDegree_X_sub_C] at this
    omega
  have hr₁' : q₁.eval r₁ = 0 := by
    have := congrArg (fun p => p.eval r₁) hq₁
    simp only [hr₁, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (sub_ne_zero.mpr h01.ne')
  have hr₂' : q₁.eval r₂ = 0 := by
    have := congrArg (fun p => p.eval r₂) hq₁
    simp only [hr₂, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (sub_ne_zero.mpr (lt_trans h01 h12).ne')
  obtain ⟨q₂, hq₂⟩ := Polynomial.dvd_iff_isRoot.mpr hr₁'
  have hq₂_ne : q₂ ≠ 0 := by
    intro h; rw [h, mul_zero] at hq₂; exact hq₁_mon.ne_zero hq₂
  have hq₂_mon : q₂.Monic := by
    have := congrArg Polynomial.leadingCoeff hq₂
    rw [hq₁_mon.leadingCoeff, Polynomial.leadingCoeff_mul,
      (Polynomial.monic_X_sub_C r₁).leadingCoeff, one_mul] at this
    exact this.symm
  have hq₂_deg : q₂.natDegree = 1 := by
    have := congrArg Polynomial.natDegree hq₂
    rw [hq₁_deg, Polynomial.natDegree_mul (Polynomial.monic_X_sub_C r₁).ne_zero hq₂_ne,
      Polynomial.natDegree_X_sub_C] at this
    omega
  have hr₂'' : q₂.eval r₂ = 0 := by
    have := congrArg (fun p => p.eval r₂) hq₂
    simp only [hr₂', Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X,
      Polynomial.eval_C] at this
    exact (mul_eq_zero.mp this.symm).resolve_left (sub_ne_zero.mpr h12.ne')
  obtain ⟨q₃, hq₃⟩ := Polynomial.dvd_iff_isRoot.mpr hr₂''
  have hq₃_ne : q₃ ≠ 0 := by
    intro h; rw [h, mul_zero] at hq₃; exact hq₂_mon.ne_zero hq₃
  have hq₃_mon : q₃.Monic := by
    have := congrArg Polynomial.leadingCoeff hq₃
    rw [hq₂_mon.leadingCoeff, Polynomial.leadingCoeff_mul,
      (Polynomial.monic_X_sub_C r₂).leadingCoeff, one_mul] at this
    exact this.symm
  have hq₃_deg : q₃.natDegree = 0 := by
    have := congrArg Polynomial.natDegree hq₃
    rw [hq₂_deg, Polynomial.natDegree_mul (Polynomial.monic_X_sub_C r₂).ne_zero hq₃_ne,
      Polynomial.natDegree_X_sub_C] at this
    omega
  have hq₃_one : q₃ = 1 := Polynomial.eq_one_of_monic_natDegree_zero hq₃_mon hq₃_deg
  rw [hq₁, hq₂, hq₃, hq₃_one, mul_one, mul_assoc]

private theorem root_between_strict (p : Polynomial ℝ) (a b : ℝ) (hab : a < b)
    (hs : (p.eval a < 0 ∧ 0 < p.eval b) ∨ (p.eval b < 0 ∧ 0 < p.eval a)) :
    ∃ r, a < r ∧ r < b ∧ p.eval r = 0 := by
  have hex : ∃ r ∈ Set.Icc a b, p.eval r = 0 := by
    rcases hs with hs | hs
    · exact intermediate_value_Icc hab.le p.continuous.continuousOn ⟨hs.1.le, hs.2.le⟩
    · exact intermediate_value_Icc' hab.le p.continuous.continuousOn ⟨hs.1.le, hs.2.le⟩
  obtain ⟨r, hr, he⟩ := hex
  have hleft : a ≠ r := by
    intro h; rw [← h] at he; rcases hs with hs | hs <;> linarith
  have hright : r ≠ b := by
    intro h; rw [h] at he; rcases hs with hs | hs <;> linarith
  exact ⟨r, lt_of_le_of_ne hr.1 hleft, lt_of_le_of_ne hr.2 hright, he⟩

private theorem charpoly_smul_split (T : SliceMatrix) (c r₀ r₁ r₂ : ℝ)
    (hc : c ≠ 0) (h0 : T.charpoly.coeff 0 = 0)
    (h01 : r₀ < r₁) (h12 : r₁ < r₂)
    (hsplit : T.charpoly / X = (X - C r₀) * (X - C r₁) * (X - C r₂)) :
    ∃ s₀ s₁ s₂ : ℝ, s₀ < s₁ ∧ s₁ < s₂ ∧
      (c • T).charpoly / X = (X - C s₀) * (X - C s₁) * (X - C s₂) := by
  have hT : T.charpoly = X * ((X - C r₀) * (X - C r₁) * (X - C r₂)) := by
    rw [← hsplit]; exact charpoly_eq_X_mul_div T h0
  have hcT : (c • T).charpoly =
      X * ((X - C (c * r₀)) * (X - C (c * r₁)) * (X - C (c * r₂))) := by
    apply Polynomial.funext
    intro z
    rw [Matrix.eval_charpoly]
    have hmat : Matrix.scalar (Fin 4) z - c • T =
        c • (Matrix.scalar (Fin 4) (z / c) - T) := by
      ext i j
      simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.scalar_apply,
        Matrix.diagonal_apply, smul_eq_mul]
      split_ifs
      · field_simp [hc]
      · ring
    rw [hmat, Matrix.det_smul, Fintype.card_fin, ← Matrix.eval_charpoly, hT]
    simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]
    field_simp [hc]
  have hdiv : (c • T).charpoly / X =
      (X - C (c * r₀)) * (X - C (c * r₁)) * (X - C (c * r₂)) := by
    rw [hcT, mul_div_cancel_left₀ _ Polynomial.X_ne_zero]
  rcases lt_or_gt_of_ne hc with hneg | hpos
  · refine ⟨c * r₂, c * r₁, c * r₀,
      mul_lt_mul_of_neg_left h12 hneg, mul_lt_mul_of_neg_left h01 hneg, ?_⟩
    rw [hdiv]; ring
  · exact ⟨c * r₀, c * r₁, c * r₂,
      mul_lt_mul_of_pos_left h01 hpos, mul_lt_mul_of_pos_left h12 hpos, hdiv⟩

/-! ### Part 2: General null-cone perturbation (no `μ₂ ≠ 0` assumption) -/

/-- Null-cone perturbation producing `μ₀ = 0`, `μ₁ < 0`, positive secular
discriminant, and preserved `realC3Eta < 0`, without requiring `μ₂(v₀) ≠ 0`. -/
public theorem exists_mu0_zero_mu1_neg_near_general (Ω M A B : SliceMatrix)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hself : M.transpose * Ω = Ω * M)
    (hM : ∀ r : ℝ, (M - r • 1).det ≠ 0)
    (v₀ : SliceVector) (h₀ : nullMoment Ω M v₀ 0 = 0)
    (h₁ : nullMoment Ω M v₀ 1 = 0)
    (hη : realC3Eta M Ω A v₀ (B *ᵥ v₀) < 0)
    (U : Set SliceVector) (hU : U ∈ 𝓝 v₀) :
    ∃ v ∈ U, nullMoment Ω M v 0 = 0 ∧ nullMoment Ω M v 1 < 0 ∧
      0 < nullSecularDiscriminant Ω M v ∧ realC3Eta M Ω A v (B *ᵥ v) < 0 := by
  by_cases h₂ : nullMoment Ω M v₀ 2 ≠ 0
  · exact exists_mu0_zero_mu1_neg_near Ω M A B hΩ hΩ0 hself hM v₀ h₀ h₁ h₂ hη U hU
  push Not at h₂
  have hv_cyc : (Div443.realKrylov M v₀).det ≠ 0 :=
    null_eta_neg_cyclic M Ω A v₀ (B *ᵥ v₀) hη
  let K : SliceMatrix := (Ω * Div443.realKrylov M v₀).transpose
  have hKdet : K.det ≠ 0 := by
    rw [Matrix.det_transpose, Matrix.det_mul]
    exact mul_ne_zero hΩ0 hv_cyc
  have hKmul (j : Fin 4) (y : SliceVector) :
      (K *ᵥ y) j = v₀ ⬝ᵥ (Ω *ᵥ ((M ^ j.val) *ᵥ y)) := by
    have hsym := selfadjoint_pow_transpose Ω M hΩ hself j.val
    have hcol : (fun r => Div443.realKrylov M v₀ r j) = (M ^ j.val) *ᵥ v₀ := by
      fin_cases j <;> simp [Div443.realKrylov, pow_succ']
    have hrow : (fun i => K j i) = (Ω * M ^ j.val) *ᵥ v₀ := by
      ext i
      rw [← Matrix.mulVec_mulVec]
      simp only [K, Matrix.transpose_apply, Matrix.mul_apply, Matrix.mulVec, dotProduct]
      refine Finset.sum_congr rfl fun r _ => ?_
      rw [congrFun hcol r]; rfl
    change (fun i => K j i) ⬝ᵥ y = _
    rw [hrow, dotProduct_comm, pair_symm (Ω * M ^ j.val) hsym, ← Matrix.mulVec_mulVec]
  let d₂ : SliceVector := K⁻¹ *ᵥ Pi.single 0 1
  let d₃ : SliceVector := K⁻¹ *ᵥ Pi.single 1 (-1)
  let d₁ : SliceVector := K⁻¹ *ᵥ Pi.single 2 1
  have hpair_d (c : SliceVector) (j : Fin 4) :
      v₀ ⬝ᵥ (Ω *ᵥ ((M ^ j.val) *ᵥ (K⁻¹ *ᵥ c))) = c j := by
    rw [← hKmul j (K⁻¹ *ᵥ c), Matrix.mulVec_mulVec,
      Matrix.mul_nonsing_inv K (isUnit_iff_ne_zero.mpr hKdet), Matrix.one_mulVec]
  have hd₂_0 : v₀ ⬝ᵥ (Ω *ᵥ d₂) = 1 := by simpa [d₂] using hpair_d (Pi.single 0 1) 0
  have hd₂_1 : v₀ ⬝ᵥ (Ω *ᵥ (M *ᵥ d₂)) = 0 := by simpa [d₂] using hpair_d (Pi.single 0 1) 1
  have hd₂_2 : v₀ ⬝ᵥ (Ω *ᵥ ((M ^ 2) *ᵥ d₂)) = 0 := by simpa [d₂] using hpair_d (Pi.single 0 1) 2
  have hd₃_0 : v₀ ⬝ᵥ (Ω *ᵥ d₃) = 0 := by simpa [d₃] using hpair_d (Pi.single 1 (-1)) 0
  have hd₃_1 : v₀ ⬝ᵥ (Ω *ᵥ (M *ᵥ d₃)) = -1 := by simpa [d₃] using hpair_d (Pi.single 1 (-1)) 1
  have hd₃_2 : v₀ ⬝ᵥ (Ω *ᵥ ((M ^ 2) *ᵥ d₃)) = 0 := by simpa [d₃] using hpair_d (Pi.single 1 (-1)) 2
  have hd₁_0 : v₀ ⬝ᵥ (Ω *ᵥ d₁) = 0 := by simpa [d₁] using hpair_d (Pi.single 2 1) 0
  have hd₁_1 : v₀ ⬝ᵥ (Ω *ᵥ (M *ᵥ d₁)) = 0 := by simpa [d₁] using hpair_d (Pi.single 2 1) 1
  have hd₁_2 : v₀ ⬝ᵥ (Ω *ᵥ ((M ^ 2) *ᵥ d₁)) = 1 := by simpa [d₁] using hpair_d (Pi.single 2 1) 2
  let δ : ℝ := 1 / (2 * (|nullMoment Ω M v₀ 3| + 1))
  have hδ : 0 < δ := by positivity
  let Cval : ℝ := (d₁ ⬝ᵥ (Ω *ᵥ (M *ᵥ d₁)) + δ) / 2
  let Af : ℝ → ℝ := fun t =>
    d₁ ⬝ᵥ (Ω *ᵥ d₁) + 2 * Cval * t * (d₁ ⬝ᵥ (Ω *ᵥ d₃)) + Cval ^ 2 * t ^ 2 * (d₃ ⬝ᵥ (Ω *ᵥ d₃))
  let Bf : ℝ → ℝ := fun t => d₁ ⬝ᵥ (Ω *ᵥ d₂) + Cval * t * (d₃ ⬝ᵥ (Ω *ᵥ d₂))
  let γ : ℝ := d₂ ⬝ᵥ (Ω *ᵥ d₂)
  let ff : ℝ → ℝ := fun t =>
    -Af t / (1 + t * Bf t + Real.sqrt ((1 + t * Bf t) ^ 2 - γ * t ^ 2 * Af t))
  let vc : ℝ → SliceVector := fun t =>
    v₀ + t • d₁ + (Cval * t ^ 2) • d₃ + (t ^ 2 * ff t) • d₂
  have hAf_cont : Continuous Af := by unfold Af; fun_prop
  have hBf_cont : Continuous Bf := by unfold Bf; fun_prop
  have hff_cont : ContinuousAt ff 0 := by
    unfold ff
    apply ContinuousAt.div (hAf_cont.neg.continuousAt)
    · fun_prop
    · norm_num
  have hvc_cont : ContinuousAt vc 0 := by
    unfold vc
    exact ((continuousAt_const.add (continuousAt_id.smul continuousAt_const)).add
      ((continuousAt_const.mul (continuousAt_id.pow 2)).smul continuousAt_const)).add
      (((continuousAt_id.pow 2).mul hff_cont).smul continuousAt_const)
  have hvc_zero : vc 0 = v₀ := by simp [vc]
  have hvc_tendsto : Tendsto vc (𝓝 0) (𝓝 v₀) := by
    simpa only [hvc_zero] using hvc_cont.tendsto
  have hμ₀_ev : ∀ᶠ t in 𝓝 (0 : ℝ), nullMoment Ω M (vc t) 0 = 0 := by
    have hrad : ContinuousAt (fun t => (1 + t * Bf t) ^ 2 - γ * t ^ 2 * Af t) 0 := by fun_prop
    have hden : ContinuousAt (fun t =>
        1 + t * Bf t + Real.sqrt ((1 + t * Bf t) ^ 2 - γ * t ^ 2 * Af t)) 0 := by fun_prop
    filter_upwards [hrad.eventually (lt_mem_nhds (by norm_num : (0 : ℝ) < (1 + 0 * Bf 0) ^ 2 - γ * 0 ^ 2 * Af 0)),
      hden.eventually (lt_mem_nhds (by norm_num : (0 : ℝ) < 1 + 0 * Bf 0 + Real.sqrt ((1 + 0 * Bf 0) ^ 2 - γ * 0 ^ 2 * Af 0)))]
      with t htr htd
    have hsq := Real.sq_sqrt htr.le
    have hv₀0 : v₀ ⬝ᵥ (Ω *ᵥ v₀) = 0 := by simpa [nullMoment] using h₀
    simp only [nullMoment, pow_zero, Matrix.one_mulVec, vc]
    rw [quadratic_expand4 Ω hΩ v₀ d₁ d₃ d₂ t (Cval * t ^ 2) (t ^ 2 * ff t),
      hv₀0, hd₁_0, hd₃_0, hd₂_0]
    have hff_eq : 2 * (1 + t * Bf t) * (t ^ 2 * ff t) + γ * (t ^ 2 * ff t) ^ 2 + t ^ 2 * Af t = 0 := by
      have alg (A B c d : ℝ) (he : d ^ 2 = B ^ 2 - c * A) (hne : B + d ≠ 0) :
          2 * B * (-A / (B + d)) + c * (-A / (B + d)) ^ 2 + A = 0 := by
        field_simp [hne]
        nlinarith [congrArg (fun x : ℝ => A * x) he]
      have h1 := alg (t ^ 2 * Af t) (1 + t * Bf t) γ
        (Real.sqrt ((1 + t * Bf t) ^ 2 - γ * t ^ 2 * Af t)) (by linarith [hsq]) htd.ne'
      have h2 : t ^ 2 * ff t = -(t ^ 2 * Af t) /
          (1 + t * Bf t + Real.sqrt ((1 + t * Bf t) ^ 2 - γ * t ^ 2 * Af t)) := by
        unfold ff; ring
      rw [h2]; exact h1
    dsimp only [Af, Bf, γ] at hff_eq
    linarith [hff_eq]
  let Q₁ : SliceMatrix := Ω * M
  have hQ₁ : Q₁.transpose = Q₁ := by
    simpa [Q₁] using selfadjoint_pow_transpose Ω M hΩ hself 1
  let m₁ : ℝ → ℝ := fun t =>
    -δ +
    2 * Cval * t * (d₁ ⬝ᵥ (Q₁ *ᵥ d₃)) + Cval ^ 2 * t ^ 2 * (d₃ ⬝ᵥ (Q₁ *ᵥ d₃)) +
    2 * ff t * (t * (d₁ ⬝ᵥ (Q₁ *ᵥ d₂)) + Cval * t ^ 2 * (d₃ ⬝ᵥ (Q₁ *ᵥ d₂))) +
    t ^ 2 * (ff t) ^ 2 * (d₂ ⬝ᵥ (Q₁ *ᵥ d₂))
  have hm₁_eq (t : ℝ) : nullMoment Ω M (vc t) 1 = t ^ 2 * m₁ t := by
    have hv₀1 : v₀ ⬝ᵥ (Q₁ *ᵥ v₀) = 0 := by
      simpa [nullMoment, Q₁, Matrix.mulVec_mulVec] using h₁
    have h1 : v₀ ⬝ᵥ (Q₁ *ᵥ d₁) = 0 := by simpa [Q₁, Matrix.mulVec_mulVec] using hd₁_1
    have h2 : v₀ ⬝ᵥ (Q₁ *ᵥ d₂) = 0 := by simpa [Q₁, Matrix.mulVec_mulVec] using hd₂_1
    have h3 : v₀ ⬝ᵥ (Q₁ *ᵥ d₃) = -1 := by simpa [Q₁, Matrix.mulVec_mulVec] using hd₃_1
    have hd11 : d₁ ⬝ᵥ (Q₁ *ᵥ d₁) = 2 * Cval - δ := by
      simp only [Q₁, Matrix.mulVec_mulVec, Cval]; ring
    simp only [nullMoment, pow_one]
    rw [Matrix.mulVec_mulVec]
    change vc t ⬝ᵥ (Q₁ *ᵥ vc t) = _
    dsimp only [vc]
    rw [quadratic_expand4 Q₁ hQ₁ v₀ d₁ d₃ d₂ t (Cval * t ^ 2) (t ^ 2 * ff t),
      hv₀1, h1, h2, h3, hd11]
    dsimp only [m₁]
    ring
  have hm₁_cont : ContinuousAt m₁ 0 := by unfold m₁; fun_prop
  have hm₁_neg : m₁ 0 < 0 := by simp [m₁, hδ]
  let Q₂ : SliceMatrix := Ω * M ^ 2
  have hQ₂ : Q₂.transpose = Q₂ := selfadjoint_pow_transpose Ω M hΩ hself 2
  let m₂ : ℝ → ℝ := fun t =>
    2 + t * (d₁ ⬝ᵥ (Q₂ *ᵥ d₁)) + 2 * Cval * t ^ 2 * (d₁ ⬝ᵥ (Q₂ *ᵥ d₃)) +
    Cval ^ 2 * t ^ 3 * (d₃ ⬝ᵥ (Q₂ *ᵥ d₃)) +
    2 * t * ff t * (t * (d₁ ⬝ᵥ (Q₂ *ᵥ d₂)) + Cval * t ^ 2 * (d₃ ⬝ᵥ (Q₂ *ᵥ d₂))) +
    t ^ 3 * (ff t) ^ 2 * (d₂ ⬝ᵥ (Q₂ *ᵥ d₂))
  have hm₂_eq (t : ℝ) : nullMoment Ω M (vc t) 2 = t * m₂ t := by
    have hv₀2 : v₀ ⬝ᵥ (Q₂ *ᵥ v₀) = 0 := by
      simpa [nullMoment, Q₂, Matrix.mulVec_mulVec] using h₂
    have h1 : v₀ ⬝ᵥ (Q₂ *ᵥ d₁) = 1 := by simpa [Q₂, Matrix.mulVec_mulVec] using hd₁_2
    have h2 : v₀ ⬝ᵥ (Q₂ *ᵥ d₂) = 0 := by simpa [Q₂, Matrix.mulVec_mulVec] using hd₂_2
    have h3 : v₀ ⬝ᵥ (Q₂ *ᵥ d₃) = 0 := by simpa [Q₂, Matrix.mulVec_mulVec] using hd₃_2
    simp only [nullMoment]
    rw [Matrix.mulVec_mulVec]
    change vc t ⬝ᵥ (Q₂ *ᵥ vc t) = _
    dsimp only [vc]
    rw [quadratic_expand4 Q₂ hQ₂ v₀ d₁ d₃ d₂ t (Cval * t ^ 2) (t ^ 2 * ff t),
      hv₀2, h1, h2, h3]
    dsimp only [m₂]
    ring
  have hm₂_cont : ContinuousAt m₂ 0 := by unfold m₂; fun_prop
  let discRed : ℝ → ℝ := fun t =>
    (m₂ t + M.charpoly.coeff 3 * t * m₁ t) ^ 2 -
    4 * m₁ t * (nullMoment Ω M (vc t) 3 + M.charpoly.coeff 3 * t * m₂ t +
      M.charpoly.coeff 2 * t ^ 2 * m₁ t)
  have hdisc_eq (t : ℝ) : nullSecularDiscriminant Ω M (vc t) = t ^ 2 * discRed t := by
    unfold nullSecularDiscriminant
    rw [hm₁_eq t, hm₂_eq t]
    dsimp only [discRed]
    ring
  have hdisc_cont : ContinuousAt discRed 0 := by
    unfold discRed
    have hμ₃_cont : ContinuousAt (fun t => nullMoment Ω M (vc t) 3) 0 :=
      (nullMoment_continuous Ω M 3).continuousAt.comp hvc_cont
    fun_prop
  have hdisc_pos : 0 < discRed 0 := by
    have h0' : discRed 0 = 4 + 4 * δ * nullMoment Ω M v₀ 3 := by
      simp [discRed, m₂, m₁, hvc_zero]; ring
    rw [h0']
    have hpos_den : 0 < |nullMoment Ω M v₀ 3| + 1 := by positivity
    have hbound : -2 < 4 * δ * nullMoment Ω M v₀ 3 := by
      have habs := neg_abs_le (nullMoment Ω M v₀ 3)
      have h1 : 4 * δ * (-|nullMoment Ω M v₀ 3|) ≤ 4 * δ * nullMoment Ω M v₀ 3 := by
        nlinarith
      have h2 : -2 < 4 * δ * (-|nullMoment Ω M v₀ 3|) := by
        dsimp only [δ]
        have hlt : |nullMoment Ω M v₀ 3| < |nullMoment Ω M v₀ 3| + 1 := by linarith
        have hdiv : |nullMoment Ω M v₀ 3| / (|nullMoment Ω M v₀ 3| + 1) < 1 :=
          (div_lt_one hpos_den).mpr hlt
        have heq : 4 * (1 / (2 * (|nullMoment Ω M v₀ 3| + 1))) * (-|nullMoment Ω M v₀ 3|) =
            -2 * (|nullMoment Ω M v₀ 3| / (|nullMoment Ω M v₀ 3| + 1)) := by
          field_simp [hpos_den.ne']; ring
        rw [heq]; linarith
      linarith
    linarith
  have hgood : ∀ᶠ t in 𝓝 (0 : ℝ), 0 < t →
      ∃ v ∈ U, nullMoment Ω M v 0 = 0 ∧ nullMoment Ω M v 1 < 0 ∧
        0 < nullSecularDiscriminant Ω M v ∧ realC3Eta M Ω A v (B *ᵥ v) < 0 := by
    filter_upwards [hμ₀_ev, hvc_tendsto.eventually hU,
      hm₁_cont.eventually (gt_mem_nhds hm₁_neg),
      hdisc_cont.eventually (lt_mem_nhds hdisc_pos),
      hvc_tendsto.eventually (null_eta_neg_eventually M Ω A B v₀ hη)]
      with t ht₀ htU htm₁ htd htη hpos
    refine ⟨vc t, htU, ht₀, ?_, ?_, htη⟩
    · rw [hm₁_eq t]; exact mul_neg_of_pos_of_neg (sq_pos_of_pos hpos) htm₁
    · rw [hdisc_eq t]; exact mul_pos (sq_pos_of_pos hpos) htd
  obtain ⟨ε, hε, he⟩ := Metric.eventually_nhds_iff.mp hgood
  apply he (y := ε / 2) _ (half_pos hε)
  rw [Real.dist_eq, sub_zero, abs_of_pos (half_pos hε)]
  exact half_lt_self hε


/-! ### Part 3: Complement construction for a nonzero skew matrix with 2D kernel -/

private theorem exists_complement_of_skew_kernel (Q : SliceMatrix)
    (hQskew : Q.transpose = -Q) (hQne : Q ≠ 0) (x k : SliceVector)
    (hx : Q *ᵥ x = 0) (hk : Q *ᵥ k = 0)
    (hind : ∀ c₁ c₂ : ℝ, c₁ • x + c₂ • k = 0 → c₁ = 0 ∧ c₂ = 0) :
    ∃ a₀ b₀ : SliceVector,
      Matrix.det (![x, k, a₀, b₀] : SliceMatrix) ≠ 0 ∧
      a₀ ⬝ᵥ (Q *ᵥ b₀) ≠ 0 := by
  classical
  have hxk : x ≠ k := by
    intro h; have := hind 1 (-1) (by simp [h]); norm_num at this
  have hs : LinearIndepOn ℝ id ({x, k} : Set SliceVector) := by
    rw [linearIndepOn_iff']
    intro s g hg hsum i hi
    let S : Finset SliceVector := {x, k}
    have hsS : s ⊆ S := fun v hv => by simpa [S] using hg hv
    let g' : SliceVector → ℝ := fun v => if v ∈ s then g v else 0
    have hsum' : g' x • x + g' k • k = 0 := by
      have h1 : ∑ v ∈ S, g' v • v = ∑ v ∈ s, g v • v := by
        rw [← Finset.sum_subset hsS]
        · exact Finset.sum_congr rfl fun v hv => by simp [g', hv]
        · intro v _ hv; simp [g', hv]
      have h2 : ∑ v ∈ S, g' v • v = g' x • x + g' k • k := Finset.sum_pair hxk
      rw [← h2, h1]
      simpa using hsum
    have ⟨hx0, hk0⟩ := hind (g' x) (g' k) hsum'
    rcases Set.mem_insert_iff.mp (hg hi) with rfl | hmem
    · simpa [g', hi] using hx0
    · rw [Set.mem_singleton_iff.mp hmem] at hi ⊢
      simpa [g', hi] using hk0
  let b := Module.Basis.extend hs
  let e := b.indexEquiv (Pi.basisFun ℝ (Fin 4))
  let i₀ : hs.extend (Set.subset_univ _) :=
    ⟨x, hs.subset_extend (Set.subset_univ _) (by simp)⟩
  let i₁ : hs.extend (Set.subset_univ _) :=
    ⟨k, hs.subset_extend (Set.subset_univ _) (by simp)⟩
  have hi₀₁ : i₀ ≠ i₁ := fun h => hxk (congrArg Subtype.val h)
  let d : Fin 4 ≃ hs.extend (Set.subset_univ _) := e.symm
  let d₁ := d.trans (Equiv.swap (d 0) i₀)
  have hd₁0 : d₁ 0 = i₀ := by simp [d₁]
  have hi₀_ne : i₀ ≠ d₁ 1 := by
    rw [← hd₁0]
    exact fun h => (by decide : (0 : Fin 4) ≠ 1) (d₁.injective h)
  let d₂ := d₁.trans (Equiv.swap (d₁ 1) i₁)
  have hd₂0 : d₂ 0 = i₀ := by
    simp only [d₂, Equiv.trans_apply, hd₁0]
    exact Equiv.swap_apply_of_ne_of_ne hi₀_ne hi₀₁
  have hd₂1 : d₂ 1 = i₁ := by simp [d₂]
  let c := b.reindex d₂.symm
  have hc0 : c 0 = x := by
    simp only [c, Module.Basis.reindex_apply, Equiv.symm_symm, hd₂0]
    exact Module.Basis.extend_apply_self hs i₀
  have hc1 : c 1 = k := by
    simp only [c, Module.Basis.reindex_apply, Equiv.symm_symm, hd₂1]
    exact Module.Basis.extend_apply_self hs i₁
  refine ⟨c 2, c 3, ?_, ?_⟩
  · let M : SliceMatrix := Matrix.of (fun i j => c i j)
    let N : SliceMatrix := Matrix.of (fun j i => c.repr (Pi.single j 1) i)
    have hmat : (![x, k, c 2, c 3] : SliceMatrix) = M := by
      ext i j; fin_cases i <;> simp [M, hc0, hc1]
    have hNM : N * M = 1 := by
      ext j l
      have hsr := congrFun (c.sum_repr (Pi.single j 1)) l
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] at hsr
      simpa [N, M, Matrix.mul_apply, Matrix.one_apply, Pi.single_apply, eq_comm] using hsr
    rw [hmat]
    intro hdet
    have h1 := congrArg Matrix.det hNM
    rw [Matrix.det_mul, hdet, mul_zero, Matrix.det_one] at h1
    exact zero_ne_one h1
  · intro hab
    have hpair_basis (i j : Fin 4) : c i ⬝ᵥ (Q *ᵥ c j) = 0 := by
      rcases eq_or_ne i j with rfl | hne
      · exact skew_self_zero Q hQskew _
      · rcases eq_or_ne j 0 with rfl | hj0
        · rw [hc0, hx, dotProduct_zero]
        · rcases eq_or_ne j 1 with rfl | hj1
          · rw [hc1, hk, dotProduct_zero]
          · rcases eq_or_ne i 0 with rfl | hi0
            · rw [skew_swap Q hQskew, hc0, hx, dotProduct_zero, neg_zero]
            · rcases eq_or_ne i 1 with rfl | hi1
              · rw [skew_swap Q hQskew, hc1, hk, dotProduct_zero, neg_zero]
              · have hi23 : i = 2 ∨ i = 3 := by omega
                have hj23 : j = 2 ∨ j = 3 := by omega
                rcases hi23 with rfl | rfl <;> rcases hj23 with rfl | rfl
                · exact (hne rfl).elim
                · exact hab
                · rw [skew_swap Q hQskew, hab, neg_zero]
                · exact (hne rfl).elim
    apply hQne
    ext r s
    have hr := (c.sum_repr (Pi.single r 1)).symm
    have hs := (c.sum_repr (Pi.single s 1)).symm
    have hzero : (Pi.single r 1 : SliceVector) ⬝ᵥ (Q *ᵥ Pi.single s 1) = 0 := by
      rw [hr, hs]
      simp only [Matrix.mulVec_sum, Matrix.mulVec_smul, sum_dotProduct,
        smul_dotProduct, dotProduct_sum, dotProduct_smul, smul_eq_mul,
        hpair_basis, mul_zero, Finset.sum_const_zero]
    simpa [Matrix.mulVec_single, dotProduct_single] using hzero

/-! ### Part 4: Universal feedback-data and rank-8 theorems -/

/-- Universal real C3 null-witness to feedback-absorption data:
given a nonsingular symmetric `Ω` symmetrizing `M` (no real eigenvalues),
a nonzero skew matrix `Q = Ω*A - Aᵀ*Ω` with kernel `span(e₁, e₂)` transverse
to `S_D = Ω*D - Dᵀ*Ω`, and a null witness `v₀` (`μ₀ = μ₁ = 0`) with strictly
negative `realC3Eta` at its adaptive kernel vector, there exist all spectral,
cyclicity, normalization, complement, and split-cubic data required by
`fourSlice_real_absorption_hasRankLe_eight`. No assumption on `μ₂(v₀)` is needed. -/
public theorem exists_real_absorption_feedback_of_null_eta_neg
    (Ω M A D : SliceMatrix) (v₀ e₁ e₂ : SliceVector)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM_self : M.transpose * Ω = Ω * M)
    (hM : ∀ r : ℝ, (M - r • 1).det ≠ 0)
    (he₁ : (Ω * A - A.transpose * Ω) *ᵥ e₁ = 0)
    (he₂ : (Ω * A - A.transpose * Ω) *ᵥ e₂ = 0)
    (hQne : Ω * A - A.transpose * Ω ≠ 0)
    (htrans : e₁ ⬝ᵥ ((Ω * D - D.transpose * Ω) *ᵥ e₂) ≠ 0)
    (h₀ : nullMoment Ω M v₀ 0 = 0)
    (h₁ : nullMoment Ω M v₀ 1 = 0)
    (hη : realC3Eta M Ω A v₀
      (((Ω *ᵥ v₀) ⬝ᵥ e₂) • e₁ - ((Ω *ᵥ v₀) ⬝ᵥ e₁) • e₂) < 0) :
    ∃ (u w k μ : SliceVector) (e : Fin 4 → SliceVector),
      Function.Injective μ ∧
      (∀ i, (M - vecMulVec u (Ω *ᵥ u)) *ᵥ e i = μ i • e i) ∧
      (∀ i, e i ≠ 0) ∧
      (Div443.realKrylov (M - vecMulVec u (Ω *ᵥ u)) u).det ≠ 0 ∧
      (Div443.realKrylov (M - vecMulVec u (Ω *ᵥ u)) w).det ≠ 0 ∧
      (Ω *ᵥ u) ⬝ᵥ w = 1 ∧
      (Ω * A - A.transpose * Ω) *ᵥ w = 0 ∧
      (Ω * A - A.transpose * Ω) *ᵥ k = 0 ∧
      k ⬝ᵥ ((Ω * D - D.transpose * Ω) *ᵥ w) ≠ 0 ∧
      (∃ a b : SliceVector, (Ω *ᵥ u) ⬝ᵥ a = 0 ∧ (Ω *ᵥ u) ⬝ᵥ b = 0 ∧
        Matrix.det (![w, k, a, b] : SliceMatrix) ≠ 0 ∧
        a ⬝ᵥ ((Ω * A - A.transpose * Ω) *ᵥ b) ≠ 0) ∧
      (∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
        (Div443.krylovOperator (M - vecMulVec u (Ω *ᵥ u)) u w * A -
          Div443.krylovOperator (M - vecMulVec u (Ω *ᵥ u)) u (A *ᵥ w)).charpoly / X =
          (X - C r₀) * (X - C r₁) * (X - C r₂)) := by
  let Q : SliceMatrix := Ω * A - A.transpose * Ω
  let S_D : SliceMatrix := Ω * D - D.transpose * Ω
  have hQskew : Q.transpose = -Q := skew_form_transpose Ω A hΩ
  have hSDskew : S_D.transpose = -S_D := skew_form_transpose Ω D hΩ
  let B : SliceMatrix := vecMulVec e₁ (Ω *ᵥ e₂) - vecMulVec e₂ (Ω *ᵥ e₁)
  have hB_apply (v : SliceVector) :
      B *ᵥ v = ((Ω *ᵥ v) ⬝ᵥ e₂) • e₁ - ((Ω *ᵥ v) ⬝ᵥ e₁) • e₂ := by
    have h1 : (Ω *ᵥ e₂) ⬝ᵥ v = (Ω *ᵥ v) ⬝ᵥ e₂ := by
      rw [dotProduct_comm, pair_symm Ω hΩ v e₂, dotProduct_comm]
    have h2 : (Ω *ᵥ e₁) ⬝ᵥ v = (Ω *ᵥ v) ⬝ᵥ e₁ := by
      rw [dotProduct_comm, pair_symm Ω hΩ v e₁, dotProduct_comm]
    simp only [B, Matrix.sub_mulVec, Matrix.vecMulVec_mulVec, op_smul_eq_smul, h1, h2]
  have hηB : realC3Eta M Ω A v₀ (B *ᵥ v₀) < 0 := by rwa [hB_apply]
  obtain ⟨v, _, hv₀, hv₁, hvd, hvη⟩ := exists_mu0_zero_mu1_neg_near_general
    Ω M A B hΩ hΩ0 hM_self hM v₀ h₀ h₁ hηB Set.univ Filter.univ_mem
  let x : SliceVector := B *ᵥ v
  have hv_cyc : (Div443.realKrylov M v).det ≠ 0 := null_eta_neg_cyclic M Ω A v x hvη
  have hv_ne : v ≠ 0 := null_eta_neg_vector_ne_zero M Ω A v x hvη
  have hx_ne : x ≠ 0 := null_eta_neg_adaptive_ne_zero M Ω A v x hvη
  have hx_ker : Q *ᵥ x = 0 := by
    simp only [Q, x, hB_apply, Matrix.mulVec_sub, Matrix.mulVec_smul, he₁, he₂,
      smul_zero, sub_zero]
  have hx_orth : (Ω *ᵥ v) ⬝ᵥ x = 0 := by
    simp only [x, hB_apply, dotProduct_sub, dotProduct_smul, smul_eq_mul]
    ring
  have hexk : ∃ k : SliceVector, Q *ᵥ k = 0 ∧ (Ω *ᵥ v) ⬝ᵥ k ≠ 0 ∧
      k ⬝ᵥ (S_D *ᵥ x) ≠ 0 := by
    by_cases hc₁ : (Ω *ᵥ v) ⬝ᵥ e₁ ≠ 0
    · refine ⟨e₁, he₁, hc₁, ?_⟩
      simp only [x, hB_apply, Matrix.mulVec_sub, Matrix.mulVec_smul,
        dotProduct_sub, dotProduct_smul, smul_eq_mul,
        skew_self_zero S_D hSDskew e₁, mul_zero, zero_sub]
      exact neg_ne_zero.mpr (mul_ne_zero hc₁ htrans)
    · push Not at hc₁
      have hc₂ : (Ω *ᵥ v) ⬝ᵥ e₂ ≠ 0 := by
        intro hz
        apply hx_ne
        simp [x, hB_apply, hc₁, hz]
      refine ⟨e₂, he₂, hc₂, ?_⟩
      simp only [x, hB_apply, Matrix.mulVec_sub, Matrix.mulVec_smul,
        dotProduct_sub, dotProduct_smul, smul_eq_mul,
        skew_self_zero S_D hSDskew e₂, mul_zero, sub_zero]
      rw [skew_swap S_D hSDskew e₂ e₁]
      exact mul_ne_zero hc₂ (neg_ne_zero.mpr htrans)
  obtain ⟨k, hk_ker, hk_orth, hk_trans⟩ := hexk
  have hk_ne : k ≠ 0 := by
    intro hz; rw [hz, dotProduct_zero] at hk_orth; exact hk_orth rfl
  have hind : ∀ c₁ c₂ : ℝ, c₁ • x + c₂ • k = 0 → c₁ = 0 ∧ c₂ = 0 := by
    intro c₁ c₂ hsum
    have h1 : c₁ * (k ⬝ᵥ (S_D *ᵥ x)) = 0 := by
      have hh := congrArg (fun y => k ⬝ᵥ (S_D *ᵥ y)) hsum
      simp only [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_zero,
        dotProduct_add, dotProduct_smul, dotProduct_zero, smul_eq_mul,
        skew_self_zero S_D hSDskew k, mul_zero, add_zero] at hh
      exact hh
    have hc₁ : c₁ = 0 := (mul_eq_zero.mp h1).resolve_right hk_trans
    have hc₂ : c₂ = 0 := by
      rw [hc₁, zero_smul, zero_add] at hsum
      exact (smul_eq_zero.mp hsum).resolve_right hk_ne
    exact ⟨hc₁, hc₂⟩
  obtain ⟨a₀, b₀, hframe₀, hab₀⟩ :=
    exists_complement_of_skew_kernel Q hQskew hQne x k hx_ker hk_ker hind
  have hn : ∀ z : ℝ, M.charpoly.eval z ≠ 0 := null_charpoly_no_real_roots M hM
  have hL_ev : ∀ᶠ L : ℝ in atTop,
      0 < L ∧
      (∃ (μ : SliceVector) (e : Fin 4 → SliceVector), StrictMono μ ∧
        (∀ i, (M - vecMulVec (L • v) (Ω *ᵥ (L • v))) *ᵥ e i = μ i • e i) ∧
        ∀ i, e i ≠ 0) ∧
      (Div443.realKrylov (M - vecMulVec (L • v) (Ω *ᵥ (L • v))) k).det ≠ 0 ∧
      (let F := M - vecMulVec (L • v) (Ω *ᵥ (L • v))
       let T := Div443.krylovOperator F (L • v) (L • x) * A -
         Div443.krylovOperator F (L • v) (A *ᵥ (L • x))
       (T.trace ^ 2 - (T * T).trace) / 2 < 0) := by
    filter_upwards [eventually_gt_atTop (0 : ℝ),
      eventually_feedback_spectral_data Ω M hΩ hn v hv₀ hv₁ hvd,
      eventually_null_nonzero_vector_cyclic Ω M hΩ hΩ0 hM_self hn v k hv_cyc hk_ne hv₀ hv₁ hvd,
      eventually_scaled_adaptive_eta_negative Ω M A hΩ v x hv₀ hvη]
      with L hL hspec hkcyc hTeta
    exact ⟨hL, hspec, hkcyc, hTeta⟩
  obtain ⟨L, hLpos, ⟨μ, e, hμmono, he, he0⟩, hkcyc, hTeta⟩ := hL_ev.exists
  let u : SliceVector := L • v
  let F : SliceMatrix := M - vecMulVec u (Ω *ᵥ u)
  let h : SliceVector := Ω *ᵥ u
  let x' : SliceVector := L • x
  have hu_cyc : (Div443.realKrylov F u).det ≠ 0 :=
    null_feedback_cyclic Ω M A v x hvη L hLpos.ne'
  have hF_self : Ω * F = F.transpose * Ω :=
    (feedback_form_selfadjoint Ω M u hΩ hM_self).symm
  have hx'_ne : x' ≠ 0 := smul_ne_zero hLpos.ne' hx_ne
  have hh_ne : h ≠ 0 := by
    intro hz
    apply smul_ne_zero hLpos.ne' hv_ne
    exact Matrix.mulVec_injective_of_det_ne_zero hΩ0 (by simpa [h] using hz)
  have hu_row : u ᵥ* Ω = h := by rw [← Matrix.mulVec_transpose, hΩ]
  have hx'_ker : Q *ᵥ x' = 0 := by
    simp only [x', Matrix.mulVec_smul, hx_ker, smul_zero]
  have hx'_orth : h ⬝ᵥ x' = 0 := by
    simp only [h, u, x', Matrix.mulVec_smul, smul_dotProduct, dotProduct_smul,
      smul_eq_mul, hx_orth, mul_zero]
  have hk_horth : h ⬝ᵥ k ≠ 0 := by
    simp only [h, u, Matrix.mulVec_smul, smul_dotProduct, smul_eq_mul]
    exact mul_ne_zero hLpos.ne' hk_orth
  let Tfn : SliceVector → SliceMatrix := fun y =>
    Div443.krylovOperator F u y * A - Div443.krylovOperator F u (A *ᵥ y)
  have hT₀_props := Div443.krylov_residual_properties F Ω A u x' hu_cyc hΩ hF_self hx'_ker
  rw [hu_row] at hT₀_props
  obtain ⟨rn, rp, hrn, hrp, hcubic₀⟩ :=
    null_boundary_cubic_roots (Tfn x') x' h hx'_ne hh_ne hT₀_props.1 hT₀_props.2 hx'_orth hTeta
  have hT₀_c0 : (Tfn x').charpoly.coeff 0 = 0 :=
    charpoly_coeff_zero_of_kernel (Tfn x') x' hx'_ne hT₀_props.1
  let c₀ : ℝ := rn - 1
  let c₁ : ℝ := rn / 2
  let c₂ : ℝ := rp / 2
  let c₃ : ℝ := rp + 1
  have hc₀_ne : c₀ ≠ 0 := by dsimp [c₀]; linarith
  have hc₁_ne : c₁ ≠ 0 := by dsimp [c₁]; linarith
  have hc₂_ne : c₂ ≠ 0 := by dsimp [c₂]; linarith
  have hc₃_ne : c₃ ≠ 0 := by dsimp [c₃]; linarith
  have hs₀ : (Matrix.scalar (Fin 4) c₀ - Tfn x').det / c₀ < 0 := by
    rw [← charpoly_div_X_eval (Tfn x') hT₀_c0 c₀ hc₀_ne, hcubic₀]
    simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, c₀]
    nlinarith [mul_pos_of_neg_of_neg (show rn - 1 - rn < 0 by linarith)
      (show rn - 1 - 0 < 0 by linarith)]
  have hs₁ : 0 < (Matrix.scalar (Fin 4) c₁ - Tfn x').det / c₁ := by
    rw [← charpoly_div_X_eval (Tfn x') hT₀_c0 c₁ hc₁_ne, hcubic₀]
    simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, c₁]
    nlinarith [mul_neg_of_pos_of_neg (show rn / 2 - rn > 0 by linarith)
      (show rn / 2 - 0 < 0 by linarith)]
  have hs₂ : (Matrix.scalar (Fin 4) c₂ - Tfn x').det / c₂ < 0 := by
    rw [← charpoly_div_X_eval (Tfn x') hT₀_c0 c₂ hc₂_ne, hcubic₀]
    simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, c₂]
    nlinarith [mul_pos (show rp / 2 - rn > 0 by linarith) (show rp / 2 - 0 > 0 by linarith)]
  have hs₃ : 0 < (Matrix.scalar (Fin 4) c₃ - Tfn x').det / c₃ := by
    rw [← charpoly_div_X_eval (Tfn x') hT₀_c0 c₃ hc₃_ne, hcubic₀]
    simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, c₃]
    nlinarith [mul_pos (show rp + 1 - rn > 0 by linarith) (show rp + 1 - 0 > 0 by linarith)]
  have hTfn_cont : Continuous Tfn := by
    unfold Tfn Div443.krylovOperator
    fun_prop
  have hev_cont (z : ℝ) : Continuous (fun y : SliceVector =>
      (Matrix.scalar (Fin 4) z - Tfn y).det / z) := by
    exact ((continuous_const.sub hTfn_cont).matrix_det).div_const z
  have htrans_x' : k ⬝ᵥ (S_D *ᵥ x') ≠ 0 := by
    simp only [x', Matrix.mulVec_smul, dotProduct_smul, smul_eq_mul]
    exact mul_ne_zero hLpos.ne' hk_trans
  have hframe_x' : Matrix.det (![x', k, a₀, b₀] : SliceMatrix) ≠ 0 := by
    have hmat : (Matrix.of ![x', k, a₀, b₀] : SliceMatrix) =
        diagonal ![L, 1, 1, 1] * (Matrix.of ![x, k, a₀, b₀] : SliceMatrix) := by
      ext i j; fin_cases i <;> simp [x', Matrix.diagonal_mul]
    change (Matrix.of ![x', k, a₀, b₀] : SliceMatrix).det ≠ 0
    rw [hmat, Matrix.det_mul, Matrix.det_diagonal]
    have hprod : (∏ i : Fin 4, (![L, 1, 1, 1] : Fin 4 → ℝ) i) = L := by
      simp [Fin.prod_univ_four]
    rw [hprod]
    exact mul_ne_zero hLpos.ne' hframe₀
  let Uopen : Set SliceVector :=
    { y | (Matrix.scalar (Fin 4) c₀ - Tfn y).det / c₀ < 0 ∧
          0 < (Matrix.scalar (Fin 4) c₁ - Tfn y).det / c₁ ∧
          (Matrix.scalar (Fin 4) c₂ - Tfn y).det / c₂ < 0 ∧
          0 < (Matrix.scalar (Fin 4) c₃ - Tfn y).det / c₃ ∧
          k ⬝ᵥ (S_D *ᵥ y) ≠ 0 ∧
          Matrix.det (![y, k, a₀, b₀] : SliceMatrix) ≠ 0 }
  have hU_mem : Uopen ∈ 𝓝 x' := by
    have h0' := (hev_cont c₀).continuousAt.eventually (gt_mem_nhds hs₀)
    have h1' := (hev_cont c₁).continuousAt.eventually (lt_mem_nhds hs₁)
    have h2' := (hev_cont c₂).continuousAt.eventually (gt_mem_nhds hs₂)
    have h3' := (hev_cont c₃).continuousAt.eventually (lt_mem_nhds hs₃)
    have h4' : ∀ᶠ y in 𝓝 x', k ⬝ᵥ (S_D *ᵥ y) ≠ 0 :=
      (show Continuous (fun y : SliceVector => k ⬝ᵥ (S_D *ᵥ y)) by fun_prop).continuousAt.eventually_ne htrans_x'
    have h5' : ∀ᶠ y in 𝓝 x', Matrix.det (![y, k, a₀, b₀] : SliceMatrix) ≠ 0 :=
      (continuous_id.matrix_det.comp (show Continuous (fun y : SliceVector =>
        (![y, k, a₀, b₀] : SliceMatrix)) by fun_prop)).continuousAt.eventually_ne hframe_x'
    filter_upwards [h0', h1', h2', h3', h4', h5'] with y hy0 hy1 hy2 hy3 hy4 hy5
    exact ⟨hy0, hy1, hy2, hy3, hy4, hy5⟩
  obtain ⟨y, hyU, hyQ, hhy, hy_cyc⟩ :=
    exists_cyclic_kernel_near F Q h x' k hx'_ker hk_ker hkcyc hx'_orth hk_horth Uopen hU_mem
  have hy_ne : y ≠ 0 := by
    intro hz; rw [hz, dotProduct_zero] at hhy; exact hhy rfl
  have hTy_props := Div443.krylov_residual_properties F Ω A u y hu_cyc hΩ hF_self hyQ
  have hTy_c0 : (Tfn y).charpoly.coeff 0 = 0 :=
    charpoly_coeff_zero_of_kernel (Tfn y) y hy_ne hTy_props.1
  have ⟨hmon_y, hdeg_y⟩ := charpoly_div_X_monic_deg3 (Tfn y) hTy_c0
  have hq0 : ((Tfn y).charpoly / X).eval c₀ < 0 := by
    rw [charpoly_div_X_eval (Tfn y) hTy_c0 c₀ hc₀_ne]; exact hyU.1
  have hq1 : 0 < ((Tfn y).charpoly / X).eval c₁ := by
    rw [charpoly_div_X_eval (Tfn y) hTy_c0 c₁ hc₁_ne]; exact hyU.2.1
  have hq2 : ((Tfn y).charpoly / X).eval c₂ < 0 := by
    rw [charpoly_div_X_eval (Tfn y) hTy_c0 c₂ hc₂_ne]; exact hyU.2.2.1
  have hq3 : 0 < ((Tfn y).charpoly / X).eval c₃ := by
    rw [charpoly_div_X_eval (Tfn y) hTy_c0 c₃ hc₃_ne]; exact hyU.2.2.2.1
  obtain ⟨r₀, hr₀a, hr₀b, hr₀e⟩ :=
    root_between_strict ((Tfn y).charpoly / X) c₀ c₁ (by dsimp [c₀, c₁]; linarith) (Or.inl ⟨hq0, hq1⟩)
  obtain ⟨r₁, hr₁a, hr₁b, hr₁e⟩ :=
    root_between_strict ((Tfn y).charpoly / X) c₁ c₂ (by dsimp [c₁, c₂]; linarith) (Or.inr ⟨hq2, hq1⟩)
  obtain ⟨r₂, hr₂a, hr₂b, hr₂e⟩ :=
    root_between_strict ((Tfn y).charpoly / X) c₂ c₃ (by dsimp [c₂, c₃]; linarith) (Or.inl ⟨hq2, hq3⟩)
  have hsplit_y : (Tfn y).charpoly / X = (X - C r₀) * (X - C r₁) * (X - C r₂) :=
    monic_cubic_eq_prod_of_three_roots _ hmon_y hdeg_y r₀ r₁ r₂
      (lt_trans hr₀b hr₁a) (lt_trans hr₁b hr₂a) hr₀e hr₁e hr₂e
  let c : ℝ := (h ⬝ᵥ y)⁻¹
  have hc_ne : c ≠ 0 := inv_ne_zero hhy
  let w : SliceVector := c • y
  have ⟨hnorm, hwQ, hw_cyc⟩ := null_kernel_normalization F Q h y hyQ hy_cyc hhy
  have hw_trans : k ⬝ᵥ (S_D *ᵥ w) ≠ 0 := by
    simp only [w, Matrix.mulVec_smul, dotProduct_smul, smul_eq_mul]
    exact mul_ne_zero hc_ne hyU.2.2.2.2.1
  let a : SliceVector := a₀ - (h ⬝ᵥ a₀) • w
  let b : SliceVector := b₀ - (h ⬝ᵥ b₀) • w
  have ⟨ha_orth, hb_orth, hab⟩ :=
    null_project_complement Q hQskew h w a₀ b₀ hwQ hnorm
  have hframe_w : Matrix.det (![w, k, a, b] : SliceMatrix) ≠ 0 := by
    let P : SliceMatrix :=
      !![c, 0, 0, 0;
         0, 1, 0, 0;
         -c * (h ⬝ᵥ a₀), 0, 1, 0;
         -c * (h ⬝ᵥ b₀), 0, 0, 1]
    have hPdet : P.det = c := by
      norm_num [P, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
        Matrix.submatrix, Fin.succAbove]
    have hmat : (Matrix.of ![w, k, a, b] : SliceMatrix) =
        P * (Matrix.of ![y, k, a₀, b₀] : SliceMatrix) := by
      ext i j
      fin_cases i <;>
        simp [P, w, a, b, Matrix.mul_apply, Fin.sum_univ_four] <;> ring
    change (Matrix.of ![w, k, a, b] : SliceMatrix).det ≠ 0
    rw [hmat, Matrix.det_mul, hPdet]
    exact mul_ne_zero hc_ne hyU.2.2.2.2.2
  have hTw_eq : Tfn w = c • Tfn y := by
    simp only [Tfn, w, Matrix.mulVec_smul, krylovOperator_smul_right,
      Matrix.smul_mul, smul_sub]
  obtain ⟨s₀, s₁, s₂, hs01, hs12, hsplit_w⟩ :=
    charpoly_smul_split (Tfn y) c r₀ r₁ r₂ hc_ne hTy_c0
      (lt_trans hr₀b hr₁a) (lt_trans hr₁b hr₂a) hsplit_y
  rw [← hTw_eq] at hsplit_w
  exact ⟨u, w, k, μ, e, hμmono.injective, he, he0, hu_cyc, hw_cyc, hnorm,
    hwQ, hk_ker, hw_trans, ⟨a, b, ha_orth, hb_orth, hframe_w, by rwa [hab]⟩,
    ⟨s₀, s₁, s₂, hs01, hs12, hsplit_w⟩⟩


/-- Universal real C3 null-witness to rank-8 theorem, stated with a basis
`(e₁, e₂)` of the 2-dimensional skew kernel `ker(Ω*A - Aᵀ*Ω)`. -/
public theorem hasRankLe_eight_of_null_eta_neg
    (Ω M A D : SliceMatrix) (v₀ e₁ e₂ : SliceVector)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM_self : M.transpose * Ω = Ω * M)
    (hM : ∀ r : ℝ, (M - r • 1).det ≠ 0)
    (he₁ : (Ω * A - A.transpose * Ω) *ᵥ e₁ = 0)
    (he₂ : (Ω * A - A.transpose * Ω) *ᵥ e₂ = 0)
    (hQne : Ω * A - A.transpose * Ω ≠ 0)
    (htrans : e₁ ⬝ᵥ ((Ω * D - D.transpose * Ω) *ᵥ e₂) ≠ 0)
    (h₀ : nullMoment Ω M v₀ 0 = 0)
    (h₁ : nullMoment Ω M v₀ 1 = 0)
    (hη : realC3Eta M Ω A v₀
      (((Ω *ᵥ v₀) ⬝ᵥ e₂) • e₁ - ((Ω *ᵥ v₀) ⬝ᵥ e₁) • e₂) < 0) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  obtain ⟨u, w, k, μ, e, hμ, he, he0, hu, hw, hnorm, hwQ, hkQ, htr, hcomp, hC3⟩ :=
    exists_real_absorption_feedback_of_null_eta_neg Ω M A D v₀ e₁ e₂
      hΩ hΩ0 hM_self hM he₁ he₂ hQne htrans h₀ h₁ hη
  exact fourSlice_real_absorption_hasRankLe_eight Ω M A D u w k μ e
    hΩ hΩ0 hM_self hμ he he0 hu hw hnorm hwQ hkQ htr hcomp hC3


/-- Simple-root / adapted-kernel form of the universal real C3 null-witness
rank-8 theorem: when `x₀, k ∈ ker(Ω*A - Aᵀ*Ω)` satisfy `(Ω*v₀) ⬝ᵥ x₀ = 0`,
`(Ω*v₀) ⬝ᵥ k ≠ 0`, `k ⬝ᵥ ((Ω*D - Dᵀ*Ω) *ᵥ x₀) ≠ 0`, and `realC3Eta M Ω A v₀ x₀ < 0`. -/
public theorem hasRankLe_eight_of_simpleRoot_null_eta_neg
    (Ω M A D : SliceMatrix) (v₀ x₀ k : SliceVector)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM_self : M.transpose * Ω = Ω * M)
    (hM : ∀ r : ℝ, (M - r • 1).det ≠ 0)
    (hx₀ : (Ω * A - A.transpose * Ω) *ᵥ x₀ = 0)
    (hk : (Ω * A - A.transpose * Ω) *ᵥ k = 0)
    (hQne : Ω * A - A.transpose * Ω ≠ 0)
    (horth : (Ω *ᵥ v₀) ⬝ᵥ x₀ = 0)
    (hknz : (Ω *ᵥ v₀) ⬝ᵥ k ≠ 0)
    (htrans : k ⬝ᵥ ((Ω * D - D.transpose * Ω) *ᵥ x₀) ≠ 0)
    (h₀ : v₀ ⬝ᵥ (Ω *ᵥ v₀) = 0)
    (h₁ : v₀ ⬝ᵥ (Ω *ᵥ (M *ᵥ v₀)) = 0)
    (hη : realC3Eta M Ω A v₀ x₀ < 0) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  have hSDskew := skew_form_transpose Ω D hΩ
  have htr' : x₀ ⬝ᵥ ((Ω * D - D.transpose * Ω) *ᵥ k) ≠ 0 := by
    rw [skew_swap _ hSDskew]
    exact neg_ne_zero.mpr htrans
  have hη' : realC3Eta M Ω A v₀
      (((Ω *ᵥ v₀) ⬝ᵥ k) • x₀ - ((Ω *ᵥ v₀) ⬝ᵥ x₀) • k) < 0 := by
    rw [horth, zero_smul, sub_zero, realC3Eta_smul_right]
    exact mul_neg_of_pos_of_neg (sq_pos_of_ne_zero hknz) hη
  exact hasRankLe_eight_of_null_eta_neg Ω M A D v₀ x₀ k hΩ hΩ0 hM_self hM
    hx₀ hk hQne htr' (by simpa [nullMoment] using h₀) (by simpa [nullMoment] using h₁) hη'


end Maxrank444.Real.FourSlice
