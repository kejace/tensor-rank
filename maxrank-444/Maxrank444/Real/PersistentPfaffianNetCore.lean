module

public import Maxrank444.Foundations.TensorRank
public import Mathlib.LinearAlgebra.Span.Basic
public import Mathlib.RingTheory.MatrixPolynomialAlgebra
public import Mathlib.RingTheory.Adjoin.Polynomial.Basic
public import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Tactic

/-!
# Algebraic certificates for persistent Pfaffian nets

The six complementary minors use the signs of R57 Lemma 2.1. Rank bounds
below concern tensors whose slices belong to the indicated spanning spaces;
no independence of the slices is needed. The five generators of the real
spectral algebra are external rank-one generators, as clarified by Audit 81.

Reality descent is supplied for full support and for the two disconnected
supports. Arbitrary sparse connected support and the spectral classification
needed for the general central-element rank theorem remain outside this module.
-/

@[expose] public section

noncomputable section

namespace Maxrank444.Real.PersistentPfaffianNet

open Matrix Polynomial

abbrev Mat (K : Type*) := Matrix (Fin 4) (Fin 4) K

/-- The polynomial Pfaffian in dimension four, valid over any commutative ring. -/
def pfaffian {K : Type*} [CommRing K] (x : Mat K) : K :=
  x 0 1 * x 2 3 - x 0 2 * x 1 3 + x 0 3 * x 1 2

/-- Complementary two-by-two minor, with both pairs in increasing order. -/
def complementaryMinor {K : Type*} [CommRing K] (x : Mat K)
    (i j k l : Fin 4) : K := x i k * x j l - x i l * x j k

/-- R57 Lemma 2.1, including all six signs. -/
theorem six_minor_formula {K : Type*} [CommRing K]
    (w : Fin 4 → K) (x : Mat K) :
    pfaffian (diagonal w * x - x.transpose * diagonal w) =
      -(w 0 * w 1 * complementaryMinor x 0 1 2 3) +
        w 0 * w 2 * complementaryMinor x 0 2 1 3 -
        w 0 * w 3 * complementaryMinor x 0 3 1 2 -
        w 1 * w 2 * complementaryMinor x 1 2 0 3 +
        w 1 * w 3 * complementaryMinor x 1 3 0 2 -
        w 2 * w 3 * complementaryMinor x 2 3 0 1 := by
  simp only [pfaffian, complementaryMinor, Matrix.sub_apply,
    diagonal_mul, mul_diagonal, transpose_apply]
  ring

/-- Deleting diagonal entries. -/
def offdiag {K : Type*} [Zero K] (x : Mat K) : Mat K :=
  fun i j => if i = j then 0 else x i j

/-- A rank-one point satisfies each complementary minor. -/
theorem rankOne_complementaryMinor {K : Type*} [CommRing K]
    (u v : Fin 4 → K) (i j k l : Fin 4) :
    complementaryMinor (vecMulVec u v) i j k l = 0 := by
  simp only [complementaryMinor, vecMulVec_apply]
  ring

/-- A finite family of outer products spanning every slice bounds tensor rank. -/
theorem hasRankLe_of_outer_span {r p : ℕ} (T : Tensor3 ℝ 4 4 p)
    (u v : Fin r → Fin 4 → ℝ)
    (h : ∀ k, T k ∈ Submodule.span ℝ (Set.range (fun l => vecMulVec (u l) (v l)))) :
    HasRankLe T r := by
  classical
  choose c hc using fun k => (Submodule.mem_span_range_iff_exists_fun ℝ).mp (h k)
  refine ⟨u, v, fun l k => c k l, ?_⟩
  intro k i j
  have he := congrArg (fun X : Mat ℝ => X i j) (hc k)
  simpa [Finset.sum_apply, vecMulVec_apply, mul_comm, mul_left_comm, mul_assoc] using he.symm

/-- The real spectral block algebra of type two real roots and one complex pair. -/
def spectralBlock (s t a b : ℝ) : Mat ℝ :=
  !![s, 0, 0, 0; 0, t, 0, 0; 0, 0, a, -b; 0, 0, b, a]

