module

public import Maxrank444.Real.LeafC21AndC26Closure
public import Maxrank444.Real.LeafRSkewAndLinearLemmas
import Maxrank444.Real.FactorLemma4RRank8
import Maxrank444.Real.ZeroCornerAndQuatExt
import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.Tactic

/-!
# R60 Proposition C3 (Rank-3 Cone Vertex) and R43 Theorem 2 (Rank-2 Cone Vertex)

Self-contained elementary linear-algebraic formalization of the two quartic cone vertex
dichotomies:

1. **R60 Proposition C3 (`cone_rankThree_vertex_rankOne_or_factorization`):**
   For a quartic cone `T : Tensor3 ℝ 4 4 4` (`det(leafMatrix T ![x₀, x₁, x₂, s])` independent
   of `s`) with rank-3 vertex `(T 3).rank = 3`, expanding in powers of `s` after normalizing
   `T 3 = diag(1, 1, 1, 0)` forces `M_{33} = 0`, `cᵀ b = 0`, and `cᵀ A b = 0`
   (`cone_rankThree_vertex_normalized_identities`). Consequently, either `HasRankLe T 8`
   (rank-≤-1 contraction, singular hyperplane, or Lemma F(a)), or `det = q · Φ` with `Φ`
   symmetric PSD of rank `≤ 2` (R3 with `rank Φ ≤ 2`), or `det = c · q²` (non-sign-changing).
   For sign-changing cones (`cone_rankThree_vertex_signChanging_rankOne_or_rankTwo_cofactor`)
   only `HasRankLe T 8` or the rank-≤-2 PSD cofactor survives, and for R3 with `rank Φ = 3`
   and `Φ(v₀) = 0` (`cone_r3_rankThree_phiZero_hasRankLe_eight`), vanishing-order exclusion
   yields `HasRankLe T 8` unconditionally.

2. **R43 Theorem 2 / Rank-2 Cone Vertex (`cone_rankTwo_vertex_reduction_to_c21_or_rankEight`,
   `r43_theorem_two_rankTwo_cone_vertex_hasRankLe_eight`):**
   For a quartic cone `T` with rank-2 vertex `(T 3).rank = 2`, the `s²` coefficient forces the
   lower-right `2 × 2` block family `D(z)` to be identically singular, reducing via the
   `2 × 2` singular-space dichotomy and `LeafC21AndC26Closure` to either unconditional
   `HasRankLe T 8` (covering `D = 0`, `rank h ≤ 1`, `rank(d, e) = 2`, and `b₂ = 0`) or the
   exact `rank(d, e) = 1` C2.1 normal form (`e = 0`, `d ≠ 0`, `b₂ = (-v, u)ᵀ`, `λ = d`), whose
   transpose satisfies the exact R43 Lemma 1.1 / Theorem 1 hypothesis.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real

open Matrix
open scoped BigOperators

set_option autoImplicit false

/-! ### 0. Elementary linear-algebra helpers -/

private theorem det_fin_four (A : Matrix (Fin 4) (Fin 4) ℝ) :
    A.det =
      A 0 0 * (A 1 1 * A 2 2 * A 3 3 - A 1 1 * A 2 3 * A 3 2 - A 1 2 * A 2 1 * A 3 3 +
               A 1 2 * A 2 3 * A 3 1 + A 1 3 * A 2 1 * A 3 2 - A 1 3 * A 2 2 * A 3 1) -
      A 0 1 * (A 1 0 * A 2 2 * A 3 3 - A 1 0 * A 2 3 * A 3 2 - A 1 2 * A 2 0 * A 3 3 +
               A 1 2 * A 2 3 * A 3 0 + A 1 3 * A 2 0 * A 3 2 - A 1 3 * A 2 2 * A 3 0) +
      A 0 2 * (A 1 0 * A 2 1 * A 3 3 - A 1 0 * A 2 3 * A 3 1 - A 1 1 * A 2 0 * A 3 3 +
               A 1 1 * A 2 3 * A 3 0 + A 1 3 * A 2 0 * A 3 1 - A 1 3 * A 2 1 * A 3 0) -
      A 0 3 * (A 1 0 * A 2 1 * A 3 2 - A 1 0 * A 2 2 * A 3 1 - A 1 1 * A 2 0 * A 3 2 +
               A 1 1 * A 2 2 * A 3 0 + A 1 2 * A 2 0 * A 3 1 - A 1 2 * A 2 1 * A 3 0) := by
  rw [Matrix.det_succ_row_zero, Fin.sum_univ_four]
  simp only [Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succ_zero_eq_one,
    Fin.succ_one_eq_two, Fin.succAbove, Fin.lt_def, Fin.val_zero, Fin.val_one, Fin.val_two]
  norm_num; ring

private theorem det_inv_ne_zero {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) (hM : M.det ≠ 0) :
    M⁻¹.det ≠ 0 := by
  have h1 : M⁻¹.det * M.det = 1 := by
    rw [← Matrix.det_mul, Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hM), Matrix.det_one]
  exact left_ne_zero_of_mul_eq_one h1

