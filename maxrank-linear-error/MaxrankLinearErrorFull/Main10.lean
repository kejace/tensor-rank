module

public import MaxrankLinearErrorFull.Spec10
public import MaxrankLinearErrorFull.MainAlg

/-!
# The bound `3 m² + 10 m`

Every cell of the `10 m` family is surjective at one of the four
specializations of `Spec10`; a generic point serves all cells at once, and
the regular decomposition of zero gives `MaxR(n,n,n) ≤ 3m² + 10m` with
`m = ⌈n/3⌉` over ℝ, ℂ, real closed fields and algebraically closed fields
of characteristic `≠ 2`.
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
namespace Ten
open TensorRankCore BMAsymptotics MvPolynomial MaxrankLinearError

variable {m : ℕ} {K : Type*} [Field K]

theorem card_compl_erase_even (S : Finset (Fin m)) (ks : Fin m) (hks : ks ∉ S)
    (h : ¬ Even Sᶜ.card) : Even (insert ks S)ᶜ.card := by
  rw [Finset.compl_insert, Finset.card_erase_of_mem (Finset.mem_compl.mpr hks)]
  have hp : 0 < Sᶜ.card := Finset.card_pos.mpr ⟨ks, Finset.mem_compl.mpr hks⟩
  rcases Nat.even_or_odd Sᶜ.card with he | ho
  · exact absurd he h
  · obtain ⟨t, ht⟩ := ho; exact ⟨t, by omega⟩

theorem exists_out (S : Finset (Fin m)) (h : ¬ Even Sᶜ.card) : ∃ ks, ks ∉ S := by
  by_contra! hall
  apply h
  have : Sᶜ = ∅ := Finset.eq_empty_of_forall_notMem fun x hx => Finset.mem_compl.mp hx (hall x)
  rw [this]; exact ⟨0, rfl⟩

/-- Every cell is surjective at some specialization. -/
theorem cell_surj10 (h2 : (2 : K) ≠ 0) (i0 j0 : Fin m) :
    ∃ θ : P10 m → K, Function.Surjective (J10 i0 j0 θ).mulVec := by
  classical
  by_cases hd : i0 = j0
  · subst hd
    by_cases he : Even ({i0} : Finset (Fin m))ᶜ.card
    · obtain ⟨r, pt, hp⟩ := exists_pairing _ he
      exact ⟨_, cell_surj_D h2 i0 r pt hp⟩
    · obtain ⟨ks, hks⟩ := exists_out _ he
      have he' := card_compl_erase_even _ ks hks he
      obtain ⟨r, pt, hp⟩ := exists_pairing _ he'
      have hk : ks ≠ i0 := fun h => hks (by simp [h])
      have hS : ({i0, ks} : Finset (Fin m)) = insert ks {i0} := Finset.pair_comm _ _
      exact ⟨_, cell_surj_Dp h2 i0 ks hk r pt (by rw [hS]; exact hp)⟩
  · by_cases he : Even ({i0, j0} : Finset (Fin m))ᶜ.card
    · obtain ⟨r, pt, hp⟩ := exists_pairing _ he
      exact ⟨_, cell_surj_B h2 i0 j0 hd r pt hp⟩
    · obtain ⟨ks, hks⟩ := exists_out _ he
      have he' := card_compl_erase_even _ ks hks he
      obtain ⟨r, pt, hp⟩ := exists_pairing _ he'
      have hk : ks ≠ i0 := fun h => hks (by simp [h])
      have hk2 : ks ≠ j0 := fun h => hks (by simp [h])
      have hS : ({i0, j0, ks} : Finset (Fin m)) = insert ks {i0, j0} := by
        ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto
      exact ⟨_, cell_surj_Bp h2 i0 j0 ks hd hk hk2 r pt (by rw [hS]; exact hp)⟩

/-- The cell matrix with indeterminate parameters. -/
def J10Poly (K : Type*) [Field K] (i j : Fin m) :
    Matrix (BlockRow m) (BlockCol m ⊕ Ex) (MvPolynomial (P10 m) K) :=
  J10 i j (fun b => X b)

