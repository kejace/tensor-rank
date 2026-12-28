module

public import Mathlib.Analysis.Matrix.PosDef
public import Mathlib.Analysis.InnerProductSpace.Spectrum
import Mathlib.Tactic

/-!
The Lorentz feedback construction, with separate names for the unnormalized
feedback direction and its square-root normalization.

This module proves the Lorentz lemma only. The Lorentzian absorption criterion
and universal symmetric/axis-skew ovaloid rank bounds are not established here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Lorentz
open Matrix
open scoped BigOperators

abbrev Vec := Fin 4 → ℝ
abbrev Mat := Matrix (Fin 4) (Fin 4) ℝ

/-- The real bilinear pairing represented by a matrix. -/
def pairing (A : Mat) (x y : Vec) : ℝ := x ⬝ᵥ (A *ᵥ y)

theorem pairing_symm (A : Mat) (hA : A.transpose = A) (x y : Vec) :
    pairing A x y = pairing A y x := by
  unfold pairing
  rw [dotProduct_mulVec, ← mulVec_transpose, hA, dotProduct_comm]

/-- The positive direction and negative orthogonal hyperplane formulation
of Lorentz signature used in the report. -/
structure LorentzDirection (S : Mat) (s : Vec) : Prop where
  symmetric : S.transpose = S
  positive : 0 < pairing S s s
  negative : ∀ x : Vec, pairing S s x = 0 → x ≠ 0 → pairing S x x < 0

/-- Unnormalized direction, denoted `h` in the audit. -/
def feedbackDirection (M : Mat) (μ : ℝ) (s : Vec) : Vec :=
  (M - μ • (1 : Mat)) *ᵥ s

/-- Normalized direction, denoted `u` in Theorem A. -/
def normalizedDirection (Ω M : Mat) (μ : ℝ) (s : Vec) : Vec :=
  (Real.sqrt (pairing Ω s (feedbackDirection M μ s)))⁻¹ • feedbackDirection M μ s

/-- The rational feedback formula, prior to square-root normalization. -/
def rationalFeedback (Ω M : Mat) (μ : ℝ) (s : Vec) : Mat :=
  M - (pairing Ω s (feedbackDirection M μ s))⁻¹ •
    vecMulVec (feedbackDirection M μ s) (Ω *ᵥ feedbackDirection M μ s)

/-- The positive semidefinite rank-three correction. -/
def correction (S : Mat) (s : Vec) : Mat :=
  -S + (pairing S s s)⁻¹ • vecMulVec (S *ᵥ s) (S *ᵥ s)

theorem correction_pairing (S : Mat) (s x y : Vec) (hS : S.transpose = S) :
    pairing (correction S s) x y = -pairing S x y +
      (pairing S s s)⁻¹ * pairing S s x * pairing S s y := by
  simp only [pairing, correction, Matrix.add_mulVec, Matrix.neg_mulVec,
    Matrix.smul_mulVec, Matrix.vecMulVec_mulVec, dotProduct_add,
    dotProduct_neg, dotProduct_smul, smul_eq_mul]
  simp only [op_smul_eq_smul, smul_eq_mul]
  have hx := pairing_symm S hS x s
  have hy := pairing_symm S hS y s
  unfold pairing at hx hy
  rw [hx, dotProduct_comm (S *ᵥ s) y, hy]
  ring

/-- Projection away from the distinguished positive line, using the S form. -/
def transversePart (S : Mat) (s x : Vec) : Vec :=
  x - (pairing S s x / pairing S s s) • s

theorem transversePart_orthogonal (S : Mat) (s x : Vec)
    (ht : pairing S s s ≠ 0) : pairing S s (transversePart S s x) = 0 := by
  unfold pairing at ht
  simp [transversePart, pairing, Matrix.mulVec_sub, Matrix.mulVec_smul,
    dotProduct_sub, dotProduct_smul, ht]

theorem correction_transverse (S : Mat) (s x : Vec)
    (hS : S.transpose = S) (ht : pairing S s s ≠ 0) :
    pairing (correction S s) x x =
      -pairing S (transversePart S s x) (transversePart S s x) := by
  rw [correction_pairing S s x x hS]
  have hs := pairing_symm S hS x s
  simp only [transversePart, pairing, Matrix.mulVec_sub, Matrix.mulVec_smul,
    dotProduct_sub, dotProduct_smul, sub_dotProduct, smul_dotProduct, smul_eq_mul] at *
  rw [hs]
  field_simp
  ring

