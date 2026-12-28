module

public import Maxrank444.Real.M2CDivisionRank8
public import Maxrank444.Real.MaxRankReal443
public import Mathlib.FieldTheory.Minpoly.Basic
import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
import Mathlib.FieldTheory.IsRealClosed.Real
import Mathlib.Tactic

/-!
# All-derogatory real division three-spaces

The all-derogatory hypothesis uses the usual strict bound of four on the
minimal polynomial degree. Invertibility of every real scalar shift excludes
real roots of that polynomial. Odd degrees are therefore impossible, leaving
a quadratic for every nonscalar member.

Completing squares and polarizing produces a quaternion pair. Its orbit on a
nonzero vector gives an explicit invertible intertwining matrix, and the
quaternion norm identity proves independence of its four columns. The final
rank bound transports a seven-term hyperplane restriction of the eight-term
quaternion decomposition from `M2CDivisionRank8`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

namespace AllDerogatory

/-- The standard quaternion three-space, with slices `I`, `Lᵢ`, `Lⱼ`. -/
private def H3 : Tensor3 ℝ 4 4 3 := fun k => L (e k.castSucc)

private theorem quaternion_four_hasRankLe_eight :
    HasRankLe (fun h => L (e h)) 8 := by
  have ht := m2c_four_phase_tensorRank_le_eight (fun _ => e 0)
    (by intro h; simp [e]) (by intro h; simp [e])
    (by intro h hz; have hh := congrFun hz 0; norm_num [e] at hh)
  have he : R (e 0) = 1 := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [R, e]
  simpa only [he, mul_one] using ht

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

/-- A coefficient hyperplane restriction of quaternion multiplication costs
seven terms; quaternion multiplication identifies it with the standard triple. -/
private theorem quaternion_triple_hasRankLe_seven : HasRankLe H3 7 := by
  classical
  obtain ⟨u, v, w, hw⟩ := quaternion_four_hasRankLe_eight
  obtain ⟨n, hn, hz⟩ : ∃ n : Fin 4 → ℝ, n ≠ 0 ∧
      ∀ k : Fin 3, ∑ h, L n h k.castSucc * w (Fin.last 7) h = 0 := by
    by_cases hzero : w (Fin.last 7) = 0
    · refine ⟨e 0, ?_, ?_⟩
      · intro he; have := congrFun he 0; norm_num [e] at this
      · intro k; simp only [hzero, Pi.zero_apply, mul_zero, Finset.sum_const_zero]
    · exact ⟨hyperplaneQuaternion (w (Fin.last 7)),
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


abbrev M := Matrix (Fin 4) (Fin 4) ℝ

/-- The quadratic formulation of the all-derogatory hypothesis on a normalized
three-space. -/
def Quadratic443 (A B : M) : Prop :=
  ∀ a b c : ℝ, ∃ t n : ℝ,
    (a • (1 : M) + b • A + c • B) * (a • (1 : M) + b • A + c • B) =
      t • (a • (1 : M) + b • A + c • B) + n • (1 : M)

private theorem square_negative (X : M) (d : ℝ)
    (hX : X * X = d • (1 : M))
    (hdiv : ∀ s : ℝ, (X + s • (1 : M)).det ≠ 0) : d < 0 := by
  by_contra hn
  have hd : 0 ≤ d := le_of_not_gt hn
  have hs := Real.sq_sqrt hd
  have he : (X + Real.sqrt d • (1 : M)) * (X + (-Real.sqrt d) • (1 : M)) = 0 := by
    simp only [add_mul, mul_add, Matrix.mul_smul, Matrix.smul_mul, mul_one,
      one_mul, smul_smul, hX]
    rw [show -Real.sqrt d * Real.sqrt d = -d by nlinarith]
    module
  have hh := congrArg Matrix.det he
  rw [Matrix.det_mul, Matrix.det_zero] at hh
  exact (mul_ne_zero (hdiv _) (hdiv _)) hh

