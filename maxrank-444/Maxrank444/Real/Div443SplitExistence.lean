module

public import Maxrank444.Real.Div443SplitFeedback
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.CategoryTheory.Types.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.Polynomial.SpecificDegree
import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Tactic

/-!
# Algebraic steps toward split-feedback existence

This file proves the quartic factorization, both cyclic-algebra models,
square roots of units and prescribed-root targets, the adjugate secular
determinant formula with a degree-at-most-three correction, and finite
exclusion of bad scalings near one.

The identification of the secular correction with the cubic-coefficient
pairing in cyclic coordinates is not yet proved. Neither the open-set
construction of a split-feedback witness nor the unconditional division
rank bound is asserted here.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real.Div443
open Matrix Polynomial

/-- An irreducible factor of a real polynomial without real roots is quadratic. -/
theorem irreducible_factor_natDegree_two (m q : ℝ[X])
    (hn : ∀ r : ℝ, m.eval r ≠ 0) (hq : Irreducible q) (hd : q ∣ m) :
    q.natDegree = 2 := by
  have hpos := hq.natDegree_pos
  have hle := hq.natDegree_le_two
  have hne : q.natDegree ≠ 1 := by
    intro h
    obtain ⟨r, hr⟩ := exists_root_of_natDegree_eq_one h
    exact hn r (eval_eq_zero_of_dvd_of_eval_eq_zero hd hr)
  omega

/-- Every monic quartic without real roots is a product of monic irreducible
quadratics. The factors are allowed to coincide. -/
theorem no_real_roots_quartic_factorization (m : ℝ[X])
    (hm : m.Monic) (hdeg : m.natDegree = 4)
    (hn : ∀ r : ℝ, m.eval r ≠ 0) :
    ∃ q₁ q₂ : ℝ[X], m = q₁ * q₂ ∧ q₁.Monic ∧ q₂.Monic ∧
      Irreducible q₁ ∧ Irreducible q₂ ∧
      q₁.natDegree = 2 ∧ q₂.natDegree = 2 ∧
      (∀ r : ℝ, q₁.eval r ≠ 0) ∧ (∀ r : ℝ, q₂.eval r ≠ 0) := by
  obtain ⟨q₁, hmon, hirr, hdvd⟩ := exists_monic_irreducible_factor m
    (not_isUnit_of_natDegree_pos m (by omega))
  have htwo := irreducible_factor_natDegree_two m q₁ hn hirr hdvd
  obtain ⟨q₂, heq⟩ := hdvd
  have hm₂ : q₂.Monic := hmon.of_mul_monic_left (heq ▸ hm)
  have htwo₂ : q₂.natDegree = 2 := by
    have h := natDegree_mul hmon.ne_zero hm₂.ne_zero
    rw [← heq, hdeg, htwo] at h
    omega
  have hn₁ : ∀ r : ℝ, q₁.eval r ≠ 0 := by
    intro r hr
    apply hn r
    simp [heq, hr]
  have hn₂ : ∀ r : ℝ, q₂.eval r ≠ 0 := by
    intro r hr
    apply hn r
    simp [heq, hr]
  have hi₂ : Irreducible q₂ :=
    irreducible_of_degree_le_three_of_not_isRoot
      (by simp [htwo₂]) hn₂
  exact ⟨q₁, q₂, heq, hmon, hm₂, hirr, hi₂, htwo, htwo₂, hn₁, hn₂⟩

/-- Distinct monic irreducible quadratics are coprime. -/
theorem quadratic_factors_isCoprime (q₁ q₂ : ℝ[X])
    (hm₁ : q₁.Monic) (hm₂ : q₂.Monic) (hi₁ : Irreducible q₁)
    (hd₁ : q₁.natDegree = 2) (hd₂ : q₂.natDegree = 2) (hne : q₁ ≠ q₂) :
    IsCoprime q₁ q₂ := by
  apply hi₁.coprime_iff_not_dvd.mpr
  intro hd
  exact hne (eq_of_monic_of_dvd_of_natDegree_le hm₁ hm₂ hd (by omega)).symm