theorem eval_J10Poly (i j : Fin m) (z : P10 m → K) :
    (J10Poly K i j).map (eval z) = J10 i j z := by
  rw [J10Poly, J10_map]; simp

variable (h2 : (2 : K) ≠ 0)
include h2

def spec10 (i j : Fin m) : P10 m → K := Classical.choose (cell_surj10 h2 i j)

open Classical in
def cols10 (i j : Fin m) : BlockRow m → BlockCol m ⊕ Ex :=
  Classical.choose (exists_nonsingular_column_selection _
    (Classical.choose_spec (cell_surj10 h2 i j)))

open Classical in
theorem cols10_det (i j : Fin m) :
    ((J10 i j (spec10 h2 i j)).submatrix id (cols10 h2 i j)).det ≠ 0 :=
  (Classical.choose_spec (exists_nonsingular_column_selection _
    (Classical.choose_spec (cell_surj10 h2 i j)))).2

def minor10 (i j : Fin m) : MvPolynomial (P10 m) K :=
  ((J10Poly K i j).submatrix id (cols10 h2 i j)).det

theorem eval_minor10 (i j : Fin m) (z : P10 m → K) :
    eval z (minor10 h2 i j) = ((J10 i j z).submatrix id (cols10 h2 i j)).det := by
  rw [minor10, RingHom.map_det_submatrix, eval_J10Poly]

theorem minor10_ne_zero (i j : Fin m) : minor10 h2 i j ≠ 0 := by
  intro h
  have he := cols10_det h2 i j
  rw [← eval_minor10, h, map_zero] at he
  exact he rfl

theorem exists_generic_point10 [Infinite K] (m : ℕ) :
    ∃ z : P10 m → K, ∀ i j : Fin m, Function.Surjective (J10 i j z).mulVec := by
  classical
  let P : MvPolynomial (P10 m) K := ∏ p : Fin m × Fin m, minor10 h2 p.1 p.2
  have hP : P ≠ 0 := Finset.prod_ne_zero_iff.mpr fun p _ => minor10_ne_zero h2 p.1 p.2
  obtain ⟨S, hS⟩ := Infinite.exists_subset_card_eq K (P.totalDegree + 1)
  have : ∃ z : P10 m → K, eval z P ≠ 0 := by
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
  have h : eval z (minor10 h2 i j) ≠ 0 := by
    simp only [P, map_prod] at hz
    exact Finset.prod_ne_zero_iff.mp hz (i, j) (Finset.mem_univ _)
  rw [eval_minor10] at h
  exact matrix_surjective_of_minorK _ _ h

/-- A regular decomposition of zero of length `3 m² + 10 m` over every infinite
field with `2 ≠ 0`. -/
theorem exists_rdz10 [Infinite K] (m : ℕ) :
    ∃ x : FactorSpace K (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 10 * m),
      addMap x = 0 ∧ Function.Surjective (addMapDerivLin x) := by
  obtain ⟨z, hz⟩ := exists_generic_point10 h2 m
  exact ⟨rdz10 z, addMap_rdz10 z, surj_rdz10 z hz⟩

omit h2

theorem exists_real_rdz10 (m : ℕ) :
    ∃ x : FactorSpace ℝ (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 10 * m),
      addMap x = 0 ∧ Function.Surjective (addMapDeriv x) := by
  obtain ⟨x, h0, hs⟩ := exists_rdz10 (K := ℚ) (by norm_num) m
  refine ⟨mapFactors (Rat.castHom ℝ) x, ?_, surjective_addMapDerivLin_map_rat_to_real x hs⟩
  rw [addMap_mapFactors, h0]
  funext k i j
  simp [mapTensor]

theorem maxRankLe10_real (n : ℕ) :
    MaxRankLe ℝ n n n (3 * ((n + 2) / 3) ^ 2 + 10 * ((n + 2) / 3)) := by
  obtain ⟨x, h0, hs⟩ := exists_real_rdz10 ((n + 2) / 3)
  exact maxRankLe_format_le (three_mul_ceil_div_three_ge n)
    (maxRankLe_real_of_regularZeroDecomp x h0 hs)

