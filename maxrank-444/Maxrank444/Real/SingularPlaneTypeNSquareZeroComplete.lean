module

public import Maxrank444.Real.SingularPlaneTypeNSquareZero
public import Maxrank444.Real.SingularPlaneTypeNSquareEll
import Mathlib.Tactic
import Mathlib.Topology.Order.IntermediateValue
/-!
# Real eigenframes for the zero-core common-square pencil
Repeated roots are handled by eigenspace dimensions. All changes of pencil
coordinates are projective, so a simple root at infinity is allowed.
-/
@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial Module
open scoped Topology
private theorem complete_eigenframe {n : ℕ} (M : BorderMatrix4) (r : Fin n → ℝ) (hr : Function.Injective r) (k : Fin n → ℕ) (hk : ∑ i, k i = 4)
    (hdim : ∀ i, k i ≤ finrank ℝ (Module.End.eigenspace M.toLin' (r i))) : ∃ S : BorderMatrix4, ∃ d : Fin 4 → ℝ,
      S.det ≠ 0 ∧ S⁻¹ * M * S = diagonal d := by
  choose v hv using fun i ↦ exists_linearIndependent_of_le_finrank (hdim i)
  let w : (i : Fin n) → Fin (k i) → BorderVector4 := fun i j ↦ v i j
  have hw (i) : LinearIndependent ℝ (w i) := (hv i).map' _ (Submodule.ker_subtype _)
  have hs (i) : Submodule.span ℝ (Set.range (w i)) ≤ Module.End.eigenspace M.toLin' (r i) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨j, rfl⟩
    exact (v i j).property
  have hi := (Module.End.eigenspaces_iSupIndep M.toLin').comp hr
  have hl : LinearIndependent ℝ (fun x : (Σ i, Fin (k i)) ↦ w x.1 x.2) := by
    apply linearIndependent_iUnion_finite hw; intro i t _ ht; exact (hi.disjoint_biSup ht).mono (hs i) (iSup_mono fun j ↦ iSup_mono fun _ ↦ hs j)
  let e : (Σ i, Fin (k i)) ≃ Fin 4 := Fintype.equivFinOfCardEq (by
    simpa only [Fintype.card_sigma, Fintype.card_fin] using hk)
  let z : Fin 4 → BorderVector4 := fun i ↦ w (e.symm i).1 (e.symm i).2
  let d : Fin 4 → ℝ := fun i ↦ r (e.symm i).1
  let S : BorderMatrix4 := fun i j ↦ z j i
  have hu : IsUnit S := Matrix.linearIndependent_col_iff_isUnit.mp (hl.comp _ e.symm.injective)
  have hS : S.det ≠ 0 := ((Matrix.isUnit_iff_isUnit_det S).mp hu).ne_zero
  have he (i) : M *ᵥ z i = d i • z i := Module.End.mem_eigenspace_iff.mp (v (e.symm i).1 (e.symm i).2).property
  have hm : M * S = S * diagonal d := by
    ext i j; rw [Matrix.mul_apply, Matrix.mul_diagonal]; simpa only [S, Matrix.mulVec, dotProduct, Pi.smul_apply, smul_eq_mul, mul_comm]
      using congrFun (he j) i
  refine ⟨S, d, hS, ?_⟩
  rw [Matrix.mul_assoc, hm, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul S (isUnit_iff_ne_zero.mpr hS), Matrix.one_mul]
private theorem complete_nullity (M : BorderMatrix4) (r : ℝ) (k : ℕ) (h : (M - r • (1 : BorderMatrix4)).rank ≤ k) :
    4 - k ≤ finrank ℝ (Module.End.eigenspace M.toLin' r) := by
  have he : Module.End.eigenspace M.toLin' r = LinearMap.ker (M - r • (1 : BorderMatrix4)).mulVecLin := by
    ext v; simp only [Module.End.mem_eigenspace_iff, LinearMap.mem_ker, Matrix.mulVecLin_apply, Matrix.toLin'_apply, Matrix.sub_mulVec,
      Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero]
  rw [he]
  have hn := (M - r • (1 : BorderMatrix4)).mulVecLin.finrank_range_add_finrank_ker
  change (M - r • (1 : BorderMatrix4)).rank + _ = _ at hn; simp only [Module.finrank_pi, Fintype.card_fin] at hn
  omega
/-- A triple real characteristic root with rank at most one at that root,
and a different simple real root, give a real eigenframe. -/
public theorem real_4x4_diag_of_triple_nullity3_one_simple (M : BorderMatrix4) (r₀ r₁ : ℝ) (hr : r₀ ≠ r₁)
    (hchar : M.charpoly = (X - C r₀) ^ 3 * (X - C r₁)) (hnull : (M - r₀ • (1 : BorderMatrix4)).rank ≤ 1) : ∃ S : BorderMatrix4, ∃ d : Fin 4 → ℝ,
      S.det ≠ 0 ∧ S⁻¹ * M * S = diagonal d := by
  have he : Module.End.HasEigenvalue M.toLin' r₁ := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin']; simp [hchar, Polynomial.IsRoot]
  have hi : Function.Injective (![r₀, r₁] : Fin 2 → ℝ) := by
    intro i j hij; fin_cases i <;> fin_cases j <;> simp_all
  apply complete_eigenframe M ![r₀, r₁] hi ![3, 1] (by decide); intro i; fin_cases i
  · exact complete_nullity M r₀ 1 hnull
  · exact Module.End.pos_finrank_genEigenspace_of_hasEigenvalue he (by decide : 0 < 1)
private theorem complete_rank_neg (M : BorderMatrix4) : (-M).rank = M.rank := by
  simpa only [neg_one_smul] using Matrix.rank_smul_of_mem_nonZeroDivisors M
    (mem_nonZeroDivisors_of_ne_zero (by norm_num : (-1:ℝ) ≠ 0))
private theorem complete_rank_singular (M : BorderMatrix4) (hm : M.det = 0) : M.rank ≤ 3 := by
  by_contra h
  have he : M.rank = Fintype.card (Fin 4) := by
    have := M.rank_le_card_width
    simp only [Fintype.card_fin] at *
    omega
  have hu := Matrix.mulVec_surjective_iff_isUnit.mp (Matrix.mulVec_surjective_iff_rank_eq_card.mpr he)
  exact ((Matrix.isUnit_iff_isUnit_det M).mp hu).ne_zero hm
private theorem complete_pencil_frame {n : ℕ} (G H : BorderMatrix4) (hg : G.det ≠ 0) (r : Fin n → ℝ) (hr : Function.Injective r)
    (k : Fin n → ℕ) (hk : ∑ i, k i = 4) (hd : ∀ i, (r i • G - H).rank ≤ 4 - k i) : HasRankLe (![G, H] : Tensor3 ℝ 4 4 2) 4 := by
  have hu := isUnit_iff_ne_zero.mpr hg
  have hm (t : ℝ) : G⁻¹ * H - t • (1 : BorderMatrix4) = G⁻¹ * (H - t • G) := by
    simp [Matrix.mul_sub, Matrix.nonsing_inv_mul G hu]
  obtain ⟨S, d, hS, he⟩ := complete_eigenframe (G⁻¹ * H) r hr k hk (by
    intro i
    have hn := complete_nullity (G⁻¹ * H) (r i) (4 - k i) (by
      rw [hm]; apply (Matrix.rank_mul_le_right _ _).trans; rw [← neg_sub, complete_rank_neg]; exact hd i)
    have hi : k i ≤ 4 := by
      have := Finset.single_le_sum (fun j _ ↦ Nat.zero_le (k j)) (Finset.mem_univ i)
      omega
    simpa only [Nat.sub_sub_self hi] using hn)
  exact regular_pencil_eigenframe_hasRankLe_four G H S d hg hS
    (by simpa only [Matrix.mul_assoc] using he)
private theorem complete_projective_triple (A B : BorderMatrix4) (h₀ h₁ : ℝ) (h₀n : h₀ ≠ 0) (ha : A.rank ≤ 1)
    (hd : ∀ r l : ℝ, (r • A + l • B).det = l^3 * (h₀*r + h₁*l)) : HasRankLe (![A, B] : Tensor3 ℝ 4 4 2) 4 := by
  obtain ⟨t, ht, htn⟩ : ∃ t : ℝ, t ≠ 0 ∧ h₀ + h₁*t ≠ 0 := by
    by_cases h : h₀ + h₁ = 0
    · exact ⟨2, by norm_num, by intro hh; apply h₀n; linarith⟩
    · exact ⟨1, by norm_num, by simpa using h⟩
  let G := A + t • B
  have hg : G.det ≠ 0 := by
    have he := hd 1 t
    change (A + t • B).det ≠ 0; rw [show (A + t • B).det = t^3*(h₀+h₁*t) by simpa using he]; exact mul_ne_zero (pow_ne_zero 3 ht) htn
  let x := h₀ / (h₀ + h₁*t)
  have hx : x ≠ 0 := div_ne_zero h₀n htn
  have hm (y : ℝ) : y • G - A = (y-1) • A + (y*t) • B := by module
  have hz : (x • G - A).det = 0 := by
    rw [hm, hd]
    have hh : h₀*(x-1)+h₁*(x*t) = 0 := by dsimp [x]; field_simp; ring
    rw [hh, mul_zero]
  have hb : (x • G - A).rank ≤ 3 := by
    exact complete_rank_singular _ hz
  have hr : Function.Injective (![0, x] : Fin 2 → ℝ) := by
    intro i j hij; fin_cases i <;> fin_cases j <;> simp_all
  have hp := complete_pencil_frame G A hg ![0, x] hr ![3, 1] (by decide) (by
    intro i; fin_cases i
    · change (0 • G - A).rank ≤ 1
      simpa only [zero_smul, zero_sub, complete_rank_neg] using ha
    · exact hb)
  have hback := hasRankLe_slice_map (!![0, 1; t⁻¹, -t⁻¹] : Matrix (Fin 2) (Fin 2) ℝ) hp
  convert hback using 1
  ext i u v; fin_cases i <;> simp [Fin.sum_univ_two, G]; field_simp; ring
private def complete_value (f : Fin 2 → ℝ) (r l : ℝ) : ℝ := r*f 0+l*f 1
private theorem complete_matrix_pencil (a b c d U V k P Q j m : Fin 2 → ℝ) (r l : ℝ) : r • typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) 0
      (U 0) (V 0) (k 0) (P 0) (Q 0) (j 0) (m 0) + l • typeNSquareZeroMatrix (a 1) (b 1) (c 1) (d 1) 1 (U 1) (V 1) (k 1) (P 1) (Q 1) (j 1) (m 1) =
    typeNSquareZeroMatrix (complete_value a r l) (complete_value b r l) (complete_value c r l) (complete_value d r l) l
      (complete_value U r l) (complete_value V r l) (complete_value k r l) (complete_value P r l) (complete_value Q r l) (complete_value j r l)
      (complete_value m r l) := by
  ext i t; fin_cases i <;> fin_cases t <;> simp [typeNSquareZeroMatrix, complete_value]
/-- The exceptional rank-one block in §5.2(iv) closes projectively, including
a simple determinant root at infinity. -/
public theorem typeN_square_zero_triple_hasRankLe_eight (a b c d k j m : Fin 2 → ℝ) (ha : a 0 ≠ 0) (hb : b 0 = 0) (hc : c 0 = 0)
    (hd : d 0 = 0) (hd₁ : d 1 ≠ 0) (hk : k 0 = 0) (hj : j 0 = 0) (hm : m 0 ≠ 0) :
    HasRankLe (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m) 8 := by
  obtain ⟨u, p, _, _, _, hr, hh⟩ := typeNSquareZero_exists_triple_certificate (a 0) (m 0) (d 1) (k 1) (j 1) (mul_ne_zero ha hm) hd₁
  let U : Fin 2 → ℝ := ![u, 0]
  let P : Fin 2 → ℝ := ![p, 0]
  let A := typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) 0 u 0 (k 0) p 0 (j 0) (m 0)
  let B := typeNSquareZeroMatrix (a 1) (b 1) (c 1) (d 1) 1 (U 1) 0 (k 1) (P 1) 0 (j 1) (m 1)
  have hA : A.rank ≤ 1 := by simpa only [A, hb, hc, hd, hk, hj] using hr
  apply typeN_square_zero_of_corrected_pencil a b c d ![0, 1] k j m U 0 P 0; apply complete_projective_triple A B (d 1*(k 1*p+j 1*u-k 1*j 1*a 0-m 0))
    (k 1*c 1*j 1*b 1+d 1*(k 1*P 1-k 1*j 1*a 1-m 1)) hh hA
  intro r l
  have he := complete_matrix_pencil a b c d U 0 k P 0 j m r l
  change r • A + l • B = _ at he; rw [he]; simp only [complete_value, hb, hc, hd, hk, hj, mul_zero, zero_add, Pi.zero_apply]
  rw [typeNSquareZeroMatrix_det]; simp [U, P]; ring
private theorem complete_small {n : ℕ} (f : Fin n → ℝ → ℝ) (hc : ∀ i, Continuous (f i)) (hp : ∀ i, 0 < f i 0) : ∃ t : ℝ, 0 < t ∧ ∀ i, 0 < f i t := by
  have he : ∀ᶠ t in nhds (0:ℝ), ∀ i, 0 < f i t := Filter.eventually_all.mpr fun i ↦
      (hc i).continuousAt.eventually (lt_mem_nhds (hp i))
  obtain ⟨ε, hε, hh⟩ := Metric.eventually_nhds_iff.mp he
  refine ⟨ε/2, by positivity, hh ?_⟩
  rw [Real.dist_eq, sub_zero, abs_of_pos (by positivity : 0 < ε/2)]; linarith
private theorem complete_interval {f : ℝ → ℝ} (hf : Continuous f) {a b : ℝ} (hab : a < b) (hs : f a * f b < 0) : ∃ x, a < x ∧ x < b ∧ f x = 0 := by
  have hn : f a ≠ 0 ∧ f b ≠ 0 := ⟨by intro h; simp [h] at hs, by intro h; simp [h] at hs⟩
  have he : ∃ x ∈ Set.Icc a b, f x = 0 := by
    rcases mul_neg_iff.mp hs with h | h
    · exact intermediate_value_Icc' hab.le hf.continuousOn ⟨h.2.le, h.1.le⟩
    · exact intermediate_value_Icc hab.le hf.continuousOn ⟨h.1.le, h.2.le⟩
  obtain ⟨x, hx, hz⟩ := he
  exact ⟨x, lt_of_le_of_ne hx.1 (fun h ↦ hn.1 (h ▸ hz)), lt_of_le_of_ne hx.2 (fun h ↦ hn.2 (h ▸ hz)), hz⟩
private theorem complete_roots {n : ℕ} (f : ℝ → ℝ) (hf : Continuous f) (a b : Fin n → ℝ) (hab : ∀ i, a i < b i) (hsep : ∀ i j, i < j → b i ≤ a j)
    (hs : ∀ i, f (a i) * f (b i) < 0) : ∃ r : Fin n → ℝ, Function.Injective r ∧ ∀ i, f (r i) = 0 := by
  choose r hra hrb hr using fun i ↦ complete_interval hf (hab i) (hs i)
  refine ⟨r, StrictMono.injective ?_, hr⟩
  intro i j hij; exact (lt_of_lt_of_le (hrb i) (hsep i j hij)).trans (hra j)
private theorem complete_four_roots (A B : BorderMatrix4) (β : ℝ) (hg : (A + β • B).det ≠ 0) (r : Fin 4 → ℝ) (hr : Function.Injective r)
    (hz : ∀ i, (A + r i • B).det = 0) : HasRankLe (![A, B] : Tensor3 ℝ 4 4 2) 4 := by
  have hn (i) : β - r i ≠ 0 := by
    intro h; exact hg (sub_eq_zero.mp h ▸ hz i)
  let e : Fin 4 → ℝ := fun i ↦ (β-r i)⁻¹
  have hi : Function.Injective e := by
    intro i j hij; apply hr
    have hh := inv_injective hij
    linarith
  have hm (i) : e i • (A + β • B) - B = e i • (A + r i • B) := by
    have he : e i * β - 1 = e i * r i := by dsimp [e]; field_simp [hn i]; ring
    ext u v; simp only [Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
    linear_combination B u v * he
  have hp := complete_pencil_frame (A + β • B) B hg e hi (fun _ ↦ 1)
    (by simp) (by
      intro i; apply complete_rank_singular; rw [hm, Matrix.det_smul, hz, mul_zero])
  have hh := hasRankLe_slice_map (!![1, -β; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) hp
  convert hh using 1
  ext i u v; fin_cases i <;> simp [Fin.sum_univ_two]
private theorem complete_opposite (a b c : ℝ) (ha : 0 < a*c) (hb : b*c < 0) : a*b < 0 := by
  have hh := mul_neg_of_pos_of_neg ha hb
  rw [show (a*c)*(b*c) = (a*b)*c^2 by ring] at hh
  rcases mul_neg_iff.mp hh with h | h
  · exact False.elim ((not_lt_of_ge (sq_nonneg c)) h.2)
  · exact h.1
/-- The nonzero constant-term branch of §5.1 admits a correction with four
distinct real determinant roots. Fixed sign tests suffice for the finite scale. -/
public theorem typeN_square_zero_constant_ne_zero_hasRankLe_eight (a b c d k j m : Fin 2 → ℝ) (hT : -j 0*k 0*(a 0*d 0-b 0*c 0) ≠ 0) :
    HasRankLe (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m) 8 := by
  let T := -j 0*k 0*(a 0*d 0-b 0*c 0)
  let f : ℝ → ℝ → ℝ := fun t x ↦
    -T*x^2*(1-x)*(1+x) +
    t*x*(-complete_value k 1 x*complete_value c 1 x*(-T)*(1+x) - complete_value j 1 x*complete_value b 1 x*(1-x)) -
    t^2*(complete_value j 1 x*complete_value k 1 x* (complete_value a 1 x*complete_value d 1 x- complete_value b 1 x*complete_value c 1 x) +
      complete_value d 1 x*x^2*complete_value m 1 x)
  obtain ⟨t, ht, hs⟩ := complete_small (![fun t ↦ f t (-2)*T, fun t ↦ -f t (-1/2)*T, fun t ↦ -f t (1/2)*T, fun t ↦ f t 2*T] : Fin 4 → ℝ → ℝ)
    (by intro i; fin_cases i <;> dsimp [f] <;> fun_prop)
    (by intro i; fin_cases i <;> dsimp [f] <;> nlinarith [sq_pos_of_ne_zero hT])
  have ht₀ : t ≠ 0 := ne_of_gt ht
  let V : Fin 2 → ℝ := ![t⁻¹, -t⁻¹]
  let Q : Fin 2 → ℝ := ![-T*t⁻¹, -T*t⁻¹]
  let A := typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) 0 0 (V 0) (k 0) 0 (Q 0) (j 0) (m 0)
  let B := typeNSquareZeroMatrix (a 1) (b 1) (c 1) (d 1) 1 0 (V 1) (k 1) 0 (Q 1) (j 1) (m 1)
  have he (x : ℝ) : t^2*(A + x • B).det = f t x := by
    have hh := complete_matrix_pencil a b c d 0 V k 0 Q j m 1 x
    simp only [one_smul] at hh; change A + x • B = _ at hh; rw [hh, typeNSquareZeroMatrix_det]; dsimp [complete_value, V, Q, f]; field_simp; ring
  have hf₀ : f t 0 = t^2*T := by simp [f, complete_value, T]
  have hs' : ∀ i : Fin 4, f t (![-2, -1/2, 0, 1/2] i) * f t (![-1/2, 0, 1/2, 2] i) < 0 := by
    have h0 := hs 0
    have h1 := hs 1
    have h2 := hs 2
    have h3 := hs 3
    change 0 < f t (-2)*T at h0; change 0 < -f t (-1/2)*T at h1; change 0 < -f t (1/2)*T at h2; change 0 < f t 2*T at h3; intro i
    fin_cases i <;> dsimp
    · exact complete_opposite _ _ T h0 (by linarith)
    · rw [hf₀, show f t (-1/2)*(t^2*T) = t^2*(f t (-1/2)*T) by ring]
      exact mul_neg_of_pos_of_neg (sq_pos_of_pos ht) (by linarith)
    · rw [hf₀, show (t^2*T)*f t (1/2) = t^2*(f t (1/2)*T) by ring]
      exact mul_neg_of_pos_of_neg (sq_pos_of_pos ht) (by linarith)
    · rw [mul_comm]
      exact complete_opposite _ _ T h3 (by linarith)
  obtain ⟨r, hr, hz⟩ := complete_roots (f t)
    (by dsimp [f, complete_value]; fun_prop)
    ![-2, -1/2, 0, 1/2] ![-1/2, 0, 1/2, 2]
    (by intro i; fin_cases i <;> norm_num)
    (by intro i j hij; fin_cases i <;> fin_cases j <;> norm_num at *) hs'
  apply typeN_square_zero_of_corrected_pencil a b c d ![0, 1] k j m 0 V 0 Q
  have hg : (A + (-2:ℝ) • B).det ≠ 0 := by
    intro hh
    have hh' := he (-2)
    rw [hh, mul_zero] at hh'
    have hpos := hs 0
    change 0 < f t (-2)*T at hpos; rw [← hh'] at hpos; norm_num at hpos
  apply complete_four_roots A B (-2) hg r hr; intro i
  have hh := he (r i)
  rw [hz i] at hh; exact (mul_eq_zero.mp hh).resolve_left (pow_ne_zero 2 ht₀)
private theorem complete_cons_injective {n : ℕ} (r : Fin n → ℝ) (hr : Function.Injective r) (hn : ∀ i, r i ≠ 0) :
    Function.Injective (Fin.cons 0 r) := by
  intro i j hij
  cases i using Fin.cases with
  | zero =>
    cases j using Fin.cases with
    | zero => rfl
    | succ j => exact (hn j hij.symm).elim
  | succ i =>
    cases j using Fin.cases with
    | zero => exact (hn i hij).elim
    | succ j => exact congrArg Fin.succ (hr hij)
private def complete_delta₁ (a b c d : Fin 2 → ℝ) : ℝ := a 0*d 1+a 1*d 0-b 0*c 1-b 1*c 0
private def complete_T₁ (a b c d k j : Fin 2 → ℝ) : ℝ := j 0*k 0*complete_delta₁ a b c d + (j 0*k 1+j 1*k 0)*(a 0*d 0-b 0*c 0)
private theorem complete_simple_zero (a b c d k j m : Fin 2 → ℝ) (u v p q : ℝ) (hvq : v*q ≠ 0) (hT : j 0*k 0*(a 0*d 0-b 0*c 0) = 0)
    (hH : k 0*(d 0*p-c 0*q)+j 0*(d 0*u-b 0*v) ≠ 0 ∨ complete_T₁ a b c d k j ≠ 0) :
    HasRankLe (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m) 8 := by
  let D₀ := a 0*d 0-b 0*c 0
  let D₁ := complete_delta₁ a b c d
  let D₂ := a 1*d 1-b 1*c 1
  let T₁ := complete_T₁ a b c d k j
  let H := k 0*(d 0*p-c 0*q)+j 0*(d 0*u-b 0*v)
  let R : ℝ → ℝ := fun x ↦ T₁+ (j 0*k 0*D₂+(j 0*k 1+j 1*k 0)*D₁+j 1*k 1*D₀)*x+ ((j 0*k 1+j 1*k 0)*D₂+j 1*k 1*D₁)*x^2+j 1*k 1*D₂*x^3
  let f : ℝ → ℝ → ℝ := fun t x ↦
    v*q*x*(1-x)*(1+x)+t*(complete_value k 1 x* (complete_value d 1 x*p-complete_value c 1 x*q*(1+x))+
      complete_value j 1 x*(complete_value d 1 x*u-complete_value b 1 x*v*(1-x)))-
      t^2*(R x+complete_value d 1 x*x*complete_value m 1 x)
  let χ : ℝ → ℝ := fun t ↦ if H = 0 then -T₁ else H-t*T₁
  have hχ : χ 0 ≠ 0 := by
    by_cases hh : H = 0
    · have hn : T₁ ≠ 0 := hH.resolve_left (fun hn ↦ hn hh)
      simpa [χ, hh] using hn
    · simp [χ, hh]
  obtain ⟨t, ht, hs⟩ := complete_small (![fun t ↦ f t (-2)*(v*q), fun t ↦ -f t (-1/2)*(v*q),
      fun t ↦ f t (1/2)*(v*q), fun t ↦ -f t 2*(v*q), fun t ↦ (χ t)^2] :
      Fin 5 → ℝ → ℝ)
    (by intro i; fin_cases i <;> dsimp [f, χ] <;>
      first | fun_prop | (split_ifs <;> fun_prop))
    (by intro i; fin_cases i
        all_goals first | exact sq_pos_of_ne_zero hχ | (dsimp [f]; nlinarith [sq_pos_of_ne_zero hvq]))
  have ht₀ := ne_of_gt ht
  have h0 := hs 0
  have h1 := hs 1
  have h2 := hs 2
  have h3 := hs 3
  have h4 := hs 4
  change 0 < f t (-2)*(v*q) at h0; change 0 < -f t (-1/2)*(v*q) at h1; change 0 < f t (1/2)*(v*q) at h2; change 0 < -f t 2*(v*q) at h3
  change 0 < (χ t)^2 at h4
  have hf₀ : f t 0 = t*H-t^2*T₁ := by simp [f, R, H, complete_value]
  have hf₀n : f t 0 ≠ 0 := by
    have hn := (sq_pos_iff.mp h4)
    rw [hf₀]
    by_cases hh : H = 0
    · have he : t*H-t^2*T₁ = t^2*χ t := by simp [χ, hh]
      rw [he]; exact mul_ne_zero (pow_ne_zero 2 ht₀) hn
    · have he : t*H-t^2*T₁ = t*χ t := by simp [χ, hh]; ring
      rw [he]; exact mul_ne_zero ht₀ hn
  obtain ⟨r, hr, hz⟩ := complete_roots (f t)
    (by dsimp [f, R, complete_value]; fun_prop)
    (![-2, -1/2, 1/2] : Fin 3 → ℝ) ![-1/2, 1/2, 2]
    (by intro i; fin_cases i <;> norm_num)
    (by intro i j hij; fin_cases i <;> fin_cases j <;> norm_num at *) (by
      intro i; fin_cases i <;> dsimp
      · exact complete_opposite _ _ (v*q) h0 (by linarith)
      · rw [mul_comm]
        exact complete_opposite _ _ (v*q) h2 (by linarith)
      · exact complete_opposite _ _ (v*q) h2 (by linarith))
  have hr₀ (i) : r i ≠ 0 := by intro hh; exact hf₀n (hh ▸ hz i)
  let U : Fin 2 → ℝ := ![u/t, 0]
  let V : Fin 2 → ℝ := ![v/t, -v/t]
  let P : Fin 2 → ℝ := ![p/t, 0]
  let Q : Fin 2 → ℝ := ![q/t, q/t]
  let A := typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) 0 (U 0) (V 0) (k 0) (P 0) (Q 0) (j 0) (m 0)
  let B := typeNSquareZeroMatrix (a 1) (b 1) (c 1) (d 1) 1 (U 1) (V 1) (k 1) (P 1) (Q 1) (j 1) (m 1)
  have he (x : ℝ) : t^2*(A+x • B).det = x*f t x := by
    have hh := complete_matrix_pencil a b c d U V k P Q j m 1 x
    simp only [one_smul] at hh; change A+x • B = _ at hh; rw [hh, typeNSquareZeroMatrix_det]
    dsimp [complete_value, U, V, P, Q, f, R, T₁, complete_T₁, D₀, D₁, D₂, complete_delta₁]
    field_simp
    linear_combination -t^2*hT
  have hg : (A+(-2:ℝ) • B).det ≠ 0 := by
    intro hh
    have hh' := he (-2)
    rw [hh, mul_zero] at hh'
    have hfn : f t (-2) = 0 := by linarith
    rw [hfn, zero_mul] at h0; exact (lt_irrefl 0) h0
  apply typeN_square_zero_of_corrected_pencil a b c d ![0, 1] k j m U V P Q
  apply complete_four_roots A B (-2) hg (Fin.cons 0 r) (complete_cons_injective r hr hr₀); intro i
  cases i using Fin.cases with
  | zero =>
    change (A+0 • B).det = 0; simp only [zero_smul, add_zero]
    have hh := he 0
    simp only [zero_smul, add_zero, zero_mul] at hh; exact (mul_eq_zero.mp hh).resolve_left (pow_ne_zero 2 ht₀)
  | succ i =>
    have hh := he (r i)
    rw [hz i, mul_zero] at hh; exact (mul_eq_zero.mp hh).resolve_left (pow_ne_zero 2 ht₀)
/-- All nonzero first-order functionals in §5.1 close without an independence
assumption on the fixed forms. -/
public theorem typeN_square_zero_first_order_hasRankLe_eight (a b c d k j m : Fin 2 → ℝ)
    (hn : ¬ (k 0*d 0 = 0 ∧ k 0*c 0 = 0 ∧ j 0*d 0 = 0 ∧ j 0*b 0 = 0)) : HasRankLe (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m) 8 := by
  by_cases hT : -j 0*k 0*(a 0*d 0-b 0*c 0) = 0
  · obtain ⟨u, v, p, q, hvq, hh⟩ := typeNSquareZero_exists_first_order_values (b 0) (c 0) (d 0) (k 0) (j 0) hn
    apply complete_simple_zero a b c d k j m u v p q hvq _ (Or.inl hh)
    linear_combination -hT
  · exact typeN_square_zero_constant_ne_zero_hasRankLe_eight a b c d k j m hT
private theorem complete_double (A B : BorderMatrix4) (a b c s : ℝ) (hs : s ≠ 0) (ha : a ≠ 0) (hD : 0 < b^2-4*a*c) (hA : A.rank ≤ 2)
    (hd : ∀ r l : ℝ, s*(r • A+l • B).det = l^2*(a*r^2+b*r*l+c*l^2)) : HasRankLe (![A, B] : Tensor3 ℝ 4 4 2) 4 := by
  let D := b^2-4*a*c
  let β := -b/(2*a)
  let e := 2*a/Real.sqrt D
  have hdn : D ≠ 0 := ne_of_gt hD
  have hsn : Real.sqrt D ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hD)
  have hen : e ≠ 0 := div_ne_zero (mul_ne_zero (by norm_num) ha) hsn
  have heq : e^2 = 4*a^2/D := by
    dsimp [e]; rw [div_pow, Real.sq_sqrt hD.le]; ring
  have hβ : a*β^2+b*β+c = -D/(4*a) := by dsimp [β, D]; field_simp; ring
  let G := β • A+B
  have hg : G.det ≠ 0 := by
    intro hh
    have he := hd β 1
    simp only [one_smul, one_pow, mul_one] at he; change s*G.det = _ at he; rw [hh, mul_zero, hβ, one_mul] at he
    exact (div_ne_zero (neg_ne_zero.mpr hdn)
      (mul_ne_zero (by norm_num : (4:ℝ) ≠ 0) ha)) he.symm
  have hm (y : ℝ) : y • G-A = (y*β-1) • A+y • B := by module
  have hq (y : ℝ) : a*(y*β-1)^2+b*(y*β-1)*y+c*y^2 = a-D/(4*a)*y^2 := by
    dsimp [β, D]; field_simp; ring
  have hz (y : ℝ) (hy : y^2 = e^2) : (y • G-A).det = 0 := by
    have hh := hd (y*β-1) y
    rw [← hm, hq, hy, heq] at hh
    have hzero : a-D/(4*a)*(4*a^2/D) = 0 := by field_simp; ring
    rw [hzero, mul_zero] at hh; exact (mul_eq_zero.mp hh).resolve_left hs
  have hr : Function.Injective (![0, e, -e] : Fin 3 → ℝ) := by
    apply complete_cons_injective ![e, -e]
    · intro i j hij
      fin_cases i <;> fin_cases j
      · rfl
      · change e = -e at hij
        exfalso; apply hen; linarith
      · change -e = e at hij
        exfalso; apply hen; linarith
      · rfl
    · intro i
      fin_cases i
      · exact hen
      · exact neg_ne_zero.mpr hen
  have hp := complete_pencil_frame G A hg ![0, e, -e] hr ![2, 1, 1]
    (by decide) (by
      intro i; fin_cases i
      · change (0 • G-A).rank ≤ 2
        simpa only [zero_smul, zero_sub, complete_rank_neg] using hA
      · exact complete_rank_singular _ (hz e rfl)
      · exact complete_rank_singular _ (hz (-e) (by ring)))
  have hh := hasRankLe_slice_map (!![0, 1; 1, -β] : Matrix (Fin 2) (Fin 2) ℝ) hp
  convert hh using 1
  ext i u v; fin_cases i <;> simp [Fin.sum_univ_two, G]
private theorem complete_double_family (N : ℝ → Tensor3 ℝ 4 4 2) (a b c g : ℝ → ℝ) (p : ℕ)
    (hc : Continuous a ∧ Continuous b ∧ Continuous c ∧ Continuous g) (hg : g 0 ≠ 0) (hf : ∀ t, a t = t^p*g t) (hD : 0 < (b 0)^2-4*a 0*c 0)
    (hr : ∀ t, t ≠ 0 → (N t 0).rank ≤ 2) (hd : ∀ t, t ≠ 0 → ∀ r l : ℝ, t^2*(r • N t 0+l • N t 1).det = l^2*(a t*r^2+b t*r*l+c t*l^2)) :
    ∃ t, t ≠ 0 ∧ HasRankLe (N t) 4 := by
  rcases hc with ⟨hac, hbc, hcc, hgc⟩
  obtain ⟨t, ht, hh⟩ := complete_small (![fun t ↦ (b t)^2-4*a t*c t, fun t ↦ (g t)^2] : Fin 2 → ℝ → ℝ)
    (by intro i; fin_cases i <;> dsimp <;> fun_prop)
    (by intro i; fin_cases i; exact hD; exact sq_pos_of_ne_zero hg)
  have ht₀ := ne_of_gt ht
  have ha : a t ≠ 0 := by
    rw [hf]; exact mul_ne_zero (pow_ne_zero p ht₀) (sq_pos_iff.mp (hh 1))
  refine ⟨t, ht₀, ?_⟩
  have he : (![N t 0, N t 1] : Tensor3 ℝ 4 4 2) = N t := by
    funext i
    fin_cases i <;> rfl
  rw [← he]; exact complete_double _ _ (a t) (b t) (c t) (t^2) (pow_ne_zero 2 ht₀) ha (hh 0) (hr t ht₀) (hd t ht₀)
private def complete_endpoints (a b c d k j m U V P Q : Fin 2 → ℝ) : Tensor3 ℝ 4 4 2 := ![typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) 0
      (U 0) (V 0) (k 0) (P 0) (Q 0) (j 0) (m 0),
    typeNSquareZeroMatrix (a 1) (b 1) (c 1) (d 1) 1 (U 1) (V 1) (k 1) (P 1) (Q 1) (j 1) (m 1)]
