module

public import Maxrank444.Real.OvaloidCorollaryDSealed
public import Maxrank444.Real.TheoremKSealed
public import Maxrank444.Real.RealQuarticFactorizationDispatch
import Maxrank444.Real.MaxRankReal443
import Maxrank444.Real.MaxRankReal443Theorem
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

/-!
# Theorem K Box-Net to Regime Bridge

Bridges open-box Pfaffian-net persistence (`OvaloidCorollaryD.PfaffianNetRankLeOneOnBox`
and `PersistentPfaffianNet.PfaffianNetRankLeOneOnBox`) directly into
`PersistentPfaffianNet.TheoremKRegime` and `HasRankLe U 8` under the exact
audited R57 §2 / Audit #81 §§3, 6 scope (regular, sign-changing,
determinant-irreducible 4-spaces containing `1`).
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real

open OvaloidPointedCone

open Matrix Polynomial Set Filter Topology
open Maxrank444.Real.PersistentPfaffianNet

private abbrev MatK (K : Type*) := Matrix (Fin 4) (Fin 4) K
private abbrev σ23 : Equiv.Perm (Fin 4) := PersistentPfaffianNet.sigma

/-! ### Section 1: Equivalence of Box-Net Definitions and Cyclic Propagation -/

/-- Exact equivalence between the `OvaloidCorollaryD` and `PersistentPfaffianNet`
pointwise rank-≤-1 Pfaffian-net predicates. -/
public theorem pfaffianNetRankLeOneAt_iff
    (V : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ)) (M : Matrix (Fin 4) (Fin 4) ℝ) :
    OvaloidCorollaryD.PfaffianNetRankLeOneAt V M ↔
      PersistentPfaffianNet.PfaffianNetRankLeOneAt V M := by
  have hbilin (S₁ S₂ : MatK ℝ) :
      PersistentPfaffianNet.pfaffianBilin S₁ S₂ = 2 * Div443.pfaffianBilinear S₁ S₂ := by
    simp [PersistentPfaffianNet.pfaffianBilin, Div443.pfaffianBilinear]; ring
  constructor <;>
    intro h Ω₁ Ω₂ h1 h1M h2 h2M X₁ Y₁ X₂ Y₂ hX1 hY1 hX2 hY2
  · have h' := h Ω₁ Ω₂ h1 h1M h2 h2M X₁ Y₁ X₂ Y₂ hX1 hY1 hX2 hY2
    simp only [PersistentPfaffianNet.pfaffianMinorEq, hbilin, Div443.skewForm] at h' ⊢
    linear_combination 4 * h'
  · have h' := h Ω₁ Ω₂ h1 h1M h2 h2M X₁ Y₁ X₂ Y₂ hX1 hY1 hX2 hY2
    simp only [PersistentPfaffianNet.pfaffianMinorEq, hbilin, Div443.skewForm] at h' ⊢
    linear_combination h' / 4

/-- Exact equivalence between the `OvaloidCorollaryD` and `PersistentPfaffianNet`
open-box rank-≤-1 Pfaffian-net predicates. -/
public theorem pfaffianNetRankLeOneOnBox_iff (U : Tensor3 ℝ 4 4 4) :
    OvaloidCorollaryD.PfaffianNetRankLeOneOnBox U ↔
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox U := by
  constructor <;> rintro ⟨t₀, ε, hε, hnet⟩ <;> refine ⟨t₀, ε, hε, fun t ht => ?_⟩
  · exact (pfaffianNetRankLeOneAt_iff _ _).mp (hnet t ht)
  · exact (pfaffianNetRankLeOneAt_iff _ _).mpr (hnet t ht)

/-- Universal cyclic propagation: open-box Pfaffian-net persistence propagates
via `zariski_propagation_pfaffianNetRankLeOne` to every cyclic slice of `U`. -/
public theorem universal_cyclic_pfaffianNetRankLeOne_of_box
    (U : Tensor3 ℝ 4 4 4) (hbox : OvaloidCorollaryD.PfaffianNetRankLeOneOnBox U)
    (t : Fin 4 → ℝ) (c : Fin 4 → ℝ)
    (hcyc : (Div443.realKrylov (leafMatrix U t) c).det ≠ 0) :
    PersistentPfaffianNet.PfaffianNetRankLeOneAt
      (Submodule.span ℝ (Set.range U)) (leafMatrix U t) :=
  zariski_propagation_pfaffianNetRankLeOne U
    ((pfaffianNetRankLeOneOnBox_iff U).mp hbox) t c hcyc

/-! ### Section 2: Basis Normalization (`S 0 = 1`) and Slice-Equiv Transport -/

private theorem basis_first (v : Fin 4 → ℝ) (hv : v ≠ 0) :
    ∃ b : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ), b 0 = v := by
  classical
  have hs : LinearIndepOn ℝ id ({v} : Set (Fin 4 → ℝ)) :=
    (linearIndepOn_singleton_iff ℝ).mpr hv
  let b := Module.Basis.extend hs
  let e := b.indexEquiv (Pi.basisFun ℝ (Fin 4))
  let j : hs.extend (Set.subset_univ _) :=
    ⟨v, hs.subset_extend (Set.subset_univ _) (Set.mem_singleton v)⟩
  refine ⟨(b.reindex e).reindex (Equiv.swap (e j) 0), ?_⟩
  simp only [Module.Basis.reindex_apply, Equiv.symm_swap, Equiv.swap_apply_right,
    Equiv.symm_apply_apply]
  exact Module.Basis.extend_apply_self hs j

