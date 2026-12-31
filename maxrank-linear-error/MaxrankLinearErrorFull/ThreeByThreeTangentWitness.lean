module

public import MaxrankLinearErrorFull.TangentBlockLinearAlgebra
public import Mathlib.LinearAlgebra.Vandermonde
public import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Tactic

/-!
# Three dimensional tangent witnesses

The local calculation uses the moment matrix V and its companion operator S.
-/

@[expose] public section
noncomputable section
namespace TensorRankCore

/-- The five rational points of the three dimensional seed. -/
def regularSeedThree : FactorSpace ℚ 3 3 3 5 :=
  ( ![![1,0,0], ![0,1,0], ![0,0,1], ![1,0,0], ![1,1,1]],
    ![![1,0,0], ![0,1,0], ![0,0,1], ![0,1,0], ![1,1,1]],
    ![![1,0,0], ![0,1,0], ![0,0,1], ![0,0,1], ![1,1,1]] )

/-- The explicit five-point seed has a full tangent image. -/
theorem regular_seed_three : Function.Surjective (addMapDerivLin regularSeedThree) := by
  apply (surjective_addMapDerivLin_iff_annihilator_eq_zero _).mpr
  intro X hX
  have hA (l : Fin 5) (i : Fin 3) := hX (Pi.single l (Pi.single i 1), 0, 0)
  have hB (l : Fin 5) (j : Fin 3) := hX (0, Pi.single l (Pi.single j 1), 0)
  have hC (l : Fin 5) (k : Fin 3) := hX (0, 0, Pi.single l (Pi.single k 1))
  simp only [addMapDerivLin_single_A] at hA
  simp only [addMapDerivLin_single_B] at hB
  simp only [addMapDerivLin_single_C] at hC
  have ha (l : Fin 5) (i : Fin 3) := hA l i
  have hb (l : Fin 5) (j : Fin 3) := hB l j
  have hc (l : Fin 5) (k : Fin 3) := hC l k
  simp only [innerProd, rankOne, Matrix.of_apply] at ha hb hc
  simp [Fin.sum_univ_succ, regularSeedThree, Pi.single_apply] at ha hb hc
  have hA00 := ha 0 0
  have hA01 := ha 0 1
  have hA02 := ha 0 2
  have hA10 := ha 1 0
  have hA11 := ha 1 1
  have hA12 := ha 1 2
  have hA20 := ha 2 0
  have hA21 := ha 2 1
  have hA22 := ha 2 2
  have hA30 := ha 3 0
  have hA31 := ha 3 1
  have hA32 := ha 3 2
  have hA40 := ha 4 0
  have hA41 := ha 4 1
  have hA42 := ha 4 2
  have hB00 := hb 0 0
  have hB01 := hb 0 1
  have hB02 := hb 0 2
  have hB10 := hb 1 0
  have hB11 := hb 1 1
  have hB12 := hb 1 2
  have hB20 := hb 2 0
  have hB21 := hb 2 1
  have hB22 := hb 2 2
  have hB30 := hb 3 0
  have hB31 := hb 3 1
  have hB32 := hb 3 2
  have hB40 := hb 4 0
  have hB41 := hb 4 1
  have hB42 := hb 4 2
  have hC00 := hc 0 0
  have hC01 := hc 0 1
  have hC02 := hc 0 2
  have hC10 := hc 1 0
  have hC11 := hc 1 1
  have hC12 := hc 1 2
  have hC20 := hc 2 0
  have hC21 := hc 2 1
  have hC22 := hc 2 2
  have hC30 := hc 3 0
  have hC31 := hc 3 1
  have hC32 := hc 3 2
  have hC40 := hc 4 0
  have hC41 := hc 4 1
  have hC42 := hc 4 2
  norm_num at hA00 hA01 hA02 hA10 hA11 hA12 hA20 hA21 hA22 hA30 hA31 hA32 hA40 hA41 hA42 hB00 hB01 hB02 hB10 hB11 hB12 hB20 hB21 hB22 hB30 hB31 hB32 hB40 hB41 hB42 hC00 hC01 hC02 hC10 hC11 hC12 hC20 hC21 hC22 hC30 hC31 hC32 hC40 hC41 hC42
  clear hX hA hB hC ha hb hc
  funext k i j
  change X k i j = 0
  fin_cases k <;> fin_cases i <;> fin_cases j <;> norm_num at * <;> linarith

