module

public import Maxrank444.Real.LeafRLinearAndSkewExclusion
public import Maxrank444.Real.LeafRRankTwoSkewNetClosure
public import Maxrank444.Real.NonSymmetricConeVBRank8
import Maxrank444.Real.ConeRowAndQuadricToolsRank8
import Maxrank444.Real.ZeroCornerAndQuatExt
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Tactic

/-!
# R62 §§5–6: R2 (`rank Φ = 3`) and R3 Cone (`rank Φ = 4, 3, 2`) Closures

Formalization of audited Astra R62 §§5–6 (`REPORT.md` §§5–6) and Fable Audit #84
Target 2 (`FABLE_AUDIT84_R62.md`):

1. **R2 `Lemma 5.1` (`r2_lemma51_r43_hypothesis`, `r2_lemma51_of_det_ne_zero`):**
   A smooth zero `p` of `q` with `rank(leafMatrix T p) = 2` (and `H` PSD) satisfies
   the exact R43 Lemma 1.1 / Theorem 1 hypothesis on `V` or `Vᵀ`.
2. **R2 `rank Φ = 3` (`r2_bidegree_parity_table`, `r2_ruling_constant_kernel_hasRankLe_eight`,
   `r2_rankThree_cofactor_cases_hasRankLe_eight`):**
   Exhaustive parity table, unconditional R47 Proposition R via
   `rank_le_eight_of_infinite_rankLeTwo_locus_unconditional`, and closure of all five
   R62 §§5.2–5.3 cases at `HasRankLe T 8`.
3. **R3 Cone — Rank-2 vertex (`§6.1`, eq. `(6.2)`):**
   Exact block expansion (`r3_rankTwoVertex_det_expansion`), sign-corrected cone block
   (`r3_coneBlock_det_and_symmetrization`), hyperplane-to-symmetric normal chart reduction
   to R43 Theorem 2 (`r3_rankTwoVertex_hyperplane_to_symmetric`), and zero-corner closure.
4. **R3 Cone — Rank-3 vertex (`§§6.2–6.3`, eqs. `(6.3)`–`(6.4)` & Fable Audit #84 repair):**
   Exact expansion `(6.3)` (`r3_rankThreeVertex_det_expansion`, `r3_rankThreeVertex_corner_zero`),
   degenerate-`Q` Lemma R-linear (`lemma_R_linear_degenerateQ_hasRankLe_eight`),
   `rank Φ = 3` closure (`r3_rankThree_cofactor_hasRankLe_eight` + `(C3.3)/(C3.5)` exclusion
   `r3_rankThree_phiZero_excludes_C33_C35_hasRankLe_eight`), `rank Φ = 4` quaternion cone
   closure (`r3_rankFour_cofactor_cases_hasRankLe_eight`), and `rank Φ = 2` closure/repair
   (`r3_rankTwo_cofactor_closure_and_repair`).
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real

open Matrix
open scoped BigOperators

set_option autoImplicit false

/-! ### Private linear-algebra helpers -/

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

private theorem symm_eq_of_quad_eq {n : ℕ} (A B : Matrix (Fin n) (Fin n) ℝ)
    (hA : A.IsSymm) (hB : B.IsSymm) (h : ∀ x, x ⬝ᵥ (A *ᵥ x) = x ⬝ᵥ (B *ᵥ x)) : A = B := by
  have hbil (x y : Fin n → ℝ) : x ⬝ᵥ (A *ᵥ y) = x ⬝ᵥ (B *ᵥ y) := by
    have hxy := h (x + y)
    have hAs : y ⬝ᵥ (A *ᵥ x) = x ⬝ᵥ (A *ᵥ y) := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hA.eq, dotProduct_comm]
    have hBs : y ⬝ᵥ (B *ᵥ x) = x ⬝ᵥ (B *ᵥ y) := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hB.eq, dotProduct_comm]
    simp only [Matrix.mulVec_add, dotProduct_add, add_dotProduct] at hxy; linarith [h x, h y]
  ext i j; simpa [Matrix.mulVec_single, dotProduct_single] using hbil (Pi.single i 1) (Pi.single j 1)

private theorem congr_quad {n : ℕ} (A S : Matrix (Fin n) (Fin n) ℝ) (y : Fin n → ℝ) :
    y ⬝ᵥ ((Sᵀ * A * S) *ᵥ y) = (S *ᵥ y) ⬝ᵥ (A *ᵥ (S *ᵥ y)) := by
  rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
    Matrix.vecMul_transpose, Matrix.mulVec_mulVec]

private theorem congr_isSymm {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ}
    (hA : A.IsSymm) (S : Matrix (Fin n) (Fin n) ℝ) : (Sᵀ * A * S).IsSymm := by
  change (Sᵀ * A * S)ᵀ = Sᵀ * A * S; simp [Matrix.transpose_mul, hA.eq, Matrix.mul_assoc]

private theorem psd_mulVec_eq_zero_of_dot_eq_zero {n : ℕ}
    (H : Matrix (Fin n) (Fin n) ℝ) (hH : H.IsSymm)
    (hpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) {x : Fin n → ℝ} (hx : x ⬝ᵥ (H *ᵥ x) = 0) : H *ᵥ x = 0 := by
  have hdot (y : Fin n → ℝ) : y ⬝ᵥ (H *ᵥ x) = 0 := by
    set a := y ⬝ᵥ (H *ᵥ x); set b := y ⬝ᵥ (H *ᵥ y)
    have hb : 0 ≤ b := hpsd y
    have hxy : x ⬝ᵥ (H *ᵥ y) = a := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hH.eq, dotProduct_comm]
    have hlin (t : ℝ) : 0 ≤ 2 * a * t + b * t ^ 2 := by
      have h0 := hpsd (x + t • y)
      simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
        dotProduct_smul, smul_dotProduct, smul_eq_mul, hx, hxy] at h0; linarith
    by_contra ha
    have hpos : 0 < b + 1 := by linarith
    have hmul := mul_nonneg (sq_nonneg (b + 1)) (hlin (-a / (b + 1)))
    have hsimp : (b + 1) ^ 2 * (2 * a * (-a / (b + 1)) + b * (-a / (b + 1)) ^ 2) =
        -(a ^ 2 * (b + 2)) := by field_simp [ne_of_gt hpos]; ring
    rw [hsimp] at hmul; nlinarith [sq_pos_of_ne_zero ha]
  ext i; simpa [dotProduct_single] using hdot (Pi.single i 1)

private theorem eq_zero_of_quad_mul_eq_zero
    (Q : Matrix (Fin 4) (Fin 4) ℝ) (hQ : Q.IsSymm) (hQ0 : Q ≠ 0) (f : (Fin 4 → ℝ) → ℝ)
    (hf : ∀ x v, Continuous (fun t : ℝ => f (x + t • v)))
    (hmul : ∀ x, (x ⬝ᵥ (Q *ᵥ x)) * f x = 0) : ∀ x, f x = 0 := by
  obtain ⟨v, hv⟩ : ∃ v : Fin 4 → ℝ, v ⬝ᵥ (Q *ᵥ v) ≠ 0 := by
    by_contra h; push Not at h
    exact hQ0 (symm_eq_of_quad_eq Q 0 hQ Matrix.isSymm_zero (fun x => by simp [h x]))
  intro x; by_contra hfx
  obtain ⟨ε, hε, hδ⟩ := Metric.continuousAt_iff.mp (hf x v).continuousAt (|f x| / 2) (by positivity)
  set r := ε / 4 with hr_def
  have hr_pos : 0 < r := by positivity
  let q := fun t : ℝ => (x + t • v) ⬝ᵥ (Q *ᵥ (x + t • v))
  have hq_exp (t : ℝ) :
      q t = (v ⬝ᵥ (Q *ᵥ v)) * t ^ 2 + 2 * (x ⬝ᵥ (Q *ᵥ v)) * t + x ⬝ᵥ (Q *ᵥ x) := by
    have hsym : v ⬝ᵥ (Q *ᵥ x) = x ⬝ᵥ (Q *ᵥ v) := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hQ.eq, dotProduct_comm]
    simp only [q, Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
      dotProduct_smul, smul_dotProduct, smul_eq_mul, hsym]; ring
  have hdiff_ne : q r - 2 * q (2 * r) + q (3 * r) ≠ 0 := by
    rw [show q r - 2 * q (2 * r) + q (3 * r) = 2 * (v ⬝ᵥ (Q *ᵥ v)) * r ^ 2 by
      rw [hq_exp, hq_exp, hq_exp]; ring]
    exact mul_ne_zero (mul_ne_zero two_ne_zero hv) (pow_ne_zero 2 (ne_of_gt hr_pos))
  obtain ⟨t, ht_mem, hqt⟩ : ∃ t ∈ ({r, 2 * r, 3 * r} : Set ℝ), q t ≠ 0 := by
    by_contra h; push Not at h
    exact hdiff_ne (by linarith [h r (by simp), h (2 * r) (by simp), h (3 * r) (by simp)])
  have hft : f (x + t • v) = 0 := (mul_eq_zero.mp (hmul (x + t • v))).resolve_left hqt
  have ht_dist : dist t 0 < ε := by
    rw [Real.dist_eq, sub_zero]
    rcases ht_mem with rfl | rfl | rfl <;> rw [abs_of_pos (by linarith)] <;> linarith
  have hnear := hδ ht_dist
  simp only [zero_smul, add_zero, hft, Real.dist_eq, zero_sub, abs_neg] at hnear
  linarith [abs_pos.mpr hfx]

private theorem finrank_ker_eq_of_rank (A : Matrix (Fin 4) (Fin 4) ℝ) (k : ℕ) (h : A.rank = k) :
    Module.finrank ℝ (LinearMap.ker A.mulVecLin) = 4 - k := by
  have he := A.mulVecLin.finrank_range_add_finrank_ker
  change A.rank + _ = _ at he; simp only [h, Module.finrank_pi, Fintype.card_fin] at he; omega

private theorem det_ne_zero_of_rank_eq_four (A : Matrix (Fin 4) (Fin 4) ℝ) (h : A.rank = 4) :
    A.det ≠ 0 := fun h0 => by
  obtain ⟨v, hv, hAv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
  have hbot : LinearMap.ker A.mulVecLin = ⊥ :=
    Submodule.finrank_eq_zero.mp (by rw [finrank_ker_eq_of_rank A 4 h])
  have hvmem : v ∈ LinearMap.ker A.mulVecLin := hAv
  rw [hbot, Submodule.mem_bot] at hvmem; exact hv hvmem

private theorem rank_congr_of_det_ne_zero {n : ℕ} (A L R : Matrix (Fin n) (Fin n) ℝ)
    (hL : L.det ≠ 0) (hR : R.det ≠ 0) : (L * A * R).rank = A.rank := by
  apply le_antisymm
  · exact (Matrix.rank_mul_le_left (L * A) R).trans (Matrix.rank_mul_le_right L A)
  · have hA : A = L⁻¹ * (L * A * R) * R⁻¹ := by
      rw [Matrix.mul_assoc, Matrix.mul_assoc, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hR),
        Matrix.mul_one, ← Matrix.mul_assoc, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hL),
        Matrix.one_mul]
    conv_lhs => rw [hA]
    exact (Matrix.rank_mul_le_left _ R⁻¹).trans (Matrix.rank_mul_le_right L⁻¹ _)

