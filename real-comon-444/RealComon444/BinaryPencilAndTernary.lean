module

public import RealComon444.BinaryTernary

/-!
# Elementary binary pencils and ternary cubic reductions

The determinant calculation uses matrix entries, so the mixed coefficient is
twice the off-diagonal entry. Cubic identities use tensor evaluation and therefore
include the factors three and six from symmetric tensor evaluation.
-/

@[expose] public section

namespace RealComon444

open TensorRankCore Matrix

/-- The mixed coefficient of the determinant of a symmetric binary pencil. -/
def binaryPencilMixed (Q R : Matrix (Fin 2) (Fin 2) ℝ) : ℝ :=
  Q 0 0 * R 1 1 + Q 1 1 * R 0 0 - 2 * Q 0 1 * R 0 1

/-- The pencil determinant is a homogeneous binary quadratic. -/
theorem binary_pencil_det (Q R : Matrix (Fin 2) (Fin 2) ℝ)
    (hQ : Q.IsSymm) (hR : R.IsSymm) (s t : ℝ) :
    (s • Q + t • R).det =
      Q.det * s ^ 2 + binaryPencilMixed Q R * s * t + R.det * t ^ 2 := by
  have hq : Q 1 0 = Q 0 1 := congrFun (congrFun hQ 0) 1
  have hr : R 1 0 = R 0 1 := congrFun (congrFun hR 0) 1
  simp only [Matrix.det_fin_two, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
    binaryPencilMixed, hq, hr]
  ring

/-- Orthogonal null vectors for the determinant form are proportional. -/
theorem binary_null_orthogonal_proportional (a b c d e f : ℝ)
    (ha : a ≠ 0) (hq : a * c - b ^ 2 = 0) (hr : d * f - e ^ 2 = 0)
    (hcross : a * f + c * d - 2 * b * e = 0) :
    e = d / a * b ∧ f = d / a * c := by
  have hs : (a * e - b * d) ^ 2 = 0 := by
    linear_combination a * d * hcross - a ^ 2 * hr - d ^ 2 * hq
  have he : a * e - b * d = 0 := (sq_eq_zero_iff).mp hs
  constructor
  · field_simp
    nlinarith only [he]
  · have hf : a * (a * f - c * d) = 0 := by
      linear_combination a * hcross + 2 * b * he - 2 * d * hq
    have hf' := (mul_eq_zero.mp hf).resolve_left ha
    field_simp
    nlinarith only [hf']

/-- Two symmetric singular binary matrices with zero mixed determinant are dependent. -/
theorem binary_singular_pair_dependent (Q R : Matrix (Fin 2) (Fin 2) ℝ)
    (hQ : Q.IsSymm) (hR : R.IsSymm) (hQ0 : Q ≠ 0)
    (hq : Q.det = 0) (hr : R.det = 0) (hm : binaryPencilMixed Q R = 0) :
    ∃ t : ℝ, R = t • Q := by
  have hq10 : Q 1 0 = Q 0 1 := congrFun (congrFun hQ 0) 1
  have hr10 : R 1 0 = R 0 1 := congrFun (congrFun hR 0) 1
  simp only [Matrix.det_fin_two, hq10, hr10] at hq hr
  change Q 0 0 * R 1 1 + Q 1 1 * R 0 0 - 2 * Q 0 1 * R 0 1 = 0 at hm
  by_cases ha : Q 0 0 ≠ 0
  · obtain ⟨he, hf⟩ := binary_null_orthogonal_proportional
      (Q 0 0) (Q 0 1) (Q 1 1) (R 0 0) (R 0 1) (R 1 1)
      ha (by nlinarith [hq]) (by nlinarith [hr]) hm
    refine ⟨R 0 0 / Q 0 0, ?_⟩
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.smul_apply, smul_eq_mul, hq10, hr10, he, hf, ha]
  · have ha0 : Q 0 0 = 0 := not_ne_iff.mp ha
    have hb : Q 0 1 = 0 := by rw [ha0] at hq; nlinarith only [hq]
    have hc : Q 1 1 ≠ 0 := by
      intro hc
      apply hQ0
      ext i j
      fin_cases i <;> fin_cases j <;> simp [ha0, hb, hc, hq10]
    have hd : R 0 0 = 0 := by
      have hd : Q 1 1 * R 0 0 = 0 := by simpa [ha0, hb] using hm
      exact (mul_eq_zero.mp hd).resolve_left hc
    have he : R 0 1 = 0 := by rw [hd] at hr; nlinarith only [hr]
    refine ⟨R 1 1 / Q 1 1, ?_⟩
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Matrix.smul_apply, smul_eq_mul, ha0, hb, hd, he, hq10, hr10, hc]