/-- An injective shift-companion has trivial commutator kernel with diag(1,…,d).
This is the triangular elimination in Section 2.3. -/
theorem companion_commutator_kernel {K : Type*} [Field K] [CharZero K]
    {d : ℕ} (hd : 2 ≤ d) (S : (Fin d → K) →ₗ[K] (Fin d → K))
    (hS : Function.Injective S)
    (hshift : ∀ (z : Fin d → K) (i : Fin d) (h : i.val + 1 < d),
      S z i = z ⟨i.val + 1, h⟩)
    (y : Fin d → K)
    (hcomm : S (fun i => (i.val + 1 : K) * y i) =
      fun i => (i.val + 1 : K) * S y i) : y = 0 := by
  have hy (i : Fin d) (hi : i.val ≠ 0) : y i = 0 := by
    let j : Fin d := ⟨i.val - 1, by omega⟩
    have hj : j.val + 1 < d := by dsimp [j]; omega
    have e := congrFun hcomm j
    rw [hshift _ j hj, hshift _ j hj] at e
    have he : (⟨j.val + 1, hj⟩ : Fin d) = i := by ext; dsimp [j]; omega
    rw [he] at e
    have hv : (i.val : K) = (j.val : K) + 1 := by
      norm_cast
      dsimp [j]
      omega
    rw [hv] at e
    linear_combination e
  have hDy : (fun i => (i.val + 1 : K) * y i) = y := by
    funext i
    by_cases hi : i.val = 0
    · simp [hi]
    · rw [hy i hi]; simp
  rw [hDy] at hcomm
  have hSy : S y = 0 := by
    funext i
    by_cases hi : i.val + 1 < d
    · rw [hshift y i hi, hy _ (by simp)]
      rfl
    · have e := congrFun hcomm i
      have hiv : i.val = d - 1 := by omega
      have hn : (i.val : K) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
      have he : (i.val : K) * S y i = 0 := by linear_combination -e
      exact (mul_eq_zero.mp he).resolve_left hn
  exact hS (by simpa using hSy)

/-- The transpose Vandermonde moment map. -/
def tangentMoments {K : Type*} [Field K] (d : ℕ) :
    (Fin d → K) →ₗ[K] (Fin d → K) :=
  Matrix.mulVecLin (Matrix.vandermonde (fun t : Fin d => (t.val + 1 : K))).transpose

/-- The moment map is invertible at the distinct positive integer nodes. -/
theorem tangentMoments_bijective {K : Type*} [Field K] [CharZero K] (d : ℕ) :
    Function.Bijective (tangentMoments (K := K) d) := by
  let V := (Matrix.vandermonde (fun t : Fin d => (t.val + 1 : K))).transpose
  have hV : V.det ≠ 0 := by
    rw [Matrix.det_transpose]
    apply Matrix.det_vandermonde_ne_zero_iff.mpr
    intro a b h
    apply Fin.ext
    have h' : (a.val : K) = (b.val : K) := add_right_cancel h
    exact Nat.cast_injective h'
  have hu : IsUnit V := V.isUnit_iff_isUnit_det.mpr (isUnit_iff_ne_zero.mpr hV)
  exact ⟨Matrix.mulVec_injective_iff_isUnit.mpr hu,
    Matrix.mulVec_surjective_iff_isUnit.mpr hu⟩

/-- Coordinates of the moment map. -/
theorem tangentMoments_apply {K : Type*} [Field K] {d : ℕ}
    (z : Fin d → K) (i : Fin d) :
    tangentMoments d z i = ∑ t, (t.val + 1 : K) ^ i.val * z t := rfl

/-- The monic polynomial with the explicit nodes 1,…,d as roots. -/
def tangentNodePolynomial (K : Type*) [Field K] (d : ℕ) : Polynomial K :=
  ∏ t : Fin d, (Polynomial.X - Polynomial.C (t.val + 1 : K))

