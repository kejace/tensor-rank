module

public import RealComon444.Defs
public import RealComon444.RealQuadratics

/-!
# Small dimensional real cubic decompositions

The binary construction uses a shear to make both mixed coefficients nonzero.
It then removes those coefficients with one weighted cube. The remaining two
pure cubes complete the decomposition. All identities concern tensor entries.
-/

@[expose] public section

namespace RealComon444

open TensorRankCore

/-- One real variable needs at most one real cube. -/
theorem maxSymRankLe_real_one_one : MaxSymRankLe ℝ 1 1 := by
  intro T _
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨fun _ => T 0 0 0, fun _ _ => 1, ?_⟩
  intro k i j
  have hk : k = 0 := Subsingleton.elim _ _
  have hi : i = 0 := Subsingleton.elim _ _
  have hj : j = 0 := Subsingleton.elim _ _
  simp [hk, hi, hj]

/-- Three test shears suffice to avoid both forbidden mixed coefficients. -/
theorem exists_binary_shear (b c d : ℝ) (hc : c ≠ 0) :
    ∃ t : ℝ, b + 2 * c * t + d * t ^ 2 ≠ 0 ∧ c + d * t ≠ 0 := by
  by_cases h₁ : b + 2 * c + d ≠ 0 ∧ c + d ≠ 0
  · exact ⟨1, by simpa using h₁⟩
  by_cases hb : b ≠ 0
  · exact ⟨0, by simpa using And.intro hb hc⟩
  have hb₀ : b = 0 := not_ne_iff.mp hb
  push Not at h₁
  have hd : d = -2 * c ∨ d = -c := by
    by_cases h : b + 2 * c + d = 0
    · exact Or.inl (by linarith)
    · exact Or.inr (by have := h₁ h; linarith)
  refine ⟨3, ?_, ?_⟩ <;>
    rcases hd with hd | hd <;>
    intro h <;> apply hc <;> nlinarith

/-- A symmetric binary tensor is determined by four entries. -/
theorem binary_entries {T : Tensor3 ℝ 2 2 2} (hT : IsSymmetric T) :
    T 1 0 0 = T 0 0 1 ∧ T 0 1 0 = T 0 0 1 ∧
      T 1 1 0 = T 0 1 1 ∧ T 1 0 1 = T 0 1 1 := by
  exact ⟨hT.swap02 1 0 0, hT.swap12 0 1 0,
    hT.swap02 1 1 0, hT.swap01 1 0 1⟩

/-- Three cubes when a shear has made both mixed coefficients nonzero. -/
theorem binary_rank_of_shear {T : Tensor3 ℝ 2 2 2} (hT : IsSymmetric T)
    (t : ℝ)
    (hB : T 0 0 1 + 2 * T 0 1 1 * t + T 1 1 1 * t ^ 2 ≠ 0)
    (hC : T 0 1 1 + T 1 1 1 * t ≠ 0) : HasSymRankLe T 3 := by
  let a := T 0 0 0
  let b := T 0 0 1
  let c := T 0 1 1
  let d := T 1 1 1
  let B := b + 2 * c * t + d * t ^ 2
  let C := c + d * t
  let A := a + 3 * b * t + 3 * c * t ^ 2 + d * t ^ 3
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![A - B ^ 2 / C, d - C ^ 2 / B, 1 / (B * C)],
    ![![1, 0], ![-t, 1], ![B - t * C, C]], ?_⟩
  obtain ⟨h₁, h₂, h₃, h₄⟩ := binary_entries hT
  intro k i j
  fin_cases k <;> fin_cases i <;> fin_cases j
  all_goals
    simp [Fin.sum_univ_succ, h₁, h₂, h₃, h₄]
    dsimp [A, B, C, a, b, c, d]
    field_simp (disch := solve
      | (convert hB using 1; all_goals ring1)
      | (convert hC using 1; all_goals ring1)
      | (convert mul_ne_zero hB hC using 1; all_goals ring1))
    ring

