module

public import Maxrank444.Real.LeafRFullCokernelSealed
import Mathlib.Analysis.Normed.Module.Connected

/-!
# Congruence reductions for full linear cokernels

This file proves the sign and graph reductions for arbitrary definite skew
nets. It also records composable congruence certificates and the quaternion
coordinates of the three columns extracted from a linear cokernel.

The graph reduction does not assume a choice of singular vectors or a lift
from `SO(3)`. Diagonalizing that graph, and deriving the rank-two cross-block
chart from a semidefinite cofactor, remain separate geometric obligations.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix AxisOvaloid
open scoped BigOperators

/-- Linear combinations in an ordered three-generator net. -/
def skewNetCombination (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (a : Fin 3 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ := ∑ i, a i • K i

/-- The coefficient map, retaining its linear structure. -/
def skewNetLinear (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) :
    (Fin 3 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ where
  toFun := skewNetCombination K
  map_add' a b := by simp [skewNetCombination, add_smul, Finset.sum_add_distrib]
  map_smul' c a := by simp [skewNetCombination, mul_smul, Finset.smul_sum]

public theorem skewNetCombination_skew
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) (hK : ∀ i, (K i)ᵀ = -K i)
    (a : Fin 3 → ℝ) : (skewNetCombination K a)ᵀ = -skewNetCombination K a := by
  simp [skewNetCombination, Matrix.transpose_sum, Matrix.transpose_smul, hK,
    Finset.sum_neg_distrib]

/-- The coordinate reversal exchanges the two quaternion factors. -/
def quaternionReversal : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.diagonal ![1, -1, -1, -1]

public theorem quaternionReversal_det : quaternionReversal.det = -1 := by
  norm_num [quaternionReversal, Matrix.det_diagonal, Fin.prod_univ_four]

public theorem quaternionReversal_square : quaternionReversal * quaternionReversal = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [quaternionReversal, Matrix.mul_apply, Fin.sum_univ_four]

public theorem quaternionReversal_conjugate (p w : Fin 3 → ℝ) :
    quaternionReversalᵀ * (quatL p + quatR w) * quaternionReversal =
      quatL (-w) + quatR (-p) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [quaternionReversal, quatL, quatR, leftQuat, rightQuat,
      quaternionRi, quaternionRj, quaternionRk, Matrix.mul_apply,
      Fin.sum_univ_four] <;> ring

public theorem quaternionReversal_pfaffian
    (K : Matrix (Fin 4) (Fin 4) ℝ) (hK : Kᵀ = -K) :
    pfaffian4 (quaternionReversalᵀ * K * quaternionReversal) = -pfaffian4 K := by
  rw [pfaffian4_congruence _ _ hK, quaternionReversal_det, neg_one_mul]

/-- Continuity is entrywise polynomial continuity, independently of skewness. -/
public theorem skewNetCombination_pfaffian_continuous
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) :
    Continuous (fun a => pfaffian4 (skewNetCombination K a)) := by
  unfold pfaffian4 skewNetCombination
  simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
  fun_prop

/-- A nowhere-zero Pfaffian restriction has one sign on punctured coefficient
space. Connectedness is used on all nonzero coefficients, with no orientation
or basis-independence premise. -/
public theorem definite_skew_net_pfaffian_sign
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (h : ∀ a, a ≠ 0 → pfaffian4 (skewNetCombination K a) ≠ 0) :
    (∀ a, a ≠ 0 → pfaffian4 (skewNetCombination K a) < 0) ∨
    (∀ a, a ≠ 0 → 0 < pfaffian4 (skewNetCombination K a)) := by
  have hr : 1 < Module.rank ℝ (Fin 3 → ℝ) := by
    rw [← Module.finrank_eq_rank]
    norm_num
  have hc := (isConnected_compl_singleton_of_one_lt_rank hr (0 : Fin 3 → ℝ)).2
  have hn : (Pi.single 0 1 : Fin 3 → ℝ) ≠ 0 := by
    intro hz
    have := congrFun hz 0
    norm_num at this
  have base := h (Pi.single 0 1) hn
  have cont := (skewNetCombination_pfaffian_continuous K).continuousOn
    (s := ({0}ᶜ : Set (Fin 3 → ℝ)))
  rcases lt_or_gt_of_ne base with hb | hb
  · left
    intro a ha
    by_contra hh
    have hpos : 0 < pfaffian4 (skewNetCombination K a) := lt_of_le_of_ne
      (le_of_not_gt hh) (Ne.symm (h a ha))
    obtain ⟨b, hb0, hbz⟩ := hc.intermediate_value
      (by simp [hn]) (by simpa using ha) cont ⟨hb.le, hpos.le⟩
    exact h b (by simpa using hb0) hbz
  · right
    intro a ha
    by_contra hh
    have hneg : pfaffian4 (skewNetCombination K a) < 0 := lt_of_le_of_ne
      (le_of_not_gt hh) (h a ha)
    obtain ⟨b, hb0, hbz⟩ := hc.intermediate_value
      (by simpa using ha) (by simp [hn]) cont ⟨hneg.le, hb.le⟩
    exact h b (by simpa using hb0) hbz

/-- Definite Pfaffian already implies independence of the coefficient map. -/
public theorem definite_skew_net_injective
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (h : ∀ a, a ≠ 0 → pfaffian4 (skewNetCombination K a) ≠ 0) :
    Function.Injective (skewNetCombination K) := by
  apply (skewNetLinear K).ker_eq_bot.mp
  apply LinearMap.ker_eq_bot'.mpr
  intro a ha
  by_contra hn
  exact h a hn (by rw [show skewNetCombination K a = 0 from ha]; simp [pfaffian4])


/-- Congruence commutes with the coefficient map of a net. -/
public theorem skewNetCombination_congruence
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (O : Matrix (Fin 4) (Fin 4) ℝ) (a : Fin 3 → ℝ) :
    skewNetCombination (fun i => Oᵀ * K i * O) a =
      Oᵀ * skewNetCombination K a * O := by
  simp [skewNetCombination, Matrix.mul_sum, Matrix.sum_mul]

/-- Every definite skew net admits an invertible orientation change making
its Pfaffian restriction negative everywhere away from zero. -/
public theorem definite_skew_net_negative_orientation
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) (hK : ∀ i, (K i)ᵀ = -K i)
    (h : ∀ a, a ≠ 0 → pfaffian4 (skewNetCombination K a) ≠ 0) :
    ∃ O : Matrix (Fin 4) (Fin 4) ℝ, IsUnit O.det ∧
      ∀ a, a ≠ 0 → pfaffian4 (skewNetCombination (fun i => Oᵀ * K i * O) a) < 0 := by
  rcases definite_skew_net_pfaffian_sign K h with hn | hp
  · refine ⟨1, by simp, ?_⟩
    simpa using hn
  · refine ⟨quaternionReversal, by rw [quaternionReversal_det]; norm_num, ?_⟩
    intro a ha
    rw [skewNetCombination_congruence, quaternionReversal_pfaffian _
      (skewNetCombination_skew K hK a)]
    exact neg_neg_of_pos (hp a ha)