private theorem quadratic_normalize (X : M)
    (hq : ∃ t n : ℝ, X * X = t • X + n • (1 : M))
    (hdiv : ∀ s : ℝ, (X + s • (1 : M)).det ≠ 0) :
    ∃ x r : ℝ, ∃ U : M, 0 < r ∧ U * U = -(1 : M) ∧
      X = x • (1 : M) + r • U := by
  obtain ⟨t, n, hq⟩ := hq
  let x := t / 2
  let Y := X - x • (1 : M)
  have hY : Y * Y = (n + x*x) • (1 : M) := by
    dsimp [Y]
    simp only [sub_mul, mul_sub, Matrix.mul_smul, Matrix.smul_mul,
      mul_one, one_mul, smul_smul, hq]
    dsimp [x]
    module
  have hd := square_negative Y (n+x*x) hY (by
    intro s
    convert hdiv (s-x) using 1
    congr 1
    dsimp [Y]
    module)
  let r := Real.sqrt (-(n+x*x))
  have hr : 0 < r := Real.sqrt_pos.mpr (neg_pos.mpr hd)
  have hr0 : r ≠ 0 := ne_of_gt hr
  have hr2 : r*r = -(n+x*x) := by
    simpa [r, pow_two] using Real.sq_sqrt (le_of_lt (neg_pos.mpr hd))
  refine ⟨x, r, r⁻¹ • Y, hr, ?_, ?_⟩
  · simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul, hY]
    rw [show r⁻¹ * (r⁻¹ * (n+x*x)) = -1 by
      field_simp; nlinarith [hr2]]
    simp
  · simp only [smul_smul, mul_inv_cancel₀ hr0, one_smul]
    dsimp [Y]
    module

/-- A quaternion pair has the standard four-dimensional representation. -/
private theorem quaternion_pair_rank (U V : M)
    (hU : U * U = -1) (hV : V * V = -1)
    (hVU : V * U = -(U * V)) :
    HasRankLe (![1, U, V] : Tensor3 ℝ 4 4 3) 7 := by
  let K := U * V
  have hUK : U * K = -V := by
    dsimp [K]; rw [← mul_assoc, hU, neg_mul, one_mul]
  have hKU : K * U = V := by
    dsimp [K]; rw [mul_assoc, hVU, mul_neg, ← mul_assoc, hU, neg_mul, one_mul, neg_neg]
  have hVK : V * K = U := by
    dsimp [K]; rw [← mul_assoc, hVU, neg_mul, mul_assoc, hV, mul_neg, mul_one, neg_neg]
  have hKV : K * V = -U := by
    dsimp [K]; rw [mul_assoc, hV, mul_neg, mul_one]
  have hK : K * K = -1 := by
    change (U*V)*K = -1
    rw [mul_assoc, hVK, hU]
  have hnorm (a b c d : ℝ) :
      (a • (1 : M) - b • U - c • V - d • K) *
      (a • (1 : M) + b • U + c • V + d • K) =
        (a*a+b*b+c*c+d*d) • (1 : M) := by
    simp only [sub_mul, mul_add, Matrix.smul_mul, Matrix.mul_smul,
      one_mul, mul_one, smul_smul, hU, hV, hVU, hUK, hKU, hVK, hKV, hK,
      smul_neg]
    module
  let v : Fin 4 → ℝ := e 0
  let F : M := fun i j => (![v, U *ᵥ v, V *ᵥ v, K *ᵥ v] : Fin 4 → Fin 4 → ℝ) j i
  have hF : IsUnit F := by
    apply Matrix.linearIndependent_col_iff_isUnit.mp
    apply Fintype.linearIndependent_iff.mpr
    intro c hc j
    change (∑ j : Fin 4, c j • (![v, U *ᵥ v, V *ᵥ v, K *ᵥ v] : Fin 4 → _) j) = 0 at hc
    have hz : (c 0 • (1 : M) + c 1 • U + c 2 • V + c 3 • K) *ᵥ v = 0 := by
      simpa [Fin.sum_univ_four, Matrix.add_mulVec, Matrix.smul_mulVec,
        Matrix.one_mulVec] using hc
    have hn := congrArg (fun x =>
      (c 0 • (1 : M) - c 1 • U - c 2 • V - c 3 • K) *ᵥ x) hz
    rw [Matrix.mulVec_mulVec, hnorm] at hn
    have he := congrFun hn 0
    simp [Matrix.smul_mulVec, v, e] at he
    have h₀ : c 0 * c 0 = 0 := by nlinarith [sq_nonneg (c 1), sq_nonneg (c 2), sq_nonneg (c 3)]
    have h₁ : c 1 * c 1 = 0 := by nlinarith [sq_nonneg (c 0), sq_nonneg (c 2), sq_nonneg (c 3)]
    have h₂ : c 2 * c 2 = 0 := by nlinarith [sq_nonneg (c 0), sq_nonneg (c 1), sq_nonneg (c 3)]
    have h₃ : c 3 * c 3 = 0 := by nlinarith [sq_nonneg (c 0), sq_nonneg (c 1), sq_nonneg (c 2)]
    fin_cases j
    · exact mul_self_eq_zero.mp h₀
    · exact mul_self_eq_zero.mp h₁
    · exact mul_self_eq_zero.mp h₂
    · exact mul_self_eq_zero.mp h₃
  have hUF : U * F = F * L (e 1) := by
    ext i j
    change (U *ᵥ (![v, U *ᵥ v, V *ᵥ v, K *ᵥ v] : Fin 4 → _) j) i = _
    simp only [Matrix.mul_apply]
    fin_cases j <;> simp [F, L, e, Fin.sum_univ_four,
      Matrix.mulVec_mulVec, hU, hUK, Matrix.neg_mulVec, Matrix.one_mulVec, K]
  have hVF : V * F = F * L (e 2) := by
    ext i j
    change (V *ᵥ (![v, U *ᵥ v, V *ᵥ v, K *ᵥ v] : Fin 4 → _) j) i = _
    simp only [Matrix.mul_apply]
    fin_cases j <;> simp [F, L, e, Fin.sum_univ_four,
      Matrix.mulVec_mulVec, hVU, hV, hVK, K, Matrix.neg_mulVec, Matrix.one_mulVec]
  have hr := hasRankLe_mul_right F⁻¹
    (hasRankLe_mul_left F quaternion_triple_hasRankLe_seven)
  have hdet := (Matrix.isUnit_iff_isUnit_det F).mp hF
  convert hr using 1
  funext k
  fin_cases k
  · have he : L (e 0) = (1 : M) := by
      ext i j; fin_cases i <;> fin_cases j <;> norm_num [L, e]
    change 1 = F * L (e 0) * F⁻¹
    rw [he, mul_one, Matrix.mul_nonsing_inv F hdet]
  · change U = (F * L (e 1)) * F⁻¹
    rw [← hUF, Matrix.mul_assoc, Matrix.mul_nonsing_inv F hdet, mul_one]
  · change V = (F * L (e 2)) * F⁻¹
    rw [← hVF, Matrix.mul_assoc, Matrix.mul_nonsing_inv F hdet, mul_one]

