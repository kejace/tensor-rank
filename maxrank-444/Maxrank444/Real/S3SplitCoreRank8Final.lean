module

public import Maxrank444.Real.S3SplitCoreRank8Sealed

/-!
# Additional finite S3 completion results

This file proves the matched proportional normalized completion, reversible
upper-coordinate permutation and invertible pencil transport, and the crossed
zero-boundary completion. Every completion here is an actual finite-scale
witness. The general nonzero-discriminant crossed completion and the assembly
from the exhaustive border classification remain open here; consequently this
file does not assert either unconditional R17 landmark theorem.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Filter Set
open scoped Topology
set_option maxRecDepth 4096

/-- The quadratic diagonal coefficient, evaluated along an affine pencil. -/
def s3CompletionLeading (u₀ u₁ v₀ v₁ d₀ d₁ : Fin 3 → ℝ) (s : ℝ) : ℝ :=
  let u := u₀ + s • u₁
  let v := v₀ + s • v₁
  let l := d₀ + s • d₁
  show ℝ from -(u 0 * v 0 * l 1 * l 2 + u 1 * v 1 * l 0 * l 2 +
    u 2 * v 2 * l 0 * l 1)

/-- A sign certificate for the leading determinant gives an actual finite
scale completion. All upper blocks and all border coordinates are arbitrary. -/
public theorem s3_completion_of_leading_sign_changes
    (B₀ B₁ : Matrix (Fin 3) (Fin 3) ℝ)
    (u₀ u₁ v₀ v₁ d₀ d₁ : Fin 3 → ℝ)
    (a b : Fin 4 → ℝ) (hab : ∀ i, a i < b i)
    (hsep : ∀ i j, i < j → b i ≤ a j)
    (hs : ∀ i, s3CompletionLeading u₀ u₁ v₀ v₁ d₀ d₁ (a i) *
      s3CompletionLeading u₀ u₁ v₀ v₁ d₀ d₁ (b i) < 0)
    (hreg : u₁ 0 * v₁ 0 * d₁ 1 * d₁ 2 +
      u₁ 1 * v₁ 1 * d₁ 0 * d₁ 2 + u₁ 2 * v₁ 2 * d₁ 0 * d₁ 1 ≠ 0) :
    ∃ H : ℝ, HasRankLe
      (![s3Bordered (B₀ + H • diagonal d₀) u₀ v₀,
         s3Bordered (B₁ + H • diagonal d₁) u₁ v₁] : Tensor3 ℝ 4 4 2) 4 := by
  let X (H : ℝ) := s3Bordered (B₀ + H • diagonal d₀) u₀ v₀
  let Y (H : ℝ) := s3Bordered (B₁ + H • diagonal d₁) u₁ v₁
  let f (H s : ℝ) := H⁻¹ ^ 2 * (X H + s • Y H).det
  have hid (H s : ℝ) : X H + s • Y H =
      s3Bordered (B₀ + s • B₁ + H • diagonal (d₀ + s • d₁))
        (u₀ + s • u₁) (v₀ + s • v₁) := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [X, Y, s3Bordered] <;> ring
  have hlim (s : ℝ) : Tendsto (fun H ↦ f H s) atTop
      (𝓝 (s3CompletionLeading u₀ u₁ v₀ v₁ d₀ d₁ s)) := by
    simpa only [f, hid, s3CompletionLeading] using
      s3_bordered_determinant_global_limit (B₀ + s • B₁)
        (u₀ + s • u₁) (v₀ + s • v₁) (d₀ + s • d₁)
  have hroots := s3_eventually_four_roots_of_sign_changes f
    (by intro H; dsimp [f]; fun_prop) a b
    (fun i ↦ s3CompletionLeading u₀ u₁ v₀ v₁ d₀ d₁ (a i))
    (fun i ↦ s3CompletionLeading u₀ u₁ v₀ v₁ d₀ d₁ (b i))
    hab hsep (fun i ↦ hlim (a i)) (fun i ↦ hlim (b i)) hs
  have hYlim := s3_bordered_determinant_global_limit B₁ u₁ v₁ d₁
  have hY : ∀ᶠ H : ℝ in atTop, (Y H).det ≠ 0 := by
    have hn := hYlim.eventually_ne (neg_ne_zero.mpr hreg)
    filter_upwards [hn] with H hH
    exact fun h ↦ hH (by change H⁻¹ ^ 2 * (Y H).det = 0; rw [h, mul_zero])
  obtain ⟨H, hH, hr, hY⟩ :=
    ((eventually_gt_atTop (0 : ℝ)).and (hroots.and hY)).exists
  obtain ⟨r, hr, hz⟩ := hr
  refine ⟨H, s3_pencil_rank_le_four_of_affine_distinct_roots (X H) (Y H) hY r hr ?_⟩
  intro i
  exact (mul_eq_zero.mp (hz i)).resolve_left
    (pow_ne_zero 2 (inv_ne_zero (ne_of_gt hH)))

