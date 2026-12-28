module

public import Maxrank444.Foundations.TensorRank
public import Mathlib.FieldTheory.Separable
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.Analysis.Calculus.ImplicitFunction.ProdDomain
import Mathlib.Tactic

/-!
# Real four-slice absorption: exact algebraic recovery

This module translates the kernel, quotient and five-plus-three recovery steps
of `Closure.RankOneAbsorption` to the real field. It also proves real local
zero-curve existence for a supplied nonsingular chart and persistence of a
simple split cubic under continuous perturbation. Constructing the absorption
chart from skew-kernel and Krylov base data, and identifying its base quotient
with the Krylov residual cubic, remain unproved; consequently the universal
four-slice absorption theorem is not asserted here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.FourSlice

open scoped BigOperators

abbrev SliceMatrix := Matrix (Fin 4) (Fin 4) ℝ
abbrev SliceVector := Fin 4 → ℝ

def assemblyOnes : SliceMatrix := fun _ _ ↦ 1

def assemblySkew (A : SliceMatrix) : SliceMatrix := A - A.transpose

def assemblyResidual (A : SliceMatrix) (p : SliceVector) : SliceMatrix :=
  A - Matrix.diagonal (fun i ↦ (Matrix.vecMul p A) i / p i)

def assemblyH (p : SliceVector) : SliceMatrix :=
  Matrix.diagonal (fun i ↦ (p i)⁻¹) - assemblyOnes

def assemblyE : Matrix (Fin 4) (Fin 3) ℝ :=
  fun i j ↦ (if i = j.castSucc then 1 else 0) - (if i = 3 then 1 else 0)

def assemblyP : Matrix (Fin 3) (Fin 4) ℝ :=
  fun i j ↦ if i.castSucc = j then 1 else 0

def NormalizedPoint (p : SliceVector) : Prop :=
  (∀ i, p i ≠ 0) ∧ ∑ i, p i = 1

/-- Diagonal subtraction gives the prescribed left kernel. -/
theorem assemblyResidual_vecMul (A : SliceMatrix) (p : SliceVector)
    (hp : ∀ i, p i ≠ 0) : Matrix.vecMul p (assemblyResidual A p) = 0 := by
  ext i
  simp only [assemblyResidual, Matrix.vecMul_sub, Pi.sub_apply, Matrix.vecMul_diagonal,
    Pi.zero_apply]
  field_simp [hp i]
  ring

/-- The same subtraction turns the right action on `p` into the skew action. -/
theorem assemblyResidual_mulVec (A : SliceMatrix) (p : SliceVector)
    (hp : ∀ i, p i ≠ 0) :
    (assemblyResidual A p).mulVec p = (assemblySkew A).mulVec p := by
  ext i
  simp only [assemblyResidual, assemblySkew, Matrix.sub_mulVec, Pi.sub_apply,
    Matrix.mulVec_diagonal, Matrix.mulVec_transpose]
  field_simp [hp i]

/-- Both kernel identities for `H` use the affine normalization. -/
theorem assemblyH_kernels (p : SliceVector) (hp : NormalizedPoint p) :
    Matrix.vecMul p (assemblyH p) = 0 ∧ (assemblyH p).mulVec p = 0 := by
  constructor
  · ext i
    simp only [assemblyH, Matrix.vecMul_sub, Pi.sub_apply, Matrix.vecMul_diagonal]
    simp [Matrix.vecMul, dotProduct, assemblyOnes, hp.1 i, hp.2]
  · ext i
    simp only [assemblyH, Matrix.sub_mulVec, Pi.sub_apply, Matrix.mulVec_diagonal]
    simp [Matrix.mulVec, dotProduct, assemblyOnes, hp.1 i, hp.2]

/-- The two residual slices in (11). -/
def absorptionL₁ (A D : SliceMatrix) (p : SliceVector) (η : ℝ) : SliceMatrix :=
  assemblyResidual A p - η • assemblyResidual D p

def absorptionL₂ (D : SliceMatrix) (p : SliceVector) (ε : ℝ) : SliceMatrix :=
  assemblyH p + ε • assemblyResidual D p

/-- Equation (11), before imposing the spectral open conditions. -/
def AbsorptionEquations (A D : SliceMatrix) (p z : SliceVector) (η ε : ℝ) : Prop :=
  NormalizedPoint p ∧
    (1 + ε • (Matrix.diagonal p * assemblyResidual D p)).mulVec z =
      ε • (Matrix.diagonal p * assemblySkew D).mulVec p ∧
    (assemblySkew A - η • assemblySkew D).mulVec p -
      (absorptionL₁ A D p η).mulVec z = 0