/-- Left factors of the five external rank-one generators. -/
def spectralLeft : Fin 5 → Fin 4 → ℝ :=
  ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0],
    ![0, 0, 0, 1], ![0, 0, 1, 1]]

/-- Right factors of the five external rank-one generators. -/
def spectralRight : Fin 5 → Fin 4 → ℝ :=
  ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0],
    ![0, 0, 0, 1], ![0, 0, 1, -1]]

/-- Explicit coefficients for a spectral block. -/
theorem spectralBlock_expansion (s t a b : ℝ) :
    spectralBlock s t a b = ∑ l : Fin 5,
      (![s, t, a - b, a + b, b] : Fin 5 → ℝ) l •
        vecMulVec (spectralLeft l) (spectralRight l) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [spectralBlock, spectralLeft, spectralRight, Fin.sum_univ_succ]

/-- Membership in the real spectral algebra after an arbitrary change of coordinates.
The two transport matrices can be inverses, but the rank bound does not need this. -/
def InSpectralAlgebra (P Q X : Mat ℝ) : Prop :=
  ∃ s t a b : ℝ, X = P * spectralBlock s t a b * Q

/-- Every collection of slices in the transported spectral algebra costs five terms. -/
theorem twoRealOneComplex_centralizer_hasRankLe_five {p : ℕ}
    (T : Tensor3 ℝ 4 4 p) (P Q : Mat ℝ)
    (h : ∀ k, InSpectralAlgebra P Q (T k)) : HasRankLe T 5 := by
  classical
  choose s t a b he using h
  have hr : HasRankLe (fun k => spectralBlock (s k) (t k) (a k) (b k)) 5 := by
    refine ⟨spectralLeft, spectralRight,
      fun l k => (![s k, t k, a k - b k, a k + b k, b k] : Fin 5 → ℝ) l, ?_⟩
    intro k i j
    have hh := congrArg (fun X : Mat ℝ => X i j)
      (spectralBlock_expansion (s k) (t k) (a k) (b k))
    simpa [Finset.sum_apply, vecMulVec_apply, mul_comm, mul_left_comm, mul_assoc] using hh
  have hh := hasRankLe_mul_right Q (hasRankLe_mul_left P hr)
  convert hh using 1
  funext k
  exact he k

/-- Five spectral terms plus three supplied real outer products. -/
theorem twoRealOneComplex_plus_threeRankOne_hasRankLe_eight {p : ℕ}
    (T : Tensor3 ℝ 4 4 p) (P Q : Mat ℝ) (u v : Fin 3 → Fin 4 → ℝ)
    (h : ∀ k, ∃ X : Mat ℝ, InSpectralAlgebra P Q X ∧
      ∃ c : Fin 3 → ℝ, T k = X + ∑ l : Fin 3, c l • vecMulVec (u l) (v l)) :
    HasRankLe T 8 := by
  classical
  choose X hX c hc using h
  have hr : HasRankLe (fun k => ∑ l : Fin 3, c k l • vecMulVec (u l) (v l)) 3 := by
    refine ⟨u, v, fun l k => c k l, ?_⟩
    intro k i j
    simp [vecMulVec_apply, mul_comm, mul_left_comm]
  have hh := hasRankLe_add (twoRealOneComplex_centralizer_hasRankLe_five X P Q hX) hr
  convert hh using 1
  funext k
  exact hc k

/-- The real part of a complex outer-product line uses three real generators. -/
theorem complex_outer_expansion (a b : Fin 4 → ℂ) (z : ℂ) :
    Matrix.of (fun i j => (z * (a i * b j)).re) =
      (z.re + z.im) • vecMulVec (fun i => (a i).re) (fun j => (b j).re) +
      (-z.re + z.im) • vecMulVec (fun i => (a i).im) (fun j => (b j).im) +
      (-z.im) • vecMulVec (fun i => (a i).re + (a i).im)
        (fun j => (b j).re + (b j).im) := by
  ext i j
  simp only [Matrix.of_apply, Complex.mul_re, Complex.mul_im, Matrix.add_apply,
    Matrix.smul_apply, smul_eq_mul, vecMulVec_apply]
  ring

