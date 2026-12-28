module

public import Maxrank444.Real.OvaloidPointedCone
public import Maxrank444.Real.LeafRSkewAndLinearLemmas
public import Maxrank444.Real.UniversalSimpleRootRank8
import Maxrank444.Real.OvaloidPointedConeSealed
import Maxrank444.Real.FiniteSingularLocusRank8
import Maxrank444.Real.DivisionTripleLemma
import Maxrank444.Real.RealInvariantPlaneFinal
import Maxrank444.Real.TheoremKAlgebraicClosure
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

/-!
# Audited R57 Corollary D and R42 Proposition 4.1 (Open-Set Pfaffian Proportionality)

Formalizes the complete audited Corollary D chain (R57 §1 Prop. O & Cor. D,
R42 Prop. 4.1, R35 Thm. 2, R34 Lemma 7, Audit #81 §§4, 6):

1. **Strict division hyperplane extraction & open neighborhood (Proposition O):**
   `exists_strict_pos_division_hyperplane_of_finite_exterior_zeros`,
   `isOpen_strict_pos_division_hyperplanes`, and
   `exists_open_nhds_strict_pos_division_hyperplanes`.
2. **R42 Proposition 4.1 (Indefinite Pfaffian proportionality & 1-parameter shift):**
   `quadForm_proportional_of_indefinite_zero_vanish`,
   `quadForm_shift_proportional_imp_QD_proportional`, and
   `indefinite_pfaffian_no_simple_root_imp_net_rank_le_one`.
3. **Open-set persistence vs. `HasRankLe · 8` (R42 Prop. 4.1 + R34 Lemma 7):**
   `simple_divisionTriple_dichotomy` and
   `divisionTriple_neg_det_hasRankLe_eight_or_persistent_pfaffian_net`.
4. **Audited Corollary D bridge (`ovaloid_finite_exterior_zeros_hasRankLe_eight_or_persistent_pfaffian_net`
   and `ovaloid_finite_exterior_zeros_hasRankLe_eight_of_theoremK`).**
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.OvaloidCorollaryD

open Matrix Set Filter Topology
open Maxrank444.Real.OvaloidPointedCone
open Maxrank444.Real.Div443
open Maxrank444.Real.PersistentPfaffianNet (charpolyCoeffs krylovMatrix hankelNumerator
  hankel_symmetrizer_parametrization)

/-- Physical persistence of the Pfaffian net on `Sym_M`: all 2×2 minors of the
polarized Pfaffian forms `{B^M_{X,Y} : X, Y ∈ V}` on `Sym_M` vanish. -/
def PfaffianNetRankLeOneAt (V : Submodule ℝ Mat) (M : Mat) : Prop :=
  ∀ Ω₁ Ω₂ : Mat, Ω₁.IsSymm → Ω₁ * M = M.transpose * Ω₁ →
    Ω₂.IsSymm → Ω₂ * M = M.transpose * Ω₂ →
    ∀ X₁ Y₁ X₂ Y₂ : Mat, X₁ ∈ V → Y₁ ∈ V → X₂ ∈ V → Y₂ ∈ V →
      pfaffianBilinear (skewForm Ω₁ X₁) (skewForm Ω₁ Y₁) *
      pfaffianBilinear (skewForm Ω₂ X₂) (skewForm Ω₂ Y₂) =
      pfaffianBilinear (skewForm Ω₁ X₂) (skewForm Ω₁ Y₂) *
      pfaffianBilinear (skewForm Ω₂ X₁) (skewForm Ω₂ Y₁)

/-- Open-box persistence of a rank-≤-1 Pfaffian net in slice coordinates
(exact input hypothesis of Theorem K). -/
def PfaffianNetRankLeOneOnBox (T : Tensor3 ℝ 4 4 4) : Prop :=
  ∃ (t₀ : Fin 4 → ℝ) (ε : ℝ), 0 < ε ∧
    ∀ t : Fin 4 → ℝ, (∀ i, |t i - t₀ i| < ε) →
      PfaffianNetRankLeOneAt (Submodule.span ℝ (Set.range T)) (leafMatrix T t)

/-! ### Part 1: Strict division hyperplanes and open neighborhood from Proposition O -/

/-- The determinant of `leafMatrix T x` is continuous in `x : Space`. -/
public theorem continuous_leafMatrix_det (T : Tensor3 ℝ 4 4 4) :
    Continuous (fun x : Space => (leafMatrix T x).det) := by
  apply Continuous.matrix_det
  refine continuous_pi fun i => continuous_pi fun j => ?_
  simp only [leafMatrix, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
  fun_prop

/-- The determinant of `leafMatrix T x` is homogeneous of degree 4. -/
public theorem quarticScaling_leafMatrix_det (T : Tensor3 ℝ 4 4 4) :
    QuarticScaling (fun x : Space => (leafMatrix T x).det) := by
  intro c x
  dsimp only
  have hsmul : leafMatrix T (c • x) = c • leafMatrix T x := by
    simp [leafMatrix, Finset.smul_sum, smul_smul]
  rw [hsmul, Matrix.det_smul, Fintype.card_fin]

/-- **Proposition O → strict positive division hyperplane**:
for `f x = -(leafMatrix T x).det`, a negative-determinant slice `b`, no 4R line,
and finitely many exterior zero rays yield a nonzero linear functional `φ` whose
kernel is a strictly positive division 3-space. -/
public theorem exists_strict_pos_division_hyperplane_of_finite_exterior_zeros
    (T : Tensor3 ℝ 4 4 4)
    (hno : ¬ Has4RLine (fun x => -(leafMatrix T x).det))
    (hplane : NoNonnegativePositiveLine (fun x => -(leafMatrix T x).det))
    (hgeneric : HasGenericTransversalLine (fun x => -(leafMatrix T x).det))
    {b : Space} (hb : (leafMatrix T b).det < 0)
    {S : Finset Space} (hS : CoversExteriorZeroRays (fun x => -(leafMatrix T x).det) b S) :
    ∃ φ : Space →ₗ[ℝ] ℝ, φ ≠ 0 ∧ ∀ x, φ x = 0 → x ≠ 0 → 0 < (leafMatrix T x).det := by
  let f : Space → ℝ := fun x => -(leafMatrix T x).det
  have hf_cont : Continuous f := (continuous_leafMatrix_det T).neg
  have hf_scale : QuarticScaling f := fun c x => by
    have h := quarticScaling_leafMatrix_det T c x
    dsimp only at h
    dsimp only [f]; linarith
  obtain ⟨φ, hφ_ne, hφ_neg⟩ :=
    exists_strict_hyperplane_of_finite_exterior_zeros hf_cont hf_scale hno hplane hgeneric
      (show 0 < f b by dsimp [f]; linarith) hS
  exact ⟨φ, hφ_ne, fun x hx hx0 => by have := hφ_neg x hx hx0; dsimp [f] at this; linarith⟩

/-- Strictly positive division hyperplanes form an open set in `(Space →L[ℝ] ℝ)`. -/
public theorem isOpen_strict_pos_division_hyperplanes (T : Tensor3 ℝ 4 4 4) :
    IsOpen {φ : Space →L[ℝ] ℝ | φ ≠ 0 ∧ ∀ x, φ x = 0 → x ≠ 0 → 0 < (leafMatrix T x).det} := by
  rw [isOpen_iff_mem_nhds]
  intro φ₀ ⟨hφ₀_ne, hφ₀_pos⟩
  let K : Set Space := Metric.sphere (0 : Space) 1 ∩ {x | (leafMatrix T x).det ≤ 0}
  have hK_compact : IsCompact K :=
    (isCompact_sphere (0 : Space) 1).inter_right
      (isClosed_le (continuous_leafMatrix_det T) continuous_const)
  have hK_ev : ∀ᶠ φ in 𝓝 φ₀, ∀ x ∈ K, φ x ≠ 0 := by
    apply hK_compact.eventually_forall_of_forall_eventually
    intro x hx
    have hx0 : x ≠ 0 := by intro h; have := hx.1; simp [h] at this
    have hφx : φ₀ x ≠ 0 := fun hz => not_lt_of_ge hx.2 (hφ₀_pos x hz hx0)
    have heval : Continuous (fun p : (Space →L[ℝ] ℝ) × Space => p.1 p.2) :=
      isBoundedBilinearMap_apply.continuous
    exact (isOpen_ne_fun heval continuous_const).mem_nhds hφx
  have hne_ev : ∀ᶠ φ in 𝓝 φ₀, φ ≠ 0 :=
    (isOpen_ne_fun continuous_id continuous_const).mem_nhds hφ₀_ne
  filter_upwards [hne_ev, hK_ev] with φ hφ_ne hφ_K
  refine ⟨hφ_ne, fun x hx hx0 => ?_⟩
  let y : Space := ‖x‖⁻¹ • x
  have hy_sphere : y ∈ Metric.sphere (0 : Space) 1 := by
    simp [y, norm_smul, norm_ne_zero_iff.mpr hx0]
  have hφy : φ y = 0 := by simp [y, map_smul, hx]
  have hy_pos : 0 < (leafMatrix T y).det := by
    by_contra hle
    exact hφ_K y ⟨hy_sphere, le_of_not_gt hle⟩ hφy
  have hx_eq : x = ‖x‖ • y := by simp [y, smul_smul, norm_ne_zero_iff.mpr hx0]
  have hsc := quarticScaling_leafMatrix_det T ‖x‖ y
  dsimp only at hsc
  rw [hx_eq, hsc]
  exact mul_pos (pow_pos (norm_pos_iff.mpr hx0) 4) hy_pos

/-- **Open neighborhood of strictly positive division hyperplanes from Proposition O**. -/
public theorem exists_open_nhds_strict_pos_division_hyperplanes
    (T : Tensor3 ℝ 4 4 4)
    (hno : ¬ Has4RLine (fun x => -(leafMatrix T x).det))
    (hplane : NoNonnegativePositiveLine (fun x => -(leafMatrix T x).det))
    (hgeneric : HasGenericTransversalLine (fun x => -(leafMatrix T x).det))
    {b : Space} (hb : (leafMatrix T b).det < 0)
    {S : Finset Space} (hS : CoversExteriorZeroRays (fun x => -(leafMatrix T x).det) b S) :
    ∃ (φ₀ : Space →L[ℝ] ℝ) (ε : ℝ), 0 < ε ∧
      ∀ φ : Space →L[ℝ] ℝ, ‖φ - φ₀‖ < ε →
        φ ≠ 0 ∧ ∀ x, φ x = 0 → x ≠ 0 → 0 < (leafMatrix T x).det := by
  obtain ⟨φ, hφ_ne, hφ_pos⟩ :=
    exists_strict_pos_division_hyperplane_of_finite_exterior_zeros T hno hplane hgeneric hb hS
  let φ₀ : Space →L[ℝ] ℝ := φ.toContinuousLinearMap
  have hφ₀_ne : φ₀ ≠ 0 := fun h => hφ_ne (LinearMap.ext fun x =>
    congrArg (fun f : Space →L[ℝ] ℝ => f x) h)
  have hmem : φ₀ ∈ {ψ : Space →L[ℝ] ℝ | ψ ≠ 0 ∧ ∀ x, ψ x = 0 → x ≠ 0 → 0 < (leafMatrix T x).det} :=
    ⟨hφ₀_ne, hφ_pos⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (isOpen_strict_pos_division_hyperplanes T) φ₀ hmem
  exact ⟨φ₀, ε, hε, fun ψ hψ => hball (by simpa [Metric.mem_ball, dist_eq_norm] using hψ)⟩

private theorem exists_normalized_divisionTriple_of_division_hyperplane
    (T : Tensor3 ℝ 4 4 4) (φ : Space →ₗ[ℝ] ℝ) (hφ : φ ≠ 0)
    (hdivH : ∀ x, φ x = 0 → x ≠ 0 → (leafMatrix T x).det ≠ 0)
    (hposH : ∀ x, φ x = 0 → x ≠ 0 → 0 < (leafMatrix T x).det) :
    ∃ (L R : Mat) (M A D : Mat), L.det ≠ 0 ∧ 0 < L.det ∧ R.det ≠ 0 ∧
      IsDivisionTriple M A ∧
      (∀ k : Fin 4, (![1, M, A, D] : Tensor3 ℝ 4 4 4) k = ∑ j, R k j • (L * T j)) := by
  have hex : ∃ i₀ : Fin 4, φ (Pi.single i₀ 1) ≠ 0 := by
    by_contra! hall
    apply hφ; apply LinearMap.ext; intro x
    have hx : x = ∑ i : Fin 4, x i • Pi.single i (1 : ℝ) := by
      ext j; simp [Pi.single_apply]
    rw [hx, map_sum]
    simp [map_smul, hall]
  obtain ⟨i₀, hi₀⟩ := hex
  let c : ℝ := φ (Pi.single i₀ 1)
  let e₃ : Space := Pi.single i₀ 1
  let proj (j : Fin 4) : Space := Pi.single j 1 - (φ (Pi.single j 1) / c) • e₃
  have hproj_ker (j : Fin 4) : φ (proj j) = 0 := by
    simp only [proj, map_sub, map_smul, smul_eq_mul, e₃, c]
    field_simp [hi₀]; ring
  let idx : Fin 3 → Fin 4 := fun k => Fin.succAbove i₀ k
  let R : Mat := Matrix.of fun k j =>
    match k with
    | 0 => proj (idx 0) j
    | 1 => proj (idx 1) j
    | 2 => proj (idx 2) j
    | 3 => e₃ j
  have hR_det : R.det ≠ 0 := by
    fin_cases i₀ <;>
      (rw [Matrix.det_succ_row_zero]
       simp [R, idx, proj, e₃, Fin.succAbove, Fin.sum_univ_succ, Matrix.det_fin_three,
         Matrix.submatrix_apply])
  have hrow_ker (r s t : ℝ) : φ (r • R 0 + s • R 1 + t • R 2) = 0 := by
    have hr0 : R 0 = proj (idx 0) := by ext j; rfl
    have hr1 : R 1 = proj (idx 1) := by ext j; rfl
    have hr2 : R 2 = proj (idx 2) := by ext j; rfl
    simp [hr0, hr1, hr2, map_add, map_smul, hproj_ker]
  have hrow_ne (r s t : ℝ) (hne : r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) :
      r • R 0 + s • R 1 + t • R 2 ≠ 0 := by
    intro h0
    have hv : ![r, s, t, 0] ᵥ* R = 0 := by
      ext j
      have hj := congrFun h0 j
      simpa [Matrix.vecMul, dotProduct, Fin.sum_univ_four, mul_comm] using hj
    have hRt : R.transpose.det ≠ 0 := by simpa using hR_det
    have hv0 : (![r, s, t, 0] : Vec) = 0 :=
      Matrix.mulVec_injective_of_det_ne_zero hRt (by simpa [Matrix.mulVec_transpose] using hv)
    have h0' := congrFun hv0 0; have h1' := congrFun hv0 1; have h2' := congrFun hv0 2
    simp at h0' h1' h2'; rcases hne with h | h | h <;> tauto
  have hR0_pos : 0 < (leafMatrix T (R 0)).det :=
    hposH (R 0) (by simpa using hrow_ker 1 0 0) (by simpa using hrow_ne 1 0 0 (Or.inl one_ne_zero))
  let L : Mat := (leafMatrix T (R 0))⁻¹
  have hL_pos : 0 < L.det := by
    dsimp [L]; rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_pos.mpr hR0_pos
  have hL_det : L.det ≠ 0 := hL_pos.ne'
  let M : Mat := L * leafMatrix T (R 1)
  let A : Mat := L * leafMatrix T (R 2)
  let D : Mat := L * leafMatrix T (R 3)
  refine ⟨L, R, M, A, D, hL_det, hL_pos, hR_det, ?_, ?_⟩
  · intro r s t hne
    have hcomb : r • (1 : Mat) + s • M + t • A = L * leafMatrix T (r • R 0 + s • R 1 + t • R 2) := by
      have h1 : L * leafMatrix T (R 0) = 1 :=
        Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hR0_pos.ne')
      have hlin : leafMatrix T (r • R 0 + s • R 1 + t • R 2) =
          r • leafMatrix T (R 0) + s • leafMatrix T (R 1) + t • leafMatrix T (R 2) := by
        simp [leafMatrix, Finset.smul_sum, Finset.sum_add_distrib, add_smul, smul_smul]
      rw [hlin, Matrix.mul_add, Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_smul, h1]
    rw [hcomb, Matrix.det_mul]
    exact mul_ne_zero hL_det (hdivH _ (hrow_ker r s t) (hrow_ne r s t hne))
  · intro k
    have hsum (x : Space) : L * leafMatrix T x = ∑ j, x j • (L * T j) := by
      simp [leafMatrix, Matrix.mul_sum]
    fin_cases k
    · change (1 : Mat) = ∑ j, R 0 j • (L * T j)
      rw [← hsum (R 0)]
      exact (Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hR0_pos.ne')).symm
    · exact hsum (R 1)
    · exact hsum (R 2)
    · exact hsum (R 3)

/-! ### Part 2: R42 Proposition 4.1 — Indefinite proportionality & 1-parameter shift -/

/-- **Pure real-algebraic proportionality lemma**: if a real symmetric bilinear form `bT`
is indefinite (`bT v₀ v₀ < 0 < bT v₁ v₁`) and another symmetric bilinear form `bS` vanishes
on the entire real zero cone `{v | bT v v = 0}`, then `bS v v = c₀ * bT v v` everywhere. -/
public theorem quadForm_proportional_of_indefinite_zero_vanish
    {E : Type*} [AddCommGroup E] [Module ℝ E]
    (bT bS : E → E → ℝ)
    (hTsym : ∀ x y, bT x y = bT y x) (hSsym : ∀ x y, bS x y = bS y x)
    (hTlin : ∀ t x y z, bT (t • x + y) z = t * bT x z + bT y z)
    (hSlin : ∀ t x y z, bS (t • x + y) z = t * bS x z + bS y z)
    (v₀ v₁ : E) (hv₀ : bT v₀ v₀ < 0) (hv₁ : 0 < bT v₁ v₁)
    (hvan : ∀ v, bT v v = 0 → bS v v = 0) :
    ∃ c₀ : ℝ, ∀ v, bS v v = c₀ * bT v v := by
  have hT_exp (t : ℝ) (x y : E) :
      bT (t • x + y) (t • x + y) = t ^ 2 * bT x x + 2 * t * bT x y + bT y y := by
    rw [hTlin, hTsym x (t • x + y), hTlin, hTsym y (t • x + y), hTlin, hTsym y x]; ring
  have hS_exp (t : ℝ) (x y : E) :
      bS (t • x + y) (t • x + y) = t ^ 2 * bS x x + 2 * t * bS x y + bS y y := by
    rw [hSlin, hSsym x (t • x + y), hSlin, hSsym y (t • x + y), hSlin, hSsym y x]; ring
  let c₀ : ℝ := bS v₀ v₀ / bT v₀ v₀
  let bR : E → E → ℝ := fun x y => bS x y - c₀ * bT x y
  have hR_exp (t : ℝ) (x y : E) :
      bR (t • x + y) (t • x + y) = t ^ 2 * bR x x + 2 * t * bR x y + bR y y := by
    dsimp [bR]; rw [hS_exp, hT_exp]; ring
  have hRv₀ : bR v₀ v₀ = 0 := by dsimp [bR, c₀]; field_simp [hv₀.ne]; ring
  have hRvan (v : E) (h : bT v v = 0) : bR v v = 0 := by dsimp [bR]; rw [h, hvan v h]; ring
  have hR_pos (w : E) (hw : 0 < bT w w) : bR w w = 0 := by
    let a := bT v₀ v₀; let b := bT v₀ w; let d := bT w w
    have hdisc : 0 < b ^ 2 - a * d := by nlinarith [sq_nonneg b]
    let s := Real.sqrt (b ^ 2 - a * d)
    have hs_pos : 0 < s := Real.sqrt_pos.mpr hdisc
    have hs_sq : s ^ 2 = b ^ 2 - a * d := Real.sq_sqrt hdisc.le
    let t₁ := (-b + s) / a; let t₂ := (-b - s) / a
    have ht1 : bT (t₁ • v₀ + w) (t₁ • v₀ + w) = 0 := by
      rw [hT_exp]; dsimp [t₁, a, b, d]; field_simp [hv₀.ne]; linear_combination hs_sq
    have ht2 : bT (t₂ • v₀ + w) (t₂ • v₀ + w) = 0 := by
      rw [hT_exp]; dsimp [t₂, a, b, d]; field_simp [hv₀.ne]; linear_combination hs_sq
    have hr1 : 2 * t₁ * bR v₀ w + bR w w = 0 := by
      have := hRvan _ ht1; rw [hR_exp, hRv₀, mul_zero, zero_add] at this; exact this
    have hr2 : 2 * t₂ * bR v₀ w + bR w w = 0 := by
      have := hRvan _ ht2; rw [hR_exp, hRv₀, mul_zero, zero_add] at this; exact this
    have htne : t₁ - t₂ ≠ 0 := by
      have : t₁ - t₂ = 2 * s / a := by dsimp [t₁, t₂]; ring
      rw [this]; exact div_ne_zero (by linarith) hv₀.ne
    have hcross : bR v₀ w = 0 :=
      (mul_eq_zero.mp (by linear_combination (hr1 - hr2) / 2 : (t₁ - t₂) * bR v₀ w = 0)).resolve_left htne
    rw [hcross, mul_zero, zero_add] at hr1; exact hr1
  refine ⟨c₀, fun u => ?_⟩
  let B := |bT u u| + 2 * |bT u v₁| + 1
  have hB_pos : 0 < B := by positivity
  let ε := min (1 / 2) (bT v₁ v₁ / (2 * B))
  have hε_pos : 0 < ε := lt_min (by norm_num) (div_pos hv₁ (by positivity))
  have hpos_s (s : ℝ) (hs : |s| ≤ ε) : 0 < bT (s • u + v₁) (s • u + v₁) := by
    rw [hT_exp]
    have hs1 : |s| ≤ 1 := hs.trans ((min_le_left _ _).trans (by norm_num))
    have hsq : s ^ 2 * |bT u u| ≤ |s| * |bT u u| := by
      have : s ^ 2 ≤ |s| := by rw [← sq_abs]; nlinarith [abs_nonneg s]
      exact mul_le_mul_of_nonneg_right this (abs_nonneg _)
    have h1 : |s ^ 2 * bT u u + 2 * s * bT u v₁| ≤ |s| * B := by
      calc |s ^ 2 * bT u u + 2 * s * bT u v₁|
          ≤ |s ^ 2 * bT u u| + |2 * s * bT u v₁| := abs_add_le _ _
        _ = s ^ 2 * |bT u u| + 2 * |s| * |bT u v₁| := by
          rw [abs_mul, abs_mul, abs_mul, abs_pow, sq_abs, abs_of_pos (two_pos (α := ℝ))]
        _ ≤ |s| * |bT u u| + 2 * |s| * |bT u v₁| := by linarith
        _ ≤ |s| * B := by dsimp [B]; nlinarith [abs_nonneg s]
    have h2 : |s| * B ≤ bT v₁ v₁ / 2 := by
      have hle := min_le_right (1 / 2) (bT v₁ v₁ / (2 * B))
      have hmul := mul_le_mul_of_nonneg_right hle hB_pos.le
      field_simp [hB_pos.ne'] at hmul; nlinarith
    linarith [neg_abs_le (s ^ 2 * bT u u + 2 * s * bT u v₁)]
  have h0 : bR v₁ v₁ = 0 := hR_pos v₁ hv₁
  have hp : bR (ε • u + v₁) (ε • u + v₁) = 0 := hR_pos _ (hpos_s ε (by rw [abs_of_pos hε_pos]))
  have hm : bR ((-ε) • u + v₁) ((-ε) • u + v₁) = 0 :=
    hR_pos _ (hpos_s (-ε) (by rw [abs_neg, abs_of_pos hε_pos]))
  rw [hR_exp, h0, add_zero] at hp hm
  have hRu : bR u u = 0 :=
    (mul_eq_zero.mp (by linear_combination (hp + hm) / 2 : ε ^ 2 * bR u u = 0)).resolve_left
      (pow_ne_zero 2 hε_pos.ne')
  dsimp [bR] at hRu; linarith

/-- **1-parameter shift proportionality corollary (R42 Prop. 4.1)**:
if `Q_A ≠ 0`, `B_AD = c₀ • Q_A`, and on a nonempty open interval around `0` we have
`B_AD + s Q_D = c(s) (Q_A + 2 s B_AD + s² Q_D)`, then `Q_D` is a scalar multiple of `Q_A`. -/
public theorem quadForm_shift_proportional_imp_QD_proportional
    {α : Type*} (Q_A B_AD Q_D : α → ℝ)
    (hQA_ne : ∃ v₀, Q_A v₀ ≠ 0)
    (c₀ : ℝ) (hB : ∀ v, B_AD v = c₀ * Q_A v)
    (ε : ℝ) (hε : 0 < ε)
    (hshift : ∀ s : ℝ, |s| < ε → ∃ c_s : ℝ,
      ∀ v, B_AD v + s * Q_D v = c_s * (Q_A v + 2 * s * B_AD v + s ^ 2 * Q_D v)) :
    ∃ d₀ : ℝ, ∀ v, Q_D v = d₀ * Q_A v := by
  let s : ℝ := min (ε / 2) (1 / (2 * (|c₀| + 1)))
  have hs_pos : 0 < s := lt_min (by linarith) (by positivity)
  have hs_lt : |s| < ε := by
    rw [abs_of_pos hs_pos]; exact lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have hsc₀ : 1 + s * c₀ ≠ 0 := by
    have hle : s * |c₀| ≤ 1 / 2 := by
      have h1 : s ≤ 1 / (2 * (|c₀| + 1)) := min_le_right _ _
      have h2 : s * (|c₀| + 1) ≤ 1 / 2 := by
        have := mul_le_mul_of_nonneg_right h1 (show 0 ≤ |c₀| + 1 by positivity)
        field_simp [show (|c₀| + 1 : ℝ) ≠ 0 by positivity] at this ⊢; linarith
      nlinarith
    have habs : |s * c₀| ≤ 1 / 2 := by rw [abs_mul, abs_of_pos hs_pos]; exact hle
    linarith [neg_abs_le (s * c₀)]
  obtain ⟨c_s, hc_s⟩ := hshift s hs_lt
  have hrel (v : α) : (c₀ - c_s * (1 + 2 * s * c₀)) * Q_A v + s * (1 - s * c_s) * Q_D v = 0 := by
    have hv := hc_s v; rw [hB v] at hv; linear_combination hv
  have hdenom : s * (1 - s * c_s) ≠ 0 := by
    intro h0
    have h1 : s * c_s = 1 := by
      have := (mul_eq_zero.mp h0).resolve_left hs_pos.ne'; linarith
    obtain ⟨v₀, hv₀⟩ := hQA_ne
    have hrel0 := hrel v₀
    rw [h0, zero_mul, add_zero] at hrel0
    have hcoeff : s * (c₀ - c_s * (1 + 2 * s * c₀)) = -(1 + s * c₀) := by
      linear_combination -(1 + 2 * s * c₀) * h1
    have hkill : (-(1 + s * c₀)) * Q_A v₀ = 0 := by
      have := congrArg (s * ·) hrel0
      rw [← mul_assoc, hcoeff, mul_zero] at this; exact this
    exact mul_ne_zero (neg_ne_zero.mpr hsc₀) hv₀ hkill
  refine ⟨-(c₀ - c_s * (1 + 2 * s * c₀)) / (s * (1 - s * c_s)), fun v => ?_⟩
  rw [div_mul_eq_mul_div, eq_div_iff hdenom]
  linear_combination hrel v

private def bQ (A D : Mat) (x y : Vec) : ℝ :=
  (pfaffianBilinear (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) A)
     (skewForm (quadricOmega (y 0) (y 1) (y 2) (y 3)) D) +
   pfaffianBilinear (skewForm (quadricOmega (y 0) (y 1) (y 2) (y 3)) A)
     (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) D)) / 2

private theorem bQ_lin (A D : Mat) (t : ℝ) (x y z : Vec) :
    bQ A D (t • x + y) z = t * bQ A D x z + bQ A D y z := by
  have hsk (B : Mat) :
      skewForm (quadricOmega ((t • x + y) 0) ((t • x + y) 1) ((t • x + y) 2) ((t • x + y) 3)) B =
        t • skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) B +
          skewForm (quadricOmega (y 0) (y 1) (y 2) (y 3)) B := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [skewForm, quadricOmega, Matrix.mul_apply, Matrix.vecMul, dotProduct,
        Fin.sum_univ_four] <;> ring
  simp only [bQ, hsk A, hsk D, pfaffianBilinear, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  ring

private theorem bQ_diag_self (A : Mat) (x : Vec) :
    bQ A A x x = pfaffian (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) A) := by
  simp [bQ, pfaffianBilinear, pfaffian]; ring

private theorem bQ_diag_cross (A D : Mat) (x : Vec) :
    bQ A D x x = pfaffianBilinear (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) A)
      (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) D) := by
  simp [bQ]

