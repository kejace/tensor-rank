module

public import RealComon444.Defs
public import RealComon444.RealQuadratics

/-!
# Real square covers

Matrices are kept in the ambient matrix space. A square cover means containment in a linear
span, so signed coefficients are permitted. The six fixed ternary squares below give an
explicit coordinate decomposition without an eigenvalue computation.

The canonical indefinite hyperplanes are treated explicitly. The general four- and
five-square cover theorems for subspaces of bounded dimension are not established here.
-/

@[expose] public section

namespace RealComon444

open TensorRankCore

/-- Symmetric matrices, as a subspace of all matrices. -/
def symmMatrices (n : ℕ) : Submodule ℝ (Matrix (Fin n) (Fin n) ℝ) where
  carrier := {M | ∀ i j, M i j = M j i}
  zero_mem' := by simp
  add_mem' := by
    intro A B hA hB i j
    change A i j + B i j = A j i + B j i
    rw [hA i j, hB i j]
  smul_mem' := by
    intro c A hA i j
    change c * A i j = c * A j i
    rw [hA i j]

/-- A cover by `r` squares. Zero vectors permit padding a smaller cover. -/
def HasSquareCover {n : ℕ}
    (S : Submodule ℝ (Matrix (Fin n) (Fin n) ℝ)) (r : ℕ) : Prop :=
  ∃ v : Fin r → Fin n → ℝ,
    S ≤ Submodule.span ℝ (Set.range fun a => squareMat (v a))

theorem squareMat_mem_symmMatrices {n : ℕ} (v : Fin n → ℝ) :
    squareMat v ∈ symmMatrices n := by
  intro i j
  exact mul_comm _ _

theorem span_squareMat_le_symmMatrices {n r : ℕ} (v : Fin r → Fin n → ℝ) :
    Submodule.span ℝ (Set.range fun a => squareMat (v a)) ≤ symmMatrices n := by
  exact Submodule.span_le.mpr (by rintro _ ⟨a, rfl⟩; exact squareMat_mem_symmMatrices (v a))

theorem HasSquareCover.symm {n r : ℕ}
    {S : Submodule ℝ (Matrix (Fin n) (Fin n) ℝ)} (h : HasSquareCover S r) :
    S ≤ symmMatrices n := by
  obtain ⟨v, hv⟩ := h
  exact hv.trans (span_squareMat_le_symmMatrices v)

theorem HasSquareCover.subspace {n r : ℕ}
    {S U : Submodule ℝ (Matrix (Fin n) (Fin n) ℝ)}
    (h : HasSquareCover S r) (hUS : U ≤ S) : HasSquareCover U r := by
  obtain ⟨v, hv⟩ := h
  exact ⟨v, hUS.trans hv⟩

/-- The standard coordinate vector, expressed without a choice of basis. -/
def coordVec {n : ℕ} (a : Fin n) : Fin n → ℝ :=
  fun i => if i = a then 1 else 0

/-- The six vectors whose squares form the standard ternary square basis. -/
def ternarySquareVectors : Fin 6 → Fin 3 → ℝ :=
  ![coordVec 0, coordVec 1, coordVec 2,
    coordVec 0 + coordVec 1, coordVec 0 + coordVec 2, coordVec 1 + coordVec 2]

/-- Coefficients of a symmetric ternary matrix in the six-square basis. -/
def ternarySquareCoeffs (M : Matrix (Fin 3) (Fin 3) ℝ) : Fin 6 → ℝ :=
  ![M 0 0 - M 0 1 - M 0 2,
    M 1 1 - M 0 1 - M 1 2,
    M 2 2 - M 0 2 - M 1 2,
    M 0 1, M 0 2, M 1 2]

/-- The coordinate identity behind the six-square cover. -/
theorem ternary_square_expansion (M : Matrix (Fin 3) (Fin 3) ℝ)
    (hM : M ∈ symmMatrices 3) :
    M = ∑ a : Fin 6, ternarySquareCoeffs M a • squareMat (ternarySquareVectors a) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_succ, ternarySquareCoeffs, ternarySquareVectors, coordVec,
      squareMat, Fin.isValue]
  all_goals exact hM _ _

