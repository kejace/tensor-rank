module

public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import Mathlib.Topology.Instances.Complex
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.LinearAlgebra.Dimension.Finrank
import WaringEsymm4
import WaringEsymm4.CubicBorderRank
import WaringEsymm4.ArbitraryDegreeGrobner
import WaringEsymm4.HigherDegreeQMacaulay

/-!
# Solution: Exact Waring, Cactus, and Border Waring Ranks of Elementary Symmetric Polynomials

Discharges `Challenge.lean` via the complete formalization in `WaringEsymm4`.
-/

@[expose] public section

namespace WaringEsymm4Challenge

attribute [local instance] MvPolynomial.gradedAlgebra

/-- Exact Waring and cactus rank formula for even-degree elementary symmetric polynomials
`σ_{2k, n}` (`k ≥ 1`, `n ≥ 2k`): `C(n, k) + 2 * ∑_{i=0}^{k-2} C(n - 1, i)`. -/
def evenEsymmRank (n k : ℕ) : ℕ :=
  Nat.choose n k + 2 * ∑ i ∈ Finset.range (k - 1), Nat.choose (n - 1) i

/-- Exact Waring and cactus rank formula for odd-degree elementary symmetric polynomials
`σ_{2k+1, n}` (`k ≥ 1`, `n ≥ 2k + 1`): `∑_{j=0}^{k} C(n, j)`. -/
def oddEsymmRank (n k : ℕ) : ℕ :=
  ∑ j ∈ Finset.range (k + 1), Nat.choose n j

/-- Unified exact Waring and cactus rank formula indexed by degree `D ≥ 2`. -/
def esymmRankExact (n D : ℕ) : ℕ :=
  if D % 2 = 0 then evenEsymmRank n (D / 2) else oddEsymmRank n (D / 2)

/-- `HasWaringDecomp d r F` asserts that `F` is a `K`-linear combination of `r` `d`-th powers
of linear forms over `K`. -/
def HasWaringDecomp {K : Type*} [CommRing K] {n : ℕ} (d r : ℕ)
    (F : MvPolynomial (Fin n) K) : Prop :=
  ∃ (w : Fin r → K) (a : Fin r → Fin n → K),
    F = ∑ j : Fin r, MvPolynomial.C (w j) *
      (∑ i : Fin n, MvPolynomial.C (a j i) * MvPolynomial.X i) ^ d

/-- `ExactWaringRank d r F` asserts that `F` has a length-`r` weighted Waring decomposition
of degree `d`, and none of strictly smaller length. -/
def ExactWaringRank {K : Type*} [CommRing K] {n : ℕ} (d r : ℕ)
    (F : MvPolynomial (Fin n) K) : Prop :=
  HasWaringDecomp d r F ∧ ∀ r' < r, ¬ HasWaringDecomp d r' F

/-- `HasUnweightedWaringDecomp d r F` asserts that `F` is a sum of `r` `d`-th powers of
linear forms over `K`. -/
def HasUnweightedWaringDecomp {K : Type*} [CommRing K] {n : ℕ} (d r : ℕ)
    (F : MvPolynomial (Fin n) K) : Prop :=
  ∃ (a : Fin r → Fin n → K),
    F = ∑ j : Fin r, (∑ i : Fin n, MvPolynomial.C (a j i) * MvPolynomial.X i) ^ d

/-- `ExactUnweightedWaringRank d r F` asserts that `F` has a length-`r` unweighted Waring
decomposition of degree `d`, and none of strictly smaller length. -/
def ExactUnweightedWaringRank {K : Type*} [CommRing K] {n : ℕ} (d r : ℕ)
    (F : MvPolynomial (Fin n) K) : Prop :=
  HasUnweightedWaringDecomp d r F ∧ ∀ r' < r, ¬ HasUnweightedWaringDecomp d r' F

