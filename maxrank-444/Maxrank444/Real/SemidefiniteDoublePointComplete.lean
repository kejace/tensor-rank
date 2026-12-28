module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
import Maxrank444.Real.SemidefiniteDoublePointLeafS
import Maxrank444.Real.SemidefiniteNonERClosure
import Maxrank444.Real.NonConicalIrredOvaloidBridge
import Maxrank444.Real.SemidefiniteTripleTransferAndLeafSSealed
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Tactic

/-!
# Complete Non-Cone Rank-3 Double-Point Closure

Closes `semidefinite_nonCone_rankThree_zero_hasRankLe_eight_of_box`:
for any normalized non-ER nondegenerate semidefinite 4-space `T` admitting a rank-3
determinant zero `p` that is not a cone vertex (`∃ x s, det(x + s p) ≠ det(x)`),
1. Taylor expansion of `detPoly T` at `p` yields homogeneous components `a₂, a₃` with `a₂ ≠ 0`,
   so `DoublePointLeafS.discriminant_ne_zero` produces an invertible slice `x₀` whose left
   normalization `T₁ = X₀⁻¹ * T` satisfies `HasDoubleZeroCharpoly (leafMatrix T₁ p)`.
2. Viewing `detPoly T₁` in a basis `(x₀, p, e₂, e₃)` as a monic squarefree quartic over
   `MvPolynomial (Fin 3) ℝ`, Gauss's lemma and Bézout's identity in the fraction field produce
   a nonzero discriminant-like polynomial `D`. Choosing `q₀ = e₂ + s* e₃` so that
   `φ₀(u x₀ + v p + w₁ e₂ + w₂ e₃) = w₂ - s* w₁` avoids the finite rank-≤-2 locus while
   `D(v', w₁', s* w₁') ≠ 0` gives coprimality of the univariate quartic and its derivative.
3. The `7 × 7` Sylvester resultant of the quartic and its derivative is nonzero at `(φ₀, v*)`
   and persists by continuity on an open neighborhood of `φ₀`, forcing finitely many real
   projective singular rays in `ker φ` for every nearby `φ`. Combined with
   `DoublePointLeafS.rankThree_neighborhood`, this yields `IsLeafSExteriorDoublePoint T₁` and
   closes `HasRankLe T 8` via `DoublePointLeafS.hasRankLe_eight_of_leafS_of_box`.
-/

noncomputable section
namespace Maxrank444.Real

open Matrix Polynomial

/-! ### Section 1: Polynomial, Matrix, and Sylvester-Resultant Helpers -/

private lemma leafMatrix_add (T : Tensor3 ℝ 4 4 4) (x y : Fin 4 → ℝ) :
    leafMatrix T (x + y) = leafMatrix T x + leafMatrix T y := by
  simp [leafMatrix, add_smul, Finset.sum_add_distrib]

private lemma leafMatrix_sub (T : Tensor3 ℝ 4 4 4) (x y : Fin 4 → ℝ) :
    leafMatrix T (x - y) = leafMatrix T x - leafMatrix T y := by
  simp [leafMatrix, sub_smul, Finset.sum_sub_distrib]

private lemma leafMatrix_smul (T : Tensor3 ℝ 4 4 4) (c : ℝ) (x : Fin 4 → ℝ) :
    leafMatrix T (c • x) = c • leafMatrix T x := by
  simp [leafMatrix, smul_smul, Finset.smul_sum]

private theorem mvPoly_eval_finSucc' {n : ℕ} (P : MvPolynomial (Fin (n + 1)) ℝ)
    (x : ℝ) (y : Fin n → ℝ) :
    Polynomial.eval x ((MvPolynomial.finSuccEquiv ℝ n P).map (MvPolynomial.eval y)) =
      MvPolynomial.eval (Fin.cons x y) P := by
  induction P using MvPolynomial.induction_on with
  | C a =>
    have hC : MvPolynomial.finSuccEquiv ℝ n (MvPolynomial.C a) =
        Polynomial.C (MvPolynomial.C a) := by
      rw [← MvPolynomial.algebraMap_eq, AlgEquiv.commutes]; rfl
    simp [hC]
  | add p q hp hq => simp [hp, hq]
  | mul_X p i ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · simp [ih, MvPolynomial.finSuccEquiv_X_zero]
    · simp [ih, MvPolynomial.finSuccEquiv_X_succ]

