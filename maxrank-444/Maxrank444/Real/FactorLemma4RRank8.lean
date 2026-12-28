module

public import Maxrank444.Real.S2EllipticAndS3SplitCoreRank8
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

/-!
# R38 Lemma F: Factor Lemma to 4R Line and Real Tensor Rank ≤ 8

This module formalizes the 4R-line bridge and all four parts (a)–(d) of Lemma F
from R38 §2.3 (cross-audited PASS #49):

1. `hasRankLe_eight_of_four_distinct_proj_roots_on_line` and
   `hasRankLe_eight_of_four_distinct_real_roots_on_line`:
   any line in the slice span of `T : Tensor3 ℝ 4 4 4` containing a regular point
   and four distinct real determinant roots implies `HasRankLe T 8`.
2. `factorLemma_two_indefinite_quadrics_hasRankLe_eight` (Lemma F(a)):
   `det = q₁ · q₂` with `q₁, q₂` both indefinite, non-proportional, and sharing
   no real linear factor implies `HasRankLe T 8`.
3. `factorLemma_two_linear_indefinite_quadric_hasRankLe_eight` (Lemma F(c)):
   `det = ℓ₁ · ℓ₂ · q` with `ℓ₁ ∦ ℓ₂`, `q` indefinite and not divisible by `ℓ₁`
   or `ℓ₂` implies `HasRankLe T 8`.
4. `factorLemma_four_linear_forms_hasRankLe_eight` (Lemma F(d)):
   `det = ℓ₀ · ℓ₁ · ℓ₂ · ℓ₃` for four pairwise non-proportional linear forms
   implies `HasRankLe T 8`.
5. `factorLemma_linear_cubic_of_neg_sign_hasRankLe_eight` and
   `factorLemma_linear_cubic_hasRankLe_eight` (Lemma F(b)):
   `det = ℓ · f₃` with `ℓ ≠ 0` not dividing the homogeneous cubic `f₃`, and `f₃`
   having a smooth real point `p` whose tangent hyperplane does not divide `f₃`
   (or directly a direction `v₀` with `f₃(v₀) · ∇f₃(p)(v₀) < 0`), implies
   `HasRankLe T 8`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real

open Matrix Set
open scoped Topology

/-! ### 1. Core 4R-line bridge -/

/-- Projective 4R-line bridge: if a pencil `a • U + b • V` in the slice span of `T`
contains an invertible combination and vanishes at four pairwise non-proportional
real pairs `(a i, b i)`, then `T` has real tensor rank at most 8. -/
theorem hasRankLe_eight_of_four_distinct_proj_roots_on_line
    (T : Tensor3 ℝ 4 4 4) (u v : Fin 4 → ℝ)
    (a₀ b₀ : ℝ) (hreg : (∑ k, (a₀ * u k + b₀ * v k) • T k).det ≠ 0)
    (a b : Fin 4 → ℝ)
    (hdist : ∀ i j : Fin 4, i ≠ j → a i * b j ≠ a j * b i)
    (hroots : ∀ i : Fin 4, (∑ k, (a i * u k + b i * v k) • T k).det = 0) :
    HasRankLe T 8 := by
  let S : (Fin 4 → ℝ) → Matrix (Fin 4) (Fin 4) ℝ := fun c ↦ ∑ k, c k • T k
  have hS_mem (c : Fin 4 → ℝ) : S c ∈ Submodule.span ℝ (Set.range T) :=
    Submodule.sum_mem _ fun k _ ↦ Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩)
  have hS_lin (r s : ℝ) (x y : Fin 4 → ℝ) :
      S (fun k ↦ r * x k + s * y k) = r • S x + s • S y := by
    simp only [S, add_smul, Finset.sum_add_distrib, Finset.smul_sum, mul_smul]
  let G : Matrix (Fin 4) (Fin 4) ℝ := S (fun k ↦ a₀ * u k + b₀ * v k)
  let a₁ : ℝ := -b₀; let b₁ : ℝ := a₀
  let M : Matrix (Fin 4) (Fin 4) ℝ := S (fun k ↦ a₁ * u k + b₁ * v k)
  have hΔ : a₀ ^ 2 + b₀ ^ 2 ≠ 0 := by
    intro h0
    have ha0 : a₀ = 0 := by nlinarith [sq_nonneg a₀, sq_nonneg b₀]
    have hb0 : b₀ = 0 := by nlinarith [sq_nonneg a₀, sq_nonneg b₀]
    exact hreg (by simp [ha0, hb0])
  let Δ : ℝ := a₀ ^ 2 + b₀ ^ 2
  let α : Fin 4 → ℝ := fun i ↦ (a i * b₁ - b i * a₁) / Δ
  let β : Fin 4 → ℝ := fun i ↦ (a₀ * b i - b₀ * a i) / Δ
  have ha_eq (i : Fin 4) : α i * a₀ + β i * a₁ = a i := by
    dsimp [α, β, a₁, b₁, Δ]; field_simp [hΔ]; ring
  have hb_eq (i : Fin 4) : α i * b₀ + β i * b₁ = b i := by
    dsimp [α, β, a₁, b₁, Δ]; field_simp [hΔ]; ring
  have hcomb (i : Fin 4) : α i • G + β i • M = S (fun k ↦ a i * u k + b i * v k) := by
    simp only [G, M, hS_lin, smul_add, smul_smul]
    rw [add_add_add_comm, ← add_smul, ← add_smul, ha_eq i, hb_eq i]
  have hβ : ∀ i : Fin 4, β i ≠ 0 := by
    intro i hβ0
    have hdet0 : (α i • G).det = 0 := by
      have hc := hcomb i; rw [hβ0, zero_smul, add_zero] at hc; rw [hc]; exact hroots i
    rw [Matrix.det_smul, Fintype.card_fin] at hdet0
    have hα0 : α i = 0 := eq_zero_of_pow_eq_zero ((mul_eq_zero.mp hdet0).resolve_right hreg)
    have hai0 : a i = 0 := by rw [← ha_eq i, hα0, hβ0]; ring
    have hbi0 : b i = 0 := by rw [← hb_eq i, hα0, hβ0]; ring
    obtain ⟨j, hj⟩ : ∃ j : Fin 4, i ≠ j :=
      if hi : i = 0 then ⟨1, by rw [hi]; decide⟩ else ⟨0, hi⟩
    exact hdist i j hj (by rw [hai0, hbi0]; ring)
  let d : Fin 4 → ℝ := fun i ↦ -(α i / β i)
  have hd_inj : Function.Injective d := by
    intro i j hij; by_contra hne
    have hcross : α i * β j = α j * β i :=
      (div_eq_div_iff (hβ i) (hβ j)).mp (neg_inj.mp hij)
    apply hdist i j hne
    calc a i * b j = (α i * a₀ + β i * a₁) * (α j * b₀ + β j * b₁) := by rw [ha_eq i, hb_eq j]
      _ = (α j * a₀ + β j * a₁) * (α i * b₀ + β i * b₁) := by
        linear_combination (a₀ * b₁ - b₀ * a₁) * hcross
      _ = a j * b i := by rw [ha_eq j, hb_eq i]
  have hr : ∀ i : Fin 4, (d i • G - M).det = 0 := by
    intro i
    have hscale : d i • G - M = (-(β i)⁻¹) • (α i • G + β i • M) := by
      simp only [d, smul_add, smul_smul, sub_eq_add_neg]
      congr 1
      · congr 1; field_simp [hβ i]
      · rw [neg_mul, inv_mul_cancel₀ (hβ i), neg_one_smul]
    rw [hscale, Matrix.det_smul, hcomb i, hroots i, mul_zero]
  have h01 : d 0 ≠ d 1 := hd_inj.ne (by decide)
  have hli : LinearIndependent ℝ (![G, M] : Fin 2 → Matrix (Fin 4) (Fin 4) ℝ) := by
    rw [linearIndependent_fin2]
    change M ≠ 0 ∧ ∀ t : ℝ, t • M ≠ G
    refine ⟨fun hM0 ↦ ?_, fun t ht ↦ ?_⟩
    · have hrt (i : Fin 4) : d i = 0 := by
        have h := hr i; rw [hM0, sub_zero, Matrix.det_smul, Fintype.card_fin] at h
        exact eq_zero_of_pow_eq_zero ((mul_eq_zero.mp h).resolve_right hreg)
      exact h01 ((hrt 0).trans (hrt 1).symm)
    · have ht0 : t ≠ 0 := by
        intro h0; rw [h0, zero_smul] at ht
        have hG0 : G.det ≠ 0 := hreg
        exact hG0 (by rw [← ht, Matrix.det_zero])
      have hM : M = t⁻¹ • G := by rw [← ht, smul_smul, inv_mul_cancel₀ ht0, one_smul]
      have hrt (i : Fin 4) : d i = t⁻¹ := by
        have h := hr i; rw [hM, ← sub_smul, Matrix.det_smul, Fintype.card_fin] at h
        exact sub_eq_zero.mp (eq_zero_of_pow_eq_zero ((mul_eq_zero.mp h).resolve_right hreg))
      exact h01 ((hrt 0).trans (hrt 1).symm)
  exact real_four_distinct_pencil_roots_in_span_hasRankLe_eight
    T G M (hS_mem _) (hS_mem _) hli hreg d hd_inj hr

/-- Affine 4R-line bridge: if `t ↦ det(∑ (u k + t * v k) • T k)` is nonzero at some `s₀`
and vanishes at four distinct real points `t i`, then `T` has real tensor rank at most 8. -/
theorem hasRankLe_eight_of_four_distinct_real_roots_on_line
    (T : Tensor3 ℝ 4 4 4) (u v : Fin 4 → ℝ)
    (s₀ : ℝ) (hreg : (∑ k, (u k + s₀ * v k) • T k).det ≠ 0)
    (t : Fin 4 → ℝ) (ht : Function.Injective t)
    (hroots : ∀ i : Fin 4, (∑ k, (u k + t i * v k) • T k).det = 0) :
    HasRankLe T 8 := by
  refine hasRankLe_eight_of_four_distinct_proj_roots_on_line T u v 1 s₀
    (by simpa only [one_mul] using hreg) (fun _ ↦ 1) t
    (fun i j hij ↦ by simpa only [one_mul] using ht.ne hij.symm)
    (fun i ↦ by simpa only [one_mul] using hroots i)

/-! ### 2. Quadratic forms, cubic forms, and elementary helpers -/

/-- Evaluation of the real quadratic form associated with a (not necessarily symmetric)
`4 × 4` matrix `Q`. -/
def quadEval (Q : Matrix (Fin 4) (Fin 4) ℝ) (c : Fin 4 → ℝ) : ℝ := c ⬝ᵥ Q *ᵥ c

/-- Symmetric polarization `B_Q(u, v) = uᵀ Q v + vᵀ Q u` of `quadEval Q`. -/
def quadPolar (Q : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ) : ℝ :=
  u ⬝ᵥ Q *ᵥ v + v ⬝ᵥ Q *ᵥ u

/-- Linear form `v ↦ quadPolar Q u v`. -/
def quadPolarLin (Q : Matrix (Fin 4) (Fin 4) ℝ) (u : Fin 4 → ℝ) : (Fin 4 → ℝ) →ₗ[ℝ] ℝ where
  toFun v := quadPolar Q u v
  map_add' v w := by simp only [quadPolar, Matrix.mulVec_add, dotProduct_add, add_dotProduct]; ring
  map_smul' r v := by
    simp only [quadPolar, Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct,
      smul_eq_mul, RingHom.id_apply]; ring