/-- Every real binary cubic is a sum of at most three real cubes. -/
theorem maxSymRankLe_real_two_three : MaxSymRankLe ℝ 2 3 := by
  intro T hT
  by_cases hc : T 0 1 1 ≠ 0
  · obtain ⟨t, hB, hC⟩ := exists_binary_shear (T 0 0 1) (T 0 1 1) (T 1 1 1) hc
    exact binary_rank_of_shear hT t hB hC
  by_cases hb : T 0 0 1 ≠ 0
  · let U : Tensor3 ℝ 2 2 2 := fun k i j => T (1 - k) (1 - i) (1 - j)
    have hU : IsSymmetric U :=
      ⟨fun _ _ _ => hT.swap12 _ _ _, fun _ _ _ => hT.swap01 _ _ _⟩
    have hUc : U 0 1 1 ≠ 0 := by
      simpa [U, hT.swap02 1 0 0] using hb
    obtain ⟨t, hB, hC⟩ := exists_binary_shear (U 0 0 1) (U 0 1 1) (U 1 1 1) hUc
    obtain ⟨L, hL⟩ := binary_rank_of_shear hU t hB hC
    refine ⟨fun l i => L l (1 - i), ?_⟩
    intro k i j
    have h := hL (1 - k) (1 - i) (1 - j)
    fin_cases k <;> fin_cases i <;> fin_cases j <;> simpa [U] using h
  · have hc₀ : T 0 1 1 = 0 := not_ne_iff.mp hc
    have hb₀ : T 0 0 1 = 0 := not_ne_iff.mp hb
    apply hasSymRankLe_iff_weighted_real.mpr
    refine ⟨![T 0 0 0, T 1 1 1, 0], ![![1, 0], ![0, 1], ![0, 0]], ?_⟩
    obtain ⟨h₁, h₂, h₃, h₄⟩ := binary_entries hT
    intro k i j
    fin_cases k <;> fin_cases i <;> fin_cases j <;>
      simp [Fin.sum_univ_succ, h₁, h₂, h₃, h₄, hb₀, hc₀]

/-- Polarization expresses a product of three linear forms using four cubes. -/
theorem symProd3_four_cubes {n : ℕ} (u v w : Fin n → ℝ) :
    symProd3 u v w = (1 / 4 : ℝ) •
      (symCube (u + v + w) + symCube (u - v - w) +
        symCube (-u + v - w) + symCube (-u - v + w)) := by
  funext k i j
  simp only [symProd3, symCube, rankOne, Matrix.of_apply, Pi.add_apply,
    Pi.sub_apply, Pi.neg_apply, Pi.smul_apply, Matrix.smul_apply,
    smul_eq_mul, Matrix.add_apply]
  ring

/-- A repeated factor improves the polarization count to three cubes. -/
theorem symProd3_repeated_three_cubes {n : ℕ} (u v : Fin n → ℝ) :
    symProd3 u u v = symCube (u + v) - symCube (u - v) - (2 : ℝ) • symCube v := by
  funext k i j
  simp only [symProd3, symCube, rankOne, Matrix.of_apply, Pi.add_apply,
    Pi.sub_apply, Pi.smul_apply, Matrix.smul_apply, smul_eq_mul,
    Matrix.sub_apply]
  ring

/-- A product of three real linear forms has symmetric rank at most four. -/
theorem hasSymRankLe_symProd3 {n : ℕ} (u v w : Fin n → ℝ) :
    HasSymRankLe (symProd3 u v w) 4 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨fun _ => 1 / 4,
    ![u + v + w, u - v - w, -u + v - w, -u - v + w], ?_⟩
  intro k i j
  simp only [Fin.sum_univ_four, Matrix.cons_val]
  simp only [symProd3, Matrix.of_apply, Pi.add_apply, Pi.sub_apply, Pi.neg_apply]
  ring

