module

public import Maxrank444.Real.LeafRFullCokernelCongruence
import Mathlib.LinearAlgebra.Matrix.Permutation

/-!
# Elementary congruence certificates for skew three-spaces

The two-dimensional pencil calculation uses a real complex structure.  Its
basis is the first coordinate vector followed by its image under that
structure, so no eigenvectors over the complex numbers are needed.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix AxisOvaloid
open scoped BigOperators

/-- A positive determinant pencil has a negative characteristic discriminant. -/
public theorem mat2_pencil_discriminant_neg
    (A : Matrix (Fin 2) (Fin 2) ℝ)
    (h : ∀ x : ℝ, 0 < (x • (1 : Matrix (Fin 2) (Fin 2) ℝ) + A).det) :
    A.trace ^ 2 - 4 * A.det < 0 := by
  have hx := h (-(A 0 0 + A 1 1) / 2)
  simp [Matrix.det_fin_two, Matrix.trace, Fin.sum_univ_two] at hx ⊢
  nlinarith

/-- Normalizing a positive determinant pencil preserves strict positivity. -/
public theorem mat2_normalized_pencil_positive
    (C₁ C₂ : Matrix (Fin 2) (Fin 2) ℝ)
    (h : ∀ ν η : ℝ, (ν, η) ≠ (0, 0) → 0 < (ν • C₁ + η • C₂).det) :
    IsUnit C₁.det ∧
      ∀ ν η : ℝ, (ν, η) ≠ (0, 0) →
        0 < (ν • (1 : Matrix (Fin 2) (Fin 2) ℝ) + η • (C₁⁻¹ * C₂)).det := by
  have hp : 0 < C₁.det := by simpa using h 1 0 (by norm_num)
  have hi : IsUnit C₁.det := isUnit_iff_ne_zero.mpr hp.ne'
  refine ⟨hi, ?_⟩
  intro ν η hn
  have he : ν • (1 : Matrix (Fin 2) (Fin 2) ℝ) + η • (C₁⁻¹ * C₂) =
      C₁⁻¹ * (ν • C₁ + η • C₂) := by
    rw [Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul,
      Matrix.nonsing_inv_mul C₁ hi]
  rw [he, Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv]
  exact mul_pos (inv_pos.mpr hp) (h ν η hn)

/-- A positive real two-dimensional determinant pencil is equivalent to
`span(I,J)`, with a nonzero change in its second coefficient. -/
public theorem mat2_posDef_pencil_congruent_I_J
    (C₁ C₂ : Matrix (Fin 2) (Fin 2) ℝ)
    (h : ∀ ν η : ℝ, (ν, η) ≠ (0, 0) → 0 < (ν • C₁ + η • C₂).det) :
    ∃ L R : Matrix (Fin 2) (Fin 2) ℝ,
      IsUnit L.det ∧ IsUnit R.det ∧
      ∃ c d : ℝ, d ≠ 0 ∧ L * C₁ * R = 1 ∧
        L * (c • C₁ + d • C₂) * R = !![0, -1; 1, 0] := by
  obtain ⟨hi, hp⟩ := mat2_normalized_pencil_positive C₁ C₂ h
  let A := C₁⁻¹ * C₂
  have hd := mat2_pencil_discriminant_neg A (fun x => by
    simpa [A] using hp x 1 (by simp))
  let t := (A 0 0 + A 1 1) / 2
  let k := Real.sqrt (A.det - t ^ 2)
  have hk0 : 0 < A.det - t ^ 2 := by
    simp [Matrix.trace, Fin.sum_univ_two] at hd
    dsimp [t]
    nlinarith
  have hk : 0 < k := Real.sqrt_pos.mpr hk0
  have hkne : k ≠ 0 := hk.ne'
  have hksq : k ^ 2 = A.det - t ^ 2 := Real.sq_sqrt hk0.le
  have hc : A 1 0 ≠ 0 := by
    have hh := hp (-A 0 0) 1 (by simp)
    simp only [one_smul] at hh
    change 0 < ((-A 0 0) • (1 : Matrix (Fin 2) (Fin 2) ℝ) + A).det at hh
    simp [Matrix.det_fin_two] at hh
    intro hz
    simp [hz] at hh
  let B : Matrix (Fin 2) (Fin 2) ℝ := k⁻¹ • (A - t • 1)
  let T : Matrix (Fin 2) (Fin 2) ℝ := !![1, (A 0 0 - t) / k; 0, A 1 0 / k]
  have hTi : IsUnit T.det := by
    apply isUnit_iff_ne_zero.mpr
    simpa [T, Matrix.det_fin_two] using div_ne_zero hc hkne
  have hBT : B * T = T * !![0, -1; 1, 0] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [B, T, Matrix.mul_apply, Fin.sum_univ_two, div_eq_mul_inv]
    · ring
    · field_simp
      simp [Matrix.det_fin_two] at hksq
      dsimp [t] at *
      nlinarith
    · ring
    · dsimp [t]
      ring
  have hJ : T⁻¹ * B * T = !![0, -1; 1, 0] := by
    rw [Matrix.mul_assoc, hBT, ← Matrix.mul_assoc,
      Matrix.nonsing_inv_mul T hTi, Matrix.one_mul]
  refine ⟨T⁻¹ * C₁⁻¹, T, ?_, hTi, -t / k, 1 / k,
    one_div_ne_zero hkne, ?_, ?_⟩
  · rw [Matrix.det_mul, Matrix.det_nonsing_inv, Matrix.det_nonsing_inv]
    simp only [Ring.inverse_eq_inv]
    exact (hTi.inv).mul hi.inv
  · rw [Matrix.mul_assoc T⁻¹ C₁⁻¹ C₁, Matrix.nonsing_inv_mul C₁ hi,
      Matrix.mul_one, Matrix.nonsing_inv_mul T hTi]
  · have he : C₁⁻¹ * ((-t / k) • C₁ + (1 / k) • C₂) = B := by
      rw [Matrix.mul_add, Matrix.mul_smul, Matrix.mul_smul,
        Matrix.nonsing_inv_mul C₁ hi]
      dsimp [B, A]
      module
    rw [Matrix.mul_assoc T⁻¹ C₁⁻¹, he]
    exact hJ