/-- Case 6.2: two independent matched proportional coordinate forms.
The remaining coordinate of every border is unrestricted. -/
public theorem s3_matched_proportional_normalized_completion
    (B₀ B₁ : Matrix (Fin 3) (Fin 3) ℝ)
    (u₀ u₁ v₀ v₁ : Fin 3 → ℝ) (α β : ℝ)
    (hα : α ≠ 0) (hβ : β ≠ 0)
    (hu₀₀ : u₀ 0 = 0) (hu₁₀ : u₁ 0 = 1)
    (hv₀₀ : v₀ 0 = 0) (hv₁₀ : v₁ 0 = α)
    (hu₀₁ : u₀ 1 = 1) (hu₁₁ : u₁ 1 = 0)
    (hv₀₁ : v₀ 1 = β) (hv₁₁ : v₁ 1 = 0) :
    ∃ c₀ c₁ : Fin 3 → ℝ, HasRankLe
      (![s3Bordered (B₀ + diagonal c₀) u₀ v₀,
         s3Bordered (B₁ + diagonal c₁) u₁ v₁] : Tensor3 ℝ 4 4 2) 4 := by
  let d₀ (K : ℝ) : Fin 3 → ℝ := ![α / β, 0, -3*K]
  let d₁ (K : ℝ) : Fin 3 → ℝ := ![-3*α / β, 1, K]
  let p (s : ℝ) := -(s^3 - 3*s + 1) * (s-3)
  let q (s : ℝ) := -(u₀ 2 + s*u₁ 2) * (v₀ 2 + s*v₁ 2) *
    (α/β + s*(-3*α/β)) * s
  have he (K s : ℝ) : s3CompletionLeading u₀ u₁ v₀ v₁ (d₀ K) (d₁ K) s =
      K * (α * p s) + q s := by
    simp [s3CompletionLeading, d₀, d₁, p, q, hu₀₀, hu₁₀, hv₀₀, hv₁₀,
      hu₀₁, hu₁₁, hv₀₁, hv₁₁]
    field_simp
    ring
  have hlim (s : ℝ) : Tendsto
      (fun K ↦ K⁻¹ * s3CompletionLeading u₀ u₁ v₀ v₁ (d₀ K) (d₁ K) s)
      atTop (𝓝 (α * p s)) := by
    have h := tendsto_inv_atTop_zero.mul_const (q s)
    have h := h.const_add (α * p s)
    simp only [zero_mul, add_zero] at h
    apply h.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with K hK
    rw [he]
    field_simp
  let a : Fin 4 → ℝ := ![-2, 0, 1, 5/2]
  let b : Fin 4 → ℝ := ![-1, 1/2, 2, 7/2]
  have hs : ∀ᶠ K : ℝ in atTop, ∀ i,
      s3CompletionLeading u₀ u₁ v₀ v₁ (d₀ K) (d₁ K) (a i) *
      s3CompletionLeading u₀ u₁ v₀ v₁ (d₀ K) (d₁ K) (b i) < 0 := by
    apply Filter.eventually_all.mpr
    intro i
    have h := (hlim (a i)).mul (hlim (b i))
    have hn : (α * p (a i)) * (α * p (b i)) < 0 := by
      have hsq := sq_pos_of_ne_zero hα
      fin_cases i <;> norm_num [a, b, p] <;> nlinarith
    have hn := h.eventually (gt_mem_nhds hn)
    filter_upwards [hn] with K hK
    have hid : (K⁻¹ * s3CompletionLeading u₀ u₁ v₀ v₁ (d₀ K) (d₁ K) (a i)) *
        (K⁻¹ * s3CompletionLeading u₀ u₁ v₀ v₁ (d₀ K) (d₁ K) (b i)) =
        K⁻¹ ^ 2 * (s3CompletionLeading u₀ u₁ v₀ v₁ (d₀ K) (d₁ K) (a i) *
        s3CompletionLeading u₀ u₁ v₀ v₁ (d₀ K) (d₁ K) (b i)) := by ring
    rw [hid] at hK
    exact neg_of_mul_neg_right hK (sq_nonneg _)
  let R (K : ℝ) := u₁ 0 * v₁ 0 * d₁ K 1 * d₁ K 2 +
    u₁ 1 * v₁ 1 * d₁ K 0 * d₁ K 2 + u₁ 2 * v₁ 2 * d₁ K 0 * d₁ K 1
  have hRlim : Tendsto (fun K ↦ K⁻¹ * R K) atTop (𝓝 α) := by
    have h := (tendsto_inv_atTop_zero.mul_const
      (u₁ 2 * v₁ 2 * (-3*α/β))).const_add α
    simp only [zero_mul, add_zero] at h
    apply h.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with K hK
    simp [R, d₁, hu₁₀, hv₁₀, hu₁₁, hv₁₁]
    field_simp
  have hR : ∀ᶠ K : ℝ in atTop, R K ≠ 0 := by
    filter_upwards [hRlim.eventually_ne hα] with K hK
    exact fun h ↦ hK (by rw [h, mul_zero])
  obtain ⟨K, hs, hR⟩ := (hs.and hR).exists
  obtain ⟨H, hH⟩ := s3_completion_of_leading_sign_changes B₀ B₁ u₀ u₁ v₀ v₁
    (d₀ K) (d₁ K) a b (by intro i; fin_cases i <;> norm_num [a, b])
    (by intro i j hij; fin_cases i <;> fin_cases j <;> norm_num [a, b] at *) hs hR
  exact ⟨H • d₀ K, H • d₁ K, by simpa only [Matrix.diagonal_smul] using hH⟩

