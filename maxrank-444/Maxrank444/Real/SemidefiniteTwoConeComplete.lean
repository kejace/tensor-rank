module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
import Maxrank444.Real.SemidefiniteTwoConeReduction
import Maxrank444.Real.SemidefiniteTwoConeVertexMode2
import Maxrank444.Real.SemidefiniteFiniteZerosClosure
import Maxrank444.Real.R60ConeVertexAndR43Thm2Closure
import Mathlib.Tactic

/-!
# Two-Cone Rank-3 Vertex Semidefinite Closure

Completes the purely algebraic reduction for a normalized non-degenerate non-ER
nonnegative-determinant `4 × 4 × 4` real tensor having two linearly independent
cone directions `p₁, p₂` with `(leafMatrix T p₁).rank = 3`:
- Case `(2,2)` eliminates the `w`-coefficients of `D, E, L, R` directly from
  constant sign, absence of a singular hyperplane, and non-ER, producing a
  rank-`≤ 1` slice.
- Case `(2,3)` uses `SemidefiniteTwoConeReduction.case23_second_direction` and
  `TwoConeVertexMode2.Parameters.hasRankLe_eight_of_equivalent_family` together
  with `semidefinite_finiteZeros_hasRankLe_eight`.
-/

noncomputable section
namespace Maxrank444.Real

open Matrix
open scoped BigOperators

set_option autoImplicit false

namespace SemidefiniteTwoConeComplete

/-! ### Section 0: Elementary Linear Algebra and Tensor Equivalence Helpers -/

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

private def blockDiag31 (P : Matrix (Fin 3) (Fin 3) ℝ) (a : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![P 0 0, P 0 1, P 0 2, 0; P 1 0, P 1 1, P 1 2, 0; P 2 0, P 2 1, P 2 2, 0; 0, 0, 0, a]

private theorem blockDiag31_mul (P Q : Matrix (Fin 3) (Fin 3) ℝ) (a b : ℝ) :
    blockDiag31 P a * blockDiag31 Q b = blockDiag31 (P * Q) (a * b) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [blockDiag31, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_three]

private theorem blockDiag31_det (P : Matrix (Fin 3) (Fin 3) ℝ) (a : ℝ) :
    (blockDiag31 P a).det = a * P.det := by
  rw [det_fin_four, Matrix.det_fin_three]; simp [blockDiag31]; ring

private theorem blockDiag31_row3 (P : Matrix (Fin 3) (Fin 3) ℝ) (C : Matrix (Fin 4) (Fin 4) ℝ) :
    (blockDiag31 P 1 * C) 3 = C 3 := by
  ext j
  simp [blockDiag31, Matrix.mul_apply, Fin.sum_univ_four]

private def sliceTransform3 (T : Tensor3 ℝ 4 4 4) (U : Matrix (Fin 3) (Fin 3) ℝ) :
    Tensor3 ℝ 4 4 4 := fun k => ∑ j, blockDiag31 Uᵀ 1 k j • T j

private theorem sliceTransform3_leafMatrix (T : Tensor3 ℝ 4 4 4) (U : Matrix (Fin 3) (Fin 3) ℝ)
    (z : Fin 3 → ℝ) (s : ℝ) :
    leafMatrix (sliceTransform3 T U) ![z 0, z 1, z 2, s] =
      leafMatrix T ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, s] := by
  ext i j
  simp [leafMatrix, sliceTransform3, blockDiag31, Matrix.mulVec, dotProduct,
    Fin.sum_univ_four, Fin.sum_univ_three]; ring

private theorem exists_invertible_last_row (p : Fin 4 → ℝ) (hp : p ≠ 0) :
    ∃ C : Matrix (Fin 4) (Fin 4) ℝ, C.det ≠ 0 ∧ C 3 = p := by
  obtain ⟨i₀, hi₀⟩ : ∃ i : Fin 4, p i ≠ 0 := by
    by_contra h; push Not at h; exact hp (funext h)
  fin_cases i₀
  · refine ⟨Matrix.of ![![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1], p], ?_, rfl⟩
    rw [det_fin_four]; simp; exact hi₀
  · refine ⟨Matrix.of ![![1, 0, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1], p], ?_, rfl⟩
    rw [det_fin_four]; simp; exact hi₀
  · refine ⟨Matrix.of ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 0, 1], p], ?_, rfl⟩
    rw [det_fin_four]; simp; exact hi₀
  · refine ⟨Matrix.of ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], p], ?_, rfl⟩
    rw [det_fin_four]; simp; exact hi₀

private theorem leafMatrix_lrc (T : Tensor3 ℝ 4 4 4) (L R C : Matrix (Fin 4) (Fin 4) ℝ)
    (x : Fin 4 → ℝ) :
    leafMatrix (fun k => L * (∑ j, C k j • T j) * R) x =
      L * leafMatrix T (x ᵥ* C) * R := by
  have h1 : leafMatrix (fun k => ∑ j, C k j • T j) x = leafMatrix T (x ᵥ* C) := by
    simp only [leafMatrix, Finset.smul_sum, smul_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← Finset.sum_smul]
    rfl
  rw [← h1]
  simp only [leafMatrix, Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_smul, Matrix.smul_mul]

private theorem hasRankLe_of_lrc (T S : Tensor3 ℝ 4 4 4) (L R C : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : L.det ≠ 0) (hR : R.det ≠ 0) (hC : C.det ≠ 0)
    (heq : ∀ k, L * (∑ j, C k j • T j) * R = S k) (hS : HasRankLe S 8) :
    HasRankLe T 8 := by
  have hmix : HasRankLe (fun k => ∑ j, C k j • T j) 8 := by
    have hback := hasRankLe_mul_right R⁻¹ (hasRankLe_mul_left L⁻¹ hS)
    convert hback using 1
    funext k
    rw [← heq k, ← Matrix.mul_assoc L⁻¹,
      Matrix.nonsing_inv_mul_cancel_left L _ (isUnit_iff_ne_zero.mpr hL),
      Matrix.mul_assoc, Matrix.mul_nonsing_inv R (isUnit_iff_ne_zero.mpr hR), Matrix.mul_one]
  have hback := hasRankLe_slice_map C⁻¹ hmix
  convert hback using 1
  funext k
  have hmul : (∑ j, C⁻¹ k j • (∑ l, C j l • T l)) = ∑ l, (C⁻¹ * C) k l • T l := by
    simp only [Finset.smul_sum, smul_smul, Matrix.mul_apply, Finset.sum_smul]
    rw [Finset.sum_comm]
  rw [hmul, Matrix.nonsing_inv_mul C (isUnit_iff_ne_zero.mpr hC)]
  simp [Matrix.one_apply]