/-- The symmetric quaternion extraction matrix of a spatial rotation. -/
private def rotationGram (R : Matrix (Fin 3) (Fin 3) ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  !![1 + R 0 0 + R 1 1 + R 2 2, R 2 1 - R 1 2, R 0 2 - R 2 0, R 1 0 - R 0 1;
    R 2 1 - R 1 2, 1 + R 0 0 - R 1 1 - R 2 2, R 0 1 + R 1 0, R 0 2 + R 2 0;
    R 0 2 - R 2 0, R 0 1 + R 1 0, 1 - R 0 0 + R 1 1 - R 2 2, R 1 2 + R 2 1;
    R 1 0 - R 0 1, R 0 2 + R 2 0, R 1 2 + R 2 1, 1 - R 0 0 - R 1 1 + R 2 2]

private theorem rotationGram_symm (R : Matrix (Fin 3) (Fin 3) ℝ) :
    (rotationGram R)ᵀ = rotationGram R := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

/-- All principal-column minors vanish. This polynomial certificate avoids
choosing among the four square-root formulas. -/
private theorem rotationGram_minor
    (R : Matrix (Fin 3) (Fin 3) ℝ) (ho : Rᵀ * R = 1) (hd : R.det = 1)
    (i j k : Fin 4) :
    rotationGram R i j * rotationGram R k k =
      rotationGram R i k * rotationGram R k j := by
  have hr : R * Rᵀ = 1 := mul_eq_one_comm.mp ho
  have ha : R.adjugate = Rᵀ := Matrix.left_inv_eq_left_inv
    (by simpa [hd] using Matrix.adjugate_mul R) ho
  have h0 := congrArg (fun M => M 0 0) ho
  have h1 := congrArg (fun M => M 0 1) ho
  have h2 := congrArg (fun M => M 0 2) ho
  have h3 := congrArg (fun M => M 1 1) ho
  have h4 := congrArg (fun M => M 1 2) ho
  have h5 := congrArg (fun M => M 2 2) ho
  have h6 := congrArg (fun M => M 0 0) hr
  have h7 := congrArg (fun M => M 0 1) hr
  have h8 := congrArg (fun M => M 0 2) hr
  have h9 := congrArg (fun M => M 1 1) hr
  have h10 := congrArg (fun M => M 1 2) hr
  have h11 := congrArg (fun M => M 2 2) hr
  have h12 := congrArg (fun M => M 0 0) ha
  have h13 := congrArg (fun M => M 0 1) ha
  have h14 := congrArg (fun M => M 0 2) ha
  have h15 := congrArg (fun M => M 1 0) ha
  have h16 := congrArg (fun M => M 1 1) ha
  have h17 := congrArg (fun M => M 1 2) ha
  have h18 := congrArg (fun M => M 2 0) ha
  have h19 := congrArg (fun M => M 2 1) ha
  have h20 := congrArg (fun M => M 2 2) ha
  norm_num [Matrix.mul_apply, Fin.sum_univ_three, Matrix.adjugate_fin_three,
    Matrix.transpose_apply] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13 h14 h15 h16 h17 h18 h19 h20
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    norm_num [rotationGram]
  all_goals try ring1
  · linear_combination (-1) * h3 + (-1) * h5 + (1) * h6 + (-2) * h12
  · linear_combination (-1) * h0 + (-1) * h5 + (1) * h9 + (-2) * h16
  · linear_combination (1) * h5 + (-1) * h6 + (-1) * h9 + (-2) * h20
  · linear_combination (-1) * h4 + (1) * h10 + (-1) * h17 + (1) * h19
  · linear_combination (1) * h4 + (-1) * h10 + (-1) * h17 + (1) * h19
  · linear_combination (1) * h2 + (-1) * h8 + (1) * h14 + (-1) * h18
  · linear_combination (-1) * h2 + (1) * h8 + (1) * h14 + (-1) * h18
  · linear_combination (-1) * h1 + (1) * h7 + (-1) * h13 + (1) * h15
  · linear_combination (1) * h1 + (-1) * h7 + (-1) * h13 + (1) * h15
  · linear_combination (-1) * h4 + (1) * h10 + (-1) * h17 + (1) * h19
  · linear_combination (1) * h4 + (-1) * h10 + (-1) * h17 + (1) * h19
  · linear_combination (-1) * h3 + (-1) * h5 + (1) * h6 + (-2) * h12
  · linear_combination (1) * h5 + (-1) * h6 + (-1) * h9 + (2) * h20
  · linear_combination (-1) * h0 + (-1) * h5 + (1) * h9 + (2) * h16
  · linear_combination (1) * h1 + (1) * h7 + (-1) * h13 + (-1) * h15
  · linear_combination (-1) * h1 + (-1) * h7 + (-1) * h13 + (-1) * h15
  · linear_combination (1) * h2 + (1) * h8 + (-1) * h14 + (-1) * h18
  · linear_combination (-1) * h2 + (-1) * h8 + (-1) * h14 + (-1) * h18
  · linear_combination (1) * h2 + (-1) * h8 + (1) * h14 + (-1) * h18
  · linear_combination (-1) * h2 + (1) * h8 + (1) * h14 + (-1) * h18
  · linear_combination (1) * h1 + (1) * h7 + (-1) * h13 + (-1) * h15
  · linear_combination (-1) * h1 + (-1) * h7 + (-1) * h13 + (-1) * h15
  · linear_combination (-1) * h0 + (-1) * h5 + (1) * h9 + (-2) * h16
  · linear_combination (1) * h5 + (-1) * h6 + (-1) * h9 + (2) * h20
  · linear_combination (-1) * h3 + (-1) * h5 + (1) * h6 + (2) * h12
  · linear_combination (1) * h4 + (1) * h10 + (-1) * h17 + (-1) * h19
  · linear_combination (-1) * h4 + (-1) * h10 + (-1) * h17 + (-1) * h19
  · linear_combination (-1) * h1 + (1) * h7 + (-1) * h13 + (1) * h15
  · linear_combination (1) * h1 + (-1) * h7 + (-1) * h13 + (1) * h15
  · linear_combination (1) * h2 + (1) * h8 + (-1) * h14 + (-1) * h18
  · linear_combination (-1) * h2 + (-1) * h8 + (-1) * h14 + (-1) * h18
  · linear_combination (1) * h4 + (1) * h10 + (-1) * h17 + (-1) * h19
  · linear_combination (-1) * h4 + (-1) * h10 + (-1) * h17 + (-1) * h19
  · linear_combination (1) * h5 + (-1) * h6 + (-1) * h9 + (-2) * h20
  · linear_combination (-1) * h0 + (-1) * h5 + (1) * h9 + (2) * h16
  · linear_combination (-1) * h3 + (-1) * h5 + (1) * h6 + (2) * h12

/-- Every spatial proper orthogonal matrix is conjugation by a unit
quaternion. The extraction uses a positive diagonal of `rotationGram`. -/
public theorem so3_exists_unit_quaternion
    (R : Matrix (Fin 3) (Fin 3) ℝ) (ho : Rᵀ * R = 1) (hd : R.det = 1) :
    ∃ q : Fin 4 → ℝ, quatNormSq q = 1 ∧
      ∀ w, quatImagConj q w = R *ᵥ w := by
  have hex : ∃ k, 0 < rotationGram R k k := by
    by_contra hn
    push Not at hn
    have h0 := hn 0
    have h1 := hn 1
    have h2 := hn 2
    have h3 := hn 3
    norm_num [rotationGram] at h0 h1 h2 h3
    linarith
  obtain ⟨k, hk⟩ := hex
  let z := Real.sqrt (rotationGram R k k)
  have hz : 0 < z := Real.sqrt_pos.mpr hk
  have hzs : z ^ 2 = rotationGram R k k := Real.sq_sqrt hk.le
  let q : Fin 4 → ℝ := fun i => rotationGram R i k / (2 * z)
  have hprod (i j : Fin 4) : 4 * q i * q j = rotationGram R i j := by
    have hm := rotationGram_minor R ho hd i j k
    have hs : rotationGram R k j = rotationGram R j k :=
      congrArg (fun M => M j k) (rotationGram_symm R)
    rw [hs] at hm
    rw [← hzs] at hm
    dsimp [q]
    field_simp
    nlinarith only [hm]
  have h00 := hprod 0 0
  have h01 := hprod 0 1
  have h02 := hprod 0 2
  have h03 := hprod 0 3
  have h11 := hprod 1 1
  have h12 := hprod 1 2
  have h13 := hprod 1 3
  have h22 := hprod 2 2
  have h23 := hprod 2 3
  have h33 := hprod 3 3
  norm_num [rotationGram] at h00 h01 h02 h03 h11 h12 h13 h22 h23 h33
  refine ⟨q, ?_, ?_⟩
  · unfold quatNormSq
    nlinarith
  · intro w
    ext i
    fin_cases i <;>
      simp [quatImagConj, AxisOvaloid.quatRight, AxisOvaloid.quatLeft, AxisOvaloid.quatConj, leftQuat, rightQuat,
        quaternionRi, quaternionRj, quaternionRk, Matrix.mulVec, dotProduct,
        Fin.sum_univ_four, Fin.sum_univ_three]
    · linear_combination (w 0 / 4) * (h00 + h11 - h22 - h33) +
        (w 1 / 2) * (h12 - h03) + (w 2 / 2) * (h13 + h02)
    · linear_combination (w 0 / 2) * (h12 + h03) +
        (w 1 / 4) * (h00 - h11 + h22 - h33) + (w 2 / 2) * (h23 - h01)
    · linear_combination (w 0 / 2) * (h13 - h02) +
        (w 1 / 2) * (h23 + h01) + (w 2 / 4) * (h00 - h11 - h22 + h33)

/-- Orthogonal columns, including zero columns, have an indexed orthonormal
completion with nonnegative scalar coefficients. -/
private theorem orthogonal_columns_completion
    (c : Fin 3 → EuclideanSpace ℝ (Fin 3))
    (hc : Pairwise fun i j => inner ℝ (c i) (c j) = 0) :
    ∃ b : OrthonormalBasis (Fin 3) ℝ (EuclideanSpace ℝ (Fin 3)),
      ∀ i, c i = ‖c i‖ • b i := by
  let v := fun i => ‖c i‖⁻¹ • c i
  let S : Set (Fin 3) := {i | c i ≠ 0}
  have hv : Orthonormal ℝ (S.domRestrict v) := by
    constructor
    · intro i
      have hn : ‖c i.val‖ ≠ 0 := norm_ne_zero_iff.mpr i.property
      simp [Set.domRestrict, v, norm_smul, hn]
    · intro i j hij
      have he : i.val ≠ j.val := fun he => hij (Subtype.ext he)
      simp [Set.domRestrict, v, inner_smul_left, inner_smul_right, hc he]
  obtain ⟨b, hb⟩ := hv.exists_orthonormalBasis_extension_of_card_eq (by simp)
  refine ⟨b, fun i => ?_⟩
  by_cases hi : c i = 0
  · simp [hi]
  · rw [hb i hi]
    dsimp [v]
    rw [smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr hi), one_smul]

