module

public import Maxrank444.Real.PersistentPfaffianNetCentralAndDescent
import Maxrank444.Real.MaxRankReal443
import Maxrank444.Real.MaxRankReal443Theorem
import Maxrank444.Real.IdenticallySingularReal444
import Maxrank444.Real.RealInvariantPlaneFinal
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
import Mathlib.Tactic

@[expose] public section
noncomputable section
namespace Maxrank444.Real.PersistentPfaffianNet
open Matrix Polynomial

/-- A common invariant line supplies a column-mode contraction of rank at most one. -/
private theorem invariant_line_bound (T : Tensor3 ℝ 4 4 4)
    (W : Submodule ℝ (Fin 4 → ℝ)) (hd : Module.finrank ℝ W = 1)
    (hi : ∀ k v, v ∈ W → T k *ᵥ v ∈ W) : HasRankLe T 8 := by
  classical
  obtain ⟨v, hv⟩ := Module.finrank_pos_iff_exists_ne_zero.mp (show 0 < Module.finrank ℝ W by omega)
  have hv0 : (v : Fin 4 → ℝ) ≠ 0 := fun h => hv (Subtype.ext h)
  apply rank_le_eight_of_modeB_combination_of_bound maxrank_real_443_eq_seven.1 T v hv0
  change Module.finrank ℝ (LinearMap.range (∑ j, v.val j • modeB T j).mulVecLin) ≤ 1
  rw [← hd]
  apply Submodule.finrank_mono
  rintro _ ⟨x, rfl⟩
  have he : (∑ j, v.val j • modeB T j) *ᵥ x = ∑ k, x k • (T k *ᵥ v.val) := by
    ext i
    simp only [mulVec, dotProduct, Matrix.sum_apply, Matrix.smul_apply,
      Finset.sum_apply, Pi.smul_apply, smul_eq_mul, modeB, of_apply,
      Finset.sum_mul, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k _
    apply Finset.sum_congr rfl
    intro j _
    ring
  change (∑ j, v.val j • modeB T j) *ᵥ x ∈ W
  rw [he]
  exact W.sum_mem fun k _ => W.smul_mem (x k) (hi k v.val v.property)

/-- A nonzero singular central matrix yields either an invariant line or plane. -/
private theorem singular_central_bound (T : Tensor3 ℝ 4 4 4) (A : Mat ℝ)
    (ha : A ≠ 0) (hs : A.det = 0)
    (hc : ∀ k, A * T k = T k * A) : HasRankLe T 8 := by
  classical
  by_cases hu : ∃ c : Fin 4 → ℝ, IsUnit (∑ k, c k • T k)
  · let W := LinearMap.ker A.mulVecLin
    let R := LinearMap.range A.mulVecLin
    have hw : ∀ k v, v ∈ W → T k *ᵥ v ∈ W := by
      intro k v hv
      change A *ᵥ (T k *ᵥ v) = 0
      change A *ᵥ v = 0 at hv
      rw [mulVec_mulVec, hc k, ← mulVec_mulVec, hv, mulVec_zero]
    have hr : ∀ k v, v ∈ R → T k *ᵥ v ∈ R := by
      rintro k _ ⟨v, rfl⟩
      refine ⟨T k *ᵥ v, ?_⟩
      change A *ᵥ (T k *ᵥ v) = T k *ᵥ (A *ᵥ v)
      rw [mulVec_mulVec, hc k, ← mulVec_mulVec]
    have hd : Module.finrank ℝ R + Module.finrank ℝ W = 4 := by
      simpa [R, W] using A.mulVecLin.finrank_range_add_finrank_ker
    have hrpos : 0 < Module.finrank ℝ R := by
      by_contra h
      have hz : R = ⊥ := Submodule.finrank_eq_zero.mp (by omega)
      have haz : A.mulVecLin = 0 := LinearMap.range_eq_bot.mp hz
      apply ha
      ext i j
      have he := congrFun (LinearMap.congr_fun haz (Pi.single j 1)) i
      simpa using he
    obtain ⟨v, hv, hav⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hs
    have hwpos : 0 < Module.finrank ℝ W := by
      apply Module.finrank_pos_iff_exists_ne_zero.mpr
      exact ⟨⟨v, hav⟩, fun h => hv (congrArg Subtype.val h)⟩
    have cases : Module.finrank ℝ W = 1 ∨ Module.finrank ℝ W = 2 ∨
        Module.finrank ℝ R = 1 := by omega
    rcases cases with h | h | h
    · exact invariant_line_bound T W h hw
    · exact real_invariant_plane_rank_le_eight T hu ⟨W, W, h, h, hw⟩
    · exact invariant_line_bound T R h hr
  · apply identically_singular_real_444_hasRankLe_eight T
    intro c
    by_contra h
    exact hu ⟨c, (Matrix.isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr h)⟩

/-- Real coordinates on two complex coordinates, in adjacent pairs. -/
private def pairCoords : (Fin 2 → ℂ) ≃ₗ[ℝ] (Fin 4 → ℝ) where
  toFun v := ![(v 0).re, (v 0).im, (v 1).re, (v 1).im]
  invFun x := ![(x 0 : ℂ) + Complex.I * x 1, (x 2 : ℂ) + Complex.I * x 3]
  left_inv v := by ext i; fin_cases i <;> apply Complex.ext <;> simp
  right_inv x := by ext i; fin_cases i <;> simp
  map_add' x y := by ext i; fin_cases i <;> simp
  map_smul' r x := by ext i; fin_cases i <;> simp

private theorem pairCoords_action (X : Matrix (Fin 2) (Fin 2) ℂ) (v : Fin 2 → ℂ) :
    pairCoords (X *ᵥ v) = realify₂ X *ᵥ pairCoords v := by
  ext i
  fin_cases i <;>
    simp [pairCoords, realify₂, Matrix.mulVec, dotProduct, Fin.sum_univ_two,
      Fin.sum_univ_four, Complex.mul_re, Complex.mul_im] <;> ring

/-- A common complex structure makes all slices complex linear. -/
private theorem complex_structure_bound (T : Tensor3 ℝ 4 4 4) (J : Mat ℝ)
    (hj : J * J = -1) (hc : ∀ k, J * T k = T k * J) : HasRankLe T 8 := by
  classical
  let V := Fin 4 → ℝ
  let j : Module.End ℝ V := J.toLin'
  have hj' : j * j = -1 := by
    apply LinearMap.ext
    intro v
    change J *ᵥ (J *ᵥ v) = -v
    rw [mulVec_mulVec, hj, neg_mulVec, one_mulVec]
  let f := Complex.liftAux j hj'
  let : Module ℂ V := Module.compHom V f.toRingHom
  let : IsScalarTower ℝ ℂ V := ⟨fun r z v => by
    change f ((r : ℂ) * z) v = r • f z v
    rw [map_mul, f.map_coe_real_complex]
    rfl⟩
  have hd : Module.finrank ℂ V = 2 := by
    have h := Module.finrank_mul_finrank ℝ ℂ V
    norm_num [V] at h
    omega
  let : Module.Finite ℂ V := Module.Finite.of_restrictScalars_finite ℝ ℂ V
  let b := Module.finBasisOfFinrankEq ℂ V hd
  let L (k : Fin 4) : V →ₗ[ℂ] V :=
    { toFun := fun v => T k *ᵥ v
      map_add' := fun _ _ => mulVec_add _ _ _
      map_smul' := fun z v => by
        change T k *ᵥ (f z v) = f z (T k *ᵥ v)
        simp only [f, Complex.liftAux_apply, LinearMap.add_apply, LinearMap.smul_apply,
          Algebra.algebraMap_eq_smul_one, one_apply_eq_self]
        change T k *ᵥ (z.re • v + z.im • (J *ᵥ v)) =
          z.re • (T k *ᵥ v) + z.im • (J *ᵥ (T k *ᵥ v))
        rw [mulVec_add, mulVec_smul, mulVec_smul, mulVec_mulVec, ← hc k,
          ← mulVec_mulVec] }
  let C := b.equivFun.restrictScalars ℝ |>.trans pairCoords
  let X (k : Fin 4) := LinearMap.toMatrix b b (L k)
  have he (k : Fin 4) (v : V) : C (T k *ᵥ v) = realify₂ (X k) *ᵥ C v := by
    change pairCoords (b.equivFun (L k v)) = realify₂ (X k) *ᵥ pairCoords (b.equivFun v)
    rw [← pairCoords_action]
    congr 1
    exact (LinearMap.toMatrix_mulVec_repr b b (L k) v).symm
  let P := LinearMap.toMatrix' C.symm.toLinearMap
  let Q := LinearMap.toMatrix' C.toLinearMap
  have hrec (k : Fin 4) : P * realify₂ (X k) * Q = T k := by
    apply Matrix.toLin'.injective
    apply LinearMap.ext
    intro v
    change (P * realify₂ (X k) * Q) *ᵥ v = T k *ᵥ v
    rw [← mulVec_mulVec, ← mulVec_mulVec]
    change P *ᵥ (realify₂ (X k) *ᵥ (Q *ᵥ v)) = _
    simp only [P, Q, LinearMap.toMatrix'_mulVec, LinearEquiv.coe_coe]
    rw [← he, C.symm_apply_apply]
  have h := hasRankLe_mul_right Q (hasRankLe_mul_left P (m2c_universal_rank_le_eight X))
  simpa only [hrec] using h

/-- A quadratic irreducible relation gives a commuting complex structure. -/
private theorem quadratic_central_bound (T : Tensor3 ℝ 4 4 4) (N : Mat ℝ)
    (hc : ∀ k, N * T k = T k * N) (q : Polynomial ℝ)
    (hm : q.Monic) (hi : Irreducible q) (hd : q.natDegree = 2)
    (hz : aeval N q = 0) : HasRankLe T 8 := by
  let a := q.coeff 1
  let b := q.coeff 0
  have hshape : q = X ^ 2 + C a * X + C b := by
    have h := q.as_sum_range_C_mul_X_pow
    rw [hd] at h
    have hc2 : q.coeff 2 = 1 := hd ▸ hm.coeff_natDegree
    simpa [Finset.sum_range_succ, hc2, a, b, add_comm, add_left_comm] using h
  have hn : N * N + a • N + b • (1 : Mat ℝ) = 0 := by
    simpa [hshape, pow_two, Algebra.algebraMap_eq_smul_one] using hz
  let d := a ^ 2 / 4 - b
  have hneg : d < 0 := by
    by_contra hh
    have hs : (Real.sqrt d) ^ 2 = d := Real.sq_sqrt (le_of_not_gt hh)
    have hr := hi.not_isRoot_of_natDegree_ne_one (by omega : q.natDegree ≠ 1)
      (x := -a / 2 + Real.sqrt d)
    apply hr
    change q.eval (-a / 2 + Real.sqrt d) = 0
    rw [hshape]
    simp only [eval_add, eval_pow, eval_X, eval_mul, eval_C]
    dsimp [d] at hs
    nlinarith
  let B := N + (a / 2) • (1 : Mat ℝ)
  have hb : B * B = d • (1 : Mat ℝ) := by
    dsimp [B, d]
    simp only [add_mul, mul_add, Matrix.mul_smul, Matrix.smul_mul,
      one_mul, mul_one, smul_smul]
    ext i j
    have hij := congrArg (fun M : Mat ℝ => M i j) hn
    simp only [Matrix.add_apply, Matrix.smul_apply, Matrix.zero_apply, smul_eq_mul] at hij ⊢
    linear_combination hij
  let r := Real.sqrt (-d)
  have hr : r ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr (neg_pos.mpr hneg))
  have hr2 : r * r = -d := by simpa [r, pow_two] using Real.sq_sqrt (by linarith : 0 ≤ -d)
  apply complex_structure_bound T (r⁻¹ • B)
  · simp only [Matrix.smul_mul, Matrix.mul_smul, hb, smul_smul]
    have he : r⁻¹ * (r⁻¹ * d) = -1 := by
      field_simp
      nlinarith only [hr2]
    rw [he, neg_one_smul]
  · intro k
    dsimp [B]
    simp only [Matrix.smul_mul, Matrix.mul_smul, add_mul, mul_add, one_mul, mul_one, hc k]

/-- A nonscalar real central element forces the real tensor rank bound eight. -/
public theorem central_nonscalar_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (N : Matrix (Fin 4) (Fin 4) ℝ)
    (hns : ∀ c : ℝ, N ≠ c • (1 : Matrix (Fin 4) (Fin 4) ℝ))
    (hcomm : ∀ k : Fin 4, N * T k = T k * N) : HasRankLe T 8 := by
  classical
  let μ := minpoly ℝ N
  have hm : μ.Monic := minpoly.monic (Matrix.isIntegral N)
  obtain ⟨q, hq, hqi, r, he⟩ := Polynomial.exists_monic_irreducible_factor μ
    (minpoly.not_isUnit ℝ N)
  have hr : r ≠ 0 := by intro hz; simp [hz] at he; exact hm.ne_zero he
  have hqd : 0 < q.natDegree := Polynomial.natDegree_pos_iff_degree_pos.mpr (Polynomial.degree_pos_of_irreducible hqi)
  have hqd2 : q.natDegree ≤ 2 := hqi.natDegree_le_two
  have hprod : aeval N q * aeval N r = 0 := by
    rw [← map_mul, ← he]
    exact minpoly.aeval ℝ N
  have hdet : (aeval N q).det = 0 := by
    by_contra hd
    have hz : aeval N r = 0 := by
      have h := congrArg (fun M : Mat ℝ => (aeval N q)⁻¹ * M) hprod
      simpa [← mul_assoc, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hd)] using h
    have hle := Polynomial.natDegree_le_of_dvd (minpoly.dvd ℝ N hz) hr
    change μ.natDegree ≤ r.natDegree at hle
    have hdeg : μ.natDegree = q.natDegree + r.natDegree := by
      rw [he, Polynomial.natDegree_mul hqi.ne_zero hr]
    omega
  by_cases hz : aeval N q = 0
  · by_cases hd : q.natDegree = 1
    · have heq := congrArg (aeval N) (hq.eq_X_add_C hd)
      simp only [map_add, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one, hz] at heq
      exact False.elim (hns (-q.coeff 0) (by rw [neg_smul]; exact eq_neg_of_add_eq_zero_left heq.symm))
    · exact quadratic_central_bound T N hcomm q hq hqi (by omega) hz
  · exact singular_central_bound T (aeval N q) hz hdet
      (fun k => central_polynomial_commutes N (T k) (hcomm k) q)

end Maxrank444.Real.PersistentPfaffianNet
