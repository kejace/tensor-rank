module

public import Maxrank444.Real.M2CSingularReduction
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Topology.Instances.Matrix
import Mathlib.Tactic

/-!
# S2 discriminants and S3 bordered determinant algebra

The polynomial identities below use arbitrary real blocks. The boundary lemma
produces an actual positive-discriminant point, rather than a limit of tensor
rank decompositions. The final rank consequences require further spectral and
completion arguments; they are not asserted by the algebraic lemmas here.

Remaining obligations include the spectral implication from positive S2
discriminant to rank eight, the two nondivisibility branches of Theorem 4.2,
and all three cases of the S3 completion existence theorem and its rank-eight
corollary. No theorem below asserts these unfinished rank conclusions.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real

open Matrix Filter Set
open scoped Topology

abbrev S2Matrix := Matrix (Fin 2) (Fin 2) ℝ
abbrev S2Parameters := Fin 3 → ℝ

/-- Arbitrary linear block slices in the three complementary slice parameters. -/
structure S2BlockData where
  P : S2Parameters →ₗ[ℝ] S2Matrix
  Q : S2Parameters →ₗ[ℝ] S2Matrix
  R : S2Parameters →ₗ[ℝ] S2Matrix
  T : S2Parameters →ₗ[ℝ] S2Matrix

namespace S2BlockData

def q (D : S2BlockData) (x : S2Parameters) : ℝ := (D.T x).det

def V (D : S2BlockData) (x : S2Parameters) : S2Matrix :=
  D.Q x * (D.T x).adjugate * D.R x

def h (D : S2BlockData) (x : S2Parameters) : ℝ := (D.V x).trace

def k (D : S2BlockData) (x : S2Parameters) : ℝ :=
  ((D.P x).adjugate * D.V x).trace - (D.Q x).det * (D.R x).det

def N (D : S2BlockData) (x : S2Parameters) : S2Matrix :=
  D.q x • D.P x - D.V x

def F (D : S2BlockData) (x : S2Parameters) : ℝ :=
  ((D.N x).trace) ^ 2 - 4 * (D.N x).det

end S2BlockData

/-- Equation (4.1), with no invertibility or rank assumptions on any block. -/
public theorem s2_discriminant_identity (D : S2BlockData) (x : S2Parameters) :
    D.F x = D.h x ^ 2 + D.q x * (-2 * (D.P x).trace * D.h x + 4 * D.k x) +
      D.q x ^ 2 * (((D.P x).trace) ^ 2 - 4 * (D.P x).det) := by
  simp only [S2BlockData.F, S2BlockData.N, S2BlockData.h, S2BlockData.k,
    S2BlockData.V, S2BlockData.q, Matrix.trace_fin_two, Matrix.det_fin_two,
    Matrix.adjugate_fin_two, Matrix.mul_apply, Fin.sum_univ_two,
    Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul,
    Matrix.of_apply]
  dsimp
  ring

/-- The sextic is a square on the lower determinant boundary. -/
public theorem s2_discriminant_on_boundary (D : S2BlockData) (a : S2Parameters)
    (ha : D.q a = 0) : D.F a = D.h a ^ 2 := by
  rw [s2_discriminant_identity, ha]
  ring

/-- Positivity at the boundary does not require a separate lower-rank assumption. -/
public theorem s2_discriminant_pos_on_boundary (D : S2BlockData) (a : S2Parameters)
    (ha : D.q a = 0) (hh : D.h a ≠ 0) : 0 < D.F a := by
  rw [s2_discriminant_on_boundary D a ha]
  exact sq_pos_of_ne_zero hh