/-- Its constant coefficient is a product of nonzero negative integers. -/
theorem tangentNodePolynomial_constant_ne_zero {K : Type*} [Field K] [CharZero K]
    (d : ℕ) : (tangentNodePolynomial K d).coeff 0 ≠ 0 := by
  classical
  simp only [tangentNodePolynomial, Polynomial.coeff_zero_prod,
    Polynomial.coeff_sub, Polynomial.coeff_X_zero, Polynomial.coeff_C_zero, zero_sub]
  apply Finset.prod_ne_zero_iff.mpr
  intro t _
  exact neg_ne_zero.mpr (by exact_mod_cast Nat.succ_ne_zero t.val)

/-- Evaluation at a node supplies the last row of the companion identity. -/
theorem tangentNodePolynomial_recurrence {K : Type*} [Field K] {d : ℕ}
    (t : Fin d) :
    -(∑ h : Fin d, (tangentNodePolynomial K d).coeff h.val *
      (t.val + 1 : K) ^ h.val) = (t.val + 1 : K) ^ d := by
  classical
  let p := tangentNodePolynomial K d
  have hm : p.Monic := Polynomial.monic_prod_of_monic _ _
    (fun t _ => Polynomial.monic_X_sub_C (t.val + 1 : K))
  have hd : p.natDegree = d := by
    dsimp [p, tangentNodePolynomial]
    rw [Polynomial.natDegree_prod_of_monic _ _
      (fun t _ => Polynomial.monic_X_sub_C (t.val + 1 : K))]
    simp_rw [Polynomial.natDegree_X_sub_C]
    simp
  have hr : p.eval (t.val + 1 : K) = 0 := by
    dsimp [p, tangentNodePolynomial]
    rw [Polynomial.eval_prod]
    apply Finset.prod_eq_zero (Finset.mem_univ t)
    simp
  rw [Polynomial.eval_eq_sum_range, hd, Finset.sum_range_succ] at hr
  have hc : p.coeff d = 1 := hd ▸ hm.coeff_natDegree
  rw [hc, one_mul] at hr
  rw [Fin.sum_univ_eq_sum_range (fun n => p.coeff n * (t.val + 1 : K) ^ n)]
  exact (neg_eq_iff_add_eq_zero).mpr hr

/-- The explicit shift-companion: superdiagonal ones and last row -αₕ. -/
def tangentCompanion {K : Type*} [Field K] (d : ℕ) :
    (Fin d → K) →ₗ[K] (Fin d → K) where
  toFun z i := if hi : i.val + 1 < d then z ⟨i.val + 1, hi⟩ else
    -∑ h : Fin d, (tangentNodePolynomial K d).coeff h.val * z h
  map_add' z w := by
    ext i
    dsimp
    split_ifs
    · rfl
    · simp [mul_add, Finset.sum_add_distrib, add_comm]
  map_smul' k z := by
    ext i
    dsimp
    split_ifs
    · rfl
    · rw [mul_neg, Finset.mul_sum]
      congr 1
      apply Finset.sum_congr rfl
      intro h _
      ring

/-- The companion has the prescribed shift rows. -/
theorem tangentCompanion_shift {K : Type*} [Field K] {d : ℕ}
    (z : Fin d → K) (i : Fin d) (hi : i.val + 1 < d) :
    tangentCompanion d z i = z ⟨i.val + 1, hi⟩ := by
  simp [tangentCompanion, hi]