/-- `HasBorderWaringDecompℂ d r F` asserts that `F ∈ ℂ[x₀, …, x_{n-1}]` lies in the sequential
Euclidean closure of length-`r` unweighted complex Waring sums of degree `d`. -/
def HasBorderWaringDecompℂ {n : ℕ} (d r : ℕ) (F : MvPolynomial (Fin n) ℂ) : Prop :=
  ∃ (a : ℕ → Fin r → Fin n → ℂ), ∀ γ : Fin n →₀ ℕ,
    Filter.Tendsto
      (fun m => (∑ j : Fin r, (∑ i : Fin n, MvPolynomial.C (a m j i) * MvPolynomial.X i) ^ d).coeff γ)
      Filter.atTop (nhds (F.coeff γ))

/-- `ExactBorderWaringRankℂ d r F` asserts that `F` has a complex border Waring decomposition
of length `r`, and none of strictly smaller length. -/
def ExactBorderWaringRankℂ {n : ℕ} (d r : ℕ) (F : MvPolynomial (Fin n) ℂ) : Prop :=
  HasBorderWaringDecompℂ d r F ∧ ∀ r' < r, ¬ HasBorderWaringDecompℂ d r' F

/-- Saturation of a polynomial ideal with respect to the irrelevant maximal ideal
`(x₀, …, x_{n-1})`. -/
def IsCoordinateSaturated {K : Type*} [CommRing K] {n : ℕ}
    (I : Ideal (MvPolynomial (Fin n) K)) : Prop :=
  ∀ f, (∀ i : Fin n, ∃ k : ℕ, MvPolynomial.X i ^ k * f ∈ I) → f ∈ I

/-- Macaulay apolar pairing of a polynomial `p` against `F` at target exponent `β`,
evaluating `(∏ i, (β i)!) * coeff β (p(∂) F)`. -/
noncomputable def apolarContract {K : Type*} [CommRing K] {n : ℕ}
    (p F : MvPolynomial (Fin n) K) (β : Fin n →₀ ℕ) : K :=
  ∑ α ∈ p.support,
    (∏ i : Fin n, ((α i + β i).factorial : K)) * F.coeff (α + β) * p.coeff α

/-- Hilbert function `dim_K (S_d / I_d)` of a polynomial ideal `I` in degree `d`. -/
noncomputable def hilbertFun {K : Type*} [Field K] {n : ℕ}
    (I : Ideal (MvPolynomial (Fin n) K)) (d : ℕ) : ℕ :=
  Module.finrank K
    (MvPolynomial.homogeneousSubmodule (Fin n) K d ⧸
      (I.restrictScalars K).comap (MvPolynomial.homogeneousSubmodule (Fin n) K d).subtype)

/-- Existence of a saturated homogeneous apolar ideal `I ⊆ F^⊥` with Hilbert function
bounded by `r` in every degree (the algebraic formulation of cactus rank `≤ r`). -/
def HasApolarSchemeLe {K : Type*} [Field K] {n : ℕ} (D r : ℕ)
    (F : MvPolynomial (Fin n) K) : Prop :=
  F.IsHomogeneous D ∧
    ∃ I : Ideal (MvPolynomial (Fin n) K),
      I ≠ ⊤ ∧
      I.IsHomogeneous (MvPolynomial.homogeneousSubmodule (Fin n) K) ∧
      IsCoordinateSaturated I ∧
      (∀ d ≤ D, ∀ p ∈ I, p.IsHomogeneous d →
        ∀ β : Fin n →₀ ℕ, (∑ i : Fin n, β i) = D - d → apolarContract p F β = 0) ∧
      ∀ d : ℕ, hilbertFun I d ≤ r

/-- Exact Waring rank equals `R` and every saturated apolar scheme has Hilbert bound at least `R`
(so both the Waring rank and the cactus rank equal `R`). -/
def ExactWaringAndCactusRank {K : Type*} [Field K] {n : ℕ} (D R : ℕ)
    (F : MvPolynomial (Fin n) K) : Prop :=
  ExactWaringRank D R F ∧ ∀ r, HasApolarSchemeLe D r F → R ≤ r

attribute [local instance] MvPolynomial.gradedAlgebra
set_option allowUnsafeReducibility true in
attribute [local reducible] WaringEsymm4.BorderApolarity.OrderedExp

