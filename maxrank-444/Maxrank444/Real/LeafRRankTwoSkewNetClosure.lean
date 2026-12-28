module

public import Maxrank444.Real.LeafRSkewAndLinearLemmas
import Maxrank444.Real.ConeRowAndQuadricToolsRank8
import Maxrank444.Real.FactorLemma4RRank8
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Tactic

/-!
# R62 §4: Rank-Two PSD Skew Net Normal Form and Theorem 4.3 (with Fable's Repair)

Formalization of audited Astra R62 §4 (`REPORT.md` §4.1, §4.3, §6) together with
Fable Audit #84's Target 2 repair (`FABLE_AUDIT84_R62.md`):

1. **Canonical rank-two PSD skew net `(4.3)`–`(4.4)`:**
   `skewA = diag(0₂, J)`, `skewB = [0 I₂; -I₂ 0]`, `skewD = [0 J; J 0]` (`J = [0 1; -1 0]`),
   and `rankTwoNetTensor Q E` with frontal matrix `[(Q + E) x, skewA x, skewB x, skewD x]`
   and exact factorization `det = (x ⬝ᵥ (Q *ᵥ x)) * (x 2 ^ 2 + x 3 ^ 2)`.
2. **Mode-switched quartic `(4.5)` & affine singular-point theorem:**
   `modeB (rankTwoNetTensor Q E) = ![Q + E, skewA, skewB, skewD]` yields
   `modeSwitchedMat Q E τ μ ν η = τ (Q + E) + μ skewA + ν skewB + η skewD`, with:
   - `modeSwitched_on_tau_zero`: `det W(0, μ, ν, η) = (ν² + η²)²`,
   - `modeSwitched_deg_mu_two`: quadratic in `μ` with `μ²` coeff `det(topLeftBlock (Q + E)) * τ²`,
   - invertible `G = topLeftBlock (Q + E)` forces every affine kernel vector outside
     `H = {x | x 2 = 0 ∧ x 3 = 0}`, where `skewA x, skewB x, skewD x` form a basis of `x^⊥`,
   - every affine rank-3 singular point forces `Q *ᵥ x = 0`,
   - for `(3, 1)` OR `(2, 1, 0)` with `rad Q ⊂ H` (Fable's repair), no affine slice has
     rank `≤ 2` and no affine point is singular, so `[0 : 1 : 0 : 0]` (`skewA`) is the
     unique real projective singular point of `det W`, and `det W` strictly changes sign,
   - unconditionally for `(2, 1, 0)` (no `rad Q ⊂ H` / `⊄ H` assumption), `det W` has
     at most one affine singular point.
3. **Rank-8 closures:**
   - zero `G` closes unconditionally (`HasRankLe (rankTwoNetTensor Q E) 8`),
   - general singular `G` satisfies the exact R43 Lemma 1.1 / Theorem 1 hypothesis,
   - infinite projective (or affine) rank-≤-2 locus closes unconditionally via
     `rank_le_eight_of_infinite_rankLeTwo_locus_unconditional`,
   - any real quadratic factorization `det W = q₁ · q₂` with `det G ≠ 0` excludes
     semidefinite factors (both `q₁, q₂` are strictly indefinite) and closes at rank `≤ 8`
     when `det W` takes a negative value (automatic for `(3, 1)` and `(2, 1, 0)` with `rad Q ⊂ H`).
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real

open Matrix Filter
open scoped BigOperators Topology

set_option autoImplicit false

/-! ### Private linear-algebra and calculus helpers -/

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

private theorem finrank_ker_eq_of_rank (A : Matrix (Fin 4) (Fin 4) ℝ) (k : ℕ) (h : A.rank = k) :
    Module.finrank ℝ (LinearMap.ker A.mulVecLin) = 4 - k := by
  have he := A.mulVecLin.finrank_range_add_finrank_ker
  change A.rank + _ = _ at he
  simp only [h, Module.finrank_pi, Fintype.card_fin] at he; omega

private theorem finrank_eq_one_basis {E : Submodule ℝ (Fin 4 → ℝ)}
    (h : Module.finrank ℝ E = 1) :
    ∃ r : E, r.val ≠ 0 ∧ ∀ x : E, ∃ α : ℝ, x.val = α • r.val := by
  let b : Module.Basis (Fin 1) ℝ E := (Module.finBasis ℝ E).reindex (finCongr h)
  refine ⟨b 0, fun hv => b.ne_zero 0 (Subtype.ext hv), fun x => ⟨b.repr x 0, ?_⟩⟩
  simpa using (congrArg Subtype.val (b.sum_repr x)).symm

private theorem adjugate_ne_zero_of_rank_eq_three (K : Matrix (Fin 4) (Fin 4) ℝ)
    (h3 : K.rank = 3) : K.adjugate ≠ 0 := by
  intro h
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

private theorem leafFourColumns_mulVec (a b c d v : Fin 4 → ℝ) :
    leafFourColumns a b c d *ᵥ v = v 0 • a + v 1 • b + v 2 • c + v 3 • d := by
  ext i; simp [leafFourColumns, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring

private theorem leafMatrix_affine_local (T : Tensor3 ℝ 4 4 4) (x z : Fin 4 → ℝ) (t : ℝ) :
    leafMatrix T (x + t • z) = leafMatrix T x + t • leafMatrix T z := by
  simp only [leafMatrix, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    add_smul, mul_smul, Finset.sum_add_distrib, Finset.smul_sum]

private theorem leafModeSingular_smul (T : Tensor3 ℝ 4 4 4) (p : Fin 4 → ℝ)
    {c : ℝ} (hc : c ≠ 0) (hs : LeafModeSingular T p) : LeafModeSingular T (c • p) := by
  have hlin (v : Fin 4 → ℝ) : leafMatrix T (c • v) = c • leafMatrix T v := by
    simp [leafMatrix, Finset.smul_sum, mul_smul]
  refine ⟨by rw [hlin, Matrix.det_smul, Fintype.card_fin, hs.1, mul_zero], fun z => ?_⟩
  have hfun : (fun t : ℝ => (leafMatrix T (c • p + t • z)).det) =
      fun t : ℝ => c ^ 4 * (leafMatrix T (p + t • (c⁻¹ • z))).det := by
    ext t
    have harg : c • p + t • z = c • (p + t • (c⁻¹ • z)) := by
      rw [smul_add, smul_smul, smul_smul, mul_right_comm, mul_inv_cancel₀ hc, one_mul]
    rw [harg, hlin, Matrix.det_smul, Fintype.card_fin]
  rw [hfun]; simpa using (hs.2 (c⁻¹ • z)).const_mul (c ^ 4)

private theorem hasRankLe_modeB_inv {T : Tensor3 ℝ 4 4 4} {r : ℕ}
    (h : HasRankLe (modeB T) r) : HasRankLe T r := by
  convert hasRankLe_modeB h; ext k i j; rfl

private theorem psd_mulVec_eq_zero_of_dot_eq_zero_local
    (H : Matrix (Fin 4) (Fin 4) ℝ) (hH : H.IsSymm)
    (hpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) {x : Fin 4 → ℝ}
    (hx : x ⬝ᵥ (H *ᵥ x) = 0) : H *ᵥ x = 0 := by
  have hdot (y : Fin 4 → ℝ) : y ⬝ᵥ (H *ᵥ x) = 0 := by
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

private theorem exists_neg_of_hasDerivAt_ne_zero {f : ℝ → ℝ} {d : ℝ}
    (hf0 : f 0 = 0) (hd : HasDerivAt f d 0) (hdne : d ≠ 0) : ∃ t : ℝ, f t < 0 := by
  have htend : Tendsto (fun t : ℝ => t⁻¹ * f t) (𝓝[≠] 0) (𝓝 d) := by
    simpa [hf0, smul_eq_mul] using hd.tendsto_slope_zero
  rw [Metric.tendsto_nhds] at htend
  have hev := htend (|d| / 2) (by positivity)
  rw [eventually_nhdsWithin_iff, Metric.eventually_nhds_iff] at hev
  obtain ⟨δ, hδ, hball⟩ := hev
  rcases lt_or_gt_of_ne hdne with hneg | hpos
  · refine ⟨δ / 2, ?_⟩
    have ht0 : δ / 2 ≠ 0 := by positivity
    have hlt := hball (by rw [Real.dist_eq, sub_zero, abs_of_pos (by positivity)]; linarith) ht0
    rw [Real.dist_eq, abs_of_neg hneg] at hlt
    have hmul := mul_neg_of_pos_of_neg (show 0 < δ / 2 by positivity)
      (show (δ / 2)⁻¹ * f (δ / 2) < 0 by linarith [(abs_lt.mp hlt).2])
    rwa [mul_inv_cancel_left₀ ht0] at hmul
  · refine ⟨-(δ / 2), ?_⟩
    have ht0 : -(δ / 2) ≠ 0 := by linarith
    have hlt := hball
      (by rw [Real.dist_eq, sub_zero, abs_neg, abs_of_pos (by positivity)]; linarith) ht0
    rw [Real.dist_eq, abs_of_pos hpos] at hlt
    have hmul := mul_neg_of_neg_of_pos (show -(δ / 2) < 0 by linarith)
      (show 0 < (-(δ / 2))⁻¹ * f (-(δ / 2)) by linarith [(abs_lt.mp hlt).1])
    rwa [mul_inv_cancel_left₀ ht0] at hmul

private theorem singular_hyperplane_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) (hℓ : ℓ ≠ 0)
    (hvan : ∀ c : Fin 4 → ℝ, ℓ c = 0 → (leafMatrix T c).det = 0) : HasRankLe T 8 := by
  classical
  obtain ⟨w₀, hw₀⟩ : ∃ w₀, ℓ w₀ ≠ 0 := by
    by_contra h; push Not at h; exact hℓ (LinearMap.ext h)
  have hsurj : LinearMap.range ℓ = ⊤ :=
    eq_top_iff.mpr fun r _ => ⟨(r / ℓ w₀) • w₀, by simp [div_mul_cancel₀ _ hw₀]⟩
  have hker_dim : Module.finrank ℝ (LinearMap.ker ℓ) = 3 := by
    have h := ℓ.finrank_range_add_finrank_ker
    rw [hsurj, finrank_top, Module.finrank_self, Module.finrank_pi, Fintype.card_fin] at h; omega
  let b : Module.Basis (Fin 3) ℝ (LinearMap.ker ℓ) :=
    (Module.finBasis ℝ (LinearMap.ker ℓ)).reindex (finCongr hker_dim)
  let w : Fin 4 → ℝ := (ℓ w₀)⁻¹ • w₀
  have hw : ℓ w = 1 := by simp [w, inv_mul_cancel₀ hw₀]
  let R : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of ![(b 0).val, (b 1).val, (b 2).val, w]
  have hRdet : R.det ≠ 0 := by
    intro h0
    obtain ⟨v, hv_ne, hRtv⟩ :=
      Matrix.exists_mulVec_eq_zero_iff.mpr (show Rᵀ.det = 0 by rw [Matrix.det_transpose]; exact h0)
    have hvR : v ᵥ* R = 0 := by rwa [← Matrix.mulVec_transpose]
    have hcomb : v 0 • (b 0).val + v 1 • (b 1).val + v 2 • (b 2).val + v 3 • w = 0 := by
      ext j; simpa [R, Matrix.vecMul, dotProduct, Fin.sum_univ_four] using congrFun hvR j
    have hb0 : ℓ (b 0).val = 0 := (b 0).property
    have hb1 : ℓ (b 1).val = 0 := (b 1).property
    have hb2 : ℓ (b 2).val = 0 := (b 2).property
    have hv3 : v 3 = 0 := by
      have hl := congrArg ℓ hcomb
      simp only [map_add, map_smul, map_zero, smul_eq_mul, hb0, hb1, hb2, hw,
        mul_zero, add_zero, zero_add, mul_one] at hl; exact hl
    rw [hv3, zero_smul, add_zero] at hcomb
    have hli := b.linearIndependent.map' (LinearMap.ker ℓ).subtype
      (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
    have hlin := (Fintype.linearIndependent_iff.mp hli) ![v 0, v 1, v 2]
      (by simpa [Fin.sum_univ_three] using hcomb)
    exact hv_ne (by ext i; fin_cases i <;> [exact hlin 0; exact hlin 1; exact hlin 2; exact hv3])
  let T' : Tensor3 ℝ 4 4 4 := fun k' => ∑ k, R k' k • T k
  have hT'_plane : HasFrontalSingularPlane T' := by
    intro x y z
    let c : Fin 4 → ℝ := x • (b 0).val + y • (b 1).val + z • (b 2).val
    have hℓc : ℓ c = 0 := by
      have hb0 : ℓ (b 0).val = 0 := (b 0).property
      have hb1 : ℓ (b 1).val = 0 := (b 1).property
      have hb2 : ℓ (b 2).val = 0 := (b 2).property
      simp [c, hb0, hb1, hb2]
    have hmat : x • T' 0 + y • T' 1 + z • T' 2 = leafMatrix T c := by
      ext i j; simp [T', leafMatrix, R, c, Fin.sum_univ_four]; ring
    rw [hmat]; exact hvan c hℓc
  have hback := hasRankLe_slice_map R⁻¹
    (singularThreeSpace_hasRankLe_eight_unconditional T' hT'_plane)
  convert hback using 1
  funext k; ext i j
  have hmul : R⁻¹ * R = 1 := Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hRdet)
  have hsum : ∀ a : Fin 4, ∑ l : Fin 4, R⁻¹ k l * R l a = if k = a then 1 else 0 := fun a => by
    simpa [Matrix.mul_apply, Matrix.one_apply] using congrFun (congrFun hmul k) a
  simp only [T', Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, Finset.mul_sum]
  rw [Finset.sum_comm]; simp_rw [← mul_assoc, ← Finset.sum_mul, hsum]; simp

private theorem ker_twoDim_exists_coord_zero (W P : Matrix (Fin 4) (Fin 4) ℝ)
    (hle : W.rank ≤ 2) (k : Fin 4) :
    ∃ w : Fin 4 → ℝ, w ≠ 0 ∧ W *ᵥ w = 0 ∧ (P⁻¹ *ᵥ w) k = 0 := by
  have hker_dim : 2 ≤ Module.finrank ℝ (LinearMap.ker W.mulVecLin) := by
    have he := W.mulVecLin.finrank_range_add_finrank_ker
    change W.rank + _ = _ at he
    simp only [Module.finrank_pi, Fintype.card_fin] at he; omega
  obtain ⟨v, hv⟩ := exists_linearIndependent_of_le_finrank hker_dim
  have hv_li := hv.map' (LinearMap.ker W.mulVecLin).subtype
    (LinearMap.ker_eq_bot.mpr Subtype.val_injective)
  let u₀ : Fin 4 → ℝ := P⁻¹ *ᵥ (v 0).val
  let u₁ : Fin 4 → ℝ := P⁻¹ *ᵥ (v 1).val
  obtain ⟨a, b, hab, hcomb⟩ : ∃ a b : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧ a * u₀ k + b * u₁ k = 0 := by
    by_cases h1 : u₁ k = 0
    · exact ⟨0, 1, Or.inr one_ne_zero, by simp [h1]⟩
    · exact ⟨u₁ k, -u₀ k, Or.inl h1, by ring⟩
  let w : Fin 4 → ℝ := a • (v 0).val + b • (v 1).val
  have hw_ne : w ≠ 0 := fun h0 => by
    have hlin := (Fintype.linearIndependent_iff.mp hv_li) ![a, b]
      (by simpa [Fin.sum_univ_two, w] using h0)
    exact hab.elim (fun ha => ha (hlin 0)) (fun hb => hb (hlin 1))
  have hv0 : W *ᵥ (v 0).val = 0 := (v 0).property
  have hv1 : W *ᵥ (v 1).val = 0 := (v 1).property
  refine ⟨w, hw_ne, by rw [Matrix.mulVec_add, Matrix.mulVec_smul, Matrix.mulVec_smul,
    hv0, hv1, smul_zero, smul_zero, add_zero], ?_⟩
  have heq : P⁻¹ *ᵥ w = a • u₀ + b • u₁ := by
    simp [w, u₀, u₁, Matrix.mulVec_add, Matrix.mulVec_smul]
  rw [heq]; simpa using hcomb

/-! ### 1. Canonical rank-two PSD skew net (R62 §4.1 eqs. (4.3)–(4.4)) -/

/-- Canonical skew matrix `A = diag(0₂, J)` from R62 eq. (4.3). -/
def skewA : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, 0, 0; 0, 0, 0, 0; 0, 0, 0, 1; 0, 0, -1, 0]

/-- Canonical skew matrix `B = [0 I₂; -I₂ 0]` from R62 eq. (4.3). -/
def skewB : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, 1, 0; 0, 0, 0, 1; -1, 0, 0, 0; 0, -1, 0, 0]

/-- Canonical skew matrix `D = [0 J; J 0]` from R62 eq. (4.3). -/
def skewD : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, 0, 1; 0, 0, -1, 0; 0, 1, 0, 0; -1, 0, 0, 0]

