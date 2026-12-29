module

public import OctonionTensorRank.TauOctonionRank13Polar
import Mathlib.Tactic

/-! Real covectors and the elementary quadratic chart for polar spinors. -/

@[expose] public section

namespace OctonionTensorRank.Rank13Hermitian

set_option maxHeartbeats 0

noncomputable def spinorA (p q : ℂ) : ℂ := spatialA (N p q 0) (N p q 1) (N p q 2)
noncomputable def spinorB (p q : ℂ) : ℂ := spatialB (N p q 0) (N p q 1) (N p q 2)
noncomputable def spinorNu (p q : ℂ) : ℂ := spatialNu (N p q 0) (N p q 1) (N p q 2)
noncomputable def spinorMu (p q : ℂ) : ℂ := spatialMu (N p q 0) (N p q 1) (N p q 2)

noncomputable def phi (p q : ℂ) : Fin 5 → ℂ :=
  ![spinorA p q ^ 2 * spinorNu p q,
    spinorA p q * spinorB p q * spinorNu p q,
    spinorB p q ^ 2 * spinorNu p q,
    spinorA p q * spinorMu p q, spinorB p q * spinorMu p q]

noncomputable def kappa (v : Fin 3 → ℝ) : Fin 5 → ℝ :=
  let r := ba (v 0) (v 1) (v 2) / aa (v 0) (v 1) (v 2)
  let u := anm (v 0) (v 1) (v 2) /
    (aa (v 0) (v 1) (v 2) * nn (v 0) (v 1) (v 2))
  ![1, r, r ^ 2, u, r * u]

/-- Conjugating the mixed Hermitian identity recovers the second real ratio. -/
theorem hermitian_ratios {a b n m : ℂ} {A B N M : ℝ}
    (hA : A ≠ 0) (hN : N ≠ 0)
    (ha : a * star a = (A : ℂ)) (hn : n * star n = (N : ℂ))
    (hb : b * star a = (B : ℂ)) (hm : (a * n) * star m = (M : ℂ)) :
    a ≠ 0 ∧ n ≠ 0 ∧ b = (B / A : ℝ) * a ∧ m = (M / (A * N) : ℝ) * (a * n) := by
  have ha0 : a ≠ 0 := by
    intro h
    apply hA
    exact Complex.ofReal_injective (by simpa [h] using ha.symm)
  have hn0 : n ≠ 0 := by
    intro h
    apply hN
    exact Complex.ofReal_injective (by simpa [h] using hn.symm)
  refine ⟨ha0, hn0, ?_, ?_⟩
  · apply mul_right_cancel₀ (star_ne_zero.mpr ha0)
    push_cast
    rw [mul_assoc, ha]
    simpa [div_eq_mul_inv, hA] using hb
  · have hc := congrArg star hm
    simp only [star_mul, Complex.star_def, Complex.conj_ofReal] at hc
    apply mul_left_cancel₀ (mul_ne_zero (star_ne_zero.mpr ha0) (star_ne_zero.mpr hn0))
    push_cast
    calc
      (star a * star n) * m = (M : ℂ) := by simpa [mul_comm, mul_left_comm] using hc
      _ = (star a * star n) * ((M / (A * N) : ℂ) * (a * n)) := by
        have hprod : (star a * star n) * (a * n) = (A : ℂ) * (N : ℂ) := by
          calc
            _ = (a * star a) * (n * star n) := by ring
            _ = _ := by rw [ha, hn]
        calc
          _ = (M / (A * N) : ℂ) * ((A : ℂ) * (N : ℂ)) := by field_simp
          _ = _ := by rw [← hprod]; ring

theorem ofReal_aa (x y z : ℝ) :
    ((aa x y z : ℝ) : ℂ) = aa (x : ℂ) (y : ℂ) (z : ℂ) := by
  push_cast [aa]
  ring