/-- The definite branch: five spectral generators and three real generators. -/
theorem twoRealOneComplex_plus_complexRankOne_hasRankLe_eight {p : ℕ}
    (T : Tensor3 ℝ 4 4 p) (P Q : Mat ℝ) (a b : Fin 4 → ℂ)
    (h : ∀ k, ∃ X : Mat ℝ, InSpectralAlgebra P Q X ∧
      ∃ z : ℂ, T k = X + Matrix.of (fun i j => (z * (a i * b j)).re)) :
    HasRankLe T 8 := by
  apply twoRealOneComplex_plus_threeRankOne_hasRankLe_eight T P Q
    ![fun i => (a i).re, fun i => (a i).im, fun i => (a i).re + (a i).im]
    ![fun j => (b j).re, fun j => (b j).im, fun j => (b j).re + (b j).im]
  intro k
  obtain ⟨X, hX, z, hz⟩ := h k
  refine ⟨X, hX, ![z.re + z.im, -z.re + z.im, -z.im], ?_⟩
  rw [hz, complex_outer_expansion]
  simp [Fin.sum_univ_three]

/-- The parabolic branch includes the null point and its tangent direction. -/
theorem twoRealOneComplex_plus_tangentSegre_hasRankLe_eight {p : ℕ}
    (T : Tensor3 ℝ 4 4 p) (P Q : Mat ℝ) (a b a' b' : Fin 4 → ℝ)
    (h : ∀ k, ∃ X : Mat ℝ, InSpectralAlgebra P Q X ∧
      ∃ s t : ℝ, T k = X + s • vecMulVec a b +
        t • (vecMulVec a' b + vecMulVec a b')) : HasRankLe T 8 := by
  apply twoRealOneComplex_plus_threeRankOne_hasRankLe_eight T P Q
    ![a, a', a] ![b, b, b']
  intro k
  obtain ⟨X, hX, s, t, ht⟩ := h k
  refine ⟨X, hX, ![s, t, t], ?_⟩
  rw [ht]
  simp [Fin.sum_univ_three, smul_add, add_assoc]

/-- Spectral blocks form a multiplicatively closed algebra. -/
theorem spectralBlock_mul (s t a b S T A B : ℝ) :
    spectralBlock s t a b * spectralBlock S T A B =
      spectralBlock (s * S) (t * T) (a * A - b * B) (a * B + b * A) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [spectralBlock, Matrix.mul_apply, Fin.sum_univ_four] <;> ring

/-- A polynomial in a spectral block remains a spectral block. -/
theorem polynomial_spectralBlock (s t a b : ℝ) (f : Polynomial ℝ) :
    ∃ S T A B : ℝ, aeval (spectralBlock s t a b) f = spectralBlock S T A B := by
  induction f using Polynomial.induction_on' with
  | add f g hf hg =>
    obtain ⟨S, T, A, B, hf⟩ := hf
    obtain ⟨S', T', A', B', hg⟩ := hg
    refine ⟨S + S', T + T', A + A', B + B', ?_⟩
    rw [map_add, hf, hg]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [spectralBlock, add_comm]
  | monomial n c =>
    have hp : ∀ n : ℕ, ∃ S T A B : ℝ,
        spectralBlock s t a b ^ n = spectralBlock S T A B := by
      intro n
      induction n with
      | zero => exact ⟨1, 1, 1, 0, by ext i j; fin_cases i <;> fin_cases j <;>
          simp [spectralBlock]⟩
      | succ n hn =>
        obtain ⟨S, T, A, B, hn⟩ := hn
        exact ⟨S * s, T * t, A * a - B * b, A * b + B * a,
          by rw [pow_succ, hn, spectralBlock_mul]⟩
    obtain ⟨S, T, A, B, hn⟩ := hp n
    refine ⟨c * S, c * T, c * A, c * B, ?_⟩
    rw [aeval_monomial, Algebra.algebraMap_eq_smul_one, Matrix.smul_mul,
      Matrix.one_mul, hn]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [spectralBlock]