private theorem leafFourColumns_mulVec (a b c d v : Fin 4 → ℝ) :
    leafFourColumns a b c d *ᵥ v = v 0 • a + v 1 • b + v 2 • c + v 3 • d := by
  ext i; simp [leafFourColumns, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring

private theorem leafMatrix_linear_congr (T : Tensor3 ℝ 4 4 4) (L S R : Matrix (Fin 4) (Fin 4) ℝ)
    (u : Fin 4 → ℝ) :
    L * leafMatrix T (S *ᵥ u) * R =
      ∑ i : Fin 4, u i • (L * leafMatrix T (S *ᵥ Pi.single i 1) * R) := by
  have hu : u = ∑ i : Fin 4, u i • Pi.single i 1 := by ext j; simp [Finset.sum_apply, Pi.single_apply]
  have h1 : S *ᵥ u = ∑ i : Fin 4, u i • (S *ᵥ Pi.single i 1) := by
    conv_lhs => rw [hu]; simp only [Matrix.mulVec_sum, Matrix.mulVec_smul]
  simp only [h1, leafMatrix, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_smul,
    Finset.mul_sum, Finset.sum_mul, Matrix.mul_smul, Matrix.smul_mul]
  rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun i _ => ?_; simp [Finset.smul_sum, mul_smul]

private theorem rank_le_one_of_col_span (A : Matrix (Fin 4) (Fin 4) ℝ) (w : Fin 4 → ℝ)
    (h : ∀ u : Fin 4 → ℝ, ∃ c : ℝ, A *ᵥ u = c • w) : A.rank ≤ 1 := by
  let f : ℝ →ₗ[ℝ] (Fin 4 → ℝ) := LinearMap.smulRight (1 : ℝ →ₗ[ℝ] ℝ) w
  have hsub : LinearMap.range A.mulVecLin ≤ LinearMap.range f := by
    rintro _ ⟨u, rfl⟩; obtain ⟨c, hc⟩ := h u; exact ⟨c, by simpa [f] using hc.symm⟩
  exact (Submodule.finrank_mono hsub).trans ((LinearMap.finrank_range_le f).trans (by simp))

private theorem rank_two_normal_form (P : Matrix (Fin 4) (Fin 4) ℝ) (hP : P.rank = 2) :
    ∃ L R : Matrix (Fin 4) (Fin 4) ℝ, L.det ≠ 0 ∧ R.det ≠ 0 ∧
      L * P * R = Matrix.diagonal ![1, 1, 0, 0] := by
  classical
  let E := LinearMap.range P.mulVecLin
  let b : Module.Basis (Fin 2) ℝ E := (Module.finBasis ℝ E).reindex (finCongr hP)
  have hb_li : LinearIndependent ℝ (fun i : Fin 2 => (b i).val) :=
    b.linearIndependent.map' E.subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  choose s hs0 using fun i : Fin 2 => (b i).property
  have hs (i : Fin 2) : P *ᵥ s i = (b i).val := hs0 i
  let K := LinearMap.ker P.mulVecLin
  let k : Module.Basis (Fin 2) ℝ K :=
    (Module.finBasis ℝ K).reindex (finCongr (finrank_ker_eq_of_rank P 2 hP))
  have hk_li : LinearIndependent ℝ (fun i : Fin 2 => (k i).val) :=
    k.linearIndependent.map' K.subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  obtain ⟨w₂, hw₂⟩ := exists_linearIndependent_cons_of_lt_finrank hb_li (by simp)
  obtain ⟨w₃, hw₃⟩ := exists_linearIndependent_cons_of_lt_finrank hw₂ (by simp)
  let W := leafFourColumns (b 0).val (b 1).val w₂ w₃
  let R := leafFourColumns (s 0) (s 1) (k 0).val (k 1).val
  have hWdet : W.det ≠ 0 := fun h0 => by
    obtain ⟨v, hv_ne, hWv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    rw [leafFourColumns_mulVec] at hWv
    let f : Fin 4 → Fin 4 → ℝ := Fin.cons w₃ (Fin.cons w₂ (fun j : Fin 2 => (b j).val))
    have hf2 : f 2 = (b 0).val := rfl; have hf3 : f 3 = (b 1).val := rfl
    have hsum : ∑ i : Fin 4, (![v 3, v 2, v 0, v 1] : Fin 4 → ℝ) i • f i = 0 := by
      rw [Fin.sum_univ_four]
      ext j; have hj := congrFun hWv j
      simp only [hf2, hf3, f, Fin.cons_zero, Fin.cons_one, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons,
        Matrix.tail_cons, Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at hj ⊢
      linarith
    have hlin := Fintype.linearIndependent_iff.mp hw₃ (![v 3, v 2, v 0, v 1]) hsum
    exact hv_ne (by ext i; fin_cases i <;> [exact hlin 2; exact hlin 3; exact hlin 1; exact hlin 0])
  have hRdet : R.det ≠ 0 := fun h0 => by
    obtain ⟨v, hv_ne, hRv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    rw [leafFourColumns_mulVec] at hRv
    have hPR := congrArg (P *ᵥ ·) hRv
    have hk0 : P *ᵥ (k 0).val = 0 := (k 0).property; have hk1 : P *ᵥ (k 1).val = 0 := (k 1).property
    simp only [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_zero, hs, hk0, hk1,
      smul_zero, add_zero] at hPR
    have hlin1 := Fintype.linearIndependent_iff.mp hb_li ![v 0, v 1] (by simpa [Fin.sum_univ_two] using hPR)
    have hv0 : v 0 = 0 := hlin1 0; have hv1 : v 1 = 0 := hlin1 1
    simp only [hv0, hv1, zero_smul, zero_add] at hRv
    have hlin2 := Fintype.linearIndependent_iff.mp hk_li ![v 2, v 3] (by simpa [Fin.sum_univ_two] using hRv)
    exact hv_ne (by ext i; fin_cases i <;> [exact hv0; exact hv1; exact hlin2 0; exact hlin2 1])
  have hPR : P * R = W * Matrix.diagonal ![1, 1, 0, 0] := by
    have hcol (a : Fin 4) : (P * R) *ᵥ Pi.single a 1 = (W * Matrix.diagonal ![1, 1, 0, 0]) *ᵥ Pi.single a 1 := by
      rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec]
      fin_cases a <;> dsimp
      · rw [leafFourColumns_mulVec, leafFourColumns_mulVec]; simp [Matrix.mulVec_diagonal, hs 0]
      · rw [leafFourColumns_mulVec, leafFourColumns_mulVec]; simp [Matrix.mulVec_diagonal, hs 1]
      · rw [leafFourColumns_mulVec, leafFourColumns_mulVec]; simp [Matrix.mulVec_diagonal]; exact (k 0).property
      · rw [leafFourColumns_mulVec, leafFourColumns_mulVec]; simp [Matrix.mulVec_diagonal]; exact (k 1).property
    ext r c; simpa [Matrix.mulVec_single] using congrFun (hcol c) r
  refine ⟨W⁻¹, R, by rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hWdet, hRdet, ?_⟩
  rw [Matrix.mul_assoc, hPR, ← Matrix.mul_assoc,
    Matrix.nonsing_inv_mul W (isUnit_iff_ne_zero.mpr hWdet), Matrix.one_mul]

private theorem singular_two_ker_or_cok
    (F : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 2) (Fin 2) ℝ) (hd : ∀ x, (F x).det = 0) :
    (∃ a : Fin 2 → ℝ, a ≠ 0 ∧ ∀ x, F x *ᵥ a = 0) ∨
    (∃ b : Fin 2 → ℝ, b ≠ 0 ∧ ∀ x, (F x)ᵀ *ᵥ b = 0) := by
  classical
  by_cases hz : ∀ x, F x = 0
  · exact Or.inl ⟨![1, 0], by simp, fun x => by simp [hz x]⟩
  obtain ⟨s, hs⟩ := not_forall.mp hz
  obtain ⟨i, j, hij⟩ : ∃ i j, F s i j ≠ 0 := by by_contra! h; exact hs (by ext a b; exact h a b)
  let p := Equiv.swap (0 : Fin 2) i; let q := Equiv.swap (0 : Fin 2) j
  let G : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 2) (Fin 2) ℝ :=
    { toFun := fun x => (F x).submatrix p q
      map_add' := fun _ _ => by ext a b; simp
      map_smul' := fun _ _ => by ext a b; simp }
  have hg (x : Fin 4 → ℝ) : (G x).det = 0 := by
    change (((F x).submatrix p id).submatrix id q).det = 0
    rw [Matrix.det_permute', Matrix.det_permute, hd x, mul_zero, mul_zero]
  set A := G s 0 0; set B := G s 0 1; set C := G s 1 0; set D := G s 1 1
  have hA : A ≠ 0 := by simpa [A, G, p, q] using hij
  have hds : A * D - B * C = 0 := by simpa [Matrix.det_fin_two, A, B, C, D] using hg s
  have hr (x : Fin 4 → ℝ) : A * G x 1 1 + D * G x 0 0 - B * G x 1 0 - C * G x 0 1 = 0 := by
    have h := hg (x + s); have hx := hg x; have hs' := hg s
    simp only [map_add, Matrix.det_fin_two, Matrix.add_apply] at h hx hs'
    linear_combination h - hx - hs'
  have hp (x : Fin 4 → ℝ) : (A * G x 0 1 - B * G x 0 0) * (A * G x 1 0 - C * G x 0 0) = 0 := by
    have hx := hg x; simp only [Matrix.det_fin_two] at hx
    linear_combination -A ^ 2 * hx + A * G x 0 0 * hr x - (G x 0 0) ^ 2 * hds
  by_cases hb : ∀ x, A * G x 0 1 - B * G x 0 0 = 0
  · refine Or.inl ⟨(![-B, A] : Fin 2 → ℝ) ∘ q, fun h0 => hA (by simpa [q] using congrFun h0 (q 1)), fun x => ?_⟩
    have hGa (r : Fin 2) : (G x *ᵥ ![-B, A]) r = 0 := by
      fin_cases r <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
      · linear_combination hb x
      · apply mul_left_cancel₀ hA; change A * (-(G x 1 0 * B) + G x 1 1 * A) = A * 0
        linear_combination A * hr x - G x 0 0 * hds + C * hb x
    ext k; have hk := hGa (p k)
    fin_cases i <;> fin_cases j <;> fin_cases k <;>
      norm_num [G, p, q, Equiv.swap_apply_def, Matrix.mulVec, dotProduct, Fin.sum_univ_two,
        Function.comp_def] at hk ⊢ <;> linarith
  · obtain ⟨x₀, hx₀⟩ := not_forall.mp hb
    have hc0 : A * G x₀ 1 0 - C * G x₀ 0 0 = 0 := (mul_eq_zero.mp (hp x₀)).resolve_left hx₀
    have hc (y : Fin 4 → ℝ) : A * G y 1 0 - C * G y 0 0 = 0 := by
      have hxy := hp (x₀ + y); simp only [map_add, Matrix.add_apply] at hxy
      exact (mul_eq_zero.mp (show (A * G x₀ 0 1 - B * G x₀ 0 0) * (A * G y 1 0 - C * G y 0 0) = 0 by
        linear_combination hxy - hp y - (A * G y 0 1 - B * G y 0 0) * hc0 - hp x₀)).resolve_left hx₀
    refine Or.inr ⟨(![-C, A] : Fin 2 → ℝ) ∘ p, fun h0 => hA (by simpa [p] using congrFun h0 (p 1)), fun y => ?_⟩
    have hGb (c : Fin 2) : ((G y)ᵀ *ᵥ ![-C, A]) c = 0 := by
      fin_cases c <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
      · linear_combination hc y
      · apply mul_left_cancel₀ hA; change A * (-(G y 0 1 * C) + G y 1 1 * A) = A * 0
        linear_combination A * hr y - G y 0 0 * hds + B * hc y
    ext k; have hk := hGb (q k)
    fin_cases i <;> fin_cases j <;> fin_cases k <;>
      norm_num [G, p, q, Equiv.swap_apply_def, Matrix.mulVec, dotProduct, Fin.sum_univ_two,
        Function.comp_def] at hk ⊢ <;> linarith

private theorem totIso_finrank_le_two_of_det_ne_zero (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (hQ : Q.IsSymm) (hQdet : Q.det ≠ 0) (W : Submodule ℝ (Fin 4 → ℝ))
    (hiso : ∀ x ∈ W, x ⬝ᵥ (Q *ᵥ x) = 0) : Module.finrank ℝ W ≤ 2 := by
  by_contra hgt; push Not at hgt
  obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_finrank (show 3 ≤ Module.finrank ℝ W by omega)
  have hv_li : LinearIndependent ℝ (fun i : Fin 3 => (v i).val) :=
    hv.map' W.subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  have hbil (x y : Fin 4 → ℝ) (hx : x ∈ W) (hy : y ∈ W) : x ⬝ᵥ (Q *ᵥ y) = 0 := by
    have hxy := hiso (x + y) (W.add_mem hx hy)
    have hsym : y ⬝ᵥ (Q *ᵥ x) = x ⬝ᵥ (Q *ᵥ y) := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hQ.eq, dotProduct_comm]
    simp only [Matrix.mulVec_add, dotProduct_add, add_dotProduct, hiso x hx, hiso y hy, hsym] at hxy; linarith
  let M : Matrix (Fin 3) (Fin 4) ℝ := fun i => (v i).val
  have hMrank : M.rank = 3 := hv_li.rank_matrix
  have hkerM : Module.finrank ℝ (LinearMap.ker M.mulVecLin) = 1 := by
    have he := M.mulVecLin.finrank_range_add_finrank_ker
    change M.rank + _ = _ at he; simp only [hMrank, Module.finrank_pi, Fintype.card_fin] at he; omega
  have hq_li : LinearIndependent ℝ
      (fun i : Fin 3 => (⟨Q *ᵥ (v i).val, by ext r; exact hbil (v r).val (v i).val (v r).property (v i).property⟩ :
        LinearMap.ker M.mulVecLin)) := by
    rw [Fintype.linearIndependent_iff]; intro g hg
    apply Fintype.linearIndependent_iff.mp hv_li g
    have hsum : Q *ᵥ (∑ i : Fin 3, g i • (v i).val) = 0 := by
      simpa [Matrix.mulVec_sum, Matrix.mulVec_smul] using congrArg Subtype.val hg
    by_contra hne; exact hQdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨_, hne, hsum⟩)
  have hcard := hq_li.fintype_card_le_finrank; simp [hkerM] at hcard

private theorem totIso_finrank_le_two_of_signature210 (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (h210 : IsSignature210 Q) (W : Submodule ℝ (Fin 4 → ℝ))
    (hiso : ∀ x ∈ W, x ⬝ᵥ (Q *ᵥ x) = 0) : Module.finrank ℝ W ≤ 2 := by
  obtain ⟨P, hPdet, hPQ⟩ := h210
  have hPu : IsUnit P.det := isUnit_iff_ne_zero.mpr hPdet
  by_contra hgt; push Not at hgt
  obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_finrank (show 3 ≤ Module.finrank ℝ W by omega)
  have hv_li : LinearIndependent ℝ (fun i : Fin 3 => (v i).val) :=
    hv.map' W.subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  let u : Fin 3 → Fin 4 → ℝ := fun i => P⁻¹ *ᵥ (v i).val
  let K : Matrix (Fin 2) (Fin 3) ℝ := ![fun c => u c 2, fun c => u c 3]
  have hKker : 1 ≤ Module.finrank ℝ (LinearMap.ker K.mulVecLin) := by
    have he := K.mulVecLin.finrank_range_add_finrank_ker; have hle := K.rank_le_card_height
    change K.rank + _ = _ at he; simp only [Module.finrank_pi, Fintype.card_fin] at he hle; omega
  obtain ⟨g, hg⟩ := exists_linearIndependent_of_le_finrank hKker
  have hg_ne : (g 0).val ≠ 0 := fun h0 => hg.ne_zero 0 (Subtype.ext h0)
  let w : Fin 4 → ℝ := ∑ i : Fin 3, (g 0).val i • (v i).val
  have hw_ne : w ≠ 0 := fun h0 => hg_ne (funext (Fintype.linearIndependent_iff.mp hv_li _ h0))
  let y : Fin 4 → ℝ := P⁻¹ *ᵥ w
  have hPy : P *ᵥ y = w := by rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv P hPu, Matrix.one_mulVec]
  have hy_eq : y = ∑ i : Fin 3, (g 0).val i • u i := by simp [y, w, u, Matrix.mulVec_sum, Matrix.mulVec_smul]
  have hKg : K *ᵥ (g 0).val = 0 := (g 0).property
  have hy2 : y 2 = 0 := by
    have h0 := congrFun hKg 0
    simp only [K, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Matrix.cons_val_zero, Pi.zero_apply] at h0
    rw [hy_eq]; simp [Fin.sum_univ_three]; linarith
  have hy3 : y 3 = 0 := by
    have h1 := congrFun hKg 1
    simp only [K, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Matrix.cons_val_one,
      Matrix.cons_val_zero, Pi.zero_apply] at h1
    rw [hy_eq]; simp [Fin.sum_univ_three]; linarith
  have hq0 : y ⬝ᵥ (Matrix.diagonal (![1, 1, -1, 0] : Fin 4 → ℝ) *ᵥ y) = 0 := by
    rw [← hPQ, congr_quad Q P y, hPy]
    exact hiso w (Submodule.sum_mem W fun i _ => W.smul_mem _ (v i).property)
  have hq0' : y 0 * y 0 + y 1 * y 1 = 0 := by
    simp only [Matrix.mulVec_diagonal, dotProduct, Fin.sum_univ_four, hy2] at hq0
    norm_num at hq0; linarith
  have hy0 : y 0 = 0 := by nlinarith [sq_nonneg (y 0), sq_nonneg (y 1)]
  have hy1 : y 1 = 0 := by nlinarith [sq_nonneg (y 0), sq_nonneg (y 1)]
  have hyz : y = 0 := funext fun i => by fin_cases i <;> [exact hy0; exact hy1; exact hy2; exact hy3]
  exact hw_ne (by rw [← hPy, hyz, Matrix.mulVec_zero])

/-! ### 1. R2 Lemma 5.1 (`r2_lemma51_r43_hypothesis`) -/

private theorem det_diag2_add (s : ℝ) (M : Matrix (Fin 4) (Fin 4) ℝ) :
    ∃ c₁ c₀ : ℝ, ∀ t : ℝ,
      (t • Matrix.diagonal ![1, 1, 0, 0] + M).det =
        (M 2 2 * M 3 3 - M 2 3 * M 3 2) * t ^ 2 + c₁ * t + c₀ := by
  let _ := s
  refine ⟨((Matrix.diagonal ![1, 1, 0, 0] + M).det -
    ((-1 : ℝ) • Matrix.diagonal ![1, 1, 0, 0] + M).det) / 2, M.det, fun t => ?_⟩
  simp only [det_fin_four, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.diagonal]
  norm_num; ring

private theorem r2_lemma51_branch (T : Tensor3 ℝ 4 4 4) (p : Fin 4 → ℝ)
    (L R : Matrix (Fin 4) (Fin 4) ℝ) (hLdet : L.det ≠ 0) (hRdet : R.det ≠ 0)
    (hLPR : L * leafMatrix T p * R = Matrix.diagonal ![1, 1, 0, 0])
    (a : Fin 2 → ℝ) (ha_ne : a ≠ 0)
    (hFa : ∀ z : Fin 4 → ℝ,
      ((L * leafMatrix T z * R).submatrix (fun i : Fin 2 => i.natAdd 2)
        (fun j : Fin 2 => j.natAdd 2)) *ᵥ a = 0) :
    let V := Submodule.span ℝ (Set.range T)
    let P := leafMatrix T p
    P ∈ V ∧ ∃ k : Fin 4 → ℝ, k ≠ 0 ∧ P *ᵥ k = 0 ∧
      ∀ X ∈ V, X *ᵥ k ∈ LinearMap.range P.mulVecLin := by
  intro V P
  have hLu : IsUnit L.det := isUnit_iff_ne_zero.mpr hLdet
  let v : Fin 4 → ℝ := ![0, 0, a 0, a 1]
  have hv_ne : v ≠ 0 := fun h0 => ha_ne <| by
    ext i; fin_cases i <;> [simpa [v] using congrFun h0 2; simpa [v] using congrFun h0 3]
  let k : Fin 4 → ℝ := R *ᵥ v
  have hk_ne : k ≠ 0 := fun h0 => hRdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨v, hv_ne, h0⟩)
  have hPk : P *ᵥ k = 0 := by
    have hLPk : L *ᵥ (P *ᵥ k) = 0 := by
      rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, hLPR]
      ext i; fin_cases i <;> simp [v, Matrix.mulVec_diagonal]
    rw [← Matrix.one_mulVec (P *ᵥ k), ← Matrix.nonsing_inv_mul L hLu,
      ← Matrix.mulVec_mulVec, hLPk, Matrix.mulVec_zero]
  have hgen (idx : Fin 4) : T idx *ᵥ k ∈ LinearMap.range P.mulVecLin := by
    let y : Fin 4 → ℝ := (L * leafMatrix T (Pi.single idx 1) * R) *ᵥ v
    have hy2 : y 2 = 0 := by
      simpa [y, v, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two] using
        congrFun (hFa (Pi.single idx 1)) 0
    have hy3 : y 3 = 0 := by
      simpa [y, v, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two] using
        congrFun (hFa (Pi.single idx 1)) 1
    refine ⟨R *ᵥ y, ?_⟩
    change P *ᵥ (R *ᵥ y) = T idx *ᵥ k
    have hL_eq : L *ᵥ (P *ᵥ (R *ᵥ y)) = L *ᵥ (T idx *ᵥ k) := by
      rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, hLPR]
      have h1 : Matrix.diagonal (![1, 1, 0, 0] : Fin 4 → ℝ) *ᵥ y = y := by
        ext i; fin_cases i <;> simp [Matrix.mulVec_diagonal, hy2, hy3]
      rw [h1]; have hT : leafMatrix T (Pi.single idx 1) = T idx := by simp [leafMatrix]
      simp [y, hT, k, Matrix.mulVec_mulVec, Matrix.mul_assoc]
    calc P *ᵥ (R *ᵥ y) = (L⁻¹ * L) *ᵥ (P *ᵥ (R *ᵥ y)) := by
          rw [Matrix.nonsing_inv_mul L hLu, Matrix.one_mulVec]
      _ = L⁻¹ *ᵥ (L *ᵥ (P *ᵥ (R *ᵥ y))) := (Matrix.mulVec_mulVec _ _ _).symm
      _ = L⁻¹ *ᵥ (L *ᵥ (T idx *ᵥ k)) := by rw [hL_eq]
      _ = (L⁻¹ * L) *ᵥ (T idx *ᵥ k) := Matrix.mulVec_mulVec _ _ _
      _ = T idx *ᵥ k := by rw [Matrix.nonsing_inv_mul L hLu, Matrix.one_mulVec]
  exact ⟨Submodule.sum_mem V fun i _ => Submodule.smul_mem V _ (Submodule.subset_span ⟨i, rfl⟩),
    k, hk_ne, hPk, fun X hX =>
      Submodule.span_induction (by rintro _ ⟨idx, rfl⟩; exact hgen idx) (by simp)
        (fun _ _ _ _ h1 h2 => by rw [Matrix.add_mulVec]; exact Submodule.add_mem _ h1 h2)
        (fun s _ _ h1 => by rw [Matrix.smul_mulVec]; exact Submodule.smul_mem _ s h1) hX⟩