private theorem lrc_comp (T S₁ : Tensor3 ℝ 4 4 4)
    (L₁ R₁ C₁ L₂ R₂ C₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (h1 : ∀ k, L₁ * (∑ j, C₁ k j • T j) * R₁ = S₁ k) (k : Fin 4) :
    (L₂ * L₁) * (∑ j, (C₂ * C₁) k j • T j) * (R₁ * R₂) =
      L₂ * (∑ l, C₂ k l • S₁ l) * R₂ := by
  have hsum : ∑ l, C₂ k l • S₁ l = L₁ * (∑ j, (C₂ * C₁) k j • T j) * R₁ := by
    simp_rw [← h1]
    have hmul : ∑ l, C₂ k l • (∑ j, C₁ l j • T j) = ∑ j, (C₂ * C₁) k j • T j := by
      simp only [Finset.smul_sum, smul_smul, Matrix.mul_apply, Finset.sum_smul]
      rw [Finset.sum_comm]
    rw [← hmul]
    simp only [Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_smul, Matrix.smul_mul]
  rw [hsum]
  simp only [Matrix.mul_assoc]

/-- Context carried through all explicit `(L, R, C)` reductions from `T` (or `Tᵀ`). -/
private structure ReductionData (T T₀ S : Tensor3 ℝ 4 4 4) (p₁ p₂ : Fin 4 → ℝ) where
  L : Matrix (Fin 4) (Fin 4) ℝ
  R : Matrix (Fin 4) (Fin 4) ℝ
  C : Matrix (Fin 4) (Fin 4) ℝ
  hL : L.det ≠ 0
  hR : R.det ≠ 0
  hC : C.det ≠ 0
  hC3 : C 3 = p₁
  heq : ∀ k, L * (∑ j, C k j • T₀ j) * R = S k
  hdet0 : ∀ x, (leafMatrix T₀ x).det = (leafMatrix T x).det
  hback0 : HasRankLe T₀ 8 → HasRankLe T 8

private theorem ReductionData.det_eq {T T₀ S : Tensor3 ℝ 4 4 4} {p₁ p₂ : Fin 4 → ℝ}
    (d : ReductionData T T₀ S p₁ p₂) (x : Fin 4 → ℝ) :
    (leafMatrix S x).det = (d.L.det * d.R.det) * (leafMatrix T (x ᵥ* d.C)).det := by
  have hleaf : leafMatrix S x = d.L * leafMatrix T₀ (x ᵥ* d.C) * d.R := by
    rw [← leafMatrix_lrc]
    congr 1
    funext k
    exact (d.heq k).symm
  rw [hleaf, Matrix.det_mul, Matrix.det_mul, d.hdet0]
  ring

private theorem ReductionData.hasRankLe_back {T T₀ S : Tensor3 ℝ 4 4 4} {p₁ p₂ : Fin 4 → ℝ}
    (d : ReductionData T T₀ S p₁ p₂) (hS : HasRankLe S 8) : HasRankLe T 8 :=
  d.hback0 (hasRankLe_of_lrc T₀ S d.L d.R d.C d.hL d.hR d.hC d.heq hS)

private theorem ReductionData.no_singular_hyperplane {T T₀ S : Tensor3 ℝ 4 4 4} {p₁ p₂ : Fin 4 → ℝ}
    (d : ReductionData T T₀ S p₁ p₂) (hnd : ¬ IsDegenerateSemidefinite T)
    (ψ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) :
    ¬ (∀ x : Fin 4 → ℝ, ψ x = 0 → (leafMatrix S x).det = 0) := by
  intro hψ
  let φ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
    { toFun := fun y => ψ (y ᵥ* d.C⁻¹)
      map_add' := fun y z => by simp [Matrix.add_vecMul]
      map_smul' := fun r y => by simp [Matrix.smul_vecMul] }
  apply SemidefiniteTwoConeReduction.not_singular_hyperplane T hnd φ
  intro y hy
  have h0 := hψ (y ᵥ* d.C⁻¹) hy
  rw [d.det_eq, Matrix.vecMul_vecMul,
    Matrix.nonsing_inv_mul d.C (isUnit_iff_ne_zero.mpr d.hC), Matrix.vecMul_one] at h0
  exact (mul_eq_zero.mp h0).resolve_left (mul_ne_zero d.hL d.hR)

private theorem ReductionData.not_sq_quadric {T T₀ S : Tensor3 ℝ 4 4 4} {p₁ p₂ : Fin 4 → ℝ}
    (d : ReductionData T T₀ S p₁ p₂)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T))
    (hner : ¬ IsEverywhereRepeatedNormalized T)
    (c : ℝ) (Q : Matrix (Fin 4) (Fin 4) ℝ) :
    ¬ (∀ x : Fin 4 → ℝ, (leafMatrix S x).det = c * (x ⬝ᵥ (Q *ᵥ x)) ^ 2) := by
  intro hsq
  apply hner
  let sc := d.L.det * d.R.det
  have hsc : sc ≠ 0 := mul_ne_zero d.hL d.hR
  refine isEverywhereRepeatedNormalized_of_det_eq_sq_quadric T h1
    (d.C⁻¹ * Q * (d.C⁻¹)ᵀ) (c / sc) fun y => ?_
  have h0 := hsq (y ᵥ* d.C⁻¹)
  rw [d.det_eq, Matrix.vecMul_vecMul,
    Matrix.nonsing_inv_mul d.C (isUnit_iff_ne_zero.mpr d.hC), Matrix.vecMul_one] at h0
  have hq : (y ᵥ* d.C⁻¹) ⬝ᵥ (Q *ᵥ (y ᵥ* d.C⁻¹)) =
      y ⬝ᵥ ((d.C⁻¹ * Q * (d.C⁻¹)ᵀ) *ᵥ y) := by
    rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec,
      Matrix.mulVec_transpose]
    exact (Matrix.dotProduct_mulVec y d.C⁻¹ (Q *ᵥ (y ᵥ* d.C⁻¹))).symm
  rw [hq] at h0
  field_simp [hsc]
  linarith

private theorem ReductionData.exists_det_ne_zero {T T₀ S : Tensor3 ℝ 4 4 4} {p₁ p₂ : Fin 4 → ℝ}
    (d : ReductionData T T₀ S p₁ p₂)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T)) :
    ∃ x : Fin 4 → ℝ, (leafMatrix S x).det ≠ 0 := by
  obtain ⟨y, hy⟩ := SemidefiniteTwoConeReduction.exists_det_one T h1
  refine ⟨y ᵥ* d.C⁻¹, ?_⟩
  rw [d.det_eq, Matrix.vecMul_vecMul,
    Matrix.nonsing_inv_mul d.C (isUnit_iff_ne_zero.mpr d.hC), Matrix.vecMul_one, hy, mul_one]
  exact mul_ne_zero d.hL d.hR

private theorem ReductionData.cone_last {T T₀ S : Tensor3 ℝ 4 4 4} {p₁ p₂ : Fin 4 → ℝ}
    (d : ReductionData T T₀ S p₁ p₂)
    (hc1 : ∀ (x : Fin 4 → ℝ) (s : ℝ), (leafMatrix T (x + s • p₁)).det = (leafMatrix T x).det)
    (x₀ x₁ x₂ s : ℝ) :
    (leafMatrix S ![x₀, x₁, x₂, s]).det = (leafMatrix S ![x₀, x₁, x₂, 0]).det := by
  have hx : (![x₀, x₁, x₂, s] : Fin 4 → ℝ) = ![x₀, x₁, x₂, 0] + s • Pi.single 3 1 := by
    ext i; fin_cases i <;> simp
  have hp : (Pi.single 3 (1 : ℝ) : Fin 4 → ℝ) ᵥ* d.C = p₁ := by
    ext j; simp [Matrix.vecMul, dotProduct, Fin.sum_univ_four, d.hC3]
  rw [hx, d.det_eq, d.det_eq, Matrix.add_vecMul, Matrix.smul_vecMul, hp, hc1]

private theorem ReductionData.second_cone_dir {T T₀ S : Tensor3 ℝ 4 4 4} {p₁ p₂ : Fin 4 → ℝ}
    (d : ReductionData T T₀ S p₁ p₂)
    (hli : LinearIndependent ℝ ![p₁, p₂])
    (hc2 : ∀ (x : Fin 4 → ℝ) (s : ℝ), (leafMatrix T (x + s • p₂)).det = (leafMatrix T x).det) :
    ∃ q : Fin 4 → ℝ, (q 0 ≠ 0 ∨ q 1 ≠ 0 ∨ q 2 ≠ 0) ∧
      ∀ (x : Fin 4 → ℝ) (t : ℝ), (leafMatrix S (x + t • q)).det = (leafMatrix S x).det := by
  let q : Fin 4 → ℝ := p₂ ᵥ* d.C⁻¹
  have hqC : q ᵥ* d.C = p₂ := by
    dsimp [q]
    rw [Matrix.vecMul_vecMul, Matrix.nonsing_inv_mul d.C (isUnit_iff_ne_zero.mpr d.hC),
      Matrix.vecMul_one]
  refine ⟨q, ?_, fun x t => ?_⟩
  · by_contra h0
    push Not at h0
    have hq3 : q = q 3 • Pi.single 3 1 := by
      ext i; fin_cases i <;> simp [h0.1, h0.2.1, h0.2.2]
    have hp2 : p₂ = q 3 • p₁ := by
      rw [← hqC, hq3, Matrix.smul_vecMul]
      ext j; simp [d.hC3]
    have hsum : ∑ i : Fin 2, (![-q 3, (1 : ℝ)] : Fin 2 → ℝ) i • (![p₁, p₂] : Fin 2 → Fin 4 → ℝ) i = 0 := by
      simp [Fin.sum_univ_two, hp2]
    have h1 := Fintype.linearIndependent_iff.mp hli ![-q 3, 1] hsum 1
    norm_num at h1
  · rw [d.det_eq, d.det_eq, Matrix.add_vecMul, Matrix.smul_vecMul, hqC, hc2]