private theorem complete_residual_double (N : ℝ → Tensor3 ℝ 4 4 2) (R : ℝ → ℝ → ℝ → ℝ) (C : ℝ) (hC : C ≠ 0) (hc : ∀ r l, Continuous (fun t ↦ R t r l))
    (hl : ∀ r l, R 0 r l = C*(r^2-l^2)) (hq : ∀ t r l, R t r l = R t 1 0*r^2+ (R t 1 1-R t 1 0-R t 0 1)*r*l+R t 0 1*l^2)
    (hr : ∀ t, t ≠ 0 → (N t 0).rank ≤ 2) (hd : ∀ t, t ≠ 0 → ∀ r l : ℝ, t^2*(r • N t 0+l • N t 1).det = l^2*R t r l) :
    ∃ t, t ≠ 0 ∧ HasRankLe (N t) 4 := by
  apply complete_double_family N (fun t ↦ R t 1 0) (fun t ↦ R t 1 1-R t 1 0-R t 0 1) (fun t ↦ R t 0 1) (fun t ↦ R t 1 0) 0
  · exact ⟨hc 1 0, ((hc 1 1).sub (hc 1 0)).sub (hc 0 1), hc 0 1, hc 1 0⟩
  · simpa only [hl, one_pow, zero_pow (by decide : 2 ≠ 0), sub_zero, mul_one] using hC
  · intro t; simp
  · simp only [hl]
    nlinarith [sq_pos_of_ne_zero hC]
  · exact hr
  · intro t ht r l
    rw [hd t ht, hq]
