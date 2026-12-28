module

public import Maxrank444.Real.S3SplitCoreRank8Final

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Filter Set
open scoped Topology
set_option maxRecDepth 4096
set_option maxHeartbeats 2000000

private theorem completion_eventually_root_near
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

private theorem completion_quadratic_split (a b c : ℝ) (ha : a ≠ 0)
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

private theorem completion_two_scale_roots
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
  filter_upwards [completion_eventually_root_near f hf g k₁ r₁ hk₁ hn₁ hg₁ hg hδ,
    completion_eventually_root_near f hf g k₂ r₂ hk₂ hn₂ hg₂ hg hδ,
    completion_eventually_root_near F hF q l₁ s₁ hl₁ hm₁ hq₁ hq hδ,
    completion_eventually_root_near F hF q l₂ s₂ hl₂ hm₂ hq₂ hq hδ,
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


/-- A nonzero crossed boundary admits a strictly split local quadratic. -/
private theorem completion_discriminant (α m n a b c : ℝ)
    (hα : α ≠ 0) (hm : m ≠ 0) (hn : n ≠ 0)
    (h : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) :
    ∃ t d : ℝ, t ≠ 0 ∧
      0 < (n*b + α*m*a*t)^2 - 4*(-α*t)*(m*n*(d*c-b*a)) := by
  by_cases hc : c = 0
  · have hab : a ≠ 0 ∨ b ≠ 0 := by tauto
    obtain ⟨t, ht, hp⟩ := s3_crossed_positive_discriminant_of_a_or_b_ne_zero
      α m n a b hα hm hn hab
    refine ⟨t, 0, ht, ?_⟩
    nlinarith [s3_crossed_discriminant_identity α m n a b c 0 1 t]
  · obtain ⟨d, hd⟩ := s3_crossed_positive_discriminant_of_c_ne_zero
      α m n a b c 1 1 hα hm hn hc one_ne_zero one_ne_zero
    refine ⟨1, d, one_ne_zero, ?_⟩
    nlinarith [s3_crossed_discriminant_identity α m n a b c d 1 1]

/-- Case 6.3 away from the zero boundary, at an actual finite scale. -/
public theorem s3_crossed_nonzero_normalized_completion
    (B₀ B₁ : Matrix (Fin 3) (Fin 3) ℝ) (α m k n l : ℝ)
    (hα : α ≠ 0) (hm : m ≠ 0) (hn : n ≠ 0)
    (h : B₀ 0 1 ≠ 0 ∨ B₀ 2 0 ≠ 0 ∨ B₀ 2 1 ≠ 0) :
    ∃ c₀ c₁ : Fin 3 → ℝ, HasRankLe
      (![s3Bordered (B₀ + diagonal c₀) ![0,m,0] ![0,0,n],
         s3Bordered (B₁ + diagonal c₁) ![1,k,0] ![α,0,l]] : Tensor3 ℝ 4 4 2) 4 := by
  obtain ⟨t, d, ht, hd⟩ := completion_discriminant α m n
    (B₀ 0 1) (B₀ 2 0) (B₀ 2 1) hα hm hn h
  let C₀ := B₀ + diagonal ![d-B₀ 0 0, -B₀ 1 1, -B₀ 2 2]
  let C₁ := B₁ + diagonal ![0, -B₁ 1 1, -B₁ 2 2]
  let X (H : ℝ) := s3Bordered (C₀ + H • diagonal ![0,1,t]) ![0,m,0] ![0,0,n]
  let Y (H : ℝ) := s3Bordered (C₁ + H • diagonal ![0,-1,-t/3]) ![1,k,0] ![α,0,l]
  let p (H s : ℝ) := (X H + s • Y H).det
  let f (H s : ℝ) := H⁻¹^2 * p H s
  let F (H z : ℝ) := p H (z/H)
  let g (s : ℝ) := -α*t/3*s^2*(s-1)*(s-3)
  let q (z : ℝ) := -α*t*z^2 + (n*B₀ 2 0+α*m*B₀ 0 1*t)*z +
    m*n*(d*B₀ 2 1-B₀ 2 0*B₀ 0 1)
  have hid (H s : ℝ) : X H + s • Y H =
      s3Bordered (C₀ + s • C₁ + H • diagonal ![0,1-s,t-s*t/3])
        ![s,m+s*k,0] ![α*s,0,n+s*l] := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [X, Y, s3Bordered] <;> ring
  have hg (s : ℝ) : Tendsto (fun H ↦ f H s) atTop (𝓝 (g s)) := by
    have he := s3_bordered_determinant_global_limit (C₀+s • C₁)
      ![s,m+s*k,0] ![α*s,0,n+s*l] ![0,1-s,t-s*t/3]
    convert he using 1
    · simp only [f, p, hid]
    · congr 1
      dsimp [g]
      ring
  have hsmall (z : ℝ) : Tendsto (fun H ↦ F H z) atTop (𝓝 (q z)) := by
    have he := s3_crossed_original_limit (fun s ↦ C₀+s • C₁)
      (fun s ↦ m+s*k) (fun s ↦ n+s*l) (fun s ↦ 1-s) (fun s ↦ t-s*t/3)
      α z (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
    have hinv : Tendsto (fun H : ℝ ↦ H⁻¹) atTop (𝓝[≠] 0) :=
      tendsto_nhdsWithin_iff.mpr ⟨tendsto_inv_atTop_zero, by
        filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
        simpa using inv_ne_zero hH.ne'⟩
    have he := he.comp hinv
    convert he using 1
    · funext H
      change (X H + (z/H) • Y H).det = _
      rw [hid]
      congr 1
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [s3CrossedOriginal, s3Bordered, C₀, C₁, div_eq_mul_inv] <;> ring <;> simp
    · simp [q, C₀]
  obtain ⟨r, s, hrs, hq⟩ := completion_quadratic_split (-α*t)
    (n*B₀ 2 0+α*m*B₀ 0 1*t) (m*n*(d*B₀ 2 1-B₀ 2 0*B₀ 0 1))
    (mul_ne_zero (neg_ne_zero.mpr hα) ht) hd
  have hroots := completion_two_scale_roots p f F
    (by intro H; dsimp [f, p]; fun_prop) (by intro H; dsimp [F, p]; fun_prop)
    g (fun z ↦ -α*t/3*z^2*(z-3)) (fun z ↦ -α*t/3*z^2*(z-1))
    q (fun z ↦ -α*t*(z-s)) (fun z ↦ -α*t*(z-r)) 1 3 r s
    (by norm_num) hrs (by norm_num) (by norm_num)
    (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
    (by norm_num [hα, ht]) (by norm_num [hα, ht])
    (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr hα) ht) (sub_ne_zero.mpr hrs.ne))
    (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr hα) ht) (sub_ne_zero.mpr hrs.ne'))
    (by intro z; dsimp [g]; ring) (by intro z; dsimp [g]; ring)
    (by intro z; exact (hq z).trans (by ring)) (by intro z; exact (hq z).trans (by ring))
    hg hsmall
    (by filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH z hz
        exact (mul_eq_zero.mp hz).resolve_left (pow_ne_zero 2 (inv_ne_zero hH.ne')))
    (Filter.Eventually.of_forall (by intro H z hz; exact hz))
  have hYlim : Tendsto (fun H ↦ H⁻¹^2*(Y H).det) atTop (𝓝 (-α*t/3)) := by
    convert s3_bordered_determinant_global_limit C₁ ![1,k,0] ![α,0,l] ![0,-1,-t/3] using 1
    · congr 1
      simp
      ; ring
  have hY : ∀ᶠ H : ℝ in atTop, (Y H).det ≠ 0 := by
    have hlead : -α*t/3 ≠ 0 := div_ne_zero
      (mul_ne_zero (neg_ne_zero.mpr hα) ht) (by norm_num)
    filter_upwards [hYlim.eventually_ne hlead] with H hH
    exact fun hz ↦ hH (by rw [hz, mul_zero])
  obtain ⟨H, ⟨roots, hi, hz⟩, hy⟩ := (hroots.and hY).exists
  have hrank := s3_pencil_rank_le_four_of_affine_distinct_roots (X H) (Y H) hy roots hi hz
  refine ⟨![d-B₀ 0 0, H-B₀ 1 1, H*t-B₀ 2 2],
    ![0,-H-B₁ 1 1,-H*t/3-B₁ 2 2], ?_⟩
  convert hrank using 1
  funext i
  fin_cases i <;> ext a b <;> fin_cases a <;> fin_cases b <;>
    simp [X, Y, C₀, C₁, s3Bordered] ; ring


private theorem completion_frame (a b : Fin 2 → ℝ) (e : ℝ)
    (h : s3FormDet a b ≠ 0) :
    ∃ R : GL (Fin 2) ℝ, R.val.mulVec a = ![0,1] ∧ R.val.mulVec b = ![1,e] := by
  let D := s3FormDet a b
  let M : Matrix (Fin 2) (Fin 2) ℝ :=
    !![-a 1/D, a 0/D; (b 1-e*a 1)/D, (-b 0+e*a 0)/D]
  have hd : M.det = -D⁻¹ := by
    simp [M, Matrix.det_fin_two]
    field_simp [show D ≠ 0 from h]
    dsimp [D, s3FormDet]
    ring
  refine ⟨GeneralLinearGroup.mkOfDetNeZero M (by rw [hd]; exact neg_ne_zero.mpr (inv_ne_zero h)), ?_, ?_⟩
  all_goals
    ext i
    fin_cases i <;> simp [M, GeneralLinearGroup.mkOfDetNeZero, Matrix.mulVec, dotProduct, Fin.sum_univ_two]
    <;> field_simp [show D ≠ 0 from h] <;> dsimp [D, s3FormDet] <;> ring

private theorem completion_form_ne (R : GL (Fin 2) ℝ) (a : Fin 2 → ℝ)
    (ha : a ≠ 0) : R.val.mulVec a ≠ 0 := by
  intro hz
  apply ha
  calc a = (↑R⁻¹ : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ (R.val *ᵥ a) := by
         rw [Matrix.mulVec_mulVec, R.inv_mul, Matrix.one_mulVec]
       _ = 0 := by rw [hz]; simp

private theorem completion_form_det (R : Matrix (Fin 2) (Fin 2) ℝ) (a b : Fin 2 → ℝ) :
    s3FormDet (R *ᵥ a) (R *ᵥ b) = R.det * s3FormDet a b := by
  simp [s3FormDet, Matrix.mulVec, dotProduct, Fin.sum_univ_two, Matrix.det_fin_two]
  ring

private theorem completion_permutation : ∀ i j : Fin 3, i ≠ j →
    ∃ σ : Equiv.Perm (Fin 3), σ 0 = i ∧ σ 1 = j := by decide

private def completionTensor (B : Fin 2 → Matrix (Fin 3) (Fin 3) ℝ)
    (u v : Fin 3 → Fin 2 → ℝ) : Tensor3 ℝ 4 4 2 :=
  fun k ↦ s3Bordered (B k) (fun i ↦ u i k) (fun i ↦ v i k)

private theorem completion_witness (B : Fin 2 → Matrix (Fin 3) (Fin 3) ℝ)
    (u v : Fin 3 → Fin 2 → ℝ)
    (h : ∃ c₀ c₁ : Fin 3 → ℝ, HasRankLe
      (![s3Bordered (B 0 + diagonal c₀) (fun i ↦ u i 0) (fun i ↦ v i 0),
         s3Bordered (B 1 + diagonal c₁) (fun i ↦ u i 1) (fun i ↦ v i 1)] : Tensor3 ℝ 4 4 2) 4) :
    S3HasDiagonalCompletion (completionTensor B u v) := by
  obtain ⟨c₀, c₁, h⟩ := h
  refine ⟨![![c₀ 0,c₀ 1,c₀ 2,0], ![c₁ 0,c₁ 1,c₁ 2,0]], by intro k; fin_cases k <;> rfl, ?_⟩
  convert h using 1
  funext k
  fin_cases k <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [completionTensor, s3Bordered]

private theorem completion_transport (B : Fin 2 → Matrix (Fin 3) (Fin 3) ℝ)
    (u v : Fin 3 → Fin 2 → ℝ) (σ : Equiv.Perm (Fin 3)) (R : GL (Fin 2) ℝ)
    (h : S3HasDiagonalCompletion (completionTensor
      (fun k i j ↦ ∑ a, R.val k a * B a (σ i) (σ j))
      (fun i ↦ R.val *ᵥ u (σ i)) (fun i ↦ R.val *ᵥ v (σ i)))) :
    S3HasDiagonalCompletion (completionTensor B u v) := by
  apply (s3_diagonal_completion_normal_form_iff _ σ R).mp
  convert h using 1
  funext k
  ext i j
  have h0 := s3_upper_perm_castSucc σ 0
  have h1 := s3_upper_perm_castSucc σ 1
  have h2 := s3_upper_perm_castSucc σ 2
  change s3UpperPerm σ (0 : Fin 4) = (σ 0).castSucc at h0
  change s3UpperPerm σ (1 : Fin 4) = (σ 1).castSucc at h1
  change s3UpperPerm σ (2 : Fin 4) = (σ 2).castSucc at h2
  have bb (C : Matrix (Fin 3) (Fin 3) ℝ) (x y : Fin 3 → ℝ) (a b : Fin 3) :
      s3Bordered C x y a.castSucc b.castSucc = C a b := by fin_cases a <;> fin_cases b <;> rfl
  have bu (C : Matrix (Fin 3) (Fin 3) ℝ) (x y : Fin 3 → ℝ) (a : Fin 3) :
      s3Bordered C x y a.castSucc 3 = x a := by fin_cases a <;> rfl
  have bv (C : Matrix (Fin 3) (Fin 3) ℝ) (x y : Fin 3 → ℝ) (a : Fin 3) :
      s3Bordered C x y 3 a.castSucc = y a := by fin_cases a <;> rfl
  fin_cases i <;> fin_cases j <;>
    simp only [completionTensor, Fin.sum_univ_two]
    <;> simp [s3Bordered, Fin.sum_univ_two, Matrix.mulVec, dotProduct]
  all_goals
    generalize hs0 : σ 0 = t0
    generalize hs1 : σ 1 = t1
    generalize hs2 : σ 2 = t2
    fin_cases t0 <;> fin_cases t1 <;> fin_cases t2 <;>
      simp [h0, h1, h2, s3_upper_perm_last, hs0, hs1, hs2]

private theorem completion_axis (a b : Fin 2 → ℝ) (ha : a = ![0,1])
    (hb : b ≠ 0) (hd : s3FormDet a b = 0) : b 0 = 0 ∧ b 1 ≠ 0 := by
  have h0 : b 0 = 0 := by simpa [ha, s3FormDet] using hd
  refine ⟨h0, ?_⟩
  intro h1
  apply hb
  ext i
  fin_cases i <;> assumption

private theorem completion_other_axis (a b : Fin 2 → ℝ) (ha : a = ![1,0])
    (hb : b ≠ 0) (hd : s3FormDet a b = 0) : b 1 = 0 ∧ b 0 ≠ 0 := by
  have h1 : b 1 = 0 := by simpa [ha, s3FormDet] using hd
  refine ⟨h1, ?_⟩
  intro h0
  apply hb
  ext i
  fin_cases i <;> assumption

private theorem completion_independent (B : Fin 2 → Matrix (Fin 3) (Fin 3) ℝ)
    (u v : Fin 3 → Fin 2 → ℝ) (i : Fin 3) (hi : s3FormDet (u i) (v i) ≠ 0) :
    S3HasDiagonalCompletion (completionTensor B u v) := by
  obtain ⟨R, hU, hV⟩ := completion_frame (u i) (v i) (-1) hi
  let σ := Equiv.swap 0 i
  have hσ : σ 0 = i := by simp [σ]
  let B' (k : Fin 2) (a b : Fin 3) := ∑ j, R.val k j * B j (σ a) (σ b)
  let U (a : Fin 3) := R.val *ᵥ u (σ a)
  let V (a : Fin 3) := R.val *ᵥ v (σ a)
  have hU : U 0 = ![0,1] := by simpa [U, hσ] using hU
  have hV : V 0 = ![1,-1] := by simpa [V, hσ] using hV
  apply completion_transport B u v σ R
  apply completion_witness B' U V
  obtain ⟨H, hH⟩ := s3_independent_matched_normalized_completion
    (B' 0) (B' 1) (fun a ↦ U a 0) (fun a ↦ U a 1)
    (fun a ↦ V a 0) (fun a ↦ V a 1)
    (congrFun hU 0) (congrFun hU 1) (congrFun hV 0) (congrFun hV 1)
  exact ⟨H • ![0,-2,-3], H • ![0,3,4], by simpa only [Matrix.diagonal_smul] using hH⟩

private theorem completion_matched (B : Fin 2 → Matrix (Fin 3) (Fin 3) ℝ)
    (u v : Fin 3 → Fin 2 → ℝ) (i j : Fin 3)
    (hvi : v i ≠ 0) (hvj : v j ≠ 0) (hij : s3FormDet (u i) (u j) ≠ 0)
    (hmatch : ∀ a, s3FormDet (u a) (v a) = 0) :
    S3HasDiagonalCompletion (completionTensor B u v) := by
  have hne : i ≠ j := by intro h; subst j; apply hij; unfold s3FormDet; ring
  obtain ⟨σ, hσ0, hσ1⟩ := completion_permutation i j hne
  obtain ⟨R, hU0, hU1⟩ := completion_frame (u i) (u j) 0 hij
  let B' (k : Fin 2) (a b : Fin 3) := ∑ j, R.val k j * B j (σ a) (σ b)
  let U (a : Fin 3) := R.val *ᵥ u (σ a)
  let V (a : Fin 3) := R.val *ᵥ v (σ a)
  have hU0 : U 0 = ![0,1] := by simpa [U, hσ0] using hU0
  have hU1 : U 1 = ![1,0] := by simpa [U, hσ1] using hU1
  have hV0 := completion_axis (U 0) (V 0) hU0
    (by simpa [V, hσ0] using completion_form_ne R (v i) hvi)
    (by simp [U, V, completion_form_det, hmatch])
  have hV1 := completion_other_axis (U 1) (V 1) hU1
    (by simpa [V, hσ1] using completion_form_ne R (v j) hvj)
    (by simp [U, V, completion_form_det, hmatch])
  apply completion_transport B u v σ R
  apply completion_witness B' U V
  exact s3_matched_proportional_normalized_completion (B' 0) (B' 1)
    (fun a ↦ U a 0) (fun a ↦ U a 1) (fun a ↦ V a 0) (fun a ↦ V a 1)
    (V 0 1) (V 1 0) hV0.2 hV1.2
    (congrFun hU0 0) (congrFun hU0 1) hV0.1 rfl
    (congrFun hU1 0) (congrFun hU1 1) rfl hV1.1

private theorem completion_permutation_three : ∀ i j k : Fin 3,
    i ≠ j → i ≠ k → j ≠ k → ∃ σ : Equiv.Perm (Fin 3),
      σ 0 = i ∧ σ 1 = j ∧ σ 2 = k := by decide

private theorem completion_crossed (B : Fin 2 → Matrix (Fin 3) (Fin 3) ℝ)
    (u v : Fin 3 → Fin 2 → ℝ) (i j k : Fin 3)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hvi : v i ≠ 0) (hmatch : s3FormDet (u i) (v i) = 0)
    (hvj : v j = 0) (huk : u k = 0)
    (huij : s3FormDet (u i) (u j) ≠ 0) (hvik : s3FormDet (v i) (v k) ≠ 0) :
    S3HasDiagonalCompletion (completionTensor B u v) := by
  obtain ⟨σ, hσ0, hσ1, hσ2⟩ := completion_permutation_three i j k hij hik hjk
  obtain ⟨R, hU0, hU1⟩ := completion_frame (u i) (u j) 0 huij
  let B' (a : Fin 2) (b c : Fin 3) := ∑ j, R.val a j * B j (σ b) (σ c)
  let U (a : Fin 3) := R.val *ᵥ u (σ a)
  let V (a : Fin 3) := R.val *ᵥ v (σ a)
  have hU0 : U 0 = ![0,1] := by simpa [U, hσ0] using hU0
  have hU1 : U 1 = ![1,0] := by simpa [U, hσ1] using hU1
  have hV0 := completion_axis (U 0) (V 0) hU0
    (by simpa [V, hσ0] using completion_form_ne R (v i) hvi)
    (by simp [U, V, hσ0, completion_form_det, hmatch])
  have hV1 : V 1 = 0 := by simp [V, hσ1, hvj]
  have hU2 : U 2 = 0 := by simp [U, hσ2, huk]
  have hdet : s3FormDet (V 0) (V 2) ≠ 0 := by
    dsimp [V]
    rw [completion_form_det, hσ0, hσ2]
    exact mul_ne_zero R.det_ne_zero hvik
  have hn : V 2 0 ≠ 0 := by
    intro hz
    apply hdet
    simp [s3FormDet, hV0.1, hz]
  have hu0 : (fun a ↦ U a 0) = ![0,1,0] := by
    funext a; fin_cases a <;> simp [hU0, hU1, hU2]
  have hu1 : (fun a ↦ U a 1) = ![1,0,0] := by
    funext a; fin_cases a <;> simp [hU0, hU1, hU2]
  have hv0 : (fun a ↦ V a 0) = ![0,0,V 2 0] := by
    funext a; fin_cases a <;> simp [hV0.1, hV1]
  have hv1 : (fun a ↦ V a 1) = ![V 0 1,0,V 2 1] := by
    funext a; fin_cases a <;> simp [hV1]
  apply completion_transport B u v σ R
  apply completion_witness B' U V
  rw [hu0, hu1, hv0, hv1]
  by_cases hz : B' 0 0 1 = 0 ∧ B' 0 2 0 = 0 ∧ B' 0 2 1 = 0
  · exact s3_crossed_zero_boundary_normalized_completion (B' 0) (B' 1)
      (V 0 1) 1 0 (V 2 0) (V 2 1) hV0.2 one_ne_zero hz.1 hz.2.1 hz.2.2
  · apply s3_crossed_nonzero_normalized_completion (B' 0) (B' 1)
      (V 0 1) 1 0 (V 2 0) (V 2 1) hV0.2 one_ne_zero hn
    tauto

/-- R17 Theorem 6.1: independent borders admit finite diagonal corrections. -/
public theorem s3_bordered_pencil_rank_le_four
    (B : Fin 2 → Matrix (Fin 3) (Fin 3) ℝ) (u v : Fin 2 → Fin 3 → ℝ)
    (hu : LinearIndependent ℝ u) (hv : LinearIndependent ℝ v) :
    S3HasDiagonalCompletion (fun k ↦ s3Bordered (B k) (u k) (v k)) := by
  let U (i : Fin 3) (a : Fin 2) := u a i
  let V (i : Fin 3) (a : Fin 2) := v a i
  have hU := s3_border_has_nonzero_minor u hu
  have hV := s3_border_has_nonzero_minor v hv
  by_cases hf : ∃ i, s3FormDet (U i) (V i) ≠ 0
  · obtain ⟨i, hi⟩ := hf
    exact completion_independent B U V i hi
  have hm : ∀ i, s3FormDet (U i) (V i) = 0 := by simpa using hf
  rcases s3_border_three_cases U V hU hV with h | h | h
  · exact False.elim (hf h)
  · obtain ⟨i, j, _, hvi, _, hvj, hij⟩ := h
    exact completion_matched B U V i j hvi hvj hij hm
  · obtain ⟨i, j, k, hij, hik, hjk, _, hvi, hm, hvj, huk, huij, hvik⟩ := h
    exact completion_crossed B U V i j k hij hik hjk hvi hm hvj huk huij hvik

private def completionLift (A : Matrix (Fin 3) (Fin 3) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  s3Bordered A 0 0 + diagonal ![0,0,0,1]

private theorem completionLift_mul (A C : Matrix (Fin 3) (Fin 3) ℝ) :
    completionLift A * completionLift C = completionLift (A*C) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [completionLift, s3Bordered, Matrix.mul_apply, Fin.sum_univ_four, Fin.sum_univ_three]

private theorem completionLift_one : completionLift (1 : Matrix (Fin 3) (Fin 3) ℝ) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [completionLift, s3Bordered]

private theorem completionLift_border (A C B : Matrix (Fin 3) (Fin 3) ℝ) (x y : Fin 3 → ℝ) :
    completionLift A * s3Bordered B x y * completionLift C =
      s3Bordered (A*B*C) (A *ᵥ x) (y ᵥ* C) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [completionLift, s3Bordered, Matrix.mul_apply, Matrix.mulVec, Matrix.vecMul,
      dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]

private theorem completionLift_corner (A C : Matrix (Fin 3) (Fin 3) ℝ) :
    completionLift A * diagonal ![0,0,0,1] * completionLift C = diagonal ![0,0,0,1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [completionLift, s3Bordered, Matrix.mul_apply, Fin.sum_univ_four]

/-- R17 Corollary 7.1: a split Schur core closes at `1 + 3 + 4 = 8`.
The splitting witness may have repeated diagonal entries. -/
public theorem s3_splitCore_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (B : Fin 2 → Matrix (Fin 3) (Fin 3) ℝ)
    (u v : Fin 2 → Fin 3 → ℝ) (B₃ : Matrix (Fin 3) (Fin 3) ℝ) (u₃ v₃ : Fin 3 → ℝ)
    (hu : LinearIndependent ℝ u) (hv : LinearIndependent ℝ v)
    (h₀ : T 0 = diagonal ![1,1,1,0])
    (h₁ : T 1 = s3Bordered (B 0) (u 0) (v 0))
    (h₂ : T 2 = s3Bordered (B 1) (u 1) (v 1))
    (h₃ : T 3 = s3Bordered B₃ u₃ v₃ + diagonal ![0,0,0,1])
    (hsplit : ∃ P : GL (Fin 3) ℝ, ∃ d : Fin 3 → ℝ,
      (↑P⁻¹ : Matrix (Fin 3) (Fin 3) ℝ) * (B₃ - vecMulVec u₃ v₃) * P.val = diagonal d) :
    HasRankLe T 8 := by
  obtain ⟨P, d, hcore⟩ := hsplit
  let A : Matrix (Fin 3) (Fin 3) ℝ := ↑P⁻¹
  let C : Matrix (Fin 3) (Fin 3) ℝ := P.val
  let T' (k : Fin 4) := completionLift A * T k * completionLift C
  let B' (k : Fin 2) := A * B k * C
  let u' (k : Fin 2) := A *ᵥ u k
  let v' (k : Fin 2) := v k ᵥ* C
  have hu' : LinearIndependent ℝ u' := by
    exact hu.map' A.mulVecLin (LinearMap.ker_eq_bot.mpr
      (Matrix.mulVec_injective_of_det_ne_zero (P⁻¹).det_ne_zero))
  have hv' : LinearIndependent ℝ v' := by
    have hi : Function.Injective C.transpose.mulVec :=
      Matrix.mulVec_injective_of_det_ne_zero (by simpa [C] using P.det_ne_zero)
    have hh := hv.map' C.transpose.mulVecLin (LinearMap.ker_eq_bot.mpr hi)
    convert hh using 1
    funext k
    exact (Matrix.mulVec_transpose C (v k)).symm
  have hI : s3Bordered (1 : Matrix (Fin 3) (Fin 3) ℝ) 0 0 = diagonal ![1,1,1,0] := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [s3Bordered]
  have h₀' : T' 0 = diagonal ![1,1,1,0] := by
    dsimp [T']
    rw [h₀, ← hI, completionLift_border]
    simp [A, C, hI]
  have h₁' : T' 1 = s3Bordered (B' 0) (u' 0) (v' 0) := by
    dsimp [T']
    rw [h₁, completionLift_border]
  have h₂' : T' 2 = s3Bordered (B' 1) (u' 1) (v' 1) := by
    dsimp [T']
    rw [h₂, completionLift_border]
  have h₃' : T' 3 = s3Bordered (A*B₃*C) (A *ᵥ u₃) (v₃ ᵥ* C) + diagonal ![0,0,0,1] := by
    dsimp [T']
    rw [h₃, Matrix.mul_add, Matrix.add_mul, completionLift_border, completionLift_corner]
  have hcore' : A*B₃*C - vecMulVec (A *ᵥ u₃) (v₃ ᵥ* C) = diagonal d := by
    simpa only [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_vecMulVec, Matrix.vecMulVec_mul]
      using hcore
  have h8 : HasRankLe T' 8 := by
    obtain ⟨c, hc, hp⟩ := s3_bordered_pencil_rank_le_four B' u' v' hu' hv'
    apply s3_diagonal_schurCore_hasRankLe_eight_of_completion T' (A*B₃*C)
      (A *ᵥ u₃) (v₃ ᵥ* C) d (fun i ↦ c 0 i.castSucc) (fun i ↦ c 1 i.castSucc)
      h₀' h₃' hcore'
    convert hp using 1
    funext k
    fin_cases k <;> ext i j <;> fin_cases i <;> fin_cases j <;>
      simp [h₁', h₂', s3Bordered, hc 0, hc 1]
  have hh := hasRankLe_mul_right (completionLift A)
    (hasRankLe_mul_left (completionLift C) h8)
  convert hh using 1
  funext k
  change T k = completionLift C * (completionLift A * T k * completionLift C) * completionLift A
  have hCA : completionLift C * completionLift A = 1 := by
    rw [completionLift_mul]
    simp [A, C, completionLift_one]
  calc T k = (completionLift C * completionLift A) * T k *
      (completionLift C * completionLift A) := by rw [hCA]; simp
       _ = _ := by noncomm_ring

end Maxrank444.Real
