module

public import OctonionTensorRank.TauOctonionRank13Hermitian
import Mathlib.Tactic

/-! The elementary real collinearity step for a polar spinor. -/

@[expose] public section

namespace OctonionTensorRank.Rank13Hermitian

theorem cross_scale_right {R : Type*} [CommRing R]
    (v w : Fin 3 → R) (c : R) (j : Fin 3) :
    cross3 v (fun k => c * w k) j = c * cross3 v w j := by
  fin_cases j <;> dsimp [cross3] <;> ring

theorem cross_triple {R : Type*} [CommRing R]
    (v a b : Fin 3 → R) (j : Fin 3) :
    cross3 v (cross3 a b) j = a j * dot3 v b - b j * dot3 v a := by
  fin_cases j <;> dsimp [cross3, dot3] <;> ring

/-- A real polar vector is also orthogonal to the conjugate null vector. -/
theorem polar_conjugate {v : Fin 3 → ℝ} {p q : ℂ}
    (h : dot3 (fun j => (v j : ℂ)) (N p q) = 0) :
    dot3 (fun j => (v j : ℂ)) (fun j => star (N p q j)) = 0 := by
  simpa [dot3] using congrArg star h

/-- The vector triple-product identity forces the real cross product to vanish. -/
theorem polar_cross {v : Fin 3 → ℝ} {p q : ℂ}
    (hs : p ≠ 0 ∨ q ≠ 0)
    (hn : dot3 (fun j => (v j : ℂ)) (N p q) = 0) :
    cross3 v (V p q) = 0 := by
  have hb := polar_conjugate hn
  have hsig : (2 * (sigma p q : ℂ)) ≠ 0 := by
    exact mul_ne_zero (by norm_num) (Complex.ofReal_ne_zero.mpr (ne_of_gt (sigma_pos hs)))
  funext j
  have hh := congrArg (fun w => cross3 (fun k => (v k : ℂ)) w j)
    (funext (spinor_cross p q))
  rw [cross_scale_right, cross_scale_right, cross_triple, hn, hb] at hh
  simp only [mul_zero, sub_self] at hh
  have hz := (mul_eq_zero.mp hh.symm).resolve_left hsig
  have hr := congrArg Complex.re hz
  fin_cases j <;> simpa [cross3, Complex.mul_re] using hr

/-- A nonzero real vector with zero cross product gives an explicit scalar ratio. -/
theorem collinear_of_cross_zero {v w : Fin 3 → ℝ} (hw : w ≠ 0)
    (hc : cross3 v w = 0) : ∃ t : ℝ, v = fun j => t * w j := by
  have he : ∃ j, w j ≠ 0 := by
    by_contra hn
    push Not at hn
    exact hw (funext hn)
  obtain ⟨j, hj⟩ := he
  have hh : ∀ i j, v i * w j = v j * w i := by
    intro i j
    have h₀ := congrFun hc 0
    have h₁ := congrFun hc 1
    have h₂ := congrFun hc 2
    fin_cases i <;> fin_cases j <;> simp [cross3] at * <;> linarith
  refine ⟨v j / w j, ?_⟩
  funext i
  rw [div_mul_eq_mul_div]
  exact (eq_div_iff hj).mpr (hh i j)

/-- At a nonzero real polar vector, the collinearity scalar is nonzero as well. -/
theorem polar_collinear {v : Fin 3 → ℝ} {p q : ℂ} (hv : v ≠ 0)
    (hs : p ≠ 0 ∨ q ≠ 0)
    (hn : dot3 (fun j => (v j : ℂ)) (N p q) = 0) :
    ∃ t : ℝ, t ≠ 0 ∧ v = fun j => t * V p q j := by
  obtain ⟨t, ht⟩ := collinear_of_cross_zero (V_ne_zero hs) (polar_cross hs hn)
  refine ⟨t, ?_, ht⟩
  intro hz
  apply hv
  rw [ht]
  funext j
  simp [hz]

theorem Vc_conjugate (p q : ℂ) :
    Vc p q (star p) (star q) = fun j => (V p q j : ℂ) := by
  funext j
  fin_cases j <;> apply Complex.ext <;>
    simp [Vc, V, pow_succ, Complex.mul_re, Complex.mul_im] <;> ring

theorem sigma_conjugate (p q : ℂ) :
    p * star p + q * star q = (sigma p q : ℂ) := by
  apply Complex.ext <;>
    simp [sigma, pow_succ, Complex.mul_re, Complex.mul_im] <;> ring

theorem ofReal_anm (x y z : ℝ) :
    (anm x y z : ℂ) = anm (x : ℂ) (y : ℂ) (z : ℂ) := by
  push_cast [anm]
  ring

theorem ofReal_janm (x y z : ℝ) :
    (janm x y z : ℂ) = janm (x : ℂ) (y : ℂ) (z : ℂ) := by
  push_cast [janm]
  ring

/-- Specialization of the exact independent-variable conversion to a genuine spinor. -/
theorem hermitian_anm (p q : ℂ) :
    (spatialA (N p q 0) (N p q 1) (N p q 2) *
      spatialNu (N p q 0) (N p q 1) (N p q 2)) *
      star (spatialMu (N p q 0) (N p q 1) (N p q 2)) =
        (anm (V p q 0) (V p q 1) (V p q 2) : ℂ) +
          Complex.I * (sigma p q : ℂ) * (janm (V p q 0) (V p q 1) (V p q 2) : ℂ) := by
  have hm : spatialMu (Nc (star p) (star q) 0) (Nc (star p) (star q) 1)
      (Nc (star p) (star q) 2) =
      star (spatialMu (N p q 0) (N p q 1) (N p q 2)) := by
    simp [spatialMu, Nc, N]
  have h := hermitian_anm_independent p q (star p) (star q)
  rw [hm, Vc_conjugate, sigma_conjugate] at h
  rw [ofReal_anm, ofReal_janm]
  exact h

end OctonionTensorRank.Rank13Hermitian