/-- Existence of corrections on the first three diagonal entries of each slice. -/
def S3HasDiagonalCompletion (T : Tensor3 ℝ 4 4 2) : Prop :=
  ∃ d : Fin 2 → Fin 4 → ℝ, (∀ k, d k 3 = 0) ∧
    HasRankLe (fun k ↦ T k + diagonal (d k)) 4

/-- Every linear change of pencil parameters transports diagonal completions. -/
public theorem s3_diagonal_completion_slice_map
    (T : Tensor3 ℝ 4 4 2) (R : Matrix (Fin 2) (Fin 2) ℝ)
    (h : S3HasDiagonalCompletion T) :
    S3HasDiagonalCompletion (fun k ↦ ∑ j, R k j • T j) := by
  obtain ⟨d, hd, h⟩ := h
  refine ⟨fun k i ↦ ∑ j, R k j * d j i, ?_, ?_⟩
  · intro k
    simp [hd]
  · convert hasRankLe_slice_map R h using 1
    ext k i j
    fin_cases i <;> fin_cases j <;>
      simp [Fin.sum_univ_two] <;> ring

/-- Applying two slice maps composes their coefficient matrices. -/
private theorem s3_slice_map_comp
    (T : Tensor3 ℝ 4 4 2) (R S : Matrix (Fin 2) (Fin 2) ℝ) :
    (fun k ↦ ∑ i, S k i • (∑ j, R i j • T j)) =
      (fun k ↦ ∑ j, (S * R) k j • T j) := by
  funext k
  simp only [Finset.smul_sum, smul_smul, Matrix.mul_apply]
  rw [Finset.sum_comm]
  simp only [Finset.sum_smul]

/-- A left inverse suffices for transport back from a pencil normal form. -/
public theorem s3_diagonal_completion_slice_map_iff
    (T : Tensor3 ℝ 4 4 2) (R S : Matrix (Fin 2) (Fin 2) ℝ)
    (hSR : S * R = 1) :
    S3HasDiagonalCompletion (fun k ↦ ∑ j, R k j • T j) ↔
      S3HasDiagonalCompletion T := by
  constructor
  · intro h
    have h := s3_diagonal_completion_slice_map _ S h
    rw [s3_slice_map_comp, hSR] at h
    simpa [Matrix.one_apply, ite_smul] using h
  · exact s3_diagonal_completion_slice_map T R

/-- The extension of an upper-block permutation fixes the border coordinate. -/
def s3UpperPerm (σ : Equiv.Perm (Fin 3)) : Equiv.Perm (Fin 4) :=
  finSuccEquivLast.trans ((Equiv.optionCongr σ).trans finSuccEquivLast.symm)

/-- The extended permutation fixes coordinate `3`. -/
public theorem s3_upper_perm_last (σ : Equiv.Perm (Fin 3)) : s3UpperPerm σ 3 = 3 := by
  change finSuccEquivLast.symm (Option.map σ (finSuccEquivLast (Fin.last 3))) = Fin.last 3
  rw [finSuccEquivLast_last]
  exact finSuccEquivLast_symm_none