private theorem division_affine (A B U V : M) (x y r s : ℝ)
    (hr : r ≠ 0) (hs : s ≠ 0)
    (hA : A = x • (1 : M) + r • U) (hB : B = y • (1 : M) + s • V)
    (hd : IsDivision443 (![1, A, B] : Tensor3 ℝ 4 4 3)) :
    IsDivision443 (![1, U, V] : Tensor3 ℝ 4 4 3) := by
  intro c hc
  let d : Fin 3 → ℝ := ![c 0 - c 1 / r * x - c 2 / s * y, c 1 / r, c 2 / s]
  have hd0 : d ≠ 0 := by
    intro hz
    have h₁ : c 1 = 0 := by simpa [d, hr] using congrFun hz 1
    have h₂ : c 2 = 0 := by simpa [d, hs] using congrFun hz 2
    have h₀ : c 0 = 0 := by simpa [d, h₁, h₂] using congrFun hz 0
    apply hc
    ext i
    fin_cases i <;> assumption
  have he : (∑ k, d k • (![1, A, B] : Tensor3 ℝ 4 4 3) k) =
      ∑ k, c k • (![1, U, V] : Tensor3 ℝ 4 4 3) k := by
    simp only [Fin.sum_univ_three]
    change (c 0-c 1/r*x-c 2/s*y) • (1 : M) + (c 1/r) • A + (c 2/s) • B =
      c 0 • (1 : M) + c 1 • U + c 2 • V
    rw [hA,hB]
    simp only [smul_add, smul_smul]
    rw [show c 1 / r * r = c 1 by field_simp,
      show c 2 / s * s = c 2 by field_simp]
    module
  simpa only [he] using hd d hd0

