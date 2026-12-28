module

public import Maxrank444.Real.SingularPlaneTypeIRank8
public import Mathlib.LinearAlgebra.Matrix.Trace
import Maxrank444.Real.RealInvariantPlaneFinal
import Maxrank444.Real.MaxRankReal443Theorem
import Maxrank444.Real.MaxRankReal443

/-!
# R44 quadratic identities and the defective three-parameter family

The defective family uses the exact mode-2 certificate in Neon audit #50.
All parameters, including the zero triple, are covered by the same certificate.
For the universal quadratic-identity problem, this file proves polarization,
the degenerate case, and the dependent-generator case. The nondegenerate
classification and the universal theorem remain to be formalized.
-/

open scoped BigOperators
open Matrix

noncomputable section

namespace Maxrank444.Real

/-- Linear combinations in the three-dimensional generator coordinates. -/
public def quadraticIdentityCombination
    (E : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) (x : Fin 3 → ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ := ∑ i, x i • E i

/-- The scalar square is uniquely determined by its trace. -/
public theorem quadraticIdentity_square_trace
    (E : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (hsq : ∀ x : Fin 3 → ℝ, ∃ c : ℝ,
      quadraticIdentityCombination E x * quadraticIdentityCombination E x = c • 1)
    (x : Fin 3 → ℝ) :
    quadraticIdentityCombination E x * quadraticIdentityCombination E x =
      (Matrix.trace (quadraticIdentityCombination E x * quadraticIdentityCombination E x) / 4) • 1 := by
  obtain ⟨c, hc⟩ := hsq x
  have ht := congrArg Matrix.trace hc
  simp only [Matrix.trace_smul, Matrix.trace_one, Fintype.card_fin, smul_eq_mul] at ht
  have he : c = Matrix.trace (quadraticIdentityCombination E x *
      quadraticIdentityCombination E x) / 4 := by
    norm_num at ht
    linarith
  rwa [he] at hc

/-- Polarization of the scalar-square identity, with no signature hypothesis. -/
public theorem quadraticIdentity_anticommutator
    (E : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (hsq : ∀ x : Fin 3 → ℝ, ∃ c : ℝ,
      quadraticIdentityCombination E x * quadraticIdentityCombination E x = c • 1)
    (x y : Fin 3 → ℝ) :
    ∃ c : ℝ, quadraticIdentityCombination E x * quadraticIdentityCombination E y +
      quadraticIdentityCombination E y * quadraticIdentityCombination E x = c • 1 := by
  obtain ⟨a, ha⟩ := hsq x
  obtain ⟨b, hb⟩ := hsq y
  obtain ⟨c, hc⟩ := hsq (x + y)
  have hadd : quadraticIdentityCombination E (x + y) =
      quadraticIdentityCombination E x + quadraticIdentityCombination E y := by
    simp [quadraticIdentityCombination, Pi.add_apply, add_smul, Finset.sum_add_distrib]
  rw [hadd] at hc
  refine ⟨c - a - b, ?_⟩
  calc
    _ = (quadraticIdentityCombination E x + quadraticIdentityCombination E y) *
        (quadraticIdentityCombination E x + quadraticIdentityCombination E y) -
        quadraticIdentityCombination E x * quadraticIdentityCombination E x -
        quadraticIdentityCombination E y * quadraticIdentityCombination E y := by noncomm_ring
    _ = _ := by rw [hc, ha, hb]; module

/-- A rank-eight reduction for a square-zero radical direction.  The coefficient
vector is nonzero even when the represented matrix vanishes, so dependent
families are included. -/
public theorem quadraticIdentity_radical_hasRankLe_eight
    (E : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (c : Fin 3 → ℝ) (hc : c ≠ 0)
    (hzero : (∑ i, c i • E i) * (∑ i, c i • E i) = 0)
    (hanti : ∀ i, (∑ j, c j • E j) * E i = -(E i * (∑ j, c j • E j))) :
    HasRankLe (fun k : Fin 4 => ![1, E 0, E 1, E 2] k) 8 := by
  let N := ∑ i, c i • E i
  have hrange : LinearMap.range N.mulVecLin ≤ LinearMap.ker N.mulVecLin := by
    rintro v ⟨w, rfl⟩
    change N *ᵥ (N *ᵥ w) = 0
    rw [Matrix.mulVec_mulVec, hzero, Matrix.zero_mulVec]
  have hdim := N.mulVecLin.finrank_range_add_finrank_ker
  have hle := Submodule.finrank_mono hrange
  have hrank : N.rank ≤ 2 := by
    simp only [Module.finrank_fin_fun] at hdim
    change N.rank ≤ Module.finrank ℝ (LinearMap.ker N.mulVecLin) at hle
    change N.rank + Module.finrank ℝ (LinearMap.ker N.mulVecLin) = 4 at hdim
    omega
  by_cases hsmall : N.rank ≤ 1
  · apply rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1
      _ (![0, c 0, c 1, c 2] : Fin 4 → ℝ)
    · intro hz
      apply hc
      ext i
      fin_cases i
      · exact congrFun hz 1
      · exact congrFun hz 2
      · exact congrFun hz 3
    · simpa [Fin.sum_univ_four, Fin.sum_univ_three, N] using hsmall
  · have hker : Module.finrank ℝ (LinearMap.ker N.mulVecLin) = 2 := by
      simp only [Module.finrank_fin_fun] at hdim
      change N.rank + Module.finrank ℝ (LinearMap.ker N.mulVecLin) = 4 at hdim
      omega
    apply real_invariant_plane_rank_le_eight
    · refine ⟨Pi.single 0 1, ?_⟩
      simp
    · refine ⟨LinearMap.ker N.mulVecLin, LinearMap.ker N.mulVecLin,
        hker, hker, ?_⟩
      have hstable (i : Fin 3) (v : Fin 4 → ℝ)
          (hv : v ∈ LinearMap.ker N.mulVecLin) :
          E i *ᵥ v ∈ LinearMap.ker N.mulVecLin := by
        change N *ᵥ (E i *ᵥ v) = 0
        change N *ᵥ v = 0 at hv
        rw [Matrix.mulVec_mulVec, hanti, Matrix.neg_mulVec,
          ← Matrix.mulVec_mulVec, hv, Matrix.mulVec_zero, neg_zero]
      intro k v hv
      fin_cases k
      · simpa using hv
      · exact hstable 0 v hv
      · exact hstable 1 v hv
      · exact hstable 2 v hv

/-- Degeneracy of the trace polarization supplies the square-zero radical
reduction.  This includes every degenerate signature of the scalar-square form. -/
public theorem quadraticIdentity_degenerate_hasRankLe_eight
    (E : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (hsq : ∀ x : Fin 3 → ℝ, ∃ c : ℝ,
      quadraticIdentityCombination E x * quadraticIdentityCombination E x = c • 1)
    (c : Fin 3 → ℝ) (hc : c ≠ 0)
    (hrad : ∀ x : Fin 3 → ℝ,
      Matrix.trace (quadraticIdentityCombination E c * quadraticIdentityCombination E x +
        quadraticIdentityCombination E x * quadraticIdentityCombination E c) = 0) :
    HasRankLe (fun k : Fin 4 => ![1, E 0, E 1, E 2] k) 8 := by
  have hanti (x : Fin 3 → ℝ) :
      quadraticIdentityCombination E c * quadraticIdentityCombination E x +
        quadraticIdentityCombination E x * quadraticIdentityCombination E c = 0 := by
    obtain ⟨a, ha⟩ := quadraticIdentity_anticommutator E hsq c x
    have ht := congrArg Matrix.trace ha
    rw [hrad x] at ht
    have ha0 : a = 0 := by
      norm_num [Matrix.trace_smul, Matrix.trace_one] at ht
      linarith
    simpa [ha0] using ha
  have hzero : quadraticIdentityCombination E c * quadraticIdentityCombination E c = 0 := by
    have hh := hanti c
    ext i j
    have hij := congrFun (congrFun hh i) j
    simp only [Matrix.add_apply, Matrix.zero_apply] at hij ⊢
    linarith
  apply quadraticIdentity_radical_hasRankLe_eight E c hc hzero
  intro i
  have hh := hanti (Pi.single i 1)
  have hi : quadraticIdentityCombination E (Pi.single i 1) = E i := by
    simp [quadraticIdentityCombination]
  rw [hi] at hh
  exact eq_neg_of_add_eq_zero_left hh

/-- Dependent generators always satisfy the rank-eight conclusion. -/
public theorem quadraticIdentity_dependent_hasRankLe_eight
    (E : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (hdep : ¬ LinearIndependent ℝ E) :
    HasRankLe (fun k : Fin 4 => ![1, E 0, E 1, E 2] k) 8 := by
  classical
  have hex : ∃ c : Fin 3 → ℝ, c ≠ 0 ∧ ∑ i, c i • E i = 0 := by
    by_contra h
    push Not at h
    apply hdep
    apply Fintype.linearIndependent_iff.mpr
    intro c hc i
    have hz : c = 0 := by
      by_contra hn
      exact h c hn hc
    exact congrFun hz i
  obtain ⟨c, hc, hz⟩ := hex
  apply quadraticIdentity_radical_hasRankLe_eight E c hc
  · rw [hz, zero_mul]
  · intro i
    rw [hz, zero_mul, mul_zero, neg_zero]

/-- The defective generator `[[J,I],[0,J]]` in R44 §3. -/
public def defective31X : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, -1, 1, 0; 1, 0, 0, 1; 0, 0, 0, -1; 0, 0, 1, 0]

/-- The fixed generator `[[I/2,-K],[K,-I/2]]` in R44 §3. -/
public def defective31B : Matrix (Fin 4) (Fin 4) ℝ :=
  !![1/2, 0, -1, 0; 0, 1/2, 0, 1; 1, 0, -1/2, 0; 0, -1, 0, -1/2]

/-- The varying generator `[[zK+kL,gI+(z+g)L-kJ],[0,-zK+kL]]`. -/
public def defective31D (z k g : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![z, k, g, z+g+k; k, -z, z+g-k, g; 0, 0, -z, k; 0, 0, k, z]

/-- The four frontal slices of R44's defective family. -/
public def defective31Tensor (z k g : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![1, defective31X, defective31B, defective31D z k g]

private def certificateQ : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, -1, 1; 0, 0, 1, 0; 0, 1, 1, 0; 1, 0, 1, 0]

private def certificateQinv : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, -1, 0, 1; 0, -1, 1, 0; 0, 1, 0, 0; 1, 1, 0, 0]

private def certificatePsi (z k : ℝ) : Matrix (Fin 4) (Fin 3) ℝ :=
  !![1, 1, 0; 1, -1, 0; -1/2, -1/2, 1; -k-z, -k+z, 0]

private def certificateBeta (z k : ℝ) : Matrix (Fin 4) (Fin 3) ℝ :=
  !![1, 0, 0; 0, -1, -1; 1/2, 0, 1; z, k, k+z]

private theorem certificate_inverse : certificateQ * certificateQinv = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [certificateQ, certificateQinv, Matrix.mul_apply, Fin.sum_univ_four]

private theorem certificate_inverse_det : certificateQinv.det ≠ 0 := by
  have h := congrArg Matrix.det certificate_inverse
  rw [Matrix.det_mul, Matrix.det_one] at h
  exact fun hz => by rw [hz, mul_zero] at h; norm_num at h

private def planeVector (u : Fin 3 → ℝ) : Fin 4 → ℝ :=
  ![u 0, u 1, -u 2, u 2]

private def mode2Slice (z k g : ℝ) (y : Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  ∑ j : Fin 4, y j • mode2 (defective31Tensor z k g) j

private theorem certificate_slice (z k g : ℝ) (u : Fin 3 → ℝ) :
    mode2Slice z k g (planeVector u) =
      (1 * typeISlice (certificatePsi z k) (certificateBeta z k) u *
        certificateQinv)ᵀ := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [mode2Slice, planeVector, defective31Tensor, defective31X, defective31B,
      defective31D, mode2, modeB, typeISlice, crossMat, certificatePsi,
      certificateBeta, certificateQinv, Matrix.mul_apply, Matrix.mulVec,
      dotProduct, Fin.sum_univ_four, Fin.sum_univ_three] <;> ring

/-- R44 §3: every member of the defective family has real tensor rank at most eight. -/
public theorem defective_31_family_hasRankLe_eight (z k g : ℝ) :
    HasRankLe (defective31Tensor z k g) 8 := by
  let G := mode2 (defective31Tensor z k g) 2
  let W : Tensor3 ℝ 4 4 4 :=
    ![mode2Slice z k g (planeVector (Pi.single 0 1)),
      mode2Slice z k g (planeVector (Pi.single 1 1)),
      mode2Slice z k g (planeVector (Pi.single 2 1)), G]
  have hW : HasRankLe W 8 := by
    simpa only [W, certificate_slice] using
      singularPlane_typeI_general_transpose_hasRankLe_eight
        1 certificateQinv (by simp) certificate_inverse_det
        (certificatePsi z k) (certificateBeta z k) G
  let R : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; 0, 0, 1, 1]
  apply (hasRankLe_mode2_iff (defective31Tensor z k g)).mp
  convert hasRankLe_slice_map R hW using 1
  ext j i l
  fin_cases j <;>
    simp [R, W, G, mode2Slice, planeVector, Fin.sum_univ_four]


end Maxrank444.Real
