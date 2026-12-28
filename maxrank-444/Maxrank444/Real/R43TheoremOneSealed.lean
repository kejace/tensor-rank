module

public import Maxrank444.Real.LeafC21AndC26Closure
import Maxrank444.Real.MaxRankReal443Theorem
import Maxrank444.Real.FullModeInvariantPlaneSealedFinal
import Maxrank444.Real.ConeRowAndQuadricToolsRank8
import Maxrank444.Real.S3SplitCoreRank8Theorem
import Maxrank444.Real.QZeroMonoidRank8
import Maxrank444.Real.RealPencilRank5Complete
import Mathlib.LinearAlgebra.Center
import Mathlib.LinearAlgebra.CrossProduct
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Tactic

/-!
# R43 Lemma 1.1 & Theorem 1 and Unconditional Leaf C Closure

Formalization of audited R43 §2 (`r43_theorem_one_hasRankLe_eight`):
if `T : Tensor3 ℝ 4 4 4` has a rank-2 slice `P ∈ span(range T)` and a nonzero vector `k`
with `P *ᵥ k = 0` and `∀ X ∈ span(range T), X *ᵥ k ∈ range P`, then `HasRankLe T 8`.

As an immediate corollary (`leafC21_all_hasRankLe_eight`), combining with
`leafC21_transpose_r43_hypothesis` closes every C2.1 tensor unconditionally
(regardless of `rank(d, e)` or the cone syzygy).
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real

open Matrix Filter Set
open scoped BigOperators Topology

set_option autoImplicit false
set_option maxRecDepth 4096
set_option maxHeartbeats 400000

private abbrev M2 := Matrix (Fin 2) (Fin 2) ℝ
private abbrev M3 := Matrix (Fin 3) (Fin 3) ℝ
private abbrev M4 := Matrix (Fin 4) (Fin 4) ℝ
private abbrev V3 := Fin 3 → ℝ
private abbrev V4 := Fin 4 → ℝ

/-! ### 1. General Rank, Spectral, Perturbation, and Transport Helpers -/

private lemma sum_sq_pos {a b : ℝ} (h : a ≠ 0 ∨ b ≠ 0) : 0 < a ^ 2 + b ^ 2 := by
  rcases h with ha | hb
  · linarith [sq_pos_of_ne_zero ha, sq_nonneg b]
  · linarith [sq_nonneg a, sq_pos_of_ne_zero hb]

private theorem hasRankLe_eight_of_dependent (T : Tensor3 ℝ 4 4 4)
    (hdep : ¬ LinearIndependent ℝ T) : HasRankLe T 8 := by
  classical
  rw [Fintype.linearIndependent_iff] at hdep
  push Not at hdep
  obtain ⟨c, hsum, k₀, hk₀⟩ := hdep
  let U : Tensor3 ℝ 4 4 3 := fun j => T (k₀.succAbove j)
  let R : Matrix (Fin 4) (Fin 3) ℝ := fun i j =>
    if i = k₀ then -(c (k₀.succAbove j) / c k₀)
    else if k₀.succAbove j = i then 1 else 0
  have hT : T = fun i => ∑ j : Fin 3, R i j • U j := by
    funext i
    by_cases hi : i = k₀
    · rw [hi]
      have hsplit := Fin.sum_univ_succAbove (fun k : Fin 4 => c k • T k) k₀
      rw [hsum] at hsplit
      have heq : c k₀ • T k₀ = -(∑ j : Fin 3, c (k₀.succAbove j) • T (k₀.succAbove j)) :=
        eq_neg_of_add_eq_zero_left hsplit.symm
      have hinv := congrArg ((c k₀)⁻¹ • ·) heq
      rw [smul_smul, inv_mul_cancel₀ hk₀, one_smul, smul_neg, Finset.smul_sum] at hinv
      rw [hinv, ← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp only [R, U, ↓reduceIte, smul_smul, neg_smul, div_eq_inv_mul]
    · obtain ⟨j₀, rfl⟩ := Fin.exists_succAbove_eq hi
      simp only [R, U, hi, ↓reduceIte, Fin.succAbove_right_injective.eq_iff, ite_smul, one_smul,
        zero_smul, Finset.sum_ite_eq', Finset.mem_univ]
  rw [hT]
  exact hasRankLe_mono (hasRankLe_slice_map R (maxrank_real_443_eq_seven.1 U)) (by omega)

private theorem rank_le_one_of_two_ker3 (M : M3) (v₁ v₂ : V3)
    (hli : LinearIndependent ℝ ![v₁, v₂]) (h1 : M *ᵥ v₁ = 0) (h2 : M *ᵥ v₂ = 0) : M.rank ≤ 1 := by
  let f : (Fin 2 → ℝ) →ₗ[ℝ] LinearMap.ker M.mulVecLin :=
    { toFun := fun x => ⟨x 0 • v₁ + x 1 • v₂, by
        change M *ᵥ _ = 0; rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, h1, h2]; simp⟩
      map_add' := fun x y => by ext i; simp; ring
      map_smul' := fun a x => by ext i; simp; ring }
  have hf : Function.Injective f := by
    intro x y hxy
    have hsub : (x 0 - y 0) • v₁ + (x 1 - y 1) • v₂ = 0 := by
      ext i; have := congrFun (congrArg Subtype.val hxy) i; simp [f] at this ⊢; linarith
    have hc := Fintype.linearIndependent_iff.mp hli ![x 0 - y 0, x 1 - y 1]
      (by simpa [Fin.sum_univ_two] using hsub)
    have h0 := hc 0; have h1 := hc 1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
    ext i; fin_cases i <;> dsimp <;> linarith
  have hker : 2 ≤ Module.finrank ℝ (LinearMap.ker M.mulVecLin) := by
    simpa using LinearMap.finrank_le_finrank_of_injective hf
  have hdim := M.mulVecLin.finrank_range_add_finrank_ker
  change M.rank + _ = _ at hdim
  simp only [Module.finrank_pi, Fintype.card_fin] at hdim; omega

private theorem real_pencil_rank_le_five_of_two_distinct_roots (A B : M4)
    (a₁ b₁ a₂ b₂ : ℝ) (hne : a₁ * b₂ - b₁ * a₂ ≠ 0)
    (h₁ : (a₁ • A + b₁ • B).det = 0) (h₂ : (a₂ • A + b₂ • B).det = 0) :
    HasRankLe (![A, B] : Tensor3 ℝ 4 4 2) 5 := by
  apply real_pencil_rank_le_five A B
  intro s t s' t' hG hst hExc
  obtain ⟨μ, lam, hsq, hlam⟩ := hExc
  have hlam_le : lam ≤ 0 := by rcases hlam with h | ⟨h, _⟩ <;> linarith
  let G := s • A + t • B; let M := s' • A + t' • B; let C := G⁻¹ * M
  change (C - μ • 1) * (C - μ • 1) = lam • 1 at hsq
  have hroot (a b : ℝ) (hab : a ≠ 0 ∨ b ≠ 0) (hdet : (a • A + b • B).det = 0) :
      (s * b - t * a) ≠ 0 ∧ (t' * a - s' * b) / (s * b - t * a) = -μ := by
    let Δ := s * t' - t * s'; let x := (t' * a - s' * b) / Δ; let y := (s * b - t * a) / Δ
    have hcomb : x • G + y • M = a • A + b • B := by
      ext i j; simp only [G, M, x, y, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
      field_simp [show Δ ≠ 0 from hst]; dsimp [Δ]; ring
    have hy : y ≠ 0 := by
      intro hy0
      have hx : x ≠ 0 := by
        intro hx0
        have h1 : t' * a - s' * b = 0 := by
          have := congrArg (· * Δ) hx0; dsimp [x] at this; rwa [div_mul_cancel₀ _ hst, zero_mul] at this
        have h2 : s * b - t * a = 0 := by
          have := congrArg (· * Δ) hy0; dsimp [y] at this; rwa [div_mul_cancel₀ _ hst, zero_mul] at this
        have ha0 : a = 0 := (mul_eq_zero.mp (show Δ * a = 0 by
          dsimp [Δ]; linear_combination s * h1 + s' * h2)).resolve_left hst
        have hb0 : b = 0 := (mul_eq_zero.mp (show Δ * b = 0 by
          dsimp [Δ]; linear_combination t * h1 + t' * h2)).resolve_left hst
        rcases hab with h | h <;> contradiction
      rw [hy0, zero_smul, add_zero] at hcomb
      rw [← hcomb, Matrix.det_smul] at hdet
      exact mul_ne_zero (pow_ne_zero 4 hx) (isUnit_iff_ne_zero.mp hG) hdet
    obtain ⟨v, hv, hMv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr (hcomb.symm ▸ hdet)
    have hCv : C *ᵥ v = (-(x / y)) • v := by
      have h1 : G⁻¹ *ᵥ ((x • G + y • M) *ᵥ v) = 0 := by rw [hMv, Matrix.mulVec_zero]
      rw [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.mulVec_add,
        Matrix.mulVec_smul, Matrix.mulVec_smul, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec,
        Matrix.nonsing_inv_mul G hG, Matrix.one_mulVec] at h1
      have h2 : y • (C *ᵥ v) = (-x) • v := by
        ext i; have := congrFun h1 i; simp only [C, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
          Pi.zero_apply, neg_mul] at this ⊢; linarith
      have h3 := congrArg (y⁻¹ • ·) h2
      rw [smul_smul, inv_mul_cancel₀ hy, one_smul, smul_smul] at h3
      convert h3 using 2; ring
    have heig : (-(x / y) - μ) ^ 2 • v = lam • v := by
      have h1 := congrArg (fun X : M4 => X *ᵥ v) hsq
      simp only [← Matrix.mulVec_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec,
        Matrix.one_mulVec, hCv] at h1
      rw [← sub_smul, Matrix.mulVec_smul, hCv, smul_smul, smul_smul, ← sub_smul] at h1
      convert h1 using 2; ring
    have hval : (-(x / y) - μ) ^ 2 = lam := smul_left_injective ℝ hv heig
    have hzero : -(x / y) - μ = 0 := by nlinarith [sq_nonneg (-(x / y) - μ)]
    have hsb : s * b - t * a ≠ 0 := fun h0 => hy (by simp [y, h0])
    have : x / y = (t' * a - s' * b) / (s * b - t * a) := by
      dsimp [x, y]; exact div_div_div_cancel_right₀ hst _ _
    exact ⟨hsb, by linarith⟩
  have hab1 : a₁ ≠ 0 ∨ b₁ ≠ 0 := by by_contra h; push Not at h; exact hne (by simp [h.1, h.2])
  have hab2 : a₂ ≠ 0 ∨ b₂ ≠ 0 := by by_contra h; push Not at h; exact hne (by simp [h.1, h.2])
  obtain ⟨hd1, he1⟩ := hroot a₁ b₁ hab1 h₁
  obtain ⟨hd2, he2⟩ := hroot a₂ b₂ hab2 h₂
  have heq := (div_eq_div_iff hd1 hd2).mp (he1.trans he2.symm)
  exact mul_ne_zero hst hne (show (s * t' - t * s') * (a₁ * b₂ - b₁ * a₂) = 0 by linear_combination heq)

private theorem eventually_root_near_simple
    (f : ℝ → ℝ → ℝ) (hf : ∀ H, Continuous (f H))
    (g k : ℝ → ℝ) (r : ℝ) (hk : ContinuousAt k r) (hkr : k r ≠ 0)
    (hg : ∀ z, g z = (z - r) * k z)
    (hl : ∀ z, Tendsto (fun H => f H z) atTop (𝓝 (g z)))
    {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ H in atTop, ∃ z, |z - r| < δ ∧ f H z = 0 := by
  have hp : ∀ᶠ z in 𝓝 r, 0 < k z * k r :=
    (hk.tendsto.mul_const (k r)).eventually (isOpen_Ioi.mem_nhds (mul_self_pos.mpr hkr))
  obtain ⟨η, hη, hηk⟩ := Metric.eventually_nhds_iff.mp hp
  let e := min δ η / 2
  have he : 0 < e := by dsimp [e]; positivity
  have heδ : e < δ := by dsimp [e]; linarith [min_le_left δ η]
  have heη : e < η := by dsimp [e]; linarith [min_le_right δ η]
  have hL : 0 < k (r - e) * k r := hηk (by simpa [Real.dist_eq, abs_of_pos he] using heη)
  have hR : 0 < k (r + e) * k r := hηk (by simpa [Real.dist_eq, abs_of_pos he] using heη)
  have hLR : 0 < k (r - e) * k (r + e) := by
    rcases lt_or_gt_of_ne hkr with h | h
    · exact mul_pos_of_neg_of_neg (by nlinarith) (by nlinarith)
    · exact mul_pos (by nlinarith) (by nlinarith)
  have hs : g (r - e) * g (r + e) < 0 := by
    rw [hg, hg]
    have hid : (r - e - r) * k (r - e) * ((r + e - r) * k (r + e)) =
        -(e ^ 2 * (k (r - e) * k (r + e))) := by ring
    rw [hid]; exact neg_neg_of_pos (mul_pos (sq_pos_of_pos he) hLR)
  filter_upwards [exists_root_of_tendsto_sign_change f hf
    (show r - e < r + e by linarith) (hl _) (hl _) hs] with H ⟨z, hz, hzero⟩
  exact ⟨z, abs_lt.mpr ⟨by linarith [hz.1], by linarith [hz.2]⟩, hzero⟩

private theorem eventually_two_roots_of_simple
    (f : ℝ → ℝ → ℝ) (hf : ∀ H, Continuous (f H))
    (g k₁ k₂ : ℝ → ℝ) (r₁ r₂ : ℝ) (hne : r₁ ≠ r₂)
    (hk₁ : ContinuousAt k₁ r₁) (hk₂ : ContinuousAt k₂ r₂)
    (hn₁ : k₁ r₁ ≠ 0) (hn₂ : k₂ r₂ ≠ 0)
    (hg₁ : ∀ z, g z = (z - r₁) * k₁ z) (hg₂ : ∀ z, g z = (z - r₂) * k₂ z)
    (hl : ∀ z, Tendsto (fun H => f H z) atTop (𝓝 (g z))) :
    ∀ᶠ H in atTop, ∃ t₁ t₂ : ℝ, t₁ ≠ t₂ ∧ f H t₁ = 0 ∧ f H t₂ = 0 := by
  let δ := |r₁ - r₂| / 3
  have hδ : 0 < δ := div_pos (abs_pos.mpr (sub_ne_zero.mpr hne)) (by norm_num)
  have h3 : 3 * δ = |r₁ - r₂| := by dsimp [δ]; ring
  filter_upwards [eventually_root_near_simple f hf g k₁ r₁ hk₁ hn₁ hg₁ hl hδ,
    eventually_root_near_simple f hf g k₂ r₂ hk₂ hn₂ hg₂ hl hδ] with H ⟨t₁, ht₁, hz₁⟩ ⟨t₂, ht₂, hz₂⟩
  refine ⟨t₁, t₂, fun heq => ?_, hz₁, hz₂⟩
  subst heq
  have htri : |r₁ - r₂| ≤ |t₁ - r₁| + |t₁ - r₂| := by
    simpa [abs_sub_comm] using abs_sub_le r₁ t₁ r₂
  linarith

private theorem eventually_four_roots_of_simple
    (f : ℝ → ℝ → ℝ) (hf : ∀ H, Continuous (f H))
    (g : ℝ → ℝ) (r : Fin 4 → ℝ) (hr : Function.Injective r)
    (k : Fin 4 → ℝ → ℝ) (hk : ∀ i, ContinuousAt (k i) (r i))
    (hn : ∀ i, k i (r i) ≠ 0) (hg : ∀ i z, g z = (z - r i) * k i z)
    (hl : ∀ z, Tendsto (fun H => f H z) atTop (𝓝 (g z))) :
    ∀ᶠ H in atTop, ∃ t : Fin 4 → ℝ, Function.Injective t ∧ ∀ i, f H (t i) = 0 := by
  let d01 := |r 0 - r 1|; let d02 := |r 0 - r 2|; let d03 := |r 0 - r 3|
  let d12 := |r 1 - r 2|; let d13 := |r 1 - r 3|; let d23 := |r 2 - r 3|
  let m := min (min d01 d02) (min (min d03 d12) (min d13 d23))
  let δ := m / 3
  have hpos (i j : Fin 4) (hij : i ≠ j) : 0 < |r i - r j| :=
    abs_pos.mpr (sub_ne_zero.mpr fun h => hij (hr h))
  have hδ : 0 < δ := by
    have := hpos 0 1 (by decide); have := hpos 0 2 (by decide); have := hpos 0 3 (by decide)
    have := hpos 1 2 (by decide); have := hpos 1 3 (by decide); have := hpos 2 3 (by decide)
    dsimp [δ, m, d01, d02, d03, d12, d13, d23]; positivity
  have hm_le (i j : Fin 4) (hij : i ≠ j) : m ≤ |r i - r j| := by
    have hL : m ≤ min d01 d02 := min_le_left _ _
    have hR : m ≤ min (min d03 d12) (min d13 d23) := min_le_right _ _
    have h01 : m ≤ d01 := hL.trans (min_le_left _ _)
    have h02 : m ≤ d02 := hL.trans (min_le_right _ _)
    have h03 : m ≤ d03 := (hR.trans (min_le_left _ _)).trans (min_le_left _ _)
    have h12 : m ≤ d12 := (hR.trans (min_le_left _ _)).trans (min_le_right _ _)
    have h13 : m ≤ d13 := (hR.trans (min_le_right _ _)).trans (min_le_left _ _)
    have h23 : m ≤ d23 := (hR.trans (min_le_right _ _)).trans (min_le_right _ _)
    fin_cases i <;> fin_cases j <;> simp_all [d01, d02, d03, d12, d13, d23] <;>
      rw [abs_sub_comm] <;> assumption
  have hper (i : Fin 4) := eventually_root_near_simple f hf g (k i) (r i) (hk i) (hn i) (hg i) hl hδ
  filter_upwards [Filter.eventually_all.mpr hper] with H hH
  choose t ht hz using hH
  refine ⟨t, fun i j hij => ?_, hz⟩
  by_contra hne
  have h1 := hm_le i j hne
  have htri : |r i - r j| ≤ |t i - r i| + |t j - r j| := by
    rw [hij]; simpa [abs_sub_comm] using abs_sub_le (r i) (t j) (r j)
  have h3 : 3 * δ = m := by dsimp [δ]; ring
  linarith [ht i, ht j]

private theorem injective_fin4_of_ne {a b c d : ℝ}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) : Function.Injective ![a, b, c, d] := by
  intro i j hij; fin_cases i <;> fin_cases j <;>
    first | rfl | exact absurd hij hab | exact absurd hij hac | exact absurd hij had
          | exact absurd hij hbc | exact absurd hij hbd | exact absurd hij hcd
          | exact absurd hij.symm hab | exact absurd hij.symm hac | exact absurd hij.symm had
          | exact absurd hij.symm hbc | exact absurd hij.symm hbd | exact absurd hij.symm hcd

private def lift3 (A : M3) : M4 := s3Bordered A 0 0 + diagonal ![0, 0, 0, 1]

private theorem lift3_mul (A C : M3) : lift3 A * lift3 C = lift3 (A * C) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [lift3, s3Bordered, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_three]

private theorem lift3_one : lift3 (1 : M3) = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [lift3, s3Bordered]

private theorem lift3_s3Bordered (L R B : M3) (u v : V3) :
    lift3 L * s3Bordered B u v * lift3 R = s3Bordered (L * B * R) (L *ᵥ u) (v ᵥ* R) := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [lift3, s3Bordered, Matrix.mul_apply, Matrix.mulVec, Matrix.vecMul,
      dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]

private theorem s3Bordered_add (A B : M3) (u₁ u₂ v₁ v₂ : V3) :
    s3Bordered A u₁ v₁ + s3Bordered B u₂ v₂ = s3Bordered (A + B) (u₁ + u₂) (v₁ + v₂) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [s3Bordered]

private theorem s3Bordered_smul (t : ℝ) (A : M3) (u v : V3) :
    t • s3Bordered A u v = s3Bordered (t • A) (t • u) (t • v) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [s3Bordered]

private theorem s3Bordered_vecMulVec_zero (a b : V3) :
    vecMulVec ![a 0, a 1, a 2, 0] ![b 0, b 1, b 2, 0] = s3Bordered (vecMulVec a b) 0 0 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [s3Bordered, vecMulVec]

private theorem s3Bordered_det (M : M3) (u v : V3) :
    (s3Bordered M u v).det =
      -(u 0 * (v 0 * (M 1 1 * M 2 2 - M 1 2 * M 2 1) - v 1 * (M 1 0 * M 2 2 - M 1 2 * M 2 0) +
               v 2 * (M 1 0 * M 2 1 - M 1 1 * M 2 0)) -
        u 1 * (v 0 * (M 0 1 * M 2 2 - M 0 2 * M 2 1) - v 1 * (M 0 0 * M 2 2 - M 0 2 * M 2 0) +
               v 2 * (M 0 0 * M 2 1 - M 0 1 * M 2 0)) +
        u 2 * (v 0 * (M 0 1 * M 1 2 - M 0 2 * M 1 1) - v 1 * (M 0 0 * M 1 2 - M 0 2 * M 1 0) +
               v 2 * (M 0 0 * M 1 1 - M 0 1 * M 1 0))) := by
  rw [Matrix.det_succ_row_zero]
  simp [Matrix.det_fin_three, s3Bordered, Fin.sum_univ_four, Fin.succAbove]
  ring

private theorem bordered_lift3 (B : Fin 2 → M3) (u v : Fin 2 → V3) (K₀ K₁ : M3)
    (L R : M3) (hL : L.det ≠ 0) (hR : R.det ≠ 0)
    (h : HasRankLe (![s3Bordered (L * B 0 * R) (L *ᵥ u 0) (v 0 ᵥ* R),
      s3Bordered (L * B 1 * R) (L *ᵥ u 1) (v 1 ᵥ* R),
      s3Bordered (L * K₀ * R) 0 0, s3Bordered (L * K₁ * R) 0 0] : Tensor3 ℝ 4 4 4) 8) :
    HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered K₀ 0 0, s3Bordered K₁ 0 0] : Tensor3 ℝ 4 4 4) 8 := by
  have h1 := hasRankLe_mul_right (lift3 R⁻¹) (hasRankLe_mul_left (lift3 L⁻¹) h)
  have hLL' : L⁻¹ * L = 1 := Matrix.nonsing_inv_mul L (isUnit_iff_ne_zero.mpr hL)
  have hRR' : R * R⁻¹ = 1 := Matrix.mul_nonsing_inv R (isUnit_iff_ne_zero.mpr hR)
  have hstep (B0 : M3) (u0 v0 : V3) :
      s3Bordered B0 u0 v0 = lift3 L⁻¹ * s3Bordered (L * B0 * R) (L *ᵥ u0) (v0 ᵥ* R) * lift3 R⁻¹ := by
    rw [lift3_s3Bordered]; congr 1
    · rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, hLL', Matrix.one_mul, Matrix.mul_assoc, hRR', Matrix.mul_one]
    · rw [Matrix.mulVec_mulVec, hLL', Matrix.one_mulVec]
    · rw [Matrix.vecMul_vecMul, hRR', Matrix.vecMul_one]
  convert h1 using 1
  funext k; fin_cases k
  · exact hstep (B 0) (u 0) (v 0)
  · exact hstep (B 1) (u 1) (v 1)
  · simpa [Matrix.mulVec_zero, Matrix.zero_vecMul] using hstep K₀ 0 0
  · simpa [Matrix.mulVec_zero, Matrix.zero_vecMul] using hstep K₁ 0 0

private theorem bordered_slice01 (B : Fin 2 → M3) (u v : Fin 2 → V3) (K₀ K₁ : M3)
    (P : M2) (hP : P.det ≠ 0)
    (h : HasRankLe (![s3Bordered (P 0 0 • B 0 + P 0 1 • B 1) (P 0 0 • u 0 + P 0 1 • u 1) (P 0 0 • v 0 + P 0 1 • v 1),
      s3Bordered (P 1 0 • B 0 + P 1 1 • B 1) (P 1 0 • u 0 + P 1 1 • u 1) (P 1 0 • v 0 + P 1 1 • v 1),
      s3Bordered K₀ 0 0, s3Bordered K₁ 0 0] : Tensor3 ℝ 4 4 4) 8) :
    HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered K₀ 0 0, s3Bordered K₁ 0 0] : Tensor3 ℝ 4 4 4) 8 := by
  let Q := P⁻¹
  have hQP : Q * P = 1 := Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)
  have h00 : Q 0 0 * P 0 0 + Q 0 1 * P 1 0 = 1 := by simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hQP 0) 0
  have h01 : Q 0 0 * P 0 1 + Q 0 1 * P 1 1 = 0 := by simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hQP 0) 1
  have h10 : Q 1 0 * P 0 0 + Q 1 1 * P 1 0 = 0 := by simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hQP 1) 0
  have h11 : Q 1 0 * P 0 1 + Q 1 1 * P 1 1 = 1 := by simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hQP 1) 1
  let R4 : M4 := !![Q 0 0, Q 0 1, 0, 0; Q 1 0, Q 1 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]
  have hlin (a b : ℝ) : s3Bordered (a • B 0 + b • B 1) (a • u 0 + b • u 1) (a • v 0 + b • v 1) =
      a • s3Bordered (B 0) (u 0) (v 0) + b • s3Bordered (B 1) (u 1) (v 1) := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [s3Bordered]
  rw [hlin, hlin] at h
  convert hasRankLe_slice_map R4 h using 1
  ext k i j
  fin_cases k <;> simp [R4, Fin.sum_univ_four]
  · linear_combination -(s3Bordered (B 0) (u 0) (v 0) i j) * h00 - (s3Bordered (B 1) (u 1) (v 1) i j) * h01
  · linear_combination -(s3Bordered (B 0) (u 0) (v 0) i j) * h10 - (s3Bordered (B 1) (u 1) (v 1) i j) * h11

private theorem bordered_slice23 (B : Fin 2 → M3) (u v : Fin 2 → V3) (K₀ K₁ : M3)
    (P : M2) (hP : P.det ≠ 0)
    (h : HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered (P 0 0 • K₀ + P 0 1 • K₁) 0 0, s3Bordered (P 1 0 • K₀ + P 1 1 • K₁) 0 0] : Tensor3 ℝ 4 4 4) 8) :
    HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered K₀ 0 0, s3Bordered K₁ 0 0] : Tensor3 ℝ 4 4 4) 8 := by
  let Q := P⁻¹
  have hQP : Q * P = 1 := Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)
  have h00 : Q 0 0 * P 0 0 + Q 0 1 * P 1 0 = 1 := by simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hQP 0) 0
  have h01 : Q 0 0 * P 0 1 + Q 0 1 * P 1 1 = 0 := by simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hQP 0) 1
  have h10 : Q 1 0 * P 0 0 + Q 1 1 * P 1 0 = 0 := by simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hQP 1) 0
  have h11 : Q 1 0 * P 0 1 + Q 1 1 * P 1 1 = 1 := by simpa [Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hQP 1) 1
  let R4 : M4 := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, Q 0 0, Q 0 1; 0, 0, Q 1 0, Q 1 1]
  have hlin (a b : ℝ) : s3Bordered (a • K₀ + b • K₁) 0 0 =
      a • s3Bordered K₀ 0 0 + b • s3Bordered K₁ 0 0 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [s3Bordered]
  rw [hlin, hlin] at h
  convert hasRankLe_slice_map R4 h using 1
  ext k i j
  fin_cases k <;> simp [R4, Fin.sum_univ_four]
  · linear_combination -(s3Bordered K₀ 0 0 i j) * h00 - (s3Bordered K₁ 0 0 i j) * h01
  · linear_combination -(s3Bordered K₀ 0 0 i j) * h10 - (s3Bordered K₁ 0 0 i j) * h11

private theorem linIndep_mulVec3 {u : Fin 2 → V3} (hu : LinearIndependent ℝ u)
    (L : M3) (hL : L.det ≠ 0) : LinearIndependent ℝ (fun k => L *ᵥ u k) :=
  hu.map' L.mulVecLin (LinearMap.ker_eq_bot.mpr (Matrix.mulVec_injective_of_det_ne_zero hL))

private theorem linIndep_vecMul3 {v : Fin 2 → V3} (hv : LinearIndependent ℝ v)
    (R : M3) (hR : R.det ≠ 0) : LinearIndependent ℝ (fun k => v k ᵥ* R) := by
  have hi : Function.Injective Rᵀ.mulVec :=
    Matrix.mulVec_injective_of_det_ne_zero (by simpa using hR)
  convert hv.map' Rᵀ.mulVecLin (LinearMap.ker_eq_bot.mpr hi) using 1
  funext k; exact (Matrix.mulVec_transpose R (v k)).symm

private theorem linIndep_comb2 {u : Fin 2 → V3} (hu : LinearIndependent ℝ u)
    (P : M2) (hP : P.det ≠ 0) :
    LinearIndependent ℝ ![P 0 0 • u 0 + P 0 1 • u 1, P 1 0 • u 0 + P 1 1 • u 1] := by
  rw [Fintype.linearIndependent_iff] at hu ⊢
  intro c hc
  have hcomb : ∑ k : Fin 2, (![c 0 * P 0 0 + c 1 * P 1 0, c 0 * P 0 1 + c 1 * P 1 1] k) • u k = 0 := by
    rw [Fin.sum_univ_two] at hc ⊢; convert hc using 1; ext i; simp; ring
  have h0 := hu _ hcomb 0; have h1 := hu _ hcomb 1
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
  have hdet : P 0 0 * P 1 1 - P 0 1 * P 1 0 ≠ 0 := by simpa [Matrix.det_fin_two] using hP
  have hc0 : c 0 = 0 := (mul_eq_zero.mp (show (P 0 0 * P 1 1 - P 0 1 * P 1 0) * c 0 = 0 by
    linear_combination P 1 1 * h0 - P 1 0 * h1)).resolve_left hdet
  have hc1 : c 1 = 0 := (mul_eq_zero.mp (show (P 0 0 * P 1 1 - P 0 1 * P 1 0) * c 1 = 0 by
    linear_combination P 0 0 * h1 - P 0 1 * h0)).resolve_left hdet
  intro i; fin_cases i <;> assumption

private theorem linIndep_fin2_det {u : Fin 2 → V3} (hu : LinearIndependent ℝ u)
    (h2 : u 0 2 = 0 ∧ u 1 2 = 0) :
    (!![u 0 0, u 0 1; u 1 0, u 1 1] : M2).det ≠ 0 := by
  intro hd
  simp only [Matrix.det_fin_two, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one] at hd
  rw [Fintype.linearIndependent_iff] at hu
  by_cases h00 : u 0 0 = 0 ∧ u 1 0 = 0
  · have hrel : ∑ k : Fin 2, (![u 1 1, -u 0 1] : Fin 2 → ℝ) k • u k = 0 := by
      ext i; fin_cases i
      · simp [Fin.sum_univ_two, h00.1, h00.2]
      · simp [Fin.sum_univ_two]; ring
      · simp [Fin.sum_univ_two, h2.1, h2.2]
    have c1 := hu _ hrel 1; simp at c1
    have h0 := hu ![1, 0] (by ext i; fin_cases i <;> simp [Fin.sum_univ_two, h00.1, c1, h2.1]) 0
    simp at h0
  · have hrel : ∑ k : Fin 2, (![u 1 0, -u 0 0] : Fin 2 → ℝ) k • u k = 0 := by
      ext i; fin_cases i
      · simp [Fin.sum_univ_two]; ring
      · simp [Fin.sum_univ_two]; linear_combination -hd
      · simp [Fin.sum_univ_two, h2.1, h2.2]
    have c0 := hu _ hrel 0; have c1 := hu _ hrel 1
    simp at c0 c1
    exact h00 ⟨c1, c0⟩

private theorem exists_two_nonroots_prod (a₀ a₁ b₀ b₁ : ℝ) (ha : a₀ ≠ 0) (hb : b₀ ≠ 0) :
    ∃ r₁ r₂ : ℝ, r₁ ≠ r₂ ∧ (a₀ + r₁ * a₁) * (b₀ + r₁ * b₁) ≠ 0 ∧ (a₀ + r₂ * a₁) * (b₀ + r₂ * b₁) ≠ 0 := by
  let Pq : Polynomial ℝ := (Polynomial.C a₀ + Polynomial.C a₁ * Polynomial.X) *
    (Polynomial.C b₀ + Polynomial.C b₁ * Polynomial.X)
  have hPq : Pq ≠ 0 := by
    intro hz; have := congrArg (Polynomial.eval 0) hz
    simp only [Pq, Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_C,
      Polynomial.eval_X, mul_zero, add_zero, Polynomial.eval_zero] at this
    exact mul_ne_zero ha hb this
  obtain ⟨r₁, ⟨_, hr₁⟩⟩ := (Set.infinite_univ.sdiff (Polynomial.finite_setOfPred_isRoot hPq)).nonempty
  obtain ⟨r₂, ⟨⟨_, hr₂⟩, hne⟩⟩ := ((Set.infinite_univ.sdiff (Polynomial.finite_setOfPred_isRoot hPq)).sdiff
    (Set.finite_singleton r₁)).nonempty
  have hev (r : ℝ) : Pq.eval r = (a₀ + r * a₁) * (b₀ + r * b₁) := by
    simp only [Pq, Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_C, Polynomial.eval_X]; ring
  refine ⟨r₁, r₂, fun h => hne (by simp [h]), ?_, ?_⟩
  · rw [← hev]; exact hr₁
  · rw [← hev]; exact hr₂

/-! ### 2. Regular `3 × 3` Core Closure (`4 + 4 = 8`) -/