/-- A nonzero real polynomial misses its zero set in every neighborhood of zero. -/
private theorem polynomial_escape (p : Polynomial ℝ) (hp : p ≠ 0)
    (f : ℝ → ℝ) (hf : Continuous f) (hpos : 0 < f 0) :
    ∃ t : ℝ, p.eval t ≠ 0 ∧ 0 < f t := by
  have he : ∀ᶠ t in 𝓝 (0 : ℝ), 0 < f t :=
    hf.continuousAt.eventually (isOpen_Ioi.mem_nhds hpos)
  obtain ⟨ε, hε, heps⟩ := Metric.eventually_nhds_iff.mp he
  have hi : (Ioo (-ε) ε).Infinite := Set.Ioo_infinite (by linarith)
  obtain ⟨t, ht, hn⟩ := (hi.sdiff (Polynomial.finite_setOfPred_isRoot hp)).nonempty
  refine ⟨t, hn, heps ?_⟩
  rw [Real.dist_eq, sub_zero, abs_lt]
  exact ht

/-- The determinant restricted to the affine line joining two parameter points. -/
private def s2LineDet (D : S2BlockData) (a b : S2Parameters) : Polynomial ℝ :=
  let e (i j : Fin 2) := Polynomial.C (D.T a i j) +
    Polynomial.X * Polynomial.C (D.T (b - a) i j)
  e 0 0 * e 1 1 - e 0 1 * e 1 0

private theorem s2LineDet_eval (D : S2BlockData) (a b : S2Parameters) (t : ℝ) :
    (s2LineDet D a b).eval t = D.q (a + t • (b - a)) := by
  simp [s2LineDet, S2BlockData.q, Matrix.det_fin_two, map_add, map_smul,
    Matrix.add_apply, Matrix.smul_apply]

/-- The elementary boundary escape step of Theorem 4.1: an actual split-test witness. -/
public theorem s2_boundary_escape_pos_F (D : S2BlockData)
    (hq : ∃ b, D.q b ≠ 0) (hh : ∃ a, D.q a = 0 ∧ D.h a ≠ 0) :
    ∃ x, D.q x ≠ 0 ∧ 0 < D.F x := by
  obtain ⟨b, hb⟩ := hq
  obtain ⟨a, ha, hh⟩ := hh
  have hp : s2LineDet D a b ≠ 0 := by
    intro hz
    have he := s2LineDet_eval D a b 1
    simp only [hz, Polynomial.eval_zero, one_smul, add_sub_cancel] at he
    exact hb he.symm
  have hf : Continuous (fun t : ℝ ↦ D.F (a + t • (b - a))) := by
    unfold S2BlockData.F S2BlockData.N S2BlockData.V S2BlockData.q
    simp [Matrix.adjugate_fin_two, Matrix.trace_fin_two, Matrix.det_fin_two,
      Matrix.mul_apply, Fin.sum_univ_two, Matrix.sub_apply, Matrix.smul_apply,
      map_add, map_smul]
    fun_prop
  obtain ⟨t, ht, hft⟩ := polynomial_escape (s2LineDet D a b) hp
    (fun t ↦ D.F (a + t • (b - a))) hf
    (by simpa using s2_discriminant_pos_on_boundary D a ha hh)
  exact ⟨a + t • (b - a), (s2LineDet_eval D a b t) ▸ ht, hft⟩

/-- The first exact factorization used in Theorem 4.2. -/
public theorem s2_discriminant_factor_of_h_divisible (D : S2BlockData)
    (x : S2Parameters) (a : ℝ) (hh : D.h x = D.q x * a) :
    D.F x = D.q x * (4 * D.k x + D.q x *
      (((D.P x).trace - a) ^ 2 - 4 * (D.P x).det)) := by
  rw [s2_discriminant_identity, hh]
  ring

/-- The exact quadratic reduction when both divisions succeed (Theorem 4.2(3)). -/
public theorem s2_discriminant_factor_of_divisibility (D : S2BlockData)
    (x : S2Parameters) (a b : ℝ)
    (hh : D.h x = D.q x * a) (hk : D.k x = D.q x * b) :
    D.F x = D.q x ^ 2 *
      (((D.P x).trace - a) ^ 2 - 4 * (D.P x).det + 4 * b) := by
  rw [s2_discriminant_factor_of_h_divisible D x a hh, hk]
  ring