/-- Evaluation at a complex root identifies a quadratic field with `ℂ`. -/
def quadraticComplexEquiv (q : ℝ[X]) (hi : Irreducible q)
    (hdeg : q.natDegree = 2) (α : ℂ) (hα : aeval α q = 0) :
    AdjoinRoot q ≃ₐ[ℝ] ℂ := by
  letI : Fact (Irreducible q) := ⟨hi⟩
  let b := AdjoinRoot.powerBasis hi.ne_zero
  letI : FiniteDimensional ℝ (AdjoinRoot q) :=
    Module.Finite.of_basis b.basis
  let f := AdjoinRoot.liftAlgHom q (Algebra.ofId ℝ ℂ) α hα
  have hdim : Module.finrank ℝ (AdjoinRoot q) = Module.finrank ℝ ℂ := by
    rw [Module.finrank_eq_card_basis b.basis]
    simp [b, AdjoinRoot.powerBasis, hdeg, Complex.finrank_real_complex]
  exact AlgEquiv.ofBijective f ⟨f.injective,
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (f := f.toLinearMap) hdim).mp f.injective⟩

/-- Chinese remaindering in algebra form, with the quotient maps explicit. -/
def coprimeAdjoinRootEquiv (q₁ q₂ : ℝ[X])
    (hm₁ : q₁.Monic) (hm₂ : q₂.Monic) (hc : IsCoprime q₁ q₂) :
    AdjoinRoot (q₁*q₂) ≃ₐ[ℝ] AdjoinRoot q₁ × AdjoinRoot q₂ := by
  let f₁ := AdjoinRoot.algHomOfDvd ℝ (q₁*q₂) q₁ (dvd_mul_right q₁ q₂)
  let f₂ := AdjoinRoot.algHomOfDvd ℝ (q₁*q₂) q₂ (dvd_mul_left q₂ q₁)
  let f := f₁.prod f₂
  have hf₁ (p : ℝ[X]) : f₁ (AdjoinRoot.mk (q₁*q₂) p) = AdjoinRoot.mk q₁ p := by
    change aeval (AdjoinRoot.root q₁) p = _
    exact AdjoinRoot.aeval_eq _
  have hf₂ (p : ℝ[X]) : f₂ (AdjoinRoot.mk (q₁*q₂) p) = AdjoinRoot.mk q₂ p := by
    change aeval (AdjoinRoot.root q₂) p = _
    exact AdjoinRoot.aeval_eq _
  letI : FiniteDimensional ℝ (AdjoinRoot q₁) :=
    Module.Finite.of_basis (AdjoinRoot.powerBasis hm₁.ne_zero).basis
  letI : FiniteDimensional ℝ (AdjoinRoot q₂) :=
    Module.Finite.of_basis (AdjoinRoot.powerBasis hm₂.ne_zero).basis
  letI : FiniteDimensional ℝ (AdjoinRoot (q₁*q₂)) :=
    Module.Finite.of_basis (AdjoinRoot.powerBasis (hm₁.mul hm₂).ne_zero).basis
  have hi : Function.Injective f.toLinearMap := by
    apply (LinearMap.ker_eq_bot (f := f.toLinearMap)).mp
    apply Submodule.ext
    intro z
    simp only [LinearMap.mem_ker, Submodule.mem_bot]
    constructor
    · intro hz
      obtain ⟨p, rfl⟩ := AdjoinRoot.mk_surjective z
      apply AdjoinRoot.mk_eq_zero.mpr
      apply hc.mul_dvd
      · apply AdjoinRoot.mk_eq_zero.mp
        rw [← hf₁ p]
        exact congrArg Prod.fst hz
      · apply AdjoinRoot.mk_eq_zero.mp
        rw [← hf₂ p]
        exact congrArg Prod.snd hz
    · rintro rfl
      exact map_zero _
  have hdim : Module.finrank ℝ (AdjoinRoot (q₁*q₂)) =
      Module.finrank ℝ (AdjoinRoot q₁ × AdjoinRoot q₂) := by
    simp only [Module.finrank_prod]
    rw [Module.finrank_eq_card_basis (AdjoinRoot.powerBasis (hm₁.mul hm₂).ne_zero).basis,
      Module.finrank_eq_card_basis (AdjoinRoot.powerBasis hm₁.ne_zero).basis,
      Module.finrank_eq_card_basis (AdjoinRoot.powerBasis hm₂.ne_zero).basis]
    simpa using natDegree_mul hm₁.ne_zero hm₂.ne_zero
  exact AlgEquiv.ofBijective f ⟨hi,
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (f := f.toLinearMap) hdim).mp hi⟩