private theorem basis_conj_diag_rankOne (C K D S : M3) (b : Module.Basis (Fin 3) ℝ V3)
    (d u v : V3) (hK : LinearMap.toMatrix b b C.toLin' = K)
    (hS : S.det ≠ 0) (hDS : D * S = S * diagonal d) (hKD : K = D + vecMulVec u v) :
    ∃ (P : M3) (d' x y : V3), P.det ≠ 0 ∧ P⁻¹ * C * P = diagonal d' + vecMulVec x y := by
  let e₀ := Pi.basisFun ℝ (Fin 3)
  let Q := e₀.toMatrix b
  have hQ : Q.det ≠ 0 := Matrix.det_ne_zero_of_right_inverse (e₀.toMatrix_mul_toMatrix_flip b)
  have hQinv : Q⁻¹ = b.toMatrix e₀ := Matrix.inv_eq_right_inv (e₀.toMatrix_mul_toMatrix_flip b)
  have hCeq : Q⁻¹ * C * Q = K := by
    rw [hQinv, ← hK]
    have hrec : C = e₀.toMatrix b * LinearMap.toMatrix b b C.toLin' * b.toMatrix e₀ := by
      rw [basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix]
      simp [e₀, LinearMap.toMatrix_eq_toMatrix']
    conv_lhs => rw [hrec]
    simp only [← Matrix.mul_assoc, b.toMatrix_mul_toMatrix_flip e₀, Matrix.one_mul]
    rw [Matrix.mul_assoc, b.toMatrix_mul_toMatrix_flip e₀, Matrix.mul_one]
  refine ⟨Q * S, d, S⁻¹ *ᵥ u, v ᵥ* S, by rw [Matrix.det_mul]; exact mul_ne_zero hQ hS, ?_⟩
  rw [Matrix.mul_inv_rev]
  calc S⁻¹ * Q⁻¹ * C * (Q * S) = S⁻¹ * (Q⁻¹ * C * Q) * S := by noncomm_ring
    _ = S⁻¹ * (D * S) + S⁻¹ * vecMulVec u v * S := by
        rw [hCeq, hKD, Matrix.mul_add, Matrix.add_mul, Matrix.mul_assoc]
    _ = diagonal d + vecMulVec (S⁻¹ *ᵥ u) (v ᵥ* S) := by
        rw [hDS, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul S (isUnit_iff_ne_zero.mpr hS),
          Matrix.one_mul, Matrix.mul_vecMulVec, Matrix.vecMulVec_mul]

private theorem exists_real_diag_plus_rankOne_3x3 (C : M3) :
    ∃ (P : M3) (d x y : V3), P.det ≠ 0 ∧ P⁻¹ * C * P = diagonal d + vecMulVec x y := by
  classical
  by_cases h₃ : ∃ w : V3, LinearIndependent ℝ ![w, C *ᵥ w, C *ᵥ (C *ᵥ w)]
  · obtain ⟨w, hw⟩ := h₃
    let b := basisOfPiSpaceOfLinearIndependent hw
    let a := b.repr (C *ᵥ b 2)
    refine basis_conj_diag_rankOne C !![0, 0, a 0; 1, 0, a 1; 0, 1, a 2]
      !![0, 0, 0; 1, 0, -2; 0, 1, 3] !![2, 0, 0; -3, -2, -1; 1, 1, 1] b
      ![0, 1, 2] ![a 0, a 1 + 2, a 2 - 3] ![0, 0, 1] ?_
      (by norm_num [Matrix.det_fin_three]) ?_ ?_
    · have hb₀ : C.toLin' (b 0) = b 1 := by simp [b, Matrix.toLin'_apply]
      have hb₁ : C.toLin' (b 1) = b 2 := by simp [b, Matrix.toLin'_apply]
      ext i j; fin_cases j <;> fin_cases i <;>
        simp [a, LinearMap.toMatrix_apply, hb₀, hb₁, Matrix.toLin'_apply]
    · ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_three]
    · ext i j; fin_cases i <;> fin_cases j <;> simp [vecMulVec]
  push Not at h₃
  by_cases h₂ : ∃ w : V3, LinearIndependent ℝ ![w, C *ᵥ w]
  · obtain ⟨w, hw⟩ := h₂
    have hdep : C *ᵥ (C *ᵥ w) ∈ Submodule.span ℝ (Set.range ![w, C *ᵥ w]) := by
      by_contra hn; apply h₃ w; convert hw.finSnoc hn using 1; ext i; fin_cases i <;> rfl
    obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hdep
    obtain ⟨z, hz⟩ := exists_linearIndependent_snoc_of_lt_finrank hw (by simp)
    have hz' : LinearIndependent ℝ ![w, C *ᵥ w, z] := by convert hz using 1; ext i; fin_cases i <;> rfl
    let b := basisOfPiSpaceOfLinearIndependent hz'
    let c := b.repr (C *ᵥ b 2); let α := c 2
    let b₀ := -(α + 1) * (α + 2); let b₁ := 2 * α + 3
    let y₁ := (c 0 + α * c 1) / 2; let y₀ := (α - b₁) * y₁ - c 1
    refine basis_conj_diag_rankOne C !![0, a 0, c 0; 1, a 1, c 1; 0, 0, α]
      !![0, b₀, c 0; 1, b₁, c 1; 0, 0, α] !![α + 1 - b₁, α + 2 - b₁, y₀; 1, 1, y₁; 0, 0, 1] b
      ![α + 1, α + 2, α] ![a 0 - b₀, a 1 - b₁, 0] ![0, 1, 0] ?_ ?_ ?_ ?_
    · have hb₀ : C.toLin' (b 0) = b 1 := by simp [b, Matrix.toLin'_apply]
      have hb₁ : C.toLin' (b 1) = a 0 • b 0 + a 1 • b 1 := by
        simpa [b, Matrix.toLin'_apply, Fin.sum_univ_two] using ha.symm
      ext i j; fin_cases j <;> fin_cases i <;>
        simp [c, α, LinearMap.toMatrix_apply, hb₀, hb₁, Matrix.toLin'_apply]
    · have : (!![α + 1 - b₁, α + 2 - b₁, y₀; 1, 1, y₁; 0, 0, 1] : M3).det = -1 := by
        simp [Matrix.det_fin_three]; ring
      rw [this]; norm_num
    · ext i j; fin_cases i <;> fin_cases j <;>
        simp [b₀, b₁, y₀, y₁, Matrix.mul_apply, Fin.sum_univ_three] <;> ring
    · ext i j; fin_cases i <;> fin_cases j <;> simp [vecMulVec]
  push Not at h₂
  obtain ⟨μ, hμ⟩ := LinearMap.exists_eq_smul_id_of_forall_notLinearIndependent (f := C.toLin') h₂
  have hC : C = μ • 1 := Matrix.toLin'.injective (by simpa [Module.End.one_eq_id] using hμ)
  exact ⟨1, fun _ => μ, 0, 0, by simp, by simp [hC, Matrix.smul_one_eq_diagonal]⟩

private theorem hasRankLe_perm_2013 (N : Tensor3 ℝ 4 4 4) (r : ℕ)
    (h : HasRankLe (![N 2, N 0, N 1, N 3] : Tensor3 ℝ 4 4 4) r) : HasRankLe N r := by
  convert hasRankLe_slice_map (!![0, 1, 0, 0; 0, 0, 1, 0; 1, 0, 0, 0; 0, 0, 0, 1] : M4) h using 1
  ext k i j; fin_cases k <;> simp [Fin.sum_univ_four]

private theorem hasRankLe_swap2 (X Y : M4) (r : ℕ)
    (h : HasRankLe (![Y, X] : Tensor3 ℝ 4 4 2) r) : HasRankLe (![X, Y] : Tensor3 ℝ 4 4 2) r := by
  convert hasRankLe_slice_map (!![0, 1; 1, 0] : M2) h using 1
  ext j a b; fin_cases j <;> simp [Fin.sum_univ_two]

private theorem bordered_regular_core_hasRankLe_eight
    (B : Fin 2 → M3) (u v : Fin 2 → V3) (K₀ K₁ : M3)
    (hu : LinearIndependent ℝ u) (hv : LinearIndependent ℝ v)
    (hreg : ∃ s t : ℝ, (s • K₀ + t • K₁).det ≠ 0) :
    HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered K₀ 0 0, s3Bordered K₁ 0 0] : Tensor3 ℝ 4 4 4) 8 := by
  obtain ⟨s, t, hst⟩ := hreg
  have hst_ne : s ≠ 0 ∨ t ≠ 0 := by by_contra h; push Not at h; exact hst (by simp [h.1, h.2])
  let P2 : M2 := !![s, t; -t, s]
  have hP2 : P2.det ≠ 0 := by
    rw [Matrix.det_fin_two]; simp only [P2, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
    linarith [sum_sq_pos hst_ne]
  apply bordered_slice23 B u v K₀ K₁ P2 hP2
  let K₀' := P2 0 0 • K₀ + P2 0 1 • K₁; let K₁' := P2 1 0 • K₀ + P2 1 1 • K₁
  have hK₀' : K₀'.det ≠ 0 := by simpa [K₀', P2] using hst
  obtain ⟨P, d, x, y, hP, hCP⟩ := exists_real_diag_plus_rankOne_3x3 (K₀'⁻¹ * K₁')
  have hL : (P⁻¹ * K₀'⁻¹).det ≠ 0 := by
    rw [Matrix.det_mul, Matrix.det_nonsing_inv, Matrix.det_nonsing_inv]
    exact mul_ne_zero (isUnit_iff_ne_zero.mp (isUnit_iff_ne_zero.mpr hP).ringInverse)
      (isUnit_iff_ne_zero.mp (isUnit_iff_ne_zero.mpr hK₀').ringInverse)
  apply bordered_lift3 B u v K₀' K₁' (P⁻¹ * K₀'⁻¹) P hL hP
  let B' : Fin 2 → M3 := fun k => (P⁻¹ * K₀'⁻¹) * B k * P
  let u' : Fin 2 → V3 := fun k => (P⁻¹ * K₀'⁻¹) *ᵥ u k
  let v' : Fin 2 → V3 := fun k => v k ᵥ* P
  obtain ⟨c, hc, hp⟩ := s3_bordered_pencil_rank_le_four B' u' v'
    (linIndep_mulVec3 hu _ hL) (linIndep_vecMul3 hv _ hP)
  let N' : Tensor3 ℝ 4 4 4 := ![s3Bordered (B' 0) (u' 0) (v' 0), s3Bordered (B' 1) (u' 1) (v' 1),
    s3Bordered (P⁻¹ * K₀'⁻¹ * K₀' * P) 0 0, s3Bordered (P⁻¹ * K₀'⁻¹ * K₁' * P) 0 0]
  change HasRankLe N' 8
  apply hasRankLe_perm_2013 N' 8
  apply s3_normalized_hasRankLe_eight_of_completion ![N' 2, N' 0, N' 1, N' 3] d
    (fun i => c 0 i.castSucc) (fun i => c 1 i.castSucc) ![x 0, x 1, x 2, 0] ![y 0, y 1, y 2, 0]
  · have h1 : P⁻¹ * K₀'⁻¹ * K₀' * P = 1 := by
      rw [Matrix.mul_assoc P⁻¹ K₀'⁻¹ K₀', Matrix.nonsing_inv_mul K₀' (isUnit_iff_ne_zero.mpr hK₀'),
        Matrix.mul_one, Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)]
    change s3Bordered (P⁻¹ * K₀'⁻¹ * K₀' * P) 0 0 = diagonal ![1, 1, 1, 0]
    rw [h1]; ext i j; fin_cases i <;> fin_cases j <;> simp [s3Bordered]
  · have h1 : P⁻¹ * K₀'⁻¹ * K₁' * P = diagonal d + vecMulVec x y := by simpa [Matrix.mul_assoc] using hCP
    change s3Bordered (P⁻¹ * K₀'⁻¹ * K₁' * P) 0 0 = _
    rw [h1]; ext i j; fin_cases i <;> fin_cases j <;> simp [s3Bordered, vecMulVec]
  · have hdiag (k : Fin 2) :
        diagonal ![(fun i : Fin 3 => c k i.castSucc) 0, (fun i : Fin 3 => c k i.castSucc) 1,
          (fun i : Fin 3 => c k i.castSucc) 2, 0] = diagonal (c k) := by
      congr 1; ext i; fin_cases i <;> simp [hc k]
    convert hp using 1
    funext k; fin_cases k
    · change N' 0 + Matrix.diagonal _ = s3Bordered (B' 0) (u' 0) (v' 0) + Matrix.diagonal (c 0)
      rw [hdiag 0]; rfl
    · change N' 1 + Matrix.diagonal _ = s3Bordered (B' 1) (u' 1) (v' 1) + Matrix.diagonal (c 1)
      rw [hdiag 1]; rfl

/-! ### 3. Singular Core Case 3a: `L₀ ⊕ L₀ᵀ ⊕ 2×2 complex` (`3 + 5 = 8`) -/

private def complexCore0 : M3 := !![1, 0, 0; 0, 1, 0; 0, 0, 0]
private def complexCore1 : M3 := !![0, -1, 0; 1, 0, 0; 0, 0, 0]
private def complexBlock (x y z : ℝ) : M3 := !![x, -y, 0; y, z, 0; 0, 0, 0]
private def complexGenL : Fin 3 → BorderVector4 := ![![1, 0, 0, 0], ![0, 1, 0, 0], ![1, 1, 0, 0]]
private def complexGenR : Fin 3 → BorderVector4 := ![![1, 0, 0, 0], ![0, 1, 0, 0], ![1, -1, 0, 0]]

private theorem complexBlock_mem_span (x y z : ℝ) :
    s3Bordered (complexBlock x y z) 0 0 ∈
      Submodule.span ℝ (Set.range (fun j : Fin 3 => vecMulVec (complexGenL j) (complexGenR j))) := by
  let S := Submodule.span ℝ (Set.range (fun j : Fin 3 => vecMulVec (complexGenL j) (complexGenR j)))
  have hm (j : Fin 3) : vecMulVec (complexGenL j) (complexGenR j) ∈ S := Submodule.subset_span ⟨j, rfl⟩
  convert S.add_mem (S.add_mem (S.smul_mem (x - y) (hm 0)) (S.smul_mem (z + y) (hm 1)))
    (S.smul_mem y (hm 2)) using 1
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [s3Bordered, complexBlock, complexGenL, complexGenR, vecMulVec]

private theorem complexCore_mem_span :
    s3Bordered complexCore0 0 0 ∈
      Submodule.span ℝ (Set.range (fun j : Fin 3 => vecMulVec (complexGenL j) (complexGenR j))) ∧
    s3Bordered complexCore1 0 0 ∈
      Submodule.span ℝ (Set.range (fun j : Fin 3 => vecMulVec (complexGenL j) (complexGenR j))) :=
  ⟨by simpa [complexBlock, complexCore0] using complexBlock_mem_span 1 0 1,
   by simpa [complexBlock, complexCore1] using complexBlock_mem_span 0 1 0⟩

