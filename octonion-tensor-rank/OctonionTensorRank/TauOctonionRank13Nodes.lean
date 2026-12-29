module

public import OctonionTensorRank.TauOctonionRank13NodesData

@[expose] public section

namespace OctonionTensorRank.Rank13Nodes

open scoped BigOperators
open TensorRankCore.Krawczyk

set_option maxHeartbeats 0
set_option maxRecDepth 10000

noncomputable def deriv (p : Poly) (z : Fin 2 → ℝ) :
    (Fin 2 → ℝ) →L[ℝ] ℝ :=
  eval (partialPoly p 0) z • ContinuousLinearMap.proj 0 +
  eval (partialPoly p 1) z • ContinuousLinearMap.proj 1

theorem hasStrictFDerivAt_eval (p : Poly) (z : Fin 2 → ℝ) :
    HasStrictFDerivAt (eval p) (deriv p z) z := by
  induction p with
  | nil =>
    convert hasStrictFDerivAt_const (𝕜 := ℝ) (0 : ℝ) z using 1 <;>
      ext <;> simp [eval, partialPoly, deriv]
  | cons a p ih =>
    have ht := (((hasStrictFDerivAt_apply (𝕜 := ℝ) 0 z).pow a.xpow).const_mul
      (a.coeff : ℝ)).mul ((hasStrictFDerivAt_apply (𝕜 := ℝ) 1 z).pow a.ypow)
    convert ht.add ih using 1 <;> ext w <;>
      simp [eval, partialPoly, deriv, smul_eq_mul]; ring

theorem eval_cast (p : Poly) (z : Fin 2 → ℚ) :
    eval p (fun i => (z i : ℝ)) = (evalRat p z : ℝ) := by
  simp [eval, evalRat, Function.comp_def]

theorem eval_scale (r : ℚ) (p : Poly) (z : Fin 2 → ℝ) :
    eval (scale r p) z = (r : ℝ) * eval p z := by
  induction p with
  | nil => simp [eval, scale]
  | cons a p ih => simpa [eval, scale, mul_add, mul_assoc] using ih

theorem eval_append (p q : Poly) (z : Fin 2 → ℝ) :
    eval (p ++ q) z = eval p z + eval q z := by
  simp [eval, List.map_append, List.sum_append]

/-- The stored sparse equations are the chart equations, with exact rational coefficients. -/
theorem cPoly_eq (z : Fin 2 → ℝ) : eval cPoly z = Rank13Hermitian.c (z 0) (z 1) := by
  norm_num [eval, cPoly, Rank13Hermitian.c]; ring

theorem hPoly_eq (z : Fin 2 → ℝ) : eval hPoly z = Rank13Hermitian.h (z 0) (z 1) := by
  norm_num [eval, hPoly, Rank13Hermitian.h]; ring

theorem majorant_nonneg (p : Poly) (z : Fin 2 → ℚ) : 0 ≤ majorant p z := by
  apply List.sum_nonneg
  intro a ha
  obtain ⟨a, _, rfl⟩ := List.mem_map.mp ha
  positivity

theorem abs_eval_le (p : Poly) (z : Fin 2 → ℚ) (x : Fin 2 → ℝ)
    (hx : ∀ i, |x i| ≤ |(z i : ℝ)| + 1) :
    |eval p x| ≤ (majorant p z : ℝ) := by
  induction p with
  | nil => simp [eval, majorant]
  | cons a p ih =>
    have ht : |(a.coeff : ℝ) * x 0 ^ a.xpow * x 1 ^ a.ypow| ≤
        |(a.coeff : ℝ)| * (|(z 0 : ℝ)| + 1) ^ a.xpow *
          (|(z 1 : ℝ)| + 1) ^ a.ypow := by
      rw [abs_mul, abs_mul, abs_pow, abs_pow]
      gcongr
      · exact hx 0
      · exact hx 1
    change |(a.coeff : ℝ) * x 0 ^ a.xpow * x 1 ^ a.ypow + eval p x| ≤ _
    have hm : (majorant (a :: p) z : ℝ) =
        |(a.coeff : ℝ)| * (|(z 0 : ℝ)| + 1) ^ a.xpow *
          (|(z 1 : ℝ)| + 1) ^ a.ypow + (majorant p z : ℝ) := by simp [majorant]
    rw [hm]
    exact (abs_add_le _ _).trans (add_le_add ht ih)

