module

public import Maxrank444.Real.FourSliceRealAbsorption
public import Maxrank444.Real.Div443CyclicComplete

/-!
# Algebraic bridges for real four-slice absorption

The base quotient is identified with the nontrivial characteristic factor of
`diagonal p * assemblyResidual A p`. The actual Krylov residual is identified
in a supplied normalized spectral basis, and explicit real-C3 is transferred
to the base pencil and to continuous nearby quotient operators.

The normalized spectral basis and the transverse implicit-function chart are
not constructed here. Consequently the requested theorem
`fourSlice_real_absorption_hasRankLe_eight` remains unproved.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.FourSlice

open Matrix Polynomial Filter
open scoped BigOperators Topology

/-- At zero the second quotient is diagonal, despite the rank-one term in H. -/
public theorem absorptionC₂_zero (D : SliceMatrix) (p : SliceVector) :
    absorptionC₂ D p 0 = diagonal (fun i : Fin 3 => (p i.castSucc)⁻¹) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [absorptionC₂, absorptionL₂, assemblyP, assemblyE, assemblyH,
      assemblyOnes, Matrix.mul_apply, Fin.sum_univ_four, Matrix.diagonal_apply]

/-- The inverse of the zero-parameter second quotient is explicit. -/
public theorem absorptionC₂_zero_inv (D : SliceMatrix) (p : SliceVector)
    (hp : ∀ i, p i ≠ 0) :
    (absorptionC₂ D p 0)⁻¹ = diagonal (fun i : Fin 3 => p i.castSucc) := by
  rw [absorptionC₂_zero]
  apply Matrix.inv_eq_left_inv
  rw [Matrix.diagonal_mul_diagonal]
  simp [hp]

/-- All nonzero coordinates give an invertible second quotient at the base. -/
public theorem absorptionC₂_zero_det (D : SliceMatrix) (p : SliceVector)
    (hp : ∀ i, p i ≠ 0) : (absorptionC₂ D p 0).det ≠ 0 := by
  rw [absorptionC₂_zero, Matrix.det_diagonal]
  exact Finset.prod_ne_zero_iff.mpr (fun i _ => inv_ne_zero (hp i.castSucc))

/-- The fixed inclusion and projection recover every matrix with zero column sums. -/
public theorem assemblyE_P_of_sum_zero (B : Matrix (Fin 4) (Fin 4) ℝ)
    (hB : ∀ j, ∑ i, B i j = 0) : assemblyE * (assemblyP * B) = B := by
  ext i j
  have hj := hB j
  simp only [Fin.sum_univ_four] at hj
  fin_cases i <;>
    simp [assemblyE, assemblyP, Matrix.mul_apply, Fin.sum_univ_three]
  linarith

/-- In normalized coordinates the base quotient is the compression of the
weighted residual by the fixed sum-zero inclusion. -/
public theorem absorption_base_quotient (A D : SliceMatrix) (p : SliceVector)
    (hp : ∀ i, p i ≠ 0) :
    (absorptionC₂ D p 0)⁻¹ * absorptionC₁ A D p 0 =
      (assemblyP * (diagonal p * assemblyResidual A p)) * assemblyE := by
  rw [absorptionC₂_zero_inv D p hp]
  have hscale : diagonal (fun i : Fin 3 => p i.castSucc) * assemblyP =
      assemblyP * diagonal p := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [assemblyP, Matrix.diagonal_mul, Matrix.mul_diagonal]
  change diagonal (fun i : Fin 3 => p i.castSucc) *
      (assemblyP * (assemblyResidual A p - 0 • assemblyResidual D p) * assemblyE) = _
  simp only [zero_smul, sub_zero, ← Matrix.mul_assoc]
  rw [hscale]

/-- The weighted residual has image in the coordinate-sum-zero hyperplane. -/
public theorem weighted_residual_factor (A : SliceMatrix) (p : SliceVector)
    (hp : ∀ i, p i ≠ 0) :
    diagonal p * assemblyResidual A p =
      assemblyE * (assemblyP * (diagonal p * assemblyResidual A p)) := by
  apply Eq.symm
  apply assemblyE_P_of_sum_zero
  intro j
  have hj := congrFun (assemblyResidual_vecMul A p hp) j
  simpa only [Matrix.vecMul_apply_eq_sum, Pi.zero_apply, Matrix.diagonal_mul] using hj