/-- The distinct-factor model evaluates at one root of each quadratic. -/
def distinctQuadraticModel (q₁ q₂ : ℝ[X])
    (hm₁ : q₁.Monic) (hm₂ : q₂.Monic)
    (hi₁ : Irreducible q₁) (hi₂ : Irreducible q₂)
    (hd₁ : q₁.natDegree = 2) (hd₂ : q₂.natDegree = 2)
    (hne : q₁ ≠ q₂) (α₁ α₂ : ℂ)
    (hα₁ : aeval α₁ q₁ = 0) (hα₂ : aeval α₂ q₂ = 0) :
    AdjoinRoot (q₁*q₂) ≃ₐ[ℝ] ℂ × ℂ :=
  (coprimeAdjoinRootEquiv q₁ q₂ hm₁ hm₂
    (quadratic_factors_isCoprime q₁ q₂ hm₁ hm₂ hi₁ hd₁ hd₂ hne)).trans
    (AlgEquiv.prodCongr (quadraticComplexEquiv q₁ hi₁ hd₁ α₁ hα₁)
      (quadraticComplexEquiv q₂ hi₂ hd₂ α₂ hα₂))

/-- Evaluation together with the first derivative, as an algebra map. -/
def complexJet (α : ℂ) : ℝ[X] →ₐ[ℝ] DualNumber ℂ where
  toFun p := dualMk (aeval α p) (aeval α p.derivative)
  map_zero' := by apply TrivSqZeroExt.ext <;> simp [dualMk]
  map_one' := by apply TrivSqZeroExt.ext <;> simp [dualMk]
  map_add' p q := by
    apply TrivSqZeroExt.ext <;> simp [dualMk, Polynomial.derivative_add]
  map_mul' p q := by
    apply TrivSqZeroExt.ext <;>
      simp [dualMk, Polynomial.derivative_mul, smul_eq_mul, add_comm]
  commutes' r := by
    apply TrivSqZeroExt.ext <;> simp [dualMk, TrivSqZeroExt.algebraMap_eq_inl']

/-- The derivative of an irreducible real polynomial is nonzero at its roots. -/
theorem irreducible_derivative_aeval_ne_zero (q : ℝ[X]) (hi : Irreducible q)
    (α : ℂ) (hα : aeval α q = 0) : aeval α q.derivative ≠ 0 := by
  have hc := ((Polynomial.separable_def q).mp hi.separable).map (aeval α).toRingHom
  rcases hc.ne_zero_or_ne_zero with h | h
  · exact (h hα).elim
  · exact h

/-- Vanishing of the first jet is exactly divisibility by the repeated quadratic. -/
theorem complexJet_eq_zero_iff (q : ℝ[X]) (hi : Irreducible q)
    (α : ℂ) (hα : aeval α q = 0) (p : ℝ[X]) :
    complexJet α p = 0 ↔ q^2 ∣ p := by
  constructor
  · intro hp
    have hp₀ : aeval α p = 0 := by
      simpa [complexJet, dualMk] using congrArg TrivSqZeroExt.fst hp
    have hp₁ : aeval α p.derivative = 0 := by
      simpa [complexJet, dualMk] using congrArg TrivSqZeroExt.snd hp
    obtain ⟨s, rfl⟩ := (hi.dvd_iff_aeval_eq_zero hα).mp hp₀
    have hs : aeval α s = 0 := by
      have hd := irreducible_derivative_aeval_ne_zero q hi α hα
      simpa [Polynomial.derivative_mul, hα, hd] using hp₁
    obtain ⟨r, hr⟩ := (hi.dvd_iff_aeval_eq_zero hα).mp hs
    exact ⟨r, by rw [hr, pow_two, mul_assoc]⟩
  · rintro ⟨s, rfl⟩
    apply TrivSqZeroExt.ext <;>
      simp [complexJet, dualMk, Polynomial.derivative_mul, pow_two, hα]

/-- The defective cyclic model, given by evaluation and differentiation. -/
def repeatedQuadraticModel (q : ℝ[X]) (hm : q.Monic) (hi : Irreducible q)
    (hdeg : q.natDegree = 2) (α : ℂ) (hα : aeval α q = 0) :
    AdjoinRoot (q^2) ≃ₐ[ℝ] DualNumber ℂ := by
  let f : AdjoinRoot (q^2) →ₐ[ℝ] DualNumber ℂ :=
    Ideal.Quotient.liftₐ (Ideal.span {q^2}) (complexJet α) (fun p hp =>
      (complexJet_eq_zero_iff q hi α hα p).mpr (Ideal.mem_span_singleton.mp hp))
  have hf (p : ℝ[X]) : f (AdjoinRoot.mk (q^2) p) = complexJet α p := rfl
  letI : FiniteDimensional ℝ (AdjoinRoot (q^2)) :=
    Module.Finite.of_basis (AdjoinRoot.powerBasis (hm.pow 2).ne_zero).basis
  letI : FiniteDimensional ℝ (DualNumber ℂ) :=
    inferInstanceAs (FiniteDimensional ℝ (ℂ × ℂ))
  have hinj : Function.Injective f.toLinearMap := by
    apply (LinearMap.ker_eq_bot (f := f.toLinearMap)).mp
    apply Submodule.ext
    intro z
    simp only [LinearMap.mem_ker, Submodule.mem_bot]
    constructor
    · intro hz
      obtain ⟨p, rfl⟩ := AdjoinRoot.mk_surjective z
      apply AdjoinRoot.mk_eq_zero.mpr
      apply (complexJet_eq_zero_iff q hi α hα p).mp
      exact hz
    · rintro rfl
      exact map_zero _
  have hdim : Module.finrank ℝ (AdjoinRoot (q^2)) =
      Module.finrank ℝ (DualNumber ℂ) := by
    rw [Module.finrank_eq_card_basis (AdjoinRoot.powerBasis (hm.pow 2).ne_zero).basis]
    simp only [Fintype.card_fin]
    change (q^2).natDegree = Module.finrank ℝ (ℂ × ℂ)
    simp [Polynomial.natDegree_pow, hdeg, Module.finrank_prod, Complex.finrank_real_complex]
  exact AlgEquiv.ofBijective f ⟨hinj,
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (f := f.toLinearMap) hdim).mp hinj⟩

