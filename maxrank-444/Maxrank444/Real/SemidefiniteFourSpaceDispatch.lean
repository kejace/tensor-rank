module

public import Maxrank444.Real.RealQuarticFactorizationDispatch
public import Maxrank444.Real.SemidefiniteTripleTransferAndLeafSSealed
import Maxrank444.Real.DivisionFourSpaceRank8Theorem
import Maxrank444.Real.DivisionEverywhereRepeatedRank8
import Maxrank444.Real.EverywhereRepeated31Rank8
import Maxrank444.Real.IdenticallySingularReal444
import Maxrank444.Real.QuadraticIdentityERComplete
import Maxrank444.Real.QuaternionOvaloidClosure
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

/-!
# Semidefinite 4-Space Branch Dispatch

Formalizes the complete branch dispatch for `IsSemidefiniteDet T`:
1. Sign normalization (`hasRankLe_rowNeg`, `isSemidefiniteDet_reduce_nonneg`): negating row `0`
   of every slice negates `(leafMatrix T x).det` for all `x` while preserving `HasRankLe T r`.
2. Division / identically singular closures (`nonnegDet_no_real_zeros_hasRankLe_eight`,
   `nonnegDet_hasRankLe_eight_or_withZeros`).
3. Degenerate semidefinite closures (`degenerate_semidefinite_hasRankLe_eight`): rank-≤-1 slice,
   singular hyperplane / 3-space, or infinite projective rank-≤-2 locus in any mode.
4. Nonnegative monic quartic spectral trichotomy (`nonneg_monic_quartic_trichotomy`,
   `nonnegDet_normalized_spectral_trichotomy`): every normalized nonnegative-det 4-space is
   either `IsEverywhereRepeatedNormalized`, `HasSimple0R2CSlice`, or `HasDoubleZeroSlice`.
5. Leaf S exterior double point & positive-Pfaffian simple `0R+2C` bridges to `TheoremKSealed`.
6. Top-level `semidefinite_fourSpace_dispatch` & `semidefinite_fourSpace_hasRankLe_eight_of_closures`
   routing ER cleanly into `IsEverywhereRepeatedNormalized` (ready for `ER2MasterClosure`).
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial

/-! ### Section 1: Sign Normalization (`rowNegMatrix`, `hasRankLe_rowNeg`) -/

/-- The `4 × 4` involution negating row `0` and fixing rows `1, 2, 3`. -/
def rowNegMatrix : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![(-1 : ℝ), 1, 1, 1]
/-- Tensor obtained by multiplying row `0` of every frontal slice by `-1`. -/
def rowNegTensor (T : Tensor3 ℝ 4 4 4) : Tensor3 ℝ 4 4 4 := fun k => rowNegMatrix * T k

theorem rowNegMatrix_det : rowNegMatrix.det = -1 := by
  simp [rowNegMatrix, Matrix.det_diagonal, Fin.prod_univ_four]
theorem rowNegMatrix_mul_self : rowNegMatrix * rowNegMatrix = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    norm_num [rowNegMatrix, Matrix.mul_apply, Fin.sum_univ_four]
theorem rowNegTensor_involutive (T : Tensor3 ℝ 4 4 4) : rowNegTensor (rowNegTensor T) = T := by
  funext k; simp [rowNegTensor, ← Matrix.mul_assoc, rowNegMatrix_mul_self]
theorem leafMatrix_rowNegTensor (T : Tensor3 ℝ 4 4 4) (x : Fin 4 → ℝ) :
    leafMatrix (rowNegTensor T) x = rowNegMatrix * leafMatrix T x := by
  simp [leafMatrix, rowNegTensor, Matrix.mul_sum]
/-- Negating row `0` of every slice negates `(leafMatrix T x).det` for all `x`. -/
theorem det_leafMatrix_rowNegTensor (T : Tensor3 ℝ 4 4 4) (x : Fin 4 → ℝ) :
    (leafMatrix (rowNegTensor T) x).det = -(leafMatrix T x).det := by
  rw [leafMatrix_rowNegTensor, Matrix.det_mul, rowNegMatrix_det, neg_one_mul]
/-- Multiplying row `0` of every slice by `-1` preserves `HasRankLe · r`. -/
theorem hasRankLe_rowNeg (T : Tensor3 ℝ 4 4 4) (r : ℕ) :
    HasRankLe (rowNegTensor T) r ↔ HasRankLe T r :=
  ⟨fun h => rowNegTensor_involutive T ▸ hasRankLe_mul_left rowNegMatrix h,
   hasRankLe_mul_left rowNegMatrix⟩

/-- Sign normalization: `IsSemidefiniteDet T` reduces via `S ∈ {1, rowNegMatrix}` to `∀ x, 0 ≤ det`. -/
theorem isSemidefiniteDet_reduce_nonneg (T : Tensor3 ℝ 4 4 4) (hS : IsSemidefiniteDet T) :
    ∃ S : Matrix (Fin 4) (Fin 4) ℝ, S.det ≠ 0 ∧
      (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix (fun k => S * T k) x).det) ∧
      (HasRankLe (fun k => S * T k) 8 → HasRankLe T 8) := by
  rcases hS with hpos | hneg
  · exact ⟨1, by simp, fun x => by simpa [leafMatrix] using hpos x, fun h => by simpa using h⟩
  · refine ⟨rowNegMatrix, by rw [rowNegMatrix_det]; norm_num, fun x => ?_, (hasRankLe_rowNeg T 8).mp⟩
    change 0 ≤ (leafMatrix (rowNegTensor T) x).det
    rw [det_leafMatrix_rowNegTensor]; exact neg_nonneg.mpr (hneg x)

/-- Sign-normalization reduction principle for proving `HasRankLe T 8` on semidefinite tensors. -/
theorem hasRankLe_eight_of_isSemidefiniteDet (T : Tensor3 ℝ 4 4 4) (hS : IsSemidefiniteDet T)
    (hnonneg : ∀ T' : Tensor3 ℝ 4 4 4,
      (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T' x).det) → HasRankLe T' 8) : HasRankLe T 8 := by
  obtain ⟨S, _, hnn, hback⟩ := isSemidefiniteDet_reduce_nonneg T hS
  exact hback (hnonneg (fun k => S * T k) hnn)

/-! ### Section 2: No Real Zeros (Division) and Identically Singular Closures -/

/-- A nonnegative-determinant 4-space that is neither identically singular nor division. -/
def IsNonnegDetWithZeros (T : Tensor3 ℝ 4 4 4) : Prop :=
  (∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T x).det) ∧
  (∃ x₀ : Fin 4 → ℝ, 0 < (leafMatrix T x₀).det) ∧
  (∃ z₀ : Fin 4 → ℝ, z₀ ≠ 0 ∧ (leafMatrix T z₀).det = 0)

/-- Strictly positive definite 4-spaces (`∀ x ≠ 0, 0 < det`) have real rank at most 8. -/
theorem nonnegDet_no_real_zeros_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (hpos : ∀ x : Fin 4 → ℝ, x ≠ 0 → 0 < (leafMatrix T x).det) : HasRankLe T 8 :=
  Div443.real_division_fourSpace_hasRankLe_eight T fun c hc => (hpos c hc).ne'
/-- Any semidefinite 4-space with no nonzero real determinant zeros has rank at most 8. -/
theorem semidefiniteDet_no_real_zeros_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (hnozero : ∀ x : Fin 4 → ℝ, x ≠ 0 → (leafMatrix T x).det ≠ 0) : HasRankLe T 8 :=
  Div443.real_division_fourSpace_hasRankLe_eight T hnozero
/-- Identically singular 4-spaces have real rank at most 8. -/
theorem nonnegDet_all_zero_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (hzero : ∀ x : Fin 4 → ℝ, (leafMatrix T x).det = 0) : HasRankLe T 8 :=
  identically_singular_real_444_hasRankLe_eight T hzero

/-- Every nonnegative-determinant 4-space either closes immediately (`HasRankLe T 8`) or
satisfies `IsNonnegDetWithZeros T`. -/
theorem nonnegDet_hasRankLe_eight_or_withZeros (T : Tensor3 ℝ 4 4 4)
    (hnn : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T x).det) :
    HasRankLe T 8 ∨ IsNonnegDetWithZeros T := by
  by_cases hall0 : ∀ x : Fin 4 → ℝ, (leafMatrix T x).det = 0
  · exact Or.inl (nonnegDet_all_zero_hasRankLe_eight T hall0)
  by_cases hdiv : ∀ x : Fin 4 → ℝ, x ≠ 0 → (leafMatrix T x).det ≠ 0
  · exact Or.inl (semidefiniteDet_no_real_zeros_hasRankLe_eight T hdiv)
  push Not at hall0 hdiv; obtain ⟨x₀, hx₀⟩ := hall0; obtain ⟨z₀, hz₀_ne, hz₀⟩ := hdiv
  exact Or.inr ⟨hnn, ⟨x₀, lt_of_le_of_ne (hnn x₀) hx₀.symm⟩, ⟨z₀, hz₀_ne, hz₀⟩⟩

