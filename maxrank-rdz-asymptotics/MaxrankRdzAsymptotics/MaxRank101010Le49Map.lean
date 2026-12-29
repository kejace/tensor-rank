module

public import MaxrankRdzAsymptotics.MaxRank101010Le49Data
public import MaxrankRdzAsymptotics.MaxRank101010Le49Arithmetic
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010
open TensorRankCore TensorRankCore.Krawczyk
open scoped BigOperators

noncomputable def rightInverse : Matrix (Fin 1470) (Fin 1000) ℝ :=
  fun p q => (R p q : ℝ) / 2000

theorem sumInt_congr (n : Nat) (f g : Nat → Int) :
    (∀ t, t < n → f t = g t) → sumInt f n = sumInt g n := by
  induction n with
  | zero => intro _; rfl
  | succ n ih =>
    intro h
    rw [sumInt, sumInt, ih (fun t ht => h t (Nat.lt_succ_of_lt ht)), h n (Nat.lt_succ_self n)]

theorem jrFast_eq_jr (q col : Fin 1000) : jrFast q col = jr q col := by
  unfold jrFast jr
  apply sumInt_congr
  intro t ht
  have h0 := coef_correct q ⟨3*t, by omega⟩
  have h1 := coef_correct q ⟨3*t+1, by omega⟩
  have h2 := coef_correct q ⟨3*t+2, by omega⟩
  have d0 : (3*t)/3 = t := by omega
  have d1 : (3*t+1)/3 = t := by omega
  have d2 : (3*t+2)/3 = t := by omega
  have m0 : (3*t)%3 = 0 := by omega
  have m1 : (3*t+1)%3 = 1 := by omega
  have m2 : (3*t+2)%3 = 2 := by omega
  norm_num only [coefSpec, Fin.val_mk, d0, d1, d2, m0, m1, m2] at h0 h1 h2
  rw [h0, h1, h2]
  simp only [ite_true, ite_false]

theorem jrNat_eq_jrFast (q col : Fin 1000) : jrNat q col = jrFast q col := by
  have h : (jrNat q col : ℝ) = (jrFast q col : ℝ) := by
    simp only [jrNat, Int.cast_add, Int.cast_sub, Int.cast_mul, Int.cast_natCast,
      Int.cast_ofNat, codeProducts, codeJSum, codeRSum, sumNat_cast, jrFast,
      sumInt_cast, Nat.cast_add, Nat.cast_mul]
    simp_rw [coeff_eq_code q]
    simp only [R, Int.cast_sub, Int.cast_natCast, Int.cast_ofNat]
    rw [Finset.mul_sum, Finset.mul_sum]
    rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
    have hc : (147 * 1208925819614629174706176 * 32768 : ℝ) =
        ∑ _t : Fin 49, (3 * 1208925819614629174706176 * 32768 : ℝ) := by norm_num
    rw [hc, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro t _
    ring
  exact_mod_cast h

theorem jr_eval (q col : Fin 1000) :
    (tensorPhiJac (a := 10) (b := 10) (c := 10) (r := 49) x0 * rightInverse) q col =
      (jr q col : ℝ) / (2*10^27) := by
  let ijk := (tensorOutEquiv 10 10 10).symm q
  have h := rdzFactors_deriv (a := 10) (b := 10) (c := 10) (r := 49) x0 (fun p => rightInverse p col) ijk.1 ijk.2.1 ijk.2.2
  have he : tensorOutEquiv 10 10 10 (ijk.1, ijk.2.1, ijk.2.2) = q :=
    (tensorOutEquiv 10 10 10).apply_symm_apply q
  rw [he] at h
  change (tensorPhiJac (a := 10) (b := 10) (c := 10) (r := 49) x0).mulVec (fun p => rightInverse p col) q = _
  rw [← h, addMapDeriv_apply]
  unfold jr
  rw [sumInt_cast, Finset.sum_div]
  apply Finset.sum_congr rfl
  intro t _
  simp [rdzFactors, ijk, x0, rightInverse, tensorOutEquiv, tensorInEquiv,
    finProdFinEquiv, finSumFinEquiv, (output_coords q).1, (output_coords q).2,
    Nat.add_comm, Nat.add_left_comm, Nat.add_assoc, Nat.mul_comm]
  ring

theorem rightInverse_norm_bound
    (r_bounds : ∀ p : Fin 1470, rRow p ≤ 1406000) : matInfNorm rightInverse ≤ (703 : ℝ) := by
  apply (matInfNorm_le_iff _ (by norm_num)).mpr
  intro p
  simp only [rightInverse, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 2000),
    ← Finset.sum_div]
  apply (div_le_iff₀ (by norm_num)).mpr
  have h := (Nat.cast_le (α := ℝ)).mpr (r_bounds p)
  unfold rRow at h
  rw [sumNat_cast] at h
  norm_num only [Nat.cast_natAbs, Int.cast_abs, Nat.cast_ofNat] at h
  norm_num
  exact h