private theorem isDivisionTriple_open (M₀ A₀ : Mat) (hdiv : IsDivisionTriple M₀ A₀) :
    ∀ᶠ p : Mat × Mat in 𝓝 (M₀, A₀), IsDivisionTriple p.1 p.2 := by
  have hcomp : IsCompact (Metric.sphere (0 : Fin 3 → ℝ) 1) := isCompact_sphere 0 1
  have hev : ∀ᶠ p : Mat × Mat in 𝓝 (M₀, A₀),
      ∀ c ∈ Metric.sphere (0 : Fin 3 → ℝ) 1,
        (c 0 • (1 : Mat) + c 1 • p.1 + c 2 • p.2).det ≠ 0 := by
    apply hcomp.eventually_forall_of_forall_eventually
    intro c hc
    have hc_ne : c 0 ≠ 0 ∨ c 1 ≠ 0 ∨ c 2 ≠ 0 := by
      by_contra! hz
      have h0 : c = 0 := by ext i; fin_cases i <;> tauto
      simp [h0] at hc
    have hcont : Continuous (fun q : (Mat × Mat) × (Fin 3 → ℝ) =>
        (q.2 0 • (1 : Mat) + q.2 1 • q.1.1 + q.2 2 • q.1.2).det) :=
      Continuous.matrix_det (by
        refine continuous_pi fun i => continuous_pi fun j => ?_
        simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; fun_prop)
    exact (isOpen_ne_fun hcont continuous_const).mem_nhds (hdiv (c 0) (c 1) (c 2) hc_ne)
  filter_upwards [hev] with p hp r s t hne
  let c : Fin 3 → ℝ := ![r, s, t]
  have hc0 : c ≠ 0 := by
    intro h
    have h0 := congrFun h 0; have h1 := congrFun h 1; have h2 := congrFun h 2
    simp [c] at h0 h1 h2; rcases hne with h' | h' | h' <;> tauto
  let u : Fin 3 → ℝ := ‖c‖⁻¹ • c
  have hu : u ∈ Metric.sphere (0 : Fin 3 → ℝ) 1 := by
    simp [u, norm_smul, norm_ne_zero_iff.mpr hc0]
  have hsc : r • (1 : Mat) + s • p.1 + t • p.2 =
      ‖c‖ • (u 0 • (1 : Mat) + u 1 • p.1 + u 2 • p.2) := by
    have he (i : Fin 3) : ‖c‖ * u i = c i := by
      simp [u, ← mul_assoc, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hc0)]
    simp only [smul_add, smul_smul, he 0, he 1, he 2, c, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  rw [hsc, Matrix.det_smul, Fintype.card_fin]
  exact mul_ne_zero (pow_ne_zero 4 (norm_ne_zero_iff.mpr hc0)) (hp u hu)

private theorem skewForm_linearComb (Ω M A D : Mat) (hΩM : Ω * M = M.transpose * Ω)
    (r s x y : ℝ) :
    skewForm Ω (r • (1 : Mat) + s • M + x • A + y • D) =
      x • skewForm Ω A + y • skewForm Ω D := by
  ext i j
  have hMij := congrFun (congrFun hΩM i) j
  simp only [skewForm, Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add,
    Matrix.transpose_smul, Matrix.add_mul, Matrix.smul_mul, Matrix.transpose_one,
    Matrix.mul_one, Matrix.one_mul, Matrix.add_apply, Matrix.sub_apply,
    Matrix.smul_apply, smul_eq_mul]
  linear_combination s * hMij

/-- **R42 Proposition 4.1 (Indefinite Pfaffian → rank-≤-1 Pfaffian net at `M`)**:
for a simple division triple `⟨1, M, A⟩` inside `⟨1, M, A, D⟩`, if `Q_A` takes a positive
value and `¬ HasRankLe ![1, M, A, D] 8`, then `B_{A,D} = c₀ Q_A`, `Q_D = d₀ Q_A`, and
`PfaffianNetRankLeOneAt (span {1, M, A, D}) M`. -/
public theorem indefinite_pfaffian_no_simple_root_imp_net_rank_le_one
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat) (hdiv : IsDivisionTriple (spectralBlocks a b c d) A)
    (X₁ Y₁ Z₁ T₁ : ℝ)
    (hpos : 0 < pfaffian (skewForm (quadricOmega X₁ Y₁ Z₁ T₁) A))
    (hnot8 : ¬ HasRankLe (fun i : Fin 4 => ![1, spectralBlocks a b c d, A, D] i) 8) :
    (∃ c₀ d₀ : ℝ, ∀ X Y Z T : ℝ,
      pfaffianBilinear (skewForm (quadricOmega X Y Z T) A) (skewForm (quadricOmega X Y Z T) D) =
        c₀ * pfaffian (skewForm (quadricOmega X Y Z T) A) ∧
      pfaffian (skewForm (quadricOmega X Y Z T) D) =
        d₀ * pfaffian (skewForm (quadricOmega X Y Z T) A)) ∧
    PfaffianNetRankLeOneAt
      (Submodule.span ℝ (Set.range (fun i : Fin 4 => ![1, spectralBlocks a b c d, A, D] i)))
      (spectralBlocks a b c d) := by
  let M := spectralBlocks a b c d
  have hdiv_ev : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), IsDivisionTriple M (A + s • D) :=
    ((Continuous.continuousAt (by fun_prop : Continuous fun s : ℝ => (M, A + s • D))).tendsto.mono_right
      (by simp)).eventually (isDivisionTriple_open M A hdiv)
  have hpos_ev : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ),
      0 < pfaffian (skewForm (quadricOmega X₁ Y₁ Z₁ T₁) (A + s • D)) := by
    have hcont : Continuous (fun s : ℝ =>
        pfaffian (skewForm (quadricOmega X₁ Y₁ Z₁ T₁) (A + s • D))) := by
      simp only [pfaffian, skewForm, Matrix.sub_apply, Matrix.mul_apply, Matrix.transpose_apply,
        Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_four]
      fun_prop
    exact (isOpen_lt continuous_const hcont).mem_nhds (by simpa using hpos)
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.mp (hdiv_ev.and hpos_ev)
  have hprop_s (s : ℝ) (hs : |s| < ε) :
      ∃ c_s : ℝ, ∀ v : Vec,
        pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) (A + s • D))
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) =
        c_s * pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) (A + s • D)) := by
    obtain ⟨hdiv_s, hpos_s⟩ := hball (y := s) (by simpa [Real.dist_eq] using hs)
    have hneg_s : pfaffian (skewForm (quadricOmega 1 0 0 0) (A + s • D)) < 0 := by
      rw [pfaffianQuadric_block_form]; simp
      exact (division_crossBlocks_det_neg a b c d hb hd _ hdiv_s).1
    have hvan (v : Vec) (h0 : bQ (A + s • D) (A + s • D) v v = 0) :
        bQ (A + s • D) D v v = 0 := by
      by_contra hB
      have hpf0 : pfaffian4 (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) (A + s • D)) = 0 := by
        rw [bQ_diag_self] at h0; exact h0
      have hB' : pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) (A + s • D))
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) ≠ 0 := by
        rwa [bQ_diag_cross] at hB
      have hr8 := triple_transfer_hasRankLe_eight a b c d hb hd hne (A + s • D) D hdiv_s
        (v 0) (v 1) (v 2) (v 3) hpf0 hB'
      apply hnot8
      let R : Mat := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, -s; 0, 0, 0, 1]
      convert hasRankLe_slice_map R hr8 using 1
      ext k i j; fin_cases k <;> simp [Fin.sum_univ_four, R]
    obtain ⟨c_s, hc_s⟩ := quadForm_proportional_of_indefinite_zero_vanish
      (bQ (A + s • D) (A + s • D)) (bQ (A + s • D) D)
      (fun x y => by simp [bQ]; ring) (fun x y => by simp [bQ]; ring)
      (bQ_lin _ _) (bQ_lin _ _) ![1, 0, 0, 0] ![X₁, Y₁, Z₁, T₁]
      (by rw [bQ_diag_self]; simpa using hneg_s)
      (by rw [bQ_diag_self]; simpa using hpos_s) hvan
    exact ⟨c_s, fun v => by have := hc_s v; rwa [bQ_diag_cross, bQ_diag_self] at this⟩
  obtain ⟨c₀, hc₀⟩ := hprop_s 0 (by simpa using hε)
  have hc₀' (v : Vec) :
      pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
        (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) =
      c₀ * pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A) := by
    simpa using hc₀ v
  have hshift (s : ℝ) (hs : |s| < ε) :
      ∃ c_s : ℝ, ∀ v : Vec,
        pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) +
        s * pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) =
        c_s * (pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A) +
          2 * s * pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
            (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) +
          s ^ 2 * pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D)) := by
    obtain ⟨c_s, hc_s⟩ := hprop_s s hs
    refine ⟨c_s, fun v => ?_⟩
    have hv := hc_s v
    have hsk : skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) (A + s • D) =
        skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A +
          s • skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D := by
      simp [skewForm, Matrix.mul_add, Matrix.add_mul]; module
    rw [hsk] at hv
    have hlhs : pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A +
          s • skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D)
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) =
        pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) +
        s * pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) := by
      simp [pfaffianBilinear, pfaffian]; ring
    have hrhs : pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A +
          s • skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) =
        pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A) +
        2 * s * pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) +
        s ^ 2 * pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) := by
      simp [pfaffianBilinear, pfaffian]; ring
    rw [hlhs, hrhs] at hv; exact hv
  obtain ⟨d₀, hd₀⟩ := quadForm_shift_proportional_imp_QD_proportional
    (fun v : Vec => pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A))
    (fun v : Vec => pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
      (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D))
    (fun v : Vec => pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D))
    ⟨![X₁, Y₁, Z₁, T₁], by simpa using hpos.ne'⟩ c₀ hc₀' ε hε hshift
  refine ⟨⟨c₀, d₀, fun X Y Z T => ⟨hc₀' ![X, Y, Z, T], hd₀ ![X, Y, Z, T]⟩⟩, ?_⟩
  intro Ω₁ Ω₂ hΩ₁ hM₁ hΩ₂ hM₂ X₁' Y₁' X₂' Y₂' hX₁ hY₁ hX₂ hY₂
  have hmem (X : Mat) (hX : X ∈ Submodule.span ℝ (Set.range (fun i : Fin 4 => ![1, M, A, D] i))) :
      ∃ r s x y : ℝ, X = r • (1 : Mat) + s • M + x • A + y • D := by
    rw [Submodule.mem_span_range_iff_exists_fun] at hX
    obtain ⟨f, rfl⟩ := hX
    exact ⟨f 0, f 1, f 2, f 3, by simp [Fin.sum_univ_four]⟩
  obtain ⟨r₁, s₁, x₁, y₁, rfl⟩ := hmem X₁' hX₁
  obtain ⟨r₂, s₂, x₂, y₂, rfl⟩ := hmem Y₁' hY₁
  obtain ⟨r₃, s₃, x₃, y₃, rfl⟩ := hmem X₂' hX₂
  obtain ⟨r₄, s₄, x₄, y₄, rfl⟩ := hmem Y₂' hY₂
  have hfact (Ω : Mat) (hΩ : Ω.IsSymm) (hΩM : Ω * M = M.transpose * Ω)
      (r s x y r' s' x' y' : ℝ) :
      pfaffianBilinear (skewForm Ω (r • 1 + s • M + x • A + y • D))
        (skewForm Ω (r' • 1 + s' • M + x' • A + y' • D)) =
      (x * x' + c₀ * (x * y' + y * x') + d₀ * (y * y')) * pfaffian (skewForm Ω A) := by
    rw [skewForm_linearComb Ω M A D hΩM, skewForm_linearComb Ω M A D hΩM]
    have hΩq : Ω = quadricOmega (Ω 0 0) (Ω 0 1) (Ω 2 2) (Ω 2 3) :=
      spectral_symmetrizer_eq_quadricOmega a b c d hb hd hne Ω hΩ hΩM
    have hbil : pfaffianBilinear (x • skewForm Ω A + y • skewForm Ω D)
        (x' • skewForm Ω A + y' • skewForm Ω D) =
        x * x' * pfaffian (skewForm Ω A) +
        (x * y' + y * x') * pfaffianBilinear (skewForm Ω A) (skewForm Ω D) +
        y * y' * pfaffian (skewForm Ω D) := by
      simp [pfaffianBilinear, pfaffian]; ring
    have hc0 := hc₀' ![Ω 0 0, Ω 0 1, Ω 2 2, Ω 2 3]
    have hd0 := hd₀ ![Ω 0 0, Ω 0 1, Ω 2 2, Ω 2 3]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] at hc0 hd0
    rw [hbil, hΩq, hc0, hd0]; ring
  rw [hfact Ω₁ hΩ₁ hM₁, hfact Ω₂ hΩ₂ hM₂, hfact Ω₁ hΩ₁ hM₁, hfact Ω₂ hΩ₂ hM₂]; ring

