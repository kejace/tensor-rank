module

public import MaxrankLinearErrorFull.Columns

/-!
# Explicit specializations of a cell

For each cell `(i0, j0)` an explicit rational specialization of the bilinear
family makes the cell Jacobian surjective. The annihilator is eliminated in
two steps: first on the coordinates of the blocks `i0` and `j0` of the third
factor (the seeds B54 and D27 of the paper), then on every other block (A27).
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
open TensorRankCore BMAsymptotics

variable {m : ℕ}

def I3 : Fin 3 → Fin 3 → ℚ := ![![1, 0, 0], ![0, 1, 0], ![0, 0, 1]]
def Fp : Fin 3 → Fin 3 → ℚ := ![![-1, -1, 1], ![1, -1, -1], ![1, -1, 0]]
def Gp : Fin 3 → Fin 3 → ℚ := ![![1, 1, 0], ![0, 1, 1], ![1, 0, 1]]
def Yv : Fin 3 → Fin 3 → ℚ := ![![1, 0, 0], ![1, 0, 1], ![0, 0, 1]]
def Zv : Fin 3 → Fin 3 → ℚ := ![![1, 1, 0], ![0, 1, 1], ![1, 1, 1]]
def PJa : Fin 3 → Fin 3 → ℚ := ![![0, 0, 0], ![0, 0, 1], ![1, 1, 0]]
def PJb : Fin 3 → Fin 3 → ℚ := ![![0, 1, 0], ![1, 0, 0], ![1, 1, 0]]
def PIa : Fin 3 → Fin 3 → ℚ := ![![1, 0, 0], ![1, 0, 1], ![1, 0, 0]]
def PIb : Fin 3 → Fin 3 → ℚ := ![![1, 1, 0], ![1, 0, 0], ![0, 1, 0]]
def QIa : Fin 3 → Fin 3 → ℚ := ![![1, 0, 0], ![0, 0, 0], ![0, 1, 1]]
def QIb : Fin 3 → Fin 3 → ℚ := ![![0, 0, 1], ![1, 1, 1], ![1, 0, 1]]
def QJa : Fin 3 → Fin 3 → ℚ := ![![0, 0, 0], ![0, 1, 0], ![1, 0, 1]]
def QJb : Fin 3 → Fin 3 → ℚ := ![![0, 0, 0], ![1, 1, 1], ![1, 0, 0]]
def WIa : Fin 2 → Fin 3 → ℚ := ![![0, 1, 1], ![1, 0, 0]]
def WIb : Fin 2 → Fin 3 → ℚ := ![![1, 1, 0], ![0, 1, 1]]
def WJa : Fin 2 → Fin 3 → ℚ := ![![0, 0, 0], ![0, 0, 1]]
def WJb : Fin 2 → Fin 3 → ℚ := ![![1, 0, 1], ![0, 0, 0]]
def UI : Fin 2 → Fin 3 → ℚ := ![![1, 1, 0], ![1, 1, 0]]
def VJ : Fin 2 → Fin 3 → ℚ := ![![1, 0, 0], ![0, 1, 1]]
def UD : Fin 2 → Fin 3 → ℚ := ![![1, 0, 0], ![1, 1, 1]]
def VD : Fin 2 → Fin 3 → ℚ := ![![0, 1, 0], ![1, 1, 1]]
def WD : Fin 2 → Fin 3 → ℚ := ![![0, 0, 1], ![1, 1, 1]]

/-- A vector supported on the blocks `i0` and `j0`. -/
def six (i0 j0 : Fin m) (v₁ v₂ : Fin 3 → ℚ) (k : Fin (3 * m)) : ℚ :=
  extendBlock i0 v₁ k + extendBlock j0 v₂ k

/-- Specialization for an off-diagonal cell `(i0, j0)`. -/
def specOff (i0 j0 : Fin m) : BIdx m → ℚ
  | .lam j => if j = j0 then 0 else 1
  | .mu i => if i = i0 then 0 else 1
  | .f i s a => if i = i0 then I3 s a else 0
  | .f' i s a => if i = i0 then Fp s a else 0
  | .g j s b => if j = j0 then I3 s b else 0
  | .g' j s b => if j = j0 then Gp s b else 0
  | .p s j k => if j = j0 then six i0 j0 (PJa s) (PJb s) k
      else if j = i0 then six i0 j0 (PIa s) (PIb s) k else extendBlock j (Yv s) k
  | .q s i k => if i = i0 then six i0 j0 (QIa s) (QIb s) k
      else if i = j0 then six i0 j0 (QJa s) (QJb s) k else extendBlock i (Zv s) k
  | .u i t a => if i = i0 then UI t a else 0
  | .v i t b => if i = j0 then VJ t b else 0
  | .w i t k => if i = i0 then six i0 j0 (WIa t) (WIb t) k
      else if i = j0 then six i0 j0 (WJa t) (WJb t) k else 0

/-- Specialization for a diagonal cell `(i0, i0)`. -/
def specDiag (i0 : Fin m) : BIdx m → ℚ
  | .lam j => if j = i0 then 0 else 1
  | .mu i => if i = i0 then 0 else 1
  | .f i s a => if i = i0 then I3 s a else 0
  | .f' i s a => if i = i0 then Fp s a else 0
  | .g j s b => if j = i0 then I3 s b else 0
  | .g' j s b => if j = i0 then Gp s b else 0
  | .p s j k => if j = i0 then extendBlock i0 (I3 s) k else extendBlock j (Yv s) k
  | .q s i k => if i = i0 then 0 else extendBlock i (Zv s) k
  | .u i t a => if i = i0 then UD t a else 0
  | .v i t b => if i = i0 then VD t b else 0
  | .w i t k => if i = i0 then extendBlock i0 (WD t) k else 0