private theorem complete_zero_block (a b c d k j m : Fin 2 → ℝ) (ha : a 0 = 0) (hb : b 0 = 0) (hc : c 0 = 0) (hd₀ : d 0 = 0) :
    HasRankLe (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m) 8 := by
  let V (t : ℝ) : Fin 2 → ℝ := ![t⁻¹, -t⁻¹]
  let Q (t : ℝ) : Fin 2 → ℝ := ![t⁻¹, t⁻¹]
  let N (t : ℝ) := complete_endpoints a b c d k j m 0 (V t) 0 (Q t)
  let R (t r l : ℝ) := (r-l)*(r+l)-t*(complete_value k r l*c 1*(r+l)+ complete_value j r l*b 1*(r-l))-t^2*(complete_value j r l*complete_value k r l*
      (a 1*d 1-b 1*c 1)+d 1*l*complete_value m r l)
  obtain ⟨t, _, ht⟩ := complete_residual_double N R 1 (by norm_num)
    (by intro r l; dsimp [R]; fun_prop)
    (by intro r l; dsimp [R]; ring)
    (by intro t r l; dsimp [R, complete_value]; ring)
    (by intro t _; simpa only [N, complete_endpoints, Matrix.cons_val_zero,
          ha, hb, hc, hd₀, Pi.zero_apply] using
        typeNSquareZeroMatrix_zero_block_rank 0 (V t 0) (k 0) 0 (Q t 0) (j 0) (m 0))
    (by
      intro t ht r l; simp only [N, complete_endpoints, Matrix.cons_val_zero, Matrix.cons_val_one]; rw [complete_matrix_pencil]
      rw [typeNSquareZeroMatrix_det]; dsimp [complete_value, V, Q, R]; rw [ha, hb, hc, hd₀]; field_simp
      ring)
  exact typeN_square_zero_of_corrected_pencil a b c d ![0, 1] k j m 0 (V t) 0 (Q t) ht
