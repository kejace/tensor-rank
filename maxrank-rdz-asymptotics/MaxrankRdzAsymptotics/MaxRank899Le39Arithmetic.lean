module

public import MaxrankRdzAsymptotics.MaxRank899Le39X
public import MaxrankRdzAsymptotics.RdzCertBridge
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert899
open TensorRankCore TensorRankCore.Krawczyk
open scoped BigOperators

noncomputable def x0 (p : Fin 1014) : ℝ := (X p : ℝ) / 10^12

theorem sumInt_cast (f : Nat → Int) (n : Nat) :
    ((sumInt f n : Int) : ℝ) = ∑ t : Fin n, (f t : ℝ) := by
  induction n with
  | zero => simp [sumInt]
  | succ n ih => simp [sumInt, Fin.sum_univ_castSucc, ih]

theorem sumNat_cast (f : Nat → Nat) (n : Nat) :
    ((sumNat f n : Nat) : ℝ) = ∑ t : Fin n, (f t : ℝ) := by
  induction n with
  | zero => simp [sumNat]
  | succ n ih => simp [sumNat, Fin.sum_univ_castSucc, ih]

def residual (q : Nat) : Int :=
  sumInt (fun t => X (t*8+q/81) * X (312+t*9+q/9%9) * X (663+t*9+q%9)) 39

theorem output_coords : ∀ q : Fin 648,
    (q.val % 81 / 9 = q.val / 9 % 9) ∧ (q.val % 81 % 9 = q.val % 9) := by
  decide +kernel

theorem residual_eval (q : Fin 648) :
    tensorPhi (a := 8) (b := 9) (c := 9) (r := 39) x0 q =
      (residual q : ℝ) / 10^36 := by
  unfold tensorPhi residual
  rw [sumInt_cast, Finset.sum_div]
  apply Finset.sum_congr rfl
  intro t _
  simp [x0, tensorOutEquiv, tensorInEquiv, finProdFinEquiv, finSumFinEquiv,
    (output_coords q).1, (output_coords q).2, Nat.add_comm, Nat.add_left_comm,
    Nat.add_assoc, Nat.mul_comm]
  ring

set_option maxRecDepth 16384
set_option maxHeartbeats 0

theorem x_bound : ∀ p : Fin 1014, (X p).natAbs ≤ 10^12 := by
  decide +kernel

theorem x0_bound (p : Fin 1014) : |x0 p| ≤ 1 := by
  have h := (Nat.cast_le (α := ℝ)).mpr (x_bound p)
  norm_num only [Nat.cast_natAbs, Int.cast_abs, Nat.cast_pow, Nat.cast_ofNat] at h
  rw [x0, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 10^12)]
  apply (div_le_iff₀ (by norm_num)).mpr
  norm_num
  exact h

theorem residual_norm_bound
    (residual_bound : ∀ q : Fin 648, (residual q).natAbs ≤ 11*10^23) :
    ‖tensorPhi (a := 8) (b := 9) (c := 9) (r := 39) x0‖ ≤ ((11/10^13 : ℚ) : ℝ) := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num)).mpr
  intro q
  rw [Real.norm_eq_abs, residual_eval, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 10^36)]
  apply (div_le_iff₀ (by norm_num)).mpr
  have h := (Nat.cast_le (α := ℝ)).mpr (residual_bound q)
  norm_num only [Nat.cast_natAbs, Int.cast_abs, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] at h
  norm_num at ⊢ h
  exact h

theorem cOne_bound : tensorC₁ (a := 8) (b := 9) (c := 9) (r := 39) x0 ≤ 234 := by
  have h {n : Nat} (f : Fin n → Fin 39 → Fin 1014) :
      matInfNorm (fun i t => x0 (f i t)) ≤ 39 := by
    apply (matInfNorm_le_iff _ (by norm_num)).mpr
    intro i
    calc
      _ ≤ ∑ _t : Fin 39, (1 : ℝ) := Finset.sum_le_sum (fun t _ => x0_bound _)
      _ = 39 := by simp
  unfold tensorC₁
  have hu := h (fun i t => tensorInEquiv 8 9 9 39 (.inl (t,i)))
  have hv := h (fun j t => tensorInEquiv 8 9 9 39 (.inr (.inl (t,j))))
  have hw := h (fun k t => tensorInEquiv 8 9 9 39 (.inr (.inr (t,k))))
  linarith

end MaxrankRdzAsymptotics.Cert899
