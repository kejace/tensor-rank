module

public import Maxrank444.Real.Div443Symmetrizer
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.Tactic

/-!
# Split feedback and cubic absorption

This module supplies the absorption implication from a real split-feedback
witness, including the hyperplane coordinates, cubic residual and normalization.
It also proves the automatic-unit observation for prescribed real roots.

R6 Lemma 3.1, and therefore the unconditional theorem
`cyclic_division_443_hasRankLe_seven`, remain unproved here. The missing steps
are the cyclic-algebra model identification, secular identity, and the
open-set/finite-exclusion construction of a split-feedback witness. The final
division reduction carries this existence obligation as an explicit premise.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real.Div443
open Matrix

/-- The Pfaffian construction supplies a nonzero skew-kernel vector. -/
theorem exists_symmetrizer_and_skew_kernel
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0)
    (hcyc : ∃ u : Fin 4 → ℝ,
      LinearIndependent ℝ ![u, A *ᵥ u, (A ^ 2) *ᵥ u, (A ^ 3) *ᵥ u]) :
    ∃ (Ω : Matrix (Fin 4) (Fin 4) ℝ) (x : Fin 4 → ℝ),
      Ω.IsSymm ∧ Ω * A = A.transpose * Ω ∧ Ω.det ≠ 0 ∧
      x ≠ 0 ∧ skewForm Ω B *ᵥ x = 0 := by
  obtain ⟨Ω, hΩ, hA, hd, hp⟩ :=
    exists_nonsingular_symmetrizer_pfaffian_zero A B hdiv hcyc
  obtain ⟨x, hx, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr
    (det_skewForm_eq_zero Ω B hΩ.eq hp)
  exact ⟨Ω, x, hΩ, hA, hd, hx, hker⟩

