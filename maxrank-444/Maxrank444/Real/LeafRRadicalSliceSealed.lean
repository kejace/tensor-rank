module

public import Maxrank444.Real.LeafRAndLeafCMasterClosure
import Maxrank444.Real.LeafRTransportSealed
import Maxrank444.Real.LeafR2AndR3Closure
import Maxrank444.Real.S2BorderEngineTheoremB
import Maxrank444.Real.ConeRowAndQuadricToolsRank8
import Maxrank444.Real.FactorLemma4RRank8
import Mathlib.RingTheory.Polynomial.Basic
import Mathlib.Tactic

/-!
# Unconditional closure of `MasterLeafRTransport.radicalSlice`

Proves the `radicalSlice` transport field of `MasterLeafRTransport` unconditionally:
given `T : Tensor3 ℝ 4 4 4`, `Q, H` symmetric with `det(leafMatrix T x) = (xᵀ Q x)(xᵀ H x)`,
`IsSignature210 Q`, `H` PSD of rank `≥ 2`, `v ≠ 0`, `Q *ᵥ v = 0`, and `(leafMatrix T v).rank = 2`,
we construct `MasterVertexReduction T`:
- If `vᵀ H v = 0`, then `H *ᵥ v = 0` by PSD, so `det(leafMatrix T (x + s • v))` is independent
  of `s`, yielding `MasterVertexReduction.cone` directly.
- If `vᵀ H v > 0`, normalizing `leafMatrix T v = diag(1, 1, 0, 0)` and using
  `r3_rankTwoVertex_det_expansion` together with `r3_rankTwoVertex_hyperplane_to_symmetric`
  places `T` into the symmetric cone chart `s2ChartTensor A B C s2SymCone` with `q ∣ det`.
  We prove R43 Theorem 2 unconditionally across all four binary-cubic GCD degrees
  `d ∈ {3, 2, 1, 0}` (strict `L₃` / `L₂ ⊕ [1]` core equivalence via `S2BorderEngineTheoremB`,
  zero-corner shears, Lemma F(a)/(c) in modes 2/3, rank-1 slice, and congruence to
  `coneResidualTensor`), closing `T` with `HasRankLe T 8` and `masterVertexReduction_of_hasRankLe`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real

open Matrix
open scoped BigOperators

set_option autoImplicit false
set_option maxHeartbeats 800000

private abbrev M2 := Matrix (Fin 2) (Fin 2) ℝ
private abbrev M3 := Matrix (Fin 3) (Fin 3) ℝ
private abbrev M4 := Matrix (Fin 4) (Fin 4) ℝ
private abbrev V4 := Fin 4 → ℝ

/-! ### 1. Elementary Linear Algebra, Block Arithmetic, and Tensor Transport Helpers -/

private theorem det_fin_four (A : M4) :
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

private theorem s2BlockMatrix_mul (A₁ B₁ C₁ D₁ A₂ B₂ C₂ D₂ : M2) :
    s2BlockMatrix A₁ B₁ C₁ D₁ * s2BlockMatrix A₂ B₂ C₂ D₂ =
      s2BlockMatrix (A₁ * A₂ + B₁ * C₂) (A₁ * B₂ + B₁ * D₂)
        (C₁ * A₂ + D₁ * C₂) (C₁ * B₂ + D₁ * D₂) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s2BlockMatrix, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_two] <;> ring

private theorem s2BlockMatrix_det_diag (X Y : M2) :
    (s2BlockMatrix X 0 0 Y).det = X.det * Y.det := by
  rw [det_fin_four, Matrix.det_fin_two, Matrix.det_fin_two]
  simp only [s2BlockMatrix, Matrix.zero_apply, Matrix.of_apply, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val]; ring

private theorem s2BlockMatrix_det_upper (W : M2) : (s2BlockMatrix 1 W 0 1).det = 1 := by
  rw [det_fin_four]
  simp only [s2BlockMatrix, Matrix.one_apply, Matrix.zero_apply, Matrix.of_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; norm_num

private theorem s2BlockMatrix_det_lower (W : M2) : (s2BlockMatrix 1 0 W 1).det = 1 := by
  rw [det_fin_four]
  simp only [s2BlockMatrix, Matrix.one_apply, Matrix.zero_apply, Matrix.of_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; norm_num

private theorem s2ChartS_eq_block : s2ChartS = s2BlockMatrix 1 0 0 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [s2ChartS, s2BlockMatrix]

private theorem psd_mulVec_eq_zero_of_dot_eq_zero (H : M4) (hH : H.IsSymm)
    (hpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) {v : V4} (hv : v ⬝ᵥ (H *ᵥ v) = 0) : H *ᵥ v = 0 := by
  have hdot (y : V4) : y ⬝ᵥ (H *ᵥ v) = 0 := by
    set a := y ⬝ᵥ (H *ᵥ v); set b := y ⬝ᵥ (H *ᵥ y)
    have hb : 0 ≤ b := hpsd y
    have hvy : v ⬝ᵥ (H *ᵥ y) = a := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hH.eq, dotProduct_comm]
    have hlin (t : ℝ) : 0 ≤ 2 * a * t + b * t ^ 2 := by
      have h0 := hpsd (v + t • y)
      simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
        dotProduct_smul, smul_dotProduct, smul_eq_mul, hv, hvy] at h0; linarith
    by_contra ha
    have hpos : 0 < b + 1 := by linarith
    have hmul := mul_nonneg (sq_nonneg (b + 1)) (hlin (-a / (b + 1)))
    have hsimp : (b + 1) ^ 2 * (2 * a * (-a / (b + 1)) + b * (-a / (b + 1)) ^ 2) =
        -(a ^ 2 * (b + 2)) := by field_simp [ne_of_gt hpos]; ring
    rw [hsimp] at hmul; nlinarith [sq_pos_of_ne_zero ha]
  ext i; simpa [dotProduct_single] using hdot (Pi.single i 1)

private theorem basis_last (v : V4) (hv : v ≠ 0) :
    ∃ b : Module.Basis (Fin 4) ℝ V4, b 3 = v := by
  classical
  have hs : LinearIndepOn ℝ id ({v} : Set V4) := (linearIndepOn_singleton_iff ℝ).mpr hv
  let b := Module.Basis.extend hs
  let e := b.indexEquiv (Pi.basisFun ℝ (Fin 4))
  let j : hs.extend (Set.subset_univ _) :=
    ⟨v, hs.subset_extend (Set.subset_univ _) (Set.mem_singleton v)⟩
  refine ⟨(b.reindex e).reindex (Equiv.swap (e j) 3), ?_⟩
  simp only [Module.Basis.reindex_apply, Equiv.symm_swap, Equiv.swap_apply_right,
    Equiv.symm_apply_apply]
  exact Module.Basis.extend_apply_self hs j

private theorem tensor_lr_equiv (T : Tensor3 ℝ 4 4 4) (L R : M4)
    (hL : L.det ≠ 0) (hR : R.det ≠ 0)
    (h : HasRankLe (fun k => L * T k * R) 8) : HasRankLe T 8 := by
  have h1 := hasRankLe_mul_right R⁻¹ (hasRankLe_mul_left L⁻¹ h)
  convert h1 using 1; funext k
  rw [← Matrix.mul_assoc L⁻¹, Matrix.nonsing_inv_mul_cancel_left L _ (isUnit_iff_ne_zero.mpr hL),
    Matrix.mul_assoc, Matrix.mul_nonsing_inv R (isUnit_iff_ne_zero.mpr hR), Matrix.mul_one]

private theorem tensor_slice_equiv (T : Tensor3 ℝ 4 4 4) (S : M4) (hS : S.det ≠ 0)
    (h : HasRankLe (fun k => leafMatrix T (S *ᵥ Pi.single k 1)) 8) : HasRankLe T 8 := by
  have hSu : IsUnit S.det := isUnit_iff_ne_zero.mpr hS
  have h1 := hasRankLe_slice_map S⁻¹ᵀ h
  convert h1 using 1; funext k
  have hScol (l j : Fin 4) : (S *ᵥ Pi.single l 1) j = S j l := by
    simp [Matrix.mulVec, dotProduct, Pi.single_apply]
  change T k = ∑ l : Fin 4, S⁻¹ᵀ k l • ∑ j : Fin 4, (S *ᵥ Pi.single l 1) j • T j
  simp only [hScol, Finset.smul_sum, smul_smul, Matrix.transpose_apply]
  rw [Finset.sum_comm]
  have hsum (j : Fin 4) : ∑ l : Fin 4, S⁻¹ l k * S j l = if j = k then 1 else 0 := by
    have hmul := congrFun (congrFun (Matrix.mul_nonsing_inv S hSu) j) k
    simpa [Matrix.mul_apply, Matrix.one_apply, mul_comm] using hmul
  simp [← Finset.sum_smul, hsum]

private theorem rank_two_normal_form (P : M4) (hP : P.rank = 2) :
    ∃ L R : M4, L.det ≠ 0 ∧ R.det ≠ 0 ∧ L * P * R = s2ChartS := by
  classical
  let Rng := LinearMap.range P.mulVecLin
  let Ker := LinearMap.ker P.mulVecLin
  have hker : Module.finrank ℝ Ker = 2 := by
    have h := P.mulVecLin.finrank_range_add_finrank_ker
    change P.rank + Module.finrank ℝ Ker = _ at h
    simp only [hP, Module.finrank_pi, Fintype.card_fin] at h; omega
  let bR : Module.Basis (Fin 2) ℝ Rng := (Module.finBasis ℝ Rng).reindex (finCongr hP)
  let bK : Module.Basis (Fin 2) ℝ Ker := (Module.finBasis ℝ Ker).reindex (finCongr hker)
  choose u hu0 using fun i : Fin 2 => (bR i).property
  have hu (i : Fin 2) : P *ᵥ u i = (bR i).val := hu0 i
  obtain ⟨Comp, hC⟩ := Submodule.exists_isCompl Rng
  have hCdim : Module.finrank ℝ Comp = 2 := by
    have h := Submodule.finrank_add_eq_of_isCompl hC
    change P.rank + Module.finrank ℝ Comp = _ at h
    simp only [hP, Module.finrank_pi, Fintype.card_fin] at h; omega
  let bC : Module.Basis (Fin 2) ℝ Comp := (Module.finBasis ℝ Comp).reindex (finCongr hCdim)
  let v : Fin 4 → V4 := ![u 0, u 1, (bK 0).val, (bK 1).val]
  let w : Fin 4 → V4 := ![(bR 0).val, (bR 1).val, (bC 0).val, (bC 1).val]
  let R : M4 := (Matrix.of v)ᵀ
  let W : M4 := (Matrix.of w)ᵀ
  have hR_li : LinearIndependent ℝ (fun i : Fin 2 => (bR i).val) :=
    bR.linearIndependent.map' Rng.subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  have hK_li : LinearIndependent ℝ (fun i : Fin 2 => (bK i).val) :=
    bK.linearIndependent.map' Ker.subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  have hC_li : LinearIndependent ℝ (fun i : Fin 2 => (bC i).val) :=
    bC.linearIndependent.map' Comp.subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  have hdet_of_li : ∀ (f : Fin 4 → V4), LinearIndependent ℝ f → ((Matrix.of f)ᵀ).det ≠ 0 := by
    intro f hf h0
    obtain ⟨x, hx, hfx⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    have hsum : ∑ j, x j • f j = 0 := by
      ext i; have hi := congrFun hfx i; simpa [Matrix.mulVec, dotProduct, mul_comm] using hi
    exact hx (funext (Fintype.linearIndependent_iff.mp hf x hsum))
  have hv_li : LinearIndependent ℝ v := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    have hP0 := congrArg (P *ᵥ ·) hc
    have hk0 : P *ᵥ (bK 0).val = 0 := (bK 0).property
    have hk1 : P *ᵥ (bK 1).val = 0 := (bK 1).property
    simp only [Fin.sum_univ_four, v, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_zero,
      hu 0, hu 1, hk0, hk1, smul_zero, add_zero, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val] at hP0
    have hcR := Fintype.linearIndependent_iff.mp hR_li ![c 0, c 1] (by simpa [Fin.sum_univ_two] using hP0)
    have c0 : c 0 = 0 := hcR 0; have c1 : c 1 = 0 := hcR 1
    simp only [Fin.sum_univ_four, v, c0, c1, zero_smul, zero_add] at hc
    have hcK := Fintype.linearIndependent_iff.mp hK_li ![c 2, c 3] (by simpa [Fin.sum_univ_two] using hc)
    intro i; fin_cases i <;> [exact c0; exact c1; exact hcK 0; exact hcK 1]
  have hw_li : LinearIndependent ℝ w := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    rw [Fin.sum_univ_four] at hc
    have hmemR : c 0 • (bR 0).val + c 1 • (bR 1).val ∈ Rng :=
      Rng.add_mem (Rng.smul_mem _ (bR 0).property) (Rng.smul_mem _ (bR 1).property)
    have hmemC : c 2 • (bC 0).val + c 3 • (bC 1).val ∈ Comp :=
      Comp.add_mem (Comp.smul_mem _ (bC 0).property) (Comp.smul_mem _ (bC 1).property)
    have hadd : (c 0 • (bR 0).val + c 1 • (bR 1).val) + (c 2 • (bC 0).val + c 3 • (bC 1).val) = 0 := by
      simpa [w, add_assoc] using hc
    have hneg : c 0 • (bR 0).val + c 1 • (bR 1).val = -(c 2 • (bC 0).val + c 3 • (bC 1).val) :=
      eq_neg_of_add_eq_zero_left hadd
    have hsumR : c 0 • (bR 0).val + c 1 • (bR 1).val = 0 :=
      Submodule.disjoint_def.mp hC.disjoint _ hmemR (hneg ▸ Comp.neg_mem hmemC)
    have hcR := Fintype.linearIndependent_iff.mp hR_li ![c 0, c 1] (by simpa [Fin.sum_univ_two] using hsumR)
    have c0 : c 0 = 0 := hcR 0; have c1 : c 1 = 0 := hcR 1
    have hsumC : c 2 • (bC 0).val + c 3 • (bC 1).val = 0 := by simpa [w, c0, c1] using hc
    have hcC := Fintype.linearIndependent_iff.mp hC_li ![c 2, c 3] (by simpa [Fin.sum_univ_two] using hsumC)
    intro i; fin_cases i <;> [exact c0; exact c1; exact hcC 0; exact hcC 1]
  have hRdet : R.det ≠ 0 := hdet_of_li v hv_li
  have hWdet : W.det ≠ 0 := hdet_of_li w hw_li
  have hPR : P * R = W * s2ChartS := by
    ext i k
    have hcol (M : M4) : M i k = (M *ᵥ Pi.single k 1) i := by simp [Matrix.mulVec_single]
    rw [hcol (P * R), hcol (W * s2ChartS), ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec]
    have hRk : R *ᵥ Pi.single k 1 = v k := by ext a; simp [R, Matrix.mulVec_single]
    have hWk (j : Fin 4) : W *ᵥ Pi.single j 1 = w j := by ext a; simp [W, Matrix.mulVec_single]
    rw [hRk]
    fin_cases k <;> dsimp
    · have hS0 : s2ChartS *ᵥ Pi.single 0 1 = Pi.single 0 1 := by
        ext a; fin_cases a <;> simp [s2ChartS, Matrix.mulVec_single]
      rw [hS0, hWk 0]; exact congrFun (hu 0) i
    · have hS1 : s2ChartS *ᵥ Pi.single 1 1 = Pi.single 1 1 := by
        ext a; fin_cases a <;> simp [s2ChartS, Matrix.mulVec_single]
      rw [hS1, hWk 1]; exact congrFun (hu 1) i
    · have hS2 : s2ChartS *ᵥ Pi.single 2 1 = 0 := by
        ext a; fin_cases a <;> simp [s2ChartS, Matrix.mulVec_single]
      rw [hS2, Matrix.mulVec_zero]; exact congrFun (bK 0).property i
    · have hS3 : s2ChartS *ᵥ Pi.single 3 1 = 0 := by
        ext a; fin_cases a <;> simp [s2ChartS, Matrix.mulVec_single]
      rw [hS3, Matrix.mulVec_zero]; exact congrFun (bK 1).property i
  refine ⟨W⁻¹, R, det_inv_ne_zero W hWdet, hRdet, ?_⟩
  rw [Matrix.mul_assoc, hPR, Matrix.nonsing_inv_mul_cancel_left W _ (isUnit_iff_ne_zero.mpr hWdet)]

private theorem s2BlockMatrix_eq_r3Block22 (A B C D : M2) :
    s2BlockMatrix A B C D = r3Block22 A B C D := by
  ext i j; fin_cases i <;> fin_cases j <;> rfl

private theorem s2Chart_leafMatrix_eq_r3Block22 (A B C D : S2Blocks) (r x y z : ℝ) :
    leafMatrix (s2ChartTensor A B C D) ![r, x, y, z] =
      r3Block22 (r • (1 : M2) + s2BlockSum A ![x, y, z])
        (s2BlockSum B ![x, y, z]) (s2BlockSum C ![x, y, z]) (s2BlockSum D ![x, y, z]) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [leafMatrix, s2ChartTensor, s2ChartS, s2BlockMatrix, r3Block22, s2BlockSum,
      Fin.sum_univ_four, Fin.sum_univ_three] <;> ring

private theorem s2Chart_transpose (A B C : S2Blocks) :
    (fun k => (s2ChartTensor A B C s2SymCone k)ᵀ) =
      s2ChartTensor (fun k => (A k)ᵀ) (fun k => (C k)ᵀ) (fun k => (B k)ᵀ) s2SymCone := by
  ext k i j; fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [s2ChartTensor, s2ChartS, s2BlockMatrix, s2SymCone]

/-! ### 2. Cone-Vanishing Condition, Binary Cubics, and Chart Symmetries -/

private def coneVec (v₁ v₂ : ℝ) : Fin 3 → ℝ := ![v₁ ^ 2, v₁ * v₂, v₂ ^ 2]

private def cB (B : S2Blocks) (v₁ v₂ : ℝ) : Fin 2 → ℝ :=
  s2BlockSum B (coneVec v₁ v₂) *ᵥ ![-v₂, v₁]

private def cC (C : S2Blocks) (v₁ v₂ : ℝ) : Fin 2 → ℝ :=
  ![-v₂, v₁] ᵥ* s2BlockSum C (coneVec v₁ v₂)

private def ConeVanish (A B C : S2Blocks) : Prop :=
  ∀ r v₁ v₂ : ℝ,
    (leafMatrix (s2ChartTensor A B C s2SymCone) ![r, v₁ ^ 2, v₁ * v₂, v₂ ^ 2]).det = 0

private theorem coneVanish_coeffs {A B C : S2Blocks} (h : ConeVanish A B C) (v₁ v₂ : ℝ) :
    cC C v₁ v₂ ⬝ᵥ cB B v₁ v₂ = 0 ∧
    (s2BlockSum B (coneVec v₁ v₂)).det * (s2BlockSum C (coneVec v₁ v₂)).det -
      ((s2BlockSum A (coneVec v₁ v₂)).adjugate * s2BlockSum B (coneVec v₁ v₂) *
        (s2BlockSum s2SymCone (coneVec v₁ v₂)).adjugate * s2BlockSum C (coneVec v₁ v₂)).trace = 0 := by
  have hTd : (s2BlockSum s2SymCone ![v₁ ^ 2, v₁ * v₂, v₂ ^ 2]).det = 0 := by
    rw [s2SymCone_det]; simp; ring
  have hdet (r : ℝ) :
      r * (-(s2BlockSum B (coneVec v₁ v₂) * (s2BlockSum s2SymCone (coneVec v₁ v₂)).adjugate *
          s2BlockSum C (coneVec v₁ v₂)).trace) +
        ((s2BlockSum B (coneVec v₁ v₂)).det * (s2BlockSum C (coneVec v₁ v₂)).det -
          ((s2BlockSum A (coneVec v₁ v₂)).adjugate * s2BlockSum B (coneVec v₁ v₂) *
            (s2BlockSum s2SymCone (coneVec v₁ v₂)).adjugate * s2BlockSum C (coneVec v₁ v₂)).trace) = 0 := by
    have h0 := h r v₁ v₂
    rw [s2Chart_leafMatrix_eq_r3Block22, r3_rankTwoVertex_det_expansion, hTd] at h0
    simpa only [coneVec, mul_zero, zero_sub, zero_add] using h0
  have h0 := hdet 0; have h1 := hdet 1
  have htr : (s2BlockSum B (coneVec v₁ v₂) * (s2BlockSum s2SymCone (coneVec v₁ v₂)).adjugate *
      s2BlockSum C (coneVec v₁ v₂)).trace = 0 := by linarith
  refine ⟨?_, by linarith⟩
  have heq : cC C v₁ v₂ ⬝ᵥ cB B v₁ v₂ =
      (s2BlockSum B (coneVec v₁ v₂) * (s2BlockSum s2SymCone (coneVec v₁ v₂)).adjugate *
        s2BlockSum C (coneVec v₁ v₂)).trace := by
    simp only [cC, cB, s2SymCone_sum, coneVec, Matrix.adjugate_fin_two, Matrix.trace,
      Matrix.diag_apply, Matrix.mul_apply, Matrix.mulVec, Matrix.vecMul, dotProduct,
      Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val]
    ring
  rw [heq, htr]