private theorem complete_iv_program (a b c d k j m : Fin 2 → ℝ) (hk : k 0 = 0) (hj : j 0 = 0) (u v p q w : ℝ) (hvq : v*q ≠ 0) (hr : ∀ t : ℝ, t ≠ 0 →
      (typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) 0 (u/t) (v/t) 0 (p/t+t*w) (q/t) 0 (m 0)).rank ≤ 2) :
    HasRankLe (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m) 8 := by
  let U (t : ℝ) : Fin 2 → ℝ := ![u/t, -u/t]
  let V (t : ℝ) : Fin 2 → ℝ := ![v/t, -v/t]
  let P (t : ℝ) : Fin 2 → ℝ := ![p/t+t*w, p/t]
  let Q (t : ℝ) : Fin 2 → ℝ := ![q/t, q/t]
  let N (t : ℝ) := complete_endpoints a b c d k j m (U t) (V t) (P t) (Q t)
  let R (t r l : ℝ) := v*q*(r-l)*(r+l)+t*(k 1* (complete_value d r l*p*(r+l)-complete_value c r l*q*(r+l))+
    j 1*(complete_value d r l*u*(r-l)-complete_value b r l*v*(r-l)))-
    t^2*(k 1*j 1*(complete_value a r l*complete_value d r l- complete_value b r l*complete_value c r l)+complete_value d r l*complete_value m r l)+
    t^3*k 1*complete_value d r l*w*r
  obtain ⟨t, _, ht⟩ := complete_residual_double N R (v*q) hvq
    (by intro r l; dsimp [R]; fun_prop)
    (by intro r l; dsimp [R]; ring)
    (by intro t r l; dsimp [R, complete_value]; ring)
    (by intro t ht; simpa only [N, complete_endpoints, Matrix.cons_val_zero,
          U, V, P, Q, hk, hj] using hr t ht)
    (by
      intro t ht r l; simp only [N, complete_endpoints, Matrix.cons_val_zero, Matrix.cons_val_one]; rw [complete_matrix_pencil]
      rw [typeNSquareZeroMatrix_det]; dsimp [complete_value, U, V, P, Q, R]; rw [hk, hj]; field_simp
      ring)
  exact typeN_square_zero_of_corrected_pencil a b c d ![0, 1] k j m (U t) (V t) (P t) (Q t) ht
private def complete_ii_R (a b c d k j m v p q : Fin 2 → ℝ) (t r l : ℝ) : ℝ := complete_value v r l*complete_value q r l+t*(complete_value k r l*
    (d 1*complete_value p r l-c 1*complete_value q r l)-
    j 1*complete_value b r l*complete_value v r l)-
    t^2*(j 1*complete_value k r l*(complete_value a r l*d 1-complete_value b r l*c 1)+ d 1*l*complete_value m r l)
