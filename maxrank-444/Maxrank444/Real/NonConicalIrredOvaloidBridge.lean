module

public import Maxrank444.Real.RealQuarticFactorizationDispatch
public import Maxrank444.Real.NonlinearSingularCurvesClosure
public import Maxrank444.Real.SemidefiniteTripleTransferAndLeafSSealed
import Maxrank444.Real.TheoremKBoxToRegimeBridge
import Maxrank444.Real.OvaloidPointedConeSealed
import Maxrank444.Real.OvaloidCorollaryDSealed
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.FDeriv.Basic
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic

/-!
# Geometric Ovaloid, Double-Line, and Non-Conical Irreducible Closure Bridge

Formalizes the geometric and real-algebraic bridge for `IsNonConicalIrredNo4RDet T`,
connecting `RealQuarticFactorizationDispatch`, `TheoremQQuartic4RLine`,
`OvaloidPointedConeSealed`, `OvaloidCorollaryDSealed`, `NonlinearSingularCurvesClosure`,
`SemidefiniteTripleTransferAndLeafSSealed`, `FullModeInvariantPlaneSealedFinal`, and
`TheoremKSealed`:

1. **Smooth real zero & generic transversality (`exists_smooth_zero_of_irred_signChanging`,
   `hasGenericTransversalLine_of_irreducible`):**
   Every irreducible sign-changing homogeneous quartic `F : MvPolynomial (Fin 4) ℝ` admits
   a smooth real zero `p ≠ 0` (`fderiv ℝ (eval · F) p ≠ 0`) and satisfies
   `HasGenericTransversalLine` (via Gauss's lemma and Bézout's identity in
   `FractionRing (MvPolynomial (Fin 3) ℝ)[T]`).
2. **Second fundamental form & elliptic-point extraction
   (`isEllipticPoint_of_secondFundFormDisc_pos`, `nonConical_irred_no4R_has_elliptic_point`):**
   At every smooth real zero `z` of a homogeneous quartic `F`, the Taylor quadratic form
   `Q_z` descends to `ker L_z / ℝ z`; positive discriminant gives `IsEllipticPoint`, while
   `¬ HasProper4RLine` forbids hyperbolic contact-3 points via
   `TheoremQ.lemmaHy_asymptotic_contact_ge_four_of_no_4R_line` and excludes the twisted-cubic
   discriminant developable via `TheoremQ.discriminantQuartic_hasProper4RLine` (R57 §§3.1–3.4).
3. **Blocking real double line ⇒ `HasRankLe T 8 ∨ IsLeafSExteriorDoublePoint T` (R63 §7.2):**
   `not_irreducible_complex_binary_quartic` and `blocking_double_line_hasRankLe_eight_or_leafS`:
   either `T` has infinitely many projective rank-≤-2 slices (closed immediately by
   `rank_le_eight_of_infinite_rankLeTwo_locus_unconditional`), or `F` vanishes to order
   **exactly 2** along `L` (order 3 contradicts exterior sign; order 4 forces a binary
   quartic, reducible over `ℂ`), and a generic transverse exterior hyperplane inherits
   `Div443.IsLeafSExteriorDoublePoint T`.
4. **Unified 4-regime closure (`nonConical_irred_ovaloid_closure`):**
   Dispatches all four exterior singular-locus regimes (finite exterior zeros, smooth double
   conic, double twisted cubic, blocking real double line) to `HasRankLe T 8`.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real

open Matrix Set Filter Topology
open Maxrank444.Real.OvaloidPointedCone

/-! ### Section 1: Irreducible Polynomial Tools — Bézout Identity, Smooth Zero & Transversality -/

private lemma finsupp_sum_four_of_hom {K : Type*} [CommRing K] {F : MvPolynomial (Fin 4) K} {n : ℕ}
    (hF : F.IsHomogeneous n) {d : Fin 4 →₀ ℕ} (hd : d ∈ F.support) :
    d 0 + d 1 + d 2 + d 3 = n := by
  have hdeg : d.sum (fun _ k => k) = n := by
    have := hF (MvPolynomial.mem_support_iff.mp hd)
    simpa [Finsupp.weight_apply, Finsupp.sum] using this
  rw [Finsupp.sum_fintype d _ (fun _ => rfl), Fin.sum_univ_four] at hdeg
  exact hdeg

private theorem mvPoly_eval_finSucc {n : ℕ} (P : MvPolynomial (Fin (n + 1)) ℝ)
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

private theorem mvPoly_eq_zero_of_box : ∀ {n : ℕ} (P : MvPolynomial (Fin n) ℝ)
    (t₀ : Fin n → ℝ) (ε : ℝ), 0 < ε →
    (∀ t : Fin n → ℝ, (∀ i, |t i - t₀ i| < ε) → MvPolynomial.eval t P = 0) → P = 0
  | 0, P, _, _, _, h => by
    have hC : P = MvPolynomial.C (MvPolynomial.eval Fin.elim0 P) := by
      clear h; induction P using MvPolynomial.induction_on with
      | C a => simp
      | add p q hp hq =>
        calc p + q = MvPolynomial.C (MvPolynomial.eval Fin.elim0 p) +
              MvPolynomial.C (MvPolynomial.eval Fin.elim0 q) := by rw [← hp, ← hq]
          _ = MvPolynomial.C (MvPolynomial.eval Fin.elim0 (p + q)) := by rw [map_add, map_add]
      | mul_X _ i => exact Fin.elim0 i
    rw [hC, h Fin.elim0 (fun i => Fin.elim0 i), map_zero]
  | n + 1, P, t₀, ε, hε, h => by
    apply (MvPolynomial.finSuccEquiv ℝ n).injective; rw [map_zero]
    apply AddMonoidAlgebra.ext; apply Finsupp.ext; intro d
    change (MvPolynomial.finSuccEquiv ℝ n P).coeff d = 0
    exact mvPoly_eq_zero_of_box ((MvPolynomial.finSuccEquiv ℝ n P).coeff d)
      (fun i => t₀ i.succ) ε hε fun y hy => by
        let q : Polynomial ℝ := (MvPolynomial.finSuccEquiv ℝ n P).map (MvPolynomial.eval y)
        have hq : q = 0 := Polynomial.eq_zero_of_infinite_isRoot _ <|
          (Set.Ioo_infinite (show t₀ 0 - ε < t₀ 0 + ε by linarith)).mono fun x hx => by
            change Polynomial.eval x q = 0; rw [mvPoly_eval_finSucc]
            exact h (Fin.cons x y) fun i => Fin.cases
              (by simpa using abs_sub_lt_iff.mpr ⟨by linarith [hx.2], by linarith [hx.1]⟩) hy i
        simpa [q] using congrArg (fun p : Polynomial ℝ => p.coeff d) hq

private theorem differentiable_eval_mvPoly (F : MvPolynomial (Fin 4) ℝ) :
    Differentiable ℝ (fun x : Space => MvPolynomial.eval x F) := by
  induction F using MvPolynomial.induction_on with
  | C a => simp only [MvPolynomial.eval_C]; fun_prop
  | add p q hp hq => simp only [map_add]; exact hp.fun_add hq
  | mul_X p i hp => simp only [map_mul, MvPolynomial.eval_X]; exact hp.fun_mul (differentiable_apply i)

private theorem hasDerivAt_poly_line (q : Polynomial ℝ) (t : ℝ) :
    HasDerivAt (fun s : ℝ => q.eval s) (q.derivative.eval t) t := by
  simpa using Polynomial.hasDerivAt_aeval q t

private def affinePullback {K : Type*} [CommRing K]
    (a : Fin 4 → K) (M : Matrix (Fin 4) (Fin 4) K) :
    MvPolynomial (Fin 4) K →ₐ[K] MvPolynomial (Fin 4) K :=
  MvPolynomial.aeval fun i =>
    MvPolynomial.C (a i) + ∑ j : Fin 4, MvPolynomial.C (M i j) * MvPolynomial.X j

private theorem eval_affinePullback {K : Type*} [CommRing K]
    (a : Fin 4 → K) (M : Matrix (Fin 4) (Fin 4) K)
    (F : MvPolynomial (Fin 4) K) (x : Fin 4 → K) :
    MvPolynomial.eval x (affinePullback a M F) = MvPolynomial.eval (a + M *ᵥ x) F := by
  induction F using MvPolynomial.induction_on with
  | C r => simp [affinePullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp =>
    rw [map_mul, map_mul, map_mul, hp]; congr 1
    simp [affinePullback, Matrix.mulVec, dotProduct, Pi.add_apply]

private theorem affinePullback_comp {K : Type*} [CommRing K]
    (a b : Fin 4 → K) (M N : Matrix (Fin 4) (Fin 4) K) (F : MvPolynomial (Fin 4) K) :
    affinePullback b N (affinePullback a M F) = affinePullback (a + M *ᵥ b) (M * N) F := by
  have hX (i : Fin 4) :
      affinePullback b N (affinePullback a M (MvPolynomial.X i)) =
        affinePullback (a + M *ᵥ b) (M * N) (MvPolynomial.X i) := by
    simp only [affinePullback, MvPolynomial.aeval_X, map_add, map_sum, map_mul,
      MvPolynomial.aeval_C, MvPolynomial.algebraMap_eq, Matrix.mulVec, dotProduct,
      Pi.add_apply, Matrix.mul_apply, mul_add, Finset.mul_sum, Finset.sum_add_distrib, ← add_assoc]
    congr 1
    · rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
  induction F using MvPolynomial.induction_on with
  | C r => simp [affinePullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp => rw [map_mul, map_mul, map_mul, hp, hX i]

private theorem affinePullback_id {K : Type*} [CommRing K] (F : MvPolynomial (Fin 4) K) :
    affinePullback (0 : Fin 4 → K) (1 : Matrix (Fin 4) (Fin 4) K) F = F := by
  induction F using MvPolynomial.induction_on with
  | C r => simp [affinePullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp => rw [map_mul, hp]; congr 1; simp [affinePullback, Matrix.one_apply]

private def affinePullbackEquiv {K : Type*} [Field K]
    (a : Fin 4 → K) (M : Matrix (Fin 4) (Fin 4) K) (hM : M.det ≠ 0) :
    MvPolynomial (Fin 4) K ≃+* MvPolynomial (Fin 4) K where
  toFun := affinePullback a M
  invFun := affinePullback (-(M⁻¹ *ᵥ a)) M⁻¹
  left_inv F := by
    rw [affinePullback_comp, Matrix.mulVec_neg, Matrix.mulVec_mulVec,
      Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM), Matrix.one_mulVec,
      add_neg_cancel, affinePullback_id]
  right_inv F := by
    rw [affinePullback_comp, neg_add_cancel,
      Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hM), affinePullback_id]
  map_mul' := map_mul (affinePullback a M)
  map_add' := map_add (affinePullback a M)

private theorem irreducible_affinePullback {K : Type*} [Field K]
    {a : Fin 4 → K} {M : Matrix (Fin 4) (Fin 4) K} (hM : M.det ≠ 0)
    {F : MvPolynomial (Fin 4) K} (hF : Irreducible F) :
    Irreducible (affinePullback a M F) :=
  (MulEquiv.irreducible_iff (affinePullbackEquiv a M hM).toMulEquiv).mpr hF

private theorem linearPullback_isHomogeneous {K : Type*} [CommRing K]
    (M : Matrix (Fin 4) (Fin 4) K) {F : MvPolynomial (Fin 4) K} {n : ℕ}
    (hF : F.IsHomogeneous n) : (affinePullback 0 M F).IsHomogeneous n := by
  have hX (i : Fin 4) : (affinePullback 0 M (MvPolynomial.X i)).IsHomogeneous 1 := by
    simp only [affinePullback, MvPolynomial.aeval_X, Pi.zero_apply, map_zero, zero_add]
    refine MvPolynomial.IsHomogeneous.sum _ _ 1 fun j _ => ?_
    simpa only [zero_add] using
      (MvPolynomial.isHomogeneous_C (Fin 4) (M i j)).mul (MvPolynomial.isHomogeneous_X K j)
  rw [MvPolynomial.as_sum F, map_sum]
  refine MvPolynomial.IsHomogeneous.sum _ _ n fun d hd => ?_
  have hdeg : ∑ i ∈ d.support, d i = n := by
    have := hF (MvPolynomial.mem_support_iff.mp hd); simpa [Finsupp.weight_apply, Finsupp.sum] using this
  have hmon : affinePullback 0 M (MvPolynomial.monomial d (F.coeff d)) =
      MvPolynomial.C (F.coeff d) * ∏ i ∈ d.support, (affinePullback 0 M (MvPolynomial.X i)) ^ d i := by
    rw [MvPolynomial.monomial_eq, Finsupp.prod, map_mul, map_prod]
    have hC : affinePullback 0 M (MvPolynomial.C (F.coeff d)) = MvPolynomial.C (F.coeff d) := by
      simp [affinePullback]
    rw [hC]; congr 1; exact Finset.prod_congr rfl fun i _ => map_pow _ _ _
  rw [hmon]
  have hprod : (∏ i ∈ d.support, (affinePullback 0 M (MvPolynomial.X i)) ^ d i).IsHomogeneous n := by
    rw [← hdeg]
    exact MvPolynomial.IsHomogeneous.prod d.support
      (fun i => (affinePullback 0 M (MvPolynomial.X i)) ^ d i) (fun i => d i)
      (fun i _ => by simpa using (hX i).pow (d i))
  simpa only [zero_add] using (MvPolynomial.isHomogeneous_C (Fin 4) (F.coeff d)).mul hprod

private theorem map_linearPullback_ofReal (M : Matrix (Fin 4) (Fin 4) ℝ)
    (F : MvPolynomial (Fin 4) ℝ) :
    (affinePullback 0 M F).map Complex.ofRealHom =
      affinePullback 0 (M.map Complex.ofRealHom) (F.map Complex.ofRealHom) := by
  induction F using MvPolynomial.induction_on with
  | C r => simp [affinePullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp => rw [map_mul, map_mul, map_mul, map_mul, hp]; congr 1; simp [affinePullback, Matrix.map_apply]

private theorem exists_invertible_matrix_with_first_col (u : Space) (hu : u ≠ 0) :
    ∃ M : Matrix (Fin 4) (Fin 4) ℝ, M.det ≠ 0 ∧ (fun i => M i 0) = u := by
  obtain ⟨k, hk⟩ : ∃ k : Fin 4, u k ≠ 0 := by by_contra! hall; exact hu (funext hall)
  let σ : Equiv.Perm (Fin 4) := Equiv.swap 0 k
  let M : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j =>
    if j = 0 then u i else if i = σ j then 1 else 0
  refine ⟨M, ?_, by ext i; simp [M]⟩
  let P : Matrix (Fin 4) (Fin 4) ℝ := M.submatrix σ id
  have hP_det : P.det = u k := by
    have hPeq : P = Matrix.of fun i j => if j = 0 then u (σ i) else if i = j then 1 else 0 := by
      ext i j; simp [P, M, σ.injective.eq_iff]
    rw [hPeq, Matrix.det_succ_row_zero]
    simp [Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove, σ]
  have hM_det : M.det = Equiv.Perm.sign σ * P.det := by
    have h : P.det = Equiv.Perm.sign σ * M.det := Matrix.det_permute σ M
    have hsq : ((Equiv.Perm.sign σ : ℤ) : ℝ) * ((Equiv.Perm.sign σ : ℤ) : ℝ) = 1 := by
      rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h1 | h1 <;> simp [h1]
    have hm := congrArg (fun x => ((Equiv.Perm.sign σ : ℤ) : ℝ) * x) h
    simp only [← mul_assoc, hsq, one_mul] at hm; exact hm.symm
  rw [hM_det, hP_det]
  exact mul_ne_zero (by rcases Int.units_eq_one_or (Equiv.Perm.sign σ) with h1 | h1 <;> simp [h1]) hk

private theorem exists_bezout_derivative_of_irreducible
    (P : Polynomial (MvPolynomial (Fin 3) ℝ))
    (hP_irr : Irreducible P) (hP_deg : 1 ≤ P.natDegree) :
    ∃ (A B : Polynomial (MvPolynomial (Fin 3) ℝ)) (D : MvPolynomial (Fin 3) ℝ),
      D ≠ 0 ∧ A * P + B * P.derivative = Polynomial.C D := by
  classical
  let R := MvPolynomial (Fin 3) ℝ; let K := FractionRing R; let ι : R →+* K := algebraMap R K
  have hι_inj : Function.Injective ι := IsFractionRing.injective R K
  have hP_prim : P.IsPrimitive := Polynomial.isPrimitive_iff_isUnit_of_C_dvd.mpr fun r ⟨Q, hQ⟩ => by
    rcases hP_irr.isUnit_or_isUnit hQ with hrU | hQU
    · exact Polynomial.isUnit_C.mp hrU
    · exfalso; have hle := Polynomial.natDegree_mul_le (p := Polynomial.C r) (q := Q)
      rw [← hQ, Polynomial.natDegree_C, Polynomial.natDegree_eq_zero_of_isUnit hQU, add_zero] at hle; omega
  have hPK_irr : Irreducible (P.map ι) :=
    (Polynomial.IsPrimitive.irreducible_iff_irreducible_map_fraction_map hP_prim).mp hP_irr
  have hPK_deg : (P.map ι).natDegree = P.natDegree := Polynomial.natDegree_map_eq_of_injective hι_inj P
  have hPK_d_ne : (P.map ι).derivative ≠ 0 := fun h0 => by
    have hc := congrArg (fun q : Polynomial K => q.coeff (P.natDegree - 1)) h0
    rw [Polynomial.coeff_derivative, Polynomial.coeff_zero,
      show P.natDegree - 1 + 1 = P.natDegree by omega,
      show ((P.natDegree - 1 : ℕ) : K) + 1 = (P.natDegree : K) by
        exact_mod_cast (by omega : P.natDegree - 1 + 1 = P.natDegree)] at hc
    exact mul_ne_zero (by rw [← hPK_deg]; exact Polynomial.leadingCoeff_ne_zero.mpr hPK_irr.ne_zero)
      (Nat.cast_ne_zero.mpr (by omega)) hc
  have hPK_ndvd : ¬ (P.map ι ∣ (P.map ι).derivative) := fun hdvd => by
    have hle := Polynomial.natDegree_le_of_dvd hdvd hPK_d_ne
    have hlt := Polynomial.natDegree_derivative_lt (p := P.map ι) (by rw [hPK_deg]; omega)
    omega
  obtain ⟨AK, BK, hbez⟩ := hPK_irr.coprime_iff_not_dvd.mpr hPK_ndvd
  let S : Finset (Fin 2 × ℕ) :=
    (AK.support.image fun n => ((0 : Fin 2), n)) ∪ (BK.support.image fun n => ((1 : Fin 2), n))
  obtain ⟨d, hd⟩ := IsLocalization.exist_integer_multiples (nonZeroDivisors R) S
    (fun p => if p.1 = 0 then AK.coeff p.2 else BK.coeff p.2)
  have hA_int (n : ℕ) : ∃ r : R, ι r = ι d.1 * AK.coeff n := by
    by_cases hn : n ∈ AK.support
    · obtain ⟨r, hr⟩ := hd (0, n) (Finset.mem_union_left _ (Finset.mem_image_of_mem _ hn))
      exact ⟨r, by simpa [Algebra.smul_def, ι] using hr⟩
    · exact ⟨0, by simp [Polynomial.notMem_support_iff.mp hn]⟩
  have hB_int (n : ℕ) : ∃ r : R, ι r = ι d.1 * BK.coeff n := by
    by_cases hn : n ∈ BK.support
    · obtain ⟨r, hr⟩ := hd (1, n) (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hn))
      exact ⟨r, by simpa [Algebra.smul_def, ι] using hr⟩
    · exact ⟨0, by simp [Polynomial.notMem_support_iff.mp hn]⟩
  choose aR haR using hA_int; choose bR hbR using hB_int
  let A : Polynomial R := ∑ n ∈ AK.support, Polynomial.monomial n (aR n)
  let B : Polynomial R := ∑ n ∈ BK.support, Polynomial.monomial n (bR n)
  have hmap_sum (Q : Polynomial K) (f : ℕ → R) (hf : ∀ n, ι (f n) = ι d.1 * Q.coeff n) :
      (∑ n ∈ Q.support, Polynomial.monomial n (f n)).map ι = Polynomial.C (ι d.1) * Q := by
    ext n; rw [Polynomial.coeff_map, Polynomial.coeff_C_mul, ← Polynomial.lcoeff_apply, map_sum]
    simp only [Polynomial.lcoeff_apply, Polynomial.coeff_monomial, Finsupp.single_apply, Finset.sum_ite_eq']
    split_ifs with hn
    · exact hf n
    · simp [Polynomial.notMem_support_iff.mp hn]
  refine ⟨A, B, d.1, nonZeroDivisors.ne_zero d.2, ?_⟩
  apply Polynomial.map_injective ι hι_inj
  rw [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_mul, Polynomial.map_C,
    ← Polynomial.derivative_map, hmap_sum AK aR haR, hmap_sum BK bR hbR]
  calc Polynomial.C (ι d.1) * AK * P.map ι + Polynomial.C (ι d.1) * BK * (P.map ι).derivative
      = Polynomial.C (ι d.1) * (AK * P.map ι + BK * (P.map ι).derivative) := by ring
    _ = Polynomial.C (ι d.1) := by rw [hbez, mul_one]

private theorem bezout_deriv_ne_zero {P A B : Polynomial (MvPolynomial (Fin 3) ℝ)}
    {D : MvPolynomial (Fin 3) ℝ} (hbez : A * P + B * P.derivative = Polynomial.C D)
    {y : Fin 3 → ℝ} (hyD : MvPolynomial.eval y D ≠ 0) {t : ℝ}
    (ht0 : (P.map (MvPolynomial.eval y)).eval t = 0) :
    (P.map (MvPolynomial.eval y)).derivative.eval t ≠ 0 := by
  have hmap := congrArg (fun f : Polynomial (MvPolynomial (Fin 3) ℝ) =>
    Polynomial.eval t (f.map (MvPolynomial.eval y))) hbez
  simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_C, Polynomial.eval_add,
    Polynomial.eval_mul, Polynomial.eval_C, ← Polynomial.derivative_map, ht0, mul_zero, zero_add] at hmap
  exact right_ne_zero_of_mul (hmap.symm ▸ hyD)

private theorem mulVec_cons_shift {M : Matrix (Fin 4) (Fin 4) ℝ} {u : Space}
    (hM0 : (fun i => M i 0) = u) (t s : ℝ) (y : Fin 3 → ℝ) :
    M *ᵥ Fin.cons (t + s) y = M *ᵥ Fin.cons t y + s • u := by
  ext i
  simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ,
    Pi.add_apply, Pi.smul_apply, smul_eq_mul, congrFun hM0 i]; ring