/-- **R62 §5.1 Lemma 5.1:**
If `det(leafMatrix T x) = (x ⬝ᵥ Q *ᵥ x) * (x ⬝ᵥ H *ᵥ x)` with symmetric `Q, H`,
`H` PSD, and `p` a smooth zero of `q` (`p ⬝ᵥ Q *ᵥ p = 0`, `Q *ᵥ p ≠ 0`) with
`rank(leafMatrix T p) = 2`, then `V = span(range T)` (or `Vᵀ`) contains `P = leafMatrix T p`
of rank `2` and a nonzero kernel vector `k` satisfying `P *ᵥ k = 0` and
`∀ X ∈ V, X *ᵥ k ∈ range P.mulVecLin` (the exact R43 Lemma 1.1 / Theorem 1 hypothesis). -/
theorem r2_lemma51_r43_hypothesis
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ) (p : Fin 4 → ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (hQp : p ⬝ᵥ (Q *ᵥ p) = 0) (hQp_smooth : Q *ᵥ p ≠ 0)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x))
    (hrank : (leafMatrix T p).rank = 2) :
    let V : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ) := Submodule.span ℝ (Set.range T)
    let VT : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ) :=
      Submodule.span ℝ (Set.range (fun k => (T k)ᵀ))
    let P := leafMatrix T p
    (P ∈ V ∧ P.rank = 2 ∧
      ∃ k : Fin 4 → ℝ, k ≠ 0 ∧ P *ᵥ k = 0 ∧
        ∀ X ∈ V, X *ᵥ k ∈ LinearMap.range P.mulVecLin) ∨
    (Pᵀ ∈ VT ∧ Pᵀ.rank = 2 ∧
      ∃ l : Fin 4 → ℝ, l ≠ 0 ∧ Pᵀ *ᵥ l = 0 ∧
        ∀ X ∈ VT, X *ᵥ l ∈ LinearMap.range Pᵀ.mulVecLin) := by
  intro V VT P
  obtain ⟨L, R, hLdet, hRdet, hLPR⟩ := rank_two_normal_form P hrank
  let A : (Fin 4 → ℝ) → Matrix (Fin 4) (Fin 4) ℝ := fun z => L * leafMatrix T z * R
  let c : ℝ := L.det * R.det
  have hc0 : c ≠ 0 := mul_ne_zero hLdet hRdet
  have hlin (s : ℝ) (z : Fin 4 → ℝ) :
      L * leafMatrix T (s • p + z) * R = s • Matrix.diagonal ![1, 1, 0, 0] + A z := by
    have hadd : leafMatrix T (s • p + z) = s • P + leafMatrix T z := by
      simp [P, leafMatrix, add_smul, mul_smul, Finset.sum_add_distrib, Finset.smul_sum]
    rw [hadd, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul, hLPR]
  have hquad_exp (M : Matrix (Fin 4) (Fin 4) ℝ) (hM : M.IsSymm) (z : Fin 4 → ℝ) (s : ℝ) :
      (s • p + z) ⬝ᵥ (M *ᵥ (s • p + z)) =
        (p ⬝ᵥ (M *ᵥ p)) * s ^ 2 + 2 * (z ⬝ᵥ (M *ᵥ p)) * s + z ⬝ᵥ (M *ᵥ z) := by
    have hsym : p ⬝ᵥ (M *ᵥ z) = z ⬝ᵥ (M *ᵥ p) := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hM.eq, dotProduct_comm]
    simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
      dotProduct_smul, smul_dotProduct, smul_eq_mul, hsym]; ring
  have hdet_eq (z : Fin 4 → ℝ) (s : ℝ) :
      (s • Matrix.diagonal ![1, 1, 0, 0] + A z).det =
        c * ((2 * (z ⬝ᵥ (Q *ᵥ p)) * s + z ⬝ᵥ (Q *ᵥ z)) *
             ((p ⬝ᵥ (H *ᵥ p)) * s ^ 2 + 2 * (z ⬝ᵥ (H *ᵥ p)) * s + z ⬝ᵥ (H *ᵥ z))) := by
    rw [← hlin s z, Matrix.det_mul, Matrix.det_mul, hdet, hquad_exp Q hQ, hquad_exp H hH, hQp]; ring
  have hHp_dot : p ⬝ᵥ (H *ᵥ p) = 0 := by
    obtain ⟨j, hj⟩ : ∃ j, (Q *ᵥ p) j ≠ 0 := Function.ne_iff.mp hQp_smooth
    let z : Fin 4 → ℝ := Pi.single j 1
    have hzp : z ⬝ᵥ (Q *ᵥ p) ≠ 0 := by simpa [z, dotProduct_single] using hj
    obtain ⟨c₁, c₀, hpoly⟩ := det_diag2_add 0 (A z)
    have hrel (s : ℝ) := (hpoly s).symm.trans (hdet_eq z s)
    have h0 := hrel 0; have h1 := hrel 1; have hm1 := hrel (-1); have h2 := hrel 2
    exact (mul_eq_zero.mp (show 12 * c * (z ⬝ᵥ (Q *ᵥ p)) * (p ⬝ᵥ (H *ᵥ p)) = 0 by
      linarith)).resolve_left (mul_ne_zero (mul_ne_zero (by norm_num) hc0) hzp)
  have hHp : H *ᵥ p = 0 := psd_mulVec_eq_zero_of_dot_eq_zero H hH hHpsd hHp_dot
  let F : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 2) (Fin 2) ℝ :=
    { toFun := fun z => (A z).submatrix (fun i : Fin 2 => i.natAdd 2) (fun j : Fin 2 => j.natAdd 2)
      map_add' := fun x y => by
        ext i j; simp [A, leafMatrix, add_smul, Finset.sum_add_distrib, Matrix.mul_add, Matrix.add_mul]
      map_smul' := fun r x => by
        ext i j; simp [A, leafMatrix, mul_smul, ← Finset.smul_sum] }
  have hFdet (z : Fin 4 → ℝ) : (F z).det = 0 := by
    obtain ⟨c₁, c₀, hpoly⟩ := det_diag2_add 0 (A z)
    have hrel (s : ℝ) :
        (A z 2 2 * A z 3 3 - A z 2 3 * A z 3 2) * s ^ 2 + c₁ * s + c₀ =
          c * ((2 * (z ⬝ᵥ (Q *ᵥ p)) * s + z ⬝ᵥ (Q *ᵥ z)) * (z ⬝ᵥ (H *ᵥ z))) := by
      rw [← hpoly s, hdet_eq z s, hHp_dot, hHp, dotProduct_zero]; ring
    have h0 := hrel 0; have h1 := hrel 1; have hm1 := hrel (-1)
    simpa [F, Matrix.det_fin_two] using (show A z 2 2 * A z 3 3 - A z 2 3 * A z 3 2 = 0 by linarith)
  rcases singular_two_ker_or_cok F hFdet with ⟨a, ha_ne, hFa⟩ | ⟨b, hb_ne, hFb⟩
  · obtain ⟨hmem, hk⟩ := r2_lemma51_branch T p L R hLdet hRdet hLPR a ha_ne hFa
    exact Or.inl ⟨hmem, hrank, hk⟩
  · let U : Tensor3 ℝ 4 4 4 := fun k => (T k)ᵀ
    have hU (z : Fin 4 → ℝ) : leafMatrix U z = (leafMatrix T z)ᵀ := by
      simp [U, leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]
    have hLPRt : Rᵀ * leafMatrix U p * Lᵀ = Matrix.diagonal ![1, 1, 0, 0] := by
      rw [hU]; have ht := congrArg Matrix.transpose hLPR
      simpa [Matrix.transpose_mul, Matrix.mul_assoc] using ht
    have hFbt (z : Fin 4 → ℝ) :
        ((Rᵀ * leafMatrix U z * Lᵀ).submatrix (fun i : Fin 2 => i.natAdd 2)
          (fun j : Fin 2 => j.natAdd 2)) *ᵥ b = 0 := by
      have heq : Rᵀ * leafMatrix U z * Lᵀ = (A z)ᵀ := by
        rw [hU]; simp [A, Matrix.transpose_mul, Matrix.mul_assoc]
      rw [heq]; exact hFb z
    obtain ⟨hmem, hl⟩ := r2_lemma51_branch U p Rᵀ Lᵀ
      (by rw [Matrix.det_transpose]; exact hRdet) (by rw [Matrix.det_transpose]; exact hLdet)
      hLPRt b hb_ne hFbt
    rw [hU] at hmem hl
    exact Or.inr ⟨hmem, by rw [Matrix.rank_transpose]; exact hrank, hl⟩

