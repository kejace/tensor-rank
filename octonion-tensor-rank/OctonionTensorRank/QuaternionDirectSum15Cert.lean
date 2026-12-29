module

public import OctonionTensorRank.QuaternionDirectSum15
public import OctonionTensorRank.QuaternionDirectSum15Alpha
public import TensorRankCore.ForMathlib.KrawczykCert

import Mathlib.Tactic

@[expose] public section
namespace OctonionTensorRank
open TensorRankCore TensorRankCore.Krawczyk
open QuaternionDirectSum15.Certificate

set_option Elab.async false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- The integer certificate's monomial addresses are valid source coordinates. -/
theorem quat_indices_lt : ∀ q : Fin 144, ∀ t : Fin 15,
    (indices q.val t.val).1 < 180 ∧
    (indices q.val t.val).2.1 < 180 ∧
    (indices q.val t.val).2.2 < 180 := by
  decide +kernel

/-- First coordinate of a certificate monomial. -/
def quatA (q : Fin 144) (t : Fin 15) : Fin 180 :=
  ⟨(indices q.val t.val).1, (quat_indices_lt q t).1⟩

/-- Second coordinate of a certificate monomial. -/
def quatB (q : Fin 144) (t : Fin 15) : Fin 180 :=
  ⟨(indices q.val t.val).2.1, (quat_indices_lt q t).2.1⟩

/-- Third coordinate; repeated coordinates are retained on diagonal rows. -/
def quatC (q : Fin 144) (t : Fin 15) : Fin 180 :=
  ⟨(indices q.val t.val).2.2, (quat_indices_lt q t).2.2⟩

/-- The real point encoded by the source coordinates. -/
noncomputable def quatX₀ (p : Fin 180) : ℝ := (xInt[p.val]! : ℝ) / dx

/-- The real approximate right inverse. -/
noncomputable def quatR : Matrix (Fin 180) (Fin 144) ℝ := fun p q =>
  ((rInt[p.val]!)[q.val]! : ℝ) / dr

/-- One monomial's derivative, retaining all three contributions. -/
noncomputable def quatTermJ (x : Fin 180 → ℝ) (q : Fin 144) (t : Fin 15)
    (p : Fin 180) : ℝ :=
  (if p = quatA q t then x (quatB q t) * x (quatC q t) else 0) +
  (if p = quatB q t then x (quatA q t) * x (quatC q t) else 0) +
  (if p = quatC q t then x (quatA q t) * x (quatB q t) else 0)

/-- Analytic Jacobian of the 144 cubic equations. -/
noncomputable def quatSymJ (x : Fin 180 → ℝ) : Matrix (Fin 144) (Fin 180) ℝ :=
  fun q p => ∑ t, quatTermJ x q t p

/-- The coordinate system agrees with the sparse integer monomial addresses. -/
theorem quatSymF_eq (x : Fin 180 → ℝ) (q : Fin 144) :
    quatSymF x q = (∑ t, x (quatA q t) * x (quatB q t) * x (quatC q t)) -
      (if q.val < 64 then (targets[q.val]! : ℝ) else 0) := by
  fin_cases q <;>
    simp [quatSymF, quatA, quatB, quatC, indices, upper, quatUpperTri,
      quatXU, quatXP, quatXQ, targets, quatMulTensor, quatSign, QuaternionDirectSum15.L, QuaternionDirectSum15.e]

