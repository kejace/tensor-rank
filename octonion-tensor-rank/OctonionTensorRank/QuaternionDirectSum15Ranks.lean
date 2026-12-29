module

public import TensorRankCore.Tensor3.Basic
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

/-!
# Self-contained real quaternion rank bounds

Hamilton matrix identities and slice elimination, adapted from the proofs in
`Maxrank444.Real.QuatLowerBound6` and `Maxrank444.QuatExactEight`.
There is no dependency on that project. The five-term obstruction factors a
positive diagonal matrix through a two-dimensional space.
-/

@[expose] public section
namespace OctonionTensorRank.QuaternionDirectSum15
open TensorRankCore Matrix

/-- The standard Hamilton basis. -/
def e (h : Fin 4) : Fin 4 → ℝ := fun i => if i = h then 1 else 0

/-- Hamilton left multiplication in coordinates. -/
def L (p : Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![p 0, -p 1, -p 2, -p 3;
     p 1, p 0, -p 3, p 2;
     p 2, p 3, p 0, -p 1;
     p 3, -p 2, p 1, p 0]

/-- Hamilton right multiplication in coordinates. -/
def R (q : Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![q 0, -q 1, -q 2, -q 3;
     q 1, q 0, q 3, -q 2;
     q 2, -q 3, q 0, q 1;
     q 3, q 2, -q 1, q 0]


private def H3 : Tensor3 ℝ 4 4 3 := fun k => L (e k.castSucc)

/-- A real pencil has a nonzero parameter killing any specified coefficient
functional. This is the coefficient choice in the audited pencil-elimination fix. -/
private theorem exists_pencil_coefficient_zero (a b : ℝ) :
    ∃ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) ∧ s*a+t*b = 0 := by
  by_cases ha : a = 0
  · exact ⟨1, 0, Or.inl one_ne_zero, by simp [ha]⟩
  · exact ⟨-b, a, Or.inr ha, by ring⟩

/-- Eliminating the fifth term in a division pencil leaves an invertible
combination of four terms. The choice of combination precedes normalization,
so the omitted coefficient really is zero, as required by Neon's correction. -/
private theorem division_pencil_eliminate_fifth_term
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (u v : Fin 5 → Fin 4 → ℝ) (a b : Fin 5 → ℝ)
    (hA : ∀ i j, A i j = ∑ r, u r i * v r j * a r)
    (hB : ∀ i j, B i j = ∑ r, u r i * v r j * b r)
    (hdiv : ∀ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) → (s • A + t • B).det ≠ 0) :
    ∃ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) ∧ (s • A + t • B).det ≠ 0 ∧
      ∀ i j, (s • A + t • B) i j =
        ∑ r : Fin 4, u r.castSucc i * v r.castSucc j *
          (s*a r.castSucc+t*b r.castSucc) := by
  obtain ⟨s, t, hst, hz⟩ := exists_pencil_coefficient_zero (a (Fin.last 4)) (b (Fin.last 4))
  refine ⟨s, t, hst, hdiv s t hst, ?_⟩
  intro i j
  simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, hA, hB,
    Finset.mul_sum, ← Finset.sum_add_distrib]
  have heq : ∀ r : Fin 5,
      s*(u r i*v r j*a r)+t*(u r i*v r j*b r) =
      u r i*v r j*(s*a r+t*b r) := by intro r; ring
  simp only [heq]
  rw [Fin.sum_univ_castSucc]
  simp only [hz, mul_zero, add_zero]