theorem deriv_norm_le (p : Poly) (z : Fin 2 → ℚ) (x : Fin 2 → ℝ)
    (hx : ∀ i, |x i| ≤ |(z i : ℝ)| + 1) :
    ‖deriv p x‖ ≤ (majorant (partialPoly p 0) z : ℝ) +
      (majorant (partialPoly p 1) z : ℝ) := by
  apply ContinuousLinearMap.opNorm_le_bound
  · exact_mod_cast add_nonneg (majorant_nonneg _ _) (majorant_nonneg _ _)
  · intro w
    have h0 := abs_eval_le (partialPoly p 0) z x hx
    have h1 := abs_eval_le (partialPoly p 1) z x hx
    have hw0 : |w 0| ≤ ‖w‖ := norm_le_pi_norm w 0
    have hw1 : |w 1| ≤ ‖w‖ := norm_le_pi_norm w 1
    change |eval (partialPoly p 0) x * w 0 + eval (partialPoly p 1) x * w 1| ≤ _
    calc
      _ ≤ |eval (partialPoly p 0) x * w 0| +
          |eval (partialPoly p 1) x * w 1| := abs_add_le _ _
      _ ≤ (majorant (partialPoly p 0) z : ℝ) * ‖w‖ +
          (majorant (partialPoly p 1) z : ℝ) * ‖w‖ := by
        rw [abs_mul, abs_mul]
        exact add_le_add (mul_le_mul h0 hw0 (abs_nonneg _) (by exact_mod_cast majorant_nonneg _ _))
          (mul_le_mul h1 hw1 (abs_nonneg _) (by exact_mod_cast majorant_nonneg _ _))
      _ = _ := by ring

theorem eval_sub_le (p : Poly) (z : Fin 2 → ℚ) (Δ : Fin 2 → ℝ) (hΔ : ‖Δ‖ ≤ 1) :
    |eval p ((fun i => (z i : ℝ)) + Δ) - eval p (fun i => (z i : ℝ))| ≤
      ((majorant (partialPoly p 0) z : ℝ) +
        (majorant (partialPoly p 1) z : ℝ)) * ‖Δ‖ := by
  have hbound (x : Fin 2 → ℝ) (hx : x ∈ Metric.closedBall (fun i => (z i : ℝ)) 1) :
      ∀ i, |x i| ≤ |(z i : ℝ)| + 1 := by
    intro i
    have hd : ‖x - (fun i => (z i : ℝ))‖ ≤ 1 := by simpa [dist_eq_norm] using hx
    have hi : |x i - (z i : ℝ)| ≤ 1 := (norm_le_pi_norm _ i).trans hd
    have hs := abs_add_le (x i - (z i : ℝ)) (z i : ℝ)
    rw [sub_add_cancel] at hs
    linarith
  have h := Convex.norm_image_sub_le_of_norm_hasFDerivWithin_le
    (fun x (_ : x ∈ Metric.closedBall (fun i => (z i : ℝ)) 1) =>
      (hasStrictFDerivAt_eval p x).hasFDerivAt.hasFDerivWithinAt)
    (fun x hx => deriv_norm_le p z x (hbound x hx)) (convex_closedBall _ _)
    (show (fun i => (z i : ℝ)) ∈ Metric.closedBall (fun i => (z i : ℝ)) 1 by simp)
    (show (fun i => (z i : ℝ)) + Δ ∈ Metric.closedBall (fun i => (z i : ℝ)) 1 by
      simpa [dist_eq_norm] using hΔ)
  simpa only [Real.norm_eq_abs, add_sub_cancel_left] using h

noncomputable def F (t : Fin 13) (z : Fin 2 → ℝ) : Fin 2 → ℝ :=
  fun i => eval (systemPoly t i) z