/-- Multiplying the analytic Jacobian evaluates the three product-rule terms. -/
theorem quatSymJ_mulVec (x d : Fin 180 → ℝ) (q : Fin 144) :
    (quatSymJ x).mulVec d q = ∑ t,
      (d (quatA q t) * x (quatB q t) * x (quatC q t) +
       x (quatA q t) * d (quatB q t) * x (quatC q t) +
       x (quatA q t) * x (quatB q t) * d (quatC q t)) := by
  simp only [Matrix.mulVec, dotProduct, quatSymJ, Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro t _
  simp [quatTermJ, add_mul, Finset.sum_add_distrib, ite_mul]
  ring

/-- The symmetric cubic system is strictly differentiable. -/
theorem hasStrictFDerivAt_quatSymF (x : Fin 180 → ℝ) :
    HasStrictFDerivAt quatSymF (quatSymJ x).mulVecLin.toContinuousLinearMap x := by
  have hd (q : Fin 144) :=
    (HasStrictFDerivAt.sum (u := Finset.univ) (fun t _ =>
      (((hasStrictFDerivAt_apply (𝕜 := ℝ) (quatA q t) x).mul
        (hasStrictFDerivAt_apply (𝕜 := ℝ) (quatB q t) x)).mul
        (hasStrictFDerivAt_apply (𝕜 := ℝ) (quatC q t) x)))).sub_const
          (if q.val < 64 then (targets[q.val]! : ℝ) else 0)
  have hf : quatSymF = fun (y : Fin 180 → ℝ) (q : Fin 144) =>
      (∑ t, y (quatA q t) * y (quatB q t) * y (quatC q t)) -
        (if q.val < 64 then (targets[q.val]! : ℝ) else 0) := by
    funext y q
    exact quatSymF_eq y q
  rw [hf]
  convert hasStrictFDerivAt_pi.mpr hd using 1 <;>
    (ext d q; simp [quatSymJ_mulVec, Finset.sum_apply])
  apply Finset.sum_congr rfl
  intro t ht
  ring

/-- Uniform coordinate bound at the rational center. -/
theorem quatX₀_abs_le (p : Fin 180) : |quatX₀ p| ≤ 3 := by
  have h := coordinate_bound p
  have hr : |(xInt[p.val]! : ℝ)| ≤ 3 * (dx : ℝ) := by exact_mod_cast h
  simpa [quatX₀, abs_div, dx] using (div_le_iff₀ (by norm_num [dx] : (0 : ℝ) < dx)).mpr hr

private theorem pair_perturb {u v du dv d : ℝ}
    (hu : |u| ≤ 3) (hv : |v| ≤ 3) (hd : 0 ≤ d)
    (hdu : |du| ≤ d) (hdv : |dv| ≤ d) :
    |(u + du) * (v + dv) - u * v| ≤ 6 * d + d ^ 2 := by
  calc
    _ = |u * dv + v * du + du * dv| := by congr 1; ring
    _ ≤ |u * dv| + |v * du| + |du * dv| :=
      (abs_add_le _ _).trans (add_le_add (abs_add_le _ _) le_rfl)
    _ = |u| * |dv| + |v| * |du| + |du| * |dv| := by simp only [abs_mul]
    _ ≤ 3 * d + 3 * d + d * d := by gcongr
    _ = _ := by ring

private theorem quatTermJ_sub_row (x z : Fin 180 → ℝ) (q : Fin 144) (t : Fin 15) :
    (∑ p, |quatTermJ x q t p - quatTermJ z q t p|) ≤
      |x (quatB q t) * x (quatC q t) - z (quatB q t) * z (quatC q t)| +
      |x (quatA q t) * x (quatC q t) - z (quatA q t) * z (quatC q t)| +
      |x (quatA q t) * x (quatB q t) - z (quatA q t) * z (quatB q t)| := by
  calc
    _ ≤ ∑ p,
        (|(if p = quatA q t then x (quatB q t) * x (quatC q t) else 0) -
           (if p = quatA q t then z (quatB q t) * z (quatC q t) else 0)| +
         |(if p = quatB q t then x (quatA q t) * x (quatC q t) else 0) -
           (if p = quatB q t then z (quatA q t) * z (quatC q t) else 0)| +
         |(if p = quatC q t then x (quatA q t) * x (quatB q t) else 0) -
           (if p = quatC q t then z (quatA q t) * z (quatB q t) else 0)|) := by
      apply Finset.sum_le_sum
      intro p _
      unfold quatTermJ
      have e (a b c d e f : ℝ) : a + b + c - (d + e + f) =
          (a - d) + (b - e) + (c - f) := by ring
      rw [e]
      exact (abs_add_le _ _).trans (add_le_add (abs_add_le _ _) le_rfl)
    _ = _ := by simp [ite_sub_ite, abs_ite, Finset.sum_add_distrib]

/-- Quadratic Jacobian perturbation bound, valid for every displacement. -/
theorem quatSymJ_sub_le (Δ : Fin 180 → ℝ) :
    matInfNorm (quatSymJ (quatX₀ + Δ) - quatSymJ quatX₀) ≤
      270 * ‖Δ‖ + 45 * ‖Δ‖ ^ 2 := by
  apply (matInfNorm_le_iff _ (by positivity)).mpr
  intro q
  calc
    _ ≤ ∑ p, ∑ t, |quatTermJ (quatX₀ + Δ) q t p - quatTermJ quatX₀ q t p| := by
      apply Finset.sum_le_sum
      intro p _
      simpa only [Matrix.sub_apply, quatSymJ, ← Finset.sum_sub_distrib] using
        Finset.abs_sum_le_sum_abs (s := Finset.univ)
          (f := fun t => quatTermJ (quatX₀ + Δ) q t p - quatTermJ quatX₀ q t p)
    _ = ∑ t, ∑ p, |quatTermJ (quatX₀ + Δ) q t p - quatTermJ quatX₀ q t p| :=
      Finset.sum_comm
    _ ≤ ∑ _t : Fin 15, (3 * (6 * ‖Δ‖ + ‖Δ‖ ^ 2)) := by
      apply Finset.sum_le_sum
      intro t _
      have hb (a b : Fin 180) :
          |(quatX₀ + Δ) a * (quatX₀ + Δ) b - quatX₀ a * quatX₀ b| ≤
            6 * ‖Δ‖ + ‖Δ‖ ^ 2 :=
        pair_perturb (quatX₀_abs_le a) (quatX₀_abs_le b) (norm_nonneg _)
          (norm_le_pi_norm Δ a) (norm_le_pi_norm Δ b)
      have ht := quatTermJ_sub_row (quatX₀ + Δ) quatX₀ q t
      linarith [hb (quatB q t) (quatC q t), hb (quatA q t) (quatC q t),
        hb (quatA q t) (quatB q t)]
    _ = _ := by simp; ring

private theorem fold_range_sum (f : ℕ → ℤ) (n : ℕ) (z : ℤ) :
    (List.range n).foldl (fun acc i => acc + f i) z = z + ∑ i : Fin n, f i.val := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp [List.range_succ, List.foldl_append, ih, Fin.sum_univ_castSucc, add_assoc]

private theorem residual_eq_sum (q : Fin 144) :
    QuaternionDirectSum15.Certificate.residual q.val =
      (∑ t : Fin 15, xInt[(indices q.val t.val).1]! *
        xInt[(indices q.val t.val).2.1]! * xInt[(indices q.val t.val).2.2]!) -
      (if q.val < 64 then targets[q.val]! * dx ^ 3 else 0) := by
  unfold QuaternionDirectSum15.Certificate.residual
  rw [fold_range_sum]
  simp

private theorem jr_eq_sum (q k : Fin 144) :
    jr q.val k.val = ∑ t : Fin 15,
      (xInt[(indices q.val t.val).2.1]! * xInt[(indices q.val t.val).2.2]! *
         (rInt[(indices q.val t.val).1]!)[k.val]! +
       xInt[(indices q.val t.val).1]! * xInt[(indices q.val t.val).2.2]! *
         (rInt[(indices q.val t.val).2.1]!)[k.val]! +
       xInt[(indices q.val t.val).1]! * xInt[(indices q.val t.val).2.1]! *
         (rInt[(indices q.val t.val).2.2]!)[k.val]!) := by
  unfold jr
  simp only [add_assoc]
  rw [fold_range_sum]
  simp

private theorem defect_eq_sum (q : Fin 144) :
    defect q.val = ∑ k : Fin 144,
      |(if q.val = k.val then dx ^ 2 * dr else 0) - jr q.val k.val| := by
  unfold defect
  rw [fold_range_sum]
  simp

/-- The executable sparse product agrees with the analytic Jacobian product. -/
theorem quatSymJ_mul_quatR (q k : Fin 144) :
    (quatSymJ quatX₀ * quatR) q k = (jr q.val k.val : ℝ) / ((dx : ℝ)^2 * dr) := by
  have hm := quatSymJ_mulVec quatX₀ (fun p => quatR p k) q
  change (quatSymJ quatX₀).mulVec (fun p => quatR p k) q = _
  rw [hm, jr_eq_sum]
  push_cast
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro t _
  simp only [quatX₀, quatR, quatA, quatB, quatC]
  simp only [dx, dr]
  ring

/-- The integer residual represents the real polynomial residual exactly. -/
theorem quatSymF_quatX₀ (q : Fin 144) :
    quatSymF quatX₀ q = (QuaternionDirectSum15.Certificate.residual q.val : ℝ) / (dx : ℝ)^3 := by
  rw [quatSymF_eq, residual_eq_sum]
  push_cast
  rw [sub_div, Finset.sum_div]
  have hs : (∑ t, quatX₀ (quatA q t) * quatX₀ (quatB q t) * quatX₀ (quatC q t)) =
      ∑ t : Fin 15,
        (xInt[(indices q.val t.val).1]! : ℝ) *
          xInt[(indices q.val t.val).2.1]! * xInt[(indices q.val t.val).2.2]! / (dx : ℝ)^3 := by
    apply Finset.sum_congr rfl
    intro t _
    simp only [quatX₀, quatA, quatB, quatC]
    ring
  rw [hs]
  congr 1
  split_ifs <;> simp [dx]


private theorem residual_bound (i : Fin 144) : |QuaternionDirectSum15.Certificate.residual i.val| ≤ 5000000000000000000000000 := by
  have h := i.isLt
  by_cases h0 : i.val < 12
  · have e : i.val = 0 + (i.val - 0) := by omega
    rw [e]
    exact residual_chunk_0 ⟨i.val - 0, by omega⟩
  by_cases h1 : i.val < 24
  · have e : i.val = 12 + (i.val - 12) := by omega
    rw [e]
    exact residual_chunk_1 ⟨i.val - 12, by omega⟩
  by_cases h2 : i.val < 36
  · have e : i.val = 24 + (i.val - 24) := by omega
    rw [e]
    exact residual_chunk_2 ⟨i.val - 24, by omega⟩
  by_cases h3 : i.val < 48
  · have e : i.val = 36 + (i.val - 36) := by omega
    rw [e]
    exact residual_chunk_3 ⟨i.val - 36, by omega⟩
  by_cases h4 : i.val < 60
  · have e : i.val = 48 + (i.val - 48) := by omega
    rw [e]
    exact residual_chunk_4 ⟨i.val - 48, by omega⟩
  by_cases h5 : i.val < 72
  · have e : i.val = 60 + (i.val - 60) := by omega
    rw [e]
    exact residual_chunk_5 ⟨i.val - 60, by omega⟩
  by_cases h6 : i.val < 84
  · have e : i.val = 72 + (i.val - 72) := by omega
    rw [e]
    exact residual_chunk_6 ⟨i.val - 72, by omega⟩
  by_cases h7 : i.val < 96
  · have e : i.val = 84 + (i.val - 84) := by omega
    rw [e]
    exact residual_chunk_7 ⟨i.val - 84, by omega⟩
  by_cases h8 : i.val < 108
  · have e : i.val = 96 + (i.val - 96) := by omega
    rw [e]
    exact residual_chunk_8 ⟨i.val - 96, by omega⟩
  by_cases h9 : i.val < 120
  · have e : i.val = 108 + (i.val - 108) := by omega
    rw [e]
    exact residual_chunk_9 ⟨i.val - 108, by omega⟩
  by_cases h10 : i.val < 132
  · have e : i.val = 120 + (i.val - 120) := by omega
    rw [e]
    exact residual_chunk_10 ⟨i.val - 120, by omega⟩
  have e : i.val = 132 + (i.val - 132) := by omega
  rw [e]
  exact residual_chunk_11 ⟨i.val - 132, by omega⟩

private theorem inverse_bound (i : Fin 180) : inverseRowNorm i.val ≤ 148000000 := by
  have h := i.isLt
  by_cases h0 : i.val < 12
  · have e : i.val = 0 + (i.val - 0) := by omega
    rw [e]
    exact inverse_chunk_0 ⟨i.val - 0, by omega⟩
  by_cases h1 : i.val < 24
  · have e : i.val = 12 + (i.val - 12) := by omega
    rw [e]
    exact inverse_chunk_1 ⟨i.val - 12, by omega⟩
  by_cases h2 : i.val < 36
  · have e : i.val = 24 + (i.val - 24) := by omega
    rw [e]
    exact inverse_chunk_2 ⟨i.val - 24, by omega⟩
  by_cases h3 : i.val < 48
  · have e : i.val = 36 + (i.val - 36) := by omega
    rw [e]
    exact inverse_chunk_3 ⟨i.val - 36, by omega⟩
  by_cases h4 : i.val < 60
  · have e : i.val = 48 + (i.val - 48) := by omega
    rw [e]
    exact inverse_chunk_4 ⟨i.val - 48, by omega⟩
  by_cases h5 : i.val < 72
  · have e : i.val = 60 + (i.val - 60) := by omega
    rw [e]
    exact inverse_chunk_5 ⟨i.val - 60, by omega⟩
  by_cases h6 : i.val < 84
  · have e : i.val = 72 + (i.val - 72) := by omega
    rw [e]
    exact inverse_chunk_6 ⟨i.val - 72, by omega⟩
  by_cases h7 : i.val < 96
  · have e : i.val = 84 + (i.val - 84) := by omega
    rw [e]
    exact inverse_chunk_7 ⟨i.val - 84, by omega⟩
  by_cases h8 : i.val < 108
  · have e : i.val = 96 + (i.val - 96) := by omega
    rw [e]
    exact inverse_chunk_8 ⟨i.val - 96, by omega⟩
  by_cases h9 : i.val < 120
  · have e : i.val = 108 + (i.val - 108) := by omega
    rw [e]
    exact inverse_chunk_9 ⟨i.val - 108, by omega⟩
  by_cases h10 : i.val < 132
  · have e : i.val = 120 + (i.val - 120) := by omega
    rw [e]
    exact inverse_chunk_10 ⟨i.val - 120, by omega⟩
  by_cases h11 : i.val < 144
  · have e : i.val = 132 + (i.val - 132) := by omega
    rw [e]
    exact inverse_chunk_11 ⟨i.val - 132, by omega⟩
  by_cases h12 : i.val < 156
  · have e : i.val = 144 + (i.val - 144) := by omega
    rw [e]
    exact inverse_chunk_12 ⟨i.val - 144, by omega⟩
  by_cases h13 : i.val < 168
  · have e : i.val = 156 + (i.val - 156) := by omega
    rw [e]
    exact inverse_chunk_13 ⟨i.val - 156, by omega⟩
  have e : i.val = 168 + (i.val - 168) := by omega
  rw [e]
  exact inverse_chunk_14 ⟨i.val - 168, by omega⟩

/-- Uniform residual bound in the real sup norm. -/
theorem quatSymF_norm_le : ‖quatSymF quatX₀‖ ≤ (1 : ℝ) / 200000000000 := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num)).mpr
  intro q
  rw [Real.norm_eq_abs, quatSymF_quatX₀]
  have h : |(QuaternionDirectSum15.Certificate.residual q.val : ℝ)| ≤ 5000000000000000000000000 := by
    exact_mod_cast residual_bound q
  rw [abs_div]
  norm_num [dx]
  linarith

