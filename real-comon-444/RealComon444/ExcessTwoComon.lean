module

public import RealComon444.Defs
public import RealComon444.LowWedge

/-!
# Base cases for the excess argument

The results here establish the zero-excess branch using the alternating equations twice.
The positive-excess branches require the one- and two-dimensional wedge-span replacement
arguments; those arguments are not supplied by the zero-dimensional partialization result.
-/

@[expose] public section

namespace RealComon444

open TensorRankCore

/-- Zero ordinary rank is exactly the zero tensor. -/
theorem hasRankLe_zero_iff {n : ℕ} (T : Tensor3 ℝ n n n) :
    HasRankLe T 0 ↔ T = 0 := by
  constructor
  · rintro ⟨u, v, w, hT⟩
    ext k i j
    simpa using hT k i j
  · rintro rfl
    exact hasRankLe_zero

theorem hasSymRankLe_zero_iff {n : ℕ} (T : Tensor3 ℝ n n n) :
    HasSymRankLe T 0 ↔ T = 0 := by
  constructor
  · intro h
    exact (hasRankLe_zero_iff T).mp (hasSymRankLe_imp_hasRankLe h)
  · rintro rfl
    exact hasSymRankLe_zero

/-- Flattening rank cannot exceed the ambient number of variables. -/
theorem essentialDim_le_ambient {n : ℕ} (T : Tensor3 ℝ n n n) : essentialDim T ≤ n := by
  simpa only [essentialDim, Fintype.card_fin] using Matrix.rank_le_card_height (flatMat T)

/-- The ordinary rank bounds the flattening rank, without a symmetry assumption. -/
theorem essentialDim_le_of_hasRankLe {n r : ℕ} {T : Tensor3 ℝ n n n}
    (h : HasRankLe T r) : essentialDim T ≤ r := by
  obtain ⟨u, v, w, hT⟩ := h
  let A := factorMatrix u
  let B : Matrix (Fin r) (Fin n × Fin n) ℝ := fun a ij => v a ij.1 * w a ij.2
  have hf : flatMat T = A * B := by
    ext i ⟨j, k⟩
    change T k i j = ∑ a, u a i * (v a j * w a k)
    rw [hT]
    exact Finset.sum_congr rfl fun a _ => by ring
  unfold essentialDim
  rw [hf]
  exact (Matrix.rank_mul_le_left A B).trans (Matrix.rank_le_width A)

/-- A tensor of zero essential dimension is zero, in all ambient dimensions. -/
theorem eq_zero_of_essentialDim_eq_zero {n : ℕ} {T : Tensor3 ℝ n n n}
    (h : essentialDim T = 0) : T = 0 := by
  have hs : Submodule.span ℝ (Set.range (flatMat T).col) = ⊥ :=
    Submodule.finrank_eq_zero.mp h
  ext k i j
  have hm : (flatMat T).col (j, k) ∈ Submodule.span ℝ (Set.range (flatMat T).col) :=
    Submodule.subset_span ⟨(j, k), rfl⟩
  have hc : (flatMat T).col (j, k) = 0 := by simpa only [hs, Submodule.mem_bot] using hm
  exact congrFun hc i

@[simp] theorem essentialDim_zero (n : ℕ) :
    essentialDim (0 : Tensor3 ℝ n n n) = 0 :=
  Matrix.rank_zero

theorem essentialDim_eq_zero_iff {n : ℕ} (T : Tensor3 ℝ n n n) :
    essentialDim T = 0 ↔ T = 0 :=
  ⟨eq_zero_of_essentialDim_eq_zero, fun h => h ▸ essentialDim_zero n⟩

/-- A term `a ⊗ l ⊗ l` with `a ∧ l = 0` is a weighted cube, including zero factors. -/
theorem exists_cube_coeff_of_wedge_zero {n : ℕ} {a l : Fin n → ℝ}
    (h : wedgeMat l a = 0) :
    ∃ c : ℝ, ∀ k i j, a k * l i * l j = c * (l i * l j * l k) := by
  rcases (wedgeMat_eq_zero_iff l a).mp h with hl | ⟨c, hc⟩
  · exact ⟨0, fun k i j => by simp [hl]⟩
  · exact ⟨c, fun k i j => by simp only [hc, Pi.smul_apply, smul_eq_mul]; ring⟩

