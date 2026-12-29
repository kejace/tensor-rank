module

public import RealComon444.Defs
public import RealComon444.CubeIdentities
public import Mathlib.Algebra.BigOperators.Field

/-!
# Ordinary-rank obstructions from contraction matrices

The factors in a CP decomposition are kept independent. Symmetry is used only
when transporting conciseness to the contracted mode.
-/

@[expose] public section

noncomputable section

namespace RealComon444

open TensorRankCore
open Module

/-- Contracting a CP decomposition gives a matrix factorization. -/
theorem contractionMat_decomp {n r : ℕ} {T : Tensor3 ℝ n n n}
    (u v w : Fin r → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ l, u l i * v l j * w l k)
    (p : Fin n → ℝ) :
    contractionMat T p =
      (Matrix.of (fun i l => u l i) : Matrix (Fin n) (Fin r) ℝ) *
        (Matrix.of (fun l j => (∑ k, w l k * p k) * v l j) : Matrix (Fin r) (Fin n) ℝ) := by
  ext i j
  simp only [contractionMat, Matrix.of_apply, Matrix.mul_apply, hT, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro l _
  simp only [Finset.sum_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  ring

/-- Only factors surviving the contraction can contribute matrix rank. -/
theorem rank_contractionMat_le_active {n r : ℕ} {T : Tensor3 ℝ n n n}
    (u v w : Fin r → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ l, u l i * v l j * w l k)
    (p : Fin n → ℝ) :
    (contractionMat T p).rank ≤
      (Finset.univ.filter fun l => (∑ k, w l k * p k) ≠ 0).card := by
  classical
  rw [contractionMat_decomp u v w hT p]
  apply (Matrix.rank_mul_le_right _ _).trans
  apply Matrix.rank_le_card_of_support_subset
  intro l hl
  simp only [Matrix.row] at hl
  simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_univ, true_and]
  intro hz
  apply hl
  funext j
  simp [hz]

/-- Conciseness in the first mode implies spanning in the slice mode for a symmetric tensor. -/
theorem span_slice_factors_eq_top {n r : ℕ} {T : Tensor3 ℝ n n n}
    (hSym : IsSymmetric T) (hConc : essentialDim T = n)
    (u v w : Fin r → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ l, u l i * v l j * w l k) :
    Submodule.span ℝ (Set.range w) = ⊤ := by
  let A : Matrix (Fin n) (Fin r) ℝ := fun i l => w l i
  let B : Matrix (Fin r) (Fin n × Fin n) ℝ := fun l jk => u l jk.2 * v l jk.1
  have hAB : flatMat T = A * B := by
    ext i jk
    simp only [flatMat, Matrix.of_apply, A, B]
    rw [hSym.swap01, hT]
    apply Finset.sum_congr rfl
    intro l _
    ring
  have hle : n ≤ A.rank := by
    calc n = (flatMat T).rank := hConc.symm
         _ = (A * B).rank := congrArg Matrix.rank hAB
         _ ≤ A.rank := Matrix.rank_mul_le_left A B
  have hr : A.rank = n := le_antisymm (Matrix.rank_le_height A) hle
  apply Submodule.eq_top_of_finrank_eq
  change Module.finrank ℝ (Submodule.span ℝ (Set.range A.col)) = _
  rw [Matrix.finrank_span_range_col, hr]
  simp

/-- Every functional on a finite coordinate space is given by its coordinate dot product. -/
theorem linearMap_eq_coordinate_sum {n : ℕ} (f : (Fin n → ℝ) →ₗ[ℝ] ℝ)
    (x : Fin n → ℝ) : f x = ∑ i, x i * f (Pi.single i 1) := by
  classical
  have hx : (∑ i, x i • Pi.single i (1 : ℝ)) = x := by
    ext j
    simp [Pi.single_apply]
  calc f x = f (∑ i, x i • Pi.single i 1) := congrArg f hx.symm
       _ = _ := by simp

/-- Hyperplane obstruction for concise symmetric real tensors. -/
theorem not_hasRankLe_of_det_zeros_in_hyperplane {n : ℕ} (hn : 2 ≤ n)
    {T : Tensor3 ℝ n n n} (hSym : IsSymmetric T) (hConc : essentialDim T = n)
    (h : Fin n → ℝ) (hh : ∃ i, h i ≠ 0)
    (hdet : ∀ p : Fin n → ℝ, (contractionMat T p).det = 0 → ∑ i, h i * p i = 0) :
    ¬ HasRankLe T (2*n-2) := by
  classical
  rintro ⟨u, v, w, hT⟩
  have hw := span_slice_factors_eq_top hSym hConc u v w hT
  obtain ⟨κ, a, ha, hspan, hli⟩ := exists_linearIndependent' ℝ w
  let : Fintype κ := Fintype.ofInjective a ha
  have hspan' : Submodule.span ℝ (Set.range (w ∘ a)) = ⊤ := hspan.trans hw
  let b : Basis κ ℝ (Fin n → ℝ) := Basis.mk hli (by rw [hspan'])
  have hb (q : κ) : b q = w (a q) := Basis.mk_apply _ _ _
  have hc : Fintype.card κ = n := by
    simpa using (Module.finrank_eq_card_basis b).symm
  have hh0 : h ≠ 0 := by
    rintro rfl
    simp at hh
  obtain ⟨q, hq⟩ : ∃ q, b.coord q h ≠ 0 := by
    by_contra! hz
    exact hh0 (b.forall_coord_eq_zero_iff.mp hz)
  let p : Fin n → ℝ := fun i => b.coord q (Pi.single i 1)
  have hp (x : Fin n → ℝ) : (∑ i, x i * p i) = b.coord q x :=
    (linearMap_eq_coordinate_sum (b.coord q) x).symm
  let s : Finset (Fin (2*n-2)) := (Finset.univ.image a).erase (a q)
  have hs : s.card = n-1 := by
    simp only [s, Finset.card_erase_of_mem (Finset.mem_image.mpr ⟨q, Finset.mem_univ _, rfl⟩),
      Finset.card_image_of_injective _ ha, Finset.card_univ, hc]
  have hz (l) (hl : l ∈ s) : (∑ i, w l i * p i) = 0 := by
    obtain ⟨hne, him⟩ := Finset.mem_erase.mp hl
    obtain ⟨q', _, rfl⟩ := Finset.mem_image.mp him
    rw [hp, ← hb]
    have hne' : q' ≠ q := fun he => hne (congrArg a he)
    simp [Basis.coord_apply, hne']
  have hactive : (Finset.univ.filter fun l => (∑ i, w l i * p i) ≠ 0) ⊆
      Finset.univ \ s := by
    intro l hl
    simp only [Finset.mem_sdiff, Finset.mem_univ, true_and]
    exact fun hls => (Finset.mem_filter.mp hl).2 (hz l hls)
  have hrank : (contractionMat T p).rank < n := by
    have hr := (rank_contractionMat_le_active u v w hT p).trans (Finset.card_le_card hactive)
    have hc' : (Finset.univ \ s).card = (2*n-2) - (n-1) := by
      rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
        Fintype.card_fin, hs]
    rw [hc'] at hr
    omega
  have hd : (contractionMat T p).det = 0 := by
    by_contra hd
    have hr := Matrix.rank_of_det_ne_zero hd
    simp only [Fintype.card_fin] at hr
    omega
  exact hq ((hp h).symm.trans (hdet p hd))

/-- An invertible contraction certifies conciseness. -/
theorem essentialDim_eq_of_det_ne_zero {n : ℕ} {T : Tensor3 ℝ n n n}
    (p : Fin n → ℝ) (hp : (contractionMat T p).det ≠ 0) : essentialDim T = n := by
  classical
  have hsub : Submodule.span ℝ (Set.range (contractionMat T p).col) ≤
      Submodule.span ℝ (Set.range (flatMat T).col) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨j, rfl⟩
    have he : (contractionMat T p).col j =
        ∑ k, p k • (flatMat T).col (j, k) := by
      ext i
      simp [contractionMat, flatMat, Matrix.col]
    rw [he]
    apply Submodule.sum_mem
    intro k _
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨(j,k), rfl⟩)
  change (flatMat T).rank = n
  apply le_antisymm (by simpa using Matrix.rank_le_card_height (flatMat T))
  have hr := Submodule.finrank_mono hsub
  simpa only [Matrix.finrank_span_range_col, Matrix.rank_of_det_ne_zero hp,
    Fintype.card_fin] using hr


theorem det_contractionMat_tensorTa (p : Fin 3 → ℝ) :
    (contractionMat tensorTa p).det = -p 0 * ((p 1)^2 + (p 2)^2) / 27 := by
  rw [Matrix.det_fin_three]
  norm_num [contractionMat, Fin.sum_univ_succ, tensorTa, sqMul_apply,
    symCube, rankOne, symProd3, coord, Pi.single_apply, Matrix.submatrix,
    Fin.succAbove, smul_eq_mul]
  ring

theorem det_contractionMat_tensorTb (p : Fin 3 → ℝ) :
    (contractionMat tensorTb p).det = -p 0 * (3*(p 0)^2 + (p 1)^2 + (p 2)^2) / 27 := by
  rw [Matrix.det_fin_three]
  norm_num [contractionMat, Fin.sum_univ_succ, tensorTb, tensorTa, sqMul_apply,
    symCube, rankOne, symProd3, coord, Pi.single_apply, Matrix.submatrix,
    Fin.succAbove, smul_eq_mul]
  ring

theorem det_contractionMat_tensorTc (p : Fin 3 → ℝ) :
    (contractionMat tensorTc p).det = -(p 1)^3 / 27 := by
  rw [Matrix.det_fin_three]
  norm_num [contractionMat, Fin.sum_univ_succ, tensorTc, sqMul_apply,
    symCube, rankOne, symProd3, coord, Pi.single_apply, Matrix.submatrix,
    Fin.succAbove, smul_eq_mul]
  ring

theorem det_contractionMat_tensorR1 (p : Fin 4 → ℝ) :
    (contractionMat tensorR1 p).det = -(p 0)^4 / 81 := by
  rw [Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_succ, Matrix.det_fin_three]
  norm_num [contractionMat, Fin.sum_univ_succ, tensorR1, sqMul_apply,
    symCube, rankOne, symProd3, coord, Pi.single_apply, Matrix.submatrix,
    Fin.succAbove, smul_eq_mul]
  ring

theorem det_contractionMat_tensorR2 (p : Fin 4 → ℝ) :
    (contractionMat tensorR2 p).det = (p 0)^4 / 81 := by
  rw [Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_succ, Matrix.det_fin_three]
  norm_num [contractionMat, Fin.sum_univ_succ, tensorR2, sqMul_apply,
    symCube, rankOne, symProd3, coord, Pi.single_apply, Matrix.submatrix,
    Fin.succAbove, smul_eq_mul]
  ring

theorem det_contractionMat_tensorR3 (p : Fin 4 → ℝ) :
    (contractionMat tensorR3 p).det = -(p 0)^2 * ((p 1)^2 + (p 2)^2 + (p 3)^2) / 81 := by
  rw [Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_succ, Matrix.det_fin_three]
  norm_num [contractionMat, Fin.sum_univ_succ, tensorR3, sqMul_apply,
    symCube, rankOne, symProd3, coord, Pi.single_apply, Matrix.submatrix,
    Fin.succAbove, smul_eq_mul]
  ring

theorem det_contractionMat_tensorR4 (p : Fin 4 → ℝ) :
    (contractionMat tensorR4 p).det = -(p 0)^2 * (3*(p 0)^2 + (p 1)^2 + (p 2)^2 + (p 3)^2) / 81 := by
  rw [Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_succ, Matrix.det_fin_three]
  norm_num [contractionMat, Fin.sum_univ_succ, tensorR4, tensorR3, sqMul_apply,
    symCube, rankOne, symProd3, coord, Pi.single_apply, Matrix.submatrix,
    Fin.succAbove, smul_eq_mul]
  ring

theorem det_contractionMat_tensorK (p : Fin 4 → ℝ) :
    (contractionMat tensorK p).det = (p 0)^4 / 324 := by
  rw [Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_succ, Matrix.det_fin_three]
  norm_num [contractionMat, Fin.sum_univ_succ, tensorK, sqMul_apply,
    symCube, rankOne, symProd3, coord, Pi.single_apply, Matrix.submatrix,
    Fin.succAbove, smul_eq_mul]
  ring

theorem det_contractionMat_tensorN (p : Fin 4 → ℝ) :
    (contractionMat tensorN p).det = ((p 0)^2 + (p 1)^2)^2 / 81 := by
  rw [Matrix.det_succ_row_zero]
  simp only [Fin.sum_univ_succ, Matrix.det_fin_three]
  norm_num [contractionMat, Fin.sum_univ_succ, tensorN, sqMul_apply,
    symCube, rankOne, symProd3, coord, Pi.single_apply, Matrix.submatrix,
    Fin.succAbove, smul_eq_mul]
  ring

theorem essentialDim_tensorTb : essentialDim tensorTb = 3 := by
  apply essentialDim_eq_of_det_ne_zero (coord 0)
  rw [det_contractionMat_tensorTb]
  norm_num [coord, Pi.single_apply]

theorem not_hasRankLe_tensorTb_4 : ¬ HasRankLe tensorTb 4 := by
  apply not_hasRankLe_of_det_zeros_in_hyperplane (by omega) isSymmetric_tensorTb
    essentialDim_tensorTb (coord 0) ⟨0, by simp [coord]⟩
  intro p hd
  rw [det_contractionMat_tensorTb] at hd
  have hz : p 0 = 0 := by
    have hp : p 0 * (3*(p 0)^2 + (p 1)^2 + (p 2)^2) = 0 := by linarith
    rcases mul_eq_zero.mp hp with hx | hs
    · exact hx
    · nlinarith [sq_nonneg (p 1), sq_nonneg (p 2)]
  simpa [coord, Pi.single_apply] using hz

theorem essentialDim_tensorTc : essentialDim tensorTc = 3 := by
  apply essentialDim_eq_of_det_ne_zero (coord 1)
  rw [det_contractionMat_tensorTc]
  norm_num [coord, Pi.single_apply]

theorem not_hasRankLe_tensorTc_4 : ¬ HasRankLe tensorTc 4 := by
  apply not_hasRankLe_of_det_zeros_in_hyperplane (by omega) isSymmetric_tensorTc
    essentialDim_tensorTc (coord 1) ⟨1, by simp [coord]⟩
  intro p hd
  rw [det_contractionMat_tensorTc] at hd
  have hz : p 1 = 0 := by
    have hp : (p 1)^3 = 0 := by linarith
    exact (pow_eq_zero_iff (by decide)).mp hp
  simpa [coord, Pi.single_apply] using hz

theorem essentialDim_tensorR1 : essentialDim tensorR1 = 4 := by
  apply essentialDim_eq_of_det_ne_zero (coord 0)
  rw [det_contractionMat_tensorR1]
  norm_num [coord, Pi.single_apply]

theorem not_hasRankLe_tensorR1_6 : ¬ HasRankLe tensorR1 6 := by
  apply not_hasRankLe_of_det_zeros_in_hyperplane (by omega) isSymmetric_tensorR1
    essentialDim_tensorR1 (coord 0) ⟨0, by simp [coord]⟩
  intro p hd
  rw [det_contractionMat_tensorR1] at hd
  have hz : p 0 = 0 := by
    have hp : (p 0)^4 = 0 := by linarith
    exact (pow_eq_zero_iff (by decide)).mp hp
  simpa [coord, Pi.single_apply] using hz

theorem essentialDim_tensorR2 : essentialDim tensorR2 = 4 := by
  apply essentialDim_eq_of_det_ne_zero (coord 0)
  rw [det_contractionMat_tensorR2]
  norm_num [coord, Pi.single_apply]

theorem not_hasRankLe_tensorR2_6 : ¬ HasRankLe tensorR2 6 := by
  apply not_hasRankLe_of_det_zeros_in_hyperplane (by omega) isSymmetric_tensorR2
    essentialDim_tensorR2 (coord 0) ⟨0, by simp [coord]⟩
  intro p hd
  rw [det_contractionMat_tensorR2] at hd
  have hz : p 0 = 0 := by
    have hp : (p 0)^4 = 0 := by linarith
    exact (pow_eq_zero_iff (by decide)).mp hp
  simpa [coord, Pi.single_apply] using hz

theorem essentialDim_tensorR4 : essentialDim tensorR4 = 4 := by
  apply essentialDim_eq_of_det_ne_zero (coord 0)
  rw [det_contractionMat_tensorR4]
  norm_num [coord, Pi.single_apply]

theorem not_hasRankLe_tensorR4_6 : ¬ HasRankLe tensorR4 6 := by
  apply not_hasRankLe_of_det_zeros_in_hyperplane (by omega) isSymmetric_tensorR4
    essentialDim_tensorR4 (coord 0) ⟨0, by simp [coord]⟩
  intro p hd
  rw [det_contractionMat_tensorR4] at hd
  have hz : p 0 = 0 := by
    have hp : (p 0)^2 * (3*(p 0)^2 + (p 1)^2 + (p 2)^2 + (p 3)^2) = 0 := by
      linarith
    rcases mul_eq_zero.mp hp with hx | hs
    · exact (pow_eq_zero_iff (by decide)).mp hx
    · nlinarith [sq_nonneg (p 1), sq_nonneg (p 2), sq_nonneg (p 3)]
  simpa [coord, Pi.single_apply] using hz

theorem essentialDim_tensorK : essentialDim tensorK = 4 := by
  apply essentialDim_eq_of_det_ne_zero (coord 0)
  rw [det_contractionMat_tensorK]
  norm_num [coord, Pi.single_apply]

theorem not_hasRankLe_tensorK_6 : ¬ HasRankLe tensorK 6 := by
  apply not_hasRankLe_of_det_zeros_in_hyperplane (by omega) isSymmetric_tensorK
    essentialDim_tensorK (coord 0) ⟨0, by simp [coord]⟩
  intro p hd
  rw [det_contractionMat_tensorK] at hd
  have hz : p 0 = 0 := by
    have hp : (p 0)^4 = 0 := by linarith
    exact (pow_eq_zero_iff (by decide)).mp hp
  simpa [coord, Pi.single_apply] using hz

theorem essentialDim_tensorN : essentialDim tensorN = 4 := by
  apply essentialDim_eq_of_det_ne_zero (coord 0)
  rw [det_contractionMat_tensorN]
  norm_num [coord, Pi.single_apply]

theorem not_hasRankLe_tensorN_6 : ¬ HasRankLe tensorN 6 := by
  apply not_hasRankLe_of_det_zeros_in_hyperplane (by omega) isSymmetric_tensorN
    essentialDim_tensorN (coord 0) ⟨0, by simp [coord]⟩
  intro p hd
  rw [det_contractionMat_tensorN] at hd
  have hz : p 0 = 0 := by
    have hp : ((p 0)^2 + (p 1)^2)^2 = 0 := by linarith
    have hs := (pow_eq_zero_iff (by decide)).mp hp
    nlinarith [sq_nonneg (p 1)]
  simpa [coord, Pi.single_apply] using hz

/-- Every dual direction of a basis selected from a short decomposition is singular. -/
theorem det_zero_of_factor_basis {n : ℕ} (hn : 2 ≤ n)
    {T : Tensor3 ℝ n n n} (u v w : Fin (2*n-2) → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ l, u l i * v l j * w l k)
    {κ : Type} [Fintype κ] (b : Basis κ ℝ (Fin n → ℝ))
    (a : κ → Fin (2*n-2)) (ha : Function.Injective a) (hb : ∀ q, b q = w (a q))
    (q : κ) :
    (contractionMat T (fun i => b.coord q (Pi.single i 1))).det = 0 := by
  classical
  let p : Fin n → ℝ := fun i => b.coord q (Pi.single i 1)
  have hp (x : Fin n → ℝ) : (∑ i, x i * p i) = b.coord q x :=
    (linearMap_eq_coordinate_sum (b.coord q) x).symm
  have hc : Fintype.card κ = n := by
    simpa using (Module.finrank_eq_card_basis b).symm
  let s := (Finset.univ.image a).erase (a q)
  have hs : s.card = n-1 := by
    simp only [s, Finset.card_erase_of_mem (Finset.mem_image.mpr ⟨q, Finset.mem_univ _, rfl⟩),
      Finset.card_image_of_injective _ ha, Finset.card_univ, hc]
  have hz (l) (hl : l ∈ s) : (∑ i, w l i * p i) = 0 := by
    obtain ⟨hne, him⟩ := Finset.mem_erase.mp hl
    obtain ⟨q', _, rfl⟩ := Finset.mem_image.mp him
    rw [hp, ← hb]
    have hne' : q' ≠ q := fun he => hne (congrArg a he)
    simp [Basis.coord_apply, hne']
  have hactive : (Finset.univ.filter fun l => (∑ i, w l i * p i) ≠ 0) ⊆
      Finset.univ \ s := by
    intro l hl
    simp only [Finset.mem_sdiff, Finset.mem_univ, true_and]
    exact fun hls => (Finset.mem_filter.mp hl).2 (hz l hls)
  have hrank : (contractionMat T p).rank < n := by
    have hr := (rank_contractionMat_le_active u v w hT p).trans (Finset.card_le_card hactive)
    have hc' : (Finset.univ \ s).card = (2*n-2) - (n-1) := by
      rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
        Fintype.card_fin, hs]
    rw [hc'] at hr
    omega
  change (contractionMat T p).det = 0
  by_contra hd
  have hr := Matrix.rank_of_det_ne_zero hd
  simp only [Fintype.card_fin] at hr
  omega

/-- A basis whose dual vectors lie in a hyperplane or its transverse axis splits accordingly. -/
theorem basis_axis_dichotomy {n : ℕ} [NeZero n] {κ : Type} [Fintype κ]
    (b : Basis κ ℝ (Fin n → ℝ))
    (hd : ∀ q, b.coord q (coord 0) ≠ 0 →
      ∀ i : Fin n, i ≠ 0 → b.coord q (coord i) = 0) :
    ∀ q, b q 0 = 0 ∨ ∀ i : Fin n, i ≠ 0 → b q i = 0 := by
  classical
  have he0 : (coord (0 : Fin n)) ≠ 0 := by
    intro hz
    have := congrFun hz 0
    simp [coord] at this
  obtain ⟨j, hj⟩ : ∃ j, b.coord j (coord 0) ≠ 0 := by
    by_contra! hz
    exact he0 (b.forall_coord_eq_zero_iff.mp hz)
  have hf (q) (hq : b.coord q (coord 0) ≠ 0) (x : Fin n → ℝ) :
      b.coord q x = x 0 * b.coord q (coord 0) := by
    rw [linearMap_eq_coordinate_sum]
    apply Finset.sum_eq_single 0
    · intro i _ hi
      change x i * b.coord q (coord i) = 0
      rw [hd q hq i hi, mul_zero]
    · simp
  have hj0 : b j 0 ≠ 0 := by
    have hjj := hf j hj (b j)
    simp only [Basis.coord_apply, Basis.repr_self_apply] at hjj
    intro hz
    simp [hz] at hjj
  have hother (q) (hq : q ≠ j) : b.coord q (coord 0) = 0 := by
    by_contra hne
    have hqj := hf q hne (b j)
    simp only [Basis.coord_apply, Basis.repr_self_apply, ite_eq_right (Ne.symm hq)] at hqj
    exact (mul_ne_zero hj0 hne) hqj.symm
  have he : b.coord j (coord 0) • b j = coord 0 := by
    have he := b.sum_repr (coord 0)
    rw [Finset.sum_eq_single j] at he
    · exact he
    · intro q _ hq
      change b.coord q (coord 0) • b q = 0
      rw [hother q hq, zero_smul]
    · simp
  intro q
  by_cases hq : q = j
  · right
    subst q
    intro i hi
    have hei := congrFun he i
    have hei0 : coord (0 : Fin n) i = 0 := by simp [coord, hi]
    rw [hei0] at hei
    exact (mul_eq_zero.mp hei).resolve_left hj
  · left
    have hfj := hf j hj (b q)
    simp only [Basis.coord_apply, Basis.repr_self_apply, ite_eq_right hq] at hfj
    exact (mul_eq_zero.mp hfj.symm).resolve_right hj

/-- The geometry of singular dual directions forces every CP slice factor onto one axis
or into its complementary coordinate hyperplane. -/
theorem factor_axis_dichotomy {n : ℕ} [NeZero n] (hn : 2 ≤ n)
    {T : Tensor3 ℝ n n n} (u v w : Fin (2*n-2) → Fin n → ℝ)
    (hT : ∀ k i j, T k i j = ∑ l, u l i * v l j * w l k)
    (hw : Submodule.span ℝ (Set.range w) = ⊤)
    (hgeom : ∀ p : Fin n → ℝ, (contractionMat T p).det = 0 → p 0 ≠ 0 →
      ∀ i : Fin n, i ≠ 0 → p i = 0) :
    ∀ l, w l 0 = 0 ∨ ∀ i : Fin n, i ≠ 0 → w l i = 0 := by
  classical
  intro l
  by_cases hnz : w l = 0
  · left
    simp [hnz]
  have hs : LinearIndepOn ℝ id ({w l} : Set (Fin n → ℝ)) :=
    (linearIndepOn_singleton_iff ℝ).mpr hnz
  have hsub : ({w l} : Set (Fin n → ℝ)) ⊆ Set.range w := by
    intro x hx
    obtain rfl := Set.mem_singleton_iff.mp hx
    exact ⟨l, rfl⟩
  let b := Basis.extendLe hs hsub (by rw [hw])
  have hbw : Set.range b ⊆ Set.range w := Basis.extendLe_subset hs hsub _
  have hwl : w l ∈ Set.range b := Basis.subset_extendLe hs hsub _ (Set.mem_singleton _)
  choose a ha using fun q => hbw (Set.mem_range_self q)
  have hai : Function.Injective a := by
    intro q q' hq
    apply b.injective
    rw [← ha q, ← ha q', hq]
  let : Fintype _ := Fintype.ofInjective a hai
  have hsplit := basis_axis_dichotomy b (fun q hq i hi => by
    have hd := det_zero_of_factor_basis hn u v w hT b a hai (fun q => (ha q).symm) q
    exact hgeom _ hd hq i hi)
  obtain ⟨q, hq⟩ := hwl
  simpa only [hq] using hsplit q

/-- Rank obstruction for a singular locus consisting of a hyperplane and a transverse axis. -/
theorem not_hasRankLe_of_axis_geometry {n : ℕ} [NeZero n] (hn : 2 ≤ n)
    {T : Tensor3 ℝ n n n} (hSym : IsSymmetric T) (hConc : essentialDim T = n)
    (hgeom : ∀ p : Fin n → ℝ, (contractionMat T p).det = 0 → p 0 ≠ 0 →
      ∀ i : Fin n, i ≠ 0 → p i = 0)
    (haxis : n-1 ≤ (contractionMat T (coord 0)).rank)
    (hplane : ∀ p : Fin n → ℝ, p 0 = 0 → p ≠ 0 → 2 ≤ (contractionMat T p).rank) :
    ¬ HasRankLe T (2*n-2) := by
  classical
  rintro ⟨u, v, w, hT⟩
  have hw := span_slice_factors_eq_top hSym hConc u v w hT
  have hsplit := factor_axis_dichotomy hn u v w hT hw hgeom
  obtain ⟨κ, a, ha, hspan, hli⟩ := exists_linearIndependent' ℝ w
  let : Fintype κ := Fintype.ofInjective a ha
  have hspan' : Submodule.span ℝ (Set.range (w ∘ a)) = ⊤ := hspan.trans hw
  let b : Basis κ ℝ (Fin n → ℝ) := Basis.mk hli (by rw [hspan'])
  have hb (q : κ) : b q = w (a q) := Basis.mk_apply _ _ _
  have hc : Fintype.card κ = n := by
    simpa using (Module.finrank_eq_card_basis b).symm
  obtain ⟨q, hq⟩ : ∃ q, b q 0 ≠ 0 := by
    by_contra! hz
    have he := congrFun (b.sum_repr (coord 0)) 0
    simp [hz, coord] at he
  have hpure : ∀ i : Fin n, i ≠ 0 → b q i = 0 := by
    simpa only [hb] using (hsplit (a q)).resolve_left (by simpa only [hb] using hq)
  have hbe : b q = b q 0 • coord 0 := by
    ext i
    by_cases hi : i = 0
    · subst i; simp [coord]
    · simp [hpure i hi, coord, hi]
  have hfq : b.coord q (coord 0) ≠ 0 := by
    have he := congrArg (b.coord q) hbe
    simp only [map_smul, smul_eq_mul, Basis.coord_apply, Basis.repr_self_apply] at he
    intro hz
    change b.repr (coord 0) q = 0 at hz
    simp [hz] at he
  have hother (q') (hne : q' ≠ q) : b q' 0 = 0 := by
    rcases hsplit (a q') with hz | hp
    · simpa only [← hb] using hz
    · have he : b q' = b q' 0 • coord 0 := by
        ext i
        by_cases hi : i = 0
        · subst i; simp [coord]
        · simp [hb, hp i hi, coord, hi]
      have heq := congrArg (b.coord q) he
      simp only [map_smul, smul_eq_mul, Basis.coord_apply, Basis.repr_self_apply,
        ite_eq_right hne] at heq
      exact (mul_eq_zero.mp heq.symm).resolve_right hfq
  let s : Finset (Fin (2*n-2)) := (Finset.univ.image a).erase (a q)
  let z : Finset (Fin (2*n-2)) := Finset.univ.filter fun l => w l 0 = 0
  have hs : s.card = n-1 := by
    simp only [s, Finset.card_erase_of_mem (Finset.mem_image.mpr ⟨q, Finset.mem_univ _, rfl⟩),
      Finset.card_image_of_injective _ ha, Finset.card_univ, hc]
  have hsz : s ⊆ z := by
    intro l hl
    obtain ⟨hne, him⟩ := Finset.mem_erase.mp hl
    obtain ⟨q', _, rfl⟩ := Finset.mem_image.mp him
    simp only [z, Finset.mem_filter, Finset.mem_univ, true_and]
    rw [← hb]
    exact hother q' (fun he => hne (congrArg a he))
  have hzcard : z.card ≤ n-1 := by
    have hr := haxis.trans (rank_contractionMat_le_active u v w hT (coord 0))
    have he : (Finset.univ.filter fun l => (∑ i, w l i * coord 0 i) ≠ 0) =
        Finset.univ \ z := by
      ext l
      simp [z, coord, Pi.single_apply]
    rw [he, Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
      Fintype.card_fin] at hr
    omega
  have hzs : z = s := (Finset.eq_of_subset_of_card_le hsz (by omega)).symm
  have hcard : 1 < Fintype.card κ := by omega
  let : Nontrivial κ := Fintype.one_lt_card_iff_nontrivial.mp hcard
  obtain ⟨q', hne⟩ := exists_ne q
  let p : Fin n → ℝ := fun i => b.coord q' (coord i)
  have hp (x : Fin n → ℝ) : (∑ i, x i * p i) = b.coord q' x :=
    (linearMap_eq_coordinate_sum (b.coord q') x).symm
  have hp0 : p 0 = 0 := by
    have he := congrArg (b.coord q') hbe
    simp only [map_smul, smul_eq_mul, Basis.coord_apply, Basis.repr_self_apply,
      ite_eq_right (Ne.symm hne)] at he
    exact (mul_eq_zero.mp he.symm).resolve_left hq
  have hpn : p ≠ 0 := by
    intro hz
    have he := hp (b q')
    simp [hz, Basis.coord_apply] at he
  have hactive : (Finset.univ.filter fun l => (∑ i, w l i * p i) ≠ 0) ⊆ {a q'} := by
    intro l hl
    have hln := (Finset.mem_filter.mp hl).2
    have hlz : l ∈ z := by
      simp only [z, Finset.mem_filter, Finset.mem_univ, true_and]
      rcases hsplit l with hz | hpure
      · exact hz
      · exfalso
        apply hln
        rw [Finset.sum_eq_single 0]
        · rw [hp0, mul_zero]
        · intro i _ hi; rw [hpure i hi, zero_mul]
        · simp
    rw [hzs] at hlz
    obtain ⟨_, him⟩ := Finset.mem_erase.mp hlz
    obtain ⟨q'', _, rfl⟩ := Finset.mem_image.mp him
    have heq : q'' = q' := by
      by_contra hneq
      apply hln
      rw [← hb, hp]
      simp [Basis.coord_apply, hneq]
    simp [heq]
  have hr := (rank_contractionMat_le_active u v w hT p).trans (Finset.card_le_card hactive)
  have hl := hplane p hp0 hpn
  simp only [Finset.card_singleton] at hr
  omega

/-- The positive-cone cubic, including the empty coordinate space. -/
def posConeTensor (n : ℕ) : Tensor3 ℝ n n n :=
  ∑ m ∈ Finset.univ.filter (fun m : Fin n => m.val ≠ 0),
    sqMul (Pi.single m 1) (fun i => if i.val = 0 then 1 else 0)

theorem posConeTensor_eq_sum {n : ℕ} [NeZero n] :
    posConeTensor n = ∑ m ∈ Finset.univ.erase 0, sqMul (coord m) (coord 0) := by
  classical
  have he : (fun i : Fin n => if i.val = 0 then (1 : ℝ) else 0) = coord 0 := by
    ext i
    simp [coord, Pi.single_apply]
  unfold posConeTensor
  rw [he]
  congr 1
  ext m
  simp

theorem isSymmetric_posConeTensor (n : ℕ) : IsSymmetric (posConeTensor n) := by
  classical
  unfold posConeTensor
  apply Finset.sum_induction
  · intro a b ha hb
    exact isSymmetric_add ha hb
  · exact isSymmetric_zero
  · intro m _
    exact isSymmetric_sqMul _ _

/-- Explicit entries of the positive-cone tensor. -/
theorem posConeTensor_apply {n : ℕ} [NeZero n] (k i j : Fin n) :
    posConeTensor n k i j =
      ((if i = j ∧ i ≠ 0 ∧ k = 0 then 1 else 0) +
       (if i = k ∧ i ≠ 0 ∧ j = 0 then 1 else 0) +
       (if j = k ∧ j ≠ 0 ∧ i = 0 then 1 else 0) : ℝ) / 3 := by
  classical
  rw [posConeTensor_eq_sum]
  simp only [Finset.sum_apply, Matrix.sum_apply, sqMul_apply, ← Finset.sum_div,
    Finset.sum_add_distrib]
  by_cases hi : i = 0 <;> by_cases hj : j = 0 <;> by_cases hk : k = 0 <;>
    by_cases hij : i = j <;> by_cases hik : i = k <;> by_cases hjk : j = k <;>
    simp_all [coord, Pi.single_apply, mul_ite]

/-- Arrow-matrix form of a positive-cone contraction. -/
theorem contractionMat_posConeTensor {n : ℕ} [NeZero n] (p : Fin n → ℝ) (i j : Fin n) :
    contractionMat (posConeTensor n) p i j =
      if i = 0 then (if j = 0 then 0 else p j / 3)
      else if j = 0 then p i / 3 else if i = j then p 0 / 3 else 0 := by
  classical
  simp only [contractionMat, Matrix.of_apply, posConeTensor_apply]
  by_cases hi : i = 0 <;> by_cases hj : j = 0 <;> by_cases hij : i = j <;>
    simp_all [← mul_div_assoc, ← Finset.sum_div, mul_ite]

/-- The equations for the action of the arrow matrix on a vector. -/
theorem posConeTensor_mulVec {n : ℕ} [NeZero n] (p x : Fin n → ℝ) (i : Fin n) :
    3 * (contractionMat (posConeTensor n) p).mulVec x i =
      if i = 0 then ∑ j ∈ Finset.univ.erase 0, p j * x j
      else p i * x 0 + p 0 * x i := by
  classical
  by_cases hi : i = 0
  · subst i
    change 3 * (∑ j, contractionMat (posConeTensor n) p 0 j * x j) =
      ∑ j ∈ Finset.univ.erase 0, p j * x j
    have he (j : Fin n) : contractionMat (posConeTensor n) p 0 j * x j =
        (if j = 0 then 0 else p j * x j) / 3 := by
      by_cases hj : j = 0 <;> simp [contractionMat_posConeTensor, hj]
      ring
    simp_rw [he]
    rw [← Finset.sum_div]
    have hs : (∑ j : Fin n, if j = 0 then (0 : ℝ) else p j * x j) =
        ∑ j ∈ Finset.univ.erase 0, p j * x j := by
      simp only [Finset.sum_ite, Finset.sum_const_zero, zero_add]
      congr 1
      ext j
      simp
    rw [hs]
    ring
  · rw [ite_eq_right hi]
    have he (j : Fin n) : contractionMat (posConeTensor n) p i j * x j =
        (if j = 0 then p i * x 0 / 3 else 0) +
        (if j = i then p 0 * x i / 3 else 0) := by
      by_cases hj : j = 0 <;> by_cases hji : j = i <;>
        simp_all [contractionMat_posConeTensor, eq_comm]
      <;> ring
    simp only [Matrix.mulVec, dotProduct, he, Finset.sum_add_distrib]
    simp
    ring

/-- Away from the hyperplane and its transverse axis, the contraction is invertible. -/
theorem det_posConeTensor_ne_zero {n : ℕ} [NeZero n] (p : Fin n → ℝ)
    (hp : p 0 ≠ 0) (hrest : ∃ i : Fin n, i ≠ 0 ∧ p i ≠ 0) :
    (contractionMat (posConeTensor n) p).det ≠ 0 := by
  classical
  let M := contractionMat (posConeTensor n) p
  have hker (x : Fin n → ℝ) (hx : M.mulVec x = 0) : x = 0 := by
    have hrow (i : Fin n) (hi : i ≠ 0) : p i * x 0 + p 0 * x i = 0 := by
      have he := posConeTensor_mulVec p x i
      rw [ite_eq_right hi] at he
      change 3 * M.mulVec x i = _ at he
      rw [hx] at he
      simpa using he.symm
    have hzero : (∑ i ∈ Finset.univ.erase 0, p i * x i) = 0 := by
      have he := posConeTensor_mulVec p x 0
      change 3 * M.mulVec x 0 = _ at he
      rw [hx] at he
      simpa using he.symm
    have hpos : 0 < ∑ i ∈ Finset.univ.erase 0, (p i)^2 := by
      apply Finset.sum_pos'
      · intro i _; exact sq_nonneg _
      · obtain ⟨i, hi, hpi⟩ := hrest
        exact ⟨i, Finset.mem_erase.mpr ⟨hi, Finset.mem_univ _⟩, sq_pos_of_ne_zero hpi⟩
    have hsum : p 0 * (∑ i ∈ Finset.univ.erase 0, p i * x i) =
        -(∑ i ∈ Finset.univ.erase 0, (p i)^2) * x 0 := by
      rw [Finset.mul_sum, ← Finset.sum_neg_distrib, Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro i hi
      have he := hrow i (Finset.mem_erase.mp hi).1
      calc p 0 * (p i * x i) = p i * (p 0 * x i) := by ring
           _ = p i * (-p i * x 0) := by rw [show p 0 * x i = -p i * x 0 by linarith]
           _ = _ := by ring
    have hx0 : x 0 = 0 := by
      rw [hzero, mul_zero] at hsum
      exact (mul_eq_zero.mp hsum.symm).resolve_left (neg_ne_zero.mpr (ne_of_gt hpos))
    ext i
    by_cases hi : i = 0
    · simpa [hi] using hx0
    · have he := hrow i hi
      rw [hx0, mul_zero, zero_add] at he
      exact (mul_eq_zero.mp he).resolve_left hp
  have hinj : Function.Injective M.mulVec := by
    intro x y hxy
    apply sub_eq_zero.mp
    apply hker
    rw [Matrix.mulVec_sub, hxy, sub_self]
  exact ((Matrix.isUnit_iff_isUnit_det M).mp
    (Matrix.mulVec_injective_iff_isUnit.mp hinj)).ne_zero

/-- The axial contraction has exactly `n-1` nonzero diagonal entries. -/
theorem rank_posConeTensor_axis {n : ℕ} [NeZero n] :
    (contractionMat (posConeTensor n) (coord 0)).rank = n-1 := by
  classical
  have he : contractionMat (posConeTensor n) (coord 0) =
      Matrix.diagonal (fun i : Fin n => if i = 0 then (0 : ℝ) else 1/3) := by
    ext i j
    by_cases hi : i = 0 <;> by_cases hj : j = 0 <;> by_cases hij : i = j <;>
      simp_all [contractionMat_posConeTensor, coord, eq_comm]
  rw [he, Matrix.rank_diagonal]
  simp [Fintype.card_subtype_compl]

/-- Every nonzero hyperplane direction gives a contraction of rank at least two. -/
theorem rank_posConeTensor_plane {n : ℕ} [NeZero n] (p : Fin n → ℝ)
    (hp : p 0 = 0) (hpn : p ≠ 0) : 2 ≤ (contractionMat (posConeTensor n) p).rank := by
  classical
  obtain ⟨i, hi⟩ : ∃ i, p i ≠ 0 := by
    by_contra! hz
    exact hpn (funext hz)
  have hi0 : i ≠ 0 := by rintro rfl; exact hi hp
  let a : Fin 2 → Fin n := ![0, i]
  have hd : ((contractionMat (posConeTensor n) p).submatrix a a).det ≠ 0 := by
    rw [Matrix.det_fin_two]
    simp [Matrix.submatrix_apply, a, contractionMat_posConeTensor, hi0, hp, hi]
  have hr := Matrix.rank_submatrix_le (contractionMat (posConeTensor n) p) a a
  rw [Matrix.rank_of_det_ne_zero hd] at hr
  simpa using hr

/-- The positive-cone obstruction is an ordinary CP-rank lower bound. -/
theorem not_hasRankLe_positive_cone (n : ℕ) (hn : 3 ≤ n) :
    ¬ HasRankLe (posConeTensor n) (2*n-2) := by
  let : NeZero n := ⟨by omega⟩
  have hgeom : ∀ p : Fin n → ℝ, (contractionMat (posConeTensor n) p).det = 0 →
      p 0 ≠ 0 → ∀ i : Fin n, i ≠ 0 → p i = 0 := by
    intro p hd hp i hi
    by_contra hpi
    exact det_posConeTensor_ne_zero p hp ⟨i, hi, hpi⟩ hd
  have hc : essentialDim (posConeTensor n) = n := by
    apply essentialDim_eq_of_det_ne_zero (fun _ => 1)
    apply det_posConeTensor_ne_zero _ (by norm_num)
    refine ⟨⟨1, by omega⟩, ?_, by norm_num⟩
    intro he
    have := congrArg Fin.val he
    simp at this
  exact not_hasRankLe_of_axis_geometry (by omega) (isSymmetric_posConeTensor n) hc
    hgeom (le_of_eq rank_posConeTensor_axis.symm) rank_posConeTensor_plane

theorem posConeTensor_three : posConeTensor 3 = tensorTa := by
  rw [posConeTensor_eq_sum]
  simp [Fin.sum_univ_succ, tensorTa]

theorem posConeTensor_four : posConeTensor 4 = tensorR3 := by
  rw [posConeTensor_eq_sum]
  simp [Fin.sum_univ_succ, tensorR3, add_assoc]

theorem not_hasRankLe_tensorTa_4 : ¬ HasRankLe tensorTa 4 := by
  simpa only [posConeTensor_three] using not_hasRankLe_positive_cone 3 (by omega)

theorem not_hasRankLe_tensorR3_6 : ¬ HasRankLe tensorR3 6 := by
  simpa only [posConeTensor_four] using not_hasRankLe_positive_cone 4 (by omega)

end RealComon444
