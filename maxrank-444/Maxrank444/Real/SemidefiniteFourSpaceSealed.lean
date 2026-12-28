module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
import Maxrank444.Real.SemidefinitePfaffianBoxComplete
import Maxrank444.Real.ERNormalizedClassificationComplete
import Maxrank444.Real.SemidefiniteNonERClosure
import Maxrank444.Real.SemidefiniteDoublePointComplete
import Maxrank444.Real.SemidefiniteTwoConeComplete

noncomputable section
namespace Maxrank444.Real

private theorem rank_back (T : Tensor3 ℝ 4 4 4)
    (L : Matrix (Fin 4) (Fin 4) ℝ) (hL : L.det ≠ 0)
    (h : HasRankLe (fun k => L * T k) 8) : HasRankLe T 8 := by
  convert hasRankLe_mul_left L⁻¹ h using 1
  funext k
  simp [← Matrix.mul_assoc, Matrix.nonsing_inv_mul L (isUnit_iff_ne_zero.mpr hL)]

/-- Every semidefinite real four-space has tensor rank at most eight. -/
public theorem semidefinite_fourSpace_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (hS : IsSemidefiniteDet T) : HasRankLe T 8 := by
  classical
  rcases semidefinite_fourSpace_dispatch T hS with
    h8 | ⟨L, hL, h1, hbox⟩ | ⟨L, hL, hw, hdeg, hER⟩ | ⟨L, hL, hnon, _, _⟩
  · exact h8
  · apply rank_back T L hL
    let U : Tensor3 ℝ 4 4 4 := fun k => L * T k
    have hdet (x : Fin 4 → ℝ) : (leafMatrix U x).det = L.det * (leafMatrix T x).det := by
      have : leafMatrix U x = L * leafMatrix T x := by simp [U, leafMatrix, Matrix.mul_sum]
      rw [this, Matrix.det_mul]
    obtain ⟨a, ha⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp h1
    have ha1 : (leafMatrix U a).det = 1 := by change (∑ k, a k • (L * T k)).det = 1; rw [ha, Matrix.det_one]
    have hnn : ∀ x, 0 ≤ (leafMatrix U x).det := by
      rcases lt_or_gt_of_ne hL with hn | hp
      · rcases hS with hs | hs
        · have := hs a; rw [hdet a] at ha1; nlinarith
        · intro x; rw [hdet]; exact mul_nonneg_of_nonpos_of_nonpos hn.le (hs x)
      · rcases hS with hs | hs
        · intro x; rw [hdet]; exact mul_nonneg hp.le (hs x)
        · have := hs a; rw [hdet a] at ha1; nlinarith
    by_cases hd : IsDegenerateSemidefinite U
    · exact degenerate_semidefinite_hasRankLe_eight U hd
    by_cases he : IsEverywhereRepeatedNormalized U
    · exact er_normalized_unconditional_hasRankLe_eight U he
    exact semidefinite_pfaffianBox_hasRankLe_eight U hnn h1 hd he hbox
  · exact rank_back T L hL (er_normalized_hasRankLe_eight _ hw hdeg hER)
  · apply rank_back T L hL
    let U : Tensor3 ℝ 4 4 4 := fun k => L * T k
    by_cases hf : ∃ S : Finset (Fin 4 → ℝ), ∀ x : Fin 4 → ℝ, x ≠ 0 →
        (leafMatrix U x).det = 0 → ∃ s ∈ S, ∃ c : ℝ, x = c • s
    · exact semidefinite_nonER_finiteZeros_hasRankLe_eight_of_box U hnon hf
        semidefinite_pfaffianBox_hasRankLe_eight
    obtain ⟨p, q, hp, hq, hdp, hdq, hrp, hrq, hli⟩ :=
      SemidefiniteNonERClosure.exists_independent_rankThree_zeros U hnon.2.2.1 hf
    by_cases hc : ∀ (x : Fin 4 → ℝ) (s : ℝ),
        (leafMatrix U (x + s • p)).det = (leafMatrix U x).det
    · by_cases hcq : ∀ (x : Fin 4 → ℝ) (s : ℝ),
          (leafMatrix U (x + s • q)).det = (leafMatrix U x).det
      · exact semidefinite_two_rankThree_coneVertices_hasRankLe_eight_of_box U
          hnon.2.1.1 hnon.1 hnon.2.2.1 hnon.2.2.2.1 p q hli hrp hc hcq
          semidefinite_pfaffianBox_hasRankLe_eight
      · push Not at hcq
        exact semidefinite_nonCone_rankThree_zero_hasRankLe_eight_of_box U hnon q hq hdq hrq hcq
          semidefinite_pfaffianBox_hasRankLe_eight
    · push Not at hc
      exact semidefinite_nonCone_rankThree_zero_hasRankLe_eight_of_box U hnon p hp hdp hrp hc
        semidefinite_pfaffianBox_hasRankLe_eight

end Maxrank444.Real
