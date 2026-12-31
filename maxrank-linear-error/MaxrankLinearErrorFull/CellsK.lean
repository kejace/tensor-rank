module

public import MaxrankLinearErrorFull.Columns

/-!
# Explicit specializations of a cell, over a field with `2 ≠ 0`

For each cell `(i0, j0)` an explicit rational specialization of the bilinear
family makes the cell Jacobian surjective. The annihilator is eliminated in
two steps: first on the coordinates of the blocks `i0` and `j0` of the third
factor (the seeds B54 and D27 of the paper), then on every other block (A27).
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
open TensorRankCore BMAsymptotics

variable {m : ℕ} {K : Type*} [Field K]

def I3K : Fin 3 → Fin 3 → K := ![![1, 0, 0], ![0, 1, 0], ![0, 0, 1]]
def FpK : Fin 3 → Fin 3 → K := ![![-1, -1, 1], ![1, -1, -1], ![1, -1, 0]]
def GpK : Fin 3 → Fin 3 → K := ![![1, 1, 0], ![0, 1, 1], ![1, 0, 1]]
def YvK : Fin 3 → Fin 3 → K := ![![1, 0, 0], ![1, 0, 1], ![0, 0, 1]]
def ZvK : Fin 3 → Fin 3 → K := ![![1, 1, 0], ![0, 1, 1], ![1, 1, 1]]
def PJaK : Fin 3 → Fin 3 → K := ![![0, 0, 0], ![0, 0, 1], ![1, 1, 0]]
def PJbK : Fin 3 → Fin 3 → K := ![![0, 1, 0], ![1, 0, 0], ![1, 1, 0]]
def PIaK : Fin 3 → Fin 3 → K := ![![1, 0, 0], ![1, 0, 1], ![1, 0, 0]]
def PIbK : Fin 3 → Fin 3 → K := ![![1, 1, 0], ![1, 0, 0], ![0, 1, 0]]
def QIaK : Fin 3 → Fin 3 → K := ![![1, 0, 0], ![0, 0, 0], ![0, 1, 1]]
def QIbK : Fin 3 → Fin 3 → K := ![![0, 0, 1], ![1, 1, 1], ![1, 0, 1]]
def QJaK : Fin 3 → Fin 3 → K := ![![0, 0, 0], ![0, 1, 0], ![1, 0, 1]]
def QJbK : Fin 3 → Fin 3 → K := ![![0, 0, 0], ![1, 1, 1], ![1, 0, 0]]
def WIaK : Fin 2 → Fin 3 → K := ![![0, 1, 1], ![1, 0, 0]]
def WIbK : Fin 2 → Fin 3 → K := ![![1, 1, 0], ![0, 1, 1]]
def WJaK : Fin 2 → Fin 3 → K := ![![0, 0, 0], ![0, 0, 1]]
def WJbK : Fin 2 → Fin 3 → K := ![![1, 0, 1], ![0, 0, 0]]
def UIK : Fin 2 → Fin 3 → K := ![![1, 1, 0], ![1, 1, 0]]
def VJK : Fin 2 → Fin 3 → K := ![![1, 0, 0], ![0, 1, 1]]
def UDK : Fin 2 → Fin 3 → K := ![![1, 0, 0], ![1, 1, 1]]
def VDK : Fin 2 → Fin 3 → K := ![![0, 1, 0], ![1, 1, 1]]
def WDK : Fin 2 → Fin 3 → K := ![![0, 0, 1], ![1, 1, 1]]

/-- A vector supported on the blocks `i0` and `j0`. -/
def sixK (i0 j0 : Fin m) (v₁ v₂ : Fin 3 → K) (k : Fin (3 * m)) : K :=
  extendBlock i0 v₁ k + extendBlock j0 v₂ k

/-- Specialization for an off-diagonal cell `(i0, j0)`. -/
def specOffK (i0 j0 : Fin m) : BIdx m → K
  | .lam j => if j = j0 then 0 else 1
  | .mu i => if i = i0 then 0 else 1
  | .f i s a => if i = i0 then I3K s a else 0
  | .f' i s a => if i = i0 then FpK s a else 0
  | .g j s b => if j = j0 then I3K s b else 0
  | .g' j s b => if j = j0 then GpK s b else 0
  | .p s j k => if j = j0 then sixK i0 j0 (PJaK s) (PJbK s) k
      else if j = i0 then sixK i0 j0 (PIaK s) (PIbK s) k else extendBlock j (YvK s) k
  | .q s i k => if i = i0 then sixK i0 j0 (QIaK s) (QIbK s) k
      else if i = j0 then sixK i0 j0 (QJaK s) (QJbK s) k else extendBlock i (ZvK s) k
  | .u i t a => if i = i0 then UIK t a else 0
  | .v i t b => if i = j0 then VJK t b else 0
  | .w i t k => if i = i0 then sixK i0 j0 (WIaK t) (WIbK t) k
      else if i = j0 then sixK i0 j0 (WJaK t) (WJbK t) k else 0

/-- Specialization for a diagonal cell `(i0, i0)`. -/
def specDiagK (i0 : Fin m) : BIdx m → K
  | .lam j => if j = i0 then 0 else 1
  | .mu i => if i = i0 then 0 else 1
  | .f i s a => if i = i0 then I3K s a else 0
  | .f' i s a => if i = i0 then FpK s a else 0
  | .g j s b => if j = i0 then I3K s b else 0
  | .g' j s b => if j = i0 then GpK s b else 0
  | .p s j k => if j = i0 then extendBlock i0 (I3K s) k else extendBlock j (YvK s) k
  | .q s i k => if i = i0 then 0 else extendBlock i (ZvK s) k
  | .u i t a => if i = i0 then UDK t a else 0
  | .v i t b => if i = i0 then VDK t b else 0
  | .w i t k => if i = i0 then extendBlock i0 (WDK t) k else 0