/-- The defective-model equivalence is the first-derivative evaluation map. -/
@[simp] theorem repeatedQuadraticModel_mk (q : ℝ[X]) (hm : q.Monic)
    (hi : Irreducible q) (hdeg : q.natDegree = 2) (α : ℂ)
    (hα : aeval α q = 0) (p : ℝ[X]) :
    repeatedQuadraticModel q hm hi hdeg α hα (AdjoinRoot.mk (q^2) p) =
      dualMk (aeval α p) (aeval α p.derivative) := rfl

/-- Both cyclic quartic models, including the defective case, exist without
any additional model-identification hypothesis. -/
theorem no_real_roots_quartic_model (m : ℝ[X]) (hm : m.Monic)
    (hdeg : m.natDegree = 4) (hn : ∀ r : ℝ, m.eval r ≠ 0) :
    Nonempty (AdjoinRoot m ≃ₐ[ℝ] ℂ × ℂ) ∨
      Nonempty (AdjoinRoot m ≃ₐ[ℝ] DualNumber ℂ) := by
  obtain ⟨q₁, q₂, he, hm₁, hm₂, hi₁, hi₂, hd₁, hd₂, _, _⟩ :=
    no_real_roots_quartic_factorization m hm hdeg hn
  obtain ⟨α₁, hα₁⟩ := IsAlgClosed.exists_aeval_eq_zero ℂ q₁
    (Polynomial.degree_pos_of_irreducible hi₁).ne'
  by_cases hq : q₁ = q₂
  · right
    have he' : m = q₁^2 := by simpa only [← hq, pow_two] using he
    exact ⟨(AdjoinRoot.algEquivOfEq ℝ m (q₁^2) he').trans
      (repeatedQuadraticModel q₁ hm₁ hi₁ hd₁ α₁ hα₁)⟩
  · left
    obtain ⟨α₂, hα₂⟩ := IsAlgClosed.exists_aeval_eq_zero ℂ q₂
      (Polynomial.degree_pos_of_irreducible hi₂).ne'
    exact ⟨(AdjoinRoot.algEquivOfEq ℝ m (q₁*q₂) he).trans
      (distinctQuadraticModel q₁ q₂ hm₁ hm₂ hi₁ hi₂ hd₁ hd₂ hq α₁ α₂ hα₁ hα₂)⟩

/-- Square roots of units in a quartic quotient without real roots. -/
theorem quartic_unit_has_square_root (m : ℝ[X]) (hm : m.Monic)
    (hdeg : m.natDegree = 4) (hn : ∀ r : ℝ, m.eval r ≠ 0)
    (a : AdjoinRoot m) (ha : IsUnit a) : ∃ u : AdjoinRoot m, u^2 = a := by
  apply unit_square_roots_of_model _ a ha
  rcases no_real_roots_quartic_model m hm hdeg hn with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
  · exact Or.inl ⟨e.toRingEquiv⟩
  · exact Or.inr ⟨e.toRingEquiv⟩

/-- The prescribed-root square root is itself a unit. No model premise remains. -/
theorem quartic_prescribed_roots_square_root (m : ℝ[X]) (hm : m.Monic)
    (hdeg : m.natDegree = 4) (hn : ∀ r : ℝ, m.eval r ≠ 0)
    (κ : (AdjoinRoot m)ˣ) (roots : Fin 4 → ℝ) :
    ∃ u : AdjoinRoot m, IsUnit u ∧
      u^2 = (↑κ⁻¹ : AdjoinRoot m) *
        ∏ i : Fin 4, (AdjoinRoot.root m - algebraMap ℝ (AdjoinRoot m) (roots i)) := by
  have hmz : aeval (AdjoinRoot.root m) m = 0 := by simp [AdjoinRoot.aeval_eq]
  have ht := (Units.isUnit κ⁻¹).mul
    (prescribed_real_roots_isUnit (AdjoinRoot.root m) m hmz hn roots)
  obtain ⟨u, hu⟩ := quartic_unit_has_square_root m hm hdeg hn _ ht
  refine ⟨u, ?_, hu⟩
  apply isUnit_of_mul_isUnit_left (y := u)
  simpa only [← pow_two, hu] using ht

/-- Nonsingularity of an associative pairing forces its multiplier to be a unit. -/
theorem pairing_multiplier_isUnit {𝓡 : Type*} [CommRing 𝓡] [Algebra ℝ 𝓡]
    [FiniteDimensional ℝ 𝓡] (φ : 𝓡 →ₗ[ℝ] ℝ) (κ : 𝓡)
    (hnd : ∀ v : 𝓡, v ≠ 0 → ∃ w : 𝓡, φ (κ*v*w) ≠ 0) : IsUnit κ := by
  let L := LinearMap.mulLeft ℝ κ
  have hi : Function.Injective L := by
    apply LinearMap.ker_eq_bot.mp
    apply LinearMap.ker_eq_bot'.mpr
    intro v hv
    by_contra hne
    obtain ⟨w, hw⟩ := hnd v hne
    have hzero : κ*v = 0 := hv
    exact hw (by rw [hzero, zero_mul, map_zero])
  have hs : Function.Surjective L :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank rfl).mp hi
  obtain ⟨w, hw⟩ := hs 1
  exact isUnit_iff_exists_inv.mpr ⟨w, hw⟩

