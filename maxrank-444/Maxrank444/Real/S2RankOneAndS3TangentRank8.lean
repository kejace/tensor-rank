module

public import Maxrank444.Real.S2EllipticAndS3SplitCoreRank8
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Filter Set
open scoped Topology

private theorem root_of_sign_change {f : ℝ → ℝ} (hf : Continuous f)
    {a b : ℝ} (hab : a < b) (hs : f a * f b < 0) :
    ∃ r ∈ Ioo a b, f r = 0 := by
  have hn : f a ≠ 0 ∧ f b ≠ 0 := ⟨by intro h; simp [h] at hs, by intro h; simp [h] at hs⟩
  have hr : ∃ r ∈ Icc a b, f r = 0 := by
    rcases mul_neg_iff.mp hs with h | h
    · exact intermediate_value_Icc' hab.le hf.continuousOn ⟨h.2.le, h.1.le⟩
    · exact intermediate_value_Icc hab.le hf.continuousOn ⟨h.1.le, h.2.le⟩
  obtain ⟨r, hr, hz⟩ := hr
  exact ⟨r, ⟨lt_of_le_of_ne hr.1 (fun h ↦ hn.1 (h ▸ hz)),
    lt_of_le_of_ne hr.2 (fun h ↦ hn.2 (h ▸ hz))⟩, hz⟩

/-- A strict limiting sign change persists and supplies an interior root. -/
public theorem exists_root_of_tendsto_sign_change
    (f : ℝ → ℝ → ℝ) (hf : ∀ H, Continuous (f H))
    {a b u v : ℝ} (hab : a < b)
    (ha : Tendsto (fun H ↦ f H a) atTop (𝓝 u))
    (hb : Tendsto (fun H ↦ f H b) atTop (𝓝 v)) (huv : u * v < 0) :
    ∀ᶠ H in atTop, ∃ r ∈ Ioo a b, f H r = 0 := by
  filter_upwards [(ha.mul hb).eventually (isOpen_Iio.mem_nhds huv)] with H hH
  exact root_of_sign_change (hf H) hab hH

