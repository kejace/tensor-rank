module

public import Maxrank444.Real.FiniteSingularLocusRank8
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

/-!
# R35 Theorems 2+ and 3: Finite Singular Locus Complete

Builds on `FiniteSingularLocusRank8.lean` (the Triple Transfer) and
`DivisionDeltaDichotomy.lean` (the Δ-Dichotomy and Crown-Jewel Theorem):

- **Division-triple extraction**: `IsDivisionFourSpace M A D` implies
  `IsDivisionTriple M A`, and more generally every nonzero linear
  combination `x • A + y • D` is a division triple with `M`.

- **R35 Proposition 4 / Theorem 2+ (`triple_transfer_of_simple_discriminant_pos`)**:
  For a 4-space `V = ⟨1, M, A, D⟩` with simple `0R + 2C` slice
  `M = spectralBlocks a b c d` (`0 < b`, `0 < d`, `a ≠ c ∨ b ≠ d`),
  if there exist a symmetrizer `Ω`, root directions `(x₀, y₀)` and
  `(x₁, y₁)` with `x₀ y₁ − x₁ y₀ ≠ 0`,
  `pfaffian4 (skewForm Ω (x₀ A + y₀ D)) = 0`,
  `pfaffianBilinear(…)(…) ≠ 0`, and
  `IsDivisionTriple M (x₀ A + y₀ D)`, then `HasRankLe 8`.
  Division of the **three-space** `⟨1, M, x₀ A + y₀ D⟩` suffices.

- **R35 Theorem 3 (`finite_singular_locus_hasRankLe_eight`)**:
  Combines the discriminant-positive transfer route with the
  delta-nonpositive / `C₋`-commutation route: for a simple `0R + 2C`
  slice, if either (a) a Pfaffian simple root at a division-triple
  direction exists, or (b) the four-space is a full division space,
  then `HasRankLe 8`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

/-! ### Part 1: Division-Triple Extraction -/

/-- From a division four-space, the first pencil direction `A` alone forms
a division triple with `M`. -/
public theorem isDivisionTriple_of_divisionFourSpace (M A D : Mat)
    (hdiv : IsDivisionFourSpace M A D) :
    IsDivisionTriple M A := by
  intro r s t hne3
  have hcomb : r • (1 : Mat) + s • M + t • A =
      r • (1 : Mat) + s • M + t • A + (0 : ℝ) • D := by simp
  rw [hcomb]; apply hdiv
  rcases hne3 with hr | hs | ht
  · exact Or.inl hr
  · exact Or.inr (Or.inl hs)
  · exact Or.inr (Or.inr (Or.inl ht))

/-- From a division four-space, every nonzero direction `x • A + y • D`
in the pencil `span(A, D)` forms a division triple with `M`. -/
public theorem isDivisionTriple_of_divisionFourSpace_direction (M A D : Mat)
    (hdiv : IsDivisionFourSpace M A D)
    (x y : ℝ) (hxy : x ≠ 0 ∨ y ≠ 0) :
    IsDivisionTriple M (x • A + y • D) := by
  intro r s t hne3
  have hcomb : r • (1 : Mat) + s • M + t • (x • A + y • D) =
      r • (1 : Mat) + s • M + (t * x) • A + (t * y) • D := by module
  rw [hcomb]; apply hdiv
  rcases hne3 with hr | hs | ht
  · exact Or.inl hr
  · exact Or.inr (Or.inl hs)
  · rcases hxy with hx | hy
    · exact Or.inr (Or.inr (Or.inl (mul_ne_zero ht hx)))
    · exact Or.inr (Or.inr (Or.inr (mul_ne_zero ht hy)))

