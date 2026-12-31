module

public import MaxrankLinearErrorFull.CellsK
public import MaxrankLinearErrorFull.Main

/-!
# Regular decompositions of zero over infinite fields with `2 ≠ 0`

The generic-point argument of `Main` runs over any infinite field in which
`2` is invertible, using the specializations of `CellsK`.
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
open TensorRankCore BMAsymptotics MvPolynomial

variable {m : ℕ} {K : Type*} [Field K]

/-- A nonsingular square column selection implies surjectivity, over any field. -/
theorem matrix_surjective_of_minorK {I J : Type*} [Fintype I] [Fintype J]
    [DecidableEq I] [DecidableEq J] (M : Matrix I J K) (c : I → J)
    (h : (M.submatrix id c).det ≠ 0) : Function.Surjective M.mulVec := by
  have hu := (M.submatrix id c).isUnit_iff_isUnit_det.mpr (isUnit_iff_ne_zero.mpr h)
  have hs := Matrix.mulVec_surjective_iff_isUnit.mpr hu
  have hspan : Submodule.span K (Set.range (M.col ∘ c)) = ⊤ := by
    change Submodule.span K (Set.range (M.submatrix id c).col) = ⊤
    rw [← Matrix.range_mulVecLin, LinearMap.range_eq_top]
    exact hs
  change Function.Surjective M.mulVecLin
  rw [← LinearMap.range_eq_top, Matrix.range_mulVecLin]
  apply top_unique
  rw [← hspan]
  exact Submodule.span_mono (Set.range_comp_subset_range _ _)

/-- The cell Jacobian with indeterminate parameters over `K`. -/
def cellJacPolyK (K : Type*) [Field K] (i j : Fin m) :
    Matrix (BlockRow m) (BlockCol m) (MvPolynomial (BIdx m) K) :=
  blockJac i j (bilinLocal (fun b => X b))

theorem eval_cellJacPolyK (i j : Fin m) (z : BIdx m → K) :
    (cellJacPolyK K i j).map (eval z) = blockJac i j (bilinLocal z) := by
  rw [cellJacPolyK, blockJac_map, map_bilinLocal]
  simp

variable (h2 : (2 : K) ≠ 0)
include h2

def cellColsK (i j : Fin m) : BlockRow m → BlockCol m :=
  Classical.choose (exists_nonsingular_column_selection _ (cell_surjK h2 i j))

theorem cellColsK_det (i j : Fin m) :
    ((blockJac i j (bilinLocal (specCellK (K := K) i j))).submatrix id
      (cellColsK h2 i j)).det ≠ 0 :=
  (Classical.choose_spec (exists_nonsingular_column_selection _ (cell_surjK h2 i j))).2

def cellMinorK (i j : Fin m) : MvPolynomial (BIdx m) K :=
  ((cellJacPolyK K i j).submatrix id (cellColsK h2 i j)).det

theorem eval_cellMinorK (i j : Fin m) (z : BIdx m → K) :
    eval z (cellMinorK h2 i j) =
      ((blockJac i j (bilinLocal z)).submatrix id (cellColsK h2 i j)).det := by
  rw [cellMinorK, RingHom.map_det_submatrix, eval_cellJacPolyK]

theorem cellMinorK_ne_zero (i j : Fin m) : cellMinorK h2 i j ≠ 0 := by
  intro h
  have he := cellColsK_det h2 i j
  rw [← eval_cellMinorK, h, map_zero] at he
  exact he rfl

theorem exists_generic_pointK [Infinite K] (m : ℕ) :
    ∃ z : BIdx m → K, ∀ i j : Fin m,
      Function.Surjective (blockJac i j (bilinLocal z)).mulVec := by
  classical
  let P : MvPolynomial (BIdx m) K := ∏ p : Fin m × Fin m, cellMinorK h2 p.1 p.2
  have hP : P ≠ 0 := Finset.prod_ne_zero_iff.mpr fun p _ => cellMinorK_ne_zero h2 p.1 p.2
  obtain ⟨S, hS⟩ := Infinite.exists_subset_card_eq K (P.totalDegree + 1)
  have : ∃ z : BIdx m → K, eval z P ≠ 0 := by
    by_contra! h
    apply hP
    apply eq_zero_of_eval_zero_at_prod_finset P (fun _ => S)
    · intro c
      rw [hS]
      exact Nat.lt_succ_of_le (P.degreeOf_le_totalDegree c)
    · intro z _
      exact h z
  obtain ⟨z, hz⟩ := this
  refine ⟨z, fun i j => ?_⟩
  have h : eval z (cellMinorK h2 i j) ≠ 0 := by
    simp only [P, map_prod] at hz
    exact Finset.prod_ne_zero_iff.mp hz (i, j) (Finset.mem_univ _)
  rw [eval_cellMinorK] at h
  exact matrix_surjective_of_minorK _ _ h

omit h2 in
/-- The regular decomposition of zero over `K`. -/
def rdzK (z : BIdx m → K) : FactorSpace K (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 16 * m) :=
  famOf (Fintype.equivFinOfCardEq (card_terms m))
    (Sum.elim (fun q => extendBlock (pointRow q) (localU (bilinLocal z) q))
      (fun c => fun x => -cancelA z c x))
    (Sum.elim (fun q => extendBlock (pointCol q) (localV (bilinLocal z) q)) (cancelB z))
    (Sum.elim (fun q => localW (bilinLocal z) q) (cancelC z))

omit h2 in
theorem addMap_rdzK (z : BIdx m → K) : addMap (rdzK z) = 0 := by
  funext k i j
  rw [rdzK, addMap_famOf, Fintype.sum_sum_type]
  simp only [Sum.elim_inl, Sum.elim_inr, neg_mul, Finset.sum_neg_distrib]
  rw [residual_identity]
  simp only [Fintype.sum_sum_type, Pi.zero_apply, Matrix.zero_apply]
  ring

/-- A regular decomposition of zero of length `3 m² + 16 m` over every infinite
field in which `2 ≠ 0`. -/
theorem exists_rdz_of_two_ne_zero [Infinite K] (m : ℕ) :
    ∃ x : FactorSpace K (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 16 * m),
      addMap x = 0 ∧ Function.Surjective (addMapDerivLin x) := by
  obtain ⟨z, hz⟩ := exists_generic_pointK h2 m
  refine ⟨rdzK z, addMap_rdzK z, ?_⟩
  have h := block_diagonal_differential (bilinLocal z) hz
  rw [embedParams_eq_famOf] at h
  exact surjective_append _ _ _ _ _ _ _ _ h

end MaxrankLinearErrorFull
