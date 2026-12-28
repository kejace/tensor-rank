module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
import Maxrank444.Real.SemidefinitePfaffianBoxClosure
import Maxrank444.Real.R48MonsterAndHyperbolicKappaRank8
import Maxrank444.Real.DivisionDeltaDichotomy
import Maxrank444.Real.DivisionTripleLemma
import Maxrank444.Real.SemidefiniteOrientationAndBeta
import Maxrank444.Real.TheoremKSealed
import Maxrank444.Real.Rank2CurveClosureRank8
import Maxrank444.Real.RealInvariantPlaneFinal
import Maxrank444.Real.IdenticallySingularReal444
import Maxrank444.Real.QuaternionOvaloidClosure
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic

/-!
# Complete Unconditional Semidefinite Pfaffian-Box Rank-8 Closure

Proves `Maxrank444.Real.semidefinite_pfaffianBox_hasRankLe_eight`:
for every normalized (`1 ∈ span T`), non-degenerate (`¬ IsDegenerateSemidefinite T`),
non-everywhere-repeated (`¬ IsEverywhereRepeatedNormalized T`), nonnegative-determinant
(`∀ x, 0 ≤ (leafMatrix T x).det`) 4-space `T : Tensor3 ℝ 4 4 4` with an open-box
persistent rank-≤-1 Pfaffian net (`PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T`),
we have `HasRankLe T 8`.

## Proof Architecture
1. **Complex squarefreeness & simple `0R+2C` locus:** Non-degeneracy and `¬ ER` force
   `detPoly T` to be squarefree over `ℂ`, yielding a nonzero elimination polynomial
   `Δ ∈ ℝ[x₁, x₂, x₃]` vanishing on `Z₁(ℝ)` and an open nonempty simple `0R+2C` locus
   `S_simple` on which every hyperplane through `1` and `M` avoiding the finite rank-≤-2
   locus `R₂` has `HasFiniteRank3SingularLocus`.
2. **R35 Prop 4 at simple `0R+2C` slices:** Using `sixMinorVec_zero_mem_variety` and
   fixed-point-free `σ0123 = (0 1)(2 3)` reality descent, every real matrix `P` with
   `Q_P ≡ 0` on `Sym_M` splits as `hyperbolicKappaBlocks + vecMulVec u v`.
3. **Mode-B non-sign-changing factor & finite 2-plane zero locus:** Using a local Real
   Nullstellensatz, `fderiv` injectivity on `ker(Dg)`, and minimal-degree `pderiv` descent,
   `detPoly (modeB T)` has no sign-changing irreducible factor. Hence `det₂` has constant
   sign and contains at most finitely many 2-planes `Πs`.
4. **Local Pfaffian-net trichotomy on `U₂ ⊆ S_simple`:** Avoiding the finite rank-≤-2 loci
   `B₂, A₂` and the finite 2-plane set `Πs` yields a nonempty open set `U₂` where both (F1)
   and (F2) hold:
   - Case (H) closes immediately via `hyperbolic_kappa_six_plus_two_hasRankLe_eight`.
   - Case (D) yields an SO(2) family of rank-≤-2 slices (`H₂ = 0`), contradicting `hnd`.
   - Case (P) produces a rank-2 slice `S ∈ span T` with `M`-invariant `ker S`, closing via
     `SemidefinitePfaffianBoxClosure.hasRankLe_of_finite_invariant_cover`.
-/

noncomputable section
namespace Maxrank444.Real

open Matrix Polynomial Set Filter Topology
open scoped BigOperators

set_option maxHeartbeats 1200000

namespace SemidefinitePfaffianBoxComplete

private abbrev Vec := Fin 4 → ℝ
private abbrev Mat := Matrix (Fin 4) (Fin 4) ℝ

private theorem finsupp_weight_one_eq_sum {m : ℕ} (d : Fin m →₀ ℕ) :
    Finsupp.weight (1 : Fin m → ℕ) d = ∑ i : Fin m, d i := by
  rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => by simp)]
  simp

private theorem finsupp_degree_eq_sum {m : ℕ} (d : Fin m →₀ ℕ) :
    Finsupp.degree d = ∑ i : Fin m, d i := by
  rw [Finsupp.degree_apply]
  exact Finset.sum_subset (Finset.subset_univ _) fun i _ hi => Finsupp.notMem_support_iff.mp hi

private theorem finsupp_sum_eq_sum {m : ℕ} (d : Fin m →₀ ℕ) :
    (d.sum fun _ e => e) = ∑ i : Fin m, d i :=
  Finsupp.sum_fintype _ _ (fun _ => rfl)

private theorem finsupp_degree_add_single {m : ℕ} (d : Fin m →₀ ℕ) (i : Fin m) :
    Finsupp.degree (d + Finsupp.single i 1) = Finsupp.degree d + 1 := by
  rw [map_add, Finsupp.degree_single]

private theorem rank_le_two_of_adjugate_eq_zero (X : Mat) (hadj0 : X.adjugate = 0) :
    X.rank ≤ 2 := by
  by_contra hr
  have hle4 : X.rank ≤ 4 := by simpa using Matrix.rank_le_width X
  have hc : X.rank = 3 ∨ X.rank = 4 := by omega
  rcases hc with hr3 | hr4
  · obtain ⟨V, U, e, _, _, hnorm⟩ := Matrix.exists_rank_normal_form X
    have h0 : (V * X * U).adjugate = 0 := by
      rw [Matrix.adjugate_mul_distrib, Matrix.adjugate_mul_distrib, hadj0,
        Matrix.zero_mul, Matrix.mul_zero]
    rw [hnorm, Matrix.adjugate_submatrix_equiv_self] at h0
    have hsub : (Matrix.fromBlocks (1 : Matrix (Fin X.rank) (Fin X.rank) ℝ) 0 0
        (0 : Matrix (Fin (Fintype.card (Fin 4) - X.rank))
          (Fin (Fintype.card (Fin 4) - X.rank)) ℝ)).adjugate = 0 := by
      apply Matrix.submatrix_injective e.surjective e.surjective
      simpa using h0
    rw [← Matrix.diagonal_one, ← Matrix.diagonal_zero, Matrix.fromBlocks_diagonal,
      Matrix.adjugate_diagonal] at hsub
    have hpos : 0 < Fintype.card (Fin 4) - X.rank := by rw [Fintype.card_fin, hr3]; norm_num
    have he := congrFun (congrFun hsub (Sum.inr ⟨0, hpos⟩)) (Sum.inr ⟨0, hpos⟩)
    simp only [Matrix.diagonal_apply_eq, Matrix.zero_apply] at he
    have hp1 : (∏ j ∈ Finset.univ.erase (Sum.inr ⟨0, hpos⟩),
        Sum.elim (fun _ : Fin X.rank => (1 : ℝ))
          (fun _ : Fin (Fintype.card (Fin 4) - X.rank) => 0) j) = 1 :=
      Finset.prod_eq_one fun j hj => by
        cases j with
        | inl _ => rfl
        | inr j =>
          exfalso
          have hlt : j.val < 1 := lt_of_lt_of_eq j.isLt (by rw [Fintype.card_fin, hr3])
          exact (Finset.mem_erase.mp hj).1 (by congr 1; apply Fin.ext; dsimp; omega)
    rw [hp1] at he; exact one_ne_zero he
  · have hdet_ne : X.det ≠ 0 := fun h0 => by
      have hle3 : X.rank ≤ 3 := by
        obtain ⟨v, hv_ne, hv0⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
        have hker : 1 ≤ Module.finrank ℝ (LinearMap.ker X.mulVecLin) :=
          Module.finrank_pos_iff_exists_ne_zero.mpr ⟨⟨v, hv0⟩, fun h => hv_ne (congrArg Subtype.val h)⟩
        have hrn := X.mulVecLin.finrank_range_add_finrank_ker
        change X.rank + _ = _ at hrn; simp only [Module.finrank_pi, Fintype.card_fin] at hrn; omega
      omega
    have hmul := Matrix.mul_adjugate X
    rw [hadj0, Matrix.mul_zero] at hmul
    exact hdet_ne (by simpa using congrFun (congrFun hmul.symm 0) 0)

/-! ### Section 1: Polynomial, Linear Algebra, and Bézout Foundations -/

private theorem leaf_add (T : Tensor3 ℝ 4 4 4) (x y : Vec) :
    leafMatrix T (x + y) = leafMatrix T x + leafMatrix T y := by
  simp [leafMatrix, add_smul, Finset.sum_add_distrib]

private theorem leaf_smul (T : Tensor3 ℝ 4 4 4) (r : ℝ) (x : Vec) :
    leafMatrix T (r • x) = r • leafMatrix T x := by
  simp [leafMatrix, smul_smul, Finset.smul_sum]

private theorem leaf_sub (T : Tensor3 ℝ 4 4 4) (x y : Vec) :
    leafMatrix T (x - y) = leafMatrix T x - leafMatrix T y := by
  simp [leafMatrix, sub_smul, Finset.sum_sub_distrib]

private theorem modeB_mulVec_eq (T : Tensor3 ℝ 4 4 4) (v x : Vec) :
    leafMatrix (modeB T) v *ᵥ x = leafMatrix T x *ᵥ v := by
  ext i
  simp only [leafMatrix, modeB, Matrix.mulVec, dotProduct, Matrix.sum_apply,
    Matrix.smul_apply, Matrix.of_apply, smul_eq_mul, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => by ring

private theorem modeB_modeB (T : Tensor3 ℝ 4 4 4) : modeB (modeB T) = T := by
  funext k; ext i j; rfl

private theorem modeA_eq_modeB_transpose (T : Tensor3 ℝ 4 4 4) :
    modeA T = modeB (fun k => (T k).transpose) := by
  funext k; ext i j; rfl

private theorem hasRankLe_of_modeB (T : Tensor3 ℝ 4 4 4) (h : HasRankLe (modeB T) 8) :
    HasRankLe T 8 := by
  simpa only [modeB_modeB] using hasRankLe_modeB h

private theorem mvPoly_eval_finSucc_aux {n : ℕ} (P : MvPolynomial (Fin (n + 1)) ℝ)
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
            change Polynomial.eval x q = 0; rw [mvPoly_eval_finSucc_aux]
            exact h (Fin.cons x y) fun i => Fin.cases
              (by simpa using abs_sub_lt_iff.mpr ⟨by linarith [hx.2], by linarith [hx.1]⟩) hy i
        simpa [q] using congrArg (fun p : Polynomial ℝ => p.coeff d) hq

private theorem exists_mvPoly_ne_zero_in_open {n : ℕ} (P : MvPolynomial (Fin n) ℝ) (hP : P ≠ 0)
    (U : Set (Fin n → ℝ)) (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ x ∈ U, MvPolynomial.eval x P ≠ 0 := by
  obtain ⟨t₀, ht₀⟩ := hne
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU t₀ ht₀
  by_contra! hall
  exact hP (mvPoly_eq_zero_of_box P t₀ ε hε fun t ht =>
    hall t (hball (by rw [Metric.mem_ball, dist_pi_lt_iff hε]; intro i; simpa [Real.dist_eq] using ht i)))

private theorem continuous_eval_mvPoly {n : ℕ} (P : MvPolynomial (Fin n) ℝ) :
    Continuous (fun x : Fin n → ℝ => MvPolynomial.eval x P) := by
  induction P using MvPolynomial.induction_on with
  | C r => simp only [MvPolynomial.eval_C]; exact continuous_const
  | add p q hp hq => simp only [map_add]; exact hp.add hq
  | mul_X p i hp => simp only [map_mul, MvPolynomial.eval_X]; exact hp.mul (continuous_apply i)

private theorem hasFDerivAt_eval_mvPoly {m : ℕ} (F : MvPolynomial (Fin m) ℝ) (x : Fin m → ℝ) :
    HasFDerivAt (fun y : Fin m → ℝ => MvPolynomial.eval y F)
      (∑ i : Fin m, MvPolynomial.eval x (MvPolynomial.pderiv i F) •
        ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin m => ℝ) i) x := by
  induction F using MvPolynomial.induction_on with
  | C r =>
    simp only [MvPolynomial.eval_C, MvPolynomial.pderiv_C, map_zero, zero_smul,
      Finset.sum_const_zero]
    exact hasFDerivAt_const r x
  | add p q hp hq =>
    simp only [map_add, add_smul, Finset.sum_add_distrib]
    exact hp.add hq
  | mul_X p k hp =>
    have hx : HasFDerivAt (fun y : Fin m → ℝ => y k)
        (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin m => ℝ) k) x :=
      hasFDerivAt_apply k x
    have hmul := hp.mul hx
    convert hmul using 1
    · funext y; simp
    · ext v
      simp only [add_apply, smul_apply, sum_apply, ContinuousLinearMap.proj_apply, smul_eq_mul,
        MvPolynomial.pderiv_mul, MvPolynomial.pderiv_X, Pi.single_apply,
        map_add, map_mul, MvPolynomial.eval_X, add_mul, Finset.sum_add_distrib]
      have hterm1 : ∑ i : Fin m, MvPolynomial.eval x p *
          MvPolynomial.eval x (if k = i then (1 : MvPolynomial (Fin m) ℝ) else 0) * v i =
          MvPolynomial.eval x p * v k := by
        have h1 (i : Fin m) : MvPolynomial.eval x p *
            MvPolynomial.eval x (if k = i then (1 : MvPolynomial (Fin m) ℝ) else 0) * v i =
            if i = k then MvPolynomial.eval x p * v k else 0 := by
          by_cases hik : i = k
          · subst hik; simp
          · simp [hik, Ne.symm hik]
        simp_rw [h1]; simp
      have hterm2 : ∑ i : Fin m, MvPolynomial.eval x (MvPolynomial.pderiv i p) * x k * v i =
          x k * ∑ i : Fin m, MvPolynomial.eval x (MvPolynomial.pderiv i p) * v i := by
        rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => by ring
      rw [hterm1, hterm2]; ring

private theorem fderiv_eval_mvPoly_apply {m : ℕ} (F : MvPolynomial (Fin m) ℝ) (x v : Fin m → ℝ) :
    fderiv ℝ (fun y : Fin m → ℝ => MvPolynomial.eval y F) x v =
      ∑ i : Fin m, MvPolynomial.eval x (MvPolynomial.pderiv i F) * v i := by
  rw [(hasFDerivAt_eval_mvPoly F x).fderiv]
  simp [smul_eq_mul]

private theorem pderiv_eval_zero_of_nonneg {m : ℕ} (F : MvPolynomial (Fin m) ℝ)
    (hnn : ∀ y : Fin m → ℝ, 0 ≤ MvPolynomial.eval y F)
    (x : Fin m → ℝ) (hx : MvPolynomial.eval x F = 0) (i : Fin m) :
    MvPolynomial.eval x (MvPolynomial.pderiv i F) = 0 := by
  have hmin : IsLocalMin (fun y : Fin m → ℝ => MvPolynomial.eval y F) x :=
    Filter.Eventually.of_forall fun y => by
      change MvPolynomial.eval x F ≤ MvPolynomial.eval y F; rw [hx]; exact hnn y
  have hf0 := hmin.fderiv_eq_zero
  have h1 := congrArg (fun L : (Fin m → ℝ) →L[ℝ] ℝ => L (Pi.single i 1)) hf0
  rw [fderiv_eval_mvPoly_apply] at h1
  simpa [Pi.single_apply] using h1

private def affinePullback {K : Type*} [CommRing K] (a : Fin 4 → K) (M : Matrix (Fin 4) (Fin 4) K) :
    MvPolynomial (Fin 4) K →ₐ[K] MvPolynomial (Fin 4) K :=
  MvPolynomial.aeval fun i => MvPolynomial.C (a i) +
    ∑ j : Fin 4, MvPolynomial.C (M i j) * MvPolynomial.X j

private theorem eval_affinePullback {K : Type*} [CommRing K]
    (a : Fin 4 → K) (M : Matrix (Fin 4) (Fin 4) K) (F : MvPolynomial (Fin 4) K) (x : Fin 4 → K) :
    MvPolynomial.eval x (affinePullback a M F) = MvPolynomial.eval (a + M *ᵥ x) F := by
  induction F using MvPolynomial.induction_on with
  | C r => simp [affinePullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp =>
    rw [map_mul, map_mul, map_mul, hp]; congr 1
    simp [affinePullback, Matrix.mulVec, dotProduct]

private theorem affinePullback_comp {K : Type*} [CommRing K]
    (a b : Fin 4 → K) (M N : Matrix (Fin 4) (Fin 4) K) (F : MvPolynomial (Fin 4) K) :
    affinePullback b N (affinePullback a M F) = affinePullback (a + M *ᵥ b) (M * N) F := by
  have hX (i : Fin 4) :
      affinePullback b N (affinePullback a M (MvPolynomial.X i)) =
        affinePullback (a + M *ᵥ b) (M * N) (MvPolynomial.X i) := by
    simp only [affinePullback, MvPolynomial.aeval_X, map_add, map_sum, map_mul,
      MvPolynomial.aeval_C, MvPolynomial.algebraMap_eq, Pi.add_apply, Matrix.mulVec, dotProduct,
      Matrix.mul_apply, mul_add, Finset.sum_add_distrib, Finset.mul_sum]
    rw [← add_assoc]; congr 1
    · rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl fun j _ => by ring
  induction F using MvPolynomial.induction_on with
  | C r => simp [affinePullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp => rw [map_mul, map_mul, map_mul, hp, hX i]

private theorem affinePullback_id {K : Type*} [CommRing K] (F : MvPolynomial (Fin 4) K) :
    affinePullback 0 (1 : Matrix (Fin 4) (Fin 4) K) F = F := by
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
    have := hF (MvPolynomial.mem_support_iff.mp hd)
    simpa [Finsupp.weight_apply, Finsupp.sum] using this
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

private theorem exists_invertible_matrix_with_first_col (u : Vec) (hu : u ≠ 0) :
    ∃ M : Mat, M.det ≠ 0 ∧ (fun i => M i 0) = u := by
  obtain ⟨k, hk⟩ : ∃ k : Fin 4, u k ≠ 0 := by by_contra! hall; exact hu (funext hall)
  let σ : Equiv.Perm (Fin 4) := Equiv.swap 0 k
  let M : Mat := Matrix.of fun i j => if j = 0 then u i else if i = σ j then 1 else 0
  refine ⟨M, ?_, by ext i; simp [M]⟩
  let P : Mat := M.submatrix σ id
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

private theorem exists_bezout_of_coprime_fraction {n : ℕ}
    (P Q : Polynomial (MvPolynomial (Fin n) ℝ))
    (hcop : IsCoprime (P.map (algebraMap (MvPolynomial (Fin n) ℝ) (FractionRing (MvPolynomial (Fin n) ℝ))))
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

private theorem irreducible_map_fraction_of_irreducible_deg {n : ℕ}
    {P : Polynomial (MvPolynomial (Fin n) ℝ)}
    (hP_irr : Irreducible P) (hP_deg : 1 ≤ P.natDegree) :
    Irreducible (P.map (algebraMap (MvPolynomial (Fin n) ℝ) (FractionRing (MvPolynomial (Fin n) ℝ)))) := by
  have hP_prim : P.IsPrimitive := Polynomial.isPrimitive_iff_isUnit_of_C_dvd.mpr fun r ⟨Q, hQ⟩ => by
    rcases hP_irr.isUnit_or_isUnit hQ with hrU | hQU
    · exact Polynomial.isUnit_C.mp hrU
    · exfalso; have hle := Polynomial.natDegree_mul_le (p := Polynomial.C r) (q := Q)
      rw [← hQ, Polynomial.natDegree_C, Polynomial.natDegree_eq_zero_of_isUnit hQU, add_zero] at hle; omega
  exact (Polynomial.IsPrimitive.irreducible_iff_irreducible_map_fraction_map hP_prim).mp hP_irr

private theorem exists_bezout_of_irreducible_not_dvd {n : ℕ}
    (P Q : Polynomial (MvPolynomial (Fin n) ℝ))
    (hP_irr : Irreducible P) (hP_deg : 1 ≤ P.natDegree) (hndvd : ¬ P ∣ Q) :
    ∃ (A B : Polynomial (MvPolynomial (Fin n) ℝ)) (D : MvPolynomial (Fin n) ℝ),
      D ≠ 0 ∧ A * P + B * Q = Polynomial.C D := by
  let R := MvPolynomial (Fin n) ℝ; let K := FractionRing R; let ι : R →+* K := algebraMap R K
  have hP_prim : P.IsPrimitive := Polynomial.isPrimitive_iff_isUnit_of_C_dvd.mpr fun r ⟨Q', hQ'⟩ => by
    rcases hP_irr.isUnit_or_isUnit hQ' with hrU | hQU
    · exact Polynomial.isUnit_C.mp hrU
    · exfalso; have hle := Polynomial.natDegree_mul_le (p := Polynomial.C r) (q := Q')
      rw [← hQ', Polynomial.natDegree_C, Polynomial.natDegree_eq_zero_of_isUnit hQU, add_zero] at hle; omega
  have hPK_irr : Irreducible (P.map ι) :=
    (Polynomial.IsPrimitive.irreducible_iff_irreducible_map_fraction_map hP_prim).mp hP_irr
  have hndvdK : ¬ (P.map ι ∣ Q.map ι) := fun hdvd => hndvd <|
    (Polynomial.IsPrimitive.dvd_iff_fraction_map_dvd_fraction_map K hP_prim).mpr hdvd
  exact exists_bezout_of_coprime_fraction P Q (hPK_irr.coprime_iff_not_dvd.mpr hndvdK)

private theorem exists_bezout_squarefree_deriv {n : ℕ}
    (P : Polynomial (MvPolynomial (Fin n) ℝ)) (hP_mon : P.Monic)
    (hsqf : ∀ q : Polynomial (MvPolynomial (Fin n) ℝ), Irreducible q → ¬ q ^ 2 ∣ P) :
    ∃ (A B : Polynomial (MvPolynomial (Fin n) ℝ)) (D : MvPolynomial (Fin n) ℝ),
      D ≠ 0 ∧ A * P + B * P.derivative = Polynomial.C D := by
  let R := MvPolynomial (Fin n) ℝ; let K := FractionRing R; let ι : R →+* K := algebraMap R K
  have hι_inj : Function.Injective ι := IsFractionRing.injective R K
  have hcop : IsCoprime (P.map ι) (P.derivative.map ι) := by
    rw [← Polynomial.derivative_map]
    set g := EuclideanDomain.gcd (P.map ι) (P.map ι).derivative
    have hgu : IsUnit g := by
      by_contra hnu
      have hg0 : g ≠ 0 := fun h0 => by
        have hdvd := EuclideanDomain.gcd_dvd_left (P.map ι) (P.map ι).derivative
        change g ∣ P.map ι at hdvd
        rw [h0, zero_dvd_iff] at hdvd
        exact (hP_mon.map ι).ne_zero hdvd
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
          rw [hC]; exact (isUnit_iff_ne_zero.mpr fun h0 => hq_irr.ne_zero (by rw [hC, h0, map_zero])).map Polynomial.C)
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
        ((UniqueFactorizationMonoid.irreducible_iff_prime.mp hq_irr).dvd_or_dvd hq_mul).resolve_left hq_ndvd
      have hq2 : q ^ 2 ∣ P.map ι := by
        obtain ⟨T, rfl⟩ := hqS; exact ⟨T, by rw [hS]; ring⟩
      let : NormalizedGCDMonoid R := Classical.arbitrary _
      -- Clear denominators of q to get q_int ∈ R[X] with q_int.map ι = C(ι c) * q,
      -- then pick an irreducible factor q₀ of q_int in R[X] with q ∣ q₀.map ι!
      let s_supp : Finset K := q.support.image fun k => q.coeff k
      obtain ⟨⟨c, hc_mem⟩, hc_mul⟩ := IsLocalization.exist_integer_multiples (M := nonZeroDivisors R) (S := K) s_supp id
      have hc_ne : c ≠ 0 := nonZeroDivisors.ne_zero hc_mem
      have hcoeff_int (k : ℕ) : ∃ r : R, ι r = ι c * q.coeff k := by
        by_cases hk : k ∈ q.support
        · obtain ⟨r, hr⟩ := hc_mul (q.coeff k) (Finset.mem_image.mpr ⟨k, hk, rfl⟩)
          exact ⟨r, by simpa [ι, Algebra.smul_def] using hr⟩
        · exact ⟨0, by rw [Polynomial.notMem_support_iff.mp hk, mul_zero, map_zero]⟩
      choose q_coeff hq_coeff using hcoeff_int
      let q_int : Polynomial R := ∑ k ∈ q.support, Polynomial.C (q_coeff k) * Polynomial.X ^ k
      have hq_int_map : q_int.map ι = Polynomial.C (ι c) * q := by
        ext k
        simp only [q_int, Polynomial.map_sum, Polynomial.map_mul, Polynomial.map_C,
          Polynomial.map_pow, Polynomial.map_X, Polynomial.coeff_C_mul]
        have hsc : (∑ x ∈ q.support, Polynomial.C (ι (q_coeff x)) * Polynomial.X ^ x).coeff k =
            ∑ x ∈ q.support, (Polynomial.C (ι (q_coeff x)) * Polynomial.X ^ x).coeff k :=
          map_sum (Polynomial.lcoeff K k) _ _
        rw [hsc]
        simp only [Polynomial.coeff_C_mul_X_pow]
        by_cases hk : k ∈ q.support
        · rw [Finset.sum_eq_single k (fun b _ hbk => ite_eq_right_iff.mpr fun h => (hbk h.symm).elim)
            (fun h => (h hk).elim), ite_eq_left_iff.mpr (fun h => (h rfl).elim), hq_coeff k]
        · rw [Finset.sum_eq_zero (fun b hb => ite_eq_right_iff.mpr fun h : k = b => (hk (h ▸ hb)).elim),
            Polynomial.notMem_support_iff.mp hk, mul_zero]
      have hιc_ne : ι c ≠ 0 := fun h0 => hc_ne (hι_inj (by simpa [ι] using h0))
      have hq_int_ne : q_int ≠ 0 := fun h0 =>
        mul_ne_zero (Polynomial.C_ne_zero.mpr hιc_ne) hq_irr.ne_zero
          (by rw [← hq_int_map, h0, Polynomial.map_zero])
      have hq_prime := UniqueFactorizationMonoid.irreducible_iff_prime.mp hq_irr
      have hex_q₀ : ∀ f : Polynomial R, f ≠ 0 → q ∣ f.map ι →
          ∃ q₀ : Polynomial R, Irreducible q₀ ∧ q ∣ q₀.map ι := by
        intro f hf hqf
        induction f using WfDvdMonoid.induction_on_irreducible with
        | zero => exact (hf rfl).elim
        | unit u hu =>
          exfalso; exact hq_irr.not_isUnit (isUnit_of_dvd_unit hqf (hu.map (Polynomial.mapRingHom ι)))
        | mul a r ha hr ih =>
          rw [Polynomial.map_mul] at hqf
          rcases hq_prime.dvd_or_dvd hqf with h1 | h2
          · exact ⟨r, hr, h1⟩
          · exact ih ha h2
      obtain ⟨q₀, hq₀_irr, hq_dvd_q₀⟩ := hex_q₀ q_int hq_int_ne ⟨Polynomial.C (ι c), by rw [hq_int_map, mul_comm]⟩
      have hq₀_ne : q₀.map ι ≠ 0 := fun h0 => hq₀_irr.ne_zero
        (Polynomial.map_injective ι hι_inj (by simpa using h0))
      have hq₀_deg : 1 ≤ q₀.natDegree := by
        have hle := Polynomial.natDegree_le_of_dvd hq_dvd_q₀ hq₀_ne
        rw [Polynomial.natDegree_map_eq_of_injective hι_inj] at hle; omega
      have hq₀_prim : q₀.IsPrimitive := by
        rw [Polynomial.isPrimitive_iff_isUnit_of_C_dvd]
        intro r ⟨s, hs⟩
        rcases hq₀_irr.isUnit_or_isUnit hs with hu | hu
        · exact Polynomial.isUnit_C.mp hu
        · exfalso
          obtain ⟨u, _, hu'⟩ := Polynomial.isUnit_iff.mp hu
          have hdeg0 : q₀.natDegree = 0 := by
            rw [hs, ← hu', ← Polynomial.C_mul, Polynomial.natDegree_C]
          omega
      have hq₀_irrK : Irreducible (q₀.map ι) :=
        (Polynomial.IsPrimitive.irreducible_iff_irreducible_map_fraction_map hq₀_prim).mp hq₀_irr
      have hq₀_assoc : Associated q (q₀.map ι) := by
        obtain ⟨u, hu⟩ := hq_dvd_q₀
        rcases hq₀_irrK.isUnit_or_isUnit hu with hqu | huu
        · exact absurd hqu hq_irr.not_isUnit
        · obtain ⟨u', rfl⟩ := huu; exact ⟨u', hu.symm⟩
      have hq₀2_prim : (q₀ ^ 2).IsPrimitive := by
        rw [pow_two]; exact hq₀_prim.mul hq₀_prim
      have hq₀2_dvdK : (q₀ ^ 2).map ι ∣ P.map ι := by
        rw [Polynomial.map_pow]
        obtain ⟨u, hu⟩ := hq₀_assoc
        have hq2_assoc : Associated (q ^ 2) ((q₀.map ι) ^ 2) :=
          ⟨u ^ 2, by rw [← hu]; simp [mul_pow]⟩
        exact hq2_assoc.dvd_iff_dvd_left.mp hq2
      exact hsqf q₀ hq₀_irr ((Polynomial.IsPrimitive.dvd_iff_fraction_map_dvd_fraction_map K hq₀2_prim).mpr hq₀2_dvdK)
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

private theorem exists_finite_rankLeTwo_cover (T : Tensor3 ℝ 4 4 4)
    (hinj : Function.Injective (leafMatrix T)) (hnot : ¬ HasInfiniteProjectiveRankLeTwoLocus T) :
    ∃ R₂ : Finset Vec, (∀ p ∈ R₂, p ≠ 0 ∧ (leafMatrix T p).rank ≤ 2) ∧
      ∀ x : Vec, x ≠ 0 → (leafMatrix T x).rank ≤ 2 →
      ∃ p ∈ R₂, ∃ c : ℝ, x = c • p := by
  classical
  let E := {A : Mat // A ∈ rankLeTwoSliceLocus T ∧ A ≠ 0}
  let rel : Setoid E :=
    { r := fun A B => ∃ t : ℝ, t ≠ 0 ∧ B.1 = t • A.1
      iseqv :=
        { refl := fun _ => ⟨1, one_ne_zero, by simp⟩
          symm := fun ⟨t, ht, h⟩ => ⟨t⁻¹, inv_ne_zero ht, by rw [h, smul_smul, inv_mul_cancel₀ ht, one_smul]⟩
          trans := fun ⟨t₁, ht₁, h₁⟩ ⟨t₂, ht₂, h₂⟩ => ⟨t₂ * t₁, mul_ne_zero ht₂ ht₁, by rw [h₂, h₁, smul_smul]⟩ } }
  let rep : Quotient rel → Mat := fun q => (Quotient.out q).1
  have hfin : (Set.range rep).Finite := by
    by_contra hinf
    refine hnot ⟨Set.range rep, hinf, by rintro _ ⟨q, rfl⟩; exact (Quotient.out q).2.1, ?_⟩
    rintro _ ⟨q₁, rfl⟩ _ ⟨q₂, rfl⟩ hne ⟨t, ht⟩
    have ht0 : t ≠ 0 := by rintro rfl; simp at ht; exact (Quotient.out q₂).2.2 ht
    exact hne (congrArg rep (by rw [← Quotient.out_eq q₁, ← Quotient.out_eq q₂]; exact Quotient.sound ⟨t, ht0, ht⟩))
  have hpre (A : Mat) (hA : A ∈ Set.range rep) : ∃ p : Vec, leafMatrix T p = A := by
    obtain ⟨q, rfl⟩ := hA; exact (Submodule.mem_span_range_iff_exists_fun ℝ).mp (Quotient.out q).2.1.1
  let R₂ : Finset Vec := hfin.toFinset.attach.image fun A => (hpre A.1 (hfin.mem_toFinset.mp A.2)).choose
  refine ⟨R₂, fun p hp => ?_, fun x hx hrk => ?_⟩
  · obtain ⟨⟨A, hA⟩, _, rfl⟩ := Finset.mem_image.mp hp
    have hA_rng : A ∈ Set.range rep := hfin.mem_toFinset.mp hA
    obtain ⟨q, hq⟩ := hA_rng
    have hspec : leafMatrix T (hpre A (hfin.mem_toFinset.mp hA)).choose = A :=
      (hpre A (hfin.mem_toFinset.mp hA)).choose_spec
    refine ⟨fun h0 => (Quotient.out q).2.2 ?_, ?_⟩
    · change rep q = 0
      rw [hq, ← hspec, h0]; simp [leafMatrix]
    · rw [hspec, ← hq]; exact (Quotient.out q).2.1.2
  · have hAx_ne : leafMatrix T x ≠ 0 := fun h0 => hx (hinj (by simpa [leafMatrix] using h0))
    let q : Quotient rel := Quotient.mk rel ⟨leafMatrix T x, ⟨(Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨x, rfl⟩, hrk⟩, hAx_ne⟩
    obtain ⟨t, _, ht⟩ := Quotient.exact (Quotient.out_eq q)
    let p : Vec := (hpre (rep q) ⟨q, rfl⟩).choose
    refine ⟨p, Finset.mem_image.mpr ⟨⟨rep q, hfin.mem_toFinset.mpr ⟨q, rfl⟩⟩, Finset.mem_attach _ _, rfl⟩, t, hinj ?_⟩
    rw [leaf_smul, (hpre (rep q) ⟨q, rfl⟩).choose_spec]
    exact ht

private theorem leafMatrix_injective_of_not_deg (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T) : Function.Injective (leafMatrix T) := by
  intro x y hxy
  by_contra hne
  have h0 : leafMatrix T (x - y) = 0 := by rw [leaf_sub, hxy, sub_self]
  exact SemidefinitePfaffianBoxClosure.leaf_ne_zero T hnd (x - y) (sub_ne_zero.mpr hne) h0

private theorem leafMatrix_modeB_injective_of_not_deg (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T) : Function.Injective (leafMatrix (modeB T)) := by
  intro x y hxy
  by_contra hne
  have h0 : leafMatrix (modeB T) (x - y) = 0 := by rw [leaf_sub, hxy, sub_self]
  exact hnd (Or.inr (Or.inr (Or.inl ⟨x - y, sub_ne_zero.mpr hne, by
    change (leafMatrix (modeB T) (x - y)).rank ≤ 1; rw [h0]; simp⟩)))

private theorem leafMatrix_modeA_injective_of_not_deg (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T) : Function.Injective (leafMatrix (modeA T)) := by
  intro x y hxy
  by_contra hne
  have h0 : leafMatrix (modeA T) (x - y) = 0 := by rw [leaf_sub, hxy, sub_self]
  exact hnd (Or.inr (Or.inl ⟨x - y, sub_ne_zero.mpr hne, by
    change (leafMatrix (modeA T) (x - y)).rank ≤ 1; rw [h0]; simp⟩))

/-! ### Section 2: Complex Squarefreeness of `detPoly T` and Simple `0R+2C` Open Locus -/

private abbrev toC : MvPolynomial (Fin 4) ℝ →+* MvPolynomial (Fin 4) ℂ :=
  MvPolynomial.map Complex.ofRealHom

private abbrev conjC : MvPolynomial (Fin 4) ℂ →+* MvPolynomial (Fin 4) ℂ :=
  MvPolynomial.map (starRingEnd ℂ)

private theorem conjC_conjC (p : MvPolynomial (Fin 4) ℂ) : conjC (conjC p) = p := by
  rw [conjC, MvPolynomial.map_map]
  have hid : (starRingEnd ℂ).comp (starRingEnd ℂ) = RingHom.id ℂ := by ext z; simp
  rw [hid, MvPolynomial.map_id]

private theorem conjC_toC (p : MvPolynomial (Fin 4) ℝ) : conjC (toC p) = toC p := by
  rw [conjC, toC, MvPolynomial.map_map]
  have hcomp : (starRingEnd ℂ).comp Complex.ofRealHom = Complex.ofRealHom := by ext r; simp
  rw [hcomp]

private theorem exists_toC_of_conjC_eq {p : MvPolynomial (Fin 4) ℂ} (hp : conjC p = p) :
    ∃ r : MvPolynomial (Fin 4) ℝ, toC r = p := by
  refine ⟨∑ d ∈ p.support, MvPolynomial.monomial d (p.coeff d).re, ?_⟩
  ext d
  rw [toC, MvPolynomial.coeff_map, MvPolynomial.coeff_sum]
  simp_rw [MvPolynomial.coeff_monomial]; rw [Finset.sum_ite_eq']
  have hre : (if d ∈ p.support then (p.coeff d).re else 0) = (p.coeff d).re := by
    split_ifs with hd
    · rfl
    · rw [MvPolynomial.notMem_support_iff.mp hd, Complex.zero_re]
  rw [hre]
  have hconj : starRingEnd ℂ (p.coeff d) = p.coeff d := by
    simpa [conjC, MvPolynomial.coeff_map] using congrArg (fun f : MvPolynomial (Fin 4) ℂ => f.coeff d) hp
  apply Complex.ext
  · simp
  · have him := congrArg Complex.im hconj
    simp only [Complex.conj_im] at him
    simp only [Complex.ofRealHom_eq_coe, Complex.ofReal_im]; linarith

private theorem isUnit_mvPoly4_iff {K : Type*} [Field K] (p : MvPolynomial (Fin 4) K) :
    IsUnit p ↔ ∃ c : K, c ≠ 0 ∧ p = MvPolynomial.C c := by
  constructor
  · rintro ⟨u, rfl⟩
    have hdeg := (isHomogeneous_of_mul (p := u.val) (q := u.inv) (n := 0)
      (by rw [u.val_inv]; exact MvPolynomial.isHomogeneous_one (Fin 4) K)
      (by rw [u.val_inv]; exact one_ne_zero)).2.2
    have heq := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp (by omega : u.val.totalDegree = 0)
    exact ⟨u.val.coeff 0, fun hc0 => u.ne_zero (by rw [heq, hc0, map_zero]), heq⟩
  · rintro ⟨c, hc, rfl⟩
    exact (isUnit_iff_ne_zero.mpr hc).map MvPolynomial.C

private theorem isHomogeneous_of_toC {r : MvPolynomial (Fin 4) ℝ} {n : ℕ}
    (h : (toC r).IsHomogeneous n) : r.IsHomogeneous n := by
  intro d hd
  apply h
  rw [toC, MvPolynomial.coeff_map]
  exact Complex.ofReal_ne_zero.mpr hd

private theorem eq_single_one_of_deg1 {d : Fin 4 →₀ ℕ} (hd : Finsupp.degree d = 1) :
    ∃ i : Fin 4, d = Finsupp.single i 1 := by
  have hsum : d 0 + d 1 + d 2 + d 3 = 1 := by
    have : d.sum (fun _ k => k) = ∑ i : Fin 4, d i := Finsupp.sum_fintype d _ (fun _ => rfl)
    rw [show Finsupp.degree d = d.sum (fun _ k => k) from rfl, this, Fin.sum_univ_four] at hd; linarith
  have hc : d 0 = 1 ∨ d 1 = 1 ∨ d 2 = 1 ∨ d 3 = 1 := by omega
  rcases hc with h | h | h | h
  · exact ⟨0, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
  · exact ⟨1, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
  · exact ⟨2, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
  · exact ⟨3, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩

private def linFormOfHom1 (L : MvPolynomial (Fin 4) ℝ) : Vec →ₗ[ℝ] ℝ where
  toFun x := ∑ i : Fin 4, L.coeff (Finsupp.single i 1) * x i
  map_add' x y := by simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' r x := by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring

private theorem eval_linFormOfHom1 {L : MvPolynomial (Fin 4) ℝ} (hL : L.IsHomogeneous 1) (x : Vec) :
    MvPolynomial.eval x L = linFormOfHom1 L x := by
  have hrep : L = ∑ i : Fin 4, MvPolynomial.C (L.coeff (Finsupp.single i 1)) * MvPolynomial.X i := by
    ext d; rw [MvPolynomial.coeff_sum]
    by_cases hd : Finsupp.degree d = 1
    · obtain ⟨i, rfl⟩ := eq_single_one_of_deg1 hd
      have hterm (j : Fin 4) :
          (MvPolynomial.C (L.coeff (Finsupp.single j 1)) * MvPolynomial.X j).coeff
            (Finsupp.single i 1) = if j = i then L.coeff (Finsupp.single i 1) else 0 := by
        rw [MvPolynomial.C_mul_X_eq_monomial, MvPolynomial.coeff_monomial]
        by_cases hji : j = i
        · subst hji; simp
        · have hne : Finsupp.single j 1 ≠ Finsupp.single i 1 := fun heq => hji (by
            have := Finsupp.ext_iff.mp heq j; simp [Finsupp.single_eq_of_ne hji] at this)
          simp [hji, hne]
      simp_rw [hterm]; simp
    · rw [hL.coeff_eq_zero hd]; symm
      refine Finset.sum_eq_zero fun j _ => ?_
      rw [MvPolynomial.C_mul_X_eq_monomial, MvPolynomial.coeff_monomial]
      have hne : Finsupp.single j 1 ≠ d := by rintro rfl; exact hd (by simp)
      simp [hne]
  conv_lhs => rw [hrep]
  simp [linFormOfHom1]

private def symmMatOfHom2 (q : MvPolynomial (Fin 4) ℝ) : Mat :=
  Matrix.of fun i j =>
    (MvPolynomial.eval (Pi.single i (1 : ℝ) + Pi.single j (1 : ℝ)) q -
     MvPolynomial.eval (Pi.single i (1 : ℝ)) q - MvPolynomial.eval (Pi.single j (1 : ℝ)) q) / 2

private theorem symmMatOfHom2_isSymm (q : MvPolynomial (Fin 4) ℝ) :
    (symmMatOfHom2 q).IsSymm := by
  ext i j; simp only [Matrix.transpose_apply, symmMatOfHom2, Matrix.of_apply, add_comm]; ring

private theorem eq_single_add_single_of_deg2 {d : Fin 4 →₀ ℕ} (hd : Finsupp.degree d = 2) :
    ∃ i j : Fin 4, d = Finsupp.single i 1 + Finsupp.single j 1 := by
  have hsum : d 0 + d 1 + d 2 + d 3 = 2 := by
    have : d.sum (fun _ k => k) = ∑ i : Fin 4, d i := Finsupp.sum_fintype d _ (fun _ => rfl)
    rw [show Finsupp.degree d = d.sum (fun _ k => k) from rfl, this, Fin.sum_univ_four] at hd; linarith
  have hc : d 0 = 2 ∨ d 1 = 2 ∨ d 2 = 2 ∨ d 3 = 2 ∨ (d 0 = 1 ∧ d 1 = 1) ∨ (d 0 = 1 ∧ d 2 = 1) ∨
      (d 0 = 1 ∧ d 3 = 1) ∨ (d 1 = 1 ∧ d 2 = 1) ∨ (d 1 = 1 ∧ d 3 = 1) ∨ (d 2 = 1 ∧ d 3 = 1) := by omega
  rcases hc with h | h | h | h | h | h | h | h | h | h
  · exact ⟨0, 0, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
  · exact ⟨1, 1, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
  · exact ⟨2, 2, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
  · exact ⟨3, 3, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
  · exact ⟨0, 1, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
  · exact ⟨0, 2, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
  · exact ⟨0, 3, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
  · exact ⟨1, 2, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
  · exact ⟨1, 3, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩
  · exact ⟨2, 3, Finsupp.ext fun k => by fin_cases k <;> simp <;> omega⟩

private theorem eval_symmMatOfHom2 {q : MvPolynomial (Fin 4) ℝ} (hq : q.IsHomogeneous 2) (x : Vec) :
    MvPolynomial.eval x q = x ⬝ᵥ (symmMatOfHom2 q *ᵥ x) := by
  have hmono (a b : Fin 4) (c : ℝ) :
      MvPolynomial.eval x (MvPolynomial.monomial (Finsupp.single a 1 + Finsupp.single b 1) c) =
        x ⬝ᵥ (symmMatOfHom2 (MvPolynomial.monomial (Finsupp.single a 1 + Finsupp.single b 1) c) *ᵥ x) := by
    have hmeval (y : Vec) :
        MvPolynomial.eval y (MvPolynomial.monomial (Finsupp.single a 1 + Finsupp.single b 1) c) =
          c * (y a * y b) := by
      rw [MvPolynomial.eval_monomial, Finsupp.prod_add_index' (fun _ => pow_zero _) (fun _ _ _ => pow_add _ _ _)]
      simp [Finsupp.prod_single_index]
    rw [hmeval x]
    have hentry (i j : Fin 4) :
        symmMatOfHom2 (MvPolynomial.monomial (Finsupp.single a 1 + Finsupp.single b 1) c) i j =
          c * ((if a = i then (1 : ℝ) else 0) * (if b = j then 1 else 0) +
               (if a = j then 1 else 0) * (if b = i then 1 else 0)) / 2 := by
      simp only [symmMatOfHom2, Matrix.of_apply, hmeval, Pi.add_apply, Pi.single_apply]; ring
    simp only [dotProduct, Matrix.mulVec, hentry]
    have hterm (i j : Fin 4) :
        x i * (c * ((if a = i then (1 : ℝ) else 0) * (if b = j then 1 else 0) +
                    (if a = j then 1 else 0) * (if b = i then 1 else 0)) / 2 * x j) =
          (c / 2) * ((if a = i then x i else 0) * (if b = j then x j else 0) +
                     (if b = i then x i else 0) * (if a = j then x j else 0)) := by
      split_ifs <;> ring
    simp_rw [Finset.mul_sum, hterm, ← Finset.mul_sum, Finset.sum_add_distrib,
      ← Finset.mul_sum, ← Finset.sum_mul]
    simp only [Finset.sum_ite_eq, Finset.mem_univ, ite_true]; ring
  have hrep : q = ∑ d ∈ q.support, MvPolynomial.monomial d (q.coeff d) := MvPolynomial.as_sum q
  have hquad_sum (s : Finset (Fin 4 →₀ ℕ)) (f : (Fin 4 →₀ ℕ) → MvPolynomial (Fin 4) ℝ) :
      x ⬝ᵥ (symmMatOfHom2 (∑ d ∈ s, f d) *ᵥ x) = ∑ d ∈ s, x ⬝ᵥ (symmMatOfHom2 (f d) *ᵥ x) := by
    have hmat : symmMatOfHom2 (∑ d ∈ s, f d) = ∑ d ∈ s, symmMatOfHom2 (f d) := by
      ext i j; simp only [symmMatOfHom2, Matrix.of_apply, Matrix.sum_apply, map_sum]
      rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, Finset.sum_div]
    rw [hmat, Matrix.sum_mulVec, dotProduct_sum]
  conv_lhs => rw [hrep, map_sum]
  conv_rhs => rw [hrep, hquad_sum]
  refine Finset.sum_congr rfl fun d hd => ?_
  have hdeg : Finsupp.degree d = 2 := by
    have := hq (MvPolynomial.mem_support_iff.mp hd)
    rw [finsupp_weight_one_eq_sum] at this
    rw [finsupp_degree_eq_sum]; exact this
  obtain ⟨a, b, rfl⟩ := eq_single_add_single_of_deg2 hdeg
  exact hmono a b (q.coeff _)

private theorem real_descent_of_associated_conjC {p : MvPolynomial (Fin 4) ℂ}
    (hp : p ≠ 0) (hassoc : Associated p (conjC p)) :
    ∃ (w : ℂ) (r : MvPolynomial (Fin 4) ℝ), w ≠ 0 ∧ toC r = MvPolynomial.C w * p := by
  obtain ⟨u, hu⟩ := hassoc
  obtain ⟨c, _, hc_eq⟩ := (isUnit_mvPoly4_iff u.val).mp u.isUnit
  have hpBar_eq : conjC p = MvPolynomial.C c * p := by rw [← hu, hc_eq, mul_comm]
  have hcc1 : starRingEnd ℂ c * c = 1 := by
    have h1 : p = MvPolynomial.C (starRingEnd ℂ c * c) * p := by
      calc p = conjC (conjC p) := (conjC_conjC p).symm
        _ = MvPolynomial.C (starRingEnd ℂ c) * conjC p := by
            conv_lhs => rw [hpBar_eq]
            rw [map_mul, show conjC (MvPolynomial.C c) =
              MvPolynomial.C (starRingEnd ℂ c) by simp [conjC]]
        _ = MvPolynomial.C (starRingEnd ℂ c * c) * p := by rw [hpBar_eq, ← mul_assoc, map_mul]
    have h2 : (MvPolynomial.C (starRingEnd ℂ c * c) - 1) * p = 0 := by
      rw [sub_mul, one_mul, sub_eq_zero]; exact h1.symm
    simpa [sub_eq_zero] using congrArg (fun f : MvPolynomial (Fin 4) ℂ => f.coeff 0)
      ((mul_eq_zero.mp h2).resolve_right hp)
  obtain ⟨w, hw_ne, hw_eq⟩ : ∃ w : ℂ, w ≠ 0 ∧ starRingEnd ℂ w * c = w := by
    by_cases hcm : c = -1
    · exact ⟨Complex.I, Complex.I_ne_zero, by rw [hcm]; simp⟩
    · exact ⟨1 + c, fun h0 => hcm (by linear_combination h0), by
        rw [map_add, map_one, add_mul, one_mul, hcc1, add_comm]⟩
  have hconj : conjC (MvPolynomial.C w * p) = MvPolynomial.C w * p := by
    rw [map_mul, show conjC (MvPolynomial.C w) = MvPolynomial.C (starRingEnd ℂ w) by simp [conjC],
      hpBar_eq, ← mul_assoc, ← map_mul, hw_eq]
  obtain ⟨r, hr⟩ := exists_toC_of_conjC_eq hconj
  exact ⟨w, r, hw_ne, hr⟩

/-- If a nonzero real homogeneous quartic `F` is not squarefree over `ℂ`, then `F` has either
a real homogeneous linear factor or equals `c * q ^ 2` for a real homogeneous quadratic `q`. -/
private theorem hom4_not_squarefree_C_cases (F : MvPolynomial (Fin 4) ℝ)
    (hF_hom : F.IsHomogeneous 4) (hF_ne : F ≠ 0)
    (p : MvPolynomial (Fin 4) ℂ) (hp_irr : Irreducible p) (hp2 : p ^ 2 ∣ toC F) :
    (∃ L G : MvPolynomial (Fin 4) ℝ, L.IsHomogeneous 1 ∧ F = L * G) ∨
    (∃ (c : ℝ) (q : MvPolynomial (Fin 4) ℝ), q.IsHomogeneous 2 ∧ F = MvPolynomial.C c * q ^ 2) := by
  have hFC_hom : (toC F).IsHomogeneous 4 := hF_hom.map Complex.ofRealHom
  have hFC_ne : toC F ≠ 0 := fun h0 =>
    hF_ne (MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective (by simpa [toC] using h0))
  obtain ⟨H, hH⟩ := hp2
  have hp2_mul : (p * (p * H)).IsHomogeneous 4 := by rwa [← mul_assoc, ← pow_two, ← hH]
  have hp_hom_d := isHomogeneous_of_mul hp2_mul (by rwa [← mul_assoc, ← pow_two, ← hH])
  have hp_hom : p.IsHomogeneous p.totalDegree := hp_hom_d.1
  have hpH_hom_d := isHomogeneous_of_mul hp_hom_d.2.1 (right_ne_zero_of_mul (by rwa [← mul_assoc, ← pow_two, ← hH]))
  have hdeg_le : p.totalDegree + p.totalDegree ≤ 4 := by omega
  have hdeg_pos : 1 ≤ p.totalDegree := by
    by_contra hlt
    have hC := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp (by omega : p.totalDegree = 0)
    exact hp_irr.not_isUnit ((isUnit_mvPoly4_iff p).mpr ⟨p.coeff 0,
      fun h0 => hp_irr.ne_zero (by rw [hC, h0, map_zero]), hC⟩)
  have hdeg_cases : p.totalDegree = 1 ∨ p.totalDegree = 2 := by omega
  rcases hdeg_cases with hd1 | hd2
  · by_cases hassoc : Associated p (conjC p)
    · left
      obtain ⟨w, L, hw, hL⟩ := real_descent_of_associated_conjC hp_irr.ne_zero hassoc
      have hL_hom : L.IsHomogeneous 1 := isHomogeneous_of_toC <| by
        rw [hL]; simpa [hd1] using (MvPolynomial.isHomogeneous_C (Fin 4) w).mul hp_hom
      have hG_conj : conjC (MvPolynomial.C w⁻¹ * (p * H)) = MvPolynomial.C w⁻¹ * (p * H) := by
        apply mul_left_cancel₀ (mul_ne_zero (fun h0 => hw (MvPolynomial.C_eq_zero.mp h0)) hp_irr.ne_zero)
        have hF_split : toC F = (MvPolynomial.C w * p) * (MvPolynomial.C w⁻¹ * (p * H)) := by
          calc toC F = MvPolynomial.C (w * w⁻¹) * (p ^ 2 * H) := by
                rw [mul_inv_cancel₀ hw, map_one, one_mul, hH]
            _ = (MvPolynomial.C w * p) * (MvPolynomial.C w⁻¹ * (p * H)) := by rw [map_mul]; ring
        have hLw : conjC (MvPolynomial.C w * p) = MvPolynomial.C w * p := by rw [← hL, conjC_toC]
        calc (MvPolynomial.C w * p) * conjC (MvPolynomial.C w⁻¹ * (p * H))
            = conjC (MvPolynomial.C w * p) * conjC (MvPolynomial.C w⁻¹ * (p * H)) := by rw [hLw]
          _ = conjC ((MvPolynomial.C w * p) * (MvPolynomial.C w⁻¹ * (p * H))) := (map_mul conjC _ _).symm
          _ = (MvPolynomial.C w * p) * (MvPolynomial.C w⁻¹ * (p * H)) := by rw [← hF_split, conjC_toC, hF_split]
      obtain ⟨G, hG⟩ := exists_toC_of_conjC_eq hG_conj
      refine ⟨L, G, hL_hom, MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective ?_⟩
      change toC F = toC (L * G)
      rw [map_mul, hL, hG, hH]
      calc p ^ 2 * H = MvPolynomial.C (w * w⁻¹) * (p ^ 2 * H) := by rw [mul_inv_cancel₀ hw, map_one, one_mul]
        _ = MvPolynomial.C w * p * (MvPolynomial.C w⁻¹ * (p * H)) := by rw [map_mul]; ring
    · right
      have hpBar_irr : Irreducible (conjC p) :=
        ⟨fun hu => hp_irr.not_isUnit (by simpa only [conjC_conjC] using hu.map conjC),
         fun a b hab => (hp_irr.isUnit_or_isUnit (by
            simpa only [conjC_conjC, map_mul] using congrArg conjC hab)).imp
            (fun ha => by simpa only [conjC_conjC] using ha.map conjC)
            (fun hb => by simpa only [conjC_conjC] using hb.map conjC)⟩
      have hpBar2_dvd : conjC p ^ 2 ∣ toC F := by
        refine ⟨conjC H, ?_⟩
        have := congrArg conjC hH
        simpa only [conjC_toC, map_mul, map_pow] using this
      have hp_prime : Prime p := UniqueFactorizationMonoid.irreducible_iff_prime.mp hp_irr
      have hpBar_prime : Prime (conjC p) := UniqueFactorizationMonoid.irreducible_iff_prime.mp hpBar_irr
      have hndvd_bar : ¬ conjC p ∣ p := by
        rintro ⟨t, ht⟩
        rcases hp_irr.isUnit_or_isUnit ht with hu | ⟨u, rfl⟩
        · exact hpBar_irr.not_isUnit hu
        · exact hassoc ⟨u⁻¹, by
            calc p * (u⁻¹ : (MvPolynomial (Fin 4) ℂ)ˣ)
                = (conjC p * (u : (MvPolynomial (Fin 4) ℂ)ˣ)) * (u⁻¹ : (MvPolynomial (Fin 4) ℂ)ˣ) := by rw [← ht]
              _ = conjC p := by rw [mul_assoc, ← Units.val_mul, mul_inv_cancel, Units.val_one, mul_one]⟩
      have hpBar_dvd_H : conjC p ∣ H := by
        have hd1' : conjC p ∣ p ^ 2 * H := hH ▸ (dvd_pow_self _ two_ne_zero).trans hpBar2_dvd
        rcases hpBar_prime.dvd_or_dvd hd1' with h1 | h2
        · exact absurd (hpBar_prime.dvd_of_dvd_pow h1) hndvd_bar
        · exact h2
      obtain ⟨H₁, hH₁⟩ := hpBar_dvd_H
      have hpBar_dvd_H₁ : conjC p ∣ H₁ := by
        obtain ⟨K, hK⟩ := hpBar2_dvd
        rw [hH, hH₁] at hK
        have hK' : p ^ 2 * H₁ = conjC p * K := mul_left_cancel₀ hpBar_irr.ne_zero (by linear_combination hK)
        rcases hpBar_prime.dvd_or_dvd ⟨K, hK'⟩ with h1 | h2
        · exact absurd (hpBar_prime.dvd_of_dvd_pow h1) hndvd_bar
        · exact h2
      obtain ⟨H₂, hH₂⟩ := hpBar_dvd_H₁
      have hpp_conj : conjC (p * conjC p) = p * conjC p := by rw [map_mul, conjC_conjC, mul_comm]
      obtain ⟨q, hq⟩ := exists_toC_of_conjC_eq hpp_conj
      have hF_q2 : toC F = toC (q ^ 2) * H₂ := by
        rw [map_pow, hq, hH, hH₁, hH₂]; ring
      have hH₂_conj : conjC H₂ = H₂ := mul_left_cancel₀
        (pow_ne_zero 2 (mul_ne_zero hp_irr.ne_zero hpBar_irr.ne_zero)) (by
          calc (p * conjC p) ^ 2 * conjC H₂ = conjC ((p * conjC p) ^ 2) * conjC H₂ := by
                rw [map_pow, hpp_conj]
            _ = conjC ((p * conjC p) ^ 2 * H₂) := (map_mul conjC _ _).symm
            _ = (p * conjC p) ^ 2 * H₂ := by
                have heq : (p * conjC p) ^ 2 * H₂ = toC F := by rw [hF_q2, map_pow, hq]
                rw [heq, conjC_toC])
      obtain ⟨C₀, hC₀⟩ := exists_toC_of_conjC_eq hH₂_conj
      have hF_eq : F = C₀ * q ^ 2 := MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective
        (by change toC F = toC (C₀ * q ^ 2); rw [map_mul, hC₀, hF_q2, mul_comm])
      have hq_hom : q.IsHomogeneous 2 := isHomogeneous_of_toC <| by
        rw [hq]
        have hpBar_hom : (conjC p).IsHomogeneous 1 := by
          simpa [hd1] using hp_hom.map (starRingEnd ℂ)
        simpa [hd1] using hp_hom.mul hpBar_hom
      have hC₀_deg : C₀.totalDegree = 0 := by
        have hm := isHomogeneous_of_mul (p := C₀) (q := q ^ 2) (n := 4) (hF_eq ▸ hF_hom) (hF_eq ▸ hF_ne)
        have hq2_hom : (q ^ 2).IsHomogeneous 4 := by simpa using hq_hom.pow 2
        have hq2_ne : q ^ 2 ≠ 0 := fun h0 => hF_ne (by rw [hF_eq, h0, mul_zero])
        have hq2_deg : (q ^ 2).totalDegree = 4 := by
          obtain ⟨d, hd⟩ := MvPolynomial.support_nonempty.mpr hq2_ne
          rw [MvPolynomial.totalDegree]; apply le_antisymm
          · exact Finset.sup_le fun e he => by
              have := hq2_hom (MvPolynomial.mem_support_iff.mp he)
              rw [finsupp_weight_one_eq_sum] at this
              rw [finsupp_sum_eq_sum]; exact le_of_eq this
          · have := hq2_hom (MvPolynomial.mem_support_iff.mp hd)
            rw [finsupp_weight_one_eq_sum] at this
            have hd4 : (d.sum fun _ e => e) = 4 := by rw [finsupp_sum_eq_sum]; exact this
            exact le_trans (ge_of_eq hd4) (Finset.le_sup (f := fun s : Fin 4 →₀ ℕ => s.sum fun _ e => e) hd)
        omega
      refine ⟨C₀.coeff 0, q, hq_hom, ?_⟩
      conv_lhs => rw [hF_eq, MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp hC₀_deg]
  · right
    have hH_deg : H.totalDegree = 0 := by omega
    have hH_C : H = MvPolynomial.C (H.coeff 0) := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp hH_deg
    have hH0_ne : H.coeff 0 ≠ 0 := fun h0 => hFC_ne (by rw [hH, hH_C, h0, map_zero, mul_zero])
    have hassoc : Associated p (conjC p) := by
      have hpBar_dvd : conjC p ∣ p ^ 2 * H := by
        rw [← hH]
        have := congrArg conjC hH
        rw [conjC_toC, map_mul, map_pow] at this
        exact ⟨conjC p * conjC H, by rw [this]; ring⟩
      have hHp : IsUnit H := (isUnit_mvPoly4_iff H).mpr ⟨H.coeff 0, hH0_ne, hH_C⟩
      have hpBar_irr : Irreducible (conjC p) :=
        ⟨fun hu => hp_irr.not_isUnit (by simpa only [conjC_conjC] using hu.map conjC),
         fun a b hab => (hp_irr.isUnit_or_isUnit (by
            simpa only [conjC_conjC, map_mul] using congrArg conjC hab)).imp
            (fun ha => by simpa only [conjC_conjC] using ha.map conjC)
            (fun hb => by simpa only [conjC_conjC] using hb.map conjC)⟩
      have hpBar_prime := UniqueFactorizationMonoid.irreducible_iff_prime.mp hpBar_irr
      have hdiv_p : conjC p ∣ p := by
        rcases hpBar_prime.dvd_or_dvd hpBar_dvd with h1 | h2
        · exact hpBar_prime.dvd_of_dvd_pow h1
        · exact absurd (isUnit_of_dvd_unit h2 hHp) hpBar_irr.not_isUnit
      obtain ⟨u, hu⟩ := hdiv_p
      rcases hp_irr.isUnit_or_isUnit hu with hbu | ⟨u', rfl⟩
      · exact absurd hbu hpBar_irr.not_isUnit
      · exact ⟨u'⁻¹, by
          calc p * (u'⁻¹ : (MvPolynomial (Fin 4) ℂ)ˣ)
              = (conjC p * (u' : (MvPolynomial (Fin 4) ℂ)ˣ)) * (u'⁻¹ : (MvPolynomial (Fin 4) ℂ)ˣ) := by rw [← hu]
            _ = conjC p := by rw [mul_assoc, ← Units.val_mul, mul_inv_cancel, Units.val_one, mul_one]⟩
    obtain ⟨w, q, hw, hq⟩ := real_descent_of_associated_conjC hp_irr.ne_zero hassoc
    have hq_hom : q.IsHomogeneous 2 := isHomogeneous_of_toC <| by
      rw [hq]; simpa [hd2] using (MvPolynomial.isHomogeneous_C (Fin 4) w).mul hp_hom
    let cH : ℂ := H.coeff 0
    have hH_C' : H = MvPolynomial.C cH := hH_C
    have hF_c : toC F = MvPolynomial.C (cH / w ^ 2) * toC (q ^ 2) := by
      rw [map_pow, hq, hH, hH_C', mul_pow, ← map_pow, ← mul_assoc, ← map_mul]
      have : cH / w ^ 2 * w ^ 2 = cH := div_mul_cancel₀ _ (pow_ne_zero 2 hw)
      rw [this]; ring
    have hc_real : starRingEnd ℂ (cH / w ^ 2) = cH / w ^ 2 := by
      have hconj := congrArg conjC hF_c
      rw [conjC_toC, map_mul, conjC_toC, show conjC (MvPolynomial.C (cH / w ^ 2)) =
        MvPolynomial.C (starRingEnd ℂ (cH / w ^ 2)) by simp [conjC]] at hconj
      have hq2_ne : toC (q ^ 2) ≠ 0 := by
        rw [map_pow, hq]; exact pow_ne_zero 2 (mul_ne_zero (fun h0 => hw (MvPolynomial.C_eq_zero.mp h0)) hp_irr.ne_zero)
      have hdiff : (MvPolynomial.C (starRingEnd ℂ (cH / w ^ 2)) -
          MvPolynomial.C (cH / w ^ 2)) * toC (q ^ 2) = 0 := by
        rw [sub_mul, sub_eq_zero]; exact hconj.symm.trans hF_c
      have hc0 := (mul_eq_zero.mp hdiff).resolve_right hq2_ne
      exact sub_eq_zero.mp (by simpa using congrArg (fun f : MvPolynomial (Fin 4) ℂ => f.coeff 0) hc0)
    let c₀ : ℝ := (cH / w ^ 2).re
    have hc₀_eq : (c₀ : ℂ) = cH / w ^ 2 := by
      apply Complex.ext
      · rfl
      · have := congrArg Complex.im hc_real
        simp only [Complex.conj_im] at this
        simp only [Complex.ofReal_im]; linarith
    refine ⟨c₀, q, hq_hom, MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective ?_⟩
    change toC F = toC (MvPolynomial.C c₀ * q ^ 2)
    rw [map_mul, show toC (MvPolynomial.C c₀) = MvPolynomial.C (c₀ : ℂ) by simp [toC], hc₀_eq, hF_c]

private theorem detPoly_squarefree_C_of_nondeg_nonER (T : Tensor3 ℝ 4 4 4)
    (h1 : (1 : Mat) ∈ Submodule.span ℝ (Set.range T))
    (hnd : ¬ IsDegenerateSemidefinite T)
    (hner : ¬ IsEverywhereRepeatedNormalized T) :
    ∀ p : MvPolynomial (Fin 4) ℂ, Irreducible p → ¬ p ^ 2 ∣ toC (detPoly T) := by
  intro p hp_irr hp2
  obtain ⟨e₀, he₀⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp h1
  have he₀' : leafMatrix T e₀ = 1 := he₀
  have hF_ne : detPoly T ≠ 0 := fun h0 => by
    have h := eval_detPoly T e₀
    rw [h0, map_zero, he₀', Matrix.det_one] at h; norm_num at h
  rcases hom4_not_squarefree_C_cases (detPoly T) (detPoly_isHomogeneous T) hF_ne p hp_irr hp2 with
    ⟨L, G, hL, hfac⟩ | ⟨c, q, hq, hfac⟩
  · refine hnd (Or.inr (Or.inr (Or.inr (Or.inl ⟨linFormOfHom1 L, fun x hx => ?_⟩))))
    have he := eval_detPoly T x
    rw [hfac, map_mul, eval_linFormOfHom1 hL, hx, zero_mul] at he
    exact he.symm
  · refine hner (isEverywhereRepeatedNormalized_of_det_eq_sq_quadric T h1 (symmMatOfHom2 q) c fun x => ?_)
    have he := eval_detPoly T x
    rw [hfac, map_mul, MvPolynomial.eval_C, map_pow, eval_symmMatOfHom2 hq] at he
    exact he.symm

/-- Normalize `T` via an invertible basis change `B` (`B *ᵥ ![1,0,0,0] = e₀`, `leafMatrix T e₀ = 1`)
to obtain a nonzero elimination polynomial `Δ ∈ ℝ[x₁, x₂, x₃]` such that:
1. For every `z ∈ Z₁(ℝ)` (with `B⁻¹ *ᵥ z = Fin.cons t y`), `MvPolynomial.eval y Δ = 0`.
2. Whenever `MvPolynomial.eval y Δ ≠ 0`, `leafMatrix T (B *ᵥ Fin.cons t y)` is simple `0R+2C`! -/
private theorem exists_simple0R2C_elim_poly (T : Tensor3 ℝ 4 4 4)
    (hnn : ∀ x : Vec, 0 ≤ (leafMatrix T x).det)
    (h1 : (1 : Mat) ∈ Submodule.span ℝ (Set.range T))
    (hnd : ¬ IsDegenerateSemidefinite T)
    (hner : ¬ IsEverywhereRepeatedNormalized T) :
    ∃ (B : Mat) (Δ : MvPolynomial (Fin 3) ℝ),
      B.det ≠ 0 ∧ leafMatrix T (B *ᵥ ![1, 0, 0, 0]) = 1 ∧ Δ ≠ 0 ∧
      (∀ t : ℝ, ∀ y : Fin 3 → ℝ,
        (leafMatrix T (B *ᵥ Fin.cons t y)).det = 0 → MvPolynomial.eval y Δ = 0) ∧
      (∀ t : ℝ, ∀ y : Fin 3 → ℝ, MvPolynomial.eval y Δ ≠ 0 →
        ∃ (a b c d : ℝ) (P : Mat), 0 < b ∧ 0 < d ∧ (a ≠ c ∨ b ≠ d) ∧ P.det ≠ 0 ∧
          P⁻¹ * leafMatrix T (B *ᵥ Fin.cons t y) * P = Div443.spectralBlocks a b c d) := by
  obtain ⟨e₀, he₀⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp h1
  have he₀' : leafMatrix T e₀ = 1 := he₀
  have he₀_ne : e₀ ≠ 0 := fun h0 => by
    have : (1 : Mat) = 0 := by rw [← he₀', h0]; simp [leafMatrix]
    exact one_ne_zero this
  obtain ⟨B, hB_det, hB0⟩ := exists_invertible_matrix_with_first_col e₀ he₀_ne
  have hBe₀ : B *ᵥ ![1, 0, 0, 0] = e₀ := by
    ext i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four, congrFun hB0 i]
  have hB1 : leafMatrix T (B *ᵥ ![1, 0, 0, 0]) = 1 := by rw [hBe₀]; exact he₀'
  let G : MvPolynomial (Fin 4) ℝ := affinePullback 0 B (detPoly T)
  have hG_hom : G.IsHomogeneous 4 := linearPullback_isHomogeneous B (detPoly_isHomogeneous T)
  have hG_eval (x : Vec) : MvPolynomial.eval x G = (leafMatrix T (B *ᵥ x)).det := by
    rw [eval_affinePullback, zero_add, eval_detPoly]
  have hG_sqf_R : ∀ q : MvPolynomial (Fin 4) ℝ, Irreducible q → ¬ q ^ 2 ∣ G := by
    intro q hq_irr ⟨H, hH⟩
    have hq_nu : ¬ IsUnit (toC q) := fun hu => by
      obtain ⟨c, hc, hqc⟩ := (isUnit_mvPoly4_iff (toC q)).mp hu
      have hconj := conjC_toC q
      rw [hqc, conjC, MvPolynomial.map_C] at hconj
      have hcc : starRingEnd ℂ c = c := by simpa using congrArg (fun f : MvPolynomial (Fin 4) ℂ => f.coeff 0) hconj
      have hc_eq : c = (c.re : ℂ) := Complex.ext rfl (by
        have := congrArg Complex.im hcc; simp only [Complex.conj_im] at this
        simp only [Complex.ofReal_im]; linarith)
      exact hq_irr.not_isUnit ((isUnit_mvPoly4_iff q).mpr ⟨c.re, fun h0 => hc (by rw [hc_eq, h0]; simp),
        MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective (by
          change toC q = toC (MvPolynomial.C c.re); rw [hqc, hc_eq]; simp [toC])⟩)
    have hq_ne : toC q ≠ 0 := fun h0 => hq_irr.ne_zero
      (MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective (by simpa [toC] using h0))
    obtain ⟨p, hp_irr, r, hqr⟩ := WfDvdMonoid.exists_irreducible_factor hq_nu hq_ne
    have hGC : toC G = affinePullback 0 (B.map Complex.ofRealHom) (toC (detPoly T)) := by
      dsimp [G]; clear hH hq_irr hq_nu hq_ne p hp_irr r hqr
      induction detPoly T using MvPolynomial.induction_on with
      | C c => simp [affinePullback, toC]
      | add a b ha hb => simp [map_add, ha, hb]
      | mul_X a i ha => rw [map_mul, map_mul, map_mul, map_mul, ha]; congr 1; simp [affinePullback, toC, Matrix.map_apply]
    have hBC_det : (B.map Complex.ofRealHom).det ≠ 0 := by
      have : (B.map Complex.ofRealHom).det = (B.det : ℂ) := by
        change (RingHom.mapMatrix Complex.ofRealHom B).det = Complex.ofRealHom B.det
        rw [← RingHom.map_det]
      rw [this]; exact Complex.ofReal_ne_zero.mpr hB_det
    let eC := affinePullbackEquiv (0 : Fin 4 → ℂ) (B.map Complex.ofRealHom) hBC_det
    have hp_dvd : p ^ 2 ∣ toC G := ⟨r ^ 2 * toC H, by
      have := congrArg toC hH; rw [map_mul, map_pow, hqr] at this; rw [this]; ring⟩
    have hp_inv_irr : Irreducible (eC.symm p) :=
      (MulEquiv.irreducible_iff eC.symm.toMulEquiv).mpr hp_irr
    have hp_inv_dvd : (eC.symm p) ^ 2 ∣ toC (detPoly T) := by
      have h1 := (eC.symm.toRingHom.map_dvd hp_dvd)
      rw [map_pow, hGC] at h1
      have hback : eC.symm (affinePullback 0 (B.map Complex.ofRealHom) (toC (detPoly T))) = toC (detPoly T) :=
        eC.symm_apply_apply (toC (detPoly T))
      change eC.symm p ^ 2 ∣ eC.symm (affinePullback 0 (B.map Complex.ofRealHom) (toC (detPoly T))) at h1
      rwa [hback] at h1
    exact detPoly_squarefree_C_of_nondeg_nonER T h1 hnd hner _ hp_inv_irr hp_inv_dvd
  let P : Polynomial (MvPolynomial (Fin 3) ℝ) := MvPolynomial.finSuccEquiv ℝ 3 G
  have hP_eval (t : ℝ) (y : Fin 3 → ℝ) :
      (P.map (MvPolynomial.eval y)).eval t = (leafMatrix T (B *ᵥ Fin.cons t y)).det := by
    rw [mvPoly_eval_finSucc_aux, hG_eval]
  have hcons_deg (n : ℕ) (d : Fin 3 →₀ ℕ) :
      Finsupp.degree (Finsupp.cons n d) = n + Finsupp.degree d := by
    rw [finsupp_degree_eq_sum, Fin.sum_univ_succ, finsupp_degree_eq_sum]
    simp [Finsupp.cons]
  have hP_deg_le : P.natDegree ≤ 4 := by
    refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun n hn => ?_
    ext d
    rw [MvPolynomial.finSuccEquiv_coeff_coeff]
    apply hG_hom.coeff_eq_zero
    rw [hcons_deg]; omega
  have hP_coeff4 : P.coeff 4 = 1 := by
    ext d
    rw [MvPolynomial.finSuccEquiv_coeff_coeff]
    by_cases hd : d = 0
    · subst hd
      have hG1 : MvPolynomial.eval ![1, 0, 0, 0] G = 1 := by rw [hG_eval, hB1, Matrix.det_one]
      have hval : MvPolynomial.eval ![1, 0, 0, 0] G = G.coeff (Finsupp.cons 4 0) := by
        rw [MvPolynomial.eval_eq', Finset.sum_eq_single (Finsupp.cons 4 0)]
        · have hc0 : (Finsupp.cons (4 : ℕ) (0 : Fin 3 →₀ ℕ)) 0 = 4 := rfl
          have hc1 : (Finsupp.cons (4 : ℕ) (0 : Fin 3 →₀ ℕ)) 1 = 0 := rfl
          have hc2 : (Finsupp.cons (4 : ℕ) (0 : Fin 3 →₀ ℕ)) 2 = 0 := rfl
          have hc3 : (Finsupp.cons (4 : ℕ) (0 : Fin 3 →₀ ℕ)) 3 = 0 := rfl
          rw [Fin.prod_univ_four, hc0, hc1, hc2, hc3]; simp
        · intro b hb hne
          by_cases h0 : b 1 = 0 ∧ b 2 = 0 ∧ b 3 = 0
          · exfalso; apply hne
            have hdeg : b 0 + b 1 + b 2 + b 3 = 4 := by
              have := hG_hom (MvPolynomial.mem_support_iff.mp hb)
              rw [finsupp_weight_one_eq_sum, Fin.sum_univ_four] at this; exact this
            ext i; fin_cases i
            · simp [Finsupp.cons]; omega
            · change b 1 = (0 : Fin 3 →₀ ℕ) 0; simpa using h0.1
            · change b 2 = (0 : Fin 3 →₀ ℕ) 1; simpa using h0.2.1
            · change b 3 = (0 : Fin 3 →₀ ℕ) 2; simpa using h0.2.2
          · push Not at h0
            have hprod0 : (∏ i : Fin 4, (![(1 : ℝ), 0, 0, 0] i) ^ b i) = 0 := by
              rw [Fin.prod_univ_four]; simp only [Matrix.cons_val_zero, Matrix.cons_val_one,
                Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, one_pow, one_mul]
              by_cases h1' : b 1 = 0
              · by_cases h2' : b 2 = 0
                · have h3' : b 3 ≠ 0 := h0 h1' h2'
                  rw [zero_pow h3', mul_zero]
                · rw [zero_pow h2', mul_zero, zero_mul]
              · rw [zero_pow h1', zero_mul, zero_mul]
            rw [hprod0, mul_zero]
        · intro hnot; rw [MvPolynomial.notMem_support_iff.mp hnot, zero_mul]
      rw [← hval, hG1]; simp
    · have hd_pos : 0 < Finsupp.degree d := by
        by_contra h0; apply hd; ext j
        have hle : d j ≤ Finsupp.degree d := by
          rw [finsupp_degree_eq_sum]
          exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)
        simp only [Finsupp.coe_zero, Pi.zero_apply]; omega
      rw [hG_hom.coeff_eq_zero]
      · simp [MvPolynomial.coeff_one, Ne.symm hd]
      · rw [hcons_deg]; omega
  have hP_deg : P.natDegree = 4 := le_antisymm hP_deg_le
    (Polynomial.le_natDegree_of_ne_zero (by rw [hP_coeff4]; exact one_ne_zero))
  have hP_mon : P.Monic := by rw [Polynomial.Monic, Polynomial.leadingCoeff, hP_deg, hP_coeff4]
  have hP_sqf : ∀ q : Polynomial (MvPolynomial (Fin 3) ℝ), Irreducible q → ¬ q ^ 2 ∣ P := by
    intro q hq_irr hq2
    let e := (MvPolynomial.finSuccEquiv ℝ 3).toRingEquiv
    exact hG_sqf_R (e.symm q) ((MulEquiv.irreducible_iff e.symm.toMulEquiv).mpr hq_irr)
      (by simpa [P, e, map_pow] using e.symm.toRingHom.map_dvd hq2)
  obtain ⟨A, B_pol, Δ, hΔ_ne, hbez⟩ := exists_bezout_squarefree_deriv P hP_mon hP_sqf
  refine ⟨B, Δ, hB_det, hB1, hΔ_ne, ?_, ?_⟩
  · intro t y hdet0
    let py : Polynomial ℝ := P.map (MvPolynomial.eval y)
    have hpy_nn : ∀ s : ℝ, 0 ≤ py.eval s := fun s => by rw [hP_eval]; exact hnn _
    have hpy_t : py.eval t = 0 := by rw [hP_eval]; exact hdet0
    have hpy_d : py.derivative.eval t = 0 := by
      have hmin : IsLocalMin (fun s : ℝ => py.eval s) t :=
        Filter.Eventually.of_forall fun s => by
          change py.eval t ≤ py.eval s; rw [hpy_t]; exact hpy_nn s
      have hd1 : HasDerivAt (fun s : ℝ => py.eval s) (py.derivative.eval t) t := py.hasDerivAt t
      rw [← hd1.deriv]; exact hmin.deriv_eq_zero
    have hmap := congrArg (fun f : Polynomial (MvPolynomial (Fin 3) ℝ) =>
      Polynomial.eval t (f.map (MvPolynomial.eval y))) hbez
    simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_C, Polynomial.eval_add,
      Polynomial.eval_mul, Polynomial.eval_C, ← Polynomial.derivative_map] at hmap
    change _ * py.eval t + _ * py.derivative.eval t = _ at hmap
    rw [hpy_t, hpy_d, mul_zero, mul_zero, add_zero] at hmap
    exact hmap.symm
  · intro t y hΔy
    let M : Mat := leafMatrix T (B *ᵥ Fin.cons t y)
    have hM_nn : ∀ r : ℝ, 0 ≤ M.charpoly.eval r := fun r => by
      rw [Matrix.eval_charpoly]
      have heq : (Matrix.scalar (Fin 4) r - M) = leafMatrix T (r • e₀ - B *ᵥ Fin.cons t y) := by
        rw [leaf_sub, leaf_smul, he₀']; ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h, M]
      rw [heq]; exact hnn _
    have hP_to_char (s : ℝ) : M.charpoly.eval s = (P.map (MvPolynomial.eval y)).eval (t - s) := by
      rw [Matrix.eval_charpoly, hP_eval]
      have h1 : B *ᵥ Fin.cons (t - s) y = B *ᵥ Fin.cons t y - s • e₀ := by
        rw [← hBe₀, ← Matrix.mulVec_smul, ← Matrix.mulVec_sub]
        congr 1; ext i; refine Fin.cases (by simp) (fun j => by simp only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Fin.cons_succ]; fin_cases j <;> simp) i
      rw [h1, leaf_sub, leaf_smul, he₀']
      have hneg : M - s • (1 : Mat) = (-1 : ℝ) • (Matrix.scalar (Fin 4) s - M) := by
        ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h, M]
      rw [hneg, Matrix.det_smul, Fintype.card_fin]; norm_num
    have hP_no_dup : ∀ z : ℂ, ((P.map (MvPolynomial.eval y)).map Complex.ofRealHom).eval z = 0 →
        ((P.map (MvPolynomial.eval y)).map Complex.ofRealHom).derivative.eval z ≠ 0 := by
      intro z hz hdz
      have hmap := congrArg (fun f : Polynomial (MvPolynomial (Fin 3) ℝ) =>
        Polynomial.eval z ((f.map (MvPolynomial.eval y)).map Complex.ofRealHom)) hbez
      simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_C, Polynomial.eval_add,
        Polynomial.eval_mul, Polynomial.eval_C, ← Polynomial.derivative_map, hz, hdz,
        mul_zero, add_zero] at hmap
      exact hΔy (Complex.ofReal_eq_zero.mp hmap.symm)
    have hchar_no_dup : ∀ z : ℂ, (M.charpoly.map Complex.ofRealHom).eval z = 0 →
        (M.charpoly.map Complex.ofRealHom).derivative.eval z ≠ 0 := by
      have hcomp : M.charpoly = (P.map (MvPolynomial.eval y)).comp (Polynomial.C t - Polynomial.X) := by
        apply Polynomial.funext; intro s; rw [hP_to_char, Polynomial.eval_comp]; simp
      intro z hz hdz
      rw [hcomp, Polynomial.map_comp, Polynomial.map_sub, Polynomial.map_C, Polynomial.map_X] at hz hdz
      rw [Polynomial.eval_comp] at hz
      simp only [Polynomial.eval_sub, Polynomial.eval_C, Polynomial.eval_X, Complex.ofRealHom_eq_coe] at hz
      rw [Polynomial.derivative_comp, Polynomial.eval_mul, Polynomial.eval_comp] at hdz
      simp only [Polynomial.derivative_sub, Polynomial.derivative_C, Polynomial.derivative_X,
        zero_sub, Polynomial.eval_neg, Polynomial.eval_one,
        Polynomial.eval_sub, Polynomial.eval_C, Polynomial.eval_X, Complex.ofRealHom_eq_coe] at hdz
      exact hP_no_dup ((t : ℂ) - z) hz (by simpa using hdz)
    rcases nonneg_monic_quartic_trichotomy M.charpoly (by simp) (Matrix.charpoly_monic M) hM_nn with
      ⟨α, β, hsq⟩ | ⟨r, q, _, _, _, hdb⟩ | ⟨m₁, m₂, hm₁, hm₂, hne, hcp⟩
    · exfalso
      let qR : Polynomial ℝ := Polynomial.X ^ 2 + Polynomial.C α * Polynomial.X + Polynomial.C β
      have hqR_deg : qR.natDegree = 2 := by
        have h1 : (Polynomial.C α * Polynomial.X + Polynomial.C β).natDegree ≤ 1 :=
          (Polynomial.natDegree_add_le _ _).trans (max_le
            ((Polynomial.natDegree_mul_le).trans (by simp)) (by simp))
        have h2 : (Polynomial.X ^ 2 : Polynomial ℝ).natDegree = 2 := Polynomial.natDegree_X_pow 2
        rw [show qR = Polynomial.X ^ 2 + (Polynomial.C α * Polynomial.X + Polynomial.C β) by dsimp [qR]; ring,
          Polynomial.natDegree_add_eq_left_of_natDegree_lt (by omega), h2]
      let qC : Polynomial ℂ := qR.map Complex.ofRealHom
      have hqC_deg : qC.degree ≠ 0 := by
        rw [Polynomial.degree_map_eq_of_injective Complex.ofReal_injective,
          Polynomial.degree_eq_natDegree (fun h0 => by rw [h0] at hqR_deg; norm_num at hqR_deg), hqR_deg]; decide
      obtain ⟨z, hz⟩ := IsAlgClosed.exists_root qC hqC_deg
      rw [Polynomial.IsRoot] at hz
      have hmap : M.charpoly.map Complex.ofRealHom = qC ^ 2 := by rw [hsq, Polynomial.map_pow]
      exact hchar_no_dup z (by rw [hmap, Polynomial.eval_pow, hz]; simp)
        (by rw [hmap, Polynomial.derivative_pow]; simp [hz])
    · exfalso
      have hmap : M.charpoly.map Complex.ofRealHom =
          (Polynomial.X - Polynomial.C (r : ℂ)) ^ 2 * q.map Complex.ofRealHom := by
        rw [hdb, Polynomial.map_mul, Polynomial.map_pow, Polynomial.map_sub, Polynomial.map_X,
          Polynomial.map_C, Complex.ofRealHom_eq_coe]
      exact hchar_no_dup (r : ℂ) (by rw [hmap]; simp)
        (by rw [hmap, Polynomial.derivative_mul, Polynomial.derivative_pow]; simp)
    · have hmap : (Div443.cMat M).charpoly = M.charpoly.map Complex.ofRealHom := by
        simp [Div443.cMat, Matrix.charpoly_map]
      have hceval (z : ℂ) : (Div443.cMat M).charpoly.eval z =
          (z • (1 : Matrix (Fin 4) (Fin 4) ℂ) - Div443.cMat M).det := by
        rw [Matrix.eval_charpoly]; congr 1; ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h]
      obtain ⟨f₁, hf₁, hker₁⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr
        (by rw [← hceval m₁, hmap, hcp]; simp)
      obtain ⟨f₂, hf₂, hker₂⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr
        (by rw [← hceval m₂, hmap, hcp]; simp)
      have he₁ : Div443.cMat M *ᵥ f₁ = m₁ • f₁ :=
        (sub_eq_zero.mp (by simpa [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] using hker₁)).symm
      have he₂ : Div443.cMat M *ᵥ f₂ = m₂ • f₂ :=
        (sub_eq_zero.mp (by simpa [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] using hker₂)).symm
      obtain ⟨hPdet, hPMP⟩ :=
        Div443.realBasisOfEigenpairs_spec M m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂
      exact ⟨m₁.re, m₁.im, m₂.re, m₂.im, Div443.realBasisOfEigenpairs f₁ f₂, hm₁, hm₂,
        by by_contra! h; exact hne (Complex.ext h.1 h.2), hPdet, hPMP⟩

/-- Every hyperplane `span(1, M, A)` through `1` and a simple `0R+2C` slice `M` (with `Δ(y) ≠ 0`)
has finitely many real projective zeros! -/
private theorem finite_projective_zeros_of_elim_ne_zero (T : Tensor3 ℝ 4 4 4)
    (B : Mat) (hB : B.det ≠ 0) (hB1 : leafMatrix T (B *ᵥ ![1, 0, 0, 0]) = 1)
    (Δ : MvPolynomial (Fin 3) ℝ)
    (hΔ_van : ∀ t : ℝ, ∀ y : Fin 3 → ℝ,
      (leafMatrix T (B *ᵥ Fin.cons t y)).det = 0 → MvPolynomial.eval y Δ = 0)
    (t₀ : ℝ) (y₀ : Fin 3 → ℝ) (hΔ0 : MvPolynomial.eval y₀ Δ ≠ 0)
    (A_vec : Vec) :
    ∃ S : Finset (Fin 3 → ℝ), ∀ c : Fin 3 → ℝ, c ≠ 0 →
      (c 0 • (1 : Mat) + c 1 • leafMatrix T (B *ᵥ Fin.cons t₀ y₀) +
        c 2 • leafMatrix T A_vec).det = 0 →
      ∃ p ∈ S, ∃ α : ℝ, c = α • p := by
  classical
  let e₀ := B *ᵥ ![1, 0, 0, 0]
  let x₀ := B *ᵥ Fin.cons t₀ y₀
  let zA := B⁻¹ *ᵥ A_vec
  let tA := zA 0
  let yA : Fin 3 → ℝ := fun j => zA j.succ
  have hA_eq : A_vec = B *ᵥ Fin.cons tA yA := by
    have hcons : Fin.cons tA yA = zA := by ext i; refine Fin.cases rfl (fun j => rfl) i
    rw [hcons, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv B (isUnit_iff_ne_zero.mpr hB), Matrix.one_mulVec]
  -- Univariate polynomial u ↦ Δ(y₀ + u • yA), nonzero since value at 0 is Δ(y₀) ≠ 0
  let pΔ : Polynomial ℝ := MvPolynomial.eval₂ Polynomial.C
    (fun j : Fin 3 => Polynomial.C (y₀ j) + Polynomial.C (yA j) * Polynomial.X) Δ
  have hpΔ_eval (u : ℝ) : pΔ.eval u = MvPolynomial.eval (y₀ + u • yA) Δ := by
    suffices ∀ f : MvPolynomial (Fin 3) ℝ,
        (MvPolynomial.eval₂ Polynomial.C
          (fun j : Fin 3 => Polynomial.C (y₀ j) + Polynomial.C (yA j) * Polynomial.X) f).eval u =
          MvPolynomial.eval (y₀ + u • yA) f from this Δ
    intro f
    induction f using MvPolynomial.induction_on with
    | C r => simp
    | add p q hp hq => rw [MvPolynomial.eval₂_add, Polynomial.eval_add, map_add, hp, hq]
    | mul_X p j hp =>
      rw [MvPolynomial.eval₂_mul, MvPolynomial.eval₂_X, Polynomial.eval_mul, map_mul,
        MvPolynomial.eval_X, hp]
      simp only [Polynomial.eval_add, Polynomial.eval_C, Polynomial.eval_mul, Polynomial.eval_X,
        Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  have hpΔ_ne : pΔ ≠ 0 := fun h0 => hΔ0 (by have := hpΔ_eval 0; rw [h0] at this; simpa using this.symm)
  -- For any fixed y, the monic degree-4 polynomial s ↦ det(B *ᵥ Fin.cons s y) has at most 4 roots
  let lineChar (y : Fin 3 → ℝ) : Polynomial ℝ :=
    (leafMatrix T (B *ᵥ Fin.cons 0 y)).charpoly.comp (-Polynomial.X)
  have hlineChar_eval (y : Fin 3 → ℝ) (s : ℝ) :
      (lineChar y).eval s = (leafMatrix T (B *ᵥ Fin.cons s y)).det := by
    simp only [lineChar, Polynomial.eval_comp, Polynomial.eval_neg, Polynomial.eval_X, Matrix.eval_charpoly]
    have h1 : B *ᵥ Fin.cons s y = s • e₀ + B *ᵥ Fin.cons 0 y := by
      dsimp [e₀]; rw [← Matrix.mulVec_smul, ← Matrix.mulVec_add]
      congr 1; ext i; refine Fin.cases (by simp) (fun j => by simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.cons_succ]; fin_cases j <;> simp) i
    have h2 : Matrix.scalar (Fin 4) (-s) - leafMatrix T (B *ᵥ Fin.cons 0 y) =
        (-1 : ℝ) • leafMatrix T (B *ᵥ Fin.cons s y) := by
      rw [h1, leaf_add, leaf_smul, hB1]; ext i j
      by_cases h : i = j
      · simp [Matrix.scalar_apply, h]; ring
      · simp [Matrix.scalar_apply, h]
    rw [h2, Matrix.det_smul, Fintype.card_fin]; norm_num
  have hlineChar_ne (y : Fin 3 → ℝ) : lineChar y ≠ 0 := fun h0 => by
    have hmon : (leafMatrix T (B *ᵥ Fin.cons 0 y)).charpoly.Monic := Matrix.charpoly_monic _
    have h1 : ∀ s : ℝ, (lineChar y).eval s =
        s ^ 4 - (leafMatrix T (B *ᵥ Fin.cons 0 y)).charpoly.coeff 3 * s ^ 3 +
        (leafMatrix T (B *ᵥ Fin.cons 0 y)).charpoly.coeff 2 * s ^ 2 -
        (leafMatrix T (B *ᵥ Fin.cons 0 y)).charpoly.coeff 1 * s +
        (leafMatrix T (B *ᵥ Fin.cons 0 y)).charpoly.coeff 0 := fun s => by
      simp only [lineChar, Polynomial.eval_comp, Polynomial.eval_neg, Polynomial.eval_X]
      have hlc : (leafMatrix T (B *ᵥ Fin.cons 0 y)).charpoly.coeff 4 = 1 := by
        simpa using hmon.coeff_natDegree
      rw [Polynomial.eval_eq_sum_range' (n := 5) (by simp)]
      simp [Finset.sum_range_succ, hlc]; ring
    have heq : lineChar y = Polynomial.X ^ 4 -
        Polynomial.C ((leafMatrix T (B *ᵥ Fin.cons 0 y)).charpoly.coeff 3) * Polynomial.X ^ 3 +
        Polynomial.C ((leafMatrix T (B *ᵥ Fin.cons 0 y)).charpoly.coeff 2) * Polynomial.X ^ 2 -
        Polynomial.C ((leafMatrix T (B *ᵥ Fin.cons 0 y)).charpoly.coeff 1) * Polynomial.X +
        Polynomial.C ((leafMatrix T (B *ᵥ Fin.cons 0 y)).charpoly.coeff 0) :=
      Polynomial.funext fun s => by rw [h1 s]; simp
    have hc : (lineChar y).coeff 4 = 1 := by
      rw [heq]; simp [Polynomial.coeff_X_pow]
    rw [h0, Polynomial.coeff_zero] at hc; exact one_ne_zero hc.symm
  let S_u : Finset ℝ := pΔ.roots.toFinset
  let S_1 : Finset (Fin 3 → ℝ) := S_u.biUnion fun u =>
    (lineChar (y₀ + u • yA)).roots.toFinset.image fun s =>
      ![s - t₀ - u * tA, 1, u]
  let S_0 : Finset (Fin 3 → ℝ) :=
    (lineChar yA).roots.toFinset.image fun s => ![s - tA, 0, 1]
  refine ⟨S_1 ∪ S_0, fun c hc hdet => ?_⟩
  have hcomb (r s u : ℝ) :
      r • (1 : Mat) + s • leafMatrix T x₀ + u • leafMatrix T A_vec =
        leafMatrix T (B *ᵥ Fin.cons (r + s * t₀ + u * tA) (s • y₀ + u • yA)) := by
    rw [← hB1, ← leaf_smul, ← leaf_smul, ← leaf_smul, ← leaf_add, ← leaf_add]
    congr 1; rw [hA_eq]; dsimp [x₀]
    rw [← Matrix.mulVec_smul, ← Matrix.mulVec_smul, ← Matrix.mulVec_smul,
      ← Matrix.mulVec_add, ← Matrix.mulVec_add]
    congr 1; ext i
    refine Fin.cases ?_ (fun j => ?_) i
    · change r * 1 + s * t₀ + u * tA = r + s * t₀ + u * tA; ring
    · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.cons_succ]
      fin_cases j <;> simp
  by_cases hc1 : c 1 ≠ 0
  · let u := c 2 / c 1
    let r := c 0 / c 1
    have hdet' : (leafMatrix T (B *ᵥ Fin.cons (r + t₀ + u * tA) (y₀ + u • yA))).det = 0 := by
      have hsc : r • (1 : Mat) + leafMatrix T x₀ + u • leafMatrix T A_vec =
          (c 1)⁻¹ • (c 0 • (1 : Mat) + c 1 • leafMatrix T x₀ + c 2 • leafMatrix T A_vec) := by
        dsimp [r, u]; ext i j; simp; field_simp [hc1]
      have h1 := hcomb r 1 u; simp only [one_mul, one_smul] at h1
      rw [← h1, hsc, Matrix.det_smul, hdet, mul_zero]
    have hu_rt : u ∈ S_u := by
      rw [Multiset.mem_toFinset, Polynomial.mem_roots hpΔ_ne, Polynomial.IsRoot, hpΔ_eval]
      exact hΔ_van _ _ hdet'
    have hs_rt : (r + t₀ + u * tA) ∈ (lineChar (y₀ + u • yA)).roots.toFinset := by
      rw [Multiset.mem_toFinset, Polynomial.mem_roots (hlineChar_ne _), Polynomial.IsRoot, hlineChar_eval]
      exact hdet'
    refine ⟨![(r + t₀ + u * tA) - t₀ - u * tA, 1, u], Finset.mem_union_left _
      (Finset.mem_biUnion.mpr ⟨u, hu_rt, Finset.mem_image.mpr ⟨_, hs_rt, rfl⟩⟩), c 1, ?_⟩
    ext i; fin_cases i
    · change c 0 = c 1 * (c 0 / c 1 + t₀ + c 2 / c 1 * tA - t₀ - c 2 / c 1 * tA); field_simp [hc1]; ring
    · change c 1 = c 1 * 1; ring
    · change c 2 = c 1 * (c 2 / c 1); field_simp [hc1]
  · push Not at hc1
    by_cases hc2 : c 2 ≠ 0
    · let r := c 0 / c 2
      have hdet' : (leafMatrix T (B *ᵥ Fin.cons (r + tA) yA)).det = 0 := by
        have hsc : r • (1 : Mat) + leafMatrix T A_vec =
            (c 2)⁻¹ • (c 0 • (1 : Mat) + c 1 • leafMatrix T x₀ + c 2 • leafMatrix T A_vec) := by
          dsimp [r]; rw [hc1]; ext i j; simp; field_simp [hc2]
        have h1 := hcomb r 0 1; simp only [zero_mul, one_mul, add_zero, zero_smul, one_smul, zero_add] at h1
        rw [← h1, hsc, Matrix.det_smul, hdet, mul_zero]
      have hs_rt : (r + tA) ∈ (lineChar yA).roots.toFinset := by
        rw [Multiset.mem_toFinset, Polynomial.mem_roots (hlineChar_ne _), Polynomial.IsRoot, hlineChar_eval]
        exact hdet'
      refine ⟨![(r + tA) - tA, 0, 1], Finset.mem_union_right _
        (Finset.mem_image.mpr ⟨_, hs_rt, rfl⟩), c 2, ?_⟩
      ext i; fin_cases i <;> simp [hc1, r, mul_div_cancel₀ _ hc2]
    · push Not at hc2
      exfalso
      have hc0 : c 0 ≠ 0 := fun h0 => hc (funext fun i => by fin_cases i <;> assumption)
      rw [hc1, hc2, zero_smul, zero_smul, add_zero, add_zero, Matrix.det_smul,
        Matrix.det_one, mul_one, Fintype.card_fin] at hdet
      exact pow_ne_zero 4 hc0 hdet

/-! ### Section 3: R35 Proposition 4 at Simple `0R+2C` Slices -/

private def sigma0123 : Equiv.Perm (Fin 4) := Equiv.swap 0 1 * Equiv.swap 2 3

private theorem sigma0123_apply (i : Fin 4) :
    sigma0123 i = ![1, 0, 3, 2] i := by
  fin_cases i <;> decide

private theorem sigma0123_invol (i : Fin 4) : sigma0123 (sigma0123 i) = i := by
  fin_cases i <;> decide

private theorem sigma0123_ne_self (i : Fin 4) : sigma0123 i ≠ i := by
  fin_cases i <;> decide

private def PcMat : Matrix (Fin 4) (Fin 4) ℂ :=
  !![1, Complex.I, 0, 0; 1, -Complex.I, 0, 0; 0, 0, 1, Complex.I; 0, 0, 1, -Complex.I]

private def PcInvMat : Matrix (Fin 4) (Fin 4) ℂ :=
  !![1 / 2, 1 / 2, 0, 0; -Complex.I / 2, Complex.I / 2, 0, 0;
     0, 0, 1 / 2, 1 / 2; 0, 0, -Complex.I / 2, Complex.I / 2]

private theorem PcMat_mul_inv : PcMat * PcInvMat = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [PcMat, PcInvMat, Matrix.mul_apply, Fin.sum_univ_four] <;> norm_num

private theorem PcInvMat_mul : PcInvMat * PcMat = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [PcMat, PcInvMat, Matrix.mul_apply, Fin.sum_univ_four] <;> norm_num

private theorem Pc_conj_reality (P : Mat) (i j : Fin 4) :
    (PcMat * P.map Complex.ofRealHom * PcInvMat) (sigma0123 i) (sigma0123 j) =
      star ((PcMat * P.map Complex.ofRealHom * PcInvMat) i j) := by
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [sigma0123_apply, PcMat, PcInvMat, Matrix.mul_apply, Matrix.vecMul, dotProduct,
      Fin.sum_univ_four, Complex.ofRealHom_eq_coe]

private theorem reality_descent_product_0123 (u v : Fin 4 → ℂ)
    (hr : ∀ i j, u (sigma0123 i) * v (sigma0123 j) = star (u i * v j)) :
    ∃ a b : Fin 4 → ℂ, (∀ i, a (sigma0123 i) = star (a i)) ∧ (∀ j, b (sigma0123 j) = star (b j)) ∧
      PersistentPfaffianNet.offdiag (vecMulVec a b) = PersistentPfaffianNet.offdiag (vecMulVec u v) := by
  classical
  by_cases hu : u = 0
  · subst u; exact ⟨0, 0, fun _ => by simp, fun _ => by simp, by ext i j; simp [PersistentPfaffianNet.offdiag]⟩
  by_cases hv : v = 0
  · subst v; exact ⟨0, 0, fun _ => by simp, fun _ => by simp, by ext i j; simp [PersistentPfaffianNet.offdiag]⟩
  obtain ⟨k, hk⟩ : ∃ k, u k ≠ 0 := Function.ne_iff.mp hu
  obtain ⟨j, hj⟩ : ∃ j, v j ≠ 0 := Function.ne_iff.mp hv
  let s : ℂ := if v j + v (sigma0123 j) ≠ 0 then v j + v (sigma0123 j)
    else Complex.I * (v j - v (sigma0123 j))
  have hs : s ≠ 0 := by
    by_cases hh : v j + v (sigma0123 j) ≠ 0
    · simpa only [s, ite_eq_left hh] using hh
    · have hh' : v j + v (sigma0123 j) = 0 := not_not.mp hh
      have he : v j - v (sigma0123 j) ≠ 0 := fun he => hj (by linear_combination (hh' + he) / 2)
      simpa only [s, ite_eq_right hh] using mul_ne_zero Complex.I_ne_zero he
  have ha : ∀ i, (u (sigma0123 i) * s) = star (u i * s) := fun i => by
    have h₁ := hr i j
    have h₂ := hr i (sigma0123 j); rw [sigma0123_invol] at h₂
    by_cases hh : v j + v (sigma0123 j) ≠ 0
    · simp only [s, ite_eq_left hh, mul_add, star_add]; rw [h₁, h₂]; ring
    · simp only [s, ite_eq_right hh]
      calc u (sigma0123 i) * (Complex.I * (v j - v (sigma0123 j)))
          = Complex.I * (u (sigma0123 i) * v j - u (sigma0123 i) * v (sigma0123 j)) := by ring
        _ = Complex.I * (star (u i * v (sigma0123 j)) - star (u i * v j)) := by rw [h₁, h₂]
        _ = star (u i * (Complex.I * (v j - v (sigma0123 j)))) := by simp [star_mul, star_sub]; ring
  refine ⟨fun i => u i * s, fun j => v j / s, ha, ?_, ?_⟩
  · intro i
    have hak := ha k
    have hnon : u (sigma0123 k) * s ≠ 0 := by rw [hak]; exact star_ne_zero.mpr (mul_ne_zero hk hs)
    apply mul_left_cancel₀ hnon
    calc (u (sigma0123 k) * s) * (v (sigma0123 i) / s) = u (sigma0123 k) * v (sigma0123 i) := by field_simp
      _ = star (u k * v i) := hr k i
      _ = star (u k * s) * star (v i / s) := by rw [← star_mul]; congr 1; field_simp
      _ = (u (sigma0123 k) * s) * star (v i / s) := by rw [hak]
  · ext i j
    by_cases hij : i = j
    · simp [PersistentPfaffianNet.offdiag, hij]
    · simp only [PersistentPfaffianNet.offdiag, hij, ↓reduceIte, vecMulVec_apply]; field_simp

private theorem reality_descent_offdiag_0123 (u v : Fin 4 → ℂ)
    (hr : ∀ i j, i ≠ j → u (sigma0123 i) * v (sigma0123 j) = star (u i * v j)) :
    ∃ a b : Fin 4 → ℂ, (∀ i, a (sigma0123 i) = star (a i)) ∧ (∀ j, b (sigma0123 j) = star (b j)) ∧
      PersistentPfaffianNet.offdiag (vecMulVec a b) = PersistentPfaffianNet.offdiag (vecMulVec u v) := by
  classical
  by_cases hrow : ∃ p, ∀ i, i ≠ p → u i = 0
  · obtain ⟨p, hp⟩ := hrow
    refine ⟨0, 0, fun _ => by simp, fun _ => by simp, ?_⟩
    ext i j; by_cases hij : i = j
    · simp [PersistentPfaffianNet.offdiag, hij]
    · simp only [PersistentPfaffianNet.offdiag, hij, ↓reduceIte, vecMulVec_apply, Pi.zero_apply, mul_zero]
      by_cases hip : i = p
      · subst hip
        have h := hr i j hij
        rw [hp (sigma0123 i) (sigma0123_ne_self i), zero_mul] at h
        exact (star_eq_zero.mp h.symm).symm
      · rw [hp i hip, zero_mul]
  by_cases hcol : ∃ p, ∀ j, j ≠ p → v j = 0
  · obtain ⟨p, hp⟩ := hcol
    refine ⟨0, 0, fun _ => by simp, fun _ => by simp, ?_⟩
    ext i j; by_cases hij : i = j
    · simp [PersistentPfaffianNet.offdiag, hij]
    · simp only [PersistentPfaffianNet.offdiag, hij, ↓reduceIte, vecMulVec_apply, Pi.zero_apply, mul_zero]
      by_cases hjp : j = p
      · subst hjp
        have h := hr i j hij
        rw [hp (sigma0123 j) (sigma0123_ne_self j), mul_zero] at h
        exact (star_eq_zero.mp h.symm).symm
      · rw [hp j hjp, mul_zero]
  push Not at hrow hcol
  by_cases hpair : ∃ k l : Fin 4, k ≠ l ∧ u k ≠ 0 ∧ v k ≠ 0 ∧ u l ≠ 0 ∧ v l ≠ 0 ∧
      ∀ i, i ≠ k → i ≠ l → u i = 0 ∧ v i = 0
  · obtain ⟨k, l, hkl, huk, hvk, hul, hvl, hs⟩ := hpair
    have horb : l = sigma0123 k := by
      by_contra hne
      have h1 := hr k l hkl
      have hne_lk : sigma0123 k ≠ k := sigma0123_ne_self k
      have hne_skl : sigma0123 k ≠ l := Ne.symm hne
      rw [(hs (sigma0123 k) hne_lk hne_skl).1, zero_mul] at h1
      exact mul_ne_zero huk hvl (star_eq_zero.mp h1.symm)
    subst horb
    fin_cases k
    · refine ⟨![u 0 * v 1, star (u 0 * v 1), 0, 0], ![1, 1, 0, 0],
        fun i => by fin_cases i <;> simp [sigma0123_apply],
        fun j => by fin_cases j <;> simp [sigma0123_apply], ?_⟩
      ext i j; have h01 := hr 0 1 (by decide)
      have hs2 := hs 2 (by decide) (by decide)
      have hs3 := hs 3 (by decide) (by decide)
      fin_cases i <;> fin_cases j <;>
        simp [PersistentPfaffianNet.offdiag, vecMulVec_apply, sigma0123_apply,
          hs2.1, hs2.2, hs3.1, hs3.2] at h01 ⊢
      exact h01.symm
    · refine ⟨![star (u 1 * v 0), u 1 * v 0, 0, 0], ![1, 1, 0, 0],
        fun i => by fin_cases i <;> simp [sigma0123_apply],
        fun j => by fin_cases j <;> simp [sigma0123_apply], ?_⟩
      ext i j; have h10 := hr 1 0 (by decide)
      have hs2 := hs 2 (by decide) (by decide)
      have hs3 := hs 3 (by decide) (by decide)
      fin_cases i <;> fin_cases j <;>
        simp [PersistentPfaffianNet.offdiag, vecMulVec_apply, sigma0123_apply,
          hs2.1, hs2.2, hs3.1, hs3.2] at h10 ⊢
      exact h10.symm
    · refine ⟨![0, 0, u 2 * v 3, star (u 2 * v 3)], ![0, 0, 1, 1],
        fun i => by fin_cases i <;> simp [sigma0123_apply],
        fun j => by fin_cases j <;> simp [sigma0123_apply], ?_⟩
      ext i j; have h23 := hr 2 3 (by decide)
      have hs0 := hs 0 (by decide) (by decide)
      have hs1 := hs 1 (by decide) (by decide)
      fin_cases i <;> fin_cases j <;>
        simp [PersistentPfaffianNet.offdiag, vecMulVec_apply, sigma0123_apply,
          hs0.1, hs0.2, hs1.1, hs1.2] at h23 ⊢
      exact h23.symm
    · refine ⟨![0, 0, star (u 3 * v 2), u 3 * v 2], ![0, 0, 1, 1],
        fun i => by fin_cases i <;> simp [sigma0123_apply],
        fun j => by fin_cases j <;> simp [sigma0123_apply], ?_⟩
      ext i j; have h32 := hr 3 2 (by decide)
      have hs0 := hs 0 (by decide) (by decide)
      have hs1 := hs 1 (by decide) (by decide)
      fin_cases i <;> fin_cases j <;>
        simp [PersistentPfaffianNet.offdiag, vecMulVec_apply, sigma0123_apply,
          hs0.1, hs0.2, hs1.1, hs1.2] at h32 ⊢
      exact h32.symm
  · have hd (k : Fin 4) (huk : u k ≠ 0) (hvk : v k ≠ 0) :
        u (sigma0123 k) * v (sigma0123 k) = star (u k * v k) := by
      by_cases hb : ∃ i j : Fin 4, k ≠ i ∧ k ≠ j ∧ i ≠ j ∧ u i ≠ 0 ∧ v j ≠ 0
      · obtain ⟨i, j, hki, hkj, hij, hi, hj⟩ := hb
        apply mul_right_cancel₀ (star_ne_zero.mpr (mul_ne_zero hi hj))
        calc (u (sigma0123 k) * v (sigma0123 k)) * star (u i * v j)
            = (u (sigma0123 k) * v (sigma0123 j)) * (u (sigma0123 i) * v (sigma0123 k)) := by
              rw [← hr i j hij]; ring
          _ = star (u k * v j) * star (u i * v k) := by rw [hr k j hkj, hr i k hki.symm]
          _ = star (u k * v k) * star (u i * v j) := by simp only [← star_mul]; congr 1; ring
      · obtain ⟨i, hik, hi⟩ := hrow k
        obtain ⟨j, hjk, hj⟩ := hcol k
        have hij : i = j := by by_contra hij; exact hb ⟨i, j, hik.symm, hjk.symm, hij, hi, hj⟩
        subst j; exfalso; apply hpair
        refine ⟨k, i, hik.symm, huk, hvk, hi, hj, fun t htk hti => ⟨?_, ?_⟩⟩
        · by_contra ht; exact hb ⟨t, i, htk.symm, hik.symm, hti, ht, hj⟩
        · by_contra ht; exact hb ⟨i, t, hik.symm, htk.symm, hti.symm, hi, ht⟩
    apply reality_descent_product_0123 u v
    intro i j
    by_cases hij : i = j
    · subst j
      by_cases hi : u i * v i = 0
      · by_cases hs : u (sigma0123 i) * v (sigma0123 i) = 0
        · simp only [hi, hs, star_zero]
        · have he := hd (sigma0123 i) (mul_ne_zero_iff.mp hs).1 (mul_ne_zero_iff.mp hs).2
          rw [sigma0123_invol, hi] at he
          exact False.elim (hs (star_eq_zero.mp he.symm))
      · exact hd i (mul_ne_zero_iff.mp hi).1 (mul_ne_zero_iff.mp hi).2
    · exact hr i j hij

/-- **R35 Proposition 4 (at simple `0R+2C`):** If `Q_P(Ω) = 0` for all `Ω ∈ Sym_M`
(`M = spectralBlocks a b c d`), then `P = hyperbolicKappaBlocks p₁ q₁ p₂ q₂ + vecMulVec u v`. -/
private theorem pfaffian_skewForm_zero_imp_conformal_add_rankOne (P : Mat)
    (hQ : ∀ X Y Z T : ℝ, Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) P) = 0) :
    ∃ (p₁ q₁ p₂ q₂ : ℝ) (u v : Vec),
      P = hyperbolicKappaBlocks p₁ q₁ p₂ q₂ + vecMulVec u v := by
  have hβ : Div443.betaVal P = 0 := by
    have h := hQ 1 0 0 0; rw [Div443.pfaffian_quadricOmega_complex] at h
    simp [Complex.normSq_apply] at h; linarith
  have hδ : Div443.deltaVal P = 0 := by
    have h := hQ 0 0 1 0; rw [Div443.pfaffian_quadricOmega_complex] at h
    simp [Complex.normSq_apply] at h; linarith
  have hpq (X Y Z T : ℝ) :
      (Div443.pVal P * ((X : ℂ) - (Y : ℂ) * Complex.I) * star ((Z : ℂ) - (T : ℂ) * Complex.I)).re +
      (Div443.qVal P * ((X : ℂ) - (Y : ℂ) * Complex.I) * ((Z : ℂ) - (T : ℂ) * Complex.I)).re = 0 := by
    have h := hQ X Y Z T; rw [Div443.pfaffian_quadricOmega_complex, hβ, hδ] at h; linarith
  have hp : Div443.pVal P = 0 := by
    have h1 := hpq 1 0 1 0; have h2 := hpq 0 (-1) 0 (-1)
    have h3 := hpq 0 (-1) 1 0; have h4 := hpq 1 0 0 (-1)
    simp at h1 h2 h3 h4; apply Complex.ext <;> simp <;> linarith
  have hq : Div443.qVal P = 0 := by
    have h1 := hpq 1 0 1 0; have h2 := hpq 0 (-1) 0 (-1)
    have h3 := hpq 0 (-1) 1 0; have h4 := hpq 1 0 0 (-1)
    simp at h1 h2 h3 h4; apply Complex.ext <;> simp <;> linarith
  let Pc := PcMat * P.map Complex.ofRealHom * PcInvMat
  have hPc_entry (i j : Fin 4) : Pc i j =
      (!![Div443.blkE P, Div443.blkEp P, Div443.blkB P, Div443.blkBp P;
          star (Div443.blkEp P), star (Div443.blkE P), star (Div443.blkBp P), star (Div443.blkB P);
          Div443.blkD P, Div443.blkDp P, Div443.blkG P, Div443.blkGp P;
          star (Div443.blkDp P), star (Div443.blkD P), star (Div443.blkGp P), star (Div443.blkG P)] :
        Matrix (Fin 4) (Fin 4) ℂ) i j := by
    fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      simp [Pc, PcMat, PcInvMat, Div443.blkE, Div443.blkEp, Div443.blkB, Div443.blkBp,
        Div443.blkD, Div443.blkDp, Div443.blkG, Div443.blkGp, Div443.planarLinear,
        Div443.planarAntilinear, Div443.diagonal11, Div443.diagonal22, Div443.cross12,
        Div443.cross21, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
        Complex.ofRealHom_eq_coe] <;> ring
  have hsix_all : ∀ i j k l : Fin 4, i ≠ j → i ≠ k → i ≠ l → j ≠ k → j ≠ l → k ≠ l →
      PersistentPfaffianNet.complementaryMinor (PersistentPfaffianNet.offdiag Pc) i j k l = 0 := by
    have hβ' : Complex.normSq (Div443.blkBp P) = Complex.normSq (Div443.blkB P) := by
      have := Div443.betaVal_eq_normSq P; linarith
    have hδ' : Complex.normSq (Div443.blkDp P) = Complex.normSq (Div443.blkD P) := by
      have := Div443.deltaVal_eq_normSq P; linarith
    have hns (z : ℂ) : z * star z = (Complex.normSq z : ℂ) := Complex.mul_conj z
    have hps : star (Div443.blkEp P) * Div443.blkGp P - star (Div443.blkB P) * Div443.blkD P = 0 := by
      have h := congrArg star hp
      simp only [Div443.pVal, star_sub, star_mul, star_star, star_zero] at h
      linear_combination h
    have hqs : star (Div443.blkBp P) * star (Div443.blkDp P) - star (Div443.blkEp P) * star (Div443.blkGp P) = 0 := by
      have h := congrArg star hq
      simp only [Div443.qVal, star_sub, star_mul, star_zero] at h
      linear_combination h
    have h0123 : PersistentPfaffianNet.complementaryMinor (PersistentPfaffianNet.offdiag Pc) 0 1 2 3 = 0 := by
      simp only [PersistentPfaffianNet.complementaryMinor, PersistentPfaffianNet.offdiag, hPc_entry,
        show (0 : Fin 4) ≠ 2 by decide, show (1 : Fin 4) ≠ 3 by decide,
        show (0 : Fin 4) ≠ 3 by decide, show (1 : Fin 4) ≠ 2 by decide, ↓reduceIte,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
      rw [hns, hns, hβ', sub_self]
    have h0213 : PersistentPfaffianNet.complementaryMinor (PersistentPfaffianNet.offdiag Pc) 0 2 1 3 = 0 := by
      simp only [PersistentPfaffianNet.complementaryMinor, PersistentPfaffianNet.offdiag, hPc_entry,
        show (0 : Fin 4) ≠ 1 by decide, show (2 : Fin 4) ≠ 3 by decide,
        show (0 : Fin 4) ≠ 3 by decide, show (2 : Fin 4) ≠ 1 by decide, ↓reduceIte,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
      unfold Div443.qVal at hq; linear_combination -hq
    have h0312 : PersistentPfaffianNet.complementaryMinor (PersistentPfaffianNet.offdiag Pc) 0 3 1 2 = 0 := by
      simp only [PersistentPfaffianNet.complementaryMinor, PersistentPfaffianNet.offdiag, hPc_entry,
        show (0 : Fin 4) ≠ 1 by decide, show (3 : Fin 4) ≠ 2 by decide,
        show (0 : Fin 4) ≠ 2 by decide, show (3 : Fin 4) ≠ 1 by decide, ↓reduceIte,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
      exact hp
    have h1203 : PersistentPfaffianNet.complementaryMinor (PersistentPfaffianNet.offdiag Pc) 1 2 0 3 = 0 := by
      simp only [PersistentPfaffianNet.complementaryMinor, PersistentPfaffianNet.offdiag, hPc_entry,
        show (1 : Fin 4) ≠ 0 by decide, show (2 : Fin 4) ≠ 3 by decide,
        show (1 : Fin 4) ≠ 3 by decide, show (2 : Fin 4) ≠ 0 by decide, ↓reduceIte,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
      exact hps
    have h1302 : PersistentPfaffianNet.complementaryMinor (PersistentPfaffianNet.offdiag Pc) 1 3 0 2 = 0 := by
      simp only [PersistentPfaffianNet.complementaryMinor, PersistentPfaffianNet.offdiag, hPc_entry,
        show (1 : Fin 4) ≠ 0 by decide, show (3 : Fin 4) ≠ 2 by decide,
        show (1 : Fin 4) ≠ 2 by decide, show (3 : Fin 4) ≠ 0 by decide, ↓reduceIte,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
      linear_combination -hqs
    have h2301 : PersistentPfaffianNet.complementaryMinor (PersistentPfaffianNet.offdiag Pc) 2 3 0 1 = 0 := by
      simp only [PersistentPfaffianNet.complementaryMinor, PersistentPfaffianNet.offdiag, hPc_entry,
        show (2 : Fin 4) ≠ 0 by decide, show (3 : Fin 4) ≠ 1 by decide,
        show (2 : Fin 4) ≠ 1 by decide, show (3 : Fin 4) ≠ 0 by decide, ↓reduceIte,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
      rw [hns, hns, hδ', sub_self]
    have hswap_r (i j k l : Fin 4) :
        PersistentPfaffianNet.complementaryMinor (PersistentPfaffianNet.offdiag Pc) j i k l =
          -PersistentPfaffianNet.complementaryMinor (PersistentPfaffianNet.offdiag Pc) i j k l := by
      simp only [PersistentPfaffianNet.complementaryMinor]; ring
    have hswap_c (i j k l : Fin 4) :
        PersistentPfaffianNet.complementaryMinor (PersistentPfaffianNet.offdiag Pc) i j l k =
          -PersistentPfaffianNet.complementaryMinor (PersistentPfaffianNet.offdiag Pc) i j k l := by
      simp only [PersistentPfaffianNet.complementaryMinor]; ring
    suffices hord : ∀ i j k l : Fin 4, i < j → k < l → i ≠ k → i ≠ l → j ≠ k → j ≠ l →
        PersistentPfaffianNet.complementaryMinor (PersistentPfaffianNet.offdiag Pc) i j k l = 0 by
      intro i j k l hij hik hil hjk hjl hkl
      rcases lt_or_gt_of_ne hij with hij' | hji' <;> rcases lt_or_gt_of_ne hkl with hkl' | hlk'
      · exact hord i j k l hij' hkl' hik hil hjk hjl
      · rw [hswap_c]; simpa using hord i j l k hij' hlk' hil hik hjl hjk
      · rw [hswap_r]; simpa using hord j i k l hji' hkl' hjk hjl hik hil
      · rw [hswap_r, hswap_c]; simpa using hord j i l k hji' hlk' hjl hjk hil hik
    intro i j k l hij hkl hik hil hjk hjl
    have h6 : (i = 0 ∧ j = 1 ∧ k = 2 ∧ l = 3) ∨ (i = 0 ∧ j = 2 ∧ k = 1 ∧ l = 3) ∨
        (i = 0 ∧ j = 3 ∧ k = 1 ∧ l = 2) ∨ (i = 1 ∧ j = 2 ∧ k = 0 ∧ l = 3) ∨
        (i = 1 ∧ j = 3 ∧ k = 0 ∧ l = 2) ∨ (i = 2 ∧ j = 3 ∧ k = 0 ∧ l = 1) := by omega
    rcases h6 with ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩
    · exact h0123
    · exact h0213
    · exact h0312
    · exact h1203
    · exact h1302
    · exact h2301
  have himg : PersistentPfaffianNet.InImage (PersistentPfaffianNet.offdiag Pc) := by
    have hmem := PersistentPfaffianNet.sixMinorVariety_classification
      (PersistentPfaffianNet.offdiag Pc) (fun i => by simp [PersistentPfaffianNet.offdiag]) hsix_all
    rcases hmem with hi | ⟨c, hc⟩ | ⟨c, hc⟩
    · exact hi
    · have hc' : PersistentPfaffianNet.InCross (sigma0123 c) (PersistentPfaffianNet.offdiag Pc) := by
        intro i j hi hj
        have h1 : Pc i j = star (Pc (sigma0123 i) (sigma0123 j)) := by
          have := Pc_conj_reality P (sigma0123 i) (sigma0123 j)
          rw [sigma0123_invol, sigma0123_invol] at this; exact this
        by_cases hij : i = j
        · simp [PersistentPfaffianNet.offdiag, hij]
        · have hsij : sigma0123 i ≠ sigma0123 j := fun h => hij (sigma0123.injective h)
          have h0 := hc (sigma0123 i) (sigma0123 j) (fun h => hi (by rw [← h, sigma0123_invol]))
            (fun h => hj (by rw [← h, sigma0123_invol]))
          simp only [PersistentPfaffianNet.offdiag, hsij, ↓reduceIte] at h0
          simp only [PersistentPfaffianNet.offdiag, hij, ↓reduceIte]
          rw [h1, h0, star_zero]
      exact PersistentPfaffianNet.cross_pair_inImage _ (fun i => by simp [PersistentPfaffianNet.offdiag])
        hc hc' (sigma0123_ne_self c).symm
    · have hc' : PersistentPfaffianNet.InBlock (sigma0123 c) (PersistentPfaffianNet.offdiag Pc) := by
        intro i
        have h1 : Pc (sigma0123 c) i = star (Pc c (sigma0123 i)) := by
          have := Pc_conj_reality P c (sigma0123 i)
          rw [sigma0123_invol] at this; exact this
        have h2 : Pc i (sigma0123 c) = star (Pc (sigma0123 i) c) := by
          have := Pc_conj_reality P (sigma0123 i) c
          rw [sigma0123_invol] at this; exact this
        constructor
        · by_cases hci : sigma0123 c = i
          · simp [PersistentPfaffianNet.offdiag, hci]
          · have h0 := (hc (sigma0123 i)).1
            have hne : c ≠ sigma0123 i := fun h => hci (by rw [h, sigma0123_invol])
            simp only [PersistentPfaffianNet.offdiag, hne, ↓reduceIte] at h0
            simp only [PersistentPfaffianNet.offdiag, hci, ↓reduceIte]
            rw [h1, h0, star_zero]
        · by_cases hci : i = sigma0123 c
          · simp [PersistentPfaffianNet.offdiag, hci]
          · have h0 := (hc (sigma0123 i)).2
            have hne : sigma0123 i ≠ c := fun h => hci (by rw [← h, sigma0123_invol])
            simp only [PersistentPfaffianNet.offdiag, hne, ↓reduceIte] at h0
            simp only [PersistentPfaffianNet.offdiag, hci, ↓reduceIte]
            rw [h2, h0, star_zero]
      exact PersistentPfaffianNet.block_pair_inImage _ (fun i => by simp [PersistentPfaffianNet.offdiag])
        hc hc' (sigma0123_ne_self c).symm
  obtain ⟨u₀, v₀, huv₀⟩ := himg
  have hreal_uv : ∀ i j, i ≠ j → u₀ (sigma0123 i) * v₀ (sigma0123 j) = star (u₀ i * v₀ j) := by
    intro i j hij
    have hsij : sigma0123 i ≠ sigma0123 j := fun h => hij (sigma0123.injective h)
    have h1 := congrFun (congrFun huv₀ (sigma0123 i)) (sigma0123 j)
    have h2 := congrFun (congrFun huv₀ i) j
    simp only [PersistentPfaffianNet.offdiag, hsij, hij, ↓reduceIte, vecMulVec_apply] at h1 h2
    rw [h1, h2]; exact Pc_conj_reality P i j
  obtain ⟨a, b, ha, hb, hab⟩ := reality_descent_offdiag_0123 u₀ v₀ hreal_uv
  have hab_Pc : PersistentPfaffianNet.offdiag (vecMulVec a b) = PersistentPfaffianNet.offdiag Pc :=
    hab.trans huv₀
  let Dmat : Matrix (Fin 4) (Fin 4) ℂ := Pc - vecMulVec a b
  have hD_off : ∀ i j, i ≠ j → Dmat i j = 0 := fun i j hij => by
    have h := congrFun (congrFun hab_Pc i) j
    simp only [PersistentPfaffianNet.offdiag, hij, ↓reduceIte] at h
    simp [Dmat, h]
  have hD_real (i : Fin 4) : Dmat (sigma0123 i) (sigma0123 i) = star (Dmat i i) := by
    dsimp only [Dmat, Pc]
    simp only [Matrix.sub_apply, vecMulVec_apply, ha, hb, star_sub, star_mul]
    rw [Pc_conj_reality P i i]; ring
  let z₁ : ℂ := Dmat 0 0
  let z₂ : ℂ := Dmat 2 2
  have hD_eq : Dmat = Matrix.diagonal ![z₁, star z₁, z₂, star z₂] := by
    ext i j
    by_cases hij : i = j
    · subst j
      fin_cases i
      · simp [z₁]
      · simpa [z₁, sigma0123_apply] using hD_real 0
      · simp [z₂]
      · simpa [z₂, sigma0123_apply] using hD_real 2
    · simp [hD_off i j hij, hij]
  let uR : Vec := fun i => (PcInvMat *ᵥ a) i |>.re
  let vR : Vec := fun j => (b ᵥ* PcMat) j |>.re
  have huR_eq (i : Fin 4) : (uR i : ℂ) = (PcInvMat *ᵥ a) i := by
    have hst : star ((PcInvMat *ᵥ a) i) = (PcInvMat *ᵥ a) i := by
      have ha1 := ha 0; have ha3 := ha 2
      simp [sigma0123_apply] at ha1 ha3
      fin_cases i <;> apply Complex.ext <;>
        simp [PcInvMat, Matrix.mulVec, dotProduct, Fin.sum_univ_four, ha1, ha3] <;> ring
    exact Complex.conj_eq_iff_re.mp hst
  have hvR_eq (j : Fin 4) : (vR j : ℂ) = (b ᵥ* PcMat) j := by
    have hst : star ((b ᵥ* PcMat) j) = (b ᵥ* PcMat) j := by
      have hb1 := hb 0; have hb3 := hb 2
      simp [sigma0123_apply] at hb1 hb3
      fin_cases j <;> apply Complex.ext <;>
        simp [PcMat, Matrix.vecMul, dotProduct, Fin.sum_univ_four, hb1, hb3]
    exact Complex.conj_eq_iff_re.mp hst
  refine ⟨z₁.re, z₁.im, z₂.re, z₂.im, uR, vR, ?_⟩
  have hback : P.map Complex.ofRealHom = PcInvMat * Pc * PcMat := by
    calc P.map Complex.ofRealHom
        = 1 * P.map Complex.ofRealHom * 1 := by simp
      _ = (PcInvMat * PcMat) * P.map Complex.ofRealHom * (PcInvMat * PcMat) := by rw [PcInvMat_mul]
      _ = PcInvMat * Pc * PcMat := by dsimp only [Pc]; simp only [Matrix.mul_assoc]
  have hPc_split : Pc = Dmat + vecMulVec a b := by simp [Dmat]
  have hD_back : PcInvMat * Dmat * PcMat = (hyperbolicKappaBlocks z₁.re z₁.im z₂.re z₂.im).map Complex.ofRealHom := by
    rw [hD_eq]; ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      simp [PcInvMat, PcMat, hyperbolicKappaBlocks, Matrix.mul_apply, Matrix.vecMul, dotProduct,
        Fin.sum_univ_four, Complex.ofRealHom_eq_coe] <;> ring
  have huv_back : PcInvMat * vecMulVec a b * PcMat = (vecMulVec uR vR).map Complex.ofRealHom := by
    ext i j
    simp only [Matrix.mul_apply, vecMulVec_apply, Matrix.map_apply, Complex.ofRealHom_eq_coe,
      Complex.ofReal_mul, huR_eq, hvR_eq, Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
    ring
  ext i j
  apply Complex.ofReal_injective
  have h1 := congrFun (congrFun hback i) j
  rw [hPc_split, Matrix.mul_add, Matrix.add_mul, hD_back, huv_back] at h1
  simpa [Complex.ofRealHom_eq_coe] using h1

/-! ### Section 4: Mode-B Non-Sign-Changing Factor Theorem & Finite 2-Plane Zero Locus -/

/-- Local Real Nullstellensatz: if `g ∈ ℝ[v₀,v₁,v₂,v₃]` is irreducible and changes sign,
and `H ∈ ℝ[v₀,v₁,v₂,v₃]` vanishes at every real zero of `g`, then `g ∣ H`. -/
private theorem dvd_of_vanishes_on_zeros_of_irred_signChanging
    (g H : MvPolynomial (Fin 4) ℝ) (hg_irr : Irreducible g)
    (hsign : ∃ a b : Vec, 0 < MvPolynomial.eval a g ∧ MvPolynomial.eval b g < 0)
    (hvan : ∀ v : Vec, MvPolynomial.eval v g = 0 → MvPolynomial.eval v H = 0) :
    g ∣ H := by
  by_contra hndvd
  obtain ⟨a, b, ha, hb⟩ := hsign
  have hba : b - a ≠ 0 := fun h0 => by have : b = a := sub_eq_zero.mp h0; rw [this] at hb; linarith
  obtain ⟨M, hM_det, hM0⟩ := exists_invertible_matrix_with_first_col (b - a) hba
  let e := affinePullbackEquiv a M hM_det
  let g' := e g; let H' := e H
  have hg'_irr : Irreducible g' := (MulEquiv.irreducible_iff e.toMulEquiv).mpr hg_irr
  have hndvd' : ¬ g' ∣ H' := fun h => hndvd (by simpa [e, g', H'] using e.symm.toRingHom.map_dvd h)
  let P := MvPolynomial.finSuccEquiv ℝ 3 g'
  let Q := MvPolynomial.finSuccEquiv ℝ 3 H'
  have hP_irr : Irreducible P :=
    (MulEquiv.irreducible_iff (MvPolynomial.finSuccEquiv ℝ 3).toRingEquiv.toMulEquiv).mpr hg'_irr
  have hndvdPQ : ¬ P ∣ Q := fun h => hndvd' (by
    simpa [P, Q] using (MvPolynomial.finSuccEquiv ℝ 3).symm.toRingHom.map_dvd h)
  have hcol0 (t : ℝ) : a + M *ᵥ Fin.cons t (0 : Fin 3 → ℝ) = a + t • (b - a) := by
    ext i; simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ,
      Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul, mul_zero, Finset.sum_const_zero,
      add_zero, congrFun hM0 i]; ring
  have hP0 : 0 < MvPolynomial.eval (Fin.cons (0 : ℝ) (0 : Fin 3 → ℝ)) g' := by
    rw [show g' = affinePullback a M g from rfl, eval_affinePullback, hcol0]; simpa using ha
  have hP1 : MvPolynomial.eval (Fin.cons (1 : ℝ) (0 : Fin 3 → ℝ)) g' < 0 := by
    rw [show g' = affinePullback a M g from rfl, eval_affinePullback, hcol0]; simpa using hb
  have hP_deg : 1 ≤ P.natDegree := by
    by_contra hlt
    have hC := Polynomial.eq_C_of_natDegree_eq_zero (by omega : P.natDegree = 0)
    have he0 : Polynomial.eval (0 : ℝ) (P.map (MvPolynomial.eval (0 : Fin 3 → ℝ))) =
        Polynomial.eval (1 : ℝ) (P.map (MvPolynomial.eval (0 : Fin 3 → ℝ))) := by
      rw [hC, Polynomial.map_C, Polynomial.eval_C, Polynomial.eval_C]
    rw [mvPoly_eval_finSucc_aux, mvPoly_eval_finSucc_aux] at he0; linarith
  obtain ⟨A, B, D, hD_ne, hbez⟩ := exists_bezout_of_irreducible_not_dvd P Q hP_irr hP_deg hndvdPQ
  have hcons (c : ℝ) : Continuous (fun y : Fin 3 → ℝ => (Fin.cons c y : Vec)) :=
    continuous_pi fun i => Fin.cases continuous_const (fun j => continuous_apply j) i
  let U : Set (Fin 3 → ℝ) :=
    {y | 0 < MvPolynomial.eval (Fin.cons 0 y) g'} ∩ {y | MvPolynomial.eval (Fin.cons 1 y) g' < 0}
  have hU_open : IsOpen U :=
    (isOpen_lt continuous_const ((continuous_eval_mvPoly g').comp (hcons 0))).inter
      (isOpen_lt ((continuous_eval_mvPoly g').comp (hcons 1)) continuous_const)
  obtain ⟨y, ⟨hy0, hy1⟩, hyD⟩ := exists_mvPoly_ne_zero_in_open D hD_ne U hU_open ⟨0, hP0, hP1⟩
  let py : Polynomial ℝ := P.map (MvPolynomial.eval y)
  obtain ⟨t₀, _, ht₀⟩ := intermediate_value_Ioo' (by norm_num : (0 : ℝ) ≤ 1)
    py.continuous.continuousOn ⟨by rwa [mvPoly_eval_finSucc_aux], by rwa [mvPoly_eval_finSucc_aux]⟩
  have hgt₀ : MvPolynomial.eval (a + M *ᵥ Fin.cons t₀ y) g = 0 := by
    rw [← eval_affinePullback, ← mvPoly_eval_finSucc_aux]; exact ht₀
  have hHt₀ : (Q.map (MvPolynomial.eval y)).eval t₀ = 0 := by
    rw [mvPoly_eval_finSucc_aux, show H' = affinePullback a M H from rfl, eval_affinePullback]
    exact hvan _ hgt₀
  have hmap := congrArg (fun f : Polynomial (MvPolynomial (Fin 3) ℝ) =>
    Polynomial.eval t₀ (f.map (MvPolynomial.eval y))) hbez
  simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_C, Polynomial.eval_add,
    Polynomial.eval_mul, Polynomial.eval_C, hHt₀, mul_zero, add_zero] at hmap
  change _ * py.eval t₀ = _ at hmap
  dsimp only at ht₀
  rw [ht₀, mul_zero] at hmap
  exact hyD hmap.symm

/-- `detPoly (modeB T)` has NO sign-changing irreducible homogeneous factor under `hnn, h1, hnd, hner`
(assuming `detPoly (modeB T)` has no real linear factor). -/
private theorem no_signChanging_irred_factor_modeB (T : Tensor3 ℝ 4 4 4)
    (hnn : ∀ x : Vec, 0 ≤ (leafMatrix T x).det)
    (h1 : (1 : Mat) ∈ Submodule.span ℝ (Set.range T))
    (hnd : ¬ IsDegenerateSemidefinite T)
    (hner : ¬ IsEverywhereRepeatedNormalized T)
    (hnoLinB : ∀ L G : MvPolynomial (Fin 4) ℝ, L.IsHomogeneous 1 → detPoly (modeB T) ≠ L * G)
    (g : MvPolynomial (Fin 4) ℝ) (hg_irr : Irreducible g)
    (hg_dvd : g ∣ detPoly (modeB T))
    (hsign : ∃ a b : Vec, 0 < MvPolynomial.eval a g ∧ MvPolynomial.eval b g < 0) : False := by
  classical
  have hFB_ne : detPoly (modeB T) ≠ 0 := by
    obtain ⟨a, _, ha, _⟩ := hsign
    intro h0; rw [h0] at hg_dvd
    -- actually wait: g | 0 doesn't contradict g ≠ 0; instead use hnoLinB with X 0 * 0 = 0!
    exact hnoLinB (MvPolynomial.X 0) 0 (MvPolynomial.isHomogeneous_X ℝ 0) (by rw [h0, mul_zero])
  have hg_hom_d := isHomogeneous_of_mul (p := g) (q := hg_dvd.choose) (n := 4)
    (hg_dvd.choose_spec ▸ detPoly_isHomogeneous (modeB T)) (hg_dvd.choose_spec ▸ hFB_ne)
  have hg_hom : g.IsHomogeneous g.totalDegree := hg_hom_d.1
  have hg_deg_ge2 : 2 ≤ g.totalDegree := by
    by_contra hlt
    have hdeg1 : g.totalDegree = 0 ∨ g.totalDegree = 1 := by omega
    rcases hdeg1 with hd0 | hd1
    · have hC := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp hd0
      exact hg_irr.not_isUnit ((isUnit_mvPoly4_iff g).mpr ⟨g.coeff 0,
        fun h0 => hg_irr.ne_zero (by rw [hC, h0, map_zero]), hC⟩)
    · exact hnoLinB g hg_dvd.choose (hd1 ▸ hg_hom) hg_dvd.choose_spec
  -- Build polynomial adjugate matrix of modeB T
  let MB_poly : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 4) ℝ) :=
    ∑ l : Fin 4, (MvPolynomial.X l : MvPolynomial (Fin 4) ℝ) • (modeB T l).map MvPolynomial.C
  have hMB_eval (v : Vec) : MB_poly.map (MvPolynomial.eval v) = leafMatrix (modeB T) v := by
    ext i j; simp [MB_poly, leafMatrix, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
  -- Find a column j where adjugate is NOT identically zero on {g = 0}
  have hex_j : ∃ j : Fin 4, ∃ v : Vec, MvPolynomial.eval v g = 0 ∧
      ((leafMatrix (modeB T) v).adjugate *ᵥ Pi.single j 1) ≠ 0 := by
    by_contra! hall
    -- Every zero of g has adjugate = 0, hence rank ≤ 2!
    -- Choose linearly independent a, b', w with g(a) > 0 and g(b') < 0 to produce infinitely many
    -- projectively distinct rank-≤-2 slices of modeB T, contradicting exists_finite_rankLeTwo_cover (modeB T)!
    obtain ⟨a, b₀, ha, hb₀⟩ := hsign
    have ha_ne : a ≠ 0 := fun h0 => by
      have := hg_hom.eval_smul 0 a
      rw [zero_smul, zero_pow (by omega : g.totalDegree ≠ 0), zero_mul, ← h0] at this
      linarith
    -- Perturb b₀ if needed so b' ∉ span {a} and g(b') < 0
    have hex_b' : ∃ b' : Vec, MvPolynomial.eval b' g < 0 ∧ b' ∉ Submodule.span ℝ ({a} : Set Vec) := by
      by_cases hmem : b₀ ∈ Submodule.span ℝ ({a} : Set Vec)
      · have hne_top : Submodule.span ℝ ({a} : Set Vec) ≠ ⊤ := fun ht => by
          have h1 := finrank_span_singleton (K := ℝ) ha_ne
          rw [ht, (Submodule.topEquiv (R := ℝ) (M := Vec)).finrank_eq] at h1; simp at h1
        obtain ⟨u, hu⟩ := SetLike.exists_notMem_of_ne_top (Submodule.span ℝ ({a} : Set Vec)) hne_top
        have hcont : Continuous (fun δ : ℝ => MvPolynomial.eval (b₀ + δ • u) g) :=
          (continuous_eval_mvPoly g).comp (by fun_prop)
        obtain ⟨δ₀, hδ₀, hball⟩ := Metric.isOpen_iff.mp (isOpen_lt hcont continuous_const) 0 (by simpa using hb₀)
        let δ := δ₀ / 2
        have hδ_pos : 0 < δ := half_pos hδ₀
        have hδ_lt : MvPolynomial.eval (b₀ + δ • u) g < 0 := hball (by
          rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hδ_pos]; exact half_lt_self hδ₀)
        refine ⟨b₀ + δ • u, hδ_lt, fun hadd => hu ?_⟩
        have hsub : δ • u ∈ Submodule.span ℝ ({a} : Set Vec) := by
          simpa [add_sub_cancel_left] using Submodule.sub_mem _ hadd hmem
        simpa [smul_smul, inv_mul_cancel₀ hδ_pos.ne'] using Submodule.smul_mem _ δ⁻¹ hsub
      · exact ⟨b₀, hb₀, hmem⟩
    obtain ⟨b, hb, hb_notin⟩ := hex_b'
    have hab_indep (r s : ℝ) (h0 : r • a + s • b = 0) : r = 0 ∧ s = 0 := by
      by_cases hs : s = 0
      · rw [hs, zero_smul, add_zero] at h0
        exact ⟨(smul_eq_zero.mp h0).resolve_right ha_ne, hs⟩
      · exfalso; apply hb_notin
        have hb_eq : b = (-(r / s)) • a := by
          have h1 := congrArg (fun x => s⁻¹ • x) (eq_neg_of_add_eq_zero_right h0)
          simp only [smul_smul, inv_mul_cancel₀ hs, one_smul, smul_neg] at h1
          rw [h1]; ext i; simp [div_eq_inv_mul]
        rw [hb_eq]; exact Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_singleton a))
    -- Pick w ∉ span {a, b}
    have hex_w : ∃ w : Vec, w ∉ Submodule.span ℝ ({a, b} : Set Vec) := by
      have hne_top : Submodule.span ℝ ({a, b} : Set Vec) ≠ ⊤ := fun ht => by
        have h1 : Module.finrank ℝ (Submodule.span ℝ ({a, b} : Set Vec)) ≤ 2 := by
          have := finrank_span_le_card (R := ℝ) ({a, b} : Set Vec)
          have hc : ({a, b} : Set Vec).toFinset.card ≤ 2 := by
            have := Finset.card_insert_le a ({b} : Finset Vec); simpa using this
          exact this.trans (by omega)
        rw [ht, (Submodule.topEquiv (R := ℝ) (M := Vec)).finrank_eq] at h1; simp at h1
      exact SetLike.exists_notMem_of_ne_top (Submodule.span ℝ ({a, b} : Set Vec)) hne_top
    obtain ⟨w, hw_notin⟩ := hex_w
    have habw_indep (r s t : ℝ) (h0 : r • a + s • b + t • w = 0) : r = 0 ∧ s = 0 ∧ t = 0 := by
      by_cases ht : t = 0
      · rw [ht, zero_smul, add_zero] at h0
        exact ⟨(hab_indep r s h0).1, (hab_indep r s h0).2, ht⟩
      · exfalso; apply hw_notin
        have hw_eq : w = (-(r / t)) • a + (-(s / t)) • b := by
          have h1 := congrArg (fun x => t⁻¹ • x) (eq_neg_of_add_eq_zero_right h0)
          simp only [smul_smul, inv_mul_cancel₀ ht, one_smul, smul_neg, smul_add] at h1
          rw [h1]; ext i; simp [div_eq_inv_mul]; ring
        rw [hw_eq]; exact Submodule.mem_span_pair.mpr ⟨-(r / t), -(s / t), rfl⟩
    have hca : Continuous (fun s : ℝ => MvPolynomial.eval (a + s • w) g) :=
      (continuous_eval_mvPoly g).comp (by fun_prop)
    have hcb : Continuous (fun s : ℝ => MvPolynomial.eval (b + s • w) g) :=
      (continuous_eval_mvPoly g).comp (by fun_prop)
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp
      ((isOpen_lt continuous_const hca).inter (isOpen_lt hcb continuous_const)) 0
      ⟨by simpa using ha, by simpa using hb⟩
    have hv_ex (s : ℝ) (hs : s ∈ Set.Ioo (0 : ℝ) ε) :
        ∃ t ∈ Set.Ioo (0 : ℝ) 1, MvPolynomial.eval ((1 - t) • a + t • b + s • w) g = 0 := by
      have hms : s ∈ Metric.ball (0 : ℝ) ε := by
        rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hs.1]; exact hs.2
      obtain ⟨h0, h1⟩ := hball hms
      let f : ℝ → ℝ := fun t => MvPolynomial.eval ((1 - t) • a + t • b + s • w) g
      have hfc : Continuous f := (continuous_eval_mvPoly g).comp (by fun_prop)
      obtain ⟨t, ht, hft⟩ := intermediate_value_Ioo' (by norm_num : (0 : ℝ) ≤ 1)
        hfc.continuousOn ⟨by simpa [f] using h1, by simpa [f] using h0⟩
      exact ⟨t, ht, hft⟩
    choose tfn htfn using hv_ex
    let vfn (s : Set.Ioo (0 : ℝ) ε) : Vec := (1 - tfn s.1 s.2) • a + tfn s.1 s.2 • b + s.1 • w
    have hvfn_ne (s : Set.Ioo (0 : ℝ) ε) : vfn s ≠ 0 := fun h0 =>
      s.2.1.ne' (habw_indep _ _ _ h0).2.2
    have hrank2 (s : Set.Ioo (0 : ℝ) ε) : (leafMatrix (modeB T) (vfn s)).rank ≤ 2 :=
      rank_le_two_of_adjugate_eq_zero _ (by
        ext i j
        have h := congrFun (hall j (vfn s) (htfn s.1 s.2).2) i
        simpa [Matrix.mulVec_single_one] using h)
    have hprop_ne (s₁ s₂ : Set.Ioo (0 : ℝ) ε) (hne : s₁ ≠ s₂) (c : ℝ) : vfn s₂ ≠ c • vfn s₁ := by
      intro heq
      have hdiff : ((1 - tfn s₂.1 s₂.2) - c * (1 - tfn s₁.1 s₁.2)) • a +
          (tfn s₂.1 s₂.2 - c * tfn s₁.1 s₁.2) • b + (s₂.1 - c * s₁.1) • w = 0 := by
        dsimp [vfn] at heq; ext i; have hi := congrFun heq i
        simp only [Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at hi ⊢; linarith
      obtain ⟨h1, h2, h3⟩ := habw_indep _ _ _ hdiff
      have hc1 : c = 1 := by linarith
      apply hne; apply Subtype.ext; rw [hc1, one_mul] at h3; linarith
    -- Pigeonhole against finite cover B₂ of rank-≤-2 locus of modeB T!
    obtain ⟨B₂, _, hB₂⟩ := exists_finite_rankLeTwo_cover (modeB T)
      (leafMatrix_modeB_injective_of_not_deg T hnd)
      (fun h => hnd (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))))))
    let sseq (n : Fin (B₂.card + 1)) : Set.Ioo (0 : ℝ) ε :=
      ⟨ε / ((n : ℕ) + 2 : ℝ), div_pos hε (by positivity),
       div_lt_self hε (by exact_mod_cast (show 1 < (n : ℕ) + 2 by omega))⟩
    have hcov_n (n : Fin (B₂.card + 1)) : ∃ p ∈ B₂, ∃ c : ℝ, vfn (sseq n) = c • p :=
      hB₂ (vfn (sseq n)) (hvfn_ne (sseq n)) (hrank2 (sseq n))
    choose pfn hpfn_mem cfn hcfn using hcov_n
    have hnot_inj : ¬ Function.Injective (fun n : Fin (B₂.card + 1) => (⟨pfn n, hpfn_mem n⟩ : B₂)) := by
      intro hinj
      have hle := Fintype.card_le_of_injective _ hinj
      simp at hle
    obtain ⟨m, n, hmn_eq, hmn_ne⟩ : ∃ m n : Fin (B₂.card + 1), pfn m = pfn n ∧ m ≠ n := by
      by_contra! hall'; exact hnot_inj fun m n h => hall' m n (congrArg Subtype.val h)
    have hcm_ne : cfn m ≠ 0 := fun h0 => hvfn_ne (sseq m) (by rw [hcfn m, h0, zero_smul])
    have hcn_ne : cfn n ≠ 0 := fun h0 => hvfn_ne (sseq n) (by rw [hcfn n, h0, zero_smul])
    have hs_ne : sseq m ≠ sseq n := fun h => hmn_ne (Fin.ext (by
      have hv : ε / ((m : ℕ) + 2 : ℝ) = ε / ((n : ℕ) + 2 : ℝ) := congrArg Subtype.val h
      have h1 : ((m : ℕ) + 2 : ℝ) = ((n : ℕ) + 2 : ℝ) := by
        have hpos1 : ((m : ℕ) + 2 : ℝ) ≠ 0 := by positivity
        have hpos2 : ((n : ℕ) + 2 : ℝ) ≠ 0 := by positivity
        have h2 := (div_eq_div_iff hpos1 hpos2).mp hv
        exact (mul_left_cancel₀ hε.ne' h2).symm
      exact_mod_cast (by linarith : ((m : ℕ) : ℝ) = ((n : ℕ) : ℝ))))
    exact hprop_ne (sseq n) (sseq m) hs_ne.symm (cfn m / cfn n) (by
      rw [hcfn m, hcfn n, hmn_eq, smul_smul, div_mul_cancel₀ _ hcn_ne])
  -- Now we have j : Fin 4 where Φ_j = adjugate(modeB T) *ᵥ e_j is NOT identically zero on {g = 0}!
  obtain ⟨j, v_nz, hv_nz_g, hv_nz_adj⟩ := hex_j
  let Φ_poly : Fin 4 → MvPolynomial (Fin 4) ℝ := fun k => MB_poly.adjugate k j
  let Φ : Vec → Vec := fun v => (leafMatrix (modeB T) v).adjugate *ᵥ Pi.single j 1
  have hΦ_eval (v : Vec) (k : Fin 4) : MvPolynomial.eval v (Φ_poly k) = Φ v k := by
    have hadj : (MB_poly.map (MvPolynomial.eval v)).adjugate =
        MB_poly.adjugate.map (MvPolynomial.eval v) :=
      (RingHom.map_adjugate (MvPolynomial.eval v) MB_poly).symm
    have h1 := congrFun (congrFun hadj k) j
    rw [hMB_eval] at h1
    simpa [Φ_poly, Φ, Matrix.mulVec_single_one] using h1.symm
  have hΦ_id (v : Vec) : leafMatrix T (Φ v) *ᵥ v =
      MvPolynomial.eval v (detPoly (modeB T)) • Pi.single j 1 := by
    rw [← modeB_mulVec_eq, eval_detPoly]
    dsimp [Φ]; rw [Matrix.mulVec_mulVec, Matrix.mul_adjugate, Matrix.smul_mulVec, Matrix.one_mulVec]
  have hΦ_hom (t : ℝ) (v : Vec) : Φ (t • v) = t ^ 3 • Φ v := by
    dsimp [Φ]; rw [leaf_smul, Matrix.adjugate_smul, Fintype.card_fin]; simp
  -- Pick a finite cover R₂ of rank-≤-2 slices of T
  obtain ⟨R₂, _, hR₂⟩ := exists_finite_rankLeTwo_cover T (leafMatrix_injective_of_not_deg T hnd)
    (fun h => hnd (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))
  -- For each p ∈ R₂ with p ≠ 0, pick a nonzero linear form ℓ_p vanishing on ker(leafMatrix T p)
  have hex_lin (p : Vec) (hp : p ≠ 0) :
      ∃ ℓ : MvPolynomial (Fin 4) ℝ, ℓ.IsHomogeneous 1 ∧ ℓ ≠ 0 ∧
        ∀ v : Vec, leafMatrix T p *ᵥ v = 0 → MvPolynomial.eval v ℓ = 0 := by
    have hAp : leafMatrix T p ≠ 0 := SemidefinitePfaffianBoxClosure.leaf_ne_zero T hnd p hp
    obtain ⟨r₀, c₀, hrc⟩ : ∃ r₀ c₀, leafMatrix T p r₀ c₀ ≠ 0 := by
      by_contra! hall; exact hAp (Matrix.ext fun r c => hall r c)
    refine ⟨∑ c : Fin 4, MvPolynomial.C (leafMatrix T p r₀ c) * MvPolynomial.X c,
      MvPolynomial.IsHomogeneous.sum _ _ 1 fun c _ => by
        simpa using (MvPolynomial.isHomogeneous_C (Fin 4) _).mul (MvPolynomial.isHomogeneous_X ℝ c),
      fun h0 => hrc (by
        have hc := congrArg (fun f : MvPolynomial (Fin 4) ℝ => f.coeff (Finsupp.single c₀ 1)) h0
        simp [MvPolynomial.C_mul_X_eq_monomial, MvPolynomial.coeff_monomial] at hc
        have hterm (c : Fin 4) : (if Finsupp.single c 1 = Finsupp.single c₀ 1 then leafMatrix T p r₀ c else 0) =
            if c = c₀ then leafMatrix T p r₀ c₀ else 0 := by
          by_cases h : c = c₀
          · subst h; simp
          · have hne : Finsupp.single c 1 ≠ Finsupp.single c₀ 1 := fun heq => h (by
              have := Finsupp.ext_iff.mp heq c; simp [Finsupp.single_eq_of_ne h] at this)
            simp [h, hne]
        simp_rw [hterm] at hc; simpa using hc),
      fun v hv => by
        have h0 := congrFun hv r₀
        simpa [Matrix.mulVec, dotProduct] using h0⟩
  let R₂' : Finset Vec := R₂.filter (· ≠ 0)
  have hex_lin' (p : Vec) : ∃ ℓ : MvPolynomial (Fin 4) ℝ,
      ℓ.IsHomogeneous 1 ∧ ℓ ≠ 0 ∧ (p ≠ 0 → ∀ v : Vec, leafMatrix T p *ᵥ v = 0 → MvPolynomial.eval v ℓ = 0) := by
    by_cases hp : p = 0
    · exact ⟨MvPolynomial.X 0, MvPolynomial.isHomogeneous_X ℝ 0, MvPolynomial.X_ne_zero 0, fun h => (h hp).elim⟩
    · obtain ⟨ℓ, h1, h2, h3⟩ := hex_lin p hp; exact ⟨ℓ, h1, h2, fun _ => h3⟩
  choose ℓp hℓp_hom hℓp_ne hℓp_van using hex_lin'
  let P_R₂ : MvPolynomial (Fin 4) ℝ := ∏ p ∈ R₂', ℓp p
  have hg_ndvd_PR₂ : ¬ g ∣ P_R₂ := by
    intro hdvd
    have hgp : Prime g := UniqueFactorizationMonoid.irreducible_iff_prime.mp hg_irr
    have hprod_dvd : ∀ s : Finset Vec, g ∣ ∏ p ∈ s, ℓp p → ∃ p ∈ s, g ∣ ℓp p := by
      intro s
      induction s using Finset.induction with
      | empty =>
        intro h1; rw [Finset.prod_empty] at h1
        exact (hg_irr.not_isUnit (isUnit_of_dvd_one h1)).elim
      | insert a s ha ih =>
        intro h1; rw [Finset.prod_insert ha] at h1
        rcases hgp.dvd_or_dvd h1 with h | h
        · exact ⟨a, Finset.mem_insert_self a s, h⟩
        · obtain ⟨p, hp, hgp'⟩ := ih h
          exact ⟨p, Finset.mem_insert_of_mem hp, hgp'⟩
    obtain ⟨p, _, hgp_dvd⟩ := hprod_dvd R₂' hdvd
    obtain ⟨Q, hQ⟩ := hgp_dvd
    have hm := isHomogeneous_of_mul (p := g) (q := Q) (n := 1) (hQ ▸ hℓp_hom p) (hQ ▸ hℓp_ne p)
    omega
  -- Also pick k₀ where Φ_poly k₀ is not divisible by g
  have hex_k₀ : ∃ k₀ : Fin 4, ¬ g ∣ Φ_poly k₀ := by
    by_contra! hall
    apply hv_nz_adj; ext k
    change Φ v_nz k = 0
    rw [← hΦ_eval]
    obtain ⟨q, hq⟩ := hall k
    rw [hq, map_mul, hv_nz_g, zero_mul]
  obtain ⟨k₀, hk₀_ndvd⟩ := hex_k₀
  -- Also pick i₀ where pderiv i₀ g is not divisible by g (since deg g ≥ 2 and char = 0)
  have hex_i₀ : ∃ i₀ : Fin 4, MvPolynomial.pderiv i₀ g ≠ 0 := by
    obtain ⟨d, hd⟩ := MvPolynomial.support_nonempty.mpr hg_irr.ne_zero
    have hdeg : Finsupp.degree d = g.totalDegree := by
      have := hg_hom (MvPolynomial.mem_support_iff.mp hd)
      rw [finsupp_weight_one_eq_sum] at this
      rw [finsupp_degree_eq_sum]; exact this
    have hex_i : ∃ i : Fin 4, 0 < d i := by
      by_contra! h0
      have hd0 : Finsupp.degree d = 0 := by
        rw [finsupp_degree_eq_sum]
        exact Finset.sum_eq_zero fun i _ => Nat.eq_zero_of_le_zero (h0 i)
      omega
    obtain ⟨i₀, hi₀⟩ := hex_i
    refine ⟨i₀, fun h0 => ?_⟩
    have hc := congrArg (fun f : MvPolynomial (Fin 4) ℝ => f.coeff (d - Finsupp.single i₀ 1)) h0
    rw [MvPolynomial.coeff_pderiv, AddMonoidAlgebra.coeff_zero] at hc
    have hadd : d - Finsupp.single i₀ 1 + Finsupp.single i₀ 1 = d := by
      ext j; by_cases hj : j = i₀
      · subst hj; simp; omega
      · simp [Finsupp.single_eq_of_ne hj]
    rw [hadd] at hc
    have hcast : ((d - Finsupp.single i₀ 1 : Fin 4 →₀ ℕ) i₀ : ℝ) + 1 = (d i₀ : ℝ) := by
      simp; exact_mod_cast (by omega : d i₀ - 1 + 1 = d i₀)
    rw [hcast] at hc
    exact mul_ne_zero (MvPolynomial.mem_support_iff.mp hd) (Nat.cast_ne_zero.mpr (by omega)) hc
  obtain ⟨i₀, hi₀_ne⟩ := hex_i₀
  have hg_ndvd_dg : ¬ g ∣ MvPolynomial.pderiv i₀ g := by
    rintro ⟨Q, hQ⟩
    have hdeg_lt : (MvPolynomial.pderiv i₀ g).totalDegree < g.totalDegree := by
      rw [MvPolynomial.totalDegree, Finset.sup_lt_iff (by omega : 0 < g.totalDegree)]
      intro d hd
      have hne : g.coeff (d + Finsupp.single i₀ 1) ≠ 0 := by
        have h := MvPolynomial.mem_support_iff.mp hd
        rw [MvPolynomial.coeff_pderiv] at h; exact left_ne_zero_of_mul h
      have hdeg := hg_hom hne
      rw [finsupp_weight_one_eq_sum, ← finsupp_degree_eq_sum, finsupp_degree_add_single,
        finsupp_degree_eq_sum, ← finsupp_sum_eq_sum] at hdeg
      omega
    have hm := isHomogeneous_of_mul (p := g) (q := Q) (n := (MvPolynomial.pderiv i₀ g).totalDegree)
      (by
        rw [← hQ]; intro d hd
        have hne : g.coeff (d + Finsupp.single i₀ 1) ≠ 0 := by
          rw [MvPolynomial.coeff_pderiv] at hd; exact left_ne_zero_of_mul hd
        have h1 := hg_hom hne
        rw [finsupp_weight_one_eq_sum, ← finsupp_degree_eq_sum, finsupp_degree_add_single] at h1
        have hdeg_eq : (MvPolynomial.pderiv i₀ g).totalDegree + 1 = g.totalDegree := by
          obtain ⟨d₀, hd₀⟩ := MvPolynomial.support_nonempty.mpr hi₀_ne
          have hdeg_all (e : Fin 4 →₀ ℕ) (he : e ∈ (MvPolynomial.pderiv i₀ g).support) :
              (e.sum fun _ k => k) + 1 = g.totalDegree := by
            have hne' : g.coeff (e + Finsupp.single i₀ 1) ≠ 0 := by
              have h := MvPolynomial.mem_support_iff.mp he; rw [MvPolynomial.coeff_pderiv] at h; exact left_ne_zero_of_mul h
            have h2 := hg_hom hne'
            rw [finsupp_weight_one_eq_sum, ← finsupp_degree_eq_sum, finsupp_degree_add_single,
              finsupp_degree_eq_sum, ← finsupp_sum_eq_sum] at h2
            exact h2
          have hsup : (MvPolynomial.pderiv i₀ g).totalDegree = g.totalDegree - 1 := by
            rw [MvPolynomial.totalDegree]; apply le_antisymm
            · exact Finset.sup_le fun e he => by have := hdeg_all e he; omega
            · exact le_trans (by have := hdeg_all d₀ hd₀; omega)
                (Finset.le_sup (f := fun s : Fin 4 →₀ ℕ => s.sum fun _ k => k) hd₀)
          omega
        change Finsupp.weight (1 : Fin 4 → ℕ) d = _
        rw [finsupp_weight_one_eq_sum, ← finsupp_degree_eq_sum]; omega) (hQ ▸ hi₀_ne)
    omega
  -- Combine non-divisibilities: g ∤ P_R₂ * Φ_poly k₀ * pderiv i₀ g
  have hgp := UniqueFactorizationMonoid.irreducible_iff_prime.mp hg_irr
  have hg_ndvd_prod : ¬ g ∣ P_R₂ * Φ_poly k₀ * MvPolynomial.pderiv i₀ g := fun h => by
    rcases hgp.dvd_or_dvd h with h1 | h3
    · rcases hgp.dvd_or_dvd h1 with h1' | h2'
      · exact hg_ndvd_PR₂ h1'
      · exact hk₀_ndvd h2'
    · exact hg_ndvd_dg h3
  -- By Real Nullstellensatz, there exists v₀ with g(v₀) = 0 and P_R₂(v₀) * Φ(v₀)_{k₀} * ∂_{i₀}g(v₀) ≠ 0!
  have hex_v₀ : ∃ v₀ : Vec, MvPolynomial.eval v₀ g = 0 ∧
      MvPolynomial.eval v₀ (P_R₂ * Φ_poly k₀ * MvPolynomial.pderiv i₀ g) ≠ 0 := by
    by_contra! hall
    exact hg_ndvd_prod (dvd_of_vanishes_on_zeros_of_irred_signChanging g _ hg_irr hsign hall)
  obtain ⟨v₀, hv₀_g, hv₀_prod⟩ := hex_v₀
  simp only [map_mul] at hv₀_prod
  have hv₀_PR₂ : MvPolynomial.eval v₀ P_R₂ ≠ 0 := left_ne_zero_of_mul (left_ne_zero_of_mul hv₀_prod)
  have hv₀_Φk : Φ v₀ k₀ ≠ 0 := by rw [← hΦ_eval]; exact right_ne_zero_of_mul (left_ne_zero_of_mul hv₀_prod)
  have hv₀_dgi : MvPolynomial.eval v₀ (MvPolynomial.pderiv i₀ g) ≠ 0 := right_ne_zero_of_mul hv₀_prod
  have hv₀_Φ_ne : Φ v₀ ≠ 0 := fun h0 => hv₀_Φk (by simp [h0])
  have hv₀_ne : v₀ ≠ 0 := fun h0 => hv₀_Φ_ne (by rw [h0]; have := hΦ_hom 0 0; simpa using this)
  have hv₀_rk3 : (leafMatrix T (Φ v₀)).rank = 3 := by
    have hker : leafMatrix T (Φ v₀) *ᵥ v₀ = 0 := by
      rw [hΦ_id]; obtain ⟨H, hH⟩ := hg_dvd; rw [hH, map_mul, hv₀_g, zero_mul, zero_smul]
    have hdet0 : (leafMatrix T (Φ v₀)).det = 0 := Matrix.exists_mulVec_eq_zero_iff.mp ⟨v₀, hv₀_ne, hker⟩
    have hle3 : (leafMatrix T (Φ v₀)).rank ≤ 3 := matrix_rank_le_of_det_eq_zero _ hdet0
    have hgt2 : ¬ (leafMatrix T (Φ v₀)).rank ≤ 2 := fun hle2 => by
      obtain ⟨p, hpR, c, hc⟩ := hR₂ (Φ v₀) hv₀_Φ_ne hle2
      have hp0 : p ≠ 0 := fun h0 => hv₀_Φ_ne (by simp [hc, h0])
      have hc0 : c ≠ 0 := fun h0 => hv₀_Φ_ne (by simp [hc, h0])
      have hp_ker : leafMatrix T p *ᵥ v₀ = 0 := by
        rw [hc, leaf_smul, Matrix.smul_mulVec] at hker
        exact (smul_eq_zero.mp hker).resolve_left hc0
      have hp_mem : p ∈ R₂' := Finset.mem_filter.mpr ⟨hpR, hp0⟩
      have h0 : MvPolynomial.eval v₀ P_R₂ = 0 := by
        dsimp [P_R₂]; rw [map_prod]
        exact Finset.prod_eq_zero hp_mem (hℓp_van p hp0 v₀ hp_ker)
      exact hv₀_PR₂ h0
    omega
  -- Construct the 3 polynomial tangent vectors w_poly (a : Fin 3) in ker(Dg)
  let w_poly (a : Fin 3) (m : Fin 4) : MvPolynomial (Fin 4) ℝ :=
    if m = i₀ then MvPolynomial.pderiv (i₀.succAbove a) g
    else if m = i₀.succAbove a then -MvPolynomial.pderiv i₀ g else 0
  let w_vec (a : Fin 3) (v : Vec) : Vec := fun m => MvPolynomial.eval v (w_poly a m)
  have hw_ker (a : Fin 3) (v : Vec) :
      fderiv ℝ (fun u => MvPolynomial.eval u g) v (w_vec a v) = 0 := by
    rw [fderiv_eval_mvPoly_apply]
    have hne_a : i₀.succAbove a ≠ i₀ := Fin.succAbove_ne i₀ a
    have hsum : ∑ m : Fin 4, MvPolynomial.eval v (MvPolynomial.pderiv m g) * w_vec a v m =
        MvPolynomial.eval v (MvPolynomial.pderiv i₀ g) * MvPolynomial.eval v (MvPolynomial.pderiv (i₀.succAbove a) g) +
        MvPolynomial.eval v (MvPolynomial.pderiv (i₀.succAbove a) g) * (-MvPolynomial.eval v (MvPolynomial.pderiv i₀ g)) := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i₀),
        ← Finset.add_sum_erase _ _ (Finset.mem_erase.mpr ⟨hne_a, Finset.mem_univ (i₀.succAbove a)⟩)]
      have hrest : ∑ m ∈ (Finset.univ.erase i₀).erase (i₀.succAbove a),
          MvPolynomial.eval v (MvPolynomial.pderiv m g) * w_vec a v m = 0 :=
        Finset.sum_eq_zero fun m hm => by
          have hm1 : m ≠ i₀.succAbove a := (Finset.mem_erase.mp hm).1
          have hm2 : m ≠ i₀ := (Finset.mem_erase.mp (Finset.mem_erase.mp hm).2).1
          simp [w_vec, w_poly, hm1, hm2]
      rw [hrest, add_zero]
      simp [w_vec, w_poly, hne_a]
    rw [hsum]; ring
  have hΦ_fderiv (v w : Vec) (m : Fin 4) :
      fderiv ℝ Φ v w m = ∑ l : Fin 4, MvPolynomial.eval v (MvPolynomial.pderiv l (Φ_poly m)) * w l := by
    have hhas : HasFDerivAt Φ (ContinuousLinearMap.pi fun k =>
        ∑ l : Fin 4, MvPolynomial.eval v (MvPolynomial.pderiv l (Φ_poly k)) •
          ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) l) v :=
      hasFDerivAt_pi.mpr fun k => by
        convert hasFDerivAt_eval_mvPoly (Φ_poly k) v using 1
        funext u; exact (hΦ_eval u k).symm
    rw [hhas.fderiv]
    simp [sum_apply, smul_apply, smul_eq_mul]
  -- Injectivity of fderiv Φ v₀ on ker(Dg(v₀))!
  have hDΦ_inj (w : Vec) (hw : fderiv ℝ (fun u => MvPolynomial.eval u g) v₀ w = 0)
      (h0 : fderiv ℝ Φ v₀ w = 0) : w = 0 := by
    -- Differentiate (leafMatrix T (Φ u) *ᵥ u) = eval u (detPoly (modeB T)) • e_j at v₀ in direction w
    have hline_deriv (m : Fin 4) :
        (leafMatrix T (fderiv ℝ Φ v₀ w) *ᵥ v₀ + leafMatrix T (Φ v₀) *ᵥ w) m =
          fderiv ℝ (fun u => MvPolynomial.eval u (detPoly (modeB T))) v₀ w * ((Pi.single j (1 : ℝ) : Vec) m) := by
      let fL : Vec → ℝ := fun u => (leafMatrix T (Φ u) *ᵥ u) m
      let fR : Vec → ℝ := fun u => MvPolynomial.eval u (detPoly (modeB T)) * ((Pi.single j (1 : ℝ) : Vec) m)
      have hfeq : fL = fR := funext fun u => by simpa [fL, fR] using congrFun (hΦ_id u) m
      have hΦ_diff : DifferentiableAt ℝ Φ v₀ := (hasFDerivAt_pi.mpr fun k => by
        convert hasFDerivAt_eval_mvPoly (Φ_poly k) v₀ using 1
        funext u; exact (hΦ_eval u k).symm).differentiableAt
      have hhdL : HasFDerivAt fL (∑ k : Fin 4, ∑ l : Fin 4,
          (T k m l * v₀ l) • ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) k).comp (fderiv ℝ Φ v₀)) +
          ∑ k : Fin 4, ∑ l : Fin 4,
          (T k m l * Φ v₀ k) • ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) l) v₀ := by
        have hterm (k l : Fin 4) : HasFDerivAt (fun u : Vec => Φ u k * T k m l * u l)
            ((T k m l * v₀ l) • ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) k).comp (fderiv ℝ Φ v₀)) +
             (T k m l * Φ v₀ k) • ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) l) v₀ := by
          have h1 : HasFDerivAt (fun u : Vec => Φ u k)
              ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) k).comp (fderiv ℝ Φ v₀)) v₀ :=
            ((ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) k).hasFDerivAt).comp v₀ hΦ_diff.hasFDerivAt
          have h2 : HasFDerivAt (fun u : Vec => u l)
              (ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) l) v₀ :=
            hasFDerivAt_apply l v₀
          convert (h1.mul_const (T k m l)).mul h2 using 1
          ext y; simp [smul_eq_mul]; ring
        have hsum := HasFDerivAt.sum fun k (_ : k ∈ Finset.univ) =>
          HasFDerivAt.sum fun l (_ : l ∈ Finset.univ) => hterm k l
        convert hsum using 1
        · funext u
          simp only [fL, leafMatrix, Matrix.mulVec, dotProduct, Matrix.sum_apply,
            Matrix.smul_apply, smul_eq_mul, Finset.sum_mul, Finset.sum_apply]
          rw [Finset.sum_comm]
        · ext y; simp [Finset.sum_add_distrib]
      have hhdR : HasFDerivAt fR (((Pi.single j (1 : ℝ) : Vec) m) •
          fderiv ℝ (fun u => MvPolynomial.eval u (detPoly (modeB T))) v₀) v₀ :=
        ((hasFDerivAt_eval_mvPoly (detPoly (modeB T)) v₀).differentiableAt.hasFDerivAt).mul_const
          ((Pi.single j (1 : ℝ) : Vec) m)
      rw [hfeq] at hhdL
      have huniq := congrArg (fun L : Vec →L[ℝ] ℝ => L w) (hhdL.unique hhdR)
      simp only [add_apply, sum_apply, smul_apply, ContinuousLinearMap.comp_apply,
        ContinuousLinearMap.proj_apply, smul_eq_mul] at huniq
      have hlhs : (leafMatrix T (fderiv ℝ Φ v₀ w) *ᵥ v₀ + leafMatrix T (Φ v₀) *ᵥ w) m =
          (∑ k : Fin 4, ∑ l : Fin 4, T k m l * v₀ l * fderiv ℝ Φ v₀ w k) +
          (∑ k : Fin 4, ∑ l : Fin 4, T k m l * Φ v₀ k * w l) := by
        simp only [Pi.add_apply, leafMatrix, Matrix.mulVec, dotProduct, Matrix.sum_apply,
          Matrix.smul_apply, smul_eq_mul, Finset.sum_mul]
        congr 1 <;> (rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun k _ =>
          Finset.sum_congr rfl fun l _ => by ring)
      rw [hlhs, huniq]; ring
    have hRHS0 : fderiv ℝ (fun u => MvPolynomial.eval u (detPoly (modeB T))) v₀ w = 0 := by
      obtain ⟨H, hH⟩ := hg_dvd
      have hfg : (fun u => MvPolynomial.eval u (detPoly (modeB T))) =
          fun u => MvPolynomial.eval u g * MvPolynomial.eval u H := funext fun u => by rw [hH, map_mul]
      rw [hfg]
      have hd := ((hasFDerivAt_eval_mvPoly g v₀).differentiableAt.hasFDerivAt).mul
        ((hasFDerivAt_eval_mvPoly H v₀).differentiableAt.hasFDerivAt)
      change fderiv ℝ ((fun u => MvPolynomial.eval u g) * (fun u => MvPolynomial.eval u H)) v₀ w = 0
      rw [hd.fderiv]; simp [hv₀_g, hw]
    have hker_w : leafMatrix T (Φ v₀) *ᵥ w = 0 := by
      ext m; have h := hline_deriv m; rw [h0, show leafMatrix T 0 = 0 by simp [leafMatrix],
        Matrix.zero_mulVec, zero_add, hRHS0, zero_mul] at h; exact h
    have hker_v₀ : leafMatrix T (Φ v₀) *ᵥ v₀ = 0 := by
      rw [hΦ_id]; obtain ⟨H, hH⟩ := hg_dvd; rw [hH, map_mul, hv₀_g, zero_mul, zero_smul]
    have hker_dim : Module.finrank ℝ (LinearMap.ker (leafMatrix T (Φ v₀)).mulVecLin) = 1 := by
      have hrn := (leafMatrix T (Φ v₀)).mulVecLin.finrank_range_add_finrank_ker
      change (leafMatrix T (Φ v₀)).rank + _ = _ at hrn
      simp only [hv₀_rk3, Module.finrank_pi, Fintype.card_fin] at hrn; omega
    have hker_eq : LinearMap.ker (leafMatrix T (Φ v₀)).mulVecLin = Submodule.span ℝ ({v₀} : Set Vec) :=
      (Submodule.eq_of_le_of_finrank_le
        ((Submodule.span_singleton_le_iff_mem v₀ _).mpr hker_v₀)
        (by rw [finrank_span_singleton hv₀_ne, hker_dim])).symm
    have hw_span : w ∈ Submodule.span ℝ ({v₀} : Set Vec) :=
      hker_eq ▸ (show w ∈ LinearMap.ker (leafMatrix T (Φ v₀)).mulVecLin from hker_w)
    obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp hw_span
    -- Euler's theorem: fderiv Φ v₀ v₀ = 3 • Φ v₀
    have heuler : fderiv ℝ Φ v₀ v₀ = (3 : ℝ) • Φ v₀ := by
      have h1 : HasDerivAt (fun t : ℝ => Φ (t • v₀)) (fderiv ℝ Φ v₀ v₀) 1 := by
        have hsc : HasDerivAt (fun t : ℝ => t • v₀) v₀ 1 := by simpa using (hasDerivAt_id (1 : ℝ)).smul_const v₀
        have hΦd : HasFDerivAt Φ (fderiv ℝ Φ v₀) ((1 : ℝ) • v₀) := by
          rw [one_smul]; exact (hasFDerivAt_pi.mpr fun k => by
            convert hasFDerivAt_eval_mvPoly (Φ_poly k) v₀ using 1; funext u; exact (hΦ_eval u k).symm).differentiableAt.hasFDerivAt
        exact hΦd.comp_hasDerivAt 1 hsc
      have h2 : HasDerivAt (fun t : ℝ => Φ (t • v₀)) ((3 : ℝ) • Φ v₀) 1 := by
        rw [show (fun t : ℝ => Φ (t • v₀)) = fun t => (t ^ 3) • Φ v₀ from funext fun t => hΦ_hom t v₀]
        simpa using (hasDerivAt_pow 3 (1 : ℝ)).smul_const (Φ v₀)
      exact h1.unique h2
    rw [← hc, map_smul, heuler, smul_smul] at h0
    have hc0 : c = 0 := by
      have h3c : c * 3 = 0 := (smul_eq_zero.mp h0).resolve_right hv₀_Φ_ne
      linarith
    rw [← hc, hc0, zero_smul]
  -- Show the 3 vectors DΦ(v₀)(w_vec a v₀) are linearly independent!
  have hw_li : LinearIndependent ℝ (fun a : Fin 3 => fderiv ℝ Φ v₀ (w_vec a v₀)) := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    have hsum : fderiv ℝ Φ v₀ (∑ a : Fin 3, c a • w_vec a v₀) = 0 := by
      simpa [map_sum, map_smul] using hc
    have hker_sum : fderiv ℝ (fun u => MvPolynomial.eval u g) v₀ (∑ a : Fin 3, c a • w_vec a v₀) = 0 := by
      simp [map_sum, map_smul, hw_ker]
    have h0 := hDΦ_inj _ hker_sum hsum
    intro a
    have ha := congrFun h0 (i₀.succAbove a)
    simp only [Finset.sum_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul, w_vec, w_poly] at ha
    have hterm (b : Fin 3) : c b * MvPolynomial.eval v₀
        (if i₀.succAbove a = i₀ then MvPolynomial.pderiv (i₀.succAbove b) g
         else if i₀.succAbove a = i₀.succAbove b then -MvPolynomial.pderiv i₀ g else 0) =
        if b = a then -(c a * MvPolynomial.eval v₀ (MvPolynomial.pderiv i₀ g)) else 0 := by
      simp only [Fin.succAbove_ne i₀ a, ↓reduceIte, (Fin.succAbove_right_injective (p := i₀)).eq_iff]
      by_cases hba : b = a
      · subst hba; simp
      · simp [hba, Ne.symm hba]
    simp_rw [hterm] at ha
    simp only [Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte, neg_eq_zero] at ha
    exact (mul_eq_zero.mp ha).resolve_right hv₀_dgi
  -- Define the prime ideal I = {h : g ∣ aeval Φ_poly h}
  let compΦ : MvPolynomial (Fin 4) ℝ →ₐ[ℝ] MvPolynomial (Fin 4) ℝ := MvPolynomial.aeval Φ_poly
  have hcompΦ_eval (h : MvPolynomial (Fin 4) ℝ) (v : Vec) :
      MvPolynomial.eval v (compΦ h) = MvPolynomial.eval (Φ v) h := by
    induction h using MvPolynomial.induction_on with
    | C r => simp [compΦ]
    | add p q hp hq => simp [map_add, hp, hq]
    | mul_X p k hp => rw [map_mul, map_mul, map_mul, hp]; simp [compΦ, hΦ_eval]
  -- F = detPoly T and all ∂_k F lie in I!
  have hF_in_I : g ∣ compΦ (detPoly T) := by
    apply dvd_of_vanishes_on_zeros_of_irred_signChanging g _ hg_irr hsign
    intro v hgv
    rw [hcompΦ_eval, eval_detPoly]
    by_cases hv : v = 0
    · rw [hv]; have : Φ 0 = 0 := by have := hΦ_hom 0 0; simpa using this
      rw [this]; simp [leafMatrix]
    · apply Matrix.exists_mulVec_eq_zero_iff.mp
      refine ⟨v, hv, ?_⟩
      rw [hΦ_id]; obtain ⟨H, hH⟩ := hg_dvd; rw [hH, map_mul, hgv, zero_mul, zero_smul]
  have hdF_in_I (k : Fin 4) : g ∣ compΦ (MvPolynomial.pderiv k (detPoly T)) := by
    apply dvd_of_vanishes_on_zeros_of_irred_signChanging g _ hg_irr hsign
    intro v hgv
    rw [hcompΦ_eval]
    apply pderiv_eval_zero_of_nonneg (detPoly T) (fun y => by rw [eval_detPoly]; exact hnn y)
    have h1 := hF_in_I
    obtain ⟨Q, hQ⟩ := h1
    have := congrArg (MvPolynomial.eval v) hQ
    rw [hcompΦ_eval, map_mul, hgv, zero_mul] at this; exact this
  -- Extract two coprime homogeneous polynomials p, q ∈ I!
  have hex_pq : ∃ p q : MvPolynomial (Fin 4) ℝ,
      Irreducible p ∧ p ≠ 0 ∧ q ≠ 0 ∧ p.IsHomogeneous p.totalDegree ∧ q.IsHomogeneous q.totalDegree ∧
      1 ≤ p.totalDegree ∧ 1 ≤ q.totalDegree ∧ ¬ p ∣ q ∧ g ∣ compΦ p ∧ g ∣ compΦ q := by
    obtain ⟨e₀, he₀⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp h1
    have hF_ne : detPoly T ≠ 0 := fun h0 => by
      have := eval_detPoly T e₀; rw [h0, map_zero, show leafMatrix T e₀ = 1 from he₀, Matrix.det_one] at this; norm_num at this
    -- Factor detPoly T into irreducibles until we find an irreducible factor p of detPoly T with g ∣ compΦ p
    have hex_fac : ∀ (H : MvPolynomial (Fin 4) ℝ), H ≠ 0 → g ∣ compΦ H →
        ∃ p : MvPolynomial (Fin 4) ℝ, Irreducible p ∧ p ∣ H ∧ g ∣ compΦ p := by
      intro H Hne Hdiv
      induction H using WfDvdMonoid.induction_on_irreducible with
      | zero => exact (Hne rfl).elim
      | unit u hu =>
        obtain ⟨c, hc, rfl⟩ := (isUnit_mvPoly4_iff u).mp hu
        exfalso; simp only [compΦ, MvPolynomial.aeval_C, MvPolynomial.algebraMap_eq] at Hdiv
        exact hg_irr.not_isUnit (isUnit_of_dvd_unit Hdiv ((isUnit_iff_ne_zero.mpr hc).map MvPolynomial.C))
      | mul a p ha hp ih =>
        rw [map_mul] at Hdiv
        rcases hgp.dvd_or_dvd Hdiv with h1 | h2
        · exact ⟨p, hp, dvd_mul_right _ _, h1⟩
        · obtain ⟨r, hr_irr, hr_dvd, hgr⟩ := ih ha h2
          exact ⟨r, hr_irr, hr_dvd.trans (dvd_mul_left _ _), hgr⟩
    obtain ⟨p, hp_irr, hp_dvd, hgp_in⟩ := hex_fac (detPoly T) hF_ne hF_in_I
    obtain ⟨F₁, hF₁⟩ := hp_dvd
    have hp_hom_d := isHomogeneous_of_mul (p := p) (q := F₁) (n := 4)
      (hF₁ ▸ detPoly_isHomogeneous T) (hF₁ ▸ hF_ne)
    have hp_deg : 1 ≤ p.totalDegree := by
      by_contra hlt
      have hC := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp (by omega : p.totalDegree = 0)
      exact hp_irr.not_isUnit ((isUnit_mvPoly4_iff p).mpr ⟨p.coeff 0,
        fun h0 => hp_irr.ne_zero (by rw [hC, h0, map_zero]), hC⟩)
    -- p ∤ F₁ since detPoly T is squarefree over ℂ (hence over ℝ)!
    have hp_ndvd_F₁ : ¬ p ∣ F₁ := by
      intro hdiv
      have hp2 : p ^ 2 ∣ detPoly T := by obtain ⟨S, rfl⟩ := hdiv; exact ⟨S, by rw [hF₁]; ring⟩
      have hp_nu : ¬ IsUnit (toC p) := fun hu => by
        obtain ⟨c, hc, hpc⟩ := (isUnit_mvPoly4_iff (toC p)).mp hu
        have hconj := conjC_toC p; rw [hpc, conjC, MvPolynomial.map_C] at hconj
        have hcc : starRingEnd ℂ c = c := by simpa using congrArg (fun f : MvPolynomial (Fin 4) ℂ => f.coeff 0) hconj
        have hc_eq : c = (c.re : ℂ) := Complex.ext rfl (by
          have := congrArg Complex.im hcc; simp only [Complex.conj_im] at this
          simp only [Complex.ofReal_im]; linarith)
        exact hp_irr.not_isUnit ((isUnit_mvPoly4_iff p).mpr ⟨c.re, fun h0 => hc (by rw [hc_eq, h0]; simp),
          MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective
            (by change toC p = toC (MvPolynomial.C c.re); rw [hpc, hc_eq]; simp [toC])⟩)
      have hp_neC : toC p ≠ 0 := fun h0 => hp_irr.ne_zero
        (MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective (by simpa [toC] using h0))
      obtain ⟨pC, hpC_irr, r, hr⟩ := WfDvdMonoid.exists_irreducible_factor hp_nu hp_neC
      have hpC2 : pC ^ 2 ∣ toC (detPoly T) := by
        obtain ⟨S, hS⟩ := hp2
        exact ⟨r ^ 2 * toC S, by have := congrArg toC hS; rw [map_mul, map_pow, hr] at this; rw [this]; ring⟩
      exact detPoly_squarefree_C_of_nondeg_nonER T h1 hnd hner pC hpC_irr hpC2
    by_cases hF₁_in : g ∣ compΦ F₁
    · have hF₁_deg : 1 ≤ F₁.totalDegree := by
        by_contra hlt
        have hC := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp (by omega : F₁.totalDegree = 0)
        have hc0 : F₁.coeff 0 ≠ 0 := fun h0 => hF_ne (by rw [hF₁, hC, h0, map_zero, mul_zero])
        rw [hC] at hF₁_in; simp only [compΦ, MvPolynomial.aeval_C, MvPolynomial.algebraMap_eq] at hF₁_in
        exact hg_irr.not_isUnit (isUnit_of_dvd_unit hF₁_in ((isUnit_iff_ne_zero.mpr hc0).map MvPolynomial.C))
      exact ⟨p, F₁, hp_irr, hp_irr.ne_zero, fun h0 => hF_ne (by rw [hF₁, h0, mul_zero]),
        hp_hom_d.1, hp_hom_d.2.1, hp_deg, hF₁_deg, hp_ndvd_F₁, hgp_in, hF₁_in⟩
    · -- Otherwise, since ∂_k F = F₁ * ∂_k p + p * ∂_k F₁ ∈ I and F₁ ∉ I, we get ∂_k p ∈ I for all k!
      have hdp_in (k : Fin 4) : g ∣ compΦ (MvPolynomial.pderiv k p) := by
        have h1 := hdF_in_I k
        rw [hF₁, MvPolynomial.pderiv_mul, map_add, map_mul, map_mul] at h1
        have h2 : g ∣ compΦ (MvPolynomial.pderiv k p) * compΦ F₁ := by
          obtain ⟨A, hA⟩ := h1; obtain ⟨B, hB⟩ := hgp_in
          exact ⟨A - B * compΦ (MvPolynomial.pderiv k F₁), by linear_combination hA - hB * compΦ (MvPolynomial.pderiv k F₁)⟩
        exact (hgp.dvd_or_dvd h2).resolve_right hF₁_in
      -- Pick k with pderiv k p ≠ 0
      obtain ⟨d, hd⟩ := MvPolynomial.support_nonempty.mpr hp_irr.ne_zero
      have hdeg_d : Finsupp.degree d = p.totalDegree := by
        have := hp_hom_d.1 (MvPolynomial.mem_support_iff.mp hd)
        rw [finsupp_weight_one_eq_sum] at this
        rw [finsupp_degree_eq_sum]; exact this
      obtain ⟨k, hk⟩ : ∃ k : Fin 4, 0 < d k := by
        by_contra! h0
        have hd0 : Finsupp.degree d = 0 := by
          rw [finsupp_degree_eq_sum]
          exact Finset.sum_eq_zero fun i _ => Nat.eq_zero_of_le_zero (h0 i)
        omega
      have hdp_ne : MvPolynomial.pderiv k p ≠ 0 := fun h0 => by
        have hc := congrArg (fun f : MvPolynomial (Fin 4) ℝ => f.coeff (d - Finsupp.single k 1)) h0
        rw [MvPolynomial.coeff_pderiv, AddMonoidAlgebra.coeff_zero] at hc
        have hadd : d - Finsupp.single k 1 + Finsupp.single k 1 = d := by
          ext j; by_cases hj : j = k
          · subst hj; simp; omega
          · simp [Finsupp.single_eq_of_ne hj]
        rw [hadd] at hc
        have hcast : ((d - Finsupp.single k 1 : Fin 4 →₀ ℕ) k : ℝ) + 1 = (d k : ℝ) := by
          simp; exact_mod_cast (by omega : d k - 1 + 1 = d k)
        rw [hcast] at hc
        exact mul_ne_zero (MvPolynomial.mem_support_iff.mp hd) (Nat.cast_ne_zero.mpr (by omega)) hc
      have hdp_hom : (MvPolynomial.pderiv k p).IsHomogeneous (p.totalDegree - 1) := by
        intro e he
        rw [MvPolynomial.coeff_pderiv] at he
        have h1 := hp_hom_d.1 (left_ne_zero_of_mul he)
        rw [finsupp_weight_one_eq_sum, ← finsupp_degree_eq_sum, finsupp_degree_add_single] at h1
        change Finsupp.weight (1 : Fin 4 → ℕ) e = _
        rw [finsupp_weight_one_eq_sum, ← finsupp_degree_eq_sum]; omega
      have hdp_deg : (MvPolynomial.pderiv k p).totalDegree = p.totalDegree - 1 := by
        obtain ⟨e₀', he₀'⟩ := MvPolynomial.support_nonempty.mpr hdp_ne
        rw [MvPolynomial.totalDegree]; apply le_antisymm
        · exact Finset.sup_le fun e he => by
            have := hdp_hom (MvPolynomial.mem_support_iff.mp he)
            rw [finsupp_weight_one_eq_sum, ← finsupp_sum_eq_sum] at this; exact le_of_eq this
        · have := hdp_hom (MvPolynomial.mem_support_iff.mp he₀')
          rw [finsupp_weight_one_eq_sum, ← finsupp_sum_eq_sum] at this
          exact le_trans (ge_of_eq this) (Finset.le_sup (f := fun s : Fin 4 →₀ ℕ => s.sum fun _ m => m) he₀')
      have hdp_deg1 : 1 ≤ (MvPolynomial.pderiv k p).totalDegree := by
        by_contra hlt
        have hC := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp (by omega : (MvPolynomial.pderiv k p).totalDegree = 0)
        have hc0 : (MvPolynomial.pderiv k p).coeff 0 ≠ 0 := fun h0 => hdp_ne (by rw [hC, h0, map_zero])
        have hin := hdp_in k
        rw [hC] at hin; simp only [compΦ, MvPolynomial.aeval_C, MvPolynomial.algebraMap_eq] at hin
        exact hg_irr.not_isUnit (isUnit_of_dvd_unit hin ((isUnit_iff_ne_zero.mpr hc0).map MvPolynomial.C))
      have hp_ndvd_dp : ¬ p ∣ MvPolynomial.pderiv k p := by
        rintro ⟨S, hS⟩
        have hm := isHomogeneous_of_mul (p := p) (q := S) (n := p.totalDegree - 1)
          (hS ▸ hdp_hom) (hS ▸ hdp_ne)
        omega
      exact ⟨p, MvPolynomial.pderiv k p, hp_irr, hp_irr.ne_zero, hdp_ne,
        hp_hom_d.1, hdp_deg ▸ hdp_hom, hp_deg, hdp_deg1, hp_ndvd_dp, hgp_in, hdp_in k⟩
  obtain ⟨p, q, hp_irr, hp_ne, hq_ne, hp_hom, hq_hom, hp_deg, hq_deg, hp_ndvd_q, hgp_in, hgq_in⟩ := hex_pq
  -- Pick e ∉ W₃ = span(DΦ(v₀)(w_vec a v₀)) with p(e) ≠ 0 and q(e) ≠ 0!
  let W₃ : Submodule ℝ Vec := Submodule.span ℝ (Set.range fun a : Fin 3 => fderiv ℝ Φ v₀ (w_vec a v₀))
  have hW₃_dim : Module.finrank ℝ W₃ = 3 := by
    rw [finrank_span_eq_card hw_li, Fintype.card_fin]
  have hW₃_open : IsOpen (W₃ : Set Vec)ᶜ := (W₃.isClosed_of_finiteDimensional).isOpen_compl
  have hW₃_ne : (W₃ : Set Vec)ᶜ.Nonempty := by
    by_contra h0; rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at h0
    have ht : W₃ = ⊤ := SetLike.coe_injective h0
    rw [ht, finrank_top] at hW₃_dim; simp at hW₃_dim
  obtain ⟨e, he_notW, hepq⟩ := exists_mvPoly_ne_zero_in_open (p * q) (mul_ne_zero hp_ne hq_ne)
    (W₃ : Set Vec)ᶜ hW₃_open hW₃_ne
  simp only [map_mul] at hepq
  have hep : MvPolynomial.eval e p ≠ 0 := left_ne_zero_of_mul hepq
  have heq : MvPolynomial.eval e q ≠ 0 := right_ne_zero_of_mul hepq
  have he_ne : e ≠ 0 := fun h0 => he_notW (by rw [h0]; exact W₃.zero_mem)
  obtain ⟨B, hB_det, hB0⟩ := exists_invertible_matrix_with_first_col e he_ne
  have hBe : B *ᵥ ![1, 0, 0, 0] = e := by
    ext i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four, congrFun hB0 i]
  -- Pull back p, q via B: p', q' are coprime in (ℝ[z₁,z₂,z₃])[z₀], and p' has deg ≥ 1 in z₀ (since p(e) ≠ 0)!
  let eB := affinePullbackEquiv (0 : Vec) B hB_det
  let p' := eB p; let q' := eB q
  have hp'_irr : Irreducible p' := (MulEquiv.irreducible_iff eB.toMulEquiv).mpr hp_irr
  have hp'_ndvd_q' : ¬ p' ∣ q' := fun h => hp_ndvd_q (by simpa [eB, p', q'] using eB.symm.toRingHom.map_dvd h)
  let P' := MvPolynomial.finSuccEquiv ℝ 3 p'
  let Q' := MvPolynomial.finSuccEquiv ℝ 3 q'
  have hP'_irr : Irreducible P' :=
    (MulEquiv.irreducible_iff (MvPolynomial.finSuccEquiv ℝ 3).toRingEquiv.toMulEquiv).mpr hp'_irr
  have hP'_ndvd : ¬ P' ∣ Q' := fun h => hp'_ndvd_q' (by
    simpa [P', Q'] using (MvPolynomial.finSuccEquiv ℝ 3).symm.toRingHom.map_dvd h)
  have hP'_deg : 1 ≤ P'.natDegree := by
    by_contra hlt
    have hC := Polynomial.eq_C_of_natDegree_eq_zero (by omega : P'.natDegree = 0)
    have he0 : Polynomial.eval (0 : ℝ) (P'.map (MvPolynomial.eval (0 : Fin 3 → ℝ))) =
        Polynomial.eval (1 : ℝ) (P'.map (MvPolynomial.eval (0 : Fin 3 → ℝ))) := by
      rw [hC, Polynomial.map_C, Polynomial.eval_C, Polynomial.eval_C]
    rw [mvPoly_eval_finSucc_aux, mvPoly_eval_finSucc_aux] at he0
    have h00 : MvPolynomial.eval (Fin.cons (α := fun _ => ℝ) (0 : ℝ) (0 : Fin 3 → ℝ)) p' = 0 := by
      rw [show p' = affinePullback 0 B p from rfl, eval_affinePullback, zero_add]
      have hz : Fin.cons (α := fun _ => ℝ) (0 : ℝ) (0 : Fin 3 → ℝ) = 0 := by ext i; fin_cases i <;> rfl
      rw [hz, Matrix.mulVec_zero]
      have hsc := hp_hom.eval_smul 0 e; simpa [zero_pow (by omega : p.totalDegree ≠ 0)] using hsc
    have h10 : MvPolynomial.eval (Fin.cons (α := fun _ => ℝ) (1 : ℝ) (0 : Fin 3 → ℝ)) p' = MvPolynomial.eval e p := by
      rw [show p' = affinePullback 0 B p from rfl, eval_affinePullback, zero_add]
      have h1 : Fin.cons (α := fun _ => ℝ) (1 : ℝ) (0 : Fin 3 → ℝ) = ![1, 0, 0, 0] := by ext i; fin_cases i <;> rfl
      rw [h1, hBe]
    rw [h00, h10] at he0; exact hep he0.symm
  obtain ⟨A', B', R, hR_ne, hbez⟩ := exists_bezout_of_irreducible_not_dvd P' Q' hP'_irr hP'_deg hP'_ndvd
  -- Map R back to MvPolynomial (Fin 4) ℝ independent of z₀!
  let lift3 : MvPolynomial (Fin 3) ℝ →ₐ[ℝ] MvPolynomial (Fin 4) ℝ :=
    MvPolynomial.aeval fun j : Fin 3 => MvPolynomial.X j.succ
  have hlift3_finSucc (r : MvPolynomial (Fin 3) ℝ) :
      MvPolynomial.finSuccEquiv ℝ 3 (lift3 r) = Polynomial.C r := by
    induction r using MvPolynomial.induction_on with
    | C a =>
      simp only [lift3, MvPolynomial.aeval_C, MvPolynomial.algebraMap_eq]
      rw [← MvPolynomial.algebraMap_eq, AlgEquiv.commutes]; rfl
    | add a b ha hb => simp [map_add, ha, hb]
    | mul_X a j ha =>
      rw [map_mul, map_mul, ha, show lift3 (MvPolynomial.X j) = MvPolynomial.X j.succ by simp [lift3],
        MvPolynomial.finSuccEquiv_X_succ, Polynomial.C_mul]
  -- Define compΦ' = compΦ ∘ eB⁻¹
  let Φ'_poly : Fin 4 → MvPolynomial (Fin 4) ℝ := fun m =>
    ∑ k : Fin 4, MvPolynomial.C (B⁻¹ m k) * Φ_poly k
  let compΦ' : MvPolynomial (Fin 4) ℝ →ₐ[ℝ] MvPolynomial (Fin 4) ℝ := MvPolynomial.aeval Φ'_poly
  have hcompΦ'_eq (h : MvPolynomial (Fin 4) ℝ) : compΦ' (eB h) = compΦ h := by
    have hX (i : Fin 4) : compΦ' (eB (MvPolynomial.X i)) = compΦ (MvPolynomial.X i) := by
      simp only [eB, affinePullbackEquiv, RingEquiv.coe_mk, Equiv.coe_fn_mk, affinePullback,
        MvPolynomial.aeval_X, Pi.zero_apply, map_zero, zero_add, map_sum, map_mul,
        MvPolynomial.aeval_C, MvPolynomial.algebraMap_eq, compΦ', compΦ, Φ'_poly, Finset.mul_sum]
      rw [Finset.sum_comm]
      have hterm (k : Fin 4) : ∑ j : Fin 4, MvPolynomial.C (B i j) * (MvPolynomial.C (B⁻¹ j k) * Φ_poly k) =
          MvPolynomial.C ((B * B⁻¹) i k) * Φ_poly k := by
        simp only [← mul_assoc, ← map_mul, ← Finset.sum_mul, Matrix.mul_apply, map_sum]
      simp_rw [hterm, Matrix.mul_nonsing_inv B (isUnit_iff_ne_zero.mpr hB_det), Matrix.one_apply]
      simp
    induction h using MvPolynomial.induction_on with
    | C r => simp [eB, affinePullbackEquiv, affinePullback, compΦ', compΦ]
    | add a b ha hb => simp [map_add, ha, hb]
    | mul_X a i ha => rw [map_mul, map_mul, map_mul, ha, hX i]
  have hcompΦ'_eval (h : MvPolynomial (Fin 4) ℝ) (v : Vec) :
      MvPolynomial.eval v (compΦ' h) = MvPolynomial.eval (B⁻¹ *ᵥ Φ v) h := by
    induction h using MvPolynomial.induction_on with
    | C r => simp [compΦ']
    | add a b ha hb => simp [map_add, ha, hb]
    | mul_X a i ha =>
      rw [map_mul, map_mul, map_mul, ha]; congr 1
      simp [compΦ', Φ'_poly, Matrix.mulVec, dotProduct, hΦ_eval]
  -- R satisfies g ∣ compΦ' (lift3 R)
  have hR_in_I' : g ∣ compΦ' (lift3 R) := by
    have hlift : lift3 R = (MvPolynomial.finSuccEquiv ℝ 3).symm A' * p' +
        (MvPolynomial.finSuccEquiv ℝ 3).symm B' * q' := by
      apply (MvPolynomial.finSuccEquiv ℝ 3).injective
      rw [hlift3_finSucc, map_add, map_mul, map_mul, AlgEquiv.apply_symm_apply, AlgEquiv.apply_symm_apply]
      exact hbez.symm
    rw [hlift, map_add, map_mul, map_mul, show p' = eB p from rfl, show q' = eB q from rfl,
      hcompΦ'_eq p, hcompΦ'_eq q]
    exact dvd_add (dvd_mul_of_dvd_right hgp_in _) (dvd_mul_of_dvd_right hgq_in _)
  -- Construct Jacobian determinant polynomial J with eval v₀ J ≠ 0!
  let J_mat : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 4) ℝ) := Matrix.of fun m col =>
    Fin.cases (MvPolynomial.C (e m))
      (fun a => ∑ l : Fin 4, MvPolynomial.pderiv l (Φ_poly m) * w_poly a l) col
  let J : MvPolynomial (Fin 4) ℝ := J_mat.det
  have hJ_eval (v : Vec) : MvPolynomial.eval v J =
      (Matrix.of fun m col => Fin.cases (e m) (fun a => fderiv ℝ Φ v (w_vec a v) m) col).det := by
    dsimp [J]; rw [RingHom.map_det]; congr 1; ext m col
    refine Fin.cases ?_ (fun a => ?_) col
    · simp [J_mat]
    · simp [J_mat, hΦ_fderiv, w_vec]
  have hJ_v₀ : MvPolynomial.eval v₀ J ≠ 0 := by
    rw [hJ_eval]; intro h0
    obtain ⟨c, hc_ne, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    have hcomb : c 0 • e + ∑ a : Fin 3, c a.succ • fderiv ℝ Φ v₀ (w_vec a v₀) = 0 := by
      ext m; have hm := congrFun hker m
      simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_succ, mul_comm] using hm
    by_cases hc0 : c 0 = 0
    · rw [hc0, zero_smul, zero_add] at hcomb
      have hc' := Fintype.linearIndependent_iff.mp hw_li (fun a => c a.succ) hcomb
      exact hc_ne (funext fun i => Fin.cases hc0 hc' i)
    · apply he_notW
      have he_eq : e = ∑ a : Fin 3, (-(c a.succ / c 0)) • fderiv ℝ Φ v₀ (w_vec a v₀) := by
        have h1 := congrArg (fun x => (c 0)⁻¹ • x) (eq_neg_of_add_eq_zero_left hcomb)
        simp only [smul_smul, inv_mul_cancel₀ hc0, one_smul, smul_neg, Finset.smul_sum] at h1
        rw [h1]; ext m; simp [Finset.sum_neg_distrib, div_eq_inv_mul]
      rw [he_eq]; exact Submodule.sum_mem _ fun a _ =>
        Submodule.smul_mem _ _ (Submodule.subset_span ⟨a, rfl⟩)
  have hg_ndvd_J : ¬ g ∣ J := fun ⟨Q, hQ⟩ => hJ_v₀ (by rw [hQ, map_mul, hv₀_g, zero_mul])
  -- Key Lemma (★): if r ∈ ℝ[z₁, z₂, z₃] has g ∣ compΦ' (lift3 r), then ∀ k : Fin 3, g ∣ compΦ' (lift3 (pderiv k r))!
  have hstar (r : MvPolynomial (Fin 3) ℝ) (hr : g ∣ compΦ' (lift3 r)) (k : Fin 3) :
      g ∣ compΦ' (lift3 (MvPolynomial.pderiv k r)) := by
    suffices hJmul : g ∣ J * compΦ' (lift3 (MvPolynomial.pderiv k r)) from
      (hgp.dvd_or_dvd hJmul).resolve_left hg_ndvd_J
    apply dvd_of_vanishes_on_zeros_of_irred_signChanging g _ hg_irr hsign
    intro v hgv
    rw [map_mul]
    by_cases hJv : MvPolynomial.eval v J = 0
    · rw [hJv, zero_mul]
    · suffices h0 : MvPolynomial.eval v (compΦ' (lift3 (MvPolynomial.pderiv k r))) = 0 by rw [h0, mul_zero]
      -- Define covector u = ∇(lift3 r)(B⁻¹ *ᵥ Φ v) ᵥ* B⁻¹; show u ᵥ* J_mat(v) = 0!
      have hlr_pderiv (j : Fin 4) : MvPolynomial.pderiv j (lift3 r) =
          Fin.cases 0 (fun a => lift3 (MvPolynomial.pderiv a r)) j := by
        suffices ∀ f : MvPolynomial (Fin 3) ℝ, MvPolynomial.pderiv j (lift3 f) =
            Fin.cases 0 (fun a => lift3 (MvPolynomial.pderiv a f)) j from this r
        intro f
        induction f using MvPolynomial.induction_on with
        | C a =>
          simp only [lift3, MvPolynomial.aeval_C, MvPolynomial.algebraMap_eq, MvPolynomial.pderiv_C]
          cases j using Fin.cases with | zero => rfl | succ a => simp
        | add a b ha hb =>
          rw [map_add, map_add, ha, hb]
          cases j using Fin.cases with | zero => simp | succ c => simp [map_add]
        | mul_X a b ha =>
          rw [map_mul, show lift3 (MvPolynomial.X b) = MvPolynomial.X b.succ by simp [lift3],
            MvPolynomial.pderiv_mul, MvPolynomial.pderiv_X, ha]
          cases j using Fin.cases with
          | zero =>
            simp [Pi.single_apply]
          | succ c =>
            simp only [Fin.cases_succ, MvPolynomial.pderiv_mul, MvPolynomial.pderiv_X,
              map_add, map_mul, show lift3 (MvPolynomial.X b) = MvPolynomial.X b.succ by simp [lift3]]
            by_cases hcb : c = b
            · subst hcb; simp
            · simp [Ne.symm hcb, Fin.succ_inj]
      let yv : Vec := B⁻¹ *ᵥ Φ v
      let grad_z : Vec := fun j => MvPolynomial.eval yv (MvPolynomial.pderiv j (lift3 r))
      let u : Vec := grad_z ᵥ* B⁻¹
      have hchain (w : Vec) :
          fderiv ℝ (fun t : Vec => MvPolynomial.eval t (compΦ' (lift3 r))) v w =
            u ⬝ᵥ fderiv ℝ Φ v w := by
        have hcomp_eq : (fun t : Vec => MvPolynomial.eval t (compΦ' (lift3 r))) =
            (fun z : Vec => MvPolynomial.eval z (lift3 r)) ∘ (fun t : Vec => B⁻¹ *ᵥ Φ t) :=
          funext fun t => hcompΦ'_eval (lift3 r) t
        rw [hcomp_eq]
        have hΦd : HasFDerivAt Φ (fderiv ℝ Φ v) v := (hasFDerivAt_pi.mpr fun m => by
          convert hasFDerivAt_eval_mvPoly (Φ_poly m) v using 1; funext t; exact (hΦ_eval t m).symm).differentiableAt.hasFDerivAt
        have hBΦ : HasFDerivAt (fun t : Vec => B⁻¹ *ᵥ Φ t) (B⁻¹.mulVecLin.toContinuousLinearMap.comp (fderiv ℝ Φ v)) v :=
          (B⁻¹.mulVecLin.toContinuousLinearMap.hasFDerivAt).comp v hΦd
        have hd := (hasFDerivAt_eval_mvPoly (lift3 r) yv).comp v hBΦ
        rw [hd.fderiv]
        simp only [ContinuousLinearMap.comp_apply, sum_apply,
          smul_apply, ContinuousLinearMap.proj_apply,
          LinearMap.coe_toContinuousLinearMap', Matrix.mulVecLin_apply, smul_eq_mul]
        simp only [u, grad_z, Matrix.vecMul, Matrix.mulVec, dotProduct, Finset.sum_mul, Finset.mul_sum]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun m _ => Finset.sum_congr rfl fun l _ => by ring
      have hu_mul : u ᵥ* (Matrix.of fun m col =>
          Fin.cases (e m) (fun a => fderiv ℝ Φ v (w_vec a v) m) col) = 0 := by
        ext col; refine Fin.cases ?_ (fun a => ?_) col
        · change u ⬝ᵥ e = 0
          rw [show u ⬝ᵥ e = grad_z ⬝ᵥ (B⁻¹ *ᵥ e) by simp [u, Matrix.dotProduct_mulVec]]
          have hBe' : B⁻¹ *ᵥ e = ![1, 0, 0, 0] := by
            rw [← hBe, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul B (isUnit_iff_ne_zero.mpr hB_det), Matrix.one_mulVec]
          rw [hBe']; simp [grad_z, dotProduct, Fin.sum_univ_four, hlr_pderiv 0]
        · change u ⬝ᵥ fderiv ℝ Φ v (w_vec a v) = 0
          rw [← hchain]
          obtain ⟨S, hS⟩ := hr
          have hfeq : (fun t : Vec => MvPolynomial.eval t (compΦ' (lift3 r))) =
              fun t => MvPolynomial.eval t g * MvPolynomial.eval t S := funext fun t => by rw [hS, map_mul]
          rw [hfeq]
          have hd := ((hasFDerivAt_eval_mvPoly g v).differentiableAt.hasFDerivAt).mul
            ((hasFDerivAt_eval_mvPoly S v).differentiableAt.hasFDerivAt)
          change fderiv ℝ ((fun t => MvPolynomial.eval t g) * (fun t => MvPolynomial.eval t S)) v (w_vec a v) = 0
          rw [hd.fderiv]; simp [hgv, hw_ker a v]
      rw [hJ_eval] at hJv
      have hu0 : u = 0 := by
        have h := congrArg (fun x => x ᵥ* (Matrix.of fun m col =>
          Fin.cases (e m) (fun a => fderiv ℝ Φ v (w_vec a v) m) col)⁻¹) hu_mul
        rw [Matrix.vecMul_vecMul, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hJv),
          Matrix.vecMul_one, Matrix.zero_vecMul] at h; exact h
      have hgz0 : grad_z = 0 := by
        have h := congrArg (fun x => x ᵥ* B) hu0
        rw [show u ᵥ* B = grad_z by
          simp [u, Matrix.vecMul_vecMul, Matrix.nonsing_inv_mul B (isUnit_iff_ne_zero.mpr hB_det)]] at h
        simpa using h
      have hk0 := congrFun hgz0 k.succ
      rw [hcompΦ'_eval]
      simpa [grad_z, yv, hlr_pderiv k.succ] using hk0
  -- Minimal-degree contradiction on {r : MvPolynomial (Fin 3) ℝ | r ≠ 0 ∧ g ∣ compΦ' (lift3 r)}!
  have hex_deg : ∃ n : ℕ, ∃ r : MvPolynomial (Fin 3) ℝ, r ≠ 0 ∧ g ∣ compΦ' (lift3 r) ∧ r.totalDegree = n :=
    ⟨R.totalDegree, R, hR_ne, hR_in_I', rfl⟩
  let n₀ := Nat.find hex_deg
  obtain ⟨r, hr_ne, hr_in, hr_deg⟩ := Nat.find_spec hex_deg
  by_cases hn0 : n₀ = 0
  · have hC := MvPolynomial.totalDegree_eq_zero_iff_eq_C.mp (hr_deg.trans hn0)
    have hc0 : r.coeff 0 ≠ 0 := fun h0 => hr_ne (by rw [hC, h0, map_zero])
    rw [hC] at hr_in
    simp only [lift3, compΦ', MvPolynomial.aeval_C, MvPolynomial.algebraMap_eq] at hr_in
    exact hg_irr.not_isUnit (isUnit_of_dvd_unit hr_in ((isUnit_iff_ne_zero.mpr hc0).map MvPolynomial.C))
  · obtain ⟨d, hd⟩ := MvPolynomial.support_nonempty.mpr hr_ne
    have hdeg_ex : ∃ d₀ ∈ r.support, Finsupp.degree d₀ = n₀ := by
      dsimp only [n₀]; rw [← hr_deg, MvPolynomial.totalDegree]
      obtain ⟨d₀, hd₀, hsup⟩ := Finset.exists_mem_eq_sup r.support (MvPolynomial.support_nonempty.mpr hr_ne)
        (fun s : Fin 3 →₀ ℕ => s.sum fun _ k => k)
      refine ⟨d₀, hd₀, ?_⟩
      rw [finsupp_degree_eq_sum, ← finsupp_sum_eq_sum]; exact hsup.symm
    obtain ⟨d₀, hd₀, hd₀_deg⟩ := hdeg_ex
    obtain ⟨k, hk⟩ : ∃ k : Fin 3, 0 < d₀ k := by
      by_contra! h0
      have : Finsupp.degree d₀ = 0 := by
        rw [finsupp_degree_eq_sum]
        exact Finset.sum_eq_zero fun i _ => Nat.eq_zero_of_le_zero (h0 i)
      omega
    have hdk_ne : MvPolynomial.pderiv k r ≠ 0 := fun h0 => by
      have hc := congrArg (fun f : MvPolynomial (Fin 3) ℝ => f.coeff (d₀ - Finsupp.single k 1)) h0
      rw [MvPolynomial.coeff_pderiv, AddMonoidAlgebra.coeff_zero] at hc
      have hadd : d₀ - Finsupp.single k 1 + Finsupp.single k 1 = d₀ := by
        ext j; by_cases hj : j = k
        · subst hj; simp; omega
        · simp [Finsupp.single_eq_of_ne hj]
      rw [hadd] at hc
      have hcast : ((d₀ - Finsupp.single k 1 : Fin 3 →₀ ℕ) k : ℝ) + 1 = (d₀ k : ℝ) := by
        simp; exact_mod_cast (by omega : d₀ k - 1 + 1 = d₀ k)
      rw [hcast] at hc
      exact mul_ne_zero (MvPolynomial.mem_support_iff.mp hd₀) (Nat.cast_ne_zero.mpr (by omega)) hc
    have hdk_lt : (MvPolynomial.pderiv k r).totalDegree < n₀ := by
      rw [MvPolynomial.totalDegree, Finset.sup_lt_iff (by omega : 0 < n₀)]
      intro e he
      have hne : r.coeff (e + Finsupp.single k 1) ≠ 0 := by
        have h := MvPolynomial.mem_support_iff.mp he; rw [MvPolynomial.coeff_pderiv] at h; exact left_ne_zero_of_mul h
      have hle := MvPolynomial.le_totalDegree (MvPolynomial.mem_support_iff.mpr hne)
      rw [finsupp_sum_eq_sum, ← finsupp_degree_eq_sum, finsupp_degree_add_single,
        finsupp_degree_eq_sum, ← finsupp_sum_eq_sum] at hle
      omega
    exact Nat.find_min hex_deg hdk_lt ⟨MvPolynomial.pderiv k r, hdk_ne, hstar r hr_in k, rfl⟩

/-- If a nonzero real polynomial has no sign-changing irreducible factor, it has constant sign! -/
private theorem constant_sign_of_no_signChanging_irred (F : MvPolynomial (Fin 4) ℝ)
    (hno : ∀ g : MvPolynomial (Fin 4) ℝ, Irreducible g → g ∣ F →
      ¬ (∃ a b : Vec, 0 < MvPolynomial.eval a g ∧ MvPolynomial.eval b g < 0)) :
    (∀ v : Vec, 0 ≤ MvPolynomial.eval v F) ∨ (∀ v : Vec, MvPolynomial.eval v F ≤ 0) := by
  by_cases hF0 : F = 0
  · left; intro v; rw [hF0, map_zero]
  induction F using WfDvdMonoid.induction_on_irreducible with
  | zero => exact (hF0 rfl).elim
  | unit u hu =>
    obtain ⟨c, _, rfl⟩ := (isUnit_mvPoly4_iff u).mp hu
    rcases le_total 0 c with h | h
    · left; intro v; simpa using h
    · right; intro v; simpa using h
  | mul a p ha hp ih =>
    have ha_s := ih (fun g hg hgd => hno g hg (hgd.trans (dvd_mul_left _ _))) ha
    have hp_s : (∀ v : Vec, 0 ≤ MvPolynomial.eval v p) ∨ (∀ v : Vec, MvPolynomial.eval v p ≤ 0) := by
      by_contra hnot; push Not at hnot
      obtain ⟨⟨b, hb⟩, ⟨a', ha'⟩⟩ := hnot
      exact hno p hp (dvd_mul_right _ _) ⟨a', b, ha', hb⟩
    rcases hp_s with hp_nn | hp_np <;> rcases ha_s with ha_nn | ha_np
    · left; intro v; rw [map_mul]; exact mul_nonneg (hp_nn v) (ha_nn v)
    · right; intro v; rw [map_mul]; exact mul_nonpos_of_nonneg_of_nonpos (hp_nn v) (ha_np v)
    · right; intro v; rw [map_mul]; exact mul_nonpos_of_nonpos_of_nonneg (hp_np v) (ha_nn v)
    · left; intro v; rw [map_mul]; exact mul_nonneg_of_nonpos_of_nonpos (hp_np v) (ha_np v)

/-- A nonzero constant-sign homogeneous quartic `F` with no real linear factor and no
sign-changing irreducible factor vanishes identically on AT MOST FINITELY MANY 2-planes! -/
private theorem finite_zero_twoPlanes_of_semidef_no_signChanging
    (F : MvPolynomial (Fin 4) ℝ) (hF_hom : F.IsHomogeneous 4) (hF_ne : F ≠ 0)
    (hF_nn : ∀ v : Vec, 0 ≤ MvPolynomial.eval v F)
    (hnoLin : ∀ L G : MvPolynomial (Fin 4) ℝ, L.IsHomogeneous 1 → F ≠ L * G)
    (hnoSC : ∀ g : MvPolynomial (Fin 4) ℝ, Irreducible g → g ∣ F →
      ¬ (∃ a b : Vec, 0 < MvPolynomial.eval a g ∧ MvPolynomial.eval b g < 0)) :
    ∃ planes : Finset (Submodule ℝ Vec), (∀ K ∈ planes, Module.finrank ℝ K = 2) ∧
      ∀ K : Submodule ℝ Vec, Module.finrank ℝ K = 2 →
        (∀ v ∈ K, MvPolynomial.eval v F = 0) → K ∈ planes := by
  classical
  by_cases hsqf : ∀ p : MvPolynomial (Fin 4) ℂ, Irreducible p → ¬ p ^ 2 ∣ toC F
  · -- Case B: F is squarefree over ℂ!
    obtain ⟨v₀, hv₀_ne0⟩ : ∃ v₀ : Vec, MvPolynomial.eval v₀ F ≠ 0 := by
      obtain ⟨v₀, _, hv₀⟩ := exists_mvPoly_ne_zero_in_open F hF_ne Set.univ isOpen_univ ⟨0, trivial⟩
      exact ⟨v₀, hv₀⟩
    have hv₀_pos : 0 < MvPolynomial.eval v₀ F := lt_of_le_of_ne (hF_nn v₀) hv₀_ne0.symm
    have hv₀_v_ne : v₀ ≠ 0 := fun h0 => hv₀_ne0 (by
      rw [h0]; have := hF_hom.eval_smul 0 v₀; simpa [zero_pow (by norm_num : (4 : ℕ) ≠ 0)] using this)
    obtain ⟨B, hB_det, hB0⟩ := exists_invertible_matrix_with_first_col v₀ hv₀_v_ne
    have hBv₀ : B *ᵥ ![1, 0, 0, 0] = v₀ := by
      ext i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four, congrFun hB0 i]
    let c₀ := MvPolynomial.eval v₀ F
    let G : MvPolynomial (Fin 4) ℝ := MvPolynomial.C c₀⁻¹ * affinePullback 0 B F
    have hG_hom : G.IsHomogeneous 4 := by
      simpa using (MvPolynomial.isHomogeneous_C (Fin 4) c₀⁻¹).mul (linearPullback_isHomogeneous B hF_hom)
    have hG_eval (x : Vec) : MvPolynomial.eval x G = c₀⁻¹ * MvPolynomial.eval (B *ᵥ x) F := by
      simp [G, eval_affinePullback]
    have hG_1 : MvPolynomial.eval ![1, 0, 0, 0] G = 1 := by
      rw [hG_eval, hBv₀]; exact inv_mul_cancel₀ hv₀_ne0
    have hG_sqf_R : ∀ q : MvPolynomial (Fin 4) ℝ, Irreducible q → ¬ q ^ 2 ∣ G := by
      intro q hq_irr ⟨H, hH⟩
      have hq_nu : ¬ IsUnit (toC q) := fun hu => by
        obtain ⟨c, hc, hqc⟩ := (isUnit_mvPoly4_iff (toC q)).mp hu
        have hconj := conjC_toC q; rw [hqc, conjC, MvPolynomial.map_C] at hconj
        have hcc : starRingEnd ℂ c = c := by simpa using congrArg (fun f : MvPolynomial (Fin 4) ℂ => f.coeff 0) hconj
        have hc_eq : c = (c.re : ℂ) := Complex.ext rfl (by
          have := congrArg Complex.im hcc; simp only [Complex.conj_im] at this
          simp only [Complex.ofReal_im]; linarith)
        exact hq_irr.not_isUnit ((isUnit_mvPoly4_iff q).mpr ⟨c.re, fun h0 => hc (by rw [hc_eq, h0]; simp),
          MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective
            (by change toC q = toC (MvPolynomial.C c.re); rw [hqc, hc_eq]; simp [toC])⟩)
      have hq_ne : toC q ≠ 0 := fun h0 => hq_irr.ne_zero
        (MvPolynomial.map_injective Complex.ofRealHom Complex.ofReal_injective (by simpa [toC] using h0))
      obtain ⟨p, hp_irr, r, hqr⟩ := WfDvdMonoid.exists_irreducible_factor hq_nu hq_ne
      have hBC_det : (B.map Complex.ofRealHom).det ≠ 0 := by
        have : (B.map Complex.ofRealHom).det = (B.det : ℂ) := by
          change (RingHom.mapMatrix Complex.ofRealHom B).det = Complex.ofRealHom B.det
          rw [← RingHom.map_det]
        rw [this]; exact Complex.ofReal_ne_zero.mpr hB_det
      let eC := affinePullbackEquiv (0 : Fin 4 → ℂ) (B.map Complex.ofRealHom) hBC_det
      have hGC : toC G = MvPolynomial.C (c₀⁻¹ : ℂ) * eC (toC F) := by
        dsimp [G, eC, affinePullbackEquiv]
        rw [map_mul, show toC (MvPolynomial.C c₀⁻¹) = MvPolynomial.C (c₀⁻¹ : ℂ) by simp [toC]]
        congr 1
        suffices ∀ f : MvPolynomial (Fin 4) ℝ,
            toC (affinePullback 0 B f) = affinePullback 0 (B.map Complex.ofRealHom) (toC f) from this F
        intro f
        induction f using MvPolynomial.induction_on with
        | C c => simp [affinePullback, toC]
        | add a b ha hb => simp [map_add, ha, hb]
        | mul_X a i ha => rw [map_mul, map_mul, map_mul, map_mul, ha]; congr 1; simp [affinePullback, toC, Matrix.map_apply]
      have hp2_eC : p ^ 2 ∣ eC (toC F) := by
        refine ⟨MvPolynomial.C (c₀ : ℂ) * (r ^ 2 * toC H), ?_⟩
        have h1 := congrArg toC hH
        rw [hGC, map_mul, map_pow, hqr] at h1
        have h2 := congrArg (MvPolynomial.C (c₀ : ℂ) * ·) h1
        rw [← mul_assoc, ← map_mul, mul_inv_cancel₀ (Complex.ofReal_ne_zero.mpr hv₀_ne0), map_one, one_mul] at h2
        rw [h2]; ring
      exact hsqf (eC.symm p) ((MulEquiv.irreducible_iff eC.symm.toMulEquiv).mpr hp_irr)
        (by
          have h1 := eC.symm.toRingHom.map_dvd hp2_eC
          rw [map_pow] at h1
          have hback : eC.symm (eC (toC F)) = toC F := eC.symm_apply_apply (toC F)
          change eC.symm p ^ 2 ∣ eC.symm (eC (toC F)) at h1
          rwa [hback] at h1)
    let P : Polynomial (MvPolynomial (Fin 3) ℝ) := MvPolynomial.finSuccEquiv ℝ 3 G
    have hcons_deg (n : ℕ) (d : Fin 3 →₀ ℕ) :
        Finsupp.degree (Finsupp.cons n d) = n + Finsupp.degree d := by
      rw [finsupp_degree_eq_sum, Fin.sum_univ_succ, finsupp_degree_eq_sum]
      simp [Finsupp.cons]
    have hP_deg_le : P.natDegree ≤ 4 := by
      refine Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun n hn => ?_
      ext d; rw [MvPolynomial.finSuccEquiv_coeff_coeff]
      apply hG_hom.coeff_eq_zero
      rw [hcons_deg]; omega
    have hP_coeff4 : P.coeff 4 = 1 := by
      ext d; rw [MvPolynomial.finSuccEquiv_coeff_coeff]
      by_cases hd : d = 0
      · subst hd
        have hval : MvPolynomial.eval ![1, 0, 0, 0] G = G.coeff (Finsupp.cons 4 0) := by
          rw [MvPolynomial.eval_eq', Finset.sum_eq_single (Finsupp.cons 4 0)]
          · have hc0 : (Finsupp.cons (4 : ℕ) (0 : Fin 3 →₀ ℕ)) 0 = 4 := rfl
            have hc1 : (Finsupp.cons (4 : ℕ) (0 : Fin 3 →₀ ℕ)) 1 = 0 := rfl
            have hc2 : (Finsupp.cons (4 : ℕ) (0 : Fin 3 →₀ ℕ)) 2 = 0 := rfl
            have hc3 : (Finsupp.cons (4 : ℕ) (0 : Fin 3 →₀ ℕ)) 3 = 0 := rfl
            rw [Fin.prod_univ_four, hc0, hc1, hc2, hc3]; simp
          · intro b hb hne
            by_cases h0 : b 1 = 0 ∧ b 2 = 0 ∧ b 3 = 0
            · exfalso; apply hne
              have hdeg : b 0 + b 1 + b 2 + b 3 = 4 := by
                have := hG_hom (MvPolynomial.mem_support_iff.mp hb)
                rw [finsupp_weight_one_eq_sum, Fin.sum_univ_four] at this; exact this
              ext i; fin_cases i
              · simp [Finsupp.cons]; omega
              · change b 1 = (0 : Fin 3 →₀ ℕ) 0; simpa using h0.1
              · change b 2 = (0 : Fin 3 →₀ ℕ) 1; simpa using h0.2.1
              · change b 3 = (0 : Fin 3 →₀ ℕ) 2; simpa using h0.2.2
            · push Not at h0
              have hprod0 : (∏ i : Fin 4, (![(1 : ℝ), 0, 0, 0] i) ^ b i) = 0 := by
                rw [Fin.prod_univ_four]; simp only [Matrix.cons_val_zero, Matrix.cons_val_one,
                  Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, one_pow, one_mul]
                by_cases h1' : b 1 = 0
                · by_cases h2' : b 2 = 0
                  · rw [zero_pow (h0 h1' h2'), mul_zero]
                  · rw [zero_pow h2', mul_zero, zero_mul]
                · rw [zero_pow h1', zero_mul, zero_mul]
              rw [hprod0, mul_zero]
          · intro hnot; rw [MvPolynomial.notMem_support_iff.mp hnot, zero_mul]
        rw [← hval, hG_1]; simp
      · have hd_pos : 0 < Finsupp.degree d := by
          by_contra h0; apply hd; ext j
          have hle : d j ≤ Finsupp.degree d := by
            rw [finsupp_degree_eq_sum]
            exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ j)
          simp only [Finsupp.coe_zero, Pi.zero_apply]; omega
        rw [hG_hom.coeff_eq_zero]
        · simp [MvPolynomial.coeff_one, Ne.symm hd]
        · rw [hcons_deg]; omega
    have hP_deg : P.natDegree = 4 := le_antisymm hP_deg_le
      (Polynomial.le_natDegree_of_ne_zero (by rw [hP_coeff4]; exact one_ne_zero))
    have hP_mon : P.Monic := by rw [Polynomial.Monic, Polynomial.leadingCoeff, hP_deg, hP_coeff4]
    have hP_sqf : ∀ q : Polynomial (MvPolynomial (Fin 3) ℝ), Irreducible q → ¬ q ^ 2 ∣ P := by
      intro q hq_irr hq2
      let e := (MvPolynomial.finSuccEquiv ℝ 3).toRingEquiv
      exact hG_sqf_R (e.symm q) ((MulEquiv.irreducible_iff e.symm.toMulEquiv).mpr hq_irr)
        (by simpa [P, e, map_pow] using e.symm.toRingHom.map_dvd hq2)
    obtain ⟨A, B_pol, Δ, hΔ_ne, hbez⟩ := exists_bezout_squarefree_deriv P hP_mon hP_sqf
    have hΔ_van (t : ℝ) (y : Fin 3 → ℝ) (h0 : MvPolynomial.eval (B *ᵥ Fin.cons t y) F = 0) :
        MvPolynomial.eval y Δ = 0 := by
      let py : Polynomial ℝ := P.map (MvPolynomial.eval y)
      have hpy_nn : ∀ s : ℝ, 0 ≤ py.eval s := fun s => by
        rw [mvPoly_eval_finSucc_aux, hG_eval]; exact mul_nonneg (inv_pos.mpr hv₀_pos).le (hF_nn _)
      have hpy_t : py.eval t = 0 := by rw [mvPoly_eval_finSucc_aux, hG_eval, h0, mul_zero]
      have hpy_d : py.derivative.eval t = 0 := by
        have hmin : IsLocalMin (fun s : ℝ => py.eval s) t :=
          Filter.Eventually.of_forall fun s => by change py.eval t ≤ py.eval s; rw [hpy_t]; exact hpy_nn s
        rw [← (py.hasDerivAt t).deriv]; exact hmin.deriv_eq_zero
      have hmap := congrArg (fun f : Polynomial (MvPolynomial (Fin 3) ℝ) =>
        Polynomial.eval t (f.map (MvPolynomial.eval y))) hbez
      simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_C, Polynomial.eval_add,
        Polynomial.eval_mul, Polynomial.eval_C, ← Polynomial.derivative_map] at hmap
      change _ * py.eval t + _ * py.derivative.eval t = _ at hmap
      rw [hpy_t, hpy_d, mul_zero, mul_zero, add_zero] at hmap; exact hmap.symm
    -- Any 2-plane K ⊆ {F = 0} projects via π (y = (B⁻¹ *ᵥ v).tail) onto a 2-plane in ℝ³,
    -- whose defining linear form divides Δ in the UFD MvPolynomial (Fin 3) ℝ!
    -- Even better: for each normalizedFactor ℓ of Δ, there is at most one 2-plane in ℝ³ (ker ℓ),
    -- and at most 4×4 = 16 lifts K ⊂ π⁻¹(ker ℓ) with F|_K = 0!
    -- Let's prove finiteness of {K : Submodule ℝ Vec | finrank K = 2 ∧ ∀ v ∈ K, eval v F = 0} directly!
    suffices hfin : ({K : Submodule ℝ Vec | Module.finrank ℝ K = 2 ∧
        ∀ v ∈ K, MvPolynomial.eval v F = 0}).Finite by
      exact ⟨hfin.toFinset, fun K hK => (hfin.mem_toFinset.mp hK).1,
        fun K hK1 hK2 => hfin.mem_toFinset.mpr ⟨hK1, hK2⟩⟩
    let π : Vec →ₗ[ℝ] (Fin 3 → ℝ) :=
      { toFun := fun v j => (B⁻¹ *ᵥ v) j.succ
        map_add' := fun x y => by ext j; simp [Matrix.mulVec_add]
        map_smul' := fun r x => by ext j; simp [Matrix.mulVec_smul] }
    have hkerπ : LinearMap.ker π = Submodule.span ℝ ({v₀} : Set Vec) := by
      ext v; simp only [LinearMap.mem_ker, Submodule.mem_span_singleton]
      constructor
      · intro hv
        refine ⟨(B⁻¹ *ᵥ v) 0, ?_⟩
        have heq : B⁻¹ *ᵥ v = ((B⁻¹ *ᵥ v) 0) • ![1, 0, 0, 0] := by
          ext i; refine Fin.cases (by simp) (fun j => ?_) i
          have hj : (B⁻¹ *ᵥ v) j.succ = 0 := congrFun hv j
          fin_cases j <;> simpa using hj
        calc ((B⁻¹ *ᵥ v) 0) • v₀ = B *ᵥ (((B⁻¹ *ᵥ v) 0) • ![1, 0, 0, 0]) := by
              rw [Matrix.mulVec_smul, hBv₀]
          _ = B *ᵥ (B⁻¹ *ᵥ v) := by rw [← heq]
          _ = v := by rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv B (isUnit_iff_ne_zero.mpr hB_det), Matrix.one_mulVec]
      · rintro ⟨c, rfl⟩
        ext j; simp only [π, LinearMap.coe_mk, AddHom.coe_mk, Matrix.mulVec_smul, Pi.smul_apply, smul_eq_mul, Pi.zero_apply]
        have h1 : B⁻¹ *ᵥ v₀ = ![1, 0, 0, 0] := by
          rw [← hBv₀, Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul B (isUnit_iff_ne_zero.mpr hB_det), Matrix.one_mulVec]
        rw [h1]; fin_cases j <;> simp
    -- Step 1: The image {K.map π | K ∈ S} is finite because each K.map π is a 2D subspace of ℝ³
    -- contained in {Δ = 0}, so its defining linear form (unique up to associates) divides Δ!
    let S := {K : Submodule ℝ Vec | Module.finrank ℝ K = 2 ∧ ∀ v ∈ K, MvPolynomial.eval v F = 0}
    have hmap_dim (K : Submodule ℝ Vec) (hK : K ∈ S) : Module.finrank ℝ (K.map π) = 2 := by
      have hdisj : K ⊓ LinearMap.ker π = ⊥ := by
        rw [hkerπ, eq_bot_iff]; intro v ⟨hvK, hv0⟩
        rw [Submodule.mem_bot]
        obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hv0
        by_contra hc; have hc0 : c ≠ 0 := fun h0 => hc (by simp [h0])
        have hF0 := hK.2 (c • v₀) hvK
        rw [hF_hom.eval_smul] at hF0
        exact mul_ne_zero (pow_ne_zero 4 hc0) hv₀_ne0 hF0
      have hrn := (π.domRestrict K).finrank_range_add_finrank_ker
      have hker0 : Module.finrank ℝ (LinearMap.ker (π.domRestrict K)) = 0 := by
        rw [Submodule.finrank_eq_zero, eq_bot_iff]; intro ⟨v, hvK⟩ hv0
        rw [Submodule.mem_bot]; apply Subtype.ext
        have : v ∈ K ⊓ LinearMap.ker π := ⟨hvK, hv0⟩
        rw [hdisj, Submodule.mem_bot] at this; exact this
      have hrng : LinearMap.range (π.domRestrict K) = K.map π := by
        ext y; simp [Submodule.mem_map]
      rw [hrng, hker0, add_zero] at hrn; rw [hrn, hK.1]
    have hmap_van (K : Submodule ℝ Vec) (hK : K ∈ S) : ∀ y ∈ K.map π, MvPolynomial.eval y Δ = 0 := by
      rintro y ⟨v, hvK, rfl⟩
      have hv_eq : v = B *ᵥ Fin.cons ((B⁻¹ *ᵥ v) 0) (π v) := by
        have hc : Fin.cons ((B⁻¹ *ᵥ v) 0) (π v) = B⁻¹ *ᵥ v := by ext i; refine Fin.cases rfl (fun j => rfl) i
        rw [hc, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv B (isUnit_iff_ne_zero.mpr hB_det), Matrix.one_mulVec]
      exact hΔ_van ((B⁻¹ *ᵥ v) 0) (π v) (by rw [← hv_eq]; exact hK.2 v hvK)
    -- Every 2-plane W ⊆ ℝ³ with Δ|_W = 0 has a defining linear form L_W dividing Δ!
    have hW_fin : ({W : Submodule ℝ (Fin 3 → ℝ) | Module.finrank ℝ W = 2 ∧
        ∀ y ∈ W, MvPolynomial.eval y Δ = 0}).Finite := by
      -- Map each W to its associated normalized irreducible factor in UniqueFactorizationMonoid.normalizedFactors Δ!
      let linPoly (w : Fin 3 → ℝ) : MvPolynomial (Fin 3) ℝ :=
        ∑ j : Fin 3, MvPolynomial.C (w j) * MvPolynomial.X j
      have hlin_eval (w y : Fin 3 → ℝ) : MvPolynomial.eval y (linPoly w) = w ⬝ᵥ y := by
        simp [linPoly, dotProduct]
      have hlin_dvd_and_irr (w : Fin 3 → ℝ) (hw : w ≠ 0) :
          Irreducible (linPoly w) ∧
            ((∀ y : Fin 3 → ℝ, w ⬝ᵥ y = 0 → MvPolynomial.eval y Δ = 0) → linPoly w ∣ Δ) := by
        obtain ⟨k, hk⟩ : ∃ k : Fin 3, w k ≠ 0 := Function.ne_iff.mp hw
        let σ : Equiv.Perm (Fin 3) := Equiv.swap 0 k
        let M3 : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun i j =>
          if i = k then (if j = 0 then (w k)⁻¹ else -(w (σ j) / w k))
          else if i = σ j then 1 else 0
        have hM3_w (x : Fin 3 → ℝ) : w ⬝ᵥ (M3 *ᵥ x) = x 0 := by
          have hrow_k : (M3 *ᵥ x) k = (w k)⁻¹ * x 0 - ∑ j ∈ Finset.univ.erase (0 : Fin 3), (w (σ j) / w k) * x j := by
            simp only [Matrix.mulVec, dotProduct, M3, Matrix.of_apply, ↓reduceIte]
            rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (0 : Fin 3))]
            simp only [↓reduceIte, sub_eq_add_neg, ← Finset.sum_neg_distrib]
            congr 1; refine Finset.sum_congr rfl fun j hj => by
              simp [Finset.mem_erase.mp hj]
          have hrow_ne (i : Fin 3) (hi : i ≠ k) : (M3 *ᵥ x) i = x (σ i) := by
            simp only [Matrix.mulVec, dotProduct, M3, Matrix.of_apply, hi, ↓reduceIte]
            have hterm (j : Fin 3) : (if i = σ j then (1 : ℝ) else 0) * x j =
                if j = σ i then x (σ i) else 0 := by
              by_cases hj : j = σ i
              · subst hj; simp [σ]
              · have hne : i ≠ σ j := fun h => hj (by rw [h]; simp [σ])
                simp [hj, hne]
            simp_rw [hterm]
            simp
          rw [dotProduct, ← Finset.add_sum_erase _ _ (Finset.mem_univ k), hrow_k]
          have hrest : ∑ i ∈ Finset.univ.erase k, w i * (M3 *ᵥ x) i =
              ∑ j ∈ Finset.univ.erase (0 : Fin 3), w (σ j) * x j := by
            refine Finset.sum_bij (fun i _ => σ i) (fun i hi => ?_) (fun _ _ _ _ h => σ.injective h)
              (fun j hj => ⟨σ j, Finset.mem_erase.mpr ⟨fun h => (Finset.mem_erase.mp hj).1 (by
                have := congrArg σ h; simpa [σ] using this), Finset.mem_univ _⟩, by simp [σ]⟩)
              (fun i hi => by rw [hrow_ne i (Finset.mem_erase.mp hi).1]; simp [σ])
            exact Finset.mem_erase.mpr ⟨fun h => (Finset.mem_erase.mp hi).1 (by
              have := congrArg σ h; simpa [σ] using this), Finset.mem_univ _⟩
          rw [hrest, mul_sub, mul_inv_cancel_left₀ hk, Finset.mul_sum]
          have hcancel : ∑ j ∈ Finset.univ.erase (0 : Fin 3), w k * (w (σ j) / w k * x j) =
              ∑ j ∈ Finset.univ.erase (0 : Fin 3), w (σ j) * x j :=
            Finset.sum_congr rfl fun j _ => by field_simp [hk]
          rw [hcancel]; ring
        have hM3_det : M3.det ≠ 0 := by
          intro h0; obtain ⟨x, hx_ne, hx_ker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
          have hx0 : x 0 = 0 := by rw [← hM3_w x, hx_ker, dotProduct_zero]
          apply hx_ne; ext j
          by_cases hj : j = 0
          · rw [hj, hx0]; rfl
          · have hneq : σ j ≠ k := fun h => hj (by have := congrArg σ h; simpa [σ] using this)
            have h1 := congrFun hx_ker (σ j)
            simp only [Matrix.mulVec, dotProduct, M3, Matrix.of_apply, hneq, ↓reduceIte, Pi.zero_apply] at h1
            have hterm (l : Fin 3) : (if σ j = σ l then (1 : ℝ) else 0) * x l = if l = j then x j else 0 := by
              by_cases hlj : l = j
              · subst hlj; simp
              · simp [hlj, σ.injective.ne (Ne.symm hlj)]
            simp_rw [hterm] at h1
            simpa using h1
        let pull3 : MvPolynomial (Fin 3) ℝ →ₐ[ℝ] MvPolynomial (Fin 3) ℝ :=
          MvPolynomial.aeval fun i => ∑ j : Fin 3, MvPolynomial.C (M3 i j) * MvPolynomial.X j
        let pull3Inv : MvPolynomial (Fin 3) ℝ →ₐ[ℝ] MvPolynomial (Fin 3) ℝ :=
          MvPolynomial.aeval fun i => ∑ j : Fin 3, MvPolynomial.C (M3⁻¹ i j) * MvPolynomial.X j
        have hpull_eval (f : MvPolynomial (Fin 3) ℝ) (x : Fin 3 → ℝ) :
            MvPolynomial.eval x (pull3 f) = MvPolynomial.eval (M3 *ᵥ x) f := by
          induction f using MvPolynomial.induction_on with
          | C a => simp [pull3]
          | add a b ha hb => simp [map_add, ha, hb]
          | mul_X a i ha => rw [map_mul, map_mul, map_mul, ha]; congr 1; simp [pull3, Matrix.mulVec, dotProduct]
        have hpull_inv (f : MvPolynomial (Fin 3) ℝ) : pull3Inv (pull3 f) = f := by
          have hX (i : Fin 3) : pull3Inv (pull3 (MvPolynomial.X i)) = MvPolynomial.X i := by
            simp only [pull3, pull3Inv, MvPolynomial.aeval_X, map_sum, map_mul, MvPolynomial.aeval_C,
              MvPolynomial.algebraMap_eq, Finset.mul_sum]
            rw [Finset.sum_comm]
            have hterm (l : Fin 3) : ∑ j : Fin 3, MvPolynomial.C (M3 i j) * (MvPolynomial.C (M3⁻¹ j l) * MvPolynomial.X l) =
                MvPolynomial.C ((M3 * M3⁻¹) i l) * MvPolynomial.X l := by
              simp only [← mul_assoc, ← map_mul, ← Finset.sum_mul, Matrix.mul_apply, map_sum]
            simp_rw [hterm, Matrix.mul_nonsing_inv M3 (isUnit_iff_ne_zero.mpr hM3_det), Matrix.one_apply]
            simp
          induction f using MvPolynomial.induction_on with
          | C a => simp [pull3, pull3Inv]
          | add a b ha hb => simp [map_add, ha, hb]
          | mul_X a i ha => rw [map_mul, map_mul, ha, hX i]
        have hpull_inv' (f : MvPolynomial (Fin 3) ℝ) : pull3 (pull3Inv f) = f := by
          have hX (i : Fin 3) : pull3 (pull3Inv (MvPolynomial.X i)) = MvPolynomial.X i := by
            simp only [pull3, pull3Inv, MvPolynomial.aeval_X, map_sum, map_mul, MvPolynomial.aeval_C,
              MvPolynomial.algebraMap_eq, Finset.mul_sum]
            rw [Finset.sum_comm]
            have hterm (l : Fin 3) : ∑ j : Fin 3, MvPolynomial.C (M3⁻¹ i j) * (MvPolynomial.C (M3 j l) * MvPolynomial.X l) =
                MvPolynomial.C ((M3⁻¹ * M3) i l) * MvPolynomial.X l := by
              simp only [← mul_assoc, ← map_mul, ← Finset.sum_mul, Matrix.mul_apply, map_sum]
            simp_rw [hterm, Matrix.nonsing_inv_mul M3 (isUnit_iff_ne_zero.mpr hM3_det), Matrix.one_apply]
            simp
          induction f using MvPolynomial.induction_on with
          | C a => simp [pull3, pull3Inv]
          | add a b ha hb => simp [map_add, ha, hb]
          | mul_X a i ha => rw [map_mul, map_mul, ha, hX i]
        let e3 : MvPolynomial (Fin 3) ℝ ≃+* MvPolynomial (Fin 3) ℝ :=
          { toFun := pull3, invFun := pull3Inv, left_inv := hpull_inv, right_inv := hpull_inv',
            map_mul' := map_mul pull3, map_add' := map_add pull3 }
        have hpull_lin : pull3 (linPoly w) = MvPolynomial.X 0 := by
          have hdiff : pull3 (linPoly w) - MvPolynomial.X 0 = 0 :=
            mvPoly_eq_zero_of_box _ 0 1 one_pos fun x _ => by
              rw [map_sub, hpull_eval, hlin_eval, hM3_w, MvPolynomial.eval_X, sub_self]
          exact sub_eq_zero.mp hdiff
        refine ⟨?_, fun hvan => ?_⟩
        · have hX_irr : Irreducible (Polynomial.X : Polynomial (MvPolynomial (Fin 2) ℝ)) :=
            Polynomial.prime_X.irreducible
          have hX0_irr : Irreducible (MvPolynomial.X 0 : MvPolynomial (Fin 3) ℝ) := by
            have := (MulEquiv.irreducible_iff (MvPolynomial.finSuccEquiv ℝ 2).toRingEquiv.symm.toMulEquiv).mpr hX_irr
            have hsymm : (MvPolynomial.finSuccEquiv ℝ 2).symm Polynomial.X = MvPolynomial.X 0 := by
              apply (MvPolynomial.finSuccEquiv ℝ 2).injective
              rw [AlgEquiv.apply_symm_apply, MvPolynomial.finSuccEquiv_X_zero]
            simpa [hsymm] using this
          have := (MulEquiv.irreducible_iff e3.symm.toMulEquiv).mpr hX0_irr
          have hsymm : e3.symm (MvPolynomial.X 0) = linPoly w := by
            change pull3Inv (MvPolynomial.X 0) = linPoly w
            rw [← hpull_lin, hpull_inv]
          simpa [hsymm] using this
        · have hX0_dvd : MvPolynomial.X 0 ∣ pull3 Δ := by
            have hc0 : (MvPolynomial.finSuccEquiv ℝ 2 (pull3 Δ)).coeff 0 = 0 :=
              mvPoly_eq_zero_of_box _ 0 1 one_pos fun y _ => by
                have h1 := mvPoly_eval_finSucc_aux (pull3 Δ) 0 y
                rw [← Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_map] at h1
                rw [h1, hpull_eval]
                exact hvan _ (by rw [hM3_w]; rfl)
            have hX_dvd : Polynomial.X ∣ MvPolynomial.finSuccEquiv ℝ 2 (pull3 Δ) :=
              Polynomial.X_dvd_iff.mpr hc0
            obtain ⟨Q, hQ⟩ := hX_dvd
            refine ⟨(MvPolynomial.finSuccEquiv ℝ 2).symm Q, ?_⟩
            apply (MvPolynomial.finSuccEquiv ℝ 2).injective
            rw [map_mul, MvPolynomial.finSuccEquiv_X_zero, AlgEquiv.apply_symm_apply, hQ]
          obtain ⟨Q, hQ⟩ := hX0_dvd
          refine ⟨pull3Inv Q, ?_⟩
          calc Δ = pull3Inv (pull3 Δ) := (hpull_inv Δ).symm
            _ = pull3Inv (MvPolynomial.X 0 * Q) := by rw [hQ]
            _ = pull3Inv (pull3 (linPoly w)) * pull3Inv Q := by rw [map_mul, hpull_lin]
            _ = linPoly w * pull3Inv Q := by rw [hpull_inv]
      have hlin_dvd (w : Fin 3 → ℝ) (hw : w ≠ 0)
          (hvan : ∀ y : Fin 3 → ℝ, w ⬝ᵥ y = 0 → MvPolynomial.eval y Δ = 0) : linPoly w ∣ Δ :=
        (hlin_dvd_and_irr w hw).2 hvan
      have hlin_irr (w : Fin 3 → ℝ) (hw : w ≠ 0) : Irreducible (linPoly w) :=
        (hlin_dvd_and_irr w hw).1
      -- Pick a nonzero normal vector w_W for each 2D subspace W ⊆ ℝ³
      have hex_norm (W : Submodule ℝ (Fin 3 → ℝ)) (hW : Module.finrank ℝ W = 2) :
          ∃ w : Fin 3 → ℝ, w ≠ 0 ∧ W = LinearMap.ker
            ({ toFun := fun y => w ⬝ᵥ y, map_add' := dotProduct_add w,
               map_smul' := fun r y => by simp [dotProduct_smul, smul_eq_mul] } : (Fin 3 → ℝ) →ₗ[ℝ] ℝ) := by
        let b2 : Module.Basis (Fin 2) ℝ W := Module.finBasisOfFinrankEq ℝ W hW
        let u := (b2 0).1; let v := (b2 1).1
        let w : Fin 3 → ℝ := ![u 1 * v 2 - u 2 * v 1, u 2 * v 0 - u 0 * v 2, u 0 * v 1 - u 1 * v 0]
        have huw : w ⬝ᵥ u = 0 := by simp [w, dotProduct, Fin.sum_univ_three]; ring
        have hvw : w ⬝ᵥ v = 0 := by simp [w, dotProduct, Fin.sum_univ_three]; ring
        have hw_ne : w ≠ 0 := by
          intro h0
          have h00 := congrFun h0 0; have h01 := congrFun h0 1; have h02 := congrFun h0 2
          simp [w] at h00 h01 h02
          have hli := b2.linearIndependent
          have hu_ne : u ≠ 0 := fun hu0 => b2.ne_zero 0 (Subtype.ext hu0)
          obtain ⟨i, hi⟩ := Function.ne_iff.mp hu_ne
          have hprop : v = (v i / u i) • u := by
            ext j
            simp only [Pi.smul_apply, smul_eq_mul]
            rw [div_mul_eq_mul_div, eq_div_iff hi]
            fin_cases i <;> fin_cases j <;> simp only [Fin.mk_zero, Fin.mk_one, Fin.reduceFinMk]
            · linear_combination h02
            · linear_combination -h01
            · linear_combination -h02
            · linear_combination h00
            · linear_combination h01
            · linear_combination -h00
          have hdep := Fintype.linearIndependent_iff.mp hli ![-(v i / u i), 1] (by
            apply Subtype.ext
            simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one,
              Submodule.coe_add, Submodule.coe_smul, ZeroMemClass.coe_zero, one_smul]
            change -(v i / u i) • u + v = 0
            have h0' : -(v i / u i) • u + (v i / u i) • u = 0 := by module
            rwa [← hprop] at h0')
          exact one_ne_zero (hdep 1)
        let φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ :=
          { toFun := fun y => w ⬝ᵥ y, map_add' := dotProduct_add w,
            map_smul' := fun r y => by simp [dotProduct_smul, smul_eq_mul] }
        have hle : W ≤ LinearMap.ker φ := by
          intro y hy
          have hrepr := (b2.sum_repr ⟨y, hy⟩).symm
          have hy_eq : y = b2.repr ⟨y, hy⟩ 0 • u + b2.repr ⟨y, hy⟩ 1 • v := by
            simpa only [Fin.sum_univ_two, Submodule.coe_add, Submodule.coe_smul] using congrArg Subtype.val hrepr
          rw [LinearMap.mem_ker, hy_eq, map_add, map_smul, map_smul]
          change b2.repr ⟨y, hy⟩ 0 * (w ⬝ᵥ u) + b2.repr ⟨y, hy⟩ 1 * (w ⬝ᵥ v) = 0
          rw [huw, hvw]; ring
        have hker_dim : Module.finrank ℝ (LinearMap.ker φ) = 2 := by
          have hrn := φ.finrank_range_add_finrank_ker
          have hr1 : Module.finrank ℝ (LinearMap.range φ) = 1 := by
            apply le_antisymm
            · exact (Submodule.finrank_le _).trans (by simp)
            · refine Module.finrank_pos_iff_exists_ne_zero.mpr ⟨⟨φ w, ⟨w, rfl⟩⟩, fun h0 => ?_⟩
              have hww : w ⬝ᵥ w = 0 := congrArg Subtype.val h0
              have hsum : w 0 ^ 2 + w 1 ^ 2 + w 2 ^ 2 = 0 := by
                simpa [dotProduct, Fin.sum_univ_three, sq] using hww
              have hw0 : w 0 = 0 := by nlinarith [sq_nonneg (w 0), sq_nonneg (w 1), sq_nonneg (w 2)]
              have hw1 : w 1 = 0 := by nlinarith [sq_nonneg (w 0), sq_nonneg (w 1), sq_nonneg (w 2)]
              have hw2 : w 2 = 0 := by nlinarith [sq_nonneg (w 0), sq_nonneg (w 1), sq_nonneg (w 2)]
              exact hw_ne (funext fun i => by fin_cases i <;> assumption)
          simp only [hr1, Module.finrank_pi, Fintype.card_fin] at hrn; omega
        exact ⟨w, hw_ne, Submodule.eq_of_le_of_finrank_le hle (by rw [hker_dim, hW])⟩
      -- Map W ↦ normalize (linPoly w_W) into (UniqueFactorizationMonoid.normalizedFactors Δ).toFinset!
      let : NormalizedGCDMonoid (MvPolynomial (Fin 3) ℝ) := Classical.arbitrary _
      let Tset := {W : Submodule ℝ (Fin 3 → ℝ) | Module.finrank ℝ W = 2 ∧ ∀ y ∈ W, MvPolynomial.eval y Δ = 0}
      let f : Tset → MvPolynomial (Fin 3) ℝ := fun W =>
        normalize (linPoly (hex_norm W.1 W.2.1).choose)
      have hf_mem (W : Tset) : f W ∈ (UniqueFactorizationMonoid.normalizedFactors Δ).toFinset := by
        rw [Multiset.mem_toFinset]
        have hw := (hex_norm W.1 W.2.1).choose_spec
        have hdvd : linPoly (hex_norm W.1 W.2.1).choose ∣ Δ := hlin_dvd _ hw.1 fun y hy =>
          W.2.2 y (by rw [hw.2]; exact hy)
        have hirr : Irreducible (linPoly (hex_norm W.1 W.2.1).choose) := hlin_irr _ hw.1
        obtain ⟨q, hq_mem, hq_assoc⟩ := UniqueFactorizationMonoid.exists_mem_normalizedFactors_of_dvd hΔ_ne hirr hdvd
        have heq : f W = q := by
          dsimp only [f]
          have h1 : normalize (linPoly (hex_norm W.1 W.2.1).choose) = normalize q :=
            normalize_eq_normalize_iff.mpr ⟨hq_assoc.dvd, hq_assoc.symm.dvd⟩
          rw [h1]
          exact UniqueFactorizationMonoid.normalize_normalized_factor q hq_mem
        rw [heq]; exact hq_mem
      have hf_inj : Function.Injective f := by
        intro W₁ W₂ heq
        have h1 := (hex_norm W₁.1 W₁.2.1).choose_spec
        have h2 := (hex_norm W₂.1 W₂.2.1).choose_spec
        have hdvd := normalize_eq_normalize_iff.mp heq
        have hassoc : Associated (linPoly (hex_norm W₁.1 W₁.2.1).choose) (linPoly (hex_norm W₂.1 W₂.2.1).choose) :=
          associated_of_dvd_dvd hdvd.1 hdvd.2
        obtain ⟨u, hu⟩ := hassoc
        have hval (y : Fin 3 → ℝ) :
            (hex_norm W₁.1 W₁.2.1).choose ⬝ᵥ y = 0 ↔ (hex_norm W₂.1 W₂.2.1).choose ⬝ᵥ y = 0 := by
          have h2' := congrArg (MvPolynomial.eval y) hu
          rw [map_mul, hlin_eval, hlin_eval] at h2'
          have hu_ne : MvPolynomial.eval y u.val ≠ 0 := by
            have := congrArg (MvPolynomial.eval y) u.val_inv
            rw [map_mul, map_one] at this; exact left_ne_zero_of_mul_eq_one this
          constructor <;> intro h0
          · rw [← h2', h0, zero_mul]
          · rw [h0] at h2'; exact (mul_eq_zero.mp h2').resolve_right hu_ne
        apply Subtype.ext; rw [h1.2, h2.2]; ext y; exact hval y
      exact Set.finite_coe_iff.mp (Finite.of_injective (fun W : Tset =>
        (⟨f W, hf_mem W⟩ : (UniqueFactorizationMonoid.normalizedFactors Δ).toFinset))
        fun W₁ W₂ h => hf_inj (congrArg Subtype.val h))
    -- Step 2: For each W ∈ Tset, the fiber {K ∈ S | K.map π = W} has at most 4×4 = 16 elements!
    have hfib_fin (W : Submodule ℝ (Fin 3 → ℝ)) (hW : Module.finrank ℝ W = 2) :
        ({K : Submodule ℝ Vec | K ∈ S ∧ K.map π = W}).Finite := by
      let bW := Module.finBasisOfFinrankEq ℝ W hW
      let a₁ : Vec := B *ᵥ Fin.cons 0 (bW 0).1
      let a₂ : Vec := B *ᵥ Fin.cons 0 (bW 1).1
      have hπa (k : Fin 2) : π (B *ᵥ Fin.cons 0 (bW k).1) = (bW k).1 := by
        ext j; simp only [π, LinearMap.coe_mk, AddHom.coe_mk, Matrix.mulVec_mulVec,
          Matrix.nonsing_inv_mul B (isUnit_iff_ne_zero.mpr hB_det), Matrix.one_mulVec, Fin.cons_succ]
      let q₁ : Polynomial ℝ := P.map (MvPolynomial.eval (bW 0).1)
      let q₂ : Polynomial ℝ := P.map (MvPolynomial.eval (bW 1).1)
      have hq_ne (k : Fin 2) : P.map (MvPolynomial.eval (bW k).1) ≠ 0 := fun h0 => by
        have hlc := congrArg (fun p : Polynomial ℝ => p.coeff 4) h0
        rw [Polynomial.coeff_map, hP_coeff4, map_one, Polynomial.coeff_zero] at hlc
        exact one_ne_zero hlc
      let Fib := {K : Submodule ℝ Vec | K ∈ S ∧ K.map π = W}
      have hex_c (K : Fib) (k : Fin 2) : ∃ c : ℝ, c • v₀ + B *ᵥ Fin.cons 0 (bW k).1 ∈ K.1 := by
        have hmem : (bW k).1 ∈ K.1.map π := by rw [K.2.2]; exact (bW k).2
        obtain ⟨v, hvK, hvπ⟩ := hmem
        have hdiff : v - B *ᵥ Fin.cons 0 (bW k).1 ∈ LinearMap.ker π := by
          rw [LinearMap.mem_ker, map_sub, hvπ, hπa k, sub_self]
        rw [hkerπ] at hdiff
        obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp hdiff
        refine ⟨c, ?_⟩
        have hv_eq : c • v₀ + B *ᵥ Fin.cons 0 (bW k).1 = v := by rw [hc]; abel
        rw [hv_eq]; exact hvK
      have hcons_eq (c : ℝ) (k : Fin 2) :
          B *ᵥ Fin.cons c (bW k).1 = c • v₀ + B *ᵥ Fin.cons 0 (bW k).1 := by
        rw [← hBv₀, ← Matrix.mulVec_smul, ← Matrix.mulVec_add]
        congr 1; ext i; refine Fin.cases (by simp) (fun j => by simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Fin.cons_succ]; fin_cases j <;> simp) i
      let g : Fib → ℝ × ℝ := fun K => ((hex_c K 0).choose, (hex_c K 1).choose)
      have hg_mem (K : Fib) : g K ∈ (q₁.roots.toFinset ×ˢ q₂.roots.toFinset) := by
        rw [Finset.mem_product, Multiset.mem_toFinset, Multiset.mem_toFinset,
          Polynomial.mem_roots (hq_ne 0), Polynomial.mem_roots (hq_ne 1),
          Polynomial.IsRoot, Polynomial.IsRoot]
        constructor
        · rw [mvPoly_eval_finSucc_aux, hG_eval, hcons_eq _ 0, K.2.1.2 _ (hex_c K 0).choose_spec, mul_zero]
        · rw [mvPoly_eval_finSucc_aux, hG_eval, hcons_eq _ 1, K.2.1.2 _ (hex_c K 1).choose_spec, mul_zero]
      have hg_inj : Function.Injective g := by
        intro K₁ K₂ heq
        have h0 : (hex_c K₁ 0).choose = (hex_c K₂ 0).choose := congrArg Prod.fst heq
        have h1 : (hex_c K₁ 1).choose = (hex_c K₂ 1).choose := congrArg Prod.snd heq
        let u₀ := (hex_c K₁ 0).choose • v₀ + a₁
        let u₁ := (hex_c K₁ 1).choose • v₀ + a₂
        have hu_li : LinearIndependent ℝ ![u₀, u₁] := by
          rw [Fintype.linearIndependent_iff]; intro d hd
          have hπ0 := congrArg π hd
          have hv0π : π v₀ = 0 := LinearMap.mem_ker.mp (hkerπ.symm ▸ Submodule.mem_span_singleton_self v₀)
          simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one,
            map_add, map_smul, u₀, u₁, a₁, a₂, hπa, hv0π, smul_zero, zero_add] at hπ0
          exact Fintype.linearIndependent_iff.mp bW.linearIndependent d (by
            apply Subtype.ext; simpa [Fin.sum_univ_two] using hπ0)
        have hspan_eq (K : Fib) (hu0 : u₀ ∈ K.1) (hu1 : u₁ ∈ K.1) :
            Submodule.span ℝ (Set.range (![u₀, u₁] : Fin 2 → Vec)) = K.1 :=
          Submodule.eq_of_le_of_finrank_le
            (Submodule.span_le.mpr (by rintro _ ⟨k, rfl⟩; fin_cases k <;> assumption))
            (by rw [K.2.1.1, finrank_span_eq_card hu_li, Fintype.card_fin])
        have hu0_2 : u₀ ∈ K₂.1 := by dsimp [u₀]; rw [h0]; exact (hex_c K₂ 0).choose_spec
        have hu1_2 : u₁ ∈ K₂.1 := by dsimp [u₁]; rw [h1]; exact (hex_c K₂ 1).choose_spec
        apply Subtype.ext
        rw [← hspan_eq K₁ (hex_c K₁ 0).choose_spec (hex_c K₁ 1).choose_spec, ← hspan_eq K₂ hu0_2 hu1_2]
      exact Set.finite_coe_iff.mp (Finite.of_injective (fun K : Fib =>
        (⟨g K, hg_mem K⟩ : (q₁.roots.toFinset ×ˢ q₂.roots.toFinset)))
        fun K₁ K₂ h => hg_inj (congrArg Subtype.val h))
    -- Union of finitely many finite fibers is finite!
    have hsub : S ⊆ ⋃ W ∈ {W : Submodule ℝ (Fin 3 → ℝ) | Module.finrank ℝ W = 2 ∧
        ∀ y ∈ W, MvPolynomial.eval y Δ = 0}, {K : Submodule ℝ Vec | K ∈ S ∧ K.map π = W} :=
      fun K hK => Set.mem_biUnion ⟨hmap_dim K hK, hmap_van K hK⟩ ⟨hK, rfl⟩
    exact (hW_fin.biUnion fun W hW => hfib_fin W hW.1).subset hsub
  · -- Case A: F is NOT squarefree over ℂ ⇒ F = c * q² with q semidefinite of rank ≥ 2!
    push Not at hsqf
    obtain ⟨p, hp_irr, hp2⟩ := hsqf
    rcases hom4_not_squarefree_C_cases F hF_hom hF_ne p hp_irr hp2 with
      ⟨L, G, hL, hfac⟩ | ⟨c, q, hq_hom, hfac⟩
    · exact absurd hfac (hnoLin L G hL)
    · have hc_ne : c ≠ 0 := fun h0 => hF_ne (by rw [hfac, h0, map_zero, zero_mul])
      have hq_ne : q ≠ 0 := fun h0 => hF_ne (by rw [hfac, h0, zero_pow two_ne_zero, mul_zero])
      -- q has no sign-changing irreducible factor (since q ∣ F), so q has constant sign!
      have hq_sign := constant_sign_of_no_signChanging_irred q fun g hg hgd =>
        hnoSC g hg (hgd.trans ⟨MvPolynomial.C c * q, by rw [hfac]; ring⟩)
      -- Let Q = symmMatOfHom2 q (or -symmMatOfHom2 q) so ∀ v, 0 ≤ v ⬝ᵥ Q *ᵥ v
      let Q0 := symmMatOfHom2 q
      have hQ0_sym : Q0.IsSymm := symmMatOfHom2_isSymm q
      let Q : Mat := if ∀ v : Vec, 0 ≤ MvPolynomial.eval v q then Q0 else -Q0
      have hQ_sym : Q.IsSymm := by
        dsimp [Q]; split_ifs
        · exact hQ0_sym
        · ext i j; simp [Matrix.transpose_apply, hQ0_sym.apply]
      have hQ_nn (v : Vec) : 0 ≤ v ⬝ᵥ (Q *ᵥ v) := by
        dsimp [Q]; split_ifs with h
        · rw [← eval_symmMatOfHom2 hq_hom]; exact h v
        · have hnp : ∀ u : Vec, MvPolynomial.eval u q ≤ 0 := hq_sign.resolve_left h
          rw [Matrix.neg_mulVec, dotProduct_neg, ← eval_symmMatOfHom2 hq_hom]
          exact neg_nonneg.mpr (hnp v)
      have hQ_zero_iff (v : Vec) : MvPolynomial.eval v F = 0 ↔ Q *ᵥ v = 0 := by
        have hq0 : MvPolynomial.eval v F = 0 ↔ v ⬝ᵥ (Q *ᵥ v) = 0 := by
          rw [hfac, map_mul, MvPolynomial.eval_C, map_pow, mul_eq_zero, pow_eq_zero_iff two_ne_zero]
          simp only [hc_ne, false_or, eval_symmMatOfHom2 hq_hom]
          dsimp [Q, Q0]; split_ifs
          · rfl
          · simp [Matrix.neg_mulVec, dotProduct_neg]
        rw [hq0]; constructor
        · intro h0
          -- For PSD symmetric Q, v ⬝ᵥ Q v = 0 ⇒ Q v = 0 (Cauchy-Schwarz / quadratic nonnegativity)
          ext i; by_contra hne
          let u : Vec := Q *ᵥ v
          have hu_ne : u i ≠ 0 := hne
          have hqu : 0 ≤ u ⬝ᵥ (Q *ᵥ u) := hQ_nn u
          have hsym_dot : u ⬝ᵥ (Q *ᵥ v) = v ⬝ᵥ (Q *ᵥ u) := by
            rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hQ_sym.eq, dotProduct_comm]
          have hnn_t (t : ℝ) : 0 ≤ t ^ 2 * (u ⬝ᵥ (Q *ᵥ u)) + 2 * t * (u ⬝ᵥ u) := by
            have h := hQ_nn (v + t • u)
            rw [Matrix.mulVec_add, Matrix.mulVec_smul, add_dotProduct, dotProduct_add,
              dotProduct_add, smul_dotProduct, dotProduct_smul, dotProduct_smul, smul_dotProduct,
              h0, ← hsym_dot] at h
            simp only [smul_eq_mul] at h
            have h' : (0 : ℝ) + t * (u ⬝ᵥ (Q *ᵥ v)) + (t * (u ⬝ᵥ (Q *ᵥ v)) + t * (t * (u ⬝ᵥ (Q *ᵥ u)))) =
                t ^ 2 * (u ⬝ᵥ (Q *ᵥ u)) + 2 * t * (u ⬝ᵥ u) := by dsimp [u]; ring
            linarith
          have huu : 0 < u ⬝ᵥ u := by
            rw [dotProduct]; refine Finset.sum_pos' (fun j _ => mul_self_nonneg (u j))
              ⟨i, Finset.mem_univ i, mul_self_pos.mpr hu_ne⟩
          by_cases hqu0 : u ⬝ᵥ (Q *ᵥ u) = 0
          · have h := hnn_t (-1); rw [hqu0] at h; linarith
          · have hqup : 0 < u ⬝ᵥ (Q *ᵥ u) := lt_of_le_of_ne hqu (Ne.symm hqu0)
            have h := hnn_t (-(u ⬝ᵥ u) / (u ⬝ᵥ (Q *ᵥ u)))
            have hsimp : (-(u ⬝ᵥ u) / (u ⬝ᵥ (Q *ᵥ u))) ^ 2 * (u ⬝ᵥ (Q *ᵥ u)) +
                2 * (-(u ⬝ᵥ u) / (u ⬝ᵥ (Q *ᵥ u))) * (u ⬝ᵥ u) =
                -((u ⬝ᵥ u) ^ 2 / (u ⬝ᵥ (Q *ᵥ u))) := by field_simp [hqup.ne']; ring
            rw [hsimp] at h
            have hpos : 0 < (u ⬝ᵥ u) ^ 2 / (u ⬝ᵥ (Q *ᵥ u)) := div_pos (sq_pos_of_pos huu) hqup
            linarith
        · intro h0; rw [h0, dotProduct_zero]
      -- ker Q has finrank ≤ 2 (if ≥ 3, Q has rank ≤ 1 ⇒ q = c' * ℓ² ⇒ linear factor of F!)
      have hker_le : Module.finrank ℝ (LinearMap.ker Q.mulVecLin) ≤ 2 := by
        by_contra hgt
        have hrk : Q.rank ≤ 1 := by
          have hrn := Q.mulVecLin.finrank_range_add_finrank_ker
          change Q.rank + _ = _ at hrn; simp only [Module.finrank_pi, Fintype.card_fin] at hrn; omega
        -- Q has rank ≤ 1 and is symmetric and ≠ 0 ⇒ Q = a • vecMulVec u u ⇒ linear factor of F!
        have hQ_ne : Q ≠ 0 := fun h0 => hq_ne (mvPoly_eq_zero_of_box q 0 1 one_pos fun v _ => by
          have h1 : v ⬝ᵥ (Q *ᵥ v) = 0 := by rw [h0, Matrix.zero_mulVec, dotProduct_zero]
          have h2 := (hQ_zero_iff v).mpr (by rw [h0, Matrix.zero_mulVec])
          rw [hfac, map_mul, MvPolynomial.eval_C, map_pow, mul_eq_zero, pow_eq_zero_iff two_ne_zero] at h2
          exact h2.resolve_left hc_ne)
        obtain ⟨u, v, huv⟩ := PersistentPfaffianNet.outer_product_of_rank_le_one Q hrk
        have hu_ne : u ≠ 0 := fun h0 => hQ_ne (by rw [huv, h0]; ext i j; simp [vecMulVec_apply])
        have hv_ne : v ≠ 0 := fun h0 => hQ_ne (by rw [huv, h0]; ext i j; simp [vecMulVec_apply])
        obtain ⟨i₀, hi₀⟩ := Function.ne_iff.mp hu_ne
        let α := v i₀ / u i₀
        have hprop : ∀ j, v j = α * u j := fun j => by
          have hsym := congrFun (congrFun hQ_sym.eq j) i₀
          simp only [Matrix.transpose_apply, huv, vecMulVec_apply] at hsym
          dsimp only [α]; rw [div_mul_eq_mul_div, eq_div_iff hi₀]; linear_combination hsym
        have hα_ne : α ≠ 0 := fun h0 => hv_ne (funext fun j => by
          rw [hprop j, h0, zero_mul]; rfl)
        let L : MvPolynomial (Fin 4) ℝ := ∑ i : Fin 4, MvPolynomial.C (u i) * MvPolynomial.X i
        have hL_hom : L.IsHomogeneous 1 :=
          MvPolynomial.IsHomogeneous.sum _ _ 1 fun i _ => by
            simpa using (MvPolynomial.isHomogeneous_C (Fin 4) (u i)).mul (MvPolynomial.isHomogeneous_X ℝ i)
        have hF_L : F = L * (MvPolynomial.C (c * α ^ 2) * L ^ 3) := by
          have hdiff : F - L * (MvPolynomial.C (c * α ^ 2) * L ^ 3) = 0 :=
            mvPoly_eq_zero_of_box _ 0 1 one_pos fun x _ => by
              rw [map_sub, hfac, map_mul, MvPolynomial.eval_C, map_pow, eval_symmMatOfHom2 hq_hom]
              have hQeq : (x ⬝ᵥ (Q *ᵥ x)) ^ 2 = (x ⬝ᵥ (Q0 *ᵥ x)) ^ 2 := by
                dsimp [Q]; split_ifs
                · rfl
                · simp [Matrix.neg_mulVec, dotProduct_neg]
              rw [← hQeq, huv]
              have hdot : x ⬝ᵥ (vecMulVec u v *ᵥ x) = α * (u ⬝ᵥ x) ^ 2 := by
                simp only [vecMulVec_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, hprop]; ring
              rw [hdot]
              have hLeval : MvPolynomial.eval x L = u ⬝ᵥ x := by
                simp only [L, map_sum, map_mul, MvPolynomial.eval_C, MvPolynomial.eval_X, dotProduct]
              simp only [map_mul, map_pow, MvPolynomial.eval_C, hLeval]; ring
          exact sub_eq_zero.mp hdiff
        exact hnoLin L _ hL_hom hF_L
      -- Any 2-plane K ⊆ ker Q must EQUAL ker Q!
      by_cases hdim2 : Module.finrank ℝ (LinearMap.ker Q.mulVecLin) = 2
      · refine ⟨{LinearMap.ker Q.mulVecLin}, by simp [hdim2], fun K hK hvan => ?_⟩
        rw [Finset.mem_singleton]
        exact Submodule.eq_of_le_of_finrank_le (fun v hv => (hQ_zero_iff v).mp (hvan v hv)) (by rw [hdim2, hK])
      · refine ⟨∅, by simp, fun K hK hvan => ?_⟩
        have hle := Submodule.finrank_mono (show K ≤ LinearMap.ker Q.mulVecLin from
          fun v hv => (hQ_zero_iff v).mp (hvan v hv))
        have hle' : 2 ≤ Module.finrank ℝ (LinearMap.ker Q.mulVecLin) := hK ▸ hle
        omega

/-! ### Section 5: Spectral-Block Helpers, (F1), (F2), and Case (D) / Case (P) Analysis -/

private theorem conj_pfaffianNetRankLeOneAt {V : Submodule ℝ Mat} {M P : Mat}
    (hP : P.det ≠ 0)
    (hnet : PersistentPfaffianNet.PfaffianNetRankLeOneAt V M) :
    PersistentPfaffianNet.PfaffianNetRankLeOneAt
      (V.map ({ toFun := fun X => P⁻¹ * X * P,
                map_add' := fun X Y => by simp [Matrix.mul_add, Matrix.add_mul],
                map_smul' := fun r X => by simp } : Mat →ₗ[ℝ] Mat)) (P⁻¹ * M * P) := by
  intro Ω₁ Ω₂ hΩ₁ hM₁ hΩ₂ hM₂ X₁ Y₁ X₂ Y₂ hX₁ hY₁ hX₂ hY₂
  rcases hX₁ with ⟨X₁₀, hX₁₀, rfl⟩; rcases hY₁ with ⟨Y₁₀, hY₁₀, rfl⟩
  rcases hX₂ with ⟨X₂₀, hX₂₀, rfl⟩; rcases hY₂ with ⟨Y₂₀, hY₂₀, rfl⟩
  have hPinv : P⁻¹ * P = 1 := Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)
  have hPPinv : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
  have hPinv_det : P⁻¹.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hP
  have hΩ_tr (Ω : Mat) (hΩ : Ω.IsSymm) (hM : Ω * (P⁻¹ * M * P) = (P⁻¹ * M * P).transpose * Ω) :
      ((P⁻¹).transpose * Ω * P⁻¹).IsSymm ∧
      ((P⁻¹).transpose * Ω * P⁻¹) * M = M.transpose * ((P⁻¹).transpose * Ω * P⁻¹) := by
    refine ⟨by change ((P⁻¹).transpose * Ω * P⁻¹).transpose = _; simp [Matrix.transpose_mul, hΩ.eq, Matrix.mul_assoc], ?_⟩
    have h1 := congrArg (fun Z => (P⁻¹).transpose * Z * P⁻¹) hM
    have hL : (P⁻¹).transpose * (Ω * (P⁻¹ * M * P)) * P⁻¹ = ((P⁻¹).transpose * Ω * P⁻¹) * M := by
      simp only [Matrix.mul_assoc, hPPinv, Matrix.mul_one]
    have hR : (P⁻¹).transpose * ((P⁻¹ * M * P).transpose * Ω) * P⁻¹ =
        M.transpose * ((P⁻¹).transpose * Ω * P⁻¹) := by
      simp only [Matrix.transpose_mul, Matrix.mul_assoc]
      rw [← Matrix.mul_assoc (P⁻¹).transpose P.transpose, ← Matrix.transpose_mul, hPPinv,
        Matrix.transpose_one, Matrix.one_mul]
    rw [← hL, ← hR]; exact h1
  have h1 := hΩ_tr Ω₁ hΩ₁ hM₁; have h2 := hΩ_tr Ω₂ hΩ₂ hM₂
  have hbase := hnet _ _ h1.1 h1.2 h2.1 h2.2 X₁₀ Y₁₀ X₂₀ Y₂₀ hX₁₀ hY₁₀ hX₂₀ hY₂₀
  have hsk (Ω X : Mat) :
      ((P⁻¹).transpose * Ω * P⁻¹) * X - X.transpose * ((P⁻¹).transpose * Ω * P⁻¹) =
        (P⁻¹).transpose * (Ω * (P⁻¹ * X * P) - (P⁻¹ * X * P).transpose * Ω) * P⁻¹ := by
    simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.transpose_mul, Matrix.mul_assoc]
    congr 1
    · rw [hPPinv, Matrix.mul_one]
    · rw [← Matrix.mul_assoc (P⁻¹).transpose P.transpose, ← Matrix.transpose_mul, hPPinv,
        Matrix.transpose_one, Matrix.one_mul]
  have hcong (S₁ S₂ : Mat) (hS₁ : S₁.transpose = -S₁) (hS₂ : S₂.transpose = -S₂) :
      PersistentPfaffianNet.pfaffianBilin ((P⁻¹).transpose * S₁ * P⁻¹) ((P⁻¹).transpose * S₂ * P⁻¹) =
        P⁻¹.det * PersistentPfaffianNet.pfaffianBilin S₁ S₂ := by
    have hpol (A B : Mat) : PersistentPfaffianNet.pfaffianBilin A B =
        AxisOvaloid.pfaffian4 (A + B) - AxisOvaloid.pfaffian4 A - AxisOvaloid.pfaffian4 B := by
      simp [PersistentPfaffianNet.pfaffianBilin, AxisOvaloid.pfaffian4]; ring
    have hadd : (P⁻¹).transpose * (S₁ + S₂) * P⁻¹ =
        (P⁻¹).transpose * S₁ * P⁻¹ + (P⁻¹).transpose * S₂ * P⁻¹ := by simp [Matrix.mul_add, Matrix.add_mul]
    have hsum : (S₁ + S₂).transpose = -(S₁ + S₂) := by simp [Matrix.transpose_add, hS₁, hS₂]; abel
    rw [hpol, hpol, ← hadd, AxisOvaloid.pfaffian4_congruence P⁻¹ (S₁ + S₂) hsum,
      AxisOvaloid.pfaffian4_congruence P⁻¹ S₁ hS₁, AxisOvaloid.pfaffian4_congruence P⁻¹ S₂ hS₂]
    ring
  have hskew (Ω X : Mat) (hΩ : Ω.IsSymm) : (Ω * X - X.transpose * Ω).transpose = -(Ω * X - X.transpose * Ω) := by
    simp [Matrix.transpose_sub, Matrix.transpose_mul, hΩ.eq]
  unfold PersistentPfaffianNet.pfaffianMinorEq at hbase ⊢
  dsimp only [LinearMap.coe_mk, AddHom.coe_mk]
  rw [hsk Ω₁ X₁₀, hsk Ω₁ Y₁₀, hsk Ω₂ X₂₀, hsk Ω₂ Y₂₀, hsk Ω₁ X₂₀, hsk Ω₁ Y₂₀, hsk Ω₂ X₁₀, hsk Ω₂ Y₁₀,
    hcong _ _ (hskew _ _ hΩ₁) (hskew _ _ hΩ₁), hcong _ _ (hskew _ _ hΩ₂) (hskew _ _ hΩ₂),
    hcong _ _ (hskew _ _ hΩ₁) (hskew _ _ hΩ₁), hcong _ _ (hskew _ _ hΩ₂) (hskew _ _ hΩ₂)] at hbase
  exact mul_left_cancel₀ (mul_ne_zero hPinv_det hPinv_det) (by linear_combination hbase)

/-- Extract proportionality `Q_{s A + t D}(Ω) = (α s² + 2 β s t + γ t²) τ(Ω)` from
`PfaffianNetRankLeOneAt V (spectralBlocks a b c d)`. -/
private theorem pfaffianNet_factorization_at_spectral (a b c d : ℝ)
    {V : Submodule ℝ Mat} {A D : Mat} (hA : A ∈ V) (hD : D ∈ V)
    (hnet : PersistentPfaffianNet.PfaffianNetRankLeOneAt V (Div443.spectralBlocks a b c d)) :
    ∃ (α β γ : ℝ) (τ : Vec → ℝ),
      ∀ s t : ℝ, ∀ v : Vec,
        Div443.pfaffian (Div443.skewForm (Div443.quadricOmega (v 0) (v 1) (v 2) (v 3)) (s • A + t • D)) =
          (α * s ^ 2 + 2 * β * s * t + γ * t ^ 2) * τ v ∧
        Div443.pfaffianBilinear
          (Div443.skewForm (Div443.quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
          (Div443.skewForm (Div443.quadricOmega (v 0) (v 1) (v 2) (v 3)) D) = β * τ v := by
  let Ω (v : Vec) : Mat := Div443.quadricOmega (v 0) (v 1) (v 2) (v 3)
  have hΩ_sym (v : Vec) : (Ω v).IsSymm := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Ω, Div443.quadricOmega]
  have hΩ_M (v : Vec) : Ω v * Div443.spectralBlocks a b c d = (Div443.spectralBlocks a b c d).transpose * Ω v :=
    (Div443.quadricOmega_symmetrizes a b c d (v 0) (v 1) (v 2) (v 3)).2
  let qA (v : Vec) : ℝ := Div443.pfaffian (Div443.skewForm (Ω v) A)
  let qB (v : Vec) : ℝ := Div443.pfaffianBilinear (Div443.skewForm (Ω v) A) (Div443.skewForm (Ω v) D)
  let qD (v : Vec) : ℝ := Div443.pfaffian (Div443.skewForm (Ω v) D)
  have hbil_eq (S₁ S₂ : Mat) :
      PersistentPfaffianNet.pfaffianBilin S₁ S₂ = 2 * Div443.pfaffianBilinear S₁ S₂ := by
    simp [PersistentPfaffianNet.pfaffianBilin, Div443.pfaffianBilinear]; ring
  have hbil_self (S : Mat) :
      PersistentPfaffianNet.pfaffianBilin S S = 2 * Div443.pfaffian S := by
    simp [PersistentPfaffianNet.pfaffianBilin, Div443.pfaffian]; ring
  have hprop (X₁ Y₁ X₂ Y₂ : Mat) (hX₁ : X₁ ∈ V) (hY₁ : Y₁ ∈ V) (hX₂ : X₂ ∈ V) (hY₂ : Y₂ ∈ V) (v₁ v₂ : Vec) :
      Div443.pfaffianBilinear (Div443.skewForm (Ω v₁) X₁) (Div443.skewForm (Ω v₁) Y₁) *
      Div443.pfaffianBilinear (Div443.skewForm (Ω v₂) X₂) (Div443.skewForm (Ω v₂) Y₂) =
      Div443.pfaffianBilinear (Div443.skewForm (Ω v₁) X₂) (Div443.skewForm (Ω v₁) Y₂) *
      Div443.pfaffianBilinear (Div443.skewForm (Ω v₂) X₁) (Div443.skewForm (Ω v₂) Y₁) := by
    have h := hnet (Ω v₁) (Ω v₂) (hΩ_sym v₁) (hΩ_M v₁) (hΩ_sym v₂) (hΩ_M v₂) X₁ Y₁ X₂ Y₂ hX₁ hY₁ hX₂ hY₂
    unfold PersistentPfaffianNet.pfaffianMinorEq at h
    simp only [hbil_eq] at h
    change 2 * Div443.pfaffianBilinear (Div443.skewForm (Ω v₁) X₁) (Div443.skewForm (Ω v₁) Y₁) *
        (2 * Div443.pfaffianBilinear (Div443.skewForm (Ω v₂) X₂) (Div443.skewForm (Ω v₂) Y₂)) =
      2 * Div443.pfaffianBilinear (Div443.skewForm (Ω v₁) X₂) (Div443.skewForm (Ω v₁) Y₂) *
        (2 * Div443.pfaffianBilinear (Div443.skewForm (Ω v₂) X₁) (Div443.skewForm (Ω v₂) Y₁)) at h
    linarith
  have hself (S : Mat) : Div443.pfaffianBilinear S S = Div443.pfaffian S := by
    simp [Div443.pfaffianBilinear, Div443.pfaffian]; ring
  have hexp (s t : ℝ) (v : Vec) :
      Div443.pfaffian (Div443.skewForm (Ω v) (s • A + t • D)) =
        s ^ 2 * qA v + 2 * s * t * qB v + t ^ 2 * qD v := by
    have hsk : Div443.skewForm (Ω v) (s • A + t • D) =
        s • Div443.skewForm (Ω v) A + t • Div443.skewForm (Ω v) D := by
      simp [Div443.skewForm, Matrix.mul_add, Matrix.transpose_add,
        Matrix.transpose_smul, Matrix.add_mul]; module
    rw [hsk]; simp [qA, qB, qD, Div443.pfaffian, Div443.pfaffianBilinear]; ring
  by_cases hall0 : ∀ v : Vec, qA v = 0 ∧ qB v = 0 ∧ qD v = 0
  · refine ⟨0, 0, 0, fun _ => 0, fun s t v => ⟨?_, ?_⟩⟩
    · rw [hexp, (hall0 v).1, (hall0 v).2.1, (hall0 v).2.2]; ring
    · change qB v = _; rw [(hall0 v).2.1]; ring
  · push Not at hall0
    obtain ⟨v₀, hv₀⟩ := hall0
    by_cases hA0 : qA v₀ ≠ 0
    · refine ⟨1, qB v₀ / qA v₀, qD v₀ / qA v₀, qA, fun s t v => ?_⟩
      have hB : qB v = (qB v₀ / qA v₀) * qA v := by
        have h := hprop A D A A hA hD hA hA v v₀
        rw [hself, hself] at h; rw [div_mul_eq_mul_div, eq_div_iff hA0]; linear_combination h
      have hD' : qD v = (qD v₀ / qA v₀) * qA v := by
        have h := hprop D D A A hD hD hA hA v v₀
        rw [hself, hself, hself, hself] at h; rw [div_mul_eq_mul_div, eq_div_iff hA0]; linear_combination h
      exact ⟨by rw [hexp, hB, hD']; ring, hB⟩
    · push Not at hA0
      by_cases hB0 : qB v₀ ≠ 0
      · refine ⟨0, 1, qD v₀ / qB v₀, qB, fun s t v => ?_⟩
        have hA' : qA v = 0 := by
          have h := hprop A A A D hA hA hA hD v v₀
          rw [hself, hself] at h; change qA v * qB v₀ = qB v * qA v₀ at h
          rw [hA0, mul_zero] at h; exact (mul_eq_zero.mp h).resolve_right hB0
        have hD' : qD v = (qD v₀ / qB v₀) * qB v := by
          have h := hprop D D A D hD hD hA hD v v₀
          rw [hself, hself] at h; rw [div_mul_eq_mul_div, eq_div_iff hB0]; linear_combination h
        exact ⟨by rw [hexp, hA', hD']; ring, by ring⟩
      · push Not at hB0
        have hD0 : qD v₀ ≠ 0 := hv₀ hA0 hB0
        refine ⟨0, 0, 1, qD, fun s t v => ?_⟩
        have hA' : qA v = 0 := by
          have h := hprop A A D D hA hA hD hD v v₀
          rw [hself, hself, hself, hself] at h; change qA v * qD v₀ = qD v * qA v₀ at h
          rw [hA0, mul_zero] at h; exact (mul_eq_zero.mp h).resolve_right hD0
        have hB' : qB v = 0 := by
          have h := hprop A D D D hA hD hD hD v v₀
          rw [hself, hself] at h; change qB v * qD v₀ = qD v * qB v₀ at h
          rw [hB0, mul_zero] at h; exact (mul_eq_zero.mp h).resolve_right hD0
        exact ⟨by rw [hexp, hA', hB']; ring, by change qB v = 0 * qD v; rw [hB']; ring⟩

/-- A `2×2` pencil `s B₁ + t B₂` of singular matrices has a common right kernel or a common left kernel! -/
private theorem singular_twoByTwo_pencil_common_kernel (B₁ B₂ : Matrix (Fin 2) (Fin 2) ℝ)
    (hsing : ∀ s t : ℝ, (s • B₁ + t • B₂).det = 0) :
    (∃ w : Fin 2 → ℝ, w ≠ 0 ∧ B₁ *ᵥ w = 0 ∧ B₂ *ᵥ w = 0) ∨
    (∃ u : Fin 2 → ℝ, u ≠ 0 ∧ u ᵥ* B₁ = 0 ∧ u ᵥ* B₂ = 0) := by
  have hfact (B : Matrix (Fin 2) (Fin 2) ℝ) (hd : B.det = 0) :
      ∃ a b : Fin 2 → ℝ, B = vecMulVec a b := by
    rw [Matrix.det_fin_two] at hd
    by_cases h00 : B 0 0 ≠ 0
    · refine ⟨![B 0 0, B 1 0], ![1, B 0 1 / B 0 0], ?_⟩
      ext i j; fin_cases i <;> fin_cases j <;> simp [vecMulVec_apply]
      · field_simp [h00]
      · field_simp [h00]; linarith
    · push Not at h00
      by_cases h01 : B 0 1 ≠ 0
      · have h10 : B 1 0 = 0 := by
          have : B 0 1 * B 1 0 = 0 := by rw [h00, zero_mul, zero_sub, neg_eq_zero] at hd; exact hd
          exact (mul_eq_zero.mp this).resolve_left h01
        refine ⟨![B 0 1, B 1 1], ![0, 1], ?_⟩
        ext i j; fin_cases i <;> fin_cases j <;> simp [vecMulVec_apply, h00, h10]
      · push Not at h01
        refine ⟨![0, 1], ![B 1 0, B 1 1], ?_⟩
        ext i j; fin_cases i <;> fin_cases j <;> simp [vecMulVec_apply, h00, h01]
  have hd1 : B₁.det = 0 := by simpa using hsing 1 0
  have hd2 : B₂.det = 0 := by simpa using hsing 0 1
  have hd12 : (B₁ + B₂).det = 0 := by simpa using hsing 1 1
  obtain ⟨a₁, b₁, rfl⟩ := hfact B₁ hd1
  obtain ⟨a₂, b₂, rfl⟩ := hfact B₂ hd2
  have hprod : (a₁ 0 * a₂ 1 - a₁ 1 * a₂ 0) * (b₁ 0 * b₂ 1 - b₁ 1 * b₂ 0) = 0 := by
    have h := hd12
    simp only [Matrix.det_fin_two, Matrix.add_apply, vecMulVec_apply] at h
    linear_combination h
  rcases mul_eq_zero.mp hprod with ha | hb
  · right
    by_cases ha1 : a₁ = 0
    · by_cases ha2 : a₂ = 0
      · exact ⟨![1, 0], fun h => one_ne_zero (congrFun h 0),
          by rw [ha1]; ext j; simp [Matrix.vecMul, dotProduct, vecMulVec_apply],
          by rw [ha2]; ext j; simp [Matrix.vecMul, dotProduct, vecMulVec_apply]⟩
      · refine ⟨![-a₂ 1, a₂ 0], fun h => ha2 (funext fun i => by
            fin_cases i
            · exact congrFun h 1
            · simpa using congrFun h 0),
          by rw [ha1]; ext j; simp [Matrix.vecMul, dotProduct, vecMulVec_apply], ?_⟩
        ext j; simp [Matrix.vecMul, dotProduct, Fin.sum_univ_two, vecMulVec_apply]; ring
    · refine ⟨![-a₁ 1, a₁ 0], fun h => ha1 (funext fun i => by
          fin_cases i
          · exact congrFun h 1
          · simpa using congrFun h 0),
        by ext j; simp [Matrix.vecMul, dotProduct, Fin.sum_univ_two, vecMulVec_apply]; ring,
        by ext j; simp [Matrix.vecMul, dotProduct, Fin.sum_univ_two, vecMulVec_apply]; linear_combination b₂ j * ha⟩
  · left
    by_cases hb1 : b₁ = 0
    · by_cases hb2 : b₂ = 0
      · exact ⟨![1, 0], fun h => one_ne_zero (congrFun h 0),
          by rw [hb1]; ext i; simp [Matrix.mulVec, dotProduct, vecMulVec_apply],
          by rw [hb2]; ext i; simp [Matrix.mulVec, dotProduct, vecMulVec_apply]⟩
      · refine ⟨![-b₂ 1, b₂ 0], fun h => hb2 (funext fun i => by
            fin_cases i
            · exact congrFun h 1
            · simpa using congrFun h 0),
          by rw [hb1]; ext i; simp [Matrix.mulVec, dotProduct, vecMulVec_apply], ?_⟩
        ext i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, vecMulVec_apply]; ring
    · refine ⟨![-b₁ 1, b₁ 0], fun h => hb1 (funext fun i => by
          fin_cases i
          · exact congrFun h 1
          · simpa using congrFun h 0),
        by ext i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, vecMulVec_apply]; ring,
        by ext i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two, vecMulVec_apply]; linear_combination a₂ i * hb⟩

/-- Case (D) algebra from `DivisionDeltaDichotomy`: given `M' = spectralBlocks a b c d`,
`A', D'` with `Q_{A'} = Q_{D'}`, `B_{A', D'} = 0`, `0 < betaVal A'`, `0 < deltaVal A'`,
`0 < frakB * frakD`, and `∀ lam μ, 0 ≤ det(lam • 1 + μ • M' + A')`, there exist `lam, μ` such
that `(lam • 1 + μ • M' + A').rank ≤ 2`! -/
private def phi1C (f : Mat → ℂ) (A D : Mat) : ℂ := (f A - Complex.I * f D) / 2
private def phi2C (f : Mat → ℂ) (A D : Mat) : ℂ := (f A + Complex.I * f D) / 2

private def frakBC (A D : Mat) : ℝ :=
  Complex.normSq (phi1C Div443.blkB A D) + Complex.normSq (phi1C Div443.blkBp A D) -
    Complex.normSq (phi2C Div443.blkB A D) - Complex.normSq (phi2C Div443.blkBp A D)

private def frakDC (A D : Mat) : ℝ :=
  Complex.normSq (phi1C Div443.blkD A D) + Complex.normSq (phi1C Div443.blkDp A D) -
    Complex.normSq (phi2C Div443.blkD A D) - Complex.normSq (phi2C Div443.blkDp A D)

private def orientDetC (M A D : Mat) (v : Vec) : ℝ :=
  (Matrix.of fun i j => (![v, M *ᵥ v, A *ᵥ v, D *ᵥ v] : Fin 4 → Vec) j i).det

private theorem orientDetC_e2_add_e3 (a b c d : ℝ) (A D : Mat) :
    orientDetC (Div443.spectralBlocks a b c d) A D ![0, 0, 1, 0] +
    orientDetC (Div443.spectralBlocks a b c d) A D ![0, 0, 0, 1] = 2 * d * frakBC A D := by
  simp [orientDetC, frakBC, phi1C, phi2C, Div443.blkB, Div443.blkBp, Div443.planarLinear,
    Div443.planarAntilinear, Div443.cross12, Div443.spectralBlocks, Matrix.det_succ_row_zero,
    Matrix.submatrix_apply, Fin.succAbove, Fin.sum_univ_succ,
    Matrix.mulVec, dotProduct, Complex.normSq_apply]
  ring

private theorem orientDetC_e0_add_e1 (a b c d : ℝ) (A D : Mat) :
    orientDetC (Div443.spectralBlocks a b c d) A D ![1, 0, 0, 0] +
    orientDetC (Div443.spectralBlocks a b c d) A D ![0, 1, 0, 0] = 2 * b * frakDC A D := by
  simp [orientDetC, frakDC, phi1C, phi2C, Div443.blkD, Div443.blkDp, Div443.planarLinear,
    Div443.planarAntilinear, Div443.cross21, Div443.spectralBlocks, Matrix.det_succ_row_zero,
    Matrix.submatrix_apply, Fin.succAbove, Fin.sum_univ_succ,
    Matrix.mulVec, dotProduct, Complex.normSq_apply]
  ring

private theorem orientDetC_conj_det_one (M A D R Rinv : Mat)
    (hRR : R * Rinv = 1) (hRdet : R.det = 1) (hRM : Rinv * M * R = M) (v : Vec) :
    orientDetC M A D (R *ᵥ v) = orientDetC M (Rinv * A * R) (Rinv * D * R) v := by
  have hmat : (Matrix.of fun i j => (![R *ᵥ v, M *ᵥ (R *ᵥ v), A *ᵥ (R *ᵥ v), D *ᵥ (R *ᵥ v)] : Fin 4 → Vec) j i) =
      R * (Matrix.of fun i j => (![v, M *ᵥ v, (Rinv * A * R) *ᵥ v, (Rinv * D * R) *ᵥ v] : Fin 4 → Vec) j i) := by
    have hMR : R * M = M * R := by
      calc R * M = R * (Rinv * M * R) := by rw [hRM]
        _ = (R * Rinv) * (M * R) := by simp only [Matrix.mul_assoc]
        _ = M * R := by rw [hRR, Matrix.one_mul]
    have hAR : R * (Rinv * A * R) = A * R := by
      calc R * (Rinv * A * R) = (R * Rinv) * (A * R) := by simp only [Matrix.mul_assoc]
        _ = A * R := by rw [hRR, Matrix.one_mul]
    have hDR : R * (Rinv * D * R) = D * R := by
      calc R * (Rinv * D * R) = (R * Rinv) * (D * R) := by simp only [Matrix.mul_assoc]
        _ = D * R := by rw [hRR, Matrix.one_mul]
    ext i j
    fin_cases j
    · simp [Matrix.mul_apply, Matrix.mulVec, dotProduct]
    · have hvec : M *ᵥ (R *ᵥ v) = R *ᵥ (M *ᵥ v) := by
        rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, hMR]
      change (M *ᵥ (R *ᵥ v)) i = ∑ k, R i k * (M *ᵥ v) k
      exact congrFun hvec i
    · have hvec : A *ᵥ (R *ᵥ v) = R *ᵥ ((Rinv * A * R) *ᵥ v) := by
        rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, hAR]
      change (A *ᵥ (R *ᵥ v)) i = ∑ k, R i k * ((Rinv * A * R) *ᵥ v) k
      exact congrFun hvec i
    · have hvec : D *ᵥ (R *ᵥ v) = R *ᵥ ((Rinv * D * R) *ᵥ v) := by
        rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, hDR]
      change (D *ᵥ (R *ᵥ v)) i = ∑ k, R i k * ((Rinv * D * R) *ᵥ v) k
      exact congrFun hvec i
  dsimp only [orientDetC]
  rw [hmat, Matrix.det_mul, hRdet, one_mul]

private theorem orientDetC_rot_e0_add_e1 (a b c d θ : ℝ) (A D : Mat) :
    orientDetC (Div443.spectralBlocks a b c d) A D ![Real.cos θ, Real.sin θ, 0, 0] +
    orientDetC (Div443.spectralBlocks a b c d) A D ![-Real.sin θ, Real.cos θ, 0, 0] =
      2 * b * frakDC A D := by
  let R : Mat := !![Real.cos θ, -Real.sin θ, 0, 0; Real.sin θ, Real.cos θ, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]
  let Rinv : Mat := !![Real.cos θ, Real.sin θ, 0, 0; -Real.sin θ, Real.cos θ, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]
  have hcs := Real.cos_sq_add_sin_sq θ
  have hRR : R * Rinv = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [R, Rinv, Matrix.mul_apply, Fin.sum_univ_four]
    all_goals first | linear_combination hcs | linear_combination -hcs | ring
  have hRdet : R.det = 1 := by
    rw [Matrix.det_succ_row_zero]
    simp [R, Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
    linear_combination hcs
  have hRM : Rinv * Div443.spectralBlocks a b c d * R = Div443.spectralBlocks a b c d := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [R, Rinv, Div443.spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four]
    all_goals first | linear_combination a * hcs | linear_combination b * hcs | linear_combination -b * hcs
  have he0 : ![Real.cos θ, Real.sin θ, 0, 0] = R *ᵥ ![1, 0, 0, 0] := by
    ext i; fin_cases i <;> simp [R, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  have he1 : ![-Real.sin θ, Real.cos θ, 0, 0] = R *ᵥ ![0, 1, 0, 0] := by
    ext i; fin_cases i <;> simp [R, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  rw [he0, he1, orientDetC_conj_det_one _ A D R Rinv hRR hRdet hRM,
    orientDetC_conj_det_one _ A D R Rinv hRR hRdet hRM, orientDetC_e0_add_e1]
  congr 1
  let ζ : ℂ := (Real.cos θ : ℂ) + (Real.sin θ : ℂ) * Complex.I
  have hζ : Complex.normSq ζ = 1 := by
    simp only [ζ, Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.mul_re,
      Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
    linear_combination hcs
  have hblkD (X : Mat) : Div443.blkD (Rinv * X * R) = ζ * Div443.blkD X := by
    apply Complex.ext <;>
      simp [ζ, R, Rinv, Div443.blkD, Div443.planarLinear, Div443.cross21,
        Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four] <;> ring
  have hblkDp (X : Mat) : Div443.blkDp (Rinv * X * R) = star ζ * Div443.blkDp X := by
    apply Complex.ext <;>
      simp [ζ, R, Rinv, Div443.blkDp, Div443.planarAntilinear, Div443.cross21,
        Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four] <;> ring
  have hp1D : phi1C Div443.blkD (Rinv * A * R) (Rinv * D * R) = ζ * phi1C Div443.blkD A D := by
    simp [phi1C, hblkD]; ring
  have hp2D : phi2C Div443.blkD (Rinv * A * R) (Rinv * D * R) = ζ * phi2C Div443.blkD A D := by
    simp [phi2C, hblkD]; ring
  have hp1Dp : phi1C Div443.blkDp (Rinv * A * R) (Rinv * D * R) = star ζ * phi1C Div443.blkDp A D := by
    simp [phi1C, hblkDp]; ring
  have hp2Dp : phi2C Div443.blkDp (Rinv * A * R) (Rinv * D * R) = star ζ * phi2C Div443.blkDp A D := by
    simp [phi2C, hblkDp]; ring
  simp only [frakDC, hp1D, hp2D, hp1Dp, hp2Dp, map_mul, Complex.star_def, Complex.normSq_conj, hζ, one_mul]

private theorem orientDetC_rot_e2_add_e3 (a b c d θ : ℝ) (A D : Mat) :
    orientDetC (Div443.spectralBlocks a b c d) A D ![0, 0, Real.cos θ, Real.sin θ] +
    orientDetC (Div443.spectralBlocks a b c d) A D ![0, 0, -Real.sin θ, Real.cos θ] =
      2 * d * frakBC A D := by
  let R : Mat := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, Real.cos θ, -Real.sin θ; 0, 0, Real.sin θ, Real.cos θ]
  let Rinv : Mat := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, Real.cos θ, Real.sin θ; 0, 0, -Real.sin θ, Real.cos θ]
  have hcs := Real.cos_sq_add_sin_sq θ
  have hRR : R * Rinv = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [R, Rinv, Matrix.mul_apply, Fin.sum_univ_four]
    all_goals first | linear_combination hcs | linear_combination -hcs | ring
  have hRdet : R.det = 1 := by
    rw [Matrix.det_succ_row_zero]
    simp [R, Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
    linear_combination hcs
  have hRM : Rinv * Div443.spectralBlocks a b c d * R = Div443.spectralBlocks a b c d := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [R, Rinv, Div443.spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four]
    all_goals first | linear_combination c * hcs | linear_combination d * hcs | linear_combination -d * hcs
  have he2 : ![0, 0, Real.cos θ, Real.sin θ] = R *ᵥ ![0, 0, 1, 0] := by
    ext i; fin_cases i <;> simp [R, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  have he3 : ![0, 0, -Real.sin θ, Real.cos θ] = R *ᵥ ![0, 0, 0, 1] := by
    ext i; fin_cases i <;> simp [R, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  rw [he2, he3, orientDetC_conj_det_one _ A D R Rinv hRR hRdet hRM,
    orientDetC_conj_det_one _ A D R Rinv hRR hRdet hRM, orientDetC_e2_add_e3]
  congr 1
  let ζ : ℂ := (Real.cos θ : ℂ) + (Real.sin θ : ℂ) * Complex.I
  have hζ : Complex.normSq ζ = 1 := by
    simp only [ζ, Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.mul_re,
      Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
    linear_combination hcs
  have hblkB (X : Mat) : Div443.blkB (Rinv * X * R) = ζ * Div443.blkB X := by
    apply Complex.ext <;>
      simp [ζ, R, Rinv, Div443.blkB, Div443.planarLinear, Div443.cross12,
        Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four] <;> ring
  have hblkBp (X : Mat) : Div443.blkBp (Rinv * X * R) = star ζ * Div443.blkBp X := by
    apply Complex.ext <;>
      simp [ζ, R, Rinv, Div443.blkBp, Div443.planarAntilinear, Div443.cross12,
        Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four] <;> ring
  have hp1B : phi1C Div443.blkB (Rinv * A * R) (Rinv * D * R) = ζ * phi1C Div443.blkB A D := by
    simp [phi1C, hblkB]; ring
  have hp2B : phi2C Div443.blkB (Rinv * A * R) (Rinv * D * R) = ζ * phi2C Div443.blkB A D := by
    simp [phi2C, hblkB]; ring
  have hp1Bp : phi1C Div443.blkBp (Rinv * A * R) (Rinv * D * R) = star ζ * phi1C Div443.blkBp A D := by
    simp [phi1C, hblkBp]; ring
  have hp2Bp : phi2C Div443.blkBp (Rinv * A * R) (Rinv * D * R) = star ζ * phi2C Div443.blkBp A D := by
    simp [phi2C, hblkBp]; ring
  simp only [frakBC, hp1B, hp2B, hp1Bp, hp2Bp, map_mul, Complex.star_def, Complex.normSq_conj, hζ, one_mul]

private theorem caseD_exists_rankLeTwo_slice (a b c d : ℝ) (hb : 0 < b) (_hd : 0 < d)
    (A D : Mat)
    (heq : ∀ X Y Z T : ℝ,
      Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) A) =
        Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) D) ∧
      Div443.pfaffianBilinear (Div443.skewForm (Div443.quadricOmega X Y Z T) A)
        (Div443.skewForm (Div443.quadricOmega X Y Z T) D) = 0)
    (hβ_pos : 0 < Div443.betaVal A) (hδ_pos : 0 < Div443.deltaVal A)
    (hfb_fd : 0 < frakBC A D * frakDC A D)
    (hnn_slice : ∀ lam μ : ℝ, 0 ≤ (lam • (1 : Mat) + μ • Div443.spectralBlocks a b c d + A).det) :
    ∃ lam μ : ℝ, (lam • (1 : Mat) + μ • Div443.spectralBlocks a b c d + A).rank ≤ 2 := by
  -- WLOG frakBC A D > 0 (if < 0, replace D by -D, preserving all hypotheses and flipping frakBC!)
  suffices hmain : ∀ D' : Mat,
      (∀ X Y Z T : ℝ,
        Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) A) =
          Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) D') ∧
        Div443.pfaffianBilinear (Div443.skewForm (Div443.quadricOmega X Y Z T) A)
          (Div443.skewForm (Div443.quadricOmega X Y Z T) D') = 0) →
      0 < frakBC A D' → 0 < frakDC A D' →
      ∃ lam μ : ℝ, (lam • (1 : Mat) + μ • Div443.spectralBlocks a b c d + A).rank ≤ 2 by
    rcases lt_or_gt_of_ne (left_ne_zero_of_mul hfb_fd.ne') with hneg | hpos
    · have hfd_neg : frakDC A D < 0 := by nlinarith
      apply hmain (-D)
      · intro X Y Z T
        have hsk : Div443.skewForm (Div443.quadricOmega X Y Z T) (-D) =
            -Div443.skewForm (Div443.quadricOmega X Y Z T) D := by
          simp [Div443.skewForm, Matrix.transpose_neg]; abel
        rw [hsk]
        have hpf : Div443.pfaffian (-Div443.skewForm (Div443.quadricOmega X Y Z T) D) =
            Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) D) := by simp [Div443.pfaffian]
        have hbil : Div443.pfaffianBilinear (Div443.skewForm (Div443.quadricOmega X Y Z T) A)
            (-Div443.skewForm (Div443.quadricOmega X Y Z T) D) =
            -Div443.pfaffianBilinear (Div443.skewForm (Div443.quadricOmega X Y Z T) A)
              (Div443.skewForm (Div443.quadricOmega X Y Z T) D) := by simp [Div443.pfaffianBilinear]; ring
        rw [hpf, hbil, (heq X Y Z T).1, (heq X Y Z T).2, neg_zero]; exact ⟨rfl, rfl⟩
      · have hflip : frakBC A (-D) = -frakBC A D := by
          simp [frakBC, phi1C, phi2C, Div443.blkB, Div443.blkBp, Div443.planarLinear,
            Div443.planarAntilinear, Div443.cross12, Complex.normSq_apply]; ring
        linarith
      · have hflip : frakDC A (-D) = -frakDC A D := by
          simp [frakDC, phi1C, phi2C, Div443.blkD, Div443.blkDp, Div443.planarLinear,
            Div443.planarAntilinear, Div443.cross21, Complex.normSq_apply]; ring
        linarith
    · exact hmain D heq hpos (pos_of_mul_pos_right hfb_fd hpos.le)
  clear D heq hfb_fd
  intro D heq hfb_pos hfd_pos
  let ep1 := phi1C Div443.blkEp A D; let ep2 := phi2C Div443.blkEp A D
  let b1 := phi1C Div443.blkB A D;   let b2 := phi2C Div443.blkB A D
  let bp1 := phi1C Div443.blkBp A D; let bp2 := phi2C Div443.blkBp A D
  let d1 := phi1C Div443.blkD A D;   let d2 := phi2C Div443.blkD A D
  let dp1 := phi1C Div443.blkDp A D; let dp2 := phi2C Div443.blkDp A D
  let gp1 := phi1C Div443.blkGp A D; let gp2 := phi2C Div443.blkGp A D
  have hQ_sum (X Y Z T : ℝ) :
      Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) (A + D)) -
        Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) A) -
        Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) D) = 0 := by
    have hsk : Div443.skewForm (Div443.quadricOmega X Y Z T) (A + D) =
        Div443.skewForm (Div443.quadricOmega X Y Z T) A + Div443.skewForm (Div443.quadricOmega X Y Z T) D := by
      simp [Div443.skewForm, Matrix.mul_add, Matrix.transpose_add, Matrix.add_mul]; abel
    have h1 : Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) A +
        Div443.skewForm (Div443.quadricOmega X Y Z T) D) -
        Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) A) -
        Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) D) =
        2 * Div443.pfaffianBilinear (Div443.skewForm (Div443.quadricOmega X Y Z T) A)
          (Div443.skewForm (Div443.quadricOmega X Y Z T) D) := by
      simp [Div443.pfaffian, Div443.pfaffianBilinear]; ring
    rw [hsk, h1, (heq X Y Z T).2, mul_zero]
  have hβ_eq : Div443.betaVal A = Div443.betaVal D := by
    have h := (heq 1 0 0 0).1
    rw [Div443.pfaffian_quadricOmega_complex, Div443.pfaffian_quadricOmega_complex] at h
    simp [Complex.normSq_apply] at h; linarith
  have hβ_pol : Div443.betaVal (A + D) - Div443.betaVal A - Div443.betaVal D = 0 := by
    have h := hQ_sum 1 0 0 0
    rw [Div443.pfaffian_quadricOmega_complex, Div443.pfaffian_quadricOmega_complex,
      Div443.pfaffian_quadricOmega_complex] at h
    simp [Complex.normSq_apply] at h; linarith
  have hδ_eq : Div443.deltaVal A = Div443.deltaVal D := by
    have h := (heq 0 0 1 0).1
    rw [Div443.pfaffian_quadricOmega_complex, Div443.pfaffian_quadricOmega_complex] at h
    simp [Complex.normSq_apply] at h; linarith
  have hδ_pol : Div443.deltaVal (A + D) - Div443.deltaVal A - Div443.deltaVal D = 0 := by
    have h := hQ_sum 0 0 1 0
    rw [Div443.pfaffian_quadricOmega_complex, Div443.pfaffian_quadricOmega_complex,
      Div443.pfaffian_quadricOmega_complex] at h
    simp [Complex.normSq_apply] at h; linarith
  have hpq_diff (X Y Z T : ℝ) :
      ((Div443.pVal A - Div443.pVal D) * ((X : ℂ) - (Y : ℂ) * Complex.I) * star ((Z : ℂ) - (T : ℂ) * Complex.I)).re +
      ((Div443.qVal A - Div443.qVal D) * ((X : ℂ) - (Y : ℂ) * Complex.I) * ((Z : ℂ) - (T : ℂ) * Complex.I)).re = 0 := by
    have h := (heq X Y Z T).1
    rw [Div443.pfaffian_quadricOmega_complex, Div443.pfaffian_quadricOmega_complex, hβ_eq, hδ_eq] at h
    simp only [sub_mul, Complex.sub_re] at h ⊢; linarith
  have hp_eq : Div443.pVal A = Div443.pVal D := by
    have h1 := hpq_diff 1 0 1 0; have h2 := hpq_diff 0 (-1) 0 (-1)
    have h3 := hpq_diff 0 (-1) 1 0; have h4 := hpq_diff 1 0 0 (-1)
    simp at h1 h2 h3 h4; apply Complex.ext <;> linarith
  have hq_eq : Div443.qVal A = Div443.qVal D := by
    have h1 := hpq_diff 1 0 1 0; have h2 := hpq_diff 0 (-1) 0 (-1)
    have h3 := hpq_diff 0 (-1) 1 0; have h4 := hpq_diff 1 0 0 (-1)
    simp at h1 h2 h3 h4; apply Complex.ext <;> linarith
  have hpq_pol (X Y Z T : ℝ) :
      ((Div443.pVal (A + D) - Div443.pVal A - Div443.pVal D) * ((X : ℂ) - (Y : ℂ) * Complex.I) * star ((Z : ℂ) - (T : ℂ) * Complex.I)).re +
      ((Div443.qVal (A + D) - Div443.qVal A - Div443.qVal D) * ((X : ℂ) - (Y : ℂ) * Complex.I) * ((Z : ℂ) - (T : ℂ) * Complex.I)).re = 0 := by
    have h := hQ_sum X Y Z T
    rw [Div443.pfaffian_quadricOmega_complex, Div443.pfaffian_quadricOmega_complex,
      Div443.pfaffian_quadricOmega_complex] at h
    have hβ0 : -(Div443.betaVal (A + D) - Div443.betaVal A - Div443.betaVal D) *
        Complex.normSq ((X : ℂ) - (Y : ℂ) * Complex.I) = 0 := by rw [hβ_pol]; ring
    have hδ0 : -(Div443.deltaVal (A + D) - Div443.deltaVal A - Div443.deltaVal D) *
        Complex.normSq ((Z : ℂ) - (T : ℂ) * Complex.I) = 0 := by rw [hδ_pol]; ring
    simp only [sub_mul, Complex.sub_re] at h ⊢; linarith
  have hp_pol : Div443.pVal (A + D) - Div443.pVal A - Div443.pVal D = 0 := by
    have h1 := hpq_pol 1 0 1 0; have h2 := hpq_pol 0 (-1) 0 (-1)
    have h3 := hpq_pol 0 (-1) 1 0; have h4 := hpq_pol 1 0 0 (-1)
    simp at h1 h2 h3 h4; apply Complex.ext <;> simp <;> linarith
  have hq_pol : Div443.qVal (A + D) - Div443.qVal A - Div443.qVal D = 0 := by
    have h1 := hpq_pol 1 0 1 0; have h2 := hpq_pol 0 (-1) 0 (-1)
    have h3 := hpq_pol 0 (-1) 1 0; have h4 := hpq_pol 1 0 0 (-1)
    simp at h1 h2 h3 h4; apply Complex.ext <;> simp <;> linarith
  have hm12 : bp1 * star bp2 = b1 * star b2 := by
    have h1 : (Div443.betaVal A - Div443.betaVal D : ℂ) / 2 -
        Complex.I * ((Div443.betaVal (A + D) - Div443.betaVal A - Div443.betaVal D : ℂ) / 2) = 0 := by
      have hp : (Div443.betaVal (A + D) : ℂ) - (Div443.betaVal A : ℂ) - (Div443.betaVal D : ℂ) = 0 := by exact_mod_cast hβ_pol
      rw [hp, hβ_eq]; simp
    have hid : (Div443.betaVal A - Div443.betaVal D : ℂ) / 2 -
        Complex.I * ((Div443.betaVal (A + D) - Div443.betaVal A - Div443.betaVal D : ℂ) / 2) =
        2 * (bp1 * star bp2 - b1 * star b2) := by
      apply Complex.ext <;>
        simp [bp1, bp2, b1, b2, phi1C, phi2C, Div443.betaVal, Div443.blkB, Div443.blkBp,
          Div443.planarLinear, Div443.planarAntilinear, Div443.cross12, Matrix.det_fin_two] <;> ring
    rw [hid] at h1; exact sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left two_ne_zero)
  have hm34 : dp1 * star dp2 = d1 * star d2 := by
    have h1 : (Div443.deltaVal A - Div443.deltaVal D : ℂ) / 2 -
        Complex.I * ((Div443.deltaVal (A + D) - Div443.deltaVal A - Div443.deltaVal D : ℂ) / 2) = 0 := by
      have hp : (Div443.deltaVal (A + D) : ℂ) - (Div443.deltaVal A : ℂ) - (Div443.deltaVal D : ℂ) = 0 := by exact_mod_cast hδ_pol
      rw [hp, hδ_eq]; simp
    have hid : (Div443.deltaVal A - Div443.deltaVal D : ℂ) / 2 -
        Complex.I * ((Div443.deltaVal (A + D) - Div443.deltaVal A - Div443.deltaVal D : ℂ) / 2) =
        2 * (dp1 * star dp2 - d1 * star d2) := by
      apply Complex.ext <;>
        simp [dp1, dp2, d1, d2, phi1C, phi2C, Div443.deltaVal, Div443.blkD, Div443.blkDp,
          Div443.planarLinear, Div443.planarAntilinear, Div443.cross21, Matrix.det_fin_two] <;> ring
    rw [hid] at h1; exact sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left two_ne_zero)
  have hm14 : ep1 * star gp2 = b1 * star d2 := by
    have h1 : (Div443.pVal A - Div443.pVal D) / 2 -
        Complex.I * ((Div443.pVal (A + D) - Div443.pVal A - Div443.pVal D) / 2) = 0 := by
      rw [hp_pol, hp_eq]; simp
    have hid : (Div443.pVal A - Div443.pVal D) / 2 -
        Complex.I * ((Div443.pVal (A + D) - Div443.pVal A - Div443.pVal D) / 2) =
        2 * (ep1 * star gp2 - b1 * star d2) := by
      apply Complex.ext <;>
        simp [ep1, gp2, b1, d2, phi1C, phi2C, Div443.pVal, Div443.blkEp, Div443.blkGp,
          Div443.blkB, Div443.blkD, Div443.planarLinear, Div443.planarAntilinear,
          Div443.diagonal11, Div443.diagonal22, Div443.cross12, Div443.cross21] <;> ring
    rw [hid] at h1; exact sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left two_ne_zero)
  have hm23c : ep2 * star gp1 = b2 * star d1 := by
    have h1 : (Div443.pVal A - Div443.pVal D) / 2 +
        Complex.I * ((Div443.pVal (A + D) - Div443.pVal A - Div443.pVal D) / 2) = 0 := by
      rw [hp_pol, hp_eq]; simp
    have hid : (Div443.pVal A - Div443.pVal D) / 2 +
        Complex.I * ((Div443.pVal (A + D) - Div443.pVal A - Div443.pVal D) / 2) =
        2 * (ep2 * star gp1 - b2 * star d1) := by
      apply Complex.ext <;>
        simp [ep2, gp1, b2, d1, phi1C, phi2C, Div443.pVal, Div443.blkEp, Div443.blkGp,
          Div443.blkB, Div443.blkD, Div443.planarLinear, Div443.planarAntilinear,
          Div443.diagonal11, Div443.diagonal22, Div443.cross12, Div443.cross21] <;> ring
    rw [hid] at h1; exact sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left two_ne_zero)
  have hm13 : bp1 * dp1 = ep1 * gp1 := by
    have h1 : (Div443.qVal A - Div443.qVal D) / 2 -
        Complex.I * ((Div443.qVal (A + D) - Div443.qVal A - Div443.qVal D) / 2) = 0 := by
      rw [hq_pol, hq_eq]; simp
    have hid : (Div443.qVal A - Div443.qVal D) / 2 -
        Complex.I * ((Div443.qVal (A + D) - Div443.qVal A - Div443.qVal D) / 2) =
        2 * (bp1 * dp1 - ep1 * gp1) := by
      apply Complex.ext <;>
        simp [bp1, dp1, ep1, gp1, phi1C, Div443.qVal, Div443.blkEp, Div443.blkGp,
          Div443.blkBp, Div443.blkDp, Div443.planarAntilinear, Div443.diagonal11,
          Div443.diagonal22, Div443.cross12, Div443.cross21] <;> ring
    rw [hid] at h1; exact sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left two_ne_zero)
  let β₀ := Complex.normSq bp1 + Complex.normSq bp2 - Complex.normSq b1 - Complex.normSq b2
  let δ₀ := Complex.normSq dp1 + Complex.normSq dp2 - Complex.normSq d1 - Complex.normSq d2
  have hβ₀_eq : β₀ = (Div443.betaVal A + Div443.betaVal D) / 2 := by
    simp [β₀, bp1, bp2, b1, b2, phi1C, phi2C, Div443.betaVal, Div443.blkB, Div443.blkBp,
      Div443.planarLinear, Div443.planarAntilinear, Div443.cross12, Complex.normSq_apply,
      Matrix.det_fin_two]; ring
  have hδ₀_eq : δ₀ = (Div443.deltaVal A + Div443.deltaVal D) / 2 := by
    simp [δ₀, dp1, dp2, d1, d2, phi1C, phi2C, Div443.deltaVal, Div443.blkD, Div443.blkDp,
      Div443.planarLinear, Div443.planarAntilinear, Div443.cross21, Complex.normSq_apply,
      Matrix.det_fin_two]; ring
  have hβ₀_pos : 0 < β₀ := by rw [hβ₀_eq, ← hβ_eq]; linarith
  have hδ₀_pos : 0 < δ₀ := by rw [hδ₀_eq, ← hδ_eq]; linarith
  have hbp1_ne : bp1 ≠ 0 := by
    intro h0; have hsum : β₀ + frakBC A D = 2 * (Complex.normSq bp1 - Complex.normSq b2) := by
      dsimp [β₀, frakBC, bp1, bp2, b1, b2]; ring
    rw [h0, map_zero] at hsum; linarith [Complex.normSq_nonneg b2]
  have hdp1_ne : dp1 ≠ 0 := by
    intro h0; have hsum : δ₀ + frakDC A D = 2 * (Complex.normSq dp1 - Complex.normSq d2) := by
      dsimp [δ₀, frakDC, dp1, dp2, d1, d2]; ring
    rw [h0, map_zero] at hsum; linarith [Complex.normSq_nonneg d2]
  have hep1_ne : ep1 ≠ 0 := fun h0 => by rw [h0, zero_mul] at hm13; exact mul_ne_zero hbp1_ne hdp1_ne hm13
  let y0 : ℂ := 1; let y1 : ℂ := star b2 / bp1; let y2 : ℂ := dp1 / ep1; let y3 : ℂ := star d2 / ep1
  let ξ0 : ℂ := d1 * ep1 / dp1; let ξ1 : ℂ := ep1; let ξ2 : ℂ := b1; let ξ3 : ℂ := bp1
  have h_gp1 : gp1 = y2 * ξ3 := by
    dsimp only [y2, ξ3]; rw [div_mul_eq_mul_div, eq_div_iff hep1_ne]; linear_combination -hm13
  have h_sbp2 : star bp2 = y1 * ξ2 := by
    dsimp only [y1, ξ2]; rw [div_mul_eq_mul_div, eq_div_iff hbp1_ne]; linear_combination hm12
  have h_sdp2 : star dp2 = y3 * ξ0 := by
    dsimp only [y3, ξ0]; rw [div_mul_div_comm, eq_div_iff (mul_ne_zero hep1_ne hdp1_ne)]
    linear_combination ep1 * hm34
  have h_sgp2 : star gp2 = y3 * ξ2 := by
    dsimp only [y3, ξ2]; rw [div_mul_eq_mul_div, eq_div_iff hep1_ne]; linear_combination hm14
  have h_sep2 : star ep2 = y1 * ξ0 := by
    have hst : star ep2 * gp1 = star b2 * d1 := by
      have := congrArg star hm23c; simpa [star_mul, mul_comm] using this
    dsimp [y1, ξ0]; rw [div_mul_div_comm, eq_div_iff (mul_ne_zero hbp1_ne hdp1_ne)]
    calc star ep2 * (bp1 * dp1) = star ep2 * (ep1 * gp1) := by rw [hm13]
      _ = (star ep2 * gp1) * ep1 := by ring
      _ = star b2 * (d1 * ep1) := by rw [hst]; ring
  have h_ep1 : ep1 = y0 * ξ1 := by simp [y0, ξ1]
  have h_b1 : b1 = y0 * ξ2 := by simp [y0, ξ2]
  have h_bp1 : bp1 = y0 * ξ3 := by simp [y0, ξ3]
  have h_sb2 : star b2 = y1 * ξ3 := by dsimp [y1, ξ3]; field_simp [hbp1_ne]
  have h_d1 : d1 = y2 * ξ0 := by dsimp [y2, ξ0]; field_simp [hep1_ne, hdp1_ne]
  have h_dp1 : dp1 = y2 * ξ1 := by dsimp [y2, ξ1]; field_simp [hep1_ne]
  have h_sd2 : star d2 = y3 * ξ1 := by dsimp [y3, ξ1]; field_simp [hep1_ne]
  let Y₁ : ℝ := Complex.normSq y0 - Complex.normSq y1
  let Y₂ : ℝ := Complex.normSq y2 - Complex.normSq y3
  let Ξ₁ : ℝ := Complex.normSq ξ0 - Complex.normSq ξ1
  let Ξ₂ : ℝ := Complex.normSq ξ2 - Complex.normSq ξ3
  have hS46_b : frakBC A D = Y₁ * (Complex.normSq ξ2 + Complex.normSq ξ3) := by
    have hns1 : Complex.normSq bp2 = Complex.normSq (star bp2) := by simp
    have hns2 : Complex.normSq b2 = Complex.normSq (star b2) := by simp
    dsimp [frakBC, Y₁]
    change Complex.normSq b1 + Complex.normSq bp1 - Complex.normSq b2 - Complex.normSq bp2 = _
    rw [hns1, hns2, h_b1, h_bp1, h_sb2, h_sbp2]; simp only [map_mul]; ring
  have hS46_d : frakDC A D = Y₂ * (Complex.normSq ξ0 + Complex.normSq ξ1) := by
    have hns1 : Complex.normSq dp2 = Complex.normSq (star dp2) := by simp
    have hns2 : Complex.normSq d2 = Complex.normSq (star d2) := by simp
    dsimp [frakDC, Y₂]
    change Complex.normSq d1 + Complex.normSq dp1 - Complex.normSq d2 - Complex.normSq dp2 = _
    rw [hns1, hns2, h_d1, h_dp1, h_sd2, h_sdp2]; simp only [map_mul]; ring
  have hS46_δ : δ₀ = -Y₂ * Ξ₁ := by
    have hns1 : Complex.normSq dp2 = Complex.normSq (star dp2) := by simp
    have hns2 : Complex.normSq d2 = Complex.normSq (star d2) := by simp
    dsimp [δ₀, Y₂, Ξ₁]; rw [hns1, hns2, h_d1, h_dp1, h_sd2, h_sdp2]; simp only [map_mul]; ring
  have hY₁_pos : 0 < Y₁ := by
    have hpos : 0 < Complex.normSq ξ2 + Complex.normSq ξ3 := by
      have : 0 < Complex.normSq ξ3 := Complex.normSq_pos.mpr hbp1_ne; linarith [Complex.normSq_nonneg ξ2]
    nlinarith
  have hY₂_pos : 0 < Y₂ := by
    have hpos : 0 < Complex.normSq ξ0 + Complex.normSq ξ1 := by
      have : 0 < Complex.normSq ξ1 := Complex.normSq_pos.mpr hep1_ne; linarith [Complex.normSq_nonneg ξ0]
    nlinarith
  have hΞ₁_neg : Ξ₁ < 0 := by nlinarith
  have hYΞ_neg : Y₁ * Ξ₁ < 0 := mul_neg_of_pos_of_neg hY₁_pos hΞ₁_neg
  let w₁ : ℂ := Div443.blkE A - y0 * ξ0 - star y1 * star ξ1
  let μ : ℝ := -w₁.im / b
  let lam : ℝ := -w₁.re - μ * a
  have hH₁ : (lam : ℂ) + (μ : ℂ) * ((a : ℂ) + (b : ℂ) * Complex.I) + w₁ = 0 := by
    apply Complex.ext
    · simp [lam, μ]
    · simp [lam, μ, div_mul_cancel₀ _ hb.ne']
  let X : Mat := lam • (1 : Mat) + μ • Div443.spectralBlocks a b c d + A
  let H₂ : ℂ := (lam : ℂ) + (μ : ℂ) * ((c : ℂ) + (d : ℂ) * Complex.I) + Div443.blkG A - y2 * ξ2 - star y3 * star ξ3
  let Y_vec : Fin 4 → ℂ := ![y0, y1, y2, y3]
  let Xi_vec : Fin 4 → ℂ := ![ξ0, ξ1, ξ2, ξ3]
  let Yt_vec : Fin 4 → ℂ := ![star y1, star y0, star y3, star y2]
  let Xit_vec : Fin 4 → ℂ := ![star ξ1, star ξ0, star ξ3, star ξ2]
  let Xm : Matrix (Fin 4) (Fin 4) ℂ :=
    Matrix.diagonal ![0, 0, H₂, star H₂] + vecMulVec Y_vec Xi_vec + vecMulVec Yt_vec Xit_vec
  have hX_conj : PcMat * X.map Complex.ofRealHom * PcInvMat = Xm := by
    have hE_A : Div443.blkE A = y0 * ξ0 + star y1 * star ξ1 + w₁ := by dsimp [w₁]; ring
    have hG_A : Div443.blkG A = y2 * ξ2 + star y3 * star ξ3 +
        (H₂ - (lam : ℂ) - (μ : ℂ) * ((c : ℂ) + (d : ℂ) * Complex.I)) := by dsimp [H₂]; ring
    have h_epA : Div443.blkEp A = y0 * ξ1 + star y1 * star ξ0 := by
      have h1 : Div443.blkEp A = ep1 + ep2 := by simp [ep1, ep2, phi1C, phi2C]; ring
      have h2 : ep2 = star (y1 * ξ0) := by simpa using congrArg star h_sep2
      rw [h1, h_ep1, h2, star_mul, mul_comm (star ξ0)]
    have h_bA : Div443.blkB A = y0 * ξ2 + star y1 * star ξ3 := by
      have h1 : Div443.blkB A = b1 + b2 := by simp [b1, b2, phi1C, phi2C]; ring
      have h2 : b2 = star (y1 * ξ3) := by simpa using congrArg star h_sb2
      rw [h1, h_b1, h2, star_mul, mul_comm (star ξ3)]
    have h_bpA : Div443.blkBp A = y0 * ξ3 + star y1 * star ξ2 := by
      have h1 : Div443.blkBp A = bp1 + bp2 := by simp [bp1, bp2, phi1C, phi2C]; ring
      have h2 : bp2 = star (y1 * ξ2) := by simpa using congrArg star h_sbp2
      rw [h1, h_bp1, h2, star_mul, mul_comm (star ξ2)]
    have h_dA : Div443.blkD A = y2 * ξ0 + star y3 * star ξ1 := by
      have h1 : Div443.blkD A = d1 + d2 := by simp [d1, d2, phi1C, phi2C]; ring
      have h2 : d2 = star (y3 * ξ1) := by simpa using congrArg star h_sd2
      rw [h1, h_d1, h2, star_mul, mul_comm (star ξ1)]
    have h_dpA : Div443.blkDp A = y2 * ξ1 + star y3 * star ξ0 := by
      have h1 : Div443.blkDp A = dp1 + dp2 := by simp [dp1, dp2, phi1C, phi2C]; ring
      have h2 : dp2 = star (y3 * ξ0) := by simpa using congrArg star h_sdp2
      rw [h1, h_dp1, h2, star_mul, mul_comm (star ξ0)]
    have h_gpA : Div443.blkGp A = y2 * ξ3 + star y3 * star ξ2 := by
      have h1 : Div443.blkGp A = gp1 + gp2 := by simp [gp1, gp2, phi1C, phi2C]; ring
      have h2 : gp2 = star (y3 * ξ2) := by simpa using congrArg star h_sgp2
      rw [h1, h_gp1, h2, star_mul, mul_comm (star ξ2)]
    have hH₁_star : (lam : ℂ) + (μ : ℂ) * ((a : ℂ) - (b : ℂ) * Complex.I) + (starRingEnd ℂ) w₁ = 0 := by
      apply Complex.ext
      · have h := congrArg Complex.re hH₁; simp at h ⊢; linarith
      · have h := congrArg Complex.im hH₁; simp at h ⊢; linarith
    have hA_conj (i j : Fin 4) : (PcMat * A.map Complex.ofRealHom * PcInvMat) i j =
        (!![Div443.blkE A, Div443.blkEp A, Div443.blkB A, Div443.blkBp A;
            star (Div443.blkEp A), star (Div443.blkE A), star (Div443.blkBp A), star (Div443.blkB A);
            Div443.blkD A, Div443.blkDp A, Div443.blkG A, Div443.blkGp A;
            star (Div443.blkDp A), star (Div443.blkD A), star (Div443.blkGp A), star (Div443.blkG A)] :
          Matrix (Fin 4) (Fin 4) ℂ) i j := by
      fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
        simp [PcMat, PcInvMat, Div443.blkE, Div443.blkEp, Div443.blkB, Div443.blkBp,
          Div443.blkD, Div443.blkDp, Div443.blkG, Div443.blkGp, Div443.planarLinear,
          Div443.planarAntilinear, Div443.diagonal11, Div443.diagonal22, Div443.cross12,
          Div443.cross21, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
          Complex.ofRealHom_eq_coe] <;> ring
    have hM_conj : PcMat * (lam • (1 : Mat) + μ • Div443.spectralBlocks a b c d).map Complex.ofRealHom * PcInvMat =
        Matrix.diagonal ![(lam : ℂ) + (μ : ℂ) * ((a : ℂ) + (b : ℂ) * Complex.I),
                          (lam : ℂ) + (μ : ℂ) * ((a : ℂ) - (b : ℂ) * Complex.I),
                          (lam : ℂ) + (μ : ℂ) * ((c : ℂ) + (d : ℂ) * Complex.I),
                          (lam : ℂ) + (μ : ℂ) * ((c : ℂ) - (d : ℂ) * Complex.I)] := by
      ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
        simp [PcMat, PcInvMat, Div443.spectralBlocks, Matrix.mul_apply, Matrix.vecMul, dotProduct,
          Fin.sum_univ_four, Complex.ofRealHom_eq_coe] <;> ring
    have hX_split : PcMat * X.map Complex.ofRealHom * PcInvMat =
        PcMat * (lam • (1 : Mat) + μ • Div443.spectralBlocks a b c d).map Complex.ofRealHom * PcInvMat +
        PcMat * A.map Complex.ofRealHom * PcInvMat := by
      have hmap : X.map Complex.ofRealHom =
          (lam • (1 : Mat) + μ • Div443.spectralBlocks a b c d).map Complex.ofRealHom +
            A.map Complex.ofRealHom := by ext i j; simp [X]
      rw [hmap, Matrix.mul_add, Matrix.add_mul]
    rw [hX_split, hM_conj]; ext i j; simp only [Matrix.add_apply, hA_conj i j]
    fin_cases i <;> fin_cases j <;>
      simp [Xm, Y_vec, Xi_vec, Yt_vec, Xit_vec,
        hE_A, hG_A, h_epA, h_bA, h_bpA, h_dA, h_dpA, h_gpA, star_add, star_mul] <;>
      first | linear_combination hH₁ | linear_combination hH₁_star | ring
  have hXm_det : Xm.det = ((Complex.normSq H₂ * (Y₁ * Ξ₁) : ℝ) : ℂ) := by
    have hdet_eq : Xm.det = (H₂ * star H₂) * (y0 * star y0 - y1 * star y1) *
        (ξ0 * star ξ0 - ξ1 * star ξ1) := by
      rw [Matrix.det_succ_row_zero]
      simp [Xm, Y_vec, Xi_vec, Yt_vec, Xit_vec,
        Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]; ring
    rw [hdet_eq]
    have hns (z : ℂ) : z * star z = (Complex.normSq z : ℂ) := Complex.mul_conj z
    rw [hns H₂, hns y0, hns y1, hns ξ0, hns ξ1]; dsimp [Y₁, Ξ₁]; push_cast; ring
  have hX_det_real : X.det = Complex.normSq H₂ * (Y₁ * Ξ₁) := by
    apply Complex.ofReal_injective
    have h1 := congrArg Matrix.det hX_conj
    have hmap : (X.map Complex.ofRealHom).det = (X.det : ℂ) := by
      change (RingHom.mapMatrix Complex.ofRealHom X).det = Complex.ofRealHom X.det; rw [← RingHom.map_det]
    rw [Matrix.det_mul, Matrix.det_mul, hmap] at h1
    have hPc_det : PcMat.det * PcInvMat.det = 1 := by rw [← Matrix.det_mul, PcMat_mul_inv, Matrix.det_one]
    have h2 : PcMat.det * (X.det : ℂ) * PcInvMat.det = (PcMat.det * PcInvMat.det) * (X.det : ℂ) := by ring
    rw [h2, hPc_det, one_mul] at h1; exact h1.trans hXm_det
  have hH₂_zero : H₂ = 0 := by
    have hnnX := hnn_slice lam μ
    rw [show lam • (1 : Mat) + μ • Div443.spectralBlocks a b c d + A = X from rfl, hX_det_real] at hnnX
    have hns0 : Complex.normSq H₂ = 0 := by nlinarith [Complex.normSq_nonneg H₂]
    exact Complex.normSq_eq_zero.mp hns0
  -- When H₂ = 0, Xm = vecMulVec Y Xi + vecMulVec Yt Xit has rank ≤ 2, hence X.rank ≤ 2!
  refine ⟨lam, μ, ?_⟩
  change X.rank ≤ 2
  have hXm_eq : Xm = vecMulVec Y_vec Xi_vec + vecMulVec Yt_vec Xit_vec := by
    simp [Xm, hH₂_zero]
  have hXm_rk : Xm.rank ≤ 2 := by
    rw [hXm_eq]
    have hle : LinearMap.range (vecMulVec Y_vec Xi_vec + vecMulVec Yt_vec Xit_vec).mulVecLin ≤
        LinearMap.range (vecMulVec Y_vec Xi_vec).mulVecLin ⊔
        LinearMap.range (vecMulVec Yt_vec Xit_vec).mulVecLin := by
      rintro y ⟨w, rfl⟩
      rw [Matrix.mulVecLin_apply, Matrix.add_mulVec]
      exact Submodule.add_mem_sup ⟨w, rfl⟩ ⟨w, rfl⟩
    have h1 := (Submodule.finrank_mono hle).trans (Submodule.finrank_add_le_finrank_add_finrank _ _)
    exact h1.trans (Nat.add_le_add (Matrix.rank_vecMulVec_le _ _) (Matrix.rank_vecMulVec_le _ _))
  -- X.map ofReal = PcInvMat * Xm * PcMat has rank ≤ 2, so every 3×3 minor of X vanishes, so X.rank ≤ 2!
  have hX_map : X.map Complex.ofRealHom = PcInvMat * Xm * PcMat := by
    calc X.map Complex.ofRealHom
        = 1 * X.map Complex.ofRealHom * 1 := by simp
      _ = (PcInvMat * PcMat) * X.map Complex.ofRealHom * (PcInvMat * PcMat) := by rw [PcInvMat_mul]
      _ = PcInvMat * (PcMat * X.map Complex.ofRealHom * PcInvMat) * PcMat := by simp only [Matrix.mul_assoc]
      _ = PcInvMat * Xm * PcMat := by rw [hX_conj]
  have hX_map_rk : (X.map Complex.ofRealHom).rank ≤ 2 := by
    rw [hX_map]; exact (Matrix.rank_mul_le_left _ _).trans ((Matrix.rank_mul_le_right _ _).trans hXm_rk)
  -- Since (X.map ofReal).rank ≤ 2, every 3×3 minor of X is 0, hence X.adjugate = 0, hence X.rank ≤ 2!
  have hminor (r c : Fin 3 → Fin 4) : (X.submatrix r c).det = 0 := by
    apply Complex.ofReal_injective
    have hm : ((X.submatrix r c).map Complex.ofRealHom).det = ((X.submatrix r c).det : ℂ) := by
      change (RingHom.mapMatrix Complex.ofRealHom _).det = Complex.ofRealHom _; rw [← RingHom.map_det]
    rw [← hm]; change ((X.submatrix r c).map Complex.ofRealHom).det = 0
    by_contra hne
    have h3 : ((X.map Complex.ofRealHom).submatrix r c).rank = 3 := by
      simpa [Matrix.submatrix_map] using Matrix.rank_of_det_ne_zero (show ((X.map Complex.ofRealHom).submatrix r c).det ≠ 0 by
        simpa [Matrix.submatrix_map] using hne)
    have hle := Matrix.rank_submatrix_le (X.map Complex.ofRealHom) r c
    omega
  have hadj0 : X.adjugate = 0 := by
    ext i j; rw [Matrix.adjugate_fin_succ_eq_det_submatrix, hminor, mul_zero]; rfl
  exact rank_le_two_of_adjugate_eq_zero X hadj0

/-- **Case (P) Lemma (Subcases P1 & P2):**
Given `M' = spectralBlocks a b c d` (`b, d > 0`) and `P₀ = hyperbolicKappaBlocks p₁ q₁ p₂ q₂ + vecMulVec u v`
linearly independent from `{1, M'}` such that `∀ r w z, 0 ≤ det(r • 1 + w • M' + z • P₀)` and no
nonzero matrix in `span(1, M', P₀)` has rank `≤ 1`, there exists a nonzero matrix `S ∈ span(1, M', P₀)`
with `S.rank = 2` whose kernel equals `span(e₀, e₁)` or `span(e₂, e₃)` (hence is `M'`-invariant)! -/
private theorem caseP_exists_rankTwo_invariant_kernel (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (p₁ q₁ p₂ q₂ : ℝ) (u v : Vec)
    (hli : ∀ r w z : ℝ, r • (1 : Mat) + w • Div443.spectralBlocks a b c d +
      z • (hyperbolicKappaBlocks p₁ q₁ p₂ q₂ + vecMulVec u v) = 0 → r = 0 ∧ w = 0 ∧ z = 0)
    (hnn : ∀ r w z : ℝ, 0 ≤ (r • (1 : Mat) + w • Div443.spectralBlocks a b c d +
      z • (hyperbolicKappaBlocks p₁ q₁ p₂ q₂ + vecMulVec u v)).det)
    (hno1 : ∀ r w z : ℝ, (r ≠ 0 ∨ w ≠ 0 ∨ z ≠ 0) →
      ¬ (r • (1 : Mat) + w • Div443.spectralBlocks a b c d +
        z • (hyperbolicKappaBlocks p₁ q₁ p₂ q₂ + vecMulVec u v)).rank ≤ 1) :
    ∃ (r w z : ℝ), (r ≠ 0 ∨ w ≠ 0 ∨ z ≠ 0) ∧
      let S := r • (1 : Mat) + w • Div443.spectralBlocks a b c d +
        z • (hyperbolicKappaBlocks p₁ q₁ p₂ q₂ + vecMulVec u v)
      S.rank = 2 ∧
      (∀ x ∈ LinearMap.ker S.mulVecLin, Div443.spectralBlocks a b c d *ᵥ x ∈ LinearMap.ker S.mulVecLin) := by
  let M' := Div443.spectralBlocks a b c d
  let P₀ := hyperbolicKappaBlocks p₁ q₁ p₂ q₂ + vecMulVec u v
  have hlin_comb (r w : ℝ) :
      r • (1 : Mat) + w • M' + (1 : ℝ) • P₀ =
        hyperbolicKappaBlocks (r + w * a + p₁) (w * b + q₁) (r + w * c + p₂) (w * d + q₂) +
          vecMulVec u v := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [M', P₀, Div443.spectralBlocks, hyperbolicKappaBlocks, vecMulVec_apply] <;> ring
  -- Helper: killing columns 0, 1 gives rank = 2 and M'-invariant kernel = span(e₀, e₁)
  have hkill01 (r w : ℝ) (h0 : r + w * a + p₁ = 0) (h1 : w * b + q₁ = 0)
      (hv0 : v 0 = 0) (hv1 : v 1 = 0) :
      let S := r • (1 : Mat) + w • M' + (1 : ℝ) • P₀
      S.rank = 2 ∧ ∀ x ∈ LinearMap.ker S.mulVecLin, M' *ᵥ x ∈ LinearMap.ker S.mulVecLin := by
    let S := r • (1 : Mat) + w • M' + (1 : ℝ) • P₀
    change S.rank = 2 ∧ ∀ x ∈ LinearMap.ker S.mulVecLin, M' *ᵥ x ∈ LinearMap.ker S.mulVecLin
    have hS_eq : S = hyperbolicKappaBlocks 0 0 (r + w * c + p₂) (w * d + q₂) + vecMulVec u v := by
      rw [show S = r • (1 : Mat) + w • M' + (1 : ℝ) • P₀ from rfl, hlin_comb, h0, h1]
    have hcol0 : S *ᵥ ![1, 0, 0, 0] = 0 := by
      rw [hS_eq]; ext i; fin_cases i <;>
        simp [hyperbolicKappaBlocks, vecMulVec_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, hv0]
    have hcol1 : S *ᵥ ![0, 1, 0, 0] = 0 := by
      rw [hS_eq]; ext i; fin_cases i <;>
        simp [hyperbolicKappaBlocks, vecMulVec_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, hv1]
    let Pi1 := Submodule.span ℝ (Set.range (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Vec))
    have hPi1_le : Pi1 ≤ LinearMap.ker S.mulVecLin := Submodule.span_le.mpr <| by
      rintro _ ⟨k, rfl⟩; fin_cases k <;> assumption
    have hPi1_li : LinearIndependent ℝ (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Vec) := by
      rw [Fintype.linearIndependent_iff]; intro f hf i
      fin_cases i
      · simpa [Fin.sum_univ_two] using congrFun hf 0
      · simpa [Fin.sum_univ_two] using congrFun hf 1
    have hPi1_dim : Module.finrank ℝ Pi1 = 2 := by rw [finrank_span_eq_card hPi1_li, Fintype.card_fin]
    have hker_ge : 2 ≤ Module.finrank ℝ (LinearMap.ker S.mulVecLin) := hPi1_dim ▸ Submodule.finrank_mono hPi1_le
    have hrn := S.mulVecLin.finrank_range_add_finrank_ker
    have hrn' : S.rank + Module.finrank ℝ (LinearMap.ker S.mulVecLin) = 4 := by
      simpa only [Matrix.rank, Module.finrank_pi, Fintype.card_fin] using hrn
    have hnot1 : ¬ S.rank ≤ 1 := hno1 r w 1 (Or.inr (Or.inr one_ne_zero))
    have hrk2 : S.rank = 2 := by omega
    have hker_dim : Module.finrank ℝ (LinearMap.ker S.mulVecLin) = 2 := by omega
    have hker_eq : Pi1 = LinearMap.ker S.mulVecLin :=
      Submodule.eq_of_le_of_finrank_le hPi1_le (by rw [hPi1_dim, hker_dim])
    refine ⟨hrk2, fun x hx => ?_⟩
    rw [← hker_eq] at hx ⊢
    obtain ⟨f, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hx
    have hMx : M' *ᵥ (∑ k : Fin 2, f k • (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Vec) k) =
        (a * f 0 - b * f 1) • ![1, 0, 0, 0] + (b * f 0 + a * f 1) • ![0, 1, 0, 0] := by
      ext i; fin_cases i <;> simp [M', Div443.spectralBlocks, Matrix.mulVec, dotProduct,
        Fin.sum_univ_two, Fin.sum_univ_four]; ring
    rw [hMx]; exact Submodule.add_mem _
      (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
      (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
  -- Helper: killing columns 2, 3 gives rank = 2 and M'-invariant kernel = span(e₂, e₃)
  have hkill23 (r w : ℝ) (h2 : r + w * c + p₂ = 0) (h3 : w * d + q₂ = 0)
      (hv2 : v 2 = 0) (hv3 : v 3 = 0) :
      let S := r • (1 : Mat) + w • M' + (1 : ℝ) • P₀
      S.rank = 2 ∧ ∀ x ∈ LinearMap.ker S.mulVecLin, M' *ᵥ x ∈ LinearMap.ker S.mulVecLin := by
    let S := r • (1 : Mat) + w • M' + (1 : ℝ) • P₀
    change S.rank = 2 ∧ ∀ x ∈ LinearMap.ker S.mulVecLin, M' *ᵥ x ∈ LinearMap.ker S.mulVecLin
    have hS_eq : S = hyperbolicKappaBlocks (r + w * a + p₁) (w * b + q₁) 0 0 + vecMulVec u v := by
      rw [show S = r • (1 : Mat) + w • M' + (1 : ℝ) • P₀ from rfl, hlin_comb, h2, h3]
    have hcol2 : S *ᵥ ![0, 0, 1, 0] = 0 := by
      rw [hS_eq]; ext i; fin_cases i <;>
        simp [hyperbolicKappaBlocks, vecMulVec_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, hv2]
    have hcol3 : S *ᵥ ![0, 0, 0, 1] = 0 := by
      rw [hS_eq]; ext i; fin_cases i <;>
        simp [hyperbolicKappaBlocks, vecMulVec_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_four, hv3]
    let Pi2 := Submodule.span ℝ (Set.range (![![0, 0, 1, 0], ![0, 0, 0, 1]] : Fin 2 → Vec))
    have hPi2_le : Pi2 ≤ LinearMap.ker S.mulVecLin := Submodule.span_le.mpr <| by
      rintro _ ⟨k, rfl⟩; fin_cases k <;> assumption
    have hPi2_li : LinearIndependent ℝ (![![0, 0, 1, 0], ![0, 0, 0, 1]] : Fin 2 → Vec) := by
      rw [Fintype.linearIndependent_iff]; intro f hf i
      fin_cases i
      · simpa [Fin.sum_univ_two] using congrFun hf 2
      · simpa [Fin.sum_univ_two] using congrFun hf 3
    have hPi2_dim : Module.finrank ℝ Pi2 = 2 := by rw [finrank_span_eq_card hPi2_li, Fintype.card_fin]
    have hker_ge : 2 ≤ Module.finrank ℝ (LinearMap.ker S.mulVecLin) := hPi2_dim ▸ Submodule.finrank_mono hPi2_le
    have hrn := S.mulVecLin.finrank_range_add_finrank_ker
    have hrn' : S.rank + Module.finrank ℝ (LinearMap.ker S.mulVecLin) = 4 := by
      simpa only [Matrix.rank, Module.finrank_pi, Fintype.card_fin] using hrn
    have hnot1 : ¬ S.rank ≤ 1 := hno1 r w 1 (Or.inr (Or.inr one_ne_zero))
    have hrk2 : S.rank = 2 := by omega
    have hker_dim : Module.finrank ℝ (LinearMap.ker S.mulVecLin) = 2 := by omega
    have hker_eq : Pi2 = LinearMap.ker S.mulVecLin :=
      Submodule.eq_of_le_of_finrank_le hPi2_le (by rw [hPi2_dim, hker_dim])
    refine ⟨hrk2, fun x hx => ?_⟩
    rw [← hker_eq] at hx ⊢
    obtain ⟨f, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hx
    have hMx : M' *ᵥ (∑ k : Fin 2, f k • (![![0, 0, 1, 0], ![0, 0, 0, 1]] : Fin 2 → Vec) k) =
        (c * f 0 - d * f 1) • ![0, 0, 1, 0] + (d * f 0 + c * f 1) • ![0, 0, 0, 1] := by
      ext i; fin_cases i <;> simp [M', Div443.spectralBlocks, Matrix.mulVec, dotProduct,
        Fin.sum_univ_two, Fin.sum_univ_four]; ring
    rw [hMx]; exact Submodule.add_mem _
      (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
      (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
  -- Choose (r₀, w₀) setting block 1 to (0, 0), and (r₁, w₁) setting block 2 to (0, 0)!
  let w₀ := -q₁ / b; let r₀ := -p₁ - w₀ * a
  have hrw₀_0 : r₀ + w₀ * a + p₁ = 0 := by dsimp [r₀]; ring
  have hrw₀_1 : w₀ * b + q₁ = 0 := by dsimp [w₀]; field_simp [hb.ne']; ring
  let w₁ := -q₂ / d; let r₁ := -p₂ - w₁ * c
  have hrw₁_2 : r₁ + w₁ * c + p₂ = 0 := by dsimp [r₁]; ring
  have hrw₁_3 : w₁ * d + q₂ = 0 := by dsimp [w₁]; field_simp [hd.ne']; ring
  by_cases huv0 : u = 0 ∨ v = 0
  · -- Subcase P1: vecMulVec u v = 0!
    have hvu0 : vecMulVec u v = 0 := by
      rcases huv0 with rfl | rfl <;> (ext i j; simp [vecMulVec_apply])
    -- Use (r₀, w₀, 1) which kills columns 0, 1!
    refine ⟨r₀, w₀, 1, Or.inr (Or.inr one_ne_zero), ?_⟩
    have hS_eq : r₀ • (1 : Mat) + w₀ • M' + (1 : ℝ) • P₀ =
        hyperbolicKappaBlocks 0 0 (r₀ + w₀ * c + p₂) (w₀ * d + q₂) + vecMulVec 0 0 := by
      rw [hlin_comb, hrw₀_0, hrw₀_1, hvu0]; ext i j; simp
    -- Apply hkill01? Wait, v might not be 0 if u = 0! Replace u, v with 0, 0 directly:
    have hS0 : (r₀ • (1 : Mat) + w₀ • M' + (1 : ℝ) • P₀) *ᵥ ![1, 0, 0, 0] = 0 := by
      rw [hS_eq]; ext i; fin_cases i <;>
        simp [hyperbolicKappaBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    have hS1 : (r₀ • (1 : Mat) + w₀ • M' + (1 : ℝ) • P₀) *ᵥ ![0, 1, 0, 0] = 0 := by
      rw [hS_eq]; ext i; fin_cases i <;>
        simp [hyperbolicKappaBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    let S := r₀ • (1 : Mat) + w₀ • M' + (1 : ℝ) • P₀
    let Pi1 := Submodule.span ℝ (Set.range (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Vec))
    have hPi1_le : Pi1 ≤ LinearMap.ker S.mulVecLin := Submodule.span_le.mpr <| by
      rintro _ ⟨k, rfl⟩; fin_cases k <;> assumption
    have hPi1_li : LinearIndependent ℝ (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Vec) := by
      rw [Fintype.linearIndependent_iff]; intro f hf i
      fin_cases i <;> [simpa [Fin.sum_univ_two] using congrFun hf 0; simpa [Fin.sum_univ_two] using congrFun hf 1]
    have hPi1_dim : Module.finrank ℝ Pi1 = 2 := by rw [finrank_span_eq_card hPi1_li, Fintype.card_fin]
    have hrn := S.mulVecLin.finrank_range_add_finrank_ker
    have hrn' : S.rank + Module.finrank ℝ (LinearMap.ker S.mulVecLin) = 4 := by
      simpa only [Matrix.rank, Module.finrank_pi, Fintype.card_fin] using hrn
    have hker_ge : 2 ≤ Module.finrank ℝ (LinearMap.ker S.mulVecLin) := hPi1_dim ▸ Submodule.finrank_mono hPi1_le
    have hnot1 : ¬ S.rank ≤ 1 := hno1 r₀ w₀ 1 (Or.inr (Or.inr one_ne_zero))
    have hrk2 : S.rank = 2 := by omega
    have hker_dim : Module.finrank ℝ (LinearMap.ker S.mulVecLin) = 2 := by omega
    have hker_eq : Pi1 = LinearMap.ker S.mulVecLin :=
      Submodule.eq_of_le_of_finrank_le hPi1_le (by rw [hPi1_dim, hker_dim])
    refine ⟨hrk2, fun x hx => ?_⟩
    rw [← hker_eq] at hx ⊢
    obtain ⟨f, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hx
    have hMx : M' *ᵥ (∑ k : Fin 2, f k • (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Vec) k) =
        (a * f 0 - b * f 1) • ![1, 0, 0, 0] + (b * f 0 + a * f 1) • ![0, 1, 0, 0] := by
      ext i; fin_cases i <;> simp [M', Div443.spectralBlocks, Matrix.mulVec, dotProduct,
        Fin.sum_univ_two, Fin.sum_univ_four]; ring
    rw [hMx]; exact Submodule.add_mem _
      (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
      (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
  · -- Subcase P2: u ≠ 0 ∧ v ≠ 0!
    push Not at huv0
    obtain ⟨hu_ne, hv_ne⟩ := huv0
    -- Exact det identity for hyperbolicKappaBlocks x y α β + vecMulVec u v!
    have hdet_id (x y α β : ℝ) :
        (hyperbolicKappaBlocks x y α β + vecMulVec u v).det =
          (x ^ 2 + y ^ 2) * (α ^ 2 + β ^ 2) +
          (α ^ 2 + β ^ 2) * (x * (u 0 * v 0 + u 1 * v 1) + y * (u 1 * v 0 - u 0 * v 1)) +
          (x ^ 2 + y ^ 2) * (α * (u 2 * v 2 + u 3 * v 3) + β * (u 3 * v 2 - u 2 * v 3)) := by
      rw [Matrix.det_succ_row_zero]
      simp [hyperbolicKappaBlocks, vecMulVec_apply, Fin.sum_univ_succ, Matrix.det_fin_three,
        Matrix.submatrix_apply, Fin.succAbove]; ring
    -- First block: α₀ = r₀ + w₀*c + p₂, β₀ = w₀*d + q₂ cannot both be 0 (else rank ≤ 1 slice!)
    let α₀ := r₀ + w₀ * c + p₂; let β₀ := w₀ * d + q₂
    have hαβ₀ : α₀ ^ 2 + β₀ ^ 2 ≠ 0 := fun h0 => by
      have hα0 : α₀ = 0 := by nlinarith [sq_nonneg α₀, sq_nonneg β₀]
      have hβ0 : β₀ = 0 := by nlinarith [sq_nonneg α₀, sq_nonneg β₀]
      apply hno1 r₀ w₀ 1 (Or.inr (Or.inr one_ne_zero))
      rw [hlin_comb, hrw₀_0, hrw₀_1, show r₀ + w₀ * c + p₂ = 0 from hα0,
        show w₀ * d + q₂ = 0 from hβ0, show hyperbolicKappaBlocks 0 0 0 0 = 0 by
          ext i j; fin_cases i <;> fin_cases j <;> simp [hyperbolicKappaBlocks], zero_add]
      exact Matrix.rank_vecMulVec_le u v
    -- Linear term in ε of det((r₀ + ε x')•1 + (w₀ + ε y')•M' + P₀) ≥ 0 must vanish!
    have hlin1 (x y : ℝ) : x * (u 0 * v 0 + u 1 * v 1) + y * (u 1 * v 0 - u 0 * v 1) = 0 := by
      let y' := y / b; let x' := x - y' * a
      let c' := x' + y' * c; let d' := y' * d
      have hnn_ε (ε : ℝ) : 0 ≤ (ε ^ 2 * (x ^ 2 + y ^ 2)) * ((α₀ + ε * c') ^ 2 + (β₀ + ε * d') ^ 2) +
          ((α₀ + ε * c') ^ 2 + (β₀ + ε * d') ^ 2) *
            (ε * (x * (u 0 * v 0 + u 1 * v 1) + y * (u 1 * v 0 - u 0 * v 1))) +
          (ε ^ 2 * (x ^ 2 + y ^ 2)) *
            ((α₀ + ε * c') * (u 2 * v 2 + u 3 * v 3) + (β₀ + ε * d') * (u 3 * v 2 - u 2 * v 3)) := by
        have h := hnn (r₀ + ε * x') (w₀ + ε * y') 1
        rw [hlin_comb, hdet_id] at h
        have hx : (r₀ + ε * x') + (w₀ + ε * y') * a + p₁ = ε * x := by
          dsimp [x', y']; linear_combination hrw₀_0
        have hy : (w₀ + ε * y') * b + q₁ = ε * y := by
          dsimp [y']; have : ε * (y / b) * b = ε * y := by field_simp [hb.ne']
          linear_combination hrw₀_1 + this
        have hα : (r₀ + ε * x') + (w₀ + ε * y') * c + p₂ = α₀ + ε * c' := by dsimp [α₀, c']; ring
        have hβ : (w₀ + ε * y') * d + q₂ = β₀ + ε * d' := by dsimp [β₀, d']; ring
        rw [hx, hy, hα, hβ] at h
        convert h using 1; ring
      -- Polynomial in ε with f(0) = 0 and ∀ ε, 0 ≤ f(ε) ⇒ f'(0) = 0!
      let L := x * (u 0 * v 0 + u 1 * v 1) + y * (u 1 * v 0 - u 0 * v 1)
      let fε : ℝ → ℝ := fun ε =>
        (ε ^ 2 * (x ^ 2 + y ^ 2)) * ((α₀ + ε * c') ^ 2 + (β₀ + ε * d') ^ 2) +
        ((α₀ + ε * c') ^ 2 + (β₀ + ε * d') ^ 2) * (ε * L) +
        (ε ^ 2 * (x ^ 2 + y ^ 2)) *
          ((α₀ + ε * c') * (u 2 * v 2 + u 3 * v 3) + (β₀ + ε * d') * (u 3 * v 2 - u 2 * v 3))
      have hmin : IsLocalMin fε 0 :=
        Filter.Eventually.of_forall fun ε => by
          have h0 : fε 0 = 0 := by dsimp [fε]; ring
          rw [h0]; exact hnn_ε ε
      have hd0 : HasDerivAt fε ((α₀ ^ 2 + β₀ ^ 2) * L) 0 := by
        have h1 : HasDerivAt (fun ε : ℝ => ε ^ 2 * (x ^ 2 + y ^ 2)) 0 0 := by
          simpa using (hasDerivAt_pow 2 (0 : ℝ)).mul_const (x ^ 2 + y ^ 2)
        have h2 : HasDerivAt (fun ε : ℝ => (α₀ + ε * c') ^ 2 + (β₀ + ε * d') ^ 2)
            (2 * α₀ * c' + 2 * β₀ * d') 0 := by
          have ha : HasDerivAt (fun ε : ℝ => α₀ + ε * c') c' 0 := by
            simpa using ((hasDerivAt_id (0 : ℝ)).mul_const c').const_add α₀
          have hb' : HasDerivAt (fun ε : ℝ => β₀ + ε * d') d' 0 := by
            simpa using ((hasDerivAt_id (0 : ℝ)).mul_const d').const_add β₀
          convert (ha.pow 2).add (hb'.pow 2) using 1; ring
        have h3 : HasDerivAt (fun ε : ℝ => ε * L) L 0 := by simpa using (hasDerivAt_id (0 : ℝ)).mul_const L
        have h4 : HasDerivAt (fun ε : ℝ =>
            (α₀ + ε * c') * (u 2 * v 2 + u 3 * v 3) + (β₀ + ε * d') * (u 3 * v 2 - u 2 * v 3))
            (c' * (u 2 * v 2 + u 3 * v 3) + d' * (u 3 * v 2 - u 2 * v 3)) 0 := by
          have ha : HasDerivAt (fun ε : ℝ => (α₀ + ε * c') * (u 2 * v 2 + u 3 * v 3))
              (c' * (u 2 * v 2 + u 3 * v 3)) 0 := by
            simpa using (((hasDerivAt_id (0 : ℝ)).mul_const c').const_add α₀).mul_const (u 2 * v 2 + u 3 * v 3)
          have hb' : HasDerivAt (fun ε : ℝ => (β₀ + ε * d') * (u 3 * v 2 - u 2 * v 3))
              (d' * (u 3 * v 2 - u 2 * v 3)) 0 := by
            simpa using (((hasDerivAt_id (0 : ℝ)).mul_const d').const_add β₀).mul_const (u 3 * v 2 - u 2 * v 3)
          exact ha.add hb'
        convert ((h1.mul h2).add (h2.mul h3)).add (h1.mul h4) using 1; ring
      have heq0 : (α₀ ^ 2 + β₀ ^ 2) * L = 0 := by rw [← hd0.deriv]; exact hmin.deriv_eq_zero
      exact (mul_eq_zero.mp heq0).resolve_left hαβ₀
    -- Symmetrically for block 2!
    let α₁ := r₁ + w₁ * a + p₁; let β₁ := w₁ * b + q₁
    have hαβ₁ : α₁ ^ 2 + β₁ ^ 2 ≠ 0 := fun h0 => by
      have hα0 : α₁ = 0 := by nlinarith [sq_nonneg α₁, sq_nonneg β₁]
      have hβ0 : β₁ = 0 := by nlinarith [sq_nonneg α₁, sq_nonneg β₁]
      apply hno1 r₁ w₁ 1 (Or.inr (Or.inr one_ne_zero))
      rw [hlin_comb, hrw₁_2, hrw₁_3, show r₁ + w₁ * a + p₁ = 0 from hα0,
        show w₁ * b + q₁ = 0 from hβ0, show hyperbolicKappaBlocks 0 0 0 0 = 0 by
          ext i j; fin_cases i <;> fin_cases j <;> simp [hyperbolicKappaBlocks], zero_add]
      exact Matrix.rank_vecMulVec_le u v
    have hlin2 (x y : ℝ) : x * (u 2 * v 2 + u 3 * v 3) + y * (u 3 * v 2 - u 2 * v 3) = 0 := by
      let y' := y / d; let x' := x - y' * c
      let c' := x' + y' * a; let d' := y' * b
      have hnn_ε (ε : ℝ) : 0 ≤ ((α₁ + ε * c') ^ 2 + (β₁ + ε * d') ^ 2) * (ε ^ 2 * (x ^ 2 + y ^ 2)) +
          (ε ^ 2 * (x ^ 2 + y ^ 2)) *
            ((α₁ + ε * c') * (u 0 * v 0 + u 1 * v 1) + (β₁ + ε * d') * (u 1 * v 0 - u 0 * v 1)) +
          ((α₁ + ε * c') ^ 2 + (β₁ + ε * d') ^ 2) *
            (ε * (x * (u 2 * v 2 + u 3 * v 3) + y * (u 3 * v 2 - u 2 * v 3))) := by
        have h := hnn (r₁ + ε * x') (w₁ + ε * y') 1
        rw [hlin_comb, hdet_id] at h
        have hx : (r₁ + ε * x') + (w₁ + ε * y') * c + p₂ = ε * x := by dsimp [x', y']; linear_combination hrw₁_2
        have hy : (w₁ + ε * y') * d + q₂ = ε * y := by
          dsimp [y']; have : ε * (y / d) * d = ε * y := by field_simp [hd.ne']
          linear_combination hrw₁_3 + this
        have hα : (r₁ + ε * x') + (w₁ + ε * y') * a + p₁ = α₁ + ε * c' := by dsimp [α₁, c']; ring
        have hβ : (w₁ + ε * y') * b + q₁ = β₁ + ε * d' := by dsimp [β₁, d']; ring
        rw [hx, hy, hα, hβ] at h
        convert h using 1; ring
      let L := x * (u 2 * v 2 + u 3 * v 3) + y * (u 3 * v 2 - u 2 * v 3)
      let fε : ℝ → ℝ := fun ε =>
        ((α₁ + ε * c') ^ 2 + (β₁ + ε * d') ^ 2) * (ε ^ 2 * (x ^ 2 + y ^ 2)) +
        (ε ^ 2 * (x ^ 2 + y ^ 2)) *
          ((α₁ + ε * c') * (u 0 * v 0 + u 1 * v 1) + (β₁ + ε * d') * (u 1 * v 0 - u 0 * v 1)) +
        ((α₁ + ε * c') ^ 2 + (β₁ + ε * d') ^ 2) * (ε * L)
      have hmin : IsLocalMin fε 0 :=
        Filter.Eventually.of_forall fun ε => by
          have h0 : fε 0 = 0 := by dsimp [fε]; ring
          rw [h0]; exact hnn_ε ε
      have hd0 : HasDerivAt fε ((α₁ ^ 2 + β₁ ^ 2) * L) 0 := by
        have h1 : HasDerivAt (fun ε : ℝ => ε ^ 2 * (x ^ 2 + y ^ 2)) 0 0 := by
          simpa using (hasDerivAt_pow 2 (0 : ℝ)).mul_const (x ^ 2 + y ^ 2)
        have h2 : HasDerivAt (fun ε : ℝ => (α₁ + ε * c') ^ 2 + (β₁ + ε * d') ^ 2)
            (2 * α₁ * c' + 2 * β₁ * d') 0 := by
          have ha : HasDerivAt (fun ε : ℝ => α₁ + ε * c') c' 0 := by
            simpa using ((hasDerivAt_id (0 : ℝ)).mul_const c').const_add α₁
          have hb' : HasDerivAt (fun ε : ℝ => β₁ + ε * d') d' 0 := by
            simpa using ((hasDerivAt_id (0 : ℝ)).mul_const d').const_add β₁
          convert (ha.pow 2).add (hb'.pow 2) using 1; ring
        have h3 : HasDerivAt (fun ε : ℝ => ε * L) L 0 := by simpa using (hasDerivAt_id (0 : ℝ)).mul_const L
        have h4 : HasDerivAt (fun ε : ℝ =>
            (α₁ + ε * c') * (u 0 * v 0 + u 1 * v 1) + (β₁ + ε * d') * (u 1 * v 0 - u 0 * v 1))
            (c' * (u 0 * v 0 + u 1 * v 1) + d' * (u 1 * v 0 - u 0 * v 1)) 0 := by
          have ha : HasDerivAt (fun ε : ℝ => (α₁ + ε * c') * (u 0 * v 0 + u 1 * v 1))
              (c' * (u 0 * v 0 + u 1 * v 1)) 0 := by
            simpa using (((hasDerivAt_id (0 : ℝ)).mul_const c').const_add α₁).mul_const (u 0 * v 0 + u 1 * v 1)
          have hb' : HasDerivAt (fun ε : ℝ => (β₁ + ε * d') * (u 1 * v 0 - u 0 * v 1))
              (d' * (u 1 * v 0 - u 0 * v 1)) 0 := by
            simpa using (((hasDerivAt_id (0 : ℝ)).mul_const d').const_add β₁).mul_const (u 1 * v 0 - u 0 * v 1)
          exact ha.add hb'
        convert ((h2.mul h1).add (h1.mul h4)).add (h2.mul h3) using 1; ring
      have heq0 : (α₁ ^ 2 + β₁ ^ 2) * L = 0 := by rw [← hd0.deriv]; exact hmin.deriv_eq_zero
      exact (mul_eq_zero.mp heq0).resolve_left hαβ₁
    have h1a := hlin1 1 0; have h1b := hlin1 0 1
    have h2a := hlin2 1 0; have h2b := hlin2 0 1
    simp only [one_mul, zero_mul, add_zero, zero_add] at h1a h1b h2a h2b
    have hprod1 : (u 0 ^ 2 + u 1 ^ 2) * (v 0 ^ 2 + v 1 ^ 2) = 0 := by
      linear_combination (u 0 * v 0 + u 1 * v 1) * h1a + (u 1 * v 0 - u 0 * v 1) * h1b
    have hprod2 : (u 2 ^ 2 + u 3 ^ 2) * (v 2 ^ 2 + v 3 ^ 2) = 0 := by
      linear_combination (u 2 * v 2 + u 3 * v 3) * h2a + (u 3 * v 2 - u 2 * v 3) * h2b
    have hv12 : (v 0 = 0 ∧ v 1 = 0) ∨ (v 2 = 0 ∧ v 3 = 0) := by
      rcases mul_eq_zero.mp hprod1 with hu1 | hv1
      · rcases mul_eq_zero.mp hprod2 with hu2 | hv2
        · exfalso
          have hu0 : u 0 = 0 := by nlinarith [sq_nonneg (u 0), sq_nonneg (u 1)]
          have hu1' : u 1 = 0 := by nlinarith [sq_nonneg (u 0), sq_nonneg (u 1)]
          have hu2' : u 2 = 0 := by nlinarith [sq_nonneg (u 2), sq_nonneg (u 3)]
          have hu3 : u 3 = 0 := by nlinarith [sq_nonneg (u 2), sq_nonneg (u 3)]
          exact hu_ne (funext fun i => by fin_cases i <;> assumption)
        · exact Or.inr ⟨by nlinarith [sq_nonneg (v 2), sq_nonneg (v 3)],
            by nlinarith [sq_nonneg (v 2), sq_nonneg (v 3)]⟩
      · exact Or.inl ⟨by nlinarith [sq_nonneg (v 0), sq_nonneg (v 1)],
          by nlinarith [sq_nonneg (v 0), sq_nonneg (v 1)]⟩
    rcases hv12 with ⟨hv0, hv1⟩ | ⟨hv2, hv3⟩
    · exact ⟨r₀, w₀, 1, Or.inr (Or.inr one_ne_zero), hkill01 r₀ w₀ hrw₀_0 hrw₀_1 hv0 hv1⟩
    · exact ⟨r₁, w₁, 1, Or.inr (Or.inr one_ne_zero), hkill23 r₁ w₁ hrw₁_2 hrw₁_3 hv2 hv3⟩

/-! ### Section 5b: Krylov & Topology Helpers for Section 6 -/

private theorem realKrylov_spectralBlocks_det (a b c d : ℝ) (w : Vec) :
    (Div443.realKrylov (Div443.spectralBlocks a b c d) w).det =
      b * d * ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) *
        (w 0 ^ 2 + w 1 ^ 2) * (w 2 ^ 2 + w 3 ^ 2) := by
  apply Complex.ofReal_injective
  let M' := Div443.spectralBlocks a b c d
  let lam : Fin 4 → ℂ := ![(a : ℂ) + (b : ℂ) * Complex.I, (a : ℂ) - (b : ℂ) * Complex.I,
    (c : ℂ) + (d : ℂ) * Complex.I, (c : ℂ) - (d : ℂ) * Complex.I]
  let z : Fin 4 → ℂ := PcMat *ᵥ (fun i => (w i : ℂ))
  have hdiag : PcMat * M'.map Complex.ofRealHom * PcInvMat = Matrix.diagonal lam := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      simp [PcMat, PcInvMat, M', Div443.spectralBlocks, lam, Matrix.mul_apply, Matrix.vecMul,
        dotProduct, Fin.sum_univ_four, Complex.ofRealHom_eq_coe] <;> ring
  have hcomm : PcMat * M'.map Complex.ofRealHom = Matrix.diagonal lam * PcMat := by
    calc PcMat * M'.map Complex.ofRealHom
        = (PcMat * M'.map Complex.ofRealHom * PcInvMat) * PcMat := by
          simp only [Matrix.mul_assoc, PcInvMat_mul, Matrix.mul_one]
      _ = Matrix.diagonal lam * PcMat := by rw [hdiag]
  have hpow (n : ℕ) : PcMat * (M'.map Complex.ofRealHom) ^ n = Matrix.diagonal lam ^ n * PcMat := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ, pow_succ, ← Matrix.mul_assoc, ih, Matrix.mul_assoc, hcomm, ← Matrix.mul_assoc]
  have hmat : PcMat * (Div443.realKrylov M' w).map Complex.ofRealHom =
      Matrix.diagonal z * Matrix.vandermonde lam := by
    ext i j
    have hpow_m : ((M' ^ j.val).map Complex.ofRealHom) = (M'.map Complex.ofRealHom) ^ j.val := by
      change RingHom.mapMatrix Complex.ofRealHom (M' ^ j.val) = _; rw [map_pow]; rfl
    have hmul : (PcMat * (Div443.realKrylov M' w).map Complex.ofRealHom) i j =
        (PcMat *ᵥ (((M' ^ j.val).map Complex.ofRealHom) *ᵥ (fun k => (w k : ℂ)))) i := by
      simp [Div443.realKrylov, Matrix.mul_apply, Matrix.mulVec, dotProduct, Complex.ofRealHom_eq_coe]
    rw [hmul, hpow_m, Matrix.mulVec_mulVec, hpow j.val, ← Matrix.mulVec_mulVec]
    change (Matrix.diagonal lam ^ j.val *ᵥ z) i = _
    rw [Matrix.diagonal_pow]
    simp [Matrix.mulVec_diagonal, Matrix.diagonal_mul, Matrix.vandermonde_apply]; ring
  have hPc_det : PcMat.det = -4 := by
    rw [Matrix.det_succ_row_zero]
    simp [PcMat, Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
    ring_nf; simp [Complex.I_sq]; ring
  have hdet_eq := congrArg Matrix.det hmat
  have hmap_det : ((Div443.realKrylov M' w).map Complex.ofRealHom).det = ((Div443.realKrylov M' w).det : ℂ) := by
    change (RingHom.mapMatrix Complex.ofRealHom _).det = Complex.ofRealHom _; rw [← RingHom.map_det]
  rw [Matrix.det_mul, Matrix.det_mul, hPc_det, hmap_det, Matrix.det_diagonal, Matrix.det_vandermonde] at hdet_eq
  have hvand : (∏ i : Fin 4, z i) * (∏ i : Fin 4, ∏ j ∈ Finset.Ioi i, (lam j - lam i)) =
      (-4 : ℂ) * ((b * d * ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) *
        (w 0 ^ 2 + w 1 ^ 2) * (w 2 ^ 2 + w 3 ^ 2) : ℝ) : ℂ) := by
    have hz : ∏ i : Fin 4, z i = ((w 0 ^ 2 + w 1 ^ 2 : ℝ) : ℂ) * ((w 2 ^ 2 + w 3 ^ 2 : ℝ) : ℂ) := by
      rw [Fin.prod_univ_four]
      simp [z, PcMat, dotProduct, Fin.sum_univ_four]
      ring_nf; simp [Complex.I_sq]; ring
    have hIoi0 : Finset.Ioi (0 : Fin 4) = {1, 2, 3} := by decide
    have hIoi1 : Finset.Ioi (1 : Fin 4) = {2, 3} := by decide
    have hIoi2 : Finset.Ioi (2 : Fin 4) = {3} := by decide
    have hIoi3 : Finset.Ioi (3 : Fin 4) = ∅ := by decide
    have hv : ∏ i : Fin 4, ∏ j ∈ Finset.Ioi i, (lam j - lam i) =
        (-4 : ℂ) * ((b * d * ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) : ℝ) : ℂ) := by
      rw [Fin.prod_univ_four, hIoi0, hIoi1, hIoi2, hIoi3]
      simp [lam]; ring_nf; simp [Complex.I_sq]; ring
    rw [hz, hv]; push_cast; ring
  rw [hvand] at hdet_eq
  exact mul_left_cancel₀ (by norm_num : (-4 : ℂ) ≠ 0) hdet_eq

private theorem realKrylov_conj_det (M P : Mat) (hP : P.det ≠ 0) (v : Vec) :
    (Div443.realKrylov M v).det =
      P.det * (Div443.realKrylov (P⁻¹ * M * P) (P⁻¹ *ᵥ v)).det := by
  have hPP : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
  have hpow (n : ℕ) : P * (P⁻¹ * M * P) ^ n * P⁻¹ = M ^ n := by
    induction n with
    | zero => simpa using hPP
    | succ n ih =>
      calc P * (P⁻¹ * M * P) ^ (n + 1) * P⁻¹
          = (P * (P⁻¹ * M * P) ^ n * P⁻¹) * (P * (P⁻¹ * M * P) * P⁻¹) := by
            rw [pow_succ]; simp only [Matrix.mul_assoc]; rw [← Matrix.mul_assoc P⁻¹ P,
              Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP), Matrix.one_mul]
        _ = M ^ n * M := by
            rw [ih]; congr 1
            calc P * (P⁻¹ * M * P) * P⁻¹
                = (P * P⁻¹) * M * (P * P⁻¹) := by simp only [Matrix.mul_assoc]
              _ = M := by rw [hPP, Matrix.one_mul, Matrix.mul_one]
        _ = M ^ (n + 1) := (pow_succ M n).symm
  have hmat : Div443.realKrylov M v = P * Div443.realKrylov (P⁻¹ * M * P) (P⁻¹ *ᵥ v) := by
    ext i j
    have hv : (P *ᵥ ((P⁻¹ * M * P) ^ j.val *ᵥ (P⁻¹ *ᵥ v))) i = ((M ^ j.val) *ᵥ v) i := by
      rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, hpow j.val]
    simpa [Div443.realKrylov, Matrix.mul_apply, Matrix.mulVec, dotProduct] using hv.symm
  rw [hmat, Matrix.det_mul]

private def krylovDetPoly (T : Tensor3 ℝ 4 4 4) (v : Vec) : MvPolynomial (Fin 4) ℝ :=
  let M_poly : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 4) ℝ) :=
    ∑ k : Fin 4, (MvPolynomial.X k : MvPolynomial (Fin 4) ℝ) • (T k).map MvPolynomial.C
  (Matrix.of fun i j : Fin 4 => ((M_poly ^ j.val) *ᵥ (fun k => MvPolynomial.C (v k))) i).det

private theorem eval_krylovDetPoly (T : Tensor3 ℝ 4 4 4) (v x : Vec) :
    MvPolynomial.eval x (krylovDetPoly T v) = (Div443.realKrylov (leafMatrix T x) v).det := by
  let M_poly : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 4) ℝ) :=
    ∑ k : Fin 4, (MvPolynomial.X k : MvPolynomial (Fin 4) ℝ) • (T k).map MvPolynomial.C
  have hM : M_poly.map (MvPolynomial.eval x) = leafMatrix T x := by
    ext i j; simp [M_poly, leafMatrix, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
  have hpow (n : ℕ) : (M_poly ^ n).map (MvPolynomial.eval x) = (leafMatrix T x) ^ n := by
    change RingHom.mapMatrix (MvPolynomial.eval x) (M_poly ^ n) = _
    rw [map_pow]; exact congrArg (· ^ n) hM
  dsimp only [krylovDetPoly]
  rw [RingHom.map_det]
  congr 1; ext i j
  change MvPolynomial.eval x (∑ k : Fin 4, (M_poly ^ j.val) i k * MvPolynomial.C (v k)) =
    ∑ k : Fin 4, ((leafMatrix T x) ^ j.val) i k * v k
  rw [map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [map_mul, MvPolynomial.eval_C, ← congrFun (congrFun (hpow j.val) i) k]; rfl

private theorem isOpen_and_dense_iInter_finset {α : Type*} (s : Finset α) (U : α → Set Vec)
    (hU : ∀ a ∈ s, IsOpen (U a) ∧ Dense (U a)) :
    IsOpen (⋂ a ∈ s, U a) ∧ Dense (⋂ a ∈ s, U a) := by
  classical
  induction s using Finset.induction with
  | empty => simp [isOpen_univ, dense_univ]
  | insert a s ha ih =>
    have ha' := hU a (Finset.mem_insert_self a s)
    have hs' := ih fun b hb => hU b (Finset.mem_insert_of_mem hb)
    have heq : (⋂ b ∈ insert a s, U b) = U a ∩ (⋂ b ∈ s, U b) := by
      ext x; simp
    rw [heq]
    refine ⟨ha'.1.inter hs'.1, dense_iff_inter_open.mpr fun V hV hVne => ?_⟩
    obtain ⟨y, hyV, hya⟩ := dense_iff_inter_open.mp ha'.2 V hV hVne
    obtain ⟨z, ⟨hzV, hza⟩, hzs⟩ := dense_iff_inter_open.mp hs'.2 (V ∩ U a) (hV.inter ha'.1) ⟨y, hyV, hya⟩
    exact ⟨z, hzV, hza, hzs⟩

private theorem dense_compl_proper_submodule (W : Submodule ℝ Vec) (hW : W ≠ ⊤) :
    IsOpen (W : Set Vec)ᶜ ∧ Dense (W : Set Vec)ᶜ := by
  refine ⟨W.isClosed_of_finiteDimensional.isOpen_compl, dense_iff_inter_open.mpr fun V hV hVne => ?_⟩
  by_contra hnot
  rw [Set.not_nonempty_iff_eq_empty] at hnot
  have hsub : V ⊆ (W : Set Vec) := fun x hx => by
    by_contra hnx; exact Set.eq_empty_iff_forall_notMem.mp hnot x ⟨hx, hnx⟩
  have hint : (interior (W : Set Vec)).Nonempty :=
    hVne.mono (hV.subset_interior_iff.mpr hsub)
  exact hW (W.eq_top_of_nonempty_interior' hint)

private theorem dense_mvPoly_ne_zero (P : MvPolynomial (Fin 4) ℝ) (hP : P ≠ 0) :
    IsOpen {x : Vec | MvPolynomial.eval x P ≠ 0} ∧ Dense {x : Vec | MvPolynomial.eval x P ≠ 0} :=
  ⟨isOpen_ne_fun (continuous_eval_mvPoly P) continuous_const,
   dense_iff_inter_open.mpr fun V hV hVne => by
     obtain ⟨x, hxV, hxP⟩ := exists_mvPoly_ne_zero_in_open P hP V hV hVne
     exact ⟨x, hxV, hxP⟩⟩

private theorem frakBC_SO2_inv (A D : Mat) (θ : ℝ) :
    frakBC (Real.cos θ • A + Real.sin θ • D) (-Real.sin θ • A + Real.cos θ • D) = frakBC A D := by
  let ζ : ℂ := (Real.cos θ : ℂ) + (Real.sin θ : ℂ) * Complex.I
  have hζ : Complex.normSq ζ = 1 := by
    simp only [ζ, Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.mul_re,
      Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
    linear_combination Real.cos_sq_add_sin_sq θ
  have hp1B : phi1C Div443.blkB (Real.cos θ • A + Real.sin θ • D) (-Real.sin θ • A + Real.cos θ • D) =
      ζ * phi1C Div443.blkB A D := by
    apply Complex.ext <;>
      simp [ζ, phi1C, Div443.blkB, Div443.planarLinear, Div443.cross12] <;> ring
  have hp2B : phi2C Div443.blkB (Real.cos θ • A + Real.sin θ • D) (-Real.sin θ • A + Real.cos θ • D) =
      star ζ * phi2C Div443.blkB A D := by
    apply Complex.ext <;>
      simp [ζ, phi2C, Div443.blkB, Div443.planarLinear, Div443.cross12] <;> ring
  have hp1Bp : phi1C Div443.blkBp (Real.cos θ • A + Real.sin θ • D) (-Real.sin θ • A + Real.cos θ • D) =
      ζ * phi1C Div443.blkBp A D := by
    apply Complex.ext <;>
      simp [ζ, phi1C, Div443.blkBp, Div443.planarAntilinear, Div443.cross12] <;> ring
  have hp2Bp : phi2C Div443.blkBp (Real.cos θ • A + Real.sin θ • D) (-Real.sin θ • A + Real.cos θ • D) =
      star ζ * phi2C Div443.blkBp A D := by
    apply Complex.ext <;>
      simp [ζ, phi2C, Div443.blkBp, Div443.planarAntilinear, Div443.cross12] <;> ring
  simp only [frakBC, hp1B, hp2B, hp1Bp, hp2Bp, map_mul, Complex.star_def, Complex.normSq_conj, hζ, one_mul]

private theorem frakDC_SO2_inv (A D : Mat) (θ : ℝ) :
    frakDC (Real.cos θ • A + Real.sin θ • D) (-Real.sin θ • A + Real.cos θ • D) = frakDC A D := by
  let ζ : ℂ := (Real.cos θ : ℂ) + (Real.sin θ : ℂ) * Complex.I
  have hζ : Complex.normSq ζ = 1 := by
    simp only [ζ, Complex.normSq_apply, Complex.add_re, Complex.add_im, Complex.mul_re,
      Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im]
    linear_combination Real.cos_sq_add_sin_sq θ
  have hp1D : phi1C Div443.blkD (Real.cos θ • A + Real.sin θ • D) (-Real.sin θ • A + Real.cos θ • D) =
      ζ * phi1C Div443.blkD A D := by
    apply Complex.ext <;>
      simp [ζ, phi1C, Div443.blkD, Div443.planarLinear, Div443.cross21] <;> ring
  have hp2D : phi2C Div443.blkD (Real.cos θ • A + Real.sin θ • D) (-Real.sin θ • A + Real.cos θ • D) =
      star ζ * phi2C Div443.blkD A D := by
    apply Complex.ext <;>
      simp [ζ, phi2C, Div443.blkD, Div443.planarLinear, Div443.cross21] <;> ring
  have hp1Dp : phi1C Div443.blkDp (Real.cos θ • A + Real.sin θ • D) (-Real.sin θ • A + Real.cos θ • D) =
      ζ * phi1C Div443.blkDp A D := by
    apply Complex.ext <;>
      simp [ζ, phi1C, Div443.blkDp, Div443.planarAntilinear, Div443.cross21] <;> ring
  have hp2Dp : phi2C Div443.blkDp (Real.cos θ • A + Real.sin θ • D) (-Real.sin θ • A + Real.cos θ • D) =
      star ζ * phi2C Div443.blkDp A D := by
    apply Complex.ext <;>
      simp [ζ, phi2C, Div443.blkDp, Div443.planarAntilinear, Div443.cross21] <;> ring
  simp only [frakDC, hp1D, hp2D, hp1Dp, hp2Dp, map_mul, Complex.star_def, Complex.normSq_conj, hζ, one_mul]

end SemidefinitePfaffianBoxComplete

open SemidefinitePfaffianBoxComplete

/-! ### Section 6: Modular Helpers & Top-Level Complete Theorem -/

private theorem modeB_van_rank8_of_simple_open (T' : Tensor3 ℝ 4 4 4)
    (h1' : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T'))
    (S_simple : Set (Fin 4 → ℝ)) (hS_od : IsOpen S_simple ∧ Dense S_simple)
    (hS'_simp : ∀ x ∈ S_simple, ∃ (a b c d : ℝ) (P : Matrix (Fin 4) (Fin 4) ℝ),
      0 < b ∧ 0 < d ∧ (a ≠ c ∨ b ≠ d) ∧ P.det ≠ 0 ∧
      P⁻¹ * leafMatrix T' x * P = Div443.spectralBlocks a b c d)
    (v : Fin 4 → ℝ) (hv_ne : v ≠ 0) (hv_rk : (leafMatrix (modeB T') v).rank ≤ 2)
    (hvan : ∀ x ∈ S_simple, (Div443.realKrylov (leafMatrix T' x) v).det = 0) :
    HasRankLe T' 8 := by
  let K₀ : Submodule ℝ (Fin 4 → ℝ) := LinearMap.range (leafMatrix (modeB T') v).mulVecLin
  obtain ⟨c₁, hc₁⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp h1'
  have hv_mem : v ∈ K₀ := ⟨c₁, by
    change leafMatrix (modeB T') v *ᵥ c₁ = v
    rw [modeB_mulVec_eq, show leafMatrix T' c₁ = 1 from hc₁, Matrix.one_mulVec]⟩
  have hK₀_inv (x : Fin 4 → ℝ) (hx : x ∈ S_simple) :
      Module.finrank ℝ K₀ = 2 ∧ x ∈ SemidefinitePfaffianBoxClosure.invariantCoefficients T' K₀ := by
    obtain ⟨a, b, c, d, P, hb, hd, hne, hP, hconj⟩ := hS'_simp x hx
    let M := leafMatrix T' x
    let M' := Div443.spectralBlocks a b c d
    let w : Fin 4 → ℝ := P⁻¹ *ᵥ v
    have hPinv : P⁻¹ * P = 1 := Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)
    have hPPinv : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
    have hw_ne : w ≠ 0 := fun h0 => hv_ne (by
      have := congrArg (P *ᵥ ·) h0
      rwa [Matrix.mulVec_mulVec, hPPinv, Matrix.one_mulVec, Matrix.mulVec_zero] at this)
    have hMv_mem : M *ᵥ v ∈ K₀ := ⟨x, by
      change leafMatrix (modeB T') v *ᵥ x = M *ᵥ v; exact modeB_mulVec_eq T' v x⟩
    have hv_Mv_li : LinearIndependent ℝ ![v, M *ᵥ v] := by
      rw [Fintype.linearIndependent_iff]; intro f hf
      have h1 : (f 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + f 1 • M) *ᵥ v = 0 := by
        simpa [Fin.sum_univ_two, Matrix.add_mulVec, Matrix.smul_mulVec] using hf
      have h2 : (f 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + f 1 • M') *ᵥ w = 0 := by
        have hPconj : f 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + f 1 • M' =
            P⁻¹ * (f 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + f 1 • M) * P := by
          dsimp only [M', M]
          rw [← hconj]
          simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
            Matrix.mul_one, hPinv]
        rw [hPconj]
        change (P⁻¹ * (f 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + f 1 • M) * P) *ᵥ (P⁻¹ *ᵥ v) = 0
        rw [Matrix.mulVec_mulVec, Matrix.mul_assoc, hPPinv, Matrix.mul_one,
          ← Matrix.mulVec_mulVec, h1, Matrix.mulVec_zero]
      have hdet : (f 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + f 1 • M').det =
          ((f 0 + f 1 * a) ^ 2 + (f 1 * b) ^ 2) * ((f 0 + f 1 * c) ^ 2 + (f 1 * d) ^ 2) := by
        rw [Matrix.det_succ_row_zero]
        simp [M', Div443.spectralBlocks, Fin.sum_univ_succ, Matrix.det_fin_three,
          Matrix.submatrix_apply, Fin.succAbove, Matrix.one_apply]; ring
      have hdet0 : (f 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + f 1 • M').det = 0 :=
        Matrix.exists_mulVec_eq_zero_iff.mp ⟨w, hw_ne, h2⟩
      rw [hdet] at hdet0
      have hf01 : f 0 = 0 ∧ f 1 = 0 := by
        rcases mul_eq_zero.mp hdet0 with hq1 | hq2
        · have hf1b : f 1 * b = 0 := by nlinarith [sq_nonneg (f 0 + f 1 * a), sq_nonneg (f 1 * b)]
          have hf1 : f 1 = 0 := (mul_eq_zero.mp hf1b).resolve_right hb.ne'
          have hf0 : f 0 = 0 := by rw [hf1, zero_mul, add_zero] at hq1; nlinarith [sq_nonneg (f 0)]
          exact ⟨hf0, hf1⟩
        · have hf1d : f 1 * d = 0 := by nlinarith [sq_nonneg (f 0 + f 1 * c), sq_nonneg (f 1 * d)]
          have hf1 : f 1 = 0 := (mul_eq_zero.mp hf1d).resolve_right hd.ne'
          have hf0 : f 0 = 0 := by rw [hf1, zero_mul, add_zero] at hq2; nlinarith [sq_nonneg (f 0)]
          exact ⟨hf0, hf1⟩
      intro i; fin_cases i <;> [exact hf01.1; exact hf01.2]
    let S₂ := Submodule.span ℝ (Set.range (![v, M *ᵥ v] : Fin 2 → Fin 4 → ℝ))
    have hS₂_le : S₂ ≤ K₀ := Submodule.span_le.mpr (by rintro _ ⟨k, rfl⟩; fin_cases k <;> assumption)
    have hS₂_dim : Module.finrank ℝ S₂ = 2 := by rw [finrank_span_eq_card hv_Mv_li, Fintype.card_fin]
    have hK₀_dim : Module.finrank ℝ K₀ = 2 := le_antisymm hv_rk (hS₂_dim ▸ Submodule.finrank_mono hS₂_le)
    have hK₀_eq : S₂ = K₀ := Submodule.eq_of_le_of_finrank_le hS₂_le (by rw [hK₀_dim, hS₂_dim])
    have hkdet := hvan x hx
    rw [realKrylov_conj_det M P hP v, hconj, realKrylov_spectralBlocks_det] at hkdet
    have hfac_ne : P.det * (b * d * ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2)) ≠ 0 := by
      have hdiff_pos : 0 < (a - c) ^ 2 + (b - d) ^ 2 := by
        rcases hne with hac | hbd
        · have : 0 < (a - c) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hac); linarith [sq_nonneg (b - d)]
        · have : 0 < (b - d) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hbd); linarith [sq_nonneg (a - c)]
      have hsum_pos : 0 < (a - c) ^ 2 + (b + d) ^ 2 := by
        have : 0 < (b + d) ^ 2 := sq_pos_of_pos (by linarith); linarith [sq_nonneg (a - c)]
      exact mul_ne_zero hP (mul_ne_zero (mul_ne_zero (mul_ne_zero hb.ne' hd.ne') hdiff_pos.ne') hsum_pos.ne')
    have hw_blk : (w 0 ^ 2 + w 1 ^ 2) * (w 2 ^ 2 + w 3 ^ 2) = 0 := by
      have hre : P.det * (b * d * ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2)) *
          ((w 0 ^ 2 + w 1 ^ 2) * (w 2 ^ 2 + w 3 ^ 2)) = 0 := by linear_combination hkdet
      exact (mul_eq_zero.mp hre).resolve_left hfac_ne
    have hM2_in : M *ᵥ (M *ᵥ v) ∈ S₂ := by
      have hM_mul (u : Fin 4 → ℝ) : M *ᵥ (P *ᵥ u) = P *ᵥ (M' *ᵥ u) := by
        rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec]
        have : M * P = P * M' := by
          dsimp only [M', M]
          rw [← hconj, ← Matrix.mul_assoc, ← Matrix.mul_assoc, hPPinv, Matrix.one_mul]
        rw [this]
      have hv_Pw : v = P *ᵥ w := by dsimp [w]; rw [Matrix.mulVec_mulVec, hPPinv, Matrix.one_mulVec]
      rcases mul_eq_zero.mp hw_blk with h1' | h2'
      · have hw0 : w 0 = 0 := by nlinarith [sq_nonneg (w 0), sq_nonneg (w 1)]
        have hw1 : w 1 = 0 := by nlinarith [sq_nonneg (w 0), sq_nonneg (w 1)]
        have hq : M' *ᵥ (M' *ᵥ w) = (2 * c) • (M' *ᵥ w) - (c ^ 2 + d ^ 2) • w := by
          ext i; fin_cases i <;>
            simp [M', Div443.spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four, hw0, hw1] <;> ring
        have hMv : M *ᵥ (M *ᵥ v) = (2 * c) • (M *ᵥ v) + (-(c ^ 2 + d ^ 2)) • v := by
          rw [hv_Pw, hM_mul, hM_mul, hq, Matrix.mulVec_sub, Matrix.mulVec_smul, Matrix.mulVec_smul]
          ext i; simp; ring
        rw [hMv]; exact Submodule.add_mem _
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
      · have hw2 : w 2 = 0 := by nlinarith [sq_nonneg (w 2), sq_nonneg (w 3)]
        have hw3 : w 3 = 0 := by nlinarith [sq_nonneg (w 2), sq_nonneg (w 3)]
        have hq : M' *ᵥ (M' *ᵥ w) = (2 * a) • (M' *ᵥ w) - (a ^ 2 + b ^ 2) • w := by
          ext i; fin_cases i <;>
            simp [M', Div443.spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four, hw2, hw3] <;> ring
        have hMv : M *ᵥ (M *ᵥ v) = (2 * a) • (M *ᵥ v) + (-(a ^ 2 + b ^ 2)) • v := by
          rw [hv_Pw, hM_mul, hM_mul, hq, Matrix.mulVec_sub, Matrix.mulVec_smul, Matrix.mulVec_smul]
          ext i; simp; ring
        rw [hMv]; exact Submodule.add_mem _
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
    refine ⟨hK₀_dim, fun u hu => ?_⟩
    rw [← hK₀_eq] at hu ⊢
    obtain ⟨f, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hu
    simp only [Fin.sum_univ_two, Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.cons_val_zero,
      Matrix.cons_val_one]
    exact Submodule.add_mem _
      (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
      (Submodule.smul_mem _ _ hM2_in)
  obtain ⟨x₀, hx₀⟩ := dense_iff_inter_open.mp hS_od.2 Set.univ isOpen_univ ⟨0, trivial⟩
  have hK₀_dim : Module.finrank ℝ K₀ = 2 := (hK₀_inv x₀ hx₀.2).1
  have htop : SemidefinitePfaffianBoxClosure.invariantCoefficients T' K₀ = ⊤ := by
    obtain ⟨_, htop⟩ := SemidefinitePfaffianBoxClosure.exists_eq_top_of_open_cover
      (fun _ : Fin 1 => SemidefinitePfaffianBoxClosure.invariantCoefficients T' K₀)
      S_simple hS_od.1 ⟨x₀, hx₀.2⟩ (fun x hx => ⟨0, (hK₀_inv x hx).2⟩)
    exact htop
  exact SemidefinitePfaffianBoxClosure.hasRankLe_of_full_stabilizer T' h1' K₀ hK₀_dim htop

private theorem caseD_impossible_at_U2 (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T)
    (B : Matrix (Fin 4) (Fin 4) ℝ) (Δ : MvPolynomial (Fin 3) ℝ)
    (hB_det : B.det ≠ 0) (hB1 : leafMatrix T (B *ᵥ ![1, 0, 0, 0]) = 1)
    (hΔ_van : ∀ t : ℝ, ∀ y : Fin 3 → ℝ,
      (leafMatrix T (B *ᵥ Fin.cons t y)).det = 0 → MvPolynomial.eval y Δ = 0)
    (planes : Finset (Submodule ℝ (Fin 4 → ℝ)))
    (hplanes_cov : ∀ K : Submodule ℝ (Fin 4 → ℝ), Module.finrank ℝ K = 2 →
      (∀ v ∈ K, (leafMatrix (modeB T) v).det = 0) → K ∈ planes)
    (hdetB_sign : (∀ v : Fin 4 → ℝ, 0 ≤ MvPolynomial.eval v (detPoly (modeB T))) ∨
      (∀ v : Fin 4 → ℝ, MvPolynomial.eval v (detPoly (modeB T)) ≤ 0))
    (R₂ : Finset (Fin 4 → ℝ))
    (hR₂_prop : ∀ p ∈ R₂, p ≠ 0 ∧ (leafMatrix T p).rank ≤ 2)
    (hR₂ : ∀ x : Fin 4 → ℝ, x ≠ 0 → (leafMatrix T x).rank ≤ 2 → ∃ p ∈ R₂, ∃ c : ℝ, x = c • p)
    (B₂ : Finset (Fin 4 → ℝ))
    (hB₂ : ∀ x : Fin 4 → ℝ, x ≠ 0 → (leafMatrix (modeB T) x).rank ≤ 2 → ∃ p ∈ B₂, ∃ c : ℝ, x = c • p)
    (A₂ : Finset (Fin 4 → ℝ))
    (hA₂ : ∀ x : Fin 4 → ℝ, x ≠ 0 → (leafMatrix (modeA T) x).rank ≤ 2 → ∃ p ∈ A₂, ∃ c : ℝ, x = c • p)
    (x : Fin 4 → ℝ)
    (hx_Δ : MvPolynomial.eval (fun j : Fin 3 => (B⁻¹ *ᵥ x) j.succ) Δ ≠ 0)
    (hxPi : ∀ K ∈ planes, x ∉ SemidefinitePfaffianBoxClosure.invariantCoefficients T K)
    (hxB₂ : ∀ v ∈ B₂, (Div443.realKrylov (leafMatrix T x) v).det ≠ 0)
    (hxA₂ : ∀ u ∈ A₂, (Div443.realKrylov (leafMatrix (fun k => (T k).transpose) x) u).det ≠ 0)
    (a b c d : ℝ) (P : Matrix (Fin 4) (Fin 4) ℝ)
    (hb : 0 < b) (hd : 0 < d) (hP : P.det ≠ 0)
    (hconj : P⁻¹ * leafMatrix T x * P = Div443.spectralBlocks a b c d)
    (V' : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ))
    (hV'_def : V' = (Submodule.span ℝ (Set.range T)).map
      ({ toFun := fun X => P⁻¹ * X * P
         map_add' := fun X Y => by simp [Matrix.mul_add, Matrix.add_mul]
         map_smul' := fun r X => by simp } : Matrix (Fin 4) (Fin 4) ℝ →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ))
    (h1_V' : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ V')
    (hM'_V' : Div443.spectralBlocks a b c d ∈ V')
    (hV'_det_nn : ∀ X ∈ V', 0 ≤ X.det)
    (A' D' : Matrix (Fin 4) (Fin 4) ℝ)
    (hA'_V' : A' ∈ V') (hD'_V' : D' ∈ V')
    (hAD'_basis_li : LinearIndependent ℝ ![1, Div443.spectralBlocks a b c d, A', D'])
    (hAD'_span : Submodule.span ℝ (Set.range (![1, Div443.spectralBlocks a b c d, A', D'] :
      Fin 4 → Matrix (Fin 4) (Fin 4) ℝ)) = V')
    (α : ℝ) (τ : (Fin 4 → ℝ) → ℝ)
    (hQ_AD' : ∀ s t : ℝ, ∀ v : Fin 4 → ℝ,
      Div443.pfaffian (Div443.skewForm (Div443.quadricOmega (v 0) (v 1) (v 2) (v 3)) (s • A' + t • D')) =
        α * (s ^ 2 + t ^ 2) * τ v) : False := by
  classical
  let M := leafMatrix T x
  let M' := Div443.spectralBlocks a b c d
  let Tt : Tensor3 ℝ 4 4 4 := fun k => (T k).transpose
  have hTt_leaf (y : Fin 4 → ℝ) : leafMatrix Tt y = (leafMatrix T y).transpose := by
    simp [Tt, leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]
  have hTt_modeB : modeB Tt = modeA T := by
    funext i; ext j k; simp [Tt, modeB, modeA]
  have hPinv : P⁻¹ * P = 1 := Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)
  have hPPinv : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
  have hmem_V'_iff (X : Matrix (Fin 4) (Fin 4) ℝ) :
      X ∈ V' ↔ ∃ y : Fin 4 → ℝ, P⁻¹ * leafMatrix T y * P = X := by
    rw [hV'_def]; constructor
    · rintro ⟨Y, hY, rfl⟩
      obtain ⟨y, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hY
      exact ⟨y, rfl⟩
    · rintro ⟨y, rfl⟩
      exact ⟨leafMatrix T y, Submodule.sum_mem _ fun k _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩), rfl⟩
  have hP_unconj (Z : Matrix (Fin 4) (Fin 4) ℝ) : P * (P⁻¹ * Z * P) * P⁻¹ = Z := by
    calc P * (P⁻¹ * Z * P) * P⁻¹
        = (P * P⁻¹) * Z * (P * P⁻¹) := by simp only [Matrix.mul_assoc]
      _ = Z := by rw [hPPinv, Matrix.one_mul, Matrix.mul_one]
  -- (i) Prove betaVal A' ≠ 0 ∧ deltaVal A' ≠ 0 via singular_twoByTwo_pencil_common_kernel!
  have hβ_ne : Div443.betaVal A' ≠ 0 := by
    intro hβ0
    have hsing (s t : ℝ) : (s • Div443.cross12 A' + t • Div443.cross12 D').det = 0 := by
      have hcr : s • Div443.cross12 A' + t • Div443.cross12 D' = Div443.cross12 (s • A' + t • D') := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [Div443.cross12]
      rw [hcr]
      have hq1 := hQ_AD' s t ![1, 0, 0, 0]
      have hqA := hQ_AD' 1 0 ![1, 0, 0, 0]
      rw [Div443.pfaffian_quadricOmega_complex] at hq1 hqA
      simp [Complex.normSq_apply] at hq1 hqA
      rw [hβ0] at hqA
      have hβst : Div443.betaVal (s • A' + t • D') = 0 := by nlinarith
      simpa [Div443.betaVal] using hβst
    rcases singular_twoByTwo_pencil_common_kernel (Div443.cross12 A') (Div443.cross12 D') hsing with
      ⟨w, hw_ne, hwA, hwD⟩ | ⟨u, hu_ne, huA, huD⟩
    · -- Right kernel gives v = P *ᵥ ![0, 0, w 0, w 1] with rank(modeB T v) ≤ 2!
      let w4 : Fin 4 → ℝ := ![0, 0, w 0, w 1]
      let v : Fin 4 → ℝ := P *ᵥ w4
      have hw4_ne : w4 ≠ 0 := fun h0 => hw_ne (funext fun i => by fin_cases i <;> [exact congrFun h0 2; exact congrFun h0 3])
      have hv_ne : v ≠ 0 := fun h0 => hw4_ne (by
        have := congrArg (P⁻¹ *ᵥ ·) h0
        rwa [Matrix.mulVec_mulVec, hPinv, Matrix.one_mulVec, Matrix.mulVec_zero] at this)
      let Pi2 : Submodule ℝ (Fin 4 → ℝ) := Submodule.span ℝ (Set.range (![![0, 0, 1, 0], ![0, 0, 0, 1]] : Fin 2 → Fin 4 → ℝ))
      have hmem_Pi2 (z : Fin 4 → ℝ) (hz0 : z 0 = 0) (hz1 : z 1 = 0) : z ∈ Pi2 := by
        have hz_eq : z = z 2 • ![0, 0, 1, 0] + z 3 • ![0, 0, 0, 1] := by
          ext i; fin_cases i <;> simp [hz0, hz1]
        rw [hz_eq]; exact Submodule.add_mem _
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
      have hX_Pi2 (X : Matrix (Fin 4) (Fin 4) ℝ) (hX : X ∈ V') : X *ᵥ w4 ∈ Pi2 := by
        rw [← hAD'_span] at hX
        obtain ⟨f, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hX
        simp only [Fin.sum_univ_four, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
        refine Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _ ?_ ?_) ?_) ?_
        · exact Submodule.smul_mem _ _ (hmem_Pi2 _ (by simp [w4]) (by simp [w4]))
        · exact Submodule.smul_mem _ _ (hmem_Pi2 _
            (by simp [Div443.spectralBlocks, w4, Matrix.mulVec, dotProduct, Fin.sum_univ_four])
            (by simp [Div443.spectralBlocks, w4, Matrix.mulVec, dotProduct, Fin.sum_univ_four]))
        · exact Submodule.smul_mem _ _ (hmem_Pi2 _
            (by simpa [Div443.cross12, w4, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two] using congrFun hwA 0)
            (by simpa [Div443.cross12, w4, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two] using congrFun hwA 1))
        · exact Submodule.smul_mem _ _ (hmem_Pi2 _
            (by simpa [Div443.cross12, w4, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two] using congrFun hwD 0)
            (by simpa [Div443.cross12, w4, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two] using congrFun hwD 1))
      have hv_rk : (leafMatrix (modeB T) v).rank ≤ 2 := by
        have hle : LinearMap.range (leafMatrix (modeB T) v).mulVecLin ≤ Pi2.map P.mulVecLin := by
          rintro _ ⟨y, rfl⟩
          change leafMatrix (modeB T) v *ᵥ y ∈ _
          rw [modeB_mulVec_eq]
          refine ⟨(P⁻¹ * leafMatrix T y * P) *ᵥ w4, hX_Pi2 _ ((hmem_V'_iff _).mpr ⟨y, rfl⟩), ?_⟩
          change P *ᵥ ((P⁻¹ * leafMatrix T y * P) *ᵥ w4) = leafMatrix T y *ᵥ (P *ᵥ w4)
          rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, ← Matrix.mul_assoc, ← Matrix.mul_assoc, hPPinv, Matrix.one_mul]
        have hPi2_dim : Module.finrank ℝ Pi2 ≤ 2 :=
          (finrank_span_le_card _).trans (by
            have := Fintype.card_range_le (![![(0 : ℝ), 0, 1, 0], ![0, 0, 0, 1]] : Fin 2 → Fin 4 → ℝ)
            simp)
        exact (Submodule.finrank_mono hle).trans ((Submodule.finrank_map_le _ _).trans hPi2_dim)
      obtain ⟨vb, hvb_B₂, cv, hcv⟩ := hB₂ v hv_ne hv_rk
      have hcv_ne : cv ≠ 0 := fun h0 => hv_ne (by simp [hcv, h0])
      apply hxB₂ vb hvb_B₂
      rw [realKrylov_conj_det M P hP vb, hconj, realKrylov_spectralBlocks_det]
      have hPvb : P⁻¹ *ᵥ vb = cv⁻¹ • w4 := by
        have h1' : vb = cv⁻¹ • v := by rw [hcv, smul_smul, inv_mul_cancel₀ hcv_ne, one_smul]
        rw [h1', Matrix.mulVec_smul]; dsimp [v]; rw [Matrix.mulVec_mulVec, hPinv, Matrix.one_mulVec]
      rw [hPvb]; simp [w4]
    · -- Left kernel gives u_vec = P⁻¹ᵀ *ᵥ ![u 0, u 1, 0, 0] with rank(modeA T u_vec) ≤ 2!
      let u4 : Fin 4 → ℝ := ![u 0, u 1, 0, 0]
      let uv : Fin 4 → ℝ := P⁻¹.transpose *ᵥ u4
      have hu4_ne : u4 ≠ 0 := fun h0 => hu_ne (funext fun i => by fin_cases i <;> [exact congrFun h0 0; exact congrFun h0 1])
      have huv_ne : uv ≠ 0 := fun h0 => hu4_ne (by
        have := congrArg (P.transpose *ᵥ ·) h0
        rwa [Matrix.mulVec_mulVec, ← Matrix.transpose_mul, hPinv, Matrix.transpose_one,
          Matrix.one_mulVec, Matrix.mulVec_zero] at this)
      let Pi1 : Submodule ℝ (Fin 4 → ℝ) := Submodule.span ℝ (Set.range (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Fin 4 → ℝ))
      have hmem_Pi1 (z : Fin 4 → ℝ) (hz2 : z 2 = 0) (hz3 : z 3 = 0) : z ∈ Pi1 := by
        have hz_eq : z = z 0 • ![1, 0, 0, 0] + z 1 • ![0, 1, 0, 0] := by
          ext i; fin_cases i <;> simp [hz2, hz3]
        rw [hz_eq]; exact Submodule.add_mem _
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
      have hX_Pi1 (X : Matrix (Fin 4) (Fin 4) ℝ) (hX : X ∈ V') : X.transpose *ᵥ u4 ∈ Pi1 := by
        rw [← hAD'_span] at hX
        obtain ⟨f, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hX
        simp only [Fin.sum_univ_four, Matrix.transpose_add, Matrix.transpose_smul, Matrix.add_mulVec,
          Matrix.smul_mulVec, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
        refine Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _ ?_ ?_) ?_) ?_
        · exact Submodule.smul_mem _ _ (hmem_Pi1 _ (by simp [u4]) (by simp [u4]))
        · exact Submodule.smul_mem _ _ (hmem_Pi1 _
            (by simp [Div443.spectralBlocks, u4, Matrix.mulVec, dotProduct, Fin.sum_univ_four])
            (by simp [Div443.spectralBlocks, u4, Matrix.mulVec, dotProduct, Fin.sum_univ_four]))
        · exact Submodule.smul_mem _ _ (hmem_Pi1 _
            (by simpa [Div443.cross12, u4, Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two, mul_comm] using congrFun huA 0)
            (by simpa [Div443.cross12, u4, Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two, mul_comm] using congrFun huA 1))
        · exact Submodule.smul_mem _ _ (hmem_Pi1 _
            (by simpa [Div443.cross12, u4, Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two, mul_comm] using congrFun huD 0)
            (by simpa [Div443.cross12, u4, Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two, mul_comm] using congrFun huD 1))
      have huv_rk : (leafMatrix (modeA T) uv).rank ≤ 2 := by
        have hle : LinearMap.range (leafMatrix (modeA T) uv).mulVecLin ≤ Pi1.map P⁻¹.transpose.mulVecLin := by
          rintro _ ⟨y, rfl⟩
          change leafMatrix (modeA T) uv *ᵥ y ∈ _
          rw [← hTt_modeB, modeB_mulVec_eq, hTt_leaf]
          refine ⟨(P⁻¹ * leafMatrix T y * P).transpose *ᵥ u4, hX_Pi1 _ ((hmem_V'_iff _).mpr ⟨y, rfl⟩), ?_⟩
          change P⁻¹.transpose *ᵥ ((P⁻¹ * leafMatrix T y * P).transpose *ᵥ u4) =
            (leafMatrix T y).transpose *ᵥ (P⁻¹.transpose *ᵥ u4)
          rw [Matrix.transpose_mul, Matrix.transpose_mul, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec,
            ← Matrix.mul_assoc, ← Matrix.mul_assoc, ← Matrix.transpose_mul,
            hPPinv, Matrix.transpose_one, Matrix.one_mul]
        have hPi1_dim : Module.finrank ℝ Pi1 ≤ 2 :=
          (finrank_span_le_card _).trans (by
            have := Fintype.card_range_le (![![(1 : ℝ), 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Fin 4 → ℝ)
            simp)
        exact (Submodule.finrank_mono hle).trans ((Submodule.finrank_map_le _ _).trans hPi1_dim)
      obtain ⟨ua, hua_A₂, cu, hcu⟩ := hA₂ uv huv_ne huv_rk
      have hcu_ne : cu ≠ 0 := fun h0 => huv_ne (by simp [hcu, h0])
      apply hxA₂ ua hua_A₂
      let Jf : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![1, -1, 1, -1]
      have hJf2 : Jf * Jf = 1 := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [Jf, Matrix.mul_apply, Fin.sum_univ_four]
      have hJf_det : Jf.det = 1 := by simp [Jf, Matrix.det_diagonal, Fin.prod_univ_four]
      let Q : Matrix (Fin 4) (Fin 4) ℝ := P⁻¹.transpose * Jf
      have hPinv_det : P⁻¹.det ≠ 0 := by rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hP
      have hQ_det : Q.det ≠ 0 := by
        dsimp [Q]; rw [Matrix.det_mul, Matrix.det_transpose, hJf_det, mul_one]; exact hPinv_det
      have hQ_inv : Q⁻¹ = Jf * P.transpose := by
        apply Matrix.inv_eq_left_inv
        dsimp [Q]; rw [Matrix.mul_assoc, ← Matrix.mul_assoc P.transpose P⁻¹.transpose,
          ← Matrix.transpose_mul, hPinv, Matrix.transpose_one, Matrix.one_mul, hJf2]
      have hQconj : Q⁻¹ * leafMatrix Tt x * Q = M' := by
        rw [hQ_inv, hTt_leaf]
        have htr : P.transpose * (leafMatrix T x).transpose * P⁻¹.transpose = M'.transpose := by
          dsimp only [M']; rw [← hconj, Matrix.transpose_mul, Matrix.transpose_mul, Matrix.mul_assoc]
        calc Jf * P.transpose * (leafMatrix T x).transpose * (P⁻¹.transpose * Jf)
            = Jf * (P.transpose * (leafMatrix T x).transpose * P⁻¹.transpose) * Jf := by simp only [Matrix.mul_assoc]
          _ = Jf * M'.transpose * Jf := by rw [htr]
          _ = M' := by
              ext i j; fin_cases i <;> fin_cases j <;>
                simp [Jf, M', Div443.spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four]
      rw [realKrylov_conj_det (leafMatrix Tt x) Q hQ_det ua, hQconj, realKrylov_spectralBlocks_det]
      have hQua : Q⁻¹ *ᵥ ua = cu⁻¹ • (Jf *ᵥ u4) := by
        have h1' : ua = cu⁻¹ • uv := by rw [hcu, smul_smul, inv_mul_cancel₀ hcu_ne, one_smul]
        rw [h1', Matrix.mulVec_smul, hQ_inv]; dsimp [uv]
        rw [Matrix.mulVec_mulVec, Matrix.mul_assoc, ← Matrix.transpose_mul, hPinv,
          Matrix.transpose_one, Matrix.mul_one]
      rw [hQua]; simp [Jf, u4, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  have hδ_ne : Div443.deltaVal A' ≠ 0 := by
    intro hδ0
    have hsing (s t : ℝ) : (s • Div443.cross21 A' + t • Div443.cross21 D').det = 0 := by
      have hcr : s • Div443.cross21 A' + t • Div443.cross21 D' = Div443.cross21 (s • A' + t • D') := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [Div443.cross21]
      rw [hcr]
      have hq1 := hQ_AD' s t ![0, 0, 1, 0]
      have hqA := hQ_AD' 1 0 ![0, 0, 1, 0]
      rw [Div443.pfaffian_quadricOmega_complex] at hq1 hqA
      simp [Complex.normSq_apply] at hq1 hqA
      rw [hδ0] at hqA
      have hδst : Div443.deltaVal (s • A' + t • D') = 0 := by nlinarith
      simpa [Div443.deltaVal] using hδst
    rcases singular_twoByTwo_pencil_common_kernel (Div443.cross21 A') (Div443.cross21 D') hsing with
      ⟨w, hw_ne, hwA, hwD⟩ | ⟨u, hu_ne, huA, huD⟩
    · let w4 : Fin 4 → ℝ := ![w 0, w 1, 0, 0]
      let v : Fin 4 → ℝ := P *ᵥ w4
      have hw4_ne : w4 ≠ 0 := fun h0 => hw_ne (funext fun i => by fin_cases i <;> [exact congrFun h0 0; exact congrFun h0 1])
      have hv_ne : v ≠ 0 := fun h0 => hw4_ne (by
        have := congrArg (P⁻¹ *ᵥ ·) h0
        rwa [Matrix.mulVec_mulVec, hPinv, Matrix.one_mulVec, Matrix.mulVec_zero] at this)
      let Pi1 : Submodule ℝ (Fin 4 → ℝ) := Submodule.span ℝ (Set.range (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Fin 4 → ℝ))
      have hmem_Pi1 (z : Fin 4 → ℝ) (hz2 : z 2 = 0) (hz3 : z 3 = 0) : z ∈ Pi1 := by
        have hz_eq : z = z 0 • ![1, 0, 0, 0] + z 1 • ![0, 1, 0, 0] := by
          ext i; fin_cases i <;> simp [hz2, hz3]
        rw [hz_eq]; exact Submodule.add_mem _
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
      have hX_Pi1 (X : Matrix (Fin 4) (Fin 4) ℝ) (hX : X ∈ V') : X *ᵥ w4 ∈ Pi1 := by
        rw [← hAD'_span] at hX
        obtain ⟨f, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hX
        simp only [Fin.sum_univ_four, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
        refine Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _ ?_ ?_) ?_) ?_
        · exact Submodule.smul_mem _ _ (hmem_Pi1 _ (by simp [w4]) (by simp [w4]))
        · exact Submodule.smul_mem _ _ (hmem_Pi1 _
            (by simp [Div443.spectralBlocks, w4, Matrix.mulVec, dotProduct, Fin.sum_univ_four])
            (by simp [Div443.spectralBlocks, w4, Matrix.mulVec, dotProduct, Fin.sum_univ_four]))
        · exact Submodule.smul_mem _ _ (hmem_Pi1 _
            (by simpa [Div443.cross21, w4, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two] using congrFun hwA 0)
            (by simpa [Div443.cross21, w4, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two] using congrFun hwA 1))
        · exact Submodule.smul_mem _ _ (hmem_Pi1 _
            (by simpa [Div443.cross21, w4, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two] using congrFun hwD 0)
            (by simpa [Div443.cross21, w4, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two] using congrFun hwD 1))
      have hv_rk : (leafMatrix (modeB T) v).rank ≤ 2 := by
        have hle : LinearMap.range (leafMatrix (modeB T) v).mulVecLin ≤ Pi1.map P.mulVecLin := by
          rintro _ ⟨y, rfl⟩
          change leafMatrix (modeB T) v *ᵥ y ∈ _
          rw [modeB_mulVec_eq]
          refine ⟨(P⁻¹ * leafMatrix T y * P) *ᵥ w4, hX_Pi1 _ ((hmem_V'_iff _).mpr ⟨y, rfl⟩), ?_⟩
          change P *ᵥ ((P⁻¹ * leafMatrix T y * P) *ᵥ w4) = leafMatrix T y *ᵥ (P *ᵥ w4)
          rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, ← Matrix.mul_assoc, ← Matrix.mul_assoc, hPPinv, Matrix.one_mul]
        have hPi1_dim : Module.finrank ℝ Pi1 ≤ 2 :=
          (finrank_span_le_card _).trans (by
            have := Fintype.card_range_le (![![(1 : ℝ), 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Fin 4 → ℝ)
            simp)
        exact (Submodule.finrank_mono hle).trans ((Submodule.finrank_map_le _ _).trans hPi1_dim)
      obtain ⟨vb, hvb_B₂, cv, hcv⟩ := hB₂ v hv_ne hv_rk
      have hcv_ne : cv ≠ 0 := fun h0 => hv_ne (by simp [hcv, h0])
      apply hxB₂ vb hvb_B₂
      rw [realKrylov_conj_det M P hP vb, hconj, realKrylov_spectralBlocks_det]
      have hPvb : P⁻¹ *ᵥ vb = cv⁻¹ • w4 := by
        have h1' : vb = cv⁻¹ • v := by rw [hcv, smul_smul, inv_mul_cancel₀ hcv_ne, one_smul]
        rw [h1', Matrix.mulVec_smul]; dsimp [v]; rw [Matrix.mulVec_mulVec, hPinv, Matrix.one_mulVec]
      rw [hPvb]; simp [w4]
    · let u4 : Fin 4 → ℝ := ![0, 0, u 0, u 1]
      let uv : Fin 4 → ℝ := P⁻¹.transpose *ᵥ u4
      have hu4_ne : u4 ≠ 0 := fun h0 => hu_ne (funext fun i => by fin_cases i <;> [exact congrFun h0 2; exact congrFun h0 3])
      have huv_ne : uv ≠ 0 := fun h0 => hu4_ne (by
        have := congrArg (P.transpose *ᵥ ·) h0
        rwa [Matrix.mulVec_mulVec, ← Matrix.transpose_mul, hPinv, Matrix.transpose_one,
          Matrix.one_mulVec, Matrix.mulVec_zero] at this)
      let Pi2 : Submodule ℝ (Fin 4 → ℝ) := Submodule.span ℝ (Set.range (![![0, 0, 1, 0], ![0, 0, 0, 1]] : Fin 2 → Fin 4 → ℝ))
      have hmem_Pi2 (z : Fin 4 → ℝ) (hz0 : z 0 = 0) (hz1 : z 1 = 0) : z ∈ Pi2 := by
        have hz_eq : z = z 2 • ![0, 0, 1, 0] + z 3 • ![0, 0, 0, 1] := by
          ext i; fin_cases i <;> simp [hz0, hz1]
        rw [hz_eq]; exact Submodule.add_mem _
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
          (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
      have hX_Pi2 (X : Matrix (Fin 4) (Fin 4) ℝ) (hX : X ∈ V') : X.transpose *ᵥ u4 ∈ Pi2 := by
        rw [← hAD'_span] at hX
        obtain ⟨f, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hX
        simp only [Fin.sum_univ_four, Matrix.transpose_add, Matrix.transpose_smul, Matrix.add_mulVec,
          Matrix.smul_mulVec, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
        refine Submodule.add_mem _ (Submodule.add_mem _ (Submodule.add_mem _ ?_ ?_) ?_) ?_
        · exact Submodule.smul_mem _ _ (hmem_Pi2 _ (by simp [u4]) (by simp [u4]))
        · exact Submodule.smul_mem _ _ (hmem_Pi2 _
            (by simp [Div443.spectralBlocks, u4, Matrix.mulVec, dotProduct, Fin.sum_univ_four])
            (by simp [Div443.spectralBlocks, u4, Matrix.mulVec, dotProduct, Fin.sum_univ_four]))
        · exact Submodule.smul_mem _ _ (hmem_Pi2 _
            (by simpa [Div443.cross21, u4, Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two, mul_comm] using congrFun huA 0)
            (by simpa [Div443.cross21, u4, Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two, mul_comm] using congrFun huA 1))
        · exact Submodule.smul_mem _ _ (hmem_Pi2 _
            (by simpa [Div443.cross21, u4, Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two, mul_comm] using congrFun huD 0)
            (by simpa [Div443.cross21, u4, Matrix.mulVec, Matrix.vecMul, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two, mul_comm] using congrFun huD 1))
      have huv_rk : (leafMatrix (modeA T) uv).rank ≤ 2 := by
        have hle : LinearMap.range (leafMatrix (modeA T) uv).mulVecLin ≤ Pi2.map P⁻¹.transpose.mulVecLin := by
          rintro _ ⟨y, rfl⟩
          change leafMatrix (modeA T) uv *ᵥ y ∈ _
          rw [← hTt_modeB, modeB_mulVec_eq, hTt_leaf]
          refine ⟨(P⁻¹ * leafMatrix T y * P).transpose *ᵥ u4, hX_Pi2 _ ((hmem_V'_iff _).mpr ⟨y, rfl⟩), ?_⟩
          change P⁻¹.transpose *ᵥ ((P⁻¹ * leafMatrix T y * P).transpose *ᵥ u4) =
            (leafMatrix T y).transpose *ᵥ (P⁻¹.transpose *ᵥ u4)
          rw [Matrix.transpose_mul, Matrix.transpose_mul, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec,
            ← Matrix.mul_assoc, ← Matrix.mul_assoc, ← Matrix.transpose_mul,
            hPPinv, Matrix.transpose_one, Matrix.one_mul]
        have hPi2_dim : Module.finrank ℝ Pi2 ≤ 2 :=
          (finrank_span_le_card _).trans (by
            have := Fintype.card_range_le (![![(0 : ℝ), 0, 1, 0], ![0, 0, 0, 1]] : Fin 2 → Fin 4 → ℝ)
            simp)
        exact (Submodule.finrank_mono hle).trans ((Submodule.finrank_map_le _ _).trans hPi2_dim)
      obtain ⟨ua, hua_A₂, cu, hcu⟩ := hA₂ uv huv_ne huv_rk
      have hcu_ne : cu ≠ 0 := fun h0 => huv_ne (by simp [hcu, h0])
      apply hxA₂ ua hua_A₂
      let Jf : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![1, -1, 1, -1]
      have hJf2 : Jf * Jf = 1 := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [Jf, Matrix.mul_apply, Fin.sum_univ_four]
      have hJf_det : Jf.det = 1 := by simp [Jf, Matrix.det_diagonal, Fin.prod_univ_four]
      let Q : Matrix (Fin 4) (Fin 4) ℝ := P⁻¹.transpose * Jf
      have hPinv_det : P⁻¹.det ≠ 0 := by rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hP
      have hQ_det : Q.det ≠ 0 := by
        dsimp [Q]; rw [Matrix.det_mul, Matrix.det_transpose, hJf_det, mul_one]; exact hPinv_det
      have hQ_inv : Q⁻¹ = Jf * P.transpose := by
        apply Matrix.inv_eq_left_inv
        dsimp [Q]; rw [Matrix.mul_assoc, ← Matrix.mul_assoc P.transpose P⁻¹.transpose,
          ← Matrix.transpose_mul, hPinv, Matrix.transpose_one, Matrix.one_mul, hJf2]
      have hQconj : Q⁻¹ * leafMatrix Tt x * Q = M' := by
        rw [hQ_inv, hTt_leaf]
        have htr : P.transpose * (leafMatrix T x).transpose * P⁻¹.transpose = M'.transpose := by
          dsimp only [M']; rw [← hconj, Matrix.transpose_mul, Matrix.transpose_mul, Matrix.mul_assoc]
        calc Jf * P.transpose * (leafMatrix T x).transpose * (P⁻¹.transpose * Jf)
            = Jf * (P.transpose * (leafMatrix T x).transpose * P⁻¹.transpose) * Jf := by simp only [Matrix.mul_assoc]
          _ = Jf * M'.transpose * Jf := by rw [htr]
          _ = M' := by
              ext i j; fin_cases i <;> fin_cases j <;>
                simp [Jf, M', Div443.spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four]
      rw [realKrylov_conj_det (leafMatrix Tt x) Q hQ_det ua, hQconj, realKrylov_spectralBlocks_det]
      have hQua : Q⁻¹ *ᵥ ua = cu⁻¹ • (Jf *ᵥ u4) := by
        have h1' : ua = cu⁻¹ • uv := by rw [hcu, smul_smul, inv_mul_cancel₀ hcu_ne, one_smul]
        rw [h1', Matrix.mulVec_smul, hQ_inv]; dsimp [uv]
        rw [Matrix.mulVec_mulVec, Matrix.mul_assoc, ← Matrix.transpose_mul, hPinv,
          Matrix.transpose_one, Matrix.mul_one]
      rw [hQua]; simp [Jf, u4, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  -- (ii) Pick θ₀ avoiding all rank-≤-2 slices R₂, giving HasFiniteRank3SingularLocus M' A_{θ₀}!
  have hcoord_p (p : Fin 4 → ℝ) : ∃ f : Fin 4 → ℝ,
      P⁻¹ * leafMatrix T p * P = f 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + f 1 • M' + f 2 • A' + f 3 • D' := by
    have hmem : P⁻¹ * leafMatrix T p * P ∈ V' := (hmem_V'_iff _).mpr ⟨p, rfl⟩
    rw [← hAD'_span] at hmem
    obtain ⟨f, hf⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hmem
    exact ⟨f, by simpa [Fin.sum_univ_four, add_assoc] using hf.symm⟩
  choose fp hfp using hcoord_p
  let t₀ : ℝ := 1 + ∑ p ∈ R₂, |fp p 3 / fp p 2|
  let r₀ : ℝ := Real.sqrt (1 + t₀ ^ 2)
  have hr₀_pos : 0 < r₀ := Real.sqrt_pos.mpr (by positivity)
  have hr₀_sq : r₀ ^ 2 = 1 + t₀ ^ 2 := Real.sq_sqrt (by positivity)
  let z₀ : ℂ := ((1 / r₀ : ℝ) : ℂ) + ((t₀ / r₀ : ℝ) : ℂ) * Complex.I
  have hz₀_norm : ‖z₀‖ = 1 := by
    rw [Complex.norm_eq_sqrt_sq_add_sq]
    have h1' : (1 / r₀) ^ 2 + (t₀ / r₀) ^ 2 = 1 := by
      calc (1 / r₀) ^ 2 + (t₀ / r₀) ^ 2 = (1 + t₀ ^ 2) / r₀ ^ 2 := by ring
        _ = r₀ ^ 2 / r₀ ^ 2 := by rw [hr₀_sq]
        _ = 1 := div_self (pow_ne_zero 2 hr₀_pos.ne')
    simp only [z₀, Complex.add_re, Complex.add_im, Complex.mul_re, Complex.mul_im,
      Complex.ofReal_re, Complex.ofReal_im, Complex.I_re, Complex.I_im, mul_zero, sub_zero,
      mul_one, add_zero, zero_add, h1', Real.sqrt_one]
  let θ₀ : ℝ := Complex.arg z₀
  have hcos_eq : Real.cos θ₀ = 1 / r₀ := by
    have := Complex.cos_arg (show z₀ ≠ 0 by intro h0; rw [h0, norm_zero] at hz₀_norm; norm_num at hz₀_norm)
    rw [hz₀_norm, div_one] at this; simpa [θ₀, z₀] using this
  have hsin_eq : Real.sin θ₀ = t₀ / r₀ := by
    have := Complex.sin_arg z₀
    rw [hz₀_norm, div_one] at this; simpa [θ₀, z₀] using this
  have hcos_pos : 0 < Real.cos θ₀ := by rw [hcos_eq]; positivity
  have htan_eq : Real.sin θ₀ / Real.cos θ₀ = t₀ := by
    rw [hsin_eq, hcos_eq]; field_simp [hr₀_pos.ne']
  let A₀ : Matrix (Fin 4) (Fin 4) ℝ := Real.cos θ₀ • A' + Real.sin θ₀ • D'
  let D₀ : Matrix (Fin 4) (Fin 4) ℝ := -Real.sin θ₀ • A' + Real.cos θ₀ • D'
  have hA₀_V' : A₀ ∈ V' := Submodule.add_mem _ (Submodule.smul_mem _ _ hA'_V') (Submodule.smul_mem _ _ hD'_V')
  have hno_rk2_A₀ (cv : Fin 3 → ℝ) (hc : cv ≠ 0) :
      ¬ (cv 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + cv 1 • M' + cv 2 • A₀).rank ≤ 2 := by
    intro hrk2
    have hmem : cv 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + cv 1 • M' + cv 2 • A₀ ∈ V' :=
      Submodule.add_mem _ (Submodule.add_mem _ (Submodule.smul_mem _ _ h1_V')
        (Submodule.smul_mem _ _ hM'_V')) (Submodule.smul_mem _ _ hA₀_V')
    obtain ⟨y, hy_conj⟩ := (hmem_V'_iff _).mp hmem
    have hy_ne : y ≠ 0 := fun h0 => hc (by
      rw [h0, show leafMatrix T 0 = 0 by simp [leafMatrix], Matrix.mul_zero, Matrix.zero_mul] at hy_conj
      have hsum : ∑ i : Fin 4, (![cv 0, cv 1, cv 2 * Real.cos θ₀, cv 2 * Real.sin θ₀] : Fin 4 → ℝ) i •
          (![(1 : Matrix (Fin 4) (Fin 4) ℝ), M', A', D'] : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ) i = 0 := by
        simpa [Fin.sum_univ_four, A₀, smul_add, smul_smul, add_assoc] using hy_conj.symm
      have hdep := Fintype.linearIndependent_iff.mp hAD'_basis_li _ hsum
      have hc2 : cv 2 = 0 := (mul_eq_zero.mp (hdep 2)).resolve_right hcos_pos.ne'
      ext i; fin_cases i <;> [exact hdep 0; exact hdep 1; exact hc2])
    have hy_rk2 : (leafMatrix T y).rank ≤ 2 := by
      rw [← hP_unconj (leafMatrix T y), hy_conj]
      exact (Matrix.rank_mul_le_left _ _).trans ((Matrix.rank_mul_le_right _ _).trans hrk2)
    obtain ⟨p, hpR₂, cy, hcy⟩ := hR₂ y hy_ne hy_rk2
    have hcy_ne : cy ≠ 0 := fun h0 => hy_ne (by simp [hcy, h0])
    have hcomb : cy • (fp p 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + fp p 1 • M' + fp p 2 • A' + fp p 3 • D') =
        cv 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + cv 1 • M' + (cv 2 * Real.cos θ₀) • A' + (cv 2 * Real.sin θ₀) • D' := by
      rw [← hfp p]
      have hsc : cy • (P⁻¹ * leafMatrix T p * P) = P⁻¹ * leafMatrix T (cy • p) * P := by
        rw [leaf_smul]; simp only [Matrix.mul_smul, Matrix.smul_mul]
      rw [hsc, ← hcy, hy_conj]
      dsimp [A₀]; ext i j; simp [smul_eq_mul]; ring
    have hdep := Fintype.linearIndependent_iff.mp hAD'_basis_li
      ![cy * fp p 0 - cv 0, cy * fp p 1 - cv 1, cy * fp p 2 - cv 2 * Real.cos θ₀, cy * fp p 3 - cv 2 * Real.sin θ₀] (by
        rw [Fin.sum_univ_four]; ext i j
        have hij := congrFun (congrFun hcomb i) j; simp [smul_eq_mul] at hij ⊢; linarith)
    have h2 : cy * fp p 2 = cv 2 * Real.cos θ₀ := sub_eq_zero.mp (hdep 2)
    have h3 : cy * fp p 3 = cv 2 * Real.sin θ₀ := sub_eq_zero.mp (hdep 3)
    have hfp23_ne : fp p 2 ≠ 0 ∨ fp p 3 ≠ 0 := by
      by_contra! h0
      have hp_rk2 := (hR₂_prop p hpR₂).2
      have hp_ne := (hR₂_prop p hpR₂).1
      have hdet0 : (P⁻¹ * leafMatrix T p * P).det = 0 := by
        have hrk' : (P⁻¹ * leafMatrix T p * P).rank ≤ 2 :=
          (Matrix.rank_mul_le_left _ _).trans ((Matrix.rank_mul_le_right _ _).trans hp_rk2)
        by_contra hd0
        have h4 := Matrix.rank_of_det_ne_zero hd0
        rw [Fintype.card_fin] at h4; omega
      rw [hfp p, h0.1, h0.2, zero_smul, zero_smul, add_zero, add_zero] at hdet0
      have hdet' : (fp p 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + fp p 1 • M').det =
          ((fp p 0 + fp p 1 * a) ^ 2 + (fp p 1 * b) ^ 2) * ((fp p 0 + fp p 1 * c) ^ 2 + (fp p 1 * d) ^ 2) := by
        rw [Matrix.det_succ_row_zero]
        simp [M', Div443.spectralBlocks, Fin.sum_univ_succ, Matrix.det_fin_three,
          Matrix.submatrix_apply, Fin.succAbove, Matrix.one_apply]; ring
      rw [hdet'] at hdet0
      have h01 : fp p 0 = 0 ∧ fp p 1 = 0 := by
        rcases mul_eq_zero.mp hdet0 with hq1 | hq2
        · have h1' : fp p 1 = 0 := (mul_eq_zero.mp (by nlinarith [sq_nonneg (fp p 0 + fp p 1 * a), sq_nonneg (fp p 1 * b)])).resolve_right hb.ne'
          exact ⟨by rw [h1', zero_mul, add_zero] at hq1; nlinarith [sq_nonneg (fp p 0)], h1'⟩
        · have h1' : fp p 1 = 0 := (mul_eq_zero.mp (by nlinarith [sq_nonneg (fp p 0 + fp p 1 * c), sq_nonneg (fp p 1 * d)])).resolve_right hd.ne'
          exact ⟨by rw [h1', zero_mul, add_zero] at hq2; nlinarith [sq_nonneg (fp p 0)], h1'⟩
      have hp0 : leafMatrix T p = 0 := by
        have h1' := hfp p; rw [h01.1, h01.2, h0.1, h0.2] at h1'; simp at h1'
        rw [← hP_unconj (leafMatrix T p), h1', Matrix.mul_zero, Matrix.zero_mul]
      exact SemidefinitePfaffianBoxClosure.leaf_ne_zero T hnd p hp_ne hp0
    have hcross : fp p 2 * Real.sin θ₀ = fp p 3 * Real.cos θ₀ := by
      have h1' : cy * (fp p 2 * Real.sin θ₀) = cy * (fp p 3 * Real.cos θ₀) := by
        linear_combination Real.sin θ₀ * h2 - Real.cos θ₀ * h3
      exact mul_left_cancel₀ hcy_ne h1'
    by_cases hfp2 : fp p 2 = 0
    · have hfp3 : fp p 3 ≠ 0 := hfp23_ne.resolve_left (not_not.mpr hfp2)
      rw [hfp2, zero_mul] at hcross; exact mul_ne_zero hfp3 hcos_pos.ne' hcross.symm
    · have ht_eq : t₀ = fp p 3 / fp p 2 := by
        rw [← htan_eq, div_eq_div_iff hcos_pos.ne' hfp2]; linarith
      have hle : |fp p 3 / fp p 2| ≤ ∑ q ∈ R₂, |fp q 3 / fp q 2| :=
        Finset.single_le_sum (f := fun q => |fp q 3 / fp q 2|) (fun _ _ => abs_nonneg _) hpR₂
      linarith [le_abs_self (fp p 3 / fp p 2)]
  -- Finite singular locus of span(1, M', A₀) via finite_projective_zeros_of_elim_ne_zero!
  obtain ⟨A₀_vec, hA₀_eq⟩ := (hmem_V'_iff A₀).mp hA₀_V'
  have hfin_zeros : Div443.HasFiniteRank3SingularLocus M' A₀ := by
    have hS_fin : ∃ S : Finset (Fin 3 → ℝ), ∀ cv : Fin 3 → ℝ, cv ≠ 0 →
        (cv 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + cv 1 • M' + cv 2 • A₀).det = 0 →
        ∃ p ∈ S, ∃ t : ℝ, cv = t • p := by
      have hxeq : B *ᵥ Fin.cons ((B⁻¹ *ᵥ x) 0) (fun j : Fin 3 => (B⁻¹ *ᵥ x) j.succ) = x := by
        have hc : Fin.cons ((B⁻¹ *ᵥ x) 0) (fun j : Fin 3 => (B⁻¹ *ᵥ x) j.succ) = B⁻¹ *ᵥ x := by
          ext i; refine Fin.cases rfl (fun _ => rfl) i
        rw [hc, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv B (isUnit_iff_ne_zero.mpr hB_det), Matrix.one_mulVec]
      obtain ⟨S, hS⟩ := finite_projective_zeros_of_elim_ne_zero T B hB_det hB1 Δ hΔ_van
        ((B⁻¹ *ᵥ x) 0) (fun j : Fin 3 => (B⁻¹ *ᵥ x) j.succ) hx_Δ A₀_vec
      refine ⟨S, fun cv hc hdet0 => hS cv hc ?_⟩
      rw [hxeq]
      have hcdet : (cv 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + cv 1 • M' + cv 2 • A₀).det =
          (cv 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + cv 1 • leafMatrix T x + cv 2 • leafMatrix T A₀_vec).det := by
        have hmat : cv 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + cv 1 • M' + cv 2 • A₀ =
            P⁻¹ * (cv 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + cv 1 • leafMatrix T x + cv 2 • leafMatrix T A₀_vec) * P := by
          dsimp only [M']; rw [← hconj, ← hA₀_eq]
          simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one, hPinv]
        rw [hmat, Matrix.det_mul, Matrix.det_mul, mul_right_comm, ← Matrix.det_mul, hPinv,
          Matrix.det_one, one_mul]
      rw [← hcdet]; exact hdet0
    refine ⟨hS_fin, fun cv hc hdet0 => ?_⟩
    have hle3 := matrix_rank_le_of_det_eq_zero _ hdet0
    have hgt2 := hno_rk2_A₀ cv hc
    omega
  have hβA₀_eq : Div443.betaVal A₀ = Div443.betaVal A' := by
    have h1' := hQ_AD' (Real.cos θ₀) (Real.sin θ₀) ![1, 0, 0, 0]
    have h2' := hQ_AD' 1 0 ![1, 0, 0, 0]
    rw [Div443.pfaffian_quadricOmega_complex] at h1' h2'
    simp [Complex.normSq_apply] at h1' h2'
    dsimp [A₀]; linarith
  have hδA₀_eq : Div443.deltaVal A₀ = Div443.deltaVal A' := by
    have h1' := hQ_AD' (Real.cos θ₀) (Real.sin θ₀) ![0, 0, 1, 0]
    have h2' := hQ_AD' 1 0 ![0, 0, 1, 0]
    rw [Div443.pfaffian_quadricOmega_complex] at h1' h2'
    simp [Complex.normSq_apply] at h1' h2'
    dsimp [A₀]; linarith
  have hF1 := Div443.finite_rank3_cross_det_neg a b c d hb hd A₀ hfin_zeros
    (by intro h; apply hβ_ne; rw [← hβA₀_eq]; unfold Div443.betaVal; linarith)
    (by intro h; apply hδ_ne; rw [← hδA₀_eq]; unfold Div443.deltaVal; linarith)
  have hβ₀_pos : 0 < Div443.betaVal A₀ := by unfold Div443.betaVal; linarith [hF1.1]
  have hδ₀_pos : 0 < Div443.deltaVal A₀ := by unfold Div443.deltaVal; linarith [hF1.2]
  -- (iii) Prove (F2): 0 < frakBC A₀ D₀ * frakDC A₀ D₀ via constant sign of orientDetC and x ∉ planes!
  have hex_C : ∃ C_mat : Matrix (Fin 4) (Fin 4) ℝ, C_mat.det ≠ 0 ∧
      ∀ w : Fin 4 → ℝ, orientDetC M' A' D' w = P⁻¹.det * C_mat.det * (leafMatrix (modeB T) (P *ᵥ w)).det := by
    have hcol (j : Fin 4) : ∃ c_j : Fin 4 → ℝ,
        P⁻¹ * leafMatrix T c_j * P = (![(1 : Matrix (Fin 4) (Fin 4) ℝ), M', A', D'] : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ) j := by
      have hj : (![(1 : Matrix (Fin 4) (Fin 4) ℝ), M', A', D'] : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ) j ∈ V' := by
        fin_cases j <;> assumption
      exact (hmem_V'_iff _).mp hj
    choose c_col hc_col using hcol
    let C_mat : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun k j => c_col j k
    have hC_det : C_mat.det ≠ 0 := by
      intro h0
      obtain ⟨f, hf_ne, hf_ker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
      have hsum_vec : ∑ j : Fin 4, f j • c_col j = 0 := by
        ext k; simpa [C_mat, Matrix.mulVec, dotProduct, mul_comm] using congrFun hf_ker k
      have hsum_mat : ∑ j : Fin 4, f j • (![(1 : Matrix (Fin 4) (Fin 4) ℝ), M', A', D'] : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ) j = 0 := by
        calc ∑ j : Fin 4, f j • (![1, M', A', D'] : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ) j
            = ∑ j : Fin 4, f j • (P⁻¹ * leafMatrix T (c_col j) * P) := by simp_rw [hc_col]
          _ = P⁻¹ * (∑ j : Fin 4, f j • leafMatrix T (c_col j)) * P := by
              simp [Matrix.mul_sum, Matrix.sum_mul]
          _ = P⁻¹ * leafMatrix T (∑ j : Fin 4, f j • c_col j) * P := by
              congr 2; ext r s
              simp only [leafMatrix, Matrix.sum_apply, Matrix.smul_apply, Finset.sum_apply,
                Pi.smul_apply, smul_eq_mul, Finset.sum_mul, Finset.mul_sum]
              rw [Finset.sum_comm]
              refine Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
          _ = 0 := by rw [hsum_vec, show leafMatrix T 0 = 0 by simp [leafMatrix], Matrix.mul_zero, Matrix.zero_mul]
      exact hf_ne (funext (Fintype.linearIndependent_iff.mp hAD'_basis_li f hsum_mat))
    refine ⟨C_mat, hC_det, fun w => ?_⟩
    have hmat : (Matrix.of fun i j => (![w, M' *ᵥ w, A' *ᵥ w, D' *ᵥ w] : Fin 4 → Fin 4 → ℝ) j i) =
        P⁻¹ * leafMatrix (modeB T) (P *ᵥ w) * C_mat := by
      ext i j
      have hcol_j : (![w, M' *ᵥ w, A' *ᵥ w, D' *ᵥ w] : Fin 4 → Fin 4 → ℝ) j =
          (![(1 : Matrix (Fin 4) (Fin 4) ℝ), M', A', D'] : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ) j *ᵥ w := by
        fin_cases j <;> simp
      rw [Matrix.of_apply, hcol_j, ← hc_col j]
      have hlhs : ((P⁻¹ * leafMatrix T (c_col j) * P) *ᵥ w) i =
          (P⁻¹ *ᵥ (leafMatrix (modeB T) (P *ᵥ w) *ᵥ c_col j)) i := by
        rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, modeB_mulVec_eq]
      rw [hlhs]
      simp only [Matrix.mul_apply, Matrix.mulVec, dotProduct, C_mat, Matrix.of_apply,
        Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
    dsimp only [orientDetC]
    rw [hmat, Matrix.det_mul, Matrix.det_mul]; ring
  obtain ⟨C_mat, hC_det, horient_eq⟩ := hex_C
  have hPinv_det : P⁻¹.det ≠ 0 := by rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hP
  have hconst_ne : P⁻¹.det * C_mat.det ≠ 0 := mul_ne_zero hPinv_det hC_det
  have horient_sign : (∀ w, 0 ≤ orientDetC M' A' D' w) ∨ (∀ w, orientDetC M' A' D' w ≤ 0) := by
    rcases hdetB_sign with hpos | hneg
    · rcases lt_or_gt_of_ne hconst_ne with hcn | hcp
      · right; intro w; rw [horient_eq, ← eval_detPoly]; exact mul_nonpos_of_nonpos_of_nonneg hcn.le (hpos _)
      · left; intro w; rw [horient_eq, ← eval_detPoly]; exact mul_nonneg hcp.le (hpos _)
    · rcases lt_or_gt_of_ne hconst_ne with hcn | hcp
      · left; intro w; rw [horient_eq, ← eval_detPoly]; exact mul_nonneg_of_nonpos_of_nonpos hcn.le (hneg _)
      · right; intro w; rw [horient_eq, ← eval_detPoly]; exact mul_nonpos_of_nonneg_of_nonpos hcp.le (hneg _)
  -- Neither K₁ = P(Pi1) nor K₂ = P(Pi2) is in `planes`, so det₂ is nonzero at some unit vector in each!
  let Pi1 : Submodule ℝ (Fin 4 → ℝ) := Submodule.span ℝ (Set.range (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Fin 4 → ℝ))
  let Pi2 : Submodule ℝ (Fin 4 → ℝ) := Submodule.span ℝ (Set.range (![![0, 0, 1, 0], ![0, 0, 0, 1]] : Fin 2 → Fin 4 → ℝ))
  have hP_inj : Function.Injective P.mulVecLin := fun u v h => by
    have := congrArg (P⁻¹ *ᵥ ·) h
    simpa [Matrix.mulVec_mulVec, hPinv] using this
  have hK₁_dim : Module.finrank ℝ (Pi1.map P.mulVecLin) = 2 := by
    rw [(Submodule.equivMapOfInjective P.mulVecLin hP_inj Pi1).symm.finrank_eq]
    have hli : LinearIndependent ℝ (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Fin 4 → ℝ) := by
      rw [Fintype.linearIndependent_iff]; intro f hf i
      fin_cases i <;> [simpa [Fin.sum_univ_two] using congrFun hf 0; simpa [Fin.sum_univ_two] using congrFun hf 1]
    rw [finrank_span_eq_card hli, Fintype.card_fin]
  have hK₂_dim : Module.finrank ℝ (Pi2.map P.mulVecLin) = 2 := by
    rw [(Submodule.equivMapOfInjective P.mulVecLin hP_inj Pi2).symm.finrank_eq]
    have hli : LinearIndependent ℝ (![![0, 0, 1, 0], ![0, 0, 0, 1]] : Fin 2 → Fin 4 → ℝ) := by
      rw [Fintype.linearIndependent_iff]; intro f hf i
      fin_cases i <;> [simpa [Fin.sum_univ_two] using congrFun hf 2; simpa [Fin.sum_univ_two] using congrFun hf 3]
    rw [finrank_span_eq_card hli, Fintype.card_fin]
  have hK₁_inv : x ∈ SemidefinitePfaffianBoxClosure.invariantCoefficients T (Pi1.map P.mulVecLin) := by
    rintro _ ⟨w, hw, rfl⟩
    obtain ⟨f, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hw
    refine ⟨M' *ᵥ (∑ k : Fin 2, f k • (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Fin 4 → ℝ) k), ?_, ?_⟩
    · have hMw : M' *ᵥ (∑ k : Fin 2, f k • (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Fin 4 → ℝ) k) =
          (a * f 0 - b * f 1) • ![1, 0, 0, 0] + (b * f 0 + a * f 1) • ![0, 1, 0, 0] := by
        ext i; fin_cases i <;> simp [M', Div443.spectralBlocks, Matrix.mulVec, dotProduct,
          Fin.sum_univ_two, Fin.sum_univ_four]; ring
      rw [hMw]; exact Submodule.add_mem _
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
    · change P *ᵥ (M' *ᵥ _) = M *ᵥ (P *ᵥ _)
      dsimp only [M', M]
      rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, ← hconj, ← Matrix.mul_assoc, ← Matrix.mul_assoc, hPPinv, Matrix.one_mul]
  have hK₂_inv : x ∈ SemidefinitePfaffianBoxClosure.invariantCoefficients T (Pi2.map P.mulVecLin) := by
    rintro _ ⟨w, hw, rfl⟩
    obtain ⟨f, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hw
    refine ⟨M' *ᵥ (∑ k : Fin 2, f k • (![![0, 0, 1, 0], ![0, 0, 0, 1]] : Fin 2 → Fin 4 → ℝ) k), ?_, ?_⟩
    · have hMw : M' *ᵥ (∑ k : Fin 2, f k • (![![0, 0, 1, 0], ![0, 0, 0, 1]] : Fin 2 → Fin 4 → ℝ) k) =
          (c * f 0 - d * f 1) • ![0, 0, 1, 0] + (d * f 0 + c * f 1) • ![0, 0, 0, 1] := by
        ext i; fin_cases i <;> simp [M', Div443.spectralBlocks, Matrix.mulVec, dotProduct,
          Fin.sum_univ_two, Fin.sum_univ_four]; ring
      rw [hMw]; exact Submodule.add_mem _
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
    · change P *ᵥ (M' *ᵥ _) = M *ᵥ (P *ᵥ _)
      dsimp only [M', M]
      rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, ← hconj, ← Matrix.mul_assoc, ← Matrix.mul_assoc, hPPinv, Matrix.one_mul]
  have hK₁_nz : ∃ θ₁ : ℝ, orientDetC M' A' D' ![Real.cos θ₁, Real.sin θ₁, 0, 0] ≠ 0 := by
    have hnot_in : Pi1.map P.mulVecLin ∉ planes := fun h => hxPi _ h hK₁_inv
    have hex : ∃ v ∈ Pi1.map P.mulVecLin, (leafMatrix (modeB T) v).det ≠ 0 := by
      by_contra! hall; exact hnot_in (hplanes_cov _ hK₁_dim hall)
    obtain ⟨_, ⟨w, hw, rfl⟩, hdet_ne⟩ := hex
    obtain ⟨f, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hw
    have hw_eq : ∑ k : Fin 2, f k • (![![1, 0, 0, 0], ![0, 1, 0, 0]] : Fin 2 → Fin 4 → ℝ) k = ![f 0, f 1, 0, 0] := by
      ext i; fin_cases i <;> simp [Fin.sum_univ_two]
    rw [hw_eq] at hdet_ne
    have hnorm_pos : 0 < Real.sqrt (f 0 ^ 2 + f 1 ^ 2) := by
      apply Real.sqrt_pos.mpr
      by_contra hle; push Not at hle
      have hf0 : f 0 = 0 := by nlinarith [sq_nonneg (f 0), sq_nonneg (f 1)]
      have hf1 : f 1 = 0 := by nlinarith [sq_nonneg (f 0), sq_nonneg (f 1)]
      have hz : (![f 0, f 1, 0, 0] : Fin 4 → ℝ) = 0 := by ext i; fin_cases i <;> simp [hf0, hf1]
      rw [hz, map_zero] at hdet_ne
      exact hdet_ne (by simp [leafMatrix])
    let r := Real.sqrt (f 0 ^ 2 + f 1 ^ 2)
    let z : ℂ := ((f 0 / r : ℝ) : ℂ) + ((f 1 / r : ℝ) : ℂ) * Complex.I
    have hz_norm : ‖z‖ = 1 := by
      rw [Complex.norm_eq_sqrt_sq_add_sq]
      have hr2 : r ^ 2 = f 0 ^ 2 + f 1 ^ 2 := Real.sq_sqrt (by positivity)
      have h1' : (f 0 / r) ^ 2 + (f 1 / r) ^ 2 = 1 := by
        rw [div_pow, div_pow, ← add_div, ← hr2, div_self (pow_ne_zero 2 hnorm_pos.ne')]
      simp [z, h1']
    refine ⟨Complex.arg z, ?_⟩
    have hcos : Real.cos (Complex.arg z) = f 0 / r := by
      have := Complex.cos_arg (show z ≠ 0 by intro h0; rw [h0, norm_zero] at hz_norm; norm_num at hz_norm)
      rw [hz_norm, div_one] at this; simpa [z] using this
    have hsin : Real.sin (Complex.arg z) = f 1 / r := by
      have := Complex.sin_arg z
      rw [hz_norm, div_one] at this; simpa [z] using this
    have hvec : ![Real.cos (Complex.arg z), Real.sin (Complex.arg z), 0, 0] = r⁻¹ • ![f 0, f 1, 0, 0] := by
      ext i; fin_cases i <;> simp [hcos, hsin, div_eq_inv_mul]
    rw [horient_eq, hvec, Matrix.mulVec_smul, leaf_smul, Matrix.det_smul, Fintype.card_fin]
    exact mul_ne_zero hconst_ne (mul_ne_zero (pow_ne_zero 4 (inv_ne_zero hnorm_pos.ne')) hdet_ne)
  have hK₂_nz : ∃ θ₂ : ℝ, orientDetC M' A' D' ![0, 0, Real.cos θ₂, Real.sin θ₂] ≠ 0 := by
    have hnot_in : Pi2.map P.mulVecLin ∉ planes := fun h => hxPi _ h hK₂_inv
    have hex : ∃ v ∈ Pi2.map P.mulVecLin, (leafMatrix (modeB T) v).det ≠ 0 := by
      by_contra! hall; exact hnot_in (hplanes_cov _ hK₂_dim hall)
    obtain ⟨_, ⟨w, hw, rfl⟩, hdet_ne⟩ := hex
    obtain ⟨f, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hw
    have hw_eq : ∑ k : Fin 2, f k • (![![0, 0, 1, 0], ![0, 0, 0, 1]] : Fin 2 → Fin 4 → ℝ) k = ![0, 0, f 0, f 1] := by
      ext i; fin_cases i <;> simp [Fin.sum_univ_two]
    rw [hw_eq] at hdet_ne
    have hnorm_pos : 0 < Real.sqrt (f 0 ^ 2 + f 1 ^ 2) := by
      apply Real.sqrt_pos.mpr
      by_contra hle; push Not at hle
      have hf0 : f 0 = 0 := by nlinarith [sq_nonneg (f 0), sq_nonneg (f 1)]
      have hf1 : f 1 = 0 := by nlinarith [sq_nonneg (f 0), sq_nonneg (f 1)]
      have hz : (![0, 0, f 0, f 1] : Fin 4 → ℝ) = 0 := by ext i; fin_cases i <;> simp [hf0, hf1]
      rw [hz, map_zero] at hdet_ne
      exact hdet_ne (by simp [leafMatrix])
    let r := Real.sqrt (f 0 ^ 2 + f 1 ^ 2)
    let z : ℂ := ((f 0 / r : ℝ) : ℂ) + ((f 1 / r : ℝ) : ℂ) * Complex.I
    have hz_norm : ‖z‖ = 1 := by
      rw [Complex.norm_eq_sqrt_sq_add_sq]
      have hr2 : r ^ 2 = f 0 ^ 2 + f 1 ^ 2 := Real.sq_sqrt (by positivity)
      have h1' : (f 0 / r) ^ 2 + (f 1 / r) ^ 2 = 1 := by
        rw [div_pow, div_pow, ← add_div, ← hr2, div_self (pow_ne_zero 2 hnorm_pos.ne')]
      simp [z, h1']
    refine ⟨Complex.arg z, ?_⟩
    have hcos : Real.cos (Complex.arg z) = f 0 / r := by
      have := Complex.cos_arg (show z ≠ 0 by intro h0; rw [h0, norm_zero] at hz_norm; norm_num at hz_norm)
      rw [hz_norm, div_one] at this; simpa [z] using this
    have hsin : Real.sin (Complex.arg z) = f 1 / r := by
      have := Complex.sin_arg z
      rw [hz_norm, div_one] at this; simpa [z] using this
    have hvec : ![0, 0, Real.cos (Complex.arg z), Real.sin (Complex.arg z)] = r⁻¹ • ![0, 0, f 0, f 1] := by
      ext i; fin_cases i <;> simp [hcos, hsin, div_eq_inv_mul]
    rw [horient_eq, hvec, Matrix.mulVec_smul, leaf_smul, Matrix.det_smul, Fintype.card_fin]
    exact mul_ne_zero hconst_ne (mul_ne_zero (pow_ne_zero 4 (inv_ne_zero hnorm_pos.ne')) hdet_ne)
  obtain ⟨θ₁, hθ₁⟩ := hK₁_nz
  obtain ⟨θ₂, hθ₂⟩ := hK₂_nz
  have hF2' : 0 < frakBC A' D' * frakDC A' D' := by
    have hs1 := orientDetC_rot_e0_add_e1 a b c d θ₁ A' D'
    have hs2 := orientDetC_rot_e2_add_e3 a b c d θ₂ A' D'
    rcases horient_sign with hpos | hneg
    · have h1p : 0 < orientDetC M' A' D' ![Real.cos θ₁, Real.sin θ₁, 0, 0] := lt_of_le_of_ne (hpos _) hθ₁.symm
      have h2p : 0 < orientDetC M' A' D' ![0, 0, Real.cos θ₂, Real.sin θ₂] := lt_of_le_of_ne (hpos _) hθ₂.symm
      have hfd_p : 0 < frakDC A' D' := by nlinarith [hpos ![-Real.sin θ₁, Real.cos θ₁, 0, 0]]
      have hfb_p : 0 < frakBC A' D' := by nlinarith [hpos ![0, 0, -Real.sin θ₂, Real.cos θ₂]]
      exact mul_pos hfb_p hfd_p
    · have h1n : orientDetC M' A' D' ![Real.cos θ₁, Real.sin θ₁, 0, 0] < 0 := lt_of_le_of_ne (hneg _) hθ₁
      have h2n : orientDetC M' A' D' ![0, 0, Real.cos θ₂, Real.sin θ₂] < 0 := lt_of_le_of_ne (hneg _) hθ₂
      have hfd_n : frakDC A' D' < 0 := by nlinarith [hneg ![-Real.sin θ₁, Real.cos θ₁, 0, 0]]
      have hfb_n : frakBC A' D' < 0 := by nlinarith [hneg ![0, 0, -Real.sin θ₂, Real.cos θ₂]]
      exact mul_pos_of_neg_of_neg hfb_n hfd_n
  have hF2 : 0 < frakBC A₀ D₀ * frakDC A₀ D₀ := by
    dsimp [A₀, D₀]; rw [frakBC_SO2_inv, frakDC_SO2_inv]; exact hF2'
  -- (iv) Apply caseD_exists_rankLeTwo_slice to (A₀, D₀) ⇒ rank-≤-2 slice in span(1, M', A₀), contradicting hno_rk2_A₀!
  have heq_A₀D₀ (X Y Z T : ℝ) :
      Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) A₀) =
        Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) D₀) ∧
      Div443.pfaffianBilinear (Div443.skewForm (Div443.quadricOmega X Y Z T) A₀)
        (Div443.skewForm (Div443.quadricOmega X Y Z T) D₀) = 0 := by
    have h1' := hQ_AD' (Real.cos θ₀) (Real.sin θ₀) ![X, Y, Z, T]
    have h2' := hQ_AD' (-Real.sin θ₀) (Real.cos θ₀) ![X, Y, Z, T]
    have h12' := hQ_AD' (Real.cos θ₀ - Real.sin θ₀) (Real.sin θ₀ + Real.cos θ₀) ![X, Y, Z, T]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons] at h1' h2' h12'
    have hcs := Real.cos_sq_add_sin_sq θ₀
    have hsum_mat : A₀ + D₀ = (Real.cos θ₀ - Real.sin θ₀) • A' + (Real.sin θ₀ + Real.cos θ₀) • D' := by
      dsimp [A₀, D₀]; ext i j; simp [smul_eq_mul]; ring
    have hpol : Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) (A₀ + D₀)) -
        Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) A₀) -
        Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) D₀) =
        2 * Div443.pfaffianBilinear (Div443.skewForm (Div443.quadricOmega X Y Z T) A₀)
          (Div443.skewForm (Div443.quadricOmega X Y Z T) D₀) := by
      have hsk : Div443.skewForm (Div443.quadricOmega X Y Z T) (A₀ + D₀) =
          Div443.skewForm (Div443.quadricOmega X Y Z T) A₀ +
          Div443.skewForm (Div443.quadricOmega X Y Z T) D₀ := by
        simp [Div443.skewForm, Matrix.mul_add, Matrix.transpose_add, Matrix.add_mul]; abel
      rw [hsk]; simp [Div443.pfaffian, Div443.pfaffianBilinear]; ring
    constructor
    · dsimp [A₀, D₀]; rw [h1', h2']; congr 1; linear_combination
    · rw [hsum_mat] at hpol; dsimp [A₀, D₀] at hpol
      rw [h12', h1', h2'] at hpol
      have h0 : α * ((Real.cos θ₀ - Real.sin θ₀) ^ 2 + (Real.sin θ₀ + Real.cos θ₀) ^ 2) * τ ![X, Y, Z, T] -
          α * (Real.cos θ₀ ^ 2 + Real.sin θ₀ ^ 2) * τ ![X, Y, Z, T] -
          α * ((-Real.sin θ₀) ^ 2 + Real.cos θ₀ ^ 2) * τ ![X, Y, Z, T] = 0 := by ring
      linarith
  obtain ⟨lam, μ, hrk2⟩ := caseD_exists_rankLeTwo_slice a b c d hb hd A₀ D₀ heq_A₀D₀
    hβ₀_pos hδ₀_pos hF2 (fun lam μ => hV'_det_nn _ (Submodule.add_mem _ (Submodule.add_mem _
      (Submodule.smul_mem _ _ h1_V') (Submodule.smul_mem _ _ hM'_V')) hA₀_V'))
  exact hno_rk2_A₀ ![lam, μ, 1] (fun h0 => one_ne_zero (congrFun h0 2)) (by simpa using hrk2)

private theorem local_caseH_or_caseP_at_U2 (T : Tensor3 ℝ 4 4 4)
    (hnn : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T x).det)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T))
    (hnd : ¬ IsDegenerateSemidefinite T)
    (hbox : PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T)
    (B : Matrix (Fin 4) (Fin 4) ℝ) (Δ : MvPolynomial (Fin 3) ℝ)
    (hB_det : B.det ≠ 0) (hB1 : leafMatrix T (B *ᵥ ![1, 0, 0, 0]) = 1)
    (hΔ_van : ∀ t : ℝ, ∀ y : Fin 3 → ℝ,
      (leafMatrix T (B *ᵥ Fin.cons t y)).det = 0 → MvPolynomial.eval y Δ = 0)
    (planes : Finset (Submodule ℝ (Fin 4 → ℝ)))
    (hplanes_cov : ∀ K : Submodule ℝ (Fin 4 → ℝ), Module.finrank ℝ K = 2 →
      (∀ v ∈ K, (leafMatrix (modeB T) v).det = 0) → K ∈ planes)
    (hdetB_sign : (∀ v : Fin 4 → ℝ, 0 ≤ MvPolynomial.eval v (detPoly (modeB T))) ∨
      (∀ v : Fin 4 → ℝ, MvPolynomial.eval v (detPoly (modeB T)) ≤ 0))
    (R₂ : Finset (Fin 4 → ℝ))
    (hR₂_prop : ∀ p ∈ R₂, p ≠ 0 ∧ (leafMatrix T p).rank ≤ 2)
    (hR₂ : ∀ x : Fin 4 → ℝ, x ≠ 0 → (leafMatrix T x).rank ≤ 2 → ∃ p ∈ R₂, ∃ c : ℝ, x = c • p)
    (B₂ : Finset (Fin 4 → ℝ))
    (hB₂ : ∀ x : Fin 4 → ℝ, x ≠ 0 → (leafMatrix (modeB T) x).rank ≤ 2 → ∃ p ∈ B₂, ∃ c : ℝ, x = c • p)
    (A₂ : Finset (Fin 4 → ℝ))
    (hA₂ : ∀ x : Fin 4 → ℝ, x ≠ 0 → (leafMatrix (modeA T) x).rank ≤ 2 → ∃ p ∈ A₂, ∃ c : ℝ, x = c • p)
    (x : Fin 4 → ℝ)
    (hx_Δ : MvPolynomial.eval (fun j : Fin 3 => (B⁻¹ *ᵥ x) j.succ) Δ ≠ 0)
    (hxPi : ∀ K ∈ planes, x ∉ SemidefinitePfaffianBoxClosure.invariantCoefficients T K)
    (hxB₂ : ∀ v ∈ B₂, (Div443.realKrylov (leafMatrix T x) v).det ≠ 0)
    (hxA₂ : ∀ u ∈ A₂, (Div443.realKrylov (leafMatrix (fun k => (T k).transpose) x) u).det ≠ 0)
    (a b c d : ℝ) (P : Matrix (Fin 4) (Fin 4) ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d) (hP : P.det ≠ 0)
    (hconj : P⁻¹ * leafMatrix T x * P = Div443.spectralBlocks a b c d) :
    HasRankLe T 8 ∨ ∃ p ∈ R₂.filter (fun p => (leafMatrix T p).rank = 2),
      ∀ v ∈ LinearMap.ker (leafMatrix T p).mulVecLin,
        leafMatrix T x *ᵥ v ∈ LinearMap.ker (leafMatrix T p).mulVecLin := by
  classical
  let M := leafMatrix T x
  let M' := Div443.spectralBlocks a b c d
  have hPinv : P⁻¹ * P = 1 := Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)
  have hPPinv : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
  have hP_unconj (Z : Matrix (Fin 4) (Fin 4) ℝ) : P * (P⁻¹ * Z * P) * P⁻¹ = Z := by
    calc P * (P⁻¹ * Z * P) * P⁻¹
        = (P * P⁻¹) * Z * (P * P⁻¹) := by simp only [Matrix.mul_assoc]
      _ = Z := by rw [hPPinv, Matrix.one_mul, Matrix.mul_one]
  have hP_unconj' (Z : Matrix (Fin 4) (Fin 4) ℝ) : P⁻¹ * (P * Z * P⁻¹) * P = Z := by
    calc P⁻¹ * (P * Z * P⁻¹) * P
        = (P⁻¹ * P) * Z * (P⁻¹ * P) := by simp only [Matrix.mul_assoc]
      _ = Z := by rw [hPinv, Matrix.one_mul, Matrix.mul_one]
  -- Cyclic vector c_cyc = P *ᵥ ![1, 0, 1, 0] ⇒ PfaffianNetRankLeOneAt (span T) M ⇒ conjugated to M'
  have hcyc : (Div443.realKrylov M (P *ᵥ ![1, 0, 1, 0])).det ≠ 0 := by
    rw [realKrylov_conj_det M P hP, hconj, Matrix.mulVec_mulVec, hPinv, Matrix.one_mulVec,
      realKrylov_spectralBlocks_det]
    have hdiff_pos : 0 < (a - c) ^ 2 + (b - d) ^ 2 := by
      rcases hne with hac | hbd
      · have : 0 < (a - c) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hac); linarith [sq_nonneg (b - d)]
      · have : 0 < (b - d) ^ 2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hbd); linarith [sq_nonneg (a - c)]
    have hsum_pos : 0 < (a - c) ^ 2 + (b + d) ^ 2 := by
      have : 0 < (b + d) ^ 2 := sq_pos_of_pos (by linarith); linarith [sq_nonneg (a - c)]
    have h10 : ((![(1 : ℝ), 0, 1, 0] 0) ^ 2 + (![(1 : ℝ), 0, 1, 0] 1) ^ 2) = 1 := by norm_num
    have h23 : ((![(1 : ℝ), 0, 1, 0] 2) ^ 2 + (![(1 : ℝ), 0, 1, 0] 3) ^ 2) = 1 := by norm_num
    rw [h10, h23, mul_one, mul_one]
    exact mul_ne_zero hP (mul_ne_zero (mul_ne_zero (mul_ne_zero hb.ne' hd.ne') hdiff_pos.ne') hsum_pos.ne')
  have hnet := SemidefinitePfaffianBoxClosure.netAt_of_cyclic T hbox x (P *ᵥ ![1, 0, 1, 0]) hcyc
  let conjLin : Matrix (Fin 4) (Fin 4) ℝ →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ :=
    { toFun := fun X => P⁻¹ * X * P
      map_add' := fun X Y => by simp [Matrix.mul_add, Matrix.add_mul]
      map_smul' := fun r X => by simp }
  let V' : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ) := (Submodule.span ℝ (Set.range T)).map conjLin
  have hnet' : PersistentPfaffianNet.PfaffianNetRankLeOneAt V' M' := by
    simpa [V', conjLin, M', hconj] using conj_pfaffianNetRankLeOneAt hP hnet
  have hconj_inj : Function.Injective conjLin := fun X Y h => by
    change P⁻¹ * X * P = P⁻¹ * Y * P at h
    calc X = P * (P⁻¹ * X * P) * P⁻¹ := (hP_unconj X).symm
      _ = P * (P⁻¹ * Y * P) * P⁻¹ := by rw [h]
      _ = Y := hP_unconj Y
  have hV'_dim : Module.finrank ℝ V' = 4 := by
    have hT_li := SemidefinitePfaffianBoxClosure.linearIndependent T hnd
    have hspan_dim : Module.finrank ℝ (Submodule.span ℝ (Set.range T)) = 4 := by
      rw [finrank_span_eq_card hT_li, Fintype.card_fin]
    rw [(Submodule.equivMapOfInjective conjLin hconj_inj _).symm.finrank_eq, hspan_dim]
  have h1_V' : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ V' :=
    ⟨1, h1, by simp [conjLin, hPinv]⟩
  have hM'_V' : M' ∈ V' :=
    ⟨M, Submodule.sum_mem _ fun k _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩), hconj⟩
  have hV'_det_nn (X : Matrix (Fin 4) (Fin 4) ℝ) (hX : X ∈ V') : 0 ≤ X.det := by
    obtain ⟨Y, hY, rfl⟩ := hX
    obtain ⟨y, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hY
    change 0 ≤ (P⁻¹ * leafMatrix T y * P).det
    rw [Matrix.det_mul, Matrix.det_mul, show P⁻¹.det * (leafMatrix T y).det * P.det =
      (P⁻¹.det * P.det) * (leafMatrix T y).det by ring, ← Matrix.det_mul, hPinv, Matrix.det_one, one_mul]
    exact hnn y
  have hV'_no1 (X : Matrix (Fin 4) (Fin 4) ℝ) (hX : X ∈ V') (hX0 : X ≠ 0) : ¬ X.rank ≤ 1 := by
    obtain ⟨Y, hY, rfl⟩ := hX
    obtain ⟨y, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hY
    have hy0 : y ≠ 0 := fun h0 => hX0 (by simp [conjLin, h0])
    intro hrk
    have hY_rk : (leafMatrix T y).rank ≤ 1 := by
      rw [← hP_unconj (leafMatrix T y)]
      exact (Matrix.rank_mul_le_left _ _).trans ((Matrix.rank_mul_le_right _ _).trans hrk)
    exact hnd (Or.inl ⟨y, hy0, hY_rk⟩)
  -- Complete {1, M'} to a basis {1, M', A, D} of V' cleanly without nested subtypes!
  have h1M'_li : LinearIndependent ℝ (![(1 : Matrix (Fin 4) (Fin 4) ℝ), M'] : Fin 2 → Matrix (Fin 4) (Fin 4) ℝ) := by
    rw [Fintype.linearIndependent_iff]; intro f hf
    have hm : f 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + f 1 • M' = 0 := by
      simpa only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons] using hf
    have h01 := congrFun (congrFun hm 0) 1
    have h00 := congrFun (congrFun hm 0) 0
    simp [M', Div443.spectralBlocks] at h01 h00
    have hf1 : f 1 = 0 := h01.resolve_right hb.ne'
    have hf0 : f 0 = 0 := by rw [hf1, zero_mul, add_zero] at h00; exact h00
    intro i; fin_cases i <;> assumption
  let W₂ : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ) :=
    Submodule.span ℝ (Set.range (![(1 : Matrix (Fin 4) (Fin 4) ℝ), M'] : Fin 2 → Matrix (Fin 4) (Fin 4) ℝ))
  have hW₂_le : W₂ ≤ V' := Submodule.span_le.mpr (by rintro _ ⟨i, rfl⟩; fin_cases i <;> assumption)
  have hW₂_dim : Module.finrank ℝ W₂ = 2 := by rw [finrank_span_eq_card h1M'_li, Fintype.card_fin]
  have hex_A : ∃ A ∈ V', A ∉ W₂ := by
    by_contra! hall
    have hle : V' ≤ W₂ := fun X hX => hall X hX
    have hdim := Submodule.finrank_mono hle
    omega
  obtain ⟨A, hA_V', hA_notW₂⟩ := hex_A
  have h1M'A_li : LinearIndependent ℝ (![(1 : Matrix (Fin 4) (Fin 4) ℝ), M', A] : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) := by
    rw [Fintype.linearIndependent_iff]; intro f hf
    have hm : f 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + f 1 • M' + f 2 • A = 0 := by
      simpa only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons] using hf
    have hf2 : f 2 = 0 := by
      by_contra h2
      apply hA_notW₂
      have hA_eq : A = (-(f 0 / f 2)) • (1 : Matrix (Fin 4) (Fin 4) ℝ) + (-(f 1 / f 2)) • M' := by
        have h1' := congrArg (fun Z => (f 2)⁻¹ • Z) (eq_neg_of_add_eq_zero_right hm)
        simp only [smul_smul, inv_mul_cancel₀ h2, one_smul, smul_neg, smul_add] at h1'
        rw [h1']; ext i j; simp [div_eq_inv_mul]; ring
      rw [hA_eq]; exact Submodule.add_mem _
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩))
    rw [hf2, zero_smul, add_zero] at hm
    have h01 := Fintype.linearIndependent_iff.mp h1M'_li ![f 0, f 1] (by
      simpa only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons] using hm)
    intro i; fin_cases i <;> [exact h01 0; exact h01 1; exact hf2]
  let W₃ : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ) :=
    Submodule.span ℝ (Set.range (![(1 : Matrix (Fin 4) (Fin 4) ℝ), M', A] : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ))
  have hW₃_dim : Module.finrank ℝ W₃ = 3 := by rw [finrank_span_eq_card h1M'A_li, Fintype.card_fin]
  have hex_D : ∃ D ∈ V', D ∉ W₃ := by
    by_contra! hall
    have hle : V' ≤ W₃ := fun X hX => hall X hX
    have hdim := Submodule.finrank_mono hle
    omega
  obtain ⟨D, hD_V', hD_notW₃⟩ := hex_D
  have hbasis_li : LinearIndependent ℝ ![1, M', A, D] := by
    rw [Fintype.linearIndependent_iff]; intro f hf
    have hm : (f 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + f 1 • M' + f 2 • A) + f 3 • D = 0 := by
      simpa only [Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] using hf
    have hf3 : f 3 = 0 := by
      by_contra h3
      apply hD_notW₃
      have hD_eq : D = (-(f 0 / f 3)) • (1 : Matrix (Fin 4) (Fin 4) ℝ) +
          (-(f 1 / f 3)) • M' + (-(f 2 / f 3)) • A := by
        have h1' := congrArg (fun Z => (f 3)⁻¹ • Z) (eq_neg_of_add_eq_zero_right hm)
        simp only [smul_smul, inv_mul_cancel₀ h3, one_smul, smul_neg, smul_add] at h1'
        rw [h1']; ext i j; simp [div_eq_inv_mul]; ring
      rw [hD_eq]; exact Submodule.add_mem _ (Submodule.add_mem _
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨0, rfl⟩))
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨1, rfl⟩)))
        (Submodule.smul_mem _ _ (Submodule.subset_span ⟨2, rfl⟩))
    rw [hf3, zero_smul, add_zero] at hm
    have h012 := Fintype.linearIndependent_iff.mp h1M'A_li ![f 0, f 1, f 2] (by
      simpa only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons] using hm)
    intro i; fin_cases i <;> [exact h012 0; exact h012 1; exact h012 2; exact hf3]
  have hbasis_span : Submodule.span ℝ (Set.range (![1, M', A, D] : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ)) = V' :=
    Submodule.eq_of_le_of_finrank_le
      (Submodule.span_le.mpr (by rintro _ ⟨i, rfl⟩; fin_cases i <;> assumption))
      (by rw [hV'_dim, finrank_span_eq_card hbasis_li, Fintype.card_fin])
  -- Apply Pfaffian net factorization at M'!
  obtain ⟨α, β, γ, τ, hfac⟩ := pfaffianNet_factorization_at_spectral a b c d hA_V' hD_V' hnet'
  have hfac' (s t X Y Z T : ℝ) :
      Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) (s • A + t • D)) =
        (α * s ^ 2 + 2 * β * s * t + γ * t ^ 2) * τ ![X, Y, Z, T] :=
    (hfac s t ![X, Y, Z, T]).1
  -- Helper: two linearly independent null directions P₁, P₂ ⇒ HasRankLe T 8 via R35 Prop 4 + R42 Lemma 4.2!
  have hcaseH_of_two_null (s₁ t₁ s₂ t₂ : ℝ) (hdet_st : s₁ * t₂ - s₂ * t₁ ≠ 0)
      (hQ1 : ∀ X Y Z T : ℝ, Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) (s₁ • A + t₁ • D)) = 0)
      (hQ2 : ∀ X Y Z T : ℝ, Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) (s₂ • A + t₂ • D)) = 0) :
      HasRankLe T 8 := by
    obtain ⟨p₁, q₁, p₂, q₂, u₁, v₁, hP1⟩ := pfaffian_skewForm_zero_imp_conformal_add_rankOne (s₁ • A + t₁ • D) hQ1
    obtain ⟨p₁', q₁', p₂', q₂', u₂, v₂, hP2⟩ := pfaffian_skewForm_zero_imp_conformal_add_rankOne (s₂ • A + t₂ • D) hQ2
    apply hyperbolic_kappa_six_plus_two_hasRankLe_eight T P P⁻¹ u₁ v₁ u₂ v₂
    intro k
    have hk_V' : P⁻¹ * T k * P ∈ V' := ⟨T k, Submodule.subset_span ⟨k, rfl⟩, rfl⟩
    rw [← hbasis_span] at hk_V'
    obtain ⟨f, hf⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hk_V'
    let e₁ := (f 2 * t₂ - f 3 * s₂) / (s₁ * t₂ - s₂ * t₁)
    let e₂ := (-f 2 * t₁ + f 3 * s₁) / (s₁ * t₂ - s₂ * t₁)
    have hcomb_AD : f 2 • A + f 3 • D = e₁ • (s₁ • A + t₁ • D) + e₂ • (s₂ • A + t₂ • D) := by
      have h1' : e₁ * s₁ + e₂ * s₂ = f 2 := by
        dsimp [e₁, e₂]; rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hdet_st]; ring
      have h2' : e₁ * t₁ + e₂ * t₂ = f 3 := by
        dsimp [e₁, e₂]; rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff hdet_st]; ring
      ext i j; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
      linear_combination A i j * h1'.symm + D i j * h2'.symm
    have hTk : P⁻¹ * T k * P =
        hyperbolicKappaBlocks (f 0 + f 1 * a + e₁ * p₁ + e₂ * p₁') (f 1 * b + e₁ * q₁ + e₂ * q₁')
          (f 0 + f 1 * c + e₁ * p₂ + e₂ * p₂') (f 1 * d + e₁ * q₂ + e₂ * q₂') +
        e₁ • vecMulVec u₁ v₁ + e₂ • vecMulVec u₂ v₂ := by
      rw [← hf, Fin.sum_univ_four]
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
        Matrix.head_cons, Matrix.tail_cons]
      rw [add_assoc (f 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + f 1 • M'), hcomb_AD, hP1, hP2]
      ext i j; fin_cases i <;> fin_cases j <;>
        simp [M', Div443.spectralBlocks, hyperbolicKappaBlocks, vecMulVec_apply] <;> ring
    refine ⟨f 0 + f 1 * a + e₁ * p₁ + e₂ * p₁', f 1 * b + e₁ * q₁ + e₂ * q₁',
      f 0 + f 1 * c + e₁ * p₂ + e₂ * p₂', f 1 * d + e₁ * q₂ + e₂ * q₂', e₁, e₂, ?_⟩
    rw [← hTk]; exact (hP_unconj (T k)).symm
  -- Split into Case (H), Case (P), Case (D)!
  by_cases hH : (∀ v : Fin 4 → ℝ, τ v = 0) ∨ (α = 0 ∧ β = 0 ∧ γ = 0) ∨ (0 < β ^ 2 - α * γ)
  · left
    rcases hH with hτ0 | ⟨rfl, rfl, rfl⟩ | hhyp
    · exact hcaseH_of_two_null 1 0 0 1 (by norm_num)
        (fun X Y Z T => by rw [hfac', hτ0, mul_zero])
        (fun X Y Z T => by rw [hfac', hτ0, mul_zero])
    · exact hcaseH_of_two_null 1 0 0 1 (by norm_num)
        (fun X Y Z T => by rw [hfac']; ring)
        (fun X Y Z T => by rw [hfac']; ring)
    · by_cases hα : α = 0
      · have hβ_ne : β ≠ 0 := fun h0 => by rw [hα, h0] at hhyp; norm_num at hhyp
        exact hcaseH_of_two_null 1 0 (-γ) (2 * β) (by simp [hβ_ne])
          (fun X Y Z T => by rw [hfac', hα]; ring)
          (fun X Y Z T => by rw [hfac', hα]; ring)
      · let r := Real.sqrt (β ^ 2 - α * γ)
        have hr_pos : 0 < r := Real.sqrt_pos.mpr hhyp
        have hr_sq : r ^ 2 = β ^ 2 - α * γ := Real.sq_sqrt hhyp.le
        exact hcaseH_of_two_null ((-β + r) / α) 1 ((-β - r) / α) 1
          (by
            intro h0
            have h1' : (2 * r) / α = 0 := by linear_combination h0
            have h2r : 2 * r = 0 := (div_eq_zero_iff.mp h1').resolve_right hα
            linarith)
          (fun X Y Z T => by
            rw [hfac']
            have : α * ((-β + r) / α) ^ 2 + 2 * β * ((-β + r) / α) * 1 + γ * 1 ^ 2 = 0 := by
              field_simp [hα]; linear_combination hr_sq
            rw [this, zero_mul])
          (fun X Y Z T => by
            rw [hfac']
            have : α * ((-β - r) / α) ^ 2 + 2 * β * ((-β - r) / α) * 1 + γ * 1 ^ 2 = 0 := by
              field_simp [hα]; linear_combination hr_sq
            rw [this, zero_mul])
  · push Not at hH
    obtain ⟨_, _, hdisc_le⟩ := hH
    by_cases hpar : β ^ 2 - α * γ = 0
    · -- Case (P): Parabolic κ!
      right
      obtain ⟨s₀, t₀, hst_ne, hst_root⟩ : ∃ s₀ t₀ : ℝ, (s₀ ≠ 0 ∨ t₀ ≠ 0) ∧ α * s₀ ^ 2 + 2 * β * s₀ * t₀ + γ * t₀ ^ 2 = 0 := by
        by_cases hα : α = 0
        · have hβ0 : β = 0 := by rw [hα, zero_mul, sub_zero] at hpar; nlinarith [sq_nonneg β]
          exact ⟨1, 0, Or.inl one_ne_zero, by rw [hα, hβ0]; ring⟩
        · exact ⟨-β, α, Or.inr hα, by linear_combination -α * hpar⟩
      let P₀ := s₀ • A + t₀ • D
      have hQ0 (X Y Z T : ℝ) : Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X Y Z T) P₀) = 0 := by
        dsimp only [P₀]; rw [hfac', hst_root, zero_mul]
      obtain ⟨p₁, q₁, p₂, q₂, u, v, hP₀_eq⟩ := pfaffian_skewForm_zero_imp_conformal_add_rankOne P₀ hQ0
      have hP₀_V' : P₀ ∈ V' := Submodule.add_mem _ (Submodule.smul_mem _ _ hA_V') (Submodule.smul_mem _ _ hD_V')
      have hli_P₀ (r w z : ℝ)
          (h0 : r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + w • M' + z • (hyperbolicKappaBlocks p₁ q₁ p₂ q₂ + vecMulVec u v) = 0) :
          r = 0 ∧ w = 0 ∧ z = 0 := by
        rw [← hP₀_eq] at h0
        have hsum : ∑ i : Fin 4, (![r, w, z * s₀, z * t₀] : Fin 4 → ℝ) i •
            (![(1 : Matrix (Fin 4) (Fin 4) ℝ), M', A, D] : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ) i = 0 := by
          simpa [Fin.sum_univ_four, P₀, smul_add, smul_smul, add_assoc] using h0
        have hdep := Fintype.linearIndependent_iff.mp hbasis_li ![r, w, z * s₀, z * t₀] hsum
        have hz : z = 0 := by
          rcases hst_ne with hs | ht
          · exact (mul_eq_zero.mp (hdep 2)).resolve_right hs
          · exact (mul_eq_zero.mp (hdep 3)).resolve_right ht
        exact ⟨hdep 0, hdep 1, hz⟩
      have hmem_S (r w z : ℝ) :
          r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + w • M' + z • (hyperbolicKappaBlocks p₁ q₁ p₂ q₂ + vecMulVec u v) ∈ V' := by
        rw [← hP₀_eq]
        exact Submodule.add_mem _ (Submodule.add_mem _ (Submodule.smul_mem _ _ h1_V')
          (Submodule.smul_mem _ _ hM'_V')) (Submodule.smul_mem _ _ hP₀_V')
      obtain ⟨r, w, z, hrwz, hS_rk, hS_inv⟩ := caseP_exists_rankTwo_invariant_kernel a b c d hb hd p₁ q₁ p₂ q₂ u v
        hli_P₀ (fun r w z => hV'_det_nn _ (hmem_S r w z))
        (fun r w z hne' => hV'_no1 _ (hmem_S r w z) fun h0 => by
          obtain ⟨hr, hw, hz⟩ := hli_P₀ r w z h0; rcases hne' with h | h | h <;> contradiction)
      let S := r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + w • M' + z • (hyperbolicKappaBlocks p₁ q₁ p₂ q₂ + vecMulVec u v)
      obtain ⟨Y, hY_span, hYS⟩ := hmem_S r w z
      obtain ⟨y, hy_eq⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hY_span
      have hSy : leafMatrix T y = P * S * P⁻¹ := by
        change P⁻¹ * Y * P = S at hYS
        rw [show leafMatrix T y = Y from hy_eq, ← hYS]
        exact (hP_unconj Y).symm
      have hy_ne : y ≠ 0 := fun h0 => by
        have hS0 : S = 0 := by
          have := hSy; rw [h0, show leafMatrix T 0 = 0 by simp [leafMatrix]] at this
          rw [← hP_unconj' S, ← this, Matrix.mul_zero, Matrix.zero_mul]
        obtain ⟨hr, hw, hz⟩ := hli_P₀ r w z hS0; rcases hrwz with h | h | h <;> contradiction
      have hy_rk : (leafMatrix T y).rank = 2 := by
        apply le_antisymm
        · rw [hSy]; exact (Matrix.rank_mul_le_left _ _).trans ((Matrix.rank_mul_le_right _ _).trans hS_rk.le)
        · have hSeq : S = P⁻¹ * leafMatrix T y * P := by rw [hSy]; exact (hP_unconj' S).symm
          dsimp only [S, M'] at hSeq
          rw [← hS_rk, hSeq]
          exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)
      obtain ⟨p, hpR₂, c_y, hcy⟩ := hR₂ y hy_ne hy_rk.le
      have hcy_ne : c_y ≠ 0 := fun h0 => hy_ne (by simp [hcy, h0])
      have hrank_smul_le (c' : ℝ) (Z : Matrix (Fin 4) (Fin 4) ℝ) : (c' • Z).rank ≤ Z.rank :=
        Submodule.finrank_mono fun z ⟨w, hw⟩ => ⟨c' • w, by simpa [Matrix.smul_mulVec, Matrix.mulVec_smul] using hw⟩
      have hp_rk : (leafMatrix T p).rank = 2 := by
        have hly : leafMatrix T y = c_y • leafMatrix T p := by rw [hcy, leaf_smul]
        have hle1 : (leafMatrix T y).rank ≤ (leafMatrix T p).rank := by
          rw [hly]; exact hrank_smul_le _ _
        have hle2 : (leafMatrix T p).rank ≤ (leafMatrix T y).rank := by
          have : leafMatrix T p = c_y⁻¹ • leafMatrix T y := by rw [hly, smul_smul, inv_mul_cancel₀ hcy_ne, one_smul]
          rw [this]; exact hrank_smul_le _ _
        omega
      refine ⟨p, Finset.mem_filter.mpr ⟨hpR₂, hp_rk⟩, fun v hv => ?_⟩
      rw [LinearMap.mem_ker, Matrix.mulVecLin_apply] at hv ⊢
      have hv_y : leafMatrix T y *ᵥ v = 0 := by rw [hcy, leaf_smul, Matrix.smul_mulVec, hv, smul_zero]
      have hSv : S *ᵥ (P⁻¹ *ᵥ v) = 0 := by
        rw [hSy, Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec] at hv_y
        have h := congrArg (P⁻¹ *ᵥ ·) hv_y
        rwa [Matrix.mulVec_mulVec, hPinv, Matrix.one_mulVec, Matrix.mulVec_zero] at h
      have hSMv : S *ᵥ (M' *ᵥ (P⁻¹ *ᵥ v)) = 0 := hS_inv (P⁻¹ *ᵥ v) hSv
      have hMv_eq : leafMatrix T y *ᵥ (M *ᵥ v) = P *ᵥ (S *ᵥ (M' *ᵥ (P⁻¹ *ᵥ v))) := by
        rw [hSy, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec]
        have h1' : P⁻¹ * M = M' * P⁻¹ := by
          dsimp only [M', M]; rw [← hconj, Matrix.mul_assoc, hPPinv, Matrix.mul_one]
        simp only [Matrix.mul_assoc, h1']
      rw [hcy, leaf_smul, Matrix.smul_mulVec] at hMv_eq
      rw [hSMv, Matrix.mulVec_zero] at hMv_eq
      exact (smul_eq_zero.mp hMv_eq).resolve_left hcy_ne
    · -- Case (D): Definite κ (β² - α γ < 0) ⇒ Impossible at x ∈ U₂!
      exfalso
      have hdisc_pos : 0 < α * γ - β ^ 2 := by
        have : β ^ 2 - α * γ < 0 := lt_of_le_of_ne hdisc_le hpar
        linarith
      have hα_ne : α ≠ 0 := fun h0 => by rw [h0, zero_mul] at hdisc_pos; nlinarith [sq_nonneg β]
      let sd := Real.sqrt (α * γ - β ^ 2)
      have hsd_pos : 0 < sd := Real.sqrt_pos.mpr hdisc_pos
      have hsd_sq : sd ^ 2 = α * γ - β ^ 2 := Real.sq_sqrt hdisc_pos.le
      let A' : Matrix (Fin 4) (Fin 4) ℝ := A
      let D' : Matrix (Fin 4) (Fin 4) ℝ := (1 / sd) • ((-β) • A + α • D)
      have hD'_V' : D' ∈ V' :=
        Submodule.smul_mem _ _ (Submodule.add_mem _ (Submodule.smul_mem _ _ hA_V') (Submodule.smul_mem _ _ hD_V'))
      have hQ_AD' (s t : ℝ) (v : Fin 4 → ℝ) :
          Div443.pfaffian (Div443.skewForm (Div443.quadricOmega (v 0) (v 1) (v 2) (v 3)) (s • A' + t • D')) =
            α * (s ^ 2 + t ^ 2) * τ v := by
        have hcomb : s • A' + t • D' = (s - β * t / sd) • A + (α * t / sd) • D := by
          dsimp [A', D']; ext i j; simp [smul_eq_mul]; ring
        rw [hcomb, (hfac (s - β * t / sd) (α * t / sd) v).1]
        congr 1
        calc α * (s - β * t / sd) ^ 2 + 2 * β * (s - β * t / sd) * (α * t / sd) + γ * (α * t / sd) ^ 2
            = α * s ^ 2 + α * t ^ 2 * ((α * γ - β ^ 2) / sd ^ 2) := by field_simp [hsd_pos.ne']; ring
          _ = α * s ^ 2 + α * t ^ 2 * 1 := by rw [← hsd_sq, div_self (pow_ne_zero 2 hsd_pos.ne')]
          _ = α * (s ^ 2 + t ^ 2) := by ring
      have hAD'_basis_li : LinearIndependent ℝ ![1, M', A', D'] := by
        rw [Fintype.linearIndependent_iff]; intro f hf
        have hsum : ∑ i : Fin 4, (![f 0, f 1, f 2 - f 3 * β / sd, f 3 * α / sd] : Fin 4 → ℝ) i •
            (![(1 : Matrix (Fin 4) (Fin 4) ℝ), M', A, D] : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ) i = 0 := by
          have h1' : f 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + f 1 • M' + f 2 • A' + f 3 • D' = 0 := by
            simpa [Fin.sum_univ_four, add_assoc] using hf
          rw [Fin.sum_univ_four]
          ext i j; have hij := congrFun (congrFun h1' i) j
          simp [A', D'] at hij ⊢; linear_combination hij
        have hdep := Fintype.linearIndependent_iff.mp hbasis_li _ hsum
        have hf3 : f 3 = 0 := by
          have h3 := hdep 3; simp at h3
          exact (h3.resolve_right hsd_pos.ne').resolve_right hα_ne
        have hf2 : f 2 = 0 := by have h2 := hdep 2; simp [hf3] at h2; exact h2
        intro i; fin_cases i <;> [exact hdep 0; exact hdep 1; exact hf2; exact hf3]
      have hAD'_span : Submodule.span ℝ (Set.range (![1, M', A', D'] : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ)) = V' :=
        Submodule.eq_of_le_of_finrank_le
          (Submodule.span_le.mpr (by rintro _ ⟨i, rfl⟩; fin_cases i <;> assumption))
          (by rw [hV'_dim, finrank_span_eq_card hAD'_basis_li, Fintype.card_fin])
      exact caseD_impossible_at_U2 T hnd B Δ hB_det hB1 hΔ_van planes hplanes_cov hdetB_sign
        R₂ hR₂_prop hR₂ B₂ hB₂ A₂ hA₂ x hx_Δ hxPi hxB₂ hxA₂ a b c d P hb hd hP hconj
        V' rfl h1_V' hM'_V' hV'_det_nn A' D' hA_V' hD'_V' hAD'_basis_li hAD'_span α τ hQ_AD'

/-- **Complete Unconditional Semidefinite Pfaffian-Box Rank-8 Theorem**:
every normalized, non-degenerate, non-everywhere-repeated nonnegative-determinant 4-space `T`
with an open-box persistent rank-≤-1 Pfaffian net has real tensor rank at most 8. -/
public theorem semidefinite_pfaffianBox_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (hnn : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T x).det)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T))
    (hnd : ¬ IsDegenerateSemidefinite T)
    (hner : ¬ IsEverywhereRepeatedNormalized T)
    (hbox : PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T) : HasRankLe T 8 := by
  classical
  -- Step 0: Quick modeB checks (identically singular or linear factor ⇒ HasRankLe T 8!)
  by_cases hFB0 : detPoly (modeB T) = 0
  · exact hasRankLe_of_modeB T (hasRankLe_eight_of_detPoly_eq_zero (modeB T) hFB0)
  by_cases hFBLin : ∃ L G : MvPolynomial (Fin 4) ℝ, L.IsHomogeneous 1 ∧ detPoly (modeB T) = L * G
  · obtain ⟨L, G, hL, hfac⟩ := hFBLin
    exact hasRankLe_of_modeB T (hasRankLe_eight_of_linear_factor_detPoly (modeB T) hL hfac)
  push Not at hFBLin
  -- Step 1: Complex squarefreeness of detPoly T ⇒ elimination polynomial Δ and open dense S_simple!
  obtain ⟨B, Δ, hB_det, hB1, hΔ_ne, hΔ_van, hΔ_simp⟩ :=
    exists_simple0R2C_elim_poly T hnn h1 hnd hner
  let Δ_pull : MvPolynomial (Fin 4) ℝ :=
    MvPolynomial.aeval (fun j : Fin 3 => ∑ i : Fin 4, MvPolynomial.C (B⁻¹ j.succ i) * MvPolynomial.X i) Δ
  have hΔ_pull_eval (x : Fin 4 → ℝ) :
      MvPolynomial.eval x Δ_pull = MvPolynomial.eval (fun j : Fin 3 => (B⁻¹ *ᵥ x) j.succ) Δ := by
    suffices ∀ f : MvPolynomial (Fin 3) ℝ,
        MvPolynomial.eval x (MvPolynomial.aeval
          (fun j : Fin 3 => ∑ i : Fin 4, MvPolynomial.C (B⁻¹ j.succ i) * MvPolynomial.X i) f) =
          MvPolynomial.eval (fun j : Fin 3 => (B⁻¹ *ᵥ x) j.succ) f from this Δ
    intro f
    induction f using MvPolynomial.induction_on with
    | C r => simp
    | add p q hp hq => rw [map_add, map_add, map_add, hp, hq]
    | mul_X p j hp =>
      rw [map_mul, map_mul, map_mul, hp, MvPolynomial.aeval_X, MvPolynomial.eval_X]
      congr 1; simp [Matrix.mulVec, dotProduct]
  have hΔ_pull_ne : Δ_pull ≠ 0 := fun h0 => by
    obtain ⟨y₀, _, hy₀⟩ := exists_mvPoly_ne_zero_in_open Δ hΔ_ne Set.univ isOpen_univ ⟨0, trivial⟩
    have h1' := congrArg (MvPolynomial.eval (B *ᵥ Fin.cons 0 y₀)) h0
    rw [map_zero, hΔ_pull_eval] at h1'
    have hinv : (fun j : Fin 3 => (B⁻¹ *ᵥ (B *ᵥ Fin.cons (0 : ℝ) y₀)) j.succ) = y₀ := by
      ext j; rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul B (isUnit_iff_ne_zero.mpr hB_det),
        Matrix.one_mulVec]; rfl
    rw [hinv] at h1'; exact hy₀ h1'
  let S_simple : Set (Fin 4 → ℝ) := {x | MvPolynomial.eval x Δ_pull ≠ 0}
  have hS_od : IsOpen S_simple ∧ Dense S_simple := dense_mvPoly_ne_zero Δ_pull hΔ_pull_ne
  have hS_simp (x : Fin 4 → ℝ) (hx : x ∈ S_simple) :
      ∃ (a b c d : ℝ) (P : Matrix (Fin 4) (Fin 4) ℝ),
        0 < b ∧ 0 < d ∧ (a ≠ c ∨ b ≠ d) ∧ P.det ≠ 0 ∧
        P⁻¹ * leafMatrix T x * P = Div443.spectralBlocks a b c d := by
    have hx' : MvPolynomial.eval (fun j : Fin 3 => (B⁻¹ *ᵥ x) j.succ) Δ ≠ 0 := by
      rw [← hΔ_pull_eval]; exact hx
    have hxeq : B *ᵥ Fin.cons ((B⁻¹ *ᵥ x) 0) (fun j : Fin 3 => (B⁻¹ *ᵥ x) j.succ) = x := by
      have hc : Fin.cons ((B⁻¹ *ᵥ x) 0) (fun j : Fin 3 => (B⁻¹ *ᵥ x) j.succ) = B⁻¹ *ᵥ x := by
        ext i; refine Fin.cases rfl (fun _ => rfl) i
      rw [hc, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv B (isUnit_iff_ne_zero.mpr hB_det), Matrix.one_mulVec]
    simpa [hxeq] using hΔ_simp ((B⁻¹ *ᵥ x) 0) (fun j : Fin 3 => (B⁻¹ *ᵥ x) j.succ) hx'
  -- Step 2: Mode-B has NO sign-changing irreducible factor ⇒ det₂ has constant sign and finitely many 2-planes `planes`!
  have hnoSC_B : ∀ g : MvPolynomial (Fin 4) ℝ, Irreducible g → g ∣ detPoly (modeB T) →
      ¬ (∃ a b : Fin 4 → ℝ, 0 < MvPolynomial.eval a g ∧ MvPolynomial.eval b g < 0) :=
    fun g hg hgd hsc => no_signChanging_irred_factor_modeB T hnn h1 hnd hner hFBLin g hg hgd hsc
  have hdetB_sign := constant_sign_of_no_signChanging_irred (detPoly (modeB T)) hnoSC_B
  have hex_planes : ∃ planes : Finset (Submodule ℝ (Fin 4 → ℝ)),
      (∀ K ∈ planes, Module.finrank ℝ K = 2) ∧
      ∀ K : Submodule ℝ (Fin 4 → ℝ), Module.finrank ℝ K = 2 →
        (∀ v ∈ K, (leafMatrix (modeB T) v).det = 0) → K ∈ planes := by
    rcases hdetB_sign with hpos | hneg
    · obtain ⟨planes, h1', h2'⟩ := finite_zero_twoPlanes_of_semidef_no_signChanging
        (detPoly (modeB T)) (detPoly_isHomogeneous (modeB T)) hFB0 hpos hFBLin hnoSC_B
      exact ⟨planes, h1', fun K hK hvan => h2' K hK fun v hv => by rw [eval_detPoly]; exact hvan v hv⟩
    · have hneg_hom : (-detPoly (modeB T)).IsHomogeneous 4 := (detPoly_isHomogeneous (modeB T)).neg
      have hneg_ne : -detPoly (modeB T) ≠ 0 := neg_ne_zero.mpr hFB0
      have hneg_nn (v : Fin 4 → ℝ) : 0 ≤ MvPolynomial.eval v (-detPoly (modeB T)) := by
        rw [map_neg]; exact neg_nonneg.mpr (hneg v)
      have hneg_noLin (L G : MvPolynomial (Fin 4) ℝ) (hL : L.IsHomogeneous 1) :
          -detPoly (modeB T) ≠ L * G := fun h => hFBLin L (-G) hL (by linear_combination -h)
      have hneg_noSC (g : MvPolynomial (Fin 4) ℝ) (hg : Irreducible g) (hgd : g ∣ -detPoly (modeB T)) :
          ¬ (∃ a b : Fin 4 → ℝ, 0 < MvPolynomial.eval a g ∧ MvPolynomial.eval b g < 0) :=
        hnoSC_B g hg (dvd_neg.mp hgd)
      obtain ⟨planes, h1', h2'⟩ := finite_zero_twoPlanes_of_semidef_no_signChanging
        (-detPoly (modeB T)) hneg_hom hneg_ne hneg_nn hneg_noLin hneg_noSC
      exact ⟨planes, h1', fun K hK hvan => h2' K hK fun v hv => by rw [map_neg, eval_detPoly, hvan v hv, neg_zero]⟩
  obtain ⟨planes, hplanes_dim, hplanes_cov⟩ := hex_planes
  -- Step 3: Finite rank-≤-2 covers R₂ (frontal), B₂ (modeB), A₂ (modeA)!
  obtain ⟨R₂, hR₂_prop, hR₂⟩ := exists_finite_rankLeTwo_cover T (leafMatrix_injective_of_not_deg T hnd)
    (fun h => hnd (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h)))))))
  obtain ⟨B₂, hB₂_prop, hB₂⟩ := exists_finite_rankLeTwo_cover (modeB T) (leafMatrix_modeB_injective_of_not_deg T hnd)
    (fun h => hnd (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))))))
  obtain ⟨A₂, hA₂_prop, hA₂⟩ := exists_finite_rankLeTwo_cover (modeA T) (leafMatrix_modeA_injective_of_not_deg T hnd)
    (fun h => hnd (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))))))
  -- Step 4a: If any K ∈ planes is stabilized by all of ℝ⁴ ⇒ HasRankLe T 8!
  by_cases hPi_top : ∃ K ∈ planes, SemidefinitePfaffianBoxClosure.invariantCoefficients T K = ⊤
  · obtain ⟨K, hKPi, htop⟩ := hPi_top
    exact SemidefinitePfaffianBoxClosure.hasRankLe_of_full_stabilizer T h1 K (hplanes_dim K hKPi) htop
  push Not at hPi_top
  -- Step 4b: Check B₂ (modeB)
  by_cases hB₂_cyc : ∃ v ∈ B₂, ∀ x ∈ S_simple, (Div443.realKrylov (leafMatrix T x) v).det = 0
  · obtain ⟨v, hvB, hvan⟩ := hB₂_cyc
    exact modeB_van_rank8_of_simple_open T h1 S_simple hS_od hS_simp v (hB₂_prop v hvB).1 (hB₂_prop v hvB).2 hvan
  push Not at hB₂_cyc
  -- Step 4c: Check A₂ (modeA) via Tᵀ!
  let Tt : Tensor3 ℝ 4 4 4 := fun k => (T k).transpose
  have hTt_leaf (x : Fin 4 → ℝ) : leafMatrix Tt x = (leafMatrix T x).transpose := by
    simp [Tt, leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]
  have hTt_modeB : modeB Tt = modeA T := by
    funext i; ext j k; simp [Tt, modeB, modeA]
  have hS_simp_t (x : Fin 4 → ℝ) (hx : x ∈ S_simple) :
      ∃ (a b c d : ℝ) (P : Matrix (Fin 4) (Fin 4) ℝ),
        0 < b ∧ 0 < d ∧ (a ≠ c ∨ b ≠ d) ∧ P.det ≠ 0 ∧
        P⁻¹ * leafMatrix Tt x * P = Div443.spectralBlocks a b c d := by
    obtain ⟨a, b, c, d, P, hb, hd, hne, hP, hconj⟩ := hS_simp x hx
    let Jf : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![1, -1, 1, -1]
    have hJf2 : Jf * Jf = 1 := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [Jf, Matrix.mul_apply, Fin.sum_univ_four]
    have hJf_det : Jf.det = 1 := by simp [Jf, Matrix.det_diagonal, Fin.prod_univ_four]
    let Q : Matrix (Fin 4) (Fin 4) ℝ := P⁻¹.transpose * Jf
    have hPinv_det : P⁻¹.det ≠ 0 := by rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hP
    have hQ_det : Q.det ≠ 0 := by
      dsimp [Q]; rw [Matrix.det_mul, Matrix.det_transpose, hJf_det, mul_one]; exact hPinv_det
    have hQ_inv : Q⁻¹ = Jf * P.transpose := by
      apply Matrix.inv_eq_left_inv
      dsimp [Q]; rw [Matrix.mul_assoc, ← Matrix.mul_assoc P.transpose P⁻¹.transpose,
        ← Matrix.transpose_mul, Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP),
        Matrix.transpose_one, Matrix.one_mul, hJf2]
    refine ⟨a, b, c, d, Q, hb, hd, hne, hQ_det, ?_⟩
    rw [hQ_inv, hTt_leaf]
    have htr : P.transpose * (leafMatrix T x).transpose * P⁻¹.transpose = (Div443.spectralBlocks a b c d).transpose := by
      rw [← hconj, Matrix.transpose_mul, Matrix.transpose_mul, Matrix.mul_assoc]
    calc Jf * P.transpose * (leafMatrix T x).transpose * (P⁻¹.transpose * Jf)
        = Jf * (P.transpose * (leafMatrix T x).transpose * P⁻¹.transpose) * Jf := by simp only [Matrix.mul_assoc]
      _ = Jf * (Div443.spectralBlocks a b c d).transpose * Jf := by rw [htr]
      _ = Div443.spectralBlocks a b c d := by
          ext i j; fin_cases i <;> fin_cases j <;>
            simp [Jf, Div443.spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four]
  by_cases hA₂_cyc : ∃ u ∈ A₂, ∀ x ∈ S_simple, (Div443.realKrylov (leafMatrix Tt x) u).det = 0
  · obtain ⟨u, huA, hvan⟩ := hA₂_cyc
    have hrk : HasRankLe Tt 8 := modeB_van_rank8_of_simple_open Tt
      (SemidefinitePfaffianBoxClosure.one_mem_span_transpose T h1) S_simple hS_od hS_simp_t u
      (hA₂_prop u huA).1 (by rw [hTt_modeB]; exact (hA₂_prop u huA).2) hvan
    simpa [Tt, Matrix.transpose_transpose] using hasRankLe_transpose hrk
  push Not at hA₂_cyc
  -- Step 5: Construct the nonempty open set U₂ ⊆ S_simple!
  let U_planes : Set (Fin 4 → ℝ) := ⋂ K ∈ planes, (SemidefinitePfaffianBoxClosure.invariantCoefficients T K : Set (Fin 4 → ℝ))ᶜ
  let U_B₂ : Set (Fin 4 → ℝ) := ⋂ v ∈ B₂, {x : Fin 4 → ℝ | MvPolynomial.eval x (krylovDetPoly T v) ≠ 0}
  let U_A₂ : Set (Fin 4 → ℝ) := ⋂ u ∈ A₂, {x : Fin 4 → ℝ | MvPolynomial.eval x (krylovDetPoly Tt u) ≠ 0}
  have hU_planes_od : IsOpen U_planes ∧ Dense U_planes :=
    isOpen_and_dense_iInter_finset planes _ fun K hK =>
      dense_compl_proper_submodule _ (hPi_top K hK)
  have hU_B₂_od : IsOpen U_B₂ ∧ Dense U_B₂ :=
    isOpen_and_dense_iInter_finset B₂ _ fun v hv =>
      dense_mvPoly_ne_zero (krylovDetPoly T v) fun h0 => by
        obtain ⟨x, _, hne⟩ := hB₂_cyc v hv
        apply hne; rw [← eval_krylovDetPoly, h0, map_zero]
  have hU_A₂_od : IsOpen U_A₂ ∧ Dense U_A₂ :=
    isOpen_and_dense_iInter_finset A₂ _ fun u hu =>
      dense_mvPoly_ne_zero (krylovDetPoly Tt u) fun h0 => by
        obtain ⟨x, _, hne⟩ := hA₂_cyc u hu
        apply hne; rw [← eval_krylovDetPoly, h0, map_zero]
  let U₂ : Set (Fin 4 → ℝ) := S_simple ∩ U_planes ∩ U_B₂ ∩ U_A₂
  have hU₂_open : IsOpen U₂ := ((hS_od.1.inter hU_planes_od.1).inter hU_B₂_od.1).inter hU_A₂_od.1
  have hU₂_ne : U₂.Nonempty := by
    have h12 : IsOpen (S_simple ∩ U_planes) ∧ Dense (S_simple ∩ U_planes) :=
      ⟨hS_od.1.inter hU_planes_od.1, dense_iff_inter_open.mpr fun V hV hVne => by
        obtain ⟨y, hyV, hy1⟩ := dense_iff_inter_open.mp hS_od.2 V hV hVne
        obtain ⟨z, ⟨hzV, hz1⟩, hz2⟩ := dense_iff_inter_open.mp hU_planes_od.2 (V ∩ S_simple) (hV.inter hS_od.1) ⟨y, hyV, hy1⟩
        exact ⟨z, hzV, hz1, hz2⟩⟩
    have h123 : IsOpen (S_simple ∩ U_planes ∩ U_B₂) ∧ Dense (S_simple ∩ U_planes ∩ U_B₂) :=
      ⟨h12.1.inter hU_B₂_od.1, dense_iff_inter_open.mpr fun V hV hVne => by
        obtain ⟨y, hyV, hy1⟩ := dense_iff_inter_open.mp h12.2 V hV hVne
        obtain ⟨z, ⟨hzV, hz1⟩, hz2⟩ := dense_iff_inter_open.mp hU_B₂_od.2 (V ∩ (S_simple ∩ U_planes)) (hV.inter h12.1) ⟨y, hyV, hy1⟩
        exact ⟨z, hzV, hz1, hz2⟩⟩
    obtain ⟨y, _, hy1⟩ := dense_iff_inter_open.mp h123.2 Set.univ isOpen_univ ⟨0, trivial⟩
    obtain ⟨z, ⟨_, hz1⟩, hz2⟩ := dense_iff_inter_open.mp hU_A₂_od.2 (Set.univ ∩ (S_simple ∩ U_planes ∩ U_B₂))
      (isOpen_univ.inter h123.1) ⟨y, trivial, hy1⟩
    exact ⟨z, hz1, hz2⟩
  -- Step 6: Global dispatch on U₂ via local_caseH_or_caseP_at_U2!
  let R₂_rk2 : Finset (Fin 4 → ℝ) := R₂.filter fun p => (leafMatrix T p).rank = 2
  have hlocal (x : Fin 4 → ℝ) (hx : x ∈ U₂) :
      HasRankLe T 8 ∨ ∃ p ∈ R₂_rk2, ∀ v ∈ LinearMap.ker (leafMatrix T p).mulVecLin,
        leafMatrix T x *ᵥ v ∈ LinearMap.ker (leafMatrix T p).mulVecLin := by
    have hxS : x ∈ S_simple := hx.1.1.1
    have hx_Δ : MvPolynomial.eval (fun j : Fin 3 => (B⁻¹ *ᵥ x) j.succ) Δ ≠ 0 := by
      rw [← hΔ_pull_eval]; exact hxS
    have hxPi : ∀ K ∈ planes, x ∉ SemidefinitePfaffianBoxClosure.invariantCoefficients T K := by
      intro K hK; have := Set.mem_iInter.mp hx.1.1.2 K; simpa [hK] using this
    have hxB₂ : ∀ v ∈ B₂, (Div443.realKrylov (leafMatrix T x) v).det ≠ 0 := by
      intro v hv; have := Set.mem_iInter.mp hx.1.2 v; rw [← eval_krylovDetPoly]; simpa [hv] using this
    have hxA₂ : ∀ u ∈ A₂, (Div443.realKrylov (leafMatrix Tt x) u).det ≠ 0 := by
      intro u hu; have := Set.mem_iInter.mp hx.2 u; rw [← eval_krylovDetPoly]; simpa [hu] using this
    obtain ⟨a, b, c, d, P, hb, hd, hne, hP, hconj⟩ := hS_simp x hxS
    exact local_caseH_or_caseP_at_U2 T hnn h1 hnd hbox B Δ hB_det hB1 hΔ_van
      planes hplanes_cov hdetB_sign R₂ hR₂_prop hR₂ B₂ hB₂ A₂ hA₂ x hx_Δ hxPi hxB₂ hxA₂
      a b c d P hb hd hne hP hconj
  by_cases hH_any : ∃ x ∈ U₂, HasRankLe T 8
  · exact hH_any.choose_spec.2
  · push Not at hH_any
    have hcov_U₂ (x : Fin 4 → ℝ) (hx : x ∈ U₂) :
        (∃ p : R₂_rk2, ∀ v ∈ LinearMap.ker (leafMatrix T p.1).mulVecLin,
          leafMatrix T x *ᵥ v ∈ LinearMap.ker (leafMatrix T p.1).mulVecLin) ∨
        (∃ j : Empty, ∀ v ∈ (⊥ : Submodule ℝ (Fin 4 → ℝ)), (leafMatrix T x).transpose *ᵥ v ∈ (⊥ : Submodule ℝ (Fin 4 → ℝ))) := by
      rcases hlocal x hx with hrk8 | ⟨p, hp, hinv⟩
      · exact (hH_any x hx hrk8).elim
      · exact Or.inl ⟨⟨p, hp⟩, hinv⟩
    exact SemidefinitePfaffianBoxClosure.hasRankLe_of_finite_invariant_cover T h1
      (fun p : R₂_rk2 => LinearMap.ker (leafMatrix T p.1).mulVecLin)
      (fun _ : Empty => ⊥)
      (fun p => by
        have hrk : (leafMatrix T p.1).rank = 2 := (Finset.mem_filter.mp p.2).2
        have hrn := (leafMatrix T p.1).mulVecLin.finrank_range_add_finrank_ker
        change (leafMatrix T p.1).rank + Module.finrank ℝ (LinearMap.ker (leafMatrix T p.1).mulVecLin) =
          Module.finrank ℝ (Fin 4 → ℝ) at hrn
        rw [hrk, Module.finrank_fin_fun] at hrn
        exact Nat.add_left_cancel (hrn.trans (show (4 : ℕ) = 2 + 2 by rfl)))
      (fun j => j.elim) U₂ hU₂_open hU₂_ne hcov_U₂

end Maxrank444.Real