noncomputable def J (t : Fin 13) (z : Fin 2 → ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  fun i j => eval (partialPoly (systemPoly t i) j) z

noncomputable def centerReal (t : Fin 13) : Fin 2 → ℝ := fun i => center t i

theorem system_derivative (t : Fin 13) (z : Fin 2 → ℝ) :
    HasStrictFDerivAt (F t) (J t z).mulVecLin.toContinuousLinearMap z := by
  have h : HasStrictFDerivAt (F t)
      (ContinuousLinearMap.pi fun i => deriv (systemPoly t i) z) z :=
    hasStrictFDerivAt_pi.mpr (fun i => hasStrictFDerivAt_eval (systemPoly t i) z)
  have he : (J t z).mulVecLin.toContinuousLinearMap =
      ContinuousLinearMap.pi (fun i => deriv (systemPoly t i) z) := by
    ext w i
    simp [J, deriv, Matrix.mulVec, dotProduct, Fin.sum_univ_two]
  rw [he]
  exact h

theorem residual_bound (t : Fin 13) : ‖F t (centerReal t)‖ ≤ (1 / 10^34 : ℚ) := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num)).mpr
  intro i
  have h := (node_checks t).1 i
  change |eval (systemPoly t i) (fun i => (center t i : ℝ))| ≤ _
  rw [eval_cast]
  exact_mod_cast h

theorem defect_bound (t : Fin 13) :
    matInfNorm (1 - J t (centerReal t) * (1 : Matrix (Fin 2) (Fin 2) ℝ)) ≤
      (1 / 10^16 : ℚ) := by
  apply (matInfNorm_le_iff _ (by norm_num)).mpr
  intro i
  have h := (node_checks t).2.1 i
  rw [Matrix.mul_one]
  change (∑ j : Fin 2, |(if i = j then 1 else 0 : ℝ) -
    eval (partialPoly (systemPoly t i) j) (fun i => (center t i : ℝ))|) ≤ _
  simp_rw [eval_cast]
  dsimp only [jacRat] at h
  have hh : ((∑ j : Fin 2, |(if i = j then 1 else 0 : ℚ) -
      evalRat (partialPoly (systemPoly t i) j) (center t)| : ℚ) : ℝ) ≤
      ((1 / 10^16 : ℚ) : ℝ) := Rat.cast_le.mpr h
  push_cast at hh
  simp only [apply_ite, Rat.cast_one, Rat.cast_zero, Rat.cast_div, Rat.cast_pow,
    Rat.cast_ofNat] at hh ⊢
  exact hh

theorem jacobian_lipschitz (t : Fin 13) (Δ : Fin 2 → ℝ) (hΔ : ‖Δ‖ ≤ 1) :
    matInfNorm (J t (centerReal t + Δ) - J t (centerReal t)) ≤ 200000 * ‖Δ‖ := by
  apply (matInfNorm_le_iff _ (by positivity)).mpr
  intro i
  have h0 := eval_sub_le (partialPoly (systemPoly t i) 0) (center t) Δ hΔ
  have h1 := eval_sub_le (partialPoly (systemPoly t i) 1) (center t) Δ hΔ
  have hc := (node_checks t).2.2.1 i
  have hcr :
      (majorant (partialPoly (partialPoly (systemPoly t i) 0) 0) (center t) : ℝ) +
      (majorant (partialPoly (partialPoly (systemPoly t i) 0) 1) (center t) : ℝ) +
      ((majorant (partialPoly (partialPoly (systemPoly t i) 1) 0) (center t) : ℝ) +
      (majorant (partialPoly (partialPoly (systemPoly t i) 1) 1) (center t) : ℝ)) ≤ 200000 := by
    simpa only [Fin.sum_univ_two, Rat.cast_add, Rat.cast_ofNat] using
      (show ((∑ j : Fin 2, ∑ k : Fin 2,
        majorant (partialPoly (partialPoly (systemPoly t i) j) k) (center t) : ℚ) : ℝ) ≤ 200000 by
          exact_mod_cast hc)
  change (∑ j : Fin 2, |eval (partialPoly (systemPoly t i) j)
    ((fun i => (center t i : ℝ)) + Δ) -
      eval (partialPoly (systemPoly t i) j) (fun i => (center t i : ℝ))|) ≤ _
  rw [Fin.sum_univ_two]
  nlinarith [mul_le_mul_of_nonneg_right hcr (norm_nonneg Δ)]