/-- Every real symmetric ternary matrix is in the span of the six displayed squares. -/
theorem mem_span_ternary_squares {M : Matrix (Fin 3) (Fin 3) ℝ}
    (hM : M ∈ symmMatrices 3) :
    M ∈ Submodule.span ℝ (Set.range fun a => squareMat (ternarySquareVectors a)) := by
  rw [ternary_square_expansion M hM]
  exact Submodule.sum_mem _ fun a _ =>
    Submodule.smul_mem _ _ (Submodule.subset_span ⟨a, rfl⟩)

/-- The six-square cover in dimension three uses the same vectors for every subspace. -/
theorem six_square_cover_dim3 : HasSquareCover (symmMatrices 3) 6 :=
  ⟨ternarySquareVectors, fun _ hM => mem_span_ternary_squares hM⟩

theorem span_ternary_squares :
    Submodule.span ℝ (Set.range fun a => squareMat (ternarySquareVectors a)) =
      symmMatrices 3 :=
  le_antisymm (span_squareMat_le_symmMatrices _) (fun _ hM => mem_span_ternary_squares hM)

/-- Extract coefficients from membership in the span of a finite family of squares. -/
theorem mem_span_squares_iff {n r : ℕ} (v : Fin r → Fin n → ℝ)
    (M : Matrix (Fin n) (Fin n) ℝ) :
    M ∈ Submodule.span ℝ (Set.range fun a => squareMat (v a)) ↔
      ∃ c : Fin r → ℝ, M = ∑ a, c a • squareMat (v a) := by
  simpa only [eq_comm] using
    (Submodule.mem_span_range_iff_exists_fun ℝ (v := fun a => squareMat (v a)) (x := M))

/-- Every covered matrix admits signed coefficients in the chosen square family. -/
theorem HasSquareCover.exists_coeffs {n r : ℕ}
    {S : Submodule ℝ (Matrix (Fin n) (Fin n) ℝ)} (h : HasSquareCover S r) :
    ∃ v : Fin r → Fin n → ℝ, ∀ M ∈ S,
      ∃ c : Fin r → ℝ, M = ∑ a, c a • squareMat (v a) := by
  obtain ⟨v, hv⟩ := h
  exact ⟨v, fun M hM => (mem_span_squares_iff v M).mp (hv hM)⟩

/-- Padding a square cover only enlarges its allowed length. -/
theorem HasSquareCover.mono {n r s : ℕ}
    {S : Submodule ℝ (Matrix (Fin n) (Fin n) ℝ)}
    (h : HasSquareCover S r) (hrs : r ≤ s) : HasSquareCover S s := by
  obtain ⟨v, hv⟩ := h
  refine ⟨fun a => if ha : a.val < r then v ⟨a.val, ha⟩ else 0, hv.trans ?_⟩
  refine Submodule.span_mono ?_
  rintro _ ⟨a, rfl⟩
  exact ⟨⟨a.val, lt_of_lt_of_le a.isLt hrs⟩, by simp [a.isLt]⟩

/-- The zero subspace needs no squares. -/
theorem hasSquareCover_bot (n : ℕ) :
    HasSquareCover (⊥ : Submodule ℝ (Matrix (Fin n) (Fin n) ℝ)) 0 :=
  ⟨fun a => Fin.elim0 a, bot_le⟩

/-- Polarization of outer squares, with no positivity requirement. -/
theorem squareMat_add {n : ℕ} (u v : Fin n → ℝ) :
    squareMat (u + v) = squareMat u + squareMat v +
      Matrix.of (fun i j => u i * v j + v i * u j) := by
  ext i j
  change (u i + v i) * (u j + v j) =
    u i * u j + v i * v j + (u i * v j + v i * u j)
  ring

/-- Squaring a scalar multiple scales the outer square by the square of that scalar. -/
theorem squareMat_smul {n : ℕ} (c : ℝ) (v : Fin n → ℝ) :
    squareMat (c • v) = c ^ 2 • squareMat v := by
  ext i j
  change (c * v i) * (c * v j) = c ^ 2 * (v i * v j)
  ring