/-- Polynomial evaluation respects a supplied real similarity. -/
theorem aeval_similarity (P Q D : Mat ℝ) (hPQ : P * Q = 1) (hQP : Q * P = 1)
    (f : Polynomial ℝ) : aeval (P * D * Q) f = P * aeval D f * Q := by
  have hp (n : ℕ) : (P * D * Q) ^ n = P * D ^ n * Q := by
    induction n with
    | zero => simp [hPQ]
    | succ n hn =>
      rw [pow_succ, hn, pow_succ]
      simp [Matrix.mul_assoc, ← Matrix.mul_assoc Q P, hQP]
  induction f using Polynomial.induction_on' with
  | add f g hf hg => simp only [map_add, hf, hg, mul_add, add_mul]
  | monomial n c =>
    simp only [aeval_monomial, Algebra.algebraMap_eq_smul_one, Matrix.smul_mul,
      Matrix.one_mul, hp, Matrix.mul_smul]

/-- Actual polynomials in a conjugate spectral block satisfy the five-term bound.
No separation condition on the two real roots is needed for this containment. -/
theorem twoRealOneComplex_polynomial_hasRankLe_five {p : ℕ}
    (T : Tensor3 ℝ 4 4 p) (M P Q : Mat ℝ) (s t a b : ℝ)
    (hPQ : P * Q = 1) (hQP : Q * P = 1)
    (hM : M = P * spectralBlock s t a b * Q)
    (h : ∀ k, ∃ f : Polynomial ℝ, T k = aeval M f) : HasRankLe T 5 := by
  apply twoRealOneComplex_centralizer_hasRankLe_five T P Q
  intro k
  obtain ⟨f, hf⟩ := h k
  obtain ⟨S, T, A, B, hblock⟩ := polynomial_spectralBlock s t a b f
  refine ⟨S, T, A, B, ?_⟩
  rw [hf, hM, aeval_similarity P Q _ hPQ hQP, hblock]

/-- Membership in the generated real algebra supplies the polynomial witness. -/
theorem twoRealOneComplex_adjoin_hasRankLe_five {p : ℕ}
    (T : Tensor3 ℝ 4 4 p) (M P Q : Mat ℝ) (s t a b : ℝ)
    (hPQ : P * Q = 1) (hQP : Q * P = 1)
    (hM : M = P * spectralBlock s t a b * Q)
    (h : ∀ k, T k ∈ Algebra.adjoin ℝ ({M} : Set (Mat ℝ))) : HasRankLe T 5 := by
  apply twoRealOneComplex_polynomial_hasRankLe_five T M P Q s t a b hPQ hQP hM
  intro k
  obtain ⟨f, hf⟩ := Algebra.adjoin_mem_exists_aeval ℝ M (h k)
  exact ⟨f, hf.symm⟩

/-- A real matrix of rank at most one is an outer product, including zero. -/
theorem outer_product_of_rank_le_one (D : Mat ℝ) (hD : D.rank ≤ 1) :
    ∃ u v : Fin 4 → ℝ, D = vecMulVec u v := by
  classical
  let S := LinearMap.range D.mulVecLin
  obtain ⟨u, hu⟩ := finrank_le_one_iff.mp hD
  let col (j : Fin 4) : S := ⟨D.mulVecLin (Pi.single j 1), ⟨_, rfl⟩⟩
  choose v hv using fun j => hu (col j)
  refine ⟨u.val, v, ?_⟩
  ext i j
  have hh := congrArg (fun z : S => z.val i) (hv j)
  simpa [col, Matrix.mulVecLin_apply, mulVec_single_one, vecMulVec_apply, mul_comm] using hh.symm

/-- The literal spanning-space form of the five-plus-three bound. -/
theorem twoRealOneComplex_plus_rank_le_one_span_hasRankLe_eight {p : ℕ}
    (T : Tensor3 ℝ 4 4 p) (P Q : Mat ℝ) (rho : Fin 3 → Mat ℝ)
    (hr : ∀ l, (rho l).rank ≤ 1)
    (h : ∀ k, ∃ X : Mat ℝ, InSpectralAlgebra P Q X ∧
      T k - X ∈ Submodule.span ℝ (Set.range rho)) : HasRankLe T 8 := by
  classical
  choose u v huv using fun l => outer_product_of_rank_le_one (rho l) (hr l)
  apply twoRealOneComplex_plus_threeRankOne_hasRankLe_eight T P Q u v
  intro k
  obtain ⟨X, hX, hspan⟩ := h k
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hspan
  refine ⟨X, hX, c, ?_⟩
  have he : (∑ l : Fin 3, c l • rho l) = T k - X := hc
  simp only [huv] at he
  rw [he]
  abel