/-- On the upper coordinates the extension acts by the given permutation. -/
public theorem s3_upper_perm_castSucc (σ : Equiv.Perm (Fin 3)) (i : Fin 3) :
    s3UpperPerm σ i.castSucc = (σ i).castSucc := by
  simp [s3UpperPerm]

/-- Simultaneous row and column permutation transports the corrections. -/
public theorem s3_diagonal_completion_permute
    (T : Tensor3 ℝ 4 4 2) (e : Equiv.Perm (Fin 4)) (he : e 3 = 3)
    (h : S3HasDiagonalCompletion T) :
    S3HasDiagonalCompletion (fun k ↦ (T k).submatrix e e) := by
  obtain ⟨d, hd, u, v, w, hw⟩ := h
  refine ⟨fun k i ↦ d k (e i), ?_, fun l i ↦ u l (e i),
    fun l i ↦ v l (e i), w, ?_⟩
  · intro k
    change d k (e 3) = 0
    rw [he, hd]
  · intro k i j
    simpa [Matrix.diagonal_apply, e.injective.eq_iff] using hw k (e i) (e j)

/-- Permutation transport is reversible, including at repeated diagonal values. -/
public theorem s3_diagonal_completion_permute_iff
    (T : Tensor3 ℝ 4 4 2) (e : Equiv.Perm (Fin 4)) (he : e 3 = 3) :
    S3HasDiagonalCompletion (fun k ↦ (T k).submatrix e e) ↔
      S3HasDiagonalCompletion T := by
  constructor
  · intro h
    have hi : e.symm 3 = 3 := by
      apply e.injective
      simp [he]
    have h := s3_diagonal_completion_permute _ e.symm hi h
    simpa [Matrix.submatrix_submatrix] using h
  · exact s3_diagonal_completion_permute T e he

/-- Invertible pencil changes preserve existence of diagonal corrections. -/
public theorem s3_diagonal_completion_GL_iff
    (T : Tensor3 ℝ 4 4 2) (R : GL (Fin 2) ℝ) :
    S3HasDiagonalCompletion (fun k ↦ ∑ j, (R.val k j) • T j) ↔
      S3HasDiagonalCompletion T :=
  s3_diagonal_completion_slice_map_iff T R.val (↑R⁻¹) R.inv_mul

/-- Combined upper permutation and invertible pencil normal-form transport. -/
public theorem s3_diagonal_completion_normal_form_iff
    (T : Tensor3 ℝ 4 4 2) (σ : Equiv.Perm (Fin 3)) (R : GL (Fin 2) ℝ) :
    S3HasDiagonalCompletion
      (fun k ↦ ∑ j, R.val k j • (T j).submatrix (s3UpperPerm σ) (s3UpperPerm σ)) ↔
      S3HasDiagonalCompletion T :=
  (s3_diagonal_completion_GL_iff _ R).trans
    (s3_diagonal_completion_permute_iff T _ (s3_upper_perm_last σ))