private theorem matrix_rank_normal_form {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (r : ℕ)
    (hA : A.rank = r) :
    ∃ L R : Matrix (Fin n) (Fin n) ℝ, L.det ≠ 0 ∧ R.det ≠ 0 ∧
      L * A * R = Matrix.diagonal (fun i : Fin n => if i.val < r then (1 : ℝ) else 0) := by
  classical
  have hr_le : r ≤ n := by rw [← hA]; simpa using A.rank_le_card_height
  let Rng := LinearMap.range A.mulVecLin
  let Ker := LinearMap.ker A.mulVecLin
  have hker : Module.finrank ℝ Ker = n - r := by
    have h := A.mulVecLin.finrank_range_add_finrank_ker
    change A.rank + Module.finrank ℝ Ker = _ at h
    simp only [hA, Module.finrank_pi, Fintype.card_fin] at h; omega
  let bR : Module.Basis (Fin r) ℝ Rng := (Module.finBasis ℝ Rng).reindex (finCongr hA)
  let bK : Module.Basis (Fin (n - r)) ℝ Ker := (Module.finBasis ℝ Ker).reindex (finCongr hker)
  choose u hu using fun i : Fin r => (bR i).property
  obtain ⟨C, hC⟩ := Submodule.exists_isCompl Rng
  have hCdim : Module.finrank ℝ C = n - r := by
    have h := Submodule.finrank_add_eq_of_isCompl hC
    change A.rank + Module.finrank ℝ C = _ at h
    simp only [hA, Module.finrank_pi, Fintype.card_fin] at h; omega
  let bC : Module.Basis (Fin (n - r)) ℝ C := (Module.finBasis ℝ C).reindex (finCongr hCdim)
  let e : Fin r ⊕ Fin (n - r) ≃ Fin n :=
    finSumFinEquiv.trans (finCongr (Nat.add_sub_cancel' hr_le))
  let v : Fin n → Fin n → ℝ := fun k => Sum.elim u (fun j => (bK j).val) (e.symm k)
  let w : Fin n → Fin n → ℝ :=
    fun k => Sum.elim (fun i => (bR i).val) (fun j => (bC j).val) (e.symm k)
  let R : Matrix (Fin n) (Fin n) ℝ := (Matrix.of v)ᵀ
  let W : Matrix (Fin n) (Fin n) ℝ := (Matrix.of w)ᵀ
  have hv_li : LinearIndependent ℝ v := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    have hc' : ∑ i : Fin r, c (e (Sum.inl i)) • u i +
        ∑ j : Fin (n - r), c (e (Sum.inr j)) • (bK j).val = 0 := by
      rw [← Fintype.sum_equiv e _ (fun k => c k • v k) (fun _ => rfl), Fintype.sum_sum_type] at hc
      simpa [v] using hc
    have hA_eq := congrArg A.mulVecLin hc'
    simp only [map_add, map_sum, map_smul, map_zero] at hA_eq
    have hK0 : ∑ j : Fin (n - r), c (e (Sum.inr j)) • A.mulVecLin (bK j).val = 0 :=
      Finset.sum_eq_zero fun j _ => by
        rw [show A.mulVecLin (bK j).val = 0 from (bK j).property, smul_zero]
    rw [hK0, add_zero] at hA_eq
    have hR0 : ∀ i : Fin r, c (e (Sum.inl i)) = 0 :=
      Fintype.linearIndependent_iff.mp
        (bR.linearIndependent.map' Rng.subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective))
        _ (by simpa [hu] using hA_eq)
    have hK_zero : ∀ j : Fin (n - r), c (e (Sum.inr j)) = 0 :=
      Fintype.linearIndependent_iff.mp
        (bK.linearIndependent.map' Ker.subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective))
        _ (by simpa [hR0] using hc')
    intro k; obtain ⟨s, rfl⟩ := e.surjective k
    cases s with | inl i => exact hR0 i | inr j => exact hK_zero j
  have hw_li : LinearIndependent ℝ w := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    have hc' : ∑ i : Fin r, c (e (Sum.inl i)) • (bR i).val +
        ∑ j : Fin (n - r), c (e (Sum.inr j)) • (bC j).val = 0 := by
      rw [← Fintype.sum_equiv e _ (fun k => c k • w k) (fun _ => rfl), Fintype.sum_sum_type] at hc
      simpa [w] using hc
    have hmemR : ∑ i : Fin r, c (e (Sum.inl i)) • (bR i).val ∈ Rng :=
      Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ (bR i).property
    have hmemC : ∑ j : Fin (n - r), c (e (Sum.inr j)) • (bC j).val ∈ C :=
      Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (bC j).property
    have hsumR : ∑ i : Fin r, c (e (Sum.inl i)) • (bR i).val = 0 :=
      Submodule.disjoint_def.mp hC.disjoint _ hmemR
        (by rw [eq_neg_of_add_eq_zero_left hc']; exact C.neg_mem hmemC)
    have hR0 := Fintype.linearIndependent_iff.mp
      (bR.linearIndependent.map' Rng.subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective))
      _ hsumR
    have hC0 := Fintype.linearIndependent_iff.mp
      (bC.linearIndependent.map' C.subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective))
      _ (by simpa [hsumR] using hc')
    intro k; obtain ⟨s, rfl⟩ := e.surjective k
    cases s with | inl i => exact hR0 i | inr j => exact hC0 j
  have hdet_of_li : ∀ (f : Fin n → Fin n → ℝ), LinearIndependent ℝ f → ((Matrix.of f)ᵀ).det ≠ 0 := by
    intro f hf h0
    obtain ⟨x, hx, hfx⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    have hsum : ∑ j, x j • f j = 0 := by
      ext i; have hi := congrFun hfx i; simpa [Matrix.mulVec, dotProduct, mul_comm] using hi
    exact hx (funext (Fintype.linearIndependent_iff.mp hf x hsum))
  have hRdet : R.det ≠ 0 := hdet_of_li v hv_li
  have hWdet : W.det ≠ 0 := hdet_of_li w hw_li
  let D : Matrix (Fin n) (Fin n) ℝ :=
    Matrix.diagonal (fun i : Fin n => if i.val < r then (1 : ℝ) else 0)
  have hAR : A * R = W * D := by
    ext i k
    have hcol (M : Matrix (Fin n) (Fin n) ℝ) : M i k = (M *ᵥ Pi.single k 1) i := by
      simp [Matrix.mulVec_single]
    rw [hcol (A * R), hcol (W * D), ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec]
    have hRk : R *ᵥ Pi.single k 1 = v k := by ext a; simp [R, Matrix.mulVec_single]
    have hWk : W *ᵥ Pi.single k 1 = w k := by ext a; simp [W, Matrix.mulVec_single]
    rw [hRk]
    obtain ⟨s, rfl⟩ := e.surjective k
    cases s with
    | inl j =>
      have hlt : (e (Sum.inl j)).val < r := by simp [e]
      have hDk : D *ᵥ Pi.single (e (Sum.inl j)) 1 = Pi.single (e (Sum.inl j)) 1 := by
        ext a; simp [D, Matrix.mulVec_single, hlt]
      rw [hDk, hWk]; exact congrFun (by simpa [v, w] using hu j) i
    | inr j =>
      have hge : ¬ (e (Sum.inr j)).val < r := by simp [e]
      have hDk : D *ᵥ Pi.single (e (Sum.inr j)) 1 = 0 := by
        ext a; simp [D, Matrix.mulVec_single, hge]
      have hKj : A *ᵥ (bK j).val = 0 := (bK j).property
      rw [hDk, Matrix.mulVec_zero]; exact congrFun (by simpa [v, w] using hKj) i
  refine ⟨W⁻¹, R, det_inv_ne_zero W hWdet, hRdet, ?_⟩
  rw [Matrix.mul_assoc, hAR, Matrix.nonsing_inv_mul_cancel_left W D (isUnit_iff_ne_zero.mpr hWdet)]

private theorem tensor_lr_equiv (T : Tensor3 ℝ 4 4 4) (L R : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : L.det ≠ 0) (hR : R.det ≠ 0)
    (h : HasRankLe (fun k => L * T k * R) 8) : HasRankLe T 8 := by
  have h1 := hasRankLe_mul_right R⁻¹ (hasRankLe_mul_left L⁻¹ h)
  convert h1 using 1; funext k
  rw [← Matrix.mul_assoc L⁻¹, Matrix.nonsing_inv_mul_cancel_left L _ (isUnit_iff_ne_zero.mpr hL),
    Matrix.mul_assoc, Matrix.mul_nonsing_inv R (isUnit_iff_ne_zero.mpr hR), Matrix.mul_one]

private def blockDiag31 (P : Matrix (Fin 3) (Fin 3) ℝ) (a : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![P 0 0, P 0 1, P 0 2, 0; P 1 0, P 1 1, P 1 2, 0; P 2 0, P 2 1, P 2 2, 0; 0, 0, 0, a]

private theorem blockDiag31_mul (P Q : Matrix (Fin 3) (Fin 3) ℝ) (a b : ℝ) :
    blockDiag31 P a * blockDiag31 Q b = blockDiag31 (P * Q) (a * b) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [blockDiag31, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_three]

private theorem blockDiag31_det (P : Matrix (Fin 3) (Fin 3) ℝ) (a : ℝ) :
    (blockDiag31 P a).det = a * P.det := by
  rw [det_fin_four, Matrix.det_fin_three]; simp [blockDiag31]; ring

private def sliceTransform3 (T : Tensor3 ℝ 4 4 4) (U : Matrix (Fin 3) (Fin 3) ℝ) :
    Tensor3 ℝ 4 4 4 := fun k => ∑ j, blockDiag31 Uᵀ 1 k j • T j

private theorem sliceTransform3_leafMatrix (T : Tensor3 ℝ 4 4 4) (U : Matrix (Fin 3) (Fin 3) ℝ)
    (z : Fin 3 → ℝ) (s : ℝ) :
    leafMatrix (sliceTransform3 T U) ![z 0, z 1, z 2, s] =
      leafMatrix T ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, s] := by
  ext i j
  simp [leafMatrix, sliceTransform3, blockDiag31, Matrix.mulVec, dotProduct,
    Fin.sum_univ_four, Fin.sum_univ_three]; ring

private theorem sliceTransform3_hasRankLe_back (T : Tensor3 ℝ 4 4 4)
    (U : Matrix (Fin 3) (Fin 3) ℝ) (hU : U.det ≠ 0)
    (h : HasRankLe (sliceTransform3 T U) 8) : HasRankLe T 8 := by
  have hUt : IsUnit (Uᵀ).det := by rw [Matrix.det_transpose]; exact isUnit_iff_ne_zero.mpr hU
  have h1 := hasRankLe_slice_map (blockDiag31 (Uᵀ)⁻¹ 1) h
  convert h1 using 1; funext k
  have hmul : blockDiag31 (Uᵀ)⁻¹ 1 * blockDiag31 Uᵀ 1 = 1 := by
    rw [blockDiag31_mul, Matrix.nonsing_inv_mul _ hUt, one_mul]
    ext a b; fin_cases a <;> fin_cases b <;> simp [blockDiag31]
  have heq : ∑ l : Fin 4, blockDiag31 (Uᵀ)⁻¹ 1 k l •
      (∑ m : Fin 4, blockDiag31 Uᵀ 1 l m • T m) =
      ∑ m : Fin 4, (blockDiag31 (Uᵀ)⁻¹ 1 * blockDiag31 Uᵀ 1) k m • T m := by
    simp only [Finset.smul_sum, smul_smul, Matrix.mul_apply, Finset.sum_smul]; rw [Finset.sum_comm]
  change T k = ∑ l, blockDiag31 (Uᵀ)⁻¹ 1 k l • sliceTransform3 T U l
  dsimp only [sliceTransform3]; rw [heq, hmul]; simp [Matrix.one_apply]

private theorem rank_le_two_of_lastRow_zero (M : Matrix (Fin 3) (Fin 3) ℝ)
    (h2 : ∀ j, M 2 j = 0) : M.rank ≤ 2 := by
  let U : Matrix (Fin 3) (Fin 2) ℝ := !![1, 0; 0, 1; 0, 0]
  let V : Matrix (Fin 2) (Fin 3) ℝ := !![M 0 0, M 0 1, M 0 2; M 1 0, M 1 1, M 1 2]
  have hUV : M = U * V := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [U, V, Matrix.mul_apply, Fin.sum_univ_two, h2]
  rw [hUV]; exact (Matrix.rank_mul_le_left U V).trans (by simpa using Matrix.rank_le_width U)

private theorem psd_zeroCorner3_rank_le_two (M : Matrix (Fin 3) (Fin 3) ℝ)
    (hM : M.IsSymm) (h22 : M 2 2 = 0) (hpsd : ∀ z : Fin 3 → ℝ, 0 ≤ z ⬝ᵥ (M *ᵥ z)) :
    M.rank ≤ 2 := by
  have h02 : M 0 2 = 0 := by
    by_contra h
    have h1 := hpsd ![1, 0, -(M 0 0 + 1) / (2 * M 0 2)]
    have hs : M 2 0 = M 0 2 := congrFun (congrFun hM.eq 0) 2
    simp [dotProduct, Matrix.mulVec, Fin.sum_univ_three, h22, hs] at h1
    have hval : M 0 0 + M 0 2 * ((-1 + -M 0 0) / (2 * M 0 2)) +
        (-1 + -M 0 0) / (2 * M 0 2) * M 0 2 = -1 := by field_simp [h]; ring
    linarith
  have h12 : M 1 2 = 0 := by
    by_contra h
    have h1 := hpsd ![0, 1, -(M 1 1 + 1) / (2 * M 1 2)]
    have hs : M 2 1 = M 1 2 := congrFun (congrFun hM.eq 1) 2
    simp [dotProduct, Matrix.mulVec, Fin.sum_univ_three, h22, hs] at h1
    have hval : M 1 1 + M 1 2 * ((-1 + -M 1 1) / (2 * M 1 2)) +
        (-1 + -M 1 1) / (2 * M 1 2) * M 1 2 = -1 := by field_simp [h]; ring
    linarith
  apply rank_le_two_of_lastRow_zero M
  intro j; fin_cases j
  · exact (congrFun (congrFun hM.eq 0) 2).trans h02
  · exact (congrFun (congrFun hM.eq 1) 2).trans h12
  · exact h22

private theorem singular_two_fin3 (D : (Fin 3 → ℝ) →ₗ[ℝ] Matrix (Fin 2) (Fin 2) ℝ)
    (hd : ∀ z, (D z).det = 0) :
    (∃ a : Fin 2 → ℝ, a ≠ 0 ∧ ∀ z, D z *ᵥ a = 0) ∨
    (∃ a : Fin 2 → ℝ, a ≠ 0 ∧ ∀ z, a ᵥ* D z = 0) := by
  by_cases hz : ∀ z, D z = 0
  · exact Or.inl ⟨![1, 0], by intro h; simpa using congrFun h 0, fun z => by simp [hz z]⟩
  push Not at hz; obtain ⟨s, hs⟩ := hz
  obtain ⟨i₀, j₀, hij⟩ : ∃ i j : Fin 2, D s i j ≠ 0 := by
    by_contra h; push Not at h; exact hs (by ext i j; exact h i j)
  let u : Fin 2 → ℝ := fun a => D s a j₀
  let v : Fin 2 → ℝ := fun b => D s i₀ b / D s i₀ j₀
  have hu_ne : u ≠ 0 := fun h => hij (by simpa [u] using congrFun h i₀)
  have hv_ne : v ≠ 0 := fun h => hij (by have := congrFun h j₀; simp [v, div_self hij] at this)
  have hDs (a b : Fin 2) : D s a b = u a * v b := by
    have hdet := hd s; rw [Matrix.det_fin_two] at hdet
    dsimp [u, v]; field_simp [hij]
    fin_cases i₀ <;> fin_cases j₀ <;> fin_cases a <;> fin_cases b <;>
      dsimp at hdet ⊢ <;> linarith
  let up : Fin 2 → ℝ := ![-u 1, u 0]
  let vp : Fin 2 → ℝ := ![-v 1, v 0]
  have hup_ne : up ≠ 0 := fun h => hu_ne (by
    ext a; fin_cases a
    · simpa [up] using congrFun h 1
    · have := congrFun h 0; simp [up] at this; exact this)
  have hvp_ne : vp ≠ 0 := fun h => hv_ne (by
    ext a; fin_cases a
    · simpa [vp] using congrFun h 1
    · have := congrFun h 0; simp [vp] at this; exact this)
  have hlin (z : Fin 3 → ℝ) : up ⬝ᵥ (D z *ᵥ vp) = 0 := by
    have h1 := hd (z + s); have h2 := hd z; have h3 := hd s
    rw [map_add] at h1
    simp only [Matrix.det_fin_two, Matrix.add_apply, hDs] at h1 h2 h3
    simp only [up, vp, dotProduct, Matrix.mulVec, Fin.sum_univ_two,
      Matrix.cons_val_zero, Matrix.cons_val_one]; linarith
  have hprod (z : Fin 3 → ℝ) : (u ⬝ᵥ (D z *ᵥ vp)) * (up ⬝ᵥ (D z *ᵥ v)) = 0 := by
    have hdet := hd z; have hl := hlin z; rw [Matrix.det_fin_two] at hdet
    simp only [up, vp, dotProduct, Matrix.mulVec, Fin.sum_univ_two,
      Matrix.cons_val_zero, Matrix.cons_val_one] at hl ⊢
    linear_combination -(u 0 ^ 2 + u 1 ^ 2) * (v 0 ^ 2 + v 1 ^ 2) * hdet +
      (u 0 * (D z 0 0 * v 0 + D z 0 1 * v 1) + u 1 * (D z 1 0 * v 0 + D z 1 1 * v 1)) * hl
  by_cases hA : ∀ z, u ⬝ᵥ (D z *ᵥ vp) = 0
  · refine Or.inl ⟨vp, hvp_ne, fun z => ?_⟩
    have hu2 : u 0 ^ 2 + u 1 ^ 2 ≠ 0 := fun h0 => hu_ne (by
      ext a; fin_cases a
      · change u 0 = 0; nlinarith [h0, sq_nonneg (u 0), sq_nonneg (u 1)]
      · change u 1 = 0; nlinarith [h0, sq_nonneg (u 0), sq_nonneg (u 1)])
    have ha := hA z; have hb := hlin z
    simp only [up, dotProduct, Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at ha hb
    ext a; fin_cases a
    · exact (mul_eq_zero.mp (show (u 0 ^ 2 + u 1 ^ 2) * (D z *ᵥ vp) 0 = 0 by
        linear_combination u 0 * ha - u 1 * hb)).resolve_left hu2
    · exact (mul_eq_zero.mp (show (u 0 ^ 2 + u 1 ^ 2) * (D z *ᵥ vp) 1 = 0 by
        linear_combination u 1 * ha + u 0 * hb)).resolve_left hu2
  · push Not at hA; obtain ⟨z₀, hz₀⟩ := hA
    have hB : ∀ z, up ⬝ᵥ (D z *ᵥ v) = 0 := fun z => by
      have hb0 : up ⬝ᵥ (D z₀ *ᵥ v) = 0 := (mul_eq_zero.mp (hprod z₀)).resolve_left hz₀
      have hp := hprod (z₀ + z)
      rw [map_add, Matrix.add_mulVec, Matrix.add_mulVec, dotProduct_add, dotProduct_add,
        hb0, zero_add] at hp
      have : (u ⬝ᵥ (D z₀ *ᵥ vp)) * (up ⬝ᵥ (D z *ᵥ v)) = 0 := by linear_combination hp - hprod z
      exact (mul_eq_zero.mp this).resolve_left hz₀
    refine Or.inr ⟨up, hup_ne, fun z => ?_⟩
    have hv2 : v 0 ^ 2 + v 1 ^ 2 ≠ 0 := fun h0 => hv_ne (by
      ext a; fin_cases a
      · change v 0 = 0; nlinarith [h0, sq_nonneg (v 0), sq_nonneg (v 1)]
      · change v 1 = 0; nlinarith [h0, sq_nonneg (v 0), sq_nonneg (v 1)])
    have ha := hB z; have hb := hlin z
    rw [Matrix.dotProduct_mulVec] at ha hb
    simp only [vp, dotProduct, Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at ha hb
    ext a; fin_cases a
    · exact (mul_eq_zero.mp (show (v 0 ^ 2 + v 1 ^ 2) * (up ᵥ* D z) 0 = 0 by
        linear_combination v 0 * ha - v 1 * hb)).resolve_left hv2
    · exact (mul_eq_zero.mp (show (v 0 ^ 2 + v 1 ^ 2) * (up ᵥ* D z) 1 = 0 by
        linear_combination v 1 * ha + v 0 * hb)).resolve_left hv2

/-! ### 1. R60 Proposition C3 (Rank-3 Cone Vertex) -/

/-- **R60 eq. (C3.1):**
For a quartic cone `T` with normalized rank-3 vertex `T 3 = diag(1, 1, 1, 0)`, independence
of `det(leafMatrix T ![x₀, x₁, x₂, s])` from `s` forces the `s³`, `s²`, and `s¹` coefficients
to vanish identically: `M_{33}(z) = 0`, `c(z)ᵀ b(z) = 0`, and `c(z)ᵀ A(z) b(z) = 0`. -/
theorem cone_rankThree_vertex_normalized_identities (T : Tensor3 ℝ 4 4 4)
    (h3 : T 3 = Matrix.diagonal ![1, 1, 1, 0])
    (hcone : ∀ x₀ x₁ x₂ s : ℝ,
      (leafMatrix T ![x₀, x₁, x₂, s]).det = (leafMatrix T ![x₀, x₁, x₂, 0]).det)
    (z : Fin 3 → ℝ) :
    let M := leafMatrix T ![z 0, z 1, z 2, 0]
    let A : Matrix (Fin 3) (Fin 3) ℝ := M.submatrix Fin.castSucc Fin.castSucc
    let b : Fin 3 → ℝ := fun i => M i.castSucc 3
    let c : Fin 3 → ℝ := fun j => M 3 j.castSucc
    M 3 3 = 0 ∧ c ⬝ᵥ b = 0 ∧ c ⬝ᵥ (A *ᵥ b) = 0 := by
  intro M A b c
  have hsum (s : ℝ) : leafMatrix T ![z 0, z 1, z 2, s] =
      s • Matrix.diagonal ![1, 1, 1, 0] + M := by
    ext i j; simp [M, leafMatrix, h3, Fin.sum_univ_four]; ring
  have hexp (s : ℝ) : (s • Matrix.diagonal ![1, 1, 1, 0] + M).det =
      M 3 3 * s ^ 3 +
      (M 3 3 * (M 0 0 + M 1 1 + M 2 2) - (c ⬝ᵥ b)) * s ^ 2 +
      (M 3 3 * (M 0 0 * M 1 1 - M 0 1 * M 1 0 + M 0 0 * M 2 2 - M 0 2 * M 2 0 +
          M 1 1 * M 2 2 - M 1 2 * M 2 1) -
        (M 0 0 + M 1 1 + M 2 2) * (c ⬝ᵥ b) + c ⬝ᵥ (A *ᵥ b)) * s + M.det := by
    rw [det_fin_four, det_fin_four]
    simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.diagonal_apply,
      c, b, A, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Matrix.submatrix_apply]
    norm_num; ring
  have hs (s : ℝ) : (s • Matrix.diagonal ![1, 1, 1, 0] + M).det - M.det = 0 := by
    rw [← hsum s, hcone (z 0) (z 1) (z 2) s]; exact sub_self _
  have h1 := hs 1; have hm1 := hs (-1); have h2 := hs 2
  rw [hexp] at h1 hm1 h2
  have hd : M 3 3 = 0 := by linarith
  have hcb : c ⬝ᵥ b = 0 := by rw [hd] at h1 hm1; linarith
  exact ⟨hd, hcb, by rw [hd, hcb] at h1; linarith⟩

private def ConeRankThreeOutcome (T : Tensor3 ℝ 4 4 4) : Prop :=
  HasRankLe T 8 ∨
  (∃ (Q Φ : Matrix (Fin 3) (Fin 3) ℝ), Φ.IsSymm ∧ Φ.rank ≤ 2 ∧
    (∀ z : Fin 3 → ℝ, 0 ≤ z ⬝ᵥ (Φ *ᵥ z)) ∧
    ∀ x₀ x₁ x₂ s : ℝ, (leafMatrix T ![x₀, x₁, x₂, s]).det =
      (![x₀, x₁, x₂] ⬝ᵥ (Q *ᵥ ![x₀, x₁, x₂])) * (![x₀, x₁, x₂] ⬝ᵥ (Φ *ᵥ ![x₀, x₁, x₂]))) ∨
  (∃ (c : ℝ) (Q : Matrix (Fin 3) (Fin 3) ℝ),
    ∀ x₀ x₁ x₂ s : ℝ, (leafMatrix T ![x₀, x₁, x₂, s]).det =
      c * (![x₀, x₁, x₂] ⬝ᵥ (Q *ᵥ ![x₀, x₁, x₂])) ^ 2)

private theorem det_case23_identity (u v w s α β γ δ e f g h i L R N : ℝ) :
    (!![s + (α + γ) * u + δ * v + e * w, (β - δ) * u + f * w, L, u;
        α * v + g * w, s + γ * u + β * v + h * w, R, v;
        -g * u + i * v, (e - h - i) * u + f * v, s + N, 0;
        -v, u, w, 0] : Matrix (Fin 4) (Fin 4) ℝ).det =
      (g * u ^ 2 + (h - e) * u * v - f * v ^ 2) *
      (u * R - v * L + w * N - γ * u * w - δ * v * w + (i - e) * w ^ 2) := by
  rw [det_fin_four]; simp; ring

private theorem det_case22_identity (u v s H r1 r2 L R D E N : ℝ) :
    (!![s + H - r1 * v, r1 * u, L, u;
        -r2 * v, s + H + r2 * u, R, v;
        D, E, s + N, 0;
        -v, u, 0, 0] : Matrix (Fin 4) (Fin 4) ℝ).det =
      (u * D + v * E) * (v * L - u * R) := by
  rw [det_fin_four]; simp; ring

private theorem rankThree_case23_dichotomy (T : Tensor3 ℝ 4 4 4)
    (h3 : T 3 = Matrix.diagonal ![1, 1, 1, 0])
    (hd : ∀ z : Fin 3 → ℝ, leafMatrix T ![z 0, z 1, z 2, 0] 3 3 = 0)
    (hb : ∀ z : Fin 3 → ℝ, (fun i : Fin 3 => leafMatrix T ![z 0, z 1, z 2, 0] i.castSucc 3) =
      ![z 0, z 1, 0])
    (hc : ∀ z : Fin 3 → ℝ, (fun j : Fin 3 => leafMatrix T ![z 0, z 1, z 2, 0] 3 j.castSucc) =
      ![-z 1, z 0, z 2])
    (hcAb : ∀ z : Fin 3 → ℝ,
      let M := leafMatrix T ![z 0, z 1, z 2, 0]
      (fun j : Fin 3 => M 3 j.castSucc) ⬝ᵥ
        ((M.submatrix Fin.castSucc Fin.castSucc) *ᵥ (fun i : Fin 3 => M i.castSucc 3)) = 0) :
    ConeRankThreeOutcome T := by
  have heval (u v w : ℝ) :
      (-v) * ((u * T 0 0 0 + v * T 1 0 0 + w * T 2 0 0) * u +
              (u * T 0 0 1 + v * T 1 0 1 + w * T 2 0 1) * v) +
      u * ((u * T 0 1 0 + v * T 1 1 0 + w * T 2 1 0) * u +
           (u * T 0 1 1 + v * T 1 1 1 + w * T 2 1 1) * v) +
      w * ((u * T 0 2 0 + v * T 1 2 0 + w * T 2 2 0) * u +
           (u * T 0 2 1 + v * T 1 2 1 + w * T 2 2 1) * v) = 0 := by
    have h := hcAb ![u, v, w]; dsimp only at h
    rw [hb ![u, v, w], hc ![u, v, w]] at h
    simp [dotProduct, Matrix.mulVec, Fin.sum_univ_three, leafMatrix, Fin.sum_univ_four] at h
    linear_combination h
  have h100 := heval 1 0 0; have h010 := heval 0 1 0
  have h110 := heval 1 1 0; have h1m10 := heval 1 (-1) 0
  have h101 := heval 1 0 1; have h10m1 := heval 1 0 (-1)
  have h011 := heval 0 1 1; have h01m1 := heval 0 1 (-1); have h111 := heval 1 1 1
  have e1 : T 0 1 0 = 0 := by linarith
  have e2 : T 1 0 1 = 0 := by linarith
  have e3 : T 0 0 0 = T 1 1 0 + T 0 1 1 := by linarith
  have e4 : T 0 0 1 = T 1 1 1 - T 1 0 0 := by linarith
  have e5 : T 0 2 0 = -T 2 1 0 := by linarith
  have e6 : T 1 2 1 = T 2 0 1 := by linarith
  have e7 : T 2 2 0 = 0 := by linarith
  have e8 : T 2 2 1 = 0 := by linarith
  have e9 : T 0 2 1 = T 2 0 0 - T 2 1 1 - T 1 2 0 := by linarith
  let g := T 2 1 0; let p := T 2 1 1 - T 2 0 0; let f := T 2 0 1
  let F (u v : ℝ) : ℝ := g * u ^ 2 + p * u * v - f * v ^ 2
  let G (u v w : ℝ) : ℝ :=
    u * (u * T 0 1 2 + v * T 1 1 2 + w * T 2 1 2) -
    v * (u * T 0 0 2 + v * T 1 0 2 + w * T 2 0 2) +
    w * (u * T 0 2 2 + v * T 1 2 2 + w * T 2 2 2) -
    T 0 1 1 * u * w - T 1 0 0 * v * w + (T 1 2 0 - T 2 0 0) * w ^ 2
  have hdet (u v w s : ℝ) : (leafMatrix T ![u, v, w, s]).det = F u v * G u v w := by
    have hbd (i : Fin 3) : u * T 0 i.castSucc 3 + v * T 1 i.castSucc 3 + w * T 2 i.castSucc 3 =
        (![u, v, 0] : Fin 3 → ℝ) i := by
      have := congrFun (hb ![u, v, w]) i; simpa [leafMatrix, Fin.sum_univ_four] using this
    have hcd (j : Fin 3) : u * T 0 3 j.castSucc + v * T 1 3 j.castSucc + w * T 2 3 j.castSucc =
        (![-v, u, w] : Fin 3 → ℝ) j := by
      have := congrFun (hc ![u, v, w]) j; simpa [leafMatrix, Fin.sum_univ_four] using this
    have h33 : u * T 0 3 3 + v * T 1 3 3 + w * T 2 3 3 = 0 := by
      simpa [leafMatrix, Fin.sum_univ_four] using hd ![u, v, w]
    have hmat : leafMatrix T ![u, v, w, s] =
        !![s + (T 1 1 0 + T 0 1 1) * u + T 1 0 0 * v + T 2 0 0 * w,
           (T 1 1 1 - T 1 0 0) * u + T 2 0 1 * w,
           u * T 0 0 2 + v * T 1 0 2 + w * T 2 0 2, u;
           T 1 1 0 * v + T 2 1 0 * w,
           s + T 0 1 1 * u + T 1 1 1 * v + T 2 1 1 * w,
           u * T 0 1 2 + v * T 1 1 2 + w * T 2 1 2, v;
           -T 2 1 0 * u + T 1 2 0 * v,
           (T 2 0 0 - T 2 1 1 - T 1 2 0) * u + T 2 0 1 * v,
           s + (u * T 0 2 2 + v * T 1 2 2 + w * T 2 2 2), 0;
           -v, u, w, 0] := by
      ext i j; fin_cases i <;> fin_cases j <;>
        simp [leafMatrix, h3, Fin.sum_univ_four, e1, e2, e3, e4, e5, e6, e7, e8, e9,
          show u * T 0 0 3 + v * T 1 0 3 + w * T 2 0 3 = u from hbd 0,
          show u * T 0 1 3 + v * T 1 1 3 + w * T 2 1 3 = v from hbd 1,
          show u * T 0 2 3 + v * T 1 2 3 + w * T 2 2 3 = 0 from hbd 2,
          show u * T 0 3 0 + v * T 1 3 0 + w * T 2 3 0 = -v from hcd 0,
          show u * T 0 3 1 + v * T 1 3 1 + w * T 2 3 1 = u from hcd 1,
          show u * T 0 3 2 + v * T 1 3 2 + w * T 2 3 2 = w from hcd 2, h33] <;> ring
    rw [hmat, det_case23_identity]
  by_cases hroot : ∃ u₀ v₀ : ℝ, (u₀ ≠ 0 ∨ v₀ ≠ 0) ∧ F u₀ v₀ = 0
  · left; obtain ⟨u₀, v₀, huv, hF0⟩ := hroot
    let ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
      { toFun := fun x => v₀ * x 0 - u₀ * x 1
        map_add' := fun x y => by simp; ring
        map_smul' := fun r x => by simp; ring }
    apply singularPlane_linearFactor_hasRankLe_eight_of_plane_bound
      singularThreeSpace_hasRankLe_eight_unconditional T ℓ
    intro x hx
    change (leafMatrix T x).det = 0
    have hvec : x = ![x 0, x 1, x 2, x 3] := by ext i; fin_cases i <;> rfl
    rw [hvec, hdet]
    have hx' : v₀ * x 0 = u₀ * x 1 := sub_eq_zero.mp hx
    have hFx : F (x 0) (x 1) = 0 := by
      rcases huv with hu | hv
      · exact (mul_eq_zero.mp (show u₀ ^ 2 * F (x 0) (x 1) = 0 by
          dsimp [F] at hF0 ⊢
          linear_combination (x 0) ^ 2 * hF0 -
            (p * u₀ * x 0 - f * (u₀ * x 1 + v₀ * x 0)) * hx')).resolve_left (pow_ne_zero 2 hu)
      · exact (mul_eq_zero.mp (show v₀ ^ 2 * F (x 0) (x 1) = 0 by
          dsimp [F] at hF0 ⊢
          linear_combination (x 1) ^ 2 * hF0 +
            (g * (v₀ * x 0 + u₀ * x 1) + p * v₀ * x 1) * hx')).resolve_left (pow_ne_zero 2 hv)
    rw [hFx, zero_mul]
  · right; left; push Not at hroot
    have hg_ne : g ≠ 0 := by simpa [F] using hroot 1 0 (Or.inl one_ne_zero)
    have hdisc : 0 < 4 * g * (-f) - p ^ 2 := by
      by_contra hle; push Not at hle
      let s := Real.sqrt (p ^ 2 + 4 * g * f)
      have hs : s ^ 2 = p ^ 2 + 4 * g * f := Real.sq_sqrt (by linarith)
      apply hroot (-p + s) (2 * g) (Or.inr (mul_ne_zero two_ne_zero hg_ne))
      dsimp [F]; linear_combination g * hs
    have hbuild (sgn : ℝ) (hsgn2 : sgn * sgn = 1) (hsg : 0 < sgn * g) :
        ∃ (Q Φ : Matrix (Fin 3) (Fin 3) ℝ), Φ.IsSymm ∧ Φ.rank ≤ 2 ∧
          (∀ z : Fin 3 → ℝ, 0 ≤ z ⬝ᵥ (Φ *ᵥ z)) ∧
          ∀ x₀ x₁ x₂ s : ℝ, (leafMatrix T ![x₀, x₁, x₂, s]).det =
            (![x₀, x₁, x₂] ⬝ᵥ (Q *ᵥ ![x₀, x₁, x₂])) * (![x₀, x₁, x₂] ⬝ᵥ (Φ *ᵥ ![x₀, x₁, x₂])) := by
      let Φ : Matrix (Fin 3) (Fin 3) ℝ := !![sgn * g, sgn * p / 2, 0; sgn * p / 2, -sgn * f, 0; 0, 0, 0]
      let Q : Matrix (Fin 3) (Fin 3) ℝ :=
        !![sgn * T 0 1 2, sgn * (T 1 1 2 - T 0 0 2), sgn * (T 2 1 2 + T 0 2 2 - T 0 1 1);
           0, -sgn * T 1 0 2, sgn * (-T 2 0 2 + T 1 2 2 - T 1 0 0);
           0, 0, sgn * (T 2 2 2 + T 1 2 0 - T 2 0 0)]
      have hΦval (z : Fin 3 → ℝ) : z ⬝ᵥ (Φ *ᵥ z) = sgn * F (z 0) (z 1) := by
        simp only [Φ, F, dotProduct, Matrix.mulVec, Fin.sum_univ_three,
          Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; ring
      have hQval (x₀ x₁ x₂ : ℝ) : ![x₀, x₁, x₂] ⬝ᵥ (Q *ᵥ ![x₀, x₁, x₂]) = sgn * G x₀ x₁ x₂ := by
        simp only [Q, G, dotProduct, Matrix.mulVec, Fin.sum_univ_three,
          Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; ring
      refine ⟨Q, Φ, ?_, rank_le_two_of_lastRow_zero Φ (fun j => by fin_cases j <;> rfl), ?_, ?_⟩
      · ext i j; fin_cases i <;> fin_cases j <;> simp [Φ]
      · intro z; rw [hΦval]
        have hsq : 4 * (sgn * g) * (sgn * F (z 0) (z 1)) =
            (2 * g * z 0 + p * z 1) ^ 2 + (4 * g * (-f) - p ^ 2) * z 1 ^ 2 := by
          have h1 : 4 * (sgn * g) * (sgn * F (z 0) (z 1)) = 4 * g * F (z 0) (z 1) := by
            calc 4 * (sgn * g) * (sgn * F (z 0) (z 1)) = (sgn * sgn) * (4 * g * F (z 0) (z 1)) := by ring
              _ = 4 * g * F (z 0) (z 1) := by rw [hsgn2, one_mul]
          rw [h1]; dsimp [F]; ring
        nlinarith [sq_nonneg (2 * g * z 0 + p * z 1), sq_nonneg (z 1), hdisc, hsg]
      · intro x₀ x₁ x₂ s; rw [hdet, hΦval, hQval]
        calc F x₀ x₁ * G x₀ x₁ x₂ = 1 * (F x₀ x₁ * G x₀ x₁ x₂) := (one_mul _).symm
          _ = (sgn * sgn) * (F x₀ x₁ * G x₀ x₁ x₂) := by rw [hsgn2]
          _ = (sgn * G x₀ x₁ x₂) * (sgn * F x₀ x₁) := by ring
    rcases lt_or_gt_of_ne hg_ne with hg | hg
    · exact hbuild (-1) (by norm_num) (by linarith)
    · exact hbuild 1 (by norm_num) (by linarith)

private theorem rankThree_case22_dichotomy (T : Tensor3 ℝ 4 4 4)
    (h3 : T 3 = Matrix.diagonal ![1, 1, 1, 0])
    (hd : ∀ z : Fin 3 → ℝ, leafMatrix T ![z 0, z 1, z 2, 0] 3 3 = 0)
    (hb : ∀ z : Fin 3 → ℝ, (fun i : Fin 3 => leafMatrix T ![z 0, z 1, z 2, 0] i.castSucc 3) =
      ![z 0, z 1, 0])
    (hc : ∀ z : Fin 3 → ℝ, (fun j : Fin 3 => leafMatrix T ![z 0, z 1, z 2, 0] 3 j.castSucc) =
      ![-z 1, z 0, 0])
    (hcAb : ∀ z : Fin 3 → ℝ,
      let M := leafMatrix T ![z 0, z 1, z 2, 0]
      (fun j : Fin 3 => M 3 j.castSucc) ⬝ᵥ
        ((M.submatrix Fin.castSucc Fin.castSucc) *ᵥ (fun i : Fin 3 => M i.castSucc 3)) = 0) :
    ConeRankThreeOutcome T := by
  have heval (u v w : ℝ) :
      (-v) * ((u * T 0 0 0 + v * T 1 0 0 + w * T 2 0 0) * u +
              (u * T 0 0 1 + v * T 1 0 1 + w * T 2 0 1) * v) +
      u * ((u * T 0 1 0 + v * T 1 1 0 + w * T 2 1 0) * u +
           (u * T 0 1 1 + v * T 1 1 1 + w * T 2 1 1) * v) = 0 := by
    have h := hcAb ![u, v, w]; dsimp only at h
    rw [hb ![u, v, w], hc ![u, v, w]] at h
    simp [dotProduct, Matrix.mulVec, Fin.sum_univ_three, leafMatrix, Fin.sum_univ_four] at h
    linear_combination h
  have h100 := heval 1 0 0; have h010 := heval 0 1 0
  have h110 := heval 1 1 0; have h1m10 := heval 1 (-1) 0
  have h101 := heval 1 0 1; have h011 := heval 0 1 1; have h111 := heval 1 1 1
  have e1 : T 0 1 0 = 0 := by linarith
  have e2 : T 1 0 1 = 0 := by linarith
  have e3 : T 2 1 0 = 0 := by linarith
  have e4 : T 2 0 1 = 0 := by linarith
  have e5 : T 0 0 0 = T 0 1 1 + T 1 1 0 := by linarith
  have e6 : T 0 0 1 = T 1 1 1 - T 1 0 0 := by linarith
  have e7 : T 2 0 0 = T 2 1 1 := by linarith
  let M₁ : Matrix (Fin 3) (Fin 3) ℝ :=
    !![T 0 2 0, (T 1 2 0 + T 0 2 1) / 2, T 2 2 0 / 2;
       (T 1 2 0 + T 0 2 1) / 2, T 1 2 1, T 2 2 1 / 2;
       T 2 2 0 / 2, T 2 2 1 / 2, 0]
  let M₂ : Matrix (Fin 3) (Fin 3) ℝ :=
    !![-T 0 1 2, (T 0 0 2 - T 1 1 2) / 2, -T 2 1 2 / 2;
       (T 0 0 2 - T 1 1 2) / 2, T 1 0 2, T 2 0 2 / 2;
       -T 2 1 2 / 2, T 2 0 2 / 2, 0]
  have hM₁_sym : M₁.IsSymm := by ext i j; fin_cases i <;> fin_cases j <;> simp [M₁]
  have hM₂_sym : M₂.IsSymm := by ext i j; fin_cases i <;> fin_cases j <;> simp [M₂]
  have hdet (u v w s : ℝ) : (leafMatrix T ![u, v, w, s]).det =
      (![u, v, w] ⬝ᵥ (M₁ *ᵥ ![u, v, w])) * (![u, v, w] ⬝ᵥ (M₂ *ᵥ ![u, v, w])) := by
    have hbd (i : Fin 3) : u * T 0 i.castSucc 3 + v * T 1 i.castSucc 3 + w * T 2 i.castSucc 3 =
        (![u, v, 0] : Fin 3 → ℝ) i := by
      have := congrFun (hb ![u, v, w]) i; simpa [leafMatrix, Fin.sum_univ_four] using this
    have hcd (j : Fin 3) : u * T 0 3 j.castSucc + v * T 1 3 j.castSucc + w * T 2 3 j.castSucc =
        (![-v, u, 0] : Fin 3 → ℝ) j := by
      have := congrFun (hc ![u, v, w]) j; simpa [leafMatrix, Fin.sum_univ_four] using this
    have h33 : u * T 0 3 3 + v * T 1 3 3 + w * T 2 3 3 = 0 := by
      simpa [leafMatrix, Fin.sum_univ_four] using hd ![u, v, w]
    let H := (T 0 1 1 + T 1 1 0) * u + T 1 1 1 * v + T 2 1 1 * w
    let r1 := T 1 1 1 - T 1 0 0; let r2 := -T 1 1 0
    have hmat : leafMatrix T ![u, v, w, s] =
        !![s + H - r1 * v, r1 * u, u * T 0 0 2 + v * T 1 0 2 + w * T 2 0 2, u;
           -r2 * v, s + H + r2 * u, u * T 0 1 2 + v * T 1 1 2 + w * T 2 1 2, v;
           u * T 0 2 0 + v * T 1 2 0 + w * T 2 2 0,
           u * T 0 2 1 + v * T 1 2 1 + w * T 2 2 1,
           s + (u * T 0 2 2 + v * T 1 2 2 + w * T 2 2 2), 0;
           -v, u, 0, 0] := by
      ext i j; fin_cases i <;> fin_cases j <;>
        simp [H, r1, r2, leafMatrix, h3, Fin.sum_univ_four, e1, e2, e3, e4, e5, e6, e7,
          show u * T 0 0 3 + v * T 1 0 3 + w * T 2 0 3 = u from hbd 0,
          show u * T 0 1 3 + v * T 1 1 3 + w * T 2 1 3 = v from hbd 1,
          show u * T 0 2 3 + v * T 1 2 3 + w * T 2 2 3 = 0 from hbd 2,
          show u * T 0 3 0 + v * T 1 3 0 + w * T 2 3 0 = -v from hcd 0,
          show u * T 0 3 1 + v * T 1 3 1 + w * T 2 3 1 = u from hcd 1,
          show u * T 0 3 2 + v * T 1 3 2 + w * T 2 3 2 = 0 from hcd 2, h33] <;> ring
    rw [hmat, det_case22_identity]
    simp [M₁, M₂, dotProduct, Matrix.mulVec, Fin.sum_univ_three]; ring
  by_cases h1p : ∀ z : Fin 3 → ℝ, 0 ≤ z ⬝ᵥ (M₁ *ᵥ z)
  · exact Or.inr (Or.inl ⟨M₂, M₁, hM₁_sym, psd_zeroCorner3_rank_le_two M₁ hM₁_sym rfl h1p, h1p,
      fun u v w s => by rw [hdet, mul_comm]⟩)
  by_cases h1n : ∀ z : Fin 3 → ℝ, z ⬝ᵥ (M₁ *ᵥ z) ≤ 0
  · have hnp : ∀ z : Fin 3 → ℝ, 0 ≤ z ⬝ᵥ ((-M₁) *ᵥ z) := fun z => by
      simp [Matrix.neg_mulVec, dotProduct_neg]; exact h1n z
    exact Or.inr (Or.inl ⟨-M₂, -M₁, hM₁_sym.neg,
      psd_zeroCorner3_rank_le_two (-M₁) hM₁_sym.neg (by simp [M₁]) hnp, hnp,
      fun u v w s => by rw [hdet]; simp [Matrix.neg_mulVec, dotProduct_neg]; ring⟩)
  by_cases h2p : ∀ z : Fin 3 → ℝ, 0 ≤ z ⬝ᵥ (M₂ *ᵥ z)
  · exact Or.inr (Or.inl ⟨M₁, M₂, hM₂_sym, psd_zeroCorner3_rank_le_two M₂ hM₂_sym rfl h2p, h2p, hdet⟩)
  by_cases h2n : ∀ z : Fin 3 → ℝ, z ⬝ᵥ (M₂ *ᵥ z) ≤ 0
  · have hnp : ∀ z : Fin 3 → ℝ, 0 ≤ z ⬝ᵥ ((-M₂) *ᵥ z) := fun z => by
      simp [Matrix.neg_mulVec, dotProduct_neg]; exact h2n z
    exact Or.inr (Or.inl ⟨-M₁, -M₂, hM₂_sym.neg,
      psd_zeroCorner3_rank_le_two (-M₂) hM₂_sym.neg (by simp [M₂]) hnp, hnp,
      fun u v w s => by rw [hdet]; simp [Matrix.neg_mulVec, dotProduct_neg]; ring⟩)
  push Not at h1p h1n h2p h2n
  obtain ⟨y₁, hy₁⟩ := h1p; obtain ⟨x₁, hx₁⟩ := h1n
  obtain ⟨y₂, hy₂⟩ := h2p; obtain ⟨x₂, hx₂⟩ := h2n
  let Q₁ := blockDiag31 M₁ 0; let Q₂ := blockDiag31 M₂ 0
  have hQeval (M : Matrix (Fin 3) (Fin 3) ℝ) (c : Fin 4 → ℝ) :
      quadEval (blockDiag31 M 0) c = ![c 0, c 1, c 2] ⬝ᵥ (M *ᵥ ![c 0, c 1, c 2]) := by
    simp [quadEval, blockDiag31, dotProduct, Matrix.mulVec, Fin.sum_univ_four, Fin.sum_univ_three]
  have hdet4 (c : Fin 4 → ℝ) : (∑ k, c k • T k).det = quadEval Q₁ c * quadEval Q₂ c := by
    have hc4 : c = ![c 0, c 1, c 2, c 3] := by ext i; fin_cases i <;> rfl
    rw [hQeval, hQeval, ← hdet (c 0) (c 1) (c 2) (c 3), ← hc4]; rfl
  by_cases hprop : ∃ α : ℝ, ∀ c : Fin 4 → ℝ, quadEval Q₂ c = α * quadEval Q₁ c
  · obtain ⟨α, hα⟩ := hprop
    refine Or.inr (Or.inr ⟨α, M₁, fun u v w s => ?_⟩)
    have h1 := hdet4 ![u, v, w, s]; rw [hα] at h1
    have hq1 : quadEval Q₁ ![u, v, w, s] = ![u, v, w] ⬝ᵥ (M₁ *ᵥ ![u, v, w]) := by
      simpa [Q₁] using hQeval M₁ ![u, v, w, s]
    rw [hq1] at h1; change (leafMatrix T ![u, v, w, s]).det = _ at h1; rw [h1]; ring
  by_cases hcf : ∃ ℓ m₁ m₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ,
      (∀ c, quadEval Q₁ c = ℓ c * m₁ c) ∧ (∀ c, quadEval Q₂ c = ℓ c * m₂ c)
  · left; obtain ⟨ℓ, m₁, m₂, h1, _⟩ := hcf
    apply singularPlane_linearFactor_hasRankLe_eight_of_plane_bound
      singularThreeSpace_hasRankLe_eight_unconditional T ℓ
    intro c hc0; rw [hdet4, h1, hc0, zero_mul, zero_mul]
  left
  have hvec3 (z : Fin 3 → ℝ) : ![z 0, z 1, z 2] = z := by ext i; fin_cases i <;> rfl
  exact factorLemma_two_indefinite_quadrics_hasRankLe_eight T Q₁ Q₂ hdet4
    ⟨⟨![x₁ 0, x₁ 1, x₁ 2, 0], by dsimp [Q₁]; rw [hQeval]; simpa [hvec3] using hx₁⟩,
     ⟨![y₁ 0, y₁ 1, y₁ 2, 0], by dsimp [Q₁]; rw [hQeval]; simpa [hvec3] using hy₁⟩⟩
    ⟨⟨![x₂ 0, x₂ 1, x₂ 2, 0], by dsimp [Q₂]; rw [hQeval]; simpa [hvec3] using hx₂⟩,
     ⟨![y₂ 0, y₂ 1, y₂ 2, 0], by dsimp [Q₂]; rw [hQeval]; simpa [hvec3] using hy₂⟩⟩
    (fun α hα => hprop ⟨α, hα⟩) (fun ℓ m₁ m₂ h1 h2 => hcf ⟨ℓ, m₁, m₂, h1, h2⟩)

private theorem pull_rankThree_outcome (S S' : Tensor3 ℝ 4 4 4)
    (W : Matrix (Fin 3) (Fin 3) ℝ) (sc : ℝ) (hW : W.det ≠ 0) (hsc : sc ≠ 0)
    (hback : HasRankLe S' 8 → HasRankLe S 8)
    (hdet' : ∀ z : Fin 3 → ℝ, ∀ s : ℝ, (leafMatrix S' ![z 0, z 1, z 2, s]).det =
      sc * (leafMatrix S ![(W *ᵥ z) 0, (W *ᵥ z) 1, (W *ᵥ z) 2, s]).det)
    (h : ConeRankThreeOutcome S') : ConeRankThreeOutcome S := by
  have hWu : IsUnit W.det := isUnit_iff_ne_zero.mpr hW
  have hcongr (M : Matrix (Fin 3) (Fin 3) ℝ) (z : Fin 3 → ℝ) :
      z ⬝ᵥ (((W⁻¹)ᵀ * M * W⁻¹) *ᵥ z) = (W⁻¹ *ᵥ z) ⬝ᵥ (M *ᵥ (W⁻¹ *ᵥ z)) := by
    rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
      Matrix.vecMul_transpose, Matrix.mulVec_mulVec]
  rcases h with h8 | ⟨Q, Φ, hsym, hr, hpsd, hf⟩ | ⟨c, Q, hf⟩
  · exact Or.inl (hback h8)
  · refine Or.inr (Or.inl ⟨sc⁻¹ • ((W⁻¹)ᵀ * Q * W⁻¹), (W⁻¹)ᵀ * Φ * W⁻¹, ?_, ?_, ?_, ?_⟩)
    · change ((W⁻¹)ᵀ * Φ * W⁻¹)ᵀ = _; simp [Matrix.transpose_mul, hsym.eq, Matrix.mul_assoc]
    · exact ((Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)).trans hr
    · intro z; rw [hcongr]; exact hpsd _
    · intro x₀ x₁ x₂ s
      let z : Fin 3 → ℝ := ![x₀, x₁, x₂]
      have hWz : W *ᵥ (W⁻¹ *ᵥ z) = z := by
        rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv W hWu, Matrix.one_mulVec]
      have hd1 := hdet' (W⁻¹ *ᵥ z) s; rw [hWz] at hd1
      have hd2 := hf ((W⁻¹ *ᵥ z) 0) ((W⁻¹ *ᵥ z) 1) ((W⁻¹ *ᵥ z) 2) s
      have hvec : ![(W⁻¹ *ᵥ z) 0, (W⁻¹ *ᵥ z) 1, (W⁻¹ *ᵥ z) 2] = W⁻¹ *ᵥ z := by
        ext i; fin_cases i <;> rfl
      rw [hvec] at hd2
      have h0 : sc * (leafMatrix S ![x₀, x₁, x₂, s]).det =
          ((W⁻¹ *ᵥ z) ⬝ᵥ (Q *ᵥ (W⁻¹ *ᵥ z))) * ((W⁻¹ *ᵥ z) ⬝ᵥ (Φ *ᵥ (W⁻¹ *ᵥ z))) := by
        simpa [z] using hd1.symm.trans hd2
      change (leafMatrix S ![x₀, x₁, x₂, s]).det = (z ⬝ᵥ _) * (z ⬝ᵥ _)
      rw [Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul, hcongr, hcongr]
      field_simp [hsc]; linear_combination h0
  · refine Or.inr (Or.inr ⟨sc⁻¹ * c, (W⁻¹)ᵀ * Q * W⁻¹, fun x₀ x₁ x₂ s => ?_⟩)
    let z : Fin 3 → ℝ := ![x₀, x₁, x₂]
    have hWz : W *ᵥ (W⁻¹ *ᵥ z) = z := by
      rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv W hWu, Matrix.one_mulVec]
    have hd1 := hdet' (W⁻¹ *ᵥ z) s; rw [hWz] at hd1
    have hd2 := hf ((W⁻¹ *ᵥ z) 0) ((W⁻¹ *ᵥ z) 1) ((W⁻¹ *ᵥ z) 2) s
    have hvec : ![(W⁻¹ *ᵥ z) 0, (W⁻¹ *ᵥ z) 1, (W⁻¹ *ᵥ z) 2] = W⁻¹ *ᵥ z := by
      ext i; fin_cases i <;> rfl
    rw [hvec] at hd2
    have h0 : sc * (leafMatrix S ![x₀, x₁, x₂, s]).det =
        c * ((W⁻¹ *ᵥ z) ⬝ᵥ (Q *ᵥ (W⁻¹ *ᵥ z))) ^ 2 := by simpa [z] using hd1.symm.trans hd2
    change (leafMatrix S ![x₀, x₁, x₂, s]).det = sc⁻¹ * c * (z ⬝ᵥ _) ^ 2
    rw [hcongr]; field_simp [hsc]; linear_combination h0

private theorem cone_rankThree_normalized_dichotomy (T : Tensor3 ℝ 4 4 4)
    (h3 : T 3 = Matrix.diagonal ![1, 1, 1, 0])
    (hcone : ∀ x₀ x₁ x₂ s : ℝ,
      (leafMatrix T ![x₀, x₁, x₂, s]).det = (leafMatrix T ![x₀, x₁, x₂, 0]).det) :
    ConeRankThreeOutcome T := by
  have hid := cone_rankThree_vertex_normalized_identities T h3 hcone
  let B : Matrix (Fin 3) (Fin 3) ℝ := fun i k => T k.castSucc i.castSucc 3
  let C : Matrix (Fin 3) (Fin 3) ℝ := fun j k => T k.castSucc 3 j.castSucc
  have hB_vec (z : Fin 3 → ℝ) :
      (fun i : Fin 3 => leafMatrix T ![z 0, z 1, z 2, 0] i.castSucc 3) = B *ᵥ z := by
    ext i; simp [B, leafMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]; ring
  have hC_vec (z : Fin 3 → ℝ) :
      (fun j : Fin 3 => leafMatrix T ![z 0, z 1, z 2, 0] 3 j.castSucc) = C *ᵥ z := by
    ext j; simp [C, leafMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]; ring
  have hCB_skew : (Cᵀ * B)ᵀ = -(Cᵀ * B) := by
    have hq (z : Fin 3 → ℝ) : z ⬝ᵥ ((Cᵀ * B) *ᵥ z) = 0 := by
      rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose,
        ← hB_vec, ← hC_vec]; exact (hid z).2.1
    ext i j
    have hij := hq (Pi.single i 1 + Pi.single j 1)
    have hi := hq (Pi.single i 1); have hj := hq (Pi.single j 1)
    simp [Matrix.mulVec_add, dotProduct_add, add_dotProduct,
      Matrix.mulVec_single, single_dotProduct] at hij hi hj
    simp only [Matrix.transpose_apply, Matrix.neg_apply]; linarith
  have hdet0 : B.det = 0 ∨ C.det = 0 := by
    have h1 : (Cᵀ * B).det = 0 := by
      have h := congrArg Matrix.det hCB_skew
      rw [Matrix.det_transpose, Matrix.det_neg, Fintype.card_fin] at h
      have hm1 : (-1 : ℝ) ^ 3 = -1 := by norm_num
      rw [hm1] at h; linarith
    rw [Matrix.det_mul, Matrix.det_transpose] at h1; exact (mul_eq_zero.mp h1).symm
  suffices hmain : ∀ (S : Tensor3 ℝ 4 4 4), S 3 = Matrix.diagonal ![1, 1, 1, 0] →
      (∀ x₀ x₁ x₂ s : ℝ, (leafMatrix S ![x₀, x₁, x₂, s]).det =
        (leafMatrix S ![x₀, x₁, x₂, 0]).det) →
      Matrix.det (fun i k : Fin 3 => S k.castSucc i.castSucc 3) = 0 →
      ConeRankThreeOutcome S by
    rcases hdet0 with hB0 | hC0
    · exact hmain T h3 hcone hB0
    · let Tt : Tensor3 ℝ 4 4 4 := fun k => (T k)ᵀ
      have hTt_leaf (x : Fin 4 → ℝ) : leafMatrix Tt x = (leafMatrix T x)ᵀ := by
        simp [Tt, leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]
      rcases hmain Tt (by rw [show Tt 3 = (T 3)ᵀ from rfl, h3]; exact Matrix.diagonal_transpose _)
        (fun x₀ x₁ x₂ s => by rw [hTt_leaf, hTt_leaf, Matrix.det_transpose, Matrix.det_transpose]; exact hcone x₀ x₁ x₂ s)
        hC0 with h8 | ⟨Q, Φ, hsym, hr, hpsd, hf⟩ | ⟨c, Q, hf⟩
      · exact Or.inl (by simpa [Tt] using hasRankLe_transpose h8)
      · exact Or.inr (Or.inl ⟨Q, Φ, hsym, hr, hpsd, fun x₀ x₁ x₂ s => by
          simpa [hTt_leaf, Matrix.det_transpose] using hf x₀ x₁ x₂ s⟩)
      · exact Or.inr (Or.inr ⟨c, Q, fun x₀ x₁ x₂ s => by
          simpa [hTt_leaf, Matrix.det_transpose] using hf x₀ x₁ x₂ s⟩)
  intro S hS3 hScone hSB0
  have hSid := cone_rankThree_vertex_normalized_identities S hS3 hScone
  let BS : Matrix (Fin 3) (Fin 3) ℝ := fun i k => S k.castSucc i.castSucc 3
  have hBS_lt : BS.rank < 3 := by
    have hle : BS.rank ≤ 3 := by simpa using BS.rank_le_card_height
    by_contra hge
    obtain ⟨L, R, _, _, hLR⟩ := matrix_rank_normal_form BS 3 (by omega)
    have hd1 : (L * BS * R).det = 1 := by
      rw [hLR, Matrix.det_diagonal]; simp
    rw [Matrix.det_mul, Matrix.det_mul, hSB0] at hd1; norm_num at hd1
  by_cases hB1 : BS.rank ≤ 1
  · left
    apply rank_le_eight_of_modeB_combination_of_bound maxrank_real_443_eq_seven.1 S (Pi.single 3 1)
      (by intro h; simpa using congrFun h 3)
    have hsum : (∑ k, (Pi.single 3 (1 : ℝ) : Fin 4 → ℝ) k • modeB S k) = modeB S 3 := by simp
    rw [hsum]
    have hS33 (k : Fin 3) : S k.castSucc 3 3 = 0 := by
      have := (hSid (Pi.single k 1)).1; fin_cases k <;> simpa [leafMatrix, Fin.sum_univ_four] using this
    have hs0 : S 0 3 3 = 0 := hS33 0; have hs1 : S 1 3 3 = 0 := hS33 1
    have hs2 : S 2 3 3 = 0 := hS33 2
    let E : Matrix (Fin 4) (Fin 3) ℝ := !![1, 0, 0; 0, 1, 0; 0, 0, 1; 0, 0, 0]
    let F : Matrix (Fin 3) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0]
    have hfac : modeB S 3 = E * BS * F := by
      ext i k
      simp only [Matrix.mul_apply, Fin.sum_univ_three]
      fin_cases i <;> fin_cases k <;> simp [modeB, E, F, BS, hS3, hs0, hs1, hs2]
    rw [hfac]; exact ((Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)).trans hB1
  obtain ⟨P, U, hPdet, hUdet, hPBU⟩ := matrix_rank_normal_form BS 2 (by omega)
  have hPu : IsUnit P.det := isUnit_iff_ne_zero.mpr hPdet
  let L : Matrix (Fin 4) (Fin 4) ℝ := blockDiag31 P 1
  let R : Matrix (Fin 4) (Fin 4) ℝ := blockDiag31 P⁻¹ 1
  have hLdet : L.det ≠ 0 := by rw [blockDiag31_det]; simpa using hPdet
  have hRdet : R.det ≠ 0 := by rw [blockDiag31_det]; simpa using det_inv_ne_zero P hPdet
  have hLR_det : L.det * R.det = 1 := by
    rw [← Matrix.det_mul, show L * R = 1 from by
      rw [show L * R = blockDiag31 (P * P⁻¹) (1 * 1) from blockDiag31_mul P P⁻¹ 1 1,
        Matrix.mul_nonsing_inv P hPu, one_mul]
      ext i j; fin_cases i <;> fin_cases j <;> simp [blockDiag31], Matrix.det_one]
  let S₁ : Tensor3 ℝ 4 4 4 := fun k => L * S k * R
  let S₂ : Tensor3 ℝ 4 4 4 := sliceTransform3 S₁ U
  have hS₂_lin (z : Fin 3 → ℝ) (s : ℝ) :
      leafMatrix S₂ ![z 0, z 1, z 2, s] =
        L * leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, s] * R := by
    rw [sliceTransform3_leafMatrix]
    simp [S₁, leafMatrix, Matrix.mul_sum, Matrix.sum_mul]
  have hS₂_det (z : Fin 3 → ℝ) (s : ℝ) :
      (leafMatrix S₂ ![z 0, z 1, z 2, s]).det =
        (leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, s]).det := by
    rw [hS₂_lin, Matrix.det_mul, Matrix.det_mul]
    calc L.det * (leafMatrix S _).det * R.det = (L.det * R.det) * (leafMatrix S _).det := by ring
      _ = _ := by rw [hLR_det, one_mul]
  have hS₂_3 : S₂ 3 = Matrix.diagonal ![1, 1, 1, 0] := by
    have hL3R : L * Matrix.diagonal ![1, 1, 1, 0] * R = Matrix.diagonal ![1, 1, 1, 0] := by
      have h1 : L * Matrix.diagonal ![1, 1, 1, 0] = blockDiag31 P 0 := by
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [L, blockDiag31, Matrix.mul_apply, Fin.sum_univ_four]
      rw [h1, show R = blockDiag31 P⁻¹ 1 from rfl, blockDiag31_mul,
        Matrix.mul_nonsing_inv P hPu, zero_mul]
      ext i j; fin_cases i <;> fin_cases j <;> simp [blockDiag31]
    simp [S₂, sliceTransform3, blockDiag31, S₁, hS3, hL3R, Fin.sum_univ_four]
  have hS₂_cone (x₀ x₁ x₂ s : ℝ) :
      (leafMatrix S₂ ![x₀, x₁, x₂, s]).det = (leafMatrix S₂ ![x₀, x₁, x₂, 0]).det := by
    have h1 := hS₂_det ![x₀, x₁, x₂] s; have h2 := hS₂_det ![x₀, x₁, x₂] 0
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h1 h2
    rw [h1, h2]; exact hScone _ _ _ s
  have hS₂_id := cone_rankThree_vertex_normalized_identities S₂ hS₂_3 hS₂_cone
  have hS₂_b (z : Fin 3 → ℝ) :
      (fun i : Fin 3 => leafMatrix S₂ ![z 0, z 1, z 2, 0] i.castSucc 3) = ![z 0, z 1, 0] := by
    have hPBU' : (P * BS * U) *ᵥ z = ![z 0, z 1, 0] := by
      rw [hPBU]; ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    have hMcol (i : Fin 3) : leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, 0] i.castSucc 3 =
        (BS *ᵥ (U *ᵥ z)) i := by
      simp [BS, leafMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]; ring
    ext i; have hi := congrFun hPBU' i
    rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec] at hi
    rw [hS₂_lin]
    have hLRi : (L * leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, 0] * R) i.castSucc 3 =
        (P *ᵥ (BS *ᵥ (U *ᵥ z))) i := by
      rw [Matrix.mul_apply]; simp only [Matrix.mul_apply, Fin.sum_univ_four]
      have hm0 : leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, 0] 0 3 = (BS *ᵥ (U *ᵥ z)) 0 := hMcol 0
      have hm1 : leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, 0] 1 3 = (BS *ᵥ (U *ᵥ z)) 1 := hMcol 1
      have hm2 : leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, 0] 2 3 = (BS *ᵥ (U *ᵥ z)) 2 := hMcol 2
      fin_cases i <;>
        (simp only [L, R, blockDiag31, Fin.castSucc_mk,
          Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
          mul_zero, mul_one, add_zero, zero_add];
         rw [hm0, hm1, hm2]; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three])
    rw [hLRi, hi]
  have hS₂_c01 : ∃ a : ℝ, ∀ z : Fin 3 → ℝ,
      leafMatrix S₂ ![z 0, z 1, z 2, 0] 3 0 = -a * z 1 ∧
      leafMatrix S₂ ![z 0, z 1, z 2, 0] 3 1 = a * z 0 := by
    have hcb (u v w : ℝ) :
        leafMatrix S₂ ![u, v, w, 0] 3 0 * u + leafMatrix S₂ ![u, v, w, 0] 3 1 * v = 0 := by
      have := (hS₂_id ![u, v, w]).2.1; rw [hS₂_b ![u, v, w]] at this
      simpa [dotProduct, Fin.sum_univ_three] using this
    have h100 := hcb 1 0 0; have h010 := hcb 0 1 0
    have h110 := hcb 1 1 0; have h101 := hcb 1 0 1; have h011 := hcb 0 1 1
    simp [leafMatrix, Fin.sum_univ_four] at h100 h010 h110 h101 h011
    refine ⟨S₂ 0 3 1, fun z => ⟨?_, ?_⟩⟩
    · simp only [leafMatrix, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_four,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, zero_mul, add_zero]
      linear_combination z 0 * h100 + z 1 * (h110 - h100 - h010) + z 2 * (h101 - h100)
    · simp only [leafMatrix, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_four,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, zero_mul, add_zero]
      linear_combination z 1 * h010 + z 2 * (h011 - h010)
  obtain ⟨a, ha⟩ := hS₂_c01
  by_cases ha0 : a = 0
  · left
    apply tensor_lr_equiv S L R hLdet hRdet; apply sliceTransform3_hasRankLe_back S₁ U hUdet
    apply rank_le_eight_of_modeA_combination_of_bound maxrank_real_443_eq_seven.1 S₂ (Pi.single 3 1)
      (by intro h; simpa using congrFun h 3)
    have hsum : (∑ k, (Pi.single 3 (1 : ℝ) : Fin 4 → ℝ) k • modeA S₂ k) = modeA S₂ 3 := by simp
    rw [hsum]
    have hrow3 (k : Fin 3) : S₂ k.castSucc 3 0 = 0 ∧ S₂ k.castSucc 3 1 = 0 ∧ S₂ k.castSucc 3 3 = 0 := by
      have h1 := ha (Pi.single k 1); have h2 := (hS₂_id (Pi.single k 1)).1; rw [ha0] at h1
      fin_cases k <;> simp [leafMatrix, Fin.sum_univ_four] at h1 h2 ⊢ <;> exact ⟨h1.1, h1.2, h2⟩
    have hr0 := hrow3 0; have hr1 := hrow3 1; have hr2 := hrow3 2
    change S₂ 0 3 0 = 0 ∧ S₂ 0 3 1 = 0 ∧ S₂ 0 3 3 = 0 at hr0
    change S₂ 1 3 0 = 0 ∧ S₂ 1 3 1 = 0 ∧ S₂ 1 3 3 = 0 at hr1
    change S₂ 2 3 0 = 0 ∧ S₂ 2 3 1 = 0 ∧ S₂ 2 3 3 = 0 at hr2
    have hfac : modeA S₂ 3 = vecMulVec (Pi.single 2 1) (fun k => S₂ k 3 2) := by
      ext j k; fin_cases j <;> fin_cases k <;>
        simp [modeA, vecMulVec, hS₂_3, hr0.1, hr0.2.1, hr0.2.2,
          hr1.1, hr1.2.1, hr1.2.2, hr2.1, hr2.2.1, hr2.2.2]
    rw [hfac]; exact Matrix.rank_vecMulVec_le _ _
  let Dsc : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![1, 1, 1, a⁻¹]
  have hDsc_det : Dsc.det = a⁻¹ := by rw [Matrix.det_diagonal, Fin.prod_univ_four]; simp
  have hDsc_ne : Dsc.det ≠ 0 := by rw [hDsc_det]; exact inv_ne_zero ha0
  let S₃ : Tensor3 ℝ 4 4 4 := fun k => Dsc * S₂ k * 1
  have hS₃_lin (z : Fin 3 → ℝ) (s : ℝ) :
      leafMatrix S₃ ![z 0, z 1, z 2, s] = Dsc * leafMatrix S₂ ![z 0, z 1, z 2, s] := by
    simp [S₃, leafMatrix, Matrix.mul_sum]
  have hS₃_det (z : Fin 3 → ℝ) (s : ℝ) :
      (leafMatrix S₃ ![z 0, z 1, z 2, s]).det =
        a⁻¹ * (leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, s]).det := by
    rw [hS₃_lin, Matrix.det_mul, hDsc_det, hS₂_det]
  have hS₃_3 : S₃ 3 = Matrix.diagonal ![1, 1, 1, 0] := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [S₃, Dsc, hS₂_3, Matrix.mul_apply, Fin.sum_univ_four]
  have hS₃_b (z : Fin 3 → ℝ) :
      (fun i : Fin 3 => leafMatrix S₃ ![z 0, z 1, z 2, 0] i.castSucc 3) = ![z 0, z 1, 0] := by
    ext i; have hi := congrFun (hS₂_b z) i; rw [hS₃_lin]
    fin_cases i <;> simpa [Dsc, Matrix.mul_apply, Fin.sum_univ_four] using hi
  have hS₃_c01 (z : Fin 3 → ℝ) :
      leafMatrix S₃ ![z 0, z 1, z 2, 0] 3 0 = -z 1 ∧
      leafMatrix S₃ ![z 0, z 1, z 2, 0] 3 1 = z 0 := by
    obtain ⟨h1, h2⟩ := ha z; rw [hS₃_lin]
    constructor
    · simp only [Dsc, Matrix.mul_apply, Fin.sum_univ_four, Matrix.diagonal_apply]
      norm_num; rw [h1]; field_simp [ha0]
    · simp only [Dsc, Matrix.mul_apply, Fin.sum_univ_four, Matrix.diagonal_apply]
      norm_num; rw [h2]; field_simp [ha0]
  have hS₃_back : HasRankLe S₃ 8 → HasRankLe S 8 := fun h =>
    tensor_lr_equiv S L R hLdet hRdet (sliceTransform3_hasRankLe_back S₁ U hUdet
      (tensor_lr_equiv S₂ Dsc 1 hDsc_ne (by simp) h))
  let α := S₃ 0 3 2; let β := S₃ 1 3 2; let γ := S₃ 2 3 2
  by_cases hγ : γ ≠ 0
  · let V : Matrix (Fin 3) (Fin 3) ℝ := !![1, 0, 0; 0, 1, 0; -α / γ, -β / γ, 1 / γ]
    have hVdet : V.det ≠ 0 := by rw [Matrix.det_fin_three]; simp [V]; exact hγ
    let S₄ : Tensor3 ℝ 4 4 4 := sliceTransform3 S₃ V
    have hS₄_3 : S₄ 3 = Matrix.diagonal ![1, 1, 1, 0] := by
      simp [S₄, sliceTransform3, blockDiag31, hS₃_3, Fin.sum_univ_four]
    have hS₄_det (z : Fin 3 → ℝ) (s : ℝ) :
        (leafMatrix S₄ ![z 0, z 1, z 2, s]).det =
          a⁻¹ * (leafMatrix S ![((U * V) *ᵥ z) 0, ((U * V) *ᵥ z) 1, ((U * V) *ᵥ z) 2, s]).det := by
      rw [sliceTransform3_leafMatrix, hS₃_det, Matrix.mulVec_mulVec]
    have hS₄_cone (x₀ x₁ x₂ s : ℝ) :
        (leafMatrix S₄ ![x₀, x₁, x₂, s]).det = (leafMatrix S₄ ![x₀, x₁, x₂, 0]).det := by
      have h1 := hS₄_det ![x₀, x₁, x₂] s; have h2 := hS₄_det ![x₀, x₁, x₂] 0
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h1 h2
      rw [h1, h2, hScone]
    have hS₄_id := cone_rankThree_vertex_normalized_identities S₄ hS₄_3 hS₄_cone
    apply pull_rankThree_outcome S S₄ (U * V) a⁻¹ (by rw [Matrix.det_mul]; exact mul_ne_zero hUdet hVdet)
      (inv_ne_zero ha0) (fun h => hS₃_back (sliceTransform3_hasRankLe_back S₃ V hVdet h)) hS₄_det
    exact rankThree_case23_dichotomy S₄ hS₄_3 (fun z => (hS₄_id z).1)
      (fun z => by
        rw [sliceTransform3_leafMatrix, hS₃_b]
        ext i; fin_cases i <;> simp [V, Matrix.mulVec, dotProduct, Fin.sum_univ_three])
      (fun z => by
        rw [sliceTransform3_leafMatrix]
        ext j; fin_cases j
        · exact (hS₃_c01 (V *ᵥ z)).1.trans (by simp [V, Matrix.mulVec, dotProduct, Fin.sum_univ_three])
        · exact (hS₃_c01 (V *ᵥ z)).2.trans (by simp [V, Matrix.mulVec, dotProduct, Fin.sum_univ_three])
        · have hγ' : S₃ 2 3 2 ≠ 0 := hγ
          simp [leafMatrix, V, α, β, γ, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
            Fin.sum_univ_three]; field_simp [hγ']; ring)
      (fun z => (hS₄_id z).2.2)
  · push Not at hγ
    let Qm : Matrix (Fin 3) (Fin 3) ℝ := !![1, 0, -β; 0, 1, α; 0, 0, 1]
    let Qmi : Matrix (Fin 3) (Fin 3) ℝ := !![1, 0, β; 0, 1, -α; 0, 0, 1]
    let LQ := blockDiag31 Qm 1; let RQ := blockDiag31 Qmi 1
    have hLQdet : LQ.det = 1 := by rw [blockDiag31_det, Matrix.det_fin_three]; norm_num [Qm]
    have hRQdet : RQ.det = 1 := by rw [blockDiag31_det, Matrix.det_fin_three]; norm_num [Qmi]
    let S₄ : Tensor3 ℝ 4 4 4 := fun k => LQ * S₃ k * RQ
    have hS₄_lin (z : Fin 3 → ℝ) (s : ℝ) :
        leafMatrix S₄ ![z 0, z 1, z 2, s] = LQ * leafMatrix S₃ ![z 0, z 1, z 2, s] * RQ := by
      simp [S₄, leafMatrix, Matrix.mul_sum, Matrix.sum_mul]
    have hS₄_3 : S₄ 3 = Matrix.diagonal ![1, 1, 1, 0] := by
      ext i j; simp only [S₄, Matrix.mul_apply, Fin.sum_univ_four]
      fin_cases i <;> fin_cases j <;> simp [LQ, RQ, blockDiag31, Qm, Qmi, hS₃_3]
    have hS₄_det (z : Fin 3 → ℝ) (s : ℝ) :
        (leafMatrix S₄ ![z 0, z 1, z 2, s]).det =
          a⁻¹ * (leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, s]).det := by
      rw [hS₄_lin, Matrix.det_mul, Matrix.det_mul, hLQdet, hRQdet, one_mul, mul_one, hS₃_det]
    have hS₄_cone (x₀ x₁ x₂ s : ℝ) :
        (leafMatrix S₄ ![x₀, x₁, x₂, s]).det = (leafMatrix S₄ ![x₀, x₁, x₂, 0]).det := by
      have h1 := hS₄_det ![x₀, x₁, x₂] s; have h2 := hS₄_det ![x₀, x₁, x₂] 0
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h1 h2
      rw [h1, h2, hScone]
    have hS₄_id := cone_rankThree_vertex_normalized_identities S₄ hS₄_3 hS₄_cone
    apply pull_rankThree_outcome S S₄ U a⁻¹ hUdet (inv_ne_zero ha0)
      (fun h => hS₃_back (tensor_lr_equiv S₃ LQ RQ (by rw [hLQdet]; exact one_ne_zero)
        (by rw [hRQdet]; exact one_ne_zero) h)) hS₄_det
    exact rankThree_case22_dichotomy S₄ hS₄_3 (fun z => (hS₄_id z).1)
      (fun z => by
        rw [hS₄_lin]
        have hb0 := congrFun (hS₃_b z) 0; have hb1 := congrFun (hS₃_b z) 1
        have hb2 := congrFun (hS₃_b z) 2
        change leafMatrix S₃ ![z 0, z 1, z 2, 0] 0 3 = z 0 at hb0
        change leafMatrix S₃ ![z 0, z 1, z 2, 0] 1 3 = z 1 at hb1
        change leafMatrix S₃ ![z 0, z 1, z 2, 0] 2 3 = 0 at hb2
        ext i; simp only [Matrix.mul_apply, Fin.sum_univ_four]
        fin_cases i <;> simp [LQ, RQ, blockDiag31, Qm, Qmi, hb0, hb1, hb2])
      (fun z => by
        rw [hS₄_lin]
        obtain ⟨hc0, hc1⟩ := hS₃_c01 z
        have hc2 : leafMatrix S₃ ![z 0, z 1, z 2, 0] 3 2 = α * z 0 + β * z 1 := by
          simp [leafMatrix, Fin.sum_univ_four, α, β, γ, hγ]; ring
        ext j; simp only [Matrix.mul_apply, Fin.sum_univ_four]
        fin_cases j
        · simp [LQ, RQ, blockDiag31, Qm, Qmi, hc0, hc1, hc2]
        · simp [LQ, RQ, blockDiag31, Qm, Qmi, hc0, hc1, hc2]
        · simp [LQ, RQ, blockDiag31, Qm, Qmi, hc0, hc1, hc2]; ring)
      (fun z => (hS₄_id z).2.2)

/-- **R60 Proposition C3 (basis-free rank-3 cone vertex dichotomy):**
Every quartic cone `T : Tensor3 ℝ 4 4 4` with rank-3 vertex `(T 3).rank = 3` either has
`HasRankLe T 8`, or factors as `q(x₀, x₁, x₂) · Φ(x₀, x₁, x₂)` with `Φ` symmetric PSD of
rank `≤ 2`, or has proportional-square determinant `c · q(x₀, x₁, x₂)²` (non-sign-changing). -/
theorem cone_rankThree_vertex_rankOne_or_factorization (T : Tensor3 ℝ 4 4 4)
    (hcone : ∀ x₀ x₁ x₂ s : ℝ,
      (leafMatrix T ![x₀, x₁, x₂, s]).det = (leafMatrix T ![x₀, x₁, x₂, 0]).det)
    (hvertex : (T 3).rank = 3) :
    HasRankLe T 8 ∨
    (∃ (Q Φ : Matrix (Fin 3) (Fin 3) ℝ), Φ.IsSymm ∧ Φ.rank ≤ 2 ∧
      (∀ z : Fin 3 → ℝ, 0 ≤ z ⬝ᵥ (Φ *ᵥ z)) ∧
      ∀ x₀ x₁ x₂ s : ℝ, (leafMatrix T ![x₀, x₁, x₂, s]).det =
        (![x₀, x₁, x₂] ⬝ᵥ (Q *ᵥ ![x₀, x₁, x₂])) * (![x₀, x₁, x₂] ⬝ᵥ (Φ *ᵥ ![x₀, x₁, x₂]))) ∨
    (∃ (c : ℝ) (Q : Matrix (Fin 3) (Fin 3) ℝ),
      ∀ x₀ x₁ x₂ s : ℝ, (leafMatrix T ![x₀, x₁, x₂, s]).det =
        c * (![x₀, x₁, x₂] ⬝ᵥ (Q *ᵥ ![x₀, x₁, x₂])) ^ 2) := by
  obtain ⟨L, R, hL, hR, hLR⟩ := matrix_rank_normal_form (T 3) 3 hvertex
  let S : Tensor3 ℝ 4 4 4 := fun k => L * T k * R
  have hS3 : S 3 = Matrix.diagonal ![1, 1, 1, 0] := by
    change L * T 3 * R = _; rw [hLR]; ext i j; fin_cases i <;> fin_cases j <;> simp
  have hSdet (x : Fin 4 → ℝ) : (leafMatrix S x).det = (L.det * R.det) * (leafMatrix T x).det := by
    have hlin : leafMatrix S x = L * leafMatrix T x * R := by
      simp [S, leafMatrix, Matrix.mul_sum, Matrix.sum_mul]
    rw [hlin, Matrix.det_mul, Matrix.det_mul]; ring
  exact pull_rankThree_outcome T S 1 (L.det * R.det) (by simp) (mul_ne_zero hL hR)
    (tensor_lr_equiv T L R hL hR) (fun z s => by simpa using hSdet ![z 0, z 1, z 2, s])
    (cone_rankThree_normalized_dichotomy S hS3 (fun x₀ x₁ x₂ s => by rw [hSdet, hSdet, hcone]))

/-- **R60 Proposition C3 (sign-changing branch):**
For a sign-changing quartic cone with rank-3 vertex, the proportional-square branch is ruled
out, leaving only `HasRankLe T 8` or an R3 factorization `det = q · Φ` with `Φ` PSD of rank
`≤ 2`. -/
theorem cone_rankThree_vertex_signChanging_rankOne_or_rankTwo_cofactor (T : Tensor3 ℝ 4 4 4)
    (hcone : ∀ x₀ x₁ x₂ s : ℝ,
      (leafMatrix T ![x₀, x₁, x₂, s]).det = (leafMatrix T ![x₀, x₁, x₂, 0]).det)
    (hvertex : (T 3).rank = 3)
    (hpos : ∃ x : Fin 4 → ℝ, 0 < (leafMatrix T x).det)
    (hneg : ∃ y : Fin 4 → ℝ, (leafMatrix T y).det < 0) :
    HasRankLe T 8 ∨
    (∃ (Q Φ : Matrix (Fin 3) (Fin 3) ℝ), Φ.IsSymm ∧ Φ.rank ≤ 2 ∧
      (∀ z : Fin 3 → ℝ, 0 ≤ z ⬝ᵥ (Φ *ᵥ z)) ∧
      ∀ x₀ x₁ x₂ s : ℝ, (leafMatrix T ![x₀, x₁, x₂, s]).det =
        (![x₀, x₁, x₂] ⬝ᵥ (Q *ᵥ ![x₀, x₁, x₂])) * (![x₀, x₁, x₂] ⬝ᵥ (Φ *ᵥ ![x₀, x₁, x₂]))) := by
  rcases cone_rankThree_vertex_rankOne_or_factorization T hcone hvertex with h8 | hfac | ⟨c, Q, hsq⟩
  · exact Or.inl h8
  · exact Or.inr hfac
  · exfalso
    obtain ⟨x, hx⟩ := hpos; obtain ⟨y, hy⟩ := hneg
    have hx' : x = ![x 0, x 1, x 2, x 3] := by ext i; fin_cases i <;> rfl
    have hy' : y = ![y 0, y 1, y 2, y 3] := by ext i; fin_cases i <;> rfl
    rw [hx', hsq] at hx; rw [hy', hsq] at hy
    have hqx : 0 ≤ (![x 0, x 1, x 2] ⬝ᵥ (Q *ᵥ ![x 0, x 1, x 2])) ^ 2 := sq_nonneg _
    have hqy : 0 ≤ (![y 0, y 1, y 2] ⬝ᵥ (Q *ᵥ ![y 0, y 1, y 2])) ^ 2 := sq_nonneg _
    rcases le_or_gt c 0 with hc | hc
    · nlinarith
    · nlinarith

/-- **Unconditional R3 (`rank Φ = 3`, `Φ(v₀) = 0`, rank-3 vertex) closure:**
If `det(leafMatrix T ![x₀, x₁, x₂, s]) = q(x₀, x₁, x₂) · Φ₀(x₀, x₁, x₂)` where `Q` is
symmetric, nonsingular, and indefinite, `Φ₀` is positive definite on `ℝ³`, and `(T 3).rank = 3`,
then vanishing-order comparison along the radical of any rank-≤-2 PSD cofactor rules out the
factorization branch of Proposition C3, giving `HasRankLe T 8` unconditionally. -/
theorem cone_r3_rankThree_phiZero_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (Q Φ₀ : Matrix (Fin 3) (Fin 3) ℝ)
    (hdet : ∀ x₀ x₁ x₂ s : ℝ, (leafMatrix T ![x₀, x₁, x₂, s]).det =
      (![x₀, x₁, x₂] ⬝ᵥ (Q *ᵥ ![x₀, x₁, x₂])) * (![x₀, x₁, x₂] ⬝ᵥ (Φ₀ *ᵥ ![x₀, x₁, x₂])))
    (hQ : Q.IsSymm) (hQdet : Q.det ≠ 0)
    (hQpos : ∃ x : Fin 3 → ℝ, 0 < x ⬝ᵥ (Q *ᵥ x))
    (hQneg : ∃ y : Fin 3 → ℝ, y ⬝ᵥ (Q *ᵥ y) < 0)
    (hΦ₀ : ∀ z : Fin 3 → ℝ, z ≠ 0 → 0 < z ⬝ᵥ (Φ₀ *ᵥ z))
    (hvertex : (T 3).rank = 3) : HasRankLe T 8 := by
  have hcone : ∀ x₀ x₁ x₂ s : ℝ,
      (leafMatrix T ![x₀, x₁, x₂, s]).det = (leafMatrix T ![x₀, x₁, x₂, 0]).det :=
    fun x₀ x₁ x₂ s => by rw [hdet, hdet]
  obtain ⟨x, hx⟩ := hQpos; obtain ⟨y, hy⟩ := hQneg
  have hx_ne : x ≠ 0 := fun h0 => by simp [h0] at hx
  have hy_ne : y ≠ 0 := fun h0 => by simp [h0] at hy
  have hpos : ∃ p : Fin 4 → ℝ, 0 < (leafMatrix T p).det :=
    ⟨![x 0, x 1, x 2, 0], by
      rw [hdet]; have hxv : ![x 0, x 1, x 2] = x := by ext i; fin_cases i <;> rfl
      rw [hxv]; exact mul_pos hx (hΦ₀ x hx_ne)⟩
  have hneg : ∃ p : Fin 4 → ℝ, (leafMatrix T p).det < 0 :=
    ⟨![y 0, y 1, y 2, 0], by
      rw [hdet]; have hyv : ![y 0, y 1, y 2] = y := by ext i; fin_cases i <;> rfl
      rw [hyv]; exact mul_neg_of_neg_of_pos hy (hΦ₀ y hy_ne)⟩
  rcases cone_rankThree_vertex_signChanging_rankOne_or_rankTwo_cofactor T hcone hvertex hpos hneg with
    h8 | ⟨Q', Φ', hΦ'sym, hΦ'rank, _, hfac⟩
  · exact h8
  · exfalso
    have hΦ'det : Φ'.det = 0 := by
      by_contra hne
      have hr3 : Φ'.rank = 3 := by simpa using Matrix.rank_of_det_ne_zero hne
      omega
    obtain ⟨w, hw_ne, hΦ'w⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hΦ'det
    have hΦ₀w : 0 < w ⬝ᵥ (Φ₀ *ᵥ w) := hΦ₀ w hw_ne
    have hprod_eq (z : Fin 3 → ℝ) :
        (z ⬝ᵥ (Q *ᵥ z)) * (z ⬝ᵥ (Φ₀ *ᵥ z)) = (z ⬝ᵥ (Q' *ᵥ z)) * (z ⬝ᵥ (Φ' *ᵥ z)) := by
      have hz : ![z 0, z 1, z 2] = z := by ext i; fin_cases i <;> rfl
      have h1 := hdet (z 0) (z 1) (z 2) 0; have h2 := hfac (z 0) (z 1) (z 2) 0
      rw [hz] at h1 h2; linarith
    have hqw0 : w ⬝ᵥ (Q *ᵥ w) = 0 := by
      have h0 := hprod_eq w; rw [hΦ'w, dotProduct_zero, mul_zero] at h0
      exact (mul_eq_zero.mp h0).resolve_right (ne_of_gt hΦ₀w)
    have hQw : Q *ᵥ w = 0 := by
      have hdot (z : Fin 3 → ℝ) : z ⬝ᵥ (Q *ᵥ w) = 0 := by
        have hline (t : ℝ) :
            (2 * t * (z ⬝ᵥ (Q *ᵥ w)) + t ^ 2 * (z ⬝ᵥ (Q *ᵥ z))) *
              (w ⬝ᵥ (Φ₀ *ᵥ w) + t * (w ⬝ᵥ (Φ₀ *ᵥ z) + z ⬝ᵥ (Φ₀ *ᵥ w)) +
                t ^ 2 * (z ⬝ᵥ (Φ₀ *ᵥ z))) =
            t ^ 2 * ((w + t • z) ⬝ᵥ (Q' *ᵥ (w + t • z))) * (z ⬝ᵥ (Φ' *ᵥ z)) := by
          have h := hprod_eq (w + t • z)
          have hΦ't : (w + t • z) ⬝ᵥ (Φ' *ᵥ (w + t • z)) = t ^ 2 * (z ⬝ᵥ (Φ' *ᵥ z)) := by
            have hsym : w ⬝ᵥ (Φ' *ᵥ z) = 0 := by
              rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hΦ'sym.eq, hΦ'w,
                zero_dotProduct]
            simp only [Matrix.mulVec_add, Matrix.mulVec_smul, hΦ'w, zero_add, add_dotProduct,
              smul_dotProduct, dotProduct_smul, smul_eq_mul, hsym, zero_add]; ring
          have hQt : (w + t • z) ⬝ᵥ (Q *ᵥ (w + t • z)) =
              2 * t * (z ⬝ᵥ (Q *ᵥ w)) + t ^ 2 * (z ⬝ᵥ (Q *ᵥ z)) := by
            have hsym : w ⬝ᵥ (Q *ᵥ z) = z ⬝ᵥ (Q *ᵥ w) := by
              rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hQ.eq, dotProduct_comm]
            simp only [Matrix.mulVec_add, Matrix.mulVec_smul, add_dotProduct, dotProduct_add,
              smul_dotProduct, dotProduct_smul, smul_eq_mul, hqw0, hsym]; ring
          have hΦ₀t : (w + t • z) ⬝ᵥ (Φ₀ *ᵥ (w + t • z)) =
              w ⬝ᵥ (Φ₀ *ᵥ w) + t * (w ⬝ᵥ (Φ₀ *ᵥ z) + z ⬝ᵥ (Φ₀ *ᵥ w)) +
                t ^ 2 * (z ⬝ᵥ (Φ₀ *ᵥ z)) := by
            simp only [Matrix.mulVec_add, Matrix.mulVec_smul, add_dotProduct, dotProduct_add,
              smul_dotProduct, dotProduct_smul, smul_eq_mul]; ring
          rw [hΦ't, hQt, hΦ₀t] at h; linarith
        set A := 2 * (z ⬝ᵥ (Q *ᵥ w)) * (w ⬝ᵥ (Φ₀ *ᵥ w))
        set B := 2 * (z ⬝ᵥ (Q *ᵥ w)) * (w ⬝ᵥ (Φ₀ *ᵥ z) + z ⬝ᵥ (Φ₀ *ᵥ w)) +
          (z ⬝ᵥ (Q *ᵥ z)) * (w ⬝ᵥ (Φ₀ *ᵥ w)) - (w ⬝ᵥ (Q' *ᵥ w)) * (z ⬝ᵥ (Φ' *ᵥ z))
        set C := 2 * (z ⬝ᵥ (Q *ᵥ w)) * (z ⬝ᵥ (Φ₀ *ᵥ z)) +
          (z ⬝ᵥ (Q *ᵥ z)) * (w ⬝ᵥ (Φ₀ *ᵥ z) + z ⬝ᵥ (Φ₀ *ᵥ w)) -
          (w ⬝ᵥ (Q' *ᵥ z) + z ⬝ᵥ (Q' *ᵥ w)) * (z ⬝ᵥ (Φ' *ᵥ z))
        set D := (z ⬝ᵥ (Q *ᵥ z)) * (z ⬝ᵥ (Φ₀ *ᵥ z)) -
          (z ⬝ᵥ (Q' *ᵥ z)) * (z ⬝ᵥ (Φ' *ᵥ z))
        have hpoly (t : ℝ) : A * t + B * t ^ 2 + C * t ^ 3 + D * t ^ 4 = 0 := by
          have ht := hline t
          have hQ't : (w + t • z) ⬝ᵥ (Q' *ᵥ (w + t • z)) =
              w ⬝ᵥ (Q' *ᵥ w) + t * (w ⬝ᵥ (Q' *ᵥ z) + z ⬝ᵥ (Q' *ᵥ w)) +
                t ^ 2 * (z ⬝ᵥ (Q' *ᵥ z)) := by
            simp only [Matrix.mulVec_add, Matrix.mulVec_smul, add_dotProduct, dotProduct_add,
              smul_dotProduct, dotProduct_smul, smul_eq_mul]; ring
          rw [hQ't] at ht; dsimp [A, B, C, D]; linear_combination ht
        have hp1 := hpoly 1; have hpm1 := hpoly (-1)
        have hp2 := hpoly 2; have hpm2 := hpoly (-2)
        have hA0 : A = 0 := by linarith
        dsimp [A] at hA0
        exact (mul_eq_zero.mp ((mul_eq_zero.mp hA0).resolve_right (ne_of_gt hΦ₀w))).resolve_left
          two_ne_zero
      ext i; simpa [dotProduct_single] using hdot (Pi.single i 1)
    exact hQdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨w, hw_ne, hQw⟩)

/-! ### 2. R43 Theorem 2 / Rank-2 Cone Vertex Closure -/

private theorem cone_rankTwo_vertex_normalized_identities (T : Tensor3 ℝ 4 4 4)
    (h3 : T 3 = Matrix.diagonal ![1, 1, 0, 0])
    (hcone : ∀ x₀ x₁ x₂ s : ℝ,
      (leafMatrix T ![x₀, x₁, x₂, s]).det = (leafMatrix T ![x₀, x₁, x₂, 0]).det)
    (z : Fin 3 → ℝ) :
    let M := leafMatrix T ![z 0, z 1, z 2, 0]
    M 2 2 * M 3 3 - M 2 3 * M 3 2 = 0 ∧
    ((M 3 2 = 0 ∧ M 3 3 = 0) →
      M 3 0 * (M 2 2 * M 0 3 - M 2 3 * M 0 2) +
      M 3 1 * (M 2 2 * M 1 3 - M 2 3 * M 1 2) = 0) := by
  intro M
  have hsum (s : ℝ) : leafMatrix T ![z 0, z 1, z 2, s] =
      s • Matrix.diagonal ![1, 1, 0, 0] + M := by
    ext i j; simp [M, leafMatrix, h3, Fin.sum_univ_four]; ring
  have hs (s : ℝ) : (s • Matrix.diagonal ![1, 1, 0, 0] + M).det - M.det = 0 := by
    rw [← hsum s, hcone (z 0) (z 1) (z 2) s]; exact sub_self _
  have h1 := hs 1; have hm1 := hs (-1)
  rw [det_fin_four, det_fin_four] at h1 hm1
  simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.diagonal_apply] at h1 hm1
  norm_num at h1 hm1
  constructor
  · linarith
  · rintro ⟨h32, h33⟩; rw [h32, h33] at h1 hm1; linarith

private theorem quadratic_uv_syzygy (d e b₁₀ b₁₁ b₂₀ b₂₁ : Fin 3 → ℝ)
    (h : ∀ u v w : ℝ,
      u * (lin3 d u v w * lin3 b₂₀ u v w - lin3 e u v w * lin3 b₁₀ u v w) +
      v * (lin3 d u v w * lin3 b₂₁ u v w - lin3 e u v w * lin3 b₁₁ u v w) = 0) :
    ∃ lam : Fin 3 → ℝ,
      (∀ u v w : ℝ, lin3 d u v w * lin3 b₂₀ u v w - lin3 e u v w * lin3 b₁₀ u v w =
        lin3 lam u v w * (-v)) ∧
      (∀ u v w : ℝ, lin3 d u v w * lin3 b₂₁ u v w - lin3 e u v w * lin3 b₁₁ u v w =
        lin3 lam u v w * u) := by
  let a₀₀ := d 0 * b₂₀ 0 - e 0 * b₁₀ 0
  let a₀₁ := d 0 * b₂₀ 1 + d 1 * b₂₀ 0 - e 0 * b₁₀ 1 - e 1 * b₁₀ 0
  let a₀₂ := d 0 * b₂₀ 2 + d 2 * b₂₀ 0 - e 0 * b₁₀ 2 - e 2 * b₁₀ 0
  let a₁₁ := d 1 * b₂₀ 1 - e 1 * b₁₀ 1
  let a₁₂ := d 1 * b₂₀ 2 + d 2 * b₂₀ 1 - e 1 * b₁₀ 2 - e 2 * b₁₀ 1
  let a₂₂ := d 2 * b₂₀ 2 - e 2 * b₁₀ 2
  let c₀₀ := d 0 * b₂₁ 0 - e 0 * b₁₁ 0
  let c₀₁ := d 0 * b₂₁ 1 + d 1 * b₂₁ 0 - e 0 * b₁₁ 1 - e 1 * b₁₁ 0
  let c₀₂ := d 0 * b₂₁ 2 + d 2 * b₂₁ 0 - e 0 * b₁₁ 2 - e 2 * b₁₁ 0
  let c₁₁ := d 1 * b₂₁ 1 - e 1 * b₁₁ 1
  let c₁₂ := d 1 * b₂₁ 2 + d 2 * b₂₁ 1 - e 1 * b₁₁ 2 - e 2 * b₁₁ 1
  let c₂₂ := d 2 * b₂₁ 2 - e 2 * b₁₁ 2
  have hpoly (u v w : ℝ) :
      u * (a₀₀ * u ^ 2 + a₀₁ * u * v + a₀₂ * u * w + a₁₁ * v ^ 2 + a₁₂ * v * w + a₂₂ * w ^ 2) +
      v * (c₀₀ * u ^ 2 + c₀₁ * u * v + c₀₂ * u * w + c₁₁ * v ^ 2 + c₁₂ * v * w + c₂₂ * w ^ 2) = 0 := by
    have := h u v w; dsimp only [lin3, a₀₀, a₀₁, a₀₂, a₁₁, a₁₂, a₂₂, c₀₀, c₀₁, c₀₂, c₁₁, c₁₂, c₂₂] at this ⊢
    linear_combination this
  have h100 := hpoly 1 0 0; have h010 := hpoly 0 1 0
  have h101 := hpoly 1 0 1; have h10m1 := hpoly 1 0 (-1)
  have h011 := hpoly 0 1 1; have h01m1 := hpoly 0 1 (-1)
  have h110 := hpoly 1 1 0; have h1m10 := hpoly 1 (-1) 0; have h111 := hpoly 1 1 1
  have ea00 : a₀₀ = 0 := by linarith
  have ec11 : c₁₁ = 0 := by linarith
  have ea02 : a₀₂ = 0 := by linarith
  have ea22 : a₂₂ = 0 := by linarith
  have ec12 : c₁₂ = 0 := by linarith
  have ec22 : c₂₂ = 0 := by linarith
  have ec00 : c₀₀ = -a₀₁ := by linarith
  have ec01 : c₀₁ = -a₁₁ := by linarith
  have ec02 : c₀₂ = -a₁₂ := by linarith
  refine ⟨![-a₀₁, -a₁₁, -a₁₂], fun u v w => ?_, fun u v w => ?_⟩
  · have : lin3 d u v w * lin3 b₂₀ u v w - lin3 e u v w * lin3 b₁₀ u v w =
        a₀₀ * u ^ 2 + a₀₁ * u * v + a₀₂ * u * w + a₁₁ * v ^ 2 + a₁₂ * v * w + a₂₂ * w ^ 2 := by
      simp [lin3, a₀₀, a₀₁, a₀₂, a₁₁, a₁₂, a₂₂]; ring
    rw [this, ea00, ea02, ea22]; simp [lin3]; ring
  · have : lin3 d u v w * lin3 b₂₁ u v w - lin3 e u v w * lin3 b₁₁ u v w =
        c₀₀ * u ^ 2 + c₀₁ * u * v + c₀₂ * u * w + c₁₁ * v ^ 2 + c₁₂ * v * w + c₂₂ * w ^ 2 := by
      simp [lin3, c₀₀, c₀₁, c₀₂, c₁₁, c₁₂, c₂₂]; ring
    rw [this, ec11, ec12, ec22, ec00, ec01, ec02]; simp [lin3]; ring

private theorem c21_depDE_reduction (P : C21Params) (lam : Fin 3 → ℝ)
    (hsyz : C21ConeSyzygy P lam) (hdep : ¬ LinearIndependent ℝ ![P.d, P.e]) :
    HasRankLe (c21Tensor P) 8 ∨
    ∃ P' : C21Params, (HasRankLe (c21Tensor P') 8 → HasRankLe (c21Tensor P) 8) ∧
      P'.e = 0 ∧ P'.d ≠ 0 ∧ P'.b₂ = ![![0, -1, 0], ![1, 0, 0]] ∧ C21ConeSyzygy P' P'.d := by
  by_cases hde0 : P.d = 0 ∧ P.e = 0
  · left
    apply zeroCorner_444_hasRankLe_eight (c21Tensor P)
    intro k i j hi hj
    have hmat (s u v w : ℝ) : c21Matrix P s u v w i j = 0 := by
      fin_cases i <;> fin_cases j <;> simp [c21Matrix, lin3, hde0.1, hde0.2] at hi hj ⊢
    fin_cases k <;> exact hmat _ _ _ _
  have hcol : ∃ (P₁ : C21Params) (lam₁ : Fin 3 → ℝ),
      (HasRankLe (c21Tensor P₁) 8 → HasRankLe (c21Tensor P) 8) ∧
      P₁.e = 0 ∧ P₁.d ≠ 0 ∧ C21ConeSyzygy P₁ lam₁ := by
    by_cases hd0 : P.d = 0
    · have he0 : P.e ≠ 0 := fun h => hde0 ⟨hd0, h⟩
      let Q : Matrix (Fin 4) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; 0, 0, 1, 0]
      have hQdet : Q.det ≠ 0 := by rw [det_fin_four]; norm_num [Q]
      let P₁ : C21Params := ⟨P.A, P.b₂, P.b₁, P.c, P.e, 0⟩
      have hmat (s u v w : ℝ) : 1 * c21Matrix P s u v w * Q = c21Matrix P₁ s u v w := by
        rw [Matrix.one_mul]; ext i j; fin_cases i <;> fin_cases j <;>
          simp [P₁, Q, c21Matrix, lin3, hd0, Matrix.mul_apply, Fin.sum_univ_four]
      refine ⟨P₁, -lam, ?_, rfl, he0, ?_⟩
      · intro h
        apply tensor_lr_equiv (c21Tensor P) 1 Q (by simp) hQdet
        convert h using 1; funext k; fin_cases k <;> exact hmat _ _ _ _
      · constructor <;> intro u v w
        · have := hsyz.1 u v w; simp [P₁, lin3, hd0] at this ⊢; linarith
        · have := hsyz.2 u v w; simp [P₁, lin3, hd0] at this ⊢; linarith
    · rw [linearIndependent_fin2] at hdep
      have hcol_e : ∃ α : ℝ, P.e = α • P.d := by
        by_cases he0 : P.e = 0
        · exact ⟨0, by simp [he0]⟩
        · push Not at hdep; obtain ⟨t, ht⟩ := hdep he0
          change t • P.e = P.d at ht
          have ht0 : t ≠ 0 := fun h0 => hd0 (by simpa [h0] using ht.symm)
          exact ⟨t⁻¹, by rw [← ht, smul_smul, inv_mul_cancel₀ ht0, one_smul]⟩
      obtain ⟨α, hα⟩ := hcol_e
      let Q : Matrix (Fin 4) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, -α; 0, 0, 0, 1]
      have hQdet : Q.det ≠ 0 := by rw [det_fin_four]; norm_num [Q]
      let P₁ : C21Params := ⟨P.A, P.b₁, fun i => P.b₂ i - α • P.b₁ i, P.c, P.d, 0⟩
      have hmat (s u v w : ℝ) : 1 * c21Matrix P s u v w * Q = c21Matrix P₁ s u v w := by
        rw [Matrix.one_mul]; ext i j; fin_cases i <;> fin_cases j <;>
          simp [P₁, Q, c21Matrix, lin3, hα, Matrix.mul_apply, Fin.sum_univ_four] <;> ring
      refine ⟨P₁, lam, ?_, rfl, hd0, ?_⟩
      · intro h
        apply tensor_lr_equiv (c21Tensor P) 1 Q (by simp) hQdet
        convert h using 1; funext k; fin_cases k <;> exact hmat _ _ _ _
      · constructor <;> intro u v w
        · have := hsyz.1 u v w; simp [P₁, lin3, hα] at this ⊢; linarith
        · have := hsyz.2 u v w; simp [P₁, lin3, hα] at this ⊢; linarith
  obtain ⟨P₁, lam₁, hback₁, he₁, hd₁, hsyz₁⟩ := hcol
  have huv_zero (u v w : ℝ) : u * lin3 (P₁.b₂ 0) u v w + v * lin3 (P₁.b₂ 1) u v w = 0 := by
    have hd_prod (x y z : ℝ) : lin3 P₁.d x y z *
        (x * lin3 (P₁.b₂ 0) x y z + y * lin3 (P₁.b₂ 1) x y z) = 0 := by
      have h1 := hsyz₁.1 x y z; have h2 := hsyz₁.2 x y z
      simp only [he₁, lin3, Pi.zero_apply, zero_mul, add_zero, sub_zero] at h1 h2 ⊢
      linear_combination x * h1 + y * h2
    obtain ⟨j, hj⟩ : ∃ j : Fin 3, P₁.d j ≠ 0 := Function.ne_iff.mp hd₁
    let a : Fin 3 → ℝ := Pi.single j 1
    have hda : lin3 P₁.d (a 0) (a 1) (a 2) ≠ 0 := by fin_cases j <;> simpa [a, lin3] using hj
    let p₀ := u * lin3 (P₁.b₂ 0) u v w + v * lin3 (P₁.b₂ 1) u v w
    let p₁ := a 0 * lin3 (P₁.b₂ 0) u v w + u * lin3 (P₁.b₂ 0) (a 0) (a 1) (a 2) +
      a 1 * lin3 (P₁.b₂ 1) u v w + v * lin3 (P₁.b₂ 1) (a 0) (a 1) (a 2)
    let p₂ := a 0 * lin3 (P₁.b₂ 0) (a 0) (a 1) (a 2) + a 1 * lin3 (P₁.b₂ 1) (a 0) (a 1) (a 2)
    have hq (t : ℝ) (ht : lin3 P₁.d u v w + t * lin3 P₁.d (a 0) (a 1) (a 2) ≠ 0) :
        p₀ + t * p₁ + t ^ 2 * p₂ = 0 := by
      have hne' : lin3 P₁.d (u + t * a 0) (v + t * a 1) (w + t * a 2) ≠ 0 := by
        intro h0; exact ht (by dsimp [lin3] at h0 ⊢; linear_combination h0)
      have h0 := (mul_eq_zero.mp (hd_prod (u + t * a 0) (v + t * a 1) (w + t * a 2))).resolve_left hne'
      dsimp [p₀, p₁, p₂, lin3] at h0 ⊢; linear_combination h0
    let r := -lin3 P₁.d u v w / lin3 P₁.d (a 0) (a 1) (a 2)
    have hne (t : ℝ) (ht : t ≠ r) : lin3 P₁.d u v w + t * lin3 P₁.d (a 0) (a 1) (a 2) ≠ 0 := by
      intro h0; apply ht; dsimp [r]; field_simp [hda]; linarith
    have h1 := hq (r + 1) (hne _ (by linarith))
    have h2 := hq (r + 2) (hne _ (by linarith))
    have h3 := hq (r + 3) (hne _ (by linarith))
    have hp2 : p₂ = 0 := by linarith
    have hp1 : p₁ = 0 := by nlinarith
    nlinarith
  have h100 := huv_zero 1 0 0; have h010 := huv_zero 0 1 0
  have h110 := huv_zero 1 1 0; have h101 := huv_zero 1 0 1; have h011 := huv_zero 0 1 1
  simp only [lin3, mul_one, mul_zero, one_mul, zero_mul, add_zero, zero_add] at h100 h010 h110 h101 h011
  let r : ℝ := P₁.b₂ 1 0
  have hb₂0 : P₁.b₂ 0 = ![0, -r, 0] := by ext i; fin_cases i <;> simp [r] <;> linarith
  have hb₂1 : P₁.b₂ 1 = ![r, 0, 0] := by ext i; fin_cases i <;> simp [r] <;> linarith
  by_cases hr0 : r = 0
  · left; apply hback₁
    apply rank_le_eight_of_modeB_combination_of_bound maxrank_real_443_eq_seven.1
      (c21Tensor P₁) (Pi.single 3 1) (by intro h; simpa using congrFun h 3)
    have hzero : (∑ k, (Pi.single 3 (1 : ℝ) : Fin 4 → ℝ) k • modeB (c21Tensor P₁) k) = 0 := by
      have hcol3 (s u v w : ℝ) (i : Fin 4) : c21Matrix P₁ s u v w i 3 = 0 := by
        fin_cases i <;> simp [c21Matrix, lin3, he₁, hb₂0, hb₂1, hr0]
      ext i k; simp [modeB, Fin.sum_univ_four]; fin_cases k <;> exact hcol3 _ _ _ _ i
    rw [hzero]; simp
  · right
    let Q : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![1, 1, 1, r⁻¹]
    have hQdet : Q.det ≠ 0 := by rw [Matrix.det_diagonal, Fin.prod_univ_four]; simpa using inv_ne_zero hr0
    let P' : C21Params := ⟨P₁.A, P₁.b₁, ![![0, -1, 0], ![1, 0, 0]], P₁.c, P₁.d, 0⟩
    have hmat (s u v w : ℝ) : 1 * c21Matrix P₁ s u v w * Q = c21Matrix P' s u v w := by
      rw [Matrix.one_mul]; ext i j; fin_cases i <;> fin_cases j <;>
        simp [P', Q, c21Matrix, lin3, he₁, hb₂0, hb₂1, Matrix.mul_apply, Fin.sum_univ_four] <;>
        field_simp [hr0]
    refine ⟨P', fun h => hback₁ (tensor_lr_equiv (c21Tensor P₁) 1 Q (by simp) hQdet ?_),
      rfl, hd₁, rfl, ?_⟩
    · convert h using 1; funext k; fin_cases k <;> exact hmat _ _ _ _
    · constructor <;> intro u v w <;> simp [P', lin3]

private theorem c21_of_normalized_slices (U₂ : Tensor3 ℝ 4 4 4)
    (hU₂_3 : U₂ 3 = Matrix.diagonal ![1, 1, 0, 0])
    (hU₂_cone : ∀ x₀ x₁ x₂ s : ℝ,
      (leafMatrix U₂ ![x₀, x₁, x₂, s]).det = (leafMatrix U₂ ![x₀, x₁, x₂, 0]).det)
    (hU₂_bot : ∀ z : Fin 3 → ℝ,
      leafMatrix U₂ ![z 0, z 1, z 2, 0] 3 2 = 0 ∧ leafMatrix U₂ ![z 0, z 1, z 2, 0] 3 3 = 0)
    (hU₂_h : ∀ z : Fin 3 → ℝ,
      leafMatrix U₂ ![z 0, z 1, z 2, 0] 3 0 = z 0 ∧ leafMatrix U₂ ![z 0, z 1, z 2, 0] 3 1 = z 1) :
    HasRankLe U₂ 8 ∨
    ∃ P : C21Params, (HasRankLe (c21Tensor P) 8 → HasRankLe U₂ 8) ∧
      P.e = 0 ∧ P.d ≠ 0 ∧ P.b₂ = ![![0, -1, 0], ![1, 0, 0]] ∧ C21ConeSyzygy P P.d := by
  let P : C21Params :=
    { A := fun i j k => U₂ k.castSucc (i.castAdd 2) (j.castAdd 2)
      b₁ := fun i k => U₂ k.castSucc (i.castAdd 2) 2
      b₂ := fun i k => U₂ k.castSucc (i.castAdd 2) 3
      c := fun j k => U₂ k.castSucc 2 (j.castAdd 2)
      d := fun k => U₂ k.castSucc 2 2
      e := fun k => U₂ k.castSucc 2 3 }
  have hU₂_eq : c21Tensor P = ![U₂ 3, U₂ 0, U₂ 1, U₂ 2] := by
    have hbot_k (k : Fin 3) : U₂ k.castSucc 3 2 = 0 ∧ U₂ k.castSucc 3 3 = 0 := by
      have := hU₂_bot (Pi.single k 1); fin_cases k <;> simpa [leafMatrix, Fin.sum_univ_four] using this
    have hh_k (k : Fin 3) : U₂ k.castSucc 3 0 = (Pi.single k (1 : ℝ) : Fin 3 → ℝ) 0 ∧
        U₂ k.castSucc 3 1 = (Pi.single k (1 : ℝ) : Fin 3 → ℝ) 1 := by
      have := hU₂_h (Pi.single k 1); fin_cases k <;> simpa [leafMatrix, Fin.sum_univ_four] using this
    have hb0 : U₂ 0 3 2 = 0 ∧ U₂ 0 3 3 = 0 := hbot_k 0
    have hb1 : U₂ 1 3 2 = 0 ∧ U₂ 1 3 3 = 0 := hbot_k 1
    have hb2 : U₂ 2 3 2 = 0 ∧ U₂ 2 3 3 = 0 := hbot_k 2
    have hh0 : U₂ 0 3 0 = 1 ∧ U₂ 0 3 1 = 0 := by simpa using hh_k 0
    have hh1 : U₂ 1 3 0 = 0 ∧ U₂ 1 3 1 = 1 := by simpa using hh_k 1
    have hh2 : U₂ 2 3 0 = 0 ∧ U₂ 2 3 1 = 0 := by simpa using hh_k 2
    funext k; ext i j
    fin_cases k
    · fin_cases i <;> fin_cases j <;> simp [c21Tensor, c21Matrix, hU₂_3, lin3]
    · fin_cases i <;> fin_cases j <;>
        simp [P, c21Tensor, c21Matrix, lin3, hb0.1, hb0.2, hh0.1, hh0.2]
    · fin_cases i <;> fin_cases j <;>
        simp [P, c21Tensor, c21Matrix, lin3, hb1.1, hb1.2, hh1.1, hh1.2]
    · fin_cases i <;> fin_cases j <;>
        simp [P, c21Tensor, c21Matrix, lin3, hb2.1, hb2.2, hh2.1, hh2.2]
  have hP_back : HasRankLe (c21Tensor P) 8 → HasRankLe U₂ 8 := fun h => by
    let Perm : Matrix (Fin 4) (Fin 4) ℝ := !![0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0]
    convert hasRankLe_slice_map Perm h using 1
    rw [hU₂_eq]; funext k; fin_cases k <;> simp [Perm, Fin.sum_univ_four]
  have hsyz_raw (u v w : ℝ) :
      u * (lin3 P.d u v w * lin3 (P.b₂ 0) u v w - lin3 P.e u v w * lin3 (P.b₁ 0) u v w) +
      v * (lin3 P.d u v w * lin3 (P.b₂ 1) u v w - lin3 P.e u v w * lin3 (P.b₁ 1) u v w) = 0 := by
    have hid := (cone_rankTwo_vertex_normalized_identities U₂ hU₂_3 hU₂_cone ![u, v, w]).2
      (hU₂_bot ![u, v, w])
    rw [(hU₂_h ![u, v, w]).1, (hU₂_h ![u, v, w]).2] at hid
    simp [P, lin3, leafMatrix, Fin.sum_univ_four] at hid ⊢
    linear_combination hid
  obtain ⟨lam, hlam0, hlam1⟩ := quadratic_uv_syzygy P.d P.e (P.b₁ 0) (P.b₁ 1) (P.b₂ 0) (P.b₂ 1)
    hsyz_raw
  have hsyz : C21ConeSyzygy P lam := ⟨hlam0, hlam1⟩
  by_cases hde : LinearIndependent ℝ ![P.d, P.e]
  · exact Or.inl (hP_back (leafC21_indepDE_hasRankLe_eight P lam hde hsyz))
  · rcases c21_depDE_reduction P lam hsyz hde with h8 | ⟨P', hback', he', hd', hb₂', hsyz'⟩
    · exact Or.inl (hP_back h8)
    · exact Or.inr ⟨P', hP_back ∘ hback', he', hd', hb₂', hsyz'⟩

/-- **R60 §3.4 + R61 C2.1 rank-2 cone vertex reduction:**
Every quartic cone `T : Tensor3 ℝ 4 4 4` with rank-2 vertex `(T 3).rank = 2` either has
`HasRankLe T 8` unconditionally (covering `D = 0`, `rank h ≤ 1`, `rank(d, e) = 2` via
`leafC21_indepDE_hasRankLe_eight`, and `b₂ = 0`), or reduces to the exact `rank(d, e) = 1`
C2.1 normal form `c21Tensor P` with `P.e = 0`, `P.d ≠ 0`, `P.b₂ = (-v, u)ᵀ`, `λ = d`. -/
theorem cone_rankTwo_vertex_reduction_to_c21_or_rankEight (T : Tensor3 ℝ 4 4 4)
    (hcone : ∀ x₀ x₁ x₂ s : ℝ,
      (leafMatrix T ![x₀, x₁, x₂, s]).det = (leafMatrix T ![x₀, x₁, x₂, 0]).det)
    (hvertex : (T 3).rank = 2) :
    HasRankLe T 8 ∨
    ∃ P : C21Params, (HasRankLe (c21Tensor P) 8 → HasRankLe T 8) ∧
      P.e = 0 ∧ P.d ≠ 0 ∧ P.b₂ = ![![0, -1, 0], ![1, 0, 0]] ∧ C21ConeSyzygy P P.d := by
  obtain ⟨L, R, hL, hR, hLR⟩ := matrix_rank_normal_form (T 3) 2 hvertex
  let S : Tensor3 ℝ 4 4 4 := fun k => L * T k * R
  have hS3 : S 3 = Matrix.diagonal ![1, 1, 0, 0] := by
    change L * T 3 * R = _; rw [hLR]; ext i j; fin_cases i <;> fin_cases j <;> simp
  have hScone (x₀ x₁ x₂ s : ℝ) :
      (leafMatrix S ![x₀, x₁, x₂, s]).det = (leafMatrix S ![x₀, x₁, x₂, 0]).det := by
    have hlin (x : Fin 4 → ℝ) : leafMatrix S x = L * leafMatrix T x * R := by
      simp [S, leafMatrix, Matrix.mul_sum, Matrix.sum_mul]
    rw [hlin, hlin, Matrix.det_mul, Matrix.det_mul, Matrix.det_mul, Matrix.det_mul, hcone]
  let D : (Fin 3 → ℝ) →ₗ[ℝ] Matrix (Fin 2) (Fin 2) ℝ :=
    { toFun := fun z => (leafMatrix S ![z 0, z 1, z 2, 0]).submatrix (Fin.natAdd 2) (Fin.natAdd 2)
      map_add' := fun x y => by ext i j; simp [leafMatrix, Fin.sum_univ_four]; ring
      map_smul' := fun r x => by ext i j; simp [leafMatrix, Fin.sum_univ_four]; ring }
  have hDdet (z : Fin 3 → ℝ) : (D z).det = 0 := by
    rw [Matrix.det_fin_two]; exact (cone_rankTwo_vertex_normalized_identities S hS3 hScone z).1
  suffices hrow : ∀ (U : Tensor3 ℝ 4 4 4),
      (HasRankLe U 8 → HasRankLe T 8) →
      U 3 = Matrix.diagonal ![1, 1, 0, 0] →
      (∀ x₀ x₁ x₂ s : ℝ, (leafMatrix U ![x₀, x₁, x₂, s]).det =
        (leafMatrix U ![x₀, x₁, x₂, 0]).det) →
      (∃ a : Fin 2 → ℝ, a ≠ 0 ∧ ∀ z : Fin 3 → ℝ,
        a ᵥ* (leafMatrix U ![z 0, z 1, z 2, 0]).submatrix
          (Fin.natAdd 2 : Fin 2 → Fin 4) (Fin.natAdd 2 : Fin 2 → Fin 4) = 0) →
      HasRankLe T 8 ∨
      ∃ P : C21Params, (HasRankLe (c21Tensor P) 8 → HasRankLe T 8) ∧
        P.e = 0 ∧ P.d ≠ 0 ∧ P.b₂ = ![![0, -1, 0], ![1, 0, 0]] ∧ C21ConeSyzygy P P.d by
    rcases singular_two_fin3 D hDdet with ⟨a, ha, hker⟩ | ⟨a, ha, him⟩
    · let St : Tensor3 ℝ 4 4 4 := fun k => (S k)ᵀ
      have hSt_leaf (x : Fin 4 → ℝ) : leafMatrix St x = (leafMatrix S x)ᵀ := by
        simp [St, leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]
      apply hrow St (fun h => tensor_lr_equiv T L R hL hR (by simpa [St] using hasRankLe_transpose h))
        (by rw [show St 3 = (S 3)ᵀ from rfl, hS3]; exact Matrix.diagonal_transpose _)
        (fun x₀ x₁ x₂ s => by
          rw [hSt_leaf, hSt_leaf, Matrix.det_transpose, Matrix.det_transpose]; exact hScone x₀ x₁ x₂ s)
      refine ⟨a, ha, fun z => ?_⟩
      have hsub : (leafMatrix St ![z 0, z 1, z 2, 0]).submatrix
          (Fin.natAdd 2 : Fin 2 → Fin 4) (Fin.natAdd 2 : Fin 2 → Fin 4) =
          (D z)ᵀ := by ext i j; simp [D, hSt_leaf]
      rw [hsub, Matrix.vecMul_transpose]; exact hker z
    · exact hrow S (tensor_lr_equiv T L R hL hR) hS3 hScone ⟨a, ha, him⟩
  intro U hUback hU3 hUcone ⟨a, ha, him⟩
  let Q : Matrix (Fin 4) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, -a 1, a 0; 0, 0, a 0, a 1]
  have hQdet : Q.det ≠ 0 := by
    rw [det_fin_four]; simp only [Q, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val]
    intro h0; apply ha; ext i; fin_cases i
    · change a 0 = 0; nlinarith [h0, sq_nonneg (a 0), sq_nonneg (a 1)]
    · change a 1 = 0; nlinarith [h0, sq_nonneg (a 0), sq_nonneg (a 1)]
  let U₁ : Tensor3 ℝ 4 4 4 := fun k => Q * U k * 1
  have hU₁_back : HasRankLe U₁ 8 → HasRankLe T 8 := fun h =>
    hUback (tensor_lr_equiv U Q 1 hQdet (by simp) h)
  have hU₁_3 : U₁ 3 = Matrix.diagonal ![1, 1, 0, 0] := by
    rw [show U₁ 3 = Q * Matrix.diagonal ![1, 1, 0, 0] from by simp [U₁, hU3]]
    ext i j; simp only [Matrix.mul_apply, Fin.sum_univ_four]
    fin_cases i <;> fin_cases j <;> simp [Q]
  have hU₁_cone (x₀ x₁ x₂ s : ℝ) :
      (leafMatrix U₁ ![x₀, x₁, x₂, s]).det = (leafMatrix U₁ ![x₀, x₁, x₂, 0]).det := by
    have hlin (x : Fin 4 → ℝ) : leafMatrix U₁ x = Q * leafMatrix U x := by
      simp [U₁, leafMatrix, Matrix.mul_sum]
    rw [hlin, hlin, Matrix.det_mul, Matrix.det_mul, hUcone]
  have hU₁_bot (z : Fin 3 → ℝ) :
      leafMatrix U₁ ![z 0, z 1, z 2, 0] 3 2 = 0 ∧ leafMatrix U₁ ![z 0, z 1, z 2, 0] 3 3 = 0 := by
    have hlin : leafMatrix U₁ ![z 0, z 1, z 2, 0] = Q * leafMatrix U ![z 0, z 1, z 2, 0] := by
      simp [U₁, leafMatrix, Matrix.mul_sum]
    have h0 := congrFun (him z) 0; have h1 := congrFun (him z) 1
    simp only [Matrix.vecMul, dotProduct, Matrix.submatrix_apply, Fin.sum_univ_two] at h0 h1
    rw [hlin]
    exact ⟨by simpa [Q, Matrix.mul_apply, Fin.sum_univ_four] using h0,
      by simpa [Q, Matrix.mul_apply, Fin.sum_univ_four] using h1⟩
  let h₀ : Fin 3 → ℝ := fun k => U₁ k.castSucc 3 0
  let h₁ : Fin 3 → ℝ := fun k => U₁ k.castSucc 3 1
  by_cases hli : LinearIndependent ℝ ![h₀, h₁]
  · let H : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of ![h₀, h₁, h₀ ⨯₃ h₁]
    have hHdet : H.det ≠ 0 := by
      have hw : h₀ ⨯₃ h₁ ≠ 0 := crossProduct_ne_zero_iff_linearIndependent.mpr hli
      change Matrix.det ![h₀, h₁, h₀ ⨯₃ h₁] ≠ 0
      rw [← triple_product_eq_det, ← triple_product_permutation (h₀ ⨯₃ h₁) h₀ h₁]
      exact fun h => hw (dotProduct_self_eq_zero.mp h)
    have hHu : IsUnit H.det := isUnit_iff_ne_zero.mpr hHdet
    let V : Matrix (Fin 3) (Fin 3) ℝ := H⁻¹
    have hVdet : V.det ≠ 0 := det_inv_ne_zero H hHdet
    let U₂ : Tensor3 ℝ 4 4 4 := sliceTransform3 U₁ V
    have hU₂_3 : U₂ 3 = Matrix.diagonal ![1, 1, 0, 0] := by
      simp [U₂, sliceTransform3, blockDiag31, hU₁_3, Fin.sum_univ_four]
    have hU₂_cone (x₀ x₁ x₂ s : ℝ) :
        (leafMatrix U₂ ![x₀, x₁, x₂, s]).det = (leafMatrix U₂ ![x₀, x₁, x₂, 0]).det := by
      have h1 := sliceTransform3_leafMatrix U₁ V ![x₀, x₁, x₂] s
      have h2 := sliceTransform3_leafMatrix U₁ V ![x₀, x₁, x₂] 0
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h1 h2
      rw [h1, h2]; exact hU₁_cone _ _ _ s
    have hU₂_bot (z : Fin 3 → ℝ) :
        leafMatrix U₂ ![z 0, z 1, z 2, 0] 3 2 = 0 ∧ leafMatrix U₂ ![z 0, z 1, z 2, 0] 3 3 = 0 := by
      rw [sliceTransform3_leafMatrix]; exact hU₁_bot (V *ᵥ z)
    have hU₂_h (z : Fin 3 → ℝ) :
        leafMatrix U₂ ![z 0, z 1, z 2, 0] 3 0 = z 0 ∧ leafMatrix U₂ ![z 0, z 1, z 2, 0] 3 1 = z 1 := by
      rw [sliceTransform3_leafMatrix]
      have hHV : H *ᵥ (V *ᵥ z) = z := by
        rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv H hHu, Matrix.one_mulVec]
      have h0 := congrFun hHV 0; have h1 := congrFun hHV 1
      simp [H, h₀, h₁, Matrix.mulVec, dotProduct, Fin.sum_univ_three] at h0 h1
      constructor
      · simp [leafMatrix, Fin.sum_univ_four, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
        linear_combination h0
      · simp [leafMatrix, Fin.sum_univ_four, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
        linear_combination h1
    rcases c21_of_normalized_slices U₂ hU₂_3 hU₂_cone hU₂_bot hU₂_h with
      h8 | ⟨P', hback', he', hd', hb₂', hsyz'⟩
    · exact Or.inl (hU₁_back (sliceTransform3_hasRankLe_back U₁ V hVdet h8))
    · exact Or.inr ⟨P', fun h => hU₁_back (sliceTransform3_hasRankLe_back U₁ V hVdet (hback' h)),
        he', hd', hb₂', hsyz'⟩
  · left; apply hU₁_back
    apply rank_le_eight_of_modeA_combination_of_bound maxrank_real_443_eq_seven.1 U₁ (Pi.single 3 1)
      (by intro h; simpa using congrFun h 3)
    have hsum : (∑ k, (Pi.single 3 (1 : ℝ) : Fin 4 → ℝ) k • modeA U₁ k) = modeA U₁ 3 := by simp
    rw [hsum]
    have hbot_k (k : Fin 3) : U₁ k.castSucc 3 2 = 0 ∧ U₁ k.castSucc 3 3 = 0 := by
      have := hU₁_bot (Pi.single k 1); fin_cases k <;> simpa [leafMatrix, Fin.sum_univ_four] using this
    have hb0 : U₁ 0 3 2 = 0 ∧ U₁ 0 3 3 = 0 := hbot_k 0
    have hb1 : U₁ 1 3 2 = 0 ∧ U₁ 1 3 3 = 0 := hbot_k 1
    have hb2 : U₁ 2 3 2 = 0 ∧ U₁ 2 3 3 = 0 := hbot_k 2
    have hdep : (h₁ = 0) ∨ ∃ t : ℝ, t • h₁ = h₀ := by
      rw [linearIndependent_fin2] at hli; push Not at hli
      by_cases h1 : h₁ = 0
      · exact Or.inl h1
      · exact Or.inr (hli h1)
    rcases hdep with h10 | ⟨t, ht⟩
    · have hh0 : U₁ 0 3 1 = 0 := congrFun h10 0
      have hh1 : U₁ 1 3 1 = 0 := congrFun h10 1
      have hh2 : U₁ 2 3 1 = 0 := congrFun h10 2
      have hfac : modeA U₁ 3 = vecMulVec ![1, 0, 0, 0] ![h₀ 0, h₀ 1, h₀ 2, 0] := by
        ext j k; fin_cases j <;> fin_cases k <;>
          simp [modeA, vecMulVec, hU₁_3, h₀, hb0.1, hb0.2, hb1.1, hb1.2, hb2.1, hb2.2,
            hh0, hh1, hh2]
      rw [hfac]; exact Matrix.rank_vecMulVec_le _ _
    · have hh0 : t * U₁ 0 3 1 = U₁ 0 3 0 := congrFun ht 0
      have hh1 : t * U₁ 1 3 1 = U₁ 1 3 0 := congrFun ht 1
      have hh2 : t * U₁ 2 3 1 = U₁ 2 3 0 := congrFun ht 2
      have hfac : modeA U₁ 3 = vecMulVec ![t, 1, 0, 0] ![h₁ 0, h₁ 1, h₁ 2, 0] := by
        ext j k; fin_cases j <;> fin_cases k <;>
          simp [modeA, vecMulVec, hU₁_3, h₁, hb0.1, hb0.2, hb1.1, hb1.2, hb2.1, hb2.2,
            ← hh0, ← hh1, ← hh2]
      rw [hfac]; exact Matrix.rank_vecMulVec_le _ _

/-- **R43 Theorem 2 (Rank-2 Cone Vertex Closure relative to R43 Theorem 1):**
Assuming R43 Theorem 1 (every tensor `U` whose slice space contains a rank-2 matrix `P` with
nonzero kernel vector `k` satisfying `∀ X ∈ span(range U), X *ᵥ k ∈ range P` has rank `≤ 8`),
every quartic cone `T : Tensor3 ℝ 4 4 4` with rank-2 vertex `(T 3).rank = 2` satisfies
`HasRankLe T 8`. -/
theorem r43_theorem_two_rankTwo_cone_vertex_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (hcone : ∀ x₀ x₁ x₂ s : ℝ,
      (leafMatrix T ![x₀, x₁, x₂, s]).det = (leafMatrix T ![x₀, x₁, x₂, 0]).det)
    (hvertex : (T 3).rank = 2)
    (hR43Thm1 : ∀ U : Tensor3 ℝ 4 4 4,
      (∃ P ∈ Submodule.span ℝ (Set.range U), P.rank = 2 ∧
        ∃ k : Fin 4 → ℝ, k ≠ 0 ∧ P *ᵥ k = 0 ∧
          ∀ X ∈ Submodule.span ℝ (Set.range U), X *ᵥ k ∈ LinearMap.range P.mulVecLin) →
      HasRankLe U 8) :
    HasRankLe T 8 := by
  rcases cone_rankTwo_vertex_reduction_to_c21_or_rankEight T hcone hvertex with
    h8 | ⟨P, hback, _, _, _, _⟩
  · exact h8
  · obtain ⟨hPmem, hPrank, he3, hPe3, hincl, _⟩ := leafC21_transpose_r43_hypothesis P
    have ht : HasRankLe (c21TransposeTensor P) 8 :=
      hR43Thm1 (c21TransposeTensor P) ⟨c21ProjP, hPmem, hPrank, c21VecE3, he3, hPe3, hincl⟩
    exact hback (by simpa [c21TransposeTensor] using hasRankLe_transpose ht)

end Maxrank444.Real