/-- At every regular lower block, positivity is exactly positivity of the reduced form. -/
public theorem s2_pos_F_iff_reduced_pos (D : S2BlockData)
    (x : S2Parameters) (a b : ℝ) (hq : D.q x ≠ 0)
    (hh : D.h x = D.q x * a) (hk : D.k x = D.q x * b) :
    0 < D.F x ↔ 0 < ((D.P x).trace - a) ^ 2 - 4 * (D.P x).det + 4 * b := by
  rw [s2_discriminant_factor_of_divisibility D x a b hh hk]
  exact mul_pos_iff_of_pos_left (sq_pos_of_ne_zero hq)

/-- Nonvanishing of the lower determinant is dense in any positive region. -/
public theorem s2_nonzero_in_positive_region (D : S2BlockData) (g : S2Parameters → ℝ)
    (hg : Continuous g) (hq : ∃ b, D.q b ≠ 0) (ha : ∃ a, 0 < g a) :
    ∃ x, D.q x ≠ 0 ∧ 0 < g x := by
  obtain ⟨b, hb⟩ := hq
  obtain ⟨a, ha⟩ := ha
  have hp : s2LineDet D a b ≠ 0 := by
    intro hz
    have he := s2LineDet_eval D a b 1
    simp only [hz, Polynomial.eval_zero, one_smul, add_sub_cancel] at he
    exact hb he.symm
  have hc : Continuous (fun t : ℝ ↦ g (a + t • (b - a))) := by fun_prop
  obtain ⟨t, ht, hgt⟩ := polynomial_escape (s2LineDet D a b) hp
    (fun t ↦ g (a + t • (b - a))) hc (by simpa using ha)
  exact ⟨a + t • (b - a), (s2LineDet_eval D a b t) ▸ ht, hgt⟩

/-- The positive-test equivalence in Theorem 4.2(3), including points where `q = 0`. -/
public theorem s2_positive_test_iff_of_divisibility (D : S2BlockData)
    (a b : S2Parameters → ℝ) (hq : ∃ x, D.q x ≠ 0)
    (hh : ∀ x, D.h x = D.q x * a x) (hk : ∀ x, D.k x = D.q x * b x)
    (hg : Continuous (fun x ↦ ((D.P x).trace - a x) ^ 2 -
      4 * (D.P x).det + 4 * b x)) :
    (∃ x, D.q x ≠ 0 ∧ 0 < D.F x) ↔
      ∃ x, 0 < ((D.P x).trace - a x) ^ 2 - 4 * (D.P x).det + 4 * b x := by
  constructor
  · rintro ⟨x, hx, hf⟩
    exact ⟨x, (s2_pos_F_iff_reduced_pos D x (a x) (b x) hx (hh x) (hk x)).mp hf⟩
  · intro hpos
    obtain ⟨x, hx, hgx⟩ := s2_nonzero_in_positive_region D _ hg hq hpos
    exact ⟨x, hx, (s2_pos_F_iff_reduced_pos D x (a x) (b x) hx (hh x) (hk x)).mpr hgx⟩

/-- A bordered matrix with vanishing lower right entry. -/
def s3Bordered {K : Type*} [Zero K]
    (B : Matrix (Fin 3) (Fin 3) K) (u v : Fin 3 → K) : Matrix (Fin 4) (Fin 4) K :=
  !![B 0 0, B 0 1, B 0 2, u 0;
     B 1 0, B 1 1, B 1 2, u 1;
     B 2 0, B 2 1, B 2 2, u 2;
     v 0, v 1, v 2, 0]

