module

public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Homogeneous
public import Mathlib.Topology.Instances.Complex
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Factorial.Basic
public import Mathlib.LinearAlgebra.Dimension.Finrank

/-!
# Challenge: Exact Waring, Cactus, and Border Waring Ranks of Elementary Symmetric Polynomials

Self-contained Mathlib-only statement module for Palomar Registry verification of:
- `WaringEsymm4Challenge.exactWaringRank_esymm_even` and
  `WaringEsymm4Challenge.exactWaringRank_esymm_odd`: exact weighted Waring rank of `σ_{d, n}`
  for all `d ≥ 2`, `n ≥ d` over every field of characteristic zero, together with their
  unweighted complex counterparts (`exactWaringRank_esymm_even_complex`,
  `exactWaringRank_esymm_odd_complex`).
- `WaringEsymm4Challenge.exactCactusRank_esymm_all`: exact cactus (apolar scheme length) rank
  matching the exact Waring rank for all `D ≥ 2`, `n ≥ D` over every field of characteristic zero.
- `WaringEsymm4Challenge.exactBorderWaringRank_esymm_four_complex`: exact complex border Waring
  rank `C(n, 2) + 2` for `σ_{4, n}` (`n ≥ 4`).
- `WaringEsymm4Challenge.exactBorderWaringRank_esymm_five_complex`: exact complex border Waring
  rank `C(n, 2) + n + 1` for `σ_{5, n}` (`n ≥ 6`).
- `WaringEsymm4Challenge.esymm_six_borderRank_ge_cubicRemoval`,
  `WaringEsymm4Challenge.esymm_six_nine_borderRank_ge_94`, and
  `WaringEsymm4Challenge.esymm_six_ten_borderRank_ge_129`: unconditional complex border rank
  lower bounds for sextics, including `brk_ℂ(σ_{6, 7}) ≥ 46`, `brk_ℂ(σ_{6, 8}) ≥ 67`,
  `brk_ℂ(σ_{6, 9}) ≥ 94` and `brk_ℂ(σ_{6, 10}) ≥ 129`.
- `WaringEsymm4Challenge.esymm_eight_borderRank_ge_quarticRemoval`: uniform quartic-removal
  lower bound `brk_ℂ(σ_{8, n}) ≥ C(n, 4) + 14` (`n ≥ 8`).
- `WaringEsymm4Challenge.esymm_seven_borderRank_ge_of_36`,
  `WaringEsymm4Challenge.esymm_odd_borderRank_eventually_sharp`, and
  `WaringEsymm4Challenge.esymm_odd_borderRank_asymptotic_exact`: sharp odd-degree complex border
  rank lower bounds and exact second-order asymptotics.
-/

-- The contract deliberately leaves theorem proofs to Solution.lean.
set_option warn.sorry false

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

/-- Exact weighted Waring rank of `σ_{2k, n}` over any field of characteristic zero
(`k ≥ 1`, `n ≥ 2k`). -/
theorem exactWaringRank_esymm_even {K : Type*} [Field K] [CharZero K] {k n : ℕ}
    (hk : 1 ≤ k) (hn : 2 * k ≤ n) :
    ExactWaringRank (2 * k) (evenEsymmRank n k) (MvPolynomial.esymm (Fin n) K (2 * k)) := by
  sorry

/-- Exact weighted Waring rank of `σ_{2k+1, n}` over any field of characteristic zero
(`k ≥ 1`, `n ≥ 2k + 1`). -/
theorem exactWaringRank_esymm_odd {K : Type*} [Field K] [CharZero K] {k n : ℕ}
    (hk : 1 ≤ k) (hn : 2 * k + 1 ≤ n) :
    ExactWaringRank (2 * k + 1) (oddEsymmRank n k)
      (MvPolynomial.esymm (Fin n) K (2 * k + 1)) := by
  sorry

/-- Exact unweighted complex Waring rank of `σ_{2k, n}` (`k ≥ 1`, `n ≥ 2k`). -/
theorem exactWaringRank_esymm_even_complex {k n : ℕ} (hk : 1 ≤ k) (hn : 2 * k ≤ n) :
    ExactUnweightedWaringRank (2 * k) (evenEsymmRank n k)
      (MvPolynomial.esymm (Fin n) ℂ (2 * k)) := by
  sorry