/-- Smooth-quadric corollary of Lemma 5.1: for nondegenerate `Q`, any nonzero zero `p`
automatically satisfies `Q *ᵥ p ≠ 0`. -/
theorem r2_lemma51_of_det_ne_zero
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ) (p : Fin 4 → ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (hQdet : Q.det ≠ 0) (hp : p ≠ 0) (hQp : p ⬝ᵥ (Q *ᵥ p) = 0)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hrank : (leafMatrix T p).rank = 2) :
    let V : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ) := Submodule.span ℝ (Set.range T)
    let VT : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ) :=
      Submodule.span ℝ (Set.range (fun k => (T k)ᵀ))
    let P := leafMatrix T p
    (P ∈ V ∧ P.rank = 2 ∧
      ∃ k : Fin 4 → ℝ, k ≠ 0 ∧ P *ᵥ k = 0 ∧
        ∀ X ∈ V, X *ᵥ k ∈ LinearMap.range P.mulVecLin) ∨
    (Pᵀ ∈ VT ∧ Pᵀ.rank = 2 ∧
      ∃ l : Fin 4 → ℝ, l ≠ 0 ∧ Pᵀ *ᵥ l = 0 ∧
        ∀ X ∈ VT, X *ᵥ l ∈ LinearMap.range Pᵀ.mulVecLin) :=
  r2_lemma51_r43_hypothesis T Q H p hdet hQ hQp
    (fun h0 => hQdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨p, hp, h0⟩)) hH hHpsd hrank

/-! ### 2. R2 `rank Φ = 3` Closure (R62 §§5.2–5.3) -/

/-- **R62 §5.2 exhaustive bidegree parity table:** every integer solution of `a + b + e = (3, 3)`
with `e` componentwise even and `a, b` nonzero of even total degree forces `a` or `b` to be
`(1, 1)`, `(2, 0)`, or `(0, 2)`. -/
theorem r2_bidegree_parity_table (a₁ a₂ b₁ b₂ e₁ e₂ : ℕ)
    (hsum₁ : a₁ + b₁ + e₁ = 3) (hsum₂ : a₂ + b₂ + e₂ = 3)
    (he₁ : e₁ % 2 = 0) (he₂ : e₂ % 2 = 0)
    (ha_even : (a₁ + a₂) % 2 = 0) (hb_even : (b₁ + b₂) % 2 = 0)
    (ha_pos : 0 < a₁ + a₂) (hb_pos : 0 < b₁ + b₂) :
    (a₁ = 1 ∧ a₂ = 1) ∨ (b₁ = 1 ∧ b₂ = 1) ∨
    (a₁ = 2 ∧ a₂ = 0) ∨ (a₁ = 0 ∧ a₂ = 2) ∨
    (b₁ = 2 ∧ b₂ = 0) ∨ (b₁ = 0 ∧ b₂ = 2) := by omega

/-- **Unconditional R47 Proposition R (right-kernel form):** an infinite pairwise
non-proportional family of right-kernel vectors each constant along a 2-plane ruling
gives `HasRankLe T 8` unconditionally via `rank_le_eight_of_infinite_rankLeTwo_locus_unconditional`. -/
theorem r2_ruling_constant_kernel_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (S : Set (Fin 4 → ℝ)) (hS_inf : S.Infinite)
    (hS_nonprop : ∀ k₁ ∈ S, ∀ k₂ ∈ S, k₁ ≠ k₂ → ∀ c : ℝ, k₂ ≠ c • k₁)
    (hS_plane : ∀ k ∈ S, ∃ u v : Fin 4 → ℝ, LinearIndependent ℝ ![u, v] ∧
      leafMatrix T u *ᵥ k = 0 ∧ leafMatrix T v *ᵥ k = 0) :
    HasRankLe T 8 := by
  by_cases hnonc : ∃ w : Fin 4 → ℝ, w ≠ 0 ∧ leafMatrix (modeB T) w = 0
  · obtain ⟨w, hw_ne, hw0⟩ := hnonc
    exact rank_le_eight_of_modeB_combination_of_bound maxrank_real_443_eq_seven.1 T w hw_ne
      (by change (leafMatrix (modeB T) w).rank ≤ 1; rw [hw0, Matrix.rank_zero]; omega)
  · push Not at hnonc
    have hnonprop_mat (k₁ : Fin 4 → ℝ) (hk₁ : k₁ ∈ S) (k₂ : Fin 4 → ℝ) (hk₂ : k₂ ∈ S)
        (hne : k₁ ≠ k₂) (c : ℝ) : leafMatrix (modeB T) k₂ ≠ c • leafMatrix (modeB T) k₁ := fun heq => by
      have hlin : leafMatrix (modeB T) (k₂ - c • k₁) =
          leafMatrix (modeB T) k₂ - c • leafMatrix (modeB T) k₁ := by
        simp [leafMatrix, sub_smul, mul_smul, Finset.sum_sub_distrib, Finset.smul_sum]
      have hsub : leafMatrix (modeB T) (k₂ - c • k₁) = 0 := by rw [hlin, heq, sub_self]
      exact hS_nonprop k₁ hk₁ k₂ hk₂ hne c (sub_eq_zero.mp (by_contra fun h0 => hnonc _ h0 hsub))
    have hinj : Set.InjOn (leafMatrix (modeB T)) S := fun k₁ hk₁ k₂ hk₂ heq => by
      by_contra hne; exact hnonprop_mat k₁ hk₁ k₂ hk₂ hne 1 (by simpa using heq.symm)
    have hrank_le2 (k : Fin 4 → ℝ) (hk : k ∈ S) : (leafMatrix (modeB T) k).rank ≤ 2 := by
      obtain ⟨u, v, huv, hu, hv⟩ := hS_plane k hk
      let M := leafMatrix (modeB T) k
      have huK : u ∈ LinearMap.ker M.mulVecLin := by change M *ᵥ u = 0; rw [leaf_column_contraction]; exact hu
      have hvK : v ∈ LinearMap.ker M.mulVecLin := by change M *ᵥ v = 0; rw [leaf_column_contraction]; exact hv
      have hliK : LinearIndependent ℝ (![⟨u, huK⟩, ⟨v, hvK⟩] : Fin 2 → LinearMap.ker M.mulVecLin) := by
        rw [Fintype.linearIndependent_iff]; intro g hg
        exact Fintype.linearIndependent_iff.mp huv g (by simpa [Fin.sum_univ_two] using congrArg Subtype.val hg)
      have hdim := hliK.fintype_card_le_finrank; have he := M.mulVecLin.finrank_range_add_finrank_ker
      change M.rank + _ = _ at he; change M.rank ≤ 2
      simp only [Module.finrank_pi, Fintype.card_fin] at he hdim; omega
    have hB := rank_le_eight_of_infinite_rankLeTwo_locus_unconditional (modeB T)
      ⟨leafMatrix (modeB T) '' S, hS_inf.image hinj,
        by rintro _ ⟨k, hk, rfl⟩; exact ⟨Submodule.sum_mem _ fun i _ =>
          Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩), hrank_le2 k hk⟩,
        by rintro _ ⟨k₁, hk₁, rfl⟩ _ ⟨k₂, hk₂, rfl⟩ hne ⟨c, hc⟩
           exact hnonprop_mat k₁ hk₁ k₂ hk₂ (fun h => hne (congrArg _ h)) c hc⟩
    convert hasRankLe_modeB hB; ext k i j; rfl

/-- **Unconditional R47 Proposition R (left-cokernel transpose dual).** -/
theorem r2_ruling_constant_cokernel_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (S : Set (Fin 4 → ℝ)) (hS_inf : S.Infinite)
    (hS_nonprop : ∀ l₁ ∈ S, ∀ l₂ ∈ S, l₁ ≠ l₂ → ∀ c : ℝ, l₂ ≠ c • l₁)
    (hS_plane : ∀ l ∈ S, ∃ u v : Fin 4 → ℝ, LinearIndependent ℝ ![u, v] ∧
      l ᵥ* leafMatrix T u = 0 ∧ l ᵥ* leafMatrix T v = 0) : HasRankLe T 8 := by
  let U : Tensor3 ℝ 4 4 4 := fun k => (T k)ᵀ
  have hU (x : Fin 4 → ℝ) : leafMatrix U x = (leafMatrix T x)ᵀ := by
    simp [U, leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]
  simpa [U] using hasRankLe_transpose (r2_ruling_constant_kernel_hasRankLe_eight U S hS_inf hS_nonprop
    fun l hl => let ⟨u, v, huv, hu, hv⟩ := hS_plane l hl
      ⟨u, v, huv, by rw [hU, Matrix.mulVec_transpose]; exact hu,
        by rw [hU, Matrix.mulVec_transpose]; exact hv⟩)

/-- **R62 §§5.2–5.3 R2 `rank Φ = 3` combined closure (`r2_rankThree_cofactor_cases_hasRankLe_eight`):**
Given `det(leafMatrix T x) = (x ⬝ᵥ Q *ᵥ x) * (x ⬝ᵥ H *ᵥ x)` with symmetric nondegenerate `Q`
and symmetric PSD `H` of rank `3`, every R62 §§5.2–5.3 case — linear left cokernel, linear
right kernel, ruling-constant right kernel, ruling-constant left cokernel, or a rank-≤-1
slice — implies **`HasRankLe T 8`**. -/
theorem r2_rankThree_cofactor_cases_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (hQdet : Q.det ≠ 0)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : H.rank = 3)
    (hcase :
      (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
        τ ≠ 0 ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) ∨
      (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
        τ ≠ 0 ∧ ∀ x, leafMatrix T x *ᵥ (Λ *ᵥ x) = (x ⬝ᵥ (Q *ᵥ x)) • τ) ∨
      (∃ S : Set (Fin 4 → ℝ), S.Infinite ∧
        (∀ k₁ ∈ S, ∀ k₂ ∈ S, k₁ ≠ k₂ → ∀ c : ℝ, k₂ ≠ c • k₁) ∧
        (∀ k ∈ S, ∃ u v : Fin 4 → ℝ, LinearIndependent ℝ ![u, v] ∧
          leafMatrix T u *ᵥ k = 0 ∧ leafMatrix T v *ᵥ k = 0)) ∨
      (∃ S : Set (Fin 4 → ℝ), S.Infinite ∧
        (∀ l₁ ∈ S, ∀ l₂ ∈ S, l₁ ≠ l₂ → ∀ c : ℝ, l₂ ≠ c • l₁) ∧
        (∀ l ∈ S, ∃ u v : Fin 4 → ℝ, LinearIndependent ℝ ![u, v] ∧
          l ᵥ* leafMatrix T u = 0 ∧ l ᵥ* leafMatrix T v = 0)) ∨
      (∃ x₀ : Fin 4 → ℝ, x₀ ≠ 0 ∧ (leafMatrix T x₀).rank ≤ 1)) : HasRankLe T 8 := by
  have hlin : ∀ (S : Tensor3 ℝ 4 4 4) (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      (∀ x, (leafMatrix S x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x))) →
      τ ≠ 0 → (∀ x, (Λ *ᵥ x) ᵥ* leafMatrix S x = (x ⬝ᵥ (Q *ᵥ x)) • τ) → HasRankLe S 8 := by
    intro S Λ τ hSdet hτ hcok
    have hker := totIso_finrank_le_two_of_det_ne_zero Q hQ hQdet (LinearMap.ker Λ.mulVecLin)
      fun x hx => leaf_cokernel_kernel_isotropic S Λ τ hτ (fun z => z ⬝ᵥ (Q *ᵥ z)) hcok x hx
    have hΛge : 2 ≤ Λ.rank := by
      have he := Λ.mulVecLin.finrank_range_add_finrank_ker
      change Λ.rank + _ = _ at he; simp only [Module.finrank_pi, Fintype.card_fin] at he; omega
    exact theorem_R1_rankThree_cofactor_hasRankLe_eight S Q H hSdet hQ hQdet hH hHpsd hHrank
      ⟨Λ, τ, hτ, hΛge, hcok⟩
  rcases hcase with ⟨Λ, τ, hτ, hcok⟩ | ⟨Λ, τ, hτ, hker⟩ | ⟨S, hinf, hnp, hpl⟩ |
      ⟨S, hinf, hnp, hpl⟩ | ⟨x₀, hx₀, hr1⟩
  · exact hlin T Λ τ hdet hτ hcok
  · let U : Tensor3 ℝ 4 4 4 := fun k => (T k)ᵀ
    have hU (x : Fin 4 → ℝ) : leafMatrix U x = (leafMatrix T x)ᵀ := by
      simp [U, leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]
    simpa [U] using hasRankLe_transpose (hlin U Λ τ (fun x => by rw [hU, Matrix.det_transpose, hdet])
      hτ (fun x => by rw [hU, Matrix.vecMul_transpose]; exact hker x))
  · exact r2_ruling_constant_kernel_hasRankLe_eight T S hinf hnp hpl
  · exact r2_ruling_constant_cokernel_hasRankLe_eight T S hinf hnp hpl
  · exact rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1 T x₀ hx₀ hr1