/-- The rank-one determinant identity over a field, in adjugate form. -/
theorem det_add_vecMulVec_of_det_ne_zero
    {n : Type*} [Fintype n] [DecidableEq n]
    (M : Matrix n n ℝ) (u v : n → ℝ) (hd : M.det ≠ 0) :
    (M + vecMulVec u v).det = M.det + v ⬝ᵥ (M.adjugate *ᵥ u) := by
  have hunit : IsUnit M.det := isUnit_iff_ne_zero.mpr hd
  have hf : M + vecMulVec u v = M * (1 + vecMulVec (M⁻¹ *ᵥ u) v) := by
    rw [Matrix.mul_add, Matrix.mul_one, Matrix.mul_vecMulVec,
      Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M hunit, Matrix.one_mulVec]
  rw [hf, Matrix.det_mul, vecMulVec_eq Unit,
    Matrix.det_one_add_replicateCol_mul_replicateRow, Matrix.inv_def,
    Ring.inverse_eq_inv, Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul]
  field_simp

/-- The polynomial correction in the secular determinant formula. -/
def secularPolynomial (A : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ) : ℝ[X] :=
  (Polynomial.C ∘ v) ⬝ᵥ ((charmatrix A).adjugate *ᵥ (Polynomial.C ∘ u))

theorem eval_secularPolynomial (A : Matrix (Fin 4) (Fin 4) ℝ)
    (u v : Fin 4 → ℝ) (t : ℝ) :
    (secularPolynomial A u v).eval t =
      v ⬝ᵥ ((Matrix.scalar (Fin 4) t - A).adjugate *ᵥ u) := by
  have he : (charmatrix A).map (Polynomial.evalRingHom t) =
      Matrix.scalar (Fin 4) t - A := by
    ext i j
    by_cases h : i = j <;> simp [charmatrix, Matrix.scalar_apply, h]
  have ha := (Polynomial.evalRingHom t).map_adjugate (charmatrix A)
  change (Polynomial.evalRingHom t) _ = _
  rw [secularPolynomial, RingHom.map_dotProduct]
  have hv : (Polynomial.evalRingHom t) ∘ (Polynomial.C ∘ v) = v := by
    ext i; simp
  have hu : (Polynomial.evalRingHom t) ∘ (Polynomial.C ∘ u) = u := by
    ext i; simp
  have hh : (Polynomial.evalRingHom t) ∘
      ((charmatrix A).adjugate *ᵥ (Polynomial.C ∘ u)) =
      ((charmatrix A).adjugate.map (Polynomial.evalRingHom t)) *ᵥ u := by
    ext i
    simpa only [Function.comp_apply, hu] using
      (Polynomial.evalRingHom t).map_mulVec (charmatrix A).adjugate (Polynomial.C ∘ u) i
  rw [hv, hh]
  change v ⬝ᵥ (((Polynomial.evalRingHom t).mapMatrix (charmatrix A).adjugate) *ᵥ u) = _
  rw [ha]
  change v ⬝ᵥ (((charmatrix A).map (Polynomial.evalRingHom t)).adjugate *ᵥ u) = _
  rw [he]

