module

public import Maxrank444.Real.RealPencilRank5Complete
public import Maxrank444.Real.MaxRankReal443
public import Maxrank444.Real.M2CDivisionRank8
public import Maxrank444.UpperBound.MaxRank443
import Mathlib.Tactic

/-!
Real pencil bounds and quaternion restrictions. All statements in this module
have kernel checked proofs; no unproved classification premises are implicit.

Status: the full nondivision bound and the quaternion lower bound are not
established here. The rank-two exceptional reduction, minimum-rank-three
reduction, and five-term quaternion-pencil obstruction remain unfinished.
-/

@[expose] public section
namespace Maxrank444.Real
open Matrix

private theorem nonpositive_square_eigen_zero
    (D : Matrix (Fin 4) (Fin 4) ℝ) (lam a : ℝ)
    (hD : D * D = lam • 1) (hlam : lam ≤ 0)
    (v : Fin 4 → ℝ) (hv : v ≠ 0) (he : D *ᵥ v = a • v) :
    lam = 0 ∧ a = 0 := by
  have hs : lam • v = (a * a) • v := by
    calc
      lam • v = (D * D) *ᵥ v := by rw [hD, smul_mulVec, one_mulVec]
      _ = D *ᵥ (D *ᵥ v) := (mulVec_mulVec _ _ _).symm
      _ = (a * a) • v := by rw [he, mulVec_smul, he, smul_smul]
  have h := smul_left_injective ℝ hv hs
  constructor <;> nlinarith [sq_nonneg a]

/-- One rank-one correction escapes every exceptional quadratic type. -/
public theorem exists_nonexceptional_rankOne_correction
    (C : Matrix (Fin 4) (Fin 4) ℝ) :
    ∃ x y : Fin 4 → ℝ, ∃ t : ℝ,
      ¬ IsExceptionalMatrix (C + t • Matrix.of (fun i j => x i * y j)) := by
  classical
  by_cases hC : IsExceptionalMatrix C
  · obtain ⟨μ, lam, hD, htype⟩ := hC
    let D := C - μ • (1 : Matrix (Fin 4) (Fin 4) ℝ)
    have hlam : lam ≤ 0 := by rcases htype with h | ⟨h, _⟩ <;> linarith
    have hDz : D ≠ 0 := by
      intro hz
      rcases htype with h | ⟨_, hn⟩
      · have he : (D * D) 0 0 = lam := by
          simpa [D] using congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M 0 0) hD
        rw [hz, zero_mul] at he
        change 0 = lam at he
        linarith
      · apply hn
        refine ⟨0, 0, ?_⟩
        change D = _
        rw [hz]
        ext i j
        simp
    obtain ⟨i, j, hij⟩ : ∃ i j, D i j ≠ 0 := by
      by_contra h
      push Not at h
      exact hDz (by ext i j; exact h i j)
    let x : Fin 4 → ℝ := Pi.single j 1
    have hx : x ≠ 0 := by intro h; have := congrFun h j; simp [x] at this
    have hDx : D *ᵥ x ≠ 0 := by
      intro hz
      apply hij
      simpa [x, mulVec_single_one, Matrix.col_apply] using congrFun hz i
    by_contra h
    push Not at h
    obtain ⟨ν, _, _, hν⟩ := exceptional_rankOne_perturbation_eigen C x x hx hx
      ⟨μ, lam, hD, htype⟩ (h x x)
    have he : D *ᵥ x = (ν - μ) • x := by
      have hh : C *ᵥ x - ν • x = 0 := by
        simpa only [sub_mulVec, smul_mulVec, one_mulVec] using hν
      rw [sub_eq_zero] at hh
      simp only [D, sub_mulVec, smul_mulVec, one_mulVec, hh, sub_smul]
    have hz := (nonpositive_square_eigen_zero D lam (ν - μ) hD hlam x hx he).2
    exact hDx (by simpa [hz] using he)
  · exact ⟨0, 0, 0, by simpa using hC⟩

/-- The real exceptional types require at most one extra tensor term. -/
public theorem real_identity_pencil_rank_le_six
    (C : Matrix (Fin 4) (Fin 4) ℝ) :
    HasRankLe (![1, C] : Tensor3 ℝ 4 4 2) 6 := by
  obtain ⟨x, y, t, ht⟩ := exists_nonexceptional_rankOne_correction C
  have hp := real_regular_pencil_rank_le_five _ ht
  have hr := hasRankLe_rankOne x y (![0, -t] : Fin 2 → ℝ)
  convert hasRankLe_add hp hr using 1
  ext k i j
  fin_cases k <;> simp [rankOne]; ring

