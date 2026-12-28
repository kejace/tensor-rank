module

public import Maxrank444.Real.OvaloidPointedCone
public import Maxrank444.Real.FactorLemma4RRank8
public import Maxrank444.Real.OvaloidCorollaryDSealed
import Maxrank444.Real.OvaloidPointedConeSealed
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Tactic

/-!
# Audited R57 Theorem Q & Corollary Q2: Real Quartics Without 4R Lines

Formalizes the core geometric and algebraic results of R57 §3 (Audit #81 PASS)
and connects them to `FactorLemma4RRank8`, `OvaloidPointedConeSealed`, and
`OvaloidCorollaryDSealed`:

1. **Proper 4R lines & 4-alternating-signs criterion:** `HasProper4RLine` (Audit #81 §4.1),
   `hasProper4RLine_of_four_alternating_signs`, `has4RLine_of_hasProper4RLine`,
   `hasRankLe_eight_of_hasProper4RLine`, `hasRankLe_eight_of_four_alternating_signs`.
2. **Elliptic points (R57 §3.1 Lemmas E and E′):** `IsEllipticPoint`,
   `isEllipticPoint_of_taylor`, `lemmaE_tangent_plane_nonpos_of_elliptic_point`,
   `lemmaE'_no_nonnegative_positive_line_of_elliptic_point`.
3. **Hyperbolic points (R57 §3.3 Lemma Hy):** `IsHyperbolicAsymptoticPoint`,
   `lemmaHy_hyperbolic_contact_three_hasProper4RLine`,
   `lemmaHy_asymptotic_contact_ge_four_of_no_4R_line`,
   `hasRankLe_eight_of_hyperbolic_contact_three`.
4. **Twisted-cubic discriminant developable & quartic cone Lemma C4 (R57 §§3.4–3.5):**
   `discriminantQuartic_hasProper4RLine`, `discriminantQuartic_equiv_hasRankLe_eight`,
   `lemmaC4_det_diag1110_cone_identities`,
   `lemmaC4_cone_rank3_vertex_has_rankLe2_mode2_or_mode3`.
5. **Corollary Q2, smooth-real-line obstruction, and Corollary D / Factor Lemma bridges:**
   `corollaryQ2_elliptic_finite_exterior_zeros_division_hyperplane`,
   `corollaryQ2_no_smooth_real_line_of_supporting_hyperplane`,
   `theoremQ_elliptic_tensor_hasRankLe_eight_or_persistent_pfaffian_net`,
   `theoremQ_elliptic_tensor_hasRankLe_eight_of_theoremK`,
   `theoremQ_two_indefinite_quadrics_hasRankLe_eight`.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real.TheoremQ

open Matrix Set Filter Topology
open Maxrank444.Real.OvaloidPointedCone
open Maxrank444.Real.OvaloidCorollaryD

/-! ### Section 1: Proper 4R lines, 4-alternating-signs criterion, and rank-8 bridge -/

/-- A proper 4R line (Audit #81 §4.1): a real 2-plane `span(u, v)` on which `f`
is not identically zero and vanishes at four pairwise non-proportional real pairs. -/
def HasProper4RLine (f : Space → ℝ) : Prop :=
  ∃ u v : Space, LinearIndependent ℝ ![u, v] ∧
    (∃ a₀ b₀ : ℝ, f (a₀ • u + b₀ • v) ≠ 0) ∧
    ∃ a b : Fin 4 → ℝ,
      (∀ i j : Fin 4, i ≠ j → a i * b j ≠ a j * b i) ∧
      (∀ i : Fin 4, f (a i • u + b i • v) = 0)

/-- Replacing `f` by `-f` preserves `HasProper4RLine`. -/
public theorem hasProper4RLine_neg_iff (f : Space → ℝ) :
    HasProper4RLine (fun x ↦ -f x) ↔ HasProper4RLine f := by
  constructor <;> rintro ⟨u, v, huv, ⟨a₀, b₀, hreg⟩, a, b, hdist, hroots⟩
  · exact ⟨u, v, huv, ⟨a₀, b₀, neg_ne_zero.mp hreg⟩, a, b, hdist,
      fun i ↦ neg_eq_zero.mp (hroots i)⟩
  · exact ⟨u, v, huv, ⟨a₀, b₀, neg_ne_zero.mpr hreg⟩, a, b, hdist,
      fun i ↦ by simp [hroots i]⟩

private lemma exists_root_Ioo_neg_pos {g : ℝ → ℝ} (hg : Continuous g)
    {x y : ℝ} (hxy : x < y) (hx : g x < 0) (hy : 0 < g y) :
    ∃ r : ℝ, x < r ∧ r < y ∧ g r = 0 := by
  obtain ⟨r, hr, hgr⟩ := intermediate_value_Ioo hxy.le hg.continuousOn ⟨hx, hy⟩
  exact ⟨r, hr.1, hr.2, hgr⟩

private lemma exists_root_Ioo_pos_neg {g : ℝ → ℝ} (hg : Continuous g)
    {x y : ℝ} (hxy : x < y) (hx : 0 < g x) (hy : g y < 0) :
    ∃ r : ℝ, x < r ∧ r < y ∧ g r = 0 := by
  obtain ⟨r, hr, hgr⟩ := intermediate_value_Ioo' hxy.le hg.continuousOn ⟨hy, hx⟩
  exact ⟨r, hr.1, hr.2, hgr⟩

private lemma half_min_bounds {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    0 < min a b / 2 ∧ min a b / 2 < a ∧ min a b / 2 < b := by
  have hm : 0 < min a b := lt_min ha hb
  exact ⟨by linarith, lt_of_lt_of_le (by linarith) (min_le_left a b),
    lt_of_lt_of_le (by linarith) (min_le_right a b)⟩

/-- **Projective 4-alternating-signs criterion (R57 §3):**
If a continuous quartic form `f` takes strictly alternating signs `+ - + -` at four
angles `θ₁ < θ₂ < θ₃ < θ₄ < θ₁ + π` on a real 2-plane `span(u, v)`, then `f` admits
a proper 4R line. -/
public theorem hasProper4RLine_of_four_alternating_signs
    {f : Space → ℝ} (hcont : Continuous f) (hf : QuarticScaling f)
    (u v : Space) (huv : LinearIndependent ℝ ![u, v])
    (θ₁ θ₂ θ₃ θ₄ : ℝ)
    (h12 : θ₁ < θ₂) (h23 : θ₂ < θ₃) (h34 : θ₃ < θ₄) (h41 : θ₄ < θ₁ + Real.pi)
    (hp1 : 0 < f (Real.cos θ₁ • u + Real.sin θ₁ • v))
    (hn2 : f (Real.cos θ₂ • u + Real.sin θ₂ • v) < 0)
    (hp3 : 0 < f (Real.cos θ₃ • u + Real.sin θ₃ • v))
    (hn4 : f (Real.cos θ₄ • u + Real.sin θ₄ • v) < 0) :
    HasProper4RLine f := by
  let g : ℝ → ℝ := fun θ ↦ f (Real.cos θ • u + Real.sin θ • v)
  have hg : Continuous g := hcont.comp (by fun_prop)
  have hp5 : 0 < g (θ₁ + Real.pi) := by
    have heq : Real.cos (θ₁ + Real.pi) • u + Real.sin (θ₁ + Real.pi) • v =
        -(Real.cos θ₁ • u + Real.sin θ₁ • v) := by rw [Real.cos_add_pi, Real.sin_add_pi]; module
    change 0 < f _; rw [heq, value_neg hf]; exact hp1
  obtain ⟨r₁, hr1l, hr1u, hgr1⟩ := exists_root_Ioo_pos_neg hg h12 hp1 hn2
  obtain ⟨r₂, hr2l, hr2u, hgr2⟩ := exists_root_Ioo_neg_pos hg h23 hn2 hp3
  obtain ⟨r₃, hr3l, hr3u, hgr3⟩ := exists_root_Ioo_pos_neg hg h34 hp3 hn4
  obtain ⟨r₄, hr4l, hr4u, hgr4⟩ := exists_root_Ioo_neg_pos hg h41 hn4 hp5
  let r : Fin 4 → ℝ := ![r₁, r₂, r₃, r₄]
  have hstr : ∀ i j : Fin 4, i < j → r i < r j := fun i j hij ↦ by
    fin_cases i <;> fin_cases j <;> simp [r] at hij ⊢ <;> linarith
  have hgap : ∀ i j : Fin 4, i < j → r j - r i < Real.pi := fun i j hij ↦ by
    fin_cases i <;> fin_cases j <;> simp [r] at hij ⊢ <;> linarith
  refine ⟨u, v, huv, ⟨Real.cos θ₁, Real.sin θ₁, hp1.ne'⟩,
    fun i ↦ Real.cos (r i), fun i ↦ Real.sin (r i), ?_, fun i ↦ by fin_cases i <;> assumption⟩
  intro i j hij heq
  have hsin : Real.sin (r j - r i) = 0 := by rw [Real.sin_sub]; linarith
  rcases lt_or_gt_of_ne hij with hlt | hgt
  · exact (Real.sin_pos_of_pos_of_lt_pi (sub_pos.mpr (hstr i j hlt)) (hgap i j hlt)).ne' hsin
  · have hsin' : Real.sin (r i - r j) = 0 := by rw [← neg_sub, Real.sin_neg] at hsin; linarith
    exact (Real.sin_pos_of_pos_of_lt_pi (sub_pos.mpr (hstr j i hgt)) (hgap j i hgt)).ne' hsin'

/-- Convenience specialization for Lemma E and Lemma E′:
`f u > 0`, `f (u ± δ • v) < 0` (`δ > 0`), and `f v > 0` yield a proper 4R line. -/
public theorem hasProper4RLine_of_cap_and_inf
    {f : Space → ℝ} (hcont : Continuous f) (hf : QuarticScaling f)
    (u v : Space) (huv : LinearIndependent ℝ ![u, v])
    {δ : ℝ} (hδ : 0 < δ)
    (hu : 0 < f u) (hm : f (u - δ • v) < 0) (hp : f (u + δ • v) < 0) (hv : 0 < f v) :
    HasProper4RLine f := by
  let α : ℝ := Real.arctan δ
  have hα0 : 0 < α := Real.arctan_pos.mpr hδ
  have hα1 : α < Real.pi / 2 := Real.arctan_lt_pi_div_two δ
  have hcos : 0 < Real.cos α := Real.cos_pos_of_mem_Ioo ⟨by linarith, hα1⟩
  have hsin : Real.sin α = δ * Real.cos α :=
    (div_eq_iff hcos.ne').mp (by rw [← Real.tan_eq_sin_div_cos]; exact Real.tan_arctan δ)
  refine hasProper4RLine_of_four_alternating_signs hcont hf u v huv
    0 α (Real.pi / 2) (Real.pi - α) hα0 hα1 (by linarith) (by linarith)
    (by simpa using hu) ?_ (by simpa [Real.cos_pi_div_two, Real.sin_pi_div_two] using hv) ?_
  · rw [show Real.cos α • u + Real.sin α • v = Real.cos α • (u + δ • v) by rw [hsin]; module, hf]
    exact mul_neg_of_pos_of_neg (pow_pos hcos 4) hp
  · rw [show Real.cos (Real.pi - α) • u + Real.sin (Real.pi - α) • v =
        (-Real.cos α) • (u - δ • v) by rw [Real.cos_pi_sub, Real.sin_pi_sub, hsin]; module, hf]
    exact mul_neg_of_pos_of_neg ((show Even 4 from ⟨2, rfl⟩).pow_pos (neg_ne_zero.mpr hcos.ne')) hm

/-- Every proper 4R line yields an affine `OvaloidPointedCone.Has4RLine`. -/
public theorem has4RLine_of_hasProper4RLine {f : Space → ℝ} (hf : QuarticScaling f)
    (hprop : HasProper4RLine f) : Has4RLine f := by
  classical
  obtain ⟨u, v, huv, ⟨a₀, b₀, hreg⟩, a, b, hdist, hroots⟩ := hprop
  have hΔ : a₀ ^ 2 + b₀ ^ 2 ≠ 0 := fun h0 ↦
    hreg (by
      have ha0 : a₀ = 0 := by nlinarith [sq_nonneg a₀, sq_nonneg b₀]
      have hb0 : b₀ = 0 := by nlinarith [sq_nonneg a₀, sq_nonneg b₀]
      simp [ha0, hb0, value_zero hf])
  let Δ : ℝ := a₀ ^ 2 + b₀ ^ 2
  let u' : Space := a₀ • u + b₀ • v
  let v' : Space := (-b₀) • u + a₀ • v
  have huv' : LinearIndependent ℝ ![v', u'] := by
    rw [LinearIndependent.pair_iff] at huv ⊢
    intro r s hrs
    obtain ⟨h1, h2⟩ := huv (s * a₀ - r * b₀) (s * b₀ + r * a₀)
      (by convert hrs using 1; dsimp [u', v']; module)
    exact ⟨(mul_eq_zero.mp (show Δ * r = 0 by dsimp [Δ]; linear_combination -b₀ * h1 + a₀ * h2)).resolve_left hΔ,
      (mul_eq_zero.mp (show Δ * s = 0 by dsimp [Δ]; linear_combination a₀ * h1 + b₀ * h2)).resolve_left hΔ⟩
  let α : Fin 4 → ℝ := fun i ↦ (a i * a₀ + b i * b₀) / Δ
  let β : Fin 4 → ℝ := fun i ↦ (a₀ * b i - b₀ * a i) / Δ
  have ha_eq (i : Fin 4) : α i * a₀ - β i * b₀ = a i := by dsimp [α, β, Δ]; field_simp [hΔ]; ring
  have hb_eq (i : Fin 4) : α i * b₀ + β i * a₀ = b i := by dsimp [α, β, Δ]; field_simp [hΔ]; ring
  have hcomb (i : Fin 4) : α i • u' + β i • v' = a i • u + b i • v := by
    calc α i • u' + β i • v'
        = (α i * a₀ - β i * b₀) • u + (α i * b₀ + β i * a₀) • v := by dsimp [u', v']; module
      _ = a i • u + b i • v := by rw [ha_eq i, hb_eq i]
  have hβ : ∀ i : Fin 4, β i ≠ 0 := by
    intro i hβ0
    have hz : f (α i • u') = 0 := by
      have hc := hcomb i; rw [hβ0, zero_smul, add_zero] at hc; rw [hc]; exact hroots i
    rw [hf] at hz
    have hα0 : α i = 0 := eq_zero_of_pow_eq_zero ((mul_eq_zero.mp hz).resolve_right hreg)
    have hai0 : a i = 0 := by have := ha_eq i; rw [hα0, hβ0] at this; linarith
    have hbi0 : b i = 0 := by have := hb_eq i; rw [hα0, hβ0] at this; linarith
    obtain ⟨j, hj⟩ : ∃ j : Fin 4, i ≠ j := if hi : i = 0 then ⟨1, by rw [hi]; decide⟩ else ⟨0, hi⟩
    exact hdist i j hj (by rw [hai0, hbi0]; ring)
  let t : Fin 4 → ℝ := fun i ↦ α i / β i
  have ht_inj : Function.Injective t := by
    intro i j hij; by_contra hne
    have hcross : α i * β j = α j * β i := (div_eq_div_iff (hβ i) (hβ j)).mp hij
    apply hdist i j hne
    rw [← ha_eq i, ← hb_eq j, ← ha_eq j, ← hb_eq i]; linear_combination Δ * hcross
  have ht_root (i : Fin 4) : f (v' + t i • u') = 0 := by
    have hsc : β i • (v' + t i • u') = a i • u + b i • v := by
      rw [← hcomb i, smul_add, smul_smul, show β i * t i = α i from mul_div_cancel₀ _ (hβ i), add_comm]
    have hz : f (β i • (v' + t i • u')) = 0 := by rw [hsc]; exact hroots i
    rw [hf] at hz
    exact (mul_eq_zero.mp hz).resolve_left (pow_ne_zero 4 (hβ i))
  let s : Finset ℝ := Finset.univ.image t
  have hcard : s.card = 4 := by rw [Finset.card_image_of_injective _ ht_inj, Finset.card_fin]
  let e : Fin 4 ≃o s := s.orderIsoOfFin hcard
  have he_root (k : Fin 4) : f (v' + (e k : ℝ) • u') = 0 := by
    obtain ⟨i, _, hi⟩ := Finset.mem_image.mp (e k).property
    rw [← hi]; exact ht_root i
  exact ⟨v', u', huv', e 0, e 1, e 2, e 3,
    e.strictMono (by decide), e.strictMono (by decide), e.strictMono (by decide),
    he_root 0, he_root 1, he_root 2, he_root 3⟩

/-- When `f` contains no real line, `Has4RLine f` and `HasProper4RLine f` coincide. -/
public theorem has4RLine_iff_hasProper4RLine_of_no_real_line {f : Space → ℝ}
    (hf : QuarticScaling f)
    (hnoline : ∀ u v : Space, LinearIndependent ℝ ![u, v] → ∃ s t : ℝ, f (s • u + t • v) ≠ 0) :
    Has4RLine f ↔ HasProper4RLine f := by
  refine ⟨?_, has4RLine_of_hasProper4RLine hf⟩
  rintro ⟨a, b, hab, t₁, t₂, t₃, t₄, h12, h23, h34, hr1, hr2, hr3, hr4⟩
  refine ⟨a, b, hab, hnoline a b hab, fun _ ↦ 1, ![t₁, t₂, t₃, t₄],
    fun i j hij ↦ by fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;> linarith,
    fun i ↦ by fin_cases i <;> simpa using ‹_›⟩

/-- **4R-line tensor-rank bridge:** a proper 4R line for `det(leafMatrix T ·)` gives `HasRankLe T 8`. -/
public theorem hasRankLe_eight_of_hasProper4RLine (T : Tensor3 ℝ 4 4 4)
    (h4r : HasProper4RLine (fun x ↦ (leafMatrix T x).det)) : HasRankLe T 8 := by
  obtain ⟨u, v, _, ⟨a₀, b₀, hreg⟩, a, b, hdist, hroots⟩ := h4r
  exact hasRankLe_eight_of_four_distinct_proj_roots_on_line T u v a₀ b₀
    (by simpa [leafMatrix] using hreg) a b hdist (fun i ↦ by simpa [leafMatrix] using hroots i)

/-- **Four alternating signs → `HasRankLe T 8`.** -/
public theorem hasRankLe_eight_of_four_alternating_signs (T : Tensor3 ℝ 4 4 4)
    (u v : Space) (huv : LinearIndependent ℝ ![u, v])
    (θ₁ θ₂ θ₃ θ₄ : ℝ)
    (h12 : θ₁ < θ₂) (h23 : θ₂ < θ₃) (h34 : θ₃ < θ₄) (h41 : θ₄ < θ₁ + Real.pi)
    (hp1 : 0 < (leafMatrix T (Real.cos θ₁ • u + Real.sin θ₁ • v)).det)
    (hn2 : (leafMatrix T (Real.cos θ₂ • u + Real.sin θ₂ • v)).det < 0)
    (hp3 : 0 < (leafMatrix T (Real.cos θ₃ • u + Real.sin θ₃ • v)).det)
    (hn4 : (leafMatrix T (Real.cos θ₄ • u + Real.sin θ₄ • v)).det < 0) :
    HasRankLe T 8 :=
  hasRankLe_eight_of_hasProper4RLine T <|
    hasProper4RLine_of_four_alternating_signs (continuous_leafMatrix_det T)
      (quarticScaling_leafMatrix_det T) u v huv θ₁ θ₂ θ₃ θ₄ h12 h23 h34 h41 hp1 hn2 hp3 hn4

/-- Polynomial restriction on every affine line for `det(leafMatrix T ·)`. -/
public theorem quarticOnLines_leafMatrix_det (T : Tensor3 ℝ 4 4 4) :
    QuarticOnLines (fun x ↦ (leafMatrix T x).det) := by
  intro a b
  let A : Matrix (Fin 4) (Fin 4) ℝ := leafMatrix T a
  let B : Matrix (Fin 4) (Fin 4) ℝ := leafMatrix T b
  let p : Polynomial ℝ :=
    ∑ σ : Equiv.Perm (Fin 4),
      Polynomial.C ((Equiv.Perm.sign σ : ℤ) : ℝ) *
        ∏ i : Fin 4, (Polynomial.C (A (σ i) i) + Polynomial.C (B (σ i) i) * Polynomial.X)
  refine ⟨p, ?_, fun t ↦ ?_⟩
  · dsimp only [p]
    refine Polynomial.natDegree_sum_le_of_forall_le _ _ fun σ _ ↦
      (Polynomial.natDegree_C_mul_le _ _).trans ((Polynomial.natDegree_prod_le _ _).trans ?_)
    have hdeg1 (i : Fin 4) :
        (Polynomial.C (A (σ i) i) + Polynomial.C (B (σ i) i) * Polynomial.X).natDegree ≤ 1 :=
      (Polynomial.natDegree_add_le _ _).trans
        (max_le (by simp) ((Polynomial.natDegree_C_mul_le _ _).trans Polynomial.natDegree_X_le))
    simp only [Fin.sum_univ_four]
    linarith [hdeg1 0, hdeg1 1, hdeg1 2, hdeg1 3]
  · dsimp only
    have hlin : leafMatrix T (a + t • b) = A + t • B := by
      simp [A, B, leafMatrix, add_smul, Finset.sum_add_distrib, Finset.smul_sum, smul_smul]
    rw [hlin, Matrix.det_apply]
    change Polynomial.evalRingHom t p = _
    simp only [p, map_sum, map_mul, map_prod, map_add, Polynomial.coe_evalRingHom,
      Polynomial.eval_C, Polynomial.eval_X, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
      Units.smul_def, zsmul_eq_mul]
    exact Finset.sum_congr rfl fun σ _ ↦ congrArg _ (Finset.prod_congr rfl fun i _ ↦ by ring)

/-! ### Section 2: R57 §3.1 Elliptic points — Lemma E and Lemma E′ -/

/-- Geometric characterization of a smooth real elliptic point `z` of `{f = 0}` with
locally convex positive side `{f > 0}` and tangent hyperplane `ker L`. -/
structure IsEllipticPoint (f : Space → ℝ) (z : Space) (L : Space →ₗ[ℝ] ℝ) : Prop where
  eval_zero : f z = 0
  tan_self : L z = 0
  grad_pos : ∀ v : Space, 0 < L v → ∃ δ > 0, ∀ s : ℝ, 0 < s → s < δ → 0 < f (z + s • v)
  grad_neg : ∀ v : Space, L v < 0 → ∃ δ > 0, ∀ s : ℝ, 0 < s → s < δ → f (z + s • v) < 0
  second_neg : ∀ w : Space, L w = 0 → LinearIndependent ℝ ![z, w] →
    ∃ δ > 0, ∀ t : ℝ, 0 < |t| → |t| < δ → f (z + t • w) < 0

private lemma quartic_linear_dom {a b c d : ℝ} (ha : 0 < a) :
    ∃ δ > 0, ∀ s : ℝ, 0 < s → s < δ → 0 < s * a + s ^ 2 * b + s ^ 3 * c + s ^ 4 * d := by
  let M : ℝ := |b| + |c| + |d| + 1
  have hM : 0 < M := by positivity
  refine ⟨min 1 (a / (2 * M)), lt_min one_pos (div_pos ha (by positivity)), fun s hs0 hsd ↦ ?_⟩
  have hs1 : s < 1 := lt_of_lt_of_le hsd (min_le_left _ _)
  have hsM : s * M < a / 2 := by
    have := (lt_div_iff₀ (show 0 < 2 * M by positivity)).mp (lt_of_lt_of_le hsd (min_le_right _ _))
    linarith
  have hrem : |s * b + s ^ 2 * c + s ^ 3 * d| ≤ s * M := by
    have h1 : |s * b + s ^ 2 * c + s ^ 3 * d| ≤ |s * b| + |s ^ 2 * c| + |s ^ 3 * d| :=
      (abs_add_le _ _).trans (by linarith [abs_add_le (s * b) (s ^ 2 * c)])
    rw [abs_mul, abs_mul, abs_mul, abs_of_pos hs0, abs_of_pos (pow_pos hs0 2),
      abs_of_pos (pow_pos hs0 3)] at h1
    have hs2 : s ^ 2 ≤ s := by nlinarith
    have hs3 : s ^ 3 ≤ s := by nlinarith
    dsimp [M]; nlinarith [abs_nonneg b, abs_nonneg c, abs_nonneg d]
  have hfact : s * a + s ^ 2 * b + s ^ 3 * c + s ^ 4 * d = s * (a + (s * b + s ^ 2 * c + s ^ 3 * d)) := by ring
  rw [hfact]
  exact mul_pos hs0 (by linarith [neg_abs_le (s * b + s ^ 2 * c + s ^ 3 * d)])

/-- Construct `IsEllipticPoint` from a degree-4 Taylor expansion at `z` with
negative-definite quadratic term `Q` on `ker L / ℝz`. -/
public theorem isEllipticPoint_of_taylor {f : Space → ℝ} {z : Space} {L : Space →ₗ[ℝ] ℝ}
    (Q C : Space → ℝ) (htan : L z = 0)
    (htaylor : ∀ v : Space, ∀ t : ℝ,
      f (z + t • v) = t * L v + t ^ 2 * Q v + t ^ 3 * C v + t ^ 4 * f v)
    (hQneg : ∀ w : Space, L w = 0 → LinearIndependent ℝ ![z, w] → Q w < 0) :
    IsEllipticPoint f z L where
  eval_zero := by simpa using htaylor 0 0
  tan_self := htan
  grad_pos v hv := by
    obtain ⟨δ, hδ, h⟩ := quartic_linear_dom (b := Q v) (c := C v) (d := f v) hv
    exact ⟨δ, hδ, fun s hs0 hsd ↦ by rw [htaylor]; exact h s hs0 hsd⟩
  grad_neg v hv := by
    obtain ⟨δ, hδ, h⟩ := quartic_linear_dom (a := -L v) (b := -Q v) (c := -C v) (d := -f v) (neg_pos.mpr hv)
    exact ⟨δ, hδ, fun s hs0 hsd ↦ by rw [htaylor]; linarith [h s hs0 hsd]⟩
  second_neg w hLw hzw := by
    have hQw : Q w < 0 := hQneg w hLw hzw
    let M : ℝ := |C w| + |f w| + 1
    have hM : 0 < M := by positivity
    refine ⟨min 1 ((-Q w) / (2 * M)), lt_min one_pos (div_pos (neg_pos.mpr hQw) (by positivity)),
      fun t ht0 htd ↦ ?_⟩
    have ht1 : |t| < 1 := lt_of_lt_of_le htd (min_le_left _ _)
    have htM : |t| * M < (-Q w) / 2 := by
      have := (lt_div_iff₀ (show 0 < 2 * M by positivity)).mp (lt_of_lt_of_le htd (min_le_right _ _))
      linarith
    have hrem : |t * C w + t ^ 2 * f w| ≤ |t| * M := by
      have h1 := abs_add_le (t * C w) (t ^ 2 * f w)
      rw [abs_mul, abs_mul, abs_pow] at h1
      have ht2 : |t| ^ 2 ≤ |t| := by nlinarith [abs_nonneg t]
      dsimp [M]; nlinarith [abs_nonneg (C w), abs_nonneg (f w), abs_nonneg t]
    rw [htaylor, hLw, mul_zero, zero_add,
      show t ^ 2 * Q w + t ^ 3 * C w + t ^ 4 * f w = t ^ 2 * (Q w + (t * C w + t ^ 2 * f w)) by ring]
    exact mul_neg_of_pos_of_neg (sq_pos_of_ne_zero (abs_pos.mp ht0))
      (by linarith [le_abs_self (t * C w + t ^ 2 * f w)])

private lemma exists_normal_pos {L : Space →ₗ[ℝ] ℝ} (hL : L ≠ 0) : ∃ n : Space, 0 < L n := by
  have hex : ∃ v, L v ≠ 0 := by by_contra h; push Not at h; exact hL (LinearMap.ext h)
  obtain ⟨v, hv⟩ := hex
  exact (lt_or_gt_of_ne hv).elim (fun h ↦ ⟨-v, by simp [h]⟩) (fun h ↦ ⟨v, h⟩)

private lemma elliptic_ne_zero {f : Space → ℝ} (hf : QuarticScaling f)
    {z : Space} {L : Space →ₗ[ℝ] ℝ} (hell : IsEllipticPoint f z L) (hL : L ≠ 0) : z ≠ 0 := by
  intro hz0
  obtain ⟨n, hn⟩ := exists_normal_pos hL
  obtain ⟨δ₁, hδ₁, hpos⟩ := hell.grad_pos n hn
  obtain ⟨δ₂, hδ₂, hneg⟩ := hell.grad_neg (-n) (by simp [hn])
  obtain ⟨hs0, hs1, hs2⟩ := half_min_bounds hδ₁ hδ₂
  have hp := hpos _ hs0 hs1
  have hm := hneg _ hs0 hs2
  rw [hz0, zero_add] at hp hm
  rw [smul_neg, value_neg hf] at hm
  linarith

/-- **R57 §3.1 Lemma E:** If `f` has no proper 4R line and `z` is a smooth elliptic
point with locally convex positive side `{f > 0}` and tangent hyperplane `ker L`,
then `f ≤ 0` on the entire tangent hyperplane `ker L`. -/
public theorem lemmaE_tangent_plane_nonpos_of_elliptic_point
    {f : Space → ℝ} (hcont : Continuous f) (hf : QuarticScaling f)
    (hno : ¬ HasProper4RLine f)
    {z : Space} {L : Space →ₗ[ℝ] ℝ} (hell : IsEllipticPoint f z L) (hL : L ≠ 0) :
    ∀ w : Space, L w = 0 → f w ≤ 0 := by
  intro w hLw; by_contra hgt
  have hfw : 0 < f w := lt_of_not_ge hgt
  have hzw : LinearIndependent ℝ ![z, w] := by
    rw [LinearIndependent.pair_iff]; intro r s hrs
    by_cases hs : s = 0
    · subst hs; simp only [zero_smul, add_zero] at hrs
      exact ⟨(smul_eq_zero.mp hrs).resolve_right (elliptic_ne_zero hf hell hL), rfl⟩
    · exfalso
      have hwz : w = (-r / s) • z := by
        have h1 : s • w = (-r) • z := by rw [neg_smul]; exact eq_neg_of_add_eq_zero_right hrs
        calc w = s⁻¹ • (s • w) := by rw [smul_smul, inv_mul_cancel₀ hs, one_smul]
          _ = (-r / s) • z := by rw [h1, smul_smul]; ring_nf
      rw [hwz, hf, hell.eval_zero, mul_zero] at hfw; exact lt_irrefl 0 hfw
  obtain ⟨δ₀, hδ₀, hsec⟩ := hell.second_neg w hLw hzw
  let δ : ℝ := δ₀ / 2
  have hδ : 0 < δ := by positivity
  have hfm : f (z - δ • w) < 0 := by
    simpa [sub_eq_add_neg] using hsec (-δ) (by rw [abs_neg, abs_of_pos hδ]; exact hδ)
      (by rw [abs_neg, abs_of_pos hδ]; dsimp [δ]; linarith)
  have hfp : f (z + δ • w) < 0 :=
    hsec δ (by rw [abs_of_pos hδ]; exact hδ) (by rw [abs_of_pos hδ]; dsimp [δ]; linarith)
  obtain ⟨n, hn⟩ := exists_normal_pos hL
  obtain ⟨η₁, hη₁, hpos_n⟩ := hell.grad_pos n hn
  have hevm : ∀ᶠ η in 𝓝 (0 : ℝ), f (z + η • n - δ • w) < 0 :=
    (isOpen_lt (hcont.comp (by fun_prop)) continuous_const).mem_nhds (by simpa using hfm)
  have hevp : ∀ᶠ η in 𝓝 (0 : ℝ), f (z + η • n + δ • w) < 0 :=
    (isOpen_lt (hcont.comp (by fun_prop)) continuous_const).mem_nhds (by simpa using hfp)
  obtain ⟨η₂, hη₂, hball⟩ := Metric.eventually_nhds_iff.mp (hevm.and hevp)
  obtain ⟨hη0, hη1, hη2⟩ := half_min_bounds hη₁ hη₂
  let η : ℝ := min η₁ η₂ / 2
  obtain ⟨hzn_m, hzn_p⟩ := hball (y := η) (by rw [Real.dist_eq, sub_zero, abs_of_pos hη0]; exact hη2)
  have hli : LinearIndependent ℝ ![z + η • n, w] := by
    rw [LinearIndependent.pair_iff]; intro r s hrs
    have hLapp := congrArg L hrs
    simp only [map_add, map_smul, map_zero, hell.tan_self, hLw, zero_add, mul_zero,
      add_zero, smul_eq_mul] at hLapp
    have hr0 : r = 0 := (mul_eq_zero.mp (show r * (η * L n) = 0 by linarith)).resolve_right
      (mul_ne_zero hη0.ne' hn.ne')
    rw [hr0, zero_smul, zero_add] at hrs
    exact ⟨hr0, (smul_eq_zero.mp hrs).resolve_right (positive_ne_zero hf hfw)⟩
  exact hno (hasProper4RLine_of_cap_and_inf hcont hf (z + η • n) w hli hδ (hpos_n η hη0 hη1)
    hzn_m hzn_p hfw)

/-- **R57 §3.1 Lemma E′:** In the situation of Lemma E (for a form polynomial on lines),
no real line has `f ≥ 0` everywhere and `f > 0` somewhere (`NoNonnegativePositiveLine f`). -/
public theorem lemmaE'_no_nonnegative_positive_line_of_elliptic_point
    {f : Space → ℝ} (hcont : Continuous f) (hf : QuarticScaling f) (hpoly : QuarticOnLines f)
    (hno : ¬ HasProper4RLine f)
    {z : Space} {L : Space →ₗ[ℝ] ℝ} (hell : IsEllipticPoint f z L) (hL : L ≠ 0) :
    NoNonnegativePositiveLine f := by
  intro a b hab hnonneg s₀ t₀
  apply le_antisymm _ (hnonneg s₀ t₀); by_contra hgt
  let p₀ : Space := s₀ • a + t₀ • b
  have hfp₀ : 0 < f p₀ := lt_of_not_ge hgt
  have hLp₀ : L p₀ ≠ 0 := fun h0 ↦
    not_lt_of_ge (lemmaE_tangent_plane_nonpos_of_elliptic_point hcont hf hno hell hL p₀ h0) hfp₀
  let p : Space := if 0 < L p₀ then p₀ else -p₀
  have hLp : 0 < L p := by
    dsimp [p]; split_ifs with h
    · exact h
    · simp only [map_neg, neg_pos]; exact lt_of_le_of_ne (le_of_not_gt h) hLp₀
  have hfp : 0 < f p := by dsimp [p]; split_ifs; exacts [hfp₀, by rw [value_neg hf]; exact hfp₀]
  let w : Space := (L b) • a - (L a) • b
  have hLw : L w = 0 := by simp [w, map_sub, map_smul]; ring
  have hw_ne : w ≠ 0 := fun hw0 ↦ by
    have hpair := LinearIndependent.pair_iff.mp hab (L b) (-L a)
      (by simpa [w, sub_eq_add_neg] using hw0)
    exact hLp₀ (by simp [p₀, neg_eq_zero.mp hpair.2, hpair.1])
  have hpw_nonneg : ∀ r u : ℝ, 0 ≤ f (r • w + u • p) := fun r u ↦ by
    dsimp [p]; split_ifs
    · have : r • w + u • p₀ = (r * L b + u * s₀) • a + (u * t₀ - r * L a) • b := by
        dsimp [w, p₀]; module
      rw [this]; exact hnonneg _ _
    · have : r • w + u • (-p₀) = (r * L b - u * s₀) • a + (-u * t₀ - r * L a) • b := by
        dsimp [w, p₀]; module
      rw [this]; exact hnonneg _ _
  by_cases hzw : LinearIndependent ℝ ![z, w]
  · obtain ⟨δ₀, hδ₀, hsec⟩ := hell.second_neg w hLw hzw
    let δ : ℝ := δ₀ / 2
    have hδ : 0 < δ := by positivity
    have hfm : f (z - δ • w) < 0 := by
      simpa [sub_eq_add_neg] using hsec (-δ) (by rw [abs_neg, abs_of_pos hδ]; exact hδ)
        (by rw [abs_neg, abs_of_pos hδ]; dsimp [δ]; linarith)
    have hfp_sec : f (z + δ • w) < 0 :=
      hsec δ (by rw [abs_of_pos hδ]; exact hδ) (by rw [abs_of_pos hδ]; dsimp [δ]; linarith)
    obtain ⟨η₁, hη₁, hpos_p⟩ := hell.grad_pos p hLp
    have hevm : ∀ᶠ η in 𝓝 (0 : ℝ), f (z + η • p - δ • w) < 0 :=
      (isOpen_lt (hcont.comp (by fun_prop)) continuous_const).mem_nhds (by simpa using hfm)
    have hevp : ∀ᶠ η in 𝓝 (0 : ℝ), f (z + η • p + δ • w) < 0 :=
      (isOpen_lt (hcont.comp (by fun_prop)) continuous_const).mem_nhds (by simpa using hfp_sec)
    obtain ⟨η₂, hη₂, hball_η⟩ := Metric.eventually_nhds_iff.mp (hevm.and hevp)
    obtain ⟨hη0, hη1, hη2⟩ := half_min_bounds hη₁ hη₂
    let η : ℝ := min η₁ η₂ / 2
    let c : Space := z + η • p
    have hfc : 0 < f c := hpos_p η hη0 hη1
    obtain ⟨hcm_c, hcp_c⟩ := hball_η (y := η) (by rw [Real.dist_eq, sub_zero, abs_of_pos hη0]; exact hη2)
    have heem : ∀ᶠ ε in 𝓝 (0 : ℝ), f (c - δ • (w + ε • p)) < 0 :=
      (isOpen_lt (hcont.comp (by fun_prop)) continuous_const).mem_nhds (by simpa [c] using hcm_c)
    have heep : ∀ᶠ ε in 𝓝 (0 : ℝ), f (c + δ • (w + ε • p)) < 0 :=
      (isOpen_lt (hcont.comp (by fun_prop)) continuous_const).mem_nhds (by simpa [c] using hcp_c)
    obtain ⟨ε₀, hε₀, hball_ε⟩ := Metric.eventually_nhds_iff.mp (heem.and heep)
    have hvan_ball : ∀ ε : ℝ, |ε| < ε₀ → f (w + ε • p) = 0 := fun ε hε ↦ by
      apply le_antisymm _ (by simpa using hpw_nonneg 1 ε); by_contra hpos_wε
      have hfwε : 0 < f (w + ε • p) := lt_of_not_ge hpos_wε
      obtain ⟨hmε, hpε⟩ := hball_ε (by simpa [Real.dist_eq] using hε)
      have hli : LinearIndependent ℝ ![c, w + ε • p] := by
        rw [LinearIndependent.pair_iff]; intro r s hrs
        have hLapp := congrArg L hrs
        simp only [c, map_add, map_smul, map_zero, hell.tan_self, hLw, zero_add, smul_eq_mul] at hLapp
        have hcoef : r * η + s * ε = 0 :=
          (mul_eq_zero.mp (show (r * η + s * ε) * L p = 0 by linarith)).resolve_right hLp.ne'
        have hzw0 : r • z + s • w = 0 := by
          have : r • z + s • w + (r * η + s * ε) • p = 0 := by convert hrs using 1; dsimp [c]; module
          rwa [hcoef, zero_smul, add_zero] at this
        exact LinearIndependent.pair_iff.mp hzw r s hzw0
      exact hno (hasProper4RLine_of_cap_and_inf hcont hf c (w + ε • p) hli hδ hfc hmε hpε hfwε)
    obtain ⟨q, _, hq_eval⟩ := hpoly w p
    have hq_zero : q = 0 := by
      by_contra hq0
      obtain ⟨ε, hεI, hεnot⟩ := ((Set.Ioo_infinite (by linarith : -ε₀ < ε₀)).sdiff
        (Finset.finite_toSet q.roots.toFinset)).nonempty
      have hroot : q.IsRoot ε := by rw [Polynomial.IsRoot, hq_eval]; exact hvan_ball ε (abs_lt.mpr hεI)
      exact hεnot (by simpa [Polynomial.mem_roots hq0] using hroot)
    have hline_zero : ∀ t : ℝ, f (w + t • p) = 0 := fun t ↦ by rw [← hq_eval, hq_zero]; simp
    have hlim : Tendsto (fun t : ℝ ↦ f (t • w + p)) (𝓝 0) (𝓝 (f p)) := by
      have hc : Continuous (fun t : ℝ ↦ f (t • w + p)) := hcont.comp (by fun_prop)
      simpa using (hc.continuousAt (x := (0 : ℝ))).tendsto
    have hzero_nhds : ∀ᶠ t : ℝ in 𝓝[≠] (0 : ℝ), f (t • w + p) = 0 := by
      filter_upwards [self_mem_nhdsWithin] with t ht
      rw [show t • w + p = t • (w + t⁻¹ • p) by rw [smul_add, smul_smul, mul_inv_cancel₀ ht, one_smul],
        hf, hline_zero, mul_zero]
    linarith [tendsto_nhds_unique (hlim.mono_left nhdsWithin_le_nhds)
      (tendsto_const_nhds.congr' (hzero_nhds.mono fun _ h ↦ h.symm))]
  · rw [LinearIndependent.pair_iff' (elliptic_ne_zero hf hell hL)] at hzw
    push Not at hzw; obtain ⟨c, hc⟩ := hzw
    obtain ⟨δ, hδ, hneg⟩ := hell.grad_neg (-p) (by simp [hLp])
    have hc0 : c ≠ 0 := fun h0 ↦ hw_ne (by simpa [h0] using hc.symm)
    have hz_eq : z = c⁻¹ • w := by rw [← hc, smul_smul, inv_mul_cancel₀ hc0, one_smul]
    have hge := hpw_nonneg c⁻¹ (-(δ / 2))
    rw [← hz_eq, neg_smul, ← smul_neg] at hge
    linarith [hneg (δ / 2) (by positivity) (by linarith)]

/-! ### Section 3: R57 §3.3 Hyperbolic points — Lemma Hy -/

/-- Local degree-4 expansion of a homogeneous quartic `f` at a smooth hyperbolic point `z`
along a basis `(z, v₁, v₂, n)` where `v₁` is an asymptotic direction (`∂²f/∂x₁² = 0`),
`b₁₂ = ∂²f/∂x₁∂x₂ ≠ 0`, and `c₃` is the cubic contact coefficient along `v₁`. -/
structure IsHyperbolicAsymptoticPoint (f : Space → ℝ) (z v₁ v₂ n : Space)
    (b₁₂ c₃ c₄ : ℝ) : Prop where
  basis_li : LinearIndependent ℝ ![z, v₁, v₂, n]
  b₁₂_ne : b₁₂ ≠ 0
  eval_v1 : f v₁ = c₄
  exists_coeffs : ∃ (a₀ a₁ a₂ a₃ : ℝ → ℝ → ℝ) (M₀ M₁ M₂ : ℝ),
    0 ≤ M₀ ∧ 0 ≤ M₁ ∧ 0 ≤ M₂ ∧
    Continuous (fun p : ℝ × ℝ ↦ a₀ p.1 p.2) ∧
    Continuous (fun p : ℝ × ℝ ↦ a₁ p.1 p.2) ∧
    Continuous (fun p : ℝ × ℝ ↦ a₂ p.1 p.2) ∧
    Continuous (fun p : ℝ × ℝ ↦ a₃ p.1 p.2) ∧
    (∀ y x₂ x₃ : ℝ, f (z + y • v₁ + x₂ • v₂ + x₃ • n) =
      a₀ x₂ x₃ + a₁ x₂ x₃ * y + a₂ x₂ x₃ * y ^ 2 + a₃ x₂ x₃ * y ^ 3 + c₄ * y ^ 4) ∧
    (∀ x₂ x₃ : ℝ, |a₀ x₂ x₃ - x₃| ≤ M₀ * (x₂ ^ 2 + |x₂| * |x₃| + x₃ ^ 2)) ∧
    (∀ x₂ x₃ : ℝ, |a₁ x₂ x₃ - b₁₂ * x₂| ≤ M₁ * (x₂ ^ 2 + |x₃|)) ∧
    (∀ x₂ x₃ : ℝ, |a₂ x₂ x₃| ≤ M₂ * (|x₂| + |x₃|)) ∧
    a₃ 0 0 = c₃

private lemma hyperbolic_fourth_root_nhds {a₁ a₂ a₃ : ℝ → ℝ → ℝ} {c₃ c₄ : ℝ}
    (ha₁c : Continuous fun p : ℝ × ℝ ↦ a₁ p.1 p.2)
    (ha₂c : Continuous fun p : ℝ × ℝ ↦ a₂ p.1 p.2)
    (ha₃c : Continuous fun p : ℝ × ℝ ↦ a₃ p.1 p.2)
    (ha₁0 : a₁ 0 0 = 0) (ha₂0 : a₂ 0 0 = 0) (ha₃0 : a₃ 0 0 = c₃)
    (hc₃ : c₃ ≠ 0) :
    ∃ ρ₂ > 0, c₄ ≠ 0 → ∀ x₂ x₃ : ℝ, |x₂| < ρ₂ → |x₃| < ρ₂ →
      ∃ y₃ : ℝ, |c₃ / c₄| / 2 < |y₃| ∧
        a₁ x₂ x₃ + a₂ x₂ x₃ * y₃ + a₃ x₂ x₃ * y₃ ^ 2 + c₄ * y₃ ^ 3 = 0 := by
  by_cases hc₄ : c₄ = 0
  · exact ⟨1, one_pos, fun h ↦ absurd hc₄ h⟩
  let ystar : ℝ := -c₃ / c₄
  have hystar_ne : ystar ≠ 0 := div_ne_zero (neg_ne_zero.mpr hc₃) hc₄
  let ε : ℝ := |ystar| / 2
  have hε : 0 < ε := by positivity
  let yl : ℝ := ystar - ε; let yr : ℝ := ystar + ε
  have hyl_ne : yl ≠ 0 := by
    dsimp [yl, ε]; rcases lt_or_gt_of_ne hystar_ne with h | h <;>
      [rw [abs_of_neg h]; rw [abs_of_pos h]] <;> linarith
  have hyr_ne : yr ≠ 0 := by
    dsimp [yr, ε]; rcases lt_or_gt_of_ne hystar_ne with h | h <;>
      [rw [abs_of_neg h]; rw [abs_of_pos h]] <;> linarith
  let Q : ℝ → ℝ → ℝ → ℝ := fun x₂ x₃ y ↦ a₁ x₂ x₃ + a₂ x₂ x₃ * y + a₃ x₂ x₃ * y ^ 2 + c₄ * y ^ 3
  have hQ0_l : Q 0 0 yl = yl ^ 2 * (-c₄ * ε) := by
    dsimp [Q, yl, ystar]; rw [ha₁0, ha₂0, ha₃0]; field_simp [hc₄]; ring
  have hQ0_r : Q 0 0 yr = yr ^ 2 * (c₄ * ε) := by
    dsimp [Q, yr, ystar]; rw [ha₁0, ha₂0, ha₃0]; field_simp [hc₄]; ring
  have hprod0 : Q 0 0 yl * Q 0 0 yr < 0 := by
    rw [hQ0_l, hQ0_r]; nlinarith [show 0 < yl ^ 2 * yr ^ 2 * c₄ ^ 2 * ε ^ 2 by positivity]
  have hev : ∀ᶠ p : ℝ × ℝ in 𝓝 ((0 : ℝ), (0 : ℝ)), Q p.1 p.2 yl * Q p.1 p.2 yr < 0 :=
    (isOpen_lt (by dsimp [Q]; fun_prop) continuous_const).mem_nhds hprod0
  obtain ⟨ρ₂, hρ₂, hball⟩ := Metric.eventually_nhds_iff.mp hev
  refine ⟨ρ₂, hρ₂, fun _ x₂ x₃ hx₂ hx₃ ↦ ?_⟩
  have hneg := hball (y := (x₂, x₃)) (by rw [Prod.dist_eq]; simpa [Real.dist_eq] using max_lt hx₂ hx₃)
  have hQy_c : Continuous fun y : ℝ ↦ Q x₂ x₃ y := by dsimp [Q]; fun_prop
  obtain ⟨y₃, hy3l, hy3r, hQy3⟩ : ∃ y₃, yl < y₃ ∧ y₃ < yr ∧ Q x₂ x₃ y₃ = 0 :=
    (mul_neg_iff.mp hneg).elim
      (fun ⟨h1, h2⟩ ↦ exists_root_Ioo_pos_neg hQy_c (by dsimp [yl, yr]; linarith) h1 h2)
      (fun ⟨h1, h2⟩ ↦ exists_root_Ioo_neg_pos hQy_c (by dsimp [yl, yr]; linarith) h1 h2)
  refine ⟨y₃, ?_, hQy3⟩
  rw [show |c₃ / c₄| = |ystar| by dsimp [ystar]; rw [neg_div, abs_neg]]
  dsimp [yl, yr, ε] at hy3l hy3r
  rcases lt_or_gt_of_ne hystar_ne with h | h
  · rw [abs_of_neg h] at hy3l hy3r ⊢; rw [abs_of_neg (by linarith)]; linarith
  · rw [abs_of_pos h] at hy3l hy3r ⊢; rw [abs_of_pos (by linarith)]; linarith

private lemma hyperbolic_inner_roots_of_delta
    {a₁ a₂ a₃ c₃ c₄ b₁₂ B₁ B₂ K δ : ℝ}
    (hc₃ : c₃ ≠ 0) (hδ_pos : 0 < δ) (hK_pos : 0 < K)
    (hK_prod : K ^ 2 * c₃ ^ 2 = 2 * |b₁₂ * c₃|)
    (hca1_err : |c₃ * a₁ + |b₁₂ * c₃| * δ| ≤ B₁ * δ ^ 2)
    (ha3_err : |c₃ * (a₃ - c₃)| < |b₁₂ * c₃| / (4 * K ^ 2))
    (ha24 : |c₃| * |a₂| * (K * Real.sqrt δ) + |c₃| * |c₄| * (K ^ 3 * δ * Real.sqrt δ) ≤
      B₂ * δ * Real.sqrt δ)
    (hδB1 : δ * B₁ < |b₁₂ * c₃| / 4) (hδB2 : Real.sqrt δ * B₂ < |b₁₂ * c₃| / 4) :
    let q : ℝ → ℝ := fun y ↦ a₁ + a₂ * y + a₃ * y ^ 2 + c₄ * y ^ 3
    let r : ℝ := K * Real.sqrt δ
    ∃ y₁ y₂ : ℝ, -r < y₁ ∧ y₁ < 0 ∧ 0 < y₂ ∧ y₂ < r ∧ q y₁ = 0 ∧ q y₂ = 0 ∧ q r ≠ 0 := by
  intro q r
  have hq_cont : Continuous q := by dsimp [q]; fun_prop
  have hbc_pos : 0 < |b₁₂ * c₃| := by
    have hpos : 0 < K ^ 2 * c₃ ^ 2 := mul_pos (pow_pos hK_pos 2) (sq_pos_of_ne_zero hc₃)
    linarith
  have hB1_lt : B₁ * δ ^ 2 < |b₁₂ * c₃| * δ / 4 := by
    have h := mul_lt_mul_of_pos_right hδB1 hδ_pos
    linarith
  have hcq0 : c₃ * q 0 < 0 := by
    rw [show c₃ * q 0 = c₃ * a₁ by dsimp [q]; ring]
    linarith [le_abs_self (c₃ * a₁ + |b₁₂ * c₃| * δ), mul_pos hbc_pos hδ_pos]
  have hcq_pm (σ : ℝ) (hσ : |σ| = 1) : 0 < c₃ * q (σ * K * Real.sqrt δ) := by
    have hσ_sq : σ ^ 2 = 1 := by rw [← sq_abs, hσ]; norm_num
    have hsp : 0 < Real.sqrt δ := Real.sqrt_pos.mpr hδ_pos
    have hsq : (Real.sqrt δ) ^ 2 = δ := Real.sq_sqrt hδ_pos.le
    let y : ℝ := σ * K * Real.sqrt δ
    have hy_abs : |y| = K * Real.sqrt δ := by
      dsimp [y]; rw [abs_mul, abs_mul, hσ, one_mul, abs_of_pos hK_pos, abs_of_pos hsp]
    have hy_sq : y ^ 2 = K ^ 2 * δ := by dsimp [y]; rw [mul_pow, mul_pow, hσ_sq, one_mul, hsq]
    have hy3_abs : |y ^ 3| = K ^ 3 * δ * Real.sqrt δ := by
      rw [abs_pow, hy_abs, mul_pow, pow_succ (Real.sqrt δ) 2, hsq]; ring
    have ht3 : |c₃ * (a₃ - c₃) * y ^ 2| < |b₁₂ * c₃| * δ / 4 := by
      rw [abs_mul, hy_sq, abs_of_pos (mul_pos (pow_pos hK_pos 2) hδ_pos)]
      have hmul := mul_lt_mul_of_pos_right ha3_err (mul_pos (pow_pos hK_pos 2) hδ_pos)
      rw [show |b₁₂ * c₃| / (4 * K ^ 2) * (K ^ 2 * δ) = |b₁₂ * c₃| * δ / 4 by field_simp [hK_pos.ne']] at hmul
      exact hmul
    have ht24 : |c₃ * a₂ * y + c₃ * c₄ * y ^ 3| ≤ B₂ * δ * Real.sqrt δ := by
      have htri := abs_add_le (c₃ * a₂ * y) (c₃ * c₄ * y ^ 3)
      rw [abs_mul (c₃ * a₂) y, abs_mul c₃ a₂, abs_mul (c₃ * c₄) (y ^ 3), abs_mul c₃ c₄,
        hy_abs, hy3_abs] at htri
      exact htri.trans ha24
    have hdec : c₃ * q y = |b₁₂ * c₃| * δ + (c₃ * a₁ + |b₁₂ * c₃| * δ) +
        c₃ * (a₃ - c₃) * y ^ 2 + (c₃ * a₂ * y + c₃ * c₄ * y ^ 3) := by
      dsimp [q]; rw [hy_sq]; linear_combination δ * hK_prod
    have hB2_lt : B₂ * δ * Real.sqrt δ < |b₁₂ * c₃| * δ / 4 := by
      have h := mul_lt_mul_of_pos_right hδB2 hδ_pos
      linarith
    rw [hdec]
    linarith [neg_abs_le (c₃ * a₁ + |b₁₂ * c₃| * δ),
      neg_abs_le (c₃ * (a₃ - c₃) * y ^ 2), neg_abs_le (c₃ * a₂ * y + c₃ * c₄ * y ^ 3)]
  have hr_pos : 0 < r := mul_pos hK_pos (Real.sqrt_pos.mpr hδ_pos)
  have hcq_pos : 0 < c₃ * q r := by simpa [r] using hcq_pm 1 (by norm_num)
  obtain ⟨y₁, hy1_l, hy1_u, hqy1_m⟩ := exists_root_Ioo_pos_neg (continuous_const.mul hq_cont)
    (neg_lt_zero.mpr hr_pos) (by simpa [r] using hcq_pm (-1) (by norm_num)) hcq0
  obtain ⟨y₂, hy2_l, hy2_u, hqy2_m⟩ := exists_root_Ioo_neg_pos (continuous_const.mul hq_cont)
    hr_pos hcq0 hcq_pos
  exact ⟨y₁, y₂, hy1_l, hy1_u, hy2_l, hy2_u, (mul_eq_zero.mp hqy1_m).resolve_left hc₃,
    (mul_eq_zero.mp hqy2_m).resolve_left hc₃, fun h0 ↦ by simp [h0] at hcq_pos⟩

private lemma hyperbolic_exists_x3 {a₀ : ℝ → ℝ → ℝ} {M₀ C₀ δ x₂ : ℝ}
    (hM₀ : 0 ≤ M₀) (hC₀ : C₀ = 2 * (M₀ + 1)) (hδ_pos : 0 < δ) (hδC0 : δ * C₀ < 1 / 4)
    (hx₂_abs : |x₂| = δ) (hx₂_sq : x₂ ^ 2 = δ ^ 2)
    (ha₀c : Continuous fun p : ℝ × ℝ ↦ a₀ p.1 p.2)
    (hbd₀ : ∀ x₂ x₃ : ℝ, |a₀ x₂ x₃ - x₃| ≤ M₀ * (x₂ ^ 2 + |x₂| * |x₃| + x₃ ^ 2)) :
    ∃ x₃ : ℝ, |x₃| ≤ C₀ * δ ^ 2 ∧ a₀ x₂ x₃ = 0 := by
  have hC₀_pos : 0 < C₀ := by rw [hC₀]; positivity
  have hC0δ2_pos : 0 < C₀ * δ ^ 2 := by positivity
  have hbd_end (t : ℝ) (ht : |t| = C₀ * δ ^ 2) : |a₀ x₂ t - t| < C₀ * δ ^ 2 := by
    have ht_sq : t ^ 2 = C₀ ^ 2 * δ ^ 4 := by
      have := congrArg (· ^ 2) ht; rw [sq_abs] at this; linarith
    have hle := hbd₀ x₂ t
    rw [hx₂_sq, hx₂_abs, ht, ht_sq,
      show δ ^ 2 + δ * (C₀ * δ ^ 2) + C₀ ^ 2 * δ ^ 4 = δ ^ 2 * (1 + C₀ * δ + (C₀ * δ) ^ 2) by ring] at hle
    have h1 : 1 + C₀ * δ + (C₀ * δ) ^ 2 ≤ 2 := by
      have hcd0 : 0 ≤ C₀ * δ := by positivity
      have hcd : C₀ * δ < 1 / 4 := by linarith
      nlinarith
    have h2 : M₀ * (δ ^ 2 * (1 + C₀ * δ + (C₀ * δ) ^ 2)) ≤ M₀ * (δ ^ 2 * 2) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h1 (sq_nonneg δ)) hM₀
    have h3 : M₀ * (δ ^ 2 * 2) < C₀ * δ ^ 2 := by
      have hMC : 2 * M₀ < C₀ := by linarith
      have := mul_lt_mul_of_pos_right hMC (sq_pos_of_ne_zero hδ_pos.ne')
      linarith
    exact lt_of_le_of_lt (hle.trans h2) h3
  have ha0_cont : Continuous fun t : ℝ ↦ a₀ x₂ t :=
    ha₀c.comp ((continuous_const (y := x₂)).prodMk continuous_id)
  obtain ⟨x₃, hx3_l, hx3_r, ha0_zero⟩ := exists_root_Ioo_neg_pos ha0_cont
    (show -(C₀ * δ ^ 2) < C₀ * δ ^ 2 by linarith)
    (by linarith [hbd_end (-(C₀ * δ ^ 2)) (by rw [abs_neg, abs_of_pos hC0δ2_pos]),
        le_abs_self (a₀ x₂ (-(C₀ * δ ^ 2)) - -(C₀ * δ ^ 2))])
    (by linarith [hbd_end (C₀ * δ ^ 2) (abs_of_pos hC0δ2_pos),
        neg_abs_le (a₀ x₂ (C₀ * δ ^ 2) - C₀ * δ ^ 2)])
  exact ⟨x₃, abs_le.mpr ⟨hx3_l.le, hx3_r.le⟩, ha0_zero⟩

/-- **R57 §3.3 Lemma Hy (exact contact 3 → proper 4R line):**
At a smooth hyperbolic point `z` of a real quartic `f`, if an asymptotic direction `v₁`
has exact contact 3 (`c₃ ≠ 0`), then `f` admits a proper 4R line (covering both `c₄ = 0`
and `c₄ ≠ 0`). -/
public theorem lemmaHy_hyperbolic_contact_three_hasProper4RLine
    {f : Space → ℝ} {z v₁ v₂ n : Space} {b₁₂ c₃ c₄ : ℝ}
    (hhyp : IsHyperbolicAsymptoticPoint f z v₁ v₂ n b₁₂ c₃ c₄) (hc₃ : c₃ ≠ 0) :
    HasProper4RLine f := by
  obtain ⟨a₀, a₁, a₂, a₃, M₀, M₁, M₂, hM₀, hM₁, hM₂, ha₀c, ha₁c, ha₂c, ha₃c,
    hexp, hbd₀, hbd₁, hbd₂, ha₃0⟩ := hhyp.exists_coeffs
  have hb₁₂ : b₁₂ ≠ 0 := hhyp.b₁₂_ne
  have hbc_pos : 0 < |b₁₂ * c₃| := abs_pos.mpr (mul_ne_zero hb₁₂ hc₃)
  have hc3_pos : 0 < |c₃| := abs_pos.mpr hc₃
  obtain ⟨s, hs_abs, hs_sq, hs_sign⟩ : ∃ s : ℝ, |s| = 1 ∧ s ^ 2 = 1 ∧ s * b₁₂ * c₃ = -|b₁₂ * c₃| := by
    rcases lt_or_gt_of_ne (mul_ne_zero hb₁₂ hc₃) with h | h
    · exact ⟨1, by norm_num, by norm_num, by rw [abs_of_neg h]; ring⟩
    · exact ⟨-1, by norm_num, by norm_num, by rw [abs_of_pos h]; ring⟩
  obtain ⟨C₀, hC₀_eq, hC₀⟩ : ∃ C₀ : ℝ, C₀ = 2 * (M₀ + 1) ∧ 0 < C₀ :=
    ⟨2 * (M₀ + 1), rfl, by positivity⟩
  obtain ⟨K, hK_pos, hK_prod⟩ : ∃ K : ℝ, 0 < K ∧ K ^ 2 * c₃ ^ 2 = 2 * |b₁₂ * c₃| := by
    refine ⟨Real.sqrt (2 * |b₁₂| / |c₃|), Real.sqrt_pos.mpr (by positivity), ?_⟩
    rw [Real.sq_sqrt (by positivity), abs_mul, show c₃ ^ 2 = |c₃| * |c₃| by rw [← sq, sq_abs]]
    field_simp [hc3_pos.ne']
  have ha3_ev : ∀ᶠ p : ℝ × ℝ in 𝓝 ((0 : ℝ), (0 : ℝ)),
      |c₃ * (a₃ p.1 p.2 - c₃)| < |b₁₂ * c₃| / (4 * K ^ 2) :=
    (isOpen_lt (by fun_prop) continuous_const).mem_nhds
      (show |c₃ * (a₃ 0 0 - c₃)| < |b₁₂ * c₃| / (4 * K ^ 2) by
        rw [ha₃0, sub_self, mul_zero, abs_zero]; positivity)
  obtain ⟨ρ₁, hρ₁, hball₁⟩ := Metric.eventually_nhds_iff.mp ha3_ev
  have ha₁0 : a₁ 0 0 = 0 := by have := hbd₁ 0 0; simp at this; exact this
  have ha₂0 : a₂ 0 0 = 0 := by have := hbd₂ 0 0; simp at this; exact this
  obtain ⟨ρ₂, hρ₂, h4th_root⟩ :=
    hyperbolic_fourth_root_nhds ha₁c ha₂c ha₃c ha₁0 ha₂0 ha₃0 hc₃ (c₄ := c₄)
  obtain ⟨B₁, hB₁_eq, hB₁⟩ : ∃ B₁ : ℝ, B₁ = |c₃| * M₁ * (1 + C₀) + 1 ∧ 0 < B₁ :=
    ⟨_, rfl, by positivity⟩
  obtain ⟨B₂, hB₂_eq, hB₂⟩ : ∃ B₂ : ℝ, B₂ = |c₃| * M₂ * (1 + C₀) * K + |c₃| * |c₄| * K ^ 3 + 1 ∧ 0 < B₂ :=
    ⟨_, rfl, by positivity⟩
  have hgt (ε : ℝ) (hε : 0 < ε) : ∀ᶠ δ : ℝ in 𝓝[>] (0 : ℝ), δ < ε :=
    Filter.mem_of_superset (Ioo_mem_nhdsGT hε) fun _ h ↦ h.2
  have hsqrt_lt (c ε : ℝ) (hc : 0 < c) (hε : 0 < ε) :
      ∀ᶠ δ : ℝ in 𝓝[>] (0 : ℝ), Real.sqrt δ * c < ε := by
    filter_upwards [self_mem_nhdsWithin, hgt ((ε / c) ^ 2) (by positivity)] with δ hδ0 hδ
    have h1 : Real.sqrt δ < ε / c := by
      rw [← Real.sqrt_sq (show 0 ≤ ε / c by positivity)]
      exact Real.sqrt_lt_sqrt (le_of_lt hδ0) hδ
    exact (lt_div_iff₀ hc).mp h1
  have hδ_ev : ∀ᶠ δ : ℝ in 𝓝[>] (0 : ℝ),
      0 < δ ∧ δ < 1 ∧ δ * C₀ < 1 / 4 ∧ δ * C₀ < ρ₁ / 2 ∧ δ * C₀ < ρ₂ / 2 ∧
      δ * B₁ < |b₁₂ * c₃| / 4 ∧ Real.sqrt δ * B₂ < |b₁₂ * c₃| / 4 ∧
      (c₄ ≠ 0 → Real.sqrt δ * K < |c₃ / c₄| / 4) := by
    have hmul_lt (c ε : ℝ) (hc : 0 < c) (hε : 0 < ε) : ∀ᶠ δ : ℝ in 𝓝[>] (0 : ℝ), δ * c < ε :=
      (hgt (ε / c) (div_pos hε hc)).mono fun _ h ↦ (lt_div_iff₀ hc).mp h
    have hc4_ev : ∀ᶠ δ : ℝ in 𝓝[>] (0 : ℝ), c₄ ≠ 0 → Real.sqrt δ * K < |c₃ / c₄| / 4 := by
      by_cases hc4 : c₄ = 0
      · exact Filter.Eventually.of_forall fun _ h ↦ absurd hc4 h
      · exact (hsqrt_lt K (|c₃ / c₄| / 4) hK_pos (by have : 0 < |c₃ / c₄| := abs_pos.mpr (div_ne_zero hc₃ hc4); positivity)).mono fun _ h _ ↦ h
    filter_upwards [self_mem_nhdsWithin, hgt 1 one_pos, hmul_lt C₀ (1 / 4) hC₀ (by norm_num),
      hmul_lt C₀ (ρ₁ / 2) hC₀ (by positivity), hmul_lt C₀ (ρ₂ / 2) hC₀ (by positivity),
      hmul_lt B₁ (|b₁₂ * c₃| / 4) hB₁ (by positivity),
      hsqrt_lt B₂ (|b₁₂ * c₃| / 4) hB₂ (by positivity), hc4_ev] with
      δ h0 h1 h2 h3 h4 h5 h6 h7
    exact ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
  obtain ⟨δ, hδ_pos, hδ1, hδC0, hδρ1, hδρ2, hδB1, hδB2, hδc4⟩ := hδ_ev.exists
  obtain ⟨x₂, hx₂_eq, hx₂_abs, hx₂_sq⟩ : ∃ x₂ : ℝ, x₂ = s * δ ∧ |x₂| = δ ∧ x₂ ^ 2 = δ ^ 2 :=
    ⟨s * δ, rfl, by rw [abs_mul, hs_abs, one_mul, abs_of_pos hδ_pos], by rw [mul_pow, hs_sq, one_mul]⟩
  obtain ⟨x₃, hx₃_abs, ha0_zero⟩ :=
    hyperbolic_exists_x3 hM₀ hC₀_eq hδ_pos hδC0 hx₂_abs hx₂_sq ha₀c hbd₀
  have hC0_ge1 : 1 ≤ C₀ := by linarith only [hC₀_eq, hM₀]
  have hδ_le_C0δ : δ ≤ δ * C₀ := le_mul_of_one_le_right hδ_pos.le hC0_ge1
  have hδ2_le : δ ^ 2 ≤ δ := by
    have := mul_le_mul_of_nonneg_left hδ1.le hδ_pos.le
    rw [mul_one, ← sq] at this; exact this
  have hC0δ2_le : C₀ * δ ^ 2 ≤ δ * C₀ := by
    have := mul_le_mul_of_nonneg_left hδ2_le hC₀.le
    linarith only [this]
  have hx₂_ρ1 : |x₂| < ρ₁ := by rw [hx₂_abs]; linarith only [hδ_le_C0δ, hδρ1, hρ₁]
  have hx₃_ρ1 : |x₃| < ρ₁ := by linarith only [hx₃_abs, hC0δ2_le, hδρ1, hρ₁]
  have hx₂_ρ2 : |x₂| < ρ₂ := by rw [hx₂_abs]; linarith only [hδ_le_C0δ, hδρ2, hρ₂]
  have hx₃_ρ2 : |x₃| < ρ₂ := by linarith only [hx₃_abs, hC0δ2_le, hδρ2, hρ₂]
  have hca1_err : |c₃ * a₁ x₂ x₃ + |b₁₂ * c₃| * δ| ≤ B₁ * δ ^ 2 := by
    have h1 := hbd₁ x₂ x₃; rw [hx₂_sq] at h1
    rw [show c₃ * a₁ x₂ x₃ + |b₁₂ * c₃| * δ = c₃ * (a₁ x₂ x₃ - b₁₂ * x₂) by
      rw [hx₂_eq]; linear_combination δ * hs_sign, abs_mul]
    have hstep1 : |c₃| * |a₁ x₂ x₃ - b₁₂ * x₂| ≤ |c₃| * (M₁ * (δ ^ 2 + C₀ * δ ^ 2)) :=
      mul_le_mul_of_nonneg_left (h1.trans (mul_le_mul_of_nonneg_left (by linarith only [hx₃_abs]) hM₁)) (abs_nonneg _)
    have hfac : |c₃| * (M₁ * (δ ^ 2 + C₀ * δ ^ 2)) = (|c₃| * M₁ * (1 + C₀)) * δ ^ 2 := by ring
    exact hstep1.trans (by rw [hfac]; exact mul_le_mul_of_nonneg_right (by linarith only [hB₁_eq]) (sq_nonneg δ))
  have ha3_err : |c₃ * (a₃ x₂ x₃ - c₃)| < |b₁₂ * c₃| / (4 * K ^ 2) :=
    hball₁ (y := (x₂, x₃)) (by rw [Prod.dist_eq]; simpa [Real.dist_eq] using max_lt hx₂_ρ1 hx₃_ρ1)
  have ha24 : |c₃| * |a₂ x₂ x₃| * (K * Real.sqrt δ) +
      |c₃| * |c₄| * (K ^ 3 * δ * Real.sqrt δ) ≤ B₂ * δ * Real.sqrt δ := by
    have hsp : 0 < Real.sqrt δ := Real.sqrt_pos.mpr hδ_pos
    have ha2_bd : |a₂ x₂ x₃| ≤ M₂ * (1 + C₀) * δ := by
      have h1 := hbd₂ x₂ x₃; rw [hx₂_abs] at h1
      have h2 := h1.trans (mul_le_mul_of_nonneg_left
        (show δ + |x₃| ≤ δ + δ * C₀ by linarith only [hx₃_abs, hC0δ2_le]) hM₂)
      linarith only [h2, show M₂ * (δ + δ * C₀) = M₂ * (1 + C₀) * δ by ring]
    have hstep1 : |c₃| * |a₂ x₂ x₃| * (K * Real.sqrt δ) + |c₃| * |c₄| * (K ^ 3 * δ * Real.sqrt δ) ≤
        |c₃| * (M₂ * (1 + C₀) * δ) * (K * Real.sqrt δ) + |c₃| * |c₄| * (K ^ 3 * δ * Real.sqrt δ) := by
      gcongr
    have hfac : |c₃| * (M₂ * (1 + C₀) * δ) * (K * Real.sqrt δ) + |c₃| * |c₄| * (K ^ 3 * δ * Real.sqrt δ) =
        (|c₃| * M₂ * (1 + C₀) * K + |c₃| * |c₄| * K ^ 3) * (δ * Real.sqrt δ) := by ring
    exact hstep1.trans (by
      rw [hfac, show B₂ * δ * Real.sqrt δ = B₂ * (δ * Real.sqrt δ) by ring]
      exact mul_le_mul_of_nonneg_right (by linarith only [hB₂_eq]) (mul_nonneg hδ_pos.le hsp.le))
  obtain ⟨y₁, y₂, hy1_l, hy1_u, hy2_l, hy2_u, hqy1, hqy2, hqr_ne⟩ :=
    hyperbolic_inner_roots_of_delta hc₃ hδ_pos hK_pos hK_prod hca1_err ha3_err ha24 hδB1 hδB2
  let q : ℝ → ℝ := fun y ↦ a₁ x₂ x₃ + a₂ x₂ x₃ * y + a₃ x₂ x₃ * y ^ 2 + c₄ * y ^ 3
  let r : ℝ := K * Real.sqrt δ
  have hr_pos : 0 < r := mul_pos hK_pos (Real.sqrt_pos.mpr hδ_pos)
  let u : Space := z + x₂ • v₂ + x₃ • n
  have huv_li : LinearIndependent ℝ ![u, v₁] := by
    rw [LinearIndependent.pair_iff]; intro α β hαβ
    have hzero := Fintype.linearIndependent_iff.mp hhyp.basis_li ![α, β, α * x₂, α * x₃] (by
      simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
      convert hαβ using 1; dsimp [u]; module)
    exact ⟨by simpa using hzero 0, by simpa using hzero 1⟩
  have hline (y : ℝ) : f ((1 : ℝ) • u + y • v₁) = y * q y := by
    rw [show (1 : ℝ) • u + y • v₁ = z + y • v₁ + x₂ • v₂ + x₃ • n by dsimp [u]; module,
      hexp, ha0_zero]; dsimp [q]; ring
  have hreg : f ((1 : ℝ) • u + r • v₁) ≠ 0 := by
    rw [hline]; exact mul_ne_zero hr_pos.ne' hqr_ne
  have hy1_ne0 : y₁ ≠ 0 := hy1_u.ne
  have hy2_ne0 : y₂ ≠ 0 := hy2_l.ne'
  have hy12_ne : y₁ ≠ y₂ := (hy1_u.trans hy2_l).ne
  by_cases hc₄ : c₄ = 0
  · refine ⟨u, v₁, huv_li, ⟨1, r, hreg⟩, ![1, 1, 1, 0], ![y₁, 0, y₂, 1], fun i j hij ↦ ?_, fun i ↦ ?_⟩
    · fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;>
        first | exact hy1_ne0 | exact hy1_ne0.symm | exact hy2_ne0 | exact hy2_ne0.symm |
          exact hy12_ne | exact hy12_ne.symm
    · fin_cases i
      · change f ((1 : ℝ) • u + y₁ • v₁) = 0; rw [hline, show q y₁ = 0 from hqy1, mul_zero]
      · change f ((1 : ℝ) • u + (0 : ℝ) • v₁) = 0; rw [hline, zero_mul]
      · change f ((1 : ℝ) • u + y₂ • v₁) = 0; rw [hline, show q y₂ = 0 from hqy2, mul_zero]
      · change f ((0 : ℝ) • u + (1 : ℝ) • v₁) = 0; simp [hhyp.eval_v1, hc₄]
  · obtain ⟨y₃, hy3_far, hqy3⟩ := h4th_root hc₄ x₂ x₃ hx₂_ρ2 hx₃_ρ2
    have hr_lt : r < |y₃| := by dsimp [r]; linarith only [hδc4 hc₄, hy3_far, abs_nonneg (c₃ / c₄)]
    have hy3_ne0 : y₃ ≠ 0 := fun h0 ↦ by rw [h0, abs_zero] at hr_lt; linarith only [hr_pos, hr_lt]
    have hy3_ne1 : y₃ ≠ y₁ := fun h0 ↦ by
      rw [h0] at hr_lt
      have h1 : |y₁| < r := abs_lt.mpr ⟨hy1_l, hy1_u.trans hr_pos⟩
      linarith only [h1, hr_lt]
    have hy3_ne2 : y₃ ≠ y₂ := fun h0 ↦ by
      rw [h0] at hr_lt
      have h2 : |y₂| < r := abs_lt.mpr ⟨(neg_lt_zero.mpr hr_pos).trans hy2_l, hy2_u⟩
      linarith only [h2, hr_lt]
    refine ⟨u, v₁, huv_li, ⟨1, r, hreg⟩, fun _ ↦ 1, ![y₁, 0, y₂, y₃], fun i j hij ↦ ?_, fun i ↦ ?_⟩
    · fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;>
        first | exact hy1_ne0 | exact hy1_ne0.symm | exact hy2_ne0 | exact hy2_ne0.symm |
          exact hy12_ne | exact hy12_ne.symm | exact hy3_ne1 | exact hy3_ne1.symm |
          exact hy3_ne0 | exact hy3_ne0.symm | exact hy3_ne2 | exact hy3_ne2.symm
    · fin_cases i
      · change f ((1 : ℝ) • u + y₁ • v₁) = 0; rw [hline, show q y₁ = 0 from hqy1, mul_zero]
      · change f ((1 : ℝ) • u + (0 : ℝ) • v₁) = 0; rw [hline, zero_mul]
      · change f ((1 : ℝ) • u + y₂ • v₁) = 0; rw [hline, show q y₂ = 0 from hqy2, mul_zero]
      · change f ((1 : ℝ) • u + y₃ • v₁) = 0; rw [hline, show q y₃ = 0 from hqy3, mul_zero]

/-- **R57 §3.3 Lemma Hy (contrapositive):** If `f` has no proper 4R line, then at every
smooth hyperbolic point every asymptotic line has contact ≥ 4 (`c₃ = 0`). -/
public theorem lemmaHy_asymptotic_contact_ge_four_of_no_4R_line
    {f : Space → ℝ} (hno : ¬ HasProper4RLine f)
    {z v₁ v₂ n : Space} {b₁₂ c₃ c₄ : ℝ}
    (hhyp : IsHyperbolicAsymptoticPoint f z v₁ v₂ n b₁₂ c₃ c₄) : c₃ = 0 :=
  by_contra fun hc₃ ↦ hno (lemmaHy_hyperbolic_contact_three_hasProper4RLine hhyp hc₃)

/-- **Hyperbolic exact-contact-3 → `HasRankLe T 8`.** -/
public theorem hasRankLe_eight_of_hyperbolic_contact_three (T : Tensor3 ℝ 4 4 4)
    {z v₁ v₂ n : Space} {b₁₂ c₃ c₄ : ℝ}
    (hhyp : IsHyperbolicAsymptoticPoint (fun x ↦ (leafMatrix T x).det) z v₁ v₂ n b₁₂ c₃ c₄)
    (hc₃ : c₃ ≠ 0) : HasRankLe T 8 :=
  hasRankLe_eight_of_hasProper4RLine T (lemmaHy_hyperbolic_contact_three_hasProper4RLine hhyp hc₃)

/-! ### Section 4: Twisted-cubic discriminant developable & Cone Lemma C4 (R57 §§3.4–3.5) -/

/-- Binary-cubic discriminant quartic `Δ(a,b,c,d) = disc(a X³ + 3 b X² + 3 c X + d) / 27`,
defining the tangent developable of the twisted cubic (R57 §3.4). -/
def discriminantQuartic (x : Space) : ℝ :=
  3 * x 1 ^ 2 * x 2 ^ 2 - 4 * x 0 * x 2 ^ 3 - 4 * x 1 ^ 3 * x 3 -
    x 0 ^ 2 * x 3 ^ 2 + 6 * x 0 * x 1 * x 2 * x 3

/-- **R57 §3.4 (Q01.4–Q01.5):** The discriminant quartic admits a proper 4R line on
`span((1, 0, -1, 1), (-2, -1, -2, 2))`. -/
public theorem discriminantQuartic_hasProper4RLine : HasProper4RLine discriminantQuartic := by
  let u : Space := ![1, 0, -1, 1]
  let v : Space := ![-2, -1, -2, 2]
  have huv : LinearIndependent ℝ ![u, v] := by
    rw [LinearIndependent.pair_iff]; intro r s hrs
    have h0 := congrFun hrs 0; have h1 := congrFun hrs 1
    simp [u, v] at h0 h1; exact ⟨by linarith, h1⟩
  let q : ℝ → ℝ := fun s ↦ -54 * s ^ 3 - 9 * s ^ 2 + 16 * s + 3
  have hq_cont : Continuous q := by dsimp [q]; fun_prop
  have hline (s : ℝ) : discriminantQuartic ((1 : ℝ) • u + s • v) = (2 * s + 1) * q s := by
    simp [discriminantQuartic, u, v, q]; ring
  obtain ⟨r₁, hr1l, hr1u, hqr1⟩ := exists_root_Ioo_pos_neg hq_cont
    (show (-1 : ℝ) < -1 / 2 by norm_num) (by dsimp [q]; norm_num) (by dsimp [q]; norm_num)
  obtain ⟨r₃, hr3l, hr3u, hqr3⟩ := exists_root_Ioo_neg_pos hq_cont
    (show (-1 / 2 : ℝ) < 0 by norm_num) (by dsimp [q]; norm_num) (by dsimp [q]; norm_num)
  obtain ⟨r₄, hr4l, hr4u, hqr4⟩ := exists_root_Ioo_pos_neg hq_cont
    (show (0 : ℝ) < 1 by norm_num) (by dsimp [q]; norm_num) (by dsimp [q]; norm_num)
  refine ⟨u, v, huv, ⟨1, 0, by rw [hline]; dsimp [q]; norm_num⟩,
    fun _ ↦ 1, ![r₁, -1 / 2, r₃, r₄],
    fun i j hij ↦ by fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;> linarith, fun i ↦ ?_⟩
  fin_cases i
  · change discriminantQuartic ((1 : ℝ) • u + r₁ • v) = 0; rw [hline, hqr1, mul_zero]
  · change discriminantQuartic ((1 : ℝ) • u + (-1 / 2 : ℝ) • v) = 0; rw [hline]; ring
  · change discriminantQuartic ((1 : ℝ) • u + r₃ • v) = 0; rw [hline, hqr3, mul_zero]
  · change discriminantQuartic ((1 : ℝ) • u + r₄ • v) = 0; rw [hline, hqr4, mul_zero]

/-- Any tensor whose determinant quartic is real-projectively equivalent to
`discriminantQuartic` has real tensor rank at most 8. -/
public theorem discriminantQuartic_equiv_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (c : ℝ) (hc : c ≠ 0) (A : Matrix (Fin 4) (Fin 4) ℝ) (hA : A.det ≠ 0)
    (hdet : ∀ x : Space, (leafMatrix T x).det = c * discriminantQuartic (A *ᵥ x)) :
    HasRankLe T 8 := by
  obtain ⟨u, v, huv, ⟨a₀, b₀, hreg⟩, a, b, hdist, hroots⟩ := discriminantQuartic_hasProper4RLine
  let u' : Space := A⁻¹ *ᵥ u; let v' : Space := A⁻¹ *ᵥ v
  have hAA : A * A⁻¹ = 1 := Matrix.mul_nonsing_inv A (isUnit_iff_ne_zero.mpr hA)
  have hmap (r s : ℝ) : A *ᵥ (r • u' + s • v') = r • u + s • v := by
    simp only [u', v', Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_mulVec, hAA,
      Matrix.one_mulVec]
  have huv' : LinearIndependent ℝ ![u', v'] := by
    rw [LinearIndependent.pair_iff] at huv ⊢
    exact fun r s hrs ↦ huv r s (by rw [← hmap, hrs, Matrix.mulVec_zero])
  refine hasRankLe_eight_of_hasProper4RLine T ⟨u', v', huv',
    ⟨a₀, b₀, by dsimp only; rw [hdet, hmap]; exact mul_ne_zero hc hreg⟩, a, b, hdist,
    fun i ↦ by dsimp only; rw [hdet, hmap, hroots i, mul_zero]⟩

/-- **R57 §3.5 Lemma C4 (exact identities, Q01.6):**
If `det(X + t • diag(1, 1, 1, 0)) = det(X)` for all `t : ℝ`, then `X 3 3 = 0`,
`cᵀ b = 0`, and `cᵀ A b = 0`. -/
public theorem lemmaC4_det_diag1110_cone_identities (X : Matrix (Fin 4) (Fin 4) ℝ)
    (hcone : ∀ t : ℝ, (X + t • Matrix.diagonal ![1, 1, 1, 0]).det = X.det) :
    X 3 3 = 0 ∧
    (∑ i : Fin 3, X 3 i.castSucc * X i.castSucc 3) = 0 ∧
    (∑ i : Fin 3, ∑ j : Fin 3, X 3 i.castSucc * X i.castSucc j.castSucc * X j.castSucc 3) = 0 := by
  let a₃ : ℝ := X 3 3
  let a₂ : ℝ := (X 0 0 + X 1 1 + X 2 2) * X 3 3 -
    X 0 3 * X 3 0 - X 1 3 * X 3 1 - X 2 3 * X 3 2
  let a₁ : ℝ :=
    (X 0 0 * X 1 1 - X 0 1 * X 1 0 + X 0 0 * X 2 2 - X 0 2 * X 2 0 +
      X 1 1 * X 2 2 - X 1 2 * X 2 1) * X 3 3 -
    X 0 0 * (X 1 3 * X 3 1 + X 2 3 * X 3 2) - X 1 1 * (X 0 3 * X 3 0 + X 2 3 * X 3 2) -
    X 2 2 * (X 0 3 * X 3 0 + X 1 3 * X 3 1) +
    X 0 1 * X 1 3 * X 3 0 + X 0 2 * X 2 3 * X 3 0 + X 1 0 * X 0 3 * X 3 1 +
    X 1 2 * X 2 3 * X 3 1 + X 2 0 * X 0 3 * X 3 2 + X 2 1 * X 1 3 * X 3 2
  have hexp (t : ℝ) : (X + t • Matrix.diagonal ![1, 1, 1, 0]).det =
      a₃ * t ^ 3 + a₂ * t ^ 2 + a₁ * t + X.det := by
    norm_num [Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix_apply,
      Matrix.diagonal, Fin.succAbove, a₃, a₂, a₁]; ring
  have hp1 : a₃ + a₂ + a₁ = 0 := by have := hcone 1; rw [hexp] at this; linarith
  have hm1 : -a₃ + a₂ - a₁ = 0 := by have := hcone (-1); rw [hexp] at this; linarith
  have hp2 : 8 * a₃ + 4 * a₂ + 2 * a₁ = 0 := by have := hcone 2; rw [hexp] at this; linarith
  have ha₃ : a₃ = 0 := by linarith
  have ha₂ : a₂ = 0 := by linarith
  have ha₁ : a₁ = 0 := by linarith
  have hcb : X 3 0 * X 0 3 + X 3 1 * X 1 3 + X 3 2 * X 2 3 = 0 := by
    dsimp [a₂, a₃] at ha₂ ha₃; rw [ha₃] at ha₂; linarith
  refine ⟨ha₃, by simpa [Fin.sum_univ_three] using hcb, ?_⟩
  simp only [Fin.sum_univ_three]
  change X 3 0 * X 0 0 * X 0 3 + X 3 0 * X 0 1 * X 1 3 + X 3 0 * X 0 2 * X 2 3 +
    (X 3 1 * X 1 0 * X 0 3 + X 3 1 * X 1 1 * X 1 3 + X 3 1 * X 1 2 * X 2 3) +
    (X 3 2 * X 2 0 * X 0 3 + X 3 2 * X 2 1 * X 1 3 + X 3 2 * X 2 2 * X 2 3) = 0
  dsimp [a₁, a₃] at ha₁ ha₃; rw [ha₃] at ha₁
  linear_combination ha₁ + (X 0 0 + X 1 1 + X 2 2) * hcb

/-- **R57 §3.5 Lemma C4 (mode-2 / mode-3 rank-≤-2 degeneracy):**
If a 4-space containing `P = diag(1, 1, 1, 0)` with complement `(X₀, X₁, X₂)` is a
determinant cone with vertex `P`, then the 3×3 border-column matrix `B` and border-row
matrix `C` satisfy `(Cᵀ B)ᵀ = -(Cᵀ B)` and hence `B.det = 0 ∨ C.det = 0`. -/
public theorem lemmaC4_cone_rank3_vertex_has_rankLe2_mode2_or_mode3
    (X : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (hcone : ∀ (s : Fin 3 → ℝ) (t : ℝ),
      ((∑ k, s k • X k) + t • Matrix.diagonal ![1, 1, 1, 0]).det = (∑ k, s k • X k).det) :
    let B : Matrix (Fin 3) (Fin 3) ℝ := fun i k ↦ X k i.castSucc 3
    let C : Matrix (Fin 3) (Fin 3) ℝ := fun i k ↦ X k 3 i.castSucc
    (C.transpose * B).transpose = -(C.transpose * B) ∧ (B.det = 0 ∨ C.det = 0) := by
  intro B C
  have hquad (s : Fin 3 → ℝ) :
      ∑ k : Fin 3, ∑ l : Fin 3, s k * s l * (C.transpose * B) k l = 0 := by
    have h := (lemmaC4_det_diag1110_cone_identities (∑ k, s k • X k) (hcone s)).2.1
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_three]
    simp only [Fin.sum_univ_three, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, B, C] at h ⊢
    linear_combination h
  have hskew : (C.transpose * B).transpose = -(C.transpose * B) := by
    ext k l
    have hdiag (a : Fin 3) : (C.transpose * B) a a = 0 := by
      have ha := hquad (Pi.single a (1 : ℝ))
      fin_cases a <;> simpa [Fin.sum_univ_three, Pi.single_apply] using ha
    have hkl := hquad (Pi.single k (1 : ℝ) + Pi.single l (1 : ℝ))
    simp only [Matrix.transpose_apply, Matrix.neg_apply]
    fin_cases k <;> fin_cases l <;>
      simp [Fin.sum_univ_three, Pi.single_apply, hdiag 0, hdiag 1, hdiag 2] at hkl ⊢ <;>
      linarith
  have hdet0 : (C.transpose * B).det = 0 := by
    have h : (-(C.transpose * B)).det = (C.transpose * B).det := by
      rw [← hskew]; exact Matrix.det_transpose _
    rw [Matrix.det_neg, show Fintype.card (Fin 3) = 3 from rfl] at h; linarith
  rw [Matrix.det_mul, Matrix.det_transpose] at hdet0
  exact ⟨hskew, (mul_eq_zero.mp hdet0).symm⟩

/-! ### Section 5: Corollary Q2, smooth-real-line obstruction, and Corollary D / Factor Lemma bridges -/

/-- **R57 §3.4 Corollary Q2 (elliptic point + finitely many exterior zeros → division 3-space):**
Combining Lemma E′ with Proposition O (`OvaloidPointedConeSealed`), any continuous quartic `f`
with no 4R line, generic transversality, an elliptic smooth point `z`, and finitely many
exterior zero rays admits a nonzero linear functional `φ` with `f < 0` on `ker φ \ {0}`. -/
public theorem corollaryQ2_elliptic_finite_exterior_zeros_division_hyperplane
    {f : Space → ℝ} (hcont : Continuous f) (hf : QuarticScaling f) (hpoly : QuarticOnLines f)
    (hno : ¬ Has4RLine f) (hgeneric : HasGenericTransversalLine f)
    {z : Space} {L : Space →ₗ[ℝ] ℝ} (hell : IsEllipticPoint f z L) (hL : L ≠ 0)
    {a : Space} (ha : 0 < f a)
    {S : Finset Space} (hS : CoversExteriorZeroRays f a S) :
    ∃ φ : Space →ₗ[ℝ] ℝ, φ ≠ 0 ∧ ∀ x : Space, φ x = 0 → x ≠ 0 → f x < 0 := by
  have hno_prop : ¬ HasProper4RLine f := fun h ↦ hno (has4RLine_of_hasProper4RLine hf h)
  have hplane : NoNonnegativePositiveLine f :=
    lemmaE'_no_nonnegative_positive_line_of_elliptic_point hcont hf hpoly hno_prop hell hL
  exact exists_strict_hyperplane_of_finite_exterior_zeros hcont hf hno hplane hgeneric ha hS

/-- **Smooth real line obstruction on ovaloids:**
Whenever `ClosedCone f a` admits a strict supporting hyperplane `φ` (supplied by Lemma E′ +
Proposition O), EVERY real line `span(u, v) ⊆ {f = 0}` contains a nonzero point
`p₀ ∈ span(u, v) ∩ ker φ` that is an ambient local maximum of `f` (hence `fderiv ℝ f p₀ = 0`). -/
public theorem corollaryQ2_no_smooth_real_line_of_supporting_hyperplane
    {f : Space → ℝ} (hcont : Continuous f) (hf : QuarticScaling f) (hno : ¬ Has4RLine f)
    {a : Space} (ha : 0 < f a) {φ : Space →ₗ[ℝ] ℝ}
    (hφ : StrictlySupports (ClosedCone f a) φ)
    (u v : Space) (huv : LinearIndependent ℝ ![u, v])
    (hline : ∀ s t : ℝ, f (s • u + t • v) = 0) :
    ∃ p₀ : Space, p₀ ≠ 0 ∧ (∃ s t : ℝ, p₀ = s • u + t • v) ∧
      IsLocalMax f p₀ ∧ (DifferentiableAt ℝ f p₀ → fderiv ℝ f p₀ = 0) := by
  have hu_ne : u ≠ 0 := fun hu0 ↦ one_ne_zero (LinearIndependent.pair_iff.mp huv 1 0 (by simp [hu0])).1
  let p₀ : Space := (φ v) • u + (-φ u) • v
  have hφp₀ : φ p₀ = 0 := by simp [p₀, map_add, map_smul]; ring
  by_cases h0 : φ v = 0 ∧ φ u = 0
  · have hmax : IsLocalMax f u :=
      kernel_zero_isLocalMax hcont hf hno ha hφ h0.2 hu_ne (by simpa using hline 1 0)
    exact ⟨u, hu_ne, ⟨1, 0, by simp⟩, hmax, fun _ ↦ hmax.fderiv_eq_zero⟩
  · have hp₀_ne : p₀ ≠ 0 := fun hz ↦ by
      obtain ⟨h1, h2⟩ := LinearIndependent.pair_iff.mp huv (φ v) (-φ u) hz
      exact h0 ⟨h1, neg_eq_zero.mp h2⟩
    have hmax : IsLocalMax f p₀ :=
      kernel_zero_isLocalMax hcont hf hno ha hφ hφp₀ hp₀_ne (hline (φ v) (-φ u))
    exact ⟨p₀, hp₀_ne, ⟨φ v, -φ u, rfl⟩, hmax, fun _ ↦ hmax.fderiv_eq_zero⟩

/-- **Theorem Q (elliptic branch) + Corollary D dichotomy for tensors:**
If `f x = -(leafMatrix T x).det` has no 4R line, generic transversality, an elliptic smooth
point `z`, a negative-determinant slice `b`, and finitely many exterior zero rays `S`, then
EITHER `HasRankLe T 8` OR after invertible left normalization `M` (`1 ∈ span(range (M * T))`)
the Pfaffian net is persistent (`PfaffianNetRankLeOneOnBox`). -/
public theorem theoremQ_elliptic_tensor_hasRankLe_eight_or_persistent_pfaffian_net
    (T : Tensor3 ℝ 4 4 4)
    (hno : ¬ Has4RLine (fun x ↦ -(leafMatrix T x).det))
    (hgeneric : HasGenericTransversalLine (fun x ↦ -(leafMatrix T x).det))
    {z : Space} {L : Space →ₗ[ℝ] ℝ}
    (hell : IsEllipticPoint (fun x ↦ -(leafMatrix T x).det) z L) (hL : L ≠ 0)
    {b : Space} (hb : (leafMatrix T b).det < 0)
    {S : Finset Space} (hS : CoversExteriorZeroRays (fun x ↦ -(leafMatrix T x).det) b S) :
    HasRankLe T 8 ∨
      ∃ M : Matrix (Fin 4) (Fin 4) ℝ, M.det ≠ 0 ∧
        (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range (fun k ↦ M * T k)) ∧
        PfaffianNetRankLeOneOnBox (fun k ↦ M * T k) := by
  let f : Space → ℝ := fun x ↦ -(leafMatrix T x).det
  have hf_cont : Continuous f := (continuous_leafMatrix_det T).neg
  have hf_scale : QuarticScaling f := fun c x ↦ by
    have h := quarticScaling_leafMatrix_det T c x; dsimp only at h; dsimp only [f]; linarith
  have hf_poly : QuarticOnLines f := fun a b ↦ by
    obtain ⟨p, hdeg, hev⟩ := quarticOnLines_leafMatrix_det T a b
    exact ⟨-p, by simpa using hdeg, fun t ↦ by simp [f, hev t]⟩
  have hno_prop : ¬ HasProper4RLine f := fun h ↦ hno (has4RLine_of_hasProper4RLine hf_scale h)
  have hplane : NoNonnegativePositiveLine f :=
    lemmaE'_no_nonnegative_positive_line_of_elliptic_point hf_cont hf_scale hf_poly hno_prop hell hL
  exact ovaloid_finite_exterior_zeros_hasRankLe_eight_or_persistent_pfaffian_net
    T hno hplane hgeneric hb hS

/-- **Theorem Q (elliptic branch) + Corollary D + Theorem K closure → `HasRankLe T 8`.** -/
public theorem theoremQ_elliptic_tensor_hasRankLe_eight_of_theoremK
    (T : Tensor3 ℝ 4 4 4)
    (hno : ¬ Has4RLine (fun x ↦ -(leafMatrix T x).det))
    (hgeneric : HasGenericTransversalLine (fun x ↦ -(leafMatrix T x).det))
    {z : Space} {L : Space →ₗ[ℝ] ℝ}
    (hell : IsEllipticPoint (fun x ↦ -(leafMatrix T x).det) z L) (hL : L ≠ 0)
    {b : Space} (hb : (leafMatrix T b).det < 0)
    {S : Finset Space} (hS : CoversExteriorZeroRays (fun x ↦ -(leafMatrix T x).det) b S)
    (hK : ∀ T' : Tensor3 ℝ 4 4 4,
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T') →
      PfaffianNetRankLeOneOnBox T' → HasRankLe T' 8) :
    HasRankLe T 8 := by
  rcases theoremQ_elliptic_tensor_hasRankLe_eight_or_persistent_pfaffian_net
      T hno hgeneric hell hL hb hS with h8 | ⟨M, hM, h1, hbox⟩
  · exact h8
  · have hMT8 := hK (fun k ↦ M * T k) h1 hbox
    convert hasRankLe_mul_left M⁻¹ hMT8 using 1
    funext k; simp [← Matrix.mul_assoc, Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hM)]

/-- **R57 §3.5 reducible hyperbolic / cone cofactor corollary:**
In Theorem Q cases `(H)` and `(C2)` (`det = q · Φ`), whenever `Φ` is indefinite,
non-proportional to `q`, and shares no real linear factor with `q`, `HasRankLe T 8`. -/
public theorem theoremQ_two_indefinite_quadrics_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q₁ Q₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ c : Space, (leafMatrix T c).det = quadEval Q₁ c * quadEval Q₂ c)
    (hind₁ : (∃ x, 0 < quadEval Q₁ x) ∧ (∃ y, quadEval Q₁ y < 0))
    (hind₂ : (∃ x, 0 < quadEval Q₂ x) ∧ (∃ y, quadEval Q₂ y < 0))
    (hnp : ∀ α : ℝ, ¬ ∀ c : Space, quadEval Q₂ c = α * quadEval Q₁ c)
    (hncf : ∀ ℓ m₁ m₂ : Space →ₗ[ℝ] ℝ,
      (∀ c, quadEval Q₁ c = ℓ c * m₁ c) → (∀ c, quadEval Q₂ c = ℓ c * m₂ c) → False) :
    HasRankLe T 8 :=
  factorLemma_two_indefinite_quadrics_hasRankLe_eight T Q₁ Q₂
    (fun c ↦ by simpa [leafMatrix] using hdet c) hind₁ hind₂ hnp hncf

end Maxrank444.Real.TheoremQ