/-- Polarization without the inessential factor of two. -/
def polarMinor (p d : Mat ℂ) (i j k l : Fin 4) : ℂ :=
  p i k * d j l + d i k * p j l - p i l * d j k - d i l * p j k

/-- The six polarized complementary minors. -/
def PolarSystem (p d : Mat ℂ) : Prop :=
  polarMinor p d 0 1 2 3 = 0 ∧ polarMinor p d 0 2 1 3 = 0 ∧
  polarMinor p d 0 3 1 2 = 0 ∧ polarMinor p d 1 2 0 3 = 0 ∧
  polarMinor p d 1 3 0 2 = 0 ∧ polarMinor p d 2 3 0 1 = 0

/-- A normalized solution of the six equations is an additive row/column pattern. -/
theorem additive_pattern (t : Mat ℂ)
    (h : PolarSystem (vecMulVec (fun _ => 1) (fun _ => 1)) t) :
    ∃ a b : Fin 4 → ℂ, ∀ i j, i ≠ j → t i j = a i + b j := by
  obtain ⟨h0, h1, h2, h3, h4, h5⟩ := h
  simp only [polarMinor, vecMulVec_apply, one_mul, mul_one] at h0 h1 h2 h3 h4 h5
  refine ⟨![0, t 1 2 - t 0 2, t 2 1 - t 0 1, t 3 1 - t 0 1],
    ![t 1 0 - t 1 2 + t 0 2, t 0 1, t 0 2, t 0 3], ?_⟩
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp_all
  · linear_combination h0
  · linear_combination -h0 + h1 - h3
  · linear_combination h1
  · linear_combination h2 - h4
  · linear_combination h2

/-- R57 Lemma P: the full-support polarized system is the Segre tangent space. -/
theorem polar_system (u v : Fin 4 → ℂ) (d : Mat ℂ)
    (hu : ∀ i, u i ≠ 0) (hv : ∀ j, v j ≠ 0)
    (h : PolarSystem (vecMulVec u v) d) :
    ∃ a b : Fin 4 → ℂ, ∀ i j, i ≠ j →
      d i j = u i * v j * (a i + b j) := by
  let t : Mat ℂ := fun i j => d i j / (u i * v j)
  have norm (i j k l : Fin 4) (hh : polarMinor (vecMulVec u v) d i j k l = 0) :
      polarMinor (vecMulVec (fun _ => 1) (fun _ => 1)) t i j k l = 0 := by
    have he : polarMinor (vecMulVec u v) d i j k l =
        (u i * u j * v k * v l) *
          polarMinor (vecMulVec (fun _ => 1) (fun _ => 1)) t i j k l := by
      dsimp [polarMinor, t, vecMulVec]
      field_simp [hu, hv]
    rw [he] at hh
    exact (mul_eq_zero.mp hh).resolve_left
      (mul_ne_zero (mul_ne_zero (mul_ne_zero (hu i) (hu j)) (hv k)) (hv l))
  obtain ⟨h0, h1, h2, h3, h4, h5⟩ := h
  obtain ⟨a, b, hab⟩ := additive_pattern t
    ⟨norm 0 1 2 3 h0, norm 0 2 1 3 h1, norm 0 3 1 2 h2,
      norm 1 2 0 3 h3, norm 1 3 0 2 h4, norm 2 3 0 1 h5⟩
  refine ⟨a, b, ?_⟩
  intro i j hij
  have hh := hab i j hij
  change d i j / (u i * v j) = _ at hh
  exact (div_eq_iff (mul_ne_zero (hu i) (hv j))).mp hh |>.trans (mul_comm _ _)

