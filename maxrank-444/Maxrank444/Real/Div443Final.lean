module

public import Maxrank444.Real.Div443SplitExistence
import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
import Mathlib.Tactic

/-!
# Cyclic secular coordinates and prescribed real feedback spectra

The cyclic-coordinate pairing and exact secular/residue identity are proved
here, and give feedback with any prescribed four real roots.

The additional cyclicity and nonzero-pairing conditions for an arbitrary
specified vector in `SplitFeedbackExists` remain to be proved. This module
does not yet establish the unconditional cyclic or general division rank bound.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real.Div443
open Matrix Polynomial

/-- The characteristic polynomial in explicit quartic coordinates. -/
theorem charpoly_quartic_expansion (A : Matrix (Fin 4) (Fin 4) ℝ) :
    A.charpoly = C (A.charpoly.coeff 0) + C (A.charpoly.coeff 1) * X +
      C (A.charpoly.coeff 2) * X^2 + C (A.charpoly.coeff 3) * X^3 + X^4 := by
  have h := A.charpoly.as_sum_range_C_mul_X_pow
  have hd : A.charpoly.natDegree = 4 := by simp
  rw [hd] at h
  have hc := A.charpoly_monic.coeff_natDegree
  rw [hd] at hc
  simpa only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add,
    pow_zero, pow_one, mul_one, hc, C_1, one_mul] using h

/-- Cayley--Hamilton in the same quartic coordinates. -/
theorem cayley_hamilton_quartic (A : Matrix (Fin 4) (Fin 4) ℝ) :
    A^4 + A.charpoly.coeff 3 • A^3 + A.charpoly.coeff 2 • A^2 +
      A.charpoly.coeff 1 • A + A.charpoly.coeff 0 • 1 = 0 := by
  have h := A.aeval_self_charpoly
  rw [charpoly_quartic_expansion] at h
  simp only [map_add, map_mul, map_pow, aeval_C, aeval_X,
    Algebra.algebraMap_eq_smul_one, Matrix.smul_mul, Matrix.one_mul] at h
  convert h using 1
  module