/-- Once the remaining observed wedges vanish, partial symmetry becomes full symmetry
term by term. Real cube roots absorb all signed coefficients. -/
theorem hasSymRankLe_of_partial_wedges_zero {n r : ℕ} {T : Tensor3 ℝ n n n}
    (u l : Fin r → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ a, u a k * l a i * l a j)
    (hw : ∀ a, wedgeMat (l a) (u a) = 0) : HasSymRankLe T r := by
  classical
  choose c hc using fun a => exists_cube_coeff_of_wedge_zero (hw a)
  apply hasSymRankLe_iff_weighted_real.mpr
  exact ⟨c, l, fun k i j => (hT k i j).trans
    (Finset.sum_congr rfl fun a _ => hc a k i j)⟩

/-- Zero excess implies partialization using the dimension-zero branch alone. -/
theorem partialization_of_rank_le_essentialDim {n r : ℕ} {T : Tensor3 ℝ n n n}
    (hSym : IsSymmetric T) (h : HasRankLe T r) (hr : r ≤ essentialDim T) :
    IsPartialSymDecomp T r := by
  obtain ⟨u, v, w, hT⟩ := h
  apply partialization_of_wedge_dim_eq_zero u v w hT
  have hbound := essentialDim_add_wedge_dim_le u v w hT hSym
  omega

/-- The zero-excess Comon theorem, valid in every real dimension. -/
theorem real_comon_of_rank_le_essentialDim {n r : ℕ} {T : Tensor3 ℝ n n n}
    (hSym : IsSymmetric T) (h : HasRankLe T r) (hr : r ≤ essentialDim T) :
    HasSymRankLe T r := by
  obtain ⟨u, l, hT⟩ := partialization_of_rank_le_essentialDim hSym h hr
  have hcp : ∀ k i j, T k i j = ∑ a, l a i * u a j * l a k := by
    intro k i j
    rw [hSym.swap02 k i j, hT]
    exact Finset.sum_congr rfl fun a _ => by ring
  have hw : Module.finrank ℝ (wedgeSpan l u) = 0 := by
    have hbound := essentialDim_add_wedge_dim_le l u l hcp hSym
    omega
  exact hasSymRankLe_of_partial_wedges_zero u l hT ((wedgeSpan_finrank_eq_zero_iff l u).mp hw)

/-- Rank-one real symmetric tensors are real cubes. -/
theorem real_comon_rank_one {n : ℕ} {T : Tensor3 ℝ n n n}
    (hSym : IsSymmetric T) (h : HasRankLe T 1) : HasSymRankLe T 1 := by
  by_cases h0 : T = 0
  · subst T
    exact hasSymRankLe_mono hasSymRankLe_zero (Nat.zero_le 1)
  · apply real_comon_of_rank_le_essentialDim hSym h
    have hd : essentialDim T ≠ 0 := fun hd => h0 (eq_zero_of_essentialDim_eq_zero hd)
    omega

/-- Both boundary ranks are included, including zero ambient dimension. -/
theorem real_comon_rank_le_one {n r : ℕ} {T : Tensor3 ℝ n n n}
    (hSym : IsSymmetric T) (h : HasRankLe T r) (hr : r ≤ 1) : HasSymRankLe T r := by
  interval_cases r
  · exact (hasSymRankLe_zero_iff T).mpr ((hasRankLe_zero_iff T).mp h)
  · exact real_comon_rank_one hSym h

