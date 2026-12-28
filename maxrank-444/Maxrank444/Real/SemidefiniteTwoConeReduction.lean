module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
import Maxrank444.Real.SemidefiniteTwoConeVertexMode2
import Maxrank444.Real.SemidefiniteFiniteZerosClosure
import Maxrank444.Real.R60ConeVertexAndR43Thm2Closure
import Mathlib.Tactic

/-!
Algebraic lemmas for the two-cone reduction, including the finite-zero handler
for an already extracted mode-two family.
-/

noncomputable section
namespace Maxrank444.Real
namespace SemidefiniteTwoConeReduction

/-- Translation invariance along two directions gives invariance along their span. -/
public theorem det_add_two_cone_directions (T : Tensor3 ℝ 4 4 4)
    (p q : Fin 4 → ℝ)
    (hp : ∀ (x : Fin 4 → ℝ) (s : ℝ), (leafMatrix T (x + s • p)).det = (leafMatrix T x).det)
    (hq : ∀ (x : Fin 4 → ℝ) (s : ℝ), (leafMatrix T (x + s • q)).det = (leafMatrix T x).det)
    (x : Fin 4 → ℝ) (s t : ℝ) :
    (leafMatrix T (x + (s • p + t • q))).det = (leafMatrix T x).det := by
  rw [← add_assoc, hq, hp]

/-- The identity in the slice span supplies a point with determinant one. -/
public theorem exists_det_one (T : Tensor3 ℝ 4 4 4)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T)) :
    ∃ x : Fin 4 → ℝ, (leafMatrix T x).det = 1 := by
  obtain ⟨x, hx⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp h1
  exact ⟨x, by change (∑ k, x k • T k).det = 1; rw [hx, Matrix.det_one]⟩

/-- Nondegeneracy excludes every singular frontal hyperplane. -/
public theorem not_singular_hyperplane (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T)
    (φ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) :
    ¬ (∀ x : Fin 4 → ℝ, φ x = 0 → (leafMatrix T x).det = 0) := by
  intro hφ
  exact hnd (Or.inr (Or.inr (Or.inr (Or.inl ⟨φ, hφ⟩))))

/-- A polynomial factor of a nonzero constant polynomial has no quadratic term. -/
public theorem coeff_two_eq_zero_of_constant_product
    (p q : Polynomial ℝ) (c : ℝ) (hc : c ≠ 0)
    (h : ∀ t : ℝ, p.eval t * q.eval t = c) : p.coeff 2 = 0 := by
  have hpq : p * q = Polynomial.C c := by
    apply Polynomial.funext
    intro t
    simpa only [Polynomial.eval_mul, Polynomial.eval_C] using h t
  have hne : p * q ≠ 0 := by rw [hpq]; exact Polynomial.C_ne_zero.mpr hc
  have hdeg := Polynomial.natDegree_mul (left_ne_zero_of_mul hne)
    (right_ne_zero_of_mul hne)
  rw [hpq, Polynomial.natDegree_C] at hdeg
  apply Polynomial.coeff_eq_zero_of_natDegree_lt
  omega

/-- A definite binary factor cannot move in a nonconstant direction while its
product with a polynomial stays a nonzero constant. -/
public theorem binary_direction_eq_zero_of_constant_product
    (a b c u v du dv value : ℝ)
    (hdef : ∀ x y : ℝ, a * x ^ 2 + b * x * y + c * y ^ 2 = 0 → x = 0 ∧ y = 0)
    (hvalue : value ≠ 0) (q : Polynomial ℝ)
    (h : ∀ t : ℝ,
      (a * (u + t * du) ^ 2 + b * (u + t * du) * (v + t * dv) +
        c * (v + t * dv) ^ 2) * q.eval t = value) :
    du = 0 ∧ dv = 0 := by
  let p : Polynomial ℝ :=
    Polynomial.C (a * u ^ 2 + b * u * v + c * v ^ 2) +
    Polynomial.C (2 * a * u * du + b * (u * dv + du * v) + 2 * c * v * dv) *
      Polynomial.X +
    Polynomial.C (a * du ^ 2 + b * du * dv + c * dv ^ 2) * Polynomial.X ^ 2
  have hp := coeff_two_eq_zero_of_constant_product p q value hvalue (by
    intro t
    simp only [p, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C,
      Polynomial.eval_X, Polynomial.eval_pow]
    convert h t using 1; ring)
  apply hdef du dv
  norm_num only [p, Polynomial.coeff_add, Polynomial.coeff_C,
    Polynomial.coeff_C_mul_X, Polynomial.coeff_C_mul_X_pow] at hp
  simp only [ite_false, ite_true, zero_add] at hp
  exact hp