/-- The exact identity S V = V Λ, including the polynomial last row. -/
theorem vandermonde_shift_identity {K : Type*} [Field K] {d : ℕ}
    (z : Fin d → K) :
    tangentCompanion d (tangentMoments d z) =
      tangentMoments d (fun t => (t.val + 1 : K) * z t) := by
  classical
  funext i
  change (if hi : i.val + 1 < d then
      tangentMoments d z ⟨i.val + 1, hi⟩ else
      -∑ h : Fin d, (tangentNodePolynomial K d).coeff h.val * tangentMoments d z h) = _
  split_ifs with hi
  · simp only [tangentMoments_apply, pow_succ]
    apply Finset.sum_congr rfl
    intro t _
    ring
  · have hiv : i.val + 1 = d := by omega
    simp only [tangentMoments_apply, Finset.mul_sum]
    rw [Finset.sum_comm, ← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro t _
    have hr := tangentNodePolynomial_recurrence (K := K) t
    calc
      -(∑ h : Fin d, (tangentNodePolynomial K d).coeff h.val *
          ((t.val + 1 : K) ^ h.val * z t)) =
          (-(∑ h : Fin d, (tangentNodePolynomial K d).coeff h.val *
            (t.val + 1 : K) ^ h.val)) * z t := by
              rw [neg_mul, Finset.sum_mul]
              congr 1
              apply Finset.sum_congr rfl
              intro h _
              ring
      _ = (t.val + 1 : K) ^ i.val * ((t.val + 1 : K) * z t) := by
        rw [hr]
        calc
          _ = (t.val + 1 : K) ^ (i.val + 1) * z t :=
            congrArg (fun n : ℕ => (t.val + 1 : K) ^ n * z t) hiv.symm
          _ = _ := by rw [pow_succ, mul_assoc]

/-- The three remaining column equations force all slice parameters to vanish.
Here S = V Λ V⁻¹ is the shift-companion operator, and the equations imply
S M (V c) = M S (V c). -/
theorem tangent_parameters_zero {K : Type*} [Field K] [CharZero K]
    {d : ℕ} (hd : 2 ≤ d) (a b c : Fin d → K)
    (h0 : ∀ i : Fin d, ∑ t : Fin d, (t.val + 1 : K) ^ i.val *
      (b t + (i.val + 1 : K) * (t.val + 1 : K) * c t) = 0)
    (h1 : ∀ i : Fin d, ∑ t : Fin d, (t.val + 1 : K) ^ i.val *
      (a t - (i.val + 1 : K) * c t) = 0)
    (h2 : ∀ i : Fin d, ∑ t : Fin d, (t.val + 1 : K) ^ i.val *
      ((t.val + 1 : K) * a t + b t) = 0) :
    a = 0 ∧ b = 0 ∧ c = 0 := by
  let V := LinearEquiv.ofBijective (tangentMoments (K := K) d)
    (tangentMoments_bijective d)
  let L : (Fin d → K) →ₗ[K] (Fin d → K) :=
    { toFun := fun z t => (t.val + 1 : K) * z t
      map_add' := fun z w => by ext t; exact mul_add _ _ _
      map_smul' := fun k z => by ext t; exact mul_left_comm _ _ _ }
  let S := tangentCompanion (K := K) d
  have hSV (z : Fin d → K) : S (V z) = V (L z) :=
    vandermonde_shift_identity z
  have hSinj : Function.Injective S := by
    intro z w h
    have hh : L (V.symm z) = L (V.symm w) := V.injective (by
      rw [← hSV, ← hSV, V.apply_symm_apply, V.apply_symm_apply]
      exact h)
    have he : V.symm z = V.symm w := by
      funext t
      exact mul_left_cancel₀ (show (t.val + 1 : K) ≠ 0 by
        exact_mod_cast Nat.succ_ne_zero t.val) (congrFun hh t)
    exact V.symm.injective he
  have hshift (z : Fin d → K) (i : Fin d) (hi : i.val + 1 < d) :
      S z i = z ⟨i.val + 1, hi⟩ := by
    exact tangentCompanion_shift z i hi
  have hva : V a = fun i => (i.val + 1 : K) * V c i := by
    funext i
    have h := h1 i
    simp only [mul_sub, Finset.sum_sub_distrib] at h
    change (∑ t, (t.val + 1 : K) ^ i.val * a t) =
      (i.val + 1 : K) * ∑ t, (t.val + 1 : K) ^ i.val * c t
    rw [Finset.mul_sum]
    convert sub_eq_zero.mp h using 1
    apply Finset.sum_congr rfl
    intro t _
    ring
  have hcomm : S (fun i => (i.val + 1 : K) * V c i) =
      fun i => (i.val + 1 : K) * S (V c) i := by
    rw [← hva, hSV, hSV]
    funext i
    have e0 := h0 i
    have e2 := h2 i
    conv at e0 => lhs; arg 2; ext t; rw [mul_add]
    conv at e2 => lhs; arg 2; ext t; rw [mul_add]
    rw [Finset.sum_add_distrib] at e0 e2
    change (∑ t, (t.val + 1 : K) ^ i.val * ((t.val + 1 : K) * a t)) =
      (i.val + 1 : K) * ∑ t,
        (t.val + 1 : K) ^ i.val * ((t.val + 1 : K) * c t)
    rw [Finset.mul_sum]
    have he : (∑ t, (t.val + 1 : K) ^ i.val *
        ((i.val + 1 : K) * (t.val + 1 : K) * c t)) =
        ∑ t, (i.val + 1 : K) *
          ((t.val + 1 : K) ^ i.val * ((t.val + 1 : K) * c t)) := by
      apply Finset.sum_congr rfl
      intro t _
      ring
    rw [he] at e0
    linear_combination e2 - e0
  have hy := companion_commutator_kernel hd S hSinj hshift (V c) hcomm
  have hc : c = 0 := V.injective (by simpa using hy)
  have ha : a = 0 := by
    apply V.injective
    rw [hva, hc, map_zero]
    ext i
    simp
  have hb : b = 0 := by
    apply V.injective
    ext i
    have h := h2 i
    simpa [ha, V, tangentMoments_apply] using h
  exact ⟨ha, hb, hc⟩

/-- Coordinate annihilation equations for the three families in Section 2.
The first two coordinates of C are f₀,f₁; `Fin.natAdd 2 t` is gₜ. -/
structure LocalThreeAnnihilator {K : Type*} [Field K] {d : ℕ}
    (X : Tensor3 K 3 3 (2 + d)) : Prop where
  fullA : ∀ a i : Fin 3, X 0 i a + (a.val : K) * X 1 i a = 0
  fullB : ∀ a j : Fin 3, X 0 a j + (a.val : K) * X 1 a j = 0
  fullC : ∀ (a : Fin 3) (k : Fin (2 + d)), X k a a = 0
  extraA : ∀ (t : Fin d) (i : Fin 3),
    X (Fin.natAdd 2 t) i 0 + (t.val + 1 : K) * X (Fin.natAdd 2 t) i 1 +
      X (Fin.natAdd 2 t) i 2 = 0
  extraB : ∀ (b : Fin d) (j : Fin 3),
    ∑ t : Fin d, (t.val + 1 : K) ^ b.val *
      (X (Fin.natAdd 2 t) 0 j + X (Fin.natAdd 2 t) 1 j +
        (b.val + 1 : K) * X (Fin.natAdd 2 t) 2 j) = 0

/-- The three diagonal full tangents kill the two initial slices. -/
theorem three_diag_tangents_kill_initial_slices
    {K : Type*} [Field K] [CharZero K] {d : ℕ}
    {X : Tensor3 K 3 3 (2 + d)} (h : LocalThreeAnnihilator X) :
    (∀ i j, X 0 i j = 0) ∧ (∀ i j, X 1 i j = 0) := by
  have h1 (i j : Fin 3) : X 1 i j = 0 := by
    by_cases hij : i = j
    · subst j; exact h.fullC i 1
    · have hn : (j.val : K) - (i.val : K) ≠ 0 := by
        apply sub_ne_zero.mpr
        intro he
        exact hij (Fin.ext (Nat.cast_injective he.symm))
      have he : ((j.val : K) - (i.val : K)) * X 1 i j = 0 := by
        linear_combination h.fullA j i - h.fullB i j
      exact (mul_eq_zero.mp he).resolve_left hn
  refine ⟨fun i j => ?_, h1⟩
  have he := h.fullA j i
  simpa [h1] using he

/-- The remaining row equations give the division-free parametrization (1). -/
theorem row_constraints_parametrization {K : Type*} [Field K] {d : ℕ}
    {X : Tensor3 K 3 3 (2 + d)} (h : LocalThreeAnnihilator X) (t : Fin d) :
    X (Fin.natAdd 2 t) 0 2 = -(t.val + 1 : K) * X (Fin.natAdd 2 t) 0 1 ∧
    X (Fin.natAdd 2 t) 1 2 = -X (Fin.natAdd 2 t) 1 0 ∧
    X (Fin.natAdd 2 t) 2 0 = -(t.val + 1 : K) * X (Fin.natAdd 2 t) 2 1 := by
  have h0 := h.extraA t 0
  have h1 := h.extraA t 1
  have h2 := h.extraA t 2
  rw [h.fullC 0] at h0
  rw [h.fullC 1] at h1
  rw [h.fullC 2] at h2
  exact ⟨by linear_combination h0, by linear_combination h1,
    by linear_combination h2⟩

/-- Zero dual annihilator for the local three-dimensional tangent construction. -/
theorem local_three_tangent_annihilator {K : Type*} [Field K] [CharZero K]
    {d : ℕ} (hd : 2 ≤ d) (X : Tensor3 K 3 3 (2 + d))
    (h : LocalThreeAnnihilator X) : X = 0 := by
  let a := fun t : Fin d => X (Fin.natAdd 2 t) 0 1
  let b := fun t : Fin d => X (Fin.natAdd 2 t) 1 0
  let c := fun t : Fin d => -X (Fin.natAdd 2 t) 2 1
  have h0 (i : Fin d) : ∑ t : Fin d, (t.val + 1 : K) ^ i.val *
      (b t + (i.val + 1 : K) * (t.val + 1 : K) * c t) = 0 := by
    convert h.extraB i 0 using 1
    apply Finset.sum_congr rfl
    intro t _
    rw [h.fullC 0, (row_constraints_parametrization h t).2.2]
    dsimp [b, c]
    ring
  have h1 (i : Fin d) : ∑ t : Fin d, (t.val + 1 : K) ^ i.val *
      (a t - (i.val + 1 : K) * c t) = 0 := by
    convert h.extraB i 1 using 1
    apply Finset.sum_congr rfl
    intro t _
    rw [h.fullC 1]
    dsimp [a, c]
    ring
  have h2 (i : Fin d) : ∑ t : Fin d, (t.val + 1 : K) ^ i.val *
      ((t.val + 1 : K) * a t + b t) = 0 := by
    have he := h.extraB i 2
    have hs : (∑ t : Fin d, (t.val + 1 : K) ^ i.val *
        (X (Fin.natAdd 2 t) 0 2 + X (Fin.natAdd 2 t) 1 2 +
          (i.val + 1 : K) * X (Fin.natAdd 2 t) 2 2)) =
        -(∑ t : Fin d, (t.val + 1 : K) ^ i.val *
          ((t.val + 1 : K) * a t + b t)) := by
      rw [← Finset.sum_neg_distrib]
      apply Finset.sum_congr rfl
      intro t _
      rw [h.fullC 2, (row_constraints_parametrization h t).1,
        (row_constraints_parametrization h t).2.1]
      dsimp [a, b]
      ring
    rw [hs] at he
    exact neg_eq_zero.mp he
  obtain ⟨ha, hb, hc⟩ := tangent_parameters_zero hd a b c h0 h1 h2
  have hz (t : Fin d) (i j : Fin 3) : X (Fin.natAdd 2 t) i j = 0 := by
    have ha' : X (Fin.natAdd 2 t) 0 1 = 0 := congrFun ha t
    have hb' : X (Fin.natAdd 2 t) 1 0 = 0 := congrFun hb t
    have hc' : X (Fin.natAdd 2 t) 2 1 = 0 := neg_eq_zero.mp (congrFun hc t)
    have hn := row_constraints_parametrization h t
    fin_cases i <;> fin_cases j <;>
      first | exact h.fullC _ _ | exact ha' | exact hb' | exact hc' |
        simpa [ha', hb', hc'] using hn.1 |
        simpa [ha', hb', hc'] using hn.2.1 |
        simpa [ha', hb', hc'] using hn.2.2
  funext k i j
  change X k i j = 0
  refine Fin.addCases (fun k : Fin 2 => ?_) (fun t : Fin d => ?_) k
  · fin_cases k
    · exact (three_diag_tangents_kill_initial_slices h).1 i j
    · convert (three_diag_tangents_kill_initial_slices h).2 i j using 2
      apply Fin.ext
      simp [Nat.mod_eq_of_lt (show 1 < 2 + d by omega)]
  · exact hz t i j

/-- A tuple encoding exactly the three tangent families: zero A factors select
A-only variations, and zero B factors select B-only variations. -/
def localThreeWitness (K : Type*) [Field K] (d : ℕ) :
    FactorSpace K 3 3 (2 + d) (3 + (d + d)) :=
  (Fin.append (fun a : Fin 3 => Pi.single a 1)
      (Fin.append (fun _ : Fin d => 0) (fun b : Fin d => ![1, 1, (b.val + 1 : K)])),
   Fin.append (fun a : Fin 3 => Pi.single a 1)
      (Fin.append (fun t : Fin d => ![1, (t.val + 1 : K), 1]) (fun _ : Fin d => 0)),
   Fin.append (fun a : Fin 3 => Fin.append ![1, (a.val : K)] (0 : Fin d → K))
      (Fin.append (fun t : Fin d => Pi.single (Fin.natAdd 2 t) 1)
        (fun b : Fin d => Fin.append (0 : Fin 2 → K)
          (fun t : Fin d => (t.val + 1 : K) ^ b.val))))

@[simp] theorem tangent_castAdd_zero (d : ℕ) :
    Fin.castAdd d (0 : Fin 2) = (0 : Fin (2 + d)) := by
  apply Fin.ext
  simp

@[simp] theorem tangent_castAdd_one (d : ℕ) :
    Fin.castAdd d (1 : Fin 2) = (1 : Fin (2 + d)) := by
  apply Fin.ext
  simp [Nat.mod_eq_of_lt (show 1 < 2 + d by omega)]

/-- Annihilating the differential of the explicit tuple gives precisely the
coordinate equations of the three local tangent families. -/
theorem localThreeWitness_annihilator_equations
    {K : Type*} [Field K] {d : ℕ} (X : Tensor3 K 3 3 (2 + d))
    (hX : ∀ v, innerProd X (addMapDerivLin (localThreeWitness K d) v) = 0) :
    LocalThreeAnnihilator X := by
  classical
  have hA (l : Fin (3 + (d + d))) (u : Fin 3 → K) :=
    hX (Pi.single l u, 0, 0)
  have hB (l : Fin (3 + (d + d))) (v : Fin 3 → K) :=
    hX (0, Pi.single l v, 0)
  have hC (l : Fin (3 + (d + d))) (w : Fin (2 + d) → K) :=
    hX (0, 0, Pi.single l w)
  simp only [addMapDerivLin_single_A] at hA
  simp only [addMapDerivLin_single_B] at hB
  simp only [addMapDerivLin_single_C] at hC
  constructor
  · intro a i
    have he := hA (Fin.castAdd (d + d) a) (Pi.single i 1)
    simpa [localThreeWitness, innerProd, rankOne, Pi.single_apply,
      mul_ite, ite_mul, Fin.sum_univ_add, Fin.sum_univ_two, mul_comm] using he
  · intro a j
    have he := hB (Fin.castAdd (d + d) a) (Pi.single j 1)
    simpa [localThreeWitness, innerProd, rankOne, Pi.single_apply,
      mul_ite, ite_mul, Fin.sum_univ_add, Fin.sum_univ_two, mul_comm] using he
  · intro a k
    have he := hC (Fin.castAdd (d + d) a) (Pi.single k 1)
    simpa [localThreeWitness, innerProd, rankOne, Pi.single_apply,
      mul_ite, ite_mul] using he
  · intro t i
    have he := hA (Fin.natAdd 3 (Fin.castAdd d t)) (Pi.single i 1)
    simpa [localThreeWitness, innerProd, rankOne, Pi.single_apply,
      mul_ite, ite_mul, Fin.sum_univ_succ, mul_comm, add_assoc] using he
  · intro b j
    have he := hB (Fin.natAdd 3 (Fin.natAdd d b)) (Pi.single j 1)
    simp only [localThreeWitness, Fin.append_right] at he
    simp [innerProd, rankOne, Pi.single_apply,
      mul_ite, ite_mul, Fin.sum_univ_add, Fin.sum_univ_succ] at he
    convert he using 1
    apply Finset.sum_congr rfl
    intro t _
    ring

/-- The sum of the three full tangents, d A-only variations and d B-only
variations is the entire tensor space, over every characteristic-zero field. -/
theorem local_three_tangent_span {K : Type*} [Field K] [CharZero K]
    (d : ℕ) (hd : 2 ≤ d) :
    Function.Surjective (addMapDerivLin (localThreeWitness K d)) := by
  apply (surjective_addMapDerivLin_iff_annihilator_eq_zero _).mpr
  intro X hX
  exact local_three_tangent_annihilator hd X
    (localThreeWitness_annihilator_equations X hX)

end TensorRankCore