/-- The linear coefficient in the free diagonal adjustment parameter. -/
def s3DiagonalLinearCoeff {K : Type*} [CommRing K]
    (B : Matrix (Fin 3) (Fin 3) K) (u v l : Fin 3 → K) : K :=
  -B 0 0 * l 1 * u 2 * v 2 - B 0 0 * l 2 * u 1 * v 1 +
    B 0 1 * l 2 * u 1 * v 0 + B 0 2 * l 1 * u 2 * v 0 +
    B 1 0 * l 2 * u 0 * v 1 - B 1 1 * l 0 * u 2 * v 2 -
    B 1 1 * l 2 * u 0 * v 0 + B 1 2 * l 0 * u 2 * v 1 +
    B 2 0 * l 1 * u 0 * v 2 + B 2 1 * l 0 * u 1 * v 2 -
    B 2 2 * l 0 * u 1 * v 1 - B 2 2 * l 1 * u 0 * v 0

/-- Equation (6.1), in its stronger exact expansion form over any commutative ring. -/
public theorem s3_bordered_determinant_identity {K : Type*} [CommRing K]
    (B : Matrix (Fin 3) (Fin 3) K) (u v l : Fin 3 → K) (h : K) :
    (s3Bordered (B + h • Matrix.diagonal l) u v).det =
      (s3Bordered B u v).det + h * s3DiagonalLinearCoeff B u v l -
        h ^ 2 * (u 0 * v 0 * l 1 * l 2 + u 1 * v 1 * l 0 * l 2 +
          u 2 * v 2 * l 0 * l 1) := by
  simp [s3Bordered, s3DiagonalLinearCoeff, Matrix.det_succ_row_zero,
    Fin.sum_univ_four, Fin.sum_univ_three, Fin.sum_univ_two, Matrix.submatrix, Fin.succAbove, Matrix.diagonal]
  ring