/-- A division four-space remains division under an invertible basis change
on the `(A, D)` plane: if `x₀ y₁ − x₁ y₀ ≠ 0` and `IsDivisionFourSpace M A D`,
then `IsDivisionFourSpace M (x₀ A + y₀ D) (x₁ A + y₁ D)`. -/
public theorem isDivisionFourSpace_of_basis_change (M A D : Mat)
    (x₀ y₀ x₁ y₁ : ℝ)
    (hdet : x₀ * y₁ - x₁ * y₀ ≠ 0)
    (hdiv : IsDivisionFourSpace M A D) :
    IsDivisionFourSpace M (x₀ • A + y₀ • D) (x₁ • A + y₁ • D) := by
  intro r s t u hne4
  have hcomb :
      r • (1 : Mat) + s • M + t • (x₀ • A + y₀ • D) + u • (x₁ • A + y₁ • D) =
        r • (1 : Mat) + s • M + (t * x₀ + u * x₁) • A + (t * y₀ + u * y₁) • D := by
    module
  rw [hcomb]; apply hdiv
  by_contra! hz
  have ht : t = 0 :=
    (mul_eq_zero.mp (by linear_combination y₁ * hz.2.2.1 - x₁ * hz.2.2.2 :
      (x₀ * y₁ - x₁ * y₀) * t = 0)).resolve_left hdet
  have hu : u = 0 :=
    (mul_eq_zero.mp (by linear_combination -y₀ * hz.2.2.1 + x₀ * hz.2.2.2 :
      (x₀ * y₁ - x₁ * y₀) * u = 0)).resolve_left hdet
  rcases hne4 with h | h | h | h
  · exact h hz.1
  · exact h hz.2.1
  · exact h ht
  · exact h hu

/-! ### Part 2: AD-Plane Basis Change for Rank Bounds -/

/-- Undoing a linear basis change on the `(A, D)` plane: if
`HasRankLe (![1, M, x₀ A + y₀ D, x₁ A + y₁ D]) 8` and the matrix
`[[x₀, y₀], [x₁, y₁]]` is invertible, then `HasRankLe (![1, M, A, D]) 8`. -/
private theorem slice_undo_AD (M A D : Mat) (x₀ y₀ x₁ y₁ : ℝ)
    (hdet : x₀ * y₁ - x₁ * y₀ ≠ 0)
    (h : HasRankLe (fun i : Fin 4 =>
      ![1, M, x₀ • A + y₀ • D, x₁ • A + y₁ • D] i) 8) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  let δ := x₀ * y₁ - x₁ * y₀
  let R : Mat :=
    !![1, 0, 0, 0;
       0, 1, 0, 0;
       0, 0, y₁ / δ, -y₀ / δ;
       0, 0, -x₁ / δ, x₀ / δ]
  have hrank_final := hasRankLe_slice_map R h
  convert hrank_final using 1
  ext k i j
  fin_cases k
  · simp [Fin.sum_univ_four, R]
  · simp [Fin.sum_univ_four, R]
  · simp [Fin.sum_univ_four, R, δ]
    have hinv : δ * δ⁻¹ = 1 := mul_inv_cancel₀ hdet
    linear_combination -A i j * hinv
  · simp [Fin.sum_univ_four, R, δ]
    have hinv : δ * δ⁻¹ = 1 := mul_inv_cancel₀ hdet
    linear_combination -D i j * hinv

/-! ### Part 3: Discriminant Root Existence -/

/-- Linearity of `skewForm` in the second argument. -/
private theorem skewForm_linear (Ω A D : Mat) (x y : ℝ) :
    skewForm Ω (x • A + y • D) = x • skewForm Ω A + y • skewForm Ω D := by
  simp only [skewForm, Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add,
    Matrix.transpose_smul, Matrix.add_mul, Matrix.smul_mul]
  module

/-- The pencil Pfaffian is a quadratic form on the `(A, D)` plane. -/
private theorem pfaffian4_quadratic (Ω A D : Mat) (x y : ℝ) :
    pfaffian4 (skewForm Ω (x • A + y • D)) =
      x ^ 2 * pfaffian4 (skewForm Ω A) +
      2 * x * y * pfaffianBilinear (skewForm Ω A) (skewForm Ω D) +
      y ^ 2 * pfaffian4 (skewForm Ω D) := by
  rw [skewForm_linear]
  simp [pfaffian4, pfaffian, pfaffianBilinear]
  ring