/-! ### Part 3: Pfaffian congruence, Hankel continuity, and R42 Prop. 4.1 full dichotomy -/

private def conjLinear (P : Mat) : Mat →ₗ[ℝ] Mat where
  toFun X := P⁻¹ * X * P
  map_add' X Y := by simp [Matrix.mul_add, Matrix.add_mul]
  map_smul' r X := by simp

private def wedgeMat (P : Mat) (a b : Fin 4) : Mat :=
  fun i j => P a i * P b j - P b i * P a j

private theorem pfaffian_congruence_general (P S : Mat) (hS : S.transpose = -S) :
    pfaffian (P.transpose * S * P) = P.det * pfaffian S := by
  have hs (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
  have hd (i : Fin 4) : S i i = 0 := by linarith [hs i i]
  have hdec : P.transpose * S * P =
      S 0 1 • wedgeMat P 0 1 + S 0 2 • wedgeMat P 0 2 + S 0 3 • wedgeMat P 0 3 +
      S 1 2 • wedgeMat P 1 2 + S 1 3 • wedgeMat P 1 3 + S 2 3 • wedgeMat P 2 3 := by
    ext i j
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_four,
      Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, wedgeMat,
      hd 0, hd 1, hd 2, hd 3, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3]
    ring
  have hsum6 (c0 c1 c2 c3 c4 c5 : ℝ) (W0 W1 W2 W3 W4 W5 : Mat) :
      pfaffian (c0 • W0 + c1 • W1 + c2 • W2 + c3 • W3 + c4 • W4 + c5 • W5) =
        c0^2 * pfaffian W0 + c1^2 * pfaffian W1 + c2^2 * pfaffian W2 +
        c3^2 * pfaffian W3 + c4^2 * pfaffian W4 + c5^2 * pfaffian W5 +
        2 * (c0 * c1 * pfaffianBilinear W0 W1 + c0 * c2 * pfaffianBilinear W0 W2 +
             c0 * c3 * pfaffianBilinear W0 W3 + c0 * c4 * pfaffianBilinear W0 W4 +
             c0 * c5 * pfaffianBilinear W0 W5 + c1 * c2 * pfaffianBilinear W1 W2 +
             c1 * c3 * pfaffianBilinear W1 W3 + c1 * c4 * pfaffianBilinear W1 W4 +
             c1 * c5 * pfaffianBilinear W1 W5 + c2 * c3 * pfaffianBilinear W2 W3 +
             c2 * c4 * pfaffianBilinear W2 W4 + c2 * c5 * pfaffianBilinear W2 W5 +
             c3 * c4 * pfaffianBilinear W3 W4 + c3 * c5 * pfaffianBilinear W3 W5 +
             c4 * c5 * pfaffianBilinear W4 W5) := by
    simp only [pfaffian, pfaffianBilinear, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring
  have hw0 (a b : Fin 4) : pfaffian (wedgeMat P a b) = 0 := by simp [pfaffian, wedgeMat]; ring
  have hbz (a b c d : Fin 4) (h : a = c ∨ a = d ∨ b = c ∨ b = d) :
      pfaffianBilinear (wedgeMat P a b) (wedgeMat P c d) = 0 := by
    rcases h with rfl | rfl | rfl | rfl <;> simp [pfaffianBilinear, wedgeMat] <;> ring
  have hb05 : 2 * pfaffianBilinear (wedgeMat P 0 1) (wedgeMat P 2 3) = P.det := by
    rw [Matrix.det_succ_row_zero]
    simp [pfaffianBilinear, wedgeMat, Fin.sum_univ_succ, Matrix.det_fin_three,
      Matrix.submatrix_apply, Fin.succAbove]; ring
  have hb14 : 2 * pfaffianBilinear (wedgeMat P 0 2) (wedgeMat P 1 3) = -P.det := by
    rw [Matrix.det_succ_row_zero]
    simp [pfaffianBilinear, wedgeMat, Fin.sum_univ_succ, Matrix.det_fin_three,
      Matrix.submatrix_apply, Fin.succAbove]; ring
  have hb23 : 2 * pfaffianBilinear (wedgeMat P 0 3) (wedgeMat P 1 2) = P.det := by
    rw [Matrix.det_succ_row_zero]
    simp [pfaffianBilinear, wedgeMat, Fin.sum_univ_succ, Matrix.det_fin_three,
      Matrix.submatrix_apply, Fin.succAbove]; ring
  rw [hdec, hsum6]
  simp only [hw0, hbz 0 1 0 2 (by decide), hbz 0 1 0 3 (by decide), hbz 0 1 1 2 (by decide),
    hbz 0 1 1 3 (by decide), hbz 0 2 0 3 (by decide), hbz 0 2 1 2 (by decide),
    hbz 0 2 2 3 (by decide), hbz 0 3 1 3 (by decide), hbz 0 3 2 3 (by decide),
    hbz 1 2 1 3 (by decide), hbz 1 2 2 3 (by decide), hbz 1 3 2 3 (by decide)]
  unfold pfaffian
  linear_combination S 0 1 * S 2 3 * hb05 + S 0 2 * S 1 3 * hb14 + S 0 3 * S 1 2 * hb23

private theorem pfaffianBilinear_congruence_general (P S₁ S₂ : Mat)
    (h₁ : S₁.transpose = -S₁) (h₂ : S₂.transpose = -S₂) :
    pfaffianBilinear (P.transpose * S₁ * P) (P.transpose * S₂ * P) =
      P.det * pfaffianBilinear S₁ S₂ := by
  have hpol (A B : Mat) : 2 * pfaffianBilinear A B = pfaffian (A + B) - pfaffian A - pfaffian B := by
    simp [pfaffianBilinear, pfaffian]; ring
  have hadd : P.transpose * (S₁ + S₂) * P = P.transpose * S₁ * P + P.transpose * S₂ * P := by
    simp [Matrix.mul_add, Matrix.add_mul]
  have hsum : (S₁ + S₂).transpose = -(S₁ + S₂) := by simp [Matrix.transpose_add, h₁, h₂]; abel
  have h := pfaffian_congruence_general P (S₁ + S₂) hsum
  rw [hadd] at h
  linear_combination (hpol (P.transpose * S₁ * P) (P.transpose * S₂ * P) - P.det * hpol S₁ S₂ + h -
    pfaffian_congruence_general P S₁ h₁ - pfaffian_congruence_general P S₂ h₂) / 2

private theorem pfaffianNetRankLeOneAt_conj {V : Submodule ℝ Mat} {M P : Mat} (hP : P.det ≠ 0)
    (hnet : PfaffianNetRankLeOneAt (V.map (conjLinear P)) (P⁻¹ * M * P)) :
    PfaffianNetRankLeOneAt V M := by
  intro Ω₁ Ω₂ hΩ₁ hM₁ hΩ₂ hM₂ X₁ Y₁ X₂ Y₂ hX₁ hY₁ hX₂ hY₂
  have hPinv : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
  have hΩ_tr (Ω : Mat) (hΩ : Ω.IsSymm) (hM : Ω * M = M.transpose * Ω) :
      (P.transpose * Ω * P).IsSymm ∧
      (P.transpose * Ω * P) * (P⁻¹ * M * P) = (P⁻¹ * M * P).transpose * (P.transpose * Ω * P) := by
    refine ⟨by change (P.transpose * Ω * P).transpose = _; simp [Matrix.transpose_mul, hΩ.eq, Matrix.mul_assoc], ?_⟩
    simp only [Matrix.transpose_mul, Matrix.mul_assoc]
    rw [← Matrix.mul_assoc P P⁻¹, hPinv, Matrix.one_mul, ← Matrix.mul_assoc Ω M, hM,
      Matrix.mul_assoc, ← Matrix.mul_assoc (P⁻¹)ᵀ Pᵀ, ← Matrix.transpose_mul, hPinv,
      Matrix.transpose_one, Matrix.one_mul]
  have hsk (Ω X : Mat) :
      skewForm (P.transpose * Ω * P) (P⁻¹ * X * P) = P.transpose * skewForm Ω X * P := by
    simp only [skewForm, Matrix.mul_sub, Matrix.sub_mul, Matrix.transpose_mul, Matrix.mul_assoc]
    congr 1
    · rw [← Matrix.mul_assoc P P⁻¹, hPinv, Matrix.one_mul]
    · rw [← Matrix.mul_assoc (P⁻¹)ᵀ Pᵀ, ← Matrix.transpose_mul, hPinv, Matrix.transpose_one, Matrix.one_mul]
  have h1 := hΩ_tr Ω₁ hΩ₁ hM₁; have h2 := hΩ_tr Ω₂ hΩ₂ hM₂
  have hbase := hnet _ _ h1.1 h1.2 h2.1 h2.2 _ _ _ _
    ⟨X₁, hX₁, rfl⟩ ⟨Y₁, hY₁, rfl⟩ ⟨X₂, hX₂, rfl⟩ ⟨Y₂, hY₂, rfl⟩
  change pfaffianBilinear (skewForm _ (P⁻¹ * X₁ * P)) (skewForm _ (P⁻¹ * Y₁ * P)) *
    pfaffianBilinear (skewForm _ (P⁻¹ * X₂ * P)) (skewForm _ (P⁻¹ * Y₂ * P)) =
    pfaffianBilinear (skewForm _ (P⁻¹ * X₂ * P)) (skewForm _ (P⁻¹ * Y₂ * P)) *
    pfaffianBilinear (skewForm _ (P⁻¹ * X₁ * P)) (skewForm _ (P⁻¹ * Y₁ * P)) at hbase
  simp_rw [hsk] at hbase
  rw [pfaffianBilinear_congruence_general P _ _ (skewForm_transpose Ω₁ X₁ hΩ₁.eq) (skewForm_transpose Ω₁ Y₁ hΩ₁.eq),
    pfaffianBilinear_congruence_general P _ _ (skewForm_transpose Ω₂ X₂ hΩ₂.eq) (skewForm_transpose Ω₂ Y₂ hΩ₂.eq),
    pfaffianBilinear_congruence_general P _ _ (skewForm_transpose Ω₁ X₂ hΩ₁.eq) (skewForm_transpose Ω₁ Y₂ hΩ₁.eq),
    pfaffianBilinear_congruence_general P _ _ (skewForm_transpose Ω₂ X₁ hΩ₂.eq) (skewForm_transpose Ω₂ Y₁ hΩ₂.eq)] at hbase
  have hmul : (P.det * P.det) * (pfaffianBilinear (skewForm Ω₁ X₁) (skewForm Ω₁ Y₁) *
        pfaffianBilinear (skewForm Ω₂ X₂) (skewForm Ω₂ Y₂) -
      pfaffianBilinear (skewForm Ω₁ X₂) (skewForm Ω₁ Y₂) *
        pfaffianBilinear (skewForm Ω₂ X₁) (skewForm Ω₂ Y₁)) = 0 := by linear_combination hbase
  exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left (mul_ne_zero hP hP))