/-- Independence of the last variable kills all three mixed/last coefficients
of the second quadratic when the binary factor is nonzero on both axes. -/
public theorem last_coefficients_eq_zero
    (F : ℝ → ℝ → ℝ) (a b c d e f : ℝ)
    (h10 : F 1 0 ≠ 0) (h01 : F 0 1 ≠ 0)
    (h : ∀ u v w : ℝ,
      F u v * (a * u ^ 2 + b * u * v + c * v ^ 2 +
        d * u * w + e * v * w + f * w ^ 2) =
      F u v * (a * u ^ 2 + b * u * v + c * v ^ 2)) :
    d = 0 ∧ e = 0 ∧ f = 0 := by
  have hplus := mul_left_cancel₀ h10 (h 1 0 1)
  have hminus := mul_left_cancel₀ h10 (h 1 0 (-1))
  have hother := mul_left_cancel₀ h01 (h 0 1 1)
  norm_num at hplus hminus hother
  exact ⟨by linarith, by linarith, by linarith⟩

/-- A binary quadratic without a nonzero real zero has negative discriminant. -/
public theorem binary_discriminant_neg (a b c : ℝ)
    (hz : ∀ x y : ℝ, a * x ^ 2 + b * x * y + c * y ^ 2 = 0 → x = 0 ∧ y = 0) :
    b ^ 2 - 4 * a * c < 0 := by
  have ha : a ≠ 0 := by
    intro ha
    have hh := (hz 1 0 (by simp [ha])).1
    norm_num at hh
  by_contra hneg
  have hnonneg : 0 ≤ b ^ 2 - 4 * a * c := le_of_not_gt hneg
  have hs := Real.sq_sqrt hnonneg
  have hr : a * (-b + Real.sqrt (b ^ 2 - 4 * a * c)) ^ 2 +
      b * (-b + Real.sqrt (b ^ 2 - 4 * a * c)) * (2 * a) +
      c * (2 * a) ^ 2 = 0 := by
    linear_combination a * hs
  exact (mul_ne_zero two_ne_zero ha) (hz _ _ hr).2

