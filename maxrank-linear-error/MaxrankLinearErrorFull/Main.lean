module

public import MaxrankLinearErrorFull.Cells
public import MaxrankLinearErrorFull.BoundedGridRegularSeed
public import MaxrankLinearErrorFull.FormatMonotonicity
public import MaxrankLinearErrorFull.DimensionLower
public import MaxrankLinearErrorFull.FieldTransfer

/-!
# The linear-error bound

A generic rational point of the bilinear family makes every cell Jacobian
surjective at once. Appending the `14 m` cancellation terms gives a regular
decomposition of zero of length `3 m² + 16 m`, hence the rank bound.
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
open TensorRankCore BMAsymptotics MvPolynomial MaxrankLinearError

variable {m : ℕ}

theorem blockJac_map {R S : Type*} [CommSemiring R] [CommSemiring S] (φ : R →+* S)
    (i j : Fin m) (p : LocalParams m R) :
    (blockJac i j p).map φ = blockJac i j (fun c => φ (p c)) := by
  ext r c
  rcases c with ⟨q, a | (b | k)⟩ <;>
    simp only [Matrix.map_apply, blockJac, localU, localV, localW] <;> split_ifs <;> simp

/-- The cell Jacobian with indeterminate parameters. -/
def cellJacPoly (i j : Fin m) :
    Matrix (BlockRow m) (BlockCol m) (MvPolynomial (BIdx m) ℚ) :=
  blockJac i j (bilinLocal (fun b => X b))

theorem eval_cellJacPoly (i j : Fin m) (z : BIdx m → ℚ) :
    (cellJacPoly i j).map (eval z) = blockJac i j (bilinLocal z) := by
  rw [cellJacPoly, blockJac_map, map_bilinLocal]
  simp

/-- Columns of a nonsingular minor at the explicit specialization. -/
def cellCols (i j : Fin m) : BlockRow m → BlockCol m :=
  Classical.choose (exists_nonsingular_column_selection _ (cell_surj i j))

theorem cellCols_det (i j : Fin m) :
    ((blockJac i j (bilinLocal (specCell i j))).submatrix id (cellCols i j)).det ≠ 0 :=
  (Classical.choose_spec (exists_nonsingular_column_selection _ (cell_surj i j))).2

/-- The minor as a polynomial in the parameters. -/
def cellMinor (i j : Fin m) : MvPolynomial (BIdx m) ℚ :=
  ((cellJacPoly i j).submatrix id (cellCols i j)).det

theorem eval_cellMinor (i j : Fin m) (z : BIdx m → ℚ) :
    eval z (cellMinor i j) =
      ((blockJac i j (bilinLocal z)).submatrix id (cellCols i j)).det := by
  rw [cellMinor, RingHom.map_det_submatrix, eval_cellJacPoly]

theorem cellMinor_ne_zero (i j : Fin m) : cellMinor i j ≠ 0 := by
  intro h
  have he := cellCols_det i j
  rw [← eval_cellMinor, h, map_zero] at he
  exact he rfl

/-- Product of all cell minors. -/
def cellProduct (m : ℕ) : MvPolynomial (BIdx m) ℚ :=
  ∏ p : Fin m × Fin m, cellMinor p.1 p.2

theorem cellProduct_ne_zero (m : ℕ) : cellProduct m ≠ 0 :=
  Finset.prod_ne_zero_iff.mpr fun p _ => cellMinor_ne_zero p.1 p.2

/-- A rational parameter point at which every cell is surjective. -/
theorem exists_generic_point (m : ℕ) :
    ∃ z : BIdx m → ℚ, ∀ i j : Fin m, Function.Surjective (blockJac i j (bilinLocal z)).mulVec := by
  obtain ⟨z, -, hz⟩ := exists_eval_ne_zero_on_grid (cellProduct m) (cellProduct_ne_zero m)
    (cellProduct m).totalDegree le_rfl
  refine ⟨z, fun i j => ?_⟩
  have h : eval z (cellMinor i j) ≠ 0 := by
    rw [cellProduct, map_prod, Finset.prod_ne_zero_iff] at hz
    exact hz (i, j) (Finset.mem_univ _)
  rw [eval_cellMinor] at h
  exact matrix_surjective_of_minor _ _ h

