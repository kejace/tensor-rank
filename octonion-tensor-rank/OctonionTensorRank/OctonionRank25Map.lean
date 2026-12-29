module

public import OctonionTensorRank.OctonionRank25Bounds
public import TensorRankCore.ForMathlib.KrawczykCert
public import Mathlib.Analysis.Calculus.FDeriv.Mul
public import Mathlib.Analysis.Calculus.FDeriv.Add
import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank.Rank25Cert
open scoped BigOperators
open TensorRankCore.Krawczyk

theorem triple_bounds : ∀ q : Fin 128,
    (triple q).1 < 8 ∧ (triple q).2.1 < 8 ∧ (triple q).2.2 < 8 := by
  decide +kernel

def coord (q : Fin 128) (a : Fin 3) : Fin 8 :=
  if a = 0 then ⟨(triple q).1, (triple_bounds q).1⟩
  else if a = 1 then ⟨(triple q).2.1, (triple_bounds q).2.1⟩
  else ⟨(triple q).2.2, (triple_bounds q).2.2⟩

/-- Factor slot: six free terms and one term supported on indices 0 and 1. -/
def slot (q : Fin 128) (t : Fin 7) (a : Fin 3) : Fin 150 :=
  ⟨if t.val < 6 then 48*a.val + 8*t.val + (coord q a).val
    else 144 + 2*a.val + (coord q a).val % 2, by
      have := (coord q a).isLt
      have := a.isLt
      have := t.isLt
      split <;> omega⟩

def weight (q : Fin 128) (t : Fin 7) : ℝ :=
  if t.val < 6 then 4
  else if (coord q 0).val < 2 ∧ (coord q 1).val < 2 ∧ (coord q 2).val < 2
    then 1 else 0

noncomputable def F (x : Fin 150 → ℝ) (q : Fin 128) : ℝ :=
  (∑ t : Fin 7, weight q t *
    (x (slot q t 0) * x (slot q t 1) * x (slot q t 2))) -
    (tensorEntry (coord q 0) (coord q 1) (coord q 2) : ℝ)

noncomputable def J (x : Fin 150 → ℝ) : Matrix (Fin 128) (Fin 150) ℝ :=
  fun q p => ∑ t : Fin 7, weight q t *
    ((if p = slot q t 0 then x (slot q t 1) * x (slot q t 2) else 0) +
     (if p = slot q t 1 then x (slot q t 0) * x (slot q t 2) else 0) +
     (if p = slot q t 2 then x (slot q t 0) * x (slot q t 1) else 0))