/-- Ordinary real SVD, retaining an indexed completion at zero columns. -/
private theorem mat3_exists_orthogonal_svd (M : Matrix (Fin 3) (Fin 3) ℝ) :
    ∃ U V : Matrix (Fin 3) (Fin 3) ℝ, ∃ s : Fin 3 → ℝ,
      Uᵀ * U = 1 ∧ Vᵀ * V = 1 ∧ Uᵀ * M * V = Matrix.diagonal s := by
  have hH : (Mᵀ * M).IsHermitian := by
    rw [Matrix.IsHermitian, Matrix.conjTranspose_eq_transpose_of_trivial,
      Matrix.transpose_mul, Matrix.transpose_transpose]
  let b := hH.eigenvectorBasis
  let V : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun i j => (b j).ofLp i
  have hb (i j : Fin 3) : (b i).ofLp ⬝ᵥ (b j).ofLp = if i = j then 1 else 0 := by
    simpa [EuclideanSpace.inner_eq_star_dotProduct, dotProduct_comm] using
      orthonormal_iff_ite.mp b.orthonormal i j
  have hV : Vᵀ * V = 1 := by
    ext i j
    simpa [V, Matrix.mul_apply, Matrix.transpose_apply, Matrix.one_apply, dotProduct] using hb i j
  let c : Fin 3 → EuclideanSpace ℝ (Fin 3) :=
    fun j => WithLp.toLp 2 (M *ᵥ (b j).ofLp)
  have hc : Pairwise fun i j => inner ℝ (c i) (c j) = 0 := by
    intro i j hij
    simp only [EuclideanSpace.inner_eq_star_dotProduct, c,
      star_trivial]
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, Matrix.mulVec_mulVec,
      hH.mulVec_eigenvectorBasis j, smul_dotProduct, hb]
    simp [hij.symm]
  obtain ⟨u, hu⟩ := orthogonal_columns_completion c hc
  let U : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun i j => (u j).ofLp i
  have hU : Uᵀ * U = 1 := by
    ext i j
    simpa [U, Matrix.mul_apply, dotProduct, Matrix.one_apply,
      EuclideanSpace.inner_eq_star_dotProduct, mul_comm] using
        orthonormal_iff_ite.mp u.orthonormal i j
  refine ⟨U, V, fun i => ‖c i‖, hU, hV, ?_⟩
  ext i j
  have he : M *ᵥ (b j).ofLp = ‖c j‖ • (u j).ofLp :=
    congrArg WithLp.ofLp (hu j)
  have hh : (Uᵀ * M * V) i j = (u i).ofLp ⬝ᵥ (M *ᵥ (b j).ofLp) := by
    simp only [U, V, Matrix.mul_apply, Matrix.transpose_apply, Matrix.mulVec,
      dotProduct, Matrix.of_apply, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => by ring
  rw [hh, he, dotProduct_smul]
  have hd := orthonormal_iff_ite.mp u.orthonormal i j
  simp only [EuclideanSpace.inner_eq_star_dotProduct, star_trivial] at hd
  rw [dotProduct_comm, hd, Matrix.diagonal_apply]
  split_ifs with hij
  · subst j
    simp
  · simp

/-- Correct the orientation of an orthogonal matrix by a diagonal reflection. -/
private theorem mat3_orientation_correction
    (Q : Matrix (Fin 3) (Fin 3) ℝ) (hQ : Qᵀ * Q = 1) :
    ∃ a : Fin 3 → ℝ,
      (Matrix.diagonal a)ᵀ * Matrix.diagonal a = 1 ∧
      (Q * Matrix.diagonal a).det = 1 := by
  have hsq : Q.det ^ 2 = 1 := by
    have h := congrArg Matrix.det hQ
    simpa [Matrix.det_mul, Matrix.det_transpose, sq] using h
  refine ⟨![Q.det, 1, 1], ?_, ?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [Matrix.mul_apply, Fin.sum_univ_three, ← sq, hsq]
  · simpa [Matrix.det_mul, Matrix.det_diagonal, Fin.prod_univ_three, ← sq] using hsq

/-- Signed singular-value decomposition with both changes of basis in `SO(3)`.
The diagonal entries may be negative, so no determinant obstruction remains. -/
public theorem mat3_exists_so3_signed_svd (M : Matrix (Fin 3) (Fin 3) ℝ) :
    ∃ U V : Matrix (Fin 3) (Fin 3) ℝ,
      Uᵀ * U = 1 ∧ U.det = 1 ∧ Vᵀ * V = 1 ∧ V.det = 1 ∧
      ∃ s : Fin 3 → ℝ, Uᵀ * M * V = Matrix.diagonal s := by
  obtain ⟨U, V, s, hU, hV, he⟩ := mat3_exists_orthogonal_svd M
  obtain ⟨a, ha, hda⟩ := mat3_orientation_correction U hU
  obtain ⟨b, hb, hdb⟩ := mat3_orientation_correction V hV
  refine ⟨U * Matrix.diagonal a, V * Matrix.diagonal b, ?_, hda, ?_, hdb,
    fun i => a i * s i * b i, ?_⟩
  · rw [Matrix.transpose_mul]
    calc
      (Matrix.diagonal a)ᵀ * Uᵀ * (U * Matrix.diagonal a) =
          (Matrix.diagonal a)ᵀ * (Uᵀ * U) * Matrix.diagonal a := by
            simp only [Matrix.mul_assoc]
      _ = 1 := by rw [hU, Matrix.mul_one, ha]
  · rw [Matrix.transpose_mul]
    calc
      (Matrix.diagonal b)ᵀ * Vᵀ * (V * Matrix.diagonal b) =
          (Matrix.diagonal b)ᵀ * (Vᵀ * V) * Matrix.diagonal b := by
            simp only [Matrix.mul_assoc]
      _ = 1 := by rw [hV, Matrix.mul_one, hb]
  · calc
      (U * Matrix.diagonal a)ᵀ * M * (V * Matrix.diagonal b) =
          (Matrix.diagonal a)ᵀ * (Uᵀ * M * V) * Matrix.diagonal b := by
            rw [Matrix.transpose_mul]
            simp only [Matrix.mul_assoc]
      _ = Matrix.diagonal (fun i => a i * s i * b i) := by
        rw [he, Matrix.diagonal_transpose, Matrix.diagonal_mul_diagonal,
          Matrix.diagonal_mul_diagonal]

private theorem skewNorm_orthogonal
    (Q : Matrix (Fin 3) (Fin 3) ℝ) (hQ : Qᵀ * Q = 1) (v : Fin 3 → ℝ) :
    generalSkewNorm (Q *ᵥ v) = generalSkewNorm v := by
  have hn (x : Fin 3 → ℝ) : generalSkewNorm x = x ⬝ᵥ x := by
    simp [generalSkewNorm, dotProduct, Fin.sum_univ_three, sq]
  rw [hn, hn, Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose,
    Matrix.mulVec_mulVec, hQ, Matrix.one_mulVec]

/-- A strict graph contraction has signed singular values in `(-1,1)`. -/
private theorem signed_svd_contraction
    (M : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ))
    (hc : ∀ v, v ≠ 0 → generalSkewNorm (M v) < generalSkewNorm v)
    (U V : Matrix (Fin 3) (Fin 3) ℝ) (hU : Uᵀ * U = 1) (hV : Vᵀ * V = 1)
    (s : Fin 3 → ℝ) (hs : Uᵀ * M.toMatrix' * V = Matrix.diagonal s) :
    ∀ i, -1 < s i ∧ s i < 1 := by
  have hUU : U * Uᵀ = 1 := mul_eq_one_comm.mp hU
  have hMV : M.toMatrix' * V = U * Matrix.diagonal s := by
    rw [← hs, ← Matrix.mul_assoc U, ← Matrix.mul_assoc U, hUU, Matrix.one_mul]
  intro i
  let e : Fin 3 → ℝ := Pi.single i 1
  have he : e ≠ 0 := by
    intro hz
    have := congrFun hz i
    simp [e] at this
  have hne : V *ᵥ e ≠ 0 := by
    intro hz
    apply he
    have hh := congrArg (fun v => Vᵀ *ᵥ v) hz
    simpa [Matrix.mulVec_mulVec, hV] using hh
  have hh := hc (V *ᵥ e) hne
  have hm : M (V *ᵥ e) = U *ᵥ (Matrix.diagonal s *ᵥ e) := by
    rw [← LinearMap.toMatrix'_mulVec, Matrix.mulVec_mulVec, hMV,
      ← Matrix.mulVec_mulVec]
  rw [hm, skewNorm_orthogonal U hU, skewNorm_orthogonal V hV] at hh
  have heval : generalSkewNorm e = 1 ∧
      generalSkewNorm (Matrix.diagonal s *ᵥ e) = s i ^ 2 := by
    fin_cases i <;> simp [e, generalSkewNorm, Matrix.mulVec, dotProduct,
      Pi.single_apply]
  rw [heval.1, heval.2] at hh
  constructor <;> nlinarith [sq_nonneg (s i + 1), sq_nonneg (s i - 1)]

/-- Every definite skew three-space is congruent to the right-quaternion
space, retaining a preimage for every right-quaternion direction. -/
public theorem definite_skew_threeSpace_congruent_quatR
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) (hK : ∀ i, (K i)ᵀ = -K i)
    (h : ∀ a, a ≠ 0 → pfaffian4 (skewNetCombination K a) ≠ 0) :
    ∃ P : Matrix (Fin 4) (Fin 4) ℝ, IsUnit P.det ∧
      ∀ w : Fin 3 → ℝ, ∃ α : Fin 3 → ℝ,
        Pᵀ * skewNetCombination K α * P = AxisOvaloid.quatR w := by
  obtain ⟨O, hO, hn⟩ := definite_skew_net_negative_orientation K hK h
  let K' := fun i => Oᵀ * K i * O
  have hK' : ∀ i, (K' i)ᵀ = -K' i := by
    intro i
    simp [K', Matrix.transpose_mul, hK, Matrix.mul_assoc]
  obtain ⟨M, W, hc, he, _⟩ := negative_skew_net_graph K' hK' hn
  obtain ⟨U, V, hU, hdU, hV, hdV, s, hs⟩ := mat3_exists_so3_signed_svd M.toMatrix'
  obtain ⟨q, hq, hqR⟩ := so3_exists_unit_quaternion Uᵀ
    (by simpa using mul_eq_one_comm.mp hU) (by simpa using hdU)
  obtain ⟨u, hu, huR⟩ := so3_exists_unit_quaternion Vᵀ
    (by simpa using mul_eq_one_comm.mp hV) (by simpa using hdV)
  let qb := AxisOvaloid.quatConj q
  have hqb : quatNormSq qb = 1 := by
    simpa [qb, AxisOvaloid.quatConj, quatNormSq] using hq
  have hbb : AxisOvaloid.quatConj qb = q := by
    ext i
    fin_cases i <;> simp [qb, AxisOvaloid.quatConj]
  let S := quatSO4 qb u
  have hS : S.det = 1 := (quatSO4_mem_SO4 qb u hqb hu).2.2
  apply skew_net_congruent_quatR_of_diagonal_graph K (O * S)
    (by rw [Matrix.det_mul, hS, mul_one]; exact hO) s
    (signed_svd_contraction M hc U V hU hV s hs)
  intro v
  refine ⟨W.symm (V *ᵥ v), ?_⟩
  have hb : Oᵀ * skewNetCombination K (W.symm (V *ᵥ v)) * O =
      quatL (M (V *ᵥ v)) + quatR (V *ᵥ v) := by
    rw [← skewNetCombination_congruence]
    simpa [K'] using he (W.symm (V *ᵥ v))
  have hsv : Uᵀ *ᵥ M (V *ᵥ v) = Matrix.diagonal s *ᵥ v := by
    rw [← LinearMap.toMatrix'_mulVec, Matrix.mulVec_mulVec,
      Matrix.mulVec_mulVec, hs]
  calc
    (O * S)ᵀ * skewNetCombination K (W.symm (V *ᵥ v)) * (O * S) =
        Sᵀ * (Oᵀ * skewNetCombination K (W.symm (V *ᵥ v)) * O) * S := by
          rw [Matrix.transpose_mul]
          simp only [Matrix.mul_assoc]
    _ = quatL (Uᵀ *ᵥ M (V *ᵥ v)) + quatR v := by
      rw [hb, Matrix.mul_add, Matrix.add_mul,
        quatSO4_conj_quatL_unit qb u _ hu,
        quatSO4_conj_quatR_unit qb u _ hqb, hbb, hqR, huR,
        Matrix.mulVec_mulVec, hV, Matrix.one_mulVec]
    _ = diagonalSkewGraph s v := by
      rw [hsv]
      exact congrArg (fun x => quatL x + quatR v)
        (funext (Matrix.mulVec_diagonal s v))

/-- Elimination at a nonzero lower-right skew pivot. -/
private theorem singular_skew_pivot
    (A : Matrix (Fin 4) (Fin 4) ℝ) (hA : Aᵀ = -A)
    (hp : pfaffian4 A = 0) (hf : A 2 3 ≠ 0) :
    ∃ P : Matrix (Fin 4) (Fin 4) ℝ, IsUnit P.det ∧ Pᵀ * A * P = skewA := by
  let f := A 2 3
  let P : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1, 0, 0, 0; 0, 1, 0, 0;
      -A 0 3 / f, -A 1 3 / f, 1, 0;
      A 0 2 / f, A 1 2 / f, 0, 1 / f]
  have hdiag (i : Fin 4) : A i i = 0 := by
    have hh := congrArg (fun M => M i i) hA
    simp only [Matrix.transpose_apply, Matrix.neg_apply] at hh
    linarith
  have hsk (i j : Fin 4) : A j i = -A i j := congrArg (fun M => M i j) hA
  refine ⟨P, ?_, ?_⟩
  · apply isUnit_iff_ne_zero.mpr
    simpa [P, f, Matrix.det_succ_row_zero,
      Fin.sum_univ_four, Fin.sum_univ_three, Fin.sum_univ_two,
      Matrix.submatrix, Fin.succAbove] using one_div_ne_zero hf
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [P, f, hf, Matrix.mul_apply, Fin.sum_univ_four, hdiag,
        hsk 0 1, hsk 0 2, hsk 0 3, hsk 1 2, hsk 1 3, hsk 2 3, skewA] <;>
      field_simp [hf] <;> unfold pfaffian4 at hp <;> nlinarith [hp]

/-- A nonzero singular skew form has a radical-plane chart. -/
private theorem singular_skew_chart
    (A : Matrix (Fin 4) (Fin 4) ℝ) (hA : Aᵀ = -A)
    (hp : pfaffian4 A = 0) (hne : A ≠ 0) :
    ∃ P : Matrix (Fin 4) (Fin 4) ℝ,
      IsUnit P.det ∧ 0 < P.det ∧ Pᵀ * A * P = skewA := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  obtain ⟨j, hij⟩ := Function.ne_iff.mp hi
  change A i j ≠ 0 at hij
  have hneij : i ≠ j := by
    rintro rfl
    have hh := congrArg (fun M => M i i) hA
    simp only [Matrix.transpose_apply, Matrix.neg_apply] at hh
    exact hij (by linarith)
  let e₁ : Equiv.Perm (Fin 4) := Equiv.swap 2 i
  have hj : e₁ j ≠ 2 := by
    intro hh
    apply hneij
    symm
    apply e₁.injective
    simpa [e₁] using hh
  let e : Equiv.Perm (Fin 4) := (Equiv.swap 3 (e₁ j)).trans e₁
  have he2 : e 2 = i := by
    simp [e, Equiv.swap_apply_of_ne_of_ne (by norm_num : (2 : Fin 4) ≠ 3) hj.symm, e₁]
  have he3 : e 3 = j := by simp [e, e₁]
  let Q := Equiv.Perm.permMatrix ℝ e.symm
  have hQ : IsUnit Q.det := by
    simp [Q, Matrix.det_permutation]
  have hform : Qᵀ * A * Q = A.submatrix e e := by
    simp [Q, Matrix.transpose_permMatrix, Equiv.Perm.inv_def,
      PEquiv.toMatrix_toPEquiv_mul, PEquiv.mul_toMatrix_toPEquiv, Matrix.submatrix_submatrix]
  have hsk : (Qᵀ * A * Q)ᵀ = -(Qᵀ * A * Q) := by
    simp [Matrix.transpose_mul, hA, Matrix.mul_assoc]
  obtain ⟨D, hD, he⟩ := singular_skew_pivot (Qᵀ * A * Q) hsk
    (by rw [pfaffian4_congruence Q A hA, hp, mul_zero])
    (by simpa [hform, he2, he3] using hij)
  let T := Q * D
  have hT : IsUnit T.det := by simpa [T, Matrix.det_mul] using hQ.mul hD
  have ht : Tᵀ * A * T = skewA := by
    simpa [T, Matrix.transpose_mul, Matrix.mul_assoc] using he
  let E : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![T.det, 1, 1, 1]
  have hE : E.det = T.det := by simp [E, Matrix.det_diagonal, Fin.prod_univ_four]
  refine ⟨T * E, ?_, ?_, ?_⟩
  · rw [Matrix.det_mul, hE]
    exact hT.mul hT
  · rw [Matrix.det_mul, hE]
    exact mul_self_pos.mpr (isUnit_iff_ne_zero.mp hT)
  · calc
      (T * E)ᵀ * A * (T * E) = Eᵀ * (Tᵀ * A * T) * E := by
        rw [Matrix.transpose_mul]
        simp only [Matrix.mul_assoc]
      _ = skewA := by
        rw [ht]
        ext i j
        fin_cases i <;> fin_cases j <;>
          simp [E, skewA, Matrix.mul_apply, Fin.sum_univ_four]

private def crossBlockChange (L R : Matrix (Fin 2) (Fin 2) ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  !![L 0 0, L 1 0, 0, 0; L 0 1, L 1 1, 0, 0;
    0, 0, R 0 0, R 0 1; 0, 0, R 1 0, R 1 1]

private theorem crossBlockChange_det (L R : Matrix (Fin 2) (Fin 2) ℝ) :
    (crossBlockChange L R).det = L.det * R.det := by
  simp [crossBlockChange, Matrix.det_succ_row_zero,
    Fin.sum_univ_four, Fin.sum_univ_three, Fin.sum_univ_two, Matrix.submatrix,
    Fin.succAbove]
  ring

private theorem crossBlockChange_congruence
    (L R C : Matrix (Fin 2) (Fin 2) ℝ) (d : ℝ) :
    (crossBlockChange L R)ᵀ * rankTwoCrossBlock C d * crossBlockChange L R =
      rankTwoCrossBlock (L * C * R) (R.det * d) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [crossBlockChange, rankTwoCrossBlock, Matrix.mul_apply,
      Fin.sum_univ_four, Fin.sum_univ_two, Matrix.det_fin_two] <;> ring

private theorem crossBlock_linear
    (C D : Matrix (Fin 2) (Fin 2) ℝ) (c d ν η : ℝ) :
    ν • rankTwoCrossBlock C c + η • rankTwoCrossBlock D d =
      rankTwoCrossBlock (ν • C + η • D) (ν * c + η * d) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [rankTwoCrossBlock] <;> ring

/-- A rank-two semidefinite skew three-space is congruent to the canonical
net. Here `a` witnesses its nonzero singular direction, and `b,c` witness
the definite transverse coefficient plane. No matrix congruence is assumed. -/
public theorem rankTwo_psd_skew_threeSpace_congruent_canonical
    (K : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ) (hK : ∀ i, (K i)ᵀ = -K i)
    (hn : ∀ x, pfaffian4 (skewNetCombination K x) ≤ 0)
    (a b c : Fin 3 → ℝ) (ha : skewNetCombination K a ≠ 0)
    (hpa : pfaffian4 (skewNetCombination K a) = 0)
    (hp : ∀ ν η : ℝ, (ν, η) ≠ (0, 0) →
      pfaffian4 (skewNetCombination K (ν • b + η • c)) < 0) :
    ∃ P : Matrix (Fin 4) (Fin 4) ℝ, IsUnit P.det ∧
      ∀ μ ν η : ℝ, ∃ α : Fin 3 → ℝ,
        Pᵀ * skewNetCombination K α * P = canonicalRankTwoSkew μ ν η := by
  obtain ⟨O, hO, hOp, hA⟩ := singular_skew_chart _
    (skewNetCombination_skew K hK a) hpa ha
  let K' := fun i => Oᵀ * K i * O
  let F := skewNetLinear K'
  have hK' : ∀ i, (K' i)ᵀ = -K' i := by
    intro i
    simp [K', Matrix.transpose_mul, hK, Matrix.mul_assoc]
  have hF (x) : F x = Oᵀ * skewNetCombination K x * O :=
    skewNetCombination_congruence K O x
  have hFa : F a = skewA := by rw [hF, hA]
  have hn' (x) : pfaffian4 (skewNetCombination K' x) ≤ 0 := by
    rw [skewNetCombination_congruence, pfaffian4_congruence _ _
      (skewNetCombination_skew K hK x)]
    exact mul_nonpos_of_nonneg_of_nonpos hOp.le (hn x)
  have hcross := semidefinite_skew_net_crossBlock_of_contains_skewA K' hK' hn' ⟨a, hFa⟩
  obtain ⟨C₁, d₁, hB⟩ := hcross b
  obtain ⟨C₂, d₂, hC⟩ := hcross c
  change F b = _ at hB
  change F c = _ at hC
  have hline (ν η : ℝ) : F (ν • b + η • c) =
      rankTwoCrossBlock (ν • C₁ + η • C₂) (ν * d₁ + η * d₂) := by
    rw [map_add, map_smul, map_smul, hB, hC, crossBlock_linear]
  have hpc (ν η : ℝ) (hne : (ν, η) ≠ (0, 0)) : 0 < (ν • C₁ + η • C₂).det := by
    have hh : pfaffian4 (F (ν • b + η • c)) < 0 := by
      rw [hF, pfaffian4_congruence _ _ (skewNetCombination_skew K hK _)]
      exact mul_neg_of_pos_of_neg hOp (hp ν η hne)
    rw [hline, rankTwoCrossBlock_pfaffian] at hh
    linarith
  obtain ⟨L, R, hL, hR, t, u, hu, hI, hJ⟩ := mat2_posDef_pencil_congruent_I_J C₁ C₂ hpc
  let S := crossBlockChange L R
  let G := skewNetLinear (fun i => Sᵀ * K' i * S)
  have hG (x) : G x = Sᵀ * F x * S := skewNetCombination_congruence K' S x
  let v₁ := b - d₁ • a
  let v₂ := c - d₂ • a
  have hv₁ : F v₁ = rankTwoCrossBlock C₁ 0 := by
    rw [map_sub, map_smul, hB, hFa]
    exact rankTwoCrossBlock_remove_skewA C₁ d₁
  have hv₂ : F v₂ = rankTwoCrossBlock C₂ 0 := by
    rw [map_sub, map_smul, hC, hFa]
    exact rankTwoCrossBlock_remove_skewA C₂ d₂
  have hv (ν η : ℝ) : G (ν • v₁ + η • v₂) =
      rankTwoCrossBlock (L * (ν • C₁ + η • C₂) * R) 0 := by
    rw [hG, map_add, map_smul, map_smul, hv₁, hv₂, crossBlock_linear]
    simp only [mul_zero, add_zero]
    simpa only [mul_zero] using crossBlockChange_congruence L R (ν • C₁ + η • C₂) 0
  have hGa : G a = R.det • skewA := by
    rw [hG, hFa]
    have hz : skewA = rankTwoCrossBlock 0 1 := by
      ext i j
      fin_cases i <;> fin_cases j <;> simp [skewA, rankTwoCrossBlock]
    rw [hz, crossBlockChange_congruence]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [rankTwoCrossBlock]
  have hGb : G v₁ = skewB := by
    have hh := hv 1 0
    simp only [one_smul, zero_smul, add_zero] at hh
    rw [hh, hI]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [rankTwoCrossBlock, skewB]
  have hGc : G (t • v₁ + u • v₂) = -skewD := by
    rw [hv, hJ]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [rankTwoCrossBlock, skewD]
  refine ⟨O * S, ?_, ?_⟩
  · rw [Matrix.det_mul, crossBlockChange_det]
    exact hO.mul (hL.mul hR)
  · intro μ ν η
    let α := (μ / R.det) • a + ν • v₁ + (-η) • (t • v₁ + u • v₂)
    refine ⟨α, ?_⟩
    have ht : G α = canonicalRankTwoSkew μ ν η := by
      dsimp [α]
      rw [map_add, map_add, map_smul, map_smul, map_smul, hGa, hGb, hGc,
        smul_smul, div_mul_cancel₀ μ (isUnit_iff_ne_zero.mp hR)]
      simp [canonicalRankTwoSkew]
    calc
      (O * S)ᵀ * skewNetCombination K α * (O * S) = Sᵀ * F α * S := by
        rw [hF, Matrix.transpose_mul]
        simp only [Matrix.mul_assoc]
      _ = canonicalRankTwoSkew μ ν η := by rw [← hG]; exact ht

end Maxrank444.Real
