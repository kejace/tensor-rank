module

public import WaringEsymm4.BorderRank
public import WaringEsymm4.EvenUpperBound
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Explicit upper bounds for the quintic and sextic endpoints

The quintic witness lists the empty subset, the six singletons, and the
fifteen pairs, in that order. Its coefficients are rational numbers viewed
in the coefficient field. The polynomial identity is checked by the ring
normalizer, whose output is a proof term checked by the kernel.

The sextic bound specializes the existing all-even-degree decomposition.
Both border statements use the original coefficientwise convergence
definition, through constant sequences of exact decompositions.

## Quintic normalization

For `S = ∑ i, X i`, the supports encode the identity

`1920 σ₅,₆ = 3 S^5 - 2 ∑ i, (S - 2 X i)^5
  + ∑ i < j, (S - 2 X i - 2 X j)^5`.

There are one empty support, six singleton supports, and fifteen pair
supports. The support lemmas check both uniqueness and exhaustiveness.
The linear-form lemma identifies each sign vector with the corresponding
expression in this identity. Division by 1920 is performed only after
the integral identity has been proved, and only in characteristic zero.

## Sextic normalization

At `(n,k) = (7,3)` the imported all-even-degree construction uses
`2 X 0 + ∑ i : Fin 6, boolSign K (s i) * X i.succ`.
Its integral numerator is `(-1)^w * (4 - w)`, where `w = negCount s`.
The weight vanishes precisely at the fifteen sign vectors of weight four,
leaving forty-nine nonzero summands among the sixty-four sign vectors.
The common denominator is `64 * 6! = 46080`.

Over the complex numbers the scalar weights are absorbed into roots of
the corresponding degree. Passing to a constant sequence then proves the
border bounds with exactly the definitions in `Basic` and `BorderRank`.
This module makes no assertion that the border upper bounds are minimal.
-/

@[expose] public section

namespace WaringEsymm4

open Finset MvPolynomial

/-- Negative-coordinate subsets of the twenty-two quintic linear forms. -/
def quintic22Support : Fin 22 → Finset (Fin 6) :=
  ![∅, {0}, {1}, {2}, {3}, {4}, {5},
    {0, 1}, {0, 2}, {0, 3}, {0, 4}, {0, 5},
    {1, 2}, {1, 3}, {1, 4}, {1, 5},
    {2, 3}, {2, 4}, {2, 5}, {3, 4}, {3, 5}, {4, 5}]

/-- Integral numerator of each coefficient in the quintic identity. -/
def quintic22Numerator (j : Fin 22) : ℤ :=
  if j = 0 then 3 else if j.val < 7 then -2 else 1

/-- Every coordinate of a quintic linear form is a sign. -/
def quintic22Coefficients (K : Type*) [Ring K] (j : Fin 22) (i : Fin 6) : K :=
  if i ∈ quintic22Support j then -1 else 1

/-- No negative-coordinate subset occurs twice in the quintic witness. -/
theorem quintic22Support_injective : Function.Injective quintic22Support := by
  decide +kernel

/-- The three groups in the witness are exactly the subsets of sizes zero, one, and two. -/
theorem quintic22Support_card (j : Fin 22) :
    (quintic22Support j).card = if j = 0 then 0 else if j.val < 7 then 1 else 2 := by
  have h : ∀ j : Fin 22, (quintic22Support j).card =
      if j = 0 then 0 else if j.val < 7 then 1 else 2 := by decide +kernel
  exact h j

/-- All subsets of size at most two occur in the quintic witness. -/
theorem quintic22Support_exhaustive (s : Finset (Fin 6)) (hs : s.card ≤ 2) :
    ∃ j : Fin 22, quintic22Support j = s := by
  have h : ∀ s : Finset (Fin 6), s.card ≤ 2 →
      ∃ j : Fin 22, quintic22Support j = s := by decide +kernel
  exact h s hs

/-- The listed sign vectors give precisely the audited linear forms `S - 2 ∑ᵢ∈A xᵢ`. -/
theorem quintic22_linearForm (K : Type*) [CommRing K] (j : Fin 22) :
    linearForm (quintic22Coefficients K j) =
      (∑ i : Fin 6, X i) - 2 * ∑ i ∈ quintic22Support j, X i := by
  have hterm : ∀ i : Fin 6,
      C (quintic22Coefficients K j i) * X i =
        (X i : MvPolynomial (Fin 6) K) - 2 * (if i ∈ quintic22Support j then X i else 0) := by
    intro i
    by_cases hi : i ∈ quintic22Support j
    · simp [quintic22Coefficients, hi]
      ring
    · simp [quintic22Coefficients, hi]
  simp only [linearForm, hterm, Finset.sum_sub_distrib, ← Finset.mul_sum,
    ← Finset.sum_filter]
  simp

private theorem quintic_powerset :
    (univ : Finset (Fin 6)).powersetCard 5 =
      {{0, 1, 2, 3, 4}, {0, 1, 2, 3, 5}, {0, 1, 2, 4, 5},
       {0, 1, 3, 4, 5}, {0, 2, 3, 4, 5}, {1, 2, 3, 4, 5}} := by
  decide +kernel

/-- The unscaled twenty-two-power identity, over every commutative ring. -/
theorem quintic22_identity (K : Type*) [CommRing K] :
    (1920 : MvPolynomial (Fin 6) K) * esymm (Fin 6) K 5 =
      ∑ j : Fin 22, C (quintic22Numerator j : K) *
        linearForm (quintic22Coefficients K j) ^ 5 := by
  simp (disch := decide) [esymm, quintic_powerset, linearForm, quintic22Coefficients,
    quintic22Support, quintic22Numerator, Fin.sum_univ_succ,
    Finset.sum_insert, Finset.prod_insert, map_ofNat]
  ring