theorem ofReal_nn (x y z : ℝ) :
    ((nn x y z : ℝ) : ℂ) = nn (x : ℂ) (y : ℂ) (z : ℂ) := by
  push_cast [nn]
  ring

theorem ofReal_ba (x y z : ℝ) :
    ((ba x y z : ℝ) : ℂ) = ba (x : ℂ) (y : ℂ) (z : ℂ) := by
  push_cast [ba]
  ring

theorem ofReal_jba (x y z : ℝ) :
    ((jba x y z : ℝ) : ℂ) = jba (x : ℂ) (y : ℂ) (z : ℂ) := by
  push_cast [jba]
  ring

theorem ofReal_anm_real (x y z : ℝ) :
    ((anm x y z : ℝ) : ℂ) = anm (x : ℂ) (y : ℂ) (z : ℂ) := by
  push_cast [anm]
  ring

theorem ofReal_janm_real (x y z : ℝ) :
    ((janm x y z : ℝ) : ℂ) = janm (x : ℂ) (y : ℂ) (z : ℂ) := by
  push_cast [janm]
  ring

/-- The rational covector is invariant under nonzero real scaling. -/
theorem kappa_homogeneous (v : Fin 3 → ℝ) {t : ℝ} (ht : t ≠ 0) :
    kappa (fun j => t * v j) = kappa v := by
  funext j
  fin_cases j <;> simp only [kappa, aa_homogeneous, nn_homogeneous,
    ba_homogeneous, anm_homogeneous] <;>
    field_simp [ht]

/-- The Hermitian identities identify all five coordinates at a spinor vector. -/
theorem node_covector_at_V (p q : ℂ)
    (hA : 0 < aa (V p q 0) (V p q 1) (V p q 2))
    (hN : 0 < nn (V p q 0) (V p q 1) (V p q 2))
    (hB : jba (V p q 0) (V p q 1) (V p q 2) = 0)
    (hM : janm (V p q 0) (V p q 1) (V p q 2) = 0) :
    spinorA p q ≠ 0 ∧ spinorNu p q ≠ 0 ∧
      ∀ j, phi p q j = (spinorA p q ^ 2 * spinorNu p q) * (kappa (V p q) j : ℂ) := by
  have hb : spinorB p q * star (spinorA p q) =
      ((ba (V p q 0) (V p q 1) (V p q 2) : ℝ) : ℂ) := by
    simpa only [← ofReal_ba, ← ofReal_jba, hB, Complex.ofReal_zero, mul_zero,
      add_zero, spinorA, spinorB] using hermitian_ba p q
  have hm : (spinorA p q * spinorNu p q) * star (spinorMu p q) =
      ((anm (V p q 0) (V p q 1) (V p q 2) : ℝ) : ℂ) := by
    simpa only [← ofReal_anm_real, ← ofReal_janm_real, hM, Complex.ofReal_zero, mul_zero,
      add_zero, spinorA, spinorNu, spinorMu] using hermitian_anm p q
  obtain ⟨ha0, hn0, hb', hm'⟩ := hermitian_ratios (ne_of_gt hA) (ne_of_gt hN)
    (by simpa only [ofReal_aa, spinorA] using hermitian_aa p q)
    (by simpa only [ofReal_nn, spinorNu] using hermitian_nn p q) hb hm
  refine ⟨ha0, hn0, ?_⟩
  intro j
  fin_cases j <;> simp [phi, kappa, hb', hm'] <;> ring