/-- The determinant form on real symmetric binary matrices has no null plane. -/
theorem binary_pencil_not_identically_singular (Q R : Matrix (Fin 2) (Fin 2) ℝ)
    (hQ : Q.IsSymm) (hR : R.IsSymm)
    (hi : LinearIndependent ℝ ![Q, R]) :
    ∃ s t : ℝ, (s • Q + t • R).det ≠ 0 := by
  by_contra hn
  push Not at hn
  have hq : Q.det = 0 := by simpa using hn 1 0
  have hr : R.det = 0 := by simpa using hn 0 1
  have hm : binaryPencilMixed Q R = 0 := by
    have h := hn 1 1
    rw [binary_pencil_det Q R hQ hR, hq, hr] at h
    simpa using h
  have hQ0 : Q ≠ 0 := by simpa using hi.ne_zero 0
  obtain ⟨t, ht⟩ := binary_singular_pair_dependent Q R hQ hR hQ0 hq hr hm
  have hi' : LinearIndependent ℝ ![R, Q] := by
    convert hi.comp (fun i : Fin 2 => 1 - i) (by decide) using 1
    ext i
    fin_cases i <;> rfl
  exact (linearIndependent_fin2.mp hi').2 t (by simpa using ht.symm)

/-- A continuous odd function on a real plane vanishes away from the origin. -/
theorem exists_nonzero_zero_of_continuous_odd_binary
    (F : ℝ → ℝ → ℝ) (hF : Continuous (fun p : ℝ × ℝ => F p.1 p.2))
    (hodd : ∀ x y, F (-x) (-y) = -F x y) :
    ∃ x y : ℝ, (x ≠ 0 ∨ y ≠ 0) ∧ F x y = 0 := by
  obtain ⟨s, hs, hsign⟩ : ∃ s : ℝ, s ≠ 0 ∧ F 1 0 * F 0 s ≤ 0 := by
    by_cases h : F 1 0 * F 0 1 ≤ 0
    · exact ⟨1, one_ne_zero, h⟩
    · refine ⟨-1, by norm_num, ?_⟩
      have ho : F 0 (-1) = -F 0 1 := by simpa using hodd 0 1
      rw [ho]
      nlinarith
  let g : ℝ → ℝ := fun t => F (1 - t) (s * t)
  have hg : Continuous g := hF.comp
    (show Continuous (fun t : ℝ => (1 - t, s * t)) by fun_prop)
  have hzero : 0 ∈ Set.uIcc (g 0) (g 1) := by
    simp only [g, sub_zero, mul_zero, sub_self, mul_one, Set.mem_uIcc]
    by_cases h : F 1 0 ≤ 0
    · by_cases h' : 0 ≤ F 0 s
      · exact Or.inl ⟨h, h'⟩
      · have ha : F 1 0 = 0 := by nlinarith
        exact Or.inr ⟨le_of_not_ge h', by linarith⟩
    · exact Or.inr ⟨by nlinarith, le_of_not_ge h⟩
  obtain ⟨t, _, ht⟩ := intermediate_value_uIcc hg.continuousOn hzero
  refine ⟨1 - t, s * t, ?_, ht⟩
  by_cases hx : 1 - t = 0
  · right
    have ht1 : t = 1 := by linarith
    simpa [ht1] using hs
  · exact Or.inl hx

/-- A real homogeneous binary cubic has a nontrivial real zero. -/
theorem binary_cubic_exists_nonzero_zero (a b c d : ℝ) :
    ∃ x y : ℝ, (x ≠ 0 ∨ y ≠ 0) ∧
      a * x ^ 3 + b * x ^ 2 * y + c * x * y ^ 2 + d * y ^ 3 = 0 := by
  apply exists_nonzero_zero_of_continuous_odd_binary
    (fun x y => a * x ^ 3 + b * x ^ 2 * y + c * x * y ^ 2 + d * y ^ 3)
    (by fun_prop)
  intro x y
  ring

/-- Evaluation of a cubic, with the slice index in the first tensor argument. -/
def pencilCubicValue {n : ℕ} (T : Tensor3 ℝ n n n) (p : Fin n → ℝ) : ℝ :=
  ∑ k, ∑ i, ∑ j, T k i j * p i * p j * p k

/-- Every real ternary tensor has a nonzero cubic zero in the coordinate plane. -/
theorem ternary_cubic_exists_nonzero_zero (T : Tensor3 ℝ 3 3 3) :
    ∃ p : Fin 3 → ℝ, p ≠ 0 ∧ p 2 = 0 ∧ pencilCubicValue T p = 0 := by
  obtain ⟨x, y, hxy, hz⟩ := exists_nonzero_zero_of_continuous_odd_binary
    (fun x y => pencilCubicValue T ![x, y, 0])
    (by unfold pencilCubicValue; simp only [Fin.sum_univ_succ]; fun_prop)
    (by intro x y; simp [pencilCubicValue, Fin.sum_univ_succ]; ring)
  refine ⟨![x, y, 0], ?_, rfl, hz⟩
  intro hp
  have hx : x = 0 := congrFun hp 0
  have hy : y = 0 := congrFun hp 1
  exact hxy.elim (fun h => h hx) (fun h => h hy)

/-- A singular ternary matrix has rank at most two. -/
theorem ternary_rank_le_two_of_det_zero (M : Matrix (Fin 3) (Fin 3) ℝ)
    (hM : M.det = 0) : M.rank ≤ 2 := by
  have hbound : M.rank ≤ 3 := by simpa using Matrix.rank_le_card_width M
  by_contra hn
  have hr : M.rank = Fintype.card (Fin 3) := by simp; omega
  have hu : IsUnit M := Matrix.mulVec_surjective_iff_isUnit.mp
    (Matrix.mulVec_surjective_iff_rank_eq_card.mpr hr)
  have hd := (Matrix.isUnit_iff_isUnit_det M).mp hu
  simp [hM] at hd

/-- An odd-dimensional symmetric pencil always has a nonzero singular direction.

No hypothesis on symmetry is needed for this determinant argument.
-/
theorem ternary_exists_singular_polar (T : Tensor3 ℝ 3 3 3) :
    ∃ p : Fin 3 → ℝ, p ≠ 0 ∧ (contractionMat T p).rank ≤ 2 := by
  obtain ⟨x, y, hxy, hz⟩ := exists_nonzero_zero_of_continuous_odd_binary
    (fun x y => (contractionMat T ![x, y, 0]).det)
    (by simp only [Matrix.det_fin_three, contractionMat, Matrix.of_apply,
        Fin.sum_univ_succ]; fun_prop)
    (by intro x y
        simp only [Matrix.det_fin_three, contractionMat, Matrix.of_apply,
          Fin.sum_univ_succ, Matrix.cons_val_zero, Matrix.cons_val_succ,
          Fin.sum_univ_zero, add_zero]
        ring)
  refine ⟨![x, y, 0], ?_, ternary_rank_le_two_of_det_zero _ hz⟩
  intro hp
  have hx : x = 0 := congrFun hp 0
  have hy : y = 0 := congrFun hp 1
  exact hxy.elim (fun h => h hx) (fun h => h hy)

/-- A singular direction for the cubic is a zero of its cubic value. -/
theorem pencilCubicValue_eq_zero_of_singular {n : ℕ}
    (T : Tensor3 ℝ n n n) (p : Fin n → ℝ)
    (hp : (contractionMat T p).mulVec p = 0) : pencilCubicValue T p = 0 := by
  have hid : pencilCubicValue T p = dotProduct p ((contractionMat T p).mulVec p) := by
    simp only [pencilCubicValue, dotProduct, Matrix.mulVec, contractionMat,
      Matrix.of_apply, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro k _
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [hid, hp]
  simp

/-- It suffices to handle tensors with a nonzero singular point. -/
theorem ternary_five_of_singular_case
    (hsing : ∀ (T : Tensor3 ℝ 3 3 3), IsSymmetric T →
      (∃ p : Fin 3 → ℝ, p ≠ 0 ∧ (contractionMat T p).mulVec p = 0) →
        HasSymRankLe T 5) : MaxSymRankLe ℝ 3 5 := by
  intro T hT
  obtain ⟨p, hp, hr⟩ := ternary_exists_singular_polar T
  by_cases ht : (contractionMat T p).mulVec p = 0
  · exact hsing T hT ⟨p, hp, ht⟩
  · exact hasSymRankLe_real_three_five_of_transverse T hT p hp hr ht

/-- The seven entries of a ternary cubic singular at the last coordinate point.

Its cubic is `a x³ + 3 b x²y + 3 c x²z + 3 d xy² + 6 e xyz + f y³ + 3 g y²z`.
-/
def pencilSingularTensor (a b c d e f g : ℝ) : Tensor3 ℝ 3 3 3 :=
  ![![![a, b, c], ![b, d, e], ![c, e, 0]],
    ![![b, d, e], ![d, f, g], ![e, g, 0]],
    ![![c, e, 0], ![e, g, 0], ![0, 0, 0]]]

theorem isSymmetric_pencilSingularTensor (a b c d e f g : ℝ) :
    IsSymmetric (pencilSingularTensor a b c d e f g) := by
  constructor <;> intro k i j <;> fin_cases k <;> fin_cases i <;> fin_cases j <;> rfl

/-- The prescribed last coordinate point is singular. -/
theorem pencilSingularTensor_singular (a b c d e f g : ℝ) :
    (contractionMat (pencilSingularTensor a b c d e f g) ![0, 0, 1]).mulVec
      ![0, 0, 1] = 0 := by
  ext i
  fin_cases i <;> simp [contractionMat, pencilSingularTensor, Matrix.mulVec,
    dotProduct, Fin.sum_univ_succ]

/-- The definite normal form has a transverse polar at the first coordinate point.

This works for every `a,b`, including their simultaneous vanishing.
-/
theorem hasSymRankLe_pencil_definite_normal (a b : ℝ) :
    HasSymRankLe (pencilSingularTensor a b 1 0 0 0 1) 5 := by
  apply hasSymRankLe_real_three_five_of_transverse _
    (isSymmetric_pencilSingularTensor _ _ _ _ _ _ _) ![1, 0, 0]
  · intro h
    have hh := congrFun h 0
    norm_num at hh
  · apply ternary_rank_le_two_of_det_zero
    simp [contractionMat, pencilSingularTensor, Matrix.det_fin_three, Fin.sum_univ_succ]
  · intro h
    have hh := congrFun h 2
    norm_num [contractionMat, pencilSingularTensor, Matrix.mulVec,
      dotProduct, Fin.sum_univ_succ] at hh

/-- The polar of the seven-coefficient singular normal form. -/
theorem pencilSingularTensor_polar (a b c d e f g x y z : ℝ) :
    contractionMat (pencilSingularTensor a b c d e f g) ![x, y, z] =
      (![![a*x+b*y+c*z, b*x+d*y+e*z, c*x+e*y],
        ![b*x+d*y+e*z, d*x+f*y+g*z, e*x+g*y],
        ![c*x+e*y, e*x+g*y, 0]] : Matrix (Fin 3) (Fin 3) ℝ) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [contractionMat, pencilSingularTensor, Fin.sum_univ_succ] <;> ring

/-- The polar determinant is affine in the coordinate through the singular point. -/
theorem pencilSingularTensor_det (a b c d e f g x y z : ℝ) :
    (contractionMat (pencilSingularTensor a b c d e f g) ![x, y, z]).det =
      (contractionMat (pencilSingularTensor a b c d e f g) ![x, y, 0]).det -
        (c*g-e^2)*(c*x^2+2*e*x*y+g*y^2)*z := by
  rw [Matrix.det_fin_three, Matrix.det_fin_three]
  simp [pencilSingularTensor_polar]
  ring

/-- The last component of the gradient is the binary quadratic. -/
theorem pencilSingularTensor_gradient_last (a b c d e f g x y z : ℝ) :
    ((contractionMat (pencilSingularTensor a b c d e f g) ![x, y, z]).mulVec
      ![x, y, z]) 2 = c*x^2+2*e*x*y+g*y^2 := by
  simp [pencilSingularTensor_polar, Matrix.mulVec, dotProduct, Fin.sum_univ_succ]
  ring

/-- A nondegenerate quadratic supplies a transverse singular polar by solving one
linear equation in the last coordinate. -/
theorem hasSymRankLe_pencil_nondegenerate (a b c d e f g : ℝ)
    (hcg : c*g-e^2 ≠ 0) : HasSymRankLe (pencilSingularTensor a b c d e f g) 5 := by
  obtain ⟨x, y, hxy⟩ : ∃ x y : ℝ, c*x^2+2*e*x*y+g*y^2 ≠ 0 := by
    by_cases hc : c ≠ 0
    · exact ⟨1, 0, by simpa using hc⟩
    by_cases hg : g ≠ 0
    · exact ⟨0, 1, by simpa using hg⟩
    have hc0 := not_ne_iff.mp hc
    have hg0 := not_ne_iff.mp hg
    refine ⟨1, 1, ?_⟩
    simp only [hc0, hg0, one_pow, mul_one, zero_add, add_zero]
    intro he
    apply hcg
    have he0 : e = 0 := by linarith
    simp [hc0, hg0, he0]
  let z := (contractionMat (pencilSingularTensor a b c d e f g) ![x, y, 0]).det /
    ((c*g-e^2)*(c*x^2+2*e*x*y+g*y^2))
  have htrans : (contractionMat (pencilSingularTensor a b c d e f g)
      ![x, y, z]).mulVec ![x, y, z] ≠ 0 := by
    intro h
    apply hxy
    simpa only [pencilSingularTensor_gradient_last, Pi.zero_apply] using congrFun h 2
  apply hasSymRankLe_real_three_five_of_transverse _
    (isSymmetric_pencilSingularTensor _ _ _ _ _ _ _) ![x, y, z]
  · intro hp
    apply htrans
    rw [hp]
    simp
  · apply ternary_rank_le_two_of_det_zero
    rw [pencilSingularTensor_det]
    dsimp [z]
    rw [mul_div_cancel₀ _ (mul_ne_zero hcg hxy), sub_self]
  · exact htrans

/-- Degenerate binary quadratics also give a transverse polar, unless the tensor
is already binary. -/
theorem hasSymRankLe_pencil_degenerate (a b c d e f g : ℝ)
    (hcg : c*g-e^2 = 0) : HasSymRankLe (pencilSingularTensor a b c d e f g) 5 := by
  let T := pencilSingularTensor a b c d e f g
  have hT : IsSymmetric T := isSymmetric_pencilSingularTensor _ _ _ _ _ _ _
  by_cases hc : c ≠ 0
  · let p : Fin 3 → ℝ := ![e, -c, 0]
    have hp : p ≠ 0 := by
      intro h
      have hh := congrFun h 1
      exact hc (by simpa [p] using hh)
    have hdet : (contractionMat T p).det = 0 := by
      dsimp [T, p]
      rw [Matrix.det_fin_three]
      simp [pencilSingularTensor_polar]
      linear_combination -(a*e-b*c)*(c*g-e^2)*hcg
    by_cases ht : (contractionMat T p).mulVec p = 0
    · have hgrad := congrFun ht 0
      dsimp [T, p] at hgrad
      simp [pencilSingularTensor_polar, Matrix.mulVec, dotProduct,
        Fin.sum_univ_succ] at hgrad
      apply hasSymRankLe_real_three_five_of_transverse T hT ![1, 0, 0]
      · intro h
        have hh := congrFun h 0
        norm_num at hh
      · apply ternary_rank_le_two_of_det_zero
        dsimp [T]
        rw [Matrix.det_fin_three]
        simp [pencilSingularTensor_polar]
        linear_combination -hgrad
      · intro h
        apply hc
        have hh := congrFun h 2
        simpa [T, pencilSingularTensor_gradient_last] using hh
    · exact hasSymRankLe_real_three_five_of_transverse T hT p hp
        (ternary_rank_le_two_of_det_zero _ hdet) ht
  · have hc0 : c = 0 := not_ne_iff.mp hc
    have he : e = 0 := by rw [hc0] at hcg; nlinarith only [hcg]
    by_cases hg : g ≠ 0
    · have hdet : (contractionMat T ![1, 0, 0]).det = 0 := by
        rw [Matrix.det_fin_three]
        simp [T, pencilSingularTensor_polar, hc0, he]
      by_cases ht : (contractionMat T ![1, 0, 0]).mulVec ![1, 0, 0] = 0
      · have hb : b = 0 := by
          have hh := congrFun ht 1
          simpa [T, pencilSingularTensor_polar, Matrix.mulVec,
            dotProduct, Fin.sum_univ_succ] using hh
        apply hasSymRankLe_real_three_five_of_transverse T hT ![0, 1, 0]
        · intro h
          have hh := congrFun h 1
          norm_num at hh
        · apply ternary_rank_le_two_of_det_zero
          rw [Matrix.det_fin_three]
          simp [T, pencilSingularTensor_polar, hc0, he, hb]
        · intro h
          apply hg
          have hh := congrFun h 2
          simpa [T, pencilSingularTensor_gradient_last] using hh
      · apply hasSymRankLe_real_three_five_of_transverse T hT ![1, 0, 0]
          (by intro h; have hh := congrFun h 0; norm_num at hh)
          (ternary_rank_le_two_of_det_zero _ hdet) ht
    · have hg0 : g = 0 := not_ne_iff.mp hg
      apply hasSymRankLe_mono
        (hasSymRankLe_real_three_three_of_zero_contraction T hT ![0, 0, 1]
          (by intro h; have hh := congrFun h 2; norm_num at hh) ?_) (by decide)
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [T, pencilSingularTensor_polar, hc0, he, hg0]

/-- Every seven-coefficient singular normal form has symmetric rank at most five. -/
theorem hasSymRankLe_pencil_singular_normal (a b c d e f g : ℝ) :
    HasSymRankLe (pencilSingularTensor a b c d e f g) 5 := by
  by_cases hcg : c*g-e^2 = 0
  · exact hasSymRankLe_pencil_degenerate a b c d e f g hcg
  · exact hasSymRankLe_pencil_nondegenerate a b c d e f g hcg

/-- A left inverse of a coordinate matrix reverses its symmetric tensor action. -/
theorem pencil_symAction_left_inverse {n : ℕ}
    (A B : Matrix (Fin n) (Fin n) ℝ) (hAB : A * B = 1)
    (T : Tensor3 ℝ n n n) : symAction A (symAction B T) = T := by
  classical
  funext k i j
  simp only [symAction, Matrix.of_apply, Finset.mul_sum]
  conv_lhs => enter [2, c, 2, a]; rw [Finset.sum_comm]
  conv_lhs => enter [2, c]; rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  conv_lhs => enter [2, z, 2, c, 2, a]; rw [Finset.sum_comm]
  conv_lhs => enter [2, z, 2, c]; rw [Finset.sum_comm]
  conv_lhs => enter [2, z]; rw [Finset.sum_comm]
  conv_lhs => enter [2, z, 2, x, 2, c, 2, a]; rw [Finset.sum_comm]
  conv_lhs => enter [2, z, 2, x, 2, c]; rw [Finset.sum_comm]
  conv_lhs => enter [2, z, 2, x]; rw [Finset.sum_comm]
  have hr (z x y : Fin n) :
      (∑ c, ∑ a, ∑ b, A i a * A j b * A k c *
        (B a x * B b y * B c z * T z x y)) =
      ((A * B) j y * ((A * B) i x * (A * B) k z)) * T z x y := by
    simp only [Matrix.mul_apply, Finset.sum_mul, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro c _
    apply Finset.sum_congr rfl
    intro a _
    apply Finset.sum_congr rfl
    intro b _
    ring
  simp_rw [hr, hAB]
  simp [Matrix.one_apply]

/-- A nonzero real ternary vector can be the last row of an invertible matrix. -/
theorem exists_pencil_coordinate_matrices (p : Fin 3 → ℝ) (hp : p ≠ 0) :
    ∃ A B : Matrix (Fin 3) (Fin 3) ℝ, A * B = 1 ∧ ∀ i, B 2 i = p i := by
  obtain ⟨q, hq⟩ := Function.ne_iff.mp hp
  fin_cases q
  · change p 0 ≠ 0 at hq
    let A : Matrix (Fin 3) (Fin 3) ℝ :=
      ![![-p 1 / p 0, -p 2 / p 0, 1 / p 0], ![1,0,0], ![0,1,0]]
    let B : Matrix (Fin 3) (Fin 3) ℝ := ![![0,1,0], ![0,0,1], p]
    refine ⟨A, B, ?_, fun _ => rfl⟩
    ext i j
    rw [Matrix.mul_apply]
    fin_cases i <;> fin_cases j <;>
      simp [A, B, Fin.sum_univ_succ] <;>
      field_simp [hq] <;> ring
  · change p 1 ≠ 0 at hq
    let A : Matrix (Fin 3) (Fin 3) ℝ :=
      ![![1,0,0], ![-p 0 / p 1, -p 2 / p 1, 1 / p 1], ![0,1,0]]
    let B : Matrix (Fin 3) (Fin 3) ℝ := ![![1,0,0], ![0,0,1], p]
    refine ⟨A, B, ?_, fun _ => rfl⟩
    ext i j
    rw [Matrix.mul_apply]
    fin_cases i <;> fin_cases j <;>
      simp [A, B, Fin.sum_univ_succ] <;>
      field_simp [hq] <;> ring
  · change p 2 ≠ 0 at hq
    let A : Matrix (Fin 3) (Fin 3) ℝ :=
      ![![1,0,0], ![0,1,0], ![-p 0 / p 2, -p 1 / p 2, 1 / p 2]]
    let B : Matrix (Fin 3) (Fin 3) ℝ := ![![1,0,0], ![0,1,0], p]
    refine ⟨A, B, ?_, fun _ => rfl⟩
    ext i j
    rw [Matrix.mul_apply]
    fin_cases i <;> fin_cases j <;>
      simp [A, B, Fin.sum_univ_succ] <;>
      field_simp [hq] <;> ring

/-- Singular points become vanishing last-coordinate quadratic entries. -/
theorem pencil_symAction_singular (T : Tensor3 ℝ 3 3 3) (hT : IsSymmetric T)
    (p : Fin 3 → ℝ) (hp : (contractionMat T p).mulVec p = 0)
    (B : Matrix (Fin 3) (Fin 3) ℝ) (hB : ∀ i, B 2 i = p i) :
    ∀ k, symAction B T k 2 2 = 0 := by
  have hs (c : Fin 3) : (∑ a, ∑ b, p a * p b * T c a b) = 0 := by
    have h := congrFun hp c
    simp only [Matrix.mulVec, dotProduct, contractionMat, Matrix.of_apply,
      Finset.sum_mul, Pi.zero_apply] at h
    rw [Finset.sum_comm] at h
    convert h using 1
    apply Finset.sum_congr rfl
    intro a _
    apply Finset.sum_congr rfl
    intro b _
    rw [hT.swap01 a c b]
    ring
  intro k
  simp only [symAction, Matrix.of_apply, hB]
  have hr (c : Fin 3) :
      (∑ a, ∑ b, p a * p b * B k c * T c a b) =
        B k c * (∑ a, ∑ b, p a * p b * T c a b) := by
    simp only [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro a _
    apply Finset.sum_congr rfl
    intro b _
    ring
  simp_rw [hr, hs, mul_zero]
  simp

/-- A symmetric tensor with vanishing last-coordinate quadratic entries is the
seven-coefficient singular normal form. -/
theorem eq_pencilSingularTensor (T : Tensor3 ℝ 3 3 3) (hT : IsSymmetric T)
    (hz : ∀ k, T k 2 2 = 0) :
    T = pencilSingularTensor (T 0 0 0) (T 0 0 1) (T 0 0 2)
      (T 0 1 1) (T 0 1 2) (T 1 1 1) (T 1 1 2) := by
  have h01 := hT.swap01
  have h02 := hT.swap02
  have h12 := hT.swap12
  funext k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [pencilSingularTensor] <;> grind [IsSymmetric]

/-- Every real ternary cubic with a nonzero singular point needs at most five cubes. -/
theorem hasSymRankLe_real_three_five_of_singular
    (T : Tensor3 ℝ 3 3 3) (hT : IsSymmetric T) (p : Fin 3 → ℝ)
    (hp : p ≠ 0) (hs : (contractionMat T p).mulVec p = 0) : HasSymRankLe T 5 := by
  obtain ⟨A, B, hAB, hB⟩ := exists_pencil_coordinate_matrices p hp
  have hS := isSymmetric_symAction B hT
  have hz := pencil_symAction_singular T hT p hs B hB
  have heq := eq_pencilSingularTensor (symAction B T) hS hz
  have hr : HasSymRankLe (symAction B T) 5 := by
    rw [heq]
    exact hasSymRankLe_pencil_singular_normal _ _ _ _ _ _ _
  have h := hasSymRankLe_symAction A hr
  rwa [pencil_symAction_left_inverse A B hAB T] at h

/-- Every symmetric real ternary cubic is a sum of at most five real cubes. -/
theorem maxSymRankLe_real_three_five : MaxSymRankLe ℝ 3 5 := by
  apply ternary_five_of_singular_case
  intro T hT hs
  obtain ⟨p, hp, hz⟩ := hs
  exact hasSymRankLe_real_three_five_of_singular T hT p hp hz

end RealComon444
