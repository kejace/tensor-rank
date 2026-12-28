module

public import Maxrank444.Foundations.TensorRank
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Maxrank444.UpperBound.MaxRank443
import Mathlib.Tactic

/-!
# Real 443 assembly and S1 reductions

The reductions in this file are proved, but the universal seven-term premise is
not discharged. In particular this file does not declare either requested
unconditional main theorem. A conditional reduction must not be confused with
an unconditional rank bound.
-/

@[expose] public section

namespace Maxrank444.Real

open Matrix

/-- Division means that every nonzero coefficient vector gives an invertible
slice combination. This definition also records independence of the slices. -/
def IsDivision443 (T : Tensor3 ℝ 4 4 3) : Prop :=
  ∀ c : Fin 3 → ℝ, c ≠ 0 → (∑ k, c k • T k).det ≠ 0

/-- Exact assembly separates division and nondivision inputs explicitly. -/
theorem maxrank_real_443_eq_seven_of_bounds
    (hdivision : ∀ T : Tensor3 ℝ 4 4 3, IsDivision443 T → HasRankLe T 7)
    (hnondivision : ∀ T : Tensor3 ℝ 4 4 3, ¬ IsDivision443 T → HasRankLe T 7)
    (hlower : ∃ T : Tensor3 ℝ 4 4 3, ¬ HasRankLe T 6) :
    ExactMaxRank ℝ 4 4 3 7 := by
  refine ⟨fun T => ?_, hlower⟩
  by_cases hT : IsDivision443 T
  · exact hdivision T hT
  · exact hnondivision T hT

/-- S1 for any frontal outer-product slice, conditional on the 443 upper bound. -/
theorem rank_le_eight_of_rankOne_slice_of_bound
    (hmax : MaxRankLe ℝ 4 4 3 7) (T : Tensor3 ℝ 4 4 4)
    (k : Fin 4) (u v : Fin 4 → ℝ)
    (hT : T k = Matrix.of (fun i j => u i * v j)) : HasRankLe T 8 :=
  hasRankLe_of_rankOne_slice_of_maxRankLe hmax T k u v hT

/-- S1 stated with ordinary matrix rank, including zero slices. -/
theorem rank_le_eight_of_slice_rank_le_one_of_bound
    (hmax : MaxRankLe ℝ 4 4 3 7) (T : Tensor3 ℝ 4 4 4)
    (k : Fin 4) (hk : (T k).rank ≤ 1) : HasRankLe T 8 := by
  obtain ⟨u, v, huv⟩ := exists_outerProduct_of_matrix_rank_le_one (T k) hk
  exact rank_le_eight_of_rankOne_slice_of_bound hmax T k u v huv

/-- The row mode has the same S1 implication. -/
theorem rank_le_eight_of_modeA_slice_of_bound
    (hmax : MaxRankLe ℝ 4 4 3 7) (T : Tensor3 ℝ 4 4 4)
    (k : Fin 4) (hk : (modeA T k).rank ≤ 1) : HasRankLe T 8 := by
  have hh := hasRankLe_modeA
    (rank_le_eight_of_slice_rank_le_one_of_bound hmax (modeA T) k hk)
  have hh' := hasRankLe_modeA hh
  exact hh'

/-- The column mode has the same S1 implication. -/
theorem rank_le_eight_of_modeB_slice_of_bound
    (hmax : MaxRankLe ℝ 4 4 3 7) (T : Tensor3 ℝ 4 4 4)
    (k : Fin 4) (hk : (modeB T k).rank ≤ 1) : HasRankLe T 8 := by
  exact hasRankLe_modeB
    (rank_le_eight_of_slice_rank_le_one_of_bound hmax (modeB T) k hk)