/-- Rational weights, with the normalization of the audited identity. -/
def quintic22Weights (K : Type*) [Field K] (j : Fin 22) : K :=
  (quintic22Numerator j : K) / 1920

/-- Cancellation of the common denominator happens in the coefficient field. -/
theorem quintic22Weights_scale (K : Type*) [Field K] [CharZero K] (j : Fin 22) :
    (1920 : K) * quintic22Weights K j = (quintic22Numerator j : K) := by
  simp [quintic22Weights, mul_div_cancel₀, show (1920 : K) ≠ 0 by norm_num]

/-- The explicit weighted quintic decomposition works over every characteristic-zero field. -/
theorem hasWaringDecomp_esymm_five_six_22 (K : Type*) [Field K] [CharZero K] :
    HasWaringDecomp 5 22 (esymm (Fin 6) K 5) := by
  refine ⟨quintic22Weights K, quintic22Coefficients K, ?_⟩
  apply mul_left_cancel₀ (show (1920 : MvPolynomial (Fin 6) K) ≠ 0 by
    rw [← map_ofNat C 1920, C_ne_zero]
    norm_num)
  rw [quintic22_identity, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  change C (quintic22Numerator j : K) * linearForm (quintic22Coefficients K j) ^ 5 =
    1920 * (C (quintic22Weights K j) * linearForm (quintic22Coefficients K j) ^ 5)
  rw [← mul_assoc, ← map_ofNat C 1920, ← map_mul, quintic22Weights_scale]

/-- The all-even-degree construction has forty-nine active terms at `(n,k) = (7,3)`. -/
theorem evenEsymmRank_seven_three : evenEsymmRank 7 3 = 49 := by
  decide +kernel

/-- W3's integral sign-vector weight, including its zero weight at four negatives. -/
def sextic49Numerator (s : Fin 6 → Bool) : ℤ :=
  (-1 : ℤ) ^ negCount s * (4 - (negCount s : ℤ))

/-- The general all-even construction uses exactly W3's weight at this endpoint. -/
theorem sextic49Numerator_eq_omrWeight (s : Fin 6 → Bool) :
    sextic49Numerator s = omrWeight 3 6 (negCount s) := by
  have h : ∀ w : Fin 7, (-1 : ℤ) ^ (w : ℕ) * (4 - (w : ℤ)) =
      omrWeight 3 6 (w : ℕ) := by decide +kernel
  have hw : negCount s < 7 := by
    have hle := Finset.card_filter_le (s := (univ : Finset (Fin 6)))
      (p := fun i => s i = false)
    simpa only [negCount, Finset.card_univ, Fintype.card_fin] using Nat.lt_succ_of_le hle
  exact h ⟨negCount s, hw⟩

/-- Of the sixty-four sign vectors, precisely forty-nine have nonzero weight. -/
theorem sextic49_nonzero_count :
    (univ.filter (fun s : Fin 6 → Bool => sextic49Numerator s ≠ 0)).card = 49 := by
  decide +kernel

/-- The normalization `64 · 6!` equals the denominator in the sextic construction. -/
theorem sextic49_normalization : 2 ^ (2 * 3) * (2 * 3).factorial = 46080 := by
  decide +kernel

/-- Exact sextic decomposition, specializing the sign-vector construction. -/
theorem hasWaringDecomp_esymm_six_seven_49 (K : Type*) [Field K] [CharZero K] :
    HasWaringDecomp 6 49 (esymm (Fin 7) K 6) := by
  simpa only [evenEsymmRank_seven_three] using
    (hasWaringDecomp_esymm_even (K := K) (k := 3) (n := 7) (by decide) (by decide))

/-- Absorb the rational quintic weights into fifth roots over the complex numbers. -/
theorem hasUnweightedWaringDecompℂ_esymm_five_six_22 :
    HasUnweightedWaringDecomp 5 22 (esymm (Fin 6) ℂ 5) :=
  (hasWaringDecomp_iff_hasUnweightedWaringDecomp (K := ℂ) (by decide : 0 < 5)).mp
    (hasWaringDecomp_esymm_five_six_22 ℂ)

/-- Absorb the rational sextic weights into sixth roots over the complex numbers. -/
theorem hasUnweightedWaringDecompℂ_esymm_six_seven_49 :
    HasUnweightedWaringDecomp 6 49 (esymm (Fin 7) ℂ 6) :=
  (hasWaringDecomp_iff_hasUnweightedWaringDecomp (K := ℂ) (by decide : 0 < 6)).mp
    (hasWaringDecomp_esymm_six_seven_49 ℂ)

/-- Complex border Waring upper bound for the quintic endpoint. -/
theorem hasBorderWaringDecompℂ_esymm_five_six_22 :
    HasBorderWaringDecompℂ 5 22 (esymm (Fin 6) ℂ 5) :=
  WaringEsymm4.HasUnweightedWaringDecomp.toBorderℂ hasUnweightedWaringDecompℂ_esymm_five_six_22

/-- Complex border Waring upper bound for the sextic endpoint. -/
theorem hasBorderWaringDecompℂ_esymm_six_seven_49 :
    HasBorderWaringDecompℂ 6 49 (esymm (Fin 7) ℂ 6) :=
  WaringEsymm4.HasUnweightedWaringDecomp.toBorderℂ hasUnweightedWaringDecompℂ_esymm_six_seven_49


end WaringEsymm4
