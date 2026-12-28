module

public import Maxrank444.Real.S3SplitCoreRank8Complete

/-!
# Further finite-border completion lemmas

These results record algebraic and spectral steps toward R17 Theorem 6.1.
The exhaustive border classification and the normalized independent-pair
completion are proved below. The matched proportional and crossed-support
completion existence arguments, and the transport back from normal forms,
remain to be supplied. The unconditional completion existence theorem is
therefore not asserted here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Filter Set
open scoped Topology
set_option maxRecDepth 4096

/-- The determinant of two coordinate forms in the pencil parameters. -/
def s3FormDet (a b : Fin 2 → ℝ) : ℝ := a 0 * b 1 - a 1 * b 0

/-- Linear independence of the two border columns supplies the nonzero
minor hypothesis used in the finite classification. -/
public theorem s3_border_has_nonzero_minor (u : Fin 2 → Fin 3 → ℝ)
    (hu : LinearIndependent ℝ u) :
    ∃ i j, s3FormDet (fun a ↦ u a i) (fun a ↦ u a j) ≠ 0 := by
  classical
  by_contra h
  push Not at h
  have hzero := hu.ne_zero 0
  have hi : ∃ i, u 0 i ≠ 0 := by
    by_contra hn
    push Not at hn
    exact hzero (funext hn)
  obtain ⟨i, hi⟩ := hi
  have hrel : ∑ a : Fin 2, (![ -u 1 i, u 0 i] : Fin 2 → ℝ) a • u a = 0 := by
    ext j
    have hij := h i j
    simpa [Fin.sum_univ_two, s3FormDet, sub_eq_add_neg, mul_comm, add_comm]
      using hij
  have hc := Fintype.linearIndependent_iff.mp hu _ hrel 1
  exact hi hc

/-- An independent pair of forms can be normalized by explicit parameters. -/
public theorem s3_independent_forms_normalize (a b : Fin 2 → ℝ)
    (h : s3FormDet a b ≠ 0) (s t : ℝ) :
    let x := (b 1 * s - a 1 * t) / s3FormDet a b
    let y := (-b 0 * s + a 0 * t) / s3FormDet a b
    a 0 * x + a 1 * y = s ∧ b 0 * x + b 1 * y = t := by
  dsimp
  constructor <;> field_simp <;> simp only [s3FormDet] <;> ring

private theorem form_det_self (a : Fin 2 → ℝ) : s3FormDet a a = 0 := by
  unfold s3FormDet
  ring

private theorem form_det_swap (a b : Fin 2 → ℝ) :
    s3FormDet a b = -s3FormDet b a := by
  unfold s3FormDet
  ring

private theorem form_det_trans (a b c : Fin 2 → ℝ) (ha : a ≠ 0)
    (hab : s3FormDet a b = 0) (hac : s3FormDet a c = 0) :
    s3FormDet b c = 0 := by
  have hid (i : Fin 2) :
      a i * s3FormDet b c = b i * s3FormDet a c - c i * s3FormDet a b := by
    fin_cases i <;> norm_num [s3FormDet] <;> ring
  have hz (i : Fin 2) : a i * s3FormDet b c = 0 := by
    rw [hid, hab, hac]
    ring
  by_contra h
  apply ha
  ext i
  exact (mul_eq_zero.mp (hz i)).resolve_right h

private theorem form_det_left_ne_zero {a b : Fin 2 → ℝ}
    (h : s3FormDet a b ≠ 0) : a ≠ 0 := by
  intro ha
  simp [ha, s3FormDet] at h

private theorem form_det_right_ne_zero {a b : Fin 2 → ℝ}
    (h : s3FormDet a b ≠ 0) : b ≠ 0 := by
  intro hb
  simp [hb, s3FormDet] at h

private theorem form_pivot (u : Fin 3 → Fin 2 → ℝ)
    (hu : ∃ i j, s3FormDet (u i) (u j) ≠ 0)
    (i : Fin 3) (hi : u i ≠ 0) : ∃ j, s3FormDet (u i) (u j) ≠ 0 := by
  by_contra h
  push Not at h
  obtain ⟨j, k, hjk⟩ := hu
  exact hjk (form_det_trans _ _ _ hi (h j) (h k))