/-- A coefficientwise linear map specified by three column vectors. -/
def threeCoordinateMap (p : Fin 3 → Fin 3 → ℝ) :
    (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) where
  toFun a := ∑ i, a i • p i
  map_add' a b := by simp [add_smul, Finset.sum_add_distrib]
  map_smul' c a := by simp [mul_smul, Finset.smul_sum]

/-- Quaternion coordinates can be chosen as linear functions of the net
coefficients, rather than separately for each member of the net. -/
public theorem skew_net_exists_linear_quaternion_coordinates
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) (hK : ∀ i, (K i)ᵀ = -K i) :
    ∃ P W : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ),
      ∀ a, skewNetCombination K a = quatL (P a) + quatR (W a) := by
  choose p w hw using fun i => skew_exists_quaternion_coordinates (K i) (hK i)
  refine ⟨threeCoordinateMap p, threeCoordinateMap w, ?_⟩
  intro a
  simp only [skewNetCombination, hw, Fin.sum_univ_three]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [threeCoordinateMap, Fin.sum_univ_three, quatL, quatR, leftQuat,
      rightQuat, quaternionRi, quaternionRj, quaternionRk] <;> ring

public theorem generalSkewNorm_nonneg (v : Fin 3 → ℝ) : 0 ≤ generalSkewNorm v := by
  unfold generalSkewNorm
  positivity