private theorem mvPoly_eq_zero_of_eval_eq_zero :
    ∀ {n : ℕ} (P : MvPolynomial (Fin n) ℝ),
      (∀ x : Fin n → ℝ, MvPolynomial.eval x P = 0) → P = 0
  | 0, P, h => by
    have hC : P = MvPolynomial.C (MvPolynomial.eval Fin.elim0 P) := by
      clear h; induction P using MvPolynomial.induction_on with
      | C a => simp
      | add p q hp hq =>
        calc p + q = MvPolynomial.C (MvPolynomial.eval Fin.elim0 p) +
              MvPolynomial.C (MvPolynomial.eval Fin.elim0 q) := by rw [← hp, ← hq]
          _ = MvPolynomial.C (MvPolynomial.eval Fin.elim0 (p + q)) := by rw [map_add, map_add]
      | mul_X _ i => exact Fin.elim0 i
    rw [hC, h Fin.elim0, map_zero]
  | n + 1, P, h => by
    apply (MvPolynomial.finSuccEquiv ℝ n).injective; rw [map_zero]
    apply AddMonoidAlgebra.ext; apply Finsupp.ext; intro d
    change (MvPolynomial.finSuccEquiv ℝ n P).coeff d = 0
    exact mvPoly_eq_zero_of_eval_eq_zero ((MvPolynomial.finSuccEquiv ℝ n P).coeff d) fun y => by
      let q : Polynomial ℝ := (MvPolynomial.finSuccEquiv ℝ n P).map (MvPolynomial.eval y)
      have hq : q = 0 := Polynomial.funext fun x => by
        rw [Polynomial.eval_zero]; change Polynomial.eval x q = 0
        rw [mvPoly_eval_finSucc']; exact h (Fin.cons x y)
      simpa [q] using congrArg (fun p : Polynomial ℝ => p.coeff d) hq

private theorem continuous_eval_mvPoly {n : ℕ} (P : MvPolynomial (Fin n) ℝ) :
    Continuous (fun x : Fin n → ℝ => MvPolynomial.eval x P) := by
  induction P using MvPolynomial.induction_on with
  | C a => simp only [MvPolynomial.eval_C]; exact continuous_const
  | add p q hp hq => simp only [map_add]; exact hp.add hq
  | mul_X p i hp => simp only [map_mul, MvPolynomial.eval_X]; exact hp.mul (continuous_apply i)

private theorem continuous_det_leafMatrix (T : Tensor3 ℝ 4 4 4) :
    Continuous (fun x : Fin 4 → ℝ => (leafMatrix T x).det) := by
  have h : (fun x : Fin 4 → ℝ => (leafMatrix T x).det) =
      fun x => MvPolynomial.eval x (detPoly T) := funext fun x => (eval_detPoly T x).symm
  rw [h]; exact continuous_eval_mvPoly (detPoly T)

private theorem continuousAt_finset_sum' {α ι : Type*} [TopologicalSpace α]
    (s : Finset ι) (f : ι → α → ℝ) {a : α}
    (hf : ∀ i ∈ s, ContinuousAt (f i) a) :
    ContinuousAt (fun x => ∑ i ∈ s, f i x) a := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using continuousAt_const
  | insert i s hi ih =>
    have hfun : (fun x => ∑ j ∈ insert i s, f j x) = fun x => f i x + ∑ j ∈ s, f j x :=
      funext fun x => Finset.sum_insert hi
    rw [hfun]
    exact (hf i (Finset.mem_insert_self i s)).add
      (ih fun j hj => hf j (Finset.mem_insert_of_mem hj))

private theorem continuousAt_finset_prod' {α ι : Type*} [TopologicalSpace α]
    (s : Finset ι) (f : ι → α → ℝ) {a : α}
    (hf : ∀ i ∈ s, ContinuousAt (f i) a) :
    ContinuousAt (fun x => ∏ i ∈ s, f i x) a := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using continuousAt_const
  | insert i s hi ih =>
    have hfun : (fun x => ∏ j ∈ insert i s, f j x) = fun x => f i x * ∏ j ∈ s, f j x :=
      funext fun x => Finset.prod_insert hi
    rw [hfun]
    exact (hf i (Finset.mem_insert_self i s)).mul
      (ih fun j hj => hf j (Finset.mem_insert_of_mem hj))

private theorem continuousAt_det_fin7 {α : Type*} [TopologicalSpace α]
    {f : α → Matrix (Fin 7) (Fin 7) ℝ} {a : α}
    (hf : ∀ i j, ContinuousAt (fun x => f x i j) a) :
    ContinuousAt (fun x => (f x).det) a := by
  have h : (fun x => (f x).det) = fun x =>
      ∑ σ : Equiv.Perm (Fin 7), ((Equiv.Perm.sign σ : ℤ) : ℝ) * ∏ i : Fin 7, f x (σ i) i := by
    funext x; rw [Matrix.det_apply]
    refine Finset.sum_congr rfl fun σ _ => ?_
    simp [Units.smul_def, zsmul_eq_mul]
  rw [h]
  exact continuousAt_finset_sum' Finset.univ _ fun σ _ =>
    continuousAt_const.mul (continuousAt_finset_prod' Finset.univ _ fun i _ => hf (σ i) i)

private lemma totalDegree_finset_sum_le {ι σ R : Type*} [CommSemiring R]
    (s : Finset ι) (f : ι → MvPolynomial σ R) (n : ℕ)
    (h : ∀ i ∈ s, (f i).totalDegree ≤ n) : (∑ i ∈ s, f i).totalDegree ≤ n := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact (MvPolynomial.totalDegree_add _ _).trans
      (max_le (h a (Finset.mem_insert_self a s))
        (ih fun i hi => h i (Finset.mem_insert_of_mem hi)))

private lemma totalDegree_finset_prod_le {ι σ R : Type*} [CommSemiring R]
    (s : Finset ι) (f : ι → MvPolynomial σ R) :
    (∏ i ∈ s, f i).totalDegree ≤ ∑ i ∈ s, (f i).totalDegree := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.prod_insert ha, Finset.sum_insert ha]
    exact (MvPolynomial.totalDegree_mul _ _).trans (Nat.add_le_add_left ih _)

private def linearPullback (M : Matrix (Fin 4) (Fin 4) ℝ) :
    MvPolynomial (Fin 4) ℝ →ₐ[ℝ] MvPolynomial (Fin 4) ℝ :=
  MvPolynomial.aeval fun i => ∑ j : Fin 4, MvPolynomial.C (M i j) * MvPolynomial.X j

private theorem eval_linearPullback (M : Matrix (Fin 4) (Fin 4) ℝ)
    (F : MvPolynomial (Fin 4) ℝ) (x : Fin 4 → ℝ) :
    MvPolynomial.eval x (linearPullback M F) = MvPolynomial.eval (M *ᵥ x) F := by
  induction F using MvPolynomial.induction_on with
  | C r => simp [linearPullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp =>
    rw [map_mul, map_mul, map_mul, hp]; congr 1
    simp [linearPullback, Matrix.mulVec, dotProduct]

private theorem linearPullback_comp (M N : Matrix (Fin 4) (Fin 4) ℝ)
    (F : MvPolynomial (Fin 4) ℝ) :
    linearPullback N (linearPullback M F) = linearPullback (M * N) F := by
  have hX (i : Fin 4) :
      linearPullback N (linearPullback M (MvPolynomial.X i)) =
        linearPullback (M * N) (MvPolynomial.X i) := by
    simp only [linearPullback, MvPolynomial.aeval_X, map_sum, map_mul, MvPolynomial.aeval_C,
      MvPolynomial.algebraMap_eq, Matrix.mul_apply, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => by ring
  induction F using MvPolynomial.induction_on with
  | C r => simp [linearPullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp => rw [map_mul, map_mul, map_mul, hp, hX i]

private theorem linearPullback_id (F : MvPolynomial (Fin 4) ℝ) :
    linearPullback (1 : Matrix (Fin 4) (Fin 4) ℝ) F = F := by
  induction F using MvPolynomial.induction_on with
  | C r => simp [linearPullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp => rw [map_mul, hp]; congr 1; simp [linearPullback, Matrix.one_apply]

private def linearPullbackEquiv (M : Matrix (Fin 4) (Fin 4) ℝ) (hM : M.det ≠ 0) :
    MvPolynomial (Fin 4) ℝ ≃+* MvPolynomial (Fin 4) ℝ where
  toFun := linearPullback M
  invFun := linearPullback M⁻¹
  left_inv F := by
    rw [linearPullback_comp, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM), linearPullback_id]
  right_inv F := by
    rw [linearPullback_comp, Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hM), linearPullback_id]
  map_mul' := map_mul (linearPullback M)
  map_add' := map_add (linearPullback M)

private theorem squarefree_of_ringEquiv {R S : Type*} [CommRing R] [CommRing S]
    (e : R ≃+* S) {x : R} (hx : Squarefree x) : Squarefree (e x) := by
  intro y hy
  obtain ⟨z, hz⟩ := hy
  have h1 : e.symm y * e.symm y ∣ x := ⟨e.symm z, by
    have := congrArg e.symm hz
    simpa [map_mul] using this⟩
  have hu : IsUnit (e.symm y) := hx (e.symm y) h1
  simpa using hu.map e.toMonoidHom

private theorem exists_bezout_of_coprime_fraction {n : ℕ}
    (P Q : Polynomial (MvPolynomial (Fin n) ℝ))
    (hcop : IsCoprime
      (P.map (algebraMap (MvPolynomial (Fin n) ℝ) (FractionRing (MvPolynomial (Fin n) ℝ))))
      (Q.map (algebraMap (MvPolynomial (Fin n) ℝ) (FractionRing (MvPolynomial (Fin n) ℝ))))) :
    ∃ (A B : Polynomial (MvPolynomial (Fin n) ℝ)) (D : MvPolynomial (Fin n) ℝ),
      D ≠ 0 ∧ A * P + B * Q = Polynomial.C D := by
  classical
  let R := MvPolynomial (Fin n) ℝ; let K := FractionRing R; let ι : R →+* K := algebraMap R K
  have hι_inj : Function.Injective ι := IsFractionRing.injective R K
  obtain ⟨AK, BK, hbez⟩ := hcop
  let S : Finset (Fin 2 × ℕ) :=
    (AK.support.image fun k => ((0 : Fin 2), k)) ∪ (BK.support.image fun k => ((1 : Fin 2), k))
  obtain ⟨d, hd⟩ := IsLocalization.exist_integer_multiples (nonZeroDivisors R) S
    (fun p => if p.1 = 0 then AK.coeff p.2 else BK.coeff p.2)
  have hA_int (k : ℕ) : ∃ r : R, ι r = ι d.1 * AK.coeff k := by
    by_cases hk : k ∈ AK.support
    · obtain ⟨r, hr⟩ := hd (0, k) (Finset.mem_union_left _ (Finset.mem_image_of_mem _ hk))
      exact ⟨r, by simpa [Algebra.smul_def, ι] using hr⟩
    · exact ⟨0, by simp [Polynomial.notMem_support_iff.mp hk]⟩
  have hB_int (k : ℕ) : ∃ r : R, ι r = ι d.1 * BK.coeff k := by
    by_cases hk : k ∈ BK.support
    · obtain ⟨r, hr⟩ := hd (1, k) (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hk))
      exact ⟨r, by simpa [Algebra.smul_def, ι] using hr⟩
    · exact ⟨0, by simp [Polynomial.notMem_support_iff.mp hk]⟩
  choose aR haR using hA_int; choose bR hbR using hB_int
  let A : Polynomial R := ∑ k ∈ AK.support, Polynomial.monomial k (aR k)
  let B : Polynomial R := ∑ k ∈ BK.support, Polynomial.monomial k (bR k)
  have hmap_sum (H : Polynomial K) (f : ℕ → R) (hf : ∀ k, ι (f k) = ι d.1 * H.coeff k) :
      (∑ k ∈ H.support, Polynomial.monomial k (f k)).map ι = Polynomial.C (ι d.1) * H := by
    ext k; rw [Polynomial.coeff_map, Polynomial.coeff_C_mul, ← Polynomial.lcoeff_apply, map_sum]
    simp only [Polynomial.lcoeff_apply, Polynomial.coeff_monomial, Finsupp.single_apply, Finset.sum_ite_eq']
    split_ifs with hk
    · exact hf k
    · simp [Polynomial.notMem_support_iff.mp hk]
  refine ⟨A, B, d.1, nonZeroDivisors.ne_zero d.2, ?_⟩
  apply Polynomial.map_injective ι hι_inj
  rw [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_mul, Polynomial.map_C,
    hmap_sum AK aR haR, hmap_sum BK bR hbR]
  calc Polynomial.C (ι d.1) * AK * P.map ι + Polynomial.C (ι d.1) * BK * Q.map ι
      = Polynomial.C (ι d.1) * (AK * P.map ι + BK * Q.map ι) := by ring
    _ = Polynomial.C (ι d.1) := by rw [hbez, mul_one]

private theorem exists_bezout_squarefree_deriv {n : ℕ}
    (P : Polynomial (MvPolynomial (Fin n) ℝ)) (hP_mon : P.Monic)
    (hsqf : Squarefree P) :
    ∃ (A B : Polynomial (MvPolynomial (Fin n) ℝ)) (D : MvPolynomial (Fin n) ℝ),
      D ≠ 0 ∧ A * P + B * P.derivative = Polynomial.C D := by
  let R := MvPolynomial (Fin n) ℝ; let K := FractionRing R; let ι : R →+* K := algebraMap R K
  have hcop : IsCoprime (P.map ι) (P.derivative.map ι) := by
    rw [← Polynomial.derivative_map]
    set g := EuclideanDomain.gcd (P.map ι) (P.map ι).derivative
    have hgu : IsUnit g := by
      by_contra hnu
      have hg0 : g ≠ 0 := fun h0 => by
        have hdv : g ∣ P.map ι := EuclideanDomain.gcd_dvd_left (P.map ι) (P.map ι).derivative
        rw [h0, zero_dvd_iff] at hdv
        exact (hP_mon.map ι).ne_zero hdv
      obtain ⟨q, hq_irr, hqg⟩ := WfDvdMonoid.exists_irreducible_factor hnu hg0
      have hqP : q ∣ P.map ι := hqg.trans (EuclideanDomain.gcd_dvd_left _ _)
      have hqPd : q ∣ (P.map ι).derivative := hqg.trans (EuclideanDomain.gcd_dvd_right _ _)
      obtain ⟨S, hS⟩ := hqP
      have hd : (P.map ι).derivative = q.derivative * S + q * S.derivative := by
        rw [hS, Polynomial.derivative_mul]
      have hq_mul : q ∣ q.derivative * S := by
        obtain ⟨W, hW⟩ := hqPd
        exact ⟨W - S.derivative, by linear_combination hW - hd⟩
      have hq_deg : 1 ≤ q.natDegree := by
        by_contra hlt
        have hC := Polynomial.eq_C_of_natDegree_eq_zero (by omega : q.natDegree = 0)
        exact hq_irr.not_isUnit (by
          rw [hC]
          exact (isUnit_iff_ne_zero.mpr fun h0 =>
            hq_irr.ne_zero (by rw [hC, h0, map_zero])).map Polynomial.C)
      have hqd_ne : q.derivative ≠ 0 := fun h0 => by
        have hc := congrArg (fun p : Polynomial K => p.coeff (q.natDegree - 1)) h0
        rw [Polynomial.coeff_derivative, Polynomial.coeff_zero,
          show q.natDegree - 1 + 1 = q.natDegree by omega,
          show ((q.natDegree - 1 : ℕ) : K) + 1 = (q.natDegree : K) by
            exact_mod_cast (by omega : q.natDegree - 1 + 1 = q.natDegree)] at hc
        exact mul_ne_zero (Polynomial.leadingCoeff_ne_zero.mpr hq_irr.ne_zero)
          (Nat.cast_ne_zero.mpr (by omega)) hc
      have hq_ndvd : ¬ q ∣ q.derivative := fun h => by
        have hle := Polynomial.natDegree_le_of_dvd h hqd_ne
        have hlt := Polynomial.natDegree_derivative_lt (p := q) (by omega)
        omega
      have hqS : q ∣ S :=
        ((UniqueFactorizationMonoid.irreducible_iff_prime.mp hq_irr).dvd_or_dvd hq_mul).resolve_left
          hq_ndvd
      have hq2 : q ^ 2 ∣ P.map ι := by
        obtain ⟨T', rfl⟩ := hqS; exact ⟨T', by rw [hS]; ring⟩
      let : NormalizedGCDMonoid R := Classical.arbitrary _
      let q' : Polynomial R := IsLocalization.integerNormalization (nonZeroDivisors R) q
      let q₀ : Polynomial R := q'.primPart
      have hq₀_nu : ¬ IsUnit q₀ := fun hu =>
        hq_irr.not_isUnit (Polynomial.isUnit_or_eq_zero_of_isUnit_integerNormalization_primPart
          hq_irr.ne_zero hu)
      have hq'_ne : q' ≠ 0 := fun h0 =>
        hq_irr.ne_zero ((IsFractionRing.integerNormalization_eq_zero_iff (K := K)).mp h0)
      have hq₀_prim : q₀.IsPrimitive := q'.isPrimitive_primPart
      obtain ⟨c, hc0, hc⟩ := IsLocalization.integerNormalization_spec (nonZeroDivisors R) q
      have hq'_eq : q' = Polynomial.C q'.content * q₀ := q'.eq_C_content_mul_primPart
      have hq₀_dvd_q : q₀.map ι ∣ q := by
        have hmap : Polynomial.C (ι q'.content) * q₀.map ι = Polynomial.C (ι c) * q := by
          have h1 := congrArg (Polynomial.map ι) hq'_eq
          rw [Polynomial.map_mul, Polynomial.map_C] at h1
          rw [← h1, hc, Algebra.smul_def, Polynomial.algebraMap_apply]
        refine ⟨Polynomial.C ((ι c)⁻¹ * ι q'.content), ?_⟩
        have hcinv : ι c ≠ 0 := by
          intro h0
          exact nonZeroDivisors.ne_zero hc0 ((injective_iff_map_eq_zero ι).mp (IsFractionRing.injective R K) c h0)
        calc q = Polynomial.C (ι c)⁻¹ * (Polynomial.C (ι c) * q) := by
              rw [← mul_assoc, ← Polynomial.C_mul, inv_mul_cancel₀ hcinv, map_one, one_mul]
          _ = Polynomial.C (ι c)⁻¹ * (Polynomial.C (ι q'.content) * q₀.map ι) := by rw [← hmap]
          _ = q₀.map ι * Polynomial.C ((ι c)⁻¹ * ι q'.content) := by rw [Polynomial.C_mul]; ring
      have hq₀2_prim : (q₀ ^ 2).IsPrimitive := by
        rw [pow_two]; exact hq₀_prim.mul hq₀_prim
      have hq₀2_dvdK : (q₀ ^ 2).map ι ∣ P.map ι := by
        rw [Polynomial.map_pow]
        exact (pow_dvd_pow_of_dvd hq₀_dvd_q 2).trans hq2
      have hq₀2_dvd : q₀ * q₀ ∣ P := by
        rw [← pow_two]
        exact (Polynomial.IsPrimitive.dvd_iff_fraction_map_dvd_fraction_map K hq₀2_prim).mpr
          hq₀2_dvdK
      exact hq₀_nu (hsqf q₀ hq₀2_dvd)
    obtain ⟨u, hu⟩ := hgu
    refine ⟨↑u⁻¹ * EuclideanDomain.gcdA (P.map ι) (P.map ι).derivative,
      ↑u⁻¹ * EuclideanDomain.gcdB (P.map ι) (P.map ι).derivative, ?_⟩
    have hbez := EuclideanDomain.gcd_eq_gcd_ab (P.map ι) (P.map ι).derivative
    calc (↑u⁻¹ * EuclideanDomain.gcdA (P.map ι) (P.map ι).derivative) * P.map ι +
          (↑u⁻¹ * EuclideanDomain.gcdB (P.map ι) (P.map ι).derivative) * (P.map ι).derivative
        = ↑u⁻¹ * (P.map ι * EuclideanDomain.gcdA (P.map ι) (P.map ι).derivative +
            (P.map ι).derivative * EuclideanDomain.gcdB (P.map ι) (P.map ι).derivative) := by ring
      _ = ↑u⁻¹ * g := by rw [← hbez]
      _ = ↑u⁻¹ * ↑u := by rw [← hu]
      _ = 1 := Units.inv_mul u
  exact exists_bezout_of_coprime_fraction P P.derivative hcop

/-- `7 × 7` Sylvester matrix of a quartic `c₄ X⁴ + c₃ X³ + c₂ X² + c₁ X + c₀` and its derivative. -/
private def sylMat {K : Type*} [CommRing K] (c₀ c₁ c₂ c₃ c₄ : K) : Matrix (Fin 7) (Fin 7) K :=
  Matrix.of ![
    ![c₄,     c₃,     c₂,     c₁, c₀, 0,  0 ],
    ![0,      c₄,     c₃,     c₂, c₁, c₀, 0 ],
    ![0,      0,      c₄,     c₃, c₂, c₁, c₀],
    ![4 * c₄, 3 * c₃, 2 * c₂, c₁, 0,  0,  0 ],
    ![0,      4 * c₄, 3 * c₃, 2 * c₂, c₁, 0,  0 ],
    ![0,      0,      4 * c₄, 3 * c₃, 2 * c₂, c₁, 0 ],
    ![0,      0,      0,      4 * c₄, 3 * c₃, 2 * c₂, c₁]
  ]

private lemma sylMat_map {K L : Type*} [CommRing K] [CommRing L] (f : K →+* L)
    (c₀ c₁ c₂ c₃ c₄ : K) :
    (sylMat c₀ c₁ c₂ c₃ c₄).map f = sylMat (f c₀) (f c₁) (f c₂) (f c₃) (f c₄) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [sylMat, map_ofNat]

private theorem continuousAt_sylMat_det {α : Type*} [TopologicalSpace α]
    {f₀ f₁ f₂ f₃ f₄ : α → ℝ} {a : α}
    (h₀ : ContinuousAt f₀ a) (h₁ : ContinuousAt f₁ a) (h₂ : ContinuousAt f₂ a)
    (h₃ : ContinuousAt f₃ a) (h₄ : ContinuousAt f₄ a) :
    ContinuousAt (fun x => (sylMat (f₀ x) (f₁ x) (f₂ x) (f₃ x) (f₄ x)).det) a := by
  refine continuousAt_det_fin7 fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    dsimp only [sylMat, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val, Matrix.head_cons]
  all_goals first
    | exact continuousAt_const
    | exact h₀
    | exact h₁
    | exact h₂
    | exact h₃
    | exact h₄
    | exact continuousAt_const.mul h₂
    | exact continuousAt_const.mul h₃
    | exact continuousAt_const.mul h₄

private lemma sylMat_mulVec_powers (c₀ c₁ c₂ c₃ c₄ u : ℝ) :
    let f : Polynomial ℝ :=
      C c₄ * X ^ 4 + C c₃ * X ^ 3 + C c₂ * X ^ 2 + C c₁ * X + C c₀
    let v : Fin 7 → ℝ := ![u ^ 6, u ^ 5, u ^ 4, u ^ 3, u ^ 2, u, 1]
    (sylMat c₀ c₁ c₂ c₃ c₄) *ᵥ v =
      ![u ^ 2 * f.eval u, u * f.eval u, f.eval u,
        u ^ 3 * f.derivative.eval u, u ^ 2 * f.derivative.eval u,
        u * f.derivative.eval u, f.derivative.eval u] := by
  intro f v
  have hf : f.eval u = c₄ * u ^ 4 + c₃ * u ^ 3 + c₂ * u ^ 2 + c₁ * u + c₀ := by
    simp [f]
  have hfd : f.derivative.eval u = 4 * c₄ * u ^ 3 + 3 * c₃ * u ^ 2 + 2 * c₂ * u + c₁ := by
    simp only [f, derivative_add, derivative_mul, derivative_C, derivative_X_pow, derivative_X,
      zero_mul, zero_add, mul_one, add_zero, eval_add, eval_mul, eval_C, eval_pow, eval_X]
    ring
  ext i
  fin_cases i <;>
    simp [sylMat, v, Matrix.mulVec, dotProduct, Fin.sum_univ_succ, hf, hfd] <;> ring

private theorem sylMat_det_eq_zero_of_double_root (c₀ c₁ c₂ c₃ c₄ u : ℝ)
    (h0 : c₄ * u ^ 4 + c₃ * u ^ 3 + c₂ * u ^ 2 + c₁ * u + c₀ = 0)
    (h1 : 4 * c₄ * u ^ 3 + 3 * c₃ * u ^ 2 + 2 * c₂ * u + c₁ = 0) :
    (sylMat c₀ c₁ c₂ c₃ c₄).det = 0 := by
  let f : Polynomial ℝ := C c₄ * X ^ 4 + C c₃ * X ^ 3 + C c₂ * X ^ 2 + C c₁ * X + C c₀
  let v : Fin 7 → ℝ := ![u ^ 6, u ^ 5, u ^ 4, u ^ 3, u ^ 2, u, 1]
  have hv_ne : v ≠ 0 := fun hv => by
    have := congrFun hv 6; simp [v] at this
  have hfe : f.eval u = 0 := by simpa [f] using h0
  have hfde : f.derivative.eval u = 0 := by
    have : f.derivative.eval u = 4 * c₄ * u ^ 3 + 3 * c₃ * u ^ 2 + 2 * c₂ * u + c₁ := by
      simp only [f, derivative_add, derivative_mul, derivative_C, derivative_X_pow, derivative_X,
        zero_mul, zero_add, mul_one, add_zero, eval_add, eval_mul, eval_C, eval_pow, eval_X]
      ring
    rw [this, h1]
  have hmv : sylMat c₀ c₁ c₂ c₃ c₄ *ᵥ v = 0 := by
    rw [sylMat_mulVec_powers, hfe, hfde]
    ext i; fin_cases i <;> simp
  exact Matrix.exists_mulVec_eq_zero_iff.mp ⟨v, hv_ne, hmv⟩

private theorem sylMat_det_ne_zero_of_isCoprime (c₀ c₁ c₂ c₃ c₄ : ℝ) (hc₄ : c₄ ≠ 0)
    (hcop : IsCoprime
      (C c₄ * X ^ 4 + C c₃ * X ^ 3 + C c₂ * X ^ 2 + C c₁ * X + C c₀)
      (C c₄ * X ^ 4 + C c₃ * X ^ 3 + C c₂ * X ^ 2 + C c₁ * X + C c₀).derivative) :
    (sylMat c₀ c₁ c₂ c₃ c₄).det ≠ 0 := by
  intro hdet
  let f : Polynomial ℝ := C c₄ * X ^ 4 + C c₃ * X ^ 3 + C c₂ * X ^ 2 + C c₁ * X + C c₀
  have hdetT : (sylMat c₀ c₁ c₂ c₃ c₄)ᵀ.det = 0 := by rw [Matrix.det_transpose, hdet]
  obtain ⟨w, hw_ne, hw⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdetT
  let g : Polynomial ℝ := C (w 0) * X ^ 2 + C (w 1) * X + C (w 2)
  let h : Polynomial ℝ := C (w 3) * X ^ 3 + C (w 4) * X ^ 2 + C (w 5) * X + C (w 6)
  have hgh : g * f + h * f.derivative = 0 := by
    apply Polynomial.funext; intro u
    let v : Fin 7 → ℝ := ![u ^ 6, u ^ 5, u ^ 4, u ^ 3, u ^ 2, u, 1]
    have hvec : w ᵥ* sylMat c₀ c₁ c₂ c₃ c₄ = (sylMat c₀ c₁ c₂ c₃ c₄)ᵀ *ᵥ w := by
      ext j; simp [Matrix.vecMul, Matrix.mulVec, dotProduct, mul_comm]
    have hdot : w ⬝ᵥ (sylMat c₀ c₁ c₂ c₃ c₄ *ᵥ v) = 0 := by
      rw [Matrix.dotProduct_mulVec, hvec, hw, zero_dotProduct]
    rw [sylMat_mulVec_powers] at hdot
    have hexpand : w ⬝ᵥ ![u ^ 2 * f.eval u, u * f.eval u, f.eval u,
        u ^ 3 * f.derivative.eval u, u ^ 2 * f.derivative.eval u,
        u * f.derivative.eval u, f.derivative.eval u] =
        (w 0 * u ^ 2 + w 1 * u + w 2) * f.eval u +
        (w 3 * u ^ 3 + w 4 * u ^ 2 + w 5 * u + w 6) * f.derivative.eval u := by
      simp [dotProduct, Fin.sum_univ_succ]; ring
    rw [hexpand] at hdot
    simpa [g, h] using hdot
  have hf_deg : f.natDegree = 4 := by
    have hcoeff4 : f.coeff 4 = c₄ := by
      simp [f, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul]
    have hle : f.natDegree ≤ 4 := by
      refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun n hn => ?_
      simp only [f, Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
        Polynomial.coeff_X, Polynomial.coeff_C]
      have h4 : n ≠ 4 := by omega
      have h3 : n ≠ 3 := by omega
      have h2 : n ≠ 2 := by omega
      have h1 : 1 ≠ n := by omega
      have h0 : n ≠ 0 := by omega
      simp [h4, h3, h2, h1, h0]
    have hge : 4 ≤ f.natDegree := Polynomial.le_natDegree_of_ne_zero (by rw [hcoeff4]; exact hc₄)
    omega
  have hf_ne : f ≠ 0 := fun h0 => hc₄ (by
    have := congrArg (fun p : Polynomial ℝ => p.coeff 4) h0
    simpa [f, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul] using this)
  have hh_deg : h.natDegree ≤ 3 := by
    refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun n hn => ?_
    simp only [h, Polynomial.coeff_add, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
      Polynomial.coeff_X, Polynomial.coeff_C]
    have h3 : n ≠ 3 := by omega
    have h2 : n ≠ 2 := by omega
    have h1 : 1 ≠ n := by omega
    have h0 : n ≠ 0 := by omega
    simp [h3, h2, h1, h0]
  have hf_dvd_hfd : f ∣ h * f.derivative := ⟨-g, by linear_combination hgh⟩
  have hf_dvd_h : f ∣ h := hcop.dvd_of_dvd_mul_right hf_dvd_hfd
  by_cases hh0 : h = 0
  · have hg0 : g = 0 := by
      rw [hh0, zero_mul, add_zero] at hgh
      exact (mul_eq_zero.mp hgh).resolve_right hf_ne
    apply hw_ne; ext i; fin_cases i
    · have := congrArg (fun p : Polynomial ℝ => p.coeff 2) hg0
      simpa [g, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul] using this
    · have := congrArg (fun p : Polynomial ℝ => p.coeff 1) hg0
      simpa [g, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul] using this
    · have := congrArg (fun p : Polynomial ℝ => p.coeff 0) hg0
      simpa [g, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul] using this
    · have := congrArg (fun p : Polynomial ℝ => p.coeff 3) hh0
      simpa [h, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul] using this
    · have := congrArg (fun p : Polynomial ℝ => p.coeff 2) hh0
      simpa [h, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul] using this
    · have := congrArg (fun p : Polynomial ℝ => p.coeff 1) hh0
      simpa [h, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul] using this
    · have := congrArg (fun p : Polynomial ℝ => p.coeff 0) hh0
      simpa [h, Polynomial.coeff_X_pow, Polynomial.coeff_C_mul] using this
  · have hle := Polynomial.natDegree_le_of_dvd hf_dvd_h hh0
    omega

/-- Determinant of `u • A + B` as a univariate polynomial in `u` of degree `≤ 4`. -/
private def detLinePoly (A B : Matrix (Fin 4) (Fin 4) ℝ) : Polynomial ℝ :=
  (Matrix.of fun i j => Polynomial.C (B i j) + Polynomial.C (A i j) * Polynomial.X).det

private theorem eval_detLinePoly (A B : Matrix (Fin 4) (Fin 4) ℝ) (u : ℝ) :
    (detLinePoly A B).eval u = (u • A + B).det := by
  unfold detLinePoly
  rw [← Polynomial.coe_evalRingHom, RingHom.map_det]
  congr 1; ext i j
  simp [RingHom.mapMatrix_apply, Matrix.map_apply]
  ring

private theorem natDegree_detLinePoly_le (A B : Matrix (Fin 4) (Fin 4) ℝ) :
    (detLinePoly A B).natDegree ≤ 4 := by
  unfold detLinePoly
  rw [Matrix.det_apply]
  refine Polynomial.natDegree_sum_le_of_forall_le Finset.univ
    (fun σ : Equiv.Perm (Fin 4) =>
      Equiv.Perm.sign σ • ∏ i : Fin 4,
        (Matrix.of fun i j => Polynomial.C (B i j) + Polynomial.C (A i j) * Polynomial.X) (σ i) i)
    fun σ _ => ?_
  simp only [Matrix.of_apply]
  have h1 : ∀ i : Fin 4,
      (Polynomial.C (B (σ i) i) + Polynomial.C (A (σ i) i) * Polynomial.X).natDegree ≤ 1 := by
    intro i
    refine (Polynomial.natDegree_add_le _ _).trans (max_le (by simp) ?_)
    exact (Polynomial.natDegree_C_mul_le _ _).trans Polynomial.natDegree_X_le
  have hsmul :
      ((Equiv.Perm.sign σ • ∏ i : Fin 4,
        (Polynomial.C (B (σ i) i) + Polynomial.C (A (σ i) i) * Polynomial.X))).natDegree ≤
      (∏ i : Fin 4,
        (Polynomial.C (B (σ i) i) + Polynomial.C (A (σ i) i) * Polynomial.X)).natDegree := by
    rw [Units.smul_def, zsmul_eq_mul, show ((Equiv.Perm.sign σ : ℤ) : Polynomial ℝ) =
      Polynomial.C ((Equiv.Perm.sign σ : ℤ) : ℝ) by simp]
    exact Polynomial.natDegree_C_mul_le _ _
  refine hsmul.trans ?_
  refine (Polynomial.natDegree_prod_le Finset.univ _).trans ?_
  calc ∑ i : Fin 4,
        (Polynomial.C (B (σ i) i) + Polynomial.C (A (σ i) i) * Polynomial.X).natDegree
      ≤ ∑ _i : Fin 4, (1 : ℕ) :=
        Finset.sum_le_sum (f := fun i : Fin 4 =>
          (Polynomial.C (B (σ i) i) + Polynomial.C (A (σ i) i) * Polynomial.X).natDegree)
          fun i _ => h1 i
    _ = 4 := by simp

private theorem detLinePoly_eq_coeffs (A B : Matrix (Fin 4) (Fin 4) ℝ) :
    let p := detLinePoly A B
    p = C (p.coeff 4) * X ^ 4 + C (p.coeff 3) * X ^ 3 + C (p.coeff 2) * X ^ 2 +
        C (p.coeff 1) * X + C (p.coeff 0) := by
  intro p
  have hle : p.natDegree ≤ 4 := natDegree_detLinePoly_le A B
  apply Polynomial.funext; intro u
  rw [Polynomial.eval_eq_sum_range' (n := 5) (by omega)]
  simp [Finset.sum_range_succ]; ring

private theorem detLinePoly_coeff4 (A B : Matrix (Fin 4) (Fin 4) ℝ) :
    (detLinePoly A B).coeff 4 = A.det := by
  let p := detLinePoly A B
  have heq : p = C (p.coeff 4) * X ^ 4 + C (p.coeff 3) * X ^ 3 + C (p.coeff 2) * X ^ 2 +
      C (p.coeff 1) * X + C (p.coeff 0) := detLinePoly_eq_coeffs A B
  have hinv (s : ℝ) (hs : s ≠ 0) :
      (A + s • B).det =
        p.coeff 4 + p.coeff 3 * s + p.coeff 2 * s ^ 2 + p.coeff 1 * s ^ 3 + p.coeff 0 * s ^ 4 := by
    have h1 : (A + s • B).det = s ^ 4 * (s⁻¹ • A + B).det := by
      have hm : A + s • B = s • (s⁻¹ • A + B) := by
        rw [smul_add, smul_smul, mul_inv_cancel₀ hs, one_smul]
      rw [hm, Matrix.det_smul, Fintype.card_fin]
    rw [h1, ← eval_detLinePoly A B s⁻¹]
    change s ^ 4 * p.eval s⁻¹ = _
    conv_lhs => rw [heq]
    simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow,
      Polynomial.eval_X]
    field_simp [hs]
  have hc1 : Continuous (fun s : ℝ => (A + s • B).det) :=
    (continuous_const.add (continuous_id.smul continuous_const)).matrix_det
  have hc2 : Continuous (fun s : ℝ =>
      p.coeff 4 + p.coeff 3 * s + p.coeff 2 * s ^ 2 + p.coeff 1 * s ^ 3 + p.coeff 0 * s ^ 4) := by
    fun_prop
  have hlim : Filter.Tendsto (fun n : ℕ => (1 : ℝ) / ((n : ℝ) + 1)) Filter.atTop (nhds 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have ht1 : Filter.Tendsto (fun n : ℕ => (A + ((1 : ℝ) / ((n : ℝ) + 1)) • B).det)
      Filter.atTop (nhds (A + (0 : ℝ) • B).det) := (hc1.tendsto 0).comp hlim
  have ht2 := (hc2.tendsto 0).comp hlim
  have hev : (fun n : ℕ => (A + ((1 : ℝ) / ((n : ℝ) + 1)) • B).det) =
      (fun n : ℕ => p.coeff 4 + p.coeff 3 * ((1 : ℝ) / ((n : ℝ) + 1)) +
        p.coeff 2 * ((1 : ℝ) / ((n : ℝ) + 1)) ^ 2 +
        p.coeff 1 * ((1 : ℝ) / ((n : ℝ) + 1)) ^ 3 +
        p.coeff 0 * ((1 : ℝ) / ((n : ℝ) + 1)) ^ 4) := by
    funext n; exact hinv _ (by positivity)
  rw [hev] at ht1
  have h0 := tendsto_nhds_unique ht1 ht2
  simpa using h0.symm

/-- Lagrange interpolation coefficients of a degree-≤-4 polynomial from its values at `0, ±1, ±2`. -/
private lemma lagrange_quartic_coeffs {p : Polynomial ℝ} (hdeg : p.natDegree ≤ 4) :
    p.coeff 0 = p.eval 0 ∧
    p.coeff 1 = (8 * (p.eval 1 - p.eval (-1)) - (p.eval 2 - p.eval (-2))) / 12 ∧
    p.coeff 2 = (16 * (p.eval 1 + p.eval (-1)) - (p.eval 2 + p.eval (-2)) - 30 * p.eval 0) / 24 ∧
    p.coeff 3 = ((p.eval 2 - p.eval (-2)) - 2 * (p.eval 1 - p.eval (-1))) / 12 ∧
    p.coeff 4 = ((p.eval 2 + p.eval (-2)) - 4 * (p.eval 1 + p.eval (-1)) + 6 * p.eval 0) / 24 := by
  have hev (u : ℝ) :
      p.eval u = p.coeff 4 * u ^ 4 + p.coeff 3 * u ^ 3 + p.coeff 2 * u ^ 2 +
        p.coeff 1 * u + p.coeff 0 := by
    rw [Polynomial.eval_eq_sum_range' (n := 5) (by omega)]
    simp [Finset.sum_range_succ]; ring
  rw [hev 0, hev 1, hev (-1), hev 2, hev (-2)]
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

private theorem poly_deriv_eq_zero_of_nonneg {f : Polynomial ℝ} {r : ℝ}
    (hnn : ∀ t : ℝ, 0 ≤ f.eval t) (hr : f.eval r = 0) : f.derivative.eval r = 0 := by
  have hmin : IsLocalMin (fun t : ℝ => f.eval t) r :=
    (isMinOn_univ_iff.mpr fun t => by rw [hr]; exact hnn t).isLocalMin Filter.univ_mem
  have hd : HasDerivAt (fun t : ℝ => f.eval t) (f.derivative.eval r) r := by
    simpa using Polynomial.hasDerivAt_aeval f r
  exact hmin.hasDerivAt_eq_zero hd

/-! ### Section 2: Step 1 — Taylor Expansion at `p` and Double-Zero Normalization -/

private theorem exists_doubleZero_normalization
    (T : Tensor3 ℝ 4 4 4) (hnon : IsNonERNormalizedSemidefinite T)
    (p : Fin 4 → ℝ) (hdetp : (leafMatrix T p).det = 0)
    (hnc : ∃ (x : Fin 4 → ℝ) (s : ℝ), (leafMatrix T (x + s • p)).det ≠ (leafMatrix T x).det) :
    ∃ x₀ : Fin 4 → ℝ,
      0 < (leafMatrix T x₀).det ∧
      (∀ t : ℝ, 0 < (leafMatrix T (x₀ + t • p)).det) ∧
      Div443.HasDoubleZeroCharpoly (leafMatrix (fun k => (leafMatrix T x₀)⁻¹ * T k) p) := by
  let shiftAlg : MvPolynomial (Fin 4) ℝ →ₐ[ℝ] MvPolynomial (Fin 4) ℝ :=
    MvPolynomial.aeval fun i => MvPolynomial.C (p i) + MvPolynomial.X i
  let E : MvPolynomial (Fin 4) ℝ := shiftAlg (detPoly T)
  have hshift_eval (Q : MvPolynomial (Fin 4) ℝ) (x : Fin 4 → ℝ) :
      MvPolynomial.eval x (shiftAlg Q) = MvPolynomial.eval (p + x) Q := by
    induction Q using MvPolynomial.induction_on with
    | C r => simp [shiftAlg]
    | add f g hf hg => simp [map_add, hf, hg]
    | mul_X f i hf =>
      rw [map_mul, map_mul, map_mul, hf]
      simp [shiftAlg]
  have hE_eval (x : Fin 4 → ℝ) :
      MvPolynomial.eval x E = (leafMatrix T (p + x)).det := by
    rw [hshift_eval, eval_detPoly]
  have hE_deg : E.totalDegree ≤ 4 := by
    have hmon_le (d : Fin 4 →₀ ℕ) (hd : d ∈ (detPoly T).support) :
        (shiftAlg (MvPolynomial.monomial d ((detPoly T).coeff d))).totalDegree ≤ 4 := by
      have hdeg4 : ∑ i ∈ d.support, d i = 4 := by
        have := (detPoly_isHomogeneous T) (MvPolynomial.mem_support_iff.mp hd)
        simpa [Finsupp.weight_apply, Finsupp.sum] using this
      rw [MvPolynomial.monomial_eq, Finsupp.prod, map_mul, map_prod]
      refine (MvPolynomial.totalDegree_mul _ _).trans ?_
      have hC0 : (shiftAlg (MvPolynomial.C ((detPoly T).coeff d))).totalDegree = 0 := by
        simp [shiftAlg]
      rw [hC0, zero_add]
      refine (totalDegree_finset_prod_le _ _).trans ?_
      calc ∑ i ∈ d.support, (shiftAlg (MvPolynomial.X i ^ d i)).totalDegree
          ≤ ∑ i ∈ d.support, d i := by
            refine Finset.sum_le_sum fun i _ => ?_
            rw [map_pow, show shiftAlg (MvPolynomial.X i) =
              MvPolynomial.C (p i) + MvPolynomial.X i by simp [shiftAlg]]
            refine (MvPolynomial.totalDegree_pow _ _).trans ?_
            have hlin : (MvPolynomial.C (p i) + (MvPolynomial.X i : MvPolynomial (Fin 4) ℝ)).totalDegree ≤ 1 := by
              refine (MvPolynomial.totalDegree_add _ _).trans (max_le (by simp) ?_)
              rw [MvPolynomial.totalDegree_X]
            nlinarith
        _ = 4 := hdeg4
    rw [show E = ∑ d ∈ (detPoly T).support,
        shiftAlg (MvPolynomial.monomial d ((detPoly T).coeff d)) from by
      conv_lhs => dsimp only [E]; rw [MvPolynomial.as_sum (detPoly T), map_sum]]
    exact totalDegree_finset_sum_le _ _ 4 hmon_le
  let c : ℕ → MvPolynomial (Fin 4) ℝ := fun k => MvPolynomial.homogeneousComponent k E
  have hE_sum : E = ∑ k ∈ Finset.range 5, c k := by
    have hsub : Finset.range (E.totalDegree + 1) ⊆ Finset.range 5 :=
      Finset.range_mono (by omega)
    calc E = ∑ k ∈ Finset.range (E.totalDegree + 1), c k := (MvPolynomial.sum_homogeneousComponent E).symm
      _ = ∑ k ∈ Finset.range 5, c k := by
        refine Finset.sum_subset hsub fun k _ hk => ?_
        rw [Finset.mem_range, not_lt] at hk
        ext d; rw [MvPolynomial.coeff_homogeneousComponent, AddMonoidAlgebra.coeff_zero]
        split_ifs with hd
        · exact MvPolynomial.coeff_eq_zero_of_totalDegree_lt (by
            have hdeg_d : ∑ i ∈ d.support, d i = k := hd
            rw [hdeg_d]; omega)
        · rfl
  have hexp (x : Fin 4 → ℝ) (t : ℝ) :
      (leafMatrix T (p + t • x)).det =
        MvPolynomial.eval x (c 0) + t * MvPolynomial.eval x (c 1) +
        t ^ 2 * MvPolynomial.eval x (c 2) + t ^ 3 * MvPolynomial.eval x (c 3) +
        t ^ 4 * MvPolynomial.eval x (c 4) := by
    rw [← hE_eval (t • x)]
    conv_lhs => rw [hE_sum, map_sum]
    have hsm (k : ℕ) : MvPolynomial.eval (t • x) (c k) = t ^ k * MvPolynomial.eval x (c k) :=
      (MvPolynomial.homogeneousComponent_isHomogeneous k E).eval_smul t x
    simp_rw [hsm]
    simp [Finset.sum_range_succ]
  have hc0 (x : Fin 4 → ℝ) : MvPolynomial.eval x (c 0) = 0 := by
    have h0 := hexp x 0
    rw [zero_smul, add_zero, hdetp] at h0
    linarith
  have hc1 (x : Fin 4 → ℝ) : MvPolynomial.eval x (c 1) = 0 := by
    let f : Polynomial ℝ :=
      C (MvPolynomial.eval x (c 4)) * X ^ 4 + C (MvPolynomial.eval x (c 3)) * X ^ 3 +
      C (MvPolynomial.eval x (c 2)) * X ^ 2 + C (MvPolynomial.eval x (c 1)) * X
    have hfe (t : ℝ) : f.eval t = (leafMatrix T (p + t • x)).det := by
      rw [hexp x t, hc0 x]; simp [f]; ring
    have hnn : ∀ t : ℝ, 0 ≤ f.eval t := fun t => by rw [hfe t]; exact hnon.2.1.1 _
    have h0 : f.eval 0 = 0 := by rw [hfe 0]; simp [hdetp]
    have hd0 := poly_deriv_eq_zero_of_nonneg hnn h0
    simpa [f, derivative_add, derivative_mul, derivative_C, derivative_X_pow, derivative_X] using hd0
  have hquad_s (x : Fin 4 → ℝ) (s : ℝ) :
      (leafMatrix T (x + s • p)).det =
        MvPolynomial.eval x (c 4) + s * MvPolynomial.eval x (c 3) +
        s ^ 2 * MvPolynomial.eval x (c 2) := by
    have hne (t : ℝ) (ht : t ≠ 0) :
        (leafMatrix T (x + t • p)).det =
          MvPolynomial.eval x (c 4) + t * MvPolynomial.eval x (c 3) +
          t ^ 2 * MvPolynomial.eval x (c 2) := by
      have hv : x + t • p = t • (p + t⁻¹ • x) := by
        rw [smul_add, smul_smul, mul_inv_cancel₀ ht, one_smul, add_comm]
      rw [hv, leafMatrix_smul, Matrix.det_smul, Fintype.card_fin, hexp x t⁻¹, hc0 x, hc1 x]
      field_simp [ht]; ring
    by_cases hs : s = 0
    · subst hs
      have hcL : Continuous (fun t : ℝ => (leafMatrix T (x + t • p)).det) :=
        (continuous_det_leafMatrix T).comp (continuous_const.add (continuous_id.smul continuous_const))
      have hcR : Continuous (fun t : ℝ =>
          MvPolynomial.eval x (c 4) + t * MvPolynomial.eval x (c 3) +
          t ^ 2 * MvPolynomial.eval x (c 2)) := by fun_prop
      have hlim : Filter.Tendsto (fun n : ℕ => (1 : ℝ) / ((n : ℝ) + 1)) Filter.atTop (nhds 0) :=
        tendsto_one_div_add_atTop_nhds_zero_nat
      have htL : Filter.Tendsto (fun n : ℕ => (leafMatrix T (x + ((1 : ℝ) / ((n : ℝ) + 1)) • p)).det)
          Filter.atTop (nhds (leafMatrix T (x + (0 : ℝ) • p)).det) := (hcL.tendsto 0).comp hlim
      have htR := (hcR.tendsto 0).comp hlim
      have hev : (fun n : ℕ => (leafMatrix T (x + ((1 : ℝ) / ((n : ℝ) + 1)) • p)).det) =
          (fun n : ℕ => MvPolynomial.eval x (c 4) + ((1 : ℝ) / ((n : ℝ) + 1)) * MvPolynomial.eval x (c 3) +
            ((1 : ℝ) / ((n : ℝ) + 1)) ^ 2 * MvPolynomial.eval x (c 2)) :=
        funext fun n => hne _ (by positivity)
      rw [hev] at htL
      simpa using tendsto_nhds_unique htL htR
    · exact hne s hs
  have hc4 (x : Fin 4 → ℝ) : MvPolynomial.eval x (c 4) = (leafMatrix T x).det := by
    have h0 := hquad_s x 0
    simpa using h0.symm
  let a₂ : MvPolynomial (Fin 4) ℝ := c 2
  let a₃ : MvPolynomial (Fin 4) ℝ := c 3
  have ha₂_hom : a₂.IsHomogeneous 2 := MvPolynomial.homogeneousComponent_isHomogeneous 2 E
  have ha₂_ne : a₂ ≠ 0 := by
    intro ha₂0
    have hc2_0 : c 2 = 0 := ha₂0
    have ha₃0 (x : Fin 4 → ℝ) : MvPolynomial.eval x (c 3) = 0 := by
      by_contra hne
      let s := -((leafMatrix T x).det + 1) / MvPolynomial.eval x (c 3)
      have hnn := hnon.2.1.1 (x + s • p)
      rw [hquad_s x s, hc4 x, hc2_0, map_zero, mul_zero, add_zero] at hnn
      have hval : (leafMatrix T x).det + s * MvPolynomial.eval x (c 3) = -1 := by
        dsimp only [s]; field_simp [hne]; ring
      linarith
    obtain ⟨x, s, hxs⟩ := hnc
    apply hxs
    rw [hquad_s x s, hc4 x, hc2_0, map_zero, ha₃0 x]; ring
  have hdisc_ne : a₃ ^ 2 - 4 * a₂ * detPoly T ≠ 0 :=
    DoublePointLeafS.discriminant_ne_zero T hnon a₂ a₃ ha₂_hom ha₂_ne
  obtain ⟨x₀, hx₀⟩ : ∃ x₀ : Fin 4 → ℝ,
      MvPolynomial.eval x₀ (a₃ ^ 2 - 4 * a₂ * detPoly T) ≠ 0 := by
    by_contra! hall
    exact hdisc_ne (mvPoly_eq_zero_of_eval_eq_zero _ hall)
  set A := MvPolynomial.eval x₀ a₂
  set B := MvPolynomial.eval x₀ a₃
  set C₀ := (leafMatrix T x₀).det
  have hdisc_ne' : B ^ 2 - 4 * A * C₀ ≠ 0 := by
    simpa [A, B, C₀, eval_detPoly] using hx₀
  have hquad_nn (s : ℝ) : 0 ≤ A * s ^ 2 + B * s + C₀ := by
    have := hnon.2.1.1 (x₀ + s • p)
    rw [hquad_s x₀ s, hc4 x₀] at this
    linarith
  have hA_pos : 0 < A := by
    by_contra hle; push Not at hle
    rcases eq_or_lt_of_le hle with hA0 | hAneg
    · have hB0 : B = 0 := by
        by_contra hBne
        have := hquad_nn (-(C₀ + 1) / B)
        rw [hA0, zero_mul, zero_add] at this
        have hv : B * (-(C₀ + 1) / B) + C₀ = -1 := by field_simp [hBne]; ring
        linarith
      exact hdisc_ne' (by rw [hA0, hB0]; ring)
    · have hA_ne : A ≠ 0 := hAneg.ne
      have ht_pos : 0 < -A := by linarith
      let t := (|B| + |C₀| + 1) / (-A) + 1
      have ht1 : 1 ≤ t := by
        have : 0 ≤ (|B| + |C₀| + 1) / (-A) := div_nonneg (by positivity) ht_pos.le
        dsimp only [t]; linarith
      have hAt : |B| + |C₀| + 1 ≤ (-A) * t := by
        have : (-A) * t = |B| + |C₀| + 1 + (-A) := by
          dsimp only [t]; field_simp [hA_ne]; ring
        linarith
      have hBt : B * t ≤ |B| * t := by nlinarith [le_abs_self B]
      have hCt : C₀ ≤ |C₀| * t := by nlinarith [le_abs_self C₀, abs_nonneg C₀]
      have hAt2 : A * t ^ 2 ≤ -|B| * t - |C₀| * t - t := by
        have hmul := mul_le_mul_of_nonneg_right hAt (by linarith : 0 ≤ t)
        linarith [show (-A) * t * t = -(A * t ^ 2) by ring,
          show (|B| + |C₀| + 1) * t = |B| * t + |C₀| * t + t by ring]
      have hq := hquad_nn t
      linarith
  have hdisc_le : B ^ 2 - 4 * A * C₀ ≤ 0 := by
    have hv := hquad_nn (-B / (2 * A))
    have h4A : 0 < 4 * A := by linarith
    have heq : 4 * A * (A * (-B / (2 * A)) ^ 2 + B * (-B / (2 * A)) + C₀) =
        4 * A * C₀ - B ^ 2 := by
      field_simp [hA_pos.ne']; ring
    nlinarith
  have hdisc_lt : B ^ 2 - 4 * A * C₀ < 0 := lt_of_le_of_ne hdisc_le hdisc_ne'
  have hC₀_pos : 0 < C₀ := by nlinarith [sq_nonneg B]
  have hline_pos (t : ℝ) : 0 < (leafMatrix T (x₀ + t • p)).det := by
    rw [hquad_s x₀ t, hc4 x₀]
    change 0 < C₀ + t * B + t ^ 2 * A
    nlinarith [sq_nonneg (2 * A * t + B)]
  refine ⟨x₀, hC₀_pos, hline_pos, ?_⟩
  let X₀ := leafMatrix T x₀
  let T₁ : Tensor3 ℝ 4 4 4 := fun k => X₀⁻¹ * T k
  have hleaf₁ (x : Fin 4 → ℝ) : leafMatrix T₁ x = X₀⁻¹ * leafMatrix T x := by
    simp [T₁, leafMatrix, Matrix.mul_sum]
  have hx₀_one : leafMatrix T₁ x₀ = 1 := by
    rw [hleaf₁, Matrix.nonsing_inv_mul X₀ (isUnit_iff_ne_zero.mpr hC₀_pos.ne')]
  let q : Polynomial ℝ := X ^ 2 - C (B / C₀) * X + C (A / C₀)
  have hq_deg : q.natDegree = 2 := by
    have hle : q.natDegree ≤ 2 := by
      refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun n hn => ?_
      simp only [q, Polynomial.coeff_add, Polynomial.coeff_sub, Polynomial.coeff_C_mul,
        Polynomial.coeff_X_pow, Polynomial.coeff_X, Polynomial.coeff_C]
      have h2 : n ≠ 2 := by omega
      have h1 : 1 ≠ n := by omega
      have h0 : n ≠ 0 := by omega
      simp [h2, h1, h0]
    have hge : 2 ≤ q.natDegree := Polynomial.le_natDegree_of_ne_zero (by
      simp [q, Polynomial.coeff_X_pow])
    omega
  refine ⟨q, hq_deg, ?_, ?_, ?_⟩
  · rw [Polynomial.Monic, Polynomial.leadingCoeff, hq_deg]
    simp [q, Polynomial.coeff_X_pow]
  · intro t
    have hpos : 0 < C₀ * t ^ 2 - B * t + A := by
      nlinarith [sq_nonneg (2 * C₀ * t - B)]
    have hev : q.eval t = (C₀ * t ^ 2 - B * t + A) / C₀ := by
      simp only [q, eval_add, eval_sub, eval_pow, eval_mul, eval_X, eval_C]
      field_simp [hC₀_pos.ne']
    rw [hev]; exact div_pos hpos hC₀_pos
  · apply Polynomial.funext; intro t
    have hcp : (leafMatrix T₁ p).charpoly.eval t =
        (t • (1 : Matrix (Fin 4) (Fin 4) ℝ) - leafMatrix T₁ p).det := by
      rw [Matrix.eval_charpoly]; congr 1; ext i j
      by_cases h : i = j <;> simp [Matrix.scalar_apply, h]
    rw [hcp]
    have hcomb : t • (1 : Matrix (Fin 4) (Fin 4) ℝ) - leafMatrix T₁ p =
        leafMatrix T₁ (t • x₀ - p) := by
      rw [leafMatrix_sub, leafMatrix_smul, hx₀_one]
    rw [hcomb, hleaf₁, Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
    have hsub : (leafMatrix T (t • x₀ - p)).det = t ^ 2 * (C₀ * t ^ 2 - B * t + A) := by
      have hv : t • x₀ - p = (-1 : ℝ) • (p + (-t) • x₀) := by module
      rw [hv, leafMatrix_smul, Matrix.det_smul, Fintype.card_fin,
        show ((-1 : ℝ) ^ 4) = 1 by norm_num, one_mul, hexp x₀ (-t), hc0 x₀, hc1 x₀, hc4 x₀]
      simp only [zero_add, mul_zero]
      change (-t) ^ 2 * A + (-t) ^ 3 * B + (-t) ^ 4 * C₀ = t ^ 2 * (C₀ * t ^ 2 - B * t + A)
      ring
    rw [hsub]
    simp only [Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_X, q,
      Polynomial.eval_add, Polynomial.eval_sub, Polynomial.eval_C]
    change C₀⁻¹ * (t ^ 2 * (C₀ * t ^ 2 - B * t + A)) = t ^ 2 * (t ^ 2 - B / C₀ * t + A / C₀)
    field_simp [hC₀_pos.ne']

/-! ### Section 3: Step 2 — Basis Completion, Hyperplane Choice, and Open Ball of Finite Rank-3 Hyperplanes -/

private theorem not_er_of_hasDoubleZero (T₁ : Tensor3 ℝ 4 4 4) (p : Fin 4 → ℝ)
    (hchar : Div443.HasDoubleZeroCharpoly (leafMatrix T₁ p)) :
    ¬ IsEverywhereRepeatedNormalized T₁ := by
  intro hER
  obtain ⟨q, _, _, hq_pos, hcp⟩ := hchar
  obtain ⟨α, β, hERp⟩ := hER.2 p
  have heq : Polynomial.X ^ 2 * q =
      (Polynomial.X ^ 2 + Polynomial.C α * Polynomial.X + Polynomial.C β) ^ 2 :=
    hcp.symm.trans hERp
  have hβ0 : β = 0 := by
    have h0 := congrArg (Polynomial.eval 0) heq
    simp at h0
    exact sq_eq_zero_iff.mp h0.symm
  have hq_sq : q = (Polynomial.X + Polynomial.C α) ^ 2 := by
    have hmul : Polynomial.X ^ 2 * q = Polynomial.X ^ 2 * (Polynomial.X + Polynomial.C α) ^ 2 := by
      rw [heq, hβ0, map_zero, add_zero]; ring
    exact mul_left_cancel₀ (pow_ne_zero 2 Polynomial.X_ne_zero) hmul
  have h0 : q.eval (-α) = 0 := by rw [hq_sq]; simp
  linarith [hq_pos (-α)]

private theorem extend_two_to_basis (x₀ p : Fin 4 → ℝ) (hli : LinearIndependent ℝ ![x₀, p]) :
    ∃ e₂ e₃ : Fin 4 → ℝ,
      (Matrix.of fun i j => ![x₀, p, e₂, e₃] j i).det ≠ 0 := by
  let W : Submodule ℝ (Fin 4 → ℝ) := Submodule.span ℝ (Set.range ![x₀, p])
  obtain ⟨W', hW'⟩ := Submodule.exists_isCompl W
  have hdimW : Module.finrank ℝ W = 2 := by
    rw [finrank_span_eq_card hli, Fintype.card_fin]
  have hdimW' : Module.finrank ℝ W' = 2 := by
    have hsum := Submodule.finrank_add_eq_of_isCompl hW'
    rw [Module.finrank_fin_fun] at hsum
    omega
  let b' := Module.finBasisOfFinrankEq ℝ W' hdimW'
  let e₂ : Fin 4 → ℝ := (b' 0 : Fin 4 → ℝ)
  let e₃ : Fin 4 → ℝ := (b' 1 : Fin 4 → ℝ)
  refine ⟨e₂, e₃, ?_⟩
  let M : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j => ![x₀, p, e₂, e₃] j i
  by_contra hdet
  obtain ⟨v, hv_ne, hv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
  have hcomb : v 0 • x₀ + v 1 • p + (v 2 • e₂ + v 3 • e₃) = 0 := by
    ext i
    have hi := congrFun hv i
    simp only [Matrix.mulVec, dotProduct, Matrix.of_apply, Fin.sum_univ_four,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, Pi.zero_apply] at hi
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
    linarith
  have hmemW : v 0 • x₀ + v 1 • p ∈ W :=
    Submodule.add_mem W
      (Submodule.smul_mem W _ (Submodule.subset_span ⟨0, rfl⟩))
      (Submodule.smul_mem W _ (Submodule.subset_span ⟨1, rfl⟩))
  have hmemW' : v 2 • e₂ + v 3 • e₃ ∈ W' :=
    Submodule.add_mem W' (Submodule.smul_mem W' _ (b' 0).2) (Submodule.smul_mem W' _ (b' 1).2)
  have hboth : v 0 • x₀ + v 1 • p = 0 ∧ v 2 • e₂ + v 3 • e₃ = 0 := by
    have h1 : v 0 • x₀ + v 1 • p ∈ W ⊓ W' :=
      ⟨hmemW, by
        have : v 0 • x₀ + v 1 • p = -(v 2 • e₂ + v 3 • e₃) := eq_neg_of_add_eq_zero_left hcomb
        rw [this]; exact Submodule.neg_mem W' hmemW'⟩
    rw [hW'.inf_eq_bot, Submodule.mem_bot] at h1
    exact ⟨h1, by rw [h1, zero_add] at hcomb; exact hcomb⟩
  have hv01 : v 0 = 0 ∧ v 1 = 0 := by
    have hlin := Fintype.linearIndependent_iff.mp hli ![v 0, v 1]
    have hsum : ∑ i : Fin 2, ![v 0, v 1] i • ![x₀, p] i = 0 := by
      simpa [Fin.sum_univ_two] using hboth.1
    exact ⟨hlin hsum 0, hlin hsum 1⟩
  have hv23 : v 2 = 0 ∧ v 3 = 0 := by
    have hsum : v 2 • b' 0 + v 3 • b' 1 = 0 := Subtype.ext hboth.2
    have hlin := Fintype.linearIndependent_iff.mp b'.linearIndependent ![v 2, v 3]
    have hsum' : ∑ i : Fin 2, ![v 2, v 3] i • b' i = 0 := by
      simpa [Fin.sum_univ_two] using hsum
    exact ⟨hlin hsum' 0, hlin hsum' 1⟩
  apply hv_ne; ext i; fin_cases i
  · exact hv01.1
  · exact hv01.2
  · exact hv23.1
  · exact hv23.2

/-- Coefficients of `u ↦ det(leafMatrix T₁ (u • b₀ + v • b₁ + w • b₂))` via Lagrange interpolation. -/
private def lagCoeff (T₁ : Tensor3 ℝ 4 4 4) (b₀ b₁ b₂ : Fin 4 → ℝ) (v w : ℝ) : Fin 5 → ℝ :=
  let g (u : ℝ) : ℝ := (leafMatrix T₁ (u • b₀ + v • b₁ + w • b₂)).det
  ![g 0,
    (8 * (g 1 - g (-1)) - (g 2 - g (-2))) / 12,
    (16 * (g 1 + g (-1)) - (g 2 + g (-2)) - 30 * g 0) / 24,
    ((g 2 - g (-2)) - 2 * (g 1 - g (-1))) / 12,
    ((g 2 + g (-2)) - 4 * (g 1 + g (-1)) + 6 * g 0) / 24]

private lemma lagCoeff_eq_detLinePoly_coeff (T₁ : Tensor3 ℝ 4 4 4)
    (b₀ b₁ b₂ : Fin 4 → ℝ) (v w : ℝ) :
    let p := detLinePoly (leafMatrix T₁ b₀) (leafMatrix T₁ (v • b₁ + w • b₂))
    lagCoeff T₁ b₀ b₁ b₂ v w 0 = p.coeff 0 ∧
    lagCoeff T₁ b₀ b₁ b₂ v w 1 = p.coeff 1 ∧
    lagCoeff T₁ b₀ b₁ b₂ v w 2 = p.coeff 2 ∧
    lagCoeff T₁ b₀ b₁ b₂ v w 3 = p.coeff 3 ∧
    lagCoeff T₁ b₀ b₁ b₂ v w 4 = p.coeff 4 := by
  intro p
  have hev (u : ℝ) : p.eval u = (leafMatrix T₁ (u • b₀ + v • b₁ + w • b₂)).det := by
    rw [eval_detLinePoly, ← leafMatrix_smul, ← leafMatrix_add, add_assoc]
  have hlag := lagrange_quartic_coeffs (natDegree_detLinePoly_le
    (leafMatrix T₁ b₀) (leafMatrix T₁ (v • b₁ + w • b₂)))
  change p.coeff 0 = p.eval 0 ∧ _ at hlag
  rw [hev 0, hev 1, hev (-1), hev 2, hev (-2)] at hlag
  exact ⟨hlag.1.symm, hlag.2.1.symm, hlag.2.2.1.symm, hlag.2.2.2.1.symm, hlag.2.2.2.2.symm⟩

/-- For fixed `b₀, b₁, b₂`, the Sylvester resultant of `u ↦ det(u b₀ + v b₁ + b₂)` as a polynomial in `v`. -/
private def resultantPolyV (T₁ : Tensor3 ℝ 4 4 4) (b₀ b₁ b₂ : Fin 4 → ℝ) : Polynomial ℝ :=
  let gP (u : ℝ) : Polynomial ℝ :=
    detLinePoly (leafMatrix T₁ b₁) (leafMatrix T₁ (u • b₀ + b₂))
  let c₀P := gP 0
  let c₁P := C (1 / 12 : ℝ) * (C 8 * (gP 1 - gP (-1)) - (gP 2 - gP (-2)))
  let c₂P := C (1 / 24 : ℝ) * (C 16 * (gP 1 + gP (-1)) - (gP 2 + gP (-2)) - C 30 * gP 0)
  let c₃P := C (1 / 12 : ℝ) * ((gP 2 - gP (-2)) - C 2 * (gP 1 - gP (-1)))
  let c₄P := C (1 / 24 : ℝ) * ((gP 2 + gP (-2)) - C 4 * (gP 1 + gP (-1)) + C 6 * gP 0)
  (sylMat c₀P c₁P c₂P c₃P c₄P).det

private theorem eval_resultantPolyV (T₁ : Tensor3 ℝ 4 4 4) (b₀ b₁ b₂ : Fin 4 → ℝ) (v : ℝ) :
    (resultantPolyV T₁ b₀ b₁ b₂).eval v =
      (sylMat
        (lagCoeff T₁ b₀ b₁ b₂ v 1 0) (lagCoeff T₁ b₀ b₁ b₂ v 1 1)
        (lagCoeff T₁ b₀ b₁ b₂ v 1 2) (lagCoeff T₁ b₀ b₁ b₂ v 1 3)
        (lagCoeff T₁ b₀ b₁ b₂ v 1 4)).det := by
  unfold resultantPolyV
  rw [← Polynomial.coe_evalRingHom, RingHom.map_det]
  change ((sylMat _ _ _ _ _).map (Polynomial.evalRingHom v)).det = _
  rw [sylMat_map]
  have hg (u : ℝ) :
      (Polynomial.evalRingHom v) (detLinePoly (leafMatrix T₁ b₁) (leafMatrix T₁ (u • b₀ + b₂))) =
        (leafMatrix T₁ (u • b₀ + v • b₁ + (1 : ℝ) • b₂)).det := by
    rw [Polynomial.coe_evalRingHom, eval_detLinePoly, ← leafMatrix_smul, ← leafMatrix_add]
    congr 2; module
  congr 1; congr 1
  · simp only [lagCoeff, Matrix.cons_val_zero]; exact hg 0
  · simp only [map_mul, map_sub, Polynomial.coe_evalRingHom, Polynomial.eval_C, hg]
    simp only [lagCoeff, Matrix.cons_val_one, Matrix.cons_val_zero]; ring
  · simp only [map_mul, map_sub, map_add, Polynomial.coe_evalRingHom, Polynomial.eval_C, hg]
    simp only [lagCoeff, Matrix.cons_val]; ring
  · simp only [map_mul, map_sub, Polynomial.coe_evalRingHom, Polynomial.eval_C, hg]
    simp only [lagCoeff, Matrix.cons_val]; ring
  · simp only [map_mul, map_sub, map_add, Polynomial.coe_evalRingHom, Polynomial.eval_C, hg]
    simp only [lagCoeff, Matrix.cons_val]; ring

/-- If `b₀, b₁, b₂` span `ker φ`, `(leafMatrix T₁ b₀).det > 0`, and `resultantPolyV ≠ 0`,
then `ker φ` has finitely many real projective determinant zeros. -/
private theorem finite_zeros_on_hyperplane_of_resultant_ne_zero
    (T₁ : Tensor3 ℝ 4 4 4) (hnn : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T₁ x).det)
    (φ : (Fin 4 → ℝ) →L[ℝ] ℝ) (b₀ b₁ b₂ : Fin 4 → ℝ)
    (hspan : ∀ x : Fin 4 → ℝ, φ x = 0 → ∃ u v w : ℝ, x = u • b₀ + v • b₁ + w • b₂)
    (hb₀_pos : 0 < (leafMatrix T₁ b₀).det)
    (hres_ne : resultantPolyV T₁ b₀ b₁ b₂ ≠ 0) :
    ∃ S : Finset (Fin 4 → ℝ), ∀ x : Fin 4 → ℝ, φ x = 0 → x ≠ 0 →
      (leafMatrix T₁ x).det = 0 → ∃ r ∈ S, ∃ c : ℝ, x = c • r := by
  classical
  let f10 : Polynomial ℝ := detLinePoly (leafMatrix T₁ b₀) (leafMatrix T₁ b₁)
  have hf10_ne : f10 ≠ 0 := fun h0 => by
    have := congrArg (fun q : Polynomial ℝ => q.coeff 4) h0
    rw [Polynomial.coeff_zero, detLinePoly_coeff4] at this
    exact hb₀_pos.ne' this
  let S₀ : Finset (Fin 4 → ℝ) := f10.roots.toFinset.image fun u => u • b₀ + b₁
  let S₁ : Finset (Fin 4 → ℝ) :=
    (resultantPolyV T₁ b₀ b₁ b₂).roots.toFinset.biUnion fun v =>
      (detLinePoly (leafMatrix T₁ b₀) (leafMatrix T₁ (v • b₁ + b₂))).roots.toFinset.image
        fun u => u • b₀ + v • b₁ + b₂
  refine ⟨S₀ ∪ S₁, fun x hxφ hx0 hdetx => ?_⟩
  obtain ⟨u, v, w, rfl⟩ := hspan x hxφ
  by_cases hw : w = 0
  · subst hw
    simp only [zero_smul, add_zero] at hx0 hdetx ⊢
    by_cases hv : v = 0
    · subst hv
      simp only [zero_smul, add_zero] at hx0 hdetx
      rw [leafMatrix_smul, Matrix.det_smul, Fintype.card_fin] at hdetx
      have hu0 : u = 0 := eq_zero_of_pow_eq_zero ((mul_eq_zero.mp hdetx).resolve_right hb₀_pos.ne')
      exact absurd (by simp [hu0]) hx0
    · have hroot : f10.IsRoot (u / v) := by
        rw [Polynomial.IsRoot, eval_detLinePoly, ← leafMatrix_smul, ← leafMatrix_add]
        have hv_eq : (u / v) • b₀ + b₁ = v⁻¹ • (u • b₀ + v • b₁) := by
          rw [smul_add, smul_smul, smul_smul, inv_mul_cancel₀ hv, one_smul, div_eq_inv_mul]
        rw [hv_eq, leafMatrix_smul, Matrix.det_smul, Fintype.card_fin, hdetx, mul_zero]
      refine ⟨(u / v) • b₀ + b₁, Finset.mem_union_left _ (Finset.mem_image.mpr
        ⟨u / v, Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hf10_ne).mpr hroot), rfl⟩),
        v, ?_⟩
      rw [smul_add, smul_smul, mul_div_cancel₀ _ hv]
  · let u' := u / w
    let v' := v / w
    let fu : Polynomial ℝ := detLinePoly (leafMatrix T₁ b₀) (leafMatrix T₁ (v' • b₁ + b₂))
    have hfu_ne : fu ≠ 0 := fun h0 => by
      have := congrArg (fun q : Polynomial ℝ => q.coeff 4) h0
      rw [Polynomial.coeff_zero, detLinePoly_coeff4] at this
      exact hb₀_pos.ne' this
    have hfu_eval (t : ℝ) : fu.eval t = (leafMatrix T₁ (t • b₀ + v' • b₁ + b₂)).det := by
      rw [eval_detLinePoly, ← leafMatrix_smul, ← leafMatrix_add, add_assoc]
    have hfu_root : fu.eval u' = 0 := by
      rw [hfu_eval u']
      have hv_eq : u' • b₀ + v' • b₁ + b₂ = w⁻¹ • (u • b₀ + v • b₁ + w • b₂) := by
        simp only [smul_add, smul_smul, inv_mul_cancel₀ hw, one_smul, u', v', div_eq_inv_mul]
      rw [hv_eq, leafMatrix_smul, Matrix.det_smul, Fintype.card_fin, hdetx, mul_zero]
    have hfu_droot : fu.derivative.eval u' = 0 :=
      poly_deriv_eq_zero_of_nonneg (fun t => by rw [hfu_eval t]; exact hnn _) hfu_root
    have hres_root : (resultantPolyV T₁ b₀ b₁ b₂).eval v' = 0 := by
      rw [eval_resultantPolyV]
      have hc := lagCoeff_eq_detLinePoly_coeff T₁ b₀ b₁ b₂ v' 1
      have hfu_eq : detLinePoly (leafMatrix T₁ b₀) (leafMatrix T₁ (v' • b₁ + (1 : ℝ) • b₂)) = fu := by
        simp [fu]
      rw [hfu_eq] at hc
      rw [hc.1, hc.2.1, hc.2.2.1, hc.2.2.2.1, hc.2.2.2.2]
      have hform : fu = C (fu.coeff 4) * X ^ 4 + C (fu.coeff 3) * X ^ 3 +
          C (fu.coeff 2) * X ^ 2 + C (fu.coeff 1) * X + C (fu.coeff 0) :=
        detLinePoly_eq_coeffs (leafMatrix T₁ b₀) (leafMatrix T₁ (v' • b₁ + b₂))
      have h0 : fu.coeff 4 * u' ^ 4 + fu.coeff 3 * u' ^ 3 + fu.coeff 2 * u' ^ 2 +
          fu.coeff 1 * u' + fu.coeff 0 = 0 := by
        have := hfu_root
        conv_lhs at this => rw [hform]
        simpa using this
      have h1 : 4 * fu.coeff 4 * u' ^ 3 + 3 * fu.coeff 3 * u' ^ 2 + 2 * fu.coeff 2 * u' +
          fu.coeff 1 = 0 := by
        have := hfu_droot
        conv_lhs at this => rw [hform]
        simp only [derivative_add, derivative_mul, derivative_C, derivative_X_pow, derivative_X,
          zero_mul, zero_add, mul_one, add_zero, eval_add, eval_mul, eval_C, eval_pow,
          eval_X] at this
        linear_combination this
      exact sylMat_det_eq_zero_of_double_root _ _ _ _ _ u' h0 h1
    refine ⟨u' • b₀ + v' • b₁ + b₂, Finset.mem_union_right _ (Finset.mem_biUnion.mpr
      ⟨v', Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hres_ne).mpr hres_root),
       Finset.mem_image.mpr ⟨u',
         Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hfu_ne).mpr hfu_root), rfl⟩⟩),
      w, ?_⟩
    simp only [smul_add, smul_smul, u', v', mul_div_cancel₀ _ hw]

private theorem isCoprime_rescale_deriv {f : Polynomial ℝ} {lam : ℝ} (hlam : lam ≠ 0)
    (hcop : IsCoprime f f.derivative) :
    let f' := C (lam⁻¹ ^ 4) * f.comp (C lam * X)
    IsCoprime f' f'.derivative := by
  intro f'
  obtain ⟨a, b, hab⟩ := hcop
  have hf'_deriv : f'.derivative = C (lam⁻¹ ^ 3) * f.derivative.comp (C lam * X) := by
    simp only [f', derivative_mul, derivative_C, zero_mul, zero_add, derivative_comp,
      derivative_X, mul_one, ← mul_assoc]
    congr 1
    rw [← Polynomial.C_mul]
    congr 1
    field_simp [hlam]
  refine ⟨C (lam ^ 4) * a.comp (C lam * X), C (lam ^ 3) * b.comp (C lam * X), ?_⟩
  have hcomp := congrArg (fun p : Polynomial ℝ => p.comp (C lam * X)) hab
  simp only [Polynomial.add_comp, Polynomial.mul_comp, Polynomial.one_comp] at hcomp
  rw [hf'_deriv]
  have h4 : C (lam ^ 4) * C (lam⁻¹ ^ 4) = (1 : Polynomial ℝ) := by
    rw [← Polynomial.C_mul, show lam ^ 4 * lam⁻¹ ^ 4 = 1 by field_simp [hlam], map_one]
  have h3 : C (lam ^ 3) * C (lam⁻¹ ^ 3) = (1 : Polynomial ℝ) := by
    rw [← Polynomial.C_mul, show lam ^ 3 * lam⁻¹ ^ 3 = 1 by field_simp [hlam], map_one]
  calc C (lam ^ 4) * a.comp (C lam * X) * (C (lam⁻¹ ^ 4) * f.comp (C lam * X)) +
        C (lam ^ 3) * b.comp (C lam * X) * (C (lam⁻¹ ^ 3) * f.derivative.comp (C lam * X))
      = (C (lam ^ 4) * C (lam⁻¹ ^ 4)) * (a.comp (C lam * X) * f.comp (C lam * X)) +
        (C (lam ^ 3) * C (lam⁻¹ ^ 3)) * (b.comp (C lam * X) * f.derivative.comp (C lam * X)) := by
          ring
    _ = a.comp (C lam * X) * f.comp (C lam * X) +
        b.comp (C lam * X) * f.derivative.comp (C lam * X) := by rw [h4, h3, one_mul, one_mul]
    _ = 1 := hcomp

/-! ### Section 4: Main Theorem -/

/-- **Complete Non-Cone Rank-3 Double-Point Closure**:
any normalized non-ER nondegenerate semidefinite 4-space `T` with a rank-3 determinant zero `p`
that is not a cone vertex satisfies `HasRankLe T 8` (modulo the open-box persistent Pfaffian net
handler `hBox`). -/
public theorem semidefinite_nonCone_rankThree_zero_hasRankLe_eight_of_box
    (T : Tensor3 ℝ 4 4 4)
    (hnon : IsNonERNormalizedSemidefinite T)
    (p : Fin 4 → ℝ) (hp : p ≠ 0)
    (hdetp : (leafMatrix T p).det = 0)
    (hrp : (leafMatrix T p).rank = 3)
    (hnc : ∃ (x : Fin 4 → ℝ) (s : ℝ), (leafMatrix T (x + s • p)).det ≠ (leafMatrix T x).det)
    (hBox : ∀ U : Tensor3 ℝ 4 4 4,
      (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix U x).det) →
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U) →
      ¬ IsDegenerateSemidefinite U →
      ¬ IsEverywhereRepeatedNormalized U →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox U → HasRankLe U 8) :
    HasRankLe T 8 := by
  classical
  -- Step 1: Extract invertible x₀ so that T₁ = X₀⁻¹ * T has HasDoubleZeroCharpoly at p
  obtain ⟨x₀, hx₀_pos, hline_pos, hchar₁⟩ :=
    exists_doubleZero_normalization T hnon p hdetp hnc
  let X₀ := leafMatrix T x₀
  have hX₀_det : X₀.det ≠ 0 := hx₀_pos.ne'
  let T₁ : Tensor3 ℝ 4 4 4 := fun k => X₀⁻¹ * T k
  have hback : HasRankLe T₁ 8 → HasRankLe T 8 := fun h8 => by
    convert hasRankLe_mul_left X₀ h8 using 1
    funext k
    simp [T₁, ← Matrix.mul_assoc, Matrix.mul_nonsing_inv X₀ (isUnit_iff_ne_zero.mpr hX₀_det)]
  by_cases hdeg₁ : IsDegenerateSemidefinite T₁
  · exact hback (degenerate_semidefinite_hasRankLe_eight T₁ hdeg₁)
  have hleaf₁ (x : Fin 4 → ℝ) : leafMatrix T₁ x = X₀⁻¹ * leafMatrix T x := by
    simp [T₁, leafMatrix, Matrix.mul_sum]
  have hdet₁ (x : Fin 4 → ℝ) : (leafMatrix T₁ x).det = X₀.det⁻¹ * (leafMatrix T x).det := by
    rw [hleaf₁, Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
  have hx₀_one : leafMatrix T₁ x₀ = 1 := by
    rw [hleaf₁, Matrix.nonsing_inv_mul X₀ (isUnit_iff_ne_zero.mpr hX₀_det)]
  have h1₁ : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T₁) :=
    (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mpr ⟨x₀, hx₀_one⟩
  have hnn₁ : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T₁ x).det := fun x => by
    rw [hdet₁]; exact mul_nonneg (inv_nonneg.mpr hx₀_pos.le) (hnon.2.1.1 x)
  have hner₁ : ¬ IsEverywhereRepeatedNormalized T₁ := not_er_of_hasDoubleZero T₁ p hchar₁
  have hrp₁ : (leafMatrix T₁ p).rank = 3 := by
    rw [hleaf₁, Matrix.rank_mul_eq_right_of_isUnit_det X₀⁻¹ _ (by
      rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact isUnit_iff_ne_zero.mpr (inv_ne_zero hX₀_det))]
    exact hrp
  have hdetPoly₁ : detPoly T₁ = MvPolynomial.C X₀.det⁻¹ * detPoly T := by
    have hdiff : detPoly T₁ - MvPolynomial.C X₀.det⁻¹ * detPoly T = 0 :=
      mvPoly_eq_zero_of_eval_eq_zero _ fun x => by
        simp [eval_detPoly, hdet₁]
    exact sub_eq_zero.mp hdiff
  have hsf₁ : Squarefree (detPoly T₁) := by
    rw [hdetPoly₁]
    intro q hq
    have hq' : q * q ∣ detPoly T := by
      obtain ⟨g, hg⟩ := hq
      refine ⟨MvPolynomial.C X₀.det * g, ?_⟩
      have h1 := congrArg (fun f => MvPolynomial.C X₀.det * f) hg
      have hinv : MvPolynomial.C X₀.det * MvPolynomial.C X₀.det⁻¹ = (1 : MvPolynomial (Fin 4) ℝ) := by
        rw [← map_mul, mul_inv_cancel₀ hX₀_det, map_one]
      calc detPoly T = (MvPolynomial.C X₀.det * MvPolynomial.C X₀.det⁻¹) * detPoly T := by
            rw [hinv, one_mul]
        _ = MvPolynomial.C X₀.det * (MvPolynomial.C X₀.det⁻¹ * detPoly T) := by ring
        _ = MvPolynomial.C X₀.det * (q * q * g) := h1
        _ = q * q * (MvPolynomial.C X₀.det * g) := by ring
    exact DoublePointLeafS.detPoly_squarefree T hnon q hq'
  -- Step 2: Extend {x₀, p} to a basis (x₀, p, e₂, e₃) of ℝ⁴
  have hx₀_ne : x₀ ≠ 0 := fun h0 => by
    have := hx₀_pos; rw [h0] at this; simp [leafMatrix] at this
  have hli : LinearIndependent ℝ ![x₀, p] := by
    rw [LinearIndependent.pair_iff' hx₀_ne]
    intro c hc
    have h0 : (leafMatrix T p).det = c ^ 4 * (leafMatrix T x₀).det := by
      rw [← hc, leafMatrix_smul, Matrix.det_smul, Fintype.card_fin]
    rw [hdetp] at h0
    have hc0 : c = 0 := eq_zero_of_pow_eq_zero ((mul_eq_zero.mp h0.symm).resolve_right hx₀_pos.ne')
    rw [hc0, zero_smul] at hc
    exact hp hc.symm
  obtain ⟨e₂, e₃, hM₀_det⟩ := extend_two_to_basis x₀ p hli
  let M₀ : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j => ![x₀, p, e₂, e₃] j i
  have hM₀_mulVec (u v w₁ w₂ : ℝ) :
      M₀ *ᵥ ![u, v, w₁, w₂] = u • x₀ + v • p + w₁ • e₂ + w₂ • e₃ := by
    ext i
    simp [M₀, Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm, add_assoc]
  -- Pull back detPoly T₁ to coordinates (u, v, w₁, w₂)
  let F : MvPolynomial (Fin 4) ℝ := linearPullback M₀ (detPoly T₁)
  have hF_sf : Squarefree F :=
    squarefree_of_ringEquiv (linearPullbackEquiv M₀ hM₀_det) hsf₁
  let P : Polynomial (MvPolynomial (Fin 3) ℝ) := MvPolynomial.finSuccEquiv ℝ 3 F
  have hP_sf : Squarefree P :=
    squarefree_of_ringEquiv (MvPolynomial.finSuccEquiv ℝ 3).toRingEquiv hF_sf
  have hP_eval (u : ℝ) (y : Fin 3 → ℝ) :
      (P.map (MvPolynomial.eval y)).eval u =
        (leafMatrix T₁ (u • x₀ + y 0 • p + y 1 • e₂ + y 2 • e₃)).det := by
    rw [mvPoly_eval_finSucc', eval_linearPullback, eval_detPoly]
    congr 1
    have hcons : (Fin.cons u y : Fin 4 → ℝ) = ![u, y 0, y 1, y 2] := by
      ext i; fin_cases i <;> rfl
    rw [hcons, hM₀_mulVec]
  have hP_map_charpoly (y : Fin 3 → ℝ) :
      P.map (MvPolynomial.eval y) =
        (-(leafMatrix T₁ (y 0 • p + y 1 • e₂ + y 2 • e₃))).charpoly := by
    apply Polynomial.funext; intro u
    rw [hP_eval u y, Matrix.eval_charpoly]
    congr 1
    have hsc : Matrix.scalar (Fin 4) u = u • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
      ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h]
    rw [hsc, sub_neg_eq_add, ← hx₀_one, ← leafMatrix_smul, ← leafMatrix_add]
    congr 1; module
  have hP_coeff4 : P.coeff 4 = 1 := by
    have hdiff : P.coeff 4 - 1 = 0 := mvPoly_eq_zero_of_eval_eq_zero _ fun y => by
      have h1 : MvPolynomial.eval y (P.coeff 4) = (P.map (MvPolynomial.eval y)).coeff 4 := by
        rw [Polynomial.coeff_map]
      rw [map_sub, map_one, h1, hP_map_charpoly y]
      let A := -(leafMatrix T₁ (y 0 • p + y 1 • e₂ + y 2 • e₃))
      have hmon : A.charpoly.Monic := Matrix.charpoly_monic A
      have hdeg : A.charpoly.natDegree = 4 := by
        rw [Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin]
      have hc : A.charpoly.coeff 4 = 1 := by
        have := hmon.coeff_natDegree; rwa [hdeg] at this
      change A.charpoly.coeff 4 - 1 = 0
      rw [hc, sub_self]
    exact sub_eq_zero.mp hdiff
  have hP_deg_le : P.natDegree ≤ 4 := by
    refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun k hk => ?_
    exact mvPoly_eq_zero_of_eval_eq_zero _ fun y => by
      have h1 : MvPolynomial.eval y (P.coeff k) = (P.map (MvPolynomial.eval y)).coeff k := by
        rw [Polynomial.coeff_map]
      rw [h1, hP_map_charpoly y]
      apply Polynomial.coeff_eq_zero_of_natDegree_lt
      rw [Matrix.charpoly_natDegree_eq_dim, Fintype.card_fin]; omega
  have hP_deg : P.natDegree = 4 :=
    le_antisymm hP_deg_le (Polynomial.le_natDegree_of_ne_zero (by rw [hP_coeff4]; exact one_ne_zero))
  have hP_mon : P.Monic := by
    rw [Polynomial.Monic, Polynomial.leadingCoeff, hP_deg, hP_coeff4]
  -- Bézout identity in R[u]
  obtain ⟨AP, BP, D, hD_ne, hbez⟩ := exists_bezout_squarefree_deriv P hP_mon hP_sf
  -- Find a point (v', w₁', w₂') with w₁' ≠ 0 and D(v', w₁', w₂') ≠ 0
  obtain ⟨yD, hyD⟩ : ∃ yD : Fin 3 → ℝ, MvPolynomial.eval yD D ≠ 0 := by
    by_contra! hall; exact hD_ne (mvPoly_eq_zero_of_eval_eq_zero D hall)
  obtain ⟨rD, hrD, hballD⟩ := Metric.isOpen_iff.mp
    (isOpen_ne_fun (continuous_eval_mvPoly D) continuous_const) yD hyD
  let y' : Fin 3 → ℝ := if yD 1 = 0 then ![yD 0, rD / 2, yD 2] else yD
  have hy'_D : MvPolynomial.eval y' D ≠ 0 := by
    dsimp only [y']
    split_ifs with h0
    · apply hballD
      rw [Metric.mem_ball, dist_pi_lt_iff hrD]
      intro i; fin_cases i
      · simp [hrD]
      · simp [h0, abs_of_pos hrD]; linarith
      · simp [hrD]
    · exact hyD
  have hy'1_ne : y' 1 ≠ 0 := by
    dsimp only [y']
    split_ifs with h0
    · simp; linarith
    · exact h0
  let v' := y' 0
  let w₁' := y' 1
  let s₀ := y' 2 / y' 1
  have hcont_s : Continuous (fun s : ℝ => MvPolynomial.eval ![v', w₁', s * w₁'] D) :=
    (continuous_eval_mvPoly D).comp (continuous_pi fun i => by
      fin_cases i
      · exact continuous_const
      · exact continuous_const
      · exact continuous_id.mul continuous_const)
  have hs₀_D : MvPolynomial.eval ![v', w₁', s₀ * w₁'] D ≠ 0 := by
    have heq : (![v', w₁', s₀ * w₁'] : Fin 3 → ℝ) = y' := by
      ext i; fin_cases i
      · rfl
      · rfl
      · simp [s₀, w₁', div_mul_cancel₀ _ hy'1_ne]
    rw [heq]; exact hy'_D
  obtain ⟨εs, hεs, hball_s⟩ := Metric.isOpen_iff.mp
    (isOpen_ne_fun hcont_s continuous_const) s₀ hs₀_D
  -- Avoid the finite rank-≤-2 cover S₂ using the family φ_s(u x₀ + v p + w₁ e₂ + w₂ e₃) = w₂ - s w₁
  obtain ⟨S₂, hS₂⟩ := SemidefiniteNonERClosure.finite_rankLeTwo_cover T₁ hdeg₁
  let coord : (Fin 4 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ) := Matrix.mulVecLin M₀⁻¹
  have hM₀_inv_mul : M₀⁻¹ * M₀ = 1 := Matrix.nonsing_inv_mul M₀ (isUnit_iff_ne_zero.mpr hM₀_det)
  have hM₀_mul_inv : M₀ * M₀⁻¹ = 1 := Matrix.mul_nonsing_inv M₀ (isUnit_iff_ne_zero.mpr hM₀_det)
  have hcoord_basis (u v w₁ w₂ : ℝ) :
      coord (u • x₀ + v • p + w₁ • e₂ + w₂ • e₃) = ![u, v, w₁, w₂] := by
    change M₀⁻¹ *ᵥ (u • x₀ + v • p + w₁ • e₂ + w₂ • e₃) = ![u, v, w₁, w₂]
    rw [← hM₀_mulVec, Matrix.mulVec_mulVec, hM₀_inv_mul, Matrix.one_mulVec]
  have hdecomp (x : Fin 4 → ℝ) :
      x = coord x 0 • x₀ + coord x 1 • p + coord x 2 • e₂ + coord x 3 • e₃ := by
    rw [← hM₀_mulVec]
    have hc : ![coord x 0, coord x 1, coord x 2, coord x 3] = M₀⁻¹ *ᵥ x := by
      ext i; fin_cases i <;> rfl
    rw [hc, Matrix.mulVec_mulVec, hM₀_mul_inv, Matrix.one_mulVec]
  let φ_of (s : ℝ) : (Fin 4 → ℝ) →L[ℝ] ℝ :=
    LinearMap.toContinuousLinearMap
      ((LinearMap.proj (3 : Fin 4)).comp coord - s • (LinearMap.proj (2 : Fin 4)).comp coord)
  have hφ_of_apply (s : ℝ) (x : Fin 4 → ℝ) : φ_of s x = coord x 3 - s * coord x 2 := rfl
  -- Every nonzero rank-≤-2 vector z has (coord z 2, coord z 3) ≠ (0, 0)
  have hno_rank2_in_plane (z : Fin 4 → ℝ) (hz : z ≠ 0) (hrz : (leafMatrix T₁ z).rank ≤ 2) :
      coord z 2 ≠ 0 ∨ coord z 3 ≠ 0 := by
    by_contra hboth; push Not at hboth
    set c0 := coord z 0
    set c1 := coord z 1
    have hz_eq : z = c0 • x₀ + c1 • p := by
      have := hdecomp z; rw [hboth.1, hboth.2] at this; simpa [c0, c1] using this
    by_cases h0 : c0 = 0
    · rw [h0, zero_smul, zero_add] at hz_eq
      have h1 : c1 ≠ 0 := fun h1 => hz (by rw [hz_eq, h1, zero_smul])
      have hr : (leafMatrix T₁ z).rank = 3 := by
        have hm : leafMatrix T₁ z = (c1 • (1 : Matrix (Fin 4) (Fin 4) ℝ)) * leafMatrix T₁ p := by
          rw [hz_eq, leafMatrix_smul, smul_mul_assoc, one_mul]
        rw [hm, Matrix.rank_mul_eq_right_of_isUnit_det _ _ (by
          rw [Matrix.det_smul, Matrix.det_one, mul_one, Fintype.card_fin]
          exact isUnit_iff_ne_zero.mpr (pow_ne_zero 4 h1)), hrp₁]
      omega
    · have hdet_pos : 0 < (leafMatrix T₁ z).det := by
        rw [hdet₁]
        have hpos : 0 < (leafMatrix T z).det := by
          have hv : z = c0 • (x₀ + (c1 / c0) • p) := by
            rw [hz_eq, smul_add, smul_smul, mul_div_cancel₀ _ h0]
          rw [hv, leafMatrix_smul, Matrix.det_smul, Fintype.card_fin]
          exact mul_pos (by positivity) (hline_pos _)
        exact mul_pos (inv_pos.mpr hx₀_pos) hpos
      have hr4 : (leafMatrix T₁ z).rank = 4 := by
        simpa [Fintype.card_fin] using Matrix.rank_of_det_ne_zero hdet_pos.ne'
      omega
  -- Pick s* in (s₀ - εs, s₀ + εs) avoiding the finite set {coord z 3 / coord z 2 | z ∈ S₂}
  let badS : Finset ℝ := S₂.image fun z => coord z 3 / coord z 2
  have hinfIoo : (Set.Ioo (s₀ - εs) (s₀ + εs)).Infinite :=
    Set.Ioo_infinite (by linarith)
  obtain ⟨sStar, hsStar_Ioo, hsStar_not_bad⟩ := (hinfIoo.sdiff badS.finite_toSet).nonempty
  have hsStar_D : MvPolynomial.eval ![v', w₁', sStar * w₁'] D ≠ 0 :=
    hball_s (by
      rw [Metric.mem_ball, Real.dist_eq]
      exact abs_sub_lt_iff.mpr ⟨by linarith [hsStar_Ioo.2], by linarith [hsStar_Ioo.1]⟩)
  let φ₀ : (Fin 4 → ℝ) →L[ℝ] ℝ := φ_of sStar
  have hφ₀_x₀ : φ₀ x₀ = 0 := by
    rw [hφ_of_apply]
    have hc : coord x₀ = ![1, 0, 0, 0] := by
      simpa using hcoord_basis 1 0 0 0
    simp [hc]
  have hφ₀_p : φ₀ p = 0 := by
    rw [hφ_of_apply]
    have hc : coord p = ![0, 1, 0, 0] := by
      simpa using hcoord_basis 0 1 0 0
    simp [hc]
  have hφ₀_e₃ : φ₀ e₃ = 1 := by
    rw [hφ_of_apply]
    have hc : coord e₃ = ![0, 0, 0, 1] := by
      simpa using hcoord_basis 0 0 0 1
    simp [hc]
  have hφ₀_ne : φ₀ ≠ 0 := fun h0 => by rw [h0, zero_apply] at hφ₀_e₃; norm_num at hφ₀_e₃
  let q₀ : Fin 4 → ℝ := e₂ + sStar • e₃
  have hφ₀_q₀ : φ₀ q₀ = 0 := by
    rw [hφ_of_apply]
    have hc : coord q₀ = ![0, 0, 1, sStar] := by
      simpa [q₀] using hcoord_basis 0 0 1 sStar
    simp [hc]
  have havoid : ∀ x : Fin 4 → ℝ, x ≠ 0 → (leafMatrix T₁ x).rank ≤ 2 → φ₀ x ≠ 0 := by
    intro x hx hrx hφx
    obtain ⟨z, hzS, c, rfl⟩ := hS₂ x hx hrx
    have hc0 : c ≠ 0 := fun h0 => hx (by simp [h0])
    have hz0 : z ≠ 0 := fun h0 => hx (by simp [h0])
    have hrz : (leafMatrix T₁ z).rank ≤ 2 := by
      have hm : leafMatrix T₁ (c • z) = (c • (1 : Matrix (Fin 4) (Fin 4) ℝ)) * leafMatrix T₁ z := by
        rw [leafMatrix_smul, smul_mul_assoc, one_mul]
      rwa [hm, Matrix.rank_mul_eq_right_of_isUnit_det _ _ (by
        rw [Matrix.det_smul, Matrix.det_one, mul_one, Fintype.card_fin]
        exact isUnit_iff_ne_zero.mpr (pow_ne_zero 4 hc0))] at hrx
    have hφz : φ₀ z = 0 := (mul_eq_zero.mp (by simpa [map_smul, smul_eq_mul] using hφx)).resolve_left hc0
    rw [hφ_of_apply] at hφz
    rcases hno_rank2_in_plane z hz0 hrz with h2 | h3
    · have hs_eq : sStar = coord z 3 / coord z 2 := by field_simp [h2]; linarith
      exact hsStar_not_bad (Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨z, hzS, hs_eq.symm⟩))
    · by_cases h2 : coord z 2 = 0
      · rw [h2, mul_zero, sub_zero] at hφz; exact h3 hφz
      · have hs_eq : sStar = coord z 3 / coord z 2 := by field_simp [h2]; linarith
        exact hsStar_not_bad (Finset.mem_coe.mpr (Finset.mem_image.mpr ⟨z, hzS, hs_eq.symm⟩))
  -- Step 3: Show resultantPolyV at (φ₀, v*) is nonzero, then use continuity for an open ball
  let vStar : ℝ := v' / w₁'
  let yStar : Fin 3 → ℝ := ![v', w₁', sStar * w₁']
  have hcop_yStar : IsCoprime (P.map (MvPolynomial.eval yStar))
      (P.map (MvPolynomial.eval yStar)).derivative := by
    have hDval : MvPolynomial.eval yStar D ≠ 0 := hsStar_D
    refine ⟨C (MvPolynomial.eval yStar D)⁻¹ * AP.map (MvPolynomial.eval yStar),
      C (MvPolynomial.eval yStar D)⁻¹ * BP.map (MvPolynomial.eval yStar), ?_⟩
    have hm := congrArg (Polynomial.map (MvPolynomial.eval yStar)) hbez
    simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_C,
      ← Polynomial.derivative_map] at hm
    calc C (MvPolynomial.eval yStar D)⁻¹ * AP.map (MvPolynomial.eval yStar) *
            P.map (MvPolynomial.eval yStar) +
          C (MvPolynomial.eval yStar D)⁻¹ * BP.map (MvPolynomial.eval yStar) *
            (P.map (MvPolynomial.eval yStar)).derivative
        = C (MvPolynomial.eval yStar D)⁻¹ *
            (AP.map (MvPolynomial.eval yStar) * P.map (MvPolynomial.eval yStar) +
              BP.map (MvPolynomial.eval yStar) * (P.map (MvPolynomial.eval yStar)).derivative) := by
            ring
      _ = C (MvPolynomial.eval yStar D)⁻¹ * C (MvPolynomial.eval yStar D) := by rw [hm]
      _ = 1 := by rw [← Polynomial.C_mul, inv_mul_cancel₀ hDval, map_one]
  have hfu0_eq :
      detLinePoly (leafMatrix T₁ x₀) (leafMatrix T₁ (vStar • p + (1 : ℝ) • q₀)) =
        C (w₁'⁻¹ ^ 4) * (P.map (MvPolynomial.eval yStar)).comp (C w₁' * X) := by
    apply Polynomial.funext; intro u
    rw [eval_detLinePoly, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_comp,
      Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X, hP_eval (w₁' * u) yStar,
      ← leafMatrix_smul, ← leafMatrix_add]
    have hv : u • x₀ + (vStar • p + (1 : ℝ) • q₀) =
        w₁'⁻¹ • ((w₁' * u) • x₀ + yStar 0 • p + yStar 1 • e₂ + yStar 2 • e₃) := by
      have hy0 : yStar 0 = v' := rfl
      have hy1 : yStar 1 = w₁' := rfl
      have hy2 : yStar 2 = sStar * w₁' := rfl
      have hw₁'_ne : w₁' ≠ 0 := hy'1_ne
      rw [hy0, hy1, hy2]
      ext i
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, q₀, vStar, one_mul]
      field_simp [hw₁'_ne]; ring
    rw [hv, leafMatrix_smul, Matrix.det_smul, Fintype.card_fin]
  have hcop_fu0 :
      IsCoprime
        (detLinePoly (leafMatrix T₁ x₀) (leafMatrix T₁ (vStar • p + (1 : ℝ) • q₀)))
        (detLinePoly (leafMatrix T₁ x₀) (leafMatrix T₁ (vStar • p + (1 : ℝ) • q₀))).derivative := by
    rw [hfu0_eq]
    exact isCoprime_rescale_deriv hy'1_ne hcop_yStar
  have hres0_ne :
      (sylMat
        (lagCoeff T₁ x₀ p q₀ vStar 1 0) (lagCoeff T₁ x₀ p q₀ vStar 1 1)
        (lagCoeff T₁ x₀ p q₀ vStar 1 2) (lagCoeff T₁ x₀ p q₀ vStar 1 3)
        (lagCoeff T₁ x₀ p q₀ vStar 1 4)).det ≠ 0 := by
    have hc := lagCoeff_eq_detLinePoly_coeff T₁ x₀ p q₀ vStar 1
    rw [hc.1, hc.2.1, hc.2.2.1, hc.2.2.2.1, hc.2.2.2.2]
    have hform := detLinePoly_eq_coeffs (leafMatrix T₁ x₀) (leafMatrix T₁ (vStar • p + (1 : ℝ) • q₀))
    have hc4 : (detLinePoly (leafMatrix T₁ x₀) (leafMatrix T₁ (vStar • p + (1 : ℝ) • q₀))).coeff 4 ≠ 0 := by
      rw [detLinePoly_coeff4, hx₀_one, Matrix.det_one]; exact one_ne_zero
    apply sylMat_det_ne_zero_of_isCoprime _ _ _ _ _ hc4
    rwa [← hform]
  -- Continuity of basis b₀(φ), b₁(φ), b₂(φ) and Sylvester determinant around φ₀
  let b₀ : ((Fin 4 → ℝ) →L[ℝ] ℝ) → (Fin 4 → ℝ) := fun φ => x₀ - (φ x₀ / φ e₃) • e₃
  let b₁ : ((Fin 4 → ℝ) →L[ℝ] ℝ) → (Fin 4 → ℝ) := fun φ => p - (φ p / φ e₃) • e₃
  let b₂ : ((Fin 4 → ℝ) →L[ℝ] ℝ) → (Fin 4 → ℝ) := fun φ => q₀ - (φ q₀ / φ e₃) • e₃
  have hb₀_0 : b₀ φ₀ = x₀ := by simp [b₀, hφ₀_x₀]
  have hb₁_0 : b₁ φ₀ = p := by simp [b₁, hφ₀_p]
  have hb₂_0 : b₂ φ₀ = q₀ := by simp [b₂, hφ₀_q₀]
  have hcont_ev (v : Fin 4 → ℝ) : Continuous (fun φ : (Fin 4 → ℝ) →L[ℝ] ℝ => φ v) :=
    (ContinuousLinearMap.apply ℝ ℝ v).continuous
  have hcont_b₀ : ContinuousAt b₀ φ₀ :=
    continuousAt_const.sub
      ((((hcont_ev x₀).continuousAt.div (hcont_ev e₃).continuousAt (by rw [hφ₀_e₃]; exact one_ne_zero))).smul
        continuousAt_const)
  have hcont_b₁ : ContinuousAt b₁ φ₀ :=
    continuousAt_const.sub
      ((((hcont_ev p).continuousAt.div (hcont_ev e₃).continuousAt (by rw [hφ₀_e₃]; exact one_ne_zero))).smul
        continuousAt_const)
  have hcont_b₂ : ContinuousAt b₂ φ₀ :=
    continuousAt_const.sub
      ((((hcont_ev q₀).continuousAt.div (hcont_ev e₃).continuousAt (by rw [hφ₀_e₃]; exact one_ne_zero))).smul
        continuousAt_const)
  have hcont_g (u : ℝ) : ContinuousAt
      (fun φ : (Fin 4 → ℝ) →L[ℝ] ℝ =>
        (leafMatrix T₁ (u • b₀ φ + vStar • b₁ φ + (1 : ℝ) • b₂ φ)).det) φ₀ := by
    have hlin : ContinuousAt (fun φ : (Fin 4 → ℝ) →L[ℝ] ℝ =>
        u • b₀ φ + vStar • b₁ φ + (1 : ℝ) • b₂ φ) φ₀ :=
      ((hcont_b₀.const_smul u).add (hcont_b₁.const_smul vStar)).add (hcont_b₂.const_smul (1 : ℝ))
    exact ((continuous_det_leafMatrix T₁).continuousAt).comp hlin
  have hcont_lag0 : ContinuousAt (fun φ => lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 0) φ₀ := by
    simpa [lagCoeff] using hcont_g 0
  have hcont_lag1 : ContinuousAt (fun φ => lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 1) φ₀ := by
    simp only [lagCoeff, Matrix.cons_val_one, Matrix.cons_val_zero]
    exact ((continuousAt_const.mul ((hcont_g 1).sub (hcont_g (-1)))).sub
      ((hcont_g 2).sub (hcont_g (-2)))).div_const 12
  have hcont_lag2 : ContinuousAt (fun φ => lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 2) φ₀ := by
    simp only [lagCoeff, Matrix.cons_val]
    exact (((continuousAt_const.mul ((hcont_g 1).add (hcont_g (-1)))).sub
      ((hcont_g 2).add (hcont_g (-2)))).sub (continuousAt_const.mul (hcont_g 0))).div_const 24
  have hcont_lag3 : ContinuousAt (fun φ => lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 3) φ₀ := by
    simp only [lagCoeff, Matrix.cons_val]
    exact (((hcont_g 2).sub (hcont_g (-2))).sub
      (continuousAt_const.mul ((hcont_g 1).sub (hcont_g (-1))))).div_const 12
  have hcont_lag4 : ContinuousAt (fun φ => lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 4) φ₀ := by
    simp only [lagCoeff, Matrix.cons_val]
    exact ((((hcont_g 2).add (hcont_g (-2))).sub
      (continuousAt_const.mul ((hcont_g 1).add (hcont_g (-1))))).add
      (continuousAt_const.mul (hcont_g 0))).div_const 24
  have hcont_syl : ContinuousAt (fun φ : (Fin 4 → ℝ) →L[ℝ] ℝ =>
      (sylMat
        (lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 0)
        (lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 1)
        (lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 2)
        (lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 3)
        (lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 4)).det) φ₀ :=
    continuousAt_sylMat_det hcont_lag0 hcont_lag1 hcont_lag2 hcont_lag3 hcont_lag4
  have hcont_detb0 : ContinuousAt (fun φ : (Fin 4 → ℝ) →L[ℝ] ℝ => (leafMatrix T₁ (b₀ φ)).det) φ₀ :=
    (continuous_det_leafMatrix T₁).continuousAt.comp hcont_b₀
  have hev_all : ∀ᶠ φ in nhds φ₀,
      φ e₃ ≠ 0 ∧ 0 < (leafMatrix T₁ (b₀ φ)).det ∧
      (sylMat
        (lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 0)
        (lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 1)
        (lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 2)
        (lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 3)
        (lagCoeff T₁ (b₀ φ) (b₁ φ) (b₂ φ) vStar 1 4)).det ≠ 0 := by
    refine (((hcont_ev e₃).continuousAt.eventually_ne (by rw [hφ₀_e₃]; exact one_ne_zero)).and
      ((hcont_detb0.eventually (isOpen_Ioi.mem_nhds (by
          dsimp only; rw [hb₀_0, hx₀_one, Matrix.det_one]; norm_num))).and
        (hcont_syl.eventually_ne (by simpa only [hb₀_0, hb₁_0, hb₂_0] using hres0_ne)))).mono
      fun φ ⟨h1, h2, h3⟩ => ⟨h1, h2, h3⟩
  obtain ⟨δ₂, hδ₂, hball₂⟩ := Metric.eventually_nhds_iff.mp hev_all
  obtain ⟨δ₁, hδ₁, hrank₃⟩ := DoublePointLeafS.rankThree_neighborhood T₁ hdeg₁ φ₀ havoid
  have hnbhd : ∃ δ > 0, ∀ φ : (Fin 4 → ℝ) →L[ℝ] ℝ, ‖φ - φ₀‖ < δ →
      Div443.HasFiniteRank3Hyperplane T₁ φ := by
    refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun φ hφ => ?_⟩
    have hφ₁ : ‖φ - φ₀‖ < δ₁ := lt_of_lt_of_le hφ (min_le_left _ _)
    have hφ₂ : dist φ φ₀ < δ₂ := by
      rw [dist_eq_norm]; exact lt_of_lt_of_le hφ (min_le_right _ _)
    obtain ⟨hφe₃, hb₀_pos, hsyl_ne⟩ := hball₂ hφ₂
    refine ⟨?_, hrank₃ φ hφ₁⟩
    have hspan_φ : ∀ x : Fin 4 → ℝ, φ x = 0 → ∃ u v w : ℝ, x = u • b₀ φ + v • b₁ φ + w • b₂ φ := by
      intro x hxφ
      let u := coord x 0
      let v := coord x 1
      let w := coord x 2
      let z := coord x 3 - sStar * coord x 2
      have hx_q : x = u • x₀ + v • p + w • q₀ + z • e₃ := by
        have hd := hdecomp x
        dsimp only [u, v, w, z, q₀]
        rw [smul_add, smul_smul, sub_smul]
        ext i; have hi := congrFun hd i
        simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul] at hi ⊢
        linarith
      have hz_eq : z = -(u * (φ x₀ / φ e₃) + v * (φ p / φ e₃) + w * (φ q₀ / φ e₃)) := by
        have h0 : φ (u • x₀ + v • p + w • q₀ + z • e₃) = 0 := by rw [← hx_q]; exact hxφ
        simp only [map_add, map_smul, smul_eq_mul] at h0
        field_simp [hφe₃]; linarith
      refine ⟨u, v, w, ?_⟩
      rw [hx_q, hz_eq]
      dsimp only [b₀, b₁, b₂]
      ext i; simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
    have hres_ne : resultantPolyV T₁ (b₀ φ) (b₁ φ) (b₂ φ) ≠ 0 := fun h0 => by
      have hv := congrArg (Polynomial.eval vStar) h0
      rw [Polynomial.eval_zero, eval_resultantPolyV] at hv
      exact hsyl_ne hv
    exact finite_zeros_on_hyperplane_of_resultant_ne_zero T₁ hnn₁ φ (b₀ φ) (b₁ φ) (b₂ φ)
      hspan_φ hb₀_pos hres_ne
  -- Step 4: Assemble IsLeafSExteriorDoublePoint T₁ and close via DoublePointLeafS
  have hS : Div443.IsLeafSExteriorDoublePoint T₁ :=
    isLeafSExteriorDoublePoint_of_hasDoubleZeroCharpoly T₁ hnn₁ x₀ p hx₀_one hchar₁
      φ₀ hφ₀_ne hφ₀_x₀ hφ₀_p hnbhd
  exact hback (DoublePointLeafS.hasRankLe_eight_of_leafS_of_box T₁ hnn₁ h1₁ hner₁ hS hBox)

end Maxrank444.Real
