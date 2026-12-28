module

public import WaringEsymm4.BorderRemovalCubic
import WaringEsymm4.ExactWaringAllKN
import Mathlib.Analysis.Complex.Polynomial.Basic
import WaringEsymm4.ExactCactusRankAllDN

/-! Exact complex border rank of elementary symmetric cubics. -/

@[expose] public section
namespace WaringEsymm4
open MvPolynomial Matrix
set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp

/-- The full cubic catalecticant has rank at least the number of variables. -/
theorem cubicCatalecticant_esymm_rank_ge {n : ℕ} (hn : 3 ≤ n) :
    n ≤ ((cubicSymmetricFlattening n).toLinearMap (esymm (Fin n) ℂ 3)).rank := by
  classical
  have hm : ((cubicSymmetricFlattening n).toLinearMap (esymm (Fin n) ℂ 3)).submatrix
      (fun S : KSub n 2 => (Cactus.sfExp S, ()))
      (fun U : KSub n 1 => (Cactus.sfExp U, ())) =
      (Cactus.squarefreeDisjointMatrix (K := ℂ) n 2 1).transpose := by
    ext S U
    change cubicCatalecticant (esymm (Fin n) ℂ 3) (Cactus.sfExp S) (Cactus.sfExp U) =
      if Disjoint S.1 U.1 then 1 else 0
    rw [cubicCatalecticant_esymm]
    congr 1
    apply propext
    rw [Finset.disjoint_left]
    simp only [Cactus.sfExp]
    constructor
    · intro h i hi hui
      have := h i
      simp [hi, hui] at this
    · intro h i
      by_cases hi : i ∈ S.1 <;> by_cases hui : i ∈ U.1 <;> simp_all
  have hr := Matrix.rank_submatrix_le
    ((cubicSymmetricFlattening n).toLinearMap (esymm (Fin n) ℂ 3))
    (fun S : KSub n 2 => (Cactus.sfExp S, ()))
    (fun U : KSub n 1 => (Cactus.sfExp U, ()))
  rw [hm, Matrix.rank_transpose,
    Cactus.squarefreeDisjointMatrix_rank (by omega) hn, Nat.choose_one_right] at hr
  exact hr

/-- One-sided border removal improves the cubic catalecticant bound by one. -/
theorem not_hasBorderWaringDecompℂ_esymm_three {n r : ℕ} (hn : 3 ≤ n)
    (hr : r < n + 1) : ¬ HasBorderWaringDecompℂ 3 r (esymm (Fin n) ℂ 3) := by
  intro hb
  have hrows : ∀ i (u : Unit) col,
      (cubicSymmetricFlattening n).toLinearMap (esymm (Fin n) ℂ 3)
        (purePowExp i, u) col = 0 := by
    intro i u col
    change cubicCatalecticant (esymm (Fin n) ℂ 3) (purePowExp i) col.1 = 0
    rw [cubicCatalecticant_esymm]
    have hnot : ¬ ∀ j : Fin n,
        ((purePowExp (k := 2) i).1 j : ℕ) + (col.1.1 j : ℕ) ≤ 1 := by
      intro h
      have hi := h i
      simp [purePowExp] at hi
      omega
    simp [hnot]
  have h := (cubicSymmetricFlattening n).border_removal (by omega) _
    (fun _ => hrows) (by omega) hb
  have hlow := cubicCatalecticant_esymm_rank_ge hn
  norm_num at h
  omega

/-- Exact complex border Waring rank of the elementary symmetric cubic. -/
theorem exactBorderWaringRank_esymm_three_complex {n : ℕ} (hn : 3 ≤ n) :
    ExactBorderWaringRankℂ 3 (n + 1) (esymm (Fin n) ℂ 3) := by
  have hu : HasUnweightedWaringDecomp 3 (n + 1) (esymm (Fin n) ℂ 3) := by
    simpa [U_odd, Finset.sum_range_succ, Nat.add_comm] using
      ((exactWaringRank_iff_exactUnweightedWaringRank (by omega : 0 < 3)).1
        (exact_waringRank_esymm_odd ℂ (k := 1) (by omega) hn)).1
  exact ⟨HasUnweightedWaringDecomp.toBorderℂ hu, fun _ hr => not_hasBorderWaringDecompℂ_esymm_three hn hr⟩
end WaringEsymm4