/-- Exactly one zero factor is removed, even when the quotient has a zero root. -/
public theorem weighted_residual_charpoly (A D : SliceMatrix) (p : SliceVector)
    (hp : ∀ i, p i ≠ 0) :
    (diagonal p * assemblyResidual A p).charpoly =
      X * ((absorptionC₂ D p 0)⁻¹ * absorptionC₁ A D p 0).charpoly := by
  conv_lhs => rw [weighted_residual_factor A p hp]
  rw [Matrix.charpoly_mul_comm_of_le _ _ (by decide)]
  rw [← absorption_base_quotient A D p hp]
  simp

/-- The monic residual cubic is the characteristic polynomial of the base pencil. -/
public theorem absorption_base_residual_cubic (A D : SliceMatrix) (p : SliceVector)
    (hp : ∀ i, p i ≠ 0) :
    (diagonal p * assemblyResidual A p).charpoly / X =
      ((absorptionC₂ D p 0)⁻¹ * absorptionC₁ A D p 0).charpoly := by
  rw [weighted_residual_charpoly A D p hp]
  exact mul_div_cancel_left₀ _ Polynomial.X_ne_zero

/-- A cyclic interpolant is diagonal in any normalized spectral basis. -/
public theorem krylovOperator_spectral_coordinates
    (F : SliceMatrix) (S : SliceMatrixˣ) (μ d : SliceVector) (u y : SliceVector)
    (hu : (Div443.realKrylov F u).det ≠ 0) (hd : ∀ i, d i ≠ 0)
    (hF : F = S.val * diagonal μ * S.inv)
    (hcoord : S.inv *ᵥ u = fun i => (d i)⁻¹) :
    Div443.krylovOperator F u y =
      S.val * diagonal (fun i => d i * (S.inv *ᵥ y) i) * S.inv := by
  apply Eq.symm
  apply Div443.krylovOperator_unique F _ u y hu
  · rw [hF]
    simp only [Matrix.mul_assoc, ← Matrix.mul_assoc S.inv S.val,
      S.inv_val, Matrix.one_mul]
    have hdiag : diagonal (fun i => d i * (S.inv *ᵥ y) i) * diagonal μ =
        diagonal μ * diagonal (fun i => d i * (S.inv *ᵥ y) i) := by
      simp only [Matrix.diagonal_mul_diagonal]
      congr 1
      ext i
      ring
    simpa only [Matrix.mul_assoc] using
      congrArg (fun B : SliceMatrix => S.val * B * S.inv) hdiag
  · rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hcoord]
    have hdiag : diagonal (fun i => d i * (S.inv *ᵥ y) i) *ᵥ
        (fun i => (d i)⁻¹) = S.inv *ᵥ y := by
      ext i
      simp only [Matrix.mulVec_diagonal]
      field_simp [hd i]
    rw [hdiag, Matrix.mulVec_mulVec, S.val_inv, Matrix.one_mulVec]

/-- Coordinate form of the weighted diagonal subtraction. -/
public theorem weighted_residual_eq (B : SliceMatrix) (p : SliceVector)
    (hp : ∀ i, p i ≠ 0) :
    diagonal p * assemblyResidual B p =
      diagonal p * B - diagonal (p ᵥ* B) := by
  rw [assemblyResidual, Matrix.mul_sub, Matrix.diagonal_mul_diagonal]
  congr 1
  congr 1
  ext i
  field_simp [hp i]