/-! ### 3. R3 Cone — Rank-2 Vertex (R62 §6.1, eq. `(6.2)`) -/

/-- `2 × 2` block matrix `[[A, U], [V, D]]` in `Fin 4`. -/
def r3Block22 (A U V D : Matrix (Fin 2) (Fin 2) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![A 0 0, A 0 1, U 0 0, U 0 1; A 1 0, A 1 1, U 1 0, U 1 1;
     V 0 0, V 0 1, D 0 0, D 0 1; V 1 0, V 1 1, D 1 0, D 1 1]

/-- **R62 §6.1 eq. `(6.2)`:** exact block determinant expansion for a rank-2 cone vertex
`M = [[s I₂ + A, U], [V, D]]`. -/
theorem r3_rankTwoVertex_det_expansion (A U V D : Matrix (Fin 2) (Fin 2) ℝ) (s : ℝ) :
    (r3Block22 (s • (1 : Matrix (Fin 2) (Fin 2) ℝ) + A) U V D).det =
      s ^ 2 * D.det + s * (A.trace * D.det - (U * D.adjugate * V).trace) +
      (A.det * D.det + U.det * V.det - (A.adjugate * U * D.adjugate * V).trace) := by
  rw [det_fin_four]
  simp only [r3Block22, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Matrix.det_fin_two,
    Matrix.adjugate_fin_two, Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul,
    Fin.sum_univ_two, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
  norm_num; ring

/-- **R62 §6.1 sign-corrected cone block:** `[[u + w, v], [-v, u - w]]` has determinant
`u² + v² - w²`, and multiplying row 1 by `-1` produces the symmetric block
`[[u + w, v], [v, w - u]]` of determinant `-(u² + v² - w²)`. -/
theorem r3_coneBlock_det_and_symmetrization (u v w : ℝ) :
    let D : Matrix (Fin 2) (Fin 2) ℝ := !![u + w, v; -v, u - w]
    let S : Matrix (Fin 2) (Fin 2) ℝ := Matrix.diagonal ![1, -1]
    D.det = u ^ 2 + v ^ 2 - w ^ 2 ∧ (S * D)ᵀ = S * D ∧ (S * D).det = -(u ^ 2 + v ^ 2 - w ^ 2) := by
  refine ⟨by simp [Matrix.det_fin_two]; ring,
    by ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two],
    by rw [Matrix.det_mul, Matrix.det_diagonal, Matrix.det_fin_two, Fin.prod_univ_two]; simp; ring⟩

/-- **R62 §6.1 hyperplane-to-symmetric chart reduction (to R43 Theorem 2):**
If an injective linear family `D : (Fin 3 → ℝ) →ₗ[ℝ] M₂(ℝ)` is annihilated by a nonzero
trace functional `Ξ ≠ 0` (`∀ x, (Ξ * D x).trace = 0`) and its determinant restriction is
nondegenerate, then `Ξ.det ≠ 0` and left multiplication by `L = !![0, -1; 1, 0] * Ξ`
places every `L * D x` into the symmetric `2 × 2` normal chart of R43 Theorem 2. -/
theorem r3_rankTwoVertex_hyperplane_to_symmetric
    (D : (Fin 3 → ℝ) →ₗ[ℝ] Matrix (Fin 2) (Fin 2) ℝ) (hD_inj : Function.Injective D)
    (Ξ : Matrix (Fin 2) (Fin 2) ℝ) (hΞ : Ξ ≠ 0) (hann : ∀ x, (Ξ * D x).trace = 0)
    (hnondeg : ∀ y : Fin 3 → ℝ, (∀ x : Fin 3 → ℝ, (D (x + y)).det = (D x).det) → y = 0) :
    Ξ.det ≠ 0 ∧
    let L : Matrix (Fin 2) (Fin 2) ℝ := !![0, -1; 1, 0] * Ξ
    L.det ≠ 0 ∧ ∀ x : Fin 3 → ℝ, (L * D x)ᵀ = L * D x := by
  have hΞdet : Ξ.det ≠ 0 := by
    intro h0
    let N : Matrix (Fin 2) (Fin 2) ℝ := !![-Ξ 1 1, Ξ 0 1; Ξ 1 0, -Ξ 0 0]
    have hN_ne : N ≠ 0 := fun hN0 => hΞ <| by
      ext i j; fin_cases i <;> fin_cases j
      · have := congrFun (congrFun hN0 1) 1; simp [N] at this; exact this
      · have := congrFun (congrFun hN0 0) 1; simp [N] at this; exact this
      · have := congrFun (congrFun hN0 1) 0; simp [N] at this; exact this
      · have := congrFun (congrFun hN0 0) 0; simp [N] at this; exact this
    have hN_tr : (Ξ * N).trace = 0 := by
      rw [Matrix.det_fin_two] at h0
      simp only [N, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Fin.sum_univ_two,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one]; linear_combination -2 * h0
    have hdet_shift (M : Matrix (Fin 2) (Fin 2) ℝ) (hM : (Ξ * M).trace = 0) : (M + N).det = M.det := by
      rw [Matrix.det_fin_two] at h0
      simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Fin.sum_univ_two] at hM
      simp only [N, Matrix.det_fin_two, Matrix.add_apply, Matrix.of_apply,
        Matrix.cons_val_zero, Matrix.cons_val_one]; linear_combination h0 - hM
    let φ : Matrix (Fin 2) (Fin 2) ℝ →ₗ[ℝ] ℝ :=
      { toFun := fun M => (Ξ * M).trace
        map_add' := fun M₁ M₂ => by rw [Matrix.mul_add, Matrix.trace_add]
        map_smul' := fun r M => by rw [Matrix.mul_smul, Matrix.trace_smul]; rfl }
    have hφ_ne : φ ≠ 0 := fun hφ0 => hΞ <| by
      ext i j; have h := LinearMap.congr_fun hφ0 (Matrix.single j i 1)
      fin_cases i <;> fin_cases j <;>
        simpa [φ, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Matrix.single, Fin.sum_univ_two] using h
    have hφ_surj : LinearMap.range φ = ⊤ := by
      obtain ⟨M₀, hM₀⟩ : ∃ M₀, φ M₀ ≠ 0 := by by_contra h; push Not at h; exact hφ_ne (LinearMap.ext h)
      exact eq_top_iff.mpr fun r _ => ⟨(r / φ M₀) • M₀, by simp [div_mul_cancel₀ _ hM₀]⟩
    have hker_dim : Module.finrank ℝ (LinearMap.ker φ) = 3 := by
      have he := φ.finrank_range_add_finrank_ker
      rw [hφ_surj, finrank_top, Module.finrank_self, Module.finrank_matrix] at he
      norm_num [Fintype.card_fin] at he; omega
    have hrange_eq : LinearMap.range D = LinearMap.ker φ :=
      Submodule.eq_of_le_of_finrank_eq (by rintro _ ⟨x, rfl⟩; exact hann x)
        (by rw [LinearMap.finrank_range_of_inj hD_inj, Module.finrank_pi, Fintype.card_fin, hker_dim])
    obtain ⟨y, hy⟩ : N ∈ LinearMap.range D := by rw [hrange_eq]; exact hN_tr
    have hy0 : y = 0 := hnondeg y fun x => by rw [map_add, hy]; exact hdet_shift (D x) (hann x)
    exact hN_ne (by rw [← hy, hy0, map_zero])
  refine ⟨hΞdet, by rw [Matrix.det_mul, Matrix.det_fin_two]; norm_num; exact hΞdet, fun x => ?_⟩
  have htr := hann x
  simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Fin.sum_univ_two] at htr
  ext i j; fin_cases i <;> fin_cases j <;>
    norm_num [Matrix.transpose_apply, Matrix.mul_apply, Matrix.vecMul, dotProduct,
      Fin.sum_univ_two] <;> linarith

/-- Zero-corner closure in the R3 rank-2 vertex chart (`U = 0` or `V = 0`). -/
theorem r3_rankTwoVertex_zero_offdiag_hasRankLe_eight
    (A U V D : Fin 4 → Matrix (Fin 2) (Fin 2) ℝ) (hz : (∀ k, U k = 0) ∨ (∀ k, V k = 0)) :
    HasRankLe (fun k => r3Block22 (A k) (U k) (V k) (D k)) 8 := by
  let S : Matrix (Fin 4) (Fin 4) ℝ := !![0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0]
  have hSS : S * S = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [S, Matrix.mul_apply, Fin.sum_univ_four]
  rcases hz with hU | hV
  · have h0 := zeroCorner_444_hasRankLe_eight (fun k => S * r3Block22 (A k) (U k) (V k) (D k))
      fun k i j hi hj => by
        fin_cases i <;> fin_cases j <;> simp at hi hj <;>
          simp [S, r3Block22, hU k, Matrix.mul_apply, Fin.sum_univ_four]
    convert hasRankLe_mul_left S h0 using 1; funext k; rw [← Matrix.mul_assoc, hSS, Matrix.one_mul]
  · have h0 := zeroCorner_444_hasRankLe_eight (fun k => r3Block22 (A k) (U k) (V k) (D k) * S)
      fun k i j hi hj => by
        fin_cases i <;> fin_cases j <;> simp at hi hj <;>
          simp [S, r3Block22, hV k, Matrix.mul_apply, Fin.sum_univ_four]
    convert hasRankLe_mul_right S h0 using 1; funext k; rw [Matrix.mul_assoc, hSS, Matrix.mul_one]

/-! ### 4. R3 Cone — Rank-3 Vertex, Degenerate-`Q` R-linear, and All Cofactor Ranks -/