/-! ### Section 3: Low-Rank, Singular 3-Space, and Infinite Rank-≤-2 Closures -/

/-- Degenerate semidefinite configurations closing immediately to `HasRankLe T 8`. -/
def IsDegenerateSemidefinite (T : Tensor3 ℝ 4 4 4) : Prop :=
  (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (leafMatrix T c).rank ≤ 1) ∨
  (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (∑ k, c k • modeA T k).rank ≤ 1) ∨
  (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (∑ k, c k • modeB T k).rank ≤ 1) ∨
  (∃ φ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ, ∀ x : Fin 4 → ℝ, φ x = 0 → (leafMatrix T x).det = 0) ∨
  HasSingularPlaneInSomeMode T ∨
  HasInfiniteProjectiveRankLeTwoLocus T ∨
  HasInfiniteProjectiveRankLeTwoLocus (modeA T) ∨
  HasInfiniteProjectiveRankLeTwoLocus (modeB T)

/-- A nonzero rank-≤-1 contraction in any mode implies `HasRankLe T 8`. -/
theorem rankLeOne_any_mode_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (h : (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (leafMatrix T c).rank ≤ 1) ∨
      (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (∑ k, c k • modeA T k).rank ≤ 1) ∨
      (∃ c : Fin 4 → ℝ, c ≠ 0 ∧ (∑ k, c k • modeB T k).rank ≤ 1)) : HasRankLe T 8 := by
  rcases h with ⟨c, hc, hr⟩ | ⟨c, hc, hr⟩ | ⟨c, hc, hr⟩
  · exact rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1 T c hc hr
  · exact rank_le_eight_of_modeA_combination_of_bound maxrank_real_443_eq_seven.1 T c hc hr
  · exact rank_le_eight_of_modeB_combination_of_bound maxrank_real_443_eq_seven.1 T c hc hr

/-- Any singular hyperplane `ker φ` in frontal slice space implies `HasRankLe T 8`. -/
theorem singular_hyperplane_hasRankLe_eight (T : Tensor3 ℝ 4 4 4) (φ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ)
    (hker : ∀ x : Fin 4 → ℝ, φ x = 0 → (leafMatrix T x).det = 0) : HasRankLe T 8 :=
  singularPlane_linearFactor_hasRankLe_eight_of_plane_bound
    singularThreeSpace_hasRankLe_eight_unconditional T φ hker

/-- Infinitely many projectively distinct rank-≤-2 slices in any mode imply `HasRankLe T 8`. -/
theorem infinite_rankLeTwo_any_mode_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (h : HasInfiniteProjectiveRankLeTwoLocus T ∨
      HasInfiniteProjectiveRankLeTwoLocus (modeA T) ∨
      HasInfiniteProjectiveRankLeTwoLocus (modeB T)) : HasRankLe T 8 := by
  rcases h with h1 | h2 | h3
  · exact rank_le_eight_of_infinite_rankLeTwo_locus_unconditional T h1
  · exact hasRankLe_modeA (hasRankLe_modeA
      (rank_le_eight_of_infinite_rankLeTwo_locus_unconditional (modeA T) h2))
  · exact hasRankLe_modeB (rank_le_eight_of_infinite_rankLeTwo_locus_unconditional (modeB T) h3)

theorem degenerate_semidefinite_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (h : IsDegenerateSemidefinite T) : HasRankLe T 8 := by
  rcases h with h1 | h2 | h3 | ⟨φ, hφ⟩ | hsp | hi1 | hi2 | hi3
  · exact rankLeOne_any_mode_hasRankLe_eight T (Or.inl h1)
  · exact rankLeOne_any_mode_hasRankLe_eight T (Or.inr (Or.inl h2))
  · exact rankLeOne_any_mode_hasRankLe_eight T (Or.inr (Or.inr h3))
  · exact singular_hyperplane_hasRankLe_eight T φ hφ
  · exact full_mode_invariant_plane_hasRankLe_eight_unconditional T hsp
  · exact infinite_rankLeTwo_any_mode_hasRankLe_eight T (Or.inl hi1)
  · exact infinite_rankLeTwo_any_mode_hasRankLe_eight T (Or.inr (Or.inl hi2))
  · exact infinite_rankLeTwo_any_mode_hasRankLe_eight T (Or.inr (Or.inr hi3))

/-! ### Section 4: Nonnegative Monic Quartic Trichotomy & Everywhere-Repeated (`ER`) Predicate -/

/-- A normalized 4-space `T` (`1 ∈ span T`) is **Everywhere-Repeated (ER)** if every slice's
characteristic polynomial is the square of a monic real quadratic. -/
def IsEverywhereRepeatedNormalized (T : Tensor3 ℝ 4 4 4) : Prop :=
  (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T) ∧
  ∀ x : Fin 4 → ℝ, ∃ α β : ℝ,
    (leafMatrix T x).charpoly = (Polynomial.X ^ 2 + Polynomial.C α * Polynomial.X + Polynomial.C β) ^ 2
/-- `T` admits a simple `0R+2C` frontal combination conjugate to `spectralBlocks a b c d`. -/
def HasSimple0R2CSlice (T : Tensor3 ℝ 4 4 4) : Prop :=
  ∃ (x : Fin 4 → ℝ) (a b c d : ℝ) (P : Matrix (Fin 4) (Fin 4) ℝ),
    0 < b ∧ 0 < d ∧ (a ≠ c ∨ b ≠ d) ∧ P.det ≠ 0 ∧
    P⁻¹ * leafMatrix T x * P = Div443.spectralBlocks a b c d
/-- `T` admits a singular frontal combination with characteristic polynomial `t² q(t)` (`q > 0`). -/
def HasDoubleZeroSlice (T : Tensor3 ℝ 4 4 4) : Prop :=
  ∃ x : Fin 4 → ℝ, Div443.HasDoubleZeroCharpoly (leafMatrix T x)

