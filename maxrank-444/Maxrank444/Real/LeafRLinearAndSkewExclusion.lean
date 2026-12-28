module

public import Maxrank444.Real.LeafRSkewAndLinearLemmas
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic

/-!
This file formalizes the remaining R61 Leaf R core theorems:
- `lemma_R_linear_rankOne_slice` (§4.2 Lemma R-linear): a rank-three linear
  cokernel map for a nondegenerate quadric with a PSD cofactor of rank ≥ 2
  forces a nonzero slice of rank ≤ 1 (hence `HasRankLe T 8`).
- `lemma_R_skew_rankPhi_ne_three` (§4.3 Lemma R-skew): an invertible linear
  cokernel map excludes a PSD cofactor of rank 3.
- `theorem_R1_rankThree_cofactor_hasRankLe_eight` (§4.4 Theorem R1-3):
  combined closure for rank-three PSD cofactors with `2 ≤ Λ.rank`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix

/-! ### Shared linear-algebra and quadratic-form helpers -/

private theorem symm_eq_of_quad_eq {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ)
    (hA : A.IsSymm) (hB : B.IsSymm)
    (h : ∀ x, x ⬝ᵥ (A *ᵥ x) = x ⬝ᵥ (B *ᵥ x)) : A = B := by
  have hbil (x y : Fin n → ℝ) : x ⬝ᵥ (A *ᵥ y) = x ⬝ᵥ (B *ᵥ y) := by
    have hxy := h (x + y)
    have hAs : y ⬝ᵥ (A *ᵥ x) = x ⬝ᵥ (A *ᵥ y) := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hA.eq, dotProduct_comm]
    have hBs : y ⬝ᵥ (B *ᵥ x) = x ⬝ᵥ (B *ᵥ y) := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hB.eq, dotProduct_comm]
    simp only [Matrix.mulVec_add, dotProduct_add, add_dotProduct] at hxy
    linarith [h x, h y]
  ext i j
  simpa [Matrix.mulVec_single, dotProduct_single] using hbil (Pi.single i 1) (Pi.single j 1)

private theorem skew_of_quad_eq_zero {n : ℕ} (K : Matrix (Fin n) (Fin n) ℝ)
    (h : ∀ x, x ⬝ᵥ (K *ᵥ x) = 0) : Kᵀ = -K := by
  have hsym : (K + Kᵀ).IsSymm := by
    change (K + Kᵀ)ᵀ = K + Kᵀ; simp [Matrix.transpose_add, add_comm]
  have hq (x : Fin n → ℝ) :
      x ⬝ᵥ ((K + Kᵀ) *ᵥ x) = x ⬝ᵥ ((0 : Matrix (Fin n) (Fin n) ℝ) *ᵥ x) := by
    have ht : x ⬝ᵥ (Kᵀ *ᵥ x) = x ⬝ᵥ (K *ᵥ x) := by
      rw [Matrix.mulVec_transpose, Matrix.dotProduct_mulVec, dotProduct_comm]
    simp [Matrix.add_mulVec, dotProduct_add, ht, h x]
  exact eq_neg_of_add_eq_zero_right (symm_eq_of_quad_eq (K + Kᵀ) 0 hsym Matrix.isSymm_zero hq)

private theorem congr_quad {n : ℕ} (A S : Matrix (Fin n) (Fin n) ℝ) (y : Fin n → ℝ) :
    y ⬝ᵥ ((Sᵀ * A * S) *ᵥ y) = (S *ᵥ y) ⬝ᵥ (A *ᵥ (S *ᵥ y)) := by
  rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
    Matrix.vecMul_transpose, Matrix.mulVec_mulVec]

private theorem congr_isSymm {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ}
    (hA : A.IsSymm) (S : Matrix (Fin n) (Fin n) ℝ) : (Sᵀ * A * S).IsSymm := by
  change (Sᵀ * A * S)ᵀ = Sᵀ * A * S
  simp [Matrix.transpose_mul, hA.eq, Matrix.mul_assoc]

private theorem psd_mulVec_eq_zero_of_dot_eq_zero {n : ℕ}
    (H : Matrix (Fin n) (Fin n) ℝ) (hH : H.IsSymm)
    (hpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) {x : Fin n → ℝ}
    (hx : x ⬝ᵥ (H *ᵥ x) = 0) : H *ᵥ x = 0 := by
  have hdot (y : Fin n → ℝ) : y ⬝ᵥ (H *ᵥ x) = 0 := by
    set a := y ⬝ᵥ (H *ᵥ x); set b := y ⬝ᵥ (H *ᵥ y)
    have hb : 0 ≤ b := hpsd y
    have hxy : x ⬝ᵥ (H *ᵥ y) = a := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hH.eq, dotProduct_comm]
    have hlin (t : ℝ) : 0 ≤ 2 * a * t + b * t ^ 2 := by
      have h0 := hpsd (x + t • y)
      simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add,
        add_dotProduct, dotProduct_smul, smul_dotProduct, smul_eq_mul, hx, hxy] at h0
      linarith
    by_contra ha
    have hpos : 0 < b + 1 := by linarith
    have hmul : 0 ≤ (b + 1) ^ 2 * (2 * a * (-a / (b + 1)) + b * (-a / (b + 1)) ^ 2) :=
      mul_nonneg (sq_nonneg _) (hlin (-a / (b + 1)))
    have hsimp : (b + 1) ^ 2 * (2 * a * (-a / (b + 1)) + b * (-a / (b + 1)) ^ 2) =
        -(a ^ 2 * (b + 2)) := by field_simp [ne_of_gt hpos]; ring
    rw [hsimp] at hmul; nlinarith [sq_pos_of_ne_zero ha]
  ext i; simpa [dotProduct_single] using hdot (Pi.single i 1)

private theorem eq_zero_of_quad_mul_eq_zero
    (Q : Matrix (Fin 4) (Fin 4) ℝ) (hQ : Q.IsSymm) (hQ0 : Q ≠ 0)
    (f : (Fin 4 → ℝ) → ℝ)
    (hf : ∀ x v, Continuous (fun t : ℝ => f (x + t • v)))
    (hmul : ∀ x, (x ⬝ᵥ (Q *ᵥ x)) * f x = 0) : ∀ x, f x = 0 := by
  have hv_ex : ∃ v : Fin 4 → ℝ, v ⬝ᵥ (Q *ᵥ v) ≠ 0 := by
    by_contra hall; push Not at hall
    exact hQ0 (symm_eq_of_quad_eq Q 0 hQ Matrix.isSymm_zero (fun x => by simp [hall x]))
  obtain ⟨v, hv⟩ := hv_ex
  intro x; by_contra hfx
  have hcont : ContinuousAt (fun t : ℝ => f (x + t • v)) 0 := (hf x v).continuousAt
  rw [Metric.continuousAt_iff] at hcont
  obtain ⟨ε, hε, hδ⟩ := hcont (|f x| / 2) (by positivity)
  set r := ε / 4 with hr_def
  have hr_pos : 0 < r := by positivity
  let q := fun t : ℝ => (x + t • v) ⬝ᵥ (Q *ᵥ (x + t • v))
  have hq_exp (t : ℝ) :
      q t = (v ⬝ᵥ (Q *ᵥ v)) * t ^ 2 + 2 * (x ⬝ᵥ (Q *ᵥ v)) * t + x ⬝ᵥ (Q *ᵥ x) := by
    have hsym : v ⬝ᵥ (Q *ᵥ x) = x ⬝ᵥ (Q *ᵥ v) := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hQ.eq, dotProduct_comm]
    simp only [q, Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add,
      add_dotProduct, dotProduct_smul, smul_dotProduct, smul_eq_mul, hsym]; ring
  have hdiff_ne : q r - 2 * q (2 * r) + q (3 * r) ≠ 0 := by
    have hdiff : q r - 2 * q (2 * r) + q (3 * r) = 2 * (v ⬝ᵥ (Q *ᵥ v)) * r ^ 2 := by
      rw [hq_exp, hq_exp, hq_exp]; ring
    rw [hdiff]; exact mul_ne_zero (mul_ne_zero two_ne_zero hv) (pow_ne_zero 2 (ne_of_gt hr_pos))
  have hne_one : ∃ t ∈ ({r, 2 * r, 3 * r} : Set ℝ), q t ≠ 0 := by
    by_contra hall; push Not at hall
    exact hdiff_ne (by linarith [hall r (by simp), hall (2 * r) (by simp), hall (3 * r) (by simp)])
  obtain ⟨t, ht_mem, hqt⟩ := hne_one
  have hft : f (x + t • v) = 0 := (mul_eq_zero.mp (hmul (x + t • v))).resolve_left hqt
  have ht_dist : dist t 0 < ε := by
    rw [Real.dist_eq, sub_zero]
    rcases ht_mem with rfl | rfl | rfl <;> rw [abs_of_pos (by linarith)] <;> linarith
  have hnear := hδ ht_dist
  simp only [zero_smul, add_zero, hft, Real.dist_eq, zero_sub, abs_neg] at hnear
  linarith [abs_pos.mpr hfx]

