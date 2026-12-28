module

public import WaringEsymm4.SexticEightW49CubicRigidityBridge
import WaringEsymm4.SexticEightW54ChartCongruence

/-! Unique standard normal forms for the cubic chart in every degree. -/

@[expose] public section
namespace WaringEsymm4.ArbitraryDegreeGrobner
open Finset MvPolynomial
open SexticEightCubicRigidity SexticEightW54Lefschetz
  SexticEightW54ChartClosure SexticEightW54ChartSealed
  SexticEightW54ChartCongruence SexticEightW49CubicRigidityBridge
open scoped BigOperators
noncomputable section

/-- Standard combinations in the family ideal vanish in every degree.
The quadratic evaluation removes nonbinary coefficients; the binary evaluation
then removes the remaining polynomial. -/
theorem standard_mem_familyIdeal_iff (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) {d : ℕ} (p : StdPoly d) :
    toPoly d p ∈ familyIdeal lam u v ↔ p = 0 := by
  refine ⟨fun hp => ?_, fun hp => by subst hp; simp⟩
  have hq0 := evalQuad_kills_familyIdeal lam u v huv hp
  have hnonbin : ∀ (k : Fin (d + 1)) (M : Mon7 (d - k.val)),
      M.val ≠ ∅ → M.val ≠ {0} → p.1 k M = 0 := by
    intro k M hM0 hM1
    have hcoeff : (evalQuad lam u v (toPoly d p)).coeff M.val = 0 := by rw [hq0]; rfl
    have hsub : ∀ F : Finset (Fin 7), evalQuad lam u v (subsetPoly F) = QuadAlg.basis F :=
      fun F => by simp only [subsetPoly, map_prod, evalQuad, aeval_X, Fin.cases_succ, QuadAlg.prod_zeta]
    simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk, squarefreePoly,
      map_add, map_sum, map_smul, QuadAlg.add_coeff, QuadAlg.sum_coeff] at hcoeff
    have hbin : ∑ b : Fin (d - 1), (p.2 b • evalQuad lam u v
        (y0 ^ (d - (b.val + 2)) * y1 ^ (b.val + 2))).coeff M.val = 0 :=
      sum_eq_zero fun b _ => by
        change Polynomial.C (p.2 b) * _ = 0
        rw [evalQuad_binary_coeff_zero lam u v hM0 hM1, mul_zero]
    rw [hbin, add_zero] at hcoeff
    have hterm : ∀ k' : Fin (d + 1),
        (evalQuad lam u v (y0 ^ k'.val * ∑ M' : Mon7 (d - k'.val),
          p.1 k' M' • subsetPoly M'.val)).coeff M.val =
        if k' = k then Polynomial.C (p.1 k M) * Polynomial.X ^ k.val else 0 := by
      intro k'
      rw [map_mul, map_pow, evalQuad_y0, ← map_pow, map_sum, mul_sum, QuadAlg.sum_coeff]
      by_cases hk' : k' = k
      · subst k'
        rw [ite_eq_left rfl, sum_eq_single M]
        · rw [map_smul, hsub, mul_smul_comm]
          change Polynomial.C (p.1 k M) *
            (QuadAlg.ofBase (c := diagParams lam u v) (Polynomial.X ^ k.val) *
              QuadAlg.basis M.val).coeff M.val = _
          rw [QuadAlg.ofBase_mul_basis, ite_eq_left rfl]
        · intro M' _ hM'
          rw [map_smul, hsub, mul_smul_comm]
          change Polynomial.C (p.1 k M') *
            (QuadAlg.ofBase (c := diagParams lam u v) (Polynomial.X ^ k.val) *
              QuadAlg.basis M'.val).coeff M.val = 0
          rw [QuadAlg.ofBase_mul_basis, ite_eq_right (fun h => hM' (Subtype.ext h.symm)), mul_zero]
        · intro h; exact absurd (mem_univ M) h
      · rw [ite_eq_right hk']
        exact sum_eq_zero fun M' _ => by
          rw [map_smul, hsub, mul_smul_comm]
          change Polynomial.C (p.1 k' M') *
            (QuadAlg.ofBase (c := diagParams lam u v) (Polynomial.X ^ k'.val) *
              QuadAlg.basis M'.val).coeff M.val = 0
          have hne : M.val ≠ M'.val := fun heq => hk' (Fin.ext (by
            have h1 := M.property; have h2 := M'.property; rw [heq] at h1; omega))
          rw [QuadAlg.ofBase_mul_basis, ite_eq_right hne, mul_zero]
    simp only [hterm, sum_ite_eq', mem_univ, ite_true] at hcoeff
    simpa [Polynomial.coeff_C_mul, Polynomial.coeff_X_pow] using
      congrArg (fun f : Polynomial ℂ => f.coeff k.val) hcoeff
  let incl : MvPolynomial (Fin 2) ℂ →ₐ[ℂ] S ℂ :=
    aeval (Fin.cases y0 (fun _ => y1))
  have hi0 : incl (X 0) = y0 := by simp [incl]
  have hi1 : incl (X 1) = y1 := by
    simp only [incl, aeval_X]
    rfl
  have hfix : incl (evalBin u v (toPoly d p)) = toPoly d p := by
    simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk, squarefreePoly,
      map_add, map_sum, map_mul, map_smul, map_pow, evalBin_y0, evalBin_y1, hi0, hi1]
    congr 1
    apply sum_congr rfl
    intro k _
    congr 1
    apply sum_congr rfl
    intro M _
    by_cases hM0 : M.val = ∅
    · simp [subsetPoly, hM0]
    · by_cases hM1 : M.val = {0}
      · simp only [subsetPoly, hM1, prod_singleton]
        change p.1 k M • incl (evalBin u v y1) = p.1 k M • y1
        rw [evalBin_y1, hi1]
      · rw [hnonbin k M hM0 hM1, zero_smul, zero_smul]
  have hz : toPoly d p = 0 := by
    rw [← hfix, evalBin_kills_familyIdeal lam u v hp, map_zero]
  have he := congrArg (extractStd d) hz
  simpa only [extractStd_toPoly, map_zero] using he

/-- In every degree, each homogeneous polynomial has a unique standard
representative modulo the displayed quadrics and cubics. -/
theorem arbitraryDegreeGrobner (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (d : ℕ) (p : S ℂ)
    (hp : p.IsHomogeneous d) :
    ∃! x : StdPoly d, toPoly d x - p ∈ familyIdeal lam u v := by
  obtain ⟨x, hx⟩ := reducePoly_mem_range_toPoly lam u v hp
  refine ⟨x, ?_, ?_⟩
  · change toPoly d x - p ∈ familyIdeal lam u v
    rw [hx]
    exact reducePoly_congr lam u v huv p
  · intro y hy
    have hdiff : toPoly d (y - x) ∈ familyIdeal lam u v := by
      rw [map_sub]
      convert (familyIdeal lam u v).sub_mem hy
        (show toPoly d x - p ∈ familyIdeal lam u v from by
          rw [hx]; exact reducePoly_congr lam u v huv p) using 1; abel
    exact sub_eq_zero.mp ((standard_mem_familyIdeal_iff lam u v huv (y - x)).mp hdiff)

/-- The standard subspace intersects the family ideal trivially in every degree. -/
theorem familyIdeal_disjoint_standard (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (d : ℕ) :
    Disjoint ((familyIdeal lam u v).restrictScalars ℂ)
      (LinearMap.range (toPoly d)) := by
  rw [Submodule.disjoint_def]
  rintro p hp ⟨x, rfl⟩
  rw [(standard_mem_familyIdeal_iff lam u v huv x).mp hp, map_zero]

/-- Reduction preserves the square ideal, so the standard representative of a
Q element has only nonsquarefree monomials. -/
theorem arbitraryDegreeGrobner_Q (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (d : ℕ) (p : S ℂ)
    (hp : p.IsHomogeneous d) (hpQ : p ∈ squareIdeal ℂ) :
    ∃! x : StdPoly d, toPoly d x - p ∈ familyIdeal lam u v ∧
      toPoly d x ∈ squareIdeal ℂ := by
  obtain ⟨x, hx, huniq⟩ := arbitraryDegreeGrobner lam u v huv d p hp
  refine ⟨x, ⟨hx, ?_⟩, fun y hy => huniq y hy.1⟩
  have hd := familyIdeal_le_Q lam u v huv hx
  convert (squareIdeal ℂ).add_mem hd hpQ using 1; abel

end
end WaringEsymm4.ArbitraryDegreeGrobner