private theorem complete_ii_program (a b c d k j m v p q : Fin 2 → ℝ) (hc : c 0 = 0) (hd₀ : d 0 = 0) (hj : j 0 = 0)
    (g : ℝ → ℝ) (power : ℕ) (hgc : Continuous g) (hg : g 0 ≠ 0) (hf : ∀ t, complete_ii_R a b c d k j m v p q t 1 0 = t^power*g t)
    (hD : let R := complete_ii_R a b c d k j m v p q; 0 < (R 0 1 1-R 0 1 0-R 0 0 1)^2-4*R 0 1 0*R 0 0 1)
    (hr : ∀ t : ℝ, t ≠ 0 → (typeNSquareZeroMatrix (a 0) (b 0) 0 0 0 0 (v 0/t) (k 0) (p 0/t) (q 0/t) 0 (m 0)).rank ≤ 2) :
    HasRankLe (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m) 8 := by
  let V (t : ℝ) : Fin 2 → ℝ := fun i ↦ v i/t
  let P (t : ℝ) : Fin 2 → ℝ := fun i ↦ p i/t
  let Q (t : ℝ) : Fin 2 → ℝ := fun i ↦ q i/t
  let N (t : ℝ) := complete_endpoints a b c d k j m 0 (V t) (P t) (Q t)
  let R := complete_ii_R a b c d k j m v p q
  obtain ⟨t, _, ht⟩ := complete_double_family N (fun t ↦ R t 1 0) (fun t ↦ R t 1 1-R t 1 0-R t 0 1) (fun t ↦ R t 0 1) g power
    (by refine ⟨?_, ?_, ?_, hgc⟩ <;> dsimp [R, complete_ii_R] <;> fun_prop)
    hg hf hD
    (by intro t ht; simpa only [N, complete_endpoints, Matrix.cons_val_zero,
        hc, hd₀, hj, V, P, Q, Pi.zero_apply] using hr t ht)
    (by
      intro t ht r l; simp only [N, complete_endpoints, Matrix.cons_val_zero, Matrix.cons_val_one]
      rw [complete_matrix_pencil, typeNSquareZeroMatrix_det]; dsimp [complete_value, V, P, Q, R, complete_ii_R]; rw [hc, hd₀, hj]; field_simp
      ring)
  exact typeN_square_zero_of_corrected_pencil a b c d ![0, 1] k j m 0 (V t) (P t) (Q t) ht
private theorem complete_ii_normal (a b c d k j m p : Fin 2 → ℝ) (hc : c 0 = 0) (hd₀ : d 0 = 0) (hj : j 0 = 0) (hr : ∀ t : ℝ, t ≠ 0 →
      (typeNSquareZeroMatrix (a 0) (b 0) 0 0 0 0 (1/t) (k 0) (p 0/t) (1/t) 0 (m 0)).rank ≤ 2) :
    HasRankLe (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m) 8 := by
  apply complete_ii_program a b c d k j m ![1, -1] p ![1, 1] hc hd₀ hj (fun t ↦ complete_ii_R a b c d k j m ![1, -1] p ![1, 1] t 1 0) 0
  · dsimp [complete_ii_R]; fun_prop
  · norm_num [complete_ii_R, complete_value]
  · intro t; simp
  · norm_num [complete_ii_R, complete_value]
  · exact hr
private theorem complete_case_ii (a b c d k j m : Fin 2 → ℝ) (hc : c 0 = 0) (hd₀ : d 0 = 0) (hj : j 0 = 0) (hk : k 0 ≠ 0) (hd₁ : d 1 ≠ 0) :
    HasRankLe (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m) 8 := by
  by_cases hb : b 0 = 0
  · by_cases ha : a 0 = 0
    · apply complete_ii_normal a b c d k j m 0 hc hd₀ hj
      intro t _; simpa only [ha, hb, Pi.zero_apply, zero_div] using typeNSquareZeroMatrix_zero_block_rank 0 (1/t) (k 0) 0 (1/t) 0 (m 0)
    · apply complete_ii_program a b c d k j m ![1, -1] ![1, 0] ![0, 1] hc hd₀ hj (fun t ↦ k 0*d 1-t*j 1*k 0*a 0*d 1) 1
      · fun_prop
      · simpa using mul_ne_zero hk hd₁
      · intro t
        dsimp [complete_ii_R, complete_value]; rw [hb]; ring
      · norm_num [complete_ii_R, complete_value]
      · intro t _
        simpa only [hb, Matrix.cons_val_zero, zero_div] using typeNSquareZeroMatrix_case_ii_b_zero_rank (a 0) 0 (1/t) (k 0) (1/t) (m 0) ha
  · apply complete_ii_normal a b c d k j m ![a 0/b 0, a 0/b 0] hc hd₀ hj
    intro t _; simpa only [Matrix.cons_val_zero, div_eq_mul_inv, one_mul] using
      typeNSquareZeroMatrix_case_ii_b_ne_zero_rank (a 0) (b 0) 0 (1/t) (k 0) (1/t) (m 0) hb
private theorem complete_case_iv (a b c d k j m : Fin 2 → ℝ) (hk : k 0 = 0) (hj : j 0 = 0) (hd : d ≠ 0) (hm : m 0 ≠ 0) :
    HasRankLe (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m) 8 := by
  by_cases hΔ : a 0*d 0-b 0*c 0 = 0
  · by_cases hc : c 0 = 0
    · by_cases hd₀ : d 0 = 0
      · by_cases hb : b 0 = 0
        · by_cases ha : a 0 = 0
          · exact complete_zero_block a b c d k j m ha hb hc hd₀
          · have hd₁ : d 1 ≠ 0 := by
              intro hz; apply hd; ext i; fin_cases i <;> simp [hd₀, hz]
            exact typeN_square_zero_triple_hasRankLe_eight a b c d k j m ha hb hc hd₀ hd₁ hk hj hm
        · apply complete_iv_program a b c d k j m hk hj 0 1 (a 0) (b 0) 0
            (by simpa using hb)
          intro t _
          have he := typeNSquareZeroMatrix_row_rank 1 0 (a 0) (b 0) (1/t) 0 (1/t) (m 0)
          simpa [hc, hd₀, div_eq_mul_inv, mul_comm] using he
      · have ha : a 0 = 0 := by rw [hc, mul_zero, sub_zero] at hΔ; exact (mul_eq_zero.mp hΔ).resolve_right hd₀
        apply complete_iv_program a b c d k j m hk hj (b 0) (d 0) 0 1 0
          (by simpa using hd₀)
        intro t _
        have he := typeNSquareZeroMatrix_image_rank (b 0) (d 0) 0 1 (1/t) 0 (1/t) (m 0)
        simpa [ha, hc, div_eq_mul_inv, mul_comm] using he
    · have hb : a 0*(d 0/c 0) = b 0 := by field_simp; nlinarith [hΔ]
      have hd₀ : c 0*(d 0/c 0) = d 0 := by field_simp
      apply complete_iv_program a b c d k j m hk hj (a 0) (c 0) 0 1 0
        (by simpa using hc)
      intro t _
      have he := typeNSquareZeroMatrix_image_rank (a 0) (c 0) 1 (d 0/c 0) (1/t) 0 (1/t) (m 0)
      rw [hb, hd₀] at he; simpa [div_eq_mul_inv, mul_comm] using he
  · obtain ⟨u, hu⟩ : ∃ u : ℝ, d 0*u-b 0 ≠ 0 := by
      by_cases hb : b 0 = 0
      · refine ⟨1, ?_⟩
        intro hh
        have hd₀ : d 0 = 0 := by simpa [hb] using hh
        exact hΔ (by simp [hb, hd₀])
      · exact ⟨0, by simpa using hb⟩
    let Δ := a 0*d 0-b 0*c 0
    let z₀ := (d 0*u-b 0)/Δ
    let z₁ := (a 0-c 0*u)/Δ
    have hΔn : Δ ≠ 0 := hΔ
    have hz : z₀ ≠ 0 := div_ne_zero hu hΔ
    have hz₀ : d 0*u-b 0 = Δ*z₀ := by dsimp [z₀]; field_simp
    have hz₁ : a 0-c 0*u = Δ*z₁ := by dsimp [z₁]; field_simp
    apply complete_iv_program a b c d k j m hk hj u 1 (-z₁) z₀ (m 0/z₀)
      (by simpa using hz)
    intro t ht; apply typeNSquareZeroMatrix_invertible_block_rank _ _ _ _ _ _ _ _ _ hΔ
    have hleft : d 0*(u/t)-b 0*(1/t) = Δ*z₀/t := by rw [← hz₀]; ring
    have hright : a 0*(1/t)-c 0*(u/t) = Δ*z₁/t := by rw [← hz₁]; ring
    rw [hleft, hright]; field_simp; ring
/-- R49 §5 in full: all binary coefficient forms with independent `k,m`
admit tensor rank at most eight, including every semisimple repeated-root case. -/
public theorem typeN_square_d_eq_zero_hasRankLe_eight (a b c d k j m : Fin 2 → ℝ) (hkm : k 0*m 1-k 1*m 0 ≠ 0) :
    HasRankLe (typeNSquareZeroTensor a b c d ![0, 1] 0 0 k 0 0 j m) 8 := by
  by_cases hd : d = 0
  · exact typeN_square_d_zero_hasRankLe_eight a b c d k j m hd
  by_cases hh : k 0*d 0 = 0 ∧ k 0*c 0 = 0 ∧ j 0*d 0 = 0 ∧ j 0*b 0 = 0
  · rcases typeNSquareZero_four_value_branches (b 0) (c 0) (d 0) (k 0) (j 0) hh.1 hh.2.1 hh.2.2.1 hh.2.2.2 with
      ⟨hk, hj, hb, hc, hd₀⟩ | ⟨hk, hj, hc, hd₀⟩ | ⟨hk, hj, hb, hd₀⟩ | ⟨hk, hj⟩
    · have hd₁' : d 1 ≠ 0 := by
        intro hz; apply hd; ext i; fin_cases i <;> simp [hd₀, hz]
      by_cases ha : a 0 = 0
      · exact complete_zero_block a b c d k j m ha hb hc hd₀
      · apply complete_simple_zero a b c d k j m 0 1 0 1 (by norm_num)
        · simp [hb, hc, hd₀]
        · right
          simpa [complete_T₁, complete_delta₁, hb, hc, hd₀] using mul_ne_zero (mul_ne_zero hj hk) (mul_ne_zero ha hd₁')
    · have hd₁ : d 1 ≠ 0 := by
        intro hz; apply hd; ext i; fin_cases i <;> simp [hd₀, hz]
      exact complete_case_ii a b c d k j m hc hd₀ hj hk hd₁
    · have hd₁ : d 1 ≠ 0 := by
        intro hz; apply hd; ext i; fin_cases i <;> simp [hd₀, hz]
      have hr := complete_case_ii a c b d j k m hb hd₀ hk hj hd₁
      convert hasRankLe_transpose hr using 1
      ext i u v; fin_cases i <;> fin_cases u <;> fin_cases v <;>
        simp [typeNSquareZeroTensor, typeNSquareZeroMatrix, squareBorder]
    · have hm := (typeNSquareZero_independent_at_fixed_root k m hkm hk).2
      exact complete_case_iv a b c d k j m hk hj hd hm
  · exact typeN_square_zero_first_order_hasRankLe_eight a b c d k j m hh
/-! The following private certificates retain the corrected two-slice pencil,
instead of immediately specializing the border principle to the prescribed pair.
The analytic and rank certificates above are reused without alteration. -/
private def GeneralCompletion (a b c d k j m : Fin 2 → ℝ) : Prop :=
  ∃ U V P Q : Fin 2 → ℝ,
    HasRankLe (complete_endpoints a b c d k j m U V P Q) 4

private theorem general_completion_of_pencil (a b c d k j m U V P Q : Fin 2 → ℝ)
    (hp : HasRankLe (complete_endpoints a b c d k j m U V P Q) 4) :
    GeneralCompletion a b c d k j m := ⟨U, V, P, Q, hp⟩

private theorem general_typeN_square_zero_triple_hasRankLe_eight (a b c d k j m : Fin 2 → ℝ) (ha : a 0 ≠ 0) (hb : b 0 = 0) (hc : c 0 = 0)
    (hd : d 0 = 0) (hd₁ : d 1 ≠ 0) (hk : k 0 = 0) (hj : j 0 = 0) (hm : m 0 ≠ 0) :
    GeneralCompletion a b c d k j m := by
  obtain ⟨u, p, _, _, _, hr, hh⟩ := typeNSquareZero_exists_triple_certificate (a 0) (m 0) (d 1) (k 1) (j 1) (mul_ne_zero ha hm) hd₁
  let U : Fin 2 → ℝ := ![u, 0]
  let P : Fin 2 → ℝ := ![p, 0]
  let A := typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) 0 u 0 (k 0) p 0 (j 0) (m 0)
  let B := typeNSquareZeroMatrix (a 1) (b 1) (c 1) (d 1) 1 (U 1) 0 (k 1) (P 1) 0 (j 1) (m 1)
  have hA : A.rank ≤ 1 := by simpa only [A, hb, hc, hd, hk, hj] using hr
  apply general_completion_of_pencil a b c d k j m U 0 P 0; apply complete_projective_triple A B (d 1*(k 1*p+j 1*u-k 1*j 1*a 0-m 0))
    (k 1*c 1*j 1*b 1+d 1*(k 1*P 1-k 1*j 1*a 1-m 1)) hh hA
  intro r l
  have he := complete_matrix_pencil a b c d U 0 k P 0 j m r l
  change r • A + l • B = _ at he; rw [he]; simp only [complete_value, hb, hc, hd, hk, hj, mul_zero, zero_add, Pi.zero_apply]
  rw [typeNSquareZeroMatrix_det]; simp [U, P]; ring