private theorem monic_quad_form (q : Polynomial ℝ) (hdeg : q.natDegree = 2) (hmon : q.Monic) :
    q = Polynomial.X ^ 2 + Polynomial.C (q.coeff 1) * Polynomial.X + Polynomial.C (q.coeff 0) := by
  apply Polynomial.funext; intro t; rw [Polynomial.eval_eq_sum_range' (n := 3) (by omega)]
  have hlc : q.coeff 2 = 1 := by rw [← hdeg]; exact hmon.coeff_natDegree
  simp [Finset.sum_range_succ, hlc]; ring

private theorem nonneg_monic_quadratic_cases (q : Polynomial ℝ)
    (hdeg : q.natDegree = 2) (hmon : q.Monic) (hnn : ∀ t : ℝ, 0 ≤ q.eval t) :
    (∃ r : ℝ, q = (Polynomial.X - Polynomial.C r) ^ 2) ∨ (∀ t : ℝ, 0 < q.eval t) := by
  have hform := monic_quad_form q hdeg hmon; let b := q.coeff 1; let c := q.coeff 0
  have hdisc : 0 ≤ 4 * c - b ^ 2 := by
    have hv := hnn (-b / 2); rw [hform] at hv
    simp only [eval_add, eval_pow, eval_mul, eval_X, eval_C] at hv; nlinarith
  rcases eq_or_lt_of_le hdisc with h0 | hpos
  · exact Or.inl ⟨-b / 2, by apply Polynomial.funext; intro t; rw [hform]; simp; nlinarith⟩
  · exact Or.inr fun t => by rw [hform]; simp; nlinarith [sq_nonneg (2 * t + b)]

private theorem eval_map_ofReal_star_aux (p : Polynomial ℝ) (z : ℂ) :
    (p.map Complex.ofRealHom).eval (star z) = star ((p.map Complex.ofRealHom).eval z) := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simp only [Polynomial.map_add, Polynomial.eval_add, star_add, hp, hq]
  | monomial n a => simp [Polynomial.map_monomial]

private theorem quad_map_ofReal_uhp (m : ℂ) :
    (Polynomial.X ^ 2 - Polynomial.C (2 * m.re) * Polynomial.X +
      Polynomial.C (Complex.normSq m)).map Complex.ofRealHom =
      (Polynomial.X - Polynomial.C m) * (Polynomial.X - Polynomial.C (star m)) := by
  apply Polynomial.funext; intro z
  have hsq : m * star m = (Complex.normSq m : ℂ) := by rw [Complex.star_def, Complex.mul_conj]
  have hsum : m + star m = ((2 * m.re : ℝ) : ℂ) := Complex.ext (by simp; ring) (by simp)
  simp only [Polynomial.eval_map, Polynomial.eval₂_add, Polynomial.eval₂_sub,
    Polynomial.eval₂_mul, Polynomial.eval₂_X_pow, Polynomial.eval₂_C, Polynomial.eval₂_X,
    Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C,
    Complex.ofRealHom_eq_coe]
  linear_combination z * hsum - hsq

private theorem sign_change_impossible {g : Polynomial ℝ} {r : ℝ}
    (hnn : ∀ t : ℝ, 0 ≤ (t - r) * g.eval t) : g.eval r = 0 := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · obtain ⟨ε, hε, hb⟩ := Metric.eventually_nhds_iff.mp ((g.continuous.tendsto r).eventually (isOpen_Iio.mem_nhds hlt))
    have h1 : g.eval (r + ε / 2) < 0 := hb (by rw [Real.dist_eq]; simp [abs_of_pos (half_pos hε)]; linarith)
    have h2 := hnn (r + ε / 2); nlinarith [half_pos hε]
  · obtain ⟨ε, hε, hb⟩ := Metric.eventually_nhds_iff.mp ((g.continuous.tendsto r).eventually (isOpen_Ioi.mem_nhds hgt))
    have h1 : 0 < g.eval (r - ε / 2) := hb (by rw [Real.dist_eq]; simp [abs_of_pos (half_pos hε)]; linarith)
    have h2 := hnn (r - ε / 2); nlinarith [half_pos hε]

/-- **Nonnegative Monic Quartic Trichotomy**: every monic real degree-4 polynomial with
`∀ r : ℝ, 0 ≤ p.eval r` is either `(X² + α X + β)²`, `(X - r)² q` (`q > 0`), or simple `0R+2C`. -/
theorem nonneg_monic_quartic_trichotomy (p : Polynomial ℝ)
    (hdeg : p.natDegree = 4) (hmon : p.Monic) (hnn : ∀ r : ℝ, 0 ≤ p.eval r) :
    (∃ α β : ℝ, p = (Polynomial.X ^ 2 + Polynomial.C α * Polynomial.X + Polynomial.C β) ^ 2) ∨
    (∃ (r : ℝ) (q : Polynomial ℝ), q.natDegree = 2 ∧ q.Monic ∧ (∀ t : ℝ, 0 < q.eval t) ∧
      p = (Polynomial.X - Polynomial.C r) ^ 2 * q) ∨
    (∃ m₁ m₂ : ℂ, 0 < m₁.im ∧ 0 < m₂.im ∧ m₁ ≠ m₂ ∧
      p.map Complex.ofRealHom =
        (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
        (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂))) := by
  by_cases hroot : ∃ r : ℝ, p.eval r = 0
  · obtain ⟨r, hr⟩ := hroot; obtain ⟨g, hpg⟩ := Polynomial.dvd_iff_isRoot.mpr hr
    have hX_mon : (Polynomial.X - Polynomial.C r).Monic := Polynomial.monic_X_sub_C r
    have hgr : g.eval r = 0 := sign_change_impossible fun t => by
      have ht := hnn t; rw [hpg, Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C] at ht; exact ht
    obtain ⟨q, hgq⟩ := Polynomial.dvd_iff_isRoot.mpr hgr
    have hpq : p = (Polynomial.X - Polynomial.C r) ^ 2 * q := by rw [hpg, hgq]; ring
    have hq_mon : q.Monic := (hX_mon.pow 2).of_mul_monic_left (hpq ▸ hmon)
    have hq_deg : q.natDegree = 2 := by
      have h := congrArg Polynomial.natDegree hpq
      rw [hdeg, Polynomial.natDegree_mul (hX_mon.pow 2).ne_zero hq_mon.ne_zero,
        Polynomial.natDegree_pow, Polynomial.natDegree_X_sub_C] at h; omega
    have hq_nn : ∀ t : ℝ, 0 ≤ q.eval t := fun t => by
      by_cases ht : t = r
      · subst ht
        have h0 : Filter.Tendsto (fun n : ℕ => t + 1 / ((n : ℝ) + 1)) Filter.atTop (nhds t) := by
          simpa using tendsto_const_nhds.add (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
        refine ge_of_tendsto ((q.continuous.tendsto t).comp h0) (Filter.Eventually.of_forall fun n => ?_)
        have h1 := hnn (t + 1 / ((n : ℝ) + 1))
        rw [hpq, Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_sub,
          Polynomial.eval_X, Polynomial.eval_C, add_sub_cancel_left] at h1
        exact nonneg_of_mul_nonneg_right h1 (by positivity)
      · have h1 := hnn t
        rw [hpq, Polynomial.eval_mul, Polynomial.eval_pow, Polynomial.eval_sub,
          Polynomial.eval_X, Polynomial.eval_C] at h1
        exact nonneg_of_mul_nonneg_right h1 (sq_pos_of_ne_zero (sub_ne_zero.mpr ht))
    rcases nonneg_monic_quadratic_cases q hq_deg hq_mon hq_nn with ⟨r₂, rfl⟩ | hq_pos
    · exact Or.inl ⟨-(r + r₂), r * r₂, by apply Polynomial.funext; intro t; rw [hpq]; simp; ring⟩
    · exact Or.inr (Or.inl ⟨r, q, hq_deg, hq_mon, hq_pos, hpq⟩)
  · push Not at hroot
    have hdeg_c : (p.map Complex.ofRealHom).degree ≠ 0 := by
      rw [Polynomial.degree_map_eq_of_injective Complex.ofReal_injective,
        Polynomial.degree_eq_natDegree hmon.ne_zero, hdeg]; decide
    obtain ⟨z₁, hz₁⟩ := IsAlgClosed.exists_root (p.map Complex.ofRealHom) hdeg_c
    rw [Polynomial.IsRoot] at hz₁
    have hz₁_im : z₁.im ≠ 0 := fun him => by
      have hzr : z₁ = Complex.ofRealHom z₁.re := Complex.ext rfl (by simpa using him)
      rw [hzr, Polynomial.eval_map_apply] at hz₁
      exact hroot z₁.re (Complex.ofReal_eq_zero.mp hz₁)
    let m₁ : ℂ := if 0 < z₁.im then z₁ else star z₁
    have hm₁_pos : 0 < m₁.im := by
      dsimp [m₁]; split_ifs with h
      · exact h
      · simp; exact lt_of_le_of_ne (le_of_not_gt h) hz₁_im
    have hm₁_rt : (p.map Complex.ofRealHom).eval m₁ = 0 := by
      dsimp [m₁]; split_ifs with h
      · exact hz₁
      · rw [← Complex.star_def, eval_map_ofReal_star_aux, hz₁, star_zero]
    let q₁ : Polynomial ℝ :=
      Polynomial.X ^ 2 - Polynomial.C (2 * m₁.re) * Polynomial.X + Polynomial.C (Complex.normSq m₁)
    have hq₁_map := quad_map_ofReal_uhp m₁
    have hq₁_deg : q₁.natDegree = 2 := by
      have := congrArg Polynomial.natDegree hq₁_map
      rw [Polynomial.natDegree_map_eq_of_injective Complex.ofReal_injective,
        Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero _) (Polynomial.X_sub_C_ne_zero _),
        Polynomial.natDegree_X_sub_C, Polynomial.natDegree_X_sub_C] at this; exact this
    have hq₁_mon : q₁.Monic := by
      rw [Polynomial.Monic, Polynomial.leadingCoeff, hq₁_deg]; simp [q₁, Polynomial.coeff_X_pow]
    have hdvd_c : q₁.map Complex.ofRealHom ∣ p.map Complex.ofRealHom := by
      rw [hq₁_map]
      have hne_c : m₁ ≠ star m₁ := fun h => by have := congrArg Complex.im h; simp at this; linarith
      exact (Polynomial.isCoprime_X_sub_C_of_isUnit_sub (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hne_c))).mul_dvd
        (Polynomial.dvd_iff_isRoot.mpr hm₁_rt)
        (Polynomial.dvd_iff_isRoot.mpr (by rw [Polynomial.IsRoot, eval_map_ofReal_star_aux, hm₁_rt, star_zero]))
    have hq₁_dvd : q₁ ∣ p := (Polynomial.modByMonic_eq_zero_iff_dvd hq₁_mon).mp <|
      Polynomial.map_injective Complex.ofRealHom Complex.ofReal_injective <| by
        simpa [Polynomial.map_modByMonic _ hq₁_mon, Polynomial.modByMonic_eq_zero_iff_dvd (hq₁_mon.map _)] using hdvd_c
    obtain ⟨q₂, hq₂_eq⟩ := hq₁_dvd
    have hq₂_mon : q₂.Monic := hq₁_mon.of_mul_monic_left (hq₂_eq ▸ hmon)
    have hq₂_deg : q₂.natDegree = 2 := by
      have h := congrArg Polynomial.natDegree hq₂_eq
      rw [hdeg, Polynomial.natDegree_mul hq₁_mon.ne_zero hq₂_mon.ne_zero, hq₁_deg] at h; omega
    have hq₂_form := monic_quad_form q₂ hq₂_deg hq₂_mon
    let b₂ := q₂.coeff 1; let c₂ := q₂.coeff 0
    have hdisc : 0 < 4 * c₂ - b₂ ^ 2 := by
      by_contra hle
      let r := (-b₂ + Real.sqrt (b₂ ^ 2 - 4 * c₂)) / 2
      exact hroot r (by rw [hq₂_eq, Polynomial.eval_mul, hq₂_form]; simp [r, b₂, c₂]
                        right; linear_combination (Real.sq_sqrt (by linarith : 0 ≤ b₂ ^ 2 - 4 * c₂)) / 4)
    let m₂ : ℂ := ⟨-b₂ / 2, Real.sqrt (4 * c₂ - b₂ ^ 2) / 2⟩
    have hm₂_pos : 0 < m₂.im := div_pos (Real.sqrt_pos.mpr hdisc) two_pos
    have hq₂_eq_m₂ : q₂ = Polynomial.X ^ 2 - Polynomial.C (2 * m₂.re) * Polynomial.X +
        Polynomial.C (Complex.normSq m₂) := by
      have hre : 2 * m₂.re = -b₂ := by simp [m₂]; ring
      have hns : Complex.normSq m₂ = c₂ := by
        simp [m₂, Complex.normSq_apply]; linear_combination (Real.sq_sqrt hdisc.le) / 4
      rw [hq₂_form, hre, hns, map_neg, neg_mul, sub_neg_eq_add]
    by_cases hm : m₁ = m₂
    · left; refine ⟨-2 * m₁.re, Complex.normSq m₁, ?_⟩
      rw [hq₂_eq, hq₂_eq_m₂, ← hm, ← pow_two]
      apply Polynomial.funext; intro t; simp [q₁]; ring
    · exact Or.inr (Or.inr ⟨m₁, m₂, hm₁_pos, hm₂_pos, hm, by
        rw [hq₂_eq, Polynomial.map_mul, hq₁_map, hq₂_eq_m₂, quad_map_ofReal_uhp m₂]; ring⟩)