/-- Exact unweighted complex Waring rank of `σ_{2k+1, n}` (`k ≥ 1`, `n ≥ 2k + 1`). -/
theorem exactWaringRank_esymm_odd_complex {k n : ℕ} (hk : 1 ≤ k) (hn : 2 * k + 1 ≤ n) :
    ExactUnweightedWaringRank (2 * k + 1) (oddEsymmRank n k)
      (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1)) := by
  sorry

/-- Exact Waring and cactus rank of `σ_{D, n}` for every degree `D ≥ 2` and `n ≥ D` over
any field of characteristic zero. -/
theorem exactCactusRank_esymm_all {K : Type*} [Field K] [CharZero K] {D n : ℕ}
    (hD : 2 ≤ D) (hn : D ≤ n) :
    ExactWaringAndCactusRank D (esymmRankExact n D) (MvPolynomial.esymm (Fin n) K D) := by
  sorry

/-- Exact complex border Waring rank of the quartic `σ_{4, n}` for all `n ≥ 4`. -/
theorem exactBorderWaringRank_esymm_four_complex {n : ℕ} (hn : 4 ≤ n) :
    ExactBorderWaringRankℂ 4 (Nat.choose n 2 + 2) (MvPolynomial.esymm (Fin n) ℂ 4) := by
  sorry

/-- Exact complex border Waring rank of the quintic `σ_{5, n}` for all `n ≥ 6`. -/
theorem exactBorderWaringRank_esymm_five_complex {n : ℕ} (hn : 6 ≤ n) :
    ExactBorderWaringRankℂ 5 (Nat.choose n 2 + n + 1) (MvPolynomial.esymm (Fin n) ℂ 5) := by
  sorry

/-- Uniform cubic-removal complex border Waring rank lower bound for sextics (`n ≥ 6`). -/
theorem esymm_six_borderRank_ge_cubicRemoval {n r : ℕ} (hn : 6 ≤ n)
    (hb : HasBorderWaringDecompℂ 6 r (MvPolynomial.esymm (Fin n) ℂ 6)) :
    Nat.choose n 3 + 6 ≤ r := by
  sorry

/-- Unconditional complex border Waring rank lower bound `brk_ℂ(σ_{6, 7}) ≥ 46`. -/
theorem esymm_six_seven_borderRank_ge_46 {r : ℕ}
    (hb : HasBorderWaringDecompℂ 6 r (MvPolynomial.esymm (Fin 7) ℂ 6)) :
    46 ≤ r := by
  sorry

/-- Unconditional complex border Waring rank lower bound `brk_ℂ(σ_{6, 8}) ≥ 67`. -/
theorem esymm_six_eight_borderRank_ge_67 {r : ℕ}
    (hb : HasBorderWaringDecompℂ 6 r (MvPolynomial.esymm (Fin 8) ℂ 6)) :
    67 ≤ r := by
  sorry

/-- Unconditional complex border Waring rank lower bound `brk_ℂ(σ_{6, 9}) ≥ 94`. -/
theorem esymm_six_nine_borderRank_ge_94 {r : ℕ}
    (hb : HasBorderWaringDecompℂ 6 r (MvPolynomial.esymm (Fin 9) ℂ 6)) :
    94 ≤ r := by
  sorry

/-- Unconditional complex border Waring rank lower bound `brk_ℂ(σ_{6, 10}) ≥ 129`. -/
theorem esymm_six_ten_borderRank_ge_129 {r : ℕ}
    (hb : HasBorderWaringDecompℂ 6 r (MvPolynomial.esymm (Fin 10) ℂ 6)) :
    129 ≤ r := by
  sorry

/-- Explicit quadratic-bonus lower bound for septics `σ_{7, n}` (`n ≥ 36`). -/
theorem esymm_seven_borderRank_ge_of_36 {n r : ℕ} (hn : 36 ≤ n)
    (hb : HasBorderWaringDecompℂ 7 r (MvPolynomial.esymm (Fin n) ℂ 7)) :
    Nat.choose n 3 + n * (n - 5) / 2 ≤ r := by
  sorry