private theorem general_typeN_square_zero_constant_ne_zero_hasRankLe_eight (a b c d k j m : Fin 2 → ℝ) (hT : -j 0*k 0*(a 0*d 0-b 0*c 0) ≠ 0) :
    GeneralCompletion a b c d k j m := by
  let T := -j 0*k 0*(a 0*d 0-b 0*c 0)
  let f : ℝ → ℝ → ℝ := fun t x ↦
    -T*x^2*(1-x)*(1+x) +
    t*x*(-complete_value k 1 x*complete_value c 1 x*(-T)*(1+x) - complete_value j 1 x*complete_value b 1 x*(1-x)) -
    t^2*(complete_value j 1 x*complete_value k 1 x* (complete_value a 1 x*complete_value d 1 x- complete_value b 1 x*complete_value c 1 x) +
      complete_value d 1 x*x^2*complete_value m 1 x)
  obtain ⟨t, ht, hs⟩ := complete_small (![fun t ↦ f t (-2)*T, fun t ↦ -f t (-1/2)*T, fun t ↦ -f t (1/2)*T, fun t ↦ f t 2*T] : Fin 4 → ℝ → ℝ)
    (by intro i; fin_cases i <;> dsimp [f] <;> fun_prop)
    (by intro i; fin_cases i <;> dsimp [f] <;> nlinarith [sq_pos_of_ne_zero hT])
  have ht₀ : t ≠ 0 := ne_of_gt ht
  let V : Fin 2 → ℝ := ![t⁻¹, -t⁻¹]
  let Q : Fin 2 → ℝ := ![-T*t⁻¹, -T*t⁻¹]
  let A := typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) 0 0 (V 0) (k 0) 0 (Q 0) (j 0) (m 0)
  let B := typeNSquareZeroMatrix (a 1) (b 1) (c 1) (d 1) 1 0 (V 1) (k 1) 0 (Q 1) (j 1) (m 1)
  have he (x : ℝ) : t^2*(A + x • B).det = f t x := by
    have hh := complete_matrix_pencil a b c d 0 V k 0 Q j m 1 x
    simp only [one_smul] at hh; change A + x • B = _ at hh; rw [hh, typeNSquareZeroMatrix_det]; dsimp [complete_value, V, Q, f]; field_simp; ring
  have hf₀ : f t 0 = t^2*T := by simp [f, complete_value, T]
  have hs' : ∀ i : Fin 4, f t (![-2, -1/2, 0, 1/2] i) * f t (![-1/2, 0, 1/2, 2] i) < 0 := by
    have h0 := hs 0
    have h1 := hs 1
    have h2 := hs 2
    have h3 := hs 3
    change 0 < f t (-2)*T at h0; change 0 < -f t (-1/2)*T at h1; change 0 < -f t (1/2)*T at h2; change 0 < f t 2*T at h3; intro i
    fin_cases i <;> dsimp
    · exact complete_opposite _ _ T h0 (by linarith)
    · rw [hf₀, show f t (-1/2)*(t^2*T) = t^2*(f t (-1/2)*T) by ring]
      exact mul_neg_of_pos_of_neg (sq_pos_of_pos ht) (by linarith)
    · rw [hf₀, show (t^2*T)*f t (1/2) = t^2*(f t (1/2)*T) by ring]
      exact mul_neg_of_pos_of_neg (sq_pos_of_pos ht) (by linarith)
    · rw [mul_comm]
      exact complete_opposite _ _ T h3 (by linarith)
  obtain ⟨r, hr, hz⟩ := complete_roots (f t)
    (by dsimp [f, complete_value]; fun_prop)
    ![-2, -1/2, 0, 1/2] ![-1/2, 0, 1/2, 2]
    (by intro i; fin_cases i <;> norm_num)
    (by intro i j hij; fin_cases i <;> fin_cases j <;> norm_num at *) hs'
  apply general_completion_of_pencil a b c d k j m 0 V 0 Q
  have hg : (A + (-2:ℝ) • B).det ≠ 0 := by
    intro hh
    have hh' := he (-2)
    rw [hh, mul_zero] at hh'
    have hpos := hs 0
    change 0 < f t (-2)*T at hpos; rw [← hh'] at hpos; norm_num at hpos
  apply complete_four_roots A B (-2) hg r hr; intro i
  have hh := he (r i)
  rw [hz i] at hh; exact (mul_eq_zero.mp hh).resolve_left (pow_ne_zero 2 ht₀)

private theorem general_complete_simple_zero (a b c d k j m : Fin 2 → ℝ) (u v p q : ℝ) (hvq : v*q ≠ 0) (hT : j 0*k 0*(a 0*d 0-b 0*c 0) = 0)
    (hH : k 0*(d 0*p-c 0*q)+j 0*(d 0*u-b 0*v) ≠ 0 ∨ complete_T₁ a b c d k j ≠ 0) :
    GeneralCompletion a b c d k j m := by
  let D₀ := a 0*d 0-b 0*c 0
  let D₁ := complete_delta₁ a b c d
  let D₂ := a 1*d 1-b 1*c 1
  let T₁ := complete_T₁ a b c d k j
  let H := k 0*(d 0*p-c 0*q)+j 0*(d 0*u-b 0*v)
  let R : ℝ → ℝ := fun x ↦ T₁+ (j 0*k 0*D₂+(j 0*k 1+j 1*k 0)*D₁+j 1*k 1*D₀)*x+ ((j 0*k 1+j 1*k 0)*D₂+j 1*k 1*D₁)*x^2+j 1*k 1*D₂*x^3
  let f : ℝ → ℝ → ℝ := fun t x ↦
    v*q*x*(1-x)*(1+x)+t*(complete_value k 1 x* (complete_value d 1 x*p-complete_value c 1 x*q*(1+x))+
      complete_value j 1 x*(complete_value d 1 x*u-complete_value b 1 x*v*(1-x)))-
      t^2*(R x+complete_value d 1 x*x*complete_value m 1 x)
  let χ : ℝ → ℝ := fun t ↦ if H = 0 then -T₁ else H-t*T₁
  have hχ : χ 0 ≠ 0 := by
    by_cases hh : H = 0
    · have hn : T₁ ≠ 0 := hH.resolve_left (fun hn ↦ hn hh)
      simpa [χ, hh] using hn
    · simp [χ, hh]
  obtain ⟨t, ht, hs⟩ := complete_small (![fun t ↦ f t (-2)*(v*q), fun t ↦ -f t (-1/2)*(v*q),
      fun t ↦ f t (1/2)*(v*q), fun t ↦ -f t 2*(v*q), fun t ↦ (χ t)^2] :
      Fin 5 → ℝ → ℝ)
    (by intro i; fin_cases i <;> dsimp [f, χ] <;>
      first | fun_prop | (split_ifs <;> fun_prop))
    (by intro i; fin_cases i
        all_goals first | exact sq_pos_of_ne_zero hχ | (dsimp [f]; nlinarith [sq_pos_of_ne_zero hvq]))
  have ht₀ := ne_of_gt ht
  have h0 := hs 0
  have h1 := hs 1
  have h2 := hs 2
  have h3 := hs 3
  have h4 := hs 4
  change 0 < f t (-2)*(v*q) at h0; change 0 < -f t (-1/2)*(v*q) at h1; change 0 < f t (1/2)*(v*q) at h2; change 0 < -f t 2*(v*q) at h3
  change 0 < (χ t)^2 at h4
  have hf₀ : f t 0 = t*H-t^2*T₁ := by simp [f, R, H, complete_value]
  have hf₀n : f t 0 ≠ 0 := by
    have hn := (sq_pos_iff.mp h4)
    rw [hf₀]
    by_cases hh : H = 0
    · have he : t*H-t^2*T₁ = t^2*χ t := by simp [χ, hh]
      rw [he]; exact mul_ne_zero (pow_ne_zero 2 ht₀) hn
    · have he : t*H-t^2*T₁ = t*χ t := by simp [χ, hh]; ring
      rw [he]; exact mul_ne_zero ht₀ hn
  obtain ⟨r, hr, hz⟩ := complete_roots (f t)
    (by dsimp [f, R, complete_value]; fun_prop)
    (![-2, -1/2, 1/2] : Fin 3 → ℝ) ![-1/2, 1/2, 2]
    (by intro i; fin_cases i <;> norm_num)
    (by intro i j hij; fin_cases i <;> fin_cases j <;> norm_num at *) (by
      intro i; fin_cases i <;> dsimp
      · exact complete_opposite _ _ (v*q) h0 (by linarith)
      · rw [mul_comm]
        exact complete_opposite _ _ (v*q) h2 (by linarith)
      · exact complete_opposite _ _ (v*q) h2 (by linarith))
  have hr₀ (i) : r i ≠ 0 := by intro hh; exact hf₀n (hh ▸ hz i)
  let U : Fin 2 → ℝ := ![u/t, 0]
  let V : Fin 2 → ℝ := ![v/t, -v/t]
  let P : Fin 2 → ℝ := ![p/t, 0]
  let Q : Fin 2 → ℝ := ![q/t, q/t]
  let A := typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) 0 (U 0) (V 0) (k 0) (P 0) (Q 0) (j 0) (m 0)
  let B := typeNSquareZeroMatrix (a 1) (b 1) (c 1) (d 1) 1 (U 1) (V 1) (k 1) (P 1) (Q 1) (j 1) (m 1)
  have he (x : ℝ) : t^2*(A+x • B).det = x*f t x := by
    have hh := complete_matrix_pencil a b c d U V k P Q j m 1 x
    simp only [one_smul] at hh; change A+x • B = _ at hh; rw [hh, typeNSquareZeroMatrix_det]
    dsimp [complete_value, U, V, P, Q, f, R, T₁, complete_T₁, D₀, D₁, D₂, complete_delta₁]
    field_simp
    linear_combination -t^2*hT
  have hg : (A+(-2:ℝ) • B).det ≠ 0 := by
    intro hh
    have hh' := he (-2)
    rw [hh, mul_zero] at hh'
    have hfn : f t (-2) = 0 := by linarith
    rw [hfn, zero_mul] at h0; exact (lt_irrefl 0) h0
  apply general_completion_of_pencil a b c d k j m U V P Q
  apply complete_four_roots A B (-2) hg (Fin.cons 0 r) (complete_cons_injective r hr hr₀); intro i
  cases i using Fin.cases with
  | zero =>
    change (A+0 • B).det = 0; simp only [zero_smul, add_zero]
    have hh := he 0
    simp only [zero_smul, add_zero, zero_mul] at hh; exact (mul_eq_zero.mp hh).resolve_left (pow_ne_zero 2 ht₀)
  | succ i =>
    have hh := he (r i)
    rw [hz i, mul_zero] at hh; exact (mul_eq_zero.mp hh).resolve_left (pow_ne_zero 2 ht₀)