/-- Restricting a decomposition to a hyperplane killing its last coefficient
functional removes that summand. -/
private theorem hasRankLe_contract_omit_last {m n p q r : ℕ}
    (T : Tensor3 ℝ m n p)
    (u : Fin (r+1) → Fin m → ℝ) (v : Fin (r+1) → Fin n → ℝ)
    (w : Fin (r+1) → Fin p → ℝ)
    (hT : ∀ k i j, T k i j = ∑ l, u l i * v l j * w l k)
    (C : Matrix (Fin q) (Fin p) ℝ)
    (hz : ∀ k, ∑ h, C k h * w (Fin.last r) h = 0) :
    HasRankLe (fun k => ∑ h, C k h • T h) r := by
  refine ⟨fun l => u l.castSucc, fun l => v l.castSucc,
    fun l k => ∑ h, C k h * w l.castSucc h, ?_⟩
  intro k i j
  have he : (∑ h, C k h • T h) i j =
      ∑ l, u l i * v l j * (∑ h, C k h * w l h) := by
    simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, hT,
      Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro l _
    apply Finset.sum_congr rfl
    intro h _
    ring
  dsimp only
  rw [he, Fin.sum_univ_castSucc, hz]
  simp


/-- A real diagonal matrix plus one outer product cannot square to minus identity. -/
private theorem diagonal_rankOne_not_complex (d u v : Fin 4 → ℝ) (q : ℝ) (hq : 0 < q)
    (h : (diagonal d + vecMulVec u v) * (diagonal d + vecMulVec u v) = -q • 1) : False := by
  let X : Matrix (Fin 4) (Fin 2) ℝ := fun i => ![d i * u i, u i]
  let Y : Matrix (Fin 2) (Fin 4) ℝ := fun k j =>
    ![-v j, -(v j * d j + (v ⬝ᵥ u) * v j)] k
  have he : diagonal (fun i => d i ^ 2 + q) = X * Y := by
    ext i j
    have hh := congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M i j) h
    simp only [mul_add, add_mul, diagonal_mul_diagonal, mul_vecMulVec,
      vecMulVec_mul, vecMulVec_mulVec, mulVec_diagonal, vecMul_diagonal,
      Matrix.add_apply, diagonal_apply, vecMulVec_apply,
      Matrix.smul_apply, Matrix.one_apply, smul_eq_mul, Pi.smul_apply] at hh
    rw [Matrix.mul_apply, Fin.sum_univ_two]
    dsimp [X, Y]
    by_cases hij : i = j
    · subst j
      simp only [diagonal_apply_eq, ite_true, op_smul_eq_smul, smul_eq_mul] at hh ⊢
      nlinarith [hh]
    · simp only [diagonal_apply_ne _ hij, ite_eq_right hij, op_smul_eq_smul, smul_eq_mul] at hh ⊢
      nlinarith [hh]
  have hd : (diagonal (fun i => d i ^ 2 + q)).det ≠ 0 := by
    rw [det_diagonal]
    exact Finset.prod_ne_zero_iff.mpr (fun i _ => by positivity)
  have hr := rank_mul_le_left X Y
  have hx := rank_le_width X
  rw [← he, rank_of_det_ne_zero hd] at hr
  norm_num at hr hx
  omega

private theorem quadratic_pencil_division
    (J : Matrix (Fin 4) (Fin 4) ℝ) (q : ℝ) (hq : 0 < q)
    (hJ : J * J = -q • 1) (s t : ℝ) (hst : s ≠ 0 ∨ t ≠ 0) :
    (s • 1 + t • J).det ≠ 0 := by
  have hn : s * s + q * (t * t) ≠ 0 := by
    rcases hst with hs | ht
    · nlinarith [sq_pos_of_ne_zero hs, mul_nonneg (le_of_lt hq) (sq_nonneg t)]
    · have hp := mul_pos hq (sq_pos_of_ne_zero ht)
      nlinarith [sq_nonneg s]
  have hp : (s • 1 + t • J) * (s • 1 - t • J) =
      (s * s + q * (t * t)) • 1 := by
    simp only [mul_sub, add_mul, Matrix.smul_mul, Matrix.mul_smul, one_mul, mul_one, hJ,
      smul_smul]
    module
  intro hz
  have hd := congrArg Matrix.det hp
  have hz' : (s * s + q * (t * t)) ^ 4 = 0 := by
    simpa [Matrix.det_mul, hz, Matrix.det_smul] using hd.symm
  exact pow_ne_zero 4 hn hz'