/-- Negativity of the Pfaffian gives precisely the strict graph inequality. -/
public theorem negative_skew_net_coordinates_contract
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (P W : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ))
    (he : ∀ a, skewNetCombination K a = quatL (P a) + quatR (W a))
    (hn : ∀ a, a ≠ 0 → pfaffian4 (skewNetCombination K a) < 0) :
    ∀ a, a ≠ 0 → generalSkewNorm (P a) < generalSkewNorm (W a) := by
  intro a ha
  have h := hn a ha
  rw [he, pfaffian4_quatL_add_quatR] at h
  linarith

/-- The right coordinate map of a negative definite net is invertible. -/
public theorem negative_skew_net_right_coordinates_injective
    (P W : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ))
    (h : ∀ a, a ≠ 0 → generalSkewNorm (P a) < generalSkewNorm (W a)) :
    Function.Injective W := by
  apply LinearMap.ker_eq_bot.mp
  apply LinearMap.ker_eq_bot'.mpr
  intro a ha
  by_contra hn
  have hh := h a hn
  rw [ha] at hh
  have h0 : generalSkewNorm (0 : Fin 3 → ℝ) = 0 := by norm_num [generalSkewNorm]
  rw [h0] at hh
  exact (not_lt_of_ge (generalSkewNorm_nonneg (P a))) hh