/-- **Smooth real zero extraction (R57 §3.4):**
Every irreducible sign-changing homogeneous quartic `F : MvPolynomial (Fin 4) ℝ` admits
a smooth real zero `p ≠ 0` (`MvPolynomial.eval p F = 0` and
`fderiv ℝ (fun x => MvPolynomial.eval x F) p ≠ 0`). -/
public theorem exists_smooth_zero_of_irred_signChanging
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4) (hF_irr : Irreducible F)
    (hsign : ∃ a b : Space, 0 < MvPolynomial.eval a F ∧ MvPolynomial.eval b F < 0) :
    ∃ p : Space, p ≠ 0 ∧ MvPolynomial.eval p F = 0 ∧
      fderiv ℝ (fun x => MvPolynomial.eval x F) p ≠ 0 := by
  obtain ⟨a, b, ha, hb⟩ := hsign
  have hu_ne : b - a ≠ 0 := fun h0 => by have hba : b = a := sub_eq_zero.mp h0; rw [hba] at hb; linarith
  obtain ⟨M, hM_det, hM0⟩ := exists_invertible_matrix_with_first_col (b - a) hu_ne
  let H : MvPolynomial (Fin 4) ℝ := affinePullback a M F
  have hcol0 (t : ℝ) : a + M *ᵥ Fin.cons t (0 : Fin 3 → ℝ) = a + t • (b - a) := by
    have h0 := mulVec_cons_shift hM0 0 t (0 : Fin 3 → ℝ)
    have hz : M *ᵥ Fin.cons (0 : ℝ) (0 : Fin 3 → ℝ) = 0 := by
      convert Matrix.mulVec_zero M; ext i; cases i using Fin.cases with
      | zero => rfl
      | succ j => rfl
    rw [zero_add, hz, zero_add] at h0; rw [h0]
  have hH0 : 0 < MvPolynomial.eval (Fin.cons (0 : ℝ) (0 : Fin 3 → ℝ)) H := by
    rw [eval_affinePullback, hcol0]; simpa using ha
  have hH1 : MvPolynomial.eval (Fin.cons (1 : ℝ) (0 : Fin 3 → ℝ)) H < 0 := by
    rw [eval_affinePullback, hcol0]; simpa using hb
  let P : Polynomial (MvPolynomial (Fin 3) ℝ) := MvPolynomial.finSuccEquiv ℝ 3 H
  have hP_irr : Irreducible P :=
    (MulEquiv.irreducible_iff (MvPolynomial.finSuccEquiv ℝ 3).toRingEquiv.toMulEquiv).mpr
      (irreducible_affinePullback hM_det hF_irr)
  have hP_deg : 1 ≤ P.natDegree := by
    by_contra hlt
    have hC := Polynomial.eq_C_of_natDegree_eq_zero (by omega : P.natDegree = 0)
    have he0 : Polynomial.eval (0 : ℝ) (P.map (MvPolynomial.eval (0 : Fin 3 → ℝ))) =
        Polynomial.eval (1 : ℝ) (P.map (MvPolynomial.eval (0 : Fin 3 → ℝ))) := by
      rw [hC, Polynomial.map_C, Polynomial.eval_C, Polynomial.eval_C]
    rw [mvPoly_eval_finSucc, mvPoly_eval_finSucc] at he0; linarith
  obtain ⟨A, B, D, hD_ne, hbez⟩ := exists_bezout_derivative_of_irreducible P hP_irr hP_deg
  have hcont_H : Continuous (fun x : Space => MvPolynomial.eval x H) := (differentiable_eval_mvPoly H).continuous
  have hcons (c : ℝ) : Continuous (fun y : Fin 3 → ℝ => (Fin.cons c y : Space)) :=
    continuous_pi fun i => by
      cases i using Fin.cases with
      | zero => simpa using continuous_const
      | succ j => simpa using continuous_apply j
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp
    ((isOpen_lt continuous_const (hcont_H.comp (hcons 0))).inter
      (isOpen_lt (hcont_H.comp (hcons 1)) continuous_const)) (0 : Fin 3 → ℝ) ⟨hH0, hH1⟩
  obtain ⟨y, hy_box, hyD⟩ : ∃ y : Fin 3 → ℝ, (∀ i, |y i - 0| < r) ∧ MvPolynomial.eval y D ≠ 0 := by
    by_contra! hall; exact hD_ne (mvPoly_eq_zero_of_box D 0 r hr hall)
  obtain ⟨hy0, hy1⟩ := hball (by rw [Metric.mem_ball, dist_pi_lt_iff hr]; intro i; simpa [Real.dist_eq] using hy_box i)
  let q : Polynomial ℝ := P.map (MvPolynomial.eval y)
  have hq_eval (t : ℝ) : q.eval t = MvPolynomial.eval (a + M *ᵥ Fin.cons t y) F := by
    rw [show q.eval t = MvPolynomial.eval (Fin.cons t y) H from mvPoly_eval_finSucc H t y, eval_affinePullback]
  obtain ⟨t₀, _, hqt₀'⟩ := intermediate_value_Ioo' (by norm_num : (0 : ℝ) ≤ 1)
    q.continuous.continuousOn ⟨by rwa [mvPoly_eval_finSucc], by rwa [mvPoly_eval_finSucc]⟩
  have hqt₀ : q.eval t₀ = 0 := hqt₀'
  have hqd_ne : q.derivative.eval t₀ ≠ 0 := bezout_deriv_ne_zero hbez hyD hqt₀
  let p : Space := a + M *ᵥ Fin.cons t₀ y
  have hpath (s : ℝ) : a + M *ᵥ Fin.cons (t₀ + s) y = p + s • (b - a) := by
    rw [mulVec_cons_shift hM0 t₀ s y]; dsimp [p]; module
  have hd1 : HasDerivAt (fun s : ℝ => MvPolynomial.eval (p + s • (b - a)) F) (q.derivative.eval t₀) 0 := by
    rw [show (fun s : ℝ => MvPolynomial.eval (p + s • (b - a)) F) = fun s => q.eval (t₀ + s) from
      funext fun s => by rw [hq_eval, hpath]]
    have h1 := (hasDerivAt_poly_line q (t₀ + 0)).comp (0 : ℝ) ((hasDerivAt_id (0 : ℝ)).const_add t₀)
    rw [add_zero, mul_one] at h1; exact h1
  have hd2 : HasDerivAt (fun s : ℝ => MvPolynomial.eval (p + s • (b - a)) F)
      (fderiv ℝ (fun x => MvPolynomial.eval x F) p (b - a)) 0 := by
    have hline : HasDerivAt (fun s : ℝ => p + s • (b - a)) (b - a) 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (b - a)).const_add p
    exact (show HasFDerivAt (fun x => MvPolynomial.eval x F)
      (fderiv ℝ (fun x => MvPolynomial.eval x F) p) (p + (0 : ℝ) • (b - a)) by
        simpa using (differentiable_eval_mvPoly F p).hasFDerivAt).comp_hasDerivAt 0 hline
  have hfderiv_ne : fderiv ℝ (fun x => MvPolynomial.eval x F) p ≠ 0 := fun h0 => by
    rw [h0, zero_apply] at hd2; exact hqd_ne (hd1.unique hd2)
  have hp_ne : p ≠ 0 := fun hp0 => by
    apply hfderiv_ne; rw [hp0]; ext v
    have hline : HasDerivAt (fun s : ℝ => (0 : Space) + s • v) v 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v).const_add (0 : Space)
    have h1 : HasDerivAt (fun s : ℝ => MvPolynomial.eval ((0 : Space) + s • v) F)
        (fderiv ℝ (fun x => MvPolynomial.eval x F) 0 v) 0 := by
      have hf0 : HasFDerivAt (fun x => MvPolynomial.eval x F)
          (fderiv ℝ (fun x => MvPolynomial.eval x F) 0) ((0 : Space) + (0 : ℝ) • v) := by
        simpa using (differentiable_eval_mvPoly F 0).hasFDerivAt
      exact hf0.comp_hasDerivAt 0 hline
    have h2 : HasDerivAt (fun s : ℝ => MvPolynomial.eval ((0 : Space) + s • v) F) 0 0 := by
      rw [show (fun s : ℝ => MvPolynomial.eval ((0 : Space) + s • v) F) =
        fun s => MvPolynomial.eval v F * s ^ 4 from funext fun s => by
          rw [zero_add, hF_hom.eval_smul]; ring]
      have hd := (hasDerivAt_pow 4 (0 : ℝ)).const_mul (MvPolynomial.eval v F)
      simp only [Nat.cast_ofNat, Nat.add_one_sub_one, zero_pow (by decide : 3 ≠ 0), mul_zero] at hd
      exact hd
    exact h1.unique h2
  exact ⟨p, hp_ne, by rw [← hq_eval, hqt₀], hfderiv_ne⟩

/-- **Generic transversality for irreducible quartics (R57 Prop. O input):**
For every irreducible `F : MvPolynomial (Fin 4) ℝ`, `fun x => MvPolynomial.eval x F`
satisfies `OvaloidPointedCone.HasGenericTransversalLine`. -/
public theorem hasGenericTransversalLine_of_irreducible
    (F : MvPolynomial (Fin 4) ℝ) (hF_irr : Irreducible F) :
    HasGenericTransversalLine (fun x => MvPolynomial.eval x F) := by
  intro U V hU ⟨b₀', hb₀'⟩ hV ⟨c₀', hc₀'⟩
  obtain ⟨b₀, hb₀, hb₀_ne⟩ : ∃ b₀ ∈ U, b₀ ≠ 0 := by
    by_cases h0 : b₀' = 0
    · obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU b₀' hb₀'
      refine ⟨![r / 2, 0, 0, 0], hball ?_, fun hv => by have := congrFun hv 0; simp at this; linarith⟩
      rw [h0, Metric.mem_ball, dist_pi_lt_iff hr]; intro i
      fin_cases i <;> simp [abs_of_pos hr] <;> linarith
    · exact ⟨b₀', hb₀', h0⟩
  obtain ⟨c₀, hc₀, hbc₀_li⟩ : ∃ c₀ ∈ V, LinearIndependent ℝ ![b₀, c₀] := by
    by_cases hli : LinearIndependent ℝ ![b₀, c₀']
    · exact ⟨c₀', hc₀', hli⟩
    · obtain ⟨k, hk⟩ : ∃ k : Fin 4, b₀ k ≠ 0 := by by_contra! h; exact hb₀_ne (funext h)
      let j : Fin 4 := if k = 0 then 1 else 0
      have hjk : j ≠ k := by
        dsimp [j]; split_ifs with h
        · subst h; decide
        · exact Ne.symm h
      obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hV c₀' hc₀'
      let w : Space := c₀' + (r / 2) • Pi.single j (1 : ℝ)
      refine ⟨w, hball (by
        rw [Metric.mem_ball, dist_pi_lt_iff hr]; intro i
        simp only [w, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Real.dist_eq, add_sub_cancel_left]
        by_cases hij : i = j
        · subst hij
          simp only [Pi.single_eq_same, mul_one, abs_div, abs_of_pos hr,
            abs_of_pos (by norm_num : (0 : ℝ) < 2)]
          linarith
        · simp [Pi.single_eq_of_ne hij, hr]), ?_⟩
      rw [LinearIndependent.pair_iff' hb₀_ne] at hli ⊢; push Not at hli
      obtain ⟨α, hα⟩ := hli; intro β hβ
      have h1 := congrFun hβ k; have h2 := congrFun hβ j
      have h1' := congrFun hα k; have h2' := congrFun hα j
      simp only [w, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.single_eq_of_ne hjk.symm,
        Pi.single_eq_same, mul_zero, add_zero, mul_one] at h1 h2
      simp only [Pi.smul_apply, smul_eq_mul] at h1' h2'
      rw [show β = α from mul_right_cancel₀ hk (by linarith)] at h2; linarith
  let u : Space := -c₀ - b₀
  have hu_ne : u ≠ 0 := fun h0 => one_ne_zero (LinearIndependent.pair_iff.mp hbc₀_li 1 1 (by
    ext i; have hi := congrFun h0 i; simp [u] at hi ⊢; linarith)).1
  by_cases hconst : ∀ x : Space, ∀ t : ℝ, MvPolynomial.eval (x + t • u) F = MvPolynomial.eval x F
  · exact ⟨b₀, hb₀, c₀, hc₀, hbc₀_li, fun _ hbpos _ t _ => by
      dsimp only; rw [show arc b₀ (-c₀) t = b₀ + t • u by simp [arc, u]; module, hconst]; exact hbpos⟩
  · push Not at hconst
    obtain ⟨M, hM_det, hM0⟩ := exists_invertible_matrix_with_first_col u hu_ne
    let H : MvPolynomial (Fin 4) ℝ := affinePullback 0 M F
    let P : Polynomial (MvPolynomial (Fin 3) ℝ) := MvPolynomial.finSuccEquiv ℝ 3 H
    have hP_irr : Irreducible P :=
      (MulEquiv.irreducible_iff (MvPolynomial.finSuccEquiv ℝ 3).toRingEquiv.toMulEquiv).mpr
        (irreducible_affinePullback hM_det hF_irr)
    have hP_deg : 1 ≤ P.natDegree := by
      by_contra hlt
      have hC := Polynomial.eq_C_of_natDegree_eq_zero (by omega : P.natDegree = 0)
      obtain ⟨x, t, hxt⟩ := hconst; let z := M⁻¹ *ᵥ x; let y : Fin 3 → ℝ := fun i => z i.succ
      have hcons_z : Fin.cons (z 0) y = z := by ext i; exact Fin.cases rfl (fun _ => rfl) i
      have hz : M *ᵥ z = x := by simp [z, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det)]
      have hz_eq (s : ℝ) : M *ᵥ Fin.cons (z 0 + s) y = x + s • u := by
        rw [mulVec_cons_shift hM0 (z 0) s y, hcons_z, hz]
      have he := congrArg (Polynomial.eval (z 0 + t)) (congrArg (Polynomial.map (MvPolynomial.eval y)) hC)
      have he0 := congrArg (Polynomial.eval (z 0)) (congrArg (Polynomial.map (MvPolynomial.eval y)) hC)
      simp only [Polynomial.map_C, Polynomial.eval_C] at he he0
      rw [mvPoly_eval_finSucc, eval_affinePullback, zero_add, hz_eq t] at he
      rw [mvPoly_eval_finSucc, eval_affinePullback, zero_add, hcons_z, hz] at he0
      exact hxt (he.trans he0.symm)
    obtain ⟨A, B, D, hD_ne, hbez⟩ := exists_bezout_derivative_of_irreducible P hP_irr hP_deg
    have hW_open : IsOpen {b : Space | b ∈ U ∧ -(b + u) ∈ V ∧ LinearIndependent ℝ ![b, -(b + u)]} := by
      have hli_iff (b : Space) : LinearIndependent ℝ ![b, -(b + u)] ↔
          ∃ i j : Fin 4, b i * (-(b + u)) j - b j * (-(b + u)) i ≠ 0 := by
        let v : Space := -(b + u)
        change LinearIndependent ℝ ![b, v] ↔ ∃ i j : Fin 4, b i * v j - b j * v i ≠ 0
        constructor
        · intro hli; by_contra! hdet
          by_cases hb0 : b = 0
          · exact one_ne_zero (LinearIndependent.pair_iff.mp hli 1 0 (by simp [hb0])).1
          · obtain ⟨i₀, hi₀⟩ : ∃ i, b i ≠ 0 := by by_contra! h; exact hb0 (funext h)
            exact (by norm_num : (-1 : ℝ) ≠ 0) (LinearIndependent.pair_iff.mp hli (v i₀ / b i₀) (-1) (by
              ext j; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
              have h := hdet i₀ j; field_simp [hi₀]; linarith)).2
        · rintro ⟨i, j, hne⟩; rw [LinearIndependent.pair_iff]; intro r s hrs
          have hi := congrFun hrs i; have hj := congrFun hrs j
          simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply] at hi hj
          exact ⟨(mul_eq_zero.mp (show (b i * v j - b j * v i) * r = 0 by
              linear_combination v j * hi - v i * hj)).resolve_left hne,
            (mul_eq_zero.mp (show (b i * v j - b j * v i) * s = 0 by
              linear_combination b i * hj - b j * hi)).resolve_left hne⟩
      change IsOpen (U ∩ ((fun b : Space => -(b + u)) ⁻¹' V ∩ {b : Space | LinearIndependent ℝ ![b, -(b + u)]}))
      refine hU.inter ((hV.preimage (by fun_prop : Continuous fun b : Space => -(b + u))).inter ?_)
      simp_rw [hli_iff]
      rw [show {b : Space | ∃ i j : Fin 4, b i * (-(b + u)) j - b j * (-(b + u)) i ≠ 0} =
          ⋃ i : Fin 4, ⋃ j : Fin 4, {b : Space | b i * (-(b + u)) j - b j * (-(b + u)) i ≠ 0} by ext; simp]
      exact isOpen_iUnion fun i => isOpen_iUnion fun j => isOpen_ne_fun (by fun_prop) continuous_const
    let z₀ : Space := M⁻¹ *ᵥ b₀
    have hM_cont : Continuous (fun z : Space => M *ᵥ z) :=
      continuous_pi fun i => by simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four]; fun_prop
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp (hW_open.preimage hM_cont) z₀ (by
      have hMz₀ : M *ᵥ z₀ = b₀ := by
        simp [z₀, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det)]
      have hbu : -(b₀ + u) = c₀ := by simp [u]
      exact ⟨by simpa [hMz₀] using hb₀, by simpa [hMz₀, hbu] using hc₀, by simpa [hMz₀, hbu] using hbc₀_li⟩)
    obtain ⟨y, hy_box, hyD⟩ : ∃ y : Fin 3 → ℝ, (∀ i, |y i - z₀ i.succ| < r) ∧ MvPolynomial.eval y D ≠ 0 := by
      by_contra! hall; exact hD_ne (mvPoly_eq_zero_of_box D (fun i => z₀ i.succ) r hr hall)
    let z : Space := Fin.cons (z₀ 0) y
    obtain ⟨hbU, hcV, hli⟩ := hball (by
      rw [Metric.mem_ball, dist_pi_lt_iff hr]; intro i
      change dist ((Fin.cons (z₀ 0) y : Space) i) (z₀ i) < r
      cases i using Fin.cases with
      | zero => simp [hr]
      | succ j => simpa [Real.dist_eq] using hy_box j)
    let b : Space := M *ᵥ z; let c : Space := -(b + u)
    refine ⟨b, hbU, c, hcV, hli, fun hnn hb_pos hnc_pos t ht => ?_⟩
    apply lt_of_le_of_ne (hnn t ht); intro hzero
    have ht0 : t ≠ 0 := by rintro rfl; simp [arc] at hzero; linarith
    have ht1 : t ≠ 1 := by rintro rfl; simp [arc] at hzero; linarith
    let q : Polynomial ℝ := P.map (MvPolynomial.eval y)
    have harc_eq (s : ℝ) : arc b (-c) s = M *ᵥ Fin.cons (z₀ 0 + s) y := by
      rw [show arc b (-c) s = b + s • u by simp [c, arc]; module, mulVec_cons_shift hM0 (z₀ 0) s y]
    have hq_eq (s : ℝ) : q.eval (z₀ 0 + s) = MvPolynomial.eval (arc b (-c) s) F := by
      rw [mvPoly_eval_finSucc, eval_affinePullback, zero_add, harc_eq]
    have hmin : IsLocalMin (fun s : ℝ => MvPolynomial.eval (arc b (-c) s) F) t := by
      dsimp only at hzero
      filter_upwards [isOpen_Ioo.mem_nhds ⟨lt_of_le_of_ne ht.1 ht0.symm, lt_of_le_of_ne ht.2 ht1⟩] with s hs
      rw [← hzero]; exact hnn s ⟨hs.1.le, hs.2.le⟩
    have hd_q : HasDerivAt (fun s : ℝ => MvPolynomial.eval (arc b (-c) s) F)
        (q.derivative.eval (z₀ 0 + t)) t := by
      rw [show (fun s : ℝ => MvPolynomial.eval (arc b (-c) s) F) = fun s => q.eval (z₀ 0 + s) from
        funext fun s => (hq_eq s).symm]
      have h1 := (hasDerivAt_poly_line q (z₀ 0 + t)).comp t ((hasDerivAt_id t).const_add (z₀ 0))
      rw [mul_one] at h1; exact h1
    exact bezout_deriv_ne_zero hbez hyD (by rw [hq_eq]; exact hzero.symm)
      (by rw [← hd_q.deriv, hmin.deriv_eq_zero])

/-! ### Section 2: Proper-4R Pointed Cone Support Upgrade -/

private theorem arc_nonneg_of_no_proper4R {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ TheoremQ.HasProper4RLine f)
    {a b : Space} (ha : 0 < f a) (hb : 0 < f b) (hab : LinearIndependent ℝ ![a, b]) :
    (∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc a b t)) ∨ (∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc a (-b) t)) := by
  by_contra hn; push Not at hn; obtain ⟨⟨t, ht, hnt⟩, u, hu, hnu⟩ := hn
  have hc (d : Space) : Continuous (fun s : ℝ => f (arc a d s)) := hcont.comp (by unfold arc; fun_prop)
  obtain ⟨r, s, hr, hrs, hs, hfr, hfs⟩ :=
    two_roots_of_negative (hc b) (by simpa [arc] using ha) (by simpa [arc] using hb) ht hnt
  obtain ⟨v, w, hv, hvw, hw, hfv, hfw⟩ :=
    two_roots_of_negative (hc (-b)) (by simpa [arc] using ha) (by simpa [arc, value_neg hf] using hb) hu hnu
  have h12 : -(w / (1 - w)) < -(v / (1 - v)) := by
    have : v / (1 - v) < w / (1 - w) := (div_lt_div_iff₀ (by linarith) (by linarith)).2 (by nlinarith)
    linarith
  have h23 : -(v / (1 - v)) < r / (1 - r) := by
    linarith [div_pos hv (by linarith : 0 < 1 - v), div_pos hr (by linarith : 0 < 1 - r)]
  have h34 : r / (1 - r) < s / (1 - s) := (div_lt_div_iff₀ (by linarith) (by linarith)).2 (by nlinarith)
  apply hno
  refine ⟨a, b, hab, ⟨1, 0, by simpa using ha.ne'⟩, fun _ => 1,
    ![-(w / (1 - w)), -(v / (1 - v)), r / (1 - r), s / (1 - s)],
    fun i j hij => by fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;> linarith, fun i => ?_⟩
  fin_cases i
  · simpa [neg_smul, smul_neg] using chart_root hf hw hfw
  · simpa [neg_smul, smul_neg] using chart_root hf (hvw.trans hw) hfv
  · simpa using chart_root hf (hrs.trans hs) hfr
  · simpa using chart_root hf hs hfs