private theorem quadratic_pair_rank (U V : M)
    (hU : U * U = -1) (hV : V * V = -1)
    (hd : IsDivision443 (![1, U, V] : Tensor3 ℝ 4 4 3))
    (hq : ∃ t n : ℝ, (U+V)*(U+V) = t • (U+V) + n • (1 : M)) :
    HasRankLe (![1, U, V] : Tensor3 ℝ 4 4 3) 7 := by
  obtain ⟨t, n, hq⟩ := hq
  have hanti : U*V+V*U = t • U + t • V + (n+2) • (1 : M) := by
    simp only [add_mul, mul_add, hU, hV, smul_add] at hq
    ext i j
    have hh := congrFun (congrFun hq i) j
    simp only [Matrix.add_apply, Matrix.neg_apply, Matrix.smul_apply, smul_eq_mul] at hh ⊢
    linear_combination hh
  have hnc : U*V ≠ V*U := by
    intro he
    have hz : (U+V)*(U-V) = 0 := by noncomm_ring [hU, hV, he]
    have h₁ := hd (![0,1,1]) (by intro h; have := congrFun h 1; norm_num at this)
    have h₂ := hd (![0,1,-1]) (by intro h; have := congrFun h 1; norm_num at this)
    simp [Fin.sum_univ_three] at h₁ h₂
    have hh := congrArg Matrix.det hz
    rw [Matrix.det_mul, Matrix.det_zero] at hh
    exact mul_ne_zero h₁ (by simpa [sub_eq_add_neg] using h₂) hh
  have ht : t = 0 := by
    have he : U*(U*V+V*U) = (U*V+V*U)*U := by
      simp only [mul_add, add_mul, ← mul_assoc, hU, neg_mul, one_mul]
      simp only [mul_assoc, hU, mul_neg, mul_one]
      abel
    rw [hanti] at he
    simp only [mul_add, add_mul, Matrix.mul_smul, Matrix.smul_mul,
      mul_one, one_mul] at he
    have hz : t • (U*V-V*U) = 0 := by
      ext i j
      have hh := congrFun (congrFun he i) j
      simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul,
        Matrix.zero_apply] at hh ⊢
      linear_combination hh
    exact (smul_eq_zero.mp hz).resolve_right (sub_ne_zero.mpr hnc)
  simp only [ht, zero_smul, zero_add] at hanti
  let d := n+2
  let c := d/2
  let W := V+c • U
  have hW : W*W = (c*d-c*c-1) • (1 : M) := by
    dsimp [W]
    simp only [add_mul, mul_add, Matrix.mul_smul, Matrix.smul_mul, smul_smul,
      hU, hV, smul_neg]
    have hh : c • (U*V+V*U) = (c*d) • (1 : M) := by
      rw [hanti, smul_smul]
    simp only [smul_add] at hh
    ext i j
    have he := congrFun (congrFun hh i) j
    simp only [Matrix.add_apply, Matrix.neg_apply, Matrix.smul_apply,
      smul_eq_mul] at he ⊢
    linear_combination he
  have hWd : ∀ z : ℝ, (W+z • (1 : M)).det ≠ 0 := by
    intro z
    have hh := hd (![z,c,1]) (by intro h; have := congrFun h 2; norm_num at this)
    convert hh using 1
    congr 1
    simp [Fin.sum_univ_three, W]
    module
  have hneg := square_negative W _ hW hWd
  let r := Real.sqrt (-(c*d-c*c-1))
  have hr : 0 < r := Real.sqrt_pos.mpr (neg_pos.mpr hneg)
  have hr0 : r ≠ 0 := ne_of_gt hr
  have hr2 : r*r = -(c*d-c*c-1) := by
    simpa [r, pow_two] using Real.sq_sqrt (le_of_lt (neg_pos.mpr hneg))
  let J := r⁻¹ • W
  have hJ : J*J = -1 := by
    simp only [J, Matrix.smul_mul, Matrix.mul_smul, smul_smul, hW]
    rw [show r⁻¹ * (r⁻¹ * (c*d-c*c-1)) = -1 by field_simp; nlinarith [hr2]]
    simp
  have hUJ : J*U = -(U*J) := by
    have hh : W*U + U*W = 0 := by
      simp only [W, add_mul, mul_add, Matrix.smul_mul, Matrix.mul_smul, hU, smul_neg]
      have hc : 2*c = d := by dsimp [c]; ring
      ext i j
      have he := congrFun (congrFun hanti i) j
      simp only [Matrix.add_apply, Matrix.neg_apply, Matrix.smul_apply, smul_eq_mul,
        Matrix.zero_apply] at he ⊢
      dsimp [c, d] at *
      linear_combination he
    simp only [J, Matrix.smul_mul, Matrix.mul_smul]
    rw [show W*U = -(U*W) from eq_neg_of_add_eq_zero_left hh, smul_neg]
  have hrW : r • J = W := by simp [J, smul_smul, hr0]
  have hv : V = (-c) • U + r • J := by rw [hrW]; dsimp [W]; module
  have hh := hasRankLe_slice_map (!![1,0,0; 0,1,0; 0,-c,r] : Matrix (Fin 3) (Fin 3) ℝ)
    (quaternion_pair_rank U J hU hJ hUJ)
  convert hh using 1
  funext k
  fin_cases k <;> simp [Fin.sum_univ_three, hv]