/-- `3 + 1` bordered block matrix `[[s I₃ + A, c], [rᵀ, 0]]` from R62 §6.2 eq. `(6.3)`. -/
def r3Block31 (A : Matrix (Fin 3) (Fin 3) ℝ) (c r : Fin 3 → ℝ) (s : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![s + A 0 0, A 0 1, A 0 2, c 0; A 1 0, s + A 1 1, A 1 2, c 1;
     A 2 0, A 2 1, s + A 2 2, c 2; r 0, r 1, r 2, 0]

/-- **R62 §6.2 eq. `(6.3)`:** exact determinant expansion for a rank-3 cone vertex
`M = [[s I₃ + A, c], [rᵀ, 0]]`. -/
theorem r3_rankThreeVertex_det_expansion (A : Matrix (Fin 3) (Fin 3) ℝ) (c r : Fin 3 → ℝ) (s : ℝ) :
    (r3Block31 A c r s).det =
      -(s ^ 2 * (r ⬝ᵥ c)) - s * (r ⬝ᵥ ((A.trace • (1 : Matrix (Fin 3) (Fin 3) ℝ) - A) *ᵥ c)) -
      r ⬝ᵥ (A.adjugate *ᵥ c) := by
  rw [det_fin_four]
  simp only [r3Block31, Matrix.trace, Matrix.diag_apply, Matrix.mulVec, dotProduct,
    Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul,
    Matrix.adjugate_apply, Matrix.det_fin_three, Matrix.updateRow_apply, Pi.single_apply,
    Fin.sum_univ_three, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
  norm_num; ring

/-- **R62 §6.2 bottom-right vanishing:** if `T 0 = diag(1, 1, 1, 0)` and
`det(leafMatrix T (s, u, v, w)) = q(u, v, w) * (s² + Φ₀(u, v, w))`, then the `(3, 3)`
entry vanishes identically on `ℝ⁴`. -/
theorem r3_rankThreeVertex_corner_zero (T : Tensor3 ℝ 4 4 4) (h0 : T 0 = Matrix.diagonal ![1, 1, 1, 0])
    (q Φ₀ : (Fin 3 → ℝ) → ℝ)
    (hdet : ∀ (s : ℝ) (y : Fin 3 → ℝ), (leafMatrix T ![s, y 0, y 1, y 2]).det = q y * (s ^ 2 + Φ₀ y)) :
    ∀ x : Fin 4 → ℝ, leafMatrix T x 3 3 = 0 := by
  have hT33 (y : Fin 3 → ℝ) : leafMatrix T ![0, y 0, y 1, y 2] 3 3 = 0 := by
    let B := leafMatrix T ![0, y 0, y 1, y 2]
    have hmat (s : ℝ) : leafMatrix T ![s, y 0, y 1, y 2] = s • Matrix.diagonal ![1, 1, 1, 0] + B := by
      ext i j; simp [B, leafMatrix, h0, Fin.sum_univ_four]; ring
    have hpoly : ∃ c₂ c₁ c₀ : ℝ, ∀ s : ℝ,
        (s • Matrix.diagonal ![1, 1, 1, 0] + B).det = B 3 3 * s ^ 3 + c₂ * s ^ 2 + c₁ * s + c₀ := by
      refine ⟨((Matrix.diagonal ![1, 1, 1, 0] + B).det +
                ((-1 : ℝ) • Matrix.diagonal ![1, 1, 1, 0] + B).det - 2 * B.det) / 2,
              ((Matrix.diagonal ![1, 1, 1, 0] + B).det -
                ((-1 : ℝ) • Matrix.diagonal ![1, 1, 1, 0] + B).det - 2 * B 3 3) / 2,
              B.det, fun s => ?_⟩
      simp only [det_fin_four, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Matrix.diagonal]
      norm_num; ring
    obtain ⟨c₂, c₁, c₀, hp⟩ := hpoly
    have hrel (s : ℝ) : B 3 3 * s ^ 3 + c₂ * s ^ 2 + c₁ * s + c₀ = q y * (s ^ 2 + Φ₀ y) := by
      rw [← hp s, ← hmat s, hdet s y]
    have h0' := hrel 0; have h1 := hrel 1; have hm1 := hrel (-1); have h2 := hrel 2; linarith
  intro x
  have hx : leafMatrix T x 3 3 = x 0 * T 0 3 3 + leafMatrix T ![0, x 1, x 2, x 3] 3 3 := by
    simp [leafMatrix, Fin.sum_univ_four]; ring
  have h33 : leafMatrix T ![0, x 1, x 2, x 3] 3 3 = 0 := by simpa using hT33 ![x 1, x 2, x 3]
  rw [hx, h0, h33]; simp

/-! #### Degenerate-`Q` Lemma R-linear (R62 §4.2 & §6.3) -/

private def rCross3 (h : Fin 3 → ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  Matrix.of ![![0, -h 2, h 1], ![h 2, 0, -h 0], ![-h 1, h 0, 0]]

private def vec4Of (h : Fin 3 → ℝ) (t : ℝ) : Fin 4 → ℝ := ![h 0, h 1, h 2, t]

private def rLinBlk (p : Fin 3 → ℝ) (r₀ : ℝ) (h : Fin 3 → ℝ)
    (B : Matrix (Fin 3) (Fin 3) ℝ) (w : Fin 3 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  ![![p 0, (rCross3 h * B) 0 0, (rCross3 h * B) 0 1, (rCross3 h * B) 0 2],
    ![p 1, (rCross3 h * B) 1 0, (rCross3 h * B) 1 1, (rCross3 h * B) 1 2],
    ![p 2, (rCross3 h * B) 2 0, (rCross3 h * B) 2 1, (rCross3 h * B) 2 2],
    ![r₀, w 0, w 1, w 2]]

private theorem rLinBlk_det (p : Fin 3 → ℝ) (r₀ : ℝ) (h : Fin 3 → ℝ)
    (B : Matrix (Fin 3) (Fin 3) ℝ) (w : Fin 3 → ℝ) :
    (rLinBlk p r₀ h B w).det = (h ⬝ᵥ p) * (w ⬝ᵥ (B.adjugate *ᵥ h)) := by
  rw [det_fin_four]
  simp only [rLinBlk, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
    Matrix.mul_apply, rCross3, Matrix.of_apply, Matrix.mulVec, dotProduct, Fin.sum_univ_three,
    Matrix.adjugate_apply, Matrix.det_fin_three, Matrix.updateRow_apply, Pi.single_apply]
  norm_num; ring

private theorem col0_basis_of_ne_zero (τ : Fin 4 → ℝ) (hτ : τ ≠ 0) :
    ∃ R : Matrix (Fin 4) (Fin 4) ℝ, R.det ≠ 0 ∧ τ ᵥ* R = Pi.single 0 1 := by
  obtain ⟨j, hj⟩ : ∃ j, τ j ≠ 0 := Function.ne_iff.mp hτ
  let σ : Equiv.Perm (Fin 4) := Equiv.swap 0 j
  let R : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i k =>
    if k = 0 then (if i = j then (τ j)⁻¹ else 0)
    else (if i = σ k then 1 else if i = j then -(τ (σ k) / τ j) else 0)
  have hRdet : R.det ≠ 0 := fun h0 => by
    obtain ⟨v, hv_ne, hRv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    have hvk (k : Fin 4) (hk : k ≠ 0) : v k = 0 := by
      have hne : σ k ≠ j := fun h => hk (σ.injective (h.trans (Equiv.swap_apply_left 0 j).symm))
      have h := congrFun hRv (σ k)
      rw [Matrix.mulVec, dotProduct, Finset.sum_eq_single k] at h
      · simpa [R, hk, hne] using h
      · intro l _ hlk; by_cases hl0 : l = 0
        · simp [R, hl0, hne]
        · have : σ k ≠ σ l := fun e => hlk (σ.injective e).symm
          simp [R, hl0, hne, this]
      · intro h'; exact absurd (Finset.mem_univ k) h'
    have hv0 : v 0 = 0 := by
      have h := congrFun hRv j
      rw [Matrix.mulVec, dotProduct, Finset.sum_eq_single 0] at h
      · simp [R, hj] at h; exact h
      · intro l _ hl0; simp [hvk l hl0]
      · intro h'; exact absurd (Finset.mem_univ 0) h'
    exact hv_ne (funext fun k => if hk : k = 0 then hk ▸ hv0 else hvk k hk)
  refine ⟨R, hRdet, funext fun k => ?_⟩
  by_cases hk : k = 0
  · subst hk; simp [Matrix.vecMul, dotProduct, R, hj]
  · have hne : σ k ≠ j := fun h => hk (σ.injective (h.trans (Equiv.swap_apply_left 0 j).symm))
    simp only [Matrix.vecMul, dotProduct, R, Matrix.of_apply, hk, ↓reduceIte, Pi.single_eq_of_ne hk]
    rw [Finset.sum_eq_add (σ k) j hne (fun i _ ⟨h1, h2⟩ => by simp [h1, h2])
      (fun h => absurd (Finset.mem_univ _) h) (fun h => absurd (Finset.mem_univ _) h)]
    simp [hne.symm]; field_simp [hj]; ring

private theorem rank_three_normal_form (Λ : Matrix (Fin 4) (Fin 4) ℝ) (hΛ : Λ.rank = 3) :
    ∃ L S : Matrix (Fin 4) (Fin 4) ℝ, L.det ≠ 0 ∧ S.det ≠ 0 ∧
      ∀ u : Fin 4 → ℝ, (Matrix.diagonal ![1, 1, 1, 0] *ᵥ u) ᵥ* L = Λ *ᵥ (S *ᵥ u) := by
  let E := LinearMap.range Λ.mulVecLin
  let b : Module.Basis (Fin 3) ℝ E := (Module.finBasis ℝ E).reindex (finCongr hΛ)
  have hb_li : LinearIndependent ℝ (fun i : Fin 3 => (b i).val) :=
    b.linearIndependent.map' E.subtype (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  choose s hs0 using fun i : Fin 3 => (b i).property
  have hs (i : Fin 3) : Λ *ᵥ s i = (b i).val := hs0 i
  let K := LinearMap.ker Λ.mulVecLin
  let kb : Module.Basis (Fin 1) ℝ K :=
    (Module.finBasis ℝ K).reindex (finCongr (finrank_ker_eq_of_rank Λ 3 hΛ))
  have hs₃_ne : (kb 0).val ≠ 0 := fun h0 => kb.ne_zero 0 (Subtype.ext h0)
  obtain ⟨w₃, hw₃⟩ := exists_linearIndependent_cons_of_lt_finrank hb_li (by simp)
  let S := leafFourColumns (s 0) (s 1) (s 2) (kb 0).val
  let W := leafFourColumns (b 0).val (b 1).val (b 2).val w₃
  have hSdet : S.det ≠ 0 := fun h0 => by
    obtain ⟨v, hv_ne, hSv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    rw [leafFourColumns_mulVec] at hSv
    have hΛc := congrArg (Λ *ᵥ ·) hSv; have hk0 : Λ *ᵥ (kb 0).val = 0 := (kb 0).property
    simp only [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_zero, hs, hk0, smul_zero, add_zero] at hΛc
    have hlin := Fintype.linearIndependent_iff.mp hb_li ![v 0, v 1, v 2] (by simpa [Fin.sum_univ_three] using hΛc)
    have hv0 : v 0 = 0 := hlin 0; have hv1 : v 1 = 0 := hlin 1; have hv2 : v 2 = 0 := hlin 2
    simp only [hv0, hv1, hv2, zero_smul, zero_add] at hSv
    have hv3 : v 3 = 0 := (smul_eq_zero.mp hSv).resolve_right hs₃_ne
    exact hv_ne (by ext k; fin_cases k <;> [exact hv0; exact hv1; exact hv2; exact hv3])
  have hWdet : W.det ≠ 0 := fun h0 => by
    obtain ⟨v, hv_ne, hWv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    rw [leafFourColumns_mulVec] at hWv
    let f : Fin 4 → Fin 4 → ℝ := Fin.cons w₃ (fun j : Fin 3 => (b j).val)
    have hf2 : f 2 = (b 1).val := rfl; have hf3 : f 3 = (b 2).val := rfl
    have hsum : ∑ i : Fin 4, (![v 3, v 0, v 1, v 2] : Fin 4 → ℝ) i • f i = 0 := by
      rw [Fin.sum_univ_four]
      ext j; have hj := congrFun hWv j
      simp only [hf2, hf3, f, Fin.cons_zero, Fin.cons_one, Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons,
        Matrix.tail_cons, Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at hj ⊢
      linarith
    have hlin := Fintype.linearIndependent_iff.mp hw₃ (![v 3, v 0, v 1, v 2]) hsum
    exact hv_ne (by ext k; fin_cases k <;> [exact hlin 1; exact hlin 2; exact hlin 3; exact hlin 0])
  refine ⟨Wᵀ, S, by rw [Matrix.det_transpose]; exact hWdet, hSdet, fun u => ?_⟩
  rw [Matrix.vecMul_transpose]
  have hSW : W * Matrix.diagonal ![1, 1, 1, 0] = Λ * S := by
    have hcol (a : Fin 4) : (W * Matrix.diagonal ![1, 1, 1, 0]) *ᵥ Pi.single a 1 = (Λ * S) *ᵥ Pi.single a 1 := by
      rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec]
      fin_cases a <;> dsimp
      · rw [leafFourColumns_mulVec, leafFourColumns_mulVec]; simp [Matrix.mulVec_diagonal, hs 0]
      · rw [leafFourColumns_mulVec, leafFourColumns_mulVec]; simp [Matrix.mulVec_diagonal, hs 1]
      · rw [leafFourColumns_mulVec, leafFourColumns_mulVec]; simp [Matrix.mulVec_diagonal, hs 2]
      · rw [leafFourColumns_mulVec, leafFourColumns_mulVec]; simp [Matrix.mulVec_diagonal]; exact (kb 0).property.symm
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
    have he := congrFun (congrArg (B.adjugate *ᵥ ·) hB) i
    rw [Matrix.mulVec_mulVec, Matrix.adjugate_mul, Matrix.smul_mulVec, Matrix.one_mulVec] at he
    simpa [Matrix.mulVec, dotProduct, hc, B, ← Matrix.adjugate_apply, mul_comm, Pi.single_apply] using he
  obtain ⟨j, hj⟩ : ∃ j, r j ≠ 0 := Function.ne_iff.mp hr
  obtain ⟨k, hk⟩ : ∃ k, l k ≠ 0 := Function.ne_iff.mp hl
  refine ⟨A.adjugate j k / (r j * l k), ?_⟩
  ext a b
  have h1 := hrel A r hAr a j b
  have h2 := hrel Aᵀ l (by simpa only [Matrix.mulVec_transpose] using hlA) b k j
  rw [← Matrix.adjugate_transpose] at h2; simp only [Matrix.transpose_apply] at h2
  simp only [Matrix.smul_apply, Matrix.vecMulVec_apply, smul_eq_mul]
  field_simp; linear_combination -l k * h1 - r a * h2

private theorem rank_le_one_of_psd_mul_linear (H : Matrix (Fin 4) (Fin 4) ℝ)
    (hH : H.IsSymm) (w₁ w₂ : Fin 4 → ℝ)
    (hquad : ∀ u, u ⬝ᵥ (H *ᵥ u) = (w₁ ⬝ᵥ u) * (w₂ ⬝ᵥ u))
    (hpsd : ∀ u, 0 ≤ u ⬝ᵥ (H *ᵥ u)) : H.rank ≤ 1 := by
  by_cases hw1 : w₁ = 0
  · have hH0 : H = 0 := symm_eq_of_quad_eq H 0 hH Matrix.isSymm_zero (fun u => by simp [hquad, hw1])
    rw [hH0, Matrix.rank_zero]; omega
  · have hww : w₁ ⬝ᵥ w₁ ≠ 0 := fun h0 => hw1 (dotProduct_self_eq_zero.mp h0)
    let a : Fin 4 → ℝ := (w₁ ⬝ᵥ w₁)⁻¹ • w₁
    have hwa : w₁ ⬝ᵥ a = 1 := by simp [a, dotProduct_smul, inv_mul_cancel₀ hww]
    have hker (v : Fin 4 → ℝ) (hv : w₁ ⬝ᵥ v = 0) : w₂ ⬝ᵥ v = 0 := by
      by_contra h2
      let u : Fin 4 → ℝ := a + (-(w₂ ⬝ᵥ a + 1) / (w₂ ⬝ᵥ v)) • v
      have hp := hpsd u; rw [hquad u] at hp
      have h1 : w₁ ⬝ᵥ u = 1 := by simp [u, dotProduct_add, dotProduct_smul, hwa, hv]
      have h2' : w₂ ⬝ᵥ u = -1 := by
        simp only [u, dotProduct_add, dotProduct_smul, smul_eq_mul]; field_simp [h2]; ring
      rw [h1, h2'] at hp; linarith
    let V : Matrix (Fin 4) (Fin 4) ℝ := (w₂ ⬝ᵥ a) • Matrix.vecMulVec w₁ w₁
    have hVsym : V.IsSymm := by
      change Vᵀ = V; ext i j; simp [V, Matrix.vecMulVec_apply, mul_comm]
    have hHV : H = V := symm_eq_of_quad_eq H V hH hVsym fun u => by
      have hw2 : w₂ ⬝ᵥ u = (w₂ ⬝ᵥ a) * (w₁ ⬝ᵥ u) := by
        have h0 := hker (u - (w₁ ⬝ᵥ u) • a) (by simp [dotProduct_sub, dotProduct_smul, hwa])
        simp only [dotProduct_sub, dotProduct_smul, smul_eq_mul, sub_eq_zero] at h0; linarith
      rw [hquad u, hw2]
      simp [V, Matrix.mulVec, dotProduct, Matrix.vecMulVec_apply, Fin.sum_univ_four]; ring
    rw [hHV]; refine rank_le_one_of_col_span V w₁ fun u => ⟨(w₂ ⬝ᵥ a) * (w₁ ⬝ᵥ u), ?_⟩
    ext i; simp [V, Matrix.mulVec, dotProduct, Matrix.vecMulVec_apply, Fin.sum_univ_four]; ring

/-- **R62 §4.2 Degenerate-`Q` Lemma R-linear (`lemma_R_linear_degenerateQ_hasRankLe_eight`):**
Extends `lemma_R_linear_hasRankLe_eight` to DEGENERATE `Q ≠ 0` (the signature `(2, 1, 0)`
cone of R3): a rank-3 linear cokernel map with PSD `H` of rank `≥ 2` produces a nonzero
coefficient vector `x₀` whose slice has rank `≤ 1` (either rank 1 or zero/nonconcise),
hence **`HasRankLe T 8`**. -/
theorem lemma_R_linear_degenerateQ_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Λ Q H : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (hQ0 : Q ≠ 0) (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x))
    (hHrank : 2 ≤ H.rank) (hτ : τ ≠ 0) (hΛ : Λ.rank = 3)
    (hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) : HasRankLe T 8 := by
  obtain ⟨L, S, hLdet, hSdet, hLS⟩ := rank_three_normal_form Λ hΛ
  obtain ⟨R, hRdet, hτR⟩ := col0_basis_of_ne_zero τ hτ
  let Q' := Sᵀ * Q * S; let H' := Sᵀ * H * S; let c := L.det * R.det
  have hc0 : c ≠ 0 := mul_ne_zero hLdet hRdet
  have hQ'0 : Q' ≠ 0 := fun h0 => hQ0 <| by
    have hSu := isUnit_iff_ne_zero.mpr hSdet
    have heq : S⁻¹ᵀ * Q' * S⁻¹ = Q := by
      calc S⁻¹ᵀ * Q' * S⁻¹ = (S⁻¹ᵀ * Sᵀ) * Q * (S * S⁻¹) := by simp [Q', Matrix.mul_assoc]
        _ = (S * S⁻¹)ᵀ * Q * (S * S⁻¹) := by rw [← Matrix.transpose_mul]
        _ = Q := by rw [Matrix.mul_nonsing_inv S hSu]; simp
    rw [h0, Matrix.mul_zero, Matrix.zero_mul] at heq; exact heq.symm
  have hH'psd (u : Fin 4 → ℝ) : 0 ≤ u ⬝ᵥ (H' *ᵥ u) := by rw [congr_quad H S u]; exact hHpsd _
  have hH'rank : 2 ≤ H'.rank := by
    rw [rank_congr_of_det_ne_zero H Sᵀ S (by rw [Matrix.det_transpose]; exact hSdet) hSdet]; exact hHrank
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
  have hdiag (h : Fin 3 → ℝ) (t : ℝ) : Matrix.diagonal ![1, 1, 1, 0] *ᵥ vec4Of h t = vec4Of h 0 := by
    ext i; fin_cases i <;> simp [vec4Of, Matrix.mulVec_diagonal]
  have hU3_top (r j : Fin 3) : U 3 r.castSucc j.succ = 0 := by
    let e : Fin 3 → ℝ := Pi.single r 1
    have hc (t : ℝ) : U r.castSucc r.castSucc j.succ + t * U 3 r.castSucc j.succ = 0 := by
      have h0 := congrFun (hM_cok (vec4Of e t)) j.succ; rw [hdiag, hM_lin] at h0
      simp only [Pi.smul_apply, smul_eq_mul, Pi.single_eq_of_ne (Fin.succ_ne_zero j), mul_zero] at h0
      fin_cases r <;> simpa [e, vec4Of, Matrix.vecMul, dotProduct, Fin.sum_univ_four] using h0
    linarith [hc 0, hc 1]
  have hU_skew (j a b : Fin 3) : U b.castSucc a.castSucc j.succ + U a.castSucc b.castSucc j.succ = 0 := by
    have hq (h : Fin 3 → ℝ) : ∑ a : Fin 3, ∑ b : Fin 3, h a * (h b * U b.castSucc a.castSucc j.succ) = 0 := by
      have h0 := congrFun (hM_cok (vec4Of h 0)) j.succ; rw [hdiag, hM_lin] at h0
      simp only [Pi.smul_apply, smul_eq_mul, Pi.single_eq_of_ne (Fin.succ_ne_zero j), mul_zero,
        Matrix.vecMul, dotProduct, Fin.sum_univ_four, vec4Of, Matrix.sum_apply, Matrix.smul_apply] at h0
      simpa [Fin.sum_univ_three, mul_add, add_mul, mul_assoc, mul_left_comm, mul_comm] using h0
    have hab := hq (Pi.single a 1 + Pi.single b 1); have ha := hq (Pi.single a 1); have hb := hq (Pi.single b 1)
    fin_cases a <;> fin_cases b <;> simp [Fin.sum_univ_three, Pi.single_apply] at hab ha hb ⊢ <;> linarith
  let B : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun r j =>
    match r with | ⟨0, _⟩ => U 2 1 j.succ | ⟨1, _⟩ => U 0 2 j.succ | ⟨2, _⟩ => U 1 0 j.succ
  let C : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of fun j a => U a.castSucc 3 j.succ
  let d : Fin 3 → ℝ := fun j => U 3 3 j.succ
  have htop_eq (h : Fin 3 → ℝ) (t : ℝ) (r j : Fin 3) :
      M (vec4Of h t) r.castSucc j.succ = (rCross3 h * B) r j := by
    have hc2 : (2 : Fin 3).castSucc = (2 : Fin 4) := rfl
    have h00 := hU_skew j 0 0; have h11 := hU_skew j 1 1; have h22 := hU_skew j 2 2
    have h01 := hU_skew j 0 1; have h02 := hU_skew j 0 2; have h12 := hU_skew j 1 2
    have ht0 := hU3_top 0 j; have ht1 := hU3_top 1 j; have ht2 := hU3_top 2 j
    rw [hM_lin, Matrix.mul_apply]
    fin_cases r <;> dsimp <;>
      simp only [rCross3, B, Fin.sum_univ_three, Fin.sum_univ_four, vec4Of, Matrix.sum_apply,
        Matrix.smul_apply, smul_eq_mul, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
        Fin.castSucc_zero, Fin.castSucc_one, hc2] at h00 h11 h22 h01 h02 h12 ht0 ht1 ht2 ⊢
    · linear_combination h 0 * (h00 / 2) + h 2 * h02 + t * ht0
    · linear_combination h 1 * (h11 / 2) + h 0 * h01 + t * ht1
    · linear_combination h 2 * (h22 / 2) + h 1 * h12 + t * ht2
  have hbot_eq (h : Fin 3 → ℝ) (t : ℝ) (j : Fin 3) : M (vec4Of h t) 3 j.succ = (C *ᵥ h + t • d) j := by
    rw [hM_lin]; simp [C, d, Matrix.mulVec, dotProduct, Fin.sum_univ_three, Fin.sum_univ_four, vec4Of]; ring
  have hM_block (h : Fin 3 → ℝ) (t : ℝ) :
      M (vec4Of h t) = rLinBlk (fun r => M (vec4Of h t) r.castSucc 0) (M (vec4Of h t) 3 0)
        h B (C *ᵥ h + t • d) := by
    ext i k; fin_cases k
    · fin_cases i <;> rfl
    · fin_cases i <;> first | exact htop_eq h t 0 0 | exact htop_eq h t 1 0 |
        exact htop_eq h t 2 0 | exact hbot_eq h t 0
    · fin_cases i <;> first | exact htop_eq h t 0 1 | exact htop_eq h t 1 1 |
        exact htop_eq h t 2 1 | exact hbot_eq h t 1
    · fin_cases i <;> first | exact htop_eq h t 0 2 | exact htop_eq h t 1 2 |
        exact htop_eq h t 2 2 | exact hbot_eq h t 2
  have hhp (h : Fin 3 → ℝ) (t : ℝ) :
      h ⬝ᵥ (fun r => M (vec4Of h t) r.castSucc 0) = vec4Of h t ⬝ᵥ (Q' *ᵥ vec4Of h t) := by
    have h0 := congrFun (hM_cok (vec4Of h t)) 0; rw [hdiag] at h0
    simpa [Matrix.vecMul, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three, vec4Of] using h0
  let head3 : (Fin 4 → ℝ) → (Fin 3 → ℝ) := fun u i => u i.castSucc
  have hvec4_eq (u : Fin 4 → ℝ) : vec4Of (head3 u) (u 3) = u := by ext i; fin_cases i <;> rfl
  have hΦ_eq : ∀ u : Fin 4 → ℝ,
      c * (u ⬝ᵥ (H' *ᵥ u)) - (C *ᵥ head3 u + u 3 • d) ⬝ᵥ (B.adjugate *ᵥ head3 u) = 0 :=
    eq_zero_of_quad_mul_eq_zero Q' (congr_isSymm hQ S) hQ'0 _
      (fun x v => by simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_four, Fin.sum_univ_three,
        Pi.add_apply, Pi.smul_apply, smul_eq_mul, head3]; fun_prop)
      (fun u => by
        have h1 := hM_det u
        have h2 : (M u).det = (u ⬝ᵥ (Q' *ᵥ u)) * ((C *ᵥ head3 u + u 3 • d) ⬝ᵥ (B.adjugate *ᵥ head3 u)) := by
          conv_lhs => rw [← hvec4_eq u, hM_block, rLinBlk_det, hhp, hvec4_eq u]
        linear_combination h2 - h1)
  have hΦ_val (h : Fin 3 → ℝ) (t : ℝ) :
      vec4Of h t ⬝ᵥ (H' *ᵥ vec4Of h t) = c⁻¹ * ((C *ᵥ h + t • d) ⬝ᵥ (B.adjugate *ᵥ h)) := by
    have h0 := hΦ_eq (vec4Of h t)
    rw [show head3 (vec4Of h t) = h by ext i; fin_cases i <;> rfl] at h0
    change c * (vec4Of h t ⬝ᵥ (H' *ᵥ vec4Of h t)) - (C *ᵥ h + t • d) ⬝ᵥ (B.adjugate *ᵥ h) = 0 at h0
    field_simp [hc0]; linear_combination h0
  have hd_adj (h : Fin 3 → ℝ) : d ⬝ᵥ (B.adjugate *ᵥ h) = 0 := by
    set α := c⁻¹ * ((C *ᵥ h) ⬝ᵥ (B.adjugate *ᵥ h)); set β := c⁻¹ * (d ⬝ᵥ (B.adjugate *ᵥ h))
    have hnn (t : ℝ) : 0 ≤ α + t * β := by
      have hp := hH'psd (vec4Of h t); rw [hΦ_val h t, add_dotProduct, smul_dotProduct, smul_eq_mul] at hp; linarith
    have hβ0 : β = 0 := by
      by_contra hβ; have hneg := hnn (-(α + 1) / β)
      rw [show α + -(α + 1) / β * β = -1 by field_simp [hβ]; ring] at hneg; linarith
    exact (mul_eq_zero.mp hβ0).resolve_left (inv_ne_zero hc0)
  have hBdet : B.det ≠ 0 := fun hB0 => by
    obtain ⟨r, hr_ne, hBr⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hB0
    obtain ⟨l, hl_ne, hBtl⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr (show Bᵀ.det = 0 by rw [Matrix.det_transpose]; exact hB0)
    obtain ⟨γ, hBadj⟩ := adjugate3_factor B r l hr_ne hl_ne hBr (by rw [← Matrix.mulVec_transpose]; exact hBtl)
    have hle1 := rank_le_one_of_psd_mul_linear H' (congr_isSymm hH S)
      (vec4Of ((c⁻¹ * γ) • (Cᵀ *ᵥ r)) 0) (vec4Of l 0) (fun u => by
        rw [← hvec4_eq u, hΦ_val, add_dotProduct, smul_dotProduct, smul_eq_mul, hd_adj,
          mul_zero, add_zero, hBadj, Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul]
        simp [vec4Of, head3, Matrix.mulVec, dotProduct, Matrix.vecMulVec_apply,
          Fin.sum_univ_four, Fin.sum_univ_three]; ring) hH'psd
    omega
  have hd0 : d = 0 := by
    have h1 := hd_adj (B *ᵥ d)
    rw [Matrix.mulVec_mulVec, Matrix.adjugate_mul, Matrix.smul_mulVec, Matrix.one_mulVec,
      dotProduct_smul, smul_eq_mul] at h1
    exact dotProduct_self_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left hBdet)
  let u₀ : Fin 4 → ℝ := vec4Of 0 1
  have hu₀_ne : u₀ ≠ 0 := fun h0 => by have h3 := congrFun h0 3; simp [u₀, vec4Of] at h3
  have hM_u₀_col (i k : Fin 4) (hk : k ≠ 0) : M u₀ i k = 0 := by
    rw [show u₀ = vec4Of 0 1 from rfl, hM_block]
    have hcz : rCross3 0 = 0 := by ext a b; fin_cases a <;> fin_cases b <;> simp [rCross3]
    fin_cases k
    · exact absurd rfl hk
    all_goals fin_cases i <;> simp [rLinBlk, hcz, hd0]
  have hM_u₀_rank : (M u₀).rank ≤ 1 :=
    rank_le_one_of_col_span (M u₀) (fun i => M u₀ i 0) fun v => ⟨v 0, by
      ext i; simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four,
        hM_u₀_col i 1 (by decide), hM_u₀_col i 2 (by decide), hM_u₀_col i 3 (by decide), mul_comm]⟩
  refine rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1 T (S *ᵥ u₀)
    (fun h0 => hSdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨u₀, hu₀_ne, h0⟩)) ?_
  change (leafMatrix T (S *ᵥ u₀)).rank ≤ 1
  rw [← rank_congr_of_det_ne_zero (leafMatrix T (S *ᵥ u₀)) L R hLdet hRdet]; exact hM_u₀_rank

private theorem signature210_ne_zero (Q : Matrix (Fin 4) (Fin 4) ℝ) (h210 : IsSignature210 Q) :
    Q ≠ 0 := by
  obtain ⟨P, _, hPQ⟩ := h210; intro h0; rw [h0, Matrix.mul_zero, Matrix.zero_mul] at hPQ
  have h00 := congrFun (congrFun hPQ 0) 0; norm_num at h00

/-- **R62 §6.3 + Fable Audit #84: R3 `rank Φ = 3` unconditional closure (both `Φ(v₀) > 0`
and `Φ(v₀) = 0`):** for signature `(2, 1, 0)` cone `Q` and PSD `H` of rank `3`, any
nontrivial linear cokernel (or transposed right kernel) `Λ` yields **`HasRankLe T 8`**. -/
theorem r3_rankThree_cofactor_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (h210 : IsSignature210 Q)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : H.rank = 3)
    (hlin :
      (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
        τ ≠ 0 ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) ∨
      (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
        τ ≠ 0 ∧ ∀ x, leafMatrix T x *ᵥ (Λ *ᵥ x) = (x ⬝ᵥ (Q *ᵥ x)) • τ)) : HasRankLe T 8 := by
  have hQ0 : Q ≠ 0 := signature210_ne_zero Q h210
  have hclose : ∀ (S : Tensor3 ℝ 4 4 4) (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      (∀ x, (leafMatrix S x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x))) →
      τ ≠ 0 → (∀ x, (Λ *ᵥ x) ᵥ* leafMatrix S x = (x ⬝ᵥ (Q *ᵥ x)) • τ) → HasRankLe S 8 := by
    intro S Λ τ hSdet hτ hcok
    have hker := totIso_finrank_le_two_of_signature210 Q h210 (LinearMap.ker Λ.mulVecLin)
      fun x hx => leaf_cokernel_kernel_isotropic S Λ τ hτ (fun z => z ⬝ᵥ (Q *ᵥ z)) hcok x hx
    have hΛge : 2 ≤ Λ.rank := by
      have he := Λ.mulVecLin.finrank_range_add_finrank_ker
      change Λ.rank + _ = _ at he; simp only [Module.finrank_pi, Fintype.card_fin] at he; omega
    have hΛle : Λ.rank ≤ 4 := by simpa using Λ.rank_le_card_height
    have hcases : Λ.rank = 2 ∨ Λ.rank = 3 ∨ Λ.rank = 4 := by omega
    rcases hcases with h2 | h3 | h4
    · exact lemma_R_rankTwo_zeroCorner S Λ τ (fun x => x ⬝ᵥ (Q *ᵥ x)) h2 hcok
    · exact lemma_R_linear_degenerateQ_hasRankLe_eight S Λ Q H τ hSdet hQ hQ0 hH hHpsd (by omega) hτ h3 hcok
    · exact absurd hHrank (lemma_R_skew_rankPhi_ne_three S Λ Q H τ hSdet hQ hQ0 hH hHpsd hτ
        (det_ne_zero_of_rank_eq_four Λ h4) hcok)
  rcases hlin with ⟨Λ, τ, hτ, hcok⟩ | ⟨Λ, τ, hτ, hker⟩
  · exact hclose T Λ τ hdet hτ hcok
  · let U : Tensor3 ℝ 4 4 4 := fun k => (T k)ᵀ
    have hU (x : Fin 4 → ℝ) : leafMatrix U x = (leafMatrix T x)ᵀ := by
      simp [U, leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]
    simpa [U] using hasRankLe_transpose (hclose U Λ τ (fun x => by rw [hU, Matrix.det_transpose, hdet])
      hτ (fun x => by rw [hU, Matrix.vecMul_transpose]; exact hker x))

/-- **Fable Audit #84 note (`rank Φ = 3`, `Φ(v₀) = 0`):**
For a signature `(2, 1, 0)` cone `Q` and PSD `H` of rank `3`, unique factorization excludes
both a real linear factor `(C3.3)` and a rank-≤-2 cofactor `(C3.5)`, so any R60 Proposition C3
dichotomy forces a rank-≤-1 contraction and hence **`HasRankLe T 8`**. -/
theorem r3_rankThree_phiZero_excludes_C33_C35_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (h210 : IsSignature210 Q)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : H.rank = 3)
    (hc3 :
      (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (leafMatrix T c).rank ≤ 1) ∨
      (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (leafMatrix (modeA T) c).rank ≤ 1) ∨
      (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (leafMatrix (modeB T) c).rank ≤ 1) ∨
      (∃ ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ, ℓ ≠ 0 ∧ ∀ x, ℓ x = 0 → (leafMatrix T x).det = 0) ∨
      (∃ K : Matrix (Fin 4) (Fin 4) ℝ, K.IsSymm ∧ K.rank ≤ 2 ∧
        ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (K *ᵥ x)))) : HasRankLe T 8 := by
  have hQ0 : Q ≠ 0 := signature210_ne_zero Q h210
  rcases hc3 with ⟨c, hc, hr⟩ | ⟨c, hc, hr⟩ | ⟨c, hc, hr⟩ | ⟨ℓ, hℓ, hvan⟩ | ⟨K, hKsym, hKrank, hKdet⟩
  · exact rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1 T c hc hr
  · exact rank_le_eight_of_modeA_combination_of_bound maxrank_real_443_eq_seven.1 T c hc hr
  · exact rank_le_eight_of_modeB_combination_of_bound maxrank_real_443_eq_seven.1 T c hc hr
  · exfalso
    have hℓ_surj : LinearMap.range ℓ = ⊤ := by
      obtain ⟨w₀, hw₀⟩ : ∃ w₀, ℓ w₀ ≠ 0 := by by_contra h; push Not at h; exact hℓ (LinearMap.ext h)
      exact eq_top_iff.mpr fun r _ => ⟨(r / ℓ w₀) • w₀, by simp [div_mul_cancel₀ _ hw₀]⟩
    have hkerℓ : Module.finrank ℝ (LinearMap.ker ℓ) = 3 := by
      have he := ℓ.finrank_range_add_finrank_ker
      rw [hℓ_surj, finrank_top, Module.finrank_self, Module.finrank_pi, Fintype.card_fin] at he; omega
    have hkerH : Module.finrank ℝ (LinearMap.ker H.mulVecLin) = 1 := finrank_ker_eq_of_rank H 3 hHrank
    obtain ⟨y, hyℓ, hHy⟩ : ∃ y ∈ LinearMap.ker ℓ, H *ᵥ y ≠ 0 := by
      by_contra h; push Not at h
      have hdim := Submodule.finrank_mono (show LinearMap.ker ℓ ≤ LinearMap.ker H.mulVecLin from h)
      rw [hkerℓ, hkerH] at hdim; omega
    have hiso : ∀ x ∈ LinearMap.ker ℓ, x ⬝ᵥ (Q *ᵥ x) = 0 := fun x hxℓ => by
      by_cases hHx : H *ᵥ x = 0
      · have hqt (t : ℝ) (ht : t ≠ 0) : (x + t • y) ⬝ᵥ (Q *ᵥ (x + t • y)) = 0 := by
          have h0 := hvan (x + t • y) (by rw [map_add, map_smul, hxℓ, hyℓ]; simp); rw [hdet] at h0
          exact (mul_eq_zero.mp h0).resolve_right fun hdot => by
            have hHz := psd_mulVec_eq_zero_of_dot_eq_zero H hH hHpsd hdot
            rw [Matrix.mulVec_add, Matrix.mulVec_smul, hHx, zero_add] at hHz
            exact hHy ((smul_eq_zero.mp hHz).resolve_left ht)
        have hexp (t : ℝ) : (x + t • y) ⬝ᵥ (Q *ᵥ (x + t • y)) =
            x ⬝ᵥ (Q *ᵥ x) + 2 * t * (x ⬝ᵥ (Q *ᵥ y)) + t ^ 2 * (y ⬝ᵥ (Q *ᵥ y)) := by
          have hsym : y ⬝ᵥ (Q *ᵥ x) = x ⬝ᵥ (Q *ᵥ y) := by
            rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hQ.eq, dotProduct_comm]
          simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
            dotProduct_smul, smul_dotProduct, smul_eq_mul, hsym]; ring
        have h1 := hqt 1 one_ne_zero; have hm1 := hqt (-1) (by norm_num); have h2 := hqt 2 two_ne_zero
        rw [hexp] at h1 hm1 h2; linarith
      · have h0 := hvan x hxℓ; rw [hdet] at h0
        exact (mul_eq_zero.mp h0).resolve_right fun hdot =>
          hHx (psd_mulVec_eq_zero_of_dot_eq_zero H hH hHpsd hdot)
    have := totIso_finrank_le_two_of_signature210 Q h210 (LinearMap.ker ℓ) hiso; omega
  · exfalso
    have hdiff := eq_zero_of_quad_mul_eq_zero Q hQ hQ0 (fun x => x ⬝ᵥ (H *ᵥ x) - x ⬝ᵥ (K *ᵥ x))
      (fun x v => by simp only [dotProduct, Matrix.mulVec, Fin.sum_univ_four, Pi.add_apply,
        Pi.smul_apply, smul_eq_mul]; fun_prop)
      (fun x => by have h1 := hdet x; rw [hKdet x] at h1; linear_combination h1.symm)
    rw [symm_eq_of_quad_eq H K hH hKsym fun x => sub_eq_zero.mp (hdiff x)] at hHrank; omega

