module

public import RealComon444.Defs

/-!
# Explicit real cube decompositions

All identities are tensor identities, with entries normalized so that summing
against three coordinate vectors gives the stated homogeneous cubic.
-/

@[expose] public section

noncomputable section

namespace RealComon444

open TensorRankCore

/-- The symmetric tensor of the polynomial `u²v`. -/
def sqMul {n : ℕ} (u v : Fin n → ℝ) : Tensor3 ℝ n n n :=
  (1 / 6 : ℝ) • symProd3 u u v

theorem isSymmetric_sqMul {n : ℕ} (u v : Fin n → ℝ) : IsSymmetric (sqMul u v) :=
  isSymmetric_smul _ (isSymmetric_symProd3 u u v)

theorem sqMul_apply {n : ℕ} (u v : Fin n → ℝ) (k i j : Fin n) :
    sqMul u v k i j =
      (u i * u j * v k + u i * v j * u k + v i * u j * u k) / 3 := by
  simp [sqMul, symProd3, smul_eq_mul]
  ring

/-- Polarization with four real cubes; the tensor `symProd3` represents `6uvw`. -/
theorem hasSymRankLe_symProd3 {n : ℕ} (u v w : Fin n → ℝ) :
    HasSymRankLe (symProd3 u v w) 4 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![1/4, 1/4, 1/4, 1/4], ![u+v+w, u-v-w, -u+v-w, -u-v+w], ?_⟩
  intro k i j
  simp [Fin.sum_univ_succ, symProd3]
  ring

/-- The three-cube identity for a repeated factor. -/
theorem hasSymRankLe_sqMul {n : ℕ} (u v : Fin n → ℝ) :
    HasSymRankLe (sqMul u v) 3 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![1/6, -1/6, -1/3], ![u+v, u-v, v], ?_⟩
  intro k i j
  simp [Fin.sum_univ_succ, sqMul_apply]
  ring

/-- A binary cubic with one real projective root is a sum of two real cubes. -/
theorem hasSymRankLe_binary_oneRoot {n : ℕ} (u v : Fin n → ℝ) :
    HasSymRankLe (symCube u + (3 : ℝ) • sqMul v u) 2 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![1/2, 1/2], ![u+v, u-v], ?_⟩
  intro k i j
  simp [Fin.sum_univ_succ, sqMul_apply, symCube, rankOne, smul_eq_mul]
  ring

/-- Positive binary forms are sums of two real cubes, with a nonzero square-root denominator. -/
theorem hasSymRankLe_binary_positive {n : ℕ} (t x : Fin n → ℝ)
    {a : ℝ} (ha : 0 < a) : HasSymRankLe (sqMul t x + a • symCube x) 2 := by
  let b := Real.sqrt (3 * a)
  have hb : 0 < b := Real.sqrt_pos.mpr (by positivity)
  have hb2 : b ^ 2 = 3 * a := Real.sq_sqrt (by positivity)
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![1 / (6*b), 1 / (6*b)], ![b • x+t, b • x-t], ?_⟩
  intro k i j
  simp [Fin.sum_univ_succ, sqMul_apply, symCube, rankOne, smul_eq_mul]
  field_simp
  ring_nf
  simp only [show b ^ 3 = b * (3*a) by rw [pow_succ, hb2]; ring]
  ring

/-- Coordinate forms, in the order `x,y,z,t`. -/
def coord {n : ℕ} (i : Fin n) : Fin n → ℝ := Pi.single i 1

/-- `x(y²+z²)`. -/
def tensorTa : Tensor3 ℝ 3 3 3 := sqMul (coord 1) (coord 0) + sqMul (coord 2) (coord 0)

/-- `x(y²+z²-x²)`. -/
def tensorTb : Tensor3 ℝ 3 3 3 := tensorTa - symCube (coord 0)

/-- `y(x²+yz)`. -/
def tensorTc : Tensor3 ℝ 3 3 3 := sqMul (coord 0) (coord 1) + sqMul (coord 1) (coord 2)