/-- The polarized Pfaffian is bilinear on the `(A, D)` plane. -/
private theorem pfaffianBilinear_bilinear (Ω A D : Mat)
    (x₀ y₀ x₁ y₁ : ℝ) :
    pfaffianBilinear (skewForm Ω (x₀ • A + y₀ • D))
      (skewForm Ω (x₁ • A + y₁ • D)) =
      x₀ * x₁ * pfaffian4 (skewForm Ω A) +
      (x₀ * y₁ + x₁ * y₀) * pfaffianBilinear (skewForm Ω A) (skewForm Ω D) +
      y₀ * y₁ * pfaffian4 (skewForm Ω D) := by
  rw [skewForm_linear, skewForm_linear]
  simp [pfaffian, pfaffianBilinear]
  ring

/-- The polarized Pfaffian vanishes when the first argument's skewForm is zero. -/
private theorem pfaffianBilinear_zero_left (Ω D : Mat) :
    pfaffianBilinear (skewForm Ω (0 : Mat)) (skewForm Ω D) = 0 := by
  simp [skewForm, pfaffianBilinear]

/-- If `Δ_M(Ω) = B² − Q_A Q_D > 0`, there exist root directions
`(x₀, y₀)` and `(x₁, y₁)` with `x₀ y₁ − x₁ y₀ ≠ 0` such that
`pfaffian4(S_Ω(x₀ A + y₀ D)) = 0` and `B(S_Ω(x₀ A + y₀ D),
S_Ω(x₁ A + y₁ D)) ≠ 0`. -/
private theorem exists_pfaffian_root_of_discriminant_pos (Ω A D : Mat)
    (hΔ : 0 < pencilPfaffianDiscriminant Ω A D) :
    ∃ x₀ y₀ x₁ y₁ : ℝ,
      x₀ * y₁ - x₁ * y₀ ≠ 0 ∧
      pfaffian4 (skewForm Ω (x₀ • A + y₀ • D)) = 0 ∧
      pfaffianBilinear (skewForm Ω (x₀ • A + y₀ • D))
        (skewForm Ω (x₁ • A + y₁ • D)) ≠ 0 := by
  let QA := pfaffian4 (skewForm Ω A)
  let QD := pfaffian4 (skewForm Ω D)
  let B := pfaffianBilinear (skewForm Ω A) (skewForm Ω D)
  have hΔ' : 0 < B ^ 2 - QA * QD := hΔ
  by_cases hQA : QA = 0
  · refine ⟨1, 0, 0, 1, by norm_num, ?_, ?_⟩
    · have : (1 : ℝ) • A + (0 : ℝ) • D = A := by simp
      rw [this]; exact hQA
    · have h1 : (1 : ℝ) • A + (0 : ℝ) • D = A := by simp
      have h2 : (0 : ℝ) • A + (1 : ℝ) • D = D := by simp
      rw [h1, h2]
      intro hB0
      have hB : B = 0 := hB0
      rw [hB, hQA] at hΔ'; norm_num at hΔ'
  · have hδ_pos : 0 < Real.sqrt (B ^ 2 - QA * QD) :=
      Real.sqrt_pos.mpr hΔ'
    have hδ_sq : Real.sqrt (B ^ 2 - QA * QD) ^ 2 = B ^ 2 - QA * QD :=
      Real.sq_sqrt hΔ'.le
    refine ⟨-B + Real.sqrt (B ^ 2 - QA * QD), QA, 1, 0,
      by simpa using hQA, ?_, ?_⟩
    · rw [pfaffian4_quadratic]; linear_combination QA * hδ_sq
    · rw [pfaffianBilinear_bilinear]
      have heq :
          (-B + Real.sqrt (B ^ 2 - QA * QD)) * 1 * QA +
          ((-B + Real.sqrt (B ^ 2 - QA * QD)) * 0 + 1 * QA) * B +
          QA * 0 * QD =
            Real.sqrt (B ^ 2 - QA * QD) * QA := by ring
      rw [heq]
      exact mul_ne_zero hδ_pos.ne' hQA