private def charpolyDisc (M : Mat) : ℝ :=
  quarticDisc (charpolyCoeffs M 0) (charpolyCoeffs M 1) (charpolyCoeffs M 2) (charpolyCoeffs M 3)

private theorem charpoly_eval_eq_det (M : Mat) (r : ℝ) :
    M.charpoly.eval r = (r • (1 : Mat) - M).det := by
  rw [Matrix.eval_charpoly]
  congr 1; ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h]

private theorem continuous_charpolyCoeffs (k : Fin 4) :
    Continuous (fun M : Mat => charpolyCoeffs M k) := by
  have hev (r : ℝ) : Continuous (fun M : Mat => M.charpoly.eval r) := by
    simp_rw [charpoly_eval_eq_det]
    exact Continuous.matrix_det (by
      refine continuous_pi fun i => continuous_pi fun j => ?_
      simp only [Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]; fun_prop)
  have hexp (M : Mat) (r : ℝ) :
      M.charpoly.eval r = r ^ 4 + charpolyCoeffs M 3 * r ^ 3 + charpolyCoeffs M 2 * r ^ 2 +
        charpolyCoeffs M 1 * r + charpolyCoeffs M 0 := by
    have hdeg : M.charpoly.natDegree = 4 := by simp
    have hlc : M.charpoly.coeff 4 = 1 := by
      have := (Matrix.charpoly_monic M).coeff_natDegree; rwa [hdeg] at this
    rw [Polynomial.eval_eq_sum_range' (n := 5) (by omega)]
    simp [Finset.sum_range_succ, charpolyCoeffs, hlc]; ring
  fin_cases k
  · change Continuous (fun M : Mat => charpolyCoeffs M 0)
    have h0 : (fun M : Mat => charpolyCoeffs M 0) = fun M => M.charpoly.eval 0 := by
      funext M; linarith [hexp M 0]
    rw [h0]; exact hev 0
  · change Continuous (fun M : Mat => charpolyCoeffs M 1)
    have h1 : (fun M : Mat => charpolyCoeffs M 1) = fun M =>
        (8 * (M.charpoly.eval 1 - M.charpoly.eval (-1)) -
         (M.charpoly.eval 2 - M.charpoly.eval (-2))) / 12 := by
      funext M; linarith [hexp M 1, hexp M (-1), hexp M 2, hexp M (-2)]
    rw [h1]; exact (((hev 1).sub (hev (-1))).const_mul 8 |>.sub ((hev 2).sub (hev (-2)))).div_const 12
  · change Continuous (fun M : Mat => charpolyCoeffs M 2)
    have h2 : (fun M : Mat => charpolyCoeffs M 2) = fun M =>
        (M.charpoly.eval 1 + M.charpoly.eval (-1)) / 2 - 1 - M.charpoly.eval 0 := by
      funext M; linarith [hexp M 0, hexp M 1, hexp M (-1)]
    rw [h2]; exact (((hev 1).add (hev (-1))).div_const 2 |>.sub continuous_const).sub (hev 0)
  · change Continuous (fun M : Mat => charpolyCoeffs M 3)
    have h3 : (fun M : Mat => charpolyCoeffs M 3) = fun M =>
        ((M.charpoly.eval 2 - M.charpoly.eval (-2)) -
         2 * (M.charpoly.eval 1 - M.charpoly.eval (-1))) / 12 := by
      funext M; linarith [hexp M 1, hexp M (-1), hexp M 2, hexp M (-2)]
    rw [h3]; exact (((hev 2).sub (hev (-2))).sub (((hev 1).sub (hev (-1))).const_mul 2)).div_const 12

private theorem continuous_charpolyDisc : Continuous charpolyDisc := by
  unfold charpolyDisc quarticDisc
  have h0 := continuous_charpolyCoeffs 0; have h1 := continuous_charpolyCoeffs 1
  have h2 := continuous_charpolyCoeffs 2; have h3 := continuous_charpolyCoeffs 3
  fun_prop

private theorem continuous_hankelNumerator (c h : Fin 4 → ℝ) :
    Continuous (fun M : Mat => hankelNumerator M c h) := by
  have hseq : ∀ n : ℕ, Continuous (fun M : Mat => PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h n) := by
    intro n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      by_cases hn : n < 4
      · have heq : (fun M : Mat => PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h n) =
            fun _ => h ⟨n, hn⟩ := by
          funext M; rw [PersistentPfaffianNet.hankelSequence.eq_1, dite_eq_left_of_eq_true (eq_true hn)]
        rw [heq]; exact continuous_const
      · have heq : (fun M : Mat => PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h n) =
            fun M => -(charpolyCoeffs M 0 * PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h (n - 4 + 0) +
              charpolyCoeffs M 1 * PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h (n - 4 + 1) +
              charpolyCoeffs M 2 * PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h (n - 4 + 2) +
              charpolyCoeffs M 3 * PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h (n - 4 + 3)) := by
          funext M
          rw [PersistentPfaffianNet.hankelSequence.eq_1, dite_eq_right_of_eq_false (eq_false hn),
            Fin.sum_univ_four]
          rfl
        rw [heq]
        have h0 := (continuous_charpolyCoeffs 0).mul (ih (n - 4 + 0) (by omega))
        have h1 := (continuous_charpolyCoeffs 1).mul (ih (n - 4 + 1) (by omega))
        have h2 := (continuous_charpolyCoeffs 2).mul (ih (n - 4 + 2) (by omega))
        have h3 := (continuous_charpolyCoeffs 3).mul (ih (n - 4 + 3) (by omega))
        exact (((h0.add h1).add h2).add h3).neg
  have hH : Continuous (fun M : Mat => PersistentPfaffianNet.hankelMatrix (charpolyCoeffs M) h) :=
    continuous_pi fun i => continuous_pi fun j => hseq (i.val + j.val)
  have hK : Continuous (fun M : Mat => krylovMatrix M c) := by
    refine continuous_pi fun i => continuous_pi fun j => ?_
    change Continuous (fun M : Mat => ((M ^ j.val) *ᵥ c) i)
    fin_cases j <;> simp [pow_succ, Matrix.mulVec, dotProduct, Matrix.mul_apply, Fin.sum_univ_four] <;> fun_prop
  have hAdj : Continuous (fun A : Mat => A.adjugate) := by
    refine continuous_pi fun i => continuous_pi fun j => ?_
    simp_rw [Matrix.adjugate_apply]
    refine Continuous.matrix_det (continuous_pi fun r => continuous_pi fun s => ?_)
    by_cases hr : r = j
    · subst hr; simp [Matrix.updateRow_self]; exact continuous_const
    · simp only [Matrix.updateRow_ne hr]; exact (continuous_apply s).comp (continuous_apply r)
  have hKA := hAdj.comp hK
  have hKt : Continuous (fun M : Mat => (krylovMatrix M c).adjugate.transpose) :=
    continuous_pi fun i => continuous_pi fun j =>
      ((continuous_apply i).comp ((continuous_apply j).comp hKA))
  exact (hKt.matrix_mul hH).matrix_mul hKA

private theorem continuous_pfaffian_skewForm (A : Mat) :
    Continuous (fun Ω : Mat => pfaffian (skewForm Ω A)) := by
  simp only [pfaffian, skewForm, Matrix.sub_apply, Matrix.mul_apply, Matrix.transpose_apply,
    Fin.sum_univ_four]
  fun_prop

private theorem charpoly_factor_two_quadratics (M : Mat)
    (hno : ∀ r : ℝ, (r • (1 : Mat) - M).det ≠ 0) :
    ∃ m₁ m₂ : ℂ, 0 < m₁.im ∧ 0 < m₂.im ∧
      M.charpoly =
        (Polynomial.X ^ 2 - Polynomial.C (2 * m₁.re) * Polynomial.X +
          Polynomial.C (Complex.normSq m₁)) *
        (Polynomial.X ^ 2 - Polynomial.C (2 * m₂.re) * Polynomial.X +
          Polynomial.C (Complex.normSq m₂)) := by
  have hmap : (cMat M).charpoly = M.charpoly.map Complex.ofRealHom := by
    simp [cMat, Matrix.charpoly_map]
  have hmon : M.charpoly.Monic := Matrix.charpoly_monic M
  have hdeg : M.charpoly.natDegree = 4 := by simp
  have hno_r (r : ℝ) : M.charpoly.eval r ≠ 0 := by rw [charpoly_eval_eq_det]; exact hno r
  have hno_c (z : ℂ) (hz : (cMat M).charpoly.eval z = 0) : z.im ≠ 0 := by
    intro him
    have hzr : z = Complex.ofRealHom z.re := Complex.ext rfl (by simpa using him)
    rw [hzr, hmap, Polynomial.eval_map_apply] at hz
    exact hno_r z.re (Complex.ofReal_eq_zero.mp hz)
  have hdeg_c : (cMat M).charpoly.degree ≠ 0 := by
    rw [hmap, Polynomial.degree_map_eq_of_injective Complex.ofReal_injective,
      Polynomial.degree_eq_natDegree hmon.ne_zero, hdeg]; decide
  obtain ⟨z₁, hz₁⟩ := IsAlgClosed.exists_root (cMat M).charpoly hdeg_c
  have hz₁_im : z₁.im ≠ 0 := hno_c z₁ hz₁
  have hev_star (p : Polynomial ℝ) (z : ℂ) :
      (p.map Complex.ofRealHom).eval (star z) = star ((p.map Complex.ofRealHom).eval z) := by
    induction p using Polynomial.induction_on' with
    | add p q hp hq => simp only [Polynomial.map_add, Polynomial.eval_add, star_add, hp, hq]
    | monomial n a => simp [Polynomial.map_monomial]
  let m₁ : ℂ := if 0 < z₁.im then z₁ else star z₁
  have hm₁_pos : 0 < m₁.im := by
    dsimp [m₁]; split_ifs with h
    · exact h
    · simp; exact lt_of_le_of_ne (le_of_not_gt h) hz₁_im
  have hm₁_root : (cMat M).charpoly.eval m₁ = 0 := by
    dsimp [m₁]; split_ifs with h
    · exact hz₁
    · rw [hmap]; change (M.charpoly.map Complex.ofRealHom).eval (star z₁) = 0
      rw [hev_star, ← hmap, hz₁, star_zero]
  have hquad_map (m : ℂ) :
      (Polynomial.X ^ 2 - Polynomial.C (2 * m.re) * Polynomial.X +
        Polynomial.C (Complex.normSq m)).map Complex.ofRealHom =
        (Polynomial.X - Polynomial.C m) * (Polynomial.X - Polynomial.C (star m)) := by
    apply Polynomial.funext; intro z
    have hsq : m * star m = (Complex.normSq m : ℂ) := Complex.mul_conj m
    have hsum : m + star m = ((2 * m.re : ℝ) : ℂ) := Complex.ext (by simp; ring) (by simp)
    simp only [Polynomial.eval_map, Polynomial.eval₂_add, Polynomial.eval₂_sub,
      Polynomial.eval₂_mul, Polynomial.eval₂_X_pow, Polynomial.eval₂_C, Polynomial.eval₂_X,
      Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C,
      Complex.ofRealHom_eq_coe]
    linear_combination z * hsum - hsq
  let q₁ : Polynomial ℝ :=
    Polynomial.X ^ 2 - Polynomial.C (2 * m₁.re) * Polynomial.X + Polynomial.C (Complex.normSq m₁)
  have hq₁_map := hquad_map m₁
  have hq₁_deg : q₁.natDegree = 2 := by
    have := congrArg Polynomial.natDegree hq₁_map
    rw [Polynomial.natDegree_map_eq_of_injective Complex.ofReal_injective,
      Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero _) (Polynomial.X_sub_C_ne_zero _),
      Polynomial.natDegree_X_sub_C, Polynomial.natDegree_X_sub_C] at this
    exact this
  have hq₁_monic : q₁.Monic := by
    rw [Polynomial.Monic, Polynomial.leadingCoeff, hq₁_deg]
    have h1 : (q₁.map Complex.ofRealHom).coeff 2 = 1 := by
      rw [hq₁_map]
      have hd2 : ((Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁))).natDegree = 2 := by
        rw [Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero _) (Polynomial.X_sub_C_ne_zero _),
          Polynomial.natDegree_X_sub_C, Polynomial.natDegree_X_sub_C]
      rw [← hd2]
      exact ((Polynomial.monic_X_sub_C m₁).mul (Polynomial.monic_X_sub_C (star m₁))).coeff_natDegree
    rw [Polynomial.coeff_map] at h1
    exact Complex.ofReal_injective (by simpa using h1)
  have hq₁_dvd : q₁ ∣ M.charpoly := by
    have hdvd_c : q₁.map Complex.ofRealHom ∣ M.charpoly.map Complex.ofRealHom := by
      rw [hq₁_map]
      have h1 : (Polynomial.X - Polynomial.C m₁) ∣ M.charpoly.map Complex.ofRealHom :=
        Polynomial.dvd_iff_isRoot.mpr (by rwa [← hmap])
      have h2 : (Polynomial.X - Polynomial.C (star m₁)) ∣ M.charpoly.map Complex.ofRealHom :=
        Polynomial.dvd_iff_isRoot.mpr (by rw [Polynomial.IsRoot, hev_star, ← hmap, hm₁_root, star_zero])
      have hne_c : m₁ ≠ star m₁ := fun h => by have := congrArg Complex.im h; simp at this; linarith
      exact (Polynomial.isCoprime_X_sub_C_of_isUnit_sub
        (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hne_c))).mul_dvd h1 h2
    have hmod_c : (M.charpoly %ₘ q₁).map Complex.ofRealHom = 0 := by
      rw [Polynomial.map_modByMonic _ hq₁_monic,
        Polynomial.modByMonic_eq_zero_iff_dvd (hq₁_monic.map _)]
      exact hdvd_c
    have hmod : M.charpoly %ₘ q₁ = 0 :=
      Polynomial.map_injective Complex.ofRealHom Complex.ofReal_injective (by simpa using hmod_c)
    exact (Polynomial.modByMonic_eq_zero_iff_dvd hq₁_monic).mp hmod
  obtain ⟨q₂, hq₂_eq⟩ := hq₁_dvd
  have hq₂_monic : q₂.Monic := hq₁_monic.of_mul_monic_left (hq₂_eq ▸ hmon)
  have hq₂_deg : q₂.natDegree = 2 := by
    have h := congrArg Polynomial.natDegree hq₂_eq
    rw [hdeg, Polynomial.natDegree_mul hq₁_monic.ne_zero hq₂_monic.ne_zero, hq₁_deg] at h; omega
  let b₂ := q₂.coeff 1; let c₂ := q₂.coeff 0
  have hq₂_form : q₂ = Polynomial.X ^ 2 + Polynomial.C b₂ * Polynomial.X + Polynomial.C c₂ := by
    apply Polynomial.funext; intro r
    rw [Polynomial.eval_eq_sum_range' (n := 3) (by omega)]
    have hlc : q₂.coeff 2 = 1 := by rw [← hq₂_deg]; exact hq₂_monic.coeff_natDegree
    simp [Finset.sum_range_succ, b₂, c₂, hlc]; ring
  have hdisc_pos : 0 < 4 * c₂ - b₂ ^ 2 := by
    by_contra hle
    let r := (-b₂ + Real.sqrt (b₂ ^ 2 - 4 * c₂)) / 2
    have hqr : q₂.eval r = 0 := by
      rw [hq₂_form]; simp [r]
      linear_combination (Real.sq_sqrt (by linarith : 0 ≤ b₂ ^ 2 - 4 * c₂)) / 4
    exact hno_r r (by rw [hq₂_eq, Polynomial.eval_mul, hqr, mul_zero])
  let m₂ : ℂ := ⟨-b₂ / 2, Real.sqrt (4 * c₂ - b₂ ^ 2) / 2⟩
  refine ⟨m₁, m₂, hm₁_pos, div_pos (Real.sqrt_pos.mpr hdisc_pos) two_pos, ?_⟩
  have hq₂_m₂ : q₂ = Polynomial.X ^ 2 - Polynomial.C (2 * m₂.re) * Polynomial.X +
      Polynomial.C (Complex.normSq m₂) := by
    have hre : 2 * m₂.re = -b₂ := by simp [m₂]; ring
    have hns : Complex.normSq m₂ = c₂ := by
      simp [m₂, Complex.normSq_apply]
      linear_combination (Real.sq_sqrt hdisc_pos.le) / 4
    rw [hq₂_form, hre, hns, map_neg, neg_mul, sub_neg_eq_add]
  rw [hq₂_eq, hq₂_m₂]

private theorem charpoly_coeffs_of_two_quadratics (M : Mat) (a b c d : ℝ)
    (hcp : M.charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * a) * Polynomial.X + Polynomial.C (a ^ 2 + b ^ 2)) *
      (Polynomial.X ^ 2 - Polynomial.C (2 * c) * Polynomial.X + Polynomial.C (c ^ 2 + d ^ 2))) :
    charpolyCoeffs M 0 = (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2) ∧
    charpolyCoeffs M 1 = -2 * a * (c ^ 2 + d ^ 2) - 2 * c * (a ^ 2 + b ^ 2) ∧
    charpolyCoeffs M 2 = a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + 4 * a * c ∧
    charpolyCoeffs M 3 = -2 * a - 2 * c := by
  have hexp : M.charpoly =
      Polynomial.X ^ 4 + Polynomial.C (-2 * a - 2 * c) * Polynomial.X ^ 3 +
      Polynomial.C (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + 4 * a * c) * Polynomial.X ^ 2 +
      Polynomial.C (-2 * a * (c ^ 2 + d ^ 2) - 2 * c * (a ^ 2 + b ^ 2)) * Polynomial.X +
      Polynomial.C ((a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2)) := by
    rw [hcp]; apply Polynomial.funext; intro t; simp; ring
  have hc (k : ℕ) := congrArg (·.coeff k) hexp
  refine ⟨?_, ?_, ?_, ?_⟩
  · have h := hc 0
    simp only [Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_X, Polynomial.coeff_C] at h
    simpa [charpolyCoeffs] using h
  · have h := hc 1
    simp only [Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_X, Polynomial.coeff_C] at h
    simpa [charpolyCoeffs] using h
  · have h := hc 2
    simp only [Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_X, Polynomial.coeff_C] at h
    simpa [charpolyCoeffs] using h
  · have h := hc 3
    simp only [Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_X, Polynomial.coeff_C] at h
    simpa [charpolyCoeffs] using h