private theorem charpoly_eval_eq_det_leaf (M : Matrix (Fin 4) (Fin 4) ℝ) (r : ℝ) :
    M.charpoly.eval r = (r • (1 : Matrix (Fin 4) (Fin 4) ℝ) - M).det := by
  rw [Matrix.eval_charpoly]; congr 1; ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h]
private theorem charpoly_eval_complex_leaf (M : Matrix (Fin 4) (Fin 4) ℂ) (z : ℂ) :
    M.charpoly.eval z = (z • (1 : Matrix (Fin 4) (Fin 4) ℂ) - M).det := by
  rw [Matrix.eval_charpoly]; congr 1; ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h]

/-- **Spectral Trichotomy for Normalized Nonnegative-Determinant 4-Spaces**:
if `1 ∈ span T` and `∀ x, 0 ≤ det(leafMatrix T x)`, then `T` is either
`IsEverywhereRepeatedNormalized T`, `HasSimple0R2CSlice T`, or `HasDoubleZeroSlice T`. -/
theorem nonnegDet_normalized_spectral_trichotomy (T : Tensor3 ℝ 4 4 4)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T))
    (hnn : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T x).det) :
    IsEverywhereRepeatedNormalized T ∨ HasSimple0R2CSlice T ∨ HasDoubleZeroSlice T := by
  obtain ⟨e₀, he₀⟩ := (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mp h1
  have he₀' : leafMatrix T e₀ = 1 := he₀
  by_cases hER : ∀ x : Fin 4 → ℝ, ∃ α β : ℝ,
      (leafMatrix T x).charpoly =
        (Polynomial.X ^ 2 + Polynomial.C α * Polynomial.X + Polynomial.C β) ^ 2
  · exact Or.inl ⟨h1, hER⟩
  push Not at hER; obtain ⟨x, hx⟩ := hER
  have hMnn : ∀ r : ℝ, 0 ≤ (leafMatrix T x).charpoly.eval r := fun r => by
    rw [charpoly_eval_eq_det_leaf]
    have hcomb : r • (1 : Matrix (Fin 4) (Fin 4) ℝ) - leafMatrix T x = leafMatrix T (r • e₀ - x) := by
      simp [leafMatrix, ← he₀', sub_smul, smul_smul, Finset.sum_sub_distrib, Finset.smul_sum]
    rw [hcomb]; exact hnn _
  rcases nonneg_monic_quartic_trichotomy (leafMatrix T x).charpoly (by simp)
      (Matrix.charpoly_monic _) hMnn with hsq | ⟨r, q, hq_deg, hq_mon, hq_pos, hcp⟩ | ⟨m₁, m₂, hm₁, hm₂, hne, hcp⟩
  · exact absurd hsq (by push Not; exact hx)
  · right; right; refine ⟨x - r • e₀, ?_⟩
    have hP_eq : leafMatrix T (x - r • e₀) = leafMatrix T x - r • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
      simp [leafMatrix, ← he₀', sub_smul, smul_smul, Finset.sum_sub_distrib, Finset.smul_sum]
    let q' : Polynomial ℝ := q.comp (Polynomial.X + Polynomial.C r)
    refine ⟨q', by simp [q', Polynomial.natDegree_comp, hq_deg],
      hq_mon.comp (Polynomial.monic_X_add_C r) (by rw [Polynomial.natDegree_X_add_C]; norm_num),
      fun t => by simpa [q', Polynomial.eval_comp] using hq_pos (t + r), ?_⟩
    apply Polynomial.funext; intro t; rw [charpoly_eval_eq_det_leaf, hP_eq]
    have hshift : t • (1 : Matrix (Fin 4) (Fin 4) ℝ) - (leafMatrix T x - r • 1) =
        (t + r) • (1 : Matrix (Fin 4) (Fin 4) ℝ) - leafMatrix T x := by module
    rw [hshift, ← charpoly_eval_eq_det_leaf, hcp]; simp [q', Polynomial.eval_comp]
  · right; left
    have hmap : (Div443.cMat (leafMatrix T x)).charpoly = (leafMatrix T x).charpoly.map Complex.ofRealHom := by
      simp [Div443.cMat, Matrix.charpoly_map]
    obtain ⟨f₁, hf₁, hker₁⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr
      (by rw [← charpoly_eval_complex_leaf (Div443.cMat (leafMatrix T x)) m₁, hmap, hcp]; simp)
    obtain ⟨f₂, hf₂, hker₂⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr
      (by rw [← charpoly_eval_complex_leaf (Div443.cMat (leafMatrix T x)) m₂, hmap, hcp]; simp)
    have he₁ : Div443.cMat (leafMatrix T x) *ᵥ f₁ = m₁ • f₁ :=
      (sub_eq_zero.mp (by simpa [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] using hker₁)).symm
    have he₂ : Div443.cMat (leafMatrix T x) *ᵥ f₂ = m₂ • f₂ :=
      (sub_eq_zero.mp (by simpa [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] using hker₂)).symm
    obtain ⟨hPdet, hPMP⟩ :=
      Div443.realBasisOfEigenpairs_spec (leafMatrix T x) m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂
    exact ⟨x, m₁.re, m₁.im, m₂.re, m₂.im, Div443.realBasisOfEigenpairs f₁ f₂, hm₁, hm₂,
      by by_contra! h; exact hne (Complex.ext h.1 h.2), hPdet, hPMP⟩

/-- Any normalized 4-space whose determinant is a scalar multiple of the square of a quadratic
form is automatically `IsEverywhereRepeatedNormalized`. -/
theorem isEverywhereRepeatedNormalized_of_det_eq_sq_quadric (T : Tensor3 ℝ 4 4 4)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T))
    (Q : Matrix (Fin 4) (Fin 4) ℝ) (c : ℝ)
    (hdet : ∀ x : Fin 4 → ℝ, (leafMatrix T x).det = c * (x ⬝ᵥ (Q *ᵥ x)) ^ 2) :
    IsEverywhereRepeatedNormalized T := by
  refine ⟨h1, fun x => ?_⟩
  obtain ⟨e₀, he₀⟩ := (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mp h1
  have he₀' : leafMatrix T e₀ = 1 := he₀
  let a := e₀ ⬝ᵥ (Q *ᵥ e₀); let b := -(e₀ ⬝ᵥ (Q *ᵥ x) + x ⬝ᵥ (Q *ᵥ e₀)); let d := x ⬝ᵥ (Q *ᵥ x)
  have hchar_eval (t : ℝ) : (leafMatrix T x).charpoly.eval t = c * (a * t ^ 2 + b * t + d) ^ 2 := by
    rw [charpoly_eval_eq_det_leaf]
    have hcomb : t • (1 : Matrix (Fin 4) (Fin 4) ℝ) - leafMatrix T x = leafMatrix T (t • e₀ - x) := by
      simp [leafMatrix, ← he₀', sub_smul, smul_smul, Finset.sum_sub_distrib, Finset.smul_sum]
    rw [hcomb, hdet]; congr 2
    simp only [a, b, d, Matrix.mulVec_sub, Matrix.mulVec_smul, sub_dotProduct,
      dotProduct_sub, smul_dotProduct, dotProduct_smul, smul_eq_mul]; ring
  have ha_sq : c * a ^ 2 = 1 := by
    have h1' : (leafMatrix T e₀).det = 1 := by rw [he₀', Matrix.det_one]
    rwa [hdet] at h1'
  have ha_ne : a ≠ 0 := fun h0 => by rw [h0, zero_pow two_ne_zero, mul_zero] at ha_sq; norm_num at ha_sq
  refine ⟨b / a, d / a, ?_⟩
  apply Polynomial.funext; intro t; rw [hchar_eval t]
  simp only [Polynomial.eval_pow, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_C]
  field_simp [ha_ne]; rw [ha_sq, one_mul]

/-- ER bridge 1: everywhere-repeated normalized division 4-space has rank ≤ 8. -/
theorem er_normalized_division_hasRankLe_eight (M A D : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : Div443.IsDivisionFourSpace M A D)
    (hER : IsEverywhereRepeatedNormalized (fun i : Fin 4 => ![1, M, A, D] i)) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  refine Div443.everywhere_repeated_division_fourSpace_hasRankLe_eight M A D hdiv fun r x y z => ?_
  obtain ⟨α, β, hcp⟩ := hER.2 ![r, x, y, z]; refine ⟨-α / 2, β, ?_⟩
  have hleaf : leafMatrix (fun i : Fin 4 => ![1, M, A, D] i) ![r, x, y, z] =
      r • (1 : Matrix (Fin 4) (Fin 4) ℝ) + x • M + y • A + z • D := by
    simp [leafMatrix, Fin.sum_univ_four, add_assoc]
  rw [← hleaf, hcp]; congr 1; apply Polynomial.funext; intro t; simp; ring
/-- ER bridge 2: traceless scalar-square ER 4-space has rank ≤ 8. -/
theorem er_scalarSquare_hasRankLe_eight (E : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ)
    (htr : ∀ i, (E i).trace = 0)
    (hsq : ∀ x : Fin 3 → ℝ, ∃ c : ℝ, (∑ i, x i • E i) * (∑ i, x i • E i) = c • (1 : Matrix (Fin 4) (Fin 4) ℝ)) :
    HasRankLe (fun k : Fin 4 => ![1, E 0, E 1, E 2] k) 8 :=
  quadraticIdentity_er_hasRankLe_eight E htr hsq
/-- ER bridge 3: ER 4-space with a common invariant coordinate 2-plane (`ρ = 0`) has rank ≤ 8. -/
theorem er_invariantTwoPlane_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (hz : ∀ k (i j : Fin 4), 2 ≤ i.val → j.val < 2 → T k i j = 0) : HasRankLe T 8 :=
  er_rho0_invariantTwoPlane_hasRankLe_eight T hz

/-! ### Section 5: Leaf S Exterior Double Point & Simple `0R+2C` Positive-Pfaffian Bridges -/

/-- A `HasDoubleZeroCharpoly` slice in a normalized nonnegative-det 4-space automatically gives
`Div443.IsLeafSExteriorDoublePoint` whenever a hyperplane through `1` and `P` lies in an open
neighborhood of finite-rank-3 hyperplanes. -/
theorem isLeafSExteriorDoublePoint_of_hasDoubleZeroCharpoly (T : Tensor3 ℝ 4 4 4)
    (hnn : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T x).det)
    (x₀ p₀ : Fin 4 → ℝ) (hx₀_one : leafMatrix T x₀ = 1)
    (hchar : Div443.HasDoubleZeroCharpoly (leafMatrix T p₀))
    (φ₀ : (Fin 4 → ℝ) →L[ℝ] ℝ) (hφ₀ : φ₀ ≠ 0) (hφx : φ₀ x₀ = 0) (hφp : φ₀ p₀ = 0)
    (hnbhd : ∃ δ > 0, ∀ φ : (Fin 4 → ℝ) →L[ℝ] ℝ, ‖φ - φ₀‖ < δ → Div443.HasFiniteRank3Hyperplane T φ) :
    Div443.IsLeafSExteriorDoublePoint T := by
  obtain ⟨q, hq_deg, hq_mon, hq_pos, hPcp⟩ := hchar
  have hq_form := monic_quad_form q hq_deg hq_mon; let b := q.coeff 1; let c := q.coeff 0
  have hc_pos : 0 < c := by have h0 := hq_pos 0; rw [hq_form] at h0; simpa [c] using h0
  have hline (t : ℝ) : (leafMatrix T (p₀ + t • x₀)).det = t ^ 2 * q.eval (-t) := by
    have hadd : leafMatrix T (p₀ + t • x₀) = leafMatrix T p₀ + t • (1 : Matrix (Fin 4) (Fin 4) ℝ) := by
      simp [leafMatrix, ← hx₀_one, add_smul, smul_smul, Finset.sum_add_distrib, Finset.smul_sum]
    have hneg : leafMatrix T p₀ + t • (1 : Matrix (Fin 4) (Fin 4) ℝ) =
        (-1 : ℝ) • ((-t) • (1 : Matrix (Fin 4) (Fin 4) ℝ) - leafMatrix T p₀) := by ext i j; simp
    rw [hadd, hneg, Matrix.det_smul, Fintype.card_fin,
      show ((-1 : ℝ) ^ 4) = 1 by norm_num, one_mul, ← charpoly_eval_eq_det_leaf, hPcp]; simp
  have hfun : (fun t : ℝ => (leafMatrix T (p₀ + t • x₀)).det) =
      fun t => c * t ^ 2 - b * t ^ 3 + t ^ 4 := by
    funext t; rw [hline t, hq_form]
    simp only [Polynomial.eval_add, Polynomial.eval_pow, Polynomial.eval_mul, Polynomial.eval_X,
      Polynomial.eval_C]; dsimp only [b, c]; ring
  have hd1 (t : ℝ) : HasDerivAt (fun u : ℝ => c * u ^ 2 - b * u ^ 3 + u ^ 4)
      (2 * c * t - 3 * b * t ^ 2 + 4 * t ^ 3) t := by
    convert (((hasDerivAt_pow 2 t).const_mul c).sub ((hasDerivAt_pow 3 t).const_mul b)).add
      (hasDerivAt_pow 4 t) using 1
    norm_num; ring
  have hd2 : HasDerivAt (deriv (fun u : ℝ => c * u ^ 2 - b * u ^ 3 + u ^ 4)) (2 * c) 0 := by
    rw [show deriv (fun u : ℝ => c * u ^ 2 - b * u ^ 3 + u ^ 4) =
      fun t => 2 * c * t - 3 * b * t ^ 2 + 4 * t ^ 3 from funext fun t => (hd1 t).deriv]
    convert (((hasDerivAt_id (0 : ℝ)).const_mul (2 * c)).sub
      ((hasDerivAt_pow 2 (0 : ℝ)).const_mul (3 * b))).add
      ((hasDerivAt_pow 3 (0 : ℝ)).const_mul 4) using 1
    · ext u; simp
    · norm_num
  refine ⟨φ₀, x₀, p₀, hφ₀, hnbhd, fun x _ => hnn x, hφx, hφp, ?_, ?_, ?_, ?_⟩
  · rw [hx₀_one, Matrix.det_one]; exact one_ne_zero
  · rw [show p₀ = p₀ + (0 : ℝ) • x₀ by simp, hline 0]; simp
  · intro t ht; rw [hline t]; exact (mul_pos (sq_pos_of_ne_zero ht) (hq_pos (-t))).ne'
  · rw [hfun, hd2.deriv]; linarith

theorem semidefinite_leafS_doublePoint_hasRankLe_eight_or_persistent_net
    (T : Tensor3 ℝ 4 4 4) (hS : Div443.IsLeafSExteriorDoublePoint T) :
    HasRankLe T 8 ∨ ∃ L : Matrix (Fin 4) (Fin 4) ℝ, L.det ≠ 0 ∧
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range (fun k => L * T k)) ∧
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox (fun k => L * T k) :=
  Div443.leafS_hasRankLe_eight_or_persistent_pfaffian_net T hS
theorem semidefinite_leafS_doublePoint_hasRankLe_eight_of_theoremK
    (T : Tensor3 ℝ 4 4 4) (hS : Div443.IsLeafSExteriorDoublePoint T)
    (hreg : ∀ T' : Tensor3 ℝ 4 4 4,
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T') →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T' →
      PersistentPfaffianNet.TheoremKRegime T') : HasRankLe T 8 :=
  Div443.leafS_hasRankLe_eight_of_theoremK_regime T hS hreg

/-- Local collision bridge: a `HasDoubleZeroCharpoly` slice `P` inside any single finite-rank-3
nonnegative-det hyperplane `span(1, P, Y)` forces a good simple `0R+2C` slice `P + s₀ Y` with
nonzero cross blocks and strictly positive Pfaffian `Q_Y(Ω₀) > 0`. -/
theorem hasDoubleZero_finiteRank3_exists_simple0R2C_posPfaffian (P Y : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x y z : ℝ, 0 ≤ (x • (1 : Matrix (Fin 4) (Fin 4) ℝ) + y • P + z • Y).det)
    (hfin : Div443.HasFiniteRank3SingularLocus P Y)
    (hchar : Div443.HasDoubleZeroCharpoly P) :
    ∃ (s₀ : ℝ) (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ),
      s₀ ≠ 0 ∧ 0 < m₁.im ∧ 0 < m₂.im ∧ m₁ ≠ m₂ ∧ f₁ ≠ 0 ∧ f₂ ≠ 0 ∧
      Div443.cMat (P + s₀ • Y) *ᵥ f₁ = m₁ • f₁ ∧ Div443.cMat (P + s₀ • Y) *ᵥ f₂ = m₂ • f₂ ∧
      (Div443.cross12 ((Div443.realBasisOfEigenpairs f₁ f₂)⁻¹ * Y *
        Div443.realBasisOfEigenpairs f₁ f₂)).det ≠ 0 ∧
      (Div443.cross21 ((Div443.realBasisOfEigenpairs f₁ f₂)⁻¹ * Y *
        Div443.realBasisOfEigenpairs f₁ f₂)).det ≠ 0 ∧
      ∃ X₁ Y₁ Z₁ T₁ : ℝ,
        0 < Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X₁ Y₁ Z₁ T₁)
          ((Div443.realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * Div443.realBasisOfEigenpairs f₁ f₂)) := by
  by_contra! hall
  exact Div443.nonpositive_pfaffians_impossible_at_rank3_double_zero_unconditional P Y hdet hfin hchar hall

private theorem pfaffianBilin_congruence_disp (P S₁ S₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (h₁ : S₁.transpose = -S₁) (h₂ : S₂.transpose = -S₂) :
    PersistentPfaffianNet.pfaffianBilin (P.transpose * S₁ * P) (P.transpose * S₂ * P) =
      P.det * PersistentPfaffianNet.pfaffianBilin S₁ S₂ := by
  have hpol (A B : Matrix (Fin 4) (Fin 4) ℝ) :
      PersistentPfaffianNet.pfaffianBilin A B =
        AxisOvaloid.pfaffian4 (A + B) - AxisOvaloid.pfaffian4 A - AxisOvaloid.pfaffian4 B := by
    simp [PersistentPfaffianNet.pfaffianBilin, AxisOvaloid.pfaffian4]; ring
  have hadd : P.transpose * (S₁ + S₂) * P = P.transpose * S₁ * P + P.transpose * S₂ * P := by
    simp [Matrix.mul_add, Matrix.add_mul]
  have hsum : (S₁ + S₂).transpose = -(S₁ + S₂) := by simp [Matrix.transpose_add, h₁, h₂]; abel
  have h := AxisOvaloid.pfaffian4_congruence P (S₁ + S₂) hsum; rw [hadd] at h
  linear_combination hpol (P.transpose * S₁ * P) (P.transpose * S₂ * P) - P.det * hpol S₁ S₂ + h -
    AxisOvaloid.pfaffian4_congruence P S₁ h₁ - AxisOvaloid.pfaffian4_congruence P S₂ h₂

private def conjLinDisp (P : Matrix (Fin 4) (Fin 4) ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ where
  toFun X := P⁻¹ * X * P
  map_add' X Y := by simp [Matrix.mul_add, Matrix.add_mul]
  map_smul' r X := by simp

private theorem pfaffianNetRankLeOneAt_conj {V : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ)}
    {M P : Matrix (Fin 4) (Fin 4) ℝ} (hP : P.det ≠ 0)
    (hnet : PersistentPfaffianNet.PfaffianNetRankLeOneAt (V.map (conjLinDisp P)) (P⁻¹ * M * P)) :
    PersistentPfaffianNet.PfaffianNetRankLeOneAt V M := by
  intro Ω₁ Ω₂ hΩ₁ hM₁ hΩ₂ hM₂ X₁ Y₁ X₂ Y₂ hX₁ hY₁ hX₂ hY₂
  have hPinv : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
  have hΩ_tr (Ω : Matrix (Fin 4) (Fin 4) ℝ) (hΩ : Ω.IsSymm) (hM : Ω * M = M.transpose * Ω) :
      (P.transpose * Ω * P).IsSymm ∧
      (P.transpose * Ω * P) * (P⁻¹ * M * P) = (P⁻¹ * M * P).transpose * (P.transpose * Ω * P) := by
    refine ⟨by change (P.transpose * Ω * P).transpose = _; simp [Matrix.transpose_mul, hΩ.eq, Matrix.mul_assoc], ?_⟩
    simp only [Matrix.transpose_mul, Matrix.mul_assoc]
    rw [← Matrix.mul_assoc P P⁻¹, hPinv, Matrix.one_mul, ← Matrix.mul_assoc Ω M, hM,
      Matrix.mul_assoc, ← Matrix.mul_assoc (P⁻¹)ᵀ Pᵀ, ← Matrix.transpose_mul, hPinv,
      Matrix.transpose_one, Matrix.one_mul]
  have hsk (Ω X : Matrix (Fin 4) (Fin 4) ℝ) :
      (P.transpose * Ω * P) * (P⁻¹ * X * P) - (P⁻¹ * X * P).transpose * (P.transpose * Ω * P) =
        P.transpose * (Ω * X - X.transpose * Ω) * P := by
    simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.transpose_mul, Matrix.mul_assoc]
    congr 1
    · rw [← Matrix.mul_assoc P P⁻¹, hPinv, Matrix.one_mul]
    · rw [← Matrix.mul_assoc (P⁻¹)ᵀ Pᵀ, ← Matrix.transpose_mul, hPinv, Matrix.transpose_one, Matrix.one_mul]
  have h1 := hΩ_tr Ω₁ hΩ₁ hM₁; have h2 := hΩ_tr Ω₂ hΩ₂ hM₂
  have hbase := hnet _ _ h1.1 h1.2 h2.1 h2.2 _ _ _ _
    ⟨X₁, hX₁, rfl⟩ ⟨Y₁, hY₁, rfl⟩ ⟨X₂, hX₂, rfl⟩ ⟨Y₂, hY₂, rfl⟩
  unfold PersistentPfaffianNet.pfaffianMinorEq at hbase ⊢
  dsimp only [conjLinDisp, LinearMap.coe_mk, AddHom.coe_mk] at hbase
  have hskew (Ω X : Matrix (Fin 4) (Fin 4) ℝ) (hΩ : Ω.IsSymm) :
      (Ω * X - X.transpose * Ω).transpose = -(Ω * X - X.transpose * Ω) := by
    simp [Matrix.transpose_sub, Matrix.transpose_mul, hΩ.eq]
  have htr (Ω X Y : Matrix (Fin 4) (Fin 4) ℝ) (hΩ : Ω.IsSymm) :
      PersistentPfaffianNet.pfaffianBilin
        ((P.transpose * Ω * P) * (P⁻¹ * X * P) - (P⁻¹ * X * P).transpose * (P.transpose * Ω * P))
        ((P.transpose * Ω * P) * (P⁻¹ * Y * P) - (P⁻¹ * Y * P).transpose * (P.transpose * Ω * P)) =
      P.det * PersistentPfaffianNet.pfaffianBilin (Ω * X - X.transpose * Ω) (Ω * Y - Y.transpose * Ω) := by
    rw [hsk Ω X, hsk Ω Y]; exact pfaffianBilin_congruence_disp P _ _ (hskew Ω X hΩ) (hskew Ω Y hΩ)
  rw [htr Ω₁ X₁ Y₁ hΩ₁, htr Ω₂ X₂ Y₂ hΩ₂, htr Ω₁ X₂ Y₂ hΩ₁, htr Ω₂ X₁ Y₁ hΩ₂] at hbase
  exact mul_left_cancel₀ (mul_ne_zero hP hP) (by linear_combination hbase)

/-- Local hypothesis at a simple `0R+2C` slice `M` inside a 1-parameter family of finite-rank-3
hyperplanes with nonzero cross blocks and strictly positive Pfaffian `Q_A(Ω₀) > 0`. -/
def HasSimple0R2CPosPfaffianAt (T : Tensor3 ℝ 4 4 4) (M : Matrix (Fin 4) (Fin 4) ℝ) : Prop :=
  ∃ (a b c d : ℝ) (P A D : Matrix (Fin 4) (Fin 4) ℝ) (ε₀ : ℝ) (X₁ Y₁ Z₁ T₁ : ℝ),
    0 < b ∧ 0 < d ∧ (a ≠ c ∨ b ≠ d) ∧ P.det ≠ 0 ∧ P⁻¹ * M * P = Div443.spectralBlocks a b c d ∧
    Submodule.span ℝ (Set.range T) = Submodule.span ℝ (Set.range (fun i : Fin 4 => ![1, M, A, D] i)) ∧
    (Div443.cross12 (P⁻¹ * A * P)).det ≠ 0 ∧ (Div443.cross21 (P⁻¹ * A * P)).det ≠ 0 ∧ 0 < ε₀ ∧
    (∀ s : ℝ, |s| < ε₀ →
      Div443.HasFiniteRank3SingularLocus (Div443.spectralBlocks a b c d) (P⁻¹ * A * P + s • (P⁻¹ * D * P))) ∧
    0 < Div443.pfaffian (Div443.skewForm (Div443.quadricOmega X₁ Y₁ Z₁ T₁) (P⁻¹ * A * P))
/-- Open-box simple `0R+2C` positive-Pfaffian regime for `T`. -/
def HasSimple0R2CPosPfaffianOnBox (T : Tensor3 ℝ 4 4 4) : Prop :=
  ∃ (t₀ : Fin 4 → ℝ) (ε : ℝ), 0 < ε ∧
    ∀ t : Fin 4 → ℝ, (∀ i, |t i - t₀ i| < ε) → HasSimple0R2CPosPfaffianAt T (leafMatrix T t)

/-- At a simple `0R+2C` slice `M` with positive Pfaffian inside a finite-rank-3 family,
either `HasRankLe T 8` or the Pfaffian net at `M` has rank ≤ 1. -/
theorem semidefinite_simple0R2C_posPfaffian_at_rank8_or_netAt
    (T : Tensor3 ℝ 4 4 4) (M : Matrix (Fin 4) (Fin 4) ℝ) (h : HasSimple0R2CPosPfaffianAt T M) :
    HasRankLe T 8 ∨
      PersistentPfaffianNet.PfaffianNetRankLeOneAt (Submodule.span ℝ (Set.range T)) M := by
  by_cases h8 : HasRankLe T 8
  · exact Or.inl h8
  right
  obtain ⟨a, b, c, d, P, A, D, ε₀, X₁, Y₁, Z₁, T₁, hb, hd, hne, hP, hconj,
    hspan, hc12, hc21, hε₀, hfin_s, hpos⟩ := h
  let S4 : Tensor3 ℝ 4 4 4 := fun i => ![1, M, A, D] i
  let S4P : Tensor3 ℝ 4 4 4 := fun i => ![1, Div443.spectralBlocks a b c d, P⁻¹ * A * P, P⁻¹ * D * P] i
  have hnot8_S4P : ¬ HasRankLe S4P 8 := by
    intro h8P; apply h8
    have hPP : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
    have hundo (B : Matrix (Fin 4) (Fin 4) ℝ) : P * (P⁻¹ * B * P) * P⁻¹ = B := by
      simp only [Matrix.mul_assoc, hPP, Matrix.mul_one]; rw [← Matrix.mul_assoc P P⁻¹, hPP, Matrix.one_mul]
    have h8_S4 : HasRankLe S4 8 := by
      convert hasRankLe_mul_right P⁻¹ (hasRankLe_mul_left P h8P) using 1
      funext i; fin_cases i
      · simp [S4, S4P, hPP]
      · simpa [S4, S4P, ← hconj] using (hundo M).symm
      · simpa [S4, S4P] using (hundo A).symm
      · simpa [S4, S4P] using (hundo D).symm
    have hcoeff (k : Fin 4) : ∃ f : Fin 4 → ℝ, ∑ j, f j • S4 j = T k := by
      have hk : T k ∈ Submodule.span ℝ (Set.range S4) := by rw [← hspan]; exact Submodule.subset_span ⟨k, rfl⟩
      rwa [Submodule.mem_span_range_iff_exists_fun] at hk
    choose R hR using hcoeff
    convert hasRankLe_slice_map (Matrix.of R) h8_S4 using 1; funext k; exact (hR k).symm
  have hnetP := Div443.semidefinite_indefinite_pfaffian_imp_net_rank_le_one
    a b c d hb hd hne (P⁻¹ * A * P) (P⁻¹ * D * P) hc12 hc21 ε₀ hε₀ hfin_s X₁ Y₁ Z₁ T₁ hpos hnot8_S4P
  apply pfaffianNetRankLeOneAt_conj hP
  have hmap_eq : (Submodule.span ℝ (Set.range T)).map (conjLinDisp P) = Submodule.span ℝ (Set.range S4P) := by
    rw [hspan, Submodule.map_span]; congr 1; ext Z
    simp only [Set.mem_image, Set.mem_range, exists_exists_eq_and]
    constructor <;> (rintro ⟨i, rfl⟩; refine ⟨i, ?_⟩; fin_cases i <;>
      simp [S4P, conjLinDisp, hconj, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP)])
  rw [hmap_eq, hconj]; exact hnetP
