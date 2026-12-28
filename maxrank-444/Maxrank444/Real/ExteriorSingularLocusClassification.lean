module

public import Maxrank444.Real.NonConicalIrredOvaloidBridge
import Maxrank444.Real.ClassicalQuarticSurfaceClassification
import Maxrank444.Real.OvaloidPointedConeSealed
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.FDeriv.Basic
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Tactic

/-!
# Exterior Singular-Locus Classification for Non-Conical Irreducible Quartics (R62 §7.1)

Proves that for every `T : Tensor3 ℝ 4 4 4` with `IsNonConicalIrredNo4RDet T` and an
elliptic point for `f = -det` (with `det a < 0`), the exterior singular locus satisfies
`ExteriorSingularLocusRegime T a` unconditionally — i.e., one of:
1. `finiteExteriorZeros` (finitely many exterior real singular rays),
2. `smoothDoubleConic` (smooth real plane conic in `ker h₀` plus finitely many exterior rays),
3. `doubleTwistedCubic` (linearly equivalent to `twistedCubicQuartic A` with `A` symmetric,
   nondegenerate, indefinite),
4. `blockingDoubleLine` (a real singular line plus an open set `U_fin` of exterior hyperplanes
   with finitely many real projective zeros).

Combined with `ClassicalQuarticSurfaceClassification.nonConical_irred_no4R_has_elliptic_point_unconditional`
and `NonConicalIrredOvaloidBridge.nonConical_irred_ovaloid_closure_of_elliptic_neg`, this seals
`nonConical_irred_no4R_hasRankLe_eight_of_theoremK` unconditionally in both
`HasClassicalSurfaceClassification` and `ExteriorSingularLocusRegime`.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real

open Matrix Set Filter Topology
open Maxrank444.Real.OvaloidPointedCone

/-! ### Section 1: Polynomial, Linear-Pullback, Ray-Cover & Sylvester Infrastructure -/

private abbrev Space3 := Fin 3 → ℝ

private theorem mvPoly_eval_finSucc_e {n : ℕ} (P : MvPolynomial (Fin (n + 1)) ℝ)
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

private theorem mvPoly_eq_zero_of_box_e : ∀ {n : ℕ} (P : MvPolynomial (Fin n) ℝ)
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
    exact mvPoly_eq_zero_of_box_e ((MvPolynomial.finSuccEquiv ℝ n P).coeff d)
      (fun i => t₀ i.succ) ε hε fun y hy => by
        let q : Polynomial ℝ := (MvPolynomial.finSuccEquiv ℝ n P).map (MvPolynomial.eval y)
        have hq : q = 0 := Polynomial.eq_zero_of_infinite_isRoot _ <|
          (Set.Ioo_infinite (show t₀ 0 - ε < t₀ 0 + ε by linarith)).mono fun x hx => by
            change Polynomial.eval x q = 0; rw [mvPoly_eval_finSucc_e]
            exact h (Fin.cons x y) fun i => Fin.cases
              (by simpa using abs_sub_lt_iff.mpr ⟨by linarith [hx.2], by linarith [hx.1]⟩) hy i
        simpa [q] using congrArg (fun p : Polynomial ℝ => p.coeff d) hq

private def linPull {m : ℕ} {K : Type*} [CommRing K] (M : Matrix (Fin m) (Fin m) K) :
    MvPolynomial (Fin m) K →ₐ[K] MvPolynomial (Fin m) K :=
  MvPolynomial.aeval fun i => ∑ j : Fin m, MvPolynomial.C (M i j) * MvPolynomial.X j

private theorem eval_linPull {m : ℕ} {K : Type*} [CommRing K]
    (M : Matrix (Fin m) (Fin m) K) (F : MvPolynomial (Fin m) K) (x : Fin m → K) :
    MvPolynomial.eval x (linPull M F) = MvPolynomial.eval (M *ᵥ x) F := by
  induction F using MvPolynomial.induction_on with
  | C r => simp [linPull]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp =>
    rw [map_mul, map_mul, map_mul, hp]; congr 1
    simp [linPull, Matrix.mulVec, dotProduct]

private theorem linPull_comp {m : ℕ} {K : Type*} [CommRing K]
    (M N : Matrix (Fin m) (Fin m) K) (F : MvPolynomial (Fin m) K) :
    linPull N (linPull M F) = linPull (M * N) F := by
  have hX (i : Fin m) :
      linPull N (linPull M (MvPolynomial.X i)) = linPull (M * N) (MvPolynomial.X i) := by
    simp only [linPull, MvPolynomial.aeval_X, map_sum, map_mul, MvPolynomial.aeval_C,
      MvPolynomial.algebraMap_eq, Matrix.mul_apply, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
  induction F using MvPolynomial.induction_on with
  | C r => simp [linPull]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp => rw [map_mul, map_mul, map_mul, hp, hX i]

private theorem linPull_one {m : ℕ} {K : Type*} [CommRing K] (F : MvPolynomial (Fin m) K) :
    linPull (1 : Matrix (Fin m) (Fin m) K) F = F := by
  induction F using MvPolynomial.induction_on with
  | C r => simp [linPull]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp => rw [map_mul, hp]; congr 1; simp [linPull, Matrix.one_apply]

private def linPullEquiv {m : ℕ} {K : Type*} [Field K]
    (M : Matrix (Fin m) (Fin m) K) (hM : M.det ≠ 0) :
    MvPolynomial (Fin m) K ≃+* MvPolynomial (Fin m) K where
  toFun := linPull M
  invFun := linPull M⁻¹
  left_inv F := by rw [linPull_comp, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM), linPull_one]
  right_inv F := by rw [linPull_comp, Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hM), linPull_one]
  map_mul' := map_mul (linPull M)
  map_add' := map_add (linPull M)

private theorem irreducible_linPull {m : ℕ} {K : Type*} [Field K]
    {M : Matrix (Fin m) (Fin m) K} (hM : M.det ≠ 0)
    {F : MvPolynomial (Fin m) K} (hF : Irreducible F) : Irreducible (linPull M F) :=
  (MulEquiv.irreducible_iff (linPullEquiv M hM).toMulEquiv).mpr hF

private theorem linPull_isHomogeneous {m : ℕ} {K : Type*} [CommRing K]
    (M : Matrix (Fin m) (Fin m) K) {F : MvPolynomial (Fin m) K} {n : ℕ}
    (hF : F.IsHomogeneous n) : (linPull M F).IsHomogeneous n := by
  have hX (i : Fin m) : (linPull M (MvPolynomial.X i)).IsHomogeneous 1 := by
    simp only [linPull, MvPolynomial.aeval_X]
    refine MvPolynomial.IsHomogeneous.sum _ _ 1 fun j _ => ?_
    simpa only [zero_add] using
      (MvPolynomial.isHomogeneous_C (Fin m) (M i j)).mul (MvPolynomial.isHomogeneous_X K j)
  rw [MvPolynomial.as_sum F, map_sum]
  refine MvPolynomial.IsHomogeneous.sum _ _ n fun d hd => ?_
  have hdeg : ∑ i ∈ d.support, d i = n := by
    have := hF (MvPolynomial.mem_support_iff.mp hd)
    simpa [Finsupp.weight_apply, Finsupp.sum] using this
  have hmon : linPull M (MvPolynomial.monomial d (F.coeff d)) =
      MvPolynomial.C (F.coeff d) * ∏ i ∈ d.support, (linPull M (MvPolynomial.X i)) ^ d i := by
    rw [MvPolynomial.monomial_eq, Finsupp.prod, map_mul, map_prod]
    have hC : linPull M (MvPolynomial.C (F.coeff d)) = MvPolynomial.C (F.coeff d) := by simp [linPull]
    rw [hC]; congr 1; exact Finset.prod_congr rfl fun i _ => map_pow _ _ _
  rw [hmon]
  have hprod : (∏ i ∈ d.support, (linPull M (MvPolynomial.X i)) ^ d i).IsHomogeneous n := by
    rw [← hdeg]
    exact MvPolynomial.IsHomogeneous.prod d.support
      (fun i => (linPull M (MvPolynomial.X i)) ^ d i) (fun i => d i)
      (fun i _ => by simpa using (hX i).pow (d i))
  simpa only [zero_add] using (MvPolynomial.isHomogeneous_C (Fin m) (F.coeff d)).mul hprod

private theorem map_linPull_ofReal {m : ℕ} (M : Matrix (Fin m) (Fin m) ℝ)
    (F : MvPolynomial (Fin m) ℝ) :
    (linPull M F).map Complex.ofRealHom =
      linPull (M.map Complex.ofRealHom) (F.map Complex.ofRealHom) := by
  induction F using MvPolynomial.induction_on with
  | C r => simp [linPull]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp =>
    rw [map_mul, map_mul, map_mul, map_mul, hp]; congr 1
    simp [linPull, Matrix.map_apply]

private theorem isHomogeneous_of_mul_m {m : ℕ} {K : Type*} [Field K]
    {p q : MvPolynomial (Fin m) K} {n : ℕ}
    (h : (p * q).IsHomogeneous n) (hne : p * q ≠ 0) :
    p.IsHomogeneous p.totalDegree ∧ q.IsHomogeneous q.totalDegree ∧
      p.totalDegree + q.totalDegree = n := by
  have hfw (d : Fin m →₀ ℕ) : Finsupp.degree d = Finsupp.weight (1 : Fin m → ℕ) d := by
    simp [Finsupp.degree, Finsupp.weight_apply, Finsupp.sum]; rfl
  have hce (a b : MvPolynomial (Fin m) K) (d₁ d₂ : ℕ)
      (hext : (∀ s ∈ a.support, Finsupp.degree s ≤ d₁) ∧ (∀ t ∈ b.support, Finsupp.degree t ≤ d₂) ∨
              (∀ s ∈ a.support, d₁ ≤ Finsupp.degree s) ∧ (∀ t ∈ b.support, d₂ ≤ Finsupp.degree t)) :
      MvPolynomial.homogeneousComponent (d₁ + d₂) (a * b) =
        MvPolynomial.homogeneousComponent d₁ a * MvPolynomial.homogeneousComponent d₂ b := by
    ext d; rw [MvPolynomial.coeff_homogeneousComponent]
    by_cases hd : Finsupp.degree d = d₁ + d₂
    · rw [ite_eq_left_iff.mpr (fun h0 => absurd hd h0), MvPolynomial.coeff_mul, MvPolynomial.coeff_mul]
      refine Finset.sum_congr rfl fun x hx => ?_
      have hx_deg : Finsupp.degree x.1 + Finsupp.degree x.2 = d₁ + d₂ := by
        rw [← map_add, Finset.mem_antidiagonal.mp hx, hd]
      rw [MvPolynomial.coeff_homogeneousComponent, MvPolynomial.coeff_homogeneousComponent]
      by_cases h1 : Finsupp.degree x.1 = d₁
      · have h2 : Finsupp.degree x.2 = d₂ := by omega
        simp [h1, h2]
      · by_cases hx1 : x.1 ∈ a.support
        · by_cases hx2 : x.2 ∈ b.support
          · exfalso
            rcases hext with ⟨ha, hb⟩ | ⟨ha, hb⟩ <;>
              [have := ha x.1 hx1; have := ha x.1 hx1] <;>
              have := hb x.2 hx2 <;> omega
          · simp [MvPolynomial.notMem_support_iff.mp hx2]
        · simp [MvPolynomial.notMem_support_iff.mp hx1]
    · rw [ite_eq_right_iff.mpr (fun h0 => absurd h0 hd)]
      exact (((MvPolynomial.homogeneousComponent_isHomogeneous d₁ a).mul
        (MvPolynomial.homogeneousComponent_isHomogeneous d₂ b)).coeff_eq_zero hd).symm
  have hhc_ne (a : MvPolynomial (Fin m) K) {d : Fin m →₀ ℕ} (hd : d ∈ a.support) :
      MvPolynomial.homogeneousComponent (Finsupp.degree d) a ≠ 0 := fun h0 => by
    have hc := congrArg (fun f : MvPolynomial (Fin m) K => f.coeff d) h0
    simp [MvPolynomial.coeff_homogeneousComponent] at hc
    exact (MvPolynomial.mem_support_iff.mp hd) hc
  have hp : p.support.Nonempty := MvPolynomial.support_nonempty.mpr (left_ne_zero_of_mul hne)
  have hq : q.support.Nonempty := MvPolynomial.support_nonempty.mpr (right_ne_zero_of_mul hne)
  obtain ⟨d₁, hd₁, hsup₁⟩ := Finset.exists_mem_eq_sup p.support hp Finsupp.degree
  obtain ⟨d₂, hd₂, hsup₂⟩ := Finset.exists_mem_eq_sup q.support hq Finsupp.degree
  have hdeg₁ : Finsupp.degree d₁ = p.totalDegree := hsup₁.symm
  have hdeg₂ : Finsupp.degree d₂ = q.totalDegree := hsup₂.symm
  obtain ⟨e₁, he₁, hmin₁⟩ := Finset.exists_min_image p.support Finsupp.degree hp
  obtain ⟨e₂, he₂, hmin₂⟩ := Finset.exists_min_image q.support Finsupp.degree hq
  have hM_ne : MvPolynomial.homogeneousComponent (p.totalDegree + q.totalDegree) (p * q) ≠ 0 := by
    rw [hce p q p.totalDegree q.totalDegree
      (Or.inl ⟨fun _ hs => MvPolynomial.le_totalDegree hs, fun _ ht => MvPolynomial.le_totalDegree ht⟩)]
    exact mul_ne_zero (hdeg₁ ▸ hhc_ne p hd₁) (hdeg₂ ▸ hhc_ne q hd₂)
  have hm_ne : MvPolynomial.homogeneousComponent (Finsupp.degree e₁ + Finsupp.degree e₂) (p * q) ≠ 0 := by
    rw [hce p q _ _ (Or.inr ⟨hmin₁, hmin₂⟩)]
    exact mul_ne_zero (hhc_ne p he₁) (hhc_ne q he₂)
  have hcomp_eq (k : ℕ) (hk : MvPolynomial.homogeneousComponent k (p * q) ≠ 0) : k = n := by
    by_contra hne_k
    exact hk (MvPolynomial.homogeneousComponent_eq_zero' k (p * q) fun d hd => by
      have hdn : Finsupp.degree d = n := by
        by_contra hdn; exact (MvPolynomial.mem_support_iff.mp hd) (h.coeff_eq_zero hdn)
      rw [hdn]; exact Ne.symm hne_k)
  have hMn : p.totalDegree + q.totalDegree = n := hcomp_eq _ hM_ne
  have hmn : Finsupp.degree e₁ + Finsupp.degree e₂ = n := hcomp_eq _ hm_ne
  have hm1_le : Finsupp.degree e₁ ≤ p.totalDegree := hdeg₁ ▸ hmin₁ d₁ hd₁
  have hm2_le : Finsupp.degree e₂ ≤ q.totalDegree := hdeg₂ ▸ hmin₂ d₂ hd₂
  refine ⟨fun d hd => ?_, fun d hd => ?_, hMn⟩
  · have hm : d ∈ p.support := MvPolynomial.mem_support_iff.mpr hd
    change Finsupp.weight (1 : Fin m → ℕ) d = p.totalDegree
    rw [← hfw]
    have hle : Finsupp.degree d ≤ p.totalDegree := MvPolynomial.le_totalDegree hm
    have hge := hmin₁ d hm; omega
  · have hm : d ∈ q.support := MvPolynomial.mem_support_iff.mpr hd
    change Finsupp.weight (1 : Fin m → ℕ) d = q.totalDegree
    rw [← hfw]
    have hle : Finsupp.degree d ≤ q.totalDegree := MvPolynomial.le_totalDegree hm
    have hge := hmin₂ d hm; omega

private theorem hasFDerivAt_eval_mvPoly_m {m : ℕ} (F : MvPolynomial (Fin m) ℝ) (x : Fin m → ℝ) :
    HasFDerivAt (fun y : Fin m → ℝ => MvPolynomial.eval y F)
      (∑ i : Fin m, MvPolynomial.eval x (MvPolynomial.pderiv i F) •
        ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin m => ℝ) i) x := by
  induction F using MvPolynomial.induction_on with
  | C a =>
    simp only [MvPolynomial.eval_C, MvPolynomial.pderiv_C, map_zero, zero_smul, Finset.sum_const_zero]
    exact hasFDerivAt_const a x
  | add p q hp hq =>
    simp only [map_add, add_smul, Finset.sum_add_distrib]
    exact hp.add hq
  | mul_X p j hp =>
    simp only [map_mul, MvPolynomial.eval_X, MvPolynomial.pderiv_mul, MvPolynomial.pderiv_X,
      map_add, Pi.single_apply]
    have hmul := hp.mul (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin m => ℝ) j).hasFDerivAt (x := x)
    convert hmul using 1
    · funext y; rfl
    · apply ContinuousLinearMap.ext; intro v
      simp only [FunLike.coe_sum, Finset.sum_apply, add_apply, smul_apply,
        ContinuousLinearMap.proj_apply, smul_eq_mul, add_mul, Finset.sum_add_distrib]
      rw [add_comm]
      congr 1
      · rw [Finset.sum_eq_single j]
        · simp [mul_comm]
        · intro i _ hij; simp [hij.symm]
        · intro h; exact absurd (Finset.mem_univ j) h
      · rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => by ring

private theorem continuous_eval_mvPoly_m {m : ℕ} (F : MvPolynomial (Fin m) ℝ) :
    Continuous (fun y : Fin m → ℝ => MvPolynomial.eval y F) :=
  continuous_iff_continuousAt.mpr fun x => (hasFDerivAt_eval_mvPoly_m F x).continuousAt

private theorem fderiv_eval_eq_zero_iff_pderiv {m : ℕ} (F : MvPolynomial (Fin m) ℝ) (x : Fin m → ℝ) :
    fderiv ℝ (fun y : Fin m → ℝ => MvPolynomial.eval y F) x = 0 ↔
      ∀ i : Fin m, MvPolynomial.eval x (MvPolynomial.pderiv i F) = 0 := by
  rw [(hasFDerivAt_eval_mvPoly_m F x).fderiv]
  constructor
  · intro h i
    have hi := congrArg (fun L : (Fin m → ℝ) →L[ℝ] ℝ => L (Pi.single i 1)) h
    simp only [FunLike.coe_sum, Finset.sum_apply, smul_apply,
      ContinuousLinearMap.proj_apply, smul_eq_mul, zero_apply] at hi
    rw [Finset.sum_eq_single i] at hi
    · simpa using hi
    · intro j _ hji; simp [Pi.single_eq_of_ne hji]
    · intro hm; exact absurd (Finset.mem_univ i) hm
  · intro h; simp [h]

private theorem fderiv_eval_linPull_eq_zero_iff {m : ℕ} {M : Matrix (Fin m) (Fin m) ℝ}
    (hM : M.det ≠ 0) (F : MvPolynomial (Fin m) ℝ) (x : Fin m → ℝ) :
    fderiv ℝ (fun y => MvPolynomial.eval y (linPull M F)) x = 0 ↔
      fderiv ℝ (fun y => MvPolynomial.eval y F) (M *ᵥ x) = 0 := by
  let L : (Fin m → ℝ) →L[ℝ] (Fin m → ℝ) := M.mulVecLin.toContinuousLinearMap
  have hcomp : (fun y => MvPolynomial.eval y (linPull M F)) = (fun y => MvPolynomial.eval y F) ∘ L :=
    funext fun y => eval_linPull M F y
  have hd : HasFDerivAt ((fun y => MvPolynomial.eval y F) ∘ L)
      ((fderiv ℝ (fun y => MvPolynomial.eval y F) (L x)).comp L) x :=
    (hasFDerivAt_eval_mvPoly_m F (L x)).differentiableAt.hasFDerivAt.comp x L.hasFDerivAt
  rw [hcomp, hd.fderiv]
  constructor
  · intro h; apply ContinuousLinearMap.ext; intro v
    have hv := congrArg (fun T : (Fin m → ℝ) →L[ℝ] ℝ => T (M⁻¹ *ᵥ v)) h
    change fderiv ℝ (fun y => MvPolynomial.eval y F) (M *ᵥ x) (M *ᵥ (M⁻¹ *ᵥ v)) = 0 at hv
    rwa [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM),
      Matrix.one_mulVec] at hv
  · intro h; rw [show L x = M *ᵥ x from rfl, h]; simp

private theorem isHomogeneous_pderiv_m {m : ℕ} {K : Type*} [CommRing K]
    {F : MvPolynomial (Fin m) K} {n : ℕ} (hF : F.IsHomogeneous (n + 1)) (i : Fin m) :
    (MvPolynomial.pderiv i F).IsHomogeneous n := by
  intro d hd
  have h1 : (MvPolynomial.pderiv i F).coeff d = F.coeff (d + Finsupp.single i 1) * ((d i + 1 : ℕ) : K) := by
    rw [MvPolynomial.coeff_pderiv]; norm_cast
  have hne : F.coeff (d + Finsupp.single i 1) ≠ 0 := fun h0 => hd (by rw [h1, h0, zero_mul])
  have hw := hF hne
  have hs1 : Finsupp.weight (1 : Fin m → ℕ) (Finsupp.single i 1) = 1 := by
    simp [Finsupp.weight_apply]
  rw [map_add, hs1] at hw
  omega

private theorem coeff_X_mul_m {m : ℕ} {K : Type*} [CommRing K] (i : Fin m)
    (P : MvPolynomial (Fin m) K) (d : Fin m →₀ ℕ) :
    (MvPolynomial.X i * P).coeff d = if d i = 0 then 0 else P.coeff (d - Finsupp.single i 1) := by
  rw [MvPolynomial.coeff_mul]
  split_ifs with h0
  · refine Finset.sum_eq_zero fun x hx => ?_
    rw [MvPolynomial.coeff_X]
    split_ifs with hx1
    · exfalso
      have hsum := congrFun (congrArg DFunLike.coe (Finset.mem_antidiagonal.mp hx)) i
      have h1 : x.1 i = 1 := by rw [← hx1]; simp
      simp [h1, h0] at hsum
    · simp
  · have hpair : (Finsupp.single i 1, d - Finsupp.single i 1) ∈ Finset.antidiagonal d := by
      rw [Finset.mem_antidiagonal]; ext j; by_cases hj : j = i
      · subst hj; simp; omega
      · simp [Finsupp.single_eq_of_ne hj]
    rw [Finset.sum_eq_single (Finsupp.single i 1, d - Finsupp.single i 1)]
    · simp [MvPolynomial.coeff_X]
    · intro x hx hne
      rw [MvPolynomial.coeff_X]
      split_ifs with hx1
      · exfalso; apply hne; apply Prod.ext hx1.symm
        have hsum := Finset.mem_antidiagonal.mp hx
        ext j; have hj := congrFun (congrArg DFunLike.coe hsum) j
        by_cases hji : j = i
        · subst hji; simp [← hx1] at hj ⊢; omega
        · simp [← hx1, Finsupp.single_eq_of_ne hji] at hj ⊢; omega
      · simp
    · intro hm; exact absurd hpair hm

private theorem euler_identity_m {m : ℕ} (F : MvPolynomial (Fin m) ℝ) {n : ℕ}
    (hF : F.IsHomogeneous n) :
    ∑ i : Fin m, MvPolynomial.X i * MvPolynomial.pderiv i F = MvPolynomial.C (n : ℝ) * F := by
  ext d
  rw [MvPolynomial.coeff_sum, MvPolynomial.coeff_C_mul]
  have hterm (i : Fin m) :
      (MvPolynomial.X i * MvPolynomial.pderiv i F).coeff d = (d i : ℝ) * F.coeff d := by
    rw [coeff_X_mul_m]
    split_ifs with h0
    · simp [h0]
    · rw [MvPolynomial.coeff_pderiv]
      have hsub : d - Finsupp.single i 1 + Finsupp.single i 1 = d := by
        ext j; by_cases hj : j = i
        · subst hj; simp; omega
        · simp [Finsupp.single_eq_of_ne hj]
      have hval : (((d - Finsupp.single i 1 : Fin m →₀ ℕ) i : ℕ) : ℝ) + 1 = (d i : ℝ) := by
        simp only [Finsupp.tsub_apply, Finsupp.single_eq_same]
        rw [Nat.cast_sub (Nat.one_le_iff_ne_zero.mpr h0)]; simp
      rw [hsub, hval, mul_comm]
  simp_rw [hterm, ← Finset.sum_mul]
  by_cases hc : F.coeff d = 0
  · simp [hc]
  · congr 1
    have hw := hF hc
    simp only [Finsupp.weight_apply, Finsupp.sum, Pi.one_apply, smul_eq_mul, mul_one] at hw
    have hsum : ∑ i : Fin m, d i = n := by
      rw [← Finset.sum_subset (Finset.subset_univ d.support) (fun i _ hi => by
        simpa [Finsupp.mem_support_iff] using hi)]
      exact hw
    exact_mod_cast hsum

private theorem X_dvd_of_eval_zero_m {m : ℕ} (k : Fin m) (F : MvPolynomial (Fin m) ℝ)
    (hvan : ∀ x : Fin m → ℝ, x k = 0 → MvPolynomial.eval x F = 0) :
    MvPolynomial.X k ∣ F := by
  let kill : MvPolynomial (Fin m) ℝ →ₐ[ℝ] MvPolynomial (Fin m) ℝ :=
    MvPolynomial.aeval (fun i => if i = k then (0 : MvPolynomial (Fin m) ℝ) else MvPolynomial.X i)
  have hkill_X (i : Fin m) : kill (MvPolynomial.X i) = if i = k then 0 else MvPolynomial.X i :=
    MvPolynomial.aeval_X _ i
  have hF0_ev (P : MvPolynomial (Fin m) ℝ) (x : Fin m → ℝ) :
      MvPolynomial.eval x (kill P) = MvPolynomial.eval (Function.update x k 0) P := by
    induction P using MvPolynomial.induction_on with
    | C r => simp [kill]
    | add p q hp hq => rw [map_add, map_add, map_add, hp, hq]
    | mul_X p i hp =>
      rw [map_mul, map_mul, map_mul, hp]; congr 1
      rw [hkill_X i]
      by_cases hi : i = k
      · subst hi; simp
      · simp [hi]
  have hcoeff : ∀ d ∈ F.support, 1 ≤ d k := fun d hd => by
    by_contra hlt; have hdk : d k = 0 := by omega
    let F0 : MvPolynomial (Fin m) ℝ := kill F
    have hF0_zero : F0 = 0 := mvPoly_eq_zero_of_box_e F0 0 1 one_pos fun x _ => by
      rw [hF0_ev F x]; exact hvan _ (by simp)
    have hF0_coeff : F0.coeff d = F.coeff d := by
      have hF0_sum : F0 = ∑ e ∈ F.support.filter (fun e => e k = 0),
          MvPolynomial.monomial e (F.coeff e) := by
        dsimp [F0]; conv_lhs => rw [MvPolynomial.as_sum F, map_sum]
        rw [Finset.sum_filter]; refine Finset.sum_congr rfl fun e _ => ?_
        rw [MvPolynomial.monomial_eq, Finsupp.prod, map_mul, map_prod]
        have hC : kill (MvPolynomial.C (F.coeff e)) = MvPolynomial.C (F.coeff e) := by
          simp [kill]
        rw [hC]
        split_ifs with hek
        · congr 1; refine Finset.prod_congr rfl fun i hi => ?_
          have hik : i ≠ k := fun h => by subst h; exact Finsupp.mem_support_iff.mp hi hek
          rw [map_pow, hkill_X i, ite_eq_right_iff.mpr (fun h => absurd h hik)]
        · have hkmem : k ∈ e.support := Finsupp.mem_support_iff.mpr hek
          rw [← Finset.mul_prod_erase _ _ hkmem, map_pow, hkill_X k, ite_eq_left_iff.mpr (fun h => absurd rfl h),
            zero_pow hek, zero_mul, mul_zero]
      rw [hF0_sum, MvPolynomial.coeff_sum, Finset.sum_eq_single d]
      · simp
      · intro e _ hed; simp [MvPolynomial.coeff_monomial, hed]
      · intro hdm; exact absurd (Finset.mem_filter.mpr ⟨hd, hdk⟩) hdm
    rw [hF0_zero, AddMonoidAlgebra.coeff_zero] at hF0_coeff
    exact MvPolynomial.mem_support_iff.mp hd hF0_coeff.symm
  refine ⟨∑ d ∈ F.support, MvPolynomial.monomial (d - Finsupp.single k 1) (F.coeff d), ?_⟩
  conv_lhs => rw [MvPolynomial.as_sum F]
  rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun d hd => ?_
  rw [MvPolynomial.X, MvPolynomial.monomial_mul_monomial, one_mul]
  have hd_eq : Finsupp.single k 1 + (d - Finsupp.single k 1) = d := by
    ext i; by_cases hi : i = k
    · subst hi; simp; have := hcoeff d hd; omega
    · simp [Finsupp.single_eq_of_ne hi]
  rw [hd_eq]

/-- A set `S ⊆ Fin m → ℝ` has a finite projective ray cover. -/
private def HasFiniteRayCoverM {m : ℕ} (S : Set (Fin m → ℝ)) : Prop :=
  ∃ F : Finset (Fin m → ℝ), ∀ x ∈ S, x ≠ 0 → ∃ p ∈ F, ∃ c : ℝ, x = c • p

private theorem hasFiniteRayCoverM_mono {m : ℕ} {S T : Set (Fin m → ℝ)}
    (hsub : S ⊆ T) (hT : HasFiniteRayCoverM T) : HasFiniteRayCoverM S :=
  let ⟨F, hF⟩ := hT; ⟨F, fun x hx => hF x (hsub hx)⟩

private theorem hasFiniteRayCoverM_union {m : ℕ} {S T : Set (Fin m → ℝ)}
    (hS : HasFiniteRayCoverM S) (hT : HasFiniteRayCoverM T) :
    HasFiniteRayCoverM (S ∪ T) := by
  classical
  obtain ⟨F₁, hF₁⟩ := hS; obtain ⟨F₂, hF₂⟩ := hT
  refine ⟨F₁ ∪ F₂, fun x hx hx0 => ?_⟩
  rcases hx with h1 | h2
  · obtain ⟨p, hp, c, hc⟩ := hF₁ x h1 hx0; exact ⟨p, Finset.mem_union_left _ hp, c, hc⟩
  · obtain ⟨p, hp, c, hc⟩ := hF₂ x h2 hx0; exact ⟨p, Finset.mem_union_right _ hp, c, hc⟩

private theorem hasFiniteRayCoverM_biUnion {m : ℕ} {ι : Type*} (I : Finset ι)
    (S : ι → Set (Fin m → ℝ)) (hS : ∀ i ∈ I, HasFiniteRayCoverM (S i)) :
    HasFiniteRayCoverM (⋃ i ∈ I, S i) := by
  classical
  induction I using Finset.induction_on with
  | empty => exact ⟨∅, fun x hx => by simp at hx⟩
  | @insert a I ha ih =>
    rw [Finset.set_biUnion_insert]
    exact hasFiniteRayCoverM_union (hS a (Finset.mem_insert_self a I))
      (ih fun i hi => hS i (Finset.mem_insert_of_mem hi))

private theorem hasFiniteRayCoverM_sdiff_iff {m : ℕ} {S T : Set (Fin m → ℝ)}
    (hT : HasFiniteRayCoverM T) :
    HasFiniteRayCoverM (S \ T) ↔ HasFiniteRayCoverM S :=
  ⟨fun h => hasFiniteRayCoverM_mono (fun x hx => by by_cases ht : x ∈ T; exact Or.inr ht; exact Or.inl ⟨hx, ht⟩)
      (hasFiniteRayCoverM_union h hT),
   hasFiniteRayCoverM_mono sdiff_subset⟩

private theorem hasFiniteRayCoverM_image_mulVec {m : ℕ} {M : Matrix (Fin m) (Fin m) ℝ}
    (hM : M.det ≠ 0) {S : Set (Fin m → ℝ)} :
    HasFiniteRayCoverM ((fun x => M *ᵥ x) '' S) ↔ HasFiniteRayCoverM S := by
  classical
  constructor
  · rintro ⟨F, hF⟩
    refine ⟨F.image (fun p => M⁻¹ *ᵥ p), fun x hx hx0 => ?_⟩
    have hMx0 : M *ᵥ x ≠ 0 := fun h0 => hx0 (Matrix.mulVec_injective_of_det_ne_zero hM (by simpa using h0))
    obtain ⟨p, hp, c, hc⟩ := hF (M *ᵥ x) ⟨x, hx, rfl⟩ hMx0
    refine ⟨M⁻¹ *ᵥ p, Finset.mem_image_of_mem _ hp, c, ?_⟩
    have h1 := congrArg (fun v => M⁻¹ *ᵥ v) hc
    rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hM),
      Matrix.one_mulVec, Matrix.mulVec_smul] at h1
    exact h1
  · rintro ⟨F, hF⟩
    refine ⟨F.image (fun p => M *ᵥ p), ?_⟩
    rintro _ ⟨x, hx, rfl⟩ hMx0
    have hx0 : x ≠ 0 := fun h0 => hMx0 (by simp [h0])
    obtain ⟨p, hp, c, rfl⟩ := hF x hx hx0
    exact ⟨M *ᵥ p, Finset.mem_image_of_mem _ hp, c, Matrix.mulVec_smul M c p⟩

/-- `7 × 7` Sylvester matrix of a degree-≤-4 polynomial `g` and its derivative `g'`. -/
private def sylvesterMat4 (g : Polynomial ℝ) : Matrix (Fin 7) (Fin 7) ℝ :=
  let c0 := g.coeff 0; let c1 := g.coeff 1; let c2 := g.coeff 2
  let c3 := g.coeff 3; let c4 := g.coeff 4
  !![c4, c3, c2, c1, c0, 0, 0;
     0, c4, c3, c2, c1, c0, 0;
     0, 0, c4, c3, c2, c1, c0;
     4 * c4, 3 * c3, 2 * c2, c1, 0, 0, 0;
     0, 4 * c4, 3 * c3, 2 * c2, c1, 0, 0;
     0, 0, 4 * c4, 3 * c3, 2 * c2, c1, 0;
     0, 0, 0, 4 * c4, 3 * c3, 2 * c2, c1]

private theorem sylvesterMat4_det_eq_zero_of_common_root {g : Polynomial ℝ} (hg : g.natDegree ≤ 4)
    {α : ℂ} (h1 : (g.map Complex.ofRealHom).eval α = 0)
    (h2 : (g.derivative.map Complex.ofRealHom).eval α = 0) :
    (sylvesterMat4 g).det = 0 := by
  have hg_lt : (g.map Complex.ofRealHom).natDegree < 5 :=
    lt_of_le_of_lt Polynomial.natDegree_map_le (by omega)
  have hg_sum : (g.map Complex.ofRealHom).eval α =
      (g.coeff 4 : ℂ) * α ^ 4 + (g.coeff 3 : ℂ) * α ^ 3 + (g.coeff 2 : ℂ) * α ^ 2 +
      (g.coeff 1 : ℂ) * α + (g.coeff 0 : ℂ) := by
    rw [Polynomial.eval_eq_sum_range' hg_lt]
    simp [Finset.sum_range_succ]; ring
  have hd_deg : g.derivative.natDegree ≤ 3 := by
    by_cases h0 : g.natDegree = 0
    · rw [Polynomial.eq_C_of_natDegree_eq_zero h0, Polynomial.derivative_C]; simp
    · have := Polynomial.natDegree_derivative_lt (p := g) h0; omega
  have hd_lt : (g.derivative.map Complex.ofRealHom).natDegree < 4 :=
    lt_of_le_of_lt Polynomial.natDegree_map_le (by omega)
  have hd_sum : (g.derivative.map Complex.ofRealHom).eval α =
      4 * (g.coeff 4 : ℂ) * α ^ 3 + 3 * (g.coeff 3 : ℂ) * α ^ 2 +
      2 * (g.coeff 2 : ℂ) * α + (g.coeff 1 : ℂ) := by
    rw [Polynomial.eval_eq_sum_range' hd_lt]
    simp [Finset.sum_range_succ, Polynomial.coeff_derivative]; ring
  rw [hg_sum] at h1; rw [hd_sum] at h2
  let Mℂ : Matrix (Fin 7) (Fin 7) ℂ := (sylvesterMat4 g).map Complex.ofRealHom
  let v : Fin 7 → ℂ := ![α ^ 6, α ^ 5, α ^ 4, α ^ 3, α ^ 2, α, 1]
  have hv_ne : v ≠ 0 := fun h0 => one_ne_zero (congrFun h0 6)
  have hMv : Mℂ *ᵥ v = 0 := by
    ext i; fin_cases i <;>
      simp [Mℂ, sylvesterMat4, v, Matrix.mulVec, dotProduct, Fin.sum_univ_succ]
    · linear_combination α ^ 2 * h1
    · linear_combination α * h1
    · linear_combination h1
    · linear_combination α ^ 3 * h2
    · linear_combination α ^ 2 * h2
    · linear_combination α * h2
    · linear_combination h2
  have hdetC : Mℂ.det = 0 := Matrix.exists_mulVec_eq_zero_iff.mp ⟨v, hv_ne, hMv⟩
  have hmap : ((sylvesterMat4 g).det : ℂ) = Mℂ.det :=
    RingHom.map_det Complex.ofRealHom (sylvesterMat4 g)
  exact Complex.ofReal_eq_zero.mp (hmap.trans hdetC)

private theorem sylvesterMat4_det_ne_zero_of_coprime {g : Polynomial ℝ}
    (hdeg : g.natDegree = 4) (hcop : IsCoprime g g.derivative) :
    (sylvesterMat4 g).det ≠ 0 := by
  intro hdet
  rw [← Matrix.det_transpose] at hdet
  obtain ⟨w, hw_ne, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
  let P : Polynomial ℝ := Polynomial.C (w 0) * Polynomial.X ^ 2 +
    Polynomial.C (w 1) * Polynomial.X + Polynomial.C (w 2)
  let Q : Polynomial ℝ := Polynomial.C (w 3) * Polynomial.X ^ 3 +
    Polynomial.C (w 4) * Polynomial.X ^ 2 + Polynomial.C (w 5) * Polynomial.X + Polynomial.C (w 6)
  have hg_eq : g = Polynomial.C (g.coeff 4) * Polynomial.X ^ 4 +
      Polynomial.C (g.coeff 3) * Polynomial.X ^ 3 + Polynomial.C (g.coeff 2) * Polynomial.X ^ 2 +
      Polynomial.C (g.coeff 1) * Polynomial.X + Polynomial.C (g.coeff 0) := by
    rw [Polynomial.as_sum_range' g 5 (by omega)]
    simp [Finset.sum_range_succ, ← Polynomial.C_mul_X_pow_eq_monomial]; ring
  have hd_eq : g.derivative = Polynomial.C (4 * g.coeff 4) * Polynomial.X ^ 3 +
      Polynomial.C (3 * g.coeff 3) * Polynomial.X ^ 2 + Polynomial.C (2 * g.coeff 2) * Polynomial.X +
      Polynomial.C (g.coeff 1) := by
    conv_lhs => rw [hg_eq]
    simp [map_mul, map_ofNat]; ring
  have hrow (j : Fin 7) : ((sylvesterMat4 g)ᵀ *ᵥ w) j = 0 := congrFun hker j
  have h0 := hrow 0; have h1 := hrow 1; have h2 := hrow 2; have h3 := hrow 3
  have h4 := hrow 4; have h5 := hrow 5; have h6 := hrow 6
  simp [sylvesterMat4, Matrix.mulVec, dotProduct, Fin.sum_univ_succ] at h0 h1 h2 h3 h4 h5 h6
  have hPQ : P * g + Q * g.derivative = 0 := by
    rw [hd_eq]
    conv_lhs => arg 1; arg 2; rw [hg_eq]
    dsimp only [P, Q]
    have hcoeff_eq :
        (Polynomial.C (w 0) * Polynomial.X ^ 2 + Polynomial.C (w 1) * Polynomial.X + Polynomial.C (w 2)) *
          (Polynomial.C (g.coeff 4) * Polynomial.X ^ 4 + Polynomial.C (g.coeff 3) * Polynomial.X ^ 3 +
            Polynomial.C (g.coeff 2) * Polynomial.X ^ 2 + Polynomial.C (g.coeff 1) * Polynomial.X +
            Polynomial.C (g.coeff 0)) +
        (Polynomial.C (w 3) * Polynomial.X ^ 3 + Polynomial.C (w 4) * Polynomial.X ^ 2 +
          Polynomial.C (w 5) * Polynomial.X + Polynomial.C (w 6)) *
          (Polynomial.C (4 * g.coeff 4) * Polynomial.X ^ 3 + Polynomial.C (3 * g.coeff 3) * Polynomial.X ^ 2 +
            Polynomial.C (2 * g.coeff 2) * Polynomial.X + Polynomial.C (g.coeff 1)) =
        Polynomial.C (w 0 * g.coeff 4 + w 3 * (4 * g.coeff 4)) * Polynomial.X ^ 6 +
        Polynomial.C (w 0 * g.coeff 3 + w 1 * g.coeff 4 + w 3 * (3 * g.coeff 3) + w 4 * (4 * g.coeff 4)) * Polynomial.X ^ 5 +
        Polynomial.C (w 0 * g.coeff 2 + w 1 * g.coeff 3 + w 2 * g.coeff 4 + w 3 * (2 * g.coeff 2) + w 4 * (3 * g.coeff 3) + w 5 * (4 * g.coeff 4)) * Polynomial.X ^ 4 +
        Polynomial.C (w 0 * g.coeff 1 + w 1 * g.coeff 2 + w 2 * g.coeff 3 + w 3 * g.coeff 1 + w 4 * (2 * g.coeff 2) + w 5 * (3 * g.coeff 3) + w 6 * (4 * g.coeff 4)) * Polynomial.X ^ 3 +
        Polynomial.C (w 0 * g.coeff 0 + w 1 * g.coeff 1 + w 2 * g.coeff 2 + w 4 * g.coeff 1 + w 5 * (2 * g.coeff 2) + w 6 * (3 * g.coeff 3)) * Polynomial.X ^ 2 +
        Polynomial.C (w 1 * g.coeff 0 + w 2 * g.coeff 1 + w 5 * g.coeff 1 + w 6 * (2 * g.coeff 2)) * Polynomial.X +
        Polynomial.C (w 2 * g.coeff 0 + w 6 * g.coeff 1) := by
      simp only [Polynomial.C_add, Polynomial.C_mul, Polynomial.C_ofNat]; ring
    rw [hcoeff_eq]
    rw [show w 0 * g.coeff 4 + w 3 * (4 * g.coeff 4) = 0 by linear_combination h0,
        show w 0 * g.coeff 3 + w 1 * g.coeff 4 + w 3 * (3 * g.coeff 3) + w 4 * (4 * g.coeff 4) = 0 by linear_combination h1,
        show w 0 * g.coeff 2 + w 1 * g.coeff 3 + w 2 * g.coeff 4 + w 3 * (2 * g.coeff 2) + w 4 * (3 * g.coeff 3) + w 5 * (4 * g.coeff 4) = 0 by linear_combination h2,
        show w 0 * g.coeff 1 + w 1 * g.coeff 2 + w 2 * g.coeff 3 + w 3 * g.coeff 1 + w 4 * (2 * g.coeff 2) + w 5 * (3 * g.coeff 3) + w 6 * (4 * g.coeff 4) = 0 by linear_combination h3,
        show w 0 * g.coeff 0 + w 1 * g.coeff 1 + w 2 * g.coeff 2 + w 4 * g.coeff 1 + w 5 * (2 * g.coeff 2) + w 6 * (3 * g.coeff 3) = 0 by linear_combination h4,
        show w 1 * g.coeff 0 + w 2 * g.coeff 1 + w 5 * g.coeff 1 + w 6 * (2 * g.coeff 2) = 0 by linear_combination h5,
        show w 2 * g.coeff 0 + w 6 * g.coeff 1 = 0 by linear_combination h6]
    simp
  have hg_dvd_Q : g ∣ Q := hcop.dvd_of_dvd_mul_right ⟨-P, by linear_combination hPQ⟩
  have hQ_deg : Q.natDegree ≤ 3 := by
    dsimp [Q]
    refine (Polynomial.natDegree_add_le _ _).trans (max_le ?_ (by simp))
    refine (Polynomial.natDegree_add_le _ _).trans (max_le ?_ ((Polynomial.natDegree_C_mul_le _ _).trans (by simp)))
    refine (Polynomial.natDegree_add_le _ _).trans (max_le
      ((Polynomial.natDegree_C_mul_le _ _).trans (by simp))
      ((Polynomial.natDegree_C_mul_le _ _).trans (by simp)))
  have hQ0 : Q = 0 := by
    by_contra hne; have := Polynomial.natDegree_le_of_dvd hg_dvd_Q hne; omega
  have hg_ne : g ≠ 0 := fun h0 => by rw [h0] at hdeg; simp at hdeg
  have hP0 : P = 0 := (mul_eq_zero.mp (by simpa [hQ0] using hPQ)).resolve_right hg_ne
  apply hw_ne; ext i; fin_cases i
  · have := congrArg (fun p : Polynomial ℝ => p.coeff 2) hP0; simpa [P] using this
  · have := congrArg (fun p : Polynomial ℝ => p.coeff 1) hP0; simpa [P] using this
  · have := congrArg (fun p : Polynomial ℝ => p.coeff 0) hP0; simpa [P] using this
  · have := congrArg (fun p : Polynomial ℝ => p.coeff 3) hQ0; simpa [Q] using this
  · have := congrArg (fun p : Polynomial ℝ => p.coeff 2) hQ0; simpa [Q] using this
  · have := congrArg (fun p : Polynomial ℝ => p.coeff 1) hQ0; simpa [Q] using this
  · have := congrArg (fun p : Polynomial ℝ => p.coeff 0) hQ0; simpa [Q] using this

/-! ### Section 2: Coprime & Squarefree Ray Finiteness for Ternary Homogeneous Polynomials -/

/-- Two nonzero homogeneous polynomials in `ℝ[x₀, x₁, x₂]` with no irreducible common factor
have only finitely many common real projective zeros. -/
private theorem finite_common_rays_of_coprime_mvPoly3
    {P Q : MvPolynomial (Fin 3) ℝ} {nP nQ : ℕ}
    (hP_hom : P.IsHomogeneous nP) (hQ_hom : Q.IsHomogeneous nQ)
    (hP_ne : P ≠ 0) (_hQ_ne : Q ≠ 0)
    (hcop : ∀ R : MvPolynomial (Fin 3) ℝ, Irreducible R → R ∣ P → ¬ (R ∣ Q)) :
    HasFiniteRayCoverM {x : Space3 | MvPolynomial.eval x P = 0 ∧ MvPolynomial.eval x Q = 0} := by
  classical
  let R := MvPolynomial (Fin 2) ℝ
  let K := FractionRing R
  let ι : R →+* K := algebraMap R K
  have hι_inj : Function.Injective ι := IsFractionRing.injective R K
  let PP : Polynomial R := MvPolynomial.finSuccEquiv ℝ 2 P
  let QQ : Polynomial R := MvPolynomial.finSuccEquiv ℝ 2 Q
  -- Step 1: `PP.map ι` and `QQ.map ι` are coprime in `K[X]`
  have hcopK : IsCoprime (PP.map ι) (QQ.map ι) := by
    let g := EuclideanDomain.gcd (PP.map ι) (QQ.map ι)
    have hgP : g ∣ PP.map ι := EuclideanDomain.gcd_dvd_left _ _
    have hgQ : g ∣ QQ.map ι := EuclideanDomain.gcd_dvd_right _ _
    by_cases hgu : IsUnit g
    · obtain ⟨u, hu⟩ := hgu
      refine ⟨Polynomial.C (u⁻¹.val.coeff 0) * EuclideanDomain.gcdA (PP.map ι) (QQ.map ι),
        Polynomial.C (u⁻¹.val.coeff 0) * EuclideanDomain.gcdB (PP.map ι) (QQ.map ι), ?_⟩
      have hbez := EuclideanDomain.gcd_eq_gcd_ab (PP.map ι) (QQ.map ι)
      have hinv_eq : u⁻¹.val = Polynomial.C (u⁻¹.val.coeff 0) :=
        Polynomial.eq_C_of_natDegree_eq_zero (Polynomial.natDegree_eq_zero_of_isUnit u⁻¹.isUnit)
      have hmul : Polynomial.C (u⁻¹.val.coeff 0) * g = 1 := by
        rw [← hinv_eq, ← hu, Units.inv_mul]
      calc _ = Polynomial.C (u⁻¹.val.coeff 0) * (PP.map ι * EuclideanDomain.gcdA (PP.map ι) (QQ.map ι) +
            QQ.map ι * EuclideanDomain.gcdB (PP.map ι) (QQ.map ι)) := by ring
        _ = Polynomial.C (u⁻¹.val.coeff 0) * g := by rw [← hbez]
        _ = 1 := hmul
    · exfalso
      have hg_ne : g ≠ 0 := fun h0 => by
        have hP0 := zero_dvd_iff.mp (h0 ▸ hgP)
        exact hP_ne ((MvPolynomial.finSuccEquiv ℝ 2).injective (by
          rw [map_zero]; exact Polynomial.map_injective ι hι_inj (by simpa [PP] using hP0)))
      obtain ⟨fK, hfK_irr, hfK_dvd⟩ := WfDvdMonoid.exists_irreducible_factor hgu hg_ne
      -- Clear denominators of `fK` and pick the positive-degree irreducible UFD factor in `Polynomial R`
      obtain ⟨d, hd⟩ := IsLocalization.exist_integer_multiples (nonZeroDivisors R) fK.support
        (fun n => fK.coeff n)
      have hf_int (n : ℕ) : ∃ r : R, ι r = ι d.1 * fK.coeff n := by
        by_cases hn : n ∈ fK.support
        · obtain ⟨r, hr⟩ := hd n hn; exact ⟨r, by simpa [Algebra.smul_def, ι] using hr⟩
        · exact ⟨0, by simp [Polynomial.notMem_support_iff.mp hn]⟩
      choose fCoeff hfCoeff using hf_int
      let f0 : Polynomial R := ∑ n ∈ fK.support, Polynomial.monomial n (fCoeff n)
      have hf0_map : f0.map ι = Polynomial.C (ι d.1) * fK := by
        ext n; rw [Polynomial.coeff_map, Polynomial.coeff_C_mul, ← Polynomial.lcoeff_apply, map_sum]
        simp only [Polynomial.lcoeff_apply, Polynomial.coeff_monomial, Finsupp.single_apply, Finset.sum_ite_eq']
        split_ifs with hn
        · exact hfCoeff n
        · simp [Polynomial.notMem_support_iff.mp hn]
      have hd_ne : ι d.1 ≠ 0 := fun h => nonZeroDivisors.ne_zero d.2 (hι_inj (by simpa using h))
      have hf0_ne : f0 ≠ 0 := fun h0 => by
        rw [h0, Polynomial.map_zero] at hf0_map
        exact mul_ne_zero (Polynomial.C_ne_zero.mpr hd_ne) hfK_irr.ne_zero hf0_map.symm
      have hf0_map_irr : Irreducible (f0.map ι) := by
        rw [hf0_map]
        exact (Associated.irreducible_iff ⟨(Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr hd_ne)).unit,
          by simp [mul_comm]⟩).mp hfK_irr
      -- Factor `f0` in UFD `Polynomial R`: some factor `fR` has `1 ≤ fR.natDegree`
      obtain ⟨u0, hu0⟩ := UniqueFactorizationMonoid.factors_prod hf0_ne
      have hfac_deg : ∃ fR ∈ UniqueFactorizationMonoid.factors f0, 1 ≤ fR.natDegree := by
        by_contra! hall
        have hdeg0 : f0.natDegree = 0 := by
          have hprod0 : ∀ s : Multiset (Polynomial R), (∀ q ∈ s, q.natDegree = 0) → s.prod.natDegree = 0 := by
            intro s; induction s using Multiset.induction_on with
            | empty => intro _; simp
            | cons a s ih =>
              intro h1
              rw [Multiset.prod_cons]
              have ha := h1 a (Multiset.mem_cons_self a s)
              have hs := ih (fun q hq => h1 q (Multiset.mem_cons_of_mem hq))
              have hle := Polynomial.natDegree_mul_le (p := a) (q := s.prod)
              omega
          have hp0 := hprod0 (UniqueFactorizationMonoid.factors f0) (fun q hq => by have := hall q hq; omega)
          have hu_deg : u0.val.natDegree = 0 := Polynomial.natDegree_eq_zero_of_isUnit u0.isUnit
          have hle := Polynomial.natDegree_mul_le (p := (UniqueFactorizationMonoid.factors f0).prod) (q := u0.val)
          rw [hu0, hp0, hu_deg] at hle; omega
        have hmap0 : (f0.map ι).natDegree = 0 := by
          have := Polynomial.natDegree_map_le (f := ι) (p := f0); omega
        exact hf0_map_irr.not_isUnit (by
          rw [Polynomial.eq_C_of_natDegree_eq_zero hmap0]
          exact Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr (fun h0 => hf0_map_irr.ne_zero
            (by rw [Polynomial.eq_C_of_natDegree_eq_zero hmap0, h0, map_zero]))))
      obtain ⟨fR, hfR_mem, hfR_deg⟩ := hfac_deg
      have hfR_irr : Irreducible fR := UniqueFactorizationMonoid.irreducible_of_factor fR hfR_mem
      have hfR_prim : fR.IsPrimitive := Polynomial.isPrimitive_iff_isUnit_of_C_dvd.mpr fun r ⟨H, hH⟩ => by
        rcases hfR_irr.isUnit_or_isUnit hH with hrU | hHU
        · exact Polynomial.isUnit_C.mp hrU
        · exfalso; have hle := Polynomial.natDegree_mul_le (p := Polynomial.C r) (q := H)
          rw [← hH, Polynomial.natDegree_C, Polynomial.natDegree_eq_zero_of_isUnit hHU, add_zero] at hle; omega
      have hfR_dvd_f0 : fR ∣ f0 := by
        obtain ⟨H, hH⟩ := Multiset.dvd_prod hfR_mem
        exact ⟨H * u0.val, by rw [← hu0, hH, mul_assoc]⟩
      have hfR_map_dvd : fR.map ι ∣ f0.map ι := Polynomial.map_dvd ι hfR_dvd_f0
      have hfR_map_irr : Irreducible (fR.map ι) :=
        (Polynomial.IsPrimitive.irreducible_iff_irreducible_map_fraction_map hfR_prim).mp hfR_irr
      have hfR_map_assoc : Associated (fR.map ι) fK := by
        have hass1 : Associated (fR.map ι) (f0.map ι) :=
          hfR_map_irr.associated_of_dvd hf0_map_irr hfR_map_dvd
        have hass2 : Associated (f0.map ι) fK := by
          rw [hf0_map]
          exact (Associated.symm ⟨(Polynomial.isUnit_C.mpr (isUnit_iff_ne_zero.mpr hd_ne)).unit,
            by simp [mul_comm]⟩)
        exact hass1.trans hass2
      have hfR_P : fR ∣ PP :=
        (Polynomial.IsPrimitive.dvd_iff_fraction_map_dvd_fraction_map K hfR_prim).mpr
          (hfR_map_assoc.dvd_iff_dvd_left.mpr (hfK_dvd.trans hgP))
      have hfR_Q : fR ∣ QQ :=
        (Polynomial.IsPrimitive.dvd_iff_fraction_map_dvd_fraction_map K hfR_prim).mpr
          (hfR_map_assoc.dvd_iff_dvd_left.mpr (hfK_dvd.trans hgQ))
      let fM : MvPolynomial (Fin 3) ℝ := (MvPolynomial.finSuccEquiv ℝ 2).symm fR
      have hfM_irr : Irreducible fM :=
        (MulEquiv.irreducible_iff (MvPolynomial.finSuccEquiv ℝ 2).symm.toRingEquiv.toMulEquiv).mpr hfR_irr
      have hfM_P : fM ∣ P := by
        obtain ⟨H, hH⟩ := hfR_P
        exact ⟨(MvPolynomial.finSuccEquiv ℝ 2).symm H, by
          apply (MvPolynomial.finSuccEquiv ℝ 2).injective
          rw [map_mul, (MvPolynomial.finSuccEquiv ℝ 2).apply_symm_apply,
            (MvPolynomial.finSuccEquiv ℝ 2).apply_symm_apply]; exact hH⟩
      have hfM_Q : fM ∣ Q := by
        obtain ⟨H, hH⟩ := hfR_Q
        exact ⟨(MvPolynomial.finSuccEquiv ℝ 2).symm H, by
          apply (MvPolynomial.finSuccEquiv ℝ 2).injective
          rw [map_mul, (MvPolynomial.finSuccEquiv ℝ 2).apply_symm_apply,
            (MvPolynomial.finSuccEquiv ℝ 2).apply_symm_apply]; exact hH⟩
      exact hcop fM hfM_irr hfM_P hfM_Q
  -- Step 2: Clear denominators of Bézout identity `AK * PP + BK * QQ = 1`
  obtain ⟨AK, BK, hbez⟩ := hcopK
  let Sidx : Finset (Fin 2 × ℕ) :=
    (AK.support.image fun n => ((0 : Fin 2), n)) ∪ (BK.support.image fun n => ((1 : Fin 2), n))
  obtain ⟨d₀, hd₀⟩ := IsLocalization.exist_integer_multiples (nonZeroDivisors R) Sidx
    (fun p => if p.1 = 0 then AK.coeff p.2 else BK.coeff p.2)
  have hA_int (n : ℕ) : ∃ r : R, ι r = ι d₀.1 * AK.coeff n := by
    by_cases hn : n ∈ AK.support
    · obtain ⟨r, hr⟩ := hd₀ (0, n) (Finset.mem_union_left _ (Finset.mem_image_of_mem _ hn))
      exact ⟨r, by simpa [Algebra.smul_def, ι] using hr⟩
    · exact ⟨0, by simp [Polynomial.notMem_support_iff.mp hn]⟩
  have hB_int (n : ℕ) : ∃ r : R, ι r = ι d₀.1 * BK.coeff n := by
    by_cases hn : n ∈ BK.support
    · obtain ⟨r, hr⟩ := hd₀ (1, n) (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hn))
      exact ⟨r, by simpa [Algebra.smul_def, ι] using hr⟩
    · exact ⟨0, by simp [Polynomial.notMem_support_iff.mp hn]⟩
  choose aR haR using hA_int; choose bR hbR using hB_int
  let A : Polynomial R := ∑ n ∈ AK.support, Polynomial.monomial n (aR n)
  let B : Polynomial R := ∑ n ∈ BK.support, Polynomial.monomial n (bR n)
  have hmap_sum (f : Polynomial K) (c : ℕ → R) (hc : ∀ n, ι (c n) = ι d₀.1 * f.coeff n) :
      (∑ n ∈ f.support, Polynomial.monomial n (c n)).map ι = Polynomial.C (ι d₀.1) * f := by
    ext n; rw [Polynomial.coeff_map, Polynomial.coeff_C_mul, ← Polynomial.lcoeff_apply, map_sum]
    simp only [Polynomial.lcoeff_apply, Polynomial.coeff_monomial, Finsupp.single_apply, Finset.sum_ite_eq']
    split_ifs with hn
    · exact hc n
    · simp [Polynomial.notMem_support_iff.mp hn]
  have hbezR : A * PP + B * QQ = Polynomial.C d₀.1 := by
    apply Polynomial.map_injective ι hι_inj
    rw [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_mul, Polynomial.map_C,
      hmap_sum AK aR haR, hmap_sum BK bR hbR]
    calc Polynomial.C (ι d₀.1) * AK * PP.map ι + Polynomial.C (ι d₀.1) * BK * QQ.map ι
        = Polynomial.C (ι d₀.1) * (AK * PP.map ι + BK * QQ.map ι) := by ring
      _ = Polynomial.C (ι d₀.1) := by rw [hbez, mul_one]
  -- Step 3: Extract a nonzero homogeneous component `Dm` of `d₀.1 ∈ ℝ[X₁, X₂]`
  have hd0_ne : d₀.1 ≠ 0 := nonZeroDivisors.ne_zero d₀.2
  obtain ⟨e₀, he₀⟩ := MvPolynomial.support_nonempty.mpr hd0_ne
  let m : ℕ := Finsupp.degree e₀
  let Dm : R := MvPolynomial.homogeneousComponent m d₀.1
  have hDm_ne : Dm ≠ 0 := fun h0 => by
    have hc := congrArg (fun f : R => f.coeff e₀) h0
    simp [Dm, m, MvPolynomial.coeff_homogeneousComponent] at hc
    exact (MvPolynomial.mem_support_iff.mp he₀) hc
  have hDm_hom : Dm.IsHomogeneous m := MvPolynomial.homogeneousComponent_isHomogeneous m d₀.1
  have hDm_van (x : Space3) (hxP : MvPolynomial.eval x P = 0) (hxQ : MvPolynomial.eval x Q = 0) :
      MvPolynomial.eval ![x 1, x 2] Dm = 0 := by
    have hd_all (s : ℝ) : MvPolynomial.eval (s • ![x 1, x 2]) d₀.1 = 0 := by
      have hcons : Fin.cons (s * x 0) (s • ![x 1, x 2]) = s • x := by
        ext i; fin_cases i <;> simp
      have h1 : (PP.map (MvPolynomial.eval (s • ![x 1, x 2]))).eval (s * x 0) = 0 := by
        rw [mvPoly_eval_finSucc_e, hcons, hP_hom.eval_smul, hxP, mul_zero]
      have h2 : (QQ.map (MvPolynomial.eval (s • ![x 1, x 2]))).eval (s * x 0) = 0 := by
        rw [mvPoly_eval_finSucc_e, hcons, hQ_hom.eval_smul, hxQ, mul_zero]
      have hm := congrArg (fun f : Polynomial R =>
        Polynomial.eval (s * x 0) (f.map (MvPolynomial.eval (s • ![x 1, x 2])))) hbezR
      simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_C, Polynomial.eval_add,
        Polynomial.eval_mul, Polynomial.eval_C, h1, h2, mul_zero, add_zero] at hm
      exact hm.symm
    let p_s : Polynomial ℝ := ∑ k ∈ Finset.range (d₀.1.totalDegree + 1),
      Polynomial.C (MvPolynomial.eval ![x 1, x 2] (MvPolynomial.homogeneousComponent k d₀.1)) * Polynomial.X ^ k
    have hp_ev (s : ℝ) : p_s.eval s = MvPolynomial.eval (s • ![x 1, x 2]) d₀.1 := by
      conv_rhs => rw [← MvPolynomial.sum_homogeneousComponent d₀.1]
      change (Polynomial.evalRingHom s) p_s = _
      simp only [p_s, map_sum, map_mul, Polynomial.coe_evalRingHom, Polynomial.eval_C,
        Polynomial.eval_pow, Polynomial.eval_X]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [(MvPolynomial.homogeneousComponent_isHomogeneous k d₀.1).eval_smul, mul_comm]
    have hp0 : p_s = 0 := Polynomial.eq_zero_of_infinite_isRoot p_s <|
      Set.infinite_univ.mono fun s _ => by change p_s.eval s = 0; rw [hp_ev, hd_all]
    have hm_le : m ≤ d₀.1.totalDegree := MvPolynomial.le_totalDegree he₀
    have hc := congrArg (fun p : Polynomial ℝ => p.coeff m) hp0
    rw [Polynomial.coeff_zero, ← Polynomial.lcoeff_apply, map_sum] at hc
    rw [Finset.sum_eq_single m] at hc
    · simpa [Dm] using hc
    · intro k _ hkm
      rw [Polynomial.lcoeff_apply, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow,
        ite_eq_right_iff.mpr (fun h => absurd h.symm hkm), mul_zero]
    · intro hm'; exact absurd (Finset.mem_range.mpr (by omega)) hm'
  -- Step 4: `Dm(1, t)` is nonzero, and for every `y ≠ 0` at least one of `P(X₀, y), Q(X₀, y)` is nonzero!
  let dPoly : Polynomial ℝ := MvPolynomial.aeval ![1, Polynomial.X] Dm
  have hdPoly_ev (t : ℝ) : dPoly.eval t = MvPolynomial.eval ![1, t] Dm := by
    dsimp [dPoly]; induction Dm using MvPolynomial.induction_on with
    | C r => simp
    | add p q hp hq => rw [map_add, Polynomial.eval_add, map_add, hp, hq]
    | mul_X p i hp => rw [map_mul, Polynomial.eval_mul, map_mul, hp]; fin_cases i <;> simp
  have hdPoly_ne : dPoly ≠ 0 := fun h0 => hDm_ne <| mvPoly_eq_zero_of_box_e Dm ![1, 0] (1 / 2) (by norm_num) fun y hy => by
    have hy0 : y 0 ≠ 0 := by have h := abs_lt.mp (hy 0); simp at h; linarith
    have hy_eq : y = y 0 • ![1, y 1 / y 0] := by ext i; fin_cases i <;> simp [mul_div_cancel₀ _ hy0]
    rw [hy_eq, hDm_hom.eval_smul, ← hdPoly_ev, h0, Polynomial.eval_zero, mul_zero]
  have hfiber_ne (y : Fin 2 → ℝ) (hy : y ≠ 0) :
      PP.map (MvPolynomial.eval y) ≠ 0 ∨ QQ.map (MvPolynomial.eval y) ≠ 0 := by
    by_contra! hboth
    let L : MvPolynomial (Fin 3) ℝ :=
      MvPolynomial.C (y 1) * MvPolynomial.X 1 - MvPolynomial.C (y 0) * MvPolynomial.X 2
    have hL_hom : L.IsHomogeneous 1 :=
      MvPolynomial.IsHomogeneous.sub
        (by simpa using (MvPolynomial.isHomogeneous_C (Fin 3) (y 1)).mul (MvPolynomial.isHomogeneous_X ℝ 1))
        (by simpa using (MvPolynomial.isHomogeneous_C (Fin 3) (y 0)).mul (MvPolynomial.isHomogeneous_X ℝ 2))
    have hL_ne : L ≠ 0 := fun h0 => hy (funext fun i => by
      fin_cases i
      · have h := congrArg (MvPolynomial.eval ![0, 0, 1]) h0
        simp [L] at h; exact h
      · have h := congrArg (MvPolynomial.eval ![0, 1, 0]) h0
        simp [L] at h; exact h)
    have hL_irr : Irreducible L := by
      refine ⟨fun hu => ?_, fun a b hab => ?_⟩
      · obtain ⟨u, hu'⟩ := hu
        have hdeg := (isHomogeneous_of_mul_m (p := u.val) (q := u.inv) (n := 0)
          (by rw [u.val_inv]; exact MvPolynomial.isHomogeneous_one (Fin 3) ℝ)
          (by rw [u.val_inv]; exact one_ne_zero)).2.2
        have hLd := hL_hom.totalDegree hL_ne; rw [← hu'] at hLd; omega
      · have hne : a * b ≠ 0 := hab ▸ hL_ne
        obtain ⟨_, _, hsum⟩ := isHomogeneous_of_mul_m (hab ▸ hL_hom) hne
        have h1 : a.totalDegree = 0 ∨ b.totalDegree = 0 := by omega
        rcases h1 with ha0 | hb0
        · left; rw [MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp ha0]
          exact isUnit_iff_exists_inv.mpr ⟨MvPolynomial.C (a.coeff 0)⁻¹, by
            rw [← map_mul, mul_inv_cancel₀ (fun hc => left_ne_zero_of_mul hne
              (by rw [MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp ha0, hc, map_zero])), map_one]⟩
        · right; rw [MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp hb0]
          exact isUnit_iff_exists_inv.mpr ⟨MvPolynomial.C (b.coeff 0)⁻¹, by
            rw [← map_mul, mul_inv_cancel₀ (fun hc => right_ne_zero_of_mul hne
              (by rw [MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp hb0, hc, map_zero])), map_one]⟩
    have hdvd_of_van (F : MvPolynomial (Fin 3) ℝ) {nF : ℕ} (hFh : F.IsHomogeneous nF)
        (hvan : (MvPolynomial.finSuccEquiv ℝ 2 F).map (MvPolynomial.eval y) = 0) : L ∣ F := by
      have hFy (x0 s : ℝ) : MvPolynomial.eval ![x0, s * y 0, s * y 1] F = 0 := by
        by_cases hs : s = 0
        · subst hs
          have hc : Continuous (fun r : ℝ => MvPolynomial.eval ![x0, r * y 0, r * y 1] F) :=
            (continuous_eval_mvPoly_m F).comp (continuous_pi fun i => by
              fin_cases i
              · exact continuous_const
              · exact continuous_id.mul continuous_const
              · exact continuous_id.mul continuous_const)
          have hne0 (r : ℝ) (hr : r ≠ 0) : MvPolynomial.eval ![x0, r * y 0, r * y 1] F = 0 := by
            have heq : ![x0, r * y 0, r * y 1] = r • Fin.cons (x0 / r) y := by
              ext i; fin_cases i
              · simp [mul_div_cancel₀ _ hr]
              · rfl
              · rfl
            rw [heq, hFh.eval_smul, ← mvPoly_eval_finSucc_e, hvan, Polynomial.eval_zero, mul_zero]
          have ht1 : Tendsto (fun r : ℝ => MvPolynomial.eval ![x0, r * y 0, r * y 1] F) (𝓝[≠] 0)
              (𝓝 (MvPolynomial.eval ![x0, 0 * y 0, 0 * y 1] F)) :=
            (hc.continuousAt (x := 0)).tendsto.mono_left nhdsWithin_le_nhds
          have ht2 : Tendsto (fun r : ℝ => MvPolynomial.eval ![x0, r * y 0, r * y 1] F) (𝓝[≠] 0) (𝓝 0) :=
            tendsto_const_nhds.congr' (by filter_upwards [self_mem_nhdsWithin] with r hr; exact (hne0 r hr).symm)
          exact tendsto_nhds_unique ht1 ht2
        · have heq : ![x0, s * y 0, s * y 1] = s • Fin.cons (x0 / s) y := by
            ext i; fin_cases i
            · simp [mul_div_cancel₀ _ hs]
            · rfl
            · rfl
          rw [heq, hFh.eval_smul, ← mvPoly_eval_finSucc_e, hvan, Polynomial.eval_zero, mul_zero]
      by_cases hy0 : y 0 ≠ 0
      · let M : Matrix (Fin 3) (Fin 3) ℝ := !![1, 0, 0; 0, y 0, 0; 0, y 1, -1]
        have hM : M.det ≠ 0 := by simp [M, Matrix.det_fin_three, hy0]
        have hLM : linPull M L = MvPolynomial.C (y 0) * MvPolynomial.X 2 := by
          simp [linPull, L, M, Fin.sum_univ_three]; ring
        have hX2_dvd : MvPolynomial.X 2 ∣ linPull M F := X_dvd_of_eval_zero_m 2 (linPull M F) fun x hx2 => by
          rw [eval_linPull]
          have hv : M *ᵥ x = ![x 0, x 1 * y 0, x 1 * y 1] := by
            ext i; fin_cases i <;> simp [M, Matrix.mulVec, dotProduct, Fin.sum_univ_three, hx2, mul_comm]
          rw [hv]; exact hFy (x 0) (x 1)
        obtain ⟨H, hH⟩ := hX2_dvd
        refine ⟨linPull M⁻¹ (MvPolynomial.C (y 0)⁻¹ * H), ?_⟩
        have h1 : linPull M⁻¹ (linPull M F) = linPull M⁻¹ (linPull M L * (MvPolynomial.C (y 0)⁻¹ * H)) := by
          rw [hH, hLM, ← mul_assoc, mul_comm (MvPolynomial.C (y 0)), mul_assoc (MvPolynomial.X 2),
            ← map_mul, mul_inv_cancel₀ hy0, map_one, mul_one]
        rwa [linPull_comp, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM), linPull_one,
          map_mul, linPull_comp, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM), linPull_one] at h1
      · push Not at hy0
        have hy1 : y 1 ≠ 0 := fun h1 => hy (funext fun i => by fin_cases i <;> assumption)
        have hL_eq : L = MvPolynomial.C (y 1) * MvPolynomial.X 1 := by simp [L, hy0]
        have hX1_dvd : MvPolynomial.X 1 ∣ F := X_dvd_of_eval_zero_m 1 F fun x hx1 => by
          have hv : x = ![x 0, (x 2 / y 1) * y 0, (x 2 / y 1) * y 1] := by
            ext i; fin_cases i
            · rfl
            · simp [hx1, hy0]
            · simp [div_mul_cancel₀ _ hy1]
          rw [hv]; exact hFy (x 0) (x 2 / y 1)
        obtain ⟨H, hH⟩ := hX1_dvd
        refine ⟨MvPolynomial.C (y 1)⁻¹ * H, ?_⟩
        rw [hH, hL_eq, ← mul_assoc, mul_comm (MvPolynomial.C (y 1)), mul_assoc (MvPolynomial.X 1),
          ← map_mul, mul_inv_cancel₀ hy1, map_one, mul_one]
    exact hcop L hL_irr (hdvd_of_van P hP_hom hboth.1) (hdvd_of_van Q hQ_hom hboth.2)
  -- Step 5: Assemble the finite set of rays
  let ySet : Finset (Fin 2 → ℝ) := insert ![0, 1] (dPoly.roots.toFinset.image fun t => ![1, t])
  let fiberRays (y : Fin 2 → ℝ) : Finset Space3 :=
    let g : Polynomial ℝ := if PP.map (MvPolynomial.eval y) ≠ 0
      then PP.map (MvPolynomial.eval y) else QQ.map (MvPolynomial.eval y)
    g.roots.toFinset.image fun x0 => Fin.cons x0 y
  refine ⟨insert ![1, 0, 0] (ySet.biUnion fiberRays), fun x ⟨hxP, hxQ⟩ hx0 => ?_⟩
  by_cases hy0 : x 1 = 0 ∧ x 2 = 0
  · refine ⟨![1, 0, 0], Finset.mem_insert_self _ _, x 0, ?_⟩
    ext i; fin_cases i <;> simp [hy0.1, hy0.2]
  · have hcover_y (y : Fin 2 → ℝ) (hy_mem : y ∈ ySet) (hy_ne : y ≠ 0) (s : ℝ) (hs : s ≠ 0)
        (hxy : ![x 1, x 2] = s • y) :
        ∃ p ∈ insert ![1, 0, 0] (ySet.biUnion fiberRays), ∃ c : ℝ, x = c • p := by
      let x0' : ℝ := x 0 / s
      have hx_eq : x = s • Fin.cons x0' y := by
        ext i; fin_cases i
        · simp [x0', mul_div_cancel₀ _ hs]
        · exact congrFun hxy 0
        · exact congrFun hxy 1
      have hP0 : (PP.map (MvPolynomial.eval y)).eval x0' = 0 := by
        rw [mvPoly_eval_finSucc_e]
        have h := hxP; rw [hx_eq, hP_hom.eval_smul] at h
        exact (mul_eq_zero.mp h).resolve_left (pow_ne_zero nP hs)
      have hQ0 : (QQ.map (MvPolynomial.eval y)).eval x0' = 0 := by
        rw [mvPoly_eval_finSucc_e]
        have h := hxQ; rw [hx_eq, hQ_hom.eval_smul] at h
        exact (mul_eq_zero.mp h).resolve_left (pow_ne_zero nQ hs)
      have hmem : Fin.cons x0' y ∈ fiberRays y := by
        dsimp only [fiberRays]
        refine Finset.mem_image.mpr ⟨x0', Multiset.mem_toFinset.mpr ?_, rfl⟩
        split_ifs with hP_nz
        · exact (Polynomial.mem_roots hP_nz).mpr hP0
        · exact (Polynomial.mem_roots ((hfiber_ne y hy_ne).resolve_left hP_nz)).mpr hQ0
      exact ⟨Fin.cons x0' y, Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr ⟨y, hy_mem, hmem⟩), s, hx_eq⟩
    by_cases hx1 : x 1 = 0
    · have hx2 : x 2 ≠ 0 := fun h2 => hy0 ⟨hx1, h2⟩
      exact hcover_y ![0, 1] (Finset.mem_insert_self _ _) (fun h => one_ne_zero (congrFun h 1))
        (x 2) hx2 (by ext i; fin_cases i <;> simp [hx1])
    · let t : ℝ := x 2 / x 1
      have ht_root : dPoly.eval t = 0 := by
        rw [hdPoly_ev]
        have h1 : ![x 1, x 2] = x 1 • ![1, t] := by ext i; fin_cases i <;> simp [t, mul_div_cancel₀ _ hx1]
        have hvan := hDm_van x hxP hxQ
        rw [h1, hDm_hom.eval_smul] at hvan
        exact (mul_eq_zero.mp hvan).resolve_left (pow_ne_zero m hx1)
      have ht_mem : ![1, t] ∈ ySet := Finset.mem_insert_of_mem
        (Finset.mem_image.mpr ⟨t, Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hdPoly_ne).mpr ht_root), rfl⟩)
      exact hcover_y ![1, t] ht_mem (fun h => one_ne_zero (congrFun h 0))
        (x 1) hx1 (by ext i; fin_cases i <;> simp [t, mul_div_cancel₀ _ hx1])

/-- Any nonzero homogeneous polynomial `G ∈ ℝ[x₀, x₁, x₂]` admits a finite set `SqF` of
irreducible homogeneous factors `P` with `P ^ 2 ∣ G` such that all real singular rays of `G`
away from `⋃_{P ∈ SqF} {P = 0}` have a finite ray cover. -/
private theorem singular_rays_covered_by_sq_factors_mvPoly3
    {G : MvPolynomial (Fin 3) ℝ} {n : ℕ} (hG_hom : G.IsHomogeneous n) (hG_ne : G ≠ 0) :
    ∃ SqF : Finset (MvPolynomial (Fin 3) ℝ),
      (∀ P ∈ SqF, Irreducible P ∧ P.IsHomogeneous P.totalDegree ∧ 1 ≤ P.totalDegree ∧ P ^ 2 ∣ G) ∧
      HasFiniteRayCoverM {x : Space3 | MvPolynomial.eval x G = 0 ∧
        (∀ i : Fin 3, MvPolynomial.eval x (MvPolynomial.pderiv i G) = 0) ∧
        (∀ P ∈ SqF, MvPolynomial.eval x P ≠ 0)} := by
  classical
  let fac : Multiset (MvPolynomial (Fin 3) ℝ) := UniqueFactorizationMonoid.factors G
  have hfac_irr : ∀ q ∈ fac, Irreducible q := fun q hq =>
    UniqueFactorizationMonoid.irreducible_of_factor q hq
  obtain ⟨u, hu⟩ := UniqueFactorizationMonoid.factors_prod hG_ne
  have hfac_hom (q : MvPolynomial (Fin 3) ℝ) (hq : q ∈ fac) :
      q.IsHomogeneous q.totalDegree ∧ 1 ≤ q.totalDegree := by
    have hdvd : q ∣ G := by
      obtain ⟨H, hH⟩ := Multiset.dvd_prod hq
      exact ⟨H * u.val, by rw [← hu, hH, mul_assoc]⟩
    obtain ⟨H, hH⟩ := hdvd
    have hqH := isHomogeneous_of_mul_m (hH ▸ hG_hom) (hH ▸ hG_ne)
    refine ⟨hqH.1, ?_⟩
    by_contra hlt; have h0 : q.totalDegree = 0 := by omega
    exact (hfac_irr q hq).not_isUnit <| by
      rw [MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp h0]
      exact isUnit_iff_exists_inv.mpr ⟨MvPolynomial.C (q.coeff 0)⁻¹, by
        rw [← map_mul, mul_inv_cancel₀ (fun hc => (hfac_irr q hq).ne_zero
          (by rw [MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp h0, hc, map_zero])), map_one]⟩
  let SqF : Finset (MvPolynomial (Fin 3) ℝ) := fac.toFinset.filter (fun q => q ^ 2 ∣ G)
  refine ⟨SqF, fun P hP => ?_, ?_⟩
  · have hPm := Multiset.mem_toFinset.mp (Finset.mem_filter.mp hP).1
    exact ⟨hfac_irr P hPm, (hfac_hom P hPm).1, (hfac_hom P hPm).2, (Finset.mem_filter.mp hP).2⟩
  · let SimpF : Finset (MvPolynomial (Fin 3) ℝ) := fac.toFinset.filter (fun q => ¬ (q ^ 2 ∣ G))
    have hsimp_cov (q : MvPolynomial (Fin 3) ℝ) (hq : q ∈ SimpF) :
        HasFiniteRayCoverM {x : Space3 | MvPolynomial.eval x q = 0 ∧
          (∀ i : Fin 3, MvPolynomial.eval x (MvPolynomial.pderiv i G) = 0)} := by
      have hqm := Multiset.mem_toFinset.mp (Finset.mem_filter.mp hq).1
      have hq_nsq : ¬ (q ^ 2 ∣ G) := (Finset.mem_filter.mp hq).2
      have hq_irr := hfac_irr q hqm
      obtain ⟨hq_hom, hq_deg⟩ := hfac_hom q hqm
      have hq_dvd : q ∣ G := by
        obtain ⟨H, hH⟩ := Multiset.dvd_prod hqm
        exact ⟨H * u.val, by rw [← hu, hH, mul_assoc]⟩
      obtain ⟨H, hH⟩ := hq_dvd
      have hH_ne : H ≠ 0 := right_ne_zero_of_mul (hH ▸ hG_ne)
      have hH_hom := (isHomogeneous_of_mul_m (hH ▸ hG_hom) (hH ▸ hG_ne)).2.1
      have hq_ndvd_H : ¬ (q ∣ H) := fun h => hq_nsq (by
        obtain ⟨K, rfl⟩ := h; exact ⟨K, by rw [hH, sq]; ring⟩)
      have hqH_fin : HasFiniteRayCoverM {x : Space3 | MvPolynomial.eval x q = 0 ∧ MvPolynomial.eval x H = 0} :=
        finite_common_rays_of_coprime_mvPoly3 hq_hom hH_hom hq_irr.ne_zero hH_ne fun R hR hRq hRH => by
          have hassoc : Associated R q := hR.associated_of_dvd hq_irr hRq
          exact hq_ndvd_H (hassoc.dvd_iff_dvd_left.mp hRH)
      obtain ⟨i₀, hi₀⟩ : ∃ i : Fin 3, MvPolynomial.pderiv i q ≠ 0 := by
        by_contra! hall
        have he := euler_identity_m q hq_hom
        simp [hall] at he
        rcases he with h0 | hq0
        · omega
        · exact hq_irr.ne_zero hq0
      have hpd_hom : (MvPolynomial.pderiv i₀ q).IsHomogeneous (q.totalDegree - 1) := by
        have h1 : q.totalDegree = (q.totalDegree - 1) + 1 := by omega
        exact isHomogeneous_pderiv_m (h1 ▸ hq_hom) i₀
      have hq_pd_fin : HasFiniteRayCoverM {x : Space3 | MvPolynomial.eval x q = 0 ∧
          MvPolynomial.eval x (MvPolynomial.pderiv i₀ q) = 0} :=
        finite_common_rays_of_coprime_mvPoly3 hq_hom hpd_hom hq_irr.ne_zero hi₀ fun R hR hRq hRpd => by
          have hassoc : Associated R q := hR.associated_of_dvd hq_irr hRq
          obtain ⟨K, hK⟩ := hassoc.dvd_iff_dvd_left.mp hRpd
          have hdeg := (isHomogeneous_of_mul_m (hK ▸ hpd_hom) (hK ▸ hi₀)).2.2
          omega
      refine hasFiniteRayCoverM_mono ?_ (hasFiniteRayCoverM_union hqH_fin hq_pd_fin)
      intro x ⟨hxq, hxdG⟩
      by_cases hxH : MvPolynomial.eval x H = 0
      · exact Or.inl ⟨hxq, hxH⟩
      · right; refine ⟨hxq, ?_⟩
        have hdi := hxdG i₀
        rw [hH, MvPolynomial.pderiv_mul, map_add, map_mul, map_mul, hxq, zero_mul, add_zero] at hdi
        exact (mul_eq_zero.mp hdi).resolve_right hxH
    refine hasFiniteRayCoverM_mono ?_ (hasFiniteRayCoverM_biUnion SimpF _ hsimp_cov)
    intro x ⟨hxG, hxdG, hnoSq⟩
    have hprod0 : MvPolynomial.eval x fac.prod = 0 := by
      have hu_ev : MvPolynomial.eval x u.val ≠ 0 := fun h0 => by
        have h1 := congrArg (MvPolynomial.eval x) u.val_inv
        rw [map_mul, map_one, h0, zero_mul] at h1; exact zero_ne_one h1
      have := congrArg (MvPolynomial.eval x) hu
      rw [map_mul, hxG] at this
      exact (mul_eq_zero.mp this).resolve_right hu_ev
    have hmem_zero : ∃ q ∈ fac, MvPolynomial.eval x q = 0 := by
      have hmap0 : (fac.map (MvPolynomial.eval x)).prod = 0 := by
        rw [← map_multiset_prod]; exact hprod0
      obtain ⟨q, hq, hqe⟩ := Multiset.mem_map.mp (Multiset.prod_eq_zero_iff.mp hmap0)
      exact ⟨q, hq, hqe⟩
    obtain ⟨q, hqm, hqx⟩ := hmem_zero
    have hq_nsq : ¬ (q ^ 2 ∣ G) := fun hsq =>
      hnoSq q (Finset.mem_filter.mpr ⟨Multiset.mem_toFinset.mpr hqm, hsq⟩) hqx
    exact Set.mem_biUnion (Finset.mem_filter.mpr ⟨Multiset.mem_toFinset.mpr hqm, hq_nsq⟩) ⟨hqx, hxdG⟩

/-! ### Section 3: Pointed Cone Support, Exterior Singularity & Universal `U_fin` -/

private theorem arc_nonneg_of_no_proper4R_e {f : Space → ℝ} (hcont : Continuous f)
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

private theorem positive_eq_union_of_no_proper4R_e {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ TheoremQ.HasProper4RLine f) {a : Space} (ha : 0 < f a) :
    {b | 0 < f b} = ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
  ext b; constructor
  · intro hb; by_cases hab : LinearIndependent ℝ ![a, b]
    · rcases arc_nonneg_of_no_proper4R_e hcont hf hno ha hb hab with hp | hn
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

private theorem exterior_nonpos_of_no_proper4R_e {f : Space → ℝ} (hcont : Continuous f)
    (hf : QuarticScaling f) (hno : ¬ TheoremQ.HasProper4RLine f) {a : Space} (ha : 0 < f a)
    {x : Space} (hx : x ∉ ClosedCone f a) (hnx : -x ∉ ClosedCone f a) : f x ≤ 0 := by
  by_contra hn
  have hm : x ∈ ConeCandidate f a ∪ Antipodal (ConeCandidate f a) := by
    rw [← positive_eq_union_of_no_proper4R_e hcont hf hno ha]; exact lt_of_not_ge hn
  exact hm.elim (fun h => hx (subset_closure h)) (fun h => hnx (subset_closure h))

private theorem exists_supporting_hyperplane_of_no_proper4R_e {f : Space → ℝ} (hcont : Continuous f)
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
        rw [← positive_eq_union_of_no_proper4R_e hcont hf hno ha]; exact hc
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
      rw [← positive_eq_union_of_no_proper4R_e hcont hf hno ha]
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
      (arc_nonneg_of_no_proper4R_e hcont hf hno hpair.1.1.1 hpair.1.2.1 hde).resolve_left fun h =>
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
        rw [← positive_eq_union_of_no_proper4R_e hcont hf hno ha]; exact hp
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

private theorem isOpen_strictSupport_set {f : Space → ℝ} (hf : QuarticScaling f)
    {a : Space} (ha : 0 < f a) :
    IsOpen {φ : Space →L[ℝ] ℝ | StrictlySupports (ClosedCone f a) φ.toLinearMap} := by
  let BK : Set Space := ClosedCone f a ∩ Metric.sphere 0 1
  have hBK : IsCompact BK := by
    simpa only [BK, inter_comm] using (isCompact_sphere (0 : Space) 1).inter_right (closedCone_isClosed f a)
  have heq : {φ : Space →L[ℝ] ℝ | StrictlySupports (ClosedCone f a) φ.toLinearMap} =
      {φ : Space →L[ℝ] ℝ | ∀ x ∈ BK, 0 < φ x} := by
    ext φ; constructor
    · intro h x hx; exact h x hx.1 (fun h0 => by have hs := hx.2; simp [h0] at hs)
    · intro h x hxK hx0
      let y : Space := ‖x‖⁻¹ • x
      have hy : y ∈ BK := ⟨nonnegative_smul_mem_closedCone hf ha hxK (inv_nonneg.mpr (norm_nonneg _)),
        by simp [y, norm_smul, norm_ne_zero_iff.mpr hx0]⟩
      change 0 < φ x
      rw [show x = ‖x‖ • y by simp [y, smul_smul, norm_ne_zero_iff.mpr hx0], map_smul, smul_eq_mul]
      exact mul_pos (norm_pos_iff.mpr hx0) (h y hy)
  rw [heq, isOpen_iff_mem_nhds]; intro φ hφ
  exact hBK.eventually_forall_of_forall_eventually fun x hx =>
    (isOpen_lt continuous_const isBoundedBilinearMap_apply.continuous).mem_nhds (hφ x hx)

private theorem exterior_zero_is_singular {F : MvPolynomial (Fin 4) ℝ}
    (hF_hom : F.IsHomogeneous 4)
    (hno : ¬ TheoremQ.HasProper4RLine (fun x => -MvPolynomial.eval x F))
    {a : Space} (ha : MvPolynomial.eval a F < 0)
    {x : Space} (hxK : x ∉ ClosedCone (fun y => -MvPolynomial.eval y F) a)
    (hnxK : -x ∉ ClosedCone (fun y => -MvPolynomial.eval y F) a)
    (hxF : MvPolynomial.eval x F = 0) :
    fderiv ℝ (fun y => MvPolynomial.eval y F) x = 0 := by
  let f : Space → ℝ := fun y => -MvPolynomial.eval y F
  have hf_cont : Continuous f := (continuous_eval_mvPoly_m F).neg
  have hf_scale : QuarticScaling f := fun c y => by
    dsimp [f]; rw [hF_hom.eval_smul]; ring
  have hE_open : IsOpen ((ClosedCone f a)ᶜ ∩ {y : Space | -y ∉ ClosedCone f a}) :=
    (closedCone_isClosed f a).isOpen_compl.inter ((closedCone_isClosed f a).preimage continuous_neg).isOpen_compl
  have hmin : IsLocalMin (fun y => MvPolynomial.eval y F) x := by
    filter_upwards [hE_open.mem_nhds ⟨hxK, hnxK⟩] with y hy
    have hle := exterior_nonpos_of_no_proper4R_e hf_cont hf_scale hno (by dsimp [f]; linarith) hy.1 hy.2
    dsimp [f] at hle; linarith
  exact hmin.fderiv_eq_zero

/-- Existence of a Bézout derivative identity `A * P + B * P' = C D` for irreducible `P ∈ R[X]`. -/
private theorem exists_bezout_deriv_e
    (P : Polynomial (MvPolynomial (Fin 3) ℝ)) (hP_irr : Irreducible P) (hP_deg : 1 ≤ P.natDegree) :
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

private theorem hom_eval_zero {m n : ℕ} {F : MvPolynomial (Fin m) ℝ}
    (hF : F.IsHomogeneous n) (hn : n ≠ 0) : MvPolynomial.eval 0 F = 0 := by
  have h := hF.eval_smul (0 : ℝ) 0
  rw [zero_smul, zero_pow hn, zero_mul] at h; exact h

/-- Extract a basis matrix `M` whose first 3 columns lie in `ker φ₀`, 4th column has `φ₀(col 3) = 1`,
and `F (M *ᵥ ![1, 0, 0, 0]) ≠ 0`. -/
private theorem exists_adapted_basis_for_hyperplane
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4) (hF_irr : Irreducible F)
    (φ₀ : Space →ₗ[ℝ] ℝ) (hφ₀_ne : φ₀ ≠ 0) :
    ∃ M : Matrix (Fin 4) (Fin 4) ℝ, M.det ≠ 0 ∧
      φ₀ (fun i => M i 0) = 0 ∧ φ₀ (fun i => M i 1) = 0 ∧
      φ₀ (fun i => M i 2) = 0 ∧ φ₀ (fun i => M i 3) = 1 ∧
      MvPolynomial.eval ![1, 0, 0, 0] (linPull M F) ≠ 0 := by
  obtain ⟨i₀, hi₀⟩ : ∃ i : Fin 4, φ₀ (Pi.single i 1) ≠ 0 := by
    by_contra! hall; apply hφ₀_ne; apply LinearMap.ext; intro x
    rw [show x = ∑ i : Fin 4, x i • Pi.single i (1 : ℝ) by ext j; simp [Pi.single_apply], map_sum]
    simp [map_smul, hall]
  let e3 : Space := (φ₀ (Pi.single i₀ 1))⁻¹ • Pi.single i₀ 1
  have hφ₀_e3 : φ₀ e3 = 1 := by simp [e3, map_smul, inv_mul_cancel₀ hi₀]
  let idx : Fin 3 → Fin 4 := Fin.succAbove i₀
  let bker (k : Fin 3) : Space := Pi.single (idx k) 1 - φ₀ (Pi.single (idx k) 1) • e3
  have hφ₀_bker (k : Fin 3) : φ₀ (bker k) = 0 := by simp [bker, map_sub, map_smul, hφ₀_e3]
  let M0 : Matrix (Fin 4) (Fin 4) ℝ := (Matrix.of ![bker 0, bker 1, bker 2, e3])ᵀ
  have hM0_det : M0.det ≠ 0 := by
    rw [Matrix.det_transpose]
    fin_cases i₀ <;> (rw [Matrix.det_succ_row_zero]; simp [bker, idx, e3, Fin.succAbove,
      Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply]; exact hi₀)
  obtain ⟨v0, hv0_ne⟩ : ∃ v : Space3, MvPolynomial.eval ![v 0, v 1, v 2, 0] (linPull M0 F) ≠ 0 := by
    by_contra! hall
    have hdvd : MvPolynomial.X 3 ∣ linPull M0 F := X_dvd_of_eval_zero_m 3 (linPull M0 F) fun x hx3 => by
      have : x = ![x 0, x 1, x 2, 0] := by ext i; fin_cases i <;> simp [hx3]
      rw [this]; exact hall ![x 0, x 1, x 2]
    obtain ⟨H, hH⟩ := hdvd
    have hF'_irr := irreducible_linPull hM0_det hF_irr
    have hF'_hom := linPull_isHomogeneous M0 hF_hom
    rcases hF'_irr.isUnit_or_isUnit hH with hX3 | hHu
    · obtain ⟨u, hu⟩ := hX3
      have hdeg := (isHomogeneous_of_mul_m (p := u.val) (q := u.inv) (n := 0)
        (by rw [u.val_inv]; exact MvPolynomial.isHomogeneous_one (Fin 4) ℝ)
        (by rw [u.val_inv]; exact one_ne_zero)).2.2
      have := (MvPolynomial.isHomogeneous_X ℝ (3 : Fin 4)).totalDegree (MvPolynomial.X_ne_zero 3)
      rw [← hu] at this; omega
    · obtain ⟨_, _, hsum⟩ := isHomogeneous_of_mul_m (hH ▸ hF'_hom) (hH ▸ hF'_irr.ne_zero)
      obtain ⟨u, hu⟩ := hHu
      have hdeg := (isHomogeneous_of_mul_m (p := u.val) (q := u.inv) (n := 0)
        (by rw [u.val_inv]; exact MvPolynomial.isHomogeneous_one (Fin 4) ℝ)
        (by rw [u.val_inv]; exact one_ne_zero)).2.2
      have hX1 := (MvPolynomial.isHomogeneous_X ℝ (3 : Fin 4)).totalDegree (MvPolynomial.X_ne_zero 3)
      rw [← hu] at hsum; omega
  have hv0_nz : v0 ≠ 0 := fun h0 => hv0_ne (by
    have hzero : (![v0 0, v0 1, v0 2, 0] : Space) = 0 := by ext i; fin_cases i <;> simp [h0]
    rw [hzero, hom_eval_zero (linPull_isHomogeneous M0 hF_hom) (by decide)])
  obtain ⟨k3, hk3⟩ : ∃ k : Fin 3, v0 k ≠ 0 := by by_contra! h; exact hv0_nz (funext h)
  let σ3 : Equiv.Perm (Fin 3) := Equiv.swap 0 k3
  let N3 : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun i j =>
    if j = 0 then v0 i else if i = σ3 j then 1 else 0
  have hN3_det : N3.det ≠ 0 := by
    let P3 : Matrix (Fin 3) (Fin 3) ℝ := N3.submatrix σ3 id
    have hP3 : P3.det = v0 k3 := by
      have hpeq : P3 = Matrix.of fun i j => if j = 0 then v0 (σ3 i) else if i = j then 1 else 0 := by
        ext i j; simp [P3, N3, σ3.injective.eq_iff]
      rw [hpeq, Matrix.det_fin_three]; simp [σ3]
    have hdet_eq : P3.det = (Equiv.Perm.sign σ3 : ℝ) * N3.det := Matrix.det_permute σ3 N3
    intro h0; rw [h0, mul_zero] at hdet_eq; exact hk3 (hP3.symm.trans hdet_eq)
  let N4 : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j =>
    if hi : i.val < 3 then if hj : j.val < 3 then N3 ⟨i.val, hi⟩ ⟨j.val, hj⟩ else 0
    else if j = 3 then 1 else 0
  have hN4_det : N4.det ≠ 0 := by
    have hd : N4.det = N3.det := by
      rw [Matrix.det_succ_row N4 3, Fin.sum_univ_four]
      have h30 : N4 3 0 = 0 := by simp [N4]
      have h31 : N4 3 1 = 0 := by simp [N4]
      have h32 : N4 3 2 = 0 := by simp [N4]
      have h33 : N4 3 3 = 1 := by simp [N4]
      have hsub : N4.submatrix (Fin.succAbove 3) (Fin.succAbove 3) = N3 := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [N4, Fin.succAbove]
      rw [h30, h31, h32, h33, hsub]; norm_num
    rw [hd]; exact hN3_det
  refine ⟨M0 * N4, by rw [Matrix.det_mul]; exact mul_ne_zero hM0_det hN4_det, ?_, ?_, ?_, ?_, ?_⟩
  · have hcol : (fun i => (M0 * N4) i 0) = M0 *ᵥ (N4 *ᵥ Pi.single 0 1) := by
      rw [Matrix.mulVec_mulVec]; ext i; simp [Matrix.mulVec, dotProduct, Pi.single_apply]
    have hM0_mv (y : Space) : φ₀ (M0 *ᵥ y) = y 3 := by
      have h1 : M0 *ᵥ y = y 0 • bker 0 + y 1 • bker 1 + y 2 • bker 2 + y 3 • e3 := by
        ext i; simp [M0, Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm]
      rw [h1]; simp [map_add, map_smul, hφ₀_bker, hφ₀_e3]
    rw [hcol, hM0_mv]; simp [N4, Matrix.mulVec, dotProduct, Pi.single_apply]
  · have hcol : (fun i => (M0 * N4) i 1) = M0 *ᵥ (N4 *ᵥ Pi.single 1 1) := by
      rw [Matrix.mulVec_mulVec]; ext i; simp [Matrix.mulVec, dotProduct, Pi.single_apply]
    have hM0_mv (y : Space) : φ₀ (M0 *ᵥ y) = y 3 := by
      have h1 : M0 *ᵥ y = y 0 • bker 0 + y 1 • bker 1 + y 2 • bker 2 + y 3 • e3 := by
        ext i; simp [M0, Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm]
      rw [h1]; simp [map_add, map_smul, hφ₀_bker, hφ₀_e3]
    rw [hcol, hM0_mv]; simp [N4, Matrix.mulVec, dotProduct, Pi.single_apply]
  · have hcol : (fun i => (M0 * N4) i 2) = M0 *ᵥ (N4 *ᵥ Pi.single 2 1) := by
      rw [Matrix.mulVec_mulVec]; ext i; simp [Matrix.mulVec, dotProduct, Pi.single_apply]
    have hM0_mv (y : Space) : φ₀ (M0 *ᵥ y) = y 3 := by
      have h1 : M0 *ᵥ y = y 0 • bker 0 + y 1 • bker 1 + y 2 • bker 2 + y 3 • e3 := by
        ext i; simp [M0, Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm]
      rw [h1]; simp [map_add, map_smul, hφ₀_bker, hφ₀_e3]
    rw [hcol, hM0_mv]; simp [N4, Matrix.mulVec, dotProduct, Pi.single_apply]
  · have hcol : (fun i => (M0 * N4) i 3) = M0 *ᵥ (N4 *ᵥ Pi.single 3 1) := by
      rw [Matrix.mulVec_mulVec]; ext i; simp [Matrix.mulVec, dotProduct, Pi.single_apply]
    have hM0_mv (y : Space) : φ₀ (M0 *ᵥ y) = y 3 := by
      have h1 : M0 *ᵥ y = y 0 • bker 0 + y 1 • bker 1 + y 2 • bker 2 + y 3 • e3 := by
        ext i; simp [M0, Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm]
      rw [h1]; simp [map_add, map_smul, hφ₀_bker, hφ₀_e3]
    rw [hcol, hM0_mv]; simp [N4, Matrix.mulVec, dotProduct, Pi.single_apply]
  · rw [← linPull_comp, eval_linPull]
    have hv : N4 *ᵥ ![1, 0, 0, 0] = ![v0 0, v0 1, v0 2, 0] := by
      ext i; fin_cases i <;> simp [N4, N3, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    rw [hv]; exact hv0_ne

/-- For homogeneous `F : MvPolynomial (Fin (n+1)) ℝ` of degree `d`, evaluating `X₀` as `Polynomial.X`
and the remaining coordinates at `y` gives a polynomial of degree `≤ d` whose `d`-th coefficient is
`F(1, 0, ..., 0)`. -/
private theorem finSucc_map_deg_and_top_coeff {n d : ℕ}
    (F : MvPolynomial (Fin (n + 1)) ℝ) (hF : F.IsHomogeneous d) (y : Fin n → ℝ) :
    ((MvPolynomial.finSuccEquiv ℝ n F).map (MvPolynomial.eval y)).natDegree ≤ d ∧
    ((MvPolynomial.finSuccEquiv ℝ n F).map (MvPolynomial.eval y)).coeff d =
      MvPolynomial.eval (Pi.single 0 1) F := by
  let sub : MvPolynomial (Fin (n + 1)) ℝ →ₐ[ℝ] Polynomial ℝ :=
    MvPolynomial.aeval (Fin.cons Polynomial.X (fun i => Polynomial.C (y i)))
  have hsub_eq : (MvPolynomial.finSuccEquiv ℝ n F).map (MvPolynomial.eval y) = sub F := by
    apply Polynomial.funext; intro t; rw [mvPoly_eval_finSucc_e]
    clear hF; dsimp [sub]; induction F using MvPolynomial.induction_on with
    | C r => simp
    | add p q hp hq => rw [map_add, map_add, Polynomial.eval_add, hp, hq]
    | mul_X p i hp =>
      rw [map_mul, map_mul, Polynomial.eval_mul, hp]; congr 1
      refine Fin.cases ?_ (fun j => ?_) i <;> simp
  have hmon (e : Fin (n + 1) →₀ ℕ) :
      sub (MvPolynomial.monomial e (F.coeff e)) =
        Polynomial.C (F.coeff e * ∏ j : Fin n, y j ^ e j.succ) * Polynomial.X ^ e 0 := by
    rw [MvPolynomial.monomial_eq, Finsupp.prod_fintype _ _ (fun _ => pow_zero _),
      Fin.prod_univ_succ, map_mul, map_mul, map_pow, map_prod]
    have hC : sub (MvPolynomial.C (F.coeff e)) = Polynomial.C (F.coeff e) := by simp [sub]
    have hX0 : sub (MvPolynomial.X 0) = Polynomial.X := by simp [sub]
    have hXs (j : Fin n) : sub (MvPolynomial.X j.succ ^ e j.succ) = Polynomial.C (y j ^ e j.succ) := by
      rw [map_pow]; simp [sub]
    rw [hC, hX0, Finset.prod_congr rfl fun j _ => hXs j, ← map_prod, map_mul]; ring
  rw [hsub_eq]; constructor
  · rw [MvPolynomial.as_sum F, map_sum]
    refine Polynomial.natDegree_sum_le_of_forall_le _ _ fun e he => ?_
    rw [hmon e]
    have hsum : e 0 + ∑ j : Fin n, e j.succ = d := by
      have hw := hF (MvPolynomial.mem_support_iff.mp he)
      rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => by simp), Fin.sum_univ_succ] at hw
      simpa using hw
    exact ((Polynomial.natDegree_C_mul_le _ _).trans (Polynomial.natDegree_X_pow_le _)).trans (by omega)
  · rw [MvPolynomial.as_sum F, map_sum, ← Polynomial.lcoeff_apply, map_sum, map_sum]
    refine Finset.sum_congr rfl fun e he => ?_
    rw [Polynomial.lcoeff_apply, hmon e, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow]
    rw [MvPolynomial.eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_succ]
    simp only [Pi.single_eq_same, one_pow, one_mul]
    have hsum : e 0 + ∑ j : Fin n, e j.succ = d := by
      have hw := hF (MvPolynomial.mem_support_iff.mp he)
      rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => by simp), Fin.sum_univ_succ] at hw
      simpa using hw
    by_cases he0 : e 0 = d
    · have hzero : ∀ j : Fin n, e j.succ = 0 := fun j => by
        have hsum0 : ∑ k : Fin n, e k.succ = 0 := by omega
        exact (Finset.sum_eq_zero_iff.mp hsum0) j (Finset.mem_univ j)
      simp [he0, hzero]
    · rw [ite_eq_right_iff.mpr (fun h => absurd h.symm he0), mul_zero]
      obtain ⟨j₀, hj₀⟩ : ∃ j : Fin n, e j.succ ≠ 0 := by
        by_contra! hall; have : ∑ j : Fin n, e j.succ = 0 := Finset.sum_eq_zero fun j _ => hall j; omega
      have hprod0 : ∏ j : Fin n, (Pi.single (M := fun _ : Fin (n + 1) => ℝ) 0 1 j.succ) ^ e j.succ = 0 :=
        Finset.prod_eq_zero (Finset.mem_univ j₀) (by
          rw [Pi.single_eq_of_ne (Fin.succ_ne_zero j₀)]; exact zero_pow hj₀)
      rw [hprod0, mul_zero]

private theorem continuousOn_sylvesterMat4_det {X : Type*} [TopologicalSpace X] {s : Set X}
    (g : X → Polynomial ℝ) (hc : ∀ k : ℕ, ContinuousOn (fun x => (g x).coeff k) s) :
    ContinuousOn (fun x => (sylvesterMat4 (g x)).det) s := by
  have hrow_cont : ∀ r c : Fin 7, ContinuousOn (fun x => sylvesterMat4 (g x) r c) s := by
    have hconst : ContinuousOn (fun _ : X => (0 : ℝ)) s := continuousOn_const
    intro r c
    fin_cases r <;> fin_cases c <;>
      simp only [sylvesterMat4, Matrix.of_apply, Matrix.cons_val'] <;>
      first | exact hconst | exact hc _ | exact continuousOn_const.mul (hc _)
  have hsum_cont : ∀ (ι : Type) (I : Finset ι) (f : ι → X → ℝ),
      (∀ i ∈ I, ContinuousOn (f i) s) → ContinuousOn (fun x => ∑ i ∈ I, f i x) s := by
    intro ι I; classical
    induction I using Finset.induction_on with
    | empty => intro _ _; simpa using continuousOn_const
    | @insert a I ha ih =>
      intro f hf
      have heq : (fun x => ∑ i ∈ insert a I, f i x) = fun x => f a x + ∑ i ∈ I, f i x :=
        funext fun x => Finset.sum_insert ha
      rw [heq]; exact (hf a (Finset.mem_insert_self a I)).add (ih f fun i hi => hf i (Finset.mem_insert_of_mem hi))
  have hprod_cont : ∀ (ι : Type) (I : Finset ι) (f : ι → X → ℝ),
      (∀ i ∈ I, ContinuousOn (f i) s) → ContinuousOn (fun x => ∏ i ∈ I, f i x) s := by
    intro ι I; classical
    induction I using Finset.induction_on with
    | empty => intro _ _; simpa using continuousOn_const
    | @insert a I ha ih =>
      intro f hf
      have heq : (fun x => ∏ i ∈ insert a I, f i x) = fun x => f a x * ∏ i ∈ I, f i x :=
        funext fun x => Finset.prod_insert ha
      rw [heq]; exact (hf a (Finset.mem_insert_self a I)).mul (ih f fun i hi => hf i (Finset.mem_insert_of_mem hi))
  have hdet_eq : (fun x => (sylvesterMat4 (g x)).det) =
      fun x => ∑ σ : Equiv.Perm (Fin 7), (Equiv.Perm.sign σ : ℝ) * ∏ i : Fin 7, sylvesterMat4 (g x) (σ i) i :=
    funext fun x => by rw [Matrix.det_apply]; simp [Units.smul_def, zsmul_eq_mul]
  rw [hdet_eq]
  exact hsum_cont (Equiv.Perm (Fin 7)) Finset.univ _ fun σ _ =>
    continuousOn_const.mul (hprod_cont (Fin 7) Finset.univ _ fun i _ => hrow_cont (σ i) i)

/-- Plane-slice univariate polynomial `F'(X, y₀, y₁, ca φ * X + cb φ * y₀ + cc φ * y₁)`. -/
private def planeSlicePoly (F' : MvPolynomial (Fin 4) ℝ) (y₀ y₁ : ℝ)
    (ca cb cc : (Space →L[ℝ] ℝ) → ℝ) (φ : Space →L[ℝ] ℝ) : Polynomial ℝ :=
  MvPolynomial.aeval ![Polynomial.X, Polynomial.C y₀, Polynomial.C y₁,
    Polynomial.C (ca φ) * Polynomial.X + Polynomial.C (cb φ * y₀ + cc φ * y₁)] F'

private theorem continuousOn_planeSlicePoly_coeff
    (Q : MvPolynomial (Fin 4) ℝ) (y₀ y₁ : ℝ)
    (ca cb cc : (Space →L[ℝ] ℝ) → ℝ) (s : Set (Space →L[ℝ] ℝ))
    (hca : ContinuousOn ca s) (hcb : ContinuousOn cb s) (hcc : ContinuousOn cc s) :
    ∀ k : ℕ, ContinuousOn (fun φ : Space →L[ℝ] ℝ => (planeSlicePoly Q y₀ y₁ ca cb cc φ).coeff k) s := by
  induction Q using MvPolynomial.induction_on with
  | C r =>
    intro k
    have heq : (fun φ => (planeSlicePoly (MvPolynomial.C r) y₀ y₁ ca cb cc φ).coeff k) =
        fun _ => (Polynomial.C r).coeff k := funext fun φ => by simp [planeSlicePoly]
    rw [heq]; exact continuousOn_const
  | add p q hp hq =>
    intro k
    have heq : (fun φ => (planeSlicePoly (p + q) y₀ y₁ ca cb cc φ).coeff k) =
        fun φ => (planeSlicePoly p y₀ y₁ ca cb cc φ).coeff k + (planeSlicePoly q y₀ y₁ ca cb cc φ).coeff k :=
      funext fun φ => by simp [planeSlicePoly]
    rw [heq]; exact (hp k).add (hq k)
  | mul_X p i hp =>
    intro k
    match i with
    | ⟨0, _⟩ =>
      have heq : (fun φ => (planeSlicePoly (p * MvPolynomial.X 0) y₀ y₁ ca cb cc φ).coeff k) =
          fun φ => ((planeSlicePoly p y₀ y₁ ca cb cc φ) * Polynomial.X).coeff k :=
        funext fun φ => by simp [planeSlicePoly]
      change ContinuousOn (fun φ => (planeSlicePoly (p * MvPolynomial.X 0) y₀ y₁ ca cb cc φ).coeff k) s
      rw [heq]
      cases k with
      | zero => simpa [Polynomial.coeff_mul_X] using continuousOn_const
      | succ k => simpa [Polynomial.coeff_mul_X] using hp k
    | ⟨1, _⟩ =>
      have heq : (fun φ => (planeSlicePoly (p * MvPolynomial.X 1) y₀ y₁ ca cb cc φ).coeff k) =
          fun φ => (planeSlicePoly p y₀ y₁ ca cb cc φ).coeff k * y₀ :=
        funext fun φ => by simp [planeSlicePoly]
      change ContinuousOn (fun φ => (planeSlicePoly (p * MvPolynomial.X 1) y₀ y₁ ca cb cc φ).coeff k) s
      rw [heq]; exact (hp k).mul continuousOn_const
    | ⟨2, _⟩ =>
      have heq : (fun φ => (planeSlicePoly (p * MvPolynomial.X 2) y₀ y₁ ca cb cc φ).coeff k) =
          fun φ => (planeSlicePoly p y₀ y₁ ca cb cc φ).coeff k * y₁ :=
        funext fun φ => by simp [planeSlicePoly]
      change ContinuousOn (fun φ => (planeSlicePoly (p * MvPolynomial.X 2) y₀ y₁ ca cb cc φ).coeff k) s
      rw [heq]; exact (hp k).mul continuousOn_const
    | ⟨3, _⟩ =>
      have heq : (fun φ => (planeSlicePoly (p * MvPolynomial.X 3) y₀ y₁ ca cb cc φ).coeff k) =
          fun φ => (((planeSlicePoly p y₀ y₁ ca cb cc φ) * Polynomial.C (ca φ) * Polynomial.X).coeff k) +
            ((planeSlicePoly p y₀ y₁ ca cb cc φ).coeff k * (cb φ * y₀ + cc φ * y₁)) :=
        funext fun φ => by
          dsimp only [planeSlicePoly]
          rw [map_mul, MvPolynomial.aeval_X]
          change ((planeSlicePoly p y₀ y₁ ca cb cc φ) *
            (Polynomial.C (ca φ) * Polynomial.X + Polynomial.C (cb φ * y₀ + cc φ * y₁))).coeff k = _
          rw [mul_add, Polynomial.coeff_add, Polynomial.coeff_mul_C, ← mul_assoc]; rfl
      change ContinuousOn (fun φ => (planeSlicePoly (p * MvPolynomial.X 3) y₀ y₁ ca cb cc φ).coeff k) s
      rw [heq]
      have h1 : ContinuousOn (fun φ => ((planeSlicePoly p y₀ y₁ ca cb cc φ) * Polynomial.C (ca φ) * Polynomial.X).coeff k) s := by
        cases k with
        | zero => simpa using continuousOn_const
        | succ k => simp only [Polynomial.coeff_mul_X, Polynomial.coeff_mul_C]; exact (hp k).mul hca
      exact h1.add ((hp k).mul ((hcb.mul continuousOn_const).add (hcc.mul continuousOn_const)))

/-- If `G : MvPolynomial (Fin 3) ℝ` is homogeneous of degree 4, nonnegative on `ℝ³`, has
`G(1, 0, 0) ≠ 0`, and its slice `u ↦ G(u, y₀, y₁)` has nonzero `sylvesterMat4` determinant,
then `{u | G u = 0}` has a finite ray cover. -/
private theorem finite_rays_of_nonneg_quartic3_sylvester_ne_zero
    (G : MvPolynomial (Fin 3) ℝ) (hG_hom : G.IsHomogeneous 4)
    (hG_nn : ∀ u : Space3, 0 ≤ MvPolynomial.eval u G)
    (hG_100 : MvPolynomial.eval ![1, 0, 0] G ≠ 0) (y₀ y₁ : ℝ)
    (hsyl : (sylvesterMat4 ((MvPolynomial.finSuccEquiv ℝ 2 G).map (MvPolynomial.eval ![y₀, y₁]))).det ≠ 0) :
    HasFiniteRayCoverM {u : Space3 | MvPolynomial.eval u G = 0} := by
  have hG_ne : G ≠ 0 := fun h0 => hG_100 (by rw [h0, map_zero])
  obtain ⟨SqF, hSqF_prop, hSqF_cov⟩ := singular_rays_covered_by_sq_factors_mvPoly3 hG_hom hG_ne
  let sub1 : MvPolynomial (Fin 3) ℝ →ₐ[ℝ] Polynomial ℝ :=
    MvPolynomial.aeval ![Polynomial.X, Polynomial.C y₀, Polynomial.C y₁]
  have hsub1_eq (R : MvPolynomial (Fin 3) ℝ) :
      sub1 R = (MvPolynomial.finSuccEquiv ℝ 2 R).map (MvPolynomial.eval ![y₀, y₁]) := by
    apply Polynomial.funext; intro u; rw [mvPoly_eval_finSucc_e]
    dsimp [sub1]; induction R using MvPolynomial.induction_on with
    | C r => simp
    | add p q hp hq => rw [map_add, Polynomial.eval_add, map_add, hp, hq]
    | mul_X p i hp => rw [map_mul, Polynomial.eval_mul, map_mul, hp]; fin_cases i <;> simp
  have hSqF_empty : SqF = ∅ := by
    rw [Finset.eq_empty_iff_forall_notMem]; intro Q hQ
    obtain ⟨_, hQ_hom, hQ_deg, ⟨H, hGH⟩⟩ := hSqF_prop Q hQ
    have hQ_100 : MvPolynomial.eval ![1, 0, 0] Q ≠ 0 := fun h0 => hG_100 (by rw [hGH, map_mul, map_pow, h0]; simp)
    let q1 : Polynomial ℝ := sub1 Q
    have hq1_deg : 1 ≤ q1.natDegree := by
      have hqd : q1.coeff Q.totalDegree = MvPolynomial.eval ![1, 0, 0] Q := by
        dsimp [q1]; rw [hsub1_eq Q, (finSucc_map_deg_and_top_coeff Q hQ_hom ![y₀, y₁]).2]
        have h100 : (Pi.single (M := fun _ : Fin 3 => ℝ) 0 1 : Space3) = ![1, 0, 0] := by
          ext i; fin_cases i <;> simp
        rw [h100]
      exact hQ_deg.trans (Polynomial.le_natDegree_of_ne_zero (hqd.symm ▸ hQ_100))
    have hq1_degC : (q1.map Complex.ofRealHom).degree ≠ 0 := by
      have hne : q1.map Complex.ofRealHom ≠ 0 := fun h0 => by
        have := Polynomial.natDegree_map_eq_of_injective Complex.ofRealHom.injective q1
        rw [h0, Polynomial.natDegree_zero] at this; omega
      rw [Polynomial.degree_eq_natDegree hne, Polynomial.natDegree_map_eq_of_injective Complex.ofRealHom.injective]
      exact_mod_cast (by omega : q1.natDegree ≠ 0)
    obtain ⟨α, hα⟩ := IsAlgClosed.exists_root (q1.map Complex.ofRealHom) hq1_degC
    have hg_fac : (MvPolynomial.finSuccEquiv ℝ 2 G).map (MvPolynomial.eval ![y₀, y₁]) = q1 ^ 2 * sub1 H := by
      rw [← hsub1_eq G, hGH, map_mul, map_pow]
    have h1 : (((MvPolynomial.finSuccEquiv ℝ 2 G).map (MvPolynomial.eval ![y₀, y₁])).map Complex.ofRealHom).eval α = 0 := by
      rw [hg_fac, Polynomial.map_mul, Polynomial.map_pow, Polynomial.eval_mul, Polynomial.eval_pow,
        hα, zero_pow (by decide), zero_mul]
    have h2 : (((MvPolynomial.finSuccEquiv ℝ 2 G).map (MvPolynomial.eval ![y₀, y₁])).derivative.map Complex.ofRealHom).eval α = 0 := by
      rw [hg_fac, Polynomial.derivative_mul, Polynomial.derivative_pow]
      simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one, Polynomial.map_add, Polynomial.map_mul,
        Polynomial.map_pow, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_pow]
      rw [hα]; ring
    exact hsyl (sylvesterMat4_det_eq_zero_of_common_root (finSucc_map_deg_and_top_coeff G hG_hom ![y₀, y₁]).1 h1 h2)
  rw [hSqF_empty] at hSqF_cov
  refine hasFiniteRayCoverM_mono ?_ hSqF_cov
  intro u hu
  have hmin : IsLocalMin (fun w : Space3 => MvPolynomial.eval w G) u :=
    Filter.Eventually.of_forall fun w => by change MvPolynomial.eval u G ≤ MvPolynomial.eval w G; rw [hu]; exact hG_nn w
  exact ⟨hu, (fderiv_eval_eq_zero_iff_pderiv G u).mp hmin.fderiv_eq_zero, by simp⟩

private theorem finite_rays_ker_of_sylvester_ne_zero
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4)
    (M : Matrix (Fin 4) (Fin 4) ℝ) (hM_det : M.det ≠ 0)
    (hno : ¬ TheoremQ.HasProper4RLine (fun x => -MvPolynomial.eval x F))
    {a : Space} (ha : MvPolynomial.eval a F < 0)
    (y₀ y₁ : ℝ) (φ : Space →L[ℝ] ℝ)
    (hφ_ext : StrictlySupports (ClosedCone (fun y => -MvPolynomial.eval y F) a) φ.toLinearMap)
    (hφ3 : φ (fun i => M i 3) ≠ 0)
    (ca cb cc : ℝ)
    (hca : ca = -φ (fun i => M i 0) / φ (fun i => M i 3))
    (hcb : cb = -φ (fun i => M i 1) / φ (fun i => M i 3))
    (hcc : cc = -φ (fun i => M i 2) / φ (fun i => M i 3))
    (hlead : MvPolynomial.eval ![1, 0, 0, ca] (linPull M F) ≠ 0)
    (hsyl : (sylvesterMat4 (MvPolynomial.aeval ![Polynomial.X, Polynomial.C y₀, Polynomial.C y₁,
      Polynomial.C ca * Polynomial.X + Polynomial.C (cb * y₀ + cc * y₁)] (linPull M F))).det ≠ 0) :
    HasFiniteRayCoverM {x : Space | φ x = 0 ∧ MvPolynomial.eval x F = 0} := by
  classical
  let f : Space → ℝ := fun y => -MvPolynomial.eval y F
  have hf_cont : Continuous f := (continuous_eval_mvPoly_m F).neg
  have hf_scale : QuarticScaling f := fun c y => by dsimp [f]; rw [hF_hom.eval_smul]; ring
  have ha_pos : 0 < f a := by dsimp [f]; linarith
  let F' := linPull M F
  have hF'_hom : F'.IsHomogeneous 4 := linPull_isHomogeneous M hF_hom
  let col (j : Fin 4) : Space := fun i => M i j
  have hM_mv (x : Space) : M *ᵥ x = x 0 • col 0 + x 1 • col 1 + x 2 • col 2 + x 3 • col 3 := by
    ext i; simp [col, Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm]
  let sub4 : MvPolynomial (Fin 4) ℝ →ₐ[ℝ] MvPolynomial (Fin 3) ℝ :=
    MvPolynomial.aeval ![MvPolynomial.X 0, MvPolynomial.X 1, MvPolynomial.X 2,
      MvPolynomial.C ca * MvPolynomial.X 0 + MvPolynomial.C cb * MvPolynomial.X 1 +
      MvPolynomial.C cc * MvPolynomial.X 2]
  let G : MvPolynomial (Fin 3) ℝ := sub4 F'
  have hG_ev (u : Space3) :
      MvPolynomial.eval u G = MvPolynomial.eval ![u 0, u 1, u 2, ca * u 0 + cb * u 1 + cc * u 2] F' := by
    have hgen (Q : MvPolynomial (Fin 4) ℝ) :
        MvPolynomial.eval u (sub4 Q) = MvPolynomial.eval ![u 0, u 1, u 2, ca * u 0 + cb * u 1 + cc * u 2] Q := by
      induction Q using MvPolynomial.induction_on with
      | C r => simp [sub4]
      | add p q hp hq => rw [map_add, map_add, map_add, hp, hq]
      | mul_X p i hp => rw [map_mul, map_mul, map_mul, hp]; fin_cases i <;> simp [sub4]
    exact hgen F'
  have hG_hom : G.IsHomogeneous 4 := by
    have hX (i : Fin 4) : (sub4 (MvPolynomial.X i)).IsHomogeneous 1 := by
      have hx : sub4 (MvPolynomial.X i) =
          ![MvPolynomial.X 0, MvPolynomial.X 1, MvPolynomial.X 2,
            MvPolynomial.C ca * MvPolynomial.X 0 + MvPolynomial.C cb * MvPolynomial.X 1 +
            MvPolynomial.C cc * MvPolynomial.X 2] i := MvPolynomial.aeval_X _ i
      rw [hx]
      fin_cases i
      · exact MvPolynomial.isHomogeneous_X ℝ 0
      · exact MvPolynomial.isHomogeneous_X ℝ 1
      · exact MvPolynomial.isHomogeneous_X ℝ 2
      · refine MvPolynomial.IsHomogeneous.add (MvPolynomial.IsHomogeneous.add ?_ ?_) ?_
        · simpa using (MvPolynomial.isHomogeneous_C (Fin 3) ca).mul (MvPolynomial.isHomogeneous_X ℝ 0)
        · simpa using (MvPolynomial.isHomogeneous_C (Fin 3) cb).mul (MvPolynomial.isHomogeneous_X ℝ 1)
        · simpa using (MvPolynomial.isHomogeneous_C (Fin 3) cc).mul (MvPolynomial.isHomogeneous_X ℝ 2)
    change (sub4 F').IsHomogeneous 4
    rw [MvPolynomial.as_sum F', map_sum]
    refine MvPolynomial.IsHomogeneous.sum _ _ 4 fun d hd => ?_
    have hdeg : ∑ i ∈ d.support, d i = 4 := by
      have := hF'_hom (MvPolynomial.mem_support_iff.mp hd)
      simpa [Finsupp.weight_apply, Finsupp.sum] using this
    rw [MvPolynomial.monomial_eq, Finsupp.prod, map_mul, map_prod]
    have hC : sub4 (MvPolynomial.C (F'.coeff d)) = MvPolynomial.C (F'.coeff d) := by simp [sub4]
    rw [hC]
    have hprod : (∏ i ∈ d.support, sub4 (MvPolynomial.X i ^ d i)).IsHomogeneous 4 := by
      have hpr := MvPolynomial.IsHomogeneous.prod d.support
        (fun i => sub4 (MvPolynomial.X i ^ d i)) (fun i => d i) fun i _ => by
        rw [map_pow]; simpa using (hX i).pow (d i)
      rwa [hdeg] at hpr
    simpa only [zero_add] using (MvPolynomial.isHomogeneous_C (Fin 3) (F'.coeff d)).mul hprod
  have hG_nn (u : Space3) : 0 ≤ MvPolynomial.eval u G := by
    rw [hG_ev, eval_linPull]
    let x : Space := M *ᵥ ![u 0, u 1, u 2, ca * u 0 + cb * u 1 + cc * u 2]
    have hxφ : φ x = 0 := by
      have hx_eq : x = u 0 • col 0 + u 1 • col 1 + u 2 • col 2 + (ca * u 0 + cb * u 1 + cc * u 2) • col 3 :=
        hM_mv _
      rw [hx_eq, map_add, map_add, map_add, map_smul, map_smul, map_smul, map_smul]
      simp only [smul_eq_mul, col]
      rw [hca, hcb, hcc]; field_simp [hφ3]; ring
    by_cases hx0 : x = 0
    · change 0 ≤ MvPolynomial.eval x F; rw [hx0, hom_eval_zero hF_hom (by decide)]
    · have hxφ' : (φ : Space →ₗ[ℝ] ℝ) x = 0 := hxφ
      have hle := exterior_nonpos_of_no_proper4R_e hf_cont hf_scale hno ha_pos
        (fun hm => lt_irrefl (0 : ℝ) (hxφ' ▸ hφ_ext x hm hx0))
        (fun hm => lt_irrefl (0 : ℝ) (by have := hφ_ext (-x) hm (neg_ne_zero.mpr hx0); rwa [map_neg, hxφ', neg_zero] at this))
      dsimp [f] at hle; change 0 ≤ MvPolynomial.eval x F; linarith
  have hslice_eq : (MvPolynomial.finSuccEquiv ℝ 2 G).map (MvPolynomial.eval ![y₀, y₁]) =
      MvPolynomial.aeval ![Polynomial.X, Polynomial.C y₀, Polynomial.C y₁,
        Polynomial.C ca * Polynomial.X + Polynomial.C (cb * y₀ + cc * y₁)] F' := by
    apply Polynomial.funext; intro u; rw [mvPoly_eval_finSucc_e, hG_ev]
    have hev (Q : MvPolynomial (Fin 4) ℝ) :
        (MvPolynomial.aeval ![Polynomial.X, Polynomial.C y₀, Polynomial.C y₁,
          Polynomial.C ca * Polynomial.X + Polynomial.C (cb * y₀ + cc * y₁)] Q).eval u =
        MvPolynomial.eval ![u, y₀, y₁, ca * u + cb * y₀ + cc * y₁] Q := by
      induction Q using MvPolynomial.induction_on with
      | C r => simp
      | add p q hp hq => rw [map_add (MvPolynomial.aeval _), Polynomial.eval_add, map_add (MvPolynomial.eval _), hp, hq]
      | mul_X p i hp => rw [map_mul, Polynomial.eval_mul, map_mul, hp]; congr 1; match i with | ⟨0, _⟩ => simp | ⟨1, _⟩ => simp | ⟨2, _⟩ => simp | ⟨3, _⟩ => simp; ring
    rw [hev F']
    let w : Space3 := Fin.cons u (![y₀, y₁] : Fin 2 → ℝ)
    have hv : (![w 0, w 1, w 2, ca * w 0 + cb * w 1 + cc * w 2] : Space) =
        ![u, y₀, y₁, ca * u + cb * y₀ + cc * y₁] := by
      ext i; fin_cases i <;> rfl
    exact congrArg (fun v => MvPolynomial.eval v F') hv
  obtain ⟨S3, hS3⟩ := finite_rays_of_nonneg_quartic3_sylvester_ne_zero G hG_hom hG_nn
    (by rw [hG_ev]; simpa using hlead) y₀ y₁ (by rw [hslice_eq]; exact hsyl)
  let lift (u : Space3) : Space := M *ᵥ ![u 0, u 1, u 2, ca * u 0 + cb * u 1 + cc * u 2]
  refine ⟨S3.image lift, fun x ⟨hxφ, hxF⟩ hx0 => ?_⟩
  let z : Space := M⁻¹ *ᵥ x
  have hMz : M *ᵥ z = x := by
    simp [z, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det)]
  have hz3 : z 3 = ca * z 0 + cb * z 1 + cc * z 2 := by
    have h := hxφ; rw [← hMz, hM_mv] at h
    simp only [map_add, map_smul, smul_eq_mul, col] at h
    rw [hca, hcb, hcc]; field_simp [hφ3]; linarith
  let u : Space3 := ![z 0, z 1, z 2]
  have hu_ne : u ≠ 0 := fun hu0 => hx0 <| by
    have hz0' : z 0 = 0 := congrFun hu0 0
    have hz1' : z 1 = 0 := congrFun hu0 1
    have hz2' : z 2 = 0 := congrFun hu0 2
    have hz0 : z = 0 := by
      ext i
      match i with
      | ⟨0, _⟩ => exact hz0'
      | ⟨1, _⟩ => exact hz1'
      | ⟨2, _⟩ => exact hz2'
      | ⟨3, _⟩ => change z 3 = 0; rw [hz3, hz0', hz1', hz2']; ring
    rw [← hMz, hz0, Matrix.mulVec_zero]
  have hlift_u : lift u = x := by
    rw [← hMz]; dsimp only [lift]; congr 1; ext i; fin_cases i
    · rfl
    · rfl
    · rfl
    · exact hz3.symm
  have hGu : MvPolynomial.eval u G = 0 := by
    rw [hG_ev, eval_linPull]; change MvPolynomial.eval (lift u) F = 0; rw [hlift_u]; exact hxF
  obtain ⟨p, hpS, c, huc⟩ := hS3 u hGu hu_ne
  refine ⟨lift p, Finset.mem_image_of_mem _ hpS, c, ?_⟩
  rw [← hlift_u, huc]
  dsimp [lift]; rw [← Matrix.mulVec_smul]; congr 1; ext i
  match i with | ⟨0, _⟩ => simp | ⟨1, _⟩ => simp | ⟨2, _⟩ => simp | ⟨3, _⟩ => simp; ring

/-- **Universal `U_fin` (nonempty open set of exterior hyperplanes with finitely many real zeros):**
Uses `sylvesterMat4` + `exists_bezout_deriv_e` + `singular_rays_covered_by_sq_factors_mvPoly3`. -/
private theorem exists_open_finite_exterior_hyperplanes
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4) (hF_irr : Irreducible F)
    (hno : ¬ TheoremQ.HasProper4RLine (fun x => -MvPolynomial.eval x F))
    (hplane : NoNonnegativePositiveLine (fun x => -MvPolynomial.eval x F))
    {a : Space} (ha : MvPolynomial.eval a F < 0) :
    ∃ U_fin : Set (Space →L[ℝ] ℝ), IsOpen U_fin ∧ U_fin.Nonempty ∧
      (∀ φ ∈ U_fin, StrictlySupports (ClosedCone (fun y => -MvPolynomial.eval y F) a) φ.toLinearMap) ∧
      (∀ φ ∈ U_fin, HasFiniteRayCoverM {x : Space | φ x = 0 ∧ MvPolynomial.eval x F = 0}) := by
  classical
  let f : Space → ℝ := fun y => -MvPolynomial.eval y F
  have hf_cont : Continuous f := (continuous_eval_mvPoly_m F).neg
  have hf_scale : QuarticScaling f := fun c y => by dsimp [f]; rw [hF_hom.eval_smul]; ring
  have hgen : HasGenericTransversalLine f := by
    have hneg_irr : Irreducible (-F) := (Associated.irreducible_iff ⟨(-1 : (MvPolynomial (Fin 4) ℝ)ˣ), by simp⟩).mp hF_irr
    simpa [f] using hasGenericTransversalLine_of_irreducible (-F) hneg_irr
  have ha_pos : 0 < f a := by dsimp [f]; linarith
  obtain ⟨φ₀_lin, hφ₀_sup⟩ := exists_supporting_hyperplane_of_no_proper4R_e hf_cont hf_scale hno hplane hgen ha_pos
  let U_ext : Set (Space →L[ℝ] ℝ) := {φ | StrictlySupports (ClosedCone f a) φ.toLinearMap}
  have hUext_open : IsOpen U_ext := isOpen_strictSupport_set hf_scale ha_pos
  let φ₀ : Space →L[ℝ] ℝ := φ₀_lin.toContinuousLinearMap
  have hφ₀_ne : φ₀_lin ≠ 0 := strictSupport_ne_zero hf_scale ha_pos hφ₀_sup
  obtain ⟨M, hM_det, hφ₀_c0, hφ₀_c1, hφ₀_c2, hφ₀_c3, hF'_1000⟩ :=
    exists_adapted_basis_for_hyperplane F hF_hom hF_irr φ₀_lin hφ₀_ne
  let F' : MvPolynomial (Fin 4) ℝ := linPull M F
  have hF'_hom : F'.IsHomogeneous 4 := linPull_isHomogeneous M hF_hom
  have hF'_irr : Irreducible F' := irreducible_linPull hM_det hF_irr
  let col (j : Fin 4) : Space := fun i => M i j
  have hφ₀_col : φ₀ (col 0) = 0 ∧ φ₀ (col 1) = 0 ∧ φ₀ (col 2) = 0 ∧ φ₀ (col 3) = 1 :=
    ⟨hφ₀_c0, hφ₀_c1, hφ₀_c2, hφ₀_c3⟩
  let P : Polynomial (MvPolynomial (Fin 3) ℝ) := MvPolynomial.finSuccEquiv ℝ 3 F'
  have hP_irr : Irreducible P :=
    (MulEquiv.irreducible_iff (MvPolynomial.finSuccEquiv ℝ 3).toRingEquiv.toMulEquiv).mpr hF'_irr
  have h1000_eq : (Pi.single (M := fun _ : Fin 4 => ℝ) 0 1 : Space) = ![1, 0, 0, 0] := by
    ext i; fin_cases i <;> simp
  have hP_deg4 : P.natDegree = 4 ∧ P.coeff 4 = MvPolynomial.C (MvPolynomial.eval ![1, 0, 0, 0] F') := by
    have hc4_eq : P.coeff 4 = MvPolynomial.C (MvPolynomial.eval ![1, 0, 0, 0] F') := by
      apply sub_eq_zero.mp; refine mvPoly_eq_zero_of_box_e _ 0 1 one_pos fun y _ => ?_
      rw [map_sub, MvPolynomial.eval_C, ← Polynomial.coeff_map,
        (finSucc_map_deg_and_top_coeff F' hF'_hom y).2, h1000_eq, sub_self]
    have hdeg_le : P.natDegree ≤ 4 := by
      refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun k hk => ?_
      refine mvPoly_eq_zero_of_box_e _ 0 1 one_pos fun y _ => ?_
      rw [← Polynomial.coeff_map]
      exact Polynomial.coeff_eq_zero_of_natDegree_lt (lt_of_le_of_lt (finSucc_map_deg_and_top_coeff F' hF'_hom y).1 hk)
    have hdeg_ge : 4 ≤ P.natDegree := Polynomial.le_natDegree_of_ne_zero (by
      rw [hc4_eq]; exact fun h0 => hF'_1000 (by simpa using congrArg (MvPolynomial.eval 0) h0))
    exact ⟨by omega, hc4_eq⟩
  obtain ⟨A, B, D, hD_ne, hbez⟩ := exists_bezout_deriv_e P hP_irr (by omega)
  let e1star : Space →L[ℝ] ℝ := (ContinuousLinearMap.proj 1).comp M⁻¹.mulVecLin.toContinuousLinearMap
  have hφ_cont : Continuous (fun b : ℝ => φ₀ - b • e1star) :=
    continuous_const.sub (continuous_id.smul continuous_const)
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp (hUext_open.preimage hφ_cont) (0 : ℝ)
    (by simpa [U_ext, φ₀] using hφ₀_sup)
  obtain ⟨y₀, hy₀_box, hy₀_D⟩ : ∃ y : Space3, (∀ i, |y i - ![1, 0, 0] i| < min (1 / 2) (r / 4)) ∧
      MvPolynomial.eval y D ≠ 0 := by
    by_contra! hall
    exact hD_ne (mvPoly_eq_zero_of_box_e D ![1, 0, 0] (min (1 / 2) (r / 4)) (lt_min (by norm_num) (by positivity)) hall)
  have hy0_pos : 1 / 2 < y₀ 0 := by
    have h := (abs_lt.mp ((hy₀_box 0).trans_le (min_le_left _ _))).1; simp at h; linarith
  let b₀ : ℝ := y₀ 2 / y₀ 0
  have hb0_lt : |b₀| < r := by
    have h2 : |y₀ 2| < r / 4 := by simpa using (hy₀_box 2).trans_le (min_le_right _ _)
    rw [show |b₀| = |y₀ 2| / y₀ 0 by rw [abs_div, abs_of_pos (by linarith : 0 < y₀ 0)]]
    rw [div_lt_iff₀ (by linarith : 0 < y₀ 0)]; nlinarith
  let φ₁ : Space →L[ℝ] ℝ := φ₀ - b₀ • e1star
  have hφ₁_ext : φ₁ ∈ U_ext := hball (by simpa [Metric.mem_ball, Real.dist_eq] using hb0_lt)
  let coeff_a (φ : Space →L[ℝ] ℝ) : ℝ := -φ (col 0) / φ (col 3)
  let coeff_b (φ : Space →L[ℝ] ℝ) : ℝ := -φ (col 1) / φ (col 3)
  let coeff_c (φ : Space →L[ℝ] ℝ) : ℝ := -φ (col 2) / φ (col 3)
  let gOf : (Space →L[ℝ] ℝ) → Polynomial ℝ := planeSlicePoly F' (y₀ 0) (y₀ 1) coeff_a coeff_b coeff_c
  have hgOf_ev (φ : Space →L[ℝ] ℝ) (u : ℝ) :
      (gOf φ).eval u = MvPolynomial.eval ![u, y₀ 0, y₀ 1, coeff_a φ * u + coeff_b φ * y₀ 0 + coeff_c φ * y₀ 1] F' := by
    have hgen_ev (Q : MvPolynomial (Fin 4) ℝ) :
        (planeSlicePoly Q (y₀ 0) (y₀ 1) coeff_a coeff_b coeff_c φ).eval u =
        MvPolynomial.eval ![u, y₀ 0, y₀ 1, coeff_a φ * u + coeff_b φ * y₀ 0 + coeff_c φ * y₀ 1] Q := by
      induction Q using MvPolynomial.induction_on with
      | C c => simp [planeSlicePoly]
      | add p q hp hq =>
        dsimp only [planeSlicePoly] at hp hq ⊢
        rw [map_add (MvPolynomial.aeval _), Polynomial.eval_add, map_add (MvPolynomial.eval _), hp, hq]
      | mul_X p i hp =>
        dsimp only [planeSlicePoly] at hp ⊢
        rw [map_mul, Polynomial.eval_mul, map_mul, hp, MvPolynomial.aeval_X, MvPolynomial.eval_X]
        congr 1; match i with | ⟨0, _⟩ => simp | ⟨1, _⟩ => simp | ⟨2, _⟩ => simp | ⟨3, _⟩ => simp; ring
    exact hgen_ev F'
  have hMinv_col (j : Fin 4) : M⁻¹ *ᵥ col j = Pi.single j 1 := by
    have h1 : col j = M *ᵥ Pi.single j 1 := by ext i; simp [col, Matrix.mulVec, dotProduct, Pi.single_apply]
    rw [h1, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hM_det), Matrix.one_mulVec]
  have hφ₁_cols : φ₁ (col 0) = 0 ∧ φ₁ (col 1) = -b₀ ∧ φ₁ (col 2) = 0 ∧ φ₁ (col 3) = 1 := by
    have he1 (j : Fin 4) : e1star (col j) = (Pi.single (M := fun _ : Fin 4 => ℝ) j 1) 1 := by
      change (M⁻¹ *ᵥ col j) 1 = _; rw [hMinv_col]
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp [φ₁, hφ₀_col.1, he1 0]
    · simp [φ₁, hφ₀_col.2.1, he1 1]
    · simp [φ₁, hφ₀_col.2.2.1, he1 2]
    · simp [φ₁, hφ₀_col.2.2.2, he1 3]
  have hgOf_φ₁ : gOf φ₁ = P.map (MvPolynomial.eval y₀) := by
    apply Polynomial.funext; intro u
    rw [hgOf_ev, mvPoly_eval_finSucc_e]
    have ha1 : coeff_a φ₁ = 0 := by simp [coeff_a, hφ₁_cols]
    have hb1 : coeff_b φ₁ = b₀ := by simp [coeff_b, hφ₁_cols]
    have hc1 : coeff_c φ₁ = 0 := by simp [coeff_c, hφ₁_cols]
    have hcons : ![u, y₀ 0, y₀ 1, coeff_a φ₁ * u + coeff_b φ₁ * y₀ 0 + coeff_c φ₁ * y₀ 1] = Fin.cons u y₀ := by
      ext i; fin_cases i
      · rfl
      · rfl
      · rfl
      · change coeff_a φ₁ * u + coeff_b φ₁ * y₀ 0 + coeff_c φ₁ * y₀ 1 = y₀ 2
        rw [ha1, hb1, hc1]; simp [b₀, div_mul_cancel₀ _ (show y₀ 0 ≠ 0 by linarith)]
    rw [hcons]
  have hφ₁_syl : (sylvesterMat4 (gOf φ₁)).det ≠ 0 := by
    rw [hgOf_φ₁]
    have hdeg4 : (P.map (MvPolynomial.eval y₀)).natDegree = 4 := by
      have hle : (P.map (MvPolynomial.eval y₀)).natDegree ≤ 4 := (finSucc_map_deg_and_top_coeff F' hF'_hom y₀).1
      have hge : 4 ≤ (P.map (MvPolynomial.eval y₀)).natDegree := Polynomial.le_natDegree_of_ne_zero (by
        rw [Polynomial.coeff_map, hP_deg4.2, MvPolynomial.eval_C]; exact hF'_1000)
      omega
    have hcop : IsCoprime (P.map (MvPolynomial.eval y₀)) (P.map (MvPolynomial.eval y₀)).derivative := by
      let c := MvPolynomial.eval y₀ D
      refine ⟨Polynomial.C c⁻¹ * A.map (MvPolynomial.eval y₀),
        Polynomial.C c⁻¹ * B.map (MvPolynomial.eval y₀), ?_⟩
      have hm := congrArg (Polynomial.map (MvPolynomial.eval y₀)) hbez
      simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_C, ← Polynomial.derivative_map] at hm
      calc _ = Polynomial.C c⁻¹ * (A.map (MvPolynomial.eval y₀) * P.map (MvPolynomial.eval y₀) +
            B.map (MvPolynomial.eval y₀) * (P.map (MvPolynomial.eval y₀)).derivative) := by ring
        _ = Polynomial.C c⁻¹ * Polynomial.C c := by rw [hm]
        _ = 1 := by rw [← map_mul, inv_mul_cancel₀ hy₀_D, map_one]
    exact sylvesterMat4_det_ne_zero_of_coprime hdeg4 hcop
  have hca : ContinuousOn coeff_a {φ | φ (col 3) ≠ 0} :=
    ((ContinuousLinearMap.apply ℝ ℝ (col 0)).continuous.neg.continuousOn).div
      (ContinuousLinearMap.apply ℝ ℝ (col 3)).continuous.continuousOn (fun _ h => h)
  have hcb : ContinuousOn coeff_b {φ | φ (col 3) ≠ 0} :=
    ((ContinuousLinearMap.apply ℝ ℝ (col 1)).continuous.neg.continuousOn).div
      (ContinuousLinearMap.apply ℝ ℝ (col 3)).continuous.continuousOn (fun _ h => h)
  have hcc : ContinuousOn coeff_c {φ | φ (col 3) ≠ 0} :=
    ((ContinuousLinearMap.apply ℝ ℝ (col 2)).continuous.neg.continuousOn).div
      (ContinuousLinearMap.apply ℝ ℝ (col 3)).continuous.continuousOn (fun _ h => h)
  have hcont_c : ∀ k : ℕ, ContinuousOn (fun φ : Space →L[ℝ] ℝ => (gOf φ).coeff k) {φ | φ (col 3) ≠ 0} :=
    continuousOn_planeSlicePoly_coeff F' (y₀ 0) (y₀ 1) coeff_a coeff_b coeff_c _ hca hcb hcc
  have hopen_3 : IsOpen {φ : Space →L[ℝ] ℝ | φ (col 3) ≠ 0} :=
    isOpen_ne_fun (ContinuousLinearMap.apply ℝ ℝ (col 3)).continuous continuous_const
  have hcont_det : ContinuousOn (fun φ : Space →L[ℝ] ℝ => (sylvesterMat4 (gOf φ)).det) {φ | φ (col 3) ≠ 0} :=
    continuousOn_sylvesterMat4_det gOf hcont_c
  have hcont_lead : ContinuousOn (fun φ : Space →L[ℝ] ℝ => MvPolynomial.eval ![1, 0, 0, coeff_a φ] F') {φ | φ (col 3) ≠ 0} :=
    (continuous_eval_mvPoly_m F').comp_continuousOn (continuousOn_pi.mpr fun i => by
      fin_cases i
      · exact continuousOn_const
      · exact continuousOn_const
      · exact continuousOn_const
      · exact hca)
  let U_fin : Set (Space →L[ℝ] ℝ) :=
    U_ext ∩ {φ | φ (col 3) ≠ 0} ∩
      ({φ | φ (col 3) ≠ 0} ∩ {φ | (sylvesterMat4 (gOf φ)).det ≠ 0}) ∩
      ({φ | φ (col 3) ≠ 0} ∩ {φ | MvPolynomial.eval ![1, 0, 0, coeff_a φ] F' ≠ 0})
  have hUfin_open : IsOpen U_fin := by
    have ho1 : IsOpen ({φ : Space →L[ℝ] ℝ | φ (col 3) ≠ 0} ∩ {φ | (sylvesterMat4 (gOf φ)).det ≠ 0}) :=
      hcont_det.isOpen_inter_preimage hopen_3 isOpen_ne
    have ho2 : IsOpen ({φ : Space →L[ℝ] ℝ | φ (col 3) ≠ 0} ∩ {φ | MvPolynomial.eval ![1, 0, 0, coeff_a φ] F' ≠ 0}) :=
      hcont_lead.isOpen_inter_preimage hopen_3 isOpen_ne
    exact ((hUext_open.inter hopen_3).inter ho1).inter ho2
  have hφ₁_mem : φ₁ ∈ U_fin := by
    have h3 : φ₁ (col 3) ≠ 0 := by rw [hφ₁_cols.2.2.2]; exact one_ne_zero
    have ha0 : coeff_a φ₁ = 0 := by simp [coeff_a, hφ₁_cols]
    exact ⟨⟨⟨hφ₁_ext, h3⟩, h3, hφ₁_syl⟩, h3, by
      change MvPolynomial.eval ![1, 0, 0, coeff_a φ₁] F' ≠ 0; rw [ha0]; exact hF'_1000⟩
  exact ⟨U_fin, hUfin_open, ⟨φ₁, hφ₁_mem⟩, fun φ hφ => hφ.1.1.1, fun φ hφ =>
    finite_rays_ker_of_sylvester_ne_zero F hF_hom M hM_det hno ha (y₀ 0) (y₀ 1) φ
      hφ.1.1.1 hφ.1.1.2 (coeff_a φ) (coeff_b φ) (coeff_c φ) rfl rfl rfl hφ.2.2 hφ.1.2.2⟩

/-! ### Section 4: Planar Double Conic Reduction & Two-Conics Impossibility -/

private theorem exists_invertible_matrix3_with_first_col (v : Space3) (hv : v ≠ 0) :
    ∃ M : Matrix (Fin 3) (Fin 3) ℝ, M.det ≠ 0 ∧ (fun i => M i 0) = v := by
  obtain ⟨k, hk⟩ : ∃ k : Fin 3, v k ≠ 0 := by by_contra! h; exact hv (funext h)
  let cols : Fin 3 → Space3 := fun j =>
    match j with
    | 0 => v
    | 1 => Pi.single (k.succAbove 0) 1
    | 2 => Pi.single (k.succAbove 1) 1
  refine ⟨Matrix.of fun i j => cols j i, ?_, rfl⟩
  fin_cases k <;> (simp [cols, Matrix.det_fin_three, Fin.succAbove]; simpa using hk)

private theorem isHomogeneous_of_eval_smul {m : ℕ} {P : MvPolynomial (Fin m) ℝ} {n : ℕ}
    (hsc : ∀ (t : ℝ) (u : Fin m → ℝ), MvPolynomial.eval (t • u) P = t ^ n * MvPolynomial.eval u P) :
    P.IsHomogeneous n := by
  intro d hd
  by_contra hne
  have hdeg_ne : Finsupp.degree d ≠ n := by
    intro heq; apply hne
    change (Finsupp.weight (1 : Fin m → ℕ)) d = n
    simp only [Finsupp.weight_apply, Finsupp.sum, Pi.one_apply, smul_eq_mul, mul_one]
    exact heq
  have hzero : MvPolynomial.homogeneousComponent (Finsupp.degree d) P = 0 := by
    apply mvPoly_eq_zero_of_box_e _ 0 1 one_pos; intro u _
    let q : Polynomial ℝ := ∑ k ∈ Finset.range (P.totalDegree + 1),
      Polynomial.C (MvPolynomial.eval u (MvPolynomial.homogeneousComponent k P)) * Polynomial.X ^ k
    have hq_ev (t : ℝ) : q.eval t = t ^ n * MvPolynomial.eval u P := by
      rw [← hsc t u]
      have hsum := MvPolynomial.sum_homogeneousComponent P
      conv_rhs => rw [← hsum]
      rw [map_sum]
      change (Polynomial.evalRingHom t) (∑ k ∈ Finset.range (P.totalDegree + 1), _) = _
      rw [map_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      change (Polynomial.C (MvPolynomial.eval u (MvPolynomial.homogeneousComponent k P)) *
        Polynomial.X ^ k).eval t = _
      rw [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X,
        (MvPolynomial.homogeneousComponent_isHomogeneous k P).eval_smul, mul_comm]
    have hq_eq : q = Polynomial.C (MvPolynomial.eval u P) * Polynomial.X ^ n :=
      Polynomial.funext fun t => by
        rw [hq_ev, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X, mul_comm]
    have hle : Finsupp.degree d < P.totalDegree + 1 :=
      Nat.lt_succ_of_le (MvPolynomial.le_totalDegree (MvPolynomial.mem_support_iff.mpr hd))
    have hcoeff := congrArg (fun p : Polynomial ℝ => p.coeff (Finsupp.degree d)) hq_eq
    rw [← Polynomial.lcoeff_apply, map_sum] at hcoeff
    simp only [Polynomial.lcoeff_apply, Polynomial.coeff_C_mul_X_pow] at hcoeff
    rw [Finset.sum_eq_single (Finsupp.degree d)] at hcoeff
    · simpa [hdeg_ne] using hcoeff
    · intro k _ hkd; simp [Ne.symm hkd]
    · intro hm; exact absurd (Finset.mem_range.mpr hle) hm
  have hc := congrArg (fun p : MvPolynomial (Fin m) ℝ => p.coeff d) hzero
  simp [MvPolynomial.coeff_homogeneousComponent] at hc; exact hd hc

private theorem hasDerivAt_eval_mvPoly_coord {m : ℕ} (P : MvPolynomial (Fin m) ℝ)
    (u : Fin m → ℝ) (j : Fin m) :
    HasDerivAt (fun t : ℝ => MvPolynomial.eval (u + t • Pi.single j 1) P)
      (MvPolynomial.eval u (MvPolynomial.pderiv j P)) 0 := by
  have hline : HasDerivAt (fun t : ℝ => u + t • Pi.single j (1 : ℝ)) (Pi.single j 1) 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (Pi.single j (1 : ℝ))).const_add u
  have hf : HasFDerivAt (fun y : Fin m → ℝ => MvPolynomial.eval y P)
      (∑ i : Fin m, MvPolynomial.eval u (MvPolynomial.pderiv i P) •
        ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin m => ℝ) i)
      (u + (0 : ℝ) • Pi.single j 1) := by
    simpa using hasFDerivAt_eval_mvPoly_m P u
  have hcomp := hf.comp_hasDerivAt 0 hline
  have hval : (∑ i : Fin m, MvPolynomial.eval u (MvPolynomial.pderiv i P) •
      ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin m => ℝ) i) (Pi.single j 1) =
      MvPolynomial.eval u (MvPolynomial.pderiv j P) := by
    simp [Pi.single_apply]
  rw [hval] at hcomp; exact hcomp

private theorem hom0_eq_C_m {m : ℕ} {K : Type*} [CommRing K] {P : MvPolynomial (Fin m) K}
    (hP : P.IsHomogeneous 0) : P = MvPolynomial.C (P.coeff 0) := by
  ext d
  by_cases hd : d = 0
  · subst hd; simp [MvPolynomial.coeff_C]
  · rw [MvPolynomial.coeff_C, ite_eq_right_iff.mpr (fun h => absurd h.symm hd)]
    apply hP.coeff_eq_zero
    intro h0
    apply hd; ext i
    have hle : d i ≤ Finsupp.degree d := by
      change d i ≤ d.sum (fun _ k => k)
      by_cases hi : i ∈ d.support
      · exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) hi
      · simp [Finsupp.notMem_support_iff.mp hi]
    have hdeg0 : Finsupp.degree d = 0 := by
      simpa [Finsupp.degree, Finsupp.weight_apply] using h0
    change d i = 0; omega

private theorem hom1_mvPoly3_decomp (P : MvPolynomial (Fin 3) ℝ) (hP : P.IsHomogeneous 1) :
    ∃ a0 a1 a2 : ℝ,
      P = MvPolynomial.C a0 * MvPolynomial.X 0 + MvPolynomial.C a1 * MvPolynomial.X 1 +
          MvPolynomial.C a2 * MvPolynomial.X 2 := by
  let a0 := P.coeff (Finsupp.single 0 1)
  let a1 := P.coeff (Finsupp.single 1 1)
  let a2 := P.coeff (Finsupp.single 2 1)
  refine ⟨a0, a1, a2, ?_⟩
  let R : MvPolynomial (Fin 3) ℝ :=
    MvPolynomial.C a0 * MvPolynomial.X 0 + MvPolynomial.C a1 * MvPolynomial.X 1 +
    MvPolynomial.C a2 * MvPolynomial.X 2
  have hR_hom : R.IsHomogeneous 1 := by
    have hX (i : Fin 3) (a : ℝ) : (MvPolynomial.C a * MvPolynomial.X i).IsHomogeneous 1 := by
      simpa using (MvPolynomial.isHomogeneous_C (Fin 3) a).mul (MvPolynomial.isHomogeneous_X ℝ i)
    exact ((hX 0 a0).add (hX 1 a1)).add (hX 2 a2)
  have hne01 : Finsupp.single (0 : Fin 3) 1 ≠ Finsupp.single 1 1 := fun h => by
    have := congrFun (congrArg DFunLike.coe h) 0; simp at this
  have hne02 : Finsupp.single (0 : Fin 3) 1 ≠ Finsupp.single 2 1 := fun h => by
    have := congrFun (congrArg DFunLike.coe h) 0; simp at this
  have hne12 : Finsupp.single (1 : Fin 3) 1 ≠ Finsupp.single 2 1 := fun h => by
    have := congrFun (congrArg DFunLike.coe h) 1; simp at this
  ext d
  by_cases hd : d 0 + d 1 + d 2 = 1
  · have hcases : d = Finsupp.single 0 1 ∨ d = Finsupp.single 1 1 ∨ d = Finsupp.single 2 1 := by
      have h012 : (d 0 = 1 ∧ d 1 = 0 ∧ d 2 = 0) ∨ (d 0 = 0 ∧ d 1 = 1 ∧ d 2 = 0) ∨
          (d 0 = 0 ∧ d 1 = 0 ∧ d 2 = 1) := by omega
      rcases h012 with ⟨h0, h1, h2⟩ | ⟨h0, h1, h2⟩ | ⟨h0, h1, h2⟩
      · left; ext i; fin_cases i <;> simp [h0, h1, h2]
      · right; left; ext i; fin_cases i <;> simp [h0, h1, h2]
      · right; right; ext i; fin_cases i <;> simp [h0, h1, h2]
    rcases hcases with rfl | rfl | rfl <;>
      simp [a0, a1, a2, MvPolynomial.coeff_C_mul, MvPolynomial.coeff_X,
        hne01, hne02, hne12, hne01.symm, hne02.symm, hne12.symm]
  · have hne : Finsupp.degree d ≠ 1 := by
      change ∑ i ∈ d.support, d i ≠ 1
      rw [Finset.sum_subset (Finset.subset_univ d.support) (fun i _ hi => by
        simpa [Finsupp.mem_support_iff] using hi), Fin.sum_univ_three]
      exact hd
    rw [hP.coeff_eq_zero hne, hR_hom.coeff_eq_zero hne]

private theorem hom2_mvPoly3_decomp (P : MvPolynomial (Fin 3) ℝ) (hP : P.IsHomogeneous 2) :
    ∃ a00 a01 a02 a11 a12 a22 : ℝ,
      P = MvPolynomial.C a00 * MvPolynomial.X 0 ^ 2 +
          MvPolynomial.C a01 * MvPolynomial.X 0 * MvPolynomial.X 1 +
          MvPolynomial.C a02 * MvPolynomial.X 0 * MvPolynomial.X 2 +
          MvPolynomial.C a11 * MvPolynomial.X 1 ^ 2 +
          MvPolynomial.C a12 * MvPolynomial.X 1 * MvPolynomial.X 2 +
          MvPolynomial.C a22 * MvPolynomial.X 2 ^ 2 := by
  let d00 : Fin 3 →₀ ℕ := Finsupp.single 0 2
  let d01 : Fin 3 →₀ ℕ := Finsupp.single 0 1 + Finsupp.single 1 1
  let d02 : Fin 3 →₀ ℕ := Finsupp.single 0 1 + Finsupp.single 2 1
  let d11 : Fin 3 →₀ ℕ := Finsupp.single 1 2
  let d12 : Fin 3 →₀ ℕ := Finsupp.single 1 1 + Finsupp.single 2 1
  let d22 : Fin 3 →₀ ℕ := Finsupp.single 2 2
  refine ⟨P.coeff d00, P.coeff d01, P.coeff d02, P.coeff d11, P.coeff d12, P.coeff d22, ?_⟩
  have hsq (i : Fin 3) (a : ℝ) :
      MvPolynomial.C a * (MvPolynomial.X i : MvPolynomial (Fin 3) ℝ) ^ 2 =
        MvPolynomial.monomial (Finsupp.single i 2) a := by
    rw [sq, MvPolynomial.X, MvPolynomial.C_apply, MvPolynomial.monomial_mul_monomial,
      MvPolynomial.monomial_mul_monomial, mul_one, mul_one, zero_add, ← Finsupp.single_add]
  have hpr (i j : Fin 3) (a : ℝ) :
      MvPolynomial.C a * (MvPolynomial.X i : MvPolynomial (Fin 3) ℝ) * MvPolynomial.X j =
        MvPolynomial.monomial (Finsupp.single i 1 + Finsupp.single j 1) a := by
    rw [MvPolynomial.X, MvPolynomial.X, MvPolynomial.C_apply, MvPolynomial.monomial_mul_monomial,
      MvPolynomial.monomial_mul_monomial, mul_one, mul_one, zero_add]
  rw [hsq 0, hpr 0 1, hpr 0 2, hsq 1, hpr 1 2, hsq 2]
  have hR_hom : (MvPolynomial.monomial d00 (P.coeff d00) + MvPolynomial.monomial d01 (P.coeff d01) +
      MvPolynomial.monomial d02 (P.coeff d02) + MvPolynomial.monomial d11 (P.coeff d11) +
      MvPolynomial.monomial d12 (P.coeff d12) + MvPolynomial.monomial d22 (P.coeff d22)).IsHomogeneous 2 := by
    have hm (d : Fin 3 →₀ ℕ) (hd : d 0 + d 1 + d 2 = 2) (a : ℝ) :
        (MvPolynomial.monomial d a).IsHomogeneous 2 := by
      intro e he
      have hed : d = e := by
        by_contra hne; exact he (by simp [MvPolynomial.coeff_monomial, hne])
      subst hed
      simp only [Finsupp.weight_apply, Finsupp.sum, Pi.one_apply, smul_eq_mul, mul_one]
      rw [Finset.sum_subset (Finset.subset_univ d.support) (fun i _ hi => by
        simpa [Finsupp.mem_support_iff] using hi), Fin.sum_univ_three]
      exact hd
    exact (((((hm d00 (by simp [d00]) _).add (hm d01 (by simp [d01]) _)).add
      (hm d02 (by simp [d02]) _)).add (hm d11 (by simp [d11]) _)).add
      (hm d12 (by simp [d12]) _)).add (hm d22 (by simp [d22]) _)
  ext d
  by_cases hd : d 0 + d 1 + d 2 = 2
  · have hcases : d = d00 ∨ d = d01 ∨ d = d02 ∨ d = d11 ∨ d = d12 ∨ d = d22 := by
      have h012 : (d 0 = 2 ∧ d 1 = 0 ∧ d 2 = 0) ∨ (d 0 = 1 ∧ d 1 = 1 ∧ d 2 = 0) ∨
          (d 0 = 1 ∧ d 1 = 0 ∧ d 2 = 1) ∨ (d 0 = 0 ∧ d 1 = 2 ∧ d 2 = 0) ∨
          (d 0 = 0 ∧ d 1 = 1 ∧ d 2 = 1) ∨ (d 0 = 0 ∧ d 1 = 0 ∧ d 2 = 2) := by omega
      rcases h012 with ⟨h0, h1, h2⟩ | ⟨h0, h1, h2⟩ | ⟨h0, h1, h2⟩ | ⟨h0, h1, h2⟩ | ⟨h0, h1, h2⟩ | ⟨h0, h1, h2⟩
      · left; ext i; fin_cases i <;> simp [d00, h0, h1, h2]
      · right; left; ext i; fin_cases i <;> simp [d01, h0, h1, h2]
      · right; right; left; ext i; fin_cases i <;> simp [d02, h0, h1, h2]
      · right; right; right; left; ext i; fin_cases i <;> simp [d11, h0, h1, h2]
      · right; right; right; right; left; ext i; fin_cases i <;> simp [d12, h0, h1, h2]
      · right; right; right; right; right; ext i; fin_cases i <;> simp [d22, h0, h1, h2]
    have hne01 : d00 ≠ d01 := fun h => by have := congrFun (congrArg DFunLike.coe h) 0; simp [d00, d01] at this
    have hne02 : d00 ≠ d02 := fun h => by have := congrFun (congrArg DFunLike.coe h) 0; simp [d00, d02] at this
    have hne03 : d00 ≠ d11 := fun h => by have := congrFun (congrArg DFunLike.coe h) 0; simp [d00, d11] at this
    have hne04 : d00 ≠ d12 := fun h => by have := congrFun (congrArg DFunLike.coe h) 0; simp [d00, d12] at this
    have hne05 : d00 ≠ d22 := fun h => by have := congrFun (congrArg DFunLike.coe h) 0; simp [d00, d22] at this
    have hne12 : d01 ≠ d02 := fun h => by have := congrFun (congrArg DFunLike.coe h) 1; simp [d01, d02] at this
    have hne13 : d01 ≠ d11 := fun h => by have := congrFun (congrArg DFunLike.coe h) 0; simp [d01, d11] at this
    have hne14 : d01 ≠ d12 := fun h => by have := congrFun (congrArg DFunLike.coe h) 0; simp [d01, d12] at this
    have hne15 : d01 ≠ d22 := fun h => by have := congrFun (congrArg DFunLike.coe h) 0; simp [d01, d22] at this
    have hne23 : d02 ≠ d11 := fun h => by have := congrFun (congrArg DFunLike.coe h) 0; simp [d02, d11] at this
    have hne24 : d02 ≠ d12 := fun h => by have := congrFun (congrArg DFunLike.coe h) 0; simp [d02, d12] at this
    have hne25 : d02 ≠ d22 := fun h => by have := congrFun (congrArg DFunLike.coe h) 0; simp [d02, d22] at this
    have hne34 : d11 ≠ d12 := fun h => by have := congrFun (congrArg DFunLike.coe h) 1; simp [d11, d12] at this
    have hne35 : d11 ≠ d22 := fun h => by have := congrFun (congrArg DFunLike.coe h) 1; simp [d11, d22] at this
    have hne45 : d12 ≠ d22 := fun h => by have := congrFun (congrArg DFunLike.coe h) 1; simp [d12, d22] at this
    change P.coeff d = (MvPolynomial.monomial d00 (P.coeff d00) + MvPolynomial.monomial d01 (P.coeff d01) +
      MvPolynomial.monomial d02 (P.coeff d02) + MvPolynomial.monomial d11 (P.coeff d11) +
      MvPolynomial.monomial d12 (P.coeff d12) + MvPolynomial.monomial d22 (P.coeff d22)).coeff d
    rcases hcases with rfl | rfl | rfl | rfl | rfl | rfl <;>
      simp [MvPolynomial.coeff_monomial, hne01, hne02, hne03, hne04, hne05, hne12, hne13, hne14,
        hne15, hne23, hne24, hne25, hne34, hne35, hne45, hne01.symm, hne02.symm, hne03.symm,
        hne04.symm, hne05.symm, hne12.symm, hne13.symm, hne14.symm, hne15.symm, hne23.symm,
        hne24.symm, hne25.symm, hne34.symm, hne35.symm, hne45.symm]
  · have hne : Finsupp.degree d ≠ 2 := by
      change ∑ i ∈ d.support, d i ≠ 2
      rw [Finset.sum_subset (Finset.subset_univ d.support) (fun i _ hi => by
        simpa [Finsupp.mem_support_iff] using hi), Fin.sum_univ_three]
      exact hd
    rw [hP.coeff_eq_zero hne, hR_hom.coeff_eq_zero hne]

private theorem not_isUnit_of_hom_pos {m : ℕ} {K : Type*} [Field K]
    {P : MvPolynomial (Fin m) K} {n : ℕ} (hP : P.IsHomogeneous n) (hn : 1 ≤ n) :
    ¬ IsUnit P := by
  intro hu
  obtain ⟨Q, hQ⟩ := hu.exists_right_inv
  have h1 : (1 : MvPolynomial (Fin m) K).IsHomogeneous 0 := MvPolynomial.isHomogeneous_one (Fin m) K
  have hdeg := (isHomogeneous_of_mul_m (hQ ▸ h1) (hQ ▸ one_ne_zero)).2.2
  have hP0 : P ≠ 0 := left_ne_zero_of_mul (hQ ▸ one_ne_zero)
  have hPn : P.totalDegree = n := hP.totalDegree hP0
  omega

/-- Every irreducible homogeneous degree-2 ternary polynomial `P` with infinitely many real
projective zeros and a chosen nonzero real zero `p₀` can be linearly transformed (fixing `e₀ ↦ p₀`)
to `c · (X₀ X₂ - X₁²)` with `c ≠ 0`. -/
private theorem irred_deg2_infinite_zeros_std_form
    {P : MvPolynomial (Fin 3) ℝ} (hP_hom : P.IsHomogeneous 2) (hP_irr : Irreducible P)
    (hP_inf : ¬ HasFiniteRayCoverM {u : Space3 | MvPolynomial.eval u P = 0})
    {p₀ : Space3} (hp₀_ne : p₀ ≠ 0) (hp₀_zero : MvPolynomial.eval p₀ P = 0) :
    ∃ (N : Matrix (Fin 3) (Fin 3) ℝ) (c : ℝ),
      N.det ≠ 0 ∧ (fun i => N i 0) = p₀ ∧ c ≠ 0 ∧
      linPull N P = MvPolynomial.C c * (MvPolynomial.X 0 * MvPolynomial.X 2 - MvPolynomial.X 1 ^ 2) := by
  obtain ⟨M₁, hM₁_det, hM₁_col0⟩ := exists_invertible_matrix3_with_first_col p₀ hp₀_ne
  let P₁ := linPull M₁ P
  have hP₁_hom : P₁.IsHomogeneous 2 := linPull_isHomogeneous M₁ hP_hom
  have hP₁_irr : Irreducible P₁ := irreducible_linPull hM₁_det hP_irr
  have hP₁_inf : ¬ HasFiniteRayCoverM {u : Space3 | MvPolynomial.eval u P₁ = 0} := by
    intro hfin; apply hP_inf
    have hEq : (fun x => M₁ *ᵥ x) '' {u : Space3 | MvPolynomial.eval u P₁ = 0} =
        {u : Space3 | MvPolynomial.eval u P = 0} := by
      ext x; constructor
      · rintro ⟨u, hu, rfl⟩; simpa [P₁, eval_linPull] using hu
      · intro hx; refine ⟨M₁⁻¹ *ᵥ x, ?_, by simp [Matrix.mulVec_mulVec,
          Matrix.mul_nonsing_inv M₁ (isUnit_iff_ne_zero.mpr hM₁_det)]⟩
        change MvPolynomial.eval (M₁⁻¹ *ᵥ x) (linPull M₁ P) = 0
        rw [eval_linPull, Matrix.mulVec_mulVec,
          Matrix.mul_nonsing_inv M₁ (isUnit_iff_ne_zero.mpr hM₁_det), Matrix.one_mulVec]
        exact hx
    rw [← hEq]; exact (hasFiniteRayCoverM_image_mulVec hM₁_det).mpr hfin
  have hP₁_100 : MvPolynomial.eval ![1, 0, 0] P₁ = 0 := by
    rw [eval_linPull]; rw [show M₁ *ᵥ ![1, 0, 0] = p₀ by
      ext i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three, ← hM₁_col0]]
    exact hp₀_zero
  obtain ⟨a00, a01, a02, a11, a12, a22, hP₁_eq⟩ := hom2_mvPoly3_decomp P₁ hP₁_hom
  have ha00 : a00 = 0 := by
    have h := hP₁_100; rw [hP₁_eq] at h; simp at h; exact h
  have hlin_ne : a01 ≠ 0 ∨ a02 ≠ 0 := by
    by_contra h0; push Not at h0; obtain ⟨h01, h02⟩ := h0
    have hbin : P₁ = MvPolynomial.C a11 * MvPolynomial.X 1 ^ 2 +
        MvPolynomial.C a12 * MvPolynomial.X 1 * MvPolynomial.X 2 +
        MvPolynomial.C a22 * MvPolynomial.X 2 ^ 2 := by
      rw [hP₁_eq, ha00, h01, h02]; simp
    by_cases ha11 : a11 = 0
    · have hfac : P₁ = MvPolynomial.X 2 * (MvPolynomial.C a12 * MvPolynomial.X 1 + MvPolynomial.C a22 * MvPolynomial.X 2) := by
        rw [hbin, ha11]; simp; ring
      have h1 : ¬ IsUnit (MvPolynomial.X (R := ℝ) (2 : Fin 3)) :=
        not_isUnit_of_hom_pos (MvPolynomial.isHomogeneous_X ℝ 2) (by decide)
      have h2_hom : (MvPolynomial.C a12 * MvPolynomial.X (1 : Fin 3) +
          MvPolynomial.C a22 * MvPolynomial.X 2).IsHomogeneous 1 :=
        MvPolynomial.IsHomogeneous.add
          (by simpa using (MvPolynomial.isHomogeneous_C (Fin 3) a12).mul (MvPolynomial.isHomogeneous_X ℝ 1))
          (by simpa using (MvPolynomial.isHomogeneous_C (Fin 3) a22).mul (MvPolynomial.isHomogeneous_X ℝ 2))
      have h2 : ¬ IsUnit (MvPolynomial.C a12 * MvPolynomial.X (1 : Fin 3) + MvPolynomial.C a22 * MvPolynomial.X 2) :=
        not_isUnit_of_hom_pos h2_hom (by decide)
      rcases hP₁_irr.isUnit_or_isUnit hfac with hu | hu
      · exact h1 hu
      · exact h2 hu
    · by_cases hdisc : 0 ≤ a12 ^ 2 - 4 * a11 * a22
      · let s := Real.sqrt (a12 ^ 2 - 4 * a11 * a22)
        have hs : s ^ 2 = a12 ^ 2 - 4 * a11 * a22 := Real.sq_sqrt hdisc
        let r1 : ℝ := (a12 + s) / (2 * a11)
        let r2 : ℝ := (a12 - s) / (2 * a11)
        have hr_sum : a11 * (r1 + r2) = a12 := by dsimp [r1, r2]; field_simp [ha11]; ring
        have hr_mul : a11 * (r1 * r2) = a22 := by
          dsimp [r1, r2]; field_simp [ha11]; nlinarith [hs]
        let L1 : MvPolynomial (Fin 3) ℝ := MvPolynomial.C a11 * (MvPolynomial.X 1 + MvPolynomial.C r1 * MvPolynomial.X 2)
        let L2 : MvPolynomial (Fin 3) ℝ := MvPolynomial.X 1 + MvPolynomial.C r2 * MvPolynomial.X 2
        have hfac : P₁ = L1 * L2 := by
          rw [hbin]; dsimp [L1, L2]
          have hC1 : (MvPolynomial.C (a11 * (r1 + r2)) : MvPolynomial (Fin 3) ℝ) = MvPolynomial.C a12 :=
            congrArg MvPolynomial.C hr_sum
          have hC2 : (MvPolynomial.C (a11 * (r1 * r2)) : MvPolynomial (Fin 3) ℝ) = MvPolynomial.C a22 :=
            congrArg MvPolynomial.C hr_mul
          rw [← hC1, ← hC2]; simp only [map_add, map_mul]; ring
        have hL1_hom : L1.IsHomogeneous 1 := by
          have hr1X : (MvPolynomial.C r1 * MvPolynomial.X (2 : Fin 3)).IsHomogeneous 1 := by
            simpa using (MvPolynomial.isHomogeneous_C (Fin 3) r1).mul (MvPolynomial.isHomogeneous_X ℝ 2)
          have hadd : (MvPolynomial.X (1 : Fin 3) + MvPolynomial.C r1 * MvPolynomial.X 2).IsHomogeneous 1 :=
            MvPolynomial.IsHomogeneous.add (MvPolynomial.isHomogeneous_X ℝ 1) hr1X
          simpa using (MvPolynomial.isHomogeneous_C (Fin 3) a11).mul hadd
        have hL2_hom : L2.IsHomogeneous 1 := by
          have hr2X : (MvPolynomial.C r2 * MvPolynomial.X (2 : Fin 3)).IsHomogeneous 1 := by
            simpa using (MvPolynomial.isHomogeneous_C (Fin 3) r2).mul (MvPolynomial.isHomogeneous_X ℝ 2)
          exact MvPolynomial.IsHomogeneous.add (MvPolynomial.isHomogeneous_X ℝ 1) hr2X
        rcases hP₁_irr.isUnit_or_isUnit hfac with hu | hu
        · exact not_isUnit_of_hom_pos hL1_hom (by decide) hu
        · exact not_isUnit_of_hom_pos hL2_hom (by decide) hu
      · push Not at hdisc
        apply hP₁_inf
        refine ⟨{![1, 0, 0]}, fun u hu _ => ?_⟩
        change MvPolynomial.eval u P₁ = 0 at hu
        rw [hbin] at hu; simp only [map_add, map_mul, map_pow, MvPolynomial.eval_C, MvPolynomial.eval_X] at hu
        have hsq : (2 * a11 * u 1 + a12 * u 2) ^ 2 + (4 * a11 * a22 - a12 ^ 2) * (u 2) ^ 2 = 0 := by
          linear_combination 4 * a11 * hu
        have hu2 : u 2 = 0 := by
          by_contra h2; have hpos : 0 < (4 * a11 * a22 - a12 ^ 2) * (u 2) ^ 2 :=
            mul_pos (by linarith) (sq_pos_of_ne_zero h2)
          nlinarith [sq_nonneg (2 * a11 * u 1 + a12 * u 2)]
        have hu1 : u 1 = 0 := by
          rw [hu2] at hsq
          have h0' : 2 * a11 * u 1 = 0 := by nlinarith
          exact (mul_eq_zero.mp h0').resolve_left (mul_ne_zero two_ne_zero ha11)
        refine ⟨![1, 0, 0], Finset.mem_singleton_self _, u 0, ?_⟩
        ext i; fin_cases i <;> simp [hu1, hu2]
  -- Step 2: send linear form `a01 X₁ + a02 X₂` to `X₂` while fixing `e₀`
  obtain ⟨M₂, hM₂_det, hM₂_e0, hM₂_lin⟩ :
      ∃ M₂ : Matrix (Fin 3) (Fin 3) ℝ, M₂.det ≠ 0 ∧ (fun i => M₂ i 0) = ![1, 0, 0] ∧
        linPull M₂ (MvPolynomial.C a01 * MvPolynomial.X 1 + MvPolynomial.C a02 * MvPolynomial.X 2) =
          MvPolynomial.X 2 ∧
        linPull M₂ (MvPolynomial.X 0) = MvPolynomial.X 0 := by
    by_cases ha02 : a02 ≠ 0
    · let M₂ : Matrix (Fin 3) (Fin 3) ℝ := !![1, 0, 0; 0, 1, 0; 0, -a01 / a02, 1 / a02]
      refine ⟨M₂, ?_, ?_, ?_, ?_⟩
      · simp [M₂, Matrix.det_fin_three, ha02]
      · ext i; fin_cases i <;> rfl
      · simp only [map_add, map_mul, linPull, MvPolynomial.aeval_C, MvPolynomial.algebraMap_eq,
          MvPolynomial.aeval_X, Fin.sum_univ_three, M₂, Matrix.of_apply, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val, map_zero, zero_mul, zero_add, map_one, one_mul, add_zero]
        have h1 : MvPolynomial.C a02 * (MvPolynomial.C (-a01 / a02) * MvPolynomial.X (1 : Fin 3) +
            MvPolynomial.C (1 / a02) * MvPolynomial.X 2) =
            MvPolynomial.C (-a01) * MvPolynomial.X 1 + MvPolynomial.X 2 := by
          rw [mul_add, ← mul_assoc, ← mul_assoc, ← map_mul, ← map_mul]
          rw [mul_div_cancel₀ _ ha02, mul_one_div_cancel ha02, map_one, one_mul]
        rw [h1, map_neg]; ring
      · simp [linPull, Fin.sum_univ_three, M₂]
    · push Not at ha02
      have ha01 : a01 ≠ 0 := hlin_ne.resolve_right (not_not.mpr ha02)
      let M₂ : Matrix (Fin 3) (Fin 3) ℝ := !![1, 0, 0; 0, 0, 1 / a01; 0, 1, 0]
      refine ⟨M₂, ?_, ?_, ?_, ?_⟩
      · simp [M₂, Matrix.det_fin_three, ha01]
      · ext i; fin_cases i <;> rfl
      · simp only [ha02, map_zero, zero_mul, add_zero, map_mul, linPull, MvPolynomial.aeval_C,
          MvPolynomial.algebraMap_eq, MvPolynomial.aeval_X, Fin.sum_univ_three, M₂, Matrix.of_apply,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val, zero_add]
        rw [← mul_assoc, ← map_mul, mul_one_div_cancel ha01, map_one, one_mul]
      · simp [linPull, Fin.sum_univ_three, M₂]
  let P₂ := linPull M₂ P₁
  have hP₂_hom : P₂.IsHomogeneous 2 := linPull_isHomogeneous M₂ hP₁_hom
  have hP₂_irr : Irreducible P₂ := irreducible_linPull hM₂_det hP₁_irr
  obtain ⟨b00, b01, b02, b11, b12, b22, hP₂_eq⟩ := hom2_mvPoly3_decomp P₂ hP₂_hom
  have hP₂_X0_part : b00 = 0 ∧ b01 = 0 ∧ b02 = 1 := by
    have hP₂_alt : P₂ = MvPolynomial.X 0 * MvPolynomial.X 2 +
        linPull M₂ (MvPolynomial.C a11 * MvPolynomial.X 1 ^ 2 +
          MvPolynomial.C a12 * MvPolynomial.X 1 * MvPolynomial.X 2 +
          MvPolynomial.C a22 * MvPolynomial.X 2 ^ 2) := by
      dsimp only [P₂]; rw [hP₁_eq, ha00]; simp only [map_zero, zero_mul, zero_add]
      have hsplit : MvPolynomial.C a01 * MvPolynomial.X (0 : Fin 3) * MvPolynomial.X 1 +
          MvPolynomial.C a02 * MvPolynomial.X 0 * MvPolynomial.X 2 +
          MvPolynomial.C a11 * MvPolynomial.X 1 ^ 2 +
          MvPolynomial.C a12 * MvPolynomial.X 1 * MvPolynomial.X 2 +
          MvPolynomial.C a22 * MvPolynomial.X 2 ^ 2 =
          MvPolynomial.X 0 * (MvPolynomial.C a01 * MvPolynomial.X 1 + MvPolynomial.C a02 * MvPolynomial.X 2) +
          (MvPolynomial.C a11 * MvPolynomial.X 1 ^ 2 +
           MvPolynomial.C a12 * MvPolynomial.X 1 * MvPolynomial.X 2 +
           MvPolynomial.C a22 * MvPolynomial.X 2 ^ 2) := by ring
      rw [hsplit, map_add, map_mul, hM₂_lin.1, hM₂_lin.2]
    have hnoX0 (t : ℝ) (y z : ℝ) : MvPolynomial.eval ![t, y, z] P₂ =
        t * z + MvPolynomial.eval (M₂ *ᵥ ![0, y, z])
          (MvPolynomial.C a11 * MvPolynomial.X 1 ^ 2 + MvPolynomial.C a12 * MvPolynomial.X 1 * MvPolynomial.X 2 +
           MvPolynomial.C a22 * MvPolynomial.X 2 ^ 2) := by
      rw [hP₂_alt, map_add, map_mul, MvPolynomial.eval_X, MvPolynomial.eval_X, eval_linPull]
      congr 1
      have h12 (i : Fin 3) (hi : i = 1 ∨ i = 2) : (M₂ *ᵥ ![t, y, z]) i = (M₂ *ᵥ ![0, y, z]) i := by
        simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_three]
        have hi0 : M₂ i 0 = 0 := by rcases hi with rfl | rfl <;> exact congrFun hM₂_e0 _
        simp [hi0]
      simp only [map_add, map_mul, map_pow, MvPolynomial.eval_C, MvPolynomial.eval_X,
        h12 1 (Or.inl rfl), h12 2 (Or.inr rfl)]
    have hev (t y z : ℝ) : b00 * t ^ 2 + b01 * t * y + b02 * t * z + b11 * y ^ 2 + b12 * y * z + b22 * z ^ 2 =
        MvPolynomial.eval ![t, y, z] P₂ := by rw [hP₂_eq]; simp
    have h00 : b00 = 0 := by
      have h1 := hev 1 0 0; rw [hnoX0] at h1
      have hz : M₂ *ᵥ (![0, 0, 0] : Space3) = 0 := by
        rw [show (![0, 0, 0] : Space3) = 0 by ext i; fin_cases i <;> rfl, Matrix.mulVec_zero]
      rw [hz] at h1; simp at h1; exact h1
    have h01 : b01 = 0 := by
      have h1 := hev 1 1 0; have h2 := hev 0 1 0
      rw [hnoX0] at h1 h2; simp [h00] at h1 h2; linarith
    have h02 : b02 = 1 := by
      have h1 := hev 1 0 1; have h2 := hev 0 0 1
      rw [hnoX0] at h1 h2; simp [h00] at h1 h2; linarith
    exact ⟨h00, h01, h02⟩
  have hP₂_clean : P₂ = MvPolynomial.X 0 * MvPolynomial.X 2 +
      MvPolynomial.C b11 * MvPolynomial.X 1 ^ 2 +
      MvPolynomial.C b12 * MvPolynomial.X 1 * MvPolynomial.X 2 +
      MvPolynomial.C b22 * MvPolynomial.X 2 ^ 2 := by
    rw [hP₂_eq, hP₂_X0_part.1, hP₂_X0_part.2.1, hP₂_X0_part.2.2]; simp
  have hb11_ne : b11 ≠ 0 := by
    intro hb11
    have hfac : P₂ = MvPolynomial.X 2 * (MvPolynomial.X 0 + MvPolynomial.C b12 * MvPolynomial.X 1 +
        MvPolynomial.C b22 * MvPolynomial.X 2) := by
      rw [hP₂_clean, hb11]; simp; ring
    have h1 : ¬ IsUnit (MvPolynomial.X (R := ℝ) (2 : Fin 3)) :=
      not_isUnit_of_hom_pos (MvPolynomial.isHomogeneous_X ℝ 2) (by decide)
    have h2 : ¬ IsUnit (MvPolynomial.X (0 : Fin 3) + MvPolynomial.C b12 * MvPolynomial.X 1 +
        MvPolynomial.C b22 * MvPolynomial.X 2) :=
      not_isUnit_of_hom_pos (by
        exact ((MvPolynomial.isHomogeneous_X ℝ 0).add
          (by simpa using (MvPolynomial.isHomogeneous_C (Fin 3) b12).mul (MvPolynomial.isHomogeneous_X ℝ 1))).add
          (by simpa using (MvPolynomial.isHomogeneous_C (Fin 3) b22).mul (MvPolynomial.isHomogeneous_X ℝ 2))) (by decide)
    rcases hP₂_irr.isUnit_or_isUnit hfac with hu | hu
    · exact h1 hu
    · exact h2 hu
  -- Step 3: shift `X₀ ↦ X₀ - b12 X₁ - b22 X₂` and scale `X₂ ↦ -b11 X₂`
  let M₃ : Matrix (Fin 3) (Fin 3) ℝ := !![1, -b12, -b22; 0, 1, 0; 0, 0, 1]
  let M₄ : Matrix (Fin 3) (Fin 3) ℝ := !![1, 0, 0; 0, 1, 0; 0, 0, -b11]
  have hM₃_det : M₃.det ≠ 0 := by simp [M₃, Matrix.det_fin_three]
  have hM₄_det : M₄.det ≠ 0 := by simp [M₄, Matrix.det_fin_three, hb11_ne]
  refine ⟨M₁ * M₂ * M₃ * M₄, -b11, ?_, ?_, neg_ne_zero.mpr hb11_ne, ?_⟩
  · simp [Matrix.det_mul, hM₁_det, hM₂_det, hM₃_det, hM₄_det]
  · ext i
    have h4 : M₄ *ᵥ ![1, 0, 0] = ![1, 0, 0] := by ext j; fin_cases j <;> simp [M₄, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    have h3 : M₃ *ᵥ ![1, 0, 0] = ![1, 0, 0] := by ext j; fin_cases j <;> simp [M₃, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    have h2 : M₂ *ᵥ ![1, 0, 0] = ![1, 0, 0] := by
      ext j; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three]; exact congrFun hM₂_e0 j
    have h1 : M₁ *ᵥ ![1, 0, 0] = p₀ := by
      ext j; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three, ← hM₁_col0]
    have hall : (M₁ * M₂ * M₃ * M₄) *ᵥ ![1, 0, 0] = p₀ := by
      rw [← Matrix.mulVec_mulVec, h4, ← Matrix.mulVec_mulVec, h3, ← Matrix.mulVec_mulVec, h2, h1]
    have hcol := congrFun hall i
    simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_three] using hcol
  · rw [← linPull_comp, ← linPull_comp, ← linPull_comp]
    change linPull M₄ (linPull M₃ P₂) = _
    rw [hP₂_clean]
    have h3_eq : linPull M₃ (MvPolynomial.X 0 * MvPolynomial.X 2 +
        MvPolynomial.C b11 * MvPolynomial.X 1 ^ 2 +
        MvPolynomial.C b12 * MvPolynomial.X 1 * MvPolynomial.X 2 +
        MvPolynomial.C b22 * MvPolynomial.X 2 ^ 2) =
        MvPolynomial.X 0 * MvPolynomial.X 2 + MvPolynomial.C b11 * MvPolynomial.X 1 ^ 2 := by
      simp only [map_add, map_mul, map_pow, linPull, MvPolynomial.aeval_C, MvPolynomial.algebraMap_eq,
        MvPolynomial.aeval_X, Fin.sum_univ_three, M₃, Matrix.of_apply, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val, map_zero, zero_mul, zero_add, map_one, one_mul, add_zero, map_neg]
      ring
    rw [h3_eq]
    simp only [map_add, map_mul, map_pow, linPull, MvPolynomial.aeval_C, MvPolynomial.algebraMap_eq,
      MvPolynomial.aeval_X, Fin.sum_univ_three, M₄, Matrix.of_apply, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, map_zero, zero_mul, zero_add, map_one, one_mul, add_zero, map_neg]
    ring

/-- Given a nonzero linear form `h₀`, builds an invertible `4 × 4` matrix `M` such that
`h₀ (M *ᵥ x) = x 0` for all `x`. -/
private theorem exists_hyperplane_frame (h₀ : Space →ₗ[ℝ] ℝ) (hh₀ : h₀ ≠ 0) :
    ∃ M : Matrix (Fin 4) (Fin 4) ℝ, M.det ≠ 0 ∧ ∀ x : Space, h₀ (M *ᵥ x) = x 0 := by
  let v : Space := fun i => h₀ (Pi.single i 1)
  have hv_ne : v ≠ 0 := fun h0 => hh₀ <| LinearMap.ext fun x => by
    rw [show x = ∑ i : Fin 4, x i • Pi.single i (1 : ℝ) by ext j; simp [Pi.single_apply], map_sum]
    simp [map_smul, show ∀ i, h₀ (Pi.single i 1) = 0 from fun i => congrFun h0 i]
  obtain ⟨k, hk⟩ : ∃ k : Fin 4, v k ≠ 0 := by by_contra! h; exact hv_ne (funext h)
  let A : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun r j =>
    match r with
    | 0 => v j
    | 1 => (Pi.single (M := fun _ : Fin 4 => ℝ) (k.succAbove 0) 1) j
    | 2 => (Pi.single (M := fun _ : Fin 4 => ℝ) (k.succAbove 1) 1) j
    | 3 => (Pi.single (M := fun _ : Fin 4 => ℝ) (k.succAbove 2) 1) j
  have hA_det : A.det ≠ 0 := by
    fin_cases k <;>
      (rw [Matrix.det_succ_row_zero]
       simp [A, Fin.succAbove, Fin.sum_univ_four, Matrix.det_fin_three,
         Matrix.submatrix_apply, Pi.single_apply]
       simpa using hk)
  refine ⟨A⁻¹, ?_, fun x => ?_⟩
  · rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hA_det
  · have hhv (y : Space) : h₀ y = v ⬝ᵥ y := by
      conv_lhs => rw [show y = ∑ i : Fin 4, y i • Pi.single i (1 : ℝ) by ext j; simp [Pi.single_apply]]
      rw [map_sum]; simp [dotProduct, v, mul_comm]
    rw [hhv]
    change (A *ᵥ (A⁻¹ *ᵥ x)) 0 = x 0
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv A (isUnit_iff_ne_zero.mpr hA_det), Matrix.one_mulVec]

/-- Given two linearly independent linear forms `h₀, h₁`, builds an invertible `4 × 4` matrix `M`
such that `h₀ (M *ᵥ x) = x 0` and `h₁ (M *ᵥ x) = x 1` for all `x`. -/
private theorem exists_two_hyperplane_frame (h₀ h₁ : Space →ₗ[ℝ] ℝ)
    (hli : LinearIndependent ℝ ![h₀, h₁]) :
    ∃ M : Matrix (Fin 4) (Fin 4) ℝ, M.det ≠ 0 ∧
      (∀ x : Space, h₀ (M *ᵥ x) = x 0) ∧ (∀ x : Space, h₁ (M *ᵥ x) = x 1) := by
  let v₀ : Space := fun i => h₀ (Pi.single i 1)
  let v₁ : Space := fun i => h₁ (Pi.single i 1)
  have hhv (h : Space →ₗ[ℝ] ℝ) (y : Space) : h y = (fun i => h (Pi.single i 1)) ⬝ᵥ y := by
    conv_lhs => rw [show y = ∑ i : Fin 4, y i • Pi.single i (1 : ℝ) by ext j; simp [Pi.single_apply]]
    rw [map_sum]; simp [dotProduct, mul_comm]
  have hpair_li : LinearIndependent ℝ ![v₀, v₁] := by
    rw [LinearIndependent.pair_iff] at hli ⊢
    intro a b hab
    exact hli a b (LinearMap.ext fun y => by
      simp only [LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, LinearMap.zero_apply]
      rw [hhv h₀ y, hhv h₁ y]
      have h0 : (a • v₀ + b • v₁) ⬝ᵥ y = 0 := by rw [hab, zero_dotProduct]
      simpa [add_dotProduct, smul_dotProduct, v₀, v₁] using h0)
  have hv0_ne : v₀ ≠ 0 := fun h0 => one_ne_zero (LinearIndependent.pair_iff.mp hpair_li 1 0 (by simp [h0])).1
  obtain ⟨k₀, hk₀⟩ : ∃ k : Fin 4, v₀ k ≠ 0 := by by_contra! h; exact hv0_ne (funext h)
  let w₁ : Space := v₁ - (v₁ k₀ / v₀ k₀) • v₀
  have hw1_ne : w₁ ≠ 0 := fun h0 => by
    have h := LinearIndependent.pair_iff.mp hpair_li (-(v₁ k₀ / v₀ k₀)) 1 (by
      convert h0 using 1; module)
    exact one_ne_zero h.2
  have hw1_k0 : w₁ k₀ = 0 := by simp [w₁, div_mul_cancel₀ _ hk₀]
  obtain ⟨k₁, hk₁⟩ : ∃ k : Fin 4, w₁ k ≠ 0 := by by_contra! h; exact hw1_ne (funext h)
  have hk01 : k₀ ≠ k₁ := fun h => hk₁ (h ▸ hw1_k0)
  have hdet2 : v₀ k₀ * v₁ k₁ - v₀ k₁ * v₁ k₀ ≠ 0 := by
    have : w₁ k₁ = (v₀ k₀ * v₁ k₁ - v₀ k₁ * v₁ k₀) / v₀ k₀ := by
      simp only [w₁, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; field_simp [hk₀]
    intro h0; rw [h0, zero_div] at this; exact hk₁ this
  obtain ⟨k₂, k₃, hk23⟩ : ∃ k₂ k₃ : Fin 4,
      k₂ ≠ k₀ ∧ k₂ ≠ k₁ ∧ k₃ ≠ k₀ ∧ k₃ ≠ k₁ ∧ k₂ ≠ k₃ := by
    fin_cases k₀ <;> fin_cases k₁
    all_goals first
      | exact absurd rfl hk01
      | exact ⟨2, 3, by decide⟩
      | exact ⟨1, 3, by decide⟩
      | exact ⟨1, 2, by decide⟩
      | exact ⟨0, 3, by decide⟩
      | exact ⟨0, 2, by decide⟩
      | exact ⟨0, 1, by decide⟩
  let A : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun r j =>
    match r with
    | 0 => v₀ j
    | 1 => v₁ j
    | 2 => (Pi.single (M := fun _ : Fin 4 => ℝ) k₂ 1) j
    | 3 => (Pi.single (M := fun _ : Fin 4 => ℝ) k₃ 1) j
  have hA_det : A.det ≠ 0 := by
    have hA_exp : A.det = v₀ k₀ * v₁ k₁ - v₀ k₁ * v₁ k₀ ∨
        A.det = -(v₀ k₀ * v₁ k₁ - v₀ k₁ * v₁ k₀) := by
      fin_cases k₀ <;> fin_cases k₁ <;> fin_cases k₂ <;> fin_cases k₃ <;> dsimp only at hk01 hk23 ⊢
      all_goals first
        | exact absurd rfl hk01
        | exact absurd rfl hk23.1
        | exact absurd rfl hk23.2.1
        | exact absurd rfl hk23.2.2.1
        | exact absurd rfl hk23.2.2.2.1
        | exact absurd rfl hk23.2.2.2.2
        | (rw [Matrix.det_succ_row_zero]
           simp only [A, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply,
             Matrix.of_apply, Pi.single_apply, Fin.succAbove,
             Fin.mk_zero, Fin.mk_one, Fin.reduceFinMk]
           norm_num; first | (left; ring1) | (right; ring1))
    rcases hA_exp with h | h <;> rw [h]
    · exact hdet2
    · exact neg_ne_zero.mpr hdet2
  refine ⟨A⁻¹, ?_, fun x => ?_, fun x => ?_⟩
  · rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hA_det
  · rw [hhv h₀]
    change (A *ᵥ (A⁻¹ *ᵥ x)) 0 = x 0
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv A (isUnit_iff_ne_zero.mpr hA_det), Matrix.one_mulVec]
  · rw [hhv h₁]
    change (A *ᵥ (A⁻¹ *ᵥ x)) 1 = x 1
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv A (isUnit_iff_ne_zero.mpr hA_det), Matrix.one_mulVec]

/-- Basic properties of the constant and linear coefficients `G = coeff 0`, `H = coeff 1`
of `finSuccEquiv ℝ 3 F'`. -/
private theorem finSucc_coeff01_props (F' : MvPolynomial (Fin 4) ℝ) (hF'_hom : F'.IsHomogeneous 4) :
    let G := (MvPolynomial.finSuccEquiv ℝ 3 F').coeff 0
    let H := (MvPolynomial.finSuccEquiv ℝ 3 F').coeff 1
    G.IsHomogeneous 4 ∧ H.IsHomogeneous 3 ∧
    (∀ u : Space3, MvPolynomial.eval u G = MvPolynomial.eval (Fin.cons 0 u) F') ∧
    (∀ u : Space3, ∀ j : Fin 3,
      MvPolynomial.eval u (MvPolynomial.pderiv j G) =
        MvPolynomial.eval (Fin.cons 0 u) (MvPolynomial.pderiv j.succ F')) ∧
    (∀ u : Space3, MvPolynomial.eval u H = MvPolynomial.eval (Fin.cons 0 u) (MvPolynomial.pderiv 0 F')) := by
  intro G H
  have hG_ev (u : Space3) : MvPolynomial.eval u G = MvPolynomial.eval (Fin.cons 0 u) F' := by
    have h := mvPoly_eval_finSucc_e F' 0 u
    rw [← Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_map] at h
    exact h
  have hG_pd (u : Space3) (j : Fin 3) :
      MvPolynomial.eval u (MvPolynomial.pderiv j G) =
        MvPolynomial.eval (Fin.cons 0 u) (MvPolynomial.pderiv j.succ F') := by
    have h1 := hasDerivAt_eval_mvPoly_coord G u j
    have h2 := hasDerivAt_eval_mvPoly_coord F' (Fin.cons 0 u) j.succ
    have hfun : (fun t : ℝ => MvPolynomial.eval (u + t • Pi.single j 1) G) =
        (fun t : ℝ => MvPolynomial.eval (Fin.cons 0 u + t • Pi.single j.succ 1) F') := funext fun t => by
      rw [hG_ev]; exact congrArg (fun v => MvPolynomial.eval v F') (by
        ext i; refine Fin.cases ?_ (fun k => ?_) i <;> simp [Pi.single_apply])
    rw [hfun] at h1; exact h1.unique h2
  have hH_ev (u : Space3) :
      MvPolynomial.eval u H = MvPolynomial.eval (Fin.cons 0 u) (MvPolynomial.pderiv 0 F') := by
    let q : Polynomial ℝ := (MvPolynomial.finSuccEquiv ℝ 3 F').map (MvPolynomial.eval u)
    have hq_ev (t : ℝ) : q.eval t = MvPolynomial.eval (Fin.cons t u) F' := mvPoly_eval_finSucc_e F' t u
    have h1 : HasDerivAt (fun t : ℝ => q.eval t) (MvPolynomial.eval u H) 0 := by
      have hd := Polynomial.hasDerivAt_aeval q (0 : ℝ)
      have hval : q.derivative.eval 0 = MvPolynomial.eval u H := by
        rw [← Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_derivative]
        simp [q, H, Polynomial.coeff_map]
      simpa [hval] using hd
    have h2 := hasDerivAt_eval_mvPoly_coord F' (Fin.cons 0 u) 0
    have hfun : (fun t : ℝ => q.eval t) =
        (fun t : ℝ => MvPolynomial.eval (Fin.cons 0 u + t • Pi.single 0 1) F') := funext fun t => by
      rw [hq_ev]; exact congrArg (fun v => MvPolynomial.eval v F') (by
        ext i; refine Fin.cases ?_ (fun k => ?_) i <;> simp)
    rw [hfun] at h1; exact h1.unique h2
  have hG_hom : G.IsHomogeneous 4 := isHomogeneous_of_eval_smul fun t u => by
    rw [hG_ev, hG_ev, show Fin.cons (0 : ℝ) (t • u) = t • Fin.cons 0 u by
      ext i; refine Fin.cases (by simp) (fun _ => rfl) i, hF'_hom.eval_smul]
  have hH_hom : H.IsHomogeneous 3 := isHomogeneous_of_eval_smul fun t u => by
    rw [hH_ev, hH_ev, show Fin.cons (0 : ℝ) (t • u) = t • Fin.cons 0 u by
      ext i; refine Fin.cases (by simp) (fun _ => rfl) i, (isHomogeneous_pderiv_m hF'_hom 0).eval_smul]
  exact ⟨hG_hom, hH_hom, hG_ev, hG_pd, hH_ev⟩

/-- **Planar infinite singular set certificate:**
If `F` is an irreducible homogeneous quartic with no real singular line and
`NoNonnegativePositiveLine (-F)`, and `ker h₀` contains infinitely many real singular rays of `F`,
then in any frame `M` with `h₀ (M *ᵥ x) = x 0`, the restriction `G` of `F' = linPull M F` to
`X₀ = 0` is `c · Q²` for an irreducible homogeneous degree-2 `Q` with `c > 0`, `Q ∣ ∂₀F'|_{X₀=0}`,
and `¬ HasFiniteRayCoverM {Q = 0}`. -/
private theorem planar_infinite_singular_cert
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4) (hF_irr : Irreducible F)
    (hplane : NoNonnegativePositiveLine (fun x => -MvPolynomial.eval x F))
    (hno_line : ¬ ∃ u v : Space, LinearIndependent ℝ ![u, v] ∧
      ∀ s t : ℝ, MvPolynomial.eval (s • u + t • v) F = 0 ∧
        fderiv ℝ (fun x => MvPolynomial.eval x F) (s • u + t • v) = 0)
    (h₀ : Space →ₗ[ℝ] ℝ) (M : Matrix (Fin 4) (Fin 4) ℝ) (hM_det : M.det ≠ 0)
    (hM_h₀ : ∀ x : Space, h₀ (M *ᵥ x) = x 0)
    (hinf : ¬ HasFiniteRayCoverM {x : Space | h₀ x = 0 ∧ MvPolynomial.eval x F = 0 ∧
      fderiv ℝ (fun y => MvPolynomial.eval y F) x = 0}) :
    let F' := linPull M F
    let G := (MvPolynomial.finSuccEquiv ℝ 3 F').coeff 0
    let H := (MvPolynomial.finSuccEquiv ℝ 3 F').coeff 1
    ∃ (c : ℝ) (Q : MvPolynomial (Fin 3) ℝ),
      0 < c ∧ Q.IsHomogeneous 2 ∧ Irreducible Q ∧ G = MvPolynomial.C c * Q ^ 2 ∧
      Q ∣ H ∧ ¬ HasFiniteRayCoverM {u : Space3 | MvPolynomial.eval u Q = 0} := by
  intro F' G H
  have hF'_hom : F'.IsHomogeneous 4 := linPull_isHomogeneous M hF_hom
  have hF'_irr : Irreducible F' := irreducible_linPull hM_det hF_irr
  obtain ⟨hG_hom, hH_hom, hG_ev, hG_pd, hH_ev⟩ := finSucc_coeff01_props F' hF'_hom
  have hG_ne : G ≠ 0 := by
    intro hG0
    have hXdvd : MvPolynomial.X (0 : Fin 4) ∣ F' := X_dvd_of_eval_zero_m 0 F' fun x hx0 => by
      have hx : x = Fin.cons 0 (fun j : Fin 3 => x j.succ) := by
        ext i; refine Fin.cases ?_ (fun j => rfl) i; exact hx0
      rw [hx, ← hG_ev]; change MvPolynomial.eval _ G = 0; rw [hG0, map_zero]
    obtain ⟨K, hK⟩ := hXdvd
    have hX_nu : ¬ IsUnit (MvPolynomial.X (R := ℝ) (0 : Fin 4)) :=
      not_isUnit_of_hom_pos (MvPolynomial.isHomogeneous_X ℝ 0) (by decide)
    have hK_hom := isHomogeneous_of_mul_m (hK ▸ hF'_hom) (hK ▸ hF'_irr.ne_zero)
    have hK_deg : K.totalDegree = 3 := by
      have hXd : (MvPolynomial.X (R := ℝ) (0 : Fin 4)).totalDegree = 1 :=
        (MvPolynomial.isHomogeneous_X ℝ 0).totalDegree (MvPolynomial.X_ne_zero 0)
      omega
    have hK_nu : ¬ IsUnit K := not_isUnit_of_hom_pos hK_hom.2.1 (by omega)
    rcases hF'_irr.isUnit_or_isUnit hK with hu | hu
    · exact hX_nu hu
    · exact hK_nu hu
  -- Lift singular set in `ker h₀` to `Space3`
  let Sig3 : Set Space3 := {u : Space3 | MvPolynomial.eval u G = 0 ∧
    (∀ j : Fin 3, MvPolynomial.eval u (MvPolynomial.pderiv j G) = 0) ∧
    MvPolynomial.eval u H = 0}
  have hSig3_inf : ¬ HasFiniteRayCoverM Sig3 := by
    intro ⟨S3, hS3⟩; apply hinf
    refine ⟨S3.image (fun u => M *ᵥ Fin.cons 0 u), fun x ⟨hx0, hxF, hxfd⟩ hx_ne => ?_⟩
    let z : Space := M⁻¹ *ᵥ x
    have hMz : M *ᵥ z = x := by
      simp [z, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det)]
    have hz0 : z 0 = 0 := by rw [← hM_h₀ z, hMz, hx0]
    let u : Space3 := fun j => z j.succ
    have hz_cons : z = Fin.cons 0 u := by
      ext i; refine Fin.cases ?_ (fun j => rfl) i; exact hz0
    have hu_ne : u ≠ 0 := fun hu0 => hx_ne <| by
      have hz0' : z = 0 := by rw [hz_cons, hu0]; ext i; refine Fin.cases rfl (fun _ => rfl) i
      rw [← hMz, hz0', Matrix.mulVec_zero]
    have hfd' : fderiv ℝ (fun y => MvPolynomial.eval y F') z = 0 :=
      (fderiv_eval_linPull_eq_zero_iff hM_det F z).mpr (hMz.symm ▸ hxfd)
    have hpd' : ∀ i : Fin 4, MvPolynomial.eval z (MvPolynomial.pderiv i F') = 0 :=
      (fderiv_eval_eq_zero_iff_pderiv F' z).mp hfd'
    have hu_mem : u ∈ Sig3 := by
      refine ⟨?_, fun j => ?_, ?_⟩
      · rw [hG_ev, ← hz_cons, eval_linPull, hMz]; exact hxF
      · rw [hG_pd, ← hz_cons]; exact hpd' j.succ
      · rw [hH_ev, ← hz_cons]; exact hpd' 0
    obtain ⟨p, hpS, c, huc⟩ := hS3 u hu_mem hu_ne
    refine ⟨M *ᵥ Fin.cons 0 p, Finset.mem_image_of_mem _ hpS, c, ?_⟩
    rw [← hMz, hz_cons, huc, ← Matrix.mulVec_smul]; congr 1
    ext i; refine Fin.cases ?_ (fun j => rfl) i; simp
  obtain ⟨SqF, hSqF, hcov⟩ := singular_rays_covered_by_sq_factors_mvPoly3 hG_hom hG_ne
  obtain ⟨P, hP_mem, hP_inf⟩ : ∃ P ∈ SqF, ¬ HasFiniteRayCoverM (Sig3 ∩ {u : Space3 | MvPolynomial.eval u P = 0}) := by
    by_contra! hall
    apply hSig3_inf
    have hsub : Sig3 ⊆ {u : Space3 | MvPolynomial.eval u G = 0 ∧
        (∀ i : Fin 3, MvPolynomial.eval u (MvPolynomial.pderiv i G) = 0) ∧
        (∀ P ∈ SqF, MvPolynomial.eval u P ≠ 0)} ∪
        ⋃ P ∈ SqF, (Sig3 ∩ {u : Space3 | MvPolynomial.eval u P = 0}) := by
      intro u hu
      by_cases hhit : ∃ P ∈ SqF, MvPolynomial.eval u P = 0
      · obtain ⟨P, hPm, hPu⟩ := hhit; exact Or.inr (Set.mem_biUnion hPm ⟨hu, hPu⟩)
      · push Not at hhit; exact Or.inl ⟨hu.1, hu.2.1, hhit⟩
    exact hasFiniteRayCoverM_mono hsub (hasFiniteRayCoverM_union hcov (hasFiniteRayCoverM_biUnion SqF _ hall))
  obtain ⟨hP_irr, hP_hom, hP_deg_pos, hP_sq_dvd⟩ := hSqF P hP_mem
  obtain ⟨K, hK⟩ := hP_sq_dvd
  have hP2_hom : (P ^ 2).IsHomogeneous (2 * P.totalDegree) := by
    simpa [mul_comm] using hP_hom.pow 2
  have hdeg_sum := (isHomogeneous_of_mul_m (hK ▸ hG_hom) (hK ▸ hG_ne)).2.2
  have hP2_deg : (P ^ 2).totalDegree = 2 * P.totalDegree := hP2_hom.totalDegree (pow_ne_zero 2 hP_irr.ne_zero)
  have hP_deg_le : P.totalDegree ≤ 2 := by omega
  have hP_deg_cases : P.totalDegree = 1 ∨ P.totalDegree = 2 := by omega
  rcases hP_deg_cases with hdeg1 | hdeg2
  · -- Case `deg P = 1`: linear factor gives a real singular line of `F`, contradicting `hno_line`
    exfalso
    obtain ⟨a0, a1, a2, hP_lin⟩ := hom1_mvPoly3_decomp P (hdeg1 ▸ hP_hom)
    have ha_ne : a0 ≠ 0 ∨ a1 ≠ 0 ∨ a2 ≠ 0 := by
      by_contra h0; push Not at h0; apply hP_irr.ne_zero; rw [hP_lin, h0.1, h0.2.1, h0.2.2]; simp
    obtain ⟨u0, v0, huv0_li, huv0_ker, hspan_ker⟩ :
        ∃ u0 v0 : Space3, LinearIndependent ℝ ![u0, v0] ∧
          MvPolynomial.eval u0 P = 0 ∧ MvPolynomial.eval v0 P = 0 ∧
          ∀ w : Space3, MvPolynomial.eval w P = 0 → ∃ s t : ℝ, w = s • u0 + t • v0 := by
      rcases ha_ne with h0 | h1 | h2
      · refine ⟨![-a1, a0, 0], ![-a2, 0, a0], ?_, ?_, ?_, fun w hw => ?_⟩
        · rw [LinearIndependent.pair_iff]; intro r s hrs
          have h1 := congrFun hrs 1; have h2 := congrFun hrs 2
          simp at h1 h2; exact ⟨h1.resolve_right h0, h2.resolve_right h0⟩
        · rw [hP_lin]; simp; ring
        · rw [hP_lin]; simp; ring
        · rw [hP_lin] at hw; simp at hw
          refine ⟨w 1 / a0, w 2 / a0, ?_⟩
          ext i; fin_cases i
          · simp; field_simp [h0]; linarith
          · simp [div_mul_cancel₀ _ h0]
          · simp [div_mul_cancel₀ _ h0]
      · refine ⟨![a1, -a0, 0], ![0, -a2, a1], ?_, ?_, ?_, fun w hw => ?_⟩
        · rw [LinearIndependent.pair_iff]; intro r s hrs
          have h0 := congrFun hrs 0; have h2 := congrFun hrs 2
          simp at h0 h2; exact ⟨h0.resolve_right h1, h2.resolve_right h1⟩
        · rw [hP_lin]; simp; ring
        · rw [hP_lin]; simp; ring
        · rw [hP_lin] at hw; simp at hw
          refine ⟨w 0 / a1, w 2 / a1, ?_⟩
          ext i; fin_cases i
          · simp [div_mul_cancel₀ _ h1]
          · simp; field_simp [h1]; linarith
          · simp [div_mul_cancel₀ _ h1]
      · refine ⟨![a2, 0, -a0], ![0, a2, -a1], ?_, ?_, ?_, fun w hw => ?_⟩
        · rw [LinearIndependent.pair_iff]; intro r s hrs
          have h0 := congrFun hrs 0; have h1 := congrFun hrs 1
          simp at h0 h1; exact ⟨h0.resolve_right h2, h1.resolve_right h2⟩
        · rw [hP_lin]; simp; ring
        · rw [hP_lin]; simp; ring
        · rw [hP_lin] at hw; simp at hw
          refine ⟨w 0 / a2, w 1 / a2, ?_⟩
          ext i; fin_cases i
          · simp [div_mul_cancel₀ _ h2]
          · simp [div_mul_cancel₀ _ h2]
          · simp; field_simp [h2]; linarith
    have hP_line (s t : ℝ) : MvPolynomial.eval (s • u0 + t • v0) P = 0 := by
      have h1 := huv0_ker; have h2 := hspan_ker.1
      rw [hP_lin] at h1 h2 ⊢; simp at h1 h2 ⊢; linear_combination s * h1 + t * h2
    -- `H` vanishes on `Sig3 ∩ {P = 0}` which has infinitely many rays, hence on all of `span{u0, v0}`
    have hH_line : ∀ s t : ℝ, MvPolynomial.eval (s • u0 + t • v0) H = 0 := by
      let q : Polynomial ℝ := MvPolynomial.aeval (fun i : Fin 3 =>
        Polynomial.C (u0 i) + Polynomial.C (v0 i) * Polynomial.X) H
      have hq_ev (t : ℝ) : q.eval t = MvPolynomial.eval (u0 + t • v0) H := by
        have hgen (Q : MvPolynomial (Fin 3) ℝ) :
            (MvPolynomial.aeval (fun i : Fin 3 => Polynomial.C (u0 i) + Polynomial.C (v0 i) * Polynomial.X) Q).eval t =
            MvPolynomial.eval (u0 + t • v0) Q := by
          induction Q using MvPolynomial.induction_on with
          | C r => simp
          | add p q hp hq => rw [map_add, Polynomial.eval_add, map_add, hp, hq]
          | mul_X p i hp => rw [map_mul, Polynomial.eval_mul, map_mul, hp]; congr 1; simp; ring
        exact hgen H
      have hq0 : q = 0 := by
        by_contra hq_ne
        apply hP_inf
        let S : Finset Space3 := insert v0 (q.roots.toFinset.image fun t => u0 + t • v0)
        refine ⟨S, fun w ⟨hwS, hwP⟩ hw_ne => ?_⟩
        obtain ⟨s, t, rfl⟩ := hspan_ker.2 w hwP
        by_cases hs : s = 0
        · refine ⟨v0, Finset.mem_insert_self _ _, t, by simp [hs]⟩
        · have hroot : q.eval (t / s) = 0 := by
            rw [hq_ev]
            have hsc : s • u0 + t • v0 = s • (u0 + (t / s) • v0) := by
              ext i; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; field_simp [hs]
            have hwH := hwS.2.2; rw [hsc, hH_hom.eval_smul] at hwH
            exact (mul_eq_zero.mp hwH).resolve_left (pow_ne_zero 3 hs)
          refine ⟨u0 + (t / s) • v0, Finset.mem_insert_of_mem (Finset.mem_image.mpr
            ⟨t / s, Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hq_ne).mpr hroot), rfl⟩), s, ?_⟩
          ext i; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; field_simp [hs]
      intro s t
      by_cases hs : s = 0
      · subst hs; simp only [zero_smul, zero_add]
        have hlim : Filter.Tendsto (fun ε : ℝ => MvPolynomial.eval (ε • u0 + t • v0) H) (𝓝 0)
            (𝓝 (MvPolynomial.eval ((0 : ℝ) • u0 + t • v0) H)) :=
          (continuous_eval_mvPoly_m H).continuousAt.tendsto.comp
            (show Continuous (fun ε : ℝ => ε • u0 + t • v0) by fun_prop).continuousAt
        have hzero_ev : ∀ ε : ℝ, ε ≠ 0 → MvPolynomial.eval (ε • u0 + t • v0) H = 0 := fun ε hε => by
          have hsc : ε • u0 + t • v0 = ε • (u0 + (t / ε) • v0) := by
            ext i; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; field_simp [hε]
          rw [hsc, hH_hom.eval_smul, ← hq_ev, hq0, Polynomial.eval_zero, mul_zero]
        have hlim0 : Filter.Tendsto (fun ε : ℝ => MvPolynomial.eval (ε • u0 + t • v0) H) (𝓝[≠] 0) (𝓝 0) :=
          tendsto_const_nhds.congr' (eventually_nhdsWithin_of_forall fun ε hε => (hzero_ev ε hε).symm)
        have hlim' : Filter.Tendsto (fun ε : ℝ => MvPolynomial.eval (ε • u0 + t • v0) H) (𝓝[≠] (0 : ℝ))
            (𝓝 (MvPolynomial.eval ((0 : ℝ) • u0 + t • v0) H)) :=
          hlim.mono_left nhdsWithin_le_nhds
        simpa using tendsto_nhds_unique hlim' hlim0
      · have hsc : s • u0 + t • v0 = s • (u0 + (t / s) • v0) := by
          ext i; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; field_simp [hs]
        rw [hsc, hH_hom.eval_smul, ← hq_ev, hq0, Polynomial.eval_zero, mul_zero]
    -- Lift `span {u0, v0}` to a real singular line of `F`
    let u4 : Space := M *ᵥ Fin.cons 0 u0
    let v4 : Space := M *ᵥ Fin.cons 0 v0
    apply hno_line
    refine ⟨u4, v4, ?_, fun s t => ?_⟩
    · rw [LinearIndependent.pair_iff]; intro a b hab
      have h0 : M *ᵥ (a • Fin.cons 0 u0 + b • Fin.cons 0 v0) = 0 := by
        simpa [u4, v4, Matrix.mulVec_add, Matrix.mulVec_smul] using hab
      have h1 : a • Fin.cons 0 u0 + b • Fin.cons 0 v0 = 0 :=
        Matrix.mulVec_injective_of_det_ne_zero hM_det (h0.trans (Matrix.mulVec_zero M).symm)
      exact LinearIndependent.pair_iff.mp huv0_li a b (funext fun j => by
        simpa using congrFun h1 j.succ)
    · have hcomb : s • u4 + t • v4 = M *ᵥ Fin.cons 0 (s • u0 + t • v0) := by
        simp only [u4, v4, ← Matrix.mulVec_smul, ← Matrix.mulVec_add]; congr 1
        ext i; refine Fin.cases ?_ (fun j => rfl) i; simp
      rw [hcomb]
      let w := s • u0 + t • v0
      have hwP : MvPolynomial.eval w P = 0 := hP_line s t
      have hwG : MvPolynomial.eval w G = 0 := by dsimp only [G]; rw [hK, map_mul, map_pow, hwP]; ring
      have hw_pdG (j : Fin 3) : MvPolynomial.eval w (MvPolynomial.pderiv j G) = 0 := by
        dsimp only [G]; rw [hK, MvPolynomial.pderiv_mul, show P ^ 2 = P * P from sq P, MvPolynomial.pderiv_mul]
        simp [hwP]
      refine ⟨by rw [← eval_linPull M F, ← hG_ev]; exact hwG, ?_⟩
      rw [← fderiv_eval_linPull_eq_zero_iff hM_det F, fderiv_eval_eq_zero_iff_pderiv]
      intro i; refine Fin.cases ?_ (fun j => ?_) i
      · rw [← hH_ev]; exact hH_line s t
      · rw [← hG_pd]; exact hw_pdG j
  · -- Case `deg P = 2`: `G = C c * P ^ 2`, `P ∣ H`, `0 < c`
    have hK_deg : K.totalDegree = 0 := by omega
    have hK_hom : K.IsHomogeneous 0 := hK_deg ▸ (isHomogeneous_of_mul_m (hK ▸ hG_hom) (hK ▸ hG_ne)).2.1
    let c : ℝ := K.coeff 0
    have hK_eq : K = MvPolynomial.C c := hom0_eq_C_m hK_hom
    have hG_eq : G = MvPolynomial.C c * P ^ 2 := by dsimp only [G]; rw [hK, hK_eq, mul_comm]
    have hc_ne : c ≠ 0 := fun h0 => hG_ne (by rw [hG_eq, h0, map_zero, zero_mul])
    have hP_hom2 : P.IsHomogeneous 2 := hdeg2 ▸ hP_hom
    have hP_dvd_H : P ∣ H := by
      by_contra hndvd
      by_cases hH0 : H = 0
      · exact hndvd (hH0 ▸ dvd_zero P)
      · have hfin := finite_common_rays_of_coprime_mvPoly3 hP_hom2 hH_hom hP_irr.ne_zero hH0
          fun R hR hRP hRH => hndvd ((hR.associated_of_dvd hP_irr hRP).dvd_iff_dvd_left.mp hRH)
        have hsub_PH : Sig3 ∩ {u : Space3 | MvPolynomial.eval u P = 0} ⊆
            {u : Space3 | MvPolynomial.eval u P = 0 ∧ MvPolynomial.eval u H = 0} :=
          fun _ hu => ⟨hu.2, hu.1.2.2⟩
        exact hP_inf (hasFiniteRayCoverM_mono hsub_PH hfin)
    have hP_inf_all : ¬ HasFiniteRayCoverM {u : Space3 | MvPolynomial.eval u P = 0} := fun h =>
      hP_inf (hasFiniteRayCoverM_mono (fun _ hu => hu.2) h)
    have hc_pos : 0 < c := by
      by_contra hle; push Not at hle
      have hc_neg : c < 0 := lt_of_le_of_ne hle hc_ne
      obtain ⟨u, huP⟩ : ∃ u : Space3, MvPolynomial.eval u P ≠ 0 := by
        by_contra! hall; exact hP_irr.ne_zero (mvPoly_eq_zero_of_box_e P 0 1 one_pos fun u _ => hall u)
      have hu_ne : u ≠ 0 := fun h0 => huP (by
        have h := hP_hom2.eval_smul (0 : ℝ) u; simpa [h0] using h)
      obtain ⟨k, hk⟩ : ∃ k : Fin 3, u k ≠ 0 := by by_contra! h; exact hu_ne (funext h)
      let v : Space3 := Pi.single (k.succAbove 0) 1
      have huv_li : LinearIndependent ℝ ![u, v] := by
        rw [LinearIndependent.pair_iff]; intro r s hrs
        have h1 := congrFun hrs k
        have hvk : v k = 0 := Pi.single_eq_of_ne (Fin.succAbove_ne k 0).symm _
        simp [hvk] at h1
        have hr0 : r = 0 := h1.resolve_right hk
        have h2 := congrFun hrs (k.succAbove 0)
        simp [hr0, v] at h2
        exact ⟨hr0, h2⟩
      let u4 : Space := M *ᵥ Fin.cons 0 u
      let v4 : Space := M *ᵥ Fin.cons 0 v
      have hli4 : LinearIndependent ℝ ![u4, v4] := by
        rw [LinearIndependent.pair_iff]; intro r s hrs
        have h0 : M *ᵥ (r • Fin.cons 0 u + s • Fin.cons 0 v) = 0 := by
          simpa [u4, v4, Matrix.mulVec_add, Matrix.mulVec_smul] using hrs
        have h1 := Matrix.mulVec_injective_of_det_ne_zero hM_det (h0.trans (Matrix.mulVec_zero M).symm)
        exact LinearIndependent.pair_iff.mp huv_li r s (funext fun j => by simpa using congrFun h1 j.succ)
      have hnn : ∀ s t : ℝ, 0 ≤ -MvPolynomial.eval (s • u4 + t • v4) F := fun s t => by
        have hcomb : s • u4 + t • v4 = M *ᵥ Fin.cons 0 (s • u + t • v) := by
          simp only [u4, v4, ← Matrix.mulVec_smul, ← Matrix.mulVec_add]; congr 1
          ext i; refine Fin.cases ?_ (fun _ => rfl) i; simp
        rw [hcomb, ← eval_linPull M F]
        change 0 ≤ -MvPolynomial.eval (Fin.cons 0 (s • u + t • v)) F'
        rw [← hG_ev]; change 0 ≤ -MvPolynomial.eval (s • u + t • v) G; rw [hG_eq]
        simp only [map_mul, map_pow, MvPolynomial.eval_C]
        nlinarith [sq_nonneg (MvPolynomial.eval (s • u + t • v) P)]
      have hzero := hplane u4 v4 hli4 hnn 1 0
      simp only [one_smul, zero_smul, add_zero, u4, ← eval_linPull M F] at hzero
      change -MvPolynomial.eval (Fin.cons 0 u) F' = 0 at hzero
      rw [← hG_ev] at hzero; change -MvPolynomial.eval u G = 0 at hzero; rw [hG_eq] at hzero
      simp only [map_mul, map_pow, MvPolynomial.eval_C] at hzero
      have hsq : 0 < (MvPolynomial.eval u P) ^ 2 := sq_pos_of_ne_zero huP
      nlinarith
    exact ⟨c, P, hc_pos, hP_hom2, hP_irr, hG_eq, hP_dvd_H, hP_inf_all⟩

/-- From a planar double conic certificate on `ker h₀`, constructs smooth conic linear forms
`u₁, u₂, u₃` satisfying all hypotheses of `ExteriorSingularLocusRegime.smoothDoubleConic`. -/
private theorem smooth_conic_coords_of_planar_cert
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4)
    (h₀ : Space →ₗ[ℝ] ℝ) (M : Matrix (Fin 4) (Fin 4) ℝ) (hM_det : M.det ≠ 0)
    (hM_h₀ : ∀ x : Space, h₀ (M *ᵥ x) = x 0)
    (c : ℝ) (Q : MvPolynomial (Fin 3) ℝ) (hc_pos : 0 < c)
    (hQ_hom : Q.IsHomogeneous 2) (hQ_irr : Irreducible Q)
    (hG_eq : (MvPolynomial.finSuccEquiv ℝ 3 (linPull M F)).coeff 0 = MvPolynomial.C c * Q ^ 2)
    (hQ_inf : ¬ HasFiniteRayCoverM {u : Space3 | MvPolynomial.eval u Q = 0}) :
    ∃ u₁ u₂ u₃ : Space →ₗ[ℝ] ℝ,
      (∀ x, h₀ x = 0 → u₁ x = 0 → u₂ x = 0 → u₃ x = 0 → x = 0) ∧
      (∀ x, h₀ x = 0 → 0 ≤ MvPolynomial.eval x F) ∧
      (∀ x, h₀ x = 0 → MvPolynomial.eval x F = 0 → (u₁ x) ^ 2 + (u₂ x) ^ 2 = (u₃ x) ^ 2) := by
  obtain ⟨p₀, hp₀_z, hp₀_ne⟩ : ∃ p₀ : Space3, MvPolynomial.eval p₀ Q = 0 ∧ p₀ ≠ 0 := by
    by_contra! hall; exact hQ_inf ⟨∅, fun u hu hu0 => absurd (hall u hu) hu0⟩
  obtain ⟨N, d, hN_det, _, hd_ne, hQ_std⟩ := irred_deg2_infinite_zeros_std_form hQ_hom hQ_irr hQ_inf hp₀_ne hp₀_z
  have hG_ev := (finSucc_coeff01_props (linPull M F) (linPull_isHomogeneous M hF_hom)).2.2.1
  -- Linear map `w(x) = N⁻¹ *ᵥ (fun j : Fin 3 => (M⁻¹ *ᵥ x) j.succ)`
  let proj3 : Space →ₗ[ℝ] Space3 :=
    { toFun := fun x j => (M⁻¹ *ᵥ x) j.succ
      map_add' := fun x y => by ext j; simp [Matrix.mulVec_add]
      map_smul' := fun r x => by ext j; simp [Matrix.mulVec_smul] }
  let wMap : Space →ₗ[ℝ] Space3 := N⁻¹.mulVecLin.comp proj3
  let u₁ : Space →ₗ[ℝ] ℝ := (1 / 2 : ℝ) • ((LinearMap.proj 0).comp wMap - (LinearMap.proj 2).comp wMap)
  let u₂ : Space →ₗ[ℝ] ℝ := (LinearMap.proj 1).comp wMap
  let u₃ : Space →ₗ[ℝ] ℝ := (1 / 2 : ℝ) • ((LinearMap.proj 0).comp wMap + (LinearMap.proj 2).comp wMap)
  have hcoord (x : Space) (hx0 : h₀ x = 0) :
      MvPolynomial.eval x F = c * (d * (wMap x 0 * wMap x 2 - (wMap x 1) ^ 2)) ^ 2 := by
    let z : Space := M⁻¹ *ᵥ x
    have hMz : M *ᵥ z = x := by
      simp [z, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det)]
    have hz0 : z 0 = 0 := by rw [← hM_h₀ z, hMz, hx0]
    have hz_cons : z = Fin.cons 0 (proj3 x) := by
      ext i; refine Fin.cases ?_ (fun _ => rfl) i; exact hz0
    have hNw : N *ᵥ wMap x = proj3 x := by
      simp [wMap, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv N (isUnit_iff_ne_zero.mpr hN_det)]
    calc MvPolynomial.eval x F = MvPolynomial.eval z (linPull M F) := by rw [eval_linPull, hMz]
      _ = MvPolynomial.eval (proj3 x) ((MvPolynomial.finSuccEquiv ℝ 3 (linPull M F)).coeff 0) := by
        rw [hG_ev, ← hz_cons]
      _ = c * (MvPolynomial.eval (proj3 x) Q) ^ 2 := by rw [hG_eq]; simp
      _ = c * (MvPolynomial.eval (wMap x) (linPull N Q)) ^ 2 := by rw [eval_linPull, hNw]
      _ = c * (d * (wMap x 0 * wMap x 2 - (wMap x 1) ^ 2)) ^ 2 := by rw [hQ_std]; simp
  refine ⟨u₁, u₂, u₃, ?_, fun x hx0 => ?_, fun x hx0 hxF => ?_⟩
  · intro x hx0 h1 h2 h3
    have hw0 : wMap x 0 = 0 := by simp [u₁, u₃] at h1 h3; linarith
    have hw1 : wMap x 1 = 0 := by simpa [u₂] using h2
    have hw2 : wMap x 2 = 0 := by simp [u₁, u₃] at h1 h3; linarith
    have hw_zero : wMap x = 0 := by ext i; fin_cases i <;> assumption
    have hproj0 : proj3 x = 0 := by
      have : N *ᵥ wMap x = proj3 x := by
        simp [wMap, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv N (isUnit_iff_ne_zero.mpr hN_det)]
      rw [← this, hw_zero, Matrix.mulVec_zero]
    let z : Space := M⁻¹ *ᵥ x
    have hMz : M *ᵥ z = x := by
      simp [z, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det)]
    have hz0 : z 0 = 0 := by rw [← hM_h₀ z, hMz, hx0]
    have hz_all : z = 0 := by
      ext i; refine Fin.cases hz0 (fun j => congrFun hproj0 j) i
    rw [← hMz, hz_all, Matrix.mulVec_zero]
  · rw [hcoord x hx0]; positivity
  · rw [hcoord x hx0] at hxF
    have hsq : (d * (wMap x 0 * wMap x 2 - (wMap x 1) ^ 2)) ^ 2 = 0 :=
      (mul_eq_zero.mp hxF).resolve_left hc_pos.ne'
    have hq0 : wMap x 0 * wMap x 2 - (wMap x 1) ^ 2 = 0 :=
      (mul_eq_zero.mp (sq_eq_zero_iff.mp hsq)).resolve_left hd_ne
    simp only [u₁, u₂, u₃, LinearMap.smul_apply, LinearMap.sub_apply, LinearMap.add_apply,
      LinearMap.comp_apply, LinearMap.proj_apply, smul_eq_mul]
    nlinarith

/-- **Two-conics impossibility:**
A `ℂ`-irreducible homogeneous quartic `F` cannot admit two linearly independent hyperplanes
`ker h₀, ker h₁` each containing infinitely many real singular rays of `F` (when `F` has no
real singular line and `NoNonnegativePositiveLine (-F)`). -/
private theorem two_smooth_double_conics_impossible
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4)
    (hF_irr : Irreducible F) (hF_irrC : Irreducible (F.map Complex.ofRealHom))
    (hplane : NoNonnegativePositiveLine (fun x => -MvPolynomial.eval x F))
    (hno_line : ¬ ∃ u v : Space, LinearIndependent ℝ ![u, v] ∧
      ∀ s t : ℝ, MvPolynomial.eval (s • u + t • v) F = 0 ∧
        fderiv ℝ (fun x => MvPolynomial.eval x F) (s • u + t • v) = 0)
    (h₀ h₁ : Space →ₗ[ℝ] ℝ) (hli : LinearIndependent ℝ ![h₀, h₁])
    (hinf0 : ¬ HasFiniteRayCoverM {x : Space | h₀ x = 0 ∧ MvPolynomial.eval x F = 0 ∧
      fderiv ℝ (fun y => MvPolynomial.eval y F) x = 0})
    (hinf1 : ¬ HasFiniteRayCoverM {x : Space | h₁ x = 0 ∧ MvPolynomial.eval x F = 0 ∧
      fderiv ℝ (fun y => MvPolynomial.eval y F) x = 0}) :
    False := by
  obtain ⟨M, hM_det, hM0, hM1⟩ := exists_two_hyperplane_frame h₀ h₁ hli
  let F' := linPull M F
  have hF'_hom : F'.IsHomogeneous 4 := linPull_isHomogeneous M hF_hom
  have hF'_irrC : Irreducible (F'.map Complex.ofRealHom) := by
    rw [map_linPull_ofReal]
    have hMC_det : (M.map Complex.ofRealHom).det ≠ 0 := by
      have hm : (M.map Complex.ofRealHom).det = (M.det : ℂ) :=
        (RingHom.map_det Complex.ofRealHom M).symm
      rw [hm]; exact Complex.ofReal_ne_zero.mpr hM_det
    exact irreducible_linPull hMC_det hF_irrC
  -- Planar double-conic certificate on `X₀ = 0`
  obtain ⟨c₀, Q₀_3, hc₀_pos, hQ₀_hom3, hQ₀_irr3, hG0_eq, hQ₀_dvd_H0, _⟩ :=
    planar_infinite_singular_cert F hF_hom hF_irr hplane hno_line h₀ M hM_det hM0 hinf0
  -- Planar double-conic certificate on `X₁ = 0` via swapping coordinates `0 ↔ 1`
  let S01 : Matrix (Fin 4) (Fin 4) ℝ := !![0, 1, 0, 0; 1, 0, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]
  have hS01_det : S01.det ≠ 0 := by
    rw [Matrix.det_succ_row_zero]
    simp [S01, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
  have hMS_det : (M * S01).det ≠ 0 := by rw [Matrix.det_mul]; exact mul_ne_zero hM_det hS01_det
  have hS01_mv (x : Space) : S01 *ᵥ x = ![x 1, x 0, x 2, x 3] := by
    ext i; fin_cases i <;> simp [S01, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  have hMS_h1 (x : Space) : h₁ ((M * S01) *ᵥ x) = x 0 := by
    rw [← Matrix.mulVec_mulVec, hM1, hS01_mv]; rfl
  obtain ⟨c₁, Q₁_3, hc₁_pos, hQ₁_hom3, hQ₁_irr3, hG1_eq, hQ₁_dvd_H1, _⟩ :=
    planar_infinite_singular_cert F hF_hom hF_irr hplane hno_line h₁ (M * S01) hMS_det hMS_h1 hinf1
  -- Lift `Q₀_3, Q₁_3` into `MvPolynomial (Fin 4) ℝ` and work with `res0, res1`
  let res0 : MvPolynomial (Fin 4) ℝ →ₐ[ℝ] MvPolynomial (Fin 4) ℝ :=
    MvPolynomial.aeval ![0, MvPolynomial.X 1, MvPolynomial.X 2, MvPolynomial.X 3]
  let res1 : MvPolynomial (Fin 4) ℝ →ₐ[ℝ] MvPolynomial (Fin 4) ℝ :=
    MvPolynomial.aeval ![MvPolynomial.X 0, 0, MvPolynomial.X 2, MvPolynomial.X 3]
  let emb0 : MvPolynomial (Fin 3) ℝ →ₐ[ℝ] MvPolynomial (Fin 4) ℝ :=
    MvPolynomial.aeval ![MvPolynomial.X 1, MvPolynomial.X 2, MvPolynomial.X 3]
  let emb1 : MvPolynomial (Fin 3) ℝ →ₐ[ℝ] MvPolynomial (Fin 4) ℝ :=
    MvPolynomial.aeval ![MvPolynomial.X 0, MvPolynomial.X 2, MvPolynomial.X 3]
  have hres0_ev (P : MvPolynomial (Fin 4) ℝ) (x : Space) :
      MvPolynomial.eval x (res0 P) = MvPolynomial.eval ![0, x 1, x 2, x 3] P := by
    induction P using MvPolynomial.induction_on with
    | C r => simp [res0]
    | add p q hp hq => rw [map_add, map_add, map_add, hp, hq]
    | mul_X p i hp => rw [map_mul, map_mul, map_mul, hp]; congr 1; fin_cases i <;> simp [res0]
  have hres1_ev (P : MvPolynomial (Fin 4) ℝ) (x : Space) :
      MvPolynomial.eval x (res1 P) = MvPolynomial.eval ![x 0, 0, x 2, x 3] P := by
    induction P using MvPolynomial.induction_on with
    | C r => simp [res1]
    | add p q hp hq => rw [map_add, map_add, map_add, hp, hq]
    | mul_X p i hp => rw [map_mul, map_mul, map_mul, hp]; congr 1; fin_cases i <;> simp [res1]
  have hemb0_ev (P : MvPolynomial (Fin 3) ℝ) (x : Space) :
      MvPolynomial.eval x (emb0 P) = MvPolynomial.eval ![x 1, x 2, x 3] P := by
    induction P using MvPolynomial.induction_on with
    | C r => simp [emb0]
    | add p q hp hq => rw [map_add, map_add, map_add, hp, hq]
    | mul_X p i hp => rw [map_mul, map_mul, map_mul, hp]; congr 1; fin_cases i <;> simp [emb0]
  have hemb1_ev (P : MvPolynomial (Fin 3) ℝ) (x : Space) :
      MvPolynomial.eval x (emb1 P) = MvPolynomial.eval ![x 0, x 2, x 3] P := by
    induction P using MvPolynomial.induction_on with
    | C r => simp [emb1]
    | add p q hp hq => rw [map_add, map_add, map_add, hp, hq]
    | mul_X p i hp => rw [map_mul, map_mul, map_mul, hp]; congr 1; fin_cases i <;> simp [emb1]
  have hemb0_hom {P : MvPolynomial (Fin 3) ℝ} {n : ℕ} (hP : P.IsHomogeneous n) :
      (emb0 P).IsHomogeneous n := by
    rw [MvPolynomial.as_sum P, map_sum]
    refine MvPolynomial.IsHomogeneous.sum _ _ n fun d hd => ?_
    have hdeg : ∑ i ∈ d.support, d i = n := by
      have := hP (MvPolynomial.mem_support_iff.mp hd)
      simpa [Finsupp.weight_apply, Finsupp.sum] using this
    rw [MvPolynomial.monomial_eq, Finsupp.prod, map_mul, map_prod]
    have hC : emb0 (MvPolynomial.C (P.coeff d)) = MvPolynomial.C (P.coeff d) := by simp [emb0]
    rw [hC]
    have hX (i : Fin 3) : (emb0 (MvPolynomial.X i)).IsHomogeneous 1 := by
      fin_cases i <;> simp [emb0, MvPolynomial.isHomogeneous_X]
    have hprod : (∏ i ∈ d.support, emb0 (MvPolynomial.X i ^ d i)).IsHomogeneous n := by
      rw [← hdeg]; exact MvPolynomial.IsHomogeneous.prod d.support _ (fun i => d i) fun i _ => by
        rw [map_pow]; simpa using (hX i).pow (d i)
    simpa only [zero_add] using (MvPolynomial.isHomogeneous_C (Fin 4) (P.coeff d)).mul hprod
  have hemb1_hom {P : MvPolynomial (Fin 3) ℝ} {n : ℕ} (hP : P.IsHomogeneous n) :
      (emb1 P).IsHomogeneous n := by
    rw [MvPolynomial.as_sum P, map_sum]
    refine MvPolynomial.IsHomogeneous.sum _ _ n fun d hd => ?_
    have hdeg : ∑ i ∈ d.support, d i = n := by
      have := hP (MvPolynomial.mem_support_iff.mp hd)
      simpa [Finsupp.weight_apply, Finsupp.sum] using this
    rw [MvPolynomial.monomial_eq, Finsupp.prod, map_mul, map_prod]
    have hC : emb1 (MvPolynomial.C (P.coeff d)) = MvPolynomial.C (P.coeff d) := by simp [emb1]
    rw [hC]
    have hX (i : Fin 3) : (emb1 (MvPolynomial.X i)).IsHomogeneous 1 := by
      fin_cases i <;> simp [emb1, MvPolynomial.isHomogeneous_X]
    have hprod : (∏ i ∈ d.support, emb1 (MvPolynomial.X i ^ d i)).IsHomogeneous n := by
      rw [← hdeg]; exact MvPolynomial.IsHomogeneous.prod d.support _ (fun i => d i) fun i _ => by
        rw [map_pow]; simpa using (hX i).pow (d i)
    simpa only [zero_add] using (MvPolynomial.isHomogeneous_C (Fin 4) (P.coeff d)).mul hprod
  have hres0_hom {P : MvPolynomial (Fin 4) ℝ} {n : ℕ} (hP : P.IsHomogeneous n) :
      (res0 P).IsHomogeneous n := by
    rw [MvPolynomial.as_sum P, map_sum]
    refine MvPolynomial.IsHomogeneous.sum _ _ n fun d hd => ?_
    have hdeg : ∑ i ∈ d.support, d i = n := by
      have := hP (MvPolynomial.mem_support_iff.mp hd)
      simpa [Finsupp.weight_apply, Finsupp.sum] using this
    rw [MvPolynomial.monomial_eq, Finsupp.prod, map_mul, map_prod]
    have hC : res0 (MvPolynomial.C (P.coeff d)) = MvPolynomial.C (P.coeff d) := by simp [res0]
    rw [hC]
    have hX (i : Fin 4) : (res0 (MvPolynomial.X i)).IsHomogeneous 1 := by
      fin_cases i
      · simp [res0, MvPolynomial.isHomogeneous_zero]
      · simp [res0, MvPolynomial.isHomogeneous_X]
      · simp [res0, MvPolynomial.isHomogeneous_X]
      · simp [res0, MvPolynomial.isHomogeneous_X]
    have hprod : (∏ i ∈ d.support, res0 (MvPolynomial.X i ^ d i)).IsHomogeneous n := by
      rw [← hdeg]; exact MvPolynomial.IsHomogeneous.prod d.support _ (fun i => d i) fun i _ => by
        rw [map_pow]; simpa using (hX i).pow (d i)
    simpa only [zero_add] using (MvPolynomial.isHomogeneous_C (Fin 4) (P.coeff d)).mul hprod
  have hres1_hom {P : MvPolynomial (Fin 4) ℝ} {n : ℕ} (hP : P.IsHomogeneous n) :
      (res1 P).IsHomogeneous n := by
    rw [MvPolynomial.as_sum P, map_sum]
    refine MvPolynomial.IsHomogeneous.sum _ _ n fun d hd => ?_
    have hdeg : ∑ i ∈ d.support, d i = n := by
      have := hP (MvPolynomial.mem_support_iff.mp hd)
      simpa [Finsupp.weight_apply, Finsupp.sum] using this
    rw [MvPolynomial.monomial_eq, Finsupp.prod, map_mul, map_prod]
    have hC : res1 (MvPolynomial.C (P.coeff d)) = MvPolynomial.C (P.coeff d) := by simp [res1]
    rw [hC]
    have hX (i : Fin 4) : (res1 (MvPolynomial.X i)).IsHomogeneous 1 := by
      fin_cases i
      · simp [res1, MvPolynomial.isHomogeneous_X]
      · simp [res1, MvPolynomial.isHomogeneous_zero]
      · simp [res1, MvPolynomial.isHomogeneous_X]
      · simp [res1, MvPolynomial.isHomogeneous_X]
    have hprod : (∏ i ∈ d.support, res1 (MvPolynomial.X i ^ d i)).IsHomogeneous n := by
      rw [← hdeg]; exact MvPolynomial.IsHomogeneous.prod d.support _ (fun i => d i) fun i _ => by
        rw [map_pow]; simpa using (hX i).pow (d i)
    simpa only [zero_add] using (MvPolynomial.isHomogeneous_C (Fin 4) (P.coeff d)).mul hprod
  have hres0_C (c : ℝ) : res0 (MvPolynomial.C c) = MvPolynomial.C c := by simp [res0]
  have hres1_C (c : ℝ) : res1 (MvPolynomial.C c) = MvPolynomial.C c := by simp [res1]
  have hemb0_C (c : ℝ) : emb0 (MvPolynomial.C c) = MvPolynomial.C c := by simp [emb0]
  have hemb1_C (c : ℝ) : emb1 (MvPolynomial.C c) = MvPolynomial.C c := by simp [emb1]
  have hpoly_eq {P Q : MvPolynomial (Fin 4) ℝ} (h : ∀ x : Space, MvPolynomial.eval x P = MvPolynomial.eval x Q) :
      P = Q :=
    sub_eq_zero.mp (mvPoly_eq_zero_of_box_e (P - Q) 0 1 one_pos fun x _ => by simp [h x])
  have hX01_dvd {P : MvPolynomial (Fin 4) ℝ} (h0 : res0 P = 0) (h1 : res1 P = 0) :
      MvPolynomial.X 0 * MvPolynomial.X 1 ∣ P := by
    obtain ⟨A, hA⟩ := X_dvd_of_eval_zero_m 0 P fun x hx0 => by
      have hx : (![0, x 1, x 2, x 3] : Space) = x := by ext i; fin_cases i <;> simp [hx0]
      rw [← hx, ← hres0_ev, h0, map_zero]
    have hX1A : MvPolynomial.X 1 ∣ A := X_dvd_of_eval_zero_m 1 A fun x hx1 => by
      by_cases hx0 : x 0 = 0
      · have hcont_upd : Continuous (fun ε : ℝ => Function.update x 0 ε) :=
          continuous_pi fun i => by
            by_cases hi : i = 0
            · subst hi; simp only [Function.update_self]; exact continuous_id
            · simp only [Function.update_of_ne hi]; exact continuous_const
        have hlim : Filter.Tendsto (fun ε : ℝ => MvPolynomial.eval (Function.update x 0 ε) A) (𝓝 0)
            (𝓝 (MvPolynomial.eval (Function.update x 0 0) A)) :=
          (continuous_eval_mvPoly_m A).continuousAt.tendsto.comp hcont_upd.continuousAt
        have hvan : ∀ ε : ℝ, ε ≠ 0 → MvPolynomial.eval (Function.update x 0 ε) A = 0 := fun ε hε => by
          have hp := congrArg (MvPolynomial.eval (Function.update x 0 ε)) hA
          have hP0 : MvPolynomial.eval (Function.update x 0 ε) P = 0 := by
            have hx : (![ε, 0, x 2, x 3] : Space) = Function.update x 0 ε := by
              ext i; fin_cases i <;> simp [hx1]
            rw [← hx]
            have h1' := congrArg (MvPolynomial.eval ![ε, 0, x 2, x 3]) h1
            rw [hres1_ev, map_zero] at h1'
            simpa using h1'
          rw [hP0, map_mul, MvPolynomial.eval_X, Function.update_self] at hp
          exact (mul_eq_zero.mp hp.symm).resolve_left hε
        have hlim0 : Filter.Tendsto (fun ε : ℝ => MvPolynomial.eval (Function.update x 0 ε) A) (𝓝[≠] 0) (𝓝 0) :=
          tendsto_const_nhds.congr' (eventually_nhdsWithin_of_forall fun ε hε => (hvan ε hε).symm)
        have hupd0 : Function.update x 0 0 = x := by ext i; by_cases hi : i = 0 <;> simp [hi, hx0]
        rw [hupd0] at hlim
        exact tendsto_nhds_unique (hlim.mono_left nhdsWithin_le_nhds) hlim0
      · have hp := congrArg (MvPolynomial.eval x) hA
        have hP0 : MvPolynomial.eval x P = 0 := by
          have hx : (![x 0, 0, x 2, x 3] : Space) = x := by ext i; fin_cases i <;> simp [hx1]
          rw [← hx, ← hres1_ev, h1, map_zero]
        rw [hP0, map_mul, MvPolynomial.eval_X] at hp
        exact (mul_eq_zero.mp hp.symm).resolve_left hx0
    obtain ⟨B, rfl⟩ := hX1A
    exact ⟨B, by rw [hA]; ring⟩
  -- Pull `res0 F'`, `res1 F'`, and normal derivatives
  let Q₀ : MvPolynomial (Fin 4) ℝ := emb0 Q₀_3
  let Q₁' : MvPolynomial (Fin 4) ℝ := emb1 Q₁_3
  have hF0_props := finSucc_coeff01_props F' hF'_hom
  have hF1_props := finSucc_coeff01_props (linPull (M * S01) F) (linPull_isHomogeneous _ hF_hom)
  have hres0_F' : res0 F' = MvPolynomial.C c₀ * Q₀ ^ 2 := hpoly_eq fun x => by
    rw [hres0_ev, show (![0, x 1, x 2, x 3] : Space) = Fin.cons 0 ![x 1, x 2, x 3] by ext i; fin_cases i <;> rfl,
      ← hF0_props.2.2.1, hG0_eq]
    simp [Q₀, hemb0_ev]
  have hres1_F' : res1 F' = MvPolynomial.C c₁ * Q₁' ^ 2 := hpoly_eq fun x => by
    rw [hres1_ev]
    have hsw : MvPolynomial.eval ![x 0, 0, x 2, x 3] F' =
        MvPolynomial.eval (Fin.cons 0 ![x 0, x 2, x 3]) (linPull (M * S01) F) := by
      dsimp only [F']; rw [eval_linPull, eval_linPull, ← Matrix.mulVec_mulVec]
      exact congrArg (fun v => MvPolynomial.eval (M *ᵥ v) F) (by
        rw [hS01_mv]; ext i; fin_cases i <;> rfl)
    rw [hsw, ← hF1_props.2.2.1, hG1_eq]; simp [Q₁', hemb1_ev]
  -- Check `res1 Q₀ ≠ 0` (else `X 0 ∣ Q₀_3`, impossible since `Q₀_3` irred deg 2)
  have hres1_Q₀_ne : res1 Q₀ ≠ 0 := by
    intro h0
    have hX0_dvd : MvPolynomial.X (0 : Fin 3) ∣ Q₀_3 := X_dvd_of_eval_zero_m 0 Q₀_3 fun u hu0 => by
      let w : Space := ![0, 0, u 1, u 2]
      have hv := congrArg (MvPolynomial.eval w) h0
      rw [hres1_ev] at hv; dsimp only [Q₀] at hv; rw [hemb0_ev, map_zero] at hv
      have hu_eq : (![![w 0, 0, w 2, w 3] 1, ![w 0, 0, w 2, w 3] 2, ![w 0, 0, w 2, w 3] 3] : Space3) = u := by
        ext i; fin_cases i <;> simp [w, hu0]
      rw [hu_eq] at hv; exact hv
    obtain ⟨K, hK⟩ := hX0_dvd
    have hK_hom := isHomogeneous_of_mul_m (hK ▸ hQ₀_hom3) (hK ▸ hQ₀_irr3.ne_zero)
    have hXd : (MvPolynomial.X (R := ℝ) (0 : Fin 3)).totalDegree = 1 :=
      (MvPolynomial.isHomogeneous_X ℝ 0).totalDegree (MvPolynomial.X_ne_zero 0)
    rcases hQ₀_irr3.isUnit_or_isUnit hK with hu | hu
    · exact not_isUnit_of_hom_pos (MvPolynomial.isHomogeneous_X ℝ 0) (by decide) hu
    · exact not_isUnit_of_hom_pos hK_hom.2.1 (by omega) hu
  -- Rescale `Q₁'` so `res1 F' = C c₀ * Q₁ ^ 2` and `res0 Q₁ = res1 Q₀`
  have hcomm_res (P : MvPolynomial (Fin 4) ℝ) : res1 (res0 P) = res0 (res1 P) :=
    hpoly_eq fun x => by
      rw [hres1_ev, hres0_ev, hres0_ev, hres1_ev]
      exact congrArg (fun v => MvPolynomial.eval v P) (by ext i; fin_cases i <;> rfl)
  have hsq_eq : MvPolynomial.C c₀ * (res1 Q₀) ^ 2 = MvPolynomial.C c₁ * (res0 Q₁') ^ 2 := by
    have h := hcomm_res F'
    rw [hres0_F', hres1_F'] at h
    simpa [res0, res1] using h
  let r : ℝ := Real.sqrt (c₁ / c₀)
  have hr_pos : 0 < r := Real.sqrt_pos.mpr (div_pos hc₁_pos hc₀_pos)
  have hr_sq : c₀ * r ^ 2 = c₁ := by
    rw [Real.sq_sqrt (div_pos hc₁_pos hc₀_pos).le]; exact mul_div_cancel₀ c₁ hc₀_pos.ne'
  have hdiff_zero : (res1 Q₀ - MvPolynomial.C r * res0 Q₁') * (res1 Q₀ + MvPolynomial.C r * res0 Q₁') = 0 := by
    have h1 : MvPolynomial.C c₀ * ((res1 Q₀) ^ 2 - (MvPolynomial.C r * res0 Q₁') ^ 2) = 0 := by
      have hcr : (MvPolynomial.C c₀ : MvPolynomial (Fin 4) ℝ) * MvPolynomial.C r ^ 2 = MvPolynomial.C c₁ := by
        rw [← map_pow, ← map_mul, hr_sq]
      calc MvPolynomial.C c₀ * ((res1 Q₀) ^ 2 - (MvPolynomial.C r * res0 Q₁') ^ 2)
          = MvPolynomial.C c₀ * (res1 Q₀) ^ 2 - (MvPolynomial.C c₀ * MvPolynomial.C r ^ 2) * (res0 Q₁') ^ 2 := by ring
        _ = MvPolynomial.C c₁ * (res0 Q₁') ^ 2 - MvPolynomial.C c₁ * (res0 Q₁') ^ 2 := by rw [hsq_eq, hcr]
        _ = 0 := sub_self _
    have h2 : (res1 Q₀) ^ 2 - (MvPolynomial.C r * res0 Q₁') ^ 2 = 0 :=
      (mul_eq_zero.mp h1).resolve_left (by simp [hc₀_pos.ne'])
    linear_combination h2
  obtain ⟨s, hs_ne, hs_sq, hs_eq⟩ :
      ∃ s : ℝ, s ≠ 0 ∧ c₀ * s ^ 2 = c₁ ∧ res1 Q₀ = MvPolynomial.C s * res0 Q₁' := by
    rcases mul_eq_zero.mp hdiff_zero with h | h
    · exact ⟨r, hr_pos.ne', hr_sq, sub_eq_zero.mp h⟩
    · refine ⟨-r, neg_ne_zero.mpr hr_pos.ne', by simpa using hr_sq, ?_⟩
      rw [map_neg]; linear_combination h
  let Q₁ : MvPolynomial (Fin 4) ℝ := MvPolynomial.C s * Q₁'
  have hres1_F'_scaled : res1 F' = MvPolynomial.C c₀ * Q₁ ^ 2 := by
    rw [hres1_F']; dsimp [Q₁]
    have hcs : (MvPolynomial.C c₀ : MvPolynomial (Fin 4) ℝ) * MvPolynomial.C s ^ 2 = MvPolynomial.C c₁ := by
      rw [← map_pow, ← map_mul, hs_sq]
    calc MvPolynomial.C c₁ * Q₁' ^ 2 = (MvPolynomial.C c₀ * MvPolynomial.C s ^ 2) * Q₁' ^ 2 := by rw [hcs]
      _ = MvPolynomial.C c₀ * (MvPolynomial.C s * Q₁') ^ 2 := by ring
  have hQ0_res0 : res0 Q₀ = Q₀ := hpoly_eq fun x => by
    rw [hres0_ev]; dsimp only [Q₀]; rw [hemb0_ev, hemb0_ev]; rfl
  have hQ1_res1 : res1 Q₁ = Q₁ := hpoly_eq fun x => by
    rw [hres1_ev]; dsimp only [Q₁, Q₁']; simp only [map_mul, MvPolynomial.eval_C, hemb1_ev]; rfl
  have hQ01_eq : res1 Q₀ = res0 Q₁ := by
    dsimp only [Q₁]; rw [map_mul, hres0_C]; exact hs_eq
  -- Define `Q := Q₀ + Q₁ - res1 Q₀`, so `res0 Q = Q₀` and `res1 Q = Q₁`
  let Q : MvPolynomial (Fin 4) ℝ := Q₀ + Q₁ - res1 Q₀
  have hQ_hom : Q.IsHomogeneous 2 := by
    have h0 : Q₀.IsHomogeneous 2 := hemb0_hom hQ₀_hom3
    have h1 : Q₁.IsHomogeneous 2 := by
      simpa using (MvPolynomial.isHomogeneous_C (Fin 4) s).mul (hemb1_hom hQ₁_hom3)
    exact (h0.add h1).sub (hres1_hom h0)
  have hres0_Q : res0 Q = Q₀ := by
    simp only [Q, map_sub, map_add, ← hQ01_eq, ← hcomm_res, hQ0_res0]; ring
  have hres1_Q : res1 Q = Q₁ := by
    have hres1_idem : res1 (res1 Q₀) = res1 Q₀ := hpoly_eq fun x => by
      rw [hres1_ev, hres1_ev, hres1_ev]
      exact congrArg (fun v => MvPolynomial.eval v Q₀) (by ext i; fin_cases i <;> rfl)
    simp only [Q, map_sub, map_add, hQ1_res1, hres1_idem]; ring
  -- Hence `X₀ X₁ ∣ (F' - C c₀ * Q ^ 2)`, so `F' = C c₀ * Q ^ 2 + X₀ X₁ * R`
  have hX01_F : MvPolynomial.X 0 * MvPolynomial.X 1 ∣ F' - MvPolynomial.C c₀ * Q ^ 2 :=
    hX01_dvd
      (by simp only [map_sub, map_mul, map_pow, hres0_C, hres0_F', hres0_Q]; ring)
      (by simp only [map_sub, map_mul, map_pow, hres1_C, hres1_F'_scaled, hres1_Q]; ring)
  obtain ⟨R, hR_eq⟩ := hX01_F
  have hF'_decomp : F' = MvPolynomial.C c₀ * Q ^ 2 + MvPolynomial.X 0 * MvPolynomial.X 1 * R := by
    linear_combination hR_eq
  have hR_hom : R.IsHomogeneous 2 := by
    by_cases hR0 : R = 0
    · rw [hR0]; exact MvPolynomial.isHomogeneous_zero _ _ 2
    · have hdiff_hom : (F' - MvPolynomial.C c₀ * Q ^ 2).IsHomogeneous 4 :=
        hF'_hom.sub (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) c₀).mul (hQ_hom.pow 2))
      have hX01_hom : (MvPolynomial.X (0 : Fin 4) * MvPolynomial.X (1 : Fin 4) : MvPolynomial (Fin 4) ℝ).IsHomogeneous 2 :=
        (MvPolynomial.isHomogeneous_X ℝ 0).mul (MvPolynomial.isHomogeneous_X ℝ 1)
      have hX01_ne : (MvPolynomial.X (0 : Fin 4) * MvPolynomial.X (1 : Fin 4) : MvPolynomial (Fin 4) ℝ) ≠ 0 :=
        mul_ne_zero (MvPolynomial.X_ne_zero 0) (MvPolynomial.X_ne_zero 1)
      have hm := isHomogeneous_of_mul_m (hR_eq ▸ hdiff_hom) (mul_ne_zero hX01_ne hR0)
      have hX01_deg : (MvPolynomial.X (0 : Fin 4) * MvPolynomial.X (1 : Fin 4) : MvPolynomial (Fin 4) ℝ).totalDegree = 2 :=
        hX01_hom.totalDegree hX01_ne
      have hRd : R.totalDegree = 2 := by omega
      exact hRd ▸ hm.2.1
  -- Differentiate wrt `0` and restrict to `X₀ = 0`: `Q₀_3 ∣ (res0 R as Fin 3)` ⇒ `res0 R = C α₀ * Q₀`
  have hres0_R : ∃ α₀ : ℝ, res0 R = MvPolynomial.C α₀ * Q₀ := by
    let proj0 : MvPolynomial (Fin 4) ℝ →ₐ[ℝ] MvPolynomial (Fin 3) ℝ :=
      MvPolynomial.aeval ![0, MvPolynomial.X 0, MvPolynomial.X 1, MvPolynomial.X 2]
    have hproj0_ev (P : MvPolynomial (Fin 4) ℝ) (u : Space3) :
        MvPolynomial.eval u (proj0 P) = MvPolynomial.eval (Fin.cons 0 u) P := by
      induction P using MvPolynomial.induction_on with
      | C r => simp [proj0]
      | add p q hp hq => rw [map_add, map_add, map_add, hp, hq]
      | mul_X p i hp => rw [map_mul, map_mul, map_mul, hp]; congr 1; fin_cases i <;> simp [proj0] <;> rfl
    let R0_3 : MvPolynomial (Fin 3) ℝ := proj0 R
    have hR0_emb : emb0 R0_3 = res0 R := hpoly_eq fun x => by
      rw [hemb0_ev, hproj0_ev, hres0_ev]
      exact congrArg (fun v => MvPolynomial.eval v R) (by ext i; fin_cases i <;> rfl)
    have hR0_hom : R0_3.IsHomogeneous 2 := isHomogeneous_of_eval_smul fun t u => by
      rw [hproj0_ev, hproj0_ev, show Fin.cons (0 : ℝ) (t • u) = t • Fin.cons 0 u by
        ext i; refine Fin.cases (by simp) (fun _ => rfl) i, hR_hom.eval_smul]
    let Q_pd0_3 : MvPolynomial (Fin 3) ℝ := proj0 (MvPolynomial.pderiv 0 Q)
    have hH0_eq : (MvPolynomial.finSuccEquiv ℝ 3 F').coeff 1 =
        MvPolynomial.C (2 * c₀) * Q₀_3 * Q_pd0_3 + MvPolynomial.X 0 * R0_3 := by
      apply sub_eq_zero.mp; apply mvPoly_eq_zero_of_box_e _ 0 1 one_pos; intro u _
      rw [map_sub, hF0_props.2.2.2.2]
      have hpdF : MvPolynomial.pderiv 0 F' =
          MvPolynomial.C (2 * c₀) * Q * MvPolynomial.pderiv 0 Q +
          MvPolynomial.X 1 * R + MvPolynomial.X 0 * MvPolynomial.X 1 * MvPolynomial.pderiv 0 R := by
        rw [hF'_decomp, map_add (MvPolynomial.pderiv 0), MvPolynomial.pderiv_mul, MvPolynomial.pderiv_C, zero_mul,
          zero_add, show Q ^ 2 = Q * Q from sq Q, MvPolynomial.pderiv_mul, MvPolynomial.pderiv_mul,
          MvPolynomial.pderiv_mul, MvPolynomial.pderiv_X_self, MvPolynomial.pderiv_X_of_ne (by decide : (1 : Fin 4) ≠ 0)]
        simp only [map_mul, map_ofNat]; ring
      have hQ_u : MvPolynomial.eval (Fin.cons 0 u) Q = MvPolynomial.eval u Q₀_3 := by
        let w : Space := Fin.cons 0 u
        have h1 := congrArg (MvPolynomial.eval w) hres0_Q
        rw [hres0_ev] at h1; dsimp only [Q₀] at h1; rw [hemb0_ev] at h1
        have hv1 : (![0, w 1, w 2, w 3] : Space) = w := by ext i; fin_cases i <;> rfl
        have hv2 : (![w 1, w 2, w 3] : Space3) = u := by ext i; fin_cases i <;> rfl
        rw [hv1, hv2] at h1; exact h1
      rw [hpdF]; simp [hQ_u, Q_pd0_3, R0_3, hproj0_ev]
    have hQ0_dvd_XR : Q₀_3 ∣ MvPolynomial.X 0 * R0_3 := by
      obtain ⟨W, hW⟩ := hQ₀_dvd_H0
      refine ⟨W - MvPolynomial.C (2 * c₀) * Q_pd0_3, ?_⟩
      linear_combination hH0_eq.symm.trans hW
    have hQ0_dvd_R0 : Q₀_3 ∣ R0_3 := by
      rcases hQ₀_irr3.prime.dvd_or_dvd hQ0_dvd_XR with hX | hR0
      · exfalso
        obtain ⟨K, hK⟩ := hX
        have hK_hom := isHomogeneous_of_mul_m (hK ▸ MvPolynomial.isHomogeneous_X ℝ 0) (hK ▸ MvPolynomial.X_ne_zero 0)
        have hQd : Q₀_3.totalDegree = 2 := hQ₀_hom3.totalDegree hQ₀_irr3.ne_zero
        omega
      · exact hR0
    obtain ⟨K, hK⟩ := hQ0_dvd_R0
    by_cases hR0_z : R0_3 = 0
    · refine ⟨0, ?_⟩; rw [← hR0_emb, hR0_z, map_zero, map_zero, zero_mul]
    · have hKm := isHomogeneous_of_mul_m (hK ▸ hR0_hom) (hK ▸ hR0_z)
      have hQd : Q₀_3.totalDegree = 2 := hQ₀_hom3.totalDegree hQ₀_irr3.ne_zero
      have hK_hom0 : K.IsHomogeneous 0 := (show K.totalDegree = 0 by omega) ▸ hKm.2.1
      let α : ℝ := K.coeff 0
      refine ⟨α, ?_⟩
      have hK_C : K = MvPolynomial.C α := hom0_eq_C_m hK_hom0
      rw [← hR0_emb, hK, hK_C, map_mul, hemb0_C, mul_comm]
  -- Symmetrically, `res1 R = C α₁ * Q₁`
  have hres1_R : ∃ α₁ : ℝ, res1 R = MvPolynomial.C α₁ * Q₁ := by
    let proj1 : MvPolynomial (Fin 4) ℝ →ₐ[ℝ] MvPolynomial (Fin 3) ℝ :=
      MvPolynomial.aeval ![MvPolynomial.X 0, 0, MvPolynomial.X 1, MvPolynomial.X 2]
    have hproj1_ev (P : MvPolynomial (Fin 4) ℝ) (u : Space3) :
        MvPolynomial.eval u (proj1 P) = MvPolynomial.eval ![u 0, 0, u 1, u 2] P := by
      induction P using MvPolynomial.induction_on with
      | C r => simp [proj1]
      | add p q hp hq => rw [map_add, map_add, map_add, hp, hq]
      | mul_X p i hp => rw [map_mul, map_mul, map_mul, hp]; congr 1; fin_cases i <;> simp [proj1]
    let R1_3 : MvPolynomial (Fin 3) ℝ := proj1 R
    have hR1_emb : emb1 R1_3 = res1 R := hpoly_eq fun x => by
      rw [hemb1_ev, hproj1_ev, hres1_ev]
      exact congrArg (fun v => MvPolynomial.eval v R) (by ext i; fin_cases i <;> rfl)
    have hR1_hom : R1_3.IsHomogeneous 2 := isHomogeneous_of_eval_smul fun t u => by
      rw [hproj1_ev, hproj1_ev, show (![(t • u) 0, (0 : ℝ), (t • u) 1, (t • u) 2] : Space) =
        t • ![u 0, 0, u 1, u 2] by ext i; fin_cases i <;> simp, hR_hom.eval_smul]
    let Q_pd1_3 : MvPolynomial (Fin 3) ℝ := proj1 (MvPolynomial.pderiv 1 Q)
    have hH1_eq : (MvPolynomial.finSuccEquiv ℝ 3 (linPull (M * S01) F)).coeff 1 =
        MvPolynomial.C (2 * c₀ * s) * Q₁_3 * Q_pd1_3 + MvPolynomial.X 0 * R1_3 := by
      apply sub_eq_zero.mp; apply mvPoly_eq_zero_of_box_e _ 0 1 one_pos; intro u _
      rw [map_sub, hF1_props.2.2.2.2]
      have hpd_swap : MvPolynomial.eval (Fin.cons 0 u) (MvPolynomial.pderiv 0 (linPull (M * S01) F)) =
          MvPolynomial.eval ![u 0, 0, u 1, u 2] (MvPolynomial.pderiv 1 F') := by
        have h1 := hasDerivAt_eval_mvPoly_coord (linPull (M * S01) F) (Fin.cons 0 u) 0
        have h2 := hasDerivAt_eval_mvPoly_coord F' ![u 0, 0, u 1, u 2] 1
        have hfun : (fun t : ℝ => MvPolynomial.eval (Fin.cons 0 u + t • Pi.single 0 1) (linPull (M * S01) F)) =
            (fun t : ℝ => MvPolynomial.eval (![u 0, 0, u 1, u 2] + t • Pi.single 1 1) F') := funext fun t => by
          rw [← linPull_comp, eval_linPull]
          exact congrArg (fun v => MvPolynomial.eval v F') (by
            rw [hS01_mv]; ext i; fin_cases i <;> simp; all_goals rfl)
        rw [hfun] at h1; exact h1.unique h2
      rw [hpd_swap]
      have hpdF : MvPolynomial.pderiv 1 F' =
          MvPolynomial.C (2 * c₀) * Q * MvPolynomial.pderiv 1 Q +
          MvPolynomial.X 0 * R + MvPolynomial.X 0 * MvPolynomial.X 1 * MvPolynomial.pderiv 1 R := by
        rw [hF'_decomp, map_add (MvPolynomial.pderiv 1), MvPolynomial.pderiv_mul, MvPolynomial.pderiv_C, zero_mul,
          zero_add, show Q ^ 2 = Q * Q from sq Q, MvPolynomial.pderiv_mul, MvPolynomial.pderiv_mul,
          MvPolynomial.pderiv_mul, MvPolynomial.pderiv_X_self, MvPolynomial.pderiv_X_of_ne (by decide : (0 : Fin 4) ≠ 1)]
        simp only [map_mul, map_ofNat]; ring
      have hQ_u : MvPolynomial.eval ![u 0, 0, u 1, u 2] Q = s * MvPolynomial.eval u Q₁_3 := by
        have h1 := congrArg (MvPolynomial.eval ![u 0, 0, u 1, u 2]) hres1_Q
        rw [hres1_ev] at h1; dsimp only [Q₁, Q₁'] at h1
        rw [map_mul, MvPolynomial.eval_C, hemb1_ev] at h1
        have hv1 : (![u 0, (0 : ℝ), u 1, u 2] : Space) = ![u 0, 0, u 1, u 2] := rfl
        have hv2 : (![u 0, u 1, u 2] : Space3) = u := by ext i; fin_cases i <;> rfl
        simpa [hv2] using h1
      rw [hpdF]; simp [hQ_u, Q_pd1_3, R1_3, hproj1_ev]; ring
    have hQ1_dvd_XR : Q₁_3 ∣ MvPolynomial.X 0 * R1_3 := by
      obtain ⟨W, hW⟩ := hQ₁_dvd_H1
      refine ⟨W - MvPolynomial.C (2 * c₀ * s) * Q_pd1_3, ?_⟩
      linear_combination hH1_eq.symm.trans hW
    have hQ1_dvd_R1 : Q₁_3 ∣ R1_3 := by
      rcases hQ₁_irr3.prime.dvd_or_dvd hQ1_dvd_XR with hX | hR1
      · exfalso
        obtain ⟨K, hK⟩ := hX
        have hK_hom := isHomogeneous_of_mul_m (hK ▸ MvPolynomial.isHomogeneous_X ℝ 0) (hK ▸ MvPolynomial.X_ne_zero 0)
        have hQd : Q₁_3.totalDegree = 2 := hQ₁_hom3.totalDegree hQ₁_irr3.ne_zero
        omega
      · exact hR1
    obtain ⟨K, hK⟩ := hQ1_dvd_R1
    by_cases hR1_z : R1_3 = 0
    · refine ⟨0, ?_⟩; rw [← hR1_emb, hR1_z, map_zero, map_zero, zero_mul]
    · have hKm := isHomogeneous_of_mul_m (hK ▸ hR1_hom) (hK ▸ hR1_z)
      have hQd : Q₁_3.totalDegree = 2 := hQ₁_hom3.totalDegree hQ₁_irr3.ne_zero
      have hK_hom0 : K.IsHomogeneous 0 := (show K.totalDegree = 0 by omega) ▸ hKm.2.1
      let α : ℝ := K.coeff 0
      refine ⟨α / s, ?_⟩
      have hK_C : K = MvPolynomial.C α := hom0_eq_C_m hK_hom0
      rw [← hR1_emb, hK, hK_C, map_mul, hemb1_C]
      dsimp only [Q₁, Q₁']
      rw [mul_comm, ← mul_assoc, ← map_mul, div_mul_cancel₀ _ hs_ne]
  obtain ⟨α₀, hR0_eq⟩ := hres0_R
  obtain ⟨α₁, hR1_eq⟩ := hres1_R
  have hα_eq : α₀ = α₁ := by
    have h := hcomm_res R
    rw [hR0_eq, hR1_eq, map_mul, map_mul, hres1_C, hres0_C, ← hQ01_eq] at h
    have h0 : MvPolynomial.C (α₀ - α₁) * res1 Q₀ = 0 := by rw [map_sub]; linear_combination h
    have hC0 : MvPolynomial.C (α₀ - α₁) = (0 : MvPolynomial (Fin 4) ℝ) :=
      (mul_eq_zero.mp h0).resolve_right hres1_Q₀_ne
    exact sub_eq_zero.mp (MvPolynomial.C_eq_zero.mp hC0)
  -- Hence `X₀ X₁ ∣ (R - C α₀ * Q)`, so `R = C α₀ * Q + C γ * X₀ X₁`
  have hX01_R : MvPolynomial.X 0 * MvPolynomial.X 1 ∣ R - MvPolynomial.C α₀ * Q :=
    hX01_dvd
      (by simp only [map_sub, map_mul, hres0_C, hR0_eq, hres0_Q]; ring)
      (by simp only [map_sub, map_mul, hres1_C, hR1_eq, hres1_Q, hα_eq]; ring)
  obtain ⟨K, hK⟩ := hX01_R
  obtain ⟨γ, hR_final⟩ : ∃ γ : ℝ, R = MvPolynomial.C α₀ * Q + MvPolynomial.C γ * (MvPolynomial.X 0 * MvPolynomial.X 1) := by
    by_cases hK0 : K = 0
    · refine ⟨0, ?_⟩; rw [hK0, mul_zero] at hK; simp [sub_eq_zero.mp hK]
    · have hX01_hom : (MvPolynomial.X (0 : Fin 4) * MvPolynomial.X (1 : Fin 4) : MvPolynomial (Fin 4) ℝ).IsHomogeneous 2 :=
        (MvPolynomial.isHomogeneous_X ℝ 0).mul (MvPolynomial.isHomogeneous_X ℝ 1)
      have hX01_ne : (MvPolynomial.X (0 : Fin 4) * MvPolynomial.X (1 : Fin 4) : MvPolynomial (Fin 4) ℝ) ≠ 0 :=
        mul_ne_zero (MvPolynomial.X_ne_zero 0) (MvPolynomial.X_ne_zero 1)
      have hdiff_hom : (R - MvPolynomial.C α₀ * Q).IsHomogeneous 2 :=
        hR_hom.sub (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) α₀).mul hQ_hom)
      have hKm := isHomogeneous_of_mul_m (hK ▸ hdiff_hom) (mul_ne_zero hX01_ne hK0)
      have hX01_deg : (MvPolynomial.X (0 : Fin 4) * MvPolynomial.X (1 : Fin 4) : MvPolynomial (Fin 4) ℝ).totalDegree = 2 :=
        hX01_hom.totalDegree hX01_ne
      have hK_hom0 : K.IsHomogeneous 0 := (show K.totalDegree = 0 by omega) ▸ hKm.2.1
      refine ⟨K.coeff 0, ?_⟩
      rw [hom0_eq_C_m hK_hom0] at hK; linear_combination hK
  -- Therefore `F' = C c₀ * Q² + C α₀ * Q * (X₀ X₁) + C γ * (X₀ X₁)²`, which factors over `ℂ`!
  have hF'_quad : F' = MvPolynomial.C c₀ * Q ^ 2 +
      MvPolynomial.C α₀ * Q * (MvPolynomial.X 0 * MvPolynomial.X 1) +
      MvPolynomial.C γ * (MvPolynomial.X 0 * MvPolynomial.X 1) ^ 2 := by
    rw [hF'_decomp, hR_final]; ring
  let disc : ℂ := (α₀ : ℂ) ^ 2 - 4 * (c₀ : ℂ) * (γ : ℂ)
  obtain ⟨δ, hδ⟩ := IsAlgClosed.exists_pow_nat_eq disc (by decide : 0 < 2)
  have hc0C : (c₀ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hc₀_pos.ne'
  let r₁ : ℂ := (-(α₀ : ℂ) + δ) / (2 * (c₀ : ℂ))
  let r₂ : ℂ := (-(α₀ : ℂ) - δ) / (2 * (c₀ : ℂ))
  have hr_sum : -(c₀ : ℂ) * (r₁ + r₂) = (α₀ : ℂ) := by dsimp [r₁, r₂]; field_simp [hc0C]; ring
  have hr_mul : (c₀ : ℂ) * (r₁ * r₂) = (γ : ℂ) := by
    dsimp [r₁, r₂]; field_simp [hc0C]; linear_combination -(hδ)
  let QC : MvPolynomial (Fin 4) ℂ := Q.map Complex.ofRealHom
  let X01C : MvPolynomial (Fin 4) ℂ := MvPolynomial.X 0 * MvPolynomial.X 1
  let F1 : MvPolynomial (Fin 4) ℂ := MvPolynomial.C (c₀ : ℂ) * (QC - MvPolynomial.C r₁ * X01C)
  let F2 : MvPolynomial (Fin 4) ℂ := QC - MvPolynomial.C r₂ * X01C
  have hfacC : F'.map Complex.ofRealHom = F1 * F2 := by
    rw [hF'_quad]
    simp only [map_add, map_mul, map_pow, MvPolynomial.map_C, MvPolynomial.map_X]
    change MvPolynomial.C (c₀ : ℂ) * QC ^ 2 + MvPolynomial.C (α₀ : ℂ) * QC * X01C +
      MvPolynomial.C (γ : ℂ) * X01C ^ 2 = F1 * F2
    rw [← hr_sum, ← hr_mul]
    simp only [F1, F2, map_neg, map_mul, map_add]; ring
  have hQC_hom : QC.IsHomogeneous 2 := by
    intro d hd
    have hc : QC.coeff d = ((Q.coeff d : ℝ) : ℂ) := MvPolynomial.coeff_map Complex.ofRealHom Q d
    exact hQ_hom (fun h0 => hd (by rw [hc, h0, Complex.ofReal_zero]))
  have hX01C_hom : X01C.IsHomogeneous 2 :=
    (MvPolynomial.isHomogeneous_X ℂ 0).mul (MvPolynomial.isHomogeneous_X ℂ 1)
  have hF1_hom : F1.IsHomogeneous 2 := by
    simpa using (MvPolynomial.isHomogeneous_C (Fin 4) (c₀ : ℂ)).mul
      (hQC_hom.sub (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) r₁).mul hX01C_hom))
  have hF2_hom : F2.IsHomogeneous 2 :=
    hQC_hom.sub (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) r₂).mul hX01C_hom)
  rcases hF'_irrC.isUnit_or_isUnit hfacC with hu | hu
  · exact not_isUnit_of_hom_pos hF1_hom (by decide) hu
  · exact not_isUnit_of_hom_pos hF2_hom (by decide) hu

/-! ### Section 5: Non-Coplanar Infinite Singular Set ⇒ Quadric Cones ⇒ Double Twisted Cubic -/

private theorem exists_invertible_matrix4_with_first_col (v : Space) (hv : v ≠ 0) :
    ∃ M : Matrix (Fin 4) (Fin 4) ℝ, M.det ≠ 0 ∧ (fun i => M i 0) = v := by
  obtain ⟨k, hk⟩ : ∃ k : Fin 4, v k ≠ 0 := by by_contra! h; exact hv (funext h)
  let cols : Fin 4 → Space := fun j =>
    match j with
    | 0 => v
    | 1 => Pi.single (k.succAbove 0) 1
    | 2 => Pi.single (k.succAbove 1) 1
    | 3 => Pi.single (k.succAbove 2) 1
  refine ⟨Matrix.of fun i j => cols j i, ?_, rfl⟩
  fin_cases k <;>
    (rw [Matrix.det_succ_row_zero]
     simp [cols, Fin.succAbove, Fin.sum_univ_four, Matrix.det_fin_three,
       Matrix.submatrix_apply]
     simpa using hk)

/-- If `S ⊆ ℝ⁴` has finite ray intersection with every hyperplane `ker h`, then any subset of `S`
whose projection `(z₁, z₂, z₃)` has a finite ray cover in `ℝ³` itself has a finite ray cover. -/
private theorem lift_finite_ray_cover_of_noncoplanar
    {S : Set Space}
    (hnoncopl : ∀ h : Space →ₗ[ℝ] ℝ, h ≠ 0 → HasFiniteRayCoverM (S ∩ {z : Space | h z = 0}))
    {T : Set Space3} (hT : HasFiniteRayCoverM T) :
    HasFiniteRayCoverM {z : Space | z ∈ S ∧ (fun j : Fin 3 => z j.succ) ∈ T} := by
  classical
  obtain ⟨F3, hF3⟩ := hT
  let ortho (q : Space3) : Space3 :=
    if q 0 ≠ 0 ∨ q 1 ≠ 0 then ![q 1, -q 0, 0] else ![1, 0, 0]
  have hortho_ne (q : Space3) : ortho q ≠ 0 := by
    dsimp only [ortho]; split_ifs with h
    · intro h0; rcases h with h0' | h1'
      · have := congrFun h0 1; simp at this; exact h0' this
      · have := congrFun h0 0; simp at this; exact h1' this
    · intro h0; exact one_ne_zero (congrFun h0 0)
  have hortho_dot (q : Space3) : ortho q ⬝ᵥ q = 0 := by
    dsimp only [ortho]; split_ifs with h
    · simp [dotProduct, Fin.sum_univ_three]; ring
    · push Not at h; simp [dotProduct, Fin.sum_univ_three, h.1]
  let hOf (q : Space3) : Space →ₗ[ℝ] ℝ :=
    { toFun := fun z => ortho q 0 * z 1 + ortho q 1 * z 2 + ortho q 2 * z 3
      map_add' := fun x y => by simp only [Pi.add_apply]; ring
      map_smul' := fun r x => by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring }
  have hhOf_ne (q : Space3) : hOf q ≠ 0 := fun h0 => hortho_ne q <| by
    have hv := congrArg (fun f : Space →ₗ[ℝ] ℝ => f ![0, ortho q 0, ortho q 1, ortho q 2]) h0
    simp only [hOf, LinearMap.coe_mk, AddHom.coe_mk, LinearMap.zero_apply, Matrix.cons_val_one,
      Matrix.cons_val] at hv
    have hsq : (ortho q 0) ^ 2 + (ortho q 1) ^ 2 + (ortho q 2) ^ 2 = 0 := by linarith
    ext i
    match i with
    | ⟨0, _⟩ => change ortho q 0 = 0; nlinarith [sq_nonneg (ortho q 0), sq_nonneg (ortho q 1), sq_nonneg (ortho q 2)]
    | ⟨1, _⟩ => change ortho q 1 = 0; nlinarith [sq_nonneg (ortho q 0), sq_nonneg (ortho q 1), sq_nonneg (ortho q 2)]
    | ⟨2, _⟩ => change ortho q 2 = 0; nlinarith [sq_nonneg (ortho q 0), sq_nonneg (ortho q 1), sq_nonneg (ortho q 2)]
  have he0_cov : HasFiniteRayCoverM {z : Space | z ∈ S ∧ (fun j : Fin 3 => z j.succ) = 0} :=
    ⟨{![1, 0, 0, 0]}, fun z ⟨_, hz⟩ _ => ⟨![1, 0, 0, 0], Finset.mem_singleton_self _, z 0, by
      ext i; refine Fin.cases (by simp) (fun j => ?_) i
      have hj : z j.succ = 0 := congrFun hz j
      rw [hj]; fin_cases j <;> simp⟩⟩
  have hbi : HasFiniteRayCoverM (⋃ q ∈ F3, (S ∩ {z : Space | hOf q z = 0})) :=
    hasFiniteRayCoverM_biUnion F3 _ fun q _ => hnoncopl (hOf q) (hhOf_ne q)
  refine hasFiniteRayCoverM_mono ?_ (hasFiniteRayCoverM_union he0_cov hbi)
  intro z ⟨hzS, hzT⟩
  by_cases hp0 : (fun j : Fin 3 => z j.succ) = 0
  · exact Or.inl ⟨hzS, hp0⟩
  · right
    obtain ⟨q, hqF, c, hqc⟩ := hF3 (fun j => z j.succ) hzT hp0
    refine Set.mem_biUnion hqF ⟨hzS, ?_⟩
    change ortho q 0 * z 1 + ortho q 1 * z 2 + ortho q 2 * z 3 = 0
    have h1 : z 1 = c * q 0 := congrFun hqc 0
    have h2 : z 2 = c * q 1 := congrFun hqc 1
    have h3 : z 3 = c * q 2 := congrFun hqc 2
    have hdot := hortho_dot q; simp only [dotProduct, Fin.sum_univ_three] at hdot
    rw [h1, h2, h3]; linear_combination c * hdot

/-- **Quadric cone from any singular vertex `p` (R62 §7.1):**
For an irreducible `ℂ`-irreducible non-conical homogeneous quartic `F` with a non-coplanar
infinite singular set `Sig` and any nonzero singular point `p`, projection from `p` yields an
irreducible homogeneous degree-2 ternary polynomial `Q` (a quadric cone with vertex `p`)
containing all of `Sig` up to finitely many rays. -/
private theorem quadric_cone_of_singular_vertex
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4)
    (hF_irr : Irreducible F) (hF_irrC : Irreducible (F.map Complex.ofRealHom))
    (hF_notcone : ∀ v : Space, v ≠ 0 →
      ∃ (x : Space) (s : ℝ), MvPolynomial.eval (x + s • v) F ≠ MvPolynomial.eval x F)
    (Sig : Set Space)
    (hSig_sing : ∀ x ∈ Sig, MvPolynomial.eval x F = 0 ∧
      fderiv ℝ (fun y => MvPolynomial.eval y F) x = 0)
    (hSig_inf : ¬ HasFiniteRayCoverM Sig)
    (hSig_noncopl : ∀ h : Space →ₗ[ℝ] ℝ, h ≠ 0 → HasFiniteRayCoverM (Sig ∩ {x : Space | h x = 0}))
    (p : Space) (hp_ne : p ≠ 0)
    (hp_sing : MvPolynomial.eval p F = 0 ∧ fderiv ℝ (fun y => MvPolynomial.eval y F) p = 0) :
    ∃ (M : Matrix (Fin 4) (Fin 4) ℝ) (Q : MvPolynomial (Fin 3) ℝ),
      M.det ≠ 0 ∧ (fun i => M i 0) = p ∧ Q.IsHomogeneous 2 ∧ Irreducible Q ∧
      ¬ HasFiniteRayCoverM {u : Space3 | MvPolynomial.eval u Q = 0} ∧
      HasFiniteRayCoverM {x : Space | x ∈ Sig ∧
        MvPolynomial.eval (fun j : Fin 3 => (M⁻¹ *ᵥ x) j.succ) Q ≠ 0} := by
  classical
  obtain ⟨M, hM_det, hM_col0⟩ := exists_invertible_matrix4_with_first_col p hp_ne
  let F' : MvPolynomial (Fin 4) ℝ := linPull M F
  have hF'_hom : F'.IsHomogeneous 4 := linPull_isHomogeneous M hF_hom
  have hF'_irr : Irreducible F' := irreducible_linPull hM_det hF_irr
  have hF'_irrC : Irreducible (F'.map Complex.ofRealHom) := by
    rw [map_linPull_ofReal]
    have hMC : (M.map Complex.ofRealHom).det ≠ 0 := by
      have hm : (M.map Complex.ofRealHom).det = (M.det : ℂ) :=
        (RingHom.map_det Complex.ofRealHom M).symm
      rw [hm]; exact Complex.ofReal_ne_zero.mpr hM_det
    exact irreducible_linPull hMC hF_irrC
  have hMe0 : M *ᵥ (![1, 0, 0, 0] : Space) = p := by
    ext i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four, ← hM_col0]
  have he0_zero : MvPolynomial.eval ![1, 0, 0, 0] F' = 0 := by
    rw [eval_linPull, hMe0]; exact hp_sing.1
  have he0_fd : fderiv ℝ (fun y => MvPolynomial.eval y F') ![1, 0, 0, 0] = 0 :=
    (fderiv_eval_linPull_eq_zero_iff hM_det F _).mpr (hMe0.symm ▸ hp_sing.2)
  -- Express `F'` as `A * X₀² + B * X₀ + C` via `finSuccEquiv`
  let P : Polynomial (MvPolynomial (Fin 3) ℝ) := MvPolynomial.finSuccEquiv ℝ 3 F'
  let A : MvPolynomial (Fin 3) ℝ := P.coeff 2
  let B : MvPolynomial (Fin 3) ℝ := P.coeff 1
  let C : MvPolynomial (Fin 3) ℝ := P.coeff 0
  have hP_deg_le : ∀ u : Space3, (P.map (MvPolynomial.eval u)).natDegree ≤ 4 := fun u =>
    (finSucc_map_deg_and_top_coeff F' hF'_hom u).1
  have hP_c4 : P.coeff 4 = 0 := by
    apply mvPoly_eq_zero_of_box_e _ 0 1 one_pos; intro u _
    have h := (finSucc_map_deg_and_top_coeff F' hF'_hom u).2
    rw [Polynomial.coeff_map] at h
    rw [h, show Pi.single (0 : Fin 4) (1 : ℝ) = ![1, 0, 0, 0] by ext i; fin_cases i <;> simp, he0_zero]
  have hP_c3 : P.coeff 3 = 0 := by
    apply mvPoly_eq_zero_of_box_e _ 0 1 one_pos; intro u _
    let q : Polynomial ℝ := P.map (MvPolynomial.eval u)
    have hq_exp (t : ℝ) : q.eval t = MvPolynomial.eval u (P.coeff 3) * t ^ 3 +
        MvPolynomial.eval u A * t ^ 2 + MvPolynomial.eval u B * t + MvPolynomial.eval u C := by
      have hlt : q.natDegree < 5 := Nat.lt_succ_of_le (hP_deg_le u)
      rw [Polynomial.eval_eq_sum_range' hlt]
      simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add, q,
        Polynomial.coeff_map, hP_c4, map_zero, zero_mul, add_zero, A, B, C]
      ring
    have hg_eq (s : ℝ) : MvPolynomial.eval (![1, 0, 0, 0] + s • Fin.cons 0 u) F' =
        MvPolynomial.eval u (P.coeff 3) * s + MvPolynomial.eval u A * s ^ 2 +
        MvPolynomial.eval u B * s ^ 3 + MvPolynomial.eval u C * s ^ 4 := by
      by_cases hs : s = 0
      · subst hs; simpa using he0_zero
      · have hvec : (![1, 0, 0, 0] : Space) + s • Fin.cons 0 u = s • Fin.cons s⁻¹ u := by
          ext i; refine Fin.cases (by simp [mul_inv_cancel₀ hs]) (fun j => ?_) i
          simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.cons_succ]
          have h0 : (![1, 0, 0, 0] : Space) j.succ = 0 := by fin_cases j <;> rfl
          rw [h0, zero_add]
        rw [hvec, hF'_hom.eval_smul, ← mvPoly_eval_finSucc_e, show (P.map (MvPolynomial.eval u)).eval s⁻¹ = q.eval s⁻¹ from rfl, hq_exp]
        field_simp [hs]
    have hd1 : HasDerivAt (fun s : ℝ => MvPolynomial.eval (![1, 0, 0, 0] + s • Fin.cons 0 u) F')
        (MvPolynomial.eval u (P.coeff 3)) 0 := by
      rw [show (fun s : ℝ => MvPolynomial.eval (![1, 0, 0, 0] + s • Fin.cons 0 u) F') =
          fun s => MvPolynomial.eval u (P.coeff 3) * s + MvPolynomial.eval u A * s ^ 2 +
            MvPolynomial.eval u B * s ^ 3 + MvPolynomial.eval u C * s ^ 4 from funext hg_eq]
      have h1 := ((hasDerivAt_id (0 : ℝ)).const_mul (MvPolynomial.eval u (P.coeff 3))).add
        ((hasDerivAt_pow 2 (0 : ℝ)).const_mul (MvPolynomial.eval u A))
      have h2 := h1.add ((hasDerivAt_pow 3 (0 : ℝ)).const_mul (MvPolynomial.eval u B))
      have h3 := h2.add ((hasDerivAt_pow 4 (0 : ℝ)).const_mul (MvPolynomial.eval u C))
      have h3' : HasDerivAt (fun s : ℝ => MvPolynomial.eval u (P.coeff 3) * s +
          MvPolynomial.eval u A * s ^ 2 + MvPolynomial.eval u B * s ^ 3 + MvPolynomial.eval u C * s ^ 4)
          (MvPolynomial.eval u (P.coeff 3) * 1 + MvPolynomial.eval u A * (↑(2 : ℕ) * (0 : ℝ) ^ (2 - 1)) +
            MvPolynomial.eval u B * (↑(3 : ℕ) * (0 : ℝ) ^ (3 - 1)) +
            MvPolynomial.eval u C * (↑(4 : ℕ) * (0 : ℝ) ^ (4 - 1))) 0 := h3
      simpa using h3'
    have hd2 : HasDerivAt (fun s : ℝ => MvPolynomial.eval (![1, 0, 0, 0] + s • Fin.cons 0 u) F') 0 0 := by
      have hline : HasDerivAt (fun s : ℝ => (![1, 0, 0, 0] : Space) + s • Fin.cons 0 u) (Fin.cons 0 u) 0 := by
        simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (Fin.cons (0 : ℝ) u)).const_add ![1, 0, 0, 0]
      have hf : HasFDerivAt (fun y : Space => MvPolynomial.eval y F')
          (fderiv ℝ (fun y => MvPolynomial.eval y F') ![1, 0, 0, 0])
          (![1, 0, 0, 0] + (0 : ℝ) • Fin.cons 0 u) := by
        simpa using (hasFDerivAt_eval_mvPoly_m F' ![1, 0, 0, 0]).differentiableAt.hasFDerivAt
      have hcomp := hf.comp_hasDerivAt 0 hline
      simpa [Function.comp_def, he0_fd] using hcomp
    exact hd1.unique hd2
  have hF'_ev (t : ℝ) (u : Space3) :
      MvPolynomial.eval (Fin.cons t u) F' =
        MvPolynomial.eval u A * t ^ 2 + MvPolynomial.eval u B * t + MvPolynomial.eval u C := by
    rw [← mvPoly_eval_finSucc_e]
    let q : Polynomial ℝ := P.map (MvPolynomial.eval u)
    have hlt : q.natDegree < 5 := Nat.lt_succ_of_le (hP_deg_le u)
    change q.eval t = _
    rw [Polynomial.eval_eq_sum_range' hlt]
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add, q,
      Polynomial.coeff_map, hP_c4, hP_c3, map_zero, zero_mul, A, B, C]
    ring
  have hF'_pd0 (t : ℝ) (u : Space3) :
      MvPolynomial.eval (Fin.cons t u) (MvPolynomial.pderiv 0 F') =
        2 * MvPolynomial.eval u A * t + MvPolynomial.eval u B := by
    have h1 := hasDerivAt_eval_mvPoly_coord F' (Fin.cons t u) 0
    have hfun : (fun s : ℝ => MvPolynomial.eval (Fin.cons t u + s • Pi.single 0 1) F') =
        fun s : ℝ => MvPolynomial.eval u A * (t + s) ^ 2 + MvPolynomial.eval u B * (t + s) + MvPolynomial.eval u C :=
      funext fun s => by
        rw [show Fin.cons t u + s • Pi.single 0 (1 : ℝ) = Fin.cons (t + s) u by
          ext i; refine Fin.cases (by simp) (fun j => by simp) i, hF'_ev]
    rw [hfun] at h1
    have hts : HasDerivAt (fun s : ℝ => t + s) 1 0 := by simpa using (hasDerivAt_id (0 : ℝ)).const_add t
    have h2 : HasDerivAt (fun s : ℝ => MvPolynomial.eval u A * (t + s) ^ 2 +
        MvPolynomial.eval u B * (t + s) + MvPolynomial.eval u C)
        (2 * MvPolynomial.eval u A * t + MvPolynomial.eval u B) 0 := by
      have ha := ((hts.pow 2).const_mul (MvPolynomial.eval u A)).add (hts.const_mul (MvPolynomial.eval u B))
      simpa [mul_comm, mul_left_comm, mul_assoc] using ha.add_const (MvPolynomial.eval u C)
    exact h1.unique h2
  have hF'_pds (t : ℝ) (u : Space3) (j : Fin 3) :
      MvPolynomial.eval (Fin.cons t u) (MvPolynomial.pderiv j.succ F') =
        MvPolynomial.eval u (MvPolynomial.pderiv j A) * t ^ 2 +
        MvPolynomial.eval u (MvPolynomial.pderiv j B) * t +
        MvPolynomial.eval u (MvPolynomial.pderiv j C) := by
    have h1 := hasDerivAt_eval_mvPoly_coord F' (Fin.cons t u) j.succ
    have hfun : (fun s : ℝ => MvPolynomial.eval (Fin.cons t u + s • Pi.single j.succ 1) F') =
        fun s : ℝ => MvPolynomial.eval (u + s • Pi.single j 1) A * t ^ 2 +
          MvPolynomial.eval (u + s • Pi.single j 1) B * t +
          MvPolynomial.eval (u + s • Pi.single j 1) C := funext fun s => by
      rw [show Fin.cons t u + s • Pi.single j.succ (1 : ℝ) = Fin.cons t ((u + s • Pi.single j (1 : ℝ)) : Space3) by
        ext i; refine Fin.cases (by simp) (fun k => by simp [Pi.single_apply]) i, hF'_ev]
    rw [hfun] at h1
    have h2 := (((hasDerivAt_eval_mvPoly_coord A u j).mul_const (t ^ 2)).add
      ((hasDerivAt_eval_mvPoly_coord B u j).mul_const t)).add (hasDerivAt_eval_mvPoly_coord C u j)
    exact h1.unique h2
  -- Homogeneity of `A, B, C` via `isHomogeneous_of_eval_smul`
  have hC_hom : C.IsHomogeneous 4 := isHomogeneous_of_eval_smul fun s u => by
    have h1 := hF'_ev 0 (s • u); have h2 := hF'_ev 0 u
    rw [show Fin.cons (0 : ℝ) (s • u) = s • Fin.cons 0 u by
      ext i; refine Fin.cases (by simp) (fun _ => rfl) i, hF'_hom.eval_smul] at h1
    simp only [sq, mul_zero, zero_add] at h1 h2
    rw [h2] at h1; exact h1.symm
  have hB_hom : B.IsHomogeneous 3 := isHomogeneous_of_eval_smul fun s u => by
    have h1 := hF'_pd0 0 (s • u); have h2 := hF'_pd0 0 u
    rw [show Fin.cons (0 : ℝ) (s • u) = s • Fin.cons 0 u by
      ext i; refine Fin.cases (by simp) (fun _ => rfl) i, (isHomogeneous_pderiv_m hF'_hom 0).eval_smul] at h1
    simp only [mul_zero, zero_add] at h1 h2
    rw [h2] at h1; exact h1.symm
  have hA_hom : A.IsHomogeneous 2 := isHomogeneous_of_eval_smul fun s u => by
    have h1 := hF'_ev s (s • u); have h2 := hF'_ev 1 u
    rw [show Fin.cons s (s • u) = s • Fin.cons 1 u by
      ext i; refine Fin.cases (by simp) (fun _ => rfl) i, hF'_hom.eval_smul, h2] at h1
    rw [hB_hom.eval_smul, hC_hom.eval_smul] at h1
    by_cases hs : s = 0
    · subst hs; have h0 := hF'_ev 1 0
      rw [show Fin.cons (1 : ℝ) (0 : Space3) = ![1, 0, 0, 0] by ext i; fin_cases i <;> rfl, he0_zero] at h0
      have hB0 : MvPolynomial.eval (0 : Space3) B = 0 := by simpa using hB_hom.eval_smul 0 0
      have hC0 : MvPolynomial.eval (0 : Space3) C = 0 := by simpa using hC_hom.eval_smul 0 0
      rw [hB0, hC0] at h0; simp at h0 ⊢; exact h0.symm
    · have h0 : s ^ 2 * (MvPolynomial.eval (s • u) A - s ^ 2 * MvPolynomial.eval u A) = 0 := by
        linear_combination -h1
      exact sub_eq_zero.mp ((mul_eq_zero.mp h0).resolve_left (pow_ne_zero 2 hs))
  -- Lift `MvPolynomial (Fin 3) ℝ` into `MvPolynomial (Fin 4) ℝ` via `emb3`
  let emb3 : MvPolynomial (Fin 3) ℝ →ₐ[ℝ] MvPolynomial (Fin 4) ℝ :=
    MvPolynomial.aeval ![MvPolynomial.X 1, MvPolynomial.X 2, MvPolynomial.X 3]
  have hemb3_ev (Q : MvPolynomial (Fin 3) ℝ) (z : Space) :
      MvPolynomial.eval z (emb3 Q) = MvPolynomial.eval (fun j : Fin 3 => z j.succ) Q := by
    induction Q using MvPolynomial.induction_on with
    | C r => simp [emb3]
    | add f g hf hg => rw [map_add, map_add, map_add, hf, hg]
    | mul_X f i hf => rw [map_mul, map_mul, map_mul, hf]; congr 1; fin_cases i <;> simp [emb3]
  have hemb3_hom {Q : MvPolynomial (Fin 3) ℝ} {n : ℕ} (hQ : Q.IsHomogeneous n) :
      (emb3 Q).IsHomogeneous n := isHomogeneous_of_eval_smul fun t z => by
    rw [hemb3_ev, hemb3_ev, show (fun j : Fin 3 => (t • z) j.succ) = t • (fun j : Fin 3 => z j.succ) from rfl,
      hQ.eval_smul]
  have hF'_poly : F' = emb3 A * MvPolynomial.X 0 ^ 2 + emb3 B * MvPolynomial.X 0 + emb3 C :=
    sub_eq_zero.mp (mvPoly_eq_zero_of_box_e _ 0 1 one_pos fun z _ => by
      have hz : z = Fin.cons (z 0) (fun j : Fin 3 => z j.succ) := by
        ext i; refine Fin.cases rfl (fun _ => rfl) i
      rw [map_sub]; conv_lhs => rw [hz]
      rw [hF'_ev]; simp [hemb3_ev])
  -- No irreducible `R ∈ ℝ[X₀, X₁, X₂]` divides all three of `A, B, C`
  have hno_common_ABC : ∀ R : MvPolynomial (Fin 3) ℝ, Irreducible R →
      R.IsHomogeneous R.totalDegree → 1 ≤ R.totalDegree → ¬ (R ∣ A ∧ R ∣ B ∧ R ∣ C) := by
    intro R hR_irr hR_hom hR_deg ⟨⟨Ka, hKa⟩, ⟨Kb, hKb⟩, ⟨Kc, hKc⟩⟩
    have hfac : F' = emb3 R * (emb3 Ka * MvPolynomial.X 0 ^ 2 + emb3 Kb * MvPolynomial.X 0 + emb3 Kc) := by
      rw [hF'_poly, hKa, hKb, hKc]; simp only [map_mul]; ring
    have hR_nu : ¬ IsUnit (emb3 R) := not_isUnit_of_hom_pos (hemb3_hom hR_hom) hR_deg
    have hfac_hom := isHomogeneous_of_mul_m (hfac ▸ hF'_hom) (hfac ▸ hF'_irr.ne_zero)
    have hemb_deg : (emb3 R).totalDegree = R.totalDegree := by
      have hne : emb3 R ≠ 0 := fun h0 => hR_irr.ne_zero (mvPoly_eq_zero_of_box_e R 0 1 one_pos fun u _ => by
        have := congrArg (MvPolynomial.eval (Fin.cons 0 u)) h0; rw [hemb3_ev, map_zero] at this; exact this)
      exact (hemb3_hom hR_hom).totalDegree hne
    have hR_le : R.totalDegree ≤ 2 := by
      by_cases hA0 : A = 0
      · by_cases hB0 : B = 0
        · exfalso; obtain ⟨x, s, hxs⟩ := hF_notcone p hp_ne; apply hxs
          have hF'C : F' = emb3 C := by rw [hF'_poly, hA0, hB0, map_zero]; ring
          let z := M⁻¹ *ᵥ x
          have hMz : M *ᵥ z = x := by simp [z, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det)]
          have hMs : M *ᵥ (z + s • ![1, 0, 0, 0]) = x + s • p := by
            rw [Matrix.mulVec_add, Matrix.mulVec_smul, hMz, hMe0]
          rw [← hMs, ← hMz, ← eval_linPull M F, ← eval_linPull M F]
          change MvPolynomial.eval (z + s • ![1, 0, 0, 0]) F' = MvPolynomial.eval z F'
          rw [hF'C, hemb3_ev, hemb3_ev]
          exact congrArg (fun u => MvPolynomial.eval u C) (by ext j; fin_cases j <;> simp)
        · have hm := isHomogeneous_of_mul_m (hKb ▸ hB_hom) (hKb ▸ hB0)
          -- If `R.totalDegree = 3`, then `B = c R`, `C = R * L`, so `F' = R * (c X₀ + L)` (deg 1 cofactor!)
          by_cases h3 : R.totalDegree ≤ 2
          · exact h3
          · exfalso
            have hR3 : R.totalDegree = 3 := by omega
            have hK2 : (emb3 Ka * MvPolynomial.X 0 ^ 2 + emb3 Kb * MvPolynomial.X 0 + emb3 Kc).totalDegree = 1 := by omega
            rcases hF'_irr.isUnit_or_isUnit hfac with hu | hu
            · exact hR_nu hu
            · exact not_isUnit_of_hom_pos hfac_hom.2.1 (by omega) hu
      · have hm := isHomogeneous_of_mul_m (hKa ▸ hA_hom) (hKa ▸ hA0); omega
    rcases hF'_irr.isUnit_or_isUnit hfac with hu | hu
    · exact hR_nu hu
    · exact not_isUnit_of_hom_pos hfac_hom.2.1 (by omega) hu
  -- Move `Sig` to `Sig'` under `M⁻¹`
  let Sig' : Set Space := {z : Space | M *ᵥ z ∈ Sig}
  have hSig'_inf : ¬ HasFiniteRayCoverM Sig' := fun h => hSig_inf <| by
    have hEq : (fun z => M *ᵥ z) '' Sig' = Sig := by
      ext x; constructor
      · rintro ⟨z, hz, rfl⟩; exact hz
      · intro hx; exact ⟨M⁻¹ *ᵥ x, by simp [Sig', Matrix.mulVec_mulVec,
          Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det), hx], by
          simp [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det)]⟩
    rw [← hEq]; exact (hasFiniteRayCoverM_image_mulVec hM_det).mpr h
  have hSig'_noncopl : ∀ h : Space →ₗ[ℝ] ℝ, h ≠ 0 → HasFiniteRayCoverM (Sig' ∩ {z : Space | h z = 0}) := by
    intro h hh
    let h' : Space →ₗ[ℝ] ℝ := h.comp M⁻¹.mulVecLin
    have hh' : h' ≠ 0 := fun h0 => hh <| LinearMap.ext fun z => by
      have := congrArg (fun f : Space →ₗ[ℝ] ℝ => f (M *ᵥ z)) h0
      simpa [h', Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hM_det)] using this
    have hcov := hSig_noncopl h' hh'
    have hEq : (fun z => M *ᵥ z) '' (Sig' ∩ {z : Space | h z = 0}) = Sig ∩ {x : Space | h' x = 0} := by
      ext x; constructor
      · rintro ⟨z, ⟨hzS, hzh⟩, rfl⟩
        exact ⟨hzS, by simpa [h', Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hM_det)] using hzh⟩
      · rintro ⟨hxS, hxh⟩
        exact ⟨M⁻¹ *ᵥ x, ⟨by simp [Sig', Matrix.mulVec_mulVec,
            Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det), hxS], hxh⟩,
          by simp [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det)]⟩
    rw [← hEq] at hcov; exact (hasFiniteRayCoverM_image_mulVec hM_det).mp hcov
  have hSig'_sing (z : Space) (hz : z ∈ Sig') :
      MvPolynomial.eval z F' = 0 ∧ ∀ i : Fin 4, MvPolynomial.eval z (MvPolynomial.pderiv i F') = 0 := by
    have hs := hSig_sing (M *ᵥ z) hz
    exact ⟨by rw [eval_linPull]; exact hs.1,
      (fderiv_eval_eq_zero_iff_pderiv F' z).mp ((fderiv_eval_linPull_eq_zero_iff hM_det F z).mpr hs.2)⟩
  -- Prove `A ≠ 0`
  have hA_ne : A ≠ 0 := by
    intro hA0
    have hBC_van : ∀ z ∈ Sig',
        MvPolynomial.eval (fun j : Fin 3 => z j.succ) B = 0 ∧
        MvPolynomial.eval (fun j : Fin 3 => z j.succ) C = 0 := fun z hz => by
      have hz_cons : z = Fin.cons (z 0) (fun j : Fin 3 => z j.succ) := by
        ext i; refine Fin.cases rfl (fun _ => rfl) i
      have h0 := (hSig'_sing z hz).1; have hd0 := (hSig'_sing z hz).2 0
      rw [hz_cons, hF'_pd0, hA0, map_zero] at hd0; simp only [mul_zero, zero_mul, zero_add] at hd0
      rw [hz_cons, hF'_ev, hA0, map_zero] at h0; simp only [zero_mul, zero_add, hd0] at h0
      exact ⟨hd0, h0⟩
    by_cases hB0 : B = 0
    · obtain ⟨x, s, hxs⟩ := hF_notcone p hp_ne
      apply hxs
      have hF'C : F' = emb3 C := by rw [hF'_poly, hA0, hB0, map_zero]; ring
      let z := M⁻¹ *ᵥ x
      have hMz : M *ᵥ z = x := by simp [z, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det)]
      have hMs : M *ᵥ (z + s • ![1, 0, 0, 0]) = x + s • p := by
        rw [Matrix.mulVec_add, Matrix.mulVec_smul, hMz, hMe0]
      rw [← hMs, ← hMz, ← eval_linPull M F, ← eval_linPull M F]
      change MvPolynomial.eval (z + s • ![1, 0, 0, 0]) F' = MvPolynomial.eval z F'
      rw [hF'C, hemb3_ev, hemb3_ev]
      exact congrArg (fun u => MvPolynomial.eval u C) (by ext j; fin_cases j <;> simp)
    · by_cases hC0 : C = 0
      · have hfac : F' = MvPolynomial.X 0 * emb3 B := by rw [hF'_poly, hA0, hC0, map_zero]; ring
        have hB_nu : ¬ IsUnit (emb3 B) := not_isUnit_of_hom_pos (hemb3_hom hB_hom) (by decide)
        rcases hF'_irr.isUnit_or_isUnit hfac with hu | hu
        · exact not_isUnit_of_hom_pos (MvPolynomial.isHomogeneous_X ℝ 0) (by decide) hu
        · exact hB_nu hu
      · have hfinBC : HasFiniteRayCoverM {u : Space3 | MvPolynomial.eval u B = 0 ∧ MvPolynomial.eval u C = 0} :=
          finite_common_rays_of_coprime_mvPoly3 hB_hom hC_hom hB0 hC0 fun R hR hRB hRC => by
            obtain ⟨Kb, hKb⟩ := hRB
            have hRm := isHomogeneous_of_mul_m (hKb ▸ hB_hom) (hKb ▸ hB0)
            have hR_pos : 1 ≤ R.totalDegree := by
              by_contra h0; have hRd : R.totalDegree = 0 := by omega
              have hRC' : R = MvPolynomial.C (R.coeff 0) := hom0_eq_C_m (hRd ▸ hRm.1)
              have hc_ne : R.coeff 0 ≠ 0 := fun hc => hR.ne_zero (by rw [hRC', hc, map_zero])
              exact hR.not_isUnit (hRC' ▸ isUnit_iff_exists_inv.mpr ⟨MvPolynomial.C (R.coeff 0)⁻¹,
                by rw [← map_mul, mul_inv_cancel₀ hc_ne, map_one]⟩)
            exact hno_common_ABC R hR hRm.1 hR_pos ⟨hA0 ▸ dvd_zero R, ⟨Kb, hKb⟩, hRC⟩
        have hsub_BC : Sig' ⊆ {z : Space | z ∈ Sig' ∧
            (fun j : Fin 3 => z j.succ) ∈ {u : Space3 | MvPolynomial.eval u B = 0 ∧ MvPolynomial.eval u C = 0}} :=
          fun z hz => ⟨hz, hBC_van z hz⟩
        exact hSig'_inf (hasFiniteRayCoverM_mono hsub_BC
          (lift_finite_ray_cover_of_noncoplanar hSig'_noncopl hfinBC))
  -- `{z ∈ Sig' | A(π z) = 0}` has a finite ray cover
  have hA_zero_fin : HasFiniteRayCoverM {z : Space | z ∈ Sig' ∧ MvPolynomial.eval (fun j : Fin 3 => z j.succ) A = 0} := by
    have hT_fin : HasFiniteRayCoverM {u : Space3 | MvPolynomial.eval u A = 0 ∧
        MvPolynomial.eval u B = 0 ∧ MvPolynomial.eval u C = 0} := by
      let facA := UniqueFactorizationMonoid.factors A
      have hfac_irr : ∀ q ∈ facA, Irreducible q := fun q hq => UniqueFactorizationMonoid.irreducible_of_factor q hq
      obtain ⟨u, hu⟩ := UniqueFactorizationMonoid.factors_prod hA_ne
      have hq_cov : ∀ q ∈ facA.toFinset,
          HasFiniteRayCoverM {x : Space3 | MvPolynomial.eval x q = 0 ∧ MvPolynomial.eval x B = 0 ∧ MvPolynomial.eval x C = 0} := by
        intro q hq
        have hqm : q ∈ facA := Multiset.mem_toFinset.mp hq
        have hq_irr := hfac_irr q hqm
        have hq_dvd_A : q ∣ A := dvd_trans (Multiset.dvd_prod hqm) (hu.symm ▸ dvd_mul_right _ _)
        obtain ⟨Ka, hKa⟩ := hq_dvd_A
        have hqm_hom := isHomogeneous_of_mul_m (hKa ▸ hA_hom) (hKa ▸ hA_ne)
        have hq_pos : 1 ≤ q.totalDegree := by
          by_contra h0; have hqd : q.totalDegree = 0 := by omega
          have hqC := hom0_eq_C_m (hqd ▸ hqm_hom.1)
          have hc : q.coeff 0 ≠ 0 := fun hc => hq_irr.ne_zero (by rw [hqC, hc, map_zero])
          exact hq_irr.not_isUnit (hqC ▸ isUnit_iff_exists_inv.mpr ⟨MvPolynomial.C (q.coeff 0)⁻¹,
            by rw [← map_mul, mul_inv_cancel₀ hc, map_one]⟩)
        have hnot_both : ¬ (q ∣ B) ∨ ¬ (q ∣ C) := by
          by_contra h; push Not at h; exact hno_common_ABC q hq_irr hqm_hom.1 hq_pos ⟨⟨Ka, hKa⟩, h.1, h.2⟩
        rcases hnot_both with hqB | hqC
        · have hB0 : B ≠ 0 := fun h0 => hqB (h0 ▸ dvd_zero q)
          have hsubB : {x : Space3 | MvPolynomial.eval x q = 0 ∧ MvPolynomial.eval x B = 0 ∧ MvPolynomial.eval x C = 0} ⊆
              {x : Space3 | MvPolynomial.eval x q = 0 ∧ MvPolynomial.eval x B = 0} := fun _ h => ⟨h.1, h.2.1⟩
          exact hasFiniteRayCoverM_mono hsubB
            (finite_common_rays_of_coprime_mvPoly3 hqm_hom.1 hB_hom hq_irr.ne_zero hB0 fun R hR hRq hRB =>
              hqB ((hR.associated_of_dvd hq_irr hRq).dvd_iff_dvd_left.mp hRB))
        · have hC0 : C ≠ 0 := fun h0 => hqC (h0 ▸ dvd_zero q)
          have hsubC : {x : Space3 | MvPolynomial.eval x q = 0 ∧ MvPolynomial.eval x B = 0 ∧ MvPolynomial.eval x C = 0} ⊆
              {x : Space3 | MvPolynomial.eval x q = 0 ∧ MvPolynomial.eval x C = 0} := fun _ h => ⟨h.1, h.2.2⟩
          exact hasFiniteRayCoverM_mono hsubC
            (finite_common_rays_of_coprime_mvPoly3 hqm_hom.1 hC_hom hq_irr.ne_zero hC0 fun R hR hRq hRC =>
              hqC ((hR.associated_of_dvd hq_irr hRq).dvd_iff_dvd_left.mp hRC))
      refine hasFiniteRayCoverM_mono ?_ (hasFiniteRayCoverM_biUnion facA.toFinset _ hq_cov)
      intro x ⟨hxA, hxB, hxC⟩
      have hu_ev : MvPolynomial.eval x u.val ≠ 0 := fun h0 => by
        have h1 := congrArg (MvPolynomial.eval x) u.val_inv
        rw [map_mul, map_one, h0, zero_mul] at h1; exact zero_ne_one h1
      have hprod0 : MvPolynomial.eval x facA.prod = 0 := by
        have := congrArg (MvPolynomial.eval x) hu; rw [map_mul, hxA] at this
        exact (mul_eq_zero.mp this).resolve_right hu_ev
      have hmap0 : (facA.map (MvPolynomial.eval x)).prod = 0 := by rw [← map_multiset_prod]; exact hprod0
      obtain ⟨q, hqm, hqx⟩ := Multiset.mem_map.mp (Multiset.prod_eq_zero_iff.mp hmap0)
      exact Set.mem_biUnion (Multiset.mem_toFinset.mpr hqm) ⟨hqx, hxB, hxC⟩
    refine hasFiniteRayCoverM_mono ?_ (lift_finite_ray_cover_of_noncoplanar hSig'_noncopl hT_fin)
    intro z ⟨hzS, hzA⟩
    refine ⟨hzS, hzA, ?_, ?_⟩
    · have hz_cons : z = Fin.cons (z 0) (fun j : Fin 3 => z j.succ) := by ext i; refine Fin.cases rfl (fun _ => rfl) i
      have hd0 := (hSig'_sing z hzS).2 0
      rw [hz_cons, hF'_pd0, hzA] at hd0; linarith
    · have hz_cons : z = Fin.cons (z 0) (fun j : Fin 3 => z j.succ) := by ext i; refine Fin.cases rfl (fun _ => rfl) i
      have h0 := (hSig'_sing z hzS).1; have hd0 := (hSig'_sing z hzS).2 0
      rw [hz_cons, hF'_pd0, hzA] at hd0
      rw [hz_cons, hF'_ev, hzA] at h0
      have hB0 : MvPolynomial.eval (fun j : Fin 3 => z j.succ) B = 0 := by linarith
      rw [hB0] at h0; linarith
  -- Discriminant `Δ = B² - 4 A C` (homogeneous of degree 6)
  let Δ : MvPolynomial (Fin 3) ℝ := B ^ 2 - MvPolynomial.C 4 * A * C
  have hΔ_hom : Δ.IsHomogeneous 6 := by
    have h1 : (B ^ 2).IsHomogeneous 6 := by simpa using hB_hom.pow 2
    have h2 : (MvPolynomial.C 4 * A * C).IsHomogeneous 6 := by
      have ha : (MvPolynomial.C (4 : ℝ) * A).IsHomogeneous 2 := by
        simpa using (MvPolynomial.isHomogeneous_C (Fin 3) (4 : ℝ)).mul hA_hom
      simpa using ha.mul hC_hom
    exact h1.sub h2
  have hΔ_ne : Δ ≠ 0 := by
    intro hΔ0
    let L3 : MvPolynomial (Fin 4) ℝ := MvPolynomial.C 2 * emb3 A * MvPolynomial.X 0 + emb3 B
    have hsq : MvPolynomial.C 4 * emb3 A * F' = L3 ^ 2 := by
      have hembΔ : emb3 B ^ 2 - MvPolynomial.C 4 * emb3 A * emb3 C = 0 := by
        have := congrArg emb3 hΔ0
        simp only [Δ, map_sub, map_pow, map_mul, map_zero] at this
        have hC4 : emb3 (MvPolynomial.C 4) = MvPolynomial.C 4 := by simp [emb3]
        rwa [hC4] at this
      rw [hF'_poly]; dsimp only [L3]; simp only [map_ofNat] at hembΔ ⊢; linear_combination -hembΔ
    have hF'_dvd : F' ∣ L3 := by
      have hdvd2 : F' ∣ L3 * L3 := ⟨MvPolynomial.C 4 * emb3 A, by rw [← sq, ← hsq]; ring⟩
      rcases hF'_irr.prime.dvd_or_dvd hdvd2 with h | h <;> exact h
    obtain ⟨W, hW⟩ := hF'_dvd
    have hL3_ne : L3 ≠ 0 := fun h0 => hA_ne (mvPoly_eq_zero_of_box_e A 0 1 one_pos fun u _ => by
      have h1 := congrArg (MvPolynomial.eval (Fin.cons 1 u)) h0
      have h2 := congrArg (MvPolynomial.eval (Fin.cons 0 u)) h0
      simp only [L3, map_add, map_mul, MvPolynomial.eval_C, MvPolynomial.eval_X, hemb3_ev,
        Fin.cons_zero, Fin.cons_succ, map_zero, mul_one, mul_zero] at h1 h2
      linarith)
    have hL3_hom : L3.IsHomogeneous 3 := by
      have h2A : (MvPolynomial.C (2 : ℝ) * emb3 A).IsHomogeneous 2 := by
        simpa using (MvPolynomial.isHomogeneous_C (Fin 4) (2 : ℝ)).mul (hemb3_hom hA_hom)
      exact (h2A.mul (MvPolynomial.isHomogeneous_X ℝ 0)).add (hemb3_hom hB_hom)
    have hWm := isHomogeneous_of_mul_m (hW ▸ hL3_hom) (hW ▸ hL3_ne)
    have hF'd : F'.totalDegree = 4 := hF'_hom.totalDegree hF'_irr.ne_zero
    omega
  -- On `Sig' \ {A = 0}`, `π z` is a singular point of `Δ`
  have hΔ_sing : ∀ z ∈ Sig', MvPolynomial.eval (fun j : Fin 3 => z j.succ) A ≠ 0 →
      MvPolynomial.eval (fun j : Fin 3 => z j.succ) Δ = 0 ∧
      ∀ j : Fin 3, MvPolynomial.eval (fun j : Fin 3 => z j.succ) (MvPolynomial.pderiv j Δ) = 0 := by
    intro z hzS hzA
    let u : Space3 := fun j => z j.succ
    have hz_cons : z = Fin.cons (z 0) u := by ext i; refine Fin.cases rfl (fun _ => rfl) i
    have h0 := (hSig'_sing z hzS).1; rw [hz_cons, hF'_ev] at h0
    have hd0 := (hSig'_sing z hzS).2 0; rw [hz_cons, hF'_pd0] at hd0
    have hΔu : MvPolynomial.eval u Δ = 0 := by
      simp only [Δ, map_sub, map_pow, map_mul, MvPolynomial.eval_C]
      linear_combination (2 * MvPolynomial.eval u A * z 0 + MvPolynomial.eval u B) * hd0 -
        4 * MvPolynomial.eval u A * h0
    refine ⟨hΔu, fun j => ?_⟩
    have hdj := (hSig'_sing z hzS).2 j.succ; rw [hz_cons, hF'_pds] at hdj
    have hpdΔ : MvPolynomial.pderiv j Δ =
        MvPolynomial.C 2 * B * MvPolynomial.pderiv j B -
        MvPolynomial.C 4 * MvPolynomial.pderiv j A * C -
        MvPolynomial.C 4 * A * MvPolynomial.pderiv j C := by
      dsimp only [Δ]
      rw [Derivation.map_sub, show B ^ 2 = B * B from sq B, MvPolynomial.pderiv_mul,
        MvPolynomial.pderiv_mul, MvPolynomial.pderiv_mul, MvPolynomial.pderiv_C]
      simp only [map_ofNat]; ring
    have hmul : MvPolynomial.eval u A * MvPolynomial.eval u (MvPolynomial.pderiv j Δ) = 0 := by
      rw [hpdΔ]
      simp only [map_sub, map_mul, MvPolynomial.eval_C]
      have hΔu' : (MvPolynomial.eval u B) ^ 2 - 4 * MvPolynomial.eval u A * MvPolynomial.eval u C = 0 := by
        simpa [Δ] using hΔu
      linear_combination -4 * (MvPolynomial.eval u A) ^ 2 * hdj +
        (2 * MvPolynomial.eval u A * z 0 * MvPolynomial.eval u (MvPolynomial.pderiv j A) -
          MvPolynomial.eval u B * MvPolynomial.eval u (MvPolynomial.pderiv j A) +
          2 * MvPolynomial.eval u A * MvPolynomial.eval u (MvPolynomial.pderiv j B)) * hd0 +
        MvPolynomial.eval u (MvPolynomial.pderiv j A) * hΔu'
    exact (mul_eq_zero.mp hmul).resolve_left hzA
  -- Apply `singular_rays_covered_by_sq_factors_mvPoly3` to `Δ`
  obtain ⟨SqF, hSqF, hcovΔ⟩ := singular_rays_covered_by_sq_factors_mvPoly3 hΔ_hom hΔ_ne
  -- Rule out degree-3 squared factors of `Δ` using `Irreducible (F'.map Complex.ofRealHom)`
  have hno_deg3 : ∀ Q ∈ SqF, Q.totalDegree ≠ 3 := by
    intro Q hQm hQ3
    obtain ⟨hQ_irr, hQ_hom, _, K, hK⟩ := hSqF Q hQm
    have hQ2_hom : (Q ^ 2).IsHomogeneous 6 := by
      have := hQ_hom.pow 2; rw [hQ3] at this; exact this
    have hQ2_deg : (Q ^ 2).totalDegree = 6 := hQ2_hom.totalDegree (pow_ne_zero 2 hQ_irr.ne_zero)
    have hKm := isHomogeneous_of_mul_m (hK ▸ hΔ_hom) (hK ▸ hΔ_ne)
    have hK_hom0 : K.IsHomogeneous 0 := (show K.totalDegree = 0 by omega) ▸ hKm.2.1
    let c : ℝ := K.coeff 0
    have hΔ_eq : Δ = MvPolynomial.C c * Q ^ 2 := by rw [hK, hom0_eq_C_m hK_hom0, mul_comm]
    obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq (c : ℂ) (by decide : 0 < 2)
    let AC := (emb3 A).map Complex.ofRealHom
    let BC := (emb3 B).map Complex.ofRealHom
    let QC := (emb3 Q).map Complex.ofRealHom
    let F1 : MvPolynomial (Fin 4) ℂ := MvPolynomial.C 2 * AC * MvPolynomial.X 0 + BC - MvPolynomial.C s * QC
    let F2 : MvPolynomial (Fin 4) ℂ := MvPolynomial.C 2 * AC * MvPolynomial.X 0 + BC + MvPolynomial.C s * QC
    have hprodC : MvPolynomial.C 4 * AC * F'.map Complex.ofRealHom = F1 * F2 := by
      have hΔC : BC ^ 2 - MvPolynomial.C 4 * AC * (emb3 C).map Complex.ofRealHom = MvPolynomial.C (c : ℂ) * QC ^ 2 := by
        have h1 := congrArg (fun f : MvPolynomial (Fin 3) ℝ => (emb3 f).map Complex.ofRealHom) hΔ_eq
        have hC4 : (emb3 (MvPolynomial.C (4 : ℝ))).map Complex.ofRealHom = MvPolynomial.C (4 : ℂ) := by simp [emb3]
        have hCc : (emb3 (MvPolynomial.C c)).map Complex.ofRealHom = MvPolynomial.C (c : ℂ) := by simp [emb3]
        simpa [Δ, AC, BC, QC, map_sub, map_pow, map_mul, hC4, hCc] using h1
      have hFC : F'.map Complex.ofRealHom = AC * MvPolynomial.X 0 ^ 2 + BC * MvPolynomial.X 0 +
          (emb3 C).map Complex.ofRealHom := by
        rw [hF'_poly]; simp [AC, BC]
      rw [hFC]; dsimp only [F1, F2]
      have hsC : MvPolynomial.C s ^ 2 = (MvPolynomial.C (c : ℂ) : MvPolynomial (Fin 4) ℂ) := by
        rw [← map_pow, hs]
      calc MvPolynomial.C 4 * AC * (AC * MvPolynomial.X 0 ^ 2 + BC * MvPolynomial.X 0 + (emb3 C).map Complex.ofRealHom)
          = (MvPolynomial.C 2 * AC * MvPolynomial.X 0 + BC) ^ 2 -
            (BC ^ 2 - MvPolynomial.C 4 * AC * (emb3 C).map Complex.ofRealHom) := by
              simp only [map_ofNat]; ring
        _ = (MvPolynomial.C 2 * AC * MvPolynomial.X 0 + BC) ^ 2 - MvPolynomial.C s ^ 2 * QC ^ 2 := by rw [hΔC, hsC]
        _ = _ := by ring
    have hdvd : F'.map Complex.ofRealHom ∣ F1 ∨ F'.map Complex.ofRealHom ∣ F2 :=
      hF'_irrC.prime.dvd_or_dvd ⟨MvPolynomial.C 4 * AC, by rw [← hprodC]; ring⟩
    have hmap_hom {P4 : MvPolynomial (Fin 4) ℝ} {n : ℕ} (hP4 : P4.IsHomogeneous n) :
        (P4.map Complex.ofRealHom).IsHomogeneous n := fun d hd => by
      have hc : (P4.map Complex.ofRealHom).coeff d = ((P4.coeff d : ℝ) : ℂ) := MvPolynomial.coeff_map _ P4 d
      exact hP4 (fun h0 => hd (by rw [hc, h0, Complex.ofReal_zero]))
    have hAC_hom : AC.IsHomogeneous 2 := hmap_hom (hemb3_hom hA_hom)
    have hBC_hom : BC.IsHomogeneous 3 := hmap_hom (hemb3_hom hB_hom)
    have hQ_hom3 : Q.IsHomogeneous 3 := Eq.mp (congrArg Q.IsHomogeneous hQ3) hQ_hom
    have hQC_hom : QC.IsHomogeneous 3 := hmap_hom (hemb3_hom hQ_hom3)
    have h2AC_hom : (MvPolynomial.C (2 : ℂ) * AC).IsHomogeneous 2 := by
      simpa using (MvPolynomial.isHomogeneous_C (Fin 4) (2 : ℂ)).mul hAC_hom
    have h2AX_hom : (MvPolynomial.C (2 : ℂ) * AC * MvPolynomial.X 0).IsHomogeneous 3 :=
      h2AC_hom.mul (MvPolynomial.isHomogeneous_X ℂ 0)
    have hF1_hom : F1.IsHomogeneous 3 :=
      (h2AX_hom.add hBC_hom).sub (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) s).mul hQC_hom)
    have hF2_hom : F2.IsHomogeneous 3 :=
      (h2AX_hom.add hBC_hom).add (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) s).mul hQC_hom)
    have hF'C_hom : (F'.map Complex.ofRealHom).IsHomogeneous 4 := hmap_hom hF'_hom
    have hF'C_deg : (F'.map Complex.ofRealHom).totalDegree = 4 := hF'C_hom.totalDegree hF'_irrC.ne_zero
    have hne_factor : ∀ (ε : ℂ), MvPolynomial.C 2 * AC * MvPolynomial.X 0 + BC + MvPolynomial.C ε * QC ≠ 0 := by
      intro ε h0
      apply hA_ne; apply mvPoly_eq_zero_of_box_e A 0 1 one_pos; intro u _
      let w1 : Fin 4 → ℂ := ![1, (u 0 : ℂ), (u 1 : ℂ), (u 2 : ℂ)]
      let w0 : Fin 4 → ℂ := ![0, (u 0 : ℂ), (u 1 : ℂ), (u 2 : ℂ)]
      have hevC (P3 : MvPolynomial (Fin 3) ℝ) (t : ℂ) :
          MvPolynomial.eval ![t, (u 0 : ℂ), (u 1 : ℂ), (u 2 : ℂ)] ((emb3 P3).map Complex.ofRealHom) =
          ((MvPolynomial.eval u P3 : ℝ) : ℂ) := by
        rw [MvPolynomial.eval_map]; change (MvPolynomial.eval₂ Complex.ofRealHom _ (emb3 P3)) = _
        have hgen (P3' : MvPolynomial (Fin 3) ℝ) :
            MvPolynomial.eval₂ Complex.ofRealHom ![t, (u 0 : ℂ), (u 1 : ℂ), (u 2 : ℂ)] (emb3 P3') =
            ((MvPolynomial.eval u P3' : ℝ) : ℂ) := by
          induction P3' using MvPolynomial.induction_on with
          | C r => simp [emb3]
          | add f g hf hg => rw [map_add, MvPolynomial.eval₂_add, map_add, Complex.ofReal_add, hf, hg]
          | mul_X f i hf => rw [map_mul, MvPolynomial.eval₂_mul, map_mul, Complex.ofReal_mul, hf]; congr 1; fin_cases i <;> simp [emb3]
        exact hgen P3
      have h1 := congrArg (MvPolynomial.eval w1) h0
      have h2 := congrArg (MvPolynomial.eval w0) h0
      simp only [AC, BC, QC, map_add, map_mul, MvPolynomial.eval_C, MvPolynomial.eval_X, map_zero,
        w1, w0, Matrix.cons_val_zero, hevC] at h1 h2
      have h2A : (2 : ℂ) * ((MvPolynomial.eval u A : ℝ) : ℂ) = 0 := by linear_combination h1 - h2
      exact Complex.ofReal_eq_zero.mp ((mul_eq_zero.mp h2A).resolve_left two_ne_zero)
    rcases hdvd with ⟨W, hW⟩ | ⟨W, hW⟩
    · have hF1_ne : F1 ≠ 0 := by simpa [F1, sub_eq_add_neg, map_neg] using hne_factor (-s)
      have hm := isHomogeneous_of_mul_m (hW ▸ hF1_hom) (hW ▸ hF1_ne); omega
    · have hF2_ne : F2 ≠ 0 := hne_factor s
      have hm := isHomogeneous_of_mul_m (hW ▸ hF2_hom) (hW ▸ hF2_ne); omega
  -- Every degree-1 factor in `SqF` defines a hyperplane, hence covers only finitely many rays of `Sig'`
  have hdeg1_cov : ∀ Q ∈ SqF, Q.totalDegree = 1 →
      HasFiniteRayCoverM {z : Space | z ∈ Sig' ∧ MvPolynomial.eval (fun j : Fin 3 => z j.succ) Q = 0} := by
    intro Q hQm hQ1
    obtain ⟨hQ_irr, hQ_hom, _, _⟩ := hSqF Q hQm
    obtain ⟨a0, a1, a2, hQ_lin⟩ := hom1_mvPoly3_decomp Q (hQ1 ▸ hQ_hom)
    let hQ : Space →ₗ[ℝ] ℝ :=
      { toFun := fun z => a0 * z 1 + a1 * z 2 + a2 * z 3
        map_add' := fun x y => by simp only [Pi.add_apply]; ring
        map_smul' := fun r x => by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring }
    have hhQ_ne : hQ ≠ 0 := fun h0 => hQ_irr.ne_zero <| by
      have ha0 : a0 = 0 := by simpa [hQ] using congrArg (fun f : Space →ₗ[ℝ] ℝ => f ![0, 1, 0, 0]) h0
      have ha1 : a1 = 0 := by simpa [hQ] using congrArg (fun f : Space →ₗ[ℝ] ℝ => f ![0, 0, 1, 0]) h0
      have ha2 : a2 = 0 := by simpa [hQ] using congrArg (fun f : Space →ₗ[ℝ] ℝ => f ![0, 0, 0, 1]) h0
      rw [hQ_lin, ha0, ha1, ha2]; simp
    refine hasFiniteRayCoverM_mono ?_ (hSig'_noncopl hQ hhQ_ne)
    intro z ⟨hzS, hzQ⟩; refine ⟨hzS, ?_⟩
    rw [hQ_lin] at hzQ; simpa [hQ] using hzQ
  -- Hence there exists a degree-2 `Q ∈ SqF` (and any other degree-2 `Q' ∈ SqF` is associated to `Q`)
  have hdeg_le2 : ∀ Q ∈ SqF, Q.totalDegree = 1 ∨ Q.totalDegree = 2 := by
    intro Q hQm
    obtain ⟨hQ_irr, hQ_hom, hQ_pos, K, hK⟩ := hSqF Q hQm
    have hQ2_hom : (Q ^ 2).IsHomogeneous (2 * Q.totalDegree) := by simpa [mul_comm] using hQ_hom.pow 2
    have hQ2_deg : (Q ^ 2).totalDegree = 2 * Q.totalDegree := hQ2_hom.totalDegree (pow_ne_zero 2 hQ_irr.ne_zero)
    have hKm := isHomogeneous_of_mul_m (hK ▸ hΔ_hom) (hK ▸ hΔ_ne)
    have h3 := hno_deg3 Q hQm
    omega
  have hcov_outside : HasFiniteRayCoverM {z : Space | z ∈ Sig' ∧ ∀ Q ∈ SqF, Q.totalDegree = 2 →
      MvPolynomial.eval (fun j : Fin 3 => z j.succ) Q ≠ 0} := by
    let SqF1 := SqF.filter fun Q => Q.totalDegree = 1
    have h1 : HasFiniteRayCoverM (⋃ Q ∈ SqF1, {z : Space | z ∈ Sig' ∧ MvPolynomial.eval (fun j : Fin 3 => z j.succ) Q = 0}) :=
      hasFiniteRayCoverM_biUnion SqF1 _ fun Q hQ => hdeg1_cov Q (Finset.mem_filter.mp hQ).1 (Finset.mem_filter.mp hQ).2
    have h2 : HasFiniteRayCoverM {z : Space | z ∈ Sig' ∧
        MvPolynomial.eval (fun j : Fin 3 => z j.succ) Δ = 0 ∧
        (∀ i : Fin 3, MvPolynomial.eval (fun j : Fin 3 => z j.succ) (MvPolynomial.pderiv i Δ) = 0) ∧
        (∀ Q ∈ SqF, MvPolynomial.eval (fun j : Fin 3 => z j.succ) Q ≠ 0)} :=
      lift_finite_ray_cover_of_noncoplanar hSig'_noncopl hcovΔ
    refine hasFiniteRayCoverM_mono ?_ (hasFiniteRayCoverM_union hA_zero_fin (hasFiniteRayCoverM_union h1 h2))
    intro z ⟨hzS, hno2⟩
    by_cases hzA : MvPolynomial.eval (fun j : Fin 3 => z j.succ) A = 0
    · exact Or.inl ⟨hzS, hzA⟩
    · right
      by_cases hhit1 : ∃ Q ∈ SqF1, MvPolynomial.eval (fun j : Fin 3 => z j.succ) Q = 0
      · obtain ⟨Q, hQm, hQz⟩ := hhit1; exact Or.inl (Set.mem_biUnion hQm ⟨hzS, hQz⟩)
      · push Not at hhit1; right
        obtain ⟨hΔ0, hΔpd⟩ := hΔ_sing z hzS hzA
        refine ⟨hzS, hΔ0, hΔpd, fun Q hQm => ?_⟩
        rcases hdeg_le2 Q hQm with h1' | h2'
        · exact hhit1 Q (Finset.mem_filter.mpr ⟨hQm, h1'⟩)
        · exact hno2 Q hQm h2'
  obtain ⟨Q, hQm, hQ2⟩ : ∃ Q ∈ SqF, Q.totalDegree = 2 := by
    by_contra! hall
    apply hSig'_inf
    have hsub_out : Sig' ⊆ {z : Space | z ∈ Sig' ∧ ∀ Q ∈ SqF, Q.totalDegree = 2 →
        MvPolynomial.eval (fun j : Fin 3 => z j.succ) Q ≠ 0} :=
      fun z hz => ⟨hz, fun Q hQm h2 => absurd h2 (hall Q hQm)⟩
    exact hasFiniteRayCoverM_mono hsub_out hcov_outside
  obtain ⟨hQ_irr, hQ_hom, _, hQ_sq_dvd⟩ := hSqF Q hQm
  -- Any `Q' ∈ SqF` of degree 2 is associated to `Q` (since `Q² Q'² ∣ Δ` would have degree 8 > 6)
  have hQ_uniq : ∀ Q' ∈ SqF, Q'.totalDegree = 2 → Associated Q Q' := by
    intro Q' hQ'm hQ'2
    by_contra hnassoc
    obtain ⟨hQ'_irr, hQ'_hom, _, hQ'_sq_dvd⟩ := hSqF Q' hQ'm
    have hcop_Q : ¬ (Q ∣ Q') := fun hd => hnassoc (hQ_irr.associated_of_dvd hQ'_irr hd)
    have hcop_sq : IsRelPrime (Q ^ 2) (Q' ^ 2) := by
      have h1 : IsRelPrime Q Q' := fun d hd1 hd2 => by
        obtain ⟨e, he⟩ := hd1
        rcases hQ_irr.isUnit_or_isUnit he with hu | hu
        · exact hu
        · exfalso; apply hcop_Q
          have hass : Associated Q d := ⟨hu.unit⁻¹, by
            calc Q * ↑hu.unit⁻¹ = (d * e) * ↑hu.unit⁻¹ := by rw [he]
              _ = d * (↑hu.unit * ↑hu.unit⁻¹) := by rw [IsUnit.unit_spec]; ring
              _ = d := by simp⟩
          exact hass.dvd_iff_dvd_left.mpr hd2
      exact (h1.pow_left).pow_right
    have hdvd4 : Q ^ 2 * Q' ^ 2 ∣ Δ := hcop_sq.mul_dvd hQ_sq_dvd hQ'_sq_dvd
    obtain ⟨W, hW⟩ := hdvd4
    have hQ2_h : (Q ^ 2).IsHomogeneous 4 := by simpa [hQ2] using hQ_hom.pow 2
    have hQ'2_h : (Q' ^ 2).IsHomogeneous 4 := by simpa [hQ'2] using hQ'_hom.pow 2
    have hP4_h : (Q ^ 2 * Q' ^ 2).IsHomogeneous 8 := by simpa using hQ2_h.mul hQ'2_h
    have hP4_ne : Q ^ 2 * Q' ^ 2 ≠ 0 := mul_ne_zero (pow_ne_zero 2 hQ_irr.ne_zero) (pow_ne_zero 2 hQ'_irr.ne_zero)
    have hm := isHomogeneous_of_mul_m (hW ▸ hΔ_hom) (hW ▸ hΔ_ne)
    have hP4_deg : (Q ^ 2 * Q' ^ 2).totalDegree = 8 := hP4_h.totalDegree hP4_ne
    omega
  have hSig'_outQ : HasFiniteRayCoverM {z : Space | z ∈ Sig' ∧ MvPolynomial.eval (fun j : Fin 3 => z j.succ) Q ≠ 0} := by
    refine hasFiniteRayCoverM_mono ?_ hcov_outside
    intro z ⟨hzS, hzQ⟩
    refine ⟨hzS, fun Q' hQ'm hQ'2 hQ'z => hzQ ?_⟩
    obtain ⟨u, hu⟩ := hQ_uniq Q' hQ'm hQ'2
    have hv := congrArg (MvPolynomial.eval (fun j : Fin 3 => z j.succ)) hu
    rw [map_mul, hQ'z] at hv
    have hu_ne : MvPolynomial.eval (fun j : Fin 3 => z j.succ) u.val ≠ 0 := fun h0 => by
      have h1 := congrArg (MvPolynomial.eval (fun j : Fin 3 => z j.succ)) u.val_inv
      rw [map_mul, map_one, h0, zero_mul] at h1; exact zero_ne_one h1
    exact (mul_eq_zero.mp hv).resolve_right hu_ne
  have hQ_inf : ¬ HasFiniteRayCoverM {u : Space3 | MvPolynomial.eval u Q = 0} := fun hfin => by
    apply hSig'_inf
    have hin : HasFiniteRayCoverM {z : Space | z ∈ Sig' ∧ MvPolynomial.eval (fun j : Fin 3 => z j.succ) Q = 0} :=
      lift_finite_ray_cover_of_noncoplanar hSig'_noncopl hfin
    refine hasFiniteRayCoverM_mono ?_ (hasFiniteRayCoverM_union hin hSig'_outQ)
    intro z hz; by_cases hq : MvPolynomial.eval (fun j : Fin 3 => z j.succ) Q = 0
    · exact Or.inl ⟨hz, hq⟩
    · exact Or.inr ⟨hz, hq⟩
  refine ⟨M, Q, hM_det, hM_col0, hQ2 ▸ hQ_hom, hQ_irr, hQ_inf, ?_⟩
  have hEq : (fun z => M *ᵥ z) '' {z : Space | z ∈ Sig' ∧ MvPolynomial.eval (fun j : Fin 3 => z j.succ) Q ≠ 0} =
      {x : Space | x ∈ Sig ∧ MvPolynomial.eval (fun j : Fin 3 => (M⁻¹ *ᵥ x) j.succ) Q ≠ 0} := by
    ext x; constructor
    · rintro ⟨z, ⟨hzS, hzQ⟩, rfl⟩
      simpa [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hM_det)] using ⟨hzS, hzQ⟩
    · rintro ⟨hxS, hxQ⟩
      exact ⟨M⁻¹ *ᵥ x, ⟨by simp [Sig', Matrix.mulVec_mulVec,
          Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det), hxS], hxQ⟩,
        by simp [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det)]⟩
  rw [← hEq]; exact (hasFiniteRayCoverM_image_mulVec hM_det).mpr hSig'_outQ

/-- Along a pairwise non-proportional sequence `x : ℕ → Space` and strictly increasing `φ`,
any set `T` with a finite ray cover contains `x (φ n)` for only finitely many `n`. -/
private theorem eventually_not_in_finite_ray_cover
    {x : ℕ → Space} (hx_ne : ∀ n, x n ≠ 0)
    (hx_nonprop : ∀ k n, k < n → ∀ c : ℝ, x n ≠ c • x k)
    {φ : ℕ → ℕ} (hφ : StrictMono φ)
    {T : Set Space} (hT : HasFiniteRayCoverM T) :
    ∃ N : ℕ, ∀ n ≥ N, x (φ n) ∉ T := by
  obtain ⟨S, hS⟩ := hT
  have hhit_fin : {n : ℕ | x (φ n) ∈ T}.Finite := by
    have hsub : {n : ℕ | x (φ n) ∈ T} ⊆ ⋃ p ∈ S, {n : ℕ | ∃ c : ℝ, x (φ n) = c • p} := by
      intro n hn
      obtain ⟨p, hpS, c, hc⟩ := hS (x (φ n)) hn (hx_ne (φ n))
      exact Set.mem_biUnion hpS ⟨c, hc⟩
    refine (S.finite_toSet.biUnion fun p _ => Set.Subsingleton.finite ?_).subset hsub
    intro n₁ ⟨c₁, h1⟩ n₂ ⟨c₂, h2⟩
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hc1 : c₁ ≠ 0 := fun h0 => hx_ne (φ n₁) (by simp [h1, h0])
      exact hx_nonprop (φ n₁) (φ n₂) (hφ hlt) (c₂ / c₁) (by
        rw [h1, h2, smul_smul, div_mul_cancel₀ _ hc1])
    · have hc2 : c₂ ≠ 0 := fun h0 => hx_ne (φ n₂) (by simp [h2, h0])
      exact hx_nonprop (φ n₂) (φ n₁) (hφ hgt) (c₁ / c₂) (by
        rw [h1, h2, smul_smul, div_mul_cancel₀ _ hc2])
  rcases hhit_fin.bddAbove with ⟨M, hM⟩
  exact ⟨M + 1, fun n hn hmem => by have := hM hmem; omega⟩

/-- **Step 5.2a:** From a non-coplanar infinite scale-invariant singular set `Sig`, extract two
non-proportional nonzero singular points `p₀, p₁` and quadric cones `(M₁, Q₁)` (vertex `p₀`) and
`(M₂, Q₂)` (vertex `p₁`) such that `p₁ ∈ K₁` and `p₀ ∈ K₂`. -/
private theorem exists_two_intersecting_cones_of_noncoplanar_singular
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4)
    (hF_irr : Irreducible F) (hF_irrC : Irreducible (F.map Complex.ofRealHom))
    (hF_notcone : ∀ v : Space, v ≠ 0 →
      ∃ (x : Space) (s : ℝ), MvPolynomial.eval (x + s • v) F ≠ MvPolynomial.eval x F)
    (Sig : Set Space)
    (hSig_sing : ∀ x ∈ Sig, MvPolynomial.eval x F = 0 ∧
      fderiv ℝ (fun y => MvPolynomial.eval y F) x = 0)
    (hSig_inf : ¬ HasFiniteRayCoverM Sig)
    (hSig_noncopl : ∀ h : Space →ₗ[ℝ] ℝ, h ≠ 0 → HasFiniteRayCoverM (Sig ∩ {x : Space | h x = 0}))
    (hSig_scale : ∀ c : ℝ, c ≠ 0 → ∀ x ∈ Sig, c • x ∈ Sig) :
    ∃ (p₀ p₁ : Space) (M₁ M₂ : Matrix (Fin 4) (Fin 4) ℝ) (Q₁ Q₂ : MvPolynomial (Fin 3) ℝ),
      (∀ c : ℝ, p₁ ≠ c • p₀) ∧
      M₁.det ≠ 0 ∧ (fun i => M₁ i 0) = p₀ ∧ Q₁.IsHomogeneous 2 ∧ Irreducible Q₁ ∧
      ¬ HasFiniteRayCoverM {u : Space3 | MvPolynomial.eval u Q₁ = 0} ∧
      MvPolynomial.eval (fun j : Fin 3 => (M₁⁻¹ *ᵥ p₁) j.succ) Q₁ = 0 ∧
      HasFiniteRayCoverM {x : Space | x ∈ Sig ∧
        MvPolynomial.eval (fun j : Fin 3 => (M₁⁻¹ *ᵥ x) j.succ) Q₁ ≠ 0} ∧
      M₂.det ≠ 0 ∧ (fun i => M₂ i 0) = p₁ ∧ Q₂.IsHomogeneous 2 ∧ Irreducible Q₂ ∧
      MvPolynomial.eval (fun j : Fin 3 => (M₂⁻¹ *ᵥ p₀) j.succ) Q₂ = 0 ∧
      HasFiniteRayCoverM {x : Space | x ∈ Sig ∧
        MvPolynomial.eval (fun j : Fin 3 => (M₂⁻¹ *ᵥ x) j.succ) Q₂ ≠ 0} := by
  classical
  have hex_next : ∀ L : List Space, ∃ y : Space, y ∈ Sig ∧ ‖y‖ = 1 ∧ ∀ v ∈ L, ∀ c : ℝ, y ≠ c • v := by
    intro L
    have hnot : ¬ ∀ z ∈ Sig, z ≠ 0 → ∃ v ∈ L.toFinset, ∃ c : ℝ, z = c • v := fun h => hSig_inf ⟨L.toFinset, h⟩
    push Not at hnot
    obtain ⟨z, hzS, hz_ne, hz_avoid⟩ := hnot
    have hnz : ‖z‖ ≠ 0 := norm_ne_zero_iff.mpr hz_ne
    refine ⟨‖z‖⁻¹ • z, hSig_scale ‖z‖⁻¹ (inv_ne_zero hnz) z hzS, ?_, fun v hv c hc => ?_⟩
    · rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr (norm_nonneg z)), inv_mul_cancel₀ hnz]
    · apply hz_avoid v (List.mem_toFinset.mpr hv) (‖z‖ * c)
      have h1 := congrArg (fun w => ‖z‖ • w) hc
      rwa [smul_smul, mul_inv_cancel₀ hnz, one_smul, smul_smul] at h1
  let nextVec (L : List Space) : Space := Classical.choose (hex_next L)
  have hnext_spec (L : List Space) := Classical.choose_spec (hex_next L)
  let seqList : ℕ → List Space := Nat.rec [] fun _ L => L ++ [nextVec L]
  let x : ℕ → Space := fun n => nextVec (seqList n)
  have hx_mem (n : ℕ) : x n ∈ Sig := (hnext_spec (seqList n)).1
  have hx_norm (n : ℕ) : ‖x n‖ = 1 := (hnext_spec (seqList n)).2.1
  have hx_ne (n : ℕ) : x n ≠ 0 := fun h0 => by have := hx_norm n; rw [h0, norm_zero] at this; exact zero_ne_one this
  have hx_in_list : ∀ k n, k < n → x k ∈ seqList n := by
    intro k n hkn
    induction n with
    | zero => omega
    | succ m ih =>
      change x k ∈ seqList m ++ [nextVec (seqList m)]
      rw [List.mem_append, List.mem_singleton]
      by_cases hkm : k < m
      · exact Or.inl (ih hkm)
      · have hkeq : k = m := by omega
        subst hkeq; exact Or.inr rfl
  have hx_nonprop (k n : ℕ) (hkn : k < n) (c : ℝ) : x n ≠ c • x k :=
    (hnext_spec (seqList n)).2.2 (x k) (hx_in_list k n hkn) c
  obtain ⟨p₀, hp₀_sph, φ, hφ_mono, hφ_lim⟩ :=
    (isCompact_sphere (0 : Space) 1).tendsto_subseq (x := x)
      (fun n => by rw [Metric.mem_sphere, dist_zero_right]; exact hx_norm n)
  have hp₀_ne : p₀ ≠ 0 := fun h0 => by rw [Metric.mem_sphere, h0, dist_self] at hp₀_sph; exact zero_ne_one hp₀_sph
  have hp₀_sing : MvPolynomial.eval p₀ F = 0 ∧ fderiv ℝ (fun y => MvPolynomial.eval y F) p₀ = 0 := by
    have hF0 : MvPolynomial.eval p₀ F = 0 := tendsto_nhds_unique
      ((continuous_eval_mvPoly_m F).continuousAt.tendsto.comp hφ_lim)
      (tendsto_const_nhds.congr fun n => ((hSig_sing _ (hx_mem (φ n))).1).symm)
    refine ⟨hF0, (fderiv_eval_eq_zero_iff_pderiv F p₀).mpr fun i => ?_⟩
    exact tendsto_nhds_unique
      ((continuous_eval_mvPoly_m (MvPolynomial.pderiv i F)).continuousAt.tendsto.comp hφ_lim)
      (tendsto_const_nhds.congr fun n =>
        (((fderiv_eval_eq_zero_iff_pderiv F _).mp (hSig_sing _ (hx_mem (φ n))).2 i)).symm)
  obtain ⟨M₁, Q₁, hM₁_det, hM₁_col0, hQ₁_hom, hQ₁_irr, hQ₁_inf, hOut₁⟩ :=
    quadric_cone_of_singular_vertex F hF_hom hF_irr hF_irrC hF_notcone Sig hSig_sing hSig_inf
      hSig_noncopl p₀ hp₀_ne hp₀_sing
  obtain ⟨N₁, hN₁⟩ := eventually_not_in_finite_ray_cover hx_ne hx_nonprop hφ_mono hOut₁
  obtain ⟨N₀, hN₀⟩ := eventually_not_in_finite_ray_cover hx_ne hx_nonprop hφ_mono
    (T := {y : Space | ∃ c : ℝ, y = c • p₀}) ⟨{p₀}, fun y ⟨c, hc⟩ _ => ⟨p₀, Finset.mem_singleton_self _, c, hc⟩⟩
  let N := max N₁ N₀
  let p₁ : Space := x (φ N)
  have hp₁_mem : p₁ ∈ Sig := hx_mem (φ N)
  have hp₁_ne : p₁ ≠ 0 := hx_ne (φ N)
  have hp₁_sing : MvPolynomial.eval p₁ F = 0 ∧ fderiv ℝ (fun y => MvPolynomial.eval y F) p₁ = 0 :=
    hSig_sing p₁ hp₁_mem
  have hp₁_not_prop : ∀ c : ℝ, p₁ ≠ c • p₀ := fun c hc => hN₀ N (le_max_right N₁ N₀) ⟨c, hc⟩
  have hp₁_in_K₁ : MvPolynomial.eval (fun j : Fin 3 => (M₁⁻¹ *ᵥ p₁) j.succ) Q₁ = 0 := by
    by_contra hne; exact hN₁ N (le_max_left N₁ N₀) ⟨hp₁_mem, hne⟩
  obtain ⟨M₂, Q₂, hM₂_det, hM₂_col0, hQ₂_hom, hQ₂_irr, _, hOut₂⟩ :=
    quadric_cone_of_singular_vertex F hF_hom hF_irr hF_irrC hF_notcone Sig hSig_sing hSig_inf
      hSig_noncopl p₁ hp₁_ne hp₁_sing
  obtain ⟨N₂, hN₂⟩ := eventually_not_in_finite_ray_cover hx_ne hx_nonprop hφ_mono hOut₂
  have hp₀_in_K₂ : MvPolynomial.eval (fun j : Fin 3 => (M₂⁻¹ *ᵥ p₀) j.succ) Q₂ = 0 := by
    have hcont : Continuous (fun y : Space => MvPolynomial.eval (fun j : Fin 3 => (M₂⁻¹ *ᵥ y) j.succ) Q₂) :=
      (continuous_eval_mvPoly_m Q₂).comp (continuous_pi fun j =>
        (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) j.succ).continuous.comp
          M₂⁻¹.mulVecLin.toContinuousLinearMap.continuous)
    have hlim : Filter.Tendsto (fun n => MvPolynomial.eval (fun j : Fin 3 => (M₂⁻¹ *ᵥ x (φ n)) j.succ) Q₂)
        atTop (𝓝 (MvPolynomial.eval (fun j : Fin 3 => (M₂⁻¹ *ᵥ p₀) j.succ) Q₂)) :=
      hcont.continuousAt.tendsto.comp hφ_lim
    have hlim0 : Filter.Tendsto (fun n => MvPolynomial.eval (fun j : Fin 3 => (M₂⁻¹ *ᵥ x (φ n)) j.succ) Q₂)
        atTop (𝓝 0) :=
      tendsto_const_nhds.congr' (Filter.eventually_atTop.mpr ⟨N₂, fun n hn => by
        symm; by_contra hne; exact hN₂ n hn ⟨hx_mem (φ n), hne⟩⟩)
    exact tendsto_nhds_unique hlim hlim0
  exact ⟨p₀, p₁, M₁, M₂, Q₁, Q₂, hp₁_not_prop, hM₁_det, hM₁_col0, hQ₁_hom, hQ₁_irr, hQ₁_inf,
    hp₁_in_K₁, hOut₁, hM₂_det, hM₂_col0, hQ₂_hom, hQ₂_irr, hp₀_in_K₂, hOut₂⟩

/-- **Step 5.2b:** Standardize two intersecting quadric cones `K₁` (vertex `p₀`, containing `p₁`)
and `K₂` (vertex `p₁`, containing `p₀`) into coordinates `M_coord` where `K₁ = {z₀ z₂ - z₁² = 0}`
and `K₂ = {(a z₁ + b z₂) z₃ + c z₁² + d z₁ z₂ + e z₂² = 0}` with `a ≠ 0` and
`b² c - a b d + a² e ≠ 0`. -/
private theorem standardize_two_cones_to_twisted_cubic_coords
    (Sig : Set Space) (hSig_inf : ¬ HasFiniteRayCoverM Sig)
    (hSig_noncopl : ∀ h : Space →ₗ[ℝ] ℝ, h ≠ 0 → HasFiniteRayCoverM (Sig ∩ {x : Space | h x = 0}))
    (p₀ p₁ : Space) (M₁ M₂ : Matrix (Fin 4) (Fin 4) ℝ) (Q₁ Q₂ : MvPolynomial (Fin 3) ℝ)
    (hp₁_not_prop : ∀ c : ℝ, p₁ ≠ c • p₀)
    (hM₁_det : M₁.det ≠ 0) (hM₁_col0 : (fun i => M₁ i 0) = p₀)
    (hQ₁_hom : Q₁.IsHomogeneous 2) (hQ₁_irr : Irreducible Q₁)
    (hQ₁_inf : ¬ HasFiniteRayCoverM {u : Space3 | MvPolynomial.eval u Q₁ = 0})
    (hp₁_in_K₁ : MvPolynomial.eval (fun j : Fin 3 => (M₁⁻¹ *ᵥ p₁) j.succ) Q₁ = 0)
    (hOut₁ : HasFiniteRayCoverM {x : Space | x ∈ Sig ∧
      MvPolynomial.eval (fun j : Fin 3 => (M₁⁻¹ *ᵥ x) j.succ) Q₁ ≠ 0})
    (hM₂_det : M₂.det ≠ 0) (hM₂_col0 : (fun i => M₂ i 0) = p₁)
    (hQ₂_hom : Q₂.IsHomogeneous 2) (hQ₂_irr : Irreducible Q₂)
    (hp₀_in_K₂ : MvPolynomial.eval (fun j : Fin 3 => (M₂⁻¹ *ᵥ p₀) j.succ) Q₂ = 0)
    (hOut₂ : HasFiniteRayCoverM {x : Space | x ∈ Sig ∧
      MvPolynomial.eval (fun j : Fin 3 => (M₂⁻¹ *ᵥ x) j.succ) Q₂ ≠ 0}) :
    ∃ (M_coord : Matrix (Fin 4) (Fin 4) ℝ) (a b c d e : ℝ),
      M_coord.det ≠ 0 ∧ a ≠ 0 ∧ b ^ 2 * c - a * b * d + a ^ 2 * e ≠ 0 ∧
      ¬ HasFiniteRayCoverM {z : Space | M_coord *ᵥ z ∈ Sig} ∧
      (∀ h : Space →ₗ[ℝ] ℝ, h ≠ 0 →
        HasFiniteRayCoverM ({z : Space | M_coord *ᵥ z ∈ Sig} ∩ {z : Space | h z = 0})) ∧
      HasFiniteRayCoverM {z : Space | M_coord *ᵥ z ∈ Sig ∧ z 0 * z 2 - z 1 ^ 2 ≠ 0} ∧
      HasFiniteRayCoverM {z : Space | M_coord *ᵥ z ∈ Sig ∧
        a * z 1 * z 3 + b * z 2 * z 3 + c * z 1 ^ 2 + d * z 1 * z 2 + e * z 2 ^ 2 ≠ 0} := by
  classical
  let v₁ : Space3 := fun j => (M₁⁻¹ *ᵥ p₁) j.succ
  have hv₁_ne : v₁ ≠ 0 := fun hv0 => by
    have hMz : M₁⁻¹ *ᵥ p₁ = (M₁⁻¹ *ᵥ p₁) 0 • (![1, 0, 0, 0] : Space) := by
      ext i; refine Fin.cases (by simp) (fun j => ?_) i
      have hj : (M₁⁻¹ *ᵥ p₁) j.succ = 0 := congrFun hv0 j
      rw [hj]; fin_cases j <;> simp
    have hMe0 : M₁ *ᵥ (![1, 0, 0, 0] : Space) = p₀ := by
      ext i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four, ← hM₁_col0]
    have hp1_eq : p₁ = (M₁⁻¹ *ᵥ p₁) 0 • p₀ := by
      have h1 := congrArg (fun w => M₁ *ᵥ w) hMz
      rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M₁ (isUnit_iff_ne_zero.mpr hM₁_det),
        Matrix.one_mulVec, Matrix.mulVec_smul, hMe0] at h1
      exact h1
    exact hp₁_not_prop ((M₁⁻¹ *ᵥ p₁) 0) hp1_eq
  obtain ⟨N₁_m, c₁, hN₁_det, hN₁_col0, hc₁_ne, hQ₁_std⟩ :=
    irred_deg2_infinite_zeros_std_form hQ₁_hom hQ₁_irr hQ₁_inf hv₁_ne hp₁_in_K₁
  let α : ℝ := (M₁⁻¹ *ᵥ p₁) 0
  let B₁ : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i j =>
    match i, j with
    | 0, 0 => α
    | 0, 1 => 0
    | 0, 2 => 0
    | 0, 3 => 1
    | ⟨i' + 1, hi⟩, 0 => N₁_m ⟨i', by omega⟩ 0
    | ⟨i' + 1, hi⟩, 1 => N₁_m ⟨i', by omega⟩ 1
    | ⟨i' + 1, hi⟩, 2 => N₁_m ⟨i', by omega⟩ 2
    | ⟨i' + 1, hi⟩, 3 => 0
  have hB₁_det : B₁.det ≠ 0 := by
    have hd : B₁.det = -N₁_m.det := by
      rw [Matrix.det_succ_row_zero]
      simp only [Fin.sum_univ_four, B₁, Matrix.of_apply, Matrix.det_fin_three,
        Matrix.submatrix_apply, Fin.succAbove]
      norm_num
    rw [hd]; exact neg_ne_zero.mpr hN₁_det
  let M_coord : Matrix (Fin 4) (Fin 4) ℝ := M₁ * B₁
  have hMcoord_det : M_coord.det ≠ 0 := by rw [Matrix.det_mul]; exact mul_ne_zero hM₁_det hB₁_det
  have hB₁_mv (z : Space) : B₁ *ᵥ z =
      Fin.cons (α * z 0 + z 3) (N₁_m *ᵥ ![z 0, z 1, z 2]) := by
    ext i; refine Fin.cases (by simp [B₁, Matrix.mulVec, dotProduct, Fin.sum_univ_four]) (fun j => ?_) i
    simp only [Fin.cons_succ]
    fin_cases j <;> simp [B₁, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three]
  have hMcoord_e0 : M_coord *ᵥ ![1, 0, 0, 0] = p₁ := by
    dsimp only [M_coord]; rw [← Matrix.mulVec_mulVec]
    have h1 : B₁ *ᵥ ![1, 0, 0, 0] = M₁⁻¹ *ᵥ p₁ := by
      rw [hB₁_mv]; ext i; refine Fin.cases (by simp [α]) (fun j => ?_) i
      have hcol : N₁_m j 0 = v₁ j := congrFun hN₁_col0 j
      simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_three, v₁] using hcol
    rw [h1, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M₁ (isUnit_iff_ne_zero.mpr hM₁_det), Matrix.one_mulVec]
  have hMcoord_e3 : M_coord *ᵥ ![0, 0, 0, 1] = p₀ := by
    dsimp only [M_coord]; rw [← Matrix.mulVec_mulVec]
    have h1 : B₁ *ᵥ ![0, 0, 0, 1] = ![1, 0, 0, 0] := by
      rw [hB₁_mv]; ext i; refine Fin.cases (by simp) (fun j => ?_) i
      simp only [Fin.cons_succ]
      fin_cases j <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three]
    rw [h1]; ext i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four, ← hM₁_col0]
  have hK₁_coord (z : Space) :
      MvPolynomial.eval (fun j : Fin 3 => (M₁⁻¹ *ᵥ (M_coord *ᵥ z)) j.succ) Q₁ =
        c₁ * (z 0 * z 2 - z 1 ^ 2) := by
    dsimp only [M_coord]
    rw [Matrix.mulVec_mulVec, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul M₁ (isUnit_iff_ne_zero.mpr hM₁_det),
      Matrix.one_mul]
    have hsucc : (fun j : Fin 3 => (B₁ *ᵥ z) j.succ) = N₁_m *ᵥ ![z 0, z 1, z 2] :=
      funext fun j => by rw [hB₁_mv]; exact Fin.cons_succ _ _ j
    rw [hsucc, ← eval_linPull, hQ₁_std]; simp
  let L : Matrix (Fin 4) (Fin 4) ℝ := M₂⁻¹ * M_coord
  have hL_det : L.det ≠ 0 := by
    rw [Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
    exact mul_ne_zero (inv_ne_zero hM₂_det) hMcoord_det
  have hL_col0 : L *ᵥ ![1, 0, 0, 0] = ![1, 0, 0, 0] := by
    dsimp only [L]; rw [← Matrix.mulVec_mulVec, hMcoord_e0]
    have hM2_e0 : M₂ *ᵥ (![1, 0, 0, 0] : Space) = p₁ := by
      ext i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four, ← hM₂_col0]
    rw [← hM2_e0, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul M₂ (isUnit_iff_ne_zero.mpr hM₂_det), Matrix.one_mulVec]
  have hL_i0 : ∀ i : Fin 4, L i 0 = if i = 0 then 1 else 0 := fun i => by
    have hi := congrFun hL_col0 i
    simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val, mul_one, mul_zero, add_zero] at hi
    fin_cases i <;> simpa using hi
  let L3 : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun i j => L i.succ j.succ
  have hL3_det : L3.det ≠ 0 := by
    have hd : L.det = L3.det := by
      rw [Matrix.det_succ_column_zero]
      simp only [Fin.sum_univ_four, hL_i0]
      simp [L3]; rfl
    rwa [← hd]
  let R : MvPolynomial (Fin 3) ℝ := linPull L3 Q₂
  have hR_hom : R.IsHomogeneous 2 := linPull_isHomogeneous L3 hQ₂_hom
  have hR_irr : Irreducible R := irreducible_linPull hL3_det hQ₂_irr
  have hK₂_coord (z : Space) :
      MvPolynomial.eval (fun j : Fin 3 => (M₂⁻¹ *ᵥ (M_coord *ᵥ z)) j.succ) Q₂ =
        MvPolynomial.eval ![z 1, z 2, z 3] R := by
    rw [eval_linPull]; refine congrArg (fun u => MvPolynomial.eval u Q₂) (funext fun j => ?_)
    rw [Matrix.mulVec_mulVec]
    change (L *ᵥ z) j.succ = (L3 *ᵥ ![z 1, z 2, z 3]) j
    simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three, L3, Matrix.of_apply,
      hL_i0 j.succ, Fin.succ_ne_zero, ↓reduceIte, zero_mul, zero_add]
    rfl
  have hR_001 : MvPolynomial.eval ![0, 0, 1] R = 0 := by
    have h := hK₂_coord ![0, 0, 0, 1]
    rw [hMcoord_e3, hp₀_in_K₂] at h
    simpa using h.symm
  obtain ⟨c, d, a, e, b, c22, hR_eq⟩ := hom2_mvPoly3_decomp R hR_hom
  have hc22 : c22 = 0 := by
    have h := hR_001; rw [hR_eq] at h; simp at h; exact h
  have hR_clean : R = MvPolynomial.C a * MvPolynomial.X 0 * MvPolynomial.X 2 +
      MvPolynomial.C b * MvPolynomial.X 1 * MvPolynomial.X 2 +
      MvPolynomial.C c * MvPolynomial.X 0 ^ 2 +
      MvPolynomial.C d * MvPolynomial.X 0 * MvPolynomial.X 1 +
      MvPolynomial.C e * MvPolynomial.X 1 ^ 2 := by
    rw [hR_eq, hc22]; simp; ring
  have hR_ev (z : Space) : MvPolynomial.eval ![z 1, z 2, z 3] R =
      a * z 1 * z 3 + b * z 2 * z 3 + c * z 1 ^ 2 + d * z 1 * z 2 + e * z 2 ^ 2 := by
    rw [hR_clean]
    simp only [map_add, map_mul, map_pow, MvPolynomial.eval_C, MvPolynomial.eval_X,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
  let Sig2 : Set Space := {z : Space | M_coord *ᵥ z ∈ Sig}
  have hSig2_inf : ¬ HasFiniteRayCoverM Sig2 := fun h => hSig_inf <| by
    have hEq : (fun z => M_coord *ᵥ z) '' Sig2 = Sig := by
      ext y; constructor
      · rintro ⟨z, hz, rfl⟩; exact hz
      · intro hy; exact ⟨M_coord⁻¹ *ᵥ y, by simp [Sig2, Matrix.mulVec_mulVec,
          Matrix.mul_nonsing_inv M_coord (isUnit_iff_ne_zero.mpr hMcoord_det), hy], by
          simp [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M_coord (isUnit_iff_ne_zero.mpr hMcoord_det)]⟩
    rw [← hEq]; exact (hasFiniteRayCoverM_image_mulVec hMcoord_det).mpr h
  have hSig2_noncopl : ∀ h : Space →ₗ[ℝ] ℝ, h ≠ 0 → HasFiniteRayCoverM (Sig2 ∩ {z : Space | h z = 0}) := by
    intro h hh
    let h' : Space →ₗ[ℝ] ℝ := h.comp M_coord⁻¹.mulVecLin
    have hh' : h' ≠ 0 := fun h0 => hh <| LinearMap.ext fun z => by
      have := congrArg (fun f : Space →ₗ[ℝ] ℝ => f (M_coord *ᵥ z)) h0
      simpa [h', Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul M_coord (isUnit_iff_ne_zero.mpr hMcoord_det)] using this
    have hcov := hSig_noncopl h' hh'
    have hEq : (fun z => M_coord *ᵥ z) '' (Sig2 ∩ {z : Space | h z = 0}) = Sig ∩ {y : Space | h' y = 0} := by
      ext y; constructor
      · rintro ⟨z, ⟨hzS, hzh⟩, rfl⟩
        exact ⟨hzS, by simpa [h', Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul M_coord (isUnit_iff_ne_zero.mpr hMcoord_det)] using hzh⟩
      · rintro ⟨hyS, hyh⟩
        exact ⟨M_coord⁻¹ *ᵥ y, ⟨by simp [Sig2, Matrix.mulVec_mulVec,
            Matrix.mul_nonsing_inv M_coord (isUnit_iff_ne_zero.mpr hMcoord_det), hyS], hyh⟩,
          by simp [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M_coord (isUnit_iff_ne_zero.mpr hMcoord_det)]⟩
    rw [← hEq] at hcov; exact (hasFiniteRayCoverM_image_mulVec hMcoord_det).mp hcov
  have hSig2_out1 : HasFiniteRayCoverM {z : Space | z ∈ Sig2 ∧ z 0 * z 2 - z 1 ^ 2 ≠ 0} := by
    have hEq : (fun z => M_coord *ᵥ z) '' {z : Space | z ∈ Sig2 ∧ z 0 * z 2 - z 1 ^ 2 ≠ 0} =
        {y : Space | y ∈ Sig ∧ MvPolynomial.eval (fun j : Fin 3 => (M₁⁻¹ *ᵥ y) j.succ) Q₁ ≠ 0} := by
      ext y; constructor
      · rintro ⟨z, ⟨hzS, hzQ⟩, rfl⟩
        exact ⟨hzS, by rw [hK₁_coord]; exact mul_ne_zero hc₁_ne hzQ⟩
      · rintro ⟨hyS, hyQ⟩
        refine ⟨M_coord⁻¹ *ᵥ y, ⟨by simp [Sig2, Matrix.mulVec_mulVec,
            Matrix.mul_nonsing_inv M_coord (isUnit_iff_ne_zero.mpr hMcoord_det), hyS], fun h0 => hyQ ?_⟩,
          by simp [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M_coord (isUnit_iff_ne_zero.mpr hMcoord_det)]⟩
        have hMy : M_coord *ᵥ (M_coord⁻¹ *ᵥ y) = y := by
          rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M_coord (isUnit_iff_ne_zero.mpr hMcoord_det), Matrix.one_mulVec]
        have h1 := hK₁_coord (M_coord⁻¹ *ᵥ y)
        rw [hMy, h0, mul_zero] at h1
        exact h1
    rw [← hEq] at hOut₁; exact (hasFiniteRayCoverM_image_mulVec hMcoord_det).mp hOut₁
  have hSig2_out2 : HasFiniteRayCoverM {z : Space | z ∈ Sig2 ∧
      a * z 1 * z 3 + b * z 2 * z 3 + c * z 1 ^ 2 + d * z 1 * z 2 + e * z 2 ^ 2 ≠ 0} := by
    have hEq : (fun z => M_coord *ᵥ z) '' {z : Space | z ∈ Sig2 ∧
          a * z 1 * z 3 + b * z 2 * z 3 + c * z 1 ^ 2 + d * z 1 * z 2 + e * z 2 ^ 2 ≠ 0} =
        {y : Space | y ∈ Sig ∧ MvPolynomial.eval (fun j : Fin 3 => (M₂⁻¹ *ᵥ y) j.succ) Q₂ ≠ 0} := by
      ext y; constructor
      · rintro ⟨z, ⟨hzS, hzR⟩, rfl⟩; exact ⟨hzS, by rw [hK₂_coord, hR_ev]; exact hzR⟩
      · rintro ⟨hyS, hyQ⟩
        refine ⟨M_coord⁻¹ *ᵥ y, ⟨by simp [Sig2, Matrix.mulVec_mulVec,
            Matrix.mul_nonsing_inv M_coord (isUnit_iff_ne_zero.mpr hMcoord_det), hyS], fun h0 => hyQ ?_⟩,
          by simp [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M_coord (isUnit_iff_ne_zero.mpr hMcoord_det)]⟩
        have hMy : M_coord *ᵥ (M_coord⁻¹ *ᵥ y) = y := by
          rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M_coord (isUnit_iff_ne_zero.mpr hMcoord_det), Matrix.one_mulVec]
        have h1 := hK₂_coord (M_coord⁻¹ *ᵥ y)
        rw [hMy, hR_ev] at h1
        rw [h1]; exact h0
    rw [← hEq] at hOut₂; exact (hasFiniteRayCoverM_image_mulVec hMcoord_det).mp hOut₂
  have ha_ne : a ≠ 0 := by
    intro ha0
    have hbcde : b ≠ 0 ∨ c ≠ 0 ∨ d ≠ 0 ∨ e ≠ 0 := by
      by_contra h; push Not at h; apply hR_irr.ne_zero
      rw [hR_clean, ha0, h.1, h.2.1, h.2.2.1, h.2.2.2]; simp
    let h_pl : Space →ₗ[ℝ] ℝ :=
      { toFun := fun z => c * z 0 + d * z 1 + e * z 2 + b * z 3
        map_add' := fun x y => by simp only [Pi.add_apply]; ring
        map_smul' := fun r x => by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring }
    have hh_pl_ne : h_pl ≠ 0 := fun h0 => by
      have hc0 : c = 0 := by simpa [h_pl] using congrArg (fun f : Space →ₗ[ℝ] ℝ => f ![1, 0, 0, 0]) h0
      have hd0 : d = 0 := by simpa [h_pl] using congrArg (fun f : Space →ₗ[ℝ] ℝ => f ![0, 1, 0, 0]) h0
      have he0 : e = 0 := by simpa [h_pl] using congrArg (fun f : Space →ₗ[ℝ] ℝ => f ![0, 0, 1, 0]) h0
      have hb0 : b = 0 := by simpa [h_pl] using congrArg (fun f : Space →ₗ[ℝ] ℝ => f ![0, 0, 0, 1]) h0
      rcases hbcde with h | h | h | h <;> contradiction
    have hcov_z2 := hSig2_noncopl (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) (2 : Fin 4)) (fun h0 =>
      (one_ne_zero : (1 : ℝ) ≠ 0) (by simpa using congrArg (fun f : Space →ₗ[ℝ] ℝ => f ![0, 0, 1, 0]) h0))
    have hcov_pl := hSig2_noncopl h_pl hh_pl_ne
    apply hSig2_inf
    refine hasFiniteRayCoverM_mono ?_
      (hasFiniteRayCoverM_union (hasFiniteRayCoverM_union hSig2_out1 hSig2_out2)
        (hasFiniteRayCoverM_union hcov_z2 hcov_pl))
    intro z hzS
    by_cases h1 : z 0 * z 2 - z 1 ^ 2 ≠ 0
    · exact Or.inl (Or.inl ⟨hzS, h1⟩)
    · by_cases h2 : a * z 1 * z 3 + b * z 2 * z 3 + c * z 1 ^ 2 + d * z 1 * z 2 + e * z 2 ^ 2 ≠ 0
      · exact Or.inl (Or.inr ⟨hzS, h2⟩)
      · push Not at h1 h2; right
        rw [ha0] at h2
        have hfac : z 2 * (c * z 0 + d * z 1 + e * z 2 + b * z 3) = 0 := by linear_combination h2 + c * h1
        rcases mul_eq_zero.mp hfac with hz2 | hpl0
        · exact Or.inl ⟨hzS, hz2⟩
        · exact Or.inr ⟨hzS, hpl0⟩
  have hdisc_ne : b ^ 2 * c - a * b * d + a ^ 2 * e ≠ 0 := by
    intro h0
    let L1 : MvPolynomial (Fin 3) ℝ := MvPolynomial.C a * MvPolynomial.X 0 + MvPolynomial.C b * MvPolynomial.X 1
    let L2 : MvPolynomial (Fin 3) ℝ := MvPolynomial.C (a ^ 2) * MvPolynomial.X 2 +
      MvPolynomial.C (a * c) * MvPolynomial.X 0 + MvPolynomial.C (a * d - b * c) * MvPolynomial.X 1
    have hfac : R = (MvPolynomial.C (a ^ 2)⁻¹ * L1) * L2 := by
      have ha2 : a ^ 2 ≠ 0 := pow_ne_zero 2 ha_ne
      have he_eq : a ^ 2 * e = a * b * d - b ^ 2 * c := by linarith
      have hprod : MvPolynomial.C (a ^ 2) * R = L1 * L2 := by
        rw [hR_clean]; dsimp only [L1, L2]
        have hCe : (MvPolynomial.C (a ^ 2 * e) : MvPolynomial (Fin 3) ℝ) = MvPolynomial.C (a * b * d - b ^ 2 * c) :=
          congrArg MvPolynomial.C he_eq
        simp only [map_mul, map_pow, map_sub] at hCe ⊢
        linear_combination hCe * MvPolynomial.X (1 : Fin 3) ^ 2
      calc R = MvPolynomial.C (a ^ 2)⁻¹ * (MvPolynomial.C (a ^ 2) * R) := by
            rw [← mul_assoc, ← map_mul, inv_mul_cancel₀ ha2, map_one, one_mul]
        _ = MvPolynomial.C (a ^ 2)⁻¹ * (L1 * L2) := by rw [hprod]
        _ = _ := by ring
    have hL1_hom : L1.IsHomogeneous 1 :=
      MvPolynomial.IsHomogeneous.add
        (by simpa using (MvPolynomial.isHomogeneous_C (Fin 3) a).mul (MvPolynomial.isHomogeneous_X ℝ 0))
        (by simpa using (MvPolynomial.isHomogeneous_C (Fin 3) b).mul (MvPolynomial.isHomogeneous_X ℝ 1))
    have hL2_hom : L2.IsHomogeneous 1 :=
      MvPolynomial.IsHomogeneous.add
        (MvPolynomial.IsHomogeneous.add
          (by simpa only [zero_add] using (MvPolynomial.isHomogeneous_C (Fin 3) (a ^ 2)).mul (MvPolynomial.isHomogeneous_X ℝ 2))
          (by simpa using (MvPolynomial.isHomogeneous_C (Fin 3) (a * c)).mul (MvPolynomial.isHomogeneous_X ℝ 0)))
        (by simpa using (MvPolynomial.isHomogeneous_C (Fin 3) (a * d - b * c)).mul (MvPolynomial.isHomogeneous_X ℝ 1))
    have hF1_hom : (MvPolynomial.C (a ^ 2)⁻¹ * L1).IsHomogeneous 1 := by
      simpa using (MvPolynomial.isHomogeneous_C (Fin 3) (a ^ 2)⁻¹).mul hL1_hom
    rcases hR_irr.isUnit_or_isUnit hfac with hu | hu
    · exact not_isUnit_of_hom_pos hF1_hom (by decide) hu
    · exact not_isUnit_of_hom_pos hL2_hom (by decide) hu
  exact ⟨M_coord, a, b, c, d, e, hMcoord_det, ha_ne, hdisc_ne, hSig2_inf, hSig2_noncopl, hSig2_out1, hSig2_out2⟩

/-- **Non-coplanar infinite singular set ⇒ twisted cubic singularity:**
Given a `ℂ`-irreducible non-conical homogeneous quartic `F` and a scale-invariant non-coplanar
infinite singular set `Sig`, there exists an invertible `4 × 4` matrix `M` such that
`linPull M F` is singular along the entire twisted cubic `s ↦ ![1, s, s², s³]`. -/
private theorem twisted_cubic_of_noncoplanar_infinite_singular
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4)
    (hF_irr : Irreducible F) (hF_irrC : Irreducible (F.map Complex.ofRealHom))
    (hF_notcone : ∀ v : Space, v ≠ 0 →
      ∃ (x : Space) (s : ℝ), MvPolynomial.eval (x + s • v) F ≠ MvPolynomial.eval x F)
    (Sig : Set Space)
    (hSig_sing : ∀ x ∈ Sig, MvPolynomial.eval x F = 0 ∧
      fderiv ℝ (fun y => MvPolynomial.eval y F) x = 0)
    (hSig_inf : ¬ HasFiniteRayCoverM Sig)
    (hSig_noncopl : ∀ h : Space →ₗ[ℝ] ℝ, h ≠ 0 → HasFiniteRayCoverM (Sig ∩ {x : Space | h x = 0}))
    (hSig_scale : ∀ c : ℝ, c ≠ 0 → ∀ x ∈ Sig, c • x ∈ Sig) :
    ∃ M : Matrix (Fin 4) (Fin 4) ℝ, M.det ≠ 0 ∧
      ∀ (s : ℝ) (i : Fin 4),
        MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] (MvPolynomial.pderiv i (linPull M F)) = 0 := by
  classical
  obtain ⟨p₀, p₁, M₁, M₂, Q₁, Q₂, hp₁_not_prop, hM₁_det, hM₁_col0, hQ₁_hom, hQ₁_irr, hQ₁_inf,
      hp₁_in_K₁, hOut₁, hM₂_det, hM₂_col0, hQ₂_hom, hQ₂_irr, hp₀_in_K₂, hOut₂⟩ :=
    exists_two_intersecting_cones_of_noncoplanar_singular F hF_hom hF_irr hF_irrC hF_notcone
      Sig hSig_sing hSig_inf hSig_noncopl hSig_scale
  obtain ⟨M_coord, a, b, c, d, e, hMcoord_det, ha_ne, hdisc_ne, hSig2_inf, hSig2_noncopl,
      hSig2_out1, hSig2_out2⟩ :=
    standardize_two_cones_to_twisted_cubic_coords Sig hSig_inf hSig_noncopl p₀ p₁ M₁ M₂ Q₁ Q₂
      hp₁_not_prop hM₁_det hM₁_col0 hQ₁_hom hQ₁_irr hQ₁_inf hp₁_in_K₁ hOut₁
      hM₂_det hM₂_col0 hQ₂_hom hQ₂_irr hp₀_in_K₂ hOut₂
  let Sig2 : Set Space := {z : Space | M_coord *ᵥ z ∈ Sig}
  let M_tc : Matrix (Fin 4) (Fin 4) ℝ :=
    !![a, b, 0, 0;
       0, a, b, 0;
       0, 0, a, b;
       0, -c, -d, -e]
  have hMtc_det : M_tc.det ≠ 0 := by
    have hd : M_tc.det = -a * (b ^ 2 * c - a * b * d + a ^ 2 * e) := by
      rw [Matrix.det_succ_column_zero]
      simp only [Fin.sum_univ_four, M_tc, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      norm_num; ring
    rw [hd]; exact mul_ne_zero (neg_ne_zero.mpr ha_ne) hdisc_ne
  let M_full : Matrix (Fin 4) (Fin 4) ℝ := M_coord * M_tc
  have hMfull_det : M_full.det ≠ 0 := by rw [Matrix.det_mul]; exact mul_ne_zero hMcoord_det hMtc_det
  refine ⟨M_full, hMfull_det, fun s i => ?_⟩
  let h_ab : Space →ₗ[ℝ] ℝ :=
    { toFun := fun z => a * z 0 + b * z 1
      map_add' := fun x y => by simp only [Pi.add_apply]; ring
      map_smul' := fun r x => by simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring }
  have hh_ab_ne : h_ab ≠ 0 := fun h0 => ha_ne (by simpa [h_ab] using congrArg (fun f : Space →ₗ[ℝ] ℝ => f ![1, 0, 0, 0]) h0)
  let Good : Set Space := {z : Space | z ∈ Sig2 ∧ z 0 * z 2 - z 1 ^ 2 = 0 ∧
    a * z 1 * z 3 + b * z 2 * z 3 + c * z 1 ^ 2 + d * z 1 * z 2 + e * z 2 ^ 2 = 0 ∧
    z 0 ≠ 0 ∧ z 1 ≠ 0 ∧ a * z 0 + b * z 1 ≠ 0}
  have hGood_inf : ¬ HasFiniteRayCoverM Good := fun hfin => hSig2_inf <| by
    have hcov0 := hSig2_noncopl (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) (0 : Fin 4)) (fun h0 =>
      (one_ne_zero : (1 : ℝ) ≠ 0) (by simpa using congrArg (fun f : Space →ₗ[ℝ] ℝ => f ![1, 0, 0, 0]) h0))
    have hcov1 := hSig2_noncopl (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) (1 : Fin 4)) (fun h0 =>
      (one_ne_zero : (1 : ℝ) ≠ 0) (by simpa using congrArg (fun f : Space →ₗ[ℝ] ℝ => f ![0, 1, 0, 0]) h0))
    have hcovab := hSig2_noncopl h_ab hh_ab_ne
    refine hasFiniteRayCoverM_mono ?_
      (hasFiniteRayCoverM_union (hasFiniteRayCoverM_union hSig2_out1 hSig2_out2)
        (hasFiniteRayCoverM_union (hasFiniteRayCoverM_union hcov0 hcov1)
          (hasFiniteRayCoverM_union hcovab hfin)))
    intro z hzS
    by_cases h1 : z 0 * z 2 - z 1 ^ 2 ≠ 0
    · exact Or.inl (Or.inl ⟨hzS, h1⟩)
    · by_cases h2 : a * z 1 * z 3 + b * z 2 * z 3 + c * z 1 ^ 2 + d * z 1 * z 2 + e * z 2 ^ 2 ≠ 0
      · exact Or.inl (Or.inr ⟨hzS, h2⟩)
      · by_cases hz0 : z 0 = 0
        · exact Or.inr (Or.inl (Or.inl ⟨hzS, hz0⟩))
        · by_cases hz1 : z 1 = 0
          · exact Or.inr (Or.inl (Or.inr ⟨hzS, hz1⟩))
          · by_cases hab : a * z 0 + b * z 1 = 0
            · exact Or.inr (Or.inr (Or.inl ⟨hzS, hab⟩))
            · push Not at h1 h2
              exact Or.inr (Or.inr (Or.inr ⟨hzS, h1, h2, hz0, hz1, hab⟩))
  have hGood_param : ∀ z ∈ Good, ∃ (s lam : ℝ), lam ≠ 0 ∧ z = lam • (M_tc *ᵥ ![1, s, s ^ 2, s ^ 3]) := by
    intro z ⟨_, hK1, hK2, hz0, hz1, hab⟩
    let s : ℝ := z 1 / z 0
    have hs_ne : s ≠ 0 := div_ne_zero hz1 hz0
    have hab_s : a + b * s ≠ 0 := by
      have : a + b * s = (a * z 0 + b * z 1) / z 0 := by dsimp [s]; field_simp [hz0]
      rw [this]; exact div_ne_zero hab hz0
    let lam : ℝ := z 0 / (a + b * s)
    have hlam_ne : lam ≠ 0 := div_ne_zero hz0 hab_s
    refine ⟨s, lam, hlam_ne, ?_⟩
    have hz1_eq : z 1 = s * z 0 := by dsimp [s]; field_simp [hz0]
    have hz2_eq : z 2 = s ^ 2 * z 0 := by
      have : z 0 * z 2 = (s * z 0) ^ 2 := by rw [← hz1_eq]; linarith
      have : z 0 * (z 2 - s ^ 2 * z 0) = 0 := by linear_combination this
      exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left hz0)
    have hlam_eq : (a + b * s) * lam = z 0 := mul_div_cancel₀ _ hab_s
    have hz3_eq : z 3 = lam * (-c * s - d * s ^ 2 - e * s ^ 3) := by
      rw [hz1_eq, hz2_eq] at hK2
      have hden : s * z 0 * (a + b * s) ≠ 0 := mul_ne_zero (mul_ne_zero hs_ne hz0) hab_s
      have h0 : s * z 0 * (a + b * s) * (z 3 - lam * (-c * s - d * s ^ 2 - e * s ^ 3)) = 0 := by
        linear_combination hK2 - s * z 0 * (-c * s - d * s ^ 2 - e * s ^ 3) * hlam_eq
      exact sub_eq_zero.mp ((mul_eq_zero.mp h0).resolve_left hden)
    ext k
    match k with
    | ⟨0, _⟩ =>
      change z 0 = lam * (M_tc *ᵥ ![1, s, s ^ 2, s ^ 3]) 0
      simp only [M_tc, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      linear_combination -hlam_eq
    | ⟨1, _⟩ =>
      change z 1 = lam * (M_tc *ᵥ ![1, s, s ^ 2, s ^ 3]) 1
      simp only [M_tc, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      rw [hz1_eq]; linear_combination -s * hlam_eq
    | ⟨2, _⟩ =>
      change z 2 = lam * (M_tc *ᵥ ![1, s, s ^ 2, s ^ 3]) 2
      simp only [M_tc, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      rw [hz2_eq]; linear_combination -s ^ 2 * hlam_eq
    | ⟨3, _⟩ =>
      change z 3 = lam * (M_tc *ᵥ ![1, s, s ^ 2, s ^ 3]) 3
      simp only [M_tc, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      rw [hz3_eq]; ring
  let q : Polynomial ℝ := MvPolynomial.aeval ![1, Polynomial.X, Polynomial.X ^ 2, Polynomial.X ^ 3]
    (MvPolynomial.pderiv i (linPull M_full F))
  have hq_ev (t : ℝ) : q.eval t = MvPolynomial.eval ![1, t, t ^ 2, t ^ 3] (MvPolynomial.pderiv i (linPull M_full F)) := by
    have hgen (P4 : MvPolynomial (Fin 4) ℝ) :
        (MvPolynomial.aeval ![1, Polynomial.X, Polynomial.X ^ 2, Polynomial.X ^ 3] P4).eval t =
        MvPolynomial.eval ![1, t, t ^ 2, t ^ 3] P4 := by
      induction P4 using MvPolynomial.induction_on with
      | C r => simp
      | add f g hf hg => rw [map_add, Polynomial.eval_add, map_add, hf, hg]
      | mul_X f j hf => rw [map_mul, Polynomial.eval_mul, map_mul, hf]; congr 1; fin_cases j <;> simp
    exact hgen (MvPolynomial.pderiv i (linPull M_full F))
  have hq0 : q = 0 := by
    by_contra hq_ne
    apply hGood_inf
    refine ⟨q.roots.toFinset.image (fun t => M_tc *ᵥ ![1, t, t ^ 2, t ^ 3]), fun z hz _ => ?_⟩
    obtain ⟨t, lam, hlam, hz_eq⟩ := hGood_param z hz
    have ht_root : q.eval t = 0 := by
      rw [hq_ev]
      have hfd_z : fderiv ℝ (fun y => MvPolynomial.eval y F) (M_coord *ᵥ z) = 0 := (hSig_sing _ hz.1).2
      have hfd_tc : fderiv ℝ (fun y => MvPolynomial.eval y (linPull M_full F)) (lam • ![1, t, t ^ 2, t ^ 3]) = 0 := by
        rw [fderiv_eval_linPull_eq_zero_iff hMfull_det F]
        have hvec : M_full *ᵥ (lam • ![1, t, t ^ 2, t ^ 3]) = M_coord *ᵥ z := by
          dsimp only [M_full]; rw [Matrix.mulVec_smul, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_smul, ← hz_eq]
        rw [hvec]; exact hfd_z
      have hpd := (fderiv_eval_eq_zero_iff_pderiv (linPull M_full F) _).mp hfd_tc i
      have hpd_hom : (MvPolynomial.pderiv i (linPull M_full F)).IsHomogeneous 3 :=
        isHomogeneous_pderiv_m (linPull_isHomogeneous M_full hF_hom) i
      rw [hpd_hom.eval_smul] at hpd
      exact (mul_eq_zero.mp hpd).resolve_left (pow_ne_zero 3 hlam)
    exact ⟨M_tc *ᵥ ![1, t, t ^ 2, t ^ 3], Finset.mem_image.mpr
      ⟨t, Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hq_ne).mpr ht_root), rfl⟩, lam, hz_eq⟩
  rw [← hq_ev, hq0, Polynomial.eval_zero]

/-! ### Section 5.3: Twisted Cubic Quartic Characterization -/

private def tcQ0 : MvPolynomial (Fin 4) ℝ := MvPolynomial.X 0 * MvPolynomial.X 2 - MvPolynomial.X 1 ^ 2
private def tcQ1 : MvPolynomial (Fin 4) ℝ := MvPolynomial.X 0 * MvPolynomial.X 3 - MvPolynomial.X 1 * MvPolynomial.X 2
private def tcQ2 : MvPolynomial (Fin 4) ℝ := MvPolynomial.X 1 * MvPolynomial.X 3 - MvPolynomial.X 2 ^ 2

private def isRed2 (P : MvPolynomial (Fin 4) ℝ) : Prop :=
  ∃ c : Fin 7 → ℝ, P =
    MvPolynomial.C (c 0) * MvPolynomial.X 0 ^ 2 +
    MvPolynomial.C (c 1) * MvPolynomial.X 0 * MvPolynomial.X 1 +
    MvPolynomial.C (c 2) * MvPolynomial.X 0 * MvPolynomial.X 2 +
    MvPolynomial.C (c 3) * MvPolynomial.X 0 * MvPolynomial.X 3 +
    MvPolynomial.C (c 4) * MvPolynomial.X 1 * MvPolynomial.X 3 +
    MvPolynomial.C (c 5) * MvPolynomial.X 2 * MvPolynomial.X 3 +
    MvPolynomial.C (c 6) * MvPolynomial.X 3 ^ 2

private def isRed4 (P : MvPolynomial (Fin 4) ℝ) : Prop :=
  ∃ c : Fin 13 → ℝ, P =
    MvPolynomial.C (c 0) * MvPolynomial.X 0 ^ 4 +
    MvPolynomial.C (c 1) * MvPolynomial.X 0 ^ 3 * MvPolynomial.X 1 +
    MvPolynomial.C (c 2) * MvPolynomial.X 0 ^ 3 * MvPolynomial.X 2 +
    MvPolynomial.C (c 3) * MvPolynomial.X 0 ^ 3 * MvPolynomial.X 3 +
    MvPolynomial.C (c 4) * MvPolynomial.X 0 ^ 2 * MvPolynomial.X 1 * MvPolynomial.X 3 +
    MvPolynomial.C (c 5) * MvPolynomial.X 0 ^ 2 * MvPolynomial.X 2 * MvPolynomial.X 3 +
    MvPolynomial.C (c 6) * MvPolynomial.X 0 ^ 2 * MvPolynomial.X 3 ^ 2 +
    MvPolynomial.C (c 7) * MvPolynomial.X 0 * MvPolynomial.X 1 * MvPolynomial.X 3 ^ 2 +
    MvPolynomial.C (c 8) * MvPolynomial.X 0 * MvPolynomial.X 2 * MvPolynomial.X 3 ^ 2 +
    MvPolynomial.C (c 9) * MvPolynomial.X 0 * MvPolynomial.X 3 ^ 3 +
    MvPolynomial.C (c 10) * MvPolynomial.X 1 * MvPolynomial.X 3 ^ 3 +
    MvPolynomial.C (c 11) * MvPolynomial.X 2 * MvPolynomial.X 3 ^ 3 +
    MvPolynomial.C (c 12) * MvPolynomial.X 3 ^ 4

private def isQuadQ (P : MvPolynomial (Fin 4) ℝ) : Prop :=
  ∃ a00 a01 a02 a11 a12 a22 : ℝ, P =
    MvPolynomial.C a00 * tcQ0 ^ 2 + MvPolynomial.C a01 * tcQ0 * tcQ1 +
    MvPolynomial.C a02 * tcQ0 * tcQ2 + MvPolynomial.C a11 * tcQ1 ^ 2 +
    MvPolynomial.C a12 * tcQ1 * tcQ2 + MvPolynomial.C a22 * tcQ2 ^ 2

private lemma isRed2_zero : isRed2 0 := ⟨fun _ => 0, by simp⟩
private lemma isRed2_add {P Q : MvPolynomial (Fin 4) ℝ} (hP : isRed2 P) (hQ : isRed2 Q) : isRed2 (P + Q) := by
  obtain ⟨a, rfl⟩ := hP; obtain ⟨b, rfl⟩ := hQ
  refine ⟨fun i => a i + b i, ?_⟩; simp only [map_add]; ring
private lemma isRed2_smul (r : ℝ) {P : MvPolynomial (Fin 4) ℝ} (hP : isRed2 P) : isRed2 (MvPolynomial.C r * P) := by
  obtain ⟨a, rfl⟩ := hP; refine ⟨fun i => r * a i, ?_⟩; simp only [map_mul]; ring
private lemma isRed4_zero : isRed4 0 := ⟨fun _ => 0, by simp⟩
private lemma isRed4_add {P Q : MvPolynomial (Fin 4) ℝ} (hP : isRed4 P) (hQ : isRed4 Q) : isRed4 (P + Q) := by
  obtain ⟨a, rfl⟩ := hP; obtain ⟨b, rfl⟩ := hQ
  refine ⟨fun i => a i + b i, ?_⟩; simp only [map_add]; ring
private lemma isRed4_smul (r : ℝ) {P : MvPolynomial (Fin 4) ℝ} (hP : isRed4 P) : isRed4 (MvPolynomial.C r * P) := by
  obtain ⟨a, rfl⟩ := hP; refine ⟨fun i => r * a i, ?_⟩; simp only [map_mul]; ring
private lemma isQuadQ_zero : isQuadQ 0 := ⟨0, 0, 0, 0, 0, 0, by simp⟩
private lemma isQuadQ_add {P Q : MvPolynomial (Fin 4) ℝ} (hP : isQuadQ P) (hQ : isQuadQ Q) : isQuadQ (P + Q) := by
  obtain ⟨a00, a01, a02, a11, a12, a22, rfl⟩ := hP
  obtain ⟨b00, b01, b02, b11, b12, b22, rfl⟩ := hQ
  refine ⟨a00 + b00, a01 + b01, a02 + b02, a11 + b11, a12 + b12, a22 + b22, ?_⟩
  simp only [map_add]; ring
private lemma isQuadQ_smul (r : ℝ) {P : MvPolynomial (Fin 4) ℝ} (hP : isQuadQ P) : isQuadQ (MvPolynomial.C r * P) := by
  obtain ⟨a00, a01, a02, a11, a12, a22, rfl⟩ := hP
  refine ⟨r * a00, r * a01, r * a02, r * a11, r * a12, r * a22, ?_⟩
  simp only [map_mul]; ring

private lemma monomial_eq_pow4 (d : Fin 4 →₀ ℕ) :
    MvPolynomial.monomial d (1 : ℝ) =
      MvPolynomial.X 0 ^ d 0 * MvPolynomial.X 1 ^ d 1 * MvPolynomial.X 2 ^ d 2 * MvPolynomial.X 3 ^ d 3 := by
  rw [MvPolynomial.monomial_eq, map_one, one_mul, Finsupp.prod]
  rw [Finset.prod_subset (Finset.subset_univ d.support) (fun i _ hi => by
    have h0 : d i = 0 := Finsupp.notMem_support_iff.mp hi; simp [h0])]
  rw [Fin.prod_univ_four]

private lemma monomial_hom2_reduce (d : Fin 4 →₀ ℕ) (hd : d 0 + d 1 + d 2 + d 3 = 2) :
    ∃ (q0 q1 q2 : ℝ) (R : MvPolynomial (Fin 4) ℝ),
      isRed2 R ∧
      MvPolynomial.monomial d (1 : ℝ) =
        MvPolynomial.C q0 * tcQ0 + MvPolynomial.C q1 * tcQ1 + MvPolynomial.C q2 * tcQ2 + R := by
  rw [monomial_eq_pow4]
  have h0_le : d 0 ≤ 2 := by omega
  interval_cases h0 : d 0
  · have h1_le : d 1 ≤ 2 := by omega
    interval_cases h1 : d 1
    · have h2_le : d 2 ≤ 2 := by omega
      interval_cases h2 : d 2
      · have h3 : d 3 = 2 := by omega
        rw [h3]; exact ⟨0, 0, 0, MvPolynomial.X 3 ^ 2, ⟨![0, 0, 0, 0, 0, 0, 1], by simp⟩, by simp⟩
      · have h3 : d 3 = 1 := by omega
        rw [h3]; exact ⟨0, 0, 0, MvPolynomial.X 2 * MvPolynomial.X 3, ⟨![0, 0, 0, 0, 0, 1, 0], by simp⟩, by simp⟩
      · have h3 : d 3 = 0 := by omega
        rw [h3]; exact ⟨0, 0, -1, MvPolynomial.X 1 * MvPolynomial.X 3, ⟨![0, 0, 0, 0, 1, 0, 0], by simp⟩, by simp [tcQ2]⟩
    · have h2_le : d 2 ≤ 1 := by omega
      interval_cases h2 : d 2
      · have h3 : d 3 = 1 := by omega
        rw [h3]; exact ⟨0, 0, 0, MvPolynomial.X 1 * MvPolynomial.X 3, ⟨![0, 0, 0, 0, 1, 0, 0], by simp⟩, by simp⟩
      · have h3 : d 3 = 0 := by omega
        rw [h3]; exact ⟨0, -1, 0, MvPolynomial.X 0 * MvPolynomial.X 3, ⟨![0, 0, 0, 1, 0, 0, 0], by simp⟩, by simp [tcQ1]⟩
    · have h2 : d 2 = 0 := by omega
      have h3 : d 3 = 0 := by omega
      rw [h2, h3]; exact ⟨-1, 0, 0, MvPolynomial.X 0 * MvPolynomial.X 2, ⟨![0, 0, 1, 0, 0, 0, 0], by simp⟩, by simp [tcQ0]⟩
  · have h1_le : d 1 ≤ 1 := by omega
    interval_cases h1 : d 1
    · have h2_le : d 2 ≤ 1 := by omega
      interval_cases h2 : d 2
      · have h3 : d 3 = 1 := by omega
        rw [h3]; exact ⟨0, 0, 0, MvPolynomial.X 0 * MvPolynomial.X 3, ⟨![0, 0, 0, 1, 0, 0, 0], by simp⟩, by simp⟩
      · have h3 : d 3 = 0 := by omega
        rw [h3]; exact ⟨0, 0, 0, MvPolynomial.X 0 * MvPolynomial.X 2, ⟨![0, 0, 1, 0, 0, 0, 0], by simp⟩, by simp⟩
    · have h2 : d 2 = 0 := by omega
      have h3 : d 3 = 0 := by omega
      rw [h2, h3]; exact ⟨0, 0, 0, MvPolynomial.X 0 * MvPolynomial.X 1, ⟨![0, 1, 0, 0, 0, 0, 0], by simp⟩, by simp⟩
  · have h1 : d 1 = 0 := by omega
    have h2 : d 2 = 0 := by omega
    have h3 : d 3 = 0 := by omega
    rw [h1, h2, h3]; exact ⟨0, 0, 0, MvPolynomial.X 0 ^ 2, ⟨![1, 0, 0, 0, 0, 0, 0], by simp⟩, by simp⟩

private lemma monomial_hom4_reduce (d : Fin 4 →₀ ℕ) (hd : d 0 + d 1 + d 2 + d 3 = 4) :
    ∃ (Pq R0 R1 R2 S : MvPolynomial (Fin 4) ℝ),
      isQuadQ Pq ∧ isRed2 R0 ∧ isRed2 R1 ∧ isRed2 R2 ∧ isRed4 S ∧
      MvPolynomial.monomial d (1 : ℝ) = Pq + tcQ0 * R0 + tcQ1 * R1 + tcQ2 * R2 + S := by
  have hstrong : ∀ k : ℕ, ∀ d : Fin 4 →₀ ℕ, d 1 + d 2 = k → d 0 + d 1 + d 2 + d 3 = 4 →
      ∃ (Pq R0 R1 R2 S : MvPolynomial (Fin 4) ℝ),
        isQuadQ Pq ∧ isRed2 R0 ∧ isRed2 R1 ∧ isRed2 R2 ∧ isRed4 S ∧
        MvPolynomial.monomial d (1 : ℝ) = Pq + tcQ0 * R0 + tcQ1 * R1 + tcQ2 * R2 + S := by
    intro k
    induction k using Nat.strong_induction_on with
    | ind k ih =>
      intro d hk hd4
      by_cases hk1 : d 1 + d 2 ≤ 1
      · refine ⟨0, 0, 0, 0, MvPolynomial.monomial d 1, isQuadQ_zero, isRed2_zero, isRed2_zero, isRed2_zero, ?_, by simp⟩
        rw [monomial_eq_pow4]
        have h1_le : d 1 ≤ 1 := by omega
        interval_cases h1 : d 1
        · have h2_le : d 2 ≤ 1 := by omega
          interval_cases h2 : d 2
          · have h0_le : d 0 ≤ 4 := by omega
            interval_cases h0 : d 0
            · have h3 : d 3 = 4 := by omega
              rw [h3]; exact ⟨![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1], by simp⟩
            · have h3 : d 3 = 3 := by omega
              rw [h3]; exact ⟨![0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0], by simp⟩
            · have h3 : d 3 = 2 := by omega
              rw [h3]; exact ⟨![0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0], by simp⟩
            · have h3 : d 3 = 1 := by omega
              rw [h3]; exact ⟨![0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0], by simp⟩
            · have h3 : d 3 = 0 := by omega
              rw [h3]; exact ⟨![1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], by simp⟩
          · have h0_le : d 0 ≤ 3 := by omega
            interval_cases h0 : d 0
            · have h3 : d 3 = 3 := by omega
              rw [h3]; exact ⟨![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0], by simp⟩
            · have h3 : d 3 = 2 := by omega
              rw [h3]; exact ⟨![0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0], by simp⟩
            · have h3 : d 3 = 1 := by omega
              rw [h3]; exact ⟨![0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0], by simp⟩
            · have h3 : d 3 = 0 := by omega
              rw [h3]; exact ⟨![0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], by simp⟩
        · have h2 : d 2 = 0 := by omega
          rw [h2]
          have h0_le : d 0 ≤ 3 := by omega
          interval_cases h0 : d 0
          · have h3 : d 3 = 3 := by omega
            rw [h3]; exact ⟨![0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0], by simp⟩
          · have h3 : d 3 = 2 := by omega
            rw [h3]; exact ⟨![0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0], by simp⟩
          · have h3 : d 3 = 1 := by omega
            rw [h3]; exact ⟨![0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0], by simp⟩
          · have h3 : d 3 = 0 := by omega
            rw [h3]; exact ⟨![0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], by simp⟩
      · by_cases hd1 : 2 ≤ d 1
        · let e : Fin 4 →₀ ℕ := d - Finsupp.single 1 2
          let d' : Fin 4 →₀ ℕ := e + Finsupp.single 0 1 + Finsupp.single 2 1
          have he2 : e 0 + e 1 + e 2 + e 3 = 2 := by simp [e]; omega
          have hd'4 : d' 0 + d' 1 + d' 2 + d' 3 = 4 := by simp [d', e]; omega
          have hd'k : d' 1 + d' 2 = k - 1 := by simp [d', e]; omega
          obtain ⟨Pq, R0, R1, R2, S, hPq, hR0, hR1, hR2, hS, hd'_eq⟩ := ih (k - 1) (by omega) d' hd'k hd'4
          obtain ⟨q0, q1, q2, Re, hRe, he_eq⟩ := monomial_hom2_reduce e he2
          have hstep : MvPolynomial.monomial d (1 : ℝ) =
              MvPolynomial.monomial d' 1 - tcQ0 * MvPolynomial.monomial e 1 := by
            rw [monomial_eq_pow4 d, monomial_eq_pow4 d', monomial_eq_pow4 e]
            have h0 : d' 0 = e 0 + 1 := by simp [d']
            have h1 : d 1 = e 1 + 2 := by simp [e]; omega
            have h2 : d' 2 = e 2 + 1 := by simp [d']
            have h0e : d 0 = e 0 := by simp [e]
            have h2e : d 2 = e 2 := by simp [e]
            have h3e : d 3 = e 3 := by simp [e]
            have h1d' : d' 1 = e 1 := by simp [d']
            have h3d' : d' 3 = e 3 := by simp [d']
            rw [h0, h1, h2, h0e, h2e, h3e, h1d', h3d', pow_succ, pow_succ, pow_add]
            dsimp only [tcQ0]; ring
          refine ⟨Pq + (MvPolynomial.C (-q0) * tcQ0 ^ 2 + MvPolynomial.C (-q1) * tcQ0 * tcQ1 +
              MvPolynomial.C (-q2) * tcQ0 * tcQ2), R0 + MvPolynomial.C (-1) * Re, R1, R2, S,
            isQuadQ_add hPq ⟨-q0, -q1, -q2, 0, 0, 0, by simp⟩,
            isRed2_add hR0 (isRed2_smul (-1) hRe), hR1, hR2, hS, ?_⟩
          rw [hstep, hd'_eq, he_eq]; simp only [map_neg, map_one]; ring
        · by_cases hd12 : 1 ≤ d 1 ∧ 1 ≤ d 2
          · let e : Fin 4 →₀ ℕ := d - Finsupp.single 1 1 - Finsupp.single 2 1
            let d' : Fin 4 →₀ ℕ := e + Finsupp.single 0 1 + Finsupp.single 3 1
            have he2 : e 0 + e 1 + e 2 + e 3 = 2 := by simp [e]; omega
            have hd'4 : d' 0 + d' 1 + d' 2 + d' 3 = 4 := by simp [d', e]; omega
            have hd'k : d' 1 + d' 2 = k - 2 := by simp [d', e]; omega
            obtain ⟨Pq, R0, R1, R2, S, hPq, hR0, hR1, hR2, hS, hd'_eq⟩ := ih (k - 2) (by omega) d' hd'k hd'4
            obtain ⟨q0, q1, q2, Re, hRe, he_eq⟩ := monomial_hom2_reduce e he2
            have hstep : MvPolynomial.monomial d (1 : ℝ) =
                MvPolynomial.monomial d' 1 - tcQ1 * MvPolynomial.monomial e 1 := by
              rw [monomial_eq_pow4 d, monomial_eq_pow4 d', monomial_eq_pow4 e]
              have h0 : d' 0 = e 0 + 1 := by simp [d']
              have h1 : d 1 = e 1 + 1 := by simp [e]; omega
              have h2 : d 2 = e 2 + 1 := by simp [e]; omega
              have h3 : d' 3 = e 3 + 1 := by simp [d']
              have h0e : d 0 = e 0 := by simp [e]
              have h3e : d 3 = e 3 := by simp [e]
              have h1d' : d' 1 = e 1 := by simp [d']
              have h2d' : d' 2 = e 2 := by simp [d']
              rw [h0, h1, h2, h3, h0e, h3e, h1d', h2d', pow_succ, pow_succ, pow_succ, pow_succ]
              dsimp only [tcQ1]; ring
            refine ⟨Pq + (MvPolynomial.C (-q0) * tcQ0 * tcQ1 + MvPolynomial.C (-q1) * tcQ1 ^ 2 +
                MvPolynomial.C (-q2) * tcQ1 * tcQ2), R0, R1 + MvPolynomial.C (-1) * Re, R2, S,
              isQuadQ_add hPq ⟨0, -q0, 0, -q1, -q2, 0, by simp⟩,
              hR0, isRed2_add hR1 (isRed2_smul (-1) hRe), hR2, hS, ?_⟩
            rw [hstep, hd'_eq, he_eq]; simp only [map_neg, map_one]; ring
          · have hd2 : 2 ≤ d 2 := by omega
            let e : Fin 4 →₀ ℕ := d - Finsupp.single 2 2
            let d' : Fin 4 →₀ ℕ := e + Finsupp.single 1 1 + Finsupp.single 3 1
            have he2 : e 0 + e 1 + e 2 + e 3 = 2 := by simp [e]; omega
            have hd'4 : d' 0 + d' 1 + d' 2 + d' 3 = 4 := by simp [d', e]; omega
            have hd'k : d' 1 + d' 2 = k - 1 := by simp [d', e]; omega
            obtain ⟨Pq, R0, R1, R2, S, hPq, hR0, hR1, hR2, hS, hd'_eq⟩ := ih (k - 1) (by omega) d' hd'k hd'4
            obtain ⟨q0, q1, q2, Re, hRe, he_eq⟩ := monomial_hom2_reduce e he2
            have hstep : MvPolynomial.monomial d (1 : ℝ) =
                MvPolynomial.monomial d' 1 - tcQ2 * MvPolynomial.monomial e 1 := by
              rw [monomial_eq_pow4 d, monomial_eq_pow4 d', monomial_eq_pow4 e]
              have h1 : d' 1 = e 1 + 1 := by simp [d']
              have h2 : d 2 = e 2 + 2 := by simp [e]; omega
              have h3 : d' 3 = e 3 + 1 := by simp [d']
              have h0e : d 0 = e 0 := by simp [e]
              have h1e : d 1 = e 1 := by simp [e]
              have h3e : d 3 = e 3 := by simp [e]
              have h0d' : d' 0 = e 0 := by simp [d']
              have h2d' : d' 2 = e 2 := by simp [d']
              rw [h1, h2, h3, h0e, h1e, h3e, h0d', h2d', pow_succ, pow_succ, pow_add]
              dsimp only [tcQ2]; ring
            refine ⟨Pq + (MvPolynomial.C (-q0) * tcQ0 * tcQ2 + MvPolynomial.C (-q1) * tcQ1 * tcQ2 +
                MvPolynomial.C (-q2) * tcQ2 ^ 2), R0, R1, R2 + MvPolynomial.C (-1) * Re, S,
              isQuadQ_add hPq ⟨0, 0, -q0, 0, -q1, -q2, by simp⟩,
              hR0, hR1, isRed2_add hR2 (isRed2_smul (-1) hRe), hS, ?_⟩
            rw [hstep, hd'_eq, he_eq]; simp only [map_neg, map_one]; ring
  exact hstrong (d 1 + d 2) d rfl hd

/-- **Twisted-cubic quartic characterization (R62 §7.1):**
Every `ℂ`-irreducible sign-changing homogeneous quartic `F` singular along `s ↦ ![1, s, s², s³]`
equals `twistedCubicQuartic A` for a symmetric, nondegenerate, indefinite `3 × 3` matrix `A`. -/
private theorem quartic_singular_on_twisted_cubic_eq_quadratic_Q
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4)
    (hF_irrC : Irreducible (F.map Complex.ofRealHom))
    (hF_sign : (∃ a : Space, 0 < MvPolynomial.eval a F) ∧ (∃ b : Space, MvPolynomial.eval b F < 0))
    (hF_sing : ∀ (s : ℝ) (i : Fin 4),
      MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] (MvPolynomial.pderiv i F) = 0) :
    ∃ A : Matrix (Fin 3) (Fin 3) ℝ,
      Aᵀ = A ∧ A.det ≠ 0 ∧
      ((∃ z : Fin 3 → ℝ, 0 < z ⬝ᵥ (A *ᵥ z)) ∧ (∃ z : Fin 3 → ℝ, z ⬝ᵥ (A *ᵥ z) < 0)) ∧
      ∀ x : Space, MvPolynomial.eval x F = twistedCubicQuartic A x := by
  classical
  -- Step 1: Decompose `F = Pq + Q0 * R0 + Q1 * R1 + Q2 * R2 + S`
  have hF_decomp : ∃ (Pq R0 R1 R2 S : MvPolynomial (Fin 4) ℝ),
      isQuadQ Pq ∧ isRed2 R0 ∧ isRed2 R1 ∧ isRed2 R2 ∧ isRed4 S ∧
      F = Pq + tcQ0 * R0 + tcQ1 * R1 + tcQ2 * R2 + S := by
    have hsum : ∀ I : Finset (Fin 4 →₀ ℕ),
        (∀ d ∈ I, d 0 + d 1 + d 2 + d 3 = 4) →
        ∃ (Pq R0 R1 R2 S : MvPolynomial (Fin 4) ℝ),
          isQuadQ Pq ∧ isRed2 R0 ∧ isRed2 R1 ∧ isRed2 R2 ∧ isRed4 S ∧
          ∑ d ∈ I, MvPolynomial.monomial d (F.coeff d) = Pq + tcQ0 * R0 + tcQ1 * R1 + tcQ2 * R2 + S := by
      intro I
      induction I using Finset.induction_on with
      | empty => intro _; exact ⟨0, 0, 0, 0, 0, isQuadQ_zero, isRed2_zero, isRed2_zero, isRed2_zero, isRed4_zero, by simp⟩
      | @insert d I hd ih =>
        intro hI
        obtain ⟨Pq1, R01, R11, R21, S1, hPq1, hR01, hR11, hR21, hS1, h1⟩ :=
          monomial_hom4_reduce d (hI d (Finset.mem_insert_self d I))
        obtain ⟨Pq2, R02, R12, R22, S2, hPq2, hR02, hR12, hR22, hS2, h2⟩ :=
          ih fun e he => hI e (Finset.mem_insert_of_mem he)
        let c := F.coeff d
        refine ⟨MvPolynomial.C c * Pq1 + Pq2, MvPolynomial.C c * R01 + R02,
          MvPolynomial.C c * R11 + R12, MvPolynomial.C c * R21 + R22, MvPolynomial.C c * S1 + S2,
          isQuadQ_add (isQuadQ_smul c hPq1) hPq2, isRed2_add (isRed2_smul c hR01) hR02,
          isRed2_add (isRed2_smul c hR11) hR12, isRed2_add (isRed2_smul c hR21) hR22,
          isRed4_add (isRed4_smul c hS1) hS2, ?_⟩
        rw [Finset.sum_insert hd, h2,
          show MvPolynomial.monomial d c = MvPolynomial.C c * MvPolynomial.monomial d 1 by
            rw [MvPolynomial.C_mul_monomial, mul_one], h1]
        ring
    obtain ⟨Pq, R0, R1, R2, S, hPq, hR0, hR1, hR2, hS, heq⟩ := hsum F.support fun d hd => by
      have hw := hF_hom (MvPolynomial.mem_support_iff.mp hd)
      simp only [Finsupp.weight_apply, Finsupp.sum, Pi.one_apply, smul_eq_mul, mul_one] at hw
      rw [Finset.sum_subset (Finset.subset_univ d.support) (fun i _ hi => by
        simpa [Finsupp.mem_support_iff] using hi), Fin.sum_univ_four] at hw
      exact hw
    exact ⟨Pq, R0, R1, R2, S, hPq, hR0, hR1, hR2, hS, (MvPolynomial.as_sum F).trans heq⟩
  obtain ⟨Pq, R0, R1, R2, S, hPq, hR0, hR1, hR2, hS, hF_eq⟩ := hF_decomp
  obtain ⟨a00, a01, a02, a11, a12, a22, rfl⟩ := hPq
  obtain ⟨r0, rfl⟩ := hR0; obtain ⟨r1, rfl⟩ := hR1; obtain ⟨r2, rfl⟩ := hR2; obtain ⟨sc, rfl⟩ := hS
  -- Step 2: `F(1, s, s², s³) = 0` (via Euler's identity) forces `sc = 0`
  have hF_zero_curve (s : ℝ) : MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] F = 0 := by
    have he := congrArg (MvPolynomial.eval ![1, s, s ^ 2, s ^ 3]) (euler_identity_m F hF_hom)
    simp only [map_sum, map_mul, MvPolynomial.eval_C, hF_sing s, mul_zero, Finset.sum_const_zero,
      Nat.cast_ofNat] at he
    linarith
  have hsc_zero : ∀ k : Fin 13, sc k = 0 := by
    let pS : Polynomial ℝ := ∑ k : Fin 13, Polynomial.C (sc k) * Polynomial.X ^ (k : ℕ)
    have hpS_ev (s : ℝ) : pS.eval s = 0 := by
      have h := hF_zero_curve s; rw [hF_eq] at h
      have hQ0 : MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] tcQ0 = 0 := by simp [tcQ0]
      have hQ1 : MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] tcQ1 = 0 := by simp [tcQ1]; ring
      have hQ2 : MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] tcQ2 = 0 := by simp [tcQ2]; ring
      simp only [map_add, map_mul, map_pow, MvPolynomial.eval_C, MvPolynomial.eval_X,
        hQ0, hQ1, hQ2, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at h
      have hev : pS.eval s = ∑ k : Fin 13, sc k * s ^ (k : ℕ) := by
        change (Polynomial.evalRingHom s) (∑ k : Fin 13, Polynomial.C (sc k) * Polynomial.X ^ (k : ℕ)) = _
        rw [map_sum]; refine Finset.sum_congr rfl fun k _ => by simp
      rw [hev]
      have hsum13 : ∑ k : Fin 13, sc k * s ^ (k : ℕ) =
          sc 0 + sc 1 * s + sc 2 * s ^ 2 + sc 3 * s ^ 3 + sc 4 * s ^ 4 +
          sc 5 * s ^ 5 + sc 6 * s ^ 6 + sc 7 * s ^ 7 + sc 8 * s ^ 8 +
          sc 9 * s ^ 9 + sc 10 * s ^ 10 + sc 11 * s ^ 11 + sc 12 * s ^ 12 := by
        simp [Fin.sum_univ_succ]; ring
      rw [hsum13]
      linear_combination h
    have hpS0 : pS = 0 := Polynomial.funext fun s => by rw [hpS_ev, Polynomial.eval_zero]
    intro k
    have hc := congrArg (fun p : Polynomial ℝ => p.coeff (k : ℕ)) hpS0
    rw [← Polynomial.lcoeff_apply, map_sum] at hc
    simp only [Polynomial.lcoeff_apply, Polynomial.coeff_C_mul_X_pow, Polynomial.coeff_zero] at hc
    rw [Finset.sum_eq_single k] at hc
    · simpa using hc
    · intro j _ hjk; simp [show (k : ℕ) ≠ (j : ℕ) from fun heq => hjk (Fin.ext heq.symm)]
    · intro hm; exact absurd (Finset.mem_univ k) hm
  -- Step 3: `∂₃ F = 0` and `∂₀ F = 0` on `Γ` relate `r0, r1, r2`
  have hQ_van (s : ℝ) :
      MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] tcQ0 = 0 ∧
      MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] tcQ1 = 0 ∧
      MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] tcQ2 = 0 :=
    ⟨by simp [tcQ0], by simp [tcQ1]; ring, by simp [tcQ2]; ring⟩
  have hF_noS : F =
      (MvPolynomial.C a00 * tcQ0 ^ 2 + MvPolynomial.C a01 * tcQ0 * tcQ1 +
        MvPolynomial.C a02 * tcQ0 * tcQ2 + MvPolynomial.C a11 * tcQ1 ^ 2 +
        MvPolynomial.C a12 * tcQ1 * tcQ2 + MvPolynomial.C a22 * tcQ2 ^ 2) +
      tcQ0 * (MvPolynomial.C (r0 0) * MvPolynomial.X 0 ^ 2 + MvPolynomial.C (r0 1) * MvPolynomial.X 0 * MvPolynomial.X 1 +
        MvPolynomial.C (r0 2) * MvPolynomial.X 0 * MvPolynomial.X 2 + MvPolynomial.C (r0 3) * MvPolynomial.X 0 * MvPolynomial.X 3 +
        MvPolynomial.C (r0 4) * MvPolynomial.X 1 * MvPolynomial.X 3 + MvPolynomial.C (r0 5) * MvPolynomial.X 2 * MvPolynomial.X 3 +
        MvPolynomial.C (r0 6) * MvPolynomial.X 3 ^ 2) +
      tcQ1 * (MvPolynomial.C (r1 0) * MvPolynomial.X 0 ^ 2 + MvPolynomial.C (r1 1) * MvPolynomial.X 0 * MvPolynomial.X 1 +
        MvPolynomial.C (r1 2) * MvPolynomial.X 0 * MvPolynomial.X 2 + MvPolynomial.C (r1 3) * MvPolynomial.X 0 * MvPolynomial.X 3 +
        MvPolynomial.C (r1 4) * MvPolynomial.X 1 * MvPolynomial.X 3 + MvPolynomial.C (r1 5) * MvPolynomial.X 2 * MvPolynomial.X 3 +
        MvPolynomial.C (r1 6) * MvPolynomial.X 3 ^ 2) +
      tcQ2 * (MvPolynomial.C (r2 0) * MvPolynomial.X 0 ^ 2 + MvPolynomial.C (r2 1) * MvPolynomial.X 0 * MvPolynomial.X 1 +
        MvPolynomial.C (r2 2) * MvPolynomial.X 0 * MvPolynomial.X 2 + MvPolynomial.C (r2 3) * MvPolynomial.X 0 * MvPolynomial.X 3 +
        MvPolynomial.C (r2 4) * MvPolynomial.X 1 * MvPolynomial.X 3 + MvPolynomial.C (r2 5) * MvPolynomial.X 2 * MvPolynomial.X 3 +
        MvPolynomial.C (r2 6) * MvPolynomial.X 3 ^ 2) := by
    rw [hF_eq]; simp only [hsc_zero, map_zero, zero_mul, add_zero]
  have hpd_rel (s : ℝ) (i : Fin 4) :
      MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] (MvPolynomial.pderiv i tcQ0) * (∑ k : Fin 7, r0 k * s ^ (k : ℕ)) +
      MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] (MvPolynomial.pderiv i tcQ1) * (∑ k : Fin 7, r1 k * s ^ (k : ℕ)) +
      MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] (MvPolynomial.pderiv i tcQ2) * (∑ k : Fin 7, r2 k * s ^ (k : ℕ)) = 0 := by
    have hsing := hF_sing s i
    rw [hF_noS] at hsing
    simp only [map_add, MvPolynomial.pderiv_mul, MvPolynomial.pderiv_C,
      show tcQ0 ^ 2 = tcQ0 * tcQ0 from sq tcQ0,
      show tcQ1 ^ 2 = tcQ1 * tcQ1 from sq tcQ1,
      show tcQ2 ^ 2 = tcQ2 * tcQ2 from sq tcQ2,
      map_mul, map_pow, MvPolynomial.eval_C, MvPolynomial.eval_X,
      (hQ_van s).1, (hQ_van s).2.1, (hQ_van s).2.2,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
      zero_mul, mul_zero, zero_add, add_zero] at hsing
    have hsum7 (c : Fin 7 → ℝ) : ∑ k : Fin 7, c k * s ^ (k : ℕ) =
        c 0 + c 1 * s + c 2 * s ^ 2 + c 3 * s ^ 3 + c 4 * s ^ 4 + c 5 * s ^ 5 + c 6 * s ^ 6 := by
      simp [Fin.sum_univ_succ]; ring
    rw [hsum7 r0, hsum7 r1, hsum7 r2]
    linear_combination hsing
  let p0 : Polynomial ℝ := ∑ k : Fin 7, Polynomial.C (r0 k) * Polynomial.X ^ (k : ℕ)
  let p1 : Polynomial ℝ := ∑ k : Fin 7, Polynomial.C (r1 k) * Polynomial.X ^ (k : ℕ)
  let p2 : Polynomial ℝ := ∑ k : Fin 7, Polynomial.C (r2 k) * Polynomial.X ^ (k : ℕ)
  have hp_ev (c : Fin 7 → ℝ) (s : ℝ) :
      (∑ k : Fin 7, Polynomial.C (c k) * Polynomial.X ^ (k : ℕ)).eval s = ∑ k : Fin 7, c k * s ^ (k : ℕ) := by
    change (Polynomial.evalRingHom s) (∑ k : Fin 7, _) = _
    rw [map_sum]; refine Finset.sum_congr rfl fun k _ => by simp
  have hp_coeff (c : Fin 7 → ℝ) (m : ℕ) :
      (∑ k : Fin 7, Polynomial.C (c k) * Polynomial.X ^ (k : ℕ)).coeff m =
        if h : m < 7 then c ⟨m, h⟩ else 0 := by
    rw [← Polynomial.lcoeff_apply, map_sum]
    simp only [Polynomial.lcoeff_apply, Polynomial.coeff_C_mul_X_pow]
    split_ifs with hm
    · rw [Finset.sum_eq_single ⟨m, hm⟩]
      · simp
      · intro k _ hk; simp [show m ≠ (k : ℕ) from fun h => hk (Fin.ext h.symm)]
      · intro h; exact absurd (Finset.mem_univ _) h
    · refine Finset.sum_eq_zero fun k _ => ?_
      simp [show m ≠ (k : ℕ) by omega]
  have hp1_eq : p1 + Polynomial.X * p2 = 0 := Polynomial.funext fun s => by
    rw [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_zero, hp_ev, hp_ev]
    have h3 := hpd_rel s 3
    have hd0 : MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] (MvPolynomial.pderiv 3 tcQ0) = 0 := by
      simp [tcQ0, Derivation.map_sub, show MvPolynomial.X (1 : Fin 4) ^ 2 = MvPolynomial.X 1 * MvPolynomial.X 1 from sq _]
    have hd1 : MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] (MvPolynomial.pderiv 3 tcQ1) = 1 := by
      simp [tcQ1, Derivation.map_sub]
    have hd2 : MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] (MvPolynomial.pderiv 3 tcQ2) = s := by
      simp [tcQ2, Derivation.map_sub, show MvPolynomial.X (2 : Fin 4) ^ 2 = MvPolynomial.X 2 * MvPolynomial.X 2 from sq _]
    rw [hd0, hd1, hd2] at h3; linear_combination h3
  have hp0_eq : Polynomial.X ^ 2 * p0 + Polynomial.X ^ 3 * p1 = 0 := Polynomial.funext fun s => by
    rw [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_mul, Polynomial.eval_pow,
      Polynomial.eval_pow, Polynomial.eval_X, Polynomial.eval_zero, hp_ev, hp_ev]
    have h0 := hpd_rel s 0
    have hd0 : MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] (MvPolynomial.pderiv 0 tcQ0) = s ^ 2 := by
      simp [tcQ0, Derivation.map_sub, show MvPolynomial.X (1 : Fin 4) ^ 2 = MvPolynomial.X 1 * MvPolynomial.X 1 from sq _]
    have hd1 : MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] (MvPolynomial.pderiv 0 tcQ1) = s ^ 3 := by
      simp [tcQ1, Derivation.map_sub]
    have hd2 : MvPolynomial.eval ![1, s, s ^ 2, s ^ 3] (MvPolynomial.pderiv 0 tcQ2) = 0 := by
      simp [tcQ2, Derivation.map_sub, show MvPolynomial.X (2 : Fin 4) ^ 2 = MvPolynomial.X 2 * MvPolynomial.X 2 from sq _]
    rw [hd0, hd1, hd2] at h0; linear_combination h0
  -- Extract coefficient relations from `p1 = -X * p2` and `X² p0 = -X³ p1`
  have hp0_c (m : ℕ) : p0.coeff m = if h : m < 7 then r0 ⟨m, h⟩ else 0 := hp_coeff r0 m
  have hp1_c (m : ℕ) : p1.coeff m = if h : m < 7 then r1 ⟨m, h⟩ else 0 := hp_coeff r1 m
  have hp2_c (m : ℕ) : p2.coeff m = if h : m < 7 then r2 ⟨m, h⟩ else 0 := hp_coeff r2 m
  have hc1 (m : ℕ) : p1.coeff m + (Polynomial.X * p2).coeff m = 0 := by
    rw [← Polynomial.coeff_add, hp1_eq, Polynomial.coeff_zero]
  have hc0 (m : ℕ) : (Polynomial.X ^ 2 * p0).coeff m + (Polynomial.X ^ 3 * p1).coeff m = 0 := by
    rw [← Polynomial.coeff_add, hp0_eq, Polynomial.coeff_zero]
  have hr1_0 : r1 0 = 0 := by have := hc1 0; simp [hp1_c] at this; exact this
  have hr1_1 : r1 1 = -r2 0 := by have := hc1 1; simp [Polynomial.coeff_X_mul, hp1_c, hp2_c] at this; linarith
  have hr1_2 : r1 2 = -r2 1 := by have := hc1 2; simp [Polynomial.coeff_X_mul, hp1_c, hp2_c] at this; linarith
  have hr1_3 : r1 3 = -r2 2 := by have := hc1 3; simp [Polynomial.coeff_X_mul, hp1_c, hp2_c] at this; linarith
  have hr1_4 : r1 4 = -r2 3 := by have := hc1 4; simp [Polynomial.coeff_X_mul, hp1_c, hp2_c] at this; linarith
  have hr1_5 : r1 5 = -r2 4 := by have := hc1 5; simp [Polynomial.coeff_X_mul, hp1_c, hp2_c] at this; linarith
  have hr1_6 : r1 6 = -r2 5 := by have := hc1 6; simp [Polynomial.coeff_X_mul, hp1_c, hp2_c] at this; linarith
  have hr2_6 : r2 6 = 0 := by have := hc1 7; simp [Polynomial.coeff_X_mul, hp1_c, hp2_c] at this; exact this
  have hr0_0 : r0 0 = 0 := by have := hc0 2; simp [Polynomial.coeff_X_pow_mul', hp0_c] at this; exact this
  have hr0_1 : r0 1 = 0 := by have := hc0 3; simp [Polynomial.coeff_X_pow_mul', hp0_c, hp1_c, hr1_0] at this; exact this
  have hr0_2 : r0 2 = r2 0 := by have := hc0 4; simp [Polynomial.coeff_X_pow_mul', hp0_c, hp1_c, hr1_1] at this; linarith
  have hr0_3 : r0 3 = r2 1 := by have := hc0 5; simp [Polynomial.coeff_X_pow_mul', hp0_c, hp1_c, hr1_2] at this; linarith
  have hr0_4 : r0 4 = r2 2 := by have := hc0 6; simp [Polynomial.coeff_X_pow_mul', hp0_c, hp1_c, hr1_3] at this; linarith
  have hr0_5 : r0 5 = r2 3 := by have := hc0 7; simp [Polynomial.coeff_X_pow_mul', hp0_c, hp1_c, hr1_4] at this; linarith
  have hr0_6 : r0 6 = r2 4 := by have := hc0 8; simp [Polynomial.coeff_X_pow_mul', hp0_c, hp1_c, hr1_5] at this; linarith
  have hr2_5 : r2 5 = 0 := by have := hc0 9; simp [Polynomial.coeff_X_pow_mul', hp0_c, hp1_c, hr1_6] at this; exact this
  -- Step 4: Collapse `Q0 * R0 + Q1 * R1 + Q2 * R2 = C (r2 2) * (Q0 * Q2 - Q1 ^ 2)` by `ring`!
  let b00 := a00; let b01 := a01 / 2; let b02 := (a02 + r2 2) / 2
  let b11 := a11 - r2 2; let b12 := a12 / 2; let b22 := a22
  let A : Matrix (Fin 3) (Fin 3) ℝ := !![b00, b01, b02; b01, b11, b12; b02, b12, b22]
  have hA_sym : Aᵀ = A := by ext i j; fin_cases i <;> fin_cases j <;> rfl
  have hF_eq_Q : F =
      MvPolynomial.C b00 * tcQ0 ^ 2 + MvPolynomial.C (2 * b01) * tcQ0 * tcQ1 +
      MvPolynomial.C (2 * b02) * tcQ0 * tcQ2 + MvPolynomial.C b11 * tcQ1 ^ 2 +
      MvPolynomial.C (2 * b12) * tcQ1 * tcQ2 + MvPolynomial.C b22 * tcQ2 ^ 2 := by
    rw [hF_noS, hr0_0, hr0_1, hr0_2, hr0_3, hr0_4, hr0_5, hr0_6,
      hr1_0, hr1_1, hr1_2, hr1_3, hr1_4, hr1_5, hr1_6, hr2_5, hr2_6]
    have h2b01 : 2 * b01 = a01 := by dsimp [b01]; ring
    have h2b02 : 2 * b02 = a02 + r2 2 := by dsimp [b02]; ring
    have h2b12 : 2 * b12 = a12 := by dsimp [b12]; ring
    rw [h2b01, h2b02, h2b12]
    dsimp only [b00, b11, b22, tcQ0, tcQ1, tcQ2]
    simp only [map_zero, map_neg, map_add, map_sub, zero_mul, zero_add, add_zero]
    ring
  have hF_eval (x : Space) : MvPolynomial.eval x F = twistedCubicQuartic A x := by
    rw [hF_eq_Q]
    simp only [twistedCubicQuartic, twistedCubicQ, A, dotProduct, Matrix.mulVec, Fin.sum_univ_three,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val,
      tcQ0, tcQ1, tcQ2, map_add, map_sub, map_mul, map_pow, MvPolynomial.eval_C, MvPolynomial.eval_X]
    ring
  -- Step 5: Indefiniteness from `hF_sign`
  have hind : (∃ z : Fin 3 → ℝ, 0 < z ⬝ᵥ (A *ᵥ z)) ∧ (∃ z : Fin 3 → ℝ, z ⬝ᵥ (A *ᵥ z) < 0) :=
    ⟨let ⟨a, ha⟩ := hF_sign.1; ⟨twistedCubicQ a, by change 0 < twistedCubicQuartic A a; rw [← hF_eval a]; exact ha⟩,
     let ⟨b, hb⟩ := hF_sign.2; ⟨twistedCubicQ b, by change twistedCubicQuartic A b < 0; rw [← hF_eval b]; exact hb⟩⟩
  -- Step 6: `A.det ≠ 0` from `Irreducible (F.map Complex.ofRealHom)`
  have hA_det : A.det ≠ 0 := by
    intro hdet
    obtain ⟨v, hv_ne, hAv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
    obtain ⟨P, hP_det, hP_col0⟩ := exists_invertible_matrix3_with_first_col v hv_ne
    let B : Matrix (Fin 3) (Fin 3) ℝ := Pᵀ * A * P
    have hB_sym : Bᵀ = B := by dsimp [B]; rw [Matrix.transpose_mul, Matrix.transpose_mul, Matrix.transpose_transpose, hA_sym, Matrix.mul_assoc]
    have hB_col0 (i : Fin 3) : B i 0 = 0 := by
      have hPe0 : P *ᵥ ![1, 0, 0] = v := by ext j; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_three, ← hP_col0]
      have hBe0 : B *ᵥ ![1, 0, 0] = 0 := by
        dsimp [B]; rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hPe0, hAv, Matrix.mulVec_zero]
      have := congrFun hBe0 i
      simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_three] using this
    have hB_row0 (j : Fin 3) : B 0 j = 0 := by rw [← congrFun (congrFun hB_sym 0) j]; exact hB_col0 j
    -- Define linear combinations `Y1, Y2` of `tcQ0, tcQ1, tcQ2` via rows `1, 2` of `P⁻¹`
    let Y (k : Fin 3) : MvPolynomial (Fin 4) ℝ :=
      MvPolynomial.C (P⁻¹ k 0) * tcQ0 + MvPolynomial.C (P⁻¹ k 1) * tcQ1 + MvPolynomial.C (P⁻¹ k 2) * tcQ2
    have hY_hom (k : Fin 3) : (Y k).IsHomogeneous 2 := by
      have hQ0h : tcQ0.IsHomogeneous 2 :=
        ((MvPolynomial.isHomogeneous_X ℝ 0).mul (MvPolynomial.isHomogeneous_X ℝ 2)).sub
          (by simpa using (MvPolynomial.isHomogeneous_X ℝ 1).pow 2)
      have hQ1h : tcQ1.IsHomogeneous 2 :=
        ((MvPolynomial.isHomogeneous_X ℝ 0).mul (MvPolynomial.isHomogeneous_X ℝ 3)).sub
          ((MvPolynomial.isHomogeneous_X ℝ 1).mul (MvPolynomial.isHomogeneous_X ℝ 2))
      have hQ2h : tcQ2.IsHomogeneous 2 :=
        ((MvPolynomial.isHomogeneous_X ℝ 1).mul (MvPolynomial.isHomogeneous_X ℝ 3)).sub
          (by simpa using (MvPolynomial.isHomogeneous_X ℝ 2).pow 2)
      exact MvPolynomial.IsHomogeneous.add
        (MvPolynomial.IsHomogeneous.add
          (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) (P⁻¹ k 0)).mul hQ0h)
          (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) (P⁻¹ k 1)).mul hQ1h))
        (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) (P⁻¹ k 2)).mul hQ2h)
    have hF_bin : F = MvPolynomial.C (B 1 1) * Y 1 ^ 2 + MvPolynomial.C (2 * B 1 2) * Y 1 * Y 2 +
        MvPolynomial.C (B 2 2) * Y 2 ^ 2 := by
      apply sub_eq_zero.mp; apply mvPoly_eq_zero_of_box_e _ 0 1 one_pos; intro x _
      rw [map_sub, hF_eval x]
      let z := twistedCubicQ x
      let y := P⁻¹ *ᵥ z
      have hPy : P *ᵥ y = z := by
        simp [y, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP_det)]
      have hquad : z ⬝ᵥ (A *ᵥ z) = y ⬝ᵥ (B *ᵥ y) := by
        rw [← hPy]; dsimp only [B]
        rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec]
        conv_rhs => rw [Matrix.dotProduct_mulVec, Matrix.vecMul_transpose]
      have hY_ev (k : Fin 3) : MvPolynomial.eval x (Y k) = y k := by
        simp [Y, y, z, twistedCubicQ, tcQ0, tcQ1, tcQ2, Matrix.mulVec, dotProduct, Fin.sum_univ_three]
      have hB21 : B 2 1 = B 1 2 := congrFun (congrFun hB_sym 1) 2
      change z ⬝ᵥ (A *ᵥ z) - _ = 0
      rw [hquad]; simp only [map_add, map_mul, map_pow, MvPolynomial.eval_C, hY_ev]
      simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_three, hB_col0, hB_row0, hB21]
      ring
    let Y1C := (Y 1).map Complex.ofRealHom
    let Y2C := (Y 2).map Complex.ofRealHom
    have hmap_hom {P4 : MvPolynomial (Fin 4) ℝ} {n : ℕ} (hP4 : P4.IsHomogeneous n) :
        (P4.map Complex.ofRealHom).IsHomogeneous n := fun d hd => by
      have hc : (P4.map Complex.ofRealHom).coeff d = ((P4.coeff d : ℝ) : ℂ) := MvPolynomial.coeff_map _ P4 d
      exact hP4 (fun h0 => hd (by rw [hc, h0, Complex.ofReal_zero]))
    have hY1C_hom : Y1C.IsHomogeneous 2 := hmap_hom (hY_hom 1)
    have hY2C_hom : Y2C.IsHomogeneous 2 := hmap_hom (hY_hom 2)
    by_cases hB11 : B 1 1 = 0
    · have hfac : F.map Complex.ofRealHom = Y2C * (MvPolynomial.C ((2 * B 1 2 : ℝ) : ℂ) * Y1C +
          MvPolynomial.C ((B 2 2 : ℝ) : ℂ) * Y2C) := by
        rw [hF_bin, hB11]; dsimp only [Y1C, Y2C]
        simp only [map_add, map_mul, map_pow, map_zero, zero_mul, zero_add, MvPolynomial.map_C,
          Complex.ofRealHom_eq_coe, Complex.ofReal_mul, Complex.ofReal_ofNat]
        ring
      have h2_hom : (MvPolynomial.C ((2 * B 1 2 : ℝ) : ℂ) * Y1C +
          MvPolynomial.C ((B 2 2 : ℝ) : ℂ) * Y2C).IsHomogeneous 2 :=
        MvPolynomial.IsHomogeneous.add
          (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) ((2 * B 1 2 : ℝ) : ℂ)).mul hY1C_hom)
          (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) ((B 2 2 : ℝ) : ℂ)).mul hY2C_hom)
      rcases hF_irrC.isUnit_or_isUnit hfac with hu | hu
      · exact not_isUnit_of_hom_pos hY2C_hom (by decide) hu
      · exact not_isUnit_of_hom_pos h2_hom (by decide) hu
    · have hB11C : ((B 1 1 : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hB11
      let disc : ℂ := ((2 * B 1 2 : ℝ) : ℂ) ^ 2 - 4 * ((B 1 1 : ℝ) : ℂ) * ((B 2 2 : ℝ) : ℂ)
      obtain ⟨δ, hδ⟩ := IsAlgClosed.exists_pow_nat_eq disc (by decide : 0 < 2)
      let r1 : ℂ := (((2 * B 1 2 : ℝ) : ℂ) + δ) / (2 * ((B 1 1 : ℝ) : ℂ))
      let r2 : ℂ := (((2 * B 1 2 : ℝ) : ℂ) - δ) / (2 * ((B 1 1 : ℝ) : ℂ))
      have hr_sum : ((B 1 1 : ℝ) : ℂ) * (r1 + r2) = ((2 * B 1 2 : ℝ) : ℂ) := by
        dsimp [r1, r2]; field_simp [hB11C]; ring
      have hr_mul : ((B 1 1 : ℝ) : ℂ) * (r1 * r2) = ((B 2 2 : ℝ) : ℂ) := by
        dsimp [r1, r2]; field_simp [hB11C]; linear_combination -(hδ)
      let F1 := MvPolynomial.C ((B 1 1 : ℝ) : ℂ) * (Y1C + MvPolynomial.C r1 * Y2C)
      let F2 := Y1C + MvPolynomial.C r2 * Y2C
      have hfac : F.map Complex.ofRealHom = F1 * F2 := by
        rw [hF_bin]
        have hLHS : (MvPolynomial.map Complex.ofRealHom)
            (MvPolynomial.C (B 1 1) * Y 1 ^ 2 + MvPolynomial.C (2 * B 1 2) * Y 1 * Y 2 +
              MvPolynomial.C (B 2 2) * Y 2 ^ 2) =
            MvPolynomial.C ((B 1 1 : ℝ) : ℂ) * Y1C ^ 2 +
            MvPolynomial.C ((2 * B 1 2 : ℝ) : ℂ) * Y1C * Y2C +
            MvPolynomial.C ((B 2 2 : ℝ) : ℂ) * Y2C ^ 2 := by
          dsimp only [Y1C, Y2C]
          simp only [map_add, map_mul, map_pow, MvPolynomial.map_C,
            Complex.ofRealHom_eq_coe, Complex.ofReal_mul, Complex.ofReal_ofNat]
        rw [hLHS, ← hr_sum, ← hr_mul]; simp only [F1, F2, map_add, map_mul]; ring
      have hF1_hom : F1.IsHomogeneous 2 := by
        have hadd : (Y1C + MvPolynomial.C r1 * Y2C).IsHomogeneous 2 :=
          MvPolynomial.IsHomogeneous.add hY1C_hom
            (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) r1).mul hY2C_hom)
        simpa using (MvPolynomial.isHomogeneous_C (Fin 4) ((B 1 1 : ℝ) : ℂ)).mul hadd
      have hF2_hom : F2.IsHomogeneous 2 :=
        MvPolynomial.IsHomogeneous.add hY1C_hom
          (by simpa using (MvPolynomial.isHomogeneous_C (Fin 4) r2).mul hY2C_hom)
      rcases hF_irrC.isUnit_or_isUnit hfac with hu | hu
      · exact not_isUnit_of_hom_pos hF1_hom (by decide) hu
      · exact not_isUnit_of_hom_pos hF2_hom (by decide) hu
  exact ⟨A, hA_sym, hA_det, hind, hF_eval⟩

/-! ### Section 6: Main Public Theorems (`exteriorSingularLocusRegime_of_elliptic_neg` & Unconditional Rank-≤-8 Closure) -/

/-- **Complete Exterior Singular-Locus Classification (R62 §7.1):**
For every `T : Tensor3 ℝ 4 4 4` satisfying `IsNonConicalIrredNo4RDet T`, an elliptic point
`(z, L)` (`L ≠ 0`) for `f = fun x => -(leafMatrix T x).det`, and `a : Space` with
`(leafMatrix T a).det < 0`, `ExteriorSingularLocusRegime T a` holds unconditionally. -/
public theorem exteriorSingularLocusRegime_of_elliptic_neg
    (T : Tensor3 ℝ 4 4 4) (hnc : IsNonConicalIrredNo4RDet T)
    {z : Space} {L : Space →ₗ[ℝ] ℝ} (hL : L ≠ 0)
    (hell : TheoremQ.IsEllipticPoint (fun x => -(leafMatrix T x).det) z L)
    {a : Space} (ha : (leafMatrix T a).det < 0) :
    ExteriorSingularLocusRegime T a := by
  let F : MvPolynomial (Fin 4) ℝ := detPoly T
  have hF_eval (x : Space) : MvPolynomial.eval x F = (leafMatrix T x).det := eval_detPoly T x
  have hF_hom : F.IsHomogeneous 4 := detPoly_isHomogeneous T
  have hF_irr : Irreducible F := hnc.1
  have hF_irrC : Irreducible (F.map Complex.ofRealHom) := hnc.2.1
  have hF_sign : (∃ p : Space, 0 < MvPolynomial.eval p F) ∧ (∃ q : Space, MvPolynomial.eval q F < 0) :=
    let ⟨p, q, hp, hq⟩ := hnc.2.2.1; ⟨⟨p, by rwa [hF_eval]⟩, ⟨q, by rwa [hF_eval]⟩⟩
  have hF_notcone : ∀ v : Space, v ≠ 0 →
      ∃ (x : Space) (s : ℝ), MvPolynomial.eval (x + s • v) F ≠ MvPolynomial.eval x F := by
    intro v hv; by_contra h; push Not at h
    exact hnc.2.2.2.2 ⟨v, hv, fun x s => by simpa only [← hF_eval] using h x s⟩
  let f : Space → ℝ := fun x => -(leafMatrix T x).det
  have hf_eq : f = fun x => -MvPolynomial.eval x F := funext fun x => by simp [f, hF_eval]
  have hf_cont : Continuous f := (OvaloidCorollaryD.continuous_leafMatrix_det T).neg
  have hf_scale : QuarticScaling f := fun c x => by
    have h := OvaloidCorollaryD.quarticScaling_leafMatrix_det T c x; dsimp only at h; dsimp only [f]; linarith
  have hf_poly : QuarticOnLines f := fun u v => by
    obtain ⟨p, hdeg, hev⟩ := TheoremQ.quarticOnLines_leafMatrix_det T u v
    exact ⟨-p, by simpa using hdeg, fun t => by simp [f, hev t]⟩
  have hno_prop : ¬ TheoremQ.HasProper4RLine f := by
    rw [show f = fun x => -(leafMatrix T x).det from rfl, TheoremQ.hasProper4RLine_neg_iff]; exact hnc.2.2.2.1
  have hno_prop' : ¬ TheoremQ.HasProper4RLine (fun x => -MvPolynomial.eval x F) := hf_eq ▸ hno_prop
  have hplane : NoNonnegativePositiveLine f :=
    TheoremQ.lemmaE'_no_nonnegative_positive_line_of_elliptic_point hf_cont hf_scale hf_poly hno_prop hell hL
  have hplane' : NoNonnegativePositiveLine (fun x => -MvPolynomial.eval x F) := hf_eq ▸ hplane
  have ha_F : MvPolynomial.eval a F < 0 := by rwa [hF_eval]
  have ha_pos : 0 < f a := by dsimp [f]; linarith
  -- Branch 1: Real singular line ⇒ `blockingDoubleLine` using universal `U_fin`
  by_cases hline : ∃ u v : Space, LinearIndependent ℝ ![u, v] ∧
      ∀ s t : ℝ, MvPolynomial.eval (s • u + t • v) F = 0 ∧
        fderiv ℝ (fun x => MvPolynomial.eval x F) (s • u + t • v) = 0
  · obtain ⟨u, v, huv, hsing⟩ := hline
    obtain ⟨U_fin, hU_open, hU_ne, hU_ext, hU_fin⟩ :=
      exists_open_finite_exterior_hyperplanes F hF_hom hF_irr hno_prop' hplane' ha_F
    refine ExteriorSingularLocusRegime.blockingDoubleLine u v huv ?_ U_fin hU_open hU_ne ?_ ?_
    · intro s t
      have h := hsing s t
      exact ⟨by rw [← hF_eval]; exact h.1, by simpa only [← hF_eval] using h.2⟩
    · intro φ hφ; simpa only [← hf_eq] using hU_ext φ hφ
    · intro φ hφ
      obtain ⟨S, hS⟩ := hU_fin φ hφ
      exact ⟨S, fun x hxφ hx0 hxdet => hS x ⟨hxφ, by rwa [hF_eval]⟩ hx0⟩
  -- Exterior zero set `ExtZ` (automatically singular & scale-invariant)
  let ExtZ : Set Space := {x : Space | x ≠ 0 ∧ x ∉ ClosedCone f a ∧ -x ∉ ClosedCone f a ∧
    MvPolynomial.eval x F = 0}
  have hExtZ_sing : ∀ x ∈ ExtZ, MvPolynomial.eval x F = 0 ∧
      fderiv ℝ (fun y => MvPolynomial.eval y F) x = 0 := fun x hx =>
    ⟨hx.2.2.2, exterior_zero_is_singular hF_hom hno_prop' ha_F
      (hf_eq ▸ hx.2.1) (hf_eq ▸ hx.2.2.1) hx.2.2.2⟩
  have hExtZ_scale : ∀ c : ℝ, c ≠ 0 → ∀ x ∈ ExtZ, c • x ∈ ExtZ := by
    intro c hc x ⟨hx0, hxK, hnxK, hxF⟩
    refine ⟨smul_ne_zero hc hx0, ?_, ?_, by rw [hF_hom.eval_smul, hxF, mul_zero]⟩
    · intro hmem
      rcases lt_or_gt_of_ne hc with hneg | hpos
      · apply hnxK
        have := nonnegative_smul_mem_closedCone hf_scale ha_pos hmem (inv_nonneg.mpr (by linarith : 0 ≤ -c))
        rwa [smul_smul, inv_neg, neg_mul, inv_mul_cancel₀ hc, neg_one_smul] at this
      · apply hxK
        have := nonnegative_smul_mem_closedCone hf_scale ha_pos hmem (inv_nonneg.mpr hpos.le)
        rwa [smul_smul, inv_mul_cancel₀ hc, one_smul] at this
    · intro hmem
      rcases lt_or_gt_of_ne hc with hneg | hpos
      · apply hxK
        have := nonnegative_smul_mem_closedCone hf_scale ha_pos hmem (inv_nonneg.mpr (by linarith : 0 ≤ -c))
        rwa [smul_neg, smul_smul, inv_neg, neg_mul, inv_mul_cancel₀ hc, neg_one_smul, neg_neg] at this
      · apply hnxK
        have := nonnegative_smul_mem_closedCone hf_scale ha_pos hmem (inv_nonneg.mpr hpos.le)
        rwa [smul_neg, smul_smul, inv_mul_cancel₀ hc, one_smul] at this
  -- Helper: non-coplanar infinite scale-invariant subset of `ExtZ` ⇒ `doubleTwistedCubic`
  have hNonCopl_to_TC : ∀ Sig : Set Space, Sig ⊆ ExtZ → ¬ HasFiniteRayCoverM Sig →
      (∀ h : Space →ₗ[ℝ] ℝ, h ≠ 0 → HasFiniteRayCoverM (Sig ∩ {x : Space | h x = 0})) →
      (∀ c : ℝ, c ≠ 0 → ∀ x ∈ Sig, c • x ∈ Sig) →
      ExteriorSingularLocusRegime T a := by
    intro Sig hSig_sub hSig_inf hSig_noncopl hSig_scale
    obtain ⟨M, hM_det, htc_sing⟩ := twisted_cubic_of_noncoplanar_infinite_singular F hF_hom hF_irr
      hF_irrC hF_notcone Sig (fun x hx => hExtZ_sing x (hSig_sub hx)) hSig_inf hSig_noncopl hSig_scale
    let F_tc := linPull M F
    have hFtc_hom : F_tc.IsHomogeneous 4 := linPull_isHomogeneous M hF_hom
    have hFtc_irrC : Irreducible (F_tc.map Complex.ofRealHom) := by
      rw [map_linPull_ofReal]
      have hMC : (M.map Complex.ofRealHom).det ≠ 0 := by
        have hm : (M.map Complex.ofRealHom).det = (M.det : ℂ) := (RingHom.map_det Complex.ofRealHom M).symm
        rw [hm]; exact Complex.ofReal_ne_zero.mpr hM_det
      exact irreducible_linPull hMC hF_irrC
    have hFtc_sign : (∃ p : Space, 0 < MvPolynomial.eval p F_tc) ∧ (∃ q : Space, MvPolynomial.eval q F_tc < 0) :=
      ⟨let ⟨p, hp⟩ := hF_sign.1; ⟨M⁻¹ *ᵥ p, by
        rw [eval_linPull, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det),
          Matrix.one_mulVec]; exact hp⟩,
       let ⟨q, hq⟩ := hF_sign.2; ⟨M⁻¹ *ᵥ q, by
        rw [eval_linPull, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det),
          Matrix.one_mulVec]; exact hq⟩⟩
    obtain ⟨A, hA_sym, hA_det, hind, hFtc_eq⟩ :=
      quartic_singular_on_twisted_cubic_eq_quadratic_Q F_tc hFtc_hom hFtc_irrC hFtc_sign htc_sing
    refine ExteriorSingularLocusRegime.doubleTwistedCubic A M⁻¹ hA_sym hA_det ?_ hind fun x => ?_
    · rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hM_det
    · rw [← hF_eval x]
      have h1 := hFtc_eq (M⁻¹ *ᵥ x)
      rw [eval_linPull, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det),
        Matrix.one_mulVec] at h1
      exact h1
  -- Branch 2: Finite exterior zeros ⇒ `finiteExteriorZeros`
  by_cases hfin : HasFiniteRayCoverM ExtZ
  · obtain ⟨S, hS⟩ := hfin
    exact ExteriorSingularLocusRegime.finiteExteriorZeros S fun x hx0 hxK hnxK hfx =>
      hS x ⟨hx0, hxK, hnxK, by dsimp [f] at hfx; rw [hF_eval]; linarith⟩ hx0
  -- Branch 3: Check whether some hyperplane `ker h₀` contains infinitely many rays of `ExtZ`
  by_cases hplan : ∃ h₀ : Space →ₗ[ℝ] ℝ, h₀ ≠ 0 ∧ ¬ HasFiniteRayCoverM (ExtZ ∩ {x : Space | h₀ x = 0})
  · obtain ⟨h₀, hh₀_ne, hinf0⟩ := hplan
    have hinf0_sing : ¬ HasFiniteRayCoverM {x : Space | h₀ x = 0 ∧ MvPolynomial.eval x F = 0 ∧
        fderiv ℝ (fun y => MvPolynomial.eval y F) x = 0} := by
      intro h; apply hinf0; refine hasFiniteRayCoverM_mono ?_ h
      rintro x ⟨hxE, hxh⟩; exact ⟨hxh, (hExtZ_sing x hxE).1, (hExtZ_sing x hxE).2⟩
    obtain ⟨M₀, hM₀_det, hM₀_h₀⟩ := exists_hyperplane_frame h₀ hh₀_ne
    obtain ⟨c₀, Q₀, hc₀_pos, hQ₀_hom, hQ₀_irr, hG₀_eq, _, hQ₀_inf⟩ :=
      planar_infinite_singular_cert F hF_hom hF_irr hplane' hline h₀ M₀ hM₀_det hM₀_h₀ hinf0_sing
    obtain ⟨u₁, u₂, u₃, hker, hh₀_nn, hh₀_z⟩ :=
      smooth_conic_coords_of_planar_cert F hF_hom h₀ M₀ hM₀_det hM₀_h₀ c₀ Q₀ hc₀_pos hQ₀_hom hQ₀_irr hG₀_eq hQ₀_inf
    let Rem : Set Space := {x : Space | x ∈ ExtZ ∧ h₀ x ≠ 0}
    by_cases hRem_fin : HasFiniteRayCoverM Rem
    · -- Branch 3a: `ExtZ \ ker h₀` has finitely many rays ⇒ `smoothDoubleConic`
      obtain ⟨S, hS⟩ := hRem_fin
      refine ExteriorSingularLocusRegime.smoothDoubleConic h₀ u₁ u₂ u₃ hker
        (fun x hx => by rw [← hF_eval]; exact hh₀_nn x hx)
        (fun x hx hdet => hh₀_z x hx (by rwa [hF_eval])) S ?_
      intro x hx0 hxK hnxK hdet
      by_cases hxh : h₀ x = 0
      · exact Or.inl ⟨hxh, hh₀_z x hxh (by rwa [hF_eval])⟩
      · exact Or.inr (hS x ⟨⟨hx0, hxK, hnxK, by rwa [hF_eval]⟩, hxh⟩ hx0)
    · -- Branch 3b: `Rem` is infinite; check if another hyperplane hits `Rem` in infinitely many rays
      by_cases hplan1 : ∃ h₁ : Space →ₗ[ℝ] ℝ, h₁ ≠ 0 ∧ ¬ HasFiniteRayCoverM (Rem ∩ {x : Space | h₁ x = 0})
      · obtain ⟨h₁, hh₁_ne, hinf1⟩ := hplan1
        have hli : LinearIndependent ℝ ![h₀, h₁] := by
          rw [LinearIndependent.pair_iff]; intro r s hrs
          by_cases hs : s = 0
          · subst hs; simp only [zero_smul, add_zero] at hrs
            exact ⟨(smul_eq_zero.mp hrs).resolve_right hh₀_ne, rfl⟩
          · exfalso; apply hinf1
            refine ⟨∅, fun x ⟨⟨_, hxh0⟩, hxh1⟩ _ => absurd ?_ hxh0⟩
            have h1 : h₁ x = 0 := hxh1
            have hv := congrArg (fun f : Space →ₗ[ℝ] ℝ => f x) hrs
            simp only [LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, h1, mul_zero,
              add_zero, LinearMap.zero_apply] at hv
            have hr0 : r ≠ 0 := fun hr => by rw [hr, zero_smul, zero_add] at hrs; exact hs ((smul_eq_zero.mp hrs).resolve_right hh₁_ne)
            exact (mul_eq_zero.mp hv).resolve_left hr0
        have hinf1_sing : ¬ HasFiniteRayCoverM {x : Space | h₁ x = 0 ∧ MvPolynomial.eval x F = 0 ∧
            fderiv ℝ (fun y => MvPolynomial.eval y F) x = 0} := by
          intro h; apply hinf1; refine hasFiniteRayCoverM_mono ?_ h
          rintro x ⟨⟨hxE, _⟩, hxh⟩; exact ⟨hxh, (hExtZ_sing x hxE).1, (hExtZ_sing x hxE).2⟩
        exact absurd (two_smooth_double_conics_impossible F hF_hom hF_irr hF_irrC hplane' hline
          h₀ h₁ hli hinf0_sing hinf1_sing) id
      · -- Branch 3c: `Rem` is non-coplanar infinite ⇒ `doubleTwistedCubic`
        push Not at hplan1
        exact hNonCopl_to_TC Rem (fun _ h => h.1) hRem_fin hplan1
          (fun c hc x ⟨hxE, hxh⟩ => ⟨hExtZ_scale c hc x hxE, by rw [map_smul, smul_eq_mul]; exact mul_ne_zero hc hxh⟩)
  · -- Branch 4: `ExtZ` itself is non-coplanar infinite ⇒ `doubleTwistedCubic`
    push Not at hplan
    exact hNonCopl_to_TC ExtZ Subset.rfl hfin hplan hExtZ_scale

private theorem leafMatrix_signFlipTensor_det_e (T : Tensor3 ℝ 4 4 4) (x : Space) :
    (leafMatrix (signFlipTensor T) x).det = -(leafMatrix T x).det := by
  have h : leafMatrix (signFlipTensor T) x = Matrix.diagonal ![-1, 1, 1, 1] * leafMatrix T x := by
    simp [leafMatrix, signFlipTensor, Matrix.mul_sum]
  rw [h, Matrix.det_mul, Matrix.det_diagonal]; norm_num [Fin.prod_univ_four]

private theorem detPoly_signFlipTensor_e (T : Tensor3 ℝ 4 4 4) :
    detPoly (signFlipTensor T) = -detPoly T :=
  sub_eq_zero.mp <| mvPoly_eq_zero_of_box_e _ 0 1 one_pos fun x _ => by
    simp [eval_detPoly, leafMatrix_signFlipTensor_det_e]

private theorem hasRankLe_signFlipTensor_iff_e (T : Tensor3 ℝ 4 4 4) :
    HasRankLe (signFlipTensor T) 8 ↔ HasRankLe T 8 := by
  refine ⟨fun h => ?_, fun h => hasRankLe_mul_left (Matrix.diagonal ![-1, 1, 1, 1]) h⟩
  have hsq : Matrix.diagonal (![-1, 1, 1, 1] : Fin 4 → ℝ) * Matrix.diagonal ![-1, 1, 1, 1] = 1 := by
    rw [Matrix.diagonal_mul_diagonal]; ext i j; fin_cases i <;> fin_cases j <;> simp
  convert hasRankLe_mul_left (Matrix.diagonal ![-1, 1, 1, 1]) h using 1
  funext k; simp [signFlipTensor, ← Matrix.mul_assoc, hsq]

private theorem isNonConicalIrredNo4RDet_signFlipTensor_e {T : Tensor3 ℝ 4 4 4}
    (hnc : IsNonConicalIrredNo4RDet T) : IsNonConicalIrredNo4RDet (signFlipTensor T) := by
  obtain ⟨hirr, hirrC, ⟨a, b, ha, hb⟩, hno4r, hnotcone⟩ := hnc
  refine ⟨by rw [detPoly_signFlipTensor_e]; exact (Associated.irreducible_iff ⟨(-1 : _ˣ), by simp⟩).mp hirr,
    by rw [detPoly_signFlipTensor_e, map_neg]; exact (Associated.irreducible_iff ⟨(-1 : _ˣ), by simp⟩).mp hirrC,
    ⟨b, a, by rw [leafMatrix_signFlipTensor_det_e]; linarith, by rw [leafMatrix_signFlipTensor_det_e]; linarith⟩,
    fun h => hno4r ((TheoremQ.hasProper4RLine_neg_iff _).mp (by simpa only [leafMatrix_signFlipTensor_det_e] using h)),
    fun ⟨v, hv, hinv⟩ => hnotcone ⟨v, hv, fun x s => by
      have := hinv x s; simp only [leafMatrix_signFlipTensor_det_e] at this; linarith⟩⟩

/-- **Unconditional Non-Conical Irreducible 4R-Free Rank-≤-8 Closure (Theorem K conditional only):**
Removes BOTH `HasClassicalSurfaceClassification` (via `nonConical_irred_no4R_has_elliptic_point_unconditional`)
AND `ExteriorSingularLocusRegime` (via `exteriorSingularLocusRegime_of_elliptic_neg`) completely! -/
public theorem nonConical_irred_no4R_hasRankLe_eight_of_theoremK
    (T : Tensor3 ℝ 4 4 4) (hnc : IsNonConicalIrredNo4RDet T)
    (hK : ∀ T' : Tensor3 ℝ 4 4 4,
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T') →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T' → PersistentPfaffianNet.TheoremKRegime T') :
    HasRankLe T 8 := by
  obtain ⟨z, L, hL, hell_neg | hell_pos⟩ := nonConical_irred_no4R_has_elliptic_point_unconditional T hnc
  · obtain ⟨_, b, _, hb⟩ := hnc.2.2.1
    exact nonConical_irred_ovaloid_closure_of_elliptic_neg T hnc hL hell_neg hb
      (exteriorSingularLocusRegime_of_elliptic_neg T hnc hL hell_neg hb) hK
  · obtain ⟨a, _, ha, _⟩ := hnc.2.2.1
    have hnc' : IsNonConicalIrredNo4RDet (signFlipTensor T) := isNonConicalIrredNo4RDet_signFlipTensor_e hnc
    have hell' : TheoremQ.IsEllipticPoint (fun x => -(leafMatrix (signFlipTensor T) x).det) z L := by
      simpa only [leafMatrix_signFlipTensor_det_e, neg_neg] using hell_pos
    have ha' : (leafMatrix (signFlipTensor T) a).det < 0 := by rw [leafMatrix_signFlipTensor_det_e]; linarith
    exact (hasRankLe_signFlipTensor_iff_e T).mp <|
      nonConical_irred_ovaloid_closure_of_elliptic_neg (signFlipTensor T) hnc' hL hell' ha'
        (exteriorSingularLocusRegime_of_elliptic_neg (signFlipTensor T) hnc' hL hell' ha') hK

end Maxrank444.Real