private theorem quadratic_pencil_not_five
    (J : Matrix (Fin 4) (Fin 4) ℝ) (q : ℝ) (hq : 0 < q)
    (hJ : J * J = -q • 1) :
    ¬ HasRankLe (![1, J] : Tensor3 ℝ 4 4 2) 5 := by
  classical
  rintro ⟨u, v, w, hw⟩
  have hA : ∀ i j, (1 : Matrix (Fin 4) (Fin 4) ℝ) i j = ∑ r, u r i * v r j * w r 0 := hw 0
  have hB : ∀ i j, J i j = ∑ r, u r i * v r j * w r 1 := hw 1
  let a : Fin 5 → ℝ := fun r => w r 0
  let b : Fin 5 → ℝ := fun r => w r 1
  obtain ⟨s, t, hst, hG, hfour⟩ := division_pencil_eliminate_fifth_term
    1 J u v a b (hw 0) (hw 1) (quadratic_pencil_division J q hq hJ)
  let G := s • (1 : Matrix (Fin 4) (Fin 4) ℝ) + t • J
  let c : Fin 4 → ℝ := fun r => s * a r.castSucc + t * b r.castSucc
  let d : Fin 5 → ℝ := fun r => (-q*t) * a r + s * b r
  let U : Matrix (Fin 4) (Fin 4) ℝ := fun i r => u r.castSucc i
  let V : Matrix (Fin 4) (Fin 4) ℝ := fun r j => v r.castSucc j
  have hfac : G = U * diagonal c * V := by
    ext i j
    change (s • (1 : Matrix (Fin 4) (Fin 4) ℝ) + t • J) i j = _
    rw [hfour]
    rw [Matrix.mul_apply]
    simp only [Matrix.mul_diagonal]
    dsimp only [U, V, c]
    apply Finset.sum_congr rfl
    intro r _
    ring
  have hdet : U.det ≠ 0 ∧ (diagonal c).det ≠ 0 ∧ V.det ≠ 0 := by
    have hh : (U * diagonal c * V).det ≠ 0 := hfac ▸ hG
    simpa only [det_mul, mul_ne_zero_iff, and_assoc] using hh
  have hc : ∀ r, c r ≠ 0 := by
    simpa only [det_diagonal, Finset.prod_ne_zero_iff, Finset.mem_univ, forall_true_left]
      using hdet.2.1
  let C := diagonal (fun r => (c r)⁻¹)
  have hCC : C * diagonal c = 1 := by
    simp [C, diagonal_mul_diagonal, hc]
  let P := C * U⁻¹
  have hPG : P * G = V := by
    rw [hfac]
    simp only [P, mul_assoc, U.nonsing_inv_mul_cancel_left _ (isUnit_iff_ne_zero.mpr hdet.1)]
    rw [← mul_assoc, hCC, one_mul]
  have hH : G * J = U * diagonal (fun r => d r.castSucc) * V +
      vecMulVec (u (Fin.last 4)) (d (Fin.last 4) • v (Fin.last 4)) := by
    have he : G * J = (-q*t) • 1 + s • J := by
      dsimp [G]
      simp only [add_mul, Matrix.smul_mul, one_mul, hJ, smul_smul]
      module
    rw [he]
    ext i j
    simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, hA, hB,
      vecMulVec_apply, Pi.smul_apply]
    rw [Matrix.mul_apply]
    simp only [Matrix.mul_diagonal]
    dsimp only [U, V]
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
    have hh : ∀ r : Fin 5, (-q*t)*(u r i*v r j*w r 0) + s*(u r i*v r j*w r 1) =
        u r i*v r j*d r := by intro r; dsimp [d, a, b]; ring
    simp only [hh]
    rw [Fin.sum_univ_castSucc]
    congr 1
    · apply Finset.sum_congr rfl
      intro r _
      ring
    · ring
  have hconj : V * J * V⁻¹ =
      diagonal (fun r => (c r)⁻¹ * d r.castSucc) +
      vecMulVec (P *ᵥ u (Fin.last 4))
        ((d (Fin.last 4) • v (Fin.last 4)) ᵥ* V⁻¹) := by
    have hh := congrArg (fun M => P * M * V⁻¹) hH
    rw [← mul_assoc P G J, hPG] at hh
    simpa only [mul_add, add_mul, P, mul_assoc,
      U.nonsing_inv_mul_cancel_left _ (isUnit_iff_ne_zero.mpr hdet.1),
      V.mul_nonsing_inv (isUnit_iff_ne_zero.mpr hdet.2.2), mul_one,
      C, diagonal_mul_diagonal, mul_vecMulVec, vecMulVec_mul, mulVec_mulVec] using hh
  apply diagonal_rankOne_not_complex
    (fun r => (c r)⁻¹ * d r.castSucc)
    (P *ᵥ u (Fin.last 4)) ((d (Fin.last 4) • v (Fin.last 4)) ᵥ* V⁻¹) q hq
  rw [← hconj]
  simp only [mul_assoc, V.nonsing_inv_mul_cancel_left _ (isUnit_iff_ne_zero.mpr hdet.2.2)]
  rw [← mul_assoc J J, hJ]
  simp [V.mul_nonsing_inv (isUnit_iff_ne_zero.mpr hdet.2.2)]

