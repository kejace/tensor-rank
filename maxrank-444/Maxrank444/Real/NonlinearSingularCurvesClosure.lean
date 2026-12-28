module

public import Maxrank444.Foundations.TensorRank
public import Maxrank444.Real.OvaloidPointedCone
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Maxrank444.Real.OvaloidPointedConeSealed
import Maxrank444.Real.FactorLemma4RRank8
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Normed.Operator.BoundedLinearMaps
import Mathlib.Tactic

/-!
# Nonlinear Singular Curves Closure (R62 §7, Audit #84 Target 3)

Formalizes the two nonlinear singular-curve theorems from R62 §7:

1. **Smooth double conic tilting (Lemma 7.2):**
   - `conic_contact_subset_single_ray`: contact of a pointed convex cone with a smooth conic in a
     supporting hyperplane lies in a single nonnegative ray.
   - `double_conic_tilted_strict_hyperplane`: tilting `h₀` by `ε • (±u₃)` strictly supports `K`
     and misses `C \ {0}`.
   - `double_conic_tilted_strict_hyperplane_avoiding_finset`: simultaneous avoidance of `K \ {0}`,
     `C \ {0}`, and any finite set of nonzero rays.
   - `exists_strict_hyperplane_of_double_conic_and_finite_exterior_zeros`: application to an
     ovaloid quartic `f` with `f ≤ 0` on `ker h₀`, producing a strictly negative hyperplane.

2. **Double twisted cubic `F_A(x) = Q(x)ᵀ A Q(x)` (Theorem 7.3):**
   - `twistedCubicQuartic_singular_on_curve`: `F_A` vanishes together with all directional
     derivatives along `t ↦ (1, t, t², t³)` and `(0, 0, 0, 1)`.
   - `twisted_cubic_quartic_has_4R_line_explicit` and `twisted_cubic_quartic_has_4R_line`:
     unconditional elementary 4R line for every nondegenerate indefinite symmetric `3 × 3` matrix
     `A` (via `GL₂(ℝ)` equivariance and explicit sign-alternating lines in all three positions
     relative to the Veronese conic `z₁² - 4 z₀ z₂ = 0`).
   - `twisted_cubic_quartic_hasRankLe_eight`: `HasRankLe T 8` whenever
     `det(∑ k, x k • T k) = F_A(x)` for a nondegenerate indefinite symmetric `3 × 3` matrix `A`.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real

open Matrix Set Filter Topology
open Maxrank444.Real.OvaloidPointedCone

/-! ### Part 1: Smooth Double Conic Tilting (R62 Lemma 7.2) -/