private theorem fin_three_remaining (i j k l : Fin 3)
    (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (hil : i ≠ l) (hjl : j ≠ l) : k = l := by
  omega

/-- Under failure of the first two border cases, there is at most one
coordinate with both coordinate forms nonzero. -/
public theorem s3_at_most_one_matched_coordinate
    (u v : Fin 3 → Fin 2 → ℝ)
    (hu : ∃ i j, s3FormDet (u i) (u j) ≠ 0)
    (hv : ∃ i j, s3FormDet (v i) (v j) ≠ 0)
    (hmatched : ∀ i, s3FormDet (u i) (v i) = 0)
    (hpair : ∀ i j, u i ≠ 0 → v i ≠ 0 → u j ≠ 0 → v j ≠ 0 →
      s3FormDet (u i) (u j) = 0)
    (i j : Fin 3) (hui : u i ≠ 0) (hvi : v i ≠ 0)
    (huj : u j ≠ 0) (hvj : v j ≠ 0) : i = j := by
  by_contra hij
  have huij := hpair i j hui hvi huj hvj
  have hvij : s3FormDet (v i) (v j) = 0 := by
    have h := form_det_trans (u j) (u i) (v j) huj
      (by rw [form_det_swap, huij, neg_zero]) (hmatched j)
    exact form_det_trans (u i) (v i) (v j) hui (hmatched i) h
  obtain ⟨k, hk⟩ := form_pivot u hu i hui
  obtain ⟨l, hl⟩ := form_pivot v hv i hvi
  have huk := form_det_right_ne_zero hk
  have hvl := form_det_right_ne_zero hl
  have hvk : v k = 0 := by
    by_contra h
    exact hk (hpair i k hui hvi huk h)
  have hul : u l = 0 := by
    by_contra h
    have huil := hpair i l hui hvi h hvl
    have huivl := form_det_trans (u l) (u i) (v l) h
      (by rw [form_det_swap, huil, neg_zero]) (hmatched l)
    exact hl (form_det_trans (u i) (v i) (v l) hui (hmatched i) huivl)
  have hik : i ≠ k := by
    rintro rfl
    exact hk (form_det_self _)
  have hjk : j ≠ k := by
    rintro rfl
    exact hk huij
  have hil : i ≠ l := by
    rintro rfl
    exact hl (form_det_self _)
  have hjl : j ≠ l := by
    rintro rfl
    exact hl hvij
  have hkl := fin_three_remaining i j k l hij hik hjk hil hjl
  exact huk (hkl ▸ hul)

/-- Two rank-two borders in three coordinates have a matched coordinate. -/
public theorem s3_exists_matched_coordinate
    (u v : Fin 3 → Fin 2 → ℝ)
    (hu : ∃ i j, s3FormDet (u i) (u j) ≠ 0)
    (hv : ∃ i j, s3FormDet (v i) (v j) ≠ 0) :
    ∃ i, u i ≠ 0 ∧ v i ≠ 0 := by
  by_contra h
  push Not at h
  obtain ⟨i, j, hij⟩ := hu
  obtain ⟨k, l, hkl⟩ := hv
  have hui := form_det_left_ne_zero hij
  have huj := form_det_right_ne_zero hij
  have hvk := form_det_left_ne_zero hkl
  have hvl := form_det_right_ne_zero hkl
  have hi : v i = 0 := h i hui
  have hj : v j = 0 := h j huj
  have hne : i ≠ j := by
    rintro rfl
    exact hij (form_det_self _)
  have hik : i ≠ k := fun e ↦ hvk (e ▸ hi)
  have hjk : j ≠ k := fun e ↦ hvk (e ▸ hj)
  have hil : i ≠ l := fun e ↦ hvl (e ▸ hi)
  have hjl : j ≠ l := fun e ↦ hvl (e ▸ hj)
  have e := fin_three_remaining i j k l hne hik hjk hil hjl
  exact hkl (e ▸ form_det_self (v k))

/-- Exhaustiveness of the three finite border configurations. The last
alternative retains independent forms on each of the two crossed supports. -/
public theorem s3_border_three_cases
    (u v : Fin 3 → Fin 2 → ℝ)
    (hu : ∃ i j, s3FormDet (u i) (u j) ≠ 0)
    (hv : ∃ i j, s3FormDet (v i) (v j) ≠ 0) :
    (∃ i, s3FormDet (u i) (v i) ≠ 0) ∨
    (∃ i j, u i ≠ 0 ∧ v i ≠ 0 ∧ u j ≠ 0 ∧ v j ≠ 0 ∧
      s3FormDet (u i) (u j) ≠ 0) ∨
    (∃ i j k : Fin 3, i ≠ j ∧ i ≠ k ∧ j ≠ k ∧
      u i ≠ 0 ∧ v i ≠ 0 ∧ s3FormDet (u i) (v i) = 0 ∧
      v j = 0 ∧ u k = 0 ∧
      s3FormDet (u i) (u j) ≠ 0 ∧ s3FormDet (v i) (v k) ≠ 0) := by
  classical
  by_cases hfirst : ∃ i, s3FormDet (u i) (v i) ≠ 0
  · exact Or.inl hfirst
  right
  by_cases hsecond : ∃ i j, u i ≠ 0 ∧ v i ≠ 0 ∧ u j ≠ 0 ∧ v j ≠ 0 ∧
      s3FormDet (u i) (u j) ≠ 0
  · exact Or.inl hsecond
  right
  have hm : ∀ i, s3FormDet (u i) (v i) = 0 := by
    simpa using hfirst
  have hp : ∀ i j, u i ≠ 0 → v i ≠ 0 → u j ≠ 0 → v j ≠ 0 →
      s3FormDet (u i) (u j) = 0 := by
    intro i j hui hvi huj hvj
    by_contra h
    exact hsecond ⟨i, j, hui, hvi, huj, hvj, h⟩
  obtain ⟨i, hui, hvi⟩ := s3_exists_matched_coordinate u v hu hv
  obtain ⟨j, hj⟩ := form_pivot u hu i hui
  obtain ⟨k, hk⟩ := form_pivot v hv i hvi
  have hij : i ≠ j := by
    rintro rfl
    exact hj (form_det_self _)
  have hik : i ≠ k := by
    rintro rfl
    exact hk (form_det_self _)
  have hvj : v j = 0 := by
    by_contra h
    exact hij (s3_at_most_one_matched_coordinate u v hu hv hm hp i j
      hui hvi (form_det_right_ne_zero hj) h)
  have huk : u k = 0 := by
    by_contra h
    exact hik (s3_at_most_one_matched_coordinate u v hu hv hm hp i k
      hui hvi h (form_det_right_ne_zero hk))
  have hjk : j ≠ k := by
    intro e
    exact form_det_right_ne_zero hj (e.symm ▸ huk)
  exact ⟨i, j, k, hij, hik, hjk, hui, hvi, hm i, hvj, huk, hj, hk⟩

/-- Global determinant convergence at any fixed pencil parameter. -/
public theorem s3_bordered_determinant_global_limit
    (B : Matrix (Fin 3) (Fin 3) ℝ) (u v l : Fin 3 → ℝ) :
    Tendsto (fun H : ℝ ↦ H⁻¹ ^ 2 *
      (s3Bordered (B + H • diagonal l) u v).det) atTop
      (𝓝 (-(u 0 * v 0 * l 1 * l 2 + u 1 * v 1 * l 0 * l 2 +
        u 2 * v 2 * l 0 * l 1))) := by
  have hi : Tendsto (fun H : ℝ ↦ H⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero
  have ht := ((hi.pow 2).mul_const (s3Bordered B u v).det).add
    (hi.mul_const (s3DiagonalLinearCoeff B u v l))
  have hs := ht.sub_const (u 0 * v 0 * l 1 * l 2 +
    u 1 * v 1 * l 0 * l 2 + u 2 * v 2 * l 0 * l 1)
  simp only [zero_pow (by decide : 2 ≠ 0), zero_mul, zero_add, zero_sub] at hs
  apply hs.congr'
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with H hH
  rw [s3_bordered_determinant_identity]
  field_simp

/-- When `c = 0`, one of the choices `(l₁,l₂) = (1,1),(1,2)`
avoids cancellation in the crossed-support discriminant. -/
public theorem s3_crossed_positive_discriminant_of_a_or_b_ne_zero
    (α m n a b : ℝ) (hα : α ≠ 0) (hm : m ≠ 0) (hn : n ≠ 0)
    (hab : a ≠ 0 ∨ b ≠ 0) :
    ∃ l₂ : ℝ, l₂ ≠ 0 ∧ 0 < (n * b - α * m * a * l₂) ^ 2 := by
  by_cases h : n * b - α * m * a ≠ 0
  · exact ⟨1, one_ne_zero, by simpa using sq_pos_of_ne_zero h⟩
  have he : n * b - α * m * a = 0 := not_ne_iff.mp h
  have htwo : n * b - α * m * a * 2 ≠ 0 := by
    intro hz
    have ha : α * m * a = 0 := by linarith
    have ha0 : a = 0 := (mul_eq_zero.mp ha).resolve_left (mul_ne_zero hα hm)
    have hb : n * b = 0 := by linarith
    have hb0 : b = 0 := (mul_eq_zero.mp hb).resolve_left hn
    rcases hab with ha | hb
    · exact ha ha0
    · exact hb hb0
  exact ⟨2, by norm_num, sq_pos_of_ne_zero htwo⟩

/-- Affine determinant roots give a four-term decomposition when the
coefficient of the affine parameter is invertible. -/
public theorem s3_pencil_rank_le_four_of_affine_distinct_roots
    (X Y : Matrix (Fin 4) (Fin 4) ℝ) (hY : Y.det ≠ 0)
    (r : Fin 4 → ℝ) (hr : Function.Injective r)
    (hz : ∀ i, (X + r i • Y).det = 0) :
    HasRankLe (![X, Y] : Tensor3 ℝ 4 4 2) 4 := by
  have h := s3_pencil_rank_le_four_of_distinct_roots Y (-X) hY r hr
    (fun i ↦ by simpa [sub_neg_eq_add, add_comm] using hz i)
  have hm := hasRankLe_slice_map (!![0, -1; 1, 0]) h
  convert hm using 1
  funext i
  fin_cases i <;> simp [Fin.sum_univ_two]

/-- Finite-scale completion of the normalized independent matched-pair
case. The other four border entries and all upper blocks are arbitrary. -/
public theorem s3_independent_matched_normalized_completion
    (B₀ B₁ : Matrix (Fin 3) (Fin 3) ℝ)
    (u₀ u₁ v₀ v₁ : Fin 3 → ℝ)
    (hu₀ : u₀ 0 = 0) (hu₁ : u₁ 0 = 1)
    (hv₀ : v₀ 0 = 1) (hv₁ : v₁ 0 = -1) :
    ∃ H : ℝ, HasRankLe
      (![s3Bordered (B₀ + H • diagonal ![0, -2, -3]) u₀ v₀,
         s3Bordered (B₁ + H • diagonal ![0, 3, 4]) u₁ v₁] :
       Tensor3 ℝ 4 4 2) 4 := by
  let X (H : ℝ) := s3Bordered (B₀ + H • diagonal ![0, -2, -3]) u₀ v₀
  let Y (H : ℝ) := s3Bordered (B₁ + H • diagonal ![0, 3, 4]) u₁ v₁
  let f (H s : ℝ) := H⁻¹ ^ 2 * (X H + s • Y H).det
  let p (s : ℝ) := -s * (1 - s) * (3 * s - 2) * (4 * s - 3)
  have hid (H s : ℝ) : X H + s • Y H =
      s3Bordered (B₀ + s • B₁ + H • diagonal ![0, 3*s-2, 4*s-3])
        (u₀ + s • u₁) (v₀ + s • v₁) := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [X, Y, s3Bordered, Matrix.diagonal_apply] <;> ring
  have hlim (s : ℝ) : Tendsto (fun H ↦ f H s) atTop (𝓝 (p s)) := by
    have h := s3_bordered_determinant_global_limit (B₀ + s • B₁)
      (u₀ + s • u₁) (v₀ + s • v₁) ![0, 3*s-2, 4*s-3]
    simpa [f, hid, p, hu₀, hu₁, hv₀, hv₁, mul_assoc, sub_eq_add_neg] using h
  let a : Fin 4 → ℝ := ![-1/10, 3/5, 73/100, 9/10]
  let b : Fin 4 → ℝ := ![1/10, 7/10, 77/100, 11/10]
  have hroots : ∀ᶠ H : ℝ in atTop, ∃ r : Fin 4 → ℝ,
      Function.Injective r ∧ ∀ i, f H (r i) = 0 := by
    apply s3_eventually_four_roots_of_sign_changes f
      (by intro H; dsimp [f]; fun_prop) a b (p ∘ a) (p ∘ b)
    · intro i
      fin_cases i <;> norm_num [a, b]
    · intro i j hij
      fin_cases i <;> fin_cases j <;> norm_num [a, b] at *
    · intro i
      exact hlim (a i)
    · intro i
      exact hlim (b i)
    · intro i
      fin_cases i <;> norm_num [a, b, p, Function.comp_def]
  have hYlim : Tendsto (fun H ↦ H⁻¹ ^ 2 * (Y H).det) atTop (𝓝 12) := by
    have h := s3_bordered_determinant_global_limit B₁ u₁ v₁ ![0, 3, 4]
    norm_num [Y, hu₁, hv₁] at h ⊢
    exact h
  have hY : ∀ᶠ H : ℝ in atTop, (Y H).det ≠ 0 := by
    have hn := hYlim.eventually_ne (by norm_num : (12 : ℝ) ≠ 0)
    filter_upwards [hn] with H hH
    exact fun h ↦ hH (by rw [h, mul_zero])
  obtain ⟨H, hH, hroots, hY⟩ :=
    (eventually_gt_atTop (0 : ℝ) |>.and (hroots.and hY)).exists
  obtain ⟨r, hr, hz⟩ := hroots
  refine ⟨H, s3_pencil_rank_le_four_of_affine_distinct_roots (X H) (Y H) hY r hr ?_⟩
  intro i
  exact (mul_eq_zero.mp (hz i)).resolve_left (pow_ne_zero 2 (inv_ne_zero (ne_of_gt hH)))

/-- The `1 + 3 + 4` consequence for the normalized independent-pair branch,
with no completion witness assumed. -/
public theorem s3_diagonal_schurCore_hasRankLe_eight_of_independent_matched_normalized
    (T : Tensor3 ℝ 4 4 4) (B B₀ B₁ : Matrix (Fin 3) (Fin 3) ℝ)
    (u v d u₀ u₁ v₀ v₁ : Fin 3 → ℝ)
    (h₀ : T 0 = diagonal ![1, 1, 1, 0])
    (h₁ : T 1 = s3Bordered B₀ u₀ v₀)
    (h₂ : T 2 = s3Bordered B₁ u₁ v₁)
    (h₃ : T 3 = s3Bordered B u v + diagonal ![0, 0, 0, 1])
    (hcore : B - vecMulVec u v = diagonal d)
    (hu₀ : u₀ 0 = 0) (hu₁ : u₁ 0 = 1)
    (hv₀ : v₀ 0 = 1) (hv₁ : v₁ 0 = -1) :
    HasRankLe T 8 := by
  obtain ⟨H, hH⟩ := s3_independent_matched_normalized_completion
    B₀ B₁ u₀ u₁ v₀ v₁ hu₀ hu₁ hv₀ hv₁
  apply s3_diagonal_schurCore_hasRankLe_eight_of_completion T B u v d
    ![0, -2*H, -3*H] ![0, 3*H, 4*H] h₀ h₃ hcore
  convert hH using 1
  funext k
  fin_cases k
  · rw [h₁]
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [s3Bordered, Matrix.diagonal_apply] <;> ring
  · rw [h₂]
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [s3Bordered, Matrix.diagonal_apply] <;> ring


end Maxrank444.Real