theorem maxRankLe10_complex (n : ℕ) :
    MaxRankLe ℂ n n n (3 * ((n + 2) / 3) ^ 2 + 10 * ((n + 2) / 3)) := by
  obtain ⟨x, h0, hs⟩ := exists_real_rdz10 ((n + 2) / 3)
  exact maxRankLe_format_le (three_mul_ceil_div_three_ge n)
    (maxRankLe_complex_of_real_regularZeroDecomp x h0 hs)

theorem maxRankLe10_realClosed (R : Type*) [Field R] [IsRealClosed R] (n : ℕ) :
    MaxRankLe R n n n (3 * ((n + 2) / 3) ^ 2 + 10 * ((n + 2) / 3)) := by
  obtain ⟨x, h0, hs⟩ := exists_real_rdz10 ((n + 2) / 3)
  exact maxRankLe_format_le (three_mul_ceil_div_three_ge n)
    (maxRankLe_realClosed_of_regularZeroDecomp R x h0 hs)

theorem maxRankLe10_algClosed (K : Type*) [Field K] [IsAlgClosed K] (h2 : (2 : K) ≠ 0)
    (n : ℕ) : MaxRankLe K n n n (3 * ((n + 2) / 3) ^ 2 + 10 * ((n + 2) / 3)) := by
  obtain ⟨x, h0, hs⟩ := exists_rdz10 h2 ((n + 2) / 3)
  exact maxRankLe_format_le (three_mul_ceil_div_three_ge n)
    (BMAlg.maxRankLe_of_rdz_algClosed x h0 hs)

theorem bound10_le (n : ℕ) :
    3 * (3 * ((n + 2) / 3) ^ 2 + 10 * ((n + 2) / 3)) ≤ n ^ 2 + 14 * n + 24 := by
  have h : 3 * ((n + 2) / 3) ≤ n + 2 := Nat.mul_div_le (n + 2) 3
  generalize (n + 2) / 3 = k at h ⊢
  nlinarith [h, Nat.mul_le_mul h h]

theorem bound10_le_real (n : ℕ) :
    ((3 * ((n + 2) / 3) ^ 2 + 10 * ((n + 2) / 3) : ℕ) : ℝ) ≤ (n : ℝ) ^ 2 / 3 + 14 * n / 3 + 8 := by
  have h := bound10_le n
  have h' : ((3 * (3 * ((n + 2) / 3) ^ 2 + 10 * ((n + 2) / 3)) : ℕ) : ℝ) ≤
      ((n ^ 2 + 14 * n + 24 : ℕ) : ℝ) := by exact_mod_cast h
  push_cast at h' ⊢
  linarith

/-- **Theorem 1.1 (upper bound)** over ℝ: `MaxR(n,n,n) ≤ 3m² + 10m ≤ n²/3 + 14n/3 + 8`. -/
theorem main10_real (n : ℕ) : ∃ r : ℕ, MaxRankLe ℝ n n n r ∧
    (r : ℝ) ≤ (n : ℝ) ^ 2 / 3 + 14 * n / 3 + 8 :=
  ⟨_, maxRankLe10_real n, bound10_le_real n⟩

/-- **Theorem 1.1 (upper bound)** over every real closed field. -/
theorem main10_realClosed (R : Type*) [Field R] [IsRealClosed R] (n : ℕ) :
    ∃ r : ℕ, MaxRankLe R n n n r ∧ (r : ℝ) ≤ (n : ℝ) ^ 2 / 3 + 14 * n / 3 + 8 :=
  ⟨_, maxRankLe10_realClosed R n, bound10_le_real n⟩

/-- **Theorem 1.1 (upper bound)** over every algebraically closed field of characteristic `≠ 2`. -/
theorem main10_algClosed (K : Type*) [Field K] [IsAlgClosed K] (h2 : (2 : K) ≠ 0) (n : ℕ) :
    ∃ r : ℕ, MaxRankLe K n n n r ∧ (r : ℝ) ≤ (n : ℝ) ^ 2 / 3 + 14 * n / 3 + 8 :=
  ⟨_, maxRankLe10_algClosed K h2 n, bound10_le_real n⟩

end Ten
end MaxrankLinearErrorFull