private lemma decode_isHomogeneous {K : Type*} [Field K] {n d : ℕ}
    (p : WaringEsymm4.BorderApolarity.HomogPoly (K := K) n d) :
    (WaringEsymm4.Cactus.decode n d p).IsHomogeneous d := by
  classical
  change (∑ α : WaringEsymm4.BorderApolarity.OrderedExp n d,
      MvPolynomial.monomial (WaringEsymm4.expDegToFinsupp α) (p α)).IsHomogeneous d
  refine MvPolynomial.IsHomogeneous.sum _ _ _ fun α _ => ?_
  apply MvPolynomial.isHomogeneous_monomial
  rw [Finsupp.degree_apply]
  rw [Finset.sum_subset (Finset.subset_univ _)]
  · simpa [WaringEsymm4.expDegToFinsupp] using α.2
  · intro i _ hi; exact Finsupp.notMem_support_iff.mp hi

private lemma coeff_decode {K : Type*} [Field K] {n d : ℕ}
    (p : WaringEsymm4.BorderApolarity.HomogPoly (K := K) n d)
    (α : WaringEsymm4.BorderApolarity.OrderedExp n d) :
    (WaringEsymm4.Cactus.decode n d p).coeff (WaringEsymm4.expDegToFinsupp α) = p α := by
  classical
  change (∑ γ : WaringEsymm4.BorderApolarity.OrderedExp n d,
      MvPolynomial.monomial (WaringEsymm4.expDegToFinsupp γ) (p γ)).coeff
      (WaringEsymm4.expDegToFinsupp α) = p α
  rw [MvPolynomial.coeff_sum]
  simp only [MvPolynomial.coeff_monomial]
  rw [Finset.sum_eq_single α]
  · simp
  · intro γ _ hγ
    have hne : WaringEsymm4.expDegToFinsupp γ ≠ WaringEsymm4.expDegToFinsupp α :=
      fun he => hγ (WaringEsymm4.expDegToFinsupp_injective he)
    simp [hne]
  · intro h; exact absurd (Finset.mem_univ α) h

private lemma coeff_decode_of_degree_ne {K : Type*} [Field K] {n d : ℕ}
    (p : WaringEsymm4.BorderApolarity.HomogPoly (K := K) n d)
    (γ : Fin n →₀ ℕ) (hγ : (∑ i : Fin n, γ i) ≠ d) :
    (WaringEsymm4.Cactus.decode n d p).coeff γ = 0 := by
  classical
  change (∑ α : WaringEsymm4.BorderApolarity.OrderedExp n d,
      MvPolynomial.monomial (WaringEsymm4.expDegToFinsupp α) (p α)).coeff γ = 0
  rw [MvPolynomial.coeff_sum]
  refine Finset.sum_eq_zero fun α _ => ?_
  rw [MvPolynomial.coeff_monomial]
  have hne : WaringEsymm4.expDegToFinsupp α ≠ γ := by
    intro he
    apply hγ
    rw [← he]
    simpa [WaringEsymm4.expDegToFinsupp] using α.2
  simp [hne]

private noncomputable def decodeHomogMap {K : Type*} [Field K] (n d : ℕ) :
    WaringEsymm4.BorderApolarity.HomogPoly (K := K) n d →ₗ[K]
      MvPolynomial.homogeneousSubmodule (Fin n) K d where
  toFun p := ⟨WaringEsymm4.Cactus.decode n d p, decode_isHomogeneous p⟩
  map_add' p q := Subtype.ext (map_add _ p q)
  map_smul' c p := Subtype.ext (map_smul _ c p)

