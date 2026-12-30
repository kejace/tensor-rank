module

public import MaxrankRdzAsymptotics.MaxRank999Le40X
public import MaxrankRdzAsymptotics.RdzCertBridge
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999Le40
open TensorRankCore TensorRankCore.Krawczyk
open scoped BigOperators

noncomputable def x0 (p : Fin 1080) : ℝ := (X p : ℝ) / 10^11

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
  sumInt (fun t => X (t*9+q/81) * X (360+t*9+q/9%9) * X (720+t*9+q%9)) 40

theorem output_coords : ∀ q : Fin 729,
    (q.val % 81 / 9 = q.val / 9 % 9) ∧ (q.val % 81 % 9 = q.val % 9) := by
  decide +kernel

theorem residual_eval (q : Fin 729) :
    tensorPhi (a := 9) (b := 9) (c := 9) (r := 40) x0 q =
      (residual q : ℝ) / 10^33 := by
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

theorem x_bound : ∀ p : Fin 1080, (X p).natAbs ≤ 10^11 := by
  decide +kernel

theorem x0_bound (p : Fin 1080) : |x0 p| ≤ 1 := by
  have h := (Nat.cast_le (α := ℝ)).mpr (x_bound p)
  norm_num only [Nat.cast_natAbs, Int.cast_abs, Nat.cast_pow, Nat.cast_ofNat] at h
  rw [x0, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 10^11)]
  apply (div_le_iff₀ (by norm_num)).mpr
  norm_num
  exact h

theorem residual_norm_bound
    (residual_bound : ∀ q : Fin 729, (residual q).natAbs ≤ 12000000000000000000000) :
    ‖tensorPhi (a := 9) (b := 9) (c := 9) (r := 40) x0‖ ≤ ((12/10^12 : ℚ) : ℝ) := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num)).mpr
  intro q
  rw [Real.norm_eq_abs, residual_eval, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 10^33)]
  apply (div_le_iff₀ (by norm_num)).mpr
  have h := (Nat.cast_le (α := ℝ)).mpr (residual_bound q)
  norm_num only [Nat.cast_natAbs, Int.cast_abs, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] at h
  norm_num at ⊢ h
  exact h

theorem cOne_bound : tensorC₁ (a := 9) (b := 9) (c := 9) (r := 40) x0 ≤ 240 := by
  have h (f : Fin 9 → Fin 40 → Fin 1080) :
      matInfNorm (fun i t => x0 (f i t)) ≤ 40 := by
    apply (matInfNorm_le_iff _ (by norm_num)).mpr
    intro i
    calc
      _ ≤ ∑ _t : Fin 40, (1 : ℝ) := Finset.sum_le_sum (fun t _ => x0_bound _)
      _ = 40 := by simp
  unfold tensorC₁
  have hu := h (fun i t => tensorInEquiv 9 9 9 40 (.inl (t,i)))
  have hv := h (fun j t => tensorInEquiv 9 9 9 40 (.inr (.inl (t,j))))
  have hw := h (fun k t => tensorInEquiv 9 9 9 40 (.inr (.inr (t,k))))
  linarith

end MaxrankRdzAsymptotics.Cert999Le40