/-- Symmetric rank-one feedback preserves self-adjointness. -/
theorem feedback_selfAdjoint (A Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (u : Fin 4 → ℝ) (hΩ : Ω.IsSymm) (hA : Ω*A = A.transpose*Ω) :
    Ω * (A - vecMulVec u (u ᵥ* Ω)) =
      (A - vecMulVec u (u ᵥ* Ω)).transpose * Ω := by
  simp only [Matrix.mul_sub, Matrix.transpose_sub, Matrix.sub_mul, hA,
    Matrix.mul_vecMulVec, Matrix.transpose_vecMulVec, Matrix.vecMulVec_mul]
  rw [← Matrix.mulVec_transpose, hΩ.eq]

/-- Coordinates on the normalized complementary hyperplane. -/
theorem exists_hyperplane_coordinates (x v : Fin 4 → ℝ)
    (h : v ⬝ᵥ x = 1) :
    ∃ (U : Matrix (Fin 4) (Fin 3) ℝ) (W : Matrix (Fin 3) (Fin 4) ℝ),
      U*W = 1 - vecMulVec x v ∧ W*U = 1 := by
  let ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
    { toFun := fun y => v ⬝ᵥ y
      map_add' := fun y z => dotProduct_add v y z
      map_smul' := fun t y => by simp [dotProduct_smul] }
  let H := LinearMap.ker ℓ
  have hs : Function.Surjective ℓ := by
    intro t
    exact ⟨t • x, by simp [ℓ, h]⟩
  have hd : Module.finrank ℝ H = 3 := by
    have hh := ℓ.finrank_range_add_finrank_ker
    rw [LinearMap.range_eq_top.mpr hs] at hh
    simp at hh
    change Module.finrank ℝ (LinearMap.ker ℓ) = 3
    omega
  let e := (Module.finBasisOfFinrankEq ℝ H hd).equivFun
  let p : (Fin 4 → ℝ) →ₗ[ℝ] H :=
    { toFun := fun y => ⟨y - (v ⬝ᵥ y) • x, hyperplane_component x v y h⟩
      map_add' := fun y z => Subtype.ext (by
        change y + z - (v ⬝ᵥ (y+z)) • x =
          (y - (v ⬝ᵥ y) • x) + (z - (v ⬝ᵥ z) • x)
        simp only [dotProduct_add, add_smul]; abel)
      map_smul' := fun t y => Subtype.ext (by
        change t • y - (v ⬝ᵥ (t • y)) • x = t • (y - (v ⬝ᵥ y) • x)
        simp only [dotProduct_smul, smul_eq_mul, mul_smul, smul_sub]) }
  let i : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ) := H.subtype.comp e.symm.toLinearMap
  let w := e.toLinearMap.comp p
  refine ⟨LinearMap.toMatrix' i, LinearMap.toMatrix' w, ?_, ?_⟩
  · apply Matrix.toLin'.injective
    ext y j
    simp [Matrix.toLin'_mul, i, w, p, Matrix.toLin'_apply, vecMulVec, mul_comm]
  · apply Matrix.toLin'.injective
    have hp (z : H) : p z = z := by
      apply Subtype.ext
      change (z : Fin 4 → ℝ) - (v ⬝ᵥ (z : Fin 4 → ℝ)) • x = z
      have hz : v ⬝ᵥ (z : Fin 4 → ℝ) = 0 := z.property
      simp [hz]
    ext y j
    simp [Matrix.toLin'_mul, i, w, hp]

/-- A residual killing `x` and annihilated by `v` acts on the complementary
three-dimensional hyperplane, uniformly for every scalar shift. -/
theorem exists_cubic_residual_coordinates
    (T : Matrix (Fin 4) (Fin 4) ℝ) (x v : Fin 4 → ℝ)
    (h : v ⬝ᵥ x = 1) (hx : T *ᵥ x = 0) (hv : v ᵥ* T = 0) :
    ∃ (U : Matrix (Fin 4) (Fin 3) ℝ) (W : Matrix (Fin 3) (Fin 4) ℝ)
      (C : Matrix (Fin 3) (Fin 3) ℝ),
      ∀ τ : ℝ, T - τ • (1 - vecMulVec x v) = U*(C - τ • 1)*W := by
  obtain ⟨U, W, hUW, _⟩ := exists_hyperplane_coordinates x v h
  have hl : (1 - vecMulVec x v)*T = T := by
    rw [Matrix.sub_mul, Matrix.one_mul, Matrix.vecMulVec_mul, hv]
    simp only [vecMulVec_zero, sub_zero]
  have hr : T*(1 - vecMulVec x v) = T := by
    rw [Matrix.mul_sub, Matrix.mul_one, Matrix.mul_vecMulVec, hx]
    simp only [zero_vecMulVec, sub_zero]
  refine ⟨U, W, W*T*U, fun τ => ?_⟩
  calc
    T - τ • (1 - vecMulVec x v) = (U*W)*T*(U*W) - τ • (U*W) := by
      rw [hUW, hl, hr]
    _ = U*(W*T*U - τ • 1)*W := by
      simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul,
        Matrix.mul_one, Matrix.mul_assoc]

/-- The real cubic yields rank at most two without a discriminant assumption. -/
theorem residual_projection_rank_le_two
    (T : Matrix (Fin 4) (Fin 4) ℝ) (x v : Fin 4 → ℝ)
    (h : v ⬝ᵥ x = 1) (hx : T *ᵥ x = 0) (hv : v ᵥ* T = 0) :
    ∃ τ : ℝ, (T - τ • (1 - vecMulVec x v)).rank ≤ 2 := by
  obtain ⟨U, W, C, hC⟩ := exists_cubic_residual_coordinates T x v h hx hv
  obtain ⟨τ, hτ⟩ := real_three_operator_shift_rank_le_two C
  refine ⟨τ, ?_⟩
  rw [hC τ]
  exact (Matrix.rank_mul_le_left _ _).trans
    ((Matrix.rank_mul_le_right _ _).trans hτ)

/-- A centralizer is diagonal in a supplied simple real eigenbasis. -/
theorem spectral_centralizer_of_commuting
    (D F S V : Matrix (Fin 4) (Fin 4) ℝ) (a : Fin 4 → ℝ)
    (ha : Function.Injective a) (hSV : S*V = 1)
    (hF : F = S*diagonal a*V) (hc : D*F = F*D) :
    ∃ d : Fin 4 → ℝ, D = S*diagonal d*V := by
  have hVS : V*S = 1 := mul_eq_one_comm.mp hSV
  have hd : diagonal a = V*F*S := by
    rw [hF]
    simp only [← Matrix.mul_assoc, hVS, Matrix.one_mul]
    rw [Matrix.mul_assoc, hVS, Matrix.mul_one]
  apply spectral_centralizer_reconstruction D S V a ha hSV
  rw [hd]
  calc
    (V*D*S)*(V*F*S) = V*(D*F)*S := by
      simp only [Matrix.mul_assoc, ← Matrix.mul_assoc S V, hSV, Matrix.one_mul]
    _ = V*(F*D)*S := by rw [hc]
    _ = (V*F*S)*(V*D*S) := by
      simp only [Matrix.mul_assoc, ← Matrix.mul_assoc S V, hSV, Matrix.one_mul]