private theorem exists_basis_last (c : Fin 4 → ℝ) (hc : c ≠ 0) :
    ∃ b : Module.Basis (Fin 4) ℝ (Fin 4 → ℝ), b 3 = c := by
  classical
  have hs : LinearIndepOn ℝ id ({c} : Set (Fin 4 → ℝ)) :=
    (linearIndepOn_singleton_iff ℝ).mpr hc
  let b := Module.Basis.extend hs
  let e := b.indexEquiv (Pi.basisFun ℝ (Fin 4))
  let j : hs.extend (Set.subset_univ _) :=
    ⟨c, hs.subset_extend (Set.subset_univ _) (Set.mem_singleton c)⟩
  refine ⟨(b.reindex e).reindex (Equiv.swap (e j) 3), ?_⟩
  simp only [Module.Basis.reindex_apply, Equiv.symm_swap, Equiv.swap_apply_right,
    Equiv.symm_apply_apply]
  exact Module.Basis.extend_apply_self hs j

/-- A nonzero contraction can be used as the removed slice. Thus the S1
reduction concerns a slice space, rather than only the displayed slices. -/
theorem rank_le_eight_of_rankOne_combination_of_bound
    (hmax : MaxRankLe ℝ 4 4 3 7) (T : Tensor3 ℝ 4 4 4)
    (c : Fin 4 → ℝ) (hc : c ≠ 0) (hk : (∑ k, c k • T k).rank ≤ 1) :
    HasRankLe T 8 := by
  classical
  obtain ⟨b, hb⟩ := exists_basis_last c hc
  let F := Fintype.linearCombination ℝ T
  let S : Tensor3 ℝ 4 4 4 := fun k => F (b k)
  have hS : HasRankLe S 8 := by
    apply rank_le_eight_of_slice_rank_le_one_of_bound hmax S 3
    simpa only [S, hb, F, Fintype.linearCombination_apply] using hk
  have hrec (k : Fin 4) : T k = ∑ l, b.repr (Pi.single k 1) l • S l := by
    calc
      T k = F (Pi.single k 1) := by simp [F]
      _ = F (∑ l, b.repr (Pi.single k 1) l • b l) :=
        congrArg F (b.sum_repr (Pi.single k 1)).symm
      _ = _ := by simp only [map_sum, map_smul, S]
  convert hasRankLe_slice_map (fun k l => b.repr (Pi.single k 1) l) hS using 1
  funext k
  exact hrec k

/-- The contraction form of S1 in the row mode. -/
theorem rank_le_eight_of_modeA_combination_of_bound
    (hmax : MaxRankLe ℝ 4 4 3 7) (T : Tensor3 ℝ 4 4 4)
    (c : Fin 4 → ℝ) (hc : c ≠ 0) (hk : (∑ k, c k • modeA T k).rank ≤ 1) :
    HasRankLe T 8 := by
  exact hasRankLe_modeA (hasRankLe_modeA
    (rank_le_eight_of_rankOne_combination_of_bound hmax (modeA T) c hc hk))

/-- The contraction form of S1 in the column mode. -/
theorem rank_le_eight_of_modeB_combination_of_bound
    (hmax : MaxRankLe ℝ 4 4 3 7) (T : Tensor3 ℝ 4 4 4)
    (c : Fin 4 → ℝ) (hc : c ≠ 0) (hk : (∑ k, c k • modeB T k).rank ≤ 1) :
    HasRankLe T 8 := by
  exact hasRankLe_modeB
    (rank_le_eight_of_rankOne_combination_of_bound hmax (modeB T) c hc hk)

/-- A concrete nondivision branch: a rank-two slice and a five-term
complementary pencil give seven terms over the reals. -/
theorem rank_le_seven_of_lowrank_slice_and_pencil
    (T : Tensor3 ℝ 4 4 3) (hT : (T 2).rank ≤ 2)
    (hp : HasRankLe (![T 0, T 1] : Tensor3 ℝ 4 4 2) 5) : HasRankLe T 7 := by
  have hrest : HasRankLe (fun k : Fin 2 => T k.castSucc) 5 := by
    convert hp using 1
    funext k
    fin_cases k <;> rfl
  exact hasRankLe_mono (hasRankLe_of_last_slice T hrest) (by
    rw [show (Fin.last 2 : Fin 3) = 2 from rfl]
    omega)

