module

public import Maxrank444.LowerBound.ExteriorAlgebra
public import Maxrank444.Foundations.TensorRank
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
namespace Maxrank444

/-- The exterior multiplication witness works in every characteristic. -/
theorem exists_444_not_hasRankLe_seven {K : Type*} [Field K] :
    ∃ T : Tensor3 K 4 4 4, ¬ HasRankLe T 7 :=
  ⟨exteriorTensor K, exteriorTensor_not_hasRankLe_seven⟩

/-- Delete the `P` slice of exterior multiplication. -/
def exteriorTriple (K : Type*) [Ring K] : Tensor3 K 4 4 3 :=
  fun k => exteriorTensor K (![0, 1, 3] k)

private def tripleU : Fin 7 → Fin 4 → ℤ :=
  ![![0, 1, -1, 0], ![1, -1, 1, 0], ![-1, 1, 0, 0], ![1, 0, 0, 0],
    ![0, 0, 1, 0], ![1, 0, 0, 0], ![0, 0, 0, 1]]
private def tripleV : Fin 7 → Fin 4 → ℤ :=
  ![![0, 0, 1, 1], ![0, 0, 1, 0], ![0, 1, 1, 0], ![0, 1, 0, 0],
    ![0, 0, 0, 1], ![1, 0, 0, 0], ![0, 0, 0, 1]]
private def tripleW : Fin 7 → Fin 3 → ℤ :=
  ![![0, 1, 0], ![1, 1, 0], ![1, 0, 0], ![1, 0, 1],
    ![0, 1, -1], ![1, 0, 0], ![1, 0, 0]]

private theorem triple_certificate : ∀ k i j,
    exteriorTriple ℤ k i j = ∑ l : Fin 7, tripleU l i * tripleV l j * tripleW l k := by
  intro k i j
  fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [exteriorTriple, exteriorTensor, exteriorTensorZ, tripleU, tripleV, tripleW,
      Fin.sum_univ_succ]

theorem exteriorTriple_hasRankLe_seven {K : Type*} [Field K] :
    HasRankLe (exteriorTriple K) 7 := by
  refine ⟨fun l i => (tripleU l i : K), fun l j => (tripleV l j : K),
    fun l k => (tripleW l k : K), ?_⟩
  intro k i j
  simpa only [exteriorTriple, exteriorTensor, Int.cast_id, Int.cast_sum, Int.cast_mul] using
    congrArg (fun z : ℤ => (z : K)) (triple_certificate k i j)

theorem exteriorTriple_not_hasRankLe_six {K : Type*} [Field K] :
    ¬ HasRankLe (exteriorTriple K) 6 := by
  rintro ⟨u, v, w, hw⟩
  apply exteriorTensor_not_hasRankLe_seven (K := K)
  refine ⟨Fin.lastCases (![1, 0, 0, 0]) u,
    Fin.lastCases (![0, 0, 0, 1]) v,
    Fin.lastCases (![0, 0, 1, 0]) (fun l => ![w l 0, w l 1, 0, w l 2]), ?_⟩
  intro k i j
  rw [Fin.sum_univ_castSucc]
  simp only [Fin.lastCases_last, Fin.lastCases_castSucc]
  fin_cases k
  · simpa [exteriorTriple] using hw 0 i j
  · simpa [exteriorTriple] using hw 1 i j
  · fin_cases i <;> fin_cases j <;> simp [exteriorTensor, exteriorTensorZ]
  · simpa [exteriorTriple] using hw 2 i j

/-- A sharp seven-term witness over every field. -/
theorem exists_443_exact_rank_seven {K : Type*} [Field K] :
    ∃ T : Tensor3 K 4 4 3, HasRankLe T 7 ∧ ¬ HasRankLe T 6 :=
  ⟨exteriorTriple K, exteriorTriple_hasRankLe_seven, exteriorTriple_not_hasRankLe_six⟩

end Maxrank444