/-- A Pfaffian simple root at `(x₀, y₀)` forces `(x₀, y₀) ≠ (0, 0)`:
the nonvanishing of the bilinear form is impossible if the direction
is zero. -/
private theorem root_direction_ne_zero (Ω A D : Mat)
    (x₀ y₀ x₁ y₁ : ℝ)
    (hB : pfaffianBilinear (skewForm Ω (x₀ • A + y₀ • D))
      (skewForm Ω (x₁ • A + y₁ • D)) ≠ 0) :
    x₀ ≠ 0 ∨ y₀ ≠ 0 := by
  by_contra! h
  apply hB
  simp only [h.1, h.2, zero_smul, zero_add]
  exact pfaffianBilinear_zero_left Ω _

/-! ### Part 4: R35 Theorem 2+ (Triple Transfer with Discriminant) -/

/-- **R35 Theorem 2+ (Triple Transfer with Pencil Root).**
If `M = spectralBlocks a b c d` is a simple `0R + 2C` slice with
`0 < b`, `0 < d`, `a ≠ c ∨ b ≠ d`, and there exist `Ω`, root
directions `(x₀, y₀)` and `(x₁, y₁)` with:

- `x₀ y₁ − x₁ y₀ ≠ 0` (the two directions span the pencil),
- `pfaffian4(S_Ω(x₀ A + y₀ D)) = 0` (simple root at `(x₀, y₀)`),
- `B(S_Ω(x₀ A + y₀ D), S_Ω(x₁ A + y₁ D)) ≠ 0` (simple root),
- `IsDivisionTriple M (x₀ A + y₀ D)` (the root direction is a
  division triple with `M`),

then `HasRankLe (![1, M, A, D]) 8`. Division of the **three-space**
`⟨1, M, x₀ A + y₀ D⟩` suffices — no invertibility assumption on the
complementary direction `x₁ A + y₁ D` is needed. -/
public theorem triple_transfer_of_simple_discriminant_pos
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat) (X Y Z T : ℝ)
    (x₀ y₀ x₁ y₁ : ℝ)
    (hdet_xy : x₀ * y₁ - x₁ * y₀ ≠ 0)
    (hpfA : pfaffian4 (skewForm (quadricOmega X Y Z T)
      (x₀ • A + y₀ • D)) = 0)
    (hB : pfaffianBilinear (skewForm (quadricOmega X Y Z T)
      (x₀ • A + y₀ • D))
      (skewForm (quadricOmega X Y Z T)
      (x₁ • A + y₁ • D)) ≠ 0)
    (hdiv : IsDivisionTriple (spectralBlocks a b c d)
      (x₀ • A + y₀ • D)) :
    HasRankLe (fun i : Fin 4 =>
      ![1, spectralBlocks a b c d, A, D] i) 8 :=
  slice_undo_AD (spectralBlocks a b c d) A D x₀ y₀ x₁ y₁ hdet_xy
    (triple_transfer_hasRankLe_eight a b c d hb hd hne
      (x₀ • A + y₀ • D) (x₁ • A + y₁ • D) hdiv X Y Z T hpfA hB)

/-- **Corollary of Theorem 2+.** If the pencil Pfaffian discriminant
`Δ_M(Ω) > 0` and the four-space is division, then `HasRankLe 8`.
The discriminant produces root directions automatically, and every
direction in `span(A, D)` is a division triple for a division
four-space. -/
public theorem hasRankLe_eight_of_discriminant_pos_division
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat) (X Y Z T : ℝ)
    (hΔ : 0 < pencilPfaffianDiscriminant (quadricOmega X Y Z T) A D)
    (hdiv : IsDivisionFourSpace (spectralBlocks a b c d) A D) :
    HasRankLe (fun i : Fin 4 =>
      ![1, spectralBlocks a b c d, A, D] i) 8 := by
  obtain ⟨x₀, y₀, x₁, y₁, hdet_xy, hpfA, hB⟩ :=
    exists_pfaffian_root_of_discriminant_pos _ A D hΔ
  have hxy_ne : x₀ ≠ 0 ∨ y₀ ≠ 0 := root_direction_ne_zero _ A D x₀ y₀ x₁ y₁ hB
  exact triple_transfer_of_simple_discriminant_pos a b c d hb hd hne A D
    X Y Z T x₀ y₀ x₁ y₁ hdet_xy hpfA hB
    (isDivisionTriple_of_divisionFourSpace_direction
      (spectralBlocks a b c d) A D hdiv x₀ y₀ hxy_ne)