/-- The residual-operator identity in a supplied normalized spectral basis.
Here `B = diagonal d * S⁻¹ A S` is precisely the congruence transform
`Sᵀ Ω A S` when `Sᵀ Ω S = diagonal d`. -/
public theorem krylov_residual_spectral_coordinates
    (F A B : SliceMatrix) (S : SliceMatrixˣ) (μ d : SliceVector)
    (u p : SliceVector)
    (hu : (Div443.realKrylov F u).det ≠ 0) (hd : ∀ i, d i ≠ 0)
    (hp : ∀ i, p i ≠ 0)
    (hF : F = S.val * diagonal μ * S.inv)
    (hcoord : S.inv *ᵥ u = fun i => (d i)⁻¹)
    (hB : B = diagonal d * S.inv * A * S.val)
    (hker : assemblySkew B *ᵥ p = 0) :
    S.inv * (Div443.krylovOperator F u (S.val *ᵥ p) * A -
      Div443.krylovOperator F u (A *ᵥ (S.val *ᵥ p))) * S.val =
        diagonal p * assemblyResidual B p := by
  have hJ := krylovOperator_spectral_coordinates F S μ d u (S.val *ᵥ p)
    hu hd hF hcoord
  simp only [Matrix.mulVec_mulVec, S.inv_val, Matrix.one_mulVec] at hJ
  have hJA := krylovOperator_spectral_coordinates F S μ d u
    (A *ᵥ (S.val *ᵥ p)) hu hd hF hcoord
  have hBp : B *ᵥ p = fun i => d i * (S.inv *ᵥ (A *ᵥ (S.val *ᵥ p))) i := by
    rw [hB]
    simp only [← Matrix.mulVec_mulVec]
    ext i
    simp only [Matrix.mulVec_diagonal]
  have hrow : p ᵥ* B = B *ᵥ p := by
    have heq : B *ᵥ p - B.transpose *ᵥ p = 0 := by
      simpa only [assemblySkew, Matrix.sub_mulVec] using hker
    rw [← Matrix.mulVec_transpose]
    exact (sub_eq_zero.mp heq).symm
  have hdp : diagonal (fun i => d i * p i) = diagonal p * diagonal d := by
    rw [Matrix.diagonal_mul_diagonal]
    congr 1
    ext i
    exact mul_comm _ _
  rw [weighted_residual_eq B p hp, hJ, hJA]
  simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_assoc,
    ← Matrix.mul_assoc S.inv S.val, S.inv_val, Matrix.one_mul,
    Matrix.mul_one]
  rw [← hBp, ← hrow, hdp, hB]
  simp only [Matrix.mul_assoc]

/-- Congruence coordinates supply the matrix identity used in the preceding lemma. -/
public theorem congruence_spectral_coordinates (Ω A : SliceMatrix)
    (S : SliceMatrixˣ) (d : SliceVector)
    (hΩ : S.val.transpose * Ω * S.val = diagonal d) :
    S.val.transpose * Ω * A * S.val = diagonal d * S.inv * A * S.val := by
  rw [← hΩ]
  simp only [Matrix.mul_assoc, S.val_inv, Matrix.one_mul]

/-- Similarity identifies the actual residual cubic with the base quotient cubic. -/
public theorem absorption_cubic_eq_of_similarity
    (T A D : SliceMatrix) (S : SliceMatrixˣ) (p : SliceVector)
    (hp : ∀ i, p i ≠ 0)
    (hT : S.inv * T * S.val = diagonal p * assemblyResidual A p) :
    T.charpoly / X =
      ((absorptionC₂ D p 0)⁻¹ * absorptionC₁ A D p 0).charpoly := by
  have hc := congrArg (fun B : SliceMatrix => B.charpoly) hT
  have hconj : (S.inv * T * S.val).charpoly = T.charpoly := by
    rw [Matrix.charpoly_mul_comm, ← Matrix.mul_assoc, S.val_inv, Matrix.one_mul]
  rw [hconj] at hc
  rw [hc]
  exact absorption_base_residual_cubic A D p hp

/-- Explicit real-C3 transfers directly to any continuous family of quotient
operators through the base pencil. No complex-root specialization is used. -/
public theorem eventually_quotient_split_of_realC3
    (T A D : SliceMatrix) (S : SliceMatrixˣ) (p : SliceVector)
    (hp : ∀ i, p i ≠ 0)
    (hT : S.inv * T * S.val = diagonal p * assemblyResidual A p)
    (Q : ℝ → Matrix (Fin 3) (Fin 3) ℝ)
    (hQ : Q 0 = (absorptionC₂ D p 0)⁻¹ * absorptionC₁ A D p 0)
    (hc : ∀ x, ContinuousAt (fun ε => (Q ε).charpoly.eval x) 0)
    (hC3 : ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      T.charpoly / X = (X - C r₀) * (X - C r₁) * (X - C r₂)) :
    ∀ᶠ ε in 𝓝 (0 : ℝ), (Q ε).charpoly.Splits ∧ (Q ε).charpoly.Separable := by
  obtain ⟨r₀, r₁, r₂, h01, h12, hfactor⟩ := hC3
  apply eventually_cubic_split_of_factorization (fun ε => (Q ε).charpoly)
    r₀ r₁ r₂ h01 h12
  · intro ε
    simp
  · intro ε
    exact (Q ε).charpoly_monic.ne_zero
  · exact hc
  · rw [hQ, ← absorption_cubic_eq_of_similarity T A D S p hp hT]
    exact hfactor

