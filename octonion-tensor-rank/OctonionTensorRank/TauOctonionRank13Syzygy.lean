module

public import OctonionTensorRank.TauOctonionRank13Forms
public import OctonionTensorRank.TauOctonionRank13Bridge
import Mathlib.Tactic

/-! Evaluation and endpoint division of the four exact cubic syzygies. -/

@[expose] public section

namespace OctonionTensorRank.Rank13Hermitian

set_option maxHeartbeats 0
set_option maxRecDepth 4096

noncomputable def syzygyEval (a : Fin 4) (p q : ℂ) (j : Fin 5) : ℂ :=
  ∑ k : Fin 4, gaussianValue (Rank13Data.syzygy a j k) * p ^ (3 - k.val) * q ^ k.val

/-- The stored cubic syzygies vanish on the scaled scroll map. -/
theorem scaled_syzygy_zero (a : Fin 4) (p q : ℂ) :
    ∑ j : Fin 5, phiScaledEval p q j * syzygyEval a p q j = 0 := by
  fin_cases a <;>
    norm_num [phiScaledEval, syzygyEval, gaussianValue, Rank13Data.phiScaled,
      Rank13Data.syzygy, Fin.sum_univ_succ] <;>
    ring_nf <;> norm_num [Complex.I_sq] <;> ring

/-- Removing the fixed nonzero coefficient scale preserves all syzygies. -/
theorem phi_syzygy_zero (a : Fin 4) (p q : ℂ) :
    ∑ j : Fin 5, phi p q j * syzygyEval a p q j = 0 := by
  have h := scaled_syzygy_zero a p q
  simp only [phiScaled_matches, mul_assoc, ← Finset.mul_sum] at h
  exact (mul_eq_zero.mp h).resolve_left (by norm_num)

noncomputable def nodeCubic (v : Fin 3 → ℝ) (a : Fin 4) (p q : ℂ) : ℂ :=
  ∑ j : Fin 5, (kappa v j : ℂ) * syzygyEval a p q j

/-- The real node covector annihilates the syzygy at either polar root. -/
theorem nodeCubic_zero {v : Fin 3 → ℝ} {p q : ℂ}
    (hA : 0 < aa (v 0) (v 1) (v 2)) (hN : 0 < nn (v 0) (v 1) (v 2))
    (hB : jba (v 0) (v 1) (v 2) = 0) (hM : janm (v 0) (v 1) (v 2) = 0)
    (hs : p ≠ 0 ∨ q ≠ 0)
    (hp : dot3 (fun j => (v j : ℂ)) (N p q) = 0) (a : Fin 4) :
    nodeCubic v a p q = 0 := by
  obtain ⟨_, _, hl, he⟩ := node_covector hA hN hB hM hs hp
  have h := phi_syzygy_zero a p q
  simp only [he, mul_assoc, ← Finset.mul_sum] at h
  have hh : (spinorA p q ^ 2 * spinorNu p q) * nodeCubic v a p q = 0 := by
    simpa only [nodeCubic, mul_assoc] using h
  exact (mul_eq_zero.mp hh).resolve_left hl

noncomputable def nodeCoefficient (v : Fin 3 → ℝ) (a k : Fin 4) : ℂ :=
  ∑ j : Fin 5, (kappa v j : ℂ) * gaussianValue (Rank13Data.syzygy a j k)

/-- Collecting the four coefficients introduces no division. -/
theorem nodeCubic_expansion (v : Fin 3 → ℝ) (a : Fin 4) (p q : ℂ) :
    nodeCubic v a p q =
      nodeCoefficient v a 0 * p ^ 3 + nodeCoefficient v a 1 * p ^ 2 * q +
      nodeCoefficient v a 2 * p * q ^ 2 + nodeCoefficient v a 3 * q ^ 3 := by
  simp [nodeCubic, syzygyEval, nodeCoefficient, Fin.sum_univ_succ]
  ring

/-- Two polar roots determine the quotient by its endpoint coefficients. -/
theorem nodeCubic_quotient (v : Fin 3 → ℝ)
    (hA : 0 < aa (v 0) (v 1) (v 2)) (hN : 0 < nn (v 0) (v 1) (v 2))
    (hB : jba (v 0) (v 1) (v 2) = 0) (hM : janm (v 0) (v 1) (v 2) = 0)
    (hxy : 0 < v 0 ^ 2 + v 1 ^ 2) (a : Fin 4) (p q : ℂ) :
    nodeCubic v a p q = dot3 (fun j => (v j : ℂ)) (N p q) *
      (nodeCoefficient v a 0 / ((v 0 : ℂ) + Complex.I * (v 1 : ℂ)) * p +
       nodeCoefficient v a 3 / (-(v 0 : ℂ) + Complex.I * (v 1 : ℂ)) * q) := by
  obtain ⟨r, s, hrs, hr, hs⟩ := polar_two_roots v hxy
  have hfr := nodeCubic_zero hA hN hB hM (Or.inr (one_ne_zero : (1 : ℂ) ≠ 0)) hr a
  have hfs := nodeCubic_zero hA hN hB hM (Or.inr (one_ne_zero : (1 : ℂ) ≠ 0)) hs a
  rw [nodeCubic_expansion] at hfr hfs
  simp only [one_pow, mul_one] at hfr hfs
  have hqr : ((v 0 : ℂ) + Complex.I * (v 1 : ℂ)) * r ^ 2 +
      (-2 * (v 2 : ℂ)) * r + (-(v 0 : ℂ) + Complex.I * (v 1 : ℂ)) = 0 := by
    dsimp [dot3, N] at hr
    linear_combination hr
  have hqs : ((v 0 : ℂ) + Complex.I * (v 1 : ℂ)) * s ^ 2 +
      (-2 * (v 2 : ℂ)) * s + (-(v 0 : ℂ) + Complex.I * (v 1 : ℂ)) = 0 := by
    dsimp [dot3, N] at hs
    linear_combination hs
  obtain ⟨ha, hg⟩ := polar_endpoints_ne_zero (v 0) (v 1) hxy
  obtain ⟨hc1, hc2⟩ := Rank13Bridge.cubic_endpoint_quotient
    _ _ _ (nodeCoefficient v a 0) (nodeCoefficient v a 1)
    (nodeCoefficient v a 2) (nodeCoefficient v a 3) r s ha hg hrs hqr hqs hfr hfs
  rw [nodeCubic_expansion, hc1, hc2]
  dsimp [dot3, N]
  field_simp
  ring

end OctonionTensorRank.Rank13Hermitian