/-- Matrix whose quadratic form is `c ↦ ℓ₁ c * ℓ₂ c`. -/
def linProdMatrix (ℓ₁ ℓ₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  fun i j ↦ ℓ₁ (Pi.single i 1) * ℓ₂ (Pi.single j 1)

/-- Trilinear representation of a homogeneous cubic form on `ℝ⁴`. -/
abbrev CubicForm4 := (Fin 4 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ) →ₗ[ℝ] (Fin 4 → ℝ) →ₗ[ℝ] ℝ

/-- Evaluation `f₃(x) = C(x, x, x)` of a homogeneous cubic form. -/
def cubicEval (C : CubicForm4) (x : Fin 4 → ℝ) : ℝ := C x x x

/-- Directional derivative (gradient linear form) `∇f₃(p)(v)` of `f₃(x) = C(x, x, x)`. -/
def cubicGrad (C : CubicForm4) (p : Fin 4 → ℝ) : (Fin 4 → ℝ) →ₗ[ℝ] ℝ where
  toFun v := C v p p + C p v p + C p p v
  map_add' v w := by simp only [map_add, LinearMap.add_apply]; ring
  map_smul' r v := by simp only [map_smul, LinearMap.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

/-- Quadratic Taylor term `h_p(v)` along `p + s • v`. -/
def cubicHess (C : CubicForm4) (p v : Fin 4 → ℝ) : ℝ := C p v v + C v p v + C v v p

/-- Resultant of the two binary quadratics `t ↦ quadEval Q_i (u + t • v)`. -/
def quadResultant (Q₁ Q₂ : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ) : ℝ :=
  let a₁ := quadEval Q₁ v; let b₁ := quadPolar Q₁ u v; let c₁ := quadEval Q₁ u
  let a₂ := quadEval Q₂ v; let b₂ := quadPolar Q₂ u v; let c₂ := quadEval Q₂ u
  (a₁ * c₂ - a₂ * c₁) ^ 2 - (a₁ * b₂ - a₂ * b₁) * (b₁ * c₂ - b₂ * c₁)

private lemma quadEval_smul (Q : Matrix (Fin 4) (Fin 4) ℝ) (r : ℝ) (x : Fin 4 → ℝ) :
    quadEval Q (r • x) = r ^ 2 * quadEval Q x := by
  simp only [quadEval, Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul]; ring

private lemma quadEval_add (Q : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ) :
    quadEval Q (u + v) = quadEval Q u + quadPolar Q u v + quadEval Q v := by
  simp only [quadEval, quadPolar, Matrix.mulVec_add, dotProduct_add, add_dotProduct]; ring

private lemma quadEval_lin_comb (Q : Matrix (Fin 4) (Fin 4) ℝ) (a b : ℝ) (u v : Fin 4 → ℝ) :
    quadEval Q (a • u + b • v) =
      a ^ 2 * quadEval Q u + a * b * quadPolar Q u v + b ^ 2 * quadEval Q v := by
  simp only [quadEval, quadPolar, Matrix.mulVec_add, Matrix.mulVec_smul,
    dotProduct_add, add_dotProduct, dotProduct_smul, smul_dotProduct, smul_eq_mul]; ring

private lemma quadPolar_comm (Q : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ) :
    quadPolar Q u v = quadPolar Q v u := by simp only [quadPolar, add_comm]

private lemma quadPolar_self (Q : Matrix (Fin 4) (Fin 4) ℝ) (u : Fin 4 → ℝ) :
    quadPolar Q u u = 2 * quadEval Q u := by simp only [quadPolar, quadEval]; ring

private lemma quadPolar_add_right (Q : Matrix (Fin 4) (Fin 4) ℝ) (u v w : Fin 4 → ℝ) :
    quadPolar Q u (v + w) = quadPolar Q u v + quadPolar Q u w :=
  (quadPolarLin Q u).map_add v w

private lemma quadPolar_sub_right (Q : Matrix (Fin 4) (Fin 4) ℝ) (u v w : Fin 4 → ℝ) :
    quadPolar Q u (v - w) = quadPolar Q u v - quadPolar Q u w :=
  (quadPolarLin Q u).map_sub v w

private lemma quadPolar_smul_right (Q : Matrix (Fin 4) (Fin 4) ℝ) (u : Fin 4 → ℝ) (r : ℝ)
    (v : Fin 4 → ℝ) : quadPolar Q u (r • v) = r * quadPolar Q u v :=
  (quadPolarLin Q u).map_smul r v

private lemma quadEval_continuous (Q : Matrix (Fin 4) (Fin 4) ℝ) : Continuous (quadEval Q) := by
  unfold quadEval; simp only [dotProduct, Matrix.mulVec]; fun_prop

private lemma linProdMatrix_eval (ℓ₁ ℓ₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) (c : Fin 4 → ℝ) :
    quadEval (linProdMatrix ℓ₁ ℓ₂) c = ℓ₁ c * ℓ₂ c := by
  have hrep (ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) : ℓ c = ∑ i : Fin 4, c i * ℓ (Pi.single i 1) := by
    have hc : c = ∑ i : Fin 4, c i • Pi.single i (1 : ℝ) := by
      ext j; simp [Finset.sum_apply, Pi.single_apply]
    conv_lhs => rw [hc]
    simp [map_sum, map_smul, smul_eq_mul]
  rw [hrep ℓ₁, hrep ℓ₂, Finset.sum_mul]
  simp only [quadEval, linProdMatrix, dotProduct, Matrix.mulVec, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ ↦ Finset.sum_congr rfl fun j _ ↦ by ring

private lemma cubicEval_lin_comb (C : CubicForm4) (a b : ℝ) (u v : Fin 4 → ℝ) :
    cubicEval C (a • u + b • v) =
      a ^ 3 * cubicEval C u + a ^ 2 * b * cubicGrad C u v +
        a * b ^ 2 * cubicHess C u v + b ^ 3 * cubicEval C v := by
  simp only [cubicEval, cubicGrad, cubicHess, LinearMap.coe_mk, AddHom.coe_mk,
    map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]; ring

private lemma cubicEval_continuous (C : CubicForm4) : Continuous (cubicEval C) := by
  have hrep (x : Fin 4 → ℝ) :
      cubicEval C x = ∑ i : Fin 4, x i * ∑ j : Fin 4, x j *
        ∑ k : Fin 4, x k * C (Pi.single k 1) (Pi.single j 1) (Pi.single i 1) := by
    have hx : x = ∑ i : Fin 4, x i • Pi.single i (1 : ℝ) := by
      ext m; simp [Finset.sum_apply, Pi.single_apply]
    conv_lhs => rw [cubicEval, hx]
    simp [map_sum, map_smul]
  rw [show cubicEval C = _ from funext hrep]; fun_prop

private lemma cubicHess_continuous (C : CubicForm4) (p : Fin 4 → ℝ) :
    Continuous (cubicHess C p) := by
  have hrep (v : Fin 4 → ℝ) :
      cubicHess C p v =
        (∑ i : Fin 4, v i * ∑ j : Fin 4, v j * C p (Pi.single j 1) (Pi.single i 1)) +
        (∑ i : Fin 4, v i * ∑ j : Fin 4, v j * C (Pi.single j 1) p (Pi.single i 1)) +
        (∑ i : Fin 4, v i * ∑ j : Fin 4, v j * C (Pi.single j 1) (Pi.single i 1) p) := by
    have hv : v = ∑ i : Fin 4, v i • Pi.single i (1 : ℝ) := by
      ext m; simp [Finset.sum_apply, Pi.single_apply]
    conv_lhs => rw [cubicHess, hv]
    simp [map_sum, map_smul]
  rw [show cubicHess C p = _ from funext hrep]; fun_prop

private lemma quad_roots_of_pos_disc {a b c : ℝ} (ha : a ≠ 0) (hΔ : 0 < b ^ 2 - 4 * a * c) :
    ∃ s₁ s₂ : ℝ, s₁ ≠ s₂ ∧ a * s₁ ^ 2 + b * s₁ + c = 0 ∧ a * s₂ ^ 2 + b * s₂ + c = 0 ∧
      b = -a * (s₁ + s₂) ∧ c = a * (s₁ * s₂) := by
  let r := Real.sqrt (b ^ 2 - 4 * a * c)
  have hr : 0 < r := Real.sqrt_pos.mpr hΔ
  have hr2 : r ^ 2 = b ^ 2 - 4 * a * c := Real.sq_sqrt hΔ.le
  let s₁ := (-b - r) / (2 * a); let s₂ := (-b + r) / (2 * a)
  have h2a : 2 * a ≠ 0 := mul_ne_zero two_ne_zero ha
  refine ⟨s₁, s₂, ?_, ?_, ?_, ?_, ?_⟩
  · intro heq
    have hmul := (div_eq_div_iff h2a h2a).mp heq
    have : 2 * r * (2 * a) = 0 := by linarith
    exact (mul_ne_zero (mul_ne_zero two_ne_zero hr.ne') h2a) this
  · dsimp [s₁]; field_simp [ha]; nlinarith
  · dsimp [s₂]; field_simp [ha]; nlinarith
  · dsimp [s₁, s₂]; field_simp [ha]; ring
  · dsimp [s₁, s₂]; field_simp [ha]; nlinarith

private lemma small_step_mem_ball (z w : Fin 4 → ℝ) {δ : ℝ} (hδ : 0 < δ) (σ : ℝ)
    (hσ : |σ| = 1) : z + (σ * (δ / (2 * (‖w‖ + 1)))) • w ∈ Metric.ball z δ := by
  rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs,
    abs_mul, hσ, one_mul, abs_of_pos (by positivity)]
  have ht : 0 < δ / (2 * (‖w‖ + 1)) := by positivity
  have h1 : δ / (2 * (‖w‖ + 1)) * (‖w‖ + 1) = δ / 2 := by
    field_simp [show ‖w‖ + 1 ≠ 0 by positivity]
  nlinarith

private lemma exists_unit_of_ne_zero {ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ} (hℓ : ℓ ≠ 0) :
    ∃ w : Fin 4 → ℝ, ℓ w = 1 := by
  have hex : ∃ w₀, ℓ w₀ ≠ 0 := by by_contra h; push Not at h; exact hℓ (LinearMap.ext h)
  obtain ⟨w₀, hw₀⟩ := hex
  exact ⟨(ℓ w₀)⁻¹ • w₀, by simp [inv_mul_cancel₀ hw₀]⟩

private lemma poly4_zero_of_ball {c₀ c₁ c₂ c₃ c₄ r : ℝ} (hr : 0 < r)
    (h : ∀ t : ℝ, |t| < r → c₀ + c₁ * t + c₂ * t ^ 2 + c₃ * t ^ 3 + c₄ * t ^ 4 = 0) :
    c₀ = 0 ∧ c₁ = 0 ∧ c₂ = 0 ∧ c₃ = 0 ∧ c₄ = 0 := by
  let ε : ℝ := r / 3
  have hε : 0 < ε := by dsimp [ε]; linarith
  have h0 : c₀ = 0 := by have := h 0 (by simpa using hr); linarith
  have hp1 := h ε (by rw [abs_of_pos hε]; dsimp [ε]; linarith)
  have hm1 := h (-ε) (by rw [abs_neg, abs_of_pos hε]; dsimp [ε]; linarith)
  have hp2 := h (2 * ε) (by rw [abs_of_pos (by linarith)]; dsimp [ε]; linarith)
  have hm2 := h (-(2 * ε)) (by rw [abs_neg, abs_of_pos (by linarith)]; dsimp [ε]; linarith)
  have he1 : c₂ + ε ^ 2 * c₄ = 0 :=
    (mul_eq_zero.mp (show 2 * ε ^ 2 * (c₂ + ε ^ 2 * c₄) = 0 by linarith)).resolve_left (by positivity)
  have he2 : c₂ + 4 * ε ^ 2 * c₄ = 0 :=
    (mul_eq_zero.mp (show 8 * ε ^ 2 * (c₂ + 4 * ε ^ 2 * c₄) = 0 by linarith)).resolve_left (by positivity)
  have ho1 : c₁ + ε ^ 2 * c₃ = 0 :=
    (mul_eq_zero.mp (show 2 * ε * (c₁ + ε ^ 2 * c₃) = 0 by linarith)).resolve_left (by positivity)
  have ho2 : c₁ + 4 * ε ^ 2 * c₃ = 0 :=
    (mul_eq_zero.mp (show 4 * ε * (c₁ + 4 * ε ^ 2 * c₃) = 0 by linarith)).resolve_left (by positivity)
  have hc4 : c₄ = 0 :=
    (mul_eq_zero.mp (show 3 * ε ^ 2 * c₄ = 0 by linarith)).resolve_left (by positivity)
  have hc3 : c₃ = 0 :=
    (mul_eq_zero.mp (show 3 * ε ^ 2 * c₃ = 0 by linarith)).resolve_left (by positivity)
  exact ⟨h0, by rw [hc3] at ho1; linarith, by rw [hc4] at he1; linarith, hc3, hc4⟩

private lemma poly4_eval_zero_of_ball {F : (Fin 4 → ℝ) → ℝ} {x₀ : Fin 4 → ℝ} {r : ℝ}
    (hr : 0 < r) (hball : ∀ x ∈ Metric.ball x₀ r, F x = 0)
    (hpoly : ∀ w : Fin 4 → ℝ, ∃ c₀ c₁ c₂ c₃ c₄ : ℝ,
      ∀ t : ℝ, F (x₀ + t • w) = c₀ + c₁ * t + c₂ * t ^ 2 + c₃ * t ^ 3 + c₄ * t ^ 4) :
    ∀ x : Fin 4 → ℝ, F x = 0 := by
  intro x
  let w : Fin 4 → ℝ := x - x₀
  by_cases hw : w = 0
  · rw [sub_eq_zero.mp hw]; exact hball x₀ (Metric.mem_ball_self hr)
  · have hwn : 0 < ‖w‖ := norm_pos_iff.mpr hw
    obtain ⟨c₀, c₁, c₂, c₃, c₄, hF⟩ := hpoly w
    have hzero : ∀ t : ℝ, |t| < r / ‖w‖ →
        c₀ + c₁ * t + c₂ * t ^ 2 + c₃ * t ^ 3 + c₄ * t ^ 4 = 0 := fun t ht ↦ by
      rw [← hF t]; apply hball
      rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs]
      exact (lt_div_iff₀ hwn).mp ht
    obtain ⟨h0, h1, h2, h3, h4⟩ := poly4_zero_of_ball (div_pos hr hwn) hzero
    rw [show x = x₀ + (1 : ℝ) • w by simp [w], hF 1, h0, h1, h2, h3, h4]; ring

private lemma quadEval_zero_of_ball {Q : Matrix (Fin 4) (Fin 4) ℝ} {x₀ : Fin 4 → ℝ} {r : ℝ}
    (hr : 0 < r) (hball : ∀ x ∈ Metric.ball x₀ r, quadEval Q x = 0) :
    ∀ x : Fin 4 → ℝ, quadEval Q x = 0 :=
  poly4_eval_zero_of_ball hr hball fun w ↦
    ⟨quadEval Q x₀, quadPolar Q x₀ w, quadEval Q w, 0, 0, fun t ↦ by
      have h := quadEval_lin_comb Q 1 t x₀ w; simp only [one_smul, one_pow, one_mul] at h; linarith⟩

private lemma linearMap_ker_subset_iff_smul {ℓ m : (Fin 4 → ℝ) →ₗ[ℝ] ℝ}
    (hℓ : ℓ ≠ 0) (hsub : ∀ x, ℓ x = 0 → m x = 0) : ∃ c : ℝ, m = c • ℓ := by
  obtain ⟨a, ha⟩ := exists_unit_of_ne_zero hℓ
  refine ⟨m a, LinearMap.ext fun x ↦ ?_⟩
  have hm := hsub (x - ℓ x • a) (by simp [ha])
  simp only [map_sub, map_smul, smul_eq_mul, sub_eq_zero] at hm
  simp only [LinearMap.smul_apply, smul_eq_mul]; linarith

private lemma linearMap_ker_subset_union {ℓ m₁ m₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ}
    (h : ∀ x, ℓ x = 0 → m₁ x = 0 ∨ m₂ x = 0) :
    (∀ x, ℓ x = 0 → m₁ x = 0) ∨ (∀ x, ℓ x = 0 → m₂ x = 0) := by
  by_contra hnot; push Not at hnot
  obtain ⟨⟨a, hℓa, hm1a⟩, ⟨b, hℓb, hm2b⟩⟩ := hnot
  have hm2a : m₂ a = 0 := (h a hℓa).resolve_left hm1a
  have hm1b : m₁ b = 0 := (h b hℓb).resolve_right hm2b
  rcases h (a + b) (by rw [map_add, hℓa, hℓb, add_zero]) with h1 | h2
  · rw [map_add, hm1b, add_zero] at h1; exact hm1a h1
  · rw [map_add, hm2a, zero_add] at h2; exact hm2b h2

private lemma quadEval_factor_of_ker_subset (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) (hℓ : ℓ ≠ 0)
    (hvan : ∀ z, ℓ z = 0 → quadEval Q z = 0) :
    ∃ m : (Fin 4 → ℝ) →ₗ[ℝ] ℝ, ∀ x, quadEval Q x = ℓ x * m x := by
  obtain ⟨w, hw⟩ := exists_unit_of_ne_zero hℓ
  refine ⟨quadPolarLin Q w - (quadEval Q w) • ℓ, fun x ↦ ?_⟩
  let z : Fin 4 → ℝ := x - (ℓ x) • w
  have hqz : quadEval Q z = 0 := hvan z (by simp [z, hw])
  have h1 := quadEval_lin_comb Q (ℓ x) 1 w z
  rw [show (ℓ x) • w + (1 : ℝ) • z = x by simp [z]] at h1
  have hpol : quadPolar Q w z = quadPolar Q w x - 2 * ℓ x * quadEval Q w := by
    simp only [z, quadPolar_sub_right, quadPolar_smul_right, quadPolar_self]; ring
  change quadEval Q x = ℓ x * (quadPolar Q w x - quadEval Q w * ℓ x)
  rw [h1, hqz, hpol]; ring

private lemma quadResultant_eq_zero_of_common_root {a₁ b₁ c₁ a₂ b₂ c₂ t : ℝ}
    (h1 : a₁ * t ^ 2 + b₁ * t + c₁ = 0) (h2 : a₂ * t ^ 2 + b₂ * t + c₂ = 0) :
    (a₁ * c₂ - a₂ * c₁) ^ 2 - (a₁ * b₂ - a₂ * b₁) * (b₁ * c₂ - b₂ * c₁) = 0 := by
  have hc1 : c₁ = -(a₁ * t ^ 2 + b₁ * t) := by linarith
  have hc2 : c₂ = -(a₂ * t ^ 2 + b₂ * t) := by linarith
  rw [hc1, hc2]; ring

/-! ### 3. R38 Lemma F(a): Two indefinite coprime quadrics -/

private lemma exists_both_indefinite_line (Q₁ Q₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (hind₁ : (∃ x, 0 < quadEval Q₁ x) ∧ (∃ y, quadEval Q₁ y < 0))
    (hind₂ : (∃ x, 0 < quadEval Q₂ x) ∧ (∃ y, quadEval Q₂ y < 0)) :
    ∃ p p' : Fin 4 → ℝ,
      quadEval Q₁ p * quadEval Q₁ p' < 0 ∧ quadEval Q₂ p * quadEval Q₂ p' < 0 := by
  by_cases hpp : (∃ x, 0 < quadEval Q₁ x ∧ 0 < quadEval Q₂ x) ∧
      (∃ y, quadEval Q₁ y < 0 ∧ quadEval Q₂ y < 0)
  · obtain ⟨⟨p, hp1, hp2⟩, ⟨p', hp1', hp2'⟩⟩ := hpp
    exact ⟨p, p', mul_neg_of_pos_of_neg hp1 hp1', mul_neg_of_pos_of_neg hp2 hp2'⟩
  by_cases hpm : (∃ x, 0 < quadEval Q₁ x ∧ quadEval Q₂ x < 0) ∧
      (∃ y, quadEval Q₁ y < 0 ∧ 0 < quadEval Q₂ y)
  · obtain ⟨⟨p, hp1, hp2⟩, ⟨p', hp1', hp2'⟩⟩ := hpm
    exact ⟨p, p', mul_neg_of_pos_of_neg hp1 hp1', mul_neg_of_neg_of_pos hp2 hp2'⟩
  exfalso
  have hvan (Qa Qb : Matrix (Fin 4) (Fin 4) ℝ) (S : Set (Fin 4 → ℝ)) (hS : IsOpen S)
      (hneS : S.Nonempty) (hnez : ∃ y, quadEval Qb y ≠ 0)
      (h : ∀ x ∈ S, quadEval Qb x = 0) : False := by
    obtain ⟨x₀, hx₀⟩ := hneS
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp hS x₀ hx₀
    obtain ⟨y, hy⟩ := hnez
    exact hy (quadEval_zero_of_ball hr (fun x hx ↦ h x (hsub hx)) y)
  have hne1 : ∃ y, quadEval Q₁ y ≠ 0 := let ⟨x, hx⟩ := hind₁.1; ⟨x, hx.ne'⟩
  have hne2 : ∃ y, quadEval Q₂ y ≠ 0 := let ⟨x, hx⟩ := hind₂.1; ⟨x, hx.ne'⟩
  rw [not_and_or] at hpp hpm
  rcases hpp with h1 | h2 <;> rcases hpm with h3 | h4
  · refine hvan Q₁ Q₂ {x | 0 < quadEval Q₁ x} (isOpen_lt continuous_const (quadEval_continuous Q₁))
      hind₁.1 hne2 fun x hx ↦ by_contra fun hne ↦
        (lt_or_gt_of_ne hne).elim (fun hlt ↦ h3 ⟨x, hx, hlt⟩) (fun hgt ↦ h1 ⟨x, hx, hgt⟩)
  · refine hvan Q₂ Q₁ {x | 0 < quadEval Q₂ x} (isOpen_lt continuous_const (quadEval_continuous Q₂))
      hind₂.1 hne1 fun x hx ↦ by_contra fun hne ↦
        (lt_or_gt_of_ne hne).elim (fun hlt ↦ h4 ⟨x, hlt, hx⟩) (fun hgt ↦ h1 ⟨x, hgt, hx⟩)
  · refine hvan Q₂ Q₁ {x | quadEval Q₂ x < 0} (isOpen_lt (quadEval_continuous Q₂) continuous_const)
      hind₂.2 hne1 fun x hx ↦ by_contra fun hne ↦
        (lt_or_gt_of_ne hne).elim (fun hlt ↦ h2 ⟨x, hlt, hx⟩) (fun hgt ↦ h3 ⟨x, hgt, hx⟩)
  · refine hvan Q₁ Q₂ {x | quadEval Q₁ x < 0} (isOpen_lt (quadEval_continuous Q₁) continuous_const)
      hind₁.2 hne2 fun x hx ↦ by_contra fun hne ↦
        (lt_or_gt_of_ne hne).elim (fun hlt ↦ h2 ⟨x, hx, hlt⟩) (fun hgt ↦ h4 ⟨x, hx, hgt⟩)

/-- Real Nullstellensatz for an indefinite quadratic form: if `q₁` is indefinite
and `{q₁ = 0} ⊆ {q₂ = 0}`, then `q₂ = α • q₁`. -/
private lemma quadEval_proportional_of_zero_subset (Q₁ Q₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (hind₁ : (∃ x, 0 < quadEval Q₁ x) ∧ (∃ y, quadEval Q₁ y < 0))
    (hsub : ∀ x, quadEval Q₁ x = 0 → quadEval Q₂ x = 0) :
    ∃ α : ℝ, ∀ x, quadEval Q₂ x = α * quadEval Q₁ x := by
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := hind₁
  let e₁ : Fin 4 → ℝ := (Real.sqrt (quadEval Q₁ a))⁻¹ • a
  have he1 : quadEval Q₁ e₁ = 1 := by
    rw [quadEval_smul, inv_pow, Real.sq_sqrt ha.le, inv_mul_cancel₀ ha.ne']
  let b' : Fin 4 → ℝ := b - (quadPolar Q₁ e₁ b / 2) • e₁
  have hb'_pol : quadPolar Q₁ e₁ b' = 0 := by
    simp only [b', quadPolar_sub_right, quadPolar_smul_right, quadPolar_self, he1]; ring
  have hb'_neg : quadEval Q₁ b' < 0 := by
    have h := quadEval_lin_comb Q₁ 1 (-(quadPolar Q₁ e₁ b / 2)) b e₁
    rw [show (1 : ℝ) • b + (-(quadPolar Q₁ e₁ b / 2)) • e₁ = b' by simp [b', sub_eq_add_neg],
      quadPolar_comm Q₁ b e₁, he1] at h
    nlinarith [sq_nonneg (quadPolar Q₁ e₁ b)]
  let e₂ : Fin 4 → ℝ := (Real.sqrt (-quadEval Q₁ b'))⁻¹ • b'
  have he2 : quadEval Q₁ e₂ = -1 := by
    rw [quadEval_smul, inv_pow, Real.sq_sqrt (neg_pos.mpr hb'_neg).le]; field_simp [hb'_neg.ne]
  have he12 : quadPolar Q₁ e₁ e₂ = 0 := by
    simp only [e₂, quadPolar_smul_right, hb'_pol, mul_zero]
  let α : ℝ := quadEval Q₂ e₁
  let R : Matrix (Fin 4) (Fin 4) ℝ := Q₂ - α • Q₁
  have hR_eval (x : Fin 4 → ℝ) : quadEval R x = quadEval Q₂ x - α * quadEval Q₁ x := by
    simp only [R, quadEval, Matrix.sub_mulVec, Matrix.smul_mulVec, dotProduct_sub,
      dotProduct_smul, smul_eq_mul]
  have hR_sub (x : Fin 4 → ℝ) (hx : quadEval Q₁ x = 0) : quadEval R x = 0 := by
    rw [hR_eval, hsub x hx, hx, mul_zero, sub_zero]
  have hRe1 : quadEval R e₁ = 0 := by rw [hR_eval, he1]; ring
  have hRp : quadEval R (e₁ + e₂) = 0 := hR_sub _ (by rw [quadEval_add, he1, he2, he12]; ring)
  have hRm : quadEval R (e₁ - e₂) = 0 := by
    refine hR_sub _ ?_
    have h := quadEval_lin_comb Q₁ 1 (-1) e₁ e₂
    rw [show (1 : ℝ) • e₁ + (-1 : ℝ) • e₂ = e₁ - e₂ by simp [sub_eq_add_neg]] at h
    rw [h, he1, he2, he12]; ring
  have hRe2 : quadEval R e₂ = 0 := by
    have h1 := quadEval_add R e₁ e₂
    have h2 := quadEval_lin_comb R 1 (-1) e₁ e₂
    rw [show (1 : ℝ) • e₁ + (-1 : ℝ) • e₂ = e₁ - e₂ by simp [sub_eq_add_neg]] at h2; linarith
  have hRe12 : quadPolar R e₁ e₂ = 0 := by have := quadEval_add R e₁ e₂; linarith
  have hR_exp (w : Fin 4 → ℝ) (s t : ℝ) :
      quadEval R (s • e₁ + t • e₂ + w) =
        s * quadPolar R e₁ w + t * quadPolar R e₂ w + quadEval R w := by
    rw [quadEval_add, quadEval_lin_comb, hRe1, hRe2, hRe12, quadPolar_comm R (s • e₁ + t • e₂) w,
      quadPolar_add_right, quadPolar_smul_right R w s e₁, quadPolar_smul_right R w t e₂,
      quadPolar_comm R w e₁, quadPolar_comm R w e₂]; ring
  have horth (w : Fin 4 → ℝ) (hw1 : quadPolar Q₁ e₁ w = 0) (hw2 : quadPolar Q₁ e₂ w = 0) :
      quadEval R w = 0 ∧ quadPolar R e₁ w = 0 ∧ quadPolar R e₂ w = 0 := by
    have hQ1_exp (s t : ℝ) : quadEval Q₁ (s • e₁ + t • e₂ + w) = s ^ 2 - t ^ 2 + quadEval Q₁ w := by
      rw [quadEval_add, quadEval_lin_comb, he1, he2, he12, quadPolar_comm Q₁ (s • e₁ + t • e₂) w,
        quadPolar_add_right, quadPolar_smul_right Q₁ w s e₁, quadPolar_smul_right Q₁ w t e₂,
        quadPolar_comm Q₁ w e₁, quadPolar_comm Q₁ w e₂, hw1, hw2]; ring
    rcases le_or_gt (quadEval Q₁ w) 0 with hle | hgt
    · have hpair (t : ℝ) : t * quadPolar R e₂ w + quadEval R w = 0 ∧
          Real.sqrt (t ^ 2 - quadEval Q₁ w) * quadPolar R e₁ w = 0 := by
        let s := Real.sqrt (t ^ 2 - quadEval Q₁ w)
        have hs2 : s ^ 2 = t ^ 2 - quadEval Q₁ w := Real.sq_sqrt (by nlinarith)
        have hp : s * quadPolar R e₁ w + t * quadPolar R e₂ w + quadEval R w = 0 := by
          rw [← hR_exp]; exact hR_sub _ (by rw [hQ1_exp, hs2]; ring)
        have hm : (-s) * quadPolar R e₁ w + t * quadPolar R e₂ w + quadEval R w = 0 := by
          rw [← hR_exp]; exact hR_sub _ (by rw [hQ1_exp]; nlinarith)
        exact ⟨by linarith, by linarith⟩
      have h0 := (hpair 0).1; have h1 := (hpair 1).1
      have hsq : 0 < Real.sqrt (1 ^ 2 - quadEval Q₁ w) := Real.sqrt_pos.mpr (by linarith)
      exact ⟨by linarith, (mul_eq_zero.mp (hpair 1).2).resolve_left hsq.ne', by linarith⟩
    · have hpair (s : ℝ) : s * quadPolar R e₁ w + quadEval R w = 0 ∧
          Real.sqrt (s ^ 2 + quadEval Q₁ w) * quadPolar R e₂ w = 0 := by
        let t := Real.sqrt (s ^ 2 + quadEval Q₁ w)
        have ht2 : t ^ 2 = s ^ 2 + quadEval Q₁ w := Real.sq_sqrt (by nlinarith)
        have hp : s * quadPolar R e₁ w + t * quadPolar R e₂ w + quadEval R w = 0 := by
          rw [← hR_exp]; exact hR_sub _ (by rw [hQ1_exp, ht2]; ring)
        have hm : s * quadPolar R e₁ w + (-t) * quadPolar R e₂ w + quadEval R w = 0 := by
          rw [← hR_exp]; exact hR_sub _ (by rw [hQ1_exp]; nlinarith)
        exact ⟨by linarith, by linarith⟩
      have h0 := (hpair 0).1; have h1 := (hpair 1).1
      have hsq : 0 < Real.sqrt (1 ^ 2 + quadEval Q₁ w) := Real.sqrt_pos.mpr (by linarith)
      exact ⟨by linarith, by linarith, (mul_eq_zero.mp (hpair 1).2).resolve_left hsq.ne'⟩
  refine ⟨α, fun x ↦ ?_⟩
  let s := quadPolar Q₁ e₁ x / 2; let t := -(quadPolar Q₁ e₂ x / 2)
  let w := x - (s • e₁ + t • e₂)
  have hw1 : quadPolar Q₁ e₁ w = 0 := by
    simp only [w, quadPolar_sub_right, quadPolar_add_right, quadPolar_smul_right,
      quadPolar_self, he1, he12, s]; ring
  have hw2 : quadPolar Q₁ e₂ w = 0 := by
    simp only [w, quadPolar_sub_right, quadPolar_add_right, quadPolar_smul_right,
      quadPolar_comm Q₁ e₂ e₁, quadPolar_self, he2, he12, t]; ring
  obtain ⟨hRw, hR1, hR2⟩ := horth w hw1 hw2
  have hRx : quadEval R x = 0 := by
    rw [show x = s • e₁ + t • e₂ + w by simp [w], hR_exp, hRw, hR1, hR2]; ring
  rw [hR_eval] at hRx; linarith

/-- Elementary resultant dichotomy: if `q₁` is indefinite and `Res(q₁|_{u,v}, q₂|_{u,v}) = 0`
for all `u, v ∈ ℝ⁴`, then either `q₂ = α • q₁` or `q₁, q₂` share a real linear factor. -/
private lemma quadResultant_eq_zero_dichotomy (Q₁ Q₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (hind₁ : (∃ x, 0 < quadEval Q₁ x) ∧ (∃ y, quadEval Q₁ y < 0))
    (hres : ∀ u v : Fin 4 → ℝ, quadResultant Q₁ Q₂ u v = 0) :
    (∃ α : ℝ, ∀ c, quadEval Q₂ c = α * quadEval Q₁ c) ∨
      (∃ ℓ m₁ m₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ,
        (∀ c, quadEval Q₁ c = ℓ c * m₁ c) ∧ (∀ c, quadEval Q₂ c = ℓ c * m₂ c)) := by
  by_cases hsub : ∀ x, quadEval Q₁ x = 0 → quadEval Q₂ x = 0
  · exact Or.inl (quadEval_proportional_of_zero_subset Q₁ Q₂ hind₁ hsub)
  right; push Not at hsub
  obtain ⟨x₀, hq1x0, hq2x0⟩ := hsub
  let ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ := quadPolarLin Q₁ x₀
  have hℓx0 : ℓ x₀ = 0 := by change quadPolar Q₁ x₀ x₀ = 0; rw [quadPolar_self, hq1x0, mul_zero]
  have hℓ_ne : ℓ ≠ 0 := by
    intro h0; obtain ⟨v, hv⟩ := hind₁.1
    have hbv : quadPolar Q₁ x₀ v = 0 := by simpa [ℓ, quadPolarLin] using LinearMap.congr_fun h0 v
    have hr := hres x₀ v; simp only [quadResultant, hq1x0, hbv] at hr
    rcases mul_eq_zero.mp (eq_zero_of_pow_eq_zero (show (quadEval Q₁ v * quadEval Q₂ x₀) ^ 2 = 0 by linarith)) with h1 | h2
    · linarith
    · exact hq2x0 h2
  have hstep2 : ∀ y, quadEval Q₁ y = 0 → ℓ y ≠ 0 → quadEval Q₂ y = 0 := by
    intro y hq1y hℓy
    have hr := hres x₀ (y + x₀)
    have ha1 : quadEval Q₁ (y + x₀) = ℓ y := by
      rw [quadEval_add, hq1y, hq1x0, quadPolar_comm]; change 0 + ℓ y + 0 = ℓ y; ring
    have hb1 : quadPolar Q₁ x₀ (y + x₀) = ℓ y := by
      rw [quadPolar_add_right, quadPolar_self, hq1x0]; change ℓ y + 2 * 0 = ℓ y; ring
    have ha2 : quadEval Q₂ (y + x₀) = quadEval Q₂ y + quadPolar Q₂ x₀ y + quadEval Q₂ x₀ := by
      rw [quadEval_add, quadPolar_comm]
    have hb2 : quadPolar Q₂ x₀ (y + x₀) = quadPolar Q₂ x₀ y + 2 * quadEval Q₂ x₀ := by
      rw [quadPolar_add_right, quadPolar_self]
    simp only [quadResultant, hq1x0, ha1, hb1, ha2, hb2] at hr
    exact (mul_eq_zero.mp (show (ℓ y) ^ 2 * quadEval Q₂ x₀ * quadEval Q₂ y = 0 by linarith)).resolve_left
      (mul_ne_zero (pow_ne_zero 2 hℓy) hq2x0)
  have hvan1 : ∀ z, ℓ z = 0 → quadEval Q₁ z = 0 := by
    intro z hℓz; by_contra hq1z
    obtain ⟨w, hw⟩ := exists_unit_of_ne_zero hℓ_ne
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp
      (isOpen_ne_fun (quadEval_continuous Q₂) continuous_const) x₀ hq2x0
    let M₁ : ℝ := 4 * |quadEval Q₁ w| * |quadEval Q₁ z| + 2 * |quadPolar Q₁ z w| + 1
    let M₂ : ℝ := ‖z‖ + 2 * |quadEval Q₁ z| * ‖w‖ + 1
    have hM1 : 0 < M₁ := by positivity
    have hM2 : 0 < M₂ := by positivity
    let t : ℝ := min 1 (min (1 / (4 * M₁)) (δ / (2 * M₂)))
    have ht_pos : 0 < t := lt_min one_pos (lt_min (by positivity) (by positivity))
    have ht1 : t ≤ 1 := min_le_left _ _
    have ht2 : t ^ 2 ≤ t := by nlinarith
    have ht1' : t ≤ 1 / (4 * M₁) := le_trans (min_le_right _ _) (min_le_left _ _)
    have ht2' : t ≤ δ / (2 * M₂) := le_trans (min_le_right _ _) (min_le_right _ _)
    have htM1 : t * M₁ ≤ 1 / 4 := by
      have := (le_div_iff₀ (show 0 < 4 * M₁ by positivity)).mp ht1'; linarith
    have htM2 : t * M₂ ≤ δ / 2 := by
      have := (le_div_iff₀ (show 0 < 2 * M₂ by positivity)).mp ht2'; linarith
    let g : ℝ → ℝ := fun s ↦ quadEval Q₁ (x₀ + t • z + s • w)
    have hg_eq (s : ℝ) :
        g s = quadEval Q₁ w * s ^ 2 + (1 + t * quadPolar Q₁ z w) * s + t ^ 2 * quadEval Q₁ z := by
      dsimp [g]; rw [add_assoc, quadEval_add, hq1x0, quadPolar_add_right, quadPolar_smul_right,
        quadPolar_smul_right, quadEval_lin_comb]
      change 0 + (t * ℓ z + s * ℓ w) + _ = _; rw [hℓz, hw]; ring
    have hg_cont : Continuous g := by rw [show g = _ from funext hg_eq]; fun_prop
    let s₁ : ℝ := -2 * t ^ 2 * quadEval Q₁ z
    have hfactor : 4 * t ^ 2 * quadEval Q₁ w * quadEval Q₁ z - 2 * t * quadPolar Q₁ z w - 1 ≤ -1 / 2 := by
      have ha1 : 4 * t ^ 2 * quadEval Q₁ w * quadEval Q₁ z ≤
          4 * t ^ 2 * |quadEval Q₁ w| * |quadEval Q₁ z| := by
        have h1 : quadEval Q₁ w * quadEval Q₁ z ≤ |quadEval Q₁ w| * |quadEval Q₁ z| := by
          rw [← abs_mul]; exact le_abs_self _
        nlinarith [sq_nonneg t]
      have ha2 : -(2 * t * quadPolar Q₁ z w) ≤ 2 * t * |quadPolar Q₁ z w| := by
        nlinarith [neg_le_abs (quadPolar Q₁ z w)]
      have hnn : 0 ≤ 4 * |quadEval Q₁ w| * |quadEval Q₁ z| := by positivity
      dsimp [M₁] at htM1; nlinarith
    have hg0 : g 0 = t ^ 2 * quadEval Q₁ z := by rw [hg_eq]; ring
    have hgs1 : g s₁ = t ^ 2 * quadEval Q₁ z *
        (4 * t ^ 2 * quadEval Q₁ w * quadEval Q₁ z - 2 * t * quadPolar Q₁ z w - 1) := by
      rw [hg_eq]; dsimp [s₁]; ring
    obtain ⟨s, hgs, hs_abs⟩ : ∃ s : ℝ, g s = 0 ∧ |s| ≤ 2 * t ^ 2 * |quadEval Q₁ z| := by
      rcases lt_or_gt_of_ne hq1z with hneg | hpos
      · have hs1_ge : 0 ≤ s₁ := by dsimp [s₁]; nlinarith [sq_nonneg t]
        have hg0_le : g 0 ≤ 0 := by rw [hg0]; nlinarith [sq_nonneg t]
        have hgs1_ge : 0 ≤ g s₁ := by rw [hgs1]; nlinarith [sq_nonneg t]
        obtain ⟨s, hsI, hgs⟩ := intermediate_value_Icc hs1_ge hg_cont.continuousOn
          (show (0 : ℝ) ∈ Set.Icc (g 0) (g s₁) from ⟨hg0_le, hgs1_ge⟩)
        exact ⟨s, hgs, by rw [abs_of_nonneg hsI.1, abs_of_neg hneg]; dsimp [s₁] at hsI; linarith [hsI.2]⟩
      · have hs1_le : s₁ ≤ 0 := by dsimp [s₁]; nlinarith [sq_nonneg t]
        have hgs1_le : g s₁ ≤ 0 := by rw [hgs1]; nlinarith [sq_nonneg t]
        have hg0_ge : 0 ≤ g 0 := by rw [hg0]; nlinarith [sq_nonneg t]
        obtain ⟨s, hsI, hgs⟩ := intermediate_value_Icc hs1_le hg_cont.continuousOn
          (show (0 : ℝ) ∈ Set.Icc (g s₁) (g 0) from ⟨hgs1_le, hg0_ge⟩)
        exact ⟨s, hgs, by rw [abs_of_nonpos hsI.2, abs_of_pos hpos]; dsimp [s₁] at hsI; linarith [hsI.1]⟩
    have hs_ne : s ≠ 0 := fun hs0 ↦ by
      rw [hs0, hg0] at hgs; exact mul_ne_zero (pow_ne_zero 2 ht_pos.ne') hq1z hgs
    let y : Fin 4 → ℝ := x₀ + t • z + s • w
    have hℓy : ℓ y ≠ 0 := by rw [show ℓ y = s by simp [y, hℓx0, hℓz, hw]]; exact hs_ne
    have hy_ball : y ∈ Metric.ball x₀ δ := by
      rw [Metric.mem_ball, dist_eq_norm, show y - x₀ = t • z + s • w by simp [y, add_assoc]]
      have hnn : 0 ≤ 2 * |quadEval Q₁ z| * ‖w‖ := by positivity
      calc ‖t • z + s • w‖ ≤ ‖t • z‖ + ‖s • w‖ := norm_add_le _ _
        _ = t * ‖z‖ + |s| * ‖w‖ := by
          rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos ht_pos]
        _ ≤ t * ‖z‖ + (2 * t ^ 2 * |quadEval Q₁ z|) * ‖w‖ := by gcongr
        _ ≤ t * M₂ := by dsimp [M₂]; nlinarith
        _ < δ := by linarith
    exact hball hy_ball (hstep2 y hgs hℓy)
  obtain ⟨m₁, hm1⟩ := quadEval_factor_of_ker_subset Q₁ ℓ hℓ_ne hvan1
  have hm1_ne : m₁ ≠ 0 := fun h0 ↦ by
    obtain ⟨x, hx⟩ := hind₁.1; rw [hm1 x, h0, LinearMap.zero_apply, mul_zero] at hx; exact lt_irrefl 0 hx
  obtain ⟨u₀, hm1u0, hℓu0⟩ : ∃ u₀, m₁ u₀ = 0 ∧ ℓ u₀ ≠ 0 := by
    by_contra hall; push Not at hall
    obtain ⟨c, hc⟩ := linearMap_ker_subset_iff_smul hm1_ne hall
    rcases le_or_gt 0 c with hge | hlt
    · obtain ⟨y, hy⟩ := hind₁.2; rw [hm1 y, hc, LinearMap.smul_apply, smul_eq_mul] at hy
      nlinarith [sq_nonneg (m₁ y)]
    · obtain ⟨x, hx⟩ := hind₁.1; rw [hm1 x, hc, LinearMap.smul_apply, smul_eq_mul] at hx
      nlinarith [sq_nonneg (m₁ x)]
  have hvan2 : ∀ y, m₁ y = 0 → quadEval Q₂ y = 0 := by
    intro y hm1y; by_contra hq2y
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp
      (isOpen_ne_fun (quadEval_continuous Q₂) continuous_const) y hq2y
    let t₁ : ℝ := δ / (3 * (‖u₀‖ + 1)); let t₂ : ℝ := δ / (2 * (‖u₀‖ + 1))
    have ht_mem (t : ℝ) (ht0 : 0 < t) (htb : t ≤ δ / (2 * (‖u₀‖ + 1))) :
        y + t • u₀ ∈ Metric.ball y δ := by
      rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs, abs_of_pos ht0]
      have h1 := (le_div_iff₀ (show 0 < 2 * (‖u₀‖ + 1) by positivity)).mp htb; nlinarith
    have hℓ_either : ℓ (y + t₁ • u₀) ≠ 0 ∨ ℓ (y + t₂ • u₀) ≠ 0 := by
      by_contra hboth; push Not at hboth
      have h1 : ℓ y + t₁ * ℓ u₀ = 0 := by simpa [map_add, map_smul] using hboth.1
      have h2 : ℓ y + t₂ * ℓ u₀ = 0 := by simpa [map_add, map_smul] using hboth.2
      have hlt : t₁ < t₂ := div_lt_div_of_pos_left hδ (by positivity) (by linarith [norm_nonneg u₀])
      exact hℓu0 ((mul_eq_zero.mp (show (t₂ - t₁) * ℓ u₀ = 0 by linarith)).resolve_left (by linarith))
    rcases hℓ_either with hℓ1 | hℓ2
    · exact hball (ht_mem t₁ (by positivity)
        (div_le_div_of_nonneg_left hδ.le (by positivity) (by linarith [norm_nonneg u₀])))
        (hstep2 _ (by simp [hm1, hm1y, hm1u0]) hℓ1)
    · exact hball (ht_mem t₂ (by positivity) le_rfl)
        (hstep2 _ (by simp [hm1, hm1y, hm1u0]) hℓ2)
  obtain ⟨m₂, hm2⟩ := quadEval_factor_of_ker_subset Q₂ m₁ hm1_ne hvan2
  exact ⟨m₁, ℓ, m₂, fun c ↦ by rw [hm1 c, mul_comm], hm2⟩

private lemma poly4_quadResultant_right (Q₁ Q₂ : Matrix (Fin 4) (Fin 4) ℝ) (u v₀ w : Fin 4 → ℝ) :
    ∃ c₀ c₁ c₂ c₃ c₄ : ℝ, ∀ t : ℝ,
      quadResultant Q₁ Q₂ u (v₀ + t • w) =
        c₀ + c₁ * t + c₂ * t ^ 2 + c₃ * t ^ 3 + c₄ * t ^ 4 := by
  have hq (Q : Matrix (Fin 4) (Fin 4) ℝ) (t : ℝ) :
      quadEval Q (v₀ + t • w) = quadEval Q v₀ + t * quadPolar Q v₀ w + t ^ 2 * quadEval Q w := by
    have h := quadEval_lin_comb Q 1 t v₀ w; simp only [one_smul, one_pow, one_mul] at h; exact h
  let a10 := quadEval Q₁ v₀; let a11 := quadPolar Q₁ v₀ w; let a12 := quadEval Q₁ w
  let b10 := quadPolar Q₁ u v₀; let b11 := quadPolar Q₁ u w; let c1 := quadEval Q₁ u
  let a20 := quadEval Q₂ v₀; let a21 := quadPolar Q₂ v₀ w; let a22 := quadEval Q₂ w
  let b20 := quadPolar Q₂ u v₀; let b21 := quadPolar Q₂ u w; let c2 := quadEval Q₂ u
  refine ⟨(a10 * c2 - a20 * c1) ^ 2 - (a10 * b20 - a20 * b10) * (b10 * c2 - b20 * c1),
    2 * (a10 * c2 - a20 * c1) * (a11 * c2 - a21 * c1) -
      (a10 * b20 - a20 * b10) * (b11 * c2 - b21 * c1) -
      (a10 * b21 + a11 * b20 - a20 * b11 - a21 * b10) * (b10 * c2 - b20 * c1),
    (a11 * c2 - a21 * c1) ^ 2 + 2 * (a10 * c2 - a20 * c1) * (a12 * c2 - a22 * c1) -
      (a10 * b21 + a11 * b20 - a20 * b11 - a21 * b10) * (b11 * c2 - b21 * c1) -
      (a11 * b21 + a12 * b20 - a21 * b11 - a22 * b10) * (b10 * c2 - b20 * c1),
    2 * (a11 * c2 - a21 * c1) * (a12 * c2 - a22 * c1) -
      (a11 * b21 + a12 * b20 - a21 * b11 - a22 * b10) * (b11 * c2 - b21 * c1) -
      (a12 * b21 - a22 * b11) * (b10 * c2 - b20 * c1),
    (a12 * c2 - a22 * c1) ^ 2 - (a12 * b21 - a22 * b11) * (b11 * c2 - b21 * c1), fun t ↦ ?_⟩
  simp only [quadResultant, hq, quadPolar_add_right, quadPolar_smul_right]
  dsimp [a10, a11, a12, b10, b11, c1, a20, a21, a22, b20, b21, c2]; ring

private lemma quadResultant_swap (Q₁ Q₂ : Matrix (Fin 4) (Fin 4) ℝ) (u v : Fin 4 → ℝ) :
    quadResultant Q₁ Q₂ v u = quadResultant Q₁ Q₂ u v := by
  simp only [quadResultant, quadPolar_comm Q₁ v u, quadPolar_comm Q₂ v u]; ring

/-- **R38 Lemma F(a):** If `det(∑ c_k T_k) = q₁(c) · q₂(c)` where `q₁, q₂` are both
indefinite real quadratic forms that are not proportional and share no real linear
factor, then `T` has a 4R line and hence real tensor rank at most 8. -/
theorem factorLemma_two_indefinite_quadrics_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q₁ Q₂ : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ c : Fin 4 → ℝ, (∑ k, c k • T k).det = quadEval Q₁ c * quadEval Q₂ c)
    (hind₁ : (∃ x, 0 < quadEval Q₁ x) ∧ (∃ y, quadEval Q₁ y < 0))
    (hind₂ : (∃ x, 0 < quadEval Q₂ x) ∧ (∃ y, quadEval Q₂ y < 0))
    (hnp : ∀ α : ℝ, ¬ ∀ c : Fin 4 → ℝ, quadEval Q₂ c = α * quadEval Q₁ c)
    (hncf : ∀ ℓ m₁ m₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ,
      (∀ c, quadEval Q₁ c = ℓ c * m₁ c) → (∀ c, quadEval Q₂ c = ℓ c * m₂ c) → False) :
    HasRankLe T 8 := by
  obtain ⟨p, p', hp1, hp2⟩ := exists_both_indefinite_line Q₁ Q₂ hind₁ hind₂
  have hopen : IsOpen {z : (Fin 4 → ℝ) × (Fin 4 → ℝ) |
      quadEval Q₁ z.1 * quadEval Q₁ z.2 < 0 ∧ quadEval Q₂ z.1 * quadEval Q₂ z.2 < 0} :=
    (isOpen_lt ((quadEval_continuous Q₁).comp continuous_fst |>.mul
        ((quadEval_continuous Q₁).comp continuous_snd)) continuous_const).inter
      (isOpen_lt ((quadEval_continuous Q₂).comp continuous_fst |>.mul
        ((quadEval_continuous Q₂).comp continuous_snd)) continuous_const)
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hopen (p, p') ⟨hp1, hp2⟩
  obtain ⟨u, hu, v, hv, hres_ne⟩ :
      ∃ u ∈ Metric.ball p r, ∃ v ∈ Metric.ball p' r, quadResultant Q₁ Q₂ u v ≠ 0 := by
    by_contra hall; push Not at hall
    have hall_v : ∀ u ∈ Metric.ball p r, ∀ v, quadResultant Q₁ Q₂ u v = 0 :=
      fun u hu ↦ poly4_eval_zero_of_ball hr (hall u hu) (poly4_quadResultant_right Q₁ Q₂ u p')
    have hall_uv : ∀ u v, quadResultant Q₁ Q₂ u v = 0 := fun u v ↦
      poly4_eval_zero_of_ball hr (fun x hx ↦ hall_v x hx v) (fun w ↦ by
        obtain ⟨c₀, c₁, c₂, c₃, c₄, hp⟩ := poly4_quadResultant_right Q₁ Q₂ v p w
        exact ⟨c₀, c₁, c₂, c₃, c₄, fun t ↦ by rw [← quadResultant_swap, hp t]⟩) u
    rcases quadResultant_eq_zero_dichotomy Q₁ Q₂ hind₁ hall_uv with ⟨α, hα⟩ | ⟨ℓ, m₁, m₂, h1, h2⟩
    · exact hnp α hα
    · exact hncf ℓ m₁ m₂ h1 h2
  have hpair : (u, v) ∈ Metric.ball (p, p') r := by
    rw [Metric.mem_ball, Prod.dist_eq]; exact max_lt (Metric.mem_ball.mp hu) (Metric.mem_ball.mp hv)
  obtain ⟨h1neg, h2neg⟩ := hball hpair
  have ha1 : quadEval Q₁ v ≠ 0 := fun h ↦ by simp [h] at h1neg
  have hc1 : quadEval Q₁ u ≠ 0 := fun h ↦ by simp [h] at h1neg
  have ha2 : quadEval Q₂ v ≠ 0 := fun h ↦ by simp [h] at h2neg
  have hc2 : quadEval Q₂ u ≠ 0 := fun h ↦ by simp [h] at h2neg
  obtain ⟨r₀, r₁, hr_ne, hr0, hr1, _, _⟩ :=
    quad_roots_of_pos_disc (b := quadPolar Q₁ u v) (c := quadEval Q₁ u) ha1
      (by nlinarith [sq_nonneg (quadPolar Q₁ u v)])
  obtain ⟨s₀, s₁, hs_ne, hs0, hs1, _, _⟩ :=
    quad_roots_of_pos_disc (b := quadPolar Q₂ u v) (c := quadEval Q₂ u) ha2
      (by nlinarith [sq_nonneg (quadPolar Q₂ u v)])
  have hno_common {t : ℝ}
      (h1 : quadEval Q₁ v * t ^ 2 + quadPolar Q₁ u v * t + quadEval Q₁ u = 0)
      (h2 : quadEval Q₂ v * t ^ 2 + quadPolar Q₂ u v * t + quadEval Q₂ u = 0) : False :=
    hres_ne (quadResultant_eq_zero_of_common_root h1 h2)
  have hq_root (Q : Matrix (Fin 4) (Fin 4) ℝ) {t : ℝ}
      (ht : quadEval Q v * t ^ 2 + quadPolar Q u v * t + quadEval Q u = 0) :
      quadEval Q (fun k ↦ u k + t * v k) = 0 := by
    rw [show (fun k ↦ u k + t * v k) = (1 : ℝ) • u + t • v by ext k; simp, quadEval_lin_comb]
    linarith
  let roots : Fin 4 → ℝ := ![r₀, r₁, s₀, s₁]
  have hroots_inj : Function.Injective roots := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp [roots] at hij ⊢
    · exact hr_ne hij
    · exact hno_common (hij ▸ hr0) hs0
    · exact hno_common (hij ▸ hr0) hs1
    · exact hr_ne hij.symm
    · exact hno_common (hij ▸ hr1) hs0
    · exact hno_common (hij ▸ hr1) hs1
    · exact hno_common hr0 (hij ▸ hs0)
    · exact hno_common hr1 (hij ▸ hs0)
    · exact hs_ne hij
    · exact hno_common hr0 (hij ▸ hs1)
    · exact hno_common hr1 (hij ▸ hs1)
    · exact hs_ne hij.symm
  refine hasRankLe_eight_of_four_distinct_real_roots_on_line T u v 0
    (by rw [hdet]; simpa only [zero_mul, add_zero] using mul_ne_zero hc1 hc2) roots hroots_inj ?_
  intro i; rw [hdet]
  fin_cases i <;> simp [roots]
  · exact Or.inl (hq_root Q₁ hr0)
  · exact Or.inl (hq_root Q₁ hr1)
  · exact Or.inr (hq_root Q₂ hs0)
  · exact Or.inr (hq_root Q₂ hs1)

/-! ### 4. R38 Lemma F(c) and F(d) -/

private lemma linProd_indefinite (ℓ₁ ℓ₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ)
    (h12 : ∀ α : ℝ, ℓ₁ ≠ α • ℓ₂) (h21 : ∀ α : ℝ, ℓ₂ ≠ α • ℓ₁) :
    (∃ x, 0 < quadEval (linProdMatrix ℓ₁ ℓ₂) x) ∧
      (∃ y, quadEval (linProdMatrix ℓ₁ ℓ₂) y < 0) := by
  have hℓ1 : ℓ₁ ≠ 0 := by simpa only [zero_smul] using h12 0
  have hℓ2 : ℓ₂ ≠ 0 := by simpa only [zero_smul] using h21 0
  obtain ⟨a₀, ha1, ha2⟩ : ∃ a, ℓ₁ a = 0 ∧ ℓ₂ a ≠ 0 := by
    by_contra hall; push Not at hall
    obtain ⟨c, hc⟩ := linearMap_ker_subset_iff_smul hℓ1 hall; exact h21 c hc
  obtain ⟨b₀, hb2, hb1⟩ : ∃ b, ℓ₂ b = 0 ∧ ℓ₁ b ≠ 0 := by
    by_contra hall; push Not at hall
    obtain ⟨c, hc⟩ := linearMap_ker_subset_iff_smul hℓ2 hall; exact h12 c hc
  let a := (ℓ₂ a₀)⁻¹ • a₀; let b := (ℓ₁ b₀)⁻¹ • b₀
  have ha1' : ℓ₁ a = 0 := by simp [a, ha1]
  have ha2' : ℓ₂ a = 1 := by simp [a, inv_mul_cancel₀ ha2]
  have hb1' : ℓ₁ b = 1 := by simp [b, inv_mul_cancel₀ hb1]
  have hb2' : ℓ₂ b = 0 := by simp [b, hb2]
  exact ⟨⟨a + b, by rw [linProdMatrix_eval, map_add, map_add, ha1', ha2', hb1', hb2']; norm_num⟩,
    ⟨a - b, by rw [linProdMatrix_eval, map_sub, map_sub, ha1', ha2', hb1', hb2']; norm_num⟩⟩

/-- **R38 Lemma F(c):** If `det(∑ c_k T_k) = ℓ₁(c) · ℓ₂(c) · q(c)` with non-proportional
linear forms `ℓ₁, ℓ₂` and an indefinite quadratic form `q` not divisible by `ℓ₁` or `ℓ₂`,
then `T` has real tensor rank at most 8. -/
theorem factorLemma_two_linear_indefinite_quadric_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (ℓ₁ ℓ₂ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ)
    (Q : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ c : Fin 4 → ℝ, (∑ k, c k • T k).det = ℓ₁ c * ℓ₂ c * quadEval Q c)
    (h12 : ∀ α : ℝ, ℓ₁ ≠ α • ℓ₂) (h21 : ∀ α : ℝ, ℓ₂ ≠ α • ℓ₁)
    (hind : (∃ x, 0 < quadEval Q x) ∧ (∃ y, quadEval Q y < 0))
    (hndiv₁ : ¬ ∀ c : Fin 4 → ℝ, ℓ₁ c = 0 → quadEval Q c = 0)
    (hndiv₂ : ¬ ∀ c : Fin 4 → ℝ, ℓ₂ c = 0 → quadEval Q c = 0) :
    HasRankLe T 8 := by
  have hℓ1 : ℓ₁ ≠ 0 := by simpa only [zero_smul] using h12 0
  have hℓ2 : ℓ₂ ≠ 0 := by simpa only [zero_smul] using h21 0
  have hind2 := linProd_indefinite ℓ₁ ℓ₂ h12 h21
  refine factorLemma_two_indefinite_quadrics_hasRankLe_eight T Q (linProdMatrix ℓ₁ ℓ₂)
    (fun c ↦ by rw [hdet c, linProdMatrix_eval]; ring) hind hind2 ?_ ?_
  · intro α hα
    by_cases hα0 : α = 0
    · obtain ⟨x, hx⟩ := hind2.1; rw [hα x, hα0, zero_mul] at hx; exact lt_irrefl 0 hx
    · refine hndiv₁ fun c hc ↦ ?_
      have h := hα c; rw [linProdMatrix_eval, hc, zero_mul] at h
      exact (mul_eq_zero.mp h.symm).resolve_left hα0
  · intro m n₁ n₂ hq1 hq2
    have hm : m ≠ 0 := fun h0 ↦ by
      obtain ⟨x, hx⟩ := hind.1; rw [hq1 x, h0, LinearMap.zero_apply, zero_mul] at hx; exact lt_irrefl 0 hx
    have hunion : ∀ c, m c = 0 → ℓ₁ c = 0 ∨ ℓ₂ c = 0 := fun c hc ↦ by
      have h := hq2 c; rw [linProdMatrix_eval, hc, zero_mul] at h; exact mul_eq_zero.mp h
    rcases linearMap_ker_subset_union hunion with hsub1 | hsub2
    · obtain ⟨α, hα⟩ := linearMap_ker_subset_iff_smul hm hsub1
      have hα0 : α ≠ 0 := fun h0 ↦ hℓ1 (by rwa [h0, zero_smul] at hα)
      refine hndiv₁ fun c hc ↦ ?_
      rw [hα, LinearMap.smul_apply, smul_eq_mul] at hc
      rw [hq1 c, (mul_eq_zero.mp hc).resolve_left hα0, zero_mul]
    · obtain ⟨α, hα⟩ := linearMap_ker_subset_iff_smul hm hsub2
      have hα0 : α ≠ 0 := fun h0 ↦ hℓ2 (by rwa [h0, zero_smul] at hα)
      refine hndiv₂ fun c hc ↦ ?_
      rw [hα, LinearMap.smul_apply, smul_eq_mul] at hc
      rw [hq1 c, (mul_eq_zero.mp hc).resolve_left hα0, zero_mul]

/-- **R38 Lemma F(d):** If `det(∑ c_k T_k) = ℓ₀(c) · ℓ₁(c) · ℓ₂(c) · ℓ₃(c)` for four
pairwise non-proportional linear forms, then `T` has real tensor rank at most 8. -/
theorem factorLemma_four_linear_forms_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (ℓ : Fin 4 → (Fin 4 → ℝ) →ₗ[ℝ] ℝ)
    (hdet : ∀ c : Fin 4 → ℝ, (∑ k, c k • T k).det = ℓ 0 c * ℓ 1 c * ℓ 2 c * ℓ 3 c)
    (hnp : ∀ i j : Fin 4, i ≠ j → ∀ α : ℝ, ℓ i ≠ α • ℓ j) :
    HasRankLe T 8 := by
  have hind23 := linProd_indefinite (ℓ 2) (ℓ 3) (hnp 2 3 (by decide)) (hnp 3 2 (by decide))
  have hndiv (i : Fin 4) (hi2 : i ≠ 2) (hi3 : i ≠ 3) :
      ¬ ∀ c : Fin 4 → ℝ, ℓ i c = 0 → quadEval (linProdMatrix (ℓ 2) (ℓ 3)) c = 0 := fun hsub ↦ by
    have hℓi : ℓ i ≠ 0 := by simpa only [zero_smul] using hnp i 2 hi2 0
    rcases linearMap_ker_subset_union (fun c hc ↦ mul_eq_zero.mp (by rw [← linProdMatrix_eval]; exact hsub c hc)) with h2 | h3
    · obtain ⟨α, hα⟩ := linearMap_ker_subset_iff_smul hℓi h2; exact hnp 2 i hi2.symm α hα
    · obtain ⟨α, hα⟩ := linearMap_ker_subset_iff_smul hℓi h3; exact hnp 3 i hi3.symm α hα
  exact factorLemma_two_linear_indefinite_quadric_hasRankLe_eight T (ℓ 0) (ℓ 1)
    (linProdMatrix (ℓ 2) (ℓ 3)) (fun c ↦ by rw [hdet c, linProdMatrix_eval]; ring)
    (hnp 0 1 (by decide)) (hnp 1 0 (by decide)) hind23
    (hndiv 0 (by decide) (by decide)) (hndiv 1 (by decide) (by decide))

/-! ### 5. R38 Lemma F(b): Linear form times a homogeneous cubic -/

private lemma isOpen_cubic_split_dirs (C : CubicForm4) (p : Fin 4 → ℝ) :
    IsOpen {v | cubicEval C v ≠ 0 ∧ cubicGrad C p v ≠ 0 ∧
      0 < (cubicHess C p v) ^ 2 - 4 * cubicEval C v * cubicGrad C p v} :=
  (isOpen_ne_fun (cubicEval_continuous C) continuous_const).inter
    ((isOpen_ne_fun (cubicGrad C p).continuous_of_finiteDimensional continuous_const).inter
      (isOpen_lt continuous_const (((cubicHess_continuous C p).pow 2).sub
        ((continuous_const.mul (cubicEval_continuous C)).mul
          (cubicGrad C p).continuous_of_finiteDimensional))))

private lemma factorLemma_linear_cubic_core
    (T : Tensor3 ℝ 4 4 4) (ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) (C : CubicForm4)
    (hdet : ∀ c : Fin 4 → ℝ, (∑ k, c k • T k).det = ℓ c * cubicEval C c)
    (hndiv : ¬ ∀ z : Fin 4 → ℝ, ℓ z = 0 → cubicEval C z = 0)
    (p v₀ : Fin 4 → ℝ) (hp : cubicEval C p = 0) (hℓp : ℓ p ≠ 0)
    (hf3v0 : cubicEval C v₀ ≠ 0) (hgradv0 : cubicGrad C p v₀ ≠ 0)
    (hdisc0 : 0 < (cubicHess C p v₀) ^ 2 - 4 * cubicEval C v₀ * cubicGrad C p v₀) :
    HasRankLe T 8 := by
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp (isOpen_cubic_split_dirs C p) v₀
    ⟨hf3v0, hgradv0, hdisc0⟩
  let G : (Fin 4 → ℝ) → ℝ := fun v ↦ cubicEval C ((-ℓ v) • p + (ℓ p) • v)
  obtain ⟨v, hv_ball, hGv⟩ : ∃ v ∈ Metric.ball v₀ r, G v ≠ 0 := by
    by_contra hall; push Not at hall
    have hall_G : ∀ v : Fin 4 → ℝ, G v = 0 := poly4_eval_zero_of_ball hr hall fun w ↦ by
      let u₁ := (-ℓ v₀) • p + (ℓ p) • v₀; let w₁ := (-ℓ w) • p + (ℓ p) • w
      refine ⟨cubicEval C u₁, cubicGrad C u₁ w₁, cubicHess C u₁ w₁, cubicEval C w₁, 0, fun t ↦ ?_⟩
      have harg : (-ℓ (v₀ + t • w)) • p + (ℓ p) • (v₀ + t • w) = (1 : ℝ) • u₁ + t • w₁ := by
        simp only [u₁, w₁, map_add, map_smul, smul_eq_mul, one_smul]; ext k; simp; ring
      dsimp [G]; rw [harg, cubicEval_lin_comb]; ring
    refine hndiv fun z hℓz ↦ ?_
    have hv : (-ℓ ((ℓ p)⁻¹ • z)) • p + (ℓ p) • ((ℓ p)⁻¹ • z) = z := by
      simp [hℓz, smul_smul, mul_inv_cancel₀ hℓp]
    have hGz := hall_G ((ℓ p)⁻¹ • z)
    dsimp [G] at hGz
    rwa [hv] at hGz
  obtain ⟨hf3v, hgradv, hdisc⟩ := hball hv_ball
  obtain ⟨s₁, s₂, hs12_ne, hs1_eq, hs2_eq, hb_eq, hc_eq⟩ := quad_roots_of_pos_disc hf3v hdisc
  have hs1_ne0 : s₁ ≠ 0 := fun h0 ↦ hgradv (by rw [hc_eq, h0, zero_mul, mul_zero])
  have hs2_ne0 : s₂ ≠ 0 := fun h0 ↦ hgradv (by rw [hc_eq, h0, mul_zero, mul_zero])
  have hf3_line (t : ℝ) :
      cubicEval C (fun k ↦ p k + t * v k) =
        t * (cubicEval C v * t ^ 2 + cubicHess C p v * t + cubicGrad C p v) := by
    rw [show (fun k ↦ p k + t * v k) = (1 : ℝ) • p + t • v by ext k; simp,
      cubicEval_lin_comb, hp]; ring
  have hfac (t : ℝ) :
      cubicEval C v * t ^ 2 + cubicHess C p v * t + cubicGrad C p v =
        cubicEval C v * (t - s₁) * (t - s₂) := by rw [hb_eq, hc_eq]; ring
  let t₁ : ℝ := 1 + |s₁| + |s₂|; let t₂ : ℝ := 2 + |s₁| + |s₂|
  obtain ⟨t₀, hℓt0, hf3t0⟩ :
      ∃ t₀ : ℝ, ℓ (fun k ↦ p k + t₀ * v k) ≠ 0 ∧ cubicEval C (fun k ↦ p k + t₀ * v k) ≠ 0 := by
    have hlin_t (t : ℝ) : ℓ (fun k ↦ p k + t * v k) = ℓ p + t * ℓ v := by
      rw [show (fun k ↦ p k + t * v k) = p + t • v by ext k; simp, map_add, map_smul, smul_eq_mul]
    have hcub_pos (t : ℝ) (ht : 1 + |s₁| + |s₂| ≤ t) : cubicEval C (fun k ↦ p k + t * v k) ≠ 0 := by
      rw [hf3_line, hfac]
      have ht0 : 0 < t := by linarith [abs_nonneg s₁, abs_nonneg s₂]
      have hts1 : 0 < t - s₁ := by linarith [le_abs_self s₁, abs_nonneg s₂]
      have hts2 : 0 < t - s₂ := by linarith [le_abs_self s₂, abs_nonneg s₁]
      exact mul_ne_zero ht0.ne' (mul_ne_zero (mul_ne_zero hf3v hts1.ne') hts2.ne')
    by_cases h1 : ℓ (fun k ↦ p k + t₁ * v k) ≠ 0
    · exact ⟨t₁, h1, hcub_pos t₁ le_rfl⟩
    · push Not at h1
      refine ⟨t₂, fun h2 ↦ ?_, hcub_pos t₂ (by dsimp [t₂]; linarith)⟩
      rw [hlin_t] at h1 h2
      have hℓv0 : ℓ v = 0 := by dsimp [t₁, t₂] at h1 h2; linarith
      rw [hℓv0, mul_zero, add_zero] at h1; exact hℓp h1
  let aa : Fin 4 → ℝ := ![1, 1, 1, -ℓ v]
  let bb : Fin 4 → ℝ := ![0, s₁, s₂, ℓ p]
  have hnot_prop_s {s : ℝ}
      (hs : cubicEval C v * s ^ 2 + cubicHess C p v * s + cubicGrad C p v = 0) :
      ℓ p ≠ -(ℓ v * s) := fun heq ↦ hGv <| by
    dsimp [G]
    rw [show (-ℓ v) • p + (ℓ p) • v = (-ℓ v) • (fun k ↦ p k + s * v k) by
      ext k; simp [heq]; ring]
    have hsc : cubicEval C ((-ℓ v) • (fun k ↦ p k + s * v k)) =
        (-ℓ v) ^ 3 * cubicEval C (fun k ↦ p k + s * v k) := by
      simp only [cubicEval, map_smul, LinearMap.smul_apply, smul_eq_mul]; ring
    rw [hsc, hf3_line, hs, mul_zero, mul_zero]
  have hdist : ∀ i j : Fin 4, i ≠ j → aa i * bb j ≠ aa j * bb i := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp [aa, bb] at hij ⊢
    · exact hs1_ne0
    · exact hs2_ne0
    · exact hℓp
    · exact hs1_ne0.symm
    · exact hs12_ne.symm
    · exact hnot_prop_s hs1_eq
    · exact hs2_ne0.symm
    · exact hs12_ne
    · exact hnot_prop_s hs2_eq
    · exact hℓp.symm
    · exact (hnot_prop_s hs1_eq).symm
    · exact (hnot_prop_s hs2_eq).symm
  refine hasRankLe_eight_of_four_distinct_proj_roots_on_line T p v 1 t₀
    (by rw [hdet]; simpa only [one_mul] using mul_ne_zero hℓt0 hf3t0) aa bb hdist ?_
  intro i; rw [hdet]
  fin_cases i <;> simp [aa, bb]
  · exact Or.inr hp
  · exact Or.inr (by rw [hf3_line, hs1_eq, mul_zero])
  · exact Or.inr (by rw [hf3_line, hs2_eq, mul_zero])
  · refine Or.inl ?_
    rw [show (fun k ↦ -(ℓ v * p k) + ℓ p * v k) = (-ℓ v) • p + (ℓ p) • v by
      ext k; simp, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]; ring

/-- **R38 Lemma F(b) (explicit sign-witness form):** If `det(∑ c_k T_k) = ℓ(c) · f₃(c)`
with `ℓ ≠ 0` not dividing `f₃`, `f₃(p) = 0`, and `∃ v₀, f₃(v₀) · ∇f₃(p)(v₀) < 0`,
then `T` has real tensor rank at most 8 (without requiring `ℓ(p) ≠ 0`). -/
theorem factorLemma_linear_cubic_of_neg_sign_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) (C : CubicForm4)
    (hdet : ∀ c : Fin 4 → ℝ, (∑ k, c k • T k).det = ℓ c * cubicEval C c)
    (hℓ : ℓ ≠ 0) (hndiv : ¬ ∀ z : Fin 4 → ℝ, ℓ z = 0 → cubicEval C z = 0)
    (p v₀ : Fin 4 → ℝ) (hp : cubicEval C p = 0)
    (hsign : cubicEval C v₀ * cubicGrad C p v₀ < 0) :
    HasRankLe T 8 := by
  have hf3v0 : cubicEval C v₀ ≠ 0 := fun h ↦ by simp [h] at hsign
  have hgradv0 : cubicGrad C p v₀ ≠ 0 := fun h ↦ by simp [h] at hsign
  have hdisc0 : 0 < (cubicHess C p v₀) ^ 2 - 4 * cubicEval C v₀ * cubicGrad C p v₀ := by
    nlinarith [sq_nonneg (cubicHess C p v₀)]
  by_cases hℓp : ℓ p ≠ 0
  · exact factorLemma_linear_cubic_core T ℓ C hdet hndiv p v₀ hp hℓp hf3v0 hgradv0 hdisc0
  · push Not at hℓp
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp (isOpen_cubic_split_dirs C p) v₀
      ⟨hf3v0, hgradv0, hdisc0⟩
    obtain ⟨v₁, ⟨hf3v1, hgradv1, hdisc1⟩, hℓv1⟩ :
        ∃ v₁, (cubicEval C v₁ ≠ 0 ∧ cubicGrad C p v₁ ≠ 0 ∧
          0 < (cubicHess C p v₁) ^ 2 - 4 * cubicEval C v₁ * cubicGrad C p v₁) ∧ ℓ v₁ ≠ 0 := by
      by_cases hℓv0 : ℓ v₀ ≠ 0
      · exact ⟨v₀, ⟨hf3v0, hgradv0, hdisc0⟩, hℓv0⟩
      · push Not at hℓv0
        obtain ⟨w, hw⟩ := exists_unit_of_ne_zero hℓ
        let ε : ℝ := r / (2 * (‖w‖ + 1))
        refine ⟨v₀ + (1 * ε) • w, hball (small_step_mem_ball v₀ w hr 1 (by norm_num)),
          by simp [ε, hℓv0, hw, (show 0 < r / (2 * (‖w‖ + 1)) by positivity).ne']⟩
    obtain ⟨s₁, s₂, hs12_ne, _, _, hb_eq, hc_eq⟩ := quad_roots_of_pos_disc hf3v1 hdisc1
    have hs1_ne0 : s₁ ≠ 0 := fun h0 ↦ hgradv1 (by rw [hc_eq, h0, zero_mul, mul_zero])
    have hs2_ne0 : s₂ ≠ 0 := fun h0 ↦ hgradv1 (by rw [hc_eq, h0, mul_zero, mul_zero])
    let p' : Fin 4 → ℝ := p + s₁ • v₁
    have hp' : cubicEval C p' = 0 := by
      have h := cubicEval_lin_comb C 1 s₁ p v₁
      simp only [one_smul, one_pow, one_mul, hp, zero_add] at h
      rw [show p' = p + s₁ • v₁ from rfl, h, hb_eq, hc_eq]; ring
    have hℓp' : ℓ p' ≠ 0 := by
      simp only [p', map_add, map_smul, smul_eq_mul, hℓp, zero_add]; exact mul_ne_zero hs1_ne0 hℓv1
    have hgrad' : cubicGrad C p' v₁ = cubicEval C v₁ * s₁ * (s₁ - s₂) := by
      have h : cubicGrad C p' v₁ =
          3 * cubicEval C v₁ * s₁ ^ 2 + 2 * cubicHess C p v₁ * s₁ + cubicGrad C p v₁ := by
        simp only [p', cubicGrad, cubicHess, cubicEval, LinearMap.coe_mk, AddHom.coe_mk,
          map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]; ring
      rw [h, hb_eq, hc_eq]; ring
    have hhess' : cubicHess C p' v₁ = cubicEval C v₁ * (2 * s₁ - s₂) := by
      have h : cubicHess C p' v₁ = 3 * cubicEval C v₁ * s₁ + cubicHess C p v₁ := by
        simp only [p', cubicHess, cubicEval, map_add, map_smul,
          LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul]; ring
      rw [h, hb_eq]; ring
    have hgrad'_ne : cubicGrad C p' v₁ ≠ 0 := by
      rw [hgrad']; exact mul_ne_zero (mul_ne_zero hf3v1 hs1_ne0) (sub_ne_zero.mpr hs12_ne)
    have hdisc' : 0 < (cubicHess C p' v₁) ^ 2 - 4 * cubicEval C v₁ * cubicGrad C p' v₁ := by
      rw [hhess', hgrad', show (cubicEval C v₁ * (2 * s₁ - s₂)) ^ 2 -
          4 * cubicEval C v₁ * (cubicEval C v₁ * s₁ * (s₁ - s₂)) =
          (cubicEval C v₁ * s₂) ^ 2 by ring]
      exact sq_pos_of_ne_zero (mul_ne_zero hf3v1 hs2_ne0)
    exact factorLemma_linear_cubic_core T ℓ C hdet hndiv p' v₁ hp' hℓp' hf3v1 hgrad'_ne hdisc'

/-- **R38 Lemma F(b) (smooth-point / non-divisible tangent form):** If `det(∑ c_k T_k) = ℓ(c) · f₃(c)`
with `ℓ ≠ 0` not dividing `f₃`, and `p` is a smooth real point of `{f₃ = 0}` whose tangent
hyperplane `∇f₃(p)` does not divide `f₃` (automatic whenever `f₃` is irreducible), then
`T` has real tensor rank at most 8. -/
theorem factorLemma_linear_cubic_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (ℓ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ) (C : CubicForm4)
    (hdet : ∀ c : Fin 4 → ℝ, (∑ k, c k • T k).det = ℓ c * cubicEval C c)
    (hℓ : ℓ ≠ 0) (hndiv : ¬ ∀ z : Fin 4 → ℝ, ℓ z = 0 → cubicEval C z = 0)
    (p : Fin 4 → ℝ) (hp : cubicEval C p = 0)
    (hsmooth : cubicGrad C p ≠ 0)
    (htan : ¬ ∀ z : Fin 4 → ℝ, cubicGrad C p z = 0 → cubicEval C z = 0) :
    HasRankLe T 8 := by
  obtain ⟨v₀, hv₀⟩ : ∃ v₀ : Fin 4 → ℝ, cubicEval C v₀ * cubicGrad C p v₀ < 0 := by
    by_contra hall; push Not at hall
    refine htan fun z hz ↦ by_contra fun hne ↦ ?_
    obtain ⟨w, hw⟩ := exists_unit_of_ne_zero hsmooth
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp
        (isOpen_lt (cubicEval_continuous C) continuous_const) z hlt
      let t := δ / (2 * (‖w‖ + 1))
      have ht : 0 < t := by positivity
      have hneg : cubicEval C (z + (1 * t) • w) < 0 :=
        hball (small_step_mem_ball z w hδ 1 (by norm_num))
      have h1 := hall (z + (1 * t) • w)
      rw [show cubicGrad C p (z + (1 * t) • w) = t by simp [hz, hw]] at h1; nlinarith
    · obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp
        (isOpen_lt continuous_const (cubicEval_continuous C)) z hgt
      let t := δ / (2 * (‖w‖ + 1))
      have ht : 0 < t := by positivity
      have hpos : 0 < cubicEval C (z + (-1 * t) • w) :=
        hball (small_step_mem_ball z w hδ (-1) (by norm_num))
      have h1 := hall (z + (-1 * t) • w)
      rw [show cubicGrad C p (z + (-1 * t) • w) = -t by simp [hz, hw]] at h1; nlinarith
  exact factorLemma_linear_cubic_of_neg_sign_hasRankLe_eight T ℓ C hdet hℓ hndiv p v₀ hp hv₀


end Maxrank444.Real