/-- Once a real local solution curve has been constructed, the explicit
real-C3 condition supplies the spectral conditions for the eight-term count.
The curve and its continuity properties are hypotheses of this reduction. -/
public theorem hasRankLe_eight_of_realC3_curve
    (T : Tensor3 ℝ 4 4 4) (d₀ d₁ p₀ : SliceVector)
    (R : SliceMatrix) (S : SliceMatrixˣ)
    (hp₀ : ∀ i, p₀ i ≠ 0)
    (hR : S.inv * R * S.val = diagonal p₀ * assemblyResidual (T 2) p₀)
    (h₀ : T 0 = diagonal d₀) (h₁ : T 1 = diagonal d₁ + assemblyOnes)
    (p z : ℝ → SliceVector) (η : ℝ → ℝ)
    (hpbase : p 0 = p₀) (hηbase : η 0 = 0)
    (hcurve : ∀ᶠ ε in 𝓝 (0 : ℝ),
      AbsorptionEquations (T 2) (T 3) (p ε) (z ε) (η ε) ε)
    (hdet : ContinuousAt (fun ε => (absorptionC₂ (T 3) (p ε) ε).det) 0)
    (hc : ∀ x, ContinuousAt (fun ε =>
      ((absorptionC₂ (T 3) (p ε) ε)⁻¹ *
        absorptionC₁ (T 2) (T 3) (p ε) (η ε)).charpoly.eval x) 0)
    (hC3 : ∃ r₀ r₁ r₂ : ℝ, r₀ < r₁ ∧ r₁ < r₂ ∧
      R.charpoly / X = (X - C r₀) * (X - C r₁) * (X - C r₂)) :
    HasRankLe T 8 := by
  let Q : ℝ → Matrix (Fin 3) (Fin 3) ℝ := fun ε =>
    (absorptionC₂ (T 3) (p ε) ε)⁻¹ *
      absorptionC₁ (T 2) (T 3) (p ε) (η ε)
  have hQ : Q 0 = (absorptionC₂ (T 3) p₀ 0)⁻¹ *
      absorptionC₁ (T 2) (T 3) p₀ 0 := by
    simp only [Q, hpbase, hηbase]
  have hs := eventually_quotient_split_of_realC3 R (T 2) (T 3) S p₀ hp₀
    hR Q hQ hc hC3
  have hdetbase : (absorptionC₂ (T 3) (p 0) 0).det ≠ 0 := by
    rw [hpbase]
    exact absorptionC₂_zero_det (T 3) p₀ hp₀
  have hd := hdet.eventually_ne hdetbase
  have hall : ∀ᶠ ε in 𝓝[>] (0 : ℝ),
      0 < ε ∧ AbsorptionEquations (T 2) (T 3) (p ε) (z ε) (η ε) ε ∧
      (absorptionC₂ (T 3) (p ε) ε).det ≠ 0 ∧
      (Q ε).charpoly.Splits ∧ (Q ε).charpoly.Separable := by
    filter_upwards [self_mem_nhdsWithin, hcurve.filter_mono nhdsWithin_le_nhds,
      hd.filter_mono nhdsWithin_le_nhds, hs.filter_mono nhdsWithin_le_nhds]
      with ε hpos heq hdetε hspec
    exact ⟨hpos, heq, hdetε, hspec⟩
  obtain ⟨ε, hpos, heq, hdetε, hsplit, hsep⟩ := hall.exists
  exact hasRankLe_eight_of_absorption_point T d₀ d₁ (p ε) (z ε) (η ε) ε
    h₀ h₁ heq (ne_of_gt hpos) hdetε hsep hsplit

/-- An eight-term decomposition in invertible left and right coordinates
transports back to the original slices. -/
public theorem hasRankLe_eight_of_invertible_coordinates
    (T : Tensor3 ℝ 4 4 4) (P Q : SliceMatrixˣ)
    (h : HasRankLe (fun i => P.val * T i * Q.val) 8) : HasRankLe T 8 := by
  have ht := hasRankLe_mul_right Q.inv (hasRankLe_mul_left P.inv h)
  convert ht using 1
  funext i
  calc
    T i = (P.inv * P.val) * T i * (Q.val * Q.inv) := by
      rw [P.inv_val, Q.val_inv, Matrix.one_mul, Matrix.mul_one]
    _ = P.inv * (P.val * T i * Q.val) * Q.inv := by
      simp only [Matrix.mul_assoc]


end Maxrank444.Real.FourSlice
