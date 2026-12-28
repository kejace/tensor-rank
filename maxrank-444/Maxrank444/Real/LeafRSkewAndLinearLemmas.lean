module

public import Maxrank444.Real.FullModeInvariantPlaneSealedFinal
public import Maxrank444.Real.MaxRankReal443Theorem
import Maxrank444.Real.ConeRowAndQuadricToolsRank8
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
This file establishes S-transfer, the rank-two cokernel rank bound, and
supporting determinant identities. The skew cofactor is normalized pointwise;
its representation by a quadratic form is not established here. The
rank-three cokernel rank-one slice theorem and the PSD rank-three exclusion
remain separate proof obligations.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-- The frontal linear matrix of a four-slice tensor. -/
def leafMatrix (T : Tensor3 ℝ 4 4 4) (x : Fin 4 → ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ := ∑ i, x i • T i

private theorem adjugate_kernel_relation
    (A : Matrix (Fin 4) (Fin 4) ℝ) (r : Fin 4 → ℝ)
    (hr : A *ᵥ r = 0) (i j k : Fin 4) :
    r i * A.adjugate j k = r j * A.adjugate i k := by
  let B := A.updateRow k (Pi.single j 1)
  have hB : B *ᵥ r = Pi.single k (r j) := by
    ext a
    by_cases ha : a = k
    · subst a
      simp [B, Matrix.mulVec, dotProduct, Pi.single_apply]
    · simpa [B, Matrix.mulVec, Matrix.updateRow_ne ha, Pi.single_apply, ha] using congrFun hr a
  have hc (a : Fin 4) : B.adjugate a k = A.adjugate a k := by
    rw [Matrix.adjugate_apply, Matrix.adjugate_apply]
    congr 1
    ext u v
    by_cases hu : u = k <;> simp [B, hu]
  have he := congrFun (congrArg (fun v => B.adjugate *ᵥ v) hB) i
  rw [Matrix.mulVec_mulVec, Matrix.adjugate_mul, Matrix.smul_mulVec,
    Matrix.one_mulVec] at he
  simpa [Matrix.mulVec, dotProduct, hc, B, ← Matrix.adjugate_apply,
    mul_comm, Pi.single_apply] using he

/-- The adjugate factors through any specified nonzero left and right
kernel vectors. The scalar can be zero, so no rank hypothesis is required. -/
theorem leaf_adjugate_factor
    (A : Matrix (Fin 4) (Fin 4) ℝ) (r l : Fin 4 → ℝ)
    (hr : r ≠ 0) (hl : l ≠ 0)
    (hAr : A *ᵥ r = 0) (hlA : l ᵥ* A = 0) :
    ∃ c : ℝ, A.adjugate = c • Matrix.vecMulVec r l := by
  obtain ⟨j, hj⟩ : ∃ j, r j ≠ 0 := Function.ne_iff.mp hr
  obtain ⟨k, hk⟩ : ∃ k, l k ≠ 0 := Function.ne_iff.mp hl
  refine ⟨A.adjugate j k / (r j * l k), ?_⟩
  ext a b
  have h1 := adjugate_kernel_relation A r hAr a j b
  have ht : Aᵀ *ᵥ l = 0 := by simpa only [Matrix.mulVec_transpose] using hlA
  have h2 := adjugate_kernel_relation Aᵀ l ht b k j
  rw [← Matrix.adjugate_transpose] at h2
  simp only [Matrix.transpose_apply] at h2
  simp only [Matrix.smul_apply, Matrix.vecMulVec_apply, smul_eq_mul]
  field_simp
  linear_combination -l k * h1 - r a * h2

/-- The determinant differential, written as a sum of column replacements. -/
def leafDetDifferential (A B : Matrix (Fin 4) (Fin 4) ℝ) : ℝ :=
  ∑ i, (A.updateCol i (fun j => B j i)).det

private theorem det_differential_expansion
    (A B : Matrix (Fin 4) (Fin 4) ℝ) :
    leafDetDifferential A B =
      ∑ σ : Equiv.Perm (Fin 4), (Equiv.Perm.sign σ : ℝ) *
        ∑ i, (∏ j ∈ Finset.univ.erase i, A (σ j) j) * B (σ i) i := by
  classical
  unfold leafDetDifferential
  simp_rw [Matrix.det_apply']
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro σ _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  congr 1
  rw [← Finset.prod_erase_mul _ _ (Finset.mem_univ i)]
  simp only [Matrix.updateCol_self]
  congr 1
  apply Finset.prod_congr rfl
  intro j hj
  exact Matrix.updateCol_ne (Finset.ne_of_mem_erase hj)

/-- This is the ordinary analytic directional derivative of determinant. -/
theorem leaf_hasDerivAt_det (A B : Matrix (Fin 4) (Fin 4) ℝ) :
    HasDerivAt (fun t : ℝ => (A + t • B).det)
      (leafDetDifferential A B) 0 := by
  classical
  rw [det_differential_expansion]
  have he (σ : Equiv.Perm (Fin 4)) (i : Fin 4) :
      HasDerivAt (fun t : ℝ => A (σ i) i + t * B (σ i) i) (B (σ i) i) 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).mul_const (B (σ i) i)).const_add (A (σ i) i)
  have hp (σ : Equiv.Perm (Fin 4)) :=
    (HasDerivAt.fun_finsetProd (u := Finset.univ) (fun i _ => he σ i)).const_mul
      (Equiv.Perm.sign σ : ℝ)
  simpa [Matrix.det_apply', Matrix.add_apply, Matrix.smul_apply,
    smul_eq_mul] using HasDerivAt.fun_sum (fun σ (_ : σ ∈ Finset.univ) => hp σ)

