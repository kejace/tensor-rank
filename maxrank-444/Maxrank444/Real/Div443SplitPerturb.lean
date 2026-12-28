module

public import Mathlib.Basic.Complex.Basic
public import Mathlib.Algebra.DualNumber
public import Mathlib.Algebra.Ring.Equiv
public import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic

/-!
# The two cyclic-algebra models

Square roots of units and nondegenerate associative pairings are proved for
`ℂ × ℂ` and `DualNumber ℂ`, regarded as real algebras. In particular the repeated
quadratic model is included. Identifying a quartic quotient with one of these
models, and the split-feedback existence theorem, are not proved here.
-/

@[expose] public section

namespace Maxrank444.Real.Div443

/-- Every complex number has a square root. -/
theorem complex_has_square_root (a : ℂ) : ∃ r : ℂ, r ^ 2 = a :=
  IsAlgClosed.exists_pow_nat_eq a (by norm_num)

/-- Square roots in the model with two distinct quadratic factors. -/
theorem complex_product_has_square_root (a : ℂ × ℂ) :
    ∃ r : ℂ × ℂ, r ^ 2 = a := by
  obtain ⟨r, hr⟩ := complex_has_square_root a.1
  obtain ⟨s, hs⟩ := complex_has_square_root a.2
  exact ⟨(r, s), Prod.ext hr hs⟩

/-- Constructor retaining the dual-number type during instance inference. -/
def dualMk (a b : ℂ) : DualNumber ℂ :=
  TrivSqZeroExt.inl a + TrivSqZeroExt.inr b

/-- The square-root formula in the repeated-factor model. -/
theorem dual_square_root_formula (r b : ℂ) (hr : r ≠ 0) :
    (dualMk r (b / (2*r))) ^ 2 = dualMk (r^2) b := by
  apply TrivSqZeroExt.ext
  · simp [dualMk, pow_two]
  · simp only [pow_two, TrivSqZeroExt.snd_mul, dualMk,
      TrivSqZeroExt.fst_add, TrivSqZeroExt.snd_add, TrivSqZeroExt.fst_inl,
      TrivSqZeroExt.fst_inr, TrivSqZeroExt.snd_inl, TrivSqZeroExt.snd_inr,
      add_zero, zero_add, smul_eq_mul, op_smul_eq_mul]
    field_simp
    ring

/-- A unit in the dual-complex algebra has a square root in that same algebra. -/
theorem dual_complex_unit_has_square_root (a : DualNumber ℂ) (ha : IsUnit a) :
    ∃ r : DualNumber ℂ, r ^ 2 = a := by
  have hfst : a.fst ≠ 0 := isUnit_iff_ne_zero.mp
    (TrivSqZeroExt.isUnit_iff_isUnit_fst.mp ha)
  obtain ⟨r, hr⟩ := complex_has_square_root a.fst
  have hr0 : r ≠ 0 := by
    intro hz
    exact hfst (by simpa [hz] using hr.symm)
  refine ⟨dualMk r (a.snd / (2*r)), ?_⟩
  rw [dual_square_root_formula r a.snd hr0, hr]
  apply TrivSqZeroExt.ext <;> simp [dualMk]

/-- Transfer square roots along a supplied ring identification. -/
theorem unit_square_roots_transport {A B : Type*} [CommRing A] [CommRing B]
    (e : A ≃+* B) (hB : ∀ b : B, IsUnit b → ∃ r : B, r ^ 2 = b)
    (a : A) (ha : IsUnit a) : ∃ r : A, r ^ 2 = a := by
  obtain ⟨r, hr⟩ := hB (e a) (ha.map e)
  refine ⟨e.symm r, e.injective ?_⟩
  simpa only [map_pow, RingEquiv.apply_symm_apply] using hr

/-- Either cyclic-algebra model suffices for the square-root step; this theorem
requires the model identification as data rather than assuming it silently. -/
theorem unit_square_roots_of_model {A : Type*} [CommRing A]
    (hmodel : Nonempty (A ≃+* (ℂ × ℂ)) ∨ Nonempty (A ≃+* DualNumber ℂ))
    (a : A) (ha : IsUnit a) : ∃ r : A, r ^ 2 = a := by
  rcases hmodel with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
  · exact unit_square_roots_transport e (fun b _ => complex_product_has_square_root b) a ha
  · exact unit_square_roots_transport e dual_complex_unit_has_square_root a ha

/-- An explicit real functional on the simple model. -/
def productPhi (z : ℂ × ℂ) : ℝ := z.1.re + z.2.re

/-- An explicit real functional on the defective model. -/
def dualPhi (z : DualNumber ℂ) : ℝ := z.snd.re

/-- The simple-model associative pairing is nondegenerate. -/
theorem product_pairing_nondegenerate (z : ℂ × ℂ) (hz : z ≠ 0) :
    ∃ w : ℂ × ℂ, productPhi (z*w) ≠ 0 := by
  by_cases ha : z.1 = 0
  · have hb : z.2 ≠ 0 := by
      intro hb
      exact hz (Prod.ext ha hb)
    refine ⟨(0, z.2⁻¹), ?_⟩
    simp [productPhi, mul_inv_cancel₀ hb]
  · refine ⟨(z.1⁻¹, 0), ?_⟩
    simp [productPhi, mul_inv_cancel₀ ha]