private theorem slice_equiv_inv_sum (T T' : Tensor3 ℝ 4 4 4) (R : MatK ℝ) (hR : R.det ≠ 0)
    (hrel : ∀ k : Fin 4, T' k = ∑ j, R k j • T j) (k : Fin 4) :
    ∑ j, R⁻¹ k j • T' j = T k := by
  have hinv : R⁻¹ * R = 1 := Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR)
  simp_rw [hrel, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]
  have hrow (l : Fin 4) : ∑ j, (R⁻¹ k j * R j l) • T l = (R⁻¹ * R) k l • T l := by
    rw [← Finset.sum_smul, Matrix.mul_apply]
  simp [hrow, hinv, Matrix.one_apply]

private theorem pfaffianNetRankLeOneOnBox_of_slice_equiv
    (T T' : Tensor3 ℝ 4 4 4) (R : MatK ℝ) (hR : R.det ≠ 0)
    (hrel : ∀ k : Fin 4, T' k = ∑ j, R k j • T j)
    (hbox : PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T) :
    PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T' := by
  obtain ⟨t₀, ε, hε, hnet⟩ := hbox
  have hspan : Submodule.span ℝ (Set.range T') = Submodule.span ℝ (Set.range T) := by
    apply le_antisymm
    · refine Submodule.span_le.mpr ?_
      rintro _ ⟨k, rfl⟩; rw [hrel k]
      exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)
    · refine Submodule.span_le.mpr ?_
      rintro _ ⟨j, rfl⟩; rw [← slice_equiv_inv_sum T T' R hR hrel j]
      exact Submodule.sum_mem _ fun k _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩)
  let t₀' : Fin 4 → ℝ := t₀ ᵥ* R⁻¹
  have hcont : Continuous (fun t : Fin 4 → ℝ => t ᵥ* R) :=
    continuous_pi fun i => by simp only [Matrix.vecMul, dotProduct, Fin.sum_univ_four]; fun_prop
  have hRR : t₀' ᵥ* R = t₀ := by
    simp [t₀', Matrix.vecMul_vecMul, Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR)]
  have hev : ∀ᶠ t : Fin 4 → ℝ in 𝓝 t₀', ∀ i, |(t ᵥ* R) i - t₀ i| < ε := by
    have hopen : IsOpen {s : Fin 4 → ℝ | ∀ i, |s i - t₀ i| < ε} := by
      rw [show {s : Fin 4 → ℝ | ∀ i, |s i - t₀ i| < ε} =
        ⋂ i : Fin 4, {s | |s i - t₀ i| < ε} by ext s; simp]
      exact isOpen_iInter_of_finite fun i =>
        isOpen_lt (((continuous_apply i).sub continuous_const).abs) continuous_const
    exact (hopen.preimage hcont).mem_nhds (by simp [hRR, hε])
  obtain ⟨ε', hε', hball⟩ := Metric.eventually_nhds_iff.mp hev
  refine ⟨t₀', ε', hε', fun t ht => ?_⟩
  have hdist : dist t t₀' < ε' := by
    rw [dist_pi_lt_iff hε']; intro i; simpa [Real.dist_eq] using ht i
  have hleaf : (∑ k, t k • T' k) = ∑ j, (t ᵥ* R) j • T j := by
    simp only [hrel, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← Finset.sum_smul]; congr 1
  rw [hspan, hleaf]
  exact hnet (t ᵥ* R) (hball hdist)

private def linPullback {K : Type*} [CommRing K] (M : MatK K) :
    MvPolynomial (Fin 4) K →ₐ[K] MvPolynomial (Fin 4) K :=
  MvPolynomial.aeval fun i => ∑ j : Fin 4, MvPolynomial.C (M i j) * MvPolynomial.X j

private theorem linPullback_comp {K : Type*} [CommRing K] (M N : MatK K)
    (F : MvPolynomial (Fin 4) K) :
    linPullback N (linPullback M F) = linPullback (M * N) F := by
  have hX (i : Fin 4) :
      linPullback N (linPullback M (MvPolynomial.X i)) = linPullback (M * N) (MvPolynomial.X i) := by
    simp only [linPullback, MvPolynomial.aeval_X, map_sum, map_mul, MvPolynomial.aeval_C,
      MvPolynomial.algebraMap_eq, Matrix.mul_apply, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => by ring
  induction F using MvPolynomial.induction_on with
  | C r => simp [linPullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp => rw [map_mul, map_mul, map_mul, hp, hX i]

private theorem linPullback_one {K : Type*} [CommRing K] (F : MvPolynomial (Fin 4) K) :
    linPullback (1 : MatK K) F = F := by
  induction F using MvPolynomial.induction_on with
  | C r => simp [linPullback]
  | add p q hp hq => simp [map_add, hp, hq]
  | mul_X p i hp => rw [map_mul, hp]; congr 1; simp [linPullback, Matrix.one_apply]

private def linPullbackEquiv {K : Type*} [Field K] (M : MatK K) (hM : M.det ≠ 0) :
    MvPolynomial (Fin 4) K ≃+* MvPolynomial (Fin 4) K where
  toFun := linPullback M
  invFun := linPullback M⁻¹
  left_inv F := by
    rw [linPullback_comp, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hM), linPullback_one]
  right_inv F := by
    rw [linPullback_comp, Matrix.nonsing_inv_mul M (isUnit_iff_ne_zero.mpr hM), linPullback_one]
  map_mul' := map_mul (linPullback M)
  map_add' := map_add (linPullback M)

public theorem irreducible_detPoly_of_slice_equiv
    (T T' : Tensor3 ℝ 4 4 4) (R : Matrix (Fin 4) (Fin 4) ℝ) (hR : R.det ≠ 0)
    (hrel : ∀ k : Fin 4, T' k = ∑ j, R k j • T j)
    (hirr : Irreducible (detPoly T)) : Irreducible (detPoly T') := by
  have heq : detPoly T' = linPullback R.transpose (detPoly T) := by
    apply MvPolynomial.funext; intro x
    rw [eval_detPoly]
    have hev : MvPolynomial.eval x (linPullback R.transpose (detPoly T)) =
        MvPolynomial.eval (R.transpose *ᵥ x) (detPoly T) := by
      have hlin (F : MvPolynomial (Fin 4) ℝ) :
          MvPolynomial.eval x (linPullback R.transpose F) =
            MvPolynomial.eval (R.transpose *ᵥ x) F := by
        induction F using MvPolynomial.induction_on with
        | C r => simp [linPullback]
        | add p q hp hq => simp [map_add, hp, hq]
        | mul_X p i hp =>
          rw [map_mul, map_mul, map_mul, hp]; congr 1
          simp [linPullback, Matrix.mulVec, dotProduct]
      exact hlin (detPoly T)
    rw [hev, eval_detPoly]
    congr 1
    simp only [leafMatrix, hrel, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← Finset.sum_smul]; congr 1
    simp [Matrix.mulVec, dotProduct, mul_comm]
  rw [heq]
  have hRt : R.transpose.det ≠ 0 := by simpa using hR
  exact (MulEquiv.irreducible_iff (linPullbackEquiv R.transpose hRt).toMulEquiv).mpr hirr

/-! ### Section 3: Spectral Cover Irreducibility and Polynomial Bézout -/

private abbrev Poly4C := MvPolynomial (Fin 4) ℂ

private def Mpoly (S : Tensor3 ℝ 4 4 4) : MatK Poly4C :=
  ∑ k : Fin 4, (MvPolynomial.X k : Poly4C) • (S k).map (MvPolynomial.C.comp Complex.ofRealHom)

private def evPoly4C (t : Fin 4 → ℝ) : Poly4C →+* ℂ :=
  MvPolynomial.eval₂Hom (RingHom.id ℂ) (fun i => (t i : ℂ))

private theorem Mpoly_map_ev (S : Tensor3 ℝ 4 4 4) (t : Fin 4 → ℝ) :
    (Mpoly S).map (evPoly4C t) = (leafMatrix S t).map Complex.ofRealHom := by
  ext i j
  simp [Mpoly, leafMatrix, evPoly4C, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
    map_sum, map_mul]

private theorem charpoly_Mpoly_map_ev (S : Tensor3 ℝ 4 4 4) (t : Fin 4 → ℝ) :
    (Mpoly S).charpoly.map (evPoly4C t) = (leafMatrix S t).charpoly.map Complex.ofRealHom := by
  rw [← Matrix.charpoly_map (Mpoly S) (evPoly4C t), Mpoly_map_ev S t,
    ← Matrix.charpoly_map (leafMatrix S t) Complex.ofRealHom]

private def spectralInvolution : Polynomial Poly4C →+* Polynomial Poly4C :=
  Polynomial.eval₂RingHom
    (MvPolynomial.eval₂Hom (Polynomial.C.comp MvPolynomial.C)
      (fun k : Fin 4 =>
        if k = 0 then Polynomial.X - Polynomial.C (MvPolynomial.X 0 : Poly4C)
        else -Polynomial.C (MvPolynomial.X k : Poly4C)))
    Polynomial.X

private theorem spectralInvolution_C (p : Poly4C) :
    spectralInvolution (Polynomial.C p) =
      MvPolynomial.eval₂Hom (Polynomial.C.comp MvPolynomial.C)
        (fun k : Fin 4 =>
          if k = 0 then Polynomial.X - Polynomial.C (MvPolynomial.X 0 : Poly4C)
          else -Polynomial.C (MvPolynomial.X k : Poly4C)) p := by
  simp [spectralInvolution]

private theorem spectralInvolution_X : spectralInvolution Polynomial.X = Polynomial.X := by
  simp [spectralInvolution]

private theorem spectralInvolution_invol (f : Polynomial Poly4C) :
    spectralInvolution (spectralInvolution f) = f := by
  have hC (p : Poly4C) : spectralInvolution (spectralInvolution (Polynomial.C p)) = Polynomial.C p := by
    induction p using MvPolynomial.induction_on with
    | C z => simp [spectralInvolution_C]
    | add p q hp hq => simp only [map_add, hp, hq]
    | mul_X p k hp =>
      rw [map_mul, map_mul, map_mul, hp]; congr 1
      rw [spectralInvolution_C, MvPolynomial.eval₂Hom_X']
      split_ifs with hk
      · subst hk; simp [spectralInvolution_X, spectralInvolution_C]
      · rw [map_neg, spectralInvolution_C, MvPolynomial.eval₂Hom_X', ite_eq_right_iff.mpr (fun h => (hk h).elim), neg_neg]
  induction f using Polynomial.induction_on' with
  | add p q hp hq => simp only [map_add, hp, hq]
  | monomial n p =>
    rw [← Polynomial.C_mul_X_pow_eq_monomial, map_mul, map_mul, map_pow, map_pow,
      hC p, spectralInvolution_X, spectralInvolution_X]

private def spectralInvolutionEquiv : Polynomial Poly4C ≃+* Polynomial Poly4C where
  toFun := spectralInvolution
  invFun := spectralInvolution
  left_inv := spectralInvolution_invol
  right_inv := spectralInvolution_invol
  map_mul' := map_mul spectralInvolution
  map_add' := map_add spectralInvolution

private theorem spectralInvolution_detPoly (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = 1) :
    spectralInvolution (Polynomial.C ((detPoly S).map Complex.ofRealHom)) = (Mpoly S).charpoly := by
  have hdet : Polynomial.C ((detPoly S).map Complex.ofRealHom) =
      ((Mpoly S).map Polynomial.C).det := by
    rw [detPoly, RingHom.map_det, RingHom.map_det]
    congr 1; ext i j
    simp [Mpoly, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, map_sum, map_mul]
  rw [hdet, RingHom.map_det, Matrix.charpoly]
  congr 1; ext i j
  rw [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.map_apply, Matrix.charmatrix_apply]
  have hS0 (a b : Fin 4) : (S 0) a b = if a = b then 1 else 0 := by rw [h0, Matrix.one_apply]
  simp only [Mpoly, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, Matrix.map_apply,
    RingHom.comp_apply, Fin.sum_univ_four, map_add, map_mul, spectralInvolution_C,
    MvPolynomial.eval₂Hom_X', MvPolynomial.eval₂Hom_C,
    ↓reduceIte, show (1 : Fin 4) ≠ 0 by decide, show (2 : Fin 4) ≠ 0 by decide,
    show (3 : Fin 4) ≠ 0 by decide, hS0, Matrix.diagonal_apply]
  split_ifs with hij <;> simp [hij] <;> ring

private theorem irreducible_C_of_irreducible {A : Type*} [CommRing A] [IsDomain A]
    {p : A} (hp : Irreducible p) : Irreducible (Polynomial.C p) := by
  refine ⟨fun hu => hp.not_isUnit (by simpa using hu.map (Polynomial.evalRingHom (0 : A))),
    fun a b hab => ?_⟩
  have hp0 : Polynomial.C p ≠ 0 := fun h => hp.ne_zero (Polynomial.C_eq_zero.mp h)
  have hne : a ≠ 0 ∧ b ≠ 0 :=
    ⟨fun ha => hp0 (by rw [hab, ha, zero_mul]), fun hb => hp0 (by rw [hab, hb, mul_zero])⟩
  have hdeg := congrArg Polynomial.natDegree hab
  rw [Polynomial.natDegree_C, Polynomial.natDegree_mul hne.1 hne.2] at hdeg
  have ha0 : a = Polynomial.C (a.coeff 0) := Polynomial.eq_C_of_natDegree_eq_zero (by omega)
  have hb0 : b = Polynomial.C (b.coeff 0) := Polynomial.eq_C_of_natDegree_eq_zero (by omega)
  rw [ha0, hb0, ← map_mul] at hab
  rcases hp.isUnit_or_isUnit (Polynomial.C_injective hab) with hua | hub
  · left; rw [ha0]; exact hua.map Polynomial.C
  · right; rw [hb0]; exact hub.map Polynomial.C

private theorem irreducible_charpoly_Mpoly (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = 1)
    (hirrC : Irreducible ((detPoly S).map Complex.ofRealHom)) :
    Irreducible (Mpoly S).charpoly := by
  rw [← spectralInvolution_detPoly S h0]
  exact (MulEquiv.irreducible_iff spectralInvolutionEquiv.toMulEquiv).mpr
    (irreducible_C_of_irreducible hirrC)

private theorem bezout_of_not_dvd_monic_irred
    (χ P : Polynomial Poly4C) (hχ_irr : Irreducible χ) (hχ_mon : χ.Monic) (hndvd : ¬ χ ∣ P) :
    ∃ (A B : Polynomial Poly4C) (g : Poly4C), g ≠ 0 ∧ A * χ + B * P = Polynomial.C g := by
  classical
  let K := FractionRing Poly4C
  let ι : Poly4C →+* K := algebraMap Poly4C K
  have hι_inj : Function.Injective ι := IsFractionRing.injective Poly4C K
  have hχK_irr : Irreducible (χ.map ι) :=
    (Polynomial.IsPrimitive.irreducible_iff_irreducible_map_fraction_map hχ_mon.isPrimitive).mp hχ_irr
  have hndvdK : ¬ χ.map ι ∣ P.map ι := by
    intro hdvd
    have hmodK : (P %ₘ χ).map ι = 0 := by
      rw [Polynomial.map_modByMonic _ hχ_mon]
      exact (Polynomial.modByMonic_eq_zero_iff_dvd (hχ_mon.map ι)).mpr hdvd
    exact hndvd ((Polynomial.modByMonic_eq_zero_iff_dvd hχ_mon).mp
      (Polynomial.map_injective ι hι_inj (by simpa using hmodK)))
  let gK : Polynomial K := EuclideanDomain.gcd (χ.map ι) (P.map ι)
  have hgK_unit : IsUnit gK := by
    obtain ⟨q, hq⟩ := EuclideanDomain.gcd_dvd_left (χ.map ι) (P.map ι)
    rcases hχK_irr.isUnit_or_isUnit hq with hu | ⟨u, huq⟩
    · exact hu
    · exfalso; apply hndvdK
      have h1 : χ.map ι ∣ gK := ⟨↑u⁻¹, by
        calc gK = gK * 1 := (mul_one gK).symm
          _ = gK * (↑u * ↑u⁻¹) := by rw [Units.mul_inv]
          _ = (gK * q) * ↑u⁻¹ := by rw [← mul_assoc, huq]
          _ = χ.map ι * ↑u⁻¹ := by rw [hq]⟩
      exact h1.trans (EuclideanDomain.gcd_dvd_right (χ.map ι) (P.map ι))
  obtain ⟨u, hu⟩ := hgK_unit
  let AK : Polynomial K := ↑u⁻¹ * EuclideanDomain.gcdA (χ.map ι) (P.map ι)
  let BK : Polynomial K := ↑u⁻¹ * EuclideanDomain.gcdB (χ.map ι) (P.map ι)
  have hABK : AK * χ.map ι + BK * P.map ι = 1 := by
    have hbez := EuclideanDomain.gcd_eq_gcd_ab (χ.map ι) (P.map ι)
    calc AK * χ.map ι + BK * P.map ι
        = ↑u⁻¹ * (χ.map ι * EuclideanDomain.gcdA (χ.map ι) (P.map ι) +
            P.map ι * EuclideanDomain.gcdB (χ.map ι) (P.map ι)) := by dsimp [AK, BK]; ring
      _ = ↑u⁻¹ * gK := by rw [← hbez]
      _ = ↑u⁻¹ * ↑u := by rw [← hu]
      _ = 1 := Units.inv_mul u
  have hclear (Q : Polynomial K) :
      ∃ (d : Poly4C) (Q' : Polynomial Poly4C), d ≠ 0 ∧ Q'.map ι = Polynomial.C (ι d) * Q := by
    have hcoeff (i : ℕ) : ∃ n d : Poly4C, d ≠ 0 ∧ Q.coeff i = ι n / ι d := by
      obtain ⟨⟨n, d, hd⟩, heq⟩ := IsLocalization.surj (nonZeroDivisors Poly4C) (Q.coeff i)
      have hd0 : d ≠ 0 := mem_nonZeroDivisors_iff_ne_zero.mp hd
      refine ⟨n, d, hd0, ?_⟩
      rw [eq_div_iff (fun h => hd0 (hι_inj (by simpa using h)))]
      simpa [ι] using heq
    choose n d hd hnd using hcoeff
    let D : Poly4C := ∏ i ∈ Q.support, d i
    have hD0 : D ≠ 0 := Finset.prod_ne_zero_iff.mpr fun i _ => hd i
    let Q' : Polynomial Poly4C :=
      ∑ i ∈ Q.support, Polynomial.monomial i (n i * ∏ j ∈ Q.support.erase i, d j)
    refine ⟨D, Q', hD0, ?_⟩
    ext k
    rw [Polynomial.coeff_map, Polynomial.coeff_C_mul]
    have hQc : Q'.coeff k = ∑ i ∈ Q.support,
        (Polynomial.monomial i (n i * ∏ j ∈ Q.support.erase i, d j)).coeff k :=
      map_sum (Polynomial.lcoeff Poly4C k)
        (fun i => Polynomial.monomial i (n i * ∏ j ∈ Q.support.erase i, d j)) Q.support
    rw [hQc]
    simp_rw [Polynomial.coeff_monomial, Finsupp.single_apply]
    rw [Finset.sum_ite_eq']
    by_cases hk : k ∈ Q.support
    · simp only [hk, ↓reduceIte, map_mul, map_prod, hnd k]
      have hDmul : ι D = ι (d k) * ∏ j ∈ Q.support.erase k, ι (d j) := by
        simp only [D, map_prod]; rw [← Finset.mul_prod_erase Q.support _ hk]
      have hdk0 : ι (d k) ≠ 0 := fun h => hd k (hι_inj (by simpa using h))
      rw [hDmul]; field_simp [hdk0]
    · simp [hk, Polynomial.notMem_support_iff.mp hk]
  obtain ⟨d₁, A₁, hd₁, hA₁⟩ := hclear AK
  obtain ⟨d₂, B₁, hd₂, hB₁⟩ := hclear BK
  refine ⟨Polynomial.C d₂ * A₁, Polynomial.C d₁ * B₁, d₁ * d₂, mul_ne_zero hd₁ hd₂, ?_⟩
  apply Polynomial.map_injective ι hι_inj
  simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_C, map_mul, hA₁, hB₁]
  calc Polynomial.C (ι d₂) * (Polynomial.C (ι d₁) * AK) * χ.map ι +
        Polynomial.C (ι d₁) * (Polynomial.C (ι d₂) * BK) * P.map ι
      = Polynomial.C (ι d₁) * Polynomial.C (ι d₂) * (AK * χ.map ι + BK * P.map ι) := by ring
    _ = Polynomial.C (ι d₁) * Polynomial.C (ι d₂) := by rw [hABK, mul_one]

private theorem exists_separable_poly (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = 1)
    (hirrC : Irreducible ((detPoly S).map Complex.ofRealHom)) :
    ∃ g_sep : Poly4C, g_sep ≠ 0 ∧
      ∀ t : Fin 4 → ℝ, evPoly4C t g_sep ≠ 0 →
        ∀ z : ℂ, ((leafMatrix S t).charpoly.map Complex.ofRealHom).eval z = 0 →
          ((leafMatrix S t).charpoly.map Complex.ofRealHom).derivative.eval z ≠ 0 := by
  let χ := (Mpoly S).charpoly
  have hχ_irr : Irreducible χ := irreducible_charpoly_Mpoly S h0 hirrC
  have hχ_mon : χ.Monic := Matrix.charpoly_monic (Mpoly S)
  have hχ_deg : χ.natDegree = 4 := by simp [χ]
  have hderiv_ne : χ.derivative ≠ 0 := by
    intro hdz
    have hc := congrArg (fun p : Polynomial Poly4C => p.coeff 3) hdz
    rw [Polynomial.coeff_derivative, Polynomial.coeff_zero] at hc
    have hlc : χ.coeff 4 = 1 := by simpa [hχ_deg] using hχ_mon.coeff_natDegree
    rw [show (3 + 1 : ℕ) = 4 by norm_num, hlc, one_mul] at hc
    norm_num at hc
  have hndvd : ¬ χ ∣ χ.derivative := by
    rintro ⟨q, hq⟩
    have hq0 : q ≠ 0 := fun h => hderiv_ne (by rw [hq, h, mul_zero])
    have hd := congrArg Polynomial.natDegree hq
    rw [Polynomial.natDegree_mul hχ_mon.ne_zero hq0, hχ_deg] at hd
    have hle : χ.derivative.natDegree ≤ 3 := by
      have := Polynomial.natDegree_derivative_le χ; omega
    omega
  obtain ⟨A, B, g, hg, hbez⟩ := bezout_of_not_dvd_monic_irred χ χ.derivative hχ_irr hχ_mon hndvd
  refine ⟨g, hg, fun t hgt z hz hdz => ?_⟩
  have hmap := congrArg (Polynomial.eval z ∘ Polynomial.map (evPoly4C t)) hbez
  dsimp only [Function.comp_apply, χ] at hmap
  rw [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_mul, Polynomial.map_C,
    ← Polynomial.derivative_map, charpoly_Mpoly_map_ev S t,
    Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_mul, Polynomial.eval_C,
    hz, hdz, mul_zero, mul_zero, add_zero] at hmap
  exact hgt hmap.symm

private theorem mvPoly_eval_finSucc_R {n : ℕ} (P : MvPolynomial (Fin (n + 1)) ℝ)
    (x : ℝ) (y : Fin n → ℝ) :
    Polynomial.eval x ((MvPolynomial.finSuccEquiv ℝ n P).map (MvPolynomial.eval y)) =
      MvPolynomial.eval (Fin.cons x y) P := by
  induction P using MvPolynomial.induction_on with
  | C a =>
    have hC : MvPolynomial.finSuccEquiv ℝ n (MvPolynomial.C a) = Polynomial.C (MvPolynomial.C a) := by
      rw [← MvPolynomial.algebraMap_eq, AlgEquiv.commutes]; rfl
    simp [hC]
  | add p q hp hq => simp [hp, hq]
  | mul_X p i ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · simp [ih, MvPolynomial.finSuccEquiv_X_zero]
    · simp [ih, MvPolynomial.finSuccEquiv_X_succ]

private theorem mvPoly_eq_zero_of_box_R : ∀ {n : ℕ} (P : MvPolynomial (Fin n) ℝ)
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
    exact mvPoly_eq_zero_of_box_R ((MvPolynomial.finSuccEquiv ℝ n P).coeff d)
      (fun i => t₀ i.succ) ε hε fun y hy => by
        let q : Polynomial ℝ := (MvPolynomial.finSuccEquiv ℝ n P).map (MvPolynomial.eval y)
        have hq : q = 0 := Polynomial.eq_zero_of_infinite_isRoot _ <|
          (Set.Ioo_infinite (show t₀ 0 - ε < t₀ 0 + ε by linarith)).mono fun x hx => by
            change Polynomial.eval x q = 0; rw [mvPoly_eval_finSucc_R]
            exact h (Fin.cons x y) fun i => Fin.cases
              (by simpa using abs_sub_lt_iff.mpr ⟨by linarith [hx.2], by linarith [hx.1]⟩) hy i
        simpa [q] using congrArg (fun p : Polynomial ℝ => p.coeff d) hq

private theorem exists_pt_in_open_ne_zero (W : Set (Fin 4 → ℝ)) (hW_open : IsOpen W)
    (hW_ne : W.Nonempty) (g : Poly4C) (hg : g ≠ 0) :
    ∃ t ∈ W, evPoly4C t g ≠ 0 := by
  obtain ⟨t₀, ht₀⟩ := hW_ne
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hW_open t₀ ht₀
  let gRe : MvPolynomial (Fin 4) ℝ := ∑ d ∈ g.support, MvPolynomial.monomial d (g.coeff d).re
  let gIm : MvPolynomial (Fin 4) ℝ := ∑ d ∈ g.support, MvPolynomial.monomial d (g.coeff d).im
  have hev (t : Fin 4 → ℝ) :
      evPoly4C t g = Complex.ofReal (MvPolynomial.eval t gRe) +
        Complex.ofReal (MvPolynomial.eval t gIm) * Complex.I := by
    change MvPolynomial.eval (fun i => (t i : ℂ)) g = _
    rw [MvPolynomial.as_sum g]
    simp only [gRe, gIm, map_sum, MvPolynomial.eval_monomial, Complex.ofReal_sum,
      Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun d _ => ?_
    simp only [Complex.ofReal_mul, Complex.ofReal_pow, Finsupp.prod, Complex.ofReal_prod]
    have hre := (Complex.re_add_im (g.coeff d)).symm
    linear_combination (∏ x ∈ d.support, (t x : ℂ) ^ d x) * hre
  by_contra! hall
  have hRe0 : gRe = 0 := mvPoly_eq_zero_of_box_R gRe t₀ ε hε fun t ht => by
    have htW : t ∈ W := hball (by rw [Metric.mem_ball, dist_pi_lt_iff hε]; intro i; simpa [Real.dist_eq] using ht i)
    have h0 := hall t htW; rw [hev t] at h0
    simpa using congrArg Complex.re h0
  have hIm0 : gIm = 0 := mvPoly_eq_zero_of_box_R gIm t₀ ε hε fun t ht => by
    have htW : t ∈ W := hball (by rw [Metric.mem_ball, dist_pi_lt_iff hε]; intro i; simpa [Real.dist_eq] using ht i)
    have h0 := hall t htW; rw [hev t] at h0
    simpa using congrArg Complex.im h0
  apply hg; ext d
  have hcr := congrArg (fun p : MvPolynomial (Fin 4) ℝ => p.coeff d) hRe0
  have hci := congrArg (fun p : MvPolynomial (Fin 4) ℝ => p.coeff d) hIm0
  simp only [gRe, gIm, MvPolynomial.coeff_sum, MvPolynomial.coeff_monomial, Finset.sum_ite_eq',
    AddMonoidAlgebra.coeff_zero] at hcr hci
  by_cases hd : d ∈ g.support
  · simp only [hd, ↓reduceIte] at hcr hci
    exact Complex.ext hcr hci
  · exact MvPolynomial.notMem_support_iff.mp hd

private theorem continuous_evPoly4C (g : Poly4C) :
    Continuous (fun t : Fin 4 → ℝ => evPoly4C t g) := by
  induction g using MvPolynomial.induction_on with
  | C z => simp only [evPoly4C, MvPolynomial.eval₂Hom_C]; exact continuous_const
  | add p q hp hq => simp only [map_add]; exact hp.add hq
  | mul_X p k hp =>
    simp only [map_mul, evPoly4C, MvPolynomial.eval₂Hom_X']
    exact hp.mul (Complex.continuous_ofReal.comp (continuous_apply k))

/-! ### Section 4: `2R+1C` Frame Extraction and Cyclic Vector Construction -/

private theorem simple2R1C_dC_injective {M : MatK ℝ} (F : Simple2R1CFrame M) :
    Function.Injective (![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) := by
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp at hij ⊢
  · exact absurd hij F.hlam
  · exfalso; have := congrArg Complex.im hij; simp at this; exact F.hz this.symm
  · exfalso; have := congrArg Complex.im hij; simp at this; exact F.hz this
  · exact absurd hij.symm F.hlam
  · exfalso; have := congrArg Complex.im hij; simp at this; exact F.hz this.symm
  · exfalso; have := congrArg Complex.im hij; simp at this; exact F.hz this
  · exfalso; have := congrArg Complex.im hij; simp at this; exact F.hz this
  · exfalso; have := congrArg Complex.im hij; simp at this; exact F.hz this
  · exfalso; have := congrArg Complex.im hij; simp at this; exact F.hz (by linarith)
  · exfalso; have := congrArg Complex.im hij; simp at this; exact F.hz this
  · exfalso; have := congrArg Complex.im hij; simp at this; exact F.hz this
  · exfalso; have := congrArg Complex.im hij; simp at this; exact F.hz (by linarith)

private theorem charpoly_eval_eq_det_R (M : MatK ℝ) (r : ℝ) :
    M.charpoly.eval r = (r • (1 : MatK ℝ) - M).det := by
  rw [Matrix.eval_charpoly]; congr 1; ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h]

private theorem charpoly_eval_eq_det_C (M : MatK ℝ) (z : ℂ) :
    (M.charpoly.map Complex.ofRealHom).eval z =
      (z • (1 : MatK ℂ) - M.map Complex.ofRealHom).det := by
  rw [← Matrix.charpoly_map M Complex.ofRealHom, Matrix.eval_charpoly]
  congr 1; ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h]

private theorem simple_roots_distinct_C {p : Polynomial ℂ}
    (hsimp : ∀ z : ℂ, p.eval z = 0 → p.derivative.eval z ≠ 0)
    {r : Fin 4 → ℂ} (hfac : p = ∏ k : Fin 4, (Polynomial.X - Polynomial.C (r k))) :
    Function.Injective r := by
  intro i j hij; by_contra hne
  have h1 : (Polynomial.X - Polynomial.C (r i)) ^ 2 ∣ p := by
    rw [hfac, ← Finset.mul_prod_erase Finset.univ _ (Finset.mem_univ i)]
    have hj : j ∈ Finset.univ.erase i := Finset.mem_erase.mpr ⟨Ne.symm hne, Finset.mem_univ j⟩
    rw [← Finset.mul_prod_erase _ _ hj, ← hij, ← mul_assoc, ← sq]
    exact dvd_mul_right _ _
  obtain ⟨q, hq⟩ := h1
  have hr : p.eval (r i) = 0 := by rw [hq]; simp
  have hdr : p.derivative.eval (r i) = 0 := by
    rw [hq, Polynomial.derivative_mul, Polynomial.derivative_pow]; simp
  exact hsimp (r i) hr hdr

private theorem real_charpoly_4R_or_2R1C (M : MatK ℝ) (hdet : M.det < 0)
    (hsimp : ∀ z : ℂ, (M.charpoly.map Complex.ofRealHom).eval z = 0 →
      (M.charpoly.map Complex.ofRealHom).derivative.eval z ≠ 0) :
    (∃ (P : MatK ℝ) (d : Fin 4 → ℝ), P.det ≠ 0 ∧ P⁻¹ * M * P = diagonal d ∧ d 0 ≠ d 1) ∨
      Nonempty (Simple2R1CFrame M) := by
  classical
  let p := M.charpoly
  have hmon : p.Monic := Matrix.charpoly_monic M
  have hdeg : p.natDegree = 4 := by simp [p]
  have hlc : p.coeff 4 = 1 := by simpa [hdeg] using hmon.coeff_natDegree
  have hexp (t : ℝ) : p.eval t =
      t ^ 4 + p.coeff 3 * t ^ 3 + p.coeff 2 * t ^ 2 + p.coeff 1 * t + p.coeff 0 := by
    rw [Polynomial.eval_eq_sum_range' (n := 5) (by omega)]
    simp [Finset.sum_range_succ, hlc]; ring
  have hp0 : p.eval 0 < 0 := by
    rw [charpoly_eval_eq_det_R, zero_smul, zero_sub, Matrix.det_neg, Fintype.card_fin]
    norm_num; exact hdet
  let B : ℝ := 1 + |p.coeff 3| + |p.coeff 2| + |p.coeff 1| + |p.coeff 0|
  have hB1 : 1 ≤ B := by
    dsimp [B]
    linarith [abs_nonneg (p.coeff 3), abs_nonneg (p.coeff 2),
      abs_nonneg (p.coeff 1), abs_nonneg (p.coeff 0)]
  have hBpos : 0 < B := by linarith
  have hp_pos (t : ℝ) (ht : B ≤ |t|) : 0 < p.eval t := by
    have ht1 : 1 ≤ |t| := hB1.trans ht
    have ht2 : |t| ^ 2 ≤ |t| ^ 3 := by nlinarith [sq_nonneg |t|]
    have ht1' : |t| ≤ |t| ^ 3 := by nlinarith [sq_nonneg |t|]
    have h1' : (1 : ℝ) ≤ |t| ^ 3 := by nlinarith [sq_nonneg |t|]
    have hbound : |p.coeff 3 * t ^ 3 + p.coeff 2 * t ^ 2 + p.coeff 1 * t + p.coeff 0| ≤
        (B - 1) * |t| ^ 3 := by
      have h3 : |p.coeff 3 * t ^ 3| = |p.coeff 3| * |t| ^ 3 := by rw [abs_mul, abs_pow]
      have h2 : |p.coeff 2 * t ^ 2| ≤ |p.coeff 2| * |t| ^ 3 := by
        rw [abs_mul, abs_pow]; exact mul_le_mul_of_nonneg_left ht2 (abs_nonneg _)
      have h1 : |p.coeff 1 * t| ≤ |p.coeff 1| * |t| ^ 3 := by
        rw [abs_mul]; exact mul_le_mul_of_nonneg_left ht1' (abs_nonneg _)
      have h0 : |p.coeff 0| ≤ |p.coeff 0| * |t| ^ 3 := by nlinarith [abs_nonneg (p.coeff 0)]
      calc |p.coeff 3 * t ^ 3 + p.coeff 2 * t ^ 2 + p.coeff 1 * t + p.coeff 0|
          ≤ |p.coeff 3 * t ^ 3 + p.coeff 2 * t ^ 2 + p.coeff 1 * t| + |p.coeff 0| := abs_add_le _ _
        _ ≤ |p.coeff 3 * t ^ 3 + p.coeff 2 * t ^ 2| + |p.coeff 1 * t| + |p.coeff 0| := by
            linarith [abs_add_le (p.coeff 3 * t ^ 3 + p.coeff 2 * t ^ 2) (p.coeff 1 * t)]
        _ ≤ |p.coeff 3 * t ^ 3| + |p.coeff 2 * t ^ 2| + |p.coeff 1 * t| + |p.coeff 0| := by
            linarith [abs_add_le (p.coeff 3 * t ^ 3) (p.coeff 2 * t ^ 2)]
        _ ≤ (B - 1) * |t| ^ 3 := by dsimp [B]; linarith
    have ht4 : t ^ 4 = |t| ^ 4 := by rw [show (4 : ℕ) = 2 * 2 by rfl, pow_mul, pow_mul, sq_abs]
    rw [hexp t, ht4]
    have hlow := neg_abs_le (p.coeff 3 * t ^ 3 + p.coeff 2 * t ^ 2 + p.coeff 1 * t + p.coeff 0)
    have hgt : B * |t| ^ 3 ≤ |t| ^ 4 := by
      rw [show |t| ^ 4 = |t| * |t| ^ 3 by ring]
      exact mul_le_mul_of_nonneg_right ht (by positivity)
    have hpos3 : 0 < |t| ^ 3 := by positivity
    linarith
  obtain ⟨lam1, hlam1_mem, hlam1⟩ : ∃ x ∈ Set.Icc (0 : ℝ) B, p.eval x = 0 :=
    intermediate_value_Icc hBpos.le p.continuous.continuousOn
      ⟨hp0.le, (hp_pos B (by rw [abs_of_pos hBpos])).le⟩
  obtain ⟨lam2, hlam2_mem, hlam2⟩ : ∃ x ∈ Set.Icc (-B) (0 : ℝ), p.eval x = 0 :=
    intermediate_value_Icc' (by linarith : -B ≤ 0) p.continuous.continuousOn
      ⟨hp0.le, (hp_pos (-B) (by rw [abs_neg, abs_of_pos hBpos])).le⟩
  have hlam1_pos : 0 < lam1 := lt_of_le_of_ne hlam1_mem.1 (fun h => by rw [← h] at hlam1; linarith)
  have hlam2_neg : lam2 < 0 := lt_of_le_of_ne hlam2_mem.2 (fun h => by rw [h] at hlam2; linarith)
  have hlam12 : lam1 ≠ lam2 := by linarith
  obtain ⟨q, hq⟩ : (Polynomial.X - Polynomial.C lam1) * (Polynomial.X - Polynomial.C lam2) ∣ p :=
    (Polynomial.isCoprime_X_sub_C_of_isUnit_sub
      (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hlam12))).mul_dvd
      (Polynomial.dvd_iff_isRoot.mpr hlam1) (Polynomial.dvd_iff_isRoot.mpr hlam2)
  have h12_mon : ((Polynomial.X - Polynomial.C lam1) * (Polynomial.X - Polynomial.C lam2)).Monic :=
    (Polynomial.monic_X_sub_C lam1).mul (Polynomial.monic_X_sub_C lam2)
  have hq_mon : q.Monic := h12_mon.of_mul_monic_left (hq ▸ hmon)
  have h12_deg : ((Polynomial.X - Polynomial.C lam1) * (Polynomial.X - Polynomial.C lam2)).natDegree = 2 := by
    rw [Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero _) (Polynomial.X_sub_C_ne_zero _),
      Polynomial.natDegree_X_sub_C, Polynomial.natDegree_X_sub_C]
  have hq_deg : q.natDegree = 2 := by
    have h := congrArg Polynomial.natDegree hq
    rw [hdeg, Polynomial.natDegree_mul h12_mon.ne_zero hq_mon.ne_zero, h12_deg] at h; omega
  let b₁ := q.coeff 1; let c₁ := q.coeff 0
  have hq_form : q = Polynomial.X ^ 2 + Polynomial.C b₁ * Polynomial.X + Polynomial.C c₁ := by
    apply Polynomial.funext; intro t
    rw [Polynomial.eval_eq_sum_range' (n := 3) (by omega)]
    have hqlc : q.coeff 2 = 1 := by simpa [hq_deg] using hq_mon.coeff_natDegree
    simp [Finset.sum_range_succ, b₁, c₁, hqlc]; ring
  by_cases hdisc : 0 ≤ b₁ ^ 2 - 4 * c₁
  · left
    let r := Real.sqrt (b₁ ^ 2 - 4 * c₁)
    have hr2 : r ^ 2 = b₁ ^ 2 - 4 * c₁ := Real.sq_sqrt hdisc
    let d : Fin 4 → ℝ := ![lam1, lam2, (-b₁ + r) / 2, (-b₁ - r) / 2]
    have hq_split : q = (Polynomial.X - Polynomial.C (d 2)) * (Polynomial.X - Polynomial.C (d 3)) := by
      rw [hq_form]; apply Polynomial.funext; intro t
      simp only [d, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        Polynomial.eval_add, Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_pow,
        Polynomial.eval_X, Polynomial.eval_C]
      linear_combination hr2 / 4
    have hp_facC : p.map Complex.ofRealHom = ∏ k : Fin 4, (Polynomial.X - Polynomial.C (d k : ℂ)) := by
      rw [hq, hq_split]; simp [Fin.prod_univ_four, d, mul_assoc]
    have hd_inj : Function.Injective d := fun i j hij =>
      simple_roots_distinct_C hsimp hp_facC (congrArg Complex.ofReal hij)
    have heig (k : Fin 4) : Module.End.HasEigenvalue M.toLin' (d k) := by
      rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin', Polynomial.IsRoot]
      change p.eval (d k) = 0; rw [hq, hq_split]; fin_cases k <;> simp [d]
    choose v hv using fun k => (heig k).exists_hasEigenvector
    have hv_li : LinearIndependent ℝ v :=
      Module.End.eigenvectors_linearIndependent' M.toLin' d hd_inj v hv
    let P : MatK ℝ := fun i j => v j i
    have hP_det : P.det ≠ 0 := by
      intro h0; obtain ⟨c, hc0, hPc⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
      exact hc0 (funext (Fintype.linearIndependent_iff.mp hv_li c (by
        ext i; simpa [P, Matrix.mulVec, dotProduct, mul_comm] using congrFun hPc i)))
    have hMP : M * P = P * diagonal d := by
      ext i j; rw [Matrix.mul_diagonal, Matrix.mul_apply]
      simpa [P, Matrix.toLin'_apply, Matrix.mulVec, dotProduct, mul_comm] using
        congrFun (hv j).apply_eq_smul i
    refine ⟨P, d, hP_det, ?_, hlam12⟩
    rw [Matrix.mul_assoc, hMP, ← Matrix.mul_assoc,
      Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP_det), Matrix.one_mul]
  · right
    push Not at hdisc
    let z : ℂ := ⟨-b₁ / 2, Real.sqrt (4 * c₁ - b₁ ^ 2) / 2⟩
    have hz_ne : z.im ≠ 0 := (div_pos (Real.sqrt_pos.mpr (by linarith)) two_pos).ne'
    have hq_facC : q.map Complex.ofRealHom =
        (Polynomial.X - Polynomial.C z) * (Polynomial.X - Polynomial.C (star z)) := by
      rw [hq_form]; apply Polynomial.funext; intro w
      have hsum : z + star z = (-b₁ : ℂ) := Complex.ext (by simp [z]) (by simp [z])
      have hprod : z * star z = (c₁ : ℂ) := by
        rw [Complex.star_def, Complex.mul_conj]; apply Complex.ext
        · simp [Complex.normSq_apply, z]
          linear_combination (Real.sq_sqrt (show 0 ≤ 4 * c₁ - b₁ ^ 2 by linarith)) / 4
        · simp
      simp only [Polynomial.eval_map, Polynomial.eval₂_add, Polynomial.eval₂_mul,
        Polynomial.eval₂_X_pow, Polynomial.eval₂_C, Polynomial.eval₂_X, Polynomial.eval_mul,
        Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, Complex.ofRealHom_eq_coe]
      linear_combination w * hsum - hprod
    let dC : Fin 4 → ℂ := ![↑lam1, ↑lam2, z, star z]
    have hp_facC : p.map Complex.ofRealHom = ∏ k : Fin 4, (Polynomial.X - Polynomial.C (dC k)) := by
      rw [hq, Polynomial.map_mul, Polynomial.map_mul, hq_facC]
      simp [Fin.prod_univ_four, dC, mul_assoc]
    have hdC_inj : Function.Injective dC := simple_roots_distinct_C hsimp hp_facC
    obtain ⟨v0, hv0_ne, hv0⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr (by rw [← charpoly_eval_eq_det_R]; exact hlam1)
    obtain ⟨v1, hv1_ne, hv1⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr (by rw [← charpoly_eval_eq_det_R]; exact hlam2)
    have hdet_z : (z • (1 : MatK ℂ) - M.map Complex.ofRealHom).det = 0 := by
      rw [← charpoly_eval_eq_det_C, hp_facC]; simp [Fin.prod_univ_four, dC]
    obtain ⟨v2, hv2_ne, hv2⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet_z
    let R : MatK ℂ := fun i j =>
      match j with | 0 => (v0 i : ℂ) | 1 => (v1 i : ℂ) | 2 => v2 i | 3 => star (v2 i)
    have hR_real : ∀ i j, R i (σ23 j) = star (R i j) := by
      intro i j; fin_cases j <;> simp [R, σ23, PersistentPfaffianNet.sigma, Equiv.swap_apply_def]
    have hv0_eig : M *ᵥ v0 = lam1 • v0 := by
      rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero] at hv0; exact hv0.symm
    have hv1_eig : M *ᵥ v1 = lam2 • v1 := by
      rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero] at hv1; exact hv1.symm
    have hv2_eig : M.map Complex.ofRealHom *ᵥ v2 = z • v2 := by
      rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, sub_eq_zero] at hv2; exact hv2.symm
    have hv3_eig : M.map Complex.ofRealHom *ᵥ (fun i => star (v2 i)) = star z • (fun i => star (v2 i)) := by
      ext i
      simpa [Matrix.mulVec, dotProduct, star_sum, star_mul, mul_comm] using congrArg star (congrFun hv2_eig i)
    have hcol_eig (j : Fin 4) :
        Module.End.HasEigenvector (M.map Complex.ofRealHom).toLin' (dC j) (fun i => R i j) := by
      refine ⟨Module.End.mem_eigenspace_iff.mpr ?_, ?_⟩
      · fin_cases j
        · ext i; simpa [R, dC, Matrix.toLin'_apply, Matrix.mulVec, dotProduct] using
            congrArg Complex.ofReal (congrFun hv0_eig i)
        · ext i; simpa [R, dC, Matrix.toLin'_apply, Matrix.mulVec, dotProduct] using
            congrArg Complex.ofReal (congrFun hv1_eig i)
        · simpa [R, dC, Matrix.toLin'_apply] using hv2_eig
        · simpa [R, dC, Matrix.toLin'_apply] using hv3_eig
      · fin_cases j
        · intro h; exact hv0_ne (funext fun i => Complex.ofReal_eq_zero.mp (congrFun h i))
        · intro h; exact hv1_ne (funext fun i => Complex.ofReal_eq_zero.mp (congrFun h i))
        · exact hv2_ne
        · intro h; exact hv2_ne (funext fun i => star_eq_zero.mp (congrFun h i))
    have hR_li := Module.End.eigenvectors_linearIndependent' (M.map Complex.ofRealHom).toLin' dC hdC_inj _ hcol_eig
    have hR_det : IsUnit R.det := by
      rw [isUnit_iff_ne_zero]; intro h0
      obtain ⟨c, hc0, hRc⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
      exact hc0 (funext (Fintype.linearIndependent_iff.mp hR_li c (by
        ext i; simpa [Matrix.mulVec, dotProduct, mul_comm] using congrFun hRc i)))
    have hMR : M.map Complex.ofReal * R = R * diagonal dC := by
      ext i j; rw [Matrix.mul_diagonal]
      simpa [Matrix.toLin'_apply, Matrix.mulVec, dotProduct, Matrix.mul_apply, mul_comm] using
        congrFun (hcol_eig j).apply_eq_smul i
    exact ⟨⟨R, hR_det, hR_real, lam1, lam2, z, hlam12, hz_ne, by
      rw [eigenCoord, Matrix.mul_assoc, hMR, ← Matrix.mul_assoc,
        Matrix.nonsing_inv_mul R hR_det, Matrix.one_mul]⟩⟩

private theorem simple2R1CFrame_cyclic_vec {M : MatK ℝ} (F : Simple2R1CFrame M) :
    ∃ c : Fin 4 → ℝ, (Div443.realKrylov M c).det ≠ 0 := by
  let v1 : Fin 4 → ℂ := fun _ => 1
  let c : Fin 4 → ℝ := fun i => (F.R *ᵥ v1) i |>.re
  have hc_eq (i : Fin 4) : (c i : ℂ) = (F.R *ᵥ v1) i := by
    have hstar : star ((F.R *ᵥ v1) i) = (F.R *ᵥ v1) i := by
      change star (∑ k : Fin 4, F.R i k * 1) = ∑ k : Fin 4, F.R i k * 1
      calc star (∑ k : Fin 4, F.R i k * 1)
          = ∑ k : Fin 4, F.R i (σ23 k) * 1 := by simp [star_sum, F.hr]
        _ = ∑ k : Fin 4, F.R i k * 1 := Equiv.sum_comp σ23 (fun k => F.R i k * 1)
    exact Complex.conj_eq_iff_re.mp hstar
  let dC : Fin 4 → ℂ := ![↑F.lam1, ↑F.lam2, F.z, star F.z]
  have hMR : M.map Complex.ofReal * F.R = F.R * diagonal dC := by
    simpa only [eigenCoord, ← Matrix.mul_assoc, Matrix.mul_nonsing_inv F.R F.hR,
      Matrix.one_mul] using congrArg (F.R * ·) F.hM
  have hMpow (k : ℕ) : (M.map Complex.ofReal) ^ k * F.R = F.R * diagonal (fun i => dC i ^ k) := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [pow_succ, Matrix.mul_assoc, hMR, ← Matrix.mul_assoc, ih, Matrix.mul_assoc,
        Matrix.diagonal_mul_diagonal]
      congr 2
  have hmap_pow (k : ℕ) : (M ^ k).map Complex.ofRealHom = (M.map Complex.ofReal) ^ k := by
    induction k with
    | zero => ext i j; by_cases h : i = j <;> simp [h]
    | succ k ih =>
      rw [pow_succ, pow_succ, ← ih]; ext i j
      simp [Matrix.mul_apply]
  have hK : (Div443.realKrylov M c).map Complex.ofRealHom = F.R * Matrix.vandermonde dC := by
    ext i j
    have hpow : ((M ^ j.val *ᵥ c) i : ℂ) = (((M.map Complex.ofReal) ^ j.val * F.R) *ᵥ v1) i := by
      rw [← Matrix.mulVec_mulVec, ← show (fun k => (c k : ℂ)) = F.R *ᵥ v1 from funext hc_eq,
        ← hmap_pow j.val]
      simp [Matrix.mulVec, dotProduct]
    change ((M ^ j.val *ᵥ c) i : ℂ) = _
    rw [hpow, hMpow j.val]
    simp [Matrix.mulVec, dotProduct, Matrix.mul_apply, Matrix.diagonal_apply, Matrix.vandermonde_apply, v1]
  refine ⟨c, fun h0 => ?_⟩
  have hdet0 : ((Div443.realKrylov M c).map Complex.ofRealHom).det = 0 := by
    have := Complex.ofRealHom.map_det (Div443.realKrylov M c)
    rw [h0, map_zero] at this; exact this.symm
  rw [hK, Matrix.det_mul, Matrix.det_vandermonde] at hdet0
  have hvand : ∏ i : Fin 4, ∏ j ∈ Finset.Ioi i, (dC j - dC i) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun i _ => Finset.prod_ne_zero_iff.mpr fun j hj =>
      sub_ne_zero.mpr fun h => (Finset.mem_Ioi.mp hj).ne' (simple2R1C_dC_injective F h)
  exact mul_ne_zero (isUnit_iff_ne_zero.mp F.hR) hvand hdet0

/-! ### Section 5: Physical-to-Eigenframe Pfaffian Net Conversion -/

private def wedgeMatK {K : Type*} [CommRing K] (P : MatK K) (a b : Fin 4) : MatK K :=
  fun i j => P a i * P b j - P b i * P a j

private theorem pfaffian_congruence_commRing {K : Type*} [CommRing K] (P S : MatK K)
    (hS : S.transpose = -S) (hdiag : ∀ i : Fin 4, S i i = 0) :
    pfaffian (P.transpose * S * P) = P.det * pfaffian S := by
  have hs (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
  have hdec : P.transpose * S * P =
      S 0 1 • wedgeMatK P 0 1 + S 0 2 • wedgeMatK P 0 2 + S 0 3 • wedgeMatK P 0 3 +
      S 1 2 • wedgeMatK P 1 2 + S 1 3 • wedgeMatK P 1 3 + S 2 3 • wedgeMatK P 2 3 := by
    ext i j
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_four,
      Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, wedgeMatK,
      hdiag 0, hdiag 1, hdiag 2, hdiag 3, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3]
    ring
  have hsum6 (c0 c1 c2 c3 c4 c5 : K) (W0 W1 W2 W3 W4 W5 : MatK K) :
      pfaffian (c0 • W0 + c1 • W1 + c2 • W2 + c3 • W3 + c4 • W4 + c5 • W5) =
        c0 ^ 2 * pfaffian W0 + c1 ^ 2 * pfaffian W1 + c2 ^ 2 * pfaffian W2 +
        c3 ^ 2 * pfaffian W3 + c4 ^ 2 * pfaffian W4 + c5 ^ 2 * pfaffian W5 +
        (c0 * c1 * pfaffianBilin W0 W1 + c0 * c2 * pfaffianBilin W0 W2 +
         c0 * c3 * pfaffianBilin W0 W3 + c0 * c4 * pfaffianBilin W0 W4 +
         c0 * c5 * pfaffianBilin W0 W5 + c1 * c2 * pfaffianBilin W1 W2 +
         c1 * c3 * pfaffianBilin W1 W3 + c1 * c4 * pfaffianBilin W1 W4 +
         c1 * c5 * pfaffianBilin W1 W5 + c2 * c3 * pfaffianBilin W2 W3 +
         c2 * c4 * pfaffianBilin W2 W4 + c2 * c5 * pfaffianBilin W2 W5 +
         c3 * c4 * pfaffianBilin W3 W4 + c3 * c5 * pfaffianBilin W3 W5 +
         c4 * c5 * pfaffianBilin W4 W5) := by
    simp only [pfaffian, pfaffianBilin, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring
  have hw0 (a b : Fin 4) : pfaffian (wedgeMatK P a b) = 0 := by simp [pfaffian, wedgeMatK]; ring
  have hbz (a b c d : Fin 4) (h : a = c ∨ a = d ∨ b = c ∨ b = d) :
      pfaffianBilin (wedgeMatK P a b) (wedgeMatK P c d) = 0 := by
    rcases h with rfl | rfl | rfl | rfl <;> simp [pfaffianBilin, wedgeMatK] <;> ring
  have hb05 : pfaffianBilin (wedgeMatK P 0 1) (wedgeMatK P 2 3) = P.det := by
    rw [Matrix.det_succ_row_zero]
    simp [pfaffianBilin, wedgeMatK, Fin.sum_univ_succ, Matrix.det_fin_three,
      Matrix.submatrix_apply, Fin.succAbove]; ring
  have hb14 : pfaffianBilin (wedgeMatK P 0 2) (wedgeMatK P 1 3) = -P.det := by
    rw [Matrix.det_succ_row_zero]
    simp [pfaffianBilin, wedgeMatK, Fin.sum_univ_succ, Matrix.det_fin_three,
      Matrix.submatrix_apply, Fin.succAbove]; ring
  have hb23 : pfaffianBilin (wedgeMatK P 0 3) (wedgeMatK P 1 2) = P.det := by
    rw [Matrix.det_succ_row_zero]
    simp [pfaffianBilin, wedgeMatK, Fin.sum_univ_succ, Matrix.det_fin_three,
      Matrix.submatrix_apply, Fin.succAbove]; ring
  rw [hdec, hsum6]
  simp only [hw0, hbz 0 1 0 2 (by decide), hbz 0 1 0 3 (by decide), hbz 0 1 1 2 (by decide),
    hbz 0 1 1 3 (by decide), hbz 0 2 0 3 (by decide), hbz 0 2 1 2 (by decide),
    hbz 0 2 2 3 (by decide), hbz 0 3 1 3 (by decide), hbz 0 3 2 3 (by decide),
    hbz 1 2 1 3 (by decide), hbz 1 2 2 3 (by decide), hbz 1 3 2 3 (by decide),
    hb05, hb14, hb23]
  unfold pfaffian; ring

private theorem pfaffianBilin_congruence_C (P S₁ S₂ : MatK ℂ)
    (h₁ : S₁.transpose = -S₁) (h₂ : S₂.transpose = -S₂) :
    pfaffianBilin (P.transpose * S₁ * P) (P.transpose * S₂ * P) =
      P.det * pfaffianBilin S₁ S₂ := by
  have hd (S : MatK ℂ) (hS : S.transpose = -S) (i : Fin 4) : S i i = 0 := by
    have := congrFun (congrFun hS i) i
    simp only [Matrix.transpose_apply, Matrix.neg_apply] at this
    exact (mul_eq_zero.mp (show (2 : ℂ) * S i i = 0 by linear_combination this)).resolve_left (by norm_num)
  have hpol (A B : MatK ℂ) : pfaffianBilin A B = pfaffian (A + B) - pfaffian A - pfaffian B := by
    simp [pfaffianBilin, pfaffian]; ring
  have hadd : P.transpose * (S₁ + S₂) * P = P.transpose * S₁ * P + P.transpose * S₂ * P := by
    simp [Matrix.mul_add, Matrix.add_mul]
  have hsum : (S₁ + S₂).transpose = -(S₁ + S₂) := by simp [Matrix.transpose_add, h₁, h₂]; abel
  rw [hpol, hpol, ← hadd,
    pfaffian_congruence_commRing P (S₁ + S₂) hsum (hd _ hsum),
    pfaffian_congruence_commRing P S₁ h₁ (hd _ h₁),
    pfaffian_congruence_commRing P S₂ h₂ (hd _ h₂)]
  ring

private theorem frame_inv_reality_bridge {M : MatK ℝ} (F : Simple2R1CFrame M) :
    ∀ i j, F.R⁻¹ (σ23 i) j = star (F.R⁻¹ i j) := by
  let S : MatK ℂ := fun i j => star (F.R⁻¹ (σ23 i) j)
  have hS : S * F.R = 1 := by
    ext i j
    have he := congrArg (fun A : MatK ℂ => star (A (σ23 i) (σ23 j)))
      (Matrix.nonsing_inv_mul F.R F.hR)
    change (∑ k, star (F.R⁻¹ (σ23 i) k) * F.R k j) = _
    simpa [Matrix.mul_apply, F.hr, star_sum, star_mul,
      Matrix.one_apply, σ23.injective.eq_iff, mul_comm] using he
  have he : S = F.R⁻¹ := by
    calc S = S * (F.R * F.R⁻¹) := by rw [Matrix.mul_nonsing_inv F.R F.hR, mul_one]
      _ = F.R⁻¹ := by rw [← mul_assoc, hS, one_mul]
  intro i j; exact (star_eq_iff_star_eq.mp (congrArg (fun A : MatK ℂ => A i j) he)).symm

private def sixMonomialEval (w : Fin 4 → ℂ) (v : Fin 6 → ℂ) : ℂ :=
  -(w 0 * w 1 * v 0) + w 0 * w 2 * v 1 - w 0 * w 3 * v 2 -
    w 1 * w 2 * v 3 + w 1 * w 3 * v 4 - w 2 * w 3 * v 5

private theorem sixMonomialEval_eq_zero_of_sigmaReal (v : Fin 6 → ℂ)
    (h : ∀ w : Fin 4 → ℂ, (∀ i, w (σ23 i) = star (w i)) → sixMonomialEval w v = 0) :
    v = 0 := by
  have hsr (a b : ℝ) (z : ℂ) :
      ∀ i : Fin 4, (![↑a, ↑b, z, star z] : Fin 4 → ℂ) (σ23 i) =
        star ((![↑a, ↑b, z, star z] : Fin 4 → ℂ) i) := by
    intro i; fin_cases i <;> simp [σ23, PersistentPfaffianNet.sigma, Equiv.swap_apply_def]
  have e1 := h ![1, 1, 0, 0] (by simpa using hsr 1 1 0)
  have e2 := h ![0, 0, 1, 1] (by simpa using hsr 0 0 1)
  have e3 := h ![1, 0, 1, 1] (by simpa using hsr 1 0 1)
  have e4 := h ![1, 0, Complex.I, -Complex.I] (by simpa using hsr 1 0 Complex.I)
  have e5 := h ![0, 1, 1, 1] (by simpa using hsr 0 1 1)
  have e6 := h ![0, 1, Complex.I, -Complex.I] (by simpa using hsr 0 1 Complex.I)
  simp only [sixMonomialEval, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, mul_zero, zero_mul, one_mul,
    neg_zero, sub_zero, add_zero, zero_sub, zero_add] at e1 e2 e3 e4 e5 e6
  have hv0 : v 0 = 0 := by linear_combination -e1
  have hv5 : v 5 = 0 := by linear_combination -e2
  rw [hv5] at e3 e4 e5 e6
  have hv12_sub : v 1 - v 2 = 0 := by linear_combination e3
  have hv12_add : v 1 + v 2 = 0 :=
    (mul_eq_zero.mp (show Complex.I * (v 1 + v 2) = 0 by linear_combination e4)).resolve_left Complex.I_ne_zero
  have hv34_sub : -v 3 + v 4 = 0 := by linear_combination e5
  have hv34_add : -v 3 - v 4 = 0 :=
    (mul_eq_zero.mp (show Complex.I * (-v 3 - v 4) = 0 by linear_combination e6)).resolve_left Complex.I_ne_zero
  ext k; simp only [Pi.zero_apply]; fin_cases k
  · exact hv0
  · change v 1 = 0; linear_combination (hv12_sub + hv12_add) / 2
  · change v 2 = 0; linear_combination (hv12_add - hv12_sub) / 2
  · change v 3 = 0; linear_combination (-hv34_sub - hv34_add) / 2
  · change v 4 = 0; linear_combination (hv34_sub - hv34_add) / 2
  · exact hv5

private theorem sigmaReal_symmetrizer_from_frame {M : MatK ℝ} (F : Simple2R1CFrame M)
    (w : Fin 4 → ℂ) (hw : ∀ i, w (σ23 i) = star (w i)) :
    ∃ Ω : MatK ℝ, Ω.IsSymm ∧ Ω * M = M.transpose * Ω ∧
      F.R.transpose * Ω.map Complex.ofReal * F.R = diagonal w := by
  let ΩC : MatK ℂ := (F.R⁻¹).transpose * diagonal w * F.R⁻¹
  have hΩC_real (i j : Fin 4) : star (ΩC i j) = ΩC i j := by
    have hentry : ΩC i j = ∑ k : Fin 4, F.R⁻¹ k i * (w k * F.R⁻¹ k j) := by
      simp [ΩC, Matrix.mul_apply, Matrix.diagonal_apply, mul_assoc]
    rw [hentry]
    calc star (∑ k : Fin 4, F.R⁻¹ k i * (w k * F.R⁻¹ k j))
        = ∑ k : Fin 4, F.R⁻¹ (σ23 k) i * (w (σ23 k) * F.R⁻¹ (σ23 k) j) := by
          simp only [star_sum, star_mul, frame_inv_reality_bridge F, hw, mul_comm, mul_left_comm]
      _ = ∑ k : Fin 4, F.R⁻¹ k i * (w k * F.R⁻¹ k j) :=
          Equiv.sum_comp σ23 (fun k => F.R⁻¹ k i * (w k * F.R⁻¹ k j))
  let Ω : MatK ℝ := fun i j => (ΩC i j).re
  have hΩ_map : Ω.map Complex.ofReal = ΩC := by
    ext i j; exact Complex.conj_eq_iff_re.mp (hΩC_real i j)
  have hΩ_cong : F.R.transpose * Ω.map Complex.ofReal * F.R = diagonal w := by
    rw [hΩ_map]; dsimp [ΩC]
    have hRt : F.R.transpose * (F.R⁻¹).transpose = 1 := by
      rw [← Matrix.transpose_mul, Matrix.nonsing_inv_mul F.R F.hR, Matrix.transpose_one]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc F.R.transpose (F.R⁻¹).transpose, hRt, Matrix.one_mul,
      Matrix.nonsing_inv_mul F.R F.hR, Matrix.mul_one]
  refine ⟨Ω, ?_, ?_, hΩ_cong⟩
  · ext i j; apply Complex.ofReal_injective
    have hsymC : ΩC.transpose = ΩC := by dsimp [ΩC]; simp [Matrix.transpose_mul, Matrix.mul_assoc]
    simpa [Matrix.map_apply, Matrix.transpose_apply] using
      (congrFun (congrFun hΩ_map j) i).trans ((congrFun (congrFun hsymC i) j).trans (congrFun (congrFun hΩ_map i) j).symm)
  · apply Matrix.map_injective (f := Complex.ofRealHom) Complex.ofReal_injective
    have hmul_map (A B : MatK ℝ) : (A * B).map Complex.ofRealHom = A.map Complex.ofReal * B.map Complex.ofReal := by
      ext i j; simp [Matrix.mul_apply]
    change (Ω * M).map Complex.ofRealHom = (M.transpose * Ω).map Complex.ofRealHom
    rw [hmul_map, hmul_map, hΩ_map]
    change ΩC * M.map Complex.ofReal = (M.map Complex.ofReal).transpose * ΩC
    have hMR : M.map Complex.ofReal * F.R = F.R * diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z] := by
      simpa only [eigenCoord, ← Matrix.mul_assoc, Matrix.mul_nonsing_inv F.R F.hR,
        Matrix.one_mul] using congrArg (F.R * ·) F.hM
    have hMinv : F.R⁻¹ * M.map Complex.ofReal = diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z] * F.R⁻¹ := by
      simpa only [Matrix.mul_assoc, Matrix.mul_nonsing_inv F.R F.hR, Matrix.mul_one,
        ← Matrix.mul_assoc F.R⁻¹ F.R, Matrix.nonsing_inv_mul F.R F.hR, Matrix.one_mul] using
        congrArg (fun X => F.R⁻¹ * X * F.R⁻¹) hMR
    have hMt : (M.map Complex.ofReal).transpose * (F.R⁻¹).transpose =
        (F.R⁻¹).transpose * diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z] := by
      simpa [Matrix.transpose_mul] using congrArg Matrix.transpose hMinv
    dsimp [ΩC]
    calc (F.R⁻¹).transpose * diagonal w * F.R⁻¹ * M.map Complex.ofReal
        = (F.R⁻¹).transpose * (diagonal w * diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z]) * F.R⁻¹ := by
          simp only [Matrix.mul_assoc, hMinv]
      _ = (F.R⁻¹).transpose * (diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z] * diagonal w) * F.R⁻¹ := by
          rw [Matrix.diagonal_mul_diagonal, Matrix.diagonal_mul_diagonal]
          congr 2; congr 1; funext i; ring
      _ = (M.map Complex.ofReal).transpose * ((F.R⁻¹).transpose * diagonal w * F.R⁻¹) := by
          simp only [← Matrix.mul_assoc, ← hMt]

private theorem eigen_pfaffian_eval {M : MatK ℝ} (F : Simple2R1CFrame M)
    (Ω : MatK ℝ) (hΩ : Ω.IsSymm) (w : Fin 4 → ℂ)
    (hcong : F.R.transpose * Ω.map Complex.ofReal * F.R = diagonal w) :
    (∀ Z : MatK ℝ,
      F.R.det * Complex.ofReal (pfaffian (Ω * Z - Z.transpose * Ω)) =
        sixMonomialEval w (sixMinorVec (offEig F.R Z))) ∧
    (∀ X Y : MatK ℝ,
      F.R.det * Complex.ofReal (pfaffianBilin (Ω * X - X.transpose * Ω) (Ω * Y - Y.transpose * Ω)) =
        sixMonomialEval w (sixMinorBilin (offEig F.R X) (offEig F.R Y))) := by
  have hsk_map (Z : MatK ℝ) :
      (Ω * Z - Z.transpose * Ω).map Complex.ofReal =
        Ω.map Complex.ofReal * Z.map Complex.ofReal - (Z.map Complex.ofReal).transpose * Ω.map Complex.ofReal := by
    ext i j; simp [Matrix.mul_apply]
  have hsk (Z : MatK ℝ) :
      F.R.transpose * (Ω * Z - Z.transpose * Ω).map Complex.ofReal * F.R =
        diagonal w * eigenCoord F.R Z - (eigenCoord F.R Z).transpose * diagonal w := by
    have hRR : F.R * F.R⁻¹ = 1 := Matrix.mul_nonsing_inv F.R F.hR
    have hRt : (F.R⁻¹).transpose * F.R.transpose = 1 := by
      rw [← Matrix.transpose_mul, hRR, Matrix.transpose_one]
    rw [hsk_map Z, ← hcong]
    simp only [eigenCoord, Matrix.mul_sub, Matrix.sub_mul, Matrix.transpose_mul, Matrix.mul_assoc]
    congr 1
    · rw [← Matrix.mul_assoc F.R F.R⁻¹, hRR, Matrix.one_mul]
    · rw [← Matrix.mul_assoc (F.R⁻¹).transpose F.R.transpose, hRt, Matrix.one_mul]
  have hskew (Z : MatK ℝ) :
      ((Ω * Z - Z.transpose * Ω).map Complex.ofReal).transpose =
        -((Ω * Z - Z.transpose * Ω).map Complex.ofReal) := by
    rw [hsk_map Z, Matrix.transpose_sub, Matrix.transpose_mul, Matrix.transpose_mul,
      Matrix.transpose_transpose]
    have hΩC : (Ω.map Complex.ofReal).transpose = Ω.map Complex.ofReal := by
      ext i j; exact congrArg Complex.ofReal (congrFun (congrFun hΩ.eq i) j)
    rw [hΩC]; abel
  refine ⟨fun Z => ?_, fun X Y => ?_⟩
  · have h1 := pfaffian_congruence_commRing F.R ((Ω * Z - Z.transpose * Ω).map Complex.ofReal)
      (hskew Z) (fun i => by
        have := congrFun (congrFun (hskew Z) i) i
        simp only [Matrix.transpose_apply, Matrix.neg_apply] at this
        exact (mul_eq_zero.mp (show (2 : ℂ) * _ = 0 by linear_combination this)).resolve_left (by norm_num))
    rw [hsk Z, six_minor_formula] at h1
    have h2 : pfaffian ((Ω * Z - Z.transpose * Ω).map Complex.ofReal) =
        Complex.ofReal (pfaffian (Ω * Z - Z.transpose * Ω)) := by simp [pfaffian]
    rw [h2] at h1
    simpa [sixMonomialEval, sixMinorVec, offEig, complementaryMinor, offdiag] using h1.symm
  · have h1 := pfaffianBilin_congruence_C F.R
      ((Ω * X - X.transpose * Ω).map Complex.ofReal)
      ((Ω * Y - Y.transpose * Ω).map Complex.ofReal) (hskew X) (hskew Y)
    rw [hsk X, hsk Y] at h1
    have h2 : pfaffianBilin ((Ω * X - X.transpose * Ω).map Complex.ofReal)
        ((Ω * Y - Y.transpose * Ω).map Complex.ofReal) =
        Complex.ofReal (pfaffianBilin (Ω * X - X.transpose * Ω) (Ω * Y - Y.transpose * Ω)) := by
      simp [pfaffianBilin]
    rw [h2] at h1
    have hpol : pfaffianBilin (diagonal w * eigenCoord F.R X - (eigenCoord F.R X).transpose * diagonal w)
        (diagonal w * eigenCoord F.R Y - (eigenCoord F.R Y).transpose * diagonal w) =
        sixMonomialEval w (sixMinorBilin (offEig F.R X) (offEig F.R Y)) := by
      have hadd : diagonal w * (eigenCoord F.R X + eigenCoord F.R Y) -
          (eigenCoord F.R X + eigenCoord F.R Y).transpose * diagonal w =
          (diagonal w * eigenCoord F.R X - (eigenCoord F.R X).transpose * diagonal w) +
          (diagonal w * eigenCoord F.R Y - (eigenCoord F.R Y).transpose * diagonal w) := by
        simp [Matrix.mul_add, Matrix.add_mul, Matrix.transpose_add]; abel
      have hp : pfaffianBilin (diagonal w * eigenCoord F.R X - (eigenCoord F.R X).transpose * diagonal w)
          (diagonal w * eigenCoord F.R Y - (eigenCoord F.R Y).transpose * diagonal w) =
          pfaffian (diagonal w * (eigenCoord F.R X + eigenCoord F.R Y) -
            (eigenCoord F.R X + eigenCoord F.R Y).transpose * diagonal w) -
          pfaffian (diagonal w * eigenCoord F.R X - (eigenCoord F.R X).transpose * diagonal w) -
          pfaffian (diagonal w * eigenCoord F.R Y - (eigenCoord F.R Y).transpose * diagonal w) := by
        rw [hadd]; simp [pfaffianBilin, pfaffian]; ring
      rw [hp, six_minor_formula, six_minor_formula, six_minor_formula]
      simp [sixMonomialEval, sixMinorBilin, polarMinor, complementaryMinor, offEig, offdiag]; ring
    rw [← hpol, h1]

/-- Conversion from physical `PfaffianNetRankLeOneAt V M` at a simple `2R+1C`
slice `M` to complex `EigenPfaffianNetRankLeOne F A D`. -/
public theorem eigenPfaffianNetRankLeOne_of_pfaffianNetRankLeOneAt
    {V : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ)} {M A D : Matrix (Fin 4) (Fin 4) ℝ}
    (F : Simple2R1CFrame M)
    (hA : A ∈ V) (hD : D ∈ V) (hnet : PersistentPfaffianNet.PfaffianNetRankLeOneAt V M) :
    EigenPfaffianNetRankLeOne F A D := by
  let XA := eigenCoord F.R A; let XD := eigenCoord F.R D
  let vAA : Fin 6 → ℂ := sixMinorVec (offEig F.R A)
  let vAD : Fin 6 → ℂ := sixMinorBilin (offEig F.R A) (offEig F.R D)
  let vDD : Fin 6 → ℂ := sixMinorVec (offEig F.R D)
  have hpf_comb (x y : ℂ) (w : Fin 4 → ℂ) :
      pfaffian (diagonal w * (x • XA + y • XD) - (x • XA + y • XD).transpose * diagonal w) =
        x ^ 2 * sixMonomialEval w vAA + x * y * sixMonomialEval w vAD +
          y ^ 2 * sixMonomialEval w vDD := by
    rw [six_minor_formula w (x • XA + y • XD)]
    have hoff (i j k l : Fin 4) (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k) (hjl : j ≠ l) :
        complementaryMinor (x • XA + y • XD) i j k l =
          complementaryMinor (x • offEig F.R A + y • offEig F.R D) i j k l := by
      simp [complementaryMinor, offEig, offdiag, XA, XD, hik, hil, hjk, hjl]
    rw [hoff 0 1 2 3 (by decide) (by decide) (by decide) (by decide),
      hoff 0 2 1 3 (by decide) (by decide) (by decide) (by decide),
      hoff 0 3 1 2 (by decide) (by decide) (by decide) (by decide),
      hoff 1 2 0 3 (by decide) (by decide) (by decide) (by decide),
      hoff 1 3 0 2 (by decide) (by decide) (by decide) (by decide),
      hoff 2 3 0 1 (by decide) (by decide) (by decide) (by decide)]
    have hk (m : Fin 6) := congrFun (sixMinorVec_linearComb (offEig F.R A) (offEig F.R D) x y) m
    have h0 := hk 0; have h1 := hk 1; have h2 := hk 2
    have h3 := hk 3; have h4 := hk 4; have h5 := hk 5
    simp only [sixMinorVec, sixMinorBilin, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
      Fin.isValue, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.cons_val_four, Matrix.cons_val, Matrix.head_cons,
      Matrix.tail_cons] at h0 h1 h2 h3 h4 h5
    simp only [sixMonomialEval, vAA, vAD, vDD, sixMinorVec, sixMinorBilin,
      Fin.isValue, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.cons_val_four, Matrix.cons_val, Matrix.head_cons,
      Matrix.tail_cons]
    linear_combination -(w 0 * w 1) * h0 + (w 0 * w 2) * h1 - (w 0 * w 3) * h2 -
      (w 1 * w 2) * h3 + (w 1 * w 3) * h4 - (w 2 * w 3) * h5
  have hminor_sr (w₁ w₂ : Fin 4 → ℂ)
      (hw₁ : ∀ i, w₁ (σ23 i) = star (w₁ i)) (hw₂ : ∀ i, w₂ (σ23 i) = star (w₂ i)) :
      sixMonomialEval w₁ vAA * sixMonomialEval w₂ vAD = sixMonomialEval w₁ vAD * sixMonomialEval w₂ vAA ∧
      sixMonomialEval w₁ vAA * sixMonomialEval w₂ vDD = sixMonomialEval w₁ vDD * sixMonomialEval w₂ vAA ∧
      sixMonomialEval w₁ vAD * sixMonomialEval w₂ vDD = sixMonomialEval w₁ vDD * sixMonomialEval w₂ vAD := by
    obtain ⟨Ω₁, hΩ₁, hM₁, hc₁⟩ := sigmaReal_symmetrizer_from_frame F w₁ hw₁
    obtain ⟨Ω₂, hΩ₂, hM₂, hc₂⟩ := sigmaReal_symmetrizer_from_frame F w₂ hw₂
    have he₁ := eigen_pfaffian_eval F Ω₁ hΩ₁ w₁ hc₁
    have he₂ := eigen_pfaffian_eval F Ω₂ hΩ₂ w₂ hc₂
    have h2 (S : MatK ℝ) : pfaffianBilin S S = 2 * pfaffian S := by simp [pfaffianBilin, pfaffian]; ring
    have hcall (X₁ Y₁ X₂ Y₂ : MatK ℝ) (hX1 : X₁ ∈ V) (hY1 : Y₁ ∈ V) (hX2 : X₂ ∈ V) (hY2 : Y₂ ∈ V) :
        (F.R.det * Complex.ofReal (pfaffianBilin (Ω₁ * X₁ - X₁.transpose * Ω₁) (Ω₁ * Y₁ - Y₁.transpose * Ω₁))) *
        (F.R.det * Complex.ofReal (pfaffianBilin (Ω₂ * X₂ - X₂.transpose * Ω₂) (Ω₂ * Y₂ - Y₂.transpose * Ω₂))) =
        (F.R.det * Complex.ofReal (pfaffianBilin (Ω₁ * X₂ - X₂.transpose * Ω₁) (Ω₁ * Y₂ - Y₂.transpose * Ω₁))) *
        (F.R.det * Complex.ofReal (pfaffianBilin (Ω₂ * X₁ - X₁.transpose * Ω₂) (Ω₂ * Y₁ - Y₁.transpose * Ω₂))) := by
      have hm := congrArg Complex.ofReal (hnet Ω₁ Ω₂ hΩ₁ hM₁ hΩ₂ hM₂ X₁ Y₁ X₂ Y₂ hX1 hY1 hX2 hY2)
      simp only [Complex.ofReal_mul] at hm
      linear_combination F.R.det * F.R.det * hm
    have h1 := hcall A A A D hA hA hA hD
    have h2' := hcall A A D D hA hA hD hD
    have h3 := hcall A D D D hA hD hD hD
    simp only [h2, Complex.ofReal_mul, Complex.ofReal_ofNat, mul_left_comm F.R.det 2,
      he₁.1, he₁.2, he₂.1, he₂.2] at h1 h2' h3
    exact ⟨by linear_combination h1 / 2, by linear_combination h2' / 4, by linear_combination h3 / 2⟩
  have hlift (qA qB qD : ℂ) (v₀ : Fin 6 → ℂ)
      (h1 : ∀ w, (∀ i, w (σ23 i) = star (w i)) → sixMonomialEval w vAA = qA * sixMonomialEval w v₀)
      (h2 : ∀ w, (∀ i, w (σ23 i) = star (w i)) → sixMonomialEval w vAD = qB * sixMonomialEval w v₀)
      (h3 : ∀ w, (∀ i, w (σ23 i) = star (w i)) → sixMonomialEval w vDD = qD * sixMonomialEval w v₀) :
      EigenPfaffianNetRankLeOne F A D := by
    have hlin (v : Fin 6 → ℂ) (q : ℂ)
        (hv : ∀ w, (∀ i, w (σ23 i) = star (w i)) → sixMonomialEval w v = q * sixMonomialEval w v₀) :
        v = q • v₀ := by
      apply sub_eq_zero.mp; apply sixMonomialEval_eq_zero_of_sigmaReal; intro w hw
      have hs : sixMonomialEval w (v - q • v₀) = sixMonomialEval w v - q * sixMonomialEval w v₀ := by
        simp [sixMonomialEval]; ring
      rw [hs, hv w hw, sub_self]
    have hv1 := hlin vAA qA h1; have hv2 := hlin vAD qB h2; have hv3 := hlin vDD qD h3
    refine ⟨qA, qB, qD, fun w => sixMonomialEval w v₀, fun x y w => ?_⟩
    rw [hpf_comb x y w, hv1, hv2, hv3]
    have hsm (q : ℂ) : sixMonomialEval w (q • v₀) = q * sixMonomialEval w v₀ := by
      simp [sixMonomialEval]; ring
    rw [hsm qA, hsm qB, hsm qD]; ring
  by_cases hAA : ∃ w₀, (∀ i, w₀ (σ23 i) = star (w₀ i)) ∧ sixMonomialEval w₀ vAA ≠ 0
  · obtain ⟨w₀, hw₀, hne⟩ := hAA
    exact hlift 1 (sixMonomialEval w₀ vAD / sixMonomialEval w₀ vAA)
      (sixMonomialEval w₀ vDD / sixMonomialEval w₀ vAA) vAA (fun _ _ => by simp)
      (fun w hw => by rw [div_mul_eq_mul_div, eq_div_iff hne, mul_comm (sixMonomialEval w₀ vAD)]; exact (hminor_sr w w₀ hw hw₀).1.symm)
      (fun w hw => by rw [div_mul_eq_mul_div, eq_div_iff hne, mul_comm (sixMonomialEval w₀ vDD)]; exact (hminor_sr w w₀ hw hw₀).2.1.symm)
  · push Not at hAA
    by_cases hAD : ∃ w₀, (∀ i, w₀ (σ23 i) = star (w₀ i)) ∧ sixMonomialEval w₀ vAD ≠ 0
    · obtain ⟨w₀, hw₀, hne⟩ := hAD
      exact hlift 0 1 (sixMonomialEval w₀ vDD / sixMonomialEval w₀ vAD) vAD
        (fun w hw => by simp [hAA w hw]) (fun _ _ => by simp)
        (fun w hw => by rw [div_mul_eq_mul_div, eq_div_iff hne, mul_comm (sixMonomialEval w₀ vDD)]; exact (hminor_sr w w₀ hw hw₀).2.2.symm)
    · push Not at hAD
      by_cases hDD : ∃ w₀, (∀ i, w₀ (σ23 i) = star (w₀ i)) ∧ sixMonomialEval w₀ vDD ≠ 0
      · obtain ⟨_, _, _⟩ := hDD
        exact hlift 0 0 1 vDD (fun w hw => by simp [hAA w hw]) (fun w hw => by simp [hAD w hw])
          (fun _ _ => by simp)
      · push Not at hDD
        exact hlift 0 0 0 0 (fun w hw => by simp [hAA w hw]) (fun w hw => by simp [hAD w hw])
          (fun w hw => by simp [hDD w hw])

/-! ### Section 6: Polynomial Spectral Projectors and Block-Diagonal Exclusion -/

private def specProj {K : Type*} [CommRing K] (M : MatK K) (lam : K) : MatK K :=
  let c₁ := M.charpoly.coeff 1; let c₂ := M.charpoly.coeff 2; let c₃ := M.charpoly.coeff 3
  M ^ 3 + (lam + c₃) • M ^ 2 + (lam ^ 2 + c₃ * lam + c₂) • M +
    (lam ^ 3 + c₃ * lam ^ 2 + c₂ * lam + c₁) • (1 : MatK K)

private def specProjComp {K : Type*} [CommRing K] (M : MatK K) (lam : K) : MatK K :=
  (M.charpoly.derivative.eval lam) • (1 : MatK K) - specProj M lam

private theorem specProj_map {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B)
    (M : MatK A) (lam : A) :
    (specProj M lam).map f = specProj (M.map f) (f lam) := by
  have hc (k : ℕ) : f (M.charpoly.coeff k) = (M.map f).charpoly.coeff k := by
    rw [Matrix.charpoly_map M f, Polynomial.coeff_map]
  have h1 : (1 : MatK A).map f = 1 := Matrix.map_one f (map_zero f) (map_one f)
  have hpow (n : ℕ) : (M ^ n).map f = (M.map f) ^ n := by
    induction n with
    | zero => exact h1
    | succ n ih => rw [pow_succ, pow_succ, ← ih]; ext i j; simp [Matrix.mul_apply]
  have hp2 := fun i j => congrFun (congrFun (hpow 2) i) j
  have hp3 := fun i j => congrFun (congrFun (hpow 3) i) j
  have h1e := fun i j => congrFun (congrFun h1 i) j
  ext i j
  simp only [specProj, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.map_apply,
    map_add, map_mul, map_pow, hc]
  rw [show f ((M ^ 3) i j) = ((M.map f) ^ 3) i j from hp3 i j,
    show f ((M ^ 2) i j) = ((M.map f) ^ 2) i j from hp2 i j,
    show f ((1 : MatK A) i j) = (1 : MatK B) i j from h1e i j]

private theorem specProjComp_map {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B)
    (M : MatK A) (lam : A) :
    (specProjComp M lam).map f = specProjComp (M.map f) (f lam) := by
  have hd : f (M.charpoly.derivative.eval lam) = (M.map f).charpoly.derivative.eval (f lam) := by
    rw [Matrix.charpoly_map M f, Polynomial.derivative_map, Polynomial.eval_map_apply]
  have h1 : (1 : MatK A).map f = 1 := Matrix.map_one f (map_zero f) (map_one f)
  ext i j
  have h1e := congrFun (congrFun h1 i) j
  have hsp := congrFun (congrFun (specProj_map f M lam) i) j
  simp only [specProjComp, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul, Matrix.map_apply,
    map_sub, map_mul, hd]
  rw [show f ((1 : MatK A) i j) = (1 : MatK B) i j from h1e,
    show f (specProj M lam i j) = specProj (M.map f) (f lam) i j from hsp]

private theorem specProj_in_eigenframe {M : MatK ℝ} (F : Simple2R1CFrame M) (c : Fin 4) :
    let dC : Fin 4 → ℂ := ![↑F.lam1, ↑F.lam2, F.z, star F.z]
    let μ := (M.map Complex.ofReal).charpoly.derivative.eval (dC c)
    μ ≠ 0 ∧
    F.R⁻¹ * specProj (M.map Complex.ofReal) (dC c) * F.R =
      diagonal (fun i => if i = c then μ else 0) ∧
    F.R⁻¹ * specProjComp (M.map Complex.ofReal) (dC c) * F.R =
      diagonal (fun i => if i = c then 0 else μ) := by
  dsimp only
  let dC : Fin 4 → ℂ := ![↑F.lam1, ↑F.lam2, F.z, star F.z]
  let MC := M.map Complex.ofReal
  have hMR : MC = F.R * diagonal dC * F.R⁻¹ := by
    have h := congrArg (fun X => F.R * X * F.R⁻¹) F.hM
    change F.R * (F.R⁻¹ * MC * F.R) * F.R⁻¹ = F.R * diagonal dC * F.R⁻¹ at h
    simpa only [Matrix.mul_assoc, Matrix.mul_nonsing_inv F.R F.hR, Matrix.mul_one,
      ← Matrix.mul_assoc F.R F.R⁻¹, Matrix.one_mul] using h
  have hcp : MC.charpoly = ∏ k : Fin 4, (Polynomial.X - Polynomial.C (dC k)) := by
    have hsim : MC.charpoly = (diagonal dC).charpoly := by
      rw [hMR]
      exact (Matrix.charpoly_mul_comm (F.R * diagonal dC) F.R⁻¹).trans (by
        rw [← Matrix.mul_assoc, Matrix.nonsing_inv_mul F.R F.hR, Matrix.one_mul])
    rw [hsim, Matrix.charpoly_diagonal]
  have hd_inj : Function.Injective dC := simple2R1C_dC_injective F
  have hcp_exp (x : ℂ) : MC.charpoly.eval x =
      x ^ 4 + MC.charpoly.coeff 3 * x ^ 3 + MC.charpoly.coeff 2 * x ^ 2 +
        MC.charpoly.coeff 1 * x + MC.charpoly.coeff 0 := by
    have hdeg : MC.charpoly.natDegree = 4 := by simp
    have hlc : MC.charpoly.coeff 4 = 1 := by simpa [hdeg] using (Matrix.charpoly_monic MC).coeff_natDegree
    rw [Polynomial.eval_eq_sum_range' (n := 5) (by omega)]; simp [Finset.sum_range_succ, hlc]; ring
  have hderiv_exp (x : ℂ) : MC.charpoly.derivative.eval x =
      4 * x ^ 3 + 3 * MC.charpoly.coeff 3 * x ^ 2 + 2 * MC.charpoly.coeff 2 * x +
        MC.charpoly.coeff 1 := by
    have hpoly : MC.charpoly = Polynomial.X ^ 4 + Polynomial.C (MC.charpoly.coeff 3) * Polynomial.X ^ 3 +
        Polynomial.C (MC.charpoly.coeff 2) * Polynomial.X ^ 2 +
        Polynomial.C (MC.charpoly.coeff 1) * Polynomial.X + Polynomial.C (MC.charpoly.coeff 0) := by
      apply Polynomial.funext; intro t; rw [hcp_exp t]; simp
    rw [hpoly]; simp; ring
  have hμ_ne : MC.charpoly.derivative.eval (dC c) ≠ 0 := by
    rw [hcp, ← Finset.mul_prod_erase Finset.univ _ (Finset.mem_univ c),
      Polynomial.derivative_mul, Polynomial.derivative_sub, Polynomial.derivative_X,
      Polynomial.derivative_C, sub_zero, one_mul, Polynomial.eval_add, Polynomial.eval_mul,
      Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, sub_self, zero_mul, add_zero,
      Polynomial.eval_prod]
    exact Finset.prod_ne_zero_iff.mpr fun k hk => by
      simp only [Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C]
      exact sub_ne_zero.mpr fun heq => (Finset.mem_erase.mp hk).1 (hd_inj heq.symm)
  have hpow (n : ℕ) : F.R⁻¹ * MC ^ n * F.R = diagonal (fun i => dC i ^ n) := by
    have hinv : F.R⁻¹ * MC * F.R = diagonal dC := F.hM
    induction n with
    | zero => simp [Matrix.nonsing_inv_mul F.R F.hR]
    | succ n ih =>
      calc F.R⁻¹ * MC ^ (n + 1) * F.R
          = (F.R⁻¹ * MC ^ n * F.R) * (F.R⁻¹ * MC * F.R) := by
            rw [pow_succ]; simp only [Matrix.mul_assoc, ← Matrix.mul_assoc F.R F.R⁻¹,
              Matrix.mul_nonsing_inv F.R F.hR, Matrix.one_mul]
        _ = diagonal (fun i => dC i ^ n) * diagonal dC := by rw [ih, hinv]
        _ = diagonal (fun i => dC i ^ (n + 1)) := by
            rw [Matrix.diagonal_mul_diagonal]; congr 1
  have hproj : F.R⁻¹ * specProj MC (dC c) * F.R =
      diagonal (fun i => if i = c then MC.charpoly.derivative.eval (dC c) else 0) := by
    simp only [specProj, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
      hpow 3, hpow 2, show F.R⁻¹ * MC * F.R = diagonal dC from F.hM,
      Matrix.mul_one, Matrix.nonsing_inv_mul F.R F.hR]
    ext i j
    by_cases hij : i = j
    · subst j
      simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.diagonal_apply_eq,
        Matrix.one_apply_eq, mul_one]
      split_ifs with hic
      · subst hic; rw [hderiv_exp (dC i)]; ring
      · have hi0 : MC.charpoly.eval (dC i) = 0 := by
          rw [hcp, Polynomial.eval_prod]; exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp)
        have hc0 : MC.charpoly.eval (dC c) = 0 := by
          rw [hcp, Polynomial.eval_prod]; exact Finset.prod_eq_zero (Finset.mem_univ c) (by simp)
        rw [hcp_exp] at hi0 hc0
        exact (mul_eq_zero.mp (show (dC i - dC c) * _ = 0 by linear_combination hi0 - hc0)).resolve_left
          (sub_ne_zero.mpr fun h => hic (hd_inj h))
    · simp [Matrix.diagonal_apply_ne _ hij, Matrix.one_apply_ne hij]
  refine ⟨hμ_ne, hproj, ?_⟩
  change F.R⁻¹ * specProjComp MC (dC c) * F.R = diagonal (fun i => if i = c then 0 else MC.charpoly.derivative.eval (dC c))
  simp only [specProjComp, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul,
    Matrix.mul_one, Matrix.nonsing_inv_mul F.R F.hR, hproj]
  ext i j; by_cases hij : i = j
  · subst j; by_cases hic : i = c <;> simp [hic]
  · simp [Matrix.diagonal_apply_ne _ hij, Matrix.one_apply_ne hij]

private theorem specProj_block_iff {M : MatK ℝ} (F : Simple2R1CFrame M) (c : Fin 4) (X : MatK ℂ) :
    let lam := (![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c
    let E := specProj (M.map Complex.ofReal) lam
    E * X - X * E = 0 ↔ InBlock c (offdiag (F.R⁻¹ * X * F.R)) := by
  dsimp only
  obtain ⟨hμ, hE, _⟩ := specProj_in_eigenframe F c
  let x := F.R⁻¹ * X * F.R
  let D := diagonal (fun i : Fin 4 => if i = c then
    (M.map Complex.ofReal).charpoly.derivative.eval ((![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c) else 0)
  have hconj : F.R⁻¹ * (specProj (M.map Complex.ofReal) (![↑F.lam1, ↑F.lam2, F.z, star F.z] c) * X -
      X * specProj (M.map Complex.ofReal) (![↑F.lam1, ↑F.lam2, F.z, star F.z] c)) * F.R =
      D * x - x * D := by
    rw [show D = F.R⁻¹ * specProj (M.map Complex.ofReal) (![↑F.lam1, ↑F.lam2, F.z, star F.z] c) * F.R from hE.symm]
    simp only [x, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_assoc,
      ← Matrix.mul_assoc F.R F.R⁻¹, Matrix.mul_nonsing_inv F.R F.hR, Matrix.one_mul]
  constructor
  · intro h0 i
    have hz : D * x - x * D = 0 := by rw [← hconj, h0, Matrix.mul_zero, Matrix.zero_mul]
    by_cases hic : i = c
    · subst hic; simp [offdiag]
    · have h1 := congrFun (congrFun hz c) i; have h2 := congrFun (congrFun hz i) c
      simp only [D, Matrix.sub_apply, Matrix.diagonal_mul, Matrix.mul_diagonal, Matrix.zero_apply,
        ↓reduceIte, hic, zero_mul, mul_zero, sub_zero, zero_sub, neg_eq_zero] at h1 h2
      exact ⟨by simp [offdiag, Ne.symm hic]; exact (mul_eq_zero.mp h1).resolve_left hμ,
        by simp [offdiag, hic]; exact (mul_eq_zero.mp h2).resolve_right hμ⟩
  · intro hB
    have hz : F.R⁻¹ * (specProj (M.map Complex.ofReal) (![↑F.lam1, ↑F.lam2, F.z, star F.z] c) * X -
        X * specProj (M.map Complex.ofReal) (![↑F.lam1, ↑F.lam2, F.z, star F.z] c)) * F.R = 0 := by
      rw [hconj]; ext i j
      simp only [D, Matrix.sub_apply, Matrix.diagonal_mul, Matrix.mul_diagonal, Matrix.zero_apply]
      by_cases hic : i = c <;> by_cases hjc : j = c
      · subst hic; subst hjc; simp; ring
      · subst hic; have h0 := (hB j).1; simp [offdiag, Ne.symm hjc] at h0; dsimp only [x]; simp [hjc, h0]
      · subst hjc; have h0 := (hB i).2; simp [offdiag, hic] at h0; dsimp only [x]; simp [hic, h0]
      · simp [hic, hjc]
    simpa only [Matrix.mul_assoc, Matrix.mul_nonsing_inv F.R F.hR, Matrix.mul_one,
      ← Matrix.mul_assoc F.R F.R⁻¹, Matrix.one_mul, Matrix.mul_zero, Matrix.zero_mul] using
      congrArg (fun Y => F.R * Y * F.R⁻¹) hz

private theorem specProj_cross_iff {M : MatK ℝ} (F : Simple2R1CFrame M) (c : Fin 4) (X : MatK ℂ) :
    let lam := (![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c
    let MC := M.map Complex.ofReal
    let E' := specProjComp MC lam
    (E' * X * E') * MC - MC * (E' * X * E') = 0 ↔ InCross c (offdiag (F.R⁻¹ * X * F.R)) := by
  dsimp only
  let dC : Fin 4 → ℂ := ![↑F.lam1, ↑F.lam2, F.z, star F.z]
  let MC := M.map Complex.ofReal
  let μ := MC.charpoly.derivative.eval (dC c)
  obtain ⟨hμ, _, hE'⟩ := specProj_in_eigenframe F c
  let x := F.R⁻¹ * X * F.R
  let D' := diagonal (fun i : Fin 4 => if i = c then (0 : ℂ) else μ)
  have hconj : F.R⁻¹ * ((specProjComp MC (dC c) * X * specProjComp MC (dC c)) * MC -
      MC * (specProjComp MC (dC c) * X * specProjComp MC (dC c))) * F.R =
      (D' * x * D') * diagonal dC - diagonal dC * (D' * x * D') := by
    rw [show diagonal dC = F.R⁻¹ * MC * F.R from F.hM.symm,
      show D' = F.R⁻¹ * specProjComp MC (dC c) * F.R from hE'.symm]
    simp only [x, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_assoc,
      ← Matrix.mul_assoc F.R F.R⁻¹, Matrix.mul_nonsing_inv F.R F.hR, Matrix.one_mul]
  constructor
  · intro h0 i j hi hj
    by_cases hij : i = j
    · subst j; simp [offdiag]
    · have hz : (D' * x * D') * diagonal dC - diagonal dC * (D' * x * D') = 0 := by
        rw [← hconj, h0, Matrix.mul_zero, Matrix.zero_mul]
      have hij0 := congrFun (congrFun hz i) j
      simp only [D', Matrix.sub_apply, Matrix.mul_diagonal, Matrix.diagonal_mul, Matrix.zero_apply,
        hi, hj, ↓reduceIte] at hij0
      have hx0 : x i j = 0 :=
        (mul_eq_zero.mp (show μ ^ 2 * (dC j - dC i) * x i j = 0 by linear_combination hij0)).resolve_left
          (mul_ne_zero (pow_ne_zero 2 hμ) (sub_ne_zero.mpr fun h => hij (simple2R1C_dC_injective F h.symm)))
      simp [offdiag, hij]; exact hx0
  · intro hC
    have hz : F.R⁻¹ * ((specProjComp MC (dC c) * X * specProjComp MC (dC c)) * MC -
        MC * (specProjComp MC (dC c) * X * specProjComp MC (dC c))) * F.R = 0 := by
      rw [hconj]; ext i j
      simp only [D', Matrix.sub_apply, Matrix.mul_diagonal, Matrix.diagonal_mul, Matrix.zero_apply]
      by_cases hic : i = c
      · simp [hic]
      · by_cases hjc : j = c
        · simp [hjc]
        · by_cases hij : i = j
          · subst j; simp [hic]; ring
          · have h0 := hC i j hic hjc; simp [offdiag, hij] at h0
            have h0' : x i j = 0 := h0
            simp [hic, hjc, h0']
    simpa only [Matrix.mul_assoc, Matrix.mul_nonsing_inv F.R F.hR, Matrix.mul_one,
      ← Matrix.mul_assoc F.R F.R⁻¹, Matrix.one_mul, Matrix.mul_zero, Matrix.zero_mul] using
      congrArg (fun Y => F.R * Y * F.R⁻¹) hz

private theorem specProj_row_zero_iff {M : MatK ℝ} (F : Simple2R1CFrame M) (c : Fin 4) (X : MatK ℂ) :
    let lam := (![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c
    let MC := M.map Complex.ofReal
    specProj MC lam * X * specProjComp MC lam = 0 ↔
      ∀ j : Fin 4, j ≠ c → offdiag (F.R⁻¹ * X * F.R) c j = 0 := by
  dsimp only
  let dC : Fin 4 → ℂ := ![↑F.lam1, ↑F.lam2, F.z, star F.z]
  let MC := M.map Complex.ofReal
  let μ := MC.charpoly.derivative.eval (dC c)
  obtain ⟨hμ, hE, hE'⟩ := specProj_in_eigenframe F c
  let x := F.R⁻¹ * X * F.R
  let D1 := diagonal (fun i : Fin 4 => if i = c then μ else 0)
  let D2 := diagonal (fun i : Fin 4 => if i = c then 0 else μ)
  have hconj : F.R⁻¹ * (specProj MC (dC c) * X * specProjComp MC (dC c)) * F.R = D1 * x * D2 := by
    rw [show D1 = F.R⁻¹ * specProj MC (dC c) * F.R from hE.symm,
      show D2 = F.R⁻¹ * specProjComp MC (dC c) * F.R from hE'.symm]
    simp only [x, Matrix.mul_assoc, ← Matrix.mul_assoc F.R F.R⁻¹,
      Matrix.mul_nonsing_inv F.R F.hR, Matrix.one_mul]
  constructor
  · intro h0 j hj
    have hz0 : D1 * x * D2 = 0 := by rw [← hconj, h0, Matrix.mul_zero, Matrix.zero_mul]
    have hz := congrFun (congrFun hz0 c) j
    simp only [D1, D2, Matrix.mul_diagonal, Matrix.diagonal_mul, Matrix.zero_apply, ↓reduceIte, hj] at hz
    have hx0 : x c j = 0 :=
      (mul_eq_zero.mp (show μ ^ 2 * x c j = 0 by linear_combination hz)).resolve_left (pow_ne_zero 2 hμ)
    simp [offdiag, Ne.symm hj]; exact hx0
  · intro hrow
    have hz : F.R⁻¹ * (specProj MC (dC c) * X * specProjComp MC (dC c)) * F.R = 0 := by
      rw [hconj]; ext i j
      simp only [D1, D2, Matrix.mul_diagonal, Matrix.diagonal_mul, Matrix.zero_apply]
      by_cases hic : i = c
      · rw [hic]; by_cases hjc : j = c
        · simp [hjc]
        · have h0 := hrow j hjc; simp [offdiag, Ne.symm hjc] at h0
          have h0' : x c j = 0 := h0
          simp [hjc, h0']
      · simp [hic]
    simpa only [Matrix.mul_assoc, Matrix.mul_nonsing_inv F.R F.hR, Matrix.mul_one,
      ← Matrix.mul_assoc F.R F.R⁻¹, Matrix.one_mul, Matrix.mul_zero, Matrix.zero_mul] using
      congrArg (fun Y => F.R * Y * F.R⁻¹) hz

private theorem specProj_col_zero_iff {M : MatK ℝ} (F : Simple2R1CFrame M) (c : Fin 4) (X : MatK ℂ) :
    let lam := (![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c
    let MC := M.map Complex.ofReal
    specProjComp MC lam * X * specProj MC lam = 0 ↔
      ∀ i : Fin 4, i ≠ c → offdiag (F.R⁻¹ * X * F.R) i c = 0 := by
  dsimp only
  let dC : Fin 4 → ℂ := ![↑F.lam1, ↑F.lam2, F.z, star F.z]
  let MC := M.map Complex.ofReal
  let μ := MC.charpoly.derivative.eval (dC c)
  obtain ⟨hμ, hE, hE'⟩ := specProj_in_eigenframe F c
  let x := F.R⁻¹ * X * F.R
  let D1 := diagonal (fun i : Fin 4 => if i = c then 0 else μ)
  let D2 := diagonal (fun i : Fin 4 => if i = c then μ else 0)
  have hconj : F.R⁻¹ * (specProjComp MC (dC c) * X * specProj MC (dC c)) * F.R = D1 * x * D2 := by
    rw [show D1 = F.R⁻¹ * specProjComp MC (dC c) * F.R from hE'.symm,
      show D2 = F.R⁻¹ * specProj MC (dC c) * F.R from hE.symm]
    simp only [x, Matrix.mul_assoc, ← Matrix.mul_assoc F.R F.R⁻¹,
      Matrix.mul_nonsing_inv F.R F.hR, Matrix.one_mul]
  constructor
  · intro h0 i hi
    have hz0 : D1 * x * D2 = 0 := by rw [← hconj, h0, Matrix.mul_zero, Matrix.zero_mul]
    have hz := congrFun (congrFun hz0 i) c
    simp only [D1, D2, Matrix.mul_diagonal, Matrix.diagonal_mul, Matrix.zero_apply, ↓reduceIte, hi] at hz
    have hx0 : x i c = 0 :=
      (mul_eq_zero.mp (show μ ^ 2 * x i c = 0 by linear_combination hz)).resolve_left (pow_ne_zero 2 hμ)
    simp [offdiag, hi]; exact hx0
  · intro hcol
    have hz : F.R⁻¹ * (specProjComp MC (dC c) * X * specProj MC (dC c)) * F.R = 0 := by
      rw [hconj]; ext i j
      simp only [D1, D2, Matrix.mul_diagonal, Matrix.diagonal_mul, Matrix.zero_apply]
      by_cases hjc : j = c
      · rw [hjc]; by_cases hic : i = c
        · simp [hic]
        · have h0 := hcol i hic; simp [offdiag, hic] at h0
          have h0' : x i c = 0 := h0
          simp [hic, h0']
      · simp [hjc]
    simpa only [Matrix.mul_assoc, Matrix.mul_nonsing_inv F.R F.hR, Matrix.mul_one,
      ← Matrix.mul_assoc F.R F.R⁻¹, Matrix.one_mul, Matrix.mul_zero, Matrix.zero_mul] using
      congrArg (fun Y => F.R * Y * F.R⁻¹) hz

private theorem quadratic_pair_zero_iff (A B : MatK ℂ) (s : ℂ) (hs : s ≠ 0) :
    (A + s • B = 0 ∨ A - s • B = 0) ↔
      ∀ i j k l : Fin 4, A i j * A k l - s ^ 2 * B i j * B k l = 0 := by
  constructor
  · rintro (h | h) i j k l
    · have hij : A i j = -s * B i j := by
        have := congrFun (congrFun h i) j; simp at this; linear_combination this
      have hkl : A k l = -s * B k l := by
        have := congrFun (congrFun h k) l; simp at this; linear_combination this
      rw [hij, hkl]; ring
    · have hij : A i j = s * B i j := by
        have := congrFun (congrFun h i) j; simp at this; linear_combination this
      have hkl : A k l = s * B k l := by
        have := congrFun (congrFun h k) l; simp at this; linear_combination this
      rw [hij, hkl]; ring
  · intro hall
    by_cases hB : B = 0
    · left; ext i j
      have hsq := hall i j i j; rw [hB] at hsq; simp at hsq; simp [hB, hsq]
    · obtain ⟨k₀, l₀, hB0⟩ : ∃ k₀ l₀, B k₀ l₀ ≠ 0 := by
        by_contra! hz; exact hB (Matrix.ext fun i j => hz i j)
      have hfac : (A k₀ l₀ + s * B k₀ l₀) * (A k₀ l₀ - s * B k₀ l₀) = 0 := by
        linear_combination hall k₀ l₀ k₀ l₀
      rcases mul_eq_zero.mp hfac with hp | hm
      · left; ext i j
        have hA0 : A k₀ l₀ = -s * B k₀ l₀ := by linear_combination hp
        have hcross := hall i j k₀ l₀; rw [hA0] at hcross
        simpa using (mul_eq_zero.mp (show (-s * B k₀ l₀) * (A i j + s * B i j) = 0 by
          linear_combination hcross)).resolve_left (mul_ne_zero (neg_ne_zero.mpr hs) hB0)
      · right; ext i j
        have hA0 : A k₀ l₀ = s * B k₀ l₀ := by linear_combination hm
        have hcross := hall i j k₀ l₀; rw [hA0] at hcross
        simpa using (mul_eq_zero.mp (show (s * B k₀ l₀) * (A i j - s * B i j) = 0 by
          linear_combination hcross)).resolve_left (mul_ne_zero hs hB0)

private theorem not_blockDiag_of_irreducible_detPoly (S : Tensor3 ℝ 4 4 4)
    (hirrC : Irreducible ((detPoly S).map Complex.ofRealHom))
    (R : MatK ℂ) (hR : IsUnit R.det) (S₁ S₂ : Finset (Fin 4))
    (hcard1 : S₁.card = 2) (hcard2 : S₂.card = 2) (hdisj : Disjoint S₁ S₂)
    (hzero : ∀ k : Fin 4, ∀ i j : Fin 4,
      ((i ∈ S₁ ∧ j ∈ S₂) ∨ (i ∈ S₂ ∧ j ∈ S₁)) → eigenCoord R (S k) i j = 0) : False := by
  classical
  obtain ⟨a, b, hab, hS1⟩ := Finset.card_eq_two.mp hcard1
  obtain ⟨c, d, hcd, hS2⟩ := Finset.card_eq_two.mp hcard2
  have hmem_ne (x y : Fin 4) (hx : x ∈ S₁) (hy : y ∈ S₂) : x ≠ y :=
    fun h => Finset.disjoint_left.mp hdisj hx (h ▸ hy)
  let σf : Fin 4 → Fin 4 := ![a, b, c, d]
  have hσ_inj : Function.Injective σf := by
    intro i j hij
    have ha1 : a ∈ S₁ := hS1 ▸ by simp
    have hb1 : b ∈ S₁ := hS1 ▸ by simp
    have hc2 : c ∈ S₂ := hS2 ▸ by simp
    have hd2 : d ∈ S₂ := hS2 ▸ by simp
    fin_cases i <;> fin_cases j <;> simp [σf] at hij ⊢
    · exact hab hij
    · exact hmem_ne a c ha1 hc2 hij
    · exact hmem_ne a d ha1 hd2 hij
    · exact hab hij.symm
    · exact hmem_ne b c hb1 hc2 hij
    · exact hmem_ne b d hb1 hd2 hij
    · exact hmem_ne a c ha1 hc2 hij.symm
    · exact hmem_ne b c hb1 hc2 hij.symm
    · exact hcd hij
    · exact hmem_ne a d ha1 hd2 hij.symm
    · exact hmem_ne b d hb1 hd2 hij.symm
    · exact hcd hij.symm
  let σ : Equiv.Perm (Fin 4) := Equiv.ofBijective σf ((Finite.injective_iff_bijective).mp hσ_inj)
  let Xpoly : MatK Poly4C :=
    ∑ k : Fin 4, (MvPolynomial.X k : Poly4C) • (eigenCoord R (S k)).map MvPolynomial.C
  have hXeq : Xpoly = R⁻¹.map MvPolynomial.C * Mpoly S * R.map MvPolynomial.C := by
    simp only [Xpoly, Mpoly, eigenCoord, Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_smul, Matrix.smul_mul]
    refine Finset.sum_congr rfl fun k _ => ?_
    congr 1; ext i j; simp [Matrix.mul_apply, map_sum, map_mul]
  have hXdet : Xpoly.det = (detPoly S).map Complex.ofRealHom := by
    have hd1 : (R⁻¹.map (MvPolynomial.C (σ := Fin 4))).det = MvPolynomial.C R⁻¹.det :=
      ((MvPolynomial.C (σ := Fin 4)).map_det R⁻¹).symm
    have hd2 : (R.map (MvPolynomial.C (σ := Fin 4))).det = MvPolynomial.C R.det :=
      ((MvPolynomial.C (σ := Fin 4)).map_det R).symm
    rw [hXeq, Matrix.det_mul, Matrix.det_mul, hd1, hd2,
      mul_comm _ (Mpoly S).det, mul_assoc, ← map_mul, ← Matrix.det_mul,
      Matrix.nonsing_inv_mul R hR, Matrix.det_one, map_one, mul_one, detPoly, RingHom.map_det]
    congr 1; ext i j
    simp [Mpoly, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, map_sum, map_mul]
  let Y : MatK Poly4C := Xpoly.submatrix σ σ
  have hY_off (i j : Fin 4) (hij : (i.val < 2 ∧ 2 ≤ j.val) ∨ (2 ≤ i.val ∧ j.val < 2)) : Y i j = 0 := by
    have hmem : (σ i ∈ S₁ ∧ σ j ∈ S₂) ∨ (σ i ∈ S₂ ∧ σ j ∈ S₁) := by
      rcases hij with ⟨hi, hj⟩ | ⟨hi, hj⟩
      · left; exact ⟨by fin_cases i <;> simp [σ, σf, hS1] at hi ⊢,
          by fin_cases j <;> simp [σ, σf, hS2] at hj ⊢⟩
      · right; exact ⟨by fin_cases i <;> simp [σ, σf, hS2] at hi ⊢,
          by fin_cases j <;> simp [σ, σf, hS1] at hj ⊢⟩
    change Xpoly (σ i) (σ j) = 0
    simp only [Xpoly, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, Matrix.map_apply]
    exact Finset.sum_eq_zero fun k _ => by rw [hzero k (σ i) (σ j) hmem, map_zero, mul_zero]
  have hblock_det : Y.det = (Y 0 0 * Y 1 1 - Y 0 1 * Y 1 0) * (Y 2 2 * Y 3 3 - Y 2 3 * Y 3 2) := by
    have h02 := hY_off 0 2 (Or.inl ⟨by decide, by decide⟩)
    have h03 := hY_off 0 3 (Or.inl ⟨by decide, by decide⟩)
    have h12 := hY_off 1 2 (Or.inl ⟨by decide, by decide⟩)
    have h13 := hY_off 1 3 (Or.inl ⟨by decide, by decide⟩)
    have h20 := hY_off 2 0 (Or.inr ⟨by decide, by decide⟩)
    have h21 := hY_off 2 1 (Or.inr ⟨by decide, by decide⟩)
    have h30 := hY_off 3 0 (Or.inr ⟨by decide, by decide⟩)
    have h31 := hY_off 3 1 (Or.inr ⟨by decide, by decide⟩)
    rw [Matrix.det_succ_row_zero]
    simp [Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove,
      h02, h03, h12, h13, h20, h21, h30, h31]; ring
  have heval0 (i j : Fin 4) : MvPolynomial.eval (0 : Fin 4 → ℂ) (Y i j) = 0 := by
    change MvPolynomial.eval (0 : Fin 4 → ℂ) (Xpoly (σ i) (σ j)) = 0
    simp [Xpoly, Matrix.sum_apply, Matrix.smul_apply]
  have hnotUnit (Q : Poly4C) (hQ : MvPolynomial.eval (0 : Fin 4 → ℂ) Q = 0) : ¬ IsUnit Q := fun hu => by
    have := hu.map (MvPolynomial.eval (0 : Fin 4 → ℂ)); rw [hQ] at this; exact not_isUnit_zero this
  have hfac : (detPoly S).map Complex.ofRealHom =
      (Y 0 0 * Y 1 1 - Y 0 1 * Y 1 0) * (Y 2 2 * Y 3 3 - Y 2 3 * Y 3 2) := by
    rw [← hXdet, ← Matrix.det_submatrix_equiv_self σ Xpoly, hblock_det]
  exact (hirrC.isUnit_or_isUnit hfac).elim
    (hnotUnit _ (by rw [map_sub, map_mul, map_mul, heval0, heval0, heval0, heval0]; ring))
    (hnotUnit _ (by rw [map_sub, map_mul, map_mul, heval0, heval0, heval0, heval0]; ring))

private theorem of_three_blocks_eq_zero (p : MatK ℂ) (hd : ∀ i, p i i = 0)
    (S : Finset (Fin 4)) (hcard : 3 ≤ S.card) (hB : ∀ c ∈ S, InBlock c p) : p = 0 := by
  ext i j; by_cases hij : i = j
  · subst j; exact hd i
  · by_cases hi : i ∈ S
    · exact (hB i hi j).1
    · have hj : j ∈ S := by
        by_contra hj
        have hle : S.card ≤ (Finset.univ \ ({i, j} : Finset (Fin 4))).card :=
          Finset.card_le_card fun k hk => Finset.mem_sdiff.mpr
            ⟨Finset.mem_univ k, by simp; exact ⟨fun h => hi (h ▸ hk), fun h => hj (h ▸ hk)⟩⟩
        rw [Finset.card_sdiff, Finset.inter_univ, Finset.card_univ, Fintype.card_fin,
          Finset.card_pair hij] at hle
        omega
      exact (hB j hj i).2

private theorem of_three_crosses_eq_zero (p : MatK ℂ) (hd : ∀ i, p i i = 0)
    (S : Finset (Fin 4)) (hcard : 3 ≤ S.card) (hC : ∀ c ∈ S, InCross c p) : p = 0 := by
  ext i j; by_cases hij : i = j
  · subst j; exact hd i
  · have hne : (S \ {i, j}).Nonempty := by
      rw [← Finset.card_pos]
      have h1 := Finset.card_sdiff_add_card_inter S ({i, j} : Finset (Fin 4))
      have h2 : (S ∩ ({i, j} : Finset (Fin 4))).card ≤ 2 :=
        (Finset.card_le_card Finset.inter_subset_right).trans (by rw [Finset.card_pair hij])
      omega
    obtain ⟨c, hc⟩ := hne
    have hcij : c ≠ i ∧ c ≠ j := by simpa using (Finset.mem_sdiff.mp hc).2
    exact hC c (Finset.mem_sdiff.mp hc).1 i j hcij.1.symm hcij.2.symm

/-! ### Section 7: Adjoint Rank, Centralizer, and Main Theorem K Bridge -/

private theorem centralNonscalar_of_adjointRankLeOne (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = 1)
    (hli : LinearIndependent ℝ S)
    (hr : ∀ X ∈ Submodule.span ℝ (Set.range S),
      Module.finrank ℝ (LinearMap.range (adjointOn (Submodule.span ℝ (Set.range S)) X)) ≤ 1) :
    ∃ N : MatK ℝ, (∀ c : ℝ, N ≠ c • (1 : MatK ℝ)) ∧ ∀ k : Fin 4, N * S k = S k * N := by
  classical
  by_cases hcomm : ∀ i j : Fin 4, S i * S j = S j * S i
  · refine ⟨S 1, fun c hc => ?_, hcomm 1⟩
    have h1 := Fintype.linearIndependent_iff.mp hli ![-c, 1, 0, 0] (by simp [Fin.sum_univ_four, h0, hc]) 1
    simp at h1
  · push Not at hcomm; obtain ⟨i, j, hij⟩ := hcomm
    have hi0 : i ≠ 0 := by rintro rfl; simp [h0] at hij
    have hj0 : j ≠ 0 := by rintro rfl; simp [h0] at hij
    have hij' : i ≠ j := fun h => hij (by rw [h])
    obtain ⟨k, hk0, hki, hkj, hall⟩ : ∃ k : Fin 4,
        k ≠ 0 ∧ k ≠ i ∧ k ≠ j ∧ ∀ l : Fin 4, l = 0 ∨ l = i ∨ l = j ∨ l = k := by
      fin_cases i <;> fin_cases j <;> simp_all
      all_goals first
        | exact ⟨1, by decide, by decide, by decide, by decide⟩
        | exact ⟨2, by decide, by decide, by decide, by decide⟩
        | exact ⟨3, by decide, by decide, by decide, by decide⟩
    let F := Fintype.linearCombination ℝ S
    let f (a : Fin 4) : (Fin 4 → ℝ) →ₗ[ℝ] MatK ℝ :=
      (adjointOn (Submodule.span ℝ (Set.range S)) (S a)).comp
        (F.codRestrict _ fun c => by rw [← Fintype.range_linearCombination]; exact ⟨c, rfl⟩)
    have hfr (a : Fin 4) : Module.finrank ℝ (LinearMap.range (f a)) ≤ 1 :=
      (Submodule.finrank_mono (by rintro _ ⟨c, rfl⟩; exact ⟨_, rfl⟩)).trans
        (hr (S a) (Submodule.subset_span ⟨a, rfl⟩))
    have range_line (g : (Fin 4 → ℝ) →ₗ[ℝ] MatK ℝ) (hg : Module.finrank ℝ (LinearMap.range g) ≤ 1)
        (x y : Fin 4 → ℝ) (hx : g x ≠ 0) : ∃ α : ℝ, g y = α • g x := by
      let L := Submodule.span ℝ ({g x} : Set (MatK ℝ))
      have heq : L = LinearMap.range g := Submodule.eq_of_le_of_finrank_le
        (Submodule.span_le.mpr (by rintro _ h; rw [Set.mem_singleton_iff.mp h]; exact ⟨x, rfl⟩))
        (by simpa [L, finrank_span_singleton hx] using hg)
      have hmem : g y ∈ L := by rw [heq]; exact ⟨y, rfl⟩
      obtain ⟨α, hα⟩ := Submodule.mem_span_singleton.mp hmem
      exact ⟨α, hα.symm⟩
    have hsingle (l : Fin 4) : F (Pi.single l 1) = S l := by simp [F]
    obtain ⟨α, hα⟩ := range_line (f i) (hfr i) (Pi.single j 1) (Pi.single k 1)
      (by change S i * F (Pi.single j 1) - F (Pi.single j 1) * S i ≠ 0; rw [hsingle]; exact sub_ne_zero.mpr hij)
    obtain ⟨γ, hγ⟩ := range_line (f j) (hfr j) (Pi.single i 1) (Pi.single k 1)
      (by change S j * F (Pi.single i 1) - F (Pi.single i 1) * S j ≠ 0; rw [hsingle]; exact sub_ne_zero.mpr (Ne.symm hij))
    change S i * F (Pi.single k 1) - F (Pi.single k 1) * S i =
      α • (S i * F (Pi.single j 1) - F (Pi.single j 1) * S i) at hα
    change S j * F (Pi.single k 1) - F (Pi.single k 1) * S j =
      γ • (S j * F (Pi.single i 1) - F (Pi.single i 1) * S j) at hγ
    simp only [hsingle] at hα hγ
    let N := S k - γ • S i - α • S j
    refine ⟨N, fun c hc => ?_, fun l => ?_⟩
    · have he' : F (Pi.single k 1 - γ • Pi.single i 1 - α • Pi.single j 1) = F (c • Pi.single 0 1) := by
        simpa only [map_sub, map_smul, hsingle, h0, N] using hc
      have hh := congrFun ((linearIndependent_iff_injective_fintypeLinearCombination.mp hli) he') k
      simp [hk0, hki, hkj] at hh
    · rcases hall l with hl | hl | hl | hl
      · rw [hl]; simp [h0]
      · rw [hl]; exact (sub_eq_zero.mp (show S i * N - N * S i = 0 by
          dsimp [N]; simp only [mul_sub, sub_mul, Matrix.mul_smul, Matrix.smul_mul]
          linear_combination (norm := module) hα)).symm
      · rw [hl]; exact (sub_eq_zero.mp (show S j * N - N * S j = 0 by
          dsimp [N]; simp only [mul_sub, sub_mul, Matrix.mul_smul, Matrix.smul_mul]
          linear_combination (norm := module) hγ)).symm
      · rw [hl]; exact sub_eq_zero.mp (show N * S k - S k * N = 0 by
          dsimp [N]; simp only [mul_sub, sub_mul, Matrix.mul_smul, Matrix.smul_mul]
          linear_combination (norm := module) -γ • hα - α • hγ)

private theorem exists_adjoint_minor_poly (S : Tensor3 ℝ 4 4 4) (h0 : S 0 = 1)
    (hnad : ¬ ∀ X ∈ Submodule.span ℝ (Set.range S),
      Module.finrank ℝ (LinearMap.range (adjointOn (Submodule.span ℝ (Set.range S)) X)) ≤ 1) :
    ∃ g_ad : Poly4C, g_ad ≠ 0 ∧
      ∀ (t : Fin 4 → ℝ) (F : Simple2R1CFrame (leafMatrix S t)),
        evPoly4C t g_ad ≠ 0 → t 1 ≠ 0 →
        ∀ x y : ℂ, x • offEig F.R (S 2) + y • offEig F.R (S 3) = 0 → x = 0 ∧ y = 0 := by
  push Not at hnad
  obtain ⟨X₀, hX₀V, hrank⟩ := hnad
  rw [Submodule.mem_span_range_iff_exists_fun] at hX₀V
  obtain ⟨t₀, rfl⟩ := hX₀V
  have hex_pair : ∃ a b : Fin 4, ∃ i₁ j₁ i₂ j₂ : Fin 4,
      (leafMatrix S t₀ * S a - S a * leafMatrix S t₀) i₁ j₁ *
        (leafMatrix S t₀ * S b - S b * leafMatrix S t₀) i₂ j₂ -
      (leafMatrix S t₀ * S a - S a * leafMatrix S t₀) i₂ j₂ *
        (leafMatrix S t₀ * S b - S b * leafMatrix S t₀) i₁ j₁ ≠ 0 := by
    by_contra! hall
    have hle : Module.finrank ℝ
        (LinearMap.range (adjointOn (Submodule.span ℝ (Set.range S)) (leafMatrix S t₀))) ≤ 1 := by
      by_cases hz : ∀ a : Fin 4, leafMatrix S t₀ * S a - S a * leafMatrix S t₀ = 0
      · have hrg : LinearMap.range (adjointOn (Submodule.span ℝ (Set.range S)) (leafMatrix S t₀)) = ⊥ := by
          rw [Submodule.eq_bot_iff]; rintro _ ⟨⟨Y, hY⟩, rfl⟩
          rw [Submodule.mem_span_range_iff_exists_fun] at hY; obtain ⟨f, rfl⟩ := hY
          change leafMatrix S t₀ * (∑ k, f k • S k) - (∑ k, f k • S k) * leafMatrix S t₀ = 0
          simp only [Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_smul, Matrix.smul_mul, ← Finset.sum_sub_distrib]
          exact Finset.sum_eq_zero fun k _ => by rw [← smul_sub, hz k, smul_zero]
        rw [hrg, finrank_bot]; omega
      · push Not at hz; obtain ⟨a, ha⟩ := hz
        obtain ⟨i₁, j₁, hij₁⟩ : ∃ i₁ j₁, (leafMatrix S t₀ * S a - S a * leafMatrix S t₀) i₁ j₁ ≠ 0 := by
          by_contra! h; exact ha (Matrix.ext fun i j => h i j)
        have hsub : LinearMap.range (adjointOn (Submodule.span ℝ (Set.range S)) (leafMatrix S t₀)) ≤
            Submodule.span ℝ ({leafMatrix S t₀ * S a - S a * leafMatrix S t₀} : Set (MatK ℝ)) := by
          rintro _ ⟨⟨Y, hY⟩, rfl⟩
          rw [Submodule.mem_span_range_iff_exists_fun] at hY; obtain ⟨f, rfl⟩ := hY
          change leafMatrix S t₀ * (∑ k, f k • S k) - (∑ k, f k • S k) * leafMatrix S t₀ ∈ _
          simp only [Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_smul, Matrix.smul_mul, ← Finset.sum_sub_distrib]
          refine Submodule.sum_mem _ fun b _ => ?_
          rw [← smul_sub]
          let c : ℝ := (leafMatrix S t₀ * S b - S b * leafMatrix S t₀) i₁ j₁ /
            (leafMatrix S t₀ * S a - S a * leafMatrix S t₀) i₁ j₁
          have hbe : leafMatrix S t₀ * S b - S b * leafMatrix S t₀ =
              c • (leafMatrix S t₀ * S a - S a * leafMatrix S t₀) := by
            ext i₂ j₂; simp only [Matrix.smul_apply, smul_eq_mul, c]
            rw [div_mul_eq_mul_div, eq_div_iff hij₁]; linear_combination hall a b i₁ j₁ i₂ j₂
          rw [hbe, smul_smul]; exact Submodule.smul_mem _ _ (Submodule.subset_span rfl)
        exact (Submodule.finrank_mono hsub).trans (finrank_span_singleton ha).le
    change 1 < Module.finrank ℝ (LinearMap.range (adjointOn (Submodule.span ℝ (Set.range S)) (leafMatrix S t₀))) at hrank
    omega
  obtain ⟨a, b, i₁, j₁, i₂, j₂, hdet0⟩ := hex_pair
  let comm (k : Fin 4) : MatK Poly4C :=
    Mpoly S * (S k).map (MvPolynomial.C.comp Complex.ofRealHom) -
    (S k).map (MvPolynomial.C.comp Complex.ofRealHom) * Mpoly S
  let g_ad : Poly4C := comm a i₁ j₁ * comm b i₂ j₂ - comm a i₂ j₂ * comm b i₁ j₁
  have hcomm_ev (t : Fin 4 → ℝ) (k : Fin 4) (i j : Fin 4) :
      evPoly4C t (comm k i j) = ((leafMatrix S t * S k - S k * leafMatrix S t) i j : ℂ) := by
    simp [comm, Mpoly, leafMatrix, evPoly4C, Matrix.mul_apply]
  have hg_ne : g_ad ≠ 0 := by
    intro h0; have hev := congrArg (evPoly4C t₀) h0
    simp only [g_ad, map_sub, map_mul, hcomm_ev, map_zero] at hev
    exact hdet0 (Complex.ofReal_injective (by simpa using hev))
  refine ⟨g_ad, hg_ne, fun t F hgt ht1 x y hxy => ?_⟩
  let Mt := leafMatrix S t; let MC := Mt.map Complex.ofReal
  have hdetC : (MC * (S a).map Complex.ofReal - (S a).map Complex.ofReal * MC) i₁ j₁ *
      (MC * (S b).map Complex.ofReal - (S b).map Complex.ofReal * MC) i₂ j₂ -
    (MC * (S a).map Complex.ofReal - (S a).map Complex.ofReal * MC) i₂ j₂ *
      (MC * (S b).map Complex.ofReal - (S b).map Complex.ofReal * MC) i₁ j₁ ≠ 0 := by
    have h1 : evPoly4C t g_ad =
        ((Mt * S a - S a * Mt) i₁ j₁ * (Mt * S b - S b * Mt) i₂ j₂ -
         (Mt * S a - S a * Mt) i₂ j₂ * (Mt * S b - S b * Mt) i₁ j₁ : ℂ) := by
      simp [g_ad, hcomm_ev, Mt]
    rw [h1] at hgt
    have hm (k : Fin 4) (r s : Fin 4) :
        (MC * (S k).map Complex.ofReal - (S k).map Complex.ofReal * MC) r s =
          ((Mt * S k - S k * Mt) r s : ℂ) := by
      simp [MC, Matrix.mul_apply]
    simpa [hm] using hgt
  let X : MatK ℂ := x • (S 2).map Complex.ofReal + y • (S 3).map Complex.ofReal
  have hX_off : offdiag (F.R⁻¹ * X * F.R) = 0 := by
    have heq : offdiag (F.R⁻¹ * X * F.R) = x • offEig F.R (S 2) + y • offEig F.R (S 3) := by
      ext i j; by_cases h : i = j <;> simp [X, offEig, eigenCoord, offdiag, h, mul_add, add_mul]
    rw [heq, hxy]
  have hX_comm : MC * X - X * MC = 0 := by
    have hdiag : F.R⁻¹ * X * F.R = diagonal (fun i => (F.R⁻¹ * X * F.R) i i) := by
      ext i j; by_cases h : i = j
      · subst h; simp
      · simpa [offdiag, h] using congrFun (congrFun hX_off i) j
    have hcommD : F.R⁻¹ * (MC * X - X * MC) * F.R = 0 := by
      have h1 : F.R⁻¹ * (MC * X - X * MC) * F.R =
          (F.R⁻¹ * MC * F.R) * (F.R⁻¹ * X * F.R) - (F.R⁻¹ * X * F.R) * (F.R⁻¹ * MC * F.R) := by
        simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_assoc,
          ← Matrix.mul_assoc F.R F.R⁻¹, Matrix.mul_nonsing_inv F.R F.hR, Matrix.one_mul]
      rw [h1, show F.R⁻¹ * MC * F.R = diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z] from F.hM,
        hdiag, Matrix.diagonal_mul_diagonal, Matrix.diagonal_mul_diagonal]
      ext i j; by_cases h : i = j <;> simp [h, mul_comm]
    simpa only [Matrix.mul_assoc, Matrix.mul_nonsing_inv F.R F.hR, Matrix.mul_one,
      ← Matrix.mul_assoc F.R F.R⁻¹, Matrix.one_mul, Matrix.mul_zero, Matrix.zero_mul] using
      congrArg (fun Y => F.R * Y * F.R⁻¹) hcommD
  let adC : (Fin 4 → ℂ) →ₗ[ℂ] MatK ℂ :=
    { toFun := fun v => ∑ k : Fin 4, v k • (MC * (S k).map Complex.ofReal - (S k).map Complex.ofReal * MC)
      map_add' := fun u v => by simp [add_smul, Finset.sum_add_distrib]
      map_smul' := fun r u => by simp [Finset.smul_sum, smul_smul] }
  have hrg_ge : 2 ≤ Module.finrank ℂ (LinearMap.range adC) := by
    have hli2 : LinearIndependent ℂ (![adC (Pi.single a 1), adC (Pi.single b 1)] : Fin 2 → MatK ℂ) := by
      rw [Fintype.linearIndependent_iff]; intro f hf
      have hf' : f 0 • (MC * (S a).map Complex.ofReal - (S a).map Complex.ofReal * MC) +
          f 1 • (MC * (S b).map Complex.ofReal - (S b).map Complex.ofReal * MC) = 0 := by
        simpa [adC, Fin.sum_univ_two] using hf
      have h1 := congrFun (congrFun hf' i₁) j₁; have h2 := congrFun (congrFun hf' i₂) j₂
      simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.zero_apply] at h1 h2
      have hf0 : f 0 = 0 := by
        have hmul : ((MC * (S a).map Complex.ofReal - (S a).map Complex.ofReal * MC) i₁ j₁ *
            (MC * (S b).map Complex.ofReal - (S b).map Complex.ofReal * MC) i₂ j₂ -
          (MC * (S a).map Complex.ofReal - (S a).map Complex.ofReal * MC) i₂ j₂ *
            (MC * (S b).map Complex.ofReal - (S b).map Complex.ofReal * MC) i₁ j₁) * f 0 = 0 := by
          linear_combination
            (MC * (S b).map Complex.ofReal - (S b).map Complex.ofReal * MC) i₂ j₂ * h1 -
            (MC * (S b).map Complex.ofReal - (S b).map Complex.ofReal * MC) i₁ j₁ * h2
        exact (mul_eq_zero.mp hmul).resolve_left hdetC
      have hf1 : f 1 = 0 := by
        have hmul : ((MC * (S a).map Complex.ofReal - (S a).map Complex.ofReal * MC) i₁ j₁ *
            (MC * (S b).map Complex.ofReal - (S b).map Complex.ofReal * MC) i₂ j₂ -
          (MC * (S a).map Complex.ofReal - (S a).map Complex.ofReal * MC) i₂ j₂ *
            (MC * (S b).map Complex.ofReal - (S b).map Complex.ofReal * MC) i₁ j₁) * f 1 = 0 := by
          linear_combination
            (MC * (S a).map Complex.ofReal - (S a).map Complex.ofReal * MC) i₁ j₁ * h2 -
            (MC * (S a).map Complex.ofReal - (S a).map Complex.ofReal * MC) i₂ j₂ * h1
        exact (mul_eq_zero.mp hmul).resolve_left hdetC
      intro k; fin_cases k <;> assumption
    calc 2 = Module.finrank ℂ (Submodule.span ℂ
            (Set.range (![adC (Pi.single a 1), adC (Pi.single b 1)] : Fin 2 → MatK ℂ))) := by
          rw [finrank_span_eq_card hli2]; simp
      _ ≤ Module.finrank ℂ (LinearMap.range adC) :=
          Submodule.finrank_mono (Submodule.span_le.mpr (by rintro _ ⟨k, rfl⟩; fin_cases k <;> exact ⟨_, rfl⟩))
  have hker_le : Module.finrank ℂ (LinearMap.ker adC) ≤ 2 := by
    have h := adC.finrank_range_add_finrank_ker; simp only [Module.finrank_pi, Fintype.card_fin] at h; omega
  let e0 : Fin 4 → ℂ := ![1, 0, 0, 0]; let vt : Fin 4 → ℂ := fun k => (t k : ℂ); let vx : Fin 4 → ℂ := ![0, 0, x, y]
  have he0_ker : e0 ∈ LinearMap.ker adC := by change adC e0 = 0; simp [adC, e0, Fin.sum_univ_four, h0]
  have hvt_ker : vt ∈ LinearMap.ker adC := by
    change adC vt = 0
    have hsum : ∑ k : Fin 4, vt k • (S k).map Complex.ofReal = MC := by
      ext i j; simp [MC, Mt, leafMatrix, vt, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
    have hl : adC vt = MC * (∑ k : Fin 4, vt k • (S k).map Complex.ofReal) -
        (∑ k : Fin 4, vt k • (S k).map Complex.ofReal) * MC := by
      simp only [adC, LinearMap.coe_mk, AddHom.coe_mk, Matrix.mul_sum, Matrix.sum_mul,
        Matrix.mul_smul, Matrix.smul_mul, smul_sub, Finset.sum_sub_distrib]
    rw [hl, hsum, sub_self]
  have hvx_ker : vx ∈ LinearMap.ker adC := by
    change adC vx = 0
    have hsum : ∑ k : Fin 4, vx k • (S k).map Complex.ofReal = X := by simp [X, vx, Fin.sum_univ_four]
    have hl : adC vx = MC * (∑ k : Fin 4, vx k • (S k).map Complex.ofReal) -
        (∑ k : Fin 4, vx k • (S k).map Complex.ofReal) * MC := by
      simp only [adC, LinearMap.coe_mk, AddHom.coe_mk, Matrix.mul_sum, Matrix.sum_mul,
        Matrix.mul_smul, Matrix.smul_mul, smul_sub, Finset.sum_sub_distrib]
    rw [hl, hsum, hX_comm]
  by_contra hxy_ne
  have hli3 : LinearIndependent ℂ (![e0, vt, vx] : Fin 3 → Fin 4 → ℂ) := by
    rw [Fintype.linearIndependent_iff]; intro f hf
    have h0' := congrFun hf 0; have h1 := congrFun hf 1
    have h2 := congrFun hf 2; have h3 := congrFun hf 3
    simp [e0, vt, vx, Fin.sum_univ_three] at h0' h1 h2 h3
    have hf1 : f 1 = 0 := h1.resolve_right ht1
    rw [hf1, zero_mul, zero_add] at h2 h3; rw [hf1, zero_mul, add_zero] at h0'
    have hf2 : f 2 = 0 := by
      by_cases hx0 : x = 0
      · exact (mul_eq_zero.mp h3).resolve_right (fun hy => hxy_ne ⟨hx0, hy⟩)
      · exact (mul_eq_zero.mp h2).resolve_right hx0
    intro k; fin_cases k <;> assumption
  have hdim3 : 3 ≤ Module.finrank ℂ (LinearMap.ker adC) := by
    calc 3 = Module.finrank ℂ (Submodule.span ℂ (Set.range (![e0, vt, vx] : Fin 3 → Fin 4 → ℂ))) := by
          rw [finrank_span_eq_card hli3]; simp
      _ ≤ Module.finrank ℂ (LinearMap.ker adC) :=
          Submodule.finrank_mono (Submodule.span_le.mpr (by rintro _ ⟨k, rfl⟩; fin_cases k <;> assumption))
  omega

private theorem map_hankelNumerator_gen {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B)
    (M : MatK A) (cv hv : Fin 4 → A) :
    (hankelNumerator M cv hv).map f = hankelNumerator (M.map f) (f ∘ cv) (f ∘ hv) := by
  have hseq : ∀ n, f (hankelSequence (charpolyCoeffs M) hv n) =
      hankelSequence (f ∘ charpolyCoeffs M) (f ∘ hv) n := fun n => by
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      rw [hankelSequence, hankelSequence]; split_ifs with hn
      · rfl
      · simp only [map_neg, map_sum, map_mul]; congr 1
        exact Finset.sum_congr rfl fun k _ => by rw [ih _ (by omega)]; rfl
  have hk : (krylovMatrix M cv).map f = krylovMatrix (M.map f) (f ∘ cv) := by
    ext i j; change f ((M ^ j.val *ᵥ cv) i) = ((M.map f) ^ j.val *ᵥ (f ∘ cv)) i
    rw [RingHom.map_mulVec, ← Matrix.map_pow]
  have hh : (PersistentPfaffianNet.hankelMatrix (charpolyCoeffs M) hv).map f =
      PersistentPfaffianNet.hankelMatrix (charpolyCoeffs (M.map f)) (f ∘ hv) := by
    ext i j; change f (hankelSequence _ _ _) = _
    rw [hseq]; congr 1; funext k; simp [charpolyCoeffs, Matrix.charpoly_map]
  have hadj : (krylovMatrix M cv).adjugate.map f = (krylovMatrix (M.map f) (f ∘ cv)).adjugate := by
    rw [← RingHom.mapMatrix_apply, RingHom.map_adjugate, RingHom.mapMatrix_apply, hk]
  have hmul_map (X Y : MatK A) : (X * Y).map f = X.map f * Y.map f := by
    ext i j; simp [Matrix.mul_apply]
  simp only [hankelNumerator, hmul_map,
    show (krylovMatrix M cv).adjugate.transpose.map f = ((krylovMatrix M cv).adjugate.map f).transpose from rfl,
    hadj, hh]

private theorem map_hankelNumerator_C (S : Tensor3 ℝ 4 4 4) (c h : Fin 4 → ℝ) (t : Fin 4 → ℝ) :
    (hankelNumerator (Mpoly S) (MvPolynomial.C ∘ Complex.ofReal ∘ c)
      (MvPolynomial.C ∘ Complex.ofReal ∘ h)).map (evPoly4C t) =
    (hankelNumerator (leafMatrix S t) c h).map Complex.ofRealHom := by
  rw [map_hankelNumerator_gen (evPoly4C t), map_hankelNumerator_gen Complex.ofRealHom, Mpoly_map_ev]
  congr 1 <;> funext i <;> simp [evPoly4C]

private theorem charpoly_eval_eigenval_zero (S : Tensor3 ℝ 4 4 4) (t : Fin 4 → ℝ)
    (F : Simple2R1CFrame (leafMatrix S t)) (c : Fin 4) :
    ((Mpoly S).charpoly.map (evPoly4C t)).eval
      ((![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c) = 0 := by
  let lam := (![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c
  rw [charpoly_Mpoly_map_ev S t, charpoly_eval_eq_det_C]
  have hMR : (leafMatrix S t).map Complex.ofReal =
      F.R * diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z] * F.R⁻¹ := by
    simpa only [eigenCoord, Matrix.mul_assoc, Matrix.mul_nonsing_inv F.R F.hR, Matrix.mul_one,
      ← Matrix.mul_assoc F.R F.R⁻¹, Matrix.one_mul] using congrArg (fun X => F.R * X * F.R⁻¹) F.hM
  have hsub : lam • (1 : MatK ℂ) - (leafMatrix S t).map Complex.ofRealHom =
      F.R * (lam • (1 : MatK ℂ) - diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z]) * F.R⁻¹ := by
    change lam • (1 : MatK ℂ) - (leafMatrix S t).map Complex.ofReal = _
    rw [hMR]; simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul,
      Matrix.mul_one, Matrix.mul_nonsing_inv F.R F.hR]
  rw [hsub, Matrix.det_mul, Matrix.det_mul,
    show lam • (1 : MatK ℂ) - diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z] =
      diagonal (fun k => lam - (![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) k) by
      ext i j; by_cases h : i = j <;> simp [h],
    Matrix.det_diagonal, Finset.prod_eq_zero (Finset.mem_univ c) (sub_self lam)]
  simp

private theorem mat_map_mul_rh {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B)
    (X Y : MatK A) : (X * Y).map f = X.map f * Y.map f := by
  ext i j; simp [Matrix.mul_apply]

private theorem mat_map_sub_rh {A B : Type*} [CommRing A] [CommRing B] (f : A →+* B)
    (X Y : MatK A) : (X - Y).map f = X.map f - Y.map f := by
  ext i j; simp

private theorem offEig_comb {M : MatK ℝ} (F : Simple2R1CFrame M) (A B : MatK ℝ) (x y : ℂ) :
    offdiag (F.R⁻¹ * (x • A.map Complex.ofReal + y • B.map Complex.ofReal) * F.R) =
      x • offEig F.R A + y • offEig F.R B := by
  ext i j; by_cases h : i = j <;> simp [offEig, eigenCoord, offdiag, h, mul_add, add_mul]

private theorem offEig_linearComb_real {M : MatK ℝ} (F : Simple2R1CFrame M) (A B : MatK ℝ) (x y : ℝ) :
    offEig F.R (x • A + y • B) = (x : ℂ) • offEig F.R A + (y : ℂ) • offEig F.R B := by
  have hmap : (x • A + y • B).map Complex.ofReal =
      (x : ℂ) • A.map Complex.ofReal + (y : ℂ) • B.map Complex.ofReal := by
    ext i j; simp
  rw [offEig, eigenCoord, hmap, offEig_comb]

private theorem inBlock_smul_cancel {c : Fin 4} {μ : ℂ} {P : MatK ℂ} (hμ : μ ≠ 0)
    (hB : InBlock c (μ • P)) : InBlock c P :=
  fun i => ⟨(mul_eq_zero.mp (by simpa using (hB i).1)).resolve_left hμ,
            (mul_eq_zero.mp (by simpa using (hB i).2)).resolve_left hμ⟩

private theorem inCross_smul_cancel {c : Fin 4} {μ : ℂ} {P : MatK ℂ} (hμ : μ ≠ 0)
    (hC : InCross c (μ • P)) : InCross c P :=
  fun i j hi hj => (mul_eq_zero.mp (by simpa using hC i j hi hj)).resolve_left hμ

private def S2P (S : Tensor3 ℝ 4 4 4) : MatK Poly4C :=
  (S 2).map (MvPolynomial.C.comp Complex.ofRealHom)

private def S3P (S : Tensor3 ℝ 4 4 4) : MatK Poly4C :=
  (S 3).map (MvPolynomial.C.comp Complex.ofRealHom)

private def Hpoly (S : Tensor3 ℝ 4 4 4) (c_vec h : Fin 4 → ℝ) : MatK Poly4C :=
  hankelNumerator (Mpoly S) (MvPolynomial.C ∘ Complex.ofReal ∘ c_vec)
    (MvPolynomial.C ∘ Complex.ofReal ∘ h)

private def αP (S : Tensor3 ℝ 4 4 4) (c_vec h : Fin 4 → ℝ) : Poly4C :=
  pfaffian (Hpoly S c_vec h * S2P S - (S2P S).transpose * Hpoly S c_vec h)

private def βP (S : Tensor3 ℝ 4 4 4) (c_vec h : Fin 4 → ℝ) : Poly4C :=
  pfaffianBilin (Hpoly S c_vec h * S2P S - (S2P S).transpose * Hpoly S c_vec h)
    (Hpoly S c_vec h * S3P S - (S3P S).transpose * Hpoly S c_vec h)

private def γP (S : Tensor3 ℝ 4 4 4) (c_vec h : Fin 4 → ℝ) : Poly4C :=
  pfaffian (Hpoly S c_vec h * S3P S - (S3P S).transpose * Hpoly S c_vec h)

private def M_P (S : Tensor3 ℝ 4 4 4) : MatK (Polynomial Poly4C) :=
  (Mpoly S).map Polynomial.C

private def E_P (S : Tensor3 ℝ 4 4 4) : MatK (Polynomial Poly4C) :=
  specProj (M_P S) Polynomial.X

private def E'_P (S : Tensor3 ℝ 4 4 4) : MatK (Polynomial Poly4C) :=
  specProjComp (M_P S) Polynomial.X

private theorem hsk_ev (S : Tensor3 ℝ 4 4 4) (c_vec : Fin 4 → ℝ) (Z : MatK ℝ) (h t : Fin 4 → ℝ) :
    (Hpoly S c_vec h * Z.map (MvPolynomial.C.comp Complex.ofRealHom) -
      (Z.map (MvPolynomial.C.comp Complex.ofRealHom)).transpose * Hpoly S c_vec h).map (evPoly4C t) =
    (hankelNumerator (leafMatrix S t) c_vec h * Z -
      Z.transpose * hankelNumerator (leafMatrix S t) c_vec h).map Complex.ofRealHom := by
  have hH := map_hankelNumerator_C S c_vec h t
  have he (r s : Fin 4) : evPoly4C t (Hpoly S c_vec h r s) =
      Complex.ofReal (hankelNumerator (leafMatrix S t) c_vec h r s) :=
    congrFun (congrFun hH r) s
  ext i j
  simp only [Matrix.map_apply, Matrix.sub_apply, Matrix.mul_apply, Matrix.transpose_apply,
    map_sub, map_sum, map_mul, RingHom.comp_apply, he]
  simp [evPoly4C]

private theorem hα_ev (S : Tensor3 ℝ 4 4 4) (c_vec h t : Fin 4 → ℝ) :
    evPoly4C t (αP S c_vec h) = Complex.ofReal (pfaffian (hankelNumerator (leafMatrix S t) c_vec h * S 2 -
      (S 2).transpose * hankelNumerator (leafMatrix S t) c_vec h)) := by
  have he (i j : Fin 4) : evPoly4C t ((Hpoly S c_vec h * S2P S - (S2P S).transpose * Hpoly S c_vec h) i j) =
      ((hankelNumerator (leafMatrix S t) c_vec h * S 2 -
        (S 2).transpose * hankelNumerator (leafMatrix S t) c_vec h) i j : ℂ) := by
    simpa [S2P] using congrFun (congrFun (hsk_ev S c_vec (S 2) h t) i) j
  simp only [αP, pfaffian, map_add, map_sub, map_mul, he]; push_cast; rfl

private theorem hβ_ev (S : Tensor3 ℝ 4 4 4) (c_vec h t : Fin 4 → ℝ) :
    evPoly4C t (βP S c_vec h) = Complex.ofReal (pfaffianBilin (hankelNumerator (leafMatrix S t) c_vec h * S 2 -
      (S 2).transpose * hankelNumerator (leafMatrix S t) c_vec h)
      (hankelNumerator (leafMatrix S t) c_vec h * S 3 -
      (S 3).transpose * hankelNumerator (leafMatrix S t) c_vec h)) := by
  have he2 (i j : Fin 4) : evPoly4C t ((Hpoly S c_vec h * S2P S - (S2P S).transpose * Hpoly S c_vec h) i j) =
      ((hankelNumerator (leafMatrix S t) c_vec h * S 2 -
        (S 2).transpose * hankelNumerator (leafMatrix S t) c_vec h) i j : ℂ) := by
    simpa [S2P] using congrFun (congrFun (hsk_ev S c_vec (S 2) h t) i) j
  have he3 (i j : Fin 4) : evPoly4C t ((Hpoly S c_vec h * S3P S - (S3P S).transpose * Hpoly S c_vec h) i j) =
      ((hankelNumerator (leafMatrix S t) c_vec h * S 3 -
        (S 3).transpose * hankelNumerator (leafMatrix S t) c_vec h) i j : ℂ) := by
    simpa [S3P] using congrFun (congrFun (hsk_ev S c_vec (S 3) h t) i) j
  simp only [βP, pfaffianBilin, map_add, map_sub, map_mul, he2, he3]; push_cast; rfl

private theorem hγ_ev (S : Tensor3 ℝ 4 4 4) (c_vec h t : Fin 4 → ℝ) :
    evPoly4C t (γP S c_vec h) = Complex.ofReal (pfaffian (hankelNumerator (leafMatrix S t) c_vec h * S 3 -
      (S 3).transpose * hankelNumerator (leafMatrix S t) c_vec h)) := by
  have he (i j : Fin 4) : evPoly4C t ((Hpoly S c_vec h * S3P S - (S3P S).transpose * Hpoly S c_vec h) i j) =
      ((hankelNumerator (leafMatrix S t) c_vec h * S 3 -
        (S 3).transpose * hankelNumerator (leafMatrix S t) c_vec h) i j : ℂ) := by
    simpa [S3P] using congrFun (congrFun (hsk_ev S c_vec (S 3) h t) i) j
  simp only [γP, pfaffian, map_add, map_sub, map_mul, he]; push_cast; rfl

private theorem hM_ev (S : Tensor3 ℝ 4 4 4) (t : Fin 4 → ℝ) (lam : ℂ) :
    (M_P S).map ((Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))) =
      (leafMatrix S t).map Complex.ofReal := by
  ext r s; simpa [M_P] using congrFun (congrFun (Mpoly_map_ev S t) r) s

private theorem hE_eval (S : Tensor3 ℝ 4 4 4) (t : Fin 4 → ℝ) (lam : ℂ) :
    (E_P S).map ((Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))) =
      specProj ((leafMatrix S t).map Complex.ofReal) lam := by
  rw [E_P, specProj_map, hM_ev]; simp

private theorem hE'_eval (S : Tensor3 ℝ 4 4 4) (t : Fin 4 → ℝ) (lam : ℂ) :
    (E'_P S).map ((Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))) =
      specProjComp ((leafMatrix S t).map Complex.ofReal) lam := by
  rw [E'_P, specProjComp_map, hM_ev]; simp

private structure BridgeCtx (U S : Tensor3 ℝ 4 4 4) where
  h0 : S 0 = 1
  hspan : Submodule.span ℝ (Set.range S) = Submodule.span ℝ (Set.range U)
  hirrC : Irreducible ((detPoly S).map Complex.ofRealHom)
  hbox : PersistentPfaffianNet.PfaffianNetRankLeOneOnBox S
  W : Set (Fin 4 → ℝ)
  hW_open : IsOpen W
  hW_ne : W.Nonempty
  hframe : ∀ t ∈ W, Nonempty (Simple2R1CFrame (leafMatrix S t))
  g_ad : Poly4C
  hg_ad : g_ad ≠ 0
  had_inj : ∀ (t : Fin 4 → ℝ) (F : Simple2R1CFrame (leafMatrix S t)),
    evPoly4C t g_ad ≠ 0 → t 1 ≠ 0 →
    ∀ x y : ℂ, x • offEig F.R (S 2) + y • offEig F.R (S 3) = 0 → x = 0 ∧ y = 0
  c_vec : Fin 4 → ℝ
  g_cyc : Poly4C
  hg_cyc : g_cyc ≠ 0
  hcyc_eval : ∀ t : Fin 4 → ℝ,
    evPoly4C t g_cyc = ((Div443.realKrylov (leafMatrix S t) c_vec).det : ℂ)

private theorem BridgeCtx.span_of_t1 {U S : Tensor3 ℝ 4 4 4} (ctx : BridgeCtx U S)
    (t : Fin 4 → ℝ) (ht1 : t 1 ≠ 0) :
    ∀ k : Fin 4, S k ∈ Submodule.span ℝ ({1, leafMatrix S t, S 2, S 3} : Set (MatK ℝ)) := by
  let V4 := Submodule.span ℝ ({1, leafMatrix S t, S 2, S 3} : Set (MatK ℝ))
  have h1m : (1 : MatK ℝ) ∈ V4 := Submodule.subset_span (by simp)
  have hMm : leafMatrix S t ∈ V4 := Submodule.subset_span (by simp)
  have h2m : S 2 ∈ V4 := Submodule.subset_span (by simp)
  have h3m : S 3 ∈ V4 := Submodule.subset_span (by simp)
  intro k; fin_cases k
  · change S 0 ∈ V4; rw [ctx.h0]; exact h1m
  · change S 1 ∈ V4
    have hS1 : S 1 = (t 1)⁻¹ • (leafMatrix S t - t 0 • (1 : MatK ℝ) - t 2 • S 2 - t 3 • S 3) := by
      have hMexp : leafMatrix S t = t 0 • (1 : MatK ℝ) + t 1 • S 1 + t 2 • S 2 + t 3 • S 3 := by
        simp [leafMatrix, Fin.sum_univ_four, ctx.h0]
      rw [hMexp, show t 0 • (1 : MatK ℝ) + t 1 • S 1 + t 2 • S 2 + t 3 • S 3 -
          t 0 • (1 : MatK ℝ) - t 2 • S 2 - t 3 • S 3 = t 1 • S 1 by abel,
        smul_smul, inv_mul_cancel₀ ht1, one_smul]
    rw [hS1]; exact V4.smul_mem _ (V4.sub_mem (V4.sub_mem (V4.sub_mem hMm (V4.smul_mem _ h1m))
      (V4.smul_mem _ h2m)) (V4.smul_mem _ h3m))
  · exact h2m
  · exact h3m

private theorem BridgeCtx.spanU_of_t1 {U S : Tensor3 ℝ 4 4 4} (ctx : BridgeCtx U S)
    (t : Fin 4 → ℝ) (ht1 : t 1 ≠ 0) :
    ∀ k : Fin 4, U k ∈ Submodule.span ℝ ({1, leafMatrix S t, S 2, S 3} : Set (MatK ℝ)) := fun k => by
  have hkU : U k ∈ Submodule.span ℝ (Set.range U) := Submodule.subset_span ⟨k, rfl⟩
  have hkS : U k ∈ Submodule.span ℝ (Set.range S) := ctx.hspan.symm ▸ hkU
  exact (Submodule.span_le.mpr (by rintro _ ⟨j, rfl⟩; exact ctx.span_of_t1 t ht1 j)) hkS

private theorem BridgeCtx.net_at {U S : Tensor3 ℝ 4 4 4} (ctx : BridgeCtx U S)
    (t : Fin 4 → ℝ) (hct : evPoly4C t ctx.g_cyc ≠ 0) (F : Simple2R1CFrame (leafMatrix S t)) :
    EigenPfaffianNetRankLeOne F (S 2) (S 3) := by
  have hcyc_t : (Div443.realKrylov (leafMatrix S t) ctx.c_vec).det ≠ 0 := by
    rw [ctx.hcyc_eval t] at hct; exact fun h => hct (by simp [h])
  have h2 : S 2 ∈ Submodule.span ℝ (Set.range S) := Submodule.subset_span ⟨2, rfl⟩
  have h3 : S 3 ∈ Submodule.span ℝ (Set.range S) := Submodule.subset_span ⟨3, rfl⟩
  exact eigenPfaffianNetRankLeOne_of_pfaffianNetRankLeOneAt F h2 h3
    (zariski_propagation_pfaffianNetRankLeOne S ctx.hbox t ctx.c_vec hcyc_t)

private theorem BridgeCtx.bez_family {U S : Tensor3 ℝ 4 4 4} (ctx : BridgeCtx U S)
    {ι : Type*} (Q : ι → Polynomial Poly4C) (hnotall : ∃ idx : ι, ¬ (Mpoly S).charpoly ∣ Q idx) :
    ∃ g : Poly4C, g ≠ 0 ∧ ∀ (t : Fin 4 → ℝ) (F : Simple2R1CFrame (leafMatrix S t)),
      evPoly4C t g ≠ 0 → ∀ c : Fin 4,
        ∃ idx : ι, ((Q idx).map (evPoly4C t)).eval
          ((![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c) ≠ 0 := by
  obtain ⟨idx, hnd⟩ := hnotall
  obtain ⟨A, B, g, hg, hbez⟩ := bezout_of_not_dvd_monic_irred (Mpoly S).charpoly (Q idx)
    (irreducible_charpoly_Mpoly S ctx.h0 ctx.hirrC) (Matrix.charpoly_monic (Mpoly S)) hnd
  refine ⟨g, hg, fun t F hgt c => ⟨idx, fun hQ0 => ?_⟩⟩
  let lam := (![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c
  have hmap := congrArg (Polynomial.eval lam ∘ Polynomial.map (evPoly4C t)) hbez
  simp only [Function.comp_apply, Polynomial.map_add, Polynomial.map_mul, Polynomial.map_C,
    Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, lam,
    charpoly_eval_eigenval_zero S t F c, hQ0, mul_zero, add_zero] at hmap
  exact hgt hmap.symm

private theorem dvd_charpoly_eval_zero (S : Tensor3 ℝ 4 4 4) (P : Polynomial Poly4C)
    (hdvd : (Mpoly S).charpoly ∣ P) (t : Fin 4 → ℝ) (F : Simple2R1CFrame (leafMatrix S t)) (c : Fin 4) :
    (P.map (evPoly4C t)).eval ((![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c) = 0 := by
  obtain ⟨q, rfl⟩ := hdvd
  rw [Polynomial.map_mul, Polynomial.eval_mul, charpoly_eval_eigenval_zero S t F c, zero_mul]

private theorem rel_abc_of_hankel (S : Tensor3 ℝ 4 4 4) (c_vec h₀ t : Fin 4 → ℝ)
    (F : Simple2R1CFrame (leafMatrix S t)) (a b c : ℝ) (m₀ : Fin 6 → ℂ)
    (hprop : ∀ x y : ℂ, sixMinorVec (x • offEig F.R (S 2) + y • offEig F.R (S 3)) =
      ((a : ℂ) * x ^ 2 + (b : ℂ) * x * y + (c : ℂ) * y ^ 2) • m₀) :
    ∃ s : ℂ, evPoly4C t (αP S c_vec h₀) = s * a ∧
      evPoly4C t (βP S c_vec h₀) = s * b ∧
      evPoly4C t (γP S c_vec h₀) = s * c ∧ (m₀ = 0 → s = 0) := by
  let Ω := hankelNumerator (leafMatrix S t) c_vec h₀
  have hΩ := (hankel_symmetrizer_parametrization (leafMatrix S t) c_vec).1 h₀
  let DΩ : MatK ℂ := F.R.transpose * Ω.map Complex.ofReal * F.R
  have hDΩ_diag : DΩ = diagonal (fun i => DΩ i i) := by
    have hcomm : DΩ * diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z] =
        diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z] * DΩ := by
      have hM' : F.R⁻¹ * (leafMatrix S t).map Complex.ofReal * F.R =
          diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z] := F.hM
      have hMt' : F.R.transpose * ((leafMatrix S t).map Complex.ofReal).transpose * (F.R⁻¹).transpose =
          diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z] := by
        simpa [Matrix.transpose_mul, Matrix.mul_assoc] using congrArg Matrix.transpose hM'
      have hRR : F.R * F.R⁻¹ = 1 := Matrix.mul_nonsing_inv F.R F.hR
      have hRt : (F.R⁻¹).transpose * F.R.transpose = 1 := by
        rw [← Matrix.transpose_mul, hRR, Matrix.transpose_one]
      have hΩMC : Ω.map Complex.ofReal * (leafMatrix S t).map Complex.ofReal =
          ((leafMatrix S t).map Complex.ofReal).transpose * Ω.map Complex.ofReal := by
        ext r s
        have h1 := congrArg Complex.ofReal (congrFun (congrFun hΩ.2 r) s)
        simpa [Matrix.mul_apply, Matrix.transpose_apply] using h1
      calc DΩ * diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z]
          = F.R.transpose * Ω.map Complex.ofReal * F.R *
              (F.R⁻¹ * (leafMatrix S t).map Complex.ofReal * F.R) := by rw [← hM']
        _ = F.R.transpose * (Ω.map Complex.ofReal * (leafMatrix S t).map Complex.ofReal) * F.R := by
            simp only [Matrix.mul_assoc, ← Matrix.mul_assoc F.R F.R⁻¹, hRR, Matrix.one_mul]
        _ = F.R.transpose * (((leafMatrix S t).map Complex.ofReal).transpose * Ω.map Complex.ofReal) * F.R := by
            rw [hΩMC]
        _ = (F.R.transpose * ((leafMatrix S t).map Complex.ofReal).transpose * (F.R⁻¹).transpose) * DΩ := by
            dsimp [DΩ]
            simp only [Matrix.mul_assoc, ← Matrix.mul_assoc (F.R⁻¹).transpose F.R.transpose, hRt, Matrix.one_mul]
        _ = diagonal ![↑F.lam1, ↑F.lam2, F.z, star F.z] * DΩ := by rw [hMt']
    ext i j; by_cases hij : i = j
    · subst j; simp
    · have he := congrFun (congrFun hcomm i) j
      simp only [Matrix.mul_diagonal, Matrix.diagonal_mul] at he
      have hDij : DΩ i j = 0 :=
        (mul_eq_zero.mp (show (((![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) j -
          (![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) i) * DΩ i j) = 0 by
          linear_combination he)).resolve_left
          (sub_ne_zero.mpr fun h => hij (simple2R1C_dC_injective F h.symm))
      simp [hij, hDij]
  let w : Fin 4 → ℂ := fun i => DΩ i i
  have he := eigen_pfaffian_eval F Ω hΩ.1 w hDΩ_diag
  have hR0 : F.R.det ≠ 0 := isUnit_iff_ne_zero.mp F.hR
  have hv2 : sixMinorVec (offEig F.R (S 2)) = (a : ℂ) • m₀ := by simpa using hprop 1 0
  have hv3 : sixMinorVec (offEig F.R (S 3)) = (c : ℂ) • m₀ := by simpa using hprop 0 1
  have hvb : sixMinorBilin (offEig F.R (S 2)) (offEig F.R (S 3)) = (b : ℂ) • m₀ := by
    have h11 := hprop 1 1; rw [sixMinorVec_linearComb, hv2, hv3] at h11
    ext k; have hk := congrFun h11 k
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, one_pow, one_mul, mul_one] at hk ⊢
    linear_combination hk
  have hsm (q : ℂ) : sixMonomialEval w (q • m₀) = q * sixMonomialEval w m₀ := by
    simp [sixMonomialEval]; ring
  refine ⟨sixMonomialEval w m₀ / F.R.det, ?_, ?_, ?_, fun hm => by simp [hm, sixMonomialEval]⟩
  · rw [hα_ev S c_vec h₀ t, div_mul_eq_mul_div, eq_div_iff hR0, mul_comm _ F.R.det, he.1 (S 2), hv2, hsm]; ring
  · rw [hβ_ev S c_vec h₀ t, div_mul_eq_mul_div, eq_div_iff hR0, mul_comm _ F.R.det, he.2 (S 2) (S 3), hvb, hsm]; ring
  · rw [hγ_ev S c_vec h₀ t, div_mul_eq_mul_div, eq_div_iff hR0, mul_comm _ F.R.det, he.1 (S 3), hv3, hsm]; ring

private theorem BridgeCtx.excl_op {U S : Tensor3 ℝ 4 4 4} (ctx : BridgeCtx U S)
    (xP yP g_nz : Poly4C) (hgnz : g_nz ≠ 0)
    (hxy_nz : ∀ t : Fin 4 → ℝ, evPoly4C t g_nz ≠ 0 → evPoly4C t xP ≠ 0 ∨ evPoly4C t yP ≠ 0)
    (L : MatK (Polynomial Poly4C))
    (hkill : ∀ (t : Fin 4 → ℝ) (F : Simple2R1CFrame (leafMatrix S t)),
      (∀ c i j, ((L i j).map (evPoly4C t)).eval
        ((![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c) = 0) →
      offdiag (F.R⁻¹ * (evPoly4C t xP • (S 2).map Complex.ofReal +
        evPoly4C t yP • (S 3).map Complex.ofReal) * F.R) = 0) :
    ∃ g : Poly4C, g ≠ 0 ∧ ∀ (t : Fin 4 → ℝ) (F : Simple2R1CFrame (leafMatrix S t)),
      evPoly4C t g ≠ 0 → ∀ c : Fin 4, ∃ i j : Fin 4,
        ((L i j).map (evPoly4C t)).eval
          ((![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c) ≠ 0 := by
  have hnot : ∃ idx : Fin 4 × Fin 4, ¬ (Mpoly S).charpoly ∣ L idx.1 idx.2 := by
    by_contra! halld
    obtain ⟨t, htW, hgt⟩ := exists_pt_in_open_ne_zero ctx.W ctx.hW_open ctx.hW_ne
      (ctx.g_ad * g_nz * MvPolynomial.X 1)
      (mul_ne_zero (mul_ne_zero ctx.hg_ad hgnz) (MvPolynomial.X_ne_zero 1))
    simp only [map_mul, mul_ne_zero_iff] at hgt
    obtain ⟨⟨hgad_t, hgnz_t⟩, ht1'⟩ := hgt
    have ht1 : t 1 ≠ 0 := Complex.ofReal_ne_zero.mp (by simpa [evPoly4C] using ht1')
    obtain ⟨F⟩ := ctx.hframe t htW
    have hp0 := hkill t F fun c i j => dvd_charpoly_eval_zero S (L i j) (halld (i, j)) t F c
    rw [offEig_comb] at hp0
    have hxy0 := ctx.had_inj t F hgad_t ht1 (evPoly4C t xP) (evPoly4C t yP) hp0
    rcases hxy_nz t hgnz_t with hx | hy
    · exact hx hxy0.1
    · exact hy hxy0.2
  obtain ⟨g, hg, hspec⟩ := ctx.bez_family (fun idx : Fin 4 × Fin 4 => L idx.1 idx.2) hnot
  exact ⟨g, hg, fun t F hgt c => by obtain ⟨⟨i, j⟩, hij⟩ := hspec t F hgt c; exact ⟨i, j, hij⟩⟩

private theorem BridgeCtx.excl_all_single {U S : Tensor3 ℝ 4 4 4} (ctx : BridgeCtx U S)
    (xP yP g_nz : Poly4C) (hgnz : g_nz ≠ 0)
    (hxy_nz : ∀ t : Fin 4 → ℝ, evPoly4C t g_nz ≠ 0 → evPoly4C t xP ≠ 0 ∨ evPoly4C t yP ≠ 0) :
    ∃ g_out : Poly4C, g_out ≠ 0 ∧
      ∀ (t : Fin 4 → ℝ) (F : Simple2R1CFrame (leafMatrix S t)),
        evPoly4C t g_out ≠ 0 →
        let P_t : MatK ℂ := evPoly4C t xP • (S 2).map Complex.ofReal +
          evPoly4C t yP • (S 3).map Complex.ofReal
        ∀ c : Fin 4,
          ¬ InBlock c (offdiag (F.R⁻¹ * P_t * F.R)) ∧
          ¬ InCross c (offdiag (F.R⁻¹ * P_t * F.R)) ∧
          (∃ j : Fin 4, j ≠ c ∧ offdiag (F.R⁻¹ * P_t * F.R) c j ≠ 0) ∧
          (∃ i : Fin 4, i ≠ c ∧ offdiag (F.R⁻¹ * P_t * F.R) i c ≠ 0) := by
  let XP : MatK (Polynomial Poly4C) := (xP • S2P S + yP • S3P S).map Polynomial.C
  have hXP_ev (t : Fin 4 → ℝ) (lam : ℂ) :
      XP.map ((Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))) =
        evPoly4C t xP • (S 2).map Complex.ofReal + evPoly4C t yP • (S 3).map Complex.ofReal := by
    ext i j; simp [XP, S2P, S3P, evPoly4C]
  let LB := E_P S * XP - XP * E_P S
  let LC := (E'_P S * XP * E'_P S) * M_P S - M_P S * (E'_P S * XP * E'_P S)
  let LR := E_P S * XP * E'_P S
  let LCo := E'_P S * XP * E_P S
  have hLB_ev (t : Fin 4 → ℝ) (lam : ℂ) (i j : Fin 4) :
      ((LB i j).map (evPoly4C t)).eval lam =
        (specProj ((leafMatrix S t).map Complex.ofReal) lam *
          (evPoly4C t xP • (S 2).map Complex.ofReal + evPoly4C t yP • (S 3).map Complex.ofReal) -
        (evPoly4C t xP • (S 2).map Complex.ofReal + evPoly4C t yP • (S 3).map Complex.ofReal) *
          specProj ((leafMatrix S t).map Complex.ofReal) lam) i j := by
    let φ := (Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))
    exact congrFun (congrFun (by
      simp only [LB, mat_map_sub_rh φ, mat_map_mul_rh φ, φ, hE_eval S t lam, hXP_ev t lam] : LB.map φ = _) i) j
  have hLC_ev (t : Fin 4 → ℝ) (lam : ℂ) (i j : Fin 4) :
      ((LC i j).map (evPoly4C t)).eval lam =
        ((specProjComp ((leafMatrix S t).map Complex.ofReal) lam *
          (evPoly4C t xP • (S 2).map Complex.ofReal + evPoly4C t yP • (S 3).map Complex.ofReal) *
          specProjComp ((leafMatrix S t).map Complex.ofReal) lam) * (leafMatrix S t).map Complex.ofReal -
        (leafMatrix S t).map Complex.ofReal *
          (specProjComp ((leafMatrix S t).map Complex.ofReal) lam *
          (evPoly4C t xP • (S 2).map Complex.ofReal + evPoly4C t yP • (S 3).map Complex.ofReal) *
          specProjComp ((leafMatrix S t).map Complex.ofReal) lam)) i j := by
    let φ := (Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))
    exact congrFun (congrFun (by
      simp only [LC, mat_map_sub_rh φ, mat_map_mul_rh φ, φ, hE'_eval S t lam, hXP_ev t lam, hM_ev S t lam] :
        LC.map φ = _) i) j
  have hLR_ev (t : Fin 4 → ℝ) (lam : ℂ) (i j : Fin 4) :
      ((LR i j).map (evPoly4C t)).eval lam =
        (specProj ((leafMatrix S t).map Complex.ofReal) lam *
          (evPoly4C t xP • (S 2).map Complex.ofReal + evPoly4C t yP • (S 3).map Complex.ofReal) *
          specProjComp ((leafMatrix S t).map Complex.ofReal) lam) i j := by
    let φ := (Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))
    exact congrFun (congrFun (by
      simp only [LR, mat_map_mul_rh φ, φ, hE_eval S t lam, hE'_eval S t lam, hXP_ev t lam] : LR.map φ = _) i) j
  have hLCo_ev (t : Fin 4 → ℝ) (lam : ℂ) (i j : Fin 4) :
      ((LCo i j).map (evPoly4C t)).eval lam =
        (specProjComp ((leafMatrix S t).map Complex.ofReal) lam *
          (evPoly4C t xP • (S 2).map Complex.ofReal + evPoly4C t yP • (S 3).map Complex.ofReal) *
          specProj ((leafMatrix S t).map Complex.ofReal) lam) i j := by
    let φ := (Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))
    exact congrFun (congrFun (by
      simp only [LCo, mat_map_mul_rh φ, φ, hE_eval S t lam, hE'_eval S t lam, hXP_ev t lam] : LCo.map φ = _) i) j
  obtain ⟨gB, hgB, hBspec⟩ := ctx.excl_op xP yP g_nz hgnz hxy_nz LB fun t F hall =>
    of_three_blocks_eq_zero _ (fun i => by simp [offdiag]) Finset.univ (by decide) fun c _ =>
      (specProj_block_iff F c _).mp (Matrix.ext fun i j => by rw [← hLB_ev]; exact hall c i j)
  obtain ⟨gC, hgC, hCspec⟩ := ctx.excl_op xP yP g_nz hgnz hxy_nz LC fun t F hall =>
    of_three_crosses_eq_zero _ (fun i => by simp [offdiag]) Finset.univ (by decide) fun c _ =>
      (specProj_cross_iff F c _).mp (Matrix.ext fun i j => by rw [← hLC_ev]; exact hall c i j)
  obtain ⟨gR, hgR, hRspec⟩ := ctx.excl_op xP yP g_nz hgnz hxy_nz LR fun t F hall => by
    ext i j; by_cases hij : i = j
    · subst j; simp [offdiag]
    · exact (specProj_row_zero_iff F i _).mp
        (Matrix.ext fun r s => by rw [← hLR_ev]; exact hall i r s) j (Ne.symm hij)
  obtain ⟨gCo, hgCo, hCospec⟩ := ctx.excl_op xP yP g_nz hgnz hxy_nz LCo fun t F hall => by
    ext i j; by_cases hij : i = j
    · subst j; simp [offdiag]
    · exact (specProj_col_zero_iff F j _).mp
        (Matrix.ext fun r s => by rw [← hLCo_ev]; exact hall j r s) i hij
  refine ⟨gB * gC * gR * gCo, mul_ne_zero (mul_ne_zero (mul_ne_zero hgB hgC) hgR) hgCo,
    fun t F hgt c => ?_⟩
  simp only [map_mul, mul_ne_zero_iff] at hgt
  obtain ⟨⟨⟨hgB_t, hgC_t⟩, hgR_t⟩, hgCo_t⟩ := hgt
  refine ⟨fun hB => ?_, fun hC => ?_, ?_, ?_⟩
  · obtain ⟨i, j, hij⟩ := hBspec t F hgB_t c
    exact hij (by rw [hLB_ev]; exact congrFun (congrFun ((specProj_block_iff F c _).mpr hB) i) j)
  · obtain ⟨i, j, hij⟩ := hCspec t F hgC_t c
    exact hij (by rw [hLC_ev]; exact congrFun (congrFun ((specProj_cross_iff F c _).mpr hC) i) j)
  · by_contra! hrow; obtain ⟨i, j, hij⟩ := hRspec t F hgR_t c
    exact hij (by rw [hLR_ev]; exact congrFun (congrFun ((specProj_row_zero_iff F c _).mpr hrow) i) j)
  · by_contra! hcol; obtain ⟨i, j, hij⟩ := hCospec t F hgCo_t c
    exact hij (by rw [hLCo_ev]; exact congrFun (congrFun ((specProj_col_zero_iff F c _).mpr hcol) i) j)

private theorem theoremK_case_zeroNet {U S : Tensor3 ℝ 4 4 4} (ctx : BridgeCtx U S)
    (hall_zero : ∀ h : Fin 4 → ℝ, αP S ctx.c_vec h = 0 ∧ βP S ctx.c_vec h = 0 ∧ γP S ctx.c_vec h = 0) :
    TheoremKRegime U := by
  let S2_P := (S2P S).map Polynomial.C; let S3_P := (S3P S).map Polynomial.C
  let C2 : MatK (Polynomial Poly4C) := (E'_P S * S2_P * E'_P S) * M_P S - M_P S * (E'_P S * S2_P * E'_P S)
  let C3 : MatK (Polynomial Poly4C) := (E'_P S * S3_P * E'_P S) * M_P S - M_P S * (E'_P S * S3_P * E'_P S)
  let Q0 : Fin 2 × Fin 4 × Fin 4 → Polynomial Poly4C :=
    fun p => if p.1 = 0 then C2 p.2.1 p.2.2 else C3 p.2.1 p.2.2
  have hC2_ev (t : Fin 4 → ℝ) (lam : ℂ) (i j : Fin 4) :
      ((C2 i j).map (evPoly4C t)).eval lam =
        ((specProjComp ((leafMatrix S t).map Complex.ofReal) lam * (S 2).map Complex.ofReal *
          specProjComp ((leafMatrix S t).map Complex.ofReal) lam) * (leafMatrix S t).map Complex.ofReal -
        (leafMatrix S t).map Complex.ofReal *
          (specProjComp ((leafMatrix S t).map Complex.ofReal) lam * (S 2).map Complex.ofReal *
          specProjComp ((leafMatrix S t).map Complex.ofReal) lam)) i j := by
    let φ := (Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))
    have hS2ev : S2_P.map φ = (S 2).map Complex.ofReal := by ext r s; simp [φ, S2_P, S2P, evPoly4C]
    exact congrFun (congrFun (by
      simp only [C2, mat_map_sub_rh φ, mat_map_mul_rh φ, hS2ev, φ, hE'_eval S t lam, hM_ev S t lam] : C2.map φ = _) i) j
  have hC3_ev (t : Fin 4 → ℝ) (lam : ℂ) (i j : Fin 4) :
      ((C3 i j).map (evPoly4C t)).eval lam =
        ((specProjComp ((leafMatrix S t).map Complex.ofReal) lam * (S 3).map Complex.ofReal *
          specProjComp ((leafMatrix S t).map Complex.ofReal) lam) * (leafMatrix S t).map Complex.ofReal -
        (leafMatrix S t).map Complex.ofReal *
          (specProjComp ((leafMatrix S t).map Complex.ofReal) lam * (S 3).map Complex.ofReal *
          specProjComp ((leafMatrix S t).map Complex.ofReal) lam)) i j := by
    let φ := (Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))
    have hS3ev : S3_P.map φ = (S 3).map Complex.ofReal := by ext r s; simp [φ, S3_P, S3P, evPoly4C]
    exact congrFun (congrFun (by
      simp only [C3, mat_map_sub_rh φ, mat_map_mul_rh φ, hS3ev, φ, hE'_eval S t lam, hM_ev S t lam] : C3.map φ = _) i) j
  have hnotall0 : ∃ idx, ¬ (Mpoly S).charpoly ∣ Q0 idx := by
    by_contra! halld
    obtain ⟨t, htW, hgt⟩ := exists_pt_in_open_ne_zero ctx.W ctx.hW_open ctx.hW_ne
      (ctx.g_ad * MvPolynomial.X 1) (mul_ne_zero ctx.hg_ad (MvPolynomial.X_ne_zero 1))
    simp only [map_mul, mul_ne_zero_iff] at hgt
    obtain ⟨hgad_t, ht1'⟩ := hgt
    have ht1 : t 1 ≠ 0 := Complex.ofReal_ne_zero.mp (by simpa [evPoly4C] using ht1')
    obtain ⟨F⟩ := ctx.hframe t htW
    have hC2_all (c : Fin 4) : InCross c (offEig F.R (S 2)) :=
      (specProj_cross_iff F c ((S 2).map Complex.ofReal)).mp <|
        Matrix.ext fun i j => by rw [← hC2_ev]; exact dvd_charpoly_eval_zero S (Q0 (0, i, j)) (halld (0, i, j)) t F c
    have hoff0 : offEig F.R (S 2) = 0 :=
      of_three_crosses_eq_zero _ (fun i => by simp [offdiag]) Finset.univ (by decide) fun c _ => hC2_all c
    exact one_ne_zero (ctx.had_inj t F hgad_t ht1 1 0 (by simp [hoff0])).1
  obtain ⟨g0, hg0, hg0_spec⟩ := ctx.bez_family Q0 hnotall0
  obtain ⟨t, htW, hgt⟩ := exists_pt_in_open_ne_zero ctx.W ctx.hW_open ctx.hW_ne
    (ctx.g_cyc * g0 * MvPolynomial.X 1) (mul_ne_zero (mul_ne_zero ctx.hg_cyc hg0) (MvPolynomial.X_ne_zero 1))
  simp only [map_mul, mul_ne_zero_iff] at hgt
  obtain ⟨⟨hgc_t, hg0_t⟩, ht1'⟩ := hgt
  have ht1 : t 1 ≠ 0 := Complex.ofReal_ne_zero.mp (by simpa [evPoly4C] using ht1')
  obtain ⟨F⟩ := ctx.hframe t htW
  refine TheoremKRegime.eigenPfaffian2R1C (leafMatrix S t) (S 2) (S 3) F
    (ctx.spanU_of_t1 t ht1) (ctx.net_at t hgc_t F) fun a b c m₀ hprop => ?_
  have hall_six_zero : ∀ x y : ℂ, sixMinorVec (x • offEig F.R (S 2) + y • offEig F.R (S 3)) = 0 := by
    have hcyc_t : (Div443.realKrylov (leafMatrix S t) ctx.c_vec).det ≠ 0 := by
      rw [ctx.hcyc_eval t] at hgc_t; exact fun h => hgc_t (by simp [h])
    have hsr_zero (w : Fin 4 → ℂ) (hw : ∀ i, w (σ23 i) = star (w i)) :
        sixMonomialEval w (sixMinorVec (offEig F.R (S 2))) = 0 ∧
        sixMonomialEval w (sixMinorBilin (offEig F.R (S 2)) (offEig F.R (S 3))) = 0 ∧
        sixMonomialEval w (sixMinorVec (offEig F.R (S 3))) = 0 := by
      obtain ⟨Ω, hΩ, hMΩ, hcΩ⟩ := sigmaReal_symmetrizer_from_frame F w hw
      let hm : Fin 4 → ℝ := fun k => ctx.c_vec ⬝ᵥ (Ω *ᵥ (leafMatrix S t ^ k.val *ᵥ ctx.c_vec))
      have hH : hankelNumerator (leafMatrix S t) ctx.c_vec hm =
          ((Div443.realKrylov (leafMatrix S t) ctx.c_vec).det ^ 2) • Ω :=
        hankelNumerator_moments (leafMatrix S t) Ω ctx.c_vec hMΩ
      have hα0 := congrArg (evPoly4C t) (hall_zero hm).1
      have hβ0 := congrArg (evPoly4C t) (hall_zero hm).2.1
      have hγ0 := congrArg (evPoly4C t) (hall_zero hm).2.2
      rw [hα_ev S ctx.c_vec hm t, map_zero, hH] at hα0
      rw [hβ_ev S ctx.c_vec hm t, map_zero, hH] at hβ0
      rw [hγ_ev S ctx.c_vec hm t, map_zero, hH] at hγ0
      have hsc : ((Div443.realKrylov (leafMatrix S t) ctx.c_vec).det ^ 2) ≠ 0 := pow_ne_zero 2 hcyc_t
      have hpf_sc (Z : MatK ℝ) :
          pfaffian (((Div443.realKrylov (leafMatrix S t) ctx.c_vec).det ^ 2 • Ω) * Z -
            Z.transpose * ((Div443.realKrylov (leafMatrix S t) ctx.c_vec).det ^ 2 • Ω)) =
          ((Div443.realKrylov (leafMatrix S t) ctx.c_vec).det ^ 2) ^ 2 *
            pfaffian (Ω * Z - Z.transpose * Ω) := by simp [pfaffian]; ring
      have hpb_sc :
          pfaffianBilin (((Div443.realKrylov (leafMatrix S t) ctx.c_vec).det ^ 2 • Ω) * S 2 -
            (S 2).transpose * ((Div443.realKrylov (leafMatrix S t) ctx.c_vec).det ^ 2 • Ω))
            (((Div443.realKrylov (leafMatrix S t) ctx.c_vec).det ^ 2 • Ω) * S 3 -
            (S 3).transpose * ((Div443.realKrylov (leafMatrix S t) ctx.c_vec).det ^ 2 • Ω)) =
          ((Div443.realKrylov (leafMatrix S t) ctx.c_vec).det ^ 2) ^ 2 *
            pfaffianBilin (Ω * S 2 - (S 2).transpose * Ω) (Ω * S 3 - (S 3).transpose * Ω) := by
        simp [pfaffianBilin]; ring
      rw [hpf_sc] at hα0 hγ0; rw [hpb_sc] at hβ0
      have hαR : pfaffian (Ω * S 2 - (S 2).transpose * Ω) = 0 :=
        (mul_eq_zero.mp (Complex.ofReal_eq_zero.mp hα0)).resolve_left (pow_ne_zero 2 hsc)
      have hβR : pfaffianBilin (Ω * S 2 - (S 2).transpose * Ω) (Ω * S 3 - (S 3).transpose * Ω) = 0 :=
        (mul_eq_zero.mp (Complex.ofReal_eq_zero.mp hβ0)).resolve_left (pow_ne_zero 2 hsc)
      have hγR : pfaffian (Ω * S 3 - (S 3).transpose * Ω) = 0 :=
        (mul_eq_zero.mp (Complex.ofReal_eq_zero.mp hγ0)).resolve_left (pow_ne_zero 2 hsc)
      have he := eigen_pfaffian_eval F Ω hΩ w hcΩ
      exact ⟨by rw [← he.1 (S 2), hαR]; simp, by rw [← he.2 (S 2) (S 3), hβR]; simp,
        by rw [← he.1 (S 3), hγR]; simp⟩
    have hz2 : sixMinorVec (offEig F.R (S 2)) = 0 :=
      sixMonomialEval_eq_zero_of_sigmaReal _ fun w hw => (hsr_zero w hw).1
    have hzb : sixMinorBilin (offEig F.R (S 2)) (offEig F.R (S 3)) = 0 :=
      sixMonomialEval_eq_zero_of_sigmaReal _ fun w hw => (hsr_zero w hw).2.1
    have hz3 : sixMinorVec (offEig F.R (S 3)) = 0 :=
      sixMonomialEval_eq_zero_of_sigmaReal _ fun w hw => (hsr_zero w hw).2.2
    intro x y; rw [sixMinorVec_linearComb, hz2, hzb, hz3]; simp
  have hnoC (c : Fin 4) : ¬ (InCross c (offEig F.R (S 2)) ∧ InCross c (offEig F.R (S 3))) := by
    rintro ⟨hC2, hC3⟩
    obtain ⟨⟨k, i, j⟩, hne⟩ := hg0_spec t F hg0_t c
    fin_cases k
    · exact hne (by simpa [Q0, hC2_ev] using congrFun (congrFun ((specProj_cross_iff F c _).mpr hC2) i) j)
    · exact hne (by simpa [Q0, hC3_ev] using congrFun (congrFun ((specProj_cross_iff F c _).mpr hC3) i) j)
  have htriv (hm0 : m₀ ≠ 0) : a = 0 ∧ b = 0 ∧ c = 0 := by
    obtain ⟨k, hk⟩ := Function.ne_iff.mp hm0
    have h10 := congrFun (hprop 1 0) k; rw [hall_six_zero] at h10; simp at h10
    have h01 := congrFun (hprop 0 1) k; rw [hall_six_zero] at h01; simp at h01
    have ha0 : a = 0 := h10.resolve_right hk
    have hc0 : c = 0 := h01.resolve_right hk
    have h11 := congrFun (hprop 1 1) k; rw [hall_six_zero, ha0, hc0] at h11; simp at h11
    exact ⟨ha0, h11.resolve_right hk, hc0⟩
  refine ⟨fun _ => ⟨hnoC 0, hnoC 1⟩,
    fun hm0 hpos => by obtain ⟨rfl, rfl, rfl⟩ := htriv hm0; norm_num at hpos,
    fun hm0 hneg => by obtain ⟨rfl, rfl, rfl⟩ := htriv hm0; norm_num at hneg,
    fun hm0 hne => by obtain ⟨rfl, rfl, rfl⟩ := htriv hm0; tauto⟩

private theorem theoremK_case_parabolic {U S : Tensor3 ℝ 4 4 4} (ctx : BridgeCtx U S)
    (h₀ : Fin 4 → ℝ)
    (hh₀ : ¬ (αP S ctx.c_vec h₀ = 0 ∧ βP S ctx.c_vec h₀ = 0 ∧ γP S ctx.c_vec h₀ = 0))
    (hΔ : βP S ctx.c_vec h₀ ^ 2 - 4 * αP S ctx.c_vec h₀ * γP S ctx.c_vec h₀ = 0) :
    TheoremKRegime U := by
  let α := αP S ctx.c_vec h₀; let β := βP S ctx.c_vec h₀; let γ := γP S ctx.c_vec h₀
  have hnull_poly : ∃ xP yP g_nz : Poly4C, g_nz ≠ 0 ∧
      α * xP ^ 2 + β * xP * yP + γ * yP ^ 2 = 0 ∧
      (∀ t : Fin 4 → ℝ, evPoly4C t g_nz ≠ 0 →
        (evPoly4C t α ≠ 0 ∨ evPoly4C t β ≠ 0 ∨ evPoly4C t γ ≠ 0) ∧
        (evPoly4C t xP ≠ 0 ∨ evPoly4C t yP ≠ 0)) := by
    by_cases hα : α ≠ 0
    · refine ⟨-β, 2 * α, α, hα, by linear_combination -α * hΔ,
        fun t ht => ⟨Or.inl ht, Or.inr (by simp only [map_mul, map_ofNat]; exact mul_ne_zero (by norm_num) ht)⟩⟩
    · push Not at hα
      have hβ : β = 0 := sq_eq_zero_iff.mp (by simpa [α, β, γ, hα] using hΔ)
      have hγ : γ ≠ 0 := by tauto
      refine ⟨1, 0, γ, hγ, by simp [hα, hβ], fun t ht => ⟨Or.inr (Or.inr ht), Or.inl (by simp)⟩⟩
  obtain ⟨xP, yP, g_nz, hgnz, hquad_zero, hxy_nz⟩ := hnull_poly
  obtain ⟨g_ex, hg_ex, hex_spec⟩ := ctx.excl_all_single xP yP g_nz hgnz (fun t ht => (hxy_nz t ht).2)
  obtain ⟨t, htW, hgt⟩ := exists_pt_in_open_ne_zero ctx.W ctx.hW_open ctx.hW_ne
    (ctx.g_cyc * g_nz * g_ex * MvPolynomial.X 1)
    (mul_ne_zero (mul_ne_zero (mul_ne_zero ctx.hg_cyc hgnz) hg_ex) (MvPolynomial.X_ne_zero 1))
  simp only [map_mul, mul_ne_zero_iff] at hgt
  obtain ⟨⟨⟨hgc_t, hgnz_t⟩, hgex_t⟩, ht1'⟩ := hgt
  have ht1 : t 1 ≠ 0 := Complex.ofReal_ne_zero.mp (by simpa [evPoly4C] using ht1')
  obtain ⟨F⟩ := ctx.hframe t htW
  refine TheoremKRegime.eigenPfaffian2R1C (leafMatrix S t) (S 2) (S 3) F
    (ctx.spanU_of_t1 t ht1) (ctx.net_at t hgc_t F) fun a b c m₀ hprop => ?_
  obtain ⟨s, hsα, hsβ, hsγ, hsm0⟩ := rel_abc_of_hankel S ctx.c_vec h₀ t F a b c m₀ hprop
  change evPoly4C t α = s * a at hsα
  change evPoly4C t β = s * b at hsβ
  change evPoly4C t γ = s * c at hsγ
  have hs_ne : s ≠ 0 := fun hs0 => by
    rw [hs0, zero_mul] at hsα hsβ hsγ; rcases (hxy_nz t hgnz_t).1 with h | h | h <;> tauto
  have hm0_ne : m₀ ≠ 0 := fun hm => hs_ne (hsm0 hm)
  have habc_ne : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0 := by
    by_contra! h
    rw [h.1] at hsα; rw [h.2.1] at hsβ; rw [h.2.2] at hsγ
    simp only [Complex.ofReal_zero, mul_zero] at hsα hsβ hsγ
    rcases (hxy_nz t hgnz_t).1 with h1 | h1 | h1 <;> tauto
  have hdisc0 : b ^ 2 - 4 * a * c = 0 := by
    have hΔt := congrArg (evPoly4C t) hΔ
    change evPoly4C t (β ^ 2 - 4 * α * γ) = evPoly4C t 0 at hΔt
    simp only [map_sub, map_pow, map_mul, map_ofNat, map_zero, hsα, hsβ, hsγ] at hΔt
    exact Complex.ofReal_eq_zero.mp ((mul_eq_zero.mp (show s ^ 2 * ((b ^ 2 - 4 * a * c : ℝ) : ℂ) = 0 by
      push_cast; linear_combination hΔt)).resolve_left (pow_ne_zero 2 hs_ne))
  refine ⟨fun h => by rcases h with h | h; exact (hm0_ne h).elim; tauto,
    fun _ hpos => by linarith, fun _ hneg => by linarith,
    fun _ _ _ x y hxy hroot => ?_⟩
  let x₀ := evPoly4C t xP; let y₀ := evPoly4C t yP
  have hq1 : (a : ℂ) * x₀ ^ 2 + (b : ℂ) * x₀ * y₀ + (c : ℂ) * y₀ ^ 2 = 0 := by
    have hq0 : evPoly4C t α * x₀ ^ 2 + evPoly4C t β * x₀ * y₀ + evPoly4C t γ * y₀ ^ 2 = 0 := by
      simpa [x₀, y₀] using congrArg (evPoly4C t) hquad_zero
    rw [hsα, hsβ, hsγ] at hq0
    exact (mul_eq_zero.mp (show s * _ = 0 by linear_combination hq0)).resolve_left hs_ne
  have hdet0 : (x : ℂ) * y₀ - x₀ * (y : ℂ) = 0 := by
    by_cases ha0 : a ≠ 0
    · have haC : (a : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr ha0
      have hdC : ((b : ℂ) ^ 2 - 4 * (a : ℂ) * (c : ℂ)) = 0 := by exact_mod_cast hdisc0
      have hrC : (a : ℂ) * (x : ℂ) ^ 2 + (b : ℂ) * (x : ℂ) * (y : ℂ) + (c : ℂ) * (y : ℂ) ^ 2 = 0 := by
        exact_mod_cast hroot
      have hl1 : 2 * (a : ℂ) * x + (b : ℂ) * y = 0 := sq_eq_zero_iff.mp (by
        linear_combination 4 * (a : ℂ) * hrC + (y : ℂ) ^ 2 * hdC)
      have hl2 : 2 * (a : ℂ) * x₀ + (b : ℂ) * y₀ = 0 := sq_eq_zero_iff.mp (by
        linear_combination 4 * (a : ℂ) * hq1 + y₀ ^ 2 * hdC)
      exact (mul_eq_zero.mp (show (2 * (a : ℂ)) * ((x : ℂ) * y₀ - x₀ * (y : ℂ)) = 0 by
        linear_combination y₀ * hl1 - (y : ℂ) * hl2)).resolve_left (mul_ne_zero (by norm_num) haC)
    · push Not at ha0
      have hb0 : b = 0 := sq_eq_zero_iff.mp (by rw [ha0] at hdisc0; linarith)
      have hc0 : c ≠ 0 := by tauto
      have hy0 : (y : ℂ) = 0 := by
        rw [ha0, hb0] at hroot; simp at hroot
        exact Complex.ofReal_eq_zero.mpr (hroot.resolve_left hc0)
      have hy0' : y₀ = 0 := by
        rw [ha0, hb0] at hq1; simp at hq1
        exact hq1.resolve_left hc0
      rw [hy0, hy0']; ring
  have hscale : ∃ μ : ℂ, μ ≠ 0 ∧ (x : ℂ) = μ * x₀ ∧ (y : ℂ) = μ * y₀ := by
    rcases (hxy_nz t hgnz_t).2 with hx₀ | hy₀
    · refine ⟨(x : ℂ) / x₀, fun h0 => ?_, by rw [div_mul_cancel₀ _ hx₀],
        by rw [div_mul_eq_mul_div, eq_div_iff hx₀]; linear_combination -hdet0⟩
      have hx : (x : ℂ) = 0 := (div_eq_zero_iff.mp h0).resolve_right hx₀
      rw [hx, zero_mul, zero_sub, neg_eq_zero] at hdet0
      have hy : (y : ℂ) = 0 := (mul_eq_zero.mp hdet0).resolve_left hx₀
      rcases hxy with h | h
      · exact h (Complex.ofReal_eq_zero.mp hx)
      · exact h (Complex.ofReal_eq_zero.mp hy)
    · refine ⟨(y : ℂ) / y₀, fun h0 => ?_,
        by rw [div_mul_eq_mul_div, eq_div_iff hy₀]; linear_combination hdet0, by rw [div_mul_cancel₀ _ hy₀]⟩
      have hy : (y : ℂ) = 0 := (div_eq_zero_iff.mp h0).resolve_right hy₀
      rw [hy, mul_zero, sub_zero] at hdet0
      have hx : (x : ℂ) = 0 := (mul_eq_zero.mp hdet0).resolve_right hy₀
      rcases hxy with h | h
      · exact h (Complex.ofReal_eq_zero.mp hx)
      · exact h (Complex.ofReal_eq_zero.mp hy)
  obtain ⟨μ, hμ, hμx, hμy⟩ := hscale
  let P_t : MatK ℂ := x₀ • (S 2).map Complex.ofReal + y₀ • (S 3).map Complex.ofReal
  have hP_off : offdiag (F.R⁻¹ * P_t * F.R) = x₀ • offEig F.R (S 2) + y₀ • offEig F.R (S 3) :=
    offEig_comb F (S 2) (S 3) x₀ y₀
  have hp_zero : sixMinorVec (offdiag (F.R⁻¹ * P_t * F.R)) = 0 := by
    rw [hP_off, hprop x₀ y₀, hq1, zero_smul]
  obtain ⟨u, v, huv⟩ : InImage (offdiag (F.R⁻¹ * P_t * F.R)) := by
    rcases sixMinorVec_zero_mem_variety _ (fun i => by simp [offdiag]) hp_zero with
      hImg | ⟨idx, hC⟩ | ⟨idx, hB⟩
    · exact hImg
    · exact ((hex_spec t F hgex_t idx).2.1 hC).elim
    · exact ((hex_spec t F hgex_t idx).1 hB).elim
  have hu_ne (i : Fin 4) : u i ≠ 0 := fun hui => by
    obtain ⟨j, hji, hne⟩ := (hex_spec t F hgex_t i).2.2.1
    rw [← huv] at hne; simp [offdiag, Ne.symm hji, vecMulVec_apply, hui] at hne
  have hv_ne (j : Fin 4) : v j ≠ 0 := fun hvj => by
    obtain ⟨i, hij, hne⟩ := (hex_spec t F hgex_t j).2.2.2
    rw [← huv] at hne; simp [offdiag, hij, vecMulVec_apply, hvj] at hne
  refine ⟨μ • u, v, fun i => mul_ne_zero hμ (hu_ne i), hv_ne, ?_⟩
  rw [offEig_linearComb_real, hμx, hμy]; ext i j
  have hij := congrFun (congrFun (huv.trans hP_off) i) j
  by_cases h : i = j
  · simp [offdiag, h]
  · simp only [offdiag, h, ↓reduceIte, vecMulVec_apply, Pi.smul_apply, smul_eq_mul,
      Matrix.add_apply, Matrix.smul_apply] at hij ⊢
    linear_combination μ * hij

private theorem theoremK_case_rankTwo_alphaZero {U S : Tensor3 ℝ 4 4 4} (ctx : BridgeCtx U S)
    (h₀ : Fin 4 → ℝ) (hα : αP S ctx.c_vec h₀ = 0)
    (hΔ : βP S ctx.c_vec h₀ ^ 2 - 4 * αP S ctx.c_vec h₀ * γP S ctx.c_vec h₀ ≠ 0) :
    TheoremKRegime U := by
  let α := αP S ctx.c_vec h₀; let β := βP S ctx.c_vec h₀; let γ := γP S ctx.c_vec h₀
  have hβ : β ≠ 0 := fun h0 => hΔ (by simp [β, hα, h0])
  obtain ⟨g1, hg1, h1_spec⟩ := ctx.excl_all_single 1 0 1 one_ne_zero (fun _ _ => Or.inl (by simp))
  obtain ⟨g2, hg2, h2_spec⟩ := ctx.excl_all_single (-γ) β β hβ (fun _ ht => Or.inr ht)
  obtain ⟨t, htW, hgt⟩ := exists_pt_in_open_ne_zero ctx.W ctx.hW_open ctx.hW_ne
    (ctx.g_cyc * β * g1 * g2 * MvPolynomial.X 1)
    (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero ctx.hg_cyc hβ) hg1) hg2) (MvPolynomial.X_ne_zero 1))
  simp only [map_mul, mul_ne_zero_iff] at hgt
  obtain ⟨⟨⟨⟨hgc_t, hβ_t⟩, hg1_t⟩, hg2_t⟩, ht1'⟩ := hgt
  have ht1 : t 1 ≠ 0 := Complex.ofReal_ne_zero.mp (by simpa [evPoly4C] using ht1')
  obtain ⟨F⟩ := ctx.hframe t htW
  refine TheoremKRegime.eigenPfaffian2R1C (leafMatrix S t) (S 2) (S 3) F
    (ctx.spanU_of_t1 t ht1) (ctx.net_at t hgc_t F) fun a b c m₀ hprop => ?_
  obtain ⟨s, hsα, hsβ, hsγ, hsm0⟩ := rel_abc_of_hankel S ctx.c_vec h₀ t F a b c m₀ hprop
  change evPoly4C t α = s * a at hsα
  change evPoly4C t β = s * b at hsβ
  change evPoly4C t γ = s * c at hsγ
  have hs_ne : s ≠ 0 := fun hs0 => hβ_t (by rw [hsβ, hs0, zero_mul])
  have hm0_ne : m₀ ≠ 0 := fun hm => hs_ne (hsm0 hm)
  have ha0 : a = 0 := Complex.ofReal_eq_zero.mp ((mul_eq_zero.mp
    (by rw [← hsα, show α = 0 from hα, map_zero] : s * (a : ℂ) = 0)).resolve_left hs_ne)
  have hb_ne : b ≠ 0 := fun hb0 => hβ_t (by rw [hsβ, hb0]; simp)
  have hdisc_pos : 0 < b ^ 2 - 4 * a * c := by rw [ha0]; nlinarith [sq_pos_of_ne_zero hb_ne]
  have hroot_noBC (x y : ℂ) (hxy : x ≠ 0 ∨ y ≠ 0)
      (hr : (a : ℂ) * x ^ 2 + (b : ℂ) * x * y + (c : ℂ) * y ^ 2 = 0) (idx : Fin 4) :
      ¬ InBlock idx (x • offEig F.R (S 2) + y • offEig F.R (S 3)) ∧
      ¬ InCross idx (x • offEig F.R (S 2) + y • offEig F.R (S 3)) := by
    rw [ha0, Complex.ofReal_zero] at hr
    rcases mul_eq_zero.mp (show y * ((b : ℂ) * x + (c : ℂ) * y) = 0 by linear_combination hr) with
      hy0 | hlin
    · have hx0 : x ≠ 0 := hxy.resolve_right (not_not.mpr hy0)
      have hsp := h1_spec t F hg1_t idx
      simp only [map_one, map_zero, one_smul, zero_smul, add_zero] at hsp
      rw [hy0, zero_smul, add_zero]
      exact ⟨fun hB => hsp.1 (inBlock_smul_cancel hx0 hB), fun hC => hsp.2.1 (inCross_smul_cancel hx0 hC)⟩
    · have hy0 : y ≠ 0 := fun hy => by
        rw [hy, mul_zero, add_zero] at hlin
        exact (hxy.resolve_right (not_not.mpr hy)) ((mul_eq_zero.mp hlin).resolve_left (Complex.ofReal_ne_zero.mpr hb_ne))
      let μ : ℂ := y / evPoly4C t β
      have hμ : μ ≠ 0 := div_ne_zero hy0 hβ_t
      have hμx : x = μ * (-evPoly4C t γ) := by
        dsimp [μ]; rw [div_mul_eq_mul_div, eq_div_iff hβ_t, hsβ, hsγ]; linear_combination s * hlin
      have hμy : y = μ * evPoly4C t β := by dsimp [μ]; rw [div_mul_cancel₀ _ hβ_t]
      have hsp := h2_spec t F hg2_t idx
      simp only [map_neg, offEig_comb] at hsp
      rw [show x • offEig F.R (S 2) + y • offEig F.R (S 3) =
          μ • ((-evPoly4C t γ) • offEig F.R (S 2) + evPoly4C t β • offEig F.R (S 3)) by
        rw [hμx, hμy]; ext i j; simp; ring]
      exact ⟨fun hB => hsp.1 (inBlock_smul_cancel hμ hB), fun hC => hsp.2.1 (inCross_smul_cancel hμ hC)⟩
  refine ⟨fun h => by rcases h with h | h; exact (hm0_ne h).elim; exact (hb_ne h.2.1).elim,
    fun _ _ x y hxy hr idx _ => by
      rw [offEig_linearComb_real]
      exact hroot_noBC x y (hxy.imp Complex.ofReal_ne_zero.mpr Complex.ofReal_ne_zero.mpr)
        (by exact_mod_cast hr) idx,
    fun _ hneg => by linarith, fun _ _ h0 => by linarith⟩

private theorem partition_of_cov_fin4 (S₁ S₂ : Finset (Fin 4))
    (hc1 : S₁.card ≤ 2) (hc2 : S₂.card ≤ 2) (hun : S₁ ∪ S₂ = Finset.univ) :
    S₁.card = 2 ∧ S₂.card = 2 ∧ Disjoint S₁ S₂ := by
  have hsum4 : 4 ≤ S₁.card + S₂.card := by
    calc 4 = (Finset.univ : Finset (Fin 4)).card := by decide
      _ = (S₁ ∪ S₂).card := by rw [hun]
      _ ≤ S₁.card + S₂.card := Finset.card_union_le S₁ S₂
  have h1 : S₁.card = 2 := by omega
  have h2 : S₂.card = 2 := by omega
  refine ⟨h1, h2, ?_⟩
  rw [Finset.disjoint_iff_inter_eq_empty]
  have h := Finset.card_union_add_card_inter S₁ S₂
  rw [hun, h1, h2] at h; simp only [Finset.card_univ, Fintype.card_fin] at h
  exact Finset.card_eq_zero.mp (by omega)

private theorem theoremK_case_rankTwo_alphaNeZero {U S : Tensor3 ℝ 4 4 4} (ctx : BridgeCtx U S)
    (h₀ : Fin 4 → ℝ) (hα : αP S ctx.c_vec h₀ ≠ 0)
    (hΔ : βP S ctx.c_vec h₀ ^ 2 - 4 * αP S ctx.c_vec h₀ * γP S ctx.c_vec h₀ ≠ 0) :
    TheoremKRegime U := by
  classical
  let α := αP S ctx.c_vec h₀; let β := βP S ctx.c_vec h₀; let γ := γP S ctx.c_vec h₀
  let Δ : Poly4C := β ^ 2 - 4 * α * γ
  let UP : MatK (Polynomial Poly4C) := ((-β) • S2P S + (2 * α) • S3P S).map Polynomial.C
  let VP : MatK (Polynomial Poly4C) := (S2P S).map Polynomial.C
  let AB := E_P S * UP - UP * E_P S; let BB := E_P S * VP - VP * E_P S
  let AC := (E'_P S * UP * E'_P S) * M_P S - M_P S * (E'_P S * UP * E'_P S)
  let BC := (E'_P S * VP * E'_P S) * M_P S - M_P S * (E'_P S * VP * E'_P S)
  let QB : (Fin 4 × Fin 4) × (Fin 4 × Fin 4) → Polynomial Poly4C :=
    fun pq => AB pq.1.1 pq.1.2 * AB pq.2.1 pq.2.2 - Polynomial.C Δ * BB pq.1.1 pq.1.2 * BB pq.2.1 pq.2.2
  let QC : (Fin 4 × Fin 4) × (Fin 4 × Fin 4) → Polynomial Poly4C :=
    fun pq => AC pq.1.1 pq.1.2 * AC pq.2.1 pq.2.2 - Polynomial.C Δ * BC pq.1.1 pq.1.2 * BC pq.2.1 pq.2.2
  have hUP_ev (t : Fin 4 → ℝ) (lam : ℂ) :
      UP.map ((Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))) =
        (-evPoly4C t β) • (S 2).map Complex.ofReal + (2 * evPoly4C t α) • (S 3).map Complex.ofReal := by
    ext i j; simp [UP, S2P, S3P, evPoly4C]
  have hVP_ev (t : Fin 4 → ℝ) (lam : ℂ) :
      VP.map ((Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))) =
        (S 2).map Complex.ofReal := by ext i j; simp [VP, S2P, evPoly4C]
  have hQB_iff (t : Fin 4 → ℝ) (F : Simple2R1CFrame (leafMatrix S t)) (c : Fin 4)
      (δ : ℂ) (hδ2 : δ ^ 2 = evPoly4C t Δ) (hδ0 : δ ≠ 0) :
      (∀ pq, ((QB pq).map (evPoly4C t)).eval
        ((![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c) = 0) ↔
      InBlock c ((-evPoly4C t β + δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)) ∨
      InBlock c ((-evPoly4C t β - δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)) := by
    let lam := (![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c
    let φ := (Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))
    let U_t : MatK ℂ := (-evPoly4C t β) • (S 2).map Complex.ofReal + (2 * evPoly4C t α) • (S 3).map Complex.ofReal
    let V_t : MatK ℂ := (S 2).map Complex.ofReal
    let E_t := specProj ((leafMatrix S t).map Complex.ofReal) lam
    let A_t := E_t * U_t - U_t * E_t; let B_t := E_t * V_t - V_t * E_t
    have hAev (i j : Fin 4) : ((AB i j).map (evPoly4C t)).eval lam = A_t i j :=
      congrFun (congrFun (by
        simp only [AB, A_t, E_t, U_t, mat_map_sub_rh φ, mat_map_mul_rh φ, φ, hE_eval S t lam, hUP_ev t lam] :
          AB.map φ = A_t) i) j
    have hBev (i j : Fin 4) : ((BB i j).map (evPoly4C t)).eval lam = B_t i j :=
      congrFun (congrFun (by
        simp only [BB, B_t, E_t, V_t, mat_map_sub_rh φ, mat_map_mul_rh φ, φ, hE_eval S t lam, hVP_ev t lam] :
          BB.map φ = B_t) i) j
    have h1 : (∀ pq, ((QB pq).map (evPoly4C t)).eval lam = 0) ↔
        ∀ i j k l : Fin 4, A_t i j * A_t k l - δ ^ 2 * B_t i j * B_t k l = 0 := by
      constructor
      · intro h i j k l; simpa [QB, hAev, hBev, hδ2] using h ((i, j), (k, l))
      · intro h ⟨⟨i, j⟩, ⟨k, l⟩⟩; simpa [QB, hAev, hBev, hδ2] using h i j k l
    have hUp : U_t + δ • V_t = (-evPoly4C t β + δ) • (S 2).map Complex.ofReal +
        (2 * evPoly4C t α) • (S 3).map Complex.ofReal := by dsimp [U_t, V_t]; ext r s; simp; ring
    have hUm : U_t - δ • V_t = (-evPoly4C t β - δ) • (S 2).map Complex.ofReal +
        (2 * evPoly4C t α) • (S 3).map Complex.ofReal := by dsimp [U_t, V_t]; ext r s; simp; ring
    have hBp := specProj_block_iff F c (U_t + δ • V_t); dsimp only at hBp
    have hBm := specProj_block_iff F c (U_t - δ • V_t); dsimp only at hBm
    rw [h1, ← quadratic_pair_zero_iff A_t B_t δ hδ0,
      show A_t + δ • B_t = E_t * (U_t + δ • V_t) - (U_t + δ • V_t) * E_t by
        dsimp [A_t, B_t]; simp [Matrix.mul_add, Matrix.add_mul, smul_sub]; abel,
      show A_t - δ • B_t = E_t * (U_t - δ • V_t) - (U_t - δ • V_t) * E_t by
        dsimp [A_t, B_t]; simp [Matrix.mul_sub, Matrix.sub_mul, smul_sub]; abel,
      hBp, hBm, hUp, hUm, offEig_comb, offEig_comb]
  have hQC_iff (t : Fin 4 → ℝ) (F : Simple2R1CFrame (leafMatrix S t)) (c : Fin 4)
      (δ : ℂ) (hδ2 : δ ^ 2 = evPoly4C t Δ) (hδ0 : δ ≠ 0) :
      (∀ pq, ((QC pq).map (evPoly4C t)).eval
        ((![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c) = 0) ↔
      InCross c ((-evPoly4C t β + δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)) ∨
      InCross c ((-evPoly4C t β - δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)) := by
    let lam := (![↑F.lam1, ↑F.lam2, F.z, star F.z] : Fin 4 → ℂ) c
    let φ := (Polynomial.evalRingHom lam).comp (Polynomial.mapRingHom (evPoly4C t))
    let U_t : MatK ℂ := (-evPoly4C t β) • (S 2).map Complex.ofReal + (2 * evPoly4C t α) • (S 3).map Complex.ofReal
    let V_t : MatK ℂ := (S 2).map Complex.ofReal
    let MC := (leafMatrix S t).map Complex.ofReal
    let E'_t := specProjComp MC lam
    let A_t := (E'_t * U_t * E'_t) * MC - MC * (E'_t * U_t * E'_t)
    let B_t := (E'_t * V_t * E'_t) * MC - MC * (E'_t * V_t * E'_t)
    have hAev (i j : Fin 4) : ((AC i j).map (evPoly4C t)).eval lam = A_t i j :=
      congrFun (congrFun (by
        simp only [AC, A_t, E'_t, MC, U_t, mat_map_sub_rh φ, mat_map_mul_rh φ, φ,
          hE'_eval S t lam, hUP_ev t lam, hM_ev S t lam] : AC.map φ = A_t) i) j
    have hBev (i j : Fin 4) : ((BC i j).map (evPoly4C t)).eval lam = B_t i j :=
      congrFun (congrFun (by
        simp only [BC, B_t, E'_t, MC, V_t, mat_map_sub_rh φ, mat_map_mul_rh φ, φ,
          hE'_eval S t lam, hVP_ev t lam, hM_ev S t lam] : BC.map φ = B_t) i) j
    have h1 : (∀ pq, ((QC pq).map (evPoly4C t)).eval lam = 0) ↔
        ∀ i j k l : Fin 4, A_t i j * A_t k l - δ ^ 2 * B_t i j * B_t k l = 0 := by
      constructor
      · intro h i j k l; simpa [QC, hAev, hBev, hδ2] using h ((i, j), (k, l))
      · intro h ⟨⟨i, j⟩, ⟨k, l⟩⟩; simpa [QC, hAev, hBev, hδ2] using h i j k l
    have hUp : U_t + δ • V_t = (-evPoly4C t β + δ) • (S 2).map Complex.ofReal +
        (2 * evPoly4C t α) • (S 3).map Complex.ofReal := by dsimp [U_t, V_t]; ext r s; simp; ring
    have hUm : U_t - δ • V_t = (-evPoly4C t β - δ) • (S 2).map Complex.ofReal +
        (2 * evPoly4C t α) • (S 3).map Complex.ofReal := by dsimp [U_t, V_t]; ext r s; simp; ring
    have hCp := specProj_cross_iff F c (U_t + δ • V_t); dsimp only at hCp
    have hCm := specProj_cross_iff F c (U_t - δ • V_t); dsimp only at hCm
    rw [h1, ← quadratic_pair_zero_iff A_t B_t δ hδ0,
      show A_t + δ • B_t = (E'_t * (U_t + δ • V_t) * E'_t) * MC - MC * (E'_t * (U_t + δ • V_t) * E'_t) by
        dsimp [A_t, B_t]; simp [Matrix.mul_add, Matrix.add_mul, smul_sub]; abel,
      show A_t - δ • B_t = (E'_t * (U_t - δ • V_t) * E'_t) * MC - MC * (E'_t * (U_t - δ • V_t) * E'_t) by
        dsimp [A_t, B_t]; simp [Matrix.mul_sub, Matrix.sub_mul, smul_sub]; abel,
      hCp, hCm, hUp, hUm, offEig_comb, offEig_comb]
  have hcontra_partition (t : Fin 4 → ℝ) (F : Simple2R1CFrame (leafMatrix S t))
      (ht1 : t 1 ≠ 0) (hα_t : evPoly4C t α ≠ 0) (δ : ℂ) (hδ0 : δ ≠ 0)
      (S₁ S₂ : Finset (Fin 4)) (hc1 : S₁.card = 2) (hc2 : S₂.card = 2) (hdisj : Disjoint S₁ S₂)
      (hcross_zero : ∀ i j : Fin 4, ((i ∈ S₁ ∧ j ∈ S₂) ∨ (i ∈ S₂ ∧ j ∈ S₁)) →
        ((-evPoly4C t β + δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)) i j = 0 ∧
        ((-evPoly4C t β - δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)) i j = 0) :
      False := by
    apply not_blockDiag_of_irreducible_detPoly S ctx.hirrC F.R F.hR S₁ S₂ hc1 hc2 hdisj
    intro k i j hij
    have hne_ij : i ≠ j := by
      rintro rfl; rcases hij with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact Finset.disjoint_left.mp hdisj h1 h2
      · exact Finset.disjoint_left.mp hdisj h2 h1
    obtain ⟨hp, hm⟩ := hcross_zero i j hij
    simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, offEig, offdiag,
      hne_ij, ↓reduceIte] at hp hm
    have hS2_ij : eigenCoord F.R (S 2) i j = 0 :=
      (mul_eq_zero.mp (show (2 * δ) * eigenCoord F.R (S 2) i j = 0 by
        linear_combination hp - hm)).resolve_left (mul_ne_zero (by norm_num) hδ0)
    have hS3_ij : eigenCoord F.R (S 3) i j = 0 :=
      (mul_eq_zero.mp (show (2 * evPoly4C t α) * eigenCoord F.R (S 3) i j = 0 by
        rw [hS2_ij, mul_zero, zero_add] at hp; exact hp)).resolve_left (mul_ne_zero (by norm_num) hα_t)
    have h1_ij : eigenCoord F.R (1 : MatK ℝ) i j = 0 := by
      simp [eigenCoord, Matrix.map_one, Matrix.nonsing_inv_mul F.R F.hR, Matrix.one_apply_ne hne_ij]
    have hM_ij : eigenCoord F.R (leafMatrix S t) i j = 0 := by
      rw [F.hM, Matrix.diagonal_apply_ne _ hne_ij]
    obtain ⟨c0, X, hX, he⟩ := Submodule.mem_span_insert.mp (ctx.span_of_t1 t ht1 k)
    obtain ⟨c1, c2, c3, h3⟩ := Submodule.mem_span_triple.mp hX
    have hSk : S k = c0 • (1 : MatK ℝ) + c1 • leafMatrix S t + c2 • S 2 + c3 • S 3 := by
      rw [he, ← h3]; abel
    have hlin : eigenCoord F.R (S k) = (c0 : ℂ) • eigenCoord F.R 1 +
        (c1 : ℂ) • eigenCoord F.R (leafMatrix S t) + (c2 : ℂ) • eigenCoord F.R (S 2) +
        (c3 : ℂ) • eigenCoord F.R (S 3) := by
      rw [hSk]; simp [eigenCoord, Matrix.map_add, Matrix.map_smul, Matrix.mul_add, Matrix.add_mul]
    rw [hlin]; simp [h1_ij, hM_ij, hS2_ij, hS3_ij]
  have hnot_QB : ∃ pq, ¬ (Mpoly S).charpoly ∣ QB pq := by
    by_contra! halld
    obtain ⟨t, htW, hgt⟩ := exists_pt_in_open_ne_zero ctx.W ctx.hW_open ctx.hW_ne
      (ctx.g_ad * α * Δ * MvPolynomial.X 1)
      (mul_ne_zero (mul_ne_zero (mul_ne_zero ctx.hg_ad hα) hΔ) (MvPolynomial.X_ne_zero 1))
    simp only [map_mul, mul_ne_zero_iff] at hgt
    obtain ⟨⟨⟨hgad_t, hα_t⟩, hΔ_t⟩, ht1'⟩ := hgt
    have ht1 : t 1 ≠ 0 := Complex.ofReal_ne_zero.mp (by simpa [evPoly4C] using ht1')
    obtain ⟨F⟩ := ctx.hframe t htW
    obtain ⟨δ, hδ2⟩ := IsAlgClosed.exists_pow_nat_eq (evPoly4C t Δ) (by norm_num : 0 < 2)
    have hδ0 : δ ≠ 0 := fun h0 => hΔ_t (by rw [← hδ2, h0]; norm_num)
    let pp := (-evPoly4C t β + δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)
    let pm := (-evPoly4C t β - δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)
    have hpp_ne : pp ≠ 0 := fun h0 => mul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) hα_t (ctx.had_inj t F hgad_t ht1 _ _ h0).2
    have hpm_ne : pm ≠ 0 := fun h0 => mul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) hα_t (ctx.had_inj t F hgad_t ht1 _ _ h0).2
    let S₁ := Finset.univ.filter fun c => InBlock c pp
    let S₂ := Finset.univ.filter fun c => InBlock c pm
    obtain ⟨hc1, hc2, hdisj⟩ := partition_of_cov_fin4 S₁ S₂
      (by by_contra hlt; push Not at hlt; exact hpp_ne (of_three_blocks_eq_zero pp
        (fun i => by simp [pp, offEig, offdiag]) S₁ hlt fun c hc => (Finset.mem_filter.mp hc).2))
      (by by_contra hlt; push Not at hlt; exact hpm_ne (of_three_blocks_eq_zero pm
        (fun i => by simp [pm, offEig, offdiag]) S₂ hlt fun c hc => (Finset.mem_filter.mp hc).2))
      (by ext c; simp only [S₁, S₂, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
          exact (hQB_iff t F c δ hδ2 hδ0).mp fun pq => dvd_charpoly_eval_zero S (QB pq) (halld pq) t F c)
    exact hcontra_partition t F ht1 hα_t δ hδ0 S₁ S₂ hc1 hc2 hdisj fun i j hij => by
      rcases hij with ⟨hi, hj⟩ | ⟨hi, hj⟩
      · exact ⟨((Finset.mem_filter.mp hi).2 j).1, ((Finset.mem_filter.mp hj).2 i).2⟩
      · exact ⟨((Finset.mem_filter.mp hj).2 i).2, ((Finset.mem_filter.mp hi).2 j).1⟩
  have hnot_QC : ∃ pq, ¬ (Mpoly S).charpoly ∣ QC pq := by
    by_contra! halld
    obtain ⟨t, htW, hgt⟩ := exists_pt_in_open_ne_zero ctx.W ctx.hW_open ctx.hW_ne
      (ctx.g_ad * α * Δ * MvPolynomial.X 1)
      (mul_ne_zero (mul_ne_zero (mul_ne_zero ctx.hg_ad hα) hΔ) (MvPolynomial.X_ne_zero 1))
    simp only [map_mul, mul_ne_zero_iff] at hgt
    obtain ⟨⟨⟨hgad_t, hα_t⟩, hΔ_t⟩, ht1'⟩ := hgt
    have ht1 : t 1 ≠ 0 := Complex.ofReal_ne_zero.mp (by simpa [evPoly4C] using ht1')
    obtain ⟨F⟩ := ctx.hframe t htW
    obtain ⟨δ, hδ2⟩ := IsAlgClosed.exists_pow_nat_eq (evPoly4C t Δ) (by norm_num : 0 < 2)
    have hδ0 : δ ≠ 0 := fun h0 => hΔ_t (by rw [← hδ2, h0]; norm_num)
    let pp := (-evPoly4C t β + δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)
    let pm := (-evPoly4C t β - δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)
    have hpp_ne : pp ≠ 0 := fun h0 => mul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) hα_t (ctx.had_inj t F hgad_t ht1 _ _ h0).2
    have hpm_ne : pm ≠ 0 := fun h0 => mul_ne_zero (by norm_num : (2 : ℂ) ≠ 0) hα_t (ctx.had_inj t F hgad_t ht1 _ _ h0).2
    let S₁ := Finset.univ.filter fun c => InCross c pp
    let S₂ := Finset.univ.filter fun c => InCross c pm
    obtain ⟨hc1, hc2, hdisj⟩ := partition_of_cov_fin4 S₁ S₂
      (by by_contra hlt; push Not at hlt; exact hpp_ne (of_three_crosses_eq_zero pp
        (fun i => by simp [pp, offEig, offdiag]) S₁ hlt fun c hc => (Finset.mem_filter.mp hc).2))
      (by by_contra hlt; push Not at hlt; exact hpm_ne (of_three_crosses_eq_zero pm
        (fun i => by simp [pm, offEig, offdiag]) S₂ hlt fun c hc => (Finset.mem_filter.mp hc).2))
      (by ext c; simp only [S₁, S₂, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
          exact (hQC_iff t F c δ hδ2 hδ0).mp fun pq => dvd_charpoly_eval_zero S (QC pq) (halld pq) t F c)
    obtain ⟨a1, b1, hab1, hS1⟩ := Finset.card_eq_two.mp hc1
    obtain ⟨a2, b2, hab2, hS2⟩ := Finset.card_eq_two.mp hc2
    exact hcontra_partition t F ht1 hα_t δ hδ0 S₁ S₂ hc1 hc2 hdisj fun i j hij => by
      have hne_c (x : Fin 4) (hx1 : x ∈ S₁) (y : Fin 4) (hy2 : y ∈ S₂) : x ≠ y :=
        fun h => Finset.disjoint_left.mp hdisj hx1 (h ▸ hy2)
      have hoth1 (x : Fin 4) (hx : x ∈ S₁) : ∃ z ∈ S₁, z ≠ x := by
        rw [hS1] at hx; rcases Finset.mem_insert.mp hx with rfl | hx
        · exact ⟨b1, hS1 ▸ by simp, hab1.symm⟩
        · rw [Finset.mem_singleton.mp hx]; exact ⟨a1, hS1 ▸ by simp, hab1⟩
      have hoth2 (x : Fin 4) (hx : x ∈ S₂) : ∃ z ∈ S₂, z ≠ x := by
        rw [hS2] at hx; rcases Finset.mem_insert.mp hx with rfl | hx
        · exact ⟨b2, hS2 ▸ by simp, hab2.symm⟩
        · rw [Finset.mem_singleton.mp hx]; exact ⟨a2, hS2 ▸ by simp, hab2⟩
      rcases hij with ⟨hi, hj⟩ | ⟨hi, hj⟩
      · obtain ⟨z1, hz1, hzi⟩ := hoth1 i hi; obtain ⟨z2, hz2, hzj⟩ := hoth2 j hj
        exact ⟨(Finset.mem_filter.mp hz1).2 i j hzi.symm (hne_c z1 hz1 j hj).symm,
          (Finset.mem_filter.mp hz2).2 i j (hne_c i hi z2 hz2) hzj.symm⟩
      · obtain ⟨z1, hz1, hzj⟩ := hoth1 j hj; obtain ⟨z2, hz2, hzi⟩ := hoth2 i hi
        exact ⟨(Finset.mem_filter.mp hz1).2 i j (hne_c z1 hz1 i hi).symm hzj.symm,
          (Finset.mem_filter.mp hz2).2 i j hzi.symm (hne_c j hj z2 hz2)⟩
  obtain ⟨gB, hgB, hBspec⟩ := ctx.bez_family QB hnot_QB
  obtain ⟨gC, hgC, hCspec⟩ := ctx.bez_family QC hnot_QC
  obtain ⟨t, htW, hgt⟩ := exists_pt_in_open_ne_zero ctx.W ctx.hW_open ctx.hW_ne
    (ctx.g_cyc * α * Δ * gB * gC * MvPolynomial.X 1)
    (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero ctx.hg_cyc hα) hΔ) hgB) hgC)
      (MvPolynomial.X_ne_zero 1))
  simp only [map_mul, mul_ne_zero_iff] at hgt
  obtain ⟨⟨⟨⟨⟨hgc_t, hα_t⟩, hΔ_t⟩, hgB_t⟩, hgC_t⟩, ht1'⟩ := hgt
  have ht1 : t 1 ≠ 0 := Complex.ofReal_ne_zero.mp (by simpa [evPoly4C] using ht1')
  obtain ⟨F⟩ := ctx.hframe t htW
  obtain ⟨δ, hδ2⟩ := IsAlgClosed.exists_pow_nat_eq (evPoly4C t Δ) (by norm_num : 0 < 2)
  have hδ0 : δ ≠ 0 := fun h0 => hΔ_t (by rw [← hδ2, h0]; norm_num)
  have hnoB_pm (c : Fin 4) :
      ¬ InBlock c ((-evPoly4C t β + δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)) ∧
      ¬ InBlock c ((-evPoly4C t β - δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)) := by
    have h := mt (hQB_iff t F c δ hδ2 hδ0).mpr; push Not at h
    exact h (by obtain ⟨pq, hpq⟩ := hBspec t F hgB_t c; exact ⟨pq, hpq⟩)
  have hnoC_pm (c : Fin 4) :
      ¬ InCross c ((-evPoly4C t β + δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)) ∧
      ¬ InCross c ((-evPoly4C t β - δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)) := by
    have h := mt (hQC_iff t F c δ hδ2 hδ0).mpr; push Not at h
    exact h (by obtain ⟨pq, hpq⟩ := hCspec t F hgC_t c; exact ⟨pq, hpq⟩)
  refine TheoremKRegime.eigenPfaffian2R1C (leafMatrix S t) (S 2) (S 3) F
    (ctx.spanU_of_t1 t ht1) (ctx.net_at t hgc_t F) fun a b c m₀ hprop => ?_
  obtain ⟨s, hsα, hsβ, hsγ, hsm0⟩ := rel_abc_of_hankel S ctx.c_vec h₀ t F a b c m₀ hprop
  change evPoly4C t α = s * a at hsα
  change evPoly4C t β = s * b at hsβ
  change evPoly4C t γ = s * c at hsγ
  have hs_ne : s ≠ 0 := fun hs0 => hα_t (by rw [hsα, hs0, zero_mul])
  have hm0_ne : m₀ ≠ 0 := fun hm => hs_ne (hsm0 hm)
  have ha_ne : a ≠ 0 := fun ha0 => hα_t (by rw [hsα, ha0]; simp)
  have hdisc_ne : b ^ 2 - 4 * a * c ≠ 0 := fun hd0 => hΔ_t <| by
    have h1 : evPoly4C t Δ = s ^ 2 * ((b ^ 2 - 4 * a * c : ℝ) : ℂ) := by
      simp only [Δ, map_sub, map_pow, map_mul, map_ofNat, hsα, hsβ, hsγ]; push_cast; ring
    rw [h1, hd0]; simp
  have hroot_noBC (x y : ℂ) (hxy : x ≠ 0 ∨ y ≠ 0)
      (hr : (a : ℂ) * x ^ 2 + (b : ℂ) * x * y + (c : ℂ) * y ^ 2 = 0) (idx : Fin 4) :
      ¬ InBlock idx (x • offEig F.R (S 2) + y • offEig F.R (S 3)) ∧
      ¬ InCross idx (x • offEig F.R (S 2) + y • offEig F.R (S 3)) := by
    have hy0 : y ≠ 0 := fun hy => by
      simp [hy] at hr
      exact (hxy.resolve_right (not_not.mpr hy)) (hr.resolve_left ha_ne)
    have hr_ev : evPoly4C t α * x ^ 2 + evPoly4C t β * x * y + evPoly4C t γ * y ^ 2 = 0 := by
      rw [hsα, hsβ, hsγ]; linear_combination s * hr
    have hΔe : evPoly4C t β ^ 2 - 4 * evPoly4C t α * evPoly4C t γ = δ ^ 2 := by
      rw [hδ2]; simp only [Δ, map_sub, map_pow, map_mul, map_ofNat]
    let μ : ℂ := y / (2 * evPoly4C t α)
    have hμ : μ ≠ 0 := div_ne_zero hy0 (mul_ne_zero (by norm_num) hα_t)
    have hμy : y = μ * (2 * evPoly4C t α) := by
      dsimp [μ]; rw [div_mul_cancel₀ _ (mul_ne_zero (by norm_num) hα_t)]
    rcases mul_eq_zero.mp (show (2 * evPoly4C t α * x + (evPoly4C t β - δ) * y) *
        (2 * evPoly4C t α * x + (evPoly4C t β + δ) * y) = 0 by
      linear_combination 4 * evPoly4C t α * hr_ev + y ^ 2 * hΔe) with hp | hm
    · have hμx : x = μ * (-evPoly4C t β + δ) := by
        dsimp [μ]; rw [div_mul_eq_mul_div, eq_div_iff (mul_ne_zero (by norm_num) hα_t)]; linear_combination hp
      rw [show x • offEig F.R (S 2) + y • offEig F.R (S 3) =
          μ • ((-evPoly4C t β + δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)) by
        rw [hμx, hμy]; ext i j; simp; ring]
      exact ⟨fun hB => (hnoB_pm idx).1 (inBlock_smul_cancel hμ hB),
        fun hC => (hnoC_pm idx).1 (inCross_smul_cancel hμ hC)⟩
    · have hμx : x = μ * (-evPoly4C t β - δ) := by
        dsimp [μ]; rw [div_mul_eq_mul_div, eq_div_iff (mul_ne_zero (by norm_num) hα_t)]; linear_combination hm
      rw [show x • offEig F.R (S 2) + y • offEig F.R (S 3) =
          μ • ((-evPoly4C t β - δ) • offEig F.R (S 2) + (2 * evPoly4C t α) • offEig F.R (S 3)) by
        rw [hμx, hμy]; ext i j; simp; ring]
      exact ⟨fun hB => (hnoB_pm idx).2 (inBlock_smul_cancel hμ hB),
        fun hC => (hnoC_pm idx).2 (inCross_smul_cancel hμ hC)⟩
  refine ⟨fun h => by rcases h with h | h; exact (hm0_ne h).elim; exact (ha_ne h.1).elim,
    fun _ _ x y hxy hr idx _ => by
      rw [offEig_linearComb_real]
      exact hroot_noBC x y (hxy.imp Complex.ofReal_ne_zero.mpr Complex.ofReal_ne_zero.mpr)
        (by exact_mod_cast hr) idx,
    fun _ _ x y hxy hr => ⟨⟨(hroot_noBC x y hxy hr 2).1, (hroot_noBC x y hxy hr 3).1⟩,
      fun idx => (hroot_noBC x y hxy hr idx).2⟩,
    fun _ _ hd0 => (hdisc_ne hd0).elim⟩

private theorem theoremKRegime_of_normalized_irred (U S : Tensor3 ℝ 4 4 4) (h0 : S 0 = 1)
    (hspan : Submodule.span ℝ (Set.range S) = Submodule.span ℝ (Set.range U))
    (hli : LinearIndependent ℝ S) (hirr : Irreducible (detPoly S))
    (hneg : ∃ b : Fin 4 → ℝ, (leafMatrix S b).det < 0)
    (hbox : PersistentPfaffianNet.PfaffianNetRankLeOneOnBox S) :
    TheoremKRegime U := by
  classical
  have hsign : ∃ a b : Fin 4 → ℝ, 0 < MvPolynomial.eval a (detPoly S) ∧
      MvPolynomial.eval b (detPoly S) < 0 := by
    obtain ⟨b, hb⟩ := hneg
    refine ⟨![1, 0, 0, 0], b, ?_, by rwa [eval_detPoly]⟩
    rw [eval_detPoly, show leafMatrix S ![1, 0, 0, 0] = 1 by simp [leafMatrix, Fin.sum_univ_four, h0],
      Matrix.det_one]; norm_num
  have hirrC : Irreducible ((detPoly S).map Complex.ofRealHom) :=
    irreducible_map_ofReal_of_signChanging (detPoly S) hirr hsign
  obtain ⟨g_sep, hg_sep, hsep⟩ := exists_separable_poly S h0 hirrC
  let W : Set (Fin 4 → ℝ) := {t | (leafMatrix S t).det < 0 ∧ evPoly4C t g_sep ≠ 0}
  have hW_open : IsOpen W :=
    (isOpen_lt (OvaloidCorollaryD.continuous_leafMatrix_det S) continuous_const).inter
      (isOpen_ne_fun (continuous_evPoly4C g_sep) continuous_const)
  have hW_ne : W.Nonempty := by
    obtain ⟨b, hb⟩ := hneg
    obtain ⟨t, ht, hgt⟩ := exists_pt_in_open_ne_zero {t | (leafMatrix S t).det < 0}
      (isOpen_lt (OvaloidCorollaryD.continuous_leafMatrix_det S) continuous_const) ⟨b, hb⟩ g_sep hg_sep
    exact ⟨t, ht, hgt⟩
  by_cases h4R : ∃ t ∈ W, ∃ (P : MatK ℝ) (d : Fin 4 → ℝ),
      P.det ≠ 0 ∧ P⁻¹ * leafMatrix S t * P = diagonal d ∧ d 0 ≠ d 1
  · obtain ⟨t, _, P, d, hP, hdiag, hd01⟩ := h4R
    have h1V : (1 : MatK ℝ) ∈ Submodule.span ℝ (Set.range S) := h0 ▸ Submodule.subset_span ⟨0, rfl⟩
    have hMV : leafMatrix S t ∈ Submodule.span ℝ (Set.range S) :=
      Submodule.sum_mem _ fun k _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩)
    have hli1M : LinearIndependent ℝ (![(1 : MatK ℝ), leafMatrix S t] : Fin 2 → MatK ℝ) := by
      rw [linearIndependent_fin2]; refine ⟨by
        intro hz; simp only [Matrix.cons_val_one, Matrix.cons_val_zero] at hz
        rw [hz, Matrix.mul_zero, Matrix.zero_mul] at hdiag
        have h0' := congrFun (congrFun hdiag 0) 0; have h1' := congrFun (congrFun hdiag 1) 1
        simp at h0' h1'; exact hd01 (h0'.symm.trans h1'), fun c hc => ?_⟩
      simp only [Matrix.cons_val_one, Matrix.cons_val_zero] at hc
      have hdiag' : c • diagonal d = (1 : MatK ℝ) := by
        calc c • diagonal d = c • (P⁻¹ * leafMatrix S t * P) := by rw [← hdiag]
          _ = P⁻¹ * (c • leafMatrix S t) * P := by simp
          _ = P⁻¹ * P := by rw [hc, Matrix.mul_one]
          _ = 1 := Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP)
      have h0' := congrFun (congrFun hdiag' 0) 0; have h1' := congrFun (congrFun hdiag' 1) 1
      simp only [Matrix.smul_apply, smul_eq_mul, Matrix.diagonal_apply_eq, Matrix.one_apply_eq] at h0' h1'
      have hc0 : c ≠ 0 := fun hz => by rw [hz, zero_mul] at h0'; exact zero_ne_one h0'
      exact hd01 (mul_left_cancel₀ hc0 (h0'.trans h1'.symm))
    exact TheoremKRegime.splitPencil 1 (leafMatrix S t) P d (hspan ▸ h1V) (hspan ▸ hMV) hli1M
      (by simp) hP (by simpa using hdiag)
  · have hframe : ∀ t ∈ W, Nonempty (Simple2R1CFrame (leafMatrix S t)) := fun t ht =>
      (real_charpoly_4R_or_2R1C (leafMatrix S t) ht.1 (hsep t ht.2)).resolve_left fun h => h4R ⟨t, ht, h⟩
    by_cases had : ∀ X ∈ Submodule.span ℝ (Set.range S),
        Module.finrank ℝ (LinearMap.range (adjointOn (Submodule.span ℝ (Set.range S)) X)) ≤ 1
    · obtain ⟨N, hns, hcomm⟩ := centralNonscalar_of_adjointRankLeOne S h0 hli had
      refine TheoremKRegime.centralNonscalar N hns fun k => ?_
      have hk : U k ∈ Submodule.span ℝ (Set.range S) := hspan ▸ Submodule.subset_span ⟨k, rfl⟩
      rw [Submodule.mem_span_range_iff_exists_fun] at hk
      obtain ⟨f, hf⟩ := hk
      rw [← hf, Matrix.mul_sum, Matrix.sum_mul]
      exact Finset.sum_congr rfl fun j _ => by simp [hcomm j]
    · obtain ⟨g_ad, hg_ad, had_inj⟩ := exists_adjoint_minor_poly S h0 had
      obtain ⟨t_star, ht_star⟩ := hW_ne
      obtain ⟨F_star⟩ := hframe t_star ht_star
      obtain ⟨c_vec, hc_cyc⟩ := simple2R1CFrame_cyclic_vec F_star
      let g_cyc : Poly4C := (krylovMatrix (Mpoly S) (MvPolynomial.C ∘ Complex.ofReal ∘ c_vec)).det
      have hcyc_eval (t : Fin 4 → ℝ) :
          evPoly4C t g_cyc = ((Div443.realKrylov (leafMatrix S t) c_vec).det : ℂ) := by
        rw [show g_cyc = (krylovMatrix (Mpoly S) (MvPolynomial.C ∘ Complex.ofReal ∘ c_vec)).det from rfl,
          RingHom.map_det]
        have hkm : (krylovMatrix (Mpoly S) (MvPolynomial.C ∘ Complex.ofReal ∘ c_vec)).map (evPoly4C t) =
            (Div443.realKrylov (leafMatrix S t) c_vec).map Complex.ofRealHom := by
          ext i j
          change evPoly4C t (((Mpoly S) ^ j.val *ᵥ (MvPolynomial.C ∘ Complex.ofReal ∘ c_vec)) i) =
            ((leafMatrix S t ^ j.val *ᵥ c_vec) i : ℂ)
          have h1 : ((Mpoly S) ^ j.val).map (evPoly4C t) =
              ((leafMatrix S t) ^ j.val).map Complex.ofRealHom := by
            rw [Matrix.map_pow, Mpoly_map_ev, Matrix.map_pow]
          have h2 := RingHom.map_mulVec (evPoly4C t) ((Mpoly S) ^ j.val)
            (MvPolynomial.C ∘ Complex.ofReal ∘ c_vec) i
          rw [h1] at h2; simpa [evPoly4C, Matrix.mulVec, dotProduct] using h2
        rw [RingHom.mapMatrix_apply, hkm, ← RingHom.mapMatrix_apply, ← RingHom.map_det]; rfl
      have hg_cyc : g_cyc ≠ 0 := fun hz => hc_cyc <| Complex.ofReal_injective <| by
        have := congrArg (evPoly4C t_star) hz; rwa [hcyc_eval t_star, map_zero] at this
      let ctx : BridgeCtx U S :=
        { h0, hspan, hirrC, hbox, W, hW_open, hW_ne := ⟨t_star, ht_star⟩, hframe, g_ad, hg_ad, had_inj,
          c_vec, g_cyc, hg_cyc, hcyc_eval }
      by_cases hall_zero : ∀ h : Fin 4 → ℝ,
          αP S ctx.c_vec h = 0 ∧ βP S ctx.c_vec h = 0 ∧ γP S ctx.c_vec h = 0
      · exact theoremK_case_zeroNet ctx hall_zero
      · obtain ⟨h₀, hh₀⟩ := not_forall.mp hall_zero
        by_cases hΔ : βP S ctx.c_vec h₀ ^ 2 - 4 * αP S ctx.c_vec h₀ * γP S ctx.c_vec h₀ = 0
        · exact theoremK_case_parabolic ctx h₀ hh₀ hΔ
        · by_cases hα : αP S ctx.c_vec h₀ = 0
          · exact theoremK_case_rankTwo_alphaZero ctx h₀ hα hΔ
          · exact theoremK_case_rankTwo_alphaNeZero ctx h₀ hα hΔ

/-! ### Section 8: Public Bridges and Unconditional Corollary D Closure -/

/-- **Audited Theorem K Bridge (`PersistentPfaffianNet` box formulation)**:
Every concise (`LinearIndependent ℝ U`), sign-changing, determinant-irreducible
real 4-space containing `1` with open-box Pfaffian-net persistence realizes
`PersistentPfaffianNet.TheoremKRegime U`. -/
public theorem boxNet_to_theoremKRegime_of_irred
    (U : Tensor3 ℝ 4 4 4)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U))
    (hli : LinearIndependent ℝ U)
    (hirr : Irreducible (detPoly U))
    (hneg : ∃ b : Fin 4 → ℝ, (leafMatrix U b).det < 0)
    (hbox : PersistentPfaffianNet.PfaffianNetRankLeOneOnBox U) :
    PersistentPfaffianNet.TheoremKRegime U := by
  rw [Submodule.mem_span_range_iff_exists_fun] at h1
  obtain ⟨v0, hv0⟩ := h1
  have hv0_ne : v0 ≠ 0 := fun h0 => by
    rw [h0] at hv0; simp at hv0
  obtain ⟨b, hb0⟩ := basis_first v0 hv0_ne
  let R : MatK ℝ := fun k j => b k j
  have hR_det : R.det ≠ 0 := by
    intro h0
    obtain ⟨c, hc0, hRc⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr (show R.transpose.det = 0 by simpa using h0)
    exact hc0 (funext (Fintype.linearIndependent_iff.mp b.linearIndependent c (by
      ext j
      have hj := congrFun hRc j
      simp only [Matrix.mulVec, dotProduct, R] at hj
      change ∑ x, b x j * c x = 0 at hj
      simpa [mul_comm] using hj)))
  let S : Tensor3 ℝ 4 4 4 := fun k => ∑ j, R k j • U j
  have hS0 : S 0 = 1 := by simpa [S, R, hb0] using hv0
  have hS_li : LinearIndependent ℝ S := by
    rw [Fintype.linearIndependent_iff]; intro f hf
    have hf' : ∑ j : Fin 4, (f ᵥ* R) j • U j = 0 := by
      simp only [S, Finset.smul_sum, smul_smul] at hf; rw [Finset.sum_comm] at hf
      convert hf using 1; refine Finset.sum_congr rfl fun j _ => ?_; rw [← Finset.sum_smul]; congr 1
    have hvec : f ᵥ* R = 0 := funext (Fintype.linearIndependent_iff.mp hli (f ᵥ* R) hf')
    have hmul : R.transpose *ᵥ f = R.transpose *ᵥ 0 := by
      rw [Matrix.mulVec_zero, Matrix.mulVec_transpose]; exact hvec
    exact congrFun (Matrix.mulVec_injective_of_det_ne_zero (by simpa using hR_det : R.transpose.det ≠ 0) hmul)
  have hS_irr : Irreducible (detPoly S) :=
    irreducible_detPoly_of_slice_equiv U S R hR_det (fun _ => rfl) hirr
  have hS_neg : ∃ b' : Fin 4 → ℝ, (leafMatrix S b').det < 0 := by
    obtain ⟨b0, hb0_neg⟩ := hneg; refine ⟨b0 ᵥ* R⁻¹, ?_⟩
    have hleaf : leafMatrix S (b0 ᵥ* R⁻¹) = leafMatrix U b0 := by
      simp only [leafMatrix, S, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun j _ => ?_; rw [← Finset.sum_smul]; congr 1
      have h1 : (b0 ᵥ* R⁻¹) ᵥ* R = b0 := by
        rw [Matrix.vecMul_vecMul, Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR_det), Matrix.vecMul_one]
      exact congrFun h1 j
    rwa [hleaf]
  have hS_box : PersistentPfaffianNet.PfaffianNetRankLeOneOnBox S :=
    pfaffianNetRankLeOneOnBox_of_slice_equiv U S R hR_det (fun _ => rfl) hbox
  have hspan : Submodule.span ℝ (Set.range S) = Submodule.span ℝ (Set.range U) := by
    apply le_antisymm
    · refine Submodule.span_le.mpr ?_; rintro _ ⟨k, rfl⟩
      exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)
    · refine Submodule.span_le.mpr ?_; rintro _ ⟨j, rfl⟩
      rw [← slice_equiv_inv_sum U S R hR_det (fun _ => rfl) j]
      exact Submodule.sum_mem _ fun k _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩)
  exact theoremKRegime_of_normalized_irred U S hS0 hspan hS_li hS_irr hS_neg hS_box

/-- **Audited `MasterTheoremKBridge` (`OvaloidCorollaryD` box formulation)**:
Every concise (`LinearIndependent ℝ U`), sign-changing, determinant-irreducible
real 4-space containing `1` with `OvaloidCorollaryD.PfaffianNetRankLeOneOnBox U`
realizes `PersistentPfaffianNet.TheoremKRegime U`. -/
public theorem masterTheoremKBridge_holds_of_irred
    (U : Tensor3 ℝ 4 4 4)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U))
    (hli : LinearIndependent ℝ U)
    (hirr : Irreducible (detPoly U))
    (hneg : ∃ b : Fin 4 → ℝ, (leafMatrix U b).det < 0)
    (hbox : OvaloidCorollaryD.PfaffianNetRankLeOneOnBox U) :
    PersistentPfaffianNet.TheoremKRegime U :=
  boxNet_to_theoremKRegime_of_irred U h1 hli hirr hneg
    ((pfaffianNetRankLeOneOnBox_iff U).mp hbox)

/-- **Unconditional Rank-≤-8 Bridge (`PersistentPfaffianNet` box formulation)**:
Linearly dependent slice spaces close directly via `maxrank_real_443_eq_seven`;
concise spaces close via `boxNet_to_theoremKRegime_of_irred`. -/
public theorem persistentBoxNet_to_hasRankLe_eight
    (U : Tensor3 ℝ 4 4 4)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U))
    (hirr : Irreducible (detPoly U))
    (hneg : ∃ b : Fin 4 → ℝ, (leafMatrix U b).det < 0)
    (hbox : PersistentPfaffianNet.PfaffianNetRankLeOneOnBox U) :
    HasRankLe U 8 := by
  by_cases hli : LinearIndependent ℝ U
  · exact theoremK_persistent_pfaffian_net_hasRankLe_eight U
      (boxNet_to_theoremKRegime_of_irred U h1 hli hirr hneg hbox)
  · obtain ⟨c, hc, hne⟩ := Fintype.not_linearIndependent_iff.mp hli
    have hc0 : c ≠ 0 := fun hz => by obtain ⟨i, hi⟩ := hne; exact hi (congrFun hz i)
    exact rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1
      U c hc0 (by rw [hc]; simp)

/-- **Unconditional Rank-≤-8 Bridge (`OvaloidCorollaryD` box formulation)**:
Exact rank-≤-8 closure for `OvaloidCorollaryD.PfaffianNetRankLeOneOnBox U` under
the audited R57 §2 / Audit #81 scope (`1 ∈ span`, `Irreducible (detPoly U)`,
and sign-changing determinant). -/
public theorem boxNet_to_hasRankLe_eight
    (U : Tensor3 ℝ 4 4 4)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U))
    (hirr : Irreducible (detPoly U))
    (hneg : ∃ b : Fin 4 → ℝ, (leafMatrix U b).det < 0)
    (hbox : OvaloidCorollaryD.PfaffianNetRankLeOneOnBox U) :
    HasRankLe U 8 :=
  persistentBoxNet_to_hasRankLe_eight U h1 hirr hneg
    ((pfaffianNetRankLeOneOnBox_iff U).mp hbox)

/-- **Unconditional Audited R57 Corollary D**:
Every determinant-irreducible ovaloid tensor with finitely many exterior zero rays
satisfies `HasRankLe T 8` with no external Theorem K premise. -/
public theorem ovaloid_irred_finite_exterior_zeros_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4)
    (hirr : Irreducible (detPoly T))
    (hno : ¬ OvaloidPointedCone.Has4RLine (fun x => -(leafMatrix T x).det))
    (hplane : OvaloidPointedCone.NoNonnegativePositiveLine (fun x => -(leafMatrix T x).det))
    (hgeneric : OvaloidPointedCone.HasGenericTransversalLine (fun x => -(leafMatrix T x).det))
    {b : OvaloidPointedCone.Space} (hb : (leafMatrix T b).det < 0)
    {S : Finset OvaloidPointedCone.Space}
    (hS : OvaloidPointedCone.CoversExteriorZeroRays (fun x => -(leafMatrix T x).det) b S) :
    HasRankLe T 8 := by
  obtain ⟨φ, hφ_ne, hφ_pos⟩ :=
    OvaloidCorollaryD.exists_strict_pos_division_hyperplane_of_finite_exterior_zeros
      T hno hplane hgeneric hb hS
  have hex_pos : ∃ a : Fin 4 → ℝ, 0 < (leafMatrix T a).det := by
    have hker : ∃ a : Fin 4 → ℝ, a ≠ 0 ∧ φ a = 0 := by
      by_contra! hall
      have hinj : Function.Injective φ := LinearMap.ker_eq_bot.mp ((Submodule.eq_bot_iff _).mpr fun a ha => by
        by_contra hne; exact hall a hne ha)
      have hle := LinearMap.finrank_le_finrank_of_injective hinj
      simp at hle
    obtain ⟨a, ha0, hφa⟩ := hker
    exact ⟨a, hφ_pos a hφa ha0⟩
  rcases OvaloidCorollaryD.ovaloid_finite_exterior_zeros_hasRankLe_eight_or_persistent_pfaffian_net
      T hno hplane hgeneric hb hS with h8 | ⟨L, hL, h1, hbox⟩
  · exact h8
  · let U : Tensor3 ℝ 4 4 4 := fun k => L * T k
    have hdetU : detPoly U = MvPolynomial.C L.det * detPoly T := by
      apply MvPolynomial.funext; intro x
      rw [eval_detPoly, map_mul, MvPolynomial.eval_C, eval_detPoly]
      have hl : leafMatrix U x = L * leafMatrix T x := by simp [U, leafMatrix, Matrix.mul_sum]
      rw [hl, Matrix.det_mul]
    have hirrU : Irreducible (detPoly U) := by
      rw [hdetU]
      exact (associated_unit_mul_left (detPoly T) (MvPolynomial.C L.det)
        ((isUnit_iff_ne_zero.mpr hL).map MvPolynomial.C)).symm.irreducible hirr
    have hnegU : ∃ b' : Fin 4 → ℝ, (leafMatrix U b').det < 0 := by
      have hl (x : Fin 4 → ℝ) : (leafMatrix U x).det = L.det * (leafMatrix T x).det := by
        have : leafMatrix U x = L * leafMatrix T x := by simp [U, leafMatrix, Matrix.mul_sum]
        rw [this, Matrix.det_mul]
      rcases lt_or_gt_of_ne hL with hLn | hLp
      · obtain ⟨a, ha⟩ := hex_pos; exact ⟨a, by rw [hl a]; exact mul_neg_of_neg_of_pos hLn ha⟩
      · exact ⟨b, by rw [hl b]; exact mul_neg_of_pos_of_neg hLp hb⟩
    have hU8 : HasRankLe U 8 := boxNet_to_hasRankLe_eight U h1 hirrU hnegU hbox
    convert hasRankLe_mul_left L⁻¹ hU8 using 1
    funext k; simp [U, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul L (isUnit_iff_ne_zero.mpr hL)]

public theorem irred_signChanging_left_mul
    (T : Tensor3 ℝ 4 4 4) (hirr : Irreducible (detPoly T))
    (hsg : ∃ a b, 0 < (leafMatrix T a).det ∧ (leafMatrix T b).det < 0)
    (L : Matrix (Fin 4) (Fin 4) ℝ) (hL : L.det ≠ 0) :
    Irreducible (detPoly (fun k => L * T k)) ∧
      ∃ b, (leafMatrix (fun k => L * T k) b).det < 0 := by
  have hl (x : Fin 4 → ℝ) :
      (leafMatrix (fun k => L * T k) x).det = L.det * (leafMatrix T x).det := by
    have : leafMatrix (fun k => L * T k) x = L * leafMatrix T x := by
      simp [leafMatrix, Matrix.mul_sum]
    rw [this, Matrix.det_mul]
  have he : detPoly (fun k => L * T k) = MvPolynomial.C L.det * detPoly T := by
    apply MvPolynomial.funext; intro x
    simp only [eval_detPoly, map_mul, MvPolynomial.eval_C, hl]
  refine ⟨?_, ?_⟩
  · rw [he]
    exact (associated_unit_mul_left (detPoly T) (MvPolynomial.C L.det)
      ((isUnit_iff_ne_zero.mpr hL).map MvPolynomial.C)).symm.irreducible hirr
  · obtain ⟨a, b, ha, hb⟩ := hsg
    rcases lt_or_gt_of_ne hL with hn | hp
    · exact ⟨a, by rw [hl]; exact mul_neg_of_neg_of_pos hn ha⟩
    · exact ⟨b, by rw [hl]; exact mul_neg_of_pos_of_neg hp hb⟩

public theorem strict_pos_division_hyperplane_irred_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (φ : Space →ₗ[ℝ] ℝ) (hφ : φ ≠ 0)
    (hpos : ∀ x : Space, φ x = 0 → x ≠ 0 → 0 < (leafMatrix T x).det)
    {b : Space} (hb : (leafMatrix T b).det < 0)
    (hirr : Irreducible (detPoly T)) :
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
  · have hirrLT : Irreducible (detPoly (fun k => L * T k)) := by
      have he : detPoly (fun k => L * T k) = MvPolynomial.C L.det * detPoly T := by
        apply MvPolynomial.funext; intro x
        rw [eval_detPoly, map_mul, MvPolynomial.eval_C, eval_detPoly]
        have hl : leafMatrix (fun k => L * T k) x = L * leafMatrix T x := by
          simp [leafMatrix, Matrix.mul_sum]
        rw [hl, Matrix.det_mul]
      rw [he]
      exact (associated_unit_mul_left (detPoly T) (MvPolynomial.C L.det)
        ((isUnit_iff_ne_zero.mpr hL_pos.ne').map MvPolynomial.C)).symm.irreducible hirr
    exact hback (boxNet_to_hasRankLe_eight T' (Submodule.subset_span ⟨0, rfl⟩)
      (irreducible_detPoly_of_slice_equiv _ T' R hR_det hrel hirrLT) ⟨b', hb'_det⟩ hbox')

end Maxrank444.Real