/-- At every polar spinor of a positive real node, the scroll covector is real
up to the explicit nonzero scalar `a²ν`. -/
theorem node_covector {v : Fin 3 → ℝ} {p q : ℂ}
    (hA : 0 < aa (v 0) (v 1) (v 2)) (hN : 0 < nn (v 0) (v 1) (v 2))
    (hB : jba (v 0) (v 1) (v 2) = 0) (hM : janm (v 0) (v 1) (v 2) = 0)
    (hs : p ≠ 0 ∨ q ≠ 0)
    (hp : dot3 (fun j => (v j : ℂ)) (N p q) = 0) :
    spinorA p q ≠ 0 ∧ spinorNu p q ≠ 0 ∧
      spinorA p q ^ 2 * spinorNu p q ≠ 0 ∧
      ∀ j, phi p q j = (spinorA p q ^ 2 * spinorNu p q) * (kappa v j : ℂ) := by
  have hv : v ≠ 0 := by
    intro he
    simp [he, aa] at hA
  obtain ⟨t, ht, he⟩ := polar_collinear hv hs hp
  rw [he] at hA hN hB hM ⊢
  simp only [aa_homogeneous] at hA
  simp only [nn_homogeneous] at hN
  simp only [jba_homogeneous] at hB
  simp only [janm_homogeneous] at hM
  have ht4 : 0 < t ^ 4 := by positivity
  have hAV := (mul_pos_iff_of_pos_left ht4).mp hA
  have hNV := (mul_pos_iff_of_pos_left ht4).mp hN
  have hBV := (mul_eq_zero.mp hB).resolve_left (pow_ne_zero 3 ht)
  have hMV := (mul_eq_zero.mp hM).resolve_left (pow_ne_zero 7 ht)
  obtain ⟨ha0, hn0, hphi⟩ := node_covector_at_V p q hAV hNV hBV hMV
  rw [kappa_homogeneous (V p q) ht]
  exact ⟨ha0, hn0, mul_ne_zero (pow_ne_zero 2 ha0) hn0, hphi⟩

/-- The chart denominator and its antipodal companion both exclude zero. -/
theorem polar_endpoints_ne_zero (x y : ℝ) (hxy : 0 < x ^ 2 + y ^ 2) :
    (x : ℂ) + Complex.I * (y : ℂ) ≠ 0 ∧
      -(x : ℂ) + Complex.I * (y : ℂ) ≠ 0 := by
  constructor <;> intro h <;>
    have hr := congrArg Complex.re h <;>
    have hi := congrArg Complex.im h <;>
    simp at hr hi <;> nlinarith

/-- The two polar roots are given by real square roots of the squared length. -/
theorem polar_two_roots (v : Fin 3 → ℝ) (hxy : 0 < v 0 ^ 2 + v 1 ^ 2) :
    ∃ r s : ℂ, r ≠ s ∧
      dot3 (fun j => (v j : ℂ)) (N r 1) = 0 ∧
      dot3 (fun j => (v j : ℂ)) (N s 1) = 0 := by
  let d := v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2
  have hd : 0 < d := by dsimp [d]; nlinarith [sq_nonneg (v 2)]
  have hw : Real.sqrt d ^ 2 = d := Real.sq_sqrt hd.le
  have hwpos : 0 < Real.sqrt d := Real.sqrt_pos.mpr hd
  have ha := (polar_endpoints_ne_zero (v 0) (v 1) hxy).1
  let r : ℂ := ((v 2 : ℂ) + (Real.sqrt d : ℂ)) /
    ((v 0 : ℂ) + Complex.I * (v 1 : ℂ))
  let s : ℂ := ((v 2 : ℂ) - (Real.sqrt d : ℂ)) /
    ((v 0 : ℂ) + Complex.I * (v 1 : ℂ))
  refine ⟨r, s, ?_, ?_, ?_⟩
  · intro he
    have he' := (div_left_inj₀ ha).mp he
    have hr := congrArg Complex.re he'
    simp only [Complex.add_re, Complex.sub_re, Complex.ofReal_re] at hr
    linarith
  · dsimp [r, dot3, N]
    field_simp
    apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im, pow_succ] <;>
      (first | linear_combination (v 0) * hw | linear_combination (v 1) * hw)
  · dsimp [s, dot3, N]
    field_simp
    apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im, pow_succ] <;>
      (first | linear_combination (v 0) * hw | linear_combination (v 1) * hw)

end OctonionTensorRank.Rank13Hermitian