/-- The middle equation forces the required zero coordinate sum. -/
theorem absorption_sum_z (A D : SliceMatrix) (p z : SliceVector) (η ε : ℝ)
    (h : AbsorptionEquations A D p z η ε) : ∑ i, z i = 0 := by
  have hn (v : SliceVector) : p ⬝ᵥ (assemblyResidual D p).mulVec v = 0 := by
    rw [Matrix.dotProduct_mulVec, assemblyResidual_vecMul D p h.1.1]
    simp
  have hs : p ⬝ᵥ (assemblySkew D).mulVec p = 0 := by
    rw [← assemblyResidual_mulVec D p h.1.1]
    exact hn p
  have heq := congrArg (fun v : SliceVector ↦ ∑ i, v i) h.2.1
  simp only [Matrix.add_mulVec, Matrix.one_mulVec, Matrix.smul_mulVec,
    ← Matrix.mulVec_mulVec, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    Matrix.mulVec_diagonal, Finset.sum_add_distrib, ← Finset.mul_sum] at heq
  change (∑ i, z i) + ε * (p ⬝ᵥ (assemblyResidual D p).mulVec z) =
    ε * (p ⬝ᵥ (assemblySkew D).mulVec p) at heq
  simpa [hn, hs] using heq

/-- Equation (11) gives both common kernels and the displayed identity `L₁(p-z)=G`. -/
theorem absorption_kernels (A D : SliceMatrix) (p z : SliceVector) (η ε : ℝ)
    (h : AbsorptionEquations A D p z η ε) :
    Matrix.vecMul p (absorptionL₁ A D p η) = 0 ∧
      Matrix.vecMul p (absorptionL₂ D p ε) = 0 ∧
      (absorptionL₁ A D p η).mulVec (p - z) = 0 ∧
      (absorptionL₂ D p ε).mulVec (p - z) = 0 := by
  have hH := assemblyH_kernels p h.1
  have hz := absorption_sum_z A D p z η ε h
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [absorptionL₁, Matrix.vecMul_sub, Matrix.vecMul_smul,
      assemblyResidual_vecMul _ p h.1.1]
  · simp [absorptionL₂, Matrix.vecMul_add, Matrix.vecMul_smul, hH.1,
      assemblyResidual_vecMul D p h.1.1]
  · have hid : (absorptionL₁ A D p η).mulVec (p - z) =
        (assemblySkew A - η • assemblySkew D).mulVec p -
          (absorptionL₁ A D p η).mulVec z := by
      rw [Matrix.mulVec_sub]
      simp only [absorptionL₁, Matrix.sub_mulVec, Matrix.smul_mulVec,
        assemblyResidual_mulVec _ p h.1.1]
    exact hid.trans h.2.2
  · have hHz : (assemblyH p).mulVec z = fun i ↦ z i / p i := by
      ext i
      simp only [assemblyH, Matrix.sub_mulVec, Pi.sub_apply, Matrix.mulVec_diagonal]
      simp [assemblyOnes, Matrix.mulVec, dotProduct, hz, div_eq_mul_inv, mul_comm]
    rw [absorptionL₂, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.mulVec_sub,
      hH.2, hHz, zero_sub, Matrix.mulVec_sub, assemblyResidual_mulVec D p h.1.1]
    ext i
    have hm := congrFun h.2.1 i
    simp only [Matrix.add_mulVec, Matrix.one_mulVec, Matrix.smul_mulVec,
      ← Matrix.mulVec_mulVec, Matrix.mulVec_diagonal, Pi.add_apply,
      Pi.smul_apply, smul_eq_mul] at hm
    simp only [Pi.add_apply, Pi.neg_apply, Pi.smul_apply, Pi.sub_apply, Pi.zero_apply,
      smul_eq_mul]
    field_simp [h.1.1 i]
    linear_combination -hm

/-- The lift from the first three coordinates to `ker pᵀ`. -/
def absorptionU (p : SliceVector) : Matrix (Fin 4) (Fin 3) ℝ :=
  fun i j ↦ if i = 3 then -(p j.castSucc / p 3) else if i = j.castSucc then 1 else 0

/-- Projection along `p-z` onto the coordinate-sum-zero hyperplane. -/
def absorptionProjection (p z : SliceVector) : SliceMatrix :=
  (1 : SliceMatrix) - Matrix.of (fun i _ ↦ p i - z i)