/-- Lemma P with precisely the off-diagonal hypothesis used in the net. -/
theorem polar_system_offdiag (u v : Fin 4 → ℂ) (d : Mat ℂ)
    (hu : ∀ i, u i ≠ 0) (hv : ∀ j, v j ≠ 0)
    (h : PolarSystem (offdiag (vecMulVec u v)) d) :
    ∃ a b : Fin 4 → ℂ, ∀ i j, i ≠ j →
      d i j = u i * v j * (a i + b j) := by
  apply polar_system u v d hu hv
  simpa [PolarSystem, polarMinor, offdiag] using h

/-- Commuting matrices preserve every real eigenspace of the central matrix. -/
theorem central_eigenspace_invariant (N X : Mat ℝ) (lam : ℝ)
    (h : N * X = X * N) (v : Fin 4 → ℝ) (hv : N *ᵥ v = lam • v) :
    N *ᵥ (X *ᵥ v) = lam • (X *ᵥ v) := by
  rw [mulVec_mulVec, h, ← mulVec_mulVec, hv, mulVec_smul]

/-- The audited polynomial extracting the semisimple complex structure. -/
def correctedComplexStructure (T : Mat ℝ) : Mat ℝ :=
  (1 / 2 : ℝ) • ((3 : ℝ) • T + T ^ 3)

/-- Polynomial identity valid even for defective complex-pair blocks. -/
theorem correctedComplexStructure_identity (T : Mat ℝ) :
    correctedComplexStructure T * correctedComplexStructure T + 1 =
      (1 / 4 : ℝ) • ((T ^ 2 + 1) ^ 2 * (T ^ 2 + (4 : ℝ) • 1)) := by
  simp only [correctedComplexStructure, pow_succ, pow_zero, mul_add, add_mul,
    Matrix.smul_mul, Matrix.mul_smul, smul_add, smul_smul, one_mul, mul_one,
    mul_assoc]
  module

/-- The repeated-pair nilpotent relation gives an actual complex structure. -/
theorem correctedComplexStructure_square (T : Mat ℝ)
    (h : (T ^ 2 + 1) ^ 2 = 0) :
    correctedComplexStructure T * correctedComplexStructure T = -1 := by
  have hh := correctedComplexStructure_identity T
  rw [h, zero_mul, smul_zero] at hh
  exact eq_neg_of_add_eq_zero_left hh

/-- Polynomial extraction preserves every commutation relation. -/
theorem correctedComplexStructure_commutes (T X : Mat ℝ) (h : T * X = X * T) :
    correctedComplexStructure T * X = X * correctedComplexStructure T := by
  have hp : T ^ 3 * X = X * T ^ 3 := (Commute.pow_left h 3).eq
  simp only [correctedComplexStructure, Matrix.smul_mul, Matrix.mul_smul,
    add_mul, mul_add, h, hp]

/-- Conjugation of eigen-indices for a two-real, one-complex-pair slice. -/
def sigma : Equiv.Perm (Fin 4) := Equiv.swap 2 3

/-- Real vectors in the complex eigenbasis. -/
def SigmaReal (a : Fin 4 → ℂ) : Prop := ∀ i, a (sigma i) = star (a i)

/-- Reality of an off-diagonal matrix in the eigenbasis. -/
def SigmaRealOffdiag (p : Mat ℂ) : Prop :=
  ∀ i j, i ≠ j → p (sigma i) (sigma j) = star (p i j)