private noncomputable def decodeHomogEquiv {K : Type*} [Field K] (n d : ℕ) :
    WaringEsymm4.BorderApolarity.HomogPoly (K := K) n d ≃ₗ[K]
      MvPolynomial.homogeneousSubmodule (Fin n) K d :=
  LinearEquiv.ofBijective (decodeHomogMap n d)
    ⟨fun p q h => by
      funext α
      have hc := congrArg (fun x : MvPolynomial.homogeneousSubmodule (Fin n) K d =>
        x.1.coeff (WaringEsymm4.expDegToFinsupp α)) h
      simpa only [decodeHomogMap, LinearMap.coe_mk, AddHom.coe_mk, coeff_decode] using hc,
     fun ⟨f, hf⟩ => by
      refine ⟨fun α => f.coeff (WaringEsymm4.expDegToFinsupp α), Subtype.ext ?_⟩
      ext γ
      change (WaringEsymm4.Cactus.decode n d (fun α => f.coeff (WaringEsymm4.expDegToFinsupp α))).coeff γ = f.coeff γ
      by_cases hγ : (∑ i : Fin n, γ i) = d
      · obtain ⟨α, rfl⟩ := WaringEsymm4.exists_expDeg_of_sum γ hγ
        exact coeff_decode _ α
      · rw [coeff_decode_of_degree_ne _ γ hγ]
        symm
        by_contra hnz
        have hd := hf hnz
        rw [Finsupp.weight_apply, Finsupp.sum_fintype _ _ (fun _ => by simp)] at hd
        exact hγ (by simpa using hd)⟩

private lemma hilbert_eq_hilbertFun {K : Type*} [Field K] {n : ℕ}
    (I : Ideal (MvPolynomial (Fin n) K)) (d : ℕ) :
    WaringEsymm4.Cactus.hilbert I d = hilbertFun I d := by
  let e := decodeHomogEquiv (K := K) n d
  have hmap : (WaringEsymm4.Cactus.idealPiece I d).map e.toLinearMap =
      (I.restrictScalars K).comap (MvPolynomial.homogeneousSubmodule (Fin n) K d).subtype := by
    ext ⟨f, hf⟩
    constructor
    · rintro ⟨p, hp, hpe⟩
      have hfe : WaringEsymm4.Cactus.decode n d p = f := congrArg Subtype.val hpe
      change f ∈ I
      rwa [← hfe]
    · intro hfI
      obtain ⟨p, hp⟩ := e.surjective ⟨f, hf⟩
      refine ⟨p, ?_, hp⟩
      have hfe : WaringEsymm4.Cactus.decode n d p = f := congrArg Subtype.val hp
      change WaringEsymm4.Cactus.decode n d p ∈ I
      rwa [hfe]
  exact LinearEquiv.finrank_eq (Submodule.Quotient.equiv _ _ e hmap)