def absorptionQ (p z : SliceVector) : Matrix (Fin 3) (Fin 4) ℝ :=
  assemblyP * absorptionProjection p z

/-- Recover any matrix with the two specified kernels from its three-dimensional quotient. -/
theorem absorption_factor (L : SliceMatrix) (p z : SliceVector)
    (hp : p 3 ≠ 0) (hs : ∑ i, (p i - z i) = 1)
    (hl : Matrix.vecMul p L = 0) (hr : L.mulVec (p - z) = 0) :
    L = absorptionU p * (assemblyP * L * assemblyE) * absorptionQ p z := by
  have hu : absorptionU p * assemblyP * L = L := by
    ext i j
    have hk := congrFun hl j
    simp [Matrix.vecMul, dotProduct, Fin.sum_univ_succ] at hk
    fin_cases i <;>
      simp [absorptionU, assemblyP, Matrix.mul_apply, Fin.sum_univ_succ]
    field_simp [hp]
    linear_combination -hk
  have he : assemblyE * assemblyP * absorptionProjection p z =
      absorptionProjection p z := by
    ext i j
    have hs' := hs
    simp [Fin.sum_univ_succ] at hs'
    fin_cases i <;>
      simp [assemblyE, assemblyP, absorptionProjection, Matrix.mul_apply,
        Matrix.one_apply, Fin.sum_univ_succ]
    fin_cases j <;> norm_num <;> linear_combination hs'
  have hL : L * absorptionProjection p z = L := by
    rw [absorptionProjection, Matrix.mul_sub, Matrix.mul_one]
    suffices L * Matrix.of (fun i _ ↦ p i - z i) = 0 by rw [this, sub_zero]
    ext i j
    exact congrFun hr i
  symm
  calc
    absorptionU p * (assemblyP * L * assemblyE) * absorptionQ p z =
        (absorptionU p * assemblyP * L) *
          (assemblyE * assemblyP * absorptionProjection p z) := by
      simp only [absorptionQ, Matrix.mul_assoc]
    _ = L := by rw [hu, he, hL]

/-- A simple split real spectrum supplies an exact eigenbasis on the quotient. -/
theorem absorption_eigenbasis (A : Matrix (Fin 3) (Fin 3) ℝ) (hA : A.charpoly.Separable) (hsplit : A.charpoly.Splits) :
    ∃ (S : (Matrix (Fin 3) (Fin 3) ℝ)ˣ) (d : Fin 3 → ℝ),
      A = S.val * Matrix.diagonal d * S.inv := by
  classical
  have hc : Fintype.card (A.charpoly.rootSet ℝ) = Fintype.card (Fin 3) := by
    rw [Polynomial.card_rootSet_eq_natDegree hA
      (show (A.charpoly.map (algebraMap ℝ ℝ)).Splits by simpa using hsplit)]
    simp
  let e : Fin 3 ≃ A.charpoly.rootSet ℝ := (Fintype.equivOfCardEq hc).symm
  let d : Fin 3 → ℝ := fun i ↦ (e i).val
  have hd : Function.Injective d := Subtype.val_injective.comp e.injective
  have he (i : Fin 3) : Module.End.HasEigenvalue A.toLin' (d i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin']
    simpa [d, Polynomial.IsRoot, Polynomial.aeval_def] using
      Polynomial.aeval_eq_zero_of_mem_rootSet (e i).property
  choose v hv using fun i ↦ (he i).exists_hasEigenvector
  let b := basisOfPiSpaceOfLinearIndependent
    (Module.End.eigenvectors_linearIndependent' A.toLin' d hd v hv)
  let b₀ := Pi.basisFun ℝ (Fin 3)
  let S := b₀.toMatrix b
  let V := b.toMatrix b₀
  have hSV : S * V = 1 := b₀.toMatrix_mul_toMatrix_flip b
  have hVS : V * S = 1 := b.toMatrix_mul_toMatrix_flip b₀
  refine ⟨⟨S, V, hSV, hVS⟩, d, ?_⟩
  change A = S * Matrix.diagonal d * V
  have hAS : A * S = S * Matrix.diagonal d := by
    ext i j
    rw [Matrix.mul_diagonal]
    have hij := congrFun (hv j).apply_eq_smul i
    simpa [S, b₀, b, Module.Basis.toMatrix_apply, Matrix.toLin'_apply,
      Matrix.mulVec, dotProduct, Matrix.mul_apply, mul_comm] using hij
  calc
    A = A * (S * V) := by rw [hSV, Matrix.mul_one]
    _ = S * Matrix.diagonal d * V := by rw [← Matrix.mul_assoc, hAS]