/-! ### Part 5: R35 Theorem 3 (Finite Singular Locus — Conditional) -/

/-- **R35 Theorem 3 (Finite Singular Locus — Conditional).**
For a 4-dimensional real matrix space `V = ⟨1, M, A, D⟩` with
`M = spectralBlocks a b c d` a simple `0R + 2C` slice, the
real tensor rank is at most 8 if **either** of the following holds:

1. **(Discriminant-positive route):** There exist a symmetrizer
   `Ω = quadricOmega X Y Z T` and root directions `(x₀, y₀)`,
   `(x₁, y₁)` with `x₀ y₁ − x₁ y₀ ≠ 0`,
   `pfaffian4(S_Ω(x₀ A + y₀ D)) = 0`, `B(…)(…) ≠ 0`, and the root
   direction `x₀ A + y₀ D` forms a division triple with `M`.

2. **(Division-dichotomy route):** The full four-space
   `IsDivisionFourSpace M A D` is division. This covers both the
   `Δ > 0` branch (every pencil direction is a division triple) and
   the `Δ ≤ 0` branch (`Q_{x A + y D} ≤ 0` on all of `Sym_M`,
   forcing commutation with `C₋(M)` via the Triple Lemma, and
   then `m2c_universal_rank_le_eight`).

In the R35 paper proof of the full Theorem 3, for a 4-space with
**finite** real singular locus `Z(ℝ)` whose determinant is not a
perfect square, one of these two alternatives is shown to hold at
every simple slice (Steps 1–5). The topology (connectivity,
density, emptiness of (P)-interior) is not formalized here. -/
public theorem finite_singular_locus_hasRankLe_eight
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat)
    (h : (∃ X Y Z T x₀ y₀ x₁ y₁ : ℝ,
            x₀ * y₁ - x₁ * y₀ ≠ 0 ∧
            pfaffian4 (skewForm (quadricOmega X Y Z T)
              (x₀ • A + y₀ • D)) = 0 ∧
            pfaffianBilinear
              (skewForm (quadricOmega X Y Z T) (x₀ • A + y₀ • D))
              (skewForm (quadricOmega X Y Z T) (x₁ • A + y₁ • D)) ≠ 0 ∧
            IsDivisionTriple (spectralBlocks a b c d)
              (x₀ • A + y₀ • D))
         ∨ IsDivisionFourSpace (spectralBlocks a b c d) A D) :
    HasRankLe (fun i : Fin 4 =>
      ![1, spectralBlocks a b c d, A, D] i) 8 := by
  rcases h with ⟨X, Y, Z, T, x₀, y₀, x₁, y₁, hdet, hpf, hB, hdiv⟩ | hdiv4
  · exact triple_transfer_of_simple_discriminant_pos
      a b c d hb hd hne A D X Y Z T x₀ y₀ x₁ y₁ hdet hpf hB hdiv
  · exact simple_division_fourSpace_hasRankLe_eight a b c d hb hd hne A D hdiv4

/-! ### Part 6: Corollaries -/

/-- **Corollary 1:** When the four-space is division, the conditional
Theorem 3 is unconditionally satisfied (the second disjunct holds). -/
public theorem finite_singular_locus_hasRankLe_eight_of_divisionFourSpace
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat)
    (hdiv : IsDivisionFourSpace (spectralBlocks a b c d) A D) :
    HasRankLe (fun i : Fin 4 =>
      ![1, spectralBlocks a b c d, A, D] i) 8 :=
  finite_singular_locus_hasRankLe_eight a b c d hb hd hne A D (Or.inr hdiv)