private lemma hasApolarSchemeLe_to_lib {K : Type*} [Field K] [CharZero K] {n D r : ℕ}
    {F : MvPolynomial (Fin n) K} (h : HasApolarSchemeLe D r F) :
    WaringEsymm4.HasApolarSchemeLe D r F := by
  classical
  rcases h with ⟨hF, I, hne, hhom, hsat, hap, hlen⟩
  refine ⟨hF, I, hne, hhom, hsat, ?_, fun d => by rw [hilbert_eq_hilbertFun]; exact hlen d⟩
  intro d hd p hp
  rw [LinearMap.mem_ker]
  ext β
  have hdec_mem : WaringEsymm4.Cactus.decode n d p ∈ I := hp
  have hdec_hom : (WaringEsymm4.Cactus.decode n d p).IsHomogeneous d := decode_isHomogeneous p
  have hβdeg : (∑ i : Fin n, (WaringEsymm4.expDegToFinsupp β) i) = D - d := by
    simpa [WaringEsymm4.expDegToFinsupp] using β.2
  have h0 := hap d hd (WaringEsymm4.Cactus.decode n d p) hdec_mem hdec_hom
    (WaringEsymm4.expDegToFinsupp β) hβdeg
  change (WaringEsymm4.Cactus.contraction D d F) p β = 0
  rw [← h0]
  change (∑ α : WaringEsymm4.BorderApolarity.OrderedExp n d,
      (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : K)) *
        F.coeff (WaringEsymm4.expDegToFinsupp α + WaringEsymm4.expDegToFinsupp β) * p α) =
    ∑ γ ∈ (WaringEsymm4.Cactus.decode n d p).support,
      (∏ i : Fin n, ((γ i + WaringEsymm4.expDegToFinsupp β i).factorial : K)) *
        F.coeff (γ + WaringEsymm4.expDegToFinsupp β) *
        (WaringEsymm4.Cactus.decode n d p).coeff γ
  symm
  let f : (Fin n →₀ ℕ) → K := fun γ =>
    (∏ i : Fin n, ((γ i + WaringEsymm4.expDegToFinsupp β i).factorial : K)) *
      F.coeff (γ + WaringEsymm4.expDegToFinsupp β) *
      (WaringEsymm4.Cactus.decode n d p).coeff γ
  have hsub : (WaringEsymm4.Cactus.decode n d p).support ⊆
      Finset.univ.image (WaringEsymm4.expDegToFinsupp (n := n) (k := d)) := by
    intro γ hγ
    have hnz : (WaringEsymm4.Cactus.decode n d p).coeff γ ≠ 0 :=
      MvPolynomial.mem_support_iff.mp hγ
    have hdeg : (∑ i : Fin n, γ i) = d := by
      by_contra hne'
      exact hnz (coeff_decode_of_degree_ne p γ hne')
    obtain ⟨α, rfl⟩ := WaringEsymm4.exists_expDeg_of_sum γ hdeg
    exact Finset.mem_image.mpr ⟨α, Finset.mem_univ _, rfl⟩
  rw [Finset.sum_subset hsub]
  · rw [Finset.sum_image (fun _ _ _ _ h => WaringEsymm4.expDegToFinsupp_injective h)]
    refine Finset.sum_congr rfl fun α _ => ?_
    simp only [WaringEsymm4.expDegToFinsupp_apply, coeff_decode]
  · intro γ _ hnot
    have h0' : (WaringEsymm4.Cactus.decode n d p).coeff γ = 0 :=
      MvPolynomial.notMem_support_iff.mp hnot
    simp [h0']

/-- Exact weighted Waring rank of `σ_{2k, n}` over any field of characteristic zero
(`k ≥ 1`, `n ≥ 2k`). -/
theorem exactWaringRank_esymm_even {K : Type*} [Field K] [CharZero K] {k n : ℕ}
    (hk : 1 ≤ k) (hn : 2 * k ≤ n) :
    ExactWaringRank (2 * k) (evenEsymmRank n k) (MvPolynomial.esymm (Fin n) K (2 * k)) :=
  WaringEsymm4.exactWaringRank_esymm_even hk hn

/-- Exact weighted Waring rank of `σ_{2k+1, n}` over any field of characteristic zero
(`k ≥ 1`, `n ≥ 2k + 1`). -/
theorem exactWaringRank_esymm_odd {K : Type*} [Field K] [CharZero K] {k n : ℕ}
    (hk : 1 ≤ k) (hn : 2 * k + 1 ≤ n) :
    ExactWaringRank (2 * k + 1) (oddEsymmRank n k)
      (MvPolynomial.esymm (Fin n) K (2 * k + 1)) :=
  WaringEsymm4.exact_waringRank_esymm_odd K hk hn

/-- Exact unweighted complex Waring rank of `σ_{2k, n}` (`k ≥ 1`, `n ≥ 2k`). -/
theorem exactWaringRank_esymm_even_complex {k n : ℕ} (hk : 1 ≤ k) (hn : 2 * k ≤ n) :
    ExactUnweightedWaringRank (2 * k) (evenEsymmRank n k)
      (MvPolynomial.esymm (Fin n) ℂ (2 * k)) :=
  WaringEsymm4.exactWaringRank_esymm_even_complex hk hn

/-- Exact unweighted complex Waring rank of `σ_{2k+1, n}` (`k ≥ 1`, `n ≥ 2k + 1`). -/
theorem exactWaringRank_esymm_odd_complex {k n : ℕ} (hk : 1 ≤ k) (hn : 2 * k + 1 ≤ n) :
    ExactUnweightedWaringRank (2 * k + 1) (oddEsymmRank n k)
      (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1)) :=
  WaringEsymm4.exactWaringRank_esymm_odd_complex hk hn

/-- Exact Waring and cactus rank of `σ_{D, n}` for every degree `D ≥ 2` and `n ≥ D` over
any field of characteristic zero. -/
theorem exactCactusRank_esymm_all {K : Type*} [Field K] [CharZero K] {D n : ℕ}
    (hD : 2 ≤ D) (hn : D ≤ n) :
    ExactWaringAndCactusRank D (esymmRankExact n D) (MvPolynomial.esymm (Fin n) K D) := by
  have h := WaringEsymm4.exact_cactusRank_esymm_all K hD hn
  exact ⟨h.1, fun r hr => h.2 r (hasApolarSchemeLe_to_lib hr)⟩

/-- Exact complex border Waring rank of the quartic `σ_{4, n}` for all `n ≥ 4`. -/
theorem exactBorderWaringRank_esymm_four_complex {n : ℕ} (hn : 4 ≤ n) :
    ExactBorderWaringRankℂ 4 (Nat.choose n 2 + 2) (MvPolynomial.esymm (Fin n) ℂ 4) :=
  WaringEsymm4.exactBorderWaringRank_esymm_four_complex hn

/-- Exact complex border Waring rank of the quintic `σ_{5, n}` for all `n ≥ 6`. -/
theorem exactBorderWaringRank_esymm_five_complex {n : ℕ} (hn : 6 ≤ n) :
    ExactBorderWaringRankℂ 5 (Nat.choose n 2 + n + 1) (MvPolynomial.esymm (Fin n) ℂ 5) :=
  WaringEsymm4.exactBorderWaringRank_esymm_five_complex hn

/-- Uniform cubic-removal complex border Waring rank lower bound for sextics (`n ≥ 6`). -/
theorem esymm_six_borderRank_ge_cubicRemoval {n r : ℕ} (hn : 6 ≤ n)
    (hb : HasBorderWaringDecompℂ 6 r (MvPolynomial.esymm (Fin n) ℂ 6)) :
    Nat.choose n 3 + 6 ≤ r := by
  by_contra hr
  exact WaringEsymm4.esymm_six_borderRank_ge n hn r (by omega) hb

/-- Unconditional complex border Waring rank lower bound `brk_ℂ(σ_{6, 7}) ≥ 46`. -/
theorem esymm_six_seven_borderRank_ge_46 {r : ℕ}
    (hb : HasBorderWaringDecompℂ 6 r (MvPolynomial.esymm (Fin 7) ℂ 6)) :
    46 ≤ r :=
  WaringEsymm4.esymm_six_seven_borderRank_ge_46 hb

/-- Unconditional complex border Waring rank lower bound `brk_ℂ(σ_{6, 8}) ≥ 67`. -/
theorem esymm_six_eight_borderRank_ge_67 {r : ℕ}
    (hb : HasBorderWaringDecompℂ 6 r (MvPolynomial.esymm (Fin 8) ℂ 6)) :
    67 ≤ r :=
  WaringEsymm4.esymm_six_eight_borderRank_ge_67 hb

/-- Unconditional complex border Waring rank lower bound `brk_ℂ(σ_{6, 9}) ≥ 94`. -/
theorem esymm_six_nine_borderRank_ge_94 {r : ℕ}
    (hb : HasBorderWaringDecompℂ 6 r (MvPolynomial.esymm (Fin 9) ℂ 6)) :
    94 ≤ r :=
  WaringEsymm4.esymm_six_nine_borderRank_ge_94 hb

/-- Unconditional complex border Waring rank lower bound `brk_ℂ(σ_{6, 10}) ≥ 129`. -/
theorem esymm_six_ten_borderRank_ge_129 {r : ℕ}
    (hb : HasBorderWaringDecompℂ 6 r (MvPolynomial.esymm (Fin 10) ℂ 6)) :
    129 ≤ r :=
  WaringEsymm4.esymm_six_ten_borderRank_ge_129 hb

/-- Explicit quadratic-bonus lower bound for septics `σ_{7, n}` (`n ≥ 36`). -/
theorem esymm_seven_borderRank_ge_of_36 {n r : ℕ} (hn : 36 ≤ n)
    (hb : HasBorderWaringDecompℂ 7 r (MvPolynomial.esymm (Fin n) ℂ 7)) :
    Nat.choose n 3 + n * (n - 5) / 2 ≤ r :=
  WaringEsymm4.esymm_seven_borderRank_ge_of_36 hn hb

/-- Unconditional sharpened complex border Waring rank lower bound for septics `σ_{7, n}` (`n ≥ 40`):
`brk_ℂ(σ_{7, n}) ≥ C(n, 3) + n * (n - 3) / 2 + 1`. -/
theorem esymm_seven_borderRank_ge_of_40 {n r : ℕ} (hn : 40 ≤ n)
    (hb : HasBorderWaringDecompℂ 7 r (MvPolynomial.esymm (Fin n) ℂ 7)) :
    Nat.choose n 3 + n * (n - 3) / 2 + 1 ≤ r :=
  WaringEsymm4.esymm_seven_borderRank_ge_of_40 hn hb

/-- Uniform quartic-removal complex border Waring rank lower bound for octics (`n ≥ 8`). -/
theorem esymm_eight_borderRank_ge_quarticRemoval {n r : ℕ} (hn : 8 ≤ n)
    (hb : HasBorderWaringDecompℂ 8 r (MvPolynomial.esymm (Fin n) ℂ 8)) :
    Nat.choose n 4 + 14 ≤ r := by
  by_contra hr
  exact WaringEsymm4.esymm_eight_borderRank_ge n hn r (by omega) hb

/-- Eventual sharp normalized-growth lower bound for odd-degree elementary symmetric polynomials. -/
theorem esymm_odd_borderRank_eventually_sharp (k : ℕ) (hk : 2 ≤ k) :
    ∃ N₀ : ℕ, ∀ n ≥ N₀, ∀ r,
      HasBorderWaringDecompℂ (2 * k + 1) r (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1)) →
      Nat.choose n k +
        (k * (Nat.choose n k - Nat.choose n (k - 1)) + (n - 1) - 1) / (n - 1) ≤ r :=
  WaringEsymm4.esymm_odd_borderRank_eventually_sharp k hk