private theorem quadratic_of_derogatory (X : M)
    (hdeg : (minpoly ℝ X).natDegree < 4)
    (hdiv : ∀ z : ℝ, (X+z • (1 : M)).det ≠ 0) :
    ∃ t n : ℝ, X*X = t • X + n • (1 : M) := by
  have hi := Matrix.isIntegral X
  have hp := minpoly.ne_zero hi
  have hroot : ∀ z : ℝ, ¬ (minpoly ℝ X).IsRoot z := by
    intro z hz
    obtain ⟨q, hq⟩ := Polynomial.dvd_iff_isRoot.mpr hz
    have hq0 : q ≠ 0 := by intro hh; simp [hh] at hq; exact hp hq
    have hu : IsUnit (Polynomial.aeval X (Polynomial.X-Polynomial.C z)) := by
      apply (Matrix.isUnit_iff_isUnit_det _).mpr
      apply isUnit_iff_ne_zero.mpr
      simpa [Algebra.algebraMap_eq_smul_one, sub_eq_add_neg] using hdiv (-z)
    have he := minpoly.aeval ℝ X
    rw [hq, map_mul] at he
    have hqe := hu.mul_right_eq_zero.mp he
    have hle := Polynomial.natDegree_le_of_dvd (minpoly.dvd ℝ X hqe) hq0
    have hnd := congrArg Polynomial.natDegree hq
    rw [Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero z) hq0,
      Polynomial.natDegree_X_sub_C] at hnd
    omega
  have hpos := minpoly.natDegree_pos hi
  have htwo : (minpoly ℝ X).natDegree = 2 := by
    have hn : ¬ Odd (minpoly ℝ X).natDegree := by
      intro hh
      obtain ⟨z,hz⟩ := IsRealClosed.exists_isRoot_of_odd_natDegree hh
      exact hroot z hz
    have hcases : (minpoly ℝ X).natDegree = 1 ∨ (minpoly ℝ X).natDegree = 2 ∨
        (minpoly ℝ X).natDegree = 3 := by omega
    rcases hcases with h | h | h
    · norm_num [h] at hn
    · exact h
    · norm_num [h] at hn
  have hm := minpoly.monic hi
  have hc : (minpoly ℝ X).coeff 2 = 1 := by
    simpa only [htwo] using hm.coeff_natDegree
  have he := minpoly.aeval ℝ X
  conv_lhs at he => rw [(minpoly ℝ X).as_sum_range_C_mul_X_pow, htwo]
  simp only [map_add, map_mul, map_pow, Polynomial.aeval_C, Polynomial.aeval_X,
    Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero, pow_one,
    hc, map_one, one_mul, mul_one] at he
  refine ⟨-(minpoly ℝ X).coeff 1, -(minpoly ℝ X).coeff 0, ?_⟩
  rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one] at he
  simp only [Matrix.smul_mul, one_mul, pow_two] at he
  ext i j
  have hh := congrFun (congrFun he i) j
  simp only [Matrix.add_apply, Matrix.zero_apply, Matrix.smul_apply, smul_eq_mul] at hh ⊢
  linear_combination hh