private theorem general_typeN_square_zero_first_order_hasRankLe_eight (a b c d k j m : Fin 2 → ℝ)
    (hn : ¬ (k 0*d 0 = 0 ∧ k 0*c 0 = 0 ∧ j 0*d 0 = 0 ∧ j 0*b 0 = 0)) : GeneralCompletion a b c d k j m := by
  by_cases hT : -j 0*k 0*(a 0*d 0-b 0*c 0) = 0
  · obtain ⟨u, v, p, q, hvq, hh⟩ := typeNSquareZero_exists_first_order_values (b 0) (c 0) (d 0) (k 0) (j 0) hn
    apply general_complete_simple_zero a b c d k j m u v p q hvq _ (Or.inl hh)
    linear_combination -hT
  · exact general_typeN_square_zero_constant_ne_zero_hasRankLe_eight a b c d k j m hT

private theorem general_complete_zero_block (a b c d k j m : Fin 2 → ℝ) (ha : a 0 = 0) (hb : b 0 = 0) (hc : c 0 = 0) (hd₀ : d 0 = 0) :
    GeneralCompletion a b c d k j m := by
  let V (t : ℝ) : Fin 2 → ℝ := ![t⁻¹, -t⁻¹]
  let Q (t : ℝ) : Fin 2 → ℝ := ![t⁻¹, t⁻¹]
  let N (t : ℝ) := complete_endpoints a b c d k j m 0 (V t) 0 (Q t)
  let R (t r l : ℝ) := (r-l)*(r+l)-t*(complete_value k r l*c 1*(r+l)+ complete_value j r l*b 1*(r-l))-t^2*(complete_value j r l*complete_value k r l*
      (a 1*d 1-b 1*c 1)+d 1*l*complete_value m r l)
  obtain ⟨t, _, ht⟩ := complete_residual_double N R 1 (by norm_num)
    (by intro r l; dsimp [R]; fun_prop)
    (by intro r l; dsimp [R]; ring)
    (by intro t r l; dsimp [R, complete_value]; ring)
    (by intro t _; simpa only [N, complete_endpoints, Matrix.cons_val_zero,
          ha, hb, hc, hd₀, Pi.zero_apply] using
        typeNSquareZeroMatrix_zero_block_rank 0 (V t 0) (k 0) 0 (Q t 0) (j 0) (m 0))
    (by
      intro t ht r l; simp only [N, complete_endpoints, Matrix.cons_val_zero, Matrix.cons_val_one]; rw [complete_matrix_pencil]
      rw [typeNSquareZeroMatrix_det]; dsimp [complete_value, V, Q, R]; rw [ha, hb, hc, hd₀]; field_simp
      ring)
  exact general_completion_of_pencil a b c d k j m 0 (V t) 0 (Q t) ht

private theorem general_complete_iv_program (a b c d k j m : Fin 2 → ℝ) (hk : k 0 = 0) (hj : j 0 = 0) (u v p q w : ℝ) (hvq : v*q ≠ 0) (hr : ∀ t : ℝ, t ≠ 0 →
      (typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) 0 (u/t) (v/t) 0 (p/t+t*w) (q/t) 0 (m 0)).rank ≤ 2) :
    GeneralCompletion a b c d k j m := by
  let U (t : ℝ) : Fin 2 → ℝ := ![u/t, -u/t]
  let V (t : ℝ) : Fin 2 → ℝ := ![v/t, -v/t]
  let P (t : ℝ) : Fin 2 → ℝ := ![p/t+t*w, p/t]
  let Q (t : ℝ) : Fin 2 → ℝ := ![q/t, q/t]
  let N (t : ℝ) := complete_endpoints a b c d k j m (U t) (V t) (P t) (Q t)
  let R (t r l : ℝ) := v*q*(r-l)*(r+l)+t*(k 1* (complete_value d r l*p*(r+l)-complete_value c r l*q*(r+l))+
    j 1*(complete_value d r l*u*(r-l)-complete_value b r l*v*(r-l)))-
    t^2*(k 1*j 1*(complete_value a r l*complete_value d r l- complete_value b r l*complete_value c r l)+complete_value d r l*complete_value m r l)+
    t^3*k 1*complete_value d r l*w*r
  obtain ⟨t, _, ht⟩ := complete_residual_double N R (v*q) hvq
    (by intro r l; dsimp [R]; fun_prop)
    (by intro r l; dsimp [R]; ring)
    (by intro t r l; dsimp [R, complete_value]; ring)
    (by intro t ht; simpa only [N, complete_endpoints, Matrix.cons_val_zero,
          U, V, P, Q, hk, hj] using hr t ht)
    (by
      intro t ht r l; simp only [N, complete_endpoints, Matrix.cons_val_zero, Matrix.cons_val_one]; rw [complete_matrix_pencil]
      rw [typeNSquareZeroMatrix_det]; dsimp [complete_value, U, V, P, Q, R]; rw [hk, hj]; field_simp
      ring)
  exact general_completion_of_pencil a b c d k j m (U t) (V t) (P t) (Q t) ht

private theorem general_complete_ii_program (a b c d k j m v p q : Fin 2 → ℝ) (hc : c 0 = 0) (hd₀ : d 0 = 0) (hj : j 0 = 0)
    (g : ℝ → ℝ) (power : ℕ) (hgc : Continuous g) (hg : g 0 ≠ 0) (hf : ∀ t, complete_ii_R a b c d k j m v p q t 1 0 = t^power*g t)
    (hD : let R := complete_ii_R a b c d k j m v p q; 0 < (R 0 1 1-R 0 1 0-R 0 0 1)^2-4*R 0 1 0*R 0 0 1)
    (hr : ∀ t : ℝ, t ≠ 0 → (typeNSquareZeroMatrix (a 0) (b 0) 0 0 0 0 (v 0/t) (k 0) (p 0/t) (q 0/t) 0 (m 0)).rank ≤ 2) :
    GeneralCompletion a b c d k j m := by
  let V (t : ℝ) : Fin 2 → ℝ := fun i ↦ v i/t
  let P (t : ℝ) : Fin 2 → ℝ := fun i ↦ p i/t
  let Q (t : ℝ) : Fin 2 → ℝ := fun i ↦ q i/t
  let N (t : ℝ) := complete_endpoints a b c d k j m 0 (V t) (P t) (Q t)
  let R := complete_ii_R a b c d k j m v p q
  obtain ⟨t, _, ht⟩ := complete_double_family N (fun t ↦ R t 1 0) (fun t ↦ R t 1 1-R t 1 0-R t 0 1) (fun t ↦ R t 0 1) g power
    (by refine ⟨?_, ?_, ?_, hgc⟩ <;> dsimp [R, complete_ii_R] <;> fun_prop)
    hg hf hD
    (by intro t ht; simpa only [N, complete_endpoints, Matrix.cons_val_zero,
        hc, hd₀, hj, V, P, Q, Pi.zero_apply] using hr t ht)
    (by
      intro t ht r l; simp only [N, complete_endpoints, Matrix.cons_val_zero, Matrix.cons_val_one]
      rw [complete_matrix_pencil, typeNSquareZeroMatrix_det]; dsimp [complete_value, V, P, Q, R, complete_ii_R]; rw [hc, hd₀, hj]; field_simp
      ring)
  exact general_completion_of_pencil a b c d k j m 0 (V t) (P t) (Q t) ht

private theorem general_complete_ii_normal (a b c d k j m p : Fin 2 → ℝ) (hc : c 0 = 0) (hd₀ : d 0 = 0) (hj : j 0 = 0) (hr : ∀ t : ℝ, t ≠ 0 →
      (typeNSquareZeroMatrix (a 0) (b 0) 0 0 0 0 (1/t) (k 0) (p 0/t) (1/t) 0 (m 0)).rank ≤ 2) :
    GeneralCompletion a b c d k j m := by
  apply general_complete_ii_program a b c d k j m ![1, -1] p ![1, 1] hc hd₀ hj (fun t ↦ complete_ii_R a b c d k j m ![1, -1] p ![1, 1] t 1 0) 0
  · dsimp [complete_ii_R]; fun_prop
  · norm_num [complete_ii_R, complete_value]
  · intro t; simp
  · norm_num [complete_ii_R, complete_value]
  · exact hr