/-- Evaluation of the exact Horner quotient of the characteristic quartic. -/
def quarticHorner (A : Matrix (Fin 4) (Fin 4) ℝ) (t : ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  t^3 • 1 + t^2 • (A + A.charpoly.coeff 3 • 1) +
    t • (A^2 + A.charpoly.coeff 3 • A + A.charpoly.coeff 2 • 1) +
    (A^3 + A.charpoly.coeff 3 • A^2 + A.charpoly.coeff 2 • A +
      A.charpoly.coeff 1 • 1)

/-- The Horner quotient times `tI - A` is `m(t)I`, by Cayley--Hamilton. -/
theorem mul_quarticHorner (A : Matrix (Fin 4) (Fin 4) ℝ) (t : ℝ) :
    (t • 1 - A) * quarticHorner A t = A.charpoly.eval t • 1 := by
  have hh : (t • 1 - A) * quarticHorner A t =
      A.charpoly.eval t • 1 -
        (A^4 + A.charpoly.coeff 3 • A^3 + A.charpoly.coeff 2 • A^2 +
          A.charpoly.coeff 1 • A + A.charpoly.coeff 0 • 1) := by
    conv_rhs => lhs; rw [charpoly_quartic_expansion]
    simp only [quarticHorner, eval_add, eval_mul, eval_pow, eval_C, eval_X,
      Matrix.sub_mul, Matrix.mul_add, Matrix.mul_smul, Matrix.smul_mul,
      Matrix.one_mul, Matrix.mul_one, ← pow_succ', ← pow_two]
    module
  rw [hh, cayley_hamilton_quartic, sub_zero]

/-- The exact adjugate formula, with the coefficient order fixed by Horner
 division. The nonvanishing hypothesis is only used to cancel `tI - A`. -/
theorem adjugate_eq_quarticHorner (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0) (t : ℝ) :
    (Matrix.scalar (Fin 4) t - A).adjugate = quarticHorner A t := by
  have hs : Matrix.scalar (Fin 4) t = t • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
    ext i j
    simp [Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.one_apply]
  let M := Matrix.scalar (Fin 4) t - A
  have hd : IsUnit M.det := isUnit_iff_ne_zero.mpr (by
    simpa only [M, ← Matrix.eval_charpoly] using hn t)
  apply Matrix.mul_right_injective_of_inv M⁻¹ M (Matrix.nonsing_inv_mul M hd)
  change M * M.adjugate = M * quarticHorner A t
  rw [Matrix.mul_adjugate]
  change (Matrix.scalar (Fin 4) t - A).det • 1 =
    (Matrix.scalar (Fin 4) t - A) * quarticHorner A t
  rw [← Matrix.eval_charpoly, hs]
  exact (mul_quarticHorner A t).symm

/-- Moments of the resolvent pairing. -/
def secularMoment (A : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ)
    (k : ℕ) : ℝ := v ⬝ᵥ (A^k *ᵥ u)

/-- All four secular coefficients, including the lower-order Horner shifts. -/
theorem secularPolynomial_eq_moments (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0) (u v : Fin 4 → ℝ) :
    secularPolynomial A u v =
      C (secularMoment A u v 3 + A.charpoly.coeff 3 * secularMoment A u v 2 +
        A.charpoly.coeff 2 * secularMoment A u v 1 +
        A.charpoly.coeff 1 * secularMoment A u v 0) +
      C (secularMoment A u v 2 + A.charpoly.coeff 3 * secularMoment A u v 1 +
        A.charpoly.coeff 2 * secularMoment A u v 0) * X +
      C (secularMoment A u v 1 + A.charpoly.coeff 3 * secularMoment A u v 0) * X^2 +
      C (secularMoment A u v 0) * X^3 := by
  apply Polynomial.eq_of_infinite_eval_eq
  have he : ∀ t : ℝ, (secularPolynomial A u v).eval t =
      (C (secularMoment A u v 3 + A.charpoly.coeff 3 * secularMoment A u v 2 +
        A.charpoly.coeff 2 * secularMoment A u v 1 +
        A.charpoly.coeff 1 * secularMoment A u v 0) +
      C (secularMoment A u v 2 + A.charpoly.coeff 3 * secularMoment A u v 1 +
        A.charpoly.coeff 2 * secularMoment A u v 0) * X +
      C (secularMoment A u v 1 + A.charpoly.coeff 3 * secularMoment A u v 0) * X^2 +
      C (secularMoment A u v 0) * X^3).eval t := by
    intro t
    rw [eval_secularPolynomial, adjugate_eq_quarticHorner A hn]
    simp only [quarticHorner, secularMoment, Matrix.add_mulVec,
      Matrix.smul_mulVec, Matrix.one_mulVec, dotProduct_add, dotProduct_smul,
      smul_eq_mul, eval_add, eval_mul, eval_C, eval_X, eval_pow, pow_zero, pow_one]
    ring
  simpa only [he, Set.ofPred_true] using
    (Set.infinite_univ : Set.Infinite (Set.univ : Set ℝ))

/-- The cubic coefficient of the canonical representative in the cyclic algebra. -/
def quarticPhi (m : ℝ[X]) (hm : m.Monic) : AdjoinRoot m →ₗ[ℝ] ℝ where
  toFun z := (AdjoinRoot.modByMonicHom hm z).coeff 3
  map_add' z w := by simp
  map_smul' t z := by simp

/-- The cubic-coefficient pairing is nondegenerate even when the quartic has
 repeated factors. -/
theorem quarticPhi_nondegenerate (m : ℝ[X]) (hm : m.Monic)
    (hd : m.natDegree = 4) (v : AdjoinRoot m) (hv : v ≠ 0) :
    ∃ w : AdjoinRoot m, quarticPhi m hm (v*w) ≠ 0 := by
  let p := AdjoinRoot.modByMonicHom hm v
  have hp : AdjoinRoot.mk m p = v := AdjoinRoot.mk_leftInverse hm v
  have hpz : p ≠ 0 := by
    intro hz
    apply hv
    rw [← hp, hz, map_zero]
  have hm1 : m ≠ 1 := by
    intro he
    simp [he] at hd
  have hpd : p.natDegree < 4 := by
    obtain ⟨q, hq⟩ := AdjoinRoot.mk_surjective v
    have he : p = q %ₘ m := by
      dsimp [p]
      rw [← hq]
      rfl
    rw [he, ← hd]
    exact natDegree_modByMonic_lt q hm hm1
  have hsmall : (p * X^(3-p.natDegree)).degree < m.degree := by
    apply degree_lt_degree
    rw [natDegree_mul_X_pow _ hpz, hd]
    omega
  refine ⟨AdjoinRoot.mk m (X^(3-p.natDegree)), ?_⟩
  rw [← hp, ← map_mul]
  change ((p * X^(3-p.natDegree)) %ₘ m).coeff 3 ≠ 0
  rw [(modByMonic_eq_self_iff hm).mpr hsmall]
  have he : 3 = p.natDegree + (3-p.natDegree) := by omega
  conv_lhs => arg 2; rw [he]
  rw [coeff_mul_X_pow]
  rw [coeff_natDegree]
  exact leadingCoeff_ne_zero.mpr hpz

/-- Every nondegenerate associative pairing on the cyclic quartic algebra has
 a unit multiplier against the cubic-coefficient functional. -/
theorem quartic_pairing_unit_multiplier (m : ℝ[X]) (hm : m.Monic)
    (hd : m.natDegree = 4)
    (ℓ : AdjoinRoot m →ₗ[ℝ] ℝ) (Ω : AdjoinRoot m → AdjoinRoot m → ℝ)
    (hΩ : ∀ a v w, Ω (a*v) w = Ω v (a*w))
    (hℓ : ∀ v, ℓ v = Ω 1 v)
    (hnd : ∀ v, v ≠ 0 → ∃ w, Ω v w ≠ 0) :
    ∃ κ : (AdjoinRoot m)ˣ, ∀ v w, Ω v w = quarticPhi m hm (κ*v*w) := by
  let : FiniteDimensional ℝ (AdjoinRoot m) :=
    Module.Finite.of_basis (AdjoinRoot.powerBasis hm.ne_zero).basis
  obtain ⟨κ, hκ⟩ := associative_form_representation (quarticPhi m hm) ℓ
    (quarticPhi_nondegenerate m hm hd) Ω hΩ hℓ
  have hu : IsUnit κ := pairing_multiplier_isUnit (quarticPhi m hm) κ (by
    intro v hv
    obtain ⟨w, hw⟩ := hnd v hv
    exact ⟨w, by rwa [← hκ]⟩)
  obtain ⟨κu, he⟩ := hu
  exact ⟨κu, by simpa only [he] using hκ⟩

/-- Evaluation in the cyclic matrix algebra, obtained by Cayley--Hamilton. -/
def cyclicEval (A : Matrix (Fin 4) (Fin 4) ℝ) :
    AdjoinRoot A.charpoly →ₐ[ℝ] Matrix (Fin 4) (Fin 4) ℝ :=
  Ideal.Quotient.liftₐ (Ideal.span {A.charpoly}) (aeval A) (by
    intro p hp
    obtain ⟨q, rfl⟩ := Ideal.mem_span_singleton.mp hp
    simp [A.aeval_self_charpoly])

@[simp] theorem cyclicEval_mk (A : Matrix (Fin 4) (Fin 4) ℝ) (p : ℝ[X]) :
    cyclicEval A (AdjoinRoot.mk A.charpoly p) = aeval A p := rfl

@[simp] theorem cyclicEval_root (A : Matrix (Fin 4) (Fin 4) ℝ) :
    cyclicEval A (AdjoinRoot.root A.charpoly) = A := by
  change aeval A X = A
  simp

/-- Cyclic coordinates send `p` to `p(A)v`. -/
def cyclicCoordinatesMap (A : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ) :
    AdjoinRoot A.charpoly →ₗ[ℝ] (Fin 4 → ℝ) where
  toFun p := cyclicEval A p *ᵥ v
  map_add' p q := by simp [Matrix.add_mulVec]
  map_smul' t p := by simp [Matrix.smul_mulVec]

/-- A cyclic generator identifies the quartic quotient with the vector space. -/
def cyclicCoordinates (A : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ)
    (hv : LinearIndependent ℝ ![v, A *ᵥ v, (A^2) *ᵥ v, (A^3) *ᵥ v]) :
    AdjoinRoot A.charpoly ≃ₗ[ℝ] (Fin 4 → ℝ) := by
  let f := cyclicCoordinatesMap A v
  have hr : Submodule.span ℝ (Set.range ![v, A *ᵥ v, (A^2) *ᵥ v, (A^3) *ᵥ v]) ≤
      LinearMap.range f := by
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    refine ⟨AdjoinRoot.root A.charpoly ^ (i : ℕ), ?_⟩
    fin_cases i <;> simp [f, cyclicCoordinatesMap]
  have ht := hv.span_eq_top_of_card_eq_finrank (by simp)
  have hs : Function.Surjective f := LinearMap.range_eq_top.mp (by
    rw [ht] at hr
    exact top_unique hr)
  let : FiniteDimensional ℝ (AdjoinRoot A.charpoly) :=
    Module.Finite.of_basis (AdjoinRoot.powerBasis A.charpoly_monic.ne_zero).basis
  have hd : Module.finrank ℝ (AdjoinRoot A.charpoly) =
      Module.finrank ℝ (Fin 4 → ℝ) := by
    rw [Module.finrank_eq_card_basis
      (AdjoinRoot.powerBasis A.charpoly_monic.ne_zero).basis]
    simp [AdjoinRoot.powerBasis]
  exact LinearEquiv.ofBijective f
    ⟨(LinearMap.injective_iff_surjective_of_finrank_eq_finrank hd).mpr hs, hs⟩

/-- The entire cyclic algebra consists of self-adjoint operators. -/
theorem cyclicEval_selfAdjoint (A Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : Ω*A = A.transpose*Ω) (p : AdjoinRoot A.charpoly) :
    Ω * cyclicEval A p = (cyclicEval A p).transpose * Ω := by
  have hp : ∀ n : ℕ, Ω*A^n = A.transpose^n*Ω := by
    intro n
    induction n with
    | zero => simp
    | succ n hn =>
      calc
        Ω*A^(n+1) = (Ω*A)*A^n := by rw [pow_succ', Matrix.mul_assoc]
        _ = A.transpose*(Ω*A^n) := by rw [hA, Matrix.mul_assoc]
        _ = A.transpose*(A.transpose^n*Ω) := by rw [hn]
        _ = A.transpose^(n+1)*Ω := by rw [pow_succ', Matrix.mul_assoc]
  obtain ⟨p, rfl⟩ := AdjoinRoot.mk_surjective p
  simp only [cyclicEval_mk]
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    simp only [map_add, Matrix.mul_add, Matrix.transpose_add, Matrix.add_mul, hp, hq]
  | monomial n c =>
    simp only [aeval_monomial, Algebra.algebraMap_eq_smul_one,
      Matrix.smul_mul, Matrix.one_mul, Matrix.mul_smul, Matrix.transpose_smul,
      Matrix.transpose_pow, hp]

/-- Exact matrix-pairing representation by a unit in cyclic coordinates. -/
theorem cyclic_pairing_unit_multiplier (A Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ)
    (hv : LinearIndependent ℝ ![v, A *ᵥ v, (A^2) *ᵥ v, (A^3) *ᵥ v])
    (hA : Ω*A = A.transpose*Ω) (hd : Ω.det ≠ 0) :
    ∃ κ : (AdjoinRoot A.charpoly)ˣ, ∀ p q : AdjoinRoot A.charpoly,
      cyclicCoordinates A v hv p ⬝ᵥ (Ω *ᵥ cyclicCoordinates A v hv q) =
        quarticPhi A.charpoly A.charpoly_monic (κ*p*q) := by
  let e := cyclicCoordinates A v hv
  let β := fun p q : AdjoinRoot A.charpoly => e p ⬝ᵥ (Ω *ᵥ e q)
  let ℓ : AdjoinRoot A.charpoly →ₗ[ℝ] ℝ :=
    { toFun := fun q => β 1 q
      map_add' p q := by simp [β, Matrix.mulVec_add, dotProduct_add]
      map_smul' t p := by simp [β, Matrix.mulVec_smul, dotProduct_smul] }
  apply quartic_pairing_unit_multiplier A.charpoly A.charpoly_monic (by simp) ℓ β
  · intro a p q
    have he (a p : AdjoinRoot A.charpoly) : e (a*p) = cyclicEval A a *ᵥ e p := by
      change cyclicEval A (a*p) *ᵥ v = cyclicEval A a *ᵥ (cyclicEval A p *ᵥ v)
      rw [map_mul, Matrix.mulVec_mulVec]
    change e (a*p) ⬝ᵥ (Ω *ᵥ e q) = e p ⬝ᵥ (Ω *ᵥ e (a*q))
    rw [he, he, Matrix.mulVec_mulVec (e q) Ω, cyclicEval_selfAdjoint A Ω hA,
      ← Matrix.mulVec_mulVec, dotProduct_transpose_mulVec, dotProduct_comm]
  · intro p
    rfl
  · intro p hp
    refine ⟨e.symm (Ω⁻¹ *ᵥ e p), ?_⟩
    change e p ⬝ᵥ (Ω *ᵥ e (e.symm (Ω⁻¹ *ᵥ e p))) ≠ 0
    rw [e.apply_symm_apply, Matrix.mulVec_mulVec,
      Matrix.mul_nonsing_inv Ω (isUnit_iff_ne_zero.mpr hd), Matrix.one_mulVec]
    intro hz
    apply hp
    apply e.injective
    simpa only [map_zero] using dotProduct_self_eq_zero.mp hz

/-- Multiplication by the root becomes the action of `A`, for every power. -/
theorem cyclicCoordinates_root_pow_mul (A : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ)
    (hv : LinearIndependent ℝ ![v, A *ᵥ v, (A^2) *ᵥ v, (A^3) *ᵥ v])
    (p : AdjoinRoot A.charpoly) (k : ℕ) :
    cyclicCoordinates A v hv (AdjoinRoot.root A.charpoly ^ k * p) =
      A^k *ᵥ cyclicCoordinates A v hv p := by
  change cyclicEval A (_^k*p) *ᵥ v = A^k *ᵥ (cyclicEval A p *ᵥ v)
  rw [map_mul, map_pow, cyclicEval_root, Matrix.mulVec_mulVec]

/-- The exact pairing/resolvent moment correspondence, with a unit multiplier. -/
theorem cyclic_secular_moments (A Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ)
    (hv : LinearIndependent ℝ ![v, A *ᵥ v, (A^2) *ᵥ v, (A^3) *ᵥ v])
    (hA : Ω*A = A.transpose*Ω) (hd : Ω.det ≠ 0) :
    ∃ κ : (AdjoinRoot A.charpoly)ˣ, ∀ (p : AdjoinRoot A.charpoly) (k : ℕ),
      secularMoment A (cyclicCoordinates A v hv p)
        ((cyclicCoordinates A v hv p) ᵥ* Ω) k =
      quarticPhi A.charpoly A.charpoly_monic (κ*p^2*AdjoinRoot.root A.charpoly^k) := by
  obtain ⟨κ, hκ⟩ := cyclic_pairing_unit_multiplier A Ω v hv hA hd
  refine ⟨κ, fun p k => ?_⟩
  have hh := hκ p (AdjoinRoot.root A.charpoly^k*p)
  rw [cyclicCoordinates_root_pow_mul] at hh
  change ((cyclicCoordinates A v hv p) ᵥ* Ω) ⬝ᵥ
    (A^k *ᵥ cyclicCoordinates A v hv p) = _
  rw [← dotProduct_mulVec, hh]
  congr 1
  ring

/-- Scaling a feedback vector scales the secular correction quadratically. -/
theorem secularPolynomial_smul (A : Matrix (Fin 4) (Fin 4) ℝ)
    (u v : Fin 4 → ℝ) (t : ℝ) :
    secularPolynomial A (t • u) (t • v) = C (t^2) * secularPolynomial A u v := by
  apply Polynomial.eq_of_infinite_eval_eq
  have he : ∀ s : ℝ, (secularPolynomial A (t • u) (t • v)).eval s =
      (C (t^2) * secularPolynomial A u v).eval s := by
    intro s
    simp only [eval_secularPolynomial, eval_mul, eval_C, Matrix.mulVec_smul,
      smul_dotProduct, dotProduct_smul, smul_eq_mul]
    ring
  simpa only [he, Set.ofPred_true] using
    (Set.infinite_univ : Set.Infinite (Set.univ : Set ℝ))

/-- Low powers have their usual cubic coefficients in the quotient. -/
theorem quarticPhi_root_pow_lt (A : Matrix (Fin 4) (Fin 4) ℝ)
    (k : ℕ) (hk : k < 4) :
    quarticPhi A.charpoly A.charpoly_monic (AdjoinRoot.root A.charpoly^k) =
      if k = 3 then 1 else 0 := by
  change quarticPhi A.charpoly A.charpoly_monic ((AdjoinRoot.mk A.charpoly X)^k) = _
  rw [← map_pow]
  change ((X^k) %ₘ A.charpoly).coeff 3 = _
  rw [(modByMonic_eq_self_iff A.charpoly_monic).mpr (degree_lt_degree (by simpa using hk))]
  simp [coeff_X_pow, eq_comm]

/-- The three next cubic coefficients, forced by the characteristic relation. -/
theorem quarticPhi_root_powers (A : Matrix (Fin 4) (Fin 4) ℝ) :
    let φ := quarticPhi A.charpoly A.charpoly_monic
    let z := AdjoinRoot.root A.charpoly
    φ (z^4) = -A.charpoly.coeff 3 ∧
    φ (z^5) = A.charpoly.coeff 3^2 - A.charpoly.coeff 2 ∧
    φ (z^6) = -A.charpoly.coeff 3^3 +
      2*A.charpoly.coeff 3*A.charpoly.coeff 2 - A.charpoly.coeff 1 := by
  let φ := quarticPhi A.charpoly A.charpoly_monic
  let z := AdjoinRoot.root A.charpoly
  have hsmall (k : ℕ) (hk : k < 4) : φ (z^k) = if k = 3 then 1 else 0 :=
    quarticPhi_root_pow_lt A k hk
  have hrel : z^4 + A.charpoly.coeff 3 • z^3 + A.charpoly.coeff 2 • z^2 +
      A.charpoly.coeff 1 • z + A.charpoly.coeff 0 • 1 = 0 := by
    have hz : aeval z A.charpoly = 0 := by simp [z, AdjoinRoot.aeval_eq]
    have h := congrArg (aeval z) (charpoly_quartic_expansion A)
    rw [hz] at h
    simp only [map_add, map_mul, map_pow, aeval_C, aeval_X,
      Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul] at h
    convert h.symm using 1
    module
  have hmul (k : ℕ) : z^(4+k) + A.charpoly.coeff 3 • z^(3+k) +
      A.charpoly.coeff 2 • z^(2+k) + A.charpoly.coeff 1 • z^(1+k) +
      A.charpoly.coeff 0 • z^k = 0 := by
    calc
      _ = (z^4 + A.charpoly.coeff 3 • z^3 + A.charpoly.coeff 2 • z^2 +
          A.charpoly.coeff 1 • z + A.charpoly.coeff 0 • 1) * z^k := by
        simp only [add_mul, smul_mul_assoc, pow_add, one_mul, pow_one]
      _ = 0 := by rw [hrel, zero_mul]
  have h4 := congrArg φ (hmul 0)
  have h5 := congrArg φ (hmul 1)
  have h6 := congrArg φ (hmul 2)
  simp only [map_add, map_smul, map_zero, smul_eq_mul] at h4 h5 h6
  have h0 : φ 1 = 0 := by simpa using hsmall 0 (by omega)
  have h1 : φ z = 0 := by simpa using hsmall 1 (by omega)
  norm_num [hsmall, h0, h1] at h4 h5 h6
  have he4 : φ (z^4) = -A.charpoly.coeff 3 := by linarith
  rw [he4] at h5 h6
  have he5 : φ (z^5) = A.charpoly.coeff 3^2 - A.charpoly.coeff 2 := by
    linear_combination h5
  rw [he5] at h6
  exact ⟨he4, he5, by linear_combination h6⟩

/-- The triangular Horner transform of four moments. -/
def hornerCubic (m : ℝ[X]) (h : ℕ → ℝ) : ℝ[X] :=
  C (h 3 + m.coeff 3*h 2 + m.coeff 2*h 1 + m.coeff 1*h 0) +
  C (h 2 + m.coeff 3*h 1 + m.coeff 2*h 0)*X +
  C (h 1 + m.coeff 3*h 0)*X^2 + C (h 0)*X^3

/-- The Horner transform of the associative moments recovers the canonical
 representative exactly, rather than merely up to an unspecified linear map. -/
theorem hornerCubic_quarticPhi (A : Matrix (Fin 4) (Fin 4) ℝ)
    (p : AdjoinRoot A.charpoly) :
    hornerCubic A.charpoly (fun k => quarticPhi A.charpoly A.charpoly_monic
      (p * AdjoinRoot.root A.charpoly^k)) =
      AdjoinRoot.modByMonicHom A.charpoly_monic p := by
  let m := A.charpoly
  let φ := quarticPhi A.charpoly A.charpoly_monic
  let z := AdjoinRoot.root A.charpoly
  let r := AdjoinRoot.modByMonicHom A.charpoly_monic p
  have hrd : r.natDegree < 4 := by
    obtain ⟨q, rfl⟩ := AdjoinRoot.mk_surjective p
    change (q %ₘ A.charpoly).natDegree < 4
    have hn : A.charpoly ≠ 1 := by
      intro he
      have hd := Matrix.charpoly_natDegree_eq_dim A
      rw [he] at hd
      simp at hd
    simpa using natDegree_modByMonic_lt q A.charpoly_monic hn
  have hr : r = C (r.coeff 0) + C (r.coeff 1)*X +
      C (r.coeff 2)*X^2 + C (r.coeff 3)*X^3 := by
    simpa only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add,
      pow_zero, pow_one, mul_one] using r.as_sum_range_C_mul_X_pow' hrd
  have hp : p = r.coeff 0 • (1 : AdjoinRoot A.charpoly) +
      r.coeff 1 • z^1 + r.coeff 2 • z^2 + r.coeff 3 • z^3 := by
    have he := AdjoinRoot.mk_leftInverse A.charpoly_monic p
    change AdjoinRoot.mk A.charpoly r = p at he
    rw [hr] at he
    symm
    simpa only [map_add, map_mul, map_pow, AdjoinRoot.mk_C,
      ← AdjoinRoot.algebraMap_eq, Algebra.algebraMap_eq_smul_one,
      smul_mul_assoc, one_mul, pow_one, AdjoinRoot.mk_X, z] using he
  have h0 : φ 1 = 0 := by simpa [φ, z] using quarticPhi_root_pow_lt A 0 (by omega)
  have h1 : φ z = 0 := by simpa [φ, z] using quarticPhi_root_pow_lt A 1 (by omega)
  have h2 : φ (z^2) = 0 := by simpa [φ, z] using quarticPhi_root_pow_lt A 2 (by omega)
  have h3 : φ (z^3) = 1 := by simpa [φ, z] using quarticPhi_root_pow_lt A 3 (by omega)
  obtain ⟨h4, h5, h6⟩ := quarticPhi_root_powers A
  change φ (z^4) = _ at h4
  change φ (z^5) = _ at h5
  change φ (z^6) = _ at h6
  change hornerCubic A.charpoly (fun k => φ (p*z^k)) = r
  rw [hr]
  unfold hornerCubic
  rw [hp]
  simp only [add_mul, smul_mul_assoc, one_mul, ← pow_add, map_add, map_smul,
    smul_eq_mul, Nat.reduceAdd, pow_zero, pow_one, ← pow_succ', ← pow_succ, ← pow_two, ← pow_mul, Nat.reduceMul,
    h0, h1, h2, h3, h4, h5, h6, mul_zero, add_zero, zero_add, mul_one]
  simp only [map_add, map_sub, map_mul, map_neg, map_pow]
  ring_nf
  norm_num only [h4, map_neg, map_ofNat]
  ring

/-- The complete secular/residue correspondence in cyclic coordinates. -/
theorem cyclic_secular_residue (A Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ)
    (hv : LinearIndependent ℝ ![v, A *ᵥ v, (A^2) *ᵥ v, (A^3) *ᵥ v])
    (hA : Ω*A = A.transpose*Ω) (hd : Ω.det ≠ 0)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0) :
    ∃ κ : (AdjoinRoot A.charpoly)ˣ, ∀ p : AdjoinRoot A.charpoly,
      secularPolynomial A (cyclicCoordinates A v hv p)
        ((cyclicCoordinates A v hv p) ᵥ* Ω) =
      AdjoinRoot.modByMonicHom A.charpoly_monic (κ*p^2) := by
  obtain ⟨κ, hκ⟩ := cyclic_secular_moments A Ω v hv hA hd
  refine ⟨κ, fun p => ?_⟩
  rw [secularPolynomial_eq_moments A hn]
  change hornerCubic A.charpoly (secularMoment A (cyclicCoordinates A v hv p)
    ((cyclicCoordinates A v hv p) ᵥ* Ω)) = _
  simp only [hornerCubic, hκ]
  exact hornerCubic_quarticPhi A (κ*p^2)

/-- Every monic quartic target whose residue is a unit is realized by symmetric
 rank-one feedback. No cyclic-algebra or pairing identification is assumed. -/
theorem exists_feedback_charpoly_of_unit_target (A Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ)
    (hv : LinearIndependent ℝ ![v, A *ᵥ v, (A^2) *ᵥ v, (A^3) *ᵥ v])
    (hA : Ω*A = A.transpose*Ω) (hd : Ω.det ≠ 0)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0)
    (f : ℝ[X]) (hf : f.Monic) (hdf : f.natDegree = 4)
    (hfu : IsUnit (AdjoinRoot.mk A.charpoly f)) :
    ∃ u : Fin 4 → ℝ, (A - vecMulVec u (u ᵥ* Ω)).charpoly = f := by
  obtain ⟨κ, hκ⟩ := cyclic_secular_residue A Ω v hv hA hd hn
  obtain ⟨p, hp⟩ := quartic_unit_has_square_root A.charpoly A.charpoly_monic
    (by simp) hn ((↑κ⁻¹ : AdjoinRoot A.charpoly) * AdjoinRoot.mk A.charpoly f)
    ((Units.isUnit κ⁻¹).mul hfu)
  refine ⟨cyclicCoordinates A v hv p, ?_⟩
  rw [charpoly_sub_vecMulVec A hn, hκ]
  have he : (κ : AdjoinRoot A.charpoly)*p^2 = AdjoinRoot.mk A.charpoly f := by
    rw [hp, ← mul_assoc, Units.mul_inv, one_mul]
  rw [he, AdjoinRoot.modByMonicHom_mk]
  have hsub : (f - A.charpoly).natDegree < 4 :=
    Polynomial.IsMonicOfDegree.natDegree_sub_lt (by norm_num)
      ⟨hdf, hf⟩ ⟨by simp, A.charpoly_monic⟩
  have hm : f %ₘ A.charpoly = f - A.charpoly := by
    have he : AdjoinRoot.mk A.charpoly (f-A.charpoly) = AdjoinRoot.mk A.charpoly f := by
      simp only [map_sub, AdjoinRoot.mk_self, sub_zero]
    have hh := congrArg (AdjoinRoot.modByMonicHom A.charpoly_monic) he
    simp only [AdjoinRoot.modByMonicHom_mk] at hh
    rw [(modByMonic_eq_self_iff A.charpoly_monic).mpr (degree_lt_degree (by simpa using hsub))] at hh
    exact hh.symm
  rw [hm]
  abel

/-- Arbitrary prescribed real roots are realized by symmetric feedback,
 including repeated roots. Distinctness can therefore be chosen freely. -/
theorem exists_feedback_prescribed_real_roots (A Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ)
    (hv : LinearIndependent ℝ ![v, A *ᵥ v, (A^2) *ᵥ v, (A^3) *ᵥ v])
    (hA : Ω*A = A.transpose*Ω) (hd : Ω.det ≠ 0)
    (hn : ∀ t : ℝ, A.charpoly.eval t ≠ 0) (roots : Fin 4 → ℝ) :
    ∃ u : Fin 4 → ℝ, (A - vecMulVec u (u ᵥ* Ω)).charpoly =
      ∏ i : Fin 4, (X-C (roots i)) := by
  apply exists_feedback_charpoly_of_unit_target A Ω v hv hA hd hn
  · exact monic_prod_of_monic _ _ (fun i _ => monic_X_sub_C (roots i))
  · rw [natDegree_prod_of_monic _ _ (fun i _ => monic_X_sub_C (roots i))]
    simp
  · have hu := prescribed_real_roots_isUnit (AdjoinRoot.root A.charpoly) A.charpoly
      (by simp [AdjoinRoot.aeval_eq]) hn roots
    simpa only [map_prod, map_sub, AdjoinRoot.mk_X, AdjoinRoot.mk_C,
      ← AdjoinRoot.algebraMap_eq] using hu


end Maxrank444.Real.Div443