/-- Inverting a nonsingular centralizer preserves commutation. -/
theorem nonsingular_inverse_commutes
    (K F : Matrix (Fin 4) (Fin 4) ℝ) (hK : K.det ≠ 0)
    (hc : K*F = F*K) : K⁻¹*F = F*K⁻¹ := by
  have hl := Matrix.nonsing_inv_mul K (isUnit_iff_ne_zero.mpr hK)
  have hr := Matrix.mul_nonsing_inv K (isUnit_iff_ne_zero.mpr hK)
  calc
    K⁻¹*F = K⁻¹*F*(K*K⁻¹) := by rw [hr, Matrix.mul_one]
    _ = K⁻¹*(F*K)*K⁻¹ := by simp only [Matrix.mul_assoc]
    _ = K⁻¹*(K*F)*K⁻¹ := by rw [hc]
    _ = F*K⁻¹ := by simp only [← Matrix.mul_assoc, hl, Matrix.one_mul]

/-- R6 Lemma 4.1's absorption conclusion from a normalized split-feedback
witness. The hyperplane transport and cubic residual are constructed here. -/
theorem hasRankLe_seven_of_normalized_split_feedback
    (A B F Ω S V : Matrix (Fin 4) (Fin 4) ℝ)
    (a : Fin 4 → ℝ) (u x : Fin 4 → ℝ)
    (hΩ : Ω.IsSymm) (hF : Ω*F = F.transpose*Ω)
    (hSV : S*V = 1) (ha : Function.Injective a)
    (hdiag : F = S*diagonal a*V)
    (hA : A = F + vecMulVec u (u ᵥ* Ω))
    (hu : (realKrylov F u).det ≠ 0) (hx : (realKrylov F x).det ≠ 0)
    (hker : skewForm Ω B *ᵥ x = 0) (hux : (u ᵥ* Ω) ⬝ᵥ x = 1) :
    HasRankLe (![1, A, B] : Tensor3 ℝ 4 4 3) 7 := by
  let K := krylovOperator F u x
  let X := krylovOperator F u (B *ᵥ x)
  let J := K⁻¹
  have hK : K.det ≠ 0 := krylovOperator_det_ne_zero F u x hu hx
  have hcK : K*F = F*K := (krylovOperator_commutes F F u x rfl).symm
  have hcX : X*F = F*X := (krylovOperator_commutes F F u (B *ᵥ x) rfl).symm
  have hcJ : J*F = F*J := nonsingular_inverse_commutes K F hK hcK
  obtain ⟨htx, hvt⟩ := krylov_residual_properties F Ω B u x hu hΩ.eq hF hker
  obtain ⟨U, W, C, hC⟩ := exists_cubic_residual_coordinates (K*B-X) x (u ᵥ* Ω)
    hux htx hvt
  have hd (τ : ℝ) : ∃ d : Fin 4 → ℝ, J*X + τ • J = S*diagonal d*V := by
    apply spectral_centralizer_of_commuting (J*X + τ • J) F S V a ha hSV hdiag
    calc
      (J*X + τ • J)*F = J*(X*F) + τ • (J*F) := by
        simp only [Matrix.add_mul, Matrix.smul_mul, Matrix.mul_assoc]
      _ = J*(F*X) + τ • (F*J) := by rw [hcX, hcJ]
      _ = F*(J*X + τ • J) := by
        rw [← Matrix.mul_assoc, hcJ]
        simp only [Matrix.mul_add, Matrix.mul_smul, Matrix.mul_assoc]
  choose d hd using hd
  apply hasRankLe_seven_of_cubic_absorption_data A B S V J U W C a d u (u ᵥ* Ω)
    hSV
  · rw [hA, hdiag]
  · intro τ
    have hh := krylov_absorption_reconstruction F B u x (u ᵥ* Ω) τ hu hx
    change B = (J*X + τ • J) - τ • vecMulVec u (u ᵥ* Ω) +
      J*(K*B-X-τ • (1 - vecMulVec x (u ᵥ* Ω))) at hh
    rw [hd τ, hC τ] at hh
    exact hh