/-- Unconditional real four-by-four pencil bound, including both exceptions. -/
public theorem real_pencil_rank_le_six
    (A B : Matrix (Fin 4) (Fin 4) ℝ) :
    HasRankLe (![A, B] : Tensor3 ℝ 4 4 2) 6 := by
  classical
  by_cases hsing : ∀ s t : ℝ, (s • A + t • B).det = 0
  · exact hasRankLe_mono (real_singular_pencil_rank_le_five A B hsing) (by omega)
  push Not at hsing
  obtain ⟨s, t, hunit⟩ := hsing
  let G := s • A + t • B
  let H := (-t) • A + s • B
  have hG : IsUnit G.det := isUnit_iff_ne_zero.mpr hunit
  have hst : s * s + t * t ≠ 0 := by
    intro hz
    have hs : s = 0 := by nlinarith [sq_nonneg s, sq_nonneg t]
    have ht : t = 0 := by nlinarith [sq_nonneg s, sq_nonneg t]
    exact hunit (by simp [hs, ht])
  have hp : HasRankLe (![G, H] : Tensor3 ℝ 4 4 2) 6 := by
    have hh := hasRankLe_mul_left G (real_identity_pencil_rank_le_six (G⁻¹ * H))
    convert hh using 1
    funext k
    fin_cases k
    · simp
    · exact (G.mul_nonsing_inv_cancel_left H hG).symm
  let S : Matrix (Fin 2) (Fin 2) ℝ := (s * s + t * t)⁻¹ • !![s, -t; t, s]
  convert hasRankLe_slice_map S hp using 1
  ext k i j
  simp only [Fin.sum_univ_two]
  fin_cases k
  · change A i j = ((s*s+t*t)⁻¹*s)*(s*A i j+t*B i j) +
        ((s*s+t*t)⁻¹ * -t)*(-t*A i j+s*B i j)
    calc
      A i j = (s*s+t*t)*(s*s+t*t)⁻¹*A i j := by rw [mul_inv_cancel₀ hst, one_mul]
      _ = _ := by ring
  · change B i j = ((s*s+t*t)⁻¹*t)*(s*A i j+t*B i j) +
        ((s*s+t*t)⁻¹*s)*(-t*A i j+s*B i j)
    calc
      B i j = (s*s+t*t)*(s*s+t*t)⁻¹*B i j := by rw [mul_inv_cancel₀ hst, one_mul]
      _ = _ := by ring

/-- Tensor formulation of the unconditional pencil bound. -/
public theorem real_442_hasRankLe_six (T : Tensor3 ℝ 4 4 2) : HasRankLe T 6 := by
  convert real_pencil_rank_le_six (T 0) (T 1) using 1
  funext k
  fin_cases k <;> rfl

/-- The standard quaternion three-space, with slices `I`, `Lᵢ`, `Lⱼ`. -/
public def H3 : Tensor3 ℝ 4 4 3 := fun k => L (e k.castSucc)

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
public theorem hasRankLe_contract_omit_last {m n p q r : ℕ}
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
public theorem quaternion_triple_hasRankLe_seven : HasRankLe H3 7 := by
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

private theorem exists_basis_last_three (c : Fin 3 → ℝ) (hc : c ≠ 0) :
    ∃ b : Module.Basis (Fin 3) ℝ (Fin 3 → ℝ), b 2 = c := by
  classical
  have hs : LinearIndepOn ℝ id ({c} : Set (Fin 3 → ℝ)) :=
    (linearIndepOn_singleton_iff ℝ).mpr hc
  let b := Module.Basis.extend hs
  let f := b.indexEquiv (Pi.basisFun ℝ (Fin 3))
  let j : hs.extend (Set.subset_univ _) :=
    ⟨c, hs.subset_extend (Set.subset_univ _) (Set.mem_singleton c)⟩
  refine ⟨(b.reindex f).reindex (Equiv.swap (f j) 2), ?_⟩
  simp only [Module.Basis.reindex_apply, Equiv.symm_swap, Equiv.swap_apply_right,
    Equiv.symm_apply_apply]
  exact Module.Basis.extend_apply_self hs j

