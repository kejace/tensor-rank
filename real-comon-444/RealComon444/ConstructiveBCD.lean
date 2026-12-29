module

public import RealComon444.Defs
public import Mathlib.Algebra.Polynomial.Roots

/-!
# Constructive seven-cube bounds for real quaternary cubics

Evaluation uses the tensor convention of `Defs`: the first tensor argument is
its slice index. Polarization recovers a symmetric tensor from its cubic.
The weighted certificates below prove Lemmas B, C, D and Case I, including
their zero boundaries and the triangular reduction for Lemma D.
-/

@[expose] public section

namespace RealComon444

open TensorRankCore

/-- Evaluation of a cubic tensor on three, potentially different, vectors. -/
def evalTrilinear {n : ℕ} (T : Tensor3 ℝ n n n) (X Y Z : Fin n → ℝ) : ℝ :=
  ∑ k, ∑ i, ∑ j, T k i j * X i * Y j * Z k

/-- The homogeneous cubic associated to a tensor. -/
def evalCubic {n : ℕ} (T : Tensor3 ℝ n n n) (X : Fin n → ℝ) : ℝ :=
  evalTrilinear T X X X

theorem evalTrilinear_add_left {n : ℕ} (T : Tensor3 ℝ n n n)
    (X X' Y Z : Fin n → ℝ) :
    evalTrilinear T (X + X') Y Z =
      evalTrilinear T X Y Z + evalTrilinear T X' Y Z := by
  simp [evalTrilinear, add_mul, mul_add, Finset.sum_add_distrib]

theorem evalTrilinear_add_middle {n : ℕ} (T : Tensor3 ℝ n n n)
    (X Y Y' Z : Fin n → ℝ) :
    evalTrilinear T X (Y + Y') Z =
      evalTrilinear T X Y Z + evalTrilinear T X Y' Z := by
  simp [evalTrilinear, add_mul, mul_add, Finset.sum_add_distrib]

theorem evalTrilinear_add_right {n : ℕ} (T : Tensor3 ℝ n n n)
    (X Y Z Z' : Fin n → ℝ) :
    evalTrilinear T X Y (Z + Z') =
      evalTrilinear T X Y Z + evalTrilinear T X Y Z' := by
  simp [evalTrilinear, mul_add, Finset.sum_add_distrib]

theorem evalTrilinear_swap_left {n : ℕ} {T : Tensor3 ℝ n n n}
    (hT : IsSymmetric T) (X Y Z : Fin n → ℝ) :
    evalTrilinear T X Y Z = evalTrilinear T Y X Z := by
  unfold evalTrilinear
  apply Finset.sum_congr rfl
  intro k _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [hT.swap12]
  ring

theorem evalTrilinear_swap_outer {n : ℕ} {T : Tensor3 ℝ n n n}
    (hT : IsSymmetric T) (X Y Z : Fin n → ℝ) :
    evalTrilinear T X Y Z = evalTrilinear T Z Y X := by
  unfold evalTrilinear
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  rw [hT.swap01]
  ring

/-- The seven evaluations in the real cubic polarization identity. -/
theorem evalCubic_polarization {n : ℕ} {T : Tensor3 ℝ n n n}
    (hT : IsSymmetric T) (X Y Z : Fin n → ℝ) :
    evalCubic T (X + Y + Z) - evalCubic T (X + Y) -
      evalCubic T (X + Z) - evalCubic T (Y + Z) +
      evalCubic T X + evalCubic T Y + evalCubic T Z =
      6 * evalTrilinear T X Y Z := by
  simp only [evalCubic, evalTrilinear_add_left, evalTrilinear_add_middle,
    evalTrilinear_add_right]
  have h₁ := evalTrilinear_swap_left hT X Y Z
  have h₂ := evalTrilinear_swap_outer hT X Y Z
  have h₃ := evalTrilinear_swap_left hT Z Y X
  have h₄ := evalTrilinear_swap_outer hT Y X Z
  have h₅ := evalTrilinear_swap_left hT Z X Y
  linarith

/-- A coordinate vector, used to extract an entry after polarization. -/
def cubicBasis {n : ℕ} (i : Fin n) : Fin n → ℝ :=
  fun j => if j = i then 1 else 0

theorem evalTrilinear_basis {n : ℕ} (T : Tensor3 ℝ n n n) (k i j : Fin n) :
    evalTrilinear T (cubicBasis i) (cubicBasis j) (cubicBasis k) = T k i j := by
  classical
  simp [evalTrilinear, cubicBasis]

/-- A symmetric real tensor is determined by its cubic polynomial. -/
theorem evalCubic_injective {n : ℕ} {T₁ T₂ : Tensor3 ℝ n n n}
    (h₁ : IsSymmetric T₁) (h₂ : IsSymmetric T₂)
    (h : ∀ X, evalCubic T₁ X = evalCubic T₂ X) : T₁ = T₂ := by
  funext k i j
  have hp₁ := evalCubic_polarization h₁ (cubicBasis i) (cubicBasis j) (cubicBasis k)
  have hp₂ := evalCubic_polarization h₂ (cubicBasis i) (cubicBasis j) (cubicBasis k)
  simp only [h, evalTrilinear_basis] at hp₁ hp₂
  linarith

/-- Evaluation of a linear form given by its coefficient vector. -/
def evalLinear {n : ℕ} (v X : Fin n → ℝ) : ℝ := ∑ i, v i * X i

/-- A tensor specified by weighted cubes. -/
def weightedCubicTensor {n r : ℕ} (c : Fin r → ℝ) (L : Fin r → Fin n → ℝ) :
    Tensor3 ℝ n n n := fun k i j => ∑ l, c l * (L l i * L l j * L l k)

theorem isSymmetric_weightedCubicTensor {n r : ℕ} (c : Fin r → ℝ)
    (L : Fin r → Fin n → ℝ) : IsSymmetric (weightedCubicTensor c L) := by
  constructor <;> intro k i j <;> unfold weightedCubicTensor <;>
    apply Finset.sum_congr rfl <;> intro l _ <;> ring

theorem evalCubic_weightedCubicTensor {n r : ℕ} (c : Fin r → ℝ)
    (L : Fin r → Fin n → ℝ) (X : Fin n → ℝ) :
    evalCubic (weightedCubicTensor c L) X = ∑ l, c l * evalLinear (L l) X ^ 3 := by
  have hc : ∀ l : Fin r, c l * evalLinear (L l) X ^ 3 =
      ∑ k, ∑ i, ∑ j, c l * (L l i * L l j * L l k) * X i * X j * X k := by
    intro l
    simp only [evalLinear, pow_succ, Finset.mul_sum, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro k _
    apply Finset.sum_congr rfl
    intro i _
    apply Finset.sum_congr rfl
    intro j _
    ring
  simp only [hc, evalCubic, evalTrilinear, weightedCubicTensor, Finset.sum_mul]
  symm
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]

/-- A polynomial identity between weighted cubes gives a rank certificate. -/
theorem hasSymRankLe_of_evalCubic {n r : ℕ} {T : Tensor3 ℝ n n n}
    (hT : IsSymmetric T) (c : Fin r → ℝ) (L : Fin r → Fin n → ℝ)
    (h : ∀ X, evalCubic T X = ∑ l, c l * evalLinear (L l) X ^ 3) :
    HasSymRankLe T r := by
  have heq : T = weightedCubicTensor c L :=
    evalCubic_injective hT (isSymmetric_weightedCubicTensor c L)
      (fun X => (h X).trans (evalCubic_weightedCubicTensor c L X).symm)
  exact hasSymRankLe_iff_weighted_real.mpr ⟨c, L, fun k i j => congrFun (congrFun (congrFun heq k) i) j⟩

/-- A product of three scalar linear expressions is four weighted cubes. -/
theorem cubic_product_identity (u v w : ℝ) :
    24 * (u * v * w) = (u + v + w)^3 + (u - v - w)^3 +
      (-u + v - w)^3 + (-u - v + w)^3 := by
  ring

/-- The square-times-linear identity includes zero and proportional factors. -/
theorem cubic_square_identity (u v : ℝ) :
    6 * (u^2 * v) = (u + v)^3 - (u - v)^3 - 2 * v^3 := by
  ring

/-- Weighted cube certificates at the polynomial level. -/
def HasCubicDecomposition {n : ℕ} (f : (Fin n → ℝ) → ℝ) (r : ℕ) : Prop :=
  ∃ (c : Fin r → ℝ) (L : Fin r → Fin n → ℝ),
    ∀ X, f X = ∑ l, c l * evalLinear (L l) X ^ 3

theorem HasCubicDecomposition.rank {n r : ℕ} {T : Tensor3 ℝ n n n}
    (h : HasCubicDecomposition (evalCubic T) r) (hT : IsSymmetric T) : HasSymRankLe T r := by
  obtain ⟨c, L, h⟩ := h
  exact hasSymRankLe_of_evalCubic hT c L h

theorem HasCubicDecomposition.add {n r s : ℕ} {f g : (Fin n → ℝ) → ℝ}
    (hf : HasCubicDecomposition f r) (hg : HasCubicDecomposition g s) :
    HasCubicDecomposition (fun X => f X + g X) (r + s) := by
  obtain ⟨c, L, hc⟩ := hf
  obtain ⟨d, M, hd⟩ := hg
  refine ⟨Fin.addCases c d, Fin.addCases L M, fun X => ?_⟩
  simp [Fin.sum_univ_add, hc X, hd X]

theorem evalLinear_add {n : ℕ} (u v X : Fin n → ℝ) :
    evalLinear (u + v) X = evalLinear u X + evalLinear v X := by
  simp [evalLinear, add_mul, Finset.sum_add_distrib]

theorem evalLinear_sub {n : ℕ} (u v X : Fin n → ℝ) :
    evalLinear (u - v) X = evalLinear u X - evalLinear v X := by
  simp [evalLinear, sub_mul, Finset.sum_sub_distrib]

theorem evalLinear_neg {n : ℕ} (u X : Fin n → ℝ) :
    evalLinear (-u) X = -evalLinear u X := by
  simp [evalLinear]

/-- Four cubes for any product of three linear forms. -/
theorem hasCubicDecomposition_product {n : ℕ} (u v w : Fin n → ℝ) :
    HasCubicDecomposition (fun X => evalLinear u X * evalLinear v X * evalLinear w X) 4 := by
  refine ⟨fun _ => 1/24, ![u+v+w, u-v-w, -u+v-w, -u-v+w], fun X => ?_⟩
  simp only [Fin.sum_univ_succ, Matrix.cons_val_zero, Matrix.cons_val_succ,
    Fin.sum_univ_zero, add_zero, evalLinear_add, evalLinear_sub, evalLinear_neg]
  linear_combination -cubic_product_identity (evalLinear u X) (evalLinear v X) (evalLinear w X) / 24

/-- Three cubes for a square times a linear form, including zero factors. -/
theorem hasCubicDecomposition_square {n : ℕ} (u v : Fin n → ℝ) :
    HasCubicDecomposition (fun X => evalLinear u X ^ 2 * evalLinear v X) 3 := by
  refine ⟨![1/6, -1/6, -1/3], ![u+v, u-v, v], fun X => ?_⟩
  simp only [Fin.sum_univ_succ, Matrix.cons_val_zero, Matrix.cons_val_succ,
    Fin.sum_univ_zero, add_zero, evalLinear_add, evalLinear_sub]
  linear_combination -cubic_square_identity (evalLinear u X) (evalLinear v X) / 6

/-- The algebraic identity underlying Lemma D. Its three equations are the
moment constraints; none requires the parameter `e` to be nonzero. -/
theorem lemmaD_identity (m τ σ η e α x y z : ℝ)
    (hτ : τ^2 = m^2/12-α) (hσ : σ^2 = m^2/4-m*τ) (hη : η^2 = e*m/2) :
    ((z+(τ+σ)*x+η*y)^3 + (z+(τ-σ)*x-η*y)^3 -
      2*(z+(τ-m/2)*x)^3) - 3*m*(x*z^2+e*z*y^2+α*x^3) =
      x*y*(12*σ*η*z+12*σ*τ*η*x+6*τ*η^2*y) := by
  linear_combination -3*m*x^3*hτ + (6*τ*x^3+6*x^2*z)*hσ + 6*z*y^2*hη

/-- Real parameters for Lemma D, including `e = 0`. -/
theorem exists_lemmaD_parameters (e α : ℝ) :
    ∃ m τ σ η : ℝ, m ≠ 0 ∧ τ^2 = m^2/12-α ∧
      σ^2 = m^2/4-m*τ ∧ η^2 = e*m/2 := by
  let M := 12 * (|α| + 1)
  have hM : 0 < M := by dsimp [M]; positivity
  have hα : 0 ≤ M^2/12-α := by
    dsimp [M]
    nlinarith [le_abs_self α, abs_nonneg α, sq_nonneg (|α|)]
  let m := if 0 ≤ e then M else -M
  have hm : m ≠ 0 := by dsimp [m]; split_ifs <;> linarith
  have hm2 : m^2 = M^2 := by dsimp [m]; split_ifs <;> ring
  have hem : 0 ≤ e*m := by
    dsimp [m]
    split_ifs with he
    · exact mul_nonneg he hM.le
    · exact mul_nonneg_of_nonpos_of_nonpos (le_of_not_ge he) (by linarith)
  let τ := if 0 ≤ m then -Real.sqrt (m^2/12-α) else Real.sqrt (m^2/12-α)
  have hrad : 0 ≤ m^2/12-α := by rw [hm2]; exact hα
  have ht : τ^2 = m^2/12-α := by
    dsimp [τ]
    split_ifs <;> simp only [neg_sq, Real.sq_sqrt hrad]
  have hmt : m*τ ≤ 0 := by
    dsimp [τ]
    split_ifs with hmpos
    · exact mul_nonpos_of_nonneg_of_nonpos hmpos (neg_nonpos.mpr (Real.sqrt_nonneg _))
    · exact mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge hmpos) (Real.sqrt_nonneg _)
  refine ⟨m, τ, Real.sqrt (m^2/4-m*τ), Real.sqrt (e*m/2), hm, ht, ?_, ?_⟩
  · exact Real.sq_sqrt (by nlinarith [sq_nonneg m])
  · exact Real.sq_sqrt (by positivity)

/-- Seven cubes for the full Lemma D family. -/
theorem lemmaD_decomposition
    (e α : ℝ) :
    HasCubicDecomposition (fun X : Fin 4 → ℝ => X 3*X 0*X 1 + X 0*X 2^2 +
      e*X 2*X 1^2 + α*X 0^3) 7 := by
  obtain ⟨m, τ, σ, η, hm, ht, hs, he⟩ := exists_lemmaD_parameters e α
  let c : Fin 3 → ℝ := ![1/(3*m), 1/(3*m), -2/(3*m)]
  let L : Fin 3 → Fin 4 → ℝ :=
    ![![τ+σ, η, 1, 0], ![τ-σ, -η, 1, 0], ![τ-m/2, 0, 1, 0]]
  let u : Fin 4 → ℝ := ![1,0,0,0]
  let v : Fin 4 → ℝ := ![0,1,0,0]
  let w : Fin 4 → ℝ := ![-4*σ*τ*η/m, -2*τ*η^2/m, -4*σ*η/m, 1]
  have h₃ : HasCubicDecomposition (fun X => ∑ l, c l * evalLinear (L l) X^3) 3 :=
    ⟨c, L, fun _ => rfl⟩
  have h₇ := h₃.add (hasCubicDecomposition_product u v w)
  convert h₇ using 1
  funext X
  simp [c, L, u, v, w, evalLinear, Fin.sum_univ_succ]
  have hi := lemmaD_identity m τ σ η e α (X 0) (X 1) (X 2) ht hs he
  linear_combination (norm := (field_simp [hm]; ring_nf)) -hi/(3*m)

/-- The four coefficient polynomials for equally spaced Vandermonde slopes. -/
noncomputable def lemmaBWeightPolys (a b c d : ℝ) : Fin 4 → Polynomial ℝ :=
  let P (u v w r s t : ℝ) := Polynomial.C a * Polynomial.X^3 +
    Polynomial.C (u*a-b) * Polynomial.X^2 +
    Polynomial.C (v*a+w*b+c) * Polynomial.X + Polynomial.C (r*b+s*c+t*d)
  ![P 6 11 (-4) (-11/3) 2 (-1) + Polynomial.C (6*a),
    P 5 6 (-10/3) (-2) (5/3) (-1),
    P 4 3 (-8/3) (-1) (4/3) (-1),
    P 3 2 (-2) (-2/3) 1 (-1)]

/-- Finite polynomial avoidance supplies four nonzero cubic masses. -/
theorem lemmaB_weights_exist (a b c d : ℝ) (h : ¬ (a=0 ∧ b=0 ∧ c=0 ∧ d=0)) :
    ∃ t : ℝ, ∀ i : Fin 4, (lemmaBWeightPolys a b c d i).eval t ≠ 0 := by
  classical
  let p := lemmaBWeightPolys a b c d
  have hp : ∀ i, p i ≠ 0 := by
    intro i hi
    have h₃ := congrArg (fun P : Polynomial ℝ => P.coeff 3) hi
    have h₂ := congrArg (fun P : Polynomial ℝ => P.coeff 2) hi
    have h₁ := congrArg (fun P : Polynomial ℝ => P.coeff 1) hi
    have h₀ := congrArg (fun P : Polynomial ℝ => P.coeff 0) hi
    fin_cases i <;> simp only [p, lemmaBWeightPolys, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val, Fin.reduceFinMk, Polynomial.coeff_add,
      Polynomial.coeff_C_mul_X_pow, Polynomial.coeff_C_mul_X, Polynomial.coeff_C,
      Polynomial.coeff_zero] at h₃ h₂ h₁ h₀ <;>
      norm_num at h₃ h₂ h₁ h₀ <;>
      exact h ⟨by linarith, by linarith, by linarith, by linarith⟩
  have hp' : (∏ i : Fin 4, p i) ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun i _ => hp i)
  by_contra! hn
  apply hp'
  apply Polynomial.funext
  intro t
  simp only [Polynomial.eval_prod, Polynomial.eval_zero]
  obtain ⟨i, hi⟩ := hn t
  exact Finset.prod_eq_zero (Finset.mem_univ i) hi

/-- The Vandermonde expansion for four equally spaced slopes. -/
theorem lemmaB_vandermonde (a b c d t y z : ℝ) :
    let p := lemmaBWeightPolys a b c d
    (p 0).eval t / 6 * (y+t*z)^3 - (p 1).eval t / 2 * (y+(t+1)*z)^3 +
      (p 2).eval t / 2 * (y+(t+2)*z)^3 - (p 3).eval t / 6 * (y+(t+3)*z)^3 =
      a*y^3+b*y^2*z+c*y*z^2+d*z^3 := by
  simp [lemmaBWeightPolys]
  ring

/-- Expansion of shifted cubes, retaining the square-divisible remainder. -/
theorem lemmaB_shift (μ a m : Fin 4 → ℝ) (x : ℝ) :
    (∑ i, μ i * (m i + a i*x)^3) = (∑ i, μ i * m i^3) +
      3*x*(∑ i, μ i*a i*m i^2) +
      x^2*(3*(∑ i, μ i*a i^2*m i)+x*(∑ i, μ i*a i^3)) := by
  simp [Fin.sum_univ_succ]
  ring

/-- A four-slope certificate proves the nonzero binary-cubic branch of B. -/
theorem lemmaB_slopes_decomposition
    (q₀ q₁ q₂ a b c d t : ℝ) (μ α : Fin 4 → ℝ)
    (hc : ∀ y z : ℝ, (∑ i, μ i*(y+(t+i.val)*z)^3) =
      a*y^3+b*y^2*z+c*y*z^2+d*z^3)
    (hq : ∀ y z : ℝ, 3*(∑ i, μ i*α i*(y+(t+i.val)*z)^2) =
      q₀*y^2+q₁*y*z+q₂*z^2) :
    HasCubicDecomposition (fun X : Fin 4 → ℝ => X 0^2*X 3 +
      X 0*(q₀*X 1^2+q₁*X 1*X 2+q₂*X 2^2) +
      (a*X 1^3+b*X 1^2*X 2+c*X 1*X 2^2+d*X 2^3)) 7 := by
  let L : Fin 4 → Fin 4 → ℝ := fun i => ![α i,1,t+i.val,0]
  let w : Fin 4 → ℝ := ![-∑ i, μ i*α i^3, -3*∑ i, μ i*α i^2,
    -3*∑ i, μ i*α i^2*(t+i.val), 1]
  have h₄ : HasCubicDecomposition (fun X => ∑ i, μ i*evalLinear (L i) X^3) 4 :=
    ⟨μ, L, fun _ => rfl⟩
  have h₇ := h₄.add (hasCubicDecomposition_square (![1,0,0,0] : Fin 4 → ℝ) w)
  convert h₇ using 1
  funext X
  have hs := lemmaB_shift μ α (fun i => X 1+(t+i.val)*X 2) (X 0)
  rw [hc] at hs
  have hq' := hq (X 1) (X 2)
  have he : (∑ i, μ i*evalLinear (L i) X^3) =
      ∑ i, μ i*(X 1+(t+i.val)*X 2+α i*X 0)^3 := by
    apply Finset.sum_congr rfl
    intro i _
    have hv : evalLinear (L i) X = X 1+(t+i.val)*X 2+α i*X 0 := by
      simp [L, evalLinear, Fin.sum_univ_succ]
      ring
    rw [hv]
  rw [he]
  have hu : evalLinear (![1,0,0,0] : Fin 4 → ℝ) X = X 0 := by
    simp [evalLinear, Fin.sum_univ_succ]
  have hw : evalLinear w X = -(∑ i, μ i*α i^3)*X 0 -
      3*(∑ i, μ i*α i^2)*X 1 - 3*(∑ i, μ i*α i^2*(t+i.val))*X 2 + X 3 := by
    simp [w, evalLinear, Fin.sum_univ_succ]
    ring
  rw [hu, hw]
  have hr : (∑ i, μ i*α i^2*(X 1+(t+i.val)*X 2)) =
      (∑ i, μ i*α i^2)*X 1+(∑ i, μ i*α i^2*(t+i.val))*X 2 := by
    symm
    rw [Finset.sum_mul, Finset.sum_mul, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring
  rw [hr] at hs
  linear_combination -hs - X 0*hq'

/-- The nonzero branch of B, with all four binary-cubic coefficients explicit. -/
theorem lemmaB_nonzero_decomposition
    (q₀ q₁ q₂ a b c d : ℝ) (hne : ¬ (a=0 ∧ b=0 ∧ c=0 ∧ d=0)) :
    HasCubicDecomposition (fun X : Fin 4 → ℝ => X 0^2*X 3 +
      X 0*(q₀*X 1^2+q₁*X 1*X 2+q₂*X 2^2) +
      (a*X 1^3+b*X 1^2*X 2+c*X 1*X 2^2+d*X 2^3)) 7 := by
  obtain ⟨t, ht⟩ := lemmaB_weights_exist a b c d hne
  let p := lemmaBWeightPolys a b c d
  let μ : Fin 4 → ℝ := ![(p 0).eval t/6, -(p 1).eval t/2,
    (p 2).eval t/2, -(p 3).eval t/6]
  have hμ : ∀ i, μ i ≠ 0 := by
    intro i
    fin_cases i <;> simp only [μ, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val, Fin.reduceFinMk] <;> exact div_ne_zero (by simpa [p] using ht _) (by norm_num)
  let β : Fin 4 → ℝ := ![q₀*t^2/2+3*q₀*t/2+q₀-q₁*t/2-3*q₁/4+q₂/2,
    -q₀*t^2-2*q₀*t+q₁*t+q₁-q₂, q₀*t^2/2+q₀*t/2-q₁*t/2-q₁/4+q₂/2, 0]
  let α : Fin 4 → ℝ := fun i => β i/(3*μ i)
  apply lemmaB_slopes_decomposition q₀ q₁ q₂ a b c d t μ α
  · intro y z
    have hv := lemmaB_vandermonde a b c d t y z
    simp [μ, p, Fin.sum_univ_succ]
    convert hv using 1; ring
  · intro y z
    calc
      _ = ∑ i, β i*(y+(t+i.val)*z)^2 := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro i _
        dsimp [α]
        field_simp [hμ i]
      _ = _ := by simp [β, Fin.sum_univ_succ]; ring

/-- Diagonalize every real binary quadratic, including the zero quadratic. -/
theorem binary_quadratic_diagonalization (q₀ q₁ q₂ : ℝ) :
    ∃ a b u v w r : ℝ, ∀ y z : ℝ,
      q₀*y^2+q₁*y*z+q₂*z^2 = a*(u*y+v*z)^2+b*(w*y+r*z)^2 := by
  by_cases h₀ : q₀ = 0
  · by_cases h₂ : q₂ = 0
    · refine ⟨q₁/4, -q₁/4, 1, 1, 1, -1, fun y z => ?_⟩
      rw [h₀, h₂]
      ring
    · refine ⟨q₂, q₀-q₁^2/(4*q₂), q₁/(2*q₂), 1, 1, 0, fun y z => ?_⟩
      field_simp [h₂]
      ring
  · refine ⟨q₀, q₂-q₁^2/(4*q₀), 1, q₁/(2*q₀), 0, 1, fun y z => ?_⟩
    field_simp [h₀]
    ring

/-- The zero binary-cubic branch of B costs four shifted cubes plus three. -/
theorem lemmaB_zero_decomposition
    (a b u v w r : ℝ) :
    HasCubicDecomposition (fun X : Fin 4 → ℝ => X 0^2*X 3 +
      X 0*(a*(u*X 1+v*X 2)^2+b*(w*X 1+r*X 2)^2)) 7 := by
  let c : Fin 4 → ℝ := ![1,-1,1,-1]
  let L : Fin 4 → Fin 4 → ℝ :=
    ![![a/3,u,v,0], ![0,u,v,0], ![b/3,w,r,0], ![0,w,r,0]]
  let R : Fin 4 → ℝ := ![-(a^3+b^3)/27, -(a^2*u+b^2*w)/3,
    -(a^2*v+b^2*r)/3, 1]
  have h₄ : HasCubicDecomposition (fun X => ∑ i, c i*evalLinear (L i) X^3) 4 :=
    ⟨c, L, fun _ => rfl⟩
  have h₇ := h₄.add (hasCubicDecomposition_square (![1,0,0,0] : Fin 4 → ℝ) R)
  convert h₇ using 1
  funext X
  simp [c, L, R, evalLinear, Fin.sum_univ_succ]
  ring

/-- Lemma B with every zero boundary included. -/
theorem lemmaB_decomposition
    (q₀ q₁ q₂ a b c d : ℝ) :
    HasCubicDecomposition (fun X : Fin 4 → ℝ => X 0^2*X 3 +
      X 0*(q₀*X 1^2+q₁*X 1*X 2+q₂*X 2^2) +
      (a*X 1^3+b*X 1^2*X 2+c*X 1*X 2^2+d*X 2^3)) 7 := by
  by_cases hz : a=0 ∧ b=0 ∧ c=0 ∧ d=0
  · obtain ⟨a', b', u, v, w, r, hq⟩ := binary_quadratic_diagonalization q₀ q₁ q₂
    convert lemmaB_zero_decomposition a' b' u v w r using 1
    funext X
    simp [hz.1, hz.2.1, hz.2.2.1, hz.2.2.2, hq]
  · exact lemmaB_nonzero_decomposition q₀ q₁ q₂ a b c d hz

/-- The two outer rays give an admissible real cubic moment root. -/
theorem lemmaC_moments_exist (ν p : ℝ) :
    ∃ τ σ : ℝ, σ^2 = τ^2/3+ν/4 ∧ (8/9:ℝ)*τ^3+3*ν*τ = p := by
  let a := Real.sqrt (max 0 (-3*ν/4))
  have ha : 0 ≤ a := Real.sqrt_nonneg _
  have ha2 : a^2 = max 0 (-3*ν/4) := Real.sq_sqrt (le_max_left _ _)
  have hfa : (8/9:ℝ)*a^3+3*ν*a ≤ 0 := by
    by_cases hν : 0 ≤ ν
    · have haz : a = 0 := by dsimp [a]; rw [max_eq_left (by linarith)]; simp
      rw [haz]
      norm_num
    · rw [max_eq_right (by linarith)] at ha2
      nlinarith [mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge hν) ha]
  have hs : ∀ q : ℝ, 0 ≤ q → ∃ τ : ℝ, a ≤ τ ∧ (8/9:ℝ)*τ^3+3*ν*τ = q := by
    intro q hq
    let R := a+9*(|ν|+q+1)
    have hRa : a ≤ R := by dsimp [R]; nlinarith [abs_nonneg ν]
    have hR : 1 ≤ R := by dsimp [R]; nlinarith [abs_nonneg ν]
    have hRq : q ≤ R := by dsimp [R]; nlinarith [abs_nonneg ν]
    have hRν : 9*(|ν|+1) ≤ R := by dsimp [R]; linarith
    have hR2 : 1 ≤ (8/9:ℝ)*R^2+3*ν := by
      nlinarith [mul_nonneg (by linarith : 0 ≤ R) (by linarith : 0 ≤ R-1),
        neg_abs_le ν, abs_nonneg ν]
    have hfR : q ≤ (8/9:ℝ)*R^3+3*ν*R := by
      nlinarith [mul_nonneg (by linarith : 0 ≤ R) (by linarith : 0 ≤ (8/9:ℝ)*R^2+3*ν-1)]
    have hc : Continuous (fun u : ℝ => (8/9:ℝ)*u^3+3*ν*u) := by fun_prop
    obtain ⟨τ, hτ, he⟩ := intermediate_value_Icc hRa hc.continuousOn ⟨le_trans hfa hq, hfR⟩
    exact ⟨τ, hτ.1, he⟩
  obtain ⟨τ, hτ, he⟩ := hs |p| (abs_nonneg p)
  have hrad : 0 ≤ τ^2/3+ν/4 := by
    have hbound : -3*ν/4 ≤ a^2 := by rw [ha2]; exact le_max_right _ _
    nlinarith [mul_nonneg (by linarith : 0 ≤ τ-a) (by linarith : 0 ≤ τ+a)]
  by_cases hp : 0 ≤ p
  · exact ⟨τ, Real.sqrt (τ^2/3+ν/4), Real.sq_sqrt hrad, by simpa [abs_of_nonneg hp] using he⟩
  · refine ⟨-τ, Real.sqrt (τ^2/3+ν/4), ?_, ?_⟩
    · simpa only [neg_sq] using Real.sq_sqrt hrad
    · rw [abs_of_neg (lt_of_not_ge hp)] at he
      nlinarith

/-- The univariate moment calculation used independently on the two axes. -/
theorem lemmaC_scalar_identity (c n p τ σ x z : ℝ)
    (hn : 4*c*σ^2-(4/3:ℝ)*c*τ^2 = n)
    (hp : (8/9:ℝ)*c*τ^3+3*n*τ = p) :
    2*c*(z+(τ+σ)*x)^3+2*c*(z+(τ-σ)*x)^3-3*c*(z+4*τ/3*x)^3 =
      c*z^3+3*n*z*x^2+p*x^3 := by
  linear_combination (3*z*x^2+3*τ*x^3)*hn + x^3*hp

/-- Moment equations for arbitrary signed nonzero mass `c`. -/
theorem lemmaC_parameters (c n p : ℝ) (hc : c ≠ 0) :
    ∃ τ σ : ℝ, 4*c*σ^2-(4/3:ℝ)*c*τ^2 = n ∧ (8/9:ℝ)*c*τ^3+3*n*τ = p := by
  obtain ⟨τ, σ, hs, hp⟩ := lemmaC_moments_exist (n/c) (p/c)
  refine ⟨τ, σ, ?_, ?_⟩
  · linear_combination (norm := (field_simp [hc]; ring_nf)) 4*c*hs
  · linear_combination (norm := (field_simp [hc]; ring_nf)) c*hp

/-- Lemma C after the shear removing the two square-transverse coefficients. -/
theorem hasSymRankLe_of_lemmaC_sheared {T : Tensor3 ℝ 4 4 4} (hT : IsSymmetric T)
    (c n₁ n₂ p₁ p₂ u v q₁ q₂ q₃ : ℝ) (hc : c ≠ 0)
    (h : ∀ X, let Z := X 2+u*X 0+v*X 1
      evalCubic T X = c*Z^3+3*n₁*Z*X 0^2+p₁*X 0^3+
        3*n₂*Z*X 1^2+p₂*X 1^3 + X 0*X 1*(X 3+q₁*X 0+q₂*X 1+q₃*X 2)) :
    HasSymRankLe T 7 := by
  obtain ⟨τ, σ, hn, hp⟩ := lemmaC_parameters c n₁ p₁ hc
  obtain ⟨ρ, ω, hn', hp'⟩ := lemmaC_parameters c n₂ p₂ hc
  let a : Fin 3 → ℝ := ![τ+σ, τ-σ, 4*τ/3]
  let b : Fin 3 → ℝ := ![ρ+ω, ρ-ω, 4*ρ/3]
  let m : Fin 3 → ℝ := ![2*c,2*c,-3*c]
  let L : Fin 3 → Fin 4 → ℝ := fun i => ![u+a i,v+b i,1,0]
  let r₁ := ∑ i, 3*m i*a i^2*b i
  let r₂ := ∑ i, 3*m i*a i*b i^2
  let r₃ := ∑ i, 6*m i*a i*b i
  let W : Fin 4 → ℝ := ![q₁-r₁-r₃*u,q₂-r₂-r₃*v,q₃-r₃,1]
  have h₃ : HasCubicDecomposition (fun X => ∑ i, m i*evalLinear (L i) X^3) 3 :=
    ⟨m, L, fun _ => rfl⟩
  have h₇ := h₃.add (hasCubicDecomposition_product (![1,0,0,0] : Fin 4 → ℝ) ![0,1,0,0] W)
  apply HasCubicDecomposition.rank ?_ hT
  convert h₇ using 1
  funext X
  rw [h X]
  have hx := lemmaC_scalar_identity c n₁ p₁ τ σ (X 0) (X 2+u*X 0+v*X 1) hn hp
  have hy := lemmaC_scalar_identity c n₂ p₂ ρ ω (X 1) (X 2+u*X 0+v*X 1) hn' hp'
  simp [m, L, W, r₁, r₂, r₃, a, b, evalLinear, Fin.sum_univ_succ]
  linear_combination -hx -hy

/-- Lemma C for every ternary cubic with nonzero `z³` coefficient. -/
theorem hasSymRankLe_of_lemmaC {T : Tensor3 ℝ 4 4 4} (hT : IsSymmetric T)
    (c l₁ l₂ n₁ n₂ p₁ p₂ q₁ q₂ q₃ : ℝ) (hc : c ≠ 0)
    (h : ∀ X, evalCubic T X = X 3*X 0*X 1+c*X 2^3+
      l₁*X 0*X 2^2+l₂*X 1*X 2^2+3*n₁*X 2*X 0^2+3*n₂*X 2*X 1^2+
      p₁*X 0^3+p₂*X 1^3+X 0*X 1*(q₁*X 0+q₂*X 1+q₃*X 2)) : HasSymRankLe T 7 := by
  let u := l₁/(3*c)
  let v := l₂/(3*c)
  let N₁ := n₁-c*u^2
  let N₂ := n₂-c*v^2
  apply hasSymRankLe_of_lemmaC_sheared hT c N₁ N₂
    (p₁+2*c*u^3-3*n₁*u) (p₂+2*c*v^3-3*n₂*v) u v
    (q₁-3*c*u^2*v-3*N₁*v) (q₂-3*c*u*v^2-3*N₂*u) (q₃-6*c*u*v) hc
  intro X
  rw [h X]
  dsimp [u, v, N₁, N₂]
  field_simp [hc]
  ring

theorem hasSymRankLe_of_lemmaD {T : Tensor3 ℝ 4 4 4} (hT : IsSymmetric T)
    (e α : ℝ) (h : ∀ X, evalCubic T X = X 3*X 0*X 1 + X 0*X 2^2 +
      e*X 2*X 1^2 + α*X 0^3) : HasSymRankLe T 7 := by
  apply HasCubicDecomposition.rank ?_ hT
  convert lemmaD_decomposition e α using 1
  funext X
  exact h X

theorem hasSymRankLe_of_lemmaB {T : Tensor3 ℝ 4 4 4} (hT : IsSymmetric T)
    (q₀ q₁ q₂ a b c d : ℝ)
    (h : ∀ X, evalCubic T X = X 0^2*X 3 +
      X 0*(q₀*X 1^2+q₁*X 1*X 2+q₂*X 2^2) +
      (a*X 1^3+b*X 1^2*X 2+c*X 1*X 2^2+d*X 2^3)) : HasSymRankLe T 7 := by
  apply HasCubicDecomposition.rank ?_ hT
  convert lemmaB_decomposition q₀ q₁ q₂ a b c d using 1
  funext X
  exact h X

/-- Substitute arbitrary linear forms in a weighted cube certificate. -/
theorem HasCubicDecomposition.comp {n m r : ℕ} {f : (Fin m → ℝ) → ℝ}
    (h : HasCubicDecomposition f r) (V : Fin m → Fin n → ℝ) :
    HasCubicDecomposition (fun X => f (fun i => evalLinear (V i) X)) r := by
  obtain ⟨c, L, hc⟩ := h
  refine ⟨c, fun l j => ∑ i, L l i * V i j, fun X => ?_⟩
  change f (fun i => evalLinear (V i) X) = _
  rw [hc]
  apply Finset.sum_congr rfl
  intro l _
  congr 2
  simp only [evalLinear, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

/-- A rank certificate supplies the corresponding polynomial cube identity. -/
theorem HasCubicDecomposition.of_rank {n r : ℕ} {T : Tensor3 ℝ n n n}
    (h : HasSymRankLe T r) : HasCubicDecomposition (evalCubic T) r := by
  obtain ⟨L, hL⟩ := h
  refine ⟨fun _ => 1, L, fun X => ?_⟩
  have he : T = weightedCubicTensor (fun _ => 1) L := by
    funext k i j
    simpa [weightedCubicTensor] using hL k i j
  rw [he, evalCubic_weightedCubicTensor]

/-- The triangular reduction in Lemma D is valid for every nonzero `β`. -/
theorem hasSymRankLe_of_lemmaD_triangular {T : Tensor3 ℝ 4 4 4} (hT : IsSymmetric T)
    (a β A B : ℝ) (hβ : β ≠ 0)
    (h : ∀ X, evalCubic T X = X 3*X 0*X 1+X 0*X 2^2+a*X 0^2*X 2+
      β*X 1^2*X 2+A*X 0^3+B*X 1^3) : HasSymRankLe T 7 := by
  let v := -B/β
  let V : Fin 4 → Fin 4 → ℝ :=
    ![![1,0,0,0], ![0,1,0,0], ![a/2,-v,1,0], ![v*a,-v^2-a*β/2,2*v,1]]
  have hd := (lemmaD_decomposition β (A-a^2/4)).comp V
  apply HasCubicDecomposition.rank ?_ hT
  convert hd using 1
  funext X
  rw [h X]
  simp [V, v, evalLinear, Fin.sum_univ_succ]
  field_simp [hβ]
  ring

/-- Explicit coefficient extraction for an arbitrary ternary cubic tensor. -/
theorem evalCubic_ternary (C : Tensor3 ℝ 3 3 3) (x y z : ℝ) :
    evalCubic C ![x,y,z] = C 0 0 0*x^3+
      (C 0 0 1+C 0 1 0+C 1 0 0)*x^2*y+
      (C 0 0 2+C 0 2 0+C 2 0 0)*x^2*z+
      (C 0 1 1+C 1 0 1+C 1 1 0)*x*y^2+
      (C 0 1 2+C 0 2 1+C 1 0 2+C 1 2 0+C 2 0 1+C 2 1 0)*x*y*z+
      (C 0 2 2+C 2 0 2+C 2 2 0)*x*z^2+
      C 1 1 1*y^3+(C 1 1 2+C 1 2 1+C 2 1 1)*y^2*z+
      (C 1 2 2+C 2 1 2+C 2 2 1)*y*z^2+C 2 2 2*z^3 := by
  simp [evalCubic, evalTrilinear, Fin.sum_univ_succ]
  ring

/-- Case I when the pure transverse cubic coefficient vanishes. -/
theorem hasSymRankLe_of_caseI_zero {T : Tensor3 ℝ 4 4 4} (hT : IsSymmetric T)
    (ε : ℝ) (C : Tensor3 ℝ 3 3 3)
    (h : ∀ X, evalCubic T X = ε*X 3*X 0^2+evalCubic C ![X 0,X 1,X 2]) : HasSymRankLe T 7 := by
  let V : Fin 4 → Fin 4 → ℝ := ![![1,0,0,0], ![0,1,0,0], ![0,0,1,0],
    ![C 0 0 0, C 0 0 1+C 0 1 0+C 1 0 0, C 0 0 2+C 0 2 0+C 2 0 0, ε]]
  have hb := (lemmaB_decomposition
    (C 0 1 1+C 1 0 1+C 1 1 0)
    (C 0 1 2+C 0 2 1+C 1 0 2+C 1 2 0+C 2 0 1+C 2 1 0)
    (C 0 2 2+C 2 0 2+C 2 2 0)
    (C 1 1 1) (C 1 1 2+C 1 2 1+C 2 1 1)
    (C 1 2 2+C 2 1 2+C 2 2 1) (C 2 2 2)).comp V
  apply HasCubicDecomposition.rank ?_ hT
  convert hb using 1
  funext X
  rw [h X, evalCubic_ternary]
  simp [V, evalLinear, Fin.sum_univ_succ]
  ring

/-- Adding a suitable pure cube makes the binary part of Case I two cubes. -/
theorem caseI_binary_two (A ε : ℝ) (hA : A ≠ 0) :
    ∃ lam : ℝ, HasCubicDecomposition
      (fun X : Fin 4 → ℝ => A*X 3^3+ε*X 3*X 0^2+lam*X 0^3) 2 := by
  by_cases hε : ε = -3*A
  · refine ⟨-5*A/2, ![-A/3,4*A/3], ![![2,0,0,1],![1/2,0,0,1]], fun X => ?_⟩
    simp [evalLinear, Fin.sum_univ_succ, hε]
    ring
  · have hd : ε+3*A ≠ 0 := by intro he; apply hε; linarith
    let b := -ε/(3*A)
    let c := A*ε/(ε+3*A)
    let d := 3*A^2/(ε+3*A)
    refine ⟨c+d*b^3, ![c,d], ![![1,0,0,1],![b,0,0,1]], fun X => ?_⟩
    simp [evalLinear, Fin.sum_univ_succ, b, c, d]
    field_simp [hA, hd]
    ring_nf
    field_simp [show A*3+ε ≠ 0 by intro he; apply hd; linarith]
    ring

theorem evalCubic_sub {n : ℕ} (T S : Tensor3 ℝ n n n) (X : Fin n → ℝ) :
    evalCubic (T-S) X = evalCubic T X-evalCubic S X := by
  simp [evalCubic, evalTrilinear, sub_mul, Finset.sum_sub_distrib]

theorem evalCubic_basis_cube (lam : ℝ) (X : Fin 3 → ℝ) :
    evalCubic (lam • symCube (cubicBasis (0 : Fin 3))) X = lam*X 0^3 := by
  simp [evalCubic, evalTrilinear, symCube, rankOne, cubicBasis]
  ring

/-- Case I, including all zero boundaries, assuming only the ternary bound. -/
theorem hasSymRankLe_of_caseI (htern : MaxSymRankLe ℝ 3 5)
    {T : Tensor3 ℝ 4 4 4} (hT : IsSymmetric T) (A ε : ℝ)
    (C : Tensor3 ℝ 3 3 3) (hC : IsSymmetric C)
    (h : ∀ X, evalCubic T X = A*X 3^3+ε*X 3*X 0^2+evalCubic C ![X 0,X 1,X 2]) :
    HasSymRankLe T 7 := by
  by_cases hA : A = 0
  · apply hasSymRankLe_of_caseI_zero hT ε C
    intro X
    simpa [hA] using h X
  · obtain ⟨lam, h₂⟩ := caseI_binary_two A ε hA
    let C' := C-lam • symCube (cubicBasis (0 : Fin 3))
    have hC' : IsSymmetric C' :=
      isSymmetric_sub hC (isSymmetric_smul lam (isSymmetric_symCube _))
    have h₅ : HasCubicDecomposition
        (fun X : Fin 4 → ℝ => evalCubic C' ![X 0,X 1,X 2]) 5 := by
      convert (HasCubicDecomposition.of_rank (htern C' hC')).comp
        (![![1,0,0,0], ![0,1,0,0], ![0,0,1,0]] : Fin 3 → Fin 4 → ℝ) using 1
      funext X
      congr 1
      funext i
      fin_cases i <;> simp [evalLinear, Fin.sum_univ_succ]
    have h₇ := h₂.add h₅
    apply HasCubicDecomposition.rank ?_ hT
    convert h₇ using 1
    funext X
    rw [h X]
    simp [C', evalCubic_sub, evalCubic_basis_cube]

end RealComon444