theorem correction_nonnegative (S : Mat) (s : Vec) (h : LorentzDirection S s)
    (x : Vec) : 0 ≤ pairing (correction S s) x x := by
  rw [correction_transverse S s x h.symmetric h.positive.ne']
  by_cases hz : transversePart S s x = 0
  · simp [hz, pairing]
  · exact (neg_pos.mpr (h.negative _
      (transversePart_orthogonal S s x h.positive.ne') hz)).le

theorem correction_zero_iff (S : Mat) (s : Vec) (h : LorentzDirection S s)
    (x : Vec) : pairing (correction S s) x x = 0 ↔ ∃ α : ℝ, x = α • s := by
  rw [correction_transverse S s x h.symmetric h.positive.ne']
  constructor
  · intro hx
    have hz : transversePart S s x = 0 := by
      by_contra hn
      have := h.negative _ (transversePart_orthogonal S s x h.positive.ne') hn
      linarith
    exact ⟨pairing S s x / pairing S s s, sub_eq_zero.mp hz⟩
  · rintro ⟨α, rfl⟩
    have hz : transversePart S s (α • s) = 0 := by
      simp [transversePart, pairing, Matrix.mulVec_smul, dotProduct_smul,
        show s ⬝ᵥ (S *ᵥ s) ≠ 0 from h.positive.ne']
    simp [hz, pairing]

/-- The hyperplane used in the Lorentz lemma. -/
def complement (Ω : Mat) (s : Vec) : Submodule ℝ Vec :=
  LinearMap.ker ({
    toFun := pairing Ω s
    map_add' := by intros; simp [pairing, Matrix.mulVec_add, dotProduct_add]
    map_smul' := by intros; simp [pairing, Matrix.mulVec_smul, dotProduct_smul] } : Vec →ₗ[ℝ] ℝ)

theorem mem_complement (Ω : Mat) (s x : Vec) :
    x ∈ complement Ω s ↔ pairing Ω s x = 0 := Iff.rfl

theorem correction_positive_on_complement (Ω S : Mat) (s : Vec)
    (h : LorentzDirection S s) (hs : pairing Ω s s ≠ 0)
    (x : Vec) (hx : x ∈ complement Ω s) (hx0 : x ≠ 0) :
    0 < pairing (correction S s) x x := by
  have hn := correction_nonnegative S s h x
  apply lt_of_le_of_ne hn
  intro he
  obtain ⟨α, rfl⟩ := (correction_zero_iff S s h x).mp he.symm
  have hα : α = 0 := by
    change pairing Ω s (α • s) = 0 at hx
    unfold pairing at hs
    simpa [pairing, Matrix.mulVec_smul, dotProduct_smul, hs] using hx
  simp [hα] at hx0

set_option backward.isDefEq.respectTransparency false in
/-- A positive definite symmetrizer supplies a real eigenbasis, without
requiring the eigenvalues to be distinct. -/
theorem eigenbasis_of_positive_pairing (R F : Mat) (hR : R.PosDef)
    (hF : ∀ x y : Vec, pairing R (F *ᵥ x) y = pairing R x (F *ᵥ y)) :
    ∃ (b : Module.Basis (Fin 4) ℝ Vec) (ev : Fin 4 → ℝ),
      ∀ i, F *ᵥ b i = ev i • b i := by
  let _ : NormedAddCommGroup Vec := R.toNormedAddCommGroup hR
  let _ : SeminormedAddCommGroup Vec :=
    (R.toNormedAddCommGroup hR).toSeminormedAddCommGroup
  let _ : InnerProductSpace ℝ Vec := R.toInnerProductSpace hR.posSemidef
  have hsym : LinearMap.IsSymmetric (𝕜 := ℝ) (E := Vec) (Matrix.toLin' F) := by
    intro x y
    change (R *ᵥ y) ⬝ᵥ (F *ᵥ x) = (R *ᵥ (F *ᵥ y)) ⬝ᵥ x
    simpa only [pairing, dotProduct_comm] using hF x y
  exact ⟨(hsym.eigenvectorBasis (by simp [Vec])).toBasis,
    hsym.eigenvalues (by simp [Vec]), fun i => hsym.apply_eigenvectorBasis _ i⟩

/-- Extend the definite form on H to a definite form on the whole space. -/
def augmentedCorrection (Ω S : Mat) (s : Vec) : Mat :=
  correction S s + vecMulVec (Ω *ᵥ s) (Ω *ᵥ s)

theorem augmentedCorrection_pairing (Ω S : Mat) (s x y : Vec)
    (hΩ : Ω.transpose = Ω) :
    pairing (augmentedCorrection Ω S s) x y =
      pairing (correction S s) x y + pairing Ω s x * pairing Ω s y := by
  simp only [augmentedCorrection, pairing, Matrix.add_mulVec,
    Matrix.vecMulVec_mulVec, dotProduct_add, dotProduct_smul,
    op_smul_eq_smul, smul_eq_mul]
  have hx := pairing_symm Ω hΩ x s
  have hy := pairing_symm Ω hΩ y s
  unfold pairing at hx hy
  rw [hx, dotProduct_comm (Ω *ᵥ s) y, hy]
  ring

theorem correction_symmetric (S : Mat) (s : Vec) (hS : S.transpose = S) :
    (correction S s).transpose = correction S s := by
  simp [correction, Matrix.transpose_add, Matrix.transpose_smul, hS,
    Matrix.transpose_vecMulVec]

theorem augmentedCorrection_posDef (Ω S : Mat) (s : Vec)
    (hΩ : Ω.transpose = Ω) (h : LorentzDirection S s)
    (hs : pairing Ω s s ≠ 0) : (augmentedCorrection Ω S s).PosDef := by
  apply Matrix.PosDef.of_dotProduct_mulVec_pos
  · change (augmentedCorrection Ω S s).conjTranspose = _
    simpa only [Matrix.conjTranspose_eq_transpose_of_trivial, augmentedCorrection,
      Matrix.transpose_add, Matrix.transpose_vecMulVec] using
      congrArg (fun Q => Q + vecMulVec (Ω *ᵥ s) (Ω *ᵥ s))
        (correction_symmetric S s h.symmetric)
  · intro x hx
    change 0 < pairing (augmentedCorrection Ω S s) x x
    rw [augmentedCorrection_pairing Ω S s x x hΩ]
    have hn := correction_nonnegative S s h x
    by_cases hq : pairing (correction S s) x x = 0
    · obtain ⟨α, rfl⟩ := (correction_zero_iff S s h x).mp hq
      have hα : α ≠ 0 := by rintro rfl; simp at hx
      have hp : pairing Ω s (α • s) ≠ 0 := by
        simpa [pairing, Matrix.mulVec_smul, dotProduct_smul] using mul_ne_zero hα hs
      exact add_pos_of_nonneg_of_pos hn (mul_self_pos.mpr hp)
    · exact add_pos_of_pos_of_nonneg (lt_of_le_of_ne hn (Ne.symm hq)) (mul_self_nonneg _)

/-- The shift form that is required to have Lorentz signature. -/
def shiftForm (Ω M : Mat) (μ : ℝ) : Mat := Ω * (M - μ • (1 : Mat))

theorem shiftForm_direction (Ω M : Mat) (μ : ℝ) (s : Vec) :
    shiftForm Ω M μ *ᵥ s = Ω *ᵥ feedbackDirection M μ s := by
  simp only [shiftForm, feedbackDirection, Matrix.mulVec_mulVec]

theorem shiftForm_energy (Ω M : Mat) (μ : ℝ) (s : Vec) :
    pairing (shiftForm Ω M μ) s s = pairing Ω s (feedbackDirection M μ s) := by
  simp only [pairing, shiftForm_direction]

theorem rationalFeedback_correction (Ω M : Mat) (μ : ℝ) (s : Vec) :
    Ω * (rationalFeedback Ω M μ s - μ • (1 : Mat)) =
      -correction (shiftForm Ω M μ) s := by
  simp only [rationalFeedback, correction, shiftForm_energy,
    neg_add, neg_neg, Matrix.mul_sub, Matrix.mul_smul,
    Matrix.mul_vecMulVec, shiftForm_direction]
  unfold shiftForm
  simp only [Matrix.mul_sub, Matrix.mul_smul, Matrix.mul_one]
  module

theorem correction_kills_direction (S : Mat) (s : Vec)
    (ht : pairing S s s ≠ 0) : correction S s *ᵥ s = 0 := by
  simp only [correction, Matrix.add_mulVec, Matrix.neg_mulVec,
    Matrix.smul_mulVec, Matrix.vecMulVec_mulVec, op_smul_eq_smul]
  rw [dotProduct_comm (S *ᵥ s) s]
  change -(S *ᵥ s) + (pairing S s s)⁻¹ • (pairing S s s • (S *ᵥ s)) = 0
  rw [smul_smul, inv_mul_cancel₀ ht, one_smul, neg_add_cancel]

theorem rationalFeedback_selfadjoint (Ω M : Mat) (μ : ℝ) (s : Vec)
    (hΩ : Ω.transpose = Ω) (hM : M.transpose * Ω = Ω * M) :
    (Ω * rationalFeedback Ω M μ s).transpose = Ω * rationalFeedback Ω M μ s := by
  simp only [rationalFeedback, Matrix.mul_sub, Matrix.mul_smul,
    Matrix.mul_vecMulVec, Matrix.transpose_sub, Matrix.transpose_smul,
    Matrix.transpose_mul, Matrix.transpose_vecMulVec, hΩ, hM]

theorem selfadjoint_pairing (Ω F : Mat) (hΩ : Ω.transpose = Ω)
    (hF : (Ω * F).transpose = Ω * F) (x y : Vec) :
    pairing Ω (F *ᵥ x) y = pairing Ω x (F *ᵥ y) := by
  rw [pairing_symm Ω hΩ]
  simpa only [pairing, ← Matrix.mulVec_mulVec] using pairing_symm _ hF y x

theorem rationalFeedback_eigenvector (Ω M : Mat) (μ : ℝ) (s : Vec)
    (hΩ0 : Ω.det ≠ 0) (ht : pairing (shiftForm Ω M μ) s s ≠ 0) :
    rationalFeedback Ω M μ s *ᵥ s = μ • s := by
  have he := congrArg (fun A : Mat => A *ᵥ s) (rationalFeedback_correction Ω M μ s)
  rw [← Matrix.mulVec_mulVec, Matrix.neg_mulVec, correction_kills_direction _ _ ht,
    neg_zero] at he
  have hz : Ω *ᵥ (rationalFeedback Ω M μ s *ᵥ s - μ • s) = 0 := by
    simpa only [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] using he
  have hinj := Matrix.mulVec_injective_iff_isUnit.mpr
    ((Matrix.isUnit_iff_isUnit_det Ω).mpr (isUnit_iff_ne_zero.mpr hΩ0))
  exact sub_eq_zero.mp (hinj (hz.trans (Matrix.mulVec_zero Ω).symm))

/-- Rational version of the Lorentz spectral argument. The definite extension
agrees with Q on H, and the feedback is self-adjoint for both forms. -/
theorem lorentz_rational_feedback_real_diagonalizable
    (Ω M : Mat) (μ : ℝ) (s : Vec)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM : M.transpose * Ω = Ω * M)
    (h : LorentzDirection (shiftForm Ω M μ) s) (hs : pairing Ω s s ≠ 0) :
    let F := rationalFeedback Ω M μ s
    let Q := correction (shiftForm Ω M μ) s
    (∃ (b : Module.Basis (Fin 4) ℝ Vec) (ev : Fin 4 → ℝ),
      ∀ i, F *ᵥ b i = ev i • b i) ∧
    (∀ x ∈ complement Ω s, F *ᵥ x ∈ complement Ω s) ∧
    (∀ x ∈ complement Ω s, x ≠ 0 → 0 < pairing Q x x) ∧
    (∀ x y : Vec, pairing Q (F *ᵥ x) y = pairing Q x (F *ᵥ y)) := by
  let F := rationalFeedback Ω M μ s
  let Q := correction (shiftForm Ω M μ) s
  have hF := selfadjoint_pairing Ω F hΩ (rationalFeedback_selfadjoint Ω M μ s hΩ hM)
  have heig : F *ᵥ s = μ • s := rationalFeedback_eigenvector Ω M μ s hΩ0 h.positive.ne'
  have hleft (x : Vec) : pairing Ω s (F *ᵥ x) = μ * pairing Ω s x := by
    rw [← hF s x, heig]
    simp [pairing, smul_dotProduct]
  have hQ (x y : Vec) : pairing Q x y =
      μ * pairing Ω x y - pairing Ω x (F *ᵥ y) := by
    have he := congrArg (fun A : Mat => pairing A x y)
      (rationalFeedback_correction Ω M μ s)
    simp only [pairing, ← Matrix.mulVec_mulVec, Matrix.sub_mulVec,
      Matrix.mulVec_sub, Matrix.mulVec_smul, Matrix.smul_mulVec, Matrix.one_mulVec,
      Matrix.neg_mulVec, dotProduct_sub, dotProduct_smul, dotProduct_neg, smul_eq_mul] at he
    dsimp only [Q, F, pairing]
    linarith
  have hQF (x y : Vec) : pairing Q (F *ᵥ x) y = pairing Q x (F *ᵥ y) := by
    rw [hQ, hQ, hF x y, hF x (F *ᵥ y)]
  refine ⟨?_, ?_, ?_, hQF⟩
  · apply eigenbasis_of_positive_pairing (augmentedCorrection Ω (shiftForm Ω M μ) s) F
      (augmentedCorrection_posDef Ω _ s hΩ h hs)
    intro x y
    rw [augmentedCorrection_pairing _ _ _ _ _ hΩ,
      augmentedCorrection_pairing _ _ _ _ _ hΩ, hleft, hleft]
    rw [show pairing (correction (shiftForm Ω M μ) s) (F *ᵥ x) y =
      pairing (correction (shiftForm Ω M μ) s) x (F *ᵥ y) from hQF x y]
    ring
  · intro x hx
    change pairing Ω s (F *ᵥ x) = 0
    rw [hleft, show pairing Ω s x = 0 from hx, mul_zero]
  · exact fun x hx hx0 => correction_positive_on_complement Ω _ s h hs x hx hx0

theorem normalized_outer_product (Ω : Mat) (h : Vec) (t₂ : ℝ) (ht : 0 < t₂) :
    vecMulVec ((Real.sqrt t₂)⁻¹ • h) (Ω *ᵥ ((Real.sqrt t₂)⁻¹ • h)) =
      t₂⁻¹ • vecMulVec h (Ω *ᵥ h) := by
  have he : (Real.sqrt t₂)⁻¹ * (Real.sqrt t₂)⁻¹ = t₂⁻¹ := by
    rw [← pow_two, inv_pow, Real.sq_sqrt ht.le]
  rw [Matrix.mulVec_smul, Matrix.smul_vecMulVec, Matrix.vecMulVec_smul, smul_smul, he]

theorem normalized_feedback_eq_rational (Ω M : Mat) (μ : ℝ) (s : Vec)
    (ht : 0 < pairing Ω s (feedbackDirection M μ s)) :
    M - vecMulVec (normalizedDirection Ω M μ s) (Ω *ᵥ normalizedDirection Ω M μ s) =
      rationalFeedback Ω M μ s := by
  unfold normalizedDirection rationalFeedback
  rw [normalized_outer_product Ω _ _ ht]

/-- The Lorentz lemma, with the normalized direction used in Theorem A.
The conclusion includes the invariant definite complement and its
self-adjointness, as well as the real eigenbasis. -/
theorem lorentz_feedback_real_diagonalizable
    (Ω M : Mat) (μ : ℝ) (s : Vec)
    (hΩ : Ω.transpose = Ω) (hΩ0 : Ω.det ≠ 0)
    (hM : M.transpose * Ω = Ω * M)
    (h : LorentzDirection (shiftForm Ω M μ) s) (hs : pairing Ω s s ≠ 0) :
    let u := normalizedDirection Ω M μ s
    let F := M - vecMulVec u (Ω *ᵥ u)
    let Q := correction (shiftForm Ω M μ) s
    (∃ (b : Module.Basis (Fin 4) ℝ Vec) (ev : Fin 4 → ℝ),
      ∀ i, F *ᵥ b i = ev i • b i) ∧
    (∀ x ∈ complement Ω s, F *ᵥ x ∈ complement Ω s) ∧
    (∀ x ∈ complement Ω s, x ≠ 0 → 0 < pairing Q x x) ∧
    (∀ x y : Vec, pairing Q (F *ᵥ x) y = pairing Q x (F *ᵥ y)) := by
  have ht : 0 < pairing Ω s (feedbackDirection M μ s) := by
    rw [← shiftForm_energy]
    exact h.positive
  dsimp only
  rw [normalized_feedback_eq_rational Ω M μ s ht]
  exact lorentz_rational_feedback_real_diagonalizable Ω M μ s hΩ hΩ0 hM h hs

/-- Every vector has a unique decomposition into the positive line and H. -/
theorem complement_unique_decomposition (Ω : Mat) (s x : Vec)
    (hs : pairing Ω s s ≠ 0) :
    ∃! α : ℝ, x - α • s ∈ complement Ω s := by
  refine ⟨pairing Ω s x / pairing Ω s s,
    transversePart_orthogonal Ω s x hs, ?_⟩
  intro α hα
  apply (eq_div_iff hs).mpr
  have he : pairing Ω s x - α * pairing Ω s s = 0 := by
    simpa only [mem_complement, pairing, Matrix.mulVec_sub, Matrix.mulVec_smul,
      dotProduct_sub, dotProduct_smul, smul_eq_mul] using hα
  linarith

/-- The matrix kernel, not just the quadratic zero set, is the positive line. -/
theorem correction_kernel_iff (S : Mat) (s x : Vec) (h : LorentzDirection S s) :
    correction S s *ᵥ x = 0 ↔ ∃ α : ℝ, x = α • s := by
  constructor
  · intro hx
    apply (correction_zero_iff S s h x).mp
    simp [pairing, hx]
  · rintro ⟨α, rfl⟩
    rw [Matrix.mulVec_smul, correction_kills_direction S s h.positive.ne', smul_zero]

end Maxrank444.Real.Lorentz