/-- Sparse matrix action; the 150-column sum reduces to 21 scalar contributions. -/
theorem J_mulVec (x d : Fin 150 → ℝ) (q : Fin 128) :
    (J x).mulVec d q = ∑ t : Fin 7, weight q t *
      (d (slot q t 0) * x (slot q t 1) * x (slot q t 2) +
       x (slot q t 0) * d (slot q t 1) * x (slot q t 2) +
       x (slot q t 0) * x (slot q t 1) * d (slot q t 2)) := by
  simp only [Matrix.mulVec, dotProduct, J, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro t _
  simp only [add_mul, mul_add, Finset.sum_add_distrib, ite_mul, zero_mul,
    mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  ring

theorem hasStrictFDerivAt_F (x : Fin 150 → ℝ) :
    HasStrictFDerivAt F (J x).mulVecLin.toContinuousLinearMap x := by
  have hd (q : Fin 128) :=
    (HasStrictFDerivAt.sum (u := Finset.univ) (fun t _ =>
      ((((hasStrictFDerivAt_apply (𝕜 := ℝ) (slot q t 0) x).mul
        (hasStrictFDerivAt_apply (𝕜 := ℝ) (slot q t 1) x)).mul
        (hasStrictFDerivAt_apply (𝕜 := ℝ) (slot q t 2) x)).const_mul (weight q t)))).sub_const
      (tensorEntry (coord q 0) (coord q 1) (coord q 2) : ℝ)
  convert hasStrictFDerivAt_pi.mpr hd using 1
  · ext d q
    simp [F, Finset.sum_apply]
  · ext d q
    simp [J_mulVec, Finset.sum_apply]
    apply Finset.sum_congr rfl
    intro t _
    ring

theorem weight_nonneg (q : Fin 128) (t : Fin 7) : 0 ≤ weight q t := by
  unfold weight
  split_ifs <;> norm_num

theorem weight_sum (q : Fin 128) : (∑ t : Fin 7, weight q t) ≤ 25 := by
  norm_num [Fin.sum_univ_succ, weight]
  split_ifs <;> norm_num

private theorem abs_pair_perturb {d u v du dv : ℝ} (hd : 0 ≤ d)
    (hu : |du| ≤ d) (hv : |dv| ≤ d) :
    |(u + du) * (v + dv) - u * v| ≤ (|u| + |v|) * d + d ^ 2 := by
  calc
    _ = |u * dv + v * du + du * dv| := by congr 1; ring
    _ ≤ |u * dv| + |v * du| + |du * dv| :=
      (abs_add_le _ _).trans (add_le_add (abs_add_le _ _) le_rfl)
    _ = |u| * |dv| + |v| * |du| + |du| * |dv| := by simp only [abs_mul]
    _ ≤ |u| * d + |v| * d + d * d := by gcongr
    _ = _ := by ring

private theorem J_sub (x d : Fin 150 → ℝ) (q : Fin 128) (p : Fin 150) :
    (J (x+d) - J x) q p = ∑ t : Fin 7, weight q t *
      ((if p = slot q t 0 then
        (x (slot q t 1)+d (slot q t 1))*(x (slot q t 2)+d (slot q t 2)) -
          x (slot q t 1)*x (slot q t 2) else 0) +
       (if p = slot q t 1 then
        (x (slot q t 0)+d (slot q t 0))*(x (slot q t 2)+d (slot q t 2)) -
          x (slot q t 0)*x (slot q t 2) else 0) +
       (if p = slot q t 2 then
        (x (slot q t 0)+d (slot q t 0))*(x (slot q t 1)+d (slot q t 1)) -
          x (slot q t 0)*x (slot q t 1) else 0)) := by
  simp only [J, Matrix.sub_apply, Pi.add_apply, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro t _
  split_ifs <;> ring

/-- A uniform coordinate bound gives a conservative Lipschitz coefficient.
The quadratic coefficient is exactly 75, from six terms of weight 4 and one of weight 1. -/
theorem J_sub_le (x d : Fin 150 → ℝ) (hx : ∀ p, |x p| ≤ 9) :
    matInfNorm (J (x+d) - J x) ≤ 1350 * ‖d‖ + 75 * ‖d‖^2 := by
  apply (matInfNorm_le_iff _ (by positivity)).mpr
  intro q
  calc
    _ ≤ ∑ p : Fin 150, ∑ t : Fin 7, weight q t *
      ((if p = slot q t 0 then
        |(x (slot q t 1)+d (slot q t 1))*(x (slot q t 2)+d (slot q t 2)) -
          x (slot q t 1)*x (slot q t 2)| else 0) +
       (if p = slot q t 1 then
        |(x (slot q t 0)+d (slot q t 0))*(x (slot q t 2)+d (slot q t 2)) -
          x (slot q t 0)*x (slot q t 2)| else 0) +
       (if p = slot q t 2 then
        |(x (slot q t 0)+d (slot q t 0))*(x (slot q t 1)+d (slot q t 1)) -
          x (slot q t 0)*x (slot q t 1)| else 0)) := by
      apply Finset.sum_le_sum
      intro p _
      rw [J_sub]
      apply (Finset.abs_sum_le_sum_abs _ _).trans
      apply Finset.sum_le_sum
      intro t _
      rw [abs_mul, abs_of_nonneg (weight_nonneg q t)]
      apply mul_le_mul_of_nonneg_left _ (weight_nonneg q t)
      exact (abs_add_le _ _).trans (add_le_add
        ((abs_add_le _ _).trans_eq (by simp only [abs_ite, abs_zero]))
        (by simp only [abs_ite, abs_zero]; exact le_rfl))
    _ = ∑ t : Fin 7, weight q t *
      (|(x (slot q t 1)+d (slot q t 1))*(x (slot q t 2)+d (slot q t 2)) -
          x (slot q t 1)*x (slot q t 2)| +
       |(x (slot q t 0)+d (slot q t 0))*(x (slot q t 2)+d (slot q t 2)) -
          x (slot q t 0)*x (slot q t 2)| +
       |(x (slot q t 0)+d (slot q t 0))*(x (slot q t 1)+d (slot q t 1)) -
          x (slot q t 0)*x (slot q t 1)|) := by
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro t _
      simp [mul_add, Finset.sum_add_distrib, mul_ite]
    _ ≤ ∑ t : Fin 7, weight q t * (54*‖d‖ + 3*‖d‖^2) := by
      apply Finset.sum_le_sum
      intro t _
      apply mul_le_mul_of_nonneg_left _ (weight_nonneg q t)
      have hcoord (p) : |d p| ≤ ‖d‖ := norm_le_pi_norm d p
      have h12 := abs_pair_perturb (u := x (slot q t 1)) (v := x (slot q t 2)) (norm_nonneg d) (hcoord (slot q t 1)) (hcoord (slot q t 2))
      have h02 := abs_pair_perturb (u := x (slot q t 0)) (v := x (slot q t 2)) (norm_nonneg d) (hcoord (slot q t 0)) (hcoord (slot q t 2))
      have h01 := abs_pair_perturb (u := x (slot q t 0)) (v := x (slot q t 1)) (norm_nonneg d) (hcoord (slot q t 0)) (hcoord (slot q t 1))
      have h0 := hx (slot q t 0)
      have h1 := hx (slot q t 1)
      have h2 := hx (slot q t 2)
      nlinarith [mul_le_mul_of_nonneg_right h0 (norm_nonneg d),
        mul_le_mul_of_nonneg_right h1 (norm_nonneg d),
        mul_le_mul_of_nonneg_right h2 (norm_nonneg d)]
    _ ≤ _ := by
      rw [← Finset.sum_mul]
      calc
        _ ≤ 25 * (54*‖d‖ + 3*‖d‖^2) :=
          mul_le_mul_of_nonneg_right (weight_sum q) (by positivity)
        _ = _ := by ring

noncomputable def x0 (p : Fin 150) : ℝ := (X p : ℝ) / 1000000000000
noncomputable def rightInverse : Matrix (Fin 150) (Fin 128) ℝ :=
  fun p q => (R p q : ℝ) / 1000000

theorem x0_bound (p : Fin 150) : |x0 p| ≤ 9 := by
  have hb := x_bound p
  have hc : |(X p : ℝ)| ≤ 9 * 1000000000000 := by
    have hh := (Nat.cast_le (α := ℝ)).mpr hb
    simpa only [Nat.cast_natAbs, Nat.cast_mul, Nat.cast_ofNat, Int.cast_abs] using hh
  rw [x0, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 1000000000000)]
  exact (div_le_iff₀ (by norm_num)).mpr hc

set_option maxRecDepth 8192
set_option maxHeartbeats 0

/-- Exact scaling identity for the integer residual. -/
theorem residual_eval (q : Fin 128) :
    F x0 q = (residual q : ℝ) / 1000000000000000000000000000000000000 := by
  have h0 : (coord q 0).val = (triple q).1 := by simp [coord]
  have h1 : (coord q 1).val = (triple q).2.1 := by simp [coord]
  have h2 : (coord q 2).val = (triple q).2.2 := by simp [coord]
  have hh : ∀ t : Fin 6, t.val < 6 := fun t => t.isLt
  simp only [F, Fin.sum_univ_succ]
  simp [residual, List.range_succ, slot, weight, coord, x0, dx]
  split_ifs with h
  · have hm0 : (triple q).1 % 2 = (triple q).1 := Nat.mod_eq_of_lt (by omega)
    have hm1 : (triple q).2.1 % 2 = (triple q).2.1 := Nat.mod_eq_of_lt (by omega)
    have hm2 : (triple q).2.2 % 2 = (triple q).2.2 := Nat.mod_eq_of_lt (by omega)
    simp only [hm0, hm1, hm2]
    ring
  · ring

/-- Exact scaling identity for the sparse Jacobian product. -/
theorem jr_eval (q col : Fin 128) :
    (J x0 * rightInverse) q col = (jr q col : ℝ) / 1000000000000000000000000000000 := by
  change (J x0).mulVec (fun p => rightInverse p col) q = _
  rw [J_mulVec]
  simp only [jr, sparse_correct q]
  simp [sparseSpec, List.range_succ, Fin.sum_univ_succ, slot, weight, coord,
    x0, rightInverse]
  split_ifs with h
  · have hm0 : (triple q).1 % 2 = (triple q).1 := Nat.mod_eq_of_lt (by omega)
    have hm1 : (triple q).2.1 % 2 = (triple q).2.1 := Nat.mod_eq_of_lt (by omega)
    have hm2 : (triple q).2.2 % 2 = (triple q).2.2 := Nat.mod_eq_of_lt (by omega)
    simp only [hm0, hm1, hm2]
    simp only [List.foldl_cons, List.foldl_nil]
    push_cast
    ring
  · simp only [List.foldl_nil]
    push_cast
    ring

/-- Transport an absolute row sum without evaluating any real arithmetic. -/
theorem sum_natAbs_cast (n : Nat) (f : Nat → Int) :
    (∑ c : Fin n, |(f c : ℝ)|) =
      (((List.range n).foldl (fun s c => s + (f c).natAbs) 0 : Nat) : ℝ) := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [Fin.sum_univ_castSucc, List.range_succ, List.foldl_append,
      List.foldl_cons, List.foldl_nil, Nat.cast_add, Nat.cast_natAbs, Int.cast_abs]
    exact congrArg (fun z : ℝ => z + |(f n : ℝ)|) ih

theorem residual_norm_bound : ‖F x0‖ ≤ (eps : ℝ) := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num [eps] : (0:ℝ) ≤ eps)).mpr
  intro q
  rw [Real.norm_eq_abs, residual_eval, abs_div]
  norm_num only [abs_of_pos (by norm_num : (0:ℝ) < 1000000000000000000000000000000000000)]
  apply (div_le_iff₀ (by norm_num)).mpr
  have hb := (Nat.cast_le (α := ℝ)).mpr (residual_bounds q)
  norm_num [eps] 
  simpa only [Nat.cast_natAbs, Int.cast_abs, epsBound, Nat.cast_ofNat] using hb