/-- An arbitrary negative definite skew net is the graph of a linear strict
contraction over the whole right-quaternion space. The equivalence `W`
retains the invertible change of coefficients needed for subsequent transport. -/
public theorem negative_skew_net_graph
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) (hK : ∀ i, (K i)ᵀ = -K i)
    (hn : ∀ a, a ≠ 0 → pfaffian4 (skewNetCombination K a) < 0) :
    ∃ (M : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ))
      (W : (Fin 3 → ℝ) ≃ₗ[ℝ] (Fin 3 → ℝ)),
      (∀ v, v ≠ 0 → generalSkewNorm (M v) < generalSkewNorm v) ∧
      (∀ a, skewNetCombination K a = quatL (M (W a)) + quatR (W a)) ∧
      Set.range (skewNetCombination K) = Set.range (fun v => quatL (M v) + quatR v) := by
  obtain ⟨P, W, he⟩ := skew_net_exists_linear_quaternion_coordinates K hK
  have hc := negative_skew_net_coordinates_contract K P W he hn
  let e := LinearEquiv.ofInjectiveEndo W (negative_skew_net_right_coordinates_injective P W hc)
  let M := P.comp e.symm.toLinearMap
  have he' (a) : skewNetCombination K a = quatL (M (e a)) + quatR (e a) := by
    change skewNetCombination K a = quatL (P (e.symm (e a))) + quatR (W a)
    rw [e.symm_apply_apply]
    exact he a
  refine ⟨M, e, ?_, he', ?_⟩
  · intro v hv
    have hv' : e.symm v ≠ 0 := by
      intro hz
      apply hv
      simpa using congrArg e hz
    have hw : W (e.symm v) = v := e.apply_symm_apply v
    simpa [M, hw] using hc (e.symm v) hv'
  · ext A
    constructor
    · rintro ⟨a, rfl⟩
      exact ⟨e a, (he' a).symm⟩
    · rintro ⟨v, rfl⟩
      exact ⟨e.symm v, by simpa using he' (e.symm v)⟩


/-- Once a diagonal graph chart has been supplied, the existing boost
finishes the congruence and retains every target right-quaternion direction.
The diagonal chart is an explicit premise of this theorem. -/
public theorem skew_net_congruent_quatR_of_diagonal_graph
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (O : Matrix (Fin 4) (Fin 4) ℝ) (hO : IsUnit O.det)
    (s : Fin 3 → ℝ) (hs : ∀ i, -1 < s i ∧ s i < 1)
    (hchart : ∀ v, ∃ a, Oᵀ * skewNetCombination K a * O = diagonalSkewGraph s v) :
    ∃ P : Matrix (Fin 4) (Fin 4) ℝ, IsUnit P.det ∧
      ∀ w, ∃ a, Pᵀ * skewNetCombination K a * P = quatR w := by
  obtain ⟨D, hD, hr⟩ := diagonalSkewGraph_congruence_range s hs
  refine ⟨O * D, ?_, ?_⟩
  · rw [Matrix.det_mul, hD, mul_one]
    exact hO
  · intro w
    have hw : quatR w ∈ Set.range (fun v => Dᵀ * diagonalSkewGraph s v * D) := by
      rw [hr]
      exact ⟨w, rfl⟩
    obtain ⟨v, hv⟩ := hw
    obtain ⟨a, ha⟩ := hchart v
    refine ⟨a, ?_⟩
    calc
      (O * D)ᵀ * skewNetCombination K a * (O * D) =
          Dᵀ * (Oᵀ * skewNetCombination K a * O) * D := by
            rw [Matrix.transpose_mul]
            simp only [Matrix.mul_assoc]
      _ = quatR w := by rw [ha]; exact hv

/-- Exact affine dependence of the Pfaffian on the radical generator. -/
public theorem pfaffian_add_skewA
    (K : Matrix (Fin 4) (Fin 4) ℝ) (t : ℝ) :
    pfaffian4 (K + t • skewA) = pfaffian4 K + t * K 0 1 := by
  simp [pfaffian4, skewA]
  ring

/-- Semidefiniteness along the entire radical line forces the upper-left
skew coefficient to vanish. No assertion about cofactor radicals is needed. -/
public theorem upperLeft_zero_of_pfaffian_nonpos_along_skewA
    (K : Matrix (Fin 4) (Fin 4) ℝ)
    (h : ∀ t : ℝ, pfaffian4 (K + t • skewA) ≤ 0) : K 0 1 = 0 := by
  by_contra hn
  have hh := h ((1 - pfaffian4 K) / K 0 1)
  rw [pfaffian_add_skewA, div_mul_cancel₀ _ hn] at hh
  linarith

/-- Skewness and the single upper-left coefficient determine the full
cross-block chart, including its lower-right skew coefficient. -/
public theorem skew_eq_rankTwoCrossBlock
    (K : Matrix (Fin 4) (Fin 4) ℝ) (hK : Kᵀ = -K) (h01 : K 0 1 = 0) :
    K = rankTwoCrossBlock !![K 0 2, K 0 3; K 1 2, K 1 3] (K 2 3) := by
  have hd (i : Fin 4) : K i i = 0 := by
    have hh := congrArg (fun A => A i i) hK
    simp only [Matrix.transpose_apply, Matrix.neg_apply] at hh
    linarith
  have he (i j : Fin 4) : K j i = -K i j :=
    congrArg (fun A => A i j) hK
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [rankTwoCrossBlock, hd, h01, he 0 1, he 0 2, he 0 3,
      he 1 2, he 1 3, he 2 3]

/-- Once the radical generator is known to belong to a semidefinite net,
every member has a cross-block chart. This proves the block-vanishing step
without incorrectly asserting that the complementary generators kill the
radical two-plane. -/
public theorem semidefinite_skew_net_crossBlock_of_contains_skewA
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) (hK : ∀ i, (K i)ᵀ = -K i)
    (hn : ∀ a, pfaffian4 (skewNetCombination K a) ≤ 0)
    (hA : ∃ a, skewNetCombination K a = skewA) :
    ∀ b, ∃ (C : Matrix (Fin 2) (Fin 2) ℝ) (d : ℝ),
      skewNetCombination K b = rankTwoCrossBlock C d := by
  obtain ⟨a, ha⟩ := hA
  intro b
  have hline (t : ℝ) : pfaffian4 (skewNetCombination K b + t • skewA) ≤ 0 := by
    have he : skewNetCombination K (b + t • a) =
        skewNetCombination K b + t • skewNetCombination K a :=
      (skewNetLinear K).map_add b (t • a) |>.trans
        (congrArg (fun A => skewNetCombination K b + A) ((skewNetLinear K).map_smul t a))
    rw [ha] at he
    rw [← he]
    exact hn _
  exact ⟨_, _, skew_eq_rankTwoCrossBlock _ (skewNetCombination_skew K hK b)
    (upperLeft_zero_of_pfaffian_nonpos_along_skewA _ hline)⟩