/-- The secular determinant identity for a real matrix with no real spectrum. -/
theorem charpoly_sub_vecMulVec (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0) (u v : Fin 4 → ℝ) :
    (A - vecMulVec u v).charpoly = A.charpoly + secularPolynomial A u v := by
  apply Polynomial.eq_of_infinite_eval_eq
  have he : ∀ t : ℝ, (A - vecMulVec u v).charpoly.eval t =
      (A.charpoly + secularPolynomial A u v).eval t := by
    intro t
    rw [Polynomial.eval_add, eval_secularPolynomial, Matrix.eval_charpoly,
      Matrix.eval_charpoly]
    have hd : (Matrix.scalar (Fin 4) t - A).det ≠ 0 := by
      simpa only [← Matrix.eval_charpoly] using hn t
    rw [show Matrix.scalar (Fin 4) t - (A - vecMulVec u v) =
      (Matrix.scalar (Fin 4) t - A) + vecMulVec u v by abel]
    exact det_add_vecMulVec_of_det_ne_zero _ u v hd
  simpa only [he, Set.ofPred_true] using (Set.infinite_univ : Set.Infinite (Set.univ : Set ℝ))

/-- The secular correction has degree at most three. -/
theorem secularPolynomial_natDegree_lt (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0) (u v : Fin 4 → ℝ) :
    (secularPolynomial A u v).natDegree < 4 := by
  have he : secularPolynomial A u v = (A - vecMulVec u v).charpoly - A.charpoly := by
    rw [charpoly_sub_vecMulVec A hn u v]
    abel
  rw [he]
  apply Polynomial.IsMonicOfDegree.natDegree_sub_lt (by norm_num)
  · exact ⟨by simp, Matrix.charpoly_monic _⟩
  · exact ⟨by simp, Matrix.charpoly_monic _⟩