/-- Exact second-order asymptotics for odd-degree complex border Waring rank:
`brk_ℂ(σ_{2k+1, n}) = C(n, k) + n^{k-1} / (k - 1)! + O_k(n^{k-2})`. -/
theorem esymm_odd_borderRank_asymptotic_exact (k : ℕ) (hk : 2 ≤ k) :
    ∃ C N₀ : ℕ, ∀ n ≥ N₀, ∃ r : ℕ,
      ExactBorderWaringRankℂ (2 * k + 1) r (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1)) ∧
      r ≤ ∑ j ∈ Finset.range (k + 1), Nat.choose n j ∧
      (k - 1).factorial * (r - Nat.choose n k) ≤ n ^ (k - 1) + C * n ^ (k - 2) ∧
      n ^ (k - 1) ≤ (k - 1).factorial * (r - Nat.choose n k) + C * n ^ (k - 2) :=
  WaringEsymm4.esymm_odd_borderRank_asymptotic_exact k hk


/-- Leading index of the greedy binomial expansion. -/
def macaulayTop (a q : ℕ) : ℕ :=
  Nat.findGreatest (fun k => Nat.choose k q ≤ a) (a + q)

/-- Macaulay raising, with zero assigned in degree zero. -/
def macaulayUp (a : ℕ) : ℕ → ℕ
  | 0 => 0
  | q + 1 => if a = 0 then 0 else
      Nat.choose (macaulayTop a (q + 1) + 1) (q + 2) +
        macaulayUp (a - Nat.choose (macaulayTop a (q + 1)) (q + 1)) q