/-- Nondegeneracy also holds on the nilpotent ideal of the defective model. -/
theorem dual_pairing_nondegenerate (z : DualNumber ℂ) (hz : z ≠ 0) :
    ∃ w : DualNumber ℂ, dualPhi (z*w) ≠ 0 := by
  by_cases ha : z.fst = 0
  · have hb : z.snd ≠ 0 := by
      intro hb
      exact hz (TrivSqZeroExt.ext ha hb)
    refine ⟨dualMk z.snd⁻¹ 0, ?_⟩
    simp [dualPhi, dualMk, TrivSqZeroExt.snd_mul, ha, mul_inv_cancel₀ hb,
      smul_eq_mul]
  · refine ⟨dualMk 0 z.fst⁻¹, ?_⟩
    simp [dualPhi, dualMk, TrivSqZeroExt.snd_mul, mul_inv_cancel₀ ha,
      smul_eq_mul]

/-- Multiplying either model's associative pairing by a unit preserves
nondegeneracy. This is the elementary `κ` step. -/
theorem twisted_pairing_nondegenerate {A : Type*} [CommRing A]
    (φ : A → ℝ) (hφ : ∀ z : A, z ≠ 0 → ∃ w, φ (z*w) ≠ 0)
    (κ : Aˣ) (v : A) (hv : v ≠ 0) : ∃ w, φ ((κ : A)*v*w) ≠ 0 := by
  apply hφ
  intro hzero
  apply hv
  have hh := congrArg (fun z : A => (↑κ⁻¹ : A) * z) hzero
  simpa only [← mul_assoc, Units.inv_mul, one_mul, mul_zero] using hh

/-- Associativity is an exact identity, including in the defective model. -/
theorem associative_pairing_identity {A : Type*} [CommRing A]
    (φ : A → ℝ) (κ v w z : A) : φ (κ*(v*z)*w) = φ (κ*v*(z*w)) := by
  congr 1
  ring

/-- Symmetry uses commutativity of the cyclic algebra. -/
theorem associative_pairing_symmetric {A : Type*} [CommRing A]
    (φ : A → ℝ) (κ v w : A) : φ (κ*v*w) = φ (κ*w*v) := by
  congr 1
  ring

/-- The linear identification defined by an associative functional. -/
def pairingMap {A : Type*} [CommRing A] [Algebra ℝ A]
    (φ : A →ₗ[ℝ] ℝ) : A →ₗ[ℝ] Module.Dual ℝ A where
  toFun u :=
    { toFun := fun v => φ (u*v)
      map_add' := fun v w => by simp [mul_add]
      map_smul' := fun t v => by simp }
  map_add' u v := by ext w; simp [add_mul]
  map_smul' t u := by ext w; simp

/-- A nondegenerate associative pairing identifies a finite-dimensional
commutative real algebra with its real dual. -/
theorem pairingMap_bijective {A : Type*} [CommRing A] [Algebra ℝ A]
    [FiniteDimensional ℝ A] (φ : A →ₗ[ℝ] ℝ)
    (hφ : ∀ u : A, u ≠ 0 → ∃ v, φ (u*v) ≠ 0) :
    Function.Bijective (pairingMap φ) := by
  have hi : Function.Injective (pairingMap φ) := by
    apply (LinearMap.ker_eq_bot).mp
    ext u
    simp only [LinearMap.mem_ker, Submodule.mem_bot]
    constructor
    · intro hu
      by_contra hne
      obtain ⟨v, hv⟩ := hφ u hne
      exact hv (LinearMap.congr_fun hu v)
    · intro hu
      exact hu ▸ map_zero _
  exact ⟨hi, (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (Subspace.dual_finrank_eq.symm)).mp hi⟩

/-- Every real functional has a unique multiplier `κ`. This proves the
representation step once a nondegenerate reference functional is available. -/
theorem exists_unique_pairing_multiplier {A : Type*} [CommRing A] [Algebra ℝ A]
    [FiniteDimensional ℝ A] (φ ℓ : A →ₗ[ℝ] ℝ)
    (hφ : ∀ u : A, u ≠ 0 → ∃ v, φ (u*v) ≠ 0) :
    ∃! κ : A, ∀ v, ℓ v = φ (κ*v) := by
  obtain ⟨κ, hκ⟩ := (pairingMap_bijective φ hφ).2 ℓ
  refine ⟨κ, fun v => (LinearMap.congr_fun hκ v).symm, ?_⟩
  intro κ' hκ'
  apply (pairingMap_bijective φ hφ).1
  apply LinearMap.ext
  intro v
  exact (hκ' v).symm.trans (LinearMap.congr_fun hκ v).symm

/-- The bilinear form is recovered from its value against the unit. -/
theorem associative_form_recovery {A : Type*} [CommRing A]
    (Ω : A → A → ℝ)
    (hΩ : ∀ a v w, Ω (a*v) w = Ω v (a*w)) (v w : A) :
    Ω v w = Ω 1 (v*w) := by
  simpa only [mul_one] using hΩ v 1 w

/-- Combining functional representation with associativity gives the exact
`φ (κ*v*w)` formula for a supplied linear unit-evaluation functional. -/
theorem associative_form_representation {A : Type*} [CommRing A] [Algebra ℝ A]
    [FiniteDimensional ℝ A] (φ ℓ : A →ₗ[ℝ] ℝ)
    (hφ : ∀ u : A, u ≠ 0 → ∃ v, φ (u*v) ≠ 0)
    (Ω : A → A → ℝ) (hΩ : ∀ a v w, Ω (a*v) w = Ω v (a*w))
    (hℓ : ∀ v, ℓ v = Ω 1 v) :
    ∃ κ : A, ∀ v w, Ω v w = φ (κ*v*w) := by
  obtain ⟨κ, hκ, _⟩ := exists_unique_pairing_multiplier φ ℓ hφ
  refine ⟨κ, fun v w => ?_⟩
  rw [associative_form_recovery Ω hΩ, ← hℓ, hκ, mul_assoc]


end Maxrank444.Real.Div443