private theorem charpolyDisc_of_two_quadratics (M : Mat) (a b c d : ℝ)
    (hcp : M.charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * a) * Polynomial.X + Polynomial.C (a ^ 2 + b ^ 2)) *
      (Polynomial.X ^ 2 - Polynomial.C (2 * c) * Polynomial.X + Polynomial.C (c ^ 2 + d ^ 2))) :
    charpolyDisc M =
      16 * b ^ 2 * d ^ 2 * ((a - c) ^ 2 + (b - d) ^ 2) ^ 2 * ((a - c) ^ 2 + (b + d) ^ 2) ^ 2 := by
  obtain ⟨hc0, hc1, hc2, hc3⟩ := charpoly_coeffs_of_two_quadratics M a b c d hcp
  unfold charpolyDisc quarticDisc; rw [hc0, hc1, hc2, hc3]; ring

private theorem exists_spectralBlocks_conj_of_no_real_disc_ne_zero (M : Mat)
    (hno : ∀ r : ℝ, (r • (1 : Mat) - M).det ≠ 0) (hdisc : charpolyDisc M ≠ 0) :
    ∃ (a b c d : ℝ) (P : Mat), 0 < b ∧ 0 < d ∧ (a ≠ c ∨ b ≠ d) ∧ P.det ≠ 0 ∧
      P⁻¹ * M * P = spectralBlocks a b c d := by
  obtain ⟨m₁, m₂, hm₁, hm₂, hcp⟩ := charpoly_factor_two_quadratics M hno
  have hne : m₁ ≠ m₂ := by
    intro heq; subst heq
    have hns : Complex.normSq m₁ = m₁.re ^ 2 + m₁.im ^ 2 := by simp [Complex.normSq_apply, sq]
    rw [hns] at hcp
    have hd := charpolyDisc_of_two_quadratics M m₁.re m₁.im m₁.re m₁.im hcp
    simp at hd; exact hdisc hd
  have hne_ab : m₁.re ≠ m₂.re ∨ m₁.im ≠ m₂.im := by
    by_contra! h; exact hne (Complex.ext h.1 h.2)
  have hmap : (cMat M).charpoly = M.charpoly.map Complex.ofRealHom := by
    simp [cMat, Matrix.charpoly_map]
  have hdet_ev (m : ℂ) (hm : (cMat M).charpoly.eval m = 0) :
      (m • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat M).det = 0 := by
    have : m • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat M =
        Matrix.scalar (Fin 4) m - cMat M := by
      ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h]
    rw [this, ← Matrix.eval_charpoly]; exact hm
  have hqeval (m : ℂ) :
      ((Polynomial.X ^ 2 - Polynomial.C (2 * m.re) * Polynomial.X +
        Polynomial.C (Complex.normSq m)).map Complex.ofRealHom).eval m = 0 := by
    have hsq : m * star m = (Complex.normSq m : ℂ) := Complex.mul_conj m
    have hsum : m + star m = ((2 * m.re : ℝ) : ℂ) := Complex.ext (by simp; ring) (by simp)
    simp only [Polynomial.eval_map, Polynomial.eval₂_add, Polynomial.eval₂_sub,
      Polynomial.eval₂_mul, Polynomial.eval₂_X_pow, Polynomial.eval₂_C, Polynomial.eval₂_X,
      Complex.ofRealHom_eq_coe]
    linear_combination m * hsum - hsq
  have hdet₁ : (m₁ • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat M).det = 0 :=
    hdet_ev m₁ (by rw [hmap, hcp, Polynomial.map_mul, Polynomial.eval_mul, hqeval m₁, zero_mul])
  have hdet₂ : (m₂ • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat M).det = 0 :=
    hdet_ev m₂ (by rw [hmap, hcp, Polynomial.map_mul, Polynomial.eval_mul, hqeval m₂, mul_zero])
  obtain ⟨f₁, hf₁, hker₁⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet₁
  obtain ⟨f₂, hf₂, hker₂⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet₂
  have he₁ : cMat M *ᵥ f₁ = m₁ • f₁ := by
    rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero] at hker₁; exact hker₁.symm
  have he₂ : cMat M *ᵥ f₂ = m₂ • f₂ := by
    rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero] at hker₂; exact hker₂.symm
  obtain ⟨hPdet, hPMP⟩ := realBasisOfEigenpairs_spec M m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂
  exact ⟨m₁.re, m₁.im, m₂.re, m₂.im, realBasisOfEigenpairs f₁ f₂, hm₁, hm₂, hne_ab, hPdet, hPMP⟩

private theorem hasRankLe_eight_of_commutes_Cminus (M A D : Mat)
    (hM : M * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * M)
    (hA : A * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * A)
    (hD : D * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * D) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  let R : Mat := Matrix.diagonal ![1, 1, 1, -1]
  let unR (B : Mat) : Matrix (Fin 2) (Fin 2) ℂ :=
    !![⟨B 0 0, B 1 0⟩, ⟨B 0 2, B 1 2⟩; ⟨B 2 0, B 3 0⟩, ⟨B 2 2, B 3 2⟩]
  have hR_sq : R * R = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [R, Matrix.mul_apply, Fin.sum_univ_four]
  have hR_conj : R * spectralBlocks 0 1 0 (-1) * R = spectralBlocks 0 1 0 1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [R, spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four]
  have hreal_J4 (C : Mat) (hcomm : C * spectralBlocks 0 1 0 1 = spectralBlocks 0 1 0 1 * C) :
      realify₂ (unR C) = C := by
    have he (i j : Fin 4) := congrFun (congrFun hcomm i) j
    have h00 := he 0 0; have h01 := he 0 1; have h02 := he 0 2; have h03 := he 0 3
    have h20 := he 2 0; have h21 := he 2 1; have h22 := he 2 2; have h23 := he 2 3
    simp [spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four] at h00 h01 h02 h03 h20 h21 h22 h23
    ext i j; fin_cases i <;> fin_cases j <;> simp [realify₂, unR] <;> linarith
  have hreal_of (B : Mat) (hB : B * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * B) :
      realify₂ (unR (R * B * R)) = R * B * R := by
    apply hreal_J4
    rw [← hR_conj]
    calc R * B * R * (R * spectralBlocks 0 1 0 (-1) * R)
        = R * (B * spectralBlocks 0 1 0 (-1)) * R := by
          simp only [Matrix.mul_assoc]; rw [← Matrix.mul_assoc R R, hR_sq, Matrix.one_mul]
      _ = R * (spectralBlocks 0 1 0 (-1) * B) * R := by rw [hB]
      _ = R * spectralBlocks 0 1 0 (-1) * R * (R * B * R) := by
          simp only [Matrix.mul_assoc]; rw [← Matrix.mul_assoc R R, hR_sq, Matrix.one_mul]
  let slices : Fin 4 → Mat := ![1, M, A, D]
  have hm2c := m2c_universal_rank_le_eight (fun k => unR (R * slices k * R))
  convert hasRankLe_mul_right R (hasRankLe_mul_left R hm2c) using 1
  funext k
  have hk : realify₂ (unR (R * slices k * R)) = R * slices k * R := by
    fin_cases k
    · exact hreal_of 1 (by simp)
    · exact hreal_of M hM
    · exact hreal_of A hA
    · exact hreal_of D hD
  change slices k = R * realify₂ (unR (R * slices k * R)) * R
  rw [hk]
  calc slices k = (R * R) * slices k * (R * R) := by rw [hR_sq, Matrix.one_mul, Matrix.mul_one]
    _ = R * (R * slices k * R) * R := by simp only [Matrix.mul_assoc]

private theorem isDivisionTriple_conj (M A P : Mat) (hP : P.det ≠ 0) (hdiv : IsDivisionTriple M A) :
    IsDivisionTriple (P⁻¹ * M * P) (P⁻¹ * A * P) := by
  intro r s t hne
  have hcomb : r • (1 : Mat) + s • (P⁻¹ * M * P) + t • (P⁻¹ * A * P) =
      P⁻¹ * (r • (1 : Mat) + s • M + t • A) * P := by
    have h1 : r • (1 : Mat) = P⁻¹ * (r • (1 : Mat)) * P := by
      rw [Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one,
        Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP)]
    conv_lhs => rw [h1]
    simp [Matrix.mul_add, Matrix.add_mul]
  rw [hcomb, Matrix.det_mul, Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
  exact mul_ne_zero (mul_ne_zero (inv_ne_zero hP) (hdiv r s t hne)) hP

private theorem isDivisionTriple_rot (M A : Mat) (φ : ℝ) (hdiv : IsDivisionTriple M A) :
    IsDivisionTriple (Real.cos φ • M + Real.sin φ • A) (-Real.sin φ • M + Real.cos φ • A) := by
  intro r s t hne
  have hcomb : r • (1 : Mat) + s • (Real.cos φ • M + Real.sin φ • A) +
      t • (-Real.sin φ • M + Real.cos φ • A) =
      r • (1 : Mat) + (s * Real.cos φ - t * Real.sin φ) • M +
        (s * Real.sin φ + t * Real.cos φ) • A := by module
  rw [hcomb]; apply hdiv
  by_contra! hz
  have hs : s = 0 := by
    linear_combination Real.cos φ * hz.2.1 + Real.sin φ * hz.2.2 - s * (Real.cos_sq_add_sin_sq φ)
  have ht : t = 0 := by
    linear_combination -Real.sin φ * hz.2.1 + Real.cos φ * hz.2.2 - t * (Real.cos_sq_add_sin_sq φ)
  rcases hne with h | h | h <;> tauto

private theorem charpolyDisc_spectralBlocks_pos (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) :
    0 < charpolyDisc (spectralBlocks a b c d) := by
  have hcp : (spectralBlocks a b c d).charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * a) * Polynomial.X + Polynomial.C (a ^ 2 + b ^ 2)) *
      (Polynomial.X ^ 2 - Polynomial.C (2 * c) * Polynomial.X + Polynomial.C (c ^ 2 + d ^ 2)) := by
    apply Polynomial.funext; intro t
    rw [charpoly_eval_eq_det]
    have hmat : t • (1 : Mat) - spectralBlocks a b c d = spectralBlocks (t - a) (-b) (t - c) (-d) := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [spectralBlocks]
    rw [hmat, Matrix.det_succ_row_zero]
    simp [spectralBlocks, Fin.sum_univ_succ, Matrix.det_fin_three,
      Matrix.submatrix_apply, Fin.succAbove]; ring
  rw [charpolyDisc_of_two_quadratics _ a b c d hcp]
  have h1 : 0 < (a - c) ^ 2 + (b - d) ^ 2 := by
    rcases hne with h | h
    · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (sub_ne_zero.mpr h)) (sq_nonneg _)
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero (sub_ne_zero.mpr h))
  positivity