/-- A factored adjugate evaluates the differential by the kernel pairing. -/
theorem leaf_detDifferential_of_adjugate
    (A B : Matrix (Fin 4) (Fin 4) ℝ) (r l : Fin 4 → ℝ) (c : ℝ)
    (h : A.adjugate = c • Matrix.vecMulVec r l) :
    leafDetDifferential A B = c * (l ⬝ᵥ (B *ᵥ r)) := by
  classical
  unfold leafDetDifferential
  simp_rw [← Matrix.cramer_apply, Matrix.cramer_eq_adjugate_mulVec, h]
  simp only [Matrix.mulVec, dotProduct, Matrix.smul_apply,
    Matrix.vecMulVec_apply, smul_eq_mul]
  rw [Finset.sum_comm]
  simp only [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro i _
  ring

/-- The switched column contraction equals the original contraction in the
opposite order. -/
theorem leaf_column_contraction (T : Tensor3 ℝ 4 4 4) (r k : Fin 4 → ℝ) :
    leafMatrix (modeB T) k *ᵥ r = leafMatrix T r *ᵥ k := by
  ext j
  simp [leafMatrix, modeB, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  ring

/-- The left contraction of a switched matrix records precisely the four
slice pairings. -/
theorem leaf_column_left_contraction (T : Tensor3 ℝ 4 4 4) (k l : Fin 4 → ℝ)
    (h : ∀ i, l ⬝ᵥ (T i *ᵥ k) = 0) :
    l ᵥ* leafMatrix (modeB T) k = 0 := by
  ext i
  have hi := h i
  simp only [leafMatrix, modeB, Matrix.vecMul, Matrix.mulVec, dotProduct,
    Fin.sum_univ_four, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
    Matrix.of_apply, Pi.zero_apply] at hi ⊢
  linear_combination hi

/-- A singular point means determinant zero and vanishing analytic
directional derivative in every direction. -/
def LeafModeSingular (T : Tensor3 ℝ 4 4 4) (x : Fin 4 → ℝ) : Prop :=
  (leafMatrix T x).det = 0 ∧
    ∀ z, HasDerivAt (fun t : ℝ => (leafMatrix T (x + t • z)).det) 0 0

private theorem leafMatrix_affine (T : Tensor3 ℝ 4 4 4)
    (x z : Fin 4 → ℝ) (t : ℝ) :
    leafMatrix T (x + t • z) = leafMatrix T x + t • leafMatrix T z := by
  simp only [leafMatrix, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    add_smul, mul_smul, Finset.sum_add_distrib, Finset.smul_sum]

private theorem transfer_column (T : Tensor3 ℝ 4 4 4) (r k l : Fin 4 → ℝ)
    (hr : r ≠ 0) (hl : l ≠ 0)
    (hk : leafMatrix T r *ᵥ k = 0) (hlM : l ᵥ* leafMatrix T r = 0)
    (ht : ∀ i, l ⬝ᵥ (T i *ᵥ k) = 0) :
    LeafModeSingular (modeB T) k := by
  have hNr : leafMatrix (modeB T) k *ᵥ r = 0 := by
    rw [leaf_column_contraction, hk]
  have hlN := leaf_column_left_contraction T k l ht
  obtain ⟨c, hc⟩ := leaf_adjugate_factor _ r l hr hl hNr hlN
  have hdet : (leafMatrix (modeB T) k).det = 0 := by
    obtain ⟨j, hj⟩ : ∃ j, r j ≠ 0 := Function.ne_iff.mp hr
    exact Matrix.det_eq_zero_of_mulVec_eq_zero_of_mem_nonZeroDivisors
      hNr (mem_nonZeroDivisors_of_ne_zero hj)
  refine ⟨hdet, fun z => ?_⟩
  have hd : leafDetDifferential (leafMatrix (modeB T) k)
      (leafMatrix (modeB T) z) = 0 := by
    rw [leaf_detDifferential_of_adjugate _ _ r l c hc,
      leaf_column_contraction, Matrix.dotProduct_mulVec, hlM]
    simp
  simpa only [leafMatrix_affine, hd] using
    leaf_hasDerivAt_det (leafMatrix (modeB T) k) (leafMatrix (modeB T) z)

/-- S-transfer: the two kernel points are singular points of the switched
mode determinants. The conclusion includes every analytic directional
derivative, including when a switched matrix has rank below three. -/
theorem lemma_S_transfer_mode_singular (T : Tensor3 ℝ 4 4 4)
    (r k l : Fin 4 → ℝ) (hrank : (leafMatrix T r).rank = 3)
    (hk : k ≠ 0) (hl : l ≠ 0)
    (hMk : leafMatrix T r *ᵥ k = 0) (hlM : l ᵥ* leafMatrix T r = 0)
    (ht : ∀ i, l ⬝ᵥ (T i *ᵥ k) = 0) :
    LeafModeSingular (modeB T) k ∧ LeafModeSingular (modeA T) l := by
  have hr : r ≠ 0 := by
    intro h
    subst r
    simp [leafMatrix] at hrank
  refine ⟨transfer_column T r k l hr hl hMk hlM ht, ?_⟩
  let U : Tensor3 ℝ 4 4 4 := fun i => (T i)ᵀ
  have hU : leafMatrix U r = (leafMatrix T r)ᵀ := by
    simp [leafMatrix, U, Matrix.transpose_sum]
  have hUk : leafMatrix U r *ᵥ l = 0 := by
    rw [hU, Matrix.mulVec_transpose, hlM]
  have hkU : k ᵥ* leafMatrix U r = 0 := by
    rw [hU, Matrix.vecMul_transpose, hMk]
  have htU (i : Fin 4) : k ⬝ᵥ (U i *ᵥ l) = 0 := by
    change k ⬝ᵥ ((T i)ᵀ *ᵥ l) = 0
    rw [Matrix.mulVec_transpose, dotProduct_comm,
      ← Matrix.dotProduct_mulVec]
    exact ht i
  have he : modeB U = modeA T := rfl
  rw [← he]
  exact transfer_column U r l k hr hk hUk hkU htU

/-- Four explicitly specified columns, in their indicated order. -/
def leafFourColumns (v a b c : Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (Matrix.of ![v, a, b, c])ᵀ

/-- A real skew matrix takes each vector to an orthogonal vector. -/
theorem leaf_skew_orthogonal (K : Matrix (Fin 4) (Fin 4) ℝ)
    (hK : Kᵀ = -K) (x : Fin 4 → ℝ) : x ⬝ᵥ (K *ᵥ x) = 0 := by
  have h : x ⬝ᵥ (K *ᵥ x) = -(x ⬝ᵥ (K *ᵥ x)) := by
    calc
      x ⬝ᵥ (K *ᵥ x) = (Kᵀ *ᵥ x) ⬝ᵥ x := by
        rw [Matrix.mulVec_transpose, Matrix.dotProduct_mulVec]
      _ = -(x ⬝ᵥ (K *ᵥ x)) := by
        rw [hK, Matrix.neg_mulVec, neg_dotProduct, dotProduct_comm]
  linarith

/-- A pointwise normalization of the skew cofactor. -/
def leafSkewCofactor (K₁ K₂ K₃ : Matrix (Fin 4) (Fin 4) ℝ)
    (x : Fin 4 → ℝ) : ℝ :=
  (leafFourColumns x (K₁ *ᵥ x) (K₂ *ᵥ x) (K₃ *ᵥ x)).det / (x ⬝ᵥ x)

/-- Exact first-column identity for three skew matrices, valid at zero as
well as at nonzero coefficient vectors. -/
theorem leaf_skew_first_column_identity
    (K₁ K₂ K₃ : Matrix (Fin 4) (Fin 4) ℝ)
    (h₁ : K₁ᵀ = -K₁) (h₂ : K₂ᵀ = -K₂) (h₃ : K₃ᵀ = -K₃)
    (x v : Fin 4 → ℝ) :
    (leafFourColumns v (K₁ *ᵥ x) (K₂ *ᵥ x) (K₃ *ᵥ x)).det =
      (v ⬝ᵥ x) * leafSkewCofactor K₁ K₂ K₃ x := by
  classical
  by_cases hx : x = 0
  · subst x
    simp only [Matrix.mulVec_zero, leafSkewCofactor, dotProduct_zero,
      div_zero, mul_zero]
    exact Matrix.det_eq_zero_of_column_eq_zero 1 (fun i => rfl)
  let A := leafFourColumns 0 (K₁ *ᵥ x) (K₂ *ᵥ x) (K₃ *ᵥ x)
  let e : Fin 4 → ℝ := Pi.single 0 1
  have he : e ≠ 0 := by simp [e]
  have hAe : A *ᵥ e = 0 := by
    ext i
    simp [e, Matrix.mulVec_single, A, leafFourColumns]
  have hxA : x ᵥ* A = 0 := by
    ext j
    fin_cases j <;>
      simp [A, leafFourColumns, Matrix.vecMul, leaf_skew_orthogonal K₁ h₁,
        leaf_skew_orthogonal K₂ h₂, leaf_skew_orthogonal K₃ h₃]
  obtain ⟨c, hc⟩ := leaf_adjugate_factor A e x he hx hAe hxA
  have hd (w : Fin 4 → ℝ) :
      (leafFourColumns w (K₁ *ᵥ x) (K₂ *ᵥ x) (K₃ *ᵥ x)).det =
        c * (x ⬝ᵥ w) := by
    have hw : leafFourColumns w (K₁ *ᵥ x) (K₂ *ᵥ x) (K₃ *ᵥ x) =
        A.updateCol 0 w := by
      ext i j
      fin_cases j <;> simp [A, leafFourColumns]
    rw [hw, ← Matrix.cramer_apply, Matrix.cramer_eq_adjugate_mulVec, hc]
    simp [Matrix.mulVec, Matrix.smul_apply, Matrix.vecMulVec_apply,
      e, dotProduct, Finset.mul_sum, mul_assoc]
  rw [hd, leafSkewCofactor, hd, mul_div_cancel_right₀ _
    (fun h => hx (dotProduct_self_eq_zero.mp h)), dotProduct_comm v x]
  ring

private theorem cokernel_alternating (T : Tensor3 ℝ 4 4 4)
    (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ) (q : (Fin 4 → ℝ) → ℝ)
    (h : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = q x • τ)
    (u : Fin 4 → ℝ) (hu : τ ⬝ᵥ u = 0) (x y : Fin 4 → ℝ) :
    (Λ *ᵥ x) ⬝ᵥ (leafMatrix T y *ᵥ u) +
      (Λ *ᵥ y) ⬝ᵥ (leafMatrix T x *ᵥ u) = 0 := by
  have hd (z : Fin 4 → ℝ) : (Λ *ᵥ z) ⬝ᵥ (leafMatrix T z *ᵥ u) = 0 := by
    rw [Matrix.dotProduct_mulVec, h, smul_dotProduct, hu]
    simp
  have he : leafMatrix T (x + y) = leafMatrix T x + leafMatrix T y := by
    simpa using leafMatrix_affine T x y 1
  have hz := hd (x + y)
  rw [he, Matrix.mulVec_add, Matrix.add_mulVec] at hz
  simp only [dotProduct_add, add_dotProduct] at hz
  linarith [hd x, hd y]

/-- The rank-two linear cokernel identity gives the eight-term bound
through the basis-free common zero-corner criterion. Neither regularity nor a sign condition on
its scalar factor is needed for this implication. -/
theorem lemma_R_rankTwo_zeroCorner (T : Tensor3 ℝ 4 4 4)
    (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ) (q : (Fin 4 → ℝ) → ℝ)
    (hΛ : Λ.rank = 2)
    (h : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = q x • τ) : HasRankLe T 8 := by
  classical
  let E := LinearMap.range Λ.mulVecLin
  let b : Module.Basis (Fin 2) ℝ E :=
    (Module.finBasis ℝ E).reindex (finCongr hΛ)
  obtain ⟨r, hr⟩ := (b 0).property
  obtain ⟨s, hs⟩ := (b 1).property
  change Λ *ᵥ r = (b 0).val at hr
  change Λ *ᵥ s = (b 1).val at hs
  let R : Matrix (Fin 2) (Fin 4) ℝ := ![Λ *ᵥ r, Λ *ᵥ s]
  have hR : R.rank = 2 := by
    have hb := b.linearIndependent.map' E.subtype
      (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
    have he : (fun i => (b i).val) = R.row := by
      funext i
      fin_cases i <;> simp [R, hr, hs, Matrix.row]
    change LinearIndependent ℝ (fun i => (b i).val) at hb
    rw [he] at hb
    exact hb.rank_matrix
  have hker : Module.finrank ℝ (LinearMap.ker R.mulVecLin) = 2 := by
    have he := R.mulVecLin.finrank_range_add_finrank_ker
    change R.rank + _ = _ at he
    simp only [hR, Module.finrank_pi, Fintype.card_fin] at he
    omega
  let c : Module.Basis (Fin 2) ℝ (LinearMap.ker R.mulVecLin) :=
    (Module.finBasis ℝ _).reindex (finCongr hker)
  let H : Matrix (Fin 2) (Fin 4) ℝ :=
    ![τ, (Λ *ᵥ r) ᵥ* leafMatrix T s]
  have hdim : 2 ≤ Module.finrank ℝ (LinearMap.ker H.mulVecLin) := by
    have he := H.mulVecLin.finrank_range_add_finrank_ker
    have hb := H.rank_le_card_height
    change H.rank + _ = _ at he
    simp only [Module.finrank_pi, Fintype.card_fin] at he hb
    omega
  obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_finrank hdim
  have hv' := hv.map' (LinearMap.ker H.mulVecLin).subtype
    (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  apply two_plane_image_hasRankLe_eight T (fun j => (v j).val) hv'
    (c 0).val (c 1).val
  intro i j
  let u := (v j).val
  have hu : τ ⬝ᵥ u = 0 := congrFun (v j).property 0
  have hη : (Λ *ᵥ r) ⬝ᵥ (leafMatrix T s *ᵥ u) = 0 := by
    rw [Matrix.dotProduct_mulVec]
    exact congrFun (v j).property 1
  have halt := cokernel_alternating T Λ τ q h u hu
  have hrr : (Λ *ᵥ r) ⬝ᵥ (leafMatrix T r *ᵥ u) = 0 := by
    linarith [halt r r]
  have hss : (Λ *ᵥ s) ⬝ᵥ (leafMatrix T s *ᵥ u) = 0 := by
    linarith [halt s s]
  have hsr : (Λ *ᵥ s) ⬝ᵥ (leafMatrix T r *ᵥ u) = 0 := by
    linarith [halt r s]
  have hspan (x : Fin 4 → ℝ) : ∃ α β : ℝ,
      Λ *ᵥ x = α • (Λ *ᵥ r) + β • (Λ *ᵥ s) := by
    let w : E := ⟨Λ *ᵥ x, x, rfl⟩
    refine ⟨b.repr w 0, b.repr w 1, ?_⟩
    have he := congrArg Subtype.val (b.sum_repr w)
    simpa only [Fin.sum_univ_two, Submodule.coe_add, Submodule.coe_smul, w, hr, hs]
      using he.symm
  have hpair (x : Fin 4 → ℝ) :
      (Λ *ᵥ r) ⬝ᵥ (leafMatrix T x *ᵥ u) = 0 ∧
      (Λ *ᵥ s) ⬝ᵥ (leafMatrix T x *ᵥ u) = 0 := by
    obtain ⟨α, β, he⟩ := hspan x
    have hxr := halt x r
    have hxs := halt x s
    rw [he, add_dotProduct, smul_dotProduct, smul_dotProduct, hrr, hsr] at hxr
    rw [he, add_dotProduct, smul_dotProduct, smul_dotProduct, hη, hss] at hxs
    exact ⟨by simpa using hxr, by simpa using hxs⟩
  have he : leafMatrix T (Pi.single i 1) = T i := by simp [leafMatrix]
  have hmem : T i *ᵥ u ∈ LinearMap.ker R.mulVecLin := by
    change R *ᵥ (T i *ᵥ u) = 0
    ext a
    have hp := hpair (Pi.single i 1)
    rw [he] at hp
    fin_cases a
    · exact hp.1
    · exact hp.2
  let w : LinearMap.ker R.mulVecLin := ⟨T i *ᵥ u, hmem⟩
  refine ⟨c.repr w 0, c.repr w 1, ?_⟩
  have he := congrArg Subtype.val (c.sum_repr w)
  simpa only [Fin.sum_univ_two, Submodule.coe_add, Submodule.coe_smul, w, u]
    using he.symm

/-- The contraction bound used after finding the slice in R-linear. -/
theorem leaf_nonzero_rankOne_slice_hasRankLe (T : Tensor3 ℝ 4 4 4)
    (x : Fin 4 → ℝ) (hn : leafMatrix T x ≠ 0)
    (hr : (leafMatrix T x).rank ≤ 1) : HasRankLe T 8 := by
  apply rank_le_eight_of_rankOne_combination_of_bound
    maxrank_real_443_eq_seven.1 T x _ hr
  intro hx
  subst x
  simp [leafMatrix] at hn

/-- Every kernel vector of a nontrivial linear cokernel map is isotropic
for the scalar factor in its identity. -/
theorem leaf_cokernel_kernel_isotropic (T : Tensor3 ℝ 4 4 4)
    (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ) (hτ : τ ≠ 0)
    (q : (Fin 4 → ℝ) → ℝ)
    (h : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = q x • τ)
    (x : Fin 4 → ℝ) (hx : Λ *ᵥ x = 0) : q x = 0 := by
  obtain ⟨j, hj⟩ : ∃ j, τ j ≠ 0 := Function.ne_iff.mp hτ
  have he := congrFun (h x) j
  rw [hx, Matrix.zero_vecMul] at he
  have hz : q x * τ j = 0 := by simpa using he.symm
  exact (mul_eq_zero.mp hz).resolve_right hj

/-- A singular skew matrix in dimension four has zero adjugate. This
avoids making any parity assumption about its rank. -/
theorem leaf_singular_skew_adjugate_zero (K : Matrix (Fin 4) (Fin 4) ℝ)
    (hK : Kᵀ = -K) (x : Fin 4 → ℝ) (hx : x ≠ 0)
    (hKx : K *ᵥ x = 0) : K.adjugate = 0 := by
  have hxK : x ᵥ* K = 0 := by
    rw [← Matrix.mulVec_transpose, hK, Matrix.neg_mulVec, hKx, neg_zero]
  obtain ⟨c, hc⟩ := leaf_adjugate_factor K x x hx hx hKx hxK
  have hsk : K.adjugateᵀ = -K.adjugate := by
    rw [Matrix.adjugate_transpose, hK, ← neg_one_smul ℝ K, Matrix.adjugate_smul]
    norm_num
  obtain ⟨j, hj⟩ : ∃ j, x j ≠ 0 := Function.ne_iff.mp hx
  have hd := congrFun (congrFun hsk j) j
  simp only [Matrix.transpose_apply, Matrix.neg_apply] at hd
  have hz : K.adjugate j j = 0 := by linarith
  rw [hc] at hz
  simp only [Matrix.smul_apply, Matrix.vecMulVec_apply, smul_eq_mul] at hz
  have hc0 : c = 0 := (mul_eq_zero.mp hz).resolve_right (mul_ne_zero hj hj)
  simp [hc, hc0]

end Maxrank444.Real