set_option maxHeartbeats 4000000 in
theorem cellS_offK (h2 : (2 : K) ≠ 0) (i0 j0 : Fin m) (h : i0 ≠ j0) (X : BlockRow m → K)
    (hX : ∀ c, ∑ r, X r * blockJac i0 j0 (bilinLocal (specOffK (K := K) i0 j0)) r c = 0) :
    ∀ c a b, X (blockCoordEquiv m (i0, c), a, b) = 0 ∧ X (blockCoordEquiv m (j0, c), a, b) = 0 := by
  have e0 : X (blockCoordEquiv m (i0, 0), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e1 : X (blockCoordEquiv m (i0, 1), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e2 : X (blockCoordEquiv m (i0, 2), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e3 : X (blockCoordEquiv m (j0, 0), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e4 : X (blockCoordEquiv m (j0, 1), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e5 : X (blockCoordEquiv m (j0, 2), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e6 : X (blockCoordEquiv m (i0, 0), 1, 0) + X (blockCoordEquiv m (j0, 1), 1, 0) + X (blockCoordEquiv m (j0, 2), 1, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e7 : X (blockCoordEquiv m (i0, 0), 2, 0) + X (blockCoordEquiv m (j0, 1), 2, 0) + X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e8 : X (blockCoordEquiv m (i0, 0), 0, 1) + X (blockCoordEquiv m (j0, 1), 0, 1) + X (blockCoordEquiv m (j0, 2), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e9 : X (blockCoordEquiv m (i0, 0), 0, 2) + X (blockCoordEquiv m (j0, 1), 0, 2) + X (blockCoordEquiv m (j0, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e10 : X (blockCoordEquiv m (i0, 0), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e11 : X (blockCoordEquiv m (i0, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e12 : X (blockCoordEquiv m (i0, 2), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e13 : X (blockCoordEquiv m (j0, 0), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e14 : X (blockCoordEquiv m (j0, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e15 : X (blockCoordEquiv m (j0, 2), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e16 : X (blockCoordEquiv m (i0, 2), 0, 1) + (2) * X (blockCoordEquiv m (j0, 0), 0, 1) + X (blockCoordEquiv m (j0, 1), 0, 1) + X (blockCoordEquiv m (j0, 2), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e17 : X (blockCoordEquiv m (i0, 2), 2, 1) + (2) * X (blockCoordEquiv m (j0, 0), 2, 1) + X (blockCoordEquiv m (j0, 1), 2, 1) + X (blockCoordEquiv m (j0, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e18 : X (blockCoordEquiv m (i0, 2), 1, 0) + (2) * X (blockCoordEquiv m (j0, 0), 1, 0) + X (blockCoordEquiv m (j0, 1), 1, 0) + X (blockCoordEquiv m (j0, 2), 1, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e19 : X (blockCoordEquiv m (i0, 2), 1, 2) + (2) * X (blockCoordEquiv m (j0, 0), 1, 2) + X (blockCoordEquiv m (j0, 1), 1, 2) + X (blockCoordEquiv m (j0, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e20 : X (blockCoordEquiv m (i0, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e21 : X (blockCoordEquiv m (i0, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e22 : X (blockCoordEquiv m (i0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e23 : X (blockCoordEquiv m (j0, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e24 : X (blockCoordEquiv m (j0, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e25 : X (blockCoordEquiv m (j0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e26 : X (blockCoordEquiv m (i0, 0), 0, 2) + (2) * X (blockCoordEquiv m (i0, 1), 0, 2) + X (blockCoordEquiv m (i0, 2), 0, 2) + (2) * X (blockCoordEquiv m (j0, 0), 0, 2) + X (blockCoordEquiv m (j0, 1), 0, 2) + X (blockCoordEquiv m (j0, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e27 : X (blockCoordEquiv m (i0, 0), 1, 2) + (2) * X (blockCoordEquiv m (i0, 1), 1, 2) + X (blockCoordEquiv m (i0, 2), 1, 2) + (2) * X (blockCoordEquiv m (j0, 0), 1, 2) + X (blockCoordEquiv m (j0, 1), 1, 2) + X (blockCoordEquiv m (j0, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e28 : X (blockCoordEquiv m (i0, 0), 2, 0) + (2) * X (blockCoordEquiv m (i0, 1), 2, 0) + X (blockCoordEquiv m (i0, 2), 2, 0) + (2) * X (blockCoordEquiv m (j0, 0), 2, 0) + X (blockCoordEquiv m (j0, 1), 2, 0) + X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e29 : X (blockCoordEquiv m (i0, 0), 2, 1) + (2) * X (blockCoordEquiv m (i0, 1), 2, 1) + X (blockCoordEquiv m (i0, 2), 2, 1) + (2) * X (blockCoordEquiv m (j0, 0), 2, 1) + X (blockCoordEquiv m (j0, 1), 2, 1) + X (blockCoordEquiv m (j0, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e30 : (2) * X (blockCoordEquiv m (j0, 1), 0, 0) + X (blockCoordEquiv m (j0, 1), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 0), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e31 : (2) * X (blockCoordEquiv m (j0, 1), 1, 0) + X (blockCoordEquiv m (j0, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 0), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e32 : (2) * X (blockCoordEquiv m (j0, 1), 2, 0) + X (blockCoordEquiv m (j0, 1), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 0), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e33 : (2) * X (blockCoordEquiv m (i0, 1), 0, 1) + X (blockCoordEquiv m (i0, 1), 0, 2) + (2) * X (blockCoordEquiv m (i0, 2), 0, 1) + X (blockCoordEquiv m (i0, 2), 0, 2) + (4) * X (blockCoordEquiv m (j0, 0), 0, 1) + (2) * X (blockCoordEquiv m (j0, 0), 0, 2) + (2) * X (blockCoordEquiv m (j0, 1), 0, 1) + X (blockCoordEquiv m (j0, 1), 0, 2) + (2) * X (blockCoordEquiv m (j0, 2), 0, 1) + X (blockCoordEquiv m (j0, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 1), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e34 : (2) * X (blockCoordEquiv m (i0, 1), 1, 1) + X (blockCoordEquiv m (i0, 1), 1, 2) + (2) * X (blockCoordEquiv m (i0, 2), 1, 1) + X (blockCoordEquiv m (i0, 2), 1, 2) + (4) * X (blockCoordEquiv m (j0, 0), 1, 1) + (2) * X (blockCoordEquiv m (j0, 0), 1, 2) + (2) * X (blockCoordEquiv m (j0, 1), 1, 1) + X (blockCoordEquiv m (j0, 1), 1, 2) + (2) * X (blockCoordEquiv m (j0, 2), 1, 1) + X (blockCoordEquiv m (j0, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 1), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e35 : (2) * X (blockCoordEquiv m (i0, 1), 2, 1) + X (blockCoordEquiv m (i0, 1), 2, 2) + (2) * X (blockCoordEquiv m (i0, 2), 2, 1) + X (blockCoordEquiv m (i0, 2), 2, 2) + (4) * X (blockCoordEquiv m (j0, 0), 2, 1) + (2) * X (blockCoordEquiv m (j0, 0), 2, 2) + (2) * X (blockCoordEquiv m (j0, 1), 2, 1) + X (blockCoordEquiv m (j0, 1), 2, 2) + (2) * X (blockCoordEquiv m (j0, 2), 2, 1) + X (blockCoordEquiv m (j0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 1), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e36 : (2) * X (blockCoordEquiv m (i0, 0), 0, 0) + (4) * X (blockCoordEquiv m (i0, 0), 0, 2) + X (blockCoordEquiv m (i0, 1), 0, 0) + (2) * X (blockCoordEquiv m (i0, 1), 0, 2) + X (blockCoordEquiv m (i0, 2), 0, 0) + (2) * X (blockCoordEquiv m (i0, 2), 0, 2) + (2) * X (blockCoordEquiv m (j0, 0), 0, 0) + (4) * X (blockCoordEquiv m (j0, 0), 0, 2) + X (blockCoordEquiv m (j0, 1), 0, 0) + (2) * X (blockCoordEquiv m (j0, 1), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 2), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e37 : (2) * X (blockCoordEquiv m (i0, 0), 1, 0) + (4) * X (blockCoordEquiv m (i0, 0), 1, 2) + X (blockCoordEquiv m (i0, 1), 1, 0) + (2) * X (blockCoordEquiv m (i0, 1), 1, 2) + X (blockCoordEquiv m (i0, 2), 1, 0) + (2) * X (blockCoordEquiv m (i0, 2), 1, 2) + (2) * X (blockCoordEquiv m (j0, 0), 1, 0) + (4) * X (blockCoordEquiv m (j0, 0), 1, 2) + X (blockCoordEquiv m (j0, 1), 1, 0) + (2) * X (blockCoordEquiv m (j0, 1), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 2), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e38 : (2) * X (blockCoordEquiv m (i0, 0), 2, 0) + (4) * X (blockCoordEquiv m (i0, 0), 2, 2) + X (blockCoordEquiv m (i0, 1), 2, 0) + (2) * X (blockCoordEquiv m (i0, 1), 2, 2) + X (blockCoordEquiv m (i0, 2), 2, 0) + (2) * X (blockCoordEquiv m (i0, 2), 2, 2) + (2) * X (blockCoordEquiv m (j0, 0), 2, 0) + (4) * X (blockCoordEquiv m (j0, 0), 2, 2) + X (blockCoordEquiv m (j0, 1), 2, 0) + (2) * X (blockCoordEquiv m (j0, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 2), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e39 : (-2) * X (blockCoordEquiv m (i0, 0), 1, 0) + (2) * X (blockCoordEquiv m (i0, 0), 2, 0) + (-1) * X (blockCoordEquiv m (j0, 0), 1, 0) + X (blockCoordEquiv m (j0, 0), 2, 0) + (-1) * X (blockCoordEquiv m (j0, 1), 1, 0) + X (blockCoordEquiv m (j0, 1), 2, 0) + (-1) * X (blockCoordEquiv m (j0, 2), 1, 0) + X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e40 : (-2) * X (blockCoordEquiv m (i0, 0), 1, 1) + (2) * X (blockCoordEquiv m (i0, 0), 2, 1) + (-1) * X (blockCoordEquiv m (j0, 0), 1, 1) + X (blockCoordEquiv m (j0, 0), 2, 1) + (-1) * X (blockCoordEquiv m (j0, 1), 1, 1) + X (blockCoordEquiv m (j0, 1), 2, 1) + (-1) * X (blockCoordEquiv m (j0, 2), 1, 1) + X (blockCoordEquiv m (j0, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e41 : (-2) * X (blockCoordEquiv m (i0, 0), 1, 2) + (2) * X (blockCoordEquiv m (i0, 0), 2, 2) + (-1) * X (blockCoordEquiv m (j0, 0), 1, 2) + X (blockCoordEquiv m (j0, 0), 2, 2) + (-1) * X (blockCoordEquiv m (j0, 1), 1, 2) + X (blockCoordEquiv m (j0, 1), 2, 2) + (-1) * X (blockCoordEquiv m (j0, 2), 1, 2) + X (blockCoordEquiv m (j0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e42 : X (blockCoordEquiv m (i0, 0), 0, 0) + (-1) * X (blockCoordEquiv m (i0, 0), 2, 0) + X (blockCoordEquiv m (i0, 2), 0, 0) + (-1) * X (blockCoordEquiv m (i0, 2), 2, 0) + (2) * X (blockCoordEquiv m (j0, 0), 0, 0) + (-2) * X (blockCoordEquiv m (j0, 0), 2, 0) + X (blockCoordEquiv m (j0, 1), 0, 0) + (-1) * X (blockCoordEquiv m (j0, 1), 2, 0) + X (blockCoordEquiv m (j0, 2), 0, 0) + (-1) * X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e43 : X (blockCoordEquiv m (i0, 0), 0, 1) + (-1) * X (blockCoordEquiv m (i0, 0), 2, 1) + X (blockCoordEquiv m (i0, 2), 0, 1) + (-1) * X (blockCoordEquiv m (i0, 2), 2, 1) + (2) * X (blockCoordEquiv m (j0, 0), 0, 1) + (-2) * X (blockCoordEquiv m (j0, 0), 2, 1) + X (blockCoordEquiv m (j0, 1), 0, 1) + (-1) * X (blockCoordEquiv m (j0, 1), 2, 1) + X (blockCoordEquiv m (j0, 2), 0, 1) + (-1) * X (blockCoordEquiv m (j0, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e44 : X (blockCoordEquiv m (i0, 0), 0, 2) + (-1) * X (blockCoordEquiv m (i0, 0), 2, 2) + X (blockCoordEquiv m (i0, 2), 0, 2) + (-1) * X (blockCoordEquiv m (i0, 2), 2, 2) + (2) * X (blockCoordEquiv m (j0, 0), 0, 2) + (-2) * X (blockCoordEquiv m (j0, 0), 2, 2) + X (blockCoordEquiv m (j0, 1), 0, 2) + (-1) * X (blockCoordEquiv m (j0, 1), 2, 2) + X (blockCoordEquiv m (j0, 2), 0, 2) + (-1) * X (blockCoordEquiv m (j0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e45 : X (blockCoordEquiv m (i0, 0), 0, 0) + (-1) * X (blockCoordEquiv m (i0, 0), 1, 0) + X (blockCoordEquiv m (i0, 0), 2, 0) + X (blockCoordEquiv m (i0, 1), 0, 0) + (-1) * X (blockCoordEquiv m (i0, 1), 1, 0) + X (blockCoordEquiv m (i0, 1), 2, 0) + X (blockCoordEquiv m (i0, 2), 0, 0) + (-1) * X (blockCoordEquiv m (i0, 2), 1, 0) + X (blockCoordEquiv m (i0, 2), 2, 0) + X (blockCoordEquiv m (j0, 0), 0, 0) + (-1) * X (blockCoordEquiv m (j0, 0), 1, 0) + X (blockCoordEquiv m (j0, 0), 2, 0) + X (blockCoordEquiv m (j0, 1), 0, 0) + (-1) * X (blockCoordEquiv m (j0, 1), 1, 0) + X (blockCoordEquiv m (j0, 1), 2, 0) + X (blockCoordEquiv m (j0, 2), 0, 0) + (-1) * X (blockCoordEquiv m (j0, 2), 1, 0) + X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e46 : X (blockCoordEquiv m (i0, 0), 0, 1) + (-1) * X (blockCoordEquiv m (i0, 0), 1, 1) + X (blockCoordEquiv m (i0, 0), 2, 1) + X (blockCoordEquiv m (i0, 1), 0, 1) + (-1) * X (blockCoordEquiv m (i0, 1), 1, 1) + X (blockCoordEquiv m (i0, 1), 2, 1) + X (blockCoordEquiv m (i0, 2), 0, 1) + (-1) * X (blockCoordEquiv m (i0, 2), 1, 1) + X (blockCoordEquiv m (i0, 2), 2, 1) + X (blockCoordEquiv m (j0, 0), 0, 1) + (-1) * X (blockCoordEquiv m (j0, 0), 1, 1) + X (blockCoordEquiv m (j0, 0), 2, 1) + X (blockCoordEquiv m (j0, 1), 0, 1) + (-1) * X (blockCoordEquiv m (j0, 1), 1, 1) + X (blockCoordEquiv m (j0, 1), 2, 1) + X (blockCoordEquiv m (j0, 2), 0, 1) + (-1) * X (blockCoordEquiv m (j0, 2), 1, 1) + X (blockCoordEquiv m (j0, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e47 : X (blockCoordEquiv m (i0, 0), 0, 2) + (-1) * X (blockCoordEquiv m (i0, 0), 1, 2) + X (blockCoordEquiv m (i0, 0), 2, 2) + X (blockCoordEquiv m (i0, 1), 0, 2) + (-1) * X (blockCoordEquiv m (i0, 1), 1, 2) + X (blockCoordEquiv m (i0, 1), 2, 2) + X (blockCoordEquiv m (i0, 2), 0, 2) + (-1) * X (blockCoordEquiv m (i0, 2), 1, 2) + X (blockCoordEquiv m (i0, 2), 2, 2) + X (blockCoordEquiv m (j0, 0), 0, 2) + (-1) * X (blockCoordEquiv m (j0, 0), 1, 2) + X (blockCoordEquiv m (j0, 0), 2, 2) + X (blockCoordEquiv m (j0, 1), 0, 2) + (-1) * X (blockCoordEquiv m (j0, 1), 1, 2) + X (blockCoordEquiv m (j0, 1), 2, 2) + X (blockCoordEquiv m (j0, 2), 0, 2) + (-1) * X (blockCoordEquiv m (j0, 2), 1, 2) + X (blockCoordEquiv m (j0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e48 : X (blockCoordEquiv m (i0, 1), 0, 0) + X (blockCoordEquiv m (i0, 1), 1, 0) + X (blockCoordEquiv m (i0, 2), 0, 0) + X (blockCoordEquiv m (i0, 2), 1, 0) + X (blockCoordEquiv m (j0, 0), 0, 0) + X (blockCoordEquiv m (j0, 0), 1, 0) + X (blockCoordEquiv m (j0, 1), 0, 0) + X (blockCoordEquiv m (j0, 1), 1, 0) = 0 := by
    have h' := hX (Sum.inr (i0, 0), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e49 : X (blockCoordEquiv m (i0, 1), 0, 1) + X (blockCoordEquiv m (i0, 1), 1, 1) + X (blockCoordEquiv m (i0, 2), 0, 1) + X (blockCoordEquiv m (i0, 2), 1, 1) + X (blockCoordEquiv m (j0, 0), 0, 1) + X (blockCoordEquiv m (j0, 0), 1, 1) + X (blockCoordEquiv m (j0, 1), 0, 1) + X (blockCoordEquiv m (j0, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inr (i0, 0), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e50 : X (blockCoordEquiv m (i0, 1), 0, 2) + X (blockCoordEquiv m (i0, 1), 1, 2) + X (blockCoordEquiv m (i0, 2), 0, 2) + X (blockCoordEquiv m (i0, 2), 1, 2) + X (blockCoordEquiv m (j0, 0), 0, 2) + X (blockCoordEquiv m (j0, 0), 1, 2) + X (blockCoordEquiv m (j0, 1), 0, 2) + X (blockCoordEquiv m (j0, 1), 1, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 0), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e51 : X (blockCoordEquiv m (i0, 0), 0, 2) + X (blockCoordEquiv m (i0, 0), 1, 2) + X (blockCoordEquiv m (j0, 1), 0, 2) + X (blockCoordEquiv m (j0, 1), 1, 2) + X (blockCoordEquiv m (j0, 2), 0, 2) + X (blockCoordEquiv m (j0, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 1), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e52 : X (blockCoordEquiv m (j0, 0), 1, 0) + X (blockCoordEquiv m (j0, 2), 1, 0) = 0 := by
    have h' := hX (Sum.inr (j0, 0), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have e53 : X (blockCoordEquiv m (j0, 0), 2, 0) + X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inr (j0, 0), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h] at h'
    linear_combination h'
  have t0 : X (blockCoordEquiv m (i0, 0), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 0, 0) = 0 := by
      linear_combination (1) * e0
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t1 : X (blockCoordEquiv m (i0, 0), 0, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 0, 1) = 0 := by
      linear_combination (-1) * e16 + (2) * e17 + (1) * e21 + (1) * e22 + (2) * e23 + (1) * e24 + (1) * e25 + (1) * e29 + (-1) * e35 + (1) * e43
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t2 : X (blockCoordEquiv m (i0, 0), 0, 2) = 0 := by
    have hD : (2 : K) ^ 4 * X (blockCoordEquiv m (i0, 0), 0, 2) = 0 := by
      linear_combination (-5) * e0 + (3) * e2 + (2) * e3 + (3) * e4 + (3) * e5 + (4) * e6 + (-6) * e7 + (-16) * e9 + (16) * e11 + (16) * e12 + (32) * e13 + (15) * e14 + (16) * e15 + (8) * e19 + (-20) * e20 + (4) * e21 + (-8) * e23 + (-16) * e24 + (-28) * e25 + (-4) * e26 + (8) * e27 + (3) * e28 + (1) * e31 + (-8) * e34 + (4) * e36 + (4) * e37 + (-6) * e38 + (6) * e39 + (16) * e41 + (-3) * e42 + (-4) * e44 + (8) * e47 + (-4) * e48 + (-8) * e50 + (16) * e51 + (2) * e52 + (-6) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t3 : X (blockCoordEquiv m (i0, 0), 1, 0) = 0 := by
    have hD : (2 : K) ^ 2 * X (blockCoordEquiv m (i0, 0), 1, 0) = 0 := by
      linear_combination (-1) * e0 + (-1) * e2 + (-2) * e3 + (-1) * e4 + (-1) * e5 + (2) * e7 + (1) * e14 + (-8) * e20 + (-4) * e21 + (-4) * e22 + (-8) * e23 + (-4) * e24 + (-1) * e28 + (-1) * e31 + (2) * e38 + (-2) * e39 + (1) * e42 + (-2) * e52 + (2) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t4 : X (blockCoordEquiv m (i0, 0), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 1, 1) = 0 := by
      linear_combination (1) * e10
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t5 : X (blockCoordEquiv m (i0, 0), 1, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 1, 2) = 0 := by
      linear_combination (4) * e11 + (4) * e12 + (8) * e13 + (4) * e14 + (4) * e15 + (1) * e19 + (1) * e27 + (-2) * e34
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t6 : X (blockCoordEquiv m (i0, 0), 2, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (i0, 0), 2, 0) = 0 := by
      linear_combination (-4) * e0 + (-4) * e1 + (-6) * e2 + (-8) * e3 + (-6) * e4 + (-4) * e5 + (2) * e6 + (1) * e14 + (-8) * e20 + (-4) * e21 + (-4) * e22 + (-8) * e23 + (-4) * e24 + (-2) * e28 + (-1) * e31 + (2) * e38 + (2) * e42 + (2) * e45 + (2) * e48 + (2) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t7 : X (blockCoordEquiv m (i0, 0), 2, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 2, 1) = 0 := by
      linear_combination (1) * e17 + (1) * e21 + (1) * e22 + (2) * e23 + (1) * e24 + (1) * e25 + (1) * e29 + (-1) * e35
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t8 : X (blockCoordEquiv m (i0, 0), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 2, 2) = 0 := by
      linear_combination (1) * e20
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t9 : X (blockCoordEquiv m (i0, 1), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 0, 0) = 0 := by
      linear_combination (1) * e1
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t10 : X (blockCoordEquiv m (i0, 1), 0, 1) = 0 := by
    have hD : (2 : K) ^ 5 * X (blockCoordEquiv m (i0, 1), 0, 1) = 0 := by
      linear_combination (-5) * e0 + (3) * e2 + (2) * e3 + (3) * e4 + (3) * e5 + (4) * e6 + (-6) * e7 + (-16) * e9 + (16) * e11 + (16) * e12 + (32) * e13 + (15) * e14 + (16) * e15 + (-32) * e16 + (8) * e19 + (-28) * e20 + (4) * e21 + (-8) * e22 + (-24) * e23 + (-24) * e24 + (-36) * e25 + (-12) * e26 + (8) * e27 + (3) * e28 + (1) * e31 + (16) * e33 + (-8) * e34 + (4) * e36 + (4) * e37 + (-6) * e38 + (6) * e39 + (16) * e41 + (-3) * e42 + (-12) * e44 + (8) * e47 + (-4) * e48 + (-8) * e50 + (16) * e51 + (2) * e52 + (-6) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t11 : X (blockCoordEquiv m (i0, 1), 0, 2) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (i0, 1), 0, 2) = 0 := by
      linear_combination (-1) * e20 + (-1) * e22 + (-2) * e23 + (-1) * e24 + (-1) * e25 + (1) * e26 + (-1) * e44
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t12 : X (blockCoordEquiv m (i0, 1), 1, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 1, 0) = 0 := by
      linear_combination (-1) * e1 + (-1) * e2 + (-1) * e3 + (-1) * e4 + (-1) * e18 + (1) * e48 + (1) * e52
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t13 : X (blockCoordEquiv m (i0, 1), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 1, 1) = 0 := by
      linear_combination (1) * e11
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t14 : X (blockCoordEquiv m (i0, 1), 1, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 1, 2) = 0 := by
      linear_combination (-2) * e11 + (-2) * e12 + (-4) * e13 + (-2) * e14 + (-2) * e15 + (-1) * e19 + (1) * e34
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t15 : X (blockCoordEquiv m (i0, 1), 2, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (i0, 1), 2, 0) = 0 := by
      linear_combination (-1) * e0 + (-1) * e2 + (-2) * e3 + (-1) * e4 + (-1) * e5 + (1) * e28 + (1) * e42
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t16 : X (blockCoordEquiv m (i0, 1), 2, 1) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (i0, 1), 2, 1) = 0 := by
      linear_combination (-2) * e17 + (-1) * e21 + (-1) * e22 + (-2) * e23 + (-1) * e24 + (-1) * e25 + (1) * e35
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t17 : X (blockCoordEquiv m (i0, 1), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 2, 2) = 0 := by
      linear_combination (1) * e21
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t18 : X (blockCoordEquiv m (i0, 2), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 0, 0) = 0 := by
      linear_combination (1) * e2
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t19 : X (blockCoordEquiv m (i0, 2), 0, 1) = 0 := by
    have hD : (2 : K) ^ 4 * X (blockCoordEquiv m (i0, 2), 0, 1) = 0 := by
      linear_combination (5) * e0 + (-3) * e2 + (-2) * e3 + (61) * e4 + (-3) * e5 + (-4) * e6 + (6) * e7 + (16) * e8 + (16) * e9 + (-48) * e11 + (-48) * e12 + (-64) * e13 + (-47) * e14 + (-16) * e15 + (32) * e16 + (-32) * e17 + (-8) * e19 + (28) * e20 + (-20) * e21 + (-8) * e22 + (-8) * e23 + (8) * e24 + (20) * e25 + (12) * e26 + (-8) * e27 + (-3) * e28 + (-16) * e29 + (-32) * e30 + (-1) * e31 + (-16) * e33 + (8) * e34 + (16) * e35 + (-4) * e36 + (-4) * e37 + (6) * e38 + (-6) * e39 + (-16) * e41 + (3) * e42 + (-16) * e43 + (12) * e44 + (-8) * e47 + (4) * e48 + (32) * e49 + (8) * e50 + (-16) * e51 + (-2) * e52 + (6) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t20 : X (blockCoordEquiv m (i0, 2), 0, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 0, 2) = 0 := by
      linear_combination (-3) * e9 + (12) * e11 + (12) * e12 + (24) * e13 + (12) * e14 + (12) * e15 + (4) * e19 + (-6) * e20 + (-2) * e21 + (-2) * e22 + (-4) * e23 + (-4) * e24 + (-4) * e25 + (-1) * e26 + (4) * e27 + (-6) * e34 + (2) * e41 + (2) * e47 + (2) * e51
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t21 : X (blockCoordEquiv m (i0, 2), 1, 0) = 0 := by
    have hD : (2 : K) ^ 2 * X (blockCoordEquiv m (i0, 2), 1, 0) = 0 := by
      linear_combination (1) * e0 + (1) * e2 + (2) * e3 + (1) * e4 + (1) * e5 + (4) * e6 + (-2) * e7 + (3) * e14 + (4) * e18 + (8) * e20 + (4) * e21 + (4) * e22 + (8) * e23 + (4) * e24 + (1) * e28 + (-3) * e31 + (-2) * e38 + (2) * e39 + (-1) * e42 + (-6) * e52 + (-2) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t22 : X (blockCoordEquiv m (i0, 2), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 1, 1) = 0 := by
      linear_combination (1) * e12
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t23 : X (blockCoordEquiv m (i0, 2), 1, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 1, 2) = 0 := by
      linear_combination (-1) * e9 + (12) * e11 + (12) * e12 + (24) * e13 + (12) * e14 + (12) * e15 + (4) * e19 + (-4) * e20 + (-2) * e23 + (-2) * e24 + (-2) * e25 + (3) * e27 + (-6) * e34 + (2) * e41 + (1) * e51
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t24 : X (blockCoordEquiv m (i0, 2), 2, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 2, 0) = 0 := by
      linear_combination (-2) * e0 + (-4) * e1 + (-4) * e2 + (-4) * e3 + (-4) * e4 + (-2) * e5 + (2) * e6 + (-1) * e7 + (1) * e14 + (-1) * e28 + (-1) * e31 + (2) * e45 + (2) * e48
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t25 : X (blockCoordEquiv m (i0, 2), 2, 1) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (i0, 2), 2, 1) = 0 := by
      linear_combination (-4) * e4 + (-2) * e8 + (-2) * e10 + (4) * e11 + (4) * e12 + (2) * e13 + (2) * e14 + (4) * e17 + (3) * e21 + (3) * e22 + (6) * e23 + (3) * e24 + (3) * e25 + (2) * e29 + (2) * e30 + (-3) * e35 + (-2) * e40 + (2) * e46 + (-2) * e49
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t26 : X (blockCoordEquiv m (i0, 2), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 2, 2) = 0 := by
      linear_combination (1) * e22
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t27 : X (blockCoordEquiv m (j0, 0), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (j0, 0), 0, 0) = 0 := by
      linear_combination (1) * e3
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t28 : X (blockCoordEquiv m (j0, 0), 0, 1) = 0 := by
    have hD : (2 : K) ^ 5 * X (blockCoordEquiv m (j0, 0), 0, 1) = 0 := by
      linear_combination (-5) * e0 + (3) * e2 + (2) * e3 + (-61) * e4 + (3) * e5 + (4) * e6 + (-6) * e7 + (-32) * e8 + (-16) * e9 + (48) * e11 + (48) * e12 + (64) * e13 + (47) * e14 + (16) * e15 + (-32) * e16 + (64) * e17 + (8) * e19 + (-28) * e20 + (36) * e21 + (24) * e22 + (40) * e23 + (8) * e24 + (-4) * e25 + (-12) * e26 + (8) * e27 + (3) * e28 + (32) * e29 + (32) * e30 + (1) * e31 + (16) * e33 + (-8) * e34 + (-32) * e35 + (4) * e36 + (4) * e37 + (-6) * e38 + (6) * e39 + (16) * e41 + (-3) * e42 + (32) * e43 + (-12) * e44 + (8) * e47 + (-4) * e48 + (-32) * e49 + (-8) * e50 + (16) * e51 + (2) * e52 + (-6) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t29 : X (blockCoordEquiv m (j0, 0), 0, 2) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (j0, 0), 0, 2) = 0 := by
      linear_combination (2) * e9 + (-12) * e11 + (-12) * e12 + (-24) * e13 + (-12) * e14 + (-12) * e15 + (-4) * e19 + (7) * e20 + (2) * e21 + (3) * e22 + (6) * e23 + (5) * e24 + (5) * e25 + (1) * e26 + (-4) * e27 + (6) * e34 + (-2) * e41 + (1) * e44 + (-2) * e47 + (-2) * e51
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t30 : X (blockCoordEquiv m (j0, 0), 1, 0) = 0 := by
    have hD : (2 : K) ^ 2 * X (blockCoordEquiv m (j0, 0), 1, 0) = 0 := by
      linear_combination (-1) * e0 + (-1) * e2 + (-2) * e3 + (-1) * e4 + (-1) * e5 + (-4) * e6 + (2) * e7 + (-1) * e14 + (-8) * e20 + (-4) * e21 + (-4) * e22 + (-8) * e23 + (-4) * e24 + (-1) * e28 + (1) * e31 + (2) * e38 + (-2) * e39 + (1) * e42 + (2) * e52 + (2) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t31 : X (blockCoordEquiv m (j0, 0), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (j0, 0), 1, 1) = 0 := by
      linear_combination (1) * e13
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t32 : X (blockCoordEquiv m (j0, 0), 1, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (j0, 0), 1, 2) = 0 := by
      linear_combination (1) * e9 + (-4) * e11 + (-4) * e12 + (-8) * e13 + (-4) * e14 + (-4) * e15 + (-1) * e19 + (2) * e20 + (1) * e23 + (1) * e24 + (1) * e25 + (-1) * e27 + (2) * e34 + (-1) * e41 + (-1) * e51
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t33 : X (blockCoordEquiv m (j0, 0), 2, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (j0, 0), 2, 0) = 0 := by
      linear_combination (3) * e0 + (4) * e1 + (5) * e2 + (6) * e3 + (5) * e4 + (3) * e5 + (-2) * e6 + (-1) * e14 + (1) * e28 + (1) * e31 + (-1) * e42 + (-2) * e45 + (-2) * e48
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t34 : X (blockCoordEquiv m (j0, 0), 2, 1) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (j0, 0), 2, 1) = 0 := by
      linear_combination (4) * e4 + (2) * e8 + (-2) * e10 + (-4) * e11 + (-4) * e12 + (-4) * e13 + (-4) * e14 + (-2) * e15 + (2) * e17 + (1) * e21 + (1) * e22 + (2) * e23 + (1) * e24 + (1) * e25 + (2) * e29 + (-2) * e30 + (-1) * e35 + (-2) * e46 + (2) * e49
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t35 : X (blockCoordEquiv m (j0, 0), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (j0, 0), 2, 2) = 0 := by
      linear_combination (1) * e23
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t36 : X (blockCoordEquiv m (j0, 1), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (j0, 1), 0, 0) = 0 := by
      linear_combination (1) * e4
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t37 : X (blockCoordEquiv m (j0, 1), 0, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (j0, 1), 0, 1) = 0 := by
      linear_combination (-2) * e4 + (1) * e30
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t38 : X (blockCoordEquiv m (j0, 1), 0, 2) = 0 := by
    have hD : (2 : K) ^ 3 * X (blockCoordEquiv m (j0, 1), 0, 2) = 0 := by
      linear_combination (-3) * e0 + (-4) * e1 + (-7) * e2 + (-10) * e3 + (-7) * e4 + (-3) * e5 + (-4) * e6 + (6) * e7 + (24) * e9 + (-16) * e11 + (-16) * e12 + (-32) * e13 + (-15) * e14 + (-16) * e15 + (-8) * e19 + (16) * e20 + (-4) * e21 + (-4) * e22 + (12) * e24 + (24) * e25 + (-8) * e27 + (-3) * e28 + (-1) * e31 + (8) * e34 + (-4) * e37 + (6) * e38 + (-6) * e39 + (-16) * e41 + (3) * e42 + (-8) * e47 + (4) * e48 + (8) * e50 + (-16) * e51 + (-2) * e52 + (6) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t39 : X (blockCoordEquiv m (j0, 1), 1, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (j0, 1), 1, 0) = 0 := by
      linear_combination (-1) * e14 + (1) * e31
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t40 : X (blockCoordEquiv m (j0, 1), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (j0, 1), 1, 1) = 0 := by
      linear_combination (1) * e14
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t41 : X (blockCoordEquiv m (j0, 1), 1, 2) = 0 := by
    have hD : (2 : K) ^ 3 * X (blockCoordEquiv m (j0, 1), 1, 2) = 0 := by
      linear_combination (3) * e0 + (4) * e1 + (7) * e2 + (10) * e3 + (7) * e4 + (3) * e5 + (4) * e6 + (-6) * e7 + (-8) * e9 + (-80) * e11 + (-80) * e12 + (-160) * e13 + (-81) * e14 + (-80) * e15 + (-24) * e19 + (24) * e20 + (12) * e21 + (12) * e22 + (24) * e23 + (12) * e24 + (-24) * e27 + (3) * e28 + (1) * e31 + (40) * e34 + (4) * e37 + (-6) * e38 + (6) * e39 + (-3) * e42 + (-4) * e48 + (8) * e51 + (2) * e52 + (-6) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t42 : X (blockCoordEquiv m (j0, 1), 2, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (j0, 1), 2, 0) = 0 := by
      linear_combination (7) * e0 + (8) * e1 + (11) * e2 + (14) * e3 + (11) * e4 + (7) * e5 + (-4) * e6 + (2) * e7 + (-2) * e14 + (8) * e20 + (4) * e21 + (4) * e22 + (8) * e23 + (4) * e24 + (3) * e28 + (2) * e31 + (-2) * e38 + (-3) * e42 + (-4) * e45 + (-4) * e48 + (-4) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t43 : X (blockCoordEquiv m (j0, 1), 2, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (j0, 1), 2, 1) = 0 := by
      linear_combination (-7) * e0 + (-8) * e1 + (-11) * e2 + (-14) * e3 + (-11) * e4 + (-7) * e5 + (4) * e6 + (-2) * e7 + (2) * e14 + (-8) * e20 + (-4) * e21 + (-4) * e22 + (-8) * e23 + (-4) * e24 + (-3) * e28 + (-2) * e31 + (1) * e32 + (2) * e38 + (3) * e42 + (4) * e45 + (4) * e48 + (4) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t44 : X (blockCoordEquiv m (j0, 1), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (j0, 1), 2, 2) = 0 := by
      linear_combination (1) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t45 : X (blockCoordEquiv m (j0, 2), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (j0, 2), 0, 0) = 0 := by
      linear_combination (1) * e5
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t46 : X (blockCoordEquiv m (j0, 2), 0, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (j0, 2), 0, 1) = 0 := by
      linear_combination (2) * e4 + (1) * e8 + (1) * e16 + (-2) * e17 + (-1) * e21 + (-1) * e22 + (-2) * e23 + (-1) * e24 + (-1) * e25 + (-1) * e29 + (-1) * e30 + (1) * e35 + (-1) * e43
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t47 : X (blockCoordEquiv m (j0, 2), 0, 2) = 0 := by
    have hD : (2 : K) ^ 4 * X (blockCoordEquiv m (j0, 2), 0, 2) = 0 := by
      linear_combination (11) * e0 + (8) * e1 + (11) * e2 + (18) * e3 + (11) * e4 + (3) * e5 + (4) * e6 + (-6) * e7 + (-16) * e9 + (16) * e11 + (16) * e12 + (32) * e13 + (15) * e14 + (16) * e15 + (8) * e19 + (-12) * e20 + (4) * e21 + (8) * e22 + (8) * e23 + (-8) * e24 + (-20) * e25 + (4) * e26 + (8) * e27 + (3) * e28 + (1) * e31 + (-8) * e34 + (-4) * e36 + (4) * e37 + (-6) * e38 + (6) * e39 + (16) * e41 + (-3) * e42 + (4) * e44 + (8) * e47 + (-4) * e48 + (-8) * e50 + (16) * e51 + (2) * e52 + (-6) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t48 : X (blockCoordEquiv m (j0, 2), 1, 0) = 0 := by
    have hD : (2 : K) ^ 2 * X (blockCoordEquiv m (j0, 2), 1, 0) = 0 := by
      linear_combination (1) * e0 + (1) * e2 + (2) * e3 + (1) * e4 + (1) * e5 + (4) * e6 + (-2) * e7 + (1) * e14 + (8) * e20 + (4) * e21 + (4) * e22 + (8) * e23 + (4) * e24 + (1) * e28 + (-1) * e31 + (-2) * e38 + (2) * e39 + (-1) * e42 + (2) * e52 + (-2) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t49 : X (blockCoordEquiv m (j0, 2), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (j0, 2), 1, 1) = 0 := by
      linear_combination (1) * e15
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t50 : X (blockCoordEquiv m (j0, 2), 1, 2) = 0 := by
    have hD : (2 : K) ^ 3 * X (blockCoordEquiv m (j0, 2), 1, 2) = 0 := by
      linear_combination (-3) * e0 + (-4) * e1 + (-7) * e2 + (-10) * e3 + (-7) * e4 + (-3) * e5 + (-4) * e6 + (6) * e7 + (48) * e11 + (48) * e12 + (96) * e13 + (49) * e14 + (48) * e15 + (16) * e19 + (-24) * e20 + (-12) * e21 + (-12) * e22 + (-24) * e23 + (-12) * e24 + (16) * e27 + (-3) * e28 + (-1) * e31 + (-24) * e34 + (-4) * e37 + (6) * e38 + (-6) * e39 + (3) * e42 + (4) * e48 + (-2) * e52 + (6) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t51 : X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
      linear_combination (-3) * e0 + (-4) * e1 + (-5) * e2 + (-6) * e3 + (-5) * e4 + (-3) * e5 + (2) * e6 + (1) * e14 + (-1) * e28 + (-1) * e31 + (1) * e42 + (2) * e45 + (2) * e48 + (2) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t52 : X (blockCoordEquiv m (j0, 2), 2, 1) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (j0, 2), 2, 1) = 0 := by
      linear_combination (14) * e0 + (16) * e1 + (22) * e2 + (28) * e3 + (18) * e4 + (14) * e5 + (-8) * e6 + (4) * e7 + (-2) * e8 + (6) * e10 + (4) * e11 + (4) * e12 + (6) * e13 + (2) * e14 + (4) * e15 + (-6) * e17 + (16) * e20 + (3) * e21 + (3) * e22 + (6) * e23 + (3) * e24 + (-5) * e25 + (6) * e28 + (-6) * e29 + (2) * e30 + (4) * e31 + (-2) * e32 + (5) * e35 + (-4) * e38 + (2) * e40 + (-6) * e42 + (-8) * e45 + (2) * e46 + (-8) * e48 + (-2) * e49 + (-8) * e53
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t53 : X (blockCoordEquiv m (j0, 2), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (j0, 2), 2, 2) = 0 := by
      linear_combination (1) * e25
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  intro c a b
  fin_cases c <;> fin_cases a <;> fin_cases b <;> exact ⟨by assumption, by assumption⟩

set_option maxHeartbeats 4000000 in
theorem cellK_offK (h2 : (2 : K) ≠ 0) (i0 j0 : Fin m) (h : i0 ≠ j0) (X : BlockRow m → K)
    (hX : ∀ c, ∑ r, X r * blockJac i0 j0 (bilinLocal (specOffK (K := K) i0 j0)) r c = 0)
    (hS : ∀ c a b, X (blockCoordEquiv m (i0, c), a, b) = 0 ∧ X (blockCoordEquiv m (j0, c), a, b) = 0)
    (κ : Fin m) (hk1 : κ ≠ i0) (hk2 : κ ≠ j0) :
    ∀ c a b, X (blockCoordEquiv m (κ, c), a, b) = 0 := by
  have hS1 : ∀ c a b, X (blockCoordEquiv m (i0, c), a, b) = 0 := fun c a b => (hS c a b).1
  have hS2 : ∀ c a b, X (blockCoordEquiv m (j0, c), a, b) = 0 := fun c a b => (hS c a b).2
  have e0 : X (blockCoordEquiv m (κ, 0), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e1 : X (blockCoordEquiv m (κ, 1), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e2 : X (blockCoordEquiv m (κ, 2), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e3 : (2) * X (blockCoordEquiv m (κ, 0), 0, 0) + X (blockCoordEquiv m (κ, 0), 0, 1) + (2) * X (blockCoordEquiv m (κ, 1), 0, 0) + X (blockCoordEquiv m (κ, 1), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 0), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e4 : (2) * X (blockCoordEquiv m (κ, 0), 1, 0) + X (blockCoordEquiv m (κ, 0), 1, 1) + (2) * X (blockCoordEquiv m (κ, 1), 1, 0) + X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 0), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e5 : (2) * X (blockCoordEquiv m (κ, 0), 2, 0) + X (blockCoordEquiv m (κ, 0), 2, 1) + (2) * X (blockCoordEquiv m (κ, 1), 2, 0) + X (blockCoordEquiv m (κ, 1), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 0), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e6 : (-1) * X (blockCoordEquiv m (κ, 0), 1, 0) + X (blockCoordEquiv m (κ, 0), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 0), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e7 : (-1) * X (blockCoordEquiv m (κ, 0), 1, 1) + X (blockCoordEquiv m (κ, 0), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 0), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e8 : (-1) * X (blockCoordEquiv m (κ, 0), 1, 2) + X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 0), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e9 : X (blockCoordEquiv m (κ, 0), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e10 : X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e11 : X (blockCoordEquiv m (κ, 2), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e12 : (2) * X (blockCoordEquiv m (κ, 1), 0, 1) + X (blockCoordEquiv m (κ, 1), 0, 2) + (2) * X (blockCoordEquiv m (κ, 2), 0, 1) + X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 1), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e13 : (2) * X (blockCoordEquiv m (κ, 1), 1, 1) + X (blockCoordEquiv m (κ, 1), 1, 2) + (2) * X (blockCoordEquiv m (κ, 2), 1, 1) + X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 1), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e14 : (2) * X (blockCoordEquiv m (κ, 1), 2, 1) + X (blockCoordEquiv m (κ, 1), 2, 2) + (2) * X (blockCoordEquiv m (κ, 2), 2, 1) + X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 1), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e15 : X (blockCoordEquiv m (κ, 0), 0, 0) + (-1) * X (blockCoordEquiv m (κ, 0), 2, 0) + X (blockCoordEquiv m (κ, 2), 0, 0) + (-1) * X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 1), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e16 : X (blockCoordEquiv m (κ, 0), 0, 1) + (-1) * X (blockCoordEquiv m (κ, 0), 2, 1) + X (blockCoordEquiv m (κ, 2), 0, 1) + (-1) * X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 1), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e17 : X (blockCoordEquiv m (κ, 0), 0, 2) + (-1) * X (blockCoordEquiv m (κ, 0), 2, 2) + X (blockCoordEquiv m (κ, 2), 0, 2) + (-1) * X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 1), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e18 : X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e19 : X (blockCoordEquiv m (κ, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e20 : X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e21 : X (blockCoordEquiv m (κ, 0), 0, 0) + (2) * X (blockCoordEquiv m (κ, 0), 0, 2) + X (blockCoordEquiv m (κ, 1), 0, 0) + (2) * X (blockCoordEquiv m (κ, 1), 0, 2) + X (blockCoordEquiv m (κ, 2), 0, 0) + (2) * X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 2), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e22 : X (blockCoordEquiv m (κ, 0), 1, 0) + (2) * X (blockCoordEquiv m (κ, 0), 1, 2) + X (blockCoordEquiv m (κ, 1), 1, 0) + (2) * X (blockCoordEquiv m (κ, 1), 1, 2) + X (blockCoordEquiv m (κ, 2), 1, 0) + (2) * X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 2), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e23 : X (blockCoordEquiv m (κ, 0), 2, 0) + (2) * X (blockCoordEquiv m (κ, 0), 2, 2) + X (blockCoordEquiv m (κ, 1), 2, 0) + (2) * X (blockCoordEquiv m (κ, 1), 2, 2) + X (blockCoordEquiv m (κ, 2), 2, 0) + (2) * X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 2), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e24 : X (blockCoordEquiv m (κ, 2), 0, 0) + (-1) * X (blockCoordEquiv m (κ, 2), 1, 0) + X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 2), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e25 : X (blockCoordEquiv m (κ, 2), 0, 1) + (-1) * X (blockCoordEquiv m (κ, 2), 1, 1) + X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 2), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have e26 : X (blockCoordEquiv m (κ, 2), 0, 2) + (-1) * X (blockCoordEquiv m (κ, 2), 1, 2) + X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 2), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specOffK, sixK, PJaK, PJbK, PIaK, PIbK, QIaK, QIbK, QJaK, QJbK, WIaK, WIbK, WJaK, WJbK, UIK, VJK, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linear_combination h'
  have t0 : X (blockCoordEquiv m (κ, 0), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 0), 0, 0) = 0 := by
      linear_combination (1) * e0
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t1 : X (blockCoordEquiv m (κ, 0), 0, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 0), 0, 1) = 0 := by
      linear_combination (4) * e2 + (2) * e4 + (-2) * e5 + (3) * e7 + (-8) * e8 + (1) * e9 + (-18) * e10 + (-17) * e11 + (8) * e13 + (1) * e14 + (1) * e16 + (-9) * e19 + (-9) * e20 + (-4) * e22 + (4) * e23 + (-4) * e24 + (-1) * e25
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t2 : X (blockCoordEquiv m (κ, 0), 0, 2) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 0), 0, 2) = 0 := by
      linear_combination (-9) * e0 + (-9) * e1 + (-25) * e2 + (4) * e3 + (-12) * e4 + (12) * e5 + (-16) * e7 + (48) * e8 + (-4) * e9 + (108) * e10 + (104) * e11 + (-2) * e12 + (-48) * e13 + (-6) * e14 + (-4) * e16 + (54) * e19 + (54) * e20 + (1) * e21 + (24) * e22 + (-24) * e23 + (24) * e24 + (8) * e25
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t3 : X (blockCoordEquiv m (κ, 0), 1, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 0), 1, 0) = 0 := by
      linear_combination (2) * e0 + (4) * e2 + (1) * e4 + (-2) * e6 + (-4) * e8 + (-1) * e9 + (-9) * e10 + (-8) * e11 + (4) * e13 + (-2) * e15 + (4) * e18 + (-2) * e22 + (-2) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t4 : X (blockCoordEquiv m (κ, 0), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 0), 1, 1) = 0 := by
      linear_combination (1) * e9
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t5 : X (blockCoordEquiv m (κ, 0), 1, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 0), 1, 2) = 0 := by
      linear_combination (-1) * e8 + (1) * e18
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t6 : X (blockCoordEquiv m (κ, 0), 2, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 0), 2, 0) = 0 := by
      linear_combination (2) * e0 + (4) * e2 + (1) * e4 + (-4) * e8 + (-1) * e9 + (-9) * e10 + (-8) * e11 + (4) * e13 + (-2) * e15 + (4) * e18 + (-2) * e22 + (-2) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t7 : X (blockCoordEquiv m (κ, 0), 2, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 0), 2, 1) = 0 := by
      linear_combination (1) * e7 + (1) * e9
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t8 : X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
      linear_combination (1) * e18
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t9 : X (blockCoordEquiv m (κ, 1), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 0, 0) = 0 := by
      linear_combination (1) * e1
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t10 : X (blockCoordEquiv m (κ, 1), 0, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 0, 1) = 0 := by
      linear_combination (-2) * e0 + (-2) * e1 + (-4) * e2 + (1) * e3 + (-2) * e4 + (2) * e5 + (-3) * e7 + (8) * e8 + (-1) * e9 + (18) * e10 + (17) * e11 + (-8) * e13 + (-1) * e14 + (-1) * e16 + (9) * e19 + (9) * e20 + (4) * e22 + (-4) * e23 + (4) * e24 + (1) * e25
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t11 : X (blockCoordEquiv m (κ, 1), 0, 2) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 1), 0, 2) = 0 := by
      linear_combination (-1) * e0 + (-1) * e1 + (-1) * e2 + (-2) * e17 + (-2) * e18 + (-2) * e20 + (1) * e21
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t12 : X (blockCoordEquiv m (κ, 1), 1, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 1, 0) = 0 := by
      linear_combination (-1) * e0 + (-2) * e2 + (1) * e6 + (2) * e8 + (4) * e10 + (4) * e11 + (-2) * e13 + (1) * e15 + (-2) * e18 + (1) * e22 + (1) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t13 : X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
      linear_combination (1) * e10
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t14 : X (blockCoordEquiv m (κ, 1), 1, 2) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 1), 1, 2) = 0 := by
      linear_combination (-9) * e0 + (-9) * e1 + (-25) * e2 + (4) * e3 + (-12) * e4 + (12) * e5 + (-16) * e7 + (48) * e8 + (-4) * e9 + (104) * e10 + (100) * e11 + (-2) * e12 + (-46) * e13 + (-6) * e14 + (-4) * e16 + (-2) * e17 + (-2) * e18 + (54) * e19 + (50) * e20 + (1) * e21 + (24) * e22 + (-24) * e23 + (24) * e24 + (8) * e25 + (2) * e26
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t15 : X (blockCoordEquiv m (κ, 1), 2, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 2, 0) = 0 := by
      linear_combination (-1) * e0 + (-1) * e2 + (1) * e15 + (-2) * e18 + (-2) * e19 + (-2) * e20 + (1) * e23
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t16 : X (blockCoordEquiv m (κ, 1), 2, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 2, 1) = 0 := by
      linear_combination (-2) * e2 + (-1) * e4 + (1) * e5 + (-1) * e7 + (4) * e8 + (9) * e10 + (8) * e11 + (-4) * e13 + (4) * e19 + (4) * e20 + (2) * e22 + (-2) * e23 + (2) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t17 : X (blockCoordEquiv m (κ, 1), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 2, 2) = 0 := by
      linear_combination (1) * e19
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t18 : X (blockCoordEquiv m (κ, 2), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 2), 0, 0) = 0 := by
      linear_combination (1) * e2
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t19 : X (blockCoordEquiv m (κ, 2), 0, 1) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 2), 0, 1) = 0 := by
      linear_combination (-4) * e2 + (-2) * e4 + (2) * e5 + (-2) * e7 + (8) * e8 + (18) * e10 + (18) * e11 + (-8) * e13 + (-1) * e14 + (9) * e19 + (9) * e20 + (4) * e22 + (-4) * e23 + (4) * e24 + (2) * e25
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t20 : X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
      linear_combination (9) * e0 + (9) * e1 + (25) * e2 + (-4) * e3 + (12) * e4 + (-12) * e5 + (16) * e7 + (-48) * e8 + (4) * e9 + (-108) * e10 + (-104) * e11 + (2) * e12 + (48) * e13 + (6) * e14 + (4) * e16 + (2) * e17 + (2) * e18 + (-54) * e19 + (-52) * e20 + (-1) * e21 + (-24) * e22 + (24) * e23 + (-24) * e24 + (-8) * e25
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t21 : X (blockCoordEquiv m (κ, 2), 1, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 2), 1, 0) = 0 := by
      linear_combination (-1) * e4 + (4) * e8 + (1) * e9 + (9) * e10 + (8) * e11 + (-4) * e13 + (-4) * e18 + (2) * e22
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t22 : X (blockCoordEquiv m (κ, 2), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 2), 1, 1) = 0 := by
      linear_combination (1) * e11
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t23 : X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
      linear_combination (9) * e0 + (9) * e1 + (25) * e2 + (-4) * e3 + (12) * e4 + (-12) * e5 + (16) * e7 + (-48) * e8 + (4) * e9 + (-108) * e10 + (-104) * e11 + (2) * e12 + (48) * e13 + (6) * e14 + (4) * e16 + (2) * e17 + (2) * e18 + (-54) * e19 + (-50) * e20 + (-1) * e21 + (-24) * e22 + (24) * e23 + (-24) * e24 + (-8) * e25 + (-2) * e26
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t24 : X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
      linear_combination (-2) * e2 + (-1) * e4 + (4) * e8 + (1) * e9 + (9) * e10 + (8) * e11 + (-4) * e13 + (-4) * e18 + (2) * e22 + (2) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t25 : X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
      linear_combination (4) * e2 + (2) * e4 + (-2) * e5 + (2) * e7 + (-8) * e8 + (-18) * e10 + (-16) * e11 + (8) * e13 + (1) * e14 + (-9) * e19 + (-9) * e20 + (-4) * e22 + (4) * e23 + (-4) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t26 : X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
      linear_combination (1) * e20
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  intro c a b
  fin_cases c <;> fin_cases a <;> fin_cases b <;> assumption

set_option maxHeartbeats 4000000 in
theorem cellS_diagK (h2 : (2 : K) ≠ 0) (i0 : Fin m) (X : BlockRow m → K)
    (hX : ∀ c, ∑ r, X r * blockJac i0 i0 (bilinLocal (specDiagK (K := K) i0)) r c = 0) :
    ∀ c a b, X (blockCoordEquiv m (i0, c), a, b) = 0 := by
  have e0 : X (blockCoordEquiv m (i0, 0), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e1 : X (blockCoordEquiv m (i0, 1), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e2 : X (blockCoordEquiv m (i0, 2), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e3 : X (blockCoordEquiv m (i0, 0), 1, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e4 : X (blockCoordEquiv m (i0, 0), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e5 : X (blockCoordEquiv m (i0, 0), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e6 : X (blockCoordEquiv m (i0, 0), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e7 : X (blockCoordEquiv m (i0, 0), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e8 : X (blockCoordEquiv m (i0, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e9 : X (blockCoordEquiv m (i0, 2), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e10 : X (blockCoordEquiv m (i0, 1), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e11 : X (blockCoordEquiv m (i0, 1), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e12 : X (blockCoordEquiv m (i0, 1), 1, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e13 : X (blockCoordEquiv m (i0, 1), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e14 : X (blockCoordEquiv m (i0, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e15 : X (blockCoordEquiv m (i0, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e16 : X (blockCoordEquiv m (i0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e17 : X (blockCoordEquiv m (i0, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e18 : X (blockCoordEquiv m (i0, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e19 : X (blockCoordEquiv m (i0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e20 : X (blockCoordEquiv m (i0, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e21 : X (blockCoordEquiv m (i0, 2), 0, 1) = 0 := by
    have h' := hX (Sum.inr (i0, 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e22 : X (blockCoordEquiv m (i0, 0), 0, 0) + X (blockCoordEquiv m (i0, 0), 0, 1) + X (blockCoordEquiv m (i0, 0), 0, 2) + X (blockCoordEquiv m (i0, 0), 1, 0) + X (blockCoordEquiv m (i0, 0), 1, 1) + X (blockCoordEquiv m (i0, 0), 1, 2) + X (blockCoordEquiv m (i0, 0), 2, 0) + X (blockCoordEquiv m (i0, 0), 2, 1) + X (blockCoordEquiv m (i0, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e23 : X (blockCoordEquiv m (i0, 1), 0, 0) + X (blockCoordEquiv m (i0, 1), 0, 1) + X (blockCoordEquiv m (i0, 1), 0, 2) + X (blockCoordEquiv m (i0, 1), 1, 0) + X (blockCoordEquiv m (i0, 1), 1, 1) + X (blockCoordEquiv m (i0, 1), 1, 2) + X (blockCoordEquiv m (i0, 1), 2, 0) + X (blockCoordEquiv m (i0, 1), 2, 1) + X (blockCoordEquiv m (i0, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e24 : X (blockCoordEquiv m (i0, 2), 0, 0) + X (blockCoordEquiv m (i0, 2), 0, 1) + X (blockCoordEquiv m (i0, 2), 0, 2) + X (blockCoordEquiv m (i0, 2), 1, 0) + X (blockCoordEquiv m (i0, 2), 1, 1) + X (blockCoordEquiv m (i0, 2), 1, 2) + X (blockCoordEquiv m (i0, 2), 2, 0) + X (blockCoordEquiv m (i0, 2), 2, 1) + X (blockCoordEquiv m (i0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e25 : X (blockCoordEquiv m (i0, 0), 0, 0) + X (blockCoordEquiv m (i0, 0), 0, 1) + X (blockCoordEquiv m (i0, 0), 0, 2) + X (blockCoordEquiv m (i0, 1), 0, 0) + X (blockCoordEquiv m (i0, 1), 0, 1) + X (blockCoordEquiv m (i0, 1), 0, 2) + X (blockCoordEquiv m (i0, 2), 0, 0) + X (blockCoordEquiv m (i0, 2), 0, 1) + X (blockCoordEquiv m (i0, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 1), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have e26 : X (blockCoordEquiv m (i0, 0), 1, 0) + X (blockCoordEquiv m (i0, 0), 1, 1) + X (blockCoordEquiv m (i0, 0), 1, 2) + X (blockCoordEquiv m (i0, 1), 1, 0) + X (blockCoordEquiv m (i0, 1), 1, 1) + X (blockCoordEquiv m (i0, 1), 1, 2) + X (blockCoordEquiv m (i0, 2), 1, 0) + X (blockCoordEquiv m (i0, 2), 1, 1) + X (blockCoordEquiv m (i0, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 1), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK] at h'
    linear_combination h'
  have t0 : X (blockCoordEquiv m (i0, 0), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 0, 0) = 0 := by
      linear_combination (1) * e0
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t1 : X (blockCoordEquiv m (i0, 0), 0, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 0, 1) = 0 := by
      linear_combination (1) * e5
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t2 : X (blockCoordEquiv m (i0, 0), 0, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 0, 2) = 0 := by
      linear_combination (1) * e6
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t3 : X (blockCoordEquiv m (i0, 0), 1, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 1, 0) = 0 := by
      linear_combination (1) * e3
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t4 : X (blockCoordEquiv m (i0, 0), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 1, 1) = 0 := by
      linear_combination (1) * e7
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t5 : X (blockCoordEquiv m (i0, 0), 1, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 1, 2) = 0 := by
      linear_combination (1) * e2 + (-1) * e3 + (-1) * e7 + (-1) * e8 + (-1) * e12 + (-1) * e13 + (1) * e16 + (1) * e17 + (1) * e19 + (1) * e20 + (1) * e21 + (-1) * e24 + (1) * e26
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t6 : X (blockCoordEquiv m (i0, 0), 2, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 2, 0) = 0 := by
      linear_combination (1) * e4
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t7 : X (blockCoordEquiv m (i0, 0), 2, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 2, 1) = 0 := by
      linear_combination (-1) * e0 + (-1) * e2 + (-1) * e4 + (-1) * e5 + (-1) * e6 + (1) * e8 + (1) * e12 + (1) * e13 + (-1) * e14 + (-1) * e16 + (-1) * e17 + (-1) * e19 + (-1) * e20 + (-1) * e21 + (1) * e22 + (1) * e24 + (-1) * e26
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t8 : X (blockCoordEquiv m (i0, 0), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 0), 2, 2) = 0 := by
      linear_combination (1) * e14
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t9 : X (blockCoordEquiv m (i0, 1), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 0, 0) = 0 := by
      linear_combination (1) * e1
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t10 : X (blockCoordEquiv m (i0, 1), 0, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 0, 1) = 0 := by
      linear_combination (1) * e10
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t11 : X (blockCoordEquiv m (i0, 1), 0, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 0, 2) = 0 := by
      linear_combination (-1) * e0 + (-1) * e1 + (-1) * e2 + (-1) * e5 + (-1) * e6 + (-1) * e10 + (-1) * e17 + (-1) * e21 + (1) * e25
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t12 : X (blockCoordEquiv m (i0, 1), 1, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 1, 0) = 0 := by
      linear_combination (1) * e12
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t13 : X (blockCoordEquiv m (i0, 1), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 1, 1) = 0 := by
      linear_combination (1) * e8
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t14 : X (blockCoordEquiv m (i0, 1), 1, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 1, 2) = 0 := by
      linear_combination (1) * e13
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t15 : X (blockCoordEquiv m (i0, 1), 2, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 2, 0) = 0 := by
      linear_combination (1) * e0 + (1) * e2 + (1) * e5 + (1) * e6 + (-1) * e8 + (-1) * e11 + (-1) * e12 + (-1) * e13 + (-1) * e15 + (1) * e17 + (1) * e21 + (1) * e23 + (-1) * e25
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t16 : X (blockCoordEquiv m (i0, 1), 2, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 2, 1) = 0 := by
      linear_combination (1) * e11
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t17 : X (blockCoordEquiv m (i0, 1), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 1), 2, 2) = 0 := by
      linear_combination (1) * e15
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t18 : X (blockCoordEquiv m (i0, 2), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 0, 0) = 0 := by
      linear_combination (1) * e2
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t19 : X (blockCoordEquiv m (i0, 2), 0, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 0, 1) = 0 := by
      linear_combination (1) * e21
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t20 : X (blockCoordEquiv m (i0, 2), 0, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 0, 2) = 0 := by
      linear_combination (1) * e17
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t21 : X (blockCoordEquiv m (i0, 2), 1, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 1, 0) = 0 := by
      linear_combination (-1) * e2 + (-1) * e9 + (-1) * e16 + (-1) * e17 + (-1) * e18 + (-1) * e19 + (-1) * e20 + (-1) * e21 + (1) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t22 : X (blockCoordEquiv m (i0, 2), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 1, 1) = 0 := by
      linear_combination (1) * e9
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t23 : X (blockCoordEquiv m (i0, 2), 1, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 1, 2) = 0 := by
      linear_combination (1) * e18
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t24 : X (blockCoordEquiv m (i0, 2), 2, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 2, 0) = 0 := by
      linear_combination (1) * e19
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t25 : X (blockCoordEquiv m (i0, 2), 2, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 2, 1) = 0 := by
      linear_combination (1) * e20
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t26 : X (blockCoordEquiv m (i0, 2), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (i0, 2), 2, 2) = 0 := by
      linear_combination (1) * e16
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  intro c a b
  fin_cases c <;> fin_cases a <;> fin_cases b <;> assumption

set_option maxHeartbeats 4000000 in
theorem cellK_diagK (h2 : (2 : K) ≠ 0) (i0 : Fin m) (X : BlockRow m → K)
    (hX : ∀ c, ∑ r, X r * blockJac i0 i0 (bilinLocal (specDiagK (K := K) i0)) r c = 0)
    (hS1 : ∀ c a b, X (blockCoordEquiv m (i0, c), a, b) = 0)
    (κ : Fin m) (hk1 : κ ≠ i0) :
    ∀ c a b, X (blockCoordEquiv m (κ, c), a, b) = 0 := by
  have e0 : X (blockCoordEquiv m (κ, 0), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e1 : X (blockCoordEquiv m (κ, 1), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e2 : X (blockCoordEquiv m (κ, 2), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e3 : (2) * X (blockCoordEquiv m (κ, 0), 0, 0) + X (blockCoordEquiv m (κ, 0), 0, 1) + (2) * X (blockCoordEquiv m (κ, 1), 0, 0) + X (blockCoordEquiv m (κ, 1), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 0), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e4 : (2) * X (blockCoordEquiv m (κ, 0), 1, 0) + X (blockCoordEquiv m (κ, 0), 1, 1) + (2) * X (blockCoordEquiv m (κ, 1), 1, 0) + X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 0), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e5 : (2) * X (blockCoordEquiv m (κ, 0), 2, 0) + X (blockCoordEquiv m (κ, 0), 2, 1) + (2) * X (blockCoordEquiv m (κ, 1), 2, 0) + X (blockCoordEquiv m (κ, 1), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 0), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e6 : (-1) * X (blockCoordEquiv m (κ, 0), 1, 0) + X (blockCoordEquiv m (κ, 0), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 0), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e7 : (-1) * X (blockCoordEquiv m (κ, 0), 1, 1) + X (blockCoordEquiv m (κ, 0), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 0), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e8 : (-1) * X (blockCoordEquiv m (κ, 0), 1, 2) + X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 0), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e9 : X (blockCoordEquiv m (κ, 0), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e10 : X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e11 : X (blockCoordEquiv m (κ, 2), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e12 : (2) * X (blockCoordEquiv m (κ, 1), 0, 1) + X (blockCoordEquiv m (κ, 1), 0, 2) + (2) * X (blockCoordEquiv m (κ, 2), 0, 1) + X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 1), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e13 : (2) * X (blockCoordEquiv m (κ, 1), 1, 1) + X (blockCoordEquiv m (κ, 1), 1, 2) + (2) * X (blockCoordEquiv m (κ, 2), 1, 1) + X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 1), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e14 : (2) * X (blockCoordEquiv m (κ, 1), 2, 1) + X (blockCoordEquiv m (κ, 1), 2, 2) + (2) * X (blockCoordEquiv m (κ, 2), 2, 1) + X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 1), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e15 : X (blockCoordEquiv m (κ, 0), 0, 0) + (-1) * X (blockCoordEquiv m (κ, 0), 2, 0) + X (blockCoordEquiv m (κ, 2), 0, 0) + (-1) * X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 1), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e16 : X (blockCoordEquiv m (κ, 0), 0, 1) + (-1) * X (blockCoordEquiv m (κ, 0), 2, 1) + X (blockCoordEquiv m (κ, 2), 0, 1) + (-1) * X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 1), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e17 : X (blockCoordEquiv m (κ, 0), 0, 2) + (-1) * X (blockCoordEquiv m (κ, 0), 2, 2) + X (blockCoordEquiv m (κ, 2), 0, 2) + (-1) * X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 1), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e18 : X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 0))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e19 : X (blockCoordEquiv m (κ, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 1))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e20 : X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 2))))
    rw [colC_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e21 : X (blockCoordEquiv m (κ, 0), 0, 0) + (2) * X (blockCoordEquiv m (κ, 0), 0, 2) + X (blockCoordEquiv m (κ, 1), 0, 0) + (2) * X (blockCoordEquiv m (κ, 1), 0, 2) + X (blockCoordEquiv m (κ, 2), 0, 0) + (2) * X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 2), Sum.inl 0)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e22 : X (blockCoordEquiv m (κ, 0), 1, 0) + (2) * X (blockCoordEquiv m (κ, 0), 1, 2) + X (blockCoordEquiv m (κ, 1), 1, 0) + (2) * X (blockCoordEquiv m (κ, 1), 1, 2) + X (blockCoordEquiv m (κ, 2), 1, 0) + (2) * X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 2), Sum.inl 1)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e23 : X (blockCoordEquiv m (κ, 0), 2, 0) + (2) * X (blockCoordEquiv m (κ, 0), 2, 2) + X (blockCoordEquiv m (κ, 1), 2, 0) + (2) * X (blockCoordEquiv m (κ, 1), 2, 2) + X (blockCoordEquiv m (κ, 2), 2, 0) + (2) * X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 2), Sum.inl 2)
    rw [colA_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e24 : X (blockCoordEquiv m (κ, 2), 0, 0) + (-1) * X (blockCoordEquiv m (κ, 2), 1, 0) + X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 2), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e25 : X (blockCoordEquiv m (κ, 2), 0, 1) + (-1) * X (blockCoordEquiv m (κ, 2), 1, 1) + X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 2), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have e26 : X (blockCoordEquiv m (κ, 2), 0, 2) + (-1) * X (blockCoordEquiv m (κ, 2), 1, 2) + X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 2), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    simp only [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, Matrix.cons_val, eq_self_iff_true, ite_true, ite_false, true_and, and_true, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add, I3K, FpK, GpK, YvK, ZvK, specDiagK, UDK, VDK, WDK, hk1, Ne.symm hk1, hS1] at h'
    linear_combination h'
  have t0 : X (blockCoordEquiv m (κ, 0), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 0), 0, 0) = 0 := by
      linear_combination (1) * e0
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t1 : X (blockCoordEquiv m (κ, 0), 0, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 0), 0, 1) = 0 := by
      linear_combination (4) * e2 + (2) * e4 + (-2) * e5 + (3) * e7 + (-8) * e8 + (1) * e9 + (-18) * e10 + (-17) * e11 + (8) * e13 + (1) * e14 + (1) * e16 + (-9) * e19 + (-9) * e20 + (-4) * e22 + (4) * e23 + (-4) * e24 + (-1) * e25
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t2 : X (blockCoordEquiv m (κ, 0), 0, 2) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 0), 0, 2) = 0 := by
      linear_combination (-9) * e0 + (-9) * e1 + (-25) * e2 + (4) * e3 + (-12) * e4 + (12) * e5 + (-16) * e7 + (48) * e8 + (-4) * e9 + (108) * e10 + (104) * e11 + (-2) * e12 + (-48) * e13 + (-6) * e14 + (-4) * e16 + (54) * e19 + (54) * e20 + (1) * e21 + (24) * e22 + (-24) * e23 + (24) * e24 + (8) * e25
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t3 : X (blockCoordEquiv m (κ, 0), 1, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 0), 1, 0) = 0 := by
      linear_combination (2) * e0 + (4) * e2 + (1) * e4 + (-2) * e6 + (-4) * e8 + (-1) * e9 + (-9) * e10 + (-8) * e11 + (4) * e13 + (-2) * e15 + (4) * e18 + (-2) * e22 + (-2) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t4 : X (blockCoordEquiv m (κ, 0), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 0), 1, 1) = 0 := by
      linear_combination (1) * e9
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t5 : X (blockCoordEquiv m (κ, 0), 1, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 0), 1, 2) = 0 := by
      linear_combination (-1) * e8 + (1) * e18
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t6 : X (blockCoordEquiv m (κ, 0), 2, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 0), 2, 0) = 0 := by
      linear_combination (2) * e0 + (4) * e2 + (1) * e4 + (-4) * e8 + (-1) * e9 + (-9) * e10 + (-8) * e11 + (4) * e13 + (-2) * e15 + (4) * e18 + (-2) * e22 + (-2) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t7 : X (blockCoordEquiv m (κ, 0), 2, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 0), 2, 1) = 0 := by
      linear_combination (1) * e7 + (1) * e9
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t8 : X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
      linear_combination (1) * e18
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t9 : X (blockCoordEquiv m (κ, 1), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 0, 0) = 0 := by
      linear_combination (1) * e1
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t10 : X (blockCoordEquiv m (κ, 1), 0, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 0, 1) = 0 := by
      linear_combination (-2) * e0 + (-2) * e1 + (-4) * e2 + (1) * e3 + (-2) * e4 + (2) * e5 + (-3) * e7 + (8) * e8 + (-1) * e9 + (18) * e10 + (17) * e11 + (-8) * e13 + (-1) * e14 + (-1) * e16 + (9) * e19 + (9) * e20 + (4) * e22 + (-4) * e23 + (4) * e24 + (1) * e25
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t11 : X (blockCoordEquiv m (κ, 1), 0, 2) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 1), 0, 2) = 0 := by
      linear_combination (-1) * e0 + (-1) * e1 + (-1) * e2 + (-2) * e17 + (-2) * e18 + (-2) * e20 + (1) * e21
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t12 : X (blockCoordEquiv m (κ, 1), 1, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 1, 0) = 0 := by
      linear_combination (-1) * e0 + (-2) * e2 + (1) * e6 + (2) * e8 + (4) * e10 + (4) * e11 + (-2) * e13 + (1) * e15 + (-2) * e18 + (1) * e22 + (1) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t13 : X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
      linear_combination (1) * e10
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t14 : X (blockCoordEquiv m (κ, 1), 1, 2) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 1), 1, 2) = 0 := by
      linear_combination (-9) * e0 + (-9) * e1 + (-25) * e2 + (4) * e3 + (-12) * e4 + (12) * e5 + (-16) * e7 + (48) * e8 + (-4) * e9 + (104) * e10 + (100) * e11 + (-2) * e12 + (-46) * e13 + (-6) * e14 + (-4) * e16 + (-2) * e17 + (-2) * e18 + (54) * e19 + (50) * e20 + (1) * e21 + (24) * e22 + (-24) * e23 + (24) * e24 + (8) * e25 + (2) * e26
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t15 : X (blockCoordEquiv m (κ, 1), 2, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 2, 0) = 0 := by
      linear_combination (-1) * e0 + (-1) * e2 + (1) * e15 + (-2) * e18 + (-2) * e19 + (-2) * e20 + (1) * e23
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t16 : X (blockCoordEquiv m (κ, 1), 2, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 2, 1) = 0 := by
      linear_combination (-2) * e2 + (-1) * e4 + (1) * e5 + (-1) * e7 + (4) * e8 + (9) * e10 + (8) * e11 + (-4) * e13 + (4) * e19 + (4) * e20 + (2) * e22 + (-2) * e23 + (2) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t17 : X (blockCoordEquiv m (κ, 1), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 1), 2, 2) = 0 := by
      linear_combination (1) * e19
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t18 : X (blockCoordEquiv m (κ, 2), 0, 0) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 2), 0, 0) = 0 := by
      linear_combination (1) * e2
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t19 : X (blockCoordEquiv m (κ, 2), 0, 1) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 2), 0, 1) = 0 := by
      linear_combination (-4) * e2 + (-2) * e4 + (2) * e5 + (-2) * e7 + (8) * e8 + (18) * e10 + (18) * e11 + (-8) * e13 + (-1) * e14 + (9) * e19 + (9) * e20 + (4) * e22 + (-4) * e23 + (4) * e24 + (2) * e25
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t20 : X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
      linear_combination (9) * e0 + (9) * e1 + (25) * e2 + (-4) * e3 + (12) * e4 + (-12) * e5 + (16) * e7 + (-48) * e8 + (4) * e9 + (-108) * e10 + (-104) * e11 + (2) * e12 + (48) * e13 + (6) * e14 + (4) * e16 + (2) * e17 + (2) * e18 + (-54) * e19 + (-52) * e20 + (-1) * e21 + (-24) * e22 + (24) * e23 + (-24) * e24 + (-8) * e25
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t21 : X (blockCoordEquiv m (κ, 2), 1, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 2), 1, 0) = 0 := by
      linear_combination (-1) * e4 + (4) * e8 + (1) * e9 + (9) * e10 + (8) * e11 + (-4) * e13 + (-4) * e18 + (2) * e22
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t22 : X (blockCoordEquiv m (κ, 2), 1, 1) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 2), 1, 1) = 0 := by
      linear_combination (1) * e11
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t23 : X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
      linear_combination (9) * e0 + (9) * e1 + (25) * e2 + (-4) * e3 + (12) * e4 + (-12) * e5 + (16) * e7 + (-48) * e8 + (4) * e9 + (-108) * e10 + (-104) * e11 + (2) * e12 + (48) * e13 + (6) * e14 + (4) * e16 + (2) * e17 + (2) * e18 + (-54) * e19 + (-50) * e20 + (-1) * e21 + (-24) * e22 + (24) * e23 + (-24) * e24 + (-8) * e25 + (-2) * e26
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t24 : X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
      linear_combination (-2) * e2 + (-1) * e4 + (4) * e8 + (1) * e9 + (9) * e10 + (8) * e11 + (-4) * e13 + (-4) * e18 + (2) * e22 + (2) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t25 : X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
    have hD : (2 : K) ^ 1 * X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
      linear_combination (4) * e2 + (2) * e4 + (-2) * e5 + (2) * e7 + (-8) * e8 + (-18) * e10 + (-16) * e11 + (8) * e13 + (1) * e14 + (-9) * e19 + (-9) * e20 + (-4) * e22 + (4) * e23 + (-4) * e24
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  have t26 : X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have hD : (2 : K) ^ 0 * X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
      linear_combination (1) * e20
    exact (mul_eq_zero.mp hD).resolve_left (pow_ne_zero _ h2)
  intro c a b
  fin_cases c <;> fin_cases a <;> fin_cases b <;> assumption

theorem cell_surj_offK (h2 : (2 : K) ≠ 0) (i0 j0 : Fin m) (h : i0 ≠ j0) :
    Function.Surjective (blockJac i0 j0 (bilinLocal (specOffK (K := K) i0 j0))).mulVec := by
  classical
  apply matrix_surjective_of_annihilator
  intro X hX
  have hS := cellS_offK h2 i0 j0 h X hX
  funext r
  obtain ⟨k, a, b⟩ := r
  obtain ⟨⟨κ, c⟩, rfl⟩ := (blockCoordEquiv m).surjective k
  by_cases h1 : κ = i0
  · subst h1; exact (hS c a b).1
  by_cases h2' : κ = j0
  · subst h2'; exact (hS c a b).2
  exact cellK_offK h2 i0 j0 h X hX hS κ h1 h2' c a b

theorem cell_surj_diagK (h2 : (2 : K) ≠ 0) (i0 : Fin m) :
    Function.Surjective (blockJac i0 i0 (bilinLocal (specDiagK (K := K) i0))).mulVec := by
  classical
  apply matrix_surjective_of_annihilator
  intro X hX
  have hS := cellS_diagK h2 i0 X hX
  funext r
  obtain ⟨k, a, b⟩ := r
  obtain ⟨⟨κ, c⟩, rfl⟩ := (blockCoordEquiv m).surjective k
  by_cases h1 : κ = i0
  · subst h1; exact hS c a b
  exact cellK_diagK h2 i0 X hX hS κ h1 c a b

/-- The specialization used for the cell `(i0, j0)`, over `K`. -/
def specCellK (i0 j0 : Fin m) : BIdx m → K :=
  if i0 = j0 then specDiagK i0 else specOffK i0 j0

theorem cell_surjK (h2 : (2 : K) ≠ 0) (i0 j0 : Fin m) :
    Function.Surjective (blockJac i0 j0 (bilinLocal (specCellK (K := K) i0 j0))).mulVec := by
  unfold specCellK
  split_ifs with h
  · subst h; exact cell_surj_diagK h2 i0
  · exact cell_surj_offK h2 i0 j0 h

end MaxrankLinearErrorFull