private theorem slice_equiv_inv_sum (T T' : Tensor3 ℝ 4 4 4) (R : Mat) (hR : R.det ≠ 0)
    (hrel : ∀ k : Fin 4, T' k = ∑ j, R k j • T j) (k : Fin 4) :
    ∑ j, R⁻¹ k j • T' j = T k := by
  have hinv : R⁻¹ * R = 1 := Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR)
  simp_rw [hrel, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]
  have hrow (l : Fin 4) : ∑ j, (R⁻¹ k j * R j l) • T l = (R⁻¹ * R) k l • T l := by
    rw [← Finset.sum_smul, Matrix.mul_apply]
  simp [hrow, hinv, Matrix.one_apply]

private theorem hankelNumerator_eq_smul (M Ω : Mat) (w : Vec)
    (hΩ : Ω.IsSymm) (hM : Ω * M = M.transpose * Ω) (hc : (realKrylov M w).det ≠ 0) :
    hankelNumerator M w (fun k => w ⬝ᵥ (Ω *ᵥ (M ^ k.val *ᵥ w))) =
      ((realKrylov M w).det ^ 2) • Ω := by
  have hrec := (hankel_symmetrizer_parametrization M w).2 Ω hΩ hM hc
  have h := congrArg (fun X => ((realKrylov M w).det ^ 2) • X) hrec
  simp only [smul_smul, mul_inv_cancel₀ (pow_ne_zero 2 hc), one_smul] at h
  exact h.symm

/-- **Full R42 Proposition 4.1 + R34 Lemma 7 dichotomy at a simple division triple**:
every normalized 4-space `![1, M₀, A₀, D₀]` with simple `M₀ = spectralBlocks a b c d`
and `IsDivisionTriple M₀ A₀` either satisfies `HasRankLe · 8` or has a rank-≤-1 Pfaffian
net on a nonempty open box (`PfaffianNetRankLeOneOnBox`). -/
public theorem simple_divisionTriple_dichotomy
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A₀ D₀ : Mat) (hdiv₀ : IsDivisionTriple (spectralBlocks a b c d) A₀) :
    HasRankLe (fun i : Fin 4 => ![1, spectralBlocks a b c d, A₀, D₀] i) 8 ∨
      PfaffianNetRankLeOneOnBox (fun i : Fin 4 => ![1, spectralBlocks a b c d, A₀, D₀] i) := by
  let M₀ := spectralBlocks a b c d
  let T : Tensor3 ℝ 4 4 4 := fun i => ![1, M₀, A₀, D₀] i
  let V : Submodule ℝ Mat := Submodule.span ℝ (Set.range T)
  by_cases h8 : HasRankLe T 8
  · exact Or.inl h8
  · right
    have hM₀V : M₀ ∈ V := Submodule.subset_span ⟨1, rfl⟩
    have hA₀V : A₀ ∈ V := Submodule.subset_span ⟨2, rfl⟩
    have hD₀V : D₀ ∈ V := Submodule.subset_span ⟨3, rfl⟩
    have h1V : (1 : Mat) ∈ V := Submodule.subset_span ⟨0, rfl⟩
    have hex_indef : ∃ (M₁ A₁ : Mat), M₁ ∈ V ∧ A₁ ∈ V ∧ IsDivisionTriple M₁ A₁ ∧
        ∃ (a₁ b₁ c₁ d₁ : ℝ) (P₁ : Mat), 0 < b₁ ∧ 0 < d₁ ∧ (a₁ ≠ c₁ ∨ b₁ ≠ d₁) ∧
          P₁.det ≠ 0 ∧ P₁⁻¹ * M₁ * P₁ = spectralBlocks a₁ b₁ c₁ d₁ ∧
          ∃ X₁ Y₁ Z₁ T₁ : ℝ, 0 < pfaffian (skewForm (quadricOmega X₁ Y₁ Z₁ T₁) (P₁⁻¹ * A₁ * P₁)) := by
      by_contra! hall
      have hcomm_of (A : Mat) (hAV : A ∈ V) (hdivA : IsDivisionTriple M₀ A) :
          A * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * A := by
        apply triple_commutes_with_Cminus a b c d hb hd hne A hdivA
        intro φ P a' b' c' d' hb' hd' hne' hP hconj X Y Z T'
        exact hall (Real.cos φ • M₀ + Real.sin φ • A) (-Real.sin φ • M₀ + Real.cos φ • A)
          (V.add_mem (V.smul_mem _ hM₀V) (V.smul_mem _ hAV))
          (V.add_mem (V.smul_mem _ hM₀V) (V.smul_mem _ hAV))
          (isDivisionTriple_rot M₀ A φ hdivA) a' b' c' d' P hb' hd' hne' hP hconj X Y Z T'
      have hcommA₀ := hcomm_of A₀ hA₀V hdiv₀
      have hdiv_ev : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), IsDivisionTriple M₀ (A₀ + s • D₀) :=
        ((Continuous.continuousAt (by fun_prop : Continuous fun s : ℝ => (M₀, A₀ + s • D₀))).tendsto.mono_right
          (by simp)).eventually (isDivisionTriple_open M₀ A₀ hdiv₀)
      obtain ⟨δ, hδ, hball⟩ := Metric.eventually_nhds_iff.mp hdiv_ev
      let s₀ : ℝ := δ / 2
      have hs₀_ne : s₀ ≠ 0 := by dsimp [s₀]; linarith
      have hdivA₁ : IsDivisionTriple M₀ (A₀ + s₀ • D₀) := by
        apply hball; rw [Real.dist_eq, sub_zero, abs_of_pos (show 0 < s₀ by dsimp [s₀]; linarith)]
        dsimp [s₀]; linarith
      have hcommA₁ := hcomm_of (A₀ + s₀ • D₀) (V.add_mem hA₀V (V.smul_mem s₀ hD₀V)) hdivA₁
      have hcommD₀ : D₀ * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * D₀ := by
        have hsub : s₀ • (D₀ * spectralBlocks 0 1 0 (-1)) = s₀ • (spectralBlocks 0 1 0 (-1) * D₀) := by
          simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, hcommA₀] at hcommA₁
          exact add_left_cancel hcommA₁
        exact smul_right_injective Mat hs₀_ne hsub
      have hcommM₀ : M₀ * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * M₀ := by
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [M₀, spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four]
      exact h8 (hasRankLe_eight_of_commutes_Cminus M₀ A₀ D₀ hcommM₀ hcommA₀ hcommD₀)
    obtain ⟨M₁, A₁, hM₁V, hA₁V, hdiv₁, a₁, b₁, c₁, d₁, P₁, hb₁, hd₁, hne₁, hP₁, hconj₁,
      X₁, Y₁, Z₁, T₁, hpf₁_pos⟩ := hex_indef
    rw [Submodule.mem_span_range_iff_exists_fun] at hM₁V
    obtain ⟨t₁, ht₁⟩ := hM₁V
    have ht₁_eq : leafMatrix T t₁ = M₁ := ht₁
    let w₁ : Vec := P₁ *ᵥ divisionVector 1 1
    have hP₁inv : P₁ * P₁⁻¹ = 1 := Matrix.mul_nonsing_inv P₁ (isUnit_iff_ne_zero.mpr hP₁)
    have hP₁invL : P₁⁻¹ * P₁ = 1 := Matrix.nonsing_inv_mul P₁ (isUnit_iff_ne_zero.mpr hP₁)
    have hM₁_eq : M₁ = P₁ * spectralBlocks a₁ b₁ c₁ d₁ * P₁⁻¹ := by
      rw [← hconj₁]; simp only [Matrix.mul_assoc, hP₁inv, Matrix.mul_one]
      rw [← Matrix.mul_assoc P₁ P₁⁻¹, hP₁inv, Matrix.one_mul]
    have hkryl_det : (realKrylov M₁ w₁).det ≠ 0 := by
      have hpow (k : ℕ) : M₁ ^ k *ᵥ w₁ = P₁ *ᵥ (spectralBlocks a₁ b₁ c₁ d₁ ^ k *ᵥ divisionVector 1 1) := by
        have hMp : M₁ ^ k = P₁ * spectralBlocks a₁ b₁ c₁ d₁ ^ k * P₁⁻¹ := by
          induction k with
          | zero => simp [hP₁inv]
          | succ k ih =>
            rw [pow_succ, pow_succ, ih, hM₁_eq]
            simp only [Matrix.mul_assoc, ← Matrix.mul_assoc P₁⁻¹ P₁, hP₁invL, Matrix.one_mul]
        change M₁ ^ k *ᵥ (P₁ *ᵥ divisionVector 1 1) = _
        rw [hMp, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec]
        simp only [Matrix.mul_assoc, hP₁invL, Matrix.mul_one]
      have hK : realKrylov M₁ w₁ = P₁ * realKrylov (spectralBlocks a₁ b₁ c₁ d₁) (divisionVector 1 1) := by
        ext i j
        have hij := congrFun (hpow j.val) i
        simpa [realKrylov, Matrix.mul_apply, Matrix.mulVec, dotProduct] using hij
      rw [hK, Matrix.det_mul]
      exact mul_ne_zero hP₁ (divisionVector_cyclic a₁ b₁ c₁ d₁ hb₁ hd₁ hne₁ 1 1 one_ne_zero one_ne_zero)
    set Ω_pos : Mat := (P₁⁻¹).transpose * quadricOmega X₁ Y₁ Z₁ T₁ * P₁⁻¹
    set Ω_neg : Mat := (P₁⁻¹).transpose * quadricOmega 1 0 0 0 * P₁⁻¹
    have hΩ_sym (X Y Z T' : ℝ) :
        let Ω := (P₁⁻¹).transpose * quadricOmega X Y Z T' * P₁⁻¹
        Ω.IsSymm ∧ Ω * M₁ = M₁.transpose * Ω ∧
        P₁.det * pfaffian (skewForm Ω A₁) = pfaffian (skewForm (quadricOmega X Y Z T') (P₁⁻¹ * A₁ * P₁)) := by
      dsimp only
      have hq := quadricOmega_symmetrizes a₁ b₁ c₁ d₁ X Y Z T'
      have hPt : P₁ᵀ * (P₁⁻¹)ᵀ = 1 := by rw [← Matrix.transpose_mul, hP₁invL, Matrix.transpose_one]
      refine ⟨by change ((P₁⁻¹)ᵀ * quadricOmega X Y Z T' * P₁⁻¹)ᵀ = _
                 simp [Matrix.transpose_mul, hq.1.eq, Matrix.mul_assoc], ?_, ?_⟩
      · rw [hM₁_eq]
        simp only [Matrix.transpose_mul, Matrix.mul_assoc]
        rw [← Matrix.mul_assoc P₁⁻¹ P₁, hP₁invL, Matrix.one_mul,
          ← Matrix.mul_assoc (quadricOmega X Y Z T') (spectralBlocks a₁ b₁ c₁ d₁), hq.2,
          Matrix.mul_assoc, ← Matrix.mul_assoc P₁ᵀ (P₁⁻¹)ᵀ, hPt, Matrix.one_mul]
      · have hsk : P₁.transpose * skewForm ((P₁⁻¹)ᵀ * quadricOmega X Y Z T' * P₁⁻¹) A₁ * P₁ =
            skewForm (quadricOmega X Y Z T') (P₁⁻¹ * A₁ * P₁) := by
          simp only [skewForm, Matrix.mul_sub, Matrix.sub_mul, Matrix.transpose_mul, Matrix.mul_assoc]
          congr 1
          · rw [← Matrix.mul_assoc P₁ᵀ (P₁⁻¹)ᵀ, hPt, Matrix.one_mul]
          · rw [hP₁invL, Matrix.mul_one]
        rw [← hsk]
        exact (pfaffian_congruence_general P₁ _
          (skewForm_transpose _ A₁ (by simp [Matrix.transpose_mul, hq.1.eq, Matrix.mul_assoc]))).symm
    have hΩpos := hΩ_sym X₁ Y₁ Z₁ T₁
    have hΩneg := hΩ_sym 1 0 0 0
    have hpf₁_neg : pfaffian (skewForm (quadricOmega 1 0 0 0) (P₁⁻¹ * A₁ * P₁)) < 0 := by
      rw [pfaffianQuadric_block_form]; simp
      have hdiv₁' : IsDivisionTriple (spectralBlocks a₁ b₁ c₁ d₁) (P₁⁻¹ * A₁ * P₁) := by
        rw [← hconj₁]; exact isDivisionTriple_conj M₁ A₁ P₁ hP₁ hdiv₁
      exact (division_crossBlocks_det_neg a₁ b₁ c₁ d₁ hb₁ hd₁ _ hdiv₁').1
    have hprod_neg : pfaffian (skewForm Ω_pos A₁) * pfaffian (skewForm Ω_neg A₁) < 0 := by
      have hmul : P₁.det ^ 2 * (pfaffian (skewForm Ω_pos A₁) * pfaffian (skewForm Ω_neg A₁)) =
          pfaffian (skewForm (quadricOmega X₁ Y₁ Z₁ T₁) (P₁⁻¹ * A₁ * P₁)) *
          pfaffian (skewForm (quadricOmega 1 0 0 0) (P₁⁻¹ * A₁ * P₁)) := by
        linear_combination (pfaffian (skewForm Ω_neg A₁) * P₁.det) * hΩpos.2.2 +
          pfaffian (skewForm (quadricOmega X₁ Y₁ Z₁ T₁) (P₁⁻¹ * A₁ * P₁)) * hΩneg.2.2
      have hneg_rhs : pfaffian (skewForm (quadricOmega X₁ Y₁ Z₁ T₁) (P₁⁻¹ * A₁ * P₁)) *
          pfaffian (skewForm (quadricOmega 1 0 0 0) (P₁⁻¹ * A₁ * P₁)) < 0 :=
        mul_neg_of_pos_of_neg hpf₁_pos hpf₁_neg
      nlinarith [sq_pos_of_ne_zero hP₁]
    set h_pos : Fin 4 → ℝ := fun k => w₁ ⬝ᵥ (Ω_pos *ᵥ (M₁ ^ k.val *ᵥ w₁))
    set h_neg : Fin 4 → ℝ := fun k => w₁ ⬝ᵥ (Ω_neg *ᵥ (M₁ ^ k.val *ᵥ w₁))
    have hH_pos_eq : hankelNumerator M₁ w₁ h_pos = ((realKrylov M₁ w₁).det ^ 2) • Ω_pos :=
      hankelNumerator_eq_smul M₁ Ω_pos w₁ hΩpos.1 hΩpos.2.1 hkryl_det
    have hH_neg_eq : hankelNumerator M₁ w₁ h_neg = ((realKrylov M₁ w₁).det ^ 2) • Ω_neg :=
      hankelNumerator_eq_smul M₁ Ω_neg w₁ hΩneg.1 hΩneg.2.1 hkryl_det
    have hpf_smul (c : ℝ) (Ω A : Mat) : pfaffian (skewForm (c • Ω) A) = c ^ 2 * pfaffian (skewForm Ω A) := by
      have : skewForm (c • Ω) A = c • skewForm Ω A := by
        simp [skewForm, smul_sub]
      rw [this]; simp [pfaffian]; ring
    have hH_prod_neg :
        pfaffian (skewForm (hankelNumerator M₁ w₁ h_pos) A₁) *
        pfaffian (skewForm (hankelNumerator M₁ w₁ h_neg) A₁) < 0 := by
      rw [hH_pos_eq, hH_neg_eq, hpf_smul, hpf_smul]
      have hfac : ((realKrylov M₁ w₁).det ^ 2) ^ 2 * pfaffian (skewForm Ω_pos A₁) *
          (((realKrylov M₁ w₁).det ^ 2) ^ 2 * pfaffian (skewForm Ω_neg A₁)) =
          (((realKrylov M₁ w₁).det ^ 2) ^ 2) ^ 2 *
            (pfaffian (skewForm Ω_pos A₁) * pfaffian (skewForm Ω_neg A₁)) := by ring
      rw [hfac]
      exact mul_neg_of_pos_of_neg (by positivity) hprod_neg
    have hdisc₁ : charpolyDisc M₁ ≠ 0 := by
      have hcp : M₁.charpoly = (spectralBlocks a₁ b₁ c₁ d₁).charpoly := by
        apply Polynomial.funext; intro r
        rw [charpoly_eval_eq_det, charpoly_eval_eq_det, ← hconj₁]
        have hsub : r • (1 : Mat) - P₁⁻¹ * M₁ * P₁ = P₁⁻¹ * (r • (1 : Mat) - M₁) * P₁ := by
          have h1 : r • (1 : Mat) = P₁⁻¹ * (r • (1 : Mat)) * P₁ := by
            rw [Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one, hP₁invL]
          conv_lhs => rw [h1]
          simp [Matrix.mul_sub, Matrix.sub_mul]
        rw [hsub, Matrix.det_mul, Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
        field_simp [hP₁]
      have : charpolyDisc M₁ = charpolyDisc (spectralBlocks a₁ b₁ c₁ d₁) := by
        simp [charpolyDisc, charpolyCoeffs, hcp]
      rw [this]; exact (charpolyDisc_spectralBlocks_pos a₁ b₁ c₁ d₁ hb₁ hd₁ hne₁).ne'
    have hleaf_cont : Continuous (fun t : Fin 4 → ℝ => leafMatrix T t) := by
      refine continuous_pi fun i => continuous_pi fun j => ?_
      simp only [leafMatrix, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]; fun_prop
    have hev_div : ∀ᶠ t : Fin 4 → ℝ in 𝓝 t₁, IsDivisionTriple (leafMatrix T t) A₁ :=
      (((hleaf_cont.prodMk continuous_const).continuousAt).tendsto.mono_right
        (by rw [ht₁_eq])).eventually (isDivisionTriple_open M₁ A₁ hdiv₁)
    have hev_disc : ∀ᶠ t : Fin 4 → ℝ in 𝓝 t₁, charpolyDisc (leafMatrix T t) ≠ 0 :=
      (isOpen_ne_fun (continuous_charpolyDisc.comp hleaf_cont) continuous_const).mem_nhds
        (show charpolyDisc (leafMatrix T t₁) ≠ 0 by rw [ht₁_eq]; exact hdisc₁)
    have hpf_cont (h : Fin 4 → ℝ) :
        Continuous (fun t : Fin 4 → ℝ => pfaffian (skewForm (hankelNumerator (leafMatrix T t) w₁ h) A₁)) :=
      (continuous_pfaffian_skewForm A₁).comp ((continuous_hankelNumerator w₁ h).comp hleaf_cont)
    have hev_prod : ∀ᶠ t : Fin 4 → ℝ in 𝓝 t₁,
        pfaffian (skewForm (hankelNumerator (leafMatrix T t) w₁ h_pos) A₁) *
        pfaffian (skewForm (hankelNumerator (leafMatrix T t) w₁ h_neg) A₁) < 0 :=
      (isOpen_lt ((hpf_cont h_pos).mul (hpf_cont h_neg)) continuous_const).mem_nhds
        (show pfaffian (skewForm (hankelNumerator (leafMatrix T t₁) w₁ h_pos) A₁) *
          pfaffian (skewForm (hankelNumerator (leafMatrix T t₁) w₁ h_neg) A₁) < 0 by
            rw [ht₁_eq]; exact hH_prod_neg)
    obtain ⟨ε, hε, hbox⟩ := Metric.eventually_nhds_iff.mp (hev_div.and (hev_disc.and hev_prod))
    refine ⟨t₁, ε, hε, fun t ht => ?_⟩
    have hdist : dist t t₁ < ε := by
      rw [dist_pi_lt_iff hε]; intro i; simpa [Real.dist_eq] using ht i
    obtain ⟨hdiv_t, hdisc_t, hprod_t⟩ := hbox hdist
    let M := leafMatrix T t
    have hMV : M ∈ V := by
      rw [Submodule.mem_span_range_iff_exists_fun]; exact ⟨t, rfl⟩
    let W3 : Submodule ℝ Mat := Submodule.span ℝ (Set.range (fun i : Fin 3 => ![1, M, A₁] i))
    by_cases hVsub : V ≤ W3
    · intro Ω₁ Ω₂ hΩ₁ hM₁' hΩ₂ hM₂' X₁' Y₁' X₂' Y₂' hX₁ hY₁ hX₂ hY₂
      have hmem3 (X : Mat) (hX : X ∈ V) : ∃ r s x : ℝ, X = r • (1 : Mat) + s • M + x • A₁ := by
        have hW := hVsub hX; rw [Submodule.mem_span_range_iff_exists_fun] at hW
        obtain ⟨f, rfl⟩ := hW; exact ⟨f 0, f 1, f 2, by simp [Fin.sum_univ_three]⟩
      obtain ⟨r₁, s₁, x₁, rfl⟩ := hmem3 X₁' hX₁
      obtain ⟨r₂, s₂, x₂, rfl⟩ := hmem3 Y₁' hY₁
      obtain ⟨r₃, s₃, x₃, rfl⟩ := hmem3 X₂' hX₂
      obtain ⟨r₄, s₄, x₄, rfl⟩ := hmem3 Y₂' hY₂
      have hsk3 (Ω : Mat) (hΩM : Ω * M = M.transpose * Ω) (r s x : ℝ) :
          skewForm Ω (r • 1 + s • M + x • A₁) = x • skewForm Ω A₁ := by
        have := skewForm_linearComb Ω M A₁ 0 hΩM r s x 0; simpa using this
      have hbil3 (Ω : Mat) (hΩM : Ω * M = M.transpose * Ω) (r s x r' s' x' : ℝ) :
          pfaffianBilinear (skewForm Ω (r • 1 + s • M + x • A₁))
            (skewForm Ω (r' • 1 + s' • M + x' • A₁)) =
          x * x' * pfaffian (skewForm Ω A₁) := by
        rw [hsk3 Ω hΩM, hsk3 Ω hΩM]; simp [pfaffianBilinear, pfaffian]; ring
      rw [hbil3 Ω₁ hM₁', hbil3 Ω₂ hM₂', hbil3 Ω₁ hM₁', hbil3 Ω₂ hM₂']; ring
    · have hexD : ∃ k : Fin 4, T k ∉ W3 := by
        by_contra! hall3
        exact hVsub (Submodule.span_le.mpr (by rintro _ ⟨k, rfl⟩; exact hall3 k))
      obtain ⟨kD, hkD⟩ := hexD
      let D := T kD
      have hDV : D ∈ V := Submodule.subset_span ⟨kD, rfl⟩
      let S4 : Tensor3 ℝ 4 4 4 := fun i => ![1, M, A₁, D] i
      have hS4_li : LinearIndependent ℝ S4 := by
        rw [Fintype.linearIndependent_iff]
        intro f hf
        have h3_zero : f 3 = 0 := by
          by_contra hf3
          apply hkD
          have hDeq : D = (-(f 0 / f 3)) • (1 : Mat) + (-(f 1 / f 3)) • M + (-(f 2 / f 3)) • A₁ := by
            have hsum : f 0 • (1 : Mat) + f 1 • M + f 2 • A₁ + f 3 • D = 0 := by
              simpa [S4, Fin.sum_univ_four] using hf
            have hmul : f 3 • D = -(f 0 • (1 : Mat) + f 1 • M + f 2 • A₁) := eq_neg_of_add_eq_zero_right hsum
            have := congrArg (fun X => (f 3)⁻¹ • X) hmul
            simp only [smul_smul, inv_mul_cancel₀ hf3, one_smul, smul_neg, smul_add] at this
            rw [this]; ext i j; simp [div_eq_inv_mul]; ring
          rw [show T kD = D from rfl, hDeq, Submodule.mem_span_range_iff_exists_fun]
          exact ⟨![-(f 0 / f 3), -(f 1 / f 3), -(f 2 / f 3)], by simp [Fin.sum_univ_three]⟩
        have hcomb : f 0 • (1 : Mat) + f 1 • M + f 2 • A₁ = 0 := by
          simpa [S4, Fin.sum_univ_four, h3_zero] using hf
        have h012 : f 0 = 0 ∧ f 1 = 0 ∧ f 2 = 0 := by
          by_contra! hne3
          have hdet := hdiv_t (f 0) (f 1) (f 2) (by tauto)
          rw [hcomb, Matrix.det_zero] at hdet; exact hdet rfl
        intro i; fin_cases i <;> tauto
      have hspan_eq : Submodule.span ℝ (Set.range S4) = V := by
        have hle : Submodule.span ℝ (Set.range S4) ≤ V := Submodule.span_le.mpr (by
          rintro _ ⟨i, rfl⟩; fin_cases i <;> assumption)
        have hdimV : Module.finrank ℝ V ≤ 4 :=
          (finrank_span_le_card (Set.range T)).trans
            (by simpa only [Set.toFinset_card, Fintype.card_fin] using Fintype.card_range_le T)
        have hdimS4 : Module.finrank ℝ (Submodule.span ℝ (Set.range S4)) = 4 := by
          rw [finrank_span_eq_card hS4_li, Fintype.card_fin]
        exact Submodule.eq_of_le_of_finrank_le hle (by rw [hdimS4]; exact hdimV)
      have hnot8_S4 : ¬ HasRankLe S4 8 := by
        intro hS4_8; apply h8
        have hTk (k : Fin 4) : ∃ f : Fin 4 → ℝ, ∑ j, f j • S4 j = T k := by
          have hmem : T k ∈ Submodule.span ℝ (Set.range S4) := hspan_eq.symm ▸ Submodule.subset_span ⟨k, rfl⟩
          rw [Submodule.mem_span_range_iff_exists_fun] at hmem; exact hmem
        choose R hR using hTk
        convert hasRankLe_slice_map (Matrix.of R) hS4_8 using 1
        funext k; exact (hR k).symm
      have hno_real : ∀ r : ℝ, (r • (1 : Mat) - M).det ≠ 0 := fun r => by
        have : r • (1 : Mat) - M = r • (1 : Mat) + (-1 : ℝ) • M + (0 : ℝ) • A₁ := by module
        rw [this]; exact hdiv_t r (-1) 0 (Or.inr (Or.inl (by norm_num)))
      obtain ⟨a', b', c', d', P, hb', hd', hne', hP, hconj⟩ :=
        exists_spectralBlocks_conj_of_no_real_disc_ne_zero M hno_real hdisc_t
      let M' := spectralBlocks a' b' c' d'
      let A' := P⁻¹ * A₁ * P
      let D' := P⁻¹ * D * P
      have hdiv' : IsDivisionTriple M' A' := by
        dsimp only [M', A']; rw [← hconj]; exact isDivisionTriple_conj M A₁ P hP hdiv_t
      have hnot8' : ¬ HasRankLe (fun i : Fin 4 => ![1, M', A', D'] i) 8 := by
        intro h8'; apply hnot8_S4
        have hPP : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
        have hundo (B : Mat) : P * (P⁻¹ * B * P) * P⁻¹ = B := by
          simp only [Matrix.mul_assoc, hPP, Matrix.mul_one]
          rw [← Matrix.mul_assoc P P⁻¹, hPP, Matrix.one_mul]
        convert hasRankLe_mul_right P⁻¹ (hasRankLe_mul_left P h8') using 1
        funext i; fin_cases i
        · simp [S4, hPP]
        · simpa [S4, M', ← hconj] using (hundo M).symm
        · simpa [S4, A'] using (hundo A₁).symm
        · simpa [S4, D'] using (hundo D).symm
      have hex_pos' : ∃ X Y Z T' : ℝ, 0 < pfaffian (skewForm (quadricOmega X Y Z T') A') := by
        have htr (h : Fin 4 → ℝ) :
            ∃ X Y Z T' : ℝ,
              pfaffian (skewForm (quadricOmega X Y Z T') A') =
                P.det * pfaffian (skewForm (hankelNumerator M w₁ h) A₁) := by
          have hH := (hankel_symmetrizer_parametrization M w₁).1 h
          let Ω' := P.transpose * hankelNumerator M w₁ h * P
          have hPinv : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
          have hΩ'_symm : Ω'.IsSymm := by
            change (P.transpose * hankelNumerator M w₁ h * P).transpose =
              P.transpose * hankelNumerator M w₁ h * P
            simp [Matrix.transpose_mul, hH.1.eq, Matrix.mul_assoc]
          have hΩ'_M' : Ω' * M' = M'.transpose * Ω' := by
            dsimp only [Ω', M']; rw [← hconj]; simp only [Matrix.transpose_mul, Matrix.mul_assoc]
            rw [← Matrix.mul_assoc P P⁻¹, hPinv, Matrix.one_mul, ← Matrix.mul_assoc (hankelNumerator M w₁ h),
              hH.2, Matrix.mul_assoc, ← Matrix.mul_assoc (P⁻¹)ᵀ Pᵀ, ← Matrix.transpose_mul, hPinv,
              Matrix.transpose_one, Matrix.one_mul]
          have hq := spectral_symmetrizer_eq_quadricOmega a' b' c' d' hb' hd' hne' Ω' hΩ'_symm hΩ'_M'
          have hsk : skewForm Ω' A' = P.transpose * skewForm (hankelNumerator M w₁ h) A₁ * P := by
            dsimp [Ω', A', skewForm]
            simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.transpose_mul, Matrix.mul_assoc]
            congr 1
            · rw [← Matrix.mul_assoc P P⁻¹, hPinv, Matrix.one_mul]
            · rw [← Matrix.mul_assoc (P⁻¹)ᵀ Pᵀ, ← Matrix.transpose_mul, hPinv, Matrix.transpose_one, Matrix.one_mul]
          refine ⟨Ω' 0 0, Ω' 0 1, Ω' 2 2, Ω' 2 3, ?_⟩
          rw [← hq, hsk]
          exact pfaffian_congruence_general P _ (skewForm_transpose _ A₁ hH.1.eq)
        obtain ⟨Xa, Ya, Za, Ta, ha⟩ := htr h_pos
        obtain ⟨Xb, Yb, Zb, Tb, hb_eq⟩ := htr h_neg
        have hmul_neg :
            pfaffian (skewForm (quadricOmega Xa Ya Za Ta) A') *
            pfaffian (skewForm (quadricOmega Xb Yb Zb Tb) A') < 0 := by
          rw [ha, hb_eq]
          have : P.det * pfaffian (skewForm (hankelNumerator M w₁ h_pos) A₁) *
              (P.det * pfaffian (skewForm (hankelNumerator M w₁ h_neg) A₁)) =
              P.det ^ 2 * (pfaffian (skewForm (hankelNumerator M w₁ h_pos) A₁) *
                pfaffian (skewForm (hankelNumerator M w₁ h_neg) A₁)) := by ring
          rw [this]; exact mul_neg_of_pos_of_neg (sq_pos_of_ne_zero hP) hprod_t
        by_cases hpa : 0 < pfaffian (skewForm (quadricOmega Xa Ya Za Ta) A')
        · exact ⟨Xa, Ya, Za, Ta, hpa⟩
        · exact ⟨Xb, Yb, Zb, Tb, by nlinarith⟩
      obtain ⟨Xp, Yp, Zp, Tp, hpos'⟩ := hex_pos'
      have hnet' := (indefinite_pfaffian_no_simple_root_imp_net_rank_le_one
        a' b' c' d' hb' hd' hne' A' D' hdiv' Xp Yp Zp Tp hpos' hnot8').2
      apply pfaffianNetRankLeOneAt_conj hP
      have hmap_eq : V.map (conjLinear P) =
          Submodule.span ℝ (Set.range (fun i : Fin 4 => ![1, M', A', D'] i)) := by
        rw [← hspan_eq, Submodule.map_span]
        congr 1; ext Y; simp only [Set.mem_image, Set.mem_range, exists_exists_eq_and]
        constructor
        · rintro ⟨i, rfl⟩; refine ⟨i, ?_⟩
          fin_cases i
          · simp [S4, conjLinear, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP)]
          · simp [S4, conjLinear, M', hconj]
          · simp [S4, conjLinear, A']
          · simp [S4, conjLinear, D']
        · rintro ⟨i, rfl⟩; refine ⟨i, ?_⟩
          fin_cases i
          · simp [S4, conjLinear, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP)]
          · simp [S4, conjLinear, M', hconj]
          · simp [S4, conjLinear, A']
          · simp [S4, conjLinear, D']
      rw [hmap_eq, hconj]; exact hnet'

/-! ### Part 4: Non-everywhere-repeated perturbation & Audited Corollary D -/

private theorem charpoly_sq_invariant (M : Mat) (a b : ℝ)
    (hcp : M.charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * a) * Polynomial.X + Polynomial.C (a ^ 2 + b ^ 2)) *
      (Polynomial.X ^ 2 - Polynomial.C (2 * a) * Polynomial.X + Polynomial.C (a ^ 2 + b ^ 2))) :
    64 * charpolyCoeffs M 0 - (4 * charpolyCoeffs M 2 - charpolyCoeffs M 3 ^ 2) ^ 2 = 0 := by
  obtain ⟨hc0, _, hc2, hc3⟩ := charpoly_coeffs_of_two_quadratics M a b a b hcp
  rw [hc0, hc2, hc3]; ring

private theorem exists_simple_division_perturb_of_neg_det
    (M₀ A₀ B : Mat) (hdiv : IsDivisionTriple M₀ A₀) (hB : B.det < 0) :
    ∀ δ : ℝ, 0 < δ → ∃ τ : ℝ, 0 < τ ∧ τ < δ ∧
      IsDivisionTriple ((1 - τ) • M₀ + τ • B) A₀ ∧
      charpolyDisc ((1 - τ) • M₀ + τ • B) ≠ 0 := by
  intro δ hδ
  have hdiv_ev : ∀ᶠ τ : ℝ in 𝓝 (0 : ℝ), IsDivisionTriple ((1 - τ) • M₀ + τ • B) A₀ :=
    ((Continuous.continuousAt (by fun_prop : Continuous fun τ : ℝ => ((1 - τ) • M₀ + τ • B, A₀))).tendsto.mono_right
      (by simp)).eventually (isDivisionTriple_open M₀ A₀ hdiv)
  obtain ⟨δ₁, hδ₁, hball⟩ := Metric.eventually_nhds_iff.mp hdiv_ev
  let δ₀ := min δ δ₁
  have hδ₀ : 0 < δ₀ := lt_min hδ hδ₁
  by_contra! hall
  have hzero_on (τ : ℝ) (hτ0 : 0 < τ) (hτ1 : τ < δ₀) :
      64 * charpolyCoeffs ((1 - τ) • M₀ + τ • B) 0 -
        (4 * charpolyCoeffs ((1 - τ) • M₀ + τ • B) 2 -
          charpolyCoeffs ((1 - τ) • M₀ + τ • B) 3 ^ 2) ^ 2 = 0 := by
    have hdivτ : IsDivisionTriple ((1 - τ) • M₀ + τ • B) A₀ :=
      hball (by rw [Real.dist_eq, sub_zero, abs_of_pos hτ0]; exact lt_of_lt_of_le hτ1 (min_le_right _ _))
    have hdisc0 : charpolyDisc ((1 - τ) • M₀ + τ • B) = 0 :=
      hall τ hτ0 (lt_of_lt_of_le hτ1 (min_le_left _ _)) hdivτ
    have hno : ∀ r : ℝ, (r • (1 : Mat) - ((1 - τ) • M₀ + τ • B)).det ≠ 0 := fun r => by
      have : r • (1 : Mat) - ((1 - τ) • M₀ + τ • B) =
          r • (1 : Mat) + (-1 : ℝ) • ((1 - τ) • M₀ + τ • B) + (0 : ℝ) • A₀ := by module
      rw [this]; exact hdivτ r (-1) 0 (Or.inr (Or.inl (by norm_num)))
    obtain ⟨m₁, m₂, hm₁, hm₂, hcp⟩ := charpoly_factor_two_quadratics _ hno
    have hns (m : ℂ) : Complex.normSq m = m.re ^ 2 + m.im ^ 2 := by simp [Complex.normSq_apply, sq]
    rw [hns m₁, hns m₂] at hcp
    have hd := charpolyDisc_of_two_quadratics _ m₁.re m₁.im m₂.re m₂.im hcp
    rw [hdisc0] at hd
    have heq_m : m₁.re = m₂.re ∧ m₁.im = m₂.im := by
      have hpos1 : (16 * m₁.im ^ 2 * m₂.im ^ 2 : ℝ) ≠ 0 := by positivity
      have hpos2 : ((m₁.re - m₂.re) ^ 2 + (m₁.im + m₂.im) ^ 2) ^ 2 ≠ 0 := by positivity
      have h0a : (16 * m₁.im ^ 2 * m₂.im ^ 2) * ((m₁.re - m₂.re) ^ 2 + (m₁.im - m₂.im) ^ 2) ^ 2 = 0 :=
        (mul_eq_zero.mp hd.symm).resolve_right hpos2
      have h0 : ((m₁.re - m₂.re) ^ 2 + (m₁.im - m₂.im) ^ 2) ^ 2 = 0 :=
        (mul_eq_zero.mp h0a).resolve_left hpos1
      have h0' : (m₁.re - m₂.re) ^ 2 + (m₁.im - m₂.im) ^ 2 = 0 := sq_eq_zero_iff.mp h0
      exact ⟨by nlinarith [sq_nonneg (m₁.re - m₂.re), sq_nonneg (m₁.im - m₂.im)],
        by nlinarith [sq_nonneg (m₁.re - m₂.re), sq_nonneg (m₁.im - m₂.im)]⟩
    rw [← heq_m.1, ← heq_m.2] at hcp
    exact charpoly_sq_invariant _ m₁.re m₁.im hcp
  let L : Matrix (Fin 4) (Fin 4) (Polynomial ℝ) :=
    (1 - Polynomial.X : Polynomial ℝ) • M₀.map Polynomial.C +
      (Polynomial.X : Polynomial ℝ) • B.map Polynomial.C
  let χ := L.charpoly
  let Q : Polynomial ℝ := 64 * χ.coeff 0 - (4 * χ.coeff 2 - χ.coeff 3 ^ 2) ^ 2
  have hQ_eval (τ : ℝ) : Q.eval τ =
      64 * charpolyCoeffs ((1 - τ) • M₀ + τ • B) 0 -
        (4 * charpolyCoeffs ((1 - τ) • M₀ + τ • B) 2 -
          charpolyCoeffs ((1 - τ) • M₀ + τ • B) 3 ^ 2) ^ 2 := by
    have hev : L.map (Polynomial.evalRingHom τ) = (1 - τ) • M₀ + τ • B := by
      ext i j; simp [L]; ring
    have hχ : χ.map (Polynomial.evalRingHom τ) = ((1 - τ) • M₀ + τ • B).charpoly := by
      rw [← hev]; exact (Matrix.charpoly_map L (Polynomial.evalRingHom τ)).symm
    have hck (k : ℕ) : (χ.coeff k).eval τ = ((1 - τ) • M₀ + τ • B).charpoly.coeff k := by
      rw [← hχ, Polynomial.coeff_map]; rfl
    simp only [Q, charpolyCoeffs, Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_pow,
      Polynomial.eval_ofNat, hck]; rfl
  have hQ0 : Q = 0 := by
    by_contra hneQ
    have hinf : (Set.Ioo (0 : ℝ) δ₀).Infinite := Set.Ioo_infinite hδ₀
    have hsub : Set.Ioo (0 : ℝ) δ₀ ⊆ ↑Q.roots.toFinset := fun τ hτ =>
      Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hneQ).mpr (by
        rw [Polynomial.IsRoot, hQ_eval]; exact hzero_on τ hτ.1 hτ.2))
    exact hinf (Q.roots.toFinset.finite_toSet.subset hsub)
  have hQ1 := hQ_eval 1
  rw [hQ0, Polynomial.eval_zero] at hQ1
  simp only [sub_self, zero_smul, one_smul, zero_add] at hQ1
  have hB0 : charpolyCoeffs B 0 = B.det := by
    have h0 := charpoly_eval_eq_det B 0
    simp only [zero_smul, zero_sub, Matrix.det_neg, Fintype.card_fin] at h0
    have h0' : B.charpoly.eval 0 = charpolyCoeffs B 0 :=
      (Polynomial.coeff_zero_eq_eval_zero B.charpoly).symm
    linarith
  rw [hB0] at hQ1
  nlinarith [sq_nonneg (4 * charpolyCoeffs B 2 - charpolyCoeffs B 3 ^ 2)]

private theorem pfaffianNetRankLeOneOnBox_of_slice_equiv (T T' : Tensor3 ℝ 4 4 4) (R : Mat)
    (hR : R.det ≠ 0) (hrel : ∀ k : Fin 4, T' k = ∑ j, R k j • T j)
    (hbox : PfaffianNetRankLeOneOnBox T') :
    PfaffianNetRankLeOneOnBox T := by
  obtain ⟨t₀', ε', hε', hnet'⟩ := hbox
  have hspan : Submodule.span ℝ (Set.range T') = Submodule.span ℝ (Set.range T) := by
    apply le_antisymm
    · refine Submodule.span_le.mpr ?_
      rintro _ ⟨k, rfl⟩; rw [hrel k]
      exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)
    · refine Submodule.span_le.mpr ?_
      rintro _ ⟨j, rfl⟩
      rw [← slice_equiv_inv_sum T T' R hR hrel j]
      exact Submodule.sum_mem _ fun k _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩)
  let t₀ : Fin 4 → ℝ := t₀' ᵥ* R
  have hcont : Continuous (fun t : Fin 4 → ℝ => t ᵥ* R⁻¹) :=
    continuous_pi fun i => by simp only [Matrix.vecMul, dotProduct, Fin.sum_univ_four]; fun_prop
  have hRR : t₀ ᵥ* R⁻¹ = t₀' := by
    simp [t₀, Matrix.vecMul_vecMul, Matrix.mul_nonsing_inv R (isUnit_iff_ne_zero.mpr hR)]
  have hev : ∀ᶠ t : Fin 4 → ℝ in 𝓝 t₀, ∀ i, |(t ᵥ* R⁻¹) i - t₀' i| < ε' := by
    have hopen : IsOpen {s : Fin 4 → ℝ | ∀ i, |s i - t₀' i| < ε'} := by
      have : {s : Fin 4 → ℝ | ∀ i, |s i - t₀' i| < ε'} = ⋂ i : Fin 4, {s | |s i - t₀' i| < ε'} := by
        ext s; simp
      rw [this]; exact isOpen_iInter_of_finite fun i =>
        isOpen_lt (((continuous_apply i).sub continuous_const).abs) continuous_const
    exact (hopen.preimage hcont).mem_nhds (by simp [hRR, hε'])
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.mp hev
  refine ⟨t₀, ε, hε, fun t ht => ?_⟩
  have hdist : dist t t₀ < ε := by
    rw [dist_pi_lt_iff hε]; intro i; simpa [Real.dist_eq] using ht i
  have hleaf : leafMatrix T t = leafMatrix T' (t ᵥ* R⁻¹) := by
    simp only [leafMatrix, hrel, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← Finset.sum_smul]; congr 1
    have hinv : R⁻¹ * R = 1 := Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR)
    have h1 : (t ᵥ* R⁻¹) ᵥ* R = t := by rw [Matrix.vecMul_vecMul, hinv, Matrix.vecMul_one]
    exact (congrFun h1 j).symm
  rw [hleaf, ← hspan]
  exact hnet' (t ᵥ* R⁻¹) (hball hdist)

/-- **Normalized Corollary D dichotomy**: any normalized 4-space `![1, M₀, A₀, D₀]` with
`IsDivisionTriple M₀ A₀` and a negative-determinant slice `B ∈ span {1, M₀, A₀, D₀}`
either satisfies `HasRankLe · 8` or has a rank-≤-1 Pfaffian net on a nonempty open box. -/
public theorem divisionTriple_neg_det_hasRankLe_eight_or_persistent_pfaffian_net
    (M₀ A₀ D₀ : Mat) (hdiv : IsDivisionTriple M₀ A₀)
    (b : Fin 4 → ℝ) (hb : (leafMatrix (fun i => ![1, M₀, A₀, D₀] i) b).det < 0) :
    HasRankLe (fun i : Fin 4 => ![1, M₀, A₀, D₀] i) 8 ∨
      PfaffianNetRankLeOneOnBox (fun i : Fin 4 => ![1, M₀, A₀, D₀] i) := by
  let T : Tensor3 ℝ 4 4 4 := fun i => ![1, M₀, A₀, D₀] i
  let B : Mat := leafMatrix T b
  let δ : ℝ := 1 / (2 * (|b 1| + 1))
  obtain ⟨τ, hτ0, hτδ, hdivτ, hdiscτ⟩ :=
    exists_simple_division_perturb_of_neg_det M₀ A₀ B hdiv hb δ (by positivity)
  let M₁ : Mat := (1 - τ) • M₀ + τ • B
  have hno_real : ∀ r : ℝ, (r • (1 : Mat) - M₁).det ≠ 0 := fun r => by
    have : r • (1 : Mat) - M₁ = r • (1 : Mat) + (-1 : ℝ) • M₁ + (0 : ℝ) • A₀ := by module
    rw [this]; exact hdivτ r (-1) 0 (Or.inr (Or.inl (by norm_num)))
  obtain ⟨a, b', c, d, P, hb', hd', hne', hP, hconj⟩ :=
    exists_spectralBlocks_conj_of_no_real_disc_ne_zero M₁ hno_real hdiscτ
  have hcoeff1_ne : (1 - τ) + τ * b 1 ≠ 0 := by
    have h1 : τ * (|b 1| + 1) < 1 / 2 := by
      have := mul_lt_mul_of_pos_right hτδ (show 0 < |b 1| + 1 by positivity)
      dsimp [δ] at this; field_simp [show (|b 1| + 1 : ℝ) ≠ 0 by positivity] at this; linarith
    have habs : |τ * b 1| ≤ τ * |b 1| := by rw [abs_mul, abs_of_pos hτ0]
    linarith [neg_abs_le (τ * b 1)]
  let R : Mat := !![1, 0, 0, 0; τ * b 0, (1 - τ) + τ * b 1, τ * b 2, τ * b 3; 0, 0, 1, 0; 0, 0, 0, 1]
  have hR_det : R.det ≠ 0 := by
    rw [Matrix.det_succ_row_zero]
    simp [R, Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
    exact hcoeff1_ne
  let T₁ : Tensor3 ℝ 4 4 4 := fun i => ![1, M₁, A₀, D₀] i
  have hrel : ∀ k : Fin 4, T₁ k = ∑ j, R k j • T j := by
    intro k; fin_cases k
    · simp [T₁, T, R, Fin.sum_univ_four]
    · simp [T₁, T, R, M₁, B, leafMatrix, Fin.sum_univ_four, smul_add, smul_smul]; module
    · simp [T₁, T, R, Fin.sum_univ_four]
    · simp [T₁, T, R, Fin.sum_univ_four]
  let T' : Tensor3 ℝ 4 4 4 := fun i => ![1, spectralBlocks a b' c d, P⁻¹ * A₀ * P, P⁻¹ * D₀ * P] i
  have hdiv' : IsDivisionTriple (spectralBlocks a b' c d) (P⁻¹ * A₀ * P) := by
    rw [← hconj]; exact isDivisionTriple_conj M₁ A₀ P hP hdivτ
  rcases simple_divisionTriple_dichotomy a b' c d hb' hd' hne' (P⁻¹ * A₀ * P) (P⁻¹ * D₀ * P) hdiv' with
    h8' | hbox'
  · left
    have hPP : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
    have hundo (X : Mat) : P * (P⁻¹ * X * P) * P⁻¹ = X := by
      simp only [Matrix.mul_assoc, hPP, Matrix.mul_one]
      rw [← Matrix.mul_assoc P P⁻¹, hPP, Matrix.one_mul]
    have h8₁ : HasRankLe T₁ 8 := by
      convert hasRankLe_mul_right P⁻¹ (hasRankLe_mul_left P h8') using 1
      funext i; fin_cases i
      · simp [T₁, hPP]
      · simpa [T₁, ← hconj] using (hundo M₁).symm
      · simpa [T₁] using (hundo A₀).symm
      · simpa [T₁] using (hundo D₀).symm
    convert hasRankLe_slice_map R⁻¹ h8₁ using 1
    funext k; exact (slice_equiv_inv_sum T T₁ R hR_det hrel k).symm
  · right
    apply pfaffianNetRankLeOneOnBox_of_slice_equiv T T₁ R hR_det hrel
    obtain ⟨t₀, ε, hε, hnet'⟩ := hbox'
    refine ⟨t₀, ε, hε, fun t ht => ?_⟩
    apply pfaffianNetRankLeOneAt_conj hP
    have hmap_eq : (Submodule.span ℝ (Set.range T₁)).map (conjLinear P) =
        Submodule.span ℝ (Set.range T') := by
      rw [Submodule.map_span]; congr 1; ext Y
      simp only [Set.mem_image, Set.mem_range, exists_exists_eq_and]
      constructor
      · rintro ⟨i, rfl⟩; refine ⟨i, ?_⟩
        fin_cases i
        · simp [T₁, T', conjLinear, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP)]
        · simp [T₁, T', conjLinear, hconj]
        · simp [T₁, T', conjLinear]
        · simp [T₁, T', conjLinear]
      · rintro ⟨i, rfl⟩; refine ⟨i, ?_⟩
        fin_cases i
        · simp [T₁, T', conjLinear, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP)]
        · simp [T₁, T', conjLinear, hconj]
        · simp [T₁, T', conjLinear]
        · simp [T₁, T', conjLinear]
    have hleaf_eq : P⁻¹ * leafMatrix T₁ t * P = leafMatrix T' t := by
      simp only [leafMatrix, Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_smul, Matrix.smul_mul]
      refine Finset.sum_congr rfl fun i _ => ?_
      fin_cases i
      · simp [T₁, T', Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP)]
      · simp [T₁, T', hconj]
      · simp [T₁, T']
      · simp [T₁, T']
    rw [hmap_eq, hleaf_eq]; exact hnet' t ht

/-- **Audited R57 Corollary D (with R42 Prop. 4.1 + R35 Thm. 2 + R34 Lemma 7)**:
if `T : Tensor3 ℝ 4 4 4` has no 4R line, satisfies the Proposition O hypotheses for
`f x = -(leafMatrix T x).det` with a negative-determinant slice `b` (`(leafMatrix T b).det < 0`)
and finitely many exterior zero rays `S`, then EITHER `HasRankLe T 8` OR after left
normalization by an invertible slice `L` (giving `1 ∈ span (range (L * T ·))`), the
Pfaffian net has rank ≤ 1 on a nonempty open box (`PfaffianNetRankLeOneOnBox`), the
exact hypothesis of Theorem K. -/
public theorem ovaloid_finite_exterior_zeros_hasRankLe_eight_or_persistent_pfaffian_net
    (T : Tensor3 ℝ 4 4 4)
    (hno : ¬ Has4RLine (fun x => -(leafMatrix T x).det))
    (hplane : NoNonnegativePositiveLine (fun x => -(leafMatrix T x).det))
    (hgeneric : HasGenericTransversalLine (fun x => -(leafMatrix T x).det))
    {b : Space} (hb : (leafMatrix T b).det < 0)
    {S : Finset Space} (hS : CoversExteriorZeroRays (fun x => -(leafMatrix T x).det) b S) :
    HasRankLe T 8 ∨
      ∃ L : Mat, L.det ≠ 0 ∧
        (1 : Mat) ∈ Submodule.span ℝ (Set.range (fun k => L * T k)) ∧
        PfaffianNetRankLeOneOnBox (fun k => L * T k) := by
  obtain ⟨φ, hφ_ne, hφ_pos⟩ :=
    exists_strict_pos_division_hyperplane_of_finite_exterior_zeros T hno hplane hgeneric hb hS
  obtain ⟨L, R, M, A, D, hL_det, hL_pos, hR_det, hdiv, hrel⟩ :=
    exists_normalized_divisionTriple_of_division_hyperplane T φ hφ_ne
      (fun x hx hx0 => (hφ_pos x hx hx0).ne') hφ_pos
  let T' : Tensor3 ℝ 4 4 4 := fun k => ![1, M, A, D] k
  let b' : Fin 4 → ℝ := b ᵥ* R⁻¹
  have hb'_det : (leafMatrix T' b').det < 0 := by
    have hleaf : leafMatrix T' b' = L * leafMatrix T b := by
      dsimp only [T', leafMatrix]
      simp only [hrel, Finset.smul_sum, smul_smul, Matrix.mul_sum, Matrix.mul_smul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [← Finset.sum_smul]; congr 1
      have h1 : b' ᵥ* R = b := by
        simp [b', Matrix.vecMul_vecMul, Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR_det)]
      exact congrFun h1 j
    rw [hleaf, Matrix.det_mul]
    exact mul_neg_of_pos_of_neg hL_pos hb
  rcases divisionTriple_neg_det_hasRankLe_eight_or_persistent_pfaffian_net M A D hdiv b' hb'_det with
    h8' | hbox'
  · left
    have hLT8 : HasRankLe (fun k => L * T k) 8 := by
      convert hasRankLe_slice_map R⁻¹ h8' using 1
      funext k; exact (slice_equiv_inv_sum (fun j => L * T j) T' R hR_det hrel k).symm
    convert hasRankLe_mul_left L⁻¹ hLT8 using 1
    funext k; simp [← Matrix.mul_assoc, Matrix.nonsing_inv_mul L (isUnit_iff_ne_zero.mpr hL_det)]
  · right
    refine ⟨L, hL_det, ?_, pfaffianNetRankLeOneOnBox_of_slice_equiv (fun k => L * T k) T' R hR_det hrel hbox'⟩
    have h1 : (1 : Mat) = ∑ j, R 0 j • (L * T j) := hrel 0
    rw [h1]
    exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)

/-- **Composition with Theorem K**: any Theorem K closure sending open-box Pfaffian-net
persistence on a normalized `1 ∈ span (range T')` slice space to `HasRankLe T' 8`
immediately yields `HasRankLe T 8` for every ovaloid tensor with finitely many exterior
zero rays. -/
public theorem ovaloid_finite_exterior_zeros_hasRankLe_eight_of_theoremK
    (T : Tensor3 ℝ 4 4 4)
    (hno : ¬ Has4RLine (fun x => -(leafMatrix T x).det))
    (hplane : NoNonnegativePositiveLine (fun x => -(leafMatrix T x).det))
    (hgeneric : HasGenericTransversalLine (fun x => -(leafMatrix T x).det))
    {b : Space} (hb : (leafMatrix T b).det < 0)
    {S : Finset Space} (hS : CoversExteriorZeroRays (fun x => -(leafMatrix T x).det) b S)
    (hK : ∀ T' : Tensor3 ℝ 4 4 4,
      (1 : Mat) ∈ Submodule.span ℝ (Set.range T') →
      PfaffianNetRankLeOneOnBox T' → HasRankLe T' 8) :
    HasRankLe T 8 := by
  rcases ovaloid_finite_exterior_zeros_hasRankLe_eight_or_persistent_pfaffian_net
      T hno hplane hgeneric hb hS with h8 | ⟨L, hL, h1, hbox⟩
  · exact h8
  · have hLT8 := hK (fun k => L * T k) h1 hbox
    convert hasRankLe_mul_left L⁻¹ hLT8 using 1
    funext k; simp [← Matrix.mul_assoc, Matrix.nonsing_inv_mul L (isUnit_iff_ne_zero.mpr hL)]

end Maxrank444.Real.OvaloidCorollaryD