/-- R6's scaling obstruction is finite. Coprimality prevents any root of `g`
from being a common root of every member of the family `m + t² h`. -/
theorem finite_bad_scalings (m h g : ℂ[X]) (hg : g ≠ 0) (hc : IsCoprime m h) :
    Set.Finite {t : ℝ | ∃ ζ : ℂ, g.eval ζ = 0 ∧
      m.eval ζ + (t : ℂ)^2 * h.eval ζ = 0} := by
  let P (ζ : ℂ) : ℂ[X] := C (m.eval ζ) + C (h.eval ζ) * X^2
  have hp (ζ : ℂ) : P ζ ≠ 0 := by
    intro hz
    have h₀ := congrArg (fun p : ℂ[X] => p.coeff 0) hz
    have h₂ := congrArg (fun p : ℂ[X] => p.coeff 2) hz
    simp [P] at h₀ h₂
    rcases (hc.map (Polynomial.evalRingHom ζ)).ne_zero_or_ne_zero with hm | hh
    · exact hm h₀
    · exact hh h₂
  have hroots : Set.Finite {ζ : ℂ | g.eval ζ = 0} :=
    Polynomial.finite_setOfPred_isRoot hg
  have hunion : Set.Finite (⋃ ζ ∈ {ζ : ℂ | g.eval ζ = 0},
      {s : ℂ | (P ζ).eval s = 0}) :=
    hroots.biUnion (fun ζ _ => Polynomial.finite_setOfPred_isRoot (hp ζ))
  have hpre := hunion.preimage Complex.ofReal_injective.injOn
  apply hpre.subset
  intro t ht
  obtain ⟨ζ, hgζ, ht⟩ := ht
  exact Set.mem_iUnion.mpr ⟨ζ, Set.mem_iUnion.mpr ⟨hgζ, by
    change (P ζ).eval (t : ℂ) = 0
    simp only [P, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C,
      Polynomial.eval_pow, Polynomial.eval_X]
    simpa only [mul_comm (h.eval ζ) ((t : ℂ)^2)] using ht⟩⟩

/-- Good, nonzero scalings can be chosen arbitrarily close to one. -/
theorem exists_good_scaling_near_one (m h g : ℂ[X]) (hg : g ≠ 0)
    (hc : IsCoprime m h) (ε : ℝ) (hε : 0 < ε) :
    ∃ t : ℝ, |t-1| < ε ∧ t ≠ 0 ∧
      ∀ ζ : ℂ, g.eval ζ = 0 → m.eval ζ + (t : ℂ)^2 * h.eval ζ ≠ 0 := by
  let bad := {t : ℝ | ∃ ζ : ℂ, g.eval ζ = 0 ∧
    m.eval ζ + (t : ℂ)^2 * h.eval ζ = 0}
  have hb : bad.Finite := finite_bad_scalings m h g hg hc
  have hi : (Set.Ioo (1-ε) (1+ε)).Infinite := Set.Ioo_infinite (by linarith)
  obtain ⟨t, ht, hbad⟩ := hi.exists_notMem_finite (hb.insert 0)
  refine ⟨t, ?_, ?_, ?_⟩
  · rw [abs_lt]
    exact ⟨by linarith [ht.1], by linarith [ht.2]⟩
  · intro hzero
    exact hbad (Set.mem_insert_iff.mpr (Or.inl hzero))
  · intro ζ hgζ htζ
    exact hbad (Set.mem_insert_iff.mpr (Or.inr ⟨ζ, hgζ, htζ⟩))


end Maxrank444.Real.Div443