/-- The cross block of a semidefinite net has nonnegative determinant. -/
public theorem rankTwoCrossBlock_det_nonneg_of_pfaffian_nonpos
    (C : Matrix (Fin 2) (Fin 2) ℝ) (d : ℝ)
    (h : pfaffian4 (rankTwoCrossBlock C d) ≤ 0) : 0 ≤ C.det := by
  rw [rankTwoCrossBlock_pfaffian] at h
  linarith

/-- Both blocks of a skew matrix are canonically separated after removing
its radical-generator coefficient. -/
public theorem skew_crossBlock_remove_radical
    (K : Matrix (Fin 4) (Fin 4) ℝ) (hK : Kᵀ = -K) (h01 : K 0 1 = 0) :
    K - K 2 3 • skewA = rankTwoCrossBlock !![K 0 2, K 0 3; K 1 2, K 1 3] 0 := by
  have he := skew_eq_rankTwoCrossBlock K hK h01
  conv_lhs => lhs; rw [he]
  exact rankTwoCrossBlock_remove_skewA _ _


/-- Full matrix rank supplies the determinant unit needed for transport. -/
public theorem isUnit_det_of_rank_four
    (A : Matrix (Fin 4) (Fin 4) ℝ) (hA : A.rank = 4) : IsUnit A.det := by
  apply (Matrix.isUnit_iff_isUnit_det A).mp
  apply Matrix.mulVec_surjective_iff_isUnit.mp
  apply Matrix.mulVec_surjective_iff_rank_eq_card.mpr
  simpa using hA

/-- Invertible output changes transport every tensor rank bound back. -/
public theorem hasRankLe_of_full_rank_output
    (T U : Tensor3 ℝ 4 4 4) (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : A.rank = 4) (he : ∀ k, A * T k = U k) (r : ℕ)
    (hU : HasRankLe U r) : HasRankLe T r := by
  have hi := Matrix.nonsing_inv_mul A (isUnit_det_of_rank_four A hA)
  have hh := hasRankLe_mul_left A⁻¹ hU
  have ht : (fun k => A⁻¹ * U k) = T := by
    funext k
    rw [← he k, ← Matrix.mul_assoc, hi, Matrix.one_mul]
  rwa [ht] at hh