private theorem s2Chart_topGL2 (A B C : S2Blocks) (H : M2) (hH : H.det ≠ 0) :
    let A' : S2Blocks := fun k => H * A k * H⁻¹
    let B' : S2Blocks := fun k => H * B k
    let C' : S2Blocks := fun k => C k * H⁻¹
    (HasRankLe (s2ChartTensor A' B' C' s2SymCone) 8 → HasRankLe (s2ChartTensor A B C s2SymCone) 8) ∧
    (ConeVanish A B C → ConeVanish A' B' C') ∧
    (∀ v₁ v₂, cB B' v₁ v₂ = H *ᵥ cB B v₁ v₂) ∧
    (∀ v₁ v₂, cC C' v₁ v₂ = cC C v₁ v₂ ᵥ* H⁻¹) := by
  intro A' B' C'
  let L : M4 := s2BlockMatrix H 0 0 1
  let R : M4 := s2BlockMatrix H⁻¹ 0 0 1
  have hHu : IsUnit H.det := isUnit_iff_ne_zero.mpr hH
  have hL : L.det ≠ 0 := by rw [s2BlockMatrix_det_diag, Matrix.det_one, mul_one]; exact hH
  have hR : R.det ≠ 0 := by rw [s2BlockMatrix_det_diag, Matrix.det_one, mul_one]; exact det_inv_ne_zero H hH
  have hmul (k : Fin 4) : L * s2ChartTensor A B C s2SymCone k * R =
      s2ChartTensor A' B' C' s2SymCone k := by
    fin_cases k <;> dsimp [L, R, A', B', C', s2ChartTensor]
    · rw [s2ChartS_eq_block, s2BlockMatrix_mul, s2BlockMatrix_mul]
      simp [Matrix.mul_nonsing_inv H hHu]
    all_goals
      rw [s2BlockMatrix_mul, s2BlockMatrix_mul]; simp
  refine ⟨fun h => tensor_lr_equiv _ L R hL hR (by simpa only [hmul] using h), fun hc r v₁ v₂ => ?_,
    fun v₁ v₂ => ?_, fun v₁ v₂ => ?_⟩
  · have hleaf : leafMatrix (s2ChartTensor A' B' C' s2SymCone) ![r, v₁ ^ 2, v₁ * v₂, v₂ ^ 2] =
        L * leafMatrix (s2ChartTensor A B C s2SymCone) ![r, v₁ ^ 2, v₁ * v₂, v₂ ^ 2] * R := by
      simp [leafMatrix, ← hmul, Matrix.mul_sum, Matrix.sum_mul]
    rw [hleaf, Matrix.det_mul, Matrix.det_mul, hc r v₁ v₂]; ring
  · have hB : s2BlockSum B' (coneVec v₁ v₂) = H * s2BlockSum B (coneVec v₁ v₂) := by
      simp [s2BlockSum, B', Matrix.mul_sum]
    rw [cB, hB, ← Matrix.mulVec_mulVec]; rfl
  · have hC : s2BlockSum C' (coneVec v₁ v₂) = s2BlockSum C (coneVec v₁ v₂) * H⁻¹ := by
      simp [s2BlockSum, C', Matrix.sum_mul]
    rw [cC, hC, ← Matrix.vecMul_vecMul]; rfl

private def sym2Left (K : M2) : M3 :=
  !![K 0 0 ^ 2, 2 * K 0 0 * K 0 1, K 0 1 ^ 2;
     K 0 0 * K 1 0, K 0 0 * K 1 1 + K 0 1 * K 1 0, K 0 1 * K 1 1;
     K 1 0 ^ 2, 2 * K 1 0 * K 1 1, K 1 1 ^ 2]

private theorem sym2Left_det (K : M2) : (sym2Left K).det = K.det ^ 3 := by
  rw [Matrix.det_fin_three, Matrix.det_fin_two]
  simp only [sym2Left, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

private theorem sym2Left_cone (K : M2) (v₁ v₂ : ℝ) :
    sym2Left K *ᵥ coneVec v₁ v₂ = coneVec (K 0 0 * v₁ + K 0 1 * v₂) (K 1 0 * v₁ + K 1 1 * v₂) := by
  ext i; fin_cases i <;>
    simp [sym2Left, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> ring

private theorem s2SymCone_sym2Left (K : M2) (w : Fin 3 → ℝ) :
    s2BlockSum s2SymCone (sym2Left K *ᵥ w) = K * s2BlockSum s2SymCone w * Kᵀ := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s2SymCone_sum, sym2Left, Matrix.mul_apply, dotProduct,
      Fin.sum_univ_three, Fin.sum_univ_two] <;> ring

private theorem s2Chart_bottomGL2 (A B C : S2Blocks) (K : M2) (hK : K.det ≠ 0) :
    let M : M3 := sym2Left K
    let A' : S2Blocks := fun k => s2BlockSum A (M *ᵥ Pi.single k 1)
    let B' : S2Blocks := fun k => s2BlockSum B (M *ᵥ Pi.single k 1) * K⁻¹ᵀ
    let C' : S2Blocks := fun k => K⁻¹ * s2BlockSum C (M *ᵥ Pi.single k 1)
    (HasRankLe (s2ChartTensor A' B' C' s2SymCone) 8 → HasRankLe (s2ChartTensor A B C s2SymCone) 8) ∧
    (ConeVanish A B C → ConeVanish A' B' C') ∧
    (∀ v₁ v₂, cB B' v₁ v₂ = (K.det)⁻¹ • cB B (K 0 0 * v₁ + K 0 1 * v₂) (K 1 0 * v₁ + K 1 1 * v₂)) ∧
    (∀ v₁ v₂, cC C' v₁ v₂ = (K.det)⁻¹ • cC C (K 0 0 * v₁ + K 0 1 * v₂) (K 1 0 * v₁ + K 1 1 * v₂)) := by
  intro M A' B' C'
  have hKu : IsUnit K.det := isUnit_iff_ne_zero.mpr hK
  let L : M4 := s2BlockMatrix 1 0 0 K⁻¹
  let R : M4 := s2BlockMatrix 1 0 0 K⁻¹ᵀ
  let S : M4 := !![1, 0, 0, 0; 0, M 0 0, M 0 1, M 0 2; 0, M 1 0, M 1 1, M 1 2; 0, M 2 0, M 2 1, M 2 2]
  have hL : L.det ≠ 0 := by rw [s2BlockMatrix_det_diag, Matrix.det_one, one_mul]; exact det_inv_ne_zero K hK
  have hR : R.det ≠ 0 := by
    rw [s2BlockMatrix_det_diag, Matrix.det_one, one_mul, Matrix.det_transpose]; exact det_inv_ne_zero K hK
  have hS : S.det ≠ 0 := by
    have : S.det = M.det := by rw [det_fin_four, Matrix.det_fin_three]; simp [S]
    rw [this, show M.det = K.det ^ 3 from sym2Left_det K]; exact pow_ne_zero 3 hK
  have hKKt : Kᵀ * K⁻¹ᵀ = 1 := by
    rw [← Matrix.transpose_mul, Matrix.nonsing_inv_mul K hKu, Matrix.transpose_one]
  have hKtK : K⁻¹ᵀ * Kᵀ = 1 := by
    rw [← Matrix.transpose_mul, Matrix.mul_nonsing_inv K hKu, Matrix.transpose_one]
  have hT_eq (k : Fin 3) : K⁻¹ * s2BlockSum s2SymCone (M *ᵥ Pi.single k 1) * K⁻¹ᵀ = s2SymCone k := by
    calc K⁻¹ * s2BlockSum s2SymCone (M *ᵥ Pi.single k 1) * K⁻¹ᵀ
        = K⁻¹ * (K * s2BlockSum s2SymCone (Pi.single k 1) * Kᵀ) * K⁻¹ᵀ := by rw [s2SymCone_sym2Left]
      _ = (K⁻¹ * K) * s2BlockSum s2SymCone (Pi.single k 1) * (Kᵀ * K⁻¹ᵀ) := by noncomm_ring
      _ = s2BlockSum s2SymCone (Pi.single k 1) := by rw [Matrix.nonsing_inv_mul K hKu, hKKt, Matrix.one_mul, Matrix.mul_one]
      _ = s2SymCone k := by simp [s2BlockSum]
  have hSk (j : Fin 3) : S *ᵥ Pi.single j.succ 1 =
      ![0, (M *ᵥ Pi.single j 1) 0, (M *ᵥ Pi.single j 1) 1, (M *ᵥ Pi.single j 1) 2] := by
    ext i; fin_cases i <;> fin_cases j <;>
      simp [S, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]
  have hleaf_j (j : Fin 3) : leafMatrix (s2ChartTensor A B C s2SymCone) (S *ᵥ Pi.single j.succ 1) =
      s2BlockMatrix (s2BlockSum A (M *ᵥ Pi.single j 1)) (s2BlockSum B (M *ᵥ Pi.single j 1))
        (s2BlockSum C (M *ᵥ Pi.single j 1)) (s2BlockSum s2SymCone (M *ᵥ Pi.single j 1)) := by
    rw [hSk j, s2Chart_leafMatrix_eq_r3Block22, s2BlockMatrix_eq_r3Block22]
    have hv : ![(M *ᵥ Pi.single j 1) 0, (M *ᵥ Pi.single j 1) 1, (M *ᵥ Pi.single j 1) 2] =
        M *ᵥ Pi.single j 1 := by ext i; fin_cases i <;> rfl
    rw [hv]; simp
  have hblk (X Y Z W : M2) : L * s2BlockMatrix X Y Z W * R =
      s2BlockMatrix X (Y * K⁻¹ᵀ) (K⁻¹ * Z) (K⁻¹ * W * K⁻¹ᵀ) := by
    dsimp [L, R]; rw [s2BlockMatrix_mul, s2BlockMatrix_mul]; simp
  have hslice (k : Fin 4) :
      L * leafMatrix (s2ChartTensor A B C s2SymCone) (S *ᵥ Pi.single k 1) * R =
        s2ChartTensor A' B' C' s2SymCone k := by
    fin_cases k <;> dsimp
    · have hS0 : S *ᵥ Pi.single 0 1 = Pi.single 0 1 := by
        ext i; fin_cases i <;> simp [S, Matrix.mulVec_single]
      rw [hS0, show leafMatrix (s2ChartTensor A B C s2SymCone) (Pi.single 0 1) = s2ChartS by simp [leafMatrix, s2ChartTensor],
        s2ChartS_eq_block, hblk]; simp [s2ChartTensor, s2ChartS_eq_block]
    · rw [show (1 : Fin 4) = (0 : Fin 3).succ from rfl, hleaf_j 0, hblk, hT_eq 0]; rfl
    · rw [show (2 : Fin 4) = (1 : Fin 3).succ from rfl, hleaf_j 1, hblk, hT_eq 1]; rfl
    · rw [show (3 : Fin 4) = (2 : Fin 3).succ from rfl, hleaf_j 2, hblk, hT_eq 2]; rfl
  have hsum_map (X : S2Blocks) (w : Fin 3 → ℝ) :
      s2BlockSum (fun k => s2BlockSum X (M *ᵥ Pi.single k 1)) w = s2BlockSum X (M *ᵥ w) := by
    have hw : w = ∑ k : Fin 3, w k • Pi.single k 1 := by ext i; simp [Finset.sum_apply, Pi.single_apply]
    conv_rhs => rw [hw]
    simp only [Matrix.mulVec_sum, Matrix.mulVec_smul, s2BlockSum, Finset.sum_apply, Pi.smul_apply,
      smul_eq_mul, Finset.sum_smul, Finset.smul_sum, mul_smul]
    rw [Finset.sum_comm]
  have hKinv_J (v₁ v₂ : ℝ) :
      K⁻¹ᵀ *ᵥ ![-v₂, v₁] =
        (K.det)⁻¹ • ![-(K 1 0 * v₁ + K 1 1 * v₂), K 0 0 * v₁ + K 0 1 * v₂] := by
    have hmul : Kᵀ *ᵥ ((K.det)⁻¹ • ![-(K 1 0 * v₁ + K 1 1 * v₂), K 0 0 * v₁ + K 0 1 * v₂]) =
        ![-v₂, v₁] := by
      ext i; fin_cases i <;>
        simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.det_fin_two] <;>
        field_simp [show K 0 0 * K 1 1 - K 0 1 * K 1 0 ≠ 0 from by simpa [Matrix.det_fin_two] using hK] <;>
        ring
    rw [← hmul, Matrix.mulVec_mulVec, hKtK, Matrix.one_mulVec]
  have hJ_Kinv (v₁ v₂ : ℝ) :
      ![-v₂, v₁] ᵥ* K⁻¹ =
        (K.det)⁻¹ • ![-(K 1 0 * v₁ + K 1 1 * v₂), K 0 0 * v₁ + K 0 1 * v₂] := by
    simpa [Matrix.mulVec_transpose] using hKinv_J v₁ v₂
  refine ⟨fun h => tensor_slice_equiv _ S hS (tensor_lr_equiv _ L R hL hR (by simpa only [hslice] using h)),
    fun hc r v₁ v₂ => ?_, fun v₁ v₂ => ?_, fun v₁ v₂ => ?_⟩
  · have hleaf : leafMatrix (s2ChartTensor A' B' C' s2SymCone) ![r, v₁ ^ 2, v₁ * v₂, v₂ ^ 2] =
        L * leafMatrix (s2ChartTensor A B C s2SymCone)
          ![r, (K 0 0 * v₁ + K 0 1 * v₂) ^ 2,
            (K 0 0 * v₁ + K 0 1 * v₂) * (K 1 0 * v₁ + K 1 1 * v₂),
            (K 1 0 * v₁ + K 1 1 * v₂) ^ 2] * R := by
      have harg : S *ᵥ ![r, v₁ ^ 2, v₁ * v₂, v₂ ^ 2] =
          ![r, (K 0 0 * v₁ + K 0 1 * v₂) ^ 2,
            (K 0 0 * v₁ + K 0 1 * v₂) * (K 1 0 * v₁ + K 1 1 * v₂),
            (K 1 0 * v₁ + K 1 1 * v₂) ^ 2] := by
        have hcone := sym2Left_cone K v₁ v₂
        ext i; fin_cases i
        · simp [S, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
        · simpa [S, M, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three] using congrFun hcone 0
        · simpa [S, M, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three] using congrFun hcone 1
        · simpa [S, M, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three] using congrFun hcone 2
      rw [← harg]
      have hlin : ∀ u : V4, leafMatrix (s2ChartTensor A' B' C' s2SymCone) u =
          L * leafMatrix (s2ChartTensor A B C s2SymCone) (S *ᵥ u) * R := fun u => by
        have hu : u = ∑ k : Fin 4, u k • Pi.single k 1 := by ext i; simp [Finset.sum_apply, Pi.single_apply]
        conv_rhs => rw [hu]
        simp only [Matrix.mulVec_sum, Matrix.mulVec_smul, leafMatrix, Finset.sum_apply, Pi.smul_apply,
          smul_eq_mul, Finset.sum_smul, mul_smul, Matrix.mul_sum, Matrix.sum_mul,
          Matrix.mul_smul, Matrix.smul_mul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun k _ => by
          have hk := congrArg (u k • ·) (hslice k)
          simpa only [leafMatrix, Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_smul, Matrix.smul_mul,
            Finset.smul_sum] using hk.symm
      exact hlin _
    rw [hleaf, Matrix.det_mul, Matrix.det_mul, hc]; ring
  · have hB : s2BlockSum B' (coneVec v₁ v₂) = s2BlockSum B (M *ᵥ coneVec v₁ v₂) * K⁻¹ᵀ := by
      simp only [B', s2BlockSum, ← Matrix.smul_mul, ← Matrix.sum_mul]
      exact congrArg (· * K⁻¹ᵀ) (hsum_map B (coneVec v₁ v₂))
    rw [cB, hB, ← Matrix.mulVec_mulVec, hKinv_J, Matrix.mulVec_smul, sym2Left_cone]; rfl
  · have hC : s2BlockSum C' (coneVec v₁ v₂) = K⁻¹ * s2BlockSum C (M *ᵥ coneVec v₁ v₂) := by
      simp only [C', s2BlockSum, ← Matrix.mul_smul, ← Matrix.mul_sum]
      exact congrArg (K⁻¹ * ·) (hsum_map C (coneVec v₁ v₂))
    rw [cC, hC, ← Matrix.vecMul_vecMul, hJ_Kinv, Matrix.smul_vecMul, sym2Left_cone]; rfl

private theorem s2Chart_shears (A B C : S2Blocks) (W₁ W₂ : M2) :
    let A' : S2Blocks := fun k => A k + W₁ * C k + B k * W₂ + W₁ * s2SymCone k * W₂
    let B' : S2Blocks := fun k => B k + W₁ * s2SymCone k
    let C' : S2Blocks := fun k => C k + s2SymCone k * W₂
    (HasRankLe (s2ChartTensor A' B' C' s2SymCone) 8 → HasRankLe (s2ChartTensor A B C s2SymCone) 8) ∧
    (ConeVanish A B C → ConeVanish A' B' C') ∧
    (∀ v₁ v₂, cB B' v₁ v₂ = cB B v₁ v₂) ∧
    (∀ v₁ v₂, cC C' v₁ v₂ = cC C v₁ v₂) := by
  intro A' B' C'
  let L : M4 := s2BlockMatrix 1 W₁ 0 1
  let R : M4 := s2BlockMatrix 1 0 W₂ 1
  have hL : L.det ≠ 0 := by rw [s2BlockMatrix_det_upper]; exact one_ne_zero
  have hR : R.det ≠ 0 := by rw [s2BlockMatrix_det_lower]; exact one_ne_zero
  have hmul (k : Fin 4) : L * s2ChartTensor A B C s2SymCone k * R =
      s2ChartTensor A' B' C' s2SymCone k := by
    fin_cases k <;> dsimp [L, R, A', B', C', s2ChartTensor]
    · rw [s2ChartS_eq_block, s2BlockMatrix_mul, s2BlockMatrix_mul]; simp
    all_goals
      rw [s2BlockMatrix_mul, s2BlockMatrix_mul]
      simp [Matrix.add_mul, add_assoc]
  refine ⟨fun h => tensor_lr_equiv _ L R hL hR (by simpa only [hmul] using h), fun hc r v₁ v₂ => ?_,
    fun v₁ v₂ => ?_, fun v₁ v₂ => ?_⟩
  · have hleaf : leafMatrix (s2ChartTensor A' B' C' s2SymCone) ![r, v₁ ^ 2, v₁ * v₂, v₂ ^ 2] =
        L * leafMatrix (s2ChartTensor A B C s2SymCone) ![r, v₁ ^ 2, v₁ * v₂, v₂ ^ 2] * R := by
      simp [leafMatrix, ← hmul, Matrix.mul_sum, Matrix.sum_mul]
    rw [hleaf, Matrix.det_mul, Matrix.det_mul, hc r v₁ v₂]; ring
  · ext i; fin_cases i <;>
      simp [cB, B', s2BlockSum, coneVec, s2SymCone, Matrix.mul_apply, Matrix.mulVec, dotProduct,
        Fin.sum_univ_three, Fin.sum_univ_two] <;> ring
  · ext j; fin_cases j <;>
      simp [cC, C', s2BlockSum, coneVec, s2SymCone, Matrix.mul_apply, Matrix.vecMul, dotProduct,
        Fin.sum_univ_three, Fin.sum_univ_two] <;> ring

private theorem s2Chart_traceless (A B C : S2Blocks) :
    let A' : S2Blocks := fun k => A k - ((A k).trace / 2) • (1 : M2)
    (HasRankLe (s2ChartTensor A' B C s2SymCone) 8 → HasRankLe (s2ChartTensor A B C s2SymCone) 8) ∧
    (ConeVanish A B C → ConeVanish A' B C) ∧
    (∀ k, (A' k).trace = 0) := by
  intro A'
  let t : Fin 3 → ℝ := fun k => -(A k).trace / 2
  let S : M4 := !![1, t 0, t 1, t 2; 0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]
  have hS : S.det ≠ 0 := by rw [det_fin_four]; norm_num [S]
  have hslice (k : Fin 4) : leafMatrix (s2ChartTensor A B C s2SymCone) (S *ᵥ Pi.single k 1) =
      s2ChartTensor A' B C s2SymCone k := by
    fin_cases k <;> ext i j <;> fin_cases i <;> fin_cases j <;>
      simp [S, t, A', leafMatrix, s2ChartTensor, s2ChartS, s2BlockMatrix, Matrix.mulVec_single,
        Matrix.trace, Fin.sum_univ_four, Fin.sum_univ_two] <;> ring
  refine ⟨fun h => tensor_slice_equiv _ S hS (by simpa only [hslice] using h), fun hc r v₁ v₂ => ?_,
    fun k => by simp [A', Matrix.trace, Fin.sum_univ_two]; ring⟩
  have hleaf : leafMatrix (s2ChartTensor A' B C s2SymCone) ![r, v₁ ^ 2, v₁ * v₂, v₂ ^ 2] =
      leafMatrix (s2ChartTensor A B C s2SymCone)
        ![r + t 0 * v₁ ^ 2 + t 1 * (v₁ * v₂) + t 2 * v₂ ^ 2, v₁ ^ 2, v₁ * v₂, v₂ ^ 2] := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [A', t, leafMatrix, s2ChartTensor, s2ChartS, s2BlockMatrix, Matrix.trace,
        Fin.sum_univ_four, Fin.sum_univ_two] <;> ring
  rw [hleaf]; exact hc _ v₁ v₂

/-! ### 3. Kernel of `cB` / `cC` and Univariate Polynomial Representation -/

private theorem binary_cubic_coeffs_zero {a₀ a₁ a₂ a₃ : ℝ}
    (h : ∀ v₁ v₂ : ℝ, a₀ * v₁ ^ 3 + a₁ * v₁ ^ 2 * v₂ + a₂ * v₁ * v₂ ^ 2 + a₃ * v₂ ^ 3 = 0) :
    a₀ = 0 ∧ a₁ = 0 ∧ a₂ = 0 ∧ a₃ = 0 := by
  have h10 := h 1 0; have h01 := h 0 1; have h11 := h 1 1; have h1m1 := h 1 (-1)
  have h21 := h 2 1
  norm_num at h10 h01 h11 h1m1 h21
  exact ⟨h10, by linarith, by linarith, h01⟩

private theorem cB_eq_iff (B₁ B₂ : S2Blocks) :
    (∀ v₁ v₂, cB B₁ v₁ v₂ = cB B₂ v₁ v₂) ↔ ∃ W : M2, ∀ k, B₁ k = B₂ k + W * s2SymCone k := by
  constructor
  · intro h
    let D : S2Blocks := fun k => B₁ k - B₂ k
    have hD (i : Fin 2) (v₁ v₂ : ℝ) :
        D 0 i 1 * v₁ ^ 3 + (D 1 i 1 - D 0 i 0) * v₁ ^ 2 * v₂ +
          (D 2 i 1 - D 1 i 0) * v₁ * v₂ ^ 2 + (-D 2 i 0) * v₂ ^ 3 = 0 := by
      have hi := congrFun (h v₁ v₂) i
      simp only [cB, s2BlockSum, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
        Fin.sum_univ_two, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at hi
      dsimp [D]; linarith
    let W : M2 := Matrix.of fun i j => if j = 0 then D 0 i 0 else D 2 i 1
    refine ⟨W, fun k => ?_⟩
    ext i j
    obtain ⟨c0, c1, c2, c3⟩ := binary_cubic_coeffs_zero (hD i)
    dsimp [D] at c0 c1 c2 c3
    fin_cases k <;> fin_cases j <;> dsimp <;>
      simp only [Matrix.mul_apply, Fin.sum_univ_two, W, D, s2SymCone,
        Matrix.of_apply, Matrix.sub_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
        ite_true, ite_false, one_ne_zero] <;> linarith
  · rintro ⟨W, hW⟩ v₁ v₂
    ext i; fin_cases i <;>
      simp [cB, hW, s2BlockSum, coneVec, s2SymCone, Matrix.mul_apply, Matrix.mulVec, dotProduct,
        Fin.sum_univ_three, Fin.sum_univ_two] <;> ring

private theorem cC_eq_iff (C₁ C₂ : S2Blocks) :
    (∀ v₁ v₂, cC C₁ v₁ v₂ = cC C₂ v₁ v₂) ↔ ∃ W : M2, ∀ k, C₁ k = C₂ k + s2SymCone k * W := by
  have htr (X : S2Blocks) (v₁ v₂ : ℝ) : cB (fun k => (X k)ᵀ) v₁ v₂ = cC X v₁ v₂ := by
    ext i; fin_cases i <;>
      simp [cB, cC, s2BlockSum, coneVec, Matrix.mulVec, Matrix.vecMul, dotProduct,
        Fin.sum_univ_three, Fin.sum_univ_two] <;> ring
  constructor
  · intro h
    obtain ⟨W, hW⟩ := (cB_eq_iff (fun k => (C₁ k)ᵀ) (fun k => (C₂ k)ᵀ)).mp
      (fun v₁ v₂ => by rw [htr, htr]; exact h v₁ v₂)
    refine ⟨Wᵀ, fun k => ?_⟩
    have hk := congrArg Matrix.transpose (hW k)
    have hTs : (s2SymCone k)ᵀ = s2SymCone k := by
      fin_cases k <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [s2SymCone]
    simpa [Matrix.transpose_add, Matrix.transpose_mul, hTs] using hk
  · rintro ⟨W, hW⟩ v₁ v₂
    rw [← htr, ← htr]
    apply (cB_eq_iff (fun k => (C₁ k)ᵀ) (fun k => (C₂ k)ᵀ)).mpr
    refine ⟨Wᵀ, fun k => ?_⟩
    have hTs : (s2SymCone k)ᵀ = s2SymCone k := by
      fin_cases k <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [s2SymCone]
    rw [hW k, Matrix.transpose_add, Matrix.transpose_mul, hTs]

private def cCCoeff (C : S2Blocks) (j : Fin 2) : Fin 4 → ℝ :=
  ![C 0 1 j, C 1 1 j - C 0 0 j, C 2 1 j - C 1 0 j, -C 2 0 j]

private def cCPoly (C : S2Blocks) (j : Fin 2) : Polynomial ℝ :=
  Polynomial.C (cCCoeff C j 0) * Polynomial.X ^ 3 + Polynomial.C (cCCoeff C j 1) * Polynomial.X ^ 2 +
    Polynomial.C (cCCoeff C j 2) * Polynomial.X + Polynomial.C (cCCoeff C j 3)

private theorem cC_expand (C : S2Blocks) (v₁ v₂ : ℝ) (j : Fin 2) :
    cC C v₁ v₂ j = cCCoeff C j 0 * v₁ ^ 3 + cCCoeff C j 1 * v₁ ^ 2 * v₂ +
      cCCoeff C j 2 * v₁ * v₂ ^ 2 + cCCoeff C j 3 * v₂ ^ 3 := by
  fin_cases j <;>
    simp [cC, cCCoeff, s2BlockSum, coneVec, Matrix.vecMul, dotProduct,
      Fin.sum_univ_three, Fin.sum_univ_two] <;> ring

private theorem eval_cCPoly (C : S2Blocks) (j : Fin 2) (t : ℝ) :
    (cCPoly C j).eval t = cC C t 1 j := by
  rw [cC_expand]; simp [cCPoly]

private def cStd (a b : Fin 4 → ℝ) : S2Blocks :=
  ![!![0, 0; a 0, b 0], !![-a 2, -b 2; a 1, b 1], !![-a 3, -b 3; 0, 0]]

private theorem cC_cStd (a b : Fin 4 → ℝ) (v₁ v₂ : ℝ) :
    cC (cStd a b) v₁ v₂ =
      ![a 0 * v₁ ^ 3 + a 1 * v₁ ^ 2 * v₂ + a 2 * v₁ * v₂ ^ 2 + a 3 * v₂ ^ 3,
        b 0 * v₁ ^ 3 + b 1 * v₁ ^ 2 * v₂ + b 2 * v₁ * v₂ ^ 2 + b 3 * v₂ ^ 3] := by
  ext j; fin_cases j <;>
    simp [cC, cStd, s2BlockSum, coneVec, Matrix.vecMul, dotProduct,
      Fin.sum_univ_three, Fin.sum_univ_two] <;> ring

private theorem poly2_coeffs (a₂ a₁ a₀ : ℝ) :
    let p : Polynomial ℝ := Polynomial.C a₂ * Polynomial.X ^ 2 + Polynomial.C a₁ * Polynomial.X + Polynomial.C a₀
    p.coeff 2 = a₂ ∧ p.coeff 1 = a₁ ∧ p.coeff 0 = a₀ := by
  refine ⟨?_, ?_, ?_⟩ <;>
    simp only [Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_X, Polynomial.coeff_C] <;> norm_num

private theorem poly3_coeffs (a₃ a₂ a₁ a₀ : ℝ) :
    let p : Polynomial ℝ := Polynomial.C a₃ * Polynomial.X ^ 3 + Polynomial.C a₂ * Polynomial.X ^ 2 +
      Polynomial.C a₁ * Polynomial.X + Polynomial.C a₀
    p.coeff 3 = a₃ ∧ p.coeff 2 = a₂ ∧ p.coeff 1 = a₁ ∧ p.coeff 0 = a₀ := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    simp only [Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_X, Polynomial.coeff_C] <;> norm_num

private theorem poly4_coeffs (a₄ a₃ a₂ a₁ a₀ : ℝ) :
    let p : Polynomial ℝ := Polynomial.C a₄ * Polynomial.X ^ 4 + Polynomial.C a₃ * Polynomial.X ^ 3 +
      Polynomial.C a₂ * Polynomial.X ^ 2 + Polynomial.C a₁ * Polynomial.X + Polynomial.C a₀
    p.coeff 4 = a₄ ∧ p.coeff 3 = a₃ ∧ p.coeff 2 = a₂ ∧ p.coeff 1 = a₁ ∧ p.coeff 0 = a₀ := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_X, Polynomial.coeff_C] <;> norm_num

private theorem poly2_eq_zero_iff (a₂ a₁ a₀ : ℝ) :
    Polynomial.C a₂ * Polynomial.X ^ 2 + Polynomial.C a₁ * Polynomial.X + Polynomial.C a₀ = 0 →
      a₂ = 0 ∧ a₁ = 0 ∧ a₀ = 0 := fun h => by
  have hc := poly2_coeffs a₂ a₁ a₀
  exact ⟨by rw [← hc.1, h]; rfl, by rw [← hc.2.1, h]; rfl, by rw [← hc.2.2, h]; rfl⟩

private theorem poly3_eq_zero_iff (a₃ a₂ a₁ a₀ : ℝ) :
    Polynomial.C a₃ * Polynomial.X ^ 3 + Polynomial.C a₂ * Polynomial.X ^ 2 +
      Polynomial.C a₁ * Polynomial.X + Polynomial.C a₀ = 0 →
      a₃ = 0 ∧ a₂ = 0 ∧ a₁ = 0 ∧ a₀ = 0 := fun h => by
  have hc := poly3_coeffs a₃ a₂ a₁ a₀
  exact ⟨by rw [← hc.1, h]; rfl, by rw [← hc.2.1, h]; rfl,
    by rw [← hc.2.2.1, h]; rfl, by rw [← hc.2.2.2, h]; rfl⟩

private theorem poly4_eq_zero_iff (a₄ a₃ a₂ a₁ a₀ : ℝ) :
    Polynomial.C a₄ * Polynomial.X ^ 4 + Polynomial.C a₃ * Polynomial.X ^ 3 +
      Polynomial.C a₂ * Polynomial.X ^ 2 + Polynomial.C a₁ * Polynomial.X + Polynomial.C a₀ = 0 →
      a₄ = 0 ∧ a₃ = 0 ∧ a₂ = 0 ∧ a₁ = 0 ∧ a₀ = 0 := fun h => by
  have hc := poly4_coeffs a₄ a₃ a₂ a₁ a₀
  exact ⟨by rw [← hc.1, h]; rfl, by rw [← hc.2.1, h]; rfl, by rw [← hc.2.2.1, h]; rfl,
    by rw [← hc.2.2.2.1, h]; rfl, by rw [← hc.2.2.2.2, h]; rfl⟩

/-! ### 4. Core Strict Equivalence for `d = 3` (`L₃`) and `d = 2` (`L₂ ⊕ [1]`) -/

private theorem poly_natDegree_le_two (r₂ r₁ r₀ : ℝ) :
    (Polynomial.C r₂ * Polynomial.X ^ 2 + Polynomial.C r₁ * Polynomial.X + Polynomial.C r₀).natDegree ≤ 2 := by
  refine (Polynomial.natDegree_add_le _ _).trans (max_le ?_ (by simp))
  exact (Polynomial.natDegree_add_le _ _).trans
    (max_le ((Polynomial.natDegree_C_mul_le _ _).trans (by simp))
      ((Polynomial.natDegree_C_mul_le _ _).trans (by simp)))

private theorem poly_natDegree_le_one (r₁ r₀ : ℝ) :
    (Polynomial.C r₁ * Polynomial.X + Polynomial.C r₀).natDegree ≤ 1 := by
  exact (Polynomial.natDegree_add_le _ _).trans
    (max_le ((Polynomial.natDegree_C_mul_le _ _).trans (by simp)) (by simp))

private theorem s2SymCone_d3_hasRankLe_eight (A B C : S2Blocks)
    (hlead : cCCoeff C 0 0 ≠ 0 ∨ cCCoeff C 1 0 ≠ 0)
    (hcop : IsCoprime (cCPoly C 0) (cCPoly C 1)) :
    HasRankLe (s2ChartTensor A B C s2SymCone) 8 := by
  let a := cCCoeff C 0; let b := cCCoeff C 1
  have hCeq : ∀ v₁ v₂, cC C v₁ v₂ = cC (cStd a b) v₁ v₂ := fun v₁ v₂ => by
    ext j; rw [cC_expand, cC_cStd]; fin_cases j <;> rfl
  obtain ⟨W₀, hW₀⟩ := (cC_eq_iff C (cStd a b)).mp hCeq
  obtain ⟨hback, _, _, _⟩ := s2Chart_shears A B C 0 (-W₀)
  apply hback
  have hC' : (fun k => C k + s2SymCone k * -W₀) = cStd a b := by
    funext k; rw [hW₀ k]; simp
  rw [hC']
  let Q : M4 :=
    !![-b 3, b 2, -b 1, b 0;
       a 3, -a 2, a 1, -a 0;
       0, a 0 * b 3 - a 3 * b 0, -a 0 * b 2 + a 2 * b 0, a 0 * b 1 - a 1 * b 0;
       -a 2 * b 3 + a 3 * b 2, a 1 * b 3 - a 3 * b 1, -a 0 * b 3 + a 3 * b 0, 0]
  let W : M3 :=
    !![a 0 * b 3 - a 3 * b 0, -a 0 * b 2 + a 2 * b 0, a 0 * b 1 - a 1 * b 0;
       a 1 * b 3 - a 3 * b 1, -a 0 * b 3 - a 1 * b 2 + a 2 * b 1 + a 3 * b 0, a 0 * b 2 - a 2 * b 0;
       a 2 * b 3 - a 3 * b 2, -a 1 * b 3 + a 3 * b 1, a 0 * b 3 - a 3 * b 0]
  have hQdet : Q.det ≠ 0 := by
    intro h0
    have hQt0 : Qᵀ.det = 0 := by rw [Matrix.det_transpose]; exact h0
    obtain ⟨c, hc_ne, hQc⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hQt0
    have e0 := congrFun hQc 0; have e1 := congrFun hQc 1
    have e2 := congrFun hQc 2; have e3 := congrFun hQc 3
    simp only [Q, Matrix.mulVec, Matrix.transpose_apply, dotProduct, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
      Pi.zero_apply] at e0 e1 e2 e3
    let r₁ : Polynomial ℝ := Polynomial.C (c 2 * a 0) * Polynomial.X ^ 2 +
      Polynomial.C (c 0) * Polynomial.X + Polynomial.C (-c 3 * a 3)
    let r₀ : Polynomial ℝ := Polynomial.C (c 2 * b 0) * Polynomial.X ^ 2 +
      Polynomial.C (c 1) * Polynomial.X + Polynomial.C (-c 3 * b 3)
    have hpoly : r₁ * cCPoly C 1 = r₀ * cCPoly C 0 := by
      apply Polynomial.funext; intro x
      simp only [Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_C, Polynomial.eval_X,
        Polynomial.eval_pow, r₁, r₀, cCPoly]
      change (c 2 * a 0 * x ^ 2 + c 0 * x + -c 3 * a 3) *
          (b 0 * x ^ 3 + b 1 * x ^ 2 + b 2 * x + b 3) =
        (c 2 * b 0 * x ^ 2 + c 1 * x + -c 3 * b 3) *
          (a 0 * x ^ 3 + a 1 * x ^ 2 + a 2 * x + a 3)
      linear_combination x ^ 4 * e3 - x ^ 3 * e2 + x ^ 2 * e1 - x * e0
    have hr10 : r₁ = 0 ∧ r₀ = 0 := by
      have hdvd1 : cCPoly C 0 ∣ r₁ := hcop.dvd_of_dvd_mul_right ⟨r₀, by rw [hpoly, mul_comm]⟩
      have hdvd0 : cCPoly C 1 ∣ r₀ := hcop.symm.dvd_of_dvd_mul_right ⟨r₁, by rw [← hpoly, mul_comm]⟩
      have hdeg (j : Fin 2) (h : cCCoeff C j 0 ≠ 0) : (cCPoly C j).natDegree = 3 := by
        have hlt : (Polynomial.C (cCCoeff C j 1) * Polynomial.X ^ 2 +
            Polynomial.C (cCCoeff C j 2) * Polynomial.X + Polynomial.C (cCCoeff C j 3)).natDegree <
            (Polynomial.C (cCCoeff C j 0) * Polynomial.X ^ 3).natDegree := by
          rw [Polynomial.natDegree_C_mul_X_pow 3 _ h]
          exact Nat.lt_of_le_of_lt (poly_natDegree_le_two _ _ _) (by omega)
        have hrew : cCPoly C j = Polynomial.C (cCCoeff C j 0) * Polynomial.X ^ 3 +
            (Polynomial.C (cCCoeff C j 1) * Polynomial.X ^ 2 +
              Polynomial.C (cCCoeff C j 2) * Polynomial.X + Polynomial.C (cCCoeff C j 3)) := by
          dsimp [cCPoly]; ring
        rw [hrew, Polynomial.natDegree_add_eq_left_of_natDegree_lt hlt,
          Polynomial.natDegree_C_mul_X_pow 3 _ h]
      rcases hlead with ha0 | hb0
      · have hne0 : cCPoly C 0 ≠ 0 := fun hz => ha0 (poly3_eq_zero_iff _ _ _ _ hz).1
        have hr1 : r₁ = 0 := by
          by_contra hr; have hle := Polynomial.natDegree_le_of_dvd hdvd1 hr
          have hr1_deg : r₁.natDegree ≤ 2 := poly_natDegree_le_two _ _ _
          rw [hdeg 0 ha0] at hle; omega
        rw [hr1, zero_mul] at hpoly
        exact ⟨hr1, (mul_eq_zero.mp hpoly.symm).resolve_right hne0⟩
      · have hne1 : cCPoly C 1 ≠ 0 := fun hz => hb0 (poly3_eq_zero_iff _ _ _ _ hz).1
        have hr0 : r₀ = 0 := by
          by_contra hr; have hle := Polynomial.natDegree_le_of_dvd hdvd0 hr
          have hr0_deg : r₀.natDegree ≤ 2 := poly_natDegree_le_two _ _ _
          rw [hdeg 1 hb0] at hle; omega
        rw [hr0, zero_mul] at hpoly
        exact ⟨(mul_eq_zero.mp hpoly).resolve_right hne1, hr0⟩
    obtain ⟨hc2a, hc0, hc3a⟩ := poly2_eq_zero_iff _ _ _ hr10.1
    obtain ⟨hc2b, hc1, hc3b⟩ := poly2_eq_zero_iff _ _ _ hr10.2
    have hc2 : c 2 = 0 := hlead.elim (fun h => (mul_eq_zero.mp hc2a).resolve_right h)
      (fun h => (mul_eq_zero.mp hc2b).resolve_right h)
    have hconst : a 3 ≠ 0 ∨ b 3 ≠ 0 := by
      by_contra h; push Not at h
      obtain ⟨u, v, huv⟩ := hcop
      have h0 := congrArg (Polynomial.eval 0) huv
      simp [cCPoly, a, b, h.1, h.2] at h0
    have hc3 : c 3 = 0 := hconst.elim (fun h => neg_eq_zero.mp ((mul_eq_zero.mp hc3a).resolve_right h))
      (fun h => neg_eq_zero.mp ((mul_eq_zero.mp hc3b).resolve_right h))
    exact hc_ne (funext fun i => by fin_cases i <;> assumption)
  have hWdet : W.det ≠ 0 := by
    have heq : W.det = Q.det := by
      rw [Matrix.det_fin_three, det_fin_four]
      simp only [W, Q, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      ring
    rw [heq]; exact hQdet
  have hcore (s t : ℝ) : s2Core (cStd a b) s2SymCone s t * Q = W * s2L3Core s t := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [s2Core, cStd, s2SymCone, Q, W, s2L3Core, Matrix.mul_apply,
        Fin.sum_univ_four, Fin.sum_univ_three] <;> ring
  refine s2Chart_equiv_L3_or_L2Plus1_hasRankLe_eight _ _ (cStd a b) s2SymCone W⁻¹ Q
    (det_inv_ne_zero W hWdet) hQdet (Or.inl fun s t => ?_)
  rw [Matrix.mul_assoc, hcore, Matrix.nonsing_inv_mul_cancel_left W _ (isUnit_iff_ne_zero.mpr hWdet)]

private theorem s2SymCone_d2_hasRankLe_eight (A B C : S2Blocks)
    (ha0 : cCCoeff C 0 0 = 0) (hb0 : cCCoeff C 1 0 = 0)
    (hlead : cCCoeff C 0 1 ≠ 0 ∨ cCCoeff C 1 1 ≠ 0)
    (hcop : IsCoprime (cCPoly C 0) (cCPoly C 1)) :
    HasRankLe (s2ChartTensor A B C s2SymCone) 8 := by
  let a := cCCoeff C 0; let b := cCCoeff C 1
  have hCeq : ∀ v₁ v₂, cC C v₁ v₂ = cC (cStd a b) v₁ v₂ := fun v₁ v₂ => by
    ext j; rw [cC_expand, cC_cStd]; fin_cases j <;> rfl
  obtain ⟨W₀, hW₀⟩ := (cC_eq_iff C (cStd a b)).mp hCeq
  obtain ⟨hback, _, _, _⟩ := s2Chart_shears A B C 0 (-W₀)
  apply hback
  have hC' : (fun k => C k + s2SymCone k * -W₀) = cStd a b := by
    funext k; rw [hW₀ k]; simp
  rw [hC']
  let Q : M4 :=
    !![b 3, -b 2, b 1, -a 1;
       -a 3, a 2, -a 1, -b 1;
       0, 0, 0, a 1 ^ 2 + b 1 ^ 2;
       a 2 * b 3 - a 3 * b 2, -a 1 * b 3 + a 3 * b 1, 0, 0]
  let W : M3 :=
    !![0, 0, a 1 ^ 2 + b 1 ^ 2;
       -a 1 * b 3 + a 3 * b 1, a 1 * b 2 - a 2 * b 1, a 1 * a 2 + b 1 * b 2;
       -a 2 * b 3 + a 3 * b 2, a 1 * b 3 - a 3 * b 1, a 1 * a 3 + b 1 * b 3]
  have hsq : a 1 ^ 2 + b 1 ^ 2 ≠ 0 := by
    rcases hlead with h | h <;> intro hz
    · nlinarith [sq_pos_of_ne_zero h, sq_nonneg (b 1)]
    · nlinarith [sq_nonneg (a 1), sq_pos_of_ne_zero h]
  have hQdet : Q.det ≠ 0 := by
    intro h0
    have hQt0 : Qᵀ.det = 0 := by rw [Matrix.det_transpose]; exact h0
    obtain ⟨c, hc_ne, hQc⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hQt0
    have d0 := congrFun hQc 0; have d1 := congrFun hQc 1
    have d2 := congrFun hQc 2; have d3 := congrFun hQc 3
    simp only [Q, Matrix.mulVec, Matrix.transpose_apply, dotProduct, Fin.sum_univ_four,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
      Pi.zero_apply] at d0 d1 d2 d3
    let r₁ : Polynomial ℝ := Polynomial.C (c 0) * Polynomial.X + Polynomial.C (-c 3 * a 3)
    let r₀ : Polynomial ℝ := Polynomial.C (c 1) * Polynomial.X + Polynomial.C (-c 3 * b 3)
    have hpoly : r₁ * cCPoly C 1 = r₀ * cCPoly C 0 := by
      apply Polynomial.funext; intro x
      simp only [Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_C, Polynomial.eval_X,
        Polynomial.eval_pow, r₁, r₀, cCPoly, ha0, hb0]
      change (c 0 * x + -c 3 * a 3) * (0 * x ^ 3 + b 1 * x ^ 2 + b 2 * x + b 3) =
        (c 1 * x + -c 3 * b 3) * (0 * x ^ 3 + a 1 * x ^ 2 + a 2 * x + a 3)
      linear_combination x ^ 3 * d2 - x ^ 2 * d1 + x * d0
    have hr10 : r₁ = 0 ∧ r₀ = 0 := by
      have hdvd1 : cCPoly C 0 ∣ r₁ := hcop.dvd_of_dvd_mul_right ⟨r₀, by rw [hpoly, mul_comm]⟩
      have hdvd0 : cCPoly C 1 ∣ r₀ := hcop.symm.dvd_of_dvd_mul_right ⟨r₁, by rw [← hpoly, mul_comm]⟩
      have hdeg (j : Fin 2) (h0j : cCCoeff C j 0 = 0) (h1j : cCCoeff C j 1 ≠ 0) :
          (cCPoly C j).natDegree = 2 := by
        have hlt : (Polynomial.C (cCCoeff C j 2) * Polynomial.X + Polynomial.C (cCCoeff C j 3)).natDegree <
            (Polynomial.C (cCCoeff C j 1) * Polynomial.X ^ 2).natDegree := by
          rw [Polynomial.natDegree_C_mul_X_pow 2 _ h1j]
          exact Nat.lt_of_le_of_lt (poly_natDegree_le_one _ _) (by omega)
        have hrew : cCPoly C j = Polynomial.C (cCCoeff C j 1) * Polynomial.X ^ 2 +
            (Polynomial.C (cCCoeff C j 2) * Polynomial.X + Polynomial.C (cCCoeff C j 3)) := by
          dsimp [cCPoly]; rw [h0j]; simp; ring
        rw [hrew, Polynomial.natDegree_add_eq_left_of_natDegree_lt hlt,
          Polynomial.natDegree_C_mul_X_pow 2 _ h1j]
      rcases hlead with ha1 | hb1
      · have hne0 : cCPoly C 0 ≠ 0 := fun hz => ha1 (poly3_eq_zero_iff _ _ _ _ hz).2.1
        have hr1 : r₁ = 0 := by
          by_contra hr; have hle := Polynomial.natDegree_le_of_dvd hdvd1 hr
          have hr1_deg : r₁.natDegree ≤ 1 := poly_natDegree_le_one _ _
          rw [hdeg 0 ha0 ha1] at hle; omega
        rw [hr1, zero_mul] at hpoly
        exact ⟨hr1, (mul_eq_zero.mp hpoly.symm).resolve_right hne0⟩
      · have hne1 : cCPoly C 1 ≠ 0 := fun hz => hb1 (poly3_eq_zero_iff _ _ _ _ hz).2.1
        have hr0 : r₀ = 0 := by
          by_contra hr; have hle := Polynomial.natDegree_le_of_dvd hdvd0 hr
          have hr0_deg : r₀.natDegree ≤ 1 := poly_natDegree_le_one _ _
          rw [hdeg 1 hb0 hb1] at hle; omega
        rw [hr0, zero_mul] at hpoly
        exact ⟨(mul_eq_zero.mp hpoly).resolve_right hne1, hr0⟩
    have hc0 : c 0 = 0 := by
      have := congrArg (fun p : Polynomial ℝ => p.coeff 1) hr10.1
      simpa [r₁] using this
    have hc1 : c 1 = 0 := by
      have := congrArg (fun p : Polynomial ℝ => p.coeff 1) hr10.2
      simpa [r₀] using this
    have hc3a : -c 3 * a 3 = 0 := by
      have := congrArg (fun p : Polynomial ℝ => p.coeff 0) hr10.1
      simpa [r₁] using this
    have hc3b : -c 3 * b 3 = 0 := by
      have := congrArg (fun p : Polynomial ℝ => p.coeff 0) hr10.2
      simpa [r₀] using this
    have hconst : a 3 ≠ 0 ∨ b 3 ≠ 0 := by
      by_contra h; push Not at h
      obtain ⟨u, v, huv⟩ := hcop
      have h0 := congrArg (Polynomial.eval 0) huv
      simp [cCPoly, a, b, h.1, h.2] at h0
    have hc3 : c 3 = 0 := hconst.elim (fun h => neg_eq_zero.mp ((mul_eq_zero.mp hc3a).resolve_right h))
      (fun h => neg_eq_zero.mp ((mul_eq_zero.mp hc3b).resolve_right h))
    have hc2 : c 2 = 0 := by
      rw [hc0, hc1] at d3
      exact (mul_eq_zero.mp (show (a 1 ^ 2 + b 1 ^ 2) * c 2 = 0 by linarith)).resolve_left hsq
    exact hc_ne (funext fun i => by fin_cases i <;> assumption)
  have hWdet : W.det ≠ 0 := by
    have heq : W.det = -Q.det := by
      rw [Matrix.det_fin_three, det_fin_four]
      simp only [W, Q, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      ring
    rw [heq]; exact neg_ne_zero.mpr hQdet
  have hcore (s t : ℝ) : s2Core (cStd a b) s2SymCone s t * Q = W * s2L2Plus1Core s t := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [s2Core, cStd, s2SymCone, Q, W, s2L2Plus1Core, Matrix.mul_apply,
        Fin.sum_univ_four, Fin.sum_univ_three, a, b, ha0, hb0] <;> ring
  refine s2Chart_equiv_L3_or_L2Plus1_hasRankLe_eight _ _ (cStd a b) s2SymCone W⁻¹ Q
    (det_inv_ne_zero W hWdet) hQdet (Or.inr fun s t => ?_)
  rw [Matrix.mul_assoc, hcore, Matrix.nonsing_inv_mul_cancel_left W _ (isUnit_iff_ne_zero.mpr hWdet)]

/-! ### 5. Closure of `d = 0` and `d = 1` in the Symmetric Cone Chart -/

private theorem s2SymCone_d0_hasRankLe_eight (A B C : S2Blocks)
    (hcone : ConeVanish A B C)
    (hBne : ∃ v₁ v₂, cB B v₁ v₂ ≠ 0) (hCne : ∃ v₁ v₂, cC C v₁ v₂ ≠ 0)
    (w : Fin 2 → ℝ) (hw : w ≠ 0)
    (hprop : ∀ v₁ v₂, w 0 * cC C v₁ v₂ 1 = w 1 * cC C v₁ v₂ 0) :
    HasRankLe (s2ChartTensor A B C s2SymCone) 8 := by
  let H : M2 := !![-w 1, w 0; w 0, w 1]
  have hsq : w 0 ^ 2 + w 1 ^ 2 ≠ 0 := fun h0 => hw <| by
    ext i; fin_cases i
    · change w 0 = 0; nlinarith [sq_nonneg (w 0), sq_nonneg (w 1)]
    · change w 1 = 0; nlinarith [sq_nonneg (w 0), sq_nonneg (w 1)]
  have hH : H.det ≠ 0 := by
    rw [Matrix.det_fin_two]; simp only [H, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
    intro h0; exact hsq (by linarith)
  obtain ⟨hback1, hcone1, hcB1, hcC1⟩ := s2Chart_topGL2 A B C H hH
  apply hback1
  set A₁ := fun k => H * A k * H⁻¹; set B₁ := fun k => H * B k; set C₁ := fun k => C k * H⁻¹
  have hc1 : ConeVanish A₁ B₁ C₁ := hcone1 hcone
  have hHinv : H⁻¹ = (-(w 0 ^ 2 + w 1 ^ 2))⁻¹ • !![w 1, -w 0; -w 0, -w 1] := by
    apply Matrix.inv_eq_right_inv
    rw [Matrix.mul_smul]
    have hm : H * !![w 1, -w 0; -w 0, -w 1] = (-(w 0 ^ 2 + w 1 ^ 2)) • (1 : M2) := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [H, Matrix.mul_apply, Fin.sum_univ_two] <;> ring
    rw [hm, smul_smul, inv_mul_cancel₀ (neg_ne_zero.mpr hsq), one_smul]
  have hC10 (v₁ v₂ : ℝ) : cC C₁ v₁ v₂ 0 = 0 := by
    rw [hcC1, hHinv, Matrix.vecMul_smul]
    simp only [Pi.smul_apply, smul_eq_mul, Matrix.vecMul, dotProduct, Fin.sum_univ_two,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
    linear_combination (-(w 0 ^ 2 + w 1 ^ 2))⁻¹ * (-(hprop v₁ v₂))
  have hC1ne : ∃ v₁ v₂, cC C₁ v₁ v₂ 1 ≠ 0 := by
    obtain ⟨v₁, v₂, hv⟩ := hCne
    refine ⟨v₁, v₂, fun h1 => hv ?_⟩
    have hz : cC C₁ v₁ v₂ = 0 := funext fun j => by fin_cases j <;> [exact hC10 v₁ v₂; exact h1]
    rw [hcC1] at hz
    have := congrArg (· ᵥ* H) hz
    rw [Matrix.vecMul_vecMul, Matrix.nonsing_inv_mul H (isUnit_iff_ne_zero.mpr hH),
      Matrix.vecMul_one, Matrix.zero_vecMul] at this
    exact this
  have hB11 (v₁ v₂ : ℝ) : cB B₁ v₁ v₂ 1 = 0 := by
    have hmul (x y : ℝ) : cC C₁ x y 1 * cB B₁ x y 1 = 0 := by
      have hd := (coneVanish_coeffs hc1 x y).1
      simpa [dotProduct, Fin.sum_univ_two, hC10 x y] using hd
    let pC : Polynomial ℝ := cCPoly C₁ 1
    let pB : Polynomial ℝ :=
      Polynomial.C (B₁ 0 1 1) * Polynomial.X ^ 3 + Polynomial.C (B₁ 1 1 1 - B₁ 0 1 0) * Polynomial.X ^ 2 +
        Polynomial.C (B₁ 2 1 1 - B₁ 1 1 0) * Polynomial.X + Polynomial.C (-B₁ 2 1 0)
    have hpC : pC ≠ 0 := by
      intro hz; obtain ⟨x, y, hxy⟩ := hC1ne
      obtain ⟨c3, c2, c1, c0⟩ := poly3_eq_zero_iff _ _ _ _ hz
      rw [cC_expand, c3, c2, c1, c0] at hxy; simp at hxy
    have hprod : pC * pB = 0 := by
      apply Polynomial.funext; intro t
      rw [Polynomial.eval_mul, Polynomial.eval_zero, show pC.eval t = cC C₁ t 1 1 from eval_cCPoly C₁ 1 t]
      have hpBt : pB.eval t = cB B₁ t 1 1 := by
        simp [pB, cB, s2BlockSum, coneVec, Matrix.mulVec, dotProduct,
          Fin.sum_univ_three, Fin.sum_univ_two]; ring
      rw [hpBt]; exact hmul t 1
    have hpB : pB = 0 := (mul_eq_zero.mp hprod).resolve_left hpC
    obtain ⟨hb0, hb1, hb2, hb3⟩ := poly3_eq_zero_iff _ _ _ _ hpB
    simp only [cB, s2BlockSum, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
      Fin.sum_univ_two, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    linear_combination v₁ ^ 3 * hb0 + v₁ ^ 2 * v₂ * hb1 + v₁ * v₂ ^ 2 * hb2 + v₂ ^ 3 * hb3
  let B₀ : S2Blocks := fun k => !![B₁ k 0 0, B₁ k 0 1; 0, 0]
  let C₀ : S2Blocks := fun k => !![0, C₁ k 0 1; 0, C₁ k 1 1]
  have hB₁B₀ : ∀ v₁ v₂, cB B₁ v₁ v₂ = cB B₀ v₁ v₂ := fun v₁ v₂ => by
    ext i; fin_cases i <;> dsimp
    · simp [cB, B₀, s2BlockSum, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Fin.sum_univ_two]
    · rw [hB11]; simp [cB, B₀, s2BlockSum, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  have hC₁C₀ : ∀ v₁ v₂, cC C₁ v₁ v₂ = cC C₀ v₁ v₂ := fun v₁ v₂ => by
    ext j; fin_cases j <;> dsimp
    · rw [hC10]; simp [cC, C₀, s2BlockSum, coneVec, Matrix.vecMul, dotProduct, Fin.sum_univ_two]
    · simp [cC, C₀, s2BlockSum, coneVec, Matrix.vecMul, dotProduct, Fin.sum_univ_three, Fin.sum_univ_two]
  obtain ⟨W₁, hW₁⟩ := (cB_eq_iff B₁ B₀).mp hB₁B₀
  obtain ⟨W₂, hW₂⟩ := (cC_eq_iff C₁ C₀).mp hC₁C₀
  obtain ⟨hback2, hcone2, _, _⟩ := s2Chart_shears A₁ B₁ C₁ (-W₁) (-W₂)
  apply hback2
  set A₂ := fun k => A₁ k + -W₁ * C₁ k + B₁ k * -W₂ + -W₁ * s2SymCone k * -W₂
  have hB₂ : (fun k => B₁ k + -W₁ * s2SymCone k) = B₀ := by funext k; rw [hW₁ k]; simp
  have hC₂ : (fun k => C₁ k + s2SymCone k * -W₂) = C₀ := by funext k; rw [hW₂ k]; simp
  rw [hB₂, hC₂]
  have hc2 : ConeVanish A₂ B₀ C₀ := by rw [← hB₂, ← hC₂]; exact hcone2 hc1
  have hA210 : A₂ 0 1 0 = 0 ∧ A₂ 1 1 0 = 0 ∧ A₂ 2 1 0 = 0 := by
    have hmul (t : ℝ) : (A₂ 0 1 0 * t ^ 2 + A₂ 1 1 0 * t + A₂ 2 1 0) *
        cB B₀ t 1 0 * cC C₀ t 1 1 = 0 := by
      have hk := (coneVanish_coeffs hc2 t 1).2
      have hid : ∀ (X : S2Blocks),
          (s2BlockSum B₀ (coneVec t 1)).det * (s2BlockSum C₀ (coneVec t 1)).det -
          ((s2BlockSum X (coneVec t 1)).adjugate * s2BlockSum B₀ (coneVec t 1) *
            (s2BlockSum s2SymCone (coneVec t 1)).adjugate * s2BlockSum C₀ (coneVec t 1)).trace =
          (X 0 1 0 * t ^ 2 + X 1 1 0 * t + X 2 1 0) * cB B₀ t 1 0 * cC C₀ t 1 1 := fun X => by
        rw [s2SymCone_sum]
        simp [B₀, C₀, cB, cC, s2BlockSum, coneVec, Matrix.det_fin_two, Matrix.adjugate_fin_two,
          Matrix.trace, Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_three,
          Fin.sum_univ_two, -mul_eq_mul_right_iff, -mul_eq_mul_left_iff]
        ring
      linarith [hid A₂]
    let pA : Polynomial ℝ := Polynomial.C (A₂ 0 1 0) * Polynomial.X ^ 2 +
      Polynomial.C (A₂ 1 1 0) * Polynomial.X + Polynomial.C (A₂ 2 1 0)
    let pB : Polynomial ℝ :=
      Polynomial.C (B₀ 0 0 1) * Polynomial.X ^ 3 + Polynomial.C (B₀ 1 0 1 - B₀ 0 0 0) * Polynomial.X ^ 2 +
        Polynomial.C (B₀ 2 0 1 - B₀ 1 0 0) * Polynomial.X + Polynomial.C (-B₀ 2 0 0)
    let pC : Polynomial ℝ := cCPoly C₀ 1
    have hpB : pB ≠ 0 := by
      intro hz
      obtain ⟨v₁, v₂, hv⟩ := hBne
      have hB0ne : cB B₀ v₁ v₂ 0 ≠ 0 := fun h0 => hv <| by
        have h1 : cB B₁ v₁ v₂ = 0 := by
          rw [hB₁B₀]; ext i; fin_cases i <;> [exact h0; simp [cB, B₀, s2BlockSum, Matrix.mulVec, dotProduct]]
        rw [hcB1] at h1
        have := congrArg (H⁻¹ *ᵥ ·) h1
        rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul H (isUnit_iff_ne_zero.mpr hH),
          Matrix.one_mulVec, Matrix.mulVec_zero] at this
        exact this
      obtain ⟨hb0, hb1, hb2, hb3⟩ := poly3_eq_zero_iff _ _ _ _ hz
      apply hB0ne
      simp only [cB, s2BlockSum, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
        Fin.sum_univ_two, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      linear_combination v₁ ^ 3 * hb0 + v₁ ^ 2 * v₂ * hb1 + v₁ * v₂ ^ 2 * hb2 + v₂ ^ 3 * hb3
    have hpC : pC ≠ 0 := by
      intro hz; obtain ⟨v₁, v₂, hv⟩ := hC1ne
      rw [hC₁C₀] at hv
      obtain ⟨h0, h1, h2, h3⟩ := poly3_eq_zero_iff _ _ _ _ hz
      rw [cC_expand, h0, h1, h2, h3] at hv; simp at hv
    have hprod : pA * pB * pC = 0 := by
      apply Polynomial.funext; intro t
      simp only [Polynomial.eval_mul, Polynomial.eval_zero, show pC.eval t = cC C₀ t 1 1 from eval_cCPoly C₀ 1 t]
      have hpAt : pA.eval t = A₂ 0 1 0 * t ^ 2 + A₂ 1 1 0 * t + A₂ 2 1 0 := by simp [pA]
      have hpBt : pB.eval t = cB B₀ t 1 0 := by
        simp [pB, cB, s2BlockSum, coneVec, Matrix.mulVec, dotProduct,
          Fin.sum_univ_three, Fin.sum_univ_two]; ring
      rw [hpAt, hpBt]; exact hmul t
    have hpA : pA = 0 := (mul_eq_zero.mp ((mul_eq_zero.mp hprod).resolve_right hpC)).resolve_right hpB
    exact poly2_eq_zero_iff _ _ _ hpA
  apply (hasRankLe_mode2_iff _).mp
  apply rank_le_eight_of_rankOne_slice_of_bound maxrank_real_443_eq_seven.1
    (mode2 (s2ChartTensor A₂ B₀ C₀ s2SymCone)) 0 ![1, 0, 0, 0] ![1, A₂ 0 0 0, A₂ 1 0 0, A₂ 2 0 0]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [mode2, modeB, s2ChartTensor, s2ChartS, s2BlockMatrix, B₀, C₀, s2SymCone,
      hA210.1, hA210.2.1, hA210.2.2]

/-! #### Helpers for `d = 1` Mode-2/3 Quadric Factorization -/

private theorem d1_q2a_indef_and_irred (h₀ h₁ h₂ : ℝ) (s : ℝ) (hs : s ≠ 0) :
    let Q : M4 := !![s * h₀, s * h₁, s, 0; 0, s * h₂, 0, s; 0, 0, 0, 0; 0, 0, 0, 0]
    ((∃ y, 0 < quadEval Q y) ∧ (∃ y, quadEval Q y < 0)) ∧
    ∀ ℓ m : V4 →ₗ[ℝ] ℝ, (∀ y, quadEval Q y = ℓ y * m y) → False := by
  intro Q
  have hQ (y : V4) : quadEval Q y = s * (h₀ * y 0 ^ 2 + h₁ * y 0 * y 1 + h₂ * y 1 ^ 2 + y 0 * y 2 + y 1 * y 3) := by
    simp [Q, quadEval, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
  refine ⟨⟨⟨![1, 0, s⁻¹ - h₀, 0], by rw [hQ]; simp; field_simp [hs]; ring_nf; norm_num⟩,
    ⟨![1, 0, -s⁻¹ - h₀, 0], by rw [hQ]; simp; field_simp [hs]; ring_nf; norm_num⟩⟩, ?_⟩
  intro ℓ m hfac
  have hzero (y₂ y₃ : ℝ) : ℓ ![0, 0, y₂, y₃] = 0 ∨ m ![0, 0, y₂, y₃] = 0 :=
    mul_eq_zero.mp (by rw [← hfac, hQ]; simp)
  have heither : (∀ y₂ y₃, ℓ ![0, 0, y₂, y₃] = 0) ∨ (∀ y₂ y₃, m ![0, 0, y₂, y₃] = 0) := by
    by_contra h; push Not at h
    obtain ⟨⟨a₂, a₃, hℓa⟩, ⟨b₂, b₃, hmb⟩⟩ := h
    have hma : m ![0, 0, a₂, a₃] = 0 := (hzero a₂ a₃).resolve_left hℓa
    have hℓb : ℓ ![0, 0, b₂, b₃] = 0 := (hzero b₂ b₃).resolve_right hmb
    have hsum : (![0, 0, a₂ + b₂, a₃ + b₃] : V4) = ![0, 0, a₂, a₃] + ![0, 0, b₂, b₃] := by
      ext i; fin_cases i <;> simp
    rcases hzero (a₂ + b₂) (a₃ + b₃) with h1 | h2
    · rw [hsum, map_add, hℓb, add_zero] at h1; exact hℓa h1
    · rw [hsum, map_add, hma, zero_add] at h2; exact hmb h2
  suffices hkill : ∀ f g : V4 →ₗ[ℝ] ℝ, (∀ y, quadEval Q y = f y * g y) →
      (∀ y₂ y₃, f ![0, 0, y₂, y₃] = 0) → False by
    rcases heither with h1 | h2
    · exact hkill ℓ m hfac h1
    · exact hkill m ℓ (fun y => by rw [hfac, mul_comm]) h2
  intro f g hfg hf0
  let a := f ![1, 0, 0, 0]; let b := f ![0, 1, 0, 0]
  have hf_eq (y : V4) : f y = a * y 0 + b * y 1 := by
    have hy : y = y 0 • ![1, 0, 0, 0] + y 1 • ![0, 1, 0, 0] + ![0, 0, y 2, y 3] := by
      ext i; fin_cases i <;> simp
    conv_lhs => rw [hy]
    rw [map_add, map_add, map_smul, map_smul, hf0]
    simp only [smul_eq_mul, add_zero, a, b]; ring
  have hvan (y₂ y₃ : ℝ) : s * (h₀ * (-b) ^ 2 + h₁ * (-b) * a + h₂ * a ^ 2 + (-b) * y₂ + a * y₃) = 0 := by
    have h1 := hfg ![-b, a, y₂, y₃]
    rw [hQ, hf_eq] at h1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h1
    have : a * -b + b * a = 0 := by ring
    rw [this, zero_mul] at h1; exact h1
  have hv0 := hvan 0 0; have hv1 := hvan 1 0; have hv2 := hvan 0 1
  have hb0 : b = 0 := (mul_eq_zero.mp (show s * (-b) = 0 by linarith)).resolve_left hs |> neg_eq_zero.mp
  have ha0 : a = 0 := (mul_eq_zero.mp (show s * a = 0 by linarith)).resolve_left hs
  have hpos1 : quadEval Q ![1, 0, s⁻¹ - h₀, 0] = 1 := by
    rw [hQ]; simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    field_simp [hs]; ring
  have hpos2 : quadEval Q ![1, 0, s⁻¹ - h₀, 0] = 0 := by
    rw [hfg, hf_eq, ha0, hb0]; simp
  linarith

private theorem d1_q3a_indef_and_irred (g₀ g₁ g₂ : ℝ) :
    let Q : M4 := !![g₂, -g₁, 0, 1; 0, g₀, -1, 0; 0, 0, 0, 0; 0, 0, 0, 0]
    ((∃ l, 0 < quadEval Q l) ∧ (∃ l, quadEval Q l < 0)) ∧
    ∀ ℓ m : V4 →ₗ[ℝ] ℝ, (∀ l, quadEval Q l = ℓ l * m l) → False := by
  intro Q
  have hQ (l : V4) : quadEval Q l = g₀ * l 1 ^ 2 - g₁ * l 0 * l 1 + g₂ * l 0 ^ 2 + l 0 * l 3 - l 1 * l 2 := by
    simp [Q, quadEval, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
  refine ⟨⟨⟨![1, 0, 0, 1 - g₂], by rw [hQ]; simp⟩, ⟨![1, 0, 0, -1 - g₂], by rw [hQ]; simp⟩⟩, ?_⟩
  intro ℓ m hfac
  have hzero (l₂ l₃ : ℝ) : ℓ ![0, 0, l₂, l₃] = 0 ∨ m ![0, 0, l₂, l₃] = 0 :=
    mul_eq_zero.mp (by rw [← hfac, hQ]; simp)
  have heither : (∀ l₂ l₃, ℓ ![0, 0, l₂, l₃] = 0) ∨ (∀ l₂ l₃, m ![0, 0, l₂, l₃] = 0) := by
    by_contra h; push Not at h
    obtain ⟨⟨a₂, a₃, hℓa⟩, ⟨b₂, b₃, hmb⟩⟩ := h
    have hma : m ![0, 0, a₂, a₃] = 0 := (hzero a₂ a₃).resolve_left hℓa
    have hℓb : ℓ ![0, 0, b₂, b₃] = 0 := (hzero b₂ b₃).resolve_right hmb
    have hsum : (![0, 0, a₂ + b₂, a₃ + b₃] : V4) = ![0, 0, a₂, a₃] + ![0, 0, b₂, b₃] := by
      ext i; fin_cases i <;> simp
    rcases hzero (a₂ + b₂) (a₃ + b₃) with h1 | h2
    · rw [hsum, map_add, hℓb, add_zero] at h1; exact hℓa h1
    · rw [hsum, map_add, hma, zero_add] at h2; exact hmb h2
  suffices hkill : ∀ f g : V4 →ₗ[ℝ] ℝ, (∀ l, quadEval Q l = f l * g l) →
      (∀ l₂ l₃, f ![0, 0, l₂, l₃] = 0) → False by
    rcases heither with h1 | h2
    · exact hkill ℓ m hfac h1
    · exact hkill m ℓ (fun l => by rw [hfac, mul_comm]) h2
  intro f g hfg hf0
  let a := f ![1, 0, 0, 0]; let b := f ![0, 1, 0, 0]
  have hf_eq (l : V4) : f l = a * l 0 + b * l 1 := by
    have hl : l = l 0 • ![1, 0, 0, 0] + l 1 • ![0, 1, 0, 0] + ![0, 0, l 2, l 3] := by
      ext i; fin_cases i <;> simp
    conv_lhs => rw [hl]
    rw [map_add, map_add, map_smul, map_smul, hf0]
    simp only [smul_eq_mul, add_zero, a, b]; ring
  have hvan (l₂ l₃ : ℝ) : g₀ * a ^ 2 - g₁ * (-b) * a + g₂ * (-b) ^ 2 + (-b) * l₃ - a * l₂ = 0 := by
    have h1 := hfg ![-b, a, l₂, l₃]
    rw [hQ, hf_eq] at h1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h1
    have : a * -b + b * a = 0 := by ring
    rw [this, zero_mul] at h1; exact h1
  have hv0 := hvan 0 0; have hv1 := hvan 1 0; have hv2 := hvan 0 1
  have ha0 : a = 0 := by linarith
  have hb0 : b = 0 := by linarith
  have hpos := hfg ![1, 0, 0, 1 - g₂]
  rw [hQ, hf_eq, ha0, hb0] at hpos; simp at hpos

private theorem d1_qb_indef (c₀ c₁ c₂ b₀₂ b₀₃ b₁₂ b₁₃ : ℝ)
    (hb : b₀₂ ≠ 0 ∨ b₀₃ ≠ 0 ∨ b₁₂ ≠ 0 ∨ b₁₃ ≠ 0) :
    let Q : M4 := !![0, 0, b₀₂, b₀₃; 0, 0, b₁₂, b₁₃; 0, 0, c₂, -c₁; 0, 0, 0, c₀]
    (∃ y, 0 < quadEval Q y) ∧ (∃ y, quadEval Q y < 0) := by
  intro Q
  have hQ (y : V4) : quadEval Q y = c₀ * y 3 ^ 2 - c₁ * y 2 * y 3 + c₂ * y 2 ^ 2 +
      b₀₃ * y 0 * y 3 + b₁₂ * y 1 * y 2 + b₀₂ * y 0 * y 2 + b₁₃ * y 1 * y 3 := by
    simp [Q, quadEval, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
  rcases hb with h | h | h | h
  · exact ⟨⟨![(1 - c₂) / b₀₂, 0, 1, 0], by rw [hQ]; simp; field_simp [h]; ring_nf; norm_num⟩,
      ⟨![(-1 - c₂) / b₀₂, 0, 1, 0], by rw [hQ]; simp; field_simp [h]; ring_nf; norm_num⟩⟩
  · exact ⟨⟨![(1 - c₀) / b₀₃, 0, 0, 1], by rw [hQ]; simp; field_simp [h]; ring_nf; norm_num⟩,
      ⟨![(-1 - c₀) / b₀₃, 0, 0, 1], by rw [hQ]; simp; field_simp [h]; ring_nf; norm_num⟩⟩
  · exact ⟨⟨![0, (1 - c₂) / b₁₂, 1, 0], by rw [hQ]; simp; field_simp [h]; ring_nf; norm_num⟩,
      ⟨![0, (-1 - c₂) / b₁₂, 1, 0], by rw [hQ]; simp; field_simp [h]; ring_nf; norm_num⟩⟩
  · exact ⟨⟨![0, (1 - c₀) / b₁₃, 0, 1], by rw [hQ]; simp; field_simp [h]; ring_nf; norm_num⟩,
      ⟨![0, (-1 - c₀) / b₁₃, 0, 1], by rw [hQ]; simp; field_simp [h]; ring_nf; norm_num⟩⟩

private theorem quad_bin_ne_zero (c₀ c₁ c₂ : ℝ) (hc : c₀ ≠ 0 ∨ c₁ ≠ 0 ∨ c₂ ≠ 0) :
    ∃ y₂ y₃ : ℝ, c₀ * y₃ ^ 2 - c₁ * y₂ * y₃ + c₂ * y₂ ^ 2 ≠ 0 := by
  by_cases h0 : c₀ ≠ 0; · exact ⟨0, 1, by simpa using h0⟩
  by_cases h2 : c₂ ≠ 0; · exact ⟨1, 0, by simpa using h2⟩
  push Not at h0 h2
  have h1 : c₁ ≠ 0 := by rcases hc with h | h | h <;> [exact absurd h0 h; exact h; exact absurd h2 h]
  exact ⟨1, 1, by simp [h0, h2, h1]⟩

private theorem d1_residual_hasRankLe_eight (h₀ h₁ h₂ ρ : ℝ) (hρ : ρ ≠ 0) :
    let gR (x y z : ℝ) := h₀ * x + h₁ * y + h₂ * z
    let M (r x y z : ℝ) : M4 :=
      !![r + h₁ * ρ * gR x y z / 2, h₂ * ρ * gR x y z, 0, ρ * gR x y z;
         -h₀ * ρ * gR x y z, r - h₁ * ρ * gR x y z / 2, -ρ * gR x y z, 0;
         gR x y z, 0, x, y;
         0, gR x y z, y, z]
    HasRankLe (![M 1 0 0 0, M 0 1 0 0, M 0 0 1 0, M 0 0 0 1] : Tensor3 ℝ 4 4 4) 8 := by
  intro gR M
  set X : Tensor3 ℝ 4 4 4 := ![M 1 0 0 0, M 0 1 0 0, M 0 0 1 0, M 0 0 0 1]
  have hleaf (r x y z : ℝ) : leafMatrix X ![r, x, y, z] = M r x y z := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [X, M, gR, leafMatrix, Fin.sum_univ_four] <;> ring
  rcases lt_trichotomy (h₁ ^ 2 - 4 * h₀ * h₂) 0 with hneg | hzero | hpos
  · -- Definite `γ_R` (`4 h₀ h₂ - h₁² > 0`): explicit congruence to `coneResidualTensor`
    have hD : 0 < 4 * h₀ * h₂ - h₁ ^ 2 := by linarith
    have hh0 : h₀ ≠ 0 := fun hz => by rw [hz] at hD; nlinarith [sq_nonneg h₁]
    let sgn : ℝ := if 0 < h₀ then 1 else -1
    have hsgn_cases : sgn = 1 ∨ sgn = -1 := by dsimp [sgn]; split_ifs <;> simp
    have hsgn2 : sgn * sgn = 1 := by rcases hsgn_cases with h | h <;> rw [h] <;> norm_num
    have hsh0 : 0 < sgn * h₀ := by
      dsimp [sgn]; split_ifs with h
      · linarith
      · have : h₀ < 0 := lt_of_le_of_ne (not_lt.mp h) hh0; linarith
    let a := Real.sqrt (sgn * h₀)
    have ha : 0 < a := Real.sqrt_pos.mpr hsh0
    have ha2 : a ^ 2 = sgn * h₀ := Real.sq_sqrt hsh0.le
    let b := sgn * h₁ / (2 * a)
    have hsgn_ne : sgn ≠ 0 := by rcases hsgn_cases with h | h <;> rw [h] <;> norm_num
    let d := Real.sqrt ((4 * h₀ * h₂ - h₁ ^ 2) / (4 * sgn * h₀))
    have hd_pos : 0 < (4 * h₀ * h₂ - h₁ ^ 2) / (4 * sgn * h₀) := div_pos hD (by linarith)
    have hd : 0 < d := Real.sqrt_pos.mpr hd_pos
    have hd2 : d ^ 2 = (4 * h₀ * h₂ - h₁ ^ 2) / (4 * sgn * h₀) := Real.sq_sqrt hd_pos.le
    have hh0_eq : h₀ = sgn * a ^ 2 := by rw [ha2]; linear_combination -h₀ * hsgn2
    have hh1_eq : h₁ = 2 * sgn * a * b := by
      dsimp [b]; field_simp [ha.ne']; linear_combination -h₁ * hsgn2
    have hh2_eq : h₂ = sgn * (b ^ 2 + d ^ 2) := by
      rw [hd2]; dsimp [b]
      have hsh0_ne : sgn * h₀ ≠ 0 := hsh0.ne'
      field_simp [ha.ne', hsh0_ne, hsgn_ne]
      rw [ha2]; rcases hsgn_cases with hs | hs <;> rw [hs] <;> ring
    let G : M2 := !![a, b; 0, d]
    let Gt : M2 := !![a, 0; b, d]
    let Gi : M2 := !![a⁻¹, -b / (a * d); 0, d⁻¹]
    let L : M4 := s2BlockMatrix G 0 0 (sgn • G)
    let R : M4 := s2BlockMatrix Gi 0 0 (sgn • Gt)
    let M3t : M3 := sym2Left Gi
    let S : M4 := !![1, 0, 0, 0; 0, M3t 0 0, M3t 0 1, M3t 0 2;
      0, M3t 1 0, M3t 1 1, M3t 1 2; 0, M3t 2 0, M3t 2 1, M3t 2 2]
    have hL : L.det ≠ 0 := by
      rw [s2BlockMatrix_det_diag, Matrix.det_smul, Fintype.card_fin]
      have hGd : G.det = a * d := by rw [Matrix.det_fin_two]; simp [G]
      rw [hGd]; exact mul_ne_zero (mul_ne_zero ha.ne' hd.ne')
        (mul_ne_zero (by rcases hsgn_cases with h | h <;> rw [h] <;> norm_num) (mul_ne_zero ha.ne' hd.ne'))
    have hR : R.det ≠ 0 := by
      rw [s2BlockMatrix_det_diag, Matrix.det_smul, Fintype.card_fin]
      have hGi : Gi.det = (a * d)⁻¹ := by rw [Matrix.det_fin_two]; simp [Gi]; field_simp [ha.ne', hd.ne']
      have hGtd : Gt.det = a * d := by rw [Matrix.det_fin_two]; simp [Gt]
      rw [hGi, hGtd]
      exact mul_ne_zero (inv_ne_zero (mul_ne_zero ha.ne' hd.ne'))
        (mul_ne_zero (by rcases hsgn_cases with h | h <;> rw [h] <;> norm_num) (mul_ne_zero ha.ne' hd.ne'))
    have hS : S.det ≠ 0 := by
      have hGi : Gi.det ≠ 0 := by
        rw [Matrix.det_fin_two]; simp [Gi]; exact ⟨ha.ne', hd.ne'⟩
      have : S.det = M3t.det := by rw [det_fin_four, Matrix.det_fin_three]; simp [S]
      rw [this, show M3t.det = Gi.det ^ 3 from sym2Left_det Gi]; exact pow_ne_zero 3 hGi
    apply tensor_slice_equiv X S hS
    apply tensor_lr_equiv _ L R hL hR
    have heq : (fun k => L * leafMatrix X (S *ᵥ Pi.single k 1) * R) =
        coneResidualTensor (a * d * ρ) := by
      have hgen (r xp yp zp : ℝ) :
          L * M r (M3t 0 0 * xp + M3t 0 1 * yp + M3t 0 2 * zp)
                  (M3t 1 0 * xp + M3t 1 1 * yp + M3t 1 2 * zp)
                  (M3t 2 0 * xp + M3t 2 1 * yp + M3t 2 2 * zp) * R =
            coneResidualMatrix (a * d * ρ) r xp yp zp := by
        have hM_blk (r' x' y' z' : ℝ) : M r' x' y' z' =
            s2BlockMatrix
              !![r' + h₁ * ρ * gR x' y' z' / 2, h₂ * ρ * gR x' y' z';
                 -h₀ * ρ * gR x' y' z', r' - h₁ * ρ * gR x' y' z' / 2]
              !![0, ρ * gR x' y' z'; -ρ * gR x' y' z', 0]
              !![gR x' y' z', 0; 0, gR x' y' z']
              !![x', y'; y', z'] := by
          ext i j; fin_cases i <;> fin_cases j <;> rfl
        rw [hM_blk]; dsimp only [L, R]; rw [s2BlockMatrix_mul, s2BlockMatrix_mul]
        rcases hsgn_cases with hs | hs
        · ext i j; fin_cases i <;> fin_cases j <;>
            simp [s2BlockMatrix, G, Gt, Gi, M3t, sym2Left, gR, coneResidualMatrix, hh0_eq, hh1_eq,
              hh2_eq, hs] <;> field_simp [ha.ne', hd.ne'] <;> ring
        · ext i j; fin_cases i <;> fin_cases j <;>
            simp [s2BlockMatrix, G, Gt, Gi, M3t, sym2Left, gR, coneResidualMatrix, hh0_eq, hh1_eq,
              hh2_eq, hs] <;> field_simp [ha.ne', hd.ne'] <;> ring
      funext k; fin_cases k <;> dsimp
      · have h0 : S *ᵥ Pi.single 0 1 = ![1, 0, 0, 0] := by ext i; fin_cases i <;> simp [S, Matrix.mulVec_single]
        rw [h0, hleaf]; simpa [coneResidualTensor] using hgen 1 0 0 0
      · have h1 : S *ᵥ Pi.single 1 1 = ![0, M3t 0 0, M3t 1 0, M3t 2 0] := by ext i; fin_cases i <;> simp [S, Matrix.mulVec_single]
        rw [h1, hleaf]; simpa [coneResidualTensor] using hgen 0 1 0 0
      · have h2 : S *ᵥ Pi.single 2 1 = ![0, M3t 0 1, M3t 1 1, M3t 2 1] := by ext i; fin_cases i <;> simp [S, Matrix.mulVec_single]
        rw [h2, hleaf]; simpa [coneResidualTensor] using hgen 0 0 1 0
      · have h3 : S *ᵥ Pi.single 3 1 = ![0, M3t 0 2, M3t 1 2, M3t 2 2] := by ext i; fin_cases i <;> simp [S, Matrix.mulVec_single]
        rw [h3, hleaf]; simpa [coneResidualTensor] using hgen 0 0 0 1
    rw [heq]; exact coneRow_d1_definite_hasRankLe_eight (a * d * ρ)
  · -- Square `γ_R` (`h₁² = 4 h₀ h₂`): explicit rank-1 slice
    by_cases hh0 : h₀ ≠ 0
    · refine rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1 X
        ![0, h₂, -h₁ / 2, h₀] (fun hz => hh0 (by simpa using congrFun hz (3 : Fin 4))) ?_
      change (leafMatrix X ![0, h₂, -h₁ / 2, h₀]).rank ≤ 1
      rw [hleaf]
      have hgR0 : gR h₂ (-h₁ / 2) h₀ = 0 := by dsimp [gR]; linarith
      have hfac : M 0 h₂ (-h₁ / 2) h₀ =
          vecMulVec ![0, 0, -h₁ / (2 * h₀), 1] ![0, 0, -h₁ / 2, h₀] := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [M, hgR0, vecMulVec]
        · field_simp [hh0]; linarith
        · field_simp [hh0]
      rw [hfac]; exact Matrix.rank_vecMulVec_le _ _
    · push Not at hh0
      have hh1 : h₁ = 0 := by rw [hh0] at hzero; nlinarith [sq_nonneg h₁]
      refine rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1 X
        ![0, 1, 0, 0] (fun hz => (one_ne_zero : (1 : ℝ) ≠ 0) (by simpa using congrFun hz (1 : Fin 4))) ?_
      change (leafMatrix X ![0, 1, 0, 0]).rank ≤ 1
      rw [hleaf]
      have hgR0 : gR 1 0 0 = 0 := by simp [gR, hh0, hh1]
      have hfac : M 0 1 0 0 = vecMulVec ![0, 0, 1, 0] ![0, 0, 1, 0] := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [M, hgR0, vecMulVec]
      rw [hfac]; exact Matrix.rank_vecMulVec_le _ _
  · -- Indefinite `γ_R` (`h₁² - 4 h₀ h₂ > 0`): Lemma F(c) in mode 2
    apply (hasRankLe_mode2_iff X).mp
    let Q₂ₐ : M4 := !![-ρ * h₀, -ρ * h₁, -ρ, 0; 0, -ρ * h₂, 0, -ρ; 0, 0, 0, 0; 0, 0, 0, 0]
    have hM2 (y : V4) : (∑ k, y k • mode2 X k).det =
        (h₀ * y 3 ^ 2 - h₁ * y 2 * y 3 + h₂ * y 2 ^ 2) * quadEval Q₂ₐ y := by
      rw [det_fin_four]
      simp [X, M, gR, mode2, modeB, Q₂ₐ, quadEval, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
      ring
    have hfactor : ∃ a₁ b₁ a₂ b₂ : ℝ, a₁ * b₂ - a₂ * b₁ ≠ 0 ∧
        ∀ y₂ y₃ : ℝ, h₀ * y₃ ^ 2 - h₁ * y₂ * y₃ + h₂ * y₂ ^ 2 =
          (a₁ * y₂ + b₁ * y₃) * (a₂ * y₂ + b₂ * y₃) := by
      by_cases hh0 : h₀ ≠ 0
      · let s := Real.sqrt (h₁ ^ 2 - 4 * h₀ * h₂)
        have hs : 0 < s := Real.sqrt_pos.mpr hpos
        have hs2 : s ^ 2 = h₁ ^ 2 - 4 * h₀ * h₂ := Real.sq_sqrt hpos.le
        refine ⟨(-h₁ - s) / 2, h₀, (-h₁ + s) / (2 * h₀), 1, ?_, fun y₂ y₃ => ?_⟩
        · have : ((-h₁ - s) / 2) * 1 - ((-h₁ + s) / (2 * h₀)) * h₀ = -s := by field_simp [hh0]; ring
          rw [this]; exact neg_ne_zero.mpr hs.ne'
        · have h4 : (h₀ * y₃ ^ 2 - h₁ * y₂ * y₃ + h₂ * y₂ ^ 2) * (4 * h₀) =
              ((-h₁ - s) * y₂ + 2 * h₀ * y₃) * ((-h₁ + s) * y₂ + 2 * h₀ * y₃) := by
            linear_combination y₂ ^ 2 * hs2
          apply mul_right_cancel₀ (mul_ne_zero (by norm_num : (4 : ℝ) ≠ 0) hh0)
          rw [h4]; field_simp [hh0]; ring
      · push Not at hh0
        have hh1 : h₁ ≠ 0 := by rw [hh0] at hpos; intro h; rw [h] at hpos; norm_num at hpos
        exact ⟨1, 0, h₂, -h₁, by simp [hh1], fun y₂ y₃ => by simp [hh0]; ring⟩
    obtain ⟨a₁, b₁, a₂, b₂, hdet12, hfac12⟩ := hfactor
    let ℓ₁ : V4 →ₗ[ℝ] ℝ :=
      { toFun := fun y => a₁ * y 2 + b₁ * y 3
        map_add' := fun x y => by simp; ring
        map_smul' := fun r x => by simp; ring }
    let ℓ₂ : V4 →ₗ[ℝ] ℝ :=
      { toFun := fun y => a₂ * y 2 + b₂ * y 3
        map_add' := fun x y => by simp; ring
        map_smul' := fun r x => by simp; ring }
    have hnp12 (α : ℝ) : ℓ₁ ≠ α • ℓ₂ := fun heq => by
      have h2 := congrFun (congrArg DFunLike.coe heq) ![0, 0, 1, 0]
      have h3 := congrFun (congrArg DFunLike.coe heq) ![0, 0, 0, 1]
      simp [ℓ₁, ℓ₂] at h2 h3
      exact hdet12 (by linear_combination b₂ * h2 - a₂ * h3)
    have hnp21 (α : ℝ) : ℓ₂ ≠ α • ℓ₁ := fun heq => by
      have h2 := congrFun (congrArg DFunLike.coe heq) ![0, 0, 1, 0]
      have h3 := congrFun (congrArg DFunLike.coe heq) ![0, 0, 0, 1]
      simp [ℓ₁, ℓ₂] at h2 h3
      exact hdet12 (by linear_combination a₁ * h3 - b₁ * h2)
    have hq2a_info := d1_q2a_indef_and_irred h₀ h₁ h₂ (-ρ) (neg_ne_zero.mpr hρ)
    have hndiv (a b : ℝ) (hab : a ≠ 0 ∨ b ≠ 0) :
        ¬ ∀ y : V4, a * y 2 + b * y 3 = 0 → quadEval Q₂ₐ y = 0 := by
      intro hsub
      have hQ (y : V4) : quadEval Q₂ₐ y =
          (-ρ) * (h₀ * y 0 ^ 2 + h₁ * y 0 * y 1 + h₂ * y 1 ^ 2 + y 0 * y 2 + y 1 * y 3) := by
        simp [Q₂ₐ, quadEval, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
      have h1 := hsub ![1, 0, -b, a] (by simp; ring)
      have h2 := hsub ![2, 0, -b, a] (by simp; ring)
      have h3 := hsub ![0, 1, -b, a] (by simp; ring)
      have h4 := hsub ![0, 2, -b, a] (by simp; ring)
      rw [hQ] at h1 h2 h3 h4; simp at h1 h2 h3 h4
      replace h1 := h1.resolve_left hρ; replace h2 := h2.resolve_left hρ
      replace h3 := h3.resolve_left hρ; replace h4 := h4.resolve_left hρ
      have hb0 : b = 0 := by linarith
      have ha0 : a = 0 := by linarith
      exact hab.elim (fun h => h ha0) (fun h => h hb0)
    have hab1 : a₁ ≠ 0 ∨ b₁ ≠ 0 := by by_contra h; push Not at h; exact hdet12 (by simp [h.1, h.2])
    have hab2 : a₂ ≠ 0 ∨ b₂ ≠ 0 := by by_contra h; push Not at h; exact hdet12 (by simp [h.1, h.2])
    exact factorLemma_two_linear_indefinite_quadric_hasRankLe_eight (mode2 X) ℓ₁ ℓ₂ Q₂ₐ
      (fun y => by rw [hM2, hfac12]; rfl) hnp12 hnp21 hq2a_info.1
      (hndiv a₁ b₁ hab1) (hndiv a₂ b₂ hab2)

private theorem s2SymCone_d1_normalized_hasRankLe_eight
    (A₃ : S2Blocks) (g₀ g₁ g₂ h₀ h₁ h₂ : ℝ)
    (hg : g₀ ≠ 0 ∨ g₁ ≠ 0 ∨ g₂ ≠ 0) (hh : h₀ ≠ 0 ∨ h₁ ≠ 0 ∨ h₂ ≠ 0)
    (htr3 : ∀ k, (A₃ k).trace = 0)
    (hc3 : ConeVanish A₃ (fun k => (![g₀, g₁, g₂] : Fin 3 → ℝ) k • !![0, 1; -1, 0])
      (fun k => (![h₀, h₁, h₂] : Fin 3 → ℝ) k • (1 : M2))) :
    HasRankLe (s2ChartTensor A₃ (fun k => (![g₀, g₁, g₂] : Fin 3 → ℝ) k • !![0, 1; -1, 0])
      (fun k => (![h₀, h₁, h₂] : Fin 3 → ℝ) k • (1 : M2)) s2SymCone) 8 := by
  let gv : Fin 3 → ℝ := ![g₀, g₁, g₂]
  let hv : Fin 3 → ℝ := ![h₀, h₁, h₂]
  let B₀ : S2Blocks := fun k => gv k • !![0, 1; -1, 0]
  let C₀ : S2Blocks := fun k => hv k • (1 : M2)
  have htr_eq (k : Fin 3) : A₃ k 1 1 = -A₃ k 0 0 := by
    have := htr3 k; simp [Matrix.trace, Fin.sum_univ_two] at this; linarith
  let k0 := A₃ 0 0 0; let k1 := A₃ 1 0 0; let k2 := A₃ 2 0 0
  let k3 := A₃ 0 0 1; let k4 := A₃ 1 0 1; let k5 := A₃ 2 0 1
  let k6 := A₃ 0 1 0; let k7 := A₃ 1 1 0; let k8 := A₃ 2 1 0
  let kap := 2 * k1 - g₁ * h₁
  have hsyz :
      k6 = -g₀ * h₀ ∧
      k7 = -g₀ * h₁ - g₁ * h₀ + 2 * k0 ∧
      k8 = -g₀ * h₂ - g₂ * h₀ + k3 + kap ∧
      k4 = g₁ * h₂ + g₂ * h₁ - 2 * k2 ∧
      k5 = g₂ * h₂ := by
    let pG : Polynomial ℝ := Polynomial.C g₀ * Polynomial.X ^ 2 + Polynomial.C g₁ * Polynomial.X + Polynomial.C g₂
    let pH : Polynomial ℝ := Polynomial.C h₀ * Polynomial.X ^ 2 + Polynomial.C h₁ * Polynomial.X + Polynomial.C h₂
    let pK : Polynomial ℝ :=
      Polynomial.C (k6 + g₀ * h₀) * Polynomial.X ^ 4 +
      Polynomial.C (k7 - 2 * k0 + g₀ * h₁ + g₁ * h₀) * Polynomial.X ^ 3 +
      Polynomial.C (k8 - k3 - 2 * k1 + g₀ * h₂ + g₁ * h₁ + g₂ * h₀) * Polynomial.X ^ 2 +
      Polynomial.C (-k4 - 2 * k2 + g₁ * h₂ + g₂ * h₁) * Polynomial.X +
      Polynomial.C (-k5 + g₂ * h₂)
    have hpG : pG ≠ 0 := fun hz => by
      obtain ⟨c2, c1, c0⟩ := poly2_eq_zero_iff _ _ _ hz
      rcases hg with h | h | h <;> contradiction
    have hpH : pH ≠ 0 := fun hz => by
      obtain ⟨c2, c1, c0⟩ := poly2_eq_zero_iff _ _ _ hz
      rcases hh with h | h | h <;> contradiction
    have hprod : pG * pH * pK = 0 := by
      apply Polynomial.funext; intro t
      have hk := (coneVanish_coeffs hc3 t 1).2
      simp only [Polynomial.eval_mul, Polynomial.eval_zero, Polynomial.eval_add, Polynomial.eval_C,
        Polynomial.eval_X, Polynomial.eval_pow, pG, pH, pK]
      have hid : (s2BlockSum B₀ (coneVec t 1)).det * (s2BlockSum C₀ (coneVec t 1)).det -
          ((s2BlockSum A₃ (coneVec t 1)).adjugate * s2BlockSum B₀ (coneVec t 1) *
            (s2BlockSum s2SymCone (coneVec t 1)).adjugate * s2BlockSum C₀ (coneVec t 1)).trace =
          (g₀ * t ^ 2 + g₁ * t + g₂) * (h₀ * t ^ 2 + h₁ * t + h₂) *
            ((k6 + g₀ * h₀) * t ^ 4 + (k7 - 2 * k0 + g₀ * h₁ + g₁ * h₀) * t ^ 3 +
              (k8 - k3 - 2 * k1 + g₀ * h₂ + g₁ * h₁ + g₂ * h₀) * t ^ 2 +
              (-k4 - 2 * k2 + g₁ * h₂ + g₂ * h₁) * t + (-k5 + g₂ * h₂)) := by
        rw [s2SymCone_sum]
        simp [B₀, C₀, gv, hv, s2BlockSum, coneVec, Matrix.det_fin_two,
          Matrix.adjugate_fin_two, Matrix.trace, Matrix.vecMul, dotProduct, Fin.sum_univ_three,
          Fin.sum_univ_two, htr_eq 0, htr_eq 1, htr_eq 2, k0, k1, k2, k3, k4, k5, k6, k7, k8,
          -mul_eq_mul_right_iff, -mul_eq_mul_left_iff]
        ring
      linear_combination hk - hid
    have hpK : pK = 0 := (mul_eq_zero.mp hprod).resolve_left (mul_ne_zero hpG hpH)
    obtain ⟨c4, c3, c2, c1, c0⟩ := poly4_eq_zero_iff _ _ _ _ _ hpK
    exact ⟨by linarith, by linarith, by dsimp [kap]; linarith, by linarith, by linarith⟩
  have hk1 : k1 = (g₁ * h₁ + kap) / 2 := by dsimp [kap]; ring
  set X₃ := s2ChartTensor A₃ B₀ C₀ s2SymCone
  let b203 := 2 * k0 - g₁ * h₀; let b212 := 2 * k2 - g₁ * h₂
  let b202 := g₂ * h₀ - k3 - kap; let b213 := k3 - g₂ * h₀
  let b313 := g₀ * h₁ - 2 * k0; let b303 := k3 - g₀ * h₂
  let b312 := k3 + kap - g₀ * h₂; let b302 := 2 * k2 - g₂ * h₁
  by_cases hB2 : b202 ≠ 0 ∨ b203 ≠ 0 ∨ b212 ≠ 0 ∨ b213 ≠ 0
  · apply (hasRankLe_mode2_iff X₃).mp
    let Q₂ₐ : M4 := !![(-1 : ℝ) * h₀, (-1 : ℝ) * h₁, -1, 0; 0, (-1 : ℝ) * h₂, 0, -1; 0, 0, 0, 0; 0, 0, 0, 0]
    let Q₂ᵦ : M4 := !![0, 0, b202, b203; 0, 0, b212, b213; 0, 0, g₂, -g₁; 0, 0, 0, g₀]
    have hdet2 (y : V4) : (∑ k, y k • mode2 X₃ k).det = quadEval Q₂ₐ y * quadEval Q₂ᵦ y := by
      rw [det_fin_four]
      simp [X₃, mode2, modeB, s2ChartTensor, s2ChartS, s2BlockMatrix, B₀, C₀, gv, hv,
        s2SymCone, Q₂ₐ, Q₂ᵦ, quadEval, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
        htr_eq 0, htr_eq 1, htr_eq 2, -mul_eq_mul_right_iff, -mul_eq_mul_left_iff]
      have e0 := hsyz.1; have e1 := hsyz.2.1; have e2 := hsyz.2.2.1
      have e3 := hsyz.2.2.2.1; have e4 := hsyz.2.2.2.2
      dsimp only [k0, k1, k2, k3, k4, k5, k6, k7, k8, b202, b203, b212, b213] at e0 e1 e2 e3 e4 hk1 ⊢
      rw [e0, e1, e2, e3, e4, hk1]; ring
    have hinfo := d1_q2a_indef_and_irred h₀ h₁ h₂ (-1) (by norm_num)
    obtain ⟨y₂, y₃, hy23⟩ := quad_bin_ne_zero g₀ g₁ g₂ hg
    refine factorLemma_two_indefinite_quadrics_hasRankLe_eight (mode2 X₃) Q₂ₐ Q₂ᵦ hdet2
      hinfo.1 (d1_qb_indef g₀ g₁ g₂ b202 b203 b212 b213 hB2) ?_
      (fun ℓ m₁ _ hq1 _ => hinfo.2 ℓ m₁ hq1)
    intro α hα
    have h1 := hα ![0, 0, y₂, y₃]
    have h2 : quadEval Q₂ₐ ![0, 0, y₂, y₃] = 0 := by simp [Q₂ₐ, quadEval, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    have h3 : quadEval Q₂ᵦ ![0, 0, y₂, y₃] = g₀ * y₃ ^ 2 - g₁ * y₂ * y₃ + g₂ * y₂ ^ 2 := by
      simp [Q₂ᵦ, quadEval, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
    rw [h2, h3, mul_zero] at h1; exact hy23 h1
  · by_cases hB3 : b302 ≠ 0 ∨ b303 ≠ 0 ∨ b312 ≠ 0 ∨ b313 ≠ 0
    · apply (hasRankLe_mode3_iff X₃).mp
      let Q₃ₐ : M4 := !![g₂, -g₁, 0, 1; 0, g₀, -1, 0; 0, 0, 0, 0; 0, 0, 0, 0]
      let Q₃ᵦ : M4 := !![0, 0, b302, b303; 0, 0, b312, b313; 0, 0, h₂, -h₁; 0, 0, 0, h₀]
      have hdet3 (l : V4) : (∑ k, l k • mode3 X₃ k).det = quadEval Q₃ₐ l * quadEval Q₃ᵦ l := by
        rw [det_fin_four]
        simp [X₃, mode3, s2ChartTensor, s2ChartS, s2BlockMatrix, B₀, C₀, gv, hv,
          s2SymCone, Q₃ₐ, Q₃ᵦ, quadEval, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
          htr_eq 0, htr_eq 1, htr_eq 2, -mul_eq_mul_right_iff, -mul_eq_mul_left_iff]
        have e0 := hsyz.1; have e1 := hsyz.2.1; have e2 := hsyz.2.2.1
        have e3 := hsyz.2.2.2.1; have e4 := hsyz.2.2.2.2
        dsimp only [k0, k1, k2, k3, k4, k5, k6, k7, k8, b302, b303, b312, b313] at e0 e1 e2 e3 e4 hk1 ⊢
        rw [e0, e1, e2, e3, e4, hk1]; ring
      have hinfo := d1_q3a_indef_and_irred g₀ g₁ g₂
      obtain ⟨l₂, l₃, hl23⟩ := quad_bin_ne_zero h₀ h₁ h₂ hh
      refine factorLemma_two_indefinite_quadrics_hasRankLe_eight (mode3 X₃) Q₃ₐ Q₃ᵦ hdet3
        hinfo.1 (d1_qb_indef h₀ h₁ h₂ b302 b303 b312 b313 hB3) ?_
        (fun ℓ m₁ _ hq1 _ => hinfo.2 ℓ m₁ hq1)
      intro α hα
      have h1 := hα ![0, 0, l₂, l₃]
      have h2 : quadEval Q₃ₐ ![0, 0, l₂, l₃] = 0 := by simp [Q₃ₐ, quadEval, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
      have h3 : quadEval Q₃ᵦ ![0, 0, l₂, l₃] = h₀ * l₃ ^ 2 - h₁ * l₂ * l₃ + h₂ * l₂ ^ 2 := by
        simp [Q₃ᵦ, quadEval, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
      rw [h2, h3, mul_zero] at h1; exact hl23 h1
    · push Not at hB2 hB3
      obtain ⟨z202, z203, z212, z213⟩ := hB2
      obtain ⟨z302, z303, z312, z313⟩ := hB3
      have hkap : kap = 0 := by dsimp [b202, b213] at z202 z213; linarith
      have hm01 : g₀ * h₁ = g₁ * h₀ := by dsimp [b203, b313] at z203 z313; linarith
      have hm12 : g₁ * h₂ = g₂ * h₁ := by dsimp [b212, b302] at z212 z302; linarith
      have hm02 : g₀ * h₂ = g₂ * h₀ := by dsimp [b213, b303] at z213 z303; linarith
      obtain ⟨ρ, hρg⟩ : ∃ ρ : ℝ, g₀ = ρ * h₀ ∧ g₁ = ρ * h₁ ∧ g₂ = ρ * h₂ := by
        rcases hh with h | h | h
        · refine ⟨g₀ / h₀, by field_simp [h], ?_, ?_⟩ <;> (field_simp [h]; linarith)
        · refine ⟨g₁ / h₁, ?_, by field_simp [h], ?_⟩ <;> (field_simp [h]; linarith)
        · refine ⟨g₂ / h₂, ?_, ?_, by field_simp [h]⟩ <;> (field_simp [h]; linarith)
      have hρ : ρ ≠ 0 := fun h0 => by
        simp only [h0, zero_mul] at hρg
        rcases hg with h | h | h <;> [exact h hρg.1; exact h hρg.2.1; exact h hρg.2.2]
      have hk0_eq : k0 = h₁ * ρ * h₀ / 2 := by dsimp [b203] at z203; rw [hρg.2.1] at z203; linarith
      have hk2_eq : k2 = h₁ * ρ * h₂ / 2 := by dsimp [b212] at z212; rw [hρg.2.1] at z212; linarith
      have hk3_eq : k3 = h₂ * ρ * h₀ := by dsimp [b213] at z213; rw [hρg.2.2] at z213; linarith
      convert d1_residual_hasRankLe_eight h₀ h₁ h₂ ρ hρ using 1
      ext k i j
      have e0 := hsyz.1; have e1 := hsyz.2.1; have e2 := hsyz.2.2.1
      have e3 := hsyz.2.2.2.1; have e4 := hsyz.2.2.2.2
      dsimp only [k0, k1, k2, k3, k4, k5, k6, k7, k8] at e0 e1 e2 e3 e4 hk1 hk0_eq hk2_eq hk3_eq
      fin_cases k <;> fin_cases i <;> fin_cases j <;>
        simp [X₃, s2ChartTensor, s2ChartS, s2BlockMatrix, B₀, C₀, gv, hv, s2SymCone,
          htr_eq 0, htr_eq 1, htr_eq 2, e0, e1, e2, e3, e4, hk1, hk0_eq, hk2_eq, hk3_eq,
          hkap, hρg.1, hρg.2.1, hρg.2.2, -mul_eq_mul_right_iff, -mul_eq_mul_left_iff] <;> ring

private theorem s2SymCone_d1_hasRankLe_eight (A B C : S2Blocks)
    (hcone : ConeVanish A B C)
    (hBne : ∃ v₁ v₂, cB B v₁ v₂ ≠ 0)
    (h₀ h₁ h₂ α₀ α₁ β₀ β₁ : ℝ) (hh : h₀ ≠ 0 ∨ h₁ ≠ 0 ∨ h₂ ≠ 0)
    (hω : α₀ * β₁ - α₁ * β₀ ≠ 0)
    (hCform : ∀ v₁ v₂, cC C v₁ v₂ =
      (h₀ * v₁ ^ 2 + h₁ * v₁ * v₂ + h₂ * v₂ ^ 2) • ![α₀ * v₁ + α₁ * v₂, β₀ * v₁ + β₁ * v₂]) :
    HasRankLe (s2ChartTensor A B C s2SymCone) 8 := by
  let H : M2 := !![-α₁, -β₁; α₀, β₀]
  have hH : H.det ≠ 0 := by
    rw [Matrix.det_fin_two]; simp only [H, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
    intro h0; apply hω; linarith
  obtain ⟨hback1, hcone1, hcB1, hcC1⟩ := s2Chart_topGL2 A B C H hH
  apply hback1
  set A₁ := fun k => H * A k * H⁻¹; set B₁ := fun k => H * B k; set C₁ := fun k => C k * H⁻¹
  have hc1 : ConeVanish A₁ B₁ C₁ := hcone1 hcone
  have hC1_form (v₁ v₂ : ℝ) :
      cC C₁ v₁ v₂ = (h₀ * v₁ ^ 2 + h₁ * v₁ * v₂ + h₂ * v₂ ^ 2) • ![-v₂, v₁] := by
    rw [hcC1, hCform, Matrix.smul_vecMul]
    congr 1
    have hmul : ![-v₂, v₁] ᵥ* H = ![α₀ * v₁ + α₁ * v₂, β₀ * v₁ + β₁ * v₂] := by
      ext j; fin_cases j <;> simp [H, Matrix.vecMul, dotProduct, Fin.sum_univ_two] <;> ring
    rw [← hmul, Matrix.vecMul_vecMul, Matrix.mul_nonsing_inv H (isUnit_iff_ne_zero.mpr hH),
      Matrix.vecMul_one]
  have hD_zero :
      B₁ 0 1 1 = 0 ∧
      B₁ 1 1 1 - B₁ 0 1 0 - B₁ 0 0 1 = 0 ∧
      B₁ 2 1 1 - B₁ 1 1 0 - B₁ 1 0 1 + B₁ 0 0 0 = 0 ∧
      -B₁ 2 1 0 - B₁ 2 0 1 + B₁ 1 0 0 = 0 ∧
      B₁ 2 0 0 = 0 := by
    let pH : Polynomial ℝ := Polynomial.C h₀ * Polynomial.X ^ 2 + Polynomial.C h₁ * Polynomial.X + Polynomial.C h₂
    let pD : Polynomial ℝ :=
      Polynomial.C (B₁ 0 1 1) * Polynomial.X ^ 4 +
      Polynomial.C (B₁ 1 1 1 - B₁ 0 1 0 - B₁ 0 0 1) * Polynomial.X ^ 3 +
      Polynomial.C (B₁ 2 1 1 - B₁ 1 1 0 - B₁ 1 0 1 + B₁ 0 0 0) * Polynomial.X ^ 2 +
      Polynomial.C (-B₁ 2 1 0 - B₁ 2 0 1 + B₁ 1 0 0) * Polynomial.X +
      Polynomial.C (B₁ 2 0 0)
    have hpH : pH ≠ 0 := fun hz => by
      obtain ⟨c2, c1, c0⟩ := poly2_eq_zero_iff _ _ _ hz
      rcases hh with h | h | h <;> contradiction
    have hprod : pH * pD = 0 := by
      apply Polynomial.funext; intro t
      have ht := (coneVanish_coeffs hc1 t 1).1
      rw [hC1_form] at ht
      simp only [Polynomial.eval_mul, Polynomial.eval_zero, Polynomial.eval_add, Polynomial.eval_C,
        Polynomial.eval_X, Polynomial.eval_pow, pH, pD]
      simp only [cB, s2BlockSum, coneVec, Matrix.mulVec, dotProduct, Pi.smul_apply,
        Fin.sum_univ_three, Fin.sum_univ_two, Matrix.smul_apply, smul_eq_mul, Matrix.add_apply,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons] at ht
      linear_combination ht
    have hpD : pD = 0 := (mul_eq_zero.mp hprod).resolve_left hpH
    exact poly4_eq_zero_iff _ _ _ _ _ hpD
  obtain ⟨d4, d3, d2, d1, d0⟩ := hD_zero
  let g₀ := B₁ 0 0 1; let g₁ := B₁ 1 0 1 - B₁ 0 0 0; let g₂ := B₁ 2 0 1 - B₁ 1 0 0
  have hB1_form (v₁ v₂ : ℝ) :
      cB B₁ v₁ v₂ = (g₀ * v₁ ^ 2 + g₁ * v₁ * v₂ + g₂ * v₂ ^ 2) • ![v₁, v₂] := by
    ext i; fin_cases i <;> dsimp
    · simp only [cB, g₀, g₁, g₂, s2BlockSum, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
        Fin.sum_univ_two, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons]
      linear_combination -(v₂ ^ 3 * d0)
    · simp only [cB, g₀, g₁, g₂, s2BlockSum, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
        Fin.sum_univ_two, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons]
      linear_combination v₁ ^ 3 * d4 + v₁ ^ 2 * v₂ * d3 + v₁ * v₂ ^ 2 * d2 + v₂ ^ 3 * d1
  have hg : g₀ ≠ 0 ∨ g₁ ≠ 0 ∨ g₂ ≠ 0 := by
    by_contra h; push Not at h
    obtain ⟨v₁, v₂, hv⟩ := hBne
    have hz : cB B₁ v₁ v₂ = 0 := by rw [hB1_form, h.1, h.2.1, h.2.2]; simp
    rw [hcB1] at hz
    have := congrArg (H⁻¹ *ᵥ ·) hz
    rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul H (isUnit_iff_ne_zero.mpr hH),
      Matrix.one_mulVec, Matrix.mulVec_zero] at this
    exact hv this
  let gv : Fin 3 → ℝ := ![g₀, g₁, g₂]
  let hv : Fin 3 → ℝ := ![h₀, h₁, h₂]
  let B₀ : S2Blocks := fun k => gv k • !![0, 1; -1, 0]
  let C₀ : S2Blocks := fun k => hv k • (1 : M2)
  have hB₁B₀ : ∀ v₁ v₂, cB B₁ v₁ v₂ = cB B₀ v₁ v₂ := fun v₁ v₂ => by
    rw [hB1_form]; ext i; fin_cases i <;>
      simp [cB, B₀, gv, s2BlockSum, coneVec, Matrix.mulVec, dotProduct,
        Fin.sum_univ_three, Fin.sum_univ_two, -mul_eq_mul_right_iff, -mul_eq_mul_left_iff] <;> ring
  have hC₁C₀ : ∀ v₁ v₂, cC C₁ v₁ v₂ = cC C₀ v₁ v₂ := fun v₁ v₂ => by
    rw [hC1_form]; ext j; fin_cases j <;>
      simp [cC, C₀, hv, s2BlockSum, coneVec, Matrix.vecMul, dotProduct,
        Fin.sum_univ_three, Fin.sum_univ_two, -mul_eq_mul_right_iff, -mul_eq_mul_left_iff] <;> ring
  obtain ⟨W₁, hW₁⟩ := (cB_eq_iff B₁ B₀).mp hB₁B₀
  obtain ⟨W₂, hW₂⟩ := (cC_eq_iff C₁ C₀).mp hC₁C₀
  obtain ⟨hback2, hcone2, _, _⟩ := s2Chart_shears A₁ B₁ C₁ (-W₁) (-W₂)
  apply hback2
  set A₂ := fun k => A₁ k + -W₁ * C₁ k + B₁ k * -W₂ + -W₁ * s2SymCone k * -W₂
  have hB₂ : (fun k => B₁ k + -W₁ * s2SymCone k) = B₀ := by funext k; rw [hW₁ k]; simp
  have hC₂ : (fun k => C₁ k + s2SymCone k * -W₂) = C₀ := by funext k; rw [hW₂ k]; simp
  rw [hB₂, hC₂]
  have hc2 : ConeVanish A₂ B₀ C₀ := by rw [← hB₂, ← hC₂]; exact hcone2 hc1
  obtain ⟨hback3, hcone3, htr3⟩ := s2Chart_traceless A₂ B₀ C₀
  apply hback3
  exact s2SymCone_d1_normalized_hasRankLe_eight _ g₀ g₁ g₂ h₀ h₁ h₂ hg hh htr3 (hcone3 hc2)

/-! ### 6. R43 Theorem 2 (Symmetric Cone Chart) via Binary Cubic GCD Dichotomy -/

private theorem poly_eq_of_natDegree_le_three (p : Polynomial ℝ) (hp : p.natDegree ≤ 3) :
    p = Polynomial.C (p.coeff 3) * Polynomial.X ^ 3 + Polynomial.C (p.coeff 2) * Polynomial.X ^ 2 +
      Polynomial.C (p.coeff 1) * Polynomial.X + Polynomial.C (p.coeff 0) := by
  ext n
  have hn : ∀ m, 3 < m → p.coeff m = 0 := fun m hm =>
    Polynomial.coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt hp hm)
  match n with
  | 0 => simp [Polynomial.coeff_X_pow]
  | 1 => simp [Polynomial.coeff_X_pow]
  | 2 => simp [Polynomial.coeff_X_pow]
  | 3 => simp [Polynomial.coeff_X_pow]
  | m + 4 => simp [hn (m + 4) (by omega)]

private def polyRev (d : ℕ) (p : Polynomial ℝ) : Polynomial ℝ :=
  ∑ i ∈ Finset.range (d + 1), Polynomial.C (p.coeff (d - i)) * Polynomial.X ^ i

private theorem eval_polyRev (d : ℕ) (p : Polynomial ℝ) (hd : p.natDegree ≤ d)
    {t : ℝ} (ht : t ≠ 0) : (polyRev d p).eval t = t ^ d * p.eval t⁻¹ := by
  rw [polyRev, ← Polynomial.coe_evalRingHom, map_sum, Polynomial.eval_eq_sum_range' (Nat.lt_succ_of_le hd),
    Finset.mul_sum]
  rw [← Finset.sum_range_reflect (fun i => Polynomial.evalRingHom t (Polynomial.C (p.coeff (d - i)) * Polynomial.X ^ i))]
  refine Finset.sum_congr rfl fun i hi => ?_
  have hle : i ≤ d := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  simp only [Nat.add_sub_cancel, Polynomial.coe_evalRingHom, Polynomial.eval_mul, Polynomial.eval_C,
    Polynomial.eval_pow, Polynomial.eval_X, Nat.sub_sub_self hle, inv_pow]
  have hpow : t ^ d = t ^ (d - i) * t ^ i := by rw [← pow_add, Nat.sub_add_cancel hle]
  rw [hpow]; field_simp [pow_ne_zero i ht]

private theorem isCoprime_reverse_quad (ω₀ ω₁ : Polynomial ℝ) (r : ℝ)
    (h0 : ω₀.natDegree ≤ 2) (h1 : ω₁.natDegree ≤ 2)
    (hcop : IsCoprime ω₀ ω₁) (hlead : ω₀.coeff 2 ≠ 0 ∨ ω₁.coeff 2 ≠ 0) :
    IsCoprime
      (Polynomial.C (ω₀.eval r) * Polynomial.X ^ 2 +
        Polynomial.C (2 * ω₀.coeff 2 * r + ω₀.coeff 1) * Polynomial.X + Polynomial.C (ω₀.coeff 2))
      (Polynomial.C (ω₁.eval r) * Polynomial.X ^ 2 +
        Polynomial.C (2 * ω₁.coeff 2 * r + ω₁.coeff 1) * Polynomial.X + Polynomial.C (ω₁.coeff 2)) := by
  let q₀ := Polynomial.C (ω₀.eval r) * Polynomial.X ^ 2 +
    Polynomial.C (2 * ω₀.coeff 2 * r + ω₀.coeff 1) * Polynomial.X + Polynomial.C (ω₀.coeff 2)
  let q₁ := Polynomial.C (ω₁.eval r) * Polynomial.X ^ 2 +
    Polynomial.C (2 * ω₁.coeff 2 * r + ω₁.coeff 1) * Polynomial.X + Polynomial.C (ω₁.coeff 2)
  obtain ⟨u, v, huv⟩ := hcop
  let s : Polynomial ℝ := Polynomial.X + Polynomial.C r
  let u' := u.comp s; let v' := v.comp s
  let p₀ := ω₀.comp s; let p₁ := ω₁.comp s
  have hbez' : u' * p₀ + v' * p₁ = 1 := by
    have := congrArg (fun p : Polynomial ℝ => p.comp s) huv
    simpa [u', v', p₀, p₁, Polynomial.add_comp, Polynomial.mul_comp] using this
  let N := max u'.natDegree v'.natDegree
  have hq_eval (ω : Polynomial ℝ) (hω : ω.natDegree ≤ 2) {t : ℝ} (ht : t ≠ 0) :
      (Polynomial.C (ω.eval r) * Polynomial.X ^ 2 +
        Polynomial.C (2 * ω.coeff 2 * r + ω.coeff 1) * Polynomial.X + Polynomial.C (ω.coeff 2)).eval t =
      t ^ 2 * (ω.comp s).eval t⁻¹ := by
    set w2 := ω.coeff 2; set w1 := ω.coeff 1; set w0 := ω.coeff 0
    have hωe : ω = Polynomial.C w2 * Polynomial.X ^ 2 + Polynomial.C w1 * Polynomial.X + Polynomial.C w0 := by
      have h3 := poly_eq_of_natDegree_le_three ω (by omega)
      have c3 : ω.coeff 3 = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
      simpa [c3, w2, w1, w0] using h3
    have hevr : ω.eval r = w2 * r ^ 2 + w1 * r + w0 := by
      conv_lhs => rw [hωe]
      simp
    have hevs : (ω.comp s).eval t⁻¹ = w2 * (t⁻¹ + r) ^ 2 + w1 * (t⁻¹ + r) + w0 := by
      rw [Polynomial.eval_comp]; conv_lhs => rw [hωe]
      simp [s]
    rw [hevr, hevs]
    simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X,
      Polynomial.eval_pow]
    field_simp [ht]; ring
  have hXpow : polyRev N u' * q₀ + polyRev N v' * q₁ = Polynomial.X ^ (N + 2) := by
    apply Polynomial.funext; intro t
    by_cases ht : t = 0
    · subst ht
      have hne_fn : ∀ x : ℝ, x ≠ 0 →
          (polyRev N u' * q₀ + polyRev N v' * q₁ - Polynomial.X ^ (N + 2)).eval x = 0 := by
        intro x hx
        simp only [Polynomial.eval_sub, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_pow,
          Polynomial.eval_X]
        rw [eval_polyRev N u' (le_max_left _ _) hx, eval_polyRev N v' (le_max_right _ _) hx,
          hq_eval ω₀ h0 hx, hq_eval ω₁ h1 hx]
        have hev := congrArg (Polynomial.eval x⁻¹) hbez'
        simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_one] at hev
        have hpow : x ^ (N + 2) = x ^ N * x ^ 2 := by rw [pow_add]
        rw [hpow]; linear_combination x ^ N * x ^ 2 * hev
      have hcont : Continuous (fun x : ℝ => (polyRev N u' * q₀ + polyRev N v' * q₁ - Polynomial.X ^ (N + 2)).eval x) :=
        Polynomial.continuous _
      have hz0 : (polyRev N u' * q₀ + polyRev N v' * q₁ - Polynomial.X ^ (N + 2)).eval 0 = 0 := by
        by_contra hne
        obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp (isOpen_ne_fun hcont continuous_const) 0 hne
        exact hball (show δ / 2 ∈ Metric.ball 0 δ by rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (by linarith)]; linarith)
          (hne_fn (δ / 2) (by linarith))
      simp only [Polynomial.eval_sub, sub_eq_zero] at hz0; exact hz0
    · simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_X]
      rw [eval_polyRev N u' (le_max_left _ _) ht, eval_polyRev N v' (le_max_right _ _) ht,
        hq_eval ω₀ h0 ht, hq_eval ω₁ h1 ht]
      have hev := congrArg (Polynomial.eval t⁻¹) hbez'
      simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_one] at hev
      rw [pow_add]; linear_combination t ^ N * t ^ 2 * hev
  let d := EuclideanDomain.gcd q₀ q₁
  have hd_dvd_X : d ∣ Polynomial.X ^ (N + 2) := by
    rw [← hXpow]
    exact dvd_add (dvd_mul_of_dvd_right (EuclideanDomain.gcd_dvd_left q₀ q₁) _)
      (dvd_mul_of_dvd_right (EuclideanDomain.gcd_dvd_right q₀ q₁) _)
  have hd_eval0 : d.eval 0 ≠ 0 := fun h0 => by
    have hq0 : q₀.eval 0 = 0 := by obtain ⟨k, hk⟩ := EuclideanDomain.gcd_dvd_left q₀ q₁; rw [hk, Polynomial.eval_mul, h0, zero_mul]
    have hq1 : q₁.eval 0 = 0 := by obtain ⟨k, hk⟩ := EuclideanDomain.gcd_dvd_right q₀ q₁; rw [hk, Polynomial.eval_mul, h0, zero_mul]
    simp [q₀] at hq0; simp [q₁] at hq1
    exact hlead.elim (fun h => h hq0) (fun h => h hq1)
  have hd_copX : IsCoprime d (Polynomial.X ^ (N + 2)) := by
    have hcop1 : IsCoprime d Polynomial.X := by
      set c0 := d.eval 0
      set q := d /ₘ Polynomial.X
      refine ⟨Polynomial.C c0⁻¹, -Polynomial.C c0⁻¹ * q, ?_⟩
      have hrem : d = Polynomial.X * q + Polynomial.C c0 := by
        have := Polynomial.modByMonic_add_div d (Polynomial.X : Polynomial ℝ)
        rw [Polynomial.modByMonic_X] at this; linear_combination this.symm
      have hinv : Polynomial.C c0⁻¹ * Polynomial.C c0 = 1 := by
        rw [← map_mul, inv_mul_cancel₀ hd_eval0, map_one]
      rw [hrem]; linear_combination hinv
    exact hcop1.pow_right
  have hd_u : IsUnit d := by
    obtain ⟨a, b, hab⟩ := hd_copX
    obtain ⟨k, hk⟩ := hd_dvd_X
    exact isUnit_iff_exists_inv.mpr ⟨a + b * k, by linear_combination hab - b * hk⟩
  have hbez := EuclideanDomain.gcd_eq_gcd_ab q₀ q₁
  obtain ⟨di, hdi⟩ := hd_u.exists_right_inv
  exact ⟨EuclideanDomain.gcdA q₀ q₁ * di, EuclideanDomain.gcdB q₀ q₁ * di, by
    linear_combination hdi + di * hbez.symm⟩

private theorem s2SymCone_coneVanish_hasRankLe_eight (A B C : S2Blocks) (hcone : ConeVanish A B C) :
    HasRankLe (s2ChartTensor A B C s2SymCone) 8 := by
  by_cases hB0 : ∀ v₁ v₂, cB B v₁ v₂ = 0
  · obtain ⟨W, hW⟩ := (cB_eq_iff B 0).mp (fun v₁ v₂ => by simpa [cB, s2BlockSum] using hB0 v₁ v₂)
    have hBeq : B = fun k => W * s2SymCone k := funext fun k => by simpa using hW k
    rw [hBeq]; exact s2Chart_symCone_leftMultiple_hasRankLe_eight A C W
  by_cases hC0 : ∀ v₁ v₂, cC C v₁ v₂ = 0
  · obtain ⟨W, hW⟩ := (cC_eq_iff C 0).mp (fun v₁ v₂ => by simpa [cC, s2BlockSum] using hC0 v₁ v₂)
    have hCeq : C = fun k => s2SymCone k * W := funext fun k => by simpa using hW k
    have htr := s2Chart_transpose A B C
    have hTs (k : Fin 3) : (s2SymCone k)ᵀ = s2SymCone k := by
      fin_cases k <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [s2SymCone]
    have hCt : (fun k => (C k)ᵀ) = fun k => Wᵀ * s2SymCone k :=
      funext fun k => by rw [hCeq, Matrix.transpose_mul, hTs]
    have h8 : HasRankLe (fun k => (s2ChartTensor A B C s2SymCone k)ᵀ) 8 := by
      rw [htr, hCt]; exact s2Chart_symCone_leftMultiple_hasRankLe_eight _ _ Wᵀ
    simpa using hasRankLe_transpose h8
  push Not at hB0 hC0
  obtain ⟨u₁, u₂, hu⟩ := hC0
  have hu_ne : u₁ ^ 2 + u₂ ^ 2 ≠ 0 := fun h0 => hu <| by
    have h1 : u₁ = 0 := by nlinarith [sq_nonneg u₁, sq_nonneg u₂]
    have h2 : u₂ = 0 := by nlinarith [sq_nonneg u₁, sq_nonneg u₂]
    ext j; fin_cases j <;> simp [cC, coneVec, s2BlockSum, h1, h2, Matrix.vecMul, dotProduct]
  let K₀ : M2 := !![u₁, -u₂; u₂, u₁]
  have hK₀ : K₀.det ≠ 0 := by
    rw [Matrix.det_fin_two]; simp only [K₀, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
    intro h0; exact hu_ne (by linarith)
  obtain ⟨hback0, hcone0, hcB0, hcC0⟩ := s2Chart_bottomGL2 A B C K₀ hK₀
  apply hback0
  set A₁ := fun k => s2BlockSum A (sym2Left K₀ *ᵥ Pi.single k 1)
  set B₁ := fun k => s2BlockSum B (sym2Left K₀ *ᵥ Pi.single k 1) * K₀⁻¹ᵀ
  set C₁ := fun k => K₀⁻¹ * s2BlockSum C (sym2Left K₀ *ᵥ Pi.single k 1)
  have hc1 : ConeVanish A₁ B₁ C₁ := hcone0 hcone
  have hB1ne : ∃ v₁ v₂, cB B₁ v₁ v₂ ≠ 0 := by
    obtain ⟨x₁, x₂, hx⟩ := hB0
    let w : Fin 2 → ℝ := K₀⁻¹ *ᵥ (![x₁, x₂] : Fin 2 → ℝ)
    refine ⟨w 0, w 1, fun h0 => hx ?_⟩
    rw [hcB0] at h0
    have hKw : ![K₀ 0 0 * w 0 + K₀ 0 1 * w 1, K₀ 1 0 * w 0 + K₀ 1 1 * w 1] = ![x₁, x₂] := by
      have h1 : K₀ *ᵥ w = ![x₁, x₂] := by
        dsimp only [w]
        rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv K₀ (isUnit_iff_ne_zero.mpr hK₀),
          Matrix.one_mulVec]
      ext i; fin_cases i
      · simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_two] using congrFun h1 0
      · simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_two] using congrFun h1 1
    have hw0 := congrFun hKw 0; have hw1 := congrFun hKw 1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at hw0 hw1
    rw [hw0, hw1] at h0
    exact (smul_eq_zero.mp h0).resolve_left (inv_ne_zero hK₀)
  have hC1_10 : cC C₁ 1 0 ≠ 0 := by
    rw [hcC0]; simp only [K₀, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      mul_one, mul_zero, add_zero]
    exact smul_ne_zero (inv_ne_zero hK₀) hu
  have hlead1 : cCCoeff C₁ 0 0 ≠ 0 ∨ cCCoeff C₁ 1 0 ≠ 0 := by
    by_contra h; push Not at h
    apply hC1_10; ext j; rw [cC_expand]; fin_cases j <;> simp [h.1, h.2]
  let P₀ := cCPoly C₁ 0; let P₁ := cCPoly C₁ 1
  have hP_deg (j : Fin 2) : (cCPoly C₁ j).natDegree ≤ 3 := by
    dsimp [cCPoly]
    have h1 := poly_natDegree_le_two (cCCoeff C₁ j 1) (cCCoeff C₁ j 2) (cCCoeff C₁ j 3)
    have h2 : (Polynomial.C (cCCoeff C₁ j 0) * Polynomial.X ^ 3).natDegree ≤ 3 :=
      (Polynomial.natDegree_C_mul_le _ _).trans (by simp)
    have hrew : Polynomial.C (cCCoeff C₁ j 0) * Polynomial.X ^ 3 +
        Polynomial.C (cCCoeff C₁ j 1) * Polynomial.X ^ 2 +
        Polynomial.C (cCCoeff C₁ j 2) * Polynomial.X + Polynomial.C (cCCoeff C₁ j 3) =
        Polynomial.C (cCCoeff C₁ j 0) * Polynomial.X ^ 3 +
        (Polynomial.C (cCCoeff C₁ j 1) * Polynomial.X ^ 2 +
          Polynomial.C (cCCoeff C₁ j 2) * Polynomial.X + Polynomial.C (cCCoeff C₁ j 3)) := by ring
    rw [hrew]; exact (Polynomial.natDegree_add_le _ _).trans (max_le h2 (by omega))
  have hP0_deg : P₀.natDegree ≤ 3 := hP_deg 0
  have hP1_deg : P₁.natDegree ≤ 3 := hP_deg 1
  have hPne : P₀ ≠ 0 ∨ P₁ ≠ 0 := by
    rcases hlead1 with h | h
    · exact Or.inl fun hz => h (by simpa [P₀, cCPoly, Polynomial.coeff_X_pow] using congrArg (fun p : Polynomial ℝ => p.coeff 3) hz)
    · exact Or.inr fun hz => h (by simpa [P₁, cCPoly, Polynomial.coeff_X_pow] using congrArg (fun p : Polynomial ℝ => p.coeff 3) hz)
  set g := EuclideanDomain.gcd P₀ P₁ with hg_def
  have hg_ne : g ≠ 0 := fun h0 => hPne.elim
    (fun h => h ((EuclideanDomain.gcd_eq_zero_iff.mp (hg_def ▸ h0)).1))
    (fun h => h ((EuclideanDomain.gcd_eq_zero_iff.mp (hg_def ▸ h0)).2))
  obtain ⟨ω₀, hω₀⟩ : g ∣ P₀ := EuclideanDomain.gcd_dvd_left P₀ P₁
  obtain ⟨ω₁, hω₁⟩ : g ∣ P₁ := EuclideanDomain.gcd_dvd_right P₀ P₁
  have hcop_ω : IsCoprime ω₀ ω₁ := by
    have hbez : g = P₀ * EuclideanDomain.gcdA P₀ P₁ + P₁ * EuclideanDomain.gcdB P₀ P₁ :=
      EuclideanDomain.gcd_eq_gcd_ab P₀ P₁
    refine ⟨EuclideanDomain.gcdA P₀ P₁, EuclideanDomain.gcdB P₀ P₁, ?_⟩
    apply mul_left_cancel₀ hg_ne
    calc g * (EuclideanDomain.gcdA P₀ P₁ * ω₀ + EuclideanDomain.gcdB P₀ P₁ * ω₁)
        = (g * ω₀) * EuclideanDomain.gcdA P₀ P₁ + (g * ω₁) * EuclideanDomain.gcdB P₀ P₁ := by ring
      _ = P₀ * EuclideanDomain.gcdA P₀ P₁ + P₁ * EuclideanDomain.gcdB P₀ P₁ := by rw [← hω₀, ← hω₁]
      _ = g := hbez.symm
      _ = g * 1 := (mul_one g).symm
  have hg_le : g.natDegree ≤ 3 := by
    rcases hPne with h | h
    · exact (Polynomial.natDegree_le_of_dvd ⟨ω₀, hω₀⟩ h).trans hP0_deg
    · exact (Polynomial.natDegree_le_of_dvd ⟨ω₁, hω₁⟩ h).trans hP1_deg
  have hω0_le : g.natDegree + ω₀.natDegree ≤ 3 := by
    by_cases hw : ω₀ = 0
    · simp [hw, hg_le]
    · rw [← Polynomial.natDegree_mul hg_ne hw, ← hω₀]; exact hP0_deg
  have hω1_le : g.natDegree + ω₁.natDegree ≤ 3 := by
    by_cases hw : ω₁ = 0
    · simp [hw, hg_le]
    · rw [← Polynomial.natDegree_mul hg_ne hw, ← hω₁]; exact hP1_deg
  have hcases : g.natDegree = 0 ∨ g.natDegree = 1 ∨ g.natDegree = 2 ∨ g.natDegree = 3 := by omega
  rcases hcases with hd0 | hd1 | hd2 | hd3
  · -- `deg g = 0` (`d = 3`, `L₃`)
    have hg_u : IsUnit g := by
      rw [Polynomial.eq_C_of_natDegree_eq_zero hd0]
      exact Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr fun h0 =>
        hg_ne (by rw [Polynomial.eq_C_of_natDegree_eq_zero hd0, h0, map_zero]))
    have hcopP : IsCoprime P₀ P₁ := by
      rw [hω₀, hω₁]
      obtain ⟨u, v, huv⟩ := hcop_ω
      obtain ⟨gi, hgi⟩ := hg_u.exists_left_inv
      exact ⟨u * gi, v * gi, by linear_combination huv + (u * ω₀ + v * ω₁) * hgi⟩
    exact s2SymCone_d3_hasRankLe_eight A₁ B₁ C₁ hlead1 hcopP
  · -- `deg g = 1` (`d = 2`, `L₂ ⊕ [1]`)
    set g1 := g.coeff 1; set g0 := g.coeff 0
    have hg_lin : g = Polynomial.C g1 * Polynomial.X + Polynomial.C g0 := by
      have h3 := poly_eq_of_natDegree_le_three g (by omega)
      have c3 : g.coeff 3 = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
      have c2 : g.coeff 2 = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
      simpa [c3, c2, g1, g0] using h3
    have hg1 : g1 ≠ 0 := by
      intro hz; rw [hz, map_zero, zero_mul, zero_add] at hg_lin
      have := congrArg Polynomial.natDegree hg_lin; simp [hd1] at this
    let r : ℝ := -g0 / g1
    have hgr : g.eval r = 0 := by rw [hg_lin]; simp [r]; field_simp [hg1]; ring
    let K₁ : M2 := !![r, 1; 1, 0]
    have hK₁ : K₁.det ≠ 0 := by rw [Matrix.det_fin_two]; norm_num [K₁]
    obtain ⟨hback1, _, _, hcC2⟩ := s2Chart_bottomGL2 A₁ B₁ C₁ K₁ hK₁
    apply hback1
    set A₂ := fun k => s2BlockSum A₁ (sym2Left K₁ *ᵥ Pi.single k 1)
    set B₂ := fun k => s2BlockSum B₁ (sym2Left K₁ *ᵥ Pi.single k 1) * K₁⁻¹ᵀ
    set C₂ := fun k => K₁⁻¹ * s2BlockSum C₁ (sym2Left K₁ *ᵥ Pi.single k 1)
    have hK1det : K₁.det = -1 := by rw [Matrix.det_fin_two]; norm_num [K₁]
    have hcC2_val (v₁ v₂ : ℝ) : cC C₂ v₁ v₂ = -(cC C₁ (r * v₁ + v₂) v₁) := by
      rw [hcC2, hK1det]; simp [K₁]
    have ha0 : cCCoeff C₂ 0 0 = 0 := by
      have h10 := congrFun (hcC2_val 1 0) 0
      rw [cC_expand] at h10; simp at h10
      rw [← eval_cCPoly, show cCPoly C₁ 0 = P₀ from rfl, hω₀, Polynomial.eval_mul, hgr, zero_mul, neg_zero] at h10
      exact h10
    have hb0 : cCCoeff C₂ 1 0 = 0 := by
      have h10 := congrFun (hcC2_val 1 0) 1
      rw [cC_expand] at h10; simp at h10
      rw [← eval_cCPoly, show cCPoly C₁ 1 = P₁ from rfl, hω₁, Polynomial.eval_mul, hgr, zero_mul, neg_zero] at h10
      exact h10
    have hlead_eq (j : Fin 2) (ω : Polynomial ℝ) (hP : cCPoly C₁ j = g * ω) (hω_le : ω.natDegree ≤ 2) :
        cCCoeff C₁ j 0 = g1 * ω.coeff 2 := by
      set w2 := ω.coeff 2; set w1 := ω.coeff 1; set w0 := ω.coeff 0
      have hω_exp : ω = Polynomial.C w2 * Polynomial.X ^ 2 + Polynomial.C w1 * Polynomial.X + Polynomial.C w0 := by
        have h3 := poly_eq_of_natDegree_le_three ω (by omega)
        have c3 : ω.coeff 3 = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
        simpa [c3, w2, w1, w0] using h3
      have hpoly_eq : (Polynomial.C g1 * Polynomial.X + Polynomial.C g0) *
          (Polynomial.C w2 * Polynomial.X ^ 2 + Polynomial.C w1 * Polynomial.X + Polynomial.C w0) =
          Polynomial.C (g1 * w2) * Polynomial.X ^ 3 +
          Polynomial.C (g1 * w1 + g0 * w2) * Polynomial.X ^ 2 +
          Polynomial.C (g1 * w0 + g0 * w1) * Polynomial.X +
          Polynomial.C (g0 * w0) := by simp [map_mul, map_add]; ring
      rw [hg_lin, hω_exp, hpoly_eq] at hP
      have h1 := (poly3_coeffs (cCCoeff C₁ j 0) (cCCoeff C₁ j 1) (cCCoeff C₁ j 2) (cCCoeff C₁ j 3)).1
      have h2 := (poly3_coeffs (g1 * w2) (g1 * w1 + g0 * w2) (g1 * w0 + g0 * w1) (g0 * w0)).1
      change (cCPoly C₁ j).coeff 3 = cCCoeff C₁ j 0 at h1
      rw [hP] at h1; exact h1.symm.trans h2
    have hrev (j : Fin 2) (ω : Polynomial ℝ) (hP : cCPoly C₁ j = g * ω) (hω_le : ω.natDegree ≤ 2) :
        cCPoly C₂ j = Polynomial.C (-g1) *
          (Polynomial.C (ω.eval r) * Polynomial.X ^ 2 +
            Polynomial.C (2 * ω.coeff 2 * r + ω.coeff 1) * Polynomial.X + Polynomial.C (ω.coeff 2)) := by
      set w2 := ω.coeff 2; set w1 := ω.coeff 1; set w0 := ω.coeff 0
      have hω_exp : ω = Polynomial.C w2 * Polynomial.X ^ 2 + Polynomial.C w1 * Polynomial.X + Polynomial.C w0 := by
        have h3 := poly_eq_of_natDegree_le_three ω (by omega)
        have c3 : ω.coeff 3 = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
        simpa [c3, w2, w1, w0] using h3
      have hevr : ω.eval r = w2 * r ^ 2 + w1 * r + w0 := by rw [hω_exp]; simp
      apply Polynomial.funext; intro t
      rw [eval_cCPoly, congrFun (hcC2_val t 1) j]
      by_cases ht : t = 0
      · subst ht
        have hval : cC C₁ 1 0 j = cCCoeff C₁ j 0 := by rw [cC_expand]; simp
        rw [show r * 0 + 1 = 1 by ring, Pi.neg_apply, hval, hlead_eq j ω hP hω_le]
        simp only [Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_C, Polynomial.eval_X,
          Polynomial.eval_pow, w2]; ring
      · have hhom : cC C₁ (r * t + 1) t j = t ^ 3 * (cCPoly C₁ j).eval ((r * t + 1) / t) := by
          rw [cC_expand, eval_cCPoly, cC_expand]; field_simp [ht]
        rw [Pi.neg_apply, hhom, hP, Polynomial.eval_mul, hevr, hg_lin, hω_exp]
        simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X,
          Polynomial.eval_pow, r]
        field_simp [ht, hg1]; ring
    have hC2_0 := hrev 0 ω₀ hω₀ (by omega)
    have hC2_1 := hrev 1 ω₁ hω₁ (by omega)
    have hω_eval_ne : ω₀.eval r ≠ 0 ∨ ω₁.eval r ≠ 0 := by
      by_contra h; push Not at h
      obtain ⟨u, v, huv⟩ := hcop_ω
      have h0 := congrArg (Polynomial.eval r) huv; simp [h.1, h.2] at h0
    have hlead2 : cCCoeff C₂ 0 1 ≠ 0 ∨ cCCoeff C₂ 1 1 ≠ 0 := by
      have hc2 (j : Fin 2) (ω : Polynomial ℝ) (heq : cCPoly C₂ j = Polynomial.C (-g1) *
          (Polynomial.C (ω.eval r) * Polynomial.X ^ 2 +
            Polynomial.C (2 * ω.coeff 2 * r + ω.coeff 1) * Polynomial.X + Polynomial.C (ω.coeff 2))) :
          cCCoeff C₂ j 1 = -g1 * ω.eval r := by
        have hmul : Polynomial.C (-g1) *
            (Polynomial.C (ω.eval r) * Polynomial.X ^ 2 +
              Polynomial.C (2 * ω.coeff 2 * r + ω.coeff 1) * Polynomial.X + Polynomial.C (ω.coeff 2)) =
            Polynomial.C (-g1 * ω.eval r) * Polynomial.X ^ 2 +
            Polynomial.C (-g1 * (2 * ω.coeff 2 * r + ω.coeff 1)) * Polynomial.X +
            Polynomial.C (-g1 * ω.coeff 2) := by simp [map_mul]; ring
        rw [hmul] at heq
        have h1 := (poly3_coeffs (cCCoeff C₂ j 0) (cCCoeff C₂ j 1) (cCCoeff C₂ j 2) (cCCoeff C₂ j 3)).2.1
        have h2 := (poly2_coeffs (-g1 * ω.eval r) (-g1 * (2 * ω.coeff 2 * r + ω.coeff 1)) (-g1 * ω.coeff 2)).1
        change (cCPoly C₂ j).coeff 2 = cCCoeff C₂ j 1 at h1
        rw [heq] at h1; exact h1.symm.trans h2
      rcases hω_eval_ne with h | h
      · exact Or.inl (by rw [hc2 0 ω₀ hC2_0]; exact mul_ne_zero (neg_ne_zero.mpr hg1) h)
      · exact Or.inr (by rw [hc2 1 ω₁ hC2_1]; exact mul_ne_zero (neg_ne_zero.mpr hg1) h)
    have hω_lead : ω₀.coeff 2 ≠ 0 ∨ ω₁.coeff 2 ≠ 0 := by
      rcases hlead1 with h | h
      · exact Or.inl fun h0 => h (by rw [hlead_eq 0 ω₀ hω₀ (by omega), h0, mul_zero])
      · exact Or.inr fun h0 => h (by rw [hlead_eq 1 ω₁ hω₁ (by omega), h0, mul_zero])
    have hcop2 : IsCoprime (cCPoly C₂ 0) (cCPoly C₂ 1) := by
      rw [hC2_0, hC2_1]
      obtain ⟨u', v', huv'⟩ := isCoprime_reverse_quad ω₀ ω₁ r (by omega) (by omega) hcop_ω hω_lead
      refine ⟨u' * Polynomial.C ((-g1)⁻¹), v' * Polynomial.C ((-g1)⁻¹), ?_⟩
      have hinv : Polynomial.C ((-g1)⁻¹) * Polynomial.C (-g1) = (1 : Polynomial ℝ) := by
        rw [← map_mul, inv_mul_cancel₀ (neg_ne_zero.mpr hg1), map_one]
      linear_combination huv' +
        (u' * (Polynomial.C (ω₀.eval r) * Polynomial.X ^ 2 +
          Polynomial.C (2 * ω₀.coeff 2 * r + ω₀.coeff 1) * Polynomial.X + Polynomial.C (ω₀.coeff 2)) +
         v' * (Polynomial.C (ω₁.eval r) * Polynomial.X ^ 2 +
          Polynomial.C (2 * ω₁.coeff 2 * r + ω₁.coeff 1) * Polynomial.X + Polynomial.C (ω₁.coeff 2))) * hinv
    exact s2SymCone_d2_hasRankLe_eight A₂ B₂ C₂ ha0 hb0 hlead2 hcop2
  · -- `deg g = 2` (`d = 1`)
    set g2 := g.coeff 2; set g1 := g.coeff 1; set g0 := g.coeff 0
    have hg_exp : g = Polynomial.C g2 * Polynomial.X ^ 2 + Polynomial.C g1 * Polynomial.X + Polynomial.C g0 := by
      have h3 := poly_eq_of_natDegree_le_three g (by omega)
      have c3 : g.coeff 3 = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
      simpa [c3, g2, g1, g0] using h3
    set a1 := ω₀.coeff 1; set a0 := ω₀.coeff 0; set b1 := ω₁.coeff 1; set b0 := ω₁.coeff 0
    have hω0_exp : ω₀ = Polynomial.C a1 * Polynomial.X + Polynomial.C a0 := by
      have h3 := poly_eq_of_natDegree_le_three ω₀ (by omega)
      have c3 : ω₀.coeff 3 = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
      have c2 : ω₀.coeff 2 = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
      simpa [c3, c2, a1, a0] using h3
    have hω1_exp : ω₁ = Polynomial.C b1 * Polynomial.X + Polynomial.C b0 := by
      have h3 := poly_eq_of_natDegree_le_three ω₁ (by omega)
      have c3 : ω₁.coeff 3 = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
      have c2 : ω₁.coeff 2 = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
      simpa [c3, c2, b1, b0] using h3
    have hg2 : g2 ≠ 0 := by
      intro hz; rw [hz, map_zero, zero_mul, zero_add] at hg_exp
      have h1 := congrArg Polynomial.natDegree hg_exp
      have h2 := poly_natDegree_le_one g1 g0; omega
    have hωdet : a1 * b0 - a0 * b1 ≠ 0 := by
      intro h0
      have hlead_lin : a1 ≠ 0 ∨ b1 ≠ 0 := by
        by_contra h; push Not at h
        rw [h.1, map_zero, zero_mul, zero_add] at hω0_exp
        rw [h.2, map_zero, zero_mul, zero_add] at hω1_exp
        have hP0_2 : P₀.natDegree ≤ 2 := by
          rw [hω₀, hω0_exp]; exact Polynomial.natDegree_mul_le.trans (by simp [hd2])
        have hP1_2 : P₁.natDegree ≤ 2 := by
          rw [hω₁, hω1_exp]; exact Polynomial.natDegree_mul_le.trans (by simp [hd2])
        rcases hlead1 with h' | h'
        · have hc3 : P₀.coeff 3 = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
          have h1 := (poly3_coeffs (cCCoeff C₁ 0 0) (cCCoeff C₁ 0 1) (cCCoeff C₁ 0 2) (cCCoeff C₁ 0 3)).1
          exact h' (h1.symm.trans hc3)
        · have hc3 : P₁.coeff 3 = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
          have h1 := (poly3_coeffs (cCCoeff C₁ 1 0) (cCCoeff C₁ 1 1) (cCCoeff C₁ 1 2) (cCCoeff C₁ 1 3)).1
          exact h' (h1.symm.trans hc3)
      obtain ⟨u, v, huv⟩ := hcop_ω
      rcases hlead_lin with h1 | h1
      · let r := -a0 / a1
        have hr0 : ω₀.eval r = 0 := by rw [hω0_exp]; simp [r]; field_simp [h1]; ring
        have hr1 : ω₁.eval r = 0 := by rw [hω1_exp]; simp [r]; field_simp [h1]; linarith
        have := congrArg (Polynomial.eval r) huv; simp [hr0, hr1] at this
      · let r := -b0 / b1
        have hr1 : ω₁.eval r = 0 := by rw [hω1_exp]; simp [r]; field_simp [h1]; ring
        have hr0 : ω₀.eval r = 0 := by rw [hω0_exp]; simp [r]; field_simp [h1]; linarith
        have := congrArg (Polynomial.eval r) huv; simp [hr0, hr1] at this
    have hC1_form (v₁ v₂ : ℝ) : cC C₁ v₁ v₂ =
        (g2 * v₁ ^ 2 + g1 * v₁ * v₂ + g0 * v₂ ^ 2) • ![a1 * v₁ + a0 * v₂, b1 * v₁ + b0 * v₂] := by
      have hcoeff_eq (j : Fin 2) (ω : Polynomial ℝ) (u1 u0 : ℝ) (hP : cCPoly C₁ j = g * ω)
          (hωe : ω = Polynomial.C u1 * Polynomial.X + Polynomial.C u0) :
          cC C₁ v₁ v₂ j = (g2 * v₁ ^ 2 + g1 * v₁ * v₂ + g0 * v₂ ^ 2) * (u1 * v₁ + u0 * v₂) := by
        rw [hg_exp, hωe] at hP
        have hexp : (Polynomial.C g2 * Polynomial.X ^ 2 + Polynomial.C g1 * Polynomial.X + Polynomial.C g0) *
            (Polynomial.C u1 * Polynomial.X + Polynomial.C u0) =
            Polynomial.C (g2 * u1) * Polynomial.X ^ 3 +
            Polynomial.C (g2 * u0 + g1 * u1) * Polynomial.X ^ 2 +
            Polynomial.C (g1 * u0 + g0 * u1) * Polynomial.X +
            Polynomial.C (g0 * u0) := by simp [map_mul, map_add]; ring
        rw [hexp] at hP
        have hL := poly3_coeffs (cCCoeff C₁ j 0) (cCCoeff C₁ j 1) (cCCoeff C₁ j 2) (cCCoeff C₁ j 3)
        have hR := poly3_coeffs (g2 * u1) (g2 * u0 + g1 * u1) (g1 * u0 + g0 * u1) (g0 * u0)
        change (cCPoly C₁ j).coeff 3 = _ ∧ (cCPoly C₁ j).coeff 2 = _ ∧
          (cCPoly C₁ j).coeff 1 = _ ∧ (cCPoly C₁ j).coeff 0 = _ at hL
        rw [hP] at hL
        have c3 : cCCoeff C₁ j 0 = g2 * u1 := hL.1.symm.trans hR.1
        have c2 : cCCoeff C₁ j 1 = g2 * u0 + g1 * u1 := hL.2.1.symm.trans hR.2.1
        have c1 : cCCoeff C₁ j 2 = g1 * u0 + g0 * u1 := hL.2.2.1.symm.trans hR.2.2.1
        have c0 : cCCoeff C₁ j 3 = g0 * u0 := hL.2.2.2.symm.trans hR.2.2.2
        rw [cC_expand, c3, c2, c1, c0]; ring
      ext j; fin_cases j
      · exact hcoeff_eq 0 ω₀ a1 a0 hω₀ hω0_exp
      · exact hcoeff_eq 1 ω₁ b1 b0 hω₁ hω1_exp
    exact s2SymCone_d1_hasRankLe_eight A₁ B₁ C₁ hc1 hB1ne g2 g1 g0 a1 a0 b1 b0 (Or.inl hg2) hωdet hC1_form
  · -- `deg g = 3` (`d = 0`)
    have hω0_c : ω₀ = Polynomial.C (ω₀.coeff 0) := Polynomial.eq_C_of_natDegree_eq_zero (by omega)
    have hω1_c : ω₁ = Polynomial.C (ω₁.coeff 0) := Polynomial.eq_C_of_natDegree_eq_zero (by omega)
    let w : Fin 2 → ℝ := ![ω₀.coeff 0, ω₁.coeff 0]
    have hw : w ≠ 0 := fun h0 => by
      have c0 : ω₀.coeff 0 = 0 := congrFun h0 0
      have c1 : ω₁.coeff 0 = 0 := congrFun h0 1
      rw [c0, map_zero] at hω0_c; rw [c1, map_zero] at hω1_c
      rcases hPne with h | h
      · exact h (by rw [hω₀, hω0_c, mul_zero])
      · exact h (by rw [hω₁, hω1_c, mul_zero])
    have hprop (v₁ v₂ : ℝ) : w 0 * cC C₁ v₁ v₂ 1 = w 1 * cC C₁ v₁ v₂ 0 := by
      have hrel : Polynomial.C (w 0) * P₁ = Polynomial.C (w 1) * P₀ := by
        rw [hω₀, hω₁, hω0_c, hω1_c]; dsimp [w]; ring
      have hsub : Polynomial.C (w 0 * cCCoeff C₁ 1 0 - w 1 * cCCoeff C₁ 0 0) * Polynomial.X ^ 3 +
          Polynomial.C (w 0 * cCCoeff C₁ 1 1 - w 1 * cCCoeff C₁ 0 1) * Polynomial.X ^ 2 +
          Polynomial.C (w 0 * cCCoeff C₁ 1 2 - w 1 * cCCoeff C₁ 0 2) * Polynomial.X +
          Polynomial.C (w 0 * cCCoeff C₁ 1 3 - w 1 * cCCoeff C₁ 0 3) = 0 := by
        have : Polynomial.C (w 0) * P₁ - Polynomial.C (w 1) * P₀ = 0 := sub_eq_zero.mpr hrel
        rw [← this]; dsimp [P₀, P₁, cCPoly]; simp [map_sub, map_mul]; ring
      obtain ⟨c3, c2, c1, c0⟩ := poly3_eq_zero_iff _ _ _ _ hsub
      rw [cC_expand, cC_expand]
      linear_combination v₁ ^ 3 * c3 + v₁ ^ 2 * v₂ * c2 + v₁ * v₂ ^ 2 * c1 + v₂ ^ 3 * c0
    exact s2SymCone_d0_hasRankLe_eight A₁ B₁ C₁ hc1 hB1ne ⟨1, 0, hC1_10⟩ w hw hprop

/-! ### 7. Master Theorem: `MasterLeafRTransport.radicalSlice` -/

/-- **Unconditional closure of `MasterLeafRTransport.radicalSlice`:**
For any real `4 × 4 × 4` tensor with `det(leafMatrix T x) = (xᵀ Q x)(xᵀ H x)`,
`IsSignature210 Q`, `H` symmetric PSD of rank `≥ 2`, and a nonzero radical vector
`v` (`Q *ᵥ v = 0`) with `(leafMatrix T v).rank = 2`, the tensor has rank at most eight. -/
public theorem radicalSlice_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ)
    (hdet : MasterPositiveFactorization T Q H)
    (hQ : Q.IsSymm) (h210 : IsSignature210 Q)
    (hH : H.IsSymm) (hpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (_hr : 2 ≤ H.rank)
    (hv : v ≠ 0) (hQv : Q *ᵥ v = 0) (hrv : (leafMatrix T v).rank = 2) :
    HasRankLe T 8 := by
  by_cases hvH : v ⬝ᵥ (H *ᵥ v) = 0
  · -- Case 1 (`vᵀ H v = 0`): quartic cone with rank-2 vertex `v`
    have hHv : H *ᵥ v = 0 := psd_mulVec_eq_zero_of_dot_eq_zero H hH hpsd hvH
    have hcone_T (x : V4) (s : ℝ) : (leafMatrix T (x + s • v)).det = (leafMatrix T x).det := by
      rw [masterPositiveFactorization_radical_expansion T Q H hdet hQ hH v hQv x s, hdet x]
      have hcross : v ⬝ᵥ (H *ᵥ x) = 0 := by
        rw [← Matrix.dotProduct_transpose_mulVec H x v, hH.eq, hHv, dotProduct_zero]
      rw [hcross, hvH]; ring
    obtain ⟨b, hb⟩ := basis_last v hv
    let F := Fintype.linearCombination ℝ T
    let U : Tensor3 ℝ 4 4 4 := fun i => F (b i)
    have hmat (x : V4) : leafMatrix U x = F (∑ i, x i • b i) := by
      simp [leafMatrix, U, map_sum, map_smul]
    have hrec (x : V4) : leafMatrix U (b.repr x) = leafMatrix T x := by
      rw [hmat, b.sum_repr]; rfl
    have hc : ∀ x₀ x₁ x₂ s : ℝ,
        (leafMatrix U ![x₀, x₁, x₂, s]).det = (leafMatrix U ![x₀, x₁, x₂, 0]).det := by
      intro x₀ x₁ x₂ s
      have he : (∑ i : Fin 4, (![x₀, x₁, x₂, s] : V4) i • b i) =
          (∑ i : Fin 4, (![x₀, x₁, x₂, 0] : V4) i • b i) + s • v := by
        simp [Fin.sum_univ_four, hb, add_assoc]
      simp only [hmat, he]; exact hcone_T _ s
    have hrU : (U 3).rank = 2 := by
      have hU3 : U 3 = leafMatrix T v := by
        simp [U, hb, F, leafMatrix, Fintype.linearCombination_apply]
      rw [hU3]; exact hrv
    have h8 := r43_theorem_two_rankTwo_cone_vertex_hasRankLe_eight U hc hrU master_r43
    have he (k : Fin 4) : T k = ∑ i, b.repr (Pi.single k 1) i • U i := by
      have h := hrec (Pi.single k 1); simpa [leafMatrix] using h.symm
    convert hasRankLe_slice_map (fun k i => b.repr (Pi.single k 1) i) h8 using 1
    exact funext he
  · -- Case 2 (`vᵀ H v > 0`): reduce to symmetric cone chart `s2SymCone` and apply R43 Theorem 2
    have hvH_pos : 0 < v ⬝ᵥ (H *ᵥ v) := lt_of_le_of_ne (hpsd v) (Ne.symm hvH)
    obtain ⟨P, hPdet, hPQ⟩ := h210
    have hPu : IsUnit P.det := isUnit_iff_ne_zero.mpr hPdet
    let w : V4 := P⁻¹ *ᵥ v
    have hPw : P *ᵥ w = v := by rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv P hPu, Matrix.one_mulVec]
    have hdw : Matrix.diagonal (![1, 1, -1, 0] : V4) *ᵥ w = 0 := by
      rw [← hPQ, Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hPw, hQv,
        Matrix.mulVec_zero]
    have hw0 : w 0 = 0 := by simpa [Matrix.mulVec_diagonal] using congrFun hdw 0
    have hw1 : w 1 = 0 := by simpa [Matrix.mulVec_diagonal] using congrFun hdw 1
    have hw2 : w 2 = 0 := by
      have := congrFun hdw 2; simp [Matrix.mulVec_diagonal] at this; linarith
    have hw3 : w 3 ≠ 0 := fun h3 => hv <| by
      have hwz : w = 0 := funext fun i => by fin_cases i <;> [exact hw0; exact hw1; exact hw2; exact h3]
      rw [← hPw, hwz, Matrix.mulVec_zero]
    let v₀ : V4 := P *ᵥ Pi.single 3 1
    have hv_eq : v = w 3 • v₀ := by
      have hw_eq : w = w 3 • Pi.single 3 1 := by
        ext i; fin_cases i
        · change w 0 = w 3 * (Pi.single 3 1 : V4) 0; rw [hw0]; simp
        · change w 1 = w 3 * (Pi.single 3 1 : V4) 1; rw [hw1]; simp
        · change w 2 = w 3 * (Pi.single 3 1 : V4) 2; rw [hw2]; simp
        · change w 3 = w 3 * (Pi.single 3 1 : V4) 3; simp
      conv_lhs => rw [← hPw, hw_eq]
      rw [Matrix.mulVec_smul]
    have hrv0 : (leafMatrix T v₀).rank = 2 := by
      have hsc : leafMatrix T v = w 3 • leafMatrix T v₀ := by
        rw [hv_eq]; simp [leafMatrix, mul_smul, ← Finset.smul_sum]
      have heq : leafMatrix T v₀ = ((w 3)⁻¹ • (1 : M4)) * leafMatrix T v := by
        rw [hsc, Matrix.smul_mul, Matrix.one_mul, smul_smul, inv_mul_cancel₀ hw3, one_smul]
      have h1 : (leafMatrix T v₀).rank ≤ (leafMatrix T v).rank := by
        rw [heq]; exact Matrix.rank_mul_le_right _ _
      have h2 : (leafMatrix T v).rank ≤ (leafMatrix T v₀).rank := by
        rw [hsc, show w 3 • leafMatrix T v₀ = (w 3 • (1 : M4)) * leafMatrix T v₀ by simp]
        exact Matrix.rank_mul_le_right _ _
      omega
    have hv0H_pos : 0 < v₀ ⬝ᵥ (H *ᵥ v₀) := by
      rw [hv_eq, Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul, smul_eq_mul] at hvH_pos
      nlinarith [sq_pos_of_ne_zero hw3]
    let E : M4 := !![0, 1/2, 0, -1/2; 0, 0, 1, 0; 0, 1/2, 0, 1/2; 1, 0, 0, 0]
    have hEdet : E.det ≠ 0 := by rw [det_fin_four]; norm_num [E]
    let S : M4 := P * E
    have hSdet : S.det ≠ 0 := by rw [Matrix.det_mul]; exact mul_ne_zero hPdet hEdet
    apply tensor_slice_equiv T S hSdet
    let T₁ : Tensor3 ℝ 4 4 4 := fun k => leafMatrix T (S *ᵥ Pi.single k 1)
    have hT1_leaf (y : V4) : leafMatrix T₁ y = leafMatrix T (S *ᵥ y) := by
      have hy : y = ∑ k : Fin 4, y k • Pi.single k 1 := by ext i; simp [Finset.sum_apply, Pi.single_apply]
      conv_rhs => rw [hy]
      simp only [Matrix.mulVec_sum, Matrix.mulVec_smul, leafMatrix, T₁, Finset.sum_apply,
        Pi.smul_apply, smul_eq_mul, Finset.sum_smul, Finset.smul_sum, mul_smul]
      rw [Finset.sum_comm]
    have hE0 : E *ᵥ Pi.single 0 1 = Pi.single 3 1 := by
      ext i; fin_cases i <;> simp [E, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    have hS0 : S *ᵥ Pi.single 0 1 = v₀ := by
      change (P * E) *ᵥ Pi.single 0 1 = P *ᵥ Pi.single 3 1
      rw [← Matrix.mulVec_mulVec, hE0]
    have hT1_0 : T₁ 0 = leafMatrix T v₀ := by
      change leafMatrix T (S *ᵥ Pi.single 0 1) = leafMatrix T v₀; rw [hS0]
    let H₁ : M4 := Sᵀ * H * S
    have hH1_00 : 0 < H₁ 0 0 := by
      have : H₁ 0 0 = v₀ ⬝ᵥ (H *ᵥ v₀) := by
        have h1 : (Pi.single 0 (1 : ℝ) : V4) ⬝ᵥ (H₁ *ᵥ Pi.single 0 1) = H₁ 0 0 := by
          simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four]
        have h2 : (Pi.single 0 (1 : ℝ) : V4) ⬝ᵥ (H₁ *ᵥ Pi.single 0 1) = v₀ ⬝ᵥ (H *ᵥ v₀) := by
          calc (Pi.single 0 (1 : ℝ) : V4) ⬝ᵥ ((Sᵀ * H * S) *ᵥ Pi.single 0 1)
              = (Pi.single 0 (1 : ℝ) : V4) ⬝ᵥ (Sᵀ *ᵥ (H *ᵥ (S *ᵥ Pi.single 0 1))) := by
                rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec]
            _ = (S *ᵥ Pi.single 0 1) ⬝ᵥ (H *ᵥ (S *ᵥ Pi.single 0 1)) := by
                rw [Matrix.dotProduct_mulVec, Matrix.vecMul_transpose]
            _ = v₀ ⬝ᵥ (H *ᵥ v₀) := by rw [hS0]
        exact h1.symm.trans h2
      linarith
    have hT1_det (r x y z : ℝ) :
        (leafMatrix T₁ ![r, x, y, z]).det =
          -(x * z - y ^ 2) * (![r, x, y, z] ⬝ᵥ (H₁ *ᵥ ![r, x, y, z])) := by
      rw [hT1_leaf, hdet]
      have hq : (S *ᵥ ![r, x, y, z]) ⬝ᵥ (Q *ᵥ (S *ᵥ ![r, x, y, z])) = -(x * z - y ^ 2) := by
        have h1 : (S *ᵥ ![r, x, y, z]) ⬝ᵥ (Q *ᵥ (S *ᵥ ![r, x, y, z])) =
            (E *ᵥ ![r, x, y, z]) ⬝ᵥ ((Pᵀ * Q * P) *ᵥ (E *ᵥ ![r, x, y, z])) := by
          simp [S, Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
            Matrix.vecMul_transpose]
        rw [h1, hPQ]
        simp [E, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
      have hh1 : (S *ᵥ ![r, x, y, z]) ⬝ᵥ (H *ᵥ (S *ᵥ ![r, x, y, z])) =
          ![r, x, y, z] ⬝ᵥ (H₁ *ᵥ ![r, x, y, z]) := by
        simp [H₁, Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
          Matrix.vecMul_transpose]
      rw [hq, hh1]
    obtain ⟨L₀, R₀, hL₀, hR₀, hLR₀⟩ := rank_two_normal_form (T₁ 0) (by rw [hT1_0]; exact hrv0)
    apply tensor_lr_equiv T₁ L₀ R₀ hL₀ hR₀
    let T₂ : Tensor3 ℝ 4 4 4 := fun k => L₀ * T₁ k * R₀
    let sc : ℝ := -(L₀.det * R₀.det)
    have hsc : sc ≠ 0 := neg_ne_zero.mpr (mul_ne_zero hL₀ hR₀)
    have hT2_det (r x y z : ℝ) :
        (leafMatrix T₂ ![r, x, y, z]).det =
          sc * (x * z - y ^ 2) * (![r, x, y, z] ⬝ᵥ (H₁ *ᵥ ![r, x, y, z])) := by
      have hlin : leafMatrix T₂ ![r, x, y, z] = L₀ * leafMatrix T₁ ![r, x, y, z] * R₀ := by
        simp [T₂, leafMatrix, Matrix.mul_sum, Matrix.sum_mul]
      rw [hlin, Matrix.det_mul, Matrix.det_mul, hT1_det]; dsimp [sc]; ring
    let A₀ : S2Blocks := fun k => (T₂ k.succ).submatrix (Fin.castAdd 2) (Fin.castAdd 2)
    let B₀ : S2Blocks := fun k => (T₂ k.succ).submatrix (Fin.castAdd 2) (Fin.natAdd 2)
    let C₀ : S2Blocks := fun k => (T₂ k.succ).submatrix (Fin.natAdd 2) (Fin.castAdd 2)
    let D₀ : S2Blocks := fun k => (T₂ k.succ).submatrix (Fin.natAdd 2) (Fin.natAdd 2)
    have hT2_chart : T₂ = s2ChartTensor A₀ B₀ C₀ D₀ := by
      ext k i j; fin_cases k <;> dsimp
      · change (L₀ * T₁ 0 * R₀) i j = s2ChartS i j; rw [hLR₀]
      all_goals fin_cases i <;> fin_cases j <;> rfl
    let κ : ℝ := sc * H₁ 0 0
    have hκ : κ ≠ 0 := mul_ne_zero hsc hH1_00.ne'
    have hD0_det (z : Fin 3 → ℝ) : (s2BlockSum D₀ z).det = κ * (z 0 * z 2 - z 1 ^ 2) := by
      have hrel (r : ℝ) :
          r ^ 2 * (s2BlockSum D₀ z).det +
          r * ((s2BlockSum A₀ z).trace * (s2BlockSum D₀ z).det -
            (s2BlockSum B₀ z * (s2BlockSum D₀ z).adjugate * s2BlockSum C₀ z).trace) +
          ((s2BlockSum A₀ z).det * (s2BlockSum D₀ z).det +
            (s2BlockSum B₀ z).det * (s2BlockSum C₀ z).det -
            ((s2BlockSum A₀ z).adjugate * s2BlockSum B₀ z *
              (s2BlockSum D₀ z).adjugate * s2BlockSum C₀ z).trace) =
          sc * (z 0 * z 2 - z 1 ^ 2) *
            (H₁ 0 0 * r ^ 2 + r * (∑ j : Fin 3, (H₁ 0 j.succ + H₁ j.succ 0) * z j) +
              (![0, z 0, z 1, z 2] ⬝ᵥ (H₁ *ᵥ ![0, z 0, z 1, z 2]))) := by
        have h1 := hT2_det r (z 0) (z 1) (z 2)
        rw [hT2_chart, s2Chart_leafMatrix_eq_r3Block22, r3_rankTwoVertex_det_expansion] at h1
        have hz_eq : ![z 0, z 1, z 2] = z := by ext i; fin_cases i <;> rfl
        rw [hz_eq] at h1
        rw [h1]; congr 1
        simp [dotProduct, Matrix.mulVec, Fin.sum_univ_four, Fin.sum_univ_three]; ring
      have h0 := hrel 0; have h1 := hrel 1; have hm1 := hrel (-1)
      dsimp [κ]; linarith
    let Dlin : (Fin 3 → ℝ) →ₗ[ℝ] M2 :=
      { toFun := s2BlockSum D₀
        map_add' := fun x y => by simp [s2BlockSum, add_smul, Finset.sum_add_distrib]
        map_smul' := fun r x => by simp [s2BlockSum, mul_smul, ← Finset.smul_sum] }
    have hnondeg : ∀ y : Fin 3 → ℝ, (∀ x : Fin 3 → ℝ, (Dlin (x + y)).det = (Dlin x).det) → y = 0 := by
      intro y hy
      have hq (x : Fin 3 → ℝ) : (x 0 + y 0) * (x 2 + y 2) - (x 1 + y 1) ^ 2 = x 0 * x 2 - x 1 ^ 2 := by
        have h : (s2BlockSum D₀ (x + y)).det = (s2BlockSum D₀ x).det := hy x
        rw [hD0_det, hD0_det] at h
        exact mul_left_cancel₀ hκ h
      have h0 := hq 0; have h1 := hq ![1, 0, 0]; have h2 := hq ![0, 1, 0]; have h3 := hq ![0, 0, 1]
      simp at h0 h1 h2 h3
      ext i; fin_cases i <;> dsimp <;> linarith
    have hD_inj : Function.Injective Dlin :=
      (LinearMap.ker_eq_bot.mp ((Submodule.eq_bot_iff _).mpr fun y hy =>
        hnondeg y fun x => by rw [map_add, show Dlin y = 0 from hy, add_zero]))
    let φ : M2 →ₗ[ℝ] (Fin 3 → ℝ) :=
      { toFun := fun Ξ k => (Ξ * D₀ k).trace
        map_add' := fun X Y => by ext k; simp [Matrix.add_mul, Matrix.trace_add]
        map_smul' := fun r X => by ext k; simp [Matrix.trace_smul] }
    have hkerφ : 1 ≤ Module.finrank ℝ (LinearMap.ker φ) := by
      have h := φ.finrank_range_add_finrank_ker
      have hle : Module.finrank ℝ (LinearMap.range φ) ≤ 3 :=
        (Submodule.finrank_le _).trans (by simp)
      have hdom : Module.finrank ℝ M2 = 4 := by simp [M2, Module.finrank_matrix]
      omega
    obtain ⟨gΞ, hgΞ⟩ := exists_linearIndependent_of_le_finrank hkerφ
    let Ξ : M2 := (gΞ 0).val
    have hΞ : Ξ ≠ 0 := fun h0 => hgΞ.ne_zero 0 (Subtype.ext h0)
    have hann (x : Fin 3 → ℝ) : (Ξ * Dlin x).trace = 0 := by
      have h0 : φ Ξ = 0 := (gΞ 0).property
      change (Ξ * s2BlockSum D₀ x).trace = 0
      dsimp only [s2BlockSum]
      rw [Matrix.mul_sum, Matrix.trace_sum]
      exact Finset.sum_eq_zero fun k _ => by
        rw [Matrix.mul_smul, Matrix.trace_smul, show (Ξ * D₀ k).trace = 0 from congrFun h0 k, smul_zero]
    obtain ⟨_, hL₂_det, hL₂_sym⟩ := r3_rankTwoVertex_hyperplane_to_symmetric Dlin hD_inj Ξ hΞ hann hnondeg
    let L₂ : M2 := !![0, -1; 1, 0] * Ξ
    let Lblk : M4 := s2BlockMatrix 1 0 0 L₂
    have hLblk : Lblk.det ≠ 0 := by rw [s2BlockMatrix_det_diag, Matrix.det_one, one_mul]; exact hL₂_det
    apply tensor_lr_equiv T₂ Lblk 1 hLblk (by simp)
    let T₃ : Tensor3 ℝ 4 4 4 := fun k => Lblk * T₂ k * 1
    let M₃ : M3 := Matrix.of fun i k =>
      match i with
      | ⟨0, _⟩ => (L₂ * D₀ k) 0 0
      | ⟨1, _⟩ => (L₂ * D₀ k) 0 1
      | ⟨2, _⟩ => (L₂ * D₀ k) 1 1
    have hM3_apply (z : Fin 3 → ℝ) :
        s2BlockSum s2SymCone (M₃ *ᵥ z) = L₂ * Dlin z := by
      have hsym := hL₂_sym z
      have h10 : (L₂ * Dlin z) 1 0 = (L₂ * Dlin z) 0 1 := congrFun (congrFun hsym 0) 1
      have hmul_sum : L₂ * Dlin z = ∑ k : Fin 3, z k • (L₂ * D₀ k) := by
        change L₂ * s2BlockSum D₀ z = _
        simp [s2BlockSum, Matrix.mul_sum]
      rw [s2SymCone_sum]
      ext i j; fin_cases i <;> fin_cases j <;> dsimp
      · rw [hmul_sum]; simp [M₃, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
      · rw [hmul_sum]; simp [M₃, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
      · rw [h10, hmul_sum]; simp [M₃, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
      · rw [hmul_sum]; simp [M₃, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
    have hM3_det : M₃.det ≠ 0 := fun h0 => by
      obtain ⟨z, hz_ne, hMz⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
      have hLDz : L₂ * Dlin z = 0 := by rw [← hM3_apply z, hMz]; simp [s2BlockSum]
      have hDz : Dlin z = 0 := by
        have := congrArg (L₂⁻¹ * ·) hLDz
        rwa [Matrix.nonsing_inv_mul_cancel_left L₂ _ (isUnit_iff_ne_zero.mpr hL₂_det),
          Matrix.mul_zero] at this
      exact hz_ne (hD_inj (by rw [hDz, map_zero]))
    let M3i := M₃⁻¹
    let S₃ : M4 := !![1, 0, 0, 0; 0, M3i 0 0, M3i 0 1, M3i 0 2;
      0, M3i 1 0, M3i 1 1, M3i 1 2; 0, M3i 2 0, M3i 2 1, M3i 2 2]
    have hS3_det : S₃.det ≠ 0 := by
      have : S₃.det = M3i.det := by rw [det_fin_four, Matrix.det_fin_three]; simp [S₃]
      rw [this]; exact det_inv_ne_zero M₃ hM3_det
    apply tensor_slice_equiv T₃ S₃ hS3_det
    let A₃ : S2Blocks := fun k => s2BlockSum A₀ (M3i *ᵥ Pi.single k 1)
    let B₃ : S2Blocks := fun k => s2BlockSum B₀ (M3i *ᵥ Pi.single k 1)
    let C₃ : S2Blocks := fun k => L₂ * s2BlockSum C₀ (M3i *ᵥ Pi.single k 1)
    have hT3_eq : (fun k => leafMatrix T₃ (S₃ *ᵥ Pi.single k 1)) =
        s2ChartTensor A₃ B₃ C₃ s2SymCone := by
      have hT3_leaf (r : ℝ) (w : Fin 3 → ℝ) :
          leafMatrix T₃ ![r, w 0, w 1, w 2] =
            s2BlockMatrix (r • (1 : M2) + s2BlockSum A₀ w) (s2BlockSum B₀ w)
              (L₂ * s2BlockSum C₀ w) (L₂ * s2BlockSum D₀ w) := by
        have hlin : leafMatrix T₃ ![r, w 0, w 1, w 2] = Lblk * leafMatrix T₂ ![r, w 0, w 1, w 2] := by
          simp [T₃, leafMatrix, Matrix.mul_sum]
        rw [hlin, hT2_chart, s2Chart_leafMatrix_eq_r3Block22, ← s2BlockMatrix_eq_r3Block22]
        have hw : ![w 0, w 1, w 2] = w := by ext i; fin_cases i <;> rfl
        rw [hw]; dsimp only [Lblk]; rw [s2BlockMatrix_mul]; simp
      have hD_norm (k : Fin 3) : L₂ * s2BlockSum D₀ (M3i *ᵥ Pi.single k 1) = s2SymCone k := by
        change L₂ * Dlin (M3i *ᵥ Pi.single k 1) = s2SymCone k
        rw [← hM3_apply (M3i *ᵥ Pi.single k 1), Matrix.mulVec_mulVec,
          Matrix.mul_nonsing_inv M₃ (isUnit_iff_ne_zero.mpr hM3_det), Matrix.one_mulVec]
        simp [s2BlockSum]
      have hk (j : Fin 3) : S₃ *ᵥ Pi.single j.succ 1 =
          ![0, (M3i *ᵥ Pi.single j 1) 0, (M3i *ᵥ Pi.single j 1) 1, (M3i *ᵥ Pi.single j 1) 2] := by
        ext i; fin_cases i <;> fin_cases j <;>
          simp [S₃, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]
      funext k; fin_cases k <;> dsimp
      · have h0 : S₃ *ᵥ Pi.single 0 1 =
            ![1, (0 : Fin 3 → ℝ) 0, (0 : Fin 3 → ℝ) 1, (0 : Fin 3 → ℝ) 2] := by
          ext i; fin_cases i <;> simp [S₃, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
        rw [h0, hT3_leaf 1 0]; simp [s2ChartTensor, s2ChartS_eq_block, s2BlockSum]
      · rw [show (1 : Fin 4) = (0 : Fin 3).succ from rfl, hk 0, hT3_leaf 0 _, hD_norm 0]; simp [A₃, B₃, C₃, s2ChartTensor]
      · rw [show (2 : Fin 4) = (1 : Fin 3).succ from rfl, hk 1, hT3_leaf 0 _, hD_norm 1]; simp [A₃, B₃, C₃, s2ChartTensor]
      · rw [show (3 : Fin 4) = (2 : Fin 3).succ from rfl, hk 2, hT3_leaf 0 _, hD_norm 2]; simp [A₃, B₃, C₃, s2ChartTensor]
    rw [hT3_eq]
    apply s2SymCone_coneVanish_hasRankLe_eight A₃ B₃ C₃
    intro r v₁ v₂
    let z : Fin 3 → ℝ := M3i *ᵥ coneVec v₁ v₂
    have hdet_zero : z 0 * z 2 - z 1 ^ 2 = 0 := by
      have hL2D : L₂ * Dlin z = s2BlockSum s2SymCone (coneVec v₁ v₂) := by
        rw [← hM3_apply z, show M₃ *ᵥ z = coneVec v₁ v₂ by
          dsimp [z]; rw [Matrix.mulVec_mulVec,
            Matrix.mul_nonsing_inv M₃ (isUnit_iff_ne_zero.mpr hM3_det), Matrix.one_mulVec]]
      have hd : (L₂ * Dlin z).det = 0 := by
        rw [hL2D, s2SymCone_det]; simp [coneVec]; ring
      rw [Matrix.det_mul, show (Dlin z).det = κ * (z 0 * z 2 - z 1 ^ 2) from hD0_det z] at hd
      exact (mul_eq_zero.mp ((mul_eq_zero.mp hd).resolve_left hL₂_det)).resolve_left hκ
    have hleaf_eq : leafMatrix (s2ChartTensor A₃ B₃ C₃ s2SymCone) ![r, v₁ ^ 2, v₁ * v₂, v₂ ^ 2] =
        Lblk * leafMatrix T₂ ![r, z 0, z 1, z 2] := by
      rw [← hT3_eq]
      have harg : S₃ *ᵥ ![r, v₁ ^ 2, v₁ * v₂, v₂ ^ 2] = ![r, z 0, z 1, z 2] := by
        ext i; fin_cases i
        · simp [S₃, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
        · simp [S₃, z, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]
        · simp [S₃, z, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]
        · simp [S₃, z, coneVec, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]
      have hlin (u : V4) : leafMatrix (fun k => leafMatrix T₃ (S₃ *ᵥ Pi.single k 1)) u =
          Lblk * leafMatrix T₂ (S₃ *ᵥ u) := by
        have hu : u = ∑ k : Fin 4, u k • Pi.single k 1 := by ext i; simp [Finset.sum_apply, Pi.single_apply]
        conv_rhs => rw [hu]
        simp only [Matrix.mulVec_sum, Matrix.mulVec_smul, leafMatrix, T₃, Finset.sum_apply,
          Pi.smul_apply, smul_eq_mul, Finset.sum_smul, Finset.smul_sum, mul_smul,
          Matrix.mul_sum, Matrix.mul_smul, Matrix.mul_one]
        rw [Finset.sum_comm]
      rw [hlin, harg]
    rw [hleaf_eq, Matrix.det_mul, hT2_det, hdet_zero]; ring

/-- Compatibility wrapper for the geometric transport interface. -/
public theorem masterLeafRTransport_radicalSlice
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (v : Fin 4 → ℝ)
    (hdet : MasterPositiveFactorization T Q H)
    (hQ : Q.IsSymm) (h210 : IsSignature210 Q)
    (hH : H.IsSymm) (hpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (_hr : 2 ≤ H.rank)
    (hv : v ≠ 0) (hQv : Q *ᵥ v = 0) (hrv : (leafMatrix T v).rank = 2) :
    MasterVertexReduction T :=
  masterVertexReduction_of_hasRankLe T
    (radicalSlice_hasRankLe_eight T Q H v hdet hQ h210 hH hpsd _hr hv hQv hrv)

end Maxrank444.Real