private theorem complex_case_u2v2_nonzero
    (B : Fin 2 → M3) (u v : Fin 2 → V3)
    (hu2 : u 0 2 ≠ 0 ∨ u 1 2 ≠ 0) (hv2 : v 0 2 ≠ 0 ∨ v 1 2 ≠ 0) :
    HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered complexCore0 0 0, s3Bordered complexCore1 0 0] : Tensor3 ℝ 4 4 4) 8 := by
  obtain ⟨a₀, b₀, hu0, hv0⟩ : ∃ a₀ b₀ : ℝ,
      a₀ * u 0 2 + b₀ * u 1 2 ≠ 0 ∧ a₀ * v 0 2 + b₀ * v 1 2 ≠ 0 := by
    by_cases h1 : u 0 2 ≠ 0 ∧ v 0 2 ≠ 0; · exact ⟨1, 0, by simp [h1.1], by simp [h1.2]⟩
    by_cases h2 : u 1 2 ≠ 0 ∧ v 1 2 ≠ 0; · exact ⟨0, 1, by simp [h2.1], by simp [h2.2]⟩
    by_cases h3 : u 0 2 + u 1 2 ≠ 0 ∧ v 0 2 + v 1 2 ≠ 0
    · exact ⟨1, 1, by simpa using h3.1, by simpa using h3.2⟩
    refine ⟨1, 2, ?_, ?_⟩ <;> rcases hu2 with hu | hu <;> rcases hv2 with hv | hv <;> simp_all
  have hab : a₀ ≠ 0 ∨ b₀ ≠ 0 := by by_contra h; push Not at h; exact hu0 (by simp [h.1, h.2])
  let P2 : M2 := !![a₀, b₀; -b₀, a₀]
  have hP2 : P2.det ≠ 0 := by
    rw [Matrix.det_fin_two]; simp only [P2, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
    linarith [sum_sq_pos hab]
  apply bordered_slice01 B u v complexCore0 complexCore1 P2 hP2
  let B' : Fin 2 → M3 := ![P2 0 0 • B 0 + P2 0 1 • B 1, P2 1 0 • B 0 + P2 1 1 • B 1]
  let u' : Fin 2 → V3 := ![P2 0 0 • u 0 + P2 0 1 • u 1, P2 1 0 • u 0 + P2 1 1 • u 1]
  let v' : Fin 2 → V3 := ![P2 0 0 • v 0 + P2 0 1 • v 1, P2 1 0 • v 0 + P2 1 1 • v 1]
  change HasRankLe ![s3Bordered (B' 0) (u' 0) (v' 0), s3Bordered (B' 1) (u' 1) (v' 1),
    s3Bordered complexCore0 0 0, s3Bordered complexCore1 0 0] 8
  obtain ⟨r₁, r₂, hrne, hqr₁, hqr₂⟩ := exists_two_nonroots_prod (u' 0 2) (u' 1 2) (v' 0 2) (v' 1 2)
    (by simpa [u', P2] using hu0) (by simpa [v', P2] using hv0)
  let q (t : ℝ) := (u' 0 2 + t * u' 1 2) * (v' 0 2 + t * v' 1 2)
  let F₀ (H : ℝ) := s3Bordered (complexBlock (-H * r₁) 0 (-H * r₂)) 0 0
  let F₁ (H : ℝ) := s3Bordered (complexBlock H 0 H) 0 0
  let p (H t : ℝ) := ((s3Bordered (B' 0) (u' 0) (v' 0) + F₀ H) +
    t • (s3Bordered (B' 1) (u' 1) (v' 1) + F₁ H)).det
  let f (H t : ℝ) := H⁻¹ ^ 2 * p H t
  have hlim (t : ℝ) : Tendsto (fun H => f H t) atTop (𝓝 (-q t * (t - r₁) * (t - r₂))) := by
    have hid (H : ℝ) : (s3Bordered (B' 0) (u' 0) (v' 0) + F₀ H) +
        t • (s3Bordered (B' 1) (u' 1) (v' 1) + F₁ H) =
        s3Bordered ((B' 0 + t • B' 1) + H • diagonal ![t - r₁, t - r₂, 0])
          (u' 0 + t • u' 1) (v' 0 + t • v' 1) := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [F₀, F₁, s3Bordered, complexBlock] <;> ring
    have hlim0 := s3_bordered_determinant_global_limit (B' 0 + t • B' 1)
      (u' 0 + t • u' 1) (v' 0 + t • v' 1) ![t - r₁, t - r₂, 0]
    have hval : -((u' 0 + t • u' 1) 0 * (v' 0 + t • v' 1) 0 * (t - r₂) * 0 +
        (u' 0 + t • u' 1) 1 * (v' 0 + t • v' 1) 1 * (t - r₁) * 0 +
        (u' 0 + t • u' 1) 2 * (v' 0 + t • v' 1) 2 * (t - r₁) * (t - r₂)) =
        -q t * (t - r₁) * (t - r₂) := by
      dsimp only [q, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    have hfun : (fun H : ℝ => f H t) = (fun H : ℝ =>
        H⁻¹ ^ 2 * (s3Bordered ((B' 0 + t • B' 1) + H • Matrix.diagonal ![t - r₁, t - r₂, 0])
          (u' 0 + t • u' 1) (v' 0 + t • v' 1)).det) := by
      funext H; dsimp only [f, p]; rw [hid H]
    rw [hfun, ← hval]
    simpa only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] using hlim0
  have hroots := eventually_two_roots_of_simple f (by intro H; dsimp [f, p]; fun_prop)
    (fun t => -q t * (t - r₁) * (t - r₂)) (fun t => -q t * (t - r₂)) (fun t => -q t * (t - r₁))
    r₁ r₂ hrne (by dsimp [q]; fun_prop) (by dsimp [q]; fun_prop)
    (mul_ne_zero (neg_ne_zero.mpr hqr₁) (sub_ne_zero.mpr hrne))
    (mul_ne_zero (neg_ne_zero.mpr hqr₂) (sub_ne_zero.mpr hrne.symm))
    (fun t => by ring) (fun t => by ring) hlim
  obtain ⟨H, ⟨t₁, t₂, htne, hf₁, hf₂⟩, hH⟩ := (hroots.and (eventually_gt_atTop (0 : ℝ))).exists
  have hHne : H⁻¹ ^ 2 ≠ 0 := pow_ne_zero 2 (inv_ne_zero (ne_of_gt hH))
  apply border_principle_hasRankLe (r := 3) (s := 5) _ complexGenL complexGenR (F₀ H) (F₁ H)
    complexCore_mem_span.1 complexCore_mem_span.2
    (complexBlock_mem_span _ _ _) (complexBlock_mem_span _ _ _)
  apply real_pencil_rank_le_five_of_two_distinct_roots _ _ 1 t₁ 1 t₂ (fun h => htne (by linarith))
  · simpa [p] using (mul_eq_zero.mp hf₁).resolve_left hHne
  · simpa [p] using (mul_eq_zero.mp hf₂).resolve_left hHne

private theorem complex_case_u2_zero_det (B : M3) (v : V3) (a b x y z s : ℝ) :
    (s3Bordered (B + s • complexBlock x y z) ![a, b, 0] v).det =
      (s3Bordered B ![a, b, 0] v).det -
        s * ((B 2 2 * v 0 - v 2 * B 2 0) * (b * y + a * z) +
             (B 2 2 * v 1 - v 2 * B 2 1) * (b * x - a * y)) := by
  simp only [s3Bordered_det, complexBlock, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
    Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

private theorem linear_coprime_2d (f g p q : Fin 2 → ℝ)
    (hfg : f 0 * g 1 - f 1 * g 0 ≠ 0)
    (h : ∀ a b : ℝ, (f 0 * a + f 1 * b) * (p 0 * a + p 1 * b) =
      (g 0 * a + g 1 * b) * (q 0 * a + q 1 * b)) :
    ∃ r : ℝ, p = r • g ∧ q = r • f := by
  have h1 := h (f 1) (-f 0)
  have hq1 : q 0 * f 1 + q 1 * (-f 0) = 0 :=
    (mul_eq_zero.mp (show -(f 0 * g 1 - f 1 * g 0) * (q 0 * f 1 + q 1 * (-f 0)) = 0 by
      linear_combination -h1)).resolve_left (neg_ne_zero.mpr hfg)
  have h2 := h (g 1) (-g 0)
  have hp2 : p 0 * g 1 + p 1 * (-g 0) = 0 :=
    (mul_eq_zero.mp (show (f 0 * g 1 - f 1 * g 0) * (p 0 * g 1 + p 1 * (-g 0)) = 0 by
      linear_combination h2)).resolve_left hfg
  let r := (p 0 * f 1 - p 1 * f 0) / (g 0 * f 1 - g 1 * f 0)
  have hden : g 0 * f 1 - g 1 * f 0 ≠ 0 := fun hz => hfg (by linarith)
  have hp : p = r • g := by
    ext i; fin_cases i
    · change p 0 = r * g 0; dsimp only [r]; rw [div_mul_eq_mul_div, eq_div_iff hden]
      linear_combination -f 0 * hp2
    · change p 1 = r * g 1; dsimp only [r]; rw [div_mul_eq_mul_div, eq_div_iff hden]
      linear_combination -f 1 * hp2
  have hq : q = r • f := by
    have h3 := h (f 1 + g 1) (-f 0 - g 0)
    have h4 : (p 0 * (f 1 + g 1) + p 1 * (-f 0 - g 0)) + (q 0 * (f 1 + g 1) + q 1 * (-f 0 - g 0)) = 0 :=
      (mul_eq_zero.mp (show (f 0 * g 1 - f 1 * g 0) *
        ((p 0 * (f 1 + g 1) + p 1 * (-f 0 - g 0)) + (q 0 * (f 1 + g 1) + q 1 * (-f 0 - g 0))) = 0 by
        linear_combination h3)).resolve_left hfg
    have hpf : p 0 * f 1 - p 1 * f 0 = r * (g 0 * f 1 - g 1 * f 0) := by
      dsimp [r]; exact (div_mul_cancel₀ _ hden).symm
    have hqf : q 0 * g 1 - q 1 * g 0 = r * (f 0 * g 1 - f 1 * g 0) := by
      linear_combination h4 - hp2 - hq1 - hpf
    ext i; fin_cases i
    · change q 0 = r * f 0
      linarith [(mul_eq_zero.mp (show (f 0 * g 1 - f 1 * g 0) * (q 0 - r * f 0) = 0 by
        linear_combination -g 0 * hq1 + f 0 * hqf)).resolve_left hfg]
    · change q 1 = r * f 1
      linarith [(mul_eq_zero.mp (show (f 0 * g 1 - f 1 * g 0) * (q 1 - r * f 1) = 0 by
        linear_combination -g 1 * hq1 + f 1 * hqf)).resolve_left hfg]
  exact ⟨r, hp, hq⟩

private theorem complex_case_u2_zero
    (B : Fin 2 → M3) (u v : Fin 2 → V3)
    (hu : LinearIndependent ℝ u) (hv : LinearIndependent ℝ v)
    (hu2 : u 0 2 = 0 ∧ u 1 2 = 0) :
    HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered complexCore0 0 0, s3Bordered complexCore1 0 0] : Tensor3 ℝ 4 4 4) 8 := by
  let U2 : M2 := !![u 0 0, u 0 1; u 1 0, u 1 1]
  have hU2 : U2.det ≠ 0 := linIndep_fin2_det hu hu2
  let P2 := U2⁻¹
  have hP2 : P2.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv]; exact isUnit_iff_ne_zero.mp (isUnit_iff_ne_zero.mpr hU2).ringInverse
  apply bordered_slice01 B u v complexCore0 complexCore1 P2 hP2
  let B' : Fin 2 → M3 := ![P2 0 0 • B 0 + P2 0 1 • B 1, P2 1 0 • B 0 + P2 1 1 • B 1]
  let v' : Fin 2 → V3 := ![P2 0 0 • v 0 + P2 0 1 • v 1, P2 1 0 • v 0 + P2 1 1 • v 1]
  have hv' : LinearIndependent ℝ v' := linIndep_comb2 hv P2 hP2
  have hP2U2 : P2 * U2 = 1 := Matrix.nonsing_inv_mul U2 (isUnit_iff_ne_zero.mpr hU2)
  have hu0' : P2 0 0 • u 0 + P2 0 1 • u 1 = ![1, 0, 0] := by
    have h00 : P2 0 0 * u 0 0 + P2 0 1 * u 1 0 = 1 := by simpa [U2, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hP2U2 0) 0
    have h01 : P2 0 0 * u 0 1 + P2 0 1 * u 1 1 = 0 := by simpa [U2, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hP2U2 0) 1
    ext i; fin_cases i <;> simp [hu2.1, hu2.2, h00, h01]
  have hu1' : P2 1 0 • u 0 + P2 1 1 • u 1 = ![0, 1, 0] := by
    have h10 : P2 1 0 * u 0 0 + P2 1 1 * u 1 0 = 0 := by simpa [U2, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hP2U2 1) 0
    have h11 : P2 1 0 * u 0 1 + P2 1 1 * u 1 1 = 1 := by simpa [U2, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hP2U2 1) 1
    ext i; fin_cases i <;> simp [hu2.1, hu2.2, h10, h11]
  rw [hu0', hu1']
  let N : Tensor3 ℝ 4 4 4 := ![s3Bordered (B' 0) ![1, 0, 0] (v' 0),
    s3Bordered (B' 1) ![0, 1, 0] (v' 1), s3Bordered complexCore0 0 0, s3Bordered complexCore1 0 0]
  change HasRankLe N 8
  let w₀ (a b : ℝ) := (a * B' 0 2 2 + b * B' 1 2 2) * (a * v' 0 0 + b * v' 1 0) -
    (a * v' 0 2 + b * v' 1 2) * (a * B' 0 2 0 + b * B' 1 2 0)
  let w₁ (a b : ℝ) := (a * B' 0 2 2 + b * B' 1 2 2) * (a * v' 0 1 + b * v' 1 1) -
    (a * v' 0 2 + b * v' 1 2) * (a * B' 0 2 1 + b * B' 1 2 1)
  by_cases hw : ∀ a b : ℝ, w₀ a b = 0 ∧ w₁ a b = 0
  · let g22 : Fin 2 → ℝ := ![B' 0 2 2, B' 1 2 2]; let v2 : Fin 2 → ℝ := ![v' 0 2, v' 1 2]
    by_cases hdet : g22 0 * v2 1 - g22 1 * v2 0 ≠ 0
    · obtain ⟨p₀, hv0eq, hb0eq⟩ := linear_coprime_2d g22 v2 ![v' 0 0, v' 1 0] ![B' 0 2 0, B' 1 2 0] hdet
        (fun a b => by have h0 := (hw a b).1; dsimp [w₀] at h0; simp only [g22, v2,
          Matrix.cons_val_zero, Matrix.cons_val_one]; linear_combination h0)
      obtain ⟨p₁, hv1eq, hb1eq⟩ := linear_coprime_2d g22 v2 ![v' 0 1, v' 1 1] ![B' 0 2 1, B' 1 2 1] hdet
        (fun a b => by have h1 := (hw a b).2; dsimp [w₁] at h1; simp only [g22, v2,
          Matrix.cons_val_zero, Matrix.cons_val_one]; linear_combination h1)
      let q : V4 := if p₀ = 0 ∧ p₁ = 0 then ![1, 0, 0, 0] else ![-p₁, p₀, 0, 0]
      have hq_ne : q ≠ 0 := by
        by_cases hp : p₀ = 0 ∧ p₁ = 0
        · simp [q, hp]
        · intro hz; apply hp
          have h0 := congrFun hz 0; have h1 := congrFun hz 1; simp [q, hp] at h0 h1; exact ⟨h1, h0⟩
      have hqp : p₀ * q 0 + p₁ * q 1 = 0 := by by_cases hp : p₀ = 0 ∧ p₁ = 0 <;> simp [q, hp]; ring
      have hq23 : q 2 = 0 ∧ q 3 = 0 := by by_cases hp : p₀ = 0 ∧ p₁ = 0 <;> simp [q, hp]
      have hli : LinearIndependent ℝ ![q, (![0, 0, 0, 1] : V4)] := by
        rw [linearIndependent_fin2]
        refine ⟨by intro h; have := congrFun h 3; norm_num at this, fun t ht => ?_⟩
        have h3 := congrFun ht 3
        simp only [Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val, hq23.2, mul_one] at h3
        exact hq_ne (by simpa [h3] using ht.symm)
      apply two_plane_image_hasRankLe_eight N ![q, ![0, 0, 0, 1]] hli ![1, 0, 0, 0] ![0, 1, 0, 0]
      intro k j
      have hzero23 (w : V4) (hw2 : w 2 = 0) (hw3 : w 3 = 0) :
          ∃ s t : ℝ, w = s • ![1, 0, 0, 0] + t • ![0, 1, 0, 0] :=
        ⟨w 0, w 1, by ext i; fin_cases i <;> simp [hw2, hw3]⟩
      apply hzero23
      · fin_cases k <;> fin_cases j <;>
          simp [N, s3Bordered, complexCore0, complexCore1, Matrix.mulVec, dotProduct,
            Fin.sum_univ_four, hq23.1, hq23.2]
        · have hb0 := congrFun hb0eq 0; have hb1 := congrFun hb1eq 0; simp at hb0 hb1
          rw [hb0, hb1]; linear_combination g22 0 * hqp
        · have hb0 := congrFun hb0eq 1; have hb1 := congrFun hb1eq 1; simp at hb0 hb1
          rw [hb0, hb1]; linear_combination g22 1 * hqp
      · fin_cases k <;> fin_cases j <;>
          simp [N, s3Bordered, complexCore0, complexCore1, Matrix.mulVec, dotProduct,
            Fin.sum_univ_four, hq23.1, hq23.2]
        · have hv0 := congrFun hv0eq 0; have hv1 := congrFun hv1eq 0; simp at hv0 hv1
          rw [hv0, hv1]; linear_combination v2 0 * hqp
        · have hv0 := congrFun hv0eq 1; have hv1 := congrFun hv1eq 1; simp at hv0 hv1
          rw [hv0, hv1]; linear_combination v2 1 * hqp
    · push Not at hdet
      have hlin_zero (a₀ a₁ p₀ p₁ : ℝ) (ha : a₀ ≠ 0 ∨ a₁ ≠ 0)
          (hp : ∀ x y : ℝ, (x * a₀ + y * a₁) * (x * p₀ + y * p₁) = 0) : p₀ = 0 ∧ p₁ = 0 := by
        by_cases h0 : a₀ ≠ 0
        · have e0 : p₀ = 0 := (mul_eq_zero.mp (by simpa using hp 1 0)).resolve_left h0
          by_cases h1 : a₁ ≠ 0
          · exact ⟨e0, (mul_eq_zero.mp (by simpa [e0] using hp 0 1)).resolve_left h1⟩
          · exact ⟨e0, (mul_eq_zero.mp (by simpa [not_ne_iff.mp h1, e0] using hp 1 1)).resolve_left h0⟩
        · have h1 : a₁ ≠ 0 := ha.resolve_left h0
          have e1 : p₁ = 0 := (mul_eq_zero.mp (by simpa [not_ne_iff.mp h0] using hp 0 1)).resolve_left h1
          exact ⟨(mul_eq_zero.mp (by simpa [not_ne_iff.mp h0, e1] using hp 1 1)).resolve_left h1, e1⟩
      by_cases hv2z : v2 0 = 0 ∧ v2 1 = 0
      · by_cases hg2z : g22 0 = 0 ∧ g22 1 = 0
        · have hb0z : B' 0 2 2 = 0 := hg2z.1
          have hb1z : B' 1 2 2 = 0 := hg2z.2
          have hv0z : v' 0 2 = 0 := hv2z.1
          have hv1z : v' 1 2 = 0 := hv2z.2
          apply zeroCorner_444_hasRankLe_eight N
          intro k i j hi hj
          have hi' : i = 2 ∨ i = 3 := by
            fin_cases i
            · exact absurd hi (by decide)
            · exact absurd hi (by decide)
            · exact Or.inl rfl
            · exact Or.inr rfl
          have hj' : j = 2 ∨ j = 3 := by
            fin_cases j
            · exact absurd hj (by decide)
            · exact absurd hj (by decide)
            · exact Or.inl rfl
            · exact Or.inr rfl
          rcases hi' with rfl | rfl <;> rcases hj' with rfl | rfl <;> fin_cases k <;>
            (dsimp only [N, s3Bordered, complexCore0, complexCore1, Matrix.of_apply,
              Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
             first | rfl | exact hb0z | exact hb1z | exact hv0z | exact hv1z)
        · exfalso
          have hgne : g22 0 ≠ 0 ∨ g22 1 ≠ 0 := by by_contra h; push Not at h; exact hg2z h
          have hv0z : v' 0 2 = 0 := hv2z.1; have hv1z : v' 1 2 = 0 := hv2z.2
          have h0 := hlin_zero (g22 0) (g22 1) (v' 0 0) (v' 1 0) hgne (fun x y => by
            have := (hw x y).1; dsimp [w₀] at this
            simp only [g22, Matrix.cons_val_zero, Matrix.cons_val_one, hv0z, hv1z] at this ⊢
            linear_combination this)
          have h1 := hlin_zero (g22 0) (g22 1) (v' 0 1) (v' 1 1) hgne (fun x y => by
            have := (hw x y).2; dsimp [w₁] at this
            simp only [g22, Matrix.cons_val_zero, Matrix.cons_val_one, hv0z, hv1z] at this ⊢
            linear_combination this)
          exact hv'.ne_zero 0 (by ext i; fin_cases i; exact h0.1; exact h1.1; exact hv2z.1)
      · have hvne : v2 0 ≠ 0 ∨ v2 1 ≠ 0 := by by_contra h; push Not at h; exact hv2z h
        obtain ⟨c, hc⟩ : ∃ c : ℝ, g22 0 = c * v2 0 ∧ g22 1 = c * v2 1 := by
          by_cases h0 : v2 0 ≠ 0
          · exact ⟨g22 0 / v2 0, by field_simp [h0], by field_simp [h0]; linarith⟩
          · have h1 : v2 1 ≠ 0 := hvne.resolve_left h0
            have hg0 : g22 0 = 0 := (mul_eq_zero.mp (by simpa [not_ne_iff.mp h0] using hdet)).resolve_right h1
            exact ⟨g22 1 / v2 1, by simp [hg0, not_ne_iff.mp h0], by field_simp [h1]⟩
        have hrow0 := hlin_zero (v2 0) (v2 1) (c * v' 0 0 - B' 0 2 0) (c * v' 1 0 - B' 1 2 0) hvne
          (fun x y => by have := (hw x y).1; dsimp [w₀] at this
                         change (x * g22 0 + y * g22 1) * (x * v' 0 0 + y * v' 1 0) -
                           (x * v2 0 + y * v2 1) * (x * B' 0 2 0 + y * B' 1 2 0) = 0 at this
                         rw [hc.1, hc.2] at this; linear_combination this)
        have hrow1 := hlin_zero (v2 0) (v2 1) (c * v' 0 1 - B' 0 2 1) (c * v' 1 1 - B' 1 2 1) hvne
          (fun x y => by have := (hw x y).2; dsimp [w₁] at this
                         change (x * g22 0 + y * g22 1) * (x * v' 0 1 + y * v' 1 1) -
                           (x * v2 0 + y * v2 1) * (x * B' 0 2 1 + y * B' 1 2 1) = 0 at this
                         rw [hc.1, hc.2] at this; linear_combination this)
        apply singularThreeSpace_hasRankLe_eight_unconditional N
        intro t y z
        have hker : (![0, 0, 1, -c] : V4) ᵥ* (t • N 0 + y • N 1 + z • N 2) = 0 := by
          ext j; fin_cases j <;>
            simp [N, s3Bordered, complexCore0, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
          · linear_combination -t * hrow0.1 - y * hrow0.2
          · linear_combination -t * hrow1.1 - y * hrow1.2
          · change t * g22 0 + y * g22 1 - c * (t * v2 0 + y * v2 1) = 0; rw [hc.1, hc.2]; ring
        rw [← Matrix.det_transpose]
        exact Matrix.exists_mulVec_eq_zero_iff.mp ⟨![0, 0, 1, -c],
          by intro h; have := congrFun h 2; norm_num at this,
          by rw [Matrix.mulVec_transpose]; exact hker⟩
  · push Not at hw
    let linCoeff (α β d₀ d₁ a b : ℝ) : ℝ :=
      (d₀ * a + d₁ * b) * (β * a - α * b) * (β * w₀ a b + α * w₁ a b)
    have hlin_id (α β d₀ d₁ a b s : ℝ) :
        (s3Bordered ((a • B' 0 + b • B' 1) +
          s • ((d₀ * a + d₁ * b) • complexBlock (α ^ 2) (α * β) (-β ^ 2)))
          ![a, b, 0] (a • v' 0 + b • v' 1)).det =
        (s3Bordered (a • B' 0 + b • B' 1) ![a, b, 0] (a • v' 0 + b • v' 1)).det +
          s * linCoeff α β d₀ d₁ a b := by
      have hcb : (d₀ * a + d₁ * b) • complexBlock (α ^ 2) (α * β) (-β ^ 2) =
          complexBlock ((d₀ * a + d₁ * b) * α ^ 2) ((d₀ * a + d₁ * b) * (α * β))
            ((d₀ * a + d₁ * b) * (-β ^ 2)) := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [complexBlock]
      rw [hcb, complex_case_u2_zero_det]
      dsimp only [linCoeff, w₀, w₁, Matrix.add_apply, Matrix.smul_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      ring
    have hclose (α β d₀ d₁ : ℝ) (mode : Bool)
        (r₁ r₂ : ℝ) (hrne : r₁ ≠ r₂) (k₁ k₂ : ℝ → ℝ)
        (hk₁ : ContinuousAt k₁ r₁) (hk₂ : ContinuousAt k₂ r₂)
        (hn₁ : k₁ r₁ ≠ 0) (hn₂ : k₂ r₂ ≠ 0)
        (hg₁ : ∀ t, (if mode then linCoeff α β d₀ d₁ 1 t else linCoeff α β d₀ d₁ t 1) = (t - r₁) * k₁ t)
        (hg₂ : ∀ t, (if mode then linCoeff α β d₀ d₁ 1 t else linCoeff α β d₀ d₁ t 1) = (t - r₂) * k₂ t) :
        HasRankLe N 8 := by
      let F₀ (H : ℝ) := s3Bordered (complexBlock (H * d₀ * α ^ 2) (H * d₀ * (α * β)) (H * d₀ * (-β ^ 2))) 0 0
      let F₁ (H : ℝ) := s3Bordered (complexBlock (H * d₁ * α ^ 2) (H * d₁ * (α * β)) (H * d₁ * (-β ^ 2))) 0 0
      let M (H t : ℝ) := if mode then (N 0 + F₀ H) + t • (N 1 + F₁ H) else t • (N 0 + F₀ H) + (N 1 + F₁ H)
      let f (H t : ℝ) := H⁻¹ * (M H t).det
      have hcb_s (s : ℝ) : complexBlock (s * α ^ 2) (s * (α * β)) (s * (-β ^ 2)) =
          s • complexBlock (α ^ 2) (α * β) (-β ^ 2) := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [complexBlock]
      have hMeq (H t : ℝ) : M H t =
          s3Bordered (((if mode then (1 : ℝ) else t) • B' 0 + (if mode then t else (1 : ℝ)) • B' 1) +
            H • ((d₀ * (if mode then (1 : ℝ) else t) + d₁ * (if mode then t else (1 : ℝ))) •
              complexBlock (α ^ 2) (α * β) (-β ^ 2)))
            ![if mode then (1 : ℝ) else t, if mode then t else (1 : ℝ), 0]
            ((if mode then (1 : ℝ) else t) • v' 0 + (if mode then t else (1 : ℝ)) • v' 1) := by
        cases mode
        · simp only [M, N, F₀, F₁, Matrix.cons_val_zero, Matrix.cons_val_one,
            Bool.false_eq_true, ↓reduceIte, s3Bordered_add, s3Bordered_smul, hcb_s]
          congr 1
          · ext i j; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring
          · ext i; fin_cases i <;> simp
          · ext i; simp
        · simp only [M, N, F₀, F₁, Matrix.cons_val_zero, Matrix.cons_val_one,
            ↓reduceIte, s3Bordered_add, s3Bordered_smul, hcb_s]
          congr 1
          · ext i j; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring
          · ext i; fin_cases i <;> simp
          · ext i; simp
      have hlim (t : ℝ) : Tendsto (fun H => f H t) atTop
          (𝓝 (if mode then linCoeff α β d₀ d₁ 1 t else linCoeff α β d₀ d₁ t 1)) := by
        let a := if mode then (1 : ℝ) else t; let b := if mode then t else (1 : ℝ)
        let c0 := (s3Bordered (a • B' 0 + b • B' 1) ![a, b, 0] (a • v' 0 + b • v' 1)).det
        have h1 : Tendsto (fun H : ℝ => H⁻¹ * c0 + linCoeff α β d₀ d₁ a b) atTop
            (𝓝 (linCoeff α β d₀ d₁ a b)) := by
          simpa using (tendsto_inv_atTop_zero.mul_const c0).add_const (linCoeff α β d₀ d₁ a b)
        have h2 : linCoeff α β d₀ d₁ a b =
            (if mode then linCoeff α β d₀ d₁ 1 t else linCoeff α β d₀ d₁ t 1) := by cases mode <;> rfl
        rw [h2] at h1
        apply h1.congr'
        filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
        dsimp only [f]; rw [hMeq, hlin_id]
        have h3 : c0 = (s3Bordered ((if mode = true then (1 : ℝ) else t) • B' 0 +
            (if mode = true then t else (1 : ℝ)) • B' 1)
            ![if mode = true then (1 : ℝ) else t, if mode = true then t else (1 : ℝ), 0]
            ((if mode = true then (1 : ℝ) else t) • v' 0 +
             (if mode = true then t else (1 : ℝ)) • v' 1)).det := rfl
        rw [← h3, ← h2]; field_simp [ne_of_gt hH]; ring
      have hroots := eventually_two_roots_of_simple f
        (by intro H; dsimp [f, M]; cases mode <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> fun_prop)
        _ k₁ k₂ r₁ r₂ hrne hk₁ hk₂ hn₁ hn₂ hg₁ hg₂ hlim
      obtain ⟨H, ⟨t₁, t₂, htne, hf₁, hf₂⟩, hH⟩ := (hroots.and (eventually_gt_atTop (0 : ℝ))).exists
      have hHne : H⁻¹ ≠ 0 := inv_ne_zero (ne_of_gt hH)
      apply border_principle_hasRankLe (r := 3) (s := 5) N complexGenL complexGenR (F₀ H) (F₁ H)
        complexCore_mem_span.1 complexCore_mem_span.2
        (complexBlock_mem_span _ _ _) (complexBlock_mem_span _ _ _)
      cases mode
      · apply real_pencil_rank_le_five_of_two_distinct_roots _ _ t₁ 1 t₂ 1 (fun h => htne (by linarith))
        · simpa [M] using (mul_eq_zero.mp hf₁).resolve_left hHne
        · simpa [M] using (mul_eq_zero.mp hf₂).resolve_left hHne
      · apply real_pencil_rank_le_five_of_two_distinct_roots _ _ 1 t₁ 1 t₂ (fun h => htne (by linarith))
        · simpa [M] using (mul_eq_zero.mp hf₁).resolve_left hHne
        · simpa [M] using (mul_eq_zero.mp hf₂).resolve_left hHne
    by_cases hcub : ∃ r : ℝ, r * w₀ 1 r + w₁ 1 r ≠ 0
    · obtain ⟨r, hr⟩ := hcub
      let q (t : ℝ) := r * w₀ 1 t + w₁ 1 t
      have hex : ∃ r₂ : ℝ, r₂ ≠ r ∧ q r₂ ≠ 0 := by
        by_cases h1 : q (r + 1) ≠ 0; · exact ⟨r + 1, by linarith, h1⟩
        by_cases h2 : q (r + 2) ≠ 0; · exact ⟨r + 2, by linarith, h2⟩
        refine ⟨r + 3, by linarith, fun h3 => ?_⟩
        push Not at h1 h2
        exact hr (show q r = 0 by dsimp [q, w₀, w₁] at h1 h2 h3 ⊢; linear_combination 3 * h1 - 3 * h2 + h3)
      obtain ⟨r₂, hr₂ne, hqr₂⟩ := hex
      exact hclose 1 r (-r₂) 1 true r r₂ hr₂ne.symm
        (fun t => -(t - r₂) * q t) (fun t => -(t - r) * q t)
        (by dsimp [q, w₀, w₁]; fun_prop) (by dsimp [q, w₀, w₁]; fun_prop)
        (mul_ne_zero (neg_ne_zero.mpr (sub_ne_zero.mpr hr₂ne.symm)) hr)
        (mul_ne_zero (neg_ne_zero.mpr (sub_ne_zero.mpr hr₂ne)) hqr₂)
        (fun t => by dsimp [linCoeff, q]; ring) (fun t => by dsimp [linCoeff, q]; ring)
    · push Not at hcub
      let c₀ := w₀ 1 0; let c₁ := w₀ 1 1 - w₀ 1 0 - w₀ 0 1
      have hw01 : w₀ 0 1 = 0 := by
        have h0 := hcub 0; have h1 := hcub 1; have h2 := hcub (-1); have h3 := hcub 2
        dsimp [w₀, w₁] at h0 h1 h2 h3 ⊢; linarith
      have hw10 : w₁ 1 0 = 0 := by simpa using hcub 0
      have hw0_eq (a b : ℝ) : w₀ a b = a * (c₀ * a + c₁ * b) := by
        dsimp [c₀, c₁, w₀] at hw01 ⊢; linear_combination b ^ 2 * hw01
      have hw1_eq (a b : ℝ) : w₁ a b = -b * (c₀ * a + c₁ * b) := by
        have h1 := hcub 1; have h2 := hcub (-1); have h3 := hcub 2
        have e1 : w₁ 0 1 = -c₁ := by dsimp [c₀, c₁, w₀, w₁] at hw01 hw10 h1 h2 h3 ⊢; linarith
        have e2 : w₁ 1 1 - w₁ 1 0 - w₁ 0 1 = -c₀ := by dsimp [c₀, c₁, w₀, w₁] at hw01 hw10 h1 h2 h3 ⊢; linarith
        dsimp [c₀, c₁, w₀, w₁] at hw01 hw10 e1 e2 ⊢
        linear_combination a ^ 2 * hw10 + a * b * e2 + b ^ 2 * e1
      have hcne : c₀ ≠ 0 ∨ c₁ ≠ 0 := by
        obtain ⟨a, b, hab⟩ := hw; by_contra h; push Not at h
        exact hab (by rw [hw0_eq, h.1, h.2]; ring) (by rw [hw1_eq, h.1, h.2]; ring)
      by_cases hc₁ : c₁ ≠ 0
      · let r₁ := -c₀ / c₁; let r₂ := r₁ + 2
        refine hclose 1 (r₁ + 1) (-r₂) 1 true r₁ r₂ (by dsimp [r₂]; linarith)
          (fun t => c₁ * (t - r₂) * (r₁ + 1 - t) ^ 2) (fun t => c₁ * (t - r₁) * (r₁ + 1 - t) ^ 2)
          (by fun_prop) (by fun_prop)
          (by dsimp [r₂]; exact mul_ne_zero (mul_ne_zero hc₁ (by norm_num)) (by norm_num))
          (by dsimp [r₂]; exact mul_ne_zero (mul_ne_zero hc₁ (by norm_num)) (by norm_num))
          (fun t => by dsimp [linCoeff]; rw [hw0_eq, hw1_eq]
                       have hlin : c₀ + c₁ * t = c₁ * (t - r₁) := by dsimp [r₁]; field_simp [hc₁]; ring
                       linear_combination (t - r₂) * (r₁ + 1 - t) ^ 2 * hlin)
          (fun t => by dsimp [linCoeff]; rw [hw0_eq, hw1_eq]
                       have hlin : c₀ + c₁ * t = c₁ * (t - r₁) := by dsimp [r₁]; field_simp [hc₁]; ring
                       linear_combination (t - r₂) * (r₁ + 1 - t) ^ 2 * hlin)
      · have hc₁' : c₁ = 0 := not_ne_iff.mp hc₁; have hc₀ : c₀ ≠ 0 := hcne.resolve_right hc₁
        refine hclose 1 1 1 (-2) false 0 2 (by norm_num)
          (fun t => c₀ * (t - 2) * (t - 1) ^ 2) (fun t => c₀ * t * (t - 1) ^ 2)
          (by fun_prop) (by fun_prop)
          (mul_ne_zero (mul_ne_zero hc₀ (by norm_num)) (by norm_num))
          (mul_ne_zero (mul_ne_zero hc₀ (by norm_num)) (by norm_num))
          (fun t => by dsimp [linCoeff]; rw [hw0_eq, hw1_eq, hc₁']; ring)
          (fun t => by dsimp [linCoeff]; rw [hw0_eq, hw1_eq, hc₁']; ring)

private theorem bordered_complex2_canonical_hasRankLe_eight
    (B : Fin 2 → M3) (u v : Fin 2 → V3)
    (hu : LinearIndependent ℝ u) (hv : LinearIndependent ℝ v) :
    HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered complexCore0 0 0, s3Bordered complexCore1 0 0] : Tensor3 ℝ 4 4 4) 8 := by
  by_cases hu2 : u 0 2 = 0 ∧ u 1 2 = 0
  · exact complex_case_u2_zero B u v hu hv hu2
  by_cases hv2 : v 0 2 = 0 ∧ v 1 2 = 0
  · have htr := complex_case_u2_zero (fun k => (B k)ᵀ) v u hv hu hv2
    convert hasRankLe_slice_map (diagonal ![1, 1, 1, -1]) (hasRankLe_transpose htr) using 1
    ext k i j; fin_cases k <;> fin_cases i <;> fin_cases j <;>
      simp [s3Bordered, complexCore0, complexCore1, Fin.sum_univ_four]
  · exact complex_case_u2v2_nonzero B u v
      (by by_contra h; push Not at h; exact hu2 h)
      (by by_contra h; push Not at h; exact hv2 h)

/-! ### 4. Singular Core Case 3b/3c: `L₂ ⊕ L₀ᵀ` and Transpose (`3 + 5 = 8`) -/

private def l2Core0 : M3 := !![1, 0, 0; 0, 1, 0; 0, 0, 0]
private def l2Core1 : M3 := !![0, 1, 0; 0, 0, 1; 0, 0, 0]
private def l2Vand (τ : Fin 3 → ℝ) : M3 :=
  !![1, 1, 1; τ 0, τ 1, τ 2; (τ 0) ^ 2, (τ 1) ^ 2, (τ 2) ^ 2]

private theorem l2Vand_det (τ : Fin 3 → ℝ) :
    (l2Vand τ).det = (τ 1 - τ 0) * (τ 2 - τ 0) * (τ 2 - τ 1) := by
  simp [l2Vand, Matrix.det_fin_three]; ring

private def l2GenL (τ : Fin 3 → ℝ) (j : Fin 3) : BorderVector4 := ![1, τ j, 0, 0]
private def l2GenR (τ : Fin 3 → ℝ) (j : Fin 3) : BorderVector4 :=
  ![(l2Vand τ)⁻¹ j 0, (l2Vand τ)⁻¹ j 1, (l2Vand τ)⁻¹ j 2, 0]

private theorem l2Core_mem_span (τ : Fin 3 → ℝ)
    (h01 : τ 0 ≠ τ 1) (h02 : τ 0 ≠ τ 2) (h12 : τ 1 ≠ τ 2) :
    s3Bordered l2Core0 0 0 ∈
      Submodule.span ℝ (Set.range (fun j : Fin 3 => vecMulVec (l2GenL τ j) (l2GenR τ j))) ∧
    s3Bordered l2Core1 0 0 ∈
      Submodule.span ℝ (Set.range (fun j : Fin 3 => vecMulVec (l2GenL τ j) (l2GenR τ j))) := by
  have hdet : (l2Vand τ).det ≠ 0 := by
    rw [l2Vand_det]
    exact mul_ne_zero (mul_ne_zero (sub_ne_zero.mpr h01.symm) (sub_ne_zero.mpr h02.symm))
      (sub_ne_zero.mpr h12.symm)
  have hVV : l2Vand τ * (l2Vand τ)⁻¹ = 1 :=
    Matrix.mul_nonsing_inv (l2Vand τ) (isUnit_iff_ne_zero.mpr hdet)
  have hmul (c : Fin 3 → ℝ) (K : M3)
      (hK : ∀ r col : Fin 3, K r col = ∑ j : Fin 3, c j * (![1, τ j, 0] : V3) r * (l2Vand τ)⁻¹ j col) :
      s3Bordered K 0 0 ∈
        Submodule.span ℝ (Set.range (fun j : Fin 3 => vecMulVec (l2GenL τ j) (l2GenR τ j))) := by
    let S := Submodule.span ℝ (Set.range (fun j : Fin 3 => vecMulVec (l2GenL τ j) (l2GenR τ j)))
    have hm (j : Fin 3) : vecMulVec (l2GenL τ j) (l2GenR τ j) ∈ S := Submodule.subset_span ⟨j, rfl⟩
    convert S.add_mem (S.add_mem (S.smul_mem (c 0) (hm 0)) (S.smul_mem (c 1) (hm 1)))
      (S.smul_mem (c 2) (hm 2)) using 1
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [s3Bordered, l2GenL, l2GenR, vecMulVec, hK, Fin.sum_univ_three] <;> ring
  have hVV_e (i col : Fin 3) : ∑ j : Fin 3, l2Vand τ i j * (l2Vand τ)⁻¹ j col = (1 : M3) i col := by
    simpa [Matrix.mul_apply] using congrFun (congrFun hVV i) col
  refine ⟨hmul ![1, 1, 1] l2Core0 ?_, hmul τ l2Core1 ?_⟩
  · intro r col; fin_cases r
    · have := hVV_e 0 col; fin_cases col <;>
        (dsimp at this ⊢; simpa [l2Core0, l2Vand, Fin.sum_univ_three, Matrix.one_apply] using this.symm)
    · have := hVV_e 1 col; fin_cases col <;>
        (dsimp at this ⊢; simpa [l2Core0, l2Vand, Fin.sum_univ_three, Matrix.one_apply] using this.symm)
    · fin_cases col <;> simp [l2Core0]
  · intro r col; fin_cases r
    · have := hVV_e 1 col; fin_cases col <;>
        (dsimp at this ⊢; simpa [l2Core1, l2Vand, Fin.sum_univ_three, Matrix.one_apply] using this.symm)
    · have := hVV_e 2 col; fin_cases col <;>
        (dsimp at this ⊢; simpa [l2Core1, l2Vand, Fin.sum_univ_three, Matrix.one_apply, pow_two] using this.symm)
    · fin_cases col <;> simp [l2Core1]

private theorem s3Bordered_rank2_det (B : M3) (u v a₀ a₁ b₀ b₁ : V3) (d₀ d₁ s : ℝ) :
    (s3Bordered (B + s • (d₀ • vecMulVec a₀ b₀ + d₁ • vecMulVec a₁ b₁)) u v).det =
      (s3Bordered B u v).det +
        s * (d₀ * ((s3Bordered (B + vecMulVec a₀ b₀) u v).det - (s3Bordered B u v).det) +
             d₁ * ((s3Bordered (B + vecMulVec a₁ b₁) u v).det - (s3Bordered B u v).det)) -
        s ^ 2 * (d₀ * d₁ * ((a₀ ⨯₃ a₁) ⬝ᵥ u) * ((b₀ ⨯₃ b₁) ⬝ᵥ v)) := by
  simp only [s3Bordered_det, vecMulVec, cross_apply, dotProduct, Fin.sum_univ_three,
    Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.of_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

private theorem l2Vand_cross_rows (τ : Fin 3 → ℝ)
    (h01 : τ 0 ≠ τ 1) (h02 : τ 0 ≠ τ 2) (h12 : τ 1 ≠ τ 2) :
    (fun j => (l2Vand τ)⁻¹ 0 j) ⨯₃ (fun j => (l2Vand τ)⁻¹ 1 j) =
      (l2Vand τ).det⁻¹ • ![1, τ 2, (τ 2) ^ 2] := by
  have hdet : (l2Vand τ).det ≠ 0 := by
    rw [l2Vand_det]
    exact mul_ne_zero (mul_ne_zero (sub_ne_zero.mpr h01.symm) (sub_ne_zero.mpr h02.symm))
      (sub_ne_zero.mpr h12.symm)
  have hdet' : (τ 1 - τ 0) * (τ 2 - τ 0) * (τ 2 - τ 1) ≠ 0 := by rwa [← l2Vand_det]
  have hinv : (l2Vand τ)⁻¹ = (l2Vand τ).det⁻¹ • (l2Vand τ).adjugate := by
    rw [Matrix.inv_def, Ring.inverse_eq_inv]
  have hr (i j : Fin 3) : (l2Vand τ)⁻¹ i j =
      ((τ 1 - τ 0) * (τ 2 - τ 0) * (τ 2 - τ 1))⁻¹ * (l2Vand τ).adjugate i j := by
    rw [hinv, l2Vand_det]; rfl
  rw [l2Vand_det]
  have hcol (a b : Fin 3) (rhs : ℝ) :
      ((l2Vand τ)⁻¹ 0 a * (l2Vand τ)⁻¹ 1 b - (l2Vand τ)⁻¹ 0 b * (l2Vand τ)⁻¹ 1 a =
        ((τ 1 - τ 0) * (τ 2 - τ 0) * (τ 2 - τ 1))⁻¹ * rhs) ↔
      ((l2Vand τ).adjugate 0 a * (l2Vand τ).adjugate 1 b -
        (l2Vand τ).adjugate 0 b * (l2Vand τ).adjugate 1 a =
        ((τ 1 - τ 0) * (τ 2 - τ 0) * (τ 2 - τ 1)) * rhs) := by
    rw [hr, hr, hr, hr]
    constructor <;> intro h
    · have h2 := congrArg (((τ 1 - τ 0) * (τ 2 - τ 0) * (τ 2 - τ 1)) ^ 2 * ·) h
      field_simp [hdet'] at h2; linear_combination h2
    · field_simp [hdet']; linear_combination h
  ext j; fin_cases j
  · change (l2Vand τ)⁻¹ 0 1 * (l2Vand τ)⁻¹ 1 2 - (l2Vand τ)⁻¹ 0 2 * (l2Vand τ)⁻¹ 1 1 =
      ((τ 1 - τ 0) * (τ 2 - τ 0) * (τ 2 - τ 1))⁻¹ * 1
    rw [hcol]
    simp [Matrix.adjugate_apply, Matrix.updateRow_apply, Matrix.det_fin_three, l2Vand]; ring
  · change (l2Vand τ)⁻¹ 0 2 * (l2Vand τ)⁻¹ 1 0 - (l2Vand τ)⁻¹ 0 0 * (l2Vand τ)⁻¹ 1 2 =
      ((τ 1 - τ 0) * (τ 2 - τ 0) * (τ 2 - τ 1))⁻¹ * τ 2
    rw [hcol]
    simp [Matrix.adjugate_apply, Matrix.updateRow_apply, Matrix.det_fin_three, l2Vand]; ring
  · change (l2Vand τ)⁻¹ 0 0 * (l2Vand τ)⁻¹ 1 1 - (l2Vand τ)⁻¹ 0 1 * (l2Vand τ)⁻¹ 1 0 =
      ((τ 1 - τ 0) * (τ 2 - τ 0) * (τ 2 - τ 1))⁻¹ * (τ 2) ^ 2
    rw [hcol]
    simp [Matrix.adjugate_apply, Matrix.updateRow_apply, Matrix.det_fin_three, l2Vand]; ring

private theorem l2_s1_det_u2_zero (B : M3) (v : V3) (a b τ₂ d₂ s : ℝ) (b₂ : V3) :
    (s3Bordered (B + s • (d₂ • vecMulVec ![1, τ₂, 0] b₂)) ![a, b, 0] v).det =
      (s3Bordered B ![a, b, 0] v).det -
        s * (d₂ * (b - τ₂ * a) * ((v ⨯₃ ![B 2 0, B 2 1, B 2 2]) ⬝ᵥ b₂)) := by
  simp only [s3Bordered_det, vecMulVec, cross_apply, dotProduct, Fin.sum_univ_three,
    Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.of_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

private theorem bordered_L2_canonical_hasRankLe_eight
    (B : Fin 2 → M3) (u v : Fin 2 → V3)
    (hu : LinearIndependent ℝ u) (hv : LinearIndependent ℝ v) :
    HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered l2Core0 0 0, s3Bordered l2Core1 0 0] : Tensor3 ℝ 4 4 4) 8 := by
  by_cases hu2 : u 0 2 = 0 ∧ u 1 2 = 0
  · let U2 : M2 := !![u 0 0, u 0 1; u 1 0, u 1 1]
    have hU2 : U2.det ≠ 0 := linIndep_fin2_det hu hu2
    let P2 := U2⁻¹
    have hP2 : P2.det ≠ 0 := by
      rw [Matrix.det_nonsing_inv]; exact isUnit_iff_ne_zero.mp (isUnit_iff_ne_zero.mpr hU2).ringInverse
    apply bordered_slice01 B u v l2Core0 l2Core1 P2 hP2
    let B' : Fin 2 → M3 := ![P2 0 0 • B 0 + P2 0 1 • B 1, P2 1 0 • B 0 + P2 1 1 • B 1]
    let v' : Fin 2 → V3 := ![P2 0 0 • v 0 + P2 0 1 • v 1, P2 1 0 • v 0 + P2 1 1 • v 1]
    have hv' : LinearIndependent ℝ v' := linIndep_comb2 hv P2 hP2
    have hP2U2 : P2 * U2 = 1 := Matrix.nonsing_inv_mul U2 (isUnit_iff_ne_zero.mpr hU2)
    have hu0' : P2 0 0 • u 0 + P2 0 1 • u 1 = ![1, 0, 0] := by
      have h00 : P2 0 0 * u 0 0 + P2 0 1 * u 1 0 = 1 := by simpa [U2, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hP2U2 0) 0
      have h01 : P2 0 0 * u 0 1 + P2 0 1 * u 1 1 = 0 := by simpa [U2, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hP2U2 0) 1
      ext i; fin_cases i <;> simp [hu2.1, hu2.2, h00, h01]
    have hu1' : P2 1 0 • u 0 + P2 1 1 • u 1 = ![0, 1, 0] := by
      have h10 : P2 1 0 * u 0 0 + P2 1 1 * u 1 0 = 0 := by simpa [U2, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hP2U2 1) 0
      have h11 : P2 1 0 * u 0 1 + P2 1 1 * u 1 1 = 1 := by simpa [U2, Matrix.mul_apply, Fin.sum_univ_two] using congrFun (congrFun hP2U2 1) 1
      ext i; fin_cases i <;> simp [hu2.1, hu2.2, h10, h11]
    rw [hu0', hu1']
    let N : Tensor3 ℝ 4 4 4 := ![s3Bordered (B' 0) ![1, 0, 0] (v' 0),
      s3Bordered (B' 1) ![0, 1, 0] (v' 1), s3Bordered l2Core0 0 0, s3Bordered l2Core1 0 0]
    change HasRankLe N 8
    let g₂ (k : Fin 2) : V3 := ![B' k 2 0, B' k 2 1, B' k 2 2]
    let ν (a b : ℝ) : V3 := (a • v' 0 + b • v' 1) ⨯₃ (a • g₂ 0 + b • g₂ 1)
    by_cases hν : ∀ a b : ℝ, ν a b = 0
    · have hdep (x y : V3) (hx : x ≠ 0) (h : x ⨯₃ y = 0) : ∃ c : ℝ, y = c • x := by
        have hn : ¬ LinearIndependent ℝ ![x, y] := by simp [← crossProduct_ne_zero_iff_linearIndependent, h]
        obtain ⟨c, hc⟩ := not_forall_not.mp ((LinearIndependent.pair_iff' hx).not.mp hn)
        exact ⟨c, hc.symm⟩
      obtain ⟨c₀, hc₀⟩ := hdep (v' 0) (g₂ 0) (hv'.ne_zero 0) (by simpa [ν] using hν 1 0)
      obtain ⟨c₁, hc₁⟩ := hdep (v' 1) (g₂ 1) (hv'.ne_zero 1) (by simpa [ν] using hν 0 1)
      have hcc : c₀ = c₁ := by
        have h11 : (v' 0 + v' 1) ⨯₃ (c₀ • v' 0 + c₁ • v' 1) = 0 := by simpa [ν, hc₀, hc₁] using hν 1 1
        have h12 : (c₁ - c₀) • (v' 0 ⨯₃ v' 1) = 0 := by
          ext i; fin_cases i
          · have h11i := congrFun h11 0; simp only [cross_apply, Pi.add_apply, Pi.smul_apply,
              smul_eq_mul, Pi.zero_apply, Matrix.cons_val_zero] at h11i
            change (c₁ - c₀) * (v' 0 1 * v' 1 2 - v' 0 2 * v' 1 1) = 0; linear_combination h11i
          · have h11i := congrFun h11 1; simp only [cross_apply, Pi.add_apply, Pi.smul_apply,
              smul_eq_mul, Pi.zero_apply, Matrix.cons_val_zero, Matrix.cons_val_one] at h11i
            change (c₁ - c₀) * (v' 0 2 * v' 1 0 - v' 0 0 * v' 1 2) = 0; linear_combination h11i
          · have h11i := congrFun h11 2; simp only [cross_apply, Pi.add_apply, Pi.smul_apply,
              smul_eq_mul, Pi.zero_apply, Matrix.cons_val] at h11i
            change (c₁ - c₀) * (v' 0 0 * v' 1 1 - v' 0 1 * v' 1 0) = 0; linear_combination h11i
        have hvn : v' 0 ⨯₃ v' 1 ≠ 0 :=
          crossProduct_ne_zero_iff_linearIndependent.mpr (by convert hv' using 1; ext i; fin_cases i <;> rfl)
        exact (sub_eq_zero.mp ((smul_eq_zero.mp h12).resolve_right hvn)).symm
      rw [← hcc] at hc₁
      apply singularThreeSpace_hasRankLe_eight_unconditional N
      intro t y z
      have hker : (![0, 0, 1, -c₀] : V4) ᵥ* (t • N 0 + y • N 1 + z • N 2) = 0 := by
        ext j; fin_cases j <;>
          simp [N, s3Bordered, l2Core0, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
        · have e0 := congrFun hc₀ 0; have e1 := congrFun hc₁ 0; simp [g₂] at e0 e1; rw [e0, e1]; ring
        · have e0 := congrFun hc₀ 1; have e1 := congrFun hc₁ 1; simp [g₂] at e0 e1; rw [e0, e1]; ring
        · have e0 := congrFun hc₀ 2; have e1 := congrFun hc₁ 2; simp [g₂] at e0 e1; rw [e0, e1]; ring
      rw [← Matrix.det_transpose]
      exact Matrix.exists_mulVec_eq_zero_iff.mp ⟨![0, 0, 1, -c₀],
        by intro h; have := congrFun h 2; norm_num at this,
        by rw [Matrix.mulVec_transpose]; exact hker⟩
    · push Not at hν
      obtain ⟨a₀, b₀, hνne⟩ := hν
      obtain ⟨τ₀, τ₁, hτ01, hτ0lt, hτ1lt, hpair⟩ : ∃ τ₀ τ₁ : ℝ, τ₀ ≠ τ₁ ∧ τ₀ < 3 ∧ τ₁ < 3 ∧
          ν a₀ b₀ ⬝ᵥ ((![1, τ₀, τ₀ ^ 2] : V3) ⨯₃ ![1, τ₁, τ₁ ^ 2]) ≠ 0 := by
        let c01 : V3 := (![1, 0, 0] : V3) ⨯₃ ![1, 1, 1]
        let c02 : V3 := (![1, 0, 0] : V3) ⨯₃ ![1, 2, 2 ^ 2]
        by_cases h1 : ν a₀ b₀ ⬝ᵥ c01 ≠ 0; · exact ⟨0, 1, by norm_num, by norm_num, by norm_num, by simpa [c01] using h1⟩
        by_cases h2 : ν a₀ b₀ ⬝ᵥ c02 ≠ 0; · exact ⟨0, 2, by norm_num, by norm_num, by norm_num, by simpa [c02] using h2⟩
        refine ⟨1, 2, by norm_num, by norm_num, by norm_num, fun h3 => ?_⟩
        push Not at h1 h2
        simp only [c01, c02, cross_apply, dotProduct, Fin.sum_univ_three,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h1 h2 h3
        apply hνne; ext i; fin_cases i <;> norm_num at h1 h2 h3 ⊢ <;> linarith
      let w := (![1, τ₀, τ₀ ^ 2] : V3) ⨯₃ ![1, τ₁, τ₁ ^ 2]
      let q (a b : ℝ) : ℝ := ν a b ⬝ᵥ w
      have hq_poly : ∃ p₀ p₁ p₂ : ℝ, ∀ a b, q a b = p₀ * a ^ 2 + p₁ * a * b + p₂ * b ^ 2 :=
        ⟨(v' 0 ⨯₃ g₂ 0) ⬝ᵥ w, (v' 0 ⨯₃ g₂ 1 + v' 1 ⨯₃ g₂ 0) ⬝ᵥ w, (v' 1 ⨯₃ g₂ 1) ⬝ᵥ w,
         fun a b => by simp [q, ν, cross_apply, dotProduct, Fin.sum_univ_three]; ring⟩
      obtain ⟨p₀, p₁, p₂, hqeq⟩ := hq_poly
      have hp_ne : p₀ ≠ 0 ∨ p₁ ≠ 0 ∨ p₂ ≠ 0 := by
        by_contra h; push Not at h
        exact hpair (by rw [show ν a₀ b₀ ⬝ᵥ w = q a₀ b₀ from rfl, hqeq, h.1, h.2.1, h.2.2]; ring)
      have hnotall (x y z : ℝ) (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
          (hx : q 1 x = 0) (hy : q 1 y = 0) (hz : q 1 z = 0) : False := by
        rw [hqeq] at hx hy hz
        have hV : (y - x) * (z - x) * (z - y) ≠ 0 :=
          mul_ne_zero (mul_ne_zero (sub_ne_zero.mpr hxy.symm) (sub_ne_zero.mpr hxz.symm))
            (sub_ne_zero.mpr hyz.symm)
        have hp2 : p₂ = 0 := (mul_eq_zero.mp (show ((y - x) * (z - x) * (z - y)) * p₂ = 0 by
          linear_combination (z - y) * hx - (z - x) * hy + (y - x) * hz)).resolve_left hV
        have hp1 : p₁ = 0 := (mul_eq_zero.mp (show (y - x) * p₁ = 0 by
          linear_combination hy - hx - (y ^ 2 - x ^ 2) * hp2)).resolve_left (sub_ne_zero.mpr hxy.symm)
        have hp0 : p₀ = 0 := by linear_combination hx - x * hp1 - x ^ 2 * hp2
        rcases hp_ne with h | h | h <;> contradiction
      obtain ⟨τ₂, hτ₂ge, hqτ₂⟩ : ∃ τ₂ : ℝ, 3 ≤ τ₂ ∧ q 1 τ₂ ≠ 0 := by
        by_cases h3 : q 1 3 ≠ 0; · exact ⟨3, by norm_num, h3⟩
        by_cases h4 : q 1 4 ≠ 0; · exact ⟨4, by norm_num, h4⟩
        exact ⟨5, by norm_num, fun h5 => hnotall 3 4 5 (by norm_num) (by norm_num) (by norm_num)
          (not_ne_iff.mp h3) (not_ne_iff.mp h4) h5⟩
      obtain ⟨r₂, hr₂ne, hqr₂⟩ : ∃ r₂ : ℝ, r₂ ≠ τ₂ ∧ q 1 r₂ ≠ 0 := by
        by_cases h1 : q 1 (τ₂ + 1) ≠ 0; · exact ⟨τ₂ + 1, by linarith, h1⟩
        by_cases h2 : q 1 (τ₂ + 2) ≠ 0; · exact ⟨τ₂ + 2, by linarith, h2⟩
        exact ⟨τ₂ + 3, by linarith, fun h3 => hnotall (τ₂ + 1) (τ₂ + 2) (τ₂ + 3)
          (by linarith) (by linarith) (by linarith) (not_ne_iff.mp h1) (not_ne_iff.mp h2) h3⟩
      let τ : Fin 3 → ℝ := ![τ₀, τ₁, τ₂]
      have h02 : τ 0 ≠ τ 2 := by dsimp [τ]; linarith
      have h12 : τ 1 ≠ τ 2 := by dsimp [τ]; linarith
      have hVdet : (l2Vand τ).det ≠ 0 := by
        rw [l2Vand_det]
        exact mul_ne_zero (mul_ne_zero (sub_ne_zero.mpr hτ01.symm) (sub_ne_zero.mpr h02.symm))
          (sub_ne_zero.mpr h12.symm)
      let b₂ : V3 := fun j => (l2Vand τ)⁻¹ 2 j
      have hb₂_eq : b₂ = (l2Vand τ).det⁻¹ • w := by
        have hinv : (l2Vand τ)⁻¹ = (l2Vand τ).det⁻¹ • (l2Vand τ).adjugate := by
          rw [Matrix.inv_def, Ring.inverse_eq_inv]
        ext j; change (l2Vand τ)⁻¹ 2 j = (l2Vand τ).det⁻¹ * w j
        rw [hinv]; change (l2Vand τ).det⁻¹ * (l2Vand τ).adjugate 2 j = _
        congr 1; fin_cases j <;>
          simp [l2Vand, τ, w, cross_apply, Matrix.adjugate_apply, Matrix.updateRow_apply,
            Matrix.det_fin_three] <;> ring
      let F₀ (H : ℝ) := (-H * r₂) • vecMulVec (l2GenL τ 2) (l2GenR τ 2)
      let F₁ (H : ℝ) := H • vecMulVec (l2GenL τ 2) (l2GenR τ 2)
      let f (H t : ℝ) := H⁻¹ * ((N 0 + F₀ H) + t • (N 1 + F₁ H)).det
      let g (t : ℝ) := -(l2Vand τ).det⁻¹ * (t - r₂) * (t - τ₂) * q 1 t
      have hlim (t : ℝ) : Tendsto (fun H => f H t) atTop (𝓝 (g t)) := by
        have hvv : vecMulVec (l2GenL τ 2) (l2GenR τ 2) = s3Bordered (vecMulVec ![1, τ₂, 0] b₂) 0 0 := by
          simpa [l2GenL, l2GenR, b₂, τ] using s3Bordered_vecMulVec_zero ![1, τ₂, 0] b₂
        have hid (H : ℝ) : (N 0 + F₀ H) + t • (N 1 + F₁ H) =
            s3Bordered ((B' 0 + t • B' 1) + H • ((t - r₂) • vecMulVec ![1, τ₂, 0] b₂))
              ![1, t, 0] (v' 0 + t • v' 1) := by
          dsimp only [N, F₀, F₁, Matrix.cons_val_zero, Matrix.cons_val_one]
          rw [hvv, s3Bordered_smul, s3Bordered_smul, s3Bordered_add, s3Bordered_add,
            s3Bordered_smul, s3Bordered_add]
          congr 1
          · ext i j; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring
          · ext i; fin_cases i <;> simp
          · ext i; simp
        let c0 := (s3Bordered (B' 0 + t • B' 1) ![1, t, 0] (v' 0 + t • v' 1)).det
        have h1 : Tendsto (fun H : ℝ => H⁻¹ * c0 + g t) atTop (𝓝 (g t)) := by
          simpa using (tendsto_inv_atTop_zero.mul_const c0).add_const (g t)
        apply h1.congr'
        filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
        dsimp [f]; rw [hid, l2_s1_det_u2_zero]
        have hdot : ((v' 0 + t • v' 1) ⨯₃ ![(B' 0 + t • B' 1) 2 0, (B' 0 + t • B' 1) 2 1,
            (B' 0 + t • B' 1) 2 2]) ⬝ᵥ b₂ = (l2Vand τ).det⁻¹ * q 1 t := by
          rw [hb₂_eq, dotProduct_smul, smul_eq_mul]; congr 1; simp [q, ν, g₂]
        rw [hdot]; dsimp [g, c0]; field_simp [ne_of_gt hH]; ring
      have hroots := eventually_two_roots_of_simple f (by intro H; dsimp [f]; fun_prop)
        g (fun t => -(l2Vand τ).det⁻¹ * (t - r₂) * q 1 t)
        (fun t => -(l2Vand τ).det⁻¹ * (t - τ₂) * q 1 t) τ₂ r₂ hr₂ne.symm
        (by simp only [hqeq]; fun_prop) (by simp only [hqeq]; fun_prop)
        (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr (inv_ne_zero hVdet)) (sub_ne_zero.mpr hr₂ne.symm)) hqτ₂)
        (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr (inv_ne_zero hVdet)) (sub_ne_zero.mpr hr₂ne)) hqr₂)
        (fun t => by dsimp [g]; ring) (fun t => by dsimp [g]; ring) hlim
      obtain ⟨H, ⟨t₁, t₂, htne, hf₁, hf₂⟩, hH⟩ := (hroots.and (eventually_gt_atTop (0 : ℝ))).exists
      have hHne : H⁻¹ ≠ 0 := inv_ne_zero (ne_of_gt hH)
      have hspan := l2Core_mem_span τ hτ01 h02 h12
      apply border_principle_hasRankLe (r := 3) (s := 5) N (l2GenL τ) (l2GenR τ) (F₀ H) (F₁ H)
        hspan.1 hspan.2
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨2, rfl⟩))
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨2, rfl⟩))
      apply real_pencil_rank_le_five_of_two_distinct_roots _ _ 1 t₁ 1 t₂ (fun h => htne (by linarith))
      · simpa using (mul_eq_zero.mp hf₁).resolve_left hHne
      · simpa using (mul_eq_zero.mp hf₂).resolve_left hHne
  · have hu2' : u 0 2 ≠ 0 ∨ u 1 2 ≠ 0 := by by_contra h; push Not at h; exact hu2 h
    obtain ⟨P2, hP2, hu02⟩ : ∃ P2 : M2, P2.det ≠ 0 ∧ P2 0 0 * u 0 2 + P2 0 1 * u 1 2 ≠ 0 := by
      rcases hu2' with h0 | h1
      · exact ⟨1, by simp, by simpa using h0⟩
      · exact ⟨!![0, 1; 1, 0], by norm_num [Matrix.det_fin_two], by simpa using h1⟩
    apply bordered_slice01 B u v l2Core0 l2Core1 P2 hP2
    let B' : Fin 2 → M3 := ![P2 0 0 • B 0 + P2 0 1 • B 1, P2 1 0 • B 0 + P2 1 1 • B 1]
    let u' : Fin 2 → V3 := ![P2 0 0 • u 0 + P2 0 1 • u 1, P2 1 0 • u 0 + P2 1 1 • u 1]
    let v' : Fin 2 → V3 := ![P2 0 0 • v 0 + P2 0 1 • v 1, P2 1 0 • v 0 + P2 1 1 • v 1]
    have hv' : LinearIndependent ℝ v' := linIndep_comb2 hv P2 hP2
    change HasRankLe ![s3Bordered (B' 0) (u' 0) (v' 0), s3Bordered (B' 1) (u' 1) (v' 1),
      s3Bordered l2Core0 0 0, s3Bordered l2Core1 0 0] 8
    obtain ⟨τ₂, hτ₂⟩ : ∃ τ₂ : ℝ, v' 0 0 + τ₂ * v' 0 1 + τ₂ ^ 2 * v' 0 2 ≠ 0 := by
      by_cases h0 : v' 0 0 ≠ 0; · exact ⟨0, by simpa using h0⟩
      by_cases h1 : v' 0 0 + v' 0 1 + v' 0 2 ≠ 0; · exact ⟨1, by simpa using h1⟩
      refine ⟨2, fun h2 => ?_⟩; push Not at h0 h1
      exact hv'.ne_zero 0 (by ext i; fin_cases i <;> norm_num at h0 h1 h2 ⊢ <;> linarith)
    let τ : Fin 3 → ℝ := ![τ₂ + 1, τ₂ + 2, τ₂]
    have h01 : τ 0 ≠ τ 1 := by dsimp [τ]; linarith
    have h02 : τ 0 ≠ τ 2 := by dsimp [τ]; linarith
    have h12 : τ 1 ≠ τ 2 := by dsimp [τ]; linarith
    have hVdet : (l2Vand τ).det ≠ 0 := by
      rw [l2Vand_det]
      exact mul_ne_zero (mul_ne_zero (sub_ne_zero.mpr h01.symm) (sub_ne_zero.mpr h02.symm))
        (sub_ne_zero.mpr h12.symm)
    obtain ⟨r₁, r₂, hrne, hqr₁, hqr₂⟩ := exists_two_nonroots_prod (u' 0 2) (u' 1 2)
      (v' 0 0 + τ₂ * v' 0 1 + τ₂ ^ 2 * v' 0 2) (v' 1 0 + τ₂ * v' 1 1 + τ₂ ^ 2 * v' 1 2)
      (by simpa [u'] using hu02) hτ₂
    let q (t : ℝ) := (u' 0 2 + t * u' 1 2) *
      ((v' 0 0 + τ₂ * v' 0 1 + τ₂ ^ 2 * v' 0 2) + t * (v' 1 0 + τ₂ * v' 1 1 + τ₂ ^ 2 * v' 1 2))
    let F₀ (H : ℝ) := (-H * r₁) • vecMulVec (l2GenL τ 0) (l2GenR τ 0) +
      (-H * r₂) • vecMulVec (l2GenL τ 1) (l2GenR τ 1)
    let F₁ (H : ℝ) := H • vecMulVec (l2GenL τ 0) (l2GenR τ 0) +
      H • vecMulVec (l2GenL τ 1) (l2GenR τ 1)
    let N : Tensor3 ℝ 4 4 4 := ![s3Bordered (B' 0) (u' 0) (v' 0), s3Bordered (B' 1) (u' 1) (v' 1),
      s3Bordered l2Core0 0 0, s3Bordered l2Core1 0 0]
    let f (H t : ℝ) := H⁻¹ ^ 2 * ((N 0 + F₀ H) + t • (N 1 + F₁ H)).det
    let c := (τ 1 - τ 0) * (l2Vand τ).det⁻¹
    have hc : c ≠ 0 := mul_ne_zero (sub_ne_zero.mpr h01.symm) (inv_ne_zero hVdet)
    let g (t : ℝ) := -c * (t - r₁) * (t - r₂) * q t
    have hlim (t : ℝ) : Tendsto (fun H => f H t) atTop (𝓝 (g t)) := by
      let b0 : V3 := fun j => (l2Vand τ)⁻¹ 0 j; let b1 : V3 := fun j => (l2Vand τ)⁻¹ 1 j
      let B0 := B' 0 + t • B' 1; let u0 := u' 0 + t • u' 1; let v0 := v' 0 + t • v' 1
      have hvv0 : vecMulVec (l2GenL τ 0) (l2GenR τ 0) = s3Bordered (vecMulVec ![1, τ 0, 0] b0) 0 0 := by
        simpa [l2GenL, l2GenR, b0] using s3Bordered_vecMulVec_zero ![1, τ 0, 0] b0
      have hvv1 : vecMulVec (l2GenL τ 1) (l2GenR τ 1) = s3Bordered (vecMulVec ![1, τ 1, 0] b1) 0 0 := by
        simpa [l2GenL, l2GenR, b1] using s3Bordered_vecMulVec_zero ![1, τ 1, 0] b1
      have hid (H : ℝ) : (N 0 + F₀ H) + t • (N 1 + F₁ H) =
          s3Bordered (B0 + H • ((t - r₁) • vecMulVec ![1, τ 0, 0] b0 +
            (t - r₂) • vecMulVec ![1, τ 1, 0] b1)) u0 v0 := by
        dsimp only [N, F₀, F₁, Matrix.cons_val_zero, Matrix.cons_val_one]
        rw [hvv0, hvv1, s3Bordered_smul, s3Bordered_smul, s3Bordered_smul, s3Bordered_smul,
          s3Bordered_add, s3Bordered_add, s3Bordered_add, s3Bordered_add, s3Bordered_smul,
          s3Bordered_add]
        congr 1
        · ext i j; simp only [B0, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring
        · ext i; simp [u0]
        · ext i; simp [v0]
      let C0 := (s3Bordered B0 u0 v0).det
      let C1 := (t - r₁) * ((s3Bordered (B0 + vecMulVec ![1, τ 0, 0] b0) u0 v0).det - C0) +
        (t - r₂) * ((s3Bordered (B0 + vecMulVec ![1, τ 1, 0] b1) u0 v0).det - C0)
      have h1 : Tendsto (fun H : ℝ => H⁻¹ ^ 2 * C0 + H⁻¹ * C1 + g t) atTop (𝓝 (g t)) := by
        simpa using (((tendsto_inv_atTop_zero.pow 2).mul_const C0).add
          (tendsto_inv_atTop_zero.mul_const C1)).add_const (g t)
      apply h1.congr'
      filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
      dsimp [f]; rw [hid, s3Bordered_rank2_det, l2Vand_cross_rows τ h01 h02 h12]
      have ha : ((![1, τ 0, 0] : V3) ⨯₃ ![1, τ 1, 0]) ⬝ᵥ u0 = (τ 1 - τ 0) * (u' 0 2 + t * u' 1 2) := by
        simp [u0, cross_apply, dotProduct, Fin.sum_univ_three]
      have hb : ((l2Vand τ).det⁻¹ • (![1, τ 2, (τ 2) ^ 2] : V3)) ⬝ᵥ v0 =
          (l2Vand τ).det⁻¹ * ((v' 0 0 + τ₂ * v' 0 1 + τ₂ ^ 2 * v' 0 2) +
            t * (v' 1 0 + τ₂ * v' 1 1 + τ₂ ^ 2 * v' 1 2)) := by
        simp [v0, τ, dotProduct, Fin.sum_univ_three]; ring
      rw [ha, hb]; dsimp [g, c, q, C0, C1]; field_simp [ne_of_gt hH]; ring
    have hroots := eventually_two_roots_of_simple f (by intro H; dsimp [f]; fun_prop)
      g (fun t => -c * (t - r₂) * q t) (fun t => -c * (t - r₁) * q t) r₁ r₂ hrne
      (by dsimp [q]; fun_prop) (by dsimp [q]; fun_prop)
      (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr hc) (sub_ne_zero.mpr hrne)) hqr₁)
      (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr hc) (sub_ne_zero.mpr hrne.symm)) hqr₂)
      (fun t => by dsimp [g]; ring) (fun t => by dsimp [g]; ring) hlim
    obtain ⟨H, ⟨t₁, t₂, htne, hf₁, hf₂⟩, hH⟩ := (hroots.and (eventually_gt_atTop (0 : ℝ))).exists
    have hHne : H⁻¹ ^ 2 ≠ 0 := pow_ne_zero 2 (inv_ne_zero (ne_of_gt hH))
    have hspan := l2Core_mem_span τ h01 h02 h12
    apply border_principle_hasRankLe (r := 3) (s := 5) N (l2GenL τ) (l2GenR τ) (F₀ H) (F₁ H)
      hspan.1 hspan.2
      (Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩)))
      (Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩)))
    apply real_pencil_rank_le_five_of_two_distinct_roots _ _ 1 t₁ 1 t₂ (fun h => htne (by linarith))
    · simpa using (mul_eq_zero.mp hf₁).resolve_left hHne
    · simpa using (mul_eq_zero.mp hf₂).resolve_left hHne

/-! ### 5. Singular Core Case 3d: `L₁ ⊕ L₁ᵀ` (`4 + 4 = 8`) -/

private def l1Core0 : M3 := !![1, 0, 0; 0, 0, 1; 0, 0, 0]
private def l1Core1 : M3 := !![0, 1, 0; 0, 0, 0; 0, 0, 1]
private def l1Block (f₀ f₁ f₂ f₃ : ℝ) : M3 := !![f₀, f₁, 0; 0, 0, f₂; 0, 0, f₃]
private def l1GenL : Fin 4 → BorderVector4 := ![![1, 0, 0, 0], ![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0]]
private def l1GenR : Fin 4 → BorderVector4 := ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 1, 0]]

private theorem l1Block_mem_span (f₀ f₁ f₂ f₃ : ℝ) :
    s3Bordered (l1Block f₀ f₁ f₂ f₃) 0 0 ∈
      Submodule.span ℝ (Set.range (fun j : Fin 4 => vecMulVec (l1GenL j) (l1GenR j))) := by
  let S := Submodule.span ℝ (Set.range (fun j : Fin 4 => vecMulVec (l1GenL j) (l1GenR j)))
  have hm (j : Fin 4) : vecMulVec (l1GenL j) (l1GenR j) ∈ S := Submodule.subset_span ⟨j, rfl⟩
  convert S.add_mem (S.add_mem (S.smul_mem f₀ (hm 0)) (S.smul_mem f₁ (hm 1)))
    (S.add_mem (S.smul_mem f₂ (hm 2)) (S.smul_mem f₃ (hm 3))) using 1
  ext i j; fin_cases i <;> fin_cases j <;> simp [s3Bordered, l1Block, l1GenL, l1GenR, vecMulVec]

private theorem l1Core_mem_span :
    s3Bordered l1Core0 0 0 ∈
      Submodule.span ℝ (Set.range (fun j : Fin 4 => vecMulVec (l1GenL j) (l1GenR j))) ∧
    s3Bordered l1Core1 0 0 ∈
      Submodule.span ℝ (Set.range (fun j : Fin 4 => vecMulVec (l1GenL j) (l1GenR j))) :=
  ⟨by simpa [l1Block, l1Core0] using l1Block_mem_span 1 0 1 0,
   by simpa [l1Block, l1Core1] using l1Block_mem_span 0 1 0 1⟩

private theorem l1_s2_det (B : M3) (u v : V3) (f₀ f₁ f₂ f₃ s : ℝ) :
    (s3Bordered (B + s • l1Block f₀ f₁ f₂ f₃) u v).det =
      (s3Bordered B u v).det +
        s * ((s3Bordered (B + l1Block f₀ f₁ 0 0) u v).det +
             (s3Bordered (B + l1Block 0 0 f₂ f₃) u v).det - 2 * (s3Bordered B u v).det) -
        s ^ 2 * ((v 0 * f₁ - v 1 * f₀) * (u 2 * f₂ - u 1 * f₃)) := by
  simp only [s3Bordered_det, l1Block, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
    Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

private theorem l1_pair_prescribe_quad (α₀ α₁ : Fin 2 → ℝ)
    (hdet : α₀ 0 * α₁ 1 - α₀ 1 * α₁ 0 ≠ 0) (r₁ r₂ : ℝ) :
    ∃ f₀ f₁ : Fin 2 → ℝ, ∀ a b : ℝ,
      (α₀ 0 * a + α₀ 1 * b) * (f₁ 0 * a + f₁ 1 * b) -
      (α₁ 0 * a + α₁ 1 * b) * (f₀ 0 * a + f₀ 1 * b) = (b - r₁ * a) * (b - r₂ * a) := by
  let Δ := α₀ 0 * α₁ 1 - α₀ 1 * α₁ 0
  let x₀ := (-α₁ 0 - r₁ * α₁ 1) / Δ; let x₁ := (α₀ 0 + r₁ * α₀ 1) / Δ
  let y₀ := (-α₁ 0 - r₂ * α₁ 1) / Δ; let y₁ := (α₀ 0 + r₂ * α₀ 1) / Δ
  refine ⟨![-(x₁ * y₁ * α₁ 0), -(x₁ * y₁ * α₁ 1)],
    ![-x₀ * r₂ + x₁ * y₀ * α₁ 0, x₀ + x₁ * y₀ * α₁ 1], fun a b => ?_⟩
  dsimp [x₀, x₁, y₀, y₁]; field_simp [show Δ ≠ 0 from hdet]; dsimp [Δ]; ring

private theorem l1_pair_rankOne_factor (α₀ α₁ : Fin 2 → ℝ)
    (hdep : α₀ 0 * α₁ 1 - α₀ 1 * α₁ 0 = 0) (hne : α₀ ≠ 0 ∨ α₁ ≠ 0) :
    ∃ (p₀ p₁ : ℝ) (ℓ : Fin 2 → ℝ), (p₀ ≠ 0 ∨ p₁ ≠ 0) ∧ (ℓ 0 ≠ 0 ∨ ℓ 1 ≠ 0) ∧
      (∀ i, α₀ i = p₀ * ℓ i) ∧ (∀ i, α₁ i = p₁ * ℓ i) := by
  by_cases h0 : α₀ 0 ≠ 0 ∨ α₀ 1 ≠ 0
  · obtain ⟨c, hc⟩ : ∃ c : ℝ, α₁ 0 = c * α₀ 0 ∧ α₁ 1 = c * α₀ 1 := by
      rcases h0 with h00 | h01
      · exact ⟨α₁ 0 / α₀ 0, by field_simp [h00], by field_simp [h00]; linarith⟩
      · exact ⟨α₁ 1 / α₀ 1, by field_simp [h01]; linarith, by field_simp [h01]⟩
    exact ⟨1, c, α₀, Or.inl one_ne_zero, h0, fun _ => by simp,
      fun i => by fin_cases i; exact hc.1; exact hc.2⟩
  · push Not at h0
    have h1 : α₁ 0 ≠ 0 ∨ α₁ 1 ≠ 0 := by
      by_contra h; push Not at h
      rcases hne with ha | hb
      · exact ha (by ext i; fin_cases i; exact h0.1; exact h0.2)
      · exact hb (by ext i; fin_cases i; exact h.1; exact h.2)
    exact ⟨0, 1, α₁, Or.inr one_ne_zero, h1,
      fun i => by fin_cases i <;> simp [h0.1, h0.2], fun _ => by simp⟩

private theorem l1_pair_prescribe_linear (p₀ p₁ : ℝ) (hp : p₀ ≠ 0 ∨ p₁ ≠ 0) (r : ℝ) :
    ∃ f₀ f₁ : Fin 2 → ℝ, ∀ a b : ℝ,
      p₀ * (f₁ 0 * a + f₁ 1 * b) - p₁ * (f₀ 0 * a + f₀ 1 * b) = b - r * a := by
  have hn : p₀ ^ 2 + p₁ ^ 2 ≠ 0 := (sum_sq_pos hp).ne'
  refine ⟨![p₁ * r / (p₀ ^ 2 + p₁ ^ 2), -p₁ / (p₀ ^ 2 + p₁ ^ 2)],
    ![-p₀ * r / (p₀ ^ 2 + p₁ ^ 2), p₀ / (p₀ ^ 2 + p₁ ^ 2)], fun a b => ?_⟩
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one]; field_simp [hn]; ring

private theorem l1_of_four_limit_roots
    (B : Fin 2 → M3) (u v : Fin 2 → V3) (f₀ f₁ f₂ f₃ : Fin 2 → ℝ)
    (r : Fin 4 → ℝ) (hr : Function.Injective r) (c : ℝ) (hc : c ≠ 0)
    (hfac : ∀ a b : ℝ,
      ((a * v 0 0 + b * v 1 0) * (f₁ 0 * a + f₁ 1 * b) -
       (a * v 0 1 + b * v 1 1) * (f₀ 0 * a + f₀ 1 * b)) *
      ((a * u 0 2 + b * u 1 2) * (f₂ 0 * a + f₂ 1 * b) -
       (a * u 0 1 + b * u 1 1) * (f₃ 0 * a + f₃ 1 * b)) =
      c * (b - r 0 * a) * (b - r 1 * a) * (b - r 2 * a) * (b - r 3 * a)) :
    HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered l1Core0 0 0, s3Bordered l1Core1 0 0] : Tensor3 ℝ 4 4 4) 8 := by
  let N : Tensor3 ℝ 4 4 4 := ![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
    s3Bordered l1Core0 0 0, s3Bordered l1Core1 0 0]
  let F₀ (H : ℝ) := s3Bordered (H • l1Block (f₀ 0) (f₁ 0) (f₂ 0) (f₃ 0)) 0 0
  let F₁ (H : ℝ) := s3Bordered (H • l1Block (f₀ 1) (f₁ 1) (f₂ 1) (f₃ 1)) 0 0
  let p (H t : ℝ) := ((N 0 + F₀ H) + t • (N 1 + F₁ H)).det
  let f (H t : ℝ) := H⁻¹ ^ 2 * p H t
  let g (t : ℝ) := -c * (t - r 0) * (t - r 1) * (t - r 2) * (t - r 3)
  have hlim (t : ℝ) : Tendsto (fun H => f H t) atTop (𝓝 (g t)) := by
    have hid (H : ℝ) : (N 0 + F₀ H) + t • (N 1 + F₁ H) =
        s3Bordered ((B 0 + t • B 1) + H • l1Block (f₀ 0 + t * f₀ 1) (f₁ 0 + t * f₁ 1)
          (f₂ 0 + t * f₂ 1) (f₃ 0 + t * f₃ 1)) (u 0 + t • u 1) (v 0 + t • v 1) := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [N, F₀, F₁, s3Bordered, l1Block] <;> ring
    let B0 := B 0 + t • B 1; let u0 := u 0 + t • u 1; let v0 := v 0 + t • v 1
    let C0 := (s3Bordered B0 u0 v0).det
    let C1 := (s3Bordered (B0 + l1Block (f₀ 0 + t * f₀ 1) (f₁ 0 + t * f₁ 1) 0 0) u0 v0).det +
      (s3Bordered (B0 + l1Block 0 0 (f₂ 0 + t * f₂ 1) (f₃ 0 + t * f₃ 1)) u0 v0).det - 2 * C0
    have h1 : Tendsto (fun H : ℝ => H⁻¹ ^ 2 * C0 + H⁻¹ * C1 + g t) atTop (𝓝 (g t)) := by
      simpa using (((tendsto_inv_atTop_zero.pow 2).mul_const C0).add
        (tendsto_inv_atTop_zero.mul_const C1)).add_const (g t)
    apply h1.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
    dsimp [f, p]; rw [hid, l1_s2_det]
    have hf1 := hfac 1 t; simp only [one_mul, mul_one] at hf1
    have hmul : (v0 0 * (f₁ 0 + t * f₁ 1) - v0 1 * (f₀ 0 + t * f₀ 1)) *
        (u0 2 * (f₂ 0 + t * f₂ 1) - u0 1 * (f₃ 0 + t * f₃ 1)) =
        c * (t - r 0) * (t - r 1) * (t - r 2) * (t - r 3) := by
      convert hf1 using 1; dsimp [u0, v0]; ring
    rw [hmul]; dsimp [g, C0, C1, B0, u0, v0]; field_simp [ne_of_gt hH]; ring
  have hYlim : Tendsto (fun H : ℝ => H⁻¹ ^ 2 * (N 1 + F₁ H).det) atTop (𝓝 (-c)) := by
    have hid (H : ℝ) : N 1 + F₁ H = s3Bordered (B 1 + H • l1Block (f₀ 1) (f₁ 1) (f₂ 1) (f₃ 1))
        (u 1) (v 1) := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [N, F₁, s3Bordered, l1Block]
    let C0 := (s3Bordered (B 1) (u 1) (v 1)).det
    let C1 := (s3Bordered (B 1 + l1Block (f₀ 1) (f₁ 1) 0 0) (u 1) (v 1)).det +
      (s3Bordered (B 1 + l1Block 0 0 (f₂ 1) (f₃ 1)) (u 1) (v 1)).det - 2 * C0
    have h1 : Tendsto (fun H : ℝ => H⁻¹ ^ 2 * C0 + H⁻¹ * C1 - c) atTop (𝓝 (-c)) := by
      simpa using (((tendsto_inv_atTop_zero.pow 2).mul_const C0).add
        (tendsto_inv_atTop_zero.mul_const C1)).sub_const c
    apply h1.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
    rw [hid, l1_s2_det]
    have hf0 := hfac 0 1; simp only [zero_mul, zero_add, mul_zero, mul_one, one_mul, sub_zero] at hf0
    rw [hf0]; dsimp [C0, C1]; field_simp [ne_of_gt hH]
  let k : Fin 4 → ℝ → ℝ :=
    ![fun t => -c * (t - r 1) * (t - r 2) * (t - r 3),
      fun t => -c * (t - r 0) * (t - r 2) * (t - r 3),
      fun t => -c * (t - r 0) * (t - r 1) * (t - r 3),
      fun t => -c * (t - r 0) * (t - r 1) * (t - r 2)]
  have hroots := eventually_four_roots_of_simple f (by intro H; dsimp [f, p]; fun_prop)
    g r hr k (fun i => by fin_cases i <;> dsimp [k] <;> fun_prop)
    (fun i => by
      have hne (a b : Fin 4) (h : a ≠ b) : r a - r b ≠ 0 := sub_ne_zero.mpr fun e => h (hr e)
      fin_cases i <;> dsimp [k] <;>
        exact mul_ne_zero (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr hc) (hne _ _ (by decide)))
          (hne _ _ (by decide))) (hne _ _ (by decide)))
    (fun i t => by fin_cases i <;> dsimp [g, k] <;> ring) hlim
  have hreg := hYlim.eventually (eventually_ne_nhds (neg_ne_zero.mpr hc))
  obtain ⟨H, ⟨t, ht, htz⟩, hYne, hH⟩ := (hroots.and (hreg.and (eventually_gt_atTop (0 : ℝ)))).exists
  have hHne : H⁻¹ ^ 2 ≠ 0 := pow_ne_zero 2 (inv_ne_zero (ne_of_gt hH))
  have hYdet : (N 1 + F₁ H).det ≠ 0 := fun h => hYne (by simp [h])
  apply border_principle_hasRankLe (r := 4) (s := 4) N l1GenL l1GenR (F₀ H) (F₁ H)
    l1Core_mem_span.1 l1Core_mem_span.2
    (by simpa [F₀, l1Block] using l1Block_mem_span (H * f₀ 0) (H * f₁ 0) (H * f₂ 0) (H * f₃ 0))
    (by simpa [F₁, l1Block] using l1Block_mem_span (H * f₀ 1) (H * f₁ 1) (H * f₂ 1) (H * f₃ 1))
  exact s3_pencil_rank_le_four_of_affine_distinct_roots (N 0 + F₀ H) (N 1 + F₁ H) hYdet t ht
    (fun i => (mul_eq_zero.mp (htz i)).resolve_left hHne)

private theorem l1_failing_det_formula
    (m₀₀ m₀₁ m₀₂ m₁₂ m₂₂ g₀₀ g₀₁ g₁₀ g₁₁ p₀ p₁ q₀ q₁ c c' a b : ℝ) :
    (s3Bordered !![m₀₀, m₀₁, m₀₂; g₀₀, g₀₁, m₁₂; g₁₀, g₁₁, m₂₂]
      ![c * a + c' * b, b * q₀, b * q₁] ![b * p₀, b * p₁, a]).det =
    -(a * (c * a + c' * b) * (g₀₀ * g₁₁ - g₀₁ * g₁₀) -
      a * b * ((q₁ * g₀₀ - q₀ * g₁₀) * m₀₁ - (q₁ * g₀₁ - q₀ * g₁₁) * m₀₀) +
      b * (c * a + c' * b) * (-m₂₂ * (g₀₀ * p₁ - g₀₁ * p₀) + m₁₂ * (g₁₀ * p₁ - g₁₁ * p₀)) +
      b ^ 2 * (-(p₁ * m₀₀ - p₀ * m₀₁) * (q₁ * m₁₂ - q₀ * m₂₂) +
        m₀₂ * (q₁ * (g₀₀ * p₁ - g₀₁ * p₀) - q₀ * (g₁₀ * p₁ - g₁₁ * p₀)))) := by
  simp only [s3Bordered_det, Matrix.of_apply,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  ring

private def l1FailN (B : Fin 2 → M3) (p₀ p₁ q₀ q₁ c c' : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![s3Bordered (B 0) ![c, 0, 0] ![0, 0, 1],
    s3Bordered (B 1) ![c', q₀, q₁] ![p₀, p₁, 0],
    s3Bordered l1Core0 0 0, s3Bordered l1Core1 0 0]

private theorem l1FailN_det_eval (B : Fin 2 → M3) (p₀ p₁ q₀ q₁ c c' f₀₀ f₀₁ f₁₂ f₂₂ h₀₀ h₀₁ h₁₂ h₂₂ t : ℝ) :
    ((l1FailN B p₀ p₁ q₀ q₁ c c' 0 + s3Bordered (l1Block f₀₀ f₀₁ f₁₂ f₂₂) 0 0) +
     t • (l1FailN B p₀ p₁ q₀ q₁ c c' 1 + s3Bordered (l1Block h₀₀ h₀₁ h₁₂ h₂₂) 0 0)).det =
    -((c + c' * t) * ((B 0 1 0 + t * B 1 1 0) * (B 0 2 1 + t * B 1 2 1) -
        (B 0 1 1 + t * B 1 1 1) * (B 0 2 0 + t * B 1 2 0)) -
      t * ((q₁ * (B 0 1 0 + t * B 1 1 0) - q₀ * (B 0 2 0 + t * B 1 2 0)) * (B 0 0 1 + f₀₁ + t * (B 1 0 1 + h₀₁)) -
           (q₁ * (B 0 1 1 + t * B 1 1 1) - q₀ * (B 0 2 1 + t * B 1 2 1)) * (B 0 0 0 + f₀₀ + t * (B 1 0 0 + h₀₀))) +
      t * (c + c' * t) * (-(B 0 2 2 + f₂₂ + t * (B 1 2 2 + h₂₂)) * ((B 0 1 0 + t * B 1 1 0) * p₁ - (B 0 1 1 + t * B 1 1 1) * p₀) +
           (B 0 1 2 + f₁₂ + t * (B 1 1 2 + h₁₂)) * ((B 0 2 0 + t * B 1 2 0) * p₁ - (B 0 2 1 + t * B 1 2 1) * p₀)) +
      t ^ 2 * (-(p₁ * (B 0 0 0 + f₀₀ + t * (B 1 0 0 + h₀₀)) - p₀ * (B 0 0 1 + f₀₁ + t * (B 1 0 1 + h₀₁))) *
               (q₁ * (B 0 1 2 + f₁₂ + t * (B 1 1 2 + h₁₂)) - q₀ * (B 0 2 2 + f₂₂ + t * (B 1 2 2 + h₂₂))) +
               (B 0 0 2 + t * B 1 0 2) *
                 (q₁ * ((B 0 1 0 + t * B 1 1 0) * p₁ - (B 0 1 1 + t * B 1 1 1) * p₀) -
                  q₀ * ((B 0 2 0 + t * B 1 2 0) * p₁ - (B 0 2 1 + t * B 1 2 1) * p₀)))) := by
  have heq : (l1FailN B p₀ p₁ q₀ q₁ c c' 0 + s3Bordered (l1Block f₀₀ f₀₁ f₁₂ f₂₂) 0 0) +
      t • (l1FailN B p₀ p₁ q₀ q₁ c c' 1 + s3Bordered (l1Block h₀₀ h₀₁ h₁₂ h₂₂) 0 0) =
      s3Bordered !![B 0 0 0 + f₀₀ + t * (B 1 0 0 + h₀₀), B 0 0 1 + f₀₁ + t * (B 1 0 1 + h₀₁), B 0 0 2 + t * B 1 0 2;
                    B 0 1 0 + t * B 1 1 0, B 0 1 1 + t * B 1 1 1, B 0 1 2 + f₁₂ + t * (B 1 1 2 + h₁₂);
                    B 0 2 0 + t * B 1 2 0, B 0 2 1 + t * B 1 2 1, B 0 2 2 + f₂₂ + t * (B 1 2 2 + h₂₂)]
        ![c * 1 + c' * t, t * q₀, t * q₁] ![t * p₀, t * p₁, 1] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [l1FailN, s3Bordered, l1Block]; ring
  rw [heq, l1_failing_det_formula]; ring

private theorem l1FailN_Y_det (B : Fin 2 → M3) (p₀ p₁ q₀ q₁ c c' h₀₀ h₀₁ h₁₂ h₂₂ : ℝ) :
    (l1FailN B p₀ p₁ q₀ q₁ c c' 1 + s3Bordered (l1Block h₀₀ h₀₁ h₁₂ h₂₂) 0 0).det =
    -(c' * (-(B 1 2 2 + h₂₂) * (B 1 1 0 * p₁ - B 1 1 1 * p₀) + (B 1 1 2 + h₁₂) * (B 1 2 0 * p₁ - B 1 2 1 * p₀)) -
      (p₁ * (B 1 0 0 + h₀₀) - p₀ * (B 1 0 1 + h₀₁)) * (q₁ * (B 1 1 2 + h₁₂) - q₀ * (B 1 2 2 + h₂₂)) +
      B 1 0 2 * (q₁ * (B 1 1 0 * p₁ - B 1 1 1 * p₀) - q₀ * (B 1 2 0 * p₁ - B 1 2 1 * p₀))) := by
  have heq : l1FailN B p₀ p₁ q₀ q₁ c c' 1 + s3Bordered (l1Block h₀₀ h₀₁ h₁₂ h₂₂) 0 0 =
      s3Bordered !![B 1 0 0 + h₀₀, B 1 0 1 + h₀₁, B 1 0 2;
                    B 1 1 0, B 1 1 1, B 1 1 2 + h₁₂;
                    B 1 2 0, B 1 2 1, B 1 2 2 + h₂₂]
        ![c * 0 + c' * 1, 1 * q₀, 1 * q₁] ![1 * p₀, 1 * p₁, 0] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [l1FailN, s3Bordered, l1Block]
  rw [heq, l1_failing_det_formula]; ring

private theorem l1_outer_roots_12 (p : ℝ → ℝ → ℝ) (hp : ∀ H, Continuous (p H)) (A : ℝ) (hA : A ≠ 0)
    (hlim : ∀ t, Tendsto (fun H => H⁻¹ ^ 2 * p H t) atTop (𝓝 (A * t ^ 2 * (t - 1) * (t - 2)))) :
    ∀ᶠ H in atTop, ∃ t₁ t₂ : ℝ, 3 / 4 < t₁ ∧ t₁ < 5 / 4 ∧ 7 / 4 < t₂ ∧ p H t₁ = 0 ∧ p H t₂ = 0 := by
  let f (H t : ℝ) := H⁻¹ ^ 2 * p H t
  have hr1 := eventually_root_near_simple f (fun H => by dsimp [f]; fun_prop)
    (fun t => A * t ^ 2 * (t - 1) * (t - 2)) (fun t => A * t ^ 2 * (t - 2)) 1 (by fun_prop)
    (by simpa using mul_ne_zero hA (by norm_num : (1 - 2 : ℝ) ≠ 0)) (fun t => by ring) hlim (by norm_num : (0 : ℝ) < 1 / 4)
  have hr2 := eventually_root_near_simple f (fun H => by dsimp [f]; fun_prop)
    (fun t => A * t ^ 2 * (t - 1) * (t - 2)) (fun t => A * t ^ 2 * (t - 1)) 2 (by fun_prop)
    (by simpa using mul_ne_zero (mul_ne_zero hA (by norm_num : (2 : ℝ) ^ 2 ≠ 0)) (by norm_num : (2 - 1 : ℝ) ≠ 0))
    (fun t => by ring) hlim (by norm_num : (0 : ℝ) < 1 / 4)
  filter_upwards [hr1, hr2, eventually_gt_atTop (0 : ℝ)] with H ⟨t₁, ht₁, hz₁⟩ ⟨t₂, ht₂, hz₂⟩ hH
  have hHne : H⁻¹ ^ 2 ≠ 0 := pow_ne_zero 2 (inv_ne_zero (ne_of_gt hH))
  have h1 := abs_lt.mp ht₁; have h2 := abs_lt.mp ht₂
  exact ⟨t₁, t₂, by linarith, by linarith, by linarith,
    (mul_eq_zero.mp hz₁).resolve_left hHne, (mul_eq_zero.mp hz₂).resolve_left hHne⟩

private theorem l1_fail_close_four (N : Tensor3 ℝ 4 4 4) (h2 : N 2 = s3Bordered l1Core0 0 0)
    (h3 : N 3 = s3Bordered l1Core1 0 0) (f₀₀ f₀₁ f₁₂ f₂₂ h₀₀ h₀₁ h₁₂ h₂₂ : ℝ)
    (hY : (N 1 + s3Bordered (l1Block h₀₀ h₀₁ h₁₂ h₂₂) 0 0).det ≠ 0)
    (r : Fin 4 → ℝ) (hr : Function.Injective r)
    (hz : ∀ i, ((N 0 + s3Bordered (l1Block f₀₀ f₀₁ f₁₂ f₂₂) 0 0) +
      r i • (N 1 + s3Bordered (l1Block h₀₀ h₀₁ h₁₂ h₂₂) 0 0)).det = 0) : HasRankLe N 8 := by
  apply border_principle_hasRankLe (r := 4) (s := 4) N l1GenL l1GenR _ _
    (h2 ▸ l1Core_mem_span.1) (h3 ▸ l1Core_mem_span.2)
    (l1Block_mem_span _ _ _ _) (l1Block_mem_span _ _ _ _)
  exact s3_pencil_rank_le_four_of_affine_distinct_roots _ _ hY r hr hz

private theorem l1_fail_branch_i (B : Fin 2 → M3) (p₀ p₁ q₀ q₁ c c' : ℝ)
    (hp : p₀ ≠ 0 ∨ p₁ ≠ 0) (hq : q₀ ≠ 0 ∨ q₁ ≠ 0) (hc : c ≠ 0)
    (hdet1 : B 0 1 0 * B 0 2 1 - B 0 1 1 * B 0 2 0 ≠ 0) :
    HasRankLe (l1FailN B p₀ p₁ q₀ q₁ c c') 8 := by
  let N := l1FailN B p₀ p₁ q₀ q₁ c c'
  let np := p₀ ^ 2 + p₁ ^ 2; let nq := q₀ ^ 2 + q₁ ^ 2
  have hnp : 0 < np := sum_sq_pos hp; have hnq : 0 < nq := sum_sq_pos hq
  let detG1 := B 0 1 0 * B 0 2 1 - B 0 1 1 * B 0 2 0
  let σ : ℝ := if 0 < c * detG1 then 1 else -1
  have hσc : 0 < σ * (c * detG1) := by
    by_cases hpos : 0 < c * detG1
    · simp [σ, hpos]
    · simp only [σ, hpos, ↓reduceIte, neg_mul, one_mul, Left.neg_pos_iff]
      exact lt_of_le_of_ne (not_lt.mp hpos) (mul_ne_zero hc hdet1)
  have hσne : σ ≠ 0 := by by_cases h : 0 < c * detG1 <;> simp [σ, h]
  let F₀ (H : ℝ) := s3Bordered (l1Block (-H * σ * p₁) (H * σ * p₀) (-2 * H * q₁) (2 * H * q₀)) 0 0
  let F₁ (H : ℝ) := s3Bordered (l1Block (H * σ * p₁) (-H * σ * p₀) (H * q₁) (-H * q₀)) 0 0
  let p (H t : ℝ) := ((N 0 + F₀ H) + t • (N 1 + F₁ H)).det
  let A := σ * np * nq
  have hA : A ≠ 0 := mul_ne_zero (mul_ne_zero hσne hnp.ne') hnq.ne'
  let M0 := 2 * A
  let L1 := (q₁ * B 0 1 0 - q₀ * B 0 2 0) * (σ * p₀) + (q₁ * B 0 1 1 - q₀ * B 0 2 1) * (σ * p₁) +
    c * (2 * q₀ * (B 0 1 0 * p₁ - B 0 1 1 * p₀) + 2 * q₁ * (B 0 2 0 * p₁ - B 0 2 1 * p₀))
  let qloc (z : ℝ) := M0 * z ^ 2 + L1 * z - c * detG1
  have hM0 : M0 ≠ 0 := mul_ne_zero (by norm_num) hA
  have hdisc : 0 < L1 ^ 2 - 4 * M0 * (-c * detG1) := by
    have hpos : 0 < M0 * (c * detG1) := by
      rw [show M0 * (c * detG1) = 2 * np * nq * (σ * (c * detG1)) by dsimp [M0, A]; ring]; positivity
    nlinarith [sq_nonneg L1]
  let sqD := Real.sqrt (L1 ^ 2 - 4 * M0 * (-c * detG1))
  have hsqD : 0 < sqD := Real.sqrt_pos.mpr hdisc
  have hsqD2 : sqD ^ 2 = L1 ^ 2 - 4 * M0 * (-c * detG1) := Real.sq_sqrt hdisc.le
  let s₁ := (-L1 - sqD) / (2 * M0); let s₂ := (-L1 + sqD) / (2 * M0)
  have hsne : s₁ ≠ s₂ := by
    intro heq; dsimp [s₁, s₂] at heq
    have hmul := (div_eq_div_iff (mul_ne_zero (by norm_num) hM0) (mul_ne_zero (by norm_num) hM0)).mp heq
    exact mul_ne_zero hsqD.ne' (mul_ne_zero (by norm_num : (2 : ℝ) ≠ 0) hM0)
      (by linear_combination -hmul / 2)
  have hqloc1 (z : ℝ) : qloc z = (z - s₁) * (M0 * (z - s₂)) := by
    dsimp [qloc, s₁, s₂]; field_simp [hM0]; nlinarith [hsqD2]
  have hqloc2 (z : ℝ) : qloc z = (z - s₂) * (M0 * (z - s₁)) := by
    rw [hqloc1]; ring
  have hf_lim (t : ℝ) : Tendsto (fun H => H⁻¹ ^ 2 * p H t) atTop (𝓝 (A * t ^ 2 * (t - 1) * (t - 2))) := by
    let C0 := p 0 t; let C1 := p 1 t - A * t ^ 2 * (t - 1) * (t - 2) - C0
    have h1 : Tendsto (fun H : ℝ => A * t ^ 2 * (t - 1) * (t - 2) + H⁻¹ * C1 + H⁻¹ ^ 2 * C0)
        atTop (𝓝 (A * t ^ 2 * (t - 1) * (t - 2))) := by
      simpa using (tendsto_const_nhds.add (tendsto_inv_atTop_zero.mul_const C1)).add
        ((tendsto_inv_atTop_zero.pow 2).mul_const C0)
    apply h1.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
    dsimp [p, N, F₀, F₁, C0, C1]; rw [l1FailN_det_eval, l1FailN_det_eval, l1FailN_det_eval]
    dsimp [A, np, nq]; field_simp [ne_of_gt hH]; ring
  have hFloc_lim (z : ℝ) : Tendsto (fun H => p H (z / H)) atTop (𝓝 (qloc z)) := by
    let φ (u : ℝ) : ℝ :=
      -((c + c' * (z * u)) * ((B 0 1 0 + z * u * B 1 1 0) * (B 0 2 1 + z * u * B 1 2 1) -
          (B 0 1 1 + z * u * B 1 1 1) * (B 0 2 0 + z * u * B 1 2 0)) -
        z * ((q₁ * (B 0 1 0 + z * u * B 1 1 0) - q₀ * (B 0 2 0 + z * u * B 1 2 0)) *
               (u * B 0 0 1 + σ * p₀ + z * u ^ 2 * B 1 0 1 - z * u * σ * p₀) -
             (q₁ * (B 0 1 1 + z * u * B 1 1 1) - q₀ * (B 0 2 1 + z * u * B 1 2 1)) *
               (u * B 0 0 0 - σ * p₁ + z * u ^ 2 * B 1 0 0 + z * u * σ * p₁)) +
        z * (c + c' * (z * u)) *
          (-(u * B 0 2 2 + 2 * q₀ + z * u ^ 2 * B 1 2 2 - z * u * q₀) *
              ((B 0 1 0 + z * u * B 1 1 0) * p₁ - (B 0 1 1 + z * u * B 1 1 1) * p₀) +
            (u * B 0 1 2 - 2 * q₁ + z * u ^ 2 * B 1 1 2 + z * u * q₁) *
              ((B 0 2 0 + z * u * B 1 2 0) * p₁ - (B 0 2 1 + z * u * B 1 2 1) * p₀)) +
        z ^ 2 * (-(p₁ * (u * B 0 0 0 - σ * p₁ + z * u ^ 2 * B 1 0 0 + z * u * σ * p₁) -
                   p₀ * (u * B 0 0 1 + σ * p₀ + z * u ^ 2 * B 1 0 1 - z * u * σ * p₀)) *
                 (q₁ * (u * B 0 1 2 - 2 * q₁ + z * u ^ 2 * B 1 1 2 + z * u * q₁) -
                  q₀ * (u * B 0 2 2 + 2 * q₀ + z * u ^ 2 * B 1 2 2 - z * u * q₀)) +
                 u ^ 2 * (B 0 0 2 + z * u * B 1 0 2) *
                   (q₁ * ((B 0 1 0 + z * u * B 1 1 0) * p₁ - (B 0 1 1 + z * u * B 1 1 1) * p₀) -
                    q₀ * ((B 0 2 0 + z * u * B 1 2 0) * p₁ - (B 0 2 1 + z * u * B 1 2 1) * p₀))))
    have hφ0 : φ 0 = qloc z := by dsimp [φ, qloc, M0, A, L1, detG1, np, nq]; ring
    have h1 : Tendsto (fun H : ℝ => φ H⁻¹) atTop (𝓝 (qloc z)) :=
      hφ0 ▸ ((by dsimp [φ]; fun_prop : Continuous φ).continuousAt.tendsto.comp tendsto_inv_atTop_zero)
    apply h1.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
    dsimp [p, N, F₀, F₁, φ]; rw [l1FailN_det_eval]; field_simp [ne_of_gt hH]; ring
  have hY_lim : Tendsto (fun H : ℝ => H⁻¹ ^ 2 * (N 1 + F₁ H).det) atTop (𝓝 A) := by
    let C0 := (N 1 + F₁ 0).det; let C1 := (N 1 + F₁ 1).det - A - C0
    have h1 : Tendsto (fun H : ℝ => A + H⁻¹ * C1 + H⁻¹ ^ 2 * C0) atTop (𝓝 A) := by
      simpa using (tendsto_const_nhds.add (tendsto_inv_atTop_zero.mul_const C1)).add
        ((tendsto_inv_atTop_zero.pow 2).mul_const C0)
    apply h1.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
    dsimp [N, F₁, C0, C1]; rw [l1FailN_Y_det, l1FailN_Y_det, l1FailN_Y_det]
    dsimp [A, np, nq]; field_simp [ne_of_gt hH]; ring
  let δ := |s₁ - s₂| / 3
  have hδ : 0 < δ := div_pos (abs_pos.mpr (sub_ne_zero.mpr hsne)) (by norm_num)
  have h3δ : 3 * δ = |s₁ - s₂| := by dsimp [δ]; ring
  have hout := l1_outer_roots_12 p (fun H => by dsimp [p]; fun_prop) A hA hf_lim
  have hs1 := eventually_root_near_simple (fun H z => p H (z / H)) (fun H => by dsimp [p]; fun_prop)
    qloc (fun z => M0 * (z - s₂)) s₁ (by fun_prop) (mul_ne_zero hM0 (sub_ne_zero.mpr hsne)) hqloc1 hFloc_lim hδ
  have hs2 := eventually_root_near_simple (fun H z => p H (z / H)) (fun H => by dsimp [p]; fun_prop)
    qloc (fun z => M0 * (z - s₁)) s₂ (by fun_prop) (mul_ne_zero hM0 (sub_ne_zero.mpr hsne.symm)) hqloc2 hFloc_lim hδ
  let C := |s₁| + |s₂| + δ
  have hsm : ∀ᶠ H : ℝ in atTop, H⁻¹ * C < 1 / 2 :=
    (by simpa using tendsto_inv_atTop_zero.mul_const C : Tendsto (fun H : ℝ => H⁻¹ * C) atTop (𝓝 0)).eventually
      (isOpen_Iio.mem_nhds (by norm_num))
  have hreg := hY_lim.eventually (eventually_ne_nhds hA)
  obtain ⟨H, ⟨t₁, t₂, ht1a, ht1b, ht2a, hp1, hp2⟩, ⟨z₁, hz₁, hqz₁⟩, ⟨z₂, hz₂, hqz₂⟩, hsmall, hYn, hH⟩ :=
    (hout.and (hs1.and (hs2.and (hsm.and (hreg.and (eventually_gt_atTop (0 : ℝ))))))).exists
  have hYne : (N 1 + F₁ H).det ≠ 0 := fun h => hYn (by rw [h, mul_zero])
  have hbz (z s : ℝ) (hz : |z - s| < δ) (hs : |s| ≤ |s₁| + |s₂|) : |z / H| < 1 / 2 := by
    have hzC : |z| < C := by have := abs_sub_le z s 0; simp only [sub_zero] at this; dsimp [C]; linarith
    rw [abs_div, abs_of_pos hH]
    calc |z| / H < C / H := (div_lt_div_iff_of_pos_right hH).mpr hzC
      _ < 1 / 2 := by rw [div_eq_mul_inv, mul_comm]; exact hsmall
  have h1 := abs_lt.mp (hbz z₁ s₁ hz₁ (by linarith [abs_nonneg s₂]))
  have h2 := abs_lt.mp (hbz z₂ s₂ hz₂ (by linarith [abs_nonneg s₁]))
  have hz12 : z₁ / H ≠ z₂ / H := fun heq => by
    have hze := (div_left_inj₀ (ne_of_gt hH)).mp heq
    have htri : |s₁ - s₂| ≤ |z₁ - s₁| + |z₂ - s₂| := by
      rw [hze, abs_sub_comm z₂ s₁]; exact abs_sub_le s₁ z₂ s₂
    linarith
  refine l1_fail_close_four N rfl rfl (-H * σ * p₁) (H * σ * p₀) (-2 * H * q₁) (2 * H * q₀)
    (H * σ * p₁) (-H * σ * p₀) (H * q₁) (-H * q₀) hYne ![t₁, t₂, z₁ / H, z₂ / H] ?_ ?_
  · exact injective_fin4_of_ne (ne_of_lt (by linarith)) (ne_of_gt (by linarith))
      (ne_of_gt (by linarith)) (ne_of_gt (by linarith)) (ne_of_gt (by linarith)) hz12
  · intro i; fin_cases i
    · exact hp1
    · exact hp2
    · exact hqz₁
    · exact hqz₂

private theorem l1_fail_branch_ii (B : Fin 2 → M3) (p₀ p₁ q₀ q₁ c c' : ℝ)
    (hp : p₀ ≠ 0 ∨ p₁ ≠ 0) (hq : q₀ ≠ 0 ∨ q₁ ≠ 0) (hc : c ≠ 0)
    (hdet1 : B 0 1 0 * B 0 2 1 - B 0 1 1 * B 0 2 0 = 0)
    (hnotqp : (q₁ * B 0 1 0 - q₀ * B 0 2 0) ≠ 0 ∨ (q₁ * B 0 1 1 - q₀ * B 0 2 1) ≠ 0 ∨
              (B 0 1 0 * p₁ - B 0 1 1 * p₀) ≠ 0 ∨ (B 0 2 0 * p₁ - B 0 2 1 * p₀) ≠ 0) :
    HasRankLe (l1FailN B p₀ p₁ q₀ q₁ c c') 8 := by
  let N := l1FailN B p₀ p₁ q₀ q₁ c c'
  let np := p₀ ^ 2 + p₁ ^ 2; let nq := q₀ ^ 2 + q₁ ^ 2
  have hnp : 0 < np := sum_sq_pos hp; have hnq : 0 < nq := sum_sq_pos hq
  let a0 := q₁ * B 0 1 0 - q₀ * B 0 2 0; let a1 := q₁ * B 0 1 1 - q₀ * B 0 2 1
  let b0 := B 0 1 0 * p₁ - B 0 1 1 * p₀; let b1 := B 0 2 0 * p₁ - B 0 2 1 * p₀
  let L1fun (u₀ u₁ v₀ v₁ : ℝ) := -(a0 * u₁ - a1 * u₀) + c * (-v₁ * b0 + v₀ * b1)
  have hex_uv : ∃ u₀ u₁ v₀ v₁ : ℝ, p₁ * u₀ - p₀ * u₁ ≠ 0 ∧ q₁ * v₀ - q₀ * v₁ ≠ 0 ∧
      L1fun u₀ u₁ v₀ v₁ ≠ 0 := by
    by_cases hbase : L1fun p₁ (-p₀) q₁ (-q₀) ≠ 0
    · exact ⟨p₁, -p₀, q₁, -q₀, by dsimp [np] at hnp; linarith, by dsimp [nq] at hnq; linarith, hbase⟩
    push Not at hbase
    obtain ⟨du₀, du₁, dv₀, dv₁, hL⟩ : ∃ du₀ du₁ dv₀ dv₁ : ℝ, L1fun du₀ du₁ dv₀ dv₁ ≠ 0 := by
      rcases hnotqp with h | h | h | h
      · exact ⟨0, 1, 0, 0, fun h0 => h (by dsimp [L1fun, a0] at h0; linarith)⟩
      · exact ⟨1, 0, 0, 0, fun h0 => h (by dsimp [L1fun, a1] at h0; linarith)⟩
      · exact ⟨0, 0, 0, 1, fun h0 => mul_ne_zero hc h (by dsimp [L1fun, b0] at h0; linarith)⟩
      · exact ⟨0, 0, 1, 0, fun h0 => mul_ne_zero hc h (by dsimp [L1fun, b1] at h0; linarith)⟩
    let ε : ℝ := min (np / (2 * (|p₁ * du₀ - p₀ * du₁| + 1))) (nq / (2 * (|q₁ * dv₀ - q₀ * dv₁| + 1)))
    have hε : 0 < ε := lt_min (div_pos hnp (by positivity)) (div_pos hnq (by positivity))
    have hbd (n d : ℝ) (hn : 0 < n) (hle : ε ≤ n / (2 * (|d| + 1))) : n + ε * d ≠ 0 := by
      have hpos : 0 < |d| + 1 := by positivity
      have h1 : |ε * d| ≤ n / 2 := by
        rw [abs_mul, abs_of_pos hε]
        calc ε * |d| ≤ (n / (2 * (|d| + 1))) * (|d| + 1) := by nlinarith [abs_nonneg d, hε]
          _ = n / 2 := by field_simp [hpos.ne']
      linarith [(abs_le.mp h1).1]
    refine ⟨p₁ + ε * du₀, -p₀ + ε * du₁, q₁ + ε * dv₀, -q₀ + ε * dv₁, ?_, ?_, ?_⟩
    · rw [show p₁ * (p₁ + ε * du₀) - p₀ * (-p₀ + ε * du₁) = np + ε * (p₁ * du₀ - p₀ * du₁) by dsimp [np]; ring]
      exact hbd np _ hnp (min_le_left _ _)
    · rw [show q₁ * (q₁ + ε * dv₀) - q₀ * (-q₀ + ε * dv₁) = nq + ε * (q₁ * dv₀ - q₀ * dv₁) by dsimp [nq]; ring]
      exact hbd nq _ hnq (min_le_right _ _)
    · rw [show L1fun (p₁ + ε * du₀) (-p₀ + ε * du₁) (q₁ + ε * dv₀) (-q₀ + ε * dv₁) =
          L1fun p₁ (-p₀) q₁ (-q₀) + ε * L1fun du₀ du₁ dv₀ dv₁ by dsimp [L1fun]; ring, hbase, zero_add]
      exact mul_ne_zero hε.ne' hL
  obtain ⟨u₀, u₁, v₀, v₁, hpu, hqv, hL1⟩ := hex_uv
  let αp := p₁ * u₀ - p₀ * u₁; let αq := q₁ * v₀ - q₀ * v₁; let L1 := L1fun u₀ u₁ v₀ v₁
  let F₀ (H : ℝ) := s3Bordered (l1Block (H * u₀) (H * u₁) (H * v₀) (H * v₁)) 0 0
  let F₁ (H : ℝ) := s3Bordered (l1Block (-H * u₀) (-H * u₁) (-H * v₀ / 2) (-H * v₁ / 2)) 0 0
  let p (H t : ℝ) := ((N 0 + F₀ H) + t • (N 1 + F₁ H)).det
  have hp0 (H : ℝ) : p H 0 = 0 := by
    dsimp [p, N, F₀, F₁]; rw [l1FailN_det_eval]; linear_combination -c * hdet1
  let detG2 := B 1 1 0 * B 1 2 1 - B 1 1 1 * B 1 2 0
  let Q (H t : ℝ) : ℝ :=
    -((c + c' * t) * (B 0 1 0 * B 1 2 1 + B 1 1 0 * B 0 2 1 - B 0 1 1 * B 1 2 0 - B 1 1 1 * B 0 2 0 + t * detG2) -
      ((q₁ * (B 0 1 0 + t * B 1 1 0) - q₀ * (B 0 2 0 + t * B 1 2 0)) * (B 0 0 1 + H * u₁ + t * (B 1 0 1 - H * u₁)) -
       (q₁ * (B 0 1 1 + t * B 1 1 1) - q₀ * (B 0 2 1 + t * B 1 2 1)) * (B 0 0 0 + H * u₀ + t * (B 1 0 0 - H * u₀))) +
      (c + c' * t) * (-(B 0 2 2 + H * v₁ + t * (B 1 2 2 - H * v₁ / 2)) * ((B 0 1 0 + t * B 1 1 0) * p₁ - (B 0 1 1 + t * B 1 1 1) * p₀) +
       (B 0 1 2 + H * v₀ + t * (B 1 1 2 - H * v₀ / 2)) * ((B 0 2 0 + t * B 1 2 0) * p₁ - (B 0 2 1 + t * B 1 2 1) * p₀)) +
      t * (-(p₁ * (B 0 0 0 + H * u₀ + t * (B 1 0 0 - H * u₀)) - p₀ * (B 0 0 1 + H * u₁ + t * (B 1 0 1 - H * u₁))) *
           (q₁ * (B 0 1 2 + H * v₀ + t * (B 1 1 2 - H * v₀ / 2)) - q₀ * (B 0 2 2 + H * v₁ + t * (B 1 2 2 - H * v₁ / 2))) +
           (B 0 0 2 + t * B 1 0 2) *
             (q₁ * ((B 0 1 0 + t * B 1 1 0) * p₁ - (B 0 1 1 + t * B 1 1 1) * p₀) -
              q₀ * ((B 0 2 0 + t * B 1 2 0) * p₁ - (B 0 2 1 + t * B 1 2 1) * p₀))))
  have hp_eq (H t : ℝ) : p H t = t * Q H t := by
    dsimp [p, N, F₀, F₁, Q]; rw [l1FailN_det_eval]; dsimp [detG2]; linear_combination -(c + c' * t) * hdet1
  let A := αp * αq / 2
  have hA : A ≠ 0 := div_ne_zero (mul_ne_zero hpu hqv) (by norm_num)
  have hf_lim (t : ℝ) : Tendsto (fun H => H⁻¹ ^ 2 * p H t) atTop (𝓝 (A * t ^ 2 * (t - 1) * (t - 2))) := by
    let C0 := p 0 t; let C1 := p 1 t - A * t ^ 2 * (t - 1) * (t - 2) - C0
    have h1 : Tendsto (fun H : ℝ => A * t ^ 2 * (t - 1) * (t - 2) + H⁻¹ * C1 + H⁻¹ ^ 2 * C0)
        atTop (𝓝 (A * t ^ 2 * (t - 1) * (t - 2))) := by
      simpa using (tendsto_const_nhds.add (tendsto_inv_atTop_zero.mul_const C1)).add
        ((tendsto_inv_atTop_zero.pow 2).mul_const C0)
    apply h1.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
    dsimp [p, N, F₀, F₁, C0, C1]; rw [l1FailN_det_eval, l1FailN_det_eval, l1FailN_det_eval]
    dsimp [A, αp, αq]; field_simp [ne_of_gt hH]; ring
  have hQloc_lim (z : ℝ) : Tendsto (fun H => H⁻¹ * Q H (z / H)) atTop (𝓝 (-L1 + αp * αq * z)) := by
    let ψ (u : ℝ) : ℝ :=
      -(u * (c + c' * (z * u)) * (B 0 1 0 * B 1 2 1 + B 1 1 0 * B 0 2 1 - B 0 1 1 * B 1 2 0 - B 1 1 1 * B 0 2 0 + z * u * detG2) -
        ((q₁ * (B 0 1 0 + z * u * B 1 1 0) - q₀ * (B 0 2 0 + z * u * B 1 2 0)) * (u * B 0 0 1 + u₁ + z * u ^ 2 * B 1 0 1 - z * u * u₁) -
         (q₁ * (B 0 1 1 + z * u * B 1 1 1) - q₀ * (B 0 2 1 + z * u * B 1 2 1)) * (u * B 0 0 0 + u₀ + z * u ^ 2 * B 1 0 0 - z * u * u₀)) +
        (c + c' * (z * u)) * (-(u * B 0 2 2 + v₁ + z * u ^ 2 * B 1 2 2 - z * u * v₁ / 2) *
            ((B 0 1 0 + z * u * B 1 1 0) * p₁ - (B 0 1 1 + z * u * B 1 1 1) * p₀) +
          (u * B 0 1 2 + v₀ + z * u ^ 2 * B 1 1 2 - z * u * v₀ / 2) *
            ((B 0 2 0 + z * u * B 1 2 0) * p₁ - (B 0 2 1 + z * u * B 1 2 1) * p₀)) +
        z * (-(p₁ * (u * B 0 0 0 + u₀ + z * u ^ 2 * B 1 0 0 - z * u * u₀) -
               p₀ * (u * B 0 0 1 + u₁ + z * u ^ 2 * B 1 0 1 - z * u * u₁)) *
             (q₁ * (u * B 0 1 2 + v₀ + z * u ^ 2 * B 1 1 2 - z * u * v₀ / 2) -
              q₀ * (u * B 0 2 2 + v₁ + z * u ^ 2 * B 1 2 2 - z * u * v₁ / 2)) +
             u ^ 2 * (B 0 0 2 + z * u * B 1 0 2) *
               (q₁ * ((B 0 1 0 + z * u * B 1 1 0) * p₁ - (B 0 1 1 + z * u * B 1 1 1) * p₀) -
                q₀ * ((B 0 2 0 + z * u * B 1 2 0) * p₁ - (B 0 2 1 + z * u * B 1 2 1) * p₀))))
    have hψ0 : ψ 0 = -L1 + αp * αq * z := by dsimp [ψ, L1, L1fun, a0, a1, b0, b1, αp, αq]; ring
    have h1 : Tendsto (fun H : ℝ => ψ H⁻¹) atTop (𝓝 (-L1 + αp * αq * z)) :=
      hψ0 ▸ ((by dsimp [ψ]; fun_prop : Continuous ψ).continuousAt.tendsto.comp tendsto_inv_atTop_zero)
    apply h1.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
    dsimp [Q, ψ]; field_simp [ne_of_gt hH]; ring
  have hY_lim : Tendsto (fun H : ℝ => H⁻¹ ^ 2 * (N 1 + F₁ H).det) atTop (𝓝 A) := by
    let C0 := (N 1 + F₁ 0).det; let C1 := (N 1 + F₁ 1).det - A - C0
    have h1 : Tendsto (fun H : ℝ => A + H⁻¹ * C1 + H⁻¹ ^ 2 * C0) atTop (𝓝 A) := by
      simpa using (tendsto_const_nhds.add (tendsto_inv_atTop_zero.mul_const C1)).add
        ((tendsto_inv_atTop_zero.pow 2).mul_const C0)
    apply h1.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
    dsimp [N, F₁, C0, C1]; rw [l1FailN_Y_det, l1FailN_Y_det, l1FailN_Y_det]
    dsimp [A, αp, αq]; field_simp [ne_of_gt hH]; ring
  let z₀ := L1 / (αp * αq)
  have hz₀ : z₀ ≠ 0 := div_ne_zero hL1 (mul_ne_zero hpu hqv)
  let δ := |z₀| / 2
  have hδ : 0 < δ := div_pos (abs_pos.mpr hz₀) (by norm_num)
  have hout := l1_outer_roots_12 p (fun H => by dsimp [p]; fun_prop) A hA hf_lim
  have hrl := eventually_root_near_simple (fun H z => H⁻¹ * Q H (z / H)) (fun H => by dsimp [Q]; fun_prop)
    (fun z => -L1 + αp * αq * z) (fun _ => αp * αq) z₀ (by fun_prop) (mul_ne_zero hpu hqv)
    (fun z => by
      have hα : αp * αq ≠ 0 := mul_ne_zero hpu hqv
      have hz0 : (αp * αq) * z₀ = L1 := mul_div_cancel₀ _ hα
      linear_combination hz0) hQloc_lim hδ
  let C := |z₀| + δ
  have hsm : ∀ᶠ H : ℝ in atTop, H⁻¹ * C < 1 / 2 :=
    (by simpa using tendsto_inv_atTop_zero.mul_const C : Tendsto (fun H : ℝ => H⁻¹ * C) atTop (𝓝 0)).eventually
      (isOpen_Iio.mem_nhds (by norm_num))
  have hreg := hY_lim.eventually (eventually_ne_nhds hA)
  obtain ⟨H, ⟨t₁, t₂, ht1a, ht1b, ht2a, hp1, hp2⟩, ⟨z, hzz, hqz⟩, hsmall, hYn, hH⟩ :=
    (hout.and (hrl.and (hsm.and (hreg.and (eventually_gt_atTop (0 : ℝ)))))).exists
  have hYne : (N 1 + F₁ H).det ≠ 0 := fun h => hYn (by rw [h, mul_zero])
  have hz_ne0 : z ≠ 0 := fun h0 => by
    subst h0; simp only [zero_sub, abs_neg] at hzz; dsimp [δ] at hzz; linarith [abs_pos.mpr hz₀]
  have hz_small : |z / H| < 1 / 2 := by
    have hzC : |z| < C := by have := abs_sub_le z z₀ 0; simp only [sub_zero] at this; dsimp [C]; linarith
    rw [abs_div, abs_of_pos hH]
    calc |z| / H < C / H := (div_lt_div_iff_of_pos_right hH).mpr hzC
      _ < 1 / 2 := by rw [div_eq_mul_inv, mul_comm]; exact hsmall
  have hbz := abs_lt.mp hz_small
  have hdiv_ne : z / H ≠ 0 := div_ne_zero hz_ne0 (ne_of_gt hH)
  refine l1_fail_close_four N rfl rfl (H * u₀) (H * u₁) (H * v₀) (H * v₁)
    (-H * u₀) (-H * u₁) (-H * v₀ / 2) (-H * v₁ / 2) hYne ![0, z / H, t₁, t₂] ?_ ?_
  · exact injective_fin4_of_ne hdiv_ne.symm (ne_of_lt (by linarith)) (ne_of_lt (by linarith))
      (ne_of_lt (by linarith)) (ne_of_lt (by linarith)) (ne_of_lt (by linarith))
  · intro i; fin_cases i
    · exact hp0 H
    · change p H (z / H) = 0
      rw [hp_eq, (mul_eq_zero.mp hqz).resolve_left (inv_ne_zero (ne_of_gt hH)), mul_zero]
    · exact hp1
    · exact hp2

private theorem l1_fail_branch_iii (B : Fin 2 → M3) (p₀ p₁ q₀ q₁ c c' γ : ℝ)
    (hp : p₀ ≠ 0 ∨ p₁ ≠ 0) (hq : q₀ ≠ 0 ∨ q₁ ≠ 0) (hc : c ≠ 0) (hγ : γ ≠ 0)
    (hΓ1 : B 0 1 0 = γ * q₀ * p₀ ∧ B 0 1 1 = γ * q₀ * p₁ ∧ B 0 2 0 = γ * q₁ * p₀ ∧ B 0 2 1 = γ * q₁ * p₁)
    (hζ₂ : q₁ * (B 1 1 0 * p₁ - B 1 1 1 * p₀) - q₀ * (B 1 2 0 * p₁ - B 1 2 1 * p₀) ≠ 0) :
    HasRankLe (l1FailN B p₀ p₁ q₀ q₁ c c') 8 := by
  let N := l1FailN B p₀ p₁ q₀ q₁ c c'
  let np := p₀ ^ 2 + p₁ ^ 2; let nq := q₀ ^ 2 + q₁ ^ 2
  have hnp : 0 < np := sum_sq_pos hp; have hnq : 0 < nq := sum_sq_pos hq
  let A := np * nq; have hA : A ≠ 0 := mul_ne_zero hnp.ne' hnq.ne'
  let detG2 := B 1 1 0 * B 1 2 1 - B 1 1 1 * B 1 2 0
  let ζ₂ := q₁ * (B 1 1 0 * p₁ - B 1 1 1 * p₀) - q₀ * (B 1 2 0 * p₁ - B 1 2 1 * p₀)
  let F₀ (H : ℝ) := s3Bordered (l1Block (-H * p₁) (H * p₀) (-2 * H * q₁) (2 * H * q₀)) 0 0
  let F₁ (H : ℝ) := s3Bordered (l1Block (H * p₁) (-H * p₀) (H * q₁) (-H * q₀)) 0 0
  let p (H t : ℝ) := ((N 0 + F₀ H) + t • (N 1 + F₁ H)).det
  have hp0 (H : ℝ) : p H 0 = 0 := by
    dsimp [p, N, F₀, F₁]; rw [l1FailN_det_eval, hΓ1.1, hΓ1.2.1, hΓ1.2.2.1, hΓ1.2.2.2]; ring
  let Q (H t : ℝ) : ℝ :=
    -((c + c' * t) * (γ * ζ₂ + t * detG2) -
      ((q₁ * B 1 1 0 - q₀ * B 1 2 0) * t * (B 0 0 1 + H * p₀ + t * (B 1 0 1 - H * p₀)) -
       (q₁ * B 1 1 1 - q₀ * B 1 2 1) * t * (B 0 0 0 - H * p₁ + t * (B 1 0 0 + H * p₁))) +
      (c + c' * t) * t * (-(B 0 2 2 + 2 * H * q₀ + t * (B 1 2 2 - H * q₀)) * (B 1 1 0 * p₁ - B 1 1 1 * p₀) +
       (B 0 1 2 - 2 * H * q₁ + t * (B 1 1 2 + H * q₁)) * (B 1 2 0 * p₁ - B 1 2 1 * p₀)) +
      t * (-(p₁ * (B 0 0 0 - H * p₁ + t * (B 1 0 0 + H * p₁)) - p₀ * (B 0 0 1 + H * p₀ + t * (B 1 0 1 - H * p₀))) *
           (q₁ * (B 0 1 2 - 2 * H * q₁ + t * (B 1 1 2 + H * q₁)) - q₀ * (B 0 2 2 + 2 * H * q₀ + t * (B 1 2 2 - H * q₀))) +
           (B 0 0 2 + t * B 1 0 2) * t * ζ₂))
  have hp_eq (H t : ℝ) : p H t = t * Q H t := by
    dsimp [p, N, F₀, F₁, Q]; rw [l1FailN_det_eval, hΓ1.1, hΓ1.2.1, hΓ1.2.2.1, hΓ1.2.2.2]
    dsimp [detG2, ζ₂]; ring
  have hf_lim (t : ℝ) : Tendsto (fun H => H⁻¹ ^ 2 * p H t) atTop (𝓝 (A * t ^ 2 * (t - 1) * (t - 2))) := by
    let C0 := p 0 t; let C1 := p 1 t - A * t ^ 2 * (t - 1) * (t - 2) - C0
    have h1 : Tendsto (fun H : ℝ => A * t ^ 2 * (t - 1) * (t - 2) + H⁻¹ * C1 + H⁻¹ ^ 2 * C0)
        atTop (𝓝 (A * t ^ 2 * (t - 1) * (t - 2))) := by
      simpa using (tendsto_const_nhds.add (tendsto_inv_atTop_zero.mul_const C1)).add
        ((tendsto_inv_atTop_zero.pow 2).mul_const C0)
    apply h1.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
    dsimp [p, N, F₀, F₁, C0, C1]; rw [l1FailN_det_eval, l1FailN_det_eval, l1FailN_det_eval]
    dsimp [A, np, nq]; field_simp [ne_of_gt hH]; ring
  have hQloc_lim (z : ℝ) : Tendsto (fun H => Q H (z / H ^ 2)) atTop (𝓝 (-c * γ * ζ₂ + 2 * A * z)) := by
    let ψ (u : ℝ) : ℝ :=
      -((c + c' * (z * u ^ 2)) * (γ * ζ₂ + z * u ^ 2 * detG2) -
        ((q₁ * B 1 1 0 - q₀ * B 1 2 0) * (z * u ^ 2 * B 0 0 1 + z * u * p₀ + z ^ 2 * u ^ 4 * B 1 0 1 - z ^ 2 * u ^ 3 * p₀) -
         (q₁ * B 1 1 1 - q₀ * B 1 2 1) * (z * u ^ 2 * B 0 0 0 - z * u * p₁ + z ^ 2 * u ^ 4 * B 1 0 0 + z ^ 2 * u ^ 3 * p₁)) +
        (c + c' * (z * u ^ 2)) *
          (-(z * u ^ 2 * B 0 2 2 + 2 * z * u * q₀ + z ^ 2 * u ^ 4 * B 1 2 2 - z ^ 2 * u ^ 3 * q₀) * (B 1 1 0 * p₁ - B 1 1 1 * p₀) +
           (z * u ^ 2 * B 0 1 2 - 2 * z * u * q₁ + z ^ 2 * u ^ 4 * B 1 1 2 + z ^ 2 * u ^ 3 * q₁) * (B 1 2 0 * p₁ - B 1 2 1 * p₀)) +
        z * (-(p₁ * (u * B 0 0 0 - p₁ + z * u ^ 3 * B 1 0 0 + z * u ^ 2 * p₁) -
               p₀ * (u * B 0 0 1 + p₀ + z * u ^ 3 * B 1 0 1 - z * u ^ 2 * p₀)) *
             (q₁ * (u * B 0 1 2 - 2 * q₁ + z * u ^ 3 * B 1 1 2 + z * u ^ 2 * q₁) -
              q₀ * (u * B 0 2 2 + 2 * q₀ + z * u ^ 3 * B 1 2 2 - z * u ^ 2 * q₀)) +
             u ^ 4 * z * (B 0 0 2 + z * u ^ 2 * B 1 0 2) * ζ₂))
    have hψ0 : ψ 0 = -c * γ * ζ₂ + 2 * A * z := by dsimp [ψ, A, np, nq]; ring
    have h1 : Tendsto (fun H : ℝ => ψ H⁻¹) atTop (𝓝 (-c * γ * ζ₂ + 2 * A * z)) :=
      hψ0 ▸ ((by dsimp [ψ]; fun_prop : Continuous ψ).continuousAt.tendsto.comp tendsto_inv_atTop_zero)
    apply h1.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
    dsimp [Q, ψ]; field_simp [ne_of_gt hH]; ring
  have hY_lim : Tendsto (fun H : ℝ => H⁻¹ ^ 2 * (N 1 + F₁ H).det) atTop (𝓝 A) := by
    let C0 := (N 1 + F₁ 0).det; let C1 := (N 1 + F₁ 1).det - A - C0
    have h1 : Tendsto (fun H : ℝ => A + H⁻¹ * C1 + H⁻¹ ^ 2 * C0) atTop (𝓝 A) := by
      simpa using (tendsto_const_nhds.add (tendsto_inv_atTop_zero.mul_const C1)).add
        ((tendsto_inv_atTop_zero.pow 2).mul_const C0)
    apply h1.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
    dsimp [N, F₁, C0, C1]; rw [l1FailN_Y_det, l1FailN_Y_det, l1FailN_Y_det]
    dsimp [A, np, nq]; field_simp [ne_of_gt hH]; ring
  let z₀ := (c * γ * ζ₂) / (2 * A)
  have hz₀ : z₀ ≠ 0 := div_ne_zero (mul_ne_zero (mul_ne_zero hc hγ) hζ₂) (mul_ne_zero (by norm_num) hA)
  let δ := |z₀| / 2
  have hδ : 0 < δ := div_pos (abs_pos.mpr hz₀) (by norm_num)
  have hout := l1_outer_roots_12 p (fun H => by dsimp [p]; fun_prop) A hA hf_lim
  have hrl := eventually_root_near_simple (fun H z => Q H (z / H ^ 2)) (fun H => by dsimp [Q]; fun_prop)
    (fun z => -c * γ * ζ₂ + 2 * A * z) (fun _ => 2 * A) z₀ (by fun_prop) (mul_ne_zero (by norm_num) hA)
    (fun z => by
      have hz0 : (2 * A) * z₀ = c * γ * ζ₂ := mul_div_cancel₀ _ (mul_ne_zero (by norm_num) hA)
      linear_combination hz0) hQloc_lim hδ
  let C := |z₀| + δ
  have hsm : ∀ᶠ H : ℝ in atTop, H⁻¹ ^ 2 * C < 1 / 2 :=
    (by simpa using (tendsto_inv_atTop_zero.pow 2).mul_const C :
      Tendsto (fun H : ℝ => H⁻¹ ^ 2 * C) atTop (𝓝 0)).eventually (isOpen_Iio.mem_nhds (by norm_num))
  have hreg := hY_lim.eventually (eventually_ne_nhds hA)
  obtain ⟨H, ⟨t₁, t₂, ht1a, ht1b, ht2a, hp1, hp2⟩, ⟨z, hzz, hqz⟩, hsmall, hYn, hH⟩ :=
    (hout.and (hrl.and (hsm.and (hreg.and (eventually_gt_atTop (0 : ℝ)))))).exists
  have hYne : (N 1 + F₁ H).det ≠ 0 := fun h => hYn (by rw [h, mul_zero])
  have hH2pos : 0 < H ^ 2 := sq_pos_of_pos hH
  have hz_ne0 : z ≠ 0 := fun h0 => by
    subst h0; simp only [zero_sub, abs_neg] at hzz; dsimp [δ] at hzz; linarith [abs_pos.mpr hz₀]
  have hz_small : |z / H ^ 2| < 1 / 2 := by
    have hzC : |z| < C := by have := abs_sub_le z z₀ 0; simp only [sub_zero] at this; dsimp [C]; linarith
    rw [abs_div, abs_of_pos hH2pos]
    calc |z| / H ^ 2 < C / H ^ 2 := (div_lt_div_iff_of_pos_right hH2pos).mpr hzC
      _ < 1 / 2 := by rw [div_eq_mul_inv, ← inv_pow, mul_comm]; exact hsmall
  have hbz := abs_lt.mp hz_small
  have hdiv_ne : z / H ^ 2 ≠ 0 := div_ne_zero hz_ne0 hH2pos.ne'
  refine l1_fail_close_four N rfl rfl (-H * p₁) (H * p₀) (-2 * H * q₁) (2 * H * q₀)
    (H * p₁) (-H * p₀) (H * q₁) (-H * q₀) hYne ![0, z / H ^ 2, t₁, t₂] ?_ ?_
  · exact injective_fin4_of_ne hdiv_ne.symm (ne_of_lt (by linarith)) (ne_of_lt (by linarith))
      (ne_of_lt (by linarith)) (ne_of_lt (by linarith)) (ne_of_lt (by linarith))
  · intro i; fin_cases i
    · exact hp0 H
    · change p H (z / H ^ 2) = 0; rw [hp_eq, hqz, mul_zero]
    · exact hp1
    · exact hp2

private theorem l1_fail_branch_iiib (B : Fin 2 → M3) (p₀ p₁ q₀ q₁ c c' : ℝ)
    (hp : p₀ ≠ 0 ∨ p₁ ≠ 0) (hq : q₀ ≠ 0 ∨ q₁ ≠ 0) (hc : c ≠ 0)
    (hg1z : B 0 1 0 = 0 ∧ B 0 1 1 = 0 ∧ B 0 2 0 = 0 ∧ B 0 2 1 = 0)
    (hζ₂ : q₁ * (B 1 1 0 * p₁ - B 1 1 1 * p₀) - q₀ * (B 1 2 0 * p₁ - B 1 2 1 * p₀) ≠ 0) :
    HasRankLe (l1FailN B p₀ p₁ q₀ q₁ c c') 8 := by
  let N := l1FailN B p₀ p₁ q₀ q₁ c c'
  let np := p₀ ^ 2 + p₁ ^ 2; let nq := q₀ ^ 2 + q₁ ^ 2
  have hnp : 0 < np := sum_sq_pos hp; have hnq : 0 < nq := sum_sq_pos hq
  let detG2 := B 1 1 0 * B 1 2 1 - B 1 1 1 * B 1 2 0
  let ζ₂ := q₁ * (B 1 1 0 * p₁ - B 1 1 1 * p₀) - q₀ * (B 1 2 0 * p₁ - B 1 2 1 * p₀)
  let μ := (c * detG2 + 1) / ζ₂
  let m₀₀ := μ * p₀; let m₀₁ := μ * p₁
  let f₀₀ := m₀₀ - B 0 0 0; let f₀₁ := m₀₁ - B 0 0 1; let f₁₂ := -B 0 1 2; let f₂₂ := -B 0 2 2
  let h₁₂ := q₁ - B 1 1 2; let h₂₂ := -q₀ - B 1 2 2
  let R2const := c' * (q₀ * (B 1 1 0 * p₁ - B 1 1 1 * p₀) + q₁ * (B 1 2 0 * p₁ - B 1 2 1 * p₀)) + B 1 0 2 * ζ₂
  let lam := (R2const - 1) / (np * nq)
  let m₁₀ := lam * p₁; let m₁₁ := -lam * p₀
  let h₀₀ := m₁₀ - B 1 0 0; let h₀₁ := m₁₁ - B 1 0 1
  let X := N 0 + s3Bordered (l1Block f₀₀ f₀₁ f₁₂ f₂₂) 0 0
  let Y := N 1 + s3Bordered (l1Block h₀₀ h₀₁ h₁₂ h₂₂) 0 0
  have hdn : np * nq ≠ 0 := mul_ne_zero hnp.ne' hnq.ne'
  have hYdet : Y.det = -1 := by
    dsimp [Y, N]; rw [l1FailN_Y_det]
    dsimp [h₀₀, h₀₁, h₁₂, h₂₂, m₁₀, m₁₁, lam, R2const, ζ₂]
    field_simp [hdn]; dsimp [np, nq]; ring
  let R₁ := c' * detG2 - ((q₁ * B 1 1 0 - q₀ * B 1 2 0) * m₁₁ - (q₁ * B 1 1 1 - q₀ * B 1 2 1) * m₁₀) +
    c * (q₀ * (B 1 1 0 * p₁ - B 1 1 1 * p₀) + q₁ * (B 1 2 0 * p₁ - B 1 2 1 * p₀)) + B 0 0 2 * ζ₂
  have hdet_poly (t : ℝ) : (X + t • Y).det = -(t ^ 2 * (t ^ 2 + R₁ * t - 1)) := by
    dsimp [X, Y, N]; rw [l1FailN_det_eval, hg1z.1, hg1z.2.1, hg1z.2.2.1, hg1z.2.2.2]
    have hm0 : (q₁ * B 1 1 0 - q₀ * B 1 2 0) * m₀₁ - (q₁ * B 1 1 1 - q₀ * B 1 2 1) * m₀₀ = c * detG2 + 1 := by
      have hid : (q₁ * B 1 1 0 - q₀ * B 1 2 0) * m₀₁ - (q₁ * B 1 1 1 - q₀ * B 1 2 1) * m₀₀ = μ * ζ₂ := by
        dsimp only [m₀₀, m₀₁, ζ₂]; ring
      rw [hid]; dsimp only [μ]; exact div_mul_cancel₀ _ hζ₂
    have hpm0 : p₁ * m₀₀ - p₀ * m₀₁ = 0 := by dsimp [m₀₀, m₀₁]; ring
    have hpm1 : p₁ * m₁₀ - p₀ * m₁₁ = lam * np := by dsimp [m₁₀, m₁₁, np]; ring
    have hR2 : R2const - (lam * np) * nq = 1 := by dsimp [lam]; field_simp [hdn]; ring
    dsimp [f₀₀, f₀₁, f₁₂, f₂₂, h₀₀, h₀₁, h₁₂, h₂₂, R₁, R2const, detG2, ζ₂, np, nq] at hm0 hpm0 hpm1 hR2 ⊢
    linear_combination t ^ 2 * hm0 - t ^ 3 * (q₁ ^ 2 + q₀ ^ 2) * hpm0 +
      t ^ 4 * ((q₁ ^ 2 + q₀ ^ 2) * hpm1 - hR2)
  let sq := Real.sqrt (R₁ ^ 2 + 4)
  have hsq : 0 < sq := Real.sqrt_pos.mpr (by positivity)
  have hsq2 : sq ^ 2 = R₁ ^ 2 + 4 := Real.sq_sqrt (by positivity)
  let r : Fin 2 → ℝ := ![(-R₁ - sq) / 2, (-R₁ + sq) / 2]
  have hrinj : Function.Injective r := by
    intro i j hij; fin_cases i <;> fin_cases j <;> simp [r] at hij ⊢ <;> linarith
  have hrne0 (i : Fin 2) : r i ≠ 0 := by
    fin_cases i <;> dsimp [r]
    · intro h; have h1 : sq = -R₁ := by linarith
      have h2 : sq ^ 2 = R₁ ^ 2 := by rw [h1]; ring
      linarith [hsq2]
    · intro h; have h1 : sq = R₁ := by linarith
      have h2 : sq ^ 2 = R₁ ^ 2 := by rw [h1]
      linarith [hsq2]
  have hrz (i : Fin 2) : (X + r i • Y).det = 0 := by
    rw [hdet_poly]
    have hquad : r i ^ 2 + R₁ * r i - 1 = 0 := by
      fin_cases i
      · change ((-R₁ - sq) / 2) ^ 2 + R₁ * ((-R₁ - sq) / 2) - 1 = 0
        linear_combination hsq2 / 4
      · change ((-R₁ + sq) / 2) ^ 2 + R₁ * ((-R₁ + sq) / 2) - 1 = 0
        linear_combination hsq2 / 4
    rw [hquad, mul_zero, neg_zero]
  let k : Fin 2 → V4 := ![![-c, 0, 0, m₀₀], ![0, -c, 0, m₀₁]]
  have hkli : LinearIndependent ℝ k := by
    rw [linearIndependent_fin2]
    refine ⟨by intro h; have := congrFun h 1; simp [k] at this; exact hc this,
            fun s hs => by have h0 := congrFun hs 0; simp [k] at h0; exact hc h0⟩
  have hXeq : X = s3Bordered !![m₀₀, m₀₁, B 0 0 2; 0, 0, 0; 0, 0, 0] ![c, 0, 0] ![0, 0, 1] := by
    dsimp only [X, N, l1FailN, Matrix.cons_val_zero]
    rw [s3Bordered_add]; congr 1
    · ext i j; fin_cases i <;> fin_cases j <;>
        (dsimp; simp only [l1Block, f₀₀, f₀₁, f₁₂, f₂₂, Matrix.of_apply,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
          hg1z.1, hg1z.2.1, hg1z.2.2.1, hg1z.2.2.2, add_zero, add_sub_cancel, add_neg_cancel])
    · ext i; simp
    · ext i; simp
  have hXk (i : Fin 2) : X *ᵥ k i = 0 := by
    rw [hXeq]; fin_cases i <;> ext j <;> fin_cases j <;>
      (dsimp; simp only [k, s3Bordered, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; ring)
  have h4 := s3_pencil_rank_le_four_of_semisimple_double_zero X Y (by rw [hYdet]; norm_num)
    k hkli hXk r hrinj hrne0 hrz
  have h4' : HasRankLe (![X, Y] : Tensor3 ℝ 4 4 2) 4 := hasRankLe_swap2 X Y 4 h4
  exact border_principle_hasRankLe (r := 4) (s := 4) N l1GenL l1GenR _ _
    l1Core_mem_span.1 l1Core_mem_span.2 (l1Block_mem_span _ _ _ _) (l1Block_mem_span _ _ _ _) h4'

private theorem l1_fail_branch_iv (B : Fin 2 → M3) (p₀ p₁ q₀ q₁ c c' γ : ℝ)
    (hp : p₀ ≠ 0 ∨ p₁ ≠ 0) (hq : q₀ ≠ 0 ∨ q₁ ≠ 0)
    (hΓ1 : B 0 1 0 = γ * q₀ * p₀ ∧ B 0 1 1 = γ * q₀ * p₁ ∧ B 0 2 0 = γ * q₁ * p₀ ∧ B 0 2 1 = γ * q₁ * p₁)
    (hζ₂ : q₁ * (B 1 1 0 * p₁ - B 1 1 1 * p₀) - q₀ * (B 1 2 0 * p₁ - B 1 2 1 * p₀) = 0) :
    HasRankLe (l1FailN B p₀ p₁ q₀ q₁ c c') 8 := by
  let N := l1FailN B p₀ p₁ q₀ q₁ c c'
  have hnq : 0 < q₀ ^ 2 + q₁ ^ 2 := sum_sq_pos hq
  let x₀ : V4 := ![p₁, -p₀, 0, 0]; let x₁ : V4 := ![0, 0, 0, 1]
  have hx₀_ne : x₀ ≠ 0 := by
    intro h; rcases hp with h0 | h1
    · exact h0 (by have := congrFun h 1; simp [x₀] at this; exact this)
    · exact h1 (by have := congrFun h 0; simp [x₀] at this; exact this)
  have hx_li : LinearIndependent ℝ ![x₀, x₁] := by
    rw [linearIndependent_fin2]
    refine ⟨by intro h; have := congrFun h 3; norm_num [x₁] at this, fun t ht => ?_⟩
    have h3 := congrFun ht 3; simp [x₀, x₁] at h3; exact hx₀_ne (by simpa [h3] using ht.symm)
  apply two_plane_image_hasRankLe_eight N ![x₀, x₁] hx_li ![1, 0, 0, 0] ![0, q₀, q₁, 0]
  have hmem (w : V4) (hw3 : w 3 = 0) (hwq : q₁ * w 1 - q₀ * w 2 = 0) :
      ∃ s t : ℝ, w = s • ![1, 0, 0, 0] + t • ![0, q₀, q₁, 0] := by
    refine ⟨w 0, (q₀ * w 1 + q₁ * w 2) / (q₀ ^ 2 + q₁ ^ 2), ?_⟩
    ext i; fin_cases i
    · simp
    · change w 1 = w 0 * 0 + (q₀ * w 1 + q₁ * w 2) / (q₀ ^ 2 + q₁ ^ 2) * q₀
      rw [mul_zero, zero_add, div_mul_eq_mul_div, eq_div_iff hnq.ne']; linear_combination q₁ * hwq
    · change w 2 = w 0 * 0 + (q₀ * w 1 + q₁ * w 2) / (q₀ ^ 2 + q₁ ^ 2) * q₁
      rw [mul_zero, zero_add, div_mul_eq_mul_div, eq_div_iff hnq.ne']; linear_combination -q₀ * hwq
    · simp [hw3]
  intro k j; apply hmem
  · fin_cases k <;> fin_cases j <;>
      simp [N, l1FailN, x₀, x₁, s3Bordered, l1Core0, l1Core1, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
  · fin_cases k <;> fin_cases j <;>
      simp [N, l1FailN, x₀, x₁, s3Bordered, l1Core0, l1Core1, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    · rw [hΓ1.1, hΓ1.2.1, hΓ1.2.2.1, hΓ1.2.2.2]; ring
    · linear_combination hζ₂
    · ring

private theorem bordered_L1L1T_failing_hasRankLe_eight
    (B : Fin 2 → M3) (p₀ p₁ q₀ q₁ c c' : ℝ)
    (hp : p₀ ≠ 0 ∨ p₁ ≠ 0) (hq : q₀ ≠ 0 ∨ q₁ ≠ 0) (hc : c ≠ 0) :
    HasRankLe (l1FailN B p₀ p₁ q₀ q₁ c c') 8 := by
  by_cases hdet1 : B 0 1 0 * B 0 2 1 - B 0 1 1 * B 0 2 0 ≠ 0
  · exact l1_fail_branch_i B p₀ p₁ q₀ q₁ c c' hp hq hc hdet1
  push Not at hdet1
  by_cases hnotqp : (q₁ * B 0 1 0 - q₀ * B 0 2 0) ≠ 0 ∨ (q₁ * B 0 1 1 - q₀ * B 0 2 1) ≠ 0 ∨
      (B 0 1 0 * p₁ - B 0 1 1 * p₀) ≠ 0 ∨ (B 0 2 0 * p₁ - B 0 2 1 * p₀) ≠ 0
  · exact l1_fail_branch_ii B p₀ p₁ q₀ q₁ c c' hp hq hc hdet1 hnotqp
  push Not at hnotqp
  obtain ⟨ha0, ha1, hb0, hb1⟩ := hnotqp
  let np := p₀ ^ 2 + p₁ ^ 2; let nq := q₀ ^ 2 + q₁ ^ 2
  have hdn : np * nq ≠ 0 := mul_ne_zero (sum_sq_pos hp).ne' (sum_sq_pos hq).ne'
  let γ := (q₀ * (B 0 1 0 * p₀ + B 0 1 1 * p₁) + q₁ * (B 0 2 0 * p₀ + B 0 2 1 * p₁)) / (np * nq)
  have hΓ1 : B 0 1 0 = γ * q₀ * p₀ ∧ B 0 1 1 = γ * q₀ * p₁ ∧
      B 0 2 0 = γ * q₁ * p₀ ∧ B 0 2 1 = γ * q₁ * p₁ := by
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      (dsimp only [γ]; rw [mul_assoc, div_mul_eq_mul_div, eq_div_iff hdn]; dsimp only [np, nq])
    · linear_combination q₀ ^ 2 * p₁ * hb0 + q₁ * (p₀ ^ 2 + p₁ ^ 2) * ha0 + q₀ * q₁ * p₁ * hb1
    · linear_combination -(q₀ ^ 2 * p₀) * hb0 + q₁ * (p₀ ^ 2 + p₁ ^ 2) * ha1 - q₀ * q₁ * p₀ * hb1
    · linear_combination q₀ * q₁ * p₁ * hb0 - q₀ * (p₀ ^ 2 + p₁ ^ 2) * ha0 + q₁ ^ 2 * p₁ * hb1
    · linear_combination -(q₀ * q₁ * p₀) * hb0 - q₀ * (p₀ ^ 2 + p₁ ^ 2) * ha1 - q₁ ^ 2 * p₀ * hb1
  by_cases hζ₂ : q₁ * (B 1 1 0 * p₁ - B 1 1 1 * p₀) - q₀ * (B 1 2 0 * p₁ - B 1 2 1 * p₀) = 0
  · exact l1_fail_branch_iv B p₀ p₁ q₀ q₁ c c' γ hp hq hΓ1 hζ₂
  · by_cases hγ : γ ≠ 0
    · exact l1_fail_branch_iii B p₀ p₁ q₀ q₁ c c' γ hp hq hc hγ hΓ1 hζ₂
    · push Not at hγ
      exact l1_fail_branch_iiib B p₀ p₁ q₀ q₁ c c' hp hq hc (by simp [hΓ1.1, hΓ1.2.1, hΓ1.2.2.1, hΓ1.2.2.2, hγ]) hζ₂

private theorem l1_rank2_rank1_case
    (B : Fin 2 → M3) (u v : Fin 2 → V3)
    (hα : v 0 0 * v 1 1 - v 1 0 * v 0 1 ≠ 0)
    (q₁ q₀ : ℝ) (ℓ : Fin 2 → ℝ) (hq : q₁ ≠ 0 ∨ q₀ ≠ 0) (hℓ : ℓ 0 ≠ 0 ∨ ℓ 1 ≠ 0)
    (hβ₂ : u 0 2 = q₁ * ℓ 0 ∧ u 1 2 = q₁ * ℓ 1)
    (hβ₁ : u 0 1 = q₀ * ℓ 0 ∧ u 1 1 = q₀ * ℓ 1) :
    HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered l1Core0 0 0, s3Bordered l1Core1 0 0] : Tensor3 ℝ 4 4 4) 8 := by
  obtain ⟨P2, hP2, hℓ1⟩ : ∃ P2 : M2, P2.det ≠ 0 ∧ P2 1 0 * ℓ 0 + P2 1 1 * ℓ 1 ≠ 0 := by
    rcases hℓ with h0 | h1
    · exact ⟨!![0, 1; 1, 0], by norm_num [Matrix.det_fin_two], by simpa using h0⟩
    · exact ⟨1, by simp, by simpa using h1⟩
  apply bordered_slice01 B u v l1Core0 l1Core1 P2 hP2
  let B' : Fin 2 → M3 := ![P2 0 0 • B 0 + P2 0 1 • B 1, P2 1 0 • B 0 + P2 1 1 • B 1]
  let u' : Fin 2 → V3 := ![P2 0 0 • u 0 + P2 0 1 • u 1, P2 1 0 • u 0 + P2 1 1 • u 1]
  let v' : Fin 2 → V3 := ![P2 0 0 • v 0 + P2 0 1 • v 1, P2 1 0 • v 0 + P2 1 1 • v 1]
  change HasRankLe ![s3Bordered (B' 0) (u' 0) (v' 0), s3Bordered (B' 1) (u' 1) (v' 1),
    s3Bordered l1Core0 0 0, s3Bordered l1Core1 0 0] 8
  have hα' : v' 0 0 * v' 1 1 - v' 1 0 * v' 0 1 ≠ 0 := by
    have hid : v' 0 0 * v' 1 1 - v' 1 0 * v' 0 1 = P2.det * (v 0 0 * v 1 1 - v 1 0 * v 0 1) := by
      simp [v', Matrix.det_fin_two]; ring
    rw [hid]; exact mul_ne_zero hP2 hα
  let ℓ0' := P2 0 0 * ℓ 0 + P2 0 1 * ℓ 1; let ℓ1' := P2 1 0 * ℓ 0 + P2 1 1 * ℓ 1
  let r₀ := -ℓ0' / ℓ1'
  obtain ⟨f₀, f₁, hf01⟩ := l1_pair_prescribe_quad ![v' 0 0, v' 1 0] ![v' 0 1, v' 1 1] hα' (r₀ + 1) (r₀ + 2)
  obtain ⟨f₃, f₂, hf23⟩ := l1_pair_prescribe_linear q₁ q₀ hq (r₀ + 3)
  exact l1_of_four_limit_roots B' u' v' f₀ f₁ f₂ f₃ ![r₀ + 1, r₀ + 2, r₀, r₀ + 3]
    (injective_fin4_of_ne (ne_of_lt (by linarith)) (ne_of_gt (by linarith)) (ne_of_lt (by linarith))
      (ne_of_gt (by linarith)) (ne_of_lt (by linarith)) (ne_of_lt (by linarith))) ℓ1' hℓ1
    (fun a b => by
      have h1 := hf01 a b; have h2 := hf23 a b
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h1 ⊢
      have hu2 : a * u' 0 2 + b * u' 1 2 = q₁ * (ℓ0' * a + ℓ1' * b) := by
        dsimp [u', ℓ0', ℓ1']; rw [hβ₂.1, hβ₂.2]; ring
      have hu1 : a * u' 0 1 + b * u' 1 1 = q₀ * (ℓ0' * a + ℓ1' * b) := by
        dsimp [u', ℓ0', ℓ1']; rw [hβ₁.1, hβ₁.2]; ring
      have hℓeq : ℓ0' * a + ℓ1' * b = ℓ1' * (b - r₀ * a) := by
        have hr0 : ℓ1' * r₀ = -ℓ0' := mul_div_cancel₀ _ hℓ1
        linear_combination a * hr0
      rw [hu2, hu1, hℓeq]
      have h1' : (a * v' 0 0 + b * v' 1 0) * (f₁ 0 * a + f₁ 1 * b) -
          (a * v' 0 1 + b * v' 1 1) * (f₀ 0 * a + f₀ 1 * b) =
          (b - (r₀ + 1) * a) * (b - (r₀ + 2) * a) := by linear_combination h1
      rw [h1']; linear_combination ℓ1' * (b - r₀ * a) * (b - (r₀ + 1) * a) * (b - (r₀ + 2) * a) * h2)

private theorem bordered_L1L1T_canonical_hasRankLe_eight
    (B : Fin 2 → M3) (u v : Fin 2 → V3)
    (hu : LinearIndependent ℝ u) (hv : LinearIndependent ℝ v) :
    HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered l1Core0 0 0, s3Bordered l1Core1 0 0] : Tensor3 ℝ 4 4 4) 8 := by
  let α₀ : Fin 2 → ℝ := ![v 0 0, v 1 0]; let α₁ : Fin 2 → ℝ := ![v 0 1, v 1 1]
  let β₂ : Fin 2 → ℝ := ![u 0 2, u 1 2]; let β₁ : Fin 2 → ℝ := ![u 0 1, u 1 1]
  have hα_ne : α₀ ≠ 0 ∨ α₁ ≠ 0 := by
    by_contra h; push Not at h
    have h00 : v 0 0 = 0 := congrFun h.1 0; have h10 : v 1 0 = 0 := congrFun h.1 1
    have h01 : v 0 1 = 0 := congrFun h.2 0; have h11 : v 1 1 = 0 := congrFun h.2 1
    have hrel : ∑ k : Fin 2, (![v 1 2, -v 0 2] : Fin 2 → ℝ) k • v k = 0 := by
      ext i; fin_cases i
      · simp [Fin.sum_univ_two, h00, h10]
      · simp [Fin.sum_univ_two, h01, h11]
      · simp [Fin.sum_univ_two]; ring
    have c1 := Fintype.linearIndependent_iff.mp hv _ hrel 1; simp at c1
    exact hv.ne_zero 0 (by ext i; fin_cases i; exact h00; exact h01; exact c1)
  have hβ_ne : β₂ ≠ 0 ∨ β₁ ≠ 0 := by
    by_contra h; push Not at h
    have h02 : u 0 2 = 0 := congrFun h.1 0; have h12 : u 1 2 = 0 := congrFun h.1 1
    have h01 : u 0 1 = 0 := congrFun h.2 0; have h11 : u 1 1 = 0 := congrFun h.2 1
    have hrel : ∑ k : Fin 2, (![u 1 0, -u 0 0] : Fin 2 → ℝ) k • u k = 0 := by
      ext i; fin_cases i
      · simp [Fin.sum_univ_two]; ring
      · simp [Fin.sum_univ_two, h01, h11]
      · simp [Fin.sum_univ_two, h02, h12]
    have c1 := Fintype.linearIndependent_iff.mp hu _ hrel 1; simp at c1
    exact hu.ne_zero 0 (by ext i; fin_cases i; exact c1; exact h01; exact h02)
  by_cases hα : α₀ 0 * α₁ 1 - α₀ 1 * α₁ 0 ≠ 0
  · by_cases hβ : β₂ 0 * β₁ 1 - β₂ 1 * β₁ 0 ≠ 0
    · obtain ⟨f₀, f₁, hf01⟩ := l1_pair_prescribe_quad α₀ α₁ hα 1 2
      obtain ⟨f₃, f₂, hf23⟩ := l1_pair_prescribe_quad β₂ β₁ hβ 3 4
      exact l1_of_four_limit_roots B u v f₀ f₁ f₂ f₃ ![1, 2, 3, 4]
        (injective_fin4_of_ne (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
        1 one_ne_zero
        (fun a b => by
          have h1 := hf01 a b; have h2 := hf23 a b
          simp only [α₀, α₁, β₂, β₁, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h1 h2 ⊢
          linear_combination (b - 3 * a) * (b - 4 * a) * h1 +
            ((a * v 0 0 + b * v 1 0) * (f₁ 0 * a + f₁ 1 * b) -
             (a * v 0 1 + b * v 1 1) * (f₀ 0 * a + f₀ 1 * b)) * h2)
    · push Not at hβ
      obtain ⟨q₁, q₀, ℓ, hq, hℓ, hβ₂, hβ₁⟩ := l1_pair_rankOne_factor β₂ β₁ hβ hβ_ne
      exact l1_rank2_rank1_case B u v hα q₁ q₀ ℓ hq hℓ ⟨hβ₂ 0, hβ₂ 1⟩ ⟨hβ₁ 0, hβ₁ 1⟩
  · push Not at hα
    obtain ⟨p₀, p₁, ℓv, hp, hℓv, hα₀, hα₁⟩ := l1_pair_rankOne_factor α₀ α₁ hα hα_ne
    by_cases hβ : β₂ 0 * β₁ 1 - β₂ 1 * β₁ 0 ≠ 0
    · -- Reduce to `l1_rank2_rank1_case` by `transpose + J₃-conjugation + swap(2, 3)`.
      let J3 : M3 := !![0, 0, 1; 0, 1, 0; 1, 0, 0]
      have hJ3_sq : J3 * J3 = 1 := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [J3, Matrix.mul_apply, Fin.sum_univ_three]
      have hJ3_T : J3ᵀ = J3 := by ext i j; fin_cases i <;> fin_cases j <;> simp [J3]
      have htr := l1_rank2_rank1_case (fun k => J3 * (B k)ᵀ * J3) (fun k => J3 *ᵥ v k) (fun k => u k ᵥ* J3)
        (by simpa [β₂, β₁, J3, Matrix.vecMul, dotProduct, Fin.sum_univ_three] using hβ)
        p₀ p₁ ℓv hp hℓv
        ⟨by simpa [α₀, J3, Matrix.mulVec, dotProduct, Fin.sum_univ_three] using hα₀ 0,
         by simpa [α₀, J3, Matrix.mulVec, dotProduct, Fin.sum_univ_three] using hα₀ 1⟩
        ⟨by simpa [α₁, J3, Matrix.mulVec, dotProduct, Fin.sum_univ_three] using hα₁ 0,
         by simpa [α₁, J3, Matrix.mulVec, dotProduct, Fin.sum_univ_three] using hα₁ 1⟩
      have hswap := hasRankLe_slice_map (!![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; 0, 0, 1, 0] : M4)
        (hasRankLe_transpose (hasRankLe_mul_right (lift3 J3) (hasRankLe_mul_left (lift3 J3) htr)))
      have hstep (M0 : M3) (u0 v0 : V3) :
          (lift3 J3 * s3Bordered (J3 * M0ᵀ * J3) (J3 *ᵥ v0) (u0 ᵥ* J3) * lift3 J3)ᵀ = s3Bordered M0 u0 v0 := by
        rw [lift3_s3Bordered]
        have hM : J3 * (J3 * M0ᵀ * J3) * J3 = M0ᵀ := by
          rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, hJ3_sq, Matrix.one_mul, Matrix.mul_assoc, hJ3_sq, Matrix.mul_one]
        have hu0 : J3 *ᵥ (J3 *ᵥ v0) = v0 := by rw [Matrix.mulVec_mulVec, hJ3_sq, Matrix.one_mulVec]
        have hv0 : (u0 ᵥ* J3) ᵥ* J3 = u0 := by rw [Matrix.vecMul_vecMul, hJ3_sq, Matrix.vecMul_one]
        rw [hM, hu0, hv0]; ext i j; fin_cases i <;> fin_cases j <;> simp [s3Bordered]
      have hL0 : (lift3 J3 * s3Bordered l1Core1 0 0 * lift3 J3)ᵀ = s3Bordered l1Core0 0 0 := by
        rw [lift3_s3Bordered]; ext i j; fin_cases i <;> fin_cases j <;>
          simp [J3, s3Bordered, l1Core0, l1Core1, Matrix.mul_apply, Fin.sum_univ_three]
      have hL1 : (lift3 J3 * s3Bordered l1Core0 0 0 * lift3 J3)ᵀ = s3Bordered l1Core1 0 0 := by
        rw [lift3_s3Bordered]; ext i j; fin_cases i <;> fin_cases j <;>
          simp [J3, s3Bordered, l1Core0, l1Core1, Matrix.mul_apply, Fin.sum_univ_three]
      convert hswap using 1
      funext k; fin_cases k <;> dsimp
      · simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val, one_smul, zero_smul, add_zero]; exact (hstep _ _ _).symm
      · simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val, one_smul, zero_smul, add_zero, zero_add]; exact (hstep _ _ _).symm
      · simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val, one_smul, zero_smul, add_zero, zero_add]; exact hL0.symm
      · simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val, one_smul, zero_smul, add_zero, zero_add]; exact hL1.symm
    · push Not at hβ
      obtain ⟨q₁, q₀, ℓu, hq, hℓu, hβ₂, hβ₁⟩ := l1_pair_rankOne_factor β₂ β₁ hβ hβ_ne
      by_cases hℓdet : ℓv 0 * ℓu 1 - ℓv 1 * ℓu 0 ≠ 0
      · let M2m : M2 := !![ℓv 0, ℓv 1; ℓu 0, ℓu 1]
        have hM2 : M2m.det ≠ 0 := by simpa [M2m, Matrix.det_fin_two] using hℓdet
        let P2 := (M2m⁻¹ * !![0, 1; -1, 1])ᵀ
        have hP2 : P2.det ≠ 0 := by
          dsimp [P2]; rw [Matrix.det_transpose, Matrix.det_mul, Matrix.det_nonsing_inv]
          have h1 : (!![0, 1; -1, 1] : M2).det = 1 := by norm_num [Matrix.det_fin_two]
          rw [h1, mul_one]; exact isUnit_iff_ne_zero.mp (isUnit_iff_ne_zero.mpr hM2).ringInverse
        apply bordered_slice01 B u v l1Core0 l1Core1 P2 hP2
        let B' : Fin 2 → M3 := ![P2 0 0 • B 0 + P2 0 1 • B 1, P2 1 0 • B 0 + P2 1 1 • B 1]
        let u' : Fin 2 → V3 := ![P2 0 0 • u 0 + P2 0 1 • u 1, P2 1 0 • u 0 + P2 1 1 • u 1]
        let v' : Fin 2 → V3 := ![P2 0 0 • v 0 + P2 0 1 • v 1, P2 1 0 • v 0 + P2 1 1 • v 1]
        change HasRankLe ![s3Bordered (B' 0) (u' 0) (v' 0), s3Bordered (B' 1) (u' 1) (v' 1),
          s3Bordered l1Core0 0 0, s3Bordered l1Core1 0 0] 8
        have hMP : M2m * P2ᵀ = !![0, 1; -1, 1] := by
          dsimp [P2]; rw [Matrix.transpose_transpose, ← Matrix.mul_assoc,
            Matrix.mul_nonsing_inv M2m (isUnit_iff_ne_zero.mpr hM2), Matrix.one_mul]
        have he00 := congrFun (congrFun hMP 0) 0; have he01 := congrFun (congrFun hMP 0) 1
        have he10 := congrFun (congrFun hMP 1) 0; have he11 := congrFun (congrFun hMP 1) 1
        simp only [M2m, Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_two, Matrix.of_apply,
          Matrix.cons_val_zero, Matrix.cons_val_one] at he00 he01 he10 he11
        obtain ⟨f₀, f₁, hf01⟩ := l1_pair_prescribe_linear p₀ p₁ hp 2
        obtain ⟨f₃, f₂, hf23⟩ := l1_pair_prescribe_linear q₁ q₀ hq 3
        exact l1_of_four_limit_roots B' u' v' f₀ f₁ f₂ f₃ ![0, 2, 1, 3]
          (injective_fin4_of_ne (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
          1 one_ne_zero
          (fun a b => by
            have h1 := hf01 a b; have h2 := hf23 a b
            have hv0 : a * v' 0 0 + b * v' 1 0 = p₀ * b := by
              have e0 := hα₀ 0; have e1 := hα₀ 1; simp [α₀] at e0 e1
              dsimp [v']; rw [e0, e1]; linear_combination a * p₀ * he00 + b * p₀ * he01
            have hv1 : a * v' 0 1 + b * v' 1 1 = p₁ * b := by
              have e0 := hα₁ 0; have e1 := hα₁ 1; simp [α₁] at e0 e1
              dsimp [v']; rw [e0, e1]; linear_combination a * p₁ * he00 + b * p₁ * he01
            have hu2 : a * u' 0 2 + b * u' 1 2 = q₁ * (b - a) := by
              have e0 := hβ₂ 0; have e1 := hβ₂ 1; simp [β₂] at e0 e1
              dsimp [u']; rw [e0, e1]; linear_combination a * q₁ * he10 + b * q₁ * he11
            have hu1 : a * u' 0 1 + b * u' 1 1 = q₀ * (b - a) := by
              have e0 := hβ₁ 0; have e1 := hβ₁ 1; simp [β₁] at e0 e1
              dsimp [u']; rw [e0, e1]; linear_combination a * q₀ * he10 + b * q₀ * he11
            rw [hv0, hv1, hu2, hu1]
            simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
            linear_combination b * (b - a) * (b - 3 * a) * h1 +
              b * (b - a) * (p₀ * (f₁ 0 * a + f₁ 1 * b) - p₁ * (f₀ 0 * a + f₀ 1 * b)) * h2)
      · push Not at hℓdet
        obtain ⟨s, hs, hℓu_eq⟩ : ∃ s : ℝ, s ≠ 0 ∧ ∀ i, ℓu i = s * ℓv i := by
          rcases hℓv with h0 | h1
          · refine ⟨ℓu 0 / ℓv 0, fun hs0 => ?_, fun i => by fin_cases i <;> dsimp <;> field_simp [h0]; linarith⟩
            have hu0 : ℓu 0 = 0 := (div_eq_zero_iff.mp hs0).resolve_right h0
            have hu1 : ℓu 1 = 0 := (mul_eq_zero.mp (by simpa [hu0] using hℓdet)).resolve_left h0
            rcases hℓu with h | h <;> contradiction
          · refine ⟨ℓu 1 / ℓv 1, fun hs0 => ?_, fun i => by fin_cases i <;> dsimp <;> field_simp [h1]; linarith⟩
            have hu1 : ℓu 1 = 0 := (div_eq_zero_iff.mp hs0).resolve_right h1
            have hu0 : ℓu 0 = 0 := (mul_eq_zero.mp (by simpa [hu1] using hℓdet)).resolve_left h1
            rcases hℓu with h | h <;> contradiction
        let nℓ := ℓv 0 ^ 2 + ℓv 1 ^ 2
        have hnℓ : nℓ ≠ 0 := (sum_sq_pos hℓv).ne'
        let P2 : M2 := !![-ℓv 1, ℓv 0; ℓv 0 / nℓ, ℓv 1 / nℓ]
        have hP2 : P2.det ≠ 0 := by
          have : P2.det = -1 := by
            rw [Matrix.det_fin_two]; simp only [P2, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
            field_simp [hnℓ]; dsimp [nℓ]; ring
          rw [this]; norm_num
        apply bordered_slice01 B u v l1Core0 l1Core1 P2 hP2
        let B₁ : Fin 2 → M3 := ![P2 0 0 • B 0 + P2 0 1 • B 1, P2 1 0 • B 0 + P2 1 1 • B 1]
        let u₁ : Fin 2 → V3 := ![P2 0 0 • u 0 + P2 0 1 • u 1, P2 1 0 • u 0 + P2 1 1 • u 1]
        let v₁ : Fin 2 → V3 := ![P2 0 0 • v 0 + P2 0 1 • v 1, P2 1 0 • v 0 + P2 1 1 • v 1]
        have hu₁ : LinearIndependent ℝ u₁ := linIndep_comb2 hu P2 hP2
        have hv₁ : LinearIndependent ℝ v₁ := linIndep_comb2 hv P2 hP2
        change HasRankLe ![s3Bordered (B₁ 0) (u₁ 0) (v₁ 0), s3Bordered (B₁ 1) (u₁ 1) (v₁ 1),
          s3Bordered l1Core0 0 0, s3Bordered l1Core1 0 0] 8
        have hv100 : v₁ 0 0 = 0 ∧ v₁ 0 1 = 0 ∧ v₁ 1 0 = p₀ ∧ v₁ 1 1 = p₁ := by
          have e00 := hα₀ 0; have e01 := hα₀ 1; have e10 := hα₁ 0; have e11 := hα₁ 1
          simp [α₀, α₁] at e00 e01 e10 e11
          refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [v₁, P2, e00, e01, e10, e11]
          · ring
          · ring
          · field_simp [hnℓ]; dsimp [nℓ]; ring
          · field_simp [hnℓ]; dsimp [nℓ]; ring
        have hu100 : u₁ 0 1 = 0 ∧ u₁ 0 2 = 0 ∧ u₁ 1 1 = s * q₀ ∧ u₁ 1 2 = s * q₁ := by
          have e00 := hβ₂ 0; have e01 := hβ₂ 1; have e10 := hβ₁ 0; have e11 := hβ₁ 1
          simp [β₂, β₁, hℓu_eq 0, hℓu_eq 1] at e00 e01 e10 e11
          refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [u₁, P2, e00, e01, e10, e11]
          · ring
          · ring
          · field_simp [hnℓ]; dsimp [nℓ]; ring
          · field_simp [hnℓ]; dsimp [nℓ]; ring
        have hv02 : v₁ 0 2 ≠ 0 := fun h => hv₁.ne_zero 0 (by ext i; fin_cases i; exact hv100.1; exact hv100.2.1; exact h)
        have hu00 : u₁ 0 0 ≠ 0 := fun h => hu₁.ne_zero 0 (by ext i; fin_cases i; exact h; exact hu100.1; exact hu100.2.1)
        let P2' : M2 := !![(v₁ 0 2)⁻¹, 0; -(v₁ 1 2) / (v₁ 0 2), 1]
        have hP2' : P2'.det ≠ 0 := by rw [Matrix.det_fin_two]; simp [P2', hv02]
        apply bordered_slice01 B₁ u₁ v₁ l1Core0 l1Core1 P2' hP2'
        let B₂ : Fin 2 → M3 := ![P2' 0 0 • B₁ 0 + P2' 0 1 • B₁ 1, P2' 1 0 • B₁ 0 + P2' 1 1 • B₁ 1]
        convert bordered_L1L1T_failing_hasRankLe_eight B₂ p₀ p₁ (s * q₀) (s * q₁)
          ((v₁ 0 2)⁻¹ * u₁ 0 0) (-(v₁ 1 2) / (v₁ 0 2) * u₁ 0 0 + u₁ 1 0) hp
          (by rcases hq with h | h; exact Or.inr (mul_ne_zero hs h); exact Or.inl (mul_ne_zero hs h))
          (mul_ne_zero (inv_ne_zero hv02) hu00) using 1
        ext k i j; fin_cases k <;> fin_cases i <;> fin_cases j <;>
          simp [l1FailN, B₂, P2', s3Bordered, hv100.1, hv100.2.1, hv100.2.2.1, hv100.2.2.2,
            hu100.1, hu100.2.1, hu100.2.2.1, hu100.2.2.2, hv02]

/-! ### 6. Master `3 × 3` Core Classifier, R43 Lemma 1.1 & Theorem 1, and Leaf C Closure -/

private theorem singular_c_nonzero_r_zero_hasRankLe_eight
    (B : Fin 2 → M3) (u v : Fin 2 → V3) (A : M2) (c : Fin 2 → ℝ)
    (hu : LinearIndependent ℝ u) (hv : LinearIndependent ℝ v)
    (hc : c 0 ≠ 0 ∨ c 1 ≠ 0)
    (hfull : ∀ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) →
      (s • (diagonal ![1, 1, 0] : M3) +
       t • !![A 0 0, A 0 1, c 0; A 1 0, A 1 1, c 1; 0, 0, 0]).rank = 2) :
    HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered (diagonal ![1, 1, 0]) 0 0,
      s3Bordered !![A 0 0, A 0 1, c 0; A 1 0, A 1 1, c 1; 0, 0, 0] 0 0] : Tensor3 ℝ 4 4 4) 8 := by
  let K₀ : M3 := diagonal ![1, 1, 0]
  let K₁ : M3 := !![A 0 0, A 0 1, c 0; A 1 0, A 1 1, c 1; 0, 0, 0]
  let ac := A *ᵥ c
  have hdet_ac : ac 0 * c 1 - ac 1 * c 0 ≠ 0 := by
    intro h0
    let n : Fin 2 → ℝ := ![-c 1, c 0]
    have hn : n ≠ 0 := by
      intro hz; rcases hc with h | h
      · exact h (by simpa [n] using congrFun hz 1)
      · exact h (by have := congrFun hz 0; simp [n] at this; exact this)
    have hnc : n ⬝ᵥ c = 0 := by simp [n, dotProduct, Fin.sum_univ_two]; ring
    have hnAc : n ⬝ᵥ ac = 0 := by simp [n, ac, dotProduct, Fin.sum_univ_two]; linear_combination -h0
    have hnA_dot_c : (n ᵥ* A) ⬝ᵥ c = 0 := by rw [← Matrix.dotProduct_mulVec]; exact hnAc
    have hnn : c 0 ^ 2 + c 1 ^ 2 ≠ 0 := (sum_sq_pos hc).ne'
    let μ := ((n ᵥ* A) ⬝ᵥ n) / (c 0 ^ 2 + c 1 ^ 2)
    have hnA : n ᵥ* A = μ • n := by
      simp only [n, dotProduct, Matrix.vecMul, Fin.sum_univ_two, Matrix.cons_val_zero,
        Matrix.cons_val_one] at hnA_dot_c
      ext i; fin_cases i <;> dsimp
      · simp only [μ, n, dotProduct, Matrix.vecMul, Fin.sum_univ_two, Matrix.cons_val_zero,
          Matrix.cons_val_one]
        rw [div_mul_eq_mul_div, eq_div_iff hnn]; linear_combination c 0 * hnA_dot_c
      · simp only [μ, n, dotProduct, Matrix.vecMul, Fin.sum_univ_two, Matrix.cons_val_zero,
          Matrix.cons_val_one]
        rw [div_mul_eq_mul_div, eq_div_iff hnn]; linear_combination c 1 * hnA_dot_c
    let M := (-μ) • K₀ + (1 : ℝ) • K₁
    have hMker1 : Mᵀ *ᵥ ![n 0, n 1, 0] = 0 := by
      rw [Matrix.mulVec_transpose]
      have e0 := congrFun hnA 0; have e1 := congrFun hnA 1
      simp only [Matrix.vecMul, dotProduct, Fin.sum_univ_two, Pi.smul_apply, smul_eq_mul] at e0 e1
      ext j; fin_cases j <;> simp [M, K₀, K₁, Matrix.vecMul, dotProduct, Fin.sum_univ_three]
      · linear_combination e0
      · linear_combination e1
      · simpa [dotProduct, Fin.sum_univ_two] using hnc
    have hMker2 : Mᵀ *ᵥ ![0, 0, 1] = 0 := by
      rw [Matrix.mulVec_transpose]; ext j; fin_cases j <;>
        simp [M, K₀, K₁, Matrix.vecMul, dotProduct, Fin.sum_univ_three]
    have hker_li : LinearIndependent ℝ ![(![n 0, n 1, 0] : V3), (![0, 0, 1] : V3)] := by
      rw [linearIndependent_fin2]
      refine ⟨by intro h; have := congrFun h 2; norm_num at this, fun t ht => ?_⟩
      have h2 := congrFun ht 2; simp at h2
      apply hn; ext i; fin_cases i
      · simpa [h2] using (congrFun ht 0).symm
      · simpa [h2] using (congrFun ht 1).symm
    have hrk : M.rank ≤ 1 := by
      rw [← Matrix.rank_transpose]; exact rank_le_one_of_two_ker3 Mᵀ _ _ hker_li hMker1 hMker2
    have hrk2 := hfull (-μ) 1 (Or.inr one_ne_zero); change M.rank = 2 at hrk2; omega
  let P : M3 := !![ac 0, c 0, 0; ac 1, c 1, 0; 0, 0, 1]
  have hP : P.det ≠ 0 := by
    have : P.det = ac 0 * c 1 - ac 1 * c 0 := by simp [P, Matrix.det_fin_three]; ring
    rw [this]; exact hdet_ac
  have hPinv : P⁻¹.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv]; exact isUnit_iff_ne_zero.mp (isUnit_iff_ne_zero.mpr hP).ringInverse
  let A' := P⁻¹ * K₁ * P; let a₀ := A' 0 0; let a₁ := A' 1 0
  let L : M3 := !![1, 0, 0; a₀, 1, 0; 0, 0, 1]; let R : M3 := !![1, 0, 0; -a₀, 1, 0; -a₁, -a₀, 1]
  have hL : (L * P⁻¹).det ≠ 0 := by
    rw [Matrix.det_mul]; exact mul_ne_zero (by norm_num [L, Matrix.det_fin_three]) hPinv
  have hR : (P * R).det ≠ 0 := by
    rw [Matrix.det_mul]; exact mul_ne_zero hP (by norm_num [R, Matrix.det_fin_three])
  apply bordered_lift3 B u v K₀ K₁ (L * P⁻¹) (P * R) hL hR
  have hPK0 : P⁻¹ * K₀ * P = K₀ := by
    have h1 : K₀ * P = P * K₀ := by ext i j; fin_cases i <;> fin_cases j <;> simp [K₀, P, Matrix.mul_apply, Fin.sum_univ_three]
    rw [Matrix.mul_assoc P⁻¹, h1, ← Matrix.mul_assoc,
      Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP), Matrix.one_mul]
  have hA'eq : A' = !![a₀, 1, 0; a₁, 0, 1; 0, 0, 0] := by
    have hPA' : P * A' = K₁ * P := by
      dsimp [A']; rw [← Matrix.mul_assoc, ← Matrix.mul_assoc,
        Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP), Matrix.one_mul]
    have hcol0 : (K₁ * P) 0 0 = ac 0 * a₀ + c 0 * a₁ ∧ (K₁ * P) 1 0 = ac 1 * a₀ + c 1 * a₁ := by
      have e0 := congrFun (congrFun hPA' 0) 0; have e1 := congrFun (congrFun hPA' 1) 0
      simp only [P, Matrix.mul_apply, Fin.sum_univ_three, Matrix.of_apply,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, zero_mul, add_zero] at e0 e1
      exact ⟨by simpa [P, Matrix.mul_apply, Fin.sum_univ_three] using e0.symm,
             by simpa [P, Matrix.mul_apply, Fin.sum_univ_three] using e1.symm⟩
    have hK1P : K₁ * P = P * !![a₀, 1, 0; a₁, 0, 1; 0, 0, 0] := by
      ext i j; fin_cases i <;> fin_cases j
      · simpa [P, Matrix.mul_apply, Fin.sum_univ_three] using hcol0.1
      · simp [K₁, P, ac, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Fin.sum_univ_two]
      · simp [K₁, P, Matrix.mul_apply, Fin.sum_univ_three]
      · simpa [P, Matrix.mul_apply, Fin.sum_univ_three] using hcol0.2
      · simp [K₁, P, ac, Matrix.mul_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Fin.sum_univ_two]
      · simp [K₁, P, Matrix.mul_apply, Fin.sum_univ_three]
      · simp [K₁, P, Matrix.mul_apply, Fin.sum_univ_three]
      · simp [K₁, P, Matrix.mul_apply, Fin.sum_univ_three]
      · simp [K₁, P, Matrix.mul_apply, Fin.sum_univ_three]
    dsimp [A']; rw [Matrix.mul_assoc, hK1P, ← Matrix.mul_assoc,
      Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP), Matrix.one_mul]
  have hK0' : (L * P⁻¹) * K₀ * (P * R) = l2Core0 := by
    calc (L * P⁻¹) * K₀ * (P * R) = L * (P⁻¹ * K₀ * P) * R := by noncomm_ring
      _ = L * K₀ * R := by rw [hPK0]
      _ = l2Core0 := by ext i j; fin_cases i <;> fin_cases j <;>
          simp [L, K₀, R, l2Core0, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_three]
  have hK1' : (L * P⁻¹) * K₁ * (P * R) = l2Core1 := by
    calc (L * P⁻¹) * K₁ * (P * R) = L * A' * R := by dsimp [A']; noncomm_ring
      _ = l2Core1 := by rw [hA'eq]; ext i j; fin_cases i <;> fin_cases j <;> simp [L, R, l2Core1, Matrix.mul_apply, Fin.sum_univ_three]
  rw [hK0', hK1']
  exact bordered_L2_canonical_hasRankLe_eight (fun k => (L * P⁻¹) * B k * (P * R))
    (fun k => (L * P⁻¹) *ᵥ u k) (fun k => v k ᵥ* (P * R))
    (linIndep_mulVec3 hu _ hL) (linIndep_vecMul3 hv _ hR)

private theorem bordered_any_core_hasRankLe_eight
    (B : Fin 2 → M3) (u v : Fin 2 → V3) (K₀ K₁ : M3)
    (hu : LinearIndependent ℝ u) (hv : LinearIndependent ℝ v) :
    HasRankLe (![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
      s3Bordered K₀ 0 0, s3Bordered K₁ 0 0] : Tensor3 ℝ 4 4 4) 8 := by
  let N : Tensor3 ℝ 4 4 4 := ![s3Bordered (B 0) (u 0) (v 0), s3Bordered (B 1) (u 1) (v 1),
    s3Bordered K₀ 0 0, s3Bordered K₁ 0 0]
  change HasRankLe N 8
  by_cases hreg : ∃ s t : ℝ, (s • K₀ + t • K₁).det ≠ 0
  · exact bordered_regular_core_hasRankLe_eight B u v K₀ K₁ hu hv hreg
  push Not at hreg
  by_cases hlow : ∃ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) ∧ (s • K₀ + t • K₁).rank ≤ 1
  · obtain ⟨s, t, hst, hrk⟩ := hlow
    let K := s • K₀ + t • K₁
    have hKeq : s • N 2 + t • N 3 = s3Bordered K 0 0 := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [N, K, s3Bordered]
    by_cases hKz : K = 0
    · apply hasRankLe_eight_of_dependent N
      intro hli
      have h0 := Fintype.linearIndependent_iff.mp hli ![0, 0, s, t] (by
        rw [Fin.sum_univ_four]
        simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, zero_smul, zero_add]
        rw [hKeq, hKz]; ext i j; fin_cases i <;> fin_cases j <;> simp [s3Bordered])
      rcases hst with hs | ht
      · exact hs (h0 2)
      · exact ht (h0 3)
    · have hKrank : K.rank = 1 := by
        have hpos : 0 < K.rank := by
          by_contra h0; push Not at h0
          have hr0 : K.rank = 0 := Nat.eq_zero_of_le_zero h0
          apply hKz; ext i j
          have hker : LinearMap.range K.mulVecLin = ⊥ := Submodule.finrank_eq_zero.mp hr0
          have hv0 : K *ᵥ Pi.single j 1 = 0 := by
            have hmem : K.mulVecLin (Pi.single j 1) ∈ (⊥ : Submodule ℝ V3) :=
              hker ▸ LinearMap.mem_range_self K.mulVecLin (Pi.single j 1)
            exact hmem
          simpa [Matrix.mulVec_single_one] using congrFun hv0 i
        change K.rank ≤ 1 at hrk; omega
      have hNrank : (s3Bordered K 0 0).rank = 1 := by
        apply le_antisymm
        · let L43 : Matrix (Fin 4) (Fin 3) ℝ := !![1, 0, 0; 0, 1, 0; 0, 0, 1; 0, 0, 0]
          let R34 : Matrix (Fin 3) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0]
          have hpad : s3Bordered K 0 0 = L43 * K * R34 := by
            ext i j; fin_cases i <;> fin_cases j <;>
              simp [s3Bordered, L43, R34, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_three]
          rw [hpad, ← hKrank]; exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)
        · have hsub : (s3Bordered K 0 0).submatrix Fin.castSucc Fin.castSucc = K := by
            ext i j; fin_cases i <;> fin_cases j <;> simp [s3Bordered]
          rw [← hKrank, ← hsub]; exact Matrix.rank_submatrix_le _ _ _
      apply rank_le_eight_of_rankOne_slice N; left
      refine ⟨![0, 0, s, t], fun h => by rcases hst with hs | ht; exact hs (congrFun h 2); exact ht (congrFun h 3), ?_⟩
      simpa [Fin.sum_univ_four, hKeq] using hNrank
  push Not at hlow
  have hfull : ∀ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) → (s • K₀ + t • K₁).rank = 2 := by
    intro s t hst
    have hgt := hlow s t hst
    obtain ⟨w, hw, hMw⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr (hreg s t)
    have hk : 1 ≤ Module.finrank ℝ (LinearMap.ker (s • K₀ + t • K₁).mulVecLin) :=
      Submodule.one_le_finrank_iff.mpr ((Submodule.ne_bot_iff _).mpr ⟨w, hMw, hw⟩)
    have hdim := (s • K₀ + t • K₁).mulVecLin.finrank_range_add_finrank_ker
    change (s • K₀ + t • K₁).rank + _ = _ at hdim
    simp only [Module.finrank_pi, Fintype.card_fin] at hdim; omega
  have hK0rank : K₀.rank = 2 := by simpa using hfull 1 0 (Or.inl one_ne_zero)
  have hex := Matrix.exists_rank_normal_form K₀
  rw [hK0rank] at hex
  obtain ⟨V, U, e, hV, hU, hform⟩ := hex
  let p : Fin 3 ≃ Fin 3 := e.trans finSumFinEquiv
  let Pperm : M3 := Matrix.of fun i j => if p.symm i = j then 1 else 0
  let Qperm : M3 := Matrix.of fun i j => if p i = j then 1 else 0
  have hPQ : Pperm * Qperm = 1 := by
    ext i j
    simp only [Pperm, Qperm, Matrix.mul_apply, Matrix.one_apply, Matrix.of_apply,
      ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte,
      Equiv.apply_symm_apply]
  let L₃ := Pperm * V; let R₃ := U * Qperm
  have hL₃ : L₃.det ≠ 0 := by
    rw [Matrix.det_mul]; exact mul_ne_zero (Matrix.det_ne_zero_of_right_inverse hPQ)
      (isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det V).mp hV))
  have hR₃ : R₃.det ≠ 0 := by
    rw [Matrix.det_mul]; exact mul_ne_zero (isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det U).mp hU))
      (Matrix.det_ne_zero_of_right_inverse (mul_eq_one_comm.mp hPQ))
  apply bordered_lift3 B u v K₀ K₁ L₃ R₃ hL₃ hR₃
  have hK0_norm : L₃ * K₀ * R₃ = diagonal ![1, 1, 0] := by
    have hmul : L₃ * K₀ * R₃ = (V * K₀ * U).submatrix p.symm p.symm := by
      have hassoc : L₃ * K₀ * R₃ = Pperm * ((V * K₀ * U) * Qperm) := by dsimp [L₃, R₃]; noncomm_ring
      rw [hassoc]; ext i j
      rw [Matrix.mul_apply]
      simp only [Pperm, Matrix.of_apply, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq,
        Finset.mem_univ, ↓reduceIte]
      rw [Matrix.mul_apply]
      simp only [Qperm, Matrix.of_apply, mul_ite, mul_one, mul_zero, ← Equiv.eq_symm_apply,
        Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte, Matrix.submatrix_apply]
    rw [hmul, hform]
    have hp (i : Fin 3) : e (p.symm i) = (finSumFinEquiv : Fin 2 ⊕ Fin 1 ≃ Fin 3).symm i := e.apply_symm_apply _
    ext i j; simp only [Matrix.submatrix_apply]; rw [hp i, hp j]
    fin_cases i <;> fin_cases j <;>
      (change (Matrix.fromBlocks (1 : Matrix (Fin 2) (Fin 2) ℝ) (0 : Matrix (Fin 2) (Fin 1) ℝ)
        (0 : Matrix (Fin 1) (Fin 2) ℝ) (0 : Matrix (Fin 1) (Fin 1) ℝ)) _ _ = _;
       simp [finSumFinEquiv, Fin.addCases])
  rw [hK0_norm]
  let B' : Fin 2 → M3 := fun k => L₃ * B k * R₃
  let u' : Fin 2 → V3 := fun k => L₃ *ᵥ u k
  let v' : Fin 2 → V3 := fun k => v k ᵥ* R₃
  let K₁' : M3 := L₃ * K₁ * R₃
  have hu' : LinearIndependent ℝ u' := linIndep_mulVec3 hu L₃ hL₃
  have hv' : LinearIndependent ℝ v' := linIndep_vecMul3 hv R₃ hR₃
  change HasRankLe ![s3Bordered (B' 0) (u' 0) (v' 0), s3Bordered (B' 1) (u' 1) (v' 1),
    s3Bordered (diagonal ![1, 1, 0]) 0 0, s3Bordered K₁' 0 0] 8
  have hfull' : ∀ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) → (s • (diagonal ![1, 1, 0] : M3) + t • K₁').rank = 2 := by
    intro s t hst
    have heq : s • (diagonal ![1, 1, 0] : M3) + t • K₁' = L₃ * (s • K₀ + t • K₁) * R₃ := by
      rw [← hK0_norm]; dsimp [K₁']; noncomm_ring
    rw [heq, Matrix.rank_mul_eq_left_of_isUnit_det R₃ (L₃ * (s • K₀ + t • K₁)) (isUnit_iff_ne_zero.mpr hR₃),
      Matrix.rank_mul_eq_right_of_isUnit_det L₃ (s • K₀ + t • K₁) (isUnit_iff_ne_zero.mpr hL₃)]
    exact hfull s t hst
  have hreg' : ∀ s t : ℝ, (s • (diagonal ![1, 1, 0] : M3) + t • K₁').det = 0 := by
    intro s t
    have heq : s • (diagonal ![1, 1, 0] : M3) + t • K₁' = L₃ * (s • K₀ + t • K₁) * R₃ := by
      rw [← hK0_norm]; dsimp [K₁']; noncomm_ring
    rw [heq, Matrix.det_mul, Matrix.det_mul, hreg s t, mul_zero, zero_mul]
  let A : M2 := K₁'.submatrix Fin.castSucc Fin.castSucc
  let c : Fin 2 → ℝ := ![K₁' 0 2, K₁' 1 2]; let r : Fin 2 → ℝ := ![K₁' 2 0, K₁' 2 1]
  have hd0 : K₁' 2 2 = 0 ∧ r 0 * c 0 + r 1 * c 1 = 0 ∧
      r 0 * (A 1 1 * c 0 - A 0 1 * c 1) + r 1 * (-A 1 0 * c 0 + A 0 0 * c 1) = 0 := by
    have h0 := hreg' 0 1; have h1 := hreg' 1 1; have h2 := hreg' (-1) 1; have h3 := hreg' 2 1
    simp only [Matrix.det_fin_three, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
      Matrix.diagonal_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h0 h1 h2 h3
    norm_num at h0 h1 h2 h3
    have hd : K₁' 2 2 = 0 := by linarith
    have hrc : K₁' 2 0 * K₁' 0 2 + K₁' 2 1 * K₁' 1 2 = 0 := by rw [hd] at h0 h1 h2; linarith
    have hradj : K₁' 2 0 * (K₁' 1 1 * K₁' 0 2 - K₁' 0 1 * K₁' 1 2) +
        K₁' 2 1 * (-K₁' 1 0 * K₁' 0 2 + K₁' 0 0 * K₁' 1 2) = 0 := by rw [hd] at h0; linear_combination -h0
    exact ⟨hd, hrc, hradj⟩
  have hK1'_eq : K₁' = !![A 0 0, A 0 1, c 0; A 1 0, A 1 1, c 1; r 0, r 1, 0] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [A, c, r, hd0.1]
  by_cases hr0 : r 0 = 0 ∧ r 1 = 0
  · by_cases hc0 : c 0 = 0 ∧ c 1 = 0
    · -- Case 3a: `c = 0, r = 0`.
      have hdisc : A.trace ^ 2 - 4 * A.det < 0 := by
        by_contra hge; push Not at hge
        let lam := (A.trace + Real.sqrt (A.trace ^ 2 - 4 * A.det)) / 2
        have hsq : Real.sqrt (A.trace ^ 2 - 4 * A.det) ^ 2 = A.trace ^ 2 - 4 * A.det := Real.sq_sqrt hge
        have hAdet : (A - lam • 1).det = 0 := by
          simp only [Matrix.det_fin_two, Matrix.trace_fin_two, Matrix.sub_apply, Matrix.smul_apply,
            Matrix.one_apply, smul_eq_mul, Fin.reduceEq, ↓reduceIte, lam] at hsq ⊢; nlinarith
        let M := (-lam) • (diagonal ![1, 1, 0] : M3) + (1 : ℝ) • K₁'
        have hMsub : M = !![A 0 0 - lam, A 0 1, 0; A 1 0, A 1 1 - lam, 0; 0, 0, 0] := by
          dsimp only [M]; rw [hK1'_eq]; ext i j; fin_cases i <;> fin_cases j <;> simp [hc0.1, hc0.2, hr0.1, hr0.2] <;> ring
        obtain ⟨w, hw, hAw⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hAdet
        have hker_li : LinearIndependent ℝ ![(![w 0, w 1, 0] : V3), (![0, 0, 1] : V3)] := by
          rw [linearIndependent_fin2]
          refine ⟨by intro h; have := congrFun h 2; norm_num at this, fun t ht => ?_⟩
          have h2 := congrFun ht 2; simp at h2
          apply hw; ext i; fin_cases i
          · simpa [h2] using (congrFun ht 0).symm
          · simpa [h2] using (congrFun ht 1).symm
        have hker1 : M *ᵥ ![w 0, w 1, 0] = 0 := by
          rw [hMsub]; ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three]
          · simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_two] using congrFun hAw 0
          · simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_two] using congrFun hAw 1
        have hker2 : M *ᵥ ![0, 0, 1] = 0 := by
          rw [hMsub]; ext i; fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three]
        have hrk : M.rank ≤ 1 := rank_le_one_of_two_ker3 M _ _ hker_li hker1 hker2
        have := hfull' (-lam) 1 (Or.inr one_ne_zero); change M.rank = 2 at this; omega
      let α := A.trace / 2; let β := Real.sqrt ((4 * A.det - A.trace ^ 2) / 4)
      have hβ : 0 < β := Real.sqrt_pos.mpr (by linarith)
      have hβ2 : β ^ 2 = (4 * A.det - A.trace ^ 2) / 4 := Real.sq_sqrt (by linarith)
      let P2 : M2 := !![1, 0; -α / β, β⁻¹]
      have hP2 : P2.det ≠ 0 := by rw [Matrix.det_fin_two]; simp [P2, hβ.ne']
      apply bordered_slice23 B' u' v' (diagonal ![1, 1, 0]) K₁' P2 hP2
      let J := β⁻¹ • (A - α • 1)
      have hJtr : J 0 0 + J 1 1 = 0 := by dsimp [J, α]; simp [Matrix.trace_fin_two]; field_simp [hβ.ne']; ring
      have hJdet : J 0 0 * J 1 1 - J 0 1 * J 1 0 = 1 := by
        dsimp [J, α]; simp only [Matrix.one_apply,
          Matrix.trace_fin_two, Matrix.det_fin_two, Fin.reduceEq, ↓reduceIte] at hβ2 ⊢
        field_simp [hβ.ne']; nlinarith
      have hJ10 : J 1 0 ≠ 0 := fun h0 => by
        rw [h0, mul_zero, sub_zero] at hJdet
        rw [show J 1 1 = -J 0 0 by linarith] at hJdet
        nlinarith [sq_nonneg (J 0 0)]
      let S3 : M3 := !![1, J 0 0, 0; 0, J 1 0, 0; 0, 0, 1]
      have hS3 : S3.det ≠ 0 := by
        have hd : S3.det = J 1 0 := by simp [S3, Matrix.det_fin_three]
        rw [hd]; exact hJ10
      have hS3inv : S3⁻¹.det ≠ 0 := by
        rw [Matrix.det_nonsing_inv]; exact isUnit_iff_ne_zero.mp (isUnit_iff_ne_zero.mpr hS3).ringInverse
      apply bordered_lift3 B' u' v' _ _ S3⁻¹ S3 hS3inv hS3
      have hK2 : S3⁻¹ * (P2 0 0 • (diagonal ![1, 1, 0] : M3) + P2 0 1 • K₁') * S3 = complexCore0 := by
        have h1 : (diagonal ![1, 1, 0] : M3) * S3 = S3 * complexCore0 := by
          ext i j; fin_cases i <;> fin_cases j <;> simp [S3, complexCore0, Matrix.mul_apply, Fin.sum_univ_three]
        simp only [P2, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, one_smul, zero_smul, add_zero]
        rw [Matrix.mul_assoc, h1, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul S3 (isUnit_iff_ne_zero.mpr hS3), Matrix.one_mul]
      have hK3 : S3⁻¹ * (P2 1 0 • (diagonal ![1, 1, 0] : M3) + P2 1 1 • K₁') * S3 = complexCore1 := by
        have hJblock : P2 1 0 • (diagonal ![1, 1, 0] : M3) + P2 1 1 • K₁' =
            !![J 0 0, J 0 1, 0; J 1 0, J 1 1, 0; 0, 0, 0] := by
          rw [hK1'_eq]; ext i j; fin_cases i <;> fin_cases j <;>
            simp [P2, J, hc0.1, hc0.2, hr0.1, hr0.2] <;> field_simp [hβ.ne'] <;> ring
        rw [hJblock]
        have h1 : (!![J 0 0, J 0 1, 0; J 1 0, J 1 1, 0; 0, 0, 0] : M3) * S3 = S3 * complexCore1 := by
          ext i j; fin_cases i <;> fin_cases j <;> simp [S3, complexCore1, Matrix.mul_apply, Fin.sum_univ_three]
          · linear_combination -hJdet + J 0 0 * hJtr
          · linear_combination J 1 0 * hJtr
        rw [Matrix.mul_assoc, h1, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul S3 (isUnit_iff_ne_zero.mpr hS3), Matrix.one_mul]
      rw [hK2, hK3]
      exact bordered_complex2_canonical_hasRankLe_eight (fun k => S3⁻¹ * B' k * S3)
        (fun k => S3⁻¹ *ᵥ u' k) (fun k => v' k ᵥ* S3)
        (linIndep_mulVec3 hu' S3⁻¹ hS3inv) (linIndep_vecMul3 hv' S3 hS3)
    · -- Case 3b: `c ≠ 0, r = 0`.
      have hK1_r0 : K₁' = !![A 0 0, A 0 1, c 0; A 1 0, A 1 1, c 1; 0, 0, 0] := by rw [hK1'_eq, hr0.1, hr0.2]
      rw [hK1_r0] at hfull' ⊢
      exact singular_c_nonzero_r_zero_hasRankLe_eight B' u' v' A c hu' hv'
        (by by_contra h; push Not at h; exact hc0 h) hfull'
  · by_cases hc0 : c 0 = 0 ∧ c 1 = 0
    · -- Case 3c: `c = 0, r ≠ 0` → transpose reduces to Case 3b.
      have htr := singular_c_nonzero_r_zero_hasRankLe_eight (fun k => (B' k)ᵀ) v' u' Aᵀ r hv' hu'
        (by by_contra h; push Not at h; exact hr0 h) (fun s t hst => by
          have heq : (s • (diagonal ![1, 1, 0] : M3) + t • K₁')ᵀ =
              s • (diagonal ![1, 1, 0] : M3) + t • !![Aᵀ 0 0, Aᵀ 0 1, r 0; Aᵀ 1 0, Aᵀ 1 1, r 1; 0, 0, 0] := by
            rw [hK1'_eq, hc0.1, hc0.2]; ext i j; fin_cases i <;> fin_cases j <;> simp
          rw [← heq, Matrix.rank_transpose]; exact hfull' s t hst)
      convert hasRankLe_transpose htr using 1
      ext k i j; fin_cases k <;> fin_cases i <;> fin_cases j <;> simp [hK1'_eq, hc0.1, hc0.2, s3Bordered]
    · -- Case 3d: `c ≠ 0, r ≠ 0` → reduce to `L₁ ⊕ L₁ᵀ`.
      have hc : c 0 ≠ 0 ∨ c 1 ≠ 0 := by by_contra h; push Not at h; exact hc0 h
      have hr : r 0 ≠ 0 ∨ r 1 ≠ 0 := by by_contra h; push Not at h; exact hr0 h
      let nc := c 0 ^ 2 + c 1 ^ 2; let nr := r 0 ^ 2 + r 1 ^ 2
      have hnc : 0 < nc := sum_sq_pos hc; have hnr : 0 < nr := sum_sq_pos hr
      let P : M3 := !![c 0, r 0, 0; c 1, r 1, 0; 0, 0, 1]
      have hP : P.det ≠ 0 := by
        have hd : P.det = c 0 * r 1 - c 1 * r 0 := by simp [P, Matrix.det_fin_three]; ring
        rw [hd]; intro hz
        have hsq : (c 0 * r 1 - c 1 * r 0) ^ 2 + (r 0 * c 0 + r 1 * c 1) ^ 2 = nc * nr := by dsimp [nc, nr]; ring
        rw [hz, hd0.2.1] at hsq; nlinarith [mul_pos hnc hnr]
      let L_a : M3 := diagonal ![1, 1, nr⁻¹] * P⁻¹
      have hLa : L_a.det ≠ 0 := by
        rw [Matrix.det_mul, Matrix.det_diagonal, Matrix.det_nonsing_inv]
        exact mul_ne_zero (by simp [Fin.prod_univ_three, hnr.ne'])
          (isUnit_iff_ne_zero.mp (isUnit_iff_ne_zero.mpr hP).ringInverse)
      apply bordered_lift3 B' u' v' (diagonal ![1, 1, 0]) K₁' L_a P hLa hP
      have hK0a : L_a * (diagonal ![1, 1, 0] : M3) * P = diagonal ![1, 1, 0] := by
        have h1 : (diagonal ![1, 1, 0] : M3) * P = P * diagonal ![1, 1, 0] := by
          ext i j; fin_cases i <;> fin_cases j <;> simp [P, Matrix.mul_apply, Fin.sum_univ_three]
        dsimp [L_a]
        calc diagonal ![1, 1, nr⁻¹] * P⁻¹ * diagonal ![1, 1, 0] * P
            = diagonal ![1, 1, nr⁻¹] * (P⁻¹ * (diagonal ![1, 1, 0] * P)) := by noncomm_ring
          _ = diagonal ![1, 1, nr⁻¹] * ((P⁻¹ * P) * diagonal ![1, 1, 0]) := by rw [h1]; noncomm_ring
          _ = diagonal ![1, 1, nr⁻¹] * diagonal ![1, 1, 0] := by
              rw [Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP), Matrix.one_mul]
          _ = diagonal ![1, 1, 0] := by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three]
      rw [hK0a]
      let K₁a := L_a * K₁' * P
      have hK1a : K₁a 0 2 = 1 ∧ K₁a 1 0 = 0 ∧ K₁a 1 2 = 0 ∧ K₁a 2 0 = 0 ∧ K₁a 2 1 = 1 ∧ K₁a 2 2 = 0 := by
        have hinv : P⁻¹ = P.det⁻¹ • P.adjugate := by rw [Matrix.inv_def, Ring.inverse_eq_inv]
        have hPdet : P.det = c 0 * r 1 - c 1 * r 0 := by simp [P, Matrix.det_fin_three]; ring
        have hdet_ne : c 0 * r 1 - c 1 * r 0 ≠ 0 := by rwa [← hPdet]
        have hPinv_e : P⁻¹ = (c 0 * r 1 - c 1 * r 0)⁻¹ • !![r 1, -r 0, 0; -c 1, c 0, 0; 0, 0, c 0 * r 1 - c 1 * r 0] := by
          rw [hinv, hPdet]; ext i j; fin_cases i <;> fin_cases j <;>
            (dsimp; simp only [P, Matrix.adjugate_apply, Matrix.updateRow_apply,
              Matrix.det_fin_three, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
              Matrix.cons_val, Pi.single_apply, Fin.reduceEq, ↓reduceIte]; ring)
        refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
        · simp only [K₁a, L_a, hPinv_e, hK1'_eq, P, Matrix.mul_apply, Matrix.smul_apply,
            Matrix.diagonal_apply, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val, Fin.sum_univ_three, Fin.reduceEq, ↓reduceIte, smul_eq_mul,
            zero_mul, mul_zero, add_zero, zero_add, one_mul, mul_one]
          field_simp [hdet_ne]; ring
        · simp only [K₁a, L_a, hPinv_e, hK1'_eq, P, Matrix.mul_apply, Matrix.smul_apply,
            Matrix.diagonal_apply, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val, Fin.sum_univ_three, Fin.reduceEq, ↓reduceIte, smul_eq_mul,
            zero_mul, mul_zero, add_zero, zero_add, one_mul]
          field_simp [hdet_ne]
          have hid : (r 0 * c 0 + r 1 * c 1) * (A 1 1 * c 0 ^ 2 - (A 0 1 + A 1 0) * c 0 * c 1 + A 0 0 * c 1 ^ 2) -
              (c 0 * r 1 - c 1 * r 0) * (-c 1 * (A 0 0 * c 0 + A 0 1 * c 1) + c 0 * (A 1 0 * c 0 + A 1 1 * c 1)) =
              nc * (r 0 * (A 1 1 * c 0 - A 0 1 * c 1) + r 1 * (-A 1 0 * c 0 + A 0 0 * c 1)) := by dsimp [nc]; ring
          rw [hd0.2.1, zero_mul, zero_sub, hd0.2.2, mul_zero, neg_eq_zero] at hid
          linear_combination (mul_eq_zero.mp hid).resolve_left hdet_ne
        · simp only [K₁a, L_a, hPinv_e, hK1'_eq, P, Matrix.mul_apply, Matrix.smul_apply,
            Matrix.diagonal_apply, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val, Fin.sum_univ_three, Fin.reduceEq, ↓reduceIte, smul_eq_mul,
            zero_mul, mul_zero, add_zero, zero_add, one_mul, mul_one]
          field_simp [hdet_ne]; ring
        · simp only [K₁a, L_a, hPinv_e, hK1'_eq, P, Matrix.mul_apply, Matrix.smul_apply,
            Matrix.diagonal_apply, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val, Fin.sum_univ_three, Fin.reduceEq, ↓reduceIte, smul_eq_mul,
            zero_mul, mul_zero, add_zero, zero_add]
          field_simp [hdet_ne, hnr.ne']; linear_combination hd0.2.1
        · simp only [K₁a, L_a, hPinv_e, hK1'_eq, P, Matrix.mul_apply, Matrix.smul_apply,
            Matrix.diagonal_apply, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val, Fin.sum_univ_three, Fin.reduceEq, ↓reduceIte, smul_eq_mul,
            zero_mul, mul_zero, add_zero, zero_add]
          field_simp [hdet_ne, hnr.ne']; rfl
        · simp only [K₁a, L_a, hPinv_e, hK1'_eq, P, Matrix.mul_apply, Matrix.smul_apply,
            Matrix.diagonal_apply, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
            Matrix.cons_val, Fin.sum_univ_three, Fin.reduceEq, ↓reduceIte, smul_eq_mul,
            zero_mul, mul_zero, add_zero, zero_add, mul_one]
      let a₀₀ := K₁a 0 0; let a₀₁ := K₁a 0 1; let a₁₁ := K₁a 1 1
      let P2s : M2 := !![1, 0; -a₁₁, 1]
      have hP2s : P2s.det ≠ 0 := by norm_num [P2s, Matrix.det_fin_two]
      apply bordered_slice23 (fun k => L_a * B' k * P) (fun k => L_a *ᵥ u' k) (fun k => v' k ᵥ* P)
        (diagonal ![1, 1, 0]) K₁a P2s hP2s
      let L_b : M3 := !![1, 0, -a₀₁; 0, 1, 0; 0, 0, 1]
      let R_b : M3 := !![1, 0, 0; 0, 0, 1; -(a₀₀ - a₁₁), 1, 0]
      have hLb : L_b.det ≠ 0 := by norm_num [L_b, Matrix.det_fin_three]
      have hRb : R_b.det ≠ 0 := by
        have hd : R_b.det = -1 := by simp [R_b, Matrix.det_fin_three]
        rw [hd]; norm_num
      apply bordered_lift3 (fun k => L_a * B' k * P) (fun k => L_a *ᵥ u' k) (fun k => v' k ᵥ* P) _ _ L_b R_b hLb hRb
      have hK0b : L_b * (P2s 0 0 • (diagonal ![1, 1, 0] : M3) + P2s 0 1 • K₁a) * R_b = l1Core0 := by
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [P2s, L_b, R_b, l1Core0, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_three,
            Matrix.diagonal_apply]
      have hK1b : L_b * (P2s 1 0 • (diagonal ![1, 1, 0] : M3) + P2s 1 1 • K₁a) * R_b = l1Core1 := by
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [P2s, L_b, R_b, l1Core1, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_three,
            Matrix.diagonal_apply,
            show K₁a 0 0 = a₀₀ from rfl, show K₁a 0 1 = a₀₁ from rfl, show K₁a 1 1 = a₁₁ from rfl,
            hK1a.1, hK1a.2.1, hK1a.2.2.1, hK1a.2.2.2.1, hK1a.2.2.2.2.1, hK1a.2.2.2.2.2]
      rw [hK0b, hK1b]
      exact bordered_L1L1T_canonical_hasRankLe_eight (fun k => L_b * (L_a * B' k * P) * R_b)
        (fun k => L_b *ᵥ (L_a *ᵥ u' k)) (fun k => (v' k ᵥ* P) ᵥ* R_b)
        (linIndep_mulVec3 (linIndep_mulVec3 hu' L_a hLa) L_b hLb)
        (linIndep_vecMul3 (linIndep_vecMul3 hv' P hP) R_b hRb)

/-- **R43 Lemma 1.1 & Theorem 1 (`r43_theorem_one_hasRankLe_eight`):**
If `T : Tensor3 ℝ 4 4 4` contains a rank-2 matrix `P ∈ span(range T)` and there exists
`k ≠ 0` such that `P *ᵥ k = 0` and `∀ X ∈ span(range T), X *ᵥ k ∈ range P`, then
`HasRankLe T 8`. -/
public theorem r43_theorem_one_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (P : Matrix (Fin 4) (Fin 4) ℝ) (k : Fin 4 → ℝ)
    (hP_mem : P ∈ Submodule.span ℝ (Set.range T))
    (hP_rank : P.rank = 2)
    (hk_ne : k ≠ 0)
    (hPk : P *ᵥ k = 0)
    (hVk : ∀ X ∈ Submodule.span ℝ (Set.range T), X *ᵥ k ∈ LinearMap.range P.mulVecLin) :
    HasRankLe T 8 := by
  classical
  have hker_dim : Module.finrank ℝ (LinearMap.ker P.mulVecLin) = 2 := by
    have hdim := P.mulVecLin.finrank_range_add_finrank_ker
    change P.rank + _ = _ at hdim
    simp only [Module.finrank_pi, Fintype.card_fin] at hdim; omega
  let bIm := Module.finBasisOfFinrankEq ℝ (LinearMap.range P.mulVecLin) hP_rank
  have hw_li : LinearIndependent ℝ (fun i : Fin 2 => (bIm i).val) :=
    bIm.linearIndependent.map' (LinearMap.range P.mulVecLin).subtype
      (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  obtain ⟨w₂, hw2⟩ := exists_linearIndependent_snoc_of_lt_finrank hw_li (by simp)
  obtain ⟨w₃, hw3⟩ := exists_linearIndependent_snoc_of_lt_finrank hw2 (by simp)
  let βL := basisOfPiSpaceOfLinearIndependent hw3
  have hk_li : LinearIndependent ℝ (fun _ : Fin 1 => (⟨k, hPk⟩ : LinearMap.ker P.mulVecLin)) := by
    rw [Fintype.linearIndependent_iff]; intro c hc i; fin_cases i
    simp only [Fin.sum_univ_one] at hc
    exact (smul_eq_zero.mp (congrArg Subtype.val hc)).resolve_right hk_ne
  obtain ⟨k', hk'⟩ := exists_linearIndependent_snoc_of_lt_finrank hk_li (by rw [hker_dim]; norm_num)
  have hk2_li : LinearIndependent ℝ ![k'.val, k] := by
    have h1 := hk'.map' (LinearMap.ker P.mulVecLin).subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
    rw [Fintype.linearIndependent_iff] at h1 ⊢
    intro c hc
    have hres := h1 ![c 1, c 0] (by simp [Fin.sum_univ_two, Fin.snoc] at hc ⊢; rw [add_comm]; exact hc)
    intro i; fin_cases i; exact hres 1; exact hres 0
  choose v hv using fun i : Fin 2 => (bIm i).property
  have hβR_li : LinearIndependent ℝ ![v 0, v 1, k'.val, k] := by
    rw [Fintype.linearIndependent_iff]
    intro c hc
    have hPsum := congrArg (fun x : V4 => P *ᵥ x) hc
    simp only [Fin.sum_univ_four, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_zero,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
      show P *ᵥ v 0 = (bIm 0).val from hv 0, show P *ᵥ v 1 = (bIm 1).val from hv 1,
      show P *ᵥ k'.val = 0 from k'.property, hPk, smul_zero, add_zero] at hPsum
    have hc01 := Fintype.linearIndependent_iff.mp hw_li ![c 0, c 1] (by simpa [Fin.sum_univ_two] using hPsum)
    have h0 : c 0 = 0 := hc01 0; have h1 : c 1 = 0 := hc01 1
    have hc23 := Fintype.linearIndependent_iff.mp hk2_li ![c 2, c 3]
      (by simpa [Fin.sum_univ_four, Fin.sum_univ_two, h0, h1] using hc)
    intro i; fin_cases i; exact h0; exact h1; exact hc23 0; exact hc23 1
  let βR := basisOfPiSpaceOfLinearIndependent hβR_li
  let e₀ := Pi.basisFun ℝ (Fin 4)
  let L := βL.toMatrix e₀; let R := e₀.toMatrix βR
  have hL_inv : e₀.toMatrix βL * L = 1 := e₀.toMatrix_mul_toMatrix_flip βL
  have hR_inv : R * βR.toMatrix e₀ = 1 := e₀.toMatrix_mul_toMatrix_flip βR
  have hL_mulVec (x : V4) : L *ᵥ x = βL.repr x := by
    have h := Module.Basis.toMatrix_mulVec_repr e₀ βL x
    change L *ᵥ x = βL.repr x at h
    exact h
  have hR_mulVec (i : Fin 4) : R *ᵥ Pi.single i 1 = βR i := by
    ext j; simp [R, e₀, Module.Basis.toMatrix_apply]
  let T' : Tensor3 ℝ 4 4 4 := fun u => L * T u * R
  suffices hT' : HasRankLe T' 8 by
    convert hasRankLe_mul_right (βR.toMatrix e₀) (hasRankLe_mul_left (e₀.toMatrix βL) hT') using 1
    funext u
    calc T u = (e₀.toMatrix βL * L) * T u * (R * βR.toMatrix e₀) := by rw [hL_inv, hR_inv]; simp
      _ = e₀.toMatrix βL * (L * T u * R) * βR.toMatrix e₀ := by noncomm_ring
  have hP'_eq : L * P * R = diagonal ![1, 1, 0, 0] := by
    have hcol (j : Fin 4) : (L * P * R) *ᵥ Pi.single j 1 = (diagonal ![1, 1, 0, 0] : M4) *ᵥ Pi.single j 1 := by
      rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hR_mulVec, hL_mulVec]
      fin_cases j <;> dsimp
      · rw [show βR 0 = v 0 by simp [βR], show P *ᵥ v 0 = (bIm 0).val from hv 0,
          show (bIm 0).val = βL 0 by simp [βL, Fin.snoc]]
        ext i; fin_cases i <;> simp
      · rw [show βR 1 = v 1 by simp [βR], show P *ᵥ v 1 = (bIm 1).val from hv 1,
          show (bIm 1).val = βL 1 by simp [βL, Fin.snoc]]
        ext i; fin_cases i <;> simp
      · rw [show βR 2 = k'.val by simp [βR], show P *ᵥ k'.val = 0 from k'.property, map_zero]
        ext i; fin_cases i <;> simp
      · rw [show βR 3 = k by simp [βR], hPk, map_zero]
        ext i; fin_cases i <;> simp
    ext i j
    have h := congrFun (hcol j) i
    simp only [Matrix.mulVec_single_one, Matrix.diagonal_apply] at h ⊢
    by_cases hij : i = j
    · subst hij; simpa using h
    · simpa [hij, Ne.symm hij] using h
  have hP'_mem : (diagonal ![1, 1, 0, 0] : M4) ∈ Submodule.span ℝ (Set.range T') := by
    rw [← hP'_eq]
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hP_mem
    rw [Submodule.mem_span_range_iff_exists_fun ℝ]
    exact ⟨c, by rw [← hc, Matrix.mul_sum, Matrix.sum_mul]; refine Finset.sum_congr rfl fun u _ => by simp [T']⟩
  have hcol3 (u : Fin 4) : T' u 2 3 = 0 ∧ T' u 3 3 = 0 := by
    have hmem : T u *ᵥ k ∈ LinearMap.range P.mulVecLin := hVk (T u) (Submodule.subset_span ⟨u, rfl⟩)
    obtain ⟨a, ha⟩ : ∃ a : Fin 2 → ℝ, T u *ᵥ k = a 0 • βL 0 + a 1 • βL 1 := by
      let y : LinearMap.range P.mulVecLin := ⟨T u *ᵥ k, hmem⟩
      have hy0 := congrArg Subtype.val (bIm.sum_repr y)
      rw [Fin.sum_univ_two] at hy0
      refine ⟨bIm.repr y, ?_⟩
      change y.val = _
      rw [← hy0]; simp [βL, Fin.snoc]
    have hv3 : T' u *ᵥ Pi.single 3 1 = a 0 • Pi.single 0 1 + a 1 • Pi.single 1 1 := by
      dsimp [T']
      rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hR_mulVec,
        show βR 3 = k by simp [βR], ha, hL_mulVec, map_add, map_smul, map_smul, βL.repr_self, βL.repr_self]
      ext i; fin_cases i <;> simp
    exact ⟨by simpa [Matrix.mulVec_single_one] using congrFun hv3 2,
           by simpa [Matrix.mulVec_single_one] using congrFun hv3 3⟩
  by_cases hT'li : ¬ LinearIndependent ℝ T'
  · exact hasRankLe_eight_of_dependent T' hT'li
  push Not at hT'li
  let Mcol := modeB T' 3
  by_cases hM0 : Mcol = 0
  · exact hasRankLe_modeB (hasRankLe_eight_of_dependent (modeB T') (fun hli => hli.ne_zero 3 hM0))
  by_cases hM1 : Mcol.rank = 1
  · apply rank_le_eight_of_rankOne_slice T'; right; right
    exact ⟨Pi.single 3 1, by intro h; have := congrFun h 3; norm_num at this, by simpa [Mcol] using hM1⟩
  have hMle2 : Mcol.rank ≤ 2 := by
    let U42 : Matrix (Fin 4) (Fin 2) ℝ := !![1, 0; 0, 1; 0, 0; 0, 0]
    let V24 : Matrix (Fin 2) (Fin 4) ℝ := !![Mcol 0 0, Mcol 0 1, Mcol 0 2, Mcol 0 3;
      Mcol 1 0, Mcol 1 1, Mcol 1 2, Mcol 1 3]
    have hUV : Mcol = U42 * V24 := by
      ext i u; fin_cases i <;> fin_cases u <;>
        simp [Mcol, modeB, U42, V24, Matrix.mul_apply, Fin.sum_univ_two,
          (hcol3 0).1, (hcol3 0).2, (hcol3 1).1, (hcol3 1).2,
          (hcol3 2).1, (hcol3 2).2, (hcol3 3).1, (hcol3 3).2]
    rw [hUV]; exact (Matrix.rank_mul_le_left U42 V24).trans (by simpa using U42.rank_le_card_width)
  have hMpos : 0 < Mcol.rank := by
    by_contra h0; push Not at h0
    apply hM0; ext i u
    have hker : LinearMap.range Mcol.mulVecLin = ⊥ := Submodule.finrank_eq_zero.mp (Nat.eq_zero_of_le_zero h0)
    have hv0 : Mcol *ᵥ Pi.single u 1 = 0 := by
      have hmem : Mcol.mulVecLin (Pi.single u 1) ∈ (⊥ : Submodule ℝ V4) :=
        hker ▸ LinearMap.mem_range_self Mcol.mulVecLin (Pi.single u 1)
      exact hmem
    simpa [Matrix.mulVec_single_one] using congrFun hv0 i
  have hMrk2 : Mcol.rank = 2 := by omega
  let φ : V4 →ₗ[ℝ] (Fin 2 → ℝ) :=
    { toFun := fun c => ![∑ u, c u * T' u 0 3, ∑ u, c u * T' u 1 3]
      map_add' := fun x y => by ext i; fin_cases i <;> simp [add_mul, Finset.sum_add_distrib]
      map_smul' := fun a x => by ext i; fin_cases i <;> simp [mul_assoc, Finset.mul_sum] }
  have hφ_surj : LinearMap.range φ = ⊤ := by
    have hker_eq : LinearMap.ker φ = LinearMap.ker Mcol.mulVecLin := by
      ext c; simp only [LinearMap.mem_ker]
      constructor
      · intro h; ext i; fin_cases i <;> dsimp
        · have h0 := congrFun h 0
          simp only [φ, LinearMap.coe_mk, AddHom.coe_mk, Matrix.cons_val_zero, Pi.zero_apply] at h0
          change ∑ u, T' u 0 3 * c u = 0
          convert h0 using 1; exact Finset.sum_congr rfl fun _ _ => mul_comm _ _
        · have h1 := congrFun h 1
          simp only [φ, LinearMap.coe_mk, AddHom.coe_mk, Matrix.cons_val_one, Matrix.cons_val_zero,
            Pi.zero_apply] at h1
          change ∑ u, T' u 1 3 * c u = 0
          convert h1 using 1; exact Finset.sum_congr rfl fun _ _ => mul_comm _ _
        · simp [Mcol, modeB, Matrix.mulVec, dotProduct, (hcol3 _).1]
        · simp [Mcol, modeB, Matrix.mulVec, dotProduct, (hcol3 _).2]
      · intro h; ext i; fin_cases i <;> dsimp
        · have h0 : ∑ u, T' u 0 3 * c u = 0 := congrFun h 0
          change ∑ u, c u * T' u 0 3 = 0
          convert h0 using 1; exact Finset.sum_congr rfl fun _ _ => mul_comm _ _
        · have h1 : ∑ u, T' u 1 3 * c u = 0 := congrFun h 1
          change ∑ u, c u * T' u 1 3 = 0
          convert h1 using 1; exact Finset.sum_congr rfl fun _ _ => mul_comm _ _
    have h1 := φ.finrank_range_add_finrank_ker
    have h2 := Mcol.mulVecLin.finrank_range_add_finrank_ker
    change Mcol.rank + _ = _ at h2; rw [hker_eq] at h1
    simp only [V4, Module.finrank_pi, Fintype.card_fin] at h1 h2
    exact Submodule.eq_top_of_finrank_eq (by simp only [Module.finrank_pi, Fintype.card_fin]; omega)
  obtain ⟨c₀, hc₀⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hP'_mem
  have hc₀_ne : c₀ ≠ 0 := fun hz => by rw [hz] at hc₀; have := congrFun (congrFun hc₀ 0) 0; norm_num at this
  have hc₀_ker : c₀ ∈ LinearMap.ker φ := by
    change φ c₀ = 0; ext i; fin_cases i
    · simpa [φ, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul] using congrFun (congrFun hc₀ 0) 3
    · simpa [φ, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul] using congrFun (congrFun hc₀ 1) 3
  have hkerφ_dim : Module.finrank ℝ (LinearMap.ker φ) = 2 := by
    have h1 := φ.finrank_range_add_finrank_ker
    rw [hφ_surj, finrank_top] at h1
    simp only [Module.finrank_pi, Fintype.card_fin] at h1; omega
  have hc₀_li : LinearIndependent ℝ (fun _ : Fin 1 => (⟨c₀, hc₀_ker⟩ : LinearMap.ker φ)) := by
    rw [Fintype.linearIndependent_iff]; intro a ha i; fin_cases i
    simp only [Fin.sum_univ_one] at ha
    exact (smul_eq_zero.mp (congrArg Subtype.val ha)).resolve_right hc₀_ne
  obtain ⟨c₁s, hc₁s⟩ := exists_linearIndependent_snoc_of_lt_finrank hc₀_li (by rw [hkerφ_dim]; norm_num)
  have hc01_li : LinearIndependent ℝ ![c₀, c₁s.val] := by
    convert hc₁s.map' (LinearMap.ker φ).subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective) using 1
    ext i; fin_cases i <;> rfl
  obtain ⟨c₂, hc₂⟩ := LinearMap.mem_range.mp (hφ_surj ▸ Submodule.mem_top : (![1, 0] : Fin 2 → ℝ) ∈ LinearMap.range φ)
  obtain ⟨c₃, hc₃⟩ := LinearMap.mem_range.mp (hφ_surj ▸ Submodule.mem_top : (![0, 1] : Fin 2 → ℝ) ∈ LinearMap.range φ)
  have hc_li : LinearIndependent ℝ ![c₀, c₁s.val, c₂, c₃] := by
    rw [Fintype.linearIndependent_iff]; intro a ha
    have hφa := congrArg φ ha
    simp only [Fin.sum_univ_four, map_add, map_smul, map_zero, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val,
      show φ c₀ = 0 from hc₀_ker, show φ c₁s.val = 0 from c₁s.property,
      hc₂, hc₃, smul_zero, zero_add] at hφa
    have ha2 : a 2 = 0 := by simpa using congrFun hφa 0
    have ha3 : a 3 = 0 := by simpa using congrFun hφa 1
    have ha01 := Fintype.linearIndependent_iff.mp hc01_li ![a 0, a 1]
      (by simpa [Fin.sum_univ_four, Fin.sum_univ_two, ha2, ha3] using ha)
    intro i; fin_cases i; exact ha01 0; exact ha01 1; exact ha2; exact ha3
  let βC := basisOfPiSpaceOfLinearIndependent hc_li
  let M_C : M4 := fun k u => βC k u
  have hMC_det : M_C.det ≠ 0 := by
    have h1 : M_Cᵀ = e₀.toMatrix βC := by ext u k; rfl
    rw [← Matrix.det_transpose, h1]; exact Matrix.det_ne_zero_of_right_inverse (e₀.toMatrix_mul_toMatrix_flip βC)
  let U : Tensor3 ℝ 4 4 4 := fun k => ∑ u : Fin 4, M_C k u • T' u
  suffices hU : HasRankLe U 8 by
    convert hasRankLe_slice_map M_C⁻¹ hU using 1
    funext u; ext i j
    have hinv : M_C⁻¹ * M_C = 1 := Matrix.nonsing_inv_mul M_C (isUnit_iff_ne_zero.mpr hMC_det)
    simp only [U, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    have hterm (v : Fin 4) : ∑ k : Fin 4, M_C⁻¹ u k * (M_C k v * T' v i j) =
        (if u = v then 1 else 0) * T' v i j := by
      have := congrFun (congrFun hinv u) v; simp only [Matrix.mul_apply, Matrix.one_apply] at this
      rw [← this, Finset.sum_mul]; refine Finset.sum_congr rfl fun k _ => by ring
    simp [hterm]
  let Qp : M4 := !![0, 1, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0]
  have hQp : Qpᵀ * Qp = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [Qp, Matrix.mul_apply, Fin.sum_univ_four]
  let N : Tensor3 ℝ 4 4 4 := fun i => Qp * s2RowView U i
  suffices hN : HasRankLe N 8 by
    apply (s2RowView_hasRankLe_iff U 8).mp
    simpa [N, ← Matrix.mul_assoc, hQp] using hasRankLe_mul_left Qpᵀ hN
  have hU0 : U 0 = diagonal ![1, 1, 0, 0] := by simpa [U, M_C, βC] using hc₀
  have hU1_col3 : U 1 0 3 = 0 ∧ U 1 1 3 = 0 := by
    have h : φ c₁s.val = 0 := c₁s.property
    have h0 := congrFun h 0; have h1 := congrFun h 1
    simp only [φ, LinearMap.coe_mk, AddHom.coe_mk, Matrix.cons_val_zero, Matrix.cons_val_one,
      Pi.zero_apply] at h0 h1
    exact ⟨by simpa [U, M_C, βC, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul] using h0,
           by simpa [U, M_C, βC, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul] using h1⟩
  have hU2_col3 : U 2 0 3 = 1 ∧ U 2 1 3 = 0 :=
    ⟨by simpa [U, M_C, βC, φ, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul] using congrFun hc₂ 0,
     by simpa [U, M_C, βC, φ, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul] using congrFun hc₂ 1⟩
  have hU3_col3 : U 3 0 3 = 0 ∧ U 3 1 3 = 1 :=
    ⟨by simpa [U, M_C, βC, φ, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul] using congrFun hc₃ 0,
     by simpa [U, M_C, βC, φ, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul] using congrFun hc₃ 1⟩
  have hU_bot3 (k : Fin 4) : U k 2 3 = 0 ∧ U k 3 3 = 0 := by
    refine ⟨?_, ?_⟩ <;> simp [U, Matrix.sum_apply, Matrix.smul_apply, (hcol3 _).1, (hcol3 _).2]
  let B0 : M3 := (N 0).submatrix Fin.castSucc Fin.castSucc
  let B1 : M3 := (N 1).submatrix Fin.castSucc Fin.castSucc
  let K0 : M3 := (N 2).submatrix Fin.castSucc Fin.castSucc
  let K1 : M3 := (N 3).submatrix Fin.castSucc Fin.castSucc
  have hN_entry (k i j : Fin 4) : N k i j = U ((![1, 2, 3, 0] : Fin 4 → Fin 4) i) k j := by
    dsimp only [N]
    rw [Matrix.mul_apply, Fin.sum_univ_four]
    fin_cases i <;> simp [Qp, s2RowView]
  have hN_eq : N = ![s3Bordered B0 ![0, 1, 0] ![1, 0, 0], s3Bordered B1 ![0, 0, 1] ![0, 1, 0],
      s3Bordered K0 0 0, s3Bordered K1 0 0] := by
    have hU0e (i j : Fin 4) : U 0 i j = (diagonal ![1, 1, 0, 0] : M4) i j := congrFun (congrFun hU0 i) j
    funext k; fin_cases k <;> ext i j <;> fin_cases i <;> fin_cases j <;>
      simp [hN_entry, B0, B1, K0, K1, s3Bordered, hU0e,
        hU1_col3.1, hU1_col3.2, hU2_col3.1, hU2_col3.2, hU3_col3.1, hU3_col3.2,
        (hU_bot3 1).1, (hU_bot3 1).2,
        (hU_bot3 2).1, (hU_bot3 2).2, (hU_bot3 3).1, (hU_bot3 3).2]
  rw [hN_eq]
  apply bordered_any_core_hasRankLe_eight ![B0, B1] ![(![0, 1, 0] : V3), ![0, 0, 1]]
    ![(![1, 0, 0] : V3), ![0, 1, 0]] K0 K1
  · rw [linearIndependent_fin2]
    exact ⟨by intro h; have := congrFun h 2; norm_num at this,
           fun t ht => by have := congrFun ht 1; norm_num at this⟩
  · rw [linearIndependent_fin2]
    exact ⟨by intro h; have := congrFun h 1; norm_num at this,
           fun t ht => by have := congrFun ht 0; norm_num at this⟩

/-- **100% Unconditional Leaf C Closure (`leafC21_all_hasRankLe_eight`):**
For EVERY `P : C21Params` (regardless of `rank(d, e)` or the cone syzygy),
`HasRankLe (c21Tensor P) 8`. -/
public theorem leafC21_all_hasRankLe_eight (P : C21Params) : HasRankLe (c21Tensor P) 8 := by
  obtain ⟨hmem, hrank, hne, hker, hincl, _⟩ := leafC21_transpose_r43_hypothesis P
  have htr := r43_theorem_one_hasRankLe_eight (c21TransposeTensor P) c21ProjP c21VecE3
    hmem hrank hne hker hincl
  simpa [c21TransposeTensor, Matrix.transpose_transpose] using hasRankLe_transpose htr

end Maxrank444.Real