theorem semidefinite_simple0R2C_posPfaffian_box_hasRankLe_eight_or_netBox
    (T : Tensor3 ℝ 4 4 4) (hbox : HasSimple0R2CPosPfaffianOnBox T) :
    HasRankLe T 8 ∨ PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T := by
  by_cases h8 : HasRankLe T 8
  · exact Or.inl h8
  right; obtain ⟨t₀, ε, hε, hAt⟩ := hbox
  exact ⟨t₀, ε, hε, fun t ht =>
    (semidefinite_simple0R2C_posPfaffian_at_rank8_or_netAt T (leafMatrix T t) (hAt t ht)).resolve_left h8⟩
theorem semidefinite_simple0R2C_posPfaffian_box_hasRankLe_eight_of_theoremK
    (T : Tensor3 ℝ 4 4 4) (hbox : HasSimple0R2CPosPfaffianOnBox T)
    (hreg : PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T → PersistentPfaffianNet.TheoremKRegime T) :
    HasRankLe T 8 := by
  rcases semidefinite_simple0R2C_posPfaffian_box_hasRankLe_eight_or_netBox T hbox with h8 | hnet
  · exact h8
  · exact PersistentPfaffianNet.theoremK_persistent_pfaffian_net_hasRankLe_eight T (hreg hnet)

