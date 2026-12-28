module

public import Maxrank444.Real.RealC3NullToAbsorptionComplete
public import Maxrank444.Real.DivisionComplexAndTorusC3
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

/-!
# Universal Simple-Root Möbius Rank-8 Theorem

Proves the universal simple-root Möbius rank-8 reduction for simple-spectrum
real division 4-spaces `⟨1, M, A, D⟩` (`M = spectralBlocks a b c d`,
`0 < b`, `0 < d`, `a ≠ c ∨ b ≠ d`):

1. **5-point nonvanishing of `U_Ω` on `C(M, Ω)(ℝ)`**
   (`exists_real_null_uFactor_ne_zero_of_skew_ne_zero`): for every nonsingular
   symmetrizer `Ω = quadricOmega X Y Z T` (`0 < X^2 + Y^2`, `0 < Z^2 + T^2`)
   and every nonzero skew matrix `S`, there exists a real cyclic null vector
   `w ∈ C(M, Ω)(ℝ)` with `uFactor M Ω w (volumeDual S *ᵥ (Ω *ᵥ w)) ≠ 0`.
2. **Möbius slice-change covariance (PASS 0–9)**: exact covariance of `N = c_m M + d_m`,
   `M' = (a_m M + b_m) N⁻¹`, `Ω' = Ω N⁻¹`, `A' = A N⁻¹`, `D' = D N⁻¹`,
   `skewForm`, `pfaffian4`, `pfaffianBilinear`, `uFactor`, `divisionCoefficients · · · 3`,
   and `IsDivisionFourSpace`.
3. **Universal Simple-Root Rank-8 Theorem**
   (`hasRankLe_eight_of_simple_division_discriminant_pos`): any symmetrizer
   `Ω = quadricOmega X Y Z T` with positive pencil Pfaffian discriminant
   `Δ_M(Ω) = B_{A,D}(Ω)^2 - Q_A(Ω) Q_D(Ω) > 0` yields `HasRankLe ![1, M, A, D] 8`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix

/-- A four-slice real division space normalized at the identity slice. -/
def IsDivisionFourSpace (M A D : Mat) : Prop :=
  ∀ r s t u : ℝ, (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0 ∨ u ≠ 0) →
    (r • (1 : Mat) + s • M + t • A + u • D).det ≠ 0

/-- Polarized symmetric bilinear form of `pfaffian4`, normalized so that
`pfaffian4 (x • S₁ + y • S₂) = x^2 * pfaffian4 S₁ + 2 * x * y * pfaffianBilinear S₁ S₂ + y^2 * pfaffian4 S₂`. -/
def pfaffianBilinear (S₁ S₂ : Mat) : ℝ :=
  (S₁ 0 1 * S₂ 2 3 + S₂ 0 1 * S₁ 2 3 -
   S₁ 0 2 * S₂ 1 3 - S₂ 0 2 * S₁ 1 3 +
   S₁ 0 3 * S₂ 1 2 + S₂ 0 3 * S₁ 1 2) / 2

/-- Discriminant `Δ_M(Ω) = B_{A,D}(Ω)^2 - Q_A(Ω) Q_D(Ω)` of the Pfaffian pencil
`x ↦ pfaffian4 (skewForm Ω (x₀ • A + x₁ • D))`. -/
def pencilPfaffianDiscriminant (Ω A D : Mat) : ℝ :=
  pfaffianBilinear (skewForm Ω A) (skewForm Ω D) ^ 2 -
    pfaffian4 (skewForm Ω A) * pfaffian4 (skewForm Ω D)

/-! ### Part 1: Elementary 5-point nonvanishing of `uFactor` on `C(M, Ω)(ℝ)` -/

private theorem exists_real_complex_sqrt (X Y : ℝ) :
    ∃ u v : ℝ, u ^ 2 - v ^ 2 = X ∧ 2 * u * v = Y ∧
      u ^ 2 + v ^ 2 = Real.sqrt (X ^ 2 + Y ^ 2) := by
  let r := Real.sqrt (X ^ 2 + Y ^ 2)
  have hr_sq : r ^ 2 = X ^ 2 + Y ^ 2 := Real.sq_sqrt (by positivity)
  have hr_nonneg : 0 ≤ r := Real.sqrt_nonneg _
  have hX_le : |X| ≤ r := by
    have h1 : |X| ^ 2 ≤ r ^ 2 := by rw [sq_abs, hr_sq]; nlinarith [sq_nonneg Y]
    nlinarith [abs_nonneg X]
  have hpos1 : 0 ≤ (r + X) / 2 := by linarith [neg_abs_le X]
  have hpos2 : 0 ≤ (r - X) / 2 := by linarith [le_abs_self X]
  let u := Real.sqrt ((r + X) / 2)
  let sgn : ℝ := if 0 ≤ Y then 1 else -1
  let v := sgn * Real.sqrt ((r - X) / 2)
  have hsgn_sq : sgn ^ 2 = 1 := by dsimp [sgn]; split_ifs <;> norm_num
  have hu_sq : u ^ 2 = (r + X) / 2 := Real.sq_sqrt hpos1
  have hv_sq : v ^ 2 = (r - X) / 2 := by
    dsimp [v]; rw [mul_pow, hsgn_sq, one_mul, Real.sq_sqrt hpos2]
  refine ⟨u, v, by linarith, ?_, by linarith⟩
  have hprod : 2 * u * v = sgn * Real.sqrt (Y ^ 2) := by
    dsimp [u, v]
    have hmul : Real.sqrt ((r + X) / 2) * Real.sqrt ((r - X) / 2) =
        Real.sqrt (((r + X) / 2) * ((r - X) / 2)) := (Real.sqrt_mul hpos1 _).symm
    have heq : ((r + X) / 2) * ((r - X) / 2) = (Y / 2) ^ 2 := by
      linear_combination hr_sq / 4
    have hsq2 : 2 * Real.sqrt ((Y / 2) ^ 2) = Real.sqrt (Y ^ 2) := by
      rw [Real.sqrt_sq_eq_abs, Real.sqrt_sq_eq_abs, abs_div,
        abs_of_pos (by norm_num : (0 : ℝ) < 2)]
      ring
    calc
      2 * Real.sqrt ((r + X) / 2) * (sgn * Real.sqrt ((r - X) / 2))
          = sgn * (2 * (Real.sqrt ((r + X) / 2) * Real.sqrt ((r - X) / 2))) := by ring
      _ = sgn * (2 * Real.sqrt ((Y / 2) ^ 2)) := by rw [hmul, heq]
      _ = sgn * Real.sqrt (Y ^ 2) := by rw [hsq2]
  rw [hprod, Real.sqrt_sq_eq_abs]
  dsimp [sgn]
  split_ifs with hY
  · rw [one_mul, abs_of_nonneg hY]
  · rw [abs_of_neg (not_le.mp hY)]; ring