/-- **Corollary 2:** When only the three-space `⟨1, M, A⟩` is division
and the Pfaffian at `A` itself vanishes with nonzero bilinear form against `D`,
the Triple Transfer directly applies (no basis change needed). -/
public theorem finite_singular_locus_hasRankLe_eight_of_divisionTriple
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat) (X Y Z T : ℝ)
    (hpfA : pfaffian4 (skewForm (quadricOmega X Y Z T) A) = 0)
    (hB : pfaffianBilinear (skewForm (quadricOmega X Y Z T) A)
      (skewForm (quadricOmega X Y Z T) D) ≠ 0)
    (hdiv : IsDivisionTriple (spectralBlocks a b c d) A) :
    HasRankLe (fun i : Fin 4 =>
      ![1, spectralBlocks a b c d, A, D] i) 8 :=
  triple_transfer_hasRankLe_eight a b c d hb hd hne A D hdiv X Y Z T hpfA hB

/-- **Corollary 3:** The discriminant-positive route with an explicit
positive-discriminant witness, when the four-space is division.
Combines root extraction, division-triple extraction, and triple
transfer in one shot. -/
public theorem finite_singular_locus_hasRankLe_eight_of_discriminant_pos
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat) (X Y Z T : ℝ)
    (hΔ : 0 < pencilPfaffianDiscriminant (quadricOmega X Y Z T) A D)
    (hdiv : IsDivisionFourSpace (spectralBlocks a b c d) A D) :
    HasRankLe (fun i : Fin 4 =>
      ![1, spectralBlocks a b c d, A, D] i) 8 :=
  hasRankLe_eight_of_discriminant_pos_division a b c d hb hd hne A D
    X Y Z T hΔ hdiv

/-- **Corollary 4:** When the discriminant is nonpositive everywhere and
the four-space is division, rank ≤ 8. This is the `C₋`-commutation
route: `Δ ≤ 0` forces `Q ≤ 0` (Corollary 6), which forces
commutation with `C₋(M)` (Lemma 7), and then `m2c` applies. -/
public theorem finite_singular_locus_hasRankLe_eight_of_delta_nonpos
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat)
    (hdiv : IsDivisionFourSpace (spectralBlocks a b c d) A D)
    (_hΔ : ∀ X Y Z T : ℝ,
      pencilPfaffianDiscriminant (quadricOmega X Y Z T) A D ≤ 0) :
    HasRankLe (fun i : Fin 4 =>
      ![1, spectralBlocks a b c d, A, D] i) 8 :=
  simple_division_fourSpace_hasRankLe_eight a b c d hb hd hne A D hdiv

/-- The second pencil direction `D` also forms a division triple with `M`
in a division four-space (the symmetric counterpart of
`isDivisionTriple_of_divisionFourSpace`). -/
public theorem isDivisionTriple_D_of_divisionFourSpace (M A D : Mat)
    (hdiv : IsDivisionFourSpace M A D) :
    IsDivisionTriple M D := by
  intro r s t hne3
  have hcomb : r • (1 : Mat) + s • M + t • D =
      r • (1 : Mat) + s • M + (0 : ℝ) • A + t • D := by simp
  rw [hcomb]; apply hdiv
  rcases hne3 with hr | hs | ht
  · exact Or.inl hr
  · exact Or.inr (Or.inl hs)
  · exact Or.inr (Or.inr (Or.inr ht))

/-- A division four-space is symmetric in its two pencil directions:
swapping `A` and `D` preserves the division property. -/
public theorem isDivisionFourSpace_swap (M A D : Mat)
    (hdiv : IsDivisionFourSpace M A D) :
    IsDivisionFourSpace M D A := by
  intro r s t u hne4
  have hcomb :
      r • (1 : Mat) + s • M + t • D + u • A =
        r • (1 : Mat) + s • M + u • A + t • D := by module
  rw [hcomb]; apply hdiv
  rcases hne4 with h | h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inr h))
  · exact Or.inr (Or.inr (Or.inl h))

/-! ### Part 7: Axiom Verification -/

end Maxrank444.Real.Div443