/-! ### Section 6: Top-Level Semidefinite 4-Space Dispatch -/

/-- A normalized non-ER, non-degenerate, nonnegative-determinant 4-space with real zeros. -/
def IsNonERNormalizedSemidefinite (T₁ : Tensor3 ℝ 4 4 4) : Prop :=
  (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T₁) ∧
  IsNonnegDetWithZeros T₁ ∧ ¬ IsDegenerateSemidefinite T₁ ∧
  ¬ IsEverywhereRepeatedNormalized T₁ ∧ (HasSimple0R2CSlice T₁ ∨ HasDoubleZeroSlice T₁)

private theorem hasRankLe_of_left_inv_mul (T : Tensor3 ℝ 4 4 4) (L : Matrix (Fin 4) (Fin 4) ℝ)
    (hL : L.det ≠ 0) (h : HasRankLe (fun k => L * T k) 8) : HasRankLe T 8 := by
  convert hasRankLe_mul_left L⁻¹ h using 1
  funext k; simp [← Matrix.mul_assoc, Matrix.nonsing_inv_mul L (isUnit_iff_ne_zero.mpr hL)]

/-- **Top-Level Semidefinite 4-Space Dispatch**:
every `T : Tensor3 ℝ 4 4 4` with `IsSemidefiniteDet T` falls into one of four explicit branches:
1. `HasRankLe T 8` unconditionally (identically singular, division, rank-≤-1, singular 3-space,
   infinite rank-≤-2 locus, or direct Leaf S / simple-`0R+2C` triple transfer).
