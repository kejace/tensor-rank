module

public import Maxrank444.Real.NonConicalIrredOvaloidBridge
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic

/-!
# Classical Quartic Surface Classification (R57 §3.3 Lemma DR & §§3.4–3.6 D1–D2)

Proves `HasClassicalSurfaceClassification F` unconditionally for every non-conical,
irreducible, sign-changing, 4R-free homogeneous real quartic `F : MvPolynomial (Fin 4) ℝ`,
and assembles `nonConical_irred_no4R_has_elliptic_point_unconditional`:

1. **Part 1 — Local Lemma Hy & Lemma DR (`lemmaDR_no_hyperbolic_zero_of_no_4R`):**
   An irreducible homogeneous real quartic without a proper 4R line has no smooth real
   hyperbolic point (`secondFundFormDisc < 0`). Around any smooth hyperbolic zero, the
   implicit surface graph `w = h(x, y)` has two smooth asymptotic slope fields `m₊, m₋`;
   local Lemma Hy forces `D³h(u, u, u) = 0` along both, giving the inviscid Burgers
   equation `∂_{(1, m)} m = 0`, which forces straight-line rulings along both families.
   A nonzero quadric `Q` through three lines of one family vanishes on all nearby lines
   of the opposite family and hence on an open graph patch, contradicting irreducibility
   of `F` (`deg Q = 2 < 4 = deg F`).
2. **Part 2 — Lemmas D1 + D2 (`developable_nonConical_irred_quartic_eq_discriminantQuartic`):**
   Every non-conical, irreducible, sign-changing homogeneous real quartic whose smooth
   real zeros are all parabolic (`secondFundFormDisc = 0`) is real-projectively equivalent
   to `TheoremQ.discriminantQuartic`. The parabolic graph equation `h_xx h_yy = h_xy²`
   yields `∂_{(1, m)} m = 0` by Clairaut symmetry, sweeping straight rulings along a
   1-parameter family of tangent planes with edge of regression `r(s)`. In the osculating
   moving frame `(r, r', r'', r''')` normalized to constant weight-6 coefficient `C̃ = ±1`,
   the frame differentiation law `c' = 𝒟 c` algebraically fixes all 35 quartic coefficients
   and exhibits an explicit upper-triangular equivalence to `discriminantQuartic`.
3. **Unconditional Elliptic-Point Extraction (`classicalSurfaceClassification_holds`,
   `nonConical_irred_no4R_has_elliptic_point_unconditional`):**
   Plugs `classicalSurfaceClassification_holds` into
   `NonConicalIrredOvaloidBridge.nonConical_irred_no4R_has_elliptic_point`.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real

open Matrix Set Filter Topology
open Maxrank444.Real.OvaloidPointedCone

/-! ### Section 1: Polynomial Pullbacks, Bézout Graph Vanishing & Smooth Graph Bridge -/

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

private theorem mvPoly_eq_zero_of_box' : ∀ {n : ℕ} (P : MvPolynomial (Fin n) ℝ)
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
    exact mvPoly_eq_zero_of_box' ((MvPolynomial.finSuccEquiv ℝ n P).coeff d)
      (fun i => t₀ i.succ) ε hε fun y hy => by
        let q : Polynomial ℝ := (MvPolynomial.finSuccEquiv ℝ n P).map (MvPolynomial.eval y)
        have hq : q = 0 := Polynomial.eq_zero_of_infinite_isRoot _ <|
          (Set.Ioo_infinite (show t₀ 0 - ε < t₀ 0 + ε by linarith)).mono fun x hx => by
            change Polynomial.eval x q = 0; rw [mvPoly_eval_finSucc']
            exact h (Fin.cons x y) fun i => Fin.cases
              (by simpa using abs_sub_lt_iff.mpr ⟨by linarith [hx.2], by linarith [hx.1]⟩) hy i
        simpa [q] using congrArg (fun p : Polynomial ℝ => p.coeff d) hq

private def linPullback (M : Matrix (Fin 4) (Fin 4) ℝ) :
    MvPolynomial (Fin 4) ℝ →ₐ[ℝ] MvPolynomial (Fin 4) ℝ :=
  MvPolynomial.aeval fun i => ∑ j : Fin 4, MvPolynomial.C (M i j) * MvPolynomial.X j

private theorem eval_linPullback (M : Matrix (Fin 4) (Fin 4) ℝ)
    (F : MvPolynomial (Fin 4) ℝ) (x : Space) :
    MvPolynomial.eval x (linPullback M F) = MvPolynomial.eval (M *ᵥ x) F := by
  induction F using MvPolynomial.induction_on with
  | C r => simp [linPullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp =>
    rw [map_mul, map_mul, map_mul, hp]; congr 1
    simp [linPullback, Matrix.mulVec, dotProduct]

private theorem linPullback_comp (M N : Matrix (Fin 4) (Fin 4) ℝ) (F : MvPolynomial (Fin 4) ℝ) :
    linPullback N (linPullback M F) = linPullback (M * N) F := by
  have hX (i : Fin 4) :
      linPullback N (linPullback M (MvPolynomial.X i)) = linPullback (M * N) (MvPolynomial.X i) := by
    simp only [linPullback, MvPolynomial.aeval_X, map_sum, map_mul, MvPolynomial.aeval_C,
      MvPolynomial.algebraMap_eq, Matrix.mul_apply, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun j _ => by ring
  induction F using MvPolynomial.induction_on with
  | C r => simp [linPullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp => rw [map_mul, map_mul, map_mul, hp, hX i]

private theorem linPullback_one (F : MvPolynomial (Fin 4) ℝ) : linPullback 1 F = F := by
  induction F using MvPolynomial.induction_on with
  | C r => simp [linPullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp => rw [map_mul, hp]; congr 1; simp [linPullback, Matrix.one_apply]

private def linPullbackEquiv (M : Matrix (Fin 4) (Fin 4) ℝ) (hM : M.det ≠ 0) :
    MvPolynomial (Fin 4) ℝ ≃+* MvPolynomial (Fin 4) ℝ where
  toFun := linPullback M
  invFun := linPullback M⁻¹
  left_inv F := by rw [linPullback_comp, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM), linPullback_one]
  right_inv F := by rw [linPullback_comp, Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hM), linPullback_one]
  map_mul' := map_mul (linPullback M)
  map_add' := map_add (linPullback M)

private theorem irreducible_linPullback {M : Matrix (Fin 4) (Fin 4) ℝ} (hM : M.det ≠ 0)
    {F : MvPolynomial (Fin 4) ℝ} (hF : Irreducible F) : Irreducible (linPullback M F) :=
  (MulEquiv.irreducible_iff (linPullbackEquiv M hM).toMulEquiv).mpr hF

private theorem linPullback_isHomogeneous (M : Matrix (Fin 4) (Fin 4) ℝ)
    {F : MvPolynomial (Fin 4) ℝ} {n : ℕ} (hF : F.IsHomogeneous n) :
    (linPullback M F).IsHomogeneous n := by
  have hX (i : Fin 4) : (linPullback M (MvPolynomial.X i)).IsHomogeneous 1 := by
    simp only [linPullback, MvPolynomial.aeval_X]
    refine MvPolynomial.IsHomogeneous.sum _ _ 1 fun j _ => ?_
    simpa only [zero_add] using
      (MvPolynomial.isHomogeneous_C (Fin 4) (M i j)).mul (MvPolynomial.isHomogeneous_X ℝ j)
  rw [MvPolynomial.as_sum F, map_sum]
  refine MvPolynomial.IsHomogeneous.sum _ _ n fun d hd => ?_
  have hdeg : ∑ i ∈ d.support, d i = n := by
    have := hF (MvPolynomial.mem_support_iff.mp hd); simpa [Finsupp.weight_apply, Finsupp.sum] using this
  have hmon : linPullback M (MvPolynomial.monomial d (F.coeff d)) =
      MvPolynomial.C (F.coeff d) * ∏ i ∈ d.support, (linPullback M (MvPolynomial.X i)) ^ d i := by
    rw [MvPolynomial.monomial_eq, Finsupp.prod, map_mul, map_prod]
    have hC : linPullback M (MvPolynomial.C (F.coeff d)) = MvPolynomial.C (F.coeff d) := by simp [linPullback]
    rw [hC]; congr 1; exact Finset.prod_congr rfl fun i _ => map_pow _ _ _
  rw [hmon]
  have hprod : (∏ i ∈ d.support, (linPullback M (MvPolynomial.X i)) ^ d i).IsHomogeneous n := by
    rw [← hdeg]
    exact MvPolynomial.IsHomogeneous.prod d.support
      (fun i => (linPullback M (MvPolynomial.X i)) ^ d i) (fun i => d i)
      (fun i _ => by simpa using (hX i).pow (d i))
  simpa only [zero_add] using (MvPolynomial.isHomogeneous_C (Fin 4) (F.coeff d)).mul hprod

private theorem contDiff_eval_mvPoly_omega (F : MvPolynomial (Fin 4) ℝ) :
    ContDiff ℝ (⊤ : WithTop ℕ∞) (fun x : Space => MvPolynomial.eval x F) := by
  induction F using MvPolynomial.induction_on with
  | C a => simp only [MvPolynomial.eval_C]; exact contDiff_const
  | add p q hp hq => simp only [map_add]; exact hp.add hq
  | mul_X p i hp =>
    simp only [map_mul, MvPolynomial.eval_X]
    exact hp.mul (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i).contDiff

private theorem contDiff_eval_mvPoly (F : MvPolynomial (Fin 4) ℝ) :
    ContDiff ℝ (⊤ : ℕ∞) (fun x : Space => MvPolynomial.eval x F) :=
  (contDiff_eval_mvPoly_omega F).of_le (by simp)

private theorem hasFDerivAt_eval_mvPoly_pderiv (F : MvPolynomial (Fin 4) ℝ) (x : Space) :
    HasFDerivAt (fun y : Space => MvPolynomial.eval y F)
      (∑ i : Fin 4, MvPolynomial.eval x (MvPolynomial.pderiv i F) •
        ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i) x := by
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
    have hmul := hp.mul (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) j).hasFDerivAt (x := x)
    convert hmul using 1
    · funext y; rfl
    · apply ContinuousLinearMap.ext; intro v
      simp only [FunLike.coe_sum, Finset.sum_apply, add_apply,
        smul_apply, ContinuousLinearMap.proj_apply, smul_eq_mul, add_mul,
        Finset.sum_add_distrib]
      rw [add_comm]
      congr 1
      · rw [Finset.sum_eq_single j]
        · simp [mul_comm]
        · intro i _ hij; simp [hij.symm]
        · intro h; exact absurd (Finset.mem_univ j) h
      · rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => by ring

private theorem quarticLinePoly_eval' (F : MvPolynomial (Fin 4) ℝ) (z v : Space) (t : ℝ) :
    (quarticLinePoly F z v).eval t = MvPolynomial.eval (z + t • v) F := by
  unfold quarticLinePoly
  induction F using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq => rw [map_add, Polynomial.eval_add, map_add, hp, hq]
  | mul_X p i hp =>
    rw [map_mul, Polynomial.eval_mul, map_mul, hp]; congr 1
    simp only [MvPolynomial.aeval_X, MvPolynomial.eval_X, Polynomial.eval_add, Polynomial.eval_mul,
      Polynomial.eval_C, Polynomial.eval_X, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

private theorem quarticLinePoly_natDegree_le' {F : MvPolynomial (Fin 4) ℝ} {n : ℕ}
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

private theorem fderiv_eval_mvPoly_apply (F : MvPolynomial (Fin 4) ℝ) (x v : Space) :
    fderiv ℝ (fun y : Space => MvPolynomial.eval y F) x v =
      ∑ i : Fin 4, v i * MvPolynomial.eval x (MvPolynomial.pderiv i F) := by
  rw [(hasFDerivAt_eval_mvPoly_pderiv F x).fderiv]
  simp [mul_comm]

private theorem eval_linPullback_fderiv (M : Matrix (Fin 4) (Fin 4) ℝ)
    (F : MvPolynomial (Fin 4) ℝ) (x v : Space) :
    fderiv ℝ (fun y => MvPolynomial.eval y (linPullback M F)) x v =
      fderiv ℝ (fun y => MvPolynomial.eval y F) (M *ᵥ x) (M *ᵥ v) := by
  let L : Space →L[ℝ] Space := Matrix.mulVecLin M |>.toContinuousLinearMap
  have hcomp : (fun y => MvPolynomial.eval y (linPullback M F)) = (fun y => MvPolynomial.eval y F) ∘ L :=
    funext fun y => eval_linPullback M F y
  rw [hcomp]
  have hd : HasFDerivAt ((fun y => MvPolynomial.eval y F) ∘ L)
      ((fderiv ℝ (fun y => MvPolynomial.eval y F) (L x)).comp L) x :=
    ((contDiff_eval_mvPoly F).differentiable (by simp) (L x)).hasFDerivAt.comp x L.hasFDerivAt
  rw [hd.fderiv]; rfl

private theorem quarticLinePoly_linPullback (M : Matrix (Fin 4) (Fin 4) ℝ)
    (F : MvPolynomial (Fin 4) ℝ) (z v : Space) :
    quarticLinePoly (linPullback M F) z v = quarticLinePoly F (M *ᵥ z) (M *ᵥ v) := by
  apply Polynomial.funext; intro t
  rw [quarticLinePoly_eval', quarticLinePoly_eval', eval_linPullback, Matrix.mulVec_add, Matrix.mulVec_smul]

private theorem secondFundFormDisc_linPullback (M : Matrix (Fin 4) (Fin 4) ℝ)
    (F : MvPolynomial (Fin 4) ℝ) (z e₁ e₂ : Space) :
    secondFundFormDisc (linPullback M F) z e₁ e₂ =
      secondFundFormDisc F (M *ᵥ z) (M *ᵥ e₁) (M *ᵥ e₂) := by
  simp only [secondFundFormDisc, quarticTaylorCoeff, quarticLinePoly_linPullback, Matrix.mulVec_add]

private theorem hasProper4RLine_linPullback_iff {M : Matrix (Fin 4) (Fin 4) ℝ} (hM : M.det ≠ 0)
    (F : MvPolynomial (Fin 4) ℝ) :
    TheoremQ.HasProper4RLine (fun x => MvPolynomial.eval x (linPullback M F)) ↔
      TheoremQ.HasProper4RLine (fun x => MvPolynomial.eval x F) := by
  have fwd (N : Matrix (Fin 4) (Fin 4) ℝ) (hN : N.det ≠ 0) (P : MvPolynomial (Fin 4) ℝ)
      (h : TheoremQ.HasProper4RLine (fun x => MvPolynomial.eval x (linPullback N P))) :
      TheoremQ.HasProper4RLine (fun x => MvPolynomial.eval x P) := by
    obtain ⟨u, v, huv, ⟨a₀, b₀, hreg⟩, a, b, hdist, hroots⟩ := h
    have hli : LinearIndependent ℝ ![N *ᵥ u, N *ᵥ v] := by
      rw [LinearIndependent.pair_iff] at huv ⊢
      intro r s hrs
      apply huv r s
      exact Matrix.mulVec_injective_of_det_ne_zero hN
        (by rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul, Matrix.mulVec_zero]; exact hrs)
    refine ⟨N *ᵥ u, N *ᵥ v, hli, ⟨a₀, b₀, ?_⟩, a, b, hdist, fun i => ?_⟩
    · simpa [eval_linPullback, Matrix.mulVec_add, Matrix.mulVec_smul] using hreg
    · simpa [eval_linPullback, Matrix.mulVec_add, Matrix.mulVec_smul] using hroots i
  refine ⟨fwd M hM F, fun h => fwd M⁻¹ (by rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hM)
    (linPullback M F) (by rwa [linPullback_comp, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM), linPullback_one])⟩

/-- **Bézout vanishing on an open graph patch:**
If `G` is an irreducible homogeneous quartic with `∂G/∂X₃(1, 0, 0, 0) ≠ 0` and `Q` is a
homogeneous polynomial of degree `d < 4` vanishing on an open graph patch `(1, x, y, h(x, y))`
contained in `{G = 0}`, then `Q = 0`. -/
private theorem eq_zero_of_vanishes_on_graph_patch
    (G Q : MvPolynomial (Fin 4) ℝ) (hG_hom : G.IsHomogeneous 4) (hG_irr : Irreducible G)
    {d : ℕ} (hd : d < 4) (hQ_hom : Q.IsHomogeneous d)
    (hGw0 : MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 3 G) ≠ 0)
    (h : ℝ × ℝ → ℝ) (p₀ : ℝ × ℝ) (r : ℝ) (hr : 0 < r)
    (hG_van : ∀ p ∈ Metric.ball p₀ r, MvPolynomial.eval ![1, p.1, p.2, h p] G = 0)
    (hQ_van : ∀ p ∈ Metric.ball p₀ r, MvPolynomial.eval ![1, p.1, p.2, h p] Q = 0) :
    Q = 0 := by
  classical
  by_contra hQ_ne
  -- Permute variables so variable 3 (w) becomes variable 0 in `finSuccEquiv`
  let σ : Equiv.Perm (Fin 4) := Equiv.swap 0 3
  let G' : MvPolynomial (Fin 4) ℝ := MvPolynomial.rename σ G
  let Q' : MvPolynomial (Fin 4) ℝ := MvPolynomial.rename σ Q
  have hG'_irr : Irreducible G' :=
    (MulEquiv.irreducible_iff (MvPolynomial.renameEquiv ℝ σ).toRingEquiv.toMulEquiv).mpr hG_irr
  have hG'_ndvd : ¬ (G' ∣ Q') := by
    rintro ⟨H, hH⟩
    have hdvd : G ∣ Q := ⟨MvPolynomial.rename σ.symm H, by
      have := congrArg (MvPolynomial.rename σ.symm) hH
      simpa [G', Q', MvPolynomial.rename_rename] using this⟩
    obtain ⟨K, hK⟩ := hdvd
    have hK_ne : K ≠ 0 := fun h0 => hQ_ne (by rw [hK, h0, mul_zero])
    have hhom := isHomogeneous_of_mul (p := G) (q := K) (n := d) (hK ▸ hQ_hom) (hK ▸ hQ_ne)
    have hG_deg : G.totalDegree = 4 := hG_hom.totalDegree hG_irr.ne_zero
    have hQ_deg : Q.totalDegree = d := hQ_hom.totalDegree hQ_ne
    have hsum_deg := hhom.2.2
    rw [hG_deg] at hsum_deg; omega
  -- Dehomogenize at X₀ = 1 (which in G' is variable 3, since σ 0 = 3 and σ 3 = 0)
  -- Instead, do Bézout directly in `(MvPolynomial (Fin 3) ℝ)[W]` via `finSuccEquiv` on `G', Q'`!
  let R := MvPolynomial (Fin 3) ℝ
  let K := FractionRing R
  let ι : R →+* K := algebraMap R K
  have hι_inj : Function.Injective ι := IsFractionRing.injective R K
  let PG : Polynomial R := MvPolynomial.finSuccEquiv ℝ 3 G'
  let PQ : Polynomial R := MvPolynomial.finSuccEquiv ℝ 3 Q'
  have hPG_irr : Irreducible PG :=
    (MulEquiv.irreducible_iff (MvPolynomial.finSuccEquiv ℝ 3).toRingEquiv.toMulEquiv).mpr hG'_irr
  have hPG_deg : 1 ≤ PG.natDegree := by
    by_contra hlt
    have hC := Polynomial.eq_C_of_natDegree_eq_zero (by omega : PG.natDegree = 0)
    have hren_fin (r : R) : MvPolynomial.finSuccEquiv ℝ 3 (MvPolynomial.rename Fin.succ r) = Polynomial.C r := by
      induction r using MvPolynomial.induction_on with
      | C a =>
        have h1 : MvPolynomial.finSuccEquiv ℝ 3 (MvPolynomial.C a) = Polynomial.C (MvPolynomial.C a) := by
          rw [← MvPolynomial.algebraMap_eq, AlgEquiv.commutes]; rfl
        rw [MvPolynomial.rename_C, h1]
      | add p q hp hq => rw [map_add, map_add, Polynomial.C_add, hp, hq]
      | mul_X p i ih =>
        rw [map_mul, MvPolynomial.rename_X, map_mul, MvPolynomial.finSuccEquiv_X_succ, Polynomial.C_mul, ih]
    have hpd_ren (r : R) : MvPolynomial.pderiv 0 (MvPolynomial.rename Fin.succ r) = 0 := by
      induction r using MvPolynomial.induction_on with
      | C a => rw [MvPolynomial.rename_C, MvPolynomial.pderiv_C]
      | add p q hp hq => rw [map_add, map_add, hp, hq, add_zero]
      | mul_X p i ih =>
        rw [map_mul, MvPolynomial.rename_X, MvPolynomial.pderiv_mul, ih, MvPolynomial.pderiv_X,
          Pi.single_eq_of_ne (Fin.succ_ne_zero i)]; simp
    have h0 : MvPolynomial.pderiv 0 G' = 0 := by
      have hG'eq : G' = MvPolynomial.rename Fin.succ (PG.coeff 0) := by
        apply (MvPolynomial.finSuccEquiv ℝ 3).injective
        change PG = MvPolynomial.finSuccEquiv ℝ 3 (MvPolynomial.rename Fin.succ (PG.coeff 0))
        rw [hren_fin, ← hC]
      rw [hG'eq]; exact hpd_ren (PG.coeff 0)
    apply hGw0
    have hev_pderiv : MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 3 G) =
        MvPolynomial.eval (![1, 0, 0, 0] ∘ σ.symm) (MvPolynomial.pderiv 0 G') := by
      have hren (P : MvPolynomial (Fin 4) ℝ) :
          MvPolynomial.pderiv 0 (MvPolynomial.rename σ P) = MvPolynomial.rename σ (MvPolynomial.pderiv 3 P) := by
        induction P using MvPolynomial.induction_on with
        | C a => simp
        | add p q hp hq => simp [map_add, hp, hq]
        | mul_X p i ih =>
          rw [map_mul, MvPolynomial.rename_X, MvPolynomial.pderiv_mul, ih, MvPolynomial.pderiv_X,
            MvPolynomial.pderiv_mul, MvPolynomial.pderiv_X, map_add, map_mul, map_mul, MvPolynomial.rename_X]
          congr 1; congr 1
          have hiff : σ i = 0 ↔ i = 3 := by
            constructor <;> intro hi
            · have := congrArg σ.symm hi; simpa [σ] using this
            · subst hi; simp [σ]
          by_cases hi : i = 3
          · subst hi; simp [σ]
          · have hsi : σ i ≠ 0 := fun h => hi (hiff.mp h)
            simp [Pi.single_eq_of_ne hsi, Pi.single_eq_of_ne hi]
      rw [show G' = MvPolynomial.rename σ G from rfl, hren, MvPolynomial.eval_rename]
      exact congrArg (fun f => MvPolynomial.eval f (MvPolynomial.pderiv 3 G)) (by funext i; simp [Function.comp])
    rw [hev_pderiv, h0, map_zero]
  have hPG_prim : PG.IsPrimitive := Polynomial.isPrimitive_iff_isUnit_of_C_dvd.mpr fun r ⟨H, hH⟩ => by
    rcases hPG_irr.isUnit_or_isUnit hH with hrU | hHU
    · exact Polynomial.isUnit_C.mp hrU
    · exfalso; have hle := Polynomial.natDegree_mul_le (p := Polynomial.C r) (q := H)
      rw [← hH, Polynomial.natDegree_C, Polynomial.natDegree_eq_zero_of_isUnit hHU, add_zero] at hle; omega
  have hPGK_irr : Irreducible (PG.map ι) :=
    (Polynomial.IsPrimitive.irreducible_iff_irreducible_map_fraction_map hPG_prim).mp hPG_irr
  have hPGK_ndvd : ¬ (PG.map ι ∣ PQ.map ι) := fun hdvd => by
    have hdvdR : PG ∣ PQ :=
      (Polynomial.IsPrimitive.dvd_iff_fraction_map_dvd_fraction_map K hPG_prim).mpr hdvd
    obtain ⟨H, hH⟩ := hdvdR
    exact hG'_ndvd ⟨(MvPolynomial.finSuccEquiv ℝ 3).symm H, by
      apply (MvPolynomial.finSuccEquiv ℝ 3).injective
      rw [map_mul, (MvPolynomial.finSuccEquiv ℝ 3).apply_symm_apply]
      exact hH⟩
  obtain ⟨AK, BK, hbez⟩ := hPGK_irr.coprime_iff_not_dvd.mpr hPGK_ndvd
  let S : Finset (Fin 2 × ℕ) :=
    (AK.support.image fun n => ((0 : Fin 2), n)) ∪ (BK.support.image fun n => ((1 : Fin 2), n))
  obtain ⟨d₀, hd₀⟩ := IsLocalization.exist_integer_multiples (nonZeroDivisors R) S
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
  have hmap_sum (P : Polynomial K) (f : ℕ → R) (hf : ∀ n, ι (f n) = ι d₀.1 * P.coeff n) :
      (∑ n ∈ P.support, Polynomial.monomial n (f n)).map ι = Polynomial.C (ι d₀.1) * P := by
    ext n; rw [Polynomial.coeff_map, Polynomial.coeff_C_mul, ← Polynomial.lcoeff_apply, map_sum]
    simp only [Polynomial.lcoeff_apply, Polynomial.coeff_monomial, Finsupp.single_apply, Finset.sum_ite_eq']
    split_ifs with hn
    · exact hf n
    · simp [Polynomial.notMem_support_iff.mp hn]
  have hbezR : A * PG + B * PQ = Polynomial.C d₀.1 := by
    apply Polynomial.map_injective ι hι_inj
    rw [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_mul, Polynomial.map_C,
      hmap_sum AK aR haR, hmap_sum BK bR hbR]
    calc Polynomial.C (ι d₀.1) * AK * PG.map ι + Polynomial.C (ι d₀.1) * BK * PQ.map ι
        = Polynomial.C (ι d₀.1) * (AK * PG.map ι + BK * PQ.map ι) := by ring
      _ = Polynomial.C (ι d₀.1) := by rw [hbez, mul_one]
  -- Evaluate `d₀.1` on the open cone `t • ![p.1, p.2, 1]`!
  have hd₀_van (t : ℝ) (ht : t ≠ 0) (p : ℝ × ℝ) (hp : p ∈ Metric.ball p₀ r) :
      MvPolynomial.eval ![t * p.1, t * p.2, t] d₀.1 = 0 := by
    let y : Fin 3 → ℝ := ![t * p.1, t * p.2, t]
    let w : ℝ := t * h p
    have hcons : (Fin.cons w y : Space) ∘ σ = t • ![1, p.1, p.2, h p] := by
      ext i; fin_cases i <;> simp [σ, y, w, Equiv.swap_apply_def]
    have hPG_z : (PG.map (MvPolynomial.eval y)).eval w = 0 := by
      rw [mvPoly_eval_finSucc', show G' = MvPolynomial.rename σ G from rfl, MvPolynomial.eval_rename,
        hcons, hG_hom.eval_smul, hG_van p hp, mul_zero]
    have hPQ_z : (PQ.map (MvPolynomial.eval y)).eval w = 0 := by
      rw [mvPoly_eval_finSucc', show Q' = MvPolynomial.rename σ Q from rfl, MvPolynomial.eval_rename,
        hcons, hQ_hom.eval_smul, hQ_van p hp, mul_zero]
    have hm := congrArg (fun f : Polynomial R => Polynomial.eval w (f.map (MvPolynomial.eval y))) hbezR
    simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_C, Polynomial.eval_add,
      Polynomial.eval_mul, Polynomial.eval_C, hPG_z, hPQ_z, mul_zero, add_zero] at hm
    exact hm.symm
  -- The image `{(t*p.1, t*p.2, t) : t ∈ (1-δ, 1+δ), p ∈ ball p₀ r}` contains a box around `(p₀.1, p₀.2, 1)`!
  let ε : ℝ := min (1 / 2) (r / (2 * (|p₀.1| + |p₀.2| + 2)))
  have hε : 0 < ε := lt_min (by norm_num) (div_pos hr (by positivity))
  apply nonZeroDivisors.ne_zero d₀.2
  refine mvPoly_eq_zero_of_box' d₀.1 ![p₀.1, p₀.2, 1] ε hε fun v hv => ?_
  have hv2 : |v 2 - 1| < 1 / 2 := (hv 2).trans_le (min_le_left _ _)
  have ht_pos : 1 / 2 < v 2 := by linarith [(abs_lt.mp hv2).1]
  have ht_ne : v 2 ≠ 0 := by linarith
  let p : ℝ × ℝ := (v 0 / v 2, v 1 / v 2)
  have hv_eq : v = ![v 2 * p.1, v 2 * p.2, v 2] := by
    ext i; fin_cases i <;> simp [p, mul_div_cancel₀ _ ht_ne]
  rw [hv_eq]
  refine hd₀_van (v 2) ht_ne p ?_
  rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
  have hbd (a b : ℝ) (hab : |a - b| < ε) (hba : |b| ≤ |p₀.1| + |p₀.2|) :
      |a / v 2 - b| < r := by
    have h1 : |a - v 2 * b| = |(a - b) - (v 2 - 1) * b| := by congr 1; ring
    have h2 : |a - v 2 * b| ≤ |a - b| + |v 2 - 1| * |b| := by
      rw [h1]; exact (abs_sub _ _).trans (by rw [abs_mul])
    have h3 : |a / v 2 - b| = |a - v 2 * b| / v 2 := by
      rw [show a / v 2 - b = (a - v 2 * b) / v 2 by field_simp [ht_ne], abs_div,
        abs_of_pos (show 0 < v 2 by linarith)]
    rw [h3, div_lt_iff₀ (by linarith : 0 < v 2)]
    have hε2 : ε ≤ r / (2 * (|p₀.1| + |p₀.2| + 2)) := min_le_right _ _
    have hε_mul : ε * (|p₀.1| + |p₀.2| + 2) ≤ r / 2 := by
      have hpos : 0 < |p₀.1| + |p₀.2| + 2 := by positivity
      have := mul_le_mul_of_nonneg_right hε2 hpos.le
      rwa [show r / (2 * (|p₀.1| + |p₀.2| + 2)) * (|p₀.1| + |p₀.2| + 2) = r / 2 by field_simp [hpos.ne']] at this
    have hv2_lt : |v 2 - 1| < ε := hv 2
    have h2_le : |a - v 2 * b| < ε + ε * (|p₀.1| + |p₀.2|) := by
      have hmul : |v 2 - 1| * |b| ≤ ε * (|p₀.1| + |p₀.2|) :=
        mul_le_mul hv2_lt.le hba (abs_nonneg b) hε.le
      linarith
    have hlt1 : ε + ε * (|p₀.1| + |p₀.2|) < r / 2 := by
      have hlin : ε + ε * (|p₀.1| + |p₀.2|) + ε = ε * (|p₀.1| + |p₀.2| + 2) := by ring
      linarith [hε, hε_mul, hlin]
    have hhalf : r / 2 < r * v 2 := by nlinarith [hr, ht_pos]
    linarith
  exact ⟨by simpa [Real.dist_eq] using hbd (v 0) p₀.1 (hv 0) (by linarith [abs_nonneg p₀.2]),
    by simpa [Real.dist_eq] using hbd (v 1) p₀.2 (hv 1) (by linarith [abs_nonneg p₀.1])⟩

/-- **Smooth implicit graph theorem for a normalized quartic `G`:**
If `G(1, 0, 0, 0) = 0`, `dG(0, 1, 0, 0) = dG(0, 0, 1, 0) = 0`, `dG(0, 0, 0, 1) = 1`,
there is an open ball `B(0, r) ⊂ ℝ × ℝ` and a `C^∞` graph `h : ℝ × ℝ → ℝ` with
`h(0, 0) = 0`, `fderiv h (0, 0) = 0`, `G(1, x, y, h(x, y)) = 0`, and `∂G/∂X₃(1, x, y, h(x, y)) ≠ 0`. -/
private theorem exists_smooth_graph_normalized
    (G : MvPolynomial (Fin 4) ℝ)
    (hG0 : MvPolynomial.eval ![1, 0, 0, 0] G = 0)
    (hGx : MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 1 G) = 0)
    (hGy : MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 2 G) = 0)
    (hGw : MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 3 G) = 1) :
    ∃ (r : ℝ) (h : ℝ × ℝ → ℝ), 0 < r ∧
      ContDiffOn ℝ (⊤ : ℕ∞) h (Metric.ball 0 r) ∧
      h (0, 0) = 0 ∧ fderiv ℝ h (0, 0) = 0 ∧
      (∀ p ∈ Metric.ball 0 r, MvPolynomial.eval ![1, p.1, p.2, h p] G = 0) ∧
      (∀ p ∈ Metric.ball 0 r, MvPolynomial.eval ![1, p.1, p.2, h p] (MvPolynomial.pderiv 3 G) ≠ 0) := by
  let embed : (ℝ × ℝ) × ℝ → Space := fun q => ![1, q.1.1, q.1.2, q.2]
  have hembed_cd : ContDiff ℝ (⊤ : WithTop ℕ∞) embed := by
    refine contDiff_pi.mpr fun i => ?_
    fin_cases i
    · exact contDiff_const
    · exact contDiff_fst.comp contDiff_fst
    · exact contDiff_snd.comp contDiff_fst
    · exact contDiff_snd
  let g : (ℝ × ℝ) × ℝ → ℝ := fun q => MvPolynomial.eval (embed q) G
  have hg_cd : ContDiff ℝ (⊤ : WithTop ℕ∞) g := (contDiff_eval_mvPoly_omega G).comp hembed_cd
  let Φ : (ℝ × ℝ) × ℝ → (ℝ × ℝ) × ℝ := fun q => (q.1, g q)
  have hΦ_cd : ContDiff ℝ (⊤ : WithTop ℕ∞) Φ := contDiff_fst.prodMk hg_cd
  have hΦ0 : Φ ((0, 0), 0) = ((0, 0), 0) := by
    ext <;> simp [Φ, g, embed, hG0]
  have hembed_fd : HasFDerivAt embed
      (ContinuousLinearMap.pi fun i : Fin 4 =>
        match i with
        | 0 => 0
        | 1 => (ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ (ℝ × ℝ) ℝ)
        | 2 => (ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ (ℝ × ℝ) ℝ)
        | 3 => ContinuousLinearMap.snd ℝ (ℝ × ℝ) ℝ) ((0, 0), 0) := by
    refine hasFDerivAt_pi.mpr fun i => ?_
    fin_cases i
    · exact hasFDerivAt_const _ _
    · exact (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.comp _ (ContinuousLinearMap.fst ℝ (ℝ × ℝ) ℝ).hasFDerivAt
    · exact (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp _ (ContinuousLinearMap.fst ℝ (ℝ × ℝ) ℝ).hasFDerivAt
    · exact (ContinuousLinearMap.snd ℝ (ℝ × ℝ) ℝ).hasFDerivAt
  have hg_fd : HasFDerivAt g (ContinuousLinearMap.snd ℝ (ℝ × ℝ) ℝ) ((0, 0), 0) := by
    have hcomp : HasFDerivAt g
        ((∑ i : Fin 4, MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv i G) •
          ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i).comp
          (ContinuousLinearMap.pi fun i : Fin 4 =>
            match i with
            | 0 => 0
            | 1 => (ContinuousLinearMap.fst ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ (ℝ × ℝ) ℝ)
            | 2 => (ContinuousLinearMap.snd ℝ ℝ ℝ).comp (ContinuousLinearMap.fst ℝ (ℝ × ℝ) ℝ)
            | 3 => ContinuousLinearMap.snd ℝ (ℝ × ℝ) ℝ)) ((0, 0), 0) := by
      change HasFDerivAt ((fun y => MvPolynomial.eval y G) ∘ embed) _ ((0, 0), 0)
      exact (show HasFDerivAt (fun y => MvPolynomial.eval y G) _ (embed ((0, 0), 0)) by
        simpa [embed] using hasFDerivAt_eval_mvPoly_pderiv G ![1, 0, 0, 0]).comp ((0, 0), 0) hembed_fd
    convert hcomp using 1
    apply ContinuousLinearMap.ext; rintro ⟨⟨dx, dy⟩, dw⟩
    simp [Fin.sum_univ_four, hGx, hGy, hGw]
  have hΦ_fd : HasFDerivAt Φ
      ((ContinuousLinearEquiv.refl ℝ ((ℝ × ℝ) × ℝ) : _ →L[ℝ] _)) ((0, 0), 0) := by
    have h := (ContinuousLinearMap.fst ℝ (ℝ × ℝ) ℝ).hasFDerivAt.prodMk hg_fd
    have hfn : (fun x : (ℝ × ℝ) × ℝ => ((ContinuousLinearMap.fst ℝ (ℝ × ℝ) ℝ) x, g x)) = Φ := rfl
    have hlin : (ContinuousLinearMap.fst ℝ (ℝ × ℝ) ℝ).prod (ContinuousLinearMap.snd ℝ (ℝ × ℝ) ℝ) =
        (ContinuousLinearEquiv.refl ℝ ((ℝ × ℝ) × ℝ) : _ →L[ℝ] _) := by
      apply ContinuousLinearMap.ext; intro x; rfl
    rwa [hfn, hlin] at h
  have hne0 : (⊤ : WithTop ℕ∞) ≠ 0 := by simp
  let Ψ := hΦ_cd.contDiffAt.localInverse hΦ_fd hne0
  have hΨ_cd : ContDiffAt ℝ (⊤ : WithTop ℕ∞) Ψ ((0, 0), 0) := by
    simpa only [hΦ0] using hΦ_cd.contDiffAt.to_localInverse hΦ_fd hne0
  have hΨ_right : ∀ᶠ y in 𝓝 (((0 : ℝ), (0 : ℝ)), (0 : ℝ)), Φ (Ψ y) = y := by
    have h1 := (hΦ_cd.contDiffAt.hasStrictFDerivAt hΦ_fd hne0).eventually_right_inverse
    rw [hΦ0] at h1; exact h1
  have hΨ0 : Ψ ((0, 0), 0) = ((0, 0), 0) := by
    simpa only [hΦ0] using hΦ_cd.contDiffAt.localInverse_apply_image hΦ_fd hne0
  have hΨ_fd : HasFDerivAt Ψ (ContinuousLinearMap.id ℝ ((ℝ × ℝ) × ℝ)) ((0, 0), 0) := by
    have h1 := (hΦ_cd.contDiffAt.hasStrictFDerivAt hΦ_fd hne0).to_localInverse.hasFDerivAt
    rw [hΦ0] at h1; exact h1
  let h : ℝ × ℝ → ℝ := fun p => (Ψ (p, 0)).2
  have hh_cd : ContDiffAt ℝ (⊤ : WithTop ℕ∞) h (0, 0) :=
    contDiffAt_snd.comp _ (hΨ_cd.comp (0, 0) (contDiffAt_id.prodMk contDiffAt_const))
  have hh0 : h (0, 0) = 0 := by simp [h, hΨ0]
  have hh_fd : HasFDerivAt h (0 : (ℝ × ℝ) →L[ℝ] ℝ) (0, 0) := by
    have hzero : HasFDerivAt (fun _ : ℝ × ℝ => (0 : ℝ)) (0 : (ℝ × ℝ) →L[ℝ] ℝ) ((0 : ℝ), (0 : ℝ)) :=
      hasFDerivAt_const (0 : ℝ) ((0 : ℝ), (0 : ℝ))
    have h1 := (ContinuousLinearMap.snd ℝ (ℝ × ℝ) ℝ).hasFDerivAt.comp ((0 : ℝ), (0 : ℝ))
      (hΨ_fd.comp ((0 : ℝ), (0 : ℝ)) ((ContinuousLinearMap.id ℝ (ℝ × ℝ)).hasFDerivAt.prodMk hzero))
    convert h1 using 1
    · funext p; rfl
    · apply ContinuousLinearMap.ext; rintro ⟨dx, dy⟩; simp
  have hΦ_eq : ∀ᶠ p in 𝓝 ((0 : ℝ), (0 : ℝ)), g (p, h p) = 0 := by
    have hcont_in : Continuous (fun p : ℝ × ℝ => (p, (0 : ℝ))) := continuous_id.prodMk continuous_const
    have hev := (hcont_in.continuousAt (x := (0, 0))).tendsto.eventually hΨ_right
    filter_upwards [hev] with p hp
    have hp1 : (Ψ (p, 0)).1 = p := congrArg Prod.fst hp
    have hp2 : g (Ψ (p, 0)) = 0 := congrArg Prod.snd hp
    have heta : (p, (Ψ (p, 0)).2) = Ψ (p, 0) := Prod.ext hp1.symm rfl
    change g (p, (Ψ (p, 0)).2) = 0
    rw [heta]; exact hp2
  have hGw_ev : ∀ᶠ p in 𝓝 ((0 : ℝ), (0 : ℝ)),
      MvPolynomial.eval ![1, p.1, p.2, h p] (MvPolynomial.pderiv 3 G) ≠ 0 := by
    have hc : ContinuousAt (fun p : ℝ × ℝ => MvPolynomial.eval ![1, p.1, p.2, h p] (MvPolynomial.pderiv 3 G)) (0, 0) :=
      ((contDiff_eval_mvPoly _).continuous.continuousAt).comp
        (hembed_cd.continuous.continuousAt.comp (continuousAt_id.prodMk hh_cd.continuousAt))
    exact (isOpen_ne_fun continuous_id continuous_const).mem_nhds
      (show MvPolynomial.eval ![1, 0, 0, h (0, 0)] (MvPolynomial.pderiv 3 G) ≠ 0 by simp [hh0, hGw])
      |> hc.tendsto.eventually
  obtain ⟨U, hU_nhds, hU_cd⟩ := hh_cd.contDiffOn (m := (⊤ : ℕ∞)) (by simp) (fun _ => rfl)
  have hU_ev : ∀ᶠ p in 𝓝 ((0 : ℝ), (0 : ℝ)), p ∈ U := hU_nhds
  have hall : ∀ᶠ p in 𝓝 ((0 : ℝ), (0 : ℝ)),
      p ∈ U ∧ g (p, h p) = 0 ∧ MvPolynomial.eval ![1, p.1, p.2, h p] (MvPolynomial.pderiv 3 G) ≠ 0 :=
    hU_ev.and (hΦ_eq.and hGw_ev)
  obtain ⟨r, hr, hball⟩ := Metric.eventually_nhds_iff.mp hall
  refine ⟨r, h, hr, hU_cd.mono fun p hp => (hball hp).1, hh0, hh_fd.fderiv,
    fun p hp => (hball hp).2.1, fun p hp => (hball hp).2.2⟩

/-- **Inviscid Burgers characteristic constancy lemma (zero ODE existence theorems!):**
If `m` is `C¹` on an open set `U ⊆ ℝ × ℝ` and `fderiv ℝ m p (1, m p) = 0` on `U`,
then along every straight line `φ(t) = (q.1 + t, q.2 + t * m q)` staying in `U`,
`m (φ t) = m q`. -/
private theorem const_along_characteristic_of_burgers
    {U : Set (ℝ × ℝ)} (hU : IsOpen U) {m : ℝ × ℝ → ℝ} (hm : ContDiffOn ℝ 1 m U)
    (hburg : ∀ p ∈ U, fderiv ℝ m p (1, m p) = 0)
    {q : ℝ × ℝ} {a b : ℝ} (ha : a ≤ 0) (hb : 0 ≤ b)
    (hseg : ∀ t ∈ Icc a b, (q.1 + t, q.2 + t * m q) ∈ U) :
    ∀ t ∈ Icc a b, m (q.1 + t, q.2 + t * m q) = m q := by
  let m₀ : ℝ := m q
  let φ : ℝ → ℝ × ℝ := fun t => (q.1 + t, q.2 + t * m₀)
  let e : ℝ → ℝ := fun t => m (φ t) - m₀
  let my : ℝ × ℝ → ℝ := fun p => fderiv ℝ m p (0, 1)
  have hmy_cont : ContinuousOn (fun t => |my (φ t)|) (Icc a b) := by
    have hm_fd : ContinuousOn (fderiv ℝ m) U := hm.continuousOn_fderiv_of_isOpen hU le_rfl
    have hφ_cont : Continuous φ := (continuous_const.add continuous_id).prodMk
      (continuous_const.add (continuous_id.mul continuous_const))
    have h1 : ContinuousOn (fun t => fderiv ℝ m (φ t)) (Icc a b) :=
      hm_fd.comp hφ_cont.continuousOn hseg
    have h2 : ContinuousOn (fun t => my (φ t)) (Icc a b) :=
      ((ContinuousLinearMap.apply ℝ ℝ ((0 : ℝ), (1 : ℝ))).continuous).comp_continuousOn h1
    exact continuous_abs.comp_continuousOn h2
  obtain ⟨K₀, hK₀⟩ := isCompact_Icc.exists_bound_of_continuousOn hmy_cont
  let K : ℝ := max K₀ 0 + 1
  have hK_bd (t : ℝ) (ht : t ∈ Icc a b) : |my (φ t)| ≤ K := by
    have h1 := hK₀ t ht
    rw [Real.norm_eq_abs, abs_abs] at h1
    dsimp [K]; linarith [le_max_left K₀ 0]
  have he_deriv (t : ℝ) (ht : t ∈ Icc a b) : HasDerivAt e (-e t * my (φ t)) t := by
    have hφ2 : HasDerivAt (fun s : ℝ => q.2 + s * m₀) m₀ t := by
      simpa [one_mul] using ((hasDerivAt_id t).mul_const m₀).const_add q.2
    have hφ_d : HasDerivAt φ (1, m₀) t :=
      ((hasDerivAt_id t).const_add q.1).prodMk hφ2
    have hm_d : HasFDerivAt m (fderiv ℝ m (φ t)) (φ t) :=
      (hm.differentiableOn one_ne_zero (φ t) (hseg t ht)).differentiableAt (hU.mem_nhds (hseg t ht)) |>.hasFDerivAt
    have hcomp := (hm_d.comp_hasDerivAt t hφ_d).sub_const m₀
    have hlin : fderiv ℝ m (φ t) (1, m₀) = -e t * my (φ t) := by
      have hsplit : ((1 : ℝ), m₀) = ((1 : ℝ), m (φ t)) + (-e t) • ((0 : ℝ), (1 : ℝ)) := by
        ext <;> simp [e, m₀]
      rw [hsplit, map_add, map_smul, hburg (φ t) (hseg t ht), zero_add, smul_eq_mul]
    simpa [e, hlin] using hcomp
  have he0 : e 0 = 0 := by simp [e, φ, m₀]
  -- Forward on `[0, b]`: `d/dt (e(t)^2 * exp(-2 K t)) ≤ 0`
  have hfwd : ∀ t ∈ Icc (0 : ℝ) b, e t = 0 := fun t ht => by
    let g : ℝ → ℝ := fun s => (e s) ^ 2 * Real.exp (-(2 * K) * s)
    have hg_d (s : ℝ) (hs : s ∈ Icc (0 : ℝ) b) :
        HasDerivAt g (2 * e s * (-e s * my (φ s) - K * e s) * Real.exp (-(2 * K) * s)) s := by
      have h1 := ((he_deriv s ⟨ha.trans hs.1, hs.2⟩).pow 2).mul
        (((hasDerivAt_id s).const_mul (-(2 * K))).exp)
      convert h1 using 1
      · funext x; rfl
      · simp only [Pi.pow_apply, id_eq, Nat.reduceSub, pow_one, mul_one]; ring
    have hg_anti : AntitoneOn g (Icc 0 b) := by
      refine antitoneOn_of_deriv_nonpos (convex_Icc 0 b)
        (fun s hs => (hg_d s hs).continuousAt.continuousWithinAt)
        (fun s hs => (hg_d s (interior_subset hs)).differentiableAt.differentiableWithinAt)
        fun s hs => ?_
      have hs' : s ∈ Icc 0 b := interior_subset hs
      rw [(hg_d s hs').deriv]
      have hbd := hK_bd s ⟨ha.trans hs'.1, hs'.2⟩
      have hmul : 2 * e s * (-e s * my (φ s) - K * e s) = -2 * (e s) ^ 2 * (my (φ s) + K) := by ring
      rw [hmul]
      have hpos1 : 0 ≤ my (φ s) + K := by linarith [(abs_le.mp hbd).1]
      exact mul_nonpos_of_nonpos_of_nonneg (by nlinarith [sq_nonneg (e s)]) (Real.exp_pos _).le
    have hle : g t ≤ g 0 := hg_anti ⟨le_rfl, hb⟩ ht ht.1
    have hge : 0 ≤ g t := mul_nonneg (sq_nonneg _) (Real.exp_pos _).le
    have hg0 : g 0 = 0 := by simp [g, he0]
    have hgt0 : g t = 0 := le_antisymm (hle.trans_eq hg0) hge
    exact sq_eq_zero_iff.mp ((mul_eq_zero.mp hgt0).resolve_right (Real.exp_pos _).ne')
  -- Backward on `[a, 0]`: `d/dt (e(t)^2 * exp(2 K t)) ≥ 0`
  have hbwd : ∀ t ∈ Icc a (0 : ℝ), e t = 0 := fun t ht => by
    let g : ℝ → ℝ := fun s => (e s) ^ 2 * Real.exp ((2 * K) * s)
    have hg_d (s : ℝ) (hs : s ∈ Icc a (0 : ℝ)) :
        HasDerivAt g (2 * e s * (-e s * my (φ s) + K * e s) * Real.exp ((2 * K) * s)) s := by
      have h1 := ((he_deriv s ⟨hs.1, hs.2.trans hb⟩).pow 2).mul
        (((hasDerivAt_id s).const_mul (2 * K)).exp)
      convert h1 using 1
      · funext x; rfl
      · simp only [Pi.pow_apply, id_eq, Nat.reduceSub, pow_one, mul_one]; ring
    have hg_mono : MonotoneOn g (Icc a 0) := by
      refine monotoneOn_of_deriv_nonneg (convex_Icc a 0)
        (fun s hs => (hg_d s hs).continuousAt.continuousWithinAt)
        (fun s hs => (hg_d s (interior_subset hs)).differentiableAt.differentiableWithinAt)
        fun s hs => ?_
      have hs' : s ∈ Icc a 0 := interior_subset hs
      rw [(hg_d s hs').deriv]
      have hbd := hK_bd s ⟨hs'.1, hs'.2.trans hb⟩
      have hmul : 2 * e s * (-e s * my (φ s) + K * e s) = 2 * (e s) ^ 2 * (K - my (φ s)) := by ring
      rw [hmul]
      have hpos1 : 0 ≤ K - my (φ s) := by linarith [(abs_le.mp hbd).2]
      exact mul_nonneg (by nlinarith [sq_nonneg (e s)]) (Real.exp_pos _).le
    have hle : g t ≤ g 0 := hg_mono ht ⟨ha, le_rfl⟩ ht.2
    have hge : 0 ≤ g t := mul_nonneg (sq_nonneg _) (Real.exp_pos _).le
    have hg0 : g 0 = 0 := by simp [g, he0]
    have hgt0 : g t = 0 := le_antisymm (hle.trans_eq hg0) hge
    exact sq_eq_zero_iff.mp ((mul_eq_zero.mp hgt0).resolve_right (Real.exp_pos _).ne')
  intro t ht
  have het : e t = 0 := if ht0 : 0 ≤ t then hfwd t ⟨ht0, ht.2⟩ else hbwd t ⟨ht.1, le_of_not_ge ht0⟩
  exact sub_eq_zero.mp het

/-- Clairaut symmetry of mixed second partial derivatives for `C^∞` functions on an open set in `ℝ × ℝ`. -/
private lemma clairaut_symm {U : Set (ℝ × ℝ)} (hU : IsOpen U) {f : ℝ × ℝ → ℝ}
    (hf : ContDiffOn ℝ (⊤ : ℕ∞) f U) {q : ℝ × ℝ} (hq : q ∈ U) :
    fderiv ℝ (fun q' => fderiv ℝ f q' (0, 1)) q (1, 0) =
      fderiv ℝ (fun q' => fderiv ℝ f q' (1, 0)) q (0, 1) := by
  have hfd : HasFDerivAt (fderiv ℝ f) (fderiv ℝ (fderiv ℝ f) q) q :=
    ((hf.fderiv_of_isOpen hU (m := (⊤ : ℕ∞)) (by simp)).differentiableOn (by simp) q hq).differentiableAt
      (hU.mem_nhds hq) |>.hasFDerivAt
  have h1 : fderiv ℝ (fun q' => fderiv ℝ f q' (0, 1)) q =
      (ContinuousLinearMap.apply ℝ ℝ ((0 : ℝ), (1 : ℝ))).comp (fderiv ℝ (fderiv ℝ f) q) :=
    ((ContinuousLinearMap.apply ℝ ℝ ((0 : ℝ), (1 : ℝ))).hasFDerivAt.comp q hfd).fderiv
  have h2 : fderiv ℝ (fun q' => fderiv ℝ f q' (1, 0)) q =
      (ContinuousLinearMap.apply ℝ ℝ ((1 : ℝ), (0 : ℝ))).comp (fderiv ℝ (fderiv ℝ f) q) :=
    ((ContinuousLinearMap.apply ℝ ℝ ((1 : ℝ), (0 : ℝ))).hasFDerivAt.comp q hfd).fderiv
  rw [h1, h2]
  exact (hf.contDiffAt (hU.mem_nhds hq)).isSymmSndFDerivAt (by simp) (1, 0) (0, 1)

/-- Second- and third-order Taylor identities along a smooth implicit graph `G(1, x, y, h(x, y)) = 0`. -/
private theorem graph_taylor_identities
    (G : MvPolynomial (Fin 4) ℝ) (hG_hom : G.IsHomogeneous 4)
    {r : ℝ} {h : ℝ × ℝ → ℝ} (hh : ContDiffOn ℝ (⊤ : ℕ∞) h (Metric.ball 0 r))
    (hG_van : ∀ p ∈ Metric.ball 0 r, MvPolynomial.eval ![1, p.1, p.2, h p] G = 0)
    {p : ℝ × ℝ} (hp : p ∈ Metric.ball 0 r) (u₁ u₂ : ℝ) :
    let hx : ℝ × ℝ → ℝ := fun q => fderiv ℝ h q (1, 0)
    let hy : ℝ × ℝ → ℝ := fun q => fderiv ℝ h q (0, 1)
    let hxx : ℝ × ℝ → ℝ := fun q => fderiv ℝ hx q (1, 0)
    let hxy : ℝ × ℝ → ℝ := fun q => fderiv ℝ hx q (0, 1)
    let hyy : ℝ × ℝ → ℝ := fun q => fderiv ℝ hy q (0, 1)
    let z : Space := ![1, p.1, p.2, h p]
    let v : Space := ![0, u₁, u₂, u₁ * hx p + u₂ * hy p]
    let Gw : ℝ := MvPolynomial.eval z (MvPolynomial.pderiv 3 G)
    let Q₂ : ℝ := u₁ ^ 2 * hxx p + 2 * u₁ * u₂ * hxy p + u₂ ^ 2 * hyy p
    let Q₃ : ℝ := u₁ ^ 3 * fderiv ℝ hxx p (1, 0) + 3 * u₁ ^ 2 * u₂ * fderiv ℝ hxx p (0, 1) +
        3 * u₁ * u₂ ^ 2 * fderiv ℝ hxy p (0, 1) + u₂ ^ 3 * fderiv ℝ hyy p (0, 1)
    fderiv ℝ (fun x => MvPolynomial.eval x G) z v = 0 ∧
    2 * quarticTaylorCoeff G z 2 v + Gw * Q₂ = 0 ∧
    (Q₂ = 0 → 6 * quarticTaylorCoeff G z 3 v + Gw * Q₃ = 0) := by
  intro hx hy hxx hxy hyy z v Gw Q₂ Q₃
  have hU_open : IsOpen (Metric.ball (0 : ℝ × ℝ) r) := Metric.isOpen_ball
  -- Smoothness of partial derivatives on `ball 0 r`
  have hh_at (q : ℝ × ℝ) (hq : q ∈ Metric.ball 0 r) : ContDiffAt ℝ (⊤ : ℕ∞) h q :=
    hh.contDiffAt (hU_open.mem_nhds hq)
  have hpart_cd (f : ℝ × ℝ → ℝ) (hf : ContDiffOn ℝ (⊤ : ℕ∞) f (Metric.ball 0 r)) (w : ℝ × ℝ) :
      ContDiffOn ℝ (⊤ : ℕ∞) (fun q => fderiv ℝ f q w) (Metric.ball 0 r) :=
    ((ContinuousLinearMap.apply ℝ ℝ w).contDiff.comp_contDiffOn
      (hf.fderiv_of_isOpen hU_open (m := (⊤ : ℕ∞)) (by simp)))
  have hhx_cd : ContDiffOn ℝ (⊤ : ℕ∞) hx (Metric.ball 0 r) := hpart_cd h hh (1, 0)
  have hhy_cd : ContDiffOn ℝ (⊤ : ℕ∞) hy (Metric.ball 0 r) := hpart_cd h hh (0, 1)
  have hhxx_cd : ContDiffOn ℝ (⊤ : ℕ∞) hxx (Metric.ball 0 r) := hpart_cd hx hhx_cd (1, 0)
  have hhxy_cd : ContDiffOn ℝ (⊤ : ℕ∞) hxy (Metric.ball 0 r) := hpart_cd hx hhx_cd (0, 1)
  have hhyy_cd : ContDiffOn ℝ (⊤ : ℕ∞) hyy (Metric.ball 0 r) := hpart_cd hy hhy_cd (0, 1)
  -- Clairaut symmetries on `ball 0 r`
  have hsymm (f : ℝ × ℝ → ℝ) (hf : ContDiffOn ℝ (⊤ : ℕ∞) f (Metric.ball 0 r))
      (q : ℝ × ℝ) (hq : q ∈ Metric.ball 0 r) :
      fderiv ℝ (fun q' => fderiv ℝ f q' (0, 1)) q (1, 0) =
        fderiv ℝ (fun q' => fderiv ℝ f q' (1, 0)) q (0, 1) :=
    clairaut_symm hU_open hf hq
  -- 1D curve `φ(t) = h(p.1 + t u₁, p.2 + t u₂)` and its derivatives up to order 3
  let γ : ℝ → ℝ × ℝ := fun t => (p.1 + t * u₁, p.2 + t * u₂)
  have hγ_d (t : ℝ) : HasDerivAt γ (u₁, u₂) t := by
    have h1 : HasDerivAt (fun s : ℝ => p.1 + s * u₁) u₁ t := by
      simpa [one_mul] using ((hasDerivAt_id t).mul_const u₁).const_add p.1
    have h2 : HasDerivAt (fun s : ℝ => p.2 + s * u₂) u₂ t := by
      simpa [one_mul] using ((hasDerivAt_id t).mul_const u₂).const_add p.2
    exact h1.prodMk h2
  have hγ_dir (f : ℝ × ℝ → ℝ) (hf : ContDiffOn ℝ (⊤ : ℕ∞) f (Metric.ball 0 r))
      (t : ℝ) (ht : γ t ∈ Metric.ball 0 r) :
      HasDerivAt (fun s => f (γ s)) (u₁ * fderiv ℝ f (γ t) (1, 0) + u₂ * fderiv ℝ f (γ t) (0, 1)) t := by
    have hfd : HasFDerivAt f (fderiv ℝ f (γ t)) (γ t) :=
      (hf.differentiableOn (by simp) (γ t) ht).differentiableAt (hU_open.mem_nhds ht) |>.hasFDerivAt
    have h1 : HasDerivAt (fun s => f (γ s)) (fderiv ℝ f (γ t) (u₁, u₂)) t :=
      hfd.comp_hasDerivAt t (hγ_d t)
    rwa [show (u₁, u₂) = u₁ • ((1 : ℝ), (0 : ℝ)) + u₂ • ((0 : ℝ), (1 : ℝ)) by ext <;> simp,
      map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at h1
  let φ : ℝ → ℝ := fun t => h (γ t)
  let φ₁ : ℝ → ℝ := fun t => u₁ * hx (γ t) + u₂ * hy (γ t)
  let φ₂ : ℝ → ℝ := fun t => u₁ ^ 2 * hxx (γ t) + 2 * u₁ * u₂ * hxy (γ t) + u₂ ^ 2 * hyy (γ t)
  have hγ_ev : ∀ᶠ t in 𝓝 (0 : ℝ), γ t ∈ Metric.ball 0 r :=
    (hU_open.preimage (by dsimp [γ]; fun_prop)).mem_nhds (by simpa [γ] using hp)
  have hφ_d : ∀ᶠ t in 𝓝 (0 : ℝ), HasDerivAt φ (φ₁ t) t :=
    hγ_ev.mono fun t ht => hγ_dir h hh t ht
  have hφ₁_d : ∀ᶠ t in 𝓝 (0 : ℝ), HasDerivAt φ₁ (φ₂ t) t := hγ_ev.mono fun t ht => by
    have h1 := ((hγ_dir hx hhx_cd t ht).const_mul u₁).add ((hγ_dir hy hhy_cd t ht).const_mul u₂)
    have hsy : fderiv ℝ hy (γ t) (1, 0) = hxy (γ t) := hsymm h hh (γ t) ht
    convert h1 using 1; dsimp [φ₂, hxx, hxy, hyy]; rw [hsy]; ring
  have hφ₂_d0 : HasDerivAt φ₂ Q₃ 0 := by
    have h0 : γ 0 ∈ Metric.ball 0 r := by simpa [γ] using hp
    have h1 := (((hγ_dir hxx hhxx_cd 0 h0).const_mul (u₁ ^ 2)).add
      ((hγ_dir hxy hhxy_cd 0 h0).const_mul (2 * u₁ * u₂))).add
      ((hγ_dir hyy hhyy_cd 0 h0).const_mul (u₂ ^ 2))
    have hs1 : fderiv ℝ hxy p (1, 0) = fderiv ℝ hxx p (0, 1) := hsymm hx hhx_cd p hp
    have hs2 : fderiv ℝ hyy p (1, 0) = fderiv ℝ hxy p (0, 1) := by
      have hhy_eq : (fun q => fderiv ℝ hy q (1, 0)) =ᶠ[𝓝 p] hxy :=
        Filter.mem_of_superset (hU_open.mem_nhds hp) fun q hq => hsymm h hh q hq
      have hfd_eq : fderiv ℝ (fun q => fderiv ℝ hy q (1, 0)) p = fderiv ℝ hxy p :=
        Filter.EventuallyEq.fderiv_eq hhy_eq
      change fderiv ℝ (fun q => fderiv ℝ hy q (0, 1)) p (1, 0) = fderiv ℝ hxy p (0, 1)
      rw [hsymm hy hhy_cd p hp, hfd_eq]
    convert h1 using 1
    simp only [γ, zero_mul, add_zero, Q₃]
    rw [hs1, hs2]; ring
  -- Expand `G(z + t • v + s • e₃)` in powers of `s = Δ(t) = φ(t) - h(p) - t * φ₁(0)`
  let e₃ : Space := ![0, 0, 0, 1]
  let Δ : ℝ → ℝ := fun t => φ t - h p - t * φ₁ 0
  let Δ₁ : ℝ → ℝ := fun t => φ₁ t - φ₁ 0
  have hΔ_d : ∀ᶠ t in 𝓝 (0 : ℝ), HasDerivAt Δ (Δ₁ t) t := hφ_d.mono fun t ht => by
    have h1 : HasDerivAt (fun s : ℝ => φ s - h p - s * φ₁ 0) (φ₁ t - 1 * φ₁ 0) t :=
      (ht.sub_const (h p)).sub ((hasDerivAt_id t).mul_const (φ₁ 0))
    simpa [Δ, Δ₁] using h1
  have hΔ₁_d : ∀ᶠ t in 𝓝 (0 : ℝ), HasDerivAt Δ₁ (φ₂ t) t := hφ₁_d.mono fun t ht => by
    simpa [Δ₁] using ht.sub_const (φ₁ 0)
  have hΔ0 : Δ 0 = 0 := by simp [Δ, φ, γ]
  have hΔ₁0 : Δ₁ 0 = 0 := by simp [Δ₁]
  have hφ₂0 : φ₂ 0 = Q₂ := by simp [φ₂, γ, Q₂]
  -- Define `P k t := quarticTaylorCoeff G (z + t • v) k e₃` (smooth polynomials in `t`)
  let P : ℕ → ℝ → ℝ := fun k t => quarticTaylorCoeff G (z + t • v) k e₃
  have hP_eval (t s : ℝ) :
      MvPolynomial.eval (z + t • v + s • e₃) G =
        P 0 t + s * P 1 t + s ^ 2 * P 2 t + s ^ 3 * P 3 t + s ^ 4 * P 4 t := by
    rw [← quarticLinePoly_eval', Polynomial.eval_eq_sum_range' (n := 5)
      (Nat.lt_succ_of_le (quarticLinePoly_natDegree_le' hG_hom (z + t • v) e₃))]
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
      pow_zero, mul_one, pow_one, P, quarticTaylorCoeff]; ring
  have hP0_eq (t : ℝ) : P 0 t = (quarticLinePoly G z v).eval t := by
    have h1 := hP_eval t 0
    simp only [zero_smul, add_zero, zero_mul, zero_pow (by decide : 2 ≠ 0),
      zero_pow (by decide : 3 ≠ 0), zero_pow (by decide : 4 ≠ 0)] at h1
    rw [← h1, quarticLinePoly_eval']
  have hP1_eq (t : ℝ) : P 1 t = MvPolynomial.eval (z + t • v) (MvPolynomial.pderiv 3 G) := by
    have hd1 : HasDerivAt (fun s : ℝ => MvPolynomial.eval (z + t • v + s • e₃) G) (P 1 t) 0 := by
      simp_rw [hP_eval t]
      have h : HasDerivAt (fun s : ℝ => P 0 t + s * P 1 t + s ^ 2 * P 2 t + s ^ 3 * P 3 t + s ^ 4 * P 4 t)
          ((((0 + 1 * P 1 t) + 2 * (0 : ℝ) ^ (2 - 1) * 1 * P 2 t) +
            3 * (0 : ℝ) ^ (3 - 1) * 1 * P 3 t) + 4 * (0 : ℝ) ^ (4 - 1) * 1 * P 4 t) 0 :=
        (((((hasDerivAt_const (0 : ℝ) (P 0 t)).add ((hasDerivAt_id (0 : ℝ)).mul_const (P 1 t))).add
          (((hasDerivAt_id (0 : ℝ)).pow 2).mul_const (P 2 t))).add
          (((hasDerivAt_id (0 : ℝ)).pow 3).mul_const (P 3 t))).add
          (((hasDerivAt_id (0 : ℝ)).pow 4).mul_const (P 4 t)))
      convert h using 1; norm_num
    have hd2 : HasDerivAt (fun s : ℝ => MvPolynomial.eval (z + t • v + s • e₃) G)
        (MvPolynomial.eval (z + t • v) (MvPolynomial.pderiv 3 G)) 0 := by
      have hl : HasDerivAt (fun s : ℝ => z + t • v + s • e₃) e₃ 0 := by
        simpa using ((hasDerivAt_id (0 : ℝ)).smul_const e₃).const_add (z + t • v)
      have hfd : HasDerivAt (fun s : ℝ => MvPolynomial.eval (z + t • v + s • e₃) G)
          ((∑ i : Fin 4, MvPolynomial.eval (z + t • v) (MvPolynomial.pderiv i G) •
            ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i) e₃) 0 := by
        change HasDerivAt ((fun y : Space => MvPolynomial.eval y G) ∘ fun s : ℝ => z + t • v + s • e₃) _ 0
        exact (show HasFDerivAt (fun y : Space => MvPolynomial.eval y G)
          (∑ i : Fin 4, MvPolynomial.eval (z + t • v) (MvPolynomial.pderiv i G) •
            ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i) (z + t • v + (0 : ℝ) • e₃) by
          simpa using hasFDerivAt_eval_mvPoly_pderiv G (z + t • v)).comp_hasDerivAt 0 hl
      convert hfd using 1
      simp [e₃, Fin.sum_univ_four]
    exact hd1.unique hd2
  have hP_cd (k : ℕ) : ContDiff ℝ (⊤ : ℕ∞) (P k) := by
    -- `P k t` is a polynomial in `t`! Prove by induction on `G` using `quarticLinePoly`
    have hpoly : ∀ (F' : MvPolynomial (Fin 4) ℝ) (j : ℕ),
        ContDiff ℝ (⊤ : ℕ∞) (fun t : ℝ => quarticTaylorCoeff F' (z + t • v) j e₃) := by
      intro F'
      induction F' using MvPolynomial.induction_on with
      | C a =>
        intro j; simp only [quarticTaylorCoeff, quarticLinePoly, MvPolynomial.aeval_C]; exact contDiff_const
      | add p q hp hq =>
        intro j; simp only [quarticTaylorCoeff, quarticLinePoly, map_add, Polynomial.coeff_add]
        exact (hp j).add (hq j)
      | mul_X p i hp =>
        intro j
        have hstep (t : ℝ) : quarticTaylorCoeff (p * MvPolynomial.X i) (z + t • v) j e₃ =
            quarticTaylorCoeff p (z + t • v) j e₃ * (z i + t * v i) +
            (if j = 0 then 0 else quarticTaylorCoeff p (z + t • v) (j - 1) e₃ * e₃ i) := by
          have hLP : quarticLinePoly (p * MvPolynomial.X i) (z + t • v) e₃ =
              quarticLinePoly p (z + t • v) e₃ * Polynomial.C ((z + t • v) i) +
              quarticLinePoly p (z + t • v) e₃ * Polynomial.C (e₃ i) * Polynomial.X := by
            simp only [quarticLinePoly, map_mul, MvPolynomial.aeval_X]; ring
          simp only [quarticTaylorCoeff, hLP, Polynomial.coeff_add, Polynomial.coeff_mul_C]
          cases j with
          | zero => simp [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
          | succ m => simp [Polynomial.coeff_mul_X, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
        simp_rw [hstep]
        refine ((hp j).mul (contDiff_const.add (contDiff_id.mul contDiff_const))).add ?_
        split_ifs
        · exact contDiff_const
        · exact (hp (j - 1)).mul contDiff_const
    exact hpoly G k
  -- Along `t` near `0`, `z + t • v + Δ(t) • e₃ = ![1, (γ t).1, (γ t).2, φ t]`, so `G` vanishes!
  have hvan_t : ∀ᶠ t in 𝓝 (0 : ℝ),
      P 0 t + Δ t * P 1 t + (Δ t) ^ 2 * P 2 t + (Δ t) ^ 3 * P 3 t + (Δ t) ^ 4 * P 4 t = 0 :=
    hγ_ev.mono fun t ht => by
      rw [← hP_eval]
      have hvec : z + t • v + Δ t • e₃ = ![1, (γ t).1, (γ t).2, φ t] := by
        ext i; fin_cases i <;> simp [z, v, e₃, Δ, γ, φ₁]
      rw [hvec]; exact hG_van (γ t) ht
  -- Define `R(t) := (Δ t)^2 * P 2 t + (Δ t)^3 * P 3 t + (Δ t)^4 * P 4 t` and compute its 1st, 2nd, 3rd derivs at 0!
  let R : ℝ → ℝ := fun t => (Δ t) ^ 2 * P 2 t + (Δ t) ^ 3 * P 3 t + (Δ t) ^ 4 * P 4 t
  have hP_d (k : ℕ) (t : ℝ) : HasDerivAt (P k) (deriv (P k) t) t :=
    ((hP_cd k).differentiable (by simp) t).hasDerivAt
  have hPd_d (k : ℕ) (t : ℝ) : HasDerivAt (deriv (P k)) (deriv (deriv (P k)) t) t :=
    ((contDiff_infty_iff_deriv.mp (hP_cd k)).2.differentiable (by simp) t).hasDerivAt
  -- Helper: `(Δ^m * f)` for `m ≥ 2` has 1st, 2nd, and 3rd derivative 0 at 0 (since `Δ 0 = Δ₁ 0 = 0`)!
  have hterm_d (m : ℕ) (hm : 2 ≤ m) (f : ℝ → ℝ) (hf : ContDiff ℝ (⊤ : ℕ∞) f) :
      HasDerivAt (fun t => (Δ t) ^ m * f t) 0 0 ∧
      HasDerivAt (deriv fun t => (Δ t) ^ m * f t) 0 0 ∧
      HasDerivAt (deriv (deriv fun t => (Δ t) ^ m * f t)) 0 0 := by
    let g₁ : ℝ → ℝ := fun t => (m : ℝ) * (Δ t) ^ (m - 1) * Δ₁ t * f t + (Δ t) ^ m * deriv f t
    have hfd (t : ℝ) : HasDerivAt f (deriv f t) t := (hf.differentiable (by simp) t).hasDerivAt
    have hf1 : ContDiff ℝ (⊤ : ℕ∞) (deriv f) := (contDiff_infty_iff_deriv.mp hf).2
    have hfd2 (t : ℝ) : HasDerivAt (deriv f) (deriv (deriv f) t) t :=
      (hf1.differentiable (by simp) t).hasDerivAt
    have hfd3 (t : ℝ) : HasDerivAt (deriv (deriv f)) (deriv (deriv (deriv f)) t) t :=
      ((contDiff_infty_iff_deriv.mp hf1).2.differentiable (by simp) t).hasDerivAt
    have hd1_ev : ∀ᶠ t in 𝓝 (0 : ℝ), HasDerivAt (fun s => (Δ s) ^ m * f s) (g₁ t) t :=
      hΔ_d.mono fun t ht => (ht.pow m).mul (hfd t)
    have hd1_0 : HasDerivAt (fun s => (Δ s) ^ m * f s) 0 0 := by
      have h0 := hd1_ev.self_of_nhds
      have hg10 : g₁ 0 = 0 := by
        dsimp [g₁]; rw [hΔ0, hΔ₁0, zero_pow (by omega : m ≠ 0)]; ring
      rwa [hg10] at h0
    have hderiv_eq : (deriv fun s => (Δ s) ^ m * f s) =ᶠ[𝓝 0] g₁ :=
      hd1_ev.mono fun t ht => ht.deriv
    -- Differentiate `g₁` near 0
    let g₂ : ℝ → ℝ := fun t =>
      (m : ℝ) * ((m - 1 : ℕ) : ℝ) * (Δ t) ^ (m - 2) * (Δ₁ t) ^ 2 * f t +
      (m : ℝ) * (Δ t) ^ (m - 1) * φ₂ t * f t +
      2 * (m : ℝ) * (Δ t) ^ (m - 1) * Δ₁ t * deriv f t +
      (Δ t) ^ m * deriv (deriv f) t
    have hd2_ev : ∀ᶠ t in 𝓝 (0 : ℝ), HasDerivAt g₁ (g₂ t) t :=
      (hΔ_d.and hΔ₁_d).mono fun t ⟨htΔ, htΔ₁⟩ => by
        have hpow1 : HasDerivAt (fun s => (Δ s) ^ (m - 1)) (((m - 1 : ℕ) : ℝ) * (Δ t) ^ (m - 2) * Δ₁ t) t := by
          have := htΔ.pow (m - 1)
          rwa [show m - 1 - 1 = m - 2 by omega] at this
        have hA := (((hpow1.const_mul (m : ℝ)).mul htΔ₁).mul (hfd t))
        have hB := (htΔ.pow m).mul (hfd2 t)
        convert hA.add hB using 1; dsimp [g₂]; ring
    have hd2_0 : HasDerivAt (deriv fun s => (Δ s) ^ m * f s) 0 0 := by
      have h0 := (hd2_ev.self_of_nhds).congr_of_eventuallyEq hderiv_eq
      have hg20 : g₂ 0 = 0 := by
        dsimp [g₂]; rw [hΔ0, hΔ₁0, zero_pow (by omega : m - 1 ≠ 0), zero_pow (by omega : m ≠ 0)]; ring
      rwa [hg20] at h0
    have hderiv2_eq : (deriv (deriv fun s => (Δ s) ^ m * f s)) =ᶠ[𝓝 0] g₂ :=
      (hderiv_eq.eventuallyEq_nhds.and hd2_ev).mono fun t ⟨heq, hd⟩ => by
        rw [Filter.EventuallyEq.deriv_eq heq, hd.deriv]
    -- Differentiate `g₂` at 0 (every term still has a factor `Δ 0 = 0` or `Δ₁ 0 = 0`!)
    have hd3_0 : HasDerivAt g₂ 0 0 := by
      have hΔ0' := hΔ_d.self_of_nhds
      have hΔ₁0' := hΔ₁_d.self_of_nhds
      have h1 : HasDerivAt (fun t => (Δ t) ^ (m - 2) * (Δ₁ t) ^ 2 * f t) 0 0 := by
        have ha := ((hΔ0'.pow (m - 2)).mul (hΔ₁0'.pow 2)).mul (hfd 0)
        convert ha using 1; simp only [Pi.mul_apply, Pi.pow_apply, hΔ0, hΔ₁0]; ring
      have h2 : HasDerivAt (fun t => (Δ t) ^ (m - 1) * φ₂ t * f t) 0 0 := by
        have ha := ((hΔ0'.pow (m - 1)).mul hφ₂_d0).mul (hfd 0)
        convert ha using 1; simp only [Pi.mul_apply, Pi.pow_apply, hΔ0, hΔ₁0, zero_pow (by omega : m - 1 ≠ 0)]; ring
      have h3 : HasDerivAt (fun t => (Δ t) ^ (m - 1) * Δ₁ t * deriv f t) 0 0 := by
        have ha := ((hΔ0'.pow (m - 1)).mul hΔ₁0').mul (hfd2 0)
        convert ha using 1; simp only [Pi.mul_apply, Pi.pow_apply, hΔ0, hΔ₁0, zero_pow (by omega : m - 1 ≠ 0)]; ring
      have h4 : HasDerivAt (fun t => (Δ t) ^ m * deriv (deriv f) t) 0 0 := by
        have ha := (hΔ0'.pow m).mul (hfd3 0)
        convert ha using 1; simp only [Pi.pow_apply, hΔ0, hΔ₁0, zero_pow (by omega : m ≠ 0)]; ring
      have hsum := (((h1.const_mul ((m : ℝ) * ((m - 1 : ℕ) : ℝ))).add (h2.const_mul (m : ℝ))).add
        (h3.const_mul (2 * (m : ℝ)))).add h4
      convert hsum using 1
      · funext t; dsimp [g₂]; ring
      · ring
    exact ⟨hd1_0, hd2_0, hd3_0.congr_of_eventuallyEq hderiv2_eq⟩
  -- Assemble the 1st, 2nd, 3rd derivatives of `P 0 + Δ * P 1 + R = 0` at 0!
  have hT2 := hterm_d 2 le_rfl (P 2) (hP_cd 2)
  have hT3 := hterm_d 3 (by decide) (P 3) (hP_cd 3)
  have hT4 := hterm_d 4 (by decide) (P 4) (hP_cd 4)
  -- Polynomial derivatives of `P 0 t = (quarticLinePoly G z v).eval t`
  let q : Polynomial ℝ := quarticLinePoly G z v
  have hP0_d1 (t : ℝ) : HasDerivAt (P 0) (q.derivative.eval t) t := by
    have hfn : P 0 = fun s => q.eval s := funext hP0_eq
    rw [hfn]; simpa using Polynomial.hasDerivAt_aeval q t
  have hP0_d2 (t : ℝ) : HasDerivAt (deriv (P 0)) (q.derivative.derivative.eval t) t := by
    have heq : deriv (P 0) = fun s => q.derivative.eval s := funext fun s => (hP0_d1 s).deriv
    rw [heq]; simpa using Polynomial.hasDerivAt_aeval q.derivative t
  have hP0_d3 : HasDerivAt (deriv (deriv (P 0))) (q.derivative.derivative.derivative.eval 0) 0 := by
    have heq : deriv (deriv (P 0)) = fun s => q.derivative.derivative.eval s :=
      funext fun s => (hP0_d2 s).deriv
    rw [heq]; simpa using Polynomial.hasDerivAt_aeval q.derivative.derivative (0 : ℝ)
  -- Derivatives of `Δ * P 1`
  let DP1 : ℝ → ℝ := fun t => Δ₁ t * P 1 t + Δ t * deriv (P 1) t
  have hDP1_ev : ∀ᶠ t in 𝓝 (0 : ℝ), HasDerivAt (fun s => Δ s * P 1 s) (DP1 t) t :=
    hΔ_d.mono fun t ht => ht.mul (hP_d 1 t)
  have hDP1_eq : (deriv fun s => Δ s * P 1 s) =ᶠ[𝓝 0] DP1 := hDP1_ev.mono fun t ht => ht.deriv
  let DP2 : ℝ → ℝ := fun t => φ₂ t * P 1 t + 2 * Δ₁ t * deriv (P 1) t + Δ t * deriv (deriv (P 1)) t
  have hDP2_ev : ∀ᶠ t in 𝓝 (0 : ℝ), HasDerivAt DP1 (DP2 t) t :=
    (hΔ_d.and hΔ₁_d).mono fun t ⟨htΔ, htΔ₁⟩ => by
      have h1 := (htΔ₁.mul (hP_d 1 t)).add (htΔ.mul (hPd_d 1 t))
      convert h1 using 1; dsimp [DP2]; ring
  have hDP2_eq : (deriv (deriv fun s => Δ s * P 1 s)) =ᶠ[𝓝 0] DP2 :=
    (hDP1_eq.eventuallyEq_nhds.and hDP2_ev).mono fun t ⟨heq, hd⟩ => by
      rw [Filter.EventuallyEq.deriv_eq heq, hd.deriv]
  -- Derivatives of `0` on `𝓝 0`
  have hsum_zero : (fun t => P 0 t + Δ t * P 1 t +
      ((Δ t) ^ 2 * P 2 t + ((Δ t) ^ 3 * P 3 t + (Δ t) ^ 4 * P 4 t))) =ᶠ[𝓝 0] (fun _ => (0 : ℝ)) :=
    hvan_t.mono fun t ht => by linarith
  have htot_d1_ev : (fun t =>
      deriv (P 0) t + deriv (fun s => Δ s * P 1 s) t +
        (deriv (fun s => (Δ s) ^ 2 * P 2 s) t +
        (deriv (fun s => (Δ s) ^ 3 * P 3 s) t + deriv (fun s => (Δ s) ^ 4 * P 4 s) t))) =ᶠ[𝓝 0] (fun _ => (0 : ℝ)) := by
    have hdiff_ev : ∀ᶠ t in 𝓝 (0 : ℝ),
        DifferentiableAt ℝ (P 0) t ∧ DifferentiableAt ℝ (fun s => Δ s * P 1 s) t ∧
        DifferentiableAt ℝ (fun s => (Δ s) ^ 2 * P 2 s) t ∧
        DifferentiableAt ℝ (fun s => (Δ s) ^ 3 * P 3 s) t ∧
        DifferentiableAt ℝ (fun s => (Δ s) ^ 4 * P 4 s) t :=
      hΔ_d.mono fun t ht =>
        ⟨(hP0_d1 t).differentiableAt, (ht.mul (hP_d 1 t)).differentiableAt,
         ((ht.pow 2).mul (hP_d 2 t)).differentiableAt,
         ((ht.pow 3).mul (hP_d 3 t)).differentiableAt,
         ((ht.pow 4).mul (hP_d 4 t)).differentiableAt⟩
    filter_upwards [hsum_zero.eventuallyEq_nhds, hdiff_ev] with t h0 ⟨d0, d1, d2, d3, d4⟩
    have hder := Filter.EventuallyEq.deriv_eq h0
    rw [deriv_const] at hder
    have hadd := ((((d0.hasDerivAt.add d1.hasDerivAt).add
      (d2.hasDerivAt.add (d3.hasDerivAt.add d4.hasDerivAt))).deriv).symm).trans hder
    exact hadd
  have h1st : q.derivative.eval 0 = 0 := by
    have h0 := htot_d1_ev.self_of_nhds
    dsimp only at h0
    rw [(hP0_d1 0).deriv, (hDP1_ev.self_of_nhds).deriv, hT2.1.deriv, hT3.1.deriv, hT4.1.deriv] at h0
    dsimp [DP1] at h0; rw [hΔ0, hΔ₁0] at h0; linarith
  have hfd_v : fderiv ℝ (fun x => MvPolynomial.eval x G) z v = 0 := by
    have hd1 : HasDerivAt (fun t : ℝ => MvPolynomial.eval (z + t • v) G) (q.derivative.eval 0) 0 := by
      have hfn : (fun t : ℝ => MvPolynomial.eval (z + t • v) G) = P 0 := funext fun t => by
        have := hP_eval t 0
        simp only [zero_smul, add_zero, zero_mul, zero_pow (by decide : 2 ≠ 0),
          zero_pow (by decide : 3 ≠ 0), zero_pow (by decide : 4 ≠ 0)] at this
        exact this
      rw [hfn]; exact hP0_d1 0
    have hd2 : HasDerivAt (fun t : ℝ => MvPolynomial.eval (z + t • v) G)
        (fderiv ℝ (fun x => MvPolynomial.eval x G) z v) 0 := by
      have hl : HasDerivAt (fun t : ℝ => z + t • v) v 0 := by
        simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v).const_add z
      exact (show HasFDerivAt (fun x => MvPolynomial.eval x G)
        (fderiv ℝ (fun x => MvPolynomial.eval x G) z) (z + (0 : ℝ) • v) by
          simpa using ((contDiff_eval_mvPoly G).differentiable (by simp) z).hasFDerivAt).comp_hasDerivAt 0 hl
    rw [← hd1.unique hd2, h1st]
  -- Second derivative at 0
  have h2nd_ev : (fun t =>
      deriv (deriv (P 0)) t + deriv (deriv fun s => Δ s * P 1 s) t +
        (deriv (deriv fun s => (Δ s) ^ 2 * P 2 s) t +
        (deriv (deriv fun s => (Δ s) ^ 3 * P 3 s) t +
         deriv (deriv fun s => (Δ s) ^ 4 * P 4 s) t))) =ᶠ[𝓝 0] (fun _ => (0 : ℝ)) := by
    have hdiff2_ev : ∀ᶠ t in 𝓝 (0 : ℝ),
        DifferentiableAt ℝ (deriv (P 0)) t ∧ DifferentiableAt ℝ (deriv fun s => Δ s * P 1 s) t ∧
        DifferentiableAt ℝ (deriv fun s => (Δ s) ^ 2 * P 2 s) t ∧
        DifferentiableAt ℝ (deriv fun s => (Δ s) ^ 3 * P 3 s) t ∧
        DifferentiableAt ℝ (deriv fun s => (Δ s) ^ 4 * P 4 s) t := by
      -- Each `deriv` agrees near 0 with a `HasDerivAt` function
      have hd_m (m : ℕ) (hm : 2 ≤ m) (f : ℝ → ℝ) (hf : ContDiff ℝ (⊤ : ℕ∞) f) :
          ∀ᶠ t in 𝓝 (0 : ℝ), DifferentiableAt ℝ (deriv fun s => (Δ s) ^ m * f s) t := by
        have hfd (t : ℝ) : HasDerivAt f (deriv f t) t := (hf.differentiable (by simp) t).hasDerivAt
        have hfd2 (t : ℝ) : HasDerivAt (deriv f) (deriv (deriv f) t) t :=
          ((contDiff_infty_iff_deriv.mp hf).2.differentiable (by simp) t).hasDerivAt
        have hd1 : (deriv fun s => (Δ s) ^ m * f s) =ᶠ[𝓝 0]
            (fun t => (m : ℝ) * (Δ t) ^ (m - 1) * Δ₁ t * f t + (Δ t) ^ m * deriv f t) :=
          hΔ_d.mono fun t ht => ((ht.pow m).mul (hfd t)).deriv
        filter_upwards [hd1.eventuallyEq_nhds, hΔ_d, hΔ₁_d] with t heq htΔ htΔ₁
        have hda : DifferentiableAt ℝ (fun s => (m : ℝ) * (Δ s) ^ (m - 1) * Δ₁ s * f s + (Δ s) ^ m * deriv f s) t :=
          ((((htΔ.pow (m - 1)).const_mul (m : ℝ)).mul htΔ₁).mul (hfd t)).add
            ((htΔ.pow m).mul (hfd2 t)) |>.differentiableAt
        exact hda.congr_of_eventuallyEq heq
      filter_upwards [hDP1_eq.eventuallyEq_nhds, hDP2_ev,
        hd_m 2 le_rfl (P 2) (hP_cd 2), hd_m 3 (by decide) (P 3) (hP_cd 3),
        hd_m 4 (by decide) (P 4) (hP_cd 4)] with t heq hdp2 dm2 dm3 dm4
      exact ⟨(hP0_d2 t).differentiableAt, hdp2.differentiableAt.congr_of_eventuallyEq heq, dm2, dm3, dm4⟩
    filter_upwards [htot_d1_ev.eventuallyEq_nhds, hdiff2_ev] with t h0 ⟨d0, d1, d2, d3, d4⟩
    have hder := Filter.EventuallyEq.deriv_eq h0
    rw [deriv_const] at hder
    exact ((((d0.hasDerivAt.add d1.hasDerivAt).add
      (d2.hasDerivAt.add (d3.hasDerivAt.add d4.hasDerivAt))).deriv).symm).trans hder
  have h2nd : 2 * quarticTaylorCoeff G z 2 v + Gw * Q₂ = 0 := by
    have h0 := h2nd_ev.self_of_nhds
    dsimp only at h0
    have hP10 : P 1 0 = Gw := by rw [hP1_eq]; simp [Gw]
    have hq2 : q.derivative.derivative.eval 0 = 2 * quarticTaylorCoeff G z 2 v := by
      rw [← Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_derivative, Polynomial.coeff_derivative]
      simp [quarticTaylorCoeff, q]; ring
    rw [(hP0_d2 0).deriv, hDP2_eq.self_of_nhds, hT2.2.1.deriv, hT3.2.1.deriv, hT4.2.1.deriv] at h0
    dsimp [DP2] at h0; rw [hφ₂0, hP10, hΔ0, hΔ₁0, hq2] at h0; linarith
  -- Third derivative at 0 when `Q₂ = 0`
  refine ⟨hfd_v, h2nd, fun hQ2 => ?_⟩
  have hP1d3 : HasDerivAt (deriv (deriv (P 1))) (deriv (deriv (deriv (P 1))) 0) 0 :=
    ((contDiff_infty_iff_deriv.mp (contDiff_infty_iff_deriv.mp (hP_cd 1)).2).2.differentiable (by simp) 0).hasDerivAt
  have hDP3_0 : HasDerivAt (deriv (deriv fun s => Δ s * P 1 s)) (Q₃ * Gw) 0 := by
    have h1 := ((hφ₂_d0.mul (hP_d 1 0)).add (((hΔ₁_d.self_of_nhds).const_mul 2).mul (hPd_d 1 0))).add
      ((hΔ_d.self_of_nhds).mul hP1d3)
    have hP10 : P 1 0 = Gw := by rw [hP1_eq]; simp [Gw]
    have hval : Q₃ * P 1 0 + φ₂ 0 * deriv (P 1) 0 +
        (2 * φ₂ 0 * deriv (P 1) 0 + 2 * Δ₁ 0 * deriv (deriv (P 1)) 0) +
        (Δ₁ 0 * deriv (deriv (P 1)) 0 + Δ 0 * deriv (deriv (deriv (P 1))) 0) = Q₃ * Gw := by
      rw [hφ₂0, hQ2, hP10, hΔ0, hΔ₁0]; ring
    rw [hval] at h1
    exact h1.congr_of_eventuallyEq hDP2_eq
  have htot_d3 := (((hP0_d3.add hDP3_0).add (hT2.2.2.add (hT3.2.2.add hT4.2.2))).congr_of_eventuallyEq
    h2nd_ev.symm).unique (hasDerivAt_const (0 : ℝ) (0 : ℝ))
  have hq3 : q.derivative.derivative.derivative.eval 0 = 6 * quarticTaylorCoeff G z 3 v := by
    rw [← Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_derivative, Polynomial.coeff_derivative,
      Polynomial.coeff_derivative]
    simp [quarticTaylorCoeff, q]; ring
  rw [hq3] at htot_d3; linarith

/-! ### Section 2: Part 1 — Local Lemma Hy & Lemma DR (No Hyperbolic Smooth Zero Without 4R Line) -/

/-- Fourth-root existence near `y = -c₃ / c₄` when `c₄ ≠ 0` (split out to keep heartbeats small). -/
private lemma local_lemmaHy_fourth_root
    (a : ℕ → ℝ → ℝ → ℝ) (c₃ c₄ : ℝ) (hc3_ne : c₃ ≠ 0)
    (ha_cont : ∀ m, Continuous fun p : ℝ × ℝ => a m p.1 p.2)
    (ha10 : a 1 0 0 = 0) (ha20 : a 2 0 0 = 0) (ha30 : a 3 0 0 = c₃) :
    ∃ ρ₂ > 0, c₄ ≠ 0 → ∀ x₂ x₃ : ℝ, |x₂| < ρ₂ → |x₃| < ρ₂ →
      ∃ y₃ : ℝ, |c₃ / c₄| / 2 < |y₃| ∧
        a 1 x₂ x₃ + a 2 x₂ x₃ * y₃ + a 3 x₂ x₃ * y₃ ^ 2 + c₄ * y₃ ^ 3 = 0 := by
  by_cases hc₄ : c₄ = 0
  · exact ⟨1, one_pos, fun h => absurd hc₄ h⟩
  let ystar : ℝ := -c₃ / c₄
  have hys : ystar ≠ 0 := div_ne_zero (neg_ne_zero.mpr hc3_ne) hc₄
  let ε : ℝ := |ystar| / 2
  have hε : 0 < ε := by positivity
  let yl := ystar - ε; let yr := ystar + ε
  have hyl_ne : yl ≠ 0 := by
    dsimp [yl, ε]; rcases lt_or_gt_of_ne hys with h | h <;> [rw [abs_of_neg h]; rw [abs_of_pos h]] <;> linarith
  have hyr_ne : yr ≠ 0 := by
    dsimp [yr, ε]; rcases lt_or_gt_of_ne hys with h | h <;> [rw [abs_of_neg h]; rw [abs_of_pos h]] <;> linarith
  let Q : ℝ → ℝ → ℝ → ℝ := fun x₂ x₃ y => a 1 x₂ x₃ + a 2 x₂ x₃ * y + a 3 x₂ x₃ * y ^ 2 + c₄ * y ^ 3
  have hQl : Q 0 0 yl = yl ^ 2 * (-c₄ * ε) := by dsimp [Q, yl, ystar]; rw [ha10, ha20, ha30]; field_simp [hc₄]; ring
  have hQr : Q 0 0 yr = yr ^ 2 * (c₄ * ε) := by dsimp [Q, yr, ystar]; rw [ha10, ha20, ha30]; field_simp [hc₄]; ring
  have hprod : Q 0 0 yl * Q 0 0 yr < 0 := by
    rw [hQl, hQr]; nlinarith [show 0 < yl ^ 2 * yr ^ 2 * c₄ ^ 2 * ε ^ 2 by positivity]
  have hQc (y : ℝ) : Continuous fun p : ℝ × ℝ => Q p.1 p.2 y := by
    have c1 := ha_cont 1; have c2 := ha_cont 2; have c3 := ha_cont 3; dsimp [Q]; fun_prop
  obtain ⟨ρ₂, hρ₂, hball₂⟩ := Metric.eventually_nhds_iff.mp
    ((isOpen_lt ((hQc yl).mul (hQc yr)) continuous_const).mem_nhds (x := ((0 : ℝ), (0 : ℝ))) (by simpa using hprod))
  refine ⟨ρ₂, hρ₂, fun _ x₂ x₃ hx₂ hx₃ => ?_⟩
  have hneg : Q x₂ x₃ yl * Q x₂ x₃ yr < 0 := by
    simpa using hball₂ (y := (x₂, x₃)) (by rw [Prod.dist_eq]; simpa [Real.dist_eq] using max_lt hx₂ hx₃)
  have hQy : Continuous fun y : ℝ => Q x₂ x₃ y := by dsimp [Q]; fun_prop
  obtain ⟨y₃, hy3l, hy3r, hQy3⟩ : ∃ y₃, yl < y₃ ∧ y₃ < yr ∧ Q x₂ x₃ y₃ = 0 :=
    (mul_neg_iff.mp hneg).elim
      (fun ⟨h1, h2⟩ => let ⟨r, hr, hgr⟩ := intermediate_value_Ioo' (by dsimp [yl, yr]; linarith) hQy.continuousOn ⟨h2, h1⟩
        ⟨r, hr.1, hr.2, hgr⟩)
      (fun ⟨h1, h2⟩ => let ⟨r, hr, hgr⟩ := intermediate_value_Ioo (by dsimp [yl, yr]; linarith) hQy.continuousOn ⟨h1, h2⟩
        ⟨r, hr.1, hr.2, hgr⟩)
  refine ⟨y₃, ?_, hQy3⟩
  rw [show |c₃ / c₄| = |ystar| by dsimp [ystar]; rw [neg_div, abs_neg]]
  dsimp [yl, yr, ε] at hy3l hy3r
  rcases lt_or_gt_of_ne hys with h | h
  · rw [abs_of_neg h] at hy3l hy3r ⊢; rw [abs_of_neg (by linarith)]; linarith
  · rw [abs_of_pos h] at hy3l hy3r ⊢; rw [abs_of_pos (by linarith)]; linarith

/-- Evaluation at `e₁ = ![0, 1, 0, 0]` equals the leading `y⁴` coefficient `c₄`. -/
private lemma local_lemmaHy_eval_e1
    (H : MvPolynomial (Fin 4) ℝ) (hH_hom : H.IsHomogeneous 4)
    (a : ℕ → ℝ → ℝ → ℝ) (c₄ : ℝ)
    (hexp : ∀ y x₂ x₃ : ℝ,
      MvPolynomial.eval ![1, y, x₂, x₃] H =
        a 0 x₂ x₃ + a 1 x₂ x₃ * y + a 2 x₂ x₃ * y ^ 2 + a 3 x₂ x₃ * y ^ 3 + c₄ * y ^ 4) :
    MvPolynomial.eval ![0, 1, 0, 0] H = c₄ := by
  have h1 : Tendsto (fun t : ℝ => MvPolynomial.eval ![1, t, 0, 0] H / t ^ 4) atTop (𝓝 c₄) := by
    have heq : ∀ᶠ t : ℝ in atTop,
        a 0 0 0 * (t⁻¹) ^ 4 + a 1 0 0 * (t⁻¹) ^ 3 +
        a 2 0 0 * (t⁻¹) ^ 2 + a 3 0 0 * t⁻¹ + c₄ = MvPolynomial.eval ![1, t, 0, 0] H / t ^ 4 := by
      filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
      rw [hexp]; field_simp [ht.ne']
    refine Tendsto.congr' heq ?_
    have h0 : Tendsto (fun t : ℝ => t⁻¹) atTop (𝓝 0) := tendsto_inv_atTop_zero
    simpa using ((((tendsto_const_nhds.mul (h0.pow 4)).add (tendsto_const_nhds.mul (h0.pow 3))).add
      (tendsto_const_nhds.mul (h0.pow 2))).add (tendsto_const_nhds.mul h0)).add tendsto_const_nhds
  have h2 : Tendsto (fun t : ℝ => MvPolynomial.eval ![1, t, 0, 0] H / t ^ 4) atTop
      (𝓝 (MvPolynomial.eval ![0, 1, 0, 0] H)) := by
    have heq : ∀ᶠ t : ℝ in atTop,
        MvPolynomial.eval ![t⁻¹, 1, 0, 0] H = MvPolynomial.eval ![1, t, 0, 0] H / t ^ 4 := by
      filter_upwards [eventually_gt_atTop (0 : ℝ)] with t ht
      rw [show (![1, t, 0, 0] : Space) = t • ![t⁻¹, 1, 0, 0] by ext i; fin_cases i <;> simp [mul_inv_cancel₀ ht.ne'],
        hH_hom.eval_smul, mul_div_cancel_left₀ _ (pow_ne_zero 4 ht.ne')]
    refine Tendsto.congr' heq ?_
    have hc : Continuous (fun s : ℝ => MvPolynomial.eval ![s, 1, 0, 0] H) :=
      (contDiff_eval_mvPoly H).continuous.comp (continuous_pi fun i => by fin_cases i <;> fun_prop)
    change Tendsto ((fun s : ℝ => MvPolynomial.eval ![s, 1, 0, 0] H) ∘ fun r : ℝ => r⁻¹) atTop _
    exact (hc.continuousAt (x := (0 : ℝ))).tendsto.comp tendsto_inv_atTop_zero
  exact tendsto_nhds_unique h2 h1

/-- Inner two roots `y₁ ∈ (-r, 0)` and `y₂ ∈ (0, r)` for the cubic `q(y)` (split out to keep heartbeats low). -/
private lemma local_lemmaHy_inner_roots
    (a : ℕ → ℝ → ℝ → ℝ) (b₁₂ c₃ c₄ M₁ M₂ C₀ K B₁ B₂ δ s x₂ x₃ : ℝ)
    (hc3_ne : c₃ ≠ 0) (hM₁_nn : 0 ≤ M₁) (hM₂_nn : 0 ≤ M₂)
    (hK_pos : 0 < K) (hK_prod : K ^ 2 * c₃ ^ 2 = 2 * |b₁₂ * c₃|)
    (hbc_pos : 0 < |b₁₂ * c₃|) (hδ_pos : 0 < δ)
    (hs_sign : s * b₁₂ * c₃ = -|b₁₂ * c₃|)
    (hx₂_eq : x₂ = s * δ) (hx₂_abs : |x₂| = δ) (hx₂_sq : x₂ ^ 2 = δ ^ 2)
    (_hx₂_le1 : |x₂| ≤ 1) (hx₃_abs : |x₃| ≤ C₀ * δ ^ 2) (_hx₃_le1 : |x₃| ≤ 1)
    (hC0δ2_le : C₀ * δ ^ 2 ≤ δ * C₀)
    (hB₁_def : B₁ = |c₃| * M₁ * (1 + C₀) + 1)
    (hB₂_def : B₂ = |c₃| * M₂ * (1 + C₀) * K + |c₃| * |c₄| * K ^ 3 + 1)
    (hδB1 : δ * B₁ < |b₁₂ * c₃| / 4)
    (hδB2 : Real.sqrt δ * B₂ < |b₁₂ * c₃| / 4)
    (hbd₁ : |a 1 x₂ x₃ - b₁₂ * x₂| ≤ M₁ * (x₂ ^ 2 + |x₃|))
    (hbd₂ : |a 2 x₂ x₃| ≤ M₂ * (|x₂| + |x₃|))
    (ha3_err : |c₃ * (a 3 x₂ x₃ - c₃)| < |b₁₂ * c₃| / (4 * K ^ 2)) :
    let q : ℝ → ℝ := fun y => a 1 x₂ x₃ + a 2 x₂ x₃ * y + a 3 x₂ x₃ * y ^ 2 + c₄ * y ^ 3
    let r : ℝ := K * Real.sqrt δ
    ∃ y₁ ∈ Ioo (-r) 0, ∃ y₂ ∈ Ioo 0 r, q y₁ = 0 ∧ q y₂ = 0 ∧ q r ≠ 0 := by
  intro q r
  have hr_pos : 0 < r := mul_pos hK_pos (Real.sqrt_pos.mpr hδ_pos)
  have hq_cont : Continuous q := by dsimp [q]; fun_prop
  have hca1_err : |c₃ * a 1 x₂ x₃ + |b₁₂ * c₃| * δ| ≤ B₁ * δ ^ 2 := by
    rw [hx₂_sq] at hbd₁
    rw [show c₃ * a 1 x₂ x₃ + |b₁₂ * c₃| * δ = c₃ * (a 1 x₂ x₃ - b₁₂ * x₂) by
      rw [hx₂_eq]; linear_combination δ * hs_sign, abs_mul]
    have h2 : |c₃| * |a 1 x₂ x₃ - b₁₂ * x₂| ≤ |c₃| * (M₁ * (δ ^ 2 + C₀ * δ ^ 2)) :=
      mul_le_mul_of_nonneg_left (hbd₁.trans (mul_le_mul_of_nonneg_left (by linarith) hM₁_nn)) (abs_nonneg _)
    have h3 : |c₃| * (M₁ * (δ ^ 2 + C₀ * δ ^ 2)) = |c₃| * M₁ * (1 + C₀) * δ ^ 2 := by ring
    have h4 : |c₃| * M₁ * (1 + C₀) * δ ^ 2 ≤ B₁ * δ ^ 2 := by
      rw [hB₁_def]; nlinarith [sq_nonneg δ]
    exact h2.trans (h3.le.trans h4)
  have hB1_lt : B₁ * δ ^ 2 < |b₁₂ * c₃| * δ / 4 := by
    have h1 := mul_lt_mul_of_pos_right hδB1 hδ_pos
    linarith [show B₁ * δ ^ 2 = δ * B₁ * δ by ring,
      show |b₁₂ * c₃| * δ / 4 = |b₁₂ * c₃| / 4 * δ by ring]
  have hcq0 : c₃ * q 0 < 0 := by
    rw [show c₃ * q 0 = c₃ * a 1 x₂ x₃ by dsimp [q]; ring]
    linarith [le_abs_self (c₃ * a 1 x₂ x₃ + |b₁₂ * c₃| * δ), mul_pos hbc_pos hδ_pos]
  have hcq_pm (σ : ℝ) (hσ : |σ| = 1) : 0 < c₃ * q (σ * K * Real.sqrt δ) := by
    have hσ_sq : σ ^ 2 = 1 := by rw [← sq_abs, hσ]; norm_num
    have hsp : 0 < Real.sqrt δ := Real.sqrt_pos.mpr hδ_pos
    have hsq : (Real.sqrt δ) ^ 2 = δ := Real.sq_sqrt hδ_pos.le
    let y : ℝ := σ * K * Real.sqrt δ
    have hy_abs : |y| = K * Real.sqrt δ := by
      dsimp [y]; rw [abs_mul, abs_mul, hσ, one_mul, abs_of_pos hK_pos, abs_of_pos hsp]
    have hy_sq : y ^ 2 = K ^ 2 * δ := by dsimp [y]; rw [mul_pow, mul_pow, hσ_sq, one_mul, hsq]
    have hy3_abs : |y ^ 3| = K ^ 3 * δ * Real.sqrt δ := by
      rw [abs_pow, hy_abs, mul_pow, pow_succ (Real.sqrt δ) 2, hsq]; ring
    have ht3 : |c₃ * (a 3 x₂ x₃ - c₃) * y ^ 2| < |b₁₂ * c₃| * δ / 4 := by
      rw [abs_mul, hy_sq, abs_of_pos (mul_pos (pow_pos hK_pos 2) hδ_pos)]
      have hm := mul_lt_mul_of_pos_right ha3_err (mul_pos (pow_pos hK_pos 2) hδ_pos)
      rwa [show |b₁₂ * c₃| / (4 * K ^ 2) * (K ^ 2 * δ) = |b₁₂ * c₃| * δ / 4 by field_simp [hK_pos.ne']] at hm
    have ha2_bd : |a 2 x₂ x₃| ≤ M₂ * (1 + C₀) * δ := by
      rw [hx₂_abs] at hbd₂
      have h2 := hbd₂.trans (mul_le_mul_of_nonneg_left (show δ + |x₃| ≤ δ + δ * C₀ by linarith) hM₂_nn)
      linarith [show M₂ * (δ + δ * C₀) = M₂ * (1 + C₀) * δ by ring]
    have ht24 : |c₃ * a 2 x₂ x₃ * y + c₃ * c₄ * y ^ 3| ≤ B₂ * δ * Real.sqrt δ := by
      have htri1 : |c₃ * a 2 x₂ x₃ * y| ≤ |c₃| * (M₂ * (1 + C₀) * δ) * (K * Real.sqrt δ) := by
        rw [abs_mul, abs_mul, hy_abs]
        exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left ha2_bd (abs_nonneg _)) (by positivity)
      have htri2 : |c₃ * c₄ * y ^ 3| = |c₃| * |c₄| * (K ^ 3 * δ * Real.sqrt δ) := by
        rw [abs_mul, abs_mul, hy3_abs]
      have hsum : |c₃ * a 2 x₂ x₃ * y + c₃ * c₄ * y ^ 3| ≤
          (|c₃| * M₂ * (1 + C₀) * K + |c₃| * |c₄| * K ^ 3) * (δ * Real.sqrt δ) := by
        have h := (abs_add_le (c₃ * a 2 x₂ x₃ * y) (c₃ * c₄ * y ^ 3)).trans (add_le_add htri1 htri2.le)
        linarith [show |c₃| * (M₂ * (1 + C₀) * δ) * (K * Real.sqrt δ) + |c₃| * |c₄| * (K ^ 3 * δ * Real.sqrt δ) =
          (|c₃| * M₂ * (1 + C₀) * K + |c₃| * |c₄| * K ^ 3) * (δ * Real.sqrt δ) by ring]
      have hB2_le : (|c₃| * M₂ * (1 + C₀) * K + |c₃| * |c₄| * K ^ 3) * (δ * Real.sqrt δ) ≤ B₂ * δ * Real.sqrt δ := by
        rw [hB₂_def]; nlinarith [mul_nonneg hδ_pos.le hsp.le]
      exact hsum.trans hB2_le
    have hdec : c₃ * q y = |b₁₂ * c₃| * δ + (c₃ * a 1 x₂ x₃ + |b₁₂ * c₃| * δ) +
        c₃ * (a 3 x₂ x₃ - c₃) * y ^ 2 + (c₃ * a 2 x₂ x₃ * y + c₃ * c₄ * y ^ 3) := by
      dsimp [q]; rw [hy_sq]; linear_combination δ * hK_prod
    have hB2_lt : B₂ * δ * Real.sqrt δ < |b₁₂ * c₃| * δ / 4 := by
      have h1 := mul_lt_mul_of_pos_right hδB2 hδ_pos
      linarith [show B₂ * δ * Real.sqrt δ = Real.sqrt δ * B₂ * δ by ring,
        show |b₁₂ * c₃| * δ / 4 = |b₁₂ * c₃| / 4 * δ by ring]
    rw [hdec]
    linarith [neg_abs_le (c₃ * a 1 x₂ x₃ + |b₁₂ * c₃| * δ),
      neg_abs_le (c₃ * (a 3 x₂ x₃ - c₃) * y ^ 2), neg_abs_le (c₃ * a 2 x₂ x₃ * y + c₃ * c₄ * y ^ 3)]
  have hcq_pos : 0 < c₃ * q r := by simpa [r] using hcq_pm 1 (by norm_num)
  obtain ⟨y₁, hy1_mem, hqy1_m⟩ := intermediate_value_Ioo' (neg_lt_zero.mpr hr_pos).le
    (continuous_const.mul hq_cont).continuousOn
    (show (0 : ℝ) ∈ Ioo (c₃ * q 0) (c₃ * q (-r)) from ⟨hcq0, by simpa [r] using hcq_pm (-1) (by norm_num)⟩)
  obtain ⟨y₂, hy2_mem, hqy2_m⟩ := intermediate_value_Ioo hr_pos.le
    (continuous_const.mul hq_cont).continuousOn
    (show (0 : ℝ) ∈ Ioo (c₃ * q 0) (c₃ * q r) from ⟨hcq0, hcq_pos⟩)
  exact ⟨y₁, hy1_mem, y₂, hy2_mem, (mul_eq_zero.mp hqy1_m).resolve_left hc3_ne,
    (mul_eq_zero.mp hqy2_m).resolve_left hc3_ne, fun h0 => by simp [h0] at hcq_pos⟩

/-- Root-finding core of local Lemma Hy on the unit square `|x₂| ≤ 1 ∧ |x₃| ≤ 1`. -/
private lemma local_lemmaHy_of_poly_bounds
    (H : MvPolynomial (Fin 4) ℝ) (hH_hom : H.IsHomogeneous 4)
    (a : ℕ → ℝ → ℝ → ℝ) (b₁₂ c₃ c₄ M₀ M₁ M₂ : ℝ)
    (hb12_ne : b₁₂ ≠ 0) (hc3_ne : c₃ ≠ 0)
    (hM₀_nn : 0 ≤ M₀) (hM₁_nn : 0 ≤ M₁) (hM₂_nn : 0 ≤ M₂)
    (ha_cont : ∀ m, Continuous fun p : ℝ × ℝ => a m p.1 p.2)
    (hexp : ∀ y x₂ x₃ : ℝ,
      MvPolynomial.eval ![1, y, x₂, x₃] H =
        a 0 x₂ x₃ + a 1 x₂ x₃ * y + a 2 x₂ x₃ * y ^ 2 + a 3 x₂ x₃ * y ^ 3 + c₄ * y ^ 4)
    (ha10 : a 1 0 0 = 0) (ha20 : a 2 0 0 = 0) (ha30 : a 3 0 0 = c₃)
    (hbd₀ : ∀ x₂ x₃ : ℝ, |x₂| ≤ 1 → |x₃| ≤ 1 → |a 0 x₂ x₃ - x₃| ≤ M₀ * (x₂ ^ 2 + |x₂| * |x₃| + x₃ ^ 2))
    (hbd₁ : ∀ x₂ x₃ : ℝ, |x₂| ≤ 1 → |x₃| ≤ 1 → |a 1 x₂ x₃ - b₁₂ * x₂| ≤ M₁ * (x₂ ^ 2 + |x₃|))
    (hbd₂ : ∀ x₂ x₃ : ℝ, |x₂| ≤ 1 → |x₃| ≤ 1 → |a 2 x₂ x₃| ≤ M₂ * (|x₂| + |x₃|)) :
    TheoremQ.HasProper4RLine (fun x => MvPolynomial.eval x H) := by
  obtain ⟨s, hs_abs, hs_sq, hs_sign⟩ : ∃ s : ℝ, |s| = 1 ∧ s ^ 2 = 1 ∧ s * b₁₂ * c₃ = -|b₁₂ * c₃| := by
    rcases lt_or_gt_of_ne (mul_ne_zero hb12_ne hc3_ne) with h | h
    · exact ⟨1, by norm_num, by norm_num, by rw [abs_of_neg h]; ring⟩
    · exact ⟨-1, by norm_num, by norm_num, by rw [abs_of_pos h]; ring⟩
  let C₀ : ℝ := 2 * (M₀ + 1)
  have hC₀ : 0 < C₀ := by positivity
  let K : ℝ := Real.sqrt (2 * |b₁₂| / |c₃|)
  have hK_pos : 0 < K := Real.sqrt_pos.mpr (by positivity)
  have hK_prod : K ^ 2 * c₃ ^ 2 = 2 * |b₁₂ * c₃| := by
    dsimp [K]; rw [Real.sq_sqrt (by positivity), abs_mul, show c₃ ^ 2 = |c₃| * |c₃| by rw [← sq, sq_abs]]
    field_simp [(abs_pos.mpr hc3_ne).ne']
  have hbc_pos : 0 < |b₁₂ * c₃| := abs_pos.mpr (mul_ne_zero hb12_ne hc3_ne)
  have ha3_ev : ∀ᶠ p : ℝ × ℝ in 𝓝 ((0 : ℝ), (0 : ℝ)),
      |c₃ * (a 3 p.1 p.2 - c₃)| < |b₁₂ * c₃| / (4 * K ^ 2) :=
    (isOpen_lt (by have := ha_cont 3; fun_prop) continuous_const).mem_nhds
      (show |c₃ * (a 3 0 0 - c₃)| < |b₁₂ * c₃| / (4 * K ^ 2) by rw [ha30]; simp; positivity)
  obtain ⟨ρ₁, hρ₁, hball₁⟩ := Metric.eventually_nhds_iff.mp ha3_ev
  obtain ⟨ρ₂, hρ₂, h4th⟩ := local_lemmaHy_fourth_root a c₃ c₄ hc3_ne ha_cont ha10 ha20 ha30
  let B₁ : ℝ := |c₃| * M₁ * (1 + C₀) + 1
  let B₂ : ℝ := |c₃| * M₂ * (1 + C₀) * K + |c₃| * |c₄| * K ^ 3 + 1
  have hB₁ : 0 < B₁ := by positivity
  have hB₂ : 0 < B₂ := by positivity
  have hgt (ε : ℝ) (hε : 0 < ε) : ∀ᶠ δ : ℝ in 𝓝[>] (0 : ℝ), δ < ε :=
    Filter.mem_of_superset (Ioo_mem_nhdsGT hε) fun _ h => h.2
  have hmul_lt (c ε : ℝ) (hc : 0 < c) (hε : 0 < ε) : ∀ᶠ δ : ℝ in 𝓝[>] (0 : ℝ), δ * c < ε :=
    (hgt (ε / c) (div_pos hε hc)).mono fun _ h => (lt_div_iff₀ hc).mp h
  have hsqrt_lt (c ε : ℝ) (hc : 0 < c) (hε : 0 < ε) : ∀ᶠ δ : ℝ in 𝓝[>] (0 : ℝ), Real.sqrt δ * c < ε := by
    filter_upwards [self_mem_nhdsWithin, hgt ((ε / c) ^ 2) (by positivity)] with δ hδ0 hδ
    have h1 : Real.sqrt δ < ε / c := by
      rw [← Real.sqrt_sq (show 0 ≤ ε / c by positivity)]; exact Real.sqrt_lt_sqrt (le_of_lt hδ0) hδ
    exact (lt_div_iff₀ hc).mp h1
  have hc4_ev : ∀ᶠ δ : ℝ in 𝓝[>] (0 : ℝ), c₄ ≠ 0 → Real.sqrt δ * K < |c₃ / c₄| / 4 := by
    by_cases hc4 : c₄ = 0
    · exact Filter.Eventually.of_forall fun _ h => absurd hc4 h
    · exact (hsqrt_lt K (|c₃ / c₄| / 4) hK_pos (by have : 0 < |c₃ / c₄| := abs_pos.mpr (div_ne_zero hc3_ne hc4); positivity)).mono fun _ h _ => h
  have hδ_ev : ∀ᶠ δ : ℝ in 𝓝[>] (0 : ℝ),
      0 < δ ∧ δ < 1 ∧ δ * C₀ < 1 / 4 ∧ δ * C₀ < ρ₁ / 2 ∧ δ * C₀ < ρ₂ / 2 ∧
      δ * B₁ < |b₁₂ * c₃| / 4 ∧ Real.sqrt δ * B₂ < |b₁₂ * c₃| / 4 ∧
      (c₄ ≠ 0 → Real.sqrt δ * K < |c₃ / c₄| / 4) := by
    filter_upwards [self_mem_nhdsWithin, hgt 1 one_pos, hmul_lt C₀ (1 / 4) hC₀ (by norm_num),
      hmul_lt C₀ (ρ₁ / 2) hC₀ (by positivity), hmul_lt C₀ (ρ₂ / 2) hC₀ (by positivity),
      hmul_lt B₁ (|b₁₂ * c₃| / 4) hB₁ (by positivity),
      hsqrt_lt B₂ (|b₁₂ * c₃| / 4) hB₂ (by positivity), hc4_ev] with δ h0 h1 h2 h3 h4 h5 h6 h7
    exact ⟨h0, h1, h2, h3, h4, h5, h6, h7⟩
  obtain ⟨δ, hδ_pos, hδ1, hδC0, hδρ1, hδρ2, hδB1, hδB2, hδc4⟩ := hδ_ev.exists
  let x₂ : ℝ := s * δ
  have hx₂_abs : |x₂| = δ := by dsimp [x₂]; rw [abs_mul, hs_abs, one_mul, abs_of_pos hδ_pos]
  have hx₂_sq : x₂ ^ 2 = δ ^ 2 := by dsimp [x₂]; rw [mul_pow, hs_sq, one_mul]
  have hx₂_le1 : |x₂| ≤ 1 := by linarith
  have hC0δ2_le1 : C₀ * δ ^ 2 ≤ 1 := by nlinarith [hδ1, hδC0, hδ_pos]
  have hbd_end (t : ℝ) (ht : |t| = C₀ * δ ^ 2) : |a 0 x₂ t - t| < C₀ * δ ^ 2 := by
    have ht_sq : t ^ 2 = C₀ ^ 2 * δ ^ 4 := by have := congrArg (· ^ 2) ht; rw [sq_abs] at this; linarith
    have hle := hbd₀ x₂ t hx₂_le1 (by linarith)
    rw [hx₂_sq, hx₂_abs, ht, ht_sq,
      show δ ^ 2 + δ * (C₀ * δ ^ 2) + C₀ ^ 2 * δ ^ 4 = δ ^ 2 * (1 + C₀ * δ + (C₀ * δ) ^ 2) by ring] at hle
    have h1 : 1 + C₀ * δ + (C₀ * δ) ^ 2 ≤ 2 := by nlinarith [mul_nonneg hC₀.le hδ_pos.le]
    have h2 : M₀ * (δ ^ 2 * (1 + C₀ * δ + (C₀ * δ) ^ 2)) ≤ M₀ * (δ ^ 2 * 2) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h1 (sq_nonneg δ)) hM₀_nn
    have h3 : M₀ * (δ ^ 2 * 2) < C₀ * δ ^ 2 := by
      have hMC : 2 * M₀ < C₀ := by dsimp [C₀]; linarith
      have := mul_lt_mul_of_pos_right hMC (sq_pos_of_ne_zero hδ_pos.ne')
      linarith
    exact lt_of_le_of_lt (hle.trans h2) h3
  have ha0_cont : Continuous fun t : ℝ => a 0 x₂ t :=
    (ha_cont 0).comp ((continuous_const (y := x₂)).prodMk continuous_id)
  have hC0δ2_pos : 0 < C₀ * δ ^ 2 := by positivity
  have h0_mem_a0 : (0 : ℝ) ∈ Ioo (a 0 x₂ (-(C₀ * δ ^ 2))) (a 0 x₂ (C₀ * δ ^ 2)) :=
    ⟨by linarith [hbd_end (-(C₀ * δ ^ 2)) (by rw [abs_neg, abs_of_pos hC0δ2_pos]),
        le_abs_self (a 0 x₂ (-(C₀ * δ ^ 2)) - -(C₀ * δ ^ 2))],
     by linarith [hbd_end (C₀ * δ ^ 2) (abs_of_pos hC0δ2_pos),
        neg_abs_le (a 0 x₂ (C₀ * δ ^ 2) - C₀ * δ ^ 2)]⟩
  obtain ⟨x₃, hx3_mem, ha0_zero⟩ := intermediate_value_Ioo (show -(C₀ * δ ^ 2) ≤ C₀ * δ ^ 2 by linarith)
    ha0_cont.continuousOn h0_mem_a0
  dsimp only at ha0_zero
  have hx₃_abs : |x₃| ≤ C₀ * δ ^ 2 := abs_le.mpr ⟨hx3_mem.1.le, hx3_mem.2.le⟩
  have hx₃_le1 : |x₃| ≤ 1 := hx₃_abs.trans hC0δ2_le1
  have hC0_ge1 : 1 ≤ C₀ := by dsimp [C₀]; linarith
  have hC0δ2_le : C₀ * δ ^ 2 ≤ δ * C₀ :=
    calc C₀ * δ ^ 2 = δ * C₀ * δ := by ring
      _ ≤ δ * C₀ * 1 := mul_le_mul_of_nonneg_left hδ1.le (by positivity)
      _ = δ * C₀ := mul_one _
  have hδ_le_C0 : δ ≤ δ * C₀ :=
    calc δ = δ * 1 := (mul_one _).symm
      _ ≤ δ * C₀ := mul_le_mul_of_nonneg_left hC0_ge1 hδ_pos.le
  have hx₂_ρ1 : |x₂| < ρ₁ := by linarith [hx₂_abs, hδ_le_C0, hδρ1, hρ₁]
  have hx₃_ρ1 : |x₃| < ρ₁ := by linarith [hx₃_abs, hC0δ2_le, hδρ1, hρ₁]
  have hx₂_ρ2 : |x₂| < ρ₂ := by linarith [hx₂_abs, hδ_le_C0, hδρ2, hρ₂]
  have hx₃_ρ2 : |x₃| < ρ₂ := by linarith [hx₃_abs, hC0δ2_le, hδρ2, hρ₂]
  let q : ℝ → ℝ := fun y => a 1 x₂ x₃ + a 2 x₂ x₃ * y + a 3 x₂ x₃ * y ^ 2 + c₄ * y ^ 3
  let r : ℝ := K * Real.sqrt δ
  have hr_pos : 0 < r := mul_pos hK_pos (Real.sqrt_pos.mpr hδ_pos)
  have ha3_err : |c₃ * (a 3 x₂ x₃ - c₃)| < |b₁₂ * c₃| / (4 * K ^ 2) :=
    hball₁ (y := (x₂, x₃)) (by rw [Prod.dist_eq]; simpa [Real.dist_eq] using max_lt hx₂_ρ1 hx₃_ρ1)
  obtain ⟨y₁, hy1_mem, y₂, hy2_mem, hqy1, hqy2, hqr_ne⟩ :=
    local_lemmaHy_inner_roots a b₁₂ c₃ c₄ M₁ M₂ C₀ K B₁ B₂ δ s x₂ x₃
      hc3_ne hM₁_nn hM₂_nn hK_pos hK_prod hbc_pos hδ_pos hs_sign rfl hx₂_abs hx₂_sq
      hx₂_le1 hx₃_abs hx₃_le1 hC0δ2_le rfl rfl hδB1 hδB2
      (hbd₁ x₂ x₃ hx₂_le1 hx₃_le1) (hbd₂ x₂ x₃ hx₂_le1 hx₃_le1) ha3_err
  change q y₁ = 0 at hqy1
  change q y₂ = 0 at hqy2
  change q r ≠ 0 at hqr_ne
  let u : Space := ![1, 0, x₂, x₃]
  let e₁ : Space := ![0, 1, 0, 0]
  have hue_li : LinearIndependent ℝ ![u, e₁] := by
    rw [LinearIndependent.pair_iff]; intro α β hαβ
    have h0 := congrFun hαβ 0; have h1 := congrFun hαβ 1
    simp [u, e₁] at h0 h1; exact ⟨h0, h1⟩
  have hline (y : ℝ) : MvPolynomial.eval ((1 : ℝ) • u + y • e₁) H = y * q y := by
    have hv : (1 : ℝ) • u + y • e₁ = ![1, y, x₂, x₃] := by ext i; fin_cases i <;> simp [u, e₁]
    rw [hv, hexp, ha0_zero]; dsimp [q]; ring
  have hreg : MvPolynomial.eval ((1 : ℝ) • u + r • e₁) H ≠ 0 := by
    rw [hline]; exact mul_ne_zero hr_pos.ne' hqr_ne
  have hy1_ne0 : y₁ ≠ 0 := hy1_mem.2.ne
  have hy2_ne0 : y₂ ≠ 0 := hy2_mem.1.ne'
  have hy12_ne : y₁ ≠ y₂ := (hy1_mem.2.trans hy2_mem.1).ne
  by_cases hc₄ : c₄ = 0
  · refine ⟨u, e₁, hue_li, ⟨1, r, hreg⟩, ![1, 1, 1, 0], ![y₁, 0, y₂, 1], fun i j hij => ?_, fun i => ?_⟩
    · fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;>
        first | exact hy1_ne0 | exact hy1_ne0.symm | exact hy2_ne0 | exact hy2_ne0.symm |
          exact hy12_ne | exact hy12_ne.symm
    · fin_cases i
      · change MvPolynomial.eval ((1 : ℝ) • u + y₁ • e₁) H = 0; rw [hline, hqy1, mul_zero]
      · change MvPolynomial.eval ((1 : ℝ) • u + (0 : ℝ) • e₁) H = 0; rw [hline, zero_mul]
      · change MvPolynomial.eval ((1 : ℝ) • u + y₂ • e₁) H = 0; rw [hline, hqy2, mul_zero]
      · change MvPolynomial.eval ((0 : ℝ) • u + (1 : ℝ) • e₁) H = 0
        have he1 : (0 : ℝ) • u + (1 : ℝ) • e₁ = ![0, 1, 0, 0] := by simp [e₁]
        rw [he1, local_lemmaHy_eval_e1 H hH_hom a c₄ hexp, hc₄]
  · obtain ⟨y₃, hy3_far, hqy3⟩ := h4th hc₄ x₂ x₃ hx₂_ρ2 hx₃_ρ2
    have hr_lt : r < |y₃| := by dsimp [r]; linarith [hδc4 hc₄, hy3_far, abs_nonneg (c₃ / c₄)]
    have hy3_ne0 : y₃ ≠ 0 := fun h0 => by rw [h0, abs_zero] at hr_lt; linarith
    have hy3_ne1 : y₃ ≠ y₁ := fun h0 => by
      rw [h0] at hr_lt; have h1 : |y₁| < r := abs_lt.mpr ⟨hy1_mem.1, hy1_mem.2.trans hr_pos⟩; linarith
    have hy3_ne2 : y₃ ≠ y₂ := fun h0 => by
      rw [h0] at hr_lt; have h2 : |y₂| < r := abs_lt.mpr ⟨(neg_lt_zero.mpr hr_pos).trans hy2_mem.1, hy2_mem.2⟩; linarith
    refine ⟨u, e₁, hue_li, ⟨1, r, hreg⟩, fun _ => 1, ![y₁, 0, y₂, y₃], fun i j hij => ?_, fun i => ?_⟩
    · fin_cases i <;> fin_cases j <;> simp at hij ⊢ <;>
        first | exact hy1_ne0 | exact hy1_ne0.symm | exact hy2_ne0 | exact hy2_ne0.symm |
          exact hy12_ne | exact hy12_ne.symm | exact hy3_ne1 | exact hy3_ne1.symm |
          exact hy3_ne0 | exact hy3_ne0.symm | exact hy3_ne2 | exact hy3_ne2.symm
    · fin_cases i
      · change MvPolynomial.eval ((1 : ℝ) • u + y₁ • e₁) H = 0; rw [hline, hqy1, mul_zero]
      · change MvPolynomial.eval ((1 : ℝ) • u + (0 : ℝ) • e₁) H = 0; rw [hline, zero_mul]
      · change MvPolynomial.eval ((1 : ℝ) • u + y₂ • e₁) H = 0; rw [hline, hqy2, mul_zero]
      · change MvPolynomial.eval ((1 : ℝ) • u + y₃ • e₁) H = 0; rw [hline]; dsimp [q]; rw [hqy3, mul_zero]

/-- Exponent tuple `(a, b, c, d)` as a `Finsupp` (opaque wrapper avoids `Finsupp` unfolding blowups). -/
private def mon4 (a b c d : ℕ) : Fin 4 →₀ ℕ :=
  Finsupp.single 0 a + Finsupp.single 1 b + Finsupp.single 2 c + Finsupp.single 3 d

private lemma mon4_apply (a b c d : ℕ) :
    mon4 a b c d 0 = a ∧ mon4 a b c d 1 = b ∧ mon4 a b c d 2 = c ∧ mon4 a b c d 3 = d := by
  simp [mon4]

/-- Expand a homogeneous quartic `H` evaluated at `![1, y, x₂, x₃]` in powers of `y`. -/
private lemma eval_hom4_expand_y (H : MvPolynomial (Fin 4) ℝ) (hH_hom : H.IsHomogeneous 4)
    (y x₂ x₃ : ℝ) :
    MvPolynomial.eval ![1, y, x₂, x₃] H =
      (∑ k ∈ Finset.range 5, ∑ l ∈ Finset.range (5 - k),
        H.coeff (mon4 (4 - k - l) 0 k l) * x₂ ^ k * x₃ ^ l) +
      (∑ k ∈ Finset.range 4, ∑ l ∈ Finset.range (4 - k),
        H.coeff (mon4 (3 - k - l) 1 k l) * x₂ ^ k * x₃ ^ l) * y +
      (∑ k ∈ Finset.range 3, ∑ l ∈ Finset.range (3 - k),
        H.coeff (mon4 (2 - k - l) 2 k l) * x₂ ^ k * x₃ ^ l) * y ^ 2 +
      (∑ k ∈ Finset.range 2, ∑ l ∈ Finset.range (2 - k),
        H.coeff (mon4 (1 - k - l) 3 k l) * x₂ ^ k * x₃ ^ l) * y ^ 3 +
      H.coeff (mon4 0 4 0 0) * y ^ 4 := by
  let a (m : ℕ) : ℝ :=
    ∑ k ∈ Finset.range (5 - m), ∑ l ∈ Finset.range (5 - m - k),
      H.coeff (mon4 (4 - m - k - l) m k l) * x₂ ^ k * x₃ ^ l
  have hsub : H.support ⊆
      (Finset.range 5).biUnion fun m => (Finset.range (5 - m)).biUnion fun k =>
        (Finset.range (5 - m - k)).image fun l => mon4 (4 - m - k - l) m k l := by
    intro d hd
    have hsum : d 0 + d 1 + d 2 + d 3 = 4 := by
      have := hH_hom (MvPolynomial.mem_support_iff.mp hd)
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_four] using this
    refine Finset.mem_biUnion.mpr ⟨d 1, Finset.mem_range.mpr (by omega),
      Finset.mem_biUnion.mpr ⟨d 2, Finset.mem_range.mpr (by omega),
      Finset.mem_image.mpr ⟨d 3, Finset.mem_range.mpr (by omega), ?_⟩⟩⟩
    have hm := mon4_apply (4 - d 1 - d 2 - d 3) (d 1) (d 2) (d 3)
    ext i; fin_cases i
    · change mon4 (4 - d 1 - d 2 - d 3) (d 1) (d 2) (d 3) 0 = d 0; rw [hm.1]; omega
    · exact hm.2.1
    · exact hm.2.2.1
    · exact hm.2.2.2
  rw [MvPolynomial.eval_eq', Finset.sum_subset hsub (fun d _ hd => by simp [MvPolynomial.notMem_support_iff.mp hd])]
  have hdisj1 : Set.PairwiseDisjoint (Finset.range 5 : Set ℕ) fun m =>
      (Finset.range (5 - m)).biUnion fun k => (Finset.range (5 - m - k)).image fun l =>
        mon4 (4 - m - k - l) m k l := by
    intro m₁ _ m₂ _ hne; refine Finset.disjoint_left.mpr fun d hd1 hd2 => ?_
    rcases Finset.mem_biUnion.mp hd1 with ⟨k₁, _, hk1⟩; rcases Finset.mem_image.mp hk1 with ⟨l₁, _, rfl⟩
    rcases Finset.mem_biUnion.mp hd2 with ⟨k₂, _, hk2⟩; rcases Finset.mem_image.mp hk2 with ⟨l₂, _, heq⟩
    have h1 := congrFun (congrArg DFunLike.coe heq) 1
    rw [(mon4_apply _ _ _ _).2.1, (mon4_apply _ _ _ _).2.1] at h1
    exact hne h1.symm
  have hbi1 := Finset.sum_biUnion (s := Finset.range 5)
    (t := fun m => (Finset.range (5 - m)).biUnion fun k => (Finset.range (5 - m - k)).image fun l =>
      mon4 (4 - m - k - l) m k l)
    (f := fun d => H.coeff d * ∏ i : Fin 4, (![1, y, x₂, x₃] : Space) i ^ d i) hdisj1
  rw [hbi1]
  have hprod_val (a₀ b₀ c₀ d₀ : ℕ) :
      (∏ i : Fin 4, (![1, y, x₂, x₃] : Space) i ^ (mon4 a₀ b₀ c₀ d₀ i)) =
      y ^ b₀ * x₂ ^ c₀ * x₃ ^ d₀ := by
    have hm := mon4_apply a₀ b₀ c₀ d₀
    rw [Fin.prod_univ_four, hm.1, hm.2.1, hm.2.2.1, hm.2.2.2]; simp
  have hinner (m : ℕ) (hm : m ∈ Finset.range 5) :
      ∑ d ∈ (Finset.range (5 - m)).biUnion (fun k => (Finset.range (5 - m - k)).image fun l =>
          mon4 (4 - m - k - l) m k l),
        H.coeff d * ∏ i : Fin 4, (![1, y, x₂, x₃] : Space) i ^ d i = a m * y ^ m := by
    have hdisj2 : Set.PairwiseDisjoint (Finset.range (5 - m) : Set ℕ) fun k =>
        (Finset.range (5 - m - k)).image fun l => mon4 (4 - m - k - l) m k l := by
      intro k₁ _ k₂ _ hne; refine Finset.disjoint_left.mpr fun d hd1 hd2 => ?_
      rcases Finset.mem_image.mp hd1 with ⟨l₁, _, rfl⟩
      rcases Finset.mem_image.mp hd2 with ⟨l₂, _, heq⟩
      have h2 := congrFun (congrArg DFunLike.coe heq) 2
      rw [(mon4_apply _ _ _ _).2.2.1, (mon4_apply _ _ _ _).2.2.1] at h2
      exact hne h2.symm
    rw [Finset.sum_biUnion hdisj2, Finset.sum_mul]
    refine Finset.sum_congr rfl fun k hk => ?_
    rw [Finset.sum_image (fun l₁ _ l₂ _ heq => by
      have h3 := congrFun (congrArg DFunLike.coe heq) 3
      rwa [(mon4_apply _ _ _ _).2.2.2, (mon4_apply _ _ _ _).2.2.2] at h3), Finset.sum_mul]
    refine Finset.sum_congr rfl fun l hl => ?_
    rw [hprod_val]; ring
  rw [Finset.sum_congr rfl hinner]
  conv_lhs =>
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add, pow_zero, mul_one, pow_one]
  have ha4 : a 4 = H.coeff (mon4 0 4 0 0) := by simp [a]
  rw [ha4]

/-- Local version of `TheoremQ.IsHyperbolicAsymptoticPoint`: polynomial remainder bounds
hold on the unit square `|x₂| ≤ 1 ∧ |x₃| ≤ 1` (automatically satisfied by every smooth
hyperbolic point of every homogeneous quartic `G`). -/
private lemma local_lemmaHy_cubic_eq_zero
    (G : MvPolynomial (Fin 4) ℝ) (hG_hom : G.IsHomogeneous 4)
    (hno4r : ¬ TheoremQ.HasProper4RLine (fun x => MvPolynomial.eval x G))
    {z v₁ v₂ n : Space} (hli : LinearIndependent ℝ ![z, v₁, v₂, n])
    (hz : MvPolynomial.eval z G = 0)
    (hv₁ : fderiv ℝ (fun x => MvPolynomial.eval x G) z v₁ = 0)
    (hv₂ : fderiv ℝ (fun x => MvPolynomial.eval x G) z v₂ = 0)
    (hn : fderiv ℝ (fun x => MvPolynomial.eval x G) z n = 1)
    (hQv₁ : quarticTaylorCoeff G z 2 v₁ = 0)
    (hB₁₂ : quarticTaylorCoeff G z 2 (v₁ + v₂) - quarticTaylorCoeff G z 2 v₁ -
      quarticTaylorCoeff G z 2 v₂ ≠ 0) :
    quarticTaylorCoeff G z 3 v₁ = 0 := by
  by_contra hc₃
  -- Change coordinates to basis `![z, v₁, v₂, n]` so `G(z + y v₁ + x₂ v₂ + x₃ n) = H(1, y, x₂, x₃)`
  let B : Matrix (Fin 4) (Fin 4) ℝ := (Matrix.of ![z, v₁, v₂, n])ᵀ
  have hB_det : B.det ≠ 0 := by
    rw [Matrix.det_transpose]; intro hdet
    rw [← Matrix.det_transpose] at hdet
    obtain ⟨c, hc_ne, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
    exact hc_ne (funext (Fintype.linearIndependent_iff.mp hli c (by
      ext i; simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm] using congrFun hker i)))
  have hB_mv (s y x₂ x₃ : ℝ) : B *ᵥ ![s, y, x₂, x₃] = s • z + y • v₁ + x₂ • v₂ + x₃ • n := by
    ext i; simp only [B, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.transpose_apply,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  let H : MvPolynomial (Fin 4) ℝ := linPullback B G
  have hH_hom : H.IsHomogeneous 4 := linPullback_isHomogeneous B hG_hom
  have hno4rH : ¬ TheoremQ.HasProper4RLine (fun x => MvPolynomial.eval x H) :=
    fun h => hno4r ((hasProper4RLine_linPullback_iff hB_det G).mp h)
  -- Express `H(1, y, x₂, x₃)` as `a₀(x₂, x₃) + a₁(x₂, x₃) y + a₂(x₂, x₃) y² + a₃(x₂, x₃) y³ + c₄ y⁴`
  let coeffH (i j k l : ℕ) : ℝ := H.coeff (mon4 i j k l)
  let a (m : ℕ) (x₂ x₃ : ℝ) : ℝ :=
    ∑ k ∈ Finset.range (5 - m), ∑ l ∈ Finset.range (5 - m - k),
      coeffH (4 - m - k - l) m k l * x₂ ^ k * x₃ ^ l
  let c₄ : ℝ := coeffH 0 4 0 0
  let c₃ : ℝ := coeffH 1 3 0 0
  let b₁₂ : ℝ := coeffH 2 1 1 0
  have hexp (y x₂ x₃ : ℝ) :
      MvPolynomial.eval ![1, y, x₂, x₃] H =
        a 0 x₂ x₃ + a 1 x₂ x₃ * y + a 2 x₂ x₃ * y ^ 2 + a 3 x₂ x₃ * y ^ 3 + c₄ * y ^ 4 :=
    eval_hom4_expand_y H hH_hom y x₂ x₃
  -- Match low-order coefficients of `H` with hypotheses on `G`
  have hH_eval (s y x₂ x₃ : ℝ) : MvPolynomial.eval ![s, y, x₂, x₃] H = MvPolynomial.eval (s • z + y • v₁ + x₂ • v₂ + x₃ • n) G := by
    rw [eval_linPullback, hB_mv]
  have hc4000 : coeffH 4 0 0 0 = 0 := by
    have := hexp 0 0 0; rw [hH_eval] at this
    simp only [one_smul, zero_smul, add_zero, hz, a, Finset.sum_range_succ, Finset.range_zero,
      Finset.sum_empty, pow_zero, mul_one, pow_one, zero_pow (by decide : 2 ≠ 0),
      zero_pow (by decide : 3 ≠ 0), zero_pow (by decide : 4 ≠ 0), mul_zero] at this
    linarith
  have hc_eval_y (t : ℝ) : (quarticLinePoly G z v₁).eval t =
      coeffH 4 0 0 0 + coeffH 3 1 0 0 * t + coeffH 2 2 0 0 * t ^ 2 + c₃ * t ^ 3 + c₄ * t ^ 4 := by
    have h1 : (quarticLinePoly G z v₁).eval t = MvPolynomial.eval ![1, t, 0, 0] H := by
      rw [quarticLinePoly_eval', hH_eval, show (1 : ℝ) • z + t • v₁ + (0 : ℝ) • v₂ + (0 : ℝ) • n = z + t • v₁ by module]
    rw [h1, hexp]
    simp only [a, c₃, c₄, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
      pow_zero, mul_one, pow_one, zero_pow (by decide : 2 ≠ 0), zero_pow (by decide : 3 ≠ 0),
      zero_pow (by decide : 4 ≠ 0), mul_zero, add_zero]
  have hpoly_y : quarticLinePoly G z v₁ =
      Polynomial.C (coeffH 4 0 0 0) + Polynomial.C (coeffH 3 1 0 0) * Polynomial.X +
      Polynomial.C (coeffH 2 2 0 0) * Polynomial.X ^ 2 + Polynomial.C c₃ * Polynomial.X ^ 3 +
      Polynomial.C c₄ * Polynomial.X ^ 4 := by
    apply Polynomial.funext; intro t; simp [hc_eval_y]
  have hc3100 : coeffH 3 1 0 0 = 0 := by
    have hd1 : HasDerivAt (fun t : ℝ => MvPolynomial.eval (z + t • v₁) G) (coeffH 3 1 0 0) 0 := by
      have hfn : (fun t : ℝ => MvPolynomial.eval (z + t • v₁) G) = fun t =>
          coeffH 4 0 0 0 + coeffH 3 1 0 0 * t + coeffH 2 2 0 0 * t ^ 2 + c₃ * t ^ 3 + c₄ * t ^ 4 :=
        funext fun t => by rw [← quarticLinePoly_eval', hc_eval_y]
      rw [hfn]
      have h : HasDerivAt (fun t : ℝ => coeffH 4 0 0 0 + coeffH 3 1 0 0 * t + coeffH 2 2 0 0 * t ^ 2 + c₃ * t ^ 3 + c₄ * t ^ 4)
          ((((0 + coeffH 3 1 0 0 * 1) + coeffH 2 2 0 0 * (2 * (0 : ℝ) ^ (2 - 1) * 1)) +
            c₃ * (3 * (0 : ℝ) ^ (3 - 1) * 1)) + c₄ * (4 * (0 : ℝ) ^ (4 - 1) * 1)) 0 :=
        (((((hasDerivAt_const (0 : ℝ) (coeffH 4 0 0 0)).add
          ((hasDerivAt_id (0 : ℝ)).const_mul (coeffH 3 1 0 0))).add
          (((hasDerivAt_id (0 : ℝ)).pow 2).const_mul (coeffH 2 2 0 0))).add
          (((hasDerivAt_id (0 : ℝ)).pow 3).const_mul c₃)).add
          (((hasDerivAt_id (0 : ℝ)).pow 4).const_mul c₄))
      convert h using 1; norm_num
    have hd2 : HasDerivAt (fun t : ℝ => MvPolynomial.eval (z + t • v₁) G) 0 0 := by
      have hl : HasDerivAt (fun t : ℝ => z + t • v₁) v₁ 0 := by
        simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v₁).const_add z
      have h : HasDerivAt ((fun x => MvPolynomial.eval x G) ∘ fun t : ℝ => z + t • v₁)
          (fderiv ℝ (fun x => MvPolynomial.eval x G) z v₁) 0 :=
        (show HasFDerivAt (fun x => MvPolynomial.eval x G)
          (fderiv ℝ (fun x => MvPolynomial.eval x G) z) (z + (0 : ℝ) • v₁) by
            simpa using ((contDiff_eval_mvPoly G).differentiable (by simp) z).hasFDerivAt).comp_hasDerivAt 0 hl
      rw [hv₁] at h; exact h
    exact hd1.unique hd2
  have hc2200 : coeffH 2 2 0 0 = 0 := by
    have h1 := congrArg (fun p : Polynomial ℝ => p.coeff 2) hpoly_y
    simp only [Polynomial.coeff_add, Polynomial.coeff_C, Polynomial.coeff_C_mul, Polynomial.coeff_X,
      Polynomial.coeff_X_pow] at h1
    norm_num at h1
    change quarticTaylorCoeff G z 2 v₁ = coeffH 2 2 0 0 at h1
    linarith
  have hc3_eq : c₃ = quarticTaylorCoeff G z 3 v₁ := by
    have h1 := congrArg (fun p : Polynomial ℝ => p.coeff 3) hpoly_y
    simp only [Polynomial.coeff_add, Polynomial.coeff_C, Polynomial.coeff_C_mul, Polynomial.coeff_X,
      Polynomial.coeff_X_pow] at h1
    norm_num at h1
    exact h1.symm
  have hc3_ne : c₃ ≠ 0 := by rwa [hc3_eq]
  have hc3010 : coeffH 3 0 1 0 = 0 := by
    have hd1 : HasDerivAt (fun t : ℝ => MvPolynomial.eval (z + t • v₂) G) (coeffH 3 0 1 0) 0 := by
      have hfn : (fun t : ℝ => MvPolynomial.eval (z + t • v₂) G) = fun t => a 0 t 0 := funext fun t => by
        have := hexp 0 t 0; rw [hH_eval] at this
        simpa [show (1 : ℝ) • z + (0 : ℝ) • v₁ + t • v₂ + (0 : ℝ) • n = z + t • v₂ by module] using this
      rw [hfn]
      simp only [a, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
        pow_zero, mul_one, pow_one, zero_pow (by decide : 2 ≠ 0), zero_pow (by decide : 3 ≠ 0),
        zero_pow (by decide : 4 ≠ 0), mul_zero, add_zero]
      have h : HasDerivAt (fun t : ℝ => coeffH 4 0 0 0 + coeffH 3 0 1 0 * t + coeffH 2 0 2 0 * t ^ 2 +
          coeffH 1 0 3 0 * t ^ 3 + coeffH 0 0 4 0 * t ^ 4)
          ((((0 + coeffH 3 0 1 0 * 1) + coeffH 2 0 2 0 * (2 * (0 : ℝ) ^ (2 - 1) * 1)) +
            coeffH 1 0 3 0 * (3 * (0 : ℝ) ^ (3 - 1) * 1)) + coeffH 0 0 4 0 * (4 * (0 : ℝ) ^ (4 - 1) * 1)) 0 :=
        (((((hasDerivAt_const (0 : ℝ) (coeffH 4 0 0 0)).add
          ((hasDerivAt_id (0 : ℝ)).const_mul (coeffH 3 0 1 0))).add
          (((hasDerivAt_id (0 : ℝ)).pow 2).const_mul (coeffH 2 0 2 0))).add
          (((hasDerivAt_id (0 : ℝ)).pow 3).const_mul (coeffH 1 0 3 0))).add
          (((hasDerivAt_id (0 : ℝ)).pow 4).const_mul (coeffH 0 0 4 0)))
      convert h using 1; norm_num
    have hd2 : HasDerivAt (fun t : ℝ => MvPolynomial.eval (z + t • v₂) G) 0 0 := by
      have hl : HasDerivAt (fun t : ℝ => z + t • v₂) v₂ 0 := by
        simpa using ((hasDerivAt_id (0 : ℝ)).smul_const v₂).const_add z
      have h : HasDerivAt ((fun x => MvPolynomial.eval x G) ∘ fun t : ℝ => z + t • v₂)
          (fderiv ℝ (fun x => MvPolynomial.eval x G) z v₂) 0 :=
        (show HasFDerivAt (fun x => MvPolynomial.eval x G)
          (fderiv ℝ (fun x => MvPolynomial.eval x G) z) (z + (0 : ℝ) • v₂) by
            simpa using ((contDiff_eval_mvPoly G).differentiable (by simp) z).hasFDerivAt).comp_hasDerivAt 0 hl
      rw [hv₂] at h; exact h
    exact hd1.unique hd2
  have hc3001 : coeffH 3 0 0 1 = 1 := by
    have hd1 : HasDerivAt (fun t : ℝ => MvPolynomial.eval (z + t • n) G) (coeffH 3 0 0 1) 0 := by
      have hfn : (fun t : ℝ => MvPolynomial.eval (z + t • n) G) = fun t =>
          coeffH 4 0 0 0 + coeffH 3 0 0 1 * t + coeffH 2 0 0 2 * t ^ 2 +
          coeffH 1 0 0 3 * t ^ 3 + coeffH 0 0 0 4 * t ^ 4 := funext fun t => by
        have := hexp 0 0 t; rw [hH_eval] at this
        have h1 : MvPolynomial.eval (z + t • n) G = a 0 0 t := by
          simpa [show (1 : ℝ) • z + (0 : ℝ) • v₁ + (0 : ℝ) • v₂ + t • n = z + t • n by module] using this
        rw [h1]
        simp only [a, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
          pow_zero, mul_one, pow_one, zero_pow (by decide : 2 ≠ 0), zero_pow (by decide : 3 ≠ 0),
          zero_pow (by decide : 4 ≠ 0), mul_zero, add_zero]; ring
      rw [hfn]
      have h : HasDerivAt (fun t : ℝ => coeffH 4 0 0 0 + coeffH 3 0 0 1 * t + coeffH 2 0 0 2 * t ^ 2 +
          coeffH 1 0 0 3 * t ^ 3 + coeffH 0 0 0 4 * t ^ 4)
          ((((0 + coeffH 3 0 0 1 * 1) + coeffH 2 0 0 2 * (2 * (0 : ℝ) ^ (2 - 1) * 1)) +
            coeffH 1 0 0 3 * (3 * (0 : ℝ) ^ (3 - 1) * 1)) + coeffH 0 0 0 4 * (4 * (0 : ℝ) ^ (4 - 1) * 1)) 0 :=
        (((((hasDerivAt_const (0 : ℝ) (coeffH 4 0 0 0)).add
          ((hasDerivAt_id (0 : ℝ)).const_mul (coeffH 3 0 0 1))).add
          (((hasDerivAt_id (0 : ℝ)).pow 2).const_mul (coeffH 2 0 0 2))).add
          (((hasDerivAt_id (0 : ℝ)).pow 3).const_mul (coeffH 1 0 0 3))).add
          (((hasDerivAt_id (0 : ℝ)).pow 4).const_mul (coeffH 0 0 0 4)))
      convert h using 1; norm_num
    have hd2 : HasDerivAt (fun t : ℝ => MvPolynomial.eval (z + t • n) G) 1 0 := by
      have hl : HasDerivAt (fun t : ℝ => z + t • n) n 0 := by
        simpa using ((hasDerivAt_id (0 : ℝ)).smul_const n).const_add z
      have h : HasDerivAt ((fun x => MvPolynomial.eval x G) ∘ fun t : ℝ => z + t • n)
          (fderiv ℝ (fun x => MvPolynomial.eval x G) z n) 0 :=
        (show HasFDerivAt (fun x => MvPolynomial.eval x G)
          (fderiv ℝ (fun x => MvPolynomial.eval x G) z) (z + (0 : ℝ) • n) by
            simpa using ((contDiff_eval_mvPoly G).differentiable (by simp) z).hasFDerivAt).comp_hasDerivAt 0 hl
      rw [hn] at h; exact h
    exact hd1.unique hd2
  have hb12_ne : b₁₂ ≠ 0 := by
    have hq_v2 : quarticTaylorCoeff G z 2 v₂ = coeffH 2 0 2 0 := by
      have hev (t : ℝ) : (quarticLinePoly G z v₂).eval t = a 0 t 0 := by
        have h1 := hexp 0 t 0; rw [hH_eval] at h1
        rw [quarticLinePoly_eval']; simpa [show (1 : ℝ) • z + (0 : ℝ) • v₁ + t • v₂ + (0 : ℝ) • n = z + t • v₂ by module] using h1
      have hp : quarticLinePoly G z v₂ =
          Polynomial.C (coeffH 4 0 0 0) + Polynomial.C (coeffH 3 0 1 0) * Polynomial.X +
          Polynomial.C (coeffH 2 0 2 0) * Polynomial.X ^ 2 + Polynomial.C (coeffH 1 0 3 0) * Polynomial.X ^ 3 +
          Polynomial.C (coeffH 0 0 4 0) * Polynomial.X ^ 4 := by
        apply Polynomial.funext; intro t; rw [hev t]
        simp only [a, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
          pow_zero, mul_one, pow_one, zero_pow (by decide : 2 ≠ 0), zero_pow (by decide : 3 ≠ 0),
          zero_pow (by decide : 4 ≠ 0), mul_zero, add_zero,
          Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X, Polynomial.eval_pow]
      have hc := congrArg (fun p : Polynomial ℝ => p.coeff 2) hp
      simp only [Polynomial.coeff_add, Polynomial.coeff_C, Polynomial.coeff_C_mul, Polynomial.coeff_X,
        Polynomial.coeff_X_pow] at hc
      norm_num at hc; exact hc
    have hq_v12 : quarticTaylorCoeff G z 2 (v₁ + v₂) = coeffH 2 2 0 0 + b₁₂ + coeffH 2 0 2 0 := by
      have hev (t : ℝ) : (quarticLinePoly G z (v₁ + v₂)).eval t = MvPolynomial.eval ![1, t, t, 0] H := by
        rw [quarticLinePoly_eval', hH_eval, show (1 : ℝ) • z + t • v₁ + t • v₂ + (0 : ℝ) • n = z + t • (v₁ + v₂) by module]
      have hp : quarticLinePoly G z (v₁ + v₂) =
          Polynomial.C (coeffH 4 0 0 0) +
          Polynomial.C (coeffH 3 1 0 0 + coeffH 3 0 1 0) * Polynomial.X +
          Polynomial.C (coeffH 2 2 0 0 + b₁₂ + coeffH 2 0 2 0) * Polynomial.X ^ 2 +
          Polynomial.C (c₃ + coeffH 1 2 1 0 + coeffH 1 1 2 0 + coeffH 1 0 3 0) * Polynomial.X ^ 3 +
          Polynomial.C (c₄ + coeffH 0 3 1 0 + coeffH 0 2 2 0 + coeffH 0 1 3 0 + coeffH 0 0 4 0) * Polynomial.X ^ 4 := by
        apply Polynomial.funext; intro t; rw [hev t, hexp]
        simp only [a, b₁₂, c₃, c₄, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
          pow_zero, mul_one, pow_one, zero_pow (by decide : 2 ≠ 0), zero_pow (by decide : 3 ≠ 0),
          zero_pow (by decide : 4 ≠ 0), mul_zero, add_zero,
          Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X, Polynomial.eval_pow]; ring
      have hc := congrArg (fun p : Polynomial ℝ => p.coeff 2) hp
      simp only [Polynomial.coeff_add, Polynomial.coeff_C, Polynomial.coeff_C_mul, Polynomial.coeff_X,
        Polynomial.coeff_X_pow] at hc
      norm_num at hc; exact hc
    intro hb0; apply hB₁₂; rw [hq_v12, hq_v2, hQv₁, hc2200, hb0]; ring
  -- Local bounds on the unit square `|x₂| ≤ 1 ∧ |x₃| ≤ 1`!
  let M₀ : ℝ := ∑ k ∈ Finset.range 5, ∑ l ∈ Finset.range (5 - k), |coeffH (4 - k - l) 0 k l|
  let M₁ : ℝ := ∑ k ∈ Finset.range 4, ∑ l ∈ Finset.range (4 - k), |coeffH (3 - k - l) 1 k l|
  let M₂ : ℝ := ∑ k ∈ Finset.range 3, ∑ l ∈ Finset.range (3 - k), |coeffH (2 - k - l) 2 k l|
  have hM₀_nn : 0 ≤ M₀ := Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => abs_nonneg _
  have hM₁_nn : 0 ≤ M₁ := Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => abs_nonneg _
  have hM₂_nn : 0 ≤ M₂ := Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => abs_nonneg _
  have hbd₀ (x₂ x₃ : ℝ) (h2 : |x₂| ≤ 1) (h3 : |x₃| ≤ 1) :
      |a 0 x₂ x₃ - x₃| ≤ M₀ * (x₂ ^ 2 + |x₂| * |x₃| + x₃ ^ 2) := by
    have hpow (k l : ℕ) (hkl : 2 ≤ k + l) : |x₂ ^ k * x₃ ^ l| ≤ x₂ ^ 2 + |x₂| * |x₃| + x₃ ^ 2 := by
      rw [abs_mul, abs_pow, abs_pow]
      have hx2 : ∀ n, |x₂| ^ n ≤ 1 := fun n => pow_le_one₀ (abs_nonneg _) h2
      have hx3 : ∀ n, |x₃| ^ n ≤ 1 := fun n => pow_le_one₀ (abs_nonneg _) h3
      by_cases hk2 : 2 ≤ k
      · have : |x₂| ^ k ≤ |x₂| ^ 2 := pow_le_pow_of_le_one (abs_nonneg _) h2 hk2
        rw [sq_abs] at this
        nlinarith [hx3 l, sq_nonneg x₂, sq_nonneg x₃, mul_nonneg (abs_nonneg x₂) (abs_nonneg x₃),
          pow_nonneg (abs_nonneg x₂) k, pow_nonneg (abs_nonneg x₃) l]
      · by_cases hl2 : 2 ≤ l
        · have : |x₃| ^ l ≤ |x₃| ^ 2 := pow_le_pow_of_le_one (abs_nonneg _) h3 hl2
          rw [sq_abs] at this
          nlinarith [hx2 k, sq_nonneg x₂, sq_nonneg x₃, mul_nonneg (abs_nonneg x₂) (abs_nonneg x₃),
            pow_nonneg (abs_nonneg x₂) k, pow_nonneg (abs_nonneg x₃) l]
        · have hk1 : k = 1 := by omega
          have hl1 : l = 1 := by omega
          subst hk1; subst hl1; simp; nlinarith [sq_nonneg x₂, sq_nonneg x₃]
    have ha0_eq : a 0 x₂ x₃ - x₃ =
        ∑ k ∈ Finset.range 5, ∑ l ∈ Finset.range (5 - k),
          if 2 ≤ k + l then coeffH (4 - k - l) 0 k l * x₂ ^ k * x₃ ^ l else 0 := by
      simp only [a, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
        pow_zero, mul_one, pow_one, hc4000, hc3010, hc3001]; norm_num; ring
    rw [ha0_eq, Finset.sum_mul]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => ?_)
    rw [Finset.sum_mul]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun l _ => ?_)
    split_ifs with hkl
    · rw [mul_assoc, abs_mul]
      exact mul_le_mul_of_nonneg_left (hpow k l hkl) (abs_nonneg _)
    · rw [abs_zero]
      exact mul_nonneg (abs_nonneg _) (by nlinarith [sq_nonneg x₂, sq_nonneg x₃, mul_nonneg (abs_nonneg x₂) (abs_nonneg x₃)])
  have hbd₁ (x₂ x₃ : ℝ) (h2 : |x₂| ≤ 1) (h3 : |x₃| ≤ 1) :
      |a 1 x₂ x₃ - b₁₂ * x₂| ≤ M₁ * (x₂ ^ 2 + |x₃|) := by
    have hpow (k l : ℕ) (hkl : 2 ≤ k ∨ 1 ≤ l) : |x₂ ^ k * x₃ ^ l| ≤ x₂ ^ 2 + |x₃| := by
      rw [abs_mul, abs_pow, abs_pow]
      have hx2 : ∀ n, |x₂| ^ n ≤ 1 := fun n => pow_le_one₀ (abs_nonneg _) h2
      have hx3 : ∀ n, |x₃| ^ n ≤ 1 := fun n => pow_le_one₀ (abs_nonneg _) h3
      rcases hkl with hk2 | hl1
      · have : |x₂| ^ k ≤ |x₂| ^ 2 := pow_le_pow_of_le_one (abs_nonneg _) h2 hk2
        rw [sq_abs] at this
        nlinarith [hx3 l, sq_nonneg x₂, abs_nonneg x₃, pow_nonneg (abs_nonneg x₂) k, pow_nonneg (abs_nonneg x₃) l]
      · have : |x₃| ^ l ≤ |x₃| ^ 1 := pow_le_pow_of_le_one (abs_nonneg _) h3 hl1
        rw [pow_one] at this
        nlinarith [hx2 k, sq_nonneg x₂, abs_nonneg x₃, pow_nonneg (abs_nonneg x₂) k, pow_nonneg (abs_nonneg x₃) l]
    have ha1_eq : a 1 x₂ x₃ - b₁₂ * x₂ =
        ∑ k ∈ Finset.range 4, ∑ l ∈ Finset.range (4 - k),
          if 2 ≤ k ∨ 1 ≤ l then coeffH (3 - k - l) 1 k l * x₂ ^ k * x₃ ^ l else 0 := by
      simp only [a, b₁₂, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
        pow_zero, mul_one, pow_one, hc3100]; norm_num; ring
    rw [ha1_eq, Finset.sum_mul]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => ?_)
    rw [Finset.sum_mul]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun l _ => ?_)
    split_ifs with hkl
    · rw [mul_assoc, abs_mul]
      exact mul_le_mul_of_nonneg_left (hpow k l hkl) (abs_nonneg _)
    · rw [abs_zero]; exact mul_nonneg (abs_nonneg _) (by positivity)
  have hbd₂ (x₂ x₃ : ℝ) (h2 : |x₂| ≤ 1) (h3 : |x₃| ≤ 1) :
      |a 2 x₂ x₃| ≤ M₂ * (|x₂| + |x₃|) := by
    have hpow (k l : ℕ) (hkl : 1 ≤ k ∨ 1 ≤ l) : |x₂ ^ k * x₃ ^ l| ≤ |x₂| + |x₃| := by
      rw [abs_mul, abs_pow, abs_pow]
      have hx2 : ∀ n, |x₂| ^ n ≤ 1 := fun n => pow_le_one₀ (abs_nonneg _) h2
      have hx3 : ∀ n, |x₃| ^ n ≤ 1 := fun n => pow_le_one₀ (abs_nonneg _) h3
      rcases hkl with hk1 | hl1
      · have : |x₂| ^ k ≤ |x₂| ^ 1 := pow_le_pow_of_le_one (abs_nonneg _) h2 hk1
        rw [pow_one] at this
        nlinarith [hx3 l, abs_nonneg x₂, abs_nonneg x₃, pow_nonneg (abs_nonneg x₂) k, pow_nonneg (abs_nonneg x₃) l]
      · have : |x₃| ^ l ≤ |x₃| ^ 1 := pow_le_pow_of_le_one (abs_nonneg _) h3 hl1
        rw [pow_one] at this
        nlinarith [hx2 k, abs_nonneg x₂, abs_nonneg x₃, pow_nonneg (abs_nonneg x₂) k, pow_nonneg (abs_nonneg x₃) l]
    have ha2_eq : a 2 x₂ x₃ =
        ∑ k ∈ Finset.range 3, ∑ l ∈ Finset.range (3 - k),
          if 1 ≤ k ∨ 1 ≤ l then coeffH (2 - k - l) 2 k l * x₂ ^ k * x₃ ^ l else 0 := by
      simp only [a, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
        pow_zero, mul_one, pow_one, hc2200]; norm_num
    rw [ha2_eq, Finset.sum_mul]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => ?_)
    rw [Finset.sum_mul]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun l _ => ?_)
    split_ifs with hkl
    · rw [mul_assoc, abs_mul]
      exact mul_le_mul_of_nonneg_left (hpow k l hkl) (abs_nonneg _)
    · rw [abs_zero]; exact mul_nonneg (abs_nonneg _) (by positivity)
  -- Delegate root-finding to `local_lemmaHy_of_poly_bounds`!
  have ha_cont (m : ℕ) : Continuous fun p : ℝ × ℝ => a m p.1 p.2 := by
    dsimp [a]; fun_prop
  have ha30 : a 3 0 0 = c₃ := by
    simp only [a, c₃, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
      pow_zero, mul_one, pow_one, mul_zero, add_zero]
  have ha10 : a 1 0 0 = 0 := by
    simp only [a, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty,
      pow_zero, mul_one, pow_one, zero_pow (by decide : 2 ≠ 0), zero_pow (by decide : 3 ≠ 0),
      mul_zero, add_zero, hc3100]
  have ha20 : a 2 0 0 = 0 := by
    simp only [a, Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty,
      pow_zero, mul_one, pow_one, zero_pow (by decide : 2 ≠ 0), mul_zero, add_zero, hc2200]
  exact hno4rH (local_lemmaHy_of_poly_bounds H hH_hom a b₁₂ c₃ c₄ M₀ M₁ M₂
    hb12_ne hc3_ne hM₀_nn hM₁_nn hM₂_nn ha_cont hexp ha10 ha20 ha30 hbd₀ hbd₁ hbd₂)

/-- **Helper:** Existence of a nonzero homogeneous quadratic polynomial in `ℝ[X₀, X₁, X₂, X₃]`
vanishing at 9 given points `P : Fin 9 → Space`. -/
private lemma exists_nonzero_quadric_vanishing_at_nine (P : Fin 9 → Space) :
    ∃ Q : MvPolynomial (Fin 4) ℝ, Q.IsHomogeneous 2 ∧ Q ≠ 0 ∧
      ∀ k : Fin 9, MvPolynomial.eval (P k) Q = 0 := by
  let idx : Fin 10 → Fin 4 × Fin 4 :=
    ![(0, 0), (0, 1), (0, 2), (0, 3), (1, 1), (1, 2), (1, 3), (2, 2), (2, 3), (3, 3)]
  let mon (j : Fin 10) : MvPolynomial (Fin 4) ℝ :=
    MvPolynomial.X (idx j).1 * MvPolynomial.X (idx j).2
  let build : (Fin 10 → ℝ) →ₗ[ℝ] MvPolynomial (Fin 4) ℝ :=
    { toFun := fun c => ∑ j : Fin 10, MvPolynomial.C (c j) * mon j
      map_add' := fun a b => by simp [map_add, add_mul, Finset.sum_add_distrib]
      map_smul' := fun r a => by
        simp only [Pi.smul_apply, smul_eq_mul, map_mul, RingHom.id_apply, MvPolynomial.smul_eq_C_mul,
          Finset.mul_sum]; refine Finset.sum_congr rfl fun j _ => by ring }
  let ev : (Fin 10 → ℝ) →ₗ[ℝ] (Fin 9 → ℝ) :=
    { toFun := fun c k => MvPolynomial.eval (P k) (build c)
      map_add' := fun a b => by ext k; simp [map_add]
      map_smul' := fun r a => by
        ext k; simp only [map_smul, MvPolynomial.smul_eq_C_mul, map_mul, MvPolynomial.eval_C,
          Pi.smul_apply, smul_eq_mul, RingHom.id_apply] }
  have hker_pos : 0 < Module.finrank ℝ (LinearMap.ker ev) := by
    have hrn := LinearMap.finrank_range_add_finrank_ker ev
    have hrg : Module.finrank ℝ (LinearMap.range ev) ≤ 9 := by
      simpa [Module.finrank_fin_fun] using Submodule.finrank_le (LinearMap.range ev)
    change Module.finrank ℝ (LinearMap.range ev) + Module.finrank ℝ (LinearMap.ker ev) =
      Module.finrank ℝ (Fin 10 → ℝ) at hrn
    rw [Module.finrank_fin_fun] at hrn; omega
  obtain ⟨⟨c, hc_ker⟩, hc_ne⟩ := Module.finrank_pos_iff_exists_ne_zero.mp hker_pos
  have hc0 : c ≠ 0 := fun h0 => hc_ne (Subtype.ext h0)
  refine ⟨build c, ?_, ?_, fun k => congrFun hc_ker k⟩
  · refine MvPolynomial.IsHomogeneous.sum _ _ 2 fun j _ => ?_
    have h1 : (mon j).IsHomogeneous 2 := by
      simpa using (MvPolynomial.isHomogeneous_X ℝ (idx j).1).mul (MvPolynomial.isHomogeneous_X ℝ (idx j).2)
    simpa only [zero_add] using (MvPolynomial.isHomogeneous_C (Fin 4) (c j)).mul h1
  · intro hQ0
    apply hc0; ext j
    have hcoeff := congrArg (fun p : MvPolynomial (Fin 4) ℝ =>
      p.coeff (Finsupp.single (idx j).1 1 + Finsupp.single (idx j).2 1)) hQ0
    have hmon_eq (l : Fin 10) :
        MvPolynomial.C (c l) * mon l =
          MvPolynomial.monomial (Finsupp.single (idx l).1 1 + Finsupp.single (idx l).2 1) (c l) := by
      dsimp [mon]; rw [MvPolynomial.X, MvPolynomial.X, MvPolynomial.monomial_mul_monomial,
        MvPolynomial.C_mul_monomial, mul_one, mul_one]
    change (∑ l : Fin 10, MvPolynomial.C (c l) * mon l).coeff _ = 0 at hcoeff
    simp only [hmon_eq, MvPolynomial.coeff_sum, MvPolynomial.coeff_monomial] at hcoeff
    rw [Finset.sum_eq_single j] at hcoeff
    · simpa using hcoeff
    · intro l _ hlj
      refine ite_eq_right_iff.mpr fun heq => absurd ?_ hlj
      fin_cases j <;> fin_cases l <;> simp [idx] at heq ⊢ <;>
        (exfalso; have h0 := congrFun (congrArg DFunLike.coe heq) 0;
         have h1 := congrFun (congrArg DFunLike.coe heq) 1;
         have h2 := congrFun (congrArg DFunLike.coe heq) 2;
         have h3 := congrFun (congrArg DFunLike.coe heq) 3;
         simp at h0 h1 h2 h3)
    · intro hm; exact absurd (Finset.mem_univ j) hm

/-- **Helper:** If a homogeneous quadric `Q` vanishes at 3 distinct affine points on a line `t ↦ a + t • b`,
then `Q` vanishes at every point of `t ↦ a + t • b`. -/
private lemma quadric_vanishes_on_line_of_three_roots
    {Q : MvPolynomial (Fin 4) ℝ} (hQ : Q.IsHomogeneous 2) (a b : Space)
    (t₁ t₂ t₃ : ℝ) (h12 : t₁ ≠ t₂) (h13 : t₁ ≠ t₃) (h23 : t₂ ≠ t₃)
    (hr1 : MvPolynomial.eval (a + t₁ • b) Q = 0)
    (hr2 : MvPolynomial.eval (a + t₂ • b) Q = 0)
    (hr3 : MvPolynomial.eval (a + t₃ • b) Q = 0) :
    ∀ t : ℝ, MvPolynomial.eval (a + t • b) Q = 0 := by
  let p : Polynomial ℝ := quarticLinePoly Q a b
  have hp_eval (t : ℝ) : p.eval t = MvPolynomial.eval (a + t • b) Q := quarticLinePoly_eval' Q a b t
  have hp_deg : p.natDegree ≤ 2 := quarticLinePoly_natDegree_le' hQ a b
  have hp0 : p = 0 := by
    by_contra hne
    have hcard : ({t₁, t₂, t₃} : Finset ℝ).card ≤ p.roots.toFinset.card := by
      refine Finset.card_le_card fun t ht => ?_
      rw [Multiset.mem_toFinset, Polynomial.mem_roots hne, Polynomial.IsRoot, hp_eval]
      simp only [Finset.mem_insert, Finset.mem_singleton] at ht
      rcases ht with rfl | rfl | rfl <;> assumption
    have h3 : ({t₁, t₂, t₃} : Finset ℝ).card = 3 := by
      rw [Finset.card_insert_of_notMem (by simp [h12, h13]),
        Finset.card_insert_of_notMem (by simp [h23]), Finset.card_singleton]
    have hle := (Multiset.toFinset_card_le p.roots).trans (Polynomial.card_roots' p)
    omega
  intro t; rw [← hp_eval, hp0, Polynomial.eval_zero]

/-- **Helper:** Given two smooth ruling slope fields `mP, mM` on `B(0, r₁)` with
`mP(0, 0), mM(0, 0) ∈ {±1}`, `mP(0, 0) ≠ mM(0, 0)`, and affine-linear graph sections along
both families, derives a contradiction for an irreducible homogeneous quartic `G`. -/
private lemma lemmaDR_three_lines_quadric_contradiction
    (G : MvPolynomial (Fin 4) ℝ) (hG_hom : G.IsHomogeneous 4) (hG_irr : Irreducible G)
    (hGw : MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 3 G) = 1)
    {r r₁ : ℝ} (h : ℝ × ℝ → ℝ) (hx hy mP mM : ℝ × ℝ → ℝ)
    (hr₁ : 0 < r₁) (hsub : Metric.ball (0 : ℝ × ℝ) r₁ ⊆ Metric.ball (0 : ℝ × ℝ) r)
    (hG_van : ∀ p ∈ Metric.ball 0 r, MvPolynomial.eval ![1, p.1, p.2, h p] G = 0)
    (hmP_cont : ContinuousAt mP (0, 0)) (hmM_cont : ContinuousAt mM (0, 0))
    (hmP_sq0 : (mP (0, 0)) ^ 2 = 1) (hmM_sq0 : (mM (0, 0)) ^ 2 = 1)
    (hm_ne0 : mP (0, 0) ≠ mM (0, 0))
    (hrulingP : ∀ {q : ℝ × ℝ} {a b : ℝ}, a ≤ 0 → 0 ≤ b →
      (∀ t ∈ Icc a b, (q.1 + t, q.2 + t * mP q) ∈ Metric.ball 0 r₁) →
      ∀ t ∈ Icc a b, h (q.1 + t, q.2 + t * mP q) = h q + t * (hx q + mP q * hy q))
    (hrulingM : ∀ {q : ℝ × ℝ} {a b : ℝ}, a ≤ 0 → 0 ≤ b →
      (∀ t ∈ Icc a b, (q.1 + t, q.2 + t * mM q) ∈ Metric.ball 0 r₁) →
      ∀ t ∈ Icc a b, h (q.1 + t, q.2 + t * mM q) = h q + t * (hx q + mM q * hy q)) :
    False := by
  have hmP_abs0 : |mP (0, 0)| = 1 := by
    rw [← sq_abs] at hmP_sq0; nlinarith [abs_nonneg (mP (0, 0))]
  have hmM_abs0 : |mM (0, 0)| = 1 := by
    rw [← sq_abs] at hmM_sq0; nlinarith [abs_nonneg (mM (0, 0))]
  have hmPM_diff0 : |mP (0, 0) - mM (0, 0)| = 2 := by
    rcases sq_eq_one_iff.mp hmP_sq0 with hp | hp <;> rcases sq_eq_one_iff.mp hmM_sq0 with hm | hm
    · exact absurd (hp.trans hm.symm) hm_ne0
    · rw [hp, hm]; norm_num
    · rw [hp, hm]; norm_num
    · exact absurd (hp.trans hm.symm) hm_ne0
  have hclose : ∀ᶠ q in 𝓝 ((0 : ℝ), (0 : ℝ)),
      q ∈ Metric.ball (0 : ℝ × ℝ) (r₁ / 4) ∧
      |mP q - mP (0, 0)| < 1 / 4 ∧ |mM q - mM (0, 0)| < 1 / 4 := by
    have hb0 : ∀ᶠ q in 𝓝 ((0 : ℝ), (0 : ℝ)), q ∈ Metric.ball (0 : ℝ × ℝ) (r₁ / 4) :=
      Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self (by positivity : 0 < r₁ / 4))
    have h1 : ∀ᶠ q in 𝓝 ((0 : ℝ), (0 : ℝ)), |mP q - mP (0, 0)| < 1 / 4 :=
      (hmP_cont.tendsto.eventually (Metric.ball_mem_nhds (mP (0, 0)) (by norm_num : (0 : ℝ) < 1 / 4))).mono
        fun q hq => by simpa [Metric.mem_ball, Real.dist_eq] using hq
    have h2 : ∀ᶠ q in 𝓝 ((0 : ℝ), (0 : ℝ)), |mM q - mM (0, 0)| < 1 / 4 :=
      (hmM_cont.tendsto.eventually (Metric.ball_mem_nhds (mM (0, 0)) (by norm_num : (0 : ℝ) < 1 / 4))).mono
        fun q hq => by simpa [Metric.mem_ball, Real.dist_eq] using hq
    exact hb0.and (h1.and h2)
  obtain ⟨r₂, hr₂, hball₂⟩ := Metric.eventually_nhds_iff.mp hclose
  have hr2_le : r₂ ≤ r₁ / 4 := by
    by_contra hlt; push Not at hlt
    have hmem : dist ((r₁ / 4, (0 : ℝ)) : ℝ × ℝ) (0, 0) < r₂ := by
      rw [Prod.dist_eq, max_lt_iff]
      simp only [Real.dist_eq, sub_zero, abs_zero, abs_of_pos (by positivity : 0 < r₁ / 4)]
      exact ⟨hlt, hr₂⟩
    have h1 := (hball₂ hmem).1; rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff] at h1
    simp only [Prod.fst_zero, Prod.snd_zero, Real.dist_eq, sub_zero, abs_zero,
      abs_of_pos (by positivity : 0 < r₁ / 4)] at h1
    linarith [h1.1]
  have hmP_bd (q : ℝ × ℝ) (hq : q ∈ Metric.ball 0 r₂) : |mP q| ≤ 2 := by
    have h1 := (hball₂ hq).2.1
    linarith [abs_sub_abs_le_abs_sub (mP q) (mP (0, 0)), hmP_abs0]
  have hmM_bd (q : ℝ × ℝ) (hq : q ∈ Metric.ball 0 r₂) : |mM q| ≤ 2 := by
    have h1 := (hball₂ hq).2.2
    linarith [abs_sub_abs_le_abs_sub (mM q) (mM (0, 0)), hmM_abs0]
  let ε : ℝ := r₂ / 16
  have hε : 0 < ε := by positivity
  let sK : Fin 3 → ℝ := ![-ε, 0, ε]
  let qK : Fin 3 → ℝ × ℝ := fun k => (sK k, sK k * mM (0, 0))
  have hqK_ball (k : Fin 3) : qK k ∈ Metric.ball 0 r₂ := by
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    have hs : |sK k| ≤ ε := by fin_cases k <;> simp [sK, abs_of_pos hε, hε.le]
    refine ⟨by simpa [qK, Real.dist_eq] using hs.trans_lt (by dsimp [ε]; linarith), ?_⟩
    simpa [qK, Real.dist_eq, abs_mul, hmM_abs0] using hs.trans_lt (by dsimp [ε]; linarith)
  have hseg_in (mF : ℝ × ℝ → ℝ) (q : ℝ × ℝ) (hq : q ∈ Metric.ball 0 r₂) (hmq : |mF q| ≤ 2) :
      ∀ t ∈ Icc (-r₂) r₂, (q.1 + t, q.2 + t * mF q) ∈ Metric.ball 0 r₁ := fun t ht => by
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff] at hq ⊢
    simp only [Prod.fst_zero, Prod.snd_zero, Real.dist_eq, sub_zero] at hq ⊢
    have ht_abs : |t| ≤ r₂ := abs_le.mpr ht
    refine ⟨(abs_add_le _ _).trans_lt (by linarith), ?_⟩
    have htm : |t * mF q| ≤ 2 * r₂ := by rw [abs_mul]; nlinarith [abs_nonneg t, abs_nonneg (mF q)]
    exact (abs_add_le _ _).trans_lt (by linarith)
  let base3 (q : ℝ × ℝ) : Space := ![1, q.1, q.2, h q]
  let dir3 (mF : ℝ × ℝ → ℝ) (q : ℝ × ℝ) : Space := ![0, 1, mF q, hx q + mF q * hy q]
  have hline3_eq (mF : ℝ × ℝ → ℝ) (q : ℝ × ℝ) (t : ℝ) :
      base3 q + t • dir3 mF q = ![1, q.1 + t, q.2 + t * mF q, h q + t * (hx q + mF q * hy q)] := by
    ext i; fin_cases i <;> simp [base3, dir3]
  let P9 : Fin 9 → Space := fun idx =>
    let k : Fin 3 := ⟨idx.val / 3, by omega⟩
    let j : Fin 3 := ⟨idx.val % 3, by omega⟩
    base3 (qK k) + sK j • dir3 mP (qK k)
  obtain ⟨Q, hQ_hom, hQ_ne, hQ_van9⟩ := exists_nonzero_quadric_vanishing_at_nine P9
  have hQ_on_Lk (k : Fin 3) (t : ℝ) : MvPolynomial.eval (base3 (qK k) + t • dir3 mP (qK k)) Q = 0 := by
    refine quadric_vanishes_on_line_of_three_roots hQ_hom (base3 (qK k)) (dir3 mP (qK k))
      (sK 0) (sK 1) (sK 2) (by simp [sK]; linarith) (by simp [sK]; linarith) (by simp [sK]; linarith)
      ?_ ?_ ?_ t
    · exact hQ_van9 ⟨3 * k.val + 0, by omega⟩ |> fun h => by
        simpa [P9, show (3 * k.val + 0) / 3 = k.val by omega, show (3 * k.val + 0) % 3 = 0 by omega] using h
    · exact hQ_van9 ⟨3 * k.val + 1, by omega⟩ |> fun h => by
        simpa [P9, show (3 * k.val + 1) / 3 = k.val by omega, show (3 * k.val + 1) % 3 = 1 by omega] using h
    · exact hQ_van9 ⟨3 * k.val + 2, by omega⟩ |> fun h => by
        simpa [P9, show (3 * k.val + 2) / 3 = k.val by omega, show (3 * k.val + 2) % 3 = 2 by omega] using h
  have hQ_on_patch : ∀ q ∈ Metric.ball (0 : ℝ × ℝ) (ε / 8), MvPolynomial.eval ![1, q.1, q.2, h q] Q = 0 := by
    intro q hq_small
    have hq_r2 : q ∈ Metric.ball 0 r₂ :=
      Metric.ball_subset_ball (by dsimp [ε]; linarith) hq_small
    have hq_abs1 : |q.1| < ε / 8 := by
      rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff] at hq_small; simpa [Real.dist_eq] using hq_small.1
    have hq_abs2 : |q.2| < ε / 8 := by
      rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff] at hq_small; simpa [Real.dist_eq] using hq_small.2
    let denom (k : Fin 3) : ℝ := mP (qK k) - mM q
    have hden_ge32 (k : Fin 3) : 3 / 2 ≤ |denom k| := by
      have d1 := (hball₂ (hqK_ball k)).2.1; have d2 := (hball₂ hq_r2).2.2
      have htri : |mP (0, 0) - mM (0, 0)| ≤ |denom k| + |mP (qK k) - mP (0, 0)| + |mM q - mM (0, 0)| := by
        have heq : mP (0, 0) - mM (0, 0) = denom k - (mP (qK k) - mP (0, 0)) + (mM q - mM (0, 0)) := by
          dsimp [denom]; ring
        rw [heq]; exact (abs_add_le _ _).trans (by linarith [abs_sub (denom k) (mP (qK k) - mP (0, 0))])
      linarith
    have hdenom_ne (k : Fin 3) : denom k ≠ 0 := fun h0 => by have := hden_ge32 k; rw [h0, abs_zero] at this; linarith
    let uI (k : Fin 3) : ℝ := (q.2 - (qK k).2 + ((qK k).1 - q.1) * mM q) / denom k
    let tI (k : Fin 3) : ℝ := (qK k).1 - q.1 + uI k
    have hmeet_xy (k : Fin 3) :
        (q.1 + tI k, q.2 + tI k * mM q) = ((qK k).1 + uI k, (qK k).2 + uI k * mP (qK k)) := by
      ext
      · dsimp [tI]; ring
      · have hd : mP (qK k) - mM q ≠ 0 := hdenom_ne k
        dsimp [tI, uI, denom]; field_simp [hd]; ring
    have huI_bd (k : Fin 3) : |uI k| < 5 * ε / 12 := by
      have hs : |sK k| ≤ ε := by fin_cases k <;> simp [sK, abs_of_pos hε, hε.le]
      have hnum : q.2 - (qK k).2 + ((qK k).1 - q.1) * mM q =
          q.2 - q.1 * mM q + sK k * (mM q - mM (0, 0)) := by dsimp [qK]; ring
      have hnum_abs : |q.2 - (qK k).2 + ((qK k).1 - q.1) * mM q| < 5 * ε / 8 := by
        rw [hnum]
        have h1 : |q.2 - q.1 * mM q| ≤ |q.2| + |q.1| * |mM q| := (abs_sub _ _).trans (by rw [abs_mul])
        have h2 : |sK k * (mM q - mM (0, 0))| ≤ ε * (1 / 4) := by
          rw [abs_mul]; exact mul_le_mul hs (hball₂ hq_r2).2.2.le (abs_nonneg _) hε.le
        have h3 : |q.1| * |mM q| ≤ (ε / 8) * 2 := mul_le_mul hq_abs1.le (hmM_bd q hq_r2) (abs_nonneg _) (by positivity)
        exact (abs_add_le _ _).trans_lt (by linarith)
      dsimp [uI]; rw [abs_div, div_lt_iff₀ (by linarith [hden_ge32 k])]
      nlinarith [hnum_abs, hden_ge32 k, hε]
    have htI_bd (k : Fin 3) : |tI k| ≤ r₂ := by
      have hs : |sK k| ≤ ε := by fin_cases k <;> simp [sK, abs_of_pos hε, hε.le]
      have hu := (huI_bd k).le
      have htri : |tI k| ≤ |sK k| + |q.1| + |uI k| := by
        dsimp [tI, qK]; exact (abs_add_le _ _).trans (by linarith [abs_sub (sK k) q.1])
      dsimp [ε] at *; linarith
    have huI_le_r2 (k : Fin 3) : |uI k| ≤ r₂ := by have := (huI_bd k).le; dsimp [ε] at *; linarith
    have hmeet3 (k : Fin 3) :
        base3 q + tI k • dir3 mM q = base3 (qK k) + uI k • dir3 mP (qK k) := by
      rw [hline3_eq, hline3_eq]
      have hxy := hmeet_xy k
      have hx_eq : q.1 + tI k = (qK k).1 + uI k := congrArg Prod.fst hxy
      have hy_eq : q.2 + tI k * mM q = (qK k).2 + uI k * mP (qK k) := congrArg Prod.snd hxy
      have hw1 : h (q.1 + tI k, q.2 + tI k * mM q) = h q + tI k * (hx q + mM q * hy q) :=
        hrulingM (show -r₂ ≤ 0 by linarith) (show 0 ≤ r₂ by linarith)
          (hseg_in mM q hq_r2 (hmM_bd q hq_r2)) (tI k) (abs_le.mp (htI_bd k))
      have hw2 : h ((qK k).1 + uI k, (qK k).2 + uI k * mP (qK k)) =
          h (qK k) + uI k * (hx (qK k) + mP (qK k) * hy (qK k)) :=
        hrulingP (show -r₂ ≤ 0 by linarith) (show 0 ≤ r₂ by linarith)
          (hseg_in mP (qK k) (hqK_ball k) (hmP_bd (qK k) (hqK_ball k))) (uI k) (abs_le.mp (huI_le_r2 k))
      have hw_eq : h q + tI k * (hx q + mM q * hy q) =
          h (qK k) + uI k * (hx (qK k) + mP (qK k) * hy (qK k)) := by rw [← hw1, ← hw2, hxy]
      ext i; fin_cases i <;> simp [hx_eq, hy_eq, hw_eq]
    have ht_dist (i j : Fin 3) (hij : i ≠ j) : tI i ≠ tI j := by
      intro heq
      have hdiff : sK i - sK j = uI j - uI i := by dsimp [tI, qK] at heq; linarith
      have hs_ge : ε ≤ |sK i - sK j| := by
        fin_cases i <;> fin_cases j <;> simp [sK] at hij ⊢ <;>
          first | rw [abs_of_pos hε] |
            (rw [show ε + ε = 2 * ε by ring, abs_of_pos (by linarith : 0 < 2 * ε)]; linarith) |
            (rw [show -ε - ε = -(2 * ε) by ring, abs_neg, abs_of_pos (by linarith : 0 < 2 * ε)]; linarith)
      have hu_lt : |uI j - uI i| < 5 * ε / 6 := by
        have htri := abs_sub (uI j) (uI i); linarith [huI_bd i, huI_bd j]
      rw [hdiff] at hs_ge; linarith
    have hQ_line := quadric_vanishes_on_line_of_three_roots hQ_hom (base3 q) (dir3 mM q)
      (tI 0) (tI 1) (tI 2) (ht_dist 0 1 (by decide)) (ht_dist 0 2 (by decide)) (ht_dist 1 2 (by decide))
      (by rw [hmeet3 0]; exact hQ_on_Lk 0 (uI 0))
      (by rw [hmeet3 1]; exact hQ_on_Lk 1 (uI 1))
      (by rw [hmeet3 2]; exact hQ_on_Lk 2 (uI 2)) 0
    simpa [base3] using hQ_line
  exact hQ_ne (eq_zero_of_vanishes_on_graph_patch G Q hG_hom hG_irr (by decide : 2 < 4) hQ_hom
    (by rw [hGw]; exact one_ne_zero) h 0 (ε / 8) (by positivity)
    (fun p hp => hG_van p (hsub (Metric.ball_subset_ball (by dsimp [ε]; linarith) hp)))
    hQ_on_patch)

/-- **Part 1 — Lemma DR (`lemmaDR_no_hyperbolic_zero_of_no_4R`):**
An irreducible homogeneous real quartic `F` with no proper 4R line has NO smooth real
hyperbolic zero (`secondFundFormDisc < 0`). -/
public theorem lemmaDR_no_hyperbolic_zero_of_no_4R
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4) (hF_irr : Irreducible F)
    (hno4r : ¬ TheoremQ.HasProper4RLine (fun x => MvPolynomial.eval x F))
    (z e₁ e₂ : Space) (hz : MvPolynomial.eval z F = 0)
    (hLz : fderiv ℝ (fun x => MvPolynomial.eval x F) z ≠ 0)
    (he₁ : fderiv ℝ (fun x => MvPolynomial.eval x F) z e₁ = 0)
    (he₂ : fderiv ℝ (fun x => MvPolynomial.eval x F) z e₂ = 0)
    (hli : LinearIndependent ℝ ![z, e₁, e₂])
    (hneg : secondFundFormDisc F z e₁ e₂ < 0) : False := by
  -- 1. Diagonalize the indefinite quadratic form `Q_z` on `span(e₁, e₂)` to `u₁² - u₂²` (up to nonzero scale)
  let q1 := quarticTaylorCoeff F z 2 e₁
  let q2 := quarticTaylorCoeff F z 2 e₂
  let b12 := (quarticTaylorCoeff F z 2 (e₁ + e₂) - q1 - q2) / 2
  have hdisc : 0 < b12 ^ 2 - q1 * q2 := by
    have : secondFundFormDisc F z e₁ e₂ = q1 * q2 - b12 ^ 2 := rfl; linarith
  -- Construct two linearly independent null vectors `w₁, w₂` of `Q_z` in `span(e₁, e₂)`
  obtain ⟨w₁, w₂, hw_li, hw1_ker, hw2_ker, hw1_Q, hw2_Q, hw_B⟩ :
      ∃ w₁ w₂ : Space, LinearIndependent ℝ ![z, w₁, w₂] ∧
        fderiv ℝ (fun x => MvPolynomial.eval x F) z w₁ = 0 ∧
        fderiv ℝ (fun x => MvPolynomial.eval x F) z w₂ = 0 ∧
        quarticTaylorCoeff F z 2 w₁ = 0 ∧ quarticTaylorCoeff F z 2 w₂ = 0 ∧
        quarticTaylorCoeff F z 2 (w₁ + w₂) ≠ 0 := by
    -- Helper: `Q_z(a e₁ + b e₂) = a² q1 + 2 a b b12 + b² q2`
    have hQ_comb (a b : ℝ) :
        quarticTaylorCoeff F z 2 (a • e₁ + b • e₂) = a ^ 2 * q1 + 2 * a * b * b12 + b ^ 2 * q2 := by
      have hquad : ∀ x₁ x₂ : ℝ, quarticTaylorCoeff F z 2 (x₁ • e₁ + x₂ • e₂) =
          x₁ ^ 2 * q1 + x₁ * x₂ * (quarticTaylorCoeff F z 2 (e₁ + e₂) - q1 - q2) + x₂ ^ 2 * q2 := by
        -- Prove via polynomial induction on `F`
        have hind (P : MvPolynomial (Fin 4) ℝ) :
            (∀ v, quarticTaylorCoeff P z 0 v = MvPolynomial.eval z P) ∧
            (∀ x₁ x₂ : ℝ, quarticTaylorCoeff P z 1 (x₁ • e₁ + x₂ • e₂) =
              x₁ * quarticTaylorCoeff P z 1 e₁ + x₂ * quarticTaylorCoeff P z 1 e₂) ∧
            (∀ x₁ x₂ : ℝ, quarticTaylorCoeff P z 2 (x₁ • e₁ + x₂ • e₂) =
              x₁ ^ 2 * quarticTaylorCoeff P z 2 e₁ +
              x₁ * x₂ * (quarticTaylorCoeff P z 2 (e₁ + e₂) -
                quarticTaylorCoeff P z 2 e₁ - quarticTaylorCoeff P z 2 e₂) +
              x₂ ^ 2 * quarticTaylorCoeff P z 2 e₂) := by
          have hmul (p : MvPolynomial (Fin 4) ℝ) (i : Fin 4) (v : Space) :
              quarticTaylorCoeff (p * MvPolynomial.X i) z 0 v = quarticTaylorCoeff p z 0 v * z i ∧
              quarticTaylorCoeff (p * MvPolynomial.X i) z 1 v =
                quarticTaylorCoeff p z 0 v * v i + quarticTaylorCoeff p z 1 v * z i ∧
              quarticTaylorCoeff (p * MvPolynomial.X i) z 2 v =
                quarticTaylorCoeff p z 1 v * v i + quarticTaylorCoeff p z 2 v * z i := by
            have hP : quarticLinePoly (p * MvPolynomial.X i) z v =
                quarticLinePoly p z v * Polynomial.C (z i) +
                quarticLinePoly p z v * Polynomial.C (v i) * Polynomial.X := by
              simp only [quarticLinePoly, map_mul, MvPolynomial.aeval_X]; ring
            exact ⟨by simp [quarticTaylorCoeff, hP],
              by simp [quarticTaylorCoeff, hP, Polynomial.coeff_mul_C, Polynomial.coeff_mul_X]; ring,
              by simp [quarticTaylorCoeff, hP, Polynomial.coeff_mul_C, Polynomial.coeff_mul_X]; ring⟩
          induction P using MvPolynomial.induction_on with
          | C r => exact ⟨fun _ => by simp [quarticTaylorCoeff, quarticLinePoly],
              fun _ _ => by simp [quarticTaylorCoeff, quarticLinePoly],
              fun _ _ => by simp [quarticTaylorCoeff, quarticLinePoly]⟩
          | add p q hp hq =>
            have ha (k : ℕ) (v : Space) : quarticTaylorCoeff (p + q) z k v =
                quarticTaylorCoeff p z k v + quarticTaylorCoeff q z k v := by
              simp [quarticTaylorCoeff, quarticLinePoly]
            exact ⟨fun v => by simp [ha, hp.1, hq.1],
              fun x₁ x₂ => by simp only [ha, hp.2.1, hq.2.1]; ring,
              fun x₁ x₂ => by simp only [ha, hp.2.2, hq.2.2]; ring⟩
          | mul_X p i hp =>
            have hlin1 : quarticTaylorCoeff p z 1 (e₁ + e₂) =
                quarticTaylorCoeff p z 1 e₁ + quarticTaylorCoeff p z 1 e₂ := by
              simpa using hp.2.1 1 1
            refine ⟨fun v => by rw [(hmul p i v).1, hp.1]; simp, fun x₁ x₂ => ?_, fun x₁ x₂ => ?_⟩
            · rw [(hmul p i _).2.1, (hmul p i e₁).2.1, (hmul p i e₂).2.1, hp.1, hp.1, hp.1, hp.2.1]
              simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
            · rw [(hmul p i _).2.2, (hmul p i (e₁ + e₂)).2.2, (hmul p i e₁).2.2, (hmul p i e₂).2.2,
                hp.2.1, hp.2.2, hlin1]
              simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
        exact (hind F).2.2
      rw [hquad]; dsimp [q1, q2, b12]; ring
    have hli_ab (a₁ b₁ a₂ b₂ : ℝ) (hdet : a₁ * b₂ - a₂ * b₁ ≠ 0) :
        LinearIndependent ℝ ![z, a₁ • e₁ + b₁ • e₂, a₂ • e₁ + b₂ • e₂] := by
      rw [Fintype.linearIndependent_iff]; intro c hc
      have h0 := Fintype.linearIndependent_iff.mp hli
        ![c 0, c 1 * a₁ + c 2 * a₂, c 1 * b₁ + c 2 * b₂] (by
          simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.head_cons, Matrix.tail_cons] at hc ⊢
          convert hc using 1; module)
      have hc0 : c 0 = 0 := by simpa using h0 0
      have h1 : c 1 * a₁ + c 2 * a₂ = 0 := by simpa using h0 1
      have h2 : c 1 * b₁ + c 2 * b₂ = 0 := by simpa using h0 2
      have hc1 : c 1 = 0 := (mul_eq_zero.mp (show (a₁ * b₂ - a₂ * b₁) * c 1 = 0 by linear_combination b₂ * h1 - a₂ * h2)).resolve_left hdet
      have hc2 : c 2 = 0 := (mul_eq_zero.mp (show (a₁ * b₂ - a₂ * b₁) * c 2 = 0 by linear_combination -b₁ * h1 + a₁ * h2)).resolve_left hdet
      intro i; fin_cases i; exact hc0; exact hc1; exact hc2
    let s : ℝ := Real.sqrt (b12 ^ 2 - q1 * q2)
    have hs_pos : 0 < s := Real.sqrt_pos.mpr hdisc
    have hs_sq : s ^ 2 = b12 ^ 2 - q1 * q2 := Real.sq_sqrt hdisc.le
    by_cases hq1 : q1 = 0
    · have hb12_ne : b12 ≠ 0 := fun h0 => by rw [hq1, h0] at hdisc; linarith
      refine ⟨e₁, (-q2) • e₁ + (2 * b12) • e₂, ?_, he₁, by simp [map_add, map_smul, he₁, he₂],
        by exact hq1, by rw [hQ_comb, hq1]; ring, ?_⟩
      · simpa using hli_ab 1 0 (-q2) (2 * b12) (by simp [hb12_ne])
      · rw [show e₁ + ((-q2) • e₁ + (2 * b12) • e₂) = (1 - q2) • e₁ + (2 * b12) • e₂ by module,
          hQ_comb, hq1]; nlinarith [sq_pos_of_ne_zero hb12_ne]
    · refine ⟨(-b12 + s) • e₁ + q1 • e₂, (-b12 - s) • e₁ + q1 • e₂,
        hli_ab (-b12 + s) q1 (-b12 - s) q1 (by
          have hdet : (-b12 + s) * q1 - (-b12 - s) * q1 = 2 * s * q1 := by ring
          rw [hdet]; exact mul_ne_zero (mul_ne_zero two_ne_zero hs_pos.ne') hq1),
        by simp [map_add, map_smul, he₁, he₂], by simp [map_add, map_smul, he₁, he₂],
        by rw [hQ_comb]; linear_combination q1 * hs_sq,
        by rw [hQ_comb]; linear_combination q1 * hs_sq, ?_⟩
      rw [show ((-b12 + s) • e₁ + q1 • e₂) + ((-b12 - s) • e₁ + q1 • e₂) =
        (-2 * b12) • e₁ + (2 * q1) • e₂ by module, hQ_comb]
      have hval : (-2 * b12) ^ 2 * q1 + 2 * (-2 * b12) * (2 * q1) * b12 + (2 * q1) ^ 2 * q2 =
          -4 * q1 * (b12 ^ 2 - q1 * q2) := by ring
      rw [hval]; exact mul_ne_zero (mul_ne_zero (by norm_num) hq1) hdisc.ne'
  -- Set `f₁ = w₁ + w₂`, `f₂ = w₁ - w₂` so `Q_z(f₁) = -Q_z(f₂) ≠ 0` and `B_z(f₁, f₂) = 0`!
  let f₁ : Space := w₁ + w₂
  let f₂ : Space := w₁ - w₂
  have hf_li : LinearIndependent ℝ ![z, f₁, f₂] := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    have h0 := Fintype.linearIndependent_iff.mp hw_li ![c 0, c 1 + c 2, c 1 - c 2] (by
      simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons] at hc ⊢
      convert hc using 1; dsimp [f₁, f₂]; module)
    have h1 : c 1 + c 2 = 0 := by simpa using h0 1
    have h2 : c 1 - c 2 = 0 := by simpa using h0 2
    intro i; fin_cases i
    · simpa using h0 0
    · change c 1 = 0; linarith
    · change c 2 = 0; linarith
  -- Choose `n` with `dF_z(n) = 1`
  obtain ⟨n₀, hn₀⟩ : ∃ n₀ : Space, fderiv ℝ (fun x => MvPolynomial.eval x F) z n₀ ≠ 0 := by
    by_contra! hall; exact hLz (ContinuousLinearMap.ext hall)
  let n : Space := (fderiv ℝ (fun x => MvPolynomial.eval x F) z n₀)⁻¹ • n₀
  have hn_val : fderiv ℝ (fun x => MvPolynomial.eval x F) z n = 1 := by
    simp [n, map_smul, smul_eq_mul, inv_mul_cancel₀ hn₀]
  -- Build invertible matrix `M = [z, f₁, f₂, n]` and pull back `G = linPullback M F`
  let M : Matrix (Fin 4) (Fin 4) ℝ := (Matrix.of ![z, f₁, f₂, n])ᵀ
  have hM_mv (s x y w : ℝ) : M *ᵥ ![s, x, y, w] = s • z + x • f₁ + y • f₂ + w • n := by
    ext i; simp only [M, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.transpose_apply,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  have hM_det : M.det ≠ 0 := by
    rw [Matrix.det_transpose]; intro hdet; rw [← Matrix.det_transpose] at hdet
    obtain ⟨c, hc_ne, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
    have hcomb : c 0 • z + c 1 • f₁ + c 2 • f₂ + c 3 • n = 0 := by
      ext i; simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm, add_assoc] using congrFun hker i
    have hLz_z : fderiv ℝ (fun x => MvPolynomial.eval x F) z z = 0 := by
      have hline : ∀ t : ℝ, MvPolynomial.eval (z + t • z) F = 0 := fun t => by
        rw [show z + t • z = (1 + t) • z by module, hF_hom.eval_smul, hz, mul_zero]
      have h1 : HasDerivAt (fun t : ℝ => MvPolynomial.eval (z + t • z) F)
          (fderiv ℝ (fun x => MvPolynomial.eval x F) z z) 0 := by
        have hl : HasDerivAt (fun t : ℝ => z + t • z) z 0 := by simpa using ((hasDerivAt_id (0 : ℝ)).smul_const z).const_add z
        exact (show HasFDerivAt (fun x => MvPolynomial.eval x F)
          (fderiv ℝ (fun x => MvPolynomial.eval x F) z) (z + (0 : ℝ) • z) by
            simpa using ((contDiff_eval_mvPoly F).differentiable (by simp) z).hasFDerivAt).comp_hasDerivAt 0 hl
      exact h1.unique (by simp_rw [hline]; exact hasDerivAt_const 0 0)
    have hc3 : c 3 = 0 := by
      have happ := congrArg (fderiv ℝ (fun x => MvPolynomial.eval x F) z) hcomb
      simp [f₁, f₂, map_add, map_sub, map_smul, hLz_z, hw1_ker, hw2_ker, hn_val] at happ
      exact happ
    have h012 := Fintype.linearIndependent_iff.mp hf_li ![c 0, c 1, c 2] (by
      simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons]
      simpa [hc3, add_assoc] using hcomb)
    exact hc_ne (funext fun i => by fin_cases i; exact h012 0; exact h012 1; exact h012 2; exact hc3)
  let G : MvPolynomial (Fin 4) ℝ := linPullback M F
  have hG_hom : G.IsHomogeneous 4 := linPullback_isHomogeneous M hF_hom
  have hG_irr : Irreducible G := irreducible_linPullback hM_det hF_irr
  have hno4rG : ¬ TheoremQ.HasProper4RLine (fun x => MvPolynomial.eval x G) :=
    fun h => hno4r ((hasProper4RLine_linPullback_iff hM_det F).mp h)
  have hG0 : MvPolynomial.eval ![1, 0, 0, 0] G = 0 := by rw [eval_linPullback, hM_mv]; simpa using hz
  have hG_pderiv (j : Fin 4) :
      MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv j G) =
        fderiv ℝ (fun x => MvPolynomial.eval x F) z (M *ᵥ Pi.single j 1) := by
    have h1 := fderiv_eval_mvPoly_apply G ![1, 0, 0, 0] (Pi.single j 1)
    rw [eval_linPullback_fderiv] at h1
    have hM10 : M *ᵥ ![1, 0, 0, 0] = z := by rw [hM_mv]; simp
    rw [hM10] at h1
    rw [h1, Finset.sum_eq_single j]
    · simp
    · intro i _ hij; simp [Pi.single_eq_of_ne hij]
    · intro hm; exact absurd (Finset.mem_univ j) hm
  have hGx : MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 1 G) = 0 := by
    rw [hG_pderiv 1, show M *ᵥ Pi.single 1 1 = f₁ by rw [show Pi.single (1 : Fin 4) (1 : ℝ) = ![0, 1, 0, 0] by ext i; fin_cases i <;> simp, hM_mv]; simp]
    simp [f₁, map_add, hw1_ker, hw2_ker]
  have hGy : MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 2 G) = 0 := by
    rw [hG_pderiv 2, show M *ᵥ Pi.single 2 1 = f₂ by rw [show Pi.single (2 : Fin 4) (1 : ℝ) = ![0, 0, 1, 0] by ext i; fin_cases i <;> simp, hM_mv]; simp]
    simp [f₂, map_sub, hw1_ker, hw2_ker]
  have hGw : MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 3 G) = 1 := by
    rw [hG_pderiv 3, show M *ᵥ Pi.single 3 1 = n by rw [show Pi.single (3 : Fin 4) (1 : ℝ) = ![0, 0, 0, 1] by ext i; fin_cases i <;> simp, hM_mv]; simp]
    exact hn_val
  -- 2. Extract the smooth implicit graph `w = h(x, y)` on `B(0, r)`
  obtain ⟨r, h, hr, hh_cd, hh0, hhf0, hG_van, hGw_ne⟩ :=
    exists_smooth_graph_normalized G hG0 hGx hGy hGw
  let hx : ℝ × ℝ → ℝ := fun q => fderiv ℝ h q (1, 0)
  let hy : ℝ × ℝ → ℝ := fun q => fderiv ℝ h q (0, 1)
  let hxx : ℝ × ℝ → ℝ := fun q => fderiv ℝ hx q (1, 0)
  let hxy : ℝ × ℝ → ℝ := fun q => fderiv ℝ hx q (0, 1)
  let hyy : ℝ × ℝ → ℝ := fun q => fderiv ℝ hy q (0, 1)
  have hU_open : IsOpen (Metric.ball (0 : ℝ × ℝ) r) := Metric.isOpen_ball
  have hpart_cd (f : ℝ × ℝ → ℝ) (hf : ContDiffOn ℝ (⊤ : ℕ∞) f (Metric.ball 0 r)) (w : ℝ × ℝ) :
      ContDiffOn ℝ (⊤ : ℕ∞) (fun q => fderiv ℝ f q w) (Metric.ball 0 r) :=
    (ContinuousLinearMap.apply ℝ ℝ w).contDiff.comp_contDiffOn
      (hf.fderiv_of_isOpen hU_open (m := (⊤ : ℕ∞)) (by simp))
  have hhx_cd : ContDiffOn ℝ (⊤ : ℕ∞) hx (Metric.ball 0 r) := hpart_cd h hh_cd (1, 0)
  have hhy_cd : ContDiffOn ℝ (⊤ : ℕ∞) hy (Metric.ball 0 r) := hpart_cd h hh_cd (0, 1)
  have hhxx_cd : ContDiffOn ℝ (⊤ : ℕ∞) hxx (Metric.ball 0 r) := hpart_cd hx hhx_cd (1, 0)
  have hhxy_cd : ContDiffOn ℝ (⊤ : ℕ∞) hxy (Metric.ball 0 r) := hpart_cd hx hhx_cd (0, 1)
  have hhyy_cd : ContDiffOn ℝ (⊤ : ℕ∞) hyy (Metric.ball 0 r) := hpart_cd hy hhy_cd (0, 1)
  -- At `(0, 0)`: `hx 0 = hy 0 = 0`, `hxx 0 + hyy 0 = 0`, `hxy 0 = 0`, `hyy 0 ≠ 0`!
  have hh0' : h 0 = 0 := hh0
  have hhf0' : fderiv ℝ h 0 = 0 := hhf0
  have hhx0 : hx 0 = 0 := by simp [hx, hhf0']
  have hhy0 : hy 0 = 0 := by simp [hy, hhf0']
  have h0_mem : (0 : ℝ × ℝ) ∈ Metric.ball (0 : ℝ × ℝ) r := Metric.mem_ball_self hr
  have ht0 (u₁ u₂ : ℝ) : 2 * quarticTaylorCoeff G ![1, 0, 0, 0] 2 ![0, u₁, u₂, 0] +
      (u₁ ^ 2 * hxx 0 + 2 * u₁ * u₂ * hxy 0 + u₂ ^ 2 * hyy 0) = 0 := by
    have h1 := (graph_taylor_identities G hG_hom hh_cd hG_van h0_mem u₁ u₂).2.1
    change 2 * quarticTaylorCoeff G ![1, (0 : ℝ × ℝ).1, (0 : ℝ × ℝ).2, h 0] 2
        ![0, u₁, u₂, u₁ * hx 0 + u₂ * hy 0] +
      MvPolynomial.eval ![1, (0 : ℝ × ℝ).1, (0 : ℝ × ℝ).2, h 0] (MvPolynomial.pderiv 3 G) *
        (u₁ ^ 2 * hxx 0 + 2 * u₁ * u₂ * hxy 0 + u₂ ^ 2 * hyy 0) = 0 at h1
    simpa [hh0', hhx0, hhy0, hGw] using h1
  have hQ_G (u₁ u₂ : ℝ) : quarticTaylorCoeff G ![1, 0, 0, 0] 2 ![0, u₁, u₂, 0] =
      quarticTaylorCoeff F z 2 (u₁ • f₁ + u₂ • f₂) := by
    simp only [quarticTaylorCoeff, G, quarticLinePoly_linPullback, hM_mv]; simp
  have hQ_smul (v : Space) (c : ℝ) :
      quarticTaylorCoeff F z 2 (c • v) = c ^ 2 * quarticTaylorCoeff F z 2 v := by
    have hp : quarticLinePoly F z (c • v) =
        (quarticLinePoly F z v).comp (Polynomial.C c * Polynomial.X) := by
      apply Polynomial.funext; intro t
      rw [Polynomial.eval_comp, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X,
        quarticLinePoly_eval', quarticLinePoly_eval', smul_smul, mul_comm]
    have hdeg := quarticLinePoly_natDegree_le' hF_hom z v
    have hdecomp : quarticLinePoly F z v =
        Polynomial.C ((quarticLinePoly F z v).coeff 0) +
        Polynomial.C ((quarticLinePoly F z v).coeff 1) * Polynomial.X +
        Polynomial.C ((quarticLinePoly F z v).coeff 2) * Polynomial.X ^ 2 +
        Polynomial.C ((quarticLinePoly F z v).coeff 3) * Polynomial.X ^ 3 +
        Polynomial.C ((quarticLinePoly F z v).coeff 4) * Polynomial.X ^ 4 := by
      rw [Polynomial.as_sum_range_C_mul_X_pow' (quarticLinePoly F z v) (Nat.lt_succ_of_le hdeg)]
      simp [Finset.sum_range_succ]
    have hp2 : quarticLinePoly F z (c • v) =
        Polynomial.C ((quarticLinePoly F z v).coeff 0) +
        Polynomial.C ((quarticLinePoly F z v).coeff 1 * c) * Polynomial.X +
        Polynomial.C ((quarticLinePoly F z v).coeff 2 * c ^ 2) * Polynomial.X ^ 2 +
        Polynomial.C ((quarticLinePoly F z v).coeff 3 * c ^ 3) * Polynomial.X ^ 3 +
        Polynomial.C ((quarticLinePoly F z v).coeff 4 * c ^ 4) * Polynomial.X ^ 4 := by
      apply Polynomial.funext; intro t
      rw [hp, hdecomp]; simp; ring
    change (quarticLinePoly F z (c • v)).coeff 2 = c ^ 2 * (quarticLinePoly F z v).coeff 2
    rw [hp2]
    simp only [Polynomial.coeff_add, Polynomial.coeff_C, Polynomial.coeff_C_mul, Polynomial.coeff_X,
      Polynomial.coeff_X_pow]
    norm_num; ring
  have h_p11 : hxx 0 + 2 * hxy 0 + hyy 0 = 0 := by
    have h1 := ht0 1 1; rw [hQ_G] at h1
    have h2 : (1 : ℝ) • f₁ + (1 : ℝ) • f₂ = (2 : ℝ) • w₁ := by dsimp [f₁, f₂]; module
    rw [h2, hQ_smul, hw1_Q] at h1; linarith
  have h_p1m1 : hxx 0 - 2 * hxy 0 + hyy 0 = 0 := by
    have h1 := ht0 1 (-1); rw [hQ_G] at h1
    have h2 : (1 : ℝ) • f₁ + (-1 : ℝ) • f₂ = (2 : ℝ) • w₂ := by dsimp [f₁, f₂]; module
    rw [h2, hQ_smul, hw2_Q] at h1; linarith
  have hhxx0_ne : hxx 0 ≠ 0 := by
    have h1 := ht0 1 0; rw [hQ_G] at h1
    intro h0; rw [h0] at h1; simp [f₁] at h1; exact hw_B h1
  have hhxy0 : hxy 0 = 0 := by linarith
  have hhyy0_eq : hyy 0 = -hxx 0 := by linarith
  have hhyy0_ne : hyy 0 ≠ 0 := by rw [hhyy0_eq]; exact neg_ne_zero.mpr hhxx0_ne
  -- 3. Define the two smooth asymptotic slope fields `m₊, m₋` on a smaller open ball `B(0, r₁)`
  let Δ_h : ℝ × ℝ → ℝ := fun q => (hxy q) ^ 2 - hxx q * hyy q
  have hΔ_cd : ContDiffOn ℝ (⊤ : ℕ∞) Δ_h (Metric.ball 0 r) :=
    (hhxy_cd.pow 2).sub (hhxx_cd.mul hhyy_cd)
  have hΔ0 : 0 < Δ_h 0 := by
    dsimp [Δ_h]; rw [hhxy0, hhyy0_eq]; nlinarith [sq_pos_of_ne_zero hhxx0_ne]
  have hopen_sub : ∀ᶠ q in 𝓝 (0 : ℝ × ℝ),
      q ∈ Metric.ball (0 : ℝ × ℝ) r ∧ 0 < Δ_h q ∧ hyy q ≠ 0 := by
    have h1 : ∀ᶠ q in 𝓝 (0 : ℝ × ℝ), q ∈ Metric.ball (0 : ℝ × ℝ) r := hU_open.mem_nhds h0_mem
    have h2 : ∀ᶠ q in 𝓝 (0 : ℝ × ℝ), 0 < Δ_h q :=
      (hΔ_cd.continuousOn.continuousAt h1).tendsto.eventually (Ioi_mem_nhds hΔ0)
    have h3 : ∀ᶠ q in 𝓝 (0 : ℝ × ℝ), hyy q ≠ 0 :=
      (hhyy_cd.continuousOn.continuousAt h1).tendsto.eventually (isOpen_ne.mem_nhds hhyy0_ne)
    exact h1.and (h2.and h3)
  obtain ⟨r₁, hr₁, hball₁⟩ := Metric.eventually_nhds_iff.mp hopen_sub
  let mFun (σ : ℝ) : ℝ × ℝ → ℝ := fun q => (-hxy q + σ * Real.sqrt (Δ_h q)) / hyy q
  have hm_cd (σ : ℝ) : ContDiffOn ℝ 1 (mFun σ) (Metric.ball 0 r₁) := by
    have hsub : Metric.ball (0 : ℝ × ℝ) r₁ ⊆ Metric.ball (0 : ℝ × ℝ) r := fun q hq => (hball₁ hq).1
    have hsqrt_cd : ContDiffOn ℝ 1 (fun q => Real.sqrt (Δ_h q)) (Metric.ball 0 r₁) := by
      intro q hq
      have hpos : Δ_h q ≠ 0 := (hball₁ hq).2.1.ne'
      have h1 : ContDiffAt ℝ 1 (fun x : ℝ => x ^ (1 / 2 : ℝ)) (Δ_h q) :=
        Real.contDiffAt_rpow_const_of_ne hpos
      have h2 : ContDiffAt ℝ 1 (fun x : ℝ × ℝ => (Δ_h x) ^ (1 / 2 : ℝ)) q :=
        h1.comp q (((hΔ_cd.of_le (by simp)).mono hsub).contDiffAt (Metric.isOpen_ball.mem_nhds hq))
      have heq : (fun x : ℝ × ℝ => (Δ_h x) ^ (1 / 2 : ℝ)) = fun x => Real.sqrt (Δ_h x) :=
        funext fun x => (Real.sqrt_eq_rpow (Δ_h x)).symm
      rw [heq] at h2; exact h2.contDiffWithinAt
    exact ((((hhxy_cd.of_le (by simp)).mono hsub).neg).add (contDiffOn_const.mul hsqrt_cd)).div
      ((hhyy_cd.of_le (by simp)).mono hsub) (fun q hq => (hball₁ hq).2.2)
  have hm_root (σ : ℝ) (hσ : σ ^ 2 = 1) (q : ℝ × ℝ) (hq : q ∈ Metric.ball 0 r₁) :
      hxx q + 2 * mFun σ q * hxy q + (mFun σ q) ^ 2 * hyy q = 0 := by
    have hyn : hyy q ≠ 0 := (hball₁ hq).2.2
    have hsq : (Real.sqrt (Δ_h q)) ^ 2 = (hxy q) ^ 2 - hxx q * hyy q := Real.sq_sqrt (hball₁ hq).2.1.le
    dsimp [mFun]; field_simp [hyn]
    linear_combination (hxy q ^ 2 - hxx q * hyy q) * hσ + σ ^ 2 * hsq
  -- Prove the inviscid Burgers equation `fderiv ℝ (mFun σ) q (1, mFun σ q) = 0` on `B(0, r₁)`!
  have hm_burg (σ : ℝ) (hσ : σ ^ 2 = 1) (q : ℝ × ℝ) (hq : q ∈ Metric.ball 0 r₁) :
      fderiv ℝ (mFun σ) q (1, mFun σ q) = 0 := by
    have hqr : q ∈ Metric.ball 0 r := (hball₁ hq).1
    have hyn : hyy q ≠ 0 := (hball₁ hq).2.2
    have hΔp : 0 < Δ_h q := (hball₁ hq).2.1
    let m₁ : ℝ := mFun σ q
    let m₂ : ℝ := mFun (-σ) q
    have hroot1 : hxx q + 2 * m₁ * hxy q + m₁ ^ 2 * hyy q = 0 := hm_root σ hσ q hq
    have hroot2 : hxx q + 2 * m₂ * hxy q + m₂ ^ 2 * hyy q = 0 := hm_root (-σ) (by linarith) q hq
    have hm12_ne : m₁ ≠ m₂ := by
      dsimp [m₁, m₂, mFun]; intro heq
      have h1 : σ * Real.sqrt (Δ_h q) = (-σ) * Real.sqrt (Δ_h q) := by
        have := congrArg (· * hyy q) heq; simp only [div_mul_cancel₀ _ hyn] at this; linarith
      have hσ_ne : σ ≠ 0 := fun h0 => by rw [h0] at hσ; norm_num at hσ
      exact mul_ne_zero hσ_ne (Real.sqrt_pos.mpr hΔp).ne' (by linarith)
    -- Apply Local Lemma Hy at `zq = ![1, q.1, q.2, h q]` with `v₁, v₂` along `(1, m₁), (1, m₂)`!
    let zq : Space := ![1, q.1, q.2, h q]
    let v₁ : Space := ![0, 1, m₁, hx q + m₁ * hy q]
    let v₂ : Space := ![0, 1, m₂, hx q + m₂ * hy q]
    let Gw : ℝ := MvPolynomial.eval zq (MvPolynomial.pderiv 3 G)
    have hGw_q : Gw ≠ 0 := hGw_ne q hqr
    let nq : Space := Gw⁻¹ • ![0, 0, 0, 1]
    have ht1 := graph_taylor_identities G hG_hom hh_cd hG_van hqr 1 m₁
    have ht2 := graph_taylor_identities G hG_hom hh_cd hG_van hqr 1 m₂
    have ht12 := graph_taylor_identities G hG_hom hh_cd hG_van hqr 2 (m₁ + m₂)
    have hv1_ker : fderiv ℝ (fun x => MvPolynomial.eval x G) zq v₁ = 0 := by simpa [zq, v₁] using ht1.1
    have hv2_ker : fderiv ℝ (fun x => MvPolynomial.eval x G) zq v₂ = 0 := by simpa [zq, v₂] using ht2.1
    have hnq_val : fderiv ℝ (fun x => MvPolynomial.eval x G) zq nq = 1 := by
      rw [fderiv_eval_mvPoly_apply]
      simp [nq, Fin.sum_univ_four, Gw, inv_mul_cancel₀ hGw_q]
    have hli_q : LinearIndependent ℝ ![zq, v₁, v₂, nq] := by
      rw [Fintype.linearIndependent_iff]; intro c hc
      have h0 := congrFun hc 0; have h1 := congrFun hc 1; have h2 := congrFun hc 2; have h3 := congrFun hc 3
      dsimp only [zq, v₁, v₂, nq] at h0 h1 h2 h3
      simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, Pi.add_apply, Pi.smul_apply,
        smul_eq_mul, Pi.zero_apply, mul_one, mul_zero, add_zero] at h0 h1 h2 h3
      have hc0 : c 0 = 0 := h0
      rw [hc0, zero_mul, zero_add] at h1 h2 h3
      have hc2 : c 2 = 0 := (mul_eq_zero.mp (show c 2 * (m₂ - m₁) = 0 by linear_combination h2 - m₁ * h1)).resolve_right (sub_ne_zero.mpr hm12_ne.symm)
      have hc1 : c 1 = 0 := by linarith
      have hc3 : c 3 = 0 := (mul_eq_zero.mp (show c 3 * Gw⁻¹ = 0 by rw [hc1, hc2] at h3; linarith)).resolve_right (inv_ne_zero hGw_q)
      intro i; fin_cases i
      · exact hc0
      · exact hc1
      · exact hc2
      · exact hc3
    have hQv1 : quarticTaylorCoeff G zq 2 v₁ = 0 := by
      have h := ht1.2.1; simp only [one_pow, one_mul, mul_one] at h; rw [hroot1, mul_zero, add_zero] at h
      simpa [zq, v₁] using (show quarticTaylorCoeff G zq 2 v₁ = 0 by linarith)
    have hQv2 : quarticTaylorCoeff G zq 2 v₂ = 0 := by
      have h := ht2.2.1; simp only [one_pow, one_mul, mul_one] at h; rw [hroot2, mul_zero, add_zero] at h
      simpa [zq, v₂] using (show quarticTaylorCoeff G zq 2 v₂ = 0 by linarith)
    have hB12_q : quarticTaylorCoeff G zq 2 (v₁ + v₂) - quarticTaylorCoeff G zq 2 v₁ -
        quarticTaylorCoeff G zq 2 v₂ ≠ 0 := by
      have h := ht12.2.1
      have hv12 : v₁ + v₂ = ![0, 2, m₁ + m₂, 2 * hx q + (m₁ + m₂) * hy q] := by
        ext i; fin_cases i <;> simp [v₁, v₂] <;> ring
      rw [← hv12] at h
      have hQ12 : (2 : ℝ) ^ 2 * hxx q + 2 * 2 * (m₁ + m₂) * hxy q + (m₁ + m₂) ^ 2 * hyy q =
          -hyy q * (m₁ - m₂) ^ 2 := by
        linear_combination 2 * hroot1 + 2 * hroot2
      rw [hQ12] at h
      rw [hQv1, hQv2, sub_zero, sub_zero]
      intro h0; rw [h0] at h
      exact mul_ne_zero hGw_q (mul_ne_zero hyn (pow_ne_zero 2 (sub_ne_zero.mpr hm12_ne))) (by linarith)
    have hc3_q : quarticTaylorCoeff G zq 3 v₁ = 0 :=
      local_lemmaHy_cubic_eq_zero G hG_hom hno4rG hli_q (hG_van q hqr) hv1_ker hv2_ker hnq_val hQv1 hB12_q
    have hQ3_zero : fderiv ℝ hxx q (1, 0) + 3 * m₁ * fderiv ℝ hxx q (0, 1) +
        3 * m₁ ^ 2 * fderiv ℝ hxy q (0, 1) + m₁ ^ 3 * fderiv ℝ hyy q (0, 1) = 0 := by
      have h := ht1.2.2 (by simpa using hroot1)
      simp only [one_pow, one_mul, mul_one] at h
      change 6 * quarticTaylorCoeff G zq 3 v₁ + Gw * _ = 0 at h
      rw [hc3_q, mul_zero, zero_add] at h
      exact (mul_eq_zero.mp h).resolve_left hGw_q
    -- Differentiate `hxx + 2 m hxy + m² hyy = 0` at `q` in direction `(1, m₁)`!
    let ψ : ℝ × ℝ → ℝ := fun x => hxx x + 2 * mFun σ x * hxy x + (mFun σ x) ^ 2 * hyy x
    have hψ_ev : ψ =ᶠ[𝓝 q] 0 :=
      Filter.mem_of_superset (Metric.isOpen_ball.mem_nhds hq) fun x hx => hm_root σ hσ x hx
    have hψ_fd0 : fderiv ℝ ψ q = 0 := by rw [Filter.EventuallyEq.fderiv_eq hψ_ev]; simp
    have hfd_at (f : ℝ × ℝ → ℝ) (hf : ContDiffOn ℝ 1 f (Metric.ball 0 r₁)) :
        HasFDerivAt f (fderiv ℝ f q) q :=
      (hf.differentiableOn one_ne_zero q hq).differentiableAt (Metric.isOpen_ball.mem_nhds hq) |>.hasFDerivAt
    have hsub : Metric.ball (0 : ℝ × ℝ) r₁ ⊆ Metric.ball (0 : ℝ × ℝ) r := fun x hx => (hball₁ hx).1
    have hfd_xx := hfd_at hxx ((hhxx_cd.of_le (by simp)).mono hsub)
    have hfd_xy := hfd_at hxy ((hhxy_cd.of_le (by simp)).mono hsub)
    have hfd_yy := hfd_at hyy ((hhyy_cd.of_le (by simp)).mono hsub)
    have hfd_m := hfd_at (mFun σ) (hm_cd σ)
    have hψ_fd := (hfd_xx.add (((hfd_m.const_mul 2).mul hfd_xy))).add ((hfd_m.pow 2).mul hfd_yy)
    have hval := congrArg (fun L : ℝ × ℝ →L[ℝ] ℝ => L (1, m₁)) (hψ_fd.fderiv.symm.trans hψ_fd0)
    have hs1 : fderiv ℝ hxy q (1, 0) = fderiv ℝ hxx q (0, 1) := clairaut_symm hU_open hhx_cd hqr
    have hs2 : fderiv ℝ hyy q (1, 0) = fderiv ℝ hxy q (0, 1) := by
      have heq : (fun q' => fderiv ℝ hy q' (1, 0)) =ᶠ[𝓝 q] hxy :=
        Filter.mem_of_superset (hU_open.mem_nhds hqr) fun q' hq' => clairaut_symm hU_open hh_cd hq'
      change fderiv ℝ (fun q' => fderiv ℝ hy q' (0, 1)) q (1, 0) = fderiv ℝ hxy q (0, 1)
      rw [clairaut_symm hU_open hhy_cd hqr, Filter.EventuallyEq.fderiv_eq heq]
    have hlin_u (L : ℝ × ℝ →L[ℝ] ℝ) : L (1, m₁) = L (1, 0) + m₁ * L (0, 1) := by
      rw [show ((1 : ℝ), m₁) = ((1 : ℝ), (0 : ℝ)) + m₁ • ((0 : ℝ), (1 : ℝ)) by ext <;> simp,
        map_add, map_smul, smul_eq_mul]
    simp only [add_apply, smul_apply, zero_apply, smul_eq_mul] at hval
    rw [hlin_u (fderiv ℝ hxx q), hlin_u (fderiv ℝ hxy q), hlin_u (fderiv ℝ hyy q), hs1, hs2] at hval
    have hcoeff_ne : hxy q + m₁ * hyy q ≠ 0 := by
      have h1 : hxy q + m₁ * hyy q = σ * Real.sqrt (Δ_h q) := by
        dsimp [m₁, mFun]; field_simp [hyn]; ring
      rw [h1]
      exact mul_ne_zero (fun h0 => by rw [h0] at hσ; norm_num at hσ) (Real.sqrt_pos.mpr hΔp).ne'
    have hlin_comb : 2 * (hxy q + m₁ * hyy q) * fderiv ℝ (mFun σ) q (1, m₁) = 0 := by
      linear_combination hval - hQ3_zero
    exact (mul_eq_zero.mp hlin_comb).resolve_left (mul_ne_zero two_ne_zero hcoeff_ne)
  -- 4. Straight-line rulings along both `m₊ = mFun 1` and `m₋ = mFun (-1)`!
  have hruling (σ : ℝ) (hσ : σ ^ 2 = 1) {q : ℝ × ℝ} {a b : ℝ} (ha : a ≤ 0) (hb : 0 ≤ b)
      (hseg : ∀ t ∈ Icc a b, (q.1 + t, q.2 + t * mFun σ q) ∈ Metric.ball 0 r₁) :
      ∀ t ∈ Icc a b,
        h (q.1 + t, q.2 + t * mFun σ q) = h q + t * (hx q + mFun σ q * hy q) := by
    let m₀ := mFun σ q
    let φ : ℝ → ℝ × ℝ := fun t => (q.1 + t, q.2 + t * m₀)
    have hm_const : ∀ t ∈ Icc a b, mFun σ (φ t) = m₀ :=
      const_along_characteristic_of_burgers Metric.isOpen_ball (hm_cd σ) (hm_burg σ hσ) ha hb hseg
    have hφ_d (t : ℝ) : HasDerivAt φ (1, m₀) t := by
      have h2 : HasDerivAt (fun s : ℝ => q.2 + s * m₀) m₀ t := by
        simpa [one_mul] using ((hasDerivAt_id t).mul_const m₀).const_add q.2
      exact ((hasDerivAt_id t).const_add q.1).prodMk h2
    have hdir (f : ℝ × ℝ → ℝ) (hf : ContDiffOn ℝ (⊤ : ℕ∞) f (Metric.ball 0 r))
        (t : ℝ) (ht : t ∈ Icc a b) :
        HasDerivAt (fun s => f (φ s)) (fderiv ℝ f (φ t) (1, 0) + m₀ * fderiv ℝ f (φ t) (0, 1)) t := by
      have htr : φ t ∈ Metric.ball 0 r := (hball₁ (hseg t ht)).1
      have hfd := ((hf.differentiableOn (by simp) (φ t) htr).differentiableAt (hU_open.mem_nhds htr)).hasFDerivAt
      have h1 : HasDerivAt (fun s => f (φ s)) (fderiv ℝ f (φ t) (1, m₀)) t :=
        hfd.comp_hasDerivAt t (hφ_d t)
      rwa [show ((1 : ℝ), m₀) = ((1 : ℝ), (0 : ℝ)) + m₀ • ((0 : ℝ), (1 : ℝ)) by ext <;> simp,
        map_add, map_smul, smul_eq_mul] at h1
    -- `z'(t) = hx(φ t) + m₀ hy(φ t)` has `z''(t) = hxx + 2 m₀ hxy + m₀² hyy = 0`!
    let z₁ : ℝ → ℝ := fun t => hx (φ t) + m₀ * hy (φ t)
    have hz1_d (t : ℝ) (ht : t ∈ Icc a b) : HasDerivAt z₁ 0 t := by
      have htr : φ t ∈ Metric.ball 0 r := (hball₁ (hseg t ht)).1
      have h1 := (hdir hx hhx_cd t ht).add ((hdir hy hhy_cd t ht).const_mul m₀)
      have hsy : fderiv ℝ hy (φ t) (1, 0) = hxy (φ t) := clairaut_symm hU_open hh_cd htr
      have hrt : hxx (φ t) + 2 * m₀ * hxy (φ t) + m₀ ^ 2 * hyy (φ t) = 0 := by
        rw [← hm_const t ht]; exact hm_root σ hσ (φ t) (hseg t ht)
      convert h1 using 1; dsimp [hxx, hxy, hyy] at hrt ⊢; rw [hsy]; linarith
    have hconst_of_deriv0 {f : ℝ → ℝ} (hf : ∀ t ∈ Icc a b, HasDerivAt f 0 t) :
        ∀ t ∈ Icc a b, f t = f 0 := fun t ht => by
      have hmono : MonotoneOn f (Icc a b) := monotoneOn_of_deriv_nonneg (convex_Icc a b)
        (fun s hs => (hf s hs).continuousAt.continuousWithinAt)
        (fun s hs => (hf s (interior_subset hs)).differentiableAt.differentiableWithinAt)
        (fun s hs => by rw [(hf s (interior_subset hs)).deriv])
      have hanti : AntitoneOn f (Icc a b) := antitoneOn_of_deriv_nonpos (convex_Icc a b)
        (fun s hs => (hf s hs).continuousAt.continuousWithinAt)
        (fun s hs => (hf s (interior_subset hs)).differentiableAt.differentiableWithinAt)
        (fun s hs => by rw [(hf s (interior_subset hs)).deriv])
      rcases le_total 0 t with h0t | ht0
      · exact le_antisymm (hanti ⟨ha, hb⟩ ht h0t) (hmono ⟨ha, hb⟩ ht h0t)
      · exact le_antisymm (hmono ht ⟨ha, hb⟩ ht0) (hanti ht ⟨ha, hb⟩ ht0)
    have hz1_const : ∀ t ∈ Icc a b, z₁ t = hx q + m₀ * hy q := fun t ht => by
      simpa [z₁, φ] using hconst_of_deriv0 hz1_d t ht
    have hz_lin : ∀ t ∈ Icc a b, HasDerivAt (fun s => h (φ s) - s * (hx q + m₀ * hy q)) 0 t :=
      fun t ht => by
        have h1 : HasDerivAt (fun s => h (φ s) - s * (hx q + m₀ * hy q))
            ((fderiv ℝ h (φ t) (1, 0) + m₀ * fderiv ℝ h (φ t) (0, 1)) - 1 * (hx q + m₀ * hy q)) t :=
          (hdir h hh_cd t ht).sub ((hasDerivAt_id t).mul_const (hx q + m₀ * hy q))
        have h2 := hz1_const t ht
        convert h1 using 1; dsimp [z₁, hx, hy] at h2 ⊢; linarith
    intro t ht
    have h0 := hconst_of_deriv0 hz_lin t ht
    simp only [φ, add_zero, zero_mul, sub_zero] at h0
    linarith
  -- 5. Delegate 3-line quadric + Bézout contradiction to `lemmaDR_three_lines_quadric_contradiction`!
  have hm_at0_sq (σ : ℝ) (hσ : σ ^ 2 = 1) : (mFun σ (0, 0)) ^ 2 = 1 := by
    have hr0 := hm_root σ hσ 0 (Metric.mem_ball_self hr₁)
    rw [hhxy0, hhyy0_eq] at hr0
    have hmul : hxx 0 * (1 - (mFun σ 0) ^ 2) = 0 := by linarith
    change (mFun σ 0) ^ 2 = 1
    linarith [(mul_eq_zero.mp hmul).resolve_left hhxx0_ne]
  have hm_pm_ne0 : mFun 1 (0, 0) ≠ mFun (-1) (0, 0) := by
    change mFun 1 0 ≠ mFun (-1) 0
    dsimp [mFun]; intro heq
    have h1 := congrArg (· * hyy 0) heq
    simp only [div_mul_cancel₀ _ hhyy0_ne] at h1
    exact (Real.sqrt_pos.mpr hΔ0).ne' (by linarith)
  exact lemmaDR_three_lines_quadric_contradiction G hG_hom hG_irr hGw h hx hy (mFun 1) (mFun (-1))
    hr₁ (fun q hq => (hball₁ hq).1) hG_van
    ((hm_cd 1).continuousOn.continuousAt (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self hr₁)))
    ((hm_cd (-1)).continuousOn.continuousAt (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self hr₁)))
    (hm_at0_sq 1 (by norm_num)) (hm_at0_sq (-1) (by norm_num)) hm_pm_ne0
    (fun ha hb hseg => hruling 1 (by norm_num) ha hb hseg)
    (fun ha hb hseg => hruling (-1) (by norm_num) ha hb hseg)

/-! ### Section 3: Part 2 — Non-Conical Irreducible Developable Quartic ⇒ `discriminantQuartic` -/

/-! #### Section 3A: Directional Derivative & Cone Exclusion on a Smooth Graph Patch -/

private lemma pderiv_isHomogeneous_three {G : MvPolynomial (Fin 4) ℝ}
    (hG : G.IsHomogeneous 4) (i : Fin 4) : (MvPolynomial.pderiv i G).IsHomogeneous 3 := by
  intro d hd
  rw [MvPolynomial.coeff_pderiv] at hd
  have hne : G.coeff (d + Finsupp.single i 1) ≠ 0 := by
    intro h0; rw [h0, zero_mul] at hd; exact hd rfl
  have h4 := hG hne
  rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => rfl), Fin.sum_univ_four] at h4 ⊢
  fin_cases i <;> simp at h4 ⊢ <;> omega

private lemma cone_of_dirDeriv_eq_zero (G : MvPolynomial (Fin 4) ℝ) (v : Space)
    (hD : ∑ i : Fin 4, MvPolynomial.C (v i) * MvPolynomial.pderiv i G = 0) :
    ∀ (x : Space) (s : ℝ), MvPolynomial.eval (x + s • v) G = MvPolynomial.eval x G := by
  intro x s
  let f : ℝ → ℝ := fun t => MvPolynomial.eval (x + t • v) G
  have hfd (t : ℝ) : HasDerivAt f 0 t := by
    have hl : HasDerivAt (fun τ : ℝ => x + τ • v) v t := by
      simpa using ((hasDerivAt_id t).smul_const v).const_add x
    have hc : HasDerivAt ((fun y : Space => MvPolynomial.eval y G) ∘ fun τ : ℝ => x + τ • v)
        (fderiv ℝ (fun y : Space => MvPolynomial.eval y G) (x + t • v) v) t :=
      (((contDiff_eval_mvPoly G).differentiable (by simp) (x + t • v)).hasFDerivAt).comp_hasDerivAt t hl
    have hz : fderiv ℝ (fun y : Space => MvPolynomial.eval y G) (x + t • v) v = 0 := by
      rw [fderiv_eval_mvPoly_apply]
      have h0 := congrArg (MvPolynomial.eval (x + t • v)) hD
      simpa [map_sum, map_mul, MvPolynomial.eval_C] using h0
    rwa [hz] at hc
  have hconst : f s = f 0 :=
    is_const_of_deriv_eq_zero (fun t => (hfd t).differentiableAt) (fun t => (hfd t).deriv) s 0
  simpa [f] using hconst

private lemma notcone_linPullback {F : MvPolynomial (Fin 4) ℝ}
    (hnot : ∀ v : Space, v ≠ 0 →
      ∃ (x : Space) (s : ℝ), MvPolynomial.eval (x + s • v) F ≠ MvPolynomial.eval x F)
    {M : Matrix (Fin 4) (Fin 4) ℝ} (hM : M.det ≠ 0) :
    ∀ v : Space, v ≠ 0 →
      ∃ (x : Space) (s : ℝ),
        MvPolynomial.eval (x + s • v) (linPullback M F) ≠ MvPolynomial.eval x (linPullback M F) := by
  intro v hv
  have hMM : M * M⁻¹ = 1 := Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM)
  have hMv : M *ᵥ v ≠ 0 := fun h0 => hv (by
    have h1 := congrArg (M⁻¹ *ᵥ ·) h0
    rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hM),
      Matrix.one_mulVec, Matrix.mulVec_zero] at h1
    exact h1)
  obtain ⟨y, s, hy⟩ := hnot (M *ᵥ v) hMv
  refine ⟨M⁻¹ *ᵥ y, s, ?_⟩
  rw [eval_linPullback, eval_linPullback, Matrix.mulVec_add, Matrix.mulVec_smul,
    Matrix.mulVec_mulVec, hMM, Matrix.one_mulVec]
  exact hy

private lemma not_vanish_dirDeriv_on_graph_patch
    (G : MvPolynomial (Fin 4) ℝ) (hG_hom : G.IsHomogeneous 4) (hG_irr : Irreducible G)
    (hG_notcone : ∀ v : Space, v ≠ 0 →
      ∃ (x : Space) (s : ℝ), MvPolynomial.eval (x + s • v) G ≠ MvPolynomial.eval x G)
    (hGw0 : MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 3 G) ≠ 0)
    (h : ℝ × ℝ → ℝ) (p₀ : ℝ × ℝ) (r : ℝ) (hr : 0 < r)
    (hG_van : ∀ p ∈ Metric.ball p₀ r, MvPolynomial.eval ![1, p.1, p.2, h p] G = 0)
    (v : Space) (hv : v ≠ 0)
    (hD_van : ∀ p ∈ Metric.ball p₀ r,
      fderiv ℝ (fun x => MvPolynomial.eval x G) ![1, p.1, p.2, h p] v = 0) : False := by
  let Dv : MvPolynomial (Fin 4) ℝ := ∑ i : Fin 4, MvPolynomial.C (v i) * MvPolynomial.pderiv i G
  have hDv_hom : Dv.IsHomogeneous 3 :=
    MvPolynomial.IsHomogeneous.sum _ _ 3 fun i _ => by
      simpa only [zero_add] using (MvPolynomial.isHomogeneous_C (Fin 4) (v i)).mul
        (pderiv_isHomogeneous_three hG_hom i)
  have hDv_van : ∀ p ∈ Metric.ball p₀ r, MvPolynomial.eval ![1, p.1, p.2, h p] Dv = 0 := fun p hp => by
    have h1 := hD_van p hp
    rw [fderiv_eval_mvPoly_apply] at h1
    simpa [Dv, map_sum, map_mul, MvPolynomial.eval_C] using h1
  have hDv0 : Dv = 0 :=
    eq_zero_of_vanishes_on_graph_patch G Dv hG_hom hG_irr (by decide : 3 < 4) hDv_hom hGw0 h p₀ r hr hG_van hDv_van
  obtain ⟨x, s, hx⟩ := hG_notcone v hv
  exact hx (cone_of_dirDeriv_eq_zero G v hDv0 x s)

private lemma hasDerivAt_space_iff {f : ℝ → Space} {v : Space} {s : ℝ} :
    HasDerivAt f v s ↔ ∀ i : Fin 4, HasDerivAt (fun t => f t i) (v i) s := by
  rw [hasDerivAt_iff_hasFDerivAt]
  have hsmul : ContinuousLinearMap.toSpanSingleton ℝ v =
      ContinuousLinearMap.pi fun i : Fin 4 => ContinuousLinearMap.toSpanSingleton ℝ (v i) := by
    apply ContinuousLinearMap.ext; intro c; ext i; simp
  rw [hsmul, hasFDerivAt_pi]
  exact forall_congr' fun i => (hasDerivAt_iff_hasFDerivAt).symm

/-! #### Section 3C: Moving-Frame Differential Algebra -/

/-- The 4×4 matrix whose columns are `r(s), r'(s), r''(s), r'''(s)`. -/
private def frameMat (r : ℝ → Space) (s : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  (Matrix.of ![r s, deriv r s, deriv^[2] r s, deriv^[3] r s])ᵀ

private lemma frameMat_mulVec (r : ℝ → Space) (s : ℝ) (lam : Space) :
    frameMat r s *ᵥ lam =
      lam 0 • r s + lam 1 • deriv r s + lam 2 • deriv^[2] r s + lam 3 • deriv^[3] r s := by
  ext i
  simp only [frameMat, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.transpose_apply,
    Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

private lemma pderiv_linPullback_eval (V : Matrix (Fin 4) (Fin 4) ℝ)
    (G : MvPolynomial (Fin 4) ℝ) (lam : Space) (b : Fin 4) :
    MvPolynomial.eval lam (MvPolynomial.pderiv b (linPullback V G)) =
      ∑ a : Fin 4, MvPolynomial.eval (V *ᵥ lam) (MvPolynomial.pderiv a G) * V a b := by
  have h1 := eval_linPullback_fderiv V G lam (Pi.single b 1)
  rw [fderiv_eval_mvPoly_apply, fderiv_eval_mvPoly_apply] at h1
  have hlhs : ∑ i : Fin 4, (Pi.single b (1 : ℝ) : Space) i *
      MvPolynomial.eval lam (MvPolynomial.pderiv i (linPullback V G)) =
      MvPolynomial.eval lam (MvPolynomial.pderiv b (linPullback V G)) := by
    rw [Finset.sum_eq_single b]
    · simp
    · intro i _ hib; simp [Pi.single_eq_of_ne hib]
    · intro hm; exact absurd (Finset.mem_univ b) hm
  have hVb (a : Fin 4) : (V *ᵥ Pi.single b (1 : ℝ)) a = V a b := by
    simp only [Matrix.mulVec, dotProduct]
    rw [Finset.sum_eq_single b]
    · simp
    · intro j _ hjb; simp [Pi.single_eq_of_ne hjb]
    · intro hm; exact absurd (Finset.mem_univ b) hm
  rw [hlhs] at h1
  rw [h1]
  refine Finset.sum_congr rfl fun a _ => by rw [hVb a, mul_comm]

/-- Coefficient of `λ₀^i λ₁^j λ₂^k λ₃^l` in `P(s; λ) = G(frameMat r s *ᵥ λ)`. -/
private def c4 (G : MvPolynomial (Fin 4) ℝ) (r : ℝ → Space) (s : ℝ) (i j k l : ℕ) : ℝ :=
  (linPullback (frameMat r s) G).coeff (mon4 i j k l)

/-- Explicit 35-element finset of degree-4 exponent tuples in `Fin 4 →₀ ℕ`. -/
private def mon4Finset : Finset (Fin 4 →₀ ℕ) :=
  (Finset.range 5).biUnion fun i => (Finset.range (5 - i)).biUnion fun j =>
    (Finset.range (5 - i - j)).image fun k => mon4 i j k (4 - i - j - k)

private lemma support_subset_mon4Finset {P : MvPolynomial (Fin 4) ℝ} (hP : P.IsHomogeneous 4) :
    P.support ⊆ mon4Finset := by
  intro d hd
  have hsum : d 0 + d 1 + d 2 + d 3 = 4 := by
    have := hP (MvPolynomial.mem_support_iff.mp hd)
    simpa [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_four] using this
  refine Finset.mem_biUnion.mpr ⟨d 0, Finset.mem_range.mpr (by omega),
    Finset.mem_biUnion.mpr ⟨d 1, Finset.mem_range.mpr (by omega),
    Finset.mem_image.mpr ⟨d 2, Finset.mem_range.mpr (by omega), ?_⟩⟩⟩
  have hm := mon4_apply (d 0) (d 1) (d 2) (4 - d 0 - d 1 - d 2)
  ext i; fin_cases i
  · exact hm.1
  · exact hm.2.1
  · exact hm.2.2.1
  · change mon4 (d 0) (d 1) (d 2) (4 - d 0 - d 1 - d 2) 3 = d 3; rw [hm.2.2.2]; omega

private lemma coeff_X_mul_eq_zero_of_zero (P : MvPolynomial (Fin 4) ℝ) (b : Fin 4)
    (d : Fin 4 →₀ ℕ) (hd0 : d b = 0) : (MvPolynomial.X b * P).coeff d = 0 := by
  rw [MvPolynomial.coeff_mul]
  refine Finset.sum_eq_zero fun x hx => ?_
  by_cases h1 : x.1 = Finsupp.single b 1
  · exfalso
    have h2 := congrFun (congrArg DFunLike.coe (Finset.mem_antidiagonal.mp hx)) b
    rw [h1] at h2; simp [hd0] at h2
  · simp [MvPolynomial.coeff_X, Ne.symm h1]

private lemma linPullback_coeff_contDiffOn {I : Set ℝ} {V : ℝ → Matrix (Fin 4) (Fin 4) ℝ}
    (hV : ∀ a b : Fin 4, ContDiffOn ℝ (⊤ : ℕ∞) (fun s => V s a b) I)
    (G : MvPolynomial (Fin 4) ℝ) :
    ∀ d : Fin 4 →₀ ℕ, ContDiffOn ℝ (⊤ : ℕ∞) (fun s => (linPullback (V s) G).coeff d) I := by
  induction G using MvPolynomial.induction_on with
  | C a =>
    intro d
    have hfn : (fun s => (linPullback (V s) (MvPolynomial.C a)).coeff d) =
        fun _ => (MvPolynomial.C a : MvPolynomial (Fin 4) ℝ).coeff d := by
      funext s; simp [linPullback]
    rw [hfn]; exact contDiffOn_const
  | add p q hp hq =>
    intro d
    have hfn : (fun s => (linPullback (V s) (p + q)).coeff d) =
        fun s => (linPullback (V s) p).coeff d + (linPullback (V s) q).coeff d := by
      funext s; simp [map_add]
    rw [hfn]; exact (hp d).add (hq d)
  | mul_X p a hp =>
    intro d
    have hstep (s : ℝ) : (linPullback (V s) (p * MvPolynomial.X a)).coeff d =
        ∑ b : Fin 4, V s a b * (if 1 ≤ d b then (linPullback (V s) p).coeff (d - Finsupp.single b 1) else 0) := by
      have hmul : linPullback (V s) (p * MvPolynomial.X a) =
          ∑ b : Fin 4, MvPolynomial.C (V s a b) * (MvPolynomial.X b * linPullback (V s) p) := by
        simp only [linPullback, map_mul, MvPolynomial.aeval_X, Finset.mul_sum]
        refine Finset.sum_congr rfl fun b _ => by ring
      rw [hmul, MvPolynomial.coeff_sum]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [MvPolynomial.coeff_C_mul]
      congr 1
      by_cases h1 : 1 ≤ d b
      · simp only [h1, ↓reduceIte]
        have hd_eq : d = Finsupp.single b 1 + (d - Finsupp.single b 1) := by
          ext i; simp only [Finsupp.add_apply, Finsupp.tsub_apply, Finsupp.single_apply]
          by_cases hib : b = i
          · subst hib; simp; omega
          · simp [hib]
        conv_lhs => rw [hd_eq]
        rw [MvPolynomial.coeff_X_mul]
      · simp only [h1, ↓reduceIte]
        exact coeff_X_mul_eq_zero_of_zero _ b d (by omega)
    simp_rw [hstep]
    refine ContDiffOn.sum fun b _ => (hV a b).mul ?_
    split_ifs
    · exact hp (d - Finsupp.single b 1)
    · exact contDiffOn_const

/-- Moving-frame differential operator `𝒟 = X₀ ∂₁ + X₁ ∂₂ + X₂ ∂₃ + X₃ (α₁ ∂₁ + α₂ ∂₂ + α₃ ∂₃)`. -/
private def diffOp (α₁ α₂ α₃ : ℝ) (P : MvPolynomial (Fin 4) ℝ) : MvPolynomial (Fin 4) ℝ :=
  MvPolynomial.X 0 * MvPolynomial.pderiv 1 P +
  MvPolynomial.X 1 * MvPolynomial.pderiv 2 P +
  MvPolynomial.X 2 * MvPolynomial.pderiv 3 P +
  MvPolynomial.X 3 * (MvPolynomial.C α₁ * MvPolynomial.pderiv 1 P +
    MvPolynomial.C α₂ * MvPolynomial.pderiv 2 P +
    MvPolynomial.C α₃ * MvPolynomial.pderiv 3 P)

/-- Explicit coefficient formula for `diffOp α₁ α₂ α₃ P` at `mon4 i j k l`. -/
private def D_coeff (c : ℕ → ℕ → ℕ → ℕ → ℝ) (α₁ α₂ α₃ : ℝ) (i j k l : ℕ) : ℝ :=
  (if 1 ≤ i then (j + 1 : ℝ) * c (i - 1) (j + 1) k l else 0) +
  (if 1 ≤ j then (k + 1 : ℝ) * c i (j - 1) (k + 1) l else 0) +
  (if 1 ≤ k then (l + 1 : ℝ) * c i j (k - 1) (l + 1) else 0) +
  (if 1 ≤ l then
    α₁ * (j + 1 : ℝ) * c i (j + 1) k (l - 1) +
    α₂ * (k + 1 : ℝ) * c i j (k + 1) (l - 1) +
    α₃ * (l : ℝ) * c i j k l
  else 0)

private lemma coeff_X_mul_pderiv_mon4 (P : MvPolynomial (Fin 4) ℝ) (a b : Fin 4) (i j k l : ℕ) :
    (MvPolynomial.X a * MvPolynomial.pderiv b P).coeff (mon4 i j k l) =
      if 1 ≤ mon4 i j k l a then
        (((mon4 i j k l - Finsupp.single a 1 : Fin 4 →₀ ℕ) b : ℕ) + 1 : ℝ) *
          P.coeff ((mon4 i j k l - Finsupp.single a 1) + Finsupp.single b 1)
      else 0 := by
  by_cases h1 : 1 ≤ mon4 i j k l a
  · simp only [h1, ↓reduceIte]
    have hd_eq : mon4 i j k l = Finsupp.single a 1 + (mon4 i j k l - Finsupp.single a 1) := by
      ext m; simp only [Finsupp.add_apply, Finsupp.tsub_apply, Finsupp.single_apply]
      by_cases ham : a = m
      · subst ham; simp; omega
      · simp [ham]
    conv_lhs => rw [hd_eq]
    rw [MvPolynomial.coeff_X_mul, MvPolynomial.coeff_pderiv, mul_comm]
  · rw [ite_eq_right_iff.mpr fun h => absurd h h1]
    exact coeff_X_mul_eq_zero_of_zero _ a (mon4 i j k l) (by omega)

private lemma diffOp_coeff_mon4 (P : MvPolynomial (Fin 4) ℝ) (α₁ α₂ α₃ : ℝ) (i j k l : ℕ) :
    (diffOp α₁ α₂ α₃ P).coeff (mon4 i j k l) =
      D_coeff (fun a b c d => P.coeff (mon4 a b c d)) α₁ α₂ α₃ i j k l := by
  have hm := mon4_apply i j k l
  have h1 : (MvPolynomial.X 0 * MvPolynomial.pderiv 1 P).coeff (mon4 i j k l) =
      if 1 ≤ i then (j + 1 : ℝ) * P.coeff (mon4 (i - 1) (j + 1) k l) else 0 := by
    rw [coeff_X_mul_pderiv_mon4, hm.1]
    split_ifs with hi
    · have hsub : (mon4 i j k l - Finsupp.single 0 1) + Finsupp.single 1 1 = mon4 (i - 1) (j + 1) k l := by
        have hm' := mon4_apply (i - 1) (j + 1) k l
        ext m; simp only [Finsupp.add_apply, Finsupp.tsub_apply, Finsupp.single_apply]
        fin_cases m <;> simp [hm.1, hm.2.1, hm.2.2.1, hm.2.2.2, hm'.1, hm'.2.1, hm'.2.2.1, hm'.2.2.2]
      rw [hsub]; simp [hm.2.1]
    · rfl
  have h2 : (MvPolynomial.X 1 * MvPolynomial.pderiv 2 P).coeff (mon4 i j k l) =
      if 1 ≤ j then (k + 1 : ℝ) * P.coeff (mon4 i (j - 1) (k + 1) l) else 0 := by
    rw [coeff_X_mul_pderiv_mon4, hm.2.1]
    split_ifs with hj
    · have hsub : (mon4 i j k l - Finsupp.single 1 1) + Finsupp.single 2 1 = mon4 i (j - 1) (k + 1) l := by
        have hm' := mon4_apply i (j - 1) (k + 1) l
        ext m; simp only [Finsupp.add_apply, Finsupp.tsub_apply, Finsupp.single_apply]
        fin_cases m <;> simp [hm.1, hm.2.1, hm.2.2.1, hm.2.2.2, hm'.1, hm'.2.1, hm'.2.2.1, hm'.2.2.2]
      rw [hsub]; simp [hm.2.2.1]
    · rfl
  have h3 : (MvPolynomial.X 2 * MvPolynomial.pderiv 3 P).coeff (mon4 i j k l) =
      if 1 ≤ k then (l + 1 : ℝ) * P.coeff (mon4 i j (k - 1) (l + 1)) else 0 := by
    rw [coeff_X_mul_pderiv_mon4, hm.2.2.1]
    split_ifs with hk
    · have hsub : (mon4 i j k l - Finsupp.single 2 1) + Finsupp.single 3 1 = mon4 i j (k - 1) (l + 1) := by
        have hm' := mon4_apply i j (k - 1) (l + 1)
        ext m; simp only [Finsupp.add_apply, Finsupp.tsub_apply, Finsupp.single_apply]
        fin_cases m <;> simp [hm.1, hm.2.1, hm.2.2.1, hm.2.2.2, hm'.1, hm'.2.1, hm'.2.2.1, hm'.2.2.2]
      rw [hsub]; simp [hm.2.2.2]
    · rfl
  have h4a : (MvPolynomial.X 3 * MvPolynomial.pderiv 1 P).coeff (mon4 i j k l) =
      if 1 ≤ l then (j + 1 : ℝ) * P.coeff (mon4 i (j + 1) k (l - 1)) else 0 := by
    rw [coeff_X_mul_pderiv_mon4, hm.2.2.2]
    split_ifs with hl
    · have hsub : (mon4 i j k l - Finsupp.single 3 1) + Finsupp.single 1 1 = mon4 i (j + 1) k (l - 1) := by
        have hm' := mon4_apply i (j + 1) k (l - 1)
        ext m; simp only [Finsupp.add_apply, Finsupp.tsub_apply, Finsupp.single_apply]
        fin_cases m <;> simp [hm.1, hm.2.1, hm.2.2.1, hm.2.2.2, hm'.1, hm'.2.1, hm'.2.2.1, hm'.2.2.2]
      rw [hsub]; simp [hm.2.1]
    · rfl
  have h4b : (MvPolynomial.X 3 * MvPolynomial.pderiv 2 P).coeff (mon4 i j k l) =
      if 1 ≤ l then (k + 1 : ℝ) * P.coeff (mon4 i j (k + 1) (l - 1)) else 0 := by
    rw [coeff_X_mul_pderiv_mon4, hm.2.2.2]
    split_ifs with hl
    · have hsub : (mon4 i j k l - Finsupp.single 3 1) + Finsupp.single 2 1 = mon4 i j (k + 1) (l - 1) := by
        have hm' := mon4_apply i j (k + 1) (l - 1)
        ext m; simp only [Finsupp.add_apply, Finsupp.tsub_apply, Finsupp.single_apply]
        fin_cases m <;> simp [hm.1, hm.2.1, hm.2.2.1, hm.2.2.2, hm'.1, hm'.2.1, hm'.2.2.1, hm'.2.2.2]
      rw [hsub]; simp [hm.2.2.1]
    · rfl
  have h4c : (MvPolynomial.X 3 * MvPolynomial.pderiv 3 P).coeff (mon4 i j k l) =
      if 1 ≤ l then (l : ℝ) * P.coeff (mon4 i j k l) else 0 := by
    rw [coeff_X_mul_pderiv_mon4, hm.2.2.2]
    split_ifs with hl
    · have hsub : (mon4 i j k l - Finsupp.single 3 1) + Finsupp.single 3 1 = mon4 i j k l := by
        ext m; simp only [Finsupp.add_apply, Finsupp.tsub_apply, Finsupp.single_apply]
        fin_cases m <;> simp [hm.1, hm.2.1, hm.2.2.1, hm.2.2.2]
        omega
      rw [hsub]; simp only [Finsupp.tsub_apply, Finsupp.single_eq_same, hm.2.2.2]
      congr 1; exact_mod_cast (by omega : l - 1 + 1 = l)
    · rfl
  have hexp : diffOp α₁ α₂ α₃ P =
      MvPolynomial.X 0 * MvPolynomial.pderiv 1 P +
      MvPolynomial.X 1 * MvPolynomial.pderiv 2 P +
      MvPolynomial.X 2 * MvPolynomial.pderiv 3 P +
      MvPolynomial.C α₁ * (MvPolynomial.X 3 * MvPolynomial.pderiv 1 P) +
      MvPolynomial.C α₂ * (MvPolynomial.X 3 * MvPolynomial.pderiv 2 P) +
      MvPolynomial.C α₃ * (MvPolynomial.X 3 * MvPolynomial.pderiv 3 P) := by
    dsimp [diffOp]; ring
  rw [hexp]
  simp only [AddMonoidAlgebra.coeff_add, Finsupp.add_apply, MvPolynomial.coeff_C_mul, h1, h2, h3, h4a, h4b, h4c, D_coeff]
  split_ifs <;> ring

/-- **Moving-frame differentiation law:**
Along a `C^∞` curve `r : ℝ → Space` on an open set `I` satisfying
`r''''(s) = α₁ r'(s) + α₂ r''(s) + α₃ r'''(s)` at `s ∈ I`, every coefficient `c4 G r · i j k l`
has derivative equal to `D_coeff (c4 G r s) α₁ α₂ α₃ i j k l`. -/
private lemma moving_frame_hasDerivAt_c4
    (G : MvPolynomial (Fin 4) ℝ) (hG_hom : G.IsHomogeneous 4)
    {I : Set ℝ} (hI : IsOpen I) {r : ℝ → Space} (hr : ContDiffOn ℝ (⊤ : ℕ∞) r I)
    {s : ℝ} (hs : s ∈ I) {α₁ α₂ α₃ : ℝ}
    (hr4 : deriv^[4] r s = α₁ • deriv r s + α₂ • deriv^[2] r s + α₃ • deriv^[3] r s)
    (i j k l : ℕ) :
    HasDerivAt (fun t => c4 G r t i j k l)
      (D_coeff (fun a b c d => c4 G r s a b c d) α₁ α₂ α₃ i j k l) s := by
  have hr_iter (n : ℕ) : ContDiffOn ℝ (⊤ : ℕ∞) (deriv^[n] r) I := by
    induction n with
    | zero => exact hr
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      exact (contDiffOn_infty_iff_deriv_of_isOpen hI).mp ih |>.2
  have hV_cd (a b : Fin 4) : ContDiffOn ℝ (⊤ : ℕ∞) (fun t => frameMat r t a b) I := by
    have hproj : ContDiff ℝ (⊤ : ℕ∞) (fun v : Space => v a) :=
      (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) a).contDiff
    fin_cases b
    · exact hproj.comp_contDiffOn (hr_iter 0)
    · exact hproj.comp_contDiffOn (hr_iter 1)
    · exact hproj.comp_contDiffOn (hr_iter 2)
    · exact hproj.comp_contDiffOn (hr_iter 3)
  have hc_cd (d : Fin 4 →₀ ℕ) : ContDiffOn ℝ (⊤ : ℕ∞) (fun t => (linPullback (frameMat r t) G).coeff d) I :=
    linPullback_coeff_contDiffOn hV_cd G d
  have hc_d (d : Fin 4 →₀ ℕ) : HasDerivAt (fun t => (linPullback (frameMat r t) G).coeff d)
      (deriv (fun t => (linPullback (frameMat r t) G).coeff d) s) s :=
    ((hc_cd d).differentiableOn (by simp) s hs).differentiableAt (hI.mem_nhds hs) |>.hasDerivAt
  -- Compare derivatives of `t ↦ eval lam (linPullback (frameMat r t) G)` at `s` for every `lam`!
  have hpoly_eq :
      ∑ d ∈ mon4Finset, MvPolynomial.monomial d (deriv (fun t => (linPullback (frameMat r t) G).coeff d) s) =
      diffOp α₁ α₂ α₃ (linPullback (frameMat r s) G) := by
    apply sub_eq_zero.mp
    refine mvPoly_eq_zero_of_box' _ 0 1 one_pos fun lam _ => ?_
    rw [map_sub, sub_eq_zero]
    -- Derivative 1: term-by-term from `mon4Finset`
    have heval_sum (t : ℝ) : MvPolynomial.eval lam (linPullback (frameMat r t) G) =
        ∑ d ∈ mon4Finset, (linPullback (frameMat r t) G).coeff d * ∏ m : Fin 4, lam m ^ d m := by
      rw [MvPolynomial.eval_eq']
      exact Finset.sum_subset (support_subset_mon4Finset (linPullback_isHomogeneous _ hG_hom))
        fun d _ hd => by simp [MvPolynomial.notMem_support_iff.mp hd]
    have hd1 : HasDerivAt (fun t => MvPolynomial.eval lam (linPullback (frameMat r t) G))
        (MvPolynomial.eval lam (∑ d ∈ mon4Finset,
          MvPolynomial.monomial d (deriv (fun t => (linPullback (frameMat r t) G).coeff d) s))) s := by
      simp_rw [heval_sum, map_sum, MvPolynomial.eval_monomial]
      have h := HasDerivAt.fun_sum fun d (_ : d ∈ mon4Finset) =>
        (hc_d d).mul_const (∏ m : Fin 4, lam m ^ d m)
      simpa using h
    -- Derivative 2: chain rule through `frameMat r t *ᵥ lam`
    have hd_iter (n : ℕ) : HasDerivAt (deriv^[n] r) (deriv^[n + 1] r s) s := by
      have hd := ((hr_iter n).differentiableOn (by simp) s hs).differentiableAt (hI.mem_nhds hs) |>.hasDerivAt
      rwa [← Function.iterate_succ_apply' deriv n r] at hd
    have hcurve_d : HasDerivAt (fun t => frameMat r t *ᵥ lam)
        (lam 0 • deriv r s + lam 1 • deriv^[2] r s + lam 2 • deriv^[3] r s +
          lam 3 • (α₁ • deriv r s + α₂ • deriv^[2] r s + α₃ • deriv^[3] r s)) s := by
      simp_rw [frameMat_mulVec]
      have h0 := (hd_iter 0).const_smul (lam 0)
      have h1 := (hd_iter 1).const_smul (lam 1)
      have h2 := (hd_iter 2).const_smul (lam 2)
      have h3 := (hd_iter 3).const_smul (lam 3)
      rw [hr4] at h3
      exact ((h0.add h1).add h2).add h3
    have hd2 : HasDerivAt (fun t => MvPolynomial.eval lam (linPullback (frameMat r t) G))
        (MvPolynomial.eval lam (diffOp α₁ α₂ α₃ (linPullback (frameMat r s) G))) s := by
      have hfn : (fun t => MvPolynomial.eval lam (linPullback (frameMat r t) G)) =
          (fun y : Space => MvPolynomial.eval y G) ∘ fun t => frameMat r t *ᵥ lam :=
        funext fun t => eval_linPullback _ G lam
      rw [hfn]
      have hcomp := (((contDiff_eval_mvPoly G).differentiable (by simp) (frameMat r s *ᵥ lam)).hasFDerivAt).comp_hasDerivAt s hcurve_d
      have hV1 (a : Fin 4) : frameMat r s a 1 = deriv r s a := by simp [frameMat]
      have hV2 (a : Fin 4) : frameMat r s a 2 = deriv^[2] r s a := by simp [frameMat]
      have hV3 (a : Fin 4) : frameMat r s a 3 = deriv^[3] r s a := by simp [frameMat]
      convert hcomp using 1
      rw [fderiv_eval_mvPoly_apply]
      dsimp [diffOp]
      simp only [map_add, map_mul, MvPolynomial.eval_X, MvPolynomial.eval_C, pderiv_linPullback_eval]
      simp only [Fin.sum_univ_four, hV1, hV2, hV3, Function.iterate_succ_apply',
        Function.iterate_zero_apply]
      ring
    exact hd1.unique hd2
  -- Extract coefficient at `mon4 i j k l`
  by_cases hsum4 : i + j + k + l = 4
  · have hmem : mon4 i j k l ∈ mon4Finset := by
      refine Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr (by omega),
        Finset.mem_biUnion.mpr ⟨j, Finset.mem_range.mpr (by omega),
        Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (by omega), ?_⟩⟩⟩
      congr 1; omega
    have hcoeff := congrArg (fun P : MvPolynomial (Fin 4) ℝ => P.coeff (mon4 i j k l)) hpoly_eq
    rw [MvPolynomial.coeff_sum, Finset.sum_eq_single (mon4 i j k l)] at hcoeff
    · rw [MvPolynomial.coeff_monomial, diffOp_coeff_mon4] at hcoeff
      simp only [↓reduceIte] at hcoeff
      have h1 := hc_d (mon4 i j k l)
      change HasDerivAt (fun t => c4 G r t i j k l) _ s at h1
      rwa [hcoeff] at h1
    · intro d _ hne; rw [MvPolynomial.coeff_monomial, ite_eq_right_iff.mpr fun h => absurd h hne]
    · intro hm; exact absurd hmem hm
  · -- Degree ≠ 4: both `c4` and `D_coeff` are identically 0!
    have hc_zero (t : ℝ) (a b c d : ℕ) (hne : a + b + c + d ≠ 4) : c4 G r t a b c d = 0 := by
      by_contra h0
      have hdeg := (linPullback_isHomogeneous (frameMat r t) hG_hom) h0
      have hm := mon4_apply a b c d
      rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => rfl), Fin.sum_univ_four,
        hm.1, hm.2.1, hm.2.2.1, hm.2.2.2] at hdeg
      simp at hdeg; exact hne hdeg
    have hfn : (fun t => c4 G r t i j k l) = fun _ => 0 := funext fun t => hc_zero t i j k l hsum4
    have hD0 : D_coeff (fun a b c d => c4 G r s a b c d) α₁ α₂ α₃ i j k l = 0 := by
      dsimp [D_coeff]
      have t1 : (if 1 ≤ i then (j + 1 : ℝ) * c4 G r s (i - 1) (j + 1) k l else 0) = 0 := by
        split_ifs with h
        · rw [hc_zero s _ _ _ _ (by omega), mul_zero]
        · rfl
      have t2 : (if 1 ≤ j then (k + 1 : ℝ) * c4 G r s i (j - 1) (k + 1) l else 0) = 0 := by
        split_ifs with h
        · rw [hc_zero s _ _ _ _ (by omega), mul_zero]
        · rfl
      have t3 : (if 1 ≤ k then (l + 1 : ℝ) * c4 G r s i j (k - 1) (l + 1) else 0) = 0 := by
        split_ifs with h
        · rw [hc_zero s _ _ _ _ (by omega), mul_zero]
        · rfl
      have t4 : (if 1 ≤ l then α₁ * (j + 1 : ℝ) * c4 G r s i (j + 1) k (l - 1) +
          α₂ * (k + 1 : ℝ) * c4 G r s i j (k + 1) (l - 1) + α₃ * (l : ℝ) * c4 G r s i j k l else 0) = 0 := by
        split_ifs with h
        · rw [hc_zero s _ _ _ _ (by omega), hc_zero s _ _ _ _ (by omega), hc_zero s _ _ _ _ hsum4]; ring
        · rfl
      rw [t1, t2, t3, t4]; ring
    rw [hfn, hD0]; exact hasDerivAt_const s 0

/-! #### Section 3D: Weight 0..12 Solution, Constant-`C` Reparametrization, and `discriminantQuartic` -/

private lemma moving_frame_vanish_line_coeffs
    (G : MvPolynomial (Fin 4) ℝ) (hG_hom : G.IsHomogeneous 4)
    {r : ℝ → Space} {s : ℝ}
    (hG_line : ∀ t : ℝ, MvPolynomial.eval (r s + t • deriv r s) G = 0)
    (hdG_line : ∀ t : ℝ, fderiv ℝ (fun x => MvPolynomial.eval x G) (r s + t • deriv r s) (deriv^[2] r s) = 0) :
    (c4 G r s 4 0 0 0 = 0 ∧ c4 G r s 3 1 0 0 = 0 ∧ c4 G r s 2 2 0 0 = 0 ∧
     c4 G r s 1 3 0 0 = 0 ∧ c4 G r s 0 4 0 0 = 0) ∧
    (c4 G r s 3 0 1 0 = 0 ∧ c4 G r s 2 1 1 0 = 0 ∧ c4 G r s 1 2 1 0 = 0 ∧ c4 G r s 0 3 1 0 = 0) := by
  let P := linPullback (frameMat r s) G
  have hP_hom : P.IsHomogeneous 4 := linPullback_isHomogeneous _ hG_hom
  have h1 (t : ℝ) : MvPolynomial.eval ![1, t, 0, 0] P = 0 := by
    rw [eval_linPullback, frameMat_mulVec]; simpa using hG_line t
  have hpoly1 :
      Polynomial.C (c4 G r s 4 0 0 0) + Polynomial.C (c4 G r s 3 1 0 0) * Polynomial.X +
      Polynomial.C (c4 G r s 2 2 0 0) * Polynomial.X ^ 2 + Polynomial.C (c4 G r s 1 3 0 0) * Polynomial.X ^ 3 +
      Polynomial.C (c4 G r s 0 4 0 0) * Polynomial.X ^ 4 = 0 := by
    apply Polynomial.funext; intro t
    have he := eval_hom4_expand_y P hP_hom t 0 0
    rw [h1 t] at he
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
      pow_zero, mul_one, pow_one, zero_pow (by decide : 2 ≠ 0), zero_pow (by decide : 3 ≠ 0),
      zero_pow (by decide : 4 ≠ 0), mul_zero, add_zero] at he
    simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X,
      Polynomial.eval_pow, Polynomial.eval_zero, c4]
    linarith
  have hc_of_p1 (k : ℕ) := congrArg (fun p : Polynomial ℝ => p.coeff k) hpoly1
  have hpart1 : c4 G r s 4 0 0 0 = 0 ∧ c4 G r s 3 1 0 0 = 0 ∧ c4 G r s 2 2 0 0 = 0 ∧
      c4 G r s 1 3 0 0 = 0 ∧ c4 G r s 0 4 0 0 = 0 := by
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · have h := hc_of_p1 0; simp [Polynomial.coeff_X_pow] at h; exact h
    · have h := hc_of_p1 1; simp [Polynomial.coeff_X_pow] at h; exact h
    · have h := hc_of_p1 2; simp [Polynomial.coeff_X_pow] at h; exact h
    · have h := hc_of_p1 3; simp [Polynomial.coeff_X_pow] at h; exact h
    · have h := hc_of_p1 4; simp [Polynomial.coeff_X_pow] at h; exact h
  have h2 (t : ℝ) : MvPolynomial.eval ![1, t, 0, 0] (MvPolynomial.pderiv 2 P) = 0 := by
    rw [pderiv_linPullback_eval]
    have hmv : frameMat r s *ᵥ ![1, t, 0, 0] = r s + t • deriv r s := by
      rw [frameMat_mulVec]; simp
    rw [hmv]
    have hfd := hdG_line t
    rw [fderiv_eval_mvPoly_apply] at hfd
    convert hfd using 1
    refine Finset.sum_congr rfl fun a _ => ?_
    simp [frameMat, mul_comm]
  have hpoly2 :
      Polynomial.C (c4 G r s 3 0 1 0) + Polynomial.C (c4 G r s 2 1 1 0) * Polynomial.X +
      Polynomial.C (c4 G r s 1 2 1 0) * Polynomial.X ^ 2 + Polynomial.C (c4 G r s 0 3 1 0) * Polynomial.X ^ 3 = 0 := by
    apply Polynomial.funext; intro t
    have hd_ev : HasDerivAt (fun u : ℝ => MvPolynomial.eval ![1, t, u, 0] P)
        (MvPolynomial.eval ![1, t, 0, 0] (MvPolynomial.pderiv 2 P)) 0 := by
      have hl : HasDerivAt (fun u : ℝ => (![1, t, u, 0] : Space)) ![0, 0, 1, 0] 0 := by
        have hfn : (fun u : ℝ => (![1, t, u, 0] : Space)) = fun u => (![1, t, 0, 0] : Space) + u • ![0, 0, 1, 0] :=
          funext fun u => by ext i; fin_cases i <;> simp
        rw [hfn]
        simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (![0, 0, 1, 0] : Space)).const_add ![1, t, 0, 0]
      have hc : HasDerivAt ((fun y : Space => MvPolynomial.eval y P) ∘ fun u : ℝ => (![1, t, u, 0] : Space))
          ((∑ i : Fin 4, MvPolynomial.eval ![1, t, 0, 0] (MvPolynomial.pderiv i P) •
            ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i) ![0, 0, 1, 0]) 0 :=
        (hasFDerivAt_eval_mvPoly_pderiv P ![1, t, 0, 0]).comp_hasDerivAt 0 hl
      convert hc using 1
      · funext u; rfl
      · simp [Fin.sum_univ_four]
    have hd_ev2 : HasDerivAt (fun u : ℝ => MvPolynomial.eval ![1, t, u, 0] P)
        (c4 G r s 3 0 1 0 + c4 G r s 2 1 1 0 * t + c4 G r s 1 2 1 0 * t ^ 2 + c4 G r s 0 3 1 0 * t ^ 3) 0 := by
      let A₀ : ℝ := c4 G r s 4 0 0 0 + c4 G r s 3 1 0 0 * t + c4 G r s 2 2 0 0 * t ^ 2 +
        c4 G r s 1 3 0 0 * t ^ 3 + c4 G r s 0 4 0 0 * t ^ 4
      let A₁ : ℝ := c4 G r s 3 0 1 0 + c4 G r s 2 1 1 0 * t + c4 G r s 1 2 1 0 * t ^ 2 +
        c4 G r s 0 3 1 0 * t ^ 3
      let A₂ : ℝ := c4 G r s 2 0 2 0 + c4 G r s 1 1 2 0 * t + c4 G r s 0 2 2 0 * t ^ 2
      let A₃ : ℝ := c4 G r s 1 0 3 0 + c4 G r s 0 1 3 0 * t
      let A₄ : ℝ := c4 G r s 0 0 4 0
      have hfn : (fun u : ℝ => MvPolynomial.eval ![1, t, u, 0] P) = fun u =>
          A₀ + A₁ * u + A₂ * u ^ 2 + A₃ * u ^ 3 + A₄ * u ^ 4 := funext fun u => by
        rw [eval_hom4_expand_y P hP_hom t u 0]
        simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
          pow_zero, mul_one, pow_one, zero_pow (by decide : 2 ≠ 0), zero_pow (by decide : 3 ≠ 0),
          zero_pow (by decide : 4 ≠ 0), mul_zero, add_zero, A₀, A₁, A₂, A₃, A₄, c4, P]
        ring
      rw [hfn]
      have h := (((((hasDerivAt_const (0 : ℝ) A₀).add
        ((hasDerivAt_id (0 : ℝ)).const_mul A₁)).add
        (((hasDerivAt_id (0 : ℝ)).pow 2).const_mul A₂)).add
        (((hasDerivAt_id (0 : ℝ)).pow 3).const_mul A₃)).add
        (((hasDerivAt_id (0 : ℝ)).pow 4).const_mul A₄))
      convert h using 1
      · funext u; simp only [Pi.pow_apply, Pi.add_apply, id_eq]
      · dsimp [A₁]; norm_num
    have hval := hd_ev2.unique hd_ev
    rw [h2 t] at hval
    simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X,
      Polynomial.eval_pow, Polynomial.eval_zero]
    linarith
  have hc_of_p2 (k : ℕ) := congrArg (fun p : Polynomial ℝ => p.coeff k) hpoly2
  refine ⟨hpart1, ?_, ?_, ?_, ?_⟩
  · have h := hc_of_p2 0; simp [Polynomial.coeff_X_pow] at h; exact h
  · have h := hc_of_p2 1; simp [Polynomial.coeff_X_pow] at h; exact h
  · have h := hc_of_p2 2; simp [Polynomial.coeff_X_pow] at h; exact h
  · have h := hc_of_p2 3; simp [Polynomial.coeff_X_pow] at h; exact h

/-- Weight `≤ 6` moving-frame coefficients and `C' = α₃ C`. -/
private lemma moving_frame_weight_le_6
    (G : MvPolynomial (Fin 4) ℝ) (hG_hom : G.IsHomogeneous 4)
    {I : Set ℝ} (hI : IsOpen I) {r : ℝ → Space} (hr : ContDiffOn ℝ (⊤ : ℕ∞) r I)
    {α₁ α₂ α₃ : ℝ → ℝ}
    (hr4 : ∀ s ∈ I, deriv^[4] r s = α₁ s • deriv r s + α₂ s • deriv^[2] r s + α₃ s • deriv^[3] r s)
    (hG_line : ∀ s ∈ I, ∀ t : ℝ, MvPolynomial.eval (r s + t • deriv r s) G = 0)
    (hdG_line : ∀ s ∈ I, ∀ t : ℝ, fderiv ℝ (fun x => MvPolynomial.eval x G) (r s + t • deriv r s) (deriv^[2] r s) = 0) :
    ∀ s ∈ I,
      (c4 G r s 4 0 0 0 = 0 ∧ c4 G r s 3 1 0 0 = 0 ∧ c4 G r s 2 2 0 0 = 0 ∧
       c4 G r s 1 3 0 0 = 0 ∧ c4 G r s 0 4 0 0 = 0 ∧
       c4 G r s 3 0 1 0 = 0 ∧ c4 G r s 2 1 1 0 = 0 ∧ c4 G r s 1 2 1 0 = 0 ∧ c4 G r s 0 3 1 0 = 0 ∧
       c4 G r s 3 0 0 1 = 0 ∧ c4 G r s 2 1 0 1 = 0 ∧ c4 G r s 2 0 2 0 = 0 ∧
       c4 G r s 1 2 0 1 = 0 ∧ c4 G r s 2 0 1 1 = 0 ∧ c4 G r s 1 1 2 0 = 0) ∧
      (c4 G r s 0 3 0 1 = -2 * c4 G r s 0 2 2 0 ∧
       c4 G r s 1 1 1 1 = 6 * c4 G r s 0 2 2 0 ∧
       c4 G r s 1 0 3 0 = -(8 / 3 : ℝ) * c4 G r s 0 2 2 0 ∧
       c4 G r s 2 0 0 2 = -3 * c4 G r s 0 2 2 0) ∧
      HasDerivAt (fun t => c4 G r t 0 2 2 0) (α₃ s * c4 G r s 0 2 2 0) s := by
  have hd (s : ℝ) (hs : s ∈ I) (i j k l : ℕ) :=
    moving_frame_hasDerivAt_c4 G hG_hom hI hr hs (hr4 s hs) i j k l
  have hzero_d {f : ℝ → ℝ} {v : ℝ} {s : ℝ} (hs : s ∈ I) (hf : ∀ t ∈ I, f t = 0)
      (hfd : HasDerivAt f v s) : v = 0 :=
    hfd.unique ((hasDerivAt_const s (0 : ℝ)).congr_of_eventuallyEq
      (Filter.mem_of_superset (hI.mem_nhds hs) fun t ht => hf t ht))
  have hbase (s : ℝ) (hs : s ∈ I) :=
    moving_frame_vanish_line_coeffs G hG_hom (hG_line s hs) (hdG_line s hs)
  have h3001 (s : ℝ) (hs : s ∈ I) : c4 G r s 3 0 0 1 = 0 := by
    have h := hzero_d hs (fun t ht => (hbase t ht).2.1) (hd s hs 3 0 1 0)
    simp only [D_coeff, (hbase s hs).2.2.1] at h; norm_num at h; linarith
  have h2101 (s : ℝ) (hs : s ∈ I) : c4 G r s 2 1 0 1 = 0 := by
    have h := hzero_d hs h3001 (hd s hs 3 0 0 1)
    simp only [D_coeff, (hbase s hs).1.2.1, (hbase s hs).2.1, h3001 s hs] at h; norm_num at h; linarith
  have h2020 (s : ℝ) (hs : s ∈ I) : c4 G r s 2 0 2 0 = 0 := by
    have h := hzero_d hs (fun t ht => (hbase t ht).2.2.1) (hd s hs 2 1 1 0)
    simp only [D_coeff, (hbase s hs).2.2.2.1, h2101 s hs] at h; norm_num at h; linarith
  have hW5 (s : ℝ) (hs : s ∈ I) :
      c4 G r s 1 2 0 1 = 0 ∧ c4 G r s 2 0 1 1 = 0 ∧ c4 G r s 1 1 2 0 = 0 := by
    have e1 := hzero_d hs h2101 (hd s hs 2 1 0 1)
    have e2 := hzero_d hs h2020 (hd s hs 2 0 2 0)
    have e3 := hzero_d hs (fun t ht => (hbase t ht).2.2.2.1) (hd s hs 1 2 1 0)
    simp only [D_coeff, (hbase s hs).1.2.2.1, (hbase s hs).2.2.1, (hbase s hs).2.2.2.2, h2101 s hs] at e1 e2 e3
    norm_num at e1 e2 e3
    exact ⟨by linarith, by linarith, by linarith⟩
  have h0301 (s : ℝ) (hs : s ∈ I) : c4 G r s 0 3 0 1 = -2 * c4 G r s 0 2 2 0 := by
    have e := hzero_d hs (fun t ht => (hbase t ht).2.2.2.2) (hd s hs 0 3 1 0)
    simp only [D_coeff] at e; norm_num at e; linarith
  have h1111 (s : ℝ) (hs : s ∈ I) : c4 G r s 1 1 1 1 = 6 * c4 G r s 0 2 2 0 := by
    have e := hzero_d hs (fun t ht => (hW5 t ht).1) (hd s hs 1 2 0 1)
    simp only [D_coeff, (hbase s hs).1.2.2.2.1, (hbase s hs).2.2.2.1, (hW5 s hs).1, h0301 s hs] at e
    norm_num at e; linarith
  have h1030 (s : ℝ) (hs : s ∈ I) : c4 G r s 1 0 3 0 = -(8 / 3 : ℝ) * c4 G r s 0 2 2 0 := by
    have e := hzero_d hs (fun t ht => (hW5 t ht).2.2) (hd s hs 1 1 2 0)
    simp only [D_coeff, h1111 s hs] at e; norm_num at e; linarith
  have h2002 (s : ℝ) (hs : s ∈ I) : c4 G r s 2 0 0 2 = -3 * c4 G r s 0 2 2 0 := by
    have e := hzero_d hs (fun t ht => (hW5 t ht).2.1) (hd s hs 2 0 1 1)
    simp only [D_coeff, (hbase s hs).2.2.1, h2020 s hs, (hW5 s hs).2.1, h1111 s hs] at e
    norm_num at e; linarith
  intro s hs
  -- Derive `C'(s) = α₃(s) * C(s)` from the 5 weight-6 derivatives!
  have hd_C := hd s hs 0 2 2 0
  have hd_0301 := (hd s hs 0 3 0 1).unique ((hd_C.const_mul (-2)).congr_of_eventuallyEq
    (Filter.mem_of_superset (hI.mem_nhds hs) fun t ht => h0301 t ht))
  have hd_1111 := (hd s hs 1 1 1 1).unique ((hd_C.const_mul 6).congr_of_eventuallyEq
    (Filter.mem_of_superset (hI.mem_nhds hs) fun t ht => h1111 t ht))
  have hd_1030 := (hd s hs 1 0 3 0).unique ((hd_C.const_mul (-(8 / 3 : ℝ))).congr_of_eventuallyEq
    (Filter.mem_of_superset (hI.mem_nhds hs) fun t ht => h1030 t ht))
  have hd_2002 := (hd s hs 2 0 0 2).unique ((hd_C.const_mul (-3)).congr_of_eventuallyEq
    (Filter.mem_of_superset (hI.mem_nhds hs) fun t ht => h2002 t ht))
  simp only [D_coeff, (hbase s hs).1.2.2.2.2, (hbase s hs).2.2.2.1, (hbase s hs).2.2.2.2,
    h2101 s hs, (hW5 s hs).2.1, (hW5 s hs).2.2, h0301 s hs, h1111 s hs, h1030 s hs, h2002 s hs] at hd_C hd_0301 hd_1111 hd_1030 hd_2002
  norm_num at hd_C hd_0301 hd_1111 hd_1030 hd_2002
  have hC' : 3 * c4 G r s 0 1 3 0 + c4 G r s 0 2 1 1 = α₃ s * c4 G r s 0 2 2 0 := by linarith
  rw [hC'] at hd_C
  exact ⟨⟨(hbase s hs).1.1, (hbase s hs).1.2.1, (hbase s hs).1.2.2.1, (hbase s hs).1.2.2.2.1,
    (hbase s hs).1.2.2.2.2, (hbase s hs).2.1, (hbase s hs).2.2.1, (hbase s hs).2.2.2.1,
    (hbase s hs).2.2.2.2, h3001 s hs, h2101 s hs, h2020 s hs, (hW5 s hs).1, (hW5 s hs).2.1,
    (hW5 s hs).2.2⟩, ⟨h0301 s hs, h1111 s hs, h1030 s hs, h2002 s hs⟩, hd_C⟩

/-- **Algebraic solution for a constant-`C` moving frame (`C = σ`, `α₃ = 0`) ⇒ `discriminantQuartic`!** -/
private lemma moving_frame_const_C_eq_discriminantQuartic
    (G : MvPolynomial (Fin 4) ℝ) (hG_hom : G.IsHomogeneous 4)
    {J : Set ℝ} (hJ : IsOpen J) (h0J : (0 : ℝ) ∈ J)
    {r : ℝ → Space} (hr : ContDiffOn ℝ (⊤ : ℕ∞) r J)
    (hdet0 : (frameMat r 0).det ≠ 0)
    {α₁ α₂ : ℝ → ℝ}
    (hr4 : ∀ u ∈ J, deriv^[4] r u = α₁ u • deriv r u + α₂ u • deriv^[2] r u + (0 : ℝ) • deriv^[3] r u)
    (hG_line : ∀ u ∈ J, ∀ t : ℝ, MvPolynomial.eval (r u + t • deriv r u) G = 0)
    (hdG_line : ∀ u ∈ J, ∀ t : ℝ, fderiv ℝ (fun x => MvPolynomial.eval x G) (r u + t • deriv r u) (deriv^[2] r u) = 0)
    {σ : ℝ} (hσ : σ ≠ 0) (hC_const : ∀ u ∈ J, c4 G r u 0 2 2 0 = σ) :
    ∃ (c : ℝ) (A : Matrix (Fin 4) (Fin 4) ℝ), c ≠ 0 ∧ A.det ≠ 0 ∧
      ∀ x : Space, MvPolynomial.eval x G = c * TheoremQ.discriminantQuartic (A *ᵥ x) := by
  have hd (u : ℝ) (hu : u ∈ J) (i j k l : ℕ) :=
    moving_frame_hasDerivAt_c4 G hG_hom hJ hr hu (hr4 u hu) i j k l
  have hW6 (u : ℝ) (hu : u ∈ J) :=
    moving_frame_weight_le_6 G hG_hom hJ hr hr4 hG_line hdG_line u hu
  have hzero_d {f : ℝ → ℝ} {v : ℝ} {u : ℝ} (hu : u ∈ J) (hf : ∀ t ∈ J, f t = 0)
      (hfd : HasDerivAt f v u) : v = 0 :=
    hfd.unique ((hasDerivAt_const u (0 : ℝ)).congr_of_eventuallyEq
      (Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => hf t ht))
  have hconst_d {f : ℝ → ℝ} {v c₀ : ℝ} {u : ℝ} (hu : u ∈ J) (hf : ∀ t ∈ J, f t = c₀)
      (hfd : HasDerivAt f v u) : v = 0 :=
    hfd.unique ((hasDerivAt_const u c₀).congr_of_eventuallyEq
      (Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => hf t ht))
  -- Weight 7: all 4 coefficients vanish identically on `J`!
  have hW7 (u : ℝ) (hu : u ∈ J) :
      c4 G r u 0 2 1 1 = 0 ∧ c4 G r u 0 1 3 0 = 0 ∧ c4 G r u 1 0 2 1 = 0 ∧ c4 G r u 1 1 0 2 = 0 := by
    have e1 := hconst_d hu (fun t ht => (hW6 t ht).2.1.1.trans (by rw [hC_const t ht])) (hd u hu 0 3 0 1)
    have e2 := hconst_d hu hC_const (hd u hu 0 2 2 0)
    have e3 := hconst_d hu (fun t ht => (hW6 t ht).2.1.2.2.1.trans (by rw [hC_const t ht])) (hd u hu 1 0 3 0)
    have e4 := hconst_d hu (fun t ht => (hW6 t ht).2.1.2.2.2.trans (by rw [hC_const t ht])) (hd u hu 2 0 0 2)
    have h6 := hW6 u hu
    simp only [D_coeff, h6.1.2.2.2.2.1, h6.1.2.2.2.2.2.2.2.2.1,
      h6.1.2.2.2.2.2.2.2.2.2.2.1, h6.1.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
      h6.2.1.1, h6.2.1.2.2.1, h6.2.1.2.2.2, hC_const u hu] at e1 e2 e3 e4
    norm_num at e1 e2 e3 e4
    exact ⟨by linarith, by linarith, by linarith, by linarith⟩
  -- Weight 8: determined in terms of `α₂ u` and `σ`!
  have hW8 (u : ℝ) (hu : u ∈ J) :
      c4 G r u 0 0 4 0 = -(4 / 5 : ℝ) * α₂ u * σ ∧
      c4 G r u 0 1 2 1 = (16 / 5 : ℝ) * α₂ u * σ ∧
      c4 G r u 0 2 0 2 = -(21 / 5 : ℝ) * α₂ u * σ ∧
      c4 G r u 1 0 1 2 = (12 / 5 : ℝ) * α₂ u * σ := by
    have e1 := hzero_d hu (fun t ht => (hW7 t ht).1) (hd u hu 0 2 1 1)
    have e2 := hzero_d hu (fun t ht => (hW7 t ht).2.1) (hd u hu 0 1 3 0)
    have e3 := hzero_d hu (fun t ht => (hW7 t ht).2.2.1) (hd u hu 1 0 2 1)
    have e4 := hzero_d hu (fun t ht => (hW7 t ht).2.2.2) (hd u hu 1 1 0 2)
    have h6 := hW6 u hu
    simp only [D_coeff, h6.1.2.2.2.2.2.2.2.2.1, h6.1.2.2.2.2.2.2.2.2.2.2.2.2.1,
      h6.1.2.2.2.2.2.2.2.2.2.2.2.2.2.2,
      h6.2.1.2.1, h6.2.1.2.2.1, hC_const u hu] at e1 e2 e3 e4
    norm_num at e1 e2 e3 e4
    exact ⟨by linarith, by linarith, by linarith, by linarith⟩
  -- `α₂` is differentiable on `J` since `α₂ u = -(5 / (4 * σ)) * c4 G r u 0 0 4 0`!
  have hα2_eq (u : ℝ) (hu : u ∈ J) : α₂ u = -(5 / (4 * σ)) * c4 G r u 0 0 4 0 := by
    have h := (hW8 u hu).1; field_simp [hσ]; linarith
  have hα2_d (u : ℝ) (hu : u ∈ J) : HasDerivAt α₂ (deriv α₂ u) u := by
    have h1 := (hd u hu 0 0 4 0).const_mul (-(5 / (4 * σ)))
    have heq : α₂ =ᶠ[𝓝 u] fun t => -(5 / (4 * σ)) * c4 G r t 0 0 4 0 :=
      Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => hα2_eq t ht
    exact (h1.congr_of_eventuallyEq heq).differentiableAt.hasDerivAt
  -- Weight 9 & `α₁ = deriv α₂` on `J`!
  have hW9 (u : ℝ) (hu : u ∈ J) :
      α₁ u = deriv α₂ u ∧
      c4 G r u 0 0 3 1 = -(4 / 5 : ℝ) * deriv α₂ u * σ ∧
      c4 G r u 0 1 1 2 = (9 / 5 : ℝ) * deriv α₂ u * σ ∧
      c4 G r u 1 0 0 3 = -(9 / 5 : ℝ) * deriv α₂ u * σ := by
    have hda := hα2_d u hu
    have e1 := (hd u hu 0 0 4 0).unique ((hda.const_mul (-(4 / 5 : ℝ) * σ)).congr_of_eventuallyEq
      (Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => by
        show c4 G r t 0 0 4 0 = -(4 / 5 : ℝ) * σ * α₂ t; rw [(hW8 t ht).1]; ring))
    have e2 := (hd u hu 0 1 2 1).unique ((hda.const_mul ((16 / 5 : ℝ) * σ)).congr_of_eventuallyEq
      (Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => by
        show c4 G r t 0 1 2 1 = (16 / 5 : ℝ) * σ * α₂ t; rw [(hW8 t ht).2.1]; ring))
    have e3 := (hd u hu 0 2 0 2).unique ((hda.const_mul (-(21 / 5 : ℝ) * σ)).congr_of_eventuallyEq
      (Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => by
        show c4 G r t 0 2 0 2 = -(21 / 5 : ℝ) * σ * α₂ t; rw [(hW8 t ht).2.2.1]; ring))
    have e4 := (hd u hu 1 0 1 2).unique ((hda.const_mul ((12 / 5 : ℝ) * σ)).congr_of_eventuallyEq
      (Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => by
        show c4 G r t 1 0 1 2 = (12 / 5 : ℝ) * σ * α₂ t; rw [(hW8 t ht).2.2.2]; ring))
    have h6 := hW6 u hu; have h7 := hW7 u hu
    simp only [D_coeff, h6.2.1.1, h6.2.1.2.1, h7.1, h7.2.1, h7.2.2.1, hC_const u hu] at e1 e2 e3 e4
    norm_num at e1 e2 e3 e4
    have hα1 : α₁ u = deriv α₂ u := by
      have hmul : 14 * σ * (α₁ u - deriv α₂ u) = 0 := by linarith
      have := (mul_eq_zero.mp hmul).resolve_left (mul_ne_zero (by norm_num) hσ)
      linarith
    exact ⟨hα1, by linarith, by rw [hα1] at e3; linarith, by rw [hα1] at e4; linarith⟩
  -- `deriv α₂` is differentiable on `J` since `deriv α₂ u = -(5 / (4 * σ)) * c4 G r u 0 0 3 1`!
  have hβ_eq (u : ℝ) (hu : u ∈ J) : deriv α₂ u = -(5 / (4 * σ)) * c4 G r u 0 0 3 1 := by
    have h := (hW9 u hu).2.1; field_simp [hσ]; linarith
  have hβ_d (u : ℝ) (hu : u ∈ J) : HasDerivAt (deriv α₂) (deriv (deriv α₂) u) u := by
    have h1 := (hd u hu 0 0 3 1).const_mul (-(5 / (4 * σ)))
    have heq : deriv α₂ =ᶠ[𝓝 u] fun t => -(5 / (4 * σ)) * c4 G r t 0 0 3 1 :=
      Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => hβ_eq t ht
    exact (h1.congr_of_eventuallyEq heq).differentiableAt.hasDerivAt
  -- Weight 10 & `α₂'' = (3 / 10) α₂²` on `J`!
  have hW10 (u : ℝ) (hu : u ∈ J) :
      deriv (deriv α₂) u = (3 / 10 : ℝ) * (α₂ u) ^ 2 ∧
      c4 G r u 0 0 2 2 = (37 / 25 : ℝ) * (α₂ u) ^ 2 * σ ∧
      c4 G r u 0 1 0 3 = -(147 / 50 : ℝ) * (α₂ u) ^ 2 * σ := by
    have hdb := hβ_d u hu
    have e1 := (hd u hu 0 0 3 1).unique ((hdb.const_mul (-(4 / 5 : ℝ) * σ)).congr_of_eventuallyEq
      (Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => by
        show c4 G r t 0 0 3 1 = -(4 / 5 : ℝ) * σ * deriv α₂ t; rw [(hW9 t ht).2.1]; ring))
    have e2 := (hd u hu 0 1 1 2).unique ((hdb.const_mul ((9 / 5 : ℝ) * σ)).congr_of_eventuallyEq
      (Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => by
        show c4 G r t 0 1 1 2 = (9 / 5 : ℝ) * σ * deriv α₂ t; rw [(hW9 t ht).2.2.1]; ring))
    have e3 := (hd u hu 1 0 0 3).unique ((hdb.const_mul (-(9 / 5 : ℝ) * σ)).congr_of_eventuallyEq
      (Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => by
        show c4 G r t 1 0 0 3 = -(9 / 5 : ℝ) * σ * deriv α₂ t; rw [(hW9 t ht).2.2.2]; ring))
    have h7 := hW7 u hu; have h8 := hW8 u hu
    simp only [D_coeff, h7.1, h7.2.1, h7.2.2.2, h8.1, h8.2.1, h8.2.2.2] at e1 e2 e3
    norm_num at e1 e2 e3
    have hγ : deriv (deriv α₂) u = (3 / 10 : ℝ) * (α₂ u) ^ 2 := by
      have hmul : 8 * σ * (deriv (deriv α₂) u - (3 / 10 : ℝ) * (α₂ u) ^ 2) = 0 := by linarith
      have := (mul_eq_zero.mp hmul).resolve_left (mul_ne_zero (by norm_num) hσ)
      linarith
    exact ⟨hγ, by rw [hγ] at e1; linarith, by rw [hγ] at e3; linarith⟩
  -- Weight 11 on `J`!
  have hW11 (u : ℝ) (hu : u ∈ J) :
      c4 G r u 0 0 1 3 = (18 / 25 : ℝ) * α₂ u * deriv α₂ u * σ := by
    have hsq_d : HasDerivAt (fun t => (37 / 25 : ℝ) * (α₂ t) ^ 2 * σ)
        ((37 / 25 : ℝ) * (2 * α₂ u * deriv α₂ u) * σ) u := by
      have h := (((hα2_d u hu).pow 2).const_mul ((37 / 25 : ℝ) * σ))
      convert h using 1
      · funext t; simp only [Pi.pow_apply]; ring
      · simp only [Nat.reduceSub, pow_one]; ring
    have e := (hd u hu 0 0 2 2).unique (hsq_d.congr_of_eventuallyEq
      (Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => (hW10 t ht).2.1))
    have h8 := hW8 u hu; have h9 := hW9 u hu
    simp only [D_coeff, h8.2.1, h9.1, h9.2.1] at e
    norm_num at e; linarith
  -- Weight 12 at `0 ∈ J`!
  have hW12 : c4 G r 0 0 0 0 4 =
      (-(343 / 500 : ℝ) * (α₂ 0) ^ 3 - (27 / 100 : ℝ) * (deriv α₂ 0) ^ 2) * σ := by
    have hprod_d : HasDerivAt (fun t => (18 / 25 : ℝ) * α₂ t * deriv α₂ t * σ)
        ((18 / 25 : ℝ) * ((deriv α₂ 0) ^ 2 + α₂ 0 * deriv (deriv α₂) 0) * σ) 0 := by
      have h := ((hα2_d 0 h0J).mul (hβ_d 0 h0J)).const_mul ((18 / 25 : ℝ) * σ)
      convert h using 1
      · funext t; simp only [Pi.mul_apply]; ring
      · ring
    have e := (hd 0 h0J 0 0 1 3).unique (hprod_d.congr_of_eventuallyEq
      (Filter.mem_of_superset (hJ.mem_nhds h0J) fun t ht => hW11 t ht))
    have h9 := hW9 0 h0J; have h10 := hW10 0 h0J
    simp only [D_coeff, h9.1, h9.2.2.1, h10.1, h10.2.1] at e
    norm_num at e; linarith
  -- Exact linear equivalence to `TheoremQ.discriminantQuartic` via upper-triangular `U`!
  let u₀ : ℝ := α₂ 0
  let v₀ : ℝ := deriv α₂ 0
  let U : Matrix (Fin 4) (Fin 4) ℝ :=
    ![![1, 0, (3 / 10 : ℝ) * u₀, (3 / 10 : ℝ) * v₀],
      ![0, 1, 0, (7 / 10 : ℝ) * u₀],
      ![0, 0, 2, 0],
      ![0, 0, 0, 6]]
  have hU_det : U.det ≠ 0 := by
    have htri : U.BlockTriangular id := by
      intro i j hij; fin_cases i <;> fin_cases j <;> simp [U] at hij ⊢
    rw [Matrix.det_of_isUpperTriangular htri, Fin.prod_univ_four]
    simp [U]
  have hP0_eq (lam : Space) :
      MvPolynomial.eval lam (linPullback (frameMat r 0) G) =
        (σ / 12) * TheoremQ.discriminantQuartic (U *ᵥ lam) := by
    let P := linPullback (frameMat r 0) G
    have hP_hom : P.IsHomogeneous 4 := linPullback_isHomogeneous _ hG_hom
    have hexp_lam : MvPolynomial.eval lam P =
        ∑ i ∈ Finset.range 5, ∑ j ∈ Finset.range (5 - i), ∑ k ∈ Finset.range (5 - i - j),
          c4 G r 0 i j k (4 - i - j - k) * lam 0 ^ i * lam 1 ^ j * lam 2 ^ k * lam 3 ^ (4 - i - j - k) := by
      rw [MvPolynomial.eval_eq', Finset.sum_subset (support_subset_mon4Finset hP_hom)
        (fun d _ hd => by simp [MvPolynomial.notMem_support_iff.mp hd])]
      dsimp [mon4Finset]
      have hdisj1 : Set.PairwiseDisjoint (Finset.range 5 : Set ℕ) fun i =>
          (Finset.range (5 - i)).biUnion fun j => (Finset.range (5 - i - j)).image fun k =>
            mon4 i j k (4 - i - j - k) := by
        intro i₁ _ i₂ _ hne; refine Finset.disjoint_left.mpr fun d hd1 hd2 => ?_
        rcases Finset.mem_biUnion.mp hd1 with ⟨j₁, _, hj1⟩; rcases Finset.mem_image.mp hj1 with ⟨k₁, _, rfl⟩
        rcases Finset.mem_biUnion.mp hd2 with ⟨j₂, _, hj2⟩; rcases Finset.mem_image.mp hj2 with ⟨k₂, _, heq⟩
        have h := congrFun (congrArg DFunLike.coe heq) 0
        rw [(mon4_apply _ _ _ _).1, (mon4_apply _ _ _ _).1] at h
        exact hne h.symm
      rw [Finset.sum_biUnion hdisj1]
      refine Finset.sum_congr rfl fun i _ => ?_
      have hdisj2 : Set.PairwiseDisjoint (Finset.range (5 - i) : Set ℕ) fun j =>
          (Finset.range (5 - i - j)).image fun k => mon4 i j k (4 - i - j - k) := by
        intro j₁ _ j₂ _ hne; refine Finset.disjoint_left.mpr fun d hd1 hd2 => ?_
        rcases Finset.mem_image.mp hd1 with ⟨k₁, _, rfl⟩
        rcases Finset.mem_image.mp hd2 with ⟨k₂, _, heq⟩
        have h := congrFun (congrArg DFunLike.coe heq) 1
        rw [(mon4_apply _ _ _ _).2.1, (mon4_apply _ _ _ _).2.1] at h
        exact hne h.symm
      rw [Finset.sum_biUnion hdisj2]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [Finset.sum_image (fun k₁ _ k₂ _ heq => by
        have h := congrFun (congrArg DFunLike.coe heq) 2
        rwa [(mon4_apply _ _ _ _).2.2.1, (mon4_apply _ _ _ _).2.2.1] at h)]
      refine Finset.sum_congr rfl fun k _ => ?_
      have hm := mon4_apply i j k (4 - i - j - k)
      rw [Fin.prod_univ_four, hm.1, hm.2.1, hm.2.2.1, hm.2.2.2]
      dsimp [c4, P]; ring
    change MvPolynomial.eval lam P = _
    rw [hexp_lam]
    have h6 := hW6 0 h0J; have h7 := hW7 0 h0J; have h8 := hW8 0 h0J
    have h9 := hW9 0 h0J; have h10 := hW10 0 h0J; have h11 := hW11 0 h0J
    have hC0 : c4 G r 0 0 2 2 0 = σ := hC_const 0 h0J
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add, Nat.reduceSub,
      h6.1.1, h6.1.2.1, h6.1.2.2.1, h6.1.2.2.2.1, h6.1.2.2.2.2.1, h6.1.2.2.2.2.2.1,
      h6.1.2.2.2.2.2.2.1, h6.1.2.2.2.2.2.2.2.1, h6.1.2.2.2.2.2.2.2.2.1,
      h6.1.2.2.2.2.2.2.2.2.2.1, h6.1.2.2.2.2.2.2.2.2.2.2.1, h6.1.2.2.2.2.2.2.2.2.2.2.2.1,
      h6.1.2.2.2.2.2.2.2.2.2.2.2.2.1, h6.1.2.2.2.2.2.2.2.2.2.2.2.2.2.1, h6.1.2.2.2.2.2.2.2.2.2.2.2.2.2.2,
      h6.2.1.1, h6.2.1.2.1, h6.2.1.2.2.1, h6.2.1.2.2.2, hC0,
      h7.1, h7.2.1, h7.2.2.1, h7.2.2.2,
      h8.1, h8.2.1, h8.2.2.1, h8.2.2.2,
      h9.2.1, h9.2.2.1, h9.2.2.2,
      h10.2.1, h10.2.2, h11, hW12]
    simp only [TheoremQ.discriminantQuartic, U, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, u₀, v₀]
    ring
  let A : Matrix (Fin 4) (Fin 4) ℝ := U * (frameMat r 0)⁻¹
  refine ⟨σ / 12, A, div_ne_zero hσ (by norm_num), ?_, fun x => ?_⟩
  · rw [Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv]
    exact mul_ne_zero hU_det (inv_ne_zero hdet0)
  · have hVV : frameMat r 0 * (frameMat r 0)⁻¹ = 1 :=
      Matrix.mul_nonsing_inv (frameMat r 0) (isUnit_iff_ne_zero.mpr hdet0)
    have h1 := hP0_eq ((frameMat r 0)⁻¹ *ᵥ x)
    rw [eval_linPullback, Matrix.mulVec_mulVec, hVV, Matrix.one_mulVec] at h1
    simpa [A, Matrix.mulVec_mulVec] using h1

/-- **1D `C^∞` local inverse function theorem:**
If `f : ℝ → ℝ` is `C^∞` on an open set `I`, `x₀ ∈ I`, and `deriv f x₀ ≠ 0`, then `f` has a
`C^∞` local inverse `g` on an open interval `Ioo (f x₀ - δ) (f x₀ + δ)` with `g (f x₀) = x₀`,
`g y ∈ I`, `f (g y) = y`, and `deriv g y = (deriv f (g y))⁻¹`. -/
private lemma exists_smooth_local_inverse_1d
    {I : Set ℝ} (hI : IsOpen I) {f : ℝ → ℝ} (hf : ContDiffOn ℝ (⊤ : ℕ∞) f I)
    {x₀ : ℝ} (hx₀ : x₀ ∈ I) (hf' : deriv f x₀ ≠ 0) :
    ∃ (δ : ℝ) (g : ℝ → ℝ), 0 < δ ∧
      ContDiffOn ℝ (⊤ : ℕ∞) g (Ioo (f x₀ - δ) (f x₀ + δ)) ∧
      g (f x₀) = x₀ ∧
      (∀ y ∈ Ioo (f x₀ - δ) (f x₀ + δ),
        g y ∈ I ∧ f (g y) = y ∧ deriv f (g y) ≠ 0 ∧ deriv g y = (deriv f (g y))⁻¹) := by
  let f' : ℝ ≃L[ℝ] ℝ := ContinuousLinearEquiv.unitsEquivAut ℝ (Units.mk0 (deriv f x₀) hf')
  have hfd : HasFDerivAt f (f' : ℝ →L[ℝ] ℝ) x₀ := by
    have hd : HasDerivAt f (deriv f x₀) x₀ :=
      ((hf.differentiableOn (by simp) x₀ hx₀).differentiableAt (hI.mem_nhds hx₀)).hasDerivAt
    convert hd.hasFDerivAt using 1
    apply ContinuousLinearMap.ext; intro v
    simp [f', ContinuousLinearEquiv.unitsEquivAut]
  have hsf : HasStrictFDerivAt f (f' : ℝ →L[ℝ] ℝ) x₀ :=
    (hf.contDiffAt (hI.mem_nhds hx₀)).hasStrictFDerivAt hfd (by simp)
  let e := hsf.toOpenPartialHomeomorph f
  let g : ℝ → ℝ := e.symm
  have hy₀ : f x₀ ∈ e.target := hsf.image_mem_toOpenPartialHomeomorph_target
  have hg0 : g (f x₀) = x₀ := e.left_inv hsf.mem_toOpenPartialHomeomorph_source
  have hg_cont : ContinuousOn g e.target := e.continuousOn_symm
  have hf'_cont : ContinuousOn (deriv f) I :=
    ((contDiffOn_infty_iff_deriv_of_isOpen hI).mp hf).2.continuousOn
  have hev : ∀ᶠ y in 𝓝 (f x₀), y ∈ e.target ∧ g y ∈ I ∧ deriv f (g y) ≠ 0 := by
    have h1 : ∀ᶠ y in 𝓝 (f x₀), y ∈ e.target := e.open_target.mem_nhds hy₀
    have hg_ca : ContinuousAt g (f x₀) := hg_cont.continuousAt h1
    have h2 : ∀ᶠ y in 𝓝 (f x₀), g y ∈ I := hg_ca.tendsto.eventually (by rw [hg0]; exact hI.mem_nhds hx₀)
    have h3 : ∀ᶠ y in 𝓝 (f x₀), deriv f (g y) ≠ 0 := by
      have hca : ContinuousAt (fun y => deriv f (g y)) (f x₀) :=
        (hf'_cont.continuousAt (by rw [hg0]; exact hI.mem_nhds hx₀)).comp hg_ca
      exact hca.tendsto.eventually (isOpen_ne.mem_nhds (by rw [hg0]; exact hf'))
    exact h1.and (h2.and h3)
  obtain ⟨δ, hδ, hball⟩ := Metric.eventually_nhds_iff.mp hev
  let J : Set ℝ := Ioo (f x₀ - δ) (f x₀ + δ)
  have hJ_open : IsOpen J := isOpen_Ioo
  have hJ_ball : ∀ y ∈ J, dist y (f x₀) < δ := fun y hy => by
    rw [Real.dist_eq, abs_lt]; exact ⟨by linarith [hy.1], by linarith [hy.2]⟩
  have hJ_props (y : ℝ) (hy : y ∈ J) : y ∈ e.target ∧ g y ∈ I ∧ f (g y) = y ∧ deriv f (g y) ≠ 0 := by
    have hb := hball (hJ_ball y hy)
    exact ⟨hb.1, hb.2.1, e.right_inv hb.1, hb.2.2⟩
  have hg_hd (y : ℝ) (hy : y ∈ J) : HasDerivAt g (deriv f (g y))⁻¹ y := by
    have hp := hJ_props y hy
    have hgc : ContinuousAt g y := hg_cont.continuousAt (e.open_target.mem_nhds hp.1)
    have hfd_gy : HasDerivAt f (deriv f (g y)) (g y) :=
      ((hf.differentiableOn (by simp) (g y) hp.2.1).differentiableAt (hI.mem_nhds hp.2.1)).hasDerivAt
    have hfg : ∀ᶠ z in 𝓝 y, f (g z) = z :=
      Filter.mem_of_superset (e.open_target.mem_nhds hp.1) fun z hz => e.right_inv hz
    exact HasDerivAt.of_local_left_inverse hgc hfd_gy hp.2.2.2 hfg
  have hg_cd_nat : ∀ n : ℕ, ContDiffOn ℝ (n : WithTop ℕ∞) g J := by
    intro n
    induction n with
    | zero =>
      exact contDiffOn_zero.mpr (hg_cont.mono fun y hy => (hJ_props y hy).1)
    | succ m ih =>
      rw [show ((m + 1 : ℕ) : WithTop ℕ∞) = (m : WithTop ℕ∞) + 1 by norm_cast]
      rw [contDiffOn_succ_iff_deriv_of_isOpen hJ_open]
      refine ⟨fun y hy => (hg_hd y hy).differentiableAt.differentiableWithinAt,
        fun h => absurd h (by simp), ?_⟩
      have hderiv_eq : EqOn (deriv g) (fun y => (deriv f (g y))⁻¹) J :=
        fun y hy => (hg_hd y hy).deriv
      have hf'_m : ContDiffOn ℝ (m : WithTop ℕ∞) (deriv f) I :=
        (((contDiffOn_infty_iff_deriv_of_isOpen hI).mp hf).2).of_le (by simp)
      have hcomp : ContDiffOn ℝ (m : WithTop ℕ∞) (fun y => (deriv f (g y))⁻¹) J :=
        (hf'_m.comp ih fun y hy => (hJ_props y hy).2.1).inv fun y hy => (hJ_props y hy).2.2.2
      exact hcomp.congr hderiv_eq
  refine ⟨δ, g, hδ, contDiffOn_infty.mpr hg_cd_nat, hg0, fun y hy => ?_⟩
  have hp := hJ_props y hy
  exact ⟨hp.2.1, hp.2.2.1, hp.2.2.2, (hg_hd y hy).deriv⟩

/-- **Reparametrization to constant `C = ±1` ⇒ `discriminantQuartic`:**
Given a `C^∞` non-degenerate moving frame `r : ℝ → Space` on an open interval `I = Ioo a b`
with `r s 0 = 1`, `r'''' ∈ span(r', r'', r''')`, `G(r + t r') = 0`, `dG(r + t r')(r'') = 0`,
and `∃ t, dG(r + t r')(r''') ≠ 0`, `G` is linearly equivalent to `TheoremQ.discriminantQuartic`. -/
private lemma moving_frame_reparametrize_eq_discriminantQuartic
    (G : MvPolynomial (Fin 4) ℝ) (hG_hom : G.IsHomogeneous 4)
    {a b s₀ : ℝ} (hs₀ : s₀ ∈ Ioo a b)
    {r : ℝ → Space} (hr : ContDiffOn ℝ (⊤ : ℕ∞) r (Ioo a b))
    (hr0 : ∀ s ∈ Ioo a b, r s 0 = 1)
    (hdet : ∀ s ∈ Ioo a b, (frameMat r s).det ≠ 0)
    {α₁ α₂ α₃ : ℝ → ℝ}
    (hr4 : ∀ s ∈ Ioo a b, deriv^[4] r s = α₁ s • deriv r s + α₂ s • deriv^[2] r s + α₃ s • deriv^[3] r s)
    (hG_line : ∀ s ∈ Ioo a b, ∀ t : ℝ, MvPolynomial.eval (r s + t • deriv r s) G = 0)
    (hdG_line : ∀ s ∈ Ioo a b, ∀ t : ℝ, fderiv ℝ (fun x => MvPolynomial.eval x G) (r s + t • deriv r s) (deriv^[2] r s) = 0)
    (hdG_ne : ∀ s ∈ Ioo a b, ∃ t : ℝ, fderiv ℝ (fun x => MvPolynomial.eval x G) (r s + t • deriv r s) (deriv^[3] r s) ≠ 0) :
    ∃ (c : ℝ) (A : Matrix (Fin 4) (Fin 4) ℝ), c ≠ 0 ∧ A.det ≠ 0 ∧
      ∀ x : Space, MvPolynomial.eval x G = c * TheoremQ.discriminantQuartic (A *ᵥ x) := by
  let I : Set ℝ := Ioo a b
  have hI : IsOpen I := isOpen_Ioo
  have hW6 := moving_frame_weight_le_6 G hG_hom hI hr hr4 hG_line hdG_line
  -- 1. Show `C s = c4 G r s 0 2 2 0 ≠ 0` for every `s ∈ I`!
  let C : ℝ → ℝ := fun s => c4 G r s 0 2 2 0
  have hC_ne (s : ℝ) (hs : s ∈ I) : C s ≠ 0 := by
    intro hC0
    obtain ⟨t, ht_ne⟩ := hdG_ne s hs
    apply ht_ne
    let P := linPullback (frameMat r s) G
    have hP_hom : P.IsHomogeneous 4 := linPullback_isHomogeneous _ hG_hom
    have hfd_eq : fderiv ℝ (fun x => MvPolynomial.eval x G) (r s + t • deriv r s) (deriv^[3] r s) =
        MvPolynomial.eval ![1, t, 0, 0] (MvPolynomial.pderiv 3 P) := by
      rw [pderiv_linPullback_eval, fderiv_eval_mvPoly_apply]
      have hmv : frameMat r s *ᵥ ![1, t, 0, 0] = r s + t • deriv r s := by rw [frameMat_mulVec]; simp
      rw [hmv]; refine Finset.sum_congr rfl fun m _ => by simp [frameMat, mul_comm]
    rw [hfd_eq]
    have hd1 : HasDerivAt (fun u : ℝ => MvPolynomial.eval ![1, t, 0, u] P)
        (MvPolynomial.eval ![1, t, 0, 0] (MvPolynomial.pderiv 3 P)) 0 := by
      have hl : HasDerivAt (fun u : ℝ => (![1, t, 0, u] : Space)) ![0, 0, 0, 1] 0 := by
        have hfn : (fun u : ℝ => (![1, t, 0, u] : Space)) = fun u => (![1, t, 0, 0] : Space) + u • ![0, 0, 0, 1] :=
          funext fun u => by ext i; fin_cases i <;> simp
        rw [hfn]
        simpa using ((hasDerivAt_id (0 : ℝ)).smul_const (![0, 0, 0, 1] : Space)).const_add ![1, t, 0, 0]
      have hc : HasDerivAt ((fun y : Space => MvPolynomial.eval y P) ∘ fun u : ℝ => (![1, t, 0, u] : Space))
          ((∑ i : Fin 4, MvPolynomial.eval ![1, t, 0, 0] (MvPolynomial.pderiv i P) •
            ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i) ![0, 0, 0, 1]) 0 :=
        (hasFDerivAt_eval_mvPoly_pderiv P ![1, t, 0, 0]).comp_hasDerivAt 0 hl
      convert hc using 1
      · funext u; rfl
      · simp [Fin.sum_univ_four]
    have h6 := hW6 s hs
    have hd2 : HasDerivAt (fun u : ℝ => MvPolynomial.eval ![1, t, 0, u] P) 0 0 := by
      let B₂ : ℝ := c4 G r s 2 0 0 2 + c4 G r s 1 1 0 2 * t + c4 G r s 0 2 0 2 * t ^ 2
      let B₃ : ℝ := c4 G r s 1 0 0 3 + c4 G r s 0 1 0 3 * t
      let B₄ : ℝ := c4 G r s 0 0 0 4
      have hfn : (fun u : ℝ => MvPolynomial.eval ![1, t, 0, u] P) = fun u =>
          B₂ * u ^ 2 + B₃ * u ^ 3 + B₄ * u ^ 4 := funext fun u => by
        rw [eval_hom4_expand_y P hP_hom t 0 u]
        simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
          pow_zero, mul_one, pow_one, zero_pow (by decide : 2 ≠ 0), zero_pow (by decide : 3 ≠ 0),
          zero_pow (by decide : 4 ≠ 0), mul_zero, add_zero]
        have h0301 : c4 G r s 0 3 0 1 = 0 := by rw [h6.2.1.1, show c4 G r s 0 2 2 0 = 0 from hC0, mul_zero]
        have h40 := h6.1.1; have h31 := h6.1.2.1; have h22 := h6.1.2.2.1; have h13 := h6.1.2.2.2.1
        have h04 := h6.1.2.2.2.2.1; have h3001 := h6.1.2.2.2.2.2.2.2.2.2.1
        have h2101 := h6.1.2.2.2.2.2.2.2.2.2.2.1; have h1201 := h6.1.2.2.2.2.2.2.2.2.2.2.2.2.1
        dsimp [B₂, B₃, B₄, c4, P] at h0301 h40 h31 h22 h13 h04 h3001 h2101 h1201 ⊢
        rw [h40, h31, h22, h13, h04, h3001, h2101, h1201, h0301]; ring
      rw [hfn]
      have h := ((((hasDerivAt_id (0 : ℝ)).pow 2).const_mul B₂).add
        (((hasDerivAt_id (0 : ℝ)).pow 3).const_mul B₃)).add
        (((hasDerivAt_id (0 : ℝ)).pow 4).const_mul B₄)
      convert h using 1
      · funext u; simp only [Pi.pow_apply, Pi.add_apply, id_eq]
      · norm_num
    exact hd1.unique hd2
  -- 2. `C` is `C^∞` and has constant sign `σ ∈ {-1, 1}` on the connected interval `I`!
  have hr_iter (n : ℕ) : ContDiffOn ℝ (⊤ : ℕ∞) (deriv^[n] r) I := by
    induction n with
    | zero => exact hr
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      exact ((contDiffOn_infty_iff_deriv_of_isOpen hI).mp ih).2
  have hC_cd : ContDiffOn ℝ (⊤ : ℕ∞) C I := by
    have hV_cd (m k : Fin 4) : ContDiffOn ℝ (⊤ : ℕ∞) (fun t => frameMat r t m k) I := by
      have hproj : ContDiff ℝ (⊤ : ℕ∞) (fun v : Space => v m) :=
        (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) m).contDiff
      fin_cases k
      · exact hproj.comp_contDiffOn (hr_iter 0)
      · exact hproj.comp_contDiffOn (hr_iter 1)
      · exact hproj.comp_contDiffOn (hr_iter 2)
      · exact hproj.comp_contDiffOn (hr_iter 3)
    exact linPullback_coeff_contDiffOn hV_cd G (mon4 0 2 2 0)
  let σ : ℝ := if 0 < C s₀ then 1 else -1
  have hσ_ne : σ ≠ 0 := by dsimp [σ]; split_ifs <;> norm_num
  have hσ_sq : σ ^ 2 = 1 := by dsimp [σ]; split_ifs <;> norm_num
  have hσC_pos (s : ℝ) (hs : s ∈ I) : 0 < σ * C s := by
    have h0 : 0 < σ * C s₀ := by
      dsimp [σ]; split_ifs with h
      · linarith
      · have hlt : C s₀ < 0 := lt_of_le_of_ne (not_lt.mp h) (hC_ne s₀ hs₀)
        linarith
    by_contra hle; push Not at hle
    have hlt : σ * C s < 0 := lt_of_le_of_ne hle (mul_ne_zero hσ_ne (hC_ne s hs))
    have hcont : ContinuousOn (fun t => σ * C t) I := continuousOn_const.mul hC_cd.continuousOn
    rcases le_total s₀ s with hsle | hsle
    · obtain ⟨u, hu, hu0⟩ := intermediate_value_Icc' hsle
        (hcont.mono (Icc_subset_Ioo hs₀.1 hs.2)) ⟨hlt.le, h0.le⟩
      exact mul_ne_zero hσ_ne (hC_ne u (Icc_subset_Ioo hs₀.1 hs.2 hu)) hu0
    · obtain ⟨u, hu, hu0⟩ := intermediate_value_Icc hsle
        (hcont.mono (Icc_subset_Ioo hs.1 hs₀.2)) ⟨hlt.le, h0.le⟩
      exact mul_ne_zero hσ_ne (hC_ne u (Icc_subset_Ioo hs.1 hs₀.2 hu)) hu0
  -- 3. Define `g(t) = (σ * C t)^(1/6)` and `φ(s) = ∫ t in s₀..s, g t`, then invert `φ`!
  let g : ℝ → ℝ := fun t => (σ * C t) ^ ((1 : ℝ) / 6)
  have hg_pos (s : ℝ) (hs : s ∈ I) : 0 < g s := Real.rpow_pos_of_pos (hσC_pos s hs) _
  have hg_pow6 (s : ℝ) (hs : s ∈ I) : (g s) ^ 6 = σ * C s := by
    dsimp [g]; rw [← Real.rpow_natCast, ← Real.rpow_mul (hσC_pos s hs).le]; norm_num
  have hg_cd : ContDiffOn ℝ (⊤ : ℕ∞) g I := fun s hs => by
    have h1 : ContDiffAt ℝ (⊤ : ℕ∞) (fun x : ℝ => x ^ ((1 : ℝ) / 6)) (σ * C s) :=
      Real.contDiffAt_rpow_const_of_ne (hσC_pos s hs).ne'
    have h2 : ContDiffAt ℝ (⊤ : ℕ∞) (fun t => σ * C t) s :=
      (contDiffOn_const.mul hC_cd).contDiffAt (hI.mem_nhds hs)
    exact (h1.comp s h2).contDiffWithinAt
  let φ : ℝ → ℝ := fun s => ∫ t in s₀..s, g t
  have hφ_hd (s : ℝ) (hs : s ∈ I) : HasDerivAt φ (g s) s := by
    have huIcc : uIcc s₀ s ⊆ I := fun x hx =>
      ⟨lt_of_lt_of_le (lt_min hs₀.1 hs.1) hx.1, lt_of_le_of_lt hx.2 (max_lt hs₀.2 hs.2)⟩
    have hint : IntervalIntegrable g MeasureTheory.volume s₀ s :=
      (hg_cd.continuousOn.mono huIcc).intervalIntegrable
    have hca : ContinuousAt g s := hg_cd.continuousOn.continuousAt (hI.mem_nhds hs)
    have hsm : StronglyMeasurableAtFilter g (𝓝 s) MeasureTheory.volume :=
      hg_cd.continuousOn.stronglyMeasurableAtFilter hI s hs
    exact intervalIntegral.integral_hasDerivAt_right hint hsm hca
  have hφ_cd : ContDiffOn ℝ (⊤ : ℕ∞) φ I := by
    rw [contDiffOn_infty_iff_deriv_of_isOpen hI]
    exact ⟨fun s hs => (hφ_hd s hs).differentiableAt.differentiableWithinAt,
      hg_cd.congr fun s hs => (hφ_hd s hs).deriv⟩
  have hφ0 : φ s₀ = 0 := intervalIntegral.integral_same
  have hφ'0 : deriv φ s₀ ≠ 0 := by rw [(hφ_hd s₀ hs₀).deriv]; exact (hg_pos s₀ hs₀).ne'
  obtain ⟨δ, sFun, hδ, hsFun_cd, hsFun0, hsFun_props⟩ :=
    exists_smooth_local_inverse_1d hI hφ_cd hs₀ hφ'0
  rw [hφ0, zero_sub, zero_add] at hsFun_cd hsFun_props
  rw [hφ0] at hsFun0
  let J : Set ℝ := Ioo (-δ) δ
  have hJ : IsOpen J := isOpen_Ioo
  have h0J : (0 : ℝ) ∈ J := ⟨by linarith, hδ⟩
  -- 4. Reparametrized curve `r2 u = r (sFun u)` on `J`!
  let r2 : ℝ → Space := fun u => r (sFun u)
  have hr2_cd : ContDiffOn ℝ (⊤ : ℕ∞) r2 J := hr.comp hsFun_cd fun u hu => (hsFun_props u hu).1
  have hs'_eq (u : ℝ) (hu : u ∈ J) : deriv sFun u = (g (sFun u))⁻¹ := by
    have hp := hsFun_props u hu
    rw [hp.2.2.2, (hφ_hd (sFun u) hp.1).deriv]
  have hs'_ne (u : ℝ) (hu : u ∈ J) : deriv sFun u ≠ 0 := by
    rw [hs'_eq u hu]; exact inv_ne_zero (hg_pos (sFun u) (hsFun_props u hu).1).ne'
  have hs'_pow6 (u : ℝ) (hu : u ∈ J) : (deriv sFun u) ^ 6 * C (sFun u) = σ := by
    rw [hs'_eq u hu, inv_pow, hg_pow6 (sFun u) (hsFun_props u hu).1]
    have hpos : σ * C (sFun u) ≠ 0 := (hσC_pos (sFun u) (hsFun_props u hu).1).ne'
    have hCne : C (sFun u) ≠ 0 := hC_ne (sFun u) (hsFun_props u hu).1
    field_simp [hpos, hCne]; rw [hσ_sq]
  -- Derivatives of `r2` on `J` via chain rule!
  have hsFun_iter (n : ℕ) : ContDiffOn ℝ (⊤ : ℕ∞) (deriv^[n] sFun) J := by
    induction n with
    | zero => exact hsFun_cd
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      exact ((contDiffOn_infty_iff_deriv_of_isOpen hJ).mp ih).2
  have hr2_iter (n : ℕ) : ContDiffOn ℝ (⊤ : ℕ∞) (deriv^[n] r2) J := by
    induction n with
    | zero => exact hr2_cd
    | succ m ih =>
      rw [Function.iterate_succ_apply']
      exact ((contDiffOn_infty_iff_deriv_of_isOpen hJ).mp ih).2
  have hchain (n : ℕ) (u : ℝ) (hu : u ∈ J) :
      HasDerivAt (fun t => deriv^[n] r (sFun t)) (deriv sFun u • deriv^[n + 1] r (sFun u)) u := by
    have hs_in : sFun u ∈ I := (hsFun_props u hu).1
    have h1 : HasDerivAt (deriv^[n] r) (deriv^[n + 1] r (sFun u)) (sFun u) := by
      have hd := ((hr_iter n).differentiableOn (by simp) (sFun u) hs_in).differentiableAt
        (hI.mem_nhds hs_in) |>.hasDerivAt
      rwa [← Function.iterate_succ_apply' deriv n r] at hd
    have h2 : HasDerivAt sFun (deriv sFun u) u :=
      ((hsFun_cd.differentiableOn (by simp) u hu).differentiableAt (hJ.mem_nhds hu)).hasDerivAt
    exact h1.scomp u h2
  have hs_d (n : ℕ) (u : ℝ) (hu : u ∈ J) : HasDerivAt (deriv^[n] sFun) (deriv^[n + 1] sFun u) u := by
    have hd := ((hsFun_iter n).differentiableOn (by simp) u hu).differentiableAt (hJ.mem_nhds hu) |>.hasDerivAt
    rwa [← Function.iterate_succ_apply' deriv n sFun] at hd
  have hr2_1 (u : ℝ) (hu : u ∈ J) : deriv r2 u = deriv sFun u • deriv r (sFun u) :=
    (hchain 0 u hu).deriv
  have hr2_2 (u : ℝ) (hu : u ∈ J) :
      deriv^[2] r2 u = deriv^[2] sFun u • deriv r (sFun u) + (deriv sFun u) ^ 2 • deriv^[2] r (sFun u) := by
    have h1 := (hs_d 1 u hu).smul (hchain 1 u hu)
    have heq : deriv r2 =ᶠ[𝓝 u] (deriv^[1] sFun • fun t => deriv^[1] r (sFun t)) :=
      Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => hr2_1 t ht
    have h2 := (h1.congr_of_eventuallyEq heq).deriv
    change deriv (deriv r2) u = _
    rw [h2]; simp only [Function.iterate_one, smul_smul, sq]; rw [add_comm]
  have hr2_3 (u : ℝ) (hu : u ∈ J) :
      deriv^[3] r2 u = deriv^[3] sFun u • deriv r (sFun u) +
        (3 * deriv sFun u * deriv^[2] sFun u) • deriv^[2] r (sFun u) +
        (deriv sFun u) ^ 3 • deriv^[3] r (sFun u) := by
    have hA := (hs_d 2 u hu).smul (hchain 1 u hu)
    have hB := ((hs_d 1 u hu).pow 2).smul (hchain 2 u hu)
    have heq : deriv^[2] r2 =ᶠ[𝓝 u]
        ((deriv^[2] sFun • fun t => deriv^[1] r (sFun t)) +
          ((deriv^[1] sFun) ^ 2 • fun t => deriv^[2] r (sFun t))) :=
      Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => hr2_2 t ht
    have h2 := ((hA.add hB).congr_of_eventuallyEq heq).deriv
    change deriv (deriv^[2] r2) u = _
    rw [h2]
    ext i
    simp only [Pi.add_apply, Pi.smul_apply, Pi.pow_apply, smul_eq_mul, Function.iterate_one,
      Nat.reduceSub, pow_one]
    ring
  -- Transition matrix `T u` so `frameMat r2 u = frameMat r (sFun u) * T u`!
  let T (u : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
    ![![1, 0, 0, 0],
      ![0, deriv sFun u, deriv^[2] sFun u, deriv^[3] sFun u],
      ![0, 0, (deriv sFun u) ^ 2, 3 * deriv sFun u * deriv^[2] sFun u],
      ![0, 0, 0, (deriv sFun u) ^ 3]]
  have hT_det (u : ℝ) (hu : u ∈ J) : (T u).det ≠ 0 := by
    have htri : (T u).BlockTriangular id := by
      intro i j hij; fin_cases i <;> fin_cases j <;> simp [T] at hij ⊢
    rw [Matrix.det_of_isUpperTriangular htri, Fin.prod_univ_four]
    simp only [T, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, one_mul]
    exact mul_ne_zero (mul_ne_zero (hs'_ne u hu) (pow_ne_zero 2 (hs'_ne u hu))) (pow_ne_zero 3 (hs'_ne u hu))
  have hframe_eq (u : ℝ) (hu : u ∈ J) : frameMat r2 u = frameMat r (sFun u) * T u := by
    ext i j
    rw [Matrix.mul_apply, Fin.sum_univ_four]
    fin_cases j
    · simp [frameMat, T, r2]
    · simp [frameMat, T, hr2_1 u hu, mul_comm]
    · simp [frameMat, T, hr2_2 u hu]; ring
    · simp [frameMat, T, hr2_3 u hu]; ring
  have hdet_r2 (u : ℝ) (hu : u ∈ J) : (frameMat r2 u).det ≠ 0 := by
    rw [hframe_eq u hu, Matrix.det_mul]
    exact mul_ne_zero (hdet (sFun u) (hsFun_props u hu).1) (hT_det u hu)
  -- Check `r2'''' ∈ span(r2', r2'', r2''')` on `J` (coord 0 of `r2` is identically 1!)
  have hr2_0_const (u : ℝ) (hu : u ∈ J) : r2 u 0 = 1 := hr0 (sFun u) (hsFun_props u hu).1
  have hr2_iter0 (n : ℕ) (hn : 1 ≤ n) : ∀ u ∈ J, deriv^[n] r2 u 0 = 0 := by
    induction n with
    | zero => omega
    | succ m ih =>
      intro u hu
      have hproj : HasDerivAt (fun t => deriv^[m] r2 t 0) (deriv^[m + 1] r2 u 0) u := by
        have hd := ((hr2_iter m).differentiableOn (by simp) u hu).differentiableAt (hJ.mem_nhds hu) |>.hasDerivAt
        have hcomp := (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) 0).hasFDerivAt.comp_hasDerivAt u hd
        have hfn : (fun t => deriv^[m] r2 t 0) =
            (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) 0) ∘ deriv^[m] r2 := rfl
        rw [hfn]
        convert hcomp using 1
        rw [Function.iterate_succ_apply']; rfl
      cases m with
      | zero =>
        exact hproj.unique ((hasDerivAt_const u (1 : ℝ)).congr_of_eventuallyEq
          (Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => hr2_0_const t ht))
      | succ k =>
        exact hproj.unique ((hasDerivAt_const u (0 : ℝ)).congr_of_eventuallyEq
          (Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => ih (by omega) t ht))
  let αVec (u : ℝ) : Space := (frameMat r2 u)⁻¹ *ᵥ deriv^[4] r2 u
  have hr2_4 (u : ℝ) (hu : u ∈ J) :
      deriv^[4] r2 u = αVec u 1 • deriv r2 u + αVec u 2 • deriv^[2] r2 u + αVec u 3 • deriv^[3] r2 u := by
    have hVV : frameMat r2 u * (frameMat r2 u)⁻¹ = 1 :=
      Matrix.mul_nonsing_inv (frameMat r2 u) (isUnit_iff_ne_zero.mpr (hdet_r2 u hu))
    have hexp : deriv^[4] r2 u = frameMat r2 u *ᵥ αVec u := by
      dsimp [αVec]; rw [Matrix.mulVec_mulVec, hVV, Matrix.one_mulVec]
    rw [frameMat_mulVec] at hexp
    have h0 := congrFun hexp 0
    have h10 : deriv r2 u 0 = 0 := hr2_iter0 1 (by decide) u hu
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hr2_0_const u hu, h10,
      hr2_iter0 2 (by decide) u hu, hr2_iter0 3 (by decide) u hu,
      hr2_iter0 4 (by decide) u hu, mul_one, mul_zero, add_zero] at h0
    rw [← h0, zero_smul, zero_add] at hexp
    exact hexp
  -- Check line vanishing & tangent vanishing for `r2` on `J`!
  have hG_line_r2 (u : ℝ) (hu : u ∈ J) (t : ℝ) : MvPolynomial.eval (r2 u + t • deriv r2 u) G = 0 := by
    rw [hr2_1 u hu, smul_smul]; exact hG_line (sFun u) (hsFun_props u hu).1 (t * deriv sFun u)
  have hdG_line_r2 (u : ℝ) (hu : u ∈ J) (t : ℝ) :
      fderiv ℝ (fun x => MvPolynomial.eval x G) (r2 u + t • deriv r2 u) (deriv^[2] r2 u) = 0 := by
    have hs_in := (hsFun_props u hu).1
    have hvec : r2 u + t • deriv r2 u = r (sFun u) + (t * deriv sFun u) • deriv r (sFun u) := by
      rw [hr2_1 u hu, smul_smul]
    rw [hvec, hr2_2 u hu, map_add, map_smul, map_smul, hdG_line (sFun u) hs_in (t * deriv sFun u), smul_zero, add_zero]
    have hd_r' : fderiv ℝ (fun x => MvPolynomial.eval x G) (r (sFun u) + (t * deriv sFun u) • deriv r (sFun u))
        (deriv r (sFun u)) = 0 := by
      have hl : HasDerivAt (fun τ : ℝ => r (sFun u) + τ • deriv r (sFun u)) (deriv r (sFun u)) (t * deriv sFun u) := by
        simpa using ((hasDerivAt_id (t * deriv sFun u)).smul_const (deriv r (sFun u))).const_add (r (sFun u))
      have hcomp := (((contDiff_eval_mvPoly G).differentiable (by simp) _).hasFDerivAt).comp_hasDerivAt
        (t * deriv sFun u) hl
      exact hcomp.unique ((hasDerivAt_const (t * deriv sFun u) (0 : ℝ)).congr_of_eventuallyEq
        (Filter.Eventually.of_forall fun τ => hG_line (sFun u) hs_in τ))
    rw [hd_r', smul_zero]
  -- 5. Compute `c4 G r2 u 0 2 2 0 = σ` on `J`!
  have hC_r2 (u : ℝ) (hu : u ∈ J) : c4 G r2 u 0 2 2 0 = σ := by
    let P2 := linPullback (frameMat r2 u) G
    let P := linPullback (frameMat r (sFun u)) G
    have hP2_hom : P2.IsHomogeneous 4 := linPullback_isHomogeneous _ hG_hom
    have hP_hom : P.IsHomogeneous 4 := linPullback_isHomogeneous _ hG_hom
    have h6 := hW6 (sFun u) (hsFun_props u hu).1
    have hpoly :
        Polynomial.C (c4 G r2 u 0 0 4 0) + Polynomial.C (c4 G r2 u 0 1 3 0) * Polynomial.X +
        Polynomial.C (c4 G r2 u 0 2 2 0) * Polynomial.X ^ 2 + Polynomial.C (c4 G r2 u 0 3 1 0) * Polynomial.X ^ 3 +
        Polynomial.C (c4 G r2 u 0 4 0 0) * Polynomial.X ^ 4 =
        Polynomial.C (c4 G r (sFun u) 0 0 4 0 * ((deriv sFun u) ^ 2) ^ 4 +
          c4 G r (sFun u) 0 1 3 0 * deriv^[2] sFun u * ((deriv sFun u) ^ 2) ^ 3 +
          c4 G r (sFun u) 0 2 2 0 * (deriv^[2] sFun u) ^ 2 * ((deriv sFun u) ^ 2) ^ 2) +
        Polynomial.C (c4 G r (sFun u) 0 1 3 0 * deriv sFun u * ((deriv sFun u) ^ 2) ^ 3 +
          2 * c4 G r (sFun u) 0 2 2 0 * deriv sFun u * deriv^[2] sFun u * ((deriv sFun u) ^ 2) ^ 2) * Polynomial.X +
        Polynomial.C (c4 G r (sFun u) 0 2 2 0 * (deriv sFun u) ^ 6) * Polynomial.X ^ 2 := by
      apply Polynomial.funext; intro t
      have hL : MvPolynomial.eval ![0, t, 1, 0] P2 =
          c4 G r2 u 0 0 4 0 + c4 G r2 u 0 1 3 0 * t + c4 G r2 u 0 2 2 0 * t ^ 2 +
          c4 G r2 u 0 3 1 0 * t ^ 3 + c4 G r2 u 0 4 0 0 * t ^ 4 := by
        have hsum : ∀ x : ℝ, MvPolynomial.eval ![0, x, 1, 0] P2 =
            ∑ i ∈ Finset.range 5, ∑ j ∈ Finset.range (5 - i), ∑ k ∈ Finset.range (5 - i - j),
              c4 G r2 u i j k (4 - i - j - k) * (0 : ℝ) ^ i * x ^ j * (1 : ℝ) ^ k * (0 : ℝ) ^ (4 - i - j - k) := by
          intro x
          rw [MvPolynomial.eval_eq', Finset.sum_subset (support_subset_mon4Finset hP2_hom)
            (fun d _ hd => by simp [MvPolynomial.notMem_support_iff.mp hd])]
          dsimp [mon4Finset]
          have hdisj1 : Set.PairwiseDisjoint (Finset.range 5 : Set ℕ) fun i =>
              (Finset.range (5 - i)).biUnion fun j => (Finset.range (5 - i - j)).image fun k =>
                mon4 i j k (4 - i - j - k) := by
            intro i₁ _ i₂ _ hne; refine Finset.disjoint_left.mpr fun d hd1 hd2 => ?_
            rcases Finset.mem_biUnion.mp hd1 with ⟨j₁, _, hj1⟩; rcases Finset.mem_image.mp hj1 with ⟨k₁, _, rfl⟩
            rcases Finset.mem_biUnion.mp hd2 with ⟨j₂, _, hj2⟩; rcases Finset.mem_image.mp hj2 with ⟨k₂, _, heq⟩
            have h := congrFun (congrArg DFunLike.coe heq) 0
            rw [(mon4_apply _ _ _ _).1, (mon4_apply _ _ _ _).1] at h; exact hne h.symm
          rw [Finset.sum_biUnion hdisj1]
          refine Finset.sum_congr rfl fun i _ => ?_
          have hdisj2 : Set.PairwiseDisjoint (Finset.range (5 - i) : Set ℕ) fun j =>
              (Finset.range (5 - i - j)).image fun k => mon4 i j k (4 - i - j - k) := by
            intro j₁ _ j₂ _ hne; refine Finset.disjoint_left.mpr fun d hd1 hd2 => ?_
            rcases Finset.mem_image.mp hd1 with ⟨k₁, _, rfl⟩
            rcases Finset.mem_image.mp hd2 with ⟨k₂, _, heq⟩
            have h := congrFun (congrArg DFunLike.coe heq) 1
            rw [(mon4_apply _ _ _ _).2.1, (mon4_apply _ _ _ _).2.1] at h; exact hne h.symm
          rw [Finset.sum_biUnion hdisj2]
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [Finset.sum_image (fun k₁ _ k₂ _ heq => by
            have h := congrFun (congrArg DFunLike.coe heq) 2
            rwa [(mon4_apply _ _ _ _).2.2.1, (mon4_apply _ _ _ _).2.2.1] at h)]
          refine Finset.sum_congr rfl fun k _ => ?_
          have hm := mon4_apply i j k (4 - i - j - k)
          rw [Fin.prod_univ_four, hm.1, hm.2.1, hm.2.2.1, hm.2.2.2]
          dsimp [c4, P2]; ring
        rw [hsum t]
        simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add, Nat.reduceSub,
          pow_zero, pow_one, one_pow, mul_one, zero_pow (by decide : 2 ≠ 0), zero_pow (by decide : 3 ≠ 0),
          zero_pow (by decide : 4 ≠ 0), mul_zero, zero_mul, add_zero]
      have hR : MvPolynomial.eval ![0, t, 1, 0] P2 =
          MvPolynomial.eval ![0, deriv sFun u * t + deriv^[2] sFun u, (deriv sFun u) ^ 2, 0] P := by
        rw [eval_linPullback, eval_linPullback, hframe_eq u hu, ← Matrix.mulVec_mulVec]
        have hTv : T u *ᵥ ![0, t, 1, 0] = ![0, deriv sFun u * t + deriv^[2] sFun u, (deriv sFun u) ^ 2, 0] := by
          ext m; fin_cases m <;> simp [T, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
        rw [hTv]
      have hP_eval (x y : ℝ) : MvPolynomial.eval ![0, x, y, 0] P =
          c4 G r (sFun u) 0 0 4 0 * y ^ 4 + c4 G r (sFun u) 0 1 3 0 * x * y ^ 3 +
          c4 G r (sFun u) 0 2 2 0 * x ^ 2 * y ^ 2 := by
        rw [MvPolynomial.eval_eq', Finset.sum_subset (support_subset_mon4Finset hP_hom)
          (fun d _ hd => by simp [MvPolynomial.notMem_support_iff.mp hd])]
        dsimp [mon4Finset]
        have hdisj1 : Set.PairwiseDisjoint (Finset.range 5 : Set ℕ) fun i =>
            (Finset.range (5 - i)).biUnion fun j => (Finset.range (5 - i - j)).image fun k =>
              mon4 i j k (4 - i - j - k) := by
          intro i₁ _ i₂ _ hne; refine Finset.disjoint_left.mpr fun d hd1 hd2 => ?_
          rcases Finset.mem_biUnion.mp hd1 with ⟨j₁, _, hj1⟩; rcases Finset.mem_image.mp hj1 with ⟨k₁, _, rfl⟩
          rcases Finset.mem_biUnion.mp hd2 with ⟨j₂, _, hj2⟩; rcases Finset.mem_image.mp hj2 with ⟨k₂, _, heq⟩
          have h := congrFun (congrArg DFunLike.coe heq) 0
          rw [(mon4_apply _ _ _ _).1, (mon4_apply _ _ _ _).1] at h; exact hne h.symm
        rw [Finset.sum_biUnion hdisj1]
        have h1 : ∀ i ∈ Finset.range 5,
            ∑ d ∈ (Finset.range (5 - i)).biUnion (fun j => (Finset.range (5 - i - j)).image fun k =>
              mon4 i j k (4 - i - j - k)), P.coeff d * ∏ m : Fin 4, (![0, x, y, 0] : Space) m ^ d m =
            ∑ j ∈ Finset.range (5 - i), ∑ k ∈ Finset.range (5 - i - j),
              c4 G r (sFun u) i j k (4 - i - j - k) * (0 : ℝ) ^ i * x ^ j * y ^ k * (0 : ℝ) ^ (4 - i - j - k) := by
          intro i _
          have hdisj2 : Set.PairwiseDisjoint (Finset.range (5 - i) : Set ℕ) fun j =>
              (Finset.range (5 - i - j)).image fun k => mon4 i j k (4 - i - j - k) := by
            intro j₁ _ j₂ _ hne; refine Finset.disjoint_left.mpr fun d hd1 hd2 => ?_
            rcases Finset.mem_image.mp hd1 with ⟨k₁, _, rfl⟩
            rcases Finset.mem_image.mp hd2 with ⟨k₂, _, heq⟩
            have h := congrFun (congrArg DFunLike.coe heq) 1
            rw [(mon4_apply _ _ _ _).2.1, (mon4_apply _ _ _ _).2.1] at h; exact hne h.symm
          rw [Finset.sum_biUnion hdisj2]
          refine Finset.sum_congr rfl fun j _ => ?_
          rw [Finset.sum_image (fun k₁ _ k₂ _ heq => by
            have h := congrFun (congrArg DFunLike.coe heq) 2
            rwa [(mon4_apply _ _ _ _).2.2.1, (mon4_apply _ _ _ _).2.2.1] at h)]
          refine Finset.sum_congr rfl fun k _ => ?_
          have hm := mon4_apply i j k (4 - i - j - k)
          rw [Fin.prod_univ_four, hm.1, hm.2.1, hm.2.2.1, hm.2.2.2]
          dsimp [c4, P]; ring
        rw [Finset.sum_congr rfl h1]
        simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add, Nat.reduceSub,
          pow_zero, pow_one, mul_one, zero_pow (by decide : 2 ≠ 0), zero_pow (by decide : 3 ≠ 0),
          zero_pow (by decide : 4 ≠ 0), mul_zero, zero_mul, add_zero,
          h6.1.2.2.2.2.1, h6.1.2.2.2.2.2.2.2.2.1]
      have heq := hL.symm.trans (hR.trans (hP_eval _ _))
      simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X,
        Polynomial.eval_pow]
      linarith [show c4 G r (sFun u) 0 0 4 0 * ((deriv sFun u) ^ 2) ^ 4 +
          c4 G r (sFun u) 0 1 3 0 * (deriv sFun u * t + deriv^[2] sFun u) * ((deriv sFun u) ^ 2) ^ 3 +
          c4 G r (sFun u) 0 2 2 0 * (deriv sFun u * t + deriv^[2] sFun u) ^ 2 * ((deriv sFun u) ^ 2) ^ 2 =
          (c4 G r (sFun u) 0 0 4 0 * ((deriv sFun u) ^ 2) ^ 4 +
            c4 G r (sFun u) 0 1 3 0 * deriv^[2] sFun u * ((deriv sFun u) ^ 2) ^ 3 +
            c4 G r (sFun u) 0 2 2 0 * (deriv^[2] sFun u) ^ 2 * ((deriv sFun u) ^ 2) ^ 2) +
          (c4 G r (sFun u) 0 1 3 0 * deriv sFun u * ((deriv sFun u) ^ 2) ^ 3 +
            2 * c4 G r (sFun u) 0 2 2 0 * deriv sFun u * deriv^[2] sFun u * ((deriv sFun u) ^ 2) ^ 2) * t +
          c4 G r (sFun u) 0 2 2 0 * (deriv sFun u) ^ 6 * t ^ 2 by ring]
    have hc2 := congrArg (fun p : Polynomial ℝ => p.coeff 2) hpoly
    simp only [Polynomial.coeff_add, Polynomial.coeff_C, Polynomial.coeff_C_mul, Polynomial.coeff_X,
      Polynomial.coeff_X_pow] at hc2
    norm_num at hc2
    rw [hc2, mul_comm]; exact hs'_pow6 u hu
  -- 6. Hence `αVec u 3 = 0` on `J`, and `moving_frame_const_C_eq_discriminantQuartic` finishes!
  have hα3_zero (u : ℝ) (hu : u ∈ J) : αVec u 3 = 0 := by
    have hd_C := (moving_frame_weight_le_6 G hG_hom hJ hr2_cd hr2_4 hG_line_r2 hdG_line_r2 u hu).2.2
    have hd0 := hd_C.unique ((hasDerivAt_const u σ).congr_of_eventuallyEq
      (Filter.mem_of_superset (hJ.mem_nhds hu) fun t ht => hC_r2 t ht))
    rw [hC_r2 u hu] at hd0
    exact (mul_eq_zero.mp hd0).resolve_right hσ_ne
  have hr2_4' (u : ℝ) (hu : u ∈ J) :
      deriv^[4] r2 u = αVec u 1 • deriv r2 u + αVec u 2 • deriv^[2] r2 u + (0 : ℝ) • deriv^[3] r2 u := by
    rw [← hα3_zero u hu]; exact hr2_4 u hu
  exact moving_frame_const_C_eq_discriminantQuartic G hG_hom hJ h0J hr2_cd (hdet_r2 0 h0J)
    hr2_4' hG_line_r2 hdG_line_r2 hσ_ne hC_r2

/-! #### Section 3B: Parabolic Smooth Patch → Rulings → Edge of Regression -/

private lemma exists_adapted_basis_of_smooth_zero
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4) (hF_irr : Irreducible F)
    (hF_sign : ∃ a b : Space, 0 < MvPolynomial.eval a F ∧ MvPolynomial.eval b F < 0) :
    ∃ M₀ : Matrix (Fin 4) (Fin 4) ℝ, M₀.det ≠ 0 ∧
      MvPolynomial.eval ![1, 0, 0, 0] (linPullback M₀ F) = 0 ∧
      MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 1 (linPullback M₀ F)) = 0 ∧
      MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 2 (linPullback M₀ F)) = 0 ∧
      MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 3 (linPullback M₀ F)) = 1 := by
  obtain ⟨z₀, hz₀_ne, hz₀_zero, hLz₀⟩ := exists_smooth_zero_of_irred_signChanging F hF_hom hF_irr hF_sign
  let L : Space →ₗ[ℝ] ℝ := (fderiv ℝ (fun x => MvPolynomial.eval x F) z₀).toLinearMap
  have hL_ne : L ≠ 0 := fun h0 =>
    hLz₀ (ContinuousLinearMap.ext fun x => congrArg (fun f : Space →ₗ[ℝ] ℝ => f x) h0)
  have hLz0 : L z₀ = 0 := by
    have hl : HasDerivAt (fun t : ℝ => z₀ + t • z₀) z₀ 0 := by
      simpa using ((hasDerivAt_id (0 : ℝ)).smul_const z₀).const_add z₀
    have hc : HasDerivAt ((fun x : Space => MvPolynomial.eval x F) ∘ fun t : ℝ => z₀ + t • z₀) (L z₀) 0 :=
      (show HasFDerivAt (fun x : Space => MvPolynomial.eval x F)
        (fderiv ℝ (fun x => MvPolynomial.eval x F) z₀) (z₀ + (0 : ℝ) • z₀) by
          simpa using ((contDiff_eval_mvPoly F).differentiable (by simp) z₀).hasFDerivAt).comp_hasDerivAt 0 hl
    have hline : ∀ t : ℝ, MvPolynomial.eval (z₀ + t • z₀) F = 0 := fun t => by
      rw [show z₀ + t • z₀ = (1 + t) • z₀ by module, hF_hom.eval_smul, hz₀_zero, mul_zero]
    exact hc.unique ((hasDerivAt_const (0 : ℝ) (0 : ℝ)).congr_of_eventuallyEq (Filter.Eventually.of_forall hline))
  have hker_dim : Module.finrank ℝ (LinearMap.ker L) = 3 := by
    have hrn := LinearMap.finrank_range_add_finrank_ker L
    have hrg_pos : 0 < Module.finrank ℝ (LinearMap.range L) := by
      obtain ⟨v, hv⟩ : ∃ v, L v ≠ 0 := by
        by_contra h; push Not at h; exact hL_ne (LinearMap.ext h)
      exact Module.finrank_pos_iff_exists_ne_zero.mpr ⟨⟨L v, v, rfl⟩, fun h0 => hv (congrArg Subtype.val h0)⟩
    have hrg_le : Module.finrank ℝ (LinearMap.range L) ≤ 1 := by
      simpa using Submodule.finrank_le (LinearMap.range L)
    rw [Module.finrank_fin_fun] at hrn; omega
  let zK : LinearMap.ker L := ⟨z₀, hLz0⟩
  have hzK_ne : zK ≠ 0 := fun h0 => hz₀_ne (congrArg Subtype.val h0)
  obtain ⟨W, hW⟩ := Submodule.exists_isCompl (Submodule.span ℝ ({zK} : Set (LinearMap.ker L)))
  have hW_dim : Module.finrank ℝ W = 2 := by
    have hadd := Submodule.finrank_add_eq_of_isCompl hW
    have hsp : Module.finrank ℝ (Submodule.span ℝ ({zK} : Set (LinearMap.ker L))) = 1 :=
      finrank_span_singleton hzK_ne
    omega
  have : Module.Free ℝ W := Module.Free.of_divisionRing ℝ W
  let bW := Module.finBasisOfFinrankEq ℝ W hW_dim
  let e₁ : Space := (bW 0 : LinearMap.ker L).1
  let e₂ : Space := (bW 1 : LinearMap.ker L).1
  have he₁_ker : L e₁ = 0 := (bW 0 : LinearMap.ker L).2
  have he₂_ker : L e₂ = 0 := (bW 1 : LinearMap.ker L).2
  have hli3 : LinearIndependent ℝ ![z₀, e₁, e₂] := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    have hcK : c 0 • zK + (c 1 • (bW 0 : LinearMap.ker L) + c 2 • (bW 1 : LinearMap.ker L)) = 0 := by
      apply Subtype.ext
      simpa [Fin.sum_univ_three, zK, e₁, e₂, add_assoc] using hc
    have hmem_span : c 0 • zK ∈ Submodule.span ℝ ({zK} : Set (LinearMap.ker L)) :=
      Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_singleton zK))
    have hmem_W : -(c 0 • zK) ∈ W := by
      have heq : -(c 0 • zK) = c 1 • (bW 0 : LinearMap.ker L) + c 2 • (bW 1 : LinearMap.ker L) :=
        (eq_neg_of_add_eq_zero_right hcK).symm
      rw [heq]; exact W.add_mem (W.smul_mem _ (bW 0).2) (W.smul_mem _ (bW 1).2)
    have hmem_W' : c 0 • zK ∈ W := by simpa using W.neg_mem hmem_W
    have hc0z : c 0 • zK = 0 := (Submodule.disjoint_def.mp hW.disjoint) _ hmem_span hmem_W'
    have hc0 : c 0 = 0 := (smul_eq_zero.mp hc0z).resolve_right hzK_ne
    rw [hc0, zero_smul, zero_add] at hcK
    have hcW : c 1 • bW 0 + c 2 • bW 1 = 0 :=
      Subtype.ext (by change (c 1 • (bW 0 : LinearMap.ker L) + c 2 • (bW 1 : LinearMap.ker L)) = 0; exact hcK)
    have hrepr := congrArg (fun x : W => bW.repr x) hcW
    have hc1 : c 1 = 0 := by have h := congrArg (fun f => f 0) hrepr; simpa using h
    have hc2 : c 2 = 0 := by have h := congrArg (fun f => f 1) hrepr; simpa using h
    intro i; fin_cases i
    · exact hc0
    · exact hc1
    · exact hc2
  obtain ⟨n₀, hn₀⟩ : ∃ n₀ : Space, L n₀ ≠ 0 := by
    by_contra h; push Not at h; exact hL_ne (LinearMap.ext h)
  let n : Space := (L n₀)⁻¹ • n₀
  have hn_val : L n = 1 := by simp [n, map_smul, inv_mul_cancel₀ hn₀]
  let M₀ : Matrix (Fin 4) (Fin 4) ℝ := (Matrix.of ![z₀, e₁, e₂, n])ᵀ
  have hM₀_mv (s x y w : ℝ) : M₀ *ᵥ ![s, x, y, w] = s • z₀ + x • e₁ + y • e₂ + w • n := by
    ext i; simp only [M₀, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.transpose_apply,
      Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  have hM₀_det : M₀.det ≠ 0 := by
    rw [Matrix.det_transpose]; intro hdet
    rw [← Matrix.det_transpose] at hdet
    obtain ⟨c, hc_ne, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
    have hsum : c 0 • z₀ + c 1 • e₁ + c 2 • e₂ + c 3 • n = 0 := by
      have h1 := hM₀_mv (c 0) (c 1) (c 2) (c 3)
      have h2 : M₀ *ᵥ ![c 0, c 1, c 2, c 3] = 0 := by
        convert hker using 1; ext i; fin_cases i <;> rfl
      rw [h2] at h1; exact h1.symm
    have hLsum := congrArg L hsum
    simp only [map_add, map_smul, map_zero, hLz0, he₁_ker, he₂_ker, hn_val, smul_eq_mul,
      mul_zero, mul_one, zero_add] at hLsum
    rw [hLsum, zero_smul, add_zero] at hsum
    have h012 := Fintype.linearIndependent_iff.mp hli3 ![c 0, c 1, c 2] (by
      simpa [Fin.sum_univ_three] using hsum)
    apply hc_ne; ext i; fin_cases i
    · exact h012 0
    · exact h012 1
    · exact h012 2
    · exact hLsum
  let G₀ := linPullback M₀ F
  have hG₀_0 : MvPolynomial.eval ![1, 0, 0, 0] G₀ = 0 := by
    rw [eval_linPullback, hM₀_mv]; simpa using hz₀_zero
  have hG₀_pd (j : Fin 4) : MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv j G₀) =
      L (M₀ *ᵥ Pi.single j 1) := by
    have h1 := eval_linPullback_fderiv M₀ F ![1, 0, 0, 0] (Pi.single j 1)
    rw [fderiv_eval_mvPoly_apply, hM₀_mv] at h1
    have hsum : ∑ i : Fin 4, (Pi.single j (1 : ℝ) : Space) i * MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv i G₀) =
        MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv j G₀) := by
      rw [Finset.sum_eq_single j]
      · simp
      · intro i _ hij; simp [Pi.single_eq_of_ne hij]
      · intro hm; exact absurd (Finset.mem_univ j) hm
    rw [hsum] at h1; simpa [L] using h1
  refine ⟨M₀, hM₀_det, hG₀_0, ?_, ?_, ?_⟩
  · rw [hG₀_pd, show M₀ *ᵥ Pi.single 1 1 = e₁ by
      have := hM₀_mv 0 1 0 0; simpa [show (Pi.single (1 : Fin 4) (1 : ℝ) : Space) = ![0, 1, 0, 0] by
        ext i; fin_cases i <;> simp] using this]
    exact he₁_ker
  · rw [hG₀_pd, show M₀ *ᵥ Pi.single 2 1 = e₂ by
      have := hM₀_mv 0 0 1 0; simpa [show (Pi.single (2 : Fin 4) (1 : ℝ) : Space) = ![0, 0, 1, 0] by
        ext i; fin_cases i <;> simp] using this]
    exact he₂_ker
  · rw [hG₀_pd, show M₀ *ᵥ Pi.single 3 1 = n by
      have := hM₀_mv 0 0 0 1; simpa [show (Pi.single (3 : Fin 4) (1 : ℝ) : Space) = ![0, 0, 0, 1] by
        ext i; fin_cases i <;> simp] using this]
    exact hn_val

private lemma parabolic_normalized_graph_of_irred
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4) (hF_irr : Irreducible F)
    (hF_sign : ∃ a b : Space, 0 < MvPolynomial.eval a F ∧ MvPolynomial.eval b F < 0)
    (hF_parab : ∀ (z e₁ e₂ : Space),
      MvPolynomial.eval z F = 0 → fderiv ℝ (fun x => MvPolynomial.eval x F) z ≠ 0 →
      fderiv ℝ (fun x => MvPolynomial.eval x F) z e₁ = 0 →
      fderiv ℝ (fun x => MvPolynomial.eval x F) z e₂ = 0 →
      LinearIndependent ℝ ![z, e₁, e₂] → secondFundFormDisc F z e₁ e₂ = 0) :
    ∃ (M : Matrix (Fin 4) (Fin 4) ℝ) (r : ℝ) (h : ℝ × ℝ → ℝ),
      M.det ≠ 0 ∧ 0 < r ∧ ContDiffOn ℝ (⊤ : ℕ∞) h (Metric.ball 0 r) ∧ h 0 = 0 ∧
      (∀ p ∈ Metric.ball 0 r, MvPolynomial.eval ![1, p.1, p.2, h p] (linPullback M F) = 0) ∧
      (∀ p ∈ Metric.ball 0 r, MvPolynomial.eval ![1, p.1, p.2, h p] (MvPolynomial.pderiv 3 (linPullback M F)) ≠ 0) ∧
      (∀ p ∈ Metric.ball 0 r,
        let hx := fun q => fderiv ℝ h q (1, 0)
        let hy := fun q => fderiv ℝ h q (0, 1)
        fderiv ℝ hx p (1, 0) * fderiv ℝ hy p (0, 1) - (fderiv ℝ hx p (0, 1)) ^ 2 = 0 ∧
        fderiv ℝ hy p (0, 1) ≠ 0) := by
  -- 1–2. Smooth real zero `z₀` → adapted basis `M₀` and smooth graph `h₀` on `B(0, r₀)`!
  obtain ⟨M₀, hM₀_det, hG₀_0, hG₀_x, hG₀_y, hG₀_w⟩ :=
    exists_adapted_basis_of_smooth_zero F hF_hom hF_irr hF_sign
  let G₀ := linPullback M₀ F
  have hG₀_hom : G₀.IsHomogeneous 4 := linPullback_isHomogeneous M₀ hF_hom
  have hG₀_irr : Irreducible G₀ := irreducible_linPullback hM₀_det hF_irr
  obtain ⟨r₀, h₀, hr₀, hh₀_cd, hh₀_0, hh₀_fd0, hG₀_van, hG₀w_ne⟩ :=
    exists_smooth_graph_normalized G₀ hG₀_0 hG₀_x hG₀_y hG₀_w
  let hx₀ : ℝ × ℝ → ℝ := fun q => fderiv ℝ h₀ q (1, 0)
  let hy₀ : ℝ × ℝ → ℝ := fun q => fderiv ℝ h₀ q (0, 1)
  let hxx₀ : ℝ × ℝ → ℝ := fun q => fderiv ℝ hx₀ q (1, 0)
  let hxy₀ : ℝ × ℝ → ℝ := fun q => fderiv ℝ hx₀ q (0, 1)
  let hyy₀ : ℝ × ℝ → ℝ := fun q => fderiv ℝ hy₀ q (0, 1)
  -- 3. Every point `q ∈ B(0, r₀)` is parabolic: `hxx₀ q * hyy₀ q - (hxy₀ q)^2 = 0`!
  have hparab₀ (q : ℝ × ℝ) (hq : q ∈ Metric.ball 0 r₀) :
      hxx₀ q * hyy₀ q - (hxy₀ q) ^ 2 = 0 := by
    let zq : Space := ![1, q.1, q.2, h₀ q]
    let u₁ : Space := ![0, 1, 0, hx₀ q]
    let u₂ : Space := ![0, 0, 1, hy₀ q]
    have ht1 := graph_taylor_identities G₀ hG₀_hom hh₀_cd hG₀_van hq 1 0
    have ht2 := graph_taylor_identities G₀ hG₀_hom hh₀_cd hG₀_van hq 0 1
    have ht12 := graph_taylor_identities G₀ hG₀_hom hh₀_cd hG₀_van hq 1 1
    have hli_u : LinearIndependent ℝ ![M₀ *ᵥ zq, M₀ *ᵥ u₁, M₀ *ᵥ u₂] := by
      have hM_inj : Function.Injective (M₀ *ᵥ ·) := fun a b hab => by
        have := congrArg (M₀⁻¹ *ᵥ ·) hab
        rwa [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec,
          Matrix.nonsing_inv_mul M₀ (isUnit_iff_ne_zero.mpr hM₀_det), Matrix.one_mulVec, Matrix.one_mulVec] at this
      rw [Fintype.linearIndependent_iff]; intro c hc
      have hc' : c 0 • zq + c 1 • u₁ + c 2 • u₂ = 0 := hM_inj (by
        dsimp only
        rw [Matrix.mulVec_add, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
          Matrix.mulVec_smul, Matrix.mulVec_zero]
        simpa [Fin.sum_univ_three] using hc)
      have h0 := congrFun hc' 0; have h1 := congrFun hc' 1; have h2 := congrFun hc' 2
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, zq, u₁, u₂,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
        Matrix.tail_cons, mul_one, mul_zero, add_zero] at h0 h1 h2
      intro i; fin_cases i
      · exact h0
      · rw [h0, zero_mul, zero_add] at h1; exact h1
      · rw [h0, zero_mul, zero_add] at h2; exact h2
    have hLzq_ne : fderiv ℝ (fun x => MvPolynomial.eval x F) (M₀ *ᵥ zq) ≠ 0 := by
      intro h0
      have h1 := eval_linPullback_fderiv M₀ F zq ![0, 0, 0, 1]
      rw [h0, zero_apply, fderiv_eval_mvPoly_apply] at h1
      simp only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, zero_mul, one_mul, zero_add] at h1
      exact hG₀w_ne q hq h1
    have hdisc0 := hF_parab (M₀ *ᵥ zq) (M₀ *ᵥ u₁) (M₀ *ᵥ u₂)
      (by rw [← eval_linPullback]; exact hG₀_van q hq) hLzq_ne
      (by rw [← eval_linPullback_fderiv]; simpa [zq, u₁] using ht1.1)
      (by rw [← eval_linPullback_fderiv]; simpa [zq, u₂] using ht2.1) hli_u
    rw [← secondFundFormDisc_linPullback] at hdisc0
    dsimp [secondFundFormDisc] at hdisc0
    have hGw_ne : MvPolynomial.eval zq (MvPolynomial.pderiv 3 G₀) ≠ 0 := hG₀w_ne q hq
    have hu12 : u₁ + u₂ = ![0, 1, 1, 1 * hx₀ q + 1 * hy₀ q] := by
      ext i; fin_cases i <;> simp [u₁, u₂]
    have hq1 : 2 * quarticTaylorCoeff G₀ zq 2 u₁ + MvPolynomial.eval zq (MvPolynomial.pderiv 3 G₀) * hxx₀ q = 0 := by
      simpa [zq, u₁, hxx₀] using ht1.2.1
    have hq2 : 2 * quarticTaylorCoeff G₀ zq 2 u₂ + MvPolynomial.eval zq (MvPolynomial.pderiv 3 G₀) * hyy₀ q = 0 := by
      simpa [zq, u₂, hyy₀] using ht2.2.1
    have hq12 : 2 * quarticTaylorCoeff G₀ zq 2 (u₁ + u₂) +
        MvPolynomial.eval zq (MvPolynomial.pderiv 3 G₀) * (hxx₀ q + 2 * hxy₀ q + hyy₀ q) = 0 := by
      rw [hu12]; simpa [zq, hxx₀, hxy₀, hyy₀] using ht12.2.1
    have hA : 2 * quarticTaylorCoeff G₀ zq 2 u₁ =
        -(MvPolynomial.eval zq (MvPolynomial.pderiv 3 G₀) * hxx₀ q) := by linarith
    have hB : 2 * quarticTaylorCoeff G₀ zq 2 u₂ =
        -(MvPolynomial.eval zq (MvPolynomial.pderiv 3 G₀) * hyy₀ q) := by linarith
    have hC : quarticTaylorCoeff G₀ zq 2 (u₁ + u₂) - quarticTaylorCoeff G₀ zq 2 u₁ -
        quarticTaylorCoeff G₀ zq 2 u₂ =
        -(MvPolynomial.eval zq (MvPolynomial.pderiv 3 G₀) * hxy₀ q) := by linarith
    have hfac : (MvPolynomial.eval zq (MvPolynomial.pderiv 3 G₀)) ^ 2 * (hxx₀ q * hyy₀ q - (hxy₀ q) ^ 2) = 0 := by
      have h4 : (2 * quarticTaylorCoeff G₀ zq 2 u₁) * (2 * quarticTaylorCoeff G₀ zq 2 u₂) -
          (quarticTaylorCoeff G₀ zq 2 (u₁ + u₂) - quarticTaylorCoeff G₀ zq 2 u₁ -
            quarticTaylorCoeff G₀ zq 2 u₂) ^ 2 = 0 := by
        linear_combination 4 * hdisc0
      rw [hA, hB, hC] at h4; linear_combination h4
    exact (mul_eq_zero.mp hfac).resolve_left (pow_ne_zero 2 hGw_ne)
  -- 4. Non-flatness: there exists `q₀ ∈ B(0, r₀)` with `hxx₀ q₀ ≠ 0 ∨ hyy₀ q₀ ≠ 0`!
  have hex_curv : ∃ q₀ ∈ Metric.ball (0 : ℝ × ℝ) r₀, hxx₀ q₀ ≠ 0 ∨ hyy₀ q₀ ≠ 0 := by
    by_contra hflat; push Not at hflat
    have hhxy0 (q : ℝ × ℝ) (hq : q ∈ Metric.ball 0 r₀) : hxy₀ q = 0 := by
      have hp := hparab₀ q hq; rw [(hflat q hq).1, zero_mul, zero_sub, neg_eq_zero] at hp
      exact sq_eq_zero_iff.mp hp
    have hU0 : IsOpen (Metric.ball (0 : ℝ × ℝ) r₀) := Metric.isOpen_ball
    have hpart_cd (f : ℝ × ℝ → ℝ) (hf : ContDiffOn ℝ (⊤ : ℕ∞) f (Metric.ball 0 r₀)) (w : ℝ × ℝ) :
        ContDiffOn ℝ (⊤ : ℕ∞) (fun q => fderiv ℝ f q w) (Metric.ball 0 r₀) :=
      (ContinuousLinearMap.apply ℝ ℝ w).contDiff.comp_contDiffOn
        (hf.fderiv_of_isOpen hU0 (m := (⊤ : ℕ∞)) (by simp))
    have hhx₀_cd := hpart_cd h₀ hh₀_cd (1, 0)
    have hhy₀_cd := hpart_cd h₀ hh₀_cd (0, 1)
    have hconst_ball (f : ℝ × ℝ → ℝ) (hf : ContDiffOn ℝ (⊤ : ℕ∞) f (Metric.ball 0 r₀))
        (hfx : ∀ q ∈ Metric.ball 0 r₀, fderiv ℝ f q (1, 0) = 0)
        (hfy : ∀ q ∈ Metric.ball 0 r₀, fderiv ℝ f q (0, 1) = 0) :
        ∀ q ∈ Metric.ball 0 r₀, f q = f 0 := fun q hq => by
      let γ : ℝ → ℝ × ℝ := fun t => t • q
      have hseg (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : γ t ∈ Metric.ball 0 r₀ := by
        rw [Metric.mem_ball, dist_zero_right] at hq ⊢
        rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg ht.1]
        exact (mul_le_of_le_one_left (norm_nonneg q) ht.2).trans_lt hq
      have hfd (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : HasDerivAt (f ∘ γ) 0 t := by
        have hγ_d : HasDerivAt γ q t := by simpa using (hasDerivAt_id t).smul_const q
        have hf_d := ((hf.differentiableOn (by simp) (γ t) (hseg t ht)).differentiableAt
          (hU0.mem_nhds (hseg t ht))).hasFDerivAt
        have hc := hf_d.comp_hasDerivAt t hγ_d
        have hval : fderiv ℝ f (γ t) q = 0 := by
          rw [show q = q.1 • ((1 : ℝ), (0 : ℝ)) + q.2 • ((0 : ℝ), (1 : ℝ)) by ext <;> simp,
            map_add, map_smul, map_smul, hfx _ (hseg t ht), hfy _ (hseg t ht), smul_zero, smul_zero, add_zero]
        rwa [hval] at hc
      have hmono := monotoneOn_of_deriv_nonneg (convex_Icc (0 : ℝ) 1)
        (fun s hs => (hfd s hs).continuousAt.continuousWithinAt)
        (fun s hs => (hfd s (interior_subset hs)).differentiableAt.differentiableWithinAt)
        fun s hs => by rw [(hfd s (interior_subset hs)).deriv]
      have hanti := antitoneOn_of_deriv_nonpos (convex_Icc (0 : ℝ) 1)
        (fun s hs => (hfd s hs).continuousAt.continuousWithinAt)
        (fun s hs => (hfd s (interior_subset hs)).differentiableAt.differentiableWithinAt)
        fun s hs => by rw [(hfd s (interior_subset hs)).deriv]
      have h01 := le_antisymm (hanti ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩ zero_le_one)
        (hmono ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩ zero_le_one)
      simpa [γ] using h01
    have hhx₀_zero (q : ℝ × ℝ) (hq : q ∈ Metric.ball 0 r₀) : hx₀ q = 0 := by
      have h := hconst_ball hx₀ hhx₀_cd (fun p hp => (hflat p hp).1) hhxy0 q hq
      have h0 : hx₀ 0 = 0 := by change fderiv ℝ h₀ (0, 0) (1, 0) = 0; rw [hh₀_fd0]; simp
      rw [h, h0]
    have hhy₀_zero (q : ℝ × ℝ) (hq : q ∈ Metric.ball 0 r₀) : hy₀ q = 0 := by
      have h := hconst_ball hy₀ hhy₀_cd (fun p hp => by
        rw [clairaut_symm hU0 hh₀_cd hp]; exact hhxy0 p hp) (fun p hp => (hflat p hp).2) q hq
      have h0 : hy₀ 0 = 0 := by change fderiv ℝ h₀ (0, 0) (0, 1) = 0; rw [hh₀_fd0]; simp
      rw [h, h0]
    have hh₀_zero (q : ℝ × ℝ) (hq : q ∈ Metric.ball 0 r₀) : h₀ q = 0 := by
      have h := hconst_ball h₀ hh₀_cd hhx₀_zero hhy₀_zero q hq
      change h₀ q = h₀ (0, 0) at h; rw [h, hh₀_0]
    have hX3_zero : (MvPolynomial.X (3 : Fin 4) : MvPolynomial (Fin 4) ℝ) = 0 :=
      eq_zero_of_vanishes_on_graph_patch G₀ (MvPolynomial.X 3) hG₀_hom hG₀_irr (by decide : 1 < 4)
        (MvPolynomial.isHomogeneous_X ℝ 3) (by rw [hG₀_w]; exact one_ne_zero)
        h₀ 0 r₀ hr₀ hG₀_van fun p hp => by simp [hh₀_zero p hp]
    have h1 := congrArg (MvPolynomial.eval ![0, 0, 0, 1]) hX3_zero
    simp at h1
  -- 5. Recenter (and swap `x ↔ y` if needed) at `q₀` so `hyy 0 ≠ 0`, then shrink to `B(0, r)` where `hyy ≠ 0`!
  obtain ⟨q₀, hq₀_ball, hq₀_curv⟩ := hex_curv
  let swapXY : Bool := decide (hyy₀ q₀ = 0)
  let M₁_true : Matrix (Fin 4) (Fin 4) ℝ :=
    ![![1, 0, 0, 0], ![q₀.1, 0, 1, 0], ![q₀.2, 1, 0, 0], ![h₀ q₀, 0, 0, 1]]
  let M₁_false : Matrix (Fin 4) (Fin 4) ℝ :=
    ![![1, 0, 0, 0], ![q₀.1, 1, 0, 0], ![q₀.2, 0, 1, 0], ![h₀ q₀, 0, 0, 1]]
  let M₁ : Matrix (Fin 4) (Fin 4) ℝ := if swapXY then M₁_true else M₁_false
  have hM₁_det : M₁.det ≠ 0 := by
    dsimp [M₁]; split_ifs
    · have hdet : M₁_true.det = -1 := by
        rw [Matrix.det_succ_row_zero]
        simp [M₁_true, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix]
      rw [hdet]; norm_num
    · have htri : M₁_false.BlockTriangular OrderDual.toDual := by
        intro i j hij; rw [OrderDual.toDual_lt_toDual] at hij
        fin_cases i <;> fin_cases j <;> simp [M₁_false] at hij ⊢
      rw [Matrix.det_of_isLowerTriangular M₁_false htri, Fin.prod_univ_four]; simp [M₁_false]
  let coord : ℝ × ℝ → ℝ × ℝ := fun p =>
    if swapXY then (q₀.1 + p.2, q₀.2 + p.1) else (q₀.1 + p.1, q₀.2 + p.2)
  let h : ℝ × ℝ → ℝ := fun p => h₀ (coord p) - h₀ q₀
  have hh0 : h 0 = 0 := by dsimp [h, coord]; split_ifs <;> simp
  let r₁ : ℝ := r₀ - dist q₀ 0
  have hr₁ : 0 < r₁ := sub_pos.mpr (Metric.mem_ball.mp hq₀_ball)
  have hcoord_mem (p : ℝ × ℝ) (hp : p ∈ Metric.ball 0 r₁) : coord p ∈ Metric.ball 0 r₀ := by
    have hq_dist : dist q₀ 0 = max |q₀.1| |q₀.2| := by rw [Prod.dist_eq]; simp
    have hq1 : |q₀.1| ≤ dist q₀ 0 := by rw [hq_dist]; exact le_max_left _ _
    have hq2 : |q₀.2| ≤ dist q₀ 0 := by rw [hq_dist]; exact le_max_right _ _
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff] at hp ⊢
    simp only [Prod.fst_zero, Prod.snd_zero, Real.dist_eq, sub_zero] at hp ⊢
    dsimp [coord]; split_ifs
    · exact ⟨(abs_add_le _ _).trans_lt (by dsimp [r₁] at hp; linarith),
        (abs_add_le _ _).trans_lt (by dsimp [r₁] at hp; linarith)⟩
    · exact ⟨(abs_add_le _ _).trans_lt (by dsimp [r₁] at hp; linarith),
        (abs_add_le _ _).trans_lt (by dsimp [r₁] at hp; linarith)⟩
  have hcoord_cd : ContDiff ℝ (⊤ : ℕ∞) coord := by
    dsimp [coord]; split_ifs
    · exact (contDiff_const.add contDiff_snd).prodMk (contDiff_const.add contDiff_fst)
    · exact (contDiff_const.add contDiff_fst).prodMk (contDiff_const.add contDiff_snd)
  have hh_cd : ContDiffOn ℝ (⊤ : ℕ∞) h (Metric.ball 0 r₁) :=
    (hh₀_cd.comp hcoord_cd.contDiffOn hcoord_mem).sub contDiffOn_const
  have hM₁_vec (p : ℝ × ℝ) : M₁ *ᵥ ![1, p.1, p.2, h p] = ![1, (coord p).1, (coord p).2, h₀ (coord p)] := by
    ext i
    by_cases hsw : swapXY = true <;>
      simp only [M₁, M₁_true, M₁_false, coord, h, hsw, Bool.false_eq_true, ↓reduceIte] <;>
      (fin_cases i <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four])
  let M : Matrix (Fin 4) (Fin 4) ℝ := M₀ * M₁
  have hM_det : M.det ≠ 0 := by rw [Matrix.det_mul]; exact mul_ne_zero hM₀_det hM₁_det
  have hG_eq : linPullback M F = linPullback M₁ G₀ := by
    apply sub_eq_zero.mp; refine mvPoly_eq_zero_of_box' _ 0 1 one_pos fun x _ => ?_
    rw [map_sub, eval_linPullback, eval_linPullback, eval_linPullback, Matrix.mulVec_mulVec]; ring
  have hG_van (p : ℝ × ℝ) (hp : p ∈ Metric.ball 0 r₁) :
      MvPolynomial.eval ![1, p.1, p.2, h p] (linPullback M F) = 0 := by
    rw [hG_eq, eval_linPullback, hM₁_vec]; exact hG₀_van (coord p) (hcoord_mem p hp)
  have hGw_ne (p : ℝ × ℝ) (hp : p ∈ Metric.ball 0 r₁) :
      MvPolynomial.eval ![1, p.1, p.2, h p] (MvPolynomial.pderiv 3 (linPullback M F)) ≠ 0 := by
    rw [hG_eq, pderiv_linPullback_eval, hM₁_vec]
    have hcol3 : ∀ a : Fin 4, M₁ a 3 = if a = 3 then 1 else 0 := fun a => by
      by_cases hsw : swapXY = true <;>
        simp only [M₁, M₁_true, M₁_false, hsw, Bool.false_eq_true, ↓reduceIte] <;> fin_cases a <;> simp
    simp only [hcol3, Fin.sum_univ_four, show (0 : Fin 4) ≠ 3 by decide, show (1 : Fin 4) ≠ 3 by decide,
      show (2 : Fin 4) ≠ 3 by decide, ↓reduceIte, mul_zero, mul_one, zero_add]
    exact hG₀w_ne (coord p) (hcoord_mem p hp)
  -- Relate second derivatives of `h` to `h₀` at `coord p`!
  have hcoord_fd (p : ℝ × ℝ) : HasFDerivAt coord
      (if swapXY then ContinuousLinearMap.prod (ContinuousLinearMap.snd ℝ ℝ ℝ) (ContinuousLinearMap.fst ℝ ℝ ℝ)
       else ContinuousLinearMap.id ℝ (ℝ × ℝ)) p := by
    dsimp [coord]; split_ifs
    · have h1 : HasFDerivAt (fun x : ℝ × ℝ => q₀.1 + x.2) (ContinuousLinearMap.snd ℝ ℝ ℝ) p :=
        (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.const_add q₀.1
      have h2 : HasFDerivAt (fun x : ℝ × ℝ => q₀.2 + x.1) (ContinuousLinearMap.fst ℝ ℝ ℝ) p :=
        (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.const_add q₀.2
      exact h1.prodMk h2
    · have h1 : HasFDerivAt (fun x : ℝ × ℝ => q₀.1 + x.1) (ContinuousLinearMap.fst ℝ ℝ ℝ) p :=
        (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt.const_add q₀.1
      have h2 : HasFDerivAt (fun x : ℝ × ℝ => q₀.2 + x.2) (ContinuousLinearMap.snd ℝ ℝ ℝ) p :=
        (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.const_add q₀.2
      convert h1.prodMk h2 using 1
      apply ContinuousLinearMap.ext; rintro ⟨a, b⟩; rfl
  have hh_derivs (p : ℝ × ℝ) (hp : p ∈ Metric.ball 0 r₁) :
      (fderiv ℝ h p (1, 0) = if swapXY then hy₀ (coord p) else hx₀ (coord p)) ∧
      (fderiv ℝ h p (0, 1) = if swapXY then hx₀ (coord p) else hy₀ (coord p)) := by
    have hf0 := ((hh₀_cd.differentiableOn (by simp) (coord p) (hcoord_mem p hp)).differentiableAt
      (Metric.isOpen_ball.mem_nhds (hcoord_mem p hp))).hasFDerivAt
    have hc := (hf0.comp p (hcoord_fd p)).sub_const (h₀ q₀)
    have hfd : fderiv ℝ h p = _ := hc.fderiv
    constructor <;> (rw [hfd]; split_ifs <;> simp [hx₀, hy₀])
  let hx : ℝ × ℝ → ℝ := fun q => fderiv ℝ h q (1, 0)
  let hy : ℝ × ℝ → ℝ := fun q => fderiv ℝ h q (0, 1)
  have hh_2nd (p : ℝ × ℝ) (hp : p ∈ Metric.ball 0 r₁) :
      (fderiv ℝ hx p (1, 0) = if swapXY then hyy₀ (coord p) else hxx₀ (coord p)) ∧
      (fderiv ℝ hx p (0, 1) = hxy₀ (coord p)) ∧
      (fderiv ℝ hy p (0, 1) = if swapXY then hxx₀ (coord p) else hyy₀ (coord p)) := by
    have hU0 : IsOpen (Metric.ball (0 : ℝ × ℝ) r₀) := Metric.isOpen_ball
    have hhx₀_cd : ContDiffOn ℝ (⊤ : ℕ∞) hx₀ (Metric.ball 0 r₀) :=
      (ContinuousLinearMap.apply ℝ ℝ ((1 : ℝ), (0 : ℝ))).contDiff.comp_contDiffOn
        (hh₀_cd.fderiv_of_isOpen hU0 (m := (⊤ : ℕ∞)) (by simp))
    have hhy₀_cd : ContDiffOn ℝ (⊤ : ℕ∞) hy₀ (Metric.ball 0 r₀) :=
      (ContinuousLinearMap.apply ℝ ℝ ((0 : ℝ), (1 : ℝ))).contDiff.comp_contDiffOn
        (hh₀_cd.fderiv_of_isOpen hU0 (m := (⊤ : ℕ∞)) (by simp))
    have hfeq_x : hx =ᶠ[𝓝 p] fun q => if swapXY then hy₀ (coord q) else hx₀ (coord q) :=
      Filter.mem_of_superset (Metric.isOpen_ball.mem_nhds hp) fun q hq => (hh_derivs q hq).1
    have hfeq_y : hy =ᶠ[𝓝 p] fun q => if swapXY then hx₀ (coord q) else hy₀ (coord q) :=
      Filter.mem_of_superset (Metric.isOpen_ball.mem_nhds hp) fun q hq => (hh_derivs q hq).2
    have hcp := hcoord_mem p hp
    have hdx₀ := ((hhx₀_cd.differentiableOn (by simp) (coord p) hcp).differentiableAt (hU0.mem_nhds hcp)).hasFDerivAt
    have hdy₀ := ((hhy₀_cd.differentiableOn (by simp) (coord p) hcp).differentiableAt (hU0.mem_nhds hcp)).hasFDerivAt
    rw [Filter.EventuallyEq.fderiv_eq hfeq_x, Filter.EventuallyEq.fderiv_eq hfeq_y]
    by_cases hsw : swapXY = true
    · simp only [hsw, ↓reduceIte]
      have hc1 := (hdy₀.comp p (by simpa [hsw] using hcoord_fd p)).fderiv
      have hc2 := (hdx₀.comp p (by simpa [hsw] using hcoord_fd p)).fderiv
      dsimp only [Function.comp_def] at hc1 hc2
      rw [hc1, hc2]
      refine ⟨by simp [hyy₀], ?_, by simp [hxx₀]⟩
      change fderiv ℝ hy₀ (coord p) (1, 0) = hxy₀ (coord p)
      exact clairaut_symm hU0 hh₀_cd hcp
    · simp only [hsw, Bool.false_eq_true, ↓reduceIte]
      have hc1 := (hdx₀.comp p (by simpa [hsw] using hcoord_fd p)).fderiv
      have hc2 := (hdy₀.comp p (by simpa [hsw] using hcoord_fd p)).fderiv
      dsimp only [Function.comp_def] at hc1 hc2
      rw [hc1, hc2]
      exact ⟨by simp [hxx₀], by simp [hxy₀], by simp [hyy₀]⟩
  have hhyy_0_ne : fderiv ℝ hy 0 (0, 1) ≠ 0 := by
    have h2 := (hh_2nd 0 (Metric.mem_ball_self hr₁)).2.2
    have hco : coord 0 = q₀ := by dsimp [coord]; split_ifs <;> ext <;> simp
    rw [h2, hco]
    dsimp [swapXY]; split_ifs with h0
    · exact hq₀_curv.resolve_right (not_not.mpr (decide_eq_true_eq.mp h0))
    · intro hEq; exact h0 (decide_eq_true hEq)
  have hhyy_cd : ContDiffOn ℝ (⊤ : ℕ∞) (fun q => fderiv ℝ hy q (0, 1)) (Metric.ball 0 r₁) := by
    have hU1 : IsOpen (Metric.ball (0 : ℝ × ℝ) r₁) := Metric.isOpen_ball
    have hhy_cd : ContDiffOn ℝ (⊤ : ℕ∞) hy (Metric.ball 0 r₁) :=
      (ContinuousLinearMap.apply ℝ ℝ ((0 : ℝ), (1 : ℝ))).contDiff.comp_contDiffOn
        (hh_cd.fderiv_of_isOpen hU1 (m := (⊤ : ℕ∞)) (by simp))
    exact (ContinuousLinearMap.apply ℝ ℝ ((0 : ℝ), (1 : ℝ))).contDiff.comp_contDiffOn
      (hhy_cd.fderiv_of_isOpen hU1 (m := (⊤ : ℕ∞)) (by simp))
  have hev : ∀ᶠ q in 𝓝 (0 : ℝ × ℝ), q ∈ Metric.ball 0 r₁ ∧ fderiv ℝ hy q (0, 1) ≠ 0 :=
    Filter.Eventually.and (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self hr₁))
      ((hhyy_cd.continuousOn.continuousAt (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self hr₁))).tendsto.eventually
        (isOpen_ne.mem_nhds hhyy_0_ne))
  obtain ⟨r, hr, hball⟩ := Metric.eventually_nhds_iff.mp hev
  have hsub : Metric.ball (0 : ℝ × ℝ) r ⊆ Metric.ball (0 : ℝ × ℝ) r₁ := fun p hp => (hball hp).1
  refine ⟨M, r, h, hM_det, hr, hh_cd.mono hsub, hh0, fun p hp => hG_van p (hsub hp),
    fun p hp => hGw_ne p (hsub hp), fun p hp => ?_⟩
  have h2 := hh_2nd p (hsub hp)
  have hp0 := hparab₀ (coord p) (hcoord_mem p (hsub hp))
  refine ⟨?_, (hball hp).2⟩
  change fderiv ℝ hx p (1, 0) * fderiv ℝ hy p (0, 1) - (fderiv ℝ hx p (0, 1)) ^ 2 = 0
  rw [h2.1, h2.2.1, h2.2.2]
  split_ifs <;> linarith

/-- Non-conicality transfer via the 2D local diffeomorphism `Ψ(s, t) = (t, yFun s + t * m(0, yFun s))`. -/
private lemma parabolic_ruling_nonconical_H
    (G : MvPolynomial (Fin 4) ℝ) (hG_hom : G.IsHomogeneous 4) (hG_irr : Irreducible G)
    (hG_notcone : ∀ v : Space, v ≠ 0 →
      ∃ (x : Space) (s : ℝ), MvPolynomial.eval (x + s • v) G ≠ MvPolynomial.eval x G)
    {r : ℝ} {h : ℝ × ℝ → ℝ} (hr : 0 < r) (hh0 : h 0 = 0)
    (hG_van : ∀ p ∈ Metric.ball 0 r, MvPolynomial.eval ![1, p.1, p.2, h p] G = 0)
    (hGw_ne : ∀ p ∈ Metric.ball 0 r, MvPolynomial.eval ![1, p.1, p.2, h p] (MvPolynomial.pderiv 3 G) ≠ 0)
    {I : Set ℝ} (hI : IsOpen I) {yFun : ℝ → ℝ} (hyFun_cd : ContDiffOn ℝ (⊤ : ℕ∞) yFun I)
    (hy_in_U : ∀ s ∈ I, ((0 : ℝ), yFun s) ∈ Metric.ball 0 r)
    (hy'_ne : ∀ s ∈ I, deriv yFun s ≠ 0)
    (hhy_s : ∀ s ∈ I, fderiv ℝ h (0, yFun s) (0, 1) = -s)
    {m : ℝ × ℝ → ℝ} (hm_cd : ContDiffOn ℝ (⊤ : ℕ∞) m (Metric.ball 0 r))
    (hruling : ∀ {q : ℝ × ℝ} {a b : ℝ}, a ≤ 0 → 0 ≤ b →
      (∀ t ∈ Icc a b, (q.1 + t, q.2 + t * m q) ∈ Metric.ball 0 r) →
      ∀ t ∈ Icc a b,
        let qt : ℝ × ℝ := (q.1 + t, q.2 + t * m q)
        fderiv ℝ h qt (1, 0) = fderiv ℝ h q (1, 0) ∧
        fderiv ℝ h qt (0, 1) = fderiv ℝ h q (0, 1) ∧
        h qt = h q + t * (fderiv ℝ h q (1, 0) + m q * fderiv ℝ h q (0, 1)))
    (hgrad_graph : ∀ q ∈ Metric.ball 0 r, ∀ v : Space,
      fderiv ℝ (fun x => MvPolynomial.eval x G) ![1, q.1, q.2, h q] v =
        MvPolynomial.eval ![1, q.1, q.2, h q] (MvPolynomial.pderiv 3 G) *
          (v ⬝ᵥ ![q.1 * fderiv ℝ h q (1, 0) + q.2 * fderiv ℝ h q (0, 1) - h q,
            -fderiv ℝ h q (1, 0), -fderiv ℝ h q (0, 1), 1]))
    {a' b' : ℝ} (hsub : Ioo a' b' ⊆ I) (hab : a' < b')
    (v : Space) (hv : v ≠ 0)
    (hvan : ∀ s ∈ Ioo a' b',
      v ⬝ᵥ ![-h (0, yFun s) - s * yFun s, -fderiv ℝ h (0, yFun s) (1, 0), s, 1] = 0) : False := by
  let U : Set (ℝ × ℝ) := Metric.ball 0 r
  have hU : IsOpen U := Metric.isOpen_ball
  let s₁ : ℝ := (a' + b') / 2
  have hs₁_in : s₁ ∈ Ioo a' b' := ⟨by dsimp [s₁]; linarith, by dsimp [s₁]; linarith⟩
  have hs₁_I : s₁ ∈ I := hsub hs₁_in
  let Ψ : ℝ × ℝ → ℝ × ℝ := fun p => (p.2, yFun p.1 + p.2 * m (0, yFun p.1))
  let q₁ : ℝ × ℝ := (0, yFun s₁)
  have hΨ0 : Ψ (s₁, 0) = q₁ := by simp [Ψ, q₁]
  have hy_fst_cd : ContDiffOn ℝ (⊤ : ℕ∞) (fun p : ℝ × ℝ => yFun p.1) (I ×ˢ Set.univ) :=
    hyFun_cd.comp (contDiffOn_fst (s := I ×ˢ Set.univ)) fun p hp => hp.1
  have hm_fst_cd : ContDiffOn ℝ (⊤ : ℕ∞) (fun p : ℝ × ℝ => m (0, yFun p.1)) (I ×ˢ Set.univ) :=
    hm_cd.comp (contDiffOn_const.prodMk hy_fst_cd) fun p hp => hy_in_U p.1 hp.1
  have hΨ_cd : ContDiffOn ℝ (⊤ : ℕ∞) Ψ (I ×ˢ Set.univ) :=
    (contDiffOn_snd (s := I ×ˢ Set.univ)).prodMk (hy_fst_cd.add ((contDiffOn_snd (s := I ×ˢ Set.univ)).mul hm_fst_cd))
  have hΨ_mem : (s₁, (0 : ℝ)) ∈ I ×ˢ (Set.univ : Set ℝ) := ⟨hs₁_I, trivial⟩
  have hΨ_open : IsOpen (I ×ˢ (Set.univ : Set ℝ)) := hI.prod isOpen_univ
  let m₁ : ℝ := m (0, yFun s₁)
  let y'₁ : ℝ := deriv yFun s₁
  have hy'₁_ne : y'₁ ≠ 0 := hy'_ne s₁ hs₁_I
  let LΨ : (ℝ × ℝ) ≃L[ℝ] (ℝ × ℝ) :=
    { toFun := fun p => (p.2, y'₁ * p.1 + m₁ * p.2)
      invFun := fun q => ((q.2 - m₁ * q.1) / y'₁, q.1)
      left_inv := fun ⟨x, y⟩ => by ext <;> [field_simp [hy'₁_ne]; rfl]; ring
      right_inv := fun ⟨x, y⟩ => by ext <;> [rfl; (field_simp [hy'₁_ne]; ring)]
      map_add' := fun _ _ => by ext <;> simp; ring
      map_smul' := fun _ _ => by ext <;> simp; ring
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  have hΨ_fd : HasFDerivAt Ψ (LΨ : (ℝ × ℝ) →L[ℝ] (ℝ × ℝ)) (s₁, 0) := by
    have hy_fd : HasFDerivAt (fun p : ℝ × ℝ => yFun p.1)
        (y'₁ • ContinuousLinearMap.fst ℝ ℝ ℝ) (s₁, 0) := by
      have h1 : HasDerivAt yFun y'₁ s₁ :=
        ((hyFun_cd.differentiableOn (by simp) s₁ hs₁_I).differentiableAt (hI.mem_nhds hs₁_I)).hasDerivAt
      have h2 := h1.hasFDerivAt.comp (s₁, (0 : ℝ)) (ContinuousLinearMap.fst ℝ ℝ ℝ).hasFDerivAt
      change HasFDerivAt (fun p : ℝ × ℝ => yFun p.1) _ (s₁, 0) at h2
      convert h2 using 1
      apply ContinuousLinearMap.ext; rintro ⟨dx, dy⟩; simp [mul_comm]
    have hm_fd : HasFDerivAt (fun p : ℝ × ℝ => p.2 * m (0, yFun p.1))
        (m₁ • ContinuousLinearMap.snd ℝ ℝ ℝ) (s₁, 0) := by
      have hm_da : DifferentiableAt ℝ (fun p : ℝ × ℝ => m (0, yFun p.1)) (s₁, 0) :=
        (hm_fst_cd.differentiableOn (by simp) (s₁, 0) hΨ_mem).differentiableAt (hΨ_open.mem_nhds hΨ_mem)
      have hmul := (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.mul hm_da.hasFDerivAt
      change HasFDerivAt (fun p : ℝ × ℝ => p.2 * m (0, yFun p.1)) _ (s₁, 0) at hmul
      convert hmul using 1
      apply ContinuousLinearMap.ext; rintro ⟨dx, dy⟩; simp [m₁, mul_comm]
    have hprod := (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.prodMk (hy_fd.add hm_fd)
    change HasFDerivAt Ψ _ (s₁, 0) at hprod
    convert hprod using 1
    apply ContinuousLinearMap.ext; rintro ⟨dx, dy⟩; simp [LΨ]
  have hsf : HasStrictFDerivAt Ψ (LΨ : (ℝ × ℝ) →L[ℝ] (ℝ × ℝ)) (s₁, 0) :=
    (hΨ_cd.contDiffAt (hΨ_open.mem_nhds hΨ_mem)).hasStrictFDerivAt hΨ_fd (by simp)
  let e := hsf.toOpenPartialHomeomorph Ψ
  have hq₁_tgt : q₁ ∈ e.target := by rw [← hΨ0]; exact hsf.image_mem_toOpenPartialHomeomorph_target
  have he_symm0 : e.symm q₁ = (s₁, 0) := by rw [← hΨ0]; exact e.left_inv hsf.mem_toOpenPartialHomeomorph_source
  have hsymm_ca : ContinuousAt e.symm q₁ := e.continuousOn_symm.continuousAt (e.open_target.mem_nhds hq₁_tgt)
  have hdist_q₁ : dist q₁ 0 < r := Metric.mem_ball.mp (hy_in_U s₁ hs₁_I)
  let ρ₀ : ℝ := (r - dist q₁ 0) / 4
  have hρ₀ : 0 < ρ₀ := by dsimp [ρ₀]; linarith
  have hm_ca : ContinuousAt (fun s => m (0, yFun s)) s₁ :=
    (hm_cd.comp (contDiffOn_const.prodMk hyFun_cd) hy_in_U).continuousOn.continuousAt (hI.mem_nhds hs₁_I)
  have hev_s : ∀ᶠ s in 𝓝 s₁, s ∈ Ioo a' b' ∧ |yFun s - yFun s₁| < ρ₀ ∧ |m (0, yFun s)| < |m₁| + 1 := by
    have h1 : ∀ᶠ s in 𝓝 s₁, s ∈ Ioo a' b' := isOpen_Ioo.mem_nhds hs₁_in
    have h2 : ∀ᶠ s in 𝓝 s₁, |yFun s - yFun s₁| < ρ₀ :=
      ((hyFun_cd.continuousOn.continuousAt (hI.mem_nhds hs₁_I)).tendsto.eventually
        (Metric.ball_mem_nhds (yFun s₁) hρ₀)).mono fun s hs => by simpa [Metric.mem_ball, Real.dist_eq] using hs
    have h3 : ∀ᶠ s in 𝓝 s₁, |m (0, yFun s)| < |m₁| + 1 :=
      (hm_ca.tendsto.eventually (Metric.ball_mem_nhds m₁ one_pos)).mono fun s hs => by
        rw [Real.dist_eq] at hs; linarith [abs_sub_abs_le_abs_sub (m (0, yFun s)) m₁]
    exact h1.and (h2.and h3)
  let tMax : ℝ := ρ₀ / (|m₁| + 2)
  have htMax : 0 < tMax := div_pos hρ₀ (by positivity)
  have hev_q : ∀ᶠ q in 𝓝 q₁, q ∈ U ∧ q ∈ e.target ∧
      (e.symm q).1 ∈ Ioo a' b' ∧ |yFun (e.symm q).1 - yFun s₁| < ρ₀ ∧
      |m (0, yFun (e.symm q).1)| < |m₁| + 1 ∧ |(e.symm q).2| < tMax := by
    have h1 : ∀ᶠ q in 𝓝 q₁, q ∈ U := hU.mem_nhds (hy_in_U s₁ hs₁_I)
    have h2 : ∀ᶠ q in 𝓝 q₁, q ∈ e.target := e.open_target.mem_nhds hq₁_tgt
    have h3 : ∀ᶠ q in 𝓝 q₁, (e.symm q).1 ∈ Ioo a' b' ∧ |yFun (e.symm q).1 - yFun s₁| < ρ₀ ∧
        |m (0, yFun (e.symm q).1)| < |m₁| + 1 :=
      (continuousAt_fst.comp hsymm_ca).tendsto.eventually
        (by change ∀ᶠ s in 𝓝 (e.symm q₁).1, _; rw [he_symm0]; exact hev_s)
    have h4 : ∀ᶠ q in 𝓝 q₁, |(e.symm q).2| < tMax :=
      ((continuousAt_snd.comp hsymm_ca).tendsto.eventually
        (by change ∀ᶠ t in 𝓝 (e.symm q₁).2, _; rw [he_symm0]; exact Metric.ball_mem_nhds (0 : ℝ) htMax)).mono
          fun q hq => by simpa [Metric.mem_ball, Real.dist_eq] using hq
    filter_upwards [h1, h2, h3, h4] with q hq1 hq2 hq3 hq4
    exact ⟨hq1, hq2, hq3.1, hq3.2.1, hq3.2.2, hq4⟩
  obtain ⟨ρ, hρ, hball_q⟩ := Metric.eventually_nhds_iff.mp hev_q
  have hGw0 : MvPolynomial.eval ![1, 0, 0, 0] (MvPolynomial.pderiv 3 G) ≠ 0 := by
    simpa [hh0] using hGw_ne 0 (Metric.mem_ball_self hr)
  refine not_vanish_dirDeriv_on_graph_patch G hG_hom hG_irr hG_notcone hGw0 h q₁ ρ hρ
    (fun q hq => hG_van q (hball_q hq).1) v hv fun q hq => ?_
  have hb := hball_q hq
  let s := (e.symm q).1
  let t := (e.symm q).2
  have hq_eq : Ψ (s, t) = q := e.right_inv hb.2.1
  have hs_in : s ∈ Ioo a' b' := hb.2.2.1
  have hs_I : s ∈ I := hsub hs_in
  have hseg_q : ∀ τ ∈ Icc (-tMax) tMax, ((0 : ℝ) + τ, yFun s + τ * m (0, yFun s)) ∈ U := fun τ hτ => by
    rw [zero_add, Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    simp only [Prod.fst_zero, Prod.snd_zero, Real.dist_eq, sub_zero]
    have hτ_abs : |τ| ≤ tMax := abs_le.mpr hτ
    have htm : |τ * m (0, yFun s)| < ρ₀ := by
      rw [abs_mul]
      have h1 : |τ| * |m (0, yFun s)| ≤ tMax * (|m₁| + 1) :=
        mul_le_mul hτ_abs hb.2.2.2.2.1.le (abs_nonneg _) htMax.le
      have h2 : tMax * (|m₁| + 1) < ρ₀ := by
        dsimp [tMax]
        have hpos : 0 < |m₁| + 2 := by positivity
        rw [div_mul_eq_mul_div, div_lt_iff₀ hpos]; nlinarith [hρ₀]
      exact h1.trans_lt h2
    have hys_bd : |yFun s₁| ≤ dist q₁ 0 := by simp [q₁]
    have ht_lt_r : |τ| < r := by
      have h1 : tMax ≤ ρ₀ := by
        dsimp [tMax]; exact div_le_self hρ₀.le (by linarith [abs_nonneg m₁])
      dsimp [ρ₀] at h1; linarith [dist_nonneg (x := q₁) (y := 0)]
    refine ⟨ht_lt_r, ?_⟩
    have htri : |yFun s + τ * m (0, yFun s)| ≤ |yFun s₁| + |yFun s - yFun s₁| + |τ * m (0, yFun s)| := by
      have : yFun s + τ * m (0, yFun s) = yFun s₁ + (yFun s - yFun s₁) + τ * m (0, yFun s) := by ring
      rw [this]; exact (abs_add_le _ _).trans (by linarith [abs_add_le (yFun s₁) (yFun s - yFun s₁)])
    dsimp [ρ₀] at *; linarith [hb.2.2.2.1]
  have hru := hruling (q := (0, yFun s)) (show -tMax ≤ 0 by linarith) (show 0 ≤ tMax by linarith) hseg_q
    t ⟨by linarith [(abs_lt.mp hb.2.2.2.2.2).1], by linarith [(abs_lt.mp hb.2.2.2.2.2).2]⟩
  have hq_pair : ((0 : ℝ) + t, yFun s + t * m (0, yFun s)) = q := by simpa [Ψ] using hq_eq
  rw [hq_pair] at hru
  rw [hgrad_graph q hb.1 v]
  have hH_eq : (![q.1 * fderiv ℝ h q (1, 0) + q.2 * fderiv ℝ h q (0, 1) - h q,
      -fderiv ℝ h q (1, 0), -fderiv ℝ h q (0, 1), 1] : Space) =
      ![-h (0, yFun s) - s * yFun s, -fderiv ℝ h (0, yFun s) (1, 0), s, 1] := by
    have hq1_e : q.1 = t := (congrArg Prod.fst hq_eq).symm
    have hq2_e : q.2 = yFun s + t * m (0, yFun s) := (congrArg Prod.snd hq_eq).symm
    ext i; fin_cases i
    · change q.1 * fderiv ℝ h q (1, 0) + q.2 * fderiv ℝ h q (0, 1) - h q = -h (0, yFun s) - s * yFun s
      rw [hq1_e, hq2_e, hru.1, hru.2.1, hru.2.2, hhy_s s hs_I]; ring
    · change -fderiv ℝ h q (1, 0) = -fderiv ℝ h (0, yFun s) (1, 0); rw [hru.1]
    · change -fderiv ℝ h q (0, 1) = s; rw [hru.2.1, hhy_s s hs_I]; ring
    · rfl
  rw [hH_eq, hvan s hs_in, mul_zero]

/-- Characteristics (rulings) and graph-gradient identity on a smooth parabolic graph patch. -/
private lemma parabolic_graph_characteristics
    (G : MvPolynomial (Fin 4) ℝ) (hG_hom : G.IsHomogeneous 4)
    {r : ℝ} {h : ℝ × ℝ → ℝ} (hh_cd : ContDiffOn ℝ (⊤ : ℕ∞) h (Metric.ball 0 r))
    (hG_van : ∀ p ∈ Metric.ball 0 r, MvPolynomial.eval ![1, p.1, p.2, h p] G = 0)
    (hparab : ∀ p ∈ Metric.ball 0 r,
      let hx := fun q => fderiv ℝ h q (1, 0)
      let hy := fun q => fderiv ℝ h q (0, 1)
      fderiv ℝ hx p (1, 0) * fderiv ℝ hy p (0, 1) - (fderiv ℝ hx p (0, 1)) ^ 2 = 0 ∧
      fderiv ℝ hy p (0, 1) ≠ 0) :
    let m : ℝ × ℝ → ℝ := fun q =>
      -(fderiv ℝ (fun p => fderiv ℝ h p (1, 0)) q (0, 1)) /
        (fderiv ℝ (fun p => fderiv ℝ h p (0, 1)) q (0, 1))
    ContDiffOn ℝ (⊤ : ℕ∞) m (Metric.ball 0 r) ∧
    (∀ {q : ℝ × ℝ} {a b : ℝ}, a ≤ 0 → 0 ≤ b →
      (∀ t ∈ Icc a b, (q.1 + t, q.2 + t * m q) ∈ Metric.ball 0 r) →
      ∀ t ∈ Icc a b,
        let qt : ℝ × ℝ := (q.1 + t, q.2 + t * m q)
        fderiv ℝ h qt (1, 0) = fderiv ℝ h q (1, 0) ∧
        fderiv ℝ h qt (0, 1) = fderiv ℝ h q (0, 1) ∧
        h qt = h q + t * (fderiv ℝ h q (1, 0) + m q * fderiv ℝ h q (0, 1))) ∧
    (∀ q ∈ Metric.ball 0 r, ∀ v : Space,
      fderiv ℝ (fun x => MvPolynomial.eval x G) ![1, q.1, q.2, h q] v =
        MvPolynomial.eval ![1, q.1, q.2, h q] (MvPolynomial.pderiv 3 G) *
          (v ⬝ᵥ ![q.1 * fderiv ℝ h q (1, 0) + q.2 * fderiv ℝ h q (0, 1) - h q,
            -fderiv ℝ h q (1, 0), -fderiv ℝ h q (0, 1), 1])) := by
  let U : Set (ℝ × ℝ) := Metric.ball 0 r
  have hU : IsOpen U := Metric.isOpen_ball
  let hx : ℝ × ℝ → ℝ := fun q => fderiv ℝ h q (1, 0)
  let hy : ℝ × ℝ → ℝ := fun q => fderiv ℝ h q (0, 1)
  let hxx : ℝ × ℝ → ℝ := fun q => fderiv ℝ hx q (1, 0)
  let hxy : ℝ × ℝ → ℝ := fun q => fderiv ℝ hx q (0, 1)
  let hyy : ℝ × ℝ → ℝ := fun q => fderiv ℝ hy q (0, 1)
  have hpart_cd (f : ℝ × ℝ → ℝ) (hf : ContDiffOn ℝ (⊤ : ℕ∞) f U) (w : ℝ × ℝ) :
      ContDiffOn ℝ (⊤ : ℕ∞) (fun q => fderiv ℝ f q w) U :=
    (ContinuousLinearMap.apply ℝ ℝ w).contDiff.comp_contDiffOn
      (hf.fderiv_of_isOpen hU (m := (⊤ : ℕ∞)) (by simp))
  have hhx_cd := hpart_cd h hh_cd (1, 0)
  have hhy_cd := hpart_cd h hh_cd (0, 1)
  have hhxx_cd := hpart_cd hx hhx_cd (1, 0)
  have hhxy_cd := hpart_cd hx hhx_cd (0, 1)
  have hhyy_cd := hpart_cd hy hhy_cd (0, 1)
  let m : ℝ × ℝ → ℝ := fun q => -hxy q / hyy q
  have hm_cd : ContDiffOn ℝ (⊤ : ℕ∞) m U :=
    hhxy_cd.neg.div hhyy_cd fun q hq => (hparab q hq).2
  have hm_eq1 (q : ℝ × ℝ) (hq : q ∈ U) : hxy q + m q * hyy q = 0 := by
    have hyn : hyy q ≠ 0 := (hparab q hq).2; dsimp [m]; field_simp [hyn]; ring
  have hm_eq2 (q : ℝ × ℝ) (hq : q ∈ U) : hxx q + m q * hxy q = 0 := by
    have hyn : hyy q ≠ 0 := (hparab q hq).2
    have hp : hxx q * hyy q - (hxy q) ^ 2 = 0 := (hparab q hq).1
    dsimp [m]; field_simp [hyn]; linarith
  have hm_burg (q : ℝ × ℝ) (hq : q ∈ U) : fderiv ℝ m q (1, m q) = 0 := by
    have hfd_at (f : ℝ × ℝ → ℝ) (hf : ContDiffOn ℝ (⊤ : ℕ∞) f U) : HasFDerivAt f (fderiv ℝ f q) q :=
      ((hf.differentiableOn (by simp) q hq).differentiableAt (hU.mem_nhds hq)).hasFDerivAt
    have hf1_0 : fderiv ℝ (fun p => hxy p + m p * hyy p) q = 0 := by
      have heq : (fun p => hxy p + m p * hyy p) =ᶠ[𝓝 q] 0 :=
        Filter.mem_of_superset (hU.mem_nhds hq) fun p hp => hm_eq1 p hp
      rw [Filter.EventuallyEq.fderiv_eq heq]; simp
    have hf2_0 : fderiv ℝ (fun p => hxx p + m p * hxy p) q = 0 := by
      have heq : (fun p => hxx p + m p * hxy p) =ᶠ[𝓝 q] 0 :=
        Filter.mem_of_superset (hU.mem_nhds hq) fun p hp => hm_eq2 p hp
      rw [Filter.EventuallyEq.fderiv_eq heq]; simp
    have hd1 := ((hfd_at hxy hhxy_cd).add ((hfd_at m hm_cd).mul (hfd_at hyy hhyy_cd))).fderiv.symm.trans hf1_0
    have hd2 := ((hfd_at hxx hhxx_cd).add ((hfd_at m hm_cd).mul (hfd_at hxy hhxy_cd))).fderiv.symm.trans hf2_0
    have e1 := congrArg (fun L : ℝ × ℝ →L[ℝ] ℝ => L (1, 0)) hd1
    have e2 := congrArg (fun L : ℝ × ℝ →L[ℝ] ℝ => L (0, 1)) hd2
    simp only [add_apply, smul_apply, zero_apply, smul_eq_mul] at e1 e2
    have hs1 : fderiv ℝ hxy q (1, 0) = fderiv ℝ hxx q (0, 1) := clairaut_symm hU hhx_cd hq
    have hs2 : fderiv ℝ hyy q (1, 0) = fderiv ℝ hxy q (0, 1) := by
      have heq : (fun p => fderiv ℝ hy p (1, 0)) =ᶠ[𝓝 q] hxy :=
        Filter.mem_of_superset (hU.mem_nhds hq) fun p hp => clairaut_symm hU hh_cd hp
      change fderiv ℝ (fun p => fderiv ℝ hy p (0, 1)) q (1, 0) = fderiv ℝ hxy q (0, 1)
      rw [clairaut_symm hU hhy_cd hq, Filter.EventuallyEq.fderiv_eq heq]
    have hlin : fderiv ℝ m q (1, m q) = fderiv ℝ m q (1, 0) + m q * fderiv ℝ m q (0, 1) := by
      rw [show ((1 : ℝ), m q) = ((1 : ℝ), (0 : ℝ)) + m q • ((0 : ℝ), (1 : ℝ)) by ext <;> simp,
        map_add, map_smul, smul_eq_mul]
    have hmul : hyy q * fderiv ℝ m q (1, m q) = 0 := by
      rw [hs1, hs2] at e1; rw [hlin]
      linear_combination e1 - e2 + fderiv ℝ m q (0, 1) * hm_eq1 q hq
    exact (mul_eq_zero.mp hmul).resolve_left (hparab q hq).2
  have hruling {q : ℝ × ℝ} {a b : ℝ} (ha : a ≤ 0) (hb : 0 ≤ b)
      (hseg : ∀ t ∈ Icc a b, (q.1 + t, q.2 + t * m q) ∈ U) :
      ∀ t ∈ Icc a b,
        let qt : ℝ × ℝ := (q.1 + t, q.2 + t * m q)
        hx qt = hx q ∧ hy qt = hy q ∧ h qt = h q + t * (hx q + m q * hy q) := by
    let m₀ := m q
    let φ : ℝ → ℝ × ℝ := fun t => (q.1 + t, q.2 + t * m₀)
    have hm_const : ∀ t ∈ Icc a b, m (φ t) = m₀ :=
      const_along_characteristic_of_burgers hU (hm_cd.of_le (by simp)) hm_burg ha hb hseg
    have hφ_d (t : ℝ) : HasDerivAt φ (1, m₀) t := by
      have h2 : HasDerivAt (fun s : ℝ => q.2 + s * m₀) m₀ t := by
        simpa [one_mul] using ((hasDerivAt_id t).mul_const m₀).const_add q.2
      exact ((hasDerivAt_id t).const_add q.1).prodMk h2
    have hdir (f : ℝ × ℝ → ℝ) (hf : ContDiffOn ℝ (⊤ : ℕ∞) f U) (t : ℝ) (ht : t ∈ Icc a b) :
        HasDerivAt (fun s => f (φ s)) (fderiv ℝ f (φ t) (1, 0) + m₀ * fderiv ℝ f (φ t) (0, 1)) t := by
      have hfd := ((hf.differentiableOn (by simp) (φ t) (hseg t ht)).differentiableAt (hU.mem_nhds (hseg t ht))).hasFDerivAt
      have h1 := hfd.comp_hasDerivAt t (hφ_d t)
      rwa [show ((1 : ℝ), m₀) = ((1 : ℝ), (0 : ℝ)) + m₀ • ((0 : ℝ), (1 : ℝ)) by ext <;> simp,
        map_add, map_smul, smul_eq_mul] at h1
    have hconst0 {f : ℝ → ℝ} (hf : ∀ t ∈ Icc a b, HasDerivAt f 0 t) :
        ∀ t ∈ Icc a b, f t = f 0 := fun t ht => by
      have hmono := monotoneOn_of_deriv_nonneg (convex_Icc a b)
        (fun s hs => (hf s hs).continuousAt.continuousWithinAt)
        (fun s hs => (hf s (interior_subset hs)).differentiableAt.differentiableWithinAt)
        fun s hs => by rw [(hf s (interior_subset hs)).deriv]
      have hanti := antitoneOn_of_deriv_nonpos (convex_Icc a b)
        (fun s hs => (hf s hs).continuousAt.continuousWithinAt)
        (fun s hs => (hf s (interior_subset hs)).differentiableAt.differentiableWithinAt)
        fun s hs => by rw [(hf s (interior_subset hs)).deriv]
      rcases le_total 0 t with h0t | ht0
      · exact le_antisymm (hanti ⟨ha, hb⟩ ht h0t) (hmono ⟨ha, hb⟩ ht h0t)
      · exact le_antisymm (hmono ht ⟨ha, hb⟩ ht0) (hanti ht ⟨ha, hb⟩ ht0)
    have hhx_c (t : ℝ) (ht : t ∈ Icc a b) : hx (φ t) = hx q := by
      have h := hconst0 (f := fun s => hx (φ s)) (fun s hs => by
        have h1 := hdir hx hhx_cd s hs
        have h0 : hxx (φ s) + m₀ * hxy (φ s) = 0 := by rw [← hm_const s hs]; exact hm_eq2 (φ s) (hseg s hs)
        rwa [show fderiv ℝ hx (φ s) (1, 0) + m₀ * fderiv ℝ hx (φ s) (0, 1) = 0 from h0] at h1) t ht
      simpa [φ] using h
    have hhy_c (t : ℝ) (ht : t ∈ Icc a b) : hy (φ t) = hy q := by
      have h := hconst0 (f := fun s => hy (φ s)) (fun s hs => by
        have h1 := hdir hy hhy_cd s hs
        have hsy : fderiv ℝ hy (φ s) (1, 0) = hxy (φ s) := clairaut_symm hU hh_cd (hseg s hs)
        have h0 : hxy (φ s) + m₀ * hyy (φ s) = 0 := by rw [← hm_const s hs]; exact hm_eq1 (φ s) (hseg s hs)
        rw [hsy] at h1
        rwa [show hxy (φ s) + m₀ * fderiv ℝ hy (φ s) (0, 1) = 0 from h0] at h1) t ht
      simpa [φ] using h
    have hh_lin (t : ℝ) (ht : t ∈ Icc a b) : h (φ t) = h q + t * (hx q + m₀ * hy q) := by
      have h := hconst0 (f := fun s => h (φ s) - s * (hx q + m₀ * hy q)) (fun s hs => by
        have h1 := (hdir h hh_cd s hs).sub ((hasDerivAt_id s).mul_const (hx q + m₀ * hy q))
        have hval : (fderiv ℝ h (φ s) (1, 0) + m₀ * fderiv ℝ h (φ s) (0, 1)) - 1 * (hx q + m₀ * hy q) = 0 := by
          change (hx (φ s) + m₀ * hy (φ s)) - 1 * (hx q + m₀ * hy q) = 0
          rw [hhx_c s hs, hhy_c s hs]; ring
        rwa [hval] at h1) t ht
      simp only [φ, add_zero, zero_mul, sub_zero] at h; linarith
    intro t ht; exact ⟨hhx_c t ht, hhy_c t ht, hh_lin t ht⟩
  have hgrad_graph (q : ℝ × ℝ) (hq : q ∈ U) (v : Space) :
      fderiv ℝ (fun x => MvPolynomial.eval x G) ![1, q.1, q.2, h q] v =
        MvPolynomial.eval ![1, q.1, q.2, h q] (MvPolynomial.pderiv 3 G) *
          (v ⬝ᵥ ![q.1 * hx q + q.2 * hy q - h q, -hx q, -hy q, 1]) := by
    let zq : Space := ![1, q.1, q.2, h q]
    have ht1 := (graph_taylor_identities G hG_hom hh_cd hG_van hq 1 0).1
    have ht2 := (graph_taylor_identities G hG_hom hh_cd hG_van hq 0 1).1
    have heul : fderiv ℝ (fun x => MvPolynomial.eval x G) zq zq = 0 := by
      have hl : HasDerivAt (fun t : ℝ => zq + t • zq) zq 0 := by
        simpa using ((hasDerivAt_id (0 : ℝ)).smul_const zq).const_add zq
      have hc := (show HasFDerivAt (fun x : Space => MvPolynomial.eval x G)
        (fderiv ℝ (fun x => MvPolynomial.eval x G) zq) (zq + (0 : ℝ) • zq) by
          simpa using ((contDiff_eval_mvPoly G).differentiable (by simp) zq).hasFDerivAt).comp_hasDerivAt 0 hl
      exact hc.unique ((hasDerivAt_const (0 : ℝ) (0 : ℝ)).congr_of_eventuallyEq
        (Filter.Eventually.of_forall fun t => by
          change MvPolynomial.eval (zq + t • zq) G = 0
          rw [show zq + t • zq = (1 + t) • zq by module, hG_hom.eval_smul, hG_van q hq, mul_zero]))
    rw [fderiv_eval_mvPoly_apply] at ht1 ht2 heul ⊢
    simp only [Fin.sum_univ_four, zq, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, zero_mul, one_mul, zero_add, add_zero] at ht1 ht2 heul
    simp only [Fin.sum_univ_four, dotProduct, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    have h1 : MvPolynomial.eval zq (MvPolynomial.pderiv 1 G) =
        -hx q * MvPolynomial.eval zq (MvPolynomial.pderiv 3 G) := by dsimp [hx]; linarith
    have h2 : MvPolynomial.eval zq (MvPolynomial.pderiv 2 G) =
        -hy q * MvPolynomial.eval zq (MvPolynomial.pderiv 3 G) := by dsimp [hy]; linarith
    have h0 : MvPolynomial.eval zq (MvPolynomial.pderiv 0 G) =
        (q.1 * hx q + q.2 * hy q - h q) * MvPolynomial.eval zq (MvPolynomial.pderiv 3 G) := by
      rw [h1, h2] at heul; linarith
    change _ = _
    rw [show MvPolynomial.eval ![1, q.1, q.2, h q] (MvPolynomial.pderiv 0 G) =
        (q.1 * hx q + q.2 * hy q - h q) * MvPolynomial.eval ![1, q.1, q.2, h q] (MvPolynomial.pderiv 3 G) from h0,
      show MvPolynomial.eval ![1, q.1, q.2, h q] (MvPolynomial.pderiv 1 G) =
        -hx q * MvPolynomial.eval ![1, q.1, q.2, h q] (MvPolynomial.pderiv 3 G) from h1,
      show MvPolynomial.eval ![1, q.1, q.2, h q] (MvPolynomial.pderiv 2 G) =
        -hy q * MvPolynomial.eval ![1, q.1, q.2, h q] (MvPolynomial.pderiv 3 G) from h2]
    ring
  exact ⟨hm_cd, fun ha hb hseg t ht => hruling ha hb hseg t ht, hgrad_graph⟩

/-- **Parabolic smooth patch → 1-parameter family of rulings & tangent planes `H(s) = ![c(s), a(s), s, 1]`:**
Uses `parabolic_graph_characteristics` and `parabolic_ruling_nonconical_H`. -/
private lemma parabolic_graph_ruling_family
    (G : MvPolynomial (Fin 4) ℝ) (hG_hom : G.IsHomogeneous 4) (hG_irr : Irreducible G)
    (hG_notcone : ∀ v : Space, v ≠ 0 →
      ∃ (x : Space) (s : ℝ), MvPolynomial.eval (x + s • v) G ≠ MvPolynomial.eval x G)
    (r : ℝ) (h : ℝ × ℝ → ℝ) (hr : 0 < r) (hh_cd : ContDiffOn ℝ (⊤ : ℕ∞) h (Metric.ball 0 r))
    (hh0 : h 0 = 0)
    (hG_van : ∀ p ∈ Metric.ball 0 r, MvPolynomial.eval ![1, p.1, p.2, h p] G = 0)
    (hGw_ne : ∀ p ∈ Metric.ball 0 r, MvPolynomial.eval ![1, p.1, p.2, h p] (MvPolynomial.pderiv 3 G) ≠ 0)
    (hparab : ∀ p ∈ Metric.ball 0 r,
      let hx := fun q => fderiv ℝ h q (1, 0)
      let hy := fun q => fderiv ℝ h q (0, 1)
      fderiv ℝ hx p (1, 0) * fderiv ℝ hy p (0, 1) - (fderiv ℝ hx p (0, 1)) ^ 2 = 0 ∧
      fderiv ℝ hy p (0, 1) ≠ 0) :
    ∃ (s₀ δ : ℝ) (aFun cFun : ℝ → ℝ),
      0 < δ ∧
      ContDiffOn ℝ (⊤ : ℕ∞) aFun (Ioo (s₀ - δ) (s₀ + δ)) ∧
      ContDiffOn ℝ (⊤ : ℕ∞) cFun (Ioo (s₀ - δ) (s₀ + δ)) ∧
      (∀ s ∈ Ioo (s₀ - δ) (s₀ + δ), deriv^[2] cFun s ≠ 0) ∧
      (∀ s ∈ Ioo (s₀ - δ) (s₀ + δ), ∀ᶠ t in 𝓝 (0 : ℝ),
        let p : Space := ![1, t, -deriv cFun s - t * deriv aFun s,
          -cFun s + s * deriv cFun s + t * (s * deriv aFun s - aFun s)]
        MvPolynomial.eval p G = 0 ∧ MvPolynomial.eval p (MvPolynomial.pderiv 3 G) ≠ 0 ∧
        ∀ v : Space, fderiv ℝ (fun x => MvPolynomial.eval x G) p v =
          MvPolynomial.eval p (MvPolynomial.pderiv 3 G) * (v ⬝ᵥ ![cFun s, aFun s, s, 1])) ∧
      (∀ {a' b' : ℝ}, Ioo a' b' ⊆ Ioo (s₀ - δ) (s₀ + δ) → a' < b' →
        ∀ v : Space, v ≠ 0 → ¬ ∀ s ∈ Ioo a' b', v ⬝ᵥ ![cFun s, aFun s, s, 1] = 0) := by
  let U : Set (ℝ × ℝ) := Metric.ball 0 r
  have hU : IsOpen U := Metric.isOpen_ball
  let hx : ℝ × ℝ → ℝ := fun q => fderiv ℝ h q (1, 0)
  let hy : ℝ × ℝ → ℝ := fun q => fderiv ℝ h q (0, 1)
  let hxy : ℝ × ℝ → ℝ := fun q => fderiv ℝ hx q (0, 1)
  let hyy : ℝ × ℝ → ℝ := fun q => fderiv ℝ hy q (0, 1)
  let m : ℝ × ℝ → ℝ := fun q => -hxy q / hyy q
  have hpart_cd (f : ℝ × ℝ → ℝ) (hf : ContDiffOn ℝ (⊤ : ℕ∞) f U) (w : ℝ × ℝ) :
      ContDiffOn ℝ (⊤ : ℕ∞) (fun q => fderiv ℝ f q w) U :=
    (ContinuousLinearMap.apply ℝ ℝ w).contDiff.comp_contDiffOn
      (hf.fderiv_of_isOpen hU (m := (⊤ : ℕ∞)) (by simp))
  have hhx_cd := hpart_cd h hh_cd (1, 0)
  have hhy_cd := hpart_cd h hh_cd (0, 1)
  obtain ⟨hm_cd, hruling, hgrad_graph⟩ := parabolic_graph_characteristics G hG_hom hh_cd hG_van hparab
  -- 4. Invert `b(y) = -hy(0, y)` near `y = 0` via `exists_smooth_local_inverse_1d`!
  let bFun : ℝ → ℝ := fun y => -hy (0, y)
  have hiy_mem : ∀ y ∈ Ioo (-r / 2) (r / 2), ((0 : ℝ), y) ∈ U := fun y hy' => by
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    simp only [Prod.fst_zero, Prod.snd_zero, Real.dist_eq, sub_zero, abs_zero]
    exact ⟨hr, abs_lt.mpr ⟨by linarith [hy'.1], by linarith [hy'.2]⟩⟩
  have hb_cd : ContDiffOn ℝ (⊤ : ℕ∞) bFun (Ioo (-r / 2) (r / 2)) :=
    (hhy_cd.comp (contDiff_const.prodMk contDiff_id).contDiffOn hiy_mem).neg
  have hb_hd (y : ℝ) (hy' : y ∈ Ioo (-r / 2) (r / 2)) : HasDerivAt bFun (-hyy (0, y)) y := by
    have hfd := ((hhy_cd.differentiableOn (by simp) (0, y) (hiy_mem y hy')).differentiableAt
      (hU.mem_nhds (hiy_mem y hy'))).hasFDerivAt
    have hl : HasDerivAt (fun t : ℝ => ((0 : ℝ), t)) (0, 1) y := (hasDerivAt_const y (0 : ℝ)).prodMk (hasDerivAt_id y)
    exact (hfd.comp_hasDerivAt y hl).neg
  have hb0_mem : (0 : ℝ) ∈ Ioo (-r / 2) (r / 2) := ⟨by linarith, by linarith⟩
  have hb'0 : deriv bFun 0 ≠ 0 := by
    rw [(hb_hd 0 hb0_mem).deriv]; exact neg_ne_zero.mpr (hparab 0 (Metric.mem_ball_self hr)).2
  let s₀ : ℝ := bFun 0
  obtain ⟨δ, yFun, hδ, hyFun_cd, hyFun0, hyFun_props⟩ :=
    exists_smooth_local_inverse_1d isOpen_Ioo hb_cd hb0_mem hb'0
  let I : Set ℝ := Ioo (s₀ - δ) (s₀ + δ)
  have hI : IsOpen I := isOpen_Ioo
  have hy_in_U (s : ℝ) (hs : s ∈ I) : ((0 : ℝ), yFun s) ∈ U := hiy_mem (yFun s) (hyFun_props s hs).1
  have hy'_eq (s : ℝ) (hs : s ∈ I) : deriv yFun s = -(hyy (0, yFun s))⁻¹ := by
    have hp := hyFun_props s hs
    rw [hp.2.2.2, (hb_hd (yFun s) hp.1).deriv, inv_neg]
  have hy'_ne (s : ℝ) (hs : s ∈ I) : deriv yFun s ≠ 0 := by
    rw [hy'_eq s hs]; exact neg_ne_zero.mpr (inv_ne_zero (hparab _ (hy_in_U s hs)).2)
  have hhy_s (s : ℝ) (hs : s ∈ I) : hy (0, yFun s) = -s := by
    have h1 : bFun (yFun s) = s := (hyFun_props s hs).2.1
    dsimp [bFun] at h1; linarith
  -- 5. Define `aFun s = -hx(0, yFun s)` and `cFun s = -h(0, yFun s) - s * yFun s` on `I`!
  let aFun : ℝ → ℝ := fun s => -hx (0, yFun s)
  let cFun : ℝ → ℝ := fun s => -h (0, yFun s) - s * yFun s
  have haFun_cd : ContDiffOn ℝ (⊤ : ℕ∞) aFun I :=
    (hhx_cd.comp (contDiffOn_const.prodMk hyFun_cd) hy_in_U).neg
  have hcFun_cd : ContDiffOn ℝ (⊤ : ℕ∞) cFun I :=
    ((hh_cd.comp (contDiffOn_const.prodMk hyFun_cd) hy_in_U).neg).sub (contDiffOn_id.mul hyFun_cd)
  have haFun_d (s : ℝ) (hs : s ∈ I) : HasDerivAt aFun (-m (0, yFun s)) s := by
    have hy_d : HasDerivAt (fun t => ((0 : ℝ), yFun t)) (0, deriv yFun s) s :=
      (hasDerivAt_const s (0 : ℝ)).prodMk
        (((hyFun_cd.differentiableOn (by simp) s hs).differentiableAt (hI.mem_nhds hs)).hasDerivAt)
    have hfd := ((hhx_cd.differentiableOn (by simp) (0, yFun s) (hy_in_U s hs)).differentiableAt
      (hU.mem_nhds (hy_in_U s hs))).hasFDerivAt
    have hc := (hfd.comp_hasDerivAt s hy_d).neg
    have hval : -fderiv ℝ hx (0, yFun s) (0, deriv yFun s) = -m (0, yFun s) := by
      rw [show ((0 : ℝ), deriv yFun s) = deriv yFun s • ((0 : ℝ), (1 : ℝ)) by ext <;> simp,
        map_smul, smul_eq_mul, hy'_eq s hs]
      dsimp [m, hxy]; field_simp [(hparab _ (hy_in_U s hs)).2]
    rwa [hval] at hc
  have hcFun_d (s : ℝ) (hs : s ∈ I) : HasDerivAt cFun (-yFun s) s := by
    have hy_d1 : HasDerivAt yFun (deriv yFun s) s :=
      ((hyFun_cd.differentiableOn (by simp) s hs).differentiableAt (hI.mem_nhds hs)).hasDerivAt
    have hy_d : HasDerivAt (fun t => ((0 : ℝ), yFun t)) (0, deriv yFun s) s :=
      (hasDerivAt_const s (0 : ℝ)).prodMk hy_d1
    have hfd := ((hh_cd.differentiableOn (by simp) (0, yFun s) (hy_in_U s hs)).differentiableAt
      (hU.mem_nhds (hy_in_U s hs))).hasFDerivAt
    have hc := (hfd.comp_hasDerivAt s hy_d).neg.sub ((hasDerivAt_id s).mul hy_d1)
    have hval : -fderiv ℝ h (0, yFun s) (0, deriv yFun s) - (1 * yFun s + s * deriv yFun s) = -yFun s := by
      rw [show ((0 : ℝ), deriv yFun s) = deriv yFun s • ((0 : ℝ), (1 : ℝ)) by ext <;> simp,
        map_smul, smul_eq_mul]
      change -(deriv yFun s * hy (0, yFun s)) - (1 * yFun s + s * deriv yFun s) = -yFun s
      rw [hhy_s s hs]; ring
    convert hc using 1
    · funext t; rfl
    · simp only [id_eq]; exact hval.symm
  have hcFun_d2 (s : ℝ) (hs : s ∈ I) : deriv^[2] cFun s ≠ 0 := by
    have heq : deriv cFun =ᶠ[𝓝 s] fun t => -yFun t :=
      Filter.mem_of_superset (hI.mem_nhds hs) fun t ht => (hcFun_d t ht).deriv
    have hy_d : HasDerivAt yFun (deriv yFun s) s :=
      ((hyFun_cd.differentiableOn (by simp) s hs).differentiableAt (hI.mem_nhds hs)).hasDerivAt
    have h2 : deriv (deriv cFun) s = -deriv yFun s := (hy_d.neg.congr_of_eventuallyEq heq).deriv
    change deriv (deriv cFun) s ≠ 0
    rw [h2]; exact neg_ne_zero.mpr (hy'_ne s hs)
  -- 6. Ruling points `p(s, t)` agree with graph points for small `|t|`!
  have hruling_on_I (s : ℝ) (hs : s ∈ I) :
      ∀ᶠ t in 𝓝 (0 : ℝ),
        let p : Space := ![1, t, -deriv cFun s - t * deriv aFun s,
          -cFun s + s * deriv cFun s + t * (s * deriv aFun s - aFun s)]
        MvPolynomial.eval p G = 0 ∧ MvPolynomial.eval p (MvPolynomial.pderiv 3 G) ≠ 0 ∧
        ∀ v : Space, fderiv ℝ (fun x => MvPolynomial.eval x G) p v =
          MvPolynomial.eval p (MvPolynomial.pderiv 3 G) * (v ⬝ᵥ ![cFun s, aFun s, s, 1]) := by
    have hcont : Continuous (fun t : ℝ => (t, yFun s + t * m (0, yFun s))) := by fun_prop
    have hev0 : ∀ᶠ t in 𝓝 (0 : ℝ), (t, yFun s + t * m (0, yFun s)) ∈ U :=
      (hcont.continuousAt (x := (0 : ℝ))).tendsto.eventually
        (by simpa using hU.mem_nhds (hy_in_U s hs))
    obtain ⟨ε, hε, hball_t⟩ := Metric.eventually_nhds_iff.mp hev0
    have hseg_t : ∀ τ ∈ Icc (-(ε / 2)) (ε / 2), ((0 : ℝ) + τ, yFun s + τ * m (0, yFun s)) ∈ U := fun τ hτ => by
      rw [zero_add]
      exact hball_t (by rw [Real.dist_eq, sub_zero]; exact (abs_le.mpr hτ).trans_lt (by linarith))
    have hru := hruling (q := (0, yFun s)) (show -(ε / 2) ≤ 0 by linarith) (show 0 ≤ ε / 2 by linarith) hseg_t
    refine Filter.mem_of_superset (Ioo_mem_nhds (show -(ε / 2) < 0 by linarith) (show (0 : ℝ) < ε / 2 by linarith)) fun t ht => ?_
    have ht_icc : t ∈ Icc (-(ε / 2)) (ε / 2) := ⟨ht.1.le, ht.2.le⟩
    have hru_t := hru t ht_icc
    have ha' := (haFun_d s hs).deriv
    have hc' := (hcFun_d s hs).deriv
    have hqt_eq : ((0 : ℝ) + t, yFun s + t * m (0, yFun s)) = (t, -deriv cFun s - t * deriv aFun s) := by
      ext <;> [simp; (rw [hc', ha']; ring)]
    have hqt_in : (t, -deriv cFun s - t * deriv aFun s) ∈ U := by rw [← hqt_eq]; exact hseg_t t ht_icc
    have hw_eq : h (t, -deriv cFun s - t * deriv aFun s) =
        -cFun s + s * deriv cFun s + t * (s * deriv aFun s - aFun s) := by
      rw [← hqt_eq, hru_t.2.2, hc', ha']
      have hhy0 : fderiv ℝ h (0, yFun s) (0, 1) = -s := hhy_s s hs
      dsimp only [aFun, cFun, m, hx, hy, hxy, hyy]
      rw [hhy0]; ring
    have hp_eq : (![1, t, -deriv cFun s - t * deriv aFun s,
        -cFun s + s * deriv cFun s + t * (s * deriv aFun s - aFun s)] : Space) =
        ![1, t, -deriv cFun s - t * deriv aFun s, h (t, -deriv cFun s - t * deriv aFun s)] := by
      rw [hw_eq]
    refine ⟨by rw [hp_eq]; exact hG_van (t, -deriv cFun s - t * deriv aFun s) hqt_in,
      by rw [hp_eq]; exact hGw_ne (t, -deriv cFun s - t * deriv aFun s) hqt_in, fun v => ?_⟩
    rw [hp_eq, hgrad_graph (t, -deriv cFun s - t * deriv aFun s) hqt_in v]
    have hH_vec : (![t * hx (t, -deriv cFun s - t * deriv aFun s) +
          (-deriv cFun s - t * deriv aFun s) * hy (t, -deriv cFun s - t * deriv aFun s) -
            h (t, -deriv cFun s - t * deriv aFun s),
        -hx (t, -deriv cFun s - t * deriv aFun s),
        -hy (t, -deriv cFun s - t * deriv aFun s), 1] : Space) = ![cFun s, aFun s, s, 1] := by
      have hhx_t : hx (t, -deriv cFun s - t * deriv aFun s) = -aFun s := by
        rw [← hqt_eq]
        change fderiv ℝ h ((0 : ℝ) + t, yFun s + t * m (0, yFun s)) (1, 0) = -aFun s
        rw [hru_t.1]; dsimp [aFun, hx]; ring
      have hhy_t : hy (t, -deriv cFun s - t * deriv aFun s) = -s := by
        rw [← hqt_eq]
        change fderiv ℝ h ((0 : ℝ) + t, yFun s + t * m (0, yFun s)) (0, 1) = -s
        rw [hru_t.2.1]; exact hhy_s s hs
      ext i; fin_cases i
      · change t * hx _ + (-deriv cFun s - t * deriv aFun s) * hy _ - h _ = cFun s
        rw [hhx_t, hhy_t, hw_eq]; ring
      · change -hx _ = aFun s; rw [hhx_t]; ring
      · change -hy _ = s; rw [hhy_t]; ring
      · rfl
    exact congrArg (fun w : Space =>
      MvPolynomial.eval ![1, t, -deriv cFun s - t * deriv aFun s,
        h (t, -deriv cFun s - t * deriv aFun s)] (MvPolynomial.pderiv 3 G) * (v ⬝ᵥ w)) hH_vec
  -- 7. Non-conicality transfer via 2D local diffeomorphism `Ψ(s, t) = (t, yFun s + t * m(0, yFun s))`!
  have hnoncone_H : ∀ {a' b' : ℝ}, Ioo a' b' ⊆ I → a' < b' →
      ∀ v : Space, v ≠ 0 → ¬ ∀ s ∈ Ioo a' b', v ⬝ᵥ ![cFun s, aFun s, s, 1] = 0 :=
    fun hsub hab v hv hvan =>
      parabolic_ruling_nonconical_H G hG_hom hG_irr hG_notcone hr hh0 hG_van hGw_ne
        hI hyFun_cd hy_in_U hy'_ne hhy_s hm_cd
        (fun ha hb hseg t ht => hruling ha hb hseg t ht)
        (fun q hq w => hgrad_graph q hq w)
        hsub hab v hv hvan
  exact ⟨s₀, δ, aFun, cFun, hδ, haFun_cd, hcFun_cd, hcFun_d2, hruling_on_I, hnoncone_H⟩

/-- **Part 2 — Lemmas D1 + D2 (`developable_nonConical_irred_quartic_eq_discriminantQuartic`):**
Every non-conical irreducible sign-changing homogeneous real quartic whose smooth real zeros
are all parabolic (`secondFundFormDisc = 0`) is real-projectively equivalent to
`TheoremQ.discriminantQuartic`. -/
public theorem developable_nonConical_irred_quartic_eq_discriminantQuartic
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4) (hF_irr : Irreducible F)
    (hF_sign : ∃ a b : Space, 0 < MvPolynomial.eval a F ∧ MvPolynomial.eval b F < 0)
    (hF_notcone : ∀ v : Space, v ≠ 0 →
      ∃ (x : Space) (s : ℝ), MvPolynomial.eval (x + s • v) F ≠ MvPolynomial.eval x F)
    (hF_parab : ∀ (z e₁ e₂ : Space),
      MvPolynomial.eval z F = 0 → fderiv ℝ (fun x => MvPolynomial.eval x F) z ≠ 0 →
      fderiv ℝ (fun x => MvPolynomial.eval x F) z e₁ = 0 →
      fderiv ℝ (fun x => MvPolynomial.eval x F) z e₂ = 0 →
      LinearIndependent ℝ ![z, e₁, e₂] → secondFundFormDisc F z e₁ e₂ = 0) :
    ∃ (c : ℝ) (A : Matrix (Fin 4) (Fin 4) ℝ), c ≠ 0 ∧ A.det ≠ 0 ∧
      ∀ x : Space, MvPolynomial.eval x F = c * TheoremQ.discriminantQuartic (A *ᵥ x) := by
  -- 1. Normalize to a parabolic smooth graph with `hyy ≠ 0`, then extract the 1-parameter tangent plane family `H(s)`!
  obtain ⟨M, r₀, h, hM_det, hr₀, hh_cd, hh0, hG_van, hGw_ne, hparab⟩ :=
    parabolic_normalized_graph_of_irred F hF_hom hF_irr hF_sign hF_parab
  let G := linPullback M F
  have hG_hom : G.IsHomogeneous 4 := linPullback_isHomogeneous M hF_hom
  have hG_irr : Irreducible G := irreducible_linPullback hM_det hF_irr
  have hG_notcone := notcone_linPullback hF_notcone hM_det
  obtain ⟨s₀, δ, aFun, cFun, hδ, ha_cd, hc_cd, hc2_ne, hrul, hnoncone_H⟩ :=
    parabolic_graph_ruling_family G hG_hom hG_irr hG_notcone r₀ h hr₀ hh_cd hh0 hG_van hGw_ne hparab
  let I : Set ℝ := Ioo (s₀ - δ) (s₀ + δ)
  have hI : IsOpen I := isOpen_Ioo
  let H : ℝ → Space := fun s => ![cFun s, aFun s, s, 1]
  have ha_iter (n : ℕ) : ContDiffOn ℝ (⊤ : ℕ∞) (deriv^[n] aFun) I := by
    induction n with
    | zero => exact ha_cd
    | succ m ih => rw [Function.iterate_succ_apply']; exact ((contDiffOn_infty_iff_deriv_of_isOpen hI).mp ih).2
  have hc_iter (n : ℕ) : ContDiffOn ℝ (⊤ : ℕ∞) (deriv^[n] cFun) I := by
    induction n with
    | zero => exact hc_cd
    | succ m ih => rw [Function.iterate_succ_apply']; exact ((contDiffOn_infty_iff_deriv_of_isOpen hI).mp ih).2
  have hconst_Ioo {a' b' : ℝ} {f : ℝ → ℝ} (hfd : ∀ s ∈ Ioo a' b', HasDerivAt f 0 s)
      {s₁ s₂ : ℝ} (h1 : s₁ ∈ Ioo a' b') (h2 : s₂ ∈ Ioo a' b') : f s₁ = f s₂ := by
    rcases le_total s₁ s₂ with hle | hle
    · have hsub : Icc s₁ s₂ ⊆ Ioo a' b' := Icc_subset_Ioo h1.1 h2.2
      have hmo := monotoneOn_of_deriv_nonneg (convex_Icc s₁ s₂)
        (fun s hs => (hfd s (hsub hs)).continuousAt.continuousWithinAt)
        (fun s hs => (hfd s (hsub (interior_subset hs))).differentiableAt.differentiableWithinAt)
        fun s hs => by rw [(hfd s (hsub (interior_subset hs))).deriv]
      have han := antitoneOn_of_deriv_nonpos (convex_Icc s₁ s₂)
        (fun s hs => (hfd s (hsub hs)).continuousAt.continuousWithinAt)
        (fun s hs => (hfd s (hsub (interior_subset hs))).differentiableAt.differentiableWithinAt)
        fun s hs => by rw [(hfd s (hsub (interior_subset hs))).deriv]
      exact le_antisymm (hmo ⟨le_rfl, hle⟩ ⟨hle, le_rfl⟩ hle) (han ⟨le_rfl, hle⟩ ⟨hle, le_rfl⟩ hle)
    · have hsub : Icc s₂ s₁ ⊆ Ioo a' b' := Icc_subset_Ioo h2.1 h1.2
      have hmo := monotoneOn_of_deriv_nonneg (convex_Icc s₂ s₁)
        (fun s hs => (hfd s (hsub hs)).continuousAt.continuousWithinAt)
        (fun s hs => (hfd s (hsub (interior_subset hs))).differentiableAt.differentiableWithinAt)
        fun s hs => by rw [(hfd s (hsub (interior_subset hs))).deriv]
      have han := antitoneOn_of_deriv_nonpos (convex_Icc s₂ s₁)
        (fun s hs => (hfd s (hsub hs)).continuousAt.continuousWithinAt)
        (fun s hs => (hfd s (hsub (interior_subset hs))).differentiableAt.differentiableWithinAt)
        fun s hs => by rw [(hfd s (hsub (interior_subset hs))).deriv]
      exact (le_antisymm (hmo ⟨le_rfl, hle⟩ ⟨hle, le_rfl⟩ hle) (han ⟨le_rfl, hle⟩ ⟨hle, le_rfl⟩ hle)).symm
  -- 2. Rule out `aFun'' ≡ 0` on `I` (cylinder / cone at infinity)!
  have hex_a2 : ∃ s₁ ∈ I, deriv^[2] aFun s₁ ≠ 0 := by
    by_contra ha2_0; push Not at ha2_0
    have hs₀_I : s₀ ∈ I := ⟨by linarith, by linarith⟩
    have ha1_const (s : ℝ) (hs : s ∈ I) : deriv aFun s = deriv aFun s₀ :=
      hconst_Ioo (fun t ht => by
        have hd := (((ha_iter 1).differentiableOn (by simp) t ht).differentiableAt (hI.mem_nhds ht)).hasDerivAt
        simp only [Function.iterate_one] at hd
        have h0 : deriv (deriv aFun) t = 0 := ha2_0 t ht
        rwa [h0] at hd) hs hs₀_I
    have ha0_const (s : ℝ) (hs : s ∈ I) : aFun s - s * deriv aFun s₀ = aFun s₀ - s₀ * deriv aFun s₀ :=
      hconst_Ioo (fun t ht => by
        have hd := (((ha_cd.differentiableOn (by simp) t ht).differentiableAt (hI.mem_nhds ht)).hasDerivAt).sub
          ((hasDerivAt_id t).mul_const (deriv aFun s₀))
        rwa [ha1_const t ht, one_mul, sub_self] at hd) hs hs₀_I
    let v : Space := ![0, 1, -deriv aFun s₀, -(aFun s₀ - s₀ * deriv aFun s₀)]
    have hv : v ≠ 0 := fun h0 => by have := congrFun h0 1; simp [v] at this
    exact hnoncone_H (subset_refl I) (by linarith) v hv fun s hs => by
      simp only [dotProduct, Fin.sum_univ_four, v, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
      linarith [ha0_const s hs]
  obtain ⟨s₁, hs₁_I, ha2_ne1⟩ := hex_a2
  have hev_I1 : ∀ᶠ s in 𝓝 s₁, s ∈ I ∧ deriv^[2] aFun s ≠ 0 :=
    Filter.Eventually.and (hI.mem_nhds hs₁_I)
      (((ha_iter 2).continuousOn.continuousAt (hI.mem_nhds hs₁_I)).tendsto.eventually (isOpen_ne.mem_nhds ha2_ne1))
  obtain ⟨δ₁, hδ₁, hball₁⟩ := Metric.eventually_nhds_iff.mp hev_I1
  let I₁ : Set ℝ := Ioo (s₁ - δ₁) (s₁ + δ₁)
  have hI₁ : IsOpen I₁ := isOpen_Ioo
  have hI₁_sub : I₁ ⊆ I := fun s hs => (hball₁ (by rw [Real.dist_eq, abs_lt]; exact ⟨by linarith [hs.1], by linarith [hs.2]⟩)).1
  have ha2_ne (s : ℝ) (hs : s ∈ I₁) : deriv^[2] aFun s ≠ 0 :=
    (hball₁ (by rw [Real.dist_eq, abs_lt]; exact ⟨by linarith [hs.1], by linarith [hs.2]⟩)).2
  -- 3. Edge of regression `r(s)` on `I₁`!
  let xFun : ℝ → ℝ := fun s => -deriv^[2] cFun s / deriv^[2] aFun s
  have hx_cd : ContDiffOn ℝ (⊤ : ℕ∞) xFun I₁ :=
    ((hc_iter 2).mono hI₁_sub).neg.div ((ha_iter 2).mono hI₁_sub) ha2_ne
  let r : ℝ → Space := fun s =>
    ![1, xFun s, -deriv cFun s - deriv aFun s * xFun s,
      -cFun s - aFun s * xFun s + s * (deriv cFun s + deriv aFun s * xFun s)]
  have hr_cd : ContDiffOn ℝ (⊤ : ℕ∞) r I₁ := by
    refine contDiffOn_pi.mpr fun i => ?_
    fin_cases i
    · exact contDiffOn_const
    · exact hx_cd
    · exact ((hc_iter 1).mono hI₁_sub).neg.sub (((ha_iter 1).mono hI₁_sub).mul hx_cd)
    · exact (((hc_cd.mono hI₁_sub).neg).sub ((ha_cd.mono hI₁_sub).mul hx_cd)).add
        (contDiffOn_id.mul (((hc_iter 1).mono hI₁_sub).add (((ha_iter 1).mono hI₁_sub).mul hx_cd)))
  have hr_d1 (s : ℝ) (hs : s ∈ I₁) :
      HasDerivAt r (deriv xFun s • ![0, 1, -deriv aFun s, s * deriv aFun s - aFun s]) s := by
    have hxd : HasDerivAt xFun (deriv xFun s) s :=
      ((hx_cd.differentiableOn (by simp) s hs).differentiableAt (hI₁.mem_nhds hs)).hasDerivAt
    have had0 : HasDerivAt aFun (deriv aFun s) s :=
      ((ha_cd.differentiableOn (by simp) s (hI₁_sub hs)).differentiableAt (hI.mem_nhds (hI₁_sub hs))).hasDerivAt
    have had1 : HasDerivAt (deriv aFun) (deriv^[2] aFun s) s :=
      (((ha_iter 1).differentiableOn (by simp) s (hI₁_sub hs)).differentiableAt (hI.mem_nhds (hI₁_sub hs))).hasDerivAt
    have hcd0 : HasDerivAt cFun (deriv cFun s) s :=
      ((hc_cd.differentiableOn (by simp) s (hI₁_sub hs)).differentiableAt (hI.mem_nhds (hI₁_sub hs))).hasDerivAt
    have hcd1 : HasDerivAt (deriv cFun) (deriv^[2] cFun s) s :=
      (((hc_iter 1).differentiableOn (by simp) s (hI₁_sub hs)).differentiableAt (hI.mem_nhds (hI₁_sub hs))).hasDerivAt
    have hxc : deriv^[2] cFun s + deriv^[2] aFun s * xFun s = 0 := by
      have ha2' : deriv^[2] aFun s ≠ 0 := ha2_ne s hs
      show deriv^[2] cFun s + deriv^[2] aFun s * (-deriv^[2] cFun s / deriv^[2] aFun s) = 0
      rw [mul_div_cancel₀ _ ha2']; ring
    rw [hasDerivAt_space_iff]
    intro i; fin_cases i
    · change HasDerivAt (fun _ : ℝ => (1 : ℝ)) (deriv xFun s * 0) s
      rw [mul_zero]; exact hasDerivAt_const s (1 : ℝ)
    · change HasDerivAt xFun (deriv xFun s * 1) s
      rw [mul_one]; exact hxd
    · have h2 := hcd1.neg.sub (had1.mul hxd)
      have hval : -deriv^[2] cFun s - (deriv^[2] aFun s * xFun s + deriv aFun s * deriv xFun s) =
          deriv xFun s * (-deriv aFun s) := by linear_combination -hxc
      rw [hval] at h2
      exact h2
    · have h3 := (hcd0.neg.sub (had0.mul hxd)).add ((hasDerivAt_id s).mul (hcd1.add (had1.mul hxd)))
      have hval : -deriv cFun s - (deriv aFun s * xFun s + aFun s * deriv xFun s) +
          (1 * (deriv cFun s + deriv aFun s * xFun s) +
            s * (deriv^[2] cFun s + (deriv^[2] aFun s * xFun s + deriv aFun s * deriv xFun s))) =
          deriv xFun s * (s * deriv aFun s - aFun s) := by linear_combination s * hxc
      change HasDerivAt (fun t => -cFun t - aFun t * xFun t + t * (deriv cFun t + deriv aFun t * xFun t))
        (-deriv cFun s - (deriv aFun s * xFun s + aFun s * deriv xFun s) +
          (1 * (deriv cFun s + deriv aFun s * xFun s) +
            s * (deriv^[2] cFun s + (deriv^[2] aFun s * xFun s + deriv aFun s * deriv xFun s)))) s at h3
      rw [hval] at h3
      exact h3
  have hr_dot_H (s : ℝ) : r s ⬝ᵥ H s = 0 := by
    simp only [dotProduct, Fin.sum_univ_four, r, H, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]; ring
  -- 4. Rule out `xFun' ≡ 0` on `I₁` (cone with vertex `r s₁`!)
  have hex_x1 : ∃ s₂ ∈ I₁, deriv xFun s₂ ≠ 0 := by
    by_contra hx1_0; push Not at hx1_0
    have hs₁_I₁ : s₁ ∈ I₁ := ⟨by linarith, by linarith⟩
    have hr_const (s : ℝ) (hs : s ∈ I₁) : r s = r s₁ := by
      ext i
      exact hconst_Ioo (f := fun t => r t i) (fun t ht => by
        have h1 := (hasDerivAt_space_iff.mp (hr_d1 t ht)) i
        rw [hx1_0 t ht, zero_smul] at h1; exact h1) hs hs₁_I₁
    have hr1_ne : r s₁ ≠ 0 := fun h0 => by have := congrFun h0 0; simp [r] at this
    exact hnoncone_H hI₁_sub (by linarith) (r s₁) hr1_ne fun s hs => by
      rw [← hr_const s hs]; exact hr_dot_H s
  obtain ⟨s₂, hs₂_I₁, hx1_ne2⟩ := hex_x1
  have hx1_cd : ContDiffOn ℝ (⊤ : ℕ∞) (deriv xFun) I₁ :=
    ((contDiffOn_infty_iff_deriv_of_isOpen hI₁).mp hx_cd).2
  have hev_I2 : ∀ᶠ s in 𝓝 s₂, s ∈ I₁ ∧ deriv xFun s ≠ 0 :=
    Filter.Eventually.and (hI₁.mem_nhds hs₂_I₁)
      ((hx1_cd.continuousOn.continuousAt (hI₁.mem_nhds hs₂_I₁)).tendsto.eventually (isOpen_ne.mem_nhds hx1_ne2))
  obtain ⟨δ₂, hδ₂, hball₂⟩ := Metric.eventually_nhds_iff.mp hev_I2
  let I₂ : Set ℝ := Ioo (s₂ - δ₂) (s₂ + δ₂)
  have hI₂ : IsOpen I₂ := isOpen_Ioo
  have hs₂_I₂ : s₂ ∈ I₂ := ⟨by linarith, by linarith⟩
  have hI₂_sub : I₂ ⊆ I₁ := fun s hs => (hball₂ (by rw [Real.dist_eq, abs_lt]; exact ⟨by linarith [hs.1], by linarith [hs.2]⟩)).1
  have hx1_ne (s : ℝ) (hs : s ∈ I₂) : deriv xFun s ≠ 0 :=
    (hball₂ (by rw [Real.dist_eq, abs_lt]; exact ⟨by linarith [hs.1], by linarith [hs.2]⟩)).2
  -- 5. Verify the 6 hypotheses of `moving_frame_reparametrize_eq_discriminantQuartic` for `r` on `I₂`!
  have hr_cd2 : ContDiffOn ℝ (⊤ : ℕ∞) r I₂ := hr_cd.mono hI₂_sub
  have hr_iter (n : ℕ) : ContDiffOn ℝ (⊤ : ℕ∞) (deriv^[n] r) I₂ := by
    induction n with
    | zero => exact hr_cd2
    | succ m ih => rw [Function.iterate_succ_apply']; exact ((contDiffOn_infty_iff_deriv_of_isOpen hI₂).mp ih).2
  have hH_cd : ContDiffOn ℝ (⊤ : ℕ∞) H I₂ := by
    refine contDiffOn_pi.mpr fun i => ?_
    fin_cases i
    · exact hc_cd.mono (hI₂_sub.trans hI₁_sub)
    · exact ha_cd.mono (hI₂_sub.trans hI₁_sub)
    · exact contDiffOn_id
    · exact contDiffOn_const
  have hH_iter (n : ℕ) : ContDiffOn ℝ (⊤ : ℕ∞) (deriv^[n] H) I₂ := by
    induction n with
    | zero => exact hH_cd
    | succ m ih => rw [Function.iterate_succ_apply']; exact ((contDiffOn_infty_iff_deriv_of_isOpen hI₂).mp ih).2
  -- Explicit derivatives of `H` on `I₂`!
  have hH1 (s : ℝ) (hs : s ∈ I₂) : deriv H s = ![deriv cFun s, deriv aFun s, 1, 0] := by
    have hsI := hI₁_sub (hI₂_sub hs)
    have hcd0 := ((hc_cd.differentiableOn (by simp) s hsI).differentiableAt (hI.mem_nhds hsI)).hasDerivAt
    have had0 := ((ha_cd.differentiableOn (by simp) s hsI).differentiableAt (hI.mem_nhds hsI)).hasDerivAt
    have hd : HasDerivAt H ![deriv cFun s, deriv aFun s, 1, 0] s := by
      rw [hasDerivAt_space_iff]; intro i; fin_cases i
      · exact hcd0
      · exact had0
      · exact hasDerivAt_id s
      · exact hasDerivAt_const s (1 : ℝ)
    exact hd.deriv
  have hH2 (s : ℝ) (hs : s ∈ I₂) : deriv^[2] H s = ![deriv^[2] cFun s, deriv^[2] aFun s, 0, 0] := by
    have hsI := hI₁_sub (hI₂_sub hs)
    have hcd1 := (((hc_iter 1).differentiableOn (by simp) s hsI).differentiableAt (hI.mem_nhds hsI)).hasDerivAt
    have had1 := (((ha_iter 1).differentiableOn (by simp) s hsI).differentiableAt (hI.mem_nhds hsI)).hasDerivAt
    have hd : HasDerivAt (fun t => ![deriv cFun t, deriv aFun t, (1 : ℝ), (0 : ℝ)])
        ![deriv^[2] cFun s, deriv^[2] aFun s, 0, 0] s := by
      rw [hasDerivAt_space_iff]; intro i; fin_cases i
      · exact hcd1
      · exact had1
      · exact hasDerivAt_const s (1 : ℝ)
      · exact hasDerivAt_const s (0 : ℝ)
    have heq : deriv H =ᶠ[𝓝 s] fun t => ![deriv cFun t, deriv aFun t, 1, 0] :=
      Filter.mem_of_superset (hI₂.mem_nhds hs) fun t ht => hH1 t ht
    exact (hd.congr_of_eventuallyEq heq).deriv
  -- Pairing identities `deriv^[p] r s ⬝ᵥ deriv^[q] H s` on `I₂`!
  have hdot_deriv (p q : ℕ) (s : ℝ) (hs : s ∈ I₂) :
      HasDerivAt (fun t => deriv^[p] r t ⬝ᵥ deriv^[q] H t)
        (deriv^[p + 1] r s ⬝ᵥ deriv^[q] H s + deriv^[p] r s ⬝ᵥ deriv^[q + 1] H s) s := by
    have hrp : HasDerivAt (deriv^[p] r) (deriv^[p + 1] r s) s := by
      have hd := ((hr_iter p).differentiableOn (by simp) s hs).differentiableAt (hI₂.mem_nhds hs) |>.hasDerivAt
      rwa [← Function.iterate_succ_apply' deriv p r] at hd
    have hHq : HasDerivAt (deriv^[q] H) (deriv^[q + 1] H s) s := by
      have hd := ((hH_iter q).differentiableOn (by simp) s hs).differentiableAt (hI₂.mem_nhds hs) |>.hasDerivAt
      rwa [← Function.iterate_succ_apply' deriv q H] at hd
    have hsum : HasDerivAt (fun t => ∑ i : Fin 4, deriv^[p] r t i * deriv^[q] H t i)
        (∑ i : Fin 4, (deriv^[p + 1] r s i * deriv^[q] H s i + deriv^[p] r s i * deriv^[q + 1] H s i)) s :=
      HasDerivAt.fun_sum fun i _ => ((hasDerivAt_space_iff.mp hrp) i).mul ((hasDerivAt_space_iff.mp hHq) i)
    convert hsum using 1
    · funext t; rfl
    · rw [dotProduct, dotProduct, ← Finset.sum_add_distrib]
  have hpair_zero {p q : ℕ} (h0 : ∀ s ∈ I₂, deriv^[p] r s ⬝ᵥ deriv^[q] H s = 0)
      (s : ℝ) (hs : s ∈ I₂) :
      deriv^[p + 1] r s ⬝ᵥ deriv^[q] H s + deriv^[p] r s ⬝ᵥ deriv^[q + 1] H s = 0 :=
    (hdot_deriv p q s hs).unique ((hasDerivAt_const s (0 : ℝ)).congr_of_eventuallyEq
      (Filter.mem_of_superset (hI₂.mem_nhds hs) fun t ht => h0 t ht))
  have h10 (s : ℝ) (hs : s ∈ I₂) : deriv r s ⬝ᵥ H s = 0 := by
    rw [(hr_d1 s (hI₂_sub hs)).deriv]
    simp only [dotProduct, Fin.sum_univ_four, H, Pi.smul_apply, smul_eq_mul,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons]; ring
  have h11 (s : ℝ) (hs : s ∈ I₂) : deriv r s ⬝ᵥ deriv H s = 0 := by
    rw [(hr_d1 s (hI₂_sub hs)).deriv, hH1 s hs]
    simp only [dotProduct, Fin.sum_univ_four, Pi.smul_apply, smul_eq_mul,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons]; ring
  have h12 (s : ℝ) (hs : s ∈ I₂) : deriv r s ⬝ᵥ deriv^[2] H s = deriv xFun s * deriv^[2] aFun s := by
    rw [(hr_d1 s (hI₂_sub hs)).deriv, hH2 s hs]
    simp only [dotProduct, Fin.sum_univ_four, Pi.smul_apply, smul_eq_mul,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons]; ring
  have h01 (s : ℝ) (hs : s ∈ I₂) : r s ⬝ᵥ deriv H s = 0 := by
    have h := hpair_zero (p := 0) (q := 0) (fun t _ => hr_dot_H t) s hs
    simp only [zero_add, Function.iterate_zero_apply, Function.iterate_one] at h
    rw [h10 s hs, zero_add] at h; exact h
  have h02 (s : ℝ) (hs : s ∈ I₂) : r s ⬝ᵥ deriv^[2] H s = 0 := by
    have h := hpair_zero (p := 0) (q := 1) h01 s hs
    simp only [zero_add, Nat.reduceAdd, Function.iterate_zero_apply, Function.iterate_one] at h
    rw [h11 s hs, zero_add] at h; exact h
  have h03 (s : ℝ) (hs : s ∈ I₂) : r s ⬝ᵥ deriv^[3] H s = -(deriv xFun s * deriv^[2] aFun s) := by
    have h := hpair_zero (p := 0) (q := 2) h02 s hs
    simp only [zero_add, Nat.reduceAdd, Function.iterate_zero_apply, Function.iterate_one] at h
    rw [h12 s hs] at h; linarith
  have h20 (s : ℝ) (hs : s ∈ I₂) : deriv^[2] r s ⬝ᵥ H s = 0 := by
    have h := hpair_zero (p := 1) (q := 0) h10 s hs
    simp only [zero_add, Nat.reduceAdd, Function.iterate_zero_apply, Function.iterate_one] at h
    rw [h11 s hs, add_zero] at h; exact h
  have h21 (s : ℝ) (hs : s ∈ I₂) : deriv^[2] r s ⬝ᵥ deriv H s = -(deriv xFun s * deriv^[2] aFun s) := by
    have h := hpair_zero (p := 1) (q := 1) h11 s hs
    simp only [Nat.reduceAdd, Function.iterate_one] at h
    rw [h12 s hs] at h; linarith
  have h30 (s : ℝ) (hs : s ∈ I₂) : deriv^[3] r s ⬝ᵥ H s = deriv xFun s * deriv^[2] aFun s := by
    have h := hpair_zero (p := 2) (q := 0) h20 s hs
    simp only [zero_add, Nat.reduceAdd, Function.iterate_zero_apply, Function.iterate_one] at h
    rw [h21 s hs] at h; linarith
  -- Hence `(frameMat r s).det ≠ 0` on `I₂` via triangular pairing `(frameMat r s)ᵀ * HMat s`!
  have hdet_r (s : ℝ) (hs : s ∈ I₂) : (frameMat r s).det ≠ 0 := by
    let HMat : Matrix (Fin 4) (Fin 4) ℝ := (Matrix.of ![deriv^[3] H s, deriv^[2] H s, deriv H s, H s])ᵀ
    let P : Matrix (Fin 4) (Fin 4) ℝ := (frameMat r s)ᵀ * HMat
    have hP_entry (i j : Fin 4) : P i j =
        (![r s, deriv r s, deriv^[2] r s, deriv^[3] r s] i) ⬝ᵥ
        (![deriv^[3] H s, deriv^[2] H s, deriv H s, H s] j) := by
      simp [P, frameMat, HMat, Matrix.mul_apply, dotProduct]
    have hP_tri : P.BlockTriangular (OrderDual.toDual) := by
      intro i j hij
      rw [OrderDual.toDual_lt_toDual] at hij
      rw [hP_entry]
      fin_cases i <;> fin_cases j <;> simp at hij ⊢
      · exact h02 s hs
      · exact h01 s hs
      · exact hr_dot_H s
      · exact h11 s hs
      · exact h10 s hs
      · exact h20 s hs
    have hP_det : P.det = (deriv xFun s * deriv^[2] aFun s) ^ 4 := by
      rw [Matrix.det_of_isLowerTriangular P hP_tri, Fin.prod_univ_four]
      simp only [hP_entry, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        h03 s hs, h12 s hs, h21 s hs, h30 s hs]
      ring
    have hP_ne : P.det ≠ 0 := by
      rw [hP_det]; exact pow_ne_zero 4 (mul_ne_zero (hx1_ne s hs) (ha2_ne s (hI₂_sub hs)))
    intro h0; apply hP_ne
    dsimp [P]; rw [Matrix.det_mul, Matrix.det_transpose, h0, zero_mul]
  -- Coordinate 0 of `r` is identically 1, so `deriv^[4] r s ∈ span(r', r'', r''')`!
  have hr_iter0 (n : ℕ) (hn : 1 ≤ n) : ∀ s ∈ I₂, deriv^[n] r s 0 = 0 := by
    induction n with
    | zero => omega
    | succ m ih =>
      intro s hs
      have hproj : HasDerivAt (fun t => deriv^[m] r t 0) (deriv^[m + 1] r s 0) s := by
        have hd := ((hr_iter m).differentiableOn (by simp) s hs).differentiableAt (hI₂.mem_nhds hs) |>.hasDerivAt
        have hcomp := (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) 0).hasFDerivAt.comp_hasDerivAt s hd
        have hfn : (fun t => deriv^[m] r t 0) =
            (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) 0) ∘ deriv^[m] r := rfl
        rw [hfn]; convert hcomp using 1; rw [Function.iterate_succ_apply']; rfl
      cases m with
      | zero =>
        exact hproj.unique ((hasDerivAt_const s (1 : ℝ)).congr_of_eventuallyEq
          (Filter.Eventually.of_forall fun _ => rfl))
      | succ k =>
        exact hproj.unique ((hasDerivAt_const s (0 : ℝ)).congr_of_eventuallyEq
          (Filter.mem_of_superset (hI₂.mem_nhds hs) fun t ht => ih (by omega) t ht))
  let αVec (s : ℝ) : Space := (frameMat r s)⁻¹ *ᵥ deriv^[4] r s
  have hr4 (s : ℝ) (hs : s ∈ I₂) :
      deriv^[4] r s = αVec s 1 • deriv r s + αVec s 2 • deriv^[2] r s + αVec s 3 • deriv^[3] r s := by
    have hVV : frameMat r s * (frameMat r s)⁻¹ = 1 :=
      Matrix.mul_nonsing_inv (frameMat r s) (isUnit_iff_ne_zero.mpr (hdet_r s hs))
    have hexp : deriv^[4] r s = frameMat r s *ᵥ αVec s := by
      dsimp [αVec]; rw [Matrix.mulVec_mulVec, hVV, Matrix.one_mulVec]
    rw [frameMat_mulVec] at hexp
    have h0 := congrFun hexp 0
    have h10' : deriv r s 0 = 0 := hr_iter0 1 (by decide) s hs
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, show r s 0 = 1 from rfl, h10',
      hr_iter0 2 (by decide) s hs, hr_iter0 3 (by decide) s hs,
      hr_iter0 4 (by decide) s hs, mul_one, mul_zero, add_zero] at h0
    rw [← h0, zero_smul, zero_add] at hexp; exact hexp
  -- Line vanishing, tangent vanishing, and non-degeneracy of `dG(r + t_* r')(r''')` on `I₂`!
  have hr_line_eq (s : ℝ) (hs : s ∈ I₂) (t : ℝ) :
      r s + t • deriv r s =
        ![1, xFun s + t * deriv xFun s, -deriv cFun s - (xFun s + t * deriv xFun s) * deriv aFun s,
          -cFun s + s * deriv cFun s + (xFun s + t * deriv xFun s) * (s * deriv aFun s - aFun s)] := by
    rw [(hr_d1 s (hI₂_sub hs)).deriv]
    ext i; fin_cases i <;> simp [r] <;> ring
  have hG_line (s : ℝ) (hs : s ∈ I₂) (t : ℝ) : MvPolynomial.eval (r s + t • deriv r s) G = 0 := by
    have hne := hx1_ne s hs
    have hev := hrul s (hI₁_sub (hI₂_sub hs))
    obtain ⟨ε, hε, hball_τ⟩ := Metric.eventually_nhds_iff.mp hev
    let qP : Polynomial ℝ := quarticLinePoly G (r s) (deriv r s)
    have hqP0 : qP = 0 := Polynomial.eq_zero_of_infinite_isRoot qP <| by
      let t₀ : ℝ := -xFun s / deriv xFun s
      let δt : ℝ := ε / |deriv xFun s|
      have hδt : 0 < δt := div_pos hε (abs_pos.mpr hne)
      exact (Set.Ioo_infinite (show t₀ - δt < t₀ + δt by linarith)).mono fun u hu => by
        change qP.eval u = 0
        rw [quarticLinePoly_eval', hr_line_eq s hs u]
        have hdist : dist (xFun s + u * deriv xFun s) 0 < ε := by
          rw [Real.dist_eq, sub_zero,
            show xFun s + u * deriv xFun s = (u - t₀) * deriv xFun s by dsimp [t₀]; field_simp [hne]; ring,
            abs_mul]
          have h1 : |u - t₀| < δt := abs_lt.mpr ⟨by linarith [hu.1], by linarith [hu.2]⟩
          have h2 := mul_lt_mul_of_pos_right h1 (abs_pos.mpr hne)
          rwa [show δt * |deriv xFun s| = ε by dsimp [δt]; field_simp [(abs_pos.mpr hne).ne']] at h2
        exact (hball_τ hdist).1
    rw [← quarticLinePoly_eval']; change qP.eval t = 0; rw [hqP0, Polynomial.eval_zero]
  have hdG_line (s : ℝ) (hs : s ∈ I₂) (t : ℝ) :
      fderiv ℝ (fun x => MvPolynomial.eval x G) (r s + t • deriv r s) (deriv^[2] r s) = 0 := by
    have hne := hx1_ne s hs
    have hev := hrul s (hI₁_sub (hI₂_sub hs))
    obtain ⟨ε, hε, hball_τ⟩ := Metric.eventually_nhds_iff.mp hev
    let D2 : MvPolynomial (Fin 4) ℝ :=
      ∑ i : Fin 4, MvPolynomial.C (deriv^[2] r s i) * MvPolynomial.pderiv i G
    let qP : Polynomial ℝ := quarticLinePoly D2 (r s) (deriv r s)
    have hqP_ev (u : ℝ) : qP.eval u =
        fderiv ℝ (fun x => MvPolynomial.eval x G) (r s + u • deriv r s) (deriv^[2] r s) := by
      rw [quarticLinePoly_eval', fderiv_eval_mvPoly_apply]
      simp [D2, map_sum, map_mul, MvPolynomial.eval_C]
    have hqP0 : qP = 0 := Polynomial.eq_zero_of_infinite_isRoot qP <| by
      let t₀ : ℝ := -xFun s / deriv xFun s
      let δt : ℝ := ε / |deriv xFun s|
      have hδt : 0 < δt := div_pos hε (abs_pos.mpr hne)
      exact (Set.Ioo_infinite (show t₀ - δt < t₀ + δt by linarith)).mono fun u hu => by
        change qP.eval u = 0; rw [hqP_ev u, hr_line_eq s hs u]
        have hdist : dist (xFun s + u * deriv xFun s) 0 < ε := by
          rw [Real.dist_eq, sub_zero,
            show xFun s + u * deriv xFun s = (u - t₀) * deriv xFun s by dsimp [t₀]; field_simp [hne]; ring,
            abs_mul]
          have h1 : |u - t₀| < δt := abs_lt.mpr ⟨by linarith [hu.1], by linarith [hu.2]⟩
          have h2 := mul_lt_mul_of_pos_right h1 (abs_pos.mpr hne)
          rwa [show δt * |deriv xFun s| = ε by dsimp [δt]; field_simp [(abs_pos.mpr hne).ne']] at h2
        rw [(hball_τ hdist).2.2 (deriv^[2] r s), h20 s hs, mul_zero]
    rw [← hqP_ev t, hqP0, Polynomial.eval_zero]
  have hdG_ne (s : ℝ) (hs : s ∈ I₂) :
      ∃ t : ℝ, fderiv ℝ (fun x => MvPolynomial.eval x G) (r s + t • deriv r s) (deriv^[3] r s) ≠ 0 := by
    let t₀ : ℝ := -xFun s / deriv xFun s
    refine ⟨t₀, ?_⟩
    have hτ0 : xFun s + t₀ * deriv xFun s = 0 := by dsimp [t₀]; field_simp [hx1_ne s hs]; ring
    rw [hr_line_eq s hs t₀, hτ0]
    have h0 := (hrul s (hI₁_sub (hI₂_sub hs))).self_of_nhds
    rw [h0.2.2 (deriv^[3] r s), h30 s hs]
    exact mul_ne_zero h0.2.1 (mul_ne_zero (hx1_ne s hs) (ha2_ne s (hI₂_sub hs)))
  -- 6. Apply `moving_frame_reparametrize_eq_discriminantQuartic` to `G` and pull back by `M⁻¹` to `F`!
  obtain ⟨c, A, hc_ne, hA_det, hG_disc⟩ :=
    moving_frame_reparametrize_eq_discriminantQuartic G hG_hom hs₂_I₂ hr_cd2
      (fun _ _ => rfl) hdet_r hr4 hG_line hdG_line hdG_ne
  refine ⟨c, A * M⁻¹, hc_ne, ?_, fun x => ?_⟩
  · rw [Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv]
    exact mul_ne_zero hA_det (inv_ne_zero hM_det)
  · have hMM : M * M⁻¹ = 1 := Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM_det)
    have h1 := hG_disc (M⁻¹ *ᵥ x)
    rw [eval_linPullback, Matrix.mulVec_mulVec, hMM, Matrix.one_mulVec] at h1
    simpa [Matrix.mulVec_mulVec] using h1

/-! ### Section 4: Main Public Assembly — `classicalSurfaceClassification_holds` & Unconditional Elliptic Point -/

/-- **Complete Classical Quartic Surface Classification (`HasClassicalSurfaceClassification F`):**
For every irreducible, sign-changing, non-conical, 4R-free homogeneous real quartic `F`:
1. **(Part 1 — Lemma DR):** `F` has NO smooth real hyperbolic zero (so the doubly-ruled clause
   of `HasClassicalSurfaceClassification F` holds unconditionally);
2. **(Part 2 — Lemmas D1 + D2):** if every smooth real zero of `F` is parabolic, then `F` is
   real-projectively equivalent to `TheoremQ.discriminantQuartic`. -/
public theorem classicalSurfaceClassification_holds
    (F : MvPolynomial (Fin 4) ℝ)
    (hF_hom : F.IsHomogeneous 4) (hF_irr : Irreducible F)
    (hF_sign : ∃ a b : Space, 0 < MvPolynomial.eval a F ∧ MvPolynomial.eval b F < 0)
    (hF_no4r : ¬ TheoremQ.HasProper4RLine (fun x => MvPolynomial.eval x F))
    (hF_notcone : ∀ v : Space, v ≠ 0 →
      ∃ (x : Space) (s : ℝ), MvPolynomial.eval (x + s • v) F ≠ MvPolynomial.eval x F) :
    HasClassicalSurfaceClassification F :=
  ⟨fun z e₁ e₂ hz hLz he₁ he₂ hli hneg _ =>
      lemmaDR_no_hyperbolic_zero_of_no_4R F hF_hom hF_irr hF_no4r z e₁ e₂ hz hLz he₁ he₂ hli hneg,
   fun hparab =>
      developable_nonConical_irred_quartic_eq_discriminantQuartic F hF_hom hF_irr hF_sign hF_notcone hparab⟩

/-- **Unconditional Elliptic-Point Extraction for `IsNonConicalIrredNo4RDet T`:**
Plugs `classicalSurfaceClassification_holds` into
`NonConicalIrredOvaloidBridge.nonConical_irred_no4R_has_elliptic_point`, removing the
`HasClassicalSurfaceClassification` hypothesis completely! -/
public theorem nonConical_irred_no4R_has_elliptic_point_unconditional
    (T : Tensor3 ℝ 4 4 4) (hnc : IsNonConicalIrredNo4RDet T) :
    ∃ (z : Space) (L : Space →ₗ[ℝ] ℝ), L ≠ 0 ∧
      (TheoremQ.IsEllipticPoint (fun x => -(leafMatrix T x).det) z L ∨
       TheoremQ.IsEllipticPoint (fun x => (leafMatrix T x).det) z L) := by
  let F := detPoly T
  have hF_eval (x : Space) : MvPolynomial.eval x F = (leafMatrix T x).det := eval_detPoly T x
  have hF_hom : F.IsHomogeneous 4 := detPoly_isHomogeneous T
  have hF_irr : Irreducible F := hnc.1
  have hF_sign : ∃ a b : Space, 0 < MvPolynomial.eval a F ∧ MvPolynomial.eval b F < 0 := by
    simpa only [hF_eval] using hnc.2.2.1
  have hF_no4r : ¬ TheoremQ.HasProper4RLine (fun x => MvPolynomial.eval x F) := by
    simpa only [hF_eval] using hnc.2.2.2.1
  have hF_notcone : ∀ v : Space, v ≠ 0 →
      ∃ (x : Space) (s : ℝ), MvPolynomial.eval (x + s • v) F ≠ MvPolynomial.eval x F := by
    intro v hv
    by_contra h
    push Not at h
    exact hnc.2.2.2.2 ⟨v, hv, fun x s => by simpa only [← hF_eval] using h x s⟩
  exact nonConical_irred_no4R_has_elliptic_point T hnc
    (classicalSurfaceClassification_holds F hF_hom hF_irr hF_sign hF_no4r hF_notcone)

end Maxrank444.Real