/-- Three fixed squares spanning all binary symmetric matrices. -/
def binarySquareVectors : Fin 3 → Fin 2 → ℝ :=
  ![coordVec 0, coordVec 1, coordVec 0 + coordVec 1]

def binarySquareCoeffs (M : Matrix (Fin 2) (Fin 2) ℝ) : Fin 3 → ℝ :=
  ![M 0 0 - M 0 1, M 1 1 - M 0 1, M 0 1]

/-- Binary version of the explicit coordinate expansion. -/
theorem binary_square_expansion (M : Matrix (Fin 2) (Fin 2) ℝ)
    (hM : M ∈ symmMatrices 2) :
    M = ∑ a : Fin 3, binarySquareCoeffs M a • squareMat (binarySquareVectors a) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_succ, binarySquareCoeffs, binarySquareVectors, coordVec, squareMat]
  exact hM _ _

/-- The binary three-square cover used in the single wedge direction case. -/
theorem three_square_cover_dim2 : HasSquareCover (symmMatrices 2) 3 := by
  refine ⟨binarySquareVectors, fun M hM => ?_⟩
  rw [binary_square_expansion M hM]
  exact Submodule.sum_mem _ fun a _ =>
    Submodule.smul_mem _ _ (Submodule.subset_span ⟨a, rfl⟩)

/-- No nonzero real vector has a zero outer square. -/
theorem squareMat_eq_zero_iff {n : ℕ} (v : Fin n → ℝ) : squareMat v = 0 ↔ v = 0 := by
  constructor
  · intro h
    ext i
    have hi := congrFun (congrFun h i) i
    change v i * v i = 0 at hi
    exact mul_self_eq_zero.mp hi
  · rintro rfl
    ext i j
    simp [squareMat]

/-- The universal six-square family covers every symmetric ternary subspace. -/
theorem six_square_cover_of_subspace
    {S : Submodule ℝ (Matrix (Fin 3) (Fin 3) ℝ)} (hS : S ≤ symmMatrices 3) :
    HasSquareCover S 6 :=
  six_square_cover_dim3.subspace hS

/-- All six displayed generators are nonzero vectors. -/
theorem ternarySquareVectors_ne_zero (a : Fin 6) : ternarySquareVectors a ≠ 0 := by
  fin_cases a <;> intro h
  all_goals
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    have h2 := congrFun h 2
    norm_num [ternarySquareVectors, coordVec] at *

/-- Five rational null vectors for `x² + y² - z²`. -/
def lorentzNullVectors : Fin 5 → Fin 3 → ℝ :=
  ![![1, 0, 1], ![1, 0, -1], ![0, 1, 1], ![0, 1, -1], ![3, 4, 5]]

/-- Signed coefficients in the null-square basis for the Lorentz hyperplane. -/
noncomputable def lorentzSquareCoeffs (M : Matrix (Fin 3) (Fin 3) ℝ) : Fin 5 → ℝ :=
  let c := M 0 1 / 12
  ![(M 0 0 + M 0 2 - 24 * c) / 2,
    (M 0 0 - M 0 2 + 6 * c) / 2,
    (M 1 1 + M 1 2 - 36 * c) / 2,
    (M 1 1 - M 1 2 + 4 * c) / 2, c]

/-- Each of the five vectors is null for the same indefinite quadratic. -/
theorem lorentzNullVectors_null (a : Fin 5) :
    lorentzNullVectors a 0 ^ 2 + lorentzNullVectors a 1 ^ 2 -
      lorentzNullVectors a 2 ^ 2 = 0 := by
  fin_cases a <;> norm_num [lorentzNullVectors]

/-- Null squares span the annihilating hyperplane of `x² + y² - z²`. -/
theorem lorentz_square_expansion (M : Matrix (Fin 3) (Fin 3) ℝ)
    (hM : M ∈ symmMatrices 3) (hd : M 2 2 = M 0 0 + M 1 1) :
    M = ∑ a : Fin 5, lorentzSquareCoeffs M a • squareMat (lorentzNullVectors a) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [Fin.sum_univ_succ, lorentzSquareCoeffs, lorentzNullVectors, squareMat]
  all_goals linarith [hM 1 0, hM 2 0, hM 2 1]

