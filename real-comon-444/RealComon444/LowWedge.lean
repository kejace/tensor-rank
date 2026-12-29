module

public import RealComon444.Defs
public import RealComon444.SquareCovers

/-!
# Alternating equations for partially symmetric decompositions

The last two tensor modes are represented by explicit skew matrices. This avoids an
exterior-algebra representation and keeps the matrix rank estimate directly applicable.
Only the zero-dimensional branch of the partialization lemma is proved here; the
replacement arguments for wedge dimensions one and two remain to be formalized.
-/

@[expose] public section

namespace RealComon444

open TensorRankCore

/-- A decomposition symmetric in the two matrix indices `i`, `j`. The unrestricted factor
is the slice-index factor `k`. Signed square coefficients belong in that factor. -/
def IsPartialSymDecomp {n : ℕ} (T : Tensor3 ℝ n n n) (r : ℕ) : Prop :=
  ∃ u l : Fin r → Fin n → ℝ,
    ∀ k i j, T k i j = ∑ a, u a k * l a i * l a j

/-- Explicit coordinates for the alternating product of two vectors. -/
def wedgeMat {n : ℕ} (b c : Fin n → ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  fun i j => b i * c j - c i * b j

/-- The space of observed alternating products of a pair of factor lists. -/
def wedgeSpan {n r : ℕ} (b c : Fin r → Fin n → ℝ) :
    Submodule ℝ (Matrix (Fin n) (Fin n) ℝ) :=
  Submodule.span ℝ (Set.range fun a => wedgeMat (b a) (c a))

theorem wedgeMat_skew {n : ℕ} (b c : Fin n → ℝ) (i j : Fin n) :
    wedgeMat b c i j = -wedgeMat b c j i := by
  unfold wedgeMat
  ring

theorem wedgeMat_self {n : ℕ} (b : Fin n → ℝ) : wedgeMat b b = 0 := by
  ext i j
  simp [wedgeMat]

theorem wedgeMat_zero_left {n : ℕ} (c : Fin n → ℝ) : wedgeMat 0 c = 0 := by
  ext i j
  simp [wedgeMat]

theorem wedgeMat_zero_right {n : ℕ} (b : Fin n → ℝ) : wedgeMat b 0 = 0 := by
  ext i j
  simp [wedgeMat]

theorem wedgeMat_smul_left {n : ℕ} (a : ℝ) (b c : Fin n → ℝ) :
    wedgeMat (a • b) c = a • wedgeMat b c := by
  ext i j
  change (a * b i) * c j - c i * (a * b j) = a * (b i * c j - c i * b j)
  ring

theorem wedgeMat_smul_right {n : ℕ} (a : ℝ) (b c : Fin n → ℝ) :
    wedgeMat b (a • c) = a • wedgeMat b c := by
  ext i j
  change b i * (a * c j) - (a * c i) * b j = a * (b i * c j - c i * b j)
  ring

/-- Vanishing of the alternating product, with the zero first vector handled separately. -/
theorem wedgeMat_eq_zero_iff {n : ℕ} (b c : Fin n → ℝ) :
    wedgeMat b c = 0 ↔ b = 0 ∨ ∃ a : ℝ, c = a • b := by
  classical
  constructor
  · intro h
    by_cases hb : b = 0
    · exact Or.inl hb
    · right
      have hi : ∃ i, b i ≠ 0 := by simpa only [funext_iff, Pi.zero_apply, not_forall] using hb
      obtain ⟨i, hi⟩ := hi
      refine ⟨c i / b i, ?_⟩
      ext j
      change c j = c i / b i * b j
      rw [div_mul_eq_mul_div]
      apply (eq_div_iff hi).mpr
      have hij := congrFun (congrFun h i) j
      change b i * c j - c i * b j = 0 at hij
      linarith only [hij]
  · rintro (rfl | ⟨a, rfl⟩)
    · exact wedgeMat_zero_left c
    · rw [wedgeMat_smul_right, wedgeMat_self, smul_zero]

/-- A zero-wedge rank-one matrix is a signed square. -/
theorem exists_square_of_wedgeMat_eq_zero {n : ℕ} {b c : Fin n → ℝ}
    (h : wedgeMat b c = 0) :
    ∃ (a : ℝ) (l : Fin n → ℝ), ∀ i j, b i * c j = a * l i * l j := by
  rcases (wedgeMat_eq_zero_iff b c).mp h with hb | ⟨a, ha⟩
  · exact ⟨0, 0, fun i j => by simp [hb]⟩
  · exact ⟨a, b, fun i j => by simp only [ha, Pi.smul_apply, smul_eq_mul]; ring⟩

/-- A partial symmetric decomposition is an ordinary CP decomposition of the same length. -/
theorem IsPartialSymDecomp.hasRankLe {n r : ℕ} {T : Tensor3 ℝ n n n}
    (h : IsPartialSymDecomp T r) : HasRankLe T r := by
  obtain ⟨u, l, hT⟩ := h
  exact ⟨l, l, u, fun k i j => (hT k i j).trans
    (Finset.sum_congr rfl fun a _ => by ring)⟩

theorem IsPartialSymDecomp.symmetry {n r : ℕ} {T : Tensor3 ℝ n n n}
    (h : IsPartialSymDecomp T r) : ∀ k i j, T k i j = T k j i := by
  obtain ⟨u, l, hT⟩ := h
  intro k i j
  rw [hT, hT]
  exact Finset.sum_congr rfl fun a _ => by ring

/-- Termwise partialization when every observed wedge vanishes. Minimality is unnecessary. -/
theorem partialization_of_wedges_zero {n r : ℕ} {T : Tensor3 ℝ n n n}
    (u v w : Fin r → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ a, u a i * v a j * w a k)
    (hw : ∀ a, wedgeMat (u a) (v a) = 0) : IsPartialSymDecomp T r := by
  classical
  choose c l hl using fun a => exists_square_of_wedgeMat_eq_zero (hw a)
  refine ⟨fun a k => c a * w a k, l, fun k i j => ?_⟩
  rw [hT]
  exact Finset.sum_congr rfl fun a _ => by rw [hl a i j]; ring

/-- Zero-dimensional observed wedge span is equivalent to termwise vanishing. -/
theorem wedgeSpan_finrank_eq_zero_iff {n r : ℕ} (u v : Fin r → Fin n → ℝ) :
    Module.finrank ℝ (wedgeSpan u v) = 0 ↔ ∀ a, wedgeMat (u a) (v a) = 0 := by
  rw [Submodule.finrank_eq_zero]
  constructor
  · intro h a
    have ha : wedgeMat (u a) (v a) ∈ wedgeSpan u v := Submodule.subset_span ⟨a, rfl⟩
    simpa only [h, Submodule.mem_bot] using ha
  · intro h
    apply le_antisymm _ bot_le
    exact Submodule.span_le.mpr (by rintro _ ⟨a, rfl⟩; exact h a)

/-- The dimension-zero branch of partialization. -/
theorem partialization_of_wedge_dim_eq_zero {n r : ℕ} {T : Tensor3 ℝ n n n}
    (u v w : Fin r → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ a, u a i * v a j * w a k)
    (hw : Module.finrank ℝ (wedgeSpan u v) = 0) : IsPartialSymDecomp T r :=
  partialization_of_wedges_zero u v w hT ((wedgeSpan_finrank_eq_zero_iff u v).mp hw)

/-- Uncurrying matrix entries is a linear equivalence. -/
def matrixEntriesEquiv (n : ℕ) :
    Matrix (Fin n) (Fin n) ℝ ≃ₗ[ℝ] (Fin n × Fin n → ℝ) where
  toFun M ij := M ij.1 ij.2
  invFun f i j := f (i, j)
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- Observed wedges as the rows of a rectangular matrix. -/
def wedgeRows {n r : ℕ} (u v : Fin r → Fin n → ℝ) :
    Matrix (Fin r) (Fin n × Fin n) ℝ :=
  fun a ij => wedgeMat (u a) (v a) ij.1 ij.2

theorem wedgeRows_rank {n r : ℕ} (u v : Fin r → Fin n → ℝ) :
    (wedgeRows u v).rank = Module.finrank ℝ (wedgeSpan u v) := by
  have hmap : (wedgeSpan u v).map (matrixEntriesEquiv n).toLinearMap =
      Submodule.span ℝ (Set.range (wedgeRows u v).row) := by
    rw [wedgeSpan, Submodule.map_span, ← Set.range_comp]
    rfl
  rw [← Matrix.finrank_span_range_row, ← hmap]
  exact (matrixEntriesEquiv n).finrank_map_eq (wedgeSpan u v)

/-- Alternating the two matrix indices gives a relation for every slice index. -/
theorem cp_wedge_equation {n r : ℕ} {T : Tensor3 ℝ n n n}
    (u v w : Fin r → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ a, u a i * v a j * w a k)
    (hSym : ∀ k i j, T k i j = T k j i) (k i j : Fin n) :
    ∑ a, w a k * wedgeMat (u a) (v a) i j = 0 := by
  calc
    (∑ a, w a k * wedgeMat (u a) (v a) i j) =
        (∑ a, u a i * v a j * w a k) - (∑ a, u a j * v a i * w a k) := by
      rw [← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun a _ => by unfold wedgeMat; ring
    _ = T k i j - T k j i := by rw [hT, hT]
    _ = 0 := sub_eq_zero.mpr (hSym k i j)

/-- Slice factors as columns of a matrix. -/
def factorMatrix {n r : ℕ} (w : Fin r → Fin n → ℝ) : Matrix (Fin n) (Fin r) ℝ :=
  fun k a => w a k

/-- The alternating equation is a rectangular matrix product equal to zero. -/
theorem factorMatrix_mul_wedgeRows {n r : ℕ} {T : Tensor3 ℝ n n n}
    (u v w : Fin r → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ a, u a i * v a j * w a k)
    (hSym : ∀ k i j, T k i j = T k j i) :
    factorMatrix w * wedgeRows u v = 0 := by
  ext k ij
  exact cp_wedge_equation u v w hT hSym k ij.1 ij.2

/-- Kernel dimension estimate before identifying the factor span with essential variables. -/
theorem factor_rank_add_wedge_dim_le {n r : ℕ} {T : Tensor3 ℝ n n n}
    (u v w : Fin r → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ a, u a i * v a j * w a k)
    (hSym : ∀ k i j, T k i j = T k j i) :
    (factorMatrix w).rank + Module.finrank ℝ (wedgeSpan u v) ≤ r := by
  simpa only [wedgeRows_rank, Fintype.card_fin] using
    Matrix.rank_add_rank_le_card_of_mul_eq_zero (factorMatrix_mul_wedgeRows u v w hT hSym)

/-- Symmetry expresses the flattening through the matrix of slice factors. -/
theorem flatMat_factorization {n r : ℕ} {T : Tensor3 ℝ n n n}
    (u v w : Fin r → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ a, u a i * v a j * w a k)
    (hSym : IsSymmetric T) :
    flatMat T = factorMatrix w * Matrix.of (fun a (ij : Fin n × Fin n) =>
      u a ij.2 * v a ij.1) := by
  ext i ⟨j, k⟩
  change T k i j = ∑ a, w a i * (u a k * v a j)
  rw [hSym.swap01 k i j, hT]
  exact Finset.sum_congr rfl fun a _ => by ring

theorem essentialDim_le_factor_rank {n r : ℕ} {T : Tensor3 ℝ n n n}
    (u v w : Fin r → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ a, u a i * v a j * w a k)
    (hSym : IsSymmetric T) : essentialDim T ≤ (factorMatrix w).rank := by
  unfold essentialDim
  rw [flatMat_factorization u v w hT hSym]
  exact Matrix.rank_mul_le_left _ _

/-- The wedge dimension estimate (7.1), in an addition-based formulation.
This direction does not require minimality of the displayed decomposition. -/
theorem essentialDim_add_wedge_dim_le {n r : ℕ} {T : Tensor3 ℝ n n n}
    (u v w : Fin r → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ a, u a i * v a j * w a k)
    (hSym : IsSymmetric T) :
    essentialDim T + Module.finrank ℝ (wedgeSpan u v) ≤ r :=
  (Nat.add_le_add_right (essentialDim_le_factor_rank u v w hT hSym) _).trans
    (factor_rank_add_wedge_dim_le u v w hT hSym.1)

/-- Subtraction form of the wedge dimension estimate. -/
theorem wedge_dim_le_rank_sub_essentialDim {n r : ℕ} {T : Tensor3 ℝ n n n}
    (u v w : Fin r → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ a, u a i * v a j * w a k)
    (hSym : IsSymmetric T) :
    Module.finrank ℝ (wedgeSpan u v) ≤ r - essentialDim T := by
  have h := essentialDim_add_wedge_dim_le u v w hT hSym
  omega

/-- A common square cover for the slices gives a partial symmetric decomposition. -/
theorem partialization_of_slice_square_span {n r : ℕ} {T : Tensor3 ℝ n n n}
    (v : Fin r → Fin n → ℝ)
    (hT : ∀ k, T k ∈ Submodule.span ℝ (Set.range fun a => squareMat (v a))) :
    IsPartialSymDecomp T r := by
  classical
  choose c hc using fun k => (mem_span_squares_iff v (T k)).mp (hT k)
  refine ⟨fun a k => c k a, v, fun k i j => ?_⟩
  have h := congrFun (congrFun (hc k) i) j
  simpa only [Matrix.sum_apply, Matrix.smul_apply, squareMat, smul_eq_mul, mul_assoc] using h

/-- A square cover of a slice subspace can be used simultaneously for all slices. -/
theorem partialization_of_square_cover {n r : ℕ} {T : Tensor3 ℝ n n n}
    {S : Submodule ℝ (Matrix (Fin n) (Fin n) ℝ)}
    (hS : HasSquareCover S r) (hT : ∀ k, T k ∈ S) : IsPartialSymDecomp T r := by
  obtain ⟨v, hv⟩ := hS
  exact partialization_of_slice_square_span v (fun k => hv (hT k))

/-- The six ternary squares give an unconditional six-term partial decomposition. -/
theorem ternary_partialization_six {T : Tensor3 ℝ 3 3 3}
    (hT : ∀ k i j, T k i j = T k j i) : IsPartialSymDecomp T 6 :=
  partialization_of_square_cover six_square_cover_dim3 (fun k => hT k)

/-- The corresponding binary construction uses three squares. -/
theorem binary_partialization_three {T : Tensor3 ℝ 2 2 2}
    (hT : ∀ k i j, T k i j = T k j i) : IsPartialSymDecomp T 3 :=
  partialization_of_square_cover three_square_cover_dim2 (fun k => hT k)

end RealComon444