theorem skewA_skew : skewAᵀ = -skewA := by ext i j; fin_cases i <;> fin_cases j <;> norm_num [skewA]
theorem skewB_skew : skewBᵀ = -skewB := by ext i j; fin_cases i <;> fin_cases j <;> norm_num [skewB]
theorem skewD_skew : skewDᵀ = -skewD := by ext i j; fin_cases i <;> fin_cases j <;> norm_num [skewD]

/-- Exact determinant identity (R62 eq. (4.4)):
`det [x, skewA x, skewB x, skewD x] = (x ⬝ᵥ x) * (x 2 ^ 2 + x 3 ^ 2)`. -/
theorem skewNet_canonical_det (x : Fin 4 → ℝ) :
    (leafFourColumns x (skewA *ᵥ x) (skewB *ᵥ x) (skewD *ᵥ x)).det =
      (x ⬝ᵥ x) * (x 2 ^ 2 + x 3 ^ 2) := by
  rw [det_fin_four]; simp [leafFourColumns, skewA, skewB, skewD, dotProduct, Fin.sum_univ_four]; ring

/-- The rank-two PSD skew-net tensor `rankTwoNetTensor Q E` whose frontal slice matrix is
`[(Q + E) x, skewA x, skewB x, skewD x]` and whose column-contraction view `modeB` is
`![Q + E, skewA, skewB, skewD]`. -/
def rankTwoNetTensor (Q E : Matrix (Fin 4) (Fin 4) ℝ) : Tensor3 ℝ 4 4 4 :=
  fun k => Matrix.of fun i j =>
    match j with
    | ⟨0, _⟩ => (Q + E) i k
    | ⟨1, _⟩ => skewA i k
    | ⟨2, _⟩ => skewB i k
    | ⟨3, _⟩ => skewD i k

theorem rankTwoNetTensor_leafMatrix (Q E : Matrix (Fin 4) (Fin 4) ℝ) (x : Fin 4 → ℝ) :
    leafMatrix (rankTwoNetTensor Q E) x =
      leafFourColumns ((Q + E) *ᵥ x) (skewA *ᵥ x) (skewB *ᵥ x) (skewD *ᵥ x) := by
  ext i j
  fin_cases j <;>
    simp [leafMatrix, rankTwoNetTensor, leafFourColumns, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four, mul_comm]