private theorem positive_eq_union_of_no_proper4R {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ TheoremQ.HasProper4RLine f) {a : Space} (ha : 0 < f a) :
    {b | 0 < f b} = ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
  ext b; constructor
  · intro hb; by_cases hab : LinearIndependent ℝ ![a, b]
    · rcases arc_nonneg_of_no_proper4R hcont hf hno ha hb hab with hp | hn
      · exact Or.inl ((mem_iff_of_independent hab).2 ⟨hb, hp⟩)
      · exact Or.inr ((mem_iff_of_independent (LinearIndependent.pair_neg_right_iff.mpr hab)).2
          ⟨by rw [value_neg hf]; exact hb, hn⟩)
    · rw [LinearIndependent.pair_iff' (positive_ne_zero hf ha)] at hab; push Not at hab
      obtain ⟨d, hd⟩ := hab
      have hd₀ : d ≠ 0 := by rintro rfl; simp at hd; exact positive_ne_zero hf hb hd.symm
      rcases lt_or_gt_of_ne hd₀ with hneg | hpos
      · exact Or.inr (by change -b ∈ ConeCandidate f a; rw [show -b = (-d) • a by rw [← hd, neg_smul]]
                         exact positive_smul_base_mem hf ha (neg_pos.mpr hneg))
      · exact Or.inl (hd ▸ positive_smul_base_mem hf ha hpos)
  · rintro (h | h); · exact h.1
    · change 0 < f b; rw [← value_neg hf b]; exact h.1

private theorem exterior_nonpos_of_no_proper4R {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ TheoremQ.HasProper4RLine f) {a : Space} (ha : 0 < f a)
    {x : Space} (hx : x ∉ ClosedCone f a) (hnx : -x ∉ ClosedCone f a) : f x ≤ 0 := by
  by_contra hn
  have hm : x ∈ ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
    rw [← positive_eq_union_of_no_proper4R hcont hf hno ha]; exact lt_of_not_ge hn
  exact hm.elim (fun h => hx (subset_closure h)) (fun h => hnx (subset_closure h))

private theorem kernel_nonpos_of_no_proper4R {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ TheoremQ.HasProper4RLine f) {a : Space} (ha : 0 < f a)
    {φ : Space →ₗ[ℝ] ℝ} (hφ : StrictlySupports (ClosedCone f a) φ) {x : Space} (hx : φ x = 0) :
    f x ≤ 0 := by
  by_cases hx0 : x = 0
  · subst hx0; rw [value_zero hf]
  · exact exterior_nonpos_of_no_proper4R hcont hf hno ha
      (fun hm => lt_irrefl (0 : ℝ) (hx ▸ hφ x hm hx0))
      (fun hm => lt_irrefl (0 : ℝ) (by have := hφ (-x) hm (neg_ne_zero.mpr hx0); rwa [map_neg, hx, neg_zero] at this))

private theorem exists_supporting_hyperplane_of_no_proper4R {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ TheoremQ.HasProper4RLine f)
    (hplane : NoNonnegativePositiveLine f) (hgeneric : HasGenericTransversalLine f)
    {a : Space} (ha : 0 < f a) :
    ∃ φ : Space →ₗ[ℝ] ℝ, StrictlySupports (ClosedCone f a) φ := by
  have hopen : IsOpen (ConeCandidate f a) := by
    apply isOpen_iff_mem_nhds.mpr; intro b hb
    have hpos : ∀ᶠ c in 𝓝 b, 0 < f c := (isOpen_lt continuous_const hcont).mem_nhds hb.1
    by_cases hab : LinearIndependent ℝ ![a, b]
    · obtain ⟨t, ht, hneg⟩ : ∃ t ∈ Icc (0 : ℝ) 1, f (arc a (-b) t) < 0 := by
        by_contra hn; push Not at hn
        have hz := hplane a b hab (nonneg_plane_of_two_arcs hf (fun t ht => (hb.2 t ht).2) hn) 1 0
        simp at hz; linarith
      have hn := (isOpen_lt (hcont.comp (by unfold arc; fun_prop : Continuous fun c : Space => arc a (-c) t))
        continuous_const).mem_nhds hneg
      filter_upwards [hpos, hn] with c hc hn
      have hu : c ∈ ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
        rw [← positive_eq_union_of_no_proper4R hcont hf hno ha]; exact hc
      exact hu.resolve_right fun h => not_lt_of_ge (h.2 t ht).2 hn
    · rw [LinearIndependent.pair_iff' (positive_ne_zero hf ha)] at hab; push Not at hab
      obtain ⟨d, hd⟩ := hab; have hdpos := scalar_pos_of_mem (hd ▸ hb)
      have harc : ∀ t ∈ Icc (0 : ℝ) 1, 0 < f (arc a b t) := fun t ht => by
        have hp : 0 < 1 - t + t * d := by
          by_cases he : t = 1; · simpa [he] using hdpos
          · have := lt_of_le_of_ne ht.2 he; nlinarith [mul_nonneg ht.1 hdpos.le]
        rw [← hd, show arc a (d • a) t = (1 - t + t * d) • a by simp [arc, smul_smul, add_smul], hf]
        exact mul_pos (pow_pos hp 4) ha
      filter_upwards [hpos, eventually_positive_arc hcont harc] with c hc harc
      exact ⟨hc, fun t ht => ⟨positive_ne_zero hf (harc t ht), (harc t ht).le⟩⟩
  have hopen_anti : IsOpen (Antipodal (ConeCandidate f a)) := hopen.preimage continuous_neg
  have hpos_arc {b c : Space} (hb : b ∈ ConeCandidate f a)
      (hp : ∀ t ∈ Icc (0 : ℝ) 1, 0 < f (arc b c t)) :
      ∀ t ∈ Icc (0 : ℝ) 1, arc b c t ∈ ConeCandidate f a := by
    have hi : IsPreconnected (arc b c '' Icc (0 : ℝ) 1) :=
      isPreconnected_Icc.image _ (by unfold arc; fun_prop)
    have hs : arc b c '' Icc (0 : ℝ) 1 ⊆ ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
      rw [← positive_eq_union_of_no_proper4R hcont hf hno ha]
      rintro _ ⟨u, hu, rfl⟩; exact hp u hu
    have hm : (arc b c '' Icc (0 : ℝ) 1 ∩ ConeCandidate f a).Nonempty :=
      ⟨b, ⟨0, by norm_num, by simp [arc]⟩, hb⟩
    exact fun t ht => hi.subset_left_of_subset_union hopen hopen_anti
      (disjoint_antipodal hf hplane ha) hs hm ⟨t, ht, rfl⟩
  have hnonneg_arc {b c : Space} (hb : b ∈ ConeCandidate f a) (hc : c ∈ ConeCandidate f a) :
      ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc b c t) := fun t ht => by
    by_contra hn
    obtain ⟨U, V, hU, hV, hbU, hcV, hUV⟩ := isOpen_prod_iff.mp ((hopen.prod hopen).inter
      (isOpen_lt (hcont.comp (by unfold arc; fun_prop : Continuous fun p : Space × Space => arc p.1 p.2 t))
        continuous_const)) b c ⟨⟨hb, hc⟩, lt_of_not_ge hn⟩
    obtain ⟨d, hd, e, he, hde, hg⟩ := hgeneric U V hU ⟨b, hbU⟩ hV ⟨c, hcV⟩
    have hpair := hUV (show (d, e) ∈ U ×ˢ V from ⟨hd, he⟩)
    have hp : ∀ u ∈ Icc (0 : ℝ) 1, 0 ≤ f (arc d (-e) u) :=
      (arc_nonneg_of_no_proper4R hcont hf hno hpair.1.1.1 hpair.1.2.1 hde).resolve_left fun h =>
        not_lt_of_ge (h t ht) hpair.2
    have hne : -e ∈ ConeCandidate f a := by
      simpa [arc] using hpos_arc hpair.1.1 (hg hp hpair.1.1.1 (by rw [value_neg hf]; exact hpair.1.2.1)) 1 (by norm_num)
    exact Set.disjoint_left.mp (disjoint_antipodal hf hplane ha) hpair.1.2 hne
  have hconv : Convex ℝ (ClosedCone f a) := fun x hx y hy s t hs ht hst => by
    have harc_cl (b : Space) (hb : b ∈ ConeCandidate f a) (c : Space) (hc : c ∈ ConeCandidate f a) :
        arc b c t ∈ ClosedCone f a := by
      apply mem_closure_iff.mpr; intro O hO hxO
      obtain ⟨U, V, hU, hV, hbU, hcV, hUV⟩ := isOpen_prod_iff.mp
        ((hopen.prod hopen).inter (hO.preimage (by unfold arc; fun_prop : Continuous fun p : Space × Space => arc p.1 p.2 t)))
        b c ⟨⟨hb, hc⟩, hxO⟩
      obtain ⟨d, hd, e, he, _, hg⟩ := hgeneric U (Antipodal V) hU ⟨b, hbU⟩
        (hV.preimage continuous_neg) ⟨-c, by simpa [Antipodal] using hcV⟩
      have hpair := hUV (show (d, -e) ∈ U ×ˢ V from ⟨hd, he⟩)
      exact ⟨arc d (-e) t, hpair.2, hpos_arc hpair.1.1
        (hg (hnonneg_arc hpair.1.1 hpair.1.2) hpair.1.1.1 hpair.1.2.1) t ⟨ht, by linarith⟩⟩
    simpa only [arc, show 1 - t = s by linarith, ClosedCone, closure_closure] using
      map_mem_closure₂ (by unfold arc; fun_prop : Continuous fun p : Space × Space => arc p.1 p.2 t) hx hy harc_cl
  have hpoint : ∀ x ∈ ClosedCone f a, -x ∈ ClosedCone f a → x = 0 := fun x hx hnx => by
    by_contra hzero
    have hpos_mem {y : Space} (hy : y ∈ ClosedCone f a) (hp : 0 < f y) : y ∈ ConeCandidate f a := by
      have hu : y ∈ ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
        rw [← positive_eq_union_of_no_proper4R hcont hf hno ha]; exact hp
      exact hu.resolve_right fun hn =>
        Set.disjoint_left.mp ((disjoint_antipodal hf hplane ha).closure_left hopen_anti) hy hn
    have hab : LinearIndependent ℝ ![a, x] := by
      by_contra hn; rw [LinearIndependent.pair_iff' (positive_ne_zero hf ha)] at hn; push Not at hn
      obtain ⟨d, hd⟩ := hn
      have hd0 : d ≠ 0 := by rintro rfl; simp at hd; exact hzero hd.symm
      have hp : 0 < f x := by rw [← hd, hf]; exact mul_pos ((show Even 4 from ⟨2, rfl⟩).pow_pos hd0) ha
      exact Set.disjoint_left.mp (disjoint_antipodal hf hplane ha) (hpos_mem hx hp)
        (hpos_mem hnx (by rw [value_neg hf]; exact hp))
    have hhalf (s t : ℝ) (hs : 0 ≤ s) : 0 ≤ f (s • a + t • x) := by
      have haK := nonnegative_smul_mem_closedCone hf ha (subset_closure (base_mem hf ha)) hs
      have htK : t • x ∈ ClosedCone f a := if ht : 0 ≤ t then nonnegative_smul_mem_closedCone hf ha hx ht
        else by simpa using nonnegative_smul_mem_closedCone hf ha hnx (neg_nonneg.mpr (le_of_not_ge ht))
      exact closedCone_nonneg hcont (add_mem_closedCone hf ha hconv haK htK)
    have hfull (s t : ℝ) : 0 ≤ f (s • a + t • x) := if hs : 0 ≤ s then hhalf s t hs
      else by simpa only [neg_smul, ← neg_add, value_neg hf] using hhalf (-s) (-t) (neg_nonneg.mpr (le_of_not_ge hs))
    have hz := hplane a x hab hfull 1 0; simp at hz; linarith
  exact exists_supporting_hyperplane (ClosedCone f a) (closedCone_isClosed f a)
    (zero_mem_closedCone hf ha) (fun _ hx _ hy => add_mem_closedCone hf ha hconv hx hy)
    (fun c hc _ hx => nonnegative_smul_mem_closedCone hf ha hx hc) hpoint

/-! ### Section 3: Quartic Second Fundamental Form & Elliptic-Point Extraction (R57 §§3.1–3.4) -/

/-- Exact degree-4 Taylor polynomial `F(z + t • v)` along line `z + t • v`. -/
def quarticLinePoly (F : MvPolynomial (Fin 4) ℝ) (z v : Space) : Polynomial ℝ :=
  MvPolynomial.aeval (fun i => Polynomial.C (z i) + Polynomial.C (v i) * Polynomial.X) F

/-- The `k`-th Taylor coefficient of `F` at `z` in direction `v`. -/
def quarticTaylorCoeff (F : MvPolynomial (Fin 4) ℝ) (z : Space) (k : ℕ) (v : Space) : ℝ :=
  (quarticLinePoly F z v).coeff k

private theorem quarticLinePoly_eval (F : MvPolynomial (Fin 4) ℝ) (z v : Space) (t : ℝ) :
    (quarticLinePoly F z v).eval t = MvPolynomial.eval (z + t • v) F := by
  unfold quarticLinePoly
  induction F using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq => rw [map_add, Polynomial.eval_add, map_add, hp, hq]
  | mul_X p i hp =>
    rw [map_mul, Polynomial.eval_mul, map_mul, hp]; congr 1
    simp only [MvPolynomial.aeval_X, MvPolynomial.eval_X, Polynomial.eval_add, Polynomial.eval_mul,
      Polynomial.eval_C, Polynomial.eval_X, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

private theorem quarticLinePoly_natDegree_le {F : MvPolynomial (Fin 4) ℝ} {n : ℕ}
    (hF : F.IsHomogeneous n) (z v : Space) : (quarticLinePoly F z v).natDegree ≤ n := by
  unfold quarticLinePoly; rw [MvPolynomial.as_sum F, map_sum]
  refine Polynomial.natDegree_sum_le_of_forall_le _ _ fun d hd => ?_
  have hdeg : ∑ i ∈ d.support, d i = n := by
    have := hF (MvPolynomial.mem_support_iff.mp hd); simpa [Finsupp.weight_apply, Finsupp.sum] using this
  have hmon : MvPolynomial.aeval (fun i => Polynomial.C (z i) + Polynomial.C (v i) * Polynomial.X)
      (MvPolynomial.monomial d (F.coeff d)) =
      Polynomial.C (F.coeff d) * ∏ i ∈ d.support, (Polynomial.C (z i) + Polynomial.C (v i) * Polynomial.X) ^ d i := by
    rw [MvPolynomial.monomial_eq, Finsupp.prod, map_mul, map_prod, MvPolynomial.aeval_C]
    congr 1; exact Finset.prod_congr rfl fun i _ => by rw [map_pow, MvPolynomial.aeval_X]
  rw [hmon]
  refine (Polynomial.natDegree_C_mul_le _ _).trans ((Polynomial.natDegree_prod_le _ _).trans ?_)
  rw [← hdeg]; refine Finset.sum_le_sum fun i _ => ?_
  have h1 : (Polynomial.C (z i) + Polynomial.C (v i) * Polynomial.X).natDegree ≤ 1 :=
    (Polynomial.natDegree_add_le _ _).trans
      (max_le (by simp) ((Polynomial.natDegree_C_mul_le _ _).trans Polynomial.natDegree_X_le))
  exact Polynomial.natDegree_pow_le.trans (by nlinarith)

private theorem quarticTaylor_eval_line (F : MvPolynomial (Fin 4) ℝ)
    (hF : F.IsHomogeneous 4) (z v : Space) (t : ℝ) :
    MvPolynomial.eval (z + t • v) F =
      MvPolynomial.eval z F + t * fderiv ℝ (fun x => MvPolynomial.eval x F) z v +
      t ^ 2 * quarticTaylorCoeff F z 2 v + t ^ 3 * quarticTaylorCoeff F z 3 v +
      t ^ 4 * MvPolynomial.eval v F := by
  have hsum (s : ℝ) : MvPolynomial.eval (z + s • v) F =
      quarticTaylorCoeff F z 0 v + s * quarticTaylorCoeff F z 1 v +
      s ^ 2 * quarticTaylorCoeff F z 2 v + s ^ 3 * quarticTaylorCoeff F z 3 v +
      s ^ 4 * quarticTaylorCoeff F z 4 v := by
    rw [← quarticLinePoly_eval, Polynomial.eval_eq_sum_range' (n := 5)
      (Nat.lt_succ_of_le (quarticLinePoly_natDegree_le hF z v))]
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
      pow_zero, mul_one, pow_one, quarticTaylorCoeff]; ring
  have hc0 : quarticTaylorCoeff F z 0 v = MvPolynomial.eval z F := by simpa using (hsum 0).symm
  have hc1 : quarticTaylorCoeff F z 1 v = fderiv ℝ (fun x => MvPolynomial.eval x F) z v := by
    have hd1 : HasDerivAt (fun s : ℝ => MvPolynomial.eval (z + s • v) F)
        ((quarticLinePoly F z v).derivative.eval 0) 0 := by
      rw [show (fun s : ℝ => MvPolynomial.eval (z + s • v) F) = fun s => (quarticLinePoly F z v).eval s from
        funext fun s => (quarticLinePoly_eval F z v s).symm]
      exact hasDerivAt_poly_line (quarticLinePoly F z v) 0
    have hd2 : HasDerivAt (fun s : ℝ => MvPolynomial.eval (z + s • v) F)
        (fderiv ℝ (fun x => MvPolynomial.eval x F) z v) 0 := by
      have hline : HasDerivAt (fun s : ℝ => z + s • v) v 0 := by
        simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v).const_add z
      exact (show HasFDerivAt (fun x => MvPolynomial.eval x F)
        (fderiv ℝ (fun x => MvPolynomial.eval x F) z) (z + (0 : ℝ) • v) by
          simpa using (differentiable_eval_mvPoly F z).hasFDerivAt).comp_hasDerivAt 0 hline
    have hcoeff : (quarticLinePoly F z v).derivative.eval 0 = quarticTaylorCoeff F z 1 v := by
      rw [← Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_derivative]; simp [quarticTaylorCoeff]
    rw [← hcoeff]; exact hd1.unique hd2
  have hc4 : quarticTaylorCoeff F z 4 v = MvPolynomial.eval v F := by
    have h1 : Tendsto (fun s : ℝ => MvPolynomial.eval (z + s • v) F / s ^ 4) atTop
        (𝓝 (quarticTaylorCoeff F z 4 v)) := by
      refine Tendsto.congr' (by
        filter_upwards [eventually_gt_atTop (0 : ℝ)] with s hs
        rw [hsum s]; field_simp [hs.ne'] : ∀ᶠ s in atTop,
          quarticTaylorCoeff F z 0 v * (s⁻¹) ^ 4 + quarticTaylorCoeff F z 1 v * (s⁻¹) ^ 3 +
          quarticTaylorCoeff F z 2 v * (s⁻¹) ^ 2 + quarticTaylorCoeff F z 3 v * s⁻¹ +
          quarticTaylorCoeff F z 4 v = MvPolynomial.eval (z + s • v) F / s ^ 4) ?_
      have h0 : Tendsto (fun s : ℝ => s⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero
      simpa using ((((tendsto_const_nhds.mul (h0.pow 4)).add (tendsto_const_nhds.mul (h0.pow 3))).add
        (tendsto_const_nhds.mul (h0.pow 2))).add (tendsto_const_nhds.mul h0)).add tendsto_const_nhds
    have h2 : Tendsto (fun s : ℝ => MvPolynomial.eval (z + s • v) F / s ^ 4) atTop
        (𝓝 (MvPolynomial.eval v F)) := by
      refine Tendsto.congr' (by
        filter_upwards [eventually_gt_atTop (0 : ℝ)] with s hs
        rw [show z + s • v = s • (s⁻¹ • z + v) by rw [smul_add, smul_smul, mul_inv_cancel₀ hs.ne', one_smul],
          hF.eval_smul, mul_div_cancel_left₀ _ (pow_ne_zero 4 hs.ne')] : ∀ᶠ s in atTop,
          MvPolynomial.eval (s⁻¹ • z + v) F = MvPolynomial.eval (z + s • v) F / s ^ 4) ?_
      have hc : Continuous (fun s : ℝ => MvPolynomial.eval (s • z + v) F) :=
        (differentiable_eval_mvPoly F).continuous.comp ((continuous_id.smul continuous_const).add continuous_const)
      have hcomp := (hc.continuousAt (x := (0 : ℝ))).tendsto.comp tendsto_inv_atTop_zero
      simp only [zero_smul, zero_add] at hcomp
      exact hcomp
    exact tendsto_nhds_unique h1 h2
  rw [hsum t, hc0, hc1, hc4]

private theorem quarticTaylor_quad_form (F : MvPolynomial (Fin 4) ℝ) (z e₁ e₂ : Space) :
    (∀ v, quarticTaylorCoeff F z 0 v = MvPolynomial.eval z F) ∧
    (∀ x₁ x₂ : ℝ, quarticTaylorCoeff F z 1 (x₁ • e₁ + x₂ • e₂) =
      x₁ * quarticTaylorCoeff F z 1 e₁ + x₂ * quarticTaylorCoeff F z 1 e₂) ∧
    (∀ x₁ x₂ : ℝ, quarticTaylorCoeff F z 2 (x₁ • e₁ + x₂ • e₂) =
      x₁ ^ 2 * quarticTaylorCoeff F z 2 e₁ +
      x₁ * x₂ * (quarticTaylorCoeff F z 2 (e₁ + e₂) -
        quarticTaylorCoeff F z 2 e₁ - quarticTaylorCoeff F z 2 e₂) +
      x₂ ^ 2 * quarticTaylorCoeff F z 2 e₂) := by
  have hmul_c (p : MvPolynomial (Fin 4) ℝ) (i : Fin 4) (v : Space) :
      quarticTaylorCoeff (p * MvPolynomial.X i) z 0 v = quarticTaylorCoeff p z 0 v * z i ∧
      quarticTaylorCoeff (p * MvPolynomial.X i) z 1 v =
        quarticTaylorCoeff p z 0 v * v i + quarticTaylorCoeff p z 1 v * z i ∧
      quarticTaylorCoeff (p * MvPolynomial.X i) z 2 v =
        quarticTaylorCoeff p z 1 v * v i + quarticTaylorCoeff p z 2 v * z i := by
    have hP : quarticLinePoly (p * MvPolynomial.X i) z v =
        quarticLinePoly p z v * Polynomial.C (z i) + quarticLinePoly p z v * Polynomial.C (v i) * Polynomial.X := by
      simp only [quarticLinePoly, map_mul, MvPolynomial.aeval_X]; ring
    refine ⟨?_, ?_, ?_⟩
    · simp [quarticTaylorCoeff, hP]
    · simp [quarticTaylorCoeff, hP, Polynomial.coeff_mul_C, Polynomial.coeff_mul_X]; ring
    · simp [quarticTaylorCoeff, hP, Polynomial.coeff_mul_C, Polynomial.coeff_mul_X]; ring
  induction F using MvPolynomial.induction_on with
  | C r =>
    refine ⟨fun v => by simp [quarticTaylorCoeff, quarticLinePoly],
      fun _ _ => by simp [quarticTaylorCoeff, quarticLinePoly],
      fun _ _ => by simp [quarticTaylorCoeff, quarticLinePoly]⟩
  | add p q hp hq =>
    have hadd (k : ℕ) (v : Space) : quarticTaylorCoeff (p + q) z k v =
        quarticTaylorCoeff p z k v + quarticTaylorCoeff q z k v := by
      simp [quarticTaylorCoeff, quarticLinePoly]
    refine ⟨fun v => by simp [hadd, hp.1, hq.1],
      fun x₁ x₂ => by simp only [hadd, hp.2.1, hq.2.1]; ring,
      fun x₁ x₂ => by simp only [hadd, hp.2.2, hq.2.2]; ring⟩
  | mul_X p i hp =>
    have hlin1 : quarticTaylorCoeff p z 1 (e₁ + e₂) =
        quarticTaylorCoeff p z 1 e₁ + quarticTaylorCoeff p z 1 e₂ := by
      have h1 := hp.2.1 1 1; simpa using h1
    refine ⟨fun v => by rw [(hmul_c p i v).1, hp.1]; simp, fun x₁ x₂ => ?_, fun x₁ x₂ => ?_⟩
    · rw [(hmul_c p i _).2.1, (hmul_c p i e₁).2.1, (hmul_c p i e₂).2.1, hp.1, hp.1, hp.1, hp.2.1]
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
    · rw [(hmul_c p i _).2.2, (hmul_c p i (e₁ + e₂)).2.2, (hmul_c p i e₁).2.2, (hmul_c p i e₂).2.2,
        hp.2.1, hp.2.2, hlin1]
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

private theorem quarticTaylor_tangent_quad {F : MvPolynomial (Fin 4) ℝ}
    (hF : F.IsHomogeneous 4) {z : Space} (hz : MvPolynomial.eval z F = 0) :
    fderiv ℝ (fun x => MvPolynomial.eval x F) z z = 0 ∧
    (∀ w : Space, fderiv ℝ (fun x => MvPolynomial.eval x F) z w = 0 →
      ∀ a b : ℝ, quarticTaylorCoeff F z 2 (a • z + b • w) = b ^ 2 * quarticTaylorCoeff F z 2 w) := by
  have heuler : fderiv ℝ (fun x => MvPolynomial.eval x F) z z = 0 := by
    have hline : ∀ t : ℝ, MvPolynomial.eval (z + t • z) F = 0 := fun t => by
      rw [show z + t • z = (1 + t) • z by module, hF.eval_smul, hz, mul_zero]
    have h1 : HasDerivAt (fun t : ℝ => MvPolynomial.eval (z + t • z) F)
        (fderiv ℝ (fun x => MvPolynomial.eval x F) z z) 0 := by
      have hl : HasDerivAt (fun t : ℝ => z + t • z) z 0 := by simpa using ((hasDerivAt_id (0 : ℝ)).smul_const z).const_add z
      exact (show HasFDerivAt (fun x => MvPolynomial.eval x F)
        (fderiv ℝ (fun x => MvPolynomial.eval x F) z) (z + (0 : ℝ) • z) by
          simpa using (differentiable_eval_mvPoly F z).hasFDerivAt).comp_hasDerivAt 0 hl
    exact h1.unique (by simp_rw [hline]; exact hasDerivAt_const 0 0)
  refine ⟨heuler, fun w hw a b => ?_⟩
  have hlim1 : Tendsto (fun t : ℝ => MvPolynomial.eval (z + t • (a • z + b • w)) F / t ^ 2)
      (𝓝[≠] (0 : ℝ)) (𝓝 (quarticTaylorCoeff F z 2 (a • z + b • w))) := by
    refine Tendsto.congr' (by
      filter_upwards [self_mem_nhdsWithin] with t ht
      have ht0 : t ≠ 0 := ht
      rw [quarticTaylor_eval_line F hF z (a • z + b • w) t, hz, map_add, map_smul, map_smul, heuler, hw]
      field_simp [ht0]; ring : ∀ᶠ t in 𝓝[≠] (0 : ℝ),
        quarticTaylorCoeff F z 2 (a • z + b • w) + t * quarticTaylorCoeff F z 3 (a • z + b • w) +
        t ^ 2 * MvPolynomial.eval (a • z + b • w) F = MvPolynomial.eval (z + t • (a • z + b • w)) F / t ^ 2) ?_
    have hc : Continuous (fun t : ℝ => quarticTaylorCoeff F z 2 (a • z + b • w) +
        t * quarticTaylorCoeff F z 3 (a • z + b • w) + t ^ 2 * MvPolynomial.eval (a • z + b • w) F) := by fun_prop
    simpa using (hc.continuousAt (x := (0 : ℝ))).tendsto.mono_left nhdsWithin_le_nhds
  have hlim2 : Tendsto (fun t : ℝ => MvPolynomial.eval (z + t • (a • z + b • w)) F / t ^ 2)
      (𝓝[≠] (0 : ℝ)) (𝓝 (b ^ 2 * quarticTaylorCoeff F z 2 w)) := by
    have hnz : ∀ᶠ t : ℝ in 𝓝[≠] (0 : ℝ), 1 + t * a ≠ 0 :=
      nhdsWithin_le_nhds ((isOpen_ne_fun (by fun_prop : Continuous fun t : ℝ => 1 + t * a)
        continuous_const).mem_nhds (by norm_num : (1 : ℝ) + 0 * a ≠ 0))
    refine Tendsto.congr' (by
      filter_upwards [self_mem_nhdsWithin, hnz] with t ht h1
      have ht0 : t ≠ 0 := ht
      have hsc : z + t • (a • z + b • w) = (1 + t * a) • (z + (t * b / (1 + t * a)) • w) := by
        conv_rhs => rw [smul_add, smul_smul, mul_div_cancel₀ _ h1]
        module
      rw [hsc, hF.eval_smul, quarticTaylor_eval_line F hF z w, hz, hw]
      field_simp [ht0, h1]; ring : ∀ᶠ t in 𝓝[≠] (0 : ℝ),
        (1 + t * a) ^ 2 * b ^ 2 * quarticTaylorCoeff F z 2 w +
        (1 + t * a) * t * b ^ 3 * quarticTaylorCoeff F z 3 w + t ^ 2 * b ^ 4 * MvPolynomial.eval w F =
        MvPolynomial.eval (z + t • (a • z + b • w)) F / t ^ 2) ?_
    have hc : Continuous (fun t : ℝ => (1 + t * a) ^ 2 * b ^ 2 * quarticTaylorCoeff F z 2 w +
        (1 + t * a) * t * b ^ 3 * quarticTaylorCoeff F z 3 w + t ^ 2 * b ^ 4 * MvPolynomial.eval w F) := by fun_prop
    simpa using (hc.continuousAt (x := (0 : ℝ))).tendsto.mono_left nhdsWithin_le_nhds
  exact tendsto_nhds_unique hlim1 hlim2

/-- The second-fundamental-form discriminant `Q_z(e₁) Q_z(e₂) - B_z(e₁, e₂)²` at a zero `z`
of `F` on two tangent complement vectors `e₁, e₂ ∈ ker L_z`. -/
def secondFundFormDisc (F : MvPolynomial (Fin 4) ℝ) (z e₁ e₂ : Space) : ℝ :=
  let q1 := quarticTaylorCoeff F z 2 e₁
  let q2 := quarticTaylorCoeff F z 2 e₂
  let b12 := (quarticTaylorCoeff F z 2 (e₁ + e₂) - q1 - q2) / 2
  q1 * q2 - b12 ^ 2

/-- **Positive second-fundamental-form discriminant ⇒ `IsEllipticPoint` (R57 §3.1):**
At a smooth real zero `z` of a homogeneous quartic `F`, if `secondFundFormDisc F z e₁ e₂ > 0`
for `e₁, e₂ ∈ ker L_z` spanning `ker L_z / ℝ z`, then `z` is an elliptic point for either
`eval · F` or `-eval · F`. -/
public theorem isEllipticPoint_of_secondFundFormDisc_pos
    (F : MvPolynomial (Fin 4) ℝ) (hF : F.IsHomogeneous 4)
    {z e₁ e₂ : Space} (hz : MvPolynomial.eval z F = 0)
    (hL : fderiv ℝ (fun x => MvPolynomial.eval x F) z ≠ 0)
    (he₁ : fderiv ℝ (fun x => MvPolynomial.eval x F) z e₁ = 0)
    (he₂ : fderiv ℝ (fun x => MvPolynomial.eval x F) z e₂ = 0)
    (hli : LinearIndependent ℝ ![z, e₁, e₂])
    (hpos : 0 < secondFundFormDisc F z e₁ e₂) :
    TheoremQ.IsEllipticPoint (fun x => MvPolynomial.eval x F) z
        (fderiv ℝ (fun x => MvPolynomial.eval x F) z).toLinearMap ∨
      TheoremQ.IsEllipticPoint (fun x => -MvPolynomial.eval x F) z
        (-(fderiv ℝ (fun x => MvPolynomial.eval x F) z).toLinearMap) := by
  let L := (fderiv ℝ (fun x => MvPolynomial.eval x F) z).toLinearMap
  obtain ⟨hLz, hrad⟩ := quarticTaylor_tangent_quad hF hz
  have hker_span : Submodule.span ℝ (Set.range (![z, e₁, e₂] : Fin 3 → Space)) = LinearMap.ker L := by
    apply Submodule.eq_of_le_of_finrank_eq
    · refine Submodule.span_le.mpr ?_; rintro _ ⟨i, rfl⟩
      fin_cases i; exact hLz; exact he₁; exact he₂
    · rw [finrank_span_eq_card hli]
      have hrn := LinearMap.finrank_range_add_finrank_ker L
      have hrg : Module.finrank ℝ (LinearMap.range L) = 1 := by
        obtain ⟨v, hv⟩ : ∃ v, L v ≠ 0 := by by_contra! h; exact hL (ContinuousLinearMap.ext h)
        have hle : Module.finrank ℝ (LinearMap.range L) ≤ 1 := by
          simpa [Module.finrank_self] using Submodule.finrank_le (LinearMap.range L)
        have hpos_r : 0 < Module.finrank ℝ (LinearMap.range L) :=
          Module.finrank_pos_iff_exists_ne_zero.mpr ⟨⟨L v, v, rfl⟩, fun h => hv (congrArg Subtype.val h)⟩
        omega
      change Module.finrank ℝ (LinearMap.range L) + Module.finrank ℝ (LinearMap.ker L) =
        Module.finrank ℝ (Fin 4 → ℝ) at hrn
      rw [hrg, Module.finrank_fin_fun] at hrn
      rw [Fintype.card_fin]
      exact Nat.add_left_cancel (show 1 + 3 = 1 + Module.finrank ℝ ↥(LinearMap.ker L) from hrn.symm)
  have hq1_ne : quarticTaylorCoeff F z 2 e₁ ≠ 0 := fun h0 => by
    dsimp [secondFundFormDisc] at hpos; rw [h0] at hpos
    nlinarith [sq_nonneg ((quarticTaylorCoeff F z 2 (e₁ + e₂) - 0 - quarticTaylorCoeff F z 2 e₂) / 2)]
  have hsign_Q (w : Space) (hLw : L w = 0) (hzw : LinearIndependent ℝ ![z, w]) :
      0 < quarticTaylorCoeff F z 2 e₁ * quarticTaylorCoeff F z 2 w := by
    have hw_mem : w ∈ Submodule.span ℝ (Set.range (![z, e₁, e₂] : Fin 3 → Space)) := by
      rw [hker_span]; exact hLw
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hw_mem
    have hw_eq : w = c 0 • z + (1 : ℝ) • (c 1 • e₁ + c 2 • e₂) := by rw [← hc]; simp [Fin.sum_univ_three, add_assoc]
    have hne12 : c 1 ≠ 0 ∨ c 2 ≠ 0 := by
      by_contra! h0; rw [h0.1, h0.2, zero_smul, zero_smul, add_zero, smul_zero, add_zero] at hw_eq
      exact (by norm_num : (-1 : ℝ) ≠ 0) (LinearIndependent.pair_iff.mp hzw (c 0) (-1) (by rw [hw_eq]; module)).2
    have hLw' : fderiv ℝ (fun x => MvPolynomial.eval x F) z (c 1 • e₁ + c 2 • e₂) = 0 := by
      simp [map_add, map_smul, he₁, he₂]
    rw [hw_eq, hrad _ hLw' (c 0) 1, one_pow, one_mul, (quarticTaylor_quad_form F z e₁ e₂).2.2 (c 1) (c 2)]
    let q1 := quarticTaylorCoeff F z 2 e₁; let q2 := quarticTaylorCoeff F z 2 e₂
    let b12 := (quarticTaylorCoeff F z 2 (e₁ + e₂) - q1 - q2) / 2
    have hcomp : q1 * (c 1 ^ 2 * q1 + c 1 * c 2 * (quarticTaylorCoeff F z 2 (e₁ + e₂) - q1 - q2) + c 2 ^ 2 * q2) =
        (q1 * c 1 + b12 * c 2) ^ 2 + secondFundFormDisc F z e₁ e₂ * c 2 ^ 2 := by
      unfold secondFundFormDisc; dsimp [q1, q2, b12]; ring
    change 0 < q1 * (c 1 ^ 2 * q1 + c 1 * c 2 * (quarticTaylorCoeff F z 2 (e₁ + e₂) - q1 - q2) + c 2 ^ 2 * q2)
    rw [hcomp]
    rcases hne12 with hc1 | hc2
    · by_cases hc2' : c 2 = 0
      · rw [hc2']; nlinarith [sq_pos_of_ne_zero (mul_ne_zero hq1_ne hc1)]
      · nlinarith [sq_nonneg (q1 * c 1 + b12 * c 2), sq_pos_of_ne_zero hc2']
    · nlinarith [sq_nonneg (q1 * c 1 + b12 * c 2), sq_pos_of_ne_zero hc2]
  rcases lt_or_gt_of_ne hq1_ne with hneg | hpos1
  · left
    refine TheoremQ.isEllipticPoint_of_taylor (quarticTaylorCoeff F z 2) (quarticTaylorCoeff F z 3)
      hLz (fun v t => by rw [quarticTaylor_eval_line F hF z v t, hz, zero_add]; rfl)
      (fun w hLw hzw => by nlinarith [hsign_Q w hLw hzw])
  · right
    refine TheoremQ.isEllipticPoint_of_taylor (fun v => -quarticTaylorCoeff F z 2 v)
      (fun v => -quarticTaylorCoeff F z 3 v) (by simp [hLz])
      (fun v t => by
        rw [quarticTaylor_eval_line F hF z v t, hz, zero_add]
        change -(t * L v + t ^ 2 * quarticTaylorCoeff F z 2 v + t ^ 3 * quarticTaylorCoeff F z 3 v +
          t ^ 4 * MvPolynomial.eval v F) = _
        simp only [LinearMap.neg_apply]; ring)
      (fun w hLw hzw => by have hLw' : L w = 0 := by simpa [L] using hLw
                           nlinarith [hsign_Q w hLw' hzw])

/-- **Classical differential-geometric surface classification (R57 §3.4 Lemma DR & §3.6 D1, D2):**
Isolated cleanly as an explicit predicate on a non-conical irreducible sign-changing quartic `F`:
1. **(Lemma DR):** if `F` has a smooth hyperbolic zero and every `IsHyperbolicAsymptoticPoint`
   has contact ≥ 4 (`c₃ = 0`), contradiction (doubly-ruled surfaces are quadrics);
2. **(D1 + D2):** if every smooth real zero of `F` is parabolic (`secondFundFormDisc = 0`), then
   the developable non-conical irreducible quartic `F` is real-projectively equivalent to
   `TheoremQ.discriminantQuartic`. -/
def HasClassicalSurfaceClassification (F : MvPolynomial (Fin 4) ℝ) : Prop :=
  (∀ (z e₁ e₂ : Space),
    MvPolynomial.eval z F = 0 → fderiv ℝ (fun x => MvPolynomial.eval x F) z ≠ 0 →
    fderiv ℝ (fun x => MvPolynomial.eval x F) z e₁ = 0 →
    fderiv ℝ (fun x => MvPolynomial.eval x F) z e₂ = 0 →
    LinearIndependent ℝ ![z, e₁, e₂] → secondFundFormDisc F z e₁ e₂ < 0 →
    (∀ (z' v₁ v₂ n : Space) (b₁₂ c₃ c₄ : ℝ),
      TheoremQ.IsHyperbolicAsymptoticPoint (fun x => MvPolynomial.eval x F) z' v₁ v₂ n b₁₂ c₃ c₄ →
      c₃ = 0) → False) ∧
  ((∀ (z e₁ e₂ : Space),
    MvPolynomial.eval z F = 0 → fderiv ℝ (fun x => MvPolynomial.eval x F) z ≠ 0 →
    fderiv ℝ (fun x => MvPolynomial.eval x F) z e₁ = 0 →
    fderiv ℝ (fun x => MvPolynomial.eval x F) z e₂ = 0 →
    LinearIndependent ℝ ![z, e₁, e₂] → secondFundFormDisc F z e₁ e₂ = 0) →
    ∃ (c : ℝ) (A : Matrix (Fin 4) (Fin 4) ℝ), c ≠ 0 ∧ A.det ≠ 0 ∧
      ∀ x : Space, MvPolynomial.eval x F = c * TheoremQ.discriminantQuartic (A *ᵥ x))

/-- **Elliptic-point extraction for `IsNonConicalIrredNo4RDet T` (R57 §§3.1–3.4):**
Every non-conical, irreducible, sign-changing, 4R-free determinantal quartic satisfying the
classical surface classification admits a smooth real elliptic point for either `-det` or `det`. -/
public theorem nonConical_irred_no4R_has_elliptic_point
    (T : Tensor3 ℝ 4 4 4) (hnc : IsNonConicalIrredNo4RDet T)
    (hclass : HasClassicalSurfaceClassification (detPoly T)) :
    ∃ (z : Space) (L : Space →ₗ[ℝ] ℝ), L ≠ 0 ∧
      (TheoremQ.IsEllipticPoint (fun x => -(leafMatrix T x).det) z L ∨
       TheoremQ.IsEllipticPoint (fun x => (leafMatrix T x).det) z L) := by
  let F := detPoly T
  have hF_hom : F.IsHomogeneous 4 := detPoly_isHomogeneous T
  have hF_eval (x : Space) : MvPolynomial.eval x F = (leafMatrix T x).det := eval_detPoly T x
  have hno4rF : ¬ TheoremQ.HasProper4RLine (fun x => MvPolynomial.eval x F) := by
    simpa only [hF_eval] using hnc.2.2.2.1
  by_cases hell : ∃ (z e₁ e₂ : Space),
      MvPolynomial.eval z F = 0 ∧ fderiv ℝ (fun x => MvPolynomial.eval x F) z ≠ 0 ∧
      fderiv ℝ (fun x => MvPolynomial.eval x F) z e₁ = 0 ∧
      fderiv ℝ (fun x => MvPolynomial.eval x F) z e₂ = 0 ∧
      LinearIndependent ℝ ![z, e₁, e₂] ∧ 0 < secondFundFormDisc F z e₁ e₂
  · obtain ⟨z, e₁, e₂, hz, hLz, he₁, he₂, hli, hpos⟩ := hell
    have hL_ne : (fderiv ℝ (fun x => MvPolynomial.eval x F) z).toLinearMap ≠ 0 := fun h0 =>
      hLz (ContinuousLinearMap.ext fun x => congrArg (fun f : Space →ₗ[ℝ] ℝ => f x) h0)
    rcases isEllipticPoint_of_secondFundFormDisc_pos F hF_hom hz hLz he₁ he₂ hli hpos with hp | hn
    · exact ⟨z, (fderiv ℝ (fun x => MvPolynomial.eval x F) z).toLinearMap, hL_ne,
        Or.inr (by simpa only [hF_eval] using hp)⟩
    · exact ⟨z, -(fderiv ℝ (fun x => MvPolynomial.eval x F) z).toLinearMap, neg_ne_zero.mpr hL_ne,
        Or.inl (by simpa only [hF_eval] using hn)⟩
  · exfalso; push Not at hell
    by_cases hhyp : ∃ (z e₁ e₂ : Space),
        MvPolynomial.eval z F = 0 ∧ fderiv ℝ (fun x => MvPolynomial.eval x F) z ≠ 0 ∧
        fderiv ℝ (fun x => MvPolynomial.eval x F) z e₁ = 0 ∧
        fderiv ℝ (fun x => MvPolynomial.eval x F) z e₂ = 0 ∧
        LinearIndependent ℝ ![z, e₁, e₂] ∧ secondFundFormDisc F z e₁ e₂ < 0
    · obtain ⟨z, e₁, e₂, hz, hLz, he₁, he₂, hli, hneg⟩ := hhyp
      exact hclass.1 z e₁ e₂ hz hLz he₁ he₂ hli hneg fun _ _ _ _ _ _ _ hhy =>
        TheoremQ.lemmaHy_asymptotic_contact_ge_four_of_no_4R_line hno4rF hhy
    · push Not at hhyp
      obtain ⟨c, A, hc, hA, hdisc⟩ := hclass.2 fun z e₁ e₂ hz hLz he₁ he₂ hli =>
        le_antisymm (hell z e₁ e₂ hz hLz he₁ he₂ hli) (hhyp z e₁ e₂ hz hLz he₁ he₂ hli)
      obtain ⟨u, v, huv, ⟨a₀, b₀, hreg⟩, a, b, hdist, hroots⟩ := TheoremQ.discriminantQuartic_hasProper4RLine
      let u' := A⁻¹ *ᵥ u; let v' := A⁻¹ *ᵥ v
      have hAA : A * A⁻¹ = 1 := Matrix.mul_nonsing_inv A (isUnit_iff_ne_zero.mpr hA)
      have hmap (r s : ℝ) : A *ᵥ (r • u' + s • v') = r • u + s • v := by
        simp only [u', v', Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_mulVec, hAA, Matrix.one_mulVec]
      have huv' : LinearIndependent ℝ ![u', v'] := by
        rw [LinearIndependent.pair_iff] at huv ⊢
        exact fun r s hrs => huv r s (by rw [← hmap, hrs, Matrix.mulVec_zero])
      exact hno4rF ⟨u', v', huv',
        ⟨a₀, b₀, by dsimp only [F]; rw [hdisc, hmap]; exact mul_ne_zero hc hreg⟩,
        a, b, hdist, fun i => by dsimp only [F]; rw [hdisc, hmap, hroots i, mul_zero]⟩

/-! ### Section 4: R63 §7.2 — Blocking Real Double Line ⇒ `HasRankLe T 8 ∨ IsLeafSExteriorDoublePoint T` -/

/-- Any homogeneous degree-4 polynomial in `ℂ[x₀, x₁, x₂, x₃]` depending only on `(x₂, x₃)`
is reducible over `ℂ` (binary quartic factorization). -/
public theorem not_irreducible_complex_binary_quartic (P : MvPolynomial (Fin 4) ℂ)
    (hP_hom : P.IsHomogeneous 4) (hbin : ∀ d ∈ P.support, d 0 = 0 ∧ d 1 = 0) : ¬ Irreducible P := by
  intro hP_irr
  let c : Fin 5 → ℂ := fun k => P.coeff (Finsupp.single 2 k.val + Finsupp.single 3 (4 - k.val))
  have hP_eq : P = ∑ k : Fin 5, MvPolynomial.C (c k) * (MvPolynomial.X (2 : Fin 4)) ^ k.val * (MvPolynomial.X (3 : Fin 4)) ^ (4 - k.val) := by
    have hmon (k : Fin 5) :
        (MvPolynomial.C (c k) * (MvPolynomial.X (2 : Fin 4)) ^ k.val * (MvPolynomial.X (3 : Fin 4)) ^ (4 - k.val) :
          MvPolynomial (Fin 4) ℂ) =
        MvPolynomial.monomial (Finsupp.single 2 k.val + Finsupp.single 3 (4 - k.val)) (c k) := by
      rw [MvPolynomial.C_mul_X_pow_eq_monomial, MvPolynomial.X_pow_eq_monomial,
        MvPolynomial.monomial_mul_monomial, mul_one]
    ext d; rw [MvPolynomial.coeff_sum]
    by_cases hd : d ∈ P.support
    · obtain ⟨h0, h1⟩ := hbin d hd; have hsum := finsupp_sum_four_of_hom hP_hom hd
      let k₀ : Fin 5 := ⟨d 2, by omega⟩
      have hd_eq : d = Finsupp.single 2 k₀.val + Finsupp.single 3 (4 - k₀.val) := by
        ext i; fin_cases i <;> simp [k₀, h0, h1]; omega
      rw [Finset.sum_eq_single k₀]
      · rw [hmon k₀, MvPolynomial.coeff_monomial, ite_eq_left_iff.mpr (fun h => absurd hd_eq.symm h)]
        dsimp only [c]; rw [← hd_eq]
      · intro k _ hkne; rw [hmon k, MvPolynomial.coeff_monomial]
        exact ite_eq_right_iff.mpr fun heq =>
          absurd (Fin.ext (by simpa [k₀] using congrFun (congrArg DFunLike.coe heq) 2)) hkne
      · intro hm; exact absurd (Finset.mem_univ k₀) hm
    · rw [MvPolynomial.notMem_support_iff.mp hd]; symm; refine Finset.sum_eq_zero fun k _ => ?_
      rw [hmon k, MvPolynomial.coeff_monomial]; split_ifs with heq
      · subst heq; exact MvPolynomial.notMem_support_iff.mp hd
      · rfl
  have hnu {Q : MvPolynomial (Fin 4) ℂ} {m : ℕ} (hm : 1 ≤ m) (hQm : Q.IsHomogeneous m) : ¬ IsUnit Q := fun hu => by
    have hQ0 : Q ≠ 0 := hu.ne_zero; obtain ⟨u, rfl⟩ := hu
    have hdeg := (isHomogeneous_of_mul (p := u.val) (q := u.inv) (n := 0)
      (by rw [u.val_inv]; exact MvPolynomial.isHomogeneous_one (Fin 4) ℂ)
      (by rw [u.val_inv]; exact one_ne_zero)).2.2
    have htot := hQm.totalDegree hQ0; omega
  by_cases hc4 : c 4 = 0
  · let Q : MvPolynomial (Fin 4) ℂ :=
      ∑ k : Fin 4, MvPolynomial.C (c k.castSucc) * (MvPolynomial.X 2) ^ k.val * (MvPolynomial.X 3) ^ (3 - k.val)
    have hPQ : P = MvPolynomial.X 3 * Q := by
      rw [hP_eq, Fin.sum_univ_castSucc, Fin.val_last, Nat.sub_self, pow_zero, mul_one,
        show Fin.last 4 = (4 : Fin 5) from rfl, hc4, map_zero, zero_mul, add_zero, Finset.mul_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      have hk : 4 - (k.castSucc : Fin 5).val = (3 - k.val) + 1 := by simp; omega
      rw [hk, pow_succ]; simp; ring
    have hQ_hom : Q.IsHomogeneous 3 := MvPolynomial.IsHomogeneous.sum _ _ 3 fun k _ => by
      have h1 := (MvPolynomial.isHomogeneous_C (Fin 4) (c k.castSucc)).mul ((MvPolynomial.isHomogeneous_X ℂ 2).pow k.val)
      convert h1.mul ((MvPolynomial.isHomogeneous_X ℂ 3).pow (3 - k.val)) using 1; omega
    exact (hP_irr.isUnit_or_isUnit hPQ).elim (hnu (by omega) (MvPolynomial.isHomogeneous_X ℂ 3)) (hnu (by omega) hQ_hom)
  · let q : Polynomial ℂ := ∑ k : Fin 5, Polynomial.C (c k) * Polynomial.X ^ k.val
    have hq_c (k : Fin 5) : q.coeff k.val = c k := by
      dsimp only [q]; rw [← Polynomial.lcoeff_apply, map_sum]
      simp only [Polynomial.lcoeff_apply, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow]
      rw [Finset.sum_eq_single k]
      · simp
      · intro j _ hjk; simp [show k.val ≠ j.val from fun h => hjk (Fin.ext h.symm)]
      · intro hm; exact absurd (Finset.mem_univ k) hm
    have hq_deg : q.natDegree = 4 := by
      have hle : q.natDegree ≤ 4 := Polynomial.natDegree_sum_le_of_forall_le _ _ fun k _ =>
        (Polynomial.natDegree_C_mul_le _ _).trans
          ((Polynomial.natDegree_X_pow_le k.val).trans (Nat.lt_succ_iff.mp k.isLt))
      have hge : 4 ≤ q.natDegree := Polynomial.le_natDegree_of_ne_zero (by rw [← hq_c 4] at hc4; exact hc4)
      omega
    obtain ⟨r, hr⟩ := IsAlgClosed.exists_root q (by
      rw [Polynomial.degree_eq_natDegree (fun h0 => by rw [h0] at hq_deg; simp at hq_deg), hq_deg]; decide)
    obtain ⟨q₁, hq₁⟩ := Polynomial.dvd_iff_isRoot.mpr hr
    have hq₁_deg : q₁.natDegree ≤ 3 := by
      have hne : q₁ ≠ 0 := fun h0 => by rw [h0, mul_zero] at hq₁; rw [hq₁] at hq_deg; simp at hq_deg
      have hd := Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero r) hne
      rw [← hq₁, hq_deg, Polynomial.natDegree_X_sub_C] at hd; omega
    let Q₁ : MvPolynomial (Fin 4) ℂ :=
      ∑ j : Fin 4, MvPolynomial.C (q₁.coeff j.val) * (MvPolynomial.X 2) ^ j.val * (MvPolynomial.X 3) ^ (3 - j.val)
    have hPQ₁ : P = (MvPolynomial.X 2 - MvPolynomial.C r * MvPolynomial.X 3) * Q₁ := by
      have hcoeff_q (k : Fin 5) : c k = (if k.val = 0 then 0 else q₁.coeff (k.val - 1)) - r * q₁.coeff k.val := by
        have h1 := congrArg (fun p : Polynomial ℂ => p.coeff k.val) hq₁
        rw [hq_c k, sub_mul, Polynomial.coeff_sub, Polynomial.coeff_C_mul] at h1
        by_cases hk0 : k.val = 0
        · rw [hk0, Polynomial.coeff_X_mul_zero] at h1; simp [hk0, h1]
        · obtain ⟨m, hm⟩ : ∃ m, k.val = m + 1 := Nat.exists_eq_succ_of_ne_zero hk0
          rw [hm, Polynomial.coeff_X_mul] at h1; simp [hm, h1]
      have hq1_4 : q₁.coeff 4 = 0 := Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
      have hc0 := hcoeff_q 0; have hc1 := hcoeff_q 1; have hc2 := hcoeff_q 2
      have hc3 := hcoeff_q 3; have hc4' := hcoeff_q 4
      simp only [Fin.val_zero, Fin.val_one, Fin.val_two, show (3 : Fin 5).val = 3 from rfl,
        show (4 : Fin 5).val = 4 from rfl, hq1_4, ↓reduceIte, OfNat.ofNat_ne_zero, one_ne_zero,
        Nat.reduceSub, mul_zero, sub_zero, zero_sub] at hc0 hc1 hc2 hc3 hc4'
      rw [hP_eq, Fin.sum_univ_five]
      dsimp only [Q₁]; rw [Fin.sum_univ_four]
      simp only [Fin.val_zero, Fin.val_one, Fin.val_two, show (3 : Fin 5).val = 3 from rfl,
        show (4 : Fin 5).val = 4 from rfl, show (3 : Fin 4).val = 3 from rfl,
        hc0, hc1, hc2, hc3, hc4', map_sub, map_neg, map_mul, pow_zero, pow_one, mul_one]
      ring
    have hL_hom : (MvPolynomial.X 2 - MvPolynomial.C r * MvPolynomial.X 3 : MvPolynomial (Fin 4) ℂ).IsHomogeneous 1 :=
      (MvPolynomial.isHomogeneous_X ℂ 2).sub
        (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) r).mul (MvPolynomial.isHomogeneous_X ℂ 3))
    have hQ₁_hom : Q₁.IsHomogeneous 3 := MvPolynomial.IsHomogeneous.sum _ _ 3 fun j _ => by
      have h1 := (MvPolynomial.isHomogeneous_C (Fin 4) (q₁.coeff j.val)).mul ((MvPolynomial.isHomogeneous_X ℂ 2).pow j.val)
      convert h1.mul ((MvPolynomial.isHomogeneous_X ℂ 3).pow (3 - j.val)) using 1; omega
    exact (hP_irr.isUnit_or_isUnit hPQ₁).elim (hnu (by omega) hL_hom) (hnu (by omega) hQ₁_hom)

private theorem exists_basis_extending_pair (u v : Space) (huv : LinearIndependent ℝ ![u, v]) :
    ∃ w₁ w₂ : Space, (Matrix.of ![u, v, w₁, w₂]).det ≠ 0 := by
  let W2 := Submodule.span ℝ (Set.range (![u, v] : Fin 2 → Space))
  obtain ⟨w₁, hw₁⟩ : ∃ w₁ : Space, w₁ ∉ W2 := by
    by_contra! h
    have := congrArg (fun S : Submodule ℝ Space => Module.finrank ℝ S) (Submodule.eq_top_iff'.mpr h)
    simp [W2, finrank_span_eq_card huv, finrank_top] at this
  have hli3 : LinearIndependent ℝ ![u, v, w₁] := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    have hcomb : c 0 • u + c 1 • v + c 2 • w₁ = 0 := by simpa [Fin.sum_univ_three, add_assoc] using hc
    have hc2 : c 2 = 0 := by
      by_contra h2; apply hw₁
      have heq : w₁ = (-(c 0 / c 2)) • u + (-(c 1 / c 2)) • v := by
        have h' := congrArg (fun x => (c 2)⁻¹ • x) (eq_neg_of_add_eq_zero_right hcomb)
        simp only [smul_smul, inv_mul_cancel₀ h2, one_smul, smul_neg, smul_add] at h'
        rw [h']; ext i; simp [div_eq_inv_mul]; ring
      rw [heq, Submodule.mem_span_range_iff_exists_fun]
      exact ⟨![-(c 0 / c 2), -(c 1 / c 2)], by simp [Fin.sum_univ_two]⟩
    have h01 := LinearIndependent.pair_iff.mp huv (c 0) (c 1) (by simpa [hc2] using hcomb)
    intro i; fin_cases i; exact h01.1; exact h01.2; exact hc2
  let W3 := Submodule.span ℝ (Set.range (![u, v, w₁] : Fin 3 → Space))
  obtain ⟨w₂, hw₂⟩ : ∃ w₂ : Space, w₂ ∉ W3 := by
    by_contra! h
    have := congrArg (fun S : Submodule ℝ Space => Module.finrank ℝ S) (Submodule.eq_top_iff'.mpr h)
    simp [W3, finrank_span_eq_card hli3, finrank_top] at this
  refine ⟨w₁, w₂, fun hdet => ?_⟩
  rw [← Matrix.det_transpose] at hdet
  obtain ⟨c, hc_ne, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
  have hcomb : c 0 • u + c 1 • v + c 2 • w₁ + c 3 • w₂ = 0 := by
    ext i; simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm, add_assoc] using congrFun hker i
  have hc3 : c 3 = 0 := by
    by_contra h3; apply hw₂
    have heq : w₂ = (-(c 0 / c 3)) • u + (-(c 1 / c 3)) • v + (-(c 2 / c 3)) • w₁ := by
      have h' := congrArg (fun x => (c 3)⁻¹ • x) (eq_neg_of_add_eq_zero_right hcomb)
      simp only [smul_smul, inv_mul_cancel₀ h3, one_smul, smul_neg, smul_add] at h'
      rw [h']; ext i; simp [div_eq_inv_mul]; ring
    rw [heq, Submodule.mem_span_range_iff_exists_fun]
    exact ⟨![-(c 0 / c 3), -(c 1 / c 3), -(c 2 / c 3)], by simp [Fin.sum_univ_three, add_assoc]⟩
  have h012 := (Fintype.linearIndependent_iff.mp hli3) ![c 0, c 1, c 2]
    (by simpa [Fin.sum_univ_three, hc3, add_assoc] using hcomb)
  exact hc_ne (funext fun i => by fin_cases i; exact h012 0; exact h012 1; exact h012 2; exact hc3)

private theorem exists_finite_rankLeTwo_cover_of_not_infinite (T : Tensor3 ℝ 4 4 4)
    (hinj : Function.Injective (leafMatrix T)) (hnot : ¬ HasInfiniteProjectiveRankLeTwoLocus T) :
    ∃ R₂ : Finset Space, ∀ x : Space, x ≠ 0 → (leafMatrix T x).rank ≤ 2 →
      ∃ p ∈ R₂, ∃ c : ℝ, x = c • p := by
  classical
  let E := {A : Matrix (Fin 4) (Fin 4) ℝ // A ∈ rankLeTwoSliceLocus T ∧ A ≠ 0}
  let rel : Setoid E :=
    { r := fun A B => ∃ t : ℝ, t ≠ 0 ∧ B.1 = t • A.1
      iseqv :=
        { refl := fun _ => ⟨1, one_ne_zero, by simp⟩
          symm := fun ⟨t, ht, h⟩ => ⟨t⁻¹, inv_ne_zero ht, by rw [h, smul_smul, inv_mul_cancel₀ ht, one_smul]⟩
          trans := fun ⟨t₁, ht₁, h₁⟩ ⟨t₂, ht₂, h₂⟩ => ⟨t₂ * t₁, mul_ne_zero ht₂ ht₁, by rw [h₂, h₁, smul_smul]⟩ } }
  let rep : Quotient rel → Matrix (Fin 4) (Fin 4) ℝ := fun q => (Quotient.out q).1
  have hfin : (Set.range rep).Finite := by
    by_contra hinf
    refine hnot ⟨Set.range rep, hinf, by rintro _ ⟨q, rfl⟩; exact (Quotient.out q).2.1, ?_⟩
    rintro _ ⟨q₁, rfl⟩ _ ⟨q₂, rfl⟩ hne ⟨t, ht⟩
    have ht0 : t ≠ 0 := by rintro rfl; simp at ht; exact (Quotient.out q₂).2.2 ht
    exact hne (congrArg rep (by rw [← Quotient.out_eq q₁, ← Quotient.out_eq q₂]; exact Quotient.sound ⟨t, ht0, ht⟩))
  have hpre (A : Matrix (Fin 4) (Fin 4) ℝ) (hA : A ∈ Set.range rep) : ∃ p : Space, leafMatrix T p = A := by
    obtain ⟨q, rfl⟩ := hA; exact (Submodule.mem_span_range_iff_exists_fun ℝ).mp (Quotient.out q).2.1.1
  let R₂ : Finset Space := hfin.toFinset.attach.image fun A => (hpre A.1 (hfin.mem_toFinset.mp A.2)).choose
  refine ⟨R₂, fun x hx hrk => ?_⟩
  have hAx_ne : leafMatrix T x ≠ 0 := fun h0 => hx (hinj (by simpa [leafMatrix] using h0))
  let q : Quotient rel := Quotient.mk rel ⟨leafMatrix T x, ⟨(Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨x, rfl⟩, hrk⟩, hAx_ne⟩
  obtain ⟨t, _, ht⟩ := Quotient.exact (Quotient.out_eq q)
  let p : Space := (hpre (rep q) ⟨q, rfl⟩).choose
  refine ⟨p, Finset.mem_image.mpr ⟨⟨rep q, hfin.mem_toFinset.mpr ⟨q, rfl⟩⟩, Finset.mem_attach _ _, rfl⟩, t, hinj ?_⟩
  rw [show leafMatrix T (t • p) = t • leafMatrix T p by simp [leafMatrix, Finset.smul_sum, smul_smul],
    (hpre (rep q) ⟨q, rfl⟩).choose_spec]
  exact ht

private theorem avoid_finset_lines_in_R2 (S : Finset (ℝ × ℝ))
    (U : Set (ℝ × ℝ)) (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ p ∈ U, ∀ a ∈ S, a ≠ 0 → a.2 * p.1 - a.1 * p.2 ≠ 0 := by
  classical
  induction S using Finset.induction_on generalizing U with
  | empty => obtain ⟨p, hp⟩ := hne; exact ⟨p, hp, by simp⟩
  | @insert a S _ ih =>
    by_cases ha : a = 0; · subst ha; simpa using ih U hU hne
    have hne' : (U ∩ {p : ℝ × ℝ | a.2 * p.1 - a.1 * p.2 ≠ 0}).Nonempty := by
      obtain ⟨p₀, hp₀⟩ := hne
      by_cases hp : a.2 * p₀.1 - a.1 * p₀.2 ≠ 0; · exact ⟨p₀, hp₀, hp⟩
      · push Not at hp; obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU p₀ hp₀
        have ha_ne : a.1 ≠ 0 ∨ a.2 ≠ 0 := by by_contra! h0; exact ha (Prod.ext h0.1 h0.2)
        rcases ha_ne with ha1 | ha2
        · refine ⟨(p₀.1, p₀.2 + r / 2), hball (by rw [Metric.mem_ball, Prod.dist_eq]; simp [hr, abs_of_pos hr]),
            fun h0 => mul_ne_zero ha1 (half_pos hr).ne' (by linarith)⟩
        · refine ⟨(p₀.1 + r / 2, p₀.2), hball (by rw [Metric.mem_ball, Prod.dist_eq]; simp [hr, abs_of_pos hr]),
            fun h0 => mul_ne_zero ha2 (half_pos hr).ne' (by linarith)⟩
    obtain ⟨p, hp, hav⟩ := ih _ (hU.inter (isOpen_ne_fun (by fun_prop) continuous_const)) hne'
    exact ⟨p, hp.1, fun b hb hb0 => (Finset.mem_insert.mp hb).elim (fun h => h ▸ hp.2) (hav b · hb0)⟩

private theorem avoid_finset_rays_in_dual (S : Finset Space)
    (U : Set (Space →L[ℝ] ℝ)) (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ φ ∈ U, ∀ p ∈ S, p ≠ 0 → φ p ≠ 0 := by
  classical
  induction S using Finset.induction_on generalizing U with
  | empty => obtain ⟨φ, hφ⟩ := hne; exact ⟨φ, hφ, by simp⟩
  | @insert p S _ ih =>
    by_cases hp : p = 0; · subst p; simpa using ih U hU hne
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hp
    let L := ContinuousLinearMap.apply ℝ ℝ p
    have hd : Dense {φ : Space →L[ℝ] ℝ | φ p ≠ 0} :=
      interior_eq_empty_iff_dense_compl.mp <| by_contra fun hn => by
        have htop := L.ker.eq_top_of_nonempty_interior' (Set.nonempty_iff_ne_empty.mpr hn)
        have hm : (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ) ∈ L.ker := by rw [htop]; trivial
        exact hi hm
    obtain ⟨φ, hφ, havoid⟩ := ih (U ∩ {φ | φ p ≠ 0})
      (hU.inter (isOpen_ne_fun L.continuous continuous_const))
      (by simpa only [inter_comm] using hd.inter_open_nonempty U hU hne)
    exact ⟨φ, hφ.1, fun q hq hq0 => (Finset.mem_insert.mp hq).elim (fun h => h ▸ hφ.2) (havoid q · hq0)⟩

/-- **R63 §7.2 (Blocking Real Double Line ⇒ `HasRankLe T 8 ∨ IsLeafSExteriorDoublePoint T`):**
If `T` has complex-irreducible non-conical sign-changing 4R-free determinant (`IsNonConicalIrredNo4RDet T`),
admits a pointed convex ovaloid cone `ClosedCone (-det) a`, a blocking real singular line
`L = span(u, v)`, and a nonempty open set `U_fin` of exterior hyperplanes with finitely many real
projective zeros, then EITHER `HasRankLe T 8` (via infinite projective rank-≤-2 locus) OR
`Div443.IsLeafSExteriorDoublePoint T`. -/
public theorem blocking_double_line_hasRankLe_eight_or_leafS
    (T : Tensor3 ℝ 4 4 4) (hnc : IsNonConicalIrredNo4RDet T)
    {a : Space} (ha : (leafMatrix T a).det < 0)
    (u v : Space) (huv : LinearIndependent ℝ ![u, v])
    (hsing : ∀ s t : ℝ,
      (leafMatrix T (s • u + t • v)).det = 0 ∧
      fderiv ℝ (fun x => (leafMatrix T x).det) (s • u + t • v) = 0)
    (U_fin : Set (Space →L[ℝ] ℝ)) (hU_open : IsOpen U_fin) (hU_ne : U_fin.Nonempty)
    (hU_ext : ∀ φ ∈ U_fin,
      StrictlySupports (ClosedCone (fun x => -(leafMatrix T x).det) a) φ.toLinearMap)
    (hU_fin : ∀ φ ∈ U_fin, ∃ S : Finset Space,
      ∀ x : Space, φ x = 0 → x ≠ 0 → (leafMatrix T x).det = 0 →
        ∃ p ∈ S, ∃ c : ℝ, x = c • p) :
    HasRankLe T 8 ∨ Div443.IsLeafSExteriorDoublePoint T := by
  classical
  by_cases hinf : HasInfiniteProjectiveRankLeTwoLocus T
  · exact Or.inl (rank_le_eight_of_infinite_rankLeTwo_locus_unconditional T hinf)
  right
  obtain ⟨_, hirrC, _, hno4r, hnotcone⟩ := hnc
  let f : Space → ℝ := fun x => -(leafMatrix T x).det
  have hf_cont : Continuous f := (OvaloidCorollaryD.continuous_leafMatrix_det T).neg
  have hf_scale : QuarticScaling f := fun c x => by
    have h := OvaloidCorollaryD.quarticScaling_leafMatrix_det T c x; dsimp only at h; dsimp only [f]; linarith
  have hno4r_f : ¬ TheoremQ.HasProper4RLine f := by
    rwa [show f = fun x => -(leafMatrix T x).det from rfl, TheoremQ.hasProper4RLine_neg_iff]
  have ha_pos : 0 < f a := by dsimp [f]; linarith
  -- 1. Injectivity of `leafMatrix T` and open subset `U_rk3 ⊆ U_fin` avoiding finite rank-≤-2 locus `R₂`
  have hinj : Function.Injective (leafMatrix T) := fun x y hxy => by
    by_contra hne; apply hnotcone; refine ⟨x - y, sub_ne_zero.mpr hne, fun z s => ?_⟩
    have h0 : leafMatrix T (x - y) = 0 := by
      rw [show leafMatrix T (x - y) = leafMatrix T x - leafMatrix T y by
        simp [leafMatrix, sub_smul, Finset.sum_sub_distrib], hxy, sub_self]
    have hadd : leafMatrix T (z + s • (x - y)) = leafMatrix T z + s • leafMatrix T (x - y) := by
      simp [leafMatrix, add_smul, smul_smul, Finset.sum_add_distrib, Finset.smul_sum]
    rw [hadd, h0, smul_zero, add_zero]
  obtain ⟨R₂, hR₂⟩ := exists_finite_rankLeTwo_cover_of_not_infinite T hinj hinf
  let U_rk3 : Set (Space →L[ℝ] ℝ) := U_fin ∩ ⋂ p ∈ R₂.filter (· ≠ 0), {φ : Space →L[ℝ] ℝ | φ p ≠ 0}
  have hUrk3_open : IsOpen U_rk3 := hU_open.inter <|
    (R₂.filter (· ≠ 0)).finite_toSet.isOpen_biInter fun p _ =>
      isOpen_ne_fun (ContinuousLinearMap.apply ℝ ℝ p).continuous continuous_const
  have hUrk3_ne : U_rk3.Nonempty := by
    obtain ⟨φ, hφU, hav⟩ := avoid_finset_rays_in_dual R₂ U_fin hU_open hU_ne
    exact ⟨φ, hφU, Set.mem_iInter₂.mpr fun p hp => hav p (Finset.mem_filter.mp hp).1 (Finset.mem_filter.mp hp).2⟩
  have hUrk3_prop (φ : Space →L[ℝ] ℝ) (hφ : φ ∈ U_rk3) : Div443.HasFiniteRank3Hyperplane T φ := by
    refine ⟨hU_fin φ hφ.1, fun x hxφ hx0 hdet => ?_⟩
    obtain ⟨w, hw0, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
    have hrn := (leafMatrix T x).mulVecLin.finrank_range_add_finrank_ker
    have hkp : 1 ≤ Module.finrank ℝ (LinearMap.ker (leafMatrix T x).mulVecLin) :=
      Module.finrank_pos_iff_exists_ne_zero.mpr ⟨⟨w, hker⟩, fun h => hw0 (congrArg Subtype.val h)⟩
    change (leafMatrix T x).rank + _ = _ at hrn; simp only [Module.finrank_pi, Fintype.card_fin] at hrn
    have hgt2 : ¬ ((leafMatrix T x).rank ≤ 2) := fun hle2 => by
      obtain ⟨p, hpR, c, rfl⟩ := hR₂ x hx0 hle2
      have hφp : φ p ≠ 0 := Set.mem_iInter₂.mp hφ.2 p (Finset.mem_filter.mpr ⟨hpR, fun h0 => hx0 (by simp [h0])⟩)
      rw [map_smul, smul_eq_mul] at hxφ; exact mul_ne_zero (fun h0 => hx0 (by simp [h0])) hφp hxφ
    omega
  -- 2. Basis `![u, v, w₁, w₂]` and normal-order decomposition `G = Gk 0 + ... + Gk 4`
  obtain ⟨w₁, w₂, hB_det'⟩ := exists_basis_extending_pair u v huv
  let B : Matrix (Fin 4) (Fin 4) ℝ := (Matrix.of ![u, v, w₁, w₂])ᵀ
  have hB_det : B.det ≠ 0 := by rw [show B.det = (Matrix.of ![u, v, w₁, w₂]).det from Matrix.det_transpose _]; exact hB_det'
  have hB_mulVec (s t x y : ℝ) : B *ᵥ ![s, t, x, y] = s • u + t • v + x • w₁ + y • w₂ := by
    ext i; simp only [B, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.transpose_apply,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  let G : MvPolynomial (Fin 4) ℝ := affinePullback 0 B (detPoly T)
  have hG_hom : G.IsHomogeneous 4 := linearPullback_isHomogeneous B (detPoly_isHomogeneous T)
  have hG_eval (s t x y : ℝ) : MvPolynomial.eval ![s, t, x, y] G = (leafMatrix T (s • u + t • v + x • w₁ + y • w₂)).det := by
    rw [eval_affinePullback, zero_add, hB_mulVec, eval_detPoly]
  let Gk (k : ℕ) : MvPolynomial (Fin 4) ℝ :=
    ∑ d ∈ G.support.filter (fun d => d 2 + d 3 = k), MvPolynomial.monomial d (G.coeff d)
  have hG_split : G = Gk 0 + Gk 1 + Gk 2 + Gk 3 + Gk 4 := by
    have hdisj (i j : ℕ) (hij : i ≠ j) :
        Disjoint (G.support.filter (fun d => d 2 + d 3 = i)) (G.support.filter (fun d => d 2 + d 3 = j)) :=
      Finset.disjoint_filter.mpr fun _ _ h1 h2 => hij (h1.symm.trans h2)
    have hunion : G.support = ((((G.support.filter (fun d => d 2 + d 3 = 0) ∪
        G.support.filter (fun d => d 2 + d 3 = 1)) ∪ G.support.filter (fun d => d 2 + d 3 = 2)) ∪
        G.support.filter (fun d => d 2 + d 3 = 3)) ∪ G.support.filter (fun d => d 2 + d 3 = 4)) := by
      ext d; simp only [Finset.mem_union, Finset.mem_filter]; constructor
      · intro hd
        have hsum := finsupp_sum_four_of_hom hG_hom hd
        have hc : d 2 + d 3 = 0 ∨ d 2 + d 3 = 1 ∨ d 2 + d 3 = 2 ∨ d 2 + d 3 = 3 ∨ d 2 + d 3 = 4 := by omega
        rcases hc with h | h | h | h | h <;> simp [hd, h]
      · rintro ((((h | h) | h) | h) | h) <;> exact h.1
    conv_lhs => rw [MvPolynomial.as_sum G, hunion]
    simp only [Gk, Finset.sum_union (Finset.disjoint_union_left.mpr ⟨Finset.disjoint_union_left.mpr ⟨Finset.disjoint_union_left.mpr ⟨hdisj 0 4 (by omega), hdisj 1 4 (by omega)⟩, hdisj 2 4 (by omega)⟩, hdisj 3 4 (by omega)⟩),
      Finset.sum_union (Finset.disjoint_union_left.mpr ⟨Finset.disjoint_union_left.mpr ⟨hdisj 0 3 (by omega), hdisj 1 3 (by omega)⟩, hdisj 2 3 (by omega)⟩),
      Finset.sum_union (Finset.disjoint_union_left.mpr ⟨hdisj 0 2 (by omega), hdisj 1 2 (by omega)⟩),
      Finset.sum_union (hdisj 0 1 (by omega))]
  have hGk_scale (k : ℕ) (s t x y ε : ℝ) :
      MvPolynomial.eval ![s, t, ε * x, ε * y] (Gk k) = ε ^ k * MvPolynomial.eval ![s, t, x, y] (Gk k) := by
    simp only [Gk, map_sum, Finset.mul_sum]; refine Finset.sum_congr rfl fun d hd => ?_
    simp only [MvPolynomial.eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _),
      Fin.prod_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, mul_pow]
    rw [← (Finset.mem_filter.mp hd).2, pow_add]; ring
  have hG_eps (s t x y ε : ℝ) : MvPolynomial.eval ![s, t, ε * x, ε * y] G =
      MvPolynomial.eval ![s, t, x, y] (Gk 0) + ε * MvPolynomial.eval ![s, t, x, y] (Gk 1) +
      ε ^ 2 * MvPolynomial.eval ![s, t, x, y] (Gk 2) + ε ^ 3 * MvPolynomial.eval ![s, t, x, y] (Gk 3) +
      ε ^ 4 * MvPolynomial.eval ![s, t, x, y] (Gk 4) := by
    conv_lhs => rw [hG_split]; simp only [map_add, hGk_scale, pow_zero, one_mul, pow_one]
  have hG0 : Gk 0 = 0 := mvPoly_eq_zero_of_box (Gk 0) 0 1 one_pos fun p _ => by
    have h := hG_eps (p 0) (p 1) (p 2) (p 3) 0
    have h0 : MvPolynomial.eval ![p 0, p 1, 0, 0] G = 0 := by rw [hG_eval]; simpa using (hsing (p 0) (p 1)).1
    have hp : ![p 0, p 1, p 2, p 3] = p := by ext i; fin_cases i <;> rfl
    simp [hp, h0] at h; exact h.symm
  have hG1 : Gk 1 = 0 := mvPoly_eq_zero_of_box (Gk 1) 0 1 one_pos fun p _ => by
    let q : Polynomial ℝ := Polynomial.C (MvPolynomial.eval p (Gk 1)) * Polynomial.X +
      Polynomial.C (MvPolynomial.eval p (Gk 2)) * Polynomial.X ^ 2 +
      Polynomial.C (MvPolynomial.eval p (Gk 3)) * Polynomial.X ^ 3 +
      Polynomial.C (MvPolynomial.eval p (Gk 4)) * Polynomial.X ^ 4
    have hfn : (fun ε : ℝ => (leafMatrix T ((p 0 • u + p 1 • v) + ε • (p 2 • w₁ + p 3 • w₂))).det) =
        fun ε => q.eval ε := funext fun ε => by
      have h1 := hG_eps (p 0) (p 1) (p 2) (p 3) ε
      have hp : ![p 0, p 1, p 2, p 3] = p := by ext i; fin_cases i <;> rfl
      rw [hG_eval, hG0, map_zero, zero_add, hp] at h1
      rw [show (p 0 • u + p 1 • v) + ε • (p 2 • w₁ + p 3 • w₂) =
        p 0 • u + p 1 • v + (ε * p 2) • w₁ + (ε * p 3) • w₂ by module, h1]; simp [q]; ring
    have hd1 : HasDerivAt (fun ε : ℝ => (leafMatrix T ((p 0 • u + p 1 • v) + ε • (p 2 • w₁ + p 3 • w₂))).det)
        (MvPolynomial.eval p (Gk 1)) 0 := by
      rw [hfn]; simpa [q, Polynomial.derivative_X_pow] using hasDerivAt_poly_line q 0
    have hd2 : HasDerivAt (fun ε : ℝ => (leafMatrix T ((p 0 • u + p 1 • v) + ε • (p 2 • w₁ + p 3 • w₂))).det) 0 0 := by
      have hdiff : DifferentiableAt ℝ (fun x : Space => (leafMatrix T x).det) (p 0 • u + p 1 • v) := by
        simpa only [eval_detPoly] using differentiable_eval_mvPoly (detPoly T) (p 0 • u + p 1 • v)
      have hline : HasDerivAt (fun ε : ℝ => (p 0 • u + p 1 • v) + ε • (p 2 • w₁ + p 3 • w₂))
          (p 2 • w₁ + p 3 • w₂) 0 := by
        simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (p 2 • w₁ + p 3 • w₂)).const_add (p 0 • u + p 1 • v)
      have hcomp := (show HasFDerivAt (fun x : Space => (leafMatrix T x).det)
        (fderiv ℝ (fun x => (leafMatrix T x).det) (p 0 • u + p 1 • v))
        ((p 0 • u + p 1 • v) + (0 : ℝ) • (p 2 • w₁ + p 3 • w₂)) by
          simpa using hdiff.hasFDerivAt).comp_hasDerivAt 0 hline
      rw [(hsing (p 0) (p 1)).2, zero_apply] at hcomp
      exact hcomp
    exact hd1.unique hd2
  -- 3. Exterior-hyperplane perturbation `γ δ` sweeping an open interval `|s - s₁| < η` along `L`
  have hv_ne : v ≠ 0 := fun hv0 => one_ne_zero (LinearIndependent.pair_iff.mp huv 0 1 (by simp [hv0])).2
  obtain ⟨φ₁, hφ₁_rk3, hφ₁_v⟩ := avoid_finset_rays_in_dual {v} U_rk3 hUrk3_open hUrk3_ne
  have hφ₁v_ne : φ₁ v ≠ 0 := hφ₁_v v (Finset.mem_singleton_self v) hv_ne
  obtain ⟨r₁, hr₁, hball₁⟩ := Metric.isOpen_iff.mp
    (hUrk3_open.inter (isOpen_ne_fun (ContinuousLinearMap.apply ℝ ℝ v).continuous continuous_const))
    φ₁ ⟨hφ₁_rk3, hφ₁v_ne⟩
  let eu : Space →L[ℝ] ℝ := LinearMap.toContinuousLinearMap
    { toFun := fun x => (B⁻¹ *ᵥ x) 0, map_add' := fun x y => by simp [Matrix.mulVec_add],
      map_smul' := fun r x => by simp [Matrix.mulVec_smul] }
  have heu_u : eu u = 1 := by
    have h1 := congrArg (fun x => (B⁻¹ *ᵥ x) 0) (show B *ᵥ ![1, 0, 0, 0] = u by simpa using hB_mulVec 1 0 0 0)
    rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul B (isUnit_iff_ne_zero.mpr hB_det), Matrix.one_mulVec] at h1
    exact h1.symm
  have heu_v : eu v = 0 := by
    have h1 := congrArg (fun x => (B⁻¹ *ᵥ x) 0) (show B *ᵥ ![0, 1, 0, 0] = v by simpa using hB_mulVec 0 1 0 0)
    rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul B (isUnit_iff_ne_zero.mpr hB_det), Matrix.one_mulVec] at h1
    exact h1.symm
  let γ : ℝ → (Space →L[ℝ] ℝ) := fun δ => φ₁ + δ • eu
  let s₁ : ℝ := -(φ₁ u) / (φ₁ v); let r₂ : ℝ := r₁ / (2 * (‖eu‖ + 1))
  let η : ℝ := r₂ / |φ₁ v|; have hη_pos : 0 < η := div_pos (by positivity) (abs_pos.mpr hφ₁v_ne)
  have hex_ext_at (s : ℝ) (hs : |s - s₁| < η) : ∃ φ ∈ U_rk3, φ v = φ₁ v ∧ φ (u + s • v) = 0 := by
    let δ := (s₁ - s) * φ₁ v
    have hδ : |δ| < r₂ := by dsimp [δ]; rw [abs_mul, abs_sub_comm]; linarith [(lt_div_iff₀ (abs_pos.mpr hφ₁v_ne)).mp hs]
    have hmem : γ δ ∈ U_rk3 := (hball₁ (by
      rw [Metric.mem_ball, dist_eq_norm, show γ δ - φ₁ = δ • eu by simp [γ], norm_smul, Real.norm_eq_abs]
      have h1 : |δ| * (‖eu‖ + 1) < r₁ / 2 := by
        have := mul_lt_mul_of_pos_right hδ (show 0 < ‖eu‖ + 1 by positivity)
        dsimp [r₂] at this; field_simp [show ‖eu‖ + 1 ≠ 0 by positivity] at this; linarith
      nlinarith [abs_nonneg δ])).1
    refine ⟨γ δ, hmem, by simp [γ, heu_v], ?_⟩
    simp only [γ, add_apply, smul_apply, map_add, map_smul, smul_eq_mul, heu_u, heu_v, mul_zero, add_zero, δ, s₁]
    field_simp [hφ₁v_ne]; ring
  have hexterior_at (s : ℝ) (hs : |s - s₁| < η) : u + s • v ∉ ClosedCone f a ∧ -(u + s • v) ∉ ClosedCone f a := by
    obtain ⟨φ, hφ, _, hφp⟩ := hex_ext_at s hs
    have hne : u + s • v ≠ 0 := fun h0 => one_ne_zero (LinearIndependent.pair_iff.mp huv 1 s (by simpa using h0)).1
    exact ⟨fun hm => lt_irrefl (0 : ℝ) (by have := hU_ext φ hφ.1 _ hm hne; exact (show φ.toLinearMap (u + s • v) = 0 from hφp) ▸ this),
      fun hm => lt_irrefl (0 : ℝ) (by have := hU_ext φ hφ.1 _ hm (neg_ne_zero.mpr hne); rw [map_neg, show φ.toLinearMap (u + s • v) = 0 from hφp, neg_zero] at this; exact this)⟩
  -- Open box around `![1, s₁, 0, 0]` where `p 0 > 0` and `|p 1 / p 0 - s₁| < η`
  have hbox_open : IsOpen {p : Space | 0 < p 0 ∧ |p 1 / p 0 - s₁| < η} := by
    have h1 : IsOpen {p : Space | 0 < p 0} := isOpen_lt continuous_const (continuous_apply 0)
    have h2 : ContinuousOn (fun p : Space => |p 1 / p 0 - s₁|) {p : Space | 0 < p 0} :=
      ((continuous_apply 1).continuousOn.div (continuous_apply 0).continuousOn
        fun p hp => ne_of_gt hp).sub continuousOn_const |>.abs
    exact (h2.isOpen_inter_preimage h1 isOpen_Iio)
  obtain ⟨δ₀, hδ₀, hball_ratio⟩ := Metric.isOpen_iff.mp hbox_open ![1, s₁, 0, 0] (by simp [hη_pos])
  -- 4. Multiplicity along `L` is strictly 2 (`Gk 2 ≠ 0`)
  have hG2_ne : Gk 2 ≠ 0 := by
    intro hG2
    have hG3 : Gk 3 = 0 := mvPoly_eq_zero_of_box (Gk 3) ![1, s₁, 0, 0] δ₀ hδ₀ fun p hp => by
      have ⟨hp0_pos, hs_in⟩ : 0 < p 0 ∧ |p 1 / p 0 - s₁| < η := hball_ratio (by
        rw [Metric.mem_ball, dist_pi_lt_iff hδ₀]; intro i; simpa [Real.dist_eq] using hp i)
      obtain ⟨hnotK, hnotnK⟩ := hexterior_at (p 1 / p 0) hs_in
      have hsc_pt : p 0 • u + p 1 • v = p 0 • (u + (p 1 / p 0) • v) := by
        rw [smul_add, smul_smul, mul_div_cancel₀ _ hp0_pos.ne']
      have hp_notK : p 0 • u + p 1 • v ∉ ClosedCone f a := fun hm => hnotK <| by
        have h := nonnegative_smul_mem_closedCone hf_scale ha_pos hm (inv_nonneg.mpr hp0_pos.le)
        rwa [hsc_pt, smul_smul, inv_mul_cancel₀ hp0_pos.ne', one_smul] at h
      have hp_notnK : -(p 0 • u + p 1 • v) ∉ ClosedCone f a := fun hm => hnotnK <| by
        have h := nonnegative_smul_mem_closedCone hf_scale ha_pos hm (inv_nonneg.mpr hp0_pos.le)
        rwa [hsc_pt, ← smul_neg, smul_smul, inv_mul_cancel₀ hp0_pos.ne', one_smul] at h
      have hopenE : IsOpen ((ClosedCone f a)ᶜ ∩ {x : Space | -x ∉ ClosedCone f a}) :=
        (closedCone_isClosed f a).isOpen_compl.inter ((closedCone_isClosed f a).preimage continuous_neg).isOpen_compl
      have hev_E : ∀ᶠ ε : ℝ in 𝓝 (0 : ℝ), 0 ≤ MvPolynomial.eval ![p 0, p 1, ε * p 2, ε * p 3] G := by
        filter_upwards [(hopenE.preimage (by fun_prop : Continuous fun ε : ℝ =>
          p 0 • u + p 1 • v + (ε * p 2) • w₁ + (ε * p 3) • w₂)).mem_nhds (by simpa using And.intro hp_notK hp_notnK)] with ε hε
        rw [hG_eval]
        exact neg_nonpos.mp (exterior_nonpos_of_no_proper4R hf_cont hf_scale hno4r_f ha_pos hε.1 hε.2)
      have hp_eq : ![p 0, p 1, p 2, p 3] = p := by ext i; fin_cases i <;> rfl
      have hlim_pos : 0 ≤ MvPolynomial.eval p (Gk 3) := ge_of_tendsto
        (by have hc : Continuous (fun ε : ℝ => MvPolynomial.eval p (Gk 3) + ε * MvPolynomial.eval p (Gk 4)) := by fun_prop
            have ht := (hc.continuousAt (x := (0 : ℝ))).tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi (0 : ℝ)))
            simpa using ht)
        (by filter_upwards [nhdsWithin_le_nhds hev_E, self_mem_nhdsWithin] with ε hε hε0
            rw [hG_eps, hG0, hG1, hG2] at hε
            simp only [map_zero, mul_zero, add_zero, zero_add, hp_eq] at hε
            exact nonneg_of_mul_nonneg_right (show 0 ≤ ε ^ 3 * (MvPolynomial.eval p (Gk 3) + ε * MvPolynomial.eval p (Gk 4)) by linarith) (pow_pos hε0 3))
      have hlim_neg : 0 ≤ -MvPolynomial.eval p (Gk 3) := ge_of_tendsto
        (by have hc : Continuous (fun ε : ℝ => -MvPolynomial.eval p (Gk 3) + ε * MvPolynomial.eval p (Gk 4)) := by fun_prop
            have ht := (hc.continuousAt (x := (0 : ℝ))).tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi (0 : ℝ)))
            simpa using ht)
        (by have hneg_t : Tendsto (fun ε : ℝ => -ε) (𝓝 (0 : ℝ)) (𝓝 (0 : ℝ)) := by
              simpa using (continuous_neg.continuousAt (x := (0 : ℝ))).tendsto
            have hev_m : ∀ᶠ ε : ℝ in 𝓝[>] (0 : ℝ), 0 ≤ MvPolynomial.eval ![p 0, p 1, (-ε) * p 2, (-ε) * p 3] G :=
              nhdsWithin_le_nhds (hneg_t.eventually hev_E)
            filter_upwards [hev_m, self_mem_nhdsWithin] with ε hε hε0
            rw [hG_eps, hG0, hG1, hG2] at hε
            simp only [map_zero, mul_zero, add_zero, zero_add, hp_eq] at hε
            exact nonneg_of_mul_nonneg_right (show 0 ≤ ε ^ 3 * (-MvPolynomial.eval p (Gk 3) + ε * MvPolynomial.eval p (Gk 4)) by linarith) (pow_pos hε0 3))
      linarith
    have hG_eq4 : G = Gk 4 := by rw [hG_split, hG0, hG1, hG2, hG3]; simp
    have hbin_G (d : Fin 4 →₀ ℕ) (hd : d ∈ (G.map Complex.ofRealHom).support) : d 0 = 0 ∧ d 1 = 0 := by
      have hdG : d ∈ G.support := MvPolynomial.mem_support_iff.mpr fun h0 =>
        MvPolynomial.mem_support_iff.mp hd (by rw [MvPolynomial.coeff_map, h0, map_zero])
      have hd4 : d 2 + d 3 = 4 := by
        have hcoeff : (Gk 4).coeff d ≠ 0 := by rw [← hG_eq4]; exact MvPolynomial.mem_support_iff.mp hdG
        by_contra hne; apply hcoeff; simp only [Gk, MvPolynomial.coeff_sum, MvPolynomial.coeff_monomial]
        exact Finset.sum_eq_zero fun e he => ite_eq_right_iff.mpr fun h =>
          absurd (h ▸ (Finset.mem_filter.mp he).2) hne
      have hsum := finsupp_sum_four_of_hom hG_hom hdG; omega
    have hGC_irr : Irreducible (G.map Complex.ofRealHom) := by
      rw [map_linearPullback_ofReal B (detPoly T)]
      refine irreducible_affinePullback ?_ hirrC
      change (Complex.ofRealHom.mapMatrix B).det ≠ 0
      rw [← RingHom.map_det]; exact Complex.ofReal_ne_zero.mpr hB_det
    exact not_irreducible_complex_binary_quartic (G.map Complex.ofRealHom) (hG_hom.map Complex.ofRealHom) hbin_G hGC_irr
  -- 5. Find `s₀` near `s₁` and `(x₁, y₁)` with `eval ![1, s₀, x₁, y₁] (Gk 2) > 0`
  have hG2_st_scale (s t x y c : ℝ) : MvPolynomial.eval ![c * s, c * t, x, y] (Gk 2) = c ^ 2 * MvPolynomial.eval ![s, t, x, y] (Gk 2) := by
    simp only [Gk, map_sum, Finset.mul_sum]; refine Finset.sum_congr rfl fun d hd => ?_
    have hd2 : d 2 + d 3 = 2 := (Finset.mem_filter.mp hd).2
    have hsum := finsupp_sum_four_of_hom hG_hom (Finset.mem_filter.mp hd).1
    simp only [MvPolynomial.eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _),
      Fin.prod_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, mul_pow]
    rw [show (2 : ℕ) = d 0 + d 1 by omega, pow_add]; ring
  obtain ⟨s₀, hs₀, x₁, y₁, hG2_ne0⟩ : ∃ s₀ : ℝ, |s₀ - s₁| < η ∧ ∃ x₁ y₁ : ℝ, MvPolynomial.eval ![1, s₀, x₁, y₁] (Gk 2) ≠ 0 := by
    by_contra! hall; apply hG2_ne
    refine mvPoly_eq_zero_of_box (Gk 2) ![1, s₁, 0, 0] δ₀ hδ₀ fun p hp => ?_
    have ⟨hp0_pos, hs_in⟩ : 0 < p 0 ∧ |p 1 / p 0 - s₁| < η := hball_ratio (by
      rw [Metric.mem_ball, dist_pi_lt_iff hδ₀]; intro i; simpa [Real.dist_eq] using hp i)
    rw [show p = ![p 0 * 1, p 0 * (p 1 / p 0), p 2, p 3] by ext i; fin_cases i <;> simp [mul_div_cancel₀ _ hp0_pos.ne'],
      hG2_st_scale, hall (p 1 / p 0) hs_in (p 2) (p 3), mul_zero]
  obtain ⟨φ₀, hφ₀_rk3, hφ₀v_eq, hφ₀_p₀⟩ := hex_ext_at s₀ hs₀
  have hφ₀v_ne : φ₀ v ≠ 0 := hφ₀v_eq.symm ▸ hφ₁v_ne
  let p₀ : Space := u + s₀ • v
  have hG2_pos : 0 < MvPolynomial.eval ![1, s₀, x₁, y₁] (Gk 2) := by
    apply lt_of_le_of_ne _ hG2_ne0.symm
    obtain ⟨hnotK, hnotnK⟩ := hexterior_at s₀ hs₀
    have hopenE : IsOpen ((ClosedCone f a)ᶜ ∩ {x : Space | -x ∉ ClosedCone f a}) :=
      (closedCone_isClosed f a).isOpen_compl.inter ((closedCone_isClosed f a).preimage continuous_neg).isOpen_compl
    have hev_E : ∀ᶠ ε : ℝ in 𝓝[>] (0 : ℝ), 0 ≤ MvPolynomial.eval ![1, s₀, ε * x₁, ε * y₁] G := by
      filter_upwards [nhdsWithin_le_nhds ((hopenE.preimage (by fun_prop : Continuous fun ε : ℝ =>
        (1 : ℝ) • u + s₀ • v + (ε * x₁) • w₁ + (ε * y₁) • w₂)).mem_nhds (by simpa [p₀] using And.intro hnotK hnotnK))] with ε hε
      rw [hG_eval]
      exact neg_nonpos.mp (exterior_nonpos_of_no_proper4R hf_cont hf_scale hno4r_f ha_pos hε.1 hε.2)
    refine ge_of_tendsto (by
      have hc : Continuous (fun ε : ℝ => MvPolynomial.eval ![1, s₀, x₁, y₁] (Gk 2) +
          ε * MvPolynomial.eval ![1, s₀, x₁, y₁] (Gk 3) + ε ^ 2 * MvPolynomial.eval ![1, s₀, x₁, y₁] (Gk 4)) := by fun_prop
      have ht := (hc.continuousAt (x := (0 : ℝ))).tendsto.mono_left (nhdsWithin_le_nhds (s := Ioi (0 : ℝ)))
      simpa using ht) ?_
    filter_upwards [hev_E, self_mem_nhdsWithin] with ε hε hε0
    rw [hG_eps, hG0, hG1] at hε
    simp only [map_zero, mul_zero, zero_add] at hε
    exact nonneg_of_mul_nonneg_right (show 0 ≤ ε ^ 2 * (MvPolynomial.eval ![1, s₀, x₁, y₁] (Gk 2) +
      ε * MvPolynomial.eval ![1, s₀, x₁, y₁] (Gk 3) + ε ^ 2 * MvPolynomial.eval ![1, s₀, x₁, y₁] (Gk 4)) by linarith) (sq_pos_of_pos hε0)
  -- 6. Choose transverse direction `x₀ ∈ ker φ₀` avoiding all other zeros of `ker φ₀`
  obtain ⟨S₀, hS₀⟩ := hU_fin φ₀ hφ₀_rk3.1
  let V_pos : Set (ℝ × ℝ) := {q : ℝ × ℝ | 0 < MvPolynomial.eval ![1, s₀, q.1, q.2] (Gk 2)}
  have hV_open : IsOpen V_pos := isOpen_lt continuous_const <|
    (differentiable_eval_mvPoly (Gk 2)).continuous.comp (continuous_pi fun i => by
      fin_cases i; exact continuous_const; exact continuous_const; exact continuous_fst; exact continuous_snd)
  obtain ⟨⟨x, y⟩, hxy_pos, hxy_av⟩ := avoid_finset_lines_in_R2
    (S₀.image fun q => ((B⁻¹ *ᵥ q) 2, (B⁻¹ *ᵥ q) 3)) V_pos hV_open ⟨(x₁, y₁), hG2_pos⟩
  have hxy_ne : x ≠ 0 ∨ y ≠ 0 := by
    by_contra! h0; have hz := hGk_scale 2 1 s₀ 1 1 0; simp at hz
    rw [h0.1, h0.2] at hxy_pos; change 0 < MvPolynomial.eval ![1, s₀, 0, 0] (Gk 2) at hxy_pos; linarith
  let c_v : ℝ := φ₀ (x • w₁ + y • w₂) / φ₀ v; let x₀ : Space := (x • w₁ + y • w₂) - c_v • v
  have hx₀_ker : φ₀ x₀ = 0 := by simp only [x₀, c_v, map_sub, map_smul, smul_eq_mul]; field_simp [hφ₀v_ne]; ring
  have hBinv_p₀ : B⁻¹ *ᵥ p₀ = ![1, s₀, 0, 0] := by
    rw [← (show B *ᵥ ![1, s₀, 0, 0] = p₀ by simpa [p₀] using hB_mulVec 1 s₀ 0 0),
      Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul B (isUnit_iff_ne_zero.mpr hB_det), Matrix.one_mulVec]
  have hBinv_x₀ : B⁻¹ *ᵥ x₀ = ![0, -c_v, x, y] := by
    rw [← (show B *ᵥ ![0, -c_v, x, y] = x₀ by rw [hB_mulVec]; dsimp [x₀]; module),
      Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul B (isUnit_iff_ne_zero.mpr hB_det), Matrix.one_mulVec]
  have hnot_zero (α β : ℝ) (hβ : β ≠ 0) : (leafMatrix T (α • p₀ + β • x₀)).det ≠ 0 := fun hdet0 => by
    have hne : α • p₀ + β • x₀ ≠ 0 := fun h0 => by
      have hinv := congrArg (fun z => B⁻¹ *ᵥ z) h0
      rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, hBinv_p₀, hBinv_x₀, Matrix.mulVec_zero] at hinv
      have h2 := congrFun hinv 2; have h3 := congrFun hinv 3; simp at h2 h3
      exact hxy_ne.elim (fun hx => h2.elim hβ hx) (fun hy => h3.elim hβ hy)
    have hp₀_ker : φ₀ p₀ = 0 := hφ₀_p₀
    obtain ⟨q, hqS, r, hr⟩ := hS₀ _ (by simp [hp₀_ker, hx₀_ker]) hne hdet0
    have hinv := congrArg (fun z => B⁻¹ *ᵥ z) hr
    rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, Matrix.mulVec_smul, hBinv_p₀, hBinv_x₀] at hinv
    have h2 : β * x = r * (B⁻¹ *ᵥ q) 2 := by simpa using congrFun hinv 2
    have h3 : β * y = r * (B⁻¹ *ᵥ q) 3 := by simpa using congrFun hinv 3
    have ha_ne : ((B⁻¹ *ᵥ q) 2, (B⁻¹ *ᵥ q) 3) ≠ (0, 0) := fun h0 => by
      have hq2 : (B⁻¹ *ᵥ q) 2 = 0 := congrArg Prod.fst h0
      have hq3 : (B⁻¹ *ᵥ q) 3 = 0 := congrArg Prod.snd h0
      rw [hq2, mul_zero] at h2; rw [hq3, mul_zero] at h3
      exact hxy_ne.elim (fun hx => mul_ne_zero hβ hx h2) (fun hy => mul_ne_zero hβ hy h3)
    have hr_ne : r ≠ 0 := by rintro rfl; simp at hr; exact hne hr
    exact mul_ne_zero hr_ne (hxy_av _ (Finset.mem_image.mpr ⟨q, hqS, rfl⟩) ha_ne)
      (show r * ((B⁻¹ *ᵥ q) 3 * x - (B⁻¹ *ᵥ q) 2 * y) = 0 by linear_combination -x * h3 + y * h2)
  -- 7. Second derivative at `t = 0` via exact polynomial expansion
  have hderiv2 : deriv (deriv (fun t : ℝ => (leafMatrix T (p₀ + t • x₀)).det)) 0 =
      2 * MvPolynomial.eval ![1, s₀, x, y] (Gk 2) := by
    let P1 (P : MvPolynomial (Fin 4) ℝ) : Polynomial ℝ :=
      MvPolynomial.aeval ![1, Polynomial.C s₀ - Polynomial.X * Polynomial.C c_v, Polynomial.C x, Polynomial.C y] P
    have hP1 (P : MvPolynomial (Fin 4) ℝ) (t : ℝ) : (P1 P).eval t = MvPolynomial.eval ![1, s₀ - t * c_v, x, y] P := by
      dsimp [P1]; induction P using MvPolynomial.induction_on with
      | C r => simp
      | add p q hp hq => rw [map_add, Polynomial.eval_add, map_add, hp, hq]
      | mul_X p i hp =>
        rw [map_mul, Polynomial.eval_mul, map_mul, hp]; congr 1
        fin_cases i
        · simp
        · simp; ring
        · simp
        · simp
    let q : Polynomial ℝ := Polynomial.X ^ 2 * (P1 (Gk 2) + Polynomial.X * P1 (Gk 3) + Polynomial.X ^ 2 * P1 (Gk 4))
    have hfn : (fun t : ℝ => (leafMatrix T (p₀ + t • x₀)).det) = fun t => q.eval t := funext fun t => by
      have hpt : p₀ + t • x₀ = (1 : ℝ) • u + (s₀ - t * c_v) • v + (t * x) • w₁ + (t * y) • w₂ := by
        dsimp [p₀, x₀]; module
      rw [hpt, ← hG_eval, hG_eps, hG0, hG1]
      simp only [map_zero, mul_zero, zero_add]
      simp only [q, Polynomial.eval_mul, Polynomial.eval_add, Polynomial.eval_pow, Polynomial.eval_X, hP1]
      ring
    have hd1 : deriv (fun t : ℝ => q.eval t) = fun t => q.derivative.eval t :=
      funext fun t => (hasDerivAt_poly_line q t).deriv
    rw [hfn, hd1, (hasDerivAt_poly_line q.derivative 0).deriv]
    rw [← Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_derivative, Polynomial.coeff_derivative]
    have hq_c2 : q.coeff 2 = (P1 (Gk 2)).coeff 0 := by
      rw [show (2 : ℕ) = 0 + 2 from rfl, show q = Polynomial.X ^ 2 * (P1 (Gk 2) + Polynomial.X * P1 (Gk 3) +
        Polynomial.X * (Polynomial.X * P1 (Gk 4))) by dsimp [q]; ring, Polynomial.coeff_X_pow_mul]
      simp only [Polynomial.coeff_add, Polynomial.coeff_X_mul_zero, add_zero]
    have h0 : (P1 (Gk 2)).coeff 0 = MvPolynomial.eval ![1, s₀, x, y] (Gk 2) := by
      rw [Polynomial.coeff_zero_eq_eval_zero, hP1]; simp
    simp only [zero_add, Nat.cast_one, hq_c2, h0]; ring
  obtain ⟨δ_open, hδ_open, hball_rk3⟩ := Metric.isOpen_iff.mp hUrk3_open φ₀ hφ₀_rk3
  refine ⟨φ₀, x₀, p₀, fun h0 => hφ₀v_ne (by simp [h0]),
    ⟨δ_open, hδ_open, fun φ hφ => hUrk3_prop φ (hball_rk3 (by simpa [Metric.mem_ball, dist_eq_norm] using hφ))⟩,
    fun z hz => by have := kernel_nonpos_of_no_proper4R hf_cont hf_scale hno4r_f ha_pos (hU_ext φ₀ hφ₀_rk3.1) hz; dsimp [f] at this; linarith,
    hx₀_ker, hφ₀_p₀, by simpa using hnot_zero 0 1 one_ne_zero, by simpa [p₀] using (hsing 1 s₀).1,
    fun t ht => by simpa using hnot_zero 1 t ht, ?_⟩
  rw [hderiv2]; linarith [show 0 < MvPolynomial.eval ![1, s₀, x, y] (Gk 2) from hxy_pos]

/-! ### Section 5: Unified `IsNonConicalIrredNo4RDet` Four-Regime Closure -/

private theorem irreducible_neg {R : Type*} [CommRing R] {x : R} (hx : Irreducible x) :
    Irreducible (-x) :=
  (Associated.irreducible_iff ⟨(-1 : Rˣ), by simp⟩).mp hx

/-- Left-multiplying every frontal slice by `diag(-1, 1, 1, 1)` negates the determinant
quartic while preserving tensor rank, irreducibility, non-conicality, and 4R-freeness. -/
def signFlipTensor (T : Tensor3 ℝ 4 4 4) : Tensor3 ℝ 4 4 4 :=
  fun k => Matrix.diagonal ![-1, 1, 1, 1] * T k

private theorem leafMatrix_signFlipTensor_det (T : Tensor3 ℝ 4 4 4) (x : Space) :
    (leafMatrix (signFlipTensor T) x).det = -(leafMatrix T x).det := by
  have h : leafMatrix (signFlipTensor T) x = Matrix.diagonal ![-1, 1, 1, 1] * leafMatrix T x := by
    simp [leafMatrix, signFlipTensor, Matrix.mul_sum]
  rw [h, Matrix.det_mul, Matrix.det_diagonal, Fin.prod_univ_four]; simp

private theorem detPoly_signFlipTensor (T : Tensor3 ℝ 4 4 4) : detPoly (signFlipTensor T) = -detPoly T :=
  eq_neg_of_add_eq_zero_left <| mvPoly_eq_zero_of_box _ 0 1 one_pos fun x _ => by
    simp [eval_detPoly, leafMatrix_signFlipTensor_det]

private theorem hasRankLe_signFlipTensor_iff (T : Tensor3 ℝ 4 4 4) :
    HasRankLe (signFlipTensor T) 8 ↔ HasRankLe T 8 := by
  have hsq : Matrix.diagonal (![-1, 1, 1, 1] : Fin 4 → ℝ) * Matrix.diagonal ![-1, 1, 1, 1] = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_four]
  refine ⟨fun h => ?_, fun h => hasRankLe_mul_left _ h⟩
  convert hasRankLe_mul_left (Matrix.diagonal ![-1, 1, 1, 1]) h using 1
  funext k; simp [signFlipTensor, ← Matrix.mul_assoc, hsq]

private theorem isNonConicalIrredNo4RDet_signFlipTensor {T : Tensor3 ℝ 4 4 4}
    (hnc : IsNonConicalIrredNo4RDet T) : IsNonConicalIrredNo4RDet (signFlipTensor T) := by
  obtain ⟨hirr, hirrC, ⟨a, b, ha, hb⟩, hno4r, hnotcone⟩ := hnc
  refine ⟨by rw [detPoly_signFlipTensor]; exact irreducible_neg hirr,
    by rw [detPoly_signFlipTensor, map_neg]; exact irreducible_neg hirrC,
    ⟨b, a, by rw [leafMatrix_signFlipTensor_det]; linarith, by rw [leafMatrix_signFlipTensor_det]; linarith⟩,
    fun h => hno4r ((TheoremQ.hasProper4RLine_neg_iff _).mp (by simpa only [leafMatrix_signFlipTensor_det] using h)),
    fun ⟨v, hv, hinv⟩ => hnotcone ⟨v, hv, fun x s => by have := hinv x s; simp only [leafMatrix_signFlipTensor_det] at this; linarith⟩⟩

private theorem pfaffianNetRankLeOneOnBox_iff_local (T : Tensor3 ℝ 4 4 4) :
    OvaloidCorollaryD.PfaffianNetRankLeOneOnBox T ↔ PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T := by
  have hbilin (S₁ S₂ : Matrix (Fin 4) (Fin 4) ℝ) :
      PersistentPfaffianNet.pfaffianBilin S₁ S₂ = 2 * Div443.pfaffianBilinear S₁ S₂ := by
    simp [PersistentPfaffianNet.pfaffianBilin, Div443.pfaffianBilinear]; ring
  constructor <;> rintro ⟨t₀, ε, hε, hnet⟩ <;> refine ⟨t₀, ε, hε, fun t ht Ω₁ Ω₂ h1 h1M h2 h2M X₁ Y₁ X₂ Y₂ hX1 hY1 hX2 hY2 => ?_⟩
  · have h := hnet t ht Ω₁ Ω₂ h1 h1M h2 h2M X₁ Y₁ X₂ Y₂ hX1 hY1 hX2 hY2
    simp only [PersistentPfaffianNet.pfaffianMinorEq, hbilin, Div443.skewForm] at h ⊢
    linear_combination 4 * h
  · have h := hnet t ht Ω₁ Ω₂ h1 h1M h2 h2M X₁ Y₁ X₂ Y₂ hX1 hY1 hX2 hY2
    simp only [PersistentPfaffianNet.pfaffianMinorEq, hbilin, Div443.skewForm] at h ⊢
    linear_combination h / 4

private theorem hasRankLe_eight_of_strict_pos_division_hyperplane_and_theoremK
    (T : Tensor3 ℝ 4 4 4) (φ : Space →ₗ[ℝ] ℝ) (hφ : φ ≠ 0)
    (hpos : ∀ x : Space, φ x = 0 → x ≠ 0 → 0 < (leafMatrix T x).det)
    {b : Space} (hb : (leafMatrix T b).det < 0)
    (hK : ∀ T' : Tensor3 ℝ 4 4 4,
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T') →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T' → PersistentPfaffianNet.TheoremKRegime T') :
    HasRankLe T 8 := by
  obtain ⟨i₀, hi₀⟩ : ∃ i₀ : Fin 4, φ (Pi.single i₀ 1) ≠ 0 := by
    by_contra! hall; apply hφ; apply LinearMap.ext; intro x
    rw [show x = ∑ i : Fin 4, x i • Pi.single i (1 : ℝ) by ext j; simp [Pi.single_apply], map_sum]
    simp [map_smul, hall]
  let c := φ (Pi.single i₀ 1); let e₃ : Space := Pi.single i₀ 1
  let proj (j : Fin 4) : Space := Pi.single j 1 - (φ (Pi.single j 1) / c) • e₃
  have hproj_ker (j : Fin 4) : φ (proj j) = 0 := by simp only [proj, map_sub, map_smul, smul_eq_mul, e₃, c]; field_simp [hi₀]; ring
  let idx : Fin 3 → Fin 4 := Fin.succAbove i₀
  let R : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun k j =>
    match k with | 0 => proj (idx 0) j | 1 => proj (idx 1) j | 2 => proj (idx 2) j | 3 => e₃ j
  have hR_det : R.det ≠ 0 := by
    fin_cases i₀ <;> (rw [Matrix.det_succ_row_zero]; simp [R, idx, proj, e₃, Fin.succAbove,
      Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply])
  have hrow_ker (r s t : ℝ) : φ (r • R 0 + s • R 1 + t • R 2) = 0 := by
    have hr0 : R 0 = proj (idx 0) := by ext j; rfl
    have hr1 : R 1 = proj (idx 1) := by ext j; rfl
    have hr2 : R 2 = proj (idx 2) := by ext j; rfl
    simp [hr0, hr1, hr2, map_add, map_smul, hproj_ker]
  have hrow_ne (r s t : ℝ) (hne : r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) : r • R 0 + s • R 1 + t • R 2 ≠ 0 := fun h0 => by
    have hv : ![r, s, t, 0] ᵥ* R = 0 := by
      ext j; simpa [Matrix.vecMul, dotProduct, Fin.sum_univ_four, mul_comm] using congrFun h0 j
    have hv0 : (![r, s, t, 0] : Fin 4 → ℝ) = 0 :=
      Matrix.mulVec_injective_of_det_ne_zero (show R.transpose.det ≠ 0 by simpa using hR_det)
        (by simpa [Matrix.mulVec_transpose] using hv)
    have h0' := congrFun hv0 0; have h1' := congrFun hv0 1; have h2' := congrFun hv0 2
    simp at h0' h1' h2'; rcases hne with h | h | h <;> tauto
  have hR0_pos : 0 < (leafMatrix T (R 0)).det :=
    hpos (R 0) (by simpa using hrow_ker 1 0 0) (by simpa using hrow_ne 1 0 0 (Or.inl one_ne_zero))
  let L : Matrix (Fin 4) (Fin 4) ℝ := (leafMatrix T (R 0))⁻¹
  have hL_pos : 0 < L.det := by dsimp [L]; rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_pos.mpr hR0_pos
  let M := L * leafMatrix T (R 1); let A := L * leafMatrix T (R 2); let D := L * leafMatrix T (R 3)
  let T' : Tensor3 ℝ 4 4 4 := fun k => ![1, M, A, D] k
  have hrel (k : Fin 4) : T' k = ∑ j, R k j • (L * T j) := by
    have hsum (x : Space) : L * leafMatrix T x = ∑ j, x j • (L * T j) := by simp [leafMatrix, Matrix.mul_sum]
    fin_cases k
    · change (1 : Matrix (Fin 4) (Fin 4) ℝ) = ∑ j, R 0 j • (L * T j)
      rw [← hsum (R 0)]; exact (Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hR0_pos.ne')).symm
    · exact hsum (R 1)
    · exact hsum (R 2)
    · exact hsum (R 3)
  have hdiv : Div443.IsDivisionTriple M A := fun r s t hne => by
    have h1 : L * leafMatrix T (R 0) = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hR0_pos.ne')
    have hcomb : r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + s • M + t • A = L * leafMatrix T (r • R 0 + s • R 1 + t • R 2) := by
      rw [show leafMatrix T (r • R 0 + s • R 1 + t • R 2) = r • leafMatrix T (R 0) + s • leafMatrix T (R 1) + t • leafMatrix T (R 2) by
        simp [leafMatrix, Finset.smul_sum, Finset.sum_add_distrib, add_smul, smul_smul],
        Matrix.mul_add, Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul, Matrix.mul_smul, h1]
    rw [hcomb, Matrix.det_mul]; exact mul_ne_zero hL_pos.ne' (hpos _ (hrow_ker r s t) (hrow_ne r s t hne)).ne'
  let b' : Space := b ᵥ* R⁻¹
  have hb'_det : (leafMatrix T' b').det < 0 := by
    have hleaf : leafMatrix T' b' = L * leafMatrix T b := by
      dsimp only [leafMatrix]; simp only [hrel, Finset.smul_sum, smul_smul, Matrix.mul_sum, Matrix.mul_smul]
      rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun j _ => ?_
      rw [← Finset.sum_smul]; congr 1
      exact congrFun (by simp [b', Matrix.vecMul_vecMul, Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR_det)] : b' ᵥ* R = b) j
    rw [hleaf, Matrix.det_mul]; exact mul_neg_of_pos_of_neg hL_pos hb
  have hback (h8' : HasRankLe T' 8) : HasRankLe T 8 := by
    have hinv_sum (j : Fin 4) : ∑ k, R⁻¹ j k • T' k = L * T j := by
      simp only [hrel, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]
      trans ∑ i : Fin 4, (R⁻¹ * R) j i • (L * T i)
      · refine Finset.sum_congr rfl fun i _ => by rw [← Finset.sum_smul]; rfl
      · rw [Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR_det)]; simp [Matrix.one_apply]
    have hLT8 : HasRankLe (fun j => L * T j) 8 := by
      convert hasRankLe_slice_map R⁻¹ h8' using 1; funext j; exact (hinv_sum j).symm
    convert hasRankLe_mul_left L⁻¹ hLT8 using 1
    funext k; simp [← Matrix.mul_assoc, Matrix.nonsing_inv_mul L (isUnit_iff_ne_zero.mpr hL_pos.ne')]
  rcases OvaloidCorollaryD.divisionTriple_neg_det_hasRankLe_eight_or_persistent_pfaffian_net
      M A D hdiv b' hb'_det with h8' | hbox'
  · exact hback h8'
  · exact hback (PersistentPfaffianNet.theoremK_persistent_pfaffian_net_hasRankLe_eight T'
      (hK T' (Submodule.subset_span ⟨0, rfl⟩) ((pfaffianNetRankLeOneOnBox_iff_local T').mp hbox')))

/-- Coordinate-free double twisted cubic closure (`NonlinearSingularCurvesClosure`). -/
public theorem twisted_cubic_linear_equiv_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (A : Matrix (Fin 3) (Fin 3) ℝ) (M : Matrix (Fin 4) (Fin 4) ℝ)
    (hAsym : Aᵀ = A) (hAdet : A.det ≠ 0) (hMdet : M.det ≠ 0)
    (hind : (∃ z, 0 < z ⬝ᵥ (A *ᵥ z)) ∧ (∃ z, z ⬝ᵥ (A *ᵥ z) < 0))
    (hdet : ∀ x : Space, (leafMatrix T x).det = twistedCubicQuartic A (M *ᵥ x)) :
    HasRankLe T 8 := by
  let T' : Tensor3 ℝ 4 4 4 := fun k => ∑ j, M⁻¹ j k • T j
  have h8' : HasRankLe T' 8 := twisted_cubic_quartic_hasRankLe_eight T' A hAsym hAdet hind fun y => by
    have hsum : ∑ k, y k • T' k = leafMatrix T (M⁻¹ *ᵥ y) := by
      simp only [T', leafMatrix, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun j _ => by rw [← Finset.sum_smul]; congr 1; simp [Matrix.mulVec, dotProduct, mul_comm]
    rw [hsum, hdet, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hMdet), Matrix.one_mulVec]
  convert hasRankLe_slice_map Mᵀ h8' using 1
  funext i; symm; simp only [T', Matrix.transpose_apply, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]
  trans ∑ j : Fin 4, (M⁻¹ * M) j i • T j
  · refine Finset.sum_congr rfl fun j _ => by rw [← Finset.sum_smul]; congr 1; simp [Matrix.mul_apply, mul_comm]
  · rw [Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hMdet)]; simp [Matrix.one_apply]

/-- The four exhaustive exterior singular-locus regimes (R62 §7.1, `deg Σ ≤ 3`) for an
ovaloid quartic in canonical orientation (interior `{det < 0}` containing `a`). -/
inductive ExteriorSingularLocusRegime (T : Tensor3 ℝ 4 4 4) (a : Space) : Prop where
  | finiteExteriorZeros (S : Finset Space)
      (hS : CoversExteriorZeroRays (fun x => -(leafMatrix T x).det) a S)
  | smoothDoubleConic (h₀ u₁ u₂ u₃ : Space →ₗ[ℝ] ℝ)
      (hker : ∀ x, h₀ x = 0 → u₁ x = 0 → u₂ x = 0 → u₃ x = 0 → x = 0)
      (hh₀_nonneg : ∀ x, h₀ x = 0 → 0 ≤ (leafMatrix T x).det)
      (hh₀_zero : ∀ x, h₀ x = 0 → (leafMatrix T x).det = 0 → (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2)
      (S : Finset Space)
      (hcov : ∀ x : Space, x ≠ 0 →
        x ∉ ClosedCone (fun y => -(leafMatrix T y).det) a →
        -x ∉ ClosedCone (fun y => -(leafMatrix T y).det) a →
        (leafMatrix T x).det = 0 →
        (h₀ x = 0 ∧ (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2) ∨ ∃ p ∈ S, ∃ c : ℝ, x = c • p)
  | doubleTwistedCubic (A : Matrix (Fin 3) (Fin 3) ℝ) (M : Matrix (Fin 4) (Fin 4) ℝ)
      (hAsym : Aᵀ = A) (hAdet : A.det ≠ 0) (hMdet : M.det ≠ 0)
      (hind : (∃ z, 0 < z ⬝ᵥ (A *ᵥ z)) ∧ (∃ z, z ⬝ᵥ (A *ᵥ z) < 0))
      (hdet : ∀ x : Space, (leafMatrix T x).det = twistedCubicQuartic A (M *ᵥ x))
  | blockingDoubleLine (u v : Space) (huv : LinearIndependent ℝ ![u, v])
      (hsing : ∀ s t : ℝ,
        (leafMatrix T (s • u + t • v)).det = 0 ∧
        fderiv ℝ (fun x => (leafMatrix T x).det) (s • u + t • v) = 0)
      (U_fin : Set (Space →L[ℝ] ℝ)) (hU_open : IsOpen U_fin) (hU_ne : U_fin.Nonempty)
      (hU_ext : ∀ φ ∈ U_fin,
        StrictlySupports (ClosedCone (fun y => -(leafMatrix T y).det) a) φ.toLinearMap)
      (hU_fin : ∀ φ ∈ U_fin, ∃ S : Finset Space,
        ∀ x : Space, φ x = 0 → x ≠ 0 → (leafMatrix T x).det = 0 →
          ∃ p ∈ S, ∃ c : ℝ, x = c • p)

private theorem no_real_line_of_support_and_conic_cover {f : Space → ℝ} {a : Space}
    {φ : Space →ₗ[ℝ] ℝ} (hφ : StrictlySupports (ClosedCone f a) φ)
    (h₀ u₁ u₂ u₃ : Space →ₗ[ℝ] ℝ)
    (hker : ∀ x, h₀ x = 0 → u₁ x = 0 → u₂ x = 0 → u₃ x = 0 → x = 0) (S : Finset Space)
    (hcov : ∀ x : Space, x ≠ 0 → x ∉ ClosedCone f a → -x ∉ ClosedCone f a → f x = 0 →
      (h₀ x = 0 ∧ (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2) ∨ ∃ p ∈ S, ∃ c : ℝ, x = c • p)
    (u v : Space) (huv : LinearIndependent ℝ ![u, v]) : ∃ s t : ℝ, f (s • u + t • v) ≠ 0 := by
  by_contra! hline
  obtain ⟨p₀, w, hli, hφp₀, hline'⟩ : ∃ p₀ w : Space, LinearIndependent ℝ ![p₀, w] ∧ φ p₀ = 0 ∧
      ∀ s t : ℝ, f (s • p₀ + t • w) = 0 := by
    by_cases hφv : φ v = 0
    · exact ⟨v, u, LinearIndependent.pair_iff.mpr fun r s h =>
        (LinearIndependent.pair_iff.mp huv s r (by rw [add_comm]; exact h)).symm, hφv,
        fun s t => by rw [add_comm]; exact hline t s⟩
    · refine ⟨(φ v) • u + (-φ u) • v, v, ?_, by simp [map_add, map_smul]; ring, fun s t => ?_⟩
      · rw [LinearIndependent.pair_iff]; intro r s hrs
        have h := LinearIndependent.pair_iff.mp huv (r * φ v) (r * (-φ u) + s) (by convert hrs using 1; module)
        have hr0 : r = 0 := (mul_eq_zero.mp h.1).resolve_right hφv
        exact ⟨hr0, by simpa [hr0] using h.2⟩
      · rw [show s • ((φ v) • u + (-φ u) • v) + t • v = (s * φ v) • u + (s * (-φ u) + t) • v by module]; exact hline _ _
  have hp₀_ne : p₀ ≠ 0 := fun h0 => one_ne_zero (LinearIndependent.pair_iff.mp hli 1 0 (by simp [h0])).1
  have hp₀_out : p₀ ∉ ClosedCone f a ∧ -p₀ ∉ ClosedCone f a :=
    ⟨fun hm => lt_irrefl (0 : ℝ) (hφp₀ ▸ hφ p₀ hm hp₀_ne),
     fun hm => lt_irrefl (0 : ℝ) (by have := hφ (-p₀) hm (neg_ne_zero.mpr hp₀_ne); rwa [map_neg, hφp₀, neg_zero] at this)⟩
  have hopenE : IsOpen ((ClosedCone f a)ᶜ ∩ {x : Space | -x ∉ ClosedCone f a}) :=
    (closedCone_isClosed f a).isOpen_compl.inter ((closedCone_isClosed f a).preimage continuous_neg).isOpen_compl
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp (hopenE.preimage (by fun_prop : Continuous fun t : ℝ => p₀ + t • w))
    (0 : ℝ) (by simpa using hp₀_out)
  have hray_uniq (p : Space) (t₁ t₂ : ℝ) (h1 : ∃ c : ℝ, p₀ + t₁ • w = c • p)
      (h2 : ∃ c : ℝ, p₀ + t₂ • w = c • p) : t₁ = t₂ := by
    obtain ⟨c₁, hc₁⟩ := h1; obtain ⟨c₂, hc₂⟩ := h2
    have hc1_ne : c₁ ≠ 0 := by rintro rfl; simp at hc₁; exact one_ne_zero (LinearIndependent.pair_iff.mp hli 1 t₁ (by simpa using hc₁)).1
    have h0 := LinearIndependent.pair_iff.mp hli (c₂ - c₁) (c₂ * t₁ - c₁ * t₂) (by
      have : c₂ • (p₀ + t₁ • w) - c₁ • (p₀ + t₂ • w) = 0 := by rw [hc₁, hc₂, smul_smul, smul_smul, mul_comm, sub_self]
      convert this using 1; module)
    have hc12 : c₂ = c₁ := sub_eq_zero.mp h0.1; rw [hc12] at h0
    exact sub_eq_zero.mp ((mul_eq_zero.mp (show c₁ * (t₁ - t₂) = 0 by linarith [h0.2])).resolve_left hc1_ne)
  let badT : Set ℝ := {t : ℝ | ∃ p ∈ S, ∃ c : ℝ, p₀ + t • w = c • p}
  have hbad_fin : badT.Finite :=
    (S.finite_toSet.biUnion (t := fun p => {t : ℝ | ∃ c : ℝ, p₀ + t • w = c • p}) fun p _ =>
      Set.Subsingleton.finite fun t₁ h1 t₂ h2 => hray_uniq p t₁ t₂ h1 h2).subset
      (by rintro t ⟨p, hp, c, hc⟩; exact Set.mem_biUnion hp ⟨c, hc⟩)
  have hinf_conic : (Ioo (-δ) δ \ badT).Infinite := (Set.Ioo_infinite (by linarith : -δ < δ)).sdiff hbad_fin
  have hconic_on (t : ℝ) (ht : t ∈ Ioo (-δ) δ \ badT) :
      h₀ (p₀ + t • w) = 0 ∧ (u₁ (p₀ + t • w)) ^ 2 + (u₂ (p₀ + t • w)) ^ 2 = (u₃ (p₀ + t • w)) ^ 2 := by
    have hE := hball (by rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_lt]; exact ht.1)
    exact (hcov (p₀ + t • w) (fun h0 => one_ne_zero (LinearIndependent.pair_iff.mp hli 1 t (by simpa using h0)).1)
      hE.1 hE.2 (by simpa using hline' 1 t)).resolve_right ht.2
  let q_h₀ : Polynomial ℝ := Polynomial.C (h₀ p₀) + Polynomial.C (h₀ w) * Polynomial.X
  have hqh₀_zero : q_h₀ = 0 := Polynomial.eq_zero_of_infinite_isRoot q_h₀ <| hinf_conic.mono fun t ht => by
    change q_h₀.eval t = 0
    simp only [q_h₀, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X]
    rw [mul_comm]; simpa [map_add, map_smul] using (hconic_on t ht).1
  have hh₀_p₀ : h₀ p₀ = 0 := by simpa [q_h₀] using congrArg (fun p : Polynomial ℝ => p.coeff 0) hqh₀_zero
  have hh₀_w : h₀ w = 0 := by simpa [q_h₀] using congrArg (fun p : Polynomial ℝ => p.coeff 1) hqh₀_zero
  let q_c : Polynomial ℝ := (Polynomial.C (u₁ p₀) + Polynomial.C (u₁ w) * Polynomial.X) ^ 2 +
    (Polynomial.C (u₂ p₀) + Polynomial.C (u₂ w) * Polynomial.X) ^ 2 -
    (Polynomial.C (u₃ p₀) + Polynomial.C (u₃ w) * Polynomial.X) ^ 2
  have hqc_zero : q_c = 0 := Polynomial.eq_zero_of_infinite_isRoot q_c <| hinf_conic.mono fun t ht => by
    change q_c.eval t = 0; have h := (hconic_on t ht).2; simp only [map_add, map_smul, smul_eq_mul] at h; simp [q_c]; linarith
  have hqc_exp : q_c = Polynomial.C (u₁ p₀ ^ 2 + u₂ p₀ ^ 2 - u₃ p₀ ^ 2) +
      Polynomial.C (2 * (u₁ p₀ * u₁ w + u₂ p₀ * u₂ w - u₃ p₀ * u₃ w)) * Polynomial.X +
      Polynomial.C (u₁ w ^ 2 + u₂ w ^ 2 - u₃ w ^ 2) * Polynomial.X ^ 2 := by
    simp only [q_c, map_add, map_sub, map_mul, map_pow, map_ofNat]; ring
  have hquad_all (s t : ℝ) : (u₁ (s • p₀ + t • w)) ^ 2 + (u₂ (s • p₀ + t • w)) ^ 2 = (u₃ (s • p₀ + t • w)) ^ 2 := by
    by_cases hs : s = 0
    · subst hs; simp only [zero_smul, zero_add, map_smul, smul_eq_mul]
      have h2 := congrArg (fun p : Polynomial ℝ => p.coeff 2) (hqc_exp.symm.trans hqc_zero)
      simp only [Polynomial.coeff_add, Polynomial.coeff_C, Polynomial.coeff_C_mul, Polynomial.coeff_X,
        Polynomial.coeff_X_pow, Polynomial.coeff_zero, OfNat.ofNat_ne_zero, ↓reduceIte,
        zero_add, mul_one, show (1 : ℕ) ≠ 2 by decide, mul_zero] at h2
      linear_combination t ^ 2 * h2
    · have h := congrArg (Polynomial.eval (t / s)) hqc_zero
      simp only [q_c, Polynomial.eval_sub, Polynomial.eval_add, Polynomial.eval_pow, Polynomial.eval_mul,
        Polynomial.eval_C, Polynomial.eval_X, Polynomial.eval_zero] at h
      simp only [map_add, map_smul, smul_eq_mul]
      have h' : (s * u₁ p₀ + t * u₁ w) ^ 2 + (s * u₂ p₀ + t * u₂ w) ^ 2 - (s * u₃ p₀ + t * u₃ w) ^ 2 =
          s ^ 2 * ((u₁ p₀ + u₁ w * (t / s)) ^ 2 + (u₂ p₀ + u₂ w * (t / s)) ^ 2 - (u₃ p₀ + u₃ w * (t / s)) ^ 2) := by
        field_simp [hs]
      have h0 : s ^ 2 * ((u₁ p₀ + u₁ w * (t / s)) ^ 2 + (u₂ p₀ + u₂ w * (t / s)) ^ 2 - (u₃ p₀ + u₃ w * (t / s)) ^ 2) = 0 := by
        rw [h, mul_zero]
      linarith
  obtain ⟨α, β, hαβ_ne, hu₃_q⟩ : ∃ α β : ℝ, (α ≠ 0 ∨ β ≠ 0) ∧ u₃ (α • p₀ + β • w) = 0 :=
    if h3w : u₃ w = 0 then ⟨0, 1, Or.inr one_ne_zero, by simp [h3w]⟩
    else ⟨u₃ w, -u₃ p₀, Or.inl h3w, by simp [map_add, map_smul]; ring⟩
  let q := α • p₀ + β • w
  have hq_ne : q ≠ 0 := fun h0 => by have h := LinearIndependent.pair_iff.mp hli α β h0; rcases hαβ_ne with h1 | h2 <;> [exact h1 h.1; exact h2 h.2]
  have hsq : (u₁ q) ^ 2 + (u₂ q) ^ 2 = 0 := by rw [hquad_all α β, hu₃_q]; ring
  exact hq_ne (hker q (by simp [q, map_add, map_smul, hh₀_p₀, hh₀_w])
    (by nlinarith [sq_nonneg (u₁ q), sq_nonneg (u₂ q)])
    (by nlinarith [sq_nonneg (u₁ q), sq_nonneg (u₂ q)]) hu₃_q)

/-- **Unified 4-regime closure in canonical orientation (elliptic point for `-det`):**
Combines all four exterior singular-locus regimes (`finiteExteriorZeros`, `smoothDoubleConic`,
`doubleTwistedCubic`, `blockingDoubleLine`) for `IsNonConicalIrredNo4RDet T`. -/
public theorem nonConical_irred_ovaloid_closure_of_elliptic_neg
    (T : Tensor3 ℝ 4 4 4) (hnc : IsNonConicalIrredNo4RDet T)
    {z : Space} {L : Space →ₗ[ℝ] ℝ} (hL : L ≠ 0)
    (hell : TheoremQ.IsEllipticPoint (fun x => -(leafMatrix T x).det) z L)
    {a : Space} (ha : (leafMatrix T a).det < 0)
    (hreg : ExteriorSingularLocusRegime T a)
    (hK : ∀ T' : Tensor3 ℝ 4 4 4,
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T') →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T' → PersistentPfaffianNet.TheoremKRegime T') :
    HasRankLe T 8 := by
  let f : Space → ℝ := fun x => -(leafMatrix T x).det
  have hf_cont : Continuous f := (OvaloidCorollaryD.continuous_leafMatrix_det T).neg
  have hf_scale : QuarticScaling f := fun c x => by
    have h := OvaloidCorollaryD.quarticScaling_leafMatrix_det T c x; dsimp only at h; dsimp only [f]; linarith
  have hf_poly : QuarticOnLines f := fun u v => by
    obtain ⟨p, hdeg, hev⟩ := TheoremQ.quarticOnLines_leafMatrix_det T u v
    exact ⟨-p, by simpa using hdeg, fun t => by simp [f, hev t]⟩
  have hno_prop : ¬ TheoremQ.HasProper4RLine f := by
    rw [show f = fun x => -(leafMatrix T x).det from rfl, TheoremQ.hasProper4RLine_neg_iff]; exact hnc.2.2.2.1
  have hplane : NoNonnegativePositiveLine f :=
    TheoremQ.lemmaE'_no_nonnegative_positive_line_of_elliptic_point hf_cont hf_scale hf_poly hno_prop hell hL
  have hgeneric : HasGenericTransversalLine f := by
    simpa [f, eval_detPoly] using hasGenericTransversalLine_of_irreducible (-detPoly T) (irreducible_neg hnc.1)
  have ha_pos : 0 < f a := by dsimp [f]; linarith
  cases hreg with
  | finiteExteriorZeros S hS =>
    obtain ⟨ψ, hψ⟩ := exists_supporting_hyperplane_of_no_proper4R hf_cont hf_scale hno_prop hplane hgeneric ha_pos
    have hno4r : ¬ Has4RLine f := by
      rw [TheoremQ.has4RLine_iff_hasProper4RLine_of_no_real_line hf_scale]
      · exact hno_prop
      · exact fun u v huv => no_real_line_of_support_and_conic_cover hψ
          (LinearMap.proj 0) (LinearMap.proj 1) (LinearMap.proj 2) (LinearMap.proj 3)
          (fun x h0 h1 h2 h3 => funext fun i => by fin_cases i <;> assumption) S
          (fun x hx0 hxK hnxK hfx => Or.inr (hS x hx0 hxK hnxK hfx)) u v huv
    exact TheoremQ.theoremQ_elliptic_tensor_hasRankLe_eight_of_theoremK T hno4r hgeneric hell hL ha hS
      fun T' h1 hbox => PersistentPfaffianNet.theoremK_persistent_pfaffian_net_hasRankLe_eight T'
        (hK T' h1 ((pfaffianNetRankLeOneOnBox_iff_local T').mp hbox))
  | smoothDoubleConic h₀ u₁ u₂ u₃ hker hh₀_nn hh₀_z S hcov =>
    obtain ⟨ψ, hψ⟩ := exists_supporting_hyperplane_of_no_proper4R hf_cont hf_scale hno_prop hplane hgeneric ha_pos
    have hno4r : ¬ Has4RLine f := by
      rw [TheoremQ.has4RLine_iff_hasProper4RLine_of_no_real_line hf_scale]
      · exact hno_prop
      · exact fun u v huv => no_real_line_of_support_and_conic_cover hψ h₀ u₁ u₂ u₃ hker S
          (fun x hx0 hxK hnxK hfx => hcov x hx0 hxK hnxK (by dsimp [f] at hfx; linarith)) u v huv
    obtain ⟨φ, hφ_ne, hφ_neg⟩ := exists_strict_hyperplane_of_double_conic_and_finite_exterior_zeros
      hf_cont hf_scale hno4r hplane hgeneric ha_pos h₀ u₁ u₂ u₃ hker
      (fun x hx => by dsimp [f]; linarith [hh₀_nn x hx])
      (fun x hx hfx => hh₀_z x hx (by dsimp [f] at hfx; linarith)) S
      (fun x hx0 hxK hnxK hfx => hcov x hx0 hxK hnxK (by dsimp [f] at hfx; linarith))
    exact hasRankLe_eight_of_strict_pos_division_hyperplane_and_theoremK T φ hφ_ne
      (fun x hx hx0 => by have := hφ_neg x hx hx0; dsimp [f] at this; linarith) ha hK
  | doubleTwistedCubic A M hAsym hAdet hMdet hind hdet =>
    exact twisted_cubic_linear_equiv_hasRankLe_eight T A M hAsym hAdet hMdet hind hdet
  | blockingDoubleLine u v huv hsing U_fin hU_open hU_ne hU_ext hU_fin =>
    rcases blocking_double_line_hasRankLe_eight_or_leafS T hnc ha u v huv hsing
        U_fin hU_open hU_ne hU_ext hU_fin with h8 | hLeafS
    · exact h8
    · exact Div443.leafS_hasRankLe_eight_of_theoremK_regime T hLeafS hK

/-- **Unified `IsNonConicalIrredNo4RDet` Ovaloid Closure (sign-agnostic):**
Given `IsNonConicalIrredNo4RDet T`, the classical surface classification for `detPoly T`,
the R62 §7.1 4-regime exterior singular-locus classification on whichever sign orientation
realizes the ovaloid cone (`T` or `signFlipTensor T`), and the Theorem K regime closure,
concludes `HasRankLe T 8`. -/
public theorem nonConical_irred_ovaloid_closure
    (T : Tensor3 ℝ 4 4 4) (hnc : IsNonConicalIrredNo4RDet T)
    (hclass : HasClassicalSurfaceClassification (detPoly T))
    (hreg_neg : ∀ a : Space, (leafMatrix T a).det < 0 → ExteriorSingularLocusRegime T a)
    (hreg_pos : ∀ a : Space, 0 < (leafMatrix T a).det →
      ExteriorSingularLocusRegime (signFlipTensor T) a)
    (hK : ∀ T' : Tensor3 ℝ 4 4 4,
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T') →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T' → PersistentPfaffianNet.TheoremKRegime T') :
    HasRankLe T 8 := by
  obtain ⟨z, L, hL, hell_neg | hell_pos⟩ := nonConical_irred_no4R_has_elliptic_point T hnc hclass
  · obtain ⟨_, b, _, hb⟩ := hnc.2.2.1
    exact nonConical_irred_ovaloid_closure_of_elliptic_neg T hnc hL hell_neg hb (hreg_neg b hb) hK
  · obtain ⟨a, _, ha, _⟩ := hnc.2.2.1
    have hhell' : TheoremQ.IsEllipticPoint (fun x => -(leafMatrix (signFlipTensor T) x).det) z L := by
      simpa only [leafMatrix_signFlipTensor_det, neg_neg] using hell_pos
    have ha' : (leafMatrix (signFlipTensor T) a).det < 0 := by rw [leafMatrix_signFlipTensor_det]; linarith
    exact (hasRankLe_signFlipTensor_iff T).mp <|
      nonConical_irred_ovaloid_closure_of_elliptic_neg (signFlipTensor T)
        (isNonConicalIrredNo4RDet_signFlipTensor hnc) hL hhell' ha' (hreg_pos a ha) hK

public theorem nonConical_irred_ovaloid_closure_of_elliptic_neg_unconditional
    (T : Tensor3 ℝ 4 4 4) (hnc : IsNonConicalIrredNo4RDet T)
    {z : Space} {L : Space →ₗ[ℝ] ℝ} (hL : L ≠ 0)
    (hell : TheoremQ.IsEllipticPoint (fun x => -(leafMatrix T x).det) z L)
    {a : Space} (ha : (leafMatrix T a).det < 0)
    (hreg : ExteriorSingularLocusRegime T a) :
    HasRankLe T 8 := by
  let f : Space → ℝ := fun x => -(leafMatrix T x).det
  have hf_cont : Continuous f := (OvaloidCorollaryD.continuous_leafMatrix_det T).neg
  have hf_scale : QuarticScaling f := fun c x => by
    have h := OvaloidCorollaryD.quarticScaling_leafMatrix_det T c x; dsimp only at h; dsimp only [f]; linarith
  have hf_poly : QuarticOnLines f := fun u v => by
    obtain ⟨p, hdeg, hev⟩ := TheoremQ.quarticOnLines_leafMatrix_det T u v
    exact ⟨-p, by simpa using hdeg, fun t => by simp [f, hev t]⟩
  have hno_prop : ¬ TheoremQ.HasProper4RLine f := by
    rw [show f = fun x => -(leafMatrix T x).det from rfl, TheoremQ.hasProper4RLine_neg_iff]; exact hnc.2.2.2.1
  have hplane : NoNonnegativePositiveLine f :=
    TheoremQ.lemmaE'_no_nonnegative_positive_line_of_elliptic_point hf_cont hf_scale hf_poly hno_prop hell hL
  have hgeneric : HasGenericTransversalLine f := by
    simpa [f, eval_detPoly] using hasGenericTransversalLine_of_irreducible (-detPoly T) (irreducible_neg hnc.1)
  have ha_pos : 0 < f a := by dsimp [f]; linarith
  cases hreg with
  | finiteExteriorZeros S hS =>
    obtain ⟨ψ, hψ⟩ := exists_supporting_hyperplane_of_no_proper4R hf_cont hf_scale hno_prop hplane hgeneric ha_pos
    have hno4r : ¬ Has4RLine f := by
      rw [TheoremQ.has4RLine_iff_hasProper4RLine_of_no_real_line hf_scale]
      · exact hno_prop
      · exact fun u v huv => no_real_line_of_support_and_conic_cover hψ
          (LinearMap.proj 0) (LinearMap.proj 1) (LinearMap.proj 2) (LinearMap.proj 3)
          (fun x h0 h1 h2 h3 => funext fun i => by fin_cases i <;> assumption) S
          (fun x hx0 hxK hnxK hfx => Or.inr (hS x hx0 hxK hnxK hfx)) u v huv
    exact ovaloid_irred_finite_exterior_zeros_hasRankLe_eight T hnc.1 hno4r hplane hgeneric ha hS
  | smoothDoubleConic h₀ u₁ u₂ u₃ hker hh₀_nn hh₀_z S hcov =>
    obtain ⟨ψ, hψ⟩ := exists_supporting_hyperplane_of_no_proper4R hf_cont hf_scale hno_prop hplane hgeneric ha_pos
    have hno4r : ¬ Has4RLine f := by
      rw [TheoremQ.has4RLine_iff_hasProper4RLine_of_no_real_line hf_scale]
      · exact hno_prop
      · exact fun u v huv => no_real_line_of_support_and_conic_cover hψ h₀ u₁ u₂ u₃ hker S
          (fun x hx0 hxK hnxK hfx => hcov x hx0 hxK hnxK (by dsimp [f] at hfx; linarith)) u v huv
    obtain ⟨φ, hφ_ne, hφ_neg⟩ := exists_strict_hyperplane_of_double_conic_and_finite_exterior_zeros
      hf_cont hf_scale hno4r hplane hgeneric ha_pos h₀ u₁ u₂ u₃ hker
      (fun x hx => by dsimp [f]; linarith [hh₀_nn x hx])
      (fun x hx hfx => hh₀_z x hx (by dsimp [f] at hfx; linarith)) S
      (fun x hx0 hxK hnxK hfx => hcov x hx0 hxK hnxK (by dsimp [f] at hfx; linarith))
    exact strict_pos_division_hyperplane_irred_hasRankLe_eight T φ hφ_ne
      (fun x hx hx0 => by have := hφ_neg x hx hx0; dsimp [f] at this; linarith) ha hnc.1
  | doubleTwistedCubic A M hAsym hAdet hMdet hind hdet =>
    exact twisted_cubic_linear_equiv_hasRankLe_eight T A M hAsym hAdet hMdet hind hdet
  | blockingDoubleLine u v huv hsing U_fin hU_open hU_ne hU_ext hU_fin =>
    rcases blocking_double_line_hasRankLe_eight_or_leafS T hnc ha u v huv hsing
        U_fin hU_open hU_ne hU_ext hU_fin with h8 | hLeafS
    · exact h8
    · rcases Div443.leafS_hasRankLe_eight_or_persistent_pfaffian_net T hLeafS with h8 | ⟨L, hL, h1, hbox⟩
      · exact h8
      · obtain ⟨hirr, hneg⟩ := irred_signChanging_left_mul T hnc.1 hnc.2.2.1 L hL
        have h8 := persistentBoxNet_to_hasRankLe_eight _ h1 hirr hneg hbox
        convert hasRankLe_mul_left L⁻¹ h8 using 1
        funext k
        simp [← Matrix.mul_assoc, Matrix.nonsing_inv_mul L (isUnit_iff_ne_zero.mpr hL)]

public theorem nonConical_irred_ovaloid_closure_unconditional
    (T : Tensor3 ℝ 4 4 4) (hnc : IsNonConicalIrredNo4RDet T)
    (hell : ∃ z L, L ≠ 0 ∧
      (TheoremQ.IsEllipticPoint (fun x => -(leafMatrix T x).det) z L ∨
       TheoremQ.IsEllipticPoint (fun x => (leafMatrix T x).det) z L))
    (hreg : ∀ U : Tensor3 ℝ 4 4 4, IsNonConicalIrredNo4RDet U →
      ∀ (z : Space) (L : Space →ₗ[ℝ] ℝ), L ≠ 0 →
      TheoremQ.IsEllipticPoint (fun x => -(leafMatrix U x).det) z L →
      ∀ a, (leafMatrix U a).det < 0 → ExteriorSingularLocusRegime U a) :
    HasRankLe T 8 := by
  obtain ⟨z, L, hL, hn | hp⟩ := hell
  · obtain ⟨_, b, _, hb⟩ := hnc.2.2.1
    exact nonConical_irred_ovaloid_closure_of_elliptic_neg_unconditional T hnc hL hn hb
      (hreg T hnc z L hL hn b hb)
  · obtain ⟨a, _, ha, _⟩ := hnc.2.2.1
    have hnc' := isNonConicalIrredNo4RDet_signFlipTensor hnc
    have he : TheoremQ.IsEllipticPoint (fun x => -(leafMatrix (signFlipTensor T) x).det) z L := by
      simpa only [leafMatrix_signFlipTensor_det, neg_neg] using hp
    have ha' : (leafMatrix (signFlipTensor T) a).det < 0 := by
      rw [leafMatrix_signFlipTensor_det]; linarith
    exact (hasRankLe_signFlipTensor_iff T).mp
      (nonConical_irred_ovaloid_closure_of_elliptic_neg_unconditional _ hnc' hL he ha'
        (hreg _ hnc' z L hL he a ha'))

end Maxrank444.Real