/-- **R62 §6.3 eq. `(6.4)` — R3 `rank Φ = 4` complete closure:**
For signature `(2, 1, 0)` cone `Q` and PSD `H` of rank `4`, `rank Λ = 2` closes by zero corner,
`rank Λ = 3` by degenerate-`Q` R-linear, and `rank Λ = 4` by the explicit 4R pencil of the
quaternion cone `(6.4)` (`nonSymmetric_cone_VB_hasRankLe_eight`), giving **`HasRankLe T 8`**. -/
theorem r3_rankFour_cofactor_cases_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (h210 : IsSignature210 Q)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : H.rank = 4)
    (hcase :
      (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
        τ ≠ 0 ∧ Λ.rank ≤ 3 ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) ∨
      (∃ (g₁ g₂ g₃ p₁ p₂ p₃ : ℝ), 0 < g₁ ∧ 0 < g₂ ∧ 0 < g₃ ∧
        (HasRankLe (quatModelGeneral (coneSkewB g₁ g₂ g₃ p₁ p₂ p₃)) 8 → HasRankLe T 8))) :
    HasRankLe T 8 := by
  rcases hcase with ⟨Λ, τ, hτ, hΛle3, hcok⟩ | ⟨g₁, g₂, g₃, p₁, p₂, p₃, hg₁, hg₂, hg₃, htrans⟩
  · have hker := totIso_finrank_le_two_of_signature210 Q h210 (LinearMap.ker Λ.mulVecLin)
      fun x hx => leaf_cokernel_kernel_isotropic T Λ τ hτ (fun z => z ⬝ᵥ (Q *ᵥ z)) hcok x hx
    have hΛge : 2 ≤ Λ.rank := by
      have he := Λ.mulVecLin.finrank_range_add_finrank_ker
      change Λ.rank + _ = _ at he; simp only [Module.finrank_pi, Fintype.card_fin] at he; omega
    rcases (show Λ.rank = 2 ∨ Λ.rank = 3 by omega) with h2 | h3
    · exact lemma_R_rankTwo_zeroCorner T Λ τ (fun x => x ⬝ᵥ (Q *ᵥ x)) h2 hcok
    · exact lemma_R_linear_degenerateQ_hasRankLe_eight T Λ Q H τ hdet hQ
        (signature210_ne_zero Q h210) hH hHpsd (by omega) hτ h3 hcok
  · exact htrans (nonSymmetric_cone_VB_hasRankLe_eight g₁ g₂ g₃ p₁ p₂ p₃ hg₁ hg₂ hg₃)