/-- In case (2,3), a second cone direction has only a last component,
and the second quadratic has no last-variable coefficients. -/
public theorem case23_second_direction
    (a b c A B C D E H du dv dw : ℝ)
    (hdef : ∀ x y : ℝ, a * x ^ 2 + b * x * y + c * y ^ 2 = 0 → x = 0 ∧ y = 0)
    (hne : du ≠ 0 ∨ dv ≠ 0 ∨ dw ≠ 0)
    (hvalue : ∃ u v w : ℝ,
      (a * u ^ 2 + b * u * v + c * v ^ 2) *
        (A * u ^ 2 + B * u * v + C * v ^ 2 + D * u * w + E * v * w + H * w ^ 2) ≠ 0)
    (hinv : ∀ u v w t : ℝ,
      (a * (u + t * du) ^ 2 + b * (u + t * du) * (v + t * dv) +
        c * (v + t * dv) ^ 2) *
      (A * (u + t * du) ^ 2 + B * (u + t * du) * (v + t * dv) +
        C * (v + t * dv) ^ 2 + D * (u + t * du) * (w + t * dw) +
        E * (v + t * dv) * (w + t * dw) + H * (w + t * dw) ^ 2) =
      (a * u ^ 2 + b * u * v + c * v ^ 2) *
        (A * u ^ 2 + B * u * v + C * v ^ 2 + D * u * w + E * v * w + H * w ^ 2)) :
    du = 0 ∧ dv = 0 ∧ dw ≠ 0 ∧ D = 0 ∧ E = 0 ∧ H = 0 := by
  obtain ⟨u, v, w, huv⟩ := hvalue
  let G (x y z : ℝ) :=
    A * x ^ 2 + B * x * y + C * y ^ 2 + D * x * z + E * y * z + H * z ^ 2
  let q : Polynomial ℝ := Polynomial.C (G u v w) +
    Polynomial.C (2 * A * u * du + B * (u * dv + du * v) + 2 * C * v * dv +
      D * (u * dw + du * w) + E * (v * dw + dv * w) + 2 * H * w * dw) * Polynomial.X +
    Polynomial.C (G du dv dw) * Polynomial.X ^ 2
  have hq (t : ℝ) : q.eval t = G (u + t * du) (v + t * dv) (w + t * dw) := by
    simp only [q, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C,
      Polynomial.eval_X, Polynomial.eval_pow]
    dsimp [G]
    ring
  obtain ⟨hdu, hdv⟩ := binary_direction_eq_zero_of_constant_product a b c u v du dv
    ((a * u ^ 2 + b * u * v + c * v ^ 2) * G u v w) hdef huv q (by
      intro t
      rw [hq]
      exact hinv u v w t)
  have hdw : dw ≠ 0 := by simpa [hdu, hdv] using hne
  have hw (x y z : ℝ) :
      (a * x ^ 2 + b * x * y + c * y ^ 2) * G x y z =
      (a * x ^ 2 + b * x * y + c * y ^ 2) * G x y 0 := by
    simpa [hdu, hdv, div_mul_cancel₀ z hdw, G] using hinv x y 0 (z / dw)
  have h10 : a * (1 : ℝ) ^ 2 + b * 1 * 0 + c * 0 ^ 2 ≠ 0 := by
    intro hh
    have hh1 := (hdef 1 0 hh).1
    norm_num at hh1
  have h01 : a * (0 : ℝ) ^ 2 + b * 0 * 1 + c * 1 ^ 2 ≠ 0 := by
    intro hh
    have hh1 := (hdef 0 1 hh).2
    norm_num at hh1
  obtain ⟨hD, hE, hH⟩ := last_coefficients_eq_zero
    (fun x y => a * x ^ 2 + b * x * y + c * y ^ 2) A B C D E H h10 h01
    (fun x y z => by simpa [G] using hw x y z)
  exact ⟨hdu, hdv, hdw, hD, hE, hH⟩

/-- Once the explicit invertible family is extracted, the box hypothesis
supplies exactly the finite-zero handler required by the mode-two theorem. -/
private theorem equivalent_family_hasRankLe_eight_of_box
    (P : TwoConeVertexMode2.Parameters) (T : Tensor3 ℝ 4 4 4)
    (L R C : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : L.det ≠ 0) (hR : R.det ≠ 0) (hC : C.det ≠ 0)
    (heq : ∀ k, L * (∑ j, C k j • T j) * R = P.tensor k)
    (hF : P.discF < 0) (hG : P.discG < 0)
    (hBox : ∀ U : Tensor3 ℝ 4 4 4,
      (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix U x).det) →
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range U) →
      ¬ IsDegenerateSemidefinite U →
      ¬ IsEverywhereRepeatedNormalized U →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox U → HasRankLe U 8) :
    HasRankLe T 8 := by
  exact P.hasRankLe_eight_of_equivalent_family T L R C hL hR hC heq hF hG
    (fun U hnnU h1U hndU hnerU hfinU =>
      semidefinite_finiteZeros_hasRankLe_eight U hnnU h1U hndU hnerU hfinU hBox)

end SemidefiniteTwoConeReduction
end Maxrank444.Real