end AllDerogatory

open AllDerogatory

/-- Classification of a normalized quadratic division three-space. -/
public theorem division_443_hasRankLe_seven_of_quadratic (A B : M)
    (hdiv : IsDivision443 (![1, A, B] : Tensor3 ℝ 4 4 3))
    (hderog : Quadratic443 A B) :
    HasRankLe (![1, A, B] : Tensor3 ℝ 4 4 3) 7 := by
  have hAd : ∀ z : ℝ, (A+z • (1 : M)).det ≠ 0 := by
    intro z
    simpa [Fin.sum_univ_three, add_comm] using
      hdiv (![z,1,0]) (by intro h; have := congrFun h 1; norm_num at this)
  have hBd : ∀ z : ℝ, (B+z • (1 : M)).det ≠ 0 := by
    intro z
    simpa [Fin.sum_univ_three, add_comm] using
      hdiv (![z,0,1]) (by intro h; have := congrFun h 2; norm_num at this)
  obtain ⟨x,r,U,hr,hU,hA⟩ := quadratic_normalize A
    (by simpa using hderog 0 1 0) hAd
  obtain ⟨y,s,V,hs,hV,hB⟩ := quadratic_normalize B
    (by simpa using hderog 0 0 1) hBd
  have hr0 := ne_of_gt hr
  have hs0 := ne_of_gt hs
  have hd := division_affine A B U V x y r s hr0 hs0 hA hB hdiv
  have he : (-x/r-y/s) • (1 : M) + (1/r) • A + (1/s) • B = U+V := by
    rw [hA,hB]
    simp only [smul_add, smul_smul]
    rw [show 1/r*r = 1 by field_simp, show 1/s*s = 1 by field_simp]
    simp only [one_smul]
    module
  have hq : ∃ t n : ℝ, (U+V)*(U+V) = t • (U+V) + n • (1 : M) := by
    simpa only [he] using hderog (-x/r-y/s) (1/r) (1/s)
  have hh := hasRankLe_slice_map
    (!![1,0,0; x,r,0; y,0,s] : Matrix (Fin 3) (Fin 3) ℝ)
    (quadratic_pair_rank U V hU hV hd hq)
  convert hh using 1
  funext k
  fin_cases k <;> simp [Fin.sum_univ_three, hA, hB]

/-- All members of the normalized space have minimal polynomial degree below four. -/
public def AllDerogatory443 (A B : M) : Prop :=
  ∀ a b c : ℝ, (minpoly ℝ (a • (1 : M) + b • A + c • B)).natDegree < 4

/-- An all-derogatory real division three-space has real tensor rank at most seven. -/
public theorem allDerogatory_division_443_hasRankLe_seven (A B : M)
    (hdiv : IsDivision443 (![1, A, B] : Tensor3 ℝ 4 4 3))
    (hderog : AllDerogatory443 A B) :
    HasRankLe (![1, A, B] : Tensor3 ℝ 4 4 3) 7 := by
  apply division_443_hasRankLe_seven_of_quadratic A B hdiv
  intro a b c
  by_cases hbc : b = 0 ∧ c = 0
  · refine ⟨a, 0, ?_⟩
    simp [hbc.1, hbc.2, smul_smul]
  · apply quadratic_of_derogatory _ (hderog a b c)
    intro z
    have hn : (![a+z,b,c] : Fin 3 → ℝ) ≠ 0 := by
      intro hz
      exact hbc ⟨by simpa using congrFun hz 1, by simpa using congrFun hz 2⟩
    have he : (∑ k, (![a+z,b,c] : Fin 3 → ℝ) k •
        (![1,A,B] : Tensor3 ℝ 4 4 3) k) =
        (a • (1 : M) + b • A + c • B) + z • (1 : M) := by
      simp [Fin.sum_univ_three]
      module
    simpa only [he] using hdiv _ hn


end Maxrank444.Real