/-- Every real complex structure on four-space needs at least six pencil terms. -/
private theorem quaternion_pencil_not_hasRankLe_five
    (J : Matrix (Fin 4) (Fin 4) ℝ) (hJ : J * J = -(1 : Matrix (Fin 4) (Fin 4) ℝ)) :
    ¬ HasRankLe (![1, J] : Tensor3 ℝ 4 4 2) 5 := by
  apply quadratic_pencil_not_five J 1 (by norm_num)
  simpa using hJ

private theorem exists_orthogonal_plane (w : Fin 3 → ℝ) :
    ∃ x y : Fin 3 → ℝ,
      (∑ k, x k * w k) = 0 ∧ (∑ k, y k * w k) = 0 ∧
      (∑ k, x k * y k) = 0 ∧
      0 < (∑ k, x k ^ 2) ∧ 0 < (∑ k, y k ^ 2) := by
  by_cases hz : w 0 = 0 ∧ w 1 = 0
  · refine ⟨![1, 0, 0], ![0, 1, 0], ?_⟩
    simp [Fin.sum_univ_three, hz.1, hz.2]
  · have hp : 0 < w 0 ^ 2 + w 1 ^ 2 := by
      rcases not_and_or.mp hz with h | h
      · nlinarith [sq_pos_of_ne_zero h, sq_nonneg (w 1)]
      · nlinarith [sq_pos_of_ne_zero h, sq_nonneg (w 0)]
    refine ⟨![-w 1, w 0, 0], ![-w 0*w 2, -w 1*w 2, w 0^2+w 1^2], ?_⟩
    simp only [Fin.sum_univ_three]
    dsimp
    refine ⟨by ring, by ring, by ring, by nlinarith, ?_⟩
    nlinarith [sq_nonneg (-w 0*w 2), sq_nonneg (-w 1*w 2), sq_pos_of_pos hp]