private theorem jrFast_eq_jr (row : Fin 144) (col : Nat) :
    jrFast row.val col = jr row.val col := by
  unfold jrFast jr
  apply List.foldl_ext
  intro acc t ht
  have h := quat_indices_lt row ⟨t, List.mem_range.mp ht⟩
  rcases hi : indices row.val t with ⟨a, b, c⟩
  simp only [hi] at h ⊢
  rw [rAt_eq ⟨a, h.1⟩ col, rAt_eq ⟨b, h.2.1⟩ col, rAt_eq ⟨c, h.2.2⟩ col,
    xAt_eq ⟨a, h.1⟩, xAt_eq ⟨b, h.2.1⟩, xAt_eq ⟨c, h.2.2⟩]

private theorem alphaRowInt_eq (row : Fin 144) : alphaRowInt row.val = defect row.val := by
  unfold alphaRowInt defect
  apply List.foldl_ext
  intro acc col _
  rw [jrFast_eq_jr row col]

private theorem array_fold_abs (a : Array ℤ) (z : ℤ) :
    a.foldl (fun acc val => acc + |val|) z = z + ∑ i : Fin a.size, |a[i.val]| := by
  have hl (l : List ℤ) (z : ℤ) :
      l.foldl (fun acc val => acc + |val|) z = z + (l.map abs).sum := by
    induction l generalizing z with
    | nil => simp
    | cons v l ih => simp [ih, add_assoc]
  rw [← Array.foldl_toList, hl]
  have ht : a.toList = List.ofFn (fun i : Fin a.size => a[i.val]) := by
    rw [← Array.toList_ofFn, Array.ofFn_getElem]
  rw [ht, List.map_ofFn, List.sum_ofFn]
  rfl