/-- Scaling a generator scales every Krylov column by the same scalar. -/
theorem realKrylov_smul (F : Matrix (Fin 4) (Fin 4) ℝ)
    (t : ℝ) (x : Fin 4 → ℝ) : realKrylov F (t • x) = t • realKrylov F x := by
  ext i j
  simp [realKrylov, Matrix.mulVec_smul]

/-- Normalization of the skew-kernel vector preserves its cyclicity. -/
theorem hasRankLe_seven_of_split_feedback
    (A B Ω S V : Matrix (Fin 4) (Fin 4) ℝ)
    (a : Fin 4 → ℝ) (u x : Fin 4 → ℝ)
    (hΩ : Ω.IsSymm) (hΩA : Ω*A = A.transpose*Ω)
    (hSV : S*V = 1) (ha : Function.Injective a)
    (hdiag : A - vecMulVec u (u ᵥ* Ω) = S*diagonal a*V)
    (hu : (realKrylov (A - vecMulVec u (u ᵥ* Ω)) u).det ≠ 0)
    (hx : (realKrylov (A - vecMulVec u (u ᵥ* Ω)) x).det ≠ 0)
    (hker : skewForm Ω B *ᵥ x = 0) (hux : (u ᵥ* Ω) ⬝ᵥ x ≠ 0) :
    HasRankLe (![1, A, B] : Tensor3 ℝ 4 4 3) 7 := by
  let F := A - vecMulVec u (u ᵥ* Ω)
  let t := ((u ᵥ* Ω) ⬝ᵥ x)⁻¹
  have ht : t ≠ 0 := inv_ne_zero hux
  apply hasRankLe_seven_of_normalized_split_feedback A B F Ω S V a u (t • x)
    hΩ (feedback_selfAdjoint A Ω u hΩ hΩA) hSV ha hdiag
  · dsimp [F]
    abel
  · exact hu
  · rw [realKrylov_smul, Matrix.det_smul]
    exact mul_ne_zero (pow_ne_zero _ ht) hx
  · rw [Matrix.mulVec_smul, hker, smul_zero]
  · simp only [dotProduct_smul, smul_eq_mul, t, inv_mul_cancel₀ hux]

/-- The concrete output needed from R6 Lemma 3.1. Its existence is not assumed
by the absorption theorems above. -/
def SplitFeedbackExists (A Ω : Matrix (Fin 4) (Fin 4) ℝ) (x : Fin 4 → ℝ) : Prop :=
  ∃ (u : Fin 4 → ℝ) (S V : Matrix (Fin 4) (Fin 4) ℝ) (a : Fin 4 → ℝ),
    S*V = 1 ∧ Function.Injective a ∧
    A - vecMulVec u (u ᵥ* Ω) = S*diagonal a*V ∧
    (realKrylov (A - vecMulVec u (u ᵥ* Ω)) u).det ≠ 0 ∧
    (realKrylov (A - vecMulVec u (u ᵥ* Ω)) x).det ≠ 0 ∧
    (u ᵥ* Ω) ⬝ᵥ x ≠ 0

/-- Division excludes all real roots of the characteristic polynomial. -/
theorem division_charpoly_no_real_roots
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0) :
    ∀ t : ℝ, A.charpoly.eval t ≠ 0 := by
  intro t ht
  have hscalar : Matrix.scalar (Fin 4) t = t • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
    ext i j
    simp [Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.one_apply]
  have hd : (t • (1 : Matrix (Fin 4) (Fin 4) ℝ) - A).det = 0 := by
    simpa only [Matrix.eval_charpoly, hscalar] using ht
  apply division_shift_det_ne_zero A B hdiv t
  have hh : A - t • (1 : Matrix (Fin 4) (Fin 4) ℝ) =
      -(t • (1 : Matrix (Fin 4) (Fin 4) ℝ) - A) := by abel
  rw [hh, Matrix.det_neg, hd, mul_zero]