private theorem orthogonal_quaternion_pencil_not_five (x y : Fin 3 → ℝ)
    (hxy : (∑ k, x k * y k) = 0)
    (hx : 0 < ∑ k, x k ^ 2) (hy : 0 < ∑ k, y k ^ 2) :
    ¬ HasRankLe (![(∑ k, x k • H3 k), (∑ k, y k • H3 k)] : Tensor3 ℝ 4 4 2) 5 := by
  let nx := ∑ k, x k ^ 2
  let ny := ∑ k, y k ^ 2
  let A : Matrix (Fin 4) (Fin 4) ℝ := ∑ k, x k • H3 k
  let B : Matrix (Fin 4) (Fin 4) ℝ := ∑ k, y k • H3 k
  let Q := L ![x 0, -x 1, -x 2, 0]
  let z : Fin 3 → ℝ := ![x 0*y 1-x 1*y 0, x 0*y 2-x 2*y 0,
    x 2*y 1-x 1*y 2]
  have hQA : Q * A = nx • 1 := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Q, A, nx, H3, L, e, Matrix.mul_apply,
        Fin.sum_univ_three, Fin.sum_univ_four] <;> ring
  have hQB : Q * B = L ![0, z 0, z 1, z 2] := by
    simp only [Fin.sum_univ_three] at hxy
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Q, B, z, H3, L, e, Matrix.mul_apply,
        Fin.sum_univ_three, Fin.sum_univ_four] <;> nlinarith only [hxy]
  have hz : z 0^2 + z 1^2 + z 2^2 = nx * ny := by
    dsimp [z, nx, ny]
    simp only [Fin.sum_univ_three] at hxy ⊢
    linear_combination -(x 0*y 0+x 1*y 1+x 2*y 2) * hxy
  have hsq : (Q * B) * (Q * B) = -(nx * ny) • 1 := by
    rw [hQB]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [L, Matrix.mul_apply, Fin.sum_univ_four] <;> nlinarith only [hz]
  intro hr
  have hh := hasRankLe_mul_left Q hr
  have hh' : HasRankLe (![nx • 1, Q * B] : Tensor3 ℝ 4 4 2) 5 := by
    convert hh using 1
    funext k
    fin_cases k
    · exact hQA.symm
    · rfl
  have hn : HasRankLe (![1, Q * B] : Tensor3 ℝ 4 4 2) 5 := by
    convert hasRankLe_slice_map (!![nx⁻¹, 0; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) hh' using 1
    funext k
    fin_cases k <;> simp [Fin.sum_univ_two, smul_smul, ne_of_gt hx, nx]
  exact quadratic_pencil_not_five (Q * B) (nx*ny) (mul_pos hx hy) hsq hn

/-- The quaternion triple has no real six-term decomposition. -/
private theorem quaternion_triple_not_hasRankLe_six : ¬ HasRankLe H3 6 := by
  rintro ⟨u, v, w, hw⟩
  obtain ⟨x, y, hxw, hyw, hxy, hx, hy⟩ := exists_orthogonal_plane (w (Fin.last 5))
  let C : Matrix (Fin 2) (Fin 3) ℝ := fun k h => ![x h, y h] k
  have hz : ∀ k, ∑ h, C k h * w (Fin.last 5) h = 0 := by
    intro k
    fin_cases k
    · exact hxw
    · exact hyw
  have hh := hasRankLe_contract_omit_last H3 u v w hw C hz
  apply orthogonal_quaternion_pencil_not_five x y hxy hx hy
  convert hh using 1
  funext k
  fin_cases k <;> rfl


private theorem quaternion_det (a : Fin 4 → ℝ) :
    (L a).det = (∑ i, a i ^ 2) ^ 2 := by
  rw [Matrix.det_succ_row_zero]
  norm_num [L, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix, Fin.succAbove]
  ring

private theorem quaternion_det_ne_zero (a : Fin 4 → ℝ) (ha : a ≠ 0) :
    (L a).det ≠ 0 := by
  rw [quaternion_det]
  apply pow_ne_zero
  have hp : 0 < ∑ i, a i ^ 2 := by
    apply Finset.sum_pos'
    · intro i _; exact sq_nonneg _
    · obtain ⟨i, hi⟩ := Function.ne_iff.mp ha
      exact ⟨i, Finset.mem_univ _, sq_pos_of_ne_zero hi⟩
  exact ne_of_gt hp

private def hyperplaneQuaternion (w : Fin 4 → ℝ) : Fin 4 → ℝ :=
  ![w 3, -w 2, w 1, -w 0]

private theorem hyperplaneQuaternion_ne_zero (w : Fin 4 → ℝ) (hw : w ≠ 0) :
    hyperplaneQuaternion w ≠ 0 := by
  intro hz
  apply hw
  have hh := fun i => congrFun hz i
  ext i
  fin_cases i
  · simpa [hyperplaneQuaternion] using hh 3
  · simpa [hyperplaneQuaternion] using hh 2
  · simpa [hyperplaneQuaternion] using hh 1
  · simpa [hyperplaneQuaternion] using hh 0

private theorem hyperplaneQuaternion_orthogonal (w : Fin 4 → ℝ) (k : Fin 3) :
    ∑ h, L (hyperplaneQuaternion w) h k.castSucc * w h = 0 := by
  fin_cases k <;> simp [L, hyperplaneQuaternion, Fin.sum_univ_four] <;> ring

private theorem quaternion_slice_mul (n : Fin 4 → ℝ) (k : Fin 4) :
    (∑ h, L n h k • L (e h)) = L n * L (e k) := by
  ext i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    simp [L, e, Fin.sum_univ_four, Matrix.mul_apply]

private theorem triple_of_four (h : HasRankLe (fun h => L (e h)) 7) : HasRankLe H3 6 := by
  classical
  obtain ⟨u, v, w, hw⟩ := h
  obtain ⟨n, hn, hz⟩ : ∃ n : Fin 4 → ℝ, n ≠ 0 ∧
      ∀ k : Fin 3, ∑ h, L n h k.castSucc * w (Fin.last 6) h = 0 := by
    by_cases hzero : w (Fin.last 6) = 0
    · refine ⟨e 0, ?_, ?_⟩
      · intro he; have := congrFun he 0; norm_num [e] at this
      · intro k; simp only [hzero, Pi.zero_apply, mul_zero, Finset.sum_const_zero]
    · exact ⟨hyperplaneQuaternion (w (Fin.last 6)),
        hyperplaneQuaternion_ne_zero _ hzero, hyperplaneQuaternion_orthogonal _⟩
  have hr := hasRankLe_contract_omit_last (fun h => L (e h)) u v w hw
    (fun k h => L n h k.castSucc) hz
  have he : (fun k : Fin 3 => ∑ h, L n h k.castSucc • L (e h)) =
      (fun k => L n * H3 k) := by
    funext k
    exact quaternion_slice_mul n k.castSucc
  rw [he] at hr
  have hunit : IsUnit (L n).det := isUnit_iff_ne_zero.mpr (quaternion_det_ne_zero n hn)
  have hh := hasRankLe_mul_left (L n)⁻¹ hr
  convert hh using 1
  funext k
  exact ((L n).nonsing_inv_mul_cancel_left (H3 k) hunit).symm

/-- No seven-term decomposition exists for Hamilton left multiplication. -/
theorem hamilton_not_hasRankLe_seven :
    ¬ HasRankLe (fun h => L (e h)) 7 :=
  fun h => quaternion_triple_not_hasRankLe_six (triple_of_four h)


/-- An explicit rational eight-term Hamilton decomposition. -/
theorem hamilton_hasRankLe_eight : HasRankLe (fun h => L (e h)) 8 := by
  refine ⟨![![1/2, 1/2, 1/2, 1/2], ![-1/2, 1/2, -1/2, 1/2], ![-1/2, 1/2, 1/2, -1/2], ![-1/2, -1/2, 1/2, 1/2], ![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]],
    ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1], ![1/2, 1/2, 1/2, 1/2], ![-1/2, 1/2, -1/2, 1/2], ![-1/2, 1/2, 1/2, -1/2], ![-1/2, -1/2, 1/2, 1/2]],
    ![![1, 1, 1, 1], ![1, 1, -1, -1], ![1, -1, 1, -1], ![1, -1, -1, 1], ![1, -1, -1, -1], ![1, -1, 1, 1], ![1, 1, -1, 1], ![1, 1, 1, -1]], ?_⟩
  intro k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [L, e, Fin.sum_univ_succ]

end OctonionTensorRank.QuaternionDirectSum15