/-- Cubics with a repeated real linear factor need at most three cubes. -/
theorem hasSymRankLe_symProd3_repeated {n : ℕ} (u v : Fin n → ℝ) :
    HasSymRankLe (symProd3 u u v) 3 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![1, -1, -2], ![u + v, u - v, v], ?_⟩
  intro k i j
  simp only [Fin.sum_univ_three, Matrix.cons_val]
  simp only [symProd3, Matrix.of_apply, Pi.add_apply, Pi.sub_apply]
  ring

/-- The ternary five-cube bound whenever a transverse low-rank polar is supplied. -/
theorem hasSymRankLe_real_three_five_of_transverse
    (T : Tensor3 ℝ 3 3 3) (hT : IsSymmetric T) (p : Fin 3 → ℝ)
    (hp : p ≠ 0) (hr : (contractionMat T p).rank ≤ 2)
    (ht : (contractionMat T p).mulVec p ≠ 0) : HasSymRankLe T 5 :=
  hasSymRankLe_of_transverse_polar maxSymRankLe_real_two_three T hT p hp hr ht

/-- A ternary tensor with a zero contraction in a nonzero direction is binary. -/
theorem hasSymRankLe_real_three_three_of_zero_contraction
    (T : Tensor3 ℝ 3 3 3) (hT : IsSymmetric T) (p : Fin 3 → ℝ)
    (hp : p ≠ 0) (hz : contractionMat T p = 0) : HasSymRankLe T 3 :=
  hasSymRankLe_of_zero_contraction maxSymRankLe_real_two_three T hT p hp hz

/-- One cube and a product of three linear forms need at most five cubes. -/
theorem hasSymRankLe_cube_add_symProd3 {n : ℕ} (a u v w : Fin n → ℝ) :
    HasSymRankLe (symCube a + symProd3 u v w) 5 :=
  hasSymRankLe_add (hasSymRankLe_symCube a) (hasSymRankLe_symProd3 u v w)

/-- Two repeated-factor cubic terms need at most six cubes. -/
theorem hasSymRankLe_two_repeated_products {n : ℕ} (u v w z : Fin n → ℝ) :
    HasSymRankLe (symProd3 u u v + symProd3 w w z) 6 :=
  hasSymRankLe_add (hasSymRankLe_symProd3_repeated u v)
    (hasSymRankLe_symProd3_repeated w z)

/-- Real scalar multiplication does not increase the number of cubes. -/
theorem hasSymRankLe_smul_real {n r : ℕ} {T : Tensor3 ℝ n n n}
    (c : ℝ) (h : HasSymRankLe T r) : HasSymRankLe (c • T) r := by
  obtain ⟨a, L, hL⟩ := hasSymRankLe_iff_weighted_real.mp h
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨fun l => c * a l, L, ?_⟩
  intro k i j
  change c * T k i j = _
  rw [hL, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro l _
  ring

/-- The four-cube product bound includes every real weight. -/
theorem hasSymRankLe_smul_symProd3 {n : ℕ} (c : ℝ) (u v w : Fin n → ℝ) :
    HasSymRankLe (c • symProd3 u v w) 4 :=
  hasSymRankLe_smul_real c (hasSymRankLe_symProd3 u v w)

/-- The three-cube repeated-factor bound includes every real weight. -/
theorem hasSymRankLe_smul_symProd3_repeated {n : ℕ} (c : ℝ) (u v : Fin n → ℝ) :
    HasSymRankLe (c • symProd3 u u v) 3 :=
  hasSymRankLe_smul_real c (hasSymRankLe_symProd3_repeated u v)

/-- Any real weighted cube plus a weighted triple product needs at most five cubes. -/
theorem hasSymRankLe_weighted_cube_add_product {n : ℕ} (a b : ℝ)
    (x u v w : Fin n → ℝ) :
    HasSymRankLe (a • symCube x + b • symProd3 u v w) 5 :=
  hasSymRankLe_add (hasSymRankLe_smul_real a (hasSymRankLe_symCube x))
    (hasSymRankLe_smul_symProd3 b u v w)

end RealComon444