/-- A rank-one slice needs only the six-term complementary-pencil bound. -/
theorem rank_le_seven_of_rankOne_slice_and_pencil
    (T : Tensor3 ℝ 4 4 3) (hT : (T 2).rank ≤ 1)
    (hp : HasRankLe (![T 0, T 1] : Tensor3 ℝ 4 4 2) 6) : HasRankLe T 7 := by
  have hrest : HasRankLe (fun k : Fin 2 => T k.castSucc) 6 := by
    convert hp using 1
    funext k
    fin_cases k <;> rfl
  exact hasRankLe_mono (hasRankLe_of_last_slice T hrest) (by
    rw [show (Fin.last 2 : Fin 3) = 2 from rfl]
    omega)

/-- Division automatically excludes dependent slices. -/
theorem IsDivision443.linearIndependent {T : Tensor3 ℝ 4 4 3}
    (hT : IsDivision443 T) : LinearIndependent ℝ T := by
  apply Fintype.linearIndependent_iff.mpr
  intro c hc i
  have hz : c = 0 := by
    by_contra hne
    have hd := hT c hne
    rw [hc] at hd
    exact hd (by simp)
  exact congrFun hz i

/-- Failure of division provides an actual nonzero coefficient vector,
including the case of dependent slices with a zero matrix combination. -/
theorem singular_combination_of_not_division {T : Tensor3 ℝ 4 4 3}
    (hT : ¬ IsDivision443 T) :
    ∃ c : Fin 3 → ℝ, c ≠ 0 ∧ (∑ k, c k • T k).det = 0 := by
  unfold IsDivision443 at hT
  push Not at hT
  exact hT

/-- S1 in any of the three modes, with a nonzero contraction parameter. The
universal 443 premise is explicit in the statement. -/
theorem rank_le_eight_of_rankOne_any_mode_of_bound
    (hmax : MaxRankLe ℝ 4 4 3 7) (T : Tensor3 ℝ 4 4 4)
    (hS1 : (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (∑ k, c k • T k).rank = 1) ∨
      (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (∑ k, c k • modeA T k).rank = 1) ∨
      (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (∑ k, c k • modeB T k).rank = 1)) :
    HasRankLe T 8 := by
  rcases hS1 with ⟨c, hc, hr⟩ | ⟨c, hc, hr⟩ | ⟨c, hc, hr⟩
  · exact rank_le_eight_of_rankOne_combination_of_bound hmax T c hc hr.le
  · exact rank_le_eight_of_modeA_combination_of_bound hmax T c hc hr.le
  · exact rank_le_eight_of_modeB_combination_of_bound hmax T c hc hr.le

/-- An exact maximum theorem supplies the upper-bound premise to the S1
reduction without using its lower-bound witness. -/
theorem rank_le_eight_of_rankOne_slice_of_exact_bound
    (hmax : ExactMaxRank ℝ 4 4 3 7) (T : Tensor3 ℝ 4 4 4)
    (c : Fin 4 → ℝ) (hc : c ≠ 0) (hr : (∑ k, c k • T k).rank = 1) :
    HasRankLe T 8 :=
  rank_le_eight_of_rankOne_combination_of_bound hmax.1 T c hc hr.le

/-- A real pencil has a nonzero parameter killing any specified coefficient
functional. This is the coefficient choice in the audited pencil-elimination fix. -/
theorem exists_pencil_coefficient_zero (a b : ℝ) :
    ∃ s t : ℝ, (s ≠ 0 ∨ t ≠ 0) ∧ s*a+t*b = 0 := by
  by_cases ha : a = 0
  · exact ⟨1, 0, Or.inl one_ne_zero, by simp [ha]⟩
  · exact ⟨-b, a, Or.inr ha, by ring⟩

/-- Eliminating the fifth term in a division pencil leaves an invertible
combination of four terms. The choice of combination precedes normalization,
so the omitted coefficient really is zero, as required by Neon's correction. -/
theorem division_pencil_eliminate_fifth_term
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


end Maxrank444.Real