/-- The normalized first-column extraction, now with linear quaternion
coordinates for its entire skew net. The rank-four hypothesis is used to
return an actual inverse transport of tensor rank bounds. -/
public theorem linear_cokernel_first_column_quaternion_net
    (T : Tensor3 ℝ 4 4 4) (Q Λ : Matrix (Fin 4) (Fin 4) ℝ)
    (hΛ : Λ.rank = 4)
    (hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x =
      (x ⬝ᵥ (Q *ᵥ x)) • Pi.single 0 1) :
    ∃ (U : Tensor3 ℝ 4 4 4) (E : Matrix (Fin 4) (Fin 4) ℝ)
      (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
      (P W : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)),
      Eᵀ = -E ∧ (∀ i, (K i)ᵀ = -K i) ∧
      (∀ a, skewNetCombination K a = quatL (P a) + quatR (W a)) ∧
      (∀ x, leafMatrix U x =
        (Matrix.of ![(Q + E) *ᵥ x, K 0 *ᵥ x, K 1 *ᵥ x, K 2 *ᵥ x])ᵀ) ∧
      (∀ r, HasRankLe U r → HasRankLe T r) := by
  obtain ⟨E, K₁, K₂, K₃, hE, h₁, h₂, h₃, he⟩ :=
    linear_cokernel_first_column_form T Q Λ hcok
  let K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ := ![K₁, K₂, K₃]
  have hK : ∀ i, (K i)ᵀ = -K i := by
    intro i
    fin_cases i
    · exact h₁
    · exact h₂
    · exact h₃
  obtain ⟨P, W, hPW⟩ := skew_net_exists_linear_quaternion_coordinates K hK
  let U : Tensor3 ℝ 4 4 4 := fun k => Λᵀ * T k
  refine ⟨U, E, K, P, W, hE, hK, hPW, ?_, ?_⟩
  · intro x
    have hu : leafMatrix U x = Λᵀ * leafMatrix T x := by
      simp [U, leafMatrix, Matrix.mul_sum]
    rw [hu]
    exact he x
  · intro r hr
    apply hasRankLe_of_full_rank_output T U Λᵀ _ (fun _ => rfl) r hr
    simpa [Matrix.rank_transpose] using hΛ

/-- Structural skew reductions compose with invertible output changes. -/
public theorem masterSkewReduction_of_full_rank_output
    (T U : Tensor3 ℝ 4 4 4) (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hA : A.rank = 4) (he : ∀ k, A * T k = U k)
    (hU : MasterSkewReduction U) : MasterSkewReduction T := by
  have back := hasRankLe_of_full_rank_output T U A hA he 8
  cases hU with
  | quaternion a b c d p ha hb hc hd ho hbck =>
    exact .quaternion a b c d p ha hb hc hd ho (fun h => back (hbck h))
  | coneQuaternion g₁ g₂ g₃ p₁ p₂ p₃ hg₁ hg₂ hg₃ hbck =>
    exact .coneQuaternion g₁ g₂ g₃ p₁ p₂ p₃ hg₁ hg₂ hg₃ (fun h => back (hbck h))
  | net Q E ho hbck =>
    exact .net Q E ho (fun h => back (hbck h))

/-- Once canonical rank-two columns have been obtained, their master
reduction transports directly through a full-rank cokernel matrix.
The normal-form and geometry hypotheses remain explicit. -/
public theorem masterLeafRTransport_fullCokernel_of_canonical_net
    (T : Tensor3 ℝ 4 4 4) (Q E Λ : Matrix (Fin 4) (Fin 4) ℝ)
    (hΛ : Λ.rank = 4)
    (he : ∀ x, Λᵀ * leafMatrix T x = leafMatrix (rankTwoNetTensor Q E) x)
    (hnet : MasterSkewReduction (rankTwoNetTensor Q E)) : MasterSkewReduction T := by
  apply masterSkewReduction_of_full_rank_output T (rankTwoNetTensor Q E) Λᵀ
    (by simpa [Matrix.rank_transpose] using hΛ) _ hnet
  intro k
  simpa [leafMatrix] using he (Pi.single k 1)

end Maxrank444.Real