private theorem rank_of_slice_basis (T : Tensor3 ℝ 4 4 3)
    (b : Module.Basis (Fin 3) ℝ (Fin 3 → ℝ)) {r : ℕ}
    (hr : HasRankLe (fun k => ∑ l, b k l • T l) r) : HasRankLe T r := by
  let F := Fintype.linearCombination ℝ T
  have hrec (k : Fin 3) : T k = ∑ l, b.repr (Pi.single k 1) l • F (b l) := by
    calc
      T k = F (Pi.single k 1) := by simp [F]
      _ = F (∑ l, b.repr (Pi.single k 1) l • b l) :=
        congrArg F (b.sum_repr (Pi.single k 1)).symm
      _ = _ := by simp only [map_sum, map_smul]
  have hh := hasRankLe_slice_map (fun k l => b.repr (Pi.single k 1) l) hr
  convert hh using 1
  funext k
  exact hrec k

/-- Any nonzero contraction of matrix rank at most one gives seven terms. -/
public theorem real_443_hasRankLe_seven_of_rankOne_combination
    (T : Tensor3 ℝ 4 4 3) (c : Fin 3 → ℝ) (hc : c ≠ 0)
    (hr : (∑ k, c k • T k).rank ≤ 1) : HasRankLe T 7 := by
  obtain ⟨b, hb⟩ := exists_basis_last_three c hc
  apply rank_of_slice_basis T b
  apply rank_le_seven_of_rankOne_slice_and_pencil
  · simpa only [hb] using hr
  · exact real_pencil_rank_le_six _ _

/-- A zero contraction reduces the tensor to a pencil. -/
public theorem real_443_hasRankLe_six_of_zero_combination
    (T : Tensor3 ℝ 4 4 3) (c : Fin 3 → ℝ) (hc : c ≠ 0)
    (hz : ∑ k, c k • T k = 0) : HasRankLe T 6 := by
  obtain ⟨b, hb⟩ := exists_basis_last_three c hc
  apply rank_of_slice_basis T b
  let S : Tensor3 ℝ 4 4 3 := fun k => ∑ l, b k l • T l
  have hlast : S (Fin.last 2) = 0 := by
    change (∑ l, b 2 l • T l) = 0
    rw [hb]
    exact hz
  have hp := real_442_hasRankLe_six (fun k : Fin 2 => S k.castSucc)
  have hh := hasRankLe_of_last_slice S hp
  simpa only [hlast, Matrix.rank_zero, add_zero] using hh

/-- Dependent real slices have rank at most six. -/
public theorem real_443_hasRankLe_six_of_dependent
    (T : Tensor3 ℝ 4 4 3) (hT : ¬ LinearIndependent ℝ T) : HasRankLe T 6 := by
  classical
  have hex : ∃ c : Fin 3 → ℝ, c ≠ 0 ∧ ∑ k, c k • T k = 0 := by
    by_contra h
    push Not at h
    apply hT
    apply Fintype.linearIndependent_iff.mpr
    intro c hc i
    have hz : c = 0 := by
      by_contra hn
      exact h c hn hc
    exact congrFun hz i
  obtain ⟨c, hc, hz⟩ := hex
  exact real_443_hasRankLe_six_of_zero_combination T c hc hz

/-- Two equal real rotation blocks, defined over an arbitrary coefficient ring. -/
public def J4 (K : Type*) [CommRing K] : Matrix (Fin 4) (Fin 4) K :=
  !![0, -1, 0, 0; 1, 0, 0, 0; 0, 0, 0, -1; 0, 0, 1, 0]

set_option maxHeartbeats 2000000 in
/-- A rank-one correction retains the irreducible quadratic factor. The identity
also holds over the complex numbers, where it can be evaluated at `i`. -/
public theorem complex_structure_rankOne_det {K : Type*} [CommRing K]
    (s : K) (u v : Fin 4 → K) :
    (s • 1 - (J4 K - vecMulVec u v)).det =
      (s ^ 2 + 1) * (s ^ 2 + 1 + v ⬝ᵥ ((s • 1 + J4 K) *ᵥ u)) := by
  rw [Matrix.det_succ_row_zero]
  norm_num [J4, Matrix.one_apply, Fin.sum_univ_four, Matrix.det_fin_three, Matrix.submatrix,
    Fin.succAbove, Matrix.mulVec, dotProduct, vecMulVec, vecHead, vecTail]
  ring

/-- Every rank-one correction still has the complex eigenvalue `i`. -/
public theorem complex_structure_rankOne_det_at_I (u v : Fin 4 → ℂ) :
    (Complex.I • 1 - (J4 ℂ - vecMulVec u v)).det = 0 := by
  rw [complex_structure_rankOne_det]
  simp


end Maxrank444.Real