private theorem eventually_root_near
    (f : ℝ → ℝ → ℝ) (hf : ∀ H, Continuous (f H))
    (g k : ℝ → ℝ) (r : ℝ) (hk : ContinuousAt k r) (hkr : k r ≠ 0)
    (hg : ∀ z, g z = (z-r) * k z)
    (hl : ∀ z, Tendsto (fun H ↦ f H z) atTop (𝓝 (g z)))
    {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ H in atTop, ∃ z, |z-r| < δ ∧ f H z = 0 := by
  have hp : ∀ᶠ z in 𝓝 r, 0 < k z * k r :=
    (hk.tendsto.mul_const (k r)).eventually
      (isOpen_Ioi.mem_nhds (mul_self_pos.mpr hkr))
  obtain ⟨η, hη, hηk⟩ := Metric.eventually_nhds_iff.mp hp
  let e := min δ η / 2
  have he : 0 < e := by dsimp [e]; positivity
  have heδ : e < δ := by dsimp [e]; have := min_le_left δ η; linarith
  have heη : e < η := by dsimp [e]; have := min_le_right δ η; linarith
  have hL : 0 < k (r-e) * k r := hηk (by simpa [Real.dist_eq, abs_of_pos he] using heη)
  have hR : 0 < k (r+e) * k r := hηk (by simpa [Real.dist_eq, abs_of_pos he] using heη)
  have hLR : 0 < k (r-e) * k (r+e) := by
    rcases lt_or_gt_of_ne hkr with h | h
    · have h1 : k (r-e) < 0 := by nlinarith
      have h2 : k (r+e) < 0 := by nlinarith
      exact mul_pos_of_neg_of_neg h1 h2
    · have h1 : 0 < k (r-e) := by nlinarith
      have h2 : 0 < k (r+e) := by nlinarith
      exact mul_pos h1 h2
  have hs : g (r-e) * g (r+e) < 0 := by
    rw [hg, hg]
    have hid : (r-e-r) * k (r-e) * ((r+e-r) * k (r+e)) =
        -(e^2 * (k (r-e) * k (r+e))) := by ring
    rw [hid]; exact neg_neg_of_pos (mul_pos (sq_pos_of_pos he) hLR)
  filter_upwards [exists_root_of_tendsto_sign_change f hf
    (show r-e < r+e by linarith) (hl _) (hl _) hs] with H hH
  obtain ⟨z, hz, hzero⟩ := hH
  exact ⟨z, abs_lt.mpr ⟨by linarith [hz.1], by linarith [hz.2]⟩, hzero⟩

private theorem quadratic_split (a b c : ℝ) (ha : a ≠ 0)
    (hd : 0 < b^2 - 4*a*c) :
    ∃ r s : ℝ, r < s ∧ ∀ z, a*z^2+b*z+c = a*(z-r)*(z-s) := by
  let q := Real.sqrt (b^2 - 4*a*c)
  have hq : 0 < q := Real.sqrt_pos.mpr hd
  have hq2 : q^2 = b^2 - 4*a*c := Real.sq_sqrt hd.le
  have hid (z : ℝ) : a*z^2+b*z+c =
      a*(z-((-b-q)/(2*a)))*(z-((-b+q)/(2*a))) := by
    field_simp
    nlinarith
  by_cases hp : 0 < a
  · exact ⟨(-b-q)/(2*a), (-b+q)/(2*a),
      (div_lt_div_iff_of_pos_right (by positivity)).mpr (by linarith), hid⟩
  · refine ⟨(-b+q)/(2*a), (-b-q)/(2*a), ?_, ?_⟩
    · apply (div_lt_div_right_of_neg (show 2*a < 0 by rcases ha.lt_or_gt with h|h <;> linarith)).mpr
      linarith
    · intro z; rw [hid]; ring

private theorem two_scale_roots
    (p f F : ℝ → ℝ → ℝ) (hf : ∀ H, Continuous (f H))
    (hF : ∀ H, Continuous (F H))
    (g k₁ k₂ q l₁ l₂ : ℝ → ℝ) (r₁ r₂ s₁ s₂ : ℝ)
    (hr : r₁ < r₂) (hs : s₁ < s₂) (hr₁ : r₁ ≠ 0) (hr₂ : r₂ ≠ 0)
    (hk₁ : ContinuousAt k₁ r₁) (hk₂ : ContinuousAt k₂ r₂)
    (hl₁ : ContinuousAt l₁ s₁) (hl₂ : ContinuousAt l₂ s₂)
    (hn₁ : k₁ r₁ ≠ 0) (hn₂ : k₂ r₂ ≠ 0)
    (hm₁ : l₁ s₁ ≠ 0) (hm₂ : l₂ s₂ ≠ 0)
    (hg₁ : ∀ z, g z = (z-r₁)*k₁ z) (hg₂ : ∀ z, g z = (z-r₂)*k₂ z)
    (hq₁ : ∀ z, q z = (z-s₁)*l₁ z) (hq₂ : ∀ z, q z = (z-s₂)*l₂ z)
    (hg : ∀ z, Tendsto (fun H ↦ f H z) atTop (𝓝 (g z)))
    (hq : ∀ z, Tendsto (fun H ↦ F H z) atTop (𝓝 (q z)))
    (hz : ∀ᶠ H in atTop, ∀ z, f H z = 0 → p H z = 0)
    (hZ : ∀ᶠ H in atTop, ∀ z, F H z = 0 → p H (z/H) = 0) :
    ∀ᶠ H in atTop, ∃ d : Fin 4 → ℝ, Function.Injective d ∧ ∀ i, p H (d i) = 0 := by
  let δ := min (min |r₁| |r₂|) (min (r₂-r₁) (s₂-s₁)) / 4
  have hδ : 0 < δ := by dsimp [δ]; positivity
  have hd₁ : 4*δ ≤ |r₁| := by dsimp [δ]; linarith [min_le_left (min |r₁| |r₂|) (min (r₂-r₁) (s₂-s₁)), min_le_left |r₁| |r₂|]
  have hd₂ : 4*δ ≤ |r₂| := by dsimp [δ]; linarith [min_le_left (min |r₁| |r₂|) (min (r₂-r₁) (s₂-s₁)), min_le_right |r₁| |r₂|]
  have hdr : 4*δ ≤ r₂-r₁ := by dsimp [δ]; linarith [min_le_right (min |r₁| |r₂|) (min (r₂-r₁) (s₂-s₁)), min_le_left (r₂-r₁) (s₂-s₁)]
  have hds : 4*δ ≤ s₂-s₁ := by dsimp [δ]; linarith [min_le_right (min |r₁| |r₂|) (min (r₂-r₁) (s₂-s₁)), min_le_right (r₂-r₁) (s₂-s₁)]
  let C := |s₁|+|s₂|+δ
  have hlim : Tendsto (fun H : ℝ ↦ H⁻¹*C) atTop (𝓝 0) := by
    simpa using tendsto_inv_atTop_zero.mul_const C
  filter_upwards [eventually_root_near f hf g k₁ r₁ hk₁ hn₁ hg₁ hg hδ,
    eventually_root_near f hf g k₂ r₂ hk₂ hn₂ hg₂ hg hδ,
    eventually_root_near F hF q l₁ s₁ hl₁ hm₁ hq₁ hq hδ,
    eventually_root_near F hF q l₂ s₂ hl₂ hm₂ hq₂ hq hδ,
    hz, hZ, eventually_gt_atTop (0 : ℝ),
    hlim.eventually (isOpen_Iio.mem_nhds hδ)] with H h₁ h₂ h₃ h₄ hz hZ hH hC
  obtain ⟨u, hu, hpu⟩ := h₁
  obtain ⟨v, hv, hpv⟩ := h₂
  obtain ⟨x, hx, hpx⟩ := h₃
  obtain ⟨y, hy, hpy⟩ := h₄
  have huv : u < v := by have := abs_lt.mp hu; have := abs_lt.mp hv; linarith
  have hxy : x/H < y/H := by
    apply (div_lt_div_iff_of_pos_right hH).mpr
    have := abs_lt.mp hx; have := abs_lt.mp hy; linarith
  have hu' : δ < |u| := by
    have := abs_sub_le r₁ u 0
    simp only [sub_zero, abs_sub_comm r₁ u] at this
    linarith
  have hv' : δ < |v| := by
    have := abs_sub_le r₂ v 0
    simp only [sub_zero, abs_sub_comm r₂ v] at this
    linarith
  have small (z s : ℝ) (hz : |z-s| < δ) (hss : |s| ≤ |s₁|+|s₂|) : |z/H| < δ := by
    have hzC : |z| < C := by
      have := abs_sub_le z s 0
      simp only [sub_zero] at this
      dsimp [C]; linarith
    rw [abs_div, abs_of_pos hH]
    calc |z| / H < C / H := (div_lt_div_iff_of_pos_right hH).mpr hzC
         _ < δ := by simpa [div_eq_mul_inv, mul_comm] using hC
  have hx' := small x s₁ hx (by linarith [abs_nonneg s₂])
  have hy' := small y s₂ hy (by linarith [abs_nonneg s₁])
  have ux : u ≠ x/H := by intro h; rw [h] at hu'; linarith
  have uy : u ≠ y/H := by intro h; rw [h] at hu'; linarith
  have vx : v ≠ x/H := by intro h; rw [h] at hv'; linarith
  have vy : v ≠ y/H := by intro h; rw [h] at hv'; linarith
  refine ⟨![u,v,x/H,y/H], ?_, ?_⟩
  · intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all
  · intro i; fin_cases i <;> first | exact hz _ hpu | exact hz _ hpv | exact hZ _ hpx | exact hZ _ hpy

private theorem rank_of_roots (T : Tensor3 ℝ 4 4 4)
    (G M : Matrix (Fin 4) (Fin 4) ℝ)
    (hG : G ∈ Submodule.span ℝ (Set.range T))
    (hM : M ∈ Submodule.span ℝ (Set.range T)) (hg : G.det ≠ 0)
    (d : Fin 4 → ℝ) (hd : Function.Injective d)
    (hr : ∀ i, (d i • G - M).det = 0) : HasRankLe T 8 := by
  have hscalar (t : ℝ) : M ≠ t • G := by
    intro he
    have hh (i : Fin 4) : d i = t := by
      have hi := hr i
      rw [he, ← sub_smul, Matrix.det_smul] at hi
      simp only [Fintype.card_fin] at hi
      exact sub_eq_zero.mp ((pow_eq_zero_iff (by decide : (4 : ℕ) ≠ 0)).mp ((mul_eq_zero.mp hi).resolve_right hg))
    exact (by decide : (0 : Fin 4) ≠ 1) (hd ((hh 0).trans (hh 1).symm))
  have hli : LinearIndependent ℝ (![G,M] : Fin 2 → Matrix (Fin 4) (Fin 4) ℝ) := by
    rw [linearIndependent_fin2]
    change M ≠ 0 ∧ ∀ t : ℝ, t • M ≠ G
    refine ⟨by simpa using hscalar 0, ?_⟩
    intro t ht
    by_cases htz : t = 0
    · exact hg (by rw [← ht, htz, zero_smul, Matrix.det_zero])
    · exact hscalar t⁻¹ (by rw [← ht, smul_smul, inv_mul_cancel₀ htz, one_smul])
  exact real_four_distinct_pencil_roots_in_span_hasRankLe_eight T G M hG hM hli hg d hd hr

/-- R18 Theorem 6.1. A genuinely quadratic split corner closes at eight.
The factorization hypothesis expresses precisely the two distinct real roots. -/
public theorem s2_rankOneCorner_splitQuad_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (P Q R U Pm Qm Rm : S2Matrix)
    (hS : s2Slice ∈ Submodule.span ℝ (Set.range T))
    (hG : doubletBlocks P Q R U ∈ Submodule.span ℝ (Set.range T))
    (hM : doubletBlocks Pm Qm Rm 0 ∈ Submodule.span ℝ (Set.range T))
    (hU : U.det = 0) (hd : Qm.det * Rm.det ≠ 0)
    (h₀ : s2CornerQuadratic Q R U Qm Rm 0 ≠ 0)
    (ha : (Q * U.adjugate * R).trace ≠ 0)
    (hsplit : ∃ r₁ r₂ : ℝ, r₁ < r₂ ∧ ∀ z,
      s2CornerQuadratic Q R U Qm Rm z =
        (Q * U.adjugate * R).trace * (z-r₁) * (z-r₂)) : HasRankLe T 8 := by
  obtain ⟨r₁,r₂,hr,hfac⟩ := hsplit
  let d := Qm.det * Rm.det
  let a := (Q * U.adjugate * R).trace
  let h := s2CornerQuadratic Q R U Qm Rm
  let σ := d / h 0
  have hσ : σ ≠ 0 := div_ne_zero hd h₀
  have hσ₀ : σ * h 0 = d := div_mul_cancel₀ d h₀
  have hr₁ : r₁ ≠ 0 := by intro he; have := hfac 0; simp [he] at this; exact h₀ this
  have hr₂ : r₂ ≠ 0 := by intro he; have := hfac 0; simp [he] at this; exact h₀ this
  let p := fun H z ↦ s2CornerQuartic P Q R U Pm Qm Rm (σ*H^2) z
  let f := fun H z ↦ H⁻¹^2 * s2CornerQuartic P Q R U Pm Qm Rm 0 z - σ*z^2*h z
  let F := fun H z ↦ s2CornerQuartic P Q R U Pm Qm Rm 0 (H⁻¹*z) - σ*z^2*h (H⁻¹*z)
  have hf : ∀ H, Continuous (f H) := by intro H; unfold f h s2CornerQuartic s2CornerQuadratic doubletBlocks; fun_prop
  have hF : ∀ H, Continuous (F H) := by intro H; unfold F h s2CornerQuartic s2CornerQuadratic doubletBlocks; fun_prop
  have hfl (z : ℝ) : Tendsto (fun H ↦ f H z) atTop (𝓝 (-σ*z^2*h z)) := by
    simpa [f] using ((tendsto_inv_atTop_zero.pow 2).mul_const
      (s2CornerQuartic P Q R U Pm Qm Rm 0 z)).sub_const (σ*z^2*h z)
  have hFl (z : ℝ) : Tendsto (fun H ↦ F H z) atTop (𝓝 (d-σ*z^2*h 0)) :=
    (s2_rankOneCorner_local_limit P Q R U Pm Qm Rm σ z).comp tendsto_inv_atTop_zero
  have hz : ∀ᶠ H in atTop, ∀ z, f H z = 0 → p H z = 0 := by
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH z hz
    have he : H^2 * f H z = p H z := by
      dsimp [f, p]
      rw [s2_rankOneCorner_quartic_identity _ _ _ _ _ _ _ hU (σ*H^2) z]
      field_simp [ne_of_gt hH]
      ring
    rw [← he, hz, mul_zero]
  have hZ : ∀ᶠ H in atTop, ∀ z, F H z = 0 → p H (z/H) = 0 := by
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH z hz
    have hi : σ * H^2 = σ / (H⁻¹)^2 := by field_simp
    dsimp [p]
    rw [hi, show z/H = H⁻¹*z by ring,
      s2_rankOneCorner_local_rescaling _ _ _ _ _ _ _ hU σ z H⁻¹ (inv_ne_zero (ne_of_gt hH))]
    exact hz
  have hroots := two_scale_roots p f F hf hF
    (fun z ↦ -σ*z^2*h z) (fun z ↦ -σ*z^2*a*(z-r₂)) (fun z ↦ -σ*z^2*a*(z-r₁))
    (fun z ↦ d-σ*z^2*h 0) (fun z ↦ -d*(z-1)) (fun z ↦ -d*(z+1))
    r₁ r₂ (-1) 1 hr (by norm_num) hr₁ hr₂
    (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
    (by dsimp; exact mul_ne_zero (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr hσ) (pow_ne_zero _ hr₁)) ha) (sub_ne_zero.mpr hr.ne))
    (by dsimp; exact mul_ne_zero (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr hσ) (pow_ne_zero _ hr₂)) ha) (sub_ne_zero.mpr hr.ne'))
    (by dsimp; exact mul_ne_zero (neg_ne_zero.mpr hd) (by norm_num))
    (by dsimp; exact mul_ne_zero (neg_ne_zero.mpr hd) (by norm_num))
    (by intro z; rw [show h z = a*(z-r₁)*(z-r₂) from hfac z]; ring)
    (by intro z; rw [show h z = a*(z-r₁)*(z-r₂) from hfac z]; ring)
    (by intro z; nlinarith [hσ₀]) (by intro z; nlinarith [hσ₀]) hfl hFl hz hZ
  let D₀ := (doubletBlocks P Q R U).det
  have hlim : Tendsto (fun H : ℝ ↦ H⁻¹^2*D₀-σ*a) atTop (𝓝 (-σ*a)) := by
    simpa using ((tendsto_inv_atTop_zero.pow 2).mul_const D₀).sub_const (σ*a)
  have hreg := hlim.eventually (eventually_ne_nhds (mul_ne_zero (neg_ne_zero.mpr hσ) ha))
  obtain ⟨H,hroots,hreg,hH⟩ := (hroots.and (hreg.and (eventually_gt_atTop (0 : ℝ)))).exists
  obtain ⟨roots, hinj, hroot⟩ := hroots
  let G := doubletBlocks (P+(σ*H^2) • 1) Q R U
  have hGeq : G = doubletBlocks P Q R U + (σ*H^2) • s2Slice := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [G, doubletBlocks, s2Slice]
  have hdet : G.det ≠ 0 := by
    rw [show G.det = D₀-σ*H^2*a from s2_rankOneCorner_regular_identity P Q R U hU (σ*H^2)]
    intro he
    apply hreg
    have hi : H⁻¹^2 * (D₀-σ*H^2*a) = H⁻¹^2*D₀-σ*a := by field_simp
    rw [← hi, he, mul_zero]
  apply rank_of_roots T G (doubletBlocks Pm Qm Rm 0)
    (by rw [hGeq]; exact Submodule.add_mem _ hG (Submodule.smul_mem _ _ hS)) hM hdet roots hinj
  intro i
  convert hroot i using 1
  dsimp [p, s2CornerQuartic]
  congr 1
  ext j k; fin_cases j <;> fin_cases k <;>
    simp [G, doubletBlocks] <;> ring

private theorem tangent_pair_rank
    (T : Tensor3 ℝ 4 4 4) (Bx By : Matrix (Fin 3) (Fin 3) ℝ)
    (x y v w : Fin 3 → ℝ)
    (hS : s3TangentSlice ∈ Submodule.span ℝ (Set.range T))
    (hx : s3Bordered Bx x v ∈ Submodule.span ℝ (Set.range T))
    (hy : s3Bordered By y w ∈ Submodule.span ℝ (Set.range T))
    (hopp : (v ⬝ᵥ x) * (w ⬝ᵥ y) < 0)
    (hD : 0 < ((v ⬝ᵥ x)*Bx.trace-v ⬝ᵥ (Bx *ᵥ x))^2 +
      4*(v ⬝ᵥ x)*(s3Bordered Bx x v).det) : HasRankLe T 8 := by
  let c := v ⬝ᵥ x
  let a := c*Bx.trace-v ⬝ᵥ (Bx *ᵥ x)
  let d := (s3Bordered Bx x v).det
  have hc : c ≠ 0 := by intro he; change c * _ < 0 at hopp; simp [he] at hopp
  have ht : ∃ t : ℝ, (s3Bordered (Bx+t • 1) x v).det ≠ 0 := by
    by_contra! hn
    have h0 := hn 0; have h1 := hn 1; have h2 := hn 2
    rw [s3_tangent_determinant] at h0 h1 h2
    change -c*0^2-a*0+d = 0 at h0
    change -c*1^2-a*1+d = 0 at h1
    change -c*2^2-a*2+d = 0 at h2
    apply hc; nlinarith
  obtain ⟨t,ht⟩ := ht
  let G := s3Bordered (Bx+t • 1) x v
  let A := G.det
  let b := 2*c*t+a
  have hA : A = -c*t^2-a*t+d := s3_tangent_determinant Bx x v t
  have hdisc : 0 < b^2-4*A*(-c) := by dsimp [b]; rw [hA]; change 0 < a^2+4*c*d at hD; nlinarith
  obtain ⟨r₁,r₂,hr,hfac⟩ := quadratic_split A b (-c) ht hdisc
  have hr₁ : r₁ ≠ 0 := by intro he; have hh := hfac 0; simp [he] at hh; exact hc (by linarith)
  have hr₂ : r₂ ≠ 0 := by intro he; have hh := hfac 0; simp [he] at hh; exact hc (by linarith)
  let k := v ⬝ᵥ y + w ⬝ᵥ x
  let e := w ⬝ᵥ y
  have hdisc' : 0 < k^2-4*(-c)*(-e) := by change c*e < 0 at hopp; nlinarith [sq_nonneg k]
  obtain ⟨s₁,s₂,hs,hfac'⟩ := quadratic_split (-c) k (-e) (neg_ne_zero.mpr hc) hdisc'
  have hq (z : ℝ) : -((z • v-w) ⬝ᵥ (z • x-y)) = (-c)*z^2+k*z-e := by
    dsimp [c,k,e]; simp [dotProduct, Fin.sum_univ_three]; ring
  have hp (z : ℝ) : (z • G-s3TangentSlice).det = z^2*(A*z^2+b*z-c) := by
    by_cases hz : z = 0
    · subst z
      norm_num [s3TangentSlice, Matrix.det_diagonal, Fin.prod_univ_four]
    · have hm : z • G-s3TangentSlice =
          z • s3Bordered (Bx+(t-z⁻¹) • 1) x v := by
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [G,s3Bordered,s3TangentSlice] <;> field_simp <;> ring
      rw [hm, Matrix.det_smul, s3_tangent_determinant]
      change z^4*(-c*(t-z⁻¹)^2-a*(t-z⁻¹)+d) = z^2*(A*z^2+b*z-c)
      rw [hA]; dsimp [b]; field_simp; ring
  let p := fun (H z : ℝ) ↦ (z • G-(s3TangentSlice+H⁻¹ • s3Bordered By y w)).det
  let F := fun (H z : ℝ) ↦ (s3Bordered ((H⁻¹*z*t-1) • 1+H⁻¹ • (z • Bx-By))
    (z • x-y) (z • v-w)).det
  have hf : ∀ H, Continuous (p H) := by intro H; dsimp [p]; fun_prop
  have hF : ∀ H, Continuous (F H) := by intro H; dsimp [F]; unfold s3Bordered; fun_prop
  have hpl (z : ℝ) : Tendsto (fun H ↦ p H z) atTop (𝓝 (z^2*(A*z^2+b*z-c))) := by
    have hcont : Continuous (fun ε : ℝ ↦ (z • G-(s3TangentSlice+ε • s3Bordered By y w)).det) := by fun_prop
    simpa only [p, Function.comp_def, zero_smul, add_zero, hp] using hcont.continuousAt.tendsto.comp tendsto_inv_atTop_zero
  have hFl (z : ℝ) : Tendsto (fun H ↦ F H z) atTop (𝓝 ((-c)*z^2+k*z-e)) := by
    simpa only [F, Function.comp_def, hq] using (s3_tangent_local_limit Bx By x y v w t z).comp tendsto_inv_atTop_zero
  have hZ : ∀ᶠ H in atTop, ∀ z, F H z = 0 → p H (z/H) = 0 := by
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH z hz
    dsimp [p]
    rw [show z/H = H⁻¹*z by ring, s3_tangent_local_rescaling]
    change H⁻¹^2 * F H z = 0
    rw [hz,mul_zero]
  have hroots := two_scale_roots p p F hf hF
    (fun z ↦ z^2*(A*z^2+b*z-c)) (fun z ↦ z^2*A*(z-r₂)) (fun z ↦ z^2*A*(z-r₁))
    (fun z ↦ (-c)*z^2+k*z-e) (fun z ↦ -c*(z-s₂)) (fun z ↦ -c*(z-s₁))
    r₁ r₂ s₁ s₂ hr hs hr₁ hr₂
    (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
    (by dsimp; exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ hr₁) ht) (sub_ne_zero.mpr hr.ne))
    (by dsimp; exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ hr₂) ht) (sub_ne_zero.mpr hr.ne'))
    (by dsimp; exact mul_ne_zero (neg_ne_zero.mpr hc) (sub_ne_zero.mpr hs.ne))
    (by dsimp; exact mul_ne_zero (neg_ne_zero.mpr hc) (sub_ne_zero.mpr hs.ne'))
    (by intro z; rw [sub_eq_add_neg, hfac]; ring) (by intro z; rw [sub_eq_add_neg, hfac]; ring)
    (by intro z; rw [show -c*z^2+k*z-e = (-c)*z^2+k*z+(-e) by ring, hfac']; ring)
    (by intro z; rw [show -c*z^2+k*z-e = (-c)*z^2+k*z+(-e) by ring, hfac']; ring)
    hpl hFl (Eventually.of_forall (fun _ _ h ↦ h)) hZ
  obtain ⟨H,roots,hinj,hroot⟩ := hroots.exists
  have hGeq : G = s3Bordered Bx x v+t • s3TangentSlice := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [G,s3Bordered,s3TangentSlice]
  exact rank_of_roots T G (s3TangentSlice+H⁻¹ • s3Bordered By y w)
    (by rw [hGeq]; exact Submodule.add_mem _ hx (Submodule.smul_mem _ _ hS))
    (Submodule.add_mem _ hS (Submodule.smul_mem _ _ hy)) ht roots hinj hroot

private theorem pairing_nonzero_in_positive_region (C : Matrix (Fin 3) (Fin 3) ℝ)
    (g : (Fin 3 → ℝ) → ℝ) (hg : Continuous g)
    (hc : ∃ b, (C *ᵥ b) ⬝ᵥ b ≠ 0) (hpos : ∃ a, 0 < g a) :
    ∃ x, (C *ᵥ x) ⬝ᵥ x ≠ 0 ∧ 0 < g x := by
  obtain ⟨b,hb⟩ := hc
  obtain ⟨a,ha⟩ := hpos
  let p : Polynomial ℝ := Polynomial.C ((C *ᵥ a) ⬝ᵥ a) +
    Polynomial.X * Polynomial.C ((C *ᵥ a) ⬝ᵥ b + (C *ᵥ b) ⬝ᵥ a) +
    Polynomial.X^2 * Polynomial.C ((C *ᵥ b) ⬝ᵥ b)
  have hp : p ≠ 0 := by
    intro hz
    have he := congrArg (fun q : Polynomial ℝ ↦ q.coeff 2) hz
    simp [p] at he
    exact hb he
  have hev (t : ℝ) : p.eval t = (C *ᵥ (a+t • b)) ⬝ᵥ (a+t • b) := by
    simp [p, dotProduct, Matrix.mulVec, Fin.sum_univ_three]; ring
  have he : ∀ᶠ t in 𝓝 (0 : ℝ), 0 < g (a+t • b) := by
    have hf : Continuous (fun t : ℝ ↦ g (a+t • b)) := by fun_prop
    exact hf.continuousAt.eventually (isOpen_Ioi.mem_nhds (by simpa using ha))
  obtain ⟨δ,hδ,hδg⟩ := Metric.eventually_nhds_iff.mp he
  have hi : (Ioo (-δ) δ).Infinite := Set.Ioo_infinite (by linarith)
  obtain ⟨t,ht,hn⟩ := (hi.sdiff (Polynomial.finite_setOfPred_isRoot hp)).nonempty
  refine ⟨a+t • b, (hev t) ▸ hn, hδg ?_⟩
  rw [Real.dist_eq, sub_zero, abs_lt]; exact ht

/-- R18 Theorem 3.1: an indefinite tangent pairing and a positive directional
sextic give a regular pencil with four distinct real roots. -/
public theorem s3_tangent_indefinite_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (B : (Fin 3 → ℝ) →ₗ[ℝ] Matrix (Fin 3) (Fin 3) ℝ)
    (C : Matrix (Fin 3) (Fin 3) ℝ)
    (hS : s3TangentSlice ∈ Submodule.span ℝ (Set.range T))
    (hA : ∀ x, s3Bordered (B x) x (C *ᵥ x) ∈ Submodule.span ℝ (Set.range T))
    (hindef : (∃ x, 0 < (C *ᵥ x) ⬝ᵥ x) ∧ (∃ y, (C *ᵥ y) ⬝ᵥ y < 0))
    (hpos : ∃ x, 0 < (((C *ᵥ x) ⬝ᵥ x)*(B x).trace -
      (C *ᵥ x) ⬝ᵥ ((B x) *ᵥ x))^2 +
      4*((C *ᵥ x) ⬝ᵥ x)*(s3Bordered (B x) x (C *ᵥ x)).det) : HasRankLe T 8 := by
  let Δ := fun x ↦ (((C *ᵥ x) ⬝ᵥ x)*(B x).trace -
      (C *ᵥ x) ⬝ᵥ ((B x) *ᵥ x))^2 +
      4*((C *ᵥ x) ⬝ᵥ x)*(s3Bordered (B x) x (C *ᵥ x)).det
  have hB := B.continuous_of_finiteDimensional
  have hΔ : Continuous Δ := by dsimp [Δ]; unfold s3Bordered; fun_prop
  obtain ⟨xp,hxp⟩ := hindef.1
  obtain ⟨yn,hyn⟩ := hindef.2
  obtain ⟨x,hcx,hDx⟩ := pairing_nonzero_in_positive_region C Δ hΔ ⟨xp,ne_of_gt hxp⟩ hpos
  rcases hcx.lt_or_gt with hx | hx
  · exact tangent_pair_rank T (B x) (B xp) x xp (C *ᵥ x) (C *ᵥ xp)
      hS (hA x) (hA xp) (mul_neg_of_neg_of_pos hx hxp) hDx
  · exact tangent_pair_rank T (B x) (B yn) x yn (C *ᵥ x) (C *ᵥ yn)
      hS (hA x) (hA yn) (mul_neg_of_pos_of_neg hx hyn) hDx

end Maxrank444.Real