/-- Under full support, off-diagonal reality determines diagonal reality too. -/
theorem full_support_product_reality (u v : Fin 4 → ℂ)
    (hu : ∀ i, u i ≠ 0) (hv : ∀ j, v j ≠ 0)
    (h : SigmaRealOffdiag (vecMulVec u v)) :
    ∀ i j, u (sigma i) * v (sigma j) = star (u i * v j) := by
  have hd (i j k : Fin 4) (hij : i ≠ j) (hki : k ≠ i) (hkj : k ≠ j) :
      u (sigma i) * v (sigma i) = star (u i * v i) := by
    apply mul_right_cancel₀ (star_ne_zero.mpr (mul_ne_zero (hu k) (hv j)))
    calc
      (u (sigma i) * v (sigma i)) * star (u k * v j) =
          (u (sigma i) * v (sigma j)) * (u (sigma k) * v (sigma i)) := by
        rw [← show u (sigma k) * v (sigma j) = star (u k * v j) from h k j hkj]
        ring
      _ = star (u i * v j) * star (u k * v i) := by
        rw [show u (sigma i) * v (sigma j) = star (u i * v j) from h i j hij,
          show u (sigma k) * v (sigma i) = star (u k * v i) from h k i hki]
      _ = star (u i * v i) * star (u k * v j) := by
        simp only [← star_mul]
        congr 1
        ring
  intro i j
  by_cases hij : i = j
  · subst j
    fin_cases i
    · exact hd 0 1 2 (by decide) (by decide) (by decide)
    · exact hd 1 0 2 (by decide) (by decide) (by decide)
    · exact hd 2 0 1 (by decide) (by decide) (by decide)
    · exact hd 3 0 1 (by decide) (by decide) (by decide)
  · exact h i j hij

/-- Reality descent for full-support image points, the case needed by Lemma P. -/
theorem reality_descent_full_support (u v : Fin 4 → ℂ)
    (hu : ∀ i, u i ≠ 0) (hv : ∀ j, v j ≠ 0)
    (h : SigmaRealOffdiag (vecMulVec u v)) :
    ∃ a b : Fin 4 → ℂ, SigmaReal a ∧ SigmaReal b ∧
      offdiag (vecMulVec a b) = offdiag (vecMulVec u v) := by
  have hr := full_support_product_reality u v hu hv h
  have hs : sigma 0 = 0 := by decide
  have h0 (i : Fin 4) : u (sigma i) * v 0 = star (u i * v 0) := by
    simpa only [hs] using hr i 0
  have h00 : u 0 * v 0 = star (u 0 * v 0) := by
    simpa only [hs] using hr 0 0
  refine ⟨fun i => (u i * v 0) / (u 0 * v 0), fun j => u 0 * v j, ?_, ?_, ?_⟩
  · intro i
    change (u (sigma i) * v 0) / (u 0 * v 0) = star ((u i * v 0) / (u 0 * v 0))
    rw [h0, star_div₀, ← h00]
  · intro j
    simpa only [hs] using hr 0 j
  · ext i j
    by_cases hij : i = j
    · simp [offdiag, hij]
    · simp only [offdiag, hij, ↓reduceIte, vecMulVec_apply]
      field_simp [hu, hv]

/-- The disconnected real-index support has invariant factors. -/
theorem reality_descent_real_pair (x y : ℂ) (hx : star x = x) (hy : star y = y) :
    ∃ a b : Fin 4 → ℂ, SigmaReal a ∧ SigmaReal b ∧
      offdiag (vecMulVec a b) =
        offdiag (!![0, x, 0, 0; y, 0, 0, 0; 0, 0, 0, 0; 0, 0, 0, 0] : Mat ℂ) := by
  refine ⟨![1, 1, 0, 0], ![y, x, 0, 0], ?_, ?_, ?_⟩
  · intro i
    fin_cases i <;> simp [sigma, Equiv.swap_apply_def]
  · intro i
    fin_cases i <;> simp [sigma, Equiv.swap_apply_def, hx, hy]
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [offdiag, vecMulVec_apply]

/-- The disconnected conjugate-pair support also has invariant factors. -/
theorem reality_descent_complex_pair (z : ℂ) :
    ∃ a b : Fin 4 → ℂ, SigmaReal a ∧ SigmaReal b ∧
      offdiag (vecMulVec a b) =
        offdiag (!![0, 0, 0, 0; 0, 0, 0, 0; 0, 0, 0, z;
          0, 0, star z, 0] : Mat ℂ) := by
  refine ⟨![0, 0, z, star z], ![0, 0, 1, 1], ?_, ?_, ?_⟩
  · intro i
    fin_cases i <;> simp [sigma, Equiv.swap_apply_def]
  · intro i
    fin_cases i <;> simp [sigma, Equiv.swap_apply_def]
  · ext i j
    fin_cases i <;> fin_cases j <;> simp [offdiag, vecMulVec_apply]

end Maxrank444.Real.PersistentPfaffianNet