private theorem general_complete_case_ii (a b c d k j m : Fin 2 → ℝ) (hc : c 0 = 0) (hd₀ : d 0 = 0) (hj : j 0 = 0) (hk : k 0 ≠ 0) (hd₁ : d 1 ≠ 0) :
    GeneralCompletion a b c d k j m := by
  by_cases hb : b 0 = 0
  · by_cases ha : a 0 = 0
    · apply general_complete_ii_normal a b c d k j m 0 hc hd₀ hj
      intro t _; simpa only [ha, hb, Pi.zero_apply, zero_div] using typeNSquareZeroMatrix_zero_block_rank 0 (1/t) (k 0) 0 (1/t) 0 (m 0)
    · apply general_complete_ii_program a b c d k j m ![1, -1] ![1, 0] ![0, 1] hc hd₀ hj (fun t ↦ k 0*d 1-t*j 1*k 0*a 0*d 1) 1
      · fun_prop
      · simpa using mul_ne_zero hk hd₁
      · intro t
        dsimp [complete_ii_R, complete_value]; rw [hb]; ring
      · norm_num [complete_ii_R, complete_value]
      · intro t _
        simpa only [hb, Matrix.cons_val_zero, zero_div] using typeNSquareZeroMatrix_case_ii_b_zero_rank (a 0) 0 (1/t) (k 0) (1/t) (m 0) ha
  · apply general_complete_ii_normal a b c d k j m ![a 0/b 0, a 0/b 0] hc hd₀ hj
    intro t _; simpa only [Matrix.cons_val_zero, div_eq_mul_inv, one_mul] using
      typeNSquareZeroMatrix_case_ii_b_ne_zero_rank (a 0) (b 0) 0 (1/t) (k 0) (1/t) (m 0) hb

private theorem general_complete_case_iv (a b c d k j m : Fin 2 → ℝ) (hk : k 0 = 0) (hj : j 0 = 0) (hd : d ≠ 0) (hm : m 0 ≠ 0) :
    GeneralCompletion a b c d k j m := by
  by_cases hΔ : a 0*d 0-b 0*c 0 = 0
  · by_cases hc : c 0 = 0
    · by_cases hd₀ : d 0 = 0
      · by_cases hb : b 0 = 0
        · by_cases ha : a 0 = 0
          · exact general_complete_zero_block a b c d k j m ha hb hc hd₀
          · have hd₁ : d 1 ≠ 0 := by
              intro hz; apply hd; ext i; fin_cases i <;> simp [hd₀, hz]
            exact general_typeN_square_zero_triple_hasRankLe_eight a b c d k j m ha hb hc hd₀ hd₁ hk hj hm
        · apply general_complete_iv_program a b c d k j m hk hj 0 1 (a 0) (b 0) 0
            (by simpa using hb)
          intro t _
          have he := typeNSquareZeroMatrix_row_rank 1 0 (a 0) (b 0) (1/t) 0 (1/t) (m 0)
          simpa [hc, hd₀, div_eq_mul_inv, mul_comm] using he
      · have ha : a 0 = 0 := by rw [hc, mul_zero, sub_zero] at hΔ; exact (mul_eq_zero.mp hΔ).resolve_right hd₀
        apply general_complete_iv_program a b c d k j m hk hj (b 0) (d 0) 0 1 0
          (by simpa using hd₀)
        intro t _
        have he := typeNSquareZeroMatrix_image_rank (b 0) (d 0) 0 1 (1/t) 0 (1/t) (m 0)
        simpa [ha, hc, div_eq_mul_inv, mul_comm] using he
    · have hb : a 0*(d 0/c 0) = b 0 := by field_simp; nlinarith [hΔ]
      have hd₀ : c 0*(d 0/c 0) = d 0 := by field_simp
      apply general_complete_iv_program a b c d k j m hk hj (a 0) (c 0) 0 1 0
        (by simpa using hc)
      intro t _
      have he := typeNSquareZeroMatrix_image_rank (a 0) (c 0) 1 (d 0/c 0) (1/t) 0 (1/t) (m 0)
      rw [hb, hd₀] at he; simpa [div_eq_mul_inv, mul_comm] using he
  · obtain ⟨u, hu⟩ : ∃ u : ℝ, d 0*u-b 0 ≠ 0 := by
      by_cases hb : b 0 = 0
      · refine ⟨1, ?_⟩
        intro hh
        have hd₀ : d 0 = 0 := by simpa [hb] using hh
        exact hΔ (by simp [hb, hd₀])
      · exact ⟨0, by simpa using hb⟩
    let Δ := a 0*d 0-b 0*c 0
    let z₀ := (d 0*u-b 0)/Δ
    let z₁ := (a 0-c 0*u)/Δ
    have hΔn : Δ ≠ 0 := hΔ
    have hz : z₀ ≠ 0 := div_ne_zero hu hΔ
    have hz₀ : d 0*u-b 0 = Δ*z₀ := by dsimp [z₀]; field_simp
    have hz₁ : a 0-c 0*u = Δ*z₁ := by dsimp [z₁]; field_simp
    apply general_complete_iv_program a b c d k j m hk hj u 1 (-z₁) z₀ (m 0/z₀)
      (by simpa using hz)
    intro t ht; apply typeNSquareZeroMatrix_invertible_block_rank _ _ _ _ _ _ _ _ _ hΔ
    have hleft : d 0*(u/t)-b 0*(1/t) = Δ*z₀/t := by rw [← hz₀]; ring
    have hright : a 0*(1/t)-c 0*(u/t) = Δ*z₁/t := by rw [← hz₁]; ring
    rw [hleft, hright]; field_simp; ring

private theorem general_completion (a b c d k j m : Fin 2 → ℝ)
    (hd : d ≠ 0) (hkm : k 0*m 1-k 1*m 0 ≠ 0) :
    GeneralCompletion a b c d k j m := by
  by_cases hh : k 0*d 0 = 0 ∧ k 0*c 0 = 0 ∧ j 0*d 0 = 0 ∧ j 0*b 0 = 0
  · rcases typeNSquareZero_four_value_branches (b 0) (c 0) (d 0) (k 0) (j 0) hh.1 hh.2.1 hh.2.2.1 hh.2.2.2 with
      ⟨hk, hj, hb, hc, hd₀⟩ | ⟨hk, hj, hc, hd₀⟩ | ⟨hk, hj, hb, hd₀⟩ | ⟨hk, hj⟩
    · have hd₁' : d 1 ≠ 0 := by
        intro hz; apply hd; ext i; fin_cases i <;> simp [hd₀, hz]
      by_cases ha : a 0 = 0
      · exact general_complete_zero_block a b c d k j m ha hb hc hd₀
      · apply general_complete_simple_zero a b c d k j m 0 1 0 1 (by norm_num)
        · simp [hb, hc, hd₀]
        · right
          simpa [complete_T₁, complete_delta₁, hb, hc, hd₀] using mul_ne_zero (mul_ne_zero hj hk) (mul_ne_zero ha hd₁')
    · have hd₁ : d 1 ≠ 0 := by
        intro hz; apply hd; ext i; fin_cases i <;> simp [hd₀, hz]
      exact general_complete_case_ii a b c d k j m hc hd₀ hj hk hd₁
    · have hd₁ : d 1 ≠ 0 := by
        intro hz; apply hd; ext i; fin_cases i <;> simp [hd₀, hz]
      have hr := general_complete_case_ii a c b d j k m hb hd₀ hk hj hd₁
      obtain ⟨U, V, P, Q, hp⟩ := hr
      refine ⟨P, Q, U, V, ?_⟩
      convert hasRankLe_transpose hp using 1
      ext i u v; fin_cases i <;> fin_cases u <;> fin_cases v <;>
        simp [complete_endpoints, typeNSquareZeroMatrix]
    · have hm := (typeNSquareZero_independent_at_fixed_root k m hkm hk).2
      exact general_complete_case_iv a b c d k j m hk hj hd hm
  · exact general_typeN_square_zero_first_order_hasRankLe_eight a b c d k j m hh

/-- A member of the correction space has exactly four border coordinates. -/
private theorem general_border_coordinates (S : BorderMatrix4)
    (hS : S ∈ Submodule.span ℝ (Set.range (fun i ↦
      vecMulVec (squareBorderLeft i) (squareBorderRight i)))) :
    ∃ u v p q, S = squareBorder u v p q := by
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hS
  refine ⟨c 0, c 1, c 2, c 3, ?_⟩
  rw [← hc]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [squareBorder, squareBorderLeft, squareBorderRight, vecMulVec,
      Matrix.sum_apply, Fin.sum_univ_four]

/-- R49 §5 with arbitrary initial borders and arbitrary compression slices
in the four-dimensional correction space. -/
public theorem typeN_square_d_eq_zero_general_border_hasRankLe_eight
    (a b c d k j m U₀ V₀ P₀ Q₀ : Fin 2 → ℝ) (S₀ S₁ : BorderMatrix4)
    (hkm : k 0 * m 1 - k 1 * m 0 ≠ 0)
    (h₀ : S₀ ∈ Submodule.span ℝ (Set.range (fun i ↦
      vecMulVec (squareBorderLeft i) (squareBorderRight i))))
    (h₁ : S₁ ∈ Submodule.span ℝ (Set.range (fun i ↦
      vecMulVec (squareBorderLeft i) (squareBorderRight i)))) :
    HasRankLe
      (![typeNSquareZeroMatrix (a 0) (b 0) (c 0) (d 0) 0
          (U₀ 0) (V₀ 0) (k 0) (P₀ 0) (Q₀ 0) (j 0) (m 0),
         typeNSquareZeroMatrix (a 1) (b 1) (c 1) (d 1) 1
          (U₀ 1) (V₀ 1) (k 1) (P₀ 1) (Q₀ 1) (j 1) (m 1), S₀, S₁] :
        Tensor3 ℝ 4 4 4) 8 := by
  by_cases hd : d = 0
  · obtain ⟨u₀, v₀, p₀, q₀, rfl⟩ := general_border_coordinates S₀ h₀
    obtain ⟨u₁, v₁, p₁, q₁, rfl⟩ := general_border_coordinates S₁ h₁
    apply middle_zeroCorner_hasRankLe_eight
    intro t i j hi hj
    rcases hi with rfl | rfl <;> rcases hj with rfl | rfl <;>
      fin_cases t <;> simp [typeNSquareZeroMatrix, squareBorder, hd]
  · obtain ⟨U, V, P, Q, hp⟩ := general_completion a b c d k j m hd hkm
    apply border_principle_hasRankLe (s := 4) _ squareBorderLeft squareBorderRight
      (squareBorder (U 0 - U₀ 0) (V 0 - V₀ 0) (P 0 - P₀ 0) (Q 0 - Q₀ 0))
      (squareBorder (U 1 - U₀ 1) (V 1 - V₀ 1) (P 1 - P₀ 1) (Q 1 - Q₀ 1))
      h₀ h₁ (squareBorder_mem_span _ _ _ _) (squareBorder_mem_span _ _ _ _)
    simpa [complete_endpoints, typeNSquareZeroMatrix_add_border] using hp


end Maxrank444.Real