private theorem macaulayUp_eq (a q : ℕ) :
    macaulayUp a q = WaringEsymm4.LogBorder.macaulayUp a q := by
  induction q generalizing a with
  | zero => rfl
  | succ q ih =>
    simp only [macaulayUp, WaringEsymm4.LogBorder.macaulayUp,
      macaulayTop, WaringEsymm4.LogBorder.macaulayTop, ih]

/-- Standard coordinates for the cubic chart: squarefree monomials in the
last seven variables, and binary monomials with second exponent at least two. -/
abbrev ChartStandardCoordinates (d : ℕ) :=
  ((k : Fin (d + 1)) → {F : Finset (Fin 7) // F.card = d - k.val} → ℂ) ×
    (Fin (d - 1) → ℂ)

/-- Realization of the standard coordinates in the eight-variable ring. -/
noncomputable def chartStandardRealization (d : ℕ) (p : ChartStandardCoordinates d) :
    MvPolynomial (Fin 8) ℂ :=
  (∑ k : Fin (d + 1), MvPolynomial.X 0 ^ k.val *
    ∑ M : {F : Finset (Fin 7) // F.card = d - k.val},
      p.1 k M • ∏ j ∈ M.val, MvPolynomial.X j.succ) +
  ∑ b : Fin (d - 1), p.2 b •
    (MvPolynomial.X 0 ^ (d - (b.val + 2)) * MvPolynomial.X 1 ^ (b.val + 2))

/-- The ideal generated by the six quadrics and six common-factor cubics. -/
noncomputable def cubicChartIdeal (lam : ℂ) (u v : Fin 6 → ℂ) :
    Ideal (MvPolynomial (Fin 8) ℂ) :=
  Ideal.span
    (Set.range (fun i : Fin 6 =>
      MvPolynomial.X (i.succ.succ) ^ 2 -
        (MvPolynomial.C (u i) * MvPolynomial.X 0 +
          MvPolynomial.C (v i) * MvPolynomial.X 1) ^ 2) ∪
     Set.range (fun i : Fin 6 =>
      (MvPolynomial.X 1 ^ 2 - MvPolynomial.C lam * MvPolynomial.X 0 ^ 2) *
        (MvPolynomial.X (i.succ.succ) -
          (MvPolynomial.C (u i) * MvPolynomial.X 0 +
            MvPolynomial.C (v i) * MvPolynomial.X 1))))

/-- Exact complex border Waring rank of elementary symmetric cubics. -/
theorem exactBorderWaringRank_esymm_three_complex {n : ℕ} (hn : 3 ≤ n) :
    ExactBorderWaringRankℂ 3 (n + 1) (MvPolynomial.esymm (Fin n) ℂ 3) :=
  WaringEsymm4.exactBorderWaringRank_esymm_three_complex hn

/-- Unique standard representatives for the cubic chart in every degree at least three. -/
theorem arbitraryDegreeGrobner (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (d : ℕ) (_hd : 3 ≤ d)
    (p : MvPolynomial (Fin 8) ℂ) (hp : p.IsHomogeneous d) :
    ∃! x : ChartStandardCoordinates d,
      chartStandardRealization d x - p ∈ cubicChartIdeal lam u v :=
  WaringEsymm4.ArbitraryDegreeGrobner.arbitraryDegreeGrobner lam u v huv d p hp

/-- The exact cap-bounded carry inequality for every positive degree. -/
theorem higherDegreeMacaulay_pair {q a b c e : ℕ} (hq : 1 ≤ q)
    (ha : a ≤ c) (hb : b ≤ c) (he : a + b = c + e)
    (hcap : c = a + b ∨ ∃ K, q ≤ K ∧ c = K.choose q) :
    macaulayUp a q + macaulayUp b q ≤ macaulayUp c q + macaulayUp e q :=
by
  simpa only [macaulayUp_eq] using
    WaringEsymm4.LogBorder.higherDegreeMacaulay_pair hq ha hb he hcap

/-- The numerical filtration bound, given the ordinary cyclic summand bounds. -/
theorem higherDegreeMacaulay_filtration_bound {n d : ℕ} (hd : 3 ≤ d)
    (u v : Fin n → ℕ) (hv : ∀ i, v i ≤ macaulayUp (u i) (d - 2)) :
    ∑ i, v i ≤ macaulayUp (∑ i, u i) (d - 2) :=
by
  simp only [macaulayUp_eq] at hv ⊢
  exact (Finset.sum_le_sum (fun i _ => hv i)).trans
    (WaringEsymm4.LogBorder.sum_macaulayUp_le Finset.univ u (by omega))

end WaringEsymm4Challenge