/-- The coefficient of the square of the adjustment parameter is exactly (6.1). -/
public theorem s3_bordered_determinant_leading_coeff
    (B : Matrix (Fin 3) (Fin 3) ℝ) (u v l : Fin 3 → ℝ) :
    ((s3Bordered (B.map Polynomial.C + (Polynomial.X : Polynomial ℝ) •
      Matrix.diagonal (Polynomial.C ∘ l)) (Polynomial.C ∘ u) (Polynomial.C ∘ v)).det).coeff 2 =
      -(u 0 * v 0 * l 1 * l 2 + u 1 * v 1 * l 0 * l 2 + u 2 * v 2 * l 0 * l 1) := by
  rw [s3_bordered_determinant_identity]
  have hconst : (s3Bordered (B.map Polynomial.C) (Polynomial.C ∘ u)
      (Polynomial.C ∘ v)).det = Polynomial.C ((s3Bordered B u v).det) := by
    rw [Polynomial.C.map_det]
    apply congrArg Matrix.det
    ext i j
    fin_cases i <;> fin_cases j <;> simp [s3Bordered, Matrix.map_apply]
  rw [hconst]
  simp only [s3DiagonalLinearCoeff, Function.comp_apply, Matrix.map_apply]
  simp only [← Polynomial.C_mul, ← Polynomial.C_add, ← Polynomial.C_sub, ← Polynomial.C_neg]
  simp [Polynomial.coeff_X_mul, Polynomial.coeff_X_pow_mul']

/-- The crossed-support limit matrix at the double root. -/
def s3CrossedLimitMatrix (α m n a b c d l₁ l₂ z : ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  !![d, a, 0, z;
     0, l₁, 0, m;
     b, c, l₂, 0;
     α * z, 0, n, 0]

/-- The limiting quadratic in Equation (6.2), with all coefficients arbitrary. -/
public theorem s3_crossed_limit_determinant (α m n a b c d l₁ l₂ z : ℝ) :
    (s3CrossedLimitMatrix α m n a b c d l₁ l₂ z).det =
      -α * l₁ * l₂ * z ^ 2 + (n * b * l₁ + α * m * a * l₂) * z +
        m * n * (d * c - b * a) := by
  norm_num [s3CrossedLimitMatrix, Matrix.det_succ_row_zero, Fin.sum_univ_four, Fin.sum_univ_three,
    Fin.sum_univ_two, Matrix.det_fin_three, Matrix.submatrix, Fin.succAbove]
  ring

/-- Equation (6.3), the discriminant of the crossed-support limiting quadratic. -/
public theorem s3_crossed_discriminant_identity (α m n a b c d l₁ l₂ : ℝ) :
    (n * b * l₁ + α * m * a * l₂) ^ 2 -
      4 * (-α * l₁ * l₂) * (m * n * (d * c - b * a)) =
    (n * b * l₁ - α * m * a * l₂) ^ 2 + 4 * α * l₁ * l₂ * m * n * d * c := by
  ring

/-- Reciprocal-parameter rescaling removes all singular entries from the crossed pencil. -/
def s3CrossedRescaled (B : ℝ → Matrix (Fin 3) (Fin 3) ℝ)
    (M N l₁ l₂ : ℝ → ℝ) (α z r : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![B (r*z) 0 0, B (r*z) 0 1, r * B (r*z) 0 2, z;
     r * B (r*z) 1 0, l₁ (r*z), r^2 * B (r*z) 1 2, M (r*z);
     B (r*z) 2 0, B (r*z) 2 1, l₂ (r*z), 0;
     α * z, 0, N (r*z), 0]

/-- The original matrix along `s = r*z`, with diagonal scale `h = r⁻¹`. -/
def s3CrossedOriginal (B : ℝ → Matrix (Fin 3) (Fin 3) ℝ)
    (M N l₁ l₂ : ℝ → ℝ) (α z r : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![B (r*z) 0 0, B (r*z) 0 1, B (r*z) 0 2, r*z;
     B (r*z) 1 0, r⁻¹ * l₁ (r*z), B (r*z) 1 2, M (r*z);
     B (r*z) 2 0, B (r*z) 2 1, r⁻¹ * l₂ (r*z), 0;
     α * r*z, 0, N (r*z), 0]

/-- The rescaling preserves the unscaled determinant at every nonzero reciprocal scale. -/
public theorem s3_crossed_rescaled_det_eq (B : ℝ → Matrix (Fin 3) (Fin 3) ℝ)
    (M N l₁ l₂ : ℝ → ℝ) (α z r : ℝ) (hr : r ≠ 0) :
    (s3CrossedOriginal B M N l₁ l₂ α z r).det =
      (s3CrossedRescaled B M N l₁ l₂ α z r).det := by
  norm_num [s3CrossedOriginal, s3CrossedRescaled, Matrix.det_succ_row_zero,
    Fin.sum_univ_four, Fin.sum_univ_three, Fin.sum_univ_two, Matrix.det_fin_three, Matrix.submatrix, Fin.succAbove]
  field_simp [hr]

/-- Exact evaluation of the continuous extension at reciprocal scale zero. -/
public theorem s3_crossed_rescaled_zero (B : ℝ → Matrix (Fin 3) (Fin 3) ℝ)
    (M N l₁ l₂ : ℝ → ℝ) (α z : ℝ) :
    s3CrossedRescaled B M N l₁ l₂ α z 0 =
      s3CrossedLimitMatrix α (M 0) (N 0) (B 0 0 1) (B 0 2 0)
        (B 0 2 1) (B 0 0 0) (l₁ 0) (l₂ 0) z := by
  simp [s3CrossedRescaled, s3CrossedLimitMatrix]

/-- Equation (6.2) as an actual topological limit, not just a symbolic leading term. -/
public theorem s3_crossed_rescaled_limit (B : ℝ → Matrix (Fin 3) (Fin 3) ℝ)
    (M N l₁ l₂ : ℝ → ℝ) (α z : ℝ)
    (hB : Continuous B) (hM : Continuous M) (hN : Continuous N)
    (h₁ : Continuous l₁) (h₂ : Continuous l₂) :
    Tendsto (fun r ↦ (s3CrossedRescaled B M N l₁ l₂ α z r).det) (𝓝 0)
      (𝓝 (-α * l₁ 0 * l₂ 0 * z ^ 2 +
        (N 0 * B 0 2 0 * l₁ 0 + α * M 0 * B 0 0 1 * l₂ 0) * z +
        M 0 * N 0 * (B 0 0 0 * B 0 2 1 - B 0 2 0 * B 0 0 1))) := by
  have hc : Continuous (fun r ↦ (s3CrossedRescaled B M N l₁ l₂ α z r).det) := by
    unfold s3CrossedRescaled
    fun_prop
  convert hc.continuousAt.tendsto using 1
  rw [s3_crossed_rescaled_zero, s3_crossed_limit_determinant]

/-- Equation (6.2) for the original pencil on the punctured reciprocal-scale neighborhood. -/
public theorem s3_crossed_original_limit (B : ℝ → Matrix (Fin 3) (Fin 3) ℝ)
    (M N l₁ l₂ : ℝ → ℝ) (α z : ℝ)
    (hB : Continuous B) (hM : Continuous M) (hN : Continuous N)
    (h₁ : Continuous l₁) (h₂ : Continuous l₂) :
    Tendsto (fun r ↦ (s3CrossedOriginal B M N l₁ l₂ α z r).det) (𝓝[≠] 0)
      (𝓝 (-α * l₁ 0 * l₂ 0 * z ^ 2 +
        (N 0 * B 0 2 0 * l₁ 0 + α * M 0 * B 0 0 1 * l₂ 0) * z +
        M 0 * N 0 * (B 0 0 0 * B 0 2 1 - B 0 2 0 * B 0 0 1))) := by
  have he : (fun r ↦ (s3CrossedOriginal B M N l₁ l₂ α z r).det) =ᶠ[𝓝[≠] 0]
      (fun r ↦ (s3CrossedRescaled B M N l₁ l₂ α z r).det) := by
    filter_upwards [self_mem_nhdsWithin] with r hr
    exact s3_crossed_rescaled_det_eq B M N l₁ l₂ α z r hr
  exact (Filter.tendsto_congr' he).mpr
    ((s3_crossed_rescaled_limit B M N l₁ l₂ α z hB hM hN h₁ h₂).mono_left
      nhdsWithin_le_nhds)

/-- In the crossed case with `c ≠ 0`, the free diagonal value makes the discriminant positive. -/
public theorem s3_crossed_positive_discriminant_of_c_ne_zero
    (α m n a b c l₁ l₂ : ℝ) (hα : α ≠ 0) (hm : m ≠ 0) (hn : n ≠ 0)
    (hc : c ≠ 0) (h₁ : l₁ ≠ 0) (h₂ : l₂ ≠ 0) :
    ∃ d : ℝ, 0 < (n * b * l₁ - α * m * a * l₂) ^ 2 +
      4 * α * l₁ * l₂ * m * n * d * c := by
  let E := n * b * l₁ - α * m * a * l₂
  let C := 4 * α * l₁ * l₂ * m * n * c
  have hC : C ≠ 0 := by simp [C, hα, hm, hn, hc, h₁, h₂]
  refine ⟨(1 - E ^ 2) / C, ?_⟩
  have he : E ^ 2 + C * ((1 - E ^ 2) / C) = 1 := by
    field_simp
    ring
  have hid : (n * b * l₁ - α * m * a * l₂) ^ 2 +
      4 * α * l₁ * l₂ * m * n * ((1 - E ^ 2) / C) * c =
      E ^ 2 + C * ((1 - E ^ 2) / C) := by dsimp [E, C]; ring
  rw [hid, he]
  norm_num


end Maxrank444.Real