private theorem inverseRowNorm_eq (p : Fin 180) :
    inverseRowNorm p.val = ∑ q : Fin 144, |(rInt[p.val]!)[q.val]!| := by
  unfold inverseRowNorm
  rw [array_fold_abs]
  simp only [zero_add]
  have hs := dimensions.2.2 p
  generalize ha : rInt[p.val]! = a at hs ⊢
  rw [← hs]
  apply Finset.sum_congr rfl
  intro q _
  simp

/-- Real matrix norm bound for the approximate right inverse. -/
theorem quatR_norm_le : matInfNorm quatR ≤ 148 := by
  apply (matInfNorm_le_iff _ (by norm_num)).mpr
  intro p
  have h : (∑ q : Fin 144, |((rInt[p.val]!)[q.val]! : ℝ)|) ≤ 148000000 := by
    exact_mod_cast (inverseRowNorm_eq p ▸ inverse_bound p)
  simp only [quatR, abs_div, dr, Int.cast_ofNat, ← Finset.sum_div]
  norm_num only [show |(1000000 : ℝ)| = 1000000 by norm_num]
  linarith

private theorem quatDefect_entry (q k : Fin 144) :
    (1 - quatSymJ quatX₀ * quatR : Matrix (Fin 144) (Fin 144) ℝ) q k =
      (((if q.val = k.val then dx^2 * dr else 0) - jr q.val k.val : ℤ) : ℝ) /
        ((dx : ℝ)^2 * dr) := by
  simp only [Matrix.sub_apply, quatSymJ_mul_quatR]
  push_cast
  by_cases h : q = k
  · subst k
    simp [dx, dr]
    ring
  · have hv : q.val ≠ k.val := fun he => h (Fin.ext he)
    simp [h, hv, neg_div]