/-- Each rational box contains an exact real root of both chart equations. -/
theorem exists_chart_root (t : Fin 13) :
    ∃ z : Fin 2 → ℝ, (∀ i, |z i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) ∧
      Rank13Hermitian.c (z 0) (z 1) = 0 ∧ Rank13Hermitian.h (z 0) (z 1) = 0 := by
  obtain ⟨y, hy, hf, _, _⟩ := exists_root_and_surjective_rat
    (F t) (J t) (centerReal t) (1 : Matrix (Fin 2) (Fin 2) ℝ)
    (1 / 10^34) (1 / 10^16) 1 200000 0 (1 / 10^24)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (system_derivative t) (residual_bound t) (defect_bound t)
    (by apply (matInfNorm_le_iff _ (by norm_num)).mpr; intro i; fin_cases i <;>
      norm_num [Matrix.one_apply, Fin.sum_univ_two])
    (fun Δ hΔ => by
      have hd : ‖Δ‖ ≤ 1 := hΔ.trans (by norm_num)
      simpa using jacobian_lipschitz t Δ hd)
    (by norm_num) (by norm_num)
  simp only [Matrix.one_mulVec] at hf
  have h0 := congrFun hf 0
  have h1 := congrFun hf 1
  change eval (systemPoly t 0) (centerReal t + y) = 0 at h0
  change eval (systemPoly t 1) (centerReal t + y) = 0 at h1
  simp only [systemPoly, eval_append, eval_scale, cPoly_eq, hPoly_eq] at h0 h1
  have hd : (preconditioner t 0 0 : ℝ) * (preconditioner t 1 1 : ℝ) -
      (preconditioner t 0 1 : ℝ) * (preconditioner t 1 0 : ℝ) ≠ 0 := by
    exact_mod_cast (node_checks t).2.2.2
  refine ⟨centerReal t + y, ?_, ?_, ?_⟩
  · intro i
    simpa [centerReal] using (norm_le_pi_norm y i).trans hy
  · apply (mul_eq_zero.mp (show
        Rank13Hermitian.c ((centerReal t + y) 0) ((centerReal t + y) 1) *
          ((preconditioner t 0 0 : ℝ) * (preconditioner t 1 1 : ℝ) -
            (preconditioner t 0 1 : ℝ) * (preconditioner t 1 0 : ℝ)) = 0 by
          linear_combination (preconditioner t 1 1 : ℝ) * h0 -
            (preconditioner t 0 1 : ℝ) * h1)).resolve_right hd
  · apply (mul_eq_zero.mp (show
        Rank13Hermitian.h ((centerReal t + y) 0) ((centerReal t + y) 1) *
          ((preconditioner t 0 0 : ℝ) * (preconditioner t 1 1 : ℝ) -
            (preconditioner t 0 1 : ℝ) * (preconditioner t 1 0 : ℝ)) = 0 by
          linear_combination (preconditioner t 0 0 : ℝ) * h1 -
            (preconditioner t 1 0 : ℝ) * h0)).resolve_right hd

/-- All thirteen exact real nodes, in their certified boxes. -/
theorem exists_nodes : ∃ z : Fin 13 → Fin 2 → ℝ, ∀ t,
    (∀ i, |z t i - (center t i : ℝ)| ≤ (1 / 10^24 : ℚ)) ∧
    Rank13Hermitian.jba (Rank13Hermitian.chart (z t 0) (z t 1) 0)
      (Rank13Hermitian.chart (z t 0) (z t 1) 1)
      (Rank13Hermitian.chart (z t 0) (z t 1) 2) = 0 ∧
    Rank13Hermitian.janm (Rank13Hermitian.chart (z t 0) (z t 1) 0)
      (Rank13Hermitian.chart (z t 0) (z t 1) 1)
      (Rank13Hermitian.chart (z t 0) (z t 1) 2) = 0 := by
  choose z hz hc hh using exists_chart_root
  refine ⟨z, fun t => ⟨hz t, ?_, ?_⟩⟩
  · rw [Rank13Hermitian.chart_jba, hc t, mul_zero]
  · rw [Rank13Hermitian.chart_janm, hh t, mul_zero]

end OctonionTensorRank.Rank13Nodes