def absorptionC₁ (A D : SliceMatrix) (p : SliceVector) (η : ℝ) :
    Matrix (Fin 3) (Fin 3) ℝ := assemblyP * absorptionL₁ A D p η * assemblyE

def absorptionC₂ (D : SliceMatrix) (p : SliceVector) (ε : ℝ) :
    Matrix (Fin 3) (Fin 3) ℝ := assemblyP * absorptionL₂ D p ε * assemblyE

/-- The three common factors are exactly `U_p C₂ S` and `S⁻¹ Q_z`. -/
theorem absorption_pair_factors (A D : SliceMatrix) (p z : SliceVector) (η ε : ℝ)
    (h : AbsorptionEquations A D p z η ε)
    (hC : (absorptionC₂ D p ε).det ≠ 0)
    (S : (Matrix (Fin 3) (Fin 3) ℝ)ˣ) (d : Fin 3 → ℝ)
    (hd : (absorptionC₂ D p ε)⁻¹ * absorptionC₁ A D p η =
      S.val * Matrix.diagonal d * S.inv) :
    let X := absorptionU p * absorptionC₂ D p ε * S.val
    let Y := S.inv * absorptionQ p z
    absorptionL₁ A D p η = X * Matrix.diagonal d * Y ∧
      absorptionL₂ D p ε = X * Matrix.diagonal (fun _ : Fin 3 ↦ (1 : ℝ)) * Y := by
  have hk := absorption_kernels A D p z η ε h
  have hs : ∑ i, (p i - z i) = 1 := by
    rw [Finset.sum_sub_distrib, h.1.2, absorption_sum_z A D p z η ε h, sub_zero]
  have h₁ := absorption_factor (absorptionL₁ A D p η) p z (h.1.1 3) hs hk.1 hk.2.2.1
  have h₂ := absorption_factor (absorptionL₂ D p ε) p z (h.1.1 3) hs hk.2.1 hk.2.2.2
  have hC₁ : absorptionC₁ A D p η =
      absorptionC₂ D p ε * S.val * Matrix.diagonal d * S.inv := by
    calc
      absorptionC₁ A D p η = absorptionC₂ D p ε *
          ((absorptionC₂ D p ε)⁻¹ * absorptionC₁ A D p η) :=
        (Matrix.mul_nonsing_inv_cancel_left _ _ (isUnit_iff_ne_zero.mpr hC)).symm
      _ = _ := by rw [hd]; simp only [Matrix.mul_assoc]
  constructor
  · rw [show assemblyP * absorptionL₁ A D p η * assemblyE =
        absorptionC₁ A D p η from rfl, hC₁] at h₁
    simpa only [Matrix.mul_assoc] using h₁
  · change absorptionL₂ D p ε =
      (absorptionU p * absorptionC₂ D p ε * S.val) *
        Matrix.diagonal (fun _ : Fin 3 ↦ (1 : ℝ)) * (S.inv * absorptionQ p z)
    rw [Matrix.diagonal_one, Matrix.mul_one, Matrix.mul_assoc _ S.val,
      ← Matrix.mul_assoc S.val S.inv, S.val_inv, Matrix.one_mul]
    exact h₂