theorem card_terms (m : ℕ) :
    Fintype.card (BlockPoint m ⊕ CancelIdx m) = 3 * m ^ 2 + 16 * m := by
  rw [Fintype.card_sum, card_blockPoint, card_cancelIdx]
  ring

/-- The regular decomposition of zero of length `3 m² + 16 m`. -/
def rdz (z : BIdx m → ℚ) : FactorSpace ℚ (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 16 * m) :=
  famOf (Fintype.equivFinOfCardEq (card_terms m))
    (Sum.elim (fun q => extendBlock (pointRow q) (localU (bilinLocal z) q))
      (fun c => fun x => -cancelA z c x))
    (Sum.elim (fun q => extendBlock (pointCol q) (localV (bilinLocal z) q)) (cancelB z))
    (Sum.elim (fun q => localW (bilinLocal z) q) (cancelC z))

theorem addMap_rdz (z : BIdx m → ℚ) : addMap (rdz z) = 0 := by
  funext k i j
  rw [rdz, addMap_famOf, Fintype.sum_sum_type]
  simp only [Sum.elim_inl, Sum.elim_inr, neg_mul, Finset.sum_neg_distrib]
  rw [residual_identity]
  simp only [Fintype.sum_sum_type, Pi.zero_apply, Matrix.zero_apply]
  ring

theorem surjective_rdz (z : BIdx m → ℚ)
    (hz : ∀ i j : Fin m, Function.Surjective (blockJac i j (bilinLocal z)).mulVec) :
    Function.Surjective (addMapDerivLin (rdz z)) := by
  have h := block_diagonal_differential (bilinLocal z) hz
  rw [embedParams_eq_famOf] at h
  exact surjective_append _ _ _ _ _ _ _ _ h

/-- A rational regular decomposition of zero in format `3m` of length `3 m² + 16 m`. -/
theorem exists_rational_rdz (m : ℕ) :
    ∃ x : FactorSpace ℚ (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 16 * m),
      addMap x = 0 ∧ Function.Surjective (addMapDerivLin x) := by
  obtain ⟨z, hz⟩ := exists_generic_point m
  exact ⟨rdz z, addMap_rdz z, surjective_rdz z hz⟩

/-- The real regular decomposition obtained by scalar extension. -/
theorem exists_real_rdz (m : ℕ) :
    ∃ x : FactorSpace ℝ (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 16 * m),
      addMap x = 0 ∧ Function.Surjective (addMapDeriv x) := by
  obtain ⟨x, h0, hs⟩ := exists_rational_rdz m
  refine ⟨mapFactors (Rat.castHom ℝ) x, ?_, surjective_addMapDerivLin_map_rat_to_real x hs⟩
  rw [addMap_mapFactors, h0]
  funext k i j
  simp [mapTensor]

theorem maxRankLe_real_three_mul (m : ℕ) :
    MaxRankLe ℝ (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 16 * m) := by
  obtain ⟨x, h0, hs⟩ := exists_real_rdz m
  exact maxRankLe_real_of_regularZeroDecomp x h0 hs

theorem maxRankLe_complex_three_mul (m : ℕ) :
    MaxRankLe ℂ (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 16 * m) := by
  obtain ⟨x, h0, hs⟩ := exists_real_rdz m
  exact maxRankLe_complex_of_real_regularZeroDecomp x h0 hs

/-- **Main theorem**, real numbers: with `m = ⌈n/3⌉`, `MaxR(n,n,n) ≤ 3m² + 16m`. -/
theorem maxRankLe_real (n : ℕ) :
    MaxRankLe ℝ n n n (3 * ((n + 2) / 3) ^ 2 + 16 * ((n + 2) / 3)) :=
  maxRankLe_format_le (three_mul_ceil_div_three_ge n) (maxRankLe_real_three_mul _)

/-- **Main theorem**, complex numbers. -/
theorem maxRankLe_complex (n : ℕ) :
    MaxRankLe ℂ n n n (3 * ((n + 2) / 3) ^ 2 + 16 * ((n + 2) / 3)) :=
  maxRankLe_format_le (three_mul_ceil_div_three_ge n) (maxRankLe_complex_three_mul _)