/-- Unconditional sharpened complex border Waring rank lower bound for septics `σ_{7, n}` (`n ≥ 40`):
`brk_ℂ(σ_{7, n}) ≥ C(n, 3) + n * (n - 3) / 2 + 1`. -/
theorem esymm_seven_borderRank_ge_of_40 {n r : ℕ} (hn : 40 ≤ n)
    (hb : HasBorderWaringDecompℂ 7 r (MvPolynomial.esymm (Fin n) ℂ 7)) :
    Nat.choose n 3 + n * (n - 3) / 2 + 1 ≤ r := by
  sorry

/-- Uniform quartic-removal complex border Waring rank lower bound for octics (`n ≥ 8`). -/
theorem esymm_eight_borderRank_ge_quarticRemoval {n r : ℕ} (hn : 8 ≤ n)
    (hb : HasBorderWaringDecompℂ 8 r (MvPolynomial.esymm (Fin n) ℂ 8)) :
    Nat.choose n 4 + 14 ≤ r := by
  sorry

/-- Eventual sharp normalized-growth lower bound for odd-degree elementary symmetric polynomials. -/
theorem esymm_odd_borderRank_eventually_sharp (k : ℕ) (hk : 2 ≤ k) :
    ∃ N₀ : ℕ, ∀ n ≥ N₀, ∀ r,
      HasBorderWaringDecompℂ (2 * k + 1) r (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1)) →
      Nat.choose n k +
        (k * (Nat.choose n k - Nat.choose n (k - 1)) + (n - 1) - 1) / (n - 1) ≤ r := by
  sorry

/-- Exact second-order asymptotics for odd-degree complex border Waring rank:
`brk_ℂ(σ_{2k+1, n}) = C(n, k) + n^{k-1} / (k - 1)! + O_k(n^{k-2})`. -/
theorem esymm_odd_borderRank_asymptotic_exact (k : ℕ) (hk : 2 ≤ k) :
    ∃ C N₀ : ℕ, ∀ n ≥ N₀, ∃ r : ℕ,
      ExactBorderWaringRankℂ (2 * k + 1) r (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1)) ∧
      r ≤ ∑ j ∈ Finset.range (k + 1), Nat.choose n j ∧
      (k - 1).factorial * (r - Nat.choose n k) ≤ n ^ (k - 1) + C * n ^ (k - 2) ∧
      n ^ (k - 1) ≤ (k - 1).factorial * (r - Nat.choose n k) + C * n ^ (k - 2) := by
  sorry


/-- Leading index of the greedy binomial expansion. -/
def macaulayTop (a q : ℕ) : ℕ :=
  Nat.findGreatest (fun k => Nat.choose k q ≤ a) (a + q)

/-- Macaulay raising, with zero assigned in degree zero. -/
def macaulayUp (a : ℕ) : ℕ → ℕ
  | 0 => 0
  | q + 1 => if a = 0 then 0 else
      Nat.choose (macaulayTop a (q + 1) + 1) (q + 2) +
        macaulayUp (a - Nat.choose (macaulayTop a (q + 1)) (q + 1)) q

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
    ExactBorderWaringRankℂ 3 (n + 1) (MvPolynomial.esymm (Fin n) ℂ 3) := by
  sorry

/-- Unique standard representatives for the cubic chart in every degree at least three. -/
theorem arbitraryDegreeGrobner (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (d : ℕ) (_hd : 3 ≤ d)
    (p : MvPolynomial (Fin 8) ℂ) (hp : p.IsHomogeneous d) :
    ∃! x : ChartStandardCoordinates d,
      chartStandardRealization d x - p ∈ cubicChartIdeal lam u v := by
  sorry

/-- The exact cap-bounded carry inequality for every positive degree. -/
theorem higherDegreeMacaulay_pair {q a b c e : ℕ} (hq : 1 ≤ q)
    (ha : a ≤ c) (hb : b ≤ c) (he : a + b = c + e)
    (hcap : c = a + b ∨ ∃ K, q ≤ K ∧ c = K.choose q) :
    macaulayUp a q + macaulayUp b q ≤ macaulayUp c q + macaulayUp e q := by
  sorry

/-- The numerical filtration bound, given the ordinary cyclic summand bounds. -/
theorem higherDegreeMacaulay_filtration_bound {n d : ℕ} (hd : 3 ≤ d)
    (u v : Fin n → ℕ) (hv : ∀ i, v i ≤ macaulayUp (u i) (d - 2)) :
    ∑ i, v i ≤ macaulayUp (∑ i, u i) (d - 2) := by
  sorry

end WaringEsymm4Challenge
