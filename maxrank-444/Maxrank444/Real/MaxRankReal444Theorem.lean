module

public import Maxrank444.Real.SemidefiniteFourSpaceSealed
import Maxrank444.Real.LeafRFullCokernelMaster
import Maxrank444.Real.LeafRRadicalSliceSealed
import Maxrank444.Real.LeafRTransportSealed
import Maxrank444.Real.Sig22RankTwoParityElimination
import Maxrank444.Real.ClassicalQuarticSurfaceClassification
import Maxrank444.Real.IdenticallySingularReal444
import Maxrank444.Real.ExteriorSingularLocusClassification
import Mathlib.Tactic

/-! Final assembly of the real `4 × 4 × 4` maximal tensor rank theorem.
The Leaf R closures use direct rank bounds from the sealed transports;
the nonconical closure uses the irreducible, sign-changing box-net bridge. -/

noncomputable section
namespace Maxrank444.Real
open Matrix
open scoped BigOperators

private theorem signature_ne_zero (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (h : MasterSignature Q) : Q ≠ 0 := by
  intro hz
  rcases h with ⟨P, _, he⟩ | ⟨P, _, he⟩ | ⟨P, _, he⟩ <;>
    have hh := congrArg (fun A : Matrix (Fin 4) (Fin 4) ℝ => A 0 0) he <;>
    simp [hz] at hh

private theorem signature_nondegenerate (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (h : IsSignature31 Q ∨ IsSignature22 Q) : Q.det ≠ 0 := by
  intro hz
  rcases h with ⟨P, _, he⟩ | ⟨P, _, he⟩ <;>
    have hh := congrArg Matrix.det he <;>
    simp [Matrix.det_mul, Matrix.det_transpose, hz, Matrix.det_diagonal,
      Fin.prod_univ_four] at hh

private theorem transpose_leaf (T : Tensor3 ℝ 4 4 4) (x : Fin 4 → ℝ) :
    leafMatrix (fun k => (T k)ᵀ) x = (leafMatrix T x)ᵀ := by
  simp [leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]

/-- Rank-two and rank-three linear cokernels close directly; the full-rank
case uses the sealed full-cokernel rank bound. -/
private theorem sealed_linear_cokernel_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hs : MasterSignature Q)
    (hH : H.IsSymm) (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hr : 2 ≤ H.rank)
    (hτ : τ ≠ 0) (hΛ : 2 ≤ Λ.rank)
    (hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) : HasRankLe T 8 := by
  by_cases hH3 : H.rank = 3
  · rcases hs with hs | hs | hs
    · exact theorem_R1_rankThree_cofactor_hasRankLe_eight T Q H hdet hQ
        (signature_nondegenerate Q (Or.inl hs)) hH hp hH3 ⟨Λ, τ, hτ, hΛ, hcok⟩
    · exact r2_rankThree_cofactor_cases_hasRankLe_eight T Q H hdet hQ
        (signature_nondegenerate Q (Or.inr hs)) hH hp hH3 (Or.inl ⟨Λ, τ, hτ, hcok⟩)
    · exact r3_rankThree_cofactor_hasRankLe_eight T Q H hdet hQ hs hH hp hH3
        (Or.inl ⟨Λ, τ, hτ, hcok⟩)
  have hHle : H.rank ≤ 4 := by simpa using H.rank_le_card_height
  have hHr : H.rank = 2 ∨ H.rank = 4 := by omega
  by_cases hcone4 : IsSignature210 Q ∧ H.rank = 4 ∧ Λ.rank ≤ 3
  · exact r3_rankFour_cofactor_cases_hasRankLe_eight T Q H hdet hQ hcone4.1 hH hp
      hcone4.2.1 (Or.inl ⟨Λ, τ, hτ, hcone4.2.2, hcok⟩)
  have hle : Λ.rank ≤ 4 := by simpa using Λ.rank_le_card_height
  have hc : Λ.rank = 2 ∨ Λ.rank = 3 ∨ Λ.rank = 4 := by omega
  rcases hc with h2 | h3 | h4
  · exact lemma_R_rankTwo_zeroCorner T Λ τ _ h2 hcok
  · exact lemma_R_linear_degenerateQ_hasRankLe_eight T Λ Q H τ hdet hQ
      (signature_ne_zero Q hs) hH hp hr hτ h3 hcok
  · exact fullCokernel_hasRankLe_eight_of_semidef semidefinite_fourSpace_hasRankLe_eight
      T Q H Λ τ hdet hQ hH hp hHr hs hτ h4 hcok

private theorem sealed_linear_either_side (T : Tensor3 ℝ 4 4 4)
    (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hs : MasterSignature Q)
    (hH : H.IsSymm) (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hr : 2 ≤ H.rank)
    (hlin :
      (∃ Λ τ, τ ≠ 0 ∧ 2 ≤ Λ.rank ∧
        ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) ∨
      (∃ Λ τ, τ ≠ 0 ∧ 2 ≤ Λ.rank ∧
        ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix (fun k => (T k)ᵀ) x = (x ⬝ᵥ (Q *ᵥ x)) • τ)) : HasRankLe T 8 := by
  rcases hlin with ⟨Λ, τ, hτ, hΛ, hcok⟩ | ⟨Λ, τ, hτ, hΛ, hcok⟩
  · exact sealed_linear_cokernel_hasRankLe_eight T Q H Λ τ hdet hQ hs hH hp hr
      hτ hΛ hcok
  · exact hasRankLe_transpose
      (sealed_linear_cokernel_hasRankLe_eight (fun k => (T k)ᵀ) Q H Λ τ
        (fun x => by rw [transpose_leaf, Matrix.det_transpose]; exact hdet x)
        hQ hs hH hp hr hτ hΛ hcok)

private theorem sealed_sig31
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hs : IsSignature31 Q)
    (hH : H.IsSymm) (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hr : 2 ≤ H.rank) : HasRankLe T 8 := by
  by_cases h3 : H.rank = 3
  · exact r1_rankThree_cofactor_unconditional_hasRankLe_eight T Q H hdet hQ hs hH hp h3
  have h0 : H ≠ 0 := by intro hz; rw [hz, Matrix.rank_zero] at hr; omega
  rcases extract_linear_cokernel_or_kernel_sig31 T Q H hdet hQ hs hH hp h0 with h8 | hl
  · exact h8
  · exact sealed_linear_either_side T Q H hdet hQ (Or.inl hs) hH hp hr hl