/-- **Main theorem**, every real closed field. -/
theorem maxRankLe_realClosed (R : Type*) [Field R] [IsRealClosed R] (n : ℕ) :
    MaxRankLe R n n n (3 * ((n + 2) / 3) ^ 2 + 16 * ((n + 2) / 3)) := by
  obtain ⟨x, h0, hs⟩ := exists_real_rdz ((n + 2) / 3)
  exact maxRankLe_format_le (three_mul_ceil_div_three_ge n)
    (maxRankLe_realClosed_of_regularZeroDecomp R x h0 hs)

/-- **Main theorem**, every algebraically closed field of characteristic zero. -/
theorem maxRankLe_algClosed_charZero (K : Type*) [Field K] [CharZero K] [IsAlgClosed K]
    (n : ℕ) : MaxRankLe K n n n (3 * ((n + 2) / 3) ^ 2 + 16 * ((n + 2) / 3)) :=
  maxRankLe_of_complex (maxRankLe_complex n)

/-- The explicit quadratic bound `3m² + 16m ≤ n²/3 + 20n/3 + 12`, cleared of denominators. -/
theorem bound_le (n : ℕ) :
    3 * (3 * ((n + 2) / 3) ^ 2 + 16 * ((n + 2) / 3)) ≤ n ^ 2 + 20 * n + 36 := by
  have h : 3 * ((n + 2) / 3) ≤ n + 2 := Nat.mul_div_le (n + 2) 3
  generalize (n + 2) / 3 = k at h ⊢
  nlinarith [h, Nat.mul_le_mul h h]

/-- The bound in the form stated in the paper. -/
theorem bound_le_real (n : ℕ) :
    ((3 * ((n + 2) / 3) ^ 2 + 16 * ((n + 2) / 3) : ℕ) : ℝ) ≤ (n : ℝ) ^ 2 / 3 + 20 * n / 3 + 12 := by
  have h := bound_le n
  have h' : ((3 * (3 * ((n + 2) / 3) ^ 2 + 16 * ((n + 2) / 3)) : ℕ) : ℝ) ≤
      ((n ^ 2 + 20 * n + 36 : ℕ) : ℝ) := by exact_mod_cast h
  push_cast at h' ⊢
  linarith

/-- Combined statement over ℝ with the explicit quadratic bound. -/
theorem main_real (n : ℕ) : ∃ r : ℕ, MaxRankLe ℝ n n n r ∧
    (r : ℝ) ≤ (n : ℝ) ^ 2 / 3 + 20 * n / 3 + 12 :=
  ⟨_, maxRankLe_real n, bound_le_real n⟩

/-- The dimension lower bound, for comparison. -/
theorem lower_real {n r : ℕ} (hn : 1 ≤ n) (h : MaxRankLe ℝ n n n r) :
    n ^ 3 ≤ r * (3 * n - 2) :=
  maxRankLe_real_lower hn h

/-- The dimension lower bound over `ℂ`. -/
theorem lower_complex {n r : ℕ} (hn : 1 ≤ n) (h : MaxRankLe ℂ n n n r) :
    n ^ 3 ≤ r * (3 * n - 2) :=
  maxRankLe_complex_lower hn h

/-- The dimension lower bound over every real closed field. -/
theorem lower_realClosed (R : Type*) [Field R] [IsRealClosed R] {n r : ℕ} (hn : 1 ≤ n)
    (h : MaxRankLe R n n n r) : n ^ 3 ≤ r * (3 * n - 2) :=
  maxRankLe_realClosed_lower hn h

/-- The dimension lower bound over every algebraically closed field of characteristic zero. -/
theorem lower_algClosed_charZero (K : Type*) [Field K] [CharZero K] [IsAlgClosed K]
    {n r : ℕ} (hn : 1 ≤ n) (h : MaxRankLe K n n n r) : n ^ 3 ≤ r * (3 * n - 2) :=
  maxRankLe_complex_lower hn (maxRankLe_complex_of h)

end MaxrankLinearErrorFull