/-- Integer row bounds imply the real infinity-norm defect bound. -/
theorem alpha_norm_bound
    (ha : ∀ q : Fin 1000, alphaRow q ≤ 380000000000000000000000000) :
    matInfNorm (1 - tensorPhiJac (a := 10) (b := 10) (c := 10) (r := 49) x0 *
      rightInverse) ≤ ((19/100 : ℚ) : ℝ) := by
  apply (matInfNorm_le_iff _ (by norm_num)).mpr
  intro q
  have he (col : Fin 1000) :
      (1 - tensorPhiJac (a := 10) (b := 10) (c := 10) (r := 49) x0 * rightInverse : Matrix (Fin 1000) (Fin 1000) ℝ) q col =
      -((jrNat q col - if q.val = col.val then (2*10^27) else 0 : Int) : ℝ) / (2*10^27) := by
    rw [Matrix.sub_apply, jr_eval q col, ← jrFast_eq_jr q col, ← jrNat_eq_jrFast q col]
    by_cases h : q = col
    · simp [Matrix.one_apply, h]
      ring
    · have hv : q.val ≠ col.val := fun hc => h (Fin.ext hc)
      simp [h, hv]
      ring
  simp only [he, abs_div, abs_neg,
    abs_of_pos (by norm_num : (0:ℝ) < (2*10^27)), ← Finset.sum_div]
  apply (div_le_iff₀ (by norm_num)).mpr
  have hsum : (∑ col : Fin 1000,
      |((jrNat q col - if q.val = col.val then (2*10^27) else 0 : Int) : ℝ)|) =
      (alphaRow q : ℝ) := by
    unfold alphaRow
    rw [sumNat_cast, ← Equiv.sum_comp
      (finProdFinEquiv : Fin 50 × Fin 20 ≃ Fin 1000), Fintype.sum_prod_type]
    apply Finset.sum_congr rfl
    intro b _
    unfold alphaPart
    rw [sumNat_cast]
    apply Finset.sum_congr rfl
    intro j _
    simp [finProdFinEquiv, Nat.add_comm, Nat.mul_comm]
  rw [hsum]
  have h := (Nat.cast_le (α := ℝ)).mpr (ha q)
  norm_num at ⊢ h
  exact h

/-- Assemble the reusable analytic certificate from its two exhaustive row checks. -/
noncomputable def certificate
    (ha : ∀ q : Fin 1000, alphaRow q ≤ 380000000000000000000000000)
    (hr : ∀ q : Fin 1000, (residual q).natAbs ≤ 12*10^23)
    (hR : ∀ p : Fin 1470, rRow p ≤ 1406000) :
    RdzCertificate 10 10 10 49 where
  x := x0
  rightInverse := rightInverse
  ε := 12/10^13
  α := 19/100
  rNorm := 703
  C₁ := 294
  ρ := 1/10^11
  radius_pos := by norm_num
  inverse_nonneg := by norm_num
  linear_nonneg := by norm_num
  residual_bound := residual_norm_bound hr
  defect_bound := alpha_norm_bound ha
  inverse_bound := by simpa using rightInverse_norm_bound hR
  linear_bound := by simpa using cOne_bound
  contraction := by norm_num
  inclusion := by norm_num

end MaxrankRdzAsymptotics.Cert101010