/-- R2: rank-two points use Lemma 5.1 and R43; rank-three cofactors use
the parity-sensitive extraction theorem. All other linear outputs share the
same normal-form dispatcher. The odd-bidegree premise is local to this call. -/
private theorem sealed_sig22
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hs : IsSignature22 Q)
    (hH : H.IsSymm) (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hr : 2 ≤ H.rank)
    (hodd : ¬ Sig22OddBidegree T Q) : HasRankLe T 8 := by
  have hQdet : Q.det ≠ 0 := signature_nondegenerate Q (Or.inr hs)
  have point (p : Fin 4 → ℝ) (hp0 : p ≠ 0)
      (hqp : p ⬝ᵥ (Q *ᵥ p) = 0) (hrp : (leafMatrix T p).rank ≤ 2) : HasRankLe T 8 := by
    exact master_smooth_quadric_point_hasRankLe_eight T Q H p hdet hQ hp0 hqp
      (fun hz => hQdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨p, hp0, hz⟩)) hH hp hrp
  by_cases hex : ∃ p, p ≠ 0 ∧ p ⬝ᵥ (Q *ᵥ p) = 0 ∧ (leafMatrix T p).rank = 2
  · obtain ⟨p, hp0, hqp, hrp⟩ := hex
    exact point p hp0 hqp hrp.le
  by_cases h3 : H.rank = 3
  · exact r2_rankThree_cofactor_of_no_odd_bidegree_hasRankLe_eight T Q H hdet hQ hs hH hp h3
      (fun p hp0 hqp he => hex ⟨p, hp0, hqp, he⟩) hodd
  have h0 : H ≠ 0 := by intro hz; rw [hz, Matrix.rank_zero] at hr; omega
  rcases extract_bidegree_or_rank2_sig22 T Q H hdet hQ hs hH hp h0 with
    h8 | ⟨p, hp0, hqp, hrp⟩ | hl | hl | ho
  · exact h8
  · exact point p hp0 hqp hrp
  · exact sealed_linear_either_side T Q H hdet hQ (Or.inr (Or.inl hs)) hH hp hr (Or.inl hl)
  · exact sealed_linear_either_side T Q H hdet hQ (Or.inr (Or.inl hs)) hH hp hr (Or.inr hl)
  · exact (hodd ho).elim