private lemma conic_timelike_ne_zero (h₀ u₁ u₂ u₃ : Space →ₗ[ℝ] ℝ)
    (hker : ∀ x, h₀ x = 0 → u₁ x = 0 → u₂ x = 0 → u₃ x = 0 → x = 0)
    {x : Space} (hx0 : x ≠ 0) (hh : h₀ x = 0)
    (hq : (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2) : u₃ x ≠ 0 := by
  intro hu3
  have hsq : (u₁ x) ^ 2 + (u₂ x) ^ 2 = 0 := by rw [hq, hu3]; ring
  exact hx0 (hker x hh (by nlinarith [sq_nonneg (u₁ x), sq_nonneg (u₂ x)])
    (by nlinarith [sq_nonneg (u₁ x), sq_nonneg (u₂ x)]) hu3)

/-- Any two nonzero points of `K ∩ ker h₀` inside the smooth conic
`(u₁ x)² + (u₂ x)² = (u₃ x)²` are positive scalar multiples of each other. -/
theorem conic_contact_subset_single_ray
    (K : Set Space) (hconv : Convex ℝ K)
    (hpoint : ∀ x ∈ K, -x ∈ K → x = 0)
    (hsmul : ∀ c : ℝ, 0 ≤ c → ∀ x ∈ K, c • x ∈ K)
    (h₀ u₁ u₂ u₃ : Space →ₗ[ℝ] ℝ)
    (hker : ∀ x, h₀ x = 0 → u₁ x = 0 → u₂ x = 0 → u₃ x = 0 → x = 0)
    (hsub : ∀ x ∈ K, h₀ x = 0 → (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2)
    {x y : Space} (hxK : x ∈ K) (hx0 : x ≠ 0) (hhx : h₀ x = 0)
    (hyK : y ∈ K) (hy0 : y ≠ 0) (hhy : h₀ y = 0) :
    ∃ c : ℝ, 0 < c ∧ y = c • x := by
  have hadd : x + y ∈ K := by
    have hm := hconv hxK hyK (a := (1 / 2 : ℝ)) (b := (1 / 2 : ℝ)) (by norm_num) (by norm_num) (by norm_num)
    simpa only [smul_add, smul_smul, show (2 : ℝ) * (1 / 2) = 1 by norm_num, one_smul] using
      hsmul 2 (by norm_num) _ hm
  have hqx := hsub x hxK hhx
  have hqy := hsub y hyK hhy
  have hqxy := hsub (x + y) hadd (by rw [map_add, hhx, hhy, add_zero])
  simp only [map_add] at hqxy
  have hdot : u₁ x * u₁ y + u₂ x * u₂ y = u₃ x * u₃ y := by linarith
  have hlag : (u₁ x * u₃ y - u₃ x * u₁ y) ^ 2 + (u₂ x * u₃ y - u₃ x * u₂ y) ^ 2 = 0 := by
    nlinarith [hqx, hqy, hdot]
  have h1 : u₁ x * u₃ y = u₃ x * u₁ y := by
    nlinarith [sq_nonneg (u₁ x * u₃ y - u₃ x * u₁ y), sq_nonneg (u₂ x * u₃ y - u₃ x * u₂ y)]
  have h2 : u₂ x * u₃ y = u₃ x * u₂ y := by
    nlinarith [sq_nonneg (u₁ x * u₃ y - u₃ x * u₁ y), sq_nonneg (u₂ x * u₃ y - u₃ x * u₂ y)]
  have ha3 : u₃ x ≠ 0 := conic_timelike_ne_zero h₀ u₁ u₂ u₃ hker hx0 hhx hqx
  have hb3 : u₃ y ≠ 0 := conic_timelike_ne_zero h₀ u₁ u₂ u₃ hker hy0 hhy hqy
  let c : ℝ := u₃ y / u₃ x
  have hc_ne : c ≠ 0 := div_ne_zero hb3 ha3
  have hy_eq : y = c • x := sub_eq_zero.mp (hker _ (by simp [hhy, hhx])
    (by simp only [map_sub, map_smul, smul_eq_mul, c]; field_simp [ha3]; linarith)
    (by simp only [map_sub, map_smul, smul_eq_mul, c]; field_simp [ha3]; linarith)
    (by simp only [map_sub, map_smul, smul_eq_mul, c]; field_simp [ha3]; ring))
  refine ⟨c, lt_of_le_of_ne ?_ hc_ne.symm, hy_eq⟩
  by_contra hlt
  have hneg : c < 0 := lt_of_not_ge hlt
  have hnx : -x ∈ K := by
    have hmem := hsmul (-c)⁻¹ (inv_nonneg.mpr (neg_nonneg.mpr hneg.le)) y hyK
    rwa [hy_eq, smul_smul, inv_neg, neg_mul, inv_mul_cancel₀ hc_ne, neg_one_smul] at hmem
  exact hx0 (hpoint x hxK hnx)

/-- **R62 Lemma 7.2 (Smooth double conic tilting):**
Tilting `h₀` by `ε • (±u₃)` yields a functional strictly positive on `K \ {0}` and
nonvanishing on `C \ {0}`. -/
theorem double_conic_tilted_strict_hyperplane
    (K : Set Space) (hclosed : IsClosed K) (hconv : Convex ℝ K)
    (hpoint : ∀ x ∈ K, -x ∈ K → x = 0)
    (hsmul : ∀ c : ℝ, 0 ≤ c → ∀ x ∈ K, c • x ∈ K)
    (h₀ u₁ u₂ u₃ : Space →ₗ[ℝ] ℝ)
    (hker : ∀ x, h₀ x = 0 → u₁ x = 0 → u₂ x = 0 → u₃ x = 0 → x = 0)
    (hnonneg : ∀ x ∈ K, 0 ≤ h₀ x)
    (hsub : ∀ x ∈ K, h₀ x = 0 → (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2) :
    ∃ (ℓ : Space →ₗ[ℝ] ℝ) (ε : ℝ), 0 < ε ∧
      StrictlySupports K (h₀ + ε • ℓ) ∧
      ∀ x, h₀ x = 0 → (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2 → x ≠ 0 →
        (h₀ + ε • ℓ) x ≠ 0 := by
  classical
  have hℓ_exists : ∃ ℓ : Space →ₗ[ℝ] ℝ,
      (∀ x ∈ K, h₀ x = 0 → x ≠ 0 → 0 < ℓ x) ∧
      (∀ x, h₀ x = 0 → (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2 → x ≠ 0 → ℓ x ≠ 0) := by
    by_cases hcont : ∃ p₀ ∈ K, h₀ p₀ = 0 ∧ p₀ ≠ 0
    · obtain ⟨p₀, hpK, hhp, hp0⟩ := hcont
      have hu3p : u₃ p₀ ≠ 0 := conic_timelike_ne_zero h₀ u₁ u₂ u₃ hker hp0 hhp (hsub p₀ hpK hhp)
      rcases lt_or_gt_of_ne hu3p with hneg | hpos
      · refine ⟨-u₃, fun x hxK hhx hx0 ↦ ?_, fun x hhx hqx hx0 ↦
          neg_ne_zero.mpr (conic_timelike_ne_zero h₀ u₁ u₂ u₃ hker hx0 hhx hqx)⟩
        obtain ⟨c, hc, rfl⟩ := conic_contact_subset_single_ray K hconv hpoint hsmul h₀ u₁ u₂ u₃
          hker hsub hpK hp0 hhp hxK hx0 hhx
        simp only [LinearMap.neg_apply, map_smul, smul_eq_mul]; nlinarith
      · refine ⟨u₃, fun x hxK hhx hx0 ↦ ?_, fun x hhx hqx hx0 ↦
          conic_timelike_ne_zero h₀ u₁ u₂ u₃ hker hx0 hhx hqx⟩
        obtain ⟨c, hc, rfl⟩ := conic_contact_subset_single_ray K hconv hpoint hsmul h₀ u₁ u₂ u₃
          hker hsub hpK hp0 hhp hxK hx0 hhx
        rw [map_smul, smul_eq_mul]; exact mul_pos hc hpos
    · push Not at hcont
      exact ⟨u₃, fun x hxK hhx hx0 ↦ False.elim (hx0 (hcont x hxK hhx)),
        fun x hhx hqx hx0 ↦ conic_timelike_ne_zero h₀ u₁ u₂ u₃ hker hx0 hhx hqx⟩
  obtain ⟨ℓ, hℓ_pos, hℓ_conic⟩ := hℓ_exists
  let S : Set Space := K ∩ Metric.sphere 0 1
  have hS_compact : IsCompact S := by
    simpa only [S, inter_comm] using (isCompact_sphere (0 : Space) 1).inter_right hclosed
  let S' : Set Space := S ∩ {x | ℓ x ≤ 0}
  have hS'_compact : IsCompact S' :=
    hS_compact.inter_right (isClosed_le ℓ.continuous_of_finiteDimensional continuous_const)
  have hε_exists : ∃ ε : ℝ, 0 < ε ∧ ∀ x ∈ S, 0 < (h₀ + ε • ℓ) x := by
    by_cases hne : S'.Nonempty
    · obtain ⟨x_min, hx_min, hmin⟩ :=
        hS'_compact.exists_isMinOn hne h₀.continuous_of_finiteDimensional.continuousOn
      obtain ⟨y_min, _, hymin⟩ :=
        hS'_compact.exists_isMinOn hne ℓ.continuous_of_finiteDimensional.continuousOn
      have hm_pos : 0 < h₀ x_min := lt_of_le_of_ne (hnonneg x_min hx_min.1.1) fun heq ↦
        not_lt_of_ge hx_min.2 (hℓ_pos x_min hx_min.1.1 heq.symm
          fun h0 ↦ by have hs := hx_min.1.2; simp [h0] at hs)
      let M : ℝ := max 0 (-ℓ y_min)
      have hM_nn : 0 ≤ M := le_max_left _ _
      have hM_ge : -ℓ y_min ≤ M := le_max_right _ _
      let ε : ℝ := h₀ x_min / (2 * (M + 1))
      have hε_pos : 0 < ε := by positivity
      refine ⟨ε, hε_pos, fun x hxS ↦ ?_⟩
      simp only [LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]
      by_cases hℓx : 0 < ℓ x
      · nlinarith [hnonneg x hxS.1]
      · have hxS' : x ∈ S' := ⟨hxS, le_of_not_gt hℓx⟩
        have h1 : h₀ x_min ≤ h₀ x := hmin hxS'
        have h2 : ℓ y_min ≤ ℓ x := hymin hxS'
        have hεM : ε * M < h₀ x_min := by
          have hden : 0 < 2 * (M + 1) := by positivity
          have : ε * (2 * (M + 1)) = h₀ x_min := by dsimp [ε]; field_simp [hden.ne']
          nlinarith
        nlinarith
    · rw [Set.not_nonempty_iff_eq_empty] at hne
      refine ⟨1, one_pos, fun x hxS ↦ ?_⟩
      have hℓx : 0 < ℓ x := by_contra fun hn ↦ by
        have : x ∈ S' := ⟨hxS, le_of_not_gt hn⟩; rw [hne] at this; exact this
      simp only [LinearMap.add_apply, one_smul]; linarith [hnonneg x hxS.1]
  obtain ⟨ε, hε_pos, hεS⟩ := hε_exists
  refine ⟨ℓ, ε, hε_pos, fun x hxK hx0 ↦ ?_, fun x hhx hqx hx0 ↦ ?_⟩
  · let y : Space := ‖x‖⁻¹ • x
    have hyS : y ∈ S := ⟨hsmul _ (inv_nonneg.mpr (norm_nonneg _)) x hxK,
      by simp [y, norm_smul, norm_ne_zero_iff.mpr hx0]⟩
    rw [show x = ‖x‖ • y by simp [y, smul_smul, norm_ne_zero_iff.mpr hx0], map_smul, smul_eq_mul]
    exact mul_pos (norm_pos_iff.mpr hx0) (hεS y hyS)
  · simp only [LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, hhx, zero_add]
    exact mul_ne_zero hε_pos.ne' (hℓ_conic x hhx hqx hx0)

private lemma finite_ray_avoidance_open (S : Finset Space)
    (U : Set (Space →L[ℝ] ℝ)) (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ φ ∈ U, ∀ p ∈ S, p ≠ 0 → φ p ≠ 0 := by
  classical
  induction S using Finset.induction_on generalizing U with
  | empty => obtain ⟨φ, hφ⟩ := hne; exact ⟨φ, hφ, by simp⟩
  | @insert p S _ ih =>
    by_cases hp : p = 0
    · subst p; simpa using ih U hU hne
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hp
    let L := ContinuousLinearMap.apply ℝ ℝ p
    have hd : Dense {φ : Space →L[ℝ] ℝ | φ p ≠ 0} :=
      interior_eq_empty_iff_dense_compl.mp <| by_contra fun hn ↦ by
        have htop := L.ker.eq_top_of_nonempty_interior' (Set.nonempty_iff_ne_empty.mpr hn)
        have hm : (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ) ∈ L.ker := by rw [htop]; trivial
        exact hi hm
    obtain ⟨φ, hφ, havoid⟩ := ih (U ∩ {φ | φ p ≠ 0})
      (hU.inter (isOpen_ne_fun L.continuous continuous_const))
      (by simpa only [inter_comm] using hd.inter_open_nonempty U hU hne)
    exact ⟨φ, hφ.1, fun q hq hq0 ↦ (Finset.mem_insert.mp hq).elim (fun h ↦ h ▸ hφ.2) (havoid q · hq0)⟩

/-- **R62 Lemma 7.2 with finite-set avoidance:** A tilted strict supporting hyperplane can
simultaneously avoid `K \ {0}`, the smooth conic `C \ {0}`, and any finite set `S` of nonzero rays. -/
theorem double_conic_tilted_strict_hyperplane_avoiding_finset
    (K : Set Space) (hclosed : IsClosed K) (hconv : Convex ℝ K)
    (hpoint : ∀ x ∈ K, -x ∈ K → x = 0)
    (hsmul : ∀ c : ℝ, 0 ≤ c → ∀ x ∈ K, c • x ∈ K)
    (h₀ u₁ u₂ u₃ : Space →ₗ[ℝ] ℝ)
    (hker : ∀ x, h₀ x = 0 → u₁ x = 0 → u₂ x = 0 → u₃ x = 0 → x = 0)
    (hnonneg : ∀ x ∈ K, 0 ≤ h₀ x)
    (hsub : ∀ x ∈ K, h₀ x = 0 → (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2)
    (S : Finset Space) :
    ∃ φ : Space →ₗ[ℝ] ℝ, StrictlySupports K φ ∧
      (∀ x, h₀ x = 0 → (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2 → x ≠ 0 → φ x ≠ 0) ∧
      (∀ p ∈ S, p ≠ 0 → φ p ≠ 0) := by
  obtain ⟨ℓ, ε, _, hsup₀, hconic₀⟩ := double_conic_tilted_strict_hyperplane K hclosed hconv hpoint
    hsmul h₀ u₁ u₂ u₃ hker hnonneg hsub
  let BK : Set Space := K ∩ Metric.sphere 0 1
  have hBK : IsCompact BK := by
    simpa only [BK, inter_comm] using (isCompact_sphere (0 : Space) 1).inter_right hclosed
  let C : Set Space := {x | h₀ x = 0 ∧ (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2}
  have hBC : IsCompact (C ∩ Metric.sphere 0 1) := by
    have hC : IsClosed C := (isClosed_eq h₀.continuous_of_finiteDimensional continuous_const).inter
      (isClosed_eq ((u₁.continuous_of_finiteDimensional.pow 2).add
        (u₂.continuous_of_finiteDimensional.pow 2)) (u₃.continuous_of_finiteDimensional.pow 2))
    simpa only [inter_comm] using (isCompact_sphere (0 : Space) 1).inter_right hC
  have heval : Continuous (fun p : (Space →L[ℝ] ℝ) × Space ↦ p.1 p.2) :=
    isBoundedBilinearMap_apply.continuous
  have hUK : IsOpen {φ : Space →L[ℝ] ℝ | ∀ x ∈ BK, 0 < φ x} := by
    rw [isOpen_iff_mem_nhds]; intro φ hφ
    exact hBK.eventually_forall_of_forall_eventually fun x hx ↦
      (isOpen_lt continuous_const heval).mem_nhds (hφ x hx)
  have hUC : IsOpen {φ : Space →L[ℝ] ℝ | ∀ x ∈ C ∩ Metric.sphere 0 1, φ x ≠ 0} := by
    rw [isOpen_iff_mem_nhds]; intro φ hφ
    exact hBC.eventually_forall_of_forall_eventually fun x hx ↦
      (isOpen_ne_fun heval continuous_const).mem_nhds (hφ x hx)
  have hne : ({φ : Space →L[ℝ] ℝ | ∀ x ∈ BK, 0 < φ x} ∩
      {φ : Space →L[ℝ] ℝ | ∀ x ∈ C ∩ Metric.sphere 0 1, φ x ≠ 0}).Nonempty :=
    ⟨(h₀ + ε • ℓ).toContinuousLinearMap,
      fun x hx ↦ hsup₀ x hx.1 (fun h0 ↦ by have hs := hx.2; simp [h0] at hs),
      fun x hx ↦ hconic₀ x hx.1.1 hx.1.2 (fun h0 ↦ by have hs := hx.2; simp [h0] at hs)⟩
  obtain ⟨φ, ⟨hφK, hφC⟩, havoid⟩ := finite_ray_avoidance_open S _ (hUK.inter hUC) hne
  refine ⟨φ.toLinearMap, fun x hxK hx0 ↦ ?_, fun x hhx hqx hx0 ↦ ?_, havoid⟩
  · let y : Space := ‖x‖⁻¹ • x
    have hy : y ∈ BK := ⟨hsmul _ (inv_nonneg.mpr (norm_nonneg _)) x hxK,
      by simp [y, norm_smul, norm_ne_zero_iff.mpr hx0]⟩
    change 0 < φ x
    rw [show x = ‖x‖ • y by simp [y, smul_smul, norm_ne_zero_iff.mpr hx0], map_smul, smul_eq_mul]
    exact mul_pos (norm_pos_iff.mpr hx0) (hφK y hy)
  · let y : Space := ‖x‖⁻¹ • x
    have hy : y ∈ C ∩ Metric.sphere 0 1 := ⟨⟨by simp [y, hhx], by
      simp only [y, map_smul, smul_eq_mul]; linear_combination (‖x‖⁻¹) ^ 2 * hqx⟩,
      by simp [y, norm_smul, norm_ne_zero_iff.mpr hx0]⟩
    change φ x ≠ 0
    rw [show x = ‖x‖ • y by simp [y, smul_smul, norm_ne_zero_iff.mpr hx0], map_smul, smul_eq_mul]
    exact mul_ne_zero (norm_ne_zero_iff.mpr hx0) (hφC y hy)

/-- **Ovaloid quartic + smooth double conic closure (R62 Lemma 7.2 corollary):**
If an ovaloid quartic `f` satisfies `f ≤ 0` on `ker h₀` with zero set inside the smooth conic
`C`, and every exterior zero ray of `f` lies in `C` or a finite set `S`, then `f` admits a
strictly negative hyperplane. -/
theorem exists_strict_hyperplane_of_double_conic_and_finite_exterior_zeros
    {f : Space → ℝ} (hcont : Continuous f) (hf : QuarticScaling f)
    (hno : ¬ Has4RLine f) (hplane : NoNonnegativePositiveLine f)
    (hgeneric : HasGenericTransversalLine f) {a : Space} (ha : 0 < f a)
    (h₀ u₁ u₂ u₃ : Space →ₗ[ℝ] ℝ)
    (hker : ∀ x, h₀ x = 0 → u₁ x = 0 → u₂ x = 0 → u₃ x = 0 → x = 0)
    (hh₀_le : ∀ x, h₀ x = 0 → f x ≤ 0)
    (hh₀_zero : ∀ x, h₀ x = 0 → f x = 0 → (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2)
    (S : Finset Space)
    (hcov : ∀ x : Space, x ≠ 0 → x ∉ ClosedCone f a → -x ∉ ClosedCone f a → f x = 0 →
      (h₀ x = 0 ∧ (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2) ∨ ∃ p ∈ S, ∃ c : ℝ, x = c • p) :
    ∃ φ : Space →ₗ[ℝ] ℝ, φ ≠ 0 ∧ ∀ x, φ x = 0 → x ≠ 0 → f x < 0 := by
  have hconv := convex_closure_positiveCone hcont hf hno hplane hgeneric ha
  have hpoint := pointed_closure_positiveCone hcont hf hno hplane hgeneric ha
  have hsmul : ∀ c : ℝ, 0 ≤ c → ∀ x ∈ ClosedCone f a, c • x ∈ ClosedCone f a :=
    fun c hc _ hx ↦ nonnegative_smul_mem_closedCone hf ha hx (c := c) hc
  have hha_ne : h₀ a ≠ 0 := fun h0 ↦ not_le_of_gt ha (hh₀_le a h0)
  let h₀' : Space →ₗ[ℝ] ℝ := if 0 < h₀ a then h₀ else -h₀
  have hh₀'_ker : ∀ x, h₀' x = 0 ↔ h₀ x = 0 := fun x ↦ by dsimp [h₀']; split_ifs <;> simp
  have hh₀'_a : 0 < h₀' a := by
    dsimp [h₀']; split_ifs with h
    · exact h
    · simp only [LinearMap.neg_apply, neg_pos]; exact lt_of_le_of_ne (le_of_not_gt h) hha_ne
  have hh₀'_nonneg : ∀ x ∈ ClosedCone f a, 0 ≤ h₀' x := by
    intro y hy; by_contra hneg
    obtain ⟨b, hhb, hbC⟩ := mem_closure_iff.mp hy _
      (isOpen_lt h₀'.continuous_of_finiteDimensional continuous_const) (lt_of_not_ge hneg)
    change h₀' b < 0 at hhb
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp (isOpen_positiveCone hcont hf hno hplane ha) a
      (base_mem hf ha)
    let t : ℝ := h₀' a / (h₀' a - h₀' b)
    have hden : 0 < h₀' a - h₀' b := by linarith
    have ht0 : 0 < t := div_pos hh₀'_a hden
    have h1mt : 0 < 1 - t := sub_pos.mpr ((div_lt_one hden).mpr (by linarith))
    have hq_ball : ∀ w : Space, h₀' w = 0 → ‖w‖ < r →
        let z := (1 - t) • a + t • b + (1 - t) • w
        (u₁ z) ^ 2 + (u₂ z) ^ 2 = (u₃ z) ^ 2 := by
      intro w hhw hwr
      have haw : a + w ∈ ClosedCone f a := subset_closure (hball (by
        rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left]; exact hwr))
      have hzK : (1 - t) • a + t • b + (1 - t) • w ∈ ClosedCone f a := by
        have h := hconv haw (subset_closure hbC) h1mt.le ht0.le (by ring)
        rwa [smul_add, add_right_comm] at h
      have hhz : h₀' ((1 - t) • a + t • b + (1 - t) • w) = 0 := by
        simp only [map_add, map_smul, smul_eq_mul, hhw, mul_zero, add_zero, t]
        field_simp [hden.ne']; ring
      exact hh₀_zero _ ((hh₀'_ker _).mp hhz)
        (le_antisymm (hh₀_le _ ((hh₀'_ker _).mp hhz)) (closedCone_nonneg hcont hzK))
    let L : Space →ₗ[ℝ] (Fin 4 → ℝ) := LinearMap.pi ![h₀', u₁, u₂, u₃]
    have hL_inj : Function.Injective L := by
      rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]; intro x hx; rw [LinearMap.mem_ker] at hx
      exact hker x ((hh₀'_ker x).mp (congrFun hx 0)) (congrFun hx 1) (congrFun hx 2) (congrFun hx 3)
    obtain ⟨w, hw⟩ := LinearMap.surjective_of_injective hL_inj ![0, 1, 0, 0]
    have hhw : h₀' w = 0 := congrFun hw 0
    have hu1w : u₁ w = 1 := congrFun hw 1
    have hu2w : u₂ w = 0 := congrFun hw 2
    have hu3w : u₃ w = 0 := congrFun hw 3
    let δ : ℝ := r / (2 * (‖w‖ + 1))
    have hδ : 0 < δ := by positivity
    have hδ_lt : ‖δ • w‖ < r := by
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos hδ]
      have : δ * (‖w‖ + 1) = r / 2 := by dsimp [δ]; field_simp [show ‖w‖ + 1 ≠ 0 by positivity]
      nlinarith
    have h0 := hq_ball 0 (map_zero _) (by simpa using hr)
    have hp := hq_ball (δ • w) (by rw [map_smul, hhw, smul_zero]) hδ_lt
    have hm := hq_ball ((-δ) • w) (by rw [map_smul, hhw, smul_zero]) (by simpa [norm_smul] using hδ_lt)
    simp only [smul_zero, add_zero, map_add, map_smul, smul_eq_mul, hu1w, hu2w, hu3w] at h0 hp hm
    have hpos : 0 < 2 * ((1 - t) * δ) ^ 2 := by positivity
    linarith
  obtain ⟨φ, hsup, hconic, havoid⟩ :=
    double_conic_tilted_strict_hyperplane_avoiding_finset (ClosedCone f a)
      (closedCone_isClosed f a) hconv hpoint hsmul h₀' u₁ u₂ u₃
      (fun x h0 ↦ hker x ((hh₀'_ker x).mp h0)) hh₀'_nonneg
      (fun x hxK hhx ↦ hh₀_zero x ((hh₀'_ker x).mp hhx)
        (le_antisymm (hh₀_le x ((hh₀'_ker x).mp hhx)) (closedCone_nonneg hcont hxK))) S
  refine ⟨φ, strictSupport_ne_zero hf ha hsup, fun x hφx hx0 ↦
    lt_of_le_of_ne (kernel_nonpos hcont hf hno ha hsup hφx) fun hfx ↦ ?_⟩
  have hxK : x ∉ ClosedCone f a := fun hm ↦ lt_irrefl 0 (hφx ▸ hsup x hm hx0)
  have hnxK : -x ∉ ClosedCone f a := fun hm ↦ by
    have hp := hsup (-x) hm (neg_ne_zero.mpr hx0); rw [map_neg, hφx, neg_zero] at hp; exact lt_irrefl 0 hp
  rcases hcov x hx0 hxK hnxK hfx with ⟨hhx, hqx⟩ | ⟨p, hpS, c, rfl⟩
  · exact hconic x ((hh₀'_ker x).mpr hhx) hqx hx0 hφx
  · rw [map_smul, smul_eq_mul] at hφx
    exact mul_ne_zero (fun h ↦ hx0 (by simp [h])) (havoid p hpS (fun h ↦ hx0 (by simp [h]))) hφx

/-! ### Part 2: Double Twisted Cubic Quartic `F_A = q(Q₀, Q₁, Q₂)` (R62 Theorem 7.3) -/

/-- The three canonical quadric generators of the twisted cubic `Γ ⊂ ℝP³`. -/
def twistedCubicQ (x : Fin 4 → ℝ) : Fin 3 → ℝ :=
  ![x 0 * x 2 - x 1 ^ 2, x 0 * x 3 - x 1 * x 2, x 1 * x 3 - x 2 ^ 2]

/-- The quartic form `F_A(x) = Q(x)ᵀ A Q(x)` singular along the twisted cubic `Γ`. -/
def twistedCubicQuartic (A : Matrix (Fin 3) (Fin 3) ℝ) (x : Fin 4 → ℝ) : ℝ :=
  twistedCubicQ x ⬝ᵥ (A *ᵥ twistedCubicQ x)

/-- Affine parametrization `t ↦ (1, t, t², t³)` of the twisted cubic `Γ`. -/
def twistedCubicPt (t : ℝ) : Fin 4 → ℝ := ![1, t, t ^ 2, t ^ 3]

/-- Point at infinity `(0, 0, 0, 1)` on the twisted cubic `Γ`. -/
def twistedCubicInf : Fin 4 → ℝ := ![0, 0, 0, 1]

private lemma twistedCubicQ_pt (t : ℝ) : twistedCubicQ (twistedCubicPt t) = 0 := by
  ext i; fin_cases i <;> simp [twistedCubicQ, twistedCubicPt] <;> ring

private lemma twistedCubicQ_inf : twistedCubicQ twistedCubicInf = 0 := by
  ext i; fin_cases i <;> simp [twistedCubicQ, twistedCubicInf]

private lemma twistedCubicQuartic_hasDerivAt_zero_of_Q_zero
    (A : Matrix (Fin 3) (Fin 3) ℝ) {p : Fin 4 → ℝ} (hp : twistedCubicQ p = 0) (v : Fin 4 → ℝ) :
    HasDerivAt (fun s : ℝ ↦ twistedCubicQuartic A (p + s • v)) 0 0 := by
  have hp0 : p 0 * p 2 - p 1 ^ 2 = 0 := congrFun hp 0
  have hp1 : p 0 * p 3 - p 1 * p 2 = 0 := congrFun hp 1
  have hp2 : p 1 * p 3 - p 2 ^ 2 = 0 := congrFun hp 2
  let w : ℝ → Fin 3 → ℝ := fun s ↦
    ![p 0 * v 2 + v 0 * p 2 - 2 * p 1 * v 1 + s * (v 0 * v 2 - v 1 ^ 2),
      p 0 * v 3 + v 0 * p 3 - p 1 * v 2 - v 1 * p 2 + s * (v 0 * v 3 - v 1 * v 2),
      p 1 * v 3 + v 1 * p 3 - 2 * p 2 * v 2 + s * (v 1 * v 3 - v 2 ^ 2)]
  have hQ_eq (s : ℝ) : twistedCubicQ (p + s • v) = s • w s := by
    ext i; fin_cases i <;> simp [twistedCubicQ, w, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    · linear_combination hp0
    · linear_combination hp1
    · linear_combination hp2
  have hF_eq : (fun s : ℝ ↦ twistedCubicQuartic A (p + s • v)) =
      fun s ↦ s ^ 2 * (w s ⬝ᵥ (A *ᵥ w s)) := by
    funext s
    simp only [twistedCubicQuartic, hQ_eq, Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct,
      smul_eq_mul]; ring
  rw [hF_eq]
  have hd1 : HasDerivAt (fun s : ℝ ↦ s ^ 2) 0 0 := by simpa using hasDerivAt_pow 2 (0 : ℝ)
  have hw_diff (i : Fin 3) : DifferentiableAt ℝ (fun s ↦ w s i) 0 := by
    fin_cases i <;> dsimp [w] <;> fun_prop
  have hg_diff : DifferentiableAt ℝ (fun s : ℝ ↦ w s ⬝ᵥ (A *ᵥ w s)) 0 := by
    simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_three]
    have h0 := hw_diff 0; have h1 := hw_diff 1; have h2 := hw_diff 2
    fun_prop
  convert hd1.mul hg_diff.hasDerivAt using 1; ring

/-- **Singularity along the twisted cubic:** For every `3 × 3` matrix `A`, `F_A = Qᵀ A Q`
vanishes together with all its directional derivatives along `Γ`. -/
theorem twistedCubicQuartic_singular_on_curve (A : Matrix (Fin 3) (Fin 3) ℝ) :
    (∀ t : ℝ, twistedCubicQuartic A (twistedCubicPt t) = 0 ∧
      ∀ v : Fin 4 → ℝ, HasDerivAt (fun s : ℝ ↦ twistedCubicQuartic A (twistedCubicPt t + s • v)) 0 0) ∧
    (twistedCubicQuartic A twistedCubicInf = 0 ∧
      ∀ v : Fin 4 → ℝ, HasDerivAt (fun s : ℝ ↦ twistedCubicQuartic A (twistedCubicInf + s • v)) 0 0) :=
  ⟨fun t ↦ ⟨by simp [twistedCubicQuartic, twistedCubicQ_pt],
      twistedCubicQuartic_hasDerivAt_zero_of_Q_zero A (twistedCubicQ_pt t)⟩,
   ⟨by simp [twistedCubicQuartic, twistedCubicQ_inf],
      twistedCubicQuartic_hasDerivAt_zero_of_Q_zero A twistedCubicQ_inf⟩⟩

/-! ### `GL₂(ℝ)` equivariance, Veronese conic, and polynomial tail helpers -/

private def gl2M3 (a b c d : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![a ^ 2, a * c, c ^ 2; 2 * a * b, a * d + b * c, 2 * c * d; b ^ 2, b * d, d ^ 2]

private def gl2M4 (a b c d : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![a ^ 3, 3 * a ^ 2 * c, 3 * a * c ^ 2, c ^ 3;
     a ^ 2 * b, a ^ 2 * d + 2 * a * b * c, 2 * a * c * d + b * c ^ 2, c ^ 2 * d;
     a * b ^ 2, 2 * a * b * d + b ^ 2 * c, a * d ^ 2 + 2 * b * c * d, c * d ^ 2;
     b ^ 3, 3 * b ^ 2 * d, 3 * b * d ^ 2, d ^ 3]

private def veroneseForm (z : Fin 3 → ℝ) : ℝ := z 1 ^ 2 - 4 * z 0 * z 2
private def veroneseDual (n : Fin 3 → ℝ) : ℝ := n 1 ^ 2 - n 0 * n 2

private lemma symm_entry {A : Matrix (Fin 3) (Fin 3) ℝ} (hA : Aᵀ = A) (i j : Fin 3) :
    A i j = A j i := congrFun (congrFun hA j) i

private lemma quad3_congr (A M : Matrix (Fin 3) (Fin 3) ℝ) (u v : Fin 3 → ℝ) :
    u ⬝ᵥ ((Mᵀ * A * M) *ᵥ v) = (M *ᵥ u) ⬝ᵥ (A *ᵥ (M *ᵥ v)) := by
  rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
    Matrix.vecMul_transpose]

private lemma symm_dot (A : Matrix (Fin 3) (Fin 3) ℝ) (hA : Aᵀ = A) (u v : Fin 3 → ℝ) :
    u ⬝ᵥ (A *ᵥ v) = v ⬝ᵥ (A *ᵥ u) := by
  rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hA, dotProduct_comm]

private lemma gl2_equivariance (a b c d : ℝ) (x : Fin 4 → ℝ) :
    twistedCubicQ (gl2M4 a b c d *ᵥ x) = (a * d - b * c) ^ 2 • (gl2M3 a b c d *ᵥ twistedCubicQ x) := by
  ext i; fin_cases i <;>
    simp [twistedCubicQ, gl2M3, gl2M4, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> ring

private lemma gl2_quartic (A : Matrix (Fin 3) (Fin 3) ℝ) (a b c d : ℝ) (x : Fin 4 → ℝ) :
    twistedCubicQuartic A (gl2M4 a b c d *ᵥ x) =
      (a * d - b * c) ^ 4 * twistedCubicQuartic ((gl2M3 a b c d)ᵀ * A * gl2M3 a b c d) x := by
  simp only [twistedCubicQuartic, gl2_equivariance, Matrix.mulVec_smul, dotProduct_smul,
    smul_dotProduct, smul_eq_mul, quad3_congr]
  ring

private lemma gl2M3_det (a b c d : ℝ) : (gl2M3 a b c d).det = (a * d - b * c) ^ 3 := by
  simp [gl2M3, Matrix.det_fin_three]; ring

private lemma veroneseForm_gl2M3 (a b c d : ℝ) (z : Fin 3 → ℝ) :
    veroneseForm (gl2M3 a b c d *ᵥ z) = (a * d - b * c) ^ 2 * veroneseForm z := by
  simp [veroneseForm, gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring

private lemma veroneseDual_gl2M3 (a b c d : ℝ) (n : Fin 3 → ℝ) :
    veroneseDual ((gl2M3 a b c d)ᵀ *ᵥ n) = (a * d - b * c) ^ 2 * veroneseDual n := by
  simp [veroneseDual, gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring

private lemma poly3_tail_bound {a3 a2 a1 a0 R : ℝ} (hR : 1 ≤ R) :
    -(|a3| + |a2| + |a1| + |a0|) * R ^ 3 ≤ a3 * R ^ 3 + a2 * R ^ 2 + a1 * R + a0 := by
  have hR0 : 0 ≤ R := by linarith
  have hR2 : R ≤ R ^ 2 := by nlinarith
  have hR3 : R ^ 2 ≤ R ^ 3 := by nlinarith
  have h1 : -|a3| * R ^ 3 ≤ a3 * R ^ 3 := by nlinarith [neg_abs_le a3, pow_nonneg hR0 3]
  have h2 : -|a2| * R ^ 3 ≤ a2 * R ^ 2 := by nlinarith [neg_abs_le a2, abs_nonneg a2, sq_nonneg R]
  have h3 : -|a1| * R ^ 3 ≤ a1 * R := by nlinarith [neg_abs_le a1, abs_nonneg a1]
  have h4 : -|a0| * R ^ 3 ≤ a0 := by nlinarith [neg_abs_le a0, abs_nonneg a0]
  linarith

private lemma eventually_pos_poly4 (p4 p3 p2 p1 p0 : ℝ) (h4 : 0 < p4) :
    ∃ R : ℝ, 1 < R ∧ 0 < p4 * R ^ 4 + p3 * R ^ 3 + p2 * R ^ 2 + p1 * R + p0 ∧
      0 < p4 * (-R) ^ 4 + p3 * (-R) ^ 3 + p2 * (-R) ^ 2 + p1 * (-R) + p0 := by
  let R : ℝ := max 2 ((|p3| + |p2| + |p1| + |p0| + 1) / p4 + 1)
  have hR2 : 2 ≤ R := le_max_left _ _
  have hR1 : 1 ≤ R := by linarith
  have hRdiv : (|p3| + |p2| + |p1| + |p0| + 1) / p4 < R :=
    lt_of_lt_of_le (by linarith) (le_max_right 2 _)
  have hRb : |p3| + |p2| + |p1| + |p0| + 1 < p4 * R := by
    have := (div_lt_iff₀ h4).mp hRdiv; linarith
  have hR3 : 0 < R ^ 3 := pow_pos (by linarith) 3
  refine ⟨R, by linarith, ?_, ?_⟩
  · have hlo := poly3_tail_bound (a3 := p3) (a2 := p2) (a1 := p1) (a0 := p0) hR1
    nlinarith
  · have hlo := poly3_tail_bound (a3 := -p3) (a2 := p2) (a1 := -p1) (a0 := p0) hR1
    rw [abs_neg, abs_neg] at hlo
    have heq : p4 * (-R) ^ 4 + p3 * (-R) ^ 3 + p2 * (-R) ^ 2 + p1 * (-R) + p0 =
        p4 * R ^ 4 + ((-p3) * R ^ 3 + p2 * R ^ 2 + (-p1) * R + p0) := by ring
    rw [heq]; nlinarith

private def Explicit4RLine (f : (Fin 4 → ℝ) → ℝ) : Prop :=
  ∃ (u v : Fin 4 → ℝ), LinearIndependent ℝ ![u, v] ∧
    (∃ s₀ : ℝ, f (u + s₀ • v) ≠ 0) ∧
    ∃ t₁ t₂ t₃ t₄ : ℝ, t₁ < t₂ ∧ t₂ < t₃ ∧ t₃ < t₄ ∧
      f (u + t₁ • v) = 0 ∧ f (u + t₂ • v) = 0 ∧ f (u + t₃ • v) = 0 ∧ f (u + t₄ • v) = 0

private lemma twistedCubicQuartic_scaling (A : Matrix (Fin 3) (Fin 3) ℝ) (c : ℝ) (x : Fin 4 → ℝ) :
    twistedCubicQuartic A (c • x) = c ^ 4 * twistedCubicQuartic A x := by
  have hq : twistedCubicQ (c • x) = c ^ 2 • twistedCubicQ x := by
    ext i; fin_cases i <;> simp [twistedCubicQ, Pi.smul_apply, smul_eq_mul] <;> ring
  simp only [twistedCubicQuartic, hq, Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct,
    smul_eq_mul]; ring

private lemma twistedCubicQuartic_continuous (A : Matrix (Fin 3) (Fin 3) ℝ) :
    Continuous (twistedCubicQuartic A) := by
  unfold twistedCubicQuartic twistedCubicQ
  simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_three, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val]; fun_prop

private lemma explicit4RLine_of_gl2 (A : Matrix (Fin 3) (Fin 3) ℝ) (a b c d : ℝ)
    (hdet : a * d - b * c ≠ 0)
    (h : Explicit4RLine (twistedCubicQuartic ((gl2M3 a b c d)ᵀ * A * gl2M3 a b c d))) :
    Explicit4RLine (twistedCubicQuartic A) := by
  obtain ⟨u, v, hli, ⟨s₀, hs₀⟩, t₁, t₂, t₃, t₄, h12, h23, h34, r1, r2, r3, r4⟩ := h
  have hM4_det : (gl2M4 a b c d).det ≠ 0 := by
    have hd : (gl2M4 a b c d).det = (a * d - b * c) ^ 6 := by
      rw [Matrix.det_succ_row_zero]
      simp [gl2M4, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      ring
    rw [hd]; exact pow_ne_zero 6 hdet
  refine ⟨gl2M4 a b c d *ᵥ u, gl2M4 a b c d *ᵥ v, ?_, ⟨s₀, ?_⟩, t₁, t₂, t₃, t₄, h12, h23, h34,
    ?_, ?_, ?_, ?_⟩
  · rw [LinearIndependent.pair_iff] at hli ⊢; intro r s hrs
    have hmul : gl2M4 a b c d *ᵥ (r • u + s • v) = 0 := by
      rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul]; exact hrs
    have hinv := congrArg (fun w ↦ (gl2M4 a b c d)⁻¹ *ᵥ w) hmul
    rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hM4_det),
      Matrix.one_mulVec, Matrix.mulVec_zero] at hinv
    exact hli r s hinv
  · rw [← Matrix.mulVec_smul, ← Matrix.mulVec_add, gl2_quartic]
    exact mul_ne_zero (pow_ne_zero 4 hdet) hs₀
  · rw [← Matrix.mulVec_smul, ← Matrix.mulVec_add, gl2_quartic, r1, mul_zero]
  · rw [← Matrix.mulVec_smul, ← Matrix.mulVec_add, gl2_quartic, r2, mul_zero]
  · rw [← Matrix.mulVec_smul, ← Matrix.mulVec_add, gl2_quartic, r3, mul_zero]
  · rw [← Matrix.mulVec_smul, ← Matrix.mulVec_add, gl2_quartic, r4, mul_zero]

private lemma explicit4RLine_of_neg (A : Matrix (Fin 3) (Fin 3) ℝ)
    (h : Explicit4RLine (twistedCubicQuartic (-A))) :
    Explicit4RLine (twistedCubicQuartic A) := by
  have heq (x : Fin 4 → ℝ) : twistedCubicQuartic (-A) x = -twistedCubicQuartic A x := by
    simp [twistedCubicQuartic, Matrix.neg_mulVec, dotProduct_neg]
  obtain ⟨u, v, hli, ⟨s₀, hs₀⟩, t₁, t₂, t₃, t₄, h12, h23, h34, r1, r2, r3, r4⟩ := h
  refine ⟨u, v, hli, ⟨s₀, fun h0 ↦ hs₀ (by rw [heq, h0, neg_zero])⟩,
    t₁, t₂, t₃, t₄, h12, h23, h34, ?_, ?_, ?_, ?_⟩ <;> exact neg_eq_zero.mp (by rwa [← heq])

private lemma explicit4RLine_of_five_signs (A : Matrix (Fin 3) (Fin 3) ℝ)
    (u v : Fin 4 → ℝ) (s₀ s₁ s₂ s₃ s₄ : ℝ)
    (hs01 : s₀ < s₁) (hs12 : s₁ < s₂) (hs23 : s₂ < s₃) (hs34 : s₃ < s₄)
    (h0 : 0 < twistedCubicQuartic A (u + s₀ • v))
    (h1 : twistedCubicQuartic A (u + s₁ • v) < 0)
    (h2 : 0 < twistedCubicQuartic A (u + s₂ • v))
    (h3 : twistedCubicQuartic A (u + s₃ • v) < 0)
    (h4 : 0 < twistedCubicQuartic A (u + s₄ • v)) :
    Explicit4RLine (twistedCubicQuartic A) := by
  have hli : LinearIndependent ℝ ![u, v] := by
    rw [LinearIndependent.pair_iff]; intro r s hrs; by_contra hne
    by_cases hr : r = 0
    · have hv0 : v = 0 := (smul_eq_zero.mp (by simpa [hr] using hrs)).resolve_left
        (fun hs ↦ hne ⟨hr, hs⟩)
      simp only [hv0, smul_zero, add_zero] at h0 h1; linarith
    · have hu : u = (-(s / r)) • v := by
        have h1' := congrArg (fun w ↦ r⁻¹ • w) (eq_neg_of_add_eq_zero_left hrs)
        simpa [smul_smul, inv_mul_cancel₀ hr, div_eq_inv_mul] using h1'
      rw [hu, ← add_smul, twistedCubicQuartic_scaling] at h0 h1
      have hqv : 0 < twistedCubicQuartic A v := pos_of_mul_pos_right h0 (by positivity)
      linarith [mul_nonneg (show (0 : ℝ) ≤ (-(s / r) + s₁) ^ 4 by positivity) hqv.le]
  let g : ℝ → ℝ := fun t ↦ twistedCubicQuartic A (u + t • v)
  have hg : Continuous g := (twistedCubicQuartic_continuous A).comp (by fun_prop)
  obtain ⟨t₁, ht₁, hr₁⟩ := intermediate_value_Ioo' hs01.le hg.continuousOn ⟨h1, h0⟩
  obtain ⟨t₂, ht₂, hr₂⟩ := intermediate_value_Ioo hs12.le hg.continuousOn ⟨h1, h2⟩
  obtain ⟨t₃, ht₃, hr₃⟩ := intermediate_value_Ioo' hs23.le hg.continuousOn ⟨h3, h2⟩
  obtain ⟨t₄, ht₄, hr₄⟩ := intermediate_value_Ioo hs34.le hg.continuousOn ⟨h3, h4⟩
  exact ⟨u, v, hli, ⟨s₀, h0.ne'⟩, t₁, t₂, t₃, t₄,
    ht₁.2.trans ht₂.1, ht₂.2.trans ht₃.1, ht₃.2.trans ht₄.1, hr₁, hr₂, hr₃, hr₄⟩

/-! ### Case 1: `C_A` has a real point outside the Veronese conic (`V(z_*) > 0`) -/

private lemma case1_perturbation (A : Matrix (Fin 3) (Fin 3) ℝ)
    (hAsym : Aᵀ = A) (h11 : A 1 1 = 0) (h01 : A 0 1 ≠ 0) (h12 : A 1 2 ≠ 0) :
    Explicit4RLine (twistedCubicQuartic A) := by
  have h10 : A 1 0 = A 0 1 := symm_entry hAsym 1 0
  have h21 : A 2 1 = A 1 2 := symm_entry hAsym 2 1
  have h20 : A 2 0 = A 0 2 := symm_entry hAsym 2 0
  let a := 1 / (2 * A 1 2); let b := 3 / (2 * A 1 2)
  let c := -1 / (2 * A 0 1); let d := 3 / (2 * A 0 1)
  let u : ℝ → Fin 4 → ℝ := fun ε ↦ ![1, ε * a, ε * c, -1]
  let v : ℝ → Fin 4 → ℝ := fun ε ↦ ![1, ε * b, ε * d, 1]
  let R : ℝ → ℝ → ℝ := fun t ε ↦
    let q0 := (1 + t) * (c + d * t) - ε * (a + b * t) ^ 2
    let q2 := (t - 1) * (a + b * t) - ε * (c + d * t) ^ 2
    A 0 0 * q0 ^ 2 + 2 * A 0 2 * q0 * q2 + A 2 2 * q2 ^ 2 -
      2 * A 0 1 * ((t ^ 2 - 1) * (a + b * t) ^ 2 + ε * (a + b * t) * (c + d * t) * q0) -
      2 * A 1 2 * ((t ^ 2 - 1) * (c + d * t) ^ 2 + ε * (a + b * t) * (c + d * t) * q2)
  have hval (ε t : ℝ) : twistedCubicQuartic A (u ε + t • v ε) =
      ε * (2 * (t ^ 2 - 1) * (3 * t ^ 2 - 1) + ε * R t ε) := by
    have hA01c : A 0 1 * c = -1 / 2 := by dsimp [c]; field_simp [h01]
    have hA01d : A 0 1 * d = 3 / 2 := by dsimp [d]; field_simp [h01]
    have hA12a : A 1 2 * a = 1 / 2 := by dsimp [a]; field_simp [h12]
    have hA12b : A 1 2 * b = 3 / 2 := by dsimp [b]; field_simp [h12]
    simp only [twistedCubicQuartic, twistedCubicQ, dotProduct, Matrix.mulVec, Fin.sum_univ_three,
      u, v, R, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, h11, h10, h21, h20]
    linear_combination
      2 * ε * (t ^ 2 - 1) * (1 + t) * hA01c + 2 * ε * (t ^ 2 - 1) * (1 + t) * t * hA01d +
      2 * ε * (t ^ 2 - 1) * (t - 1) * hA12a + 2 * ε * (t ^ 2 - 1) * (t - 1) * t * hA12b
  have hR_bdd (t : ℝ) : ∃ M : ℝ, 0 ≤ M ∧ ∀ ε ∈ Icc (0 : ℝ) 1, |R t ε| ≤ M := by
    have hc : Continuous (R t) := by dsimp [R]; fun_prop
    obtain ⟨ε₀, _, hmax⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_isMaxOn
      ⟨0, by norm_num⟩ hc.abs.continuousOn
    exact ⟨|R t ε₀|, abs_nonneg _, fun ε hε ↦ hmax hε⟩
  obtain ⟨M0, hM0, hB0⟩ := hR_bdd (-2); obtain ⟨M1, hM1, hB1⟩ := hR_bdd (-3 / 4)
  obtain ⟨M2, hM2, hB2⟩ := hR_bdd 0; obtain ⟨M3, hM3, hB3⟩ := hR_bdd (3 / 4)
  obtain ⟨M4, hM4, hB4⟩ := hR_bdd 2
  let M : ℝ := M0 + M1 + M2 + M3 + M4 + 1
  have hM : 0 < M := by dsimp [M]; linarith
  let ε : ℝ := min 1 (1 / (4 * M))
  have hε_pos : 0 < ε := lt_min one_pos (by positivity)
  have hεI : ε ∈ Icc (0 : ℝ) 1 := ⟨hε_pos.le, min_le_left _ _⟩
  have hεM : ε * M ≤ 1 / 4 := by
    have := (le_div_iff₀ (show 0 < 4 * M by positivity)).mp (min_le_right 1 (1 / (4 * M))); linarith
  have hbd (t Mi : ℝ) (hMi : Mi ≤ M) (hBi : |R t ε| ≤ Mi) : |ε * R t ε| ≤ 1 / 4 := by
    rw [abs_mul, abs_of_pos hε_pos]
    exact le_trans (mul_le_mul_of_nonneg_left (hBi.trans hMi) hε_pos.le) hεM
  have h0' := abs_le.mp (hbd (-2) M0 (by dsimp [M]; linarith) (hB0 ε hεI))
  have h1' := abs_le.mp (hbd (-3 / 4) M1 (by dsimp [M]; linarith) (hB1 ε hεI))
  have h2' := abs_le.mp (hbd 0 M2 (by dsimp [M]; linarith) (hB2 ε hεI))
  have h3' := abs_le.mp (hbd (3 / 4) M3 (by dsimp [M]; linarith) (hB3 ε hεI))
  have h4' := abs_le.mp (hbd 2 M4 (by dsimp [M]; linarith) (hB4 ε hεI))
  exact explicit4RLine_of_five_signs A (u ε) (v ε) (-2) (-3 / 4) 0 (3 / 4) 2
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by rw [hval]; exact mul_pos hε_pos (by norm_num; linarith))
    (by rw [hval]; exact mul_neg_of_pos_of_neg hε_pos (by norm_num; linarith))
    (by rw [hval]; exact mul_pos hε_pos (by norm_num; linarith))
    (by rw [hval]; exact mul_neg_of_pos_of_neg hε_pos (by norm_num; linarith))
    (by rw [hval]; exact mul_pos hε_pos (by norm_num; linarith))

private lemma exists_gl2_to_exterior_point (z : Fin 3 → ℝ) (hV : 0 < veroneseForm z) :
    ∃ a b c d : ℝ, a * d - b * c ≠ 0 ∧ gl2M3 a b c d *ᵥ ![0, 1, 0] = z := by
  by_cases hz0 : z 0 = 0
  · have hz1 : z 1 ≠ 0 := fun h1 ↦ by simp [veroneseForm, hz0, h1] at hV
    refine ⟨0, 1, z 1, z 2, by simpa using hz1, ?_⟩
    ext i; fin_cases i <;> simp [gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three, hz0]
  · let r : ℝ := Real.sqrt (veroneseForm z)
    have hr : 0 < r := Real.sqrt_pos.mpr hV
    have hr2 : r ^ 2 = z 1 ^ 2 - 4 * z 0 * z 2 := Real.sq_sqrt hV.le
    refine ⟨1, (z 1 + r) / (2 * z 0), z 0, (z 1 - r) / 2, ?_, ?_⟩
    · rw [show 1 * ((z 1 - r) / 2) - (z 1 + r) / (2 * z 0) * z 0 = -r by field_simp [hz0]; ring]
      exact neg_ne_zero.mpr hr.ne'
    · ext i; fin_cases i <;> simp [gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      · field_simp [hz0]; ring
      · field_simp [hz0]; nlinarith

private lemma case1_exterior_zero (A : Matrix (Fin 3) (Fin 3) ℝ)
    (hAsym : Aᵀ = A) (hAdet : A.det ≠ 0)
    (z : Fin 3 → ℝ) (hzq : z ⬝ᵥ (A *ᵥ z) = 0) (hzV : 0 < veroneseForm z) :
    Explicit4RLine (twistedCubicQuartic A) := by
  have hdeg : ∀ B : Matrix (Fin 3) (Fin 3) ℝ,
      Bᵀ = B → B.det ≠ 0 → B 1 1 = 0 → B 1 2 = 0 → Explicit4RLine (twistedCubicQuartic B) := by
    intro B hBsym hBdet hB11 hB12
    have hB10 : B 1 0 = B 0 1 := symm_entry hBsym 1 0
    have hB21 : B 2 1 = 0 := by rw [symm_entry hBsym 2 1, hB12]
    have hB20 : B 2 0 = B 0 2 := symm_entry hBsym 2 0
    have hdet_eq : B.det = -(B 0 1 ^ 2 * B 2 2) := by
      rw [Matrix.det_fin_three, hB11, hB12, hB10, hB21, hB20]; ring
    have hB01 : B 0 1 ≠ 0 := fun h0 ↦ hBdet (by rw [hdet_eq, h0]; ring)
    have hB22 : B 2 2 ≠ 0 := fun h0 ↦ hBdet (by rw [hdet_eq, h0]; ring)
    let r : ℝ → ℝ := fun s ↦ -(B 0 0 + 2 * B 0 2 * s + B 2 2 * s ^ 2) / (2 * B 0 1)
    have hlead : 0 < B 2 2 ^ 2 := sq_pos_of_ne_zero hB22
    let c3 := 4 * B 0 2 * B 2 2; let c2 := 4 * B 0 2 ^ 2 + 2 * B 0 0 * B 2 2
    let c1 := 4 * B 0 0 * B 0 2 - 16 * B 0 1 ^ 2; let c0 := B 0 0 ^ 2
    let d2 := B 0 2 * B 2 2; let d1 := -(B 0 0 * B 2 2); let d0 := 2 * B 0 1 ^ 2 - B 0 0 * B 0 2
    let s₀ : ℝ := max 2 ((|c3| + |c2| + |c1| + |c0| + |d2| + |d1| + |d0| + 1) / (B 2 2 ^ 2) + 1)
    have hs₀2 : 2 ≤ s₀ := le_max_left _ _
    have hs₀1 : 1 ≤ s₀ := by linarith
    have hs₀div : (|c3| + |c2| + |c1| + |c0| + |d2| + |d1| + |d0| + 1) / (B 2 2 ^ 2) < s₀ :=
      lt_of_lt_of_le (by linarith) (le_max_right 2 _)
    have hs₀b : |c3| + |c2| + |c1| + |c0| + |d2| + |d1| + |d0| + 1 < B 2 2 ^ 2 * s₀ := by
      have := (div_lt_iff₀ hlead).mp hs₀div; linarith
    let z' : Fin 3 → ℝ := ![1, r s₀, s₀]
    have hV0 : 0 < veroneseForm z' := by
      have heq : 4 * B 0 1 ^ 2 * veroneseForm z' =
          B 2 2 ^ 2 * s₀ ^ 4 + c3 * s₀ ^ 3 + c2 * s₀ ^ 2 + c1 * s₀ + c0 := by
        simp only [z', veroneseForm, r, c3, c2, c1, c0, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val]; field_simp [hB01]; ring
      have hlo := poly3_tail_bound (a3 := c3) (a2 := c2) (a1 := c1) (a0 := c0) hs₀1
      have hpos : 0 < 4 * B 0 1 ^ 2 * veroneseForm z' := by
        rw [heq]; nlinarith [pow_pos (show 0 < s₀ by linarith) 3, abs_nonneg d2, abs_nonneg d1, abs_nonneg d0]
      exact pos_of_mul_pos_right hpos (by positivity)
    have hD0 : veroneseDual (B *ᵥ z') ≠ 0 := by
      have heq : 2 * veroneseDual (B *ᵥ z') = B 2 2 ^ 2 * s₀ ^ 3 + d2 * s₀ ^ 2 + d1 * s₀ + d0 := by
        simp only [z', veroneseDual, r, d2, d1, d0, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, hB11, hB12, hB10, hB21, hB20]
        field_simp [hB01]; ring
      have hlo : -(|d2| + |d1| + |d0|) * s₀ ^ 2 ≤ d2 * s₀ ^ 2 + d1 * s₀ + d0 := by
        have hs2 : s₀ ≤ s₀ ^ 2 := by nlinarith
        have hs1 : 1 ≤ s₀ ^ 2 := by nlinarith
        have h1 : -|d2| * s₀ ^ 2 ≤ d2 * s₀ ^ 2 := by nlinarith [neg_abs_le d2, sq_nonneg s₀]
        have h2 : -|d1| * s₀ ^ 2 ≤ d1 * s₀ := by nlinarith [neg_abs_le d1, abs_nonneg d1]
        have h3 : -|d0| * s₀ ^ 2 ≤ d0 := by nlinarith [neg_abs_le d0, abs_nonneg d0]
        linarith
      have hpos : 0 < 2 * veroneseDual (B *ᵥ z') := by
        rw [heq]; nlinarith [sq_pos_of_pos (show 0 < s₀ by linarith), abs_nonneg c3, abs_nonneg c2,
          abs_nonneg c1, abs_nonneg c0]
      linarith
    have hzq' : z' ⬝ᵥ (B *ᵥ z') = 0 := by
      simp only [z', r, dotProduct, Matrix.mulVec, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val, hB11, hB12, hB10, hB21, hB20]
      field_simp [hB01]; ring
    obtain ⟨a, b, c, d, hdet, hmap⟩ := exists_gl2_to_exterior_point z' hV0
    refine explicit4RLine_of_gl2 B a b c d hdet ?_
    let B' := (gl2M3 a b c d)ᵀ * B * gl2M3 a b c d
    have hB'sym : B'ᵀ = B' := by simp [B', Matrix.transpose_mul, hBsym, Matrix.mul_assoc]
    have hB'11 : B' 1 1 = 0 := by
      have : (![0, 1, 0] : Fin 3 → ℝ) ⬝ᵥ (B' *ᵥ ![0, 1, 0]) = 0 := by
        rw [quad3_congr, hmap, hzq']
      simpa [dotProduct, Matrix.mulVec, Fin.sum_univ_three] using this
    have hB'dual : veroneseDual (B' *ᵥ ![0, 1, 0]) ≠ 0 := by
      rw [show B' *ᵥ ![0, 1, 0] = (gl2M3 a b c d)ᵀ *ᵥ (B *ᵥ z') by
        simp only [B', Matrix.mul_assoc, ← Matrix.mulVec_mulVec, hmap], veroneseDual_gl2M3]
      exact mul_ne_zero (pow_ne_zero 2 hdet) hD0
    have hprod_ne : B' 0 1 * B' 1 2 ≠ 0 := by
      have hB'21 : B' 2 1 = B' 1 2 := symm_entry hB'sym 2 1
      have hveq : veroneseDual (B' *ᵥ ![0, 1, 0]) = -(B' 0 1 * B' 1 2) := by
        simp [veroneseDual, Matrix.mulVec, dotProduct, Fin.sum_univ_three, hB'11, hB'21]
      exact neg_ne_zero.mp (hveq ▸ hB'dual)
    exact case1_perturbation B' hB'sym hB'11 (left_ne_zero_of_mul hprod_ne) (right_ne_zero_of_mul hprod_ne)
  obtain ⟨a, b, c, d, hdet, hmap⟩ := exists_gl2_to_exterior_point z hzV
  refine explicit4RLine_of_gl2 A a b c d hdet ?_
  let A' := (gl2M3 a b c d)ᵀ * A * gl2M3 a b c d
  have hA'sym : A'ᵀ = A' := by simp [A', Matrix.transpose_mul, hAsym, Matrix.mul_assoc]
  have hA'det : A'.det ≠ 0 := by
    simp only [A', Matrix.det_mul, Matrix.det_transpose, gl2M3_det]
    exact mul_ne_zero (mul_ne_zero (pow_ne_zero 3 hdet) hAdet) (pow_ne_zero 3 hdet)
  have hA'11 : A' 1 1 = 0 := by
    have : (![0, 1, 0] : Fin 3 → ℝ) ⬝ᵥ (A' *ᵥ ![0, 1, 0]) = 0 := by
      rw [quad3_congr, hmap, hzq]
    simpa [dotProduct, Matrix.mulVec, Fin.sum_univ_three] using this
  by_cases h12 : A' 1 2 = 0
  · exact hdeg A' hA'sym hA'det hA'11 h12
  · by_cases h01 : A' 0 1 = 0
    · refine explicit4RLine_of_gl2 A' 0 1 1 0 (by norm_num) ?_
      let A'' := (gl2M3 0 1 1 0)ᵀ * A' * gl2M3 0 1 1 0
      have hA''sym : A''ᵀ = A'' := by simp [A'', Matrix.transpose_mul, hA'sym, Matrix.mul_assoc]
      have hA''det : A''.det ≠ 0 := by
        simp only [A'', Matrix.det_mul, Matrix.det_transpose, gl2M3_det]; norm_num; exact hA'det
      have h10 : A' 1 0 = 0 := by rw [symm_entry hA'sym 1 0, h01]
      exact hdeg A'' hA''sym hA''det
        (by simp [A'', gl2M3, Matrix.mul_apply, Fin.sum_univ_three, hA'11])
        (by simp [A'', gl2M3, Matrix.mul_apply, Fin.sum_univ_three, h10])
    · exact case1_perturbation A' hA'sym hA'11 h01 h12

/-! ### Case 2b: `C_A` touches the Veronese conic (`q ≥ 0` on `{V ≥ 0}`, `q(z_*) = 0 = V(z_*)`) -/

private lemma case2b_tangent_normalized (A : Matrix (Fin 3) (Fin 3) ℝ)
    (hAsym : Aᵀ = A) (h22 : A 2 2 = 0) (h12 : A 1 2 = 0)
    (h11 : 0 < A 1 1) (h02 : A 0 2 < 0) :
    Explicit4RLine (twistedCubicQuartic A) := by
  have h10 : A 1 0 = A 0 1 := symm_entry hAsym 1 0
  have h21 : A 2 1 = 0 := by rw [symm_entry hAsym 2 1, h12]
  have h20 : A 2 0 = A 0 2 := symm_entry hAsym 2 0
  have h02' : 0 < -A 0 2 := neg_pos.mpr h02
  let S : ℝ := |A 0 0| + |A 0 1| + |A 0 2| + A 1 1 + 1
  have hS : 0 < S := by positivity
  obtain ⟨M, hM10, hM_02, hM_11⟩ :
      ∃ M : ℝ, 10 ≤ M ∧ 2 * S < (-A 0 2) * M ∧ 20 * S < A 1 1 * M := by
    let M₀ : ℝ := max 10 (max (2 * S / (-A 0 2) + 1) (20 * S / A 1 1 + 1))
    refine ⟨M₀, le_max_left _ _, ?_, ?_⟩
    · have h1 : 2 * S / (-A 0 2) < M₀ :=
        lt_of_lt_of_le (by linarith) ((le_max_left _ _).trans (le_max_right 10 _))
      have := (div_lt_iff₀ h02').mp h1; linarith
    · have h1 : 20 * S / A 1 1 < M₀ :=
        lt_of_lt_of_le (by linarith) ((le_max_right _ _).trans (le_max_right 10 _))
      have := (div_lt_iff₀ h11).mp h1; linarith
  have hM_pos : 0 < M := by linarith
  let u : Fin 4 → ℝ := ![1, 0, -M, 0]; let v : Fin 4 → ℝ := ![0, 1, 0, -M ^ 2]
  let p4 := A 0 0 + 2 * A 0 2 * M ^ 2
  let p3 := 2 * A 0 1 * M * (M - 1)
  let p2 := 2 * A 0 0 * M + A 1 1 * M ^ 2 * (M - 1) ^ 2 + 2 * A 0 2 * M ^ 2 * (M + 1)
  let p1 := 2 * A 0 1 * M ^ 2 * (M - 1)
  let p0 := M ^ 2 * (A 0 0 + 2 * A 0 2 * M)
  have hf_eq (t : ℝ) : twistedCubicQuartic A (u + t • v) =
      p4 * t ^ 4 + p3 * t ^ 3 + p2 * t ^ 2 + p1 * t + p0 := by
    simp only [twistedCubicQuartic, twistedCubicQ, u, v, p4, p3, p2, p1, p0, dotProduct,
      Matrix.mulVec, Fin.sum_univ_three, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, h22, h12, h10, h21, h20]; ring
  have hA00_lt : |A 0 0| < S := by dsimp [S]; linarith [abs_nonneg (A 0 1), abs_nonneg (A 0 2)]
  have hP0_neg : twistedCubicQuartic A (u + (0 : ℝ) • v) < 0 := by
    rw [hf_eq]; simp only [zero_pow (by norm_num : 4 ≠ 0), zero_pow (by norm_num : 3 ≠ 0),
      zero_pow (by norm_num : 2 ≠ 0), mul_zero, zero_add]
    exact mul_neg_of_pos_of_neg (sq_pos_of_pos hM_pos) (by linarith [le_abs_self (A 0 0)])
  have hP4_neg : p4 < 0 := by
    have : (-A 0 2) * M ≤ (-A 0 2) * M ^ 2 := by nlinarith
    dsimp [p4]; linarith [le_abs_self (A 0 0)]
  have hP1_pos (σ : ℝ) (hσ : σ ^ 2 = 1) : 0 < twistedCubicQuartic A (u + σ • v) := by
    rw [hf_eq]
    have hσ4 : σ ^ 4 = 1 := by nlinarith
    have hσ3 : σ ^ 3 = σ := by nlinarith
    have hσ1 : |σ| = 1 := by rw [← sq_abs] at hσ; nlinarith [abs_nonneg σ]
    have hM2_pos : 0 < M ^ 2 := sq_pos_of_pos hM_pos
    have hM3_pos : 0 < M ^ 3 := pow_pos hM_pos 3
    have hmain : (1 / 2) * A 1 1 * M ^ 4 ≤ A 1 1 * M ^ 2 * (M - 1) ^ 2 := by
      have h1 : (1 / 2) * M ^ 2 ≤ (M - 1) ^ 2 := by nlinarith
      have h2 := mul_le_mul_of_nonneg_left h1 (mul_nonneg h11.le hM2_pos.le)
      linarith
    have hA01σ : -|A 0 1| ≤ A 0 1 * σ := by
      have := neg_abs_le (A 0 1 * σ); rwa [abs_mul, hσ1, mul_one] at this
    have ht0 : -(5 * |A 0 0| * M ^ 3) ≤ A 0 0 * (M ^ 2 + 2 * M + 1) := by
      have h1 : M ^ 2 + 2 * M + 1 ≤ 5 * M ^ 3 := by nlinarith only [hM10]
      have h2 : 0 ≤ M ^ 2 + 2 * M + 1 := by nlinarith only [hM10]
      nlinarith only [h1, h2, neg_abs_le (A 0 0), abs_nonneg (A 0 0)]
    have ht1 : -(5 * |A 0 1| * M ^ 3) ≤ 2 * (A 0 1 * σ) * (M ^ 3 - M) := by
      have h1 : 2 * (M ^ 3 - M) ≤ 5 * M ^ 3 := by nlinarith only [hM10, hM3_pos]
      have h2 : 0 ≤ M ^ 3 - M := by nlinarith only [hM10, show M ^ 3 - M = M * (M ^ 2 - 1) by ring]
      nlinarith only [h1, h2, hA01σ, abs_nonneg (A 0 1)]
    have ht2 : -(5 * |A 0 2| * M ^ 3) ≤ 2 * A 0 2 * (2 * M ^ 3 + 2 * M ^ 2) := by
      have h1 : 2 * (2 * M ^ 3 + 2 * M ^ 2) ≤ 5 * M ^ 3 := by nlinarith only [hM10]
      have h2 : 0 ≤ 2 * M ^ 3 + 2 * M ^ 2 := by nlinarith only [hM10]
      nlinarith only [h1, h2, neg_abs_le (A 0 2), abs_nonneg (A 0 2)]
    have hS_ge : |A 0 0| + |A 0 1| + |A 0 2| ≤ S := by dsimp [S]; linarith
    have hrest_bd : -(5 * S * M ^ 3) ≤ A 0 0 * (M ^ 2 + 2 * M + 1) +
        2 * (A 0 1 * σ) * (M ^ 3 - M) + 2 * A 0 2 * (2 * M ^ 3 + 2 * M ^ 2) := by
      have hsum : -(5 * (|A 0 0| + |A 0 1| + |A 0 2|) * M ^ 3) ≤ A 0 0 * (M ^ 2 + 2 * M + 1) +
          2 * (A 0 1 * σ) * (M ^ 3 - M) + 2 * A 0 2 * (2 * M ^ 3 + 2 * M ^ 2) := by
        linarith only [ht0, ht1, ht2]
      have hS' : 5 * (|A 0 0| + |A 0 1| + |A 0 2|) * M ^ 3 ≤ 5 * S * M ^ 3 :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hS_ge (by norm_num)) hM3_pos.le
      linarith only [hsum, hS']
    have hsplit : p4 * σ ^ 4 + p3 * σ ^ 3 + p2 * σ ^ 2 + p1 * σ + p0 =
        A 1 1 * M ^ 2 * (M - 1) ^ 2 +
        (A 0 0 * (M ^ 2 + 2 * M + 1) + 2 * (A 0 1 * σ) * (M ^ 3 - M) +
          2 * A 0 2 * (2 * M ^ 3 + 2 * M ^ 2)) := by
      rw [hσ4, hσ3, hσ]; dsimp [p4, p3, p2, p1, p0]; ring
    rw [hsplit]
    have hdom : 5 * S * M ^ 3 < (1 / 2) * A 1 1 * M ^ 4 := by
      have h1 : 5 * S < (1 / 2) * A 1 1 * M := by linarith only [hM_11, hS]
      have h2 := mul_lt_mul_of_pos_right h1 hM3_pos
      linarith only [h2, show (1 / 2) * A 1 1 * M * M ^ 3 = (1 / 2) * A 1 1 * M ^ 4 by ring]
    linarith only [hmain, hrest_bd, hdom]
  obtain ⟨R, hR1, hRp, hRm⟩ := eventually_pos_poly4 (-p4) (-p3) (-p2) (-p1) (-p0) (neg_pos.mpr hP4_neg)
  refine explicit4RLine_of_neg A ?_
  have hneg (t : ℝ) : twistedCubicQuartic (-A) (u + t • v) = -twistedCubicQuartic A (u + t • v) := by
    simp [twistedCubicQuartic, Matrix.neg_mulVec, dotProduct_neg]
  exact explicit4RLine_of_five_signs (-A) u v (-R) (-1) 0 1 R
    (by linarith) (by norm_num) (by norm_num) hR1
    (by rw [hneg, hf_eq]; linarith) (by rw [hneg]; linarith [hP1_pos (-1) (by norm_num)])
    (by rw [hneg]; linarith) (by rw [hneg]; linarith [hP1_pos 1 (by norm_num)])
    (by rw [hneg, hf_eq]; linarith)

private lemma case2b_tangent (A : Matrix (Fin 3) (Fin 3) ℝ)
    (hAsym : Aᵀ = A) (hAdet : A.det ≠ 0)
    (hpos_ext : ∀ z, 0 < veroneseForm z → 0 < z ⬝ᵥ (A *ᵥ z))
    (hnonneg_cone : ∀ z, 0 ≤ veroneseForm z → 0 ≤ z ⬝ᵥ (A *ᵥ z))
    (z : Fin 3 → ℝ) (hz0 : z ≠ 0) (hzq : z ⬝ᵥ (A *ᵥ z) = 0) (hzV : veroneseForm z = 0) :
    Explicit4RLine (twistedCubicQuartic A) := by
  have hgl2 : ∃ a b c d : ℝ, a * d - b * c ≠ 0 ∧ ∃ μ : ℝ, μ ≠ 0 ∧
      gl2M3 a b c d *ᵥ ![0, 0, 1] = μ • z := by
    by_cases hz0_eq : z 0 = 0
    · have hz1_eq : z 1 = 0 := sq_eq_zero_iff.mp (by simpa [veroneseForm, hz0_eq] using hzV)
      have hz2_ne : z 2 ≠ 0 := fun h2 ↦ hz0 (by ext i; fin_cases i <;> simp [hz0_eq, hz1_eq, h2])
      refine ⟨1, 0, 0, 1, by norm_num, (z 2)⁻¹, inv_ne_zero hz2_ne, ?_⟩
      ext i; fin_cases i <;>
        simp [gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three, hz0_eq, hz1_eq, inv_mul_cancel₀ hz2_ne]
    · refine ⟨0, -1, 2 * z 0, z 1, by simp [hz0_eq], 4 * z 0, mul_ne_zero (by norm_num) hz0_eq, ?_⟩
      have h4 : z 1 ^ 2 = 4 * z 0 * z 2 := by unfold veroneseForm at hzV; linarith
      ext i; fin_cases i
      · simp [gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
      · simp [gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; left; ring
      · simp [gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; linear_combination h4
  obtain ⟨a, b, c, d, hdet, μ, _, hmap⟩ := hgl2
  refine explicit4RLine_of_gl2 A a b c d hdet ?_
  let A' := (gl2M3 a b c d)ᵀ * A * gl2M3 a b c d
  have hA'sym : A'ᵀ = A' := by simp [A', Matrix.transpose_mul, hAsym, Matrix.mul_assoc]
  have hA'10 : A' 1 0 = A' 0 1 := symm_entry hA'sym 1 0
  have hA'21 : A' 2 1 = A' 1 2 := symm_entry hA'sym 2 1
  have hA'20 : A' 2 0 = A' 0 2 := symm_entry hA'sym 2 0
  have hA'det : A'.det ≠ 0 := by
    simp only [A', Matrix.det_mul, Matrix.det_transpose, gl2M3_det]
    exact mul_ne_zero (mul_ne_zero (pow_ne_zero 3 hdet) hAdet) (pow_ne_zero 3 hdet)
  have hA'eval (w : Fin 3 → ℝ) : w ⬝ᵥ (A' *ᵥ w) = (gl2M3 a b c d *ᵥ w) ⬝ᵥ (A *ᵥ (gl2M3 a b c d *ᵥ w)) :=
    quad3_congr A (gl2M3 a b c d) w w
  have hA'22 : A' 2 2 = 0 := by
    have : (![0, 0, 1] : Fin 3 → ℝ) ⬝ᵥ (A' *ᵥ ![0, 0, 1]) = 0 := by
      rw [hA'eval, hmap, Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, hzq, smul_zero, smul_zero]
    simpa [dotProduct, Matrix.mulVec, Fin.sum_univ_three] using this
  have hA'11 : 0 < A' 1 1 := by
    have h := hpos_ext (gl2M3 a b c d *ᵥ ![0, 1, 0])
      (by rw [veroneseForm_gl2M3]; simp [veroneseForm]; positivity)
    rw [← hA'eval] at h; simpa [dotProduct, Matrix.mulVec, Fin.sum_univ_three] using h
  have hA'12 : A' 1 2 = 0 := by
    have hcubic (t : ℝ) : 0 ≤ A' 0 0 + 4 * A' 0 1 * t + (4 * A' 1 1 + 2 * A' 0 2) * t ^ 2 +
        4 * A' 1 2 * t ^ 3 := by
      have h := hnonneg_cone (gl2M3 a b c d *ᵥ ![1, 2 * t, t ^ 2])
        (by rw [veroneseForm_gl2M3]; simp [veroneseForm]; ring_nf; exact le_rfl)
      rw [← hA'eval] at h
      simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_three, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val, hA'22, hA'10, hA'21, hA'20] at h; linarith
    by_contra hne
    let c2 := 4 * A' 1 1 + 2 * A' 0 2
    let K := (|A' 0 0| + 4 * |A' 0 1| + |c2| + 1) / (4 * |A' 1 2|) + 1
    have hK1 : 1 ≤ K := by
      have h0 : 0 ≤ (|A' 0 0| + 4 * |A' 0 1| + |c2| + 1) / (4 * |A' 1 2|) := by positivity
      dsimp [K]; linarith
    have hKdiv : (|A' 0 0| + 4 * |A' 0 1| + |c2| + 1) / (4 * |A' 1 2|) < K := by dsimp [K]; linarith
    have hKb : |A' 0 0| + 4 * |A' 0 1| + |c2| < 4 * |A' 1 2| * K := by
      have := (div_lt_iff₀ (show 0 < 4 * |A' 1 2| by positivity)).mp hKdiv; linarith
    have hK2 : 0 < K ^ 2 := sq_pos_of_pos (by linarith)
    have hKle2 : K ≤ K ^ 2 := by nlinarith
    have h1le2 : 1 ≤ K ^ 2 := by nlinarith
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · rw [abs_of_neg hlt] at hKb
      have h0 : A' 0 0 ≤ |A' 0 0| * K ^ 2 := by nlinarith [le_abs_self (A' 0 0), abs_nonneg (A' 0 0)]
      have h1 : 4 * A' 0 1 * K ≤ 4 * |A' 0 1| * K ^ 2 := by nlinarith [le_abs_self (A' 0 1), abs_nonneg (A' 0 1)]
      have h2 : c2 * K ^ 2 ≤ |c2| * K ^ 2 := by nlinarith [le_abs_self c2]
      have h3 := hcubic K; dsimp [c2] at h2 hKb; nlinarith
    · rw [abs_of_pos hgt] at hKb
      have h0 : A' 0 0 ≤ |A' 0 0| * K ^ 2 := by nlinarith [le_abs_self (A' 0 0), abs_nonneg (A' 0 0)]
      have h1 : 4 * A' 0 1 * (-K) ≤ 4 * |A' 0 1| * K ^ 2 := by nlinarith [neg_abs_le (A' 0 1), abs_nonneg (A' 0 1)]
      have h2 : c2 * (-K) ^ 2 ≤ |c2| * K ^ 2 := by nlinarith [le_abs_self c2]
      have h3 := hcubic (-K); dsimp [c2] at h2 hKb; nlinarith
  have hA'02 : A' 0 2 < 0 := by
    have hne : A' 0 2 ≠ 0 := fun h0 ↦ hA'det (by
      have : A'.det = -(A' 0 2 ^ 2 * A' 1 1) := by
        simp [Matrix.det_fin_three, hA'22, hA'12, hA'10, hA'21, hA'20]; ring
      rw [this, h0]; ring)
    refine lt_of_le_of_ne (by_contra fun hpos ↦ ?_) hne
    have hgt : 0 < A' 0 2 := lt_of_not_ge hpos
    let t := (|A' 0 0| + 1) / (2 * A' 0 2)
    have h := hpos_ext (gl2M3 a b c d *ᵥ ![1, 0, -t])
      (by rw [veroneseForm_gl2M3]; simp [veroneseForm]; positivity)
    rw [← hA'eval] at h
    simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_three, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, hA'22, hA'12, hA'10, hA'21, hA'20] at h
    have h2t : 2 * A' 0 2 * t = |A' 0 0| + 1 := by dsimp [t]; field_simp [hgt.ne']
    linarith [le_abs_self (A' 0 0)]
  exact case2b_tangent_normalized A' hA'sym hA'22 hA'12 hA'11 hA'02

/-! ### Case 2a: `C_A` lies strictly inside the Veronese disk (`q > 0` on `{V ≥ 0} \ {0}`) -/

private lemma case2a_diagonal (A : Matrix (Fin 3) (Fin 3) ℝ) (α β γ : ℝ)
    (hγ : 0 < γ) (hγα : γ < α) (hαβ : α ≤ β)
    (hq : ∀ z : Fin 3 → ℝ, z ⬝ᵥ (A *ᵥ z) =
      α * z 1 ^ 2 + β * (z 0 - z 2) ^ 2 - γ * (z 0 + z 2) ^ 2) :
    Explicit4RLine (twistedCubicQuartic A) := by
  have hβ : 0 < β := lt_of_lt_of_le (hγ.trans hγα) hαβ
  let ρ : ℝ := γ / β
  have hρ0 : 0 < ρ := div_pos hγ hβ
  have hsqrt_pos : 0 < Real.sqrt ρ := Real.sqrt_pos.mpr hρ0
  have hsqrt_lt : Real.sqrt ρ < 1 := by
    rw [Real.sqrt_lt' one_pos]; simpa using (div_lt_one hβ).mpr (lt_of_lt_of_le hγα hαβ)
  let s₀ : ℝ := 2 * Real.sqrt ρ / (1 - Real.sqrt ρ)
  have hs₀_pos : 0 < s₀ := div_pos (by positivity) (by linarith)
  have hs₀_sq : s₀ ^ 2 / (s₀ + 2) ^ 2 = ρ := by
    have h1 : 1 - Real.sqrt ρ ≠ 0 := by linarith
    have h2 : s₀ / (s₀ + 2) = Real.sqrt ρ := by
      rw [show s₀ + 2 = 2 / (1 - Real.sqrt ρ) by dsimp [s₀]; field_simp [h1]; ring]
      dsimp [s₀]; field_simp [h1]
    rw [← div_pow, h2, Real.sq_sqrt hρ0.le]
  let rad1 : ℝ → ℝ := fun s ↦ (4 * s ^ 2 + s ^ 4) / (s ^ 2 + 2 * s + 4) ^ 2
  have hrad1_lt : rad1 s₀ < ρ := by
    rw [← hs₀_sq]; dsimp [rad1]
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    have : s₀ ^ 2 * (s₀ ^ 2 + 2 * s₀ + 4) ^ 2 - (4 * s₀ ^ 2 + s₀ ^ 4) * (s₀ + 2) ^ 2 = 4 * s₀ ^ 4 := by ring
    nlinarith [pow_pos hs₀_pos 4]
  have hrad1_cont : ContinuousAt rad1 s₀ :=
    ((continuous_const.mul (continuous_id.pow 2) |>.add (continuous_id.pow 4)).continuousAt.div
      (((continuous_id.pow 2).add (continuous_const.mul continuous_id) |>.add continuous_const).pow 2).continuousAt
      (by positivity))
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp (isOpen_lt continuous_id continuous_const) (rad1 s₀) hrad1_lt
  obtain ⟨η, hη, hη_map⟩ := Metric.continuousAt_iff.mp hrad1_cont δ hδ
  let s : ℝ := s₀ + η / 2
  have hs_gt : s₀ < s := by dsimp [s]; linarith
  have hs_pos : 0 < s := hs₀_pos.trans hs_gt
  have hrad1_s : rad1 s < ρ := hball (hη_map (by
    rw [Real.dist_eq, show s - s₀ = η / 2 by dsimp [s]; ring, abs_of_pos (by linarith)]; linarith))
  have hrad0_s : ρ < s ^ 2 / (s + 2) ^ 2 := by
    rw [← hs₀_sq, div_lt_div_iff₀ (by positivity) (by positivity)]
    have : s ^ 2 * (s₀ + 2) ^ 2 - s₀ ^ 2 * (s + 2) ^ 2 = 4 * (s - s₀) * (s * s₀ + s + s₀) := by ring
    nlinarith [mul_pos hs_pos hs₀_pos]
  let u : Fin 4 → ℝ := ![1, 0, -1 - s, 0]; let v : Fin 4 → ℝ := ![0, 1, 0, -1 + s]
  let P4 := β * s ^ 2 - γ * (s - 2) ^ 2
  let P2 := 4 * α * s ^ 2 - 2 * β * s ^ 2 * (s + 1) + 2 * γ * (s + 1) * (s + 2) * (s - 2)
  let P0 := (s + 1) ^ 2 * (β * s ^ 2 - γ * (s + 2) ^ 2)
  have hf_poly (t : ℝ) : twistedCubicQuartic A (u + t • v) = P4 * t ^ 4 + P2 * t ^ 2 + P0 := by
    change twistedCubicQ (u + t • v) ⬝ᵥ (A *ᵥ twistedCubicQ (u + t • v)) = _
    rw [hq]; simp only [twistedCubicQ, u, v, P4, P2, P0, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; ring
  have hβγ : γ * (s + 2) ^ 2 < β * s ^ 2 := by
    have := (div_lt_div_iff₀ hβ (by positivity : 0 < (s + 2) ^ 2)).mp hrad0_s; linarith
  have hf0 : 0 < twistedCubicQuartic A (u + (0 : ℝ) • v) := by
    rw [hf_poly]; simp only [zero_pow (by norm_num : 4 ≠ 0), zero_pow (by norm_num : 2 ≠ 0),
      mul_zero, zero_add]
    exact mul_pos (by positivity) (by linarith)
  have hf1 (σ : ℝ) (hσ : σ ^ 2 = 1) : twistedCubicQuartic A (u + σ • v) < 0 := by
    rw [hf_poly, show σ ^ 4 = 1 by nlinarith, hσ]
    have h1 : β * (4 * s ^ 2 + s ^ 4) < γ * (s ^ 2 + 2 * s + 4) ^ 2 := by
      have := (div_lt_div_iff₀ (by positivity : 0 < (s ^ 2 + 2 * s + 4) ^ 2) hβ).mp hrad1_s; linarith
    have heq : P4 * 1 + P2 * 1 + P0 = 4 * α * s ^ 2 + β * s ^ 4 - γ * (s ^ 2 + 2 * s + 4) ^ 2 := by
      dsimp [P4, P2, P0]; ring
    rw [heq]; nlinarith [sq_nonneg s]
  have hP4 : 0 < P4 := by dsimp [P4]; nlinarith
  obtain ⟨R, hR1, hRp, hRm⟩ := eventually_pos_poly4 P4 0 P2 0 P0 hP4
  exact explicit4RLine_of_five_signs A u v (-R) (-1) 0 1 R
    (by linarith) (by norm_num) (by norm_num) hR1
    (by rw [hf_poly]; linarith) (hf1 (-1) (by norm_num)) hf0 (hf1 1 (by norm_num))
    (by rw [hf_poly]; linarith)

private lemma case2a_exists_min (A : Matrix (Fin 3) (Fin 3) ℝ)
    (hpos_cone : ∀ z : Fin 3 → ℝ, z ≠ 0 → 0 ≤ veroneseForm z → 0 < z ⬝ᵥ (A *ᵥ z))
    (z₀ : Fin 3 → ℝ) (hz₀ : z₀ ⬝ᵥ (A *ᵥ z₀) < 0) :
    ∃ z_min : Fin 3 → ℝ, veroneseForm z_min = -4 ∧ 2 ≤ z_min 0 + z_min 2 ∧
      z_min ⬝ᵥ (A *ᵥ z_min) < 0 ∧
      ∀ z : Fin 3 → ℝ, veroneseForm z = -4 → 2 ≤ z 0 + z 2 →
        z_min ⬝ᵥ (A *ᵥ z_min) ≤ z ⬝ᵥ (A *ᵥ z) := by
  have hq_cont : Continuous (fun z : Fin 3 → ℝ ↦ z ⬝ᵥ (A *ᵥ z)) := by
    simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_three]; fun_prop
  have hV_cont : Continuous veroneseForm := by unfold veroneseForm; fun_prop
  have hV_smul (c : ℝ) (z : Fin 3 → ℝ) : veroneseForm (c • z) = c ^ 2 * veroneseForm z := by
    simp [veroneseForm, Pi.smul_apply, smul_eq_mul]; ring
  have hz₀V : veroneseForm z₀ < 0 := by_contra fun hge ↦
    not_lt_of_ge (hpos_cone z₀ (fun h0 ↦ by simp [h0] at hz₀) (le_of_not_gt hge)).le hz₀
  let r₀ := Real.sqrt (-veroneseForm z₀)
  have hr₀ : 0 < r₀ := Real.sqrt_pos.mpr (neg_pos.mpr hz₀V)
  have hr₀2 : r₀ ^ 2 = -veroneseForm z₀ := Real.sq_sqrt (neg_pos.mpr hz₀V).le
  have hsum_ne : z₀ 0 + z₀ 2 ≠ 0 := fun h0 ↦ by
    unfold veroneseForm at hz₀V; nlinarith [sq_nonneg (z₀ 1), sq_nonneg (z₀ 0 - z₀ 2)]
  let σ₀ := if 0 < z₀ 0 + z₀ 2 then 2 / r₀ else -(2 / r₀)
  let z₁ : Fin 3 → ℝ := σ₀ • z₀
  have hσ₀_sq : σ₀ ^ 2 = 4 / (-veroneseForm z₀) := by
    dsimp [σ₀]; split_ifs
    · rw [div_pow, hr₀2]; norm_num
    · rw [neg_sq, div_pow, hr₀2]; norm_num
  have hz₁V : veroneseForm z₁ = -4 := by rw [hV_smul, hσ₀_sq]; field_simp [hz₀V.ne]
  have hz₁sum : 2 ≤ z₁ 0 + z₁ 2 := by
    have hpos : 0 < z₁ 0 + z₁ 2 := by
      simp only [z₁, Pi.smul_apply, smul_eq_mul, ← mul_add, σ₀]; split_ifs with h
      · exact mul_pos (div_pos two_pos hr₀) h
      · exact mul_pos_of_neg_of_neg (neg_neg_of_pos (div_pos two_pos hr₀))
          (lt_of_le_of_ne (le_of_not_gt h) hsum_ne)
    unfold veroneseForm at hz₁V; nlinarith [sq_nonneg (z₁ 1), sq_nonneg (z₁ 0 - z₁ 2)]
  have hz₁q : z₁ ⬝ᵥ (A *ᵥ z₁) < 0 := by
    simp only [z₁, Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul]
    have hσ2 : 0 < σ₀ ^ 2 := by rw [hσ₀_sq]; exact div_pos (by norm_num) (neg_pos.mpr hz₀V)
    nlinarith [show σ₀ * σ₀ = σ₀ ^ 2 by ring]
  let B₀ : Set (Fin 3 → ℝ) := Metric.sphere 0 1 ∩ {z | z ⬝ᵥ (A *ᵥ z) ≤ 0}
  have hunit (z : Fin 3 → ℝ) (hz : z ≠ 0) : ‖z‖⁻¹ • z ∈ Metric.sphere (0 : Fin 3 → ℝ) 1 := by
    rw [Metric.mem_sphere, dist_zero_right, norm_smul, Real.norm_eq_abs, abs_inv,
      abs_of_pos (norm_pos_iff.mpr hz), inv_mul_cancel₀ (norm_ne_zero_iff.mpr hz)]
  have hB₀_ne : B₀.Nonempty := ⟨‖z₁‖⁻¹ • z₁, hunit z₁ (fun h0 ↦ by simp [h0] at hz₁q), by
    change (‖z₁‖⁻¹ • z₁) ⬝ᵥ (A *ᵥ (‖z₁‖⁻¹ • z₁)) ≤ 0
    simp only [Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul]
    nlinarith [sq_nonneg ‖z₁‖⁻¹]⟩
  obtain ⟨y_max, hy_max, hymax⟩ :=
    ((isCompact_sphere (0 : Fin 3 → ℝ) 1).inter_right (isClosed_le hq_cont continuous_const)).exists_isMaxOn
      hB₀_ne hV_cont.continuousOn
  have hδ_pos : 0 < -veroneseForm y_max := neg_pos.mpr <| by_contra fun hge ↦
    not_lt_of_ge hy_max.2 (hpos_cone y_max (fun h0 ↦ by have hs := hy_max.1; simp [h0] at hs) (le_of_not_gt hge))
  let S : Set (Fin 3 → ℝ) := {z | veroneseForm z = -4 ∧ 2 ≤ z 0 + z 2 ∧ z ⬝ᵥ (A *ᵥ z) ≤ z₁ ⬝ᵥ (A *ᵥ z₁)}
  have hS_closed : IsClosed S :=
    (isClosed_eq hV_cont continuous_const).inter
      ((isClosed_le continuous_const ((continuous_apply 0).add (continuous_apply 2))).inter
        (isClosed_le hq_cont continuous_const))
  have hS_comp : IsCompact S := Metric.isCompact_of_isClosed_isBounded hS_closed
    (Metric.isBounded_iff_subset_closedBall 0 |>.mpr ⟨Real.sqrt (4 / (-veroneseForm y_max)), fun z hz ↦ by
      rw [Metric.mem_closedBall, dist_zero_right]
      have hz0 : z ≠ 0 := fun h0 ↦ by have h := hz.1; simp [veroneseForm, h0] at h
      have hVle : veroneseForm (‖z‖⁻¹ • z) ≤ veroneseForm y_max := hymax ⟨hunit z hz0, by
        change (‖z‖⁻¹ • z) ⬝ᵥ (A *ᵥ (‖z‖⁻¹ • z)) ≤ 0
        simp only [Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul]
        nlinarith [sq_nonneg ‖z‖⁻¹, le_trans hz.2.2 hz₁q.le]⟩
      rw [hV_smul, hz.1] at hVle
      have hnsq : ‖z‖ ^ 2 ≤ 4 / (-veroneseForm y_max) := by
        rw [le_div_iff₀ hδ_pos]
        have h1 := mul_le_mul_of_nonneg_left hVle (sq_nonneg ‖z‖)
        have h2 : ‖z‖ ^ 2 * ((‖z‖⁻¹) ^ 2 * (-4)) = -4 := by rw [inv_pow]; field_simp [norm_ne_zero_iff.mpr hz0]
        nlinarith
      rw [← Real.sqrt_sq (norm_nonneg z)]; exact Real.sqrt_le_sqrt hnsq⟩)
  obtain ⟨z_min, hz_min, hmin⟩ := hS_comp.exists_isMinOn ⟨z₁, hz₁V, hz₁sum, le_rfl⟩ hq_cont.continuousOn
  refine ⟨z_min, hz_min.1, hz_min.2.1, lt_of_le_of_lt hz_min.2.2 hz₁q, fun z hVz hsum ↦ ?_⟩
  exact if h : z ⬝ᵥ (A *ᵥ z) ≤ z₁ ⬝ᵥ (A *ᵥ z₁) then hmin ⟨hVz, hsum, h⟩ else le_trans hz_min.2.2 (le_of_not_ge h)

private lemma case2a_strict_interior (A : Matrix (Fin 3) (Fin 3) ℝ) (hAsym : Aᵀ = A)
    (hpos_cone : ∀ z : Fin 3 → ℝ, z ≠ 0 → 0 ≤ veroneseForm z → 0 < z ⬝ᵥ (A *ᵥ z))
    (z₀ : Fin 3 → ℝ) (hz₀ : z₀ ⬝ᵥ (A *ᵥ z₀) < 0) :
    Explicit4RLine (twistedCubicQuartic A) := by
  have hV_smul (c : ℝ) (z : Fin 3 → ℝ) : veroneseForm (c • z) = c ^ 2 * veroneseForm z := by
    simp [veroneseForm, Pi.smul_apply, smul_eq_mul]; ring
  obtain ⟨z_min, hzminV, hzmin_sum, hzmin_neg, hmin_H⟩ := case2a_exists_min A hpos_cone z₀ hz₀
  have hzmin0_pos : 0 < z_min 0 := by
    have h4 : 4 * z_min 0 * z_min 2 = z_min 1 ^ 2 + 4 := by unfold veroneseForm at hzminV; linarith
    nlinarith [sq_nonneg (z_min 1)]
  have hdet₁ : (2 * z_min 0) * 2 - z_min 1 * 0 ≠ 0 := by linarith
  refine explicit4RLine_of_gl2 A (2 * z_min 0) (z_min 1) 0 2 hdet₁ ?_
  let M₁ := gl2M3 (2 * z_min 0) (z_min 1) 0 2
  let A₁ := M₁ᵀ * A * M₁
  have hA₁sym : A₁ᵀ = A₁ := by simp [A₁, Matrix.transpose_mul, hAsym, Matrix.mul_assoc]
  have hA₁eval (w : Fin 3 → ℝ) : w ⬝ᵥ (A₁ *ᵥ w) = (M₁ *ᵥ w) ⬝ᵥ (A *ᵥ (M₁ *ᵥ w)) := quad3_congr A M₁ w w
  have hmap₁ : M₁ *ᵥ ![1, 0, 1] = (4 * z_min 0) • z_min := by
    have h4 : z_min 1 ^ 2 + 4 = 4 * z_min 0 * z_min 2 := by unfold veroneseForm at hzminV; linarith
    ext i; fin_cases i
    · simp [M₁, gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
    · simp [M₁, gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; left; ring
    · simp [M₁, gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; linear_combination h4
  have hmin₁ (z : Fin 3 → ℝ) (hVz : veroneseForm z = -4) (hsum : 2 ≤ z 0 + z 2) :
      (![1, 0, 1] : Fin 3 → ℝ) ⬝ᵥ (A₁ *ᵥ ![1, 0, 1]) ≤ z ⬝ᵥ (A₁ *ᵥ z) := by
    let y : Fin 3 → ℝ := (4 * z_min 0)⁻¹ • (M₁ *ᵥ z)
    have hVy : veroneseForm y = -4 := by
      rw [hV_smul, veroneseForm_gl2M3, hVz]; field_simp [hzmin0_pos.ne']; ring
    have hysum : 2 ≤ y 0 + y 2 := by
      have hz0_pos : 0 < z 0 := by unfold veroneseForm at hVz; nlinarith [sq_nonneg (z 1)]
      have hy0_pos : 0 < y 0 := by
        have : y 0 = z_min 0 * z 0 := by
          simp only [y, M₁, gl2M3, Pi.smul_apply, smul_eq_mul, Matrix.mulVec, dotProduct,
            Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
            Matrix.of_apply]; field_simp [hzmin0_pos.ne']; ring
        rw [this]; exact mul_pos hzmin0_pos hz0_pos
      have h4 : 4 * y 0 * y 2 = y 1 ^ 2 + 4 := by unfold veroneseForm at hVy; linarith
      have hy2_pos : 0 < y 2 := by nlinarith [sq_nonneg (y 1)]
      nlinarith [sq_nonneg (y 0 - y 2), sq_nonneg (y 1)]
    have h1 : (![1, 0, 1] : Fin 3 → ℝ) ⬝ᵥ (A₁ *ᵥ ![1, 0, 1]) = (4 * z_min 0) ^ 2 * (z_min ⬝ᵥ (A *ᵥ z_min)) := by
      rw [hA₁eval, hmap₁, Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul]; ring
    have h2 : z ⬝ᵥ (A₁ *ᵥ z) = (4 * z_min 0) ^ 2 * (y ⬝ᵥ (A *ᵥ y)) := by
      have hmy : M₁ *ᵥ z = (4 * z_min 0) • y := by
        dsimp [y]; rw [smul_smul, mul_inv_cancel₀ (show 4 * z_min 0 ≠ 0 by linarith), one_smul]
      rw [hA₁eval, hmy, Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul]; ring
    rw [h1, h2]; exact mul_le_mul_of_nonneg_left (hmin_H y hVy hysum) (sq_nonneg _)
  have horth_min (w : Fin 3 → ℝ) (hwV : veroneseForm w = 4) (hw0 : w 0 + w 2 = 0) :
      (![1, 0, 1] : Fin 3 → ℝ) ⬝ᵥ (A₁ *ᵥ w) = 0 := by
    let e₀ : Fin 3 → ℝ := ![1, 0, 1]
    let C := e₀ ⬝ᵥ (A₁ *ᵥ e₀) + w ⬝ᵥ (A₁ *ᵥ w); let B := e₀ ⬝ᵥ (A₁ *ᵥ w)
    have hineq (t : ℝ) : 0 ≤ t ^ 2 * C + 2 * t * Real.sqrt (1 + t ^ 2) * B := by
      let γt := Real.sqrt (1 + t ^ 2) • e₀ + t • w
      have hsq : Real.sqrt (1 + t ^ 2) ^ 2 = 1 + t ^ 2 := Real.sq_sqrt (by positivity)
      have h1 : 1 ≤ Real.sqrt (1 + t ^ 2) := by rw [Real.le_sqrt (by norm_num) (by positivity)]; nlinarith [sq_nonneg t]
      have hVγ : veroneseForm γt = -4 := by
        have hwV' : w 1 ^ 2 - 4 * w 0 * w 2 = 4 := hwV
        have hcalc : veroneseForm γt =
            -4 * Real.sqrt (1 + t ^ 2) ^ 2 - 4 * t * Real.sqrt (1 + t ^ 2) * (w 0 + w 2) +
            t ^ 2 * (w 1 ^ 2 - 4 * w 0 * w 2) := by
          simp only [veroneseForm, γt, e₀, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
            Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; ring
        rw [hcalc, hsq, hw0, hwV']; ring
      have hsumγ : 2 ≤ γt 0 + γt 2 := by
        have hcalc : γt 0 + γt 2 = 2 * Real.sqrt (1 + t ^ 2) + t * (w 0 + w 2) := by
          simp only [γt, e₀, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero,
            Matrix.cons_val]; ring
        rw [hcalc, hw0]; linarith
      have hexp : γt ⬝ᵥ (A₁ *ᵥ γt) = Real.sqrt (1 + t ^ 2) ^ 2 * (e₀ ⬝ᵥ (A₁ *ᵥ e₀)) +
          2 * t * Real.sqrt (1 + t ^ 2) * B + t ^ 2 * (w ⬝ᵥ (A₁ *ᵥ w)) := by
        simp only [γt, B, Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
          dotProduct_smul, smul_dotProduct, smul_eq_mul, symm_dot A₁ hA₁sym w e₀]; ring
      rw [hsq] at hexp
      have hle := hmin₁ γt hVγ hsumγ; dsimp [C]; linarith
    refine le_antisymm (by_contra fun hgt ↦ ?_) (by_contra fun hlt ↦ ?_)
    · have hB : 0 < B := lt_of_not_ge hgt
      let t := -(B / (|C| + 1))
      have hnt : 0 < -t := by dsimp [t]; rw [neg_neg]; positivity
      have h1 : 1 ≤ Real.sqrt (1 + t ^ 2) := by rw [Real.le_sqrt (by norm_num) (by positivity)]; nlinarith [sq_nonneg t]
      have hCt : (-t) * (|C| + 1) = B := by dsimp [t]; field_simp [show |C| + 1 ≠ 0 by positivity]
      have hle1 : (-t) * C ≤ B := by nlinarith [le_abs_self C]
      have hle : t ^ 2 * C ≤ B * (-t) := by nlinarith [hle1, hnt]
      have h2 : (-t) * B ≤ (-t) * Real.sqrt (1 + t ^ 2) * B := by
        have hpos : 0 < (-t) * B := mul_pos hnt hB
        have hmul := mul_le_mul_of_nonneg_left h1 hpos.le
        linarith
      have h2' : 2 * t * Real.sqrt (1 + t ^ 2) * B ≤ -2 * ((-t) * B) := by
        linarith only [h2, show -t * Real.sqrt (1 + t ^ 2) * B = -(t * Real.sqrt (1 + t ^ 2) * B) by ring]
      linarith only [hineq t, hle, h2', mul_pos hnt hB]
    · have hB : B < 0 := lt_of_not_ge hlt
      let t := (-B) / (|C| + 1)
      have ht : 0 < t := div_pos (neg_pos.mpr hB) (by positivity)
      have h1 : 1 ≤ Real.sqrt (1 + t ^ 2) := by rw [Real.le_sqrt (by norm_num) (by positivity)]; nlinarith [sq_nonneg t]
      have hCt : t * (|C| + 1) = -B := by dsimp [t]; field_simp [show |C| + 1 ≠ 0 by positivity]
      have hle1 : t * C ≤ -B := by nlinarith [le_abs_self C]
      have hle : t ^ 2 * C ≤ (-B) * t := by nlinarith [hle1, ht]
      have h2 : t * (-B) ≤ t * Real.sqrt (1 + t ^ 2) * (-B) := by
        have hpos : 0 < t * (-B) := mul_pos ht (neg_pos.mpr hB)
        have hmul := mul_le_mul_of_nonneg_left h1 hpos.le
        linarith
      have h2' : 2 * t * Real.sqrt (1 + t ^ 2) * B ≤ -2 * (t * (-B)) := by
        linarith only [h2, show t * Real.sqrt (1 + t ^ 2) * (-B) = -(t * Real.sqrt (1 + t ^ 2) * B) by ring]
      linarith only [hineq t, hle, h2', mul_pos ht (neg_pos.mpr hB)]
  have horth1 := horth_min ![0, 2, 0] (by simp [veroneseForm]; norm_num) (by norm_num)
  have horth2 := horth_min ![1, 0, -1] (by simp [veroneseForm]) (by norm_num)
  let g_rot : ℝ → ℝ := fun τ ↦
    (gl2M3 1 τ (-τ) 1 *ᵥ ![0, 2, 0]) ⬝ᵥ (A₁ *ᵥ (gl2M3 1 τ (-τ) 1 *ᵥ ![1, 0, -1]))
  have hg_cont : Continuous g_rot := by
    simp only [g_rot, gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, Matrix.of_apply]; fun_prop
  have hg_neg : g_rot 1 = -4 * g_rot 0 := by
    have h0a : gl2M3 1 0 (-0) 1 *ᵥ ![0, 2, 0] = ![0, 2, 0] := by
      ext i; fin_cases i <;> simp [gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    have h0b : gl2M3 1 0 (-0) 1 *ᵥ ![1, 0, -1] = ![1, 0, -1] := by
      ext i; fin_cases i <;> simp [gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    have h1a : gl2M3 1 1 (-1) 1 *ᵥ ![0, 2, 0] = (-2 : ℝ) • ![1, 0, -1] := by
      ext i; fin_cases i <;> simp [gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    have h1b : gl2M3 1 1 (-1) 1 *ᵥ ![1, 0, -1] = (2 : ℝ) • ![0, 2, 0] := by
      ext i; fin_cases i <;> simp [gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; norm_num
    dsimp [g_rot]; rw [h0a, h0b, h1a, h1b, Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct,
      smul_eq_mul, smul_eq_mul, symm_dot A₁ hA₁sym]; ring
  obtain ⟨τ, hτ⟩ : ∃ τ : ℝ, g_rot τ = 0 := by
    rcases le_total 0 (g_rot 0) with hge | hle
    · obtain ⟨τ, _, h0⟩ := intermediate_value_Icc' (by norm_num : (0 : ℝ) ≤ 1) hg_cont.continuousOn
        ⟨by linarith [hg_neg], hge⟩; exact ⟨τ, h0⟩
    · obtain ⟨τ, _, h0⟩ := intermediate_value_Icc (by norm_num : (0 : ℝ) ≤ 1) hg_cont.continuousOn
        ⟨hle, by linarith [hg_neg]⟩; exact ⟨τ, h0⟩
  have hdet₂ : 1 * 1 - τ * (-τ) ≠ 0 := by nlinarith [sq_nonneg τ]
  refine explicit4RLine_of_gl2 A₁ 1 τ (-τ) 1 hdet₂ ?_
  let M₂ := gl2M3 1 τ (-τ) 1; let A₂ := M₂ᵀ * A₁ * M₂
  have hA₂sym : A₂ᵀ = A₂ := by simp [A₂, Matrix.transpose_mul, hA₁sym, Matrix.mul_assoc]
  have hA₂eval (w : Fin 3 → ℝ) : w ⬝ᵥ (A₂ *ᵥ w) = (M₂ *ᵥ w) ⬝ᵥ (A₁ *ᵥ (M₂ *ᵥ w)) := quad3_congr A₁ M₂ w w
  have he0 : M₂ *ᵥ ![1, 0, 1] = (1 + τ ^ 2) • ![1, 0, 1] := by
    ext i; fin_cases i <;> simp [M₂, gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three]; ring
  have hA₂_01 : (![1, 0, 1] : Fin 3 → ℝ) ⬝ᵥ (A₂ *ᵥ ![0, 2, 0]) = 0 := by
    have he1 : M₂ *ᵥ ![0, 2, 0] = (1 - τ ^ 2) • ![0, 2, 0] + (-2 * τ) • ![1, 0, -1] := by
      ext i; fin_cases i <;> simp [M₂, gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> ring
    rw [quad3_congr A₁ M₂, he0, he1, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
      dotProduct_add, dotProduct_smul, dotProduct_smul, smul_dotProduct, smul_dotProduct,
      horth1, horth2]
    simp
  have hA₂_02 : (![1, 0, 1] : Fin 3 → ℝ) ⬝ᵥ (A₂ *ᵥ ![1, 0, -1]) = 0 := by
    have he2 : M₂ *ᵥ ![1, 0, -1] = (2 * τ) • ![0, 2, 0] + (1 - τ ^ 2) • ![1, 0, -1] := by
      ext i; fin_cases i <;> simp [M₂, gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> ring
    rw [quad3_congr A₁ M₂, he0, he2, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
      dotProduct_add, dotProduct_smul, dotProduct_smul, smul_dotProduct, smul_dotProduct,
      horth1, horth2]
    simp
  have hA₂_12 : (![0, 2, 0] : Fin 3 → ℝ) ⬝ᵥ (A₂ *ᵥ ![1, 0, -1]) = 0 := by
    rw [quad3_congr A₁ M₂]; exact hτ
  let α := (![0, 2, 0] : Fin 3 → ℝ) ⬝ᵥ (A₂ *ᵥ ![0, 2, 0]) / 4
  let β := (![1, 0, -1] : Fin 3 → ℝ) ⬝ᵥ (A₂ *ᵥ ![1, 0, -1]) / 4
  let γ := -((![1, 0, 1] : Fin 3 → ℝ) ⬝ᵥ (A₂ *ᵥ ![1, 0, 1]) / 4)
  have hdiag (z : Fin 3 → ℝ) : z ⬝ᵥ (A₂ *ᵥ z) =
      α * z 1 ^ 2 + β * (z 0 - z 2) ^ 2 - γ * (z 0 + z 2) ^ 2 := by
    have h10 := symm_entry hA₂sym 1 0
    have h21 := symm_entry hA₂sym 2 1
    have h20 := symm_entry hA₂sym 2 0
    dsimp [α, β, γ]
    simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_three, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, h10, h21, h20] at hA₂_01 hA₂_02 hA₂_12 ⊢
    linear_combination (z 1 * (z 0 + z 2) / 2) * hA₂_01 + ((z 0 ^ 2 - z 2 ^ 2) / 2) * hA₂_02 +
      (z 1 * (z 0 - z 2) / 2) * hA₂_12
  have hγ : 0 < γ := by
    dsimp [γ]; rw [hA₂eval, he0, Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul,
      smul_eq_mul, hA₁eval, hmap₁, Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul, smul_eq_mul]
    have hqz : z_min ⬝ᵥ (A *ᵥ z_min) < 0 := hzmin_neg
    have hc1 : 0 < 1 + τ ^ 2 := by positivity
    have hc2 : 0 < 4 * z_min 0 := by linarith
    have hneg : (1 + τ ^ 2) * ((1 + τ ^ 2) * (4 * z_min 0 * (4 * z_min 0 * z_min ⬝ᵥ (A *ᵥ z_min)))) < 0 :=
      mul_neg_of_pos_of_neg hc1 (mul_neg_of_pos_of_neg hc1
        (mul_neg_of_pos_of_neg hc2 (mul_neg_of_pos_of_neg hc2 hqz)))
    linarith
  have hA₂_pos_V (z : Fin 3 → ℝ) (hz0 : z ≠ 0) (hVz : 0 ≤ veroneseForm z) : 0 < z ⬝ᵥ (A₂ *ᵥ z) := by
    rw [hA₂eval, hA₁eval]
    refine hpos_cone _ (fun h0 ↦ hz0 ?_) (by rw [veroneseForm_gl2M3, veroneseForm_gl2M3]; positivity)
    have hdet12 : (M₁ * M₂).det ≠ 0 := by
      rw [Matrix.det_mul, gl2M3_det, gl2M3_det]; exact mul_ne_zero (pow_ne_zero 3 hdet₁) (pow_ne_zero 3 hdet₂)
    have h0' : (M₁ * M₂) *ᵥ z = 0 := by rw [← Matrix.mulVec_mulVec]; exact h0
    have h1 := congrArg (fun w ↦ (M₁ * M₂)⁻¹ *ᵥ w) h0'
    rwa [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hdet12),
      Matrix.one_mulVec, Matrix.mulVec_zero] at h1
  have hγα : γ < α := by
    have h := hA₂_pos_V ![1, 2, 1] (fun h0 ↦ by simpa using congrFun h0 0) (by simp [veroneseForm]; norm_num)
    rw [hdiag] at h; norm_num at h; linarith
  have hγβ : γ < β := by
    have h := hA₂_pos_V ![1, 0, 0] (fun h0 ↦ by simpa using congrFun h0 0) (by simp [veroneseForm])
    rw [hdiag] at h; norm_num at h; linarith
  rcases le_total α β with hαβ | hβα
  · exact case2a_diagonal A₂ α β γ hγ hγα hαβ hdiag
  · refine explicit4RLine_of_gl2 A₂ 1 1 (-1) 1 (by norm_num) ?_
    refine case2a_diagonal ((gl2M3 1 1 (-1) 1)ᵀ * A₂ * gl2M3 1 1 (-1) 1)
      (4 * β) (4 * α) (4 * γ) (by linarith) (by linarith) (by linarith) fun z ↦ ?_
    have hswap : gl2M3 1 1 (-1) 1 *ᵥ z = ![z 0 - z 1 + z 2, 2 * z 0 - 2 * z 2, z 0 + z 1 + z 2] := by
      ext i; fin_cases i <;> simp [gl2M3, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> ring
    rw [quad3_congr, hdiag, hswap]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; ring

/-! ### Path-connectedness of `{V > 0}` and Theorem 7.3 assembly -/

private lemma veronese_pos_constant_sign (A : Matrix (Fin 3) (Fin 3) ℝ)
    (hno : ∀ z : Fin 3 → ℝ, z ⬝ᵥ (A *ᵥ z) = 0 → veroneseForm z ≤ 0) :
    (∀ z, 0 < veroneseForm z → 0 < z ⬝ᵥ (A *ᵥ z)) ∨
    (∀ z, 0 < veroneseForm z → z ⬝ᵥ (A *ᵥ z) < 0) := by
  have hne (z : Fin 3 → ℝ) (hV : 0 < veroneseForm z) : z ⬝ᵥ (A *ᵥ z) ≠ 0 :=
    fun hq ↦ not_le_of_gt hV (hno z hq)
  have hq_cont : Continuous (fun z : Fin 3 → ℝ ↦ z ⬝ᵥ (A *ᵥ z)) := by
    simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_three]; fun_prop
  have hsign_path (γ : ℝ → Fin 3 → ℝ) (hγc : Continuous γ)
      (hγV : ∀ t ∈ Icc (0 : ℝ) 1, 0 < veroneseForm (γ t)) :
      0 < γ 0 ⬝ᵥ (A *ᵥ γ 0) ↔ 0 < γ 1 ⬝ᵥ (A *ᵥ γ 1) := by
    have hc : Continuous (fun t ↦ γ t ⬝ᵥ (A *ᵥ γ t)) := hq_cont.comp hγc
    constructor <;> intro h <;> by_contra hn
    · obtain ⟨t, ht, h0⟩ := intermediate_value_Icc' (by norm_num : (0 : ℝ) ≤ 1) hc.continuousOn
        ⟨le_of_not_gt hn, h.le⟩; exact hne (γ t) (hγV t ht) h0
    · obtain ⟨t, ht, h0⟩ := intermediate_value_Icc (by norm_num : (0 : ℝ) ≤ 1) hc.continuousOn
        ⟨le_of_not_gt hn, h.le⟩; exact hne (γ t) (hγV t ht) h0
  have hsame (z : Fin 3 → ℝ) (hV : 0 < veroneseForm z) :
      0 < z ⬝ᵥ (A *ᵥ z) ↔ 0 < (![0, 1, 0] : Fin 3 → ℝ) ⬝ᵥ (A *ᵥ ![0, 1, 0]) := by
    let u := z 1; let v := z 0 - z 2; let w := z 0 + z 2
    have huv : w ^ 2 < u ^ 2 + v ^ 2 := by unfold veroneseForm at hV; dsimp [u, v, w]; nlinarith
    let z' : Fin 3 → ℝ := ![v / 2, u, -v / 2]
    let γ₁ : ℝ → Fin 3 → ℝ := fun t ↦ ![((1 - t) * w + v) / 2, u, ((1 - t) * w - v) / 2]
    have h1 := hsign_path γ₁ (by fun_prop) fun t ht ↦ by
      have h1mt : (1 - t) ^ 2 ≤ 1 := by nlinarith [ht.1, ht.2]
      have hsq : ((1 - t) * w) ^ 2 ≤ w ^ 2 := by
        rw [mul_pow]; exact mul_le_of_le_one_left (sq_nonneg w) h1mt
      simp only [γ₁, veroneseForm, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]; nlinarith
    rw [show γ₁ 0 = z by ext i; fin_cases i <;> simp [γ₁, u, v, w],
        show γ₁ 1 = z' by ext i; fin_cases i <;> simp [γ₁, z']] at h1
    let σ : ℝ := if 0 ≤ u then 1 else -1
    let γ₂ : ℝ → Fin 3 → ℝ := fun t ↦ ![(1 - t) * v / 2, (1 - t) * u + t * σ, -(1 - t) * v / 2]
    have h2 := hsign_path γ₂ (by fun_prop) fun t ht ↦ by
      simp only [γ₂, veroneseForm, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      have hpos : 0 < ((1 - t) * u + t * σ) ^ 2 + ((1 - t) * v) ^ 2 := by
        by_cases ht1 : t = 1
        · subst ht1; dsimp [σ]; split_ifs <;> norm_num
        · have h1mt : 0 < 1 - t := by linarith [lt_of_le_of_ne ht.2 ht1]
          have hσu : 0 ≤ u * σ := by
            dsimp [σ]; split_ifs with h
            · linarith
            · nlinarith [lt_of_not_ge h]
          have hσ2 : σ ^ 2 = 1 := by dsimp [σ]; split_ifs <;> norm_num
          have hexp : ((1 - t) * u + t * σ) ^ 2 + ((1 - t) * v) ^ 2 =
              (1 - t) ^ 2 * (u ^ 2 + v ^ 2) + 2 * (1 - t) * t * (u * σ) + t ^ 2 * σ ^ 2 := by ring
          rw [hexp, hσ2]
          have hu2v2 : 0 < u ^ 2 + v ^ 2 := by nlinarith [sq_nonneg w]
          have hterm1 : 0 < (1 - t) ^ 2 * (u ^ 2 + v ^ 2) := mul_pos (sq_pos_of_pos h1mt) hu2v2
          have hterm2 : 0 ≤ 2 * (1 - t) * t * (u * σ) :=
            mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) h1mt.le) ht.1) hσu
          nlinarith [sq_nonneg t]
      linarith
    rw [show γ₂ 0 = z' by ext i; fin_cases i <;> simp [γ₂, z'],
        show γ₂ 1 = σ • (![0, 1, 0] : Fin 3 → ℝ) by ext i; fin_cases i <;> simp [γ₂]] at h2
    have hσeq : (σ • (![0, 1, 0] : Fin 3 → ℝ)) ⬝ᵥ (A *ᵥ (σ • ![0, 1, 0])) =
        (![0, 1, 0] : Fin 3 → ℝ) ⬝ᵥ (A *ᵥ ![0, 1, 0]) := by
      have hσ2 : σ * σ = 1 := by dsimp [σ]; split_ifs <;> norm_num
      simp only [Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul, ← mul_assoc, hσ2, one_mul]
    rw [hσeq] at h2; exact h1.trans h2
  rcases lt_or_gt_of_ne (hne ![0, 1, 0] (by simp [veroneseForm])) with hneg | hpos
  · exact Or.inr fun z hV ↦ lt_of_le_of_ne
      (le_of_not_gt fun hp ↦ not_lt_of_gt ((hsame z hV).mp hp) hneg) (hne z hV)
  · exact Or.inl fun z hV ↦ (hsame z hV).mpr hpos

/-- **R62 Theorem 7.3 (Explicit unconditional 4R line for every double twisted cubic):**
Every nondegenerate indefinite symmetric `3 × 3` matrix `A` yields an explicit 4R line for
`F_A(x) = Q(x)ᵀ A Q(x)` (proved directly without R57 Theorem Q). -/
theorem twisted_cubic_quartic_has_4R_line_explicit
    (A : Matrix (Fin 3) (Fin 3) ℝ) (hAsym : Aᵀ = A) (hAdet : A.det ≠ 0)
    (hind : (∃ z, 0 < z ⬝ᵥ (A *ᵥ z)) ∧ (∃ z, z ⬝ᵥ (A *ᵥ z) < 0)) :
    ∃ (u v : Fin 4 → ℝ), LinearIndependent ℝ ![u, v] ∧
      (∃ s₀ : ℝ, twistedCubicQuartic A (u + s₀ • v) ≠ 0) ∧
      ∃ t₁ t₂ t₃ t₄ : ℝ, t₁ < t₂ ∧ t₂ < t₃ ∧ t₃ < t₄ ∧
        twistedCubicQuartic A (u + t₁ • v) = 0 ∧
        twistedCubicQuartic A (u + t₂ • v) = 0 ∧
        twistedCubicQuartic A (u + t₃ • v) = 0 ∧
        twistedCubicQuartic A (u + t₄ • v) = 0 := by
  change Explicit4RLine (twistedCubicQuartic A)
  by_cases hcase1 : ∃ z : Fin 3 → ℝ, z ⬝ᵥ (A *ᵥ z) = 0 ∧ 0 < veroneseForm z
  · obtain ⟨z, hzq, hzV⟩ := hcase1; exact case1_exterior_zero A hAsym hAdet z hzq hzV
  · push Not at hcase1
    have hpos_branch : ∀ B : Matrix (Fin 3) (Fin 3) ℝ, Bᵀ = B → B.det ≠ 0 →
        (∀ z, 0 < veroneseForm z → 0 < z ⬝ᵥ (B *ᵥ z)) → (∃ z₀, z₀ ⬝ᵥ (B *ᵥ z₀) < 0) →
        Explicit4RLine (twistedCubicQuartic B) := by
      intro B hBsym hBdet hpos_ext ⟨z₀, hz₀⟩
      have hq_cont : Continuous (fun z : Fin 3 → ℝ ↦ z ⬝ᵥ (B *ᵥ z)) := by
        simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_three]; fun_prop
      have hnonneg_cone : ∀ z : Fin 3 → ℝ, 0 ≤ veroneseForm z → 0 ≤ z ⬝ᵥ (B *ᵥ z) := by
        intro z hVz
        rcases hVz.eq_or_lt with h0 | hlt
        · let w : Fin 3 → ℝ := if 0 ≤ z 0 - z 2 then ![1, 0, -1] else ![-1, 0, 1]
          let seq : ℕ → Fin 3 → ℝ := fun n ↦ z + (((n : ℝ) + 1)⁻¹) • w
          have hlim : Tendsto (fun n ↦ seq n ⬝ᵥ (B *ᵥ seq n)) atTop (𝓝 (z ⬝ᵥ (B *ᵥ z))) := by
            have h0lim : Tendsto (fun n : ℕ ↦ ((n : ℝ) + 1)⁻¹) atTop (𝓝 0) :=
              tendsto_inv_atTop_zero.comp (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
            have hzlim : Tendsto seq atTop (𝓝 (z + (0 : ℝ) • w)) :=
              tendsto_const_nhds.add (h0lim.smul tendsto_const_nhds)
            rw [zero_smul, add_zero] at hzlim
            exact hq_cont.continuousAt.tendsto.comp hzlim
          refine ge_of_tendsto hlim (Eventually.of_forall fun n ↦ (hpos_ext (seq n) ?_).le)
          have hε : 0 < ((n : ℝ) + 1)⁻¹ := by positivity
          dsimp [seq, w]; split_ifs with h02 <;>
            (simp only [veroneseForm, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
              Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val];
             unfold veroneseForm at h0; nlinarith [sq_pos_of_pos hε])
        · exact (hpos_ext z hlt).le
      by_cases htan : ∃ z : Fin 3 → ℝ, z ≠ 0 ∧ z ⬝ᵥ (B *ᵥ z) = 0 ∧ veroneseForm z = 0
      · obtain ⟨z, hz0, hzq, hzV⟩ := htan
        exact case2b_tangent B hBsym hBdet hpos_ext hnonneg_cone z hz0 hzq hzV
      · push Not at htan
        refine case2a_strict_interior B hBsym (fun z hz0 hVz ↦ ?_) z₀ hz₀
        rcases hVz.eq_or_lt with h0 | hlt
        · exact lt_of_le_of_ne (hnonneg_cone z hVz) (Ne.symm fun hq ↦ htan z hz0 hq h0.symm)
        · exact hpos_ext z hlt
    rcases veronese_pos_constant_sign A hcase1 with hpos | hneg
    · exact hpos_branch A hAsym hAdet hpos hind.2
    · refine explicit4RLine_of_neg A (hpos_branch (-A) (by simp [hAsym]) ?_ ?_ ?_)
      · rw [Matrix.det_neg, Fintype.card_fin]; norm_num; exact hAdet
      · intro z hV; simp only [Matrix.neg_mulVec, dotProduct_neg, neg_pos]; exact hneg z hV
      · obtain ⟨z_pos, hz_pos⟩ := hind.1
        exact ⟨z_pos, by simp only [Matrix.neg_mulVec, dotProduct_neg, neg_lt_zero]; exact hz_pos⟩

/-- **R62 Theorem 7.3 (`Has4RLine` form):** Every nondegenerate indefinite double twisted
cubic quartic `F_A(x) = Q(x)ᵀ A Q(x)` has a 4R line. -/
theorem twisted_cubic_quartic_has_4R_line
    (A : Matrix (Fin 3) (Fin 3) ℝ) (hAsym : Aᵀ = A) (hAdet : A.det ≠ 0)
    (hind : (∃ z, 0 < z ⬝ᵥ (A *ᵥ z)) ∧ (∃ z, z ⬝ᵥ (A *ᵥ z) < 0)) :
    Has4RLine (twistedCubicQuartic A) := by
  obtain ⟨u, v, hli, _, t₁, t₂, t₃, t₄, h12, h23, h34, r1, r2, r3, r4⟩ :=
    twisted_cubic_quartic_has_4R_line_explicit A hAsym hAdet hind
  exact ⟨u, v, hli, t₁, t₂, t₃, t₄, h12, h23, h34, r1, r2, r3, r4⟩

/-- **R62 Theorem 7.3 (Tensor rank ≤ 8 closure):** Any `4 × 4 × 4` real tensor whose frontal
determinant equals `F_A(x) = Q(x)ᵀ A Q(x)` for a nondegenerate indefinite symmetric `3 × 3`
matrix `A` has real tensor rank at most 8. -/
theorem twisted_cubic_quartic_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (A : Matrix (Fin 3) (Fin 3) ℝ)
    (hAsym : Aᵀ = A) (hAdet : A.det ≠ 0)
    (hind : (∃ z, 0 < z ⬝ᵥ (A *ᵥ z)) ∧ (∃ z, z ⬝ᵥ (A *ᵥ z) < 0))
    (hdet : ∀ x : Fin 4 → ℝ, (∑ k, x k • T k).det = twistedCubicQuartic A x) :
    HasRankLe T 8 := by
  obtain ⟨u, v, _, ⟨s₀, hs₀⟩, t₁, t₂, t₃, t₄, h12, h23, h34, r1, r2, r3, r4⟩ :=
    twisted_cubic_quartic_has_4R_line_explicit A hAsym hAdet hind
  let t : Fin 4 → ℝ := ![t₁, t₂, t₃, t₄]
  have ht_inj : Function.Injective t := by
    intro i j hij
    fin_cases i <;> fin_cases j <;>
      first | rfl | exact False.elim (by dsimp [t] at hij; linarith)
  have hpt (r : ℝ) : (∑ k, (u k + r * v k) • T k).det = twistedCubicQuartic A (u + r • v) :=
    hdet (u + r • v)
  refine hasRankLe_eight_of_four_distinct_real_roots_on_line T u v s₀ (by rw [hpt]; exact hs₀)
    t ht_inj fun i ↦ ?_
  rw [hpt]; fin_cases i
  · exact r1
  · exact r2
  · exact r3
  · exact r4

end Maxrank444.Real