set_option maxHeartbeats 4000000 in
theorem cellS_off (i0 j0 : Fin m) (h : i0 ≠ j0) (X : BlockRow m → ℚ)
    (hX : ∀ c, ∑ r, X r * blockJac i0 j0 (bilinLocal (specOff i0 j0)) r c = 0) :
    ∀ c a b, X (blockCoordEquiv m (i0, c), a, b) = 0 ∧ X (blockCoordEquiv m (j0, c), a, b) = 0 := by
  have e0 : X (blockCoordEquiv m (i0, 0), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e1 : X (blockCoordEquiv m (i0, 1), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e2 : X (blockCoordEquiv m (i0, 2), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e3 : X (blockCoordEquiv m (j0, 0), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e4 : X (blockCoordEquiv m (j0, 1), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e5 : X (blockCoordEquiv m (j0, 2), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e6 : X (blockCoordEquiv m (i0, 0), 1, 0) + X (blockCoordEquiv m (j0, 1), 1, 0) + X (blockCoordEquiv m (j0, 2), 1, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e7 : X (blockCoordEquiv m (i0, 0), 2, 0) + X (blockCoordEquiv m (j0, 1), 2, 0) + X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e8 : X (blockCoordEquiv m (i0, 0), 0, 1) + X (blockCoordEquiv m (j0, 1), 0, 1) + X (blockCoordEquiv m (j0, 2), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e9 : X (blockCoordEquiv m (i0, 0), 0, 2) + X (blockCoordEquiv m (j0, 1), 0, 2) + X (blockCoordEquiv m (j0, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e10 : X (blockCoordEquiv m (i0, 0), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e11 : X (blockCoordEquiv m (i0, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e12 : X (blockCoordEquiv m (i0, 2), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e13 : X (blockCoordEquiv m (j0, 0), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e14 : X (blockCoordEquiv m (j0, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e15 : X (blockCoordEquiv m (j0, 2), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e16 : X (blockCoordEquiv m (i0, 2), 0, 1) + (2) * X (blockCoordEquiv m (j0, 0), 0, 1) + X (blockCoordEquiv m (j0, 1), 0, 1) + X (blockCoordEquiv m (j0, 2), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e17 : X (blockCoordEquiv m (i0, 2), 2, 1) + (2) * X (blockCoordEquiv m (j0, 0), 2, 1) + X (blockCoordEquiv m (j0, 1), 2, 1) + X (blockCoordEquiv m (j0, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e18 : X (blockCoordEquiv m (i0, 2), 1, 0) + (2) * X (blockCoordEquiv m (j0, 0), 1, 0) + X (blockCoordEquiv m (j0, 1), 1, 0) + X (blockCoordEquiv m (j0, 2), 1, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e19 : X (blockCoordEquiv m (i0, 2), 1, 2) + (2) * X (blockCoordEquiv m (j0, 0), 1, 2) + X (blockCoordEquiv m (j0, 1), 1, 2) + X (blockCoordEquiv m (j0, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e20 : X (blockCoordEquiv m (i0, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e21 : X (blockCoordEquiv m (i0, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e22 : X (blockCoordEquiv m (i0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e23 : X (blockCoordEquiv m (j0, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e24 : X (blockCoordEquiv m (j0, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e25 : X (blockCoordEquiv m (j0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (j0, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e26 : X (blockCoordEquiv m (i0, 0), 0, 2) + (2) * X (blockCoordEquiv m (i0, 1), 0, 2) + X (blockCoordEquiv m (i0, 2), 0, 2) + (2) * X (blockCoordEquiv m (j0, 0), 0, 2) + X (blockCoordEquiv m (j0, 1), 0, 2) + X (blockCoordEquiv m (j0, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e27 : X (blockCoordEquiv m (i0, 0), 1, 2) + (2) * X (blockCoordEquiv m (i0, 1), 1, 2) + X (blockCoordEquiv m (i0, 2), 1, 2) + (2) * X (blockCoordEquiv m (j0, 0), 1, 2) + X (blockCoordEquiv m (j0, 1), 1, 2) + X (blockCoordEquiv m (j0, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e28 : X (blockCoordEquiv m (i0, 0), 2, 0) + (2) * X (blockCoordEquiv m (i0, 1), 2, 0) + X (blockCoordEquiv m (i0, 2), 2, 0) + (2) * X (blockCoordEquiv m (j0, 0), 2, 0) + X (blockCoordEquiv m (j0, 1), 2, 0) + X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e29 : X (blockCoordEquiv m (i0, 0), 2, 1) + (2) * X (blockCoordEquiv m (i0, 1), 2, 1) + X (blockCoordEquiv m (i0, 2), 2, 1) + (2) * X (blockCoordEquiv m (j0, 0), 2, 1) + X (blockCoordEquiv m (j0, 1), 2, 1) + X (blockCoordEquiv m (j0, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e30 : (2) * X (blockCoordEquiv m (j0, 1), 0, 0) + X (blockCoordEquiv m (j0, 1), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 0), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e31 : (2) * X (blockCoordEquiv m (j0, 1), 1, 0) + X (blockCoordEquiv m (j0, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 0), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e32 : (2) * X (blockCoordEquiv m (j0, 1), 2, 0) + X (blockCoordEquiv m (j0, 1), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 0), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e33 : (2) * X (blockCoordEquiv m (i0, 1), 0, 1) + X (blockCoordEquiv m (i0, 1), 0, 2) + (2) * X (blockCoordEquiv m (i0, 2), 0, 1) + X (blockCoordEquiv m (i0, 2), 0, 2) + (4) * X (blockCoordEquiv m (j0, 0), 0, 1) + (2) * X (blockCoordEquiv m (j0, 0), 0, 2) + (2) * X (blockCoordEquiv m (j0, 1), 0, 1) + X (blockCoordEquiv m (j0, 1), 0, 2) + (2) * X (blockCoordEquiv m (j0, 2), 0, 1) + X (blockCoordEquiv m (j0, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 1), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e34 : (2) * X (blockCoordEquiv m (i0, 1), 1, 1) + X (blockCoordEquiv m (i0, 1), 1, 2) + (2) * X (blockCoordEquiv m (i0, 2), 1, 1) + X (blockCoordEquiv m (i0, 2), 1, 2) + (4) * X (blockCoordEquiv m (j0, 0), 1, 1) + (2) * X (blockCoordEquiv m (j0, 0), 1, 2) + (2) * X (blockCoordEquiv m (j0, 1), 1, 1) + X (blockCoordEquiv m (j0, 1), 1, 2) + (2) * X (blockCoordEquiv m (j0, 2), 1, 1) + X (blockCoordEquiv m (j0, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 1), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e35 : (2) * X (blockCoordEquiv m (i0, 1), 2, 1) + X (blockCoordEquiv m (i0, 1), 2, 2) + (2) * X (blockCoordEquiv m (i0, 2), 2, 1) + X (blockCoordEquiv m (i0, 2), 2, 2) + (4) * X (blockCoordEquiv m (j0, 0), 2, 1) + (2) * X (blockCoordEquiv m (j0, 0), 2, 2) + (2) * X (blockCoordEquiv m (j0, 1), 2, 1) + X (blockCoordEquiv m (j0, 1), 2, 2) + (2) * X (blockCoordEquiv m (j0, 2), 2, 1) + X (blockCoordEquiv m (j0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 1), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e36 : (2) * X (blockCoordEquiv m (i0, 0), 0, 0) + (4) * X (blockCoordEquiv m (i0, 0), 0, 2) + X (blockCoordEquiv m (i0, 1), 0, 0) + (2) * X (blockCoordEquiv m (i0, 1), 0, 2) + X (blockCoordEquiv m (i0, 2), 0, 0) + (2) * X (blockCoordEquiv m (i0, 2), 0, 2) + (2) * X (blockCoordEquiv m (j0, 0), 0, 0) + (4) * X (blockCoordEquiv m (j0, 0), 0, 2) + X (blockCoordEquiv m (j0, 1), 0, 0) + (2) * X (blockCoordEquiv m (j0, 1), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 2), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e37 : (2) * X (blockCoordEquiv m (i0, 0), 1, 0) + (4) * X (blockCoordEquiv m (i0, 0), 1, 2) + X (blockCoordEquiv m (i0, 1), 1, 0) + (2) * X (blockCoordEquiv m (i0, 1), 1, 2) + X (blockCoordEquiv m (i0, 2), 1, 0) + (2) * X (blockCoordEquiv m (i0, 2), 1, 2) + (2) * X (blockCoordEquiv m (j0, 0), 1, 0) + (4) * X (blockCoordEquiv m (j0, 0), 1, 2) + X (blockCoordEquiv m (j0, 1), 1, 0) + (2) * X (blockCoordEquiv m (j0, 1), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 2), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e38 : (2) * X (blockCoordEquiv m (i0, 0), 2, 0) + (4) * X (blockCoordEquiv m (i0, 0), 2, 2) + X (blockCoordEquiv m (i0, 1), 2, 0) + (2) * X (blockCoordEquiv m (i0, 1), 2, 2) + X (blockCoordEquiv m (i0, 2), 2, 0) + (2) * X (blockCoordEquiv m (i0, 2), 2, 2) + (2) * X (blockCoordEquiv m (j0, 0), 2, 0) + (4) * X (blockCoordEquiv m (j0, 0), 2, 2) + X (blockCoordEquiv m (j0, 1), 2, 0) + (2) * X (blockCoordEquiv m (j0, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((j0, j0), 2), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e39 : (-2) * X (blockCoordEquiv m (i0, 0), 1, 0) + (2) * X (blockCoordEquiv m (i0, 0), 2, 0) + (-1) * X (blockCoordEquiv m (j0, 0), 1, 0) + X (blockCoordEquiv m (j0, 0), 2, 0) + (-1) * X (blockCoordEquiv m (j0, 1), 1, 0) + X (blockCoordEquiv m (j0, 1), 2, 0) + (-1) * X (blockCoordEquiv m (j0, 2), 1, 0) + X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e40 : (-2) * X (blockCoordEquiv m (i0, 0), 1, 1) + (2) * X (blockCoordEquiv m (i0, 0), 2, 1) + (-1) * X (blockCoordEquiv m (j0, 0), 1, 1) + X (blockCoordEquiv m (j0, 0), 2, 1) + (-1) * X (blockCoordEquiv m (j0, 1), 1, 1) + X (blockCoordEquiv m (j0, 1), 2, 1) + (-1) * X (blockCoordEquiv m (j0, 2), 1, 1) + X (blockCoordEquiv m (j0, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e41 : (-2) * X (blockCoordEquiv m (i0, 0), 1, 2) + (2) * X (blockCoordEquiv m (i0, 0), 2, 2) + (-1) * X (blockCoordEquiv m (j0, 0), 1, 2) + X (blockCoordEquiv m (j0, 0), 2, 2) + (-1) * X (blockCoordEquiv m (j0, 1), 1, 2) + X (blockCoordEquiv m (j0, 1), 2, 2) + (-1) * X (blockCoordEquiv m (j0, 2), 1, 2) + X (blockCoordEquiv m (j0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e42 : X (blockCoordEquiv m (i0, 0), 0, 0) + (-1) * X (blockCoordEquiv m (i0, 0), 2, 0) + X (blockCoordEquiv m (i0, 2), 0, 0) + (-1) * X (blockCoordEquiv m (i0, 2), 2, 0) + (2) * X (blockCoordEquiv m (j0, 0), 0, 0) + (-2) * X (blockCoordEquiv m (j0, 0), 2, 0) + X (blockCoordEquiv m (j0, 1), 0, 0) + (-1) * X (blockCoordEquiv m (j0, 1), 2, 0) + X (blockCoordEquiv m (j0, 2), 0, 0) + (-1) * X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e43 : X (blockCoordEquiv m (i0, 0), 0, 1) + (-1) * X (blockCoordEquiv m (i0, 0), 2, 1) + X (blockCoordEquiv m (i0, 2), 0, 1) + (-1) * X (blockCoordEquiv m (i0, 2), 2, 1) + (2) * X (blockCoordEquiv m (j0, 0), 0, 1) + (-2) * X (blockCoordEquiv m (j0, 0), 2, 1) + X (blockCoordEquiv m (j0, 1), 0, 1) + (-1) * X (blockCoordEquiv m (j0, 1), 2, 1) + X (blockCoordEquiv m (j0, 2), 0, 1) + (-1) * X (blockCoordEquiv m (j0, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e44 : X (blockCoordEquiv m (i0, 0), 0, 2) + (-1) * X (blockCoordEquiv m (i0, 0), 2, 2) + X (blockCoordEquiv m (i0, 2), 0, 2) + (-1) * X (blockCoordEquiv m (i0, 2), 2, 2) + (2) * X (blockCoordEquiv m (j0, 0), 0, 2) + (-2) * X (blockCoordEquiv m (j0, 0), 2, 2) + X (blockCoordEquiv m (j0, 1), 0, 2) + (-1) * X (blockCoordEquiv m (j0, 1), 2, 2) + X (blockCoordEquiv m (j0, 2), 0, 2) + (-1) * X (blockCoordEquiv m (j0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e45 : X (blockCoordEquiv m (i0, 0), 0, 0) + (-1) * X (blockCoordEquiv m (i0, 0), 1, 0) + X (blockCoordEquiv m (i0, 0), 2, 0) + X (blockCoordEquiv m (i0, 1), 0, 0) + (-1) * X (blockCoordEquiv m (i0, 1), 1, 0) + X (blockCoordEquiv m (i0, 1), 2, 0) + X (blockCoordEquiv m (i0, 2), 0, 0) + (-1) * X (blockCoordEquiv m (i0, 2), 1, 0) + X (blockCoordEquiv m (i0, 2), 2, 0) + X (blockCoordEquiv m (j0, 0), 0, 0) + (-1) * X (blockCoordEquiv m (j0, 0), 1, 0) + X (blockCoordEquiv m (j0, 0), 2, 0) + X (blockCoordEquiv m (j0, 1), 0, 0) + (-1) * X (blockCoordEquiv m (j0, 1), 1, 0) + X (blockCoordEquiv m (j0, 1), 2, 0) + X (blockCoordEquiv m (j0, 2), 0, 0) + (-1) * X (blockCoordEquiv m (j0, 2), 1, 0) + X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e46 : X (blockCoordEquiv m (i0, 0), 0, 1) + (-1) * X (blockCoordEquiv m (i0, 0), 1, 1) + X (blockCoordEquiv m (i0, 0), 2, 1) + X (blockCoordEquiv m (i0, 1), 0, 1) + (-1) * X (blockCoordEquiv m (i0, 1), 1, 1) + X (blockCoordEquiv m (i0, 1), 2, 1) + X (blockCoordEquiv m (i0, 2), 0, 1) + (-1) * X (blockCoordEquiv m (i0, 2), 1, 1) + X (blockCoordEquiv m (i0, 2), 2, 1) + X (blockCoordEquiv m (j0, 0), 0, 1) + (-1) * X (blockCoordEquiv m (j0, 0), 1, 1) + X (blockCoordEquiv m (j0, 0), 2, 1) + X (blockCoordEquiv m (j0, 1), 0, 1) + (-1) * X (blockCoordEquiv m (j0, 1), 1, 1) + X (blockCoordEquiv m (j0, 1), 2, 1) + X (blockCoordEquiv m (j0, 2), 0, 1) + (-1) * X (blockCoordEquiv m (j0, 2), 1, 1) + X (blockCoordEquiv m (j0, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e47 : X (blockCoordEquiv m (i0, 0), 0, 2) + (-1) * X (blockCoordEquiv m (i0, 0), 1, 2) + X (blockCoordEquiv m (i0, 0), 2, 2) + X (blockCoordEquiv m (i0, 1), 0, 2) + (-1) * X (blockCoordEquiv m (i0, 1), 1, 2) + X (blockCoordEquiv m (i0, 1), 2, 2) + X (blockCoordEquiv m (i0, 2), 0, 2) + (-1) * X (blockCoordEquiv m (i0, 2), 1, 2) + X (blockCoordEquiv m (i0, 2), 2, 2) + X (blockCoordEquiv m (j0, 0), 0, 2) + (-1) * X (blockCoordEquiv m (j0, 0), 1, 2) + X (blockCoordEquiv m (j0, 0), 2, 2) + X (blockCoordEquiv m (j0, 1), 0, 2) + (-1) * X (blockCoordEquiv m (j0, 1), 1, 2) + X (blockCoordEquiv m (j0, 1), 2, 2) + X (blockCoordEquiv m (j0, 2), 0, 2) + (-1) * X (blockCoordEquiv m (j0, 2), 1, 2) + X (blockCoordEquiv m (j0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e48 : X (blockCoordEquiv m (i0, 1), 0, 0) + X (blockCoordEquiv m (i0, 1), 1, 0) + X (blockCoordEquiv m (i0, 2), 0, 0) + X (blockCoordEquiv m (i0, 2), 1, 0) + X (blockCoordEquiv m (j0, 0), 0, 0) + X (blockCoordEquiv m (j0, 0), 1, 0) + X (blockCoordEquiv m (j0, 1), 0, 0) + X (blockCoordEquiv m (j0, 1), 1, 0) = 0 := by
    have h' := hX (Sum.inr (i0, 0), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e49 : X (blockCoordEquiv m (i0, 1), 0, 1) + X (blockCoordEquiv m (i0, 1), 1, 1) + X (blockCoordEquiv m (i0, 2), 0, 1) + X (blockCoordEquiv m (i0, 2), 1, 1) + X (blockCoordEquiv m (j0, 0), 0, 1) + X (blockCoordEquiv m (j0, 0), 1, 1) + X (blockCoordEquiv m (j0, 1), 0, 1) + X (blockCoordEquiv m (j0, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inr (i0, 0), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e50 : X (blockCoordEquiv m (i0, 1), 0, 2) + X (blockCoordEquiv m (i0, 1), 1, 2) + X (blockCoordEquiv m (i0, 2), 0, 2) + X (blockCoordEquiv m (i0, 2), 1, 2) + X (blockCoordEquiv m (j0, 0), 0, 2) + X (blockCoordEquiv m (j0, 0), 1, 2) + X (blockCoordEquiv m (j0, 1), 0, 2) + X (blockCoordEquiv m (j0, 1), 1, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 0), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e51 : X (blockCoordEquiv m (i0, 0), 0, 2) + X (blockCoordEquiv m (i0, 0), 1, 2) + X (blockCoordEquiv m (j0, 1), 0, 2) + X (blockCoordEquiv m (j0, 1), 1, 2) + X (blockCoordEquiv m (j0, 2), 0, 2) + X (blockCoordEquiv m (j0, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 1), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e52 : X (blockCoordEquiv m (j0, 0), 1, 0) + X (blockCoordEquiv m (j0, 2), 1, 0) = 0 := by
    have h' := hX (Sum.inr (j0, 0), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have e53 : X (blockCoordEquiv m (j0, 0), 2, 0) + X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inr (j0, 0), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h] at h'
    linarith
  have t0 : X (blockCoordEquiv m (i0, 0), 0, 0) = 0 := by
    linear_combination (1) * e0
  have t1 : X (blockCoordEquiv m (i0, 0), 0, 1) = 0 := by
    linear_combination (-1) * e16 + (2) * e17 + (1) * e21 + (1) * e22 + (2) * e23 + (1) * e24 + (1) * e25 + (1) * e29 + (-1) * e35 + (1) * e43
  have t2 : X (blockCoordEquiv m (i0, 0), 0, 2) = 0 := by
    linear_combination (-5/16) * e0 + (3/16) * e2 + (1/8) * e3 + (3/16) * e4 + (3/16) * e5 + (1/4) * e6 + (-3/8) * e7 + (-1) * e9 + (1) * e11 + (1) * e12 + (2) * e13 + (15/16) * e14 + (1) * e15 + (1/2) * e19 + (-5/4) * e20 + (1/4) * e21 + (-1/2) * e23 + (-1) * e24 + (-7/4) * e25 + (-1/4) * e26 + (1/2) * e27 + (3/16) * e28 + (1/16) * e31 + (-1/2) * e34 + (1/4) * e36 + (1/4) * e37 + (-3/8) * e38 + (3/8) * e39 + (1) * e41 + (-3/16) * e42 + (-1/4) * e44 + (1/2) * e47 + (-1/4) * e48 + (-1/2) * e50 + (1) * e51 + (1/8) * e52 + (-3/8) * e53
  have t3 : X (blockCoordEquiv m (i0, 0), 1, 0) = 0 := by
    linear_combination (-1/4) * e0 + (-1/4) * e2 + (-1/2) * e3 + (-1/4) * e4 + (-1/4) * e5 + (1/2) * e7 + (1/4) * e14 + (-2) * e20 + (-1) * e21 + (-1) * e22 + (-2) * e23 + (-1) * e24 + (-1/4) * e28 + (-1/4) * e31 + (1/2) * e38 + (-1/2) * e39 + (1/4) * e42 + (-1/2) * e52 + (1/2) * e53
  have t4 : X (blockCoordEquiv m (i0, 0), 1, 1) = 0 := by
    linear_combination (1) * e10
  have t5 : X (blockCoordEquiv m (i0, 0), 1, 2) = 0 := by
    linear_combination (4) * e11 + (4) * e12 + (8) * e13 + (4) * e14 + (4) * e15 + (1) * e19 + (1) * e27 + (-2) * e34
  have t6 : X (blockCoordEquiv m (i0, 0), 2, 0) = 0 := by
    linear_combination (-2) * e0 + (-2) * e1 + (-3) * e2 + (-4) * e3 + (-3) * e4 + (-2) * e5 + (1) * e6 + (1/2) * e14 + (-4) * e20 + (-2) * e21 + (-2) * e22 + (-4) * e23 + (-2) * e24 + (-1) * e28 + (-1/2) * e31 + (1) * e38 + (1) * e42 + (1) * e45 + (1) * e48 + (1) * e53
  have t7 : X (blockCoordEquiv m (i0, 0), 2, 1) = 0 := by
    linear_combination (1) * e17 + (1) * e21 + (1) * e22 + (2) * e23 + (1) * e24 + (1) * e25 + (1) * e29 + (-1) * e35
  have t8 : X (blockCoordEquiv m (i0, 0), 2, 2) = 0 := by
    linear_combination (1) * e20
  have t9 : X (blockCoordEquiv m (i0, 1), 0, 0) = 0 := by
    linear_combination (1) * e1
  have t10 : X (blockCoordEquiv m (i0, 1), 0, 1) = 0 := by
    linear_combination (-5/32) * e0 + (3/32) * e2 + (1/16) * e3 + (3/32) * e4 + (3/32) * e5 + (1/8) * e6 + (-3/16) * e7 + (-1/2) * e9 + (1/2) * e11 + (1/2) * e12 + (1) * e13 + (15/32) * e14 + (1/2) * e15 + (-1) * e16 + (1/4) * e19 + (-7/8) * e20 + (1/8) * e21 + (-1/4) * e22 + (-3/4) * e23 + (-3/4) * e24 + (-9/8) * e25 + (-3/8) * e26 + (1/4) * e27 + (3/32) * e28 + (1/32) * e31 + (1/2) * e33 + (-1/4) * e34 + (1/8) * e36 + (1/8) * e37 + (-3/16) * e38 + (3/16) * e39 + (1/2) * e41 + (-3/32) * e42 + (-3/8) * e44 + (1/4) * e47 + (-1/8) * e48 + (-1/4) * e50 + (1/2) * e51 + (1/16) * e52 + (-3/16) * e53
  have t11 : X (blockCoordEquiv m (i0, 1), 0, 2) = 0 := by
    linear_combination (-1/2) * e20 + (-1/2) * e22 + (-1) * e23 + (-1/2) * e24 + (-1/2) * e25 + (1/2) * e26 + (-1/2) * e44
  have t12 : X (blockCoordEquiv m (i0, 1), 1, 0) = 0 := by
    linear_combination (-1) * e1 + (-1) * e2 + (-1) * e3 + (-1) * e4 + (-1) * e18 + (1) * e48 + (1) * e52
  have t13 : X (blockCoordEquiv m (i0, 1), 1, 1) = 0 := by
    linear_combination (1) * e11
  have t14 : X (blockCoordEquiv m (i0, 1), 1, 2) = 0 := by
    linear_combination (-2) * e11 + (-2) * e12 + (-4) * e13 + (-2) * e14 + (-2) * e15 + (-1) * e19 + (1) * e34
  have t15 : X (blockCoordEquiv m (i0, 1), 2, 0) = 0 := by
    linear_combination (-1/2) * e0 + (-1/2) * e2 + (-1) * e3 + (-1/2) * e4 + (-1/2) * e5 + (1/2) * e28 + (1/2) * e42
  have t16 : X (blockCoordEquiv m (i0, 1), 2, 1) = 0 := by
    linear_combination (-1) * e17 + (-1/2) * e21 + (-1/2) * e22 + (-1) * e23 + (-1/2) * e24 + (-1/2) * e25 + (1/2) * e35
  have t17 : X (blockCoordEquiv m (i0, 1), 2, 2) = 0 := by
    linear_combination (1) * e21
  have t18 : X (blockCoordEquiv m (i0, 2), 0, 0) = 0 := by
    linear_combination (1) * e2
  have t19 : X (blockCoordEquiv m (i0, 2), 0, 1) = 0 := by
    linear_combination (5/16) * e0 + (-3/16) * e2 + (-1/8) * e3 + (61/16) * e4 + (-3/16) * e5 + (-1/4) * e6 + (3/8) * e7 + (1) * e8 + (1) * e9 + (-3) * e11 + (-3) * e12 + (-4) * e13 + (-47/16) * e14 + (-1) * e15 + (2) * e16 + (-2) * e17 + (-1/2) * e19 + (7/4) * e20 + (-5/4) * e21 + (-1/2) * e22 + (-1/2) * e23 + (1/2) * e24 + (5/4) * e25 + (3/4) * e26 + (-1/2) * e27 + (-3/16) * e28 + (-1) * e29 + (-2) * e30 + (-1/16) * e31 + (-1) * e33 + (1/2) * e34 + (1) * e35 + (-1/4) * e36 + (-1/4) * e37 + (3/8) * e38 + (-3/8) * e39 + (-1) * e41 + (3/16) * e42 + (-1) * e43 + (3/4) * e44 + (-1/2) * e47 + (1/4) * e48 + (2) * e49 + (1/2) * e50 + (-1) * e51 + (-1/8) * e52 + (3/8) * e53
  have t20 : X (blockCoordEquiv m (i0, 2), 0, 2) = 0 := by
    linear_combination (-3) * e9 + (12) * e11 + (12) * e12 + (24) * e13 + (12) * e14 + (12) * e15 + (4) * e19 + (-6) * e20 + (-2) * e21 + (-2) * e22 + (-4) * e23 + (-4) * e24 + (-4) * e25 + (-1) * e26 + (4) * e27 + (-6) * e34 + (2) * e41 + (2) * e47 + (2) * e51
  have t21 : X (blockCoordEquiv m (i0, 2), 1, 0) = 0 := by
    linear_combination (1/4) * e0 + (1/4) * e2 + (1/2) * e3 + (1/4) * e4 + (1/4) * e5 + (1) * e6 + (-1/2) * e7 + (3/4) * e14 + (1) * e18 + (2) * e20 + (1) * e21 + (1) * e22 + (2) * e23 + (1) * e24 + (1/4) * e28 + (-3/4) * e31 + (-1/2) * e38 + (1/2) * e39 + (-1/4) * e42 + (-3/2) * e52 + (-1/2) * e53
  have t22 : X (blockCoordEquiv m (i0, 2), 1, 1) = 0 := by
    linear_combination (1) * e12
  have t23 : X (blockCoordEquiv m (i0, 2), 1, 2) = 0 := by
    linear_combination (-1) * e9 + (12) * e11 + (12) * e12 + (24) * e13 + (12) * e14 + (12) * e15 + (4) * e19 + (-4) * e20 + (-2) * e23 + (-2) * e24 + (-2) * e25 + (3) * e27 + (-6) * e34 + (2) * e41 + (1) * e51
  have t24 : X (blockCoordEquiv m (i0, 2), 2, 0) = 0 := by
    linear_combination (-2) * e0 + (-4) * e1 + (-4) * e2 + (-4) * e3 + (-4) * e4 + (-2) * e5 + (2) * e6 + (-1) * e7 + (1) * e14 + (-1) * e28 + (-1) * e31 + (2) * e45 + (2) * e48
  have t25 : X (blockCoordEquiv m (i0, 2), 2, 1) = 0 := by
    linear_combination (-2) * e4 + (-1) * e8 + (-1) * e10 + (2) * e11 + (2) * e12 + (1) * e13 + (1) * e14 + (2) * e17 + (3/2) * e21 + (3/2) * e22 + (3) * e23 + (3/2) * e24 + (3/2) * e25 + (1) * e29 + (1) * e30 + (-3/2) * e35 + (-1) * e40 + (1) * e46 + (-1) * e49
  have t26 : X (blockCoordEquiv m (i0, 2), 2, 2) = 0 := by
    linear_combination (1) * e22
  have t27 : X (blockCoordEquiv m (j0, 0), 0, 0) = 0 := by
    linear_combination (1) * e3
  have t28 : X (blockCoordEquiv m (j0, 0), 0, 1) = 0 := by
    linear_combination (-5/32) * e0 + (3/32) * e2 + (1/16) * e3 + (-61/32) * e4 + (3/32) * e5 + (1/8) * e6 + (-3/16) * e7 + (-1) * e8 + (-1/2) * e9 + (3/2) * e11 + (3/2) * e12 + (2) * e13 + (47/32) * e14 + (1/2) * e15 + (-1) * e16 + (2) * e17 + (1/4) * e19 + (-7/8) * e20 + (9/8) * e21 + (3/4) * e22 + (5/4) * e23 + (1/4) * e24 + (-1/8) * e25 + (-3/8) * e26 + (1/4) * e27 + (3/32) * e28 + (1) * e29 + (1) * e30 + (1/32) * e31 + (1/2) * e33 + (-1/4) * e34 + (-1) * e35 + (1/8) * e36 + (1/8) * e37 + (-3/16) * e38 + (3/16) * e39 + (1/2) * e41 + (-3/32) * e42 + (1) * e43 + (-3/8) * e44 + (1/4) * e47 + (-1/8) * e48 + (-1) * e49 + (-1/4) * e50 + (1/2) * e51 + (1/16) * e52 + (-3/16) * e53
  have t29 : X (blockCoordEquiv m (j0, 0), 0, 2) = 0 := by
    linear_combination (1) * e9 + (-6) * e11 + (-6) * e12 + (-12) * e13 + (-6) * e14 + (-6) * e15 + (-2) * e19 + (7/2) * e20 + (1) * e21 + (3/2) * e22 + (3) * e23 + (5/2) * e24 + (5/2) * e25 + (1/2) * e26 + (-2) * e27 + (3) * e34 + (-1) * e41 + (1/2) * e44 + (-1) * e47 + (-1) * e51
  have t30 : X (blockCoordEquiv m (j0, 0), 1, 0) = 0 := by
    linear_combination (-1/4) * e0 + (-1/4) * e2 + (-1/2) * e3 + (-1/4) * e4 + (-1/4) * e5 + (-1) * e6 + (1/2) * e7 + (-1/4) * e14 + (-2) * e20 + (-1) * e21 + (-1) * e22 + (-2) * e23 + (-1) * e24 + (-1/4) * e28 + (1/4) * e31 + (1/2) * e38 + (-1/2) * e39 + (1/4) * e42 + (1/2) * e52 + (1/2) * e53
  have t31 : X (blockCoordEquiv m (j0, 0), 1, 1) = 0 := by
    linear_combination (1) * e13
  have t32 : X (blockCoordEquiv m (j0, 0), 1, 2) = 0 := by
    linear_combination (1) * e9 + (-4) * e11 + (-4) * e12 + (-8) * e13 + (-4) * e14 + (-4) * e15 + (-1) * e19 + (2) * e20 + (1) * e23 + (1) * e24 + (1) * e25 + (-1) * e27 + (2) * e34 + (-1) * e41 + (-1) * e51
  have t33 : X (blockCoordEquiv m (j0, 0), 2, 0) = 0 := by
    linear_combination (3/2) * e0 + (2) * e1 + (5/2) * e2 + (3) * e3 + (5/2) * e4 + (3/2) * e5 + (-1) * e6 + (-1/2) * e14 + (1/2) * e28 + (1/2) * e31 + (-1/2) * e42 + (-1) * e45 + (-1) * e48
  have t34 : X (blockCoordEquiv m (j0, 0), 2, 1) = 0 := by
    linear_combination (2) * e4 + (1) * e8 + (-1) * e10 + (-2) * e11 + (-2) * e12 + (-2) * e13 + (-2) * e14 + (-1) * e15 + (1) * e17 + (1/2) * e21 + (1/2) * e22 + (1) * e23 + (1/2) * e24 + (1/2) * e25 + (1) * e29 + (-1) * e30 + (-1/2) * e35 + (-1) * e46 + (1) * e49
  have t35 : X (blockCoordEquiv m (j0, 0), 2, 2) = 0 := by
    linear_combination (1) * e23
  have t36 : X (blockCoordEquiv m (j0, 1), 0, 0) = 0 := by
    linear_combination (1) * e4
  have t37 : X (blockCoordEquiv m (j0, 1), 0, 1) = 0 := by
    linear_combination (-2) * e4 + (1) * e30
  have t38 : X (blockCoordEquiv m (j0, 1), 0, 2) = 0 := by
    linear_combination (-3/8) * e0 + (-1/2) * e1 + (-7/8) * e2 + (-5/4) * e3 + (-7/8) * e4 + (-3/8) * e5 + (-1/2) * e6 + (3/4) * e7 + (3) * e9 + (-2) * e11 + (-2) * e12 + (-4) * e13 + (-15/8) * e14 + (-2) * e15 + (-1) * e19 + (2) * e20 + (-1/2) * e21 + (-1/2) * e22 + (3/2) * e24 + (3) * e25 + (-1) * e27 + (-3/8) * e28 + (-1/8) * e31 + (1) * e34 + (-1/2) * e37 + (3/4) * e38 + (-3/4) * e39 + (-2) * e41 + (3/8) * e42 + (-1) * e47 + (1/2) * e48 + (1) * e50 + (-2) * e51 + (-1/4) * e52 + (3/4) * e53
  have t39 : X (blockCoordEquiv m (j0, 1), 1, 0) = 0 := by
    linear_combination (-1/2) * e14 + (1/2) * e31
  have t40 : X (blockCoordEquiv m (j0, 1), 1, 1) = 0 := by
    linear_combination (1) * e14
  have t41 : X (blockCoordEquiv m (j0, 1), 1, 2) = 0 := by
    linear_combination (3/8) * e0 + (1/2) * e1 + (7/8) * e2 + (5/4) * e3 + (7/8) * e4 + (3/8) * e5 + (1/2) * e6 + (-3/4) * e7 + (-1) * e9 + (-10) * e11 + (-10) * e12 + (-20) * e13 + (-81/8) * e14 + (-10) * e15 + (-3) * e19 + (3) * e20 + (3/2) * e21 + (3/2) * e22 + (3) * e23 + (3/2) * e24 + (-3) * e27 + (3/8) * e28 + (1/8) * e31 + (5) * e34 + (1/2) * e37 + (-3/4) * e38 + (3/4) * e39 + (-3/8) * e42 + (-1/2) * e48 + (1) * e51 + (1/4) * e52 + (-3/4) * e53
  have t42 : X (blockCoordEquiv m (j0, 1), 2, 0) = 0 := by
    linear_combination (7/2) * e0 + (4) * e1 + (11/2) * e2 + (7) * e3 + (11/2) * e4 + (7/2) * e5 + (-2) * e6 + (1) * e7 + (-1) * e14 + (4) * e20 + (2) * e21 + (2) * e22 + (4) * e23 + (2) * e24 + (3/2) * e28 + (1) * e31 + (-1) * e38 + (-3/2) * e42 + (-2) * e45 + (-2) * e48 + (-2) * e53
  have t43 : X (blockCoordEquiv m (j0, 1), 2, 1) = 0 := by
    linear_combination (-7) * e0 + (-8) * e1 + (-11) * e2 + (-14) * e3 + (-11) * e4 + (-7) * e5 + (4) * e6 + (-2) * e7 + (2) * e14 + (-8) * e20 + (-4) * e21 + (-4) * e22 + (-8) * e23 + (-4) * e24 + (-3) * e28 + (-2) * e31 + (1) * e32 + (2) * e38 + (3) * e42 + (4) * e45 + (4) * e48 + (4) * e53
  have t44 : X (blockCoordEquiv m (j0, 1), 2, 2) = 0 := by
    linear_combination (1) * e24
  have t45 : X (blockCoordEquiv m (j0, 2), 0, 0) = 0 := by
    linear_combination (1) * e5
  have t46 : X (blockCoordEquiv m (j0, 2), 0, 1) = 0 := by
    linear_combination (2) * e4 + (1) * e8 + (1) * e16 + (-2) * e17 + (-1) * e21 + (-1) * e22 + (-2) * e23 + (-1) * e24 + (-1) * e25 + (-1) * e29 + (-1) * e30 + (1) * e35 + (-1) * e43
  have t47 : X (blockCoordEquiv m (j0, 2), 0, 2) = 0 := by
    linear_combination (11/16) * e0 + (1/2) * e1 + (11/16) * e2 + (9/8) * e3 + (11/16) * e4 + (3/16) * e5 + (1/4) * e6 + (-3/8) * e7 + (-1) * e9 + (1) * e11 + (1) * e12 + (2) * e13 + (15/16) * e14 + (1) * e15 + (1/2) * e19 + (-3/4) * e20 + (1/4) * e21 + (1/2) * e22 + (1/2) * e23 + (-1/2) * e24 + (-5/4) * e25 + (1/4) * e26 + (1/2) * e27 + (3/16) * e28 + (1/16) * e31 + (-1/2) * e34 + (-1/4) * e36 + (1/4) * e37 + (-3/8) * e38 + (3/8) * e39 + (1) * e41 + (-3/16) * e42 + (1/4) * e44 + (1/2) * e47 + (-1/4) * e48 + (-1/2) * e50 + (1) * e51 + (1/8) * e52 + (-3/8) * e53
  have t48 : X (blockCoordEquiv m (j0, 2), 1, 0) = 0 := by
    linear_combination (1/4) * e0 + (1/4) * e2 + (1/2) * e3 + (1/4) * e4 + (1/4) * e5 + (1) * e6 + (-1/2) * e7 + (1/4) * e14 + (2) * e20 + (1) * e21 + (1) * e22 + (2) * e23 + (1) * e24 + (1/4) * e28 + (-1/4) * e31 + (-1/2) * e38 + (1/2) * e39 + (-1/4) * e42 + (1/2) * e52 + (-1/2) * e53
  have t49 : X (blockCoordEquiv m (j0, 2), 1, 1) = 0 := by
    linear_combination (1) * e15
  have t50 : X (blockCoordEquiv m (j0, 2), 1, 2) = 0 := by
    linear_combination (-3/8) * e0 + (-1/2) * e1 + (-7/8) * e2 + (-5/4) * e3 + (-7/8) * e4 + (-3/8) * e5 + (-1/2) * e6 + (3/4) * e7 + (6) * e11 + (6) * e12 + (12) * e13 + (49/8) * e14 + (6) * e15 + (2) * e19 + (-3) * e20 + (-3/2) * e21 + (-3/2) * e22 + (-3) * e23 + (-3/2) * e24 + (2) * e27 + (-3/8) * e28 + (-1/8) * e31 + (-3) * e34 + (-1/2) * e37 + (3/4) * e38 + (-3/4) * e39 + (3/8) * e42 + (1/2) * e48 + (-1/4) * e52 + (3/4) * e53
  have t51 : X (blockCoordEquiv m (j0, 2), 2, 0) = 0 := by
    linear_combination (-3/2) * e0 + (-2) * e1 + (-5/2) * e2 + (-3) * e3 + (-5/2) * e4 + (-3/2) * e5 + (1) * e6 + (1/2) * e14 + (-1/2) * e28 + (-1/2) * e31 + (1/2) * e42 + (1) * e45 + (1) * e48 + (1) * e53
  have t52 : X (blockCoordEquiv m (j0, 2), 2, 1) = 0 := by
    linear_combination (7) * e0 + (8) * e1 + (11) * e2 + (14) * e3 + (9) * e4 + (7) * e5 + (-4) * e6 + (2) * e7 + (-1) * e8 + (3) * e10 + (2) * e11 + (2) * e12 + (3) * e13 + (1) * e14 + (2) * e15 + (-3) * e17 + (8) * e20 + (3/2) * e21 + (3/2) * e22 + (3) * e23 + (3/2) * e24 + (-5/2) * e25 + (3) * e28 + (-3) * e29 + (1) * e30 + (2) * e31 + (-1) * e32 + (5/2) * e35 + (-2) * e38 + (1) * e40 + (-3) * e42 + (-4) * e45 + (1) * e46 + (-4) * e48 + (-1) * e49 + (-4) * e53
  have t53 : X (blockCoordEquiv m (j0, 2), 2, 2) = 0 := by
    linear_combination (1) * e25
  intro c a b
  fin_cases c <;> fin_cases a <;> fin_cases b <;> exact ⟨by assumption, by assumption⟩

set_option maxHeartbeats 4000000 in
theorem cellK_off (i0 j0 : Fin m) (h : i0 ≠ j0) (X : BlockRow m → ℚ)
    (hX : ∀ c, ∑ r, X r * blockJac i0 j0 (bilinLocal (specOff i0 j0)) r c = 0)
    (hS : ∀ c a b, X (blockCoordEquiv m (i0, c), a, b) = 0 ∧ X (blockCoordEquiv m (j0, c), a, b) = 0)
    (κ : Fin m) (hk1 : κ ≠ i0) (hk2 : κ ≠ j0) :
    ∀ c a b, X (blockCoordEquiv m (κ, c), a, b) = 0 := by
  have hS1 : ∀ c a b, X (blockCoordEquiv m (i0, c), a, b) = 0 := fun c a b => (hS c a b).1
  have hS2 : ∀ c a b, X (blockCoordEquiv m (j0, c), a, b) = 0 := fun c a b => (hS c a b).2
  have e0 : X (blockCoordEquiv m (κ, 0), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e1 : X (blockCoordEquiv m (κ, 1), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e2 : X (blockCoordEquiv m (κ, 2), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e3 : (2) * X (blockCoordEquiv m (κ, 0), 0, 0) + X (blockCoordEquiv m (κ, 0), 0, 1) + (2) * X (blockCoordEquiv m (κ, 1), 0, 0) + X (blockCoordEquiv m (κ, 1), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 0), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e4 : (2) * X (blockCoordEquiv m (κ, 0), 1, 0) + X (blockCoordEquiv m (κ, 0), 1, 1) + (2) * X (blockCoordEquiv m (κ, 1), 1, 0) + X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 0), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e5 : (2) * X (blockCoordEquiv m (κ, 0), 2, 0) + X (blockCoordEquiv m (κ, 0), 2, 1) + (2) * X (blockCoordEquiv m (κ, 1), 2, 0) + X (blockCoordEquiv m (κ, 1), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 0), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e6 : (-1) * X (blockCoordEquiv m (κ, 0), 1, 0) + X (blockCoordEquiv m (κ, 0), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 0), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e7 : (-1) * X (blockCoordEquiv m (κ, 0), 1, 1) + X (blockCoordEquiv m (κ, 0), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 0), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e8 : (-1) * X (blockCoordEquiv m (κ, 0), 1, 2) + X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 0), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e9 : X (blockCoordEquiv m (κ, 0), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e10 : X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e11 : X (blockCoordEquiv m (κ, 2), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e12 : (2) * X (blockCoordEquiv m (κ, 1), 0, 1) + X (blockCoordEquiv m (κ, 1), 0, 2) + (2) * X (blockCoordEquiv m (κ, 2), 0, 1) + X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 1), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e13 : (2) * X (blockCoordEquiv m (κ, 1), 1, 1) + X (blockCoordEquiv m (κ, 1), 1, 2) + (2) * X (blockCoordEquiv m (κ, 2), 1, 1) + X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 1), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e14 : (2) * X (blockCoordEquiv m (κ, 1), 2, 1) + X (blockCoordEquiv m (κ, 1), 2, 2) + (2) * X (blockCoordEquiv m (κ, 2), 2, 1) + X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 1), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e15 : X (blockCoordEquiv m (κ, 0), 0, 0) + (-1) * X (blockCoordEquiv m (κ, 0), 2, 0) + X (blockCoordEquiv m (κ, 2), 0, 0) + (-1) * X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 1), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e16 : X (blockCoordEquiv m (κ, 0), 0, 1) + (-1) * X (blockCoordEquiv m (κ, 0), 2, 1) + X (blockCoordEquiv m (κ, 2), 0, 1) + (-1) * X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 1), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e17 : X (blockCoordEquiv m (κ, 0), 0, 2) + (-1) * X (blockCoordEquiv m (κ, 0), 2, 2) + X (blockCoordEquiv m (κ, 2), 0, 2) + (-1) * X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 1), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e18 : X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e19 : X (blockCoordEquiv m (κ, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e20 : X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, j0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e21 : X (blockCoordEquiv m (κ, 0), 0, 0) + (2) * X (blockCoordEquiv m (κ, 0), 0, 2) + X (blockCoordEquiv m (κ, 1), 0, 0) + (2) * X (blockCoordEquiv m (κ, 1), 0, 2) + X (blockCoordEquiv m (κ, 2), 0, 0) + (2) * X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 2), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e22 : X (blockCoordEquiv m (κ, 0), 1, 0) + (2) * X (blockCoordEquiv m (κ, 0), 1, 2) + X (blockCoordEquiv m (κ, 1), 1, 0) + (2) * X (blockCoordEquiv m (κ, 1), 1, 2) + X (blockCoordEquiv m (κ, 2), 1, 0) + (2) * X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 2), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e23 : X (blockCoordEquiv m (κ, 0), 2, 0) + (2) * X (blockCoordEquiv m (κ, 0), 2, 2) + X (blockCoordEquiv m (κ, 1), 2, 0) + (2) * X (blockCoordEquiv m (κ, 1), 2, 2) + X (blockCoordEquiv m (κ, 2), 2, 0) + (2) * X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, j0), 2), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e24 : X (blockCoordEquiv m (κ, 2), 0, 0) + (-1) * X (blockCoordEquiv m (κ, 2), 1, 0) + X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 2), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e25 : X (blockCoordEquiv m (κ, 2), 0, 1) + (-1) * X (blockCoordEquiv m (κ, 2), 1, 1) + X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 2), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have e26 : X (blockCoordEquiv m (κ, 2), 0, 2) + (-1) * X (blockCoordEquiv m (κ, 2), 1, 2) + X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 2), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specOff, six, PJa, PJb, PIa, PIb, QIa, QIb, QJa, QJb, WIa, WIb, WJa, WJb, UI, VJ, h, Ne.symm h, hk1, hk2, Ne.symm hk1, Ne.symm hk2, hS1, hS2] at h'
    linarith
  have t0 : X (blockCoordEquiv m (κ, 0), 0, 0) = 0 := by
    linear_combination (1) * e0
  have t1 : X (blockCoordEquiv m (κ, 0), 0, 1) = 0 := by
    linear_combination (4) * e2 + (2) * e4 + (-2) * e5 + (3) * e7 + (-8) * e8 + (1) * e9 + (-18) * e10 + (-17) * e11 + (8) * e13 + (1) * e14 + (1) * e16 + (-9) * e19 + (-9) * e20 + (-4) * e22 + (4) * e23 + (-4) * e24 + (-1) * e25
  have t2 : X (blockCoordEquiv m (κ, 0), 0, 2) = 0 := by
    linear_combination (-9/2) * e0 + (-9/2) * e1 + (-25/2) * e2 + (2) * e3 + (-6) * e4 + (6) * e5 + (-8) * e7 + (24) * e8 + (-2) * e9 + (54) * e10 + (52) * e11 + (-1) * e12 + (-24) * e13 + (-3) * e14 + (-2) * e16 + (27) * e19 + (27) * e20 + (1/2) * e21 + (12) * e22 + (-12) * e23 + (12) * e24 + (4) * e25
  have t3 : X (blockCoordEquiv m (κ, 0), 1, 0) = 0 := by
    linear_combination (1) * e0 + (2) * e2 + (1/2) * e4 + (-1) * e6 + (-2) * e8 + (-1/2) * e9 + (-9/2) * e10 + (-4) * e11 + (2) * e13 + (-1) * e15 + (2) * e18 + (-1) * e22 + (-1) * e24
  have t4 : X (blockCoordEquiv m (κ, 0), 1, 1) = 0 := by
    linear_combination (1) * e9
  have t5 : X (blockCoordEquiv m (κ, 0), 1, 2) = 0 := by
    linear_combination (-1) * e8 + (1) * e18
  have t6 : X (blockCoordEquiv m (κ, 0), 2, 0) = 0 := by
    linear_combination (1) * e0 + (2) * e2 + (1/2) * e4 + (-2) * e8 + (-1/2) * e9 + (-9/2) * e10 + (-4) * e11 + (2) * e13 + (-1) * e15 + (2) * e18 + (-1) * e22 + (-1) * e24
  have t7 : X (blockCoordEquiv m (κ, 0), 2, 1) = 0 := by
    linear_combination (1) * e7 + (1) * e9
  have t8 : X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
    linear_combination (1) * e18
  have t9 : X (blockCoordEquiv m (κ, 1), 0, 0) = 0 := by
    linear_combination (1) * e1
  have t10 : X (blockCoordEquiv m (κ, 1), 0, 1) = 0 := by
    linear_combination (-2) * e0 + (-2) * e1 + (-4) * e2 + (1) * e3 + (-2) * e4 + (2) * e5 + (-3) * e7 + (8) * e8 + (-1) * e9 + (18) * e10 + (17) * e11 + (-8) * e13 + (-1) * e14 + (-1) * e16 + (9) * e19 + (9) * e20 + (4) * e22 + (-4) * e23 + (4) * e24 + (1) * e25
  have t11 : X (blockCoordEquiv m (κ, 1), 0, 2) = 0 := by
    linear_combination (-1/2) * e0 + (-1/2) * e1 + (-1/2) * e2 + (-1) * e17 + (-1) * e18 + (-1) * e20 + (1/2) * e21
  have t12 : X (blockCoordEquiv m (κ, 1), 1, 0) = 0 := by
    linear_combination (-1) * e0 + (-2) * e2 + (1) * e6 + (2) * e8 + (4) * e10 + (4) * e11 + (-2) * e13 + (1) * e15 + (-2) * e18 + (1) * e22 + (1) * e24
  have t13 : X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
    linear_combination (1) * e10
  have t14 : X (blockCoordEquiv m (κ, 1), 1, 2) = 0 := by
    linear_combination (-9/2) * e0 + (-9/2) * e1 + (-25/2) * e2 + (2) * e3 + (-6) * e4 + (6) * e5 + (-8) * e7 + (24) * e8 + (-2) * e9 + (52) * e10 + (50) * e11 + (-1) * e12 + (-23) * e13 + (-3) * e14 + (-2) * e16 + (-1) * e17 + (-1) * e18 + (27) * e19 + (25) * e20 + (1/2) * e21 + (12) * e22 + (-12) * e23 + (12) * e24 + (4) * e25 + (1) * e26
  have t15 : X (blockCoordEquiv m (κ, 1), 2, 0) = 0 := by
    linear_combination (-1) * e0 + (-1) * e2 + (1) * e15 + (-2) * e18 + (-2) * e19 + (-2) * e20 + (1) * e23
  have t16 : X (blockCoordEquiv m (κ, 1), 2, 1) = 0 := by
    linear_combination (-2) * e2 + (-1) * e4 + (1) * e5 + (-1) * e7 + (4) * e8 + (9) * e10 + (8) * e11 + (-4) * e13 + (4) * e19 + (4) * e20 + (2) * e22 + (-2) * e23 + (2) * e24
  have t17 : X (blockCoordEquiv m (κ, 1), 2, 2) = 0 := by
    linear_combination (1) * e19
  have t18 : X (blockCoordEquiv m (κ, 2), 0, 0) = 0 := by
    linear_combination (1) * e2
  have t19 : X (blockCoordEquiv m (κ, 2), 0, 1) = 0 := by
    linear_combination (-2) * e2 + (-1) * e4 + (1) * e5 + (-1) * e7 + (4) * e8 + (9) * e10 + (9) * e11 + (-4) * e13 + (-1/2) * e14 + (9/2) * e19 + (9/2) * e20 + (2) * e22 + (-2) * e23 + (2) * e24 + (1) * e25
  have t20 : X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
    linear_combination (9/2) * e0 + (9/2) * e1 + (25/2) * e2 + (-2) * e3 + (6) * e4 + (-6) * e5 + (8) * e7 + (-24) * e8 + (2) * e9 + (-54) * e10 + (-52) * e11 + (1) * e12 + (24) * e13 + (3) * e14 + (2) * e16 + (1) * e17 + (1) * e18 + (-27) * e19 + (-26) * e20 + (-1/2) * e21 + (-12) * e22 + (12) * e23 + (-12) * e24 + (-4) * e25
  have t21 : X (blockCoordEquiv m (κ, 2), 1, 0) = 0 := by
    linear_combination (-1/2) * e4 + (2) * e8 + (1/2) * e9 + (9/2) * e10 + (4) * e11 + (-2) * e13 + (-2) * e18 + (1) * e22
  have t22 : X (blockCoordEquiv m (κ, 2), 1, 1) = 0 := by
    linear_combination (1) * e11
  have t23 : X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
    linear_combination (9/2) * e0 + (9/2) * e1 + (25/2) * e2 + (-2) * e3 + (6) * e4 + (-6) * e5 + (8) * e7 + (-24) * e8 + (2) * e9 + (-54) * e10 + (-52) * e11 + (1) * e12 + (24) * e13 + (3) * e14 + (2) * e16 + (1) * e17 + (1) * e18 + (-27) * e19 + (-25) * e20 + (-1/2) * e21 + (-12) * e22 + (12) * e23 + (-12) * e24 + (-4) * e25 + (-1) * e26
  have t24 : X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
    linear_combination (-1) * e2 + (-1/2) * e4 + (2) * e8 + (1/2) * e9 + (9/2) * e10 + (4) * e11 + (-2) * e13 + (-2) * e18 + (1) * e22 + (1) * e24
  have t25 : X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
    linear_combination (2) * e2 + (1) * e4 + (-1) * e5 + (1) * e7 + (-4) * e8 + (-9) * e10 + (-8) * e11 + (4) * e13 + (1/2) * e14 + (-9/2) * e19 + (-9/2) * e20 + (-2) * e22 + (2) * e23 + (-2) * e24
  have t26 : X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    linear_combination (1) * e20
  intro c a b
  fin_cases c <;> fin_cases a <;> fin_cases b <;> assumption

set_option maxHeartbeats 4000000 in
theorem cellS_diag (i0 : Fin m) (X : BlockRow m → ℚ)
    (hX : ∀ c, ∑ r, X r * blockJac i0 i0 (bilinLocal (specDiag i0)) r c = 0) :
    ∀ c a b, X (blockCoordEquiv m (i0, c), a, b) = 0 := by
  have e0 : X (blockCoordEquiv m (i0, 0), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e1 : X (blockCoordEquiv m (i0, 1), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e2 : X (blockCoordEquiv m (i0, 2), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e3 : X (blockCoordEquiv m (i0, 0), 1, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e4 : X (blockCoordEquiv m (i0, 0), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e5 : X (blockCoordEquiv m (i0, 0), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e6 : X (blockCoordEquiv m (i0, 0), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e7 : X (blockCoordEquiv m (i0, 0), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e8 : X (blockCoordEquiv m (i0, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e9 : X (blockCoordEquiv m (i0, 2), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e10 : X (blockCoordEquiv m (i0, 1), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e11 : X (blockCoordEquiv m (i0, 1), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e12 : X (blockCoordEquiv m (i0, 1), 1, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e13 : X (blockCoordEquiv m (i0, 1), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e14 : X (blockCoordEquiv m (i0, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e15 : X (blockCoordEquiv m (i0, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e16 : X (blockCoordEquiv m (i0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e17 : X (blockCoordEquiv m (i0, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e18 : X (blockCoordEquiv m (i0, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e19 : X (blockCoordEquiv m (i0, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e20 : X (blockCoordEquiv m (i0, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e21 : X (blockCoordEquiv m (i0, 2), 0, 1) = 0 := by
    have h' := hX (Sum.inr (i0, 0), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e22 : X (blockCoordEquiv m (i0, 0), 0, 0) + X (blockCoordEquiv m (i0, 0), 0, 1) + X (blockCoordEquiv m (i0, 0), 0, 2) + X (blockCoordEquiv m (i0, 0), 1, 0) + X (blockCoordEquiv m (i0, 0), 1, 1) + X (blockCoordEquiv m (i0, 0), 1, 2) + X (blockCoordEquiv m (i0, 0), 2, 0) + X (blockCoordEquiv m (i0, 0), 2, 1) + X (blockCoordEquiv m (i0, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e23 : X (blockCoordEquiv m (i0, 1), 0, 0) + X (blockCoordEquiv m (i0, 1), 0, 1) + X (blockCoordEquiv m (i0, 1), 0, 2) + X (blockCoordEquiv m (i0, 1), 1, 0) + X (blockCoordEquiv m (i0, 1), 1, 1) + X (blockCoordEquiv m (i0, 1), 1, 2) + X (blockCoordEquiv m (i0, 1), 2, 0) + X (blockCoordEquiv m (i0, 1), 2, 1) + X (blockCoordEquiv m (i0, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e24 : X (blockCoordEquiv m (i0, 2), 0, 0) + X (blockCoordEquiv m (i0, 2), 0, 1) + X (blockCoordEquiv m (i0, 2), 0, 2) + X (blockCoordEquiv m (i0, 2), 1, 0) + X (blockCoordEquiv m (i0, 2), 1, 1) + X (blockCoordEquiv m (i0, 2), 1, 2) + X (blockCoordEquiv m (i0, 2), 2, 0) + X (blockCoordEquiv m (i0, 2), 2, 1) + X (blockCoordEquiv m (i0, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 1), Sum.inr (Sum.inr (blockCoordEquiv m (i0, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e25 : X (blockCoordEquiv m (i0, 0), 0, 0) + X (blockCoordEquiv m (i0, 0), 0, 1) + X (blockCoordEquiv m (i0, 0), 0, 2) + X (blockCoordEquiv m (i0, 1), 0, 0) + X (blockCoordEquiv m (i0, 1), 0, 1) + X (blockCoordEquiv m (i0, 1), 0, 2) + X (blockCoordEquiv m (i0, 2), 0, 0) + X (blockCoordEquiv m (i0, 2), 0, 1) + X (blockCoordEquiv m (i0, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 1), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have e26 : X (blockCoordEquiv m (i0, 0), 1, 0) + X (blockCoordEquiv m (i0, 0), 1, 1) + X (blockCoordEquiv m (i0, 0), 1, 2) + X (blockCoordEquiv m (i0, 1), 1, 0) + X (blockCoordEquiv m (i0, 1), 1, 1) + X (blockCoordEquiv m (i0, 1), 1, 2) + X (blockCoordEquiv m (i0, 2), 1, 0) + X (blockCoordEquiv m (i0, 2), 1, 1) + X (blockCoordEquiv m (i0, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inr (i0, 1), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD] at h'
    linarith
  have t0 : X (blockCoordEquiv m (i0, 0), 0, 0) = 0 := by
    linear_combination (1) * e0
  have t1 : X (blockCoordEquiv m (i0, 0), 0, 1) = 0 := by
    linear_combination (1) * e5
  have t2 : X (blockCoordEquiv m (i0, 0), 0, 2) = 0 := by
    linear_combination (1) * e6
  have t3 : X (blockCoordEquiv m (i0, 0), 1, 0) = 0 := by
    linear_combination (1) * e3
  have t4 : X (blockCoordEquiv m (i0, 0), 1, 1) = 0 := by
    linear_combination (1) * e7
  have t5 : X (blockCoordEquiv m (i0, 0), 1, 2) = 0 := by
    linear_combination (1) * e2 + (-1) * e3 + (-1) * e7 + (-1) * e8 + (-1) * e12 + (-1) * e13 + (1) * e16 + (1) * e17 + (1) * e19 + (1) * e20 + (1) * e21 + (-1) * e24 + (1) * e26
  have t6 : X (blockCoordEquiv m (i0, 0), 2, 0) = 0 := by
    linear_combination (1) * e4
  have t7 : X (blockCoordEquiv m (i0, 0), 2, 1) = 0 := by
    linear_combination (-1) * e0 + (-1) * e2 + (-1) * e4 + (-1) * e5 + (-1) * e6 + (1) * e8 + (1) * e12 + (1) * e13 + (-1) * e14 + (-1) * e16 + (-1) * e17 + (-1) * e19 + (-1) * e20 + (-1) * e21 + (1) * e22 + (1) * e24 + (-1) * e26
  have t8 : X (blockCoordEquiv m (i0, 0), 2, 2) = 0 := by
    linear_combination (1) * e14
  have t9 : X (blockCoordEquiv m (i0, 1), 0, 0) = 0 := by
    linear_combination (1) * e1
  have t10 : X (blockCoordEquiv m (i0, 1), 0, 1) = 0 := by
    linear_combination (1) * e10
  have t11 : X (blockCoordEquiv m (i0, 1), 0, 2) = 0 := by
    linear_combination (-1) * e0 + (-1) * e1 + (-1) * e2 + (-1) * e5 + (-1) * e6 + (-1) * e10 + (-1) * e17 + (-1) * e21 + (1) * e25
  have t12 : X (blockCoordEquiv m (i0, 1), 1, 0) = 0 := by
    linear_combination (1) * e12
  have t13 : X (blockCoordEquiv m (i0, 1), 1, 1) = 0 := by
    linear_combination (1) * e8
  have t14 : X (blockCoordEquiv m (i0, 1), 1, 2) = 0 := by
    linear_combination (1) * e13
  have t15 : X (blockCoordEquiv m (i0, 1), 2, 0) = 0 := by
    linear_combination (1) * e0 + (1) * e2 + (1) * e5 + (1) * e6 + (-1) * e8 + (-1) * e11 + (-1) * e12 + (-1) * e13 + (-1) * e15 + (1) * e17 + (1) * e21 + (1) * e23 + (-1) * e25
  have t16 : X (blockCoordEquiv m (i0, 1), 2, 1) = 0 := by
    linear_combination (1) * e11
  have t17 : X (blockCoordEquiv m (i0, 1), 2, 2) = 0 := by
    linear_combination (1) * e15
  have t18 : X (blockCoordEquiv m (i0, 2), 0, 0) = 0 := by
    linear_combination (1) * e2
  have t19 : X (blockCoordEquiv m (i0, 2), 0, 1) = 0 := by
    linear_combination (1) * e21
  have t20 : X (blockCoordEquiv m (i0, 2), 0, 2) = 0 := by
    linear_combination (1) * e17
  have t21 : X (blockCoordEquiv m (i0, 2), 1, 0) = 0 := by
    linear_combination (-1) * e2 + (-1) * e9 + (-1) * e16 + (-1) * e17 + (-1) * e18 + (-1) * e19 + (-1) * e20 + (-1) * e21 + (1) * e24
  have t22 : X (blockCoordEquiv m (i0, 2), 1, 1) = 0 := by
    linear_combination (1) * e9
  have t23 : X (blockCoordEquiv m (i0, 2), 1, 2) = 0 := by
    linear_combination (1) * e18
  have t24 : X (blockCoordEquiv m (i0, 2), 2, 0) = 0 := by
    linear_combination (1) * e19
  have t25 : X (blockCoordEquiv m (i0, 2), 2, 1) = 0 := by
    linear_combination (1) * e20
  have t26 : X (blockCoordEquiv m (i0, 2), 2, 2) = 0 := by
    linear_combination (1) * e16
  intro c a b
  fin_cases c <;> fin_cases a <;> fin_cases b <;> assumption

set_option maxHeartbeats 4000000 in
theorem cellK_diag (i0 : Fin m) (X : BlockRow m → ℚ)
    (hX : ∀ c, ∑ r, X r * blockJac i0 i0 (bilinLocal (specDiag i0)) r c = 0)
    (hS1 : ∀ c a b, X (blockCoordEquiv m (i0, c), a, b) = 0)
    (κ : Fin m) (hk1 : κ ≠ i0) :
    ∀ c a b, X (blockCoordEquiv m (κ, c), a, b) = 0 := by
  have e0 : X (blockCoordEquiv m (κ, 0), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e1 : X (blockCoordEquiv m (κ, 1), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e2 : X (blockCoordEquiv m (κ, 2), 0, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 0), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e3 : (2) * X (blockCoordEquiv m (κ, 0), 0, 0) + X (blockCoordEquiv m (κ, 0), 0, 1) + (2) * X (blockCoordEquiv m (κ, 1), 0, 0) + X (blockCoordEquiv m (κ, 1), 0, 1) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 0), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e4 : (2) * X (blockCoordEquiv m (κ, 0), 1, 0) + X (blockCoordEquiv m (κ, 0), 1, 1) + (2) * X (blockCoordEquiv m (κ, 1), 1, 0) + X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 0), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e5 : (2) * X (blockCoordEquiv m (κ, 0), 2, 0) + X (blockCoordEquiv m (κ, 0), 2, 1) + (2) * X (blockCoordEquiv m (κ, 1), 2, 0) + X (blockCoordEquiv m (κ, 1), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 0), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e6 : (-1) * X (blockCoordEquiv m (κ, 0), 1, 0) + X (blockCoordEquiv m (κ, 0), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 0), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e7 : (-1) * X (blockCoordEquiv m (κ, 0), 1, 1) + X (blockCoordEquiv m (κ, 0), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 0), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e8 : (-1) * X (blockCoordEquiv m (κ, 0), 1, 2) + X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 0), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e9 : X (blockCoordEquiv m (κ, 0), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e10 : X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e11 : X (blockCoordEquiv m (κ, 2), 1, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 1), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e12 : (2) * X (blockCoordEquiv m (κ, 1), 0, 1) + X (blockCoordEquiv m (κ, 1), 0, 2) + (2) * X (blockCoordEquiv m (κ, 2), 0, 1) + X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 1), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e13 : (2) * X (blockCoordEquiv m (κ, 1), 1, 1) + X (blockCoordEquiv m (κ, 1), 1, 2) + (2) * X (blockCoordEquiv m (κ, 2), 1, 1) + X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 1), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e14 : (2) * X (blockCoordEquiv m (κ, 1), 2, 1) + X (blockCoordEquiv m (κ, 1), 2, 2) + (2) * X (blockCoordEquiv m (κ, 2), 2, 1) + X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 1), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e15 : X (blockCoordEquiv m (κ, 0), 0, 0) + (-1) * X (blockCoordEquiv m (κ, 0), 2, 0) + X (blockCoordEquiv m (κ, 2), 0, 0) + (-1) * X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 1), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e16 : X (blockCoordEquiv m (κ, 0), 0, 1) + (-1) * X (blockCoordEquiv m (κ, 0), 2, 1) + X (blockCoordEquiv m (κ, 2), 0, 1) + (-1) * X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 1), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e17 : X (blockCoordEquiv m (κ, 0), 0, 2) + (-1) * X (blockCoordEquiv m (κ, 0), 2, 2) + X (blockCoordEquiv m (κ, 2), 0, 2) + (-1) * X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 1), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e18 : X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 0))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e19 : X (blockCoordEquiv m (κ, 1), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 1))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e20 : X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, i0), 2), Sum.inr (Sum.inr (blockCoordEquiv m (κ, 2))))
    rw [colC_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e21 : X (blockCoordEquiv m (κ, 0), 0, 0) + (2) * X (blockCoordEquiv m (κ, 0), 0, 2) + X (blockCoordEquiv m (κ, 1), 0, 0) + (2) * X (blockCoordEquiv m (κ, 1), 0, 2) + X (blockCoordEquiv m (κ, 2), 0, 0) + (2) * X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 2), Sum.inl 0)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e22 : X (blockCoordEquiv m (κ, 0), 1, 0) + (2) * X (blockCoordEquiv m (κ, 0), 1, 2) + X (blockCoordEquiv m (κ, 1), 1, 0) + (2) * X (blockCoordEquiv m (κ, 1), 1, 2) + X (blockCoordEquiv m (κ, 2), 1, 0) + (2) * X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 2), Sum.inl 1)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e23 : X (blockCoordEquiv m (κ, 0), 2, 0) + (2) * X (blockCoordEquiv m (κ, 0), 2, 2) + X (blockCoordEquiv m (κ, 1), 2, 0) + (2) * X (blockCoordEquiv m (κ, 1), 2, 2) + X (blockCoordEquiv m (κ, 2), 2, 0) + (2) * X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((κ, i0), 2), Sum.inl 2)
    rw [colA_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e24 : X (blockCoordEquiv m (κ, 2), 0, 0) + (-1) * X (blockCoordEquiv m (κ, 2), 1, 0) + X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 2), Sum.inr (Sum.inl 0))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e25 : X (blockCoordEquiv m (κ, 2), 0, 1) + (-1) * X (blockCoordEquiv m (κ, 2), 1, 1) + X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 2), Sum.inr (Sum.inl 1))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have e26 : X (blockCoordEquiv m (κ, 2), 0, 2) + (-1) * X (blockCoordEquiv m (κ, 2), 1, 2) + X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    have h' := hX (Sum.inl ((i0, κ), 2), Sum.inr (Sum.inl 2))
    rw [colB_eq] at h'
    norm_num [pointRow, pointCol, localU, localV, localW, bilinLocal, localW_bilin_ord, localW_bilin_diag, Xc_add, Xc_extendBlock, Xc_zero, Fin.sum_univ_three, I3, Fp, Gp, Yv, Zv, specDiag, UD, VD, WD, hk1, Ne.symm hk1, hS1] at h'
    linarith
  have t0 : X (blockCoordEquiv m (κ, 0), 0, 0) = 0 := by
    linear_combination (1) * e0
  have t1 : X (blockCoordEquiv m (κ, 0), 0, 1) = 0 := by
    linear_combination (4) * e2 + (2) * e4 + (-2) * e5 + (3) * e7 + (-8) * e8 + (1) * e9 + (-18) * e10 + (-17) * e11 + (8) * e13 + (1) * e14 + (1) * e16 + (-9) * e19 + (-9) * e20 + (-4) * e22 + (4) * e23 + (-4) * e24 + (-1) * e25
  have t2 : X (blockCoordEquiv m (κ, 0), 0, 2) = 0 := by
    linear_combination (-9/2) * e0 + (-9/2) * e1 + (-25/2) * e2 + (2) * e3 + (-6) * e4 + (6) * e5 + (-8) * e7 + (24) * e8 + (-2) * e9 + (54) * e10 + (52) * e11 + (-1) * e12 + (-24) * e13 + (-3) * e14 + (-2) * e16 + (27) * e19 + (27) * e20 + (1/2) * e21 + (12) * e22 + (-12) * e23 + (12) * e24 + (4) * e25
  have t3 : X (blockCoordEquiv m (κ, 0), 1, 0) = 0 := by
    linear_combination (1) * e0 + (2) * e2 + (1/2) * e4 + (-1) * e6 + (-2) * e8 + (-1/2) * e9 + (-9/2) * e10 + (-4) * e11 + (2) * e13 + (-1) * e15 + (2) * e18 + (-1) * e22 + (-1) * e24
  have t4 : X (blockCoordEquiv m (κ, 0), 1, 1) = 0 := by
    linear_combination (1) * e9
  have t5 : X (blockCoordEquiv m (κ, 0), 1, 2) = 0 := by
    linear_combination (-1) * e8 + (1) * e18
  have t6 : X (blockCoordEquiv m (κ, 0), 2, 0) = 0 := by
    linear_combination (1) * e0 + (2) * e2 + (1/2) * e4 + (-2) * e8 + (-1/2) * e9 + (-9/2) * e10 + (-4) * e11 + (2) * e13 + (-1) * e15 + (2) * e18 + (-1) * e22 + (-1) * e24
  have t7 : X (blockCoordEquiv m (κ, 0), 2, 1) = 0 := by
    linear_combination (1) * e7 + (1) * e9
  have t8 : X (blockCoordEquiv m (κ, 0), 2, 2) = 0 := by
    linear_combination (1) * e18
  have t9 : X (blockCoordEquiv m (κ, 1), 0, 0) = 0 := by
    linear_combination (1) * e1
  have t10 : X (blockCoordEquiv m (κ, 1), 0, 1) = 0 := by
    linear_combination (-2) * e0 + (-2) * e1 + (-4) * e2 + (1) * e3 + (-2) * e4 + (2) * e5 + (-3) * e7 + (8) * e8 + (-1) * e9 + (18) * e10 + (17) * e11 + (-8) * e13 + (-1) * e14 + (-1) * e16 + (9) * e19 + (9) * e20 + (4) * e22 + (-4) * e23 + (4) * e24 + (1) * e25
  have t11 : X (blockCoordEquiv m (κ, 1), 0, 2) = 0 := by
    linear_combination (-1/2) * e0 + (-1/2) * e1 + (-1/2) * e2 + (-1) * e17 + (-1) * e18 + (-1) * e20 + (1/2) * e21
  have t12 : X (blockCoordEquiv m (κ, 1), 1, 0) = 0 := by
    linear_combination (-1) * e0 + (-2) * e2 + (1) * e6 + (2) * e8 + (4) * e10 + (4) * e11 + (-2) * e13 + (1) * e15 + (-2) * e18 + (1) * e22 + (1) * e24
  have t13 : X (blockCoordEquiv m (κ, 1), 1, 1) = 0 := by
    linear_combination (1) * e10
  have t14 : X (blockCoordEquiv m (κ, 1), 1, 2) = 0 := by
    linear_combination (-9/2) * e0 + (-9/2) * e1 + (-25/2) * e2 + (2) * e3 + (-6) * e4 + (6) * e5 + (-8) * e7 + (24) * e8 + (-2) * e9 + (52) * e10 + (50) * e11 + (-1) * e12 + (-23) * e13 + (-3) * e14 + (-2) * e16 + (-1) * e17 + (-1) * e18 + (27) * e19 + (25) * e20 + (1/2) * e21 + (12) * e22 + (-12) * e23 + (12) * e24 + (4) * e25 + (1) * e26
  have t15 : X (blockCoordEquiv m (κ, 1), 2, 0) = 0 := by
    linear_combination (-1) * e0 + (-1) * e2 + (1) * e15 + (-2) * e18 + (-2) * e19 + (-2) * e20 + (1) * e23
  have t16 : X (blockCoordEquiv m (κ, 1), 2, 1) = 0 := by
    linear_combination (-2) * e2 + (-1) * e4 + (1) * e5 + (-1) * e7 + (4) * e8 + (9) * e10 + (8) * e11 + (-4) * e13 + (4) * e19 + (4) * e20 + (2) * e22 + (-2) * e23 + (2) * e24
  have t17 : X (blockCoordEquiv m (κ, 1), 2, 2) = 0 := by
    linear_combination (1) * e19
  have t18 : X (blockCoordEquiv m (κ, 2), 0, 0) = 0 := by
    linear_combination (1) * e2
  have t19 : X (blockCoordEquiv m (κ, 2), 0, 1) = 0 := by
    linear_combination (-2) * e2 + (-1) * e4 + (1) * e5 + (-1) * e7 + (4) * e8 + (9) * e10 + (9) * e11 + (-4) * e13 + (-1/2) * e14 + (9/2) * e19 + (9/2) * e20 + (2) * e22 + (-2) * e23 + (2) * e24 + (1) * e25
  have t20 : X (blockCoordEquiv m (κ, 2), 0, 2) = 0 := by
    linear_combination (9/2) * e0 + (9/2) * e1 + (25/2) * e2 + (-2) * e3 + (6) * e4 + (-6) * e5 + (8) * e7 + (-24) * e8 + (2) * e9 + (-54) * e10 + (-52) * e11 + (1) * e12 + (24) * e13 + (3) * e14 + (2) * e16 + (1) * e17 + (1) * e18 + (-27) * e19 + (-26) * e20 + (-1/2) * e21 + (-12) * e22 + (12) * e23 + (-12) * e24 + (-4) * e25
  have t21 : X (blockCoordEquiv m (κ, 2), 1, 0) = 0 := by
    linear_combination (-1/2) * e4 + (2) * e8 + (1/2) * e9 + (9/2) * e10 + (4) * e11 + (-2) * e13 + (-2) * e18 + (1) * e22
  have t22 : X (blockCoordEquiv m (κ, 2), 1, 1) = 0 := by
    linear_combination (1) * e11
  have t23 : X (blockCoordEquiv m (κ, 2), 1, 2) = 0 := by
    linear_combination (9/2) * e0 + (9/2) * e1 + (25/2) * e2 + (-2) * e3 + (6) * e4 + (-6) * e5 + (8) * e7 + (-24) * e8 + (2) * e9 + (-54) * e10 + (-52) * e11 + (1) * e12 + (24) * e13 + (3) * e14 + (2) * e16 + (1) * e17 + (1) * e18 + (-27) * e19 + (-25) * e20 + (-1/2) * e21 + (-12) * e22 + (12) * e23 + (-12) * e24 + (-4) * e25 + (-1) * e26
  have t24 : X (blockCoordEquiv m (κ, 2), 2, 0) = 0 := by
    linear_combination (-1) * e2 + (-1/2) * e4 + (2) * e8 + (1/2) * e9 + (9/2) * e10 + (4) * e11 + (-2) * e13 + (-2) * e18 + (1) * e22 + (1) * e24
  have t25 : X (blockCoordEquiv m (κ, 2), 2, 1) = 0 := by
    linear_combination (2) * e2 + (1) * e4 + (-1) * e5 + (1) * e7 + (-4) * e8 + (-9) * e10 + (-8) * e11 + (4) * e13 + (1/2) * e14 + (-9/2) * e19 + (-9/2) * e20 + (-2) * e22 + (2) * e23 + (-2) * e24
  have t26 : X (blockCoordEquiv m (κ, 2), 2, 2) = 0 := by
    linear_combination (1) * e20
  intro c a b
  fin_cases c <;> fin_cases a <;> fin_cases b <;> assumption

/-- Off-diagonal cells are surjective at their specialization. -/
theorem cell_surj_off (i0 j0 : Fin m) (h : i0 ≠ j0) :
    Function.Surjective (blockJac i0 j0 (bilinLocal (specOff i0 j0))).mulVec := by
  classical
  apply matrix_surjective_of_annihilator
  intro X hX
  have hS := cellS_off i0 j0 h X hX
  funext r
  obtain ⟨k, a, b⟩ := r
  obtain ⟨⟨κ, c⟩, rfl⟩ := (blockCoordEquiv m).surjective k
  by_cases h1 : κ = i0
  · subst h1; exact (hS c a b).1
  by_cases h2 : κ = j0
  · subst h2; exact (hS c a b).2
  exact cellK_off i0 j0 h X hX hS κ h1 h2 c a b

/-- Diagonal cells are surjective at their specialization. -/
theorem cell_surj_diag (i0 : Fin m) :
    Function.Surjective (blockJac i0 i0 (bilinLocal (specDiag i0))).mulVec := by
  classical
  apply matrix_surjective_of_annihilator
  intro X hX
  have hS := cellS_diag i0 X hX
  funext r
  obtain ⟨k, a, b⟩ := r
  obtain ⟨⟨κ, c⟩, rfl⟩ := (blockCoordEquiv m).surjective k
  by_cases h1 : κ = i0
  · subst h1; exact hS c a b
  exact cellK_diag i0 X hX hS κ h1 c a b

/-- The specialization used for the cell `(i0, j0)`. -/
def specCell (i0 j0 : Fin m) : BIdx m → ℚ :=
  if i0 = j0 then specDiag i0 else specOff i0 j0

/-- Every cell Jacobian is surjective at its specialization. -/
theorem cell_surj (i0 j0 : Fin m) :
    Function.Surjective (blockJac i0 j0 (bilinLocal (specCell i0 j0))).mulVec := by
  unfold specCell
  split_ifs with h
  · subst h; exact cell_surj_diag i0
  · exact cell_surj_off i0 j0 h

end MaxrankLinearErrorFull