private theorem quatDefect_norm_le
    (hb : ∀ q : Fin 144, defect q.val ≤ 400000000000000000000000000) :
    matInfNorm (1 - quatSymJ quatX₀ * quatR) ≤ (1 : ℝ) / 2500 := by
  apply (matInfNorm_le_iff _ (by norm_num)).mpr
  intro q
  have hs : (∑ k : Fin 144,
      |(((if q.val = k.val then dx^2 * dr else 0) - jr q.val k.val : ℤ) : ℝ)|) =
      (defect q.val : ℝ) := by
    rw [defect_eq_sum]
    push_cast
    rfl
  simp_rw [quatDefect_entry, abs_div]
  rw [← Finset.sum_div, hs]
  have h : (defect q.val : ℝ) ≤ 400000000000000000000000000 := by
    exact_mod_cast hb q
  norm_num [dx, dr]
  linarith

/-- Kernel-certified bound for the analytic inverse defect. -/
theorem quatSymJ_alpha_le :
    matInfNorm (1 - quatSymJ quatX₀ * quatR) ≤ (1 : ℝ) / 2500 := by
  apply quatDefect_norm_le
  intro q
  rw [← alphaRowInt_eq q]
  exact defect_bound q

/-- The rational Krawczyk certificate supplies an exact real root. -/
theorem exists_quatSymF_root : ∃ x : Fin 180 → ℝ, quatSymF x = 0 := by
  obtain ⟨y, _, hy, _, _⟩ := exists_root_and_surjective_rat
    quatSymF quatSymJ quatX₀ quatR
    (1 / 200000000000) (1 / 2500) 148 270 45 (1 / 100000000000)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    hasStrictFDerivAt_quatSymF
    (by simpa using quatSymF_norm_le)
    (by simpa using quatSymJ_alpha_le)
    (by simpa using quatR_norm_le)
    (fun Δ _ => by simpa using quatSymJ_sub_le Δ)
    (by norm_num) (by norm_num)
  exact ⟨quatX₀ + quatR.mulVec y, hy⟩

/-- Unconditional fifteen-term upper bound for the quaternion block tensor. -/
theorem quatDirectSumTensor_hasRankLe_15 : HasRankLe quatDirectSumTensor 15 := by
  obtain ⟨x, hx⟩ := exists_quatSymF_root
  exact quatDirectSumTensor_hasRankLe_of_root x hx

/-- Unconditional quaternion shared-slice direct-sum nonadditivity. -/
theorem real_quaternion_directSum_nonadditive :
    HasRankLe quatDirectSumTensor 15 ∧
    HasRankLe quatMulTensor 8 ∧ ¬ HasRankLe quatMulTensor 7 ∧
    HasRankLe quatMulTensorOp 8 ∧ ¬ HasRankLe quatMulTensorOp 7 := by
  obtain ⟨x, hx⟩ := exists_quatSymF_root
  exact real_quaternion_directSum_nonadditive_of_root x hx

end OctonionTensorRank