/-- `x(xz+y²+t²)`. -/
def tensorR1 : Tensor3 ℝ 4 4 4 :=
  sqMul (coord 0) (coord 2) + sqMul (coord 1) (coord 0) + sqMul (coord 3) (coord 0)

/-- `x(xz+y²-t²)`. -/
def tensorR2 : Tensor3 ℝ 4 4 4 :=
  sqMul (coord 0) (coord 2) + sqMul (coord 1) (coord 0) - sqMul (coord 3) (coord 0)

/-- `x(y²+z²+t²)`. -/
def tensorR3 : Tensor3 ℝ 4 4 4 :=
  sqMul (coord 1) (coord 0) + sqMul (coord 2) (coord 0) + sqMul (coord 3) (coord 0)

/-- `x(y²+z²+t²-x²)`. -/
def tensorR4 : Tensor3 ℝ 4 4 4 := tensorR3 - symCube (coord 0)

/-- `x²t+xyz+y³`. -/
def tensorK : Tensor3 ℝ 4 4 4 :=
  sqMul (coord 0) (coord 3) + (1/6 : ℝ) • symProd3 (coord 0) (coord 1) (coord 2) +
    symCube (coord 1)

/-- `t(x²-y²)+2zxy`. -/
def tensorN : Tensor3 ℝ 4 4 4 :=
  sqMul (coord 0) (coord 3) - sqMul (coord 1) (coord 3) +
    (1/3 : ℝ) • symProd3 (coord 2) (coord 0) (coord 1)

theorem hasSymRankLe_tensorTa : HasSymRankLe tensorTa 5 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![1/6, 1/6, 1/6, 1/6, -2/3], ![coord 0+coord 1, coord 0-coord 1, coord 0+coord 2, coord 0-coord 2, coord 0], ?_⟩
  intro k i j
  simp [Fin.sum_univ_succ, tensorTa, sqMul_apply]
  ring

theorem hasSymRankLe_tensorTb : HasSymRankLe tensorTb 5 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![1/6, 1/6, 1/6, 1/6, -5/3], ![coord 0+coord 1, coord 0-coord 1, coord 0+coord 2, coord 0-coord 2, coord 0], ?_⟩
  intro k i j
  simp [Fin.sum_univ_succ, tensorTb, tensorTa, sqMul_apply, symCube, rankOne]
  ring

theorem hasSymRankLe_tensorTc : HasSymRankLe tensorTc 5 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![1/6, -1/6, -1/3, 1/3, -1/3], ![coord 1+(coord 2-coord 0-(1/3 : ℝ) • coord 1), coord 1-(coord 2-coord 0-(1/3 : ℝ) • coord 1), (coord 2-coord 0-(1/3 : ℝ) • coord 1), coord 0+coord 1, coord 0], ?_⟩
  intro k i j
  simp [Fin.sum_univ_succ, tensorTc, sqMul_apply, smul_eq_mul]
  ring

theorem hasSymRankLe_tensorR1 : HasSymRankLe tensorR1 7 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![1/6, -1/6, -1/3, 1/3, -1/3, 1/3, -1/3], ![coord 0+(coord 2-(2/3 : ℝ) • coord 0-coord 1-coord 3), coord 0-(coord 2-(2/3 : ℝ) • coord 0-coord 1-coord 3), (coord 2-(2/3 : ℝ) • coord 0-coord 1-coord 3), coord 0+coord 1, coord 1, coord 0+coord 3, coord 3], ?_⟩
  intro k i j
  simp [Fin.sum_univ_succ, tensorR1, sqMul_apply, smul_eq_mul]
  ring

theorem hasSymRankLe_tensorR2 : HasSymRankLe tensorR2 7 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![1/6, -1/6, -1/3, 1/3, -1/3, -1/3, 1/3], ![coord 0+(coord 2-coord 1+coord 3), coord 0-(coord 2-coord 1+coord 3), (coord 2-coord 1+coord 3), coord 0+coord 1, coord 1, coord 0+coord 3, coord 3], ?_⟩
  intro k i j
  simp [Fin.sum_univ_succ, tensorR2, sqMul_apply]
  ring