/-- A symmetric tensor supported on a line is a single real cube. -/
theorem hasSymRankLe_of_essentialDim_le_one {n : ℕ} {T : Tensor3 ℝ n n n}
    (hSym : IsSymmetric T) (hd : essentialDim T ≤ 1) : HasSymRankLe T 1 := by
  classical
  let S := Submodule.span ℝ (Set.range (flatMat T).col)
  obtain ⟨v, hv⟩ := (finrank_le_one_iff (K := ℝ) (V := S)).mp hd
  let l : Fin n → ℝ := v.val
  have hcolumns : ∀ ij : Fin n × Fin n, ∃ c : ℝ,
      ∀ i, T ij.2 i ij.1 = c * l i := by
    intro ij
    let x : S := ⟨(flatMat T).col ij, Submodule.subset_span ⟨ij, rfl⟩⟩
    obtain ⟨c, hc⟩ := hv x
    exact ⟨c, fun i => (congrArg (fun y : S => y.val i) hc).symm⟩
  choose c hc using hcolumns
  by_cases hl : l = 0
  · have h0 : T = 0 := by
      ext k i j
      rw [hc (j, k) i]
      simp [hl]
    subst T
    exact hasSymRankLe_mono hasSymRankLe_zero (Nat.zero_le 1)
  · obtain ⟨p, hp⟩ : ∃ p, l p ≠ 0 := by
      simpa only [funext_iff, Pi.zero_apply, not_forall] using hl
    have hscale : ∀ k i j, T k i j = (l i / l p) * T k p j := by
      intro k i j
      rw [hc (j, k) i, hc (j, k) p]
      field_simp
    apply hasSymRankLe_iff_weighted_real.mpr
    refine ⟨fun _ => T p p p / l p ^ 3, fun _ => l, fun k i j => ?_⟩
    simp only [Fin.sum_univ_one]
    calc
      T k i j = (l i / l p) * T k p j := hscale k i j
      _ = (l i / l p) * ((l j / l p) * T k p p) := by
        rw [hSym.swap12 k p j, hscale k j p]
      _ = (l i / l p) * ((l j / l p) * ((l k / l p) * T p p p)) := by
        rw [hSym.swap01 k p p, hscale p k p]
      _ = (T p p p / l p ^ 3) * (l i * l j * l k) := by
        field_simp

/-- Essential dimension at most one gives Comon equality at every rank bound. -/
theorem real_comon_of_essentialDim_le_one {n r : ℕ} {T : Tensor3 ℝ n n n}
    (hSym : IsSymmetric T) (hd : essentialDim T ≤ 1) (h : HasRankLe T r) :
    HasSymRankLe T r := by
  by_cases hr : r = 0
  · subst r
    exact (hasSymRankLe_zero_iff T).mpr ((hasRankLe_zero_iff T).mp h)
  · exact hasSymRankLe_mono (hasSymRankLe_of_essentialDim_le_one hSym hd) (by omega)

/-- The binary bound and zero-excess branch already imply binary real Comon. -/
theorem real_comon_dim2_of_bound (hbin : MaxSymRankLe ℝ 2 3)
    {r : ℕ} {T : Tensor3 ℝ 2 2 2} (hSym : IsSymmetric T) (h : HasRankLe T r) :
    HasSymRankLe T r := by
  by_cases hr : 3 ≤ r
  · exact hasSymRankLe_mono (hbin T hSym) hr
  · by_cases hd : essentialDim T ≤ 1
    · exact real_comon_of_essentialDim_le_one hSym hd h
    · exact real_comon_of_rank_le_essentialDim hSym h (by omega)

/-- In every ambient dimension, ordinary rank at most two equals symmetric rank. -/
theorem real_comon_rank_le_two {n r : ℕ} {T : Tensor3 ℝ n n n}
    (hSym : IsSymmetric T) (h : HasRankLe T r) (hr : r ≤ 2) : HasSymRankLe T r := by
  by_cases hd : essentialDim T ≤ 1
  · exact real_comon_of_essentialDim_le_one hSym hd h
  · exact real_comon_of_rank_le_essentialDim hSym h (by omega)

/-- The high-rank ternary branch needs only the given maximum-rank bound. -/
theorem real_comon_dim3_of_bounds_high_rank (htern : MaxSymRankLe ℝ 3 5)
    {r : ℕ} {T : Tensor3 ℝ 3 3 3} (hSym : IsSymmetric T) (hr : 5 ≤ r) :
    HasSymRankLe T r :=
  hasSymRankLe_mono (htern T hSym) hr

/-- The corresponding high-rank quaternary branch. -/
theorem real_comon_dim4_of_bounds_high_rank (hquat : MaxSymRankLe ℝ 4 7)
    {r : ℕ} {T : Tensor3 ℝ 4 4 4} (hSym : IsSymmetric T) (hr : 7 ≤ r) :
    HasSymRankLe T r :=
  hasSymRankLe_mono (hquat T hSym) hr

end RealComon444