2. Normalized open-box persistent Pfaffian net (`PfaffianNetRankLeOneOnBox`), reached from
   `IsLeafSExteriorDoublePoint` or `HasSimple0R2CPosPfaffianOnBox`, closing via `TheoremKSealed`.
3. Everywhere-Repeated normalized space (`IsEverywhereRepeatedNormalized`), ready for `ER2MasterClosure`.
4. Non-ER normalized semidefinite residual outside the open-box Leaf S / positive-Pfaffian regimes. -/
theorem semidefinite_fourSpace_dispatch (T : Tensor3 ℝ 4 4 4) (hS : IsSemidefiniteDet T) :
    HasRankLe T 8 ∨
    (∃ L : Matrix (Fin 4) (Fin 4) ℝ, L.det ≠ 0 ∧
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range (fun k => L * T k)) ∧
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox (fun k => L * T k)) ∨
    (∃ L : Matrix (Fin 4) (Fin 4) ℝ, L.det ≠ 0 ∧
      IsNonnegDetWithZeros (fun k => L * T k) ∧
      ¬ IsDegenerateSemidefinite (fun k => L * T k) ∧
      IsEverywhereRepeatedNormalized (fun k => L * T k)) ∨
    (∃ L : Matrix (Fin 4) (Fin 4) ℝ, L.det ≠ 0 ∧
      IsNonERNormalizedSemidefinite (fun k => L * T k) ∧
      ¬ Div443.IsLeafSExteriorDoublePoint (fun k => L * T k) ∧
      ¬ HasSimple0R2CPosPfaffianOnBox (fun k => L * T k)) := by
  obtain ⟨S, hS_det, hnn₀, hback₀⟩ := isSemidefiniteDet_reduce_nonneg T hS
  let T₀ : Tensor3 ℝ 4 4 4 := fun k => S * T k
  rcases nonnegDet_hasRankLe_eight_or_withZeros T₀ hnn₀ with h8 | ⟨hnn, ⟨x₀, hx₀⟩, ⟨z₀, hz₀_ne, hz₀⟩⟩
  · exact Or.inl (hback₀ h8)
  let X₀ := leafMatrix T₀ x₀; let L₁ : Matrix (Fin 4) (Fin 4) ℝ := X₀⁻¹ * S
  have hX₀inv_pos : 0 < X₀⁻¹.det := by
    rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_pos.mpr hx₀
  have hL₁_det : L₁.det ≠ 0 := by
    dsimp [L₁]; rw [Matrix.det_mul]; exact mul_ne_zero hX₀inv_pos.ne' hS_det
  let T₁ : Tensor3 ℝ 4 4 4 := fun k => L₁ * T k
  have hT₁_eq (k : Fin 4) : T₁ k = X₀⁻¹ * T₀ k := by simp [T₁, T₀, L₁, Matrix.mul_assoc]
  have hleaf_T₁ (x : Fin 4 → ℝ) : leafMatrix T₁ x = X₀⁻¹ * leafMatrix T₀ x := by
    simp [leafMatrix, hT₁_eq, Matrix.mul_sum]
  have h1_T₁ : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T₁) := by
    rw [Submodule.mem_span_range_iff_exists_fun]; refine ⟨x₀, ?_⟩
    change leafMatrix T₁ x₀ = 1
    rw [hleaf_T₁]; exact Matrix.nonsing_inv_mul X₀ (isUnit_iff_ne_zero.mpr hx₀.ne')
  have hnn₁ : ∀ x : Fin 4 → ℝ, 0 ≤ (leafMatrix T₁ x).det := fun x => by
    rw [hleaf_T₁, Matrix.det_mul]; exact mul_nonneg hX₀inv_pos.le (hnn x)
  have hwith₁ : IsNonnegDetWithZeros T₁ :=
    ⟨hnn₁, ⟨x₀, by rw [hleaf_T₁, Matrix.det_mul]; exact mul_pos hX₀inv_pos hx₀⟩,
     ⟨z₀, hz₀_ne, by rw [hleaf_T₁, Matrix.det_mul, hz₀, mul_zero]⟩⟩
  by_cases hdeg : IsDegenerateSemidefinite T₁
  · exact Or.inl (hasRankLe_of_left_inv_mul T L₁ hL₁_det (degenerate_semidefinite_hasRankLe_eight T₁ hdeg))
  rcases nonnegDet_normalized_spectral_trichotomy T₁ h1_T₁ hnn₁ with hER | hspec
  · exact Or.inr (Or.inr (Or.inl ⟨L₁, hL₁_det, hwith₁, hdeg, hER⟩))
  by_cases hLeafS : Div443.IsLeafSExteriorDoublePoint T₁
  · rcases semidefinite_leafS_doublePoint_hasRankLe_eight_or_persistent_net T₁ hLeafS with h8 | ⟨L₂, hL₂, h1₂, hbox₂⟩
    · exact Or.inl (hasRankLe_of_left_inv_mul T L₁ hL₁_det h8)
    · refine Or.inr (Or.inl ⟨L₂ * L₁, by rw [Matrix.det_mul]; exact mul_ne_zero hL₂ hL₁_det, ?_, ?_⟩)
      · simpa [T₁, Matrix.mul_assoc] using h1₂
      · simpa [T₁, Matrix.mul_assoc] using hbox₂
  by_cases hPosBox : HasSimple0R2CPosPfaffianOnBox T₁
  · rcases semidefinite_simple0R2C_posPfaffian_box_hasRankLe_eight_or_netBox T₁ hPosBox with h8 | hbox
    · exact Or.inl (hasRankLe_of_left_inv_mul T L₁ hL₁_det h8)
    · exact Or.inr (Or.inl ⟨L₁, hL₁_det, h1_T₁, hbox⟩)
  by_cases hER' : IsEverywhereRepeatedNormalized T₁
  · exact Or.inr (Or.inr (Or.inl ⟨L₁, hL₁_det, hwith₁, hdeg, hER'⟩))
  exact Or.inr (Or.inr (Or.inr ⟨L₁, hL₁_det, ⟨h1_T₁, hwith₁, hdeg, hER', hspec⟩, hLeafS, hPosBox⟩))

/-- **Modular Rank-8 Closure for Semidefinite 4-Spaces**:
combines `semidefinite_fourSpace_dispatch` with handlers for `TheoremKRegime`,
`IsEverywhereRepeatedNormalized`, and the non-ER residual to conclude `HasRankLe T 8`. -/
theorem semidefinite_fourSpace_hasRankLe_eight_of_closures (T : Tensor3 ℝ 4 4 4)
    (hS : IsSemidefiniteDet T)
    (hK : ∀ T' : Tensor3 ℝ 4 4 4,
      (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈ Submodule.span ℝ (Set.range T') →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T' →
      PersistentPfaffianNet.TheoremKRegime T')
    (hER : ∀ T' : Tensor3 ℝ 4 4 4,
      IsNonnegDetWithZeros T' → ¬ IsDegenerateSemidefinite T' →
      IsEverywhereRepeatedNormalized T' → HasRankLe T' 8)
    (hNonER : ∀ T' : Tensor3 ℝ 4 4 4,
      IsNonERNormalizedSemidefinite T' →
      ¬ Div443.IsLeafSExteriorDoublePoint T' →
      ¬ HasSimple0R2CPosPfaffianOnBox T' → HasRankLe T' 8) : HasRankLe T 8 := by
  rcases semidefinite_fourSpace_dispatch T hS with h8 | ⟨L, hL, h1, hbox⟩ | ⟨L, hL, hw, hdeg, her⟩ | ⟨L, hL, hnon, hns, hnb⟩
  · exact h8
  · exact hasRankLe_of_left_inv_mul T L hL
      (PersistentPfaffianNet.theoremK_persistent_pfaffian_net_hasRankLe_eight _ (hK _ h1 hbox))
  · exact hasRankLe_of_left_inv_mul T L hL (hER _ hw hdeg her)
  · exact hasRankLe_of_left_inv_mul T L hL (hNonER _ hnon hns hnb)

end Maxrank444.Real