/-- No-real-root polynomials make every real linear factor invertible in any
real algebra in which the polynomial vanishes. No factorization is needed. -/
theorem no_real_roots_linear_factor_isUnit
    {𝓡 : Type*} [CommRing 𝓡] [Algebra ℝ 𝓡]
    (z : 𝓡) (m : Polynomial ℝ) (hm : Polynomial.aeval z m = 0)
    (hnoroot : ∀ t : ℝ, m.eval t ≠ 0) (t : ℝ) :
    IsUnit (z - algebraMap ℝ 𝓡 t) := by
  obtain ⟨p, hp⟩ := Polynomial.X_sub_C_dvd_sub_C_eval (p := m) (a := t)
  have he : -(algebraMap ℝ 𝓡 (m.eval t)) =
      (z - algebraMap ℝ 𝓡 t) * Polynomial.aeval z p := by
    simpa [hm] using congrArg (Polynomial.aeval z) hp
  have hu : IsUnit (-(algebraMap ℝ 𝓡 (m.eval t))) :=
    ((isUnit_iff_ne_zero.mpr (hnoroot t)).map (algebraMap ℝ 𝓡)).neg
  rw [he] at hu
  exact isUnit_of_mul_isUnit_left hu

/-- In particular, every prescribed product of real linear factors is a unit
modulo a polynomial with no real roots, even when that polynomial is defective. -/
theorem prescribed_real_roots_isUnit
    {𝓡 : Type*} [CommRing 𝓡] [Algebra ℝ 𝓡]
    (z : 𝓡) (m : Polynomial ℝ) (hm : Polynomial.aeval z m = 0)
    (hnoroot : ∀ t : ℝ, m.eval t ≠ 0) (roots : Fin 4 → ℝ) :
    IsUnit (∏ i : Fin 4, (z - algebraMap ℝ 𝓡 (roots i))) := by
  exact IsUnit.prod_univ_iff.mpr (fun i =>
    no_real_roots_linear_factor_isUnit z m hm hnoroot (roots i))

/-- The automatic-unit observation supplies the square-root equation once
the cyclic algebra's model identification and pairing unit have been supplied. -/
theorem prescribed_real_roots_square_root_of_model
    {𝓡 : Type*} [CommRing 𝓡] [Algebra ℝ 𝓡]
    (hmodel : Nonempty (𝓡 ≃+* (ℂ × ℂ)) ∨ Nonempty (𝓡 ≃+* DualNumber ℂ))
    (z : 𝓡) (m : Polynomial ℝ) (hm : Polynomial.aeval z m = 0)
    (hnoroot : ∀ t : ℝ, m.eval t ≠ 0) (κ : 𝓡ˣ) (roots : Fin 4 → ℝ) :
    ∃ u : 𝓡, u^2 = (↑κ⁻¹ : 𝓡) * ∏ i : Fin 4, (z - algebraMap ℝ 𝓡 (roots i)) := by
  apply unit_square_roots_of_model hmodel
  exact (Units.isUnit κ⁻¹).mul (prescribed_real_roots_isUnit z m hm hnoroot roots)

/-- Conditional division reduction: the only premise beyond division and
cyclicity is explicitly the split-feedback existence obligation. -/
theorem cyclic_division_443_hasRankLe_seven_of_split_feedback
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0)
    (hcyc : ∃ u : Fin 4 → ℝ,
      LinearIndependent ℝ ![u, A *ᵥ u, (A ^ 2) *ᵥ u, (A ^ 3) *ᵥ u])
    (hsplit : ∀ (Ω : Matrix (Fin 4) (Fin 4) ℝ) (x : Fin 4 → ℝ),
      Ω.IsSymm → Ω*A = A.transpose*Ω → Ω.det ≠ 0 → x ≠ 0 →
      SplitFeedbackExists A Ω x) :
    HasRankLe (![1, A, B] : Tensor3 ℝ 4 4 3) 7 := by
  obtain ⟨Ω, x, hΩ, hΩA, hd, hx, hker⟩ :=
    exists_symmetrizer_and_skew_kernel A B hdiv hcyc
  obtain ⟨u, S, V, a, hSV, ha, hdiag, hu, hxF, hux⟩ :=
    hsplit Ω x hΩ hΩA hd hx
  exact hasRankLe_seven_of_split_feedback A B Ω S V a u x hΩ hΩA
    hSV ha hdiag hu hxF hker hux


end Maxrank444.Real.Div443