/-- Four diagonal units, the all-ones matrix, and the three common residual factors.
The third-mode coefficients of the residual terms are `0,0,d_j+η/ε,1/ε`. -/
theorem hasRankLe_eight_of_absorption_factors (T : Tensor3 ℝ 4 4 4)
    (d₀ d₁ p : SliceVector) (η ε : ℝ) (hε : ε ≠ 0)
    (h₀ : T 0 = Matrix.diagonal d₀) (h₁ : T 1 = Matrix.diagonal d₁ + assemblyOnes)
    (X : Matrix (Fin 4) (Fin 3) ℝ) (Y : Matrix (Fin 3) (Fin 4) ℝ) (d : Fin 3 → ℝ)
    (hL₁ : absorptionL₁ (T 2) (T 3) p η = X * Matrix.diagonal d * Y)
    (hL₂ : absorptionL₂ (T 3) p ε = X * Matrix.diagonal (fun _ : Fin 3 ↦ (1 : ℝ)) * Y) :
    HasRankLe T 8 := by
  let a : Fin 4 → SliceVector :=
    ![d₀, d₁,
      fun i ↦ Matrix.vecMul p (T 2) i / p i - (η / ε) * (p i)⁻¹,
      fun i ↦ Matrix.vecMul p (T 3) i / p i - ε⁻¹ * (p i)⁻¹]
  let b : Fin 4 → ℝ := ![0, 1, η / ε, ε⁻¹]
  let c : Fin 4 → Fin 3 → ℝ := ![0, 0, fun j ↦ d j + η / ε, fun _ ↦ ε⁻¹]
  have hlin : X * Matrix.diagonal (fun j ↦ d j + η / ε) * Y =
      absorptionL₁ (T 2) (T 3) p η + (η / ε) • absorptionL₂ (T 3) p ε := by
    have hd : Matrix.diagonal (fun j ↦ d j + η / ε) =
        Matrix.diagonal d + (η / ε) • Matrix.diagonal (fun _ : Fin 3 ↦ (1 : ℝ)) := by
      ext i j
      simp only [Matrix.diagonal_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
      split_ifs <;> ring
    rw [hd, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
      ← hL₁, ← hL₂]
  have hconst : X * Matrix.diagonal (fun _ ↦ ε⁻¹) * Y =
      ε⁻¹ • absorptionL₂ (T 3) p ε := by
    rw [show Matrix.diagonal (fun _ : Fin 3 ↦ ε⁻¹) =
        ε⁻¹ • Matrix.diagonal (fun _ : Fin 3 ↦ (1 : ℝ)) by
      ext i j
      simp [Matrix.diagonal_apply, Matrix.one_apply]]
    rw [Matrix.mul_smul, Matrix.smul_mul, ← hL₂]
  have hsplit : T = (fun k ↦ Matrix.diagonal (a k)) +
      rankOne (fun _ ↦ 1) (fun _ ↦ 1) b +
      (fun k ↦ X * Matrix.diagonal (c k) * Y) := by
    funext k
    fin_cases k
    · ext i j
      simp [a, b, c, rankOne, h₀]
    · ext i j
      simp [a, b, c, rankOne, h₁, assemblyOnes]
    · change T 2 = Matrix.diagonal (a 2) +
        (rankOne (fun _ ↦ 1) (fun _ ↦ 1) b) 2 +
        X * Matrix.diagonal (fun j ↦ d j + η / ε) * Y
      rw [hlin]
      ext i j
      simp only [a, b, Matrix.cons_val, rankOne, Matrix.of_apply, absorptionL₁, absorptionL₂,
        assemblyResidual, assemblyH, assemblyOnes, Matrix.add_apply, Matrix.sub_apply,
        Matrix.smul_apply, Matrix.diagonal_apply, smul_eq_mul, one_mul]
      split_ifs <;> field_simp [hε] <;> ring
    · change T 3 = Matrix.diagonal (a 3) +
        (rankOne (fun _ ↦ 1) (fun _ ↦ 1) b) 3 +
        X * Matrix.diagonal (fun _ ↦ ε⁻¹) * Y
      rw [hconst]
      ext i j
      simp only [a, b, Matrix.cons_val, rankOne, Matrix.of_apply, absorptionL₂, assemblyResidual,
        assemblyH, assemblyOnes, Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply,
        Matrix.diagonal_apply, smul_eq_mul, one_mul]
      split_ifs <;> field_simp [hε] <;> ring
  rw [hsplit]
  exact hasRankLe_add
    (hasRankLe_add (hasRankLe_of_diag a) (hasRankLe_rankOne _ _ b))
    (hasRankLe_mul_right Y (hasRankLe_mul_left X (hasRankLe_of_diag c)))

/-- The algebraic end game, with the spectral open condition stated as separability. -/
theorem hasRankLe_eight_of_absorption_point (T : Tensor3 ℝ 4 4 4)
    (d₀ d₁ p z : SliceVector) (η ε : ℝ)
    (h₀ : T 0 = Matrix.diagonal d₀) (h₁ : T 1 = Matrix.diagonal d₁ + assemblyOnes)
    (h : AbsorptionEquations (T 2) (T 3) p z η ε) (hε : ε ≠ 0)
    (hC : (absorptionC₂ (T 3) p ε).det ≠ 0)
    (hs : ((absorptionC₂ (T 3) p ε)⁻¹ * absorptionC₁ (T 2) (T 3) p η).charpoly.Separable)
    (hsplit : ((absorptionC₂ (T 3) p ε)⁻¹ * absorptionC₁ (T 2) (T 3) p η).charpoly.Splits) :
    HasRankLe T 8 := by
  obtain ⟨S, d, hd⟩ := absorption_eigenbasis _ hs hsplit
  have hf := absorption_pair_factors (T 2) (T 3) p z η ε h hC S d hd
  exact hasRankLe_eight_of_absorption_factors T d₀ d₁ p η ε hε h₀ h₁ _ _ d hf.1 hf.2


open Filter
open scoped Topology

/-- A real square chart with invertible partial derivative has a real local
zero curve. This isolates the analytic step from constructing the chart. -/
public theorem real_local_zero_curve
    (f : ℝ × (Fin 3 → ℝ) → (Fin 3 → ℝ))
    (q₀ : Fin 3 → ℝ)
    (L : (ℝ × (Fin 3 → ℝ)) →L[ℝ] (Fin 3 → ℝ))
    (hf : HasStrictFDerivAt f L (0, q₀))
    (hL : (L.comp (ContinuousLinearMap.inr ℝ ℝ (Fin 3 → ℝ))).IsInvertible)
    (hzero : f (0, q₀) = 0) :
    ∃ q : ℝ → (Fin 3 → ℝ), q 0 = q₀ ∧ ContinuousAt q 0 ∧
      ∀ᶠ ε in 𝓝 (0 : ℝ), f (ε, q ε) = 0 := by
  let q := hf.implicitFunctionOfProdDomain hL
  have hq : q 0 = q₀ :=
    (hf.eventually_apply_eq_iff_implicitFunctionOfProdDomain hL).self_of_nhds.mp rfl
  refine ⟨q, hq, ?_, ?_⟩
  · exact (hf.hasStrictFDerivAt_implicitFunctionOfProdDomain hL).continuousAt
  · simpa only [hzero] using hf.eventually_apply_implicitFunctionOfProdDomain hL

/-- The real curve can be specialized at a nonzero parameter inside any
prescribed neighborhood and any open condition valid at the base point. -/
public theorem real_local_zero_specialization
    (f : ℝ × (Fin 3 → ℝ) → (Fin 3 → ℝ))
    (q₀ : Fin 3 → ℝ)
    (L : (ℝ × (Fin 3 → ℝ)) →L[ℝ] (Fin 3 → ℝ))
    (hf : HasStrictFDerivAt f L (0, q₀))
    (hL : (L.comp (ContinuousLinearMap.inr ℝ ℝ (Fin 3 → ℝ))).IsInvertible)
    (hzero : f (0, q₀) = 0)
    (U : Set (ℝ × (Fin 3 → ℝ))) (hU : IsOpen U) (hbase : (0, q₀) ∈ U)
    (δ : ℝ) (hδ : 0 < δ) :
    ∃ ε q, ε ≠ 0 ∧ |ε| < δ ∧ f (ε, q) = 0 ∧ (ε, q) ∈ U := by
  obtain ⟨q, hq, hc, he⟩ := real_local_zero_curve f q₀ L hf hL hzero
  have hu : ∀ᶠ ε in 𝓝 (0 : ℝ), (ε, q ε) ∈ U := by
    apply (continuousAt_id.prodMk hc).eventually
    change U ∈ 𝓝 (0, q 0)
    rw [hq]
    exact hU.mem_nhds hbase
  have hb : ∀ᶠ ε in 𝓝 (0 : ℝ), |ε| < δ := by
    change {ε : ℝ | |ε| < δ} ∈ 𝓝 (0 : ℝ)
    have hball := Metric.ball_mem_nhds (0 : ℝ) hδ
    change {ε : ℝ | dist ε 0 < δ} ∈ 𝓝 (0 : ℝ) at hball
    simpa only [Real.dist_eq, sub_zero] using hball
  have hall : ∀ᶠ ε in 𝓝[>] (0 : ℝ),
      0 < ε ∧ |ε| < δ ∧ f (ε, q ε) = 0 ∧ (ε, q ε) ∈ U := by
    filter_upwards [self_mem_nhdsWithin, hb.filter_mono nhdsWithin_le_nhds,
      he.filter_mono nhdsWithin_le_nhds, hu.filter_mono nhdsWithin_le_nhds]
      with ε hpos hb he hu
    exact ⟨hpos, hb, he, hu⟩
  obtain ⟨ε, hε⟩ := hall.exists
  exact ⟨ε, q ε, ne_of_gt hε.1, hε.2⟩

/-- Opposite strict signs trap a real polynomial root strictly between endpoints. -/
private theorem root_in_interval (p : Polynomial ℝ) (a b : ℝ) (hab : a < b)
    (h : (p.eval a < 0 ∧ 0 < p.eval b) ∨ (p.eval b < 0 ∧ 0 < p.eval a)) :
    ∃ x, a < x ∧ x < b ∧ p.eval x = 0 := by
  have hex : ∃ x ∈ Set.Icc a b, p.eval x = 0 := by
    rcases h with h | h
    · exact intermediate_value_Icc hab.le p.continuous.continuousOn ⟨h.1.le, h.2.le⟩
    · exact intermediate_value_Icc' hab.le p.continuous.continuousOn ⟨h.1.le, h.2.le⟩
  obtain ⟨x, hx, he⟩ := hex
  refine ⟨x, ?_, ?_, he⟩
  · have hn : a ≠ x := by
      intro hh
      rw [← hh] at he
      rcases h with h | h <;> linarith
    exact lt_of_le_of_ne hx.1 hn
  · have hn : x ≠ b := by
      intro hh
      rw [hh] at he
      rcases h with h | h <;> linarith
    exact lt_of_le_of_ne hx.2 hn

/-- Three disjoint sign brackets persist under continuous real perturbation.
No use of complex specialization is needed for this real-root statement. -/
public theorem eventually_three_real_roots
    (p : ℝ → Polynomial ℝ) (a b : Fin 3 → ℝ)
    (hab : ∀ i, a i < b i)
    (hdisjoint : ∀ i j, i < j → b i ≤ a j)
    (ha : ∀ i, ContinuousAt (fun ε => (p ε).eval (a i)) 0)
    (hb : ∀ i, ContinuousAt (fun ε => (p ε).eval (b i)) 0)
    (hsign : ∀ i, ((p 0).eval (a i) < 0 ∧ 0 < (p 0).eval (b i)) ∨
      ((p 0).eval (b i) < 0 ∧ 0 < (p 0).eval (a i))) :
    ∀ᶠ ε in 𝓝 (0 : ℝ), ∃ r : Fin 3 → ℝ,
      Function.Injective r ∧ ∀ i, a i < r i ∧ r i < b i ∧ (p ε).eval (r i) = 0 := by
  have hs (i : Fin 3) : ∀ᶠ ε in 𝓝 (0 : ℝ),
      ((p ε).eval (a i) < 0 ∧ 0 < (p ε).eval (b i)) ∨
      ((p ε).eval (b i) < 0 ∧ 0 < (p ε).eval (a i)) := by
    rcases hsign i with hi | hi
    · filter_upwards [(ha i).eventually (gt_mem_nhds hi.1),
        (hb i).eventually (lt_mem_nhds hi.2)] with ε h₁ h₂
      exact Or.inl ⟨h₁, h₂⟩
    · filter_upwards [(hb i).eventually (gt_mem_nhds hi.1),
        (ha i).eventually (lt_mem_nhds hi.2)] with ε h₁ h₂
      exact Or.inr ⟨h₁, h₂⟩
  have hsall : ∀ᶠ ε in 𝓝 (0 : ℝ), ∀ i, _ := eventually_all.mpr hs
  filter_upwards [hsall] with ε hε
  choose r hr using fun i => root_in_interval (p ε) (a i) (b i) (hab i) (hε i)
  refine ⟨r, ?_, hr⟩
  intro i j hij
  rcases lt_trichotomy i j with hlt | heq | hgt
  · have h := hdisjoint i j hlt
    have hi := hr i
    have hj := hr j
    linarith
  · exact heq
  · have h := hdisjoint j i hgt
    have hi := hr i
    have hj := hr j
    linarith

/-- A degree-three polynomial with three distinct real roots is split and
separable over the real field. -/
public theorem cubic_split_separable_of_three_roots
    (p : Polynomial ℝ) (hp : p.natDegree = 3) (hp0 : p ≠ 0)
    (r : Fin 3 → ℝ) (hr : Function.Injective r) (he : ∀ i, p.eval (r i) = 0) :
    p.Splits ∧ p.Separable := by
  classical
  let S := Finset.univ.image r
  have hc : S.card = 3 := by simp [S, Finset.card_image_of_injective _ hr]
  have hroots : p.roots = S.val := by
    apply Polynomial.roots_eq_of_natDegree_le_card_of_ne_zero _ _ hp0
    · intro x hx
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hx
      exact he i
    · omega
  have hsplit : p.Splits := Polynomial.splits_iff_card_roots.mpr (by
    rw [hroots, Finset.card_val, hc, hp])
  refine ⟨hsplit, (Polynomial.nodup_roots_iff_of_splits hp0 hsplit).mp ?_⟩
  rw [hroots]
  exact S.nodup

/-- For cubics, the preceding sign-bracket persistence implies persistence
of real splitting and separability, rather than just a nonzero discriminant. -/
public theorem eventually_cubic_split_separable
    (p : ℝ → Polynomial ℝ) (a b : Fin 3 → ℝ)
    (hdegree : ∀ ε, (p ε).natDegree = 3) (hne : ∀ ε, p ε ≠ 0)
    (hab : ∀ i, a i < b i)
    (hdisjoint : ∀ i j, i < j → b i ≤ a j)
    (ha : ∀ i, ContinuousAt (fun ε => (p ε).eval (a i)) 0)
    (hb : ∀ i, ContinuousAt (fun ε => (p ε).eval (b i)) 0)
    (hsign : ∀ i, ((p 0).eval (a i) < 0 ∧ 0 < (p 0).eval (b i)) ∨
      ((p 0).eval (b i) < 0 ∧ 0 < (p 0).eval (a i))) :
    ∀ᶠ ε in 𝓝 (0 : ℝ), (p ε).Splits ∧ (p ε).Separable := by
  filter_upwards [eventually_three_real_roots p a b hab hdisjoint ha hb hsign]
    with ε hε
  obtain ⟨r, hr, he⟩ := hε
  exact cubic_split_separable_of_three_roots (p ε) (hdegree ε) (hne ε) r hr
    (fun i => (he i).2.2)

/-- An ordered simple real factorization at zero supplies the sign brackets
used above. Thus continuous cubic perturbations remain split and simple. -/
public theorem eventually_cubic_split_of_factorization
    (p : ℝ → Polynomial ℝ) (r₀ r₁ r₂ : ℝ)
    (h01 : r₀ < r₁) (h12 : r₁ < r₂)
    (hdegree : ∀ ε, (p ε).natDegree = 3) (hne : ∀ ε, p ε ≠ 0)
    (hc : ∀ x, ContinuousAt (fun ε => (p ε).eval x) 0)
    (hfactor : p 0 = (Polynomial.X - Polynomial.C r₀) *
      (Polynomial.X - Polynomial.C r₁) * (Polynomial.X - Polynomial.C r₂)) :
    ∀ᶠ ε in 𝓝 (0 : ℝ), (p ε).Splits ∧ (p ε).Separable := by
  let a : Fin 3 → ℝ := ![r₀ - 1, (r₀+r₁)/2, (r₁+r₂)/2]
  let b : Fin 3 → ℝ := ![(r₀+r₁)/2, (r₁+r₂)/2, r₂+1]
  have heval (x : ℝ) : (p 0).eval x = (x-r₀)*(x-r₁)*(x-r₂) := by
    simp [hfactor]
  have hs₀ : (p 0).eval (r₀-1) < 0 := by
    rw [heval]
    exact mul_neg_of_pos_of_neg
      (mul_pos_of_neg_of_neg (by linarith) (by linarith)) (by linarith)
  have hs₁ : 0 < (p 0).eval ((r₀+r₁)/2) := by
    rw [heval]
    exact mul_pos_of_neg_of_neg
      (mul_neg_of_pos_of_neg (by linarith) (by linarith)) (by linarith)
  have hs₂ : (p 0).eval ((r₁+r₂)/2) < 0 := by
    rw [heval]
    exact mul_neg_of_pos_of_neg
      (mul_pos (by linarith) (by linarith)) (by linarith)
  have hs₃ : 0 < (p 0).eval (r₂+1) := by
    rw [heval]
    exact mul_pos (mul_pos (by linarith) (by linarith)) (by linarith)
  apply eventually_cubic_split_separable p a b hdegree hne
  · intro i
    fin_cases i <;> simp [a, b] <;> linarith
  · intro i j hij
    fin_cases i <;> fin_cases j <;> norm_num at hij <;> norm_num [a, b]
    linarith
  · intro i
    exact hc (a i)
  · intro i
    exact hc (b i)
  · intro i
    fin_cases i
    · exact Or.inl ⟨hs₀, hs₁⟩
    · exact Or.inr ⟨hs₂, hs₁⟩
    · exact Or.inl ⟨hs₂, hs₃⟩



end Maxrank444.Real.FourSlice