private def ReductionData.lr {T T₀ S : Tensor3 ℝ 4 4 4} {p₁ p₂ : Fin 4 → ℝ}
    (d : ReductionData T T₀ S p₁ p₂) (L₂ R₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (hL₂ : L₂.det ≠ 0) (hR₂ : R₂.det ≠ 0) :
    ReductionData T T₀ (fun k => L₂ * S k * R₂) p₁ p₂ where
  L := L₂ * d.L
  R := d.R * R₂
  C := d.C
  hL := by rw [Matrix.det_mul]; exact mul_ne_zero hL₂ d.hL
  hR := by rw [Matrix.det_mul]; exact mul_ne_zero d.hR hR₂
  hC := d.hC
  hC3 := d.hC3
  heq k := by
    have h := lrc_comp T₀ S d.L d.R d.C L₂ R₂ 1 d.heq k
    simpa [Matrix.one_mul, Matrix.one_apply] using h
  hdet0 := d.hdet0
  hback0 := d.hback0

private def ReductionData.slice3 {T T₀ S : Tensor3 ℝ 4 4 4} {p₁ p₂ : Fin 4 → ℝ}
    (d : ReductionData T T₀ S p₁ p₂) (U : Matrix (Fin 3) (Fin 3) ℝ) (hU : U.det ≠ 0) :
    ReductionData T T₀ (sliceTransform3 S U) p₁ p₂ where
  L := d.L
  R := d.R
  C := blockDiag31 Uᵀ 1 * d.C
  hL := d.hL
  hR := d.hR
  hC := by
    rw [Matrix.det_mul, blockDiag31_det, one_mul, Matrix.det_transpose]
    exact mul_ne_zero hU d.hC
  hC3 := by rw [blockDiag31_row3, d.hC3]
  heq k := by
    have h := lrc_comp T₀ S d.L d.R d.C 1 1 (blockDiag31 Uᵀ 1) d.heq k
    simpa [sliceTransform3] using h
  hdet0 := d.hdet0
  hback0 := d.hback0

/-! ### Section 1: Case `(2,2)` Elementary Elimination and Rank-1 Slice Closure -/

private theorem linear_coeff_eq_zero_of_quad_nonneg (k l : ℝ)
    (h : ∀ ε : ℝ, 0 ≤ k * ε + l * ε ^ 2) : k = 0 := by
  by_contra hk
  let D : ℝ := 2 * |l| + 2
  have hD : 0 < D := by dsimp [D]; linarith [abs_nonneg l]
  have hε := h (-k / D)
  have hval : D ^ 2 * (k * (-k / D) + l * (-k / D) ^ 2) = k ^ 2 * (l - D) := by
    field_simp [hD.ne']; ring
  have hneg : k ^ 2 * (l - D) < 0 := by
    have hl : l - D ≤ -2 := by dsimp [D]; linarith [le_abs_self l, abs_nonneg l]
    nlinarith [sq_pos_of_ne_zero hk]
  have hpos : 0 ≤ D ^ 2 * (k * (-k / D) + l * (-k / D) ^ 2) :=
    mul_nonneg (sq_nonneg D) hε
  linarith

/-- If `(P₁ + w M₁)(P₂ + w M₂)` has constant sign, no linear factor in `(u, v)`,
and is not a scalar multiple of `(P₁ + w M₁)²`, then `M₁ = 0`. -/
private theorem case22_linear_coeff_eq_zero (a₁ b₁ c₁ m₁ n₁ a₂ b₂ c₂ m₂ n₂ sgn : ℝ)
    (hsgn : sgn ≠ 0)
    (hsign : ∀ u v w : ℝ,
      0 ≤ sgn * ((a₁ * u ^ 2 + b₁ * u * v + c₁ * v ^ 2 + w * (m₁ * u + n₁ * v)) *
                 (a₂ * u ^ 2 + b₂ * u * v + c₂ * v ^ 2 + w * (m₂ * u + n₂ * v))))
    (hlin : ∀ α β : ℝ, ¬ (∀ u v w : ℝ, α * u + β * v = 0 →
      (a₁ * u ^ 2 + b₁ * u * v + c₁ * v ^ 2 + w * (m₁ * u + n₁ * v)) *
      (a₂ * u ^ 2 + b₂ * u * v + c₂ * v ^ 2 + w * (m₂ * u + n₂ * v)) = 0))
    (hprop : ¬ ∃ c : ℝ, ∀ u v w : ℝ,
      a₂ * u ^ 2 + b₂ * u * v + c₂ * v ^ 2 + w * (m₂ * u + n₂ * v) =
      c * (a₁ * u ^ 2 + b₁ * u * v + c₁ * v ^ 2 + w * (m₁ * u + n₁ * v))) :
    m₁ = 0 ∧ n₁ = 0 := by
  by_contra hmn
  have hR : 0 < m₁ ^ 2 + n₁ ^ 2 := by
    rcases not_and_or.mp hmn with hm | hn
    · nlinarith [sq_pos_of_ne_zero hm, sq_nonneg n₁]
    · nlinarith [sq_nonneg m₁, sq_pos_of_ne_zero hn]
  let R : ℝ := m₁ ^ 2 + n₁ ^ 2
  have hRne : R ≠ 0 := hR.ne'
  have hdet_rel (u v : ℝ) (hM : m₁ * u + n₁ * v ≠ 0) :
      (a₂ * u ^ 2 + b₂ * u * v + c₂ * v ^ 2) * (m₁ * u + n₁ * v) =
      (a₁ * u ^ 2 + b₁ * u * v + c₁ * v ^ 2) * (m₂ * u + n₂ * v) := by
    let P₁ := a₁ * u ^ 2 + b₁ * u * v + c₁ * v ^ 2
    let M₁ := m₁ * u + n₁ * v
    let P₂ := a₂ * u ^ 2 + b₂ * u * v + c₂ * v ^ 2
    let M₂ := m₂ * u + n₂ * v
    let w₀ := -P₁ / M₁
    have hq : ∀ ε : ℝ, 0 ≤ (sgn * M₁ * (P₂ + w₀ * M₂)) * ε + (sgn * M₁ * M₂) * ε ^ 2 := by
      intro ε
      have h1 := hsign u v (w₀ + ε)
      have heq : sgn * ((P₁ + (w₀ + ε) * M₁) * (P₂ + (w₀ + ε) * M₂)) =
          (sgn * M₁ * (P₂ + w₀ * M₂)) * ε + (sgn * M₁ * M₂) * ε ^ 2 := by
        have hM1 : M₁ ≠ 0 := hM
        dsimp [w₀]; field_simp [hM1]; ring
      linarith
    have hk := linear_coeff_eq_zero_of_quad_nonneg _ _ hq
    have hA : P₂ + w₀ * M₂ = 0 :=
      (mul_eq_zero.mp hk).resolve_left (mul_ne_zero hsgn hM)
    have hM1 : M₁ ≠ 0 := hM
    dsimp [w₀] at hA
    field_simp [hM1] at hA
    linarith
  let α₂ := m₂ * m₁ + n₂ * n₁
  let β₂ := -m₂ * n₁ + n₂ * m₁
  let p₁ := a₁ * m₁ ^ 2 + b₁ * m₁ * n₁ + c₁ * n₁ ^ 2
  let q₁ := -2 * a₁ * m₁ * n₁ + b₁ * (m₁ ^ 2 - n₁ ^ 2) + 2 * c₁ * m₁ * n₁
  let r₁ := a₁ * n₁ ^ 2 - b₁ * m₁ * n₁ + c₁ * m₁ ^ 2
  let p₂ := a₂ * m₁ ^ 2 + b₂ * m₁ * n₁ + c₂ * n₁ ^ 2
  let q₂ := -2 * a₂ * m₁ * n₁ + b₂ * (m₁ ^ 2 - n₁ ^ 2) + 2 * c₂ * m₁ * n₁
  let r₂ := a₂ * n₁ ^ 2 - b₂ * m₁ * n₁ + c₂ * m₁ ^ 2
  have hpoly (y : ℝ) :
      (p₂ + q₂ * y + r₂ * y ^ 2) * R = (p₁ + q₁ * y + r₁ * y ^ 2) * (α₂ + β₂ * y) := by
    have hM : m₁ * (m₁ - n₁ * y) + n₁ * (n₁ + m₁ * y) ≠ 0 := by
      have : m₁ * (m₁ - n₁ * y) + n₁ * (n₁ + m₁ * y) = R := by dsimp [R]; ring
      rw [this]; exact hRne
    have h := hdet_rel (m₁ - n₁ * y) (n₁ + m₁ * y) hM
    dsimp [R, α₂, β₂, p₁, q₁, r₁, p₂, q₂, r₂] at h ⊢
    linear_combination h
  have h0 := hpoly 0; have h1 := hpoly 1; have hm1 := hpoly (-1); have h2 := hpoly 2
  have hA0 : p₂ * R = p₁ * α₂ := by linarith
  have hA1 : q₂ * R = q₁ * α₂ + p₁ * β₂ := by linarith
  have hA2 : r₂ * R = r₁ * α₂ + q₁ * β₂ := by linarith
  have hA3 : r₁ * β₂ = 0 := by linarith
  rcases mul_eq_zero.mp hA3 with hr1 | hβ2
  · apply hlin m₁ n₁
    intro u v w huv
    have hP1 : R ^ 2 * (a₁ * u ^ 2 + b₁ * u * v + c₁ * v ^ 2) =
        r₁ * (-n₁ * u + m₁ * v) ^ 2 +
        (m₁ * u + n₁ * v) *
          (p₁ * (m₁ * u + n₁ * v) + q₁ * (-n₁ * u + m₁ * v)) := by
      dsimp [R, p₁, q₁, r₁]; ring
    rw [hr1, huv] at hP1
    have hP10 : a₁ * u ^ 2 + b₁ * u * v + c₁ * v ^ 2 = 0 :=
      (mul_eq_zero.mp (by simpa using hP1)).resolve_left (pow_ne_zero 2 hRne)
    rw [hP10, huv]; ring
  · apply hprop
    refine ⟨α₂ / R, fun u v w => ?_⟩
    have hM2 : R * (m₂ * u + n₂ * v) = α₂ * (m₁ * u + n₁ * v) + β₂ * (-n₁ * u + m₁ * v) := by
      dsimp [R, α₂, β₂]; ring
    have hP1id : R ^ 2 * (a₁ * u ^ 2 + b₁ * u * v + c₁ * v ^ 2) =
        p₁ * (m₁ * u + n₁ * v) ^ 2 + q₁ * (m₁ * u + n₁ * v) * (-n₁ * u + m₁ * v) +
        r₁ * (-n₁ * u + m₁ * v) ^ 2 := by
      dsimp [R, p₁, q₁, r₁]; ring
    have hP2id : R ^ 2 * (a₂ * u ^ 2 + b₂ * u * v + c₂ * v ^ 2) =
        p₂ * (m₁ * u + n₁ * v) ^ 2 + q₂ * (m₁ * u + n₁ * v) * (-n₁ * u + m₁ * v) +
        r₂ * (-n₁ * u + m₁ * v) ^ 2 := by
      dsimp [R, p₂, q₂, r₂]; ring
    simp only [hβ2, mul_zero, zero_mul, add_zero] at hM2 hA1 hA2
    have hgoal : R ^ 3 * (a₂ * u ^ 2 + b₂ * u * v + c₂ * v ^ 2 + w * (m₂ * u + n₂ * v)) =
        R ^ 2 * α₂ * (a₁ * u ^ 2 + b₁ * u * v + c₁ * v ^ 2 + w * (m₁ * u + n₁ * v)) := by
      linear_combination R * hP2id - α₂ * hP1id + R ^ 2 * w * hM2 +
        (m₁ * u + n₁ * v) ^ 2 * hA0 + (m₁ * u + n₁ * v) * (-n₁ * u + m₁ * v) * hA1 +
        (-n₁ * u + m₁ * v) ^ 2 * hA2
    have hcancel : R * (a₂ * u ^ 2 + b₂ * u * v + c₂ * v ^ 2 + w * (m₂ * u + n₂ * v)) =
        α₂ * (a₁ * u ^ 2 + b₁ * u * v + c₁ * v ^ 2 + w * (m₁ * u + n₁ * v)) :=
      sub_eq_zero.mp ((mul_eq_zero.mp (show R ^ 2 * (R * (a₂ * u ^ 2 + b₂ * u * v + c₂ * v ^ 2 +
        w * (m₂ * u + n₂ * v)) -
        α₂ * (a₁ * u ^ 2 + b₁ * u * v + c₁ * v ^ 2 + w * (m₁ * u + n₁ * v))) = 0 by
        linear_combination hgoal)).resolve_left (pow_ne_zero 2 hRne))
    field_simp [hRne]
    linarith

private theorem det_case22_identity (u v s H r1 r2 L R D E N : ℝ) :
    (!![s + H - r1 * v, r1 * u, L, u;
        -r2 * v, s + H + r2 * u, R, v;
        D, E, s + N, 0;
        -v, u, 0, 0] : Matrix (Fin 4) (Fin 4) ℝ).det =
      (u * D + v * E) * (v * L - u * R) := by
  rw [det_fin_four]; simp; ring

private theorem case22_hasRankLe_eight {T T₀ S : Tensor3 ℝ 4 4 4} {p₁ p₂ : Fin 4 → ℝ}
    (d : ReductionData T T₀ S p₁ p₂)
    (hnn : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T x).det)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T))
    (hnd : ¬ IsDegenerateSemidefinite T)
    (hner : ¬ IsEverywhereRepeatedNormalized T)
    (h3 : S 3 = Matrix.diagonal ![1, 1, 1, 0])
    (hd : ∀ z : Fin 3 → ℝ, leafMatrix S ![z 0, z 1, z 2, 0] 3 3 = 0)
    (hb : ∀ z : Fin 3 → ℝ, (fun i : Fin 3 => leafMatrix S ![z 0, z 1, z 2, 0] i.castSucc 3) =
      ![z 0, z 1, 0])
    (hc : ∀ z : Fin 3 → ℝ, (fun j : Fin 3 => leafMatrix S ![z 0, z 1, z 2, 0] 3 j.castSucc) =
      ![-z 1, z 0, 0])
    (hcAb : ∀ z : Fin 3 → ℝ,
      let M := leafMatrix S ![z 0, z 1, z 2, 0]
      (fun j : Fin 3 => M 3 j.castSucc) ⬝ᵥ
        ((M.submatrix Fin.castSucc Fin.castSucc) *ᵥ (fun i : Fin 3 => M i.castSucc 3)) = 0) :
    HasRankLe T 8 := by
  have heval (u v w : ℝ) :
      (-v) * ((u * S 0 0 0 + v * S 1 0 0 + w * S 2 0 0) * u +
              (u * S 0 0 1 + v * S 1 0 1 + w * S 2 0 1) * v) +
      u * ((u * S 0 1 0 + v * S 1 1 0 + w * S 2 1 0) * u +
           (u * S 0 1 1 + v * S 1 1 1 + w * S 2 1 1) * v) = 0 := by
    have h := hcAb ![u, v, w]; dsimp only at h
    rw [hb ![u, v, w], hc ![u, v, w]] at h
    simp [dotProduct, Matrix.mulVec, Fin.sum_univ_three, leafMatrix, Fin.sum_univ_four] at h
    linear_combination h
  have h100 := heval 1 0 0; have h010 := heval 0 1 0
  have h110 := heval 1 1 0; have h1m10 := heval 1 (-1) 0
  have h101 := heval 1 0 1; have h011 := heval 0 1 1; have h111 := heval 1 1 1
  have e1 : S 0 1 0 = 0 := by linarith
  have e2 : S 1 0 1 = 0 := by linarith
  have e3 : S 2 1 0 = 0 := by linarith
  have e4 : S 2 0 1 = 0 := by linarith
  have e5 : S 0 0 0 = S 0 1 1 + S 1 1 0 := by linarith
  have e6 : S 0 0 1 = S 1 1 1 - S 1 0 0 := by linarith
  have e7 : S 2 0 0 = S 2 1 1 := by linarith
  let Q₁ (u v w : ℝ) : ℝ :=
    S 0 2 0 * u ^ 2 + (S 1 2 0 + S 0 2 1) * u * v + S 1 2 1 * v ^ 2 +
      w * (S 2 2 0 * u + S 2 2 1 * v)
  let Q₂ (u v w : ℝ) : ℝ :=
    -S 0 1 2 * u ^ 2 + (S 0 0 2 - S 1 1 2) * u * v + S 1 0 2 * v ^ 2 +
      w * (-S 2 1 2 * u + S 2 0 2 * v)
  have hdet (u v w s : ℝ) : (leafMatrix S ![u, v, w, s]).det = Q₁ u v w * Q₂ u v w := by
    have hbd (i : Fin 3) : u * S 0 i.castSucc 3 + v * S 1 i.castSucc 3 + w * S 2 i.castSucc 3 =
        (![u, v, 0] : Fin 3 → ℝ) i := by
      have := congrFun (hb ![u, v, w]) i; simpa [leafMatrix, Fin.sum_univ_four] using this
    have hcd (j : Fin 3) : u * S 0 3 j.castSucc + v * S 1 3 j.castSucc + w * S 2 3 j.castSucc =
        (![-v, u, 0] : Fin 3 → ℝ) j := by
      have := congrFun (hc ![u, v, w]) j; simpa [leafMatrix, Fin.sum_univ_four] using this
    have h33 : u * S 0 3 3 + v * S 1 3 3 + w * S 2 3 3 = 0 := by
      simpa [leafMatrix, Fin.sum_univ_four] using hd ![u, v, w]
    let H := (S 0 1 1 + S 1 1 0) * u + S 1 1 1 * v + S 2 1 1 * w
    let r1 := S 1 1 1 - S 1 0 0; let r2 := -S 1 1 0
    have hmat : leafMatrix S ![u, v, w, s] =
        !![s + H - r1 * v, r1 * u, u * S 0 0 2 + v * S 1 0 2 + w * S 2 0 2, u;
           -r2 * v, s + H + r2 * u, u * S 0 1 2 + v * S 1 1 2 + w * S 2 1 2, v;
           u * S 0 2 0 + v * S 1 2 0 + w * S 2 2 0,
           u * S 0 2 1 + v * S 1 2 1 + w * S 2 2 1,
           s + (u * S 0 2 2 + v * S 1 2 2 + w * S 2 2 2), 0;
           -v, u, 0, 0] := by
      ext i j; fin_cases i <;> fin_cases j <;>
        simp [H, r1, r2, leafMatrix, h3, Fin.sum_univ_four, e1, e2, e3, e4, e5, e6, e7,
          show u * S 0 0 3 + v * S 1 0 3 + w * S 2 0 3 = u from hbd 0,
          show u * S 0 1 3 + v * S 1 1 3 + w * S 2 1 3 = v from hbd 1,
          show u * S 0 2 3 + v * S 1 2 3 + w * S 2 2 3 = 0 from hbd 2,
          show u * S 0 3 0 + v * S 1 3 0 + w * S 2 3 0 = -v from hcd 0,
          show u * S 0 3 1 + v * S 1 3 1 + w * S 2 3 1 = u from hcd 1,
          show u * S 0 3 2 + v * S 1 3 2 + w * S 2 3 2 = 0 from hcd 2, h33] <;> ring
    rw [hmat, det_case22_identity]; dsimp [Q₁, Q₂]; ring
  let sgn : ℝ := (d.L.det * d.R.det)⁻¹
  have hsgn : sgn ≠ 0 := inv_ne_zero (mul_ne_zero d.hL d.hR)
  have hsign (u v w : ℝ) : 0 ≤ sgn * (Q₁ u v w * Q₂ u v w) := by
    rw [← hdet u v w 0, d.det_eq]
    dsimp [sgn]
    rw [← mul_assoc, inv_mul_cancel₀ (mul_ne_zero d.hL d.hR), one_mul]
    exact hnn _
  have hlin (α β : ℝ) : ¬ (∀ u v w : ℝ, α * u + β * v = 0 → Q₁ u v w * Q₂ u v w = 0) := by
    intro h0
    let ψ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
      { toFun := fun x => α * x 0 + β * x 1
        map_add' := fun x y => by simp; ring
        map_smul' := fun r x => by simp; ring }
    apply d.no_singular_hyperplane hnd ψ
    intro x hx
    have hvec : x = ![x 0, x 1, x 2, x 3] := by ext i; fin_cases i <;> rfl
    rw [hvec, hdet]
    exact h0 (x 0) (x 1) (x 2) hx
  have hnot_prop1 : ¬ ∃ c : ℝ, ∀ u v w : ℝ, Q₂ u v w = c * Q₁ u v w := by
    rintro ⟨c, hc⟩
    let M₁ : Matrix (Fin 4) (Fin 4) ℝ :=
      !![S 0 2 0, S 1 2 0 + S 0 2 1, S 2 2 0, 0;
         0, S 1 2 1, S 2 2 1, 0;
         0, 0, 0, 0;
         0, 0, 0, 0]
    apply d.not_sq_quadric h1 hner c M₁
    intro x
    have hvec : x = ![x 0, x 1, x 2, x 3] := by ext i; fin_cases i <;> rfl
    rw [hvec, hdet, hc]
    have hq : ![x 0, x 1, x 2, x 3] ⬝ᵥ (M₁ *ᵥ ![x 0, x 1, x 2, x 3]) = Q₁ (x 0) (x 1) (x 2) := by
      simp [M₁, Q₁, dotProduct, Matrix.mulVec, Fin.sum_univ_four]; ring
    rw [hq]; ring
  have hnot_prop2 : ¬ ∃ c : ℝ, ∀ u v w : ℝ, Q₁ u v w = c * Q₂ u v w := by
    rintro ⟨c, hc⟩
    let M₂ : Matrix (Fin 4) (Fin 4) ℝ :=
      !![-S 0 1 2, S 0 0 2 - S 1 1 2, -S 2 1 2, 0;
         0, S 1 0 2, S 2 0 2, 0;
         0, 0, 0, 0;
         0, 0, 0, 0]
    apply d.not_sq_quadric h1 hner c M₂
    intro x
    have hvec : x = ![x 0, x 1, x 2, x 3] := by ext i; fin_cases i <;> rfl
    rw [hvec, hdet, hc]
    have hq : ![x 0, x 1, x 2, x 3] ⬝ᵥ (M₂ *ᵥ ![x 0, x 1, x 2, x 3]) = Q₂ (x 0) (x 1) (x 2) := by
      simp [M₂, Q₂, dotProduct, Matrix.mulVec, Fin.sum_univ_four]; ring
    rw [hq]; ring
  obtain ⟨hDw, hEw⟩ := case22_linear_coeff_eq_zero
    (S 0 2 0) (S 1 2 0 + S 0 2 1) (S 1 2 1) (S 2 2 0) (S 2 2 1)
    (-S 0 1 2) (S 0 0 2 - S 1 1 2) (S 1 0 2) (-S 2 1 2) (S 2 0 2)
    sgn hsgn hsign hlin hnot_prop1
  obtain ⟨hRw', hLw⟩ := case22_linear_coeff_eq_zero
    (-S 0 1 2) (S 0 0 2 - S 1 1 2) (S 1 0 2) (-S 2 1 2) (S 2 0 2)
    (S 0 2 0) (S 1 2 0 + S 0 2 1) (S 1 2 1) (S 2 2 0) (S 2 2 1)
    sgn hsgn
    (fun u v w => by have h := hsign u v w; dsimp only [Q₁, Q₂] at h; linarith)
    (fun α β h0 => hlin α β fun u v w huv => by
      have h := h0 u v w huv; dsimp only [Q₁, Q₂]; linarith)
    hnot_prop2
  have hRw : S 2 1 2 = 0 := by linarith
  have hb2 (i : Fin 3) : S 2 i.castSucc 3 = 0 := by
    have := congrFun (hb ![0, 0, 1]) i; fin_cases i <;> simpa [leafMatrix, Fin.sum_univ_four] using this
  have hc2 (j : Fin 3) : S 2 3 j.castSucc = 0 := by
    have := congrFun (hc ![0, 0, 1]) j; fin_cases j <;> simpa [leafMatrix, Fin.sum_univ_four] using this
  have hd2 : S 2 3 3 = 0 := by simpa [leafMatrix, Fin.sum_univ_four] using hd ![0, 0, 1]
  have hS2 : leafMatrix S ![0, 0, 1, -S 2 1 1] =
      Matrix.vecMulVec ![0, 0, S 2 2 2 - S 2 1 1, 0] ![0, 0, 1, 0] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [leafMatrix, h3, Fin.sum_univ_four, Matrix.vecMulVec, e3, e4, e7, hDw, hEw, hLw, hRw,
        show S 2 0 3 = 0 from hb2 0, show S 2 1 3 = 0 from hb2 1, show S 2 2 3 = 0 from hb2 2,
        show S 2 3 0 = 0 from hc2 0, show S 2 3 1 = 0 from hc2 1, show S 2 3 2 = 0 from hc2 2, hd2]
    ring
  apply d.hasRankLe_back
  apply rankLeOne_any_mode_hasRankLe_eight S
  refine Or.inl ⟨![0, 0, 1, -S 2 1 1], by intro h; simpa using congrFun h 2, ?_⟩
  rw [hS2]
  exact Matrix.rank_vecMulVec_le _ _

/-! ### Section 2: Case `(2,3)` Second-Direction Elimination and Mode-2 Closure -/

private theorem det_case23_identity (u v w s α β γ δ e f g h i L R N : ℝ) :
    (!![s + (α + γ) * u + δ * v + e * w, (β - δ) * u + f * w, L, u;
        α * v + g * w, s + γ * u + β * v + h * w, R, v;
        -g * u + i * v, (e - h - i) * u + f * v, s + N, 0;
        -v, u, w, 0] : Matrix (Fin 4) (Fin 4) ℝ).det =
      (g * u ^ 2 + (h - e) * u * v - f * v ^ 2) *
      (u * R - v * L + w * N - γ * u * w - δ * v * w + (i - e) * w ^ 2) := by
  rw [det_fin_four]; simp; ring

private theorem binary_definite_of_no_hyperplane {T T₀ S : Tensor3 ℝ 4 4 4} {p₁ p₂ : Fin 4 → ℝ}
    (d : ReductionData T T₀ S p₁ p₂) (hnd : ¬ IsDegenerateSemidefinite T)
    (a b c : ℝ) (G : ℝ → ℝ → ℝ → ℝ)
    (hdet : ∀ u v w s : ℝ, (leafMatrix S ![u, v, w, s]).det =
      (a * u ^ 2 + b * u * v + c * v ^ 2) * G u v w) :
    ∀ u₀ v₀ : ℝ, a * u₀ ^ 2 + b * u₀ * v₀ + c * v₀ ^ 2 = 0 → u₀ = 0 ∧ v₀ = 0 := by
  intro u₀ v₀ hF0
  by_contra hne
  have huv : u₀ ≠ 0 ∨ v₀ ≠ 0 := not_and_or.mp hne
  let ψ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
    { toFun := fun x => v₀ * x 0 - u₀ * x 1
      map_add' := fun x y => by simp; ring
      map_smul' := fun r x => by simp; ring }
  apply d.no_singular_hyperplane hnd ψ
  intro x hx
  have hvec : x = ![x 0, x 1, x 2, x 3] := by ext i; fin_cases i <;> rfl
  rw [hvec, hdet]
  have hx' : v₀ * x 0 = u₀ * x 1 := sub_eq_zero.mp hx
  have hFx : a * (x 0) ^ 2 + b * (x 0) * (x 1) + c * (x 1) ^ 2 = 0 := by
    rcases huv with hu | hv
    · exact (mul_eq_zero.mp (show u₀ ^ 2 * (a * (x 0) ^ 2 + b * (x 0) * (x 1) + c * (x 1) ^ 2) = 0 by
        linear_combination (x 0) ^ 2 * hF0 -
          (b * u₀ * x 0 + c * (u₀ * x 1 + v₀ * x 0)) * hx')).resolve_left (pow_ne_zero 2 hu)
    · exact (mul_eq_zero.mp (show v₀ ^ 2 * (a * (x 0) ^ 2 + b * (x 0) * (x 1) + c * (x 1) ^ 2) = 0 by
        linear_combination (x 1) ^ 2 * hF0 +
          (a * (v₀ * x 0 + u₀ * x 1) + b * v₀ * x 1) * hx')).resolve_left (pow_ne_zero 2 hv)
  rw [hFx, zero_mul]

private theorem case23_hasRankLe_eight {T T₀ S : Tensor3 ℝ 4 4 4} {p₁ p₂ : Fin 4 → ℝ}
    (d : ReductionData T T₀ S p₁ p₂)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T))
    (hnd : ¬ IsDegenerateSemidefinite T)
    (hli : LinearIndependent ℝ ![p₁, p₂])
    (hc1 : ∀ (x : Fin 4 → ℝ) (s : ℝ), (leafMatrix T (x + s • p₁)).det = (leafMatrix T x).det)
    (hc2 : ∀ (x : Fin 4 → ℝ) (s : ℝ), (leafMatrix T (x + s • p₂)).det = (leafMatrix T x).det)
    (hBox : ∀ U : Tensor3 ℝ 4 4 4,
      (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix U x).det) →
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U) →
      ¬ IsDegenerateSemidefinite U →
      ¬ IsEverywhereRepeatedNormalized U →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox U → HasRankLe U 8)
    (h3 : S 3 = Matrix.diagonal ![1, 1, 1, 0])
    (hd : ∀ z : Fin 3 → ℝ, leafMatrix S ![z 0, z 1, z 2, 0] 3 3 = 0)
    (hb : ∀ z : Fin 3 → ℝ, (fun i : Fin 3 => leafMatrix S ![z 0, z 1, z 2, 0] i.castSucc 3) =
      ![z 0, z 1, 0])
    (hc : ∀ z : Fin 3 → ℝ, (fun j : Fin 3 => leafMatrix S ![z 0, z 1, z 2, 0] 3 j.castSucc) =
      ![-z 1, z 0, z 2])
    (hcAb : ∀ z : Fin 3 → ℝ,
      let M := leafMatrix S ![z 0, z 1, z 2, 0]
      (fun j : Fin 3 => M 3 j.castSucc) ⬝ᵥ
        ((M.submatrix Fin.castSucc Fin.castSucc) *ᵥ (fun i : Fin 3 => M i.castSucc 3)) = 0) :
    HasRankLe T 8 := by
  have heval (u v w : ℝ) :
      (-v) * ((u * S 0 0 0 + v * S 1 0 0 + w * S 2 0 0) * u +
              (u * S 0 0 1 + v * S 1 0 1 + w * S 2 0 1) * v) +
      u * ((u * S 0 1 0 + v * S 1 1 0 + w * S 2 1 0) * u +
           (u * S 0 1 1 + v * S 1 1 1 + w * S 2 1 1) * v) +
      w * ((u * S 0 2 0 + v * S 1 2 0 + w * S 2 2 0) * u +
           (u * S 0 2 1 + v * S 1 2 1 + w * S 2 2 1) * v) = 0 := by
    have h := hcAb ![u, v, w]; dsimp only at h
    rw [hb ![u, v, w], hc ![u, v, w]] at h
    simp [dotProduct, Matrix.mulVec, Fin.sum_univ_three, leafMatrix, Fin.sum_univ_four] at h
    linear_combination h
  have h100 := heval 1 0 0; have h010 := heval 0 1 0
  have h110 := heval 1 1 0; have h1m10 := heval 1 (-1) 0
  have h101 := heval 1 0 1; have h10m1 := heval 1 0 (-1)
  have h011 := heval 0 1 1; have h01m1 := heval 0 1 (-1); have h111 := heval 1 1 1
  have e1 : S 0 1 0 = 0 := by linarith
  have e2 : S 1 0 1 = 0 := by linarith
  have e3 : S 0 0 0 = S 1 1 0 + S 0 1 1 := by linarith
  have e4 : S 0 0 1 = S 1 1 1 - S 1 0 0 := by linarith
  have e5 : S 0 2 0 = -S 2 1 0 := by linarith
  have e6 : S 1 2 1 = S 2 0 1 := by linarith
  have e7 : S 2 2 0 = 0 := by linarith
  have e8 : S 2 2 1 = 0 := by linarith
  have e9 : S 0 2 1 = S 2 0 0 - S 2 1 1 - S 1 2 0 := by linarith
  let P : TwoConeVertexMode2.Parameters :=
    { α := S 1 1 0, β := S 1 1 1, γ := S 0 1 1, δ := S 1 0 0,
      e := S 2 0 0, f := S 2 0 1, g := S 2 1 0, h := S 2 1 1, i := S 1 2 0,
      Lu := S 0 0 2, Lv := S 1 0 2, Lw := S 2 0 2,
      Ru := S 0 1 2, Rv := S 1 1 2, Rw := S 2 1 2 }
  let D := P.Rw + S 0 2 2 - P.γ
  let E := -P.Lw + S 1 2 2 - P.δ
  let H := S 2 2 2 + P.i - P.e
  have hmat (u v w s : ℝ) : leafMatrix S ![u, v, w, s] =
      !![s + (P.α + P.γ) * u + P.δ * v + P.e * w,
         (P.β - P.δ) * u + P.f * w, P.Lu * u + P.Lv * v + P.Lw * w, u;
         P.α * v + P.g * w, s + P.γ * u + P.β * v + P.h * w,
         P.Ru * u + P.Rv * v + P.Rw * w, v;
         -P.g * u + P.i * v, (P.e - P.h - P.i) * u + P.f * v,
         s + (u * S 0 2 2 + v * S 1 2 2 + w * S 2 2 2), 0;
         -v, u, w, 0] := by
    have hbd (i : Fin 3) : u * S 0 i.castSucc 3 + v * S 1 i.castSucc 3 + w * S 2 i.castSucc 3 =
        (![u, v, 0] : Fin 3 → ℝ) i := by
      have := congrFun (hb ![u, v, w]) i; simpa [leafMatrix, Fin.sum_univ_four] using this
    have hcd (j : Fin 3) : u * S 0 3 j.castSucc + v * S 1 3 j.castSucc + w * S 2 3 j.castSucc =
        (![-v, u, w] : Fin 3 → ℝ) j := by
      have := congrFun (hc ![u, v, w]) j; simpa [leafMatrix, Fin.sum_univ_four] using this
    have h33 : u * S 0 3 3 + v * S 1 3 3 + w * S 2 3 3 = 0 := by
      simpa [leafMatrix, Fin.sum_univ_four] using hd ![u, v, w]
    ext a b; fin_cases a <;> fin_cases b <;>
      simp [P, leafMatrix, h3, Fin.sum_univ_four, e1, e2, e3, e4, e5, e6, e7, e8, e9,
        show u * S 0 0 3 + v * S 1 0 3 + w * S 2 0 3 = u from hbd 0,
        show u * S 0 1 3 + v * S 1 1 3 + w * S 2 1 3 = v from hbd 1,
        show u * S 0 2 3 + v * S 1 2 3 + w * S 2 2 3 = 0 from hbd 2,
        show u * S 0 3 0 + v * S 1 3 0 + w * S 2 3 0 = -v from hcd 0,
        show u * S 0 3 1 + v * S 1 3 1 + w * S 2 3 1 = u from hcd 1,
        show u * S 0 3 2 + v * S 1 3 2 + w * S 2 3 2 = w from hcd 2, h33] <;> ring
  have hdet (u v w s : ℝ) : (leafMatrix S ![u, v, w, s]).det =
      (P.g * u ^ 2 + (P.h - P.e) * u * v + (-P.f) * v ^ 2) *
      (P.Ru * u ^ 2 + (P.Rv - P.Lu) * u * v + (-P.Lv) * v ^ 2 +
        D * u * w + E * v * w + H * w ^ 2) := by
    rw [hmat, det_case23_identity]; dsimp [D, E, H]; ring
  have hdefF := binary_definite_of_no_hyperplane d hnd P.g (P.h - P.e) (-P.f)
    (fun u v w => P.Ru * u ^ 2 + (P.Rv - P.Lu) * u * v + (-P.Lv) * v ^ 2 +
      D * u * w + E * v * w + H * w ^ 2) hdet
  have hdiscF : P.discF < 0 := by
    have h := SemidefiniteTwoConeReduction.binary_discriminant_neg P.g (P.h - P.e) (-P.f) hdefF
    dsimp [TwoConeVertexMode2.Parameters.discF]; linarith
  obtain ⟨q, hqne, hqinv⟩ := d.second_cone_dir hli hc2
  obtain ⟨x₀, hx₀⟩ := d.exists_det_ne_zero h1
  have hval : ∃ u v w : ℝ,
      (P.g * u ^ 2 + (P.h - P.e) * u * v + (-P.f) * v ^ 2) *
      (P.Ru * u ^ 2 + (P.Rv - P.Lu) * u * v + (-P.Lv) * v ^ 2 +
        D * u * w + E * v * w + H * w ^ 2) ≠ 0 := by
    refine ⟨x₀ 0, x₀ 1, x₀ 2, ?_⟩
    have hvec : x₀ = ![x₀ 0, x₀ 1, x₀ 2, x₀ 3] := by ext a; fin_cases a <;> rfl
    rwa [hvec, hdet] at hx₀
  have hinv (u v w t : ℝ) :
      (P.g * (u + t * q 0) ^ 2 + (P.h - P.e) * (u + t * q 0) * (v + t * q 1) +
        (-P.f) * (v + t * q 1) ^ 2) *
      (P.Ru * (u + t * q 0) ^ 2 + (P.Rv - P.Lu) * (u + t * q 0) * (v + t * q 1) +
        (-P.Lv) * (v + t * q 1) ^ 2 + D * (u + t * q 0) * (w + t * q 2) +
        E * (v + t * q 1) * (w + t * q 2) + H * (w + t * q 2) ^ 2) =
      (P.g * u ^ 2 + (P.h - P.e) * u * v + (-P.f) * v ^ 2) *
      (P.Ru * u ^ 2 + (P.Rv - P.Lu) * u * v + (-P.Lv) * v ^ 2 +
        D * u * w + E * v * w + H * w ^ 2) := by
    rw [← hdet (u + t * q 0) (v + t * q 1) (w + t * q 2) 0, ← hdet u v w 0,
      ← d.cone_last hc1 (u + t * q 0) (v + t * q 1) (w + t * q 2) (t * q 3)]
    have hadd : (![u + t * q 0, v + t * q 1, w + t * q 2, t * q 3] : Fin 4 → ℝ) =
        ![u, v, w, 0] + t • q := by
      ext a; fin_cases a <;> simp
    rw [hadd, hqinv]
  obtain ⟨_, _, _, hD, hE, hH⟩ := SemidefiniteTwoConeReduction.case23_second_direction
    P.g (P.h - P.e) (-P.f) P.Ru (P.Rv - P.Lu) (-P.Lv) D E H (q 0) (q 1) (q 2)
    hdefF hqne hval hinv
  have hdetG (u v w s : ℝ) : (leafMatrix S ![u, v, w, s]).det =
      (P.Ru * u ^ 2 + (P.Rv - P.Lu) * u * v + (-P.Lv) * v ^ 2) *
      (P.g * u ^ 2 + (P.h - P.e) * u * v + (-P.f) * v ^ 2) := by
    rw [hdet, hD, hE, hH]; ring
  have hdefG := binary_definite_of_no_hyperplane d hnd P.Ru (P.Rv - P.Lu) (-P.Lv)
    (fun u v _ => P.g * u ^ 2 + (P.h - P.e) * u * v + (-P.f) * v ^ 2) hdetG
  have hdiscG : P.discG < 0 := by
    have h := SemidefiniteTwoConeReduction.binary_discriminant_neg P.Ru (P.Rv - P.Lu) (-P.Lv) hdefG
    dsimp [TwoConeVertexMode2.Parameters.discG]; linarith
  have hN0 : S 0 2 2 = P.γ - P.Rw := by dsimp [D] at hD; linarith
  have hN1 : S 1 2 2 = P.δ + P.Lw := by dsimp [E] at hE; linarith
  have hN2 : S 2 2 2 = P.e - P.i := by dsimp [H] at hH; linarith
  have hleafP (s u v w : ℝ) : leafMatrix S ![u, v, w, s] = P.matrix s u v w := by
    rw [hmat, hN0, hN1, hN2]
    ext a b; fin_cases a <;> fin_cases b <;> simp [TwoConeVertexMode2.Parameters.matrix]; ring
  let Pperm : Matrix (Fin 4) (Fin 4) ℝ :=
    !![0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0]
  have hPperm : Pperm.det ≠ 0 := by rw [det_fin_four]; norm_num [Pperm]
  apply d.hback0
  refine P.hasRankLe_eight_of_equivalent_family T₀ d.L d.R (Pperm * d.C) d.hL d.hR
    (by rw [Matrix.det_mul]; exact mul_ne_zero hPperm d.hC) ?_ hdiscF hdiscG
    (fun U hnnU h1U hndU hnerU hfinU =>
      semidefinite_finiteZeros_hasRankLe_eight U hnnU h1U hndU hnerU hfinU hBox)
  intro k
  have hcomp := lrc_comp T₀ S d.L d.R d.C 1 1 Pperm d.heq k
  simp only [Matrix.one_mul, Matrix.mul_one] at hcomp
  rw [hcomp]
  have hSk (i : Fin 4) (x : Fin 4 → ℝ) (hx : x = Pi.single i 1) :
      S i = leafMatrix S x := by
    rw [hx]; simp [leafMatrix]
  fin_cases k <;> dsimp
  · have hsum : ∑ l : Fin 4, Pperm 0 l • S l = S 3 := by simp [Pperm, Fin.sum_univ_four]
    rw [hsum, hSk 3 ![0, 0, 0, 1] (by ext a; fin_cases a <;> simp), hleafP]; rfl
  · have hsum : ∑ l : Fin 4, Pperm 1 l • S l = S 0 := by simp [Pperm, Fin.sum_univ_four]
    rw [hsum, hSk 0 ![1, 0, 0, 0] (by ext a; fin_cases a <;> simp), hleafP]; rfl
  · have hsum : ∑ l : Fin 4, Pperm 2 l • S l = S 1 := by simp [Pperm, Fin.sum_univ_four]
    rw [hsum, hSk 1 ![0, 1, 0, 0] (by ext a; fin_cases a <;> simp), hleafP]; rfl
  · have hsum : ∑ l : Fin 4, Pperm 3 l • S l = S 2 := by simp [Pperm, Fin.sum_univ_four]
    rw [hsum, hSk 2 ![0, 0, 1, 0] (by ext a; fin_cases a <;> simp), hleafP]; rfl

/-! ### Section 3: Normalized Rank-3 Vertex Reduction to Case `(2,2)` or `(2,3)` -/

private theorem reduced_rankThree_B_singular_hasRankLe_eight
    {T T₀ S : Tensor3 ℝ 4 4 4} {p₁ p₂ : Fin 4 → ℝ}
    (d : ReductionData T T₀ S p₁ p₂)
    (hnn : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T x).det)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T))
    (hnd : ¬ IsDegenerateSemidefinite T)
    (hner : ¬ IsEverywhereRepeatedNormalized T)
    (hli : LinearIndependent ℝ ![p₁, p₂])
    (hc1 : ∀ (x : Fin 4 → ℝ) (s : ℝ), (leafMatrix T (x + s • p₁)).det = (leafMatrix T x).det)
    (hc2 : ∀ (x : Fin 4 → ℝ) (s : ℝ), (leafMatrix T (x + s • p₂)).det = (leafMatrix T x).det)
    (hBox : ∀ U : Tensor3 ℝ 4 4 4,
      (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix U x).det) →
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U) →
      ¬ IsDegenerateSemidefinite U →
      ¬ IsEverywhereRepeatedNormalized U →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox U → HasRankLe U 8)
    (hS3 : S 3 = Matrix.diagonal ![1, 1, 1, 0])
    (hSB0 : Matrix.det (fun i k : Fin 3 => S k.castSucc i.castSucc 3) = 0) :
    HasRankLe T 8 := by
  have hScone := d.cone_last hc1
  have hSid := cone_rankThree_vertex_normalized_identities S hS3 hScone
  let BS : Matrix (Fin 3) (Fin 3) ℝ := fun i k => S k.castSucc i.castSucc 3
  have hBS_lt : BS.rank < 3 := by
    have hle : BS.rank ≤ 3 := by simpa using BS.rank_le_card_height
    by_contra hge
    obtain ⟨L, R, _, _, hLR⟩ := matrix_rank_normal_form BS 3 (by omega)
    have hd1 : (L * BS * R).det = 1 := by rw [hLR, Matrix.det_diagonal]; simp
    rw [Matrix.det_mul, Matrix.det_mul, hSB0] at hd1; norm_num at hd1
  by_cases hB1 : BS.rank ≤ 1
  · apply d.hasRankLe_back
    apply rankLeOne_any_mode_hasRankLe_eight S
    refine Or.inr (Or.inr ⟨Pi.single 3 1, by intro h; simpa using congrFun h 3, ?_⟩)
    have hsum : (∑ k, (Pi.single 3 (1 : ℝ) : Fin 4 → ℝ) k • modeB S k) = modeB S 3 := by simp
    rw [hsum]
    have hS33 (k : Fin 3) : S k.castSucc 3 3 = 0 := by
      have := (hSid (Pi.single k 1)).1; fin_cases k <;> simpa [leafMatrix, Fin.sum_univ_four] using this
    let E : Matrix (Fin 4) (Fin 3) ℝ := !![1, 0, 0; 0, 1, 0; 0, 0, 1; 0, 0, 0]
    let F : Matrix (Fin 3) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0]
    have hfac : modeB S 3 = E * BS * F := by
      ext i k
      simp only [Matrix.mul_apply, Fin.sum_univ_three]
      fin_cases i <;> fin_cases k <;>
        simp [modeB, E, F, BS, hS3, show S 0 3 3 = 0 from hS33 0,
          show S 1 3 3 = 0 from hS33 1, show S 2 3 3 = 0 from hS33 2]
    rw [hfac]; exact ((Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)).trans hB1
  obtain ⟨P, U, hPdet, hUdet, hPBU⟩ := matrix_rank_normal_form BS 2 (by omega)
  have hPu : IsUnit P.det := isUnit_iff_ne_zero.mpr hPdet
  let L₁ : Matrix (Fin 4) (Fin 4) ℝ := blockDiag31 P 1
  let R₁ : Matrix (Fin 4) (Fin 4) ℝ := blockDiag31 P⁻¹ 1
  have hL₁det : L₁.det ≠ 0 := by rw [blockDiag31_det]; simpa using hPdet
  have hR₁det : R₁.det ≠ 0 := by rw [blockDiag31_det]; simpa using det_inv_ne_zero P hPdet
  let S₁ : Tensor3 ℝ 4 4 4 := fun k => L₁ * S k * R₁
  let S₂ : Tensor3 ℝ 4 4 4 := sliceTransform3 S₁ U
  let d₁ : ReductionData T T₀ S₁ p₁ p₂ := d.lr L₁ R₁ hL₁det hR₁det
  let d₂ : ReductionData T T₀ S₂ p₁ p₂ := d₁.slice3 U hUdet
  have hS₂_lin (z : Fin 3 → ℝ) (s : ℝ) :
      leafMatrix S₂ ![z 0, z 1, z 2, s] =
        L₁ * leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, s] * R₁ := by
    rw [sliceTransform3_leafMatrix]
    simp [S₁, leafMatrix, Matrix.mul_sum, Matrix.sum_mul]
  have hS₂_3 : S₂ 3 = Matrix.diagonal ![1, 1, 1, 0] := by
    have hL3R : L₁ * Matrix.diagonal ![1, 1, 1, 0] * R₁ = Matrix.diagonal ![1, 1, 1, 0] := by
      have h1 : L₁ * Matrix.diagonal ![1, 1, 1, 0] = blockDiag31 P 0 := by
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [L₁, blockDiag31, Matrix.mul_apply, Fin.sum_univ_four]
      rw [h1, show R₁ = blockDiag31 P⁻¹ 1 from rfl, blockDiag31_mul,
        Matrix.mul_nonsing_inv P hPu, zero_mul]
      ext i j; fin_cases i <;> fin_cases j <;> simp [blockDiag31]
    simp [S₂, sliceTransform3, blockDiag31, S₁, hS3, hL3R, Fin.sum_univ_four]
  have hS₂_id := cone_rankThree_vertex_normalized_identities S₂ hS₂_3 (d₂.cone_last hc1)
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
    have hLRi : (L₁ * leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, 0] * R₁) i.castSucc 3 =
        (P *ᵥ (BS *ᵥ (U *ᵥ z))) i := by
      rw [Matrix.mul_apply]; simp only [Matrix.mul_apply, Fin.sum_univ_four]
      have hm0 : leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, 0] 0 3 = (BS *ᵥ (U *ᵥ z)) 0 := hMcol 0
      have hm1 : leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, 0] 1 3 = (BS *ᵥ (U *ᵥ z)) 1 := hMcol 1
      have hm2 : leafMatrix S ![(U *ᵥ z) 0, (U *ᵥ z) 1, (U *ᵥ z) 2, 0] 2 3 = (BS *ᵥ (U *ᵥ z)) 2 := hMcol 2
      fin_cases i <;>
        (simp only [L₁, R₁, blockDiag31, Fin.castSucc_mk,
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
  · apply d₂.hasRankLe_back
    apply rankLeOne_any_mode_hasRankLe_eight S₂
    refine Or.inr (Or.inl ⟨Pi.single 3 1, by intro h; simpa using congrFun h 3, ?_⟩)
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
  let d₃ : ReductionData T T₀ S₃ p₁ p₂ := d₂.lr Dsc 1 hDsc_ne (by simp)
  have hS₃_lin (z : Fin 3 → ℝ) (s : ℝ) :
      leafMatrix S₃ ![z 0, z 1, z 2, s] = Dsc * leafMatrix S₂ ![z 0, z 1, z 2, s] := by
    simp [S₃, leafMatrix, Matrix.mul_sum]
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
  let α := S₃ 0 3 2; let β := S₃ 1 3 2; let γ := S₃ 2 3 2
  by_cases hγ : γ ≠ 0
  · let V : Matrix (Fin 3) (Fin 3) ℝ := !![1, 0, 0; 0, 1, 0; -α / γ, -β / γ, 1 / γ]
    have hVdet : V.det ≠ 0 := by rw [Matrix.det_fin_three]; simp [V]; exact hγ
    let S₄ : Tensor3 ℝ 4 4 4 := sliceTransform3 S₃ V
    let d₄ : ReductionData T T₀ S₄ p₁ p₂ := d₃.slice3 V hVdet
    have hS₄_3 : S₄ 3 = Matrix.diagonal ![1, 1, 1, 0] := by
      simp [S₄, sliceTransform3, blockDiag31, hS₃_3, Fin.sum_univ_four]
    have hS₄_id := cone_rankThree_vertex_normalized_identities S₄ hS₄_3 (d₄.cone_last hc1)
    exact case23_hasRankLe_eight d₄ h1 hnd hli hc1 hc2 hBox hS₄_3
      (fun z => (hS₄_id z).1)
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
    let d₄ : ReductionData T T₀ S₄ p₁ p₂ :=
      d₃.lr LQ RQ (by rw [hLQdet]; exact one_ne_zero) (by rw [hRQdet]; exact one_ne_zero)
    have hS₄_lin (z : Fin 3 → ℝ) (s : ℝ) :
        leafMatrix S₄ ![z 0, z 1, z 2, s] = LQ * leafMatrix S₃ ![z 0, z 1, z 2, s] * RQ := by
      simp [S₄, leafMatrix, Matrix.mul_sum, Matrix.sum_mul]
    have hS₄_3 : S₄ 3 = Matrix.diagonal ![1, 1, 1, 0] := by
      ext i j; simp only [S₄, Matrix.mul_apply, Fin.sum_univ_four]
      fin_cases i <;> fin_cases j <;> simp [LQ, RQ, blockDiag31, Qm, Qmi, hS₃_3]
    have hS₄_id := cone_rankThree_vertex_normalized_identities S₄ hS₄_3 (d₄.cone_last hc1)
    exact case22_hasRankLe_eight d₄ hnn h1 hnd hner hS₄_3
      (fun z => (hS₄_id z).1)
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

end SemidefiniteTwoConeComplete

/-! ### Section 4: Public Two-Cone Rank-3 Vertex Closure Theorem -/

open SemidefiniteTwoConeComplete in
/-- Any normalized, non-degenerate, non-ER nonnegative-determinant `4 × 4 × 4`
real tensor with two linearly independent cone vertices `p₁, p₂`, the first of
rank `3`, has real tensor rank at most `8` (given the open-box Pfaffian closure). -/
public theorem semidefinite_two_rankThree_coneVertices_hasRankLe_eight_of_box
    (T : Tensor3 ℝ 4 4 4)
    (hnn : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T x).det)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T))
    (hnd : ¬ IsDegenerateSemidefinite T)
    (hner : ¬ IsEverywhereRepeatedNormalized T)
    (p₁ p₂ : Fin 4 → ℝ)
    (hli : LinearIndependent ℝ ![p₁, p₂])
    (hr1 : (leafMatrix T p₁).rank = 3)
    (hc1 : ∀ (x : Fin 4 → ℝ) (s : ℝ), (leafMatrix T (x + s • p₁)).det = (leafMatrix T x).det)
    (hc2 : ∀ (x : Fin 4 → ℝ) (s : ℝ), (leafMatrix T (x + s • p₂)).det = (leafMatrix T x).det)
    (hBox : ∀ U : Tensor3 ℝ 4 4 4,
      (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix U x).det) →
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U) →
      ¬ IsDegenerateSemidefinite U →
      ¬ IsEverywhereRepeatedNormalized U →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox U → HasRankLe U 8) :
    HasRankLe T 8 := by
  have hp₁ : p₁ ≠ 0 := by
    intro h0
    have hsum : ∑ i : Fin 2, (![(1 : ℝ), 0] : Fin 2 → ℝ) i • (![p₁, p₂] : Fin 2 → Fin 4 → ℝ) i = 0 := by
      simp [Fin.sum_univ_two, h0]
    have h10 := Fintype.linearIndependent_iff.mp hli ![1, 0] hsum 0
    norm_num at h10
  obtain ⟨C₀, hC₀det, hC₀3⟩ := exists_invertible_last_row p₁ hp₁
  obtain ⟨L₀, R₀, hL₀, hR₀, hLR₀⟩ := matrix_rank_normal_form (leafMatrix T p₁) 3 hr1
  let S₀ : Tensor3 ℝ 4 4 4 := fun k => L₀ * (∑ j, C₀ k j • T j) * R₀
  let d₀ : ReductionData T T S₀ p₁ p₂ :=
    { L := L₀, R := R₀, C := C₀, hL := hL₀, hR := hR₀, hC := hC₀det, hC3 := hC₀3,
      heq := fun _ => rfl, hdet0 := fun _ => rfl, hback0 := id }
  have hS₀3 : S₀ 3 = Matrix.diagonal ![1, 1, 1, 0] := by
    have h3 : (∑ j, C₀ 3 j • T j) = leafMatrix T p₁ := by simp [leafMatrix, hC₀3]
    change L₀ * (∑ j, C₀ 3 j • T j) * R₀ = _
    rw [h3, hLR₀]
    ext i j; fin_cases i <;> fin_cases j <;> simp
  have hid := cone_rankThree_vertex_normalized_identities S₀ hS₀3 (d₀.cone_last hc1)
  let B : Matrix (Fin 3) (Fin 3) ℝ := fun i k => S₀ k.castSucc i.castSucc 3
  let Cmat : Matrix (Fin 3) (Fin 3) ℝ := fun j k => S₀ k.castSucc 3 j.castSucc
  have hB_vec (z : Fin 3 → ℝ) :
      (fun i : Fin 3 => leafMatrix S₀ ![z 0, z 1, z 2, 0] i.castSucc 3) = B *ᵥ z := by
    ext i; simp [B, leafMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]; ring
  have hC_vec (z : Fin 3 → ℝ) :
      (fun j : Fin 3 => leafMatrix S₀ ![z 0, z 1, z 2, 0] 3 j.castSucc) = Cmat *ᵥ z := by
    ext j; simp [Cmat, leafMatrix, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]; ring
  have hCB_skew : (Cmatᵀ * B)ᵀ = -(Cmatᵀ * B) := by
    have hq (z : Fin 3 → ℝ) : z ⬝ᵥ ((Cmatᵀ * B) *ᵥ z) = 0 := by
      rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose,
        ← hB_vec, ← hC_vec]; exact (hid z).2.1
    ext i j
    have hij := hq (Pi.single i 1 + Pi.single j 1)
    have hi := hq (Pi.single i 1); have hj := hq (Pi.single j 1)
    simp [Matrix.mulVec_add, dotProduct_add, add_dotProduct,
      Matrix.mulVec_single, single_dotProduct] at hij hi hj
    simp only [Matrix.transpose_apply, Matrix.neg_apply]; linarith
  have hdet0 : B.det = 0 ∨ Cmat.det = 0 := by
    have h1 : (Cmatᵀ * B).det = 0 := by
      have h := congrArg Matrix.det hCB_skew
      rw [Matrix.det_transpose, Matrix.det_neg, Fintype.card_fin] at h
      have hm1 : (-1 : ℝ) ^ 3 = -1 := by norm_num
      rw [hm1] at h; linarith
    rw [Matrix.det_mul, Matrix.det_transpose] at h1; exact (mul_eq_zero.mp h1).symm
  rcases hdet0 with hB0 | hC0
  · exact reduced_rankThree_B_singular_hasRankLe_eight d₀ hnn h1 hnd hner hli hc1 hc2 hBox hS₀3 hB0
  · let Tt : Tensor3 ℝ 4 4 4 := fun k => (T k)ᵀ
    let S₀t : Tensor3 ℝ 4 4 4 := fun k => (S₀ k)ᵀ
    let dt : ReductionData T Tt S₀t p₁ p₂ :=
      { L := R₀ᵀ, R := L₀ᵀ, C := C₀,
        hL := by rw [Matrix.det_transpose]; exact hR₀,
        hR := by rw [Matrix.det_transpose]; exact hL₀,
        hC := hC₀det, hC3 := hC₀3,
        heq := fun k => by
          dsimp [S₀t, S₀, Tt]
          simp only [Matrix.transpose_mul, Matrix.transpose_sum, Matrix.transpose_smul,
            Matrix.mul_assoc],
        hdet0 := fun x => by
          have hl : leafMatrix Tt x = (leafMatrix T x)ᵀ := by
            simp [Tt, leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]
          rw [hl, Matrix.det_transpose],
        hback0 := fun h => by simpa [Tt] using hasRankLe_transpose h }
    have hS₀t3 : S₀t 3 = Matrix.diagonal ![1, 1, 1, 0] := by
      change (S₀ 3)ᵀ = _; rw [hS₀3]; exact Matrix.diagonal_transpose _
    exact reduced_rankThree_B_singular_hasRankLe_eight dt hnn h1 hnd hner hli hc1 hc2 hBox hS₀t3 hC0

end Maxrank444.Real