theorem hasSymRankLe_tensorR3 : HasSymRankLe tensorR3 7 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![1/6, 1/6, 1/6, 1/6, 1/6, 1/6, -1], ![coord 0+coord 1, coord 0-coord 1, coord 0+coord 2, coord 0-coord 2, coord 0+coord 3, coord 0-coord 3, coord 0], ?_⟩
  intro k i j
  simp [Fin.sum_univ_succ, tensorR3, sqMul_apply]
  ring

theorem hasSymRankLe_tensorR4 : HasSymRankLe tensorR4 7 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![1/6, 1/6, 1/6, 1/6, 1/6, 1/6, -2], ![coord 0+coord 1, coord 0-coord 1, coord 0+coord 2, coord 0-coord 2, coord 0+coord 3, coord 0-coord 3, coord 0], ?_⟩
  intro k i j
  simp [Fin.sum_univ_succ, tensorR4, tensorR3, sqMul_apply, symCube, rankOne]
  ring

theorem hasSymRankLe_tensorK : HasSymRankLe tensorK 7 := by
  apply hasSymRankLe_iff_weighted_real.mpr
  refine ⟨![1/6, -1/6, -1/3, 2/3, 2/3, -1/6, -1/6], ![coord 0+(coord 3-(1/16 : ℝ) • coord 1), coord 0-(coord 3-(1/16 : ℝ) • coord 1), (coord 3-(1/16 : ℝ) • coord 1), coord 1+coord 2+(1/8 : ℝ) • coord 0, coord 1-coord 2-(1/8 : ℝ) • coord 0, coord 1+(2 : ℝ) • coord 2, coord 1-(2 : ℝ) • coord 2], ?_⟩
  intro k i j
  simp [Fin.sum_univ_succ, tensorK, sqMul_apply, symCube, rankOne, smul_eq_mul,
    symProd3]
  ring

theorem isSymmetric_tensorTa : IsSymmetric tensorTa :=
  hasSymRankLe_imp_isSymmetric hasSymRankLe_tensorTa

theorem isSymmetric_tensorTb : IsSymmetric tensorTb :=
  hasSymRankLe_imp_isSymmetric hasSymRankLe_tensorTb

theorem isSymmetric_tensorTc : IsSymmetric tensorTc :=
  hasSymRankLe_imp_isSymmetric hasSymRankLe_tensorTc

theorem isSymmetric_tensorR1 : IsSymmetric tensorR1 :=
  hasSymRankLe_imp_isSymmetric hasSymRankLe_tensorR1

theorem isSymmetric_tensorR2 : IsSymmetric tensorR2 :=
  hasSymRankLe_imp_isSymmetric hasSymRankLe_tensorR2

theorem isSymmetric_tensorR3 : IsSymmetric tensorR3 :=
  hasSymRankLe_imp_isSymmetric hasSymRankLe_tensorR3

theorem isSymmetric_tensorR4 : IsSymmetric tensorR4 :=
  hasSymRankLe_imp_isSymmetric hasSymRankLe_tensorR4

theorem isSymmetric_tensorK : IsSymmetric tensorK :=
  hasSymRankLe_imp_isSymmetric hasSymRankLe_tensorK

theorem isSymmetric_tensorN : IsSymmetric tensorN :=
  isSymmetric_add (isSymmetric_sub (isSymmetric_sqMul _ _) (isSymmetric_sqMul _ _))
    (isSymmetric_smul _ (isSymmetric_symProd3 _ _ _))

/-- The repeated-factor normalization agrees with a pure cube. -/
theorem sqMul_self {n : ℕ} (u : Fin n → ℝ) : sqMul u u = symCube u := by
  ext k i j
  simp [sqMul_apply, symCube, rankOne]
  ring

end RealComon444