/-- **R62 §6.3 + Fable Audit #84 Target 2 Repair — R3 `rank Φ = 2`:**
Connects the canonical rank-2 PSD skew-net cone `rankTwoNetTensor Q E` (`IsSignature210 Q`,
`Eᵀ = -E`) directly to `rankTwoNet_singularG_r43_hypothesis` (singular `G`),
`modeSwitched_signature210_at_most_one_affine_singular` (unconditional for all `(2, 1, 0)`),
and `modeSwitched_only_singular_point_skewA_of_31_or_210RadInH` +
`modeSwitched_signChanging_of_31_or_210RadInH` (Fable's repair of the `Φ(v₀) = 0` sub-branch). -/
theorem r3_rankTwo_cofactor_closure_and_repair
    (Q E : Matrix (Fin 4) (Fin 4) ℝ) (hQ : Q.IsSymm) (hE : Eᵀ = -E) (h210 : IsSignature210 Q) :
    ((topLeftBlock (Q + E)).det = 0 →
      let V : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ) :=
        Submodule.span ℝ (Set.range (modeB (rankTwoNetTensor Q E)))
      skewA ∈ V ∧ skewA.rank = 2 ∧
      ∃ k : Fin 4 → ℝ, k ≠ 0 ∧ k 2 = 0 ∧ k 3 = 0 ∧ skewA *ᵥ k = 0 ∧
        (∀ X ∈ V, X *ᵥ k ∈ LinearMap.range skewA.mulVecLin) ∧
        (∀ y ∈ LinearMap.range skewA.mulVecLin, ∃ X ∈ V, X *ᵥ k = y)) ∧
    ((topLeftBlock (Q + E)).det ≠ 0 →
      (∀ μ₁ ν₁ η₁ μ₂ ν₂ η₂ : ℝ,
        LeafModeSingular (modeB (rankTwoNetTensor Q E)) ![1, μ₁, ν₁, η₁] →
        LeafModeSingular (modeB (rankTwoNetTensor Q E)) ![1, μ₂, ν₂, η₂] →
        μ₁ = μ₂ ∧ ν₁ = ν₂ ∧ η₁ = η₂) ∧
      ((∀ x : Fin 4 → ℝ, Q *ᵥ x = 0 → x 2 = 0 ∧ x 3 = 0) →
        (∀ p : Fin 4 → ℝ, LeafModeSingular (modeB (rankTwoNetTensor Q E)) p →
          p = p 1 • ![0, 1, 0, 0]) ∧
        (∃ p : Fin 4 → ℝ, (leafMatrix (modeB (rankTwoNetTensor Q E)) p).det < 0))) := by
  refine ⟨fun hG0 => rankTwoNet_singularG_r43_hypothesis Q E hG0, fun hG => ⟨?_, ?_⟩⟩
  · exact modeSwitched_signature210_at_most_one_affine_singular Q E hQ hE hG h210
  · intro hrad
    exact ⟨modeSwitched_only_singular_point_skewA_of_31_or_210RadInH Q E hQ hE hG (Or.inr ⟨h210, hrad⟩),
      modeSwitched_signChanging_of_31_or_210RadInH Q E hQ hE hG (Or.inr ⟨h210, hrad⟩)⟩

end Maxrank444.Real