private theorem uFactor_diag_formula (a b c d : ℝ) (S : Mat) (u₀ u₁ v₀ v₁ : ℝ) :
    uFactor (spectralBlocks a b c d) (quadricOmega 1 0 1 0) ![u₀, u₁, v₀, v₁]
      (volumeDual S *ᵥ (quadricOmega 1 0 1 0 *ᵥ ![u₀, u₁, v₀, v₁])) =
      (b * S 2 3 * (u₀ ^ 2 + u₁ ^ 2) + d * S 0 1 * (v₀ ^ 2 + v₁ ^ 2)) +
      (u₀ * v₀ * (-a * S 1 3 - b * S 0 3 + c * S 1 3 + d * S 1 2) +
       u₀ * v₁ * (-a * S 1 2 - b * S 0 2 + c * S 1 2 - d * S 1 3) +
       u₁ * v₀ * (-a * S 0 3 + b * S 1 3 + c * S 0 3 + d * S 0 2) +
       u₁ * v₁ * (-a * S 0 2 + b * S 1 2 + c * S 0 2 - d * S 0 3)) := by
  simp [uFactor, spectralBlocks, quadricOmega, volumeDual,
    Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  ring

private theorem diag_null_iff (a b c d u₀ u₁ v₀ v₁ : ℝ) (hd : d ≠ 0) :
    ((quadricOmega 1 0 1 0 *ᵥ ![u₀, u₁, v₀, v₁]) ⬝ᵥ ![u₀, u₁, v₀, v₁] = 0 ∧
     (quadricOmega 1 0 1 0 *ᵥ ![u₀, u₁, v₀, v₁]) ⬝ᵥ
       (spectralBlocks a b c d *ᵥ ![u₀, u₁, v₀, v₁]) = 0) ↔
    (v₀ ^ 2 - v₁ ^ 2 = -(u₀ ^ 2 - u₁ ^ 2) ∧
     2 * v₀ * v₁ = ((a - c) / d) * (u₀ ^ 2 - u₁ ^ 2) - 2 * (b / d) * u₀ * u₁) := by
  simp [quadricOmega, spectralBlocks, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  constructor
  · rintro ⟨h0, h1⟩
    refine ⟨by linear_combination h0, ?_⟩
    field_simp [hd]
    linear_combination c * h0 - h1
  · rintro ⟨h0, h1⟩
    field_simp [hd] at h1
    exact ⟨by linear_combination h0, by linear_combination c * h0 - h1⟩

private theorem exists_real_null_uFactor_ne_zero_diag (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (S : Mat) (hS : S.transpose = -S) (hSne : S ≠ 0) :
    ∃ w : Vec,
      0 < w 0 ^ 2 + w 1 ^ 2 ∧
      0 < w 2 ^ 2 + w 3 ^ 2 ∧
      (quadricOmega 1 0 1 0 *ᵥ w) ⬝ᵥ w = 0 ∧
      (quadricOmega 1 0 1 0 *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0 ∧
      uFactor (spectralBlocks a b c d) (quadricOmega 1 0 1 0) w
        (volumeDual S *ᵥ (quadricOmega 1 0 1 0 *ᵥ w)) ≠ 0 := by
  by_contra! hall
  let p : ℝ := (a - c) / d
  let q : ℝ := b / d
  have hq_pos : 0 < q := div_pos hb hd
  let C00 : ℝ := -a * S 1 3 - b * S 0 3 + c * S 1 3 + d * S 1 2
  let C01 : ℝ := -a * S 1 2 - b * S 0 2 + c * S 1 2 - d * S 1 3
  let C10 : ℝ := -a * S 0 3 + b * S 1 3 + c * S 0 3 + d * S 0 2
  let C11 : ℝ := -a * S 0 2 + b * S 1 2 + c * S 0 2 - d * S 0 3
  have hsplit (u₀ u₁ v₀ v₁ : ℝ) (hu : 0 < u₀ ^ 2 + u₁ ^ 2) (hv : 0 < v₀ ^ 2 + v₁ ^ 2)
      (hv_diff : v₀ ^ 2 - v₁ ^ 2 = -(u₀ ^ 2 - u₁ ^ 2))
      (hv_prod : 2 * v₀ * v₁ = p * (u₀ ^ 2 - u₁ ^ 2) - 2 * q * u₀ * u₁) :
      (b * S 2 3 * (u₀ ^ 2 + u₁ ^ 2) + d * S 0 1 * (v₀ ^ 2 + v₁ ^ 2) = 0) ∧
      (u₀ * v₀ * C00 + u₀ * v₁ * C01 + u₁ * v₀ * C10 + u₁ * v₁ * C11 = 0) := by
    have hnull_pos := (diag_null_iff a b c d u₀ u₁ v₀ v₁ hd.ne').mpr ⟨hv_diff, hv_prod⟩
    have hnull_neg := (diag_null_iff a b c d u₀ u₁ (-v₀) (-v₁) hd.ne').mpr
      ⟨by linear_combination hv_diff, by linear_combination hv_prod⟩
    have hpos := hall ![u₀, u₁, v₀, v₁] (by simpa using hu) (by simpa using hv)
      hnull_pos.1 hnull_pos.2
    have hneg := hall ![u₀, u₁, -v₀, -v₁] (by simpa using hu) (by simpa using hv)
      hnull_neg.1 hnull_neg.2
    rw [uFactor_diag_formula] at hpos hneg
    exact ⟨by linear_combination (hpos + hneg) / 2, by linear_combination (hpos - hneg) / 2⟩
  -- Point 1: u = (1, 0) and Point 2: u = (0, 1)
  obtain ⟨v₀, v₁, hv1_diff, hv1_prod, hv1_sum⟩ := exists_real_complex_sqrt (-1) p
  have hv1_pos : 0 < v₀ ^ 2 + v₁ ^ 2 := by
    rw [hv1_sum]; exact Real.sqrt_pos.mpr (by positivity)
  have hp1 := hsplit 1 0 v₀ v₁ (by norm_num) hv1_pos
    (by linear_combination hv1_diff) (by linear_combination hv1_prod)
  have hp2 := hsplit 0 1 (-v₁) v₀ (by norm_num) (by linarith)
    (by linear_combination -hv1_diff) (by linear_combination -hv1_prod)
  -- Point 3: u = (1, 1), v = (√q, -√q) and Point 4: u = (1, -1), v = (√q, √q)
  let sq := Real.sqrt q
  have hsq_pos : 0 < sq := Real.sqrt_pos.mpr hq_pos
  have hsq_sq : sq ^ 2 = q := Real.sq_sqrt hq_pos.le
  have h2q : 0 < sq ^ 2 + (-sq) ^ 2 := by linarith
  have hp3 := hsplit 1 1 sq (-sq) (by norm_num) h2q (by ring) (by linear_combination -2 * hsq_sq)
  have hp4 := hsplit 1 (-1) sq sq (by norm_num) (by linarith)
    (by ring) (by linear_combination 2 * hsq_sq)
  -- Point 5: u = (2, 1)
  obtain ⟨y₀, y₁, hy_diff, hy_prod, hy_sum⟩ := exists_real_complex_sqrt (-3) (3 * p - 4 * q)
  have hy_pos : 0 < y₀ ^ 2 + y₁ ^ 2 := by
    rw [hy_sum]; exact Real.sqrt_pos.mpr (by positivity)
  have hp5 := hsplit 2 1 y₀ y₁ (by norm_num) hy_pos
    (by linear_combination hy_diff) (by linear_combination hy_prod)
  -- Even part: deduce S 0 1 = 0 and S 2 3 = 0
  have he1 : b * S 2 3 + d * S 0 1 * (v₀ ^ 2 + v₁ ^ 2) = 0 := by linear_combination hp1.1
  have he3 : b * S 2 3 + d * S 0 1 * q = 0 := by
    linear_combination hp3.1 / 2 - d * S 0 1 * hsq_sq
  have he5 : 5 * (b * S 2 3) + d * S 0 1 * (y₀ ^ 2 + y₁ ^ 2) = 0 := by linear_combination hp5.1
  have hS01 : S 0 1 = 0 := by
    by_contra hne01
    have hrv : v₀ ^ 2 + v₁ ^ 2 = q := by
      have : d * S 0 1 * ((v₀ ^ 2 + v₁ ^ 2) - q) = 0 := by linear_combination he1 - he3
      exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left (mul_ne_zero hd.ne' hne01))
    have hry : y₀ ^ 2 + y₁ ^ 2 = 5 * q := by
      have : d * S 0 1 * ((y₀ ^ 2 + y₁ ^ 2) - 5 * q) = 0 := by linear_combination he5 - 5 * he3
      exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left (mul_ne_zero hd.ne' hne01))
    have hsq1 : q ^ 2 = 1 + p ^ 2 := by
      rw [← hrv, hv1_sum, Real.sq_sqrt (by positivity)]; ring
    have hsq5 : (5 * q) ^ 2 = 9 + (3 * p - 4 * q) ^ 2 := by
      rw [← hry, hy_sum, Real.sq_sqrt (by positivity)]; ring
    have hpq0 : p * q = 0 := by linear_combination (hsq5 - 9 * hsq1) / 24
    have hp0 : p = 0 := (mul_eq_zero.mp hpq0).resolve_right hq_pos.ne'
    have hq1 : q = 1 := by
      have hqsq : (q - 1) * (q + 1) = 0 := by rw [hp0] at hsq1; linear_combination hsq1
      exact sub_eq_zero.mp ((mul_eq_zero.mp hqsq).resolve_right (by linarith))
    have hac : a = c := sub_eq_zero.mp ((div_eq_zero_iff.mp hp0).resolve_right hd.ne')
    have hbd : b = d := (div_eq_one_iff_eq hd.ne').mp hq1
    rcases hne with h | h
    · exact h hac
    · exact h hbd
  have hS23 : S 2 3 = 0 := by
    have : b * S 2 3 = 0 := by rw [hS01] at he3; linear_combination he3
    exact (mul_eq_zero.mp this).resolve_left hb.ne'
  -- Odd part: deduce C00 = C01 = C10 = C11 = 0
  have ho3 : C00 - C01 + C10 - C11 = 0 :=
    (mul_eq_zero.mp (by linear_combination hp3.2 : sq * (C00 - C01 + C10 - C11) = 0)).resolve_left
      hsq_pos.ne'
  have ho4 : C00 + C01 - C10 - C11 = 0 :=
    (mul_eq_zero.mp (by linear_combination hp4.2 : sq * (C00 + C01 - C10 - C11) = 0)).resolve_left
      hsq_pos.ne'
  have hC11 : C11 = C00 := by linear_combination -(ho3 + ho4) / 2
  have hC10 : C10 = C01 := by linear_combination (ho3 - ho4) / 2
  have ho1 : C00 * v₀ + C01 * v₁ = 0 := by linear_combination hp1.2
  have ho2 : -C01 * v₁ + C00 * v₀ = 0 := by
    have := hp2.2; rw [hC10, hC11] at this; linear_combination this
  have hv1_ne : v₁ ≠ 0 := by
    intro h; rw [h] at hv1_diff; linarith [sq_nonneg v₀]
  have hC01 : C01 = 0 :=
    (mul_eq_zero.mp (by linear_combination (ho1 - ho2) / 2 : C01 * v₁ = 0)).resolve_right hv1_ne
  have hC10_0 : C10 = 0 := by rw [hC10, hC01]
  have hC00 : C00 = 0 := by
    by_cases hac : a = c
    · have hp0 : p = 0 := by simp [p, hac]
      have hbd : b ≠ d := hne.resolve_left (not_not.mpr hac)
      have hq_ne : q ≠ 1 := fun h => hbd ((div_eq_one_iff_eq hd.ne').mp h)
      have ho5 : C00 * (2 * y₀ + y₁) = 0 := by
        have := hp5.2; rw [hC01, hC10_0, hC11] at this; linear_combination this
      have hy_lin_ne : 2 * y₀ + y₁ ≠ 0 := by
        intro hlin
        have hy1_eq : y₁ = -2 * y₀ := by linear_combination hlin
        rw [hy1_eq] at hy_diff hy_prod
        have hy0_sq : y₀ ^ 2 = 1 := by linear_combination -hy_diff / 3
        rw [hp0] at hy_prod
        exact hq_ne (by linear_combination hy_prod / 4 + hy0_sq)
      exact (mul_eq_zero.mp ho5).resolve_right hy_lin_ne
    · have hp_ne : p ≠ 0 := div_ne_zero (sub_ne_zero.mpr hac) hd.ne'
      have hv0_ne : v₀ ≠ 0 := fun h => hp_ne (by rw [h] at hv1_prod; linear_combination -hv1_prod)
      exact (mul_eq_zero.mp (by linear_combination (ho1 + ho2) / 2 : C00 * v₀ = 0)).resolve_right
        hv0_ne
  have hC11_0 : C11 = 0 := by rw [hC11, hC00]
  -- Invert the 4×4 linear map (S 0 2, S 0 3, S 1 2, S 1 3) ↦ (C00, C01, C10, C11)
  have hdetL : ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) ≠ 0 := by
    have h1 : 0 < (a - c) ^ 2 + (b - d) ^ 2 := by
      rcases hne with h | h
      · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (sub_ne_zero.mpr h)) (sq_nonneg _)
      · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero (sub_ne_zero.mpr h))
    exact (mul_pos h1 (by positivity)).ne'
  have hS02 : S 0 2 = 0 := (mul_eq_zero.mp (by
    linear_combination
      (2 * b * d * (a - c)) * hC00 +
      (-b * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 - d ^ 2)) * hC01 +
      (d * (a ^ 2 - 2 * a * c - b ^ 2 + c ^ 2 + d ^ 2)) * hC10_0 +
      (-(a - c) * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 + d ^ 2)) * hC11_0 :
      ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) * S 0 2 = 0)).resolve_left hdetL
  have hS03 : S 0 3 = 0 := (mul_eq_zero.mp (by
    linear_combination
      (-b * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 - d ^ 2)) * hC00 +
      (-2 * b * d * (a - c)) * hC01 +
      (-(a - c) * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 + d ^ 2)) * hC10_0 +
      (-d * (a ^ 2 - 2 * a * c - b ^ 2 + c ^ 2 + d ^ 2)) * hC11_0 :
      ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) * S 0 3 = 0)).resolve_left hdetL
  have hS12 : S 1 2 = 0 := (mul_eq_zero.mp (by
    linear_combination
      (d * (a ^ 2 - 2 * a * c - b ^ 2 + c ^ 2 + d ^ 2)) * hC00 +
      (-(a - c) * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 + d ^ 2)) * hC01 +
      (-2 * b * d * (a - c)) * hC10_0 +
      (b * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 - d ^ 2)) * hC11_0 :
      ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) * S 1 2 = 0)).resolve_left hdetL
  have hS13 : S 1 3 = 0 := (mul_eq_zero.mp (by
    linear_combination
      (-(a - c) * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 + d ^ 2)) * hC00 +
      (-d * (a ^ 2 - 2 * a * c - b ^ 2 + c ^ 2 + d ^ 2)) * hC01 +
      (b * (a ^ 2 - 2 * a * c + b ^ 2 + c ^ 2 - d ^ 2)) * hC10_0 +
      (2 * b * d * (a - c)) * hC11_0 :
      ((a - c) ^ 2 + (b - d) ^ 2) * ((a - c) ^ 2 + (b + d) ^ 2) * S 1 3 = 0)).resolve_left hdetL
  have hs (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
  have hdiag (i : Fin 4) : S i i = 0 := by linarith [hs i i]
  apply hSne
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [hdiag, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3,
      hS01, hS02, hS03, hS12, hS13, hS23]

private theorem spectralBlocks_det (α β γ δ : ℝ) :
    (spectralBlocks α β γ δ).det = (α ^ 2 + β ^ 2) * (γ ^ 2 + δ ^ 2) := by
  rw [Matrix.det_succ_row_zero]
  simp [spectralBlocks, Fin.sum_univ_succ, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove]
  ring

private theorem spectralBlocks_comm (a b c d α β γ δ : ℝ) :
    spectralBlocks a b c d * spectralBlocks α β γ δ =
      spectralBlocks α β γ δ * spectralBlocks a b c d := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

/-- Step 1 (Elementary 5-point nonvanishing of `U_Ω` on `C(M, Ω)(ℝ)`):
for any simple spectral block matrix `M`, any nonsingular block symmetrizer
`Ω = quadricOmega X Y Z T`, and any nonzero skew matrix `S`, there exists a real
cyclic null vector `w ∈ C(M, Ω)(ℝ)` with `uFactor M Ω w (volumeDual S *ᵥ (Ω *ᵥ w)) ≠ 0`. -/
public theorem exists_real_null_uFactor_ne_zero_of_skew_ne_zero
    (a b c d X Y Z T : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (hXY : 0 < X ^ 2 + Y ^ 2) (hZT : 0 < Z ^ 2 + T ^ 2)
    (S : Mat) (hS : S.transpose = -S) (hSne : S ≠ 0) :
    ∃ w : Vec,
      0 < w 0 ^ 2 + w 1 ^ 2 ∧
      0 < w 2 ^ 2 + w 3 ^ 2 ∧
      (quadricOmega X Y Z T *ᵥ w) ⬝ᵥ w = 0 ∧
      (quadricOmega X Y Z T *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0 ∧
      uFactor (spectralBlocks a b c d) (quadricOmega X Y Z T) w
        (volumeDual S *ᵥ (quadricOmega X Y Z T *ᵥ w)) ≠ 0 := by
  let M := spectralBlocks a b c d
  let Ω := quadricOmega X Y Z T
  let Ω₀ := quadricOmega 1 0 1 0
  let r₁ := Real.sqrt (X ^ 2 + Y ^ 2)
  let r₂ := Real.sqrt (Z ^ 2 + T ^ 2)
  have hr₁_pos : 0 < r₁ := Real.sqrt_pos.mpr hXY
  have hr₂_pos : 0 < r₂ := Real.sqrt_pos.mpr hZT
  have hr₁_sq : r₁ ^ 2 = X ^ 2 + Y ^ 2 := Real.sq_sqrt hXY.le
  have hr₂_sq : r₂ ^ 2 = Z ^ 2 + T ^ 2 := Real.sq_sqrt hZT.le
  obtain ⟨u₁, v₁, huv₁_diff, huv₁_prod, huv₁_sum⟩ := exists_real_complex_sqrt X Y
  obtain ⟨u₂, v₂, huv₂_diff, huv₂_prod, huv₂_sum⟩ := exists_real_complex_sqrt Z T
  let α₁ := u₁ / r₁
  let β₁ := v₁ / r₁
  let α₂ := u₂ / r₂
  let β₂ := v₂ / r₂
  let G := spectralBlocks α₁ β₁ α₂ β₂
  have hαβ₁ : α₁ ^ 2 + β₁ ^ 2 = 1 / r₁ := by
    dsimp [α₁, β₁]; field_simp [hr₁_pos.ne']; linarith [huv₁_sum]
  have hαβ₂ : α₂ ^ 2 + β₂ ^ 2 = 1 / r₂ := by
    dsimp [α₂, β₂]; field_simp [hr₂_pos.ne']; linarith [huv₂_sum]
  have hGdet_pos : 0 < G.det := by rw [spectralBlocks_det, hαβ₁, hαβ₂]; positivity
  have hGdet : G.det ≠ 0 := hGdet_pos.ne'
  have hGM : M * G = G * M := spectralBlocks_comm a b c d α₁ β₁ α₂ β₂
  have h1_xx : (α₁ ^ 2 - β₁ ^ 2) * X + 2 * α₁ * β₁ * Y = 1 := by
    dsimp only [α₁, β₁]; field_simp [hr₁_pos.ne']
    linear_combination X * huv₁_diff + Y * huv₁_prod - hr₁_sq
  have h1_xy : -2 * α₁ * β₁ * X + (α₁ ^ 2 - β₁ ^ 2) * Y = 0 := by
    dsimp only [α₁, β₁]; field_simp [hr₁_pos.ne']
    linear_combination Y * huv₁_diff - X * huv₁_prod
  have h2_zz : (α₂ ^ 2 - β₂ ^ 2) * Z + 2 * α₂ * β₂ * T = 1 := by
    dsimp only [α₂, β₂]; field_simp [hr₂_pos.ne']
    linear_combination Z * huv₂_diff + T * huv₂_prod - hr₂_sq
  have h2_zt : -2 * α₂ * β₂ * Z + (α₂ ^ 2 - β₂ ^ 2) * T = 0 := by
    dsimp only [α₂, β₂]; field_simp [hr₂_pos.ne']
    linear_combination T * huv₂_diff - Z * huv₂_prod
  have hGΩ : G.transpose * Ω * G = Ω₀ := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [G, Ω, Ω₀, spectralBlocks, quadricOmega, Matrix.mul_apply, Fin.sum_univ_four] <;>
      first | linear_combination h1_xx | linear_combination -h1_xx
            | linear_combination h1_xy | linear_combination h2_zz
            | linear_combination -h2_zz | linear_combination h2_zt
  let S₀ := G.transpose * S * G
  have hS₀_skew : S₀.transpose = -S₀ := by
    simp [S₀, Matrix.transpose_mul, hS, Matrix.mul_assoc]
  have hS₀_ne : S₀ ≠ 0 := by
    intro h0
    apply hSne
    have hGt : G.transpose.det ≠ 0 := by simpa using hGdet
    have h1 := congrArg (fun B => (G.transpose)⁻¹ * B * G⁻¹) h0
    simp only [S₀, Matrix.mul_zero, Matrix.zero_mul, Matrix.mul_assoc,
      Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hGdet), Matrix.mul_one] at h1
    rw [← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hGt),
      Matrix.one_mul] at h1
    exact h1
  obtain ⟨w₀, hw₀_1, hw₀_2, hnull₀, hnull₁, hU₀⟩ :=
    exists_real_null_uFactor_ne_zero_diag a b c d hb hd hne S₀ hS₀_skew hS₀_ne
  let w := G *ᵥ w₀
  refine ⟨w, ?_, ?_, ?_, ?_, ?_⟩
  · have hnorm1 : w 0 ^ 2 + w 1 ^ 2 = (α₁ ^ 2 + β₁ ^ 2) * (w₀ 0 ^ 2 + w₀ 1 ^ 2) := by
      simp [w, G, spectralBlocks, dotProduct, Fin.sum_univ_four]; ring
    rw [hnorm1, hαβ₁]; exact mul_pos (div_pos one_pos hr₁_pos) hw₀_1
  · have hnorm2 : w 2 ^ 2 + w 3 ^ 2 = (α₂ ^ 2 + β₂ ^ 2) * (w₀ 2 ^ 2 + w₀ 3 ^ 2) := by
      simp [w, G, spectralBlocks, dotProduct, Fin.sum_univ_four]; ring
    rw [hnorm2, hαβ₂]; exact mul_pos (div_pos one_pos hr₂_pos) hw₀_2
  · calc
      (Ω *ᵥ w) ⬝ᵥ w = ((Ω *ᵥ (G *ᵥ w₀)) ᵥ* G) ⬝ᵥ w₀ := by
        rw [Matrix.dotProduct_mulVec]
      _ = (G.transpose *ᵥ (Ω *ᵥ (G *ᵥ w₀))) ⬝ᵥ w₀ := by
        rw [← Matrix.mulVec_transpose]
      _ = ((G.transpose * Ω * G) *ᵥ w₀) ⬝ᵥ w₀ := by
        simp only [Matrix.mulVec_mulVec, Matrix.mul_assoc]
      _ = 0 := by rw [hGΩ]; exact hnull₀
  · calc
      (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = (Ω *ᵥ (G *ᵥ w₀)) ⬝ᵥ (G *ᵥ (M *ᵥ w₀)) := by
        simp only [w, Matrix.mulVec_mulVec, hGM]
      _ = ((Ω *ᵥ (G *ᵥ w₀)) ᵥ* G) ⬝ᵥ (M *ᵥ w₀) := by
        rw [Matrix.dotProduct_mulVec]
      _ = (G.transpose *ᵥ (Ω *ᵥ (G *ᵥ w₀))) ⬝ᵥ (M *ᵥ w₀) := by
        rw [← Matrix.mulVec_transpose]
      _ = ((G.transpose * Ω * G) *ᵥ w₀) ⬝ᵥ (M *ᵥ w₀) := by
        simp only [Matrix.mulVec_mulVec, Matrix.mul_assoc]
      _ = 0 := by rw [hGΩ]; exact hnull₁
  · have hΩM : Ω * M = M.transpose * Ω := (quadricOmega_symmetrizes a b c d X Y Z T).2
    have hΩ₀M : Ω₀ * M = M.transpose * Ω₀ := (quadricOmega_symmetrizes a b c d 1 0 1 0).2
    have hu_rew (Ω₁ S₁ : Mat) (hM₁ : Ω₁ * M = M.transpose * Ω₁) (v : Vec) :
        uFactor M Ω₁ v (volumeDual S₁ *ᵥ (Ω₁ *ᵥ v)) =
          (Ω₁ *ᵥ (M *ᵥ v)) ⬝ᵥ (volumeDual S₁ *ᵥ (Ω₁ *ᵥ v)) := by
      rw [uFactor, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose,
        Matrix.mulVec_mulVec, ← hM₁, ← Matrix.mulVec_mulVec]
    have hg : G.transpose *ᵥ (Ω *ᵥ w) = Ω₀ *ᵥ w₀ := by
      simp only [w, Matrix.mulVec_mulVec, ← Matrix.mul_assoc, hGΩ]
    have hh : G.transpose *ᵥ (Ω *ᵥ (M *ᵥ w)) = Ω₀ *ᵥ (M *ᵥ w₀) := by
      have : Ω *ᵥ (M *ᵥ w) = Ω *ᵥ (G *ᵥ (M *ᵥ w₀)) := by
        simp only [w, Matrix.mulVec_mulVec, hGM]
      rw [this]; simp only [Matrix.mulVec_mulVec, ← Matrix.mul_assoc, hGΩ]
    have hcong := volumeDual_congruence G S (Ω *ᵥ (M *ᵥ w)) (Ω *ᵥ w) hS
    rw [hh, hg] at hcong
    rw [hu_rew Ω₀ S₀ hΩ₀M w₀] at hU₀
    rw [hu_rew Ω S hΩM w]
    intro hzero
    rw [hzero, mul_zero] at hcong
    exact hU₀ hcong

/-! ### Part 2: Möbius slice-change covariance (PASS 0–9) -/

private def mobiusDenom (a b c_m d_m : ℝ) : ℝ :=
  (c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2

private theorem mobiusDenom_pos (a b c_m d_m : ℝ) (hb : 0 < b)
    (hcd : c_m ≠ 0 ∨ d_m ≠ 0) : 0 < mobiusDenom a b c_m d_m := by
  unfold mobiusDenom
  rcases hcd with hc | hd
  · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos (sq_pos_of_ne_zero hc) (sq_pos_of_pos hb))
  · by_cases hc : c_m = 0
    · simp only [hc, zero_mul, zero_add, zero_pow two_ne_zero, add_zero]
      exact sq_pos_of_ne_zero hd
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos (sq_pos_of_ne_zero hc) (sq_pos_of_pos hb))

private theorem inv_symmetrizes (Ω N : Mat) (hNdet : N.det ≠ 0)
    (hNΩ : N.transpose * Ω = Ω * N) : Ω * N⁻¹ = N⁻¹.transpose * Ω := by
  have hNt : N.transpose.det ≠ 0 := by simpa using hNdet
  have hmulN : N * N⁻¹ = 1 := Matrix.mul_nonsing_inv N (isUnit_iff_ne_zero.mpr hNdet)
  have hmulNt : N⁻¹.transpose * N.transpose = 1 := by
    rw [Matrix.transpose_nonsing_inv N]
    exact Matrix.nonsing_inv_mul N.transpose (isUnit_iff_ne_zero.mpr hNt)
  calc
    Ω * N⁻¹ = 1 * (Ω * N⁻¹) := (Matrix.one_mul _).symm
    _ = (N⁻¹.transpose * N.transpose) * (Ω * N⁻¹) := by rw [hmulNt]
    _ = N⁻¹.transpose * (N.transpose * Ω) * N⁻¹ := by simp only [Matrix.mul_assoc]
    _ = N⁻¹.transpose * (Ω * N) * N⁻¹ := by rw [hNΩ]
    _ = N⁻¹.transpose * Ω * (N * N⁻¹) := by simp only [Matrix.mul_assoc]
    _ = N⁻¹.transpose * Ω := by rw [hmulN, Matrix.mul_one]

private theorem mobius_comm_linear (M : Mat) (a_m b_m c_m d_m : ℝ) :
    (c_m • M + d_m • 1) * (a_m • M + b_m • 1) =
      (a_m • M + b_m • 1) * (c_m • M + d_m • 1) := by
  simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
    Matrix.one_mul, Matrix.mul_one]
  ext i j
  simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  ring

private theorem mobius_comm_inv (M : Mat) (a_m b_m c_m d_m : ℝ)
    (hNdet : (c_m • M + d_m • 1).det ≠ 0) :
    (c_m • M + d_m • 1)⁻¹ * (a_m • M + b_m • 1) =
      (a_m • M + b_m • 1) * (c_m • M + d_m • 1)⁻¹ := by
  let N := c_m • M + d_m • 1
  have hmul : N * N⁻¹ = 1 := Matrix.mul_nonsing_inv N (isUnit_iff_ne_zero.mpr hNdet)
  have hinv : N⁻¹ * N = 1 := Matrix.nonsing_inv_mul N (isUnit_iff_ne_zero.mpr hNdet)
  calc
    N⁻¹ * (a_m • M + b_m • 1)
        = N⁻¹ * (a_m • M + b_m • 1) * (N * N⁻¹) := by rw [hmul, Matrix.mul_one]
    _ = N⁻¹ * ((a_m • M + b_m • 1) * N) * N⁻¹ := by simp only [Matrix.mul_assoc]
    _ = N⁻¹ * (N * (a_m • M + b_m • 1)) * N⁻¹ := by rw [mobius_comm_linear]
    _ = (N⁻¹ * N) * (a_m • M + b_m • 1) * N⁻¹ := by simp only [Matrix.mul_assoc]
    _ = (a_m • M + b_m • 1) * N⁻¹ := by rw [hinv, Matrix.one_mul]

/-- PASS 0: explicit determinant and inverse of `N = c_m • M + d_m • 1`. -/
public theorem mobiusN_det_and_inv (a b c d c_m d_m : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hcd : c_m ≠ 0 ∨ d_m ≠ 0) :
    let N := c_m • spectralBlocks a b c d + d_m • 1
    N.det = ((c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2) *
      ((c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2) ∧
    0 < N.det ∧
    N⁻¹ = spectralBlocks
      ((c_m * a + d_m) / ((c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2))
      (-(c_m * b) / ((c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2))
      ((c_m * c + d_m) / ((c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2))
      (-(c_m * d) / ((c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2)) := by
  have hn1 : 0 < mobiusDenom a b c_m d_m := mobiusDenom_pos a b c_m d_m hb hcd
  have hn2 : 0 < mobiusDenom c d c_m d_m := mobiusDenom_pos c d c_m d_m hd hcd
  have hNeq : c_m • spectralBlocks a b c d + d_m • 1 =
      spectralBlocks (c_m * a + d_m) (c_m * b) (c_m * c + d_m) (c_m * d) := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [spectralBlocks]
  have hdet : (c_m • spectralBlocks a b c d + d_m • 1).det =
      mobiusDenom a b c_m d_m * mobiusDenom c d c_m d_m := by
    rw [hNeq, spectralBlocks_det]; unfold mobiusDenom; ring
  dsimp only
  refine ⟨hdet, by rw [hdet]; exact mul_pos hn1 hn2, ?_⟩
  apply Matrix.inv_eq_right_inv
  rw [hNeq]
  have hn1' : (c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2 ≠ 0 := hn1.ne'
  have hn2' : (c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2 ≠ 0 := hn2.ne'
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four] <;>
    field_simp [hn1', hn2'] <;> ring

/-- PASS 1: `Ω' = Ω * N⁻¹` remains a nonsingular block symmetrizer in `Sym_M`. -/
public theorem mobius_omega_covariance (a b c d X Y Z T c_m d_m : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hcd : c_m ≠ 0 ∨ d_m ≠ 0)
    (hXY : 0 < X ^ 2 + Y ^ 2) (hZT : 0 < Z ^ 2 + T ^ 2) :
    let N := c_m • spectralBlocks a b c d + d_m • 1
    let n₁ := (c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2
    let n₂ := (c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2
    let X' := (X * (c_m * a + d_m) - Y * c_m * b) / n₁
    let Y' := (X * c_m * b + Y * (c_m * a + d_m)) / n₁
    let Z' := (Z * (c_m * c + d_m) - T * c_m * d) / n₂
    let T' := (Z * c_m * d + T * (c_m * c + d_m)) / n₂
    quadricOmega X Y Z T * N⁻¹ = quadricOmega X' Y' Z' T' ∧
      0 < X' ^ 2 + Y' ^ 2 ∧ 0 < Z' ^ 2 + T' ^ 2 := by
  have hn1 : 0 < (c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2 := mobiusDenom_pos a b c_m d_m hb hcd
  have hn2 : 0 < (c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2 := mobiusDenom_pos c d c_m d_m hd hcd
  have hinv := (mobiusN_det_and_inv a b c d c_m d_m hb hd hcd).2.2
  dsimp only
  rw [hinv]
  refine ⟨?_, ?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [quadricOmega, spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four] <;>
      field_simp [hn1.ne', hn2.ne'] <;> ring
  · have heq : ((X * (c_m * a + d_m) - Y * c_m * b) / ((c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2)) ^ 2 +
        ((X * c_m * b + Y * (c_m * a + d_m)) / ((c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2)) ^ 2 =
        (X ^ 2 + Y ^ 2) / ((c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2) := by
      field_simp [hn1.ne']; ring
    rw [heq]; exact div_pos hXY hn1
  · have heq : ((Z * (c_m * c + d_m) - T * c_m * d) / ((c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2)) ^ 2 +
        ((Z * c_m * d + T * (c_m * c + d_m)) / ((c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2)) ^ 2 =
        (Z ^ 2 + T ^ 2) / ((c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2) := by
      field_simp [hn2.ne']; ring
    rw [heq]; exact div_pos hZT hn2

/-- PASS 2: `M' = (a_m • M + b_m • 1) * N⁻¹` stays in simple positive-frequency normal form. -/
public theorem mobius_M_covariance (a b c d a_m b_m c_m d_m : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (hdet : a_m * d_m - b_m * c_m = 1) :
    let M := spectralBlocks a b c d
    let N := c_m • M + d_m • 1
    let n₁ := (c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2
    let n₂ := (c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2
    let a' := ((a_m * a + b_m) * (c_m * a + d_m) + a_m * c_m * b ^ 2) / n₁
    let b' := b / n₁
    let c' := ((a_m * c + b_m) * (c_m * c + d_m) + a_m * c_m * d ^ 2) / n₂
    let d' := d / n₂
    (a_m • M + b_m • 1) * N⁻¹ = spectralBlocks a' b' c' d' ∧
      0 < b' ∧ 0 < d' ∧ (a' ≠ c' ∨ b' ≠ d') := by
  have hcd : c_m ≠ 0 ∨ d_m ≠ 0 := by
    by_contra! h; rw [h.1, h.2] at hdet; norm_num at hdet
  let n₁ := (c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2
  let n₂ := (c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2
  have hn1 : 0 < n₁ := mobiusDenom_pos a b c_m d_m hb hcd
  have hn2 : 0 < n₂ := mobiusDenom_pos c d c_m d_m hd hcd
  have hinv := (mobiusN_det_and_inv a b c d c_m d_m hb hd hcd).2.2
  dsimp only
  rw [hinv]
  refine ⟨?_, div_pos hb hn1, div_pos hd hn2, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp only [spectralBlocks, Matrix.mul_apply, Matrix.add_apply, Matrix.smul_apply,
        Matrix.one_apply, smul_eq_mul, Fin.sum_univ_four, Matrix.of_apply,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] <;>
      norm_num <;>
      first
        | linear_combination (-b / ((c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2)) * hdet
        | linear_combination (b / ((c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2)) * hdet
        | linear_combination (-d / ((c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2)) * hdet
        | linear_combination (d / ((c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2)) * hdet
        | ring
  · have hpoly :
        (((a_m * a + b_m) * (c_m * a + d_m) + a_m * c_m * b ^ 2) * n₂ -
         ((a_m * c + b_m) * (c_m * c + d_m) + a_m * c_m * d ^ 2) * n₁) ^ 2 +
        ((a_m * d_m - b_m * c_m) * b * n₂ - (a_m * d_m - b_m * c_m) * d * n₁) ^ 2 =
        (a_m * d_m - b_m * c_m) ^ 2 * ((a - c) ^ 2 + (b - d) ^ 2) * n₁ * n₂ := by
      dsimp only [n₁, n₂]; ring
    rw [hdet, one_mul, one_mul, one_pow, one_mul] at hpoly
    have hpos : 0 < ((a - c) ^ 2 + (b - d) ^ 2) * n₁ * n₂ := by
      apply mul_pos (mul_pos _ hn1) hn2
      rcases hne with h | h
      · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (sub_ne_zero.mpr h)) (sq_nonneg _)
      · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero (sub_ne_zero.mpr h))
    by_contra! heq
    have hnum1 : ((a_m * a + b_m) * (c_m * a + d_m) + a_m * c_m * b ^ 2) * n₂ -
        ((a_m * c + b_m) * (c_m * c + d_m) + a_m * c_m * d ^ 2) * n₁ = 0 := by
      have h := congrArg (fun x => x * (n₁ * n₂)) heq.1
      have hn1' : (c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2 = n₁ := rfl
      have hn2' : (c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2 = n₂ := rfl
      rw [hn1', hn2'] at h
      field_simp [hn1.ne', hn2.ne'] at h
      linarith
    have hnum2 : b * n₂ - d * n₁ = 0 := by
      have h := congrArg (fun x => x * (n₁ * n₂)) heq.2
      have hn1' : (c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2 = n₁ := rfl
      have hn2' : (c_m * c + d_m) ^ 2 + c_m ^ 2 * d ^ 2 = n₂ := rfl
      rw [hn1', hn2'] at h
      field_simp [hn1.ne', hn2.ne'] at h
      linarith
    have hzero : ((a - c) ^ 2 + (b - d) ^ 2) * n₁ * n₂ = 0 := by
      rw [← hpoly, hnum1, hnum2]; ring
    linarith

/-- PASS 3: skew-form congruence under right multiplication by `N⁻¹`. -/
public theorem mobius_skewForm_covariance (Ω N A : Mat)
    (hNdet : N.det ≠ 0) (hNΩ : N.transpose * Ω = Ω * N) :
    skewForm (Ω * N⁻¹) (A * N⁻¹) = N⁻¹.transpose * skewForm Ω A * N⁻¹ := by
  have hNinv_Ω : Ω * N⁻¹ = N⁻¹.transpose * Ω := inv_symmetrizes Ω N hNdet hNΩ
  unfold skewForm
  rw [Matrix.transpose_mul, Matrix.mul_sub, Matrix.sub_mul]
  congr 1
  · calc
      Ω * N⁻¹ * (A * N⁻¹) = (N⁻¹.transpose * Ω) * (A * N⁻¹) := by rw [hNinv_Ω]
      _ = N⁻¹.transpose * (Ω * A) * N⁻¹ := by simp only [Matrix.mul_assoc]
  · simp only [Matrix.mul_assoc]

/-- PASS 4 (Pfaffian and polarized Pfaffian covariance under block-spectral congruence). -/
public theorem spectralBlocks_congruence_pfaffian4 (α β γ δ : ℝ) (S : Mat)
    (hS : S.transpose = -S) :
    let K := spectralBlocks α β γ δ
    pfaffian4 (K.transpose * S * K) = K.det * pfaffian4 S := by
  have hs (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
  have hd (i : Fin 4) : S i i = 0 := by linarith [hs i i]
  dsimp only
  rw [spectralBlocks_det]
  simp [pfaffian4, pfaffian, spectralBlocks, Matrix.mul_apply,
    Fin.sum_univ_four, hd, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3]
  ring

public theorem spectralBlocks_congruence_pfaffianBilinear (α β γ δ : ℝ) (S₁ S₂ : Mat)
    (hS₁ : S₁.transpose = -S₁) (hS₂ : S₂.transpose = -S₂) :
    let K := spectralBlocks α β γ δ
    pfaffianBilinear (K.transpose * S₁ * K) (K.transpose * S₂ * K) =
      K.det * pfaffianBilinear S₁ S₂ := by
  have h1 (i j : Fin 4) : S₁ j i = -S₁ i j := congrFun (congrFun hS₁ i) j
  have h2 (i j : Fin 4) : S₂ j i = -S₂ i j := congrFun (congrFun hS₂ i) j
  have hd1 (i : Fin 4) : S₁ i i = 0 := by linarith [h1 i i]
  have hd2 (i : Fin 4) : S₂ i i = 0 := by linarith [h2 i i]
  dsimp only
  rw [spectralBlocks_det]
  simp [pfaffianBilinear, spectralBlocks, Matrix.mul_apply,
    Fin.sum_univ_four, hd1, hd2,
    h1 0 1, h1 0 2, h1 0 3, h1 1 2, h1 1 3, h1 2 3,
    h2 0 1, h2 0 2, h2 0 3, h2 1 2, h2 1 3, h2 2 3]
  ring

/-- PASS 5: null-curve covariance `C(M', Ω') = N C(M, Ω)`. -/
public theorem mobius_null_covariance (M Ω : Mat) (a_m b_m c_m d_m : ℝ) (w : Vec)
    (hNdet : (c_m • M + d_m • 1).det ≠ 0)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0) (h1 : (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = 0) :
    let N := c_m • M + d_m • 1
    let M' := (a_m • M + b_m • 1) * N⁻¹
    let Ω' := Ω * N⁻¹
    let u := N *ᵥ w
    (Ω' *ᵥ u) ⬝ᵥ u = 0 ∧ (Ω' *ᵥ u) ⬝ᵥ (M' *ᵥ u) = 0 := by
  dsimp only
  have hinv : (c_m • M + d_m • 1)⁻¹ * (c_m • M + d_m • 1) = 1 :=
    Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hNdet)
  have hΩu : (Ω * (c_m • M + d_m • 1)⁻¹) *ᵥ ((c_m • M + d_m • 1) *ᵥ w) = Ω *ᵥ w := by
    rw [Matrix.mulVec_mulVec, Matrix.mul_assoc, hinv, Matrix.mul_one]
  have hMu : ((a_m • M + b_m • 1) * (c_m • M + d_m • 1)⁻¹) *ᵥ ((c_m • M + d_m • 1) *ᵥ w) =
      (a_m • M + b_m • 1) *ᵥ w := by
    rw [Matrix.mulVec_mulVec, Matrix.mul_assoc, hinv, Matrix.mul_one]
  rw [hΩu, hMu]
  simp only [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec,
    dotProduct_add, dotProduct_smul, smul_eq_mul, h0, h1, mul_zero, add_zero, and_self]

/-- PASS 6: exact `U`-factor covariance under Möbius slice change. -/
public theorem mobius_uFactor_covariance (M Ω A : Mat) (a_m b_m c_m d_m : ℝ) (w : Vec)
    (hdet : a_m * d_m - b_m * c_m = 1)
    (hΩ : Ω.transpose = Ω) (hMΩ : Ω * M = M.transpose * Ω)
    (hNdet : (c_m • M + d_m • 1).det ≠ 0) :
    let N := c_m • M + d_m • 1
    let M' := (a_m • M + b_m • 1) * N⁻¹
    let Ω' := Ω * N⁻¹
    let A' := A * N⁻¹
    let u := N *ᵥ w
    uFactor M' Ω' u (incidenceVector Ω' A' u) =
      (N.det)⁻¹ * uFactor M Ω w (incidenceVector Ω A w) := by
  let N := c_m • M + d_m • 1
  let Q := a_m • M + b_m • 1
  let M' := Q * N⁻¹
  let Ω' := Ω * N⁻¹
  let A' := A * N⁻¹
  let u := N *ᵥ w
  have hNΩ : N.transpose * Ω = Ω * N := by
    simp only [N, Matrix.transpose_add, Matrix.transpose_smul, Matrix.transpose_one,
      Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
      Matrix.one_mul, Matrix.mul_one, hMΩ]
  have hNinv_Ω : Ω * N⁻¹ = N⁻¹.transpose * Ω := inv_symmetrizes Ω N hNdet hNΩ
  have hQΩ : Q.transpose * Ω = Ω * Q := by
    simp only [Q, Matrix.transpose_add, Matrix.transpose_smul, Matrix.transpose_one,
      Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
      Matrix.one_mul, Matrix.mul_one, hMΩ]
  have hcomm_inv : N⁻¹ * Q = Q * N⁻¹ := mobius_comm_inv M a_m b_m c_m d_m hNdet
  have hcomm_t : Q.transpose * N⁻¹.transpose = N⁻¹.transpose * Q.transpose := by
    have := congrArg Matrix.transpose hcomm_inv
    simpa only [Matrix.transpose_mul] using this
  have hM'Ω' : Ω' * M' = M'.transpose * Ω' := by
    calc
      Ω' * M' = Ω * (N⁻¹ * Q) * N⁻¹ := by simp only [Ω', M', Matrix.mul_assoc]
      _ = Ω * (Q * N⁻¹) * N⁻¹ := by rw [hcomm_inv]
      _ = (Ω * Q) * (N⁻¹ * N⁻¹) := by simp only [Matrix.mul_assoc]
      _ = (Q.transpose * Ω) * (N⁻¹ * N⁻¹) := by rw [hQΩ]
      _ = Q.transpose * (Ω * N⁻¹) * N⁻¹ := by simp only [Matrix.mul_assoc]
      _ = Q.transpose * (N⁻¹.transpose * Ω) * N⁻¹ := by rw [hNinv_Ω]
      _ = (Q.transpose * N⁻¹.transpose) * (Ω * N⁻¹) := by simp only [Matrix.mul_assoc]
      _ = (N⁻¹.transpose * Q.transpose) * (Ω * N⁻¹) := by rw [hcomm_t]
      _ = M'.transpose * Ω' := by simp only [M', Ω', Matrix.transpose_mul]
  have hinv_N : N⁻¹ * N = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hNdet)
  have hskew : skewForm Ω' A' = N⁻¹.transpose * skewForm Ω A * N⁻¹ :=
    mobius_skewForm_covariance Ω N A hNdet hNΩ
  have hu_eq : uFactor M' Ω' u (incidenceVector Ω' A' u) =
      (Ω' *ᵥ (M' *ᵥ u)) ⬝ᵥ (volumeDual (skewForm Ω' A') *ᵥ (Ω' *ᵥ u)) := by
    rw [uFactor, incidenceVector, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose,
      Matrix.mulVec_mulVec, ← hM'Ω', ← Matrix.mulVec_mulVec]
  have hu_orig : uFactor M Ω w (incidenceVector Ω A w) =
      (Ω *ᵥ (M *ᵥ w)) ⬝ᵥ (volumeDual (skewForm Ω A) *ᵥ (Ω *ᵥ w)) := by
    rw [uFactor, incidenceVector, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose,
      Matrix.mulVec_mulVec, ← hMΩ, ← Matrix.mulVec_mulVec]
  have hΩ'u : Ω' *ᵥ u = N⁻¹.transpose *ᵥ (Ω *ᵥ (N *ᵥ w)) := by
    dsimp only [Ω', u]
    rw [hNinv_Ω, ← Matrix.mulVec_mulVec]
  have hΩ'M'u : Ω' *ᵥ (M' *ᵥ u) = N⁻¹.transpose *ᵥ (Ω *ᵥ (Q *ᵥ w)) := by
    have hM'u : M' *ᵥ u = Q *ᵥ w := by
      dsimp only [M', u]
      rw [Matrix.mulVec_mulVec, Matrix.mul_assoc, hinv_N, Matrix.mul_one]
    rw [hM'u]
    dsimp only [Ω']
    rw [hNinv_Ω, ← Matrix.mulVec_mulVec]
  change uFactor M' Ω' u (incidenceVector Ω' A' u) =
    (N.det)⁻¹ * uFactor M Ω w (incidenceVector Ω A w)
  rw [hu_eq, hskew, hΩ'u, hΩ'M'u,
    volumeDual_congruence N⁻¹ (skewForm Ω A) _ _ (skewForm_transpose Ω A hΩ),
    Matrix.det_nonsing_inv, Ring.inverse_eq_inv', hu_orig]
  congr 1
  let x₀ := Ω *ᵥ w
  let x₁ := Ω *ᵥ (M *ᵥ w)
  let V := volumeDual (skewForm Ω A)
  have hV_skew : V.transpose = -V := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [V, volumeDual]
  have hV_self (x : Vec) : x ⬝ᵥ (V *ᵥ x) = 0 := by
    have h := Matrix.dotProduct_transpose_mulVec V x x
    rw [hV_skew, Matrix.neg_mulVec, dotProduct_neg] at h
    linarith
  have hV_swap (x y : Vec) : x ⬝ᵥ (V *ᵥ y) = -(y ⬝ᵥ (V *ᵥ x)) := by
    have h := Matrix.dotProduct_transpose_mulVec V x y
    rw [hV_skew, Matrix.neg_mulVec, dotProduct_neg] at h
    linarith
  have hx_a : Ω *ᵥ (Q *ᵥ w) = a_m • x₁ + b_m • x₀ := by
    simp [Q, x₀, x₁, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.mulVec_add, Matrix.mulVec_smul]
  have hx_c : Ω *ᵥ (N *ᵥ w) = c_m • x₁ + d_m • x₀ := by
    simp [N, x₀, x₁, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.mulVec_add, Matrix.mulVec_smul]
  rw [hx_a, hx_c]
  change (a_m • x₁ + b_m • x₀) ⬝ᵥ (V *ᵥ (c_m • x₁ + d_m • x₀)) = x₁ ⬝ᵥ (V *ᵥ x₀)
  simp only [Matrix.mulVec_add, Matrix.mulVec_smul, add_dotProduct, dotProduct_add,
    smul_dotProduct, dotProduct_smul, smul_eq_mul, hV_self, hV_swap x₀ x₁]
  linear_combination (x₁ ⬝ᵥ (V *ᵥ x₀)) * hdet

private def spectralPolyMul (a b c d α β : ℝ) (u : Vec) : Vec :=
  let tr := 2 * (a + c)
  let c2 := a ^ 2 + 4 * a * c + b ^ 2 + c ^ 2 + d ^ 2
  let c1 := -2 * a ^ 2 * c - 2 * a * c ^ 2 - 2 * a * d ^ 2 - 2 * b ^ 2 * c
  let c0 := (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2)
  ![-α * c0 * u 3 + β * u 0,
    α * (u 0 - c1 * u 3) + β * u 1,
    α * (u 1 - c2 * u 3) + β * u 2,
    α * (u 2 + tr * u 3) + β * u 3]

private def spectralPolyEval (M : Mat) (u : Vec) : Mat :=
  u 0 • 1 + u 1 • M + u 2 • M ^ 2 + u 3 • M ^ 3

private theorem spectralBlocks_cayley_hamilton (a b c d : ℝ) :
    let M := spectralBlocks a b c d
    M ^ 4 = (2 * (a + c)) • M ^ 3 - (a ^ 2 + 4 * a * c + b ^ 2 + c ^ 2 + d ^ 2) • M ^ 2 -
      (-2 * a ^ 2 * c - 2 * a * c ^ 2 - 2 * a * d ^ 2 - 2 * b ^ 2 * c) • M -
      ((a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2)) • 1 := by
  dsimp only
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [spectralBlocks, pow_succ, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

private theorem spectralPolyEval_mul_linear (a b c d α β : ℝ) (u : Vec) :
    (α • spectralBlocks a b c d + β • 1) * spectralPolyEval (spectralBlocks a b c d) u =
      spectralPolyEval (spectralBlocks a b c d) (spectralPolyMul a b c d α β u) := by
  let M := spectralBlocks a b c d
  have hch := spectralBlocks_cayley_hamilton a b c d
  dsimp only at hch
  change M ^ 4 = _ at hch
  have hM4 : M * M ^ 3 = M ^ 4 := (pow_succ' M 3).symm
  have hM3 : M * M ^ 2 = M ^ 3 := (pow_succ' M 2).symm
  have hM2 : M * M = M ^ 2 := (pow_two M).symm
  change (α • M + β • 1) * spectralPolyEval M u =
    spectralPolyEval M (spectralPolyMul a b c d α β u)
  dsimp only [spectralPolyEval, spectralPolyMul]
  simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
    Matrix.one_mul, Matrix.mul_one, hM4, hM3, hM2, hch,
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
    Matrix.head_cons, Matrix.tail_cons]
  module

private theorem spectralPolyEval_mulVec (M : Mat) (u w : Vec) :
    spectralPolyEval M u *ᵥ w = realKrylov M w *ᵥ u := by
  ext i
  simp [spectralPolyEval, realKrylov, Matrix.mulVec, dotProduct,
    Fin.sum_univ_four, pow_succ]
  ring

private theorem spectralBlocks_trace (a b c d : ℝ) :
    (spectralBlocks a b c d).trace = 2 * (a + c) := by
  simp [spectralBlocks, Matrix.trace, Matrix.diag, Fin.sum_univ_four]; ring

/-- PASS 7: exact transformation of the last Krylov coefficient `p₃` under Möbius slice change. -/
public theorem mobius_divisionCoefficients_3 (a b c d a_m b_m c_m d_m : ℝ)
    (hb : 0 < b) (hd : 0 < d)
    (hdet : a_m * d_m - b_m * c_m = 1) (A : Mat) (w : Vec)
    (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0) :
    let M := spectralBlocks a b c d
    let N := c_m • M + d_m • 1
    let M' := (a_m • M + b_m • 1) * N⁻¹
    let A' := A * N⁻¹
    let u := N *ᵥ w
    divisionCoefficients M' A' u 3 =
      N.det * (c_m * divisionCoefficients M A w 2 +
        (d_m + c_m * M.trace) * divisionCoefficients M A w 3) := by
  have hcd : c_m ≠ 0 ∨ d_m ≠ 0 := by
    by_contra! h; rw [h.1, h.2] at hdet; norm_num at hdet
  let M := spectralBlocks a b c d
  let N := c_m • M + d_m • 1
  let Q := a_m • M + b_m • 1
  let M' := Q * N⁻¹
  let A' := A * N⁻¹
  let u := N *ᵥ w
  obtain ⟨hNdet_eq, hNdet_pos, _⟩ := mobiusN_det_and_inv a b c d c_m d_m hb hd hcd
  change N.det = _ at hNdet_eq
  have hNdet : N.det ≠ 0 := hNdet_pos.ne'
  have htr : M.trace = 2 * (a + c) := spectralBlocks_trace a b c d
  let tr := 2 * (a + c)
  let c2 := a ^ 2 + 4 * a * c + b ^ 2 + c ^ 2 + d ^ 2
  let c1 := -2 * a ^ 2 * c - 2 * a * c ^ 2 - 2 * a * d ^ 2 - 2 * b ^ 2 * c
  let r₀ : Vec :=
    ![-c1 * c_m ^ 3 + c2 * c_m ^ 2 * d_m + c_m * d_m ^ 2 * tr + d_m ^ 3,
      -c_m * (c2 * c_m ^ 2 + c_m * d_m * tr + d_m ^ 2),
      c_m ^ 2 * (c_m * tr + d_m),
      -c_m ^ 3]
  have hNadj : N * spectralPolyEval M r₀ = N.det • (1 : Mat) := by
    rw [spectralPolyEval_mul_linear]
    have hmul : spectralPolyMul a b c d c_m d_m r₀ = ![N.det, 0, 0, 0] := by
      ext i
      fin_cases i <;>
        simp [spectralPolyMul, r₀, tr, c2, c1, hNdet_eq] <;> ring
    rw [hmul]
    simp [spectralPolyEval]
  have hNinv_poly : N⁻¹ = (N.det)⁻¹ • spectralPolyEval M r₀ := by
    apply Matrix.inv_eq_right_inv
    rw [Matrix.mul_smul, hNadj, smul_smul, inv_mul_cancel₀ hNdet, one_smul]
  have hcomm_N : N * Q = Q * N := mobius_comm_linear M a_m b_m c_m d_m
  have hcomm_inv : N⁻¹ * Q = Q * N⁻¹ := mobius_comm_inv M a_m b_m c_m d_m hNdet
  have hinvN : N⁻¹ * N = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hNdet)
  let t₀ : Vec := ![d_m, c_m, 0, 0]
  let t₁ : Vec := ![b_m, a_m, 0, 0]
  let u₂ : Vec := spectralPolyMul a b c d a_m b_m (spectralPolyMul a b c d a_m b_m r₀)
  let t₂ : Vec := (N.det)⁻¹ • u₂
  let t₃ : Vec := (realKrylov M w)⁻¹ *ᵥ (M' ^ 3 *ᵥ u)
  have hP0 : spectralPolyEval M t₀ = N := by simp [spectralPolyEval, t₀, N, add_comm]
  have hP1 : spectralPolyEval M t₁ = M' * N := by
    simp only [M', Matrix.mul_assoc, hinvN, Matrix.mul_one]
    simp [spectralPolyEval, t₁, Q, add_comm]
  have hP2 : spectralPolyEval M t₂ = M' ^ 2 * N := by
    have hscale : spectralPolyEval M t₂ = (N.det)⁻¹ • spectralPolyEval M u₂ := by
      simp [spectralPolyEval, t₂, smul_add, smul_smul]
    have hu₂_eq : spectralPolyEval M u₂ = Q * (Q * spectralPolyEval M r₀) := by
      dsimp only [u₂, Q]
      rw [← spectralPolyEval_mul_linear, ← spectralPolyEval_mul_linear]
    calc
      spectralPolyEval M t₂ = Q * (Q * ((N.det)⁻¹ • spectralPolyEval M r₀)) := by
        rw [hscale, hu₂_eq]; simp only [Matrix.mul_smul]
      _ = Q * (Q * N⁻¹) := by rw [← hNinv_poly]
      _ = Q * (N⁻¹ * Q) * (N⁻¹ * N) := by rw [hcomm_inv, hinvN, Matrix.mul_one]
      _ = M' ^ 2 * N := by rw [pow_two]; simp only [M', Matrix.mul_assoc]
  let T : Mat := Matrix.of (fun i j => (![t₀, t₁, t₂, t₃] : Fin 4 → Vec) j i)
  have hKT : realKrylov M w * T = realKrylov M' u := by
    ext i j
    change (realKrylov M w *ᵥ (![t₀, t₁, t₂, t₃] : Fin 4 → Vec) j) i = ((M' ^ j.val) *ᵥ u) i
    fin_cases j
    · change (realKrylov M w *ᵥ t₀) i = ((M' ^ 0) *ᵥ u) i
      rw [← spectralPolyEval_mulVec, hP0, pow_zero, Matrix.one_mulVec]
    · change (realKrylov M w *ᵥ t₁) i = ((M' ^ 1) *ᵥ u) i
      rw [← spectralPolyEval_mulVec, hP1, pow_one, Matrix.mulVec_mulVec]
    · change (realKrylov M w *ᵥ t₂) i = ((M' ^ 2) *ᵥ u) i
      rw [← spectralPolyEval_mulVec, hP2, Matrix.mulVec_mulVec]
    · change (realKrylov M w *ᵥ t₃) i = ((M' ^ 3) *ᵥ u) i
      dsimp only [t₃]
      rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hc),
        Matrix.one_mulVec]
  have hu₂_2 : u₂ 2 = c_m * tr + d_m := by
    simp only [u₂, spectralPolyMul, r₀, tr, c2, c1, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination (c_m * (2 * (a + c)) + d_m) * (a_m * d_m - b_m * c_m + 1) * hdet
  have hu₂_3 : u₂ 3 = -c_m := by
    simp only [u₂, spectralPolyMul, r₀, tr, c2, c1, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    linear_combination -c_m * (a_m * d_m - b_m * c_m + 1) * hdet
  let r : Vec := ![0, 0, c_m, d_m + c_m * tr]
  have hrt0 : r ⬝ᵥ t₀ = 0 := by simp [r, t₀, dotProduct, Fin.sum_univ_four]
  have hrt1 : r ⬝ᵥ t₁ = 0 := by simp [r, t₁, dotProduct, Fin.sum_univ_four]
  have hrt2 : r ⬝ᵥ t₂ = 0 := by
    simp [r, t₂, dotProduct, Fin.sum_univ_four, hu₂_2, hu₂_3]
    ring
  have hrt3 : r ⬝ᵥ t₃ = (N.det)⁻¹ := by
    have hN_M' : N * M' = Q := by
      calc
        N * M' = (N * Q) * N⁻¹ := by simp only [M', Matrix.mul_assoc]
        _ = (Q * N) * N⁻¹ := by rw [hcomm_N]
        _ = Q * (N * N⁻¹) := by simp only [Matrix.mul_assoc]
        _ = Q := by rw [Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hNdet), Matrix.mul_one]
    have hNM3 : N *ᵥ (M' ^ 3 *ᵥ u) = Q *ᵥ (M' ^ 2 *ᵥ u) := by
      rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, pow_succ', ← Matrix.mul_assoc, hN_M']
      simp only [u, Matrix.mulVec_mulVec, Matrix.mul_assoc]
    have hlhs : N *ᵥ (M' ^ 3 *ᵥ u) = realKrylov M w *ᵥ spectralPolyMul a b c d c_m d_m t₃ := by
      have ht3_rec : realKrylov M w *ᵥ t₃ = M' ^ 3 *ᵥ u := by
        dsimp only [t₃]
        rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hc),
          Matrix.one_mulVec]
      rw [← ht3_rec, ← spectralPolyEval_mulVec, Matrix.mulVec_mulVec,
        spectralPolyEval_mul_linear, spectralPolyEval_mulVec]
    have hrhs : Q *ᵥ (M' ^ 2 *ᵥ u) = realKrylov M w *ᵥ spectralPolyMul a b c d a_m b_m t₂ := by
      have ht2_rec : realKrylov M w *ᵥ t₂ = M' ^ 2 *ᵥ u := by
        rw [← spectralPolyEval_mulVec, hP2, Matrix.mulVec_mulVec]
      rw [← ht2_rec, ← spectralPolyEval_mulVec, Matrix.mulVec_mulVec,
        spectralPolyEval_mul_linear, spectralPolyEval_mulVec]
    have heq_vec : spectralPolyMul a b c d c_m d_m t₃ = spectralPolyMul a b c d a_m b_m t₂ :=
      Matrix.mulVec_injective_of_det_ne_zero hc (hlhs.symm.trans (hNM3.trans hrhs))
    have h3 : (spectralPolyMul a b c d c_m d_m t₃) 3 = (spectralPolyMul a b c d a_m b_m t₂) 3 :=
      congrFun heq_vec 3
    simp [spectralPolyMul, t₂, hu₂_2, hu₂_3] at h3
    have hrt3_lhs : r ⬝ᵥ t₃ = c_m * (t₃ 2 + 2 * (a + c) * t₃ 3) + d_m * t₃ 3 := by
      simp [r, tr, dotProduct, Fin.sum_univ_four]; ring
    rw [hrt3_lhs, h3]
    linear_combination (N.det)⁻¹ * hdet
  have hT_row : r ᵥ* T = ![0, 0, 0, (N.det)⁻¹] := by
    ext j
    change r ⬝ᵥ (![t₀, t₁, t₂, t₃] : Fin 4 → Vec) j = _
    fin_cases j
    · simpa using hrt0
    · simpa using hrt1
    · simpa using hrt2
    · simpa using hrt3
  have hKu_det : (realKrylov M' u).det ≠ 0 := by
    have hsc := spectral_realKrylov_det a b c d w
    have hsd : spectralDiscriminant a b c d ≠ 0 := fun h0 => hc (by rw [h0, mul_zero] at hsc; exact hsc)
    have hne : a ≠ c ∨ b ≠ d := by
      by_contra! heq; apply hsd; simp [spectralDiscriminant, heq.1, heq.2]
    obtain ⟨hM', hb', hd', hne'⟩ := mobius_M_covariance a b c d a_m b_m c_m d_m hb hd hne hdet
    have hw1 : w 0 ^ 2 + w 1 ^ 2 ≠ 0 := fun h0 => hc (by rw [h0, mul_zero, zero_mul, zero_mul] at hsc; exact hsc)
    have hw2 : w 2 ^ 2 + w 3 ^ 2 ≠ 0 := fun h0 => hc (by rw [h0, mul_zero, zero_mul] at hsc; exact hsc)
    change M' = _ at hM'
    rw [hM', spectral_realKrylov_det]
    have hu1 : u 0 ^ 2 + u 1 ^ 2 = mobiusDenom a b c_m d_m * (w 0 ^ 2 + w 1 ^ 2) := by
      simp [u, N, M, spectralBlocks, mobiusDenom, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
    have hu2 : u 2 ^ 2 + u 3 ^ 2 = mobiusDenom c d c_m d_m * (w 2 ^ 2 + w 3 ^ 2) := by
      simp [u, N, M, spectralBlocks, mobiusDenom, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
    rw [hu1, hu2]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero hb'.ne' hd'.ne')
      (mul_ne_zero (mobiusDenom_pos a b c_m d_m hb hcd).ne' hw1))
      (mul_ne_zero (mobiusDenom_pos c d c_m d_m hd hcd).ne' hw2))
      (spectralDiscriminant_pos _ _ _ _ hb' hd' hne').ne'
  have hAu : A' *ᵥ u = A *ᵥ w := by
    dsimp only [A', u]; rw [Matrix.mulVec_mulVec, Matrix.mul_assoc, hinvN, Matrix.mul_one]
  have hTp : T *ᵥ divisionCoefficients M' A' u = divisionCoefficients M A w := by
    apply Matrix.mulVec_injective_of_det_ne_zero hc
    rw [Matrix.mulVec_mulVec, hKT, divisionCoefficients_reconstruct M' A' u hKu_det,
      hAu, divisionCoefficients_reconstruct M A w hc]
  have hdot : r ⬝ᵥ divisionCoefficients M A w = (N.det)⁻¹ * divisionCoefficients M' A' u 3 := by
    rw [← hTp, Matrix.dotProduct_mulVec, hT_row]
    simp [dotProduct, Fin.sum_univ_four]
  have hrp : r ⬝ᵥ divisionCoefficients M A w =
      c_m * divisionCoefficients M A w 2 + (d_m + c_m * M.trace) * divisionCoefficients M A w 3 := by
    simp [r, htr, tr, dotProduct, Fin.sum_univ_four]
  change divisionCoefficients M' A' u 3 =
    N.det * (c_m * divisionCoefficients M A w 2 +
      (d_m + c_m * M.trace) * divisionCoefficients M A w 3)
  rw [← hrp, hdot, ← mul_assoc, mul_inv_cancel₀ hNdet, one_mul]

/-- PASS 9: Möbius slice change preserves `IsDivisionTriple`. -/
public theorem mobius_isDivisionTriple (M A : Mat) (a_m b_m c_m d_m : ℝ)
    (hdet : a_m * d_m - b_m * c_m = 1)
    (hNdet : (c_m • M + d_m • 1).det ≠ 0)
    (hdiv : IsDivisionTriple M A) :
    let N := c_m • M + d_m • 1
    IsDivisionTriple ((a_m • M + b_m • 1) * N⁻¹) (A * N⁻¹) := by
  dsimp only
  intro r s t hne
  let N := c_m • M + d_m • 1
  have hcomb :
      r • (1 : Mat) + s • ((a_m • M + b_m • 1) * N⁻¹) + t • (A * N⁻¹) =
        ((r * d_m + s * b_m) • (1 : Mat) + (r * c_m + s * a_m) • M + t • A) * N⁻¹ := by
    have h1 : (1 : Mat) = N * N⁻¹ :=
      (Matrix.mul_nonsing_inv N (isUnit_iff_ne_zero.mpr hNdet)).symm
    have hr1 : r • (1 : Mat) = (r • N) * N⁻¹ := by rw [Matrix.smul_mul, ← h1]
    rw [hr1, ← Matrix.smul_mul, ← Matrix.smul_mul, ← Matrix.add_mul, ← Matrix.add_mul]
    congr 1; simp only [N]; module
  rw [hcomb, Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
  apply mul_ne_zero _ (inv_ne_zero hNdet)
  apply hdiv
  by_contra! hz
  have hr : r = 0 := by linear_combination a_m * hz.1 - b_m * hz.2.1 - r * hdet
  have hs : s = 0 := by linear_combination -c_m * hz.1 + d_m * hz.2.1 - s * hdet
  rcases hne with h | h | h
  · exact h hr
  · exact h hs
  · exact h hz.2.2

/-- PASS 9 (4-slice form): Möbius slice change preserves `IsDivisionFourSpace`. -/
public theorem mobius_isDivisionFourSpace (M A D : Mat) (a_m b_m c_m d_m : ℝ)
    (hdet : a_m * d_m - b_m * c_m = 1)
    (hNdet : (c_m • M + d_m • 1).det ≠ 0)
    (hdiv : IsDivisionFourSpace M A D) :
    let N := c_m • M + d_m • 1
    IsDivisionFourSpace ((a_m • M + b_m • 1) * N⁻¹) (A * N⁻¹) (D * N⁻¹) := by
  dsimp only
  intro r s t u hne
  let N := c_m • M + d_m • 1
  have hcomb :
      r • (1 : Mat) + s • ((a_m • M + b_m • 1) * N⁻¹) + t • (A * N⁻¹) + u • (D * N⁻¹) =
        ((r * d_m + s * b_m) • (1 : Mat) + (r * c_m + s * a_m) • M + t • A + u • D) * N⁻¹ := by
    have h1 : (1 : Mat) = N * N⁻¹ :=
      (Matrix.mul_nonsing_inv N (isUnit_iff_ne_zero.mpr hNdet)).symm
    have hr1 : r • (1 : Mat) = (r • N) * N⁻¹ := by rw [Matrix.smul_mul, ← h1]
    rw [hr1, ← Matrix.smul_mul, ← Matrix.smul_mul, ← Matrix.smul_mul,
      ← Matrix.add_mul, ← Matrix.add_mul, ← Matrix.add_mul]
    congr 1; simp only [N]; module
  rw [hcomb, Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
  apply mul_ne_zero _ (inv_ne_zero hNdet)
  apply hdiv
  by_contra! hz
  have hr : r = 0 := by linear_combination a_m * hz.1 - b_m * hz.2.1 - r * hdet
  have hs : s = 0 := by linear_combination -c_m * hz.1 + d_m * hz.2.1 - s * hdet
  rcases hne with h | h | h | h
  · exact h hr
  · exact h hs
  · exact h hz.2.2.1
  · exact h hz.2.2.2

/-! ### Part 3: Rank-2 skew factorization, `etaInfinity = realC3Eta`, and Universal Rank-8 Theorem -/

private theorem skew_mul_volumeDual (S : Mat) (hS : S.transpose = -S) :
    S * volumeDual S = -(pfaffian4 S) • (1 : Mat) := by
  have hs (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
  have hd (i : Fin 4) : S i i = 0 := by linarith [hs i i]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [volumeDual, pfaffian4, pfaffian, Matrix.mul_apply,
      Fin.sum_univ_four, hd, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3] <;> ring

private theorem trace_volumeDual_mul (S T : Mat)
    (_hS : S.transpose = -S) (hT : T.transpose = -T) :
    (volumeDual S * T).trace = -4 * pfaffianBilinear S T := by
  have h2 (i j : Fin 4) : T j i = -T i j := congrFun (congrFun hT i) j
  have hd2 (i : Fin 4) : T i i = 0 := by linarith [h2 i i]
  simp [volumeDual, pfaffianBilinear, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Fin.sum_univ_four, hd2,
    h2 0 1, h2 0 2, h2 0 3, h2 1 2, h2 1 3, h2 2 3]
  ring

private theorem volumeDual_plucker_of_pfaffian_zero (S : Mat) (hpf : pfaffian4 S = 0)
    (i j a b : Fin 4) :
    volumeDual S i j * volumeDual S a b =
      volumeDual S i a * volumeDual S j b - volumeDual S i b * volumeDual S j a := by
  change S 0 1 * S 2 3 - S 0 2 * S 1 3 + S 0 3 * S 1 2 = 0 at hpf
  fin_cases i <;> fin_cases j <;> fin_cases a <;> fin_cases b <;>
    simp [volumeDual] <;>
    first | linear_combination hpf | linear_combination -hpf | ring

private theorem volumeDual_rank2_factorization (S : Mat)
    (hS : S.transpose = -S) (hSne : S ≠ 0) (hpf : pfaffian4 S = 0) :
    ∃ (e₁ e₂ : Vec) (ρ : ℝ), ρ ≠ 0 ∧
      S *ᵥ e₁ = 0 ∧ S *ᵥ e₂ = 0 ∧
      volumeDual S = ρ • (Matrix.vecMulVec e₁ e₂ - Matrix.vecMulVec e₂ e₁) := by
  have hVne : volumeDual S ≠ 0 := by
    intro h0
    apply hSne
    have hs (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
    have hd (i : Fin 4) : S i i = 0 := by linarith [hs i i]
    have h01 : S 0 1 = 0 := by simpa [volumeDual] using congrFun (congrFun h0 2) 3
    have h02 : S 0 2 = 0 := by
      have := congrFun (congrFun h0 1) 3; simp [volumeDual] at this; exact this
    have h03 : S 0 3 = 0 := by simpa [volumeDual] using congrFun (congrFun h0 1) 2
    have h12 : S 1 2 = 0 := by simpa [volumeDual] using congrFun (congrFun h0 0) 3
    have h13 : S 1 3 = 0 := by
      have := congrFun (congrFun h0 0) 2; simp [volumeDual] at this; exact this
    have h23 : S 2 3 = 0 := by simpa [volumeDual] using congrFun (congrFun h0 0) 1
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [hd, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3,
        h01, h02, h03, h12, h13, h23]
  have hex : ∃ a b : Fin 4, volumeDual S a b ≠ 0 := by
    by_contra! hall; apply hVne; ext a b; exact hall a b
  obtain ⟨a, b, hab⟩ := hex
  let e₁ : Vec := fun i => volumeDual S i a
  let e₂ : Vec := fun i => volumeDual S i b
  let ρ : ℝ := (volumeDual S a b)⁻¹
  have hSV : S * volumeDual S = 0 := by
    rw [skew_mul_volumeDual S hS, hpf, neg_zero, zero_smul]
  refine ⟨e₁, e₂, ρ, inv_ne_zero hab, ?_, ?_, ?_⟩
  · ext i; simpa [e₁, Matrix.mul_apply, Matrix.mulVec, dotProduct] using congrFun (congrFun hSV i) a
  · ext i; simpa [e₂, Matrix.mul_apply, Matrix.mulVec, dotProduct] using congrFun (congrFun hSV i) b
  · ext i j
    simp only [Matrix.smul_apply, Matrix.sub_apply, Matrix.vecMulVec_apply, smul_eq_mul, e₁, e₂, ρ]
    rw [← volumeDual_plucker_of_pfaffian_zero S hpf i j a b,
      mul_comm (volumeDual S i j), inv_mul_cancel_left₀ hab]

private theorem pfaffianBilinear_of_volumeDual_factor (S T : Mat) (e₁ e₂ : Vec) (ρ : ℝ)
    (hS : S.transpose = -S) (hT : T.transpose = -T)
    (hV : volumeDual S = ρ • (Matrix.vecMulVec e₁ e₂ - Matrix.vecMulVec e₂ e₁)) :
    2 * pfaffianBilinear S T = ρ * (e₁ ⬝ᵥ (T *ᵥ e₂)) := by
  have htr1 := trace_volumeDual_mul S T hS hT
  have h2 (i j : Fin 4) : T j i = -T i j := congrFun (congrFun hT i) j
  have hd2 (i : Fin 4) : T i i = 0 := by linarith [h2 i i]
  have htr2 : (volumeDual S * T).trace = -2 * ρ * (e₁ ⬝ᵥ (T *ᵥ e₂)) := by
    rw [hV]
    simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.vecMulVec_apply,
      Matrix.mulVec, dotProduct, Fin.sum_univ_four, hd2,
      h2 0 1, h2 0 2, h2 0 3, h2 1 2, h2 1 3, h2 2 3]
    ring
  linarith

private theorem etaInfinity_eq_realC3Eta (M Ω A : Mat) (w x : Vec)
    (hΩ : Ω.transpose = Ω)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0) (h1 : (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = 0) :
    etaInfinity M Ω A w x = realC3Eta M Ω A w x := by
  have hrow : w ᵥ* Ω = Ω *ᵥ w := by rw [← Matrix.mulVec_transpose, hΩ]
  have hR (y : Vec) : recurrenceColumns M Ω w y = realC3R M Ω w y := by
    ext i j
    fin_cases j <;> simp [recurrenceColumns, realC3R, hrow, h0, h1]
  have hT : TInfinity M Ω A w x = realC3Leading M Ω A w x := by
    simp only [TInfinity, Rw, realC3Leading, hR]
  simp only [etaInfinity, realC3Eta, hT]

private theorem spectralBlocks_no_real_eigenvalue (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (r : ℝ) :
    (spectralBlocks a b c d - r • 1).det ≠ 0 := by
  have heq : spectralBlocks a b c d - r • 1 = spectralBlocks (a - r) b (c - r) d := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [spectralBlocks]
  rw [heq, spectralBlocks_det]; positivity

private theorem slice_undo_left2 (M A D N : Mat) (a_m b_m c_m d_m : ℝ)
    (hdet : a_m * d_m - b_m * c_m = 1) (hNdet : N.det ≠ 0)
    (hN : N = c_m • M + d_m • 1)
    (h : HasRankLe (fun i : Fin 4 => ![1, (a_m • M + b_m • 1) * N⁻¹, A * N⁻¹, D * N⁻¹] i) 8) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  have hrank_N := hasRankLe_mul_right N h
  let R : Mat := !![a_m, -c_m, 0, 0; -b_m, d_m, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]
  have hrank_final := hasRankLe_slice_map R hrank_N
  convert hrank_final using 1
  have hNinvN : N⁻¹ * N = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hNdet)
  have hMN : (a_m • M + b_m • 1) * N⁻¹ * N = a_m • M + b_m • 1 := by
    rw [Matrix.mul_assoc, hNinvN, Matrix.mul_one]
  have hAN : A * N⁻¹ * N = A := by rw [Matrix.mul_assoc, hNinvN, Matrix.mul_one]
  have hDN : D * N⁻¹ * N = D := by rw [Matrix.mul_assoc, hNinvN, Matrix.mul_one]
  ext k i j
  fin_cases k
  · simp [Fin.sum_univ_four, R, hMN, hAN, hDN]
    rw [hN]; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
    linear_combination ((1 : Mat) i j) * (-hdet)
  · simp [Fin.sum_univ_four, R, hMN, hAN, hDN]
    rw [hN]; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
    linear_combination (M i j) * (-hdet)
  · simp [Fin.sum_univ_four, R, hAN]
  · simp [Fin.sum_univ_four, R, hDN]

private theorem slice_undo_right2 (M A D : Mat) (x₀ y₀ x₁ y₁ : ℝ)
    (hdet : x₀ * y₁ - x₁ * y₀ ≠ 0)
    (h : HasRankLe (fun i : Fin 4 => ![1, M, x₀ • A + y₀ • D, x₁ • A + y₁ • D] i) 8) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  let δ := x₀ * y₁ - x₁ * y₀
  let R : Mat := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, y₁ / δ, -y₀ / δ; 0, 0, -x₁ / δ, x₀ / δ]
  have hrank_final := hasRankLe_slice_map R h
  convert hrank_final using 1
  ext k i j
  fin_cases k
  · simp [Fin.sum_univ_four, R]
  · simp [Fin.sum_univ_four, R]
  · simp [Fin.sum_univ_four, R, δ]
    have hinv : (x₀ * y₁ - x₁ * y₀) * (x₀ * y₁ - x₁ * y₀)⁻¹ = 1 := mul_inv_cancel₀ hdet
    linear_combination -A i j * hinv
  · simp [Fin.sum_univ_four, R, δ]
    have hinv : (x₀ * y₁ - x₁ * y₀) * (x₀ * y₁ - x₁ * y₀)⁻¹ = 1 := mul_inv_cancel₀ hdet
    linear_combination -D i j * hinv

/-- Core simple-root Möbius rank-8 theorem: given a simple-spectrum division 4-space
`⟨1, M, A, D⟩` and a nonzero block symmetrizer `Ω = quadricOmega X Y Z T` at which
`A` is a simple root of the pencil Pfaffian (`pfaffian4 (skewForm Ω A) = 0` and
`pfaffianBilinear (skewForm Ω A) (skewForm Ω D) ≠ 0`), the 4-slice tensor has real rank ≤ 8. -/
public theorem hasRankLe_eight_of_simple_division_simple_root
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat) (hdiv : IsDivisionFourSpace (spectralBlocks a b c d) A D)
    (X Y Z T : ℝ)
    (hpfA : pfaffian4 (skewForm (quadricOmega X Y Z T) A) = 0)
    (hB : pfaffianBilinear (skewForm (quadricOmega X Y Z T) A)
      (skewForm (quadricOmega X Y Z T) D) ≠ 0) :
    HasRankLe (fun i : Fin 4 => ![1, spectralBlocks a b c d, A, D] i) 8 := by
  let M := spectralBlocks a b c d
  let Ω := quadricOmega X Y Z T
  change pfaffianBilinear (skewForm Ω A) (skewForm Ω D) ≠ 0 at hB
  have hdivA : IsDivisionTriple M A := by
    intro r s t hne3
    have h := hdiv r s t 0 (by tauto)
    simpa [M] using h
  have hS_ne : skewForm Ω A ≠ 0 := fun h0 => hB (by simp [pfaffianBilinear, h0])
  have hXYZT : X ≠ 0 ∨ Y ≠ 0 ∨ Z ≠ 0 ∨ T ≠ 0 := by
    by_contra! hz
    apply hS_ne
    have hΩ0 : Ω = 0 := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [Ω, quadricOmega, hz]
    simp [skewForm, hΩ0]
  obtain ⟨hc12, hc21⟩ := division_crossBlocks_det_ne_zero a b c d A hdivA
  obtain ⟨hXY, hZT, _, _⟩ :=
    division_quadric_zero_det_pos A hc12 hc21 X Y Z T hXYZT hpfA
  have hΩ_symm : Ω.transpose = Ω := (quadricOmega_symmetrizes a b c d X Y Z T).1
  have hMΩ : Ω * M = M.transpose * Ω := (quadricOmega_symmetrizes a b c d X Y Z T).2
  -- Step 1: pick real cyclic null vector w ∈ C(M, Ω) with U_Ω(w) ≠ 0
  obtain ⟨w, hw1, hw2, hw0, hw1_null, hUw⟩ :=
    exists_real_null_uFactor_ne_zero_of_skew_ne_zero a b c d X Y Z T
      hb hd hne hXY hZT (skewForm Ω A) (skewForm_transpose Ω A hΩ_symm) hS_ne
  have hwc : (realKrylov M w).det ≠ 0 := by
    rw [spectral_realKrylov_det]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero hb.ne' hd.ne') hw1.ne') hw2.ne')
      (spectralDiscriminant_pos a b c d hb hd hne).ne'
  -- Choose Möbius matrix in SL₂(ℝ) killing p₃'(N w)
  have hp23 := division_p2_p3_ne_zero M A hdivA w hwc
  let p₂ := divisionCoefficients M A w 2
  let p₃ := divisionCoefficients M A w 3
  let α := p₂ + M.trace * p₃
  let β := p₃
  have hαβ_pos : 0 < α ^ 2 + β ^ 2 := by
    rcases hp23 with h2 | h3
    · by_cases h3' : p₃ = 0
      · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (by simpa [α, h3'] using h2)) (sq_nonneg _)
      · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero h3')
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero h3)
  let c_m := -β
  let d_m := α
  let a_m := α / (α ^ 2 + β ^ 2)
  let b_m := β / (α ^ 2 + β ^ 2)
  have hdet_m : a_m * d_m - b_m * c_m = 1 := by
    dsimp [a_m, b_m, c_m, d_m]; field_simp [hαβ_pos.ne']; ring
  have hcd : c_m ≠ 0 ∨ d_m ≠ 0 := by
    by_contra! h; rw [h.1, h.2] at hdet_m; norm_num at hdet_m
  -- Step 2: apply Möbius covariance
  let N := c_m • M + d_m • 1
  let M' := (a_m • M + b_m • 1) * N⁻¹
  let Ω' := Ω * N⁻¹
  let A' := A * N⁻¹
  let D' := D * N⁻¹
  let u := N *ᵥ w
  obtain ⟨_, hNdet_pos, hNinv⟩ := mobiusN_det_and_inv a b c d c_m d_m hb hd hcd
  have hNdet : N.det ≠ 0 := hNdet_pos.ne'
  change N⁻¹ = _ at hNinv
  obtain ⟨hΩ'_eq, hX'Y', hZ'T'⟩ :=
    mobius_omega_covariance a b c d X Y Z T c_m d_m hb hd hcd hXY hZT
  change Ω' = _ at hΩ'_eq
  obtain ⟨hM'_eq, hb', hd', hne'⟩ :=
    mobius_M_covariance a b c d a_m b_m c_m d_m hb hd hne hdet_m
  change M' = _ at hM'_eq
  have hNΩ : N.transpose * Ω = Ω * N := by
    simp only [N, Matrix.transpose_add, Matrix.transpose_smul, Matrix.transpose_one,
      Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
      Matrix.one_mul, Matrix.mul_one, hMΩ]
  have hSA' : skewForm Ω' A' = N⁻¹.transpose * skewForm Ω A * N⁻¹ :=
    mobius_skewForm_covariance Ω N A hNdet hNΩ
  have hSD' : skewForm Ω' D' = N⁻¹.transpose * skewForm Ω D * N⁻¹ :=
    mobius_skewForm_covariance Ω N D hNdet hNΩ
  have hpfA' : pfaffian4 (skewForm Ω' A') = 0 := by
    rw [hSA', hNinv, spectralBlocks_congruence_pfaffian4 _ _ _ _ _
      (skewForm_transpose Ω A hΩ_symm), hpfA, mul_zero]
  have hB' : pfaffianBilinear (skewForm Ω' A') (skewForm Ω' D') ≠ 0 := by
    rw [hSA', hSD', hNinv, spectralBlocks_congruence_pfaffianBilinear _ _ _ _ _ _
      (skewForm_transpose Ω A hΩ_symm) (skewForm_transpose Ω D hΩ_symm), ← hNinv,
      Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
    exact mul_ne_zero (inv_ne_zero hNdet) hB
  obtain ⟨hu0, hu1⟩ := mobius_null_covariance M Ω a_m b_m c_m d_m w hNdet hw0 hw1_null
  change (Ω' *ᵥ u) ⬝ᵥ u = 0 at hu0
  change (Ω' *ᵥ u) ⬝ᵥ (M' *ᵥ u) = 0 at hu1
  have hUu : uFactor M' Ω' u (incidenceVector Ω' A' u) ≠ 0 := by
    rw [mobius_uFactor_covariance M Ω A a_m b_m c_m d_m w hdet_m hΩ_symm hMΩ hNdet]
    exact mul_ne_zero (inv_ne_zero hNdet) hUw
  have hp3' : divisionCoefficients M' A' u 3 = 0 := by
    rw [mobius_divisionCoefficients_3 a b c d a_m b_m c_m d_m hb hd hdet_m A w hwc]
    change N.det * (c_m * p₂ + (d_m + c_m * M.trace) * p₃) = 0
    have hkill : c_m * p₂ + (d_m + c_m * M.trace) * p₃ = 0 := by
      dsimp [c_m, d_m, α, β]; ring
    rw [hkill, mul_zero]
  have hdivA' : IsDivisionTriple M' A' :=
    mobius_isDivisionTriple M A a_m b_m c_m d_m hdet_m hNdet hdivA
  have huc : (realKrylov M' u).det ≠ 0 := by
    rw [hM'_eq, spectral_realKrylov_det]
    have hu1_norm : u 0 ^ 2 + u 1 ^ 2 = mobiusDenom a b c_m d_m * (w 0 ^ 2 + w 1 ^ 2) := by
      simp [u, N, M, spectralBlocks, mobiusDenom, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
    have hu2_norm : u 2 ^ 2 + u 3 ^ 2 = mobiusDenom c d c_m d_m * (w 2 ^ 2 + w 3 ^ 2) := by
      simp [u, N, M, spectralBlocks, mobiusDenom, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
    rw [hu1_norm, hu2_norm]
    exact mul_ne_zero
      (mul_ne_zero
        (mul_ne_zero
          (mul_ne_zero hb'.ne' hd'.ne')
          (mul_pos (mobiusDenom_pos a b c_m d_m hb hcd) hw1).ne')
        (mul_pos (mobiusDenom_pos c d c_m d_m hd hcd) hw2).ne')
      (spectralDiscriminant_pos _ _ _ _ hb' hd' hne').ne'
  -- Step 3: connect to DivisionBetaNegativitySealed + RealC3NullToAbsorptionComplete
  have hη_inf : etaInfinity M' Ω' A' u (incidenceVector Ω' A' u) < 0 := by
    have h := division_eta_neg_of_f3_zero_U_ne_zero _ _ _ _ hb' hd' hne' Ω' A'
      (by rwa [← hM'_eq]) u (incidenceVector Ω' A' u)
      (by rwa [← hM'_eq]) hu0 (by rwa [← hM'_eq])
      (incidenceVector_null Ω' A' u) (by rwa [← hM'_eq]) (by rwa [← hM'_eq])
    rwa [← hM'_eq] at h
  have hΩ'_symm : Ω'.transpose = Ω' := by
    rw [hΩ'_eq]; exact (quadricOmega_symmetrizes 0 0 0 0 _ _ _ _).1
  have hΩ'_det : Ω'.det ≠ 0 := by
    rw [hΩ'_eq, quadricOmega_det]; exact (mul_pos hX'Y' hZ'T').ne'
  have hM'_self : M'.transpose * Ω' = Ω' * M' := by
    rw [hΩ'_eq, hM'_eq]; exact (quadricOmega_symmetrizes _ _ _ _ _ _ _ _).2.symm
  have hM'_no_real : ∀ r : ℝ, (M' - r • 1).det ≠ 0 := by
    rw [hM'_eq]; exact spectralBlocks_no_real_eigenvalue _ _ _ _ hb' hd'
  have hη_c3 : realC3Eta M' Ω' A' u (incidenceVector Ω' A' u) < 0 := by
    rwa [← etaInfinity_eq_realC3Eta M' Ω' A' u (incidenceVector Ω' A' u) hΩ'_symm hu0 hu1]
  have hSA'_ne : skewForm Ω' A' ≠ 0 := fun h0 => hB' (by simp [pfaffianBilinear, h0])
  obtain ⟨e₁, e₂, ρ, hρ_ne, he₁, he₂, hV_fact⟩ :=
    volumeDual_rank2_factorization (skewForm Ω' A')
      (skewForm_transpose Ω' A' hΩ'_symm) hSA'_ne hpfA'
  have htrans : e₁ ⬝ᵥ (skewForm Ω' D' *ᵥ e₂) ≠ 0 := by
    have hp := pfaffianBilinear_of_volumeDual_factor (skewForm Ω' A') (skewForm Ω' D')
      e₁ e₂ ρ (skewForm_transpose Ω' A' hΩ'_symm) (skewForm_transpose Ω' D' hΩ'_symm) hV_fact
    intro hz; rw [hz, mul_zero] at hp; exact hB' (by linarith)
  have hinc_eq : incidenceVector Ω' A' u =
      ρ • (((Ω' *ᵥ u) ⬝ᵥ e₂) • e₁ - ((Ω' *ᵥ u) ⬝ᵥ e₁) • e₂) := by
    unfold incidenceVector
    rw [hV_fact, Matrix.smul_mulVec, Matrix.sub_mulVec,
      Matrix.vecMulVec_mulVec, Matrix.vecMulVec_mulVec]
    simp only [op_smul_eq_smul, dotProduct_comm (Ω' *ᵥ u)]
  have hη_e : realC3Eta M' Ω' A' u
      (((Ω' *ᵥ u) ⬝ᵥ e₂) • e₁ - ((Ω' *ᵥ u) ⬝ᵥ e₁) • e₂) < 0 := by
    rw [hinc_eq, FourSlice.realC3Eta_smul_right] at hη_c3
    exact neg_of_mul_neg_right hη_c3 (sq_nonneg ρ)
  have hnull0 : FourSlice.nullMoment Ω' M' u 0 = 0 := by
    simpa [FourSlice.nullMoment, dotProduct_comm] using hu0
  have hnull1 : FourSlice.nullMoment Ω' M' u 1 = 0 := by
    have hsym : u ⬝ᵥ (Ω' *ᵥ (M' *ᵥ u)) = (Ω' *ᵥ u) ⬝ᵥ (M' *ᵥ u) := by
      have := Matrix.dotProduct_transpose_mulVec Ω' u (M' *ᵥ u)
      rw [hΩ'_symm] at this; rw [this, dotProduct_comm]
    simp only [FourSlice.nullMoment, pow_one, hsym, hu1]
  have hrank' : HasRankLe (fun i : Fin 4 => ![1, M', A', D'] i) 8 :=
    FourSlice.hasRankLe_eight_of_null_eta_neg Ω' M' A' D' u e₁ e₂
      hΩ'_symm hΩ'_det hM'_self hM'_no_real he₁ he₂ hSA'_ne htrans hnull0 hnull1 hη_e
  exact slice_undo_left2 M A D N a_m b_m c_m d_m hdet_m hNdet rfl hrank'

/-- **Universal Simple-Root Möbius Rank-8 Theorem**:
for any simple-spectrum real division 4-space `⟨1, spectralBlocks a b c d, A, D⟩`
(`0 < b`, `0 < d`, `a ≠ c ∨ b ≠ d`), if there exists a block symmetrizer
`Ω = quadricOmega X Y Z T` with strictly positive pencil Pfaffian discriminant
`Δ_M(Ω) = B_{A,D}(Ω)^2 - Q_A(Ω) Q_D(Ω) > 0`, then `HasRankLe ![1, M, A, D] 8`. -/
public theorem hasRankLe_eight_of_simple_division_discriminant_pos
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat) (hdiv : IsDivisionFourSpace (spectralBlocks a b c d) A D)
    (X Y Z T : ℝ)
    (hΔ : 0 < pencilPfaffianDiscriminant (quadricOmega X Y Z T) A D) :
    HasRankLe (fun i : Fin 4 => ![1, spectralBlocks a b c d, A, D] i) 8 := by
  let M := spectralBlocks a b c d
  let Ω := quadricOmega X Y Z T
  let QA := pfaffian4 (skewForm Ω A)
  let QD := pfaffian4 (skewForm Ω D)
  let B := pfaffianBilinear (skewForm Ω A) (skewForm Ω D)
  have hΔ' : 0 < B ^ 2 - QA * QD := hΔ
  have hskew_lin (x y : ℝ) :
      skewForm Ω (x • A + y • D) = x • skewForm Ω A + y • skewForm Ω D := by
    simp only [skewForm, Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add,
      Matrix.transpose_smul, Matrix.add_mul, Matrix.smul_mul]
    module
  have hpf_lin (x y : ℝ) :
      pfaffian4 (skewForm Ω (x • A + y • D)) = x ^ 2 * QA + 2 * x * y * B + y ^ 2 * QD := by
    rw [hskew_lin]; simp [QA, QD, B, pfaffian4, pfaffian, pfaffianBilinear]; ring
  have hbil_lin (x₀ y₀ x₁ y₁ : ℝ) :
      pfaffianBilinear (skewForm Ω (x₀ • A + y₀ • D)) (skewForm Ω (x₁ • A + y₁ • D)) =
        x₀ * x₁ * QA + (x₀ * y₁ + x₁ * y₀) * B + y₀ * y₁ * QD := by
    rw [hskew_lin, hskew_lin]; simp [QA, QD, B, pfaffian, pfaffianBilinear]; ring
  have hex_root : ∃ x₀ y₀ x₁ y₁ : ℝ,
      x₀ * y₁ - x₁ * y₀ ≠ 0 ∧
      pfaffian4 (skewForm Ω (x₀ • A + y₀ • D)) = 0 ∧
      pfaffianBilinear (skewForm Ω (x₀ • A + y₀ • D)) (skewForm Ω (x₁ • A + y₁ • D)) ≠ 0 := by
    by_cases hQA : QA = 0
    · refine ⟨1, 0, 0, 1, by norm_num, ?_, ?_⟩
      · rw [hpf_lin, hQA]; ring
      · rw [hbil_lin, hQA]
        have hBne : B ≠ 0 := fun h0 => by rw [h0, hQA] at hΔ'; norm_num at hΔ'
        simpa using hBne
    · let δ := Real.sqrt (B ^ 2 - QA * QD)
      have hδ_pos : 0 < δ := Real.sqrt_pos.mpr hΔ'
      have hδ_sq : δ ^ 2 = B ^ 2 - QA * QD := Real.sq_sqrt hΔ'.le
      refine ⟨-B + δ, QA, 1, 0, by simpa using hQA, ?_, ?_⟩
      · rw [hpf_lin]; linear_combination QA * hδ_sq
      · rw [hbil_lin]
        have heq : (-B + δ) * 1 * QA + ((-B + δ) * 0 + 1 * QA) * B + QA * 0 * QD = δ * QA := by
          ring
        rw [heq]; exact mul_ne_zero hδ_pos.ne' hQA
  obtain ⟨x₀, y₀, x₁, y₁, hdet_xy, hpf₁, hB₁⟩ := hex_root
  let A₁ := x₀ • A + y₀ • D
  let D₁ := x₁ • A + y₁ • D
  have hdiv₁ : IsDivisionFourSpace M A₁ D₁ := by
    intro r s t u hne4
    have hcomb :
        r • (1 : Mat) + s • M + t • A₁ + u • D₁ =
          r • (1 : Mat) + s • M + (t * x₀ + u * x₁) • A + (t * y₀ + u * y₁) • D := by
      dsimp only [A₁, D₁]; module
    rw [hcomb]
    apply hdiv
    by_contra! hz
    have ht : t = 0 :=
      (mul_eq_zero.mp (by linear_combination y₁ * hz.2.2.1 - x₁ * hz.2.2.2 :
        (x₀ * y₁ - x₁ * y₀) * t = 0)).resolve_left hdet_xy
    have hu : u = 0 :=
      (mul_eq_zero.mp (by linear_combination -y₀ * hz.2.2.1 + x₀ * hz.2.2.2 :
        (x₀ * y₁ - x₁ * y₀) * u = 0)).resolve_left hdet_xy
    rcases hne4 with h | h | h | h
    · exact h hz.1
    · exact h hz.2.1
    · exact h ht
    · exact h hu
  have hrank₁ : HasRankLe (fun i : Fin 4 => ![1, M, A₁, D₁] i) 8 :=
    hasRankLe_eight_of_simple_division_simple_root a b c d hb hd hne A₁ D₁ hdiv₁
      X Y Z T hpf₁ hB₁
  exact slice_undo_right2 M A D x₀ y₀ x₁ y₁ hdet_xy hrank₁


end Maxrank444.Real.Div443