theorem rightInverse_norm_bound : matInfNorm rightInverse ≤ (rNorm : ℝ) := by
  apply (matInfNorm_le_iff _ (by norm_num [rNorm] : (0:ℝ) ≤ rNorm)).mpr
  intro p
  simp only [rightInverse, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 1000000),
    ← Finset.sum_div]
  rw [sum_natAbs_cast]
  apply (div_le_iff₀ (by norm_num)).mpr
  norm_num [rNorm]
  exact_mod_cast r_bounds p

theorem sum_nat_cast (n : Nat) (f : Nat → Nat) :
    (∑ c : Fin n, (f c : ℝ)) =
      (((List.range n).foldl (fun s c => s + f c) 0 : Nat) : ℝ) := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [Fin.sum_univ_castSucc, List.range_succ, List.foldl_append,
      List.foldl_cons, List.foldl_nil, Nat.cast_add]
    exact congrArg (fun z : ℝ => z + (f n : ℝ)) ih

theorem alpha_norm_bound : matInfNorm (1 - J x0 * rightInverse) ≤ (alpha : ℝ) := by
  apply (matInfNorm_le_iff _ (by norm_num [alpha] : (0:ℝ) ≤ alpha)).mpr
  intro q
  have he (col : Fin 128) : (1 - J x0 * rightInverse : Matrix (Fin 128) (Fin 128) ℝ) q col =
      -((jr q col - if q.val = col.val then 1000000000000000000000000000000 else 0 : Int) : ℝ) /
        1000000000000000000000000000000 := by
    by_cases h : q = col
    · simp [Matrix.sub_apply, jr_eval, h]
      ring
    · have hv : q.val ≠ col.val := by exact fun hc => h (Fin.ext hc)
      simp [Matrix.sub_apply, jr_eval, h, hv]
      ring
  simp only [he, abs_div, abs_neg,
    abs_of_pos (by norm_num : (0:ℝ) < 1000000000000000000000000000000),
    ← Finset.sum_div]
  apply (div_le_iff₀ (by norm_num)).mpr
  have hsum : (∑ col : Fin 128,
      |((jr q col - if q.val = col.val then 1000000000000000000000000000000 else 0 : Int) : ℝ)|) =
        (alphaRow q : ℝ) := by
    rw [← Equiv.sum_comp (finProdFinEquiv : Fin 8 × Fin 16 ≃ Fin 128),
      Fintype.sum_prod_type]
    unfold alphaRow
    rw [← sum_nat_cast]
    apply Finset.sum_congr rfl
    intro b _
    unfold alphaPart
    rw [← sum_natAbs_cast]
    apply Finset.sum_congr rfl
    intro c _
    simp [finProdFinEquiv, dx, dr, Nat.mul_comm, Nat.add_comm]
  rw [hsum]
  norm_num [alpha]
  exact_mod_cast alpha_bounds q

/-- Apply the rational Krawczyk checker to this 128-equation, 150-variable system. -/
theorem exists_root : ∃ x : Fin 150 → ℝ, F x = 0 := by
  obtain ⟨y, _, hy, _, _⟩ := exists_root_and_surjective_rat F J x0 rightInverse
    eps alpha rNorm 1350 75 rho
    (by norm_num [rho]) (by norm_num [rNorm]) (by norm_num) (by norm_num)
    hasStrictFDerivAt_F residual_norm_bound alpha_norm_bound rightInverse_norm_bound
    (fun d _ => J_sub_le x0 d x0_bound)
    conservative_scalar_checks.1 conservative_scalar_checks.2
  exact ⟨_, hy⟩

end OctonionTensorRank.Rank25Cert