/-- R3: low radical slices are separated explicitly from rank-three radical
slices. In the latter case the rank-three cofactor theorem is unconditional;
other cofactor ranks pass through linear extraction. -/
private theorem sealed_sig210
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : MasterPositiveFactorization T Q H) (hQ : Q.IsSymm) (hs : IsSignature210 Q)
    (hH : H.IsSymm) (hp : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hr : 2 ≤ H.rank) : HasRankLe T 8 := by
  by_cases hex : ∃ v, v ≠ 0 ∧ Q *ᵥ v = 0 ∧ (leafMatrix T v).rank ≤ 2
  · obtain ⟨v, hv, hQv, hrv⟩ := hex
    by_cases hl : (leafMatrix T v).rank ≤ 1
    · exact master_low_rank_slice T v hv hl
    have he : (leafMatrix T v).rank = 2 := by omega
    exact radicalSlice_hasRankLe_eight T Q H v hdet hQ hs hH hp hr hv hQv he
  by_cases h3 : H.rank = 3
  · exact r3_rankThreeVertex_rankThreeCofactor_unconditional_hasRankLe_eight
      T Q H hdet hQ hs hH hp h3 (fun v hv hQv hr => hex ⟨v, hv, hQv, hr⟩)
  have h0 : H ≠ 0 := by intro hz; rw [hz, Matrix.rank_zero] at hr; omega
  rcases extract_linear_or_rank2_sig210 T Q H hdet hQ hs hH hp h0 with hv | hl
  · exact (hex hv).elim
  · exact sealed_linear_either_side T Q H hdet hQ (Or.inr (Or.inr hs)) hH hp hr hl

/-- All Leaf R signatures close without an external Theorem K premise. -/
public theorem leafR_hasRankLe_eight_unconditional
    (T : Tensor3 ℝ 4 4 4) (hR : IsLeafRDet T) : HasRankLe T 8 := by
  obtain ⟨Q, H, hQ, hH, hp, hr, _, hs, _, hdet⟩ := hR
  have close (U : Tensor3 ℝ 4 4 4) (hd : MasterPositiveFactorization U Q H) :
      HasRankLe U 8 := by
    rcases hs with hs | hs | hs
    · exact sealed_sig31 U Q H hd hQ (masterLeafRTransport_inertia31 Q hs) hH hp hr
    · have h22 := masterLeafRTransport_inertia22 Q hs
      by_cases ho : Sig22OddBidegree U Q
      · exact sig22OddBidegree_implies_hasRankLe_eight U Q H hd hH hp hr ho
      · exact sealed_sig22 U Q H hd hQ h22 hH hp hr ho
    · exact sealed_sig210 U Q H hd hQ (masterLeafRTransport_inertia210 Q hs) hH hp hr
  rcases hdet with hd | hd
  · exact close T hd
  let sMat : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![-1, 1, 1, 1]
  have hsDet : sMat.det = -1 := by simp [sMat, Matrix.det_diagonal, Fin.prod_univ_four]
  have hsSq : sMat * sMat = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [sMat, Matrix.mul_apply, Fin.sum_univ_four]
  let U : Tensor3 ℝ 4 4 4 := fun k => sMat * T k
  have hU (x : Fin 4 → ℝ) : leafMatrix U x = sMat * leafMatrix T x := by
    simp [U, leafMatrix, Matrix.mul_sum]
  have h8 : HasRankLe U 8 := close U (fun x => by rw [hU, Matrix.det_mul, hsDet, hd]; ring)
  convert hasRankLe_mul_left sMat h8 using 1
  funext k; simp [U, ← Matrix.mul_assoc, hsSq]

/-- The exterior singular-locus classification closes the nonconical residual. -/
public theorem nonConical_irred_no4R_hasRankLe_eight_unconditional
    (T : Tensor3 ℝ 4 4 4) (hnc : IsNonConicalIrredNo4RDet T) : HasRankLe T 8 := by
  apply nonConical_irred_ovaloid_closure_unconditional T hnc
    (nonConical_irred_no4R_has_elliptic_point_unconditional T hnc)
  intro U hU z L hL hell a ha
  exact exteriorSingularLocusRegime_of_elliptic_neg U hU hL hell ha

/-- The maximal real tensor rank in format `4 × 4 × 4` is exactly eight. -/
public theorem maxrank_real_444_eq_eight : ExactMaxRank ℝ 4 4 4 8 := by
  refine ⟨?_, real_444_exists_not_hasRankLe_seven⟩
  intro T
  rcases real_quartic_exhaustion_dispatch T with h8 | hS | hR | hC | hnc
  · exact h8
  · exact semidefinite_fourSpace_hasRankLe_eight T hS
  · exact leafR_hasRankLe_eight_unconditional T hR
  · exact leafC_master_hasRankLe_eight T hC
  · exact nonConical_irred_no4R_hasRankLe_eight_unconditional T hnc

end Maxrank444.Real