/-- The canonical rank-three indefinite annihilator supplies a five-square cover. -/
theorem five_square_cover_lorentz_hyperplane
    {S : Submodule ℝ (Matrix (Fin 3) (Fin 3) ℝ)}
    (hS : S ≤ symmMatrices 3) (hd : ∀ M ∈ S, M 2 2 = M 0 0 + M 1 1) :
    HasSquareCover S 5 := by
  refine ⟨lorentzNullVectors, fun M hM => ?_⟩
  rw [lorentz_square_expansion M (hS hM) (hd M hM)]
  exact Submodule.sum_mem _ fun a _ =>
    Submodule.smul_mem _ _ (Submodule.subset_span ⟨a, rfl⟩)

/-- Null-square generators for the rank-two indefinite quadratic `xy`. -/
def splitNullVectors : Fin 5 → Fin 3 → ℝ :=
  ![coordVec 0, coordVec 1, coordVec 2, coordVec 0 + coordVec 2, coordVec 1 + coordVec 2]

def splitSquareCoeffs (M : Matrix (Fin 3) (Fin 3) ℝ) : Fin 5 → ℝ :=
  ![M 0 0 - M 0 2, M 1 1 - M 1 2, M 2 2 - M 0 2 - M 1 2, M 0 2, M 1 2]

theorem splitNullVectors_null (a : Fin 5) :
    splitNullVectors a 0 * splitNullVectors a 1 = 0 := by
  fin_cases a <;> norm_num [splitNullVectors, coordVec]

/-- Null squares span the hyperplane of symmetric matrices with vanishing `01` entry. -/
theorem split_square_expansion (M : Matrix (Fin 3) (Fin 3) ℝ)
    (hM : M ∈ symmMatrices 3) (hd : M 0 1 = 0) :
    M = ∑ a : Fin 5, splitSquareCoeffs M a • squareMat (splitNullVectors a) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Fin.sum_univ_succ, splitSquareCoeffs, splitNullVectors, coordVec, squareMat, hd]
  all_goals linarith [hM 1 0, hM 2 0, hM 2 1]

/-- The canonical rank-two indefinite annihilator supplies a five-square cover. -/
theorem five_square_cover_split_hyperplane
    {S : Submodule ℝ (Matrix (Fin 3) (Fin 3) ℝ)}
    (hS : S ≤ symmMatrices 3) (hd : ∀ M ∈ S, M 0 1 = 0) : HasSquareCover S 5 := by
  refine ⟨splitNullVectors, fun M hM => ?_⟩
  rw [split_square_expansion M (hS hM) (hd M hM)]
  exact Submodule.sum_mem _ fun a _ =>
    Submodule.smul_mem _ _ (Submodule.subset_span ⟨a, rfl⟩)