private theorem col0_basis_of_ne_zero (τ : Fin 4 → ℝ) (hτ : τ ≠ 0) :
    ∃ R : Matrix (Fin 4) (Fin 4) ℝ, R.det ≠ 0 ∧ τ ᵥ* R = Pi.single 0 1 := by
  obtain ⟨j, hj⟩ : ∃ j, τ j ≠ 0 := Function.ne_iff.mp hτ
  let σ : Equiv.Perm (Fin 4) := Equiv.swap 0 j
  let P : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i k => if i = σ k then 1 else 0
  have hPorth : Pᵀ * P = 1 := by
    ext a b
    simp only [Matrix.mul_apply, Matrix.transpose_apply, P, Matrix.of_apply,
      Matrix.one_apply, mul_ite, mul_one, mul_zero]
    rw [Finset.sum_ite_eq' Finset.univ (σ b)]; simp [σ.injective.eq_iff, eq_comm]
  have hPdet : P.det ≠ 0 := fun h0 => by
    have h1 := congrArg Matrix.det hPorth
    simp [Matrix.det_mul, Matrix.det_transpose, h0] at h1
  let τ' : Fin 4 → ℝ := τ ᵥ* P
  have hτ'0 : τ' 0 ≠ 0 := by
    have he : τ' 0 = τ j := by simp [τ', Matrix.vecMul, dotProduct, P, σ]
    rw [he]; exact hj
  let R₀ : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i k =>
    if k = 0 then (if i = 0 then (τ' 0)⁻¹ else 0)
    else (if i = 0 then -(τ' k / τ' 0) else if i = k then 1 else 0)
  have hR₀tri : R₀.BlockTriangular id := fun i k hik => by
    have hi0 : i ≠ 0 := fun hi => not_lt_of_ge (Fin.zero_le k) (hi ▸ hik)
    have hik_ne : i ≠ k := ne_of_gt hik
    by_cases hk0 : k = 0 <;> simp [R₀, hk0, hi0, hik_ne]
  have hR₀det : R₀.det ≠ 0 := by
    rw [Matrix.det_of_isUpperTriangular hR₀tri]; simp [Fin.prod_univ_four, R₀, hτ'0]
  refine ⟨P * R₀, by rw [Matrix.det_mul]; exact mul_ne_zero hPdet hR₀det, ?_⟩
  rw [← Matrix.vecMul_vecMul]; change τ' ᵥ* R₀ = Pi.single 0 1
  ext k; by_cases hk : k = 0
  · subst hk; simp [Matrix.vecMul, dotProduct, R₀, hτ'0]
  · simp only [Matrix.vecMul, dotProduct, R₀, Matrix.of_apply, hk, ↓reduceIte,
      Pi.single_eq_of_ne hk, Fin.sum_univ_four]
    fin_cases k
    · exact absurd rfl hk
    all_goals simp; field_simp [hτ'0]; ring

private theorem rank_congr_of_det_ne_zero {n : ℕ}
    (A L R : Matrix (Fin n) (Fin n) ℝ) (hL : L.det ≠ 0) (hR : R.det ≠ 0) :
    (L * A * R).rank = A.rank := by
  have hLu : IsUnit L.det := isUnit_iff_ne_zero.mpr hL
  have hRu : IsUnit R.det := isUnit_iff_ne_zero.mpr hR
  apply le_antisymm
  · exact (Matrix.rank_mul_le_left (L * A) R).trans (Matrix.rank_mul_le_right L A)
  · have hA : A = L⁻¹ * (L * A * R) * R⁻¹ := by
      rw [Matrix.mul_assoc, Matrix.mul_assoc, Matrix.mul_nonsing_inv _ hRu,
        Matrix.mul_one, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ hLu, Matrix.one_mul]
    conv_lhs => rw [hA]
    exact (Matrix.rank_mul_le_left _ R⁻¹).trans (Matrix.rank_mul_le_right L⁻¹ _)

private theorem finrank_ker_eq_of_rank (A : Matrix (Fin 4) (Fin 4) ℝ)
    (k : ℕ) (h : A.rank = k) :
    Module.finrank ℝ (LinearMap.ker A.mulVecLin) = 4 - k := by
  have he := A.mulVecLin.finrank_range_add_finrank_ker
  change A.rank + _ = _ at he
  simp only [h, Module.finrank_pi, Fintype.card_fin] at he
  omega

private theorem det_ne_zero_of_rank_eq_four (A : Matrix (Fin 4) (Fin 4) ℝ)
    (h : A.rank = 4) : A.det ≠ 0 := fun h0 => by
  obtain ⟨v, hv, hAv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
  have hbot : LinearMap.ker A.mulVecLin = ⊥ :=
    Submodule.finrank_eq_zero.mp (by rw [finrank_ker_eq_of_rank A 4 h])
  have hvmem : v ∈ LinearMap.ker A.mulVecLin := hAv
  rw [hbot, Submodule.mem_bot] at hvmem; exact hv hvmem

private theorem finrank_eq_one_basis {E : Submodule ℝ (Fin 4 → ℝ)}
    (h : Module.finrank ℝ E = 1) :
    ∃ r : E, r.val ≠ 0 ∧ ∀ x : E, ∃ α : ℝ, x.val = α • r.val := by
  let b : Module.Basis (Fin 1) ℝ E := (Module.finBasis ℝ E).reindex (finCongr h)
  refine ⟨b 0, fun hv => b.ne_zero 0 (Subtype.ext hv), fun x => ⟨b.repr x 0, ?_⟩⟩
  simpa using (congrArg Subtype.val (b.sum_repr x)).symm

private theorem rank_le_one_of_col_span (A : Matrix (Fin 4) (Fin 4) ℝ) (w : Fin 4 → ℝ)
    (h : ∀ u : Fin 4 → ℝ, ∃ c : ℝ, A *ᵥ u = c • w) : A.rank ≤ 1 := by
  let f : ℝ →ₗ[ℝ] (Fin 4 → ℝ) := LinearMap.smulRight (1 : ℝ →ₗ[ℝ] ℝ) w
  have hsub : LinearMap.range A.mulVecLin ≤ LinearMap.range f := by
    rintro _ ⟨u, rfl⟩; obtain ⟨c, hc⟩ := h u; exact ⟨c, by simpa [f] using hc.symm⟩
  calc A.rank ≤ Module.finrank ℝ (LinearMap.range f) := Submodule.finrank_mono hsub
    _ ≤ Module.finrank ℝ ℝ := LinearMap.finrank_range_le f
    _ = 1 := Module.finrank_self ℝ

private theorem leafFourColumns_mulVec (a b c d v : Fin 4 → ℝ) :
    leafFourColumns a b c d *ᵥ v = v 0 • a + v 1 • b + v 2 • c + v 3 • d := by
  ext i
  simp [leafFourColumns, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring

private theorem leafMatrix_linear_congr (T : Tensor3 ℝ 4 4 4)
    (L S R : Matrix (Fin 4) (Fin 4) ℝ) (u : Fin 4 → ℝ) :
    L * leafMatrix T (S *ᵥ u) * R =
      ∑ i : Fin 4, u i • (L * leafMatrix T (S *ᵥ Pi.single i 1) * R) := by
  have hu : u = ∑ i : Fin 4, u i • Pi.single i 1 := by
    ext j; simp [Finset.sum_apply, Pi.single_apply]
  have h1 : S *ᵥ u = ∑ i : Fin 4, u i • (S *ᵥ Pi.single i 1) := by
    conv_lhs => rw [hu]; simp only [Matrix.mulVec_sum, Matrix.mulVec_smul]
  simp only [h1, leafMatrix, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
    Finset.sum_smul, Finset.mul_sum, Finset.sum_mul, Matrix.mul_smul, Matrix.smul_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [Finset.smul_sum, mul_smul]

private theorem rank_le_two_of_adjugate_eq_zero (K : Matrix (Fin 4) (Fin 4) ℝ)
    (h : K.adjugate = 0) : K.rank ≤ 2 := by
  have hle : K.rank ≤ 4 := by simpa using K.rank_le_card_height
  have hne4 : K.rank ≠ 4 := fun h4 => by
    have hm := K.mul_adjugate; rw [h, Matrix.mul_zero] at hm
    have h00 := congrFun (congrFun hm 0) 0; simp at h00
    exact det_ne_zero_of_rank_eq_four K h4 h00.symm
  have hne3 : K.rank ≠ 3 := fun h3 => by
    obtain ⟨r, hr_ne, hrspan⟩ := finrank_eq_one_basis (finrank_ker_eq_of_rank K 3 h3)
    obtain ⟨j, hj⟩ : ∃ j, r.val j ≠ 0 := Function.ne_iff.mp hr_ne
    obtain ⟨l, hl_ne, _⟩ := finrank_eq_one_basis
      (finrank_ker_eq_of_rank Kᵀ 3 (by rw [Matrix.rank_transpose]; exact h3))
    obtain ⟨i, hi⟩ : ∃ i, l.val i ≠ 0 := Function.ne_iff.mp hl_ne
    let B := K.updateRow i (Pi.single j 1)
    have hBdet : B.det = 0 := by rw [(Matrix.adjugate_apply K j i).symm, h]; rfl
    obtain ⟨u, hu_ne, hBu⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hBdet
    have hKu_ne (a : Fin 4) (ha : a ≠ i) : (K *ᵥ u) a = 0 := by
      simpa [B, Matrix.mulVec, Matrix.updateRow_ne ha] using congrFun hBu a
    have hlKu : l.val ⬝ᵥ (K *ᵥ u) = 0 := by
      have hlK : l.val ᵥ* K = 0 := by rw [← Matrix.mulVec_transpose]; exact l.property
      rw [Matrix.dotProduct_mulVec, hlK, zero_dotProduct]
    have hKu_i : (K *ᵥ u) i = 0 := by
      have hsum : l.val ⬝ᵥ (K *ᵥ u) = l.val i * (K *ᵥ u) i := by
        rw [dotProduct, Finset.sum_eq_single i]
        · intro a _ ha; simp [hKu_ne a ha]
        · intro hi'; exact absurd (Finset.mem_univ i) hi'
      rw [hsum] at hlKu; exact (mul_eq_zero.mp hlKu).resolve_left hi
    have hKu : K *ᵥ u = 0 := by
      ext a; by_cases ha : a = i
      · subst ha; simpa using hKu_i
      · simpa using hKu_ne a ha
    obtain ⟨α, hu_eq⟩ := hrspan ⟨u, hKu⟩
    change u = α • r.val at hu_eq
    have huj : u j = 0 := by
      simpa [B, Matrix.mulVec, Matrix.updateRow_self, dotProduct_single] using congrFun hBu i
    rw [hu_eq, Pi.smul_apply, smul_eq_mul] at huj
    exact hu_ne (by simp [hu_eq, (mul_eq_zero.mp huj).resolve_right hj])
  omega

private theorem det_fin_four (A : Matrix (Fin 4) (Fin 4) ℝ) :
    A.det =
      A 0 0 * (A 1 1 * A 2 2 * A 3 3 - A 1 1 * A 2 3 * A 3 2 - A 1 2 * A 2 1 * A 3 3 +
               A 1 2 * A 2 3 * A 3 1 + A 1 3 * A 2 1 * A 3 2 - A 1 3 * A 2 2 * A 3 1) -
      A 0 1 * (A 1 0 * A 2 2 * A 3 3 - A 1 0 * A 2 3 * A 3 2 - A 1 2 * A 2 0 * A 3 3 +
               A 1 2 * A 2 3 * A 3 0 + A 1 3 * A 2 0 * A 3 2 - A 1 3 * A 2 2 * A 3 0) +
      A 0 2 * (A 1 0 * A 2 1 * A 3 3 - A 1 0 * A 2 3 * A 3 1 - A 1 1 * A 2 0 * A 3 3 +
               A 1 1 * A 2 3 * A 3 0 + A 1 3 * A 2 0 * A 3 1 - A 1 3 * A 2 1 * A 3 0) -
      A 0 3 * (A 1 0 * A 2 1 * A 3 2 - A 1 0 * A 2 2 * A 3 1 - A 1 1 * A 2 0 * A 3 2 +
               A 1 1 * A 2 2 * A 3 0 + A 1 2 * A 2 0 * A 3 1 - A 1 2 * A 2 1 * A 3 0) := by
  rw [Matrix.det_succ_row_zero, Fin.sum_univ_four]
  simp only [Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succ_zero_eq_one,
    Fin.succ_one_eq_two, Fin.succAbove, Fin.lt_def, Fin.val_zero, Fin.val_one, Fin.val_two]
  norm_num; ring

/-! ### §4.3 Lemma R-skew: invertible linear cokernels exclude rank-three PSD cofactors -/

/-- Lemma R-skew (R61 §4.3): an invertible linear cokernel map excludes a PSD
quadratic cofactor of rank three. -/
theorem lemma_R_skew_rankPhi_ne_three
    (T : Tensor3 ℝ 4 4 4) (Λ Q H : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (hQ0 : Q ≠ 0)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x))
    (hτ : τ ≠ 0) (hΛ : Λ.det ≠ 0)
    (hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) :
    H.rank ≠ 3 := by
  have hΛu : IsUnit Λ.det := isUnit_iff_ne_zero.mpr hΛ
  have hΛinv_det : Λ⁻¹.det ≠ 0 := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hΛ
  obtain ⟨R, hRdet, hτR⟩ := col0_basis_of_ne_zero τ hτ
  let Q' := Λ⁻¹ᵀ * Q * Λ⁻¹; let H' := Λ⁻¹ᵀ * H * Λ⁻¹; let c := R.det
  have hQ'0 : Q' ≠ 0 := fun h0 => hQ0 <| by
    have heq : Λᵀ * Q' * Λ = Q := by
      calc Λᵀ * Q' * Λ = (Λᵀ * Λ⁻¹ᵀ) * Q * (Λ⁻¹ * Λ) := by simp [Q', Matrix.mul_assoc]
        _ = (Λ⁻¹ * Λ)ᵀ * Q * (Λ⁻¹ * Λ) := by rw [← Matrix.transpose_mul]
        _ = Q := by rw [Matrix.nonsing_inv_mul _ hΛu]; simp
    rw [h0, Matrix.mul_zero, Matrix.zero_mul] at heq; exact heq.symm
  have hH'psd (y : Fin 4 → ℝ) : 0 ≤ y ⬝ᵥ (H' *ᵥ y) := by
    rw [congr_quad H Λ⁻¹ y]; exact hHpsd _
  let M : (Fin 4 → ℝ) → Matrix (Fin 4) (Fin 4) ℝ := fun y => leafMatrix T (Λ⁻¹ *ᵥ y) * R
  have hM_lin (y : Fin 4 → ℝ) : M y = ∑ i : Fin 4, y i • M (Pi.single i 1) := by
    simpa [M] using leafMatrix_linear_congr T 1 Λ⁻¹ R y
  have hM_cok (y : Fin 4 → ℝ) : y ᵥ* M y = (y ⬝ᵥ (Q' *ᵥ y)) • Pi.single 0 1 := by
    have hΛy : Λ *ᵥ (Λ⁻¹ *ᵥ y) = y := by
      rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hΛu, Matrix.one_mulVec]
    have hc := hcok (Λ⁻¹ *ᵥ y); rw [hΛy] at hc
    rw [← Matrix.vecMul_vecMul, hc, Matrix.smul_vecMul, hτR, congr_quad Q Λ⁻¹ y]
  have hM_det (y : Fin 4 → ℝ) : (M y).det = (y ⬝ᵥ (Q' *ᵥ y)) * (c * (y ⬝ᵥ (H' *ᵥ y))) := by
    rw [Matrix.det_mul, hdet, congr_quad Q Λ⁻¹ y, congr_quad H Λ⁻¹ y]; ring
  let colMat : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ := fun k =>
    Matrix.of fun r i => M (Pi.single i 1) r k
  have hcolMat (k : Fin 4) (y : Fin 4 → ℝ) (r : Fin 4) : (colMat k *ᵥ y) r = M y r k := by
    rw [hM_lin y]; simp [colMat, Matrix.mulVec, dotProduct, mul_comm]
  have hM_cols (y : Fin 4 → ℝ) :
      M y = leafFourColumns (colMat 0 *ᵥ y) (colMat 1 *ᵥ y) (colMat 2 *ᵥ y) (colMat 3 *ᵥ y) := by
    ext r k; fin_cases k <;> simp [leafFourColumns, hcolMat]
  let K₁ := colMat 1; let K₂ := colMat 2; let K₃ := colMat 3
  have hskew (k : Fin 4) (hk : k ≠ 0) : (colMat k)ᵀ = -(colMat k) :=
    skew_of_quad_eq_zero _ fun y => by
      have h0 := congrFun (hM_cok y) k
      simp only [Matrix.vecMul, dotProduct, Pi.smul_apply, smul_eq_mul,
        Pi.single_eq_of_ne hk, mul_zero] at h0
      simpa [dotProduct, hcolMat] using h0
  have hK₁ : K₁ᵀ = -K₁ := hskew 1 (by decide)
  have hK₂ : K₂ᵀ = -K₂ := hskew 2 (by decide)
  have hK₃ : K₃ᵀ = -K₃ := hskew 3 (by decide)
  have hcol0_dot (y : Fin 4 → ℝ) : (colMat 0 *ᵥ y) ⬝ᵥ y = y ⬝ᵥ (Q' *ᵥ y) := by
    have h0 := congrFun (hM_cok y) 0
    simp only [Matrix.vecMul, dotProduct, Pi.smul_apply, smul_eq_mul,
      Pi.single_eq_same, mul_one] at h0
    rw [dotProduct_comm]; simpa [dotProduct, hcolMat] using h0
  have hfactor : ∀ y : Fin 4 → ℝ,
      (leafFourColumns y (K₁ *ᵥ y) (K₂ *ᵥ y) (K₃ *ᵥ y)).det -
        c * (y ⬝ᵥ y) * (y ⬝ᵥ (H' *ᵥ y)) = 0 := by
    apply eq_zero_of_quad_mul_eq_zero Q' (congr_isSymm hQ Λ⁻¹) hQ'0
    · intro y v
      simp only [det_fin_four, leafFourColumns, Matrix.transpose_apply, Matrix.of_apply,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
        Matrix.head_cons, Matrix.tail_cons, Matrix.mulVec, dotProduct, Fin.sum_univ_four,
        Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      fun_prop
    · intro y
      have h1 := hM_det y
      rw [hM_cols y, leaf_skew_first_column_identity K₁ K₂ K₃ hK₁ hK₂ hK₃, hcol0_dot] at h1
      by_cases hy : y = 0
      · subst y; simp [leafFourColumns]
      · have hy2 : y ⬝ᵥ y ≠ 0 := fun h0 => hy (dotProduct_self_eq_zero.mp h0)
        have h2 : (y ⬝ᵥ y) * leafSkewCofactor K₁ K₂ K₃ y =
            (leafFourColumns y (K₁ *ᵥ y) (K₂ *ᵥ y) (K₃ *ᵥ y)).det := by
          unfold leafSkewCofactor; field_simp [hy2]
        have h3 := congrArg (fun z => (y ⬝ᵥ y) * z) h1
        rw [← mul_assoc, mul_comm (y ⬝ᵥ y), mul_assoc, h2] at h3
        linear_combination h3
  intro hHrank
  have hH'rank : H'.rank = 3 := by
    rw [rank_congr_of_det_ne_zero H Λ⁻¹ᵀ Λ⁻¹ (by rw [Matrix.det_transpose]; exact hΛinv_det) hΛinv_det]
    exact hHrank
  have hkerH' : Module.finrank ℝ (LinearMap.ker H'.mulVecLin) = 1 :=
    finrank_ker_eq_of_rank H' 3 hH'rank
  obtain ⟨x₀, hx₀_ne, _⟩ := finrank_eq_one_basis hkerH'
  have hdet_x₀ : (leafFourColumns x₀.val (K₁ *ᵥ x₀.val) (K₂ *ᵥ x₀.val) (K₃ *ᵥ x₀.val)).det = 0 := by
    have hf := hfactor x₀.val
    have hHx : H' *ᵥ x₀.val = 0 := x₀.property
    simp [hHx] at hf; exact hf
  obtain ⟨w, hw_ne, hAw⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet_x₀
  rw [leafFourColumns_mulVec] at hAw
  have hw0 : w 0 = 0 := by
    have hd := congrArg (fun v => x₀.val ⬝ᵥ v) hAw
    simp only [dotProduct_add, dotProduct_smul, smul_eq_mul, dotProduct_zero,
      leaf_skew_orthogonal K₁ hK₁, leaf_skew_orthogonal K₂ hK₂,
      leaf_skew_orthogonal K₃ hK₃, mul_zero, add_zero] at hd
    exact (mul_eq_zero.mp hd).resolve_right (fun h0 => hx₀_ne (dotProduct_self_eq_zero.mp h0))
  let K : Matrix (Fin 4) (Fin 4) ℝ := w 1 • K₁ + w 2 • K₂ + w 3 • K₃
  have hKskew : Kᵀ = -K := by
    simp [K, Matrix.transpose_add, Matrix.transpose_smul, hK₁, hK₂, hK₃]; abel
  have hKx₀ : K *ᵥ x₀.val = 0 := by
    simp only [K, Matrix.add_mulVec, Matrix.smul_mulVec]; simpa [hw0] using hAw
  have hKrank : K.rank ≤ 2 :=
    rank_le_two_of_adjugate_eq_zero K (leaf_singular_skew_adjugate_zero K hKskew x₀.val hx₀_ne hKx₀)
  have hkerK : 2 ≤ Module.finrank ℝ (LinearMap.ker K.mulVecLin) := by
    have he := K.mulVecLin.finrank_range_add_finrank_ker
    change K.rank + _ = _ at he
    simp only [Module.finrank_pi, Fintype.card_fin] at he; omega
  have hsub : LinearMap.ker K.mulVecLin ≤ LinearMap.ker H'.mulVecLin := by
    intro y hy; change H' *ᵥ y = 0
    by_cases hy0 : y = 0
    · simp [hy0]
    have hAw_y : leafFourColumns y (K₁ *ᵥ y) (K₂ *ᵥ y) (K₃ *ᵥ y) *ᵥ w = 0 := by
      have hKy : K *ᵥ y = 0 := hy
      rw [leafFourColumns_mulVec, hw0, zero_smul, zero_add]
      simpa only [K, Matrix.add_mulVec, Matrix.smul_mulVec] using hKy
    have hdet_y : (leafFourColumns y (K₁ *ᵥ y) (K₂ *ᵥ y) (K₃ *ᵥ y)).det = 0 :=
      Matrix.exists_mulVec_eq_zero_iff.mp ⟨w, hw_ne, hAw_y⟩
    have hf := hfactor y; rw [hdet_y, zero_sub, neg_eq_zero] at hf
    have hy2 : y ⬝ᵥ y ≠ 0 := fun h0 => hy0 (dotProduct_self_eq_zero.mp h0)
    exact psd_mulVec_eq_zero_of_dot_eq_zero H' (congr_isSymm hH Λ⁻¹) hH'psd
      ((mul_eq_zero.mp hf).resolve_left (mul_ne_zero hRdet hy2))
  have hle := Submodule.finrank_mono hsub; omega

/-! ### §4.2 Lemma R-linear: rank-three linear cokernel yields a rank-one slice -/

private def rCrossMat (h : Fin 3 → ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  Matrix.of ![![0, -h 2, h 1], ![h 2, 0, -h 0], ![-h 1, h 0, 0]]

private def vec4 (h : Fin 3 → ℝ) (t : ℝ) : Fin 4 → ℝ := ![h 0, h 1, h 2, t]

private def rLinearBlock (p : Fin 3 → ℝ) (r₀ : ℝ) (h : Fin 3 → ℝ)
    (B : Matrix (Fin 3) (Fin 3) ℝ) (w : Fin 3 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  ![![p 0, (rCrossMat h * B) 0 0, (rCrossMat h * B) 0 1, (rCrossMat h * B) 0 2],
    ![p 1, (rCrossMat h * B) 1 0, (rCrossMat h * B) 1 1, (rCrossMat h * B) 1 2],
    ![p 2, (rCrossMat h * B) 2 0, (rCrossMat h * B) 2 1, (rCrossMat h * B) 2 2],
    ![r₀,  w 0,                   w 1,                   w 2]]

private theorem rLinearBlock_det (p : Fin 3 → ℝ) (r₀ : ℝ) (h : Fin 3 → ℝ)
    (B : Matrix (Fin 3) (Fin 3) ℝ) (w : Fin 3 → ℝ) :
    (rLinearBlock p r₀ h B w).det = (h ⬝ᵥ p) * (w ⬝ᵥ (B.adjugate *ᵥ h)) := by
  rw [det_fin_four]
  simp only [rLinearBlock, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three]
  simp only [Matrix.mul_apply, rCrossMat, Matrix.of_apply, Matrix.mulVec, dotProduct,
    Fin.sum_univ_three, Matrix.adjugate_apply, Matrix.det_fin_three,
    Matrix.updateRow_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Pi.single_apply]
  norm_num; ring

private theorem rank_three_normal_form (Λ : Matrix (Fin 4) (Fin 4) ℝ) (hΛ : Λ.rank = 3) :
    ∃ L S : Matrix (Fin 4) (Fin 4) ℝ, L.det ≠ 0 ∧ S.det ≠ 0 ∧
      ∀ u : Fin 4 → ℝ, (Matrix.diagonal ![1, 1, 1, 0] *ᵥ u) ᵥ* L = Λ *ᵥ (S *ᵥ u) := by
  let E := LinearMap.range Λ.mulVecLin
  let b : Module.Basis (Fin 3) ℝ E := (Module.finBasis ℝ E).reindex (finCongr hΛ)
  have hb_li : LinearIndependent ℝ (fun i : Fin 3 => (b i).val) :=
    b.linearIndependent.map' E.subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  choose s hs0 using fun i : Fin 3 => (b i).property
  have hs (i : Fin 3) : Λ *ᵥ s i = (b i).val := hs0 i
  obtain ⟨s₃, hs₃_ne, _⟩ := finrank_eq_one_basis (finrank_ker_eq_of_rank Λ 3 hΛ)
  have hE_ne_top : E ≠ ⊤ := fun htop => by
    have hfr := congrArg (fun M : Submodule ℝ (Fin 4 → ℝ) => Module.finrank ℝ M) htop
    change Λ.rank = Module.finrank ℝ (⊤ : Submodule ℝ (Fin 4 → ℝ)) at hfr
    rw [finrank_top, Module.finrank_pi, Fintype.card_fin, hΛ] at hfr; omega
  obtain ⟨w₃, hw₃⟩ : ∃ w : Fin 4 → ℝ, w ∉ E := by
    by_contra hall; push Not at hall
    exact hE_ne_top (eq_top_iff.mpr fun x _ => hall x)
  let S := leafFourColumns (s 0) (s 1) (s 2) s₃.val
  let W := leafFourColumns (b 0).val (b 1).val (b 2).val w₃
  have hSdet : S.det ≠ 0 := fun h0 => by
    obtain ⟨v, hv_ne, hSv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    rw [leafFourColumns_mulVec] at hSv
    have hΛcomb := congrArg (fun x => Λ *ᵥ x) hSv
    have hs₃k : Λ *ᵥ s₃.val = 0 := s₃.property
    simp only [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_zero,
      hs, hs₃k, smul_zero, add_zero] at hΛcomb
    have hlin := (Fintype.linearIndependent_iff.mp hb_li) ![v 0, v 1, v 2]
      (by simpa [Fin.sum_univ_three] using hΛcomb)
    have hv0 : v 0 = 0 := hlin 0; have hv1 : v 1 = 0 := hlin 1; have hv2 : v 2 = 0 := hlin 2
    simp only [hv0, hv1, hv2, zero_smul, zero_add] at hSv
    have hv3 : v 3 = 0 := (smul_eq_zero.mp hSv).resolve_right hs₃_ne
    exact hv_ne (by ext k; fin_cases k <;> assumption)
  have hWdet : W.det ≠ 0 := fun h0 => by
    obtain ⟨v, hv_ne, hWv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    rw [leafFourColumns_mulVec] at hWv
    have hv3 : v 3 = 0 := by
      by_contra h3
      have hw_eq : w₃ = (-v 3)⁻¹ • (v 0 • (b 0).val + v 1 • (b 1).val + v 2 • (b 2).val) := by
        have h1 : v 3 • w₃ = -(v 0 • (b 0).val + v 1 • (b 1).val + v 2 • (b 2).val) :=
          eq_neg_of_add_eq_zero_right hWv
        calc w₃ = (v 3)⁻¹ • (v 3 • w₃) := by rw [inv_smul_smul₀ h3]
          _ = _ := by rw [h1, inv_neg, neg_smul, smul_neg]
      apply hw₃; rw [hw_eq]
      exact E.smul_mem _ (E.add_mem (E.add_mem (E.smul_mem _ (b 0).property)
        (E.smul_mem _ (b 1).property)) (E.smul_mem _ (b 2).property))
    rw [hv3, zero_smul, add_zero] at hWv
    have hlin := (Fintype.linearIndependent_iff.mp hb_li) ![v 0, v 1, v 2]
      (by simpa [Fin.sum_univ_three] using hWv)
    have hv0 : v 0 = 0 := hlin 0; have hv1 : v 1 = 0 := hlin 1; have hv2 : v 2 = 0 := hlin 2
    exact hv_ne (by ext k; fin_cases k <;> assumption)
  refine ⟨Wᵀ, S, by rw [Matrix.det_transpose]; exact hWdet, hSdet, fun u => ?_⟩
  rw [Matrix.vecMul_transpose]
  have hSW : W * Matrix.diagonal ![1, 1, 1, 0] = Λ * S := by
    have hcol (a : Fin 4) :
        (W * Matrix.diagonal ![1, 1, 1, 0]) *ᵥ Pi.single a 1 = (Λ * S) *ᵥ Pi.single a 1 := by
      rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec]
      fin_cases a <;> dsimp
      · have hd : Matrix.diagonal ![1, 1, 1, 0] *ᵥ Pi.single 0 (1 : ℝ) = Pi.single 0 1 := by
          ext i; fin_cases i <;> simp [Matrix.mulVec_diagonal]
        rw [hd, leafFourColumns_mulVec, leafFourColumns_mulVec]; simp [hs 0]
      · have hd : Matrix.diagonal ![1, 1, 1, 0] *ᵥ Pi.single 1 (1 : ℝ) = Pi.single 1 1 := by
          ext i; fin_cases i <;> simp [Matrix.mulVec_diagonal]
        rw [hd, leafFourColumns_mulVec, leafFourColumns_mulVec]; simp [hs 1]
      · have hd : Matrix.diagonal ![1, 1, 1, 0] *ᵥ Pi.single 2 (1 : ℝ) = Pi.single 2 1 := by
          ext i; fin_cases i <;> simp [Matrix.mulVec_diagonal]
        rw [hd, leafFourColumns_mulVec, leafFourColumns_mulVec]; simp [hs 2]
      · have hd : Matrix.diagonal ![1, 1, 1, 0] *ᵥ Pi.single 3 (1 : ℝ) = 0 := by
          ext i; fin_cases i <;> simp [Matrix.mulVec_diagonal]
        rw [hd, Matrix.mulVec_zero, leafFourColumns_mulVec]; simp; exact s₃.property.symm
    ext r k; simpa [Matrix.mulVec_single] using congrFun (hcol k) r
  rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, hSW]

private theorem adjugate3_factor (A : Matrix (Fin 3) (Fin 3) ℝ) (r l : Fin 3 → ℝ)
    (hr : r ≠ 0) (hl : l ≠ 0) (hAr : A *ᵥ r = 0) (hlA : l ᵥ* A = 0) :
    ∃ c : ℝ, A.adjugate = c • Matrix.vecMulVec r l := by
  have hrel (M : Matrix (Fin 3) (Fin 3) ℝ) (v : Fin 3 → ℝ) (hv : M *ᵥ v = 0)
      (i j k : Fin 3) : v i * M.adjugate j k = v j * M.adjugate i k := by
    let B := M.updateRow k (Pi.single j 1)
    have hB : B *ᵥ v = Pi.single k (v j) := by
      ext a; by_cases ha : a = k
      · subst a; simp [B, Matrix.mulVec, dotProduct, Pi.single_apply]
      · simpa [B, Matrix.mulVec, Matrix.updateRow_ne ha, Pi.single_apply, ha] using congrFun hv a
    have hc (a : Fin 3) : B.adjugate a k = M.adjugate a k := by
      rw [Matrix.adjugate_apply, Matrix.adjugate_apply]; congr 1
      ext u w; by_cases hu : u = k <;> simp [B, hu]
    have he := congrFun (congrArg (fun x => B.adjugate *ᵥ x) hB) i
    rw [Matrix.mulVec_mulVec, Matrix.adjugate_mul, Matrix.smul_mulVec, Matrix.one_mulVec] at he
    simpa [Matrix.mulVec, dotProduct, hc, B, ← Matrix.adjugate_apply, mul_comm, Pi.single_apply] using he
  obtain ⟨j, hj⟩ : ∃ j, r j ≠ 0 := Function.ne_iff.mp hr
  obtain ⟨k, hk⟩ : ∃ k, l k ≠ 0 := Function.ne_iff.mp hl
  refine ⟨A.adjugate j k / (r j * l k), ?_⟩
  ext a b
  have h1 := hrel A r hAr a j b
  have h2 := hrel Aᵀ l (by simpa only [Matrix.mulVec_transpose] using hlA) b k j
  rw [← Matrix.adjugate_transpose] at h2
  simp only [Matrix.transpose_apply] at h2
  simp only [Matrix.smul_apply, Matrix.vecMulVec_apply, smul_eq_mul]
  field_simp; linear_combination -l k * h1 - r a * h2

private theorem rank_le_one_of_psd_mul_linear (H : Matrix (Fin 4) (Fin 4) ℝ)
    (hH : H.IsSymm) (w₁ w₂ : Fin 4 → ℝ)
    (hquad : ∀ u, u ⬝ᵥ (H *ᵥ u) = (w₁ ⬝ᵥ u) * (w₂ ⬝ᵥ u))
    (hpsd : ∀ u, 0 ≤ u ⬝ᵥ (H *ᵥ u)) : H.rank ≤ 1 := by
  have hdep : ¬ LinearIndependent ℝ ![w₁, w₂] := fun hli => by
    let M : Matrix (Fin 2) (Fin 4) ℝ := ![w₁, w₂]
    have hMrank : M.rank = 2 := by
      have he : ![w₁, w₂] = M.row := by funext i; fin_cases i <;> rfl
      rw [he] at hli; exact hli.rank_matrix
    have htop : LinearMap.range M.mulVecLin = ⊤ :=
      Submodule.eq_top_of_finrank_eq (by change M.rank = Module.finrank ℝ (Fin 2 → ℝ); simp [hMrank])
    obtain ⟨u, hu⟩ : (![1, -1] : Fin 2 → ℝ) ∈ LinearMap.range M.mulVecLin := by rw [htop]; trivial
    change M *ᵥ u = ![1, -1] at hu
    have hu0 : w₁ ⬝ᵥ u = 1 := by simpa [M, Matrix.mulVec] using congrFun hu 0
    have hu1 : w₂ ⬝ᵥ u = -1 := by simpa [M, Matrix.mulVec] using congrFun hu 1
    have hpos := hpsd u; rw [hquad u, hu0, hu1] at hpos; linarith
  have hprop : ∃ γ : ℝ, ∃ w : Fin 4 → ℝ,
      ∀ u : Fin 4 → ℝ, (w₁ ⬝ᵥ u) * (w₂ ⬝ᵥ u) = γ * (w ⬝ᵥ u) ^ 2 := by
    rw [Fintype.not_linearIndependent_iff] at hdep
    obtain ⟨g, hgsum, j, hj⟩ := hdep
    simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at hgsum
    fin_cases j
    · change g 0 ≠ 0 at hj
      refine ⟨-(g 1 / g 0), w₂, fun u => ?_⟩
      have hw1 : w₁ = -(g 1 / g 0) • w₂ := by
        have h1 : g 0 • w₁ = -(g 1 • w₂) := eq_neg_of_add_eq_zero_left hgsum
        calc w₁ = (g 0)⁻¹ • (g 0 • w₁) := by rw [inv_smul_smul₀ hj]
          _ = -(g 1 / g 0) • w₂ := by rw [h1, smul_neg, smul_smul, div_eq_inv_mul, neg_smul]
      rw [hw1, smul_dotProduct, smul_eq_mul]; ring
    · change g 1 ≠ 0 at hj
      refine ⟨-(g 0 / g 1), w₁, fun u => ?_⟩
      have hw2 : w₂ = -(g 0 / g 1) • w₁ := by
        have h1 : g 1 • w₂ = -(g 0 • w₁) := eq_neg_of_add_eq_zero_right hgsum
        calc w₂ = (g 1)⁻¹ • (g 1 • w₂) := by rw [inv_smul_smul₀ hj]
          _ = -(g 0 / g 1) • w₁ := by rw [h1, smul_neg, smul_smul, div_eq_inv_mul, neg_smul]
      rw [hw2, smul_dotProduct, smul_eq_mul]; ring
  obtain ⟨γ, w, hγw⟩ := hprop
  let V : Matrix (Fin 4) (Fin 4) ℝ := γ • Matrix.vecMulVec w w
  have hVsym : V.IsSymm := by
    change (γ • Matrix.vecMulVec w w)ᵀ = γ • Matrix.vecMulVec w w
    ext i j; simp [Matrix.vecMulVec_apply, mul_comm]
  have hHV : H = V := symm_eq_of_quad_eq H V hH hVsym fun u => by
    rw [hquad u, hγw u]
    simp [V, Matrix.mulVec, dotProduct, Matrix.vecMulVec_apply, Fin.sum_univ_four]; ring
  rw [hHV]
  refine rank_le_one_of_col_span V w fun u => ⟨γ * (w ⬝ᵥ u), ?_⟩
  ext i; simp [V, Matrix.mulVec, dotProduct, Matrix.vecMulVec_apply, Fin.sum_univ_four]; ring

/-- Lemma R-linear (R61 §4.2): a rank-three linear cokernel map for a
nondegenerate quadric with a PSD quadratic cofactor of rank at least two
forces a nonzero slice of rank at most one. -/
theorem lemma_R_linear_rankOne_slice
    (T : Tensor3 ℝ 4 4 4) (Λ Q H : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (hQdet : Q.det ≠ 0)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : 2 ≤ H.rank)
    (hτ : τ ≠ 0) (hΛ : Λ.rank = 3)
    (hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) :
    ∃ x₀ : Fin 4 → ℝ, x₀ ≠ 0 ∧ leafMatrix T x₀ ≠ 0 ∧ (leafMatrix T x₀).rank ≤ 1 := by
  obtain ⟨L, S, hLdet, hSdet, hLS⟩ := rank_three_normal_form Λ hΛ
  obtain ⟨R, hRdet, hτR⟩ := col0_basis_of_ne_zero τ hτ
  let Q' := Sᵀ * Q * S; let H' := Sᵀ * H * S; let c := L.det * R.det
  have hc0 : c ≠ 0 := mul_ne_zero hLdet hRdet
  have hQ'det : Q'.det ≠ 0 := by simp [Q', Matrix.det_mul, Matrix.det_transpose, hSdet, hQdet]
  have hQ'0 : Q' ≠ 0 := fun h0 => hQ'det (by rw [h0, Matrix.det_zero])
  have hH'psd (u : Fin 4 → ℝ) : 0 ≤ u ⬝ᵥ (H' *ᵥ u) := by rw [congr_quad H S u]; exact hHpsd _
  have hH'rank : 2 ≤ H'.rank := by
    rw [rank_congr_of_det_ne_zero H Sᵀ S (by rw [Matrix.det_transpose]; exact hSdet) hSdet]
    exact hHrank
  let M : (Fin 4 → ℝ) → Matrix (Fin 4) (Fin 4) ℝ := fun u => L * leafMatrix T (S *ᵥ u) * R
  let U : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ := fun i => M (Pi.single i 1)
  have hM_lin (u : Fin 4 → ℝ) : M u = ∑ i : Fin 4, u i • U i := leafMatrix_linear_congr T L S R u
  have hM_cok (u : Fin 4 → ℝ) :
      (Matrix.diagonal ![1, 1, 1, 0] *ᵥ u) ᵥ* M u = (u ⬝ᵥ (Q' *ᵥ u)) • Pi.single 0 1 := by
    change (Matrix.diagonal ![1, 1, 1, 0] *ᵥ u) ᵥ* (L * leafMatrix T (S *ᵥ u) * R) = _
    rw [← Matrix.vecMul_vecMul, ← Matrix.vecMul_vecMul, hLS u, hcok (S *ᵥ u),
      Matrix.smul_vecMul, hτR, congr_quad Q S u]
  have hM_det (u : Fin 4 → ℝ) : (M u).det = (u ⬝ᵥ (Q' *ᵥ u)) * (c * (u ⬝ᵥ (H' *ᵥ u))) := by
    change (L * leafMatrix T (S *ᵥ u) * R).det = _
    rw [Matrix.det_mul, Matrix.det_mul, hdet, congr_quad Q S u, congr_quad H S u]; ring
  have hdiag_vec4 (h : Fin 3 → ℝ) (t : ℝ) :
      Matrix.diagonal ![1, 1, 1, 0] *ᵥ vec4 h t = vec4 h 0 := by
    ext i; fin_cases i <;> simp [vec4, Matrix.mulVec_diagonal]
  have hU3_top (r j : Fin 3) : U 3 r.castSucc j.succ = 0 := by
    let e : Fin 3 → ℝ := Pi.single r 1
    have hc (t : ℝ) : (vec4 e 0 ᵥ* M (vec4 e t)) j.succ = 0 := by
      have h0 := congrFun (hM_cok (vec4 e t)) j.succ; rw [hdiag_vec4] at h0
      simpa [Pi.single_eq_of_ne (Fin.succ_ne_zero j)] using h0
    have hev (t : ℝ) : (vec4 e 0 ᵥ* M (vec4 e t)) j.succ =
        U r.castSucc r.castSucc j.succ + t * U 3 r.castSucc j.succ := by
      rw [hM_lin]
      fin_cases r <;> simp [e, vec4, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
    have h0 := hc 0; have h1 := hc 1; rw [hev] at h0 h1; linarith
  have hU_skew (j a b : Fin 3) :
      U b.castSucc a.castSucc j.succ + U a.castSucc b.castSucc j.succ = 0 := by
    have hq (h : Fin 3 → ℝ) :
        ∑ a : Fin 3, ∑ b : Fin 3, h a * (h b * U b.castSucc a.castSucc j.succ) = 0 := by
      have h0 := congrFun (hM_cok (vec4 h 0)) j.succ; rw [hdiag_vec4] at h0
      simp only [Pi.smul_apply, smul_eq_mul, Pi.single_eq_of_ne (Fin.succ_ne_zero j), mul_zero] at h0
      rw [hM_lin] at h0
      simp only [Matrix.vecMul, dotProduct, Fin.sum_univ_four, vec4, Matrix.sum_apply,
        Matrix.smul_apply, smul_eq_mul] at h0
      simpa [Fin.sum_univ_three, mul_add, add_mul, mul_assoc, mul_left_comm, mul_comm] using h0
    have h_ab := hq (Pi.single a 1 + Pi.single b 1)
    have h_a := hq (Pi.single a 1); have h_b := hq (Pi.single b 1)
    fin_cases a <;> fin_cases b <;>
      simp [Fin.sum_univ_three, Pi.single_apply] at h_ab h_a h_b ⊢ <;> linarith
  let B : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun r j =>
    match r with
    | ⟨0, _⟩ => U 2 1 j.succ
    | ⟨1, _⟩ => U 0 2 j.succ
    | ⟨2, _⟩ => U 1 0 j.succ
  let C : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun j a => U a.castSucc 3 j.succ
  let d : Fin 3 → ℝ := fun j => U 3 3 j.succ
  have htop_eq (h : Fin 3 → ℝ) (t : ℝ) (r j : Fin 3) :
      M (vec4 h t) r.castSucc j.succ = (rCrossMat h * B) r j := by
    have hc2 : (2 : Fin 3).castSucc = (2 : Fin 4) := rfl
    have h00 := hU_skew j 0 0; have h11 := hU_skew j 1 1; have h22 := hU_skew j 2 2
    have h01 := hU_skew j 0 1; have h02 := hU_skew j 0 2; have h12 := hU_skew j 1 2
    have ht0 := hU3_top 0 j; have ht1 := hU3_top 1 j; have ht2 := hU3_top 2 j
    rw [hM_lin, Matrix.mul_apply]
    fin_cases r <;> dsimp <;>
      simp only [rCrossMat, B, Fin.sum_univ_three, Fin.sum_univ_four, vec4, Matrix.sum_apply,
        Matrix.smul_apply, smul_eq_mul, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        Fin.castSucc_zero, Fin.castSucc_one, hc2]
        at h00 h11 h22 h01 h02 h12 ht0 ht1 ht2 ⊢
    · linear_combination h 0 * (h00 / 2) + h 2 * h02 + t * ht0
    · linear_combination h 1 * (h11 / 2) + h 0 * h01 + t * ht1
    · linear_combination h 2 * (h22 / 2) + h 1 * h12 + t * ht2
  have hbot_eq (h : Fin 3 → ℝ) (t : ℝ) (j : Fin 3) :
      M (vec4 h t) 3 j.succ = (C *ᵥ h + t • d) j := by
    rw [hM_lin]
    simp [C, d, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Fin.sum_univ_four, vec4]; ring
  have hM_block (h : Fin 3 → ℝ) (t : ℝ) :
      M (vec4 h t) = rLinearBlock
        (fun r => M (vec4 h t) r.castSucc 0) (M (vec4 h t) 3 0) h B (C *ᵥ h + t • d) := by
    ext i k
    fin_cases k
    · fin_cases i <;> rfl
    · fin_cases i
      · exact htop_eq h t 0 0
      · exact htop_eq h t 1 0
      · exact htop_eq h t 2 0
      · exact hbot_eq h t 0
    · fin_cases i
      · exact htop_eq h t 0 1
      · exact htop_eq h t 1 1
      · exact htop_eq h t 2 1
      · exact hbot_eq h t 1
    · fin_cases i
      · exact htop_eq h t 0 2
      · exact htop_eq h t 1 2
      · exact htop_eq h t 2 2
      · exact hbot_eq h t 2
  have hhp (h : Fin 3 → ℝ) (t : ℝ) :
      h ⬝ᵥ (fun r => M (vec4 h t) r.castSucc 0) = vec4 h t ⬝ᵥ (Q' *ᵥ vec4 h t) := by
    have h0 := congrFun (hM_cok (vec4 h t)) 0; rw [hdiag_vec4] at h0
    simpa [Matrix.vecMul, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three, vec4] using h0
  let head3 : (Fin 4 → ℝ) → (Fin 3 → ℝ) := fun u i => u i.castSucc
  have hvec4_eq (u : Fin 4 → ℝ) : vec4 (head3 u) (u 3) = u := by ext i; fin_cases i <;> rfl
  have hΦ_eq : ∀ u : Fin 4 → ℝ,
      c * (u ⬝ᵥ (H' *ᵥ u)) - (C *ᵥ head3 u + u 3 • d) ⬝ᵥ (B.adjugate *ᵥ head3 u) = 0 := by
    apply eq_zero_of_quad_mul_eq_zero Q' (congr_isSymm hQ S) hQ'0
    · intro x v
      simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_four, Fin.sum_univ_three,
        Pi.add_apply, Pi.smul_apply, smul_eq_mul, head3]
      fun_prop
    · intro u
      have h1 := hM_det u
      have h2 : (M u).det =
          (u ⬝ᵥ (Q' *ᵥ u)) * ((C *ᵥ head3 u + u 3 • d) ⬝ᵥ (B.adjugate *ᵥ head3 u)) := by
        conv_lhs => rw [← hvec4_eq u, hM_block, rLinearBlock_det, hhp, hvec4_eq u]
      linear_combination h2 - h1
  have hΦ_val (h : Fin 3 → ℝ) (t : ℝ) :
      vec4 h t ⬝ᵥ (H' *ᵥ vec4 h t) = c⁻¹ * ((C *ᵥ h + t • d) ⬝ᵥ (B.adjugate *ᵥ h)) := by
    have h0 := hΦ_eq (vec4 h t)
    have hh : head3 (vec4 h t) = h := by ext i; fin_cases i <;> rfl
    rw [hh] at h0
    change c * (vec4 h t ⬝ᵥ (H' *ᵥ vec4 h t)) - (C *ᵥ h + t • d) ⬝ᵥ (B.adjugate *ᵥ h) = 0 at h0
    field_simp [hc0]; linear_combination h0
  have hd_adj (h : Fin 3 → ℝ) : d ⬝ᵥ (B.adjugate *ᵥ h) = 0 := by
    set α := c⁻¹ * ((C *ᵥ h) ⬝ᵥ (B.adjugate *ᵥ h))
    set β := c⁻¹ * (d ⬝ᵥ (B.adjugate *ᵥ h))
    have hnonneg (t : ℝ) : 0 ≤ α + t * β := by
      have hp := hH'psd (vec4 h t)
      rw [hΦ_val h t, add_dotProduct, smul_dotProduct, smul_eq_mul] at hp; linarith
    have hβ0 : β = 0 := by
      by_contra hβ
      have hneg := hnonneg (-(α + 1) / β)
      have hsimp : α + -(α + 1) / β * β = -1 := by field_simp [hβ]; ring
      rw [hsimp] at hneg; linarith
    exact (mul_eq_zero.mp hβ0).resolve_left (inv_ne_zero hc0)
  have hBdet : B.det ≠ 0 := fun hB0 => by
    obtain ⟨r, hr_ne, hBr⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hB0
    have hBt0 : Bᵀ.det = 0 := by rw [Matrix.det_transpose]; exact hB0
    obtain ⟨l, hl_ne, hBtl⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hBt0
    obtain ⟨γ, hBadj⟩ := adjugate3_factor B r l hr_ne hl_ne hBr (by rw [← Matrix.mulVec_transpose]; exact hBtl)
    let w₁ := vec4 ((c⁻¹ * γ) • (Cᵀ *ᵥ r)) 0; let w₂ := vec4 l 0
    have hquad (u : Fin 4 → ℝ) : u ⬝ᵥ (H' *ᵥ u) = (w₁ ⬝ᵥ u) * (w₂ ⬝ᵥ u) := by
      rw [← hvec4_eq u, hΦ_val, add_dotProduct, smul_dotProduct, smul_eq_mul,
        hd_adj, mul_zero, add_zero, hBadj, Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul]
      simp [w₁, w₂, vec4, head3, Matrix.mulVec, dotProduct, Matrix.vecMulVec_apply,
        Fin.sum_univ_four, Fin.sum_univ_three]; ring
    have hle1 := rank_le_one_of_psd_mul_linear H' (congr_isSymm hH S) w₁ w₂ hquad hH'psd
    omega
  have hd0 : d = 0 := by
    have h1 := hd_adj (B *ᵥ d)
    rw [Matrix.mulVec_mulVec, Matrix.adjugate_mul, Matrix.smul_mulVec,
      Matrix.one_mulVec, dotProduct_smul, smul_eq_mul] at h1
    exact dotProduct_self_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left hBdet)
  let u₀ : Fin 4 → ℝ := vec4 0 1
  have hu₀_ne : u₀ ≠ 0 := fun h0 => by have h3 := congrFun h0 3; simp [u₀, vec4] at h3
  have hM_u₀_col (i k : Fin 4) (hk : k ≠ 0) : M u₀ i k = 0 := by
    rw [show u₀ = vec4 0 1 from rfl, hM_block]
    have hcz : rCrossMat 0 = 0 := by
      ext a b; fin_cases a <;> fin_cases b <;> simp [rCrossMat]
    fin_cases k
    · exact absurd rfl hk
    all_goals fin_cases i <;> simp [rLinearBlock, hcz, hd0]
  have hM_u₀_rank : (M u₀).rank ≤ 1 :=
    rank_le_one_of_col_span (M u₀) (fun i => M u₀ i 0) fun v => ⟨v 0, by
      ext i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four,
        hM_u₀_col i 1 (by decide), hM_u₀_col i 2 (by decide), hM_u₀_col i 3 (by decide), mul_comm]⟩
  have hQ'33 : Q' 3 3 = 0 := by
    have h0 := hhp 0 1; simp [vec4, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at h0; exact h0.symm
  have hQ'u₀_ne : Q' *ᵥ u₀ ≠ 0 := fun h0 =>
    hQ'det (Matrix.exists_mulVec_eq_zero_iff.mp ⟨u₀, hu₀_ne, h0⟩)
  obtain ⟨r, hr⟩ : ∃ r : Fin 3, Q' r.castSucc 3 ≠ 0 := by
    by_contra hall; push Not at hall; apply hQ'u₀_ne; ext i
    fin_cases i
    · simpa [u₀, vec4, Matrix.mulVec, dotProduct, Fin.sum_univ_four] using hall 0
    · simpa [u₀, vec4, Matrix.mulVec, dotProduct, Fin.sum_univ_four] using hall 1
    · simpa [u₀, vec4, Matrix.mulVec, dotProduct, Fin.sum_univ_four] using hall 2
    · simpa [u₀, vec4, Matrix.mulVec, dotProduct, Fin.sum_univ_four] using hQ'33
  have hM_u₀_ne : M u₀ ≠ 0 := by
    let e : Fin 3 → ℝ := Pi.single r 1
    have h0 := hhp e 0; have h1 := hhp e 1
    have hlhs (t : ℝ) : e ⬝ᵥ (fun a => M (vec4 e t) a.castSucc 0) =
        U r.castSucc r.castSucc 0 + t * U 3 r.castSucc 0 := by
      rw [hM_lin]
      fin_cases r <;> simp [e, vec4, dotProduct, Fin.sum_univ_three, Fin.sum_univ_four]
    have hrhs (t : ℝ) : vec4 e t ⬝ᵥ (Q' *ᵥ vec4 e t) =
        Q' r.castSucc r.castSucc + 2 * t * Q' r.castSucc 3 := by
      have hvec : vec4 e t = Pi.single r.castSucc 1 + t • Pi.single 3 1 := by
        ext i; fin_cases r <;> fin_cases i <;> simp [e, vec4]
      have hsym : Q' 3 r.castSucc = Q' r.castSucc 3 := by
        simpa using congrFun (congrFun (congr_isSymm hQ S).eq r.castSucc) 3
      rw [hvec]
      simp [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
        dotProduct_smul, smul_dotProduct, Matrix.mulVec_single, hQ'33, hsym]; ring
    rw [hlhs, hrhs] at h0 h1
    have hU3r : U 3 r.castSucc 0 = 2 * Q' r.castSucc 3 := by linarith
    have hMu₀r : M u₀ r.castSucc 0 = U 3 r.castSucc 0 := by
      have hu0_eq : u₀ = Pi.single 3 1 := by ext i; fin_cases i <;> rfl
      rw [hu0_eq]
    intro hzero
    have he := congrFun (congrFun hzero r.castSucc) 0
    rw [hMu₀r, hU3r, Matrix.zero_apply] at he; exact hr (by linarith)
  refine ⟨S *ᵥ u₀, fun h0 => hSdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨u₀, hu₀_ne, h0⟩),
    fun h0 => hM_u₀_ne (by simp [M, h0]), ?_⟩
  rw [← rank_congr_of_det_ne_zero (leafMatrix T (S *ᵥ u₀)) L R hLdet hRdet]
  exact hM_u₀_rank

/-- Corollary of Lemma R-linear: a rank-three linear cokernel map with
nondegenerate `Q` and PSD `H` of rank at least two gives `HasRankLe T 8`. -/
theorem lemma_R_linear_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Λ Q H : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (hQdet : Q.det ≠ 0)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : 2 ≤ H.rank)
    (hτ : τ ≠ 0) (hΛ : Λ.rank = 3)
    (hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) :
    HasRankLe T 8 := by
  obtain ⟨x₀, _, hn, hr⟩ :=
    lemma_R_linear_rankOne_slice T Λ Q H τ hdet hQ hQdet hH hHpsd hHrank hτ hΛ hcok
  exact leaf_nonzero_rankOne_slice_hasRankLe T x₀ hn hr

/-! ### §4.4 Theorem R1-3: combined rank-three cofactor closure -/

/-- Theorem R1-3 (R61 §4.4): whenever `det M(x) = q(x) Φ(x)` with `Q`
symmetric nondegenerate, `H` symmetric PSD of rank `3`, and a nontrivial
linear cokernel map `Λ` of rank at least two, the tensor has real rank at most
eight. -/
theorem theorem_R1_rankThree_cofactor_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (hQdet : Q.det ≠ 0)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : H.rank = 3)
    (hcok_ex : ∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ 2 ≤ Λ.rank ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) :
    HasRankLe T 8 := by
  obtain ⟨Λ, τ, hτ, hΛge, hcok⟩ := hcok_ex
  have hΛle : Λ.rank ≤ 4 := by simpa using Λ.rank_le_card_height
  have hcases : Λ.rank = 2 ∨ Λ.rank = 3 ∨ Λ.rank = 4 := by omega
  rcases hcases with h2 | h3 | h4
  · exact lemma_R_rankTwo_zeroCorner T Λ τ (fun x => x ⬝ᵥ (Q *ᵥ x)) h2 hcok
  · exact lemma_R_linear_hasRankLe_eight T Λ Q H τ hdet hQ hQdet hH hHpsd (by omega) hτ h3 hcok
  · have hQ0 : Q ≠ 0 := by rintro rfl; simp at hQdet
    exact absurd hHrank (lemma_R_skew_rankPhi_ne_three T Λ Q H τ hdet hQ hQ0 hH hHpsd hτ
      (det_ne_zero_of_rank_eq_four Λ h4) hcok)

end Maxrank444.Real