/-- The crossed zero boundary admits a completion with a semisimple double root. -/
public theorem s3_crossed_zero_boundary_normalized_completion
    (B₀ B₁ : Matrix (Fin 3) (Fin 3) ℝ) (α m k n l : ℝ)
    (hα : α ≠ 0) (hm : m ≠ 0)
    (ha : B₀ 0 1 = 0) (hb : B₀ 2 0 = 0) (hc : B₀ 2 1 = 0) :
    ∃ c₀ c₁ : Fin 3 → ℝ, HasRankLe
      (![s3Bordered (B₀ + diagonal c₀) ![0,m,0] ![0,0,n],
         s3Bordered (B₁ + diagonal c₁) ![1,k,0] ![α,0,l]] : Tensor3 ℝ 4 4 2) 4 := by
  let C := B₀ + diagonal ![-B₀ 0 0, 0, 0]
  let X (H : ℝ) := s3Bordered (C + H • diagonal ![0,-1,-3]) ![0,m,0] ![0,0,n]
  let Y (H : ℝ) := s3Bordered (B₁ + H • diagonal ![0,1,1]) ![1,k,0] ![α,0,l]
  let f (H s : ℝ) := H⁻¹ ^ 2 * (X H + s • Y H).det
  let p (s : ℝ) := -α * s^2 * (s-1) * (s-3)
  have hid (H s : ℝ) : X H + s • Y H =
      s3Bordered (C + s • B₁ + H • diagonal ![0,s-1,s-3])
        ![s,m+s*k,0] ![α*s,0,n+s*l] := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [X, Y, s3Bordered] <;> ring
  have hlim (s : ℝ) : Tendsto (fun H ↦ f H s) atTop (𝓝 (p s)) := by
    have h := s3_bordered_determinant_global_limit (C + s • B₁)
      ![s,m+s*k,0] ![α*s,0,n+s*l] ![0,s-1,s-3]
    convert h using 1
    · simp only [f, hid]
    · congr 1
      dsimp [p]
      ring
  have hr₁ := exists_root_of_tendsto_sign_change f
    (by intro H; dsimp [f]; fun_prop) (by norm_num : (1/2 : ℝ) < 3/2)
    (hlim (1/2)) (hlim (3/2)) (by
      have hsq := sq_pos_of_ne_zero hα
      dsimp [p]
      nlinarith)
  have hr₂ := exists_root_of_tendsto_sign_change f
    (by intro H; dsimp [f]; fun_prop) (by norm_num : (5/2 : ℝ) < 7/2)
    (hlim (5/2)) (hlim (7/2)) (by
      have hsq := sq_pos_of_ne_zero hα
      dsimp [p]
      nlinarith)
  have hYlim : Tendsto (fun H ↦ H⁻¹ ^ 2 * (Y H).det) atTop (𝓝 (-α)) := by
    simpa [Y] using s3_bordered_determinant_global_limit B₁
      ![1,k,0] ![α,0,l] ![0,1,1]
  have hY : ∀ᶠ H : ℝ in atTop, (Y H).det ≠ 0 := by
    filter_upwards [hYlim.eventually_ne (neg_ne_zero.mpr hα)] with H hH
    exact fun h ↦ hH (by rw [h, mul_zero])
  obtain ⟨H, hH, h₁, h₂, hY⟩ :=
    ((eventually_gt_atTop (0 : ℝ)).and (hr₁.and (hr₂.and hY))).exists
  obtain ⟨r₁, hr₁, hz₁⟩ := h₁
  obtain ⟨r₂, hr₂, hz₂⟩ := h₂
  have hz₁ : (X H + r₁ • Y H).det = 0 :=
    (mul_eq_zero.mp hz₁).resolve_left (pow_ne_zero 2 (inv_ne_zero (ne_of_gt hH)))
  have hz₂ : (X H + r₂ • Y H).det = 0 :=
    (mul_eq_zero.mp hz₂).resolve_left (pow_ne_zero 2 (inv_ne_zero (ne_of_gt hH)))
  have hX : X H = s3CrossedBoundary (C 0 2) (C 1 0) (C 1 2)
      (C 1 1 - H) (C 2 2 - 3*H) m n := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [X, C, s3Bordered, s3CrossedBoundary, ha, hb, hc] <;> ring
  let K := s3CrossedBoundaryKernel (C 1 0) (C 1 1 - H) m
  have hk : LinearIndependent ℝ K.col :=
    s3_crossed_boundary_kernel_independent _ _ _ hm
  have hprod : X H * K = 0 := by
    rw [hX]
    exact s3_crossed_boundary_kernel _ _ _ _ _ _ _
  have hker (j : Fin 2) : (X H).mulVec (K.col j) = 0 := by
    ext i
    have hij := congrFun (congrFun hprod i) j
    simpa [Matrix.mul_apply, Matrix.mulVec, dotProduct, Matrix.col] using hij
  have hr : Function.Injective (![r₁, r₂] : Fin 2 → ℝ) := by
    intro i j hij
    have hlt : r₁ < r₂ := by linarith [hr₁.2, hr₂.1]
    fin_cases i <;> fin_cases j <;> simp_all
  have hr0 : ∀ i, (![r₁, r₂] : Fin 2 → ℝ) i ≠ 0 := by
    intro i
    fin_cases i
    · change r₁ ≠ 0
      exact ne_of_gt (by linarith [hr₁.1])
    · change r₂ ≠ 0
      exact ne_of_gt (by linarith [hr₂.1])
  have hz : ∀ i, (X H + (![r₁, r₂] : Fin 2 → ℝ) i • Y H).det = 0 := by
    intro i
    fin_cases i
    · exact hz₁
    · exact hz₂
  have h := s3_pencil_rank_le_four_of_semisimple_double_zero
    (X H) (Y H) hY K.col hk hker ![r₁,r₂] hr hr0 hz
  have h := hasRankLe_slice_map (!![0,1;1,0]) h
  refine ⟨![-B₀ 0 0, -H, -3*H], ![0,H,H], ?_⟩
  convert h using 1
  funext i
  fin_cases i <;> ext a b <;> fin_cases a <;> fin_cases b <;>
    simp [Fin.sum_univ_two, X, Y, C, s3Bordered]; ring

end Maxrank444.Real