/-- Congruence transports quadratic matrices between coordinate spaces. -/
def squareCongruence {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    Matrix (Fin n) (Fin n) ℝ →ₗ[ℝ] Matrix (Fin m) (Fin m) ℝ where
  toFun M := A * M * A.transpose
  map_add' M N := by rw [Matrix.mul_add, Matrix.add_mul]
  map_smul' c M := by simp only [RingHom.id_apply, Matrix.mul_smul, Matrix.smul_mul]

/-- Congruence sends an outer square to the outer square of the transformed vector. -/
theorem squareCongruence_squareMat {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ)
    (v : Fin n → ℝ) : squareCongruence A (squareMat v) = squareMat (A.mulVec v) := by
  ext i j
  simp only [squareCongruence, LinearMap.coe_mk, AddHom.coe_mk, Matrix.mul_apply,
    Matrix.transpose_apply, squareMat, Matrix.mulVec, dotProduct,
    Finset.sum_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun a _ => by ring

/-- Every square cover is preserved by a linear change of coordinates, including an
inclusion of a smaller essential-variable space. -/
theorem HasSquareCover.map_congruence {m n r : ℕ}
    {S : Submodule ℝ (Matrix (Fin n) (Fin n) ℝ)} (hS : HasSquareCover S r)
    (A : Matrix (Fin m) (Fin n) ℝ) :
    HasSquareCover (S.map (squareCongruence A)) r := by
  obtain ⟨v, hv⟩ := hS
  refine ⟨fun a => A.mulVec (v a), ?_⟩
  have hspan : (Submodule.span ℝ (Set.range fun a => squareMat (v a))).map
      (squareCongruence A) =
      Submodule.span ℝ (Set.range fun a => squareMat (A.mulVec (v a))) := by
    rw [Submodule.map_span, ← Set.range_comp]
    apply congrArg (Submodule.span ℝ)
    apply congrArg Set.range
    funext a
    exact squareCongruence_squareMat A (v a)
  exact hspan ▸ Submodule.map_mono hv

/-- Each outer square has matrix rank at most one. -/
theorem squareMat_rank_le_one {n : ℕ} (v : Fin n → ℝ) : (squareMat v).rank ≤ 1 := by
  let A : Matrix (Fin n) (Fin 1) ℝ := fun i _ => v i
  let B : Matrix (Fin 1) (Fin n) ℝ := fun _ j => v j
  have hf : squareMat v = A * B := by
    ext i j
    change v i * v j = ∑ _a : Fin 1, v i * v j
    simp
  rw [hf]
  exact (Matrix.rank_mul_le_left A B).trans (Matrix.rank_le_width A)

/-- A nonzero real vector gives a matrix of rank exactly one. -/
theorem squareMat_rank_of_ne_zero {n : ℕ} {v : Fin n → ℝ} (hv : v ≠ 0) :
    (squareMat v).rank = 1 := by
  have hpos : (squareMat v).rank ≠ 0 := by
    intro h
    have hs : Submodule.span ℝ (Set.range (squareMat v).col) = ⊥ :=
      Submodule.finrank_eq_zero.mp h
    apply hv
    apply (squareMat_eq_zero_iff v).mp
    ext i j
    have hm : (squareMat v).col j ∈ Submodule.span ℝ (Set.range (squareMat v).col) :=
      Submodule.subset_span ⟨j, rfl⟩
    have hc : (squareMat v).col j = 0 := by simpa only [hs, Submodule.mem_bot] using hm
    exact congrFun hc i
  have hle := squareMat_rank_le_one v
  omega

/-- All six matrices in the universal ternary cover have rank exactly one. -/
theorem ternary_square_rank_one (a : Fin 6) :
    (squareMat (ternarySquareVectors a)).rank = 1 :=
  squareMat_rank_of_ne_zero (ternarySquareVectors_ne_zero a)

/-- A single real binary symmetric matrix needs at most two signed squares. In particular,
the definite case does not require factoring the quadratic into real linear factors. -/
theorem binary_two_square_decomposition (M : Matrix (Fin 2) (Fin 2) ℝ)
    (hM : M ∈ symmMatrices 2) :
    ∃ (c : Fin 2 → ℝ) (v : Fin 2 → Fin 2 → ℝ),
      M = ∑ a, c a • squareMat (v a) := by
  have h10 : M 1 0 = M 0 1 := hM 1 0
  by_cases ha : M 0 0 ≠ 0
  · refine ⟨![M 0 0, M 1 1 - M 0 1 ^ 2 / M 0 0],
      ![![1, M 0 1 / M 0 0], ![0, 1]], ?_⟩
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_succ, squareMat, h10]
    all_goals field_simp
    ring
  · have ha0 : M 0 0 = 0 := not_ne_iff.mp ha
    by_cases hd : M 1 1 ≠ 0
    · refine ⟨![M 1 1, M 0 0 - M 0 1 ^ 2 / M 1 1],
        ![![M 0 1 / M 1 1, 1], ![1, 0]], ?_⟩
      ext i j
      fin_cases i <;> fin_cases j <;> simp [Fin.sum_univ_succ, squareMat, h10]
      all_goals field_simp
      ring
    · have hd0 : M 1 1 = 0 := not_ne_iff.mp hd
      refine ⟨![M 0 1 / 2, -M 0 1 / 2], ![![1, 1], ![1, -1]], ?_⟩
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [Fin.sum_univ_succ, squareMat, h10, ha0, hd0]
      all_goals ring

end RealComon444