/-- Exact determinant factorization for `rankTwoNetTensor Q E` (R62 §4.1):
for skew-symmetric `E`, `det (leafMatrix (rankTwoNetTensor Q E) x) = (x ⬝ᵥ (Q *ᵥ x)) * (x 2 ^ 2 + x 3 ^ 2)`. -/
theorem rankTwoNet_det_factorization (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (hE : Eᵀ = -E) (x : Fin 4 → ℝ) :
    (leafMatrix (rankTwoNetTensor Q E) x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x 2 ^ 2 + x 3 ^ 2) := by
  rw [rankTwoNetTensor_leafMatrix,
    leaf_skew_first_column_identity skewA skewB skewD skewA_skew skewB_skew skewD_skew]
  by_cases hx : x = 0
  · subst hx; simp [leafSkewCofactor]
  · have hx2 : x ⬝ᵥ x ≠ 0 := fun h0 => hx (dotProduct_self_eq_zero.mp h0)
    have hcof : leafSkewCofactor skewA skewB skewD x = x 2 ^ 2 + x 3 ^ 2 := by
      unfold leafSkewCofactor; rw [skewNet_canonical_det, mul_div_cancel_left₀ _ hx2]
    have hdot : ((Q + E) *ᵥ x) ⬝ᵥ x = x ⬝ᵥ (Q *ᵥ x) := by
      rw [Matrix.add_mulVec, add_dotProduct, dotProduct_comm (Q *ᵥ x) x,
        dotProduct_comm (E *ᵥ x) x, leaf_skew_orthogonal E hE x, add_zero]
    rw [hcof, hdot]

/-! ### 2. Mode-switched quartic `(4.5)` -/

/-- The mode-switched linear matrix `W(τ, μ, ν, η) = τ (Q + E) + μ skewA + ν skewB + η skewD`. -/
def modeSwitchedMat (Q E : Matrix (Fin 4) (Fin 4) ℝ) (τ μ ν η : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  τ • (Q + E) + μ • skewA + ν • skewB + η • skewD

/-- Upper-left `2 × 2` block `G` of a `4 × 4` matrix. -/
def topLeftBlock (M : Matrix (Fin 4) (Fin 4) ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  M.submatrix (fun i : Fin 2 => i.castAdd 2) (fun j : Fin 2 => j.castAdd 2)

/-- Column-contraction (`modeB`) of `rankTwoNetTensor Q E` is `![Q + E, skewA, skewB, skewD]`. -/
theorem modeB_rankTwoNetTensor (Q E : Matrix (Fin 4) (Fin 4) ℝ) :
    modeB (rankTwoNetTensor Q E) = ![Q + E, skewA, skewB, skewD] := by
  funext j; ext i k; fin_cases j <;> rfl

theorem modeSwitchedMat_eq_leafMatrix_modeB (Q E : Matrix (Fin 4) (Fin 4) ℝ) (τ μ ν η : ℝ) :
    leafMatrix (modeB (rankTwoNetTensor Q E)) ![τ, μ, ν, η] = modeSwitchedMat Q E τ μ ν η := by
  rw [modeB_rankTwoNetTensor]; simp [leafMatrix, modeSwitchedMat, Fin.sum_univ_four, add_assoc]

/-- First universal identity of R62 eq. (4.5): `det W(0, μ, ν, η) = (ν² + η²)²`. -/
theorem modeSwitched_on_tau_zero (Q E : Matrix (Fin 4) (Fin 4) ℝ) (μ ν η : ℝ) :
    (modeSwitchedMat Q E 0 μ ν η).det = (ν ^ 2 + η ^ 2) ^ 2 := by
  rw [det_fin_four]; simp [modeSwitchedMat, skewA, skewB, skewD]; ring

private theorem det_add_mu_skewA (A : Matrix (Fin 4) (Fin 4) ℝ) :
    ∃ c₁ c₀ : ℝ, ∀ μ : ℝ, (A + μ • skewA).det = (topLeftBlock A).det * μ ^ 2 + c₁ * μ + c₀ := by
  have h0 : Fin.castAdd 2 (0 : Fin 2) = (0 : Fin 4) := rfl
  have h1 : Fin.castAdd 2 (1 : Fin 2) = (1 : Fin 4) := rfl
  refine ⟨((A + skewA).det - (A + (-1 : ℝ) • skewA).det) / 2, A.det, fun μ => ?_⟩
  simp only [det_fin_four, topLeftBlock, Matrix.det_fin_two, Matrix.submatrix_apply,
    Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, skewA, h0, h1,
    Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
  ring

/-- Second universal identity of R62 eq. (4.5): as a function of `μ`, `det W(τ, μ, ν, η)`
has degree at most `2` with `μ²` coefficient `det(G) * τ²`, where `G = topLeftBlock (Q + E)`. -/
theorem modeSwitched_deg_mu_two (Q E : Matrix (Fin 4) (Fin 4) ℝ) (τ ν η : ℝ) :
    ∃ c₁ c₀ : ℝ, ∀ μ : ℝ,
      (modeSwitchedMat Q E τ μ ν η).det =
        (topLeftBlock (Q + E)).det * τ ^ 2 * μ ^ 2 + c₁ * μ + c₀ := by
  let A : Matrix (Fin 4) (Fin 4) ℝ := modeSwitchedMat Q E τ 0 ν η
  obtain ⟨c₁, c₀, hA⟩ := det_add_mu_skewA A
  have hG : (topLeftBlock A).det = (topLeftBlock (Q + E)).det * τ ^ 2 := by
    simp [A, topLeftBlock, modeSwitchedMat, skewA, skewB, skewD, Matrix.det_fin_two]; ring
  refine ⟨c₁, c₀, fun μ => ?_⟩
  have heq : modeSwitchedMat Q E τ μ ν η = A + μ • skewA := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [A, modeSwitchedMat, skewA] <;> ring
  rw [heq, hA μ, hG]

/-! ### 3. Affine singular-point and rank-≤-2 analysis (Theorem 4.3 + Fable's repair) -/

/-- When `G = topLeftBlock (Q + E)` is invertible, no nonzero vector in
`H = {x | x 2 = 0 ∧ x 3 = 0}` lies in the kernel of any affine slice `W(1, μ, ν, η)`. -/
theorem modeSwitched_ker_not_in_H (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (hG : (topLeftBlock (Q + E)).det ≠ 0) (μ ν η : ℝ) (x : Fin 4 → ℝ)
    (hx : x ≠ 0) (hWx : modeSwitchedMat Q E 1 μ ν η *ᵥ x = 0) :
    x 2 ≠ 0 ∨ x 3 ≠ 0 := by
  by_contra hH; push Not at hH; obtain ⟨hx2, hx3⟩ := hH
  let u : Fin 2 → ℝ := ![x 0, x 1]
  have hu : u ≠ 0 := fun hu0 => hx <| by
    ext i; fin_cases i
    · simpa [u] using congrFun hu0 0
    · simpa [u] using congrFun hu0 1
    · exact hx2
    · exact hx3
  have hGu : topLeftBlock (Q + E) *ᵥ u = 0 := by
    ext i; have hi := congrFun hWx (i.castAdd 2)
    fin_cases i <;>
      simpa [topLeftBlock, u, modeSwitchedMat, skewA, skewB, skewD,
        Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two, hx2, hx3] using hi
  exact hG (Matrix.exists_mulVec_eq_zero_iff.mp ⟨u, hu, hGu⟩)

/-- For any `x ∉ H` (`x 2 ≠ 0 ∨ x 3 ≠ 0`), the three vectors
`skewA *ᵥ x`, `skewB *ᵥ x`, `skewD *ᵥ x` form a basis of `x^⊥`. -/
theorem skewNet_span_perp_of_not_in_H (x : Fin 4 → ℝ) (hx : x 2 ≠ 0 ∨ x 3 ≠ 0) :
    ∀ v : Fin 4 → ℝ, x ⬝ᵥ v = 0 →
      ∃! p : Fin 3 → ℝ,
        p 0 • (skewA *ᵥ x) + p 1 • (skewB *ᵥ x) + p 2 • (skewD *ᵥ x) = v := by
  let M := leafFourColumns x (skewA *ᵥ x) (skewB *ᵥ x) (skewD *ᵥ x)
  have hx23 : 0 < x 2 ^ 2 + x 3 ^ 2 := by
    rcases hx with h2 | h3
    · nlinarith [sq_pos_of_ne_zero h2, sq_nonneg (x 3)]
    · nlinarith [sq_pos_of_ne_zero h3, sq_nonneg (x 2)]
  have hx0 : x ≠ 0 := by rintro rfl; exact hx.elim (by simp) (by simp)
  have hxx : x ⬝ᵥ x ≠ 0 := fun h0 => hx0 (dotProduct_self_eq_zero.mp h0)
  have hMdet : M.det ≠ 0 := by rw [skewNet_canonical_det]; exact mul_ne_zero hxx hx23.ne'
  intro v hxv
  let u := M⁻¹ *ᵥ v
  have hMu_v : M *ᵥ u = v := by
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv M (isUnit_iff_ne_zero.mpr hMdet), Matrix.one_mulVec]
  rw [leafFourColumns_mulVec] at hMu_v
  have hu0 : u 0 = 0 := by
    have hd := congrArg (fun w => x ⬝ᵥ w) hMu_v
    simp only [dotProduct_add, dotProduct_smul, smul_eq_mul, hxv,
      leaf_skew_orthogonal skewA skewA_skew, leaf_skew_orthogonal skewB skewB_skew,
      leaf_skew_orthogonal skewD skewD_skew, mul_zero, add_zero] at hd
    exact (mul_eq_zero.mp hd).resolve_right hxx
  refine ⟨![u 1, u 2, u 3], by simpa [hu0] using hMu_v, fun p hp => ?_⟩
  have hMp : M *ᵥ ![0, p 0, p 1, p 2] = M *ᵥ u := by
    rw [leafFourColumns_mulVec, leafFourColumns_mulVec, hu0]
    simpa [hu0] using hp.trans hMu_v.symm
  have hzero : ![0, p 0, p 1, p 2] - u = 0 := by
    by_contra hne
    exact hMdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨_, hne, by rw [Matrix.mulVec_sub, hMp, sub_self]⟩)
  ext i; fin_cases i
  · simpa [sub_eq_zero] using congrFun hzero 1
  · simpa [sub_eq_zero] using congrFun hzero 2
  · simpa [sub_eq_zero] using congrFun hzero 3

/-- Annihilator corollary: for `x ∉ H`, any covector annihilating
`skewA *ᵥ x`, `skewB *ᵥ x`, `skewD *ᵥ x` is a scalar multiple of `x`. -/
theorem skewNet_annihilator_proportional (x : Fin 4 → ℝ) (hx : x 2 ≠ 0 ∨ x 3 ≠ 0)
    (l : Fin 4 → ℝ) (hA : l ⬝ᵥ (skewA *ᵥ x) = 0) (hB : l ⬝ᵥ (skewB *ᵥ x) = 0)
    (hD : l ⬝ᵥ (skewD *ᵥ x) = 0) : ∃ α : ℝ, l = α • x := by
  have hx0 : x ≠ 0 := by rintro rfl; exact hx.elim (by simp) (by simp)
  have hxx : x ⬝ᵥ x ≠ 0 := fun h0 => hx0 (dotProduct_self_eq_zero.mp h0)
  let α : ℝ := (l ⬝ᵥ x) / (x ⬝ᵥ x)
  let v : Fin 4 → ℝ := l - α • x
  have hxv : x ⬝ᵥ v = 0 := by
    simp only [v, dotProduct_sub, dotProduct_smul, smul_eq_mul, dotProduct_comm x l, α]
    field_simp [hxx]; ring
  obtain ⟨p, hp, _⟩ := skewNet_span_perp_of_not_in_H x hx v hxv
  have hvv : v ⬝ᵥ v = 0 := by
    calc v ⬝ᵥ v = v ⬝ᵥ (p 0 • (skewA *ᵥ x) + p 1 • (skewB *ᵥ x) + p 2 • (skewD *ᵥ x)) := by rw [hp]
      _ = 0 := by
        simp only [dotProduct_add, dotProduct_smul, smul_eq_mul, v, sub_dotProduct, smul_dotProduct,
          hA, hB, hD, leaf_skew_orthogonal skewA skewA_skew, leaf_skew_orthogonal skewB skewB_skew,
          leaf_skew_orthogonal skewD skewD_skew]; ring
  exact ⟨α, sub_eq_zero.mp (dotProduct_self_eq_zero.mp hvv)⟩

/-- Core affine singular-point theorem (R62 §4.3): when `G = topLeftBlock (Q + E)` is
invertible, any affine rank-3 singular point `(1, μ, ν, η)` with nonzero right kernel
vector `x` forces `Q *ᵥ x = 0`. -/
theorem modeSwitched_affine_rankThree_singular_forces_radQ
    (Q E : Matrix (Fin 4) (Fin 4) ℝ) (hQ : Q.IsSymm) (hE : Eᵀ = -E)
    (hG : (topLeftBlock (Q + E)).det ≠ 0) (μ ν η : ℝ) (x : Fin 4 → ℝ) (hx : x ≠ 0)
    (hsing : LeafModeSingular (modeB (rankTwoNetTensor Q E)) ![1, μ, ν, η])
    (hrank : (modeSwitchedMat Q E 1 μ ν η).rank = 3)
    (hWx : modeSwitchedMat Q E 1 μ ν η *ᵥ x = 0) : Q *ᵥ x = 0 := by
  let W := modeSwitchedMat Q E 1 μ ν η
  have hW_eq : leafMatrix (modeB (rankTwoNetTensor Q E)) ![1, μ, ν, η] = W :=
    modeSwitchedMat_eq_leafMatrix_modeB Q E 1 μ ν η
  have hWdet : W.det = 0 := by rw [← hW_eq]; exact hsing.1
  obtain ⟨l, hl_ne, hWtl⟩ :=
    Matrix.exists_mulVec_eq_zero_iff.mpr (show Wᵀ.det = 0 by rw [Matrix.det_transpose]; exact hWdet)
  have hlW : l ᵥ* W = 0 := by rwa [← Matrix.mulVec_transpose]
  obtain ⟨c, hc⟩ := leaf_adjugate_factor W x l hx hl_ne hWx hlW
  have hc0 : c ≠ 0 := fun h0 => adjugate_ne_zero_of_rank_eq_three W hrank (by rw [hc, h0, zero_smul])
  have hpair (z : Fin 4 → ℝ) : l ⬝ᵥ (leafMatrix (modeB (rankTwoNetTensor Q E)) z *ᵥ x) = 0 := by
    have hd2 : HasDerivAt
        (fun t : ℝ => (leafMatrix (modeB (rankTwoNetTensor Q E)) (![1, μ, ν, η] + t • z)).det)
        (leafDetDifferential W (leafMatrix (modeB (rankTwoNetTensor Q E)) z)) 0 := by
      simpa only [leafMatrix_affine_local, hW_eq] using
        leaf_hasDerivAt_det W (leafMatrix (modeB (rankTwoNetTensor Q E)) z)
    have hdiff0 := hd2.unique (hsing.2 z)
    rw [leaf_detDifferential_of_adjugate W _ x l c hc] at hdiff0
    exact (mul_eq_zero.mp hdiff0).resolve_left hc0
  have hA : l ⬝ᵥ (skewA *ᵥ x) = 0 := by
    simpa [modeSwitchedMat_eq_leafMatrix_modeB, modeSwitchedMat] using hpair ![0, 1, 0, 0]
  have hB : l ⬝ᵥ (skewB *ᵥ x) = 0 := by
    simpa [modeSwitchedMat_eq_leafMatrix_modeB, modeSwitchedMat] using hpair ![0, 0, 1, 0]
  have hD : l ⬝ᵥ (skewD *ᵥ x) = 0 := by
    simpa [modeSwitchedMat_eq_leafMatrix_modeB, modeSwitchedMat] using hpair ![0, 0, 0, 1]
  obtain ⟨α, hlx⟩ := skewNet_annihilator_proportional x
    (modeSwitched_ker_not_in_H Q E hG μ ν η x hx hWx) l hA hB hD
  have hα : α ≠ 0 := fun h0 => hl_ne (by simp [hlx, h0])
  have hWtx : Wᵀ *ᵥ x = 0 := by
    rw [hlx, Matrix.mulVec_smul] at hWtl; exact (smul_eq_zero.mp hWtl).resolve_left hα
  have hsym : W + Wᵀ = (2 : ℝ) • Q := by
    simp only [W, modeSwitchedMat, one_smul, Matrix.transpose_add, Matrix.transpose_smul,
      hQ.eq, hE, skewA_skew, skewB_skew, skewD_skew, smul_neg]
    ext i j; simp; ring
  have h2Q : (2 : ℝ) • (Q *ᵥ x) = 0 := by
    rw [← Matrix.smul_mulVec, ← hsym, Matrix.add_mulVec, hWx, hWtx, add_zero]
  exact (smul_eq_zero.mp h2Q).resolve_left two_ne_zero

/-- Real quadratic form of Lorentzian signature `(3, 1)`. -/
def IsSignature31 (Q : Matrix (Fin 4) (Fin 4) ℝ) : Prop :=
  ∃ P : Matrix (Fin 4) (Fin 4) ℝ, P.det ≠ 0 ∧ Pᵀ * Q * P = Matrix.diagonal ![1, 1, 1, -1]

/-- Real quadratic form of degenerate indefinite signature `(2, 1, 0)`. -/
def IsSignature210 (Q : Matrix (Fin 4) (Fin 4) ℝ) : Prop :=
  ∃ P : Matrix (Fin 4) (Fin 4) ℝ, P.det ≠ 0 ∧ Pᵀ * Q * P = Matrix.diagonal ![1, 1, -1, 0]

private theorem modeSwitched_ker_isotropic (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (hE : Eᵀ = -E) (μ ν η : ℝ) {x : Fin 4 → ℝ}
    (hWx : modeSwitchedMat Q E 1 μ ν η *ᵥ x = 0) : x ⬝ᵥ (Q *ᵥ x) = 0 := by
  have h0 := congrArg (fun v => x ⬝ᵥ v) hWx
  simp only [modeSwitchedMat, one_smul, Matrix.add_mulVec, Matrix.smul_mulVec,
    dotProduct_add, dotProduct_smul, smul_eq_mul, dotProduct_zero,
    leaf_skew_orthogonal E hE x, leaf_skew_orthogonal skewA skewA_skew x,
    leaf_skew_orthogonal skewB skewB_skew x, leaf_skew_orthogonal skewD skewD_skew x,
    mul_zero, add_zero] at h0
  exact h0

private theorem congr_quad_eval (Q P : Matrix (Fin 4) (Fin 4) ℝ) (y : Fin 4 → ℝ) :
    (P *ᵥ y) ⬝ᵥ (Q *ᵥ (P *ᵥ y)) = y ⬝ᵥ ((Pᵀ * Q * P) *ᵥ y) := by
  symm; rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
    Matrix.vecMul_transpose, Matrix.mulVec_mulVec]

/-- In signature `(3, 1)`, no affine slice `W(1, μ, ν, η)` has rank `≤ 2`
(its kernel is totally isotropic, violating Witt index `1`). -/
theorem signature31_no_affine_rankLeTwo (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (hE : Eᵀ = -E) (h31 : IsSignature31 Q) (μ ν η : ℝ) :
    ¬ (modeSwitchedMat Q E 1 μ ν η).rank ≤ 2 := by
  obtain ⟨P, hPdet, hPQ⟩ := h31; intro hle
  obtain ⟨w, hw_ne, hWw, hy3⟩ := ker_twoDim_exists_coord_zero _ P hle 3
  let y : Fin 4 → ℝ := P⁻¹ *ᵥ w
  have hPy : P *ᵥ y = w := by
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hPdet), Matrix.one_mulVec]
  have hwQ := modeSwitched_ker_isotropic Q E hE μ ν η hWw
  rw [← hPy, congr_quad_eval, hPQ] at hwQ
  simp [Matrix.mulVec_diagonal, dotProduct, Fin.sum_univ_four] at hwQ
  have hy_diag : y 0 ^ 2 + y 1 ^ 2 + y 2 ^ 2 = 0 := by
    have hy3' : y 3 = 0 := hy3; rw [hy3'] at hwQ; nlinarith
  have hy0 : y = 0 := by
    ext i; fin_cases i
    · change y 0 = 0; nlinarith [sq_nonneg (y 0), sq_nonneg (y 1), sq_nonneg (y 2)]
    · change y 1 = 0; nlinarith [sq_nonneg (y 0), sq_nonneg (y 1), sq_nonneg (y 2)]
    · change y 2 = 0; nlinarith [sq_nonneg (y 0), sq_nonneg (y 1), sq_nonneg (y 2)]
    · exact hy3
  exact hw_ne (by rw [← hPy, hy0, Matrix.mulVec_zero])

/-- In signature `(2, 1, 0)`, every affine slice `W(1, μ, ν, η)` of rank `≤ 2`
contains a nonzero vector of `rad Q` in its kernel. -/
theorem signature210_affine_rankLeTwo_kills_radQ (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (hE : Eᵀ = -E) (h210 : IsSignature210 Q) (μ ν η : ℝ)
    (hle : (modeSwitchedMat Q E 1 μ ν η).rank ≤ 2) :
    ∃ w : Fin 4 → ℝ, w ≠ 0 ∧ Q *ᵥ w = 0 ∧ modeSwitchedMat Q E 1 μ ν η *ᵥ w = 0 := by
  obtain ⟨P, hPdet, hPQ⟩ := h210
  obtain ⟨w, hw_ne, hWw, hy2⟩ := ker_twoDim_exists_coord_zero _ P hle 2
  let y : Fin 4 → ℝ := P⁻¹ *ᵥ w
  have hPy : P *ᵥ y = w := by
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hPdet), Matrix.one_mulVec]
  have hwQ := modeSwitched_ker_isotropic Q E hE μ ν η hWw
  rw [← hPy, congr_quad_eval, hPQ] at hwQ
  simp [Matrix.mulVec_diagonal, dotProduct, Fin.sum_univ_four] at hwQ
  have hy2' : y 2 = 0 := hy2
  have hy0 : y 0 = 0 := by rw [hy2'] at hwQ; nlinarith [sq_nonneg (y 0), sq_nonneg (y 1)]
  have hy1 : y 1 = 0 := by rw [hy2'] at hwQ; nlinarith [sq_nonneg (y 0), sq_nonneg (y 1)]
  have hQw : Q *ᵥ w = 0 := by
    have hPtu : IsUnit Pᵀ.det := isUnit_iff_ne_zero.mpr (by rw [Matrix.det_transpose]; exact hPdet)
    have hDy : Matrix.diagonal (![1, 1, -1, 0] : Fin 4 → ℝ) *ᵥ y = 0 := by
      ext i; fin_cases i <;> simp [Matrix.mulVec_diagonal, hy0, hy1, hy2']
    have hPtQw : Pᵀ *ᵥ (Q *ᵥ w) = 0 := by
      rw [← hPy, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, hPQ, hDy]
    calc Q *ᵥ w = (Pᵀ⁻¹ * Pᵀ) *ᵥ (Q *ᵥ w) := by
          rw [Matrix.nonsing_inv_mul _ hPtu, Matrix.one_mulVec]
      _ = Pᵀ⁻¹ *ᵥ (Pᵀ *ᵥ (Q *ᵥ w)) := (Matrix.mulVec_mulVec _ _ _).symm
      _ = 0 := by rw [hPtQw, Matrix.mulVec_zero]
  exact ⟨w, hw_ne, hQw, hWw⟩

/-- **Fable Audit #84 repair (Target 2):** in signature `(2, 1, 0)` with `rad Q ⊂ H`
and invertible `G`, NO affine slice `W(1, μ, ν, η)` has rank `≤ 2`. -/
theorem signature210_radQ_subset_H_no_affine_rankLeTwo (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (hE : Eᵀ = -E) (hG : (topLeftBlock (Q + E)).det ≠ 0) (h210 : IsSignature210 Q)
    (hrad : ∀ x : Fin 4 → ℝ, Q *ᵥ x = 0 → x 2 = 0 ∧ x 3 = 0) (μ ν η : ℝ) :
    ¬ (modeSwitchedMat Q E 1 μ ν η).rank ≤ 2 := by
  intro hle
  obtain ⟨w, hw_ne, hQw, hWw⟩ := signature210_affine_rankLeTwo_kills_radQ Q E hE h210 μ ν η hle
  have hH := hrad w hQw
  exact (modeSwitched_ker_not_in_H Q E hG μ ν η w hw_ne hWw).elim (fun h2 => h2 hH.1) (fun h3 => h3 hH.2)

/-- `skewA` (`![0, 1, 0, 0]`) is always a singular point of `modeB (rankTwoNetTensor Q E)`. -/
theorem modeSwitched_skewA_singular (Q E : Matrix (Fin 4) (Fin 4) ℝ) :
    LeafModeSingular (modeB (rankTwoNetTensor Q E)) ![0, 1, 0, 0] := by
  have hmat : leafMatrix (modeB (rankTwoNetTensor Q E)) ![0, 1, 0, 0] = skewA := by
    rw [modeSwitchedMat_eq_leafMatrix_modeB]; simp [modeSwitchedMat]
  have hadj : skewA.adjugate = 0 :=
    leaf_singular_skew_adjugate_zero skewA skewA_skew ![1, 0, 0, 0]
      (by intro h; have := congrFun h 0; norm_num at this)
      (by ext i; fin_cases i <;> simp [skewA, Matrix.mulVec, dotProduct, Fin.sum_univ_four])
  refine ⟨by rw [hmat, det_fin_four]; simp [skewA], fun z => ?_⟩
  have hdiff : leafDetDifferential skewA (leafMatrix (modeB (rankTwoNetTensor Q E)) z) = 0 := by
    simpa using leaf_detDifferential_of_adjugate skewA
      (leafMatrix (modeB (rankTwoNetTensor Q E)) z) 0 0 0 (by simp [hadj])
  simpa only [leafMatrix_affine_local, hmat, hdiff] using
    leaf_hasDerivAt_det skewA (leafMatrix (modeB (rankTwoNetTensor Q E)) z)

/-- **Unique real projective singular point (Theorem 4.3 + Fable's repair):**
when `Q` is `(3, 1)` OR `(2, 1, 0)` with `rad Q ⊂ H`, and `det G ≠ 0`, EVERY nonzero
real singular point of `modeB (rankTwoNetTensor Q E)` is proportional to `![0, 1, 0, 0]`. -/
theorem modeSwitched_only_singular_point_skewA_of_31_or_210RadInH
    (Q E : Matrix (Fin 4) (Fin 4) ℝ) (hQ : Q.IsSymm) (hE : Eᵀ = -E)
    (hG : (topLeftBlock (Q + E)).det ≠ 0)
    (hsig : IsSignature31 Q ∨
      (IsSignature210 Q ∧ ∀ x : Fin 4 → ℝ, Q *ᵥ x = 0 → x 2 = 0 ∧ x 3 = 0))
    (p : Fin 4 → ℝ)
    (hsing : LeafModeSingular (modeB (rankTwoNetTensor Q E)) p) :
    p = p 1 • ![0, 1, 0, 0] := by
  by_cases hτ : p 0 = 0
  · have hdet := hsing.1
    rw [show p = ![0, p 1, p 2, p 3] by ext i; fin_cases i <;> simp [hτ],
      modeSwitchedMat_eq_leafMatrix_modeB, modeSwitched_on_tau_zero] at hdet
    have h23 : p 2 ^ 2 + p 3 ^ 2 = 0 := eq_zero_of_pow_eq_zero hdet
    have hp2 : p 2 = 0 := by nlinarith [sq_nonneg (p 2), sq_nonneg (p 3)]
    have hp3 : p 3 = 0 := by nlinarith [sq_nonneg (p 2), sq_nonneg (p 3)]
    ext i; fin_cases i <;> simp [hτ, hp2, hp3]
  · exfalso
    let q : Fin 4 → ℝ := (p 0)⁻¹ • p
    have hq_eq : q = ![1, q 1, q 2, q 3] := by ext i; fin_cases i <;> simp [q, inv_mul_cancel₀ hτ]
    have hq_sing : LeafModeSingular (modeB (rankTwoNetTensor Q E)) ![1, q 1, q 2, q 3] := by
      rw [← hq_eq]; exact leafModeSingular_smul _ p (inv_ne_zero hτ) hsing
    have hWdet : (modeSwitchedMat Q E 1 (q 1) (q 2) (q 3)).det = 0 := by
      rw [← modeSwitchedMat_eq_leafMatrix_modeB]; exact hq_sing.1
    have hWle3 := matrix_rank_le_of_det_eq_zero _ hWdet
    have hnotle2 : ¬ (modeSwitchedMat Q E 1 (q 1) (q 2) (q 3)).rank ≤ 2 := by
      rcases hsig with h31 | ⟨h210, hrad⟩
      · exact signature31_no_affine_rankLeTwo Q E hE h31 (q 1) (q 2) (q 3)
      · exact signature210_radQ_subset_H_no_affine_rankLeTwo Q E hE hG h210 hrad (q 1) (q 2) (q 3)
    obtain ⟨x, hx_ne, hWx⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hWdet
    have hQx := modeSwitched_affine_rankThree_singular_forces_radQ Q E hQ hE hG
      (q 1) (q 2) (q 3) x hx_ne hq_sing (by omega) hWx
    rcases hsig with ⟨P, _, hPQ⟩ | ⟨_, hrad⟩
    · have hQdet : Q.det ≠ 0 := fun hQ0 => by
        have h1 := congrArg Matrix.det hPQ
        simp [Matrix.det_mul, Matrix.det_transpose, hQ0, Matrix.det_diagonal, Fin.prod_univ_four] at h1
      exact hQdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨x, hx_ne, hQx⟩)
    · have hH := hrad x hQx
      exact (modeSwitched_ker_not_in_H Q E hG (q 1) (q 2) (q 3) x hx_ne hWx).elim
        (fun h2 => h2 hH.1) (fun h3 => h3 hH.2)

/-- **Fable Audit #84 unconditional `(2, 1, 0)` consequence:** even without assuming
`rad Q ⊂ H` or `rad Q ⊄ H`, when `Q` has signature `(2, 1, 0)` and `det G ≠ 0`,
`modeB (rankTwoNetTensor Q E)` has AT MOST ONE affine singular point `(1, μ, ν, η)`. -/
theorem modeSwitched_signature210_at_most_one_affine_singular
    (Q E : Matrix (Fin 4) (Fin 4) ℝ) (hQ : Q.IsSymm) (hE : Eᵀ = -E)
    (hG : (topLeftBlock (Q + E)).det ≠ 0) (h210 : IsSignature210 Q)
    (μ₁ ν₁ η₁ μ₂ ν₂ η₂ : ℝ)
    (hs₁ : LeafModeSingular (modeB (rankTwoNetTensor Q E)) ![1, μ₁, ν₁, η₁])
    (hs₂ : LeafModeSingular (modeB (rankTwoNetTensor Q E)) ![1, μ₂, ν₂, η₂]) :
    μ₁ = μ₂ ∧ ν₁ = ν₂ ∧ η₁ = η₂ := by
  obtain ⟨P, hPdet, hPQ⟩ := h210
  have hPu : IsUnit P.det := isUnit_iff_ne_zero.mpr hPdet
  let r₀ : Fin 4 → ℝ := P *ᵥ ![0, 0, 0, 1]
  have hr₀_ne : r₀ ≠ 0 := fun h0 => by
    have h1 : (![0, 0, 0, 1] : Fin 4 → ℝ) = 0 := by
      calc (![0, 0, 0, 1] : Fin 4 → ℝ) = (P⁻¹ * P) *ᵥ ![0, 0, 0, 1] := by
            rw [Matrix.nonsing_inv_mul P hPu, Matrix.one_mulVec]
        _ = P⁻¹ *ᵥ r₀ := (Matrix.mulVec_mulVec _ _ _).symm
        _ = 0 := by rw [h0, Matrix.mulVec_zero]
    have := congrFun h1 3; norm_num at this
  have hrad_prop (x : Fin 4 → ℝ) (hQx : Q *ᵥ x = 0) : ∃ α : ℝ, x = α • r₀ := by
    let y : Fin 4 → ℝ := P⁻¹ *ᵥ x
    have hPy : P *ᵥ y = x := by rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv P hPu, Matrix.one_mulVec]
    have hDy : Matrix.diagonal (![1, 1, -1, 0] : Fin 4 → ℝ) *ᵥ y = 0 := by
      rw [← hPQ, Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hPy, hQx, Matrix.mulVec_zero]
    have hy0 : y 0 = 0 := by simpa [Matrix.mulVec_diagonal] using congrFun hDy 0
    have hy1 : y 1 = 0 := by simpa [Matrix.mulVec_diagonal] using congrFun hDy 1
    have hy2 : y 2 = 0 := by have := congrFun hDy 2; simp [Matrix.mulVec_diagonal] at this; exact this
    refine ⟨y 3, ?_⟩
    have hy_eq : y = y 3 • ![0, 0, 0, 1] := by ext i; fin_cases i <;> simp [hy0, hy1, hy2]
    calc x = P *ᵥ y := hPy.symm
      _ = P *ᵥ (y 3 • ![0, 0, 0, 1]) := congrArg (P *ᵥ ·) hy_eq
      _ = y 3 • r₀ := Matrix.mulVec_smul P (y 3) _
  have hkills (μ ν η : ℝ)
      (hs : LeafModeSingular (modeB (rankTwoNetTensor Q E)) ![1, μ, ν, η]) :
      modeSwitchedMat Q E 1 μ ν η *ᵥ r₀ = 0 := by
    have hWdet : (modeSwitchedMat Q E 1 μ ν η).det = 0 := by
      rw [← modeSwitchedMat_eq_leafMatrix_modeB]; exact hs.1
    have hWle3 := matrix_rank_le_of_det_eq_zero _ hWdet
    obtain ⟨w, hw_ne, hQw, hWw⟩ :
        ∃ w ≠ 0, Q *ᵥ w = 0 ∧ modeSwitchedMat Q E 1 μ ν η *ᵥ w = 0 := by
      by_cases hle2 : (modeSwitchedMat Q E 1 μ ν η).rank ≤ 2
      · exact signature210_affine_rankLeTwo_kills_radQ Q E hE ⟨P, hPdet, hPQ⟩ μ ν η hle2
      · obtain ⟨x, hx_ne, hWx⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hWdet
        exact ⟨x, hx_ne, modeSwitched_affine_rankThree_singular_forces_radQ Q E hQ hE hG
          μ ν η x hx_ne hs (by omega) hWx, hWx⟩
    obtain ⟨α, hw_eq⟩ := hrad_prop w hQw
    rw [hw_eq, Matrix.mulVec_smul] at hWw
    exact (smul_eq_zero.mp hWw).resolve_left (fun h0 => hw_ne (by simp [hw_eq, h0]))
  have h1 := hkills μ₁ ν₁ η₁ hs₁; have h2 := hkills μ₂ ν₂ η₂ hs₂
  have hrH := modeSwitched_ker_not_in_H Q E hG μ₁ ν₁ η₁ r₀ hr₀_ne h1
  have hsub : (μ₁ - μ₂) • (skewA *ᵥ r₀) + (ν₁ - ν₂) • (skewB *ᵥ r₀) +
      (η₁ - η₂) • (skewD *ᵥ r₀) = 0 := by
    have hd := congrArg₂ (· - ·) h1 h2
    simp only [sub_self, ← Matrix.sub_mulVec] at hd
    have hmat : modeSwitchedMat Q E 1 μ₁ ν₁ η₁ - modeSwitchedMat Q E 1 μ₂ ν₂ η₂ =
        (μ₁ - μ₂) • skewA + (ν₁ - ν₂) • skewB + (η₁ - η₂) • skewD := by
      simp [modeSwitchedMat, sub_smul]; abel
    rw [hmat, Matrix.add_mulVec, Matrix.add_mulVec,
      Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec] at hd; exact hd
  obtain ⟨_, _, huniq⟩ := skewNet_span_perp_of_not_in_H r₀ hrH 0 (dotProduct_zero r₀)
  have hz : ![μ₁ - μ₂, ν₁ - ν₂, η₁ - η₂] = ![0, 0, 0] :=
    (huniq ![μ₁ - μ₂, ν₁ - ν₂, η₁ - η₂] (by simpa using hsub)).trans (huniq ![0, 0, 0] (by simp)).symm
  exact ⟨sub_eq_zero.mp (congrFun hz 0), sub_eq_zero.mp (congrFun hz 1), sub_eq_zero.mp (congrFun hz 2)⟩

/-- Sign change of `det W` for signature `(3, 1)` or `(2, 1, 0)` with `rad Q ⊂ H`
and invertible `G`: `det W` takes `+1 > 0` at `![0, 0, 1, 0]` and strictly negative values. -/
theorem modeSwitched_signChanging_of_31_or_210RadInH
    (Q E : Matrix (Fin 4) (Fin 4) ℝ) (hQ : Q.IsSymm) (hE : Eᵀ = -E)
    (hG : (topLeftBlock (Q + E)).det ≠ 0)
    (hsig : IsSignature31 Q ∨
      (IsSignature210 Q ∧ ∀ x : Fin 4 → ℝ, Q *ᵥ x = 0 → x 2 = 0 ∧ x 3 = 0)) :
    ∃ p : Fin 4 → ℝ, (leafMatrix (modeB (rankTwoNetTensor Q E)) p).det < 0 := by
  have hnot_all_H (P : Matrix (Fin 4) (Fin 4) ℝ) (hP : P.det ≠ 0)
      (ys : Fin 3 → Fin 4 → ℝ) (hli : LinearIndependent ℝ ys) :
      ∃ i : Fin 3, (P *ᵥ ys i) 2 ≠ 0 ∨ (P *ᵥ ys i) 3 ≠ 0 := by
    by_contra hall; push Not at hall
    let f : (Fin 4 → ℝ) →ₗ[ℝ] (Fin 2 → ℝ) :=
      { toFun := fun v => ![v 0, v 1]
        map_add' := fun _ _ => by ext i; fin_cases i <;> rfl
        map_smul' := fun _ _ => by ext i; fin_cases i <;> rfl }
    have hliP : LinearIndependent ℝ (fun i : Fin 3 => P *ᵥ ys i) := by
      rw [Fintype.linearIndependent_iff]; intro g hg
      have hPsum : P *ᵥ (∑ i : Fin 3, g i • ys i) = 0 := by
        simpa [Matrix.mulVec_sum, Matrix.mulVec_smul] using hg
      exact Fintype.linearIndependent_iff.mp hli g (by
        by_contra hne; exact hP (Matrix.exists_mulVec_eq_zero_iff.mp ⟨_, hne, hPsum⟩))
    have hlif : LinearIndependent ℝ (fun i : Fin 3 => f (P *ᵥ ys i)) := by
      rw [Fintype.linearIndependent_iff]; intro g hg
      refine Fintype.linearIndependent_iff.mp hliP g ?_
      ext k; fin_cases k
      · simpa [f, Finset.sum_apply] using congrFun hg 0
      · simpa [f, Finset.sum_apply] using congrFun hg 1
      · simp [Finset.sum_apply, fun i => (hall i).1]
      · simp [Finset.sum_apply, fun i => (hall i).2]
    have hcard := hlif.fintype_card_le_finrank; simp at hcard
  have hex_x : ∃ x : Fin 4 → ℝ, x ⬝ᵥ (Q *ᵥ x) = 0 ∧ (x 2 ≠ 0 ∨ x 3 ≠ 0) := by
    rcases hsig with ⟨P, hPdet, hPQ⟩ | ⟨⟨P, hPdet, hPQ⟩, _⟩
    · let ys : Fin 3 → Fin 4 → ℝ := ![![1, 0, 0, 1], ![-1, 0, 0, 1], ![0, 1, 0, 1]]
      have hli : LinearIndependent ℝ ys := by
        rw [Fintype.linearIndependent_iff]; intro g hg
        have h0 := congrFun hg 0; have h1 := congrFun hg 1; have h3 := congrFun hg 3
        simp [ys, Fin.sum_univ_three] at h0 h1 h3
        intro i; fin_cases i <;> dsimp <;> linarith
      obtain ⟨i, hi⟩ := hnot_all_H P hPdet ys hli
      refine ⟨P *ᵥ ys i, ?_, hi⟩
      rw [congr_quad_eval, hPQ]
      fin_cases i <;> simp [ys, Matrix.mulVec_diagonal, dotProduct, Fin.sum_univ_four]
    · let ys : Fin 3 → Fin 4 → ℝ := ![![1, 0, 1, 0], ![-1, 0, 1, 0], ![0, 1, 1, 0]]
      have hli : LinearIndependent ℝ ys := by
        rw [Fintype.linearIndependent_iff]; intro g hg
        have h0 := congrFun hg 0; have h1 := congrFun hg 1; have h2 := congrFun hg 2
        simp [ys, Fin.sum_univ_three] at h0 h1 h2
        intro i; fin_cases i <;> dsimp <;> linarith
      obtain ⟨i, hi⟩ := hnot_all_H P hPdet ys hli
      refine ⟨P *ᵥ ys i, ?_, hi⟩
      rw [congr_quad_eval, hPQ]
      fin_cases i <;> simp [ys, Matrix.mulVec_diagonal, dotProduct, Fin.sum_univ_four]
  obtain ⟨x, hxQ, hxH⟩ := hex_x
  have hx_ne : x ≠ 0 := by rintro rfl; exact hxH.elim (by simp) (by simp)
  have hperp : x ⬝ᵥ (-((Q + E) *ᵥ x)) = 0 := by
    rw [dotProduct_neg, Matrix.add_mulVec, dotProduct_add, hxQ, leaf_skew_orthogonal E hE x]; ring
  obtain ⟨u, hu, _⟩ := skewNet_span_perp_of_not_in_H x hxH (-((Q + E) *ᵥ x)) hperp
  let q : Fin 4 → ℝ := ![1, u 0, u 1, u 2]
  have hWq : modeSwitchedMat Q E 1 (u 0) (u 1) (u 2) *ᵥ x = 0 := by
    simp only [modeSwitchedMat, one_smul, Matrix.add_mulVec, Matrix.smul_mulVec]
    rw [← Matrix.add_mulVec, add_assoc, add_assoc, ← add_assoc (u 0 • _), hu, add_neg_cancel]
  have hdet0 : (leafMatrix (modeB (rankTwoNetTensor Q E)) q).det = 0 := by
    rw [modeSwitchedMat_eq_leafMatrix_modeB]; exact Matrix.exists_mulVec_eq_zero_iff.mp ⟨x, hx_ne, hWq⟩
  have hnsing : ¬ LeafModeSingular (modeB (rankTwoNetTensor Q E)) q := fun hs => by
    have hprop := modeSwitched_only_singular_point_skewA_of_31_or_210RadInH Q E hQ hE hG hsig q hs
    have := congrFun hprop 0; norm_num [q] at this
  have hnotall : ¬ ∀ z : Fin 4 → ℝ,
      leafDetDifferential (leafMatrix (modeB (rankTwoNetTensor Q E)) q)
        (leafMatrix (modeB (rankTwoNetTensor Q E)) z) = 0 := fun hall =>
    hnsing ⟨hdet0, fun z => by
      simpa only [leafMatrix_affine_local, hall z] using
        leaf_hasDerivAt_det (leafMatrix (modeB (rankTwoNetTensor Q E)) q)
          (leafMatrix (modeB (rankTwoNetTensor Q E)) z)⟩
  push Not at hnotall; obtain ⟨z, hz⟩ := hnotall
  have hd : HasDerivAt
      (fun t : ℝ => (leafMatrix (modeB (rankTwoNetTensor Q E)) (q + t • z)).det)
      (leafDetDifferential (leafMatrix (modeB (rankTwoNetTensor Q E)) q)
        (leafMatrix (modeB (rankTwoNetTensor Q E)) z)) 0 := by
    simpa only [leafMatrix_affine_local] using
      leaf_hasDerivAt_det (leafMatrix (modeB (rankTwoNetTensor Q E)) q)
        (leafMatrix (modeB (rankTwoNetTensor Q E)) z)
  obtain ⟨t, ht⟩ := exists_neg_of_hasDerivAt_ne_zero (by simpa using hdet0) hd hz
  exact ⟨q + t • z, ht⟩

/-! ### 4. Rank-8 closures: singular `G`, infinite rank-≤-2 locus, and reducible quadrics -/

/-- When the upper-left `2 × 2` block `G = topLeftBlock (Q + E)` vanishes,
`modeB (rankTwoNetTensor Q E)` has a common `2 × 2` zero corner, giving
`HasRankLe (rankTwoNetTensor Q E) 8` unconditionally. -/
theorem rankTwoNet_zeroG_hasRankLe_eight (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (hG : topLeftBlock (Q + E) = 0) : HasRankLe (rankTwoNetTensor Q E) 8 := by
  apply hasRankLe_modeB_inv
  let v : Fin 2 → Fin 4 → ℝ := ![Pi.single 0 1, Pi.single 1 1]
  have hv : LinearIndependent ℝ v := by
    rw [Fintype.linearIndependent_iff]; intro g hg i
    have h0 := congrFun hg 0; have h1 := congrFun hg 1
    simp [v, Fin.sum_univ_two] at h0 h1; fin_cases i <;> assumption
  have h00 : Q 0 0 + E 0 0 = 0 := congrFun (congrFun hG 0) 0
  have h01 : Q 0 1 + E 0 1 = 0 := congrFun (congrFun hG 0) 1
  have h10 : Q 1 0 + E 1 0 = 0 := congrFun (congrFun hG 1) 0
  have h11 : Q 1 1 + E 1 1 = 0 := congrFun (congrFun hG 1) 1
  refine two_plane_image_hasRankLe_eight (modeB (rankTwoNetTensor Q E)) v hv
    (Pi.single 2 1) (Pi.single 3 1) fun k j => ?_
  rw [modeB_rankTwoNetTensor]
  refine ⟨(![Q + E, skewA, skewB, skewD] k *ᵥ v j) 2,
          (![Q + E, skewA, skewB, skewD] k *ᵥ v j) 3, ?_⟩
  ext i
  fin_cases k <;> fin_cases j <;> fin_cases i <;>
    simp [v, skewA, skewB, skewD, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  · exact h00
  · exact h10
  · exact h01
  · exact h11

/-- **Singular-`G` R43 Theorem 1 structural hypothesis (R62 §4.3):**
whenever `(topLeftBlock (Q + E)).det = 0`, the mode-switched slice space
`V = span (range (modeB (rankTwoNetTensor Q E)))` contains `skewA` of rank `2`
and a nonzero `k ∈ H` with `skewA *ᵥ k = 0` and `{X *ᵥ k | X ∈ V} = range skewA`,
matching the exact hypotheses of R43 Lemma 1.1 / Theorem 1. -/
theorem rankTwoNet_singularG_r43_hypothesis (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (hG : (topLeftBlock (Q + E)).det = 0) :
    let V : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ) :=
      Submodule.span ℝ (Set.range (modeB (rankTwoNetTensor Q E)))
    skewA ∈ V ∧ skewA.rank = 2 ∧
    ∃ k : Fin 4 → ℝ, k ≠ 0 ∧ k 2 = 0 ∧ k 3 = 0 ∧ skewA *ᵥ k = 0 ∧
      (∀ X ∈ V, X *ᵥ k ∈ LinearMap.range skewA.mulVecLin) ∧
      (∀ y ∈ LinearMap.range skewA.mulVecLin, ∃ X ∈ V, X *ᵥ k = y) := by
  intro V
  have hmode := modeB_rankTwoNetTensor Q E
  have hA_mem : skewA ∈ V := Submodule.subset_span ⟨1, by rw [hmode]; rfl⟩
  have hB_mem : skewB ∈ V := Submodule.subset_span ⟨2, by rw [hmode]; rfl⟩
  have hD_mem : skewD ∈ V := Submodule.subset_span ⟨3, by rw [hmode]; rfl⟩
  have hA_rank : skewA.rank = 2 := by
    apply le_antisymm
    · let U : Matrix (Fin 4) (Fin 2) ℝ := !![0, 0; 0, 0; 1, 0; 0, 1]
      let W : Matrix (Fin 2) (Fin 4) ℝ := !![0, 0, 0, 1; 0, 0, -1, 0]
      have hUW : skewA = U * W := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [skewA, U, W, Matrix.mul_apply, Fin.sum_univ_two]
      rw [hUW]; exact (Matrix.rank_mul_le_left U W).trans (by simpa using Matrix.rank_le_width U)
    · let r : Fin 2 → Fin 4 := fun i => i.natAdd 2
      have hdet : (skewA.submatrix r r).det ≠ 0 := by rw [Matrix.det_fin_two]; norm_num [skewA, r]
      have hr2 : (skewA.submatrix r r).rank = 2 := by simpa using Matrix.rank_of_det_ne_zero hdet
      exact hr2 ▸ Matrix.rank_submatrix_le skewA r r
  obtain ⟨u, hu_ne, hGu⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hG
  let k : Fin 4 → ℝ := ![u 0, u 1, 0, 0]
  have hk_ne : k ≠ 0 := fun h0 => hu_ne <| by
    ext i; fin_cases i
    · simpa [k] using congrFun h0 0
    · simpa [k] using congrFun h0 1
  have hAk : skewA *ᵥ k = 0 := by
    ext i; fin_cases i <;> simp [skewA, k, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  have hmem_range (y : Fin 4 → ℝ) (hy0 : y 0 = 0) (hy1 : y 1 = 0) :
      y ∈ LinearMap.range skewA.mulVecLin :=
    ⟨![0, 0, -y 3, y 2], by ext i; fin_cases i <;> simp [skewA, Matrix.mulVec, dotProduct, Fin.sum_univ_four, hy0, hy1]⟩
  have hgen (idx : Fin 4) : modeB (rankTwoNetTensor Q E) idx *ᵥ k ∈ LinearMap.range skewA.mulVecLin := by
    rw [hmode]; apply hmem_range
    · fin_cases idx
      · simpa [topLeftBlock, k, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two] using congrFun hGu 0
      all_goals simp [skewA, skewB, skewD, k, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    · fin_cases idx
      · simpa [topLeftBlock, k, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_two] using congrFun hGu 1
      all_goals simp [skewA, skewB, skewD, k, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  have hincl : ∀ X ∈ V, X *ᵥ k ∈ LinearMap.range skewA.mulVecLin := fun X hX =>
    Submodule.span_induction (by rintro _ ⟨idx, rfl⟩; exact hgen idx) (by simp)
      (fun _ _ _ _ hA hB => by rw [Matrix.add_mulVec]; exact Submodule.add_mem _ hA hB)
      (fun a _ _ hA => by rw [Matrix.smul_mulVec]; exact Submodule.smul_mem _ a hA) hX
  have hu2 : u 0 ^ 2 + u 1 ^ 2 ≠ 0 := fun h0 => hu_ne <| by
    ext i; fin_cases i
    · change u 0 = 0; nlinarith [sq_nonneg (u 0), sq_nonneg (u 1)]
    · change u 1 = 0; nlinarith [sq_nonneg (u 0), sq_nonneg (u 1)]
  have hsurj : ∀ y ∈ LinearMap.range skewA.mulVecLin, ∃ X ∈ V, X *ᵥ k = y := by
    rintro y ⟨v, rfl⟩
    let d := u 0 ^ 2 + u 1 ^ 2
    let ν := (-u 0 * v 3 + u 1 * v 2) / d; let η := (u 1 * v 3 + u 0 * v 2) / d
    refine ⟨ν • skewB + η • skewD,
      Submodule.add_mem _ (Submodule.smul_mem _ ν hB_mem) (Submodule.smul_mem _ η hD_mem), ?_⟩
    ext i
    fin_cases i <;>
      simp [skewA, skewB, skewD, k, Matrix.mulVec, dotProduct, Fin.sum_univ_four, ν, η, d]
    · field_simp [hu2]; ring
    · field_simp [hu2]; ring
  exact ⟨hA_mem, hA_rank, k, hk_ne, rfl, rfl, hAk, hincl, hsurj⟩

/-- Infinite projective rank-≤-2 locus in the mode-switched view closes
`rankTwoNetTensor Q E` unconditionally at rank `≤ 8`. -/
theorem rankTwoNet_infinite_rankLeTwo_hasRankLe_eight (Q E : Matrix (Fin 4) (Fin 4) ℝ)
    (hinf : HasInfiniteProjectiveRankLeTwoLocus (modeB (rankTwoNetTensor Q E))) :
    HasRankLe (rankTwoNetTensor Q E) 8 :=
  hasRankLe_modeB_inv (rank_le_eight_of_infinite_rankLeTwo_locus_unconditional _ hinf)

/-- Infinite affine rank-≤-2 locus `{(μ, ν, η) | rank W(1, μ, ν, η) ≤ 2}` closes
`rankTwoNetTensor Q E` unconditionally at rank `≤ 8` whenever `Q` is symmetric nonzero
and `E` is skew-symmetric. -/
theorem rankTwoNet_infinite_affine_rankLeTwo_hasRankLe_eight
    (Q E : Matrix (Fin 4) (Fin 4) ℝ) (hQ : Q.IsSymm) (hQ0 : Q ≠ 0) (hE : Eᵀ = -E)
    (hinf : Set.Infinite {p : Fin 3 → ℝ | (modeSwitchedMat Q E 1 (p 0) (p 1) (p 2)).rank ≤ 2}) :
    HasRankLe (rankTwoNetTensor Q E) 8 := by
  let f : (Fin 3 → ℝ) → Matrix (Fin 4) (Fin 4) ℝ :=
    fun p => modeSwitchedMat Q E 1 (p 0) (p 1) (p 2)
  have hsym (p : Fin 3 → ℝ) : f p + (f p)ᵀ = (2 : ℝ) • Q := by
    simp only [f, modeSwitchedMat, one_smul, Matrix.transpose_add, Matrix.transpose_smul,
      hQ.eq, hE, skewA_skew, skewB_skew, skewD_skew, smul_neg]
    ext i j; simp; ring
  have hnonprop (p q : Fin 3 → ℝ) (t : ℝ) (h : f q = t • f p) : p = q := by
    have h2 : (2 : ℝ) • Q = (2 * t) • Q := by
      calc (2 : ℝ) • Q = f q + (f q)ᵀ := (hsym q).symm
        _ = t • (f p + (f p)ᵀ) := by rw [h, Matrix.transpose_smul, smul_add]
        _ = (2 * t) • Q := by rw [hsym p, smul_smul]; ring_nf
    have ht : t = 1 := by
      have hdiff : (2 * (1 - t)) • Q = 0 := by
        rw [show (2 * (1 - t)) • Q = (2 : ℝ) • Q - (2 * t) • Q by rw [← sub_smul]; ring_nf, h2, sub_self]
      linarith [(smul_eq_zero.mp hdiff).resolve_right hQ0]
    rw [ht, one_smul] at h
    have hdiff : (q 0 - p 0) • skewA + (q 1 - p 1) • skewB + (q 2 - p 2) • skewD = 0 := by
      have hsub := sub_eq_zero.mpr h; simp only [f, modeSwitchedMat] at hsub
      ext i j; have hij := congrFun (congrFun hsub i) j; simp at hij ⊢; linarith
    have h02 := congrFun (congrFun hdiff 0) 2; have h03 := congrFun (congrFun hdiff 0) 3
    have h23 := congrFun (congrFun hdiff 2) 3
    simp [skewA, skewB, skewD] at h02 h03 h23
    ext i; fin_cases i <;> dsimp <;> linarith
  have hinj : Function.Injective f := fun p q h => hnonprop p q 1 (by simpa using h.symm)
  apply rankTwoNet_infinite_rankLeTwo_hasRankLe_eight Q E
  refine ⟨f '' {p : Fin 3 → ℝ | (f p).rank ≤ 2}, hinf.image hinj.injOn, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    refine ⟨?_, hp⟩
    dsimp only [f]; rw [← modeSwitchedMat_eq_leafMatrix_modeB]
    exact Submodule.sum_mem _ fun k _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩)
  · rintro _ ⟨p, _, rfl⟩ _ ⟨q, _, rfl⟩ hne ⟨t, ht⟩
    exact hne (congrArg f (hnonprop p q t ht))

private theorem quad_product_const_one_leading_zero {a₁ b₁ c₁ a₂ b₂ c₂ : ℝ}
    (h : ∀ μ : ℝ, (a₁ * μ ^ 2 + b₁ * μ + c₁) * (a₂ * μ ^ 2 + b₂ * μ + c₂) = 1) :
    a₁ = 0 ∧ a₂ = 0 := by
  have h0 := h 0; have hp1 := h 1; have hm1 := h (-1)
  have hp2 := h 2; have hm2 := h (-2)
  have h4 : a₁ * a₂ = 0 := by linarith
  have h3 : a₁ * b₂ + b₁ * a₂ = 0 := by linarith
  have h2 : a₁ * c₂ + b₁ * b₂ + c₁ * a₂ = 0 := by linarith
  have hc : c₁ * c₂ = 1 := by linarith
  have ha1 : a₁ = 0 := by
    by_contra h1
    have ha2 : a₂ = 0 := (mul_eq_zero.mp h4).resolve_left h1
    have hb2 : b₂ = 0 := (mul_eq_zero.mp (show a₁ * b₂ = 0 by rw [ha2] at h3; linarith)).resolve_left h1
    have hc2 : c₂ = 0 := (mul_eq_zero.mp (show a₁ * c₂ = 0 by rw [ha2, hb2] at h2; linarith)).resolve_left h1
    rw [hc2, mul_zero] at hc; exact zero_ne_one hc
  have ha2 : a₂ = 0 := by
    by_contra h2'
    have hb1 : b₁ = 0 := (mul_eq_zero.mp (show b₁ * a₂ = 0 by rw [ha1] at h3; linarith)).resolve_right h2'
    have hc1 : c₁ = 0 := (mul_eq_zero.mp (show c₁ * a₂ = 0 by rw [ha1, hb1] at h2; linarith)).resolve_right h2'
    rw [hc1, zero_mul] at hc; exact zero_ne_one hc
  exact ⟨ha1, ha2⟩

/-- **Exclusion of semidefinite quadratic factors (R62 §4.3):**
if `det W(c) = q₁(c) * q₂(c)` and `det G ≠ 0`, then neither quadratic factor is
semidefinite — BOTH `q₁` and `q₂` are strictly indefinite. -/
theorem modeSwitched_quadratic_factors_indefinite
    (Q E Q₁ Q₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (hG : (topLeftBlock (Q + E)).det ≠ 0)
    (hdet : ∀ c : Fin 4 → ℝ,
      (leafMatrix (modeB (rankTwoNetTensor Q E)) c).det =
        (c ⬝ᵥ (Q₁ *ᵥ c)) * (c ⬝ᵥ (Q₂ *ᵥ c))) :
    ((∃ x, 0 < x ⬝ᵥ (Q₁ *ᵥ x)) ∧ (∃ y, y ⬝ᵥ (Q₁ *ᵥ y) < 0)) ∧
    ((∃ x, 0 < x ⬝ᵥ (Q₂ *ᵥ x)) ∧ (∃ y, y ⬝ᵥ (Q₂ *ᵥ y) < 0)) := by
  let e₁ : Fin 4 → ℝ := ![0, 1, 0, 0]
  let e₂ : Fin 4 → ℝ := ![0, 0, 1, 0]
  let e₀ : Fin 4 → ℝ := ![1, 0, 0, 0]
  have hquad_exp (M : Matrix (Fin 4) (Fin 4) ℝ) (u : Fin 4 → ℝ) (μ : ℝ) :
      (u + μ • e₁) ⬝ᵥ (M *ᵥ (u + μ • e₁)) =
        (e₁ ⬝ᵥ (M *ᵥ e₁)) * μ ^ 2 +
          (u ⬝ᵥ (M *ᵥ e₁) + e₁ ⬝ᵥ (M *ᵥ u)) * μ + u ⬝ᵥ (M *ᵥ u) := by
    simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
      dotProduct_smul, smul_dotProduct, smul_eq_mul]; ring
  have hconst1 (μ : ℝ) :
      ((e₁ ⬝ᵥ (Q₁ *ᵥ e₁)) * μ ^ 2 + (e₂ ⬝ᵥ (Q₁ *ᵥ e₁) + e₁ ⬝ᵥ (Q₁ *ᵥ e₂)) * μ + e₂ ⬝ᵥ (Q₁ *ᵥ e₂)) *
      ((e₁ ⬝ᵥ (Q₂ *ᵥ e₁)) * μ ^ 2 + (e₂ ⬝ᵥ (Q₂ *ᵥ e₁) + e₁ ⬝ᵥ (Q₂ *ᵥ e₂)) * μ + e₂ ⬝ᵥ (Q₂ *ᵥ e₂)) = 1 := by
    rw [← hquad_exp Q₁ e₂ μ, ← hquad_exp Q₂ e₂ μ, ← hdet,
      show e₂ + μ • e₁ = ![0, μ, 1, 0] by ext i; fin_cases i <;> simp [e₁, e₂],
      modeSwitchedMat_eq_leafMatrix_modeB, modeSwitched_on_tau_zero]
    norm_num
  have hlead := quad_product_const_one_leading_zero hconst1
  have hnot_sd (M₁ M₂ : Matrix (Fin 4) (Fin 4) ℝ)
      (h1 : e₁ ⬝ᵥ (M₁ *ᵥ e₁) = 0) (h2 : e₁ ⬝ᵥ (M₂ *ᵥ e₁) = 0)
      (hprod : ∀ c, (leafMatrix (modeB (rankTwoNetTensor Q E)) c).det =
        (c ⬝ᵥ (M₁ *ᵥ c)) * (c ⬝ᵥ (M₂ *ᵥ c)))
      (hsd : (∀ c, 0 ≤ c ⬝ᵥ (M₁ *ᵥ c)) ∨ (∀ c, c ⬝ᵥ (M₁ *ᵥ c) ≤ 0)) : False := by
    let S : Matrix (Fin 4) (Fin 4) ℝ := (2 : ℝ)⁻¹ • (M₁ + M₁ᵀ)
    have hSsym : S.IsSymm := by
      change ((2 : ℝ)⁻¹ • (M₁ + M₁ᵀ))ᵀ = (2 : ℝ)⁻¹ • (M₁ + M₁ᵀ)
      simp [Matrix.transpose_add, add_comm]
    have hSquad (x : Fin 4 → ℝ) : x ⬝ᵥ (S *ᵥ x) = x ⬝ᵥ (M₁ *ᵥ x) := by
      have ht : x ⬝ᵥ (M₁ᵀ *ᵥ x) = x ⬝ᵥ (M₁ *ᵥ x) := by
        rw [Matrix.mulVec_transpose, Matrix.dotProduct_mulVec, dotProduct_comm]
      simp [S, Matrix.smul_mulVec, Matrix.add_mulVec, dotProduct_smul, dotProduct_add, ht]; ring
    have hSe1 : S *ᵥ e₁ = 0 := by
      rcases hsd with hpsd | hnsd
      · exact psd_mulVec_eq_zero_of_dot_eq_zero_local S hSsym
          (fun x => by rw [hSquad]; exact hpsd x) (by rw [hSquad]; exact h1)
      · have hneg := psd_mulVec_eq_zero_of_dot_eq_zero_local (-S)
          (by change (-S)ᵀ = -S; rw [Matrix.transpose_neg, hSsym.eq])
          (fun x => by rw [Matrix.neg_mulVec, dotProduct_neg, hSquad]; linarith [hnsd x])
          (by rw [Matrix.neg_mulVec, dotProduct_neg, hSquad, h1, neg_zero])
        simpa [Matrix.neg_mulVec] using hneg
    have hpol1 : e₀ ⬝ᵥ (M₁ *ᵥ e₁) + e₁ ⬝ᵥ (M₁ *ᵥ e₀) = 0 := by
      have h0 : e₀ ⬝ᵥ (S *ᵥ e₁) = 0 := by rw [hSe1, dotProduct_zero]
      have ht : e₀ ⬝ᵥ (M₁ᵀ *ᵥ e₁) = e₁ ⬝ᵥ (M₁ *ᵥ e₀) := by
        rw [Matrix.mulVec_transpose, Matrix.dotProduct_mulVec, dotProduct_comm]
      simp [S, Matrix.smul_mulVec, Matrix.add_mulVec, dotProduct_smul, dotProduct_add, ht] at h0; linarith
    obtain ⟨c₁, c₀, hdeg⟩ := modeSwitched_deg_mu_two Q E 1 0 0
    have hlin (μ : ℝ) : (topLeftBlock (Q + E)).det * μ ^ 2 + c₁ * μ + c₀ =
        (e₀ ⬝ᵥ (M₁ *ᵥ e₀)) * ((e₀ ⬝ᵥ (M₂ *ᵥ e₁) + e₁ ⬝ᵥ (M₂ *ᵥ e₀)) * μ + e₀ ⬝ᵥ (M₂ *ᵥ e₀)) := by
      have hlhs := hdeg μ
      rw [← modeSwitchedMat_eq_leafMatrix_modeB,
        show (![1, μ, 0, 0] : Fin 4 → ℝ) = e₀ + μ • e₁ by ext i; fin_cases i <;> simp [e₀, e₁],
        hprod, hquad_exp M₁, hquad_exp M₂, h1, h2, hpol1] at hlhs
      linarith
    have h0 := hlin 0; have hp := hlin 1; have hm := hlin (-1)
    exact hG (by linarith)
  have hind (M₁ M₂ : Matrix (Fin 4) (Fin 4) ℝ)
      (h1 : e₁ ⬝ᵥ (M₁ *ᵥ e₁) = 0) (h2 : e₁ ⬝ᵥ (M₂ *ᵥ e₁) = 0)
      (hprod : ∀ c, (leafMatrix (modeB (rankTwoNetTensor Q E)) c).det =
        (c ⬝ᵥ (M₁ *ᵥ c)) * (c ⬝ᵥ (M₂ *ᵥ c))) :
      (∃ x, 0 < x ⬝ᵥ (M₁ *ᵥ x)) ∧ (∃ y, y ⬝ᵥ (M₁ *ᵥ y) < 0) :=
    ⟨by by_contra hall; push Not at hall; exact hnot_sd M₁ M₂ h1 h2 hprod (Or.inr hall),
     by by_contra hall; push Not at hall; exact hnot_sd M₁ M₂ h1 h2 hprod (Or.inl hall)⟩
  exact ⟨hind Q₁ Q₂ hlead.1 hlead.2 hdet,
    hind Q₂ Q₁ hlead.2 hlead.1 (fun c => by rw [hdet c, mul_comm])⟩

/-- **Reducible-quadrics rank-8 closure (R62 §4.3):**
whenever `det G ≠ 0`, `det W = q₁ · q₂`, and `det W` takes a negative value,
`rankTwoNetTensor Q E` has real tensor rank at most `8` (via Factor Lemma F(a)
in the coprime case, and `singularThreeSpace_hasRankLe_eight_unconditional` when
`q₁, q₂` share a real linear factor). -/
theorem rankTwoNet_reducibleQuadrics_hasRankLe_eight
    (Q E Q₁ Q₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (hG : (topLeftBlock (Q + E)).det ≠ 0)
    (hdet : ∀ c : Fin 4 → ℝ,
      (leafMatrix (modeB (rankTwoNetTensor Q E)) c).det =
        (c ⬝ᵥ (Q₁ *ᵥ c)) * (c ⬝ᵥ (Q₂ *ᵥ c)))
    (hneg : ∃ p : Fin 4 → ℝ, (leafMatrix (modeB (rankTwoNetTensor Q E)) p).det < 0) :
    HasRankLe (rankTwoNetTensor Q E) 8 := by
  apply hasRankLe_modeB_inv
  obtain ⟨hind₁, hind₂⟩ := modeSwitched_quadratic_factors_indefinite Q E Q₁ Q₂ hG hdet
  have hpos : (leafMatrix (modeB (rankTwoNetTensor Q E)) ![0, 0, 1, 0]).det = 1 := by
    rw [modeSwitchedMat_eq_leafMatrix_modeB, modeSwitched_on_tau_zero]; norm_num
  have hnp : ∀ α : ℝ, ¬ ∀ c : Fin 4 → ℝ, quadEval Q₂ c = α * quadEval Q₁ c := by
    intro α hα; obtain ⟨p, hp⟩ := hneg
    have hp' : α * (p ⬝ᵥ (Q₁ *ᵥ p)) ^ 2 < 0 := by
      have h1 := hdet p; have h2 : p ⬝ᵥ (Q₂ *ᵥ p) = α * (p ⬝ᵥ (Q₁ *ᵥ p)) := hα p
      rw [h2] at h1; nlinarith
    have hpos' : α * ((![0, 0, 1, 0] : Fin 4 → ℝ) ⬝ᵥ (Q₁ *ᵥ ![0, 0, 1, 0])) ^ 2 = 1 := by
      have h1 := hdet ![0, 0, 1, 0]
      have h2 : (![0, 0, 1, 0] : Fin 4 → ℝ) ⬝ᵥ (Q₂ *ᵥ ![0, 0, 1, 0]) =
          α * ((![0, 0, 1, 0] : Fin 4 → ℝ) ⬝ᵥ (Q₁ *ᵥ ![0, 0, 1, 0])) := hα ![0, 0, 1, 0]
      rw [hpos, h2] at h1; linarith
    rcases le_or_gt α 0 with _ | _
    · nlinarith [sq_nonneg ((![0, 0, 1, 0] : Fin 4 → ℝ) ⬝ᵥ (Q₁ *ᵥ ![0, 0, 1, 0]))]
    · nlinarith [sq_nonneg (p ⬝ᵥ (Q₁ *ᵥ p))]
  by_cases hcf : ∃ ℓ m₁ m₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ,
      (∀ c, quadEval Q₁ c = ℓ c * m₁ c) ∧ (∀ c, quadEval Q₂ c = ℓ c * m₂ c)
  · obtain ⟨ℓ, m₁, m₂, h1, _⟩ := hcf
    have hℓ_ne : ℓ ≠ 0 := fun h0 => by
      obtain ⟨x, hx⟩ := hind₁.1; have := h1 x; simp [quadEval, h0] at this; linarith
    refine singular_hyperplane_hasRankLe_eight (modeB (rankTwoNetTensor Q E)) ℓ hℓ_ne fun c hc => ?_
    rw [hdet c]; change quadEval Q₁ c * quadEval Q₂ c = 0; rw [h1 c, hc, zero_mul, zero_mul]
  · exact factorLemma_two_indefinite_quadrics_hasRankLe_eight (modeB (rankTwoNetTensor Q E))
      Q₁ Q₂ hdet hind₁ hind₂ hnp (fun ℓ m₁ m₂ h1 h2 => hcf ⟨ℓ, m₁, m₂, h1, h2⟩)

/-- Combined reducible-quadrics closure for signature `(3, 1)` or `(2, 1, 0)` with
`rad Q ⊂ H` (no separate sign-change hypothesis needed). -/
theorem rankTwoNet_reducibleQuadrics_of_31_or_210RadInH_hasRankLe_eight
    (Q E Q₁ Q₂ : Matrix (Fin 4) (Fin 4) ℝ) (hQ : Q.IsSymm) (hE : Eᵀ = -E)
    (hG : (topLeftBlock (Q + E)).det ≠ 0)
    (hsig : IsSignature31 Q ∨
      (IsSignature210 Q ∧ ∀ x : Fin 4 → ℝ, Q *ᵥ x = 0 → x 2 = 0 ∧ x 3 = 0))
    (hdet : ∀ c : Fin 4 → ℝ,
      (leafMatrix (modeB (rankTwoNetTensor Q E)) c).det =
        (c ⬝ᵥ (Q₁ *ᵥ c)) * (c ⬝ᵥ (Q₂ *ᵥ c))) :
    HasRankLe (rankTwoNetTensor Q E) 8 :=
  rankTwoNet_reducibleQuadrics_hasRankLe_eight Q E Q₁ Q₂ hG hdet
    (modeSwitched_signChanging_of_31_or_210RadInH Q E hQ hE hG hsig)

end Maxrank444.Real
