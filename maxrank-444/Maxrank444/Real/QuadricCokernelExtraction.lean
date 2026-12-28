module

public import Maxrank444.Real.LeafR2AndR3Closure
public import Mathlib.RingTheory.MvPolynomial.WeightedHomogeneous
import Mathlib.RingTheory.Polynomial.UniqueFactorization
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.FieldTheory.IsRealClosed.Real
import Mathlib.Tactic

/-!
# Elementary Polynomial-Ring Bidegree and Linear-Cokernel Extraction on Real Quadrics

Pure polynomial UFD factorization on explicit rational parametrizations of real quadrics
of signatures `(3, 1)`, `(2, 2)`, and `(2, 1, 0)` — zero scheme-theoretic machinery.

1. **Signature `(3, 1)` (`extract_linear_cokernel_or_kernel_sig31`,
   `r1_rankThree_cofactor_unconditional_hasRankLe_eight`):**
   Complex parametrization of `x₀ x₃ - x₁² - x₂² = 0` in `ℂ[s₀, s₁, t₀, t₁]`. UFD
   factorization with conjugation symmetry forces `(a, a) + (b, b) + (e, e) = (3, 3)`,
   hence `a = 1 ∨ b = 1`, which descends to a real linear map `Λ *ᵥ x` with `τ ≠ 0` and
   `2 ≤ Λ.rank` (for `T` or `Tᵀ`), yielding an unconditional R1 `rank Φ = 3` closure.

2. **Signature `(2, 2)` (`IsSignature22`, `sig22_adjugate_bidegree_factorization`,
   `extract_bidegree_or_rank2_sig22`, `r2_rankThree_cofactor_of_no_odd_bidegree_hasRankLe_eight`):**
   Real Segre parametrization `(s₀ t₀, s₀ t₁, s₁ t₀, s₁ t₁)` in `ℝ[s₀, s₁, t₀, t₁]`.
   Extracts primitive bidegrees `(a₁, a₂) + (b₁, b₂) + (e₁, e₂) = (3, 3)`: `(1, 1)` gives
   a real linear map `Λ *ᵥ x`, `(d, 0)` / `(0, d)` gives `HasRankLe T 8` via ruling-constant
   kernels/cokernels, odd `e₁` / `e₂` (or any real zero of `c`) gives a real rank-≤-2 point
   on `Q`, leaving only `{(1, 2), (2, 1)}` with `e = (0, 0)`.

3. **Signature `(2, 1, 0)` (`extract_linear_or_rank2_sig210`,
   `r3_rankThreeVertex_rankThreeCofactor_unconditional_hasRankLe_eight`):**
   Real cone parametrization `(u², u v, v², w)` in `ℝ[u, v, w]` with weights `(1, 1, 2)`.
   Either the vertex slice has rank `≤ 2`, or vertex evaluation forces even weights
   `a + b + e = 6` with `a = 2 ∨ b = 2`, descending to a real linear map `Λ *ᵥ x`.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real

open Matrix MvPolynomial
open scoped BigOperators

set_option autoImplicit false

/-- Real quadratic form of split signature `(2, 2)`. -/
def IsSignature22 (Q : Matrix (Fin 4) (Fin 4) ℝ) : Prop :=
  ∃ P : Matrix (Fin 4) (Fin 4) ℝ, P.det ≠ 0 ∧ Pᵀ * Q * P = Matrix.diagonal ![1, 1, -1, -1]

/-- First bidegree weight `w₁ = (1, 1, 0, 0)` on `Fin 4`. -/
def bidegW1 : Fin 4 → ℕ := ![1, 1, 0, 0]

/-- Second bidegree weight `w₂ = (0, 0, 1, 1)` on `Fin 4`. -/
def bidegW2 : Fin 4 → ℕ := ![0, 0, 1, 1]

/-- Real Segre parametrization `ψ₂₂(s₀, s₁, t₀, t₁) = (s₀ t₀, s₀ t₁, s₁ t₀, s₁ t₁)`. -/
def segreParam : Fin 4 → MvPolynomial (Fin 4) ℝ :=
  ![X 0 * X 2, X 0 * X 3, X 1 * X 2, X 1 * X 3]

/-- Primitivity of a 4-tuple in a commutative ring: every common divisor is a unit. -/
def Primitive4 {R : Type*} [CommRing R] (v : Fin 4 → R) : Prop :=
  ∀ p : R, (∀ i : Fin 4, p ∣ v i) → IsUnit p

/-- The single remaining odd-total-degree bidegree configuration `{(1,2),(2,1)}` with `e = (0,0)`
on a split `(2, 2)` quadric in Segre coordinates. -/
def Sig22OddBidegree (T : Tensor3 ℝ 4 4 4) (Q : Matrix (Fin 4) (Fin 4) ℝ) : Prop :=
  ∃ (S : Matrix (Fin 4) (Fin 4) ℝ), S.det ≠ 0 ∧
    (∀ u, (S *ᵥ u) ⬝ᵥ (Q *ᵥ (S *ᵥ u)) = u 0 * u 3 - u 1 * u 2) ∧
    ∃ (c : MvPolynomial (Fin 4) ℝ) (k l : Fin 4 → MvPolynomial (Fin 4) ℝ) (a₁ a₂ b₁ b₂ : ℕ),
      c ≠ 0 ∧ Primitive4 k ∧ Primitive4 l ∧
      ((a₁ = 1 ∧ a₂ = 2 ∧ b₁ = 2 ∧ b₂ = 1) ∨ (a₁ = 2 ∧ a₂ = 1 ∧ b₁ = 1 ∧ b₂ = 2)) ∧
      IsWeightedHomogeneous bidegW1 c 0 ∧ IsWeightedHomogeneous bidegW2 c 0 ∧
      (∀ i, IsWeightedHomogeneous bidegW1 (k i) a₁ ∧ IsWeightedHomogeneous bidegW2 (k i) a₂) ∧
      (∀ j, IsWeightedHomogeneous bidegW1 (l j) b₁ ∧ IsWeightedHomogeneous bidegW2 (l j) b₂) ∧
      (∀ i j, (∑ m : Fin 4, segreParam m • (leafMatrix T (S *ᵥ Pi.single m 1)).map C).adjugate i j =
        c * k i * l j)

/-! ### Section 1: General Rank-1 Adjugate UFD & Weighted-Homogeneous Engine -/

private theorem adjugate_rankOne_minor {R : Type*} [CommRing R]
    (A : Matrix (Fin 4) (Fin 4) R) (hdet : A.det = 0) (i₀ j₀ i j : Fin 4) :
    A.adjugate i₀ j₀ * A.adjugate i j = A.adjugate i j₀ * A.adjugate i₀ j := by
  let r : Fin 4 → R := fun a => A.adjugate a j₀
  have hr : A *ᵥ r = 0 := by
    ext m; simpa [r, Matrix.mul_apply, Matrix.mulVec, dotProduct, hdet] using
      congrFun (congrFun A.mul_adjugate m) j₀
  let B := A.updateRow j (Pi.single i₀ 1)
  have hB : B *ᵥ r = Pi.single j (r i₀) := by
    ext a; by_cases ha : a = j
    · subst a; simp [B, Matrix.mulVec, dotProduct, Pi.single_apply]
    · simpa [B, Matrix.mulVec, Matrix.updateRow_ne ha, Pi.single_apply, ha] using congrFun hr a
  have hc (a : Fin 4) : B.adjugate a j = A.adjugate a j := by
    rw [Matrix.adjugate_apply, Matrix.adjugate_apply]; congr 1
    ext u v; by_cases hu : u = j <;> simp [B, hu]
  have he := congrFun (congrArg (B.adjugate *ᵥ ·) hB) i
  rw [Matrix.mulVec_mulVec, Matrix.adjugate_mul, Matrix.smul_mulVec, Matrix.one_mulVec] at he
  simpa [r, Matrix.mulVec, dotProduct, hc, B, ← Matrix.adjugate_apply, mul_comm, Pi.single_apply] using he.symm

private def gcd4 {R : Type*} [CommRing R] [GCDMonoid R] (v : Fin 4 → R) : R :=
  gcd (gcd (v 0) (v 1)) (gcd (v 2) (v 3))

private theorem gcd4_dvd {R : Type*} [CommRing R] [GCDMonoid R] (v : Fin 4 → R) (i : Fin 4) :
    gcd4 v ∣ v i := by
  fin_cases i
  · exact (gcd_dvd_left _ _).trans (gcd_dvd_left _ _)
  · exact (gcd_dvd_left _ _).trans (gcd_dvd_right _ _)
  · exact (gcd_dvd_right _ _).trans (gcd_dvd_left _ _)
  · exact (gcd_dvd_right _ _).trans (gcd_dvd_right _ _)

private theorem dvd_gcd4 {R : Type*} [CommRing R] [GCDMonoid R] {v : Fin 4 → R} {p : R}
    (h : ∀ i : Fin 4, p ∣ v i) : p ∣ gcd4 v :=
  dvd_gcd (dvd_gcd (h 0) (h 1)) (dvd_gcd (h 2) (h 3))

private theorem associated_gcd {R : Type*} [CommRing R] [IsDomain R] [GCDMonoid R] {a a' b b' : R}
    (ha : Associated a a') (hb : Associated b b') : Associated (gcd a b) (gcd a' b') :=
  associated_of_dvd_dvd
    (dvd_gcd ((gcd_dvd_left a b).trans ha.dvd) ((gcd_dvd_right a b).trans hb.dvd))
    (dvd_gcd ((gcd_dvd_left a' b').trans ha.symm.dvd) ((gcd_dvd_right a' b').trans hb.symm.dvd))

private theorem gcd4_mul_left {R : Type*} [CommRing R] [IsDomain R] [GCDMonoid R] (a : R) (v : Fin 4 → R) :
    Associated (gcd4 (fun i => a * v i)) (a * gcd4 v) :=
  (associated_gcd (gcd_mul_left' a (v 0) (v 1)) (gcd_mul_left' a (v 2) (v 3))).trans
    (gcd_mul_left' a _ _)

private theorem factor_rankOne_adjugate_ufd {R : Type*} [CommRing R] [IsDomain R] [GCDMonoid R]
    (A : Matrix (Fin 4) (Fin 4) R) (hdet : A.det = 0) (hadj : A.adjugate ≠ 0) :
    ∃ (c : R) (k l : Fin 4 → R), c ≠ 0 ∧ Primitive4 k ∧ Primitive4 l ∧
      (∀ i j, A.adjugate i j = c * k i * l j) ∧ A *ᵥ k = 0 ∧ l ᵥ* A = 0 := by
  obtain ⟨i₀, j₀, h0⟩ : ∃ i₀ j₀, A.adjugate i₀ j₀ ≠ 0 := by
    by_contra h; push Not at h; exact hadj (Matrix.ext h)
  set dk := gcd4 (fun i => A.adjugate i j₀); set dl := gcd4 (fun j => A.adjugate i₀ j)
  have hdk0 : dk ≠ 0 := fun hz => h0 (zero_dvd_iff.mp (hz ▸ gcd4_dvd (fun i => A.adjugate i j₀) i₀))
  have hdl0 : dl ≠ 0 := fun hz => h0 (zero_dvd_iff.mp (hz ▸ gcd4_dvd (fun j => A.adjugate i₀ j) j₀))
  choose k hk using fun i => gcd4_dvd (fun a => A.adjugate a j₀) i
  choose l hl using fun j => gcd4_dvd (fun b => A.adjugate i₀ b) j
  have hk_prim : Primitive4 k := fun p hp => by
    obtain ⟨q, hq⟩ : p * dk ∣ dk := dvd_gcd4 fun i => let ⟨q, hq⟩ := hp i; ⟨q, by rw [hk i, hq]; ring⟩
    exact isUnit_iff_exists_inv.mpr ⟨q, mul_right_cancel₀ hdk0 (by linear_combination -hq)⟩
  have hl_prim : Primitive4 l := fun p hp => by
    obtain ⟨q, hq⟩ : p * dl ∣ dl := dvd_gcd4 fun j => let ⟨q, hq⟩ := hp j; ⟨q, by rw [hl j, hq]; ring⟩
    exact isUnit_iff_exists_inv.mpr ⟨q, mul_right_cancel₀ hdl0 (by linear_combination -hq)⟩
  have hki0 : k i₀ ≠ 0 := fun hz => h0 (by rw [hk i₀, hz, mul_zero])
  have hlj0 : l j₀ ≠ 0 := fun hz => h0 (by rw [hl j₀, hz, mul_zero])
  have hrel (i j : Fin 4) : k i₀ * A.adjugate i j = dl * k i * l j := by
    apply mul_left_cancel₀ hdk0
    have hm := adjugate_rankOne_minor A hdet i₀ j₀ i j
    rw [hk i₀, hk i, hl j] at hm; linear_combination hm
  have hdvd_dl_k (i : Fin 4) : k i₀ ∣ dl * k i := by
    obtain ⟨u, hu⟩ := hl_prim (gcd4 l) (gcd4_dvd l)
    exact (dvd_gcd4 fun j => ⟨A.adjugate i j, (hrel i j).symm⟩).trans
      ((gcd4_mul_left (dl * k i) l).trans ⟨u⁻¹, by rw [← hu, mul_assoc, Units.mul_inv, mul_one]⟩).dvd
  have hdvd_dl : k i₀ ∣ dl := by
    obtain ⟨u, hu⟩ := hk_prim (gcd4 k) (gcd4_dvd k)
    exact (dvd_gcd4 hdvd_dl_k).trans
      ((gcd4_mul_left dl k).trans ⟨u⁻¹, by rw [← hu, mul_assoc, Units.mul_inv, mul_one]⟩).dvd
  obtain ⟨c, hc⟩ := hdvd_dl
  have hfac (i j : Fin 4) : A.adjugate i j = c * k i * l j := by
    apply mul_left_cancel₀ hki0; rw [hrel i j, hc]; ring
  have hc0 : c ≠ 0 := fun hz => h0 (by rw [hfac i₀ j₀, hz]; simp)
  have hAk : A *ᵥ k = 0 := by
    funext m; apply mul_left_cancel₀ (mul_ne_zero hc0 hlj0)
    have hm := congrFun (congrFun A.mul_adjugate m) j₀; rw [hdet, zero_smul] at hm
    simpa [Matrix.mul_apply, Matrix.mulVec, dotProduct, hfac, Finset.mul_sum,
      mul_left_comm, mul_comm, mul_assoc] using hm
  have hlA : l ᵥ* A = 0 := by
    funext n; apply mul_left_cancel₀ (mul_ne_zero hc0 hki0)
    have hn := congrFun (congrFun A.adjugate_mul i₀) n; rw [hdet, zero_smul] at hn
    simpa [Matrix.mul_apply, Matrix.vecMul, dotProduct, hfac, Finset.mul_sum,
      mul_left_comm, mul_comm, mul_assoc] using hn
  exact ⟨c, k, l, hc0, hk_prim, hl_prim, hfac, hAk, hlA⟩

private theorem primitive4_ne_zero {R : Type*} [CommRing R] [Nontrivial R]
    {v : Fin 4 → R} (hv : Primitive4 v) : ∃ i : Fin 4, v i ≠ 0 := by
  by_contra h; push Not at h; exact not_isUnit_zero (hv 0 fun i => by simp [h i])

private theorem isWeightedHomogeneous_of_mul {K : Type*} [CommRing K] [IsDomain K]
    {σ : Type*} {w : σ → ℕ} {p q : MvPolynomial σ K} {n : ℕ}
    (hp : p ≠ 0) (hq : q ≠ 0) (hmul : IsWeightedHomogeneous w (p * q) n) :
    ∃ a b : ℕ, a + b = n ∧ IsWeightedHomogeneous w p a ∧ IsWeightedHomogeneous w q b := by
  classical
  have hps : (p.support.image (Finsupp.weight w)).Nonempty := (support_nonempty.mpr hp).image _
  have hqs : (q.support.image (Finsupp.weight w)).Nonempty := (support_nonempty.mpr hq).image _
  set pmax := (p.support.image (Finsupp.weight w)).max' hps
  set pmin := (p.support.image (Finsupp.weight w)).min' hps
  set qmax := (q.support.image (Finsupp.weight w)).max' hqs
  set qmin := (q.support.image (Finsupp.weight w)).min' hqs
  have hcomp_ne (f : MvPolynomial σ K) (k : ℕ) (hk : k ∈ f.support.image (Finsupp.weight w)) :
      weightedHomogeneousComponent w k f ≠ 0 := by
    obtain ⟨d, hd, hdk⟩ := Finset.mem_image.mp hk; intro hz
    have h0 := congrArg (fun r : MvPolynomial σ K => r.coeff d) hz
    simp only [coeff_weightedHomogeneousComponent, hdk, ↓reduceIte, AddMonoidAlgebra.coeff_zero] at h0
    exact mem_support_iff.mp hd h0
  have hextremal (a b : ℕ) (ha : a ∈ p.support.image (Finsupp.weight w))
      (hb : b ∈ q.support.image (Finsupp.weight w))
      (hmono : ∀ d₁ d₂, p.coeff d₁ ≠ 0 → q.coeff d₂ ≠ 0 →
        Finsupp.weight w d₁ + Finsupp.weight w d₂ = a + b →
        Finsupp.weight w d₁ = a ∧ Finsupp.weight w d₂ = b) : a + b = n := by
    have hne : weightedHomogeneousComponent w a p * weightedHomogeneousComponent w b q ≠ 0 :=
      mul_ne_zero (hcomp_ne p a ha) (hcomp_ne q b hb)
    obtain ⟨d, hd⟩ : ∃ d, (weightedHomogeneousComponent w a p *
        weightedHomogeneousComponent w b q).coeff d ≠ 0 := by
      by_contra h; push Not at h; exact hne (MvPolynomial.ext _ _ fun d => by simpa using h d)
    have hwd : Finsupp.weight w d = a + b :=
      ((weightedHomogeneousComponent_isWeightedHomogeneous a p).mul
        (weightedHomogeneousComponent_isWeightedHomogeneous b q)) hd
    have hcoeff : (p * q).coeff d =
        (weightedHomogeneousComponent w a p * weightedHomogeneousComponent w b q).coeff d := by
      rw [coeff_mul, coeff_mul]; refine Finset.sum_congr rfl fun x hx => ?_
      have hxsum : Finsupp.weight w x.1 + Finsupp.weight w x.2 = a + b := by
        rw [← map_add, Finset.mem_antidiagonal.mp hx, hwd]
      simp only [coeff_weightedHomogeneousComponent]
      by_cases hp0 : p.coeff x.1 = 0
      · simp [hp0]
      · by_cases hq0 : q.coeff x.2 = 0
        · simp [hq0]
        · obtain ⟨h1, h2⟩ := hmono x.1 x.2 hp0 hq0 hxsum; simp [h1, h2]
    rw [← hwd]; exact hmul (hcoeff.symm ▸ hd)
  have hmax_eq : pmax + qmax = n := hextremal pmax qmax (Finset.max'_mem _ _) (Finset.max'_mem _ _)
    fun d₁ d₂ h1 h2 hs => by
      have le1 := Finset.le_max' (p.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem (Finsupp.weight w) (mem_support_iff.mpr h1))
      have le2 := Finset.le_max' (q.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem (Finsupp.weight w) (mem_support_iff.mpr h2))
      exact ⟨by omega, by omega⟩
  have hmin_eq : pmin + qmin = n := hextremal pmin qmin (Finset.min'_mem _ _) (Finset.min'_mem _ _)
    fun d₁ d₂ h1 h2 hs => by
      have ge1 := Finset.min'_le (p.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem (Finsupp.weight w) (mem_support_iff.mpr h1))
      have ge2 := Finset.min'_le (q.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem (Finsupp.weight w) (mem_support_iff.mpr h2))
      exact ⟨by omega, by omega⟩
  have hp_le : pmin ≤ pmax := Finset.min'_le _ _ (Finset.max'_mem _ _)
  have hq_le : qmin ≤ qmax := Finset.min'_le _ _ (Finset.max'_mem _ _)
  refine ⟨pmax, qmax, hmax_eq, fun d hd => ?_, fun d hd => ?_⟩
  · have h1 := Finset.min'_le (p.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem (Finsupp.weight w) (mem_support_iff.mpr hd))
    have h2 := Finset.le_max' (p.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem (Finsupp.weight w) (mem_support_iff.mpr hd))
    omega
  · have h1 := Finset.min'_le (q.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem (Finsupp.weight w) (mem_support_iff.mpr hd))
    have h2 := Finset.le_max' (q.support.image (Finsupp.weight w)) _ (Finset.mem_image_of_mem (Finsupp.weight w) (mem_support_iff.mpr hd))
    omega

private theorem isWeightedHomogeneous_zero {K : Type*} [CommSemiring K] {σ : Type*}
    (w : σ → ℕ) (n : ℕ) : IsWeightedHomogeneous w (0 : MvPolynomial σ K) n := fun _ h => by simp at h

private theorem isWeightedHomogeneous_unique {K : Type*} [CommSemiring K] {σ : Type*}
    {w : σ → ℕ} {f : MvPolynomial σ K} {a b : ℕ} (hf : f ≠ 0)
    (ha : IsWeightedHomogeneous w f a) (hb : IsWeightedHomogeneous w f b) : a = b := by
  obtain ⟨d, hd⟩ : ∃ d, f.coeff d ≠ 0 := by
    by_contra h; push Not at h; exact hf (MvPolynomial.ext _ _ fun d => by simpa using h d)
  exact (ha hd).symm.trans (hb hd)

private theorem eq_C_of_pos_weight_zero {K : Type*} [CommSemiring K] {σ : Type*}
    {w : σ → ℕ} (hw : ∀ s, 0 < w s) {f : MvPolynomial σ K} (hf : IsWeightedHomogeneous w f 0) :
    f = C (f.coeff 0) := by
  classical
  refine MvPolynomial.ext _ _ fun d => ?_
  by_cases hd : d = 0
  · subst hd; simp [coeff_C]
  · simp only [coeff_C, Ne.symm hd, ↓reduceIte]; by_contra hnz
    obtain ⟨s, hs⟩ : ∃ s, d s ≠ 0 := by by_contra h; push Not at h; exact hd (Finsupp.ext h)
    have hpos : 0 < Finsupp.weight w d := by
      rw [Finsupp.weight_apply, Finsupp.sum]
      exact Finset.sum_pos' (fun _ _ => Nat.zero_le _)
        ⟨s, Finsupp.mem_support_iff.mpr hs, Nat.mul_pos (Nat.pos_of_ne_zero hs) (hw s)⟩
    have := hf hnz; omega

private theorem isWeightedHomogeneous_adjugate {K : Type*} [CommRing K] {σ : Type*}
    (w : σ → ℕ) (m : ℕ) (A : Matrix (Fin 4) (Fin 4) (MvPolynomial σ K))
    (hA : ∀ i j, IsWeightedHomogeneous w (A i j) m) (i j : Fin 4) :
    IsWeightedHomogeneous w (A.adjugate i j) (3 * m) := by
  classical
  rw [Matrix.adjugate_apply, Matrix.det_apply']
  refine IsWeightedHomogeneous.sum _ _ _ fun π _ => ?_
  suffices h : IsWeightedHomogeneous w (∏ k : Fin 4, A.updateRow j (Pi.single i 1) (π k) k) (3 * m) by
    simpa [map_intCast] using h.C_mul ((Equiv.Perm.sign π : ℤ) : K)
  by_cases hπ : π i = j
  · have hprod : ∏ k : Fin 4, A.updateRow j (Pi.single i 1) (π k) k =
        ∏ k ∈ Finset.univ.erase i, A (π k) k := by
      rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i), hπ, Matrix.updateRow_self,
        Pi.single_eq_same, one_mul]
      refine Finset.prod_congr rfl fun k hk => congrFun (Matrix.updateRow_ne (M := A) (b := Pi.single i 1)
        (fun heq => (Finset.ne_of_mem_erase hk) (π.injective (heq.trans hπ.symm)))) k
    rw [hprod]
    have hgen (s : Finset (Fin 4)) : IsWeightedHomogeneous w (∏ k ∈ s, A (π k) k) (s.card * m) := by
      induction s using Finset.induction_on with
      | empty => simpa using isWeightedHomogeneous_C w (1 : K)
      | insert a s ha ih =>
        rw [Finset.prod_insert ha, Finset.card_insert_of_notMem ha, add_mul, one_mul, add_comm]
        exact (hA _ _).mul ih
    simpa using hgen (Finset.univ.erase i)
  · rw [Finset.prod_eq_zero (Finset.mem_univ (π.symm j)) (by
      simp only [Equiv.apply_symm_apply, Matrix.updateRow_self]
      exact Pi.single_eq_of_ne (fun heq => hπ (by rw [← heq, Equiv.apply_symm_apply])) _)]
    exact isWeightedHomogeneous_zero w (3 * m)

private theorem weighted_degrees_of_factorization {K : Type*} [CommRing K] [IsDomain K]
    {σ : Type*} (w : σ → ℕ) (n : ℕ) (B : Matrix (Fin 4) (Fin 4) (MvPolynomial σ K))
    (hB : ∀ i j, IsWeightedHomogeneous w (B i j) n)
    (c : MvPolynomial σ K) (k l : Fin 4 → MvPolynomial σ K)
    (hc : c ≠ 0) (hk0 : ∃ i, k i ≠ 0) (hl0 : ∃ j, l j ≠ 0) (hfac : ∀ i j, B i j = c * k i * l j) :
    ∃ a b e : ℕ, a + b + e = n ∧ IsWeightedHomogeneous w c e ∧
      (∀ i, IsWeightedHomogeneous w (k i) a) ∧ (∀ j, IsWeightedHomogeneous w (l j) b) := by
  obtain ⟨i₀, hi₀⟩ := hk0; obtain ⟨j₀, hj₀⟩ := hl0
  obtain ⟨e, ab, heab, hce, hkl⟩ := isWeightedHomogeneous_of_mul hc (mul_ne_zero hi₀ hj₀)
    (by simpa [mul_assoc, hfac i₀ j₀] using hB i₀ j₀)
  obtain ⟨a, b, hab, hka, hlb⟩ := isWeightedHomogeneous_of_mul hi₀ hj₀ hkl
  refine ⟨a, b, e, by omega, hce, fun i => ?_, fun j => ?_⟩
  · by_cases hki : k i = 0
    · rw [hki]; exact isWeightedHomogeneous_zero w a
    · obtain ⟨eb', a', heba', heb', ha'⟩ := isWeightedHomogeneous_of_mul (mul_ne_zero hc hj₀) hki
        (by simpa [mul_comm, mul_left_comm, mul_assoc, hfac i j₀] using hB i j₀)
      have := isWeightedHomogeneous_unique (mul_ne_zero hc hj₀) heb' (hce.mul hlb)
      rwa [show a = a' by omega]
  · by_cases hlj : l j = 0
    · rw [hlj]; exact isWeightedHomogeneous_zero w b
    · obtain ⟨ea', b', heab', hea', hb'⟩ := isWeightedHomogeneous_of_mul (mul_ne_zero hc hi₀) hlj
        (by simpa [mul_assoc, hfac i₀ j] using hB i₀ j)
      have := isWeightedHomogeneous_unique (mul_ne_zero hc hi₀) hea' (hce.mul hka)
      rwa [show b = b' by omega]

private theorem isUnit_mvPolynomial_eq_C {K : Type*} [Field K] {σ : Type*}
    {u : MvPolynomial σ K} (hu : IsUnit u) : ∃ α : K, α ≠ 0 ∧ u = C α := by
  obtain ⟨v, huv⟩ := hu.exists_right_inv
  have hu0 : u ≠ 0 := fun hz => by simp [hz] at huv
  have hv0 : v ≠ 0 := fun hz => by simp [hz] at huv
  obtain ⟨a, b, hab, hua, _⟩ := isWeightedHomogeneous_of_mul hu0 hv0
    (by rw [huv]; simpa using isWeightedHomogeneous_C (fun _ : σ => (1 : ℕ)) (1 : K))
  have hC : u = C (u.coeff 0) := eq_C_of_pos_weight_zero (fun _ => Nat.one_pos) (by rwa [show a = 0 by omega] at hua)
  exact ⟨u.coeff 0, fun h0 => hu0 (by rw [hC, h0, map_zero]), hC⟩

private theorem eval2_swap_bideg {K : Type*} [CommRing K] (f : K →+* K)
    {p : MvPolynomial (Fin 4) K} {a b : ℕ}
    (h1 : IsWeightedHomogeneous bidegW1 p a) (h2 : IsWeightedHomogeneous bidegW2 p b) :
    IsWeightedHomogeneous bidegW1 (eval₂Hom (C.comp f) ![X 2, X 3, X 0, X 1] p) b ∧
    IsWeightedHomogeneous bidegW2 (eval₂Hom (C.comp f) ![X 2, X 3, X 0, X 1] p) a := by
  have hpow (w : Fin 4 → ℕ) (i : Fin 4) (k : ℕ) :
      IsWeightedHomogeneous w ((X i : MvPolynomial (Fin 4) K) ^ k) (k * w i) := by
    induction k with
    | zero => simpa using isWeightedHomogeneous_C w (1 : K)
    | succ k ih => rw [pow_succ, add_mul, one_mul]; exact ih.mul (isWeightedHomogeneous_X K w i)
  have hmon (d : Fin 4 →₀ ℕ) (c : K) (h1d : Finsupp.weight bidegW1 d = a)
      (h2d : Finsupp.weight bidegW2 d = b) :
      IsWeightedHomogeneous bidegW1 (eval₂Hom (C.comp f) ![X 2, X 3, X 0, X 1] (monomial d c)) b ∧
      IsWeightedHomogeneous bidegW2 (eval₂Hom (C.comp f) ![X 2, X 3, X 0, X 1] (monomial d c)) a := by
    have hm : monomial d c = C c * ∏ i : Fin 4, X i ^ d i := by
      rw [monomial_eq, Finsupp.prod_fintype _ _ (fun _ => pow_zero _)]
    rw [hm, map_mul, Fin.prod_univ_four]
    simp only [map_mul, map_pow, eval₂Hom_C, eval₂Hom_X', RingHom.comp_apply,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons]
    have hw1 : d 0 + d 1 = a := by simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW1, Fin.sum_univ_four] using h1d
    have hw2 : d 2 + d 3 = b := by simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW2, Fin.sum_univ_four] using h2d
    exact ⟨by simpa [bidegW1, hw2, mul_assoc] using (((hpow bidegW1 2 (d 0)).mul (hpow bidegW1 3 (d 1))).mul
        ((hpow bidegW1 0 (d 2)).mul (hpow bidegW1 1 (d 3)))).C_mul (f c),
      by simpa [bidegW2, hw1, mul_assoc] using (((hpow bidegW2 2 (d 0)).mul (hpow bidegW2 3 (d 1))).mul
        ((hpow bidegW2 0 (d 2)).mul (hpow bidegW2 1 (d 3)))).C_mul (f c)⟩
  rw [p.as_sum, map_sum]
  exact ⟨IsWeightedHomogeneous.sum _ _ _ fun d hd => (hmon d (p.coeff d) (h1 (mem_support_iff.mp hd))
      (h2 (mem_support_iff.mp hd))).1,
    IsWeightedHomogeneous.sum _ _ _ fun d hd => (hmon d (p.coeff d) (h1 (mem_support_iff.mp hd))
      (h2 (mem_support_iff.mp hd))).2⟩

private theorem eq_C_of_bideg00 {K : Type*} [CommSemiring K] {f : MvPolynomial (Fin 4) K}
    (h1 : IsWeightedHomogeneous bidegW1 f 0) (h2 : IsWeightedHomogeneous bidegW2 f 0) :
    f = C (f.coeff 0) :=
  eq_C_of_pos_weight_zero (w := fun _ => 1) (fun _ => Nat.one_pos) fun d hd => by
    have w1 : d 0 + d 1 = 0 := by simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW1, Fin.sum_univ_four] using h1 hd
    have w2 : d 2 + d 3 = 0 := by simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW2, Fin.sum_univ_four] using h2 hd
    simp [Finsupp.weight_apply, Finsupp.sum_fintype, Fin.sum_univ_four]; omega

/-! ### Section 2: Shared Matrix, Coordinate-Change & Linear-Algebra Helpers -/

private theorem det_fin4 (A : Matrix (Fin 4) (Fin 4) ℝ) :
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

private def tensorT (T : Tensor3 ℝ 4 4 4) : Tensor3 ℝ 4 4 4 := fun k => (T k)ᵀ

private theorem leafMatrix_tensorT (T : Tensor3 ℝ 4 4 4) (x : Fin 4 → ℝ) :
    leafMatrix (tensorT T) x = (leafMatrix T x)ᵀ := by
  simp [tensorT, leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]

private def sliceChange (T : Tensor3 ℝ 4 4 4) (S : Matrix (Fin 4) (Fin 4) ℝ) : Tensor3 ℝ 4 4 4 :=
  fun i => leafMatrix T (S *ᵥ Pi.single i 1)

private theorem leafMatrix_sliceChange (T : Tensor3 ℝ 4 4 4) (S : Matrix (Fin 4) (Fin 4) ℝ)
    (u : Fin 4 → ℝ) : leafMatrix (sliceChange T S) u = leafMatrix T (S *ᵥ u) := by
  have hu : u = ∑ i : Fin 4, u i • Pi.single i 1 := by ext j; simp [Finset.sum_apply, Pi.single_apply]
  have h1 : S *ᵥ u = ∑ i : Fin 4, u i • (S *ᵥ Pi.single i 1) := by
    conv_lhs => rw [hu]; simp only [Matrix.mulVec_sum, Matrix.mulVec_smul]
  simp only [h1, sliceChange, leafMatrix, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
    Finset.sum_smul, Finset.smul_sum, mul_smul]
  rw [Finset.sum_comm]

private theorem hasRankLe_of_sliceChange (T : Tensor3 ℝ 4 4 4) (S : Matrix (Fin 4) (Fin 4) ℝ)
    (hS : S.det ≠ 0) {r : ℕ} (h : HasRankLe (sliceChange T S) r) : HasRankLe T r := by
  have hSu : IsUnit S.det := isUnit_iff_ne_zero.mpr hS
  have hback : T = fun k' => ∑ k : Fin 4, (S⁻¹)ᵀ k' k • sliceChange T S k := by
    ext k' i j
    have h1 : leafMatrix (sliceChange T S) (S⁻¹ *ᵥ Pi.single k' 1) = T k' := by
      rw [leafMatrix_sliceChange, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv S hSu,
        Matrix.one_mulVec]; simp [leafMatrix]
    simpa [leafMatrix, Matrix.mulVec_single, Matrix.transpose_apply] using (congrFun (congrFun h1 i) j).symm
  rw [hback]; exact hasRankLe_slice_map (S⁻¹)ᵀ h

private theorem congr_quad {n : ℕ} (A S : Matrix (Fin n) (Fin n) ℝ) (y : Fin n → ℝ) :
    y ⬝ᵥ ((Sᵀ * A * S) *ᵥ y) = (S *ᵥ y) ⬝ᵥ (A *ᵥ (S *ᵥ y)) := by
  rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec,
    Matrix.vecMul_transpose, Matrix.mulVec_mulVec]

private theorem congr_isSymm {n : ℕ} {A : Matrix (Fin n) (Fin n) ℝ}
    (hA : A.IsSymm) (S : Matrix (Fin n) (Fin n) ℝ) : (Sᵀ * A * S).IsSymm := by
  change (Sᵀ * A * S)ᵀ = Sᵀ * A * S; simp [Matrix.transpose_mul, hA.eq, Matrix.mul_assoc]

private theorem congr_ne_zero {A S : Matrix (Fin 4) (Fin 4) ℝ} (hA : A ≠ 0) (hS : S.det ≠ 0) :
    Sᵀ * A * S ≠ 0 := fun h0 => hA <| by
  have hSu := isUnit_iff_ne_zero.mpr hS
  have heq : S⁻¹ᵀ * (Sᵀ * A * S) * S⁻¹ = A := by
    calc S⁻¹ᵀ * (Sᵀ * A * S) * S⁻¹ = (S⁻¹ᵀ * Sᵀ) * A * (S * S⁻¹) := by simp [Matrix.mul_assoc]
      _ = (S * S⁻¹)ᵀ * A * (S * S⁻¹) := by rw [← Matrix.transpose_mul]
      _ = A := by rw [Matrix.mul_nonsing_inv S hSu]; simp
  rw [h0, Matrix.mul_zero, Matrix.zero_mul] at heq; exact heq.symm

private theorem symm_eq_zero_of_quad_zero {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (hA : A.IsSymm)
    (h : ∀ x, x ⬝ᵥ (A *ᵥ x) = 0) : A = 0 := by
  have hbil (x y : Fin n → ℝ) : x ⬝ᵥ (A *ᵥ y) = 0 := by
    have hxy := h (x + y)
    have hAs : y ⬝ᵥ (A *ᵥ x) = x ⬝ᵥ (A *ᵥ y) := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hA.eq, dotProduct_comm]
    simp only [Matrix.mulVec_add, dotProduct_add, add_dotProduct, h x, h y, hAs] at hxy; linarith
  ext i j; simpa [Matrix.mulVec_single, dotProduct_single] using hbil (Pi.single i 1) (Pi.single j 1)

private theorem psd_mulVec_eq_zero_of_dot_eq_zero (H : Matrix (Fin 4) (Fin 4) ℝ)
    (hH : H.IsSymm) (hpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) {x : Fin 4 → ℝ}
    (hx : x ⬝ᵥ (H *ᵥ x) = 0) : H *ᵥ x = 0 := by
  have hdot (y : Fin 4 → ℝ) : y ⬝ᵥ (H *ᵥ x) = 0 := by
    set a := y ⬝ᵥ (H *ᵥ x); set b := y ⬝ᵥ (H *ᵥ y); have hb : 0 ≤ b := hpsd y
    have hxy : x ⬝ᵥ (H *ᵥ y) = a := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hH.eq, dotProduct_comm]
    have hlin (t : ℝ) : 0 ≤ 2 * a * t + b * t ^ 2 := by
      have h0 := hpsd (x + t • y)
      simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
        dotProduct_smul, smul_dotProduct, smul_eq_mul, hx, hxy] at h0; linarith
    by_contra ha
    have hmul := mul_nonneg (sq_nonneg (b + 1)) (hlin (-a / (b + 1)))
    have hsimp : (b + 1) ^ 2 * (2 * a * (-a / (b + 1)) + b * (-a / (b + 1)) ^ 2) =
        -(a ^ 2 * (b + 2)) := by field_simp [ne_of_gt (show 0 < b + 1 by linarith)]; ring
    rw [hsimp] at hmul; nlinarith [sq_pos_of_ne_zero ha]
  ext i; simpa [dotProduct_single] using hdot (Pi.single i 1)

private theorem rank_le_two_of_adjugate_eq_zero (K : Matrix (Fin 4) (Fin 4) ℝ)
    (h : K.adjugate = 0) : K.rank ≤ 2 := by
  have hle : K.rank ≤ 4 := by simpa using K.rank_le_card_height
  have hker (k : ℕ) (hk : K.rank = k) : Module.finrank ℝ (LinearMap.ker K.mulVecLin) = 4 - k := by
    have he := K.mulVecLin.finrank_range_add_finrank_ker
    change K.rank + _ = _ at he; simp only [hk, Module.finrank_pi, Fintype.card_fin] at he; omega
  have hne4 : K.rank ≠ 4 := fun h4 => by
    have hm := K.mul_adjugate; rw [h, Matrix.mul_zero] at hm
    obtain ⟨v, hv, hKv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr
      (show K.det = 0 by simpa using (congrFun (congrFun hm 0) 0).symm)
    have hbot : LinearMap.ker K.mulVecLin = ⊥ := Submodule.finrank_eq_zero.mp (by rw [hker 4 h4])
    have hvmem : v ∈ LinearMap.ker K.mulVecLin := hKv
    rw [hbot, Submodule.mem_bot] at hvmem; exact hv hvmem
  have hne3 : K.rank ≠ 3 := fun h3 => by
    let br : Module.Basis (Fin 1) ℝ (LinearMap.ker K.mulVecLin) :=
      (Module.finBasis ℝ _).reindex (finCongr (hker 3 h3))
    obtain ⟨j, hj⟩ : ∃ j, (br 0).val j ≠ 0 := Function.ne_iff.mp fun hz => br.ne_zero 0 (Subtype.ext hz)
    have hkerT : Module.finrank ℝ (LinearMap.ker Kᵀ.mulVecLin) = 1 := by
      have he := Kᵀ.mulVecLin.finrank_range_add_finrank_ker
      change Kᵀ.rank + _ = _ at he; rw [Matrix.rank_transpose, h3] at he
      simp only [Module.finrank_pi, Fintype.card_fin] at he; omega
    let bl : Module.Basis (Fin 1) ℝ (LinearMap.ker Kᵀ.mulVecLin) :=
      (Module.finBasis ℝ _).reindex (finCongr hkerT)
    obtain ⟨i, hi⟩ : ∃ i, (bl 0).val i ≠ 0 := Function.ne_iff.mp fun hz => bl.ne_zero 0 (Subtype.ext hz)
    let B := K.updateRow i (Pi.single j 1)
    obtain ⟨u, hu_ne, hBu⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr
      (show B.det = 0 by rw [(Matrix.adjugate_apply K j i).symm, h]; rfl)
    have hKu_ne (a : Fin 4) (ha : a ≠ i) : (K *ᵥ u) a = 0 := by
      simpa [B, Matrix.mulVec, Matrix.updateRow_ne ha] using congrFun hBu a
    have hlKu : (bl 0).val ⬝ᵥ (K *ᵥ u) = 0 := by
      have hlK : (bl 0).val ᵥ* K = 0 := by rw [← Matrix.mulVec_transpose]; exact (bl 0).property
      rw [Matrix.dotProduct_mulVec, hlK, zero_dotProduct]
    have hKu : K *ᵥ u = 0 := by
      ext a; by_cases ha : a = i
      · subst ha; have hsum : (bl 0).val ⬝ᵥ (K *ᵥ u) = (bl 0).val a * (K *ᵥ u) a := by
          rw [dotProduct, Finset.sum_eq_single a]
          · intro b _ hb; simp [hKu_ne b hb]
          · intro h'; exact absurd (Finset.mem_univ a) h'
        rw [hsum] at hlKu; exact (mul_eq_zero.mp hlKu).resolve_left hi
      · exact hKu_ne a ha
    have hu_eq : u = br.repr ⟨u, hKu⟩ 0 • (br 0).val := by
      simpa using (congrArg Subtype.val (br.sum_repr ⟨u, hKu⟩)).symm
    have huj : u j = 0 := by
      simpa [B, Matrix.mulVec, Matrix.updateRow_self, dotProduct_single] using congrFun hBu i
    rw [hu_eq, Pi.smul_apply, smul_eq_mul] at huj
    have hrep0 : br.repr ⟨u, hKu⟩ 0 = 0 := (mul_eq_zero.mp huj).resolve_right hj
    exact hu_ne (by rw [hu_eq, hrep0, zero_smul])
  omega

private theorem leafMatrix_poly_eval_real {σ : Type*}
    (T : Tensor3 ℝ 4 4 4) (ψ : Fin 4 → MvPolynomial σ ℝ) (x : σ → ℝ) :
    (MvPolynomial.eval x).mapMatrix (∑ i : Fin 4, ψ i • (T i).map C) =
      leafMatrix T (fun i => MvPolynomial.eval x (ψ i)) := by
  ext a b
  simp only [leafMatrix, RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.sum_apply,
    Matrix.smul_apply, smul_eq_mul, map_sum, map_mul, eval_C]

private theorem leafMatrix_poly_eval {K : Type*} [CommRing K] {σ : Type*}
    (f : ℝ →+* K) (T : Tensor3 ℝ 4 4 4) (ψ : Fin 4 → MvPolynomial σ K) (x : σ → K) :
    (MvPolynomial.eval x).mapMatrix (∑ i : Fin 4, ψ i • (T i).map ((C (σ := σ)).comp f)) =
      ∑ i : Fin 4, MvPolynomial.eval x (ψ i) • (T i).map f := by
  ext a b
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.sum_apply, Matrix.smul_apply,
    smul_eq_mul, map_sum, map_mul, RingHom.comp_apply, eval_C]

private theorem leafMatrix_det_poly_zero_of_quad_zero {K : Type*} [CommRing K] {σ : Type*}
    (f : ℝ →+* K) (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x : Fin 4 → ℝ, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (ψ : Fin 4 → MvPolynomial σ K)
    (hq : ∑ a : Fin 4, ∑ b : Fin 4, C (f (Q a b)) * ψ a * ψ b = 0) :
    (∑ i : Fin 4, ψ i • (T i).map ((C (σ := σ)).comp f)).det = 0 := by
  let P_det : MvPolynomial (Fin 4) ℝ :=
    (∑ i : Fin 4, (X i : MvPolynomial (Fin 4) ℝ) • (T i).map (C (σ := Fin 4))).det -
    (∑ a : Fin 4, ∑ b : Fin 4, C (Q a b) * X a * X b) *
    (∑ a : Fin 4, ∑ b : Fin 4, C (H a b) * X a * X b)
  have hP0 : P_det = 0 := MvPolynomial.funext fun x => by
    have hev : (MvPolynomial.eval x).mapMatrix
        (∑ i : Fin 4, (X i : MvPolynomial (Fin 4) ℝ) • (T i).map (C (σ := Fin 4))) = leafMatrix T x := by
      ext a b
      simp only [leafMatrix, RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.sum_apply,
        Matrix.smul_apply, smul_eq_mul, map_sum, map_mul, eval_X, eval_C]
    simp only [P_det, map_sub, map_mul, RingHom.map_det, hev, hdet x, map_sum, eval_C, eval_X,
      map_zero, sub_eq_zero]
    congr 1 <;> simp [dotProduct, Matrix.mulVec, Finset.mul_sum, mul_left_comm, mul_comm]
  let Φ : MvPolynomial (Fin 4) ℝ →+* MvPolynomial σ K := MvPolynomial.eval₂Hom ((C (σ := σ)).comp f) ψ
  have hΦ0 := congrArg Φ hP0
  have hmap : Φ.mapMatrix (∑ i : Fin 4, (X i : MvPolynomial (Fin 4) ℝ) • (T i).map (C (σ := Fin 4))) =
      ∑ i : Fin 4, ψ i • (T i).map ((C (σ := σ)).comp f) := by
    ext a b
    simp only [Φ, RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.sum_apply, Matrix.smul_apply,
      smul_eq_mul, map_sum, map_mul, eval₂Hom_C, eval₂Hom_X', RingHom.comp_apply]
  simp only [P_det, map_sub, map_mul, RingHom.map_det, hmap, map_sum,
    eval₂Hom_C, eval₂Hom_X', RingHom.comp_apply, map_zero, Φ] at hΦ0
  rw [hq, zero_mul, sub_zero] at hΦ0; exact hΦ0

private theorem adjugate_ne_zero_of_smooth_quad_nonzero_psd
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ) (p : Fin 4 → ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (hQp : p ⬝ᵥ (Q *ᵥ p) = 0) (hQp_smooth : Q *ᵥ p ≠ 0)
    (hHp : p ⬝ᵥ (H *ᵥ p) ≠ 0) : (leafMatrix T p).adjugate ≠ 0 := by
  intro hadj0
  obtain ⟨j, hj⟩ : ∃ j, (Q *ᵥ p) j ≠ 0 := Function.ne_iff.mp hQp_smooth
  let z : Fin 4 → ℝ := Pi.single j 1
  have hzp : z ⬝ᵥ (Q *ᵥ p) ≠ 0 := by simpa [z, dotProduct_single] using hj
  have hdiff0 : leafDetDifferential (leafMatrix T p) (leafMatrix T z) = 0 := by
    unfold leafDetDifferential; simp_rw [← Matrix.cramer_apply, Matrix.cramer_eq_adjugate_mulVec, hadj0]; simp
  have hd1 : HasDerivAt (fun t : ℝ => (leafMatrix T (p + t • z)).det) 0 0 := by
    have hlin (t : ℝ) : leafMatrix T (p + t • z) = leafMatrix T p + t • leafMatrix T z := by
      simp only [leafMatrix, Pi.add_apply, Pi.smul_apply, smul_eq_mul, add_smul, mul_smul,
        Finset.sum_add_distrib, Finset.smul_sum]
    simpa only [hlin, hdiff0] using leaf_hasDerivAt_det (leafMatrix T p) (leafMatrix T z)
  have hsym : p ⬝ᵥ (Q *ᵥ z) = z ⬝ᵥ (Q *ᵥ p) := by
    rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hQ.eq, dotProduct_comm]
  have hq_exp (t : ℝ) : (p + t • z) ⬝ᵥ (Q *ᵥ (p + t • z)) =
      2 * (z ⬝ᵥ (Q *ᵥ p)) * t + (z ⬝ᵥ (Q *ᵥ z)) * t ^ 2 := by
    simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
      dotProduct_smul, smul_dotProduct, smul_eq_mul, hQp, hsym]; ring
  have hh_exp (t : ℝ) : (p + t • z) ⬝ᵥ (H *ᵥ (p + t • z)) =
      p ⬝ᵥ (H *ᵥ p) + (p ⬝ᵥ (H *ᵥ z) + z ⬝ᵥ (H *ᵥ p)) * t + (z ⬝ᵥ (H *ᵥ z)) * t ^ 2 := by
    simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
      dotProduct_smul, smul_dotProduct, smul_eq_mul]; ring
  have hd_q : HasDerivAt (fun t : ℝ => (p + t • z) ⬝ᵥ (Q *ᵥ (p + t • z))) (2 * (z ⬝ᵥ (Q *ᵥ p))) 0 := by
    simp_rw [hq_exp]
    simpa using ((hasDerivAt_id (0 : ℝ)).const_mul (2 * (z ⬝ᵥ (Q *ᵥ p)))).fun_add
      ((hasDerivAt_pow 2 (0 : ℝ)).const_mul (z ⬝ᵥ (Q *ᵥ z)))
  have hd_h : HasDerivAt (fun t : ℝ => (p + t • z) ⬝ᵥ (H *ᵥ (p + t • z)))
      (p ⬝ᵥ (H *ᵥ z) + z ⬝ᵥ (H *ᵥ p)) 0 := by
    simp_rw [hh_exp]
    simpa using (((hasDerivAt_id (0 : ℝ)).const_mul (p ⬝ᵥ (H *ᵥ z) + z ⬝ᵥ (H *ᵥ p))).const_add
      (p ⬝ᵥ (H *ᵥ p))).fun_add ((hasDerivAt_pow 2 (0 : ℝ)).const_mul (z ⬝ᵥ (H *ᵥ z)))
  have hd2 : HasDerivAt (fun t : ℝ => (leafMatrix T (p + t • z)).det)
      (2 * (z ⬝ᵥ (Q *ᵥ p)) * (p ⬝ᵥ (H *ᵥ p))) 0 := by
    simp_rw [hdet]; simpa [hQp] using hd_q.fun_mul hd_h
  exact mul_ne_zero (mul_ne_zero two_ne_zero hzp) hHp (hd1.unique hd2).symm

private theorem exists_psd_nonzero_on_basis (H : Matrix (Fin 4) (Fin 4) ℝ)
    (hH : H.IsSymm) (hpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hH0 : H ≠ 0)
    (P : Matrix (Fin 4) (Fin 4) ℝ) (hPdet : P.det ≠ 0) :
    ∃ r : Fin 4, (Pᵀ *ᵥ Pi.single r 1) ⬝ᵥ (H *ᵥ (Pᵀ *ᵥ Pi.single r 1)) ≠ 0 := by
  by_contra hall; push Not at hall
  have hHP : H * Pᵀ = 0 := by
    ext i r
    have hr := congrFun (psd_mulVec_eq_zero_of_dot_eq_zero H hH hpsd (hall r)) i
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.mulVec, dotProduct,
      Pi.zero_apply, Matrix.zero_apply] at hr ⊢
    simpa [Pi.single_apply, Finset.sum_ite_eq'] using hr
  have hPtu : IsUnit Pᵀ.det := isUnit_iff_ne_zero.mpr (by rw [Matrix.det_transpose]; exact hPdet)
  exact hH0 (by calc H = H * (Pᵀ * Pᵀ⁻¹) := by rw [Matrix.mul_nonsing_inv _ hPtu, Matrix.mul_one]
    _ = (H * Pᵀ) * Pᵀ⁻¹ := (Matrix.mul_assoc _ _ _).symm
    _ = 0 := by rw [hHP, Matrix.zero_mul])

private theorem quad_product_ne_zero_exists (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hQ : Q.IsSymm) (hQ0 : Q ≠ 0) (hH : H.IsSymm) (hH0 : H ≠ 0) :
    ∃ x : Fin 4 → ℝ, (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)) ≠ 0 := by
  by_contra hall; push Not at hall
  obtain ⟨u, hu⟩ : ∃ u, u ⬝ᵥ (Q *ᵥ u) ≠ 0 := by
    by_contra h; push Not at h; exact hQ0 (symm_eq_zero_of_quad_zero Q hQ h)
  obtain ⟨v, hv⟩ : ∃ v, v ⬝ᵥ (H *ᵥ v) ≠ 0 := by
    by_contra h; push Not at h; exact hH0 (symm_eq_zero_of_quad_zero H hH h)
  have hq_exp (M : Matrix (Fin 4) (Fin 4) ℝ) (hM : M.IsSymm) (t : ℝ) :
      (u + t • v) ⬝ᵥ (M *ᵥ (u + t • v)) =
        u ⬝ᵥ (M *ᵥ u) + 2 * (u ⬝ᵥ (M *ᵥ v)) * t + (v ⬝ᵥ (M *ᵥ v)) * t ^ 2 := by
    have hs : v ⬝ᵥ (M *ᵥ u) = u ⬝ᵥ (M *ᵥ v) := by
      rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose, hM.eq, dotProduct_comm]
    simp only [Matrix.mulVec_add, Matrix.mulVec_smul, dotProduct_add, add_dotProduct,
      dotProduct_smul, smul_dotProduct, smul_eq_mul, hs]; ring
  let qP : Polynomial ℝ :=
    Polynomial.C (u ⬝ᵥ (Q *ᵥ u)) + Polynomial.C (2 * (u ⬝ᵥ (Q *ᵥ v))) * Polynomial.X +
    Polynomial.C (v ⬝ᵥ (Q *ᵥ v)) * Polynomial.X ^ 2
  let hP : Polynomial ℝ :=
    Polynomial.C (u ⬝ᵥ (H *ᵥ u)) + Polynomial.C (2 * (u ⬝ᵥ (H *ᵥ v))) * Polynomial.X +
    Polynomial.C (v ⬝ᵥ (H *ᵥ v)) * Polynomial.X ^ 2
  have hqP0 : qP ≠ 0 := fun hz => hu (by simpa [qP] using congrArg (Polynomial.eval 0) hz)
  have hhP0 : hP ≠ 0 := fun hz => hv (by
    have hc := congrArg (fun f : Polynomial ℝ => f.coeff 2) hz
    simpa [hP, Polynomial.coeff_X] using hc)
  have hmul0 : qP * hP = 0 := Polynomial.funext fun t => by
    simp only [Polynomial.eval_mul, Polynomial.eval_zero]
    have h1 : Polynomial.eval t qP = (u + t • v) ⬝ᵥ (Q *ᵥ (u + t • v)) := by rw [hq_exp Q hQ]; simp [qP]
    have h2 : Polynomial.eval t hP = (u + t • v) ⬝ᵥ (H *ᵥ (u + t • v)) := by rw [hq_exp H hH]; simp [hP]
    rw [h1, h2]; exact hall (u + t • v)
  exact mul_ne_zero hqP0 hhP0 hmul0

private theorem not_const_kernel_on_basis (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (hQ0 : Q ≠ 0) (hH : H.IsSymm) (hH0 : H ≠ 0)
    (P : Matrix (Fin 4) (Fin 4) ℝ) (hPdet : P.det ≠ 0) (v : Fin 4 → ℝ) (hv : v ≠ 0)
    (hker : ∀ r : Fin 4, leafMatrix T (Pᵀ *ᵥ Pi.single r 1) *ᵥ v = 0) : False := by
  obtain ⟨x, hx⟩ := quad_product_ne_zero_exists Q H hQ hQ0 hH hH0
  have hPu : IsUnit Pᵀ.det := isUnit_iff_ne_zero.mpr (by rw [Matrix.det_transpose]; exact hPdet)
  have hxu : Pᵀ *ᵥ (Pᵀ⁻¹ *ᵥ x) = x := by
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ hPu, Matrix.one_mulVec]
  have hMxv : leafMatrix T x *ᵥ v = 0 := by
    rw [← hxu, ← leafMatrix_sliceChange]
    simp only [leafMatrix, Matrix.sum_mulVec, Matrix.smul_mulVec]
    exact Finset.sum_eq_zero fun r _ => by rw [sliceChange, hker r, smul_zero]
  exact hx (by rw [← hdet x]; exact Matrix.exists_mulVec_eq_zero_iff.mp ⟨v, hv, hMxv⟩)

private theorem tau_ne_zero_of_linear_cokernel (T : Tensor3 ℝ 4 4 4)
    (Λ Q H : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (hQ0 : Q ≠ 0) (hH : H.IsSymm) (hH0 : H ≠ 0)
    (hΛ : Λ ≠ 0) (hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) : τ ≠ 0 := by
  intro hτ0
  obtain ⟨x, hx⟩ := quad_product_ne_zero_exists Q H hQ hQ0 hH hH0
  obtain ⟨i, j, hij⟩ : ∃ i j, Λ i j ≠ 0 := by by_contra h; push Not at h; exact hΛ (Matrix.ext h)
  let v : Fin 4 → ℝ := Pi.single j 1
  have hΛvi : (Λ *ᵥ v) i ≠ 0 := by simpa [v, Matrix.mulVec_single] using hij
  let f : Polynomial ℝ :=
    (∑ a : Fin 4, (Polynomial.C (x a) + Polynomial.C (v a) * Polynomial.X) • (T a).map Polynomial.C).det
  have hf_eval (t : ℝ) : Polynomial.eval t f = (leafMatrix T (x + t • v)).det := by
    have hmap : (Polynomial.evalRingHom t).mapMatrix
        (∑ a : Fin 4, (Polynomial.C (x a) + Polynomial.C (v a) * Polynomial.X) • (T a).map Polynomial.C) =
        leafMatrix T (x + t • v) := by
      ext r c
      simp only [leafMatrix, RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.sum_apply,
        Matrix.smul_apply, smul_eq_mul, map_sum, Polynomial.coe_evalRingHom,
        Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X,
        Pi.add_apply, Pi.smul_apply]
      refine Finset.sum_congr rfl fun a _ => by ring
    rw [← hmap, ← RingHom.map_det]; rfl
  have hf0 : f = 0 := by
    by_contra hfne
    let S : Finset ℝ := f.roots.toFinset ∪ {-((Λ *ᵥ x) i / (Λ *ᵥ v) i)}
    obtain ⟨t, ht⟩ := Set.Infinite.nonempty (Set.infinite_univ.sdiff (Finset.finite_toSet S))
    have ht_not_root : Polynomial.eval t f ≠ 0 := fun h0 =>
      ht.2 (Finset.mem_coe.mpr (Finset.mem_union_left _ (Multiset.mem_toFinset.mpr
        ((Polynomial.mem_roots hfne).mpr h0))))
    have ht_ne : t ≠ -((Λ *ᵥ x) i / (Λ *ᵥ v) i) := fun h0 =>
      ht.2 (Finset.mem_coe.mpr (Finset.mem_union_right _ (by simp [h0])))
    have hΛxt_ne : Λ *ᵥ (x + t • v) ≠ 0 := fun h0 => ht_ne <| by
      have hi := congrFun h0 i
      simp only [Matrix.mulVec_add, Matrix.mulVec_smul, Pi.add_apply, Pi.smul_apply,
        smul_eq_mul, Pi.zero_apply] at hi
      field_simp [hΛvi]; linarith
    have hc := hcok (x + t • v); rw [hτ0, smul_zero] at hc
    have hdet0 : (leafMatrix T (x + t • v)).det = 0 := by
      rw [← Matrix.det_transpose]
      exact Matrix.exists_mulVec_eq_zero_iff.mp ⟨Λ *ᵥ (x + t • v), hΛxt_ne, by
        rw [Matrix.mulVec_transpose]; exact hc⟩
    exact ht_not_root (by rw [hf_eval t, hdet0])
  have h0 := hf_eval 0; rw [hf0] at h0; simp only [Polynomial.eval_zero, zero_smul, add_zero, hdet x] at h0
  exact hx h0.symm

private theorem totIso_finrank_le_two_of_diag_pos2 (Q P : Matrix (Fin 4) (Fin 4) ℝ) (d₂ d₃ : ℝ)
    (hPdet : P.det ≠ 0) (hPQ : Pᵀ * Q * P = Matrix.diagonal (![1, 1, d₂, d₃] : Fin 4 → ℝ))
    (W : Submodule ℝ (Fin 4 → ℝ)) (hiso : ∀ x ∈ W, x ⬝ᵥ (Q *ᵥ x) = 0) :
    Module.finrank ℝ W ≤ 2 := by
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
  have hq0 : y ⬝ᵥ (Matrix.diagonal (![1, 1, d₂, d₃] : Fin 4 → ℝ) *ᵥ y) = 0 := by
    rw [← hPQ, congr_quad Q P y, hPy]
    exact hiso w (Submodule.sum_mem W fun i _ => W.smul_mem _ (v i).property)
  have hq0' : y 0 * y 0 + y 1 * y 1 = 0 := by
    simp only [Matrix.mulVec_diagonal, dotProduct, Fin.sum_univ_four, hy2, hy3,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons] at hq0
    linarith
  have hy0 : y 0 = 0 := by nlinarith [sq_nonneg (y 0), sq_nonneg (y 1)]
  have hy1 : y 1 = 0 := by nlinarith [sq_nonneg (y 0), sq_nonneg (y 1)]
  have hyz : y = 0 := funext fun i => by fin_cases i <;> [exact hy0; exact hy1; exact hy2; exact hy3]
  exact hw_ne (by rw [← hPy, hyz, Matrix.mulVec_zero])

private theorem rank_ge_two_of_cokernel_diag_pos2 (T : Tensor3 ℝ 4 4 4)
    (Λ Q P : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ) (d₂ d₃ : ℝ)
    (hPdet : P.det ≠ 0) (hPQ : Pᵀ * Q * P = Matrix.diagonal (![1, 1, d₂, d₃] : Fin 4 → ℝ))
    (hτ : τ ≠ 0) (hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) : 2 ≤ Λ.rank := by
  have hker := totIso_finrank_le_two_of_diag_pos2 Q P d₂ d₃ hPdet hPQ (LinearMap.ker Λ.mulVecLin)
    fun x hx => leaf_cokernel_kernel_isotropic T Λ τ hτ (fun z => z ⬝ᵥ (Q *ᵥ z)) hcok x hx
  have he := Λ.mulVecLin.finrank_range_add_finrank_ker
  change Λ.rank + _ = _ at he; simp only [Module.finrank_pi, Fintype.card_fin] at he; omega

private def quadOfCokernelCol (T : Tensor3 ℝ 4 4 4) (Λ : Matrix (Fin 4) (Fin 4) ℝ) (j : Fin 4) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.of fun a b => (((Λ *ᵥ Pi.single a 1) ᵥ* T b) j + ((Λ *ᵥ Pi.single b 1) ᵥ* T a) j) / 2

private theorem quadOfCokernelCol_isSymm (T : Tensor3 ℝ 4 4 4) (Λ : Matrix (Fin 4) (Fin 4) ℝ)
    (j : Fin 4) : (quadOfCokernelCol T Λ j).IsSymm := by ext a b; simp [quadOfCokernelCol, add_comm]

private theorem quadOfCokernelCol_eval (T : Tensor3 ℝ 4 4 4) (Λ : Matrix (Fin 4) (Fin 4) ℝ)
    (j : Fin 4) (x : Fin 4 → ℝ) :
    x ⬝ᵥ (quadOfCokernelCol T Λ j *ᵥ x) = ((Λ *ᵥ x) ᵥ* leafMatrix T x) j := by
  simp only [dotProduct, Matrix.mulVec, Matrix.vecMul, quadOfCokernelCol, Matrix.of_apply,
    leafMatrix, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, Pi.single_apply, Fin.sum_univ_four]
  simp only [Fin.isValue, ↓reduceIte, Fin.reduceEq, mul_one, mul_zero, add_zero, zero_add]
  ring

private def rowSignFlip (T : Tensor3 ℝ 4 4 4) : Tensor3 ℝ 4 4 4 :=
  fun i => Matrix.diagonal ![-1, 1, 1, 1] * T i

private theorem leafMatrix_rowSignFlip (T : Tensor3 ℝ 4 4 4) (u : Fin 4 → ℝ) :
    leafMatrix (rowSignFlip T) u = Matrix.diagonal ![-1, 1, 1, 1] * leafMatrix T u := by
  simp [rowSignFlip, leafMatrix, Finset.mul_sum]

private theorem transfer_cokernel_from_sliceChange
    (T : Tensor3 ℝ 4 4 4) (Q S Λ' : Matrix (Fin 4) (Fin 4) ℝ) (τ' : Fin 4 → ℝ) (ε : ℝ)
    (hS : S.det ≠ 0) (hε : ε ≠ 0) (hτ' : τ' ≠ 0) (qStd : (Fin 4 → ℝ) → ℝ)
    (hQstd : ∀ u, (S *ᵥ u) ⬝ᵥ (Q *ᵥ (S *ᵥ u)) = ε * qStd u)
    (hcok : ∀ u, (Λ' *ᵥ u) ᵥ* leafMatrix (sliceChange T S) u = qStd u • τ') :
    ∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ := by
  have hSu : IsUnit S.det := isUnit_iff_ne_zero.mpr hS
  refine ⟨Λ' * S⁻¹, ε⁻¹ • τ', fun hz => hτ' (by simpa [inv_ne_zero hε] using hz), fun x => ?_⟩
  have h1 := hcok (S⁻¹ *ᵥ x)
  have hSx : S *ᵥ (S⁻¹ *ᵥ x) = x := by
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv S hSu, Matrix.one_mulVec]
  rw [leafMatrix_sliceChange, hSx, Matrix.mulVec_mulVec] at h1
  have hq := hQstd (S⁻¹ *ᵥ x); rw [hSx] at hq
  rw [h1, hq, smul_smul, mul_comm, ← mul_assoc, inv_mul_cancel₀ hε, one_mul]

private theorem transfer_cokernel_negSign
    (T : Tensor3 ℝ 4 4 4) (Q S : Matrix (Fin 4) (Fin 4) ℝ) (qStd : (Fin 4 → ℝ) → ℝ)
    (hS : S.det ≠ 0) (hQstd : ∀ u, (S *ᵥ u) ⬝ᵥ (Q *ᵥ (S *ᵥ u)) = -(qStd u))
    (hstd :
      (∃ (Λ' : Matrix (Fin 4) (Fin 4) ℝ) (τ' : Fin 4 → ℝ),
        τ' ≠ 0 ∧ ∀ u, (Λ' *ᵥ u) ᵥ* leafMatrix (rowSignFlip (sliceChange T S)) u = qStd u • τ') ∨
      (∃ (Λ' : Matrix (Fin 4) (Fin 4) ℝ) (τ' : Fin 4 → ℝ),
        τ' ≠ 0 ∧ ∀ u, (Λ' *ᵥ u) ᵥ* leafMatrix (tensorT (rowSignFlip (sliceChange T S))) u = qStd u • τ')) :
    (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) ∨
    (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix (tensorT T) x = (x ⬝ᵥ (Q *ᵥ x)) • τ) := by
  let D : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal ![-1, 1, 1, 1]
  have hDD : D * D = 1 := by ext i j; fin_cases i <;> fin_cases j <;> simp [D, Matrix.mul_apply, Fin.sum_univ_four]
  have hDT : Dᵀ = D := Matrix.diagonal_transpose _
  have hQneg (u : Fin 4 → ℝ) : (S *ᵥ u) ⬝ᵥ (Q *ᵥ (S *ᵥ u)) = (-1 : ℝ) * qStd u := by rw [hQstd u]; ring
  rcases hstd with ⟨Λ', τ', hτ', hcok⟩ | ⟨Λ', τ', hτ', hcok⟩
  · left
    refine transfer_cokernel_from_sliceChange T Q S (D * Λ') τ' (-1) hS (by norm_num) hτ' qStd hQneg fun u => ?_
    have h1 := hcok u; rw [leafMatrix_rowSignFlip, ← Matrix.vecMul_vecMul] at h1
    have hDL : (Λ' *ᵥ u) ᵥ* D = (D * Λ') *ᵥ u := by rw [← Matrix.mulVec_transpose, hDT, Matrix.mulVec_mulVec]
    change ((Λ' *ᵥ u) ᵥ* D) ᵥ* leafMatrix (sliceChange T S) u = qStd u • τ' at h1
    rwa [hDL] at h1
  · right
    have hUT_sc (u : Fin 4 → ℝ) : leafMatrix (sliceChange (tensorT T) S) u = (leafMatrix (sliceChange T S) u)ᵀ := by
      rw [leafMatrix_sliceChange, leafMatrix_sliceChange, leafMatrix_tensorT]
    have hτD : τ' ᵥ* D ≠ 0 := fun hz => hτ' <| by
      have h1 := congrArg (· ᵥ* D) hz; rwa [Matrix.vecMul_vecMul, hDD, Matrix.vecMul_one, Matrix.zero_vecMul] at h1
    refine transfer_cokernel_from_sliceChange (tensorT T) Q S Λ' (τ' ᵥ* D) (-1) hS (by norm_num) hτD qStd hQneg fun u => ?_
    have h1 := congrArg (· ᵥ* D) (hcok u)
    rw [leafMatrix_tensorT, leafMatrix_rowSignFlip, Matrix.transpose_mul, hDT,
      ← Matrix.vecMul_vecMul, Matrix.vecMul_vecMul _ D D, hDD, Matrix.vecMul_one,
      Matrix.smul_vecMul, ← hUT_sc] at h1
    exact h1

/-! ### Section 3: Signature `(3, 1)` Complex Parametrization & Unconditional R1 `rank Φ = 3` Closure -/

private def param31 : Fin 4 → MvPolynomial (Fin 4) ℂ :=
  ![X 0 * X 2,
    C ((2 : ℂ)⁻¹) * (X 0 * X 3 + X 1 * X 2),
    C ((2 * Complex.I)⁻¹) * (X 0 * X 3 - X 1 * X 2),
    X 1 * X 3]

private def Q31Std : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, 0, (2 : ℝ)⁻¹; 0, -1, 0, 0; 0, 0, -1, 0; (2 : ℝ)⁻¹, 0, 0, 0]

private theorem Q31Std_eval (x : Fin 4 → ℝ) : x ⬝ᵥ (Q31Std *ᵥ x) = x 0 * x 3 - x 1 ^ 2 - x 2 ^ 2 := by
  simp [Q31Std, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring

private theorem param31_on_quad :
    ∑ a : Fin 4, ∑ b : Fin 4, C (Complex.ofRealHom (Q31Std a b)) * param31 a * param31 b = 0 := by
  apply MvPolynomial.funext; intro z
  have hI2 : (Complex.I : ℂ) ^ 2 = -1 := Complex.I_sq
  have h2I : (2 * Complex.I : ℂ) ≠ 0 := mul_ne_zero two_ne_zero Complex.I_ne_zero
  simp only [Fin.sum_univ_four, Q31Std, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, param31,
    map_mul, map_add, map_sub, map_zero, map_neg, map_one, map_inv₀, map_ofNat,
    eval_C, eval_X, zero_mul, add_zero, zero_add]
  field_simp [h2I]
  linear_combination -(z 0 ^ 2 * z 3 ^ 2 + z 1 ^ 2 * z 2 ^ 2 - 2 * z 0 * z 1 * z 2 * z 3) * hI2

private def conjSwap : MvPolynomial (Fin 4) ℂ →+* MvPolynomial (Fin 4) ℂ :=
  MvPolynomial.eval₂Hom (C.comp (starRingEnd ℂ)) ![X 2, X 3, X 0, X 1]

private theorem conjSwap_invol (p : MvPolynomial (Fin 4) ℂ) : conjSwap (conjSwap p) = p := by
  have hcomp : conjSwap.comp conjSwap = RingHom.id _ :=
    MvPolynomial.ringHom_ext (fun z => by simp [conjSwap]) (fun i => by fin_cases i <;> simp [conjSwap])
  exact congrArg (fun f => f p) hcomp

private theorem conjSwap_param31 (j : Fin 4) : conjSwap (param31 j) = param31 j := by
  fin_cases j
  · change conjSwap (X 0 * X 2) = X 0 * X 2
    simp [conjSwap, mul_comm]
  · change conjSwap (C ((2 : ℂ)⁻¹) * (X 0 * X 3 + X 1 * X 2)) = C ((2 : ℂ)⁻¹) * (X 0 * X 3 + X 1 * X 2)
    simp only [conjSwap, map_mul, map_add, eval₂Hom_C, eval₂Hom_X', RingHom.comp_apply,
      map_inv₀, map_ofNat, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]; ring
  · change conjSwap (C ((2 * Complex.I)⁻¹) * (X 0 * X 3 - X 1 * X 2)) =
      C ((2 * Complex.I)⁻¹) * (X 0 * X 3 - X 1 * X 2)
    have hc : (starRingEnd ℂ) (2 * Complex.I)⁻¹ = -(2 * Complex.I)⁻¹ := by
      rw [map_inv₀, map_mul, map_ofNat, Complex.conj_I]; field_simp [Complex.I_ne_zero]
    simp only [conjSwap, map_mul, map_sub, eval₂Hom_C, eval₂Hom_X', RingHom.comp_apply,
      hc, map_neg, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]; ring
  · change conjSwap (X 1 * X 3) = X 1 * X 3
    simp [conjSwap, mul_comm]

private theorem conjSwap_phase_rescale {v : Fin 4 → MvPolynomial (Fin 4) ℂ}
    (hv0 : ∃ i, v i ≠ 0) {α : ℂ} (hα : ∀ i, conjSwap (v i) = C α * v i) :
    ∃ γ : ℂ, γ ≠ 0 ∧ ∀ i, conjSwap (C γ * v i) = C γ * v i := by
  obtain ⟨i₀, hi₀⟩ := hv0
  have hnorm : (starRingEnd ℂ) α * α = 1 := by
    have h1 := congrArg conjSwap (hα i₀)
    rw [conjSwap_invol, map_mul, hα i₀] at h1
    simp only [conjSwap, eval₂Hom_C, RingHom.comp_apply] at h1
    have h2 : (C ((starRingEnd ℂ) α * α) - 1) * v i₀ = 0 := by
      rw [map_mul, sub_mul, one_mul, mul_assoc]; linear_combination -h1
    exact C_injective _ _ (by simpa [sub_eq_zero] using (mul_eq_zero.mp h2).resolve_right hi₀)
  by_cases hneg : α = -1
  · refine ⟨Complex.I, Complex.I_ne_zero, fun i => ?_⟩
    rw [map_mul, hα i]; simp only [conjSwap, eval₂Hom_C, RingHom.comp_apply, Complex.conj_I, hneg]
    rw [← mul_assoc, ← map_mul]; simp
  · refine ⟨1 + α, fun hz => hneg (by linear_combination hz), fun i => ?_⟩
    rw [map_mul, hα i]; simp only [conjSwap, eval₂Hom_C, RingHom.comp_apply]
    rw [← mul_assoc, ← map_mul, map_add, map_one, add_mul, one_mul, hnorm, add_comm]

private theorem coeff_add_apply {K : Type*} [CommSemiring K] {σ : Type*}
    (p q : MvPolynomial σ K) (d : σ →₀ ℕ) : (p + q).coeff d = p.coeff d + q.coeff d := by
  rw [AddMonoidAlgebra.coeff_add]; rfl

private theorem coeff_C_mul_XX {K : Type*} [CommRing K] (i j : Fin 4) (c : K) (d : Fin 4 →₀ ℕ) :
    (C c * (X i * X j : MvPolynomial (Fin 4) K)).coeff d =
      if Finsupp.single i 1 + Finsupp.single j 1 = d then c else 0 := by
  have : C c * (X i * X j : MvPolynomial (Fin 4) K) =
      monomial (Finsupp.single i 1 + Finsupp.single j 1) c := by
    rw [X, X, monomial_mul_monomial, C_mul_monomial, mul_one, mul_one]
  rw [this, coeff_monomial]

private theorem bideg11_expand {K : Type*} [CommRing K] (f : MvPolynomial (Fin 4) K)
    (h1 : IsWeightedHomogeneous bidegW1 f 1) (h2 : IsWeightedHomogeneous bidegW2 f 1) :
    f = C (f.coeff (Finsupp.single 0 1 + Finsupp.single 2 1)) * (X 0 * X 2) +
        C (f.coeff (Finsupp.single 0 1 + Finsupp.single 3 1)) * (X 0 * X 3) +
        C (f.coeff (Finsupp.single 1 1 + Finsupp.single 2 1)) * (X 1 * X 2) +
        C (f.coeff (Finsupp.single 1 1 + Finsupp.single 3 1)) * (X 1 * X 3) := by
  let d02 : Fin 4 →₀ ℕ := Finsupp.single 0 1 + Finsupp.single 2 1
  let d03 : Fin 4 →₀ ℕ := Finsupp.single 0 1 + Finsupp.single 3 1
  let d12 : Fin 4 →₀ ℕ := Finsupp.single 1 1 + Finsupp.single 2 1
  let d13 : Fin 4 →₀ ℕ := Finsupp.single 1 1 + Finsupp.single 3 1
  have n0302 : d03 ≠ d02 := fun e => by have := congrArg (· 2) e; simp [d02, d03] at this
  have n1202 : d12 ≠ d02 := fun e => by have := congrArg (· 0) e; simp [d02, d12] at this
  have n1302 : d13 ≠ d02 := fun e => by have := congrArg (· 0) e; simp [d02, d13] at this
  have n1203 : d12 ≠ d03 := fun e => by have := congrArg (· 0) e; simp [d03, d12] at this
  have n1303 : d13 ≠ d03 := fun e => by have := congrArg (· 0) e; simp [d03, d13] at this
  have n1312 : d13 ≠ d12 := fun e => by have := congrArg (· 2) e; simp [d12, d13] at this
  apply MvPolynomial.ext; intro d
  simp only [coeff_add_apply, coeff_C_mul_XX]
  change f.coeff d = (if d02 = d then f.coeff d02 else 0) + (if d03 = d then f.coeff d03 else 0) +
    (if d12 = d then f.coeff d12 else 0) + (if d13 = d then f.coeff d13 else 0)
  by_cases h02 : d02 = d
  · subst h02; simp [n0302, n1202, n1302]
  · by_cases h03 : d03 = d
    · subst h03; simp [h02, n1203, n1303]
    · by_cases h12 : d12 = d
      · subst h12; simp [h02, h03, n1312]
      · by_cases h13 : d13 = d
        · subst h13; simp [h02, h03, h12]
        · simp only [h02, h03, h12, h13, ↓reduceIte, add_zero]
          by_contra hnz
          have hw1 : d 0 + d 1 = 1 := by simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW1, Fin.sum_univ_four] using h1 hnz
          have hw2 : d 2 + d 3 = 1 := by simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW2, Fin.sum_univ_four] using h2 hnz
          rcases (show (d 0 = 1 ∧ d 1 = 0 ∨ d 0 = 0 ∧ d 1 = 1) ∧
              (d 2 = 1 ∧ d 3 = 0 ∨ d 2 = 0 ∧ d 3 = 1) by omega) with
            ⟨⟨ha, hb⟩ | ⟨ha, hb⟩, ⟨hc, hd'⟩ | ⟨hc, hd'⟩⟩
          · exact h02 (Finsupp.ext fun k => by fin_cases k <;> simp [d02, ha, hb, hc, hd'])
          · exact h03 (Finsupp.ext fun k => by fin_cases k <;> simp [d03, ha, hb, hc, hd'])
          · exact h12 (Finsupp.ext fun k => by fin_cases k <;> simp [d12, ha, hb, hc, hd'])
          · exact h13 (Finsupp.ext fun k => by fin_cases k <;> simp [d13, ha, hb, hc, hd'])

private theorem bideg11_real_descent_sig31 (f : MvPolynomial (Fin 4) ℂ)
    (h1 : IsWeightedHomogeneous bidegW1 f 1) (h2 : IsWeightedHomogeneous bidegW2 f 1)
    (hconj : conjSwap f = f) :
    ∃ a : Fin 4 → ℝ, f = ∑ j : Fin 4, C (a j : ℂ) * param31 j := by
  let d02 : Fin 4 →₀ ℕ := Finsupp.single 0 1 + Finsupp.single 2 1
  let d03 : Fin 4 →₀ ℕ := Finsupp.single 0 1 + Finsupp.single 3 1
  let d12 : Fin 4 →₀ ℕ := Finsupp.single 1 1 + Finsupp.single 2 1
  let d13 : Fin 4 →₀ ℕ := Finsupp.single 1 1 + Finsupp.single 3 1
  have hf_exp := bideg11_expand f h1 h2
  have hcs : conjSwap f = C ((starRingEnd ℂ) (f.coeff d02)) * (X 0 * X 2) +
      C ((starRingEnd ℂ) (f.coeff d12)) * (X 0 * X 3) +
      C ((starRingEnd ℂ) (f.coeff d03)) * (X 1 * X 2) +
      C ((starRingEnd ℂ) (f.coeff d13)) * (X 1 * X 3) := by
    conv_lhs => rw [hf_exp]
    simp only [map_add, map_mul, conjSwap, eval₂Hom_C, eval₂Hom_X', RingHom.comp_apply,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, d02, d03, d12, d13]
    ring
  have n0302 : d03 ≠ d02 := fun e => by have := congrArg (· 2) e; simp [d02, d03] at this
  have n1202 : d12 ≠ d02 := fun e => by have := congrArg (· 0) e; simp [d02, d12] at this
  have n1302 : d13 ≠ d02 := fun e => by have := congrArg (· 0) e; simp [d02, d13] at this
  have n1203 : d12 ≠ d03 := fun e => by have := congrArg (· 0) e; simp [d03, d12] at this
  have n1303 : d13 ≠ d03 := fun e => by have := congrArg (· 0) e; simp [d03, d13] at this
  have n1312 : d13 ≠ d12 := fun e => by have := congrArg (· 2) e; simp [d12, d13] at this
  have hcf (d : Fin 4 →₀ ℕ) : (if d02 = d then (starRingEnd ℂ) (f.coeff d02) else 0) +
      (if d03 = d then (starRingEnd ℂ) (f.coeff d12) else 0) +
      (if d12 = d then (starRingEnd ℂ) (f.coeff d03) else 0) +
      (if d13 = d then (starRingEnd ℂ) (f.coeff d13) else 0) = f.coeff d := by
    have h := congrArg (fun p : MvPolynomial (Fin 4) ℂ => p.coeff d) hconj
    rw [hcs] at h
    simpa only [coeff_add_apply, coeff_C_mul_XX] using h
  have hc02 : (starRingEnd ℂ) (f.coeff d02) = f.coeff d02 := by simpa [n0302, n1202, n1302] using hcf d02
  have hc13 : (starRingEnd ℂ) (f.coeff d13) = f.coeff d13 := by
    simpa [n1302.symm, n1303.symm, n1312.symm] using hcf d13
  have hc03 : (starRingEnd ℂ) (f.coeff d12) = f.coeff d03 := by
    simpa [n0302.symm, n1203, n1303] using hcf d03
  refine ⟨![(f.coeff d02).re, 2 * (f.coeff d03).re, -2 * (f.coeff d03).im, (f.coeff d13).re], ?_⟩
  conv_lhs => rw [hf_exp]
  rw [Fin.sum_univ_four]
  simp only [param31, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
  have hr02 : ((f.coeff d02).re : ℂ) = f.coeff d02 := Complex.ext rfl (by
    have hi := congrArg Complex.im hc02; simp only [Complex.conj_im] at hi; simp only [Complex.ofReal_im]; linarith)
  have hr13 : ((f.coeff d13).re : ℂ) = f.coeff d13 := Complex.ext rfl (by
    have hi := congrArg Complex.im hc13; simp only [Complex.conj_im] at hi; simp only [Complex.ofReal_im]; linarith)
  have h12_eq : f.coeff d12 = (starRingEnd ℂ) (f.coeff d03) := by rw [← hc03]; simp
  have h2I : (2 * Complex.I : ℂ) ≠ 0 := mul_ne_zero two_ne_zero Complex.I_ne_zero
  have hmid1 : ((2 * (f.coeff d03).re : ℝ) : ℂ) * (2 : ℂ)⁻¹ +
      ((-2 * (f.coeff d03).im : ℝ) : ℂ) * (2 * Complex.I)⁻¹ = f.coeff d03 := by
    apply mul_left_cancel₀ h2I
    have hmul : 2 * Complex.I * (((2 * (f.coeff d03).re : ℝ) : ℂ) * (2 : ℂ)⁻¹ +
        ((-2 * (f.coeff d03).im : ℝ) : ℂ) * (2 * Complex.I)⁻¹) =
        2 * Complex.I * (((f.coeff d03).re : ℂ) + ((f.coeff d03).im : ℂ) * Complex.I) := by
      simp only [Complex.ofReal_mul, Complex.ofReal_neg, Complex.ofReal_ofNat]
      field_simp [h2I]; ring_nf; rw [Complex.I_sq]; ring
    rw [hmul, Complex.re_add_im]
  have hmid2 : ((2 * (f.coeff d03).re : ℝ) : ℂ) * (2 : ℂ)⁻¹ -
      ((-2 * (f.coeff d03).im : ℝ) : ℂ) * (2 * Complex.I)⁻¹ = f.coeff d12 := by
    rw [h12_eq]; apply mul_left_cancel₀ h2I
    have hmul : 2 * Complex.I * (((2 * (f.coeff d03).re : ℝ) : ℂ) * (2 : ℂ)⁻¹ -
        ((-2 * (f.coeff d03).im : ℝ) : ℂ) * (2 * Complex.I)⁻¹) =
        2 * Complex.I * (((f.coeff d03).re : ℂ) - ((f.coeff d03).im : ℂ) * Complex.I) := by
      simp only [Complex.ofReal_mul, Complex.ofReal_neg, Complex.ofReal_ofNat]
      field_simp [h2I]; ring_nf; rw [Complex.I_sq]; ring
    rw [hmul]; congr 1; exact Complex.ext (by simp) (by simp)
  have hCm1 := congrArg (C (σ := Fin 4)) hmid1; have hCm2 := congrArg (C (σ := Fin 4)) hmid2
  simp only [map_add, map_sub, map_mul] at hCm1 hCm2
  change C (f.coeff d02) * (X 0 * X 2) + C (f.coeff d03) * (X 0 * X 3) +
      C (f.coeff d12) * (X 1 * X 2) + C (f.coeff d13) * (X 1 * X 3) = _
  rw [hr02, hr13]; linear_combination -(X 0 * X 3) * hCm1 - (X 1 * X 2) * hCm2

private theorem quad_dvd_Q31Std (G : Matrix (Fin 4) (Fin 4) ℝ) (hG : G.IsSymm)
    (hvan : ∀ z : Fin 4 → ℂ, ∀ x : Fin 4 → ℝ,
      (∀ j, MvPolynomial.eval z (param31 j) = (x j : ℂ)) → x ⬝ᵥ (G *ᵥ x) = 0) :
    ∃ c : ℝ, ∀ x : Fin 4 → ℝ, x ⬝ᵥ (G *ᵥ x) = c * (x 0 * x 3 - x 1 ^ 2 - x 2 ^ 2) := by
  have hsym (i j : Fin 4) : G j i = G i j := congrFun (congrFun hG.eq i) j
  have hev (a b c d : ℂ) (x0 x1 x2 x3 : ℝ)
      (h0 : a * c = x0) (h1 : (2 : ℂ)⁻¹ * (a * d + b * c) = x1)
      (h2 : (2 * Complex.I)⁻¹ * (a * d - b * c) = x2) (h3 : b * d = x3) :
      (![x0, x1, x2, x3] : Fin 4 → ℝ) ⬝ᵥ (G *ᵥ ![x0, x1, x2, x3]) = 0 :=
    hvan ![a, b, c, d] ![x0, x1, x2, x3] fun j => by
      fin_cases j
      · change MvPolynomial.eval ![a, b, c, d] (X 0 * X 2) = x0; simpa using h0
      · change MvPolynomial.eval ![a, b, c, d] (C (2 : ℂ)⁻¹ * (X 0 * X 3 + X 1 * X 2)) = x1
        simpa only [map_mul, map_add, eval_C, eval_X, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] using h1
      · change MvPolynomial.eval ![a, b, c, d] (C (2 * Complex.I)⁻¹ * (X 0 * X 3 - X 1 * X 2)) = x2
        simpa only [map_mul, map_sub, eval_C, eval_X, Matrix.cons_val_zero, Matrix.cons_val_one,
          Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] using h2
      · change MvPolynomial.eval ![a, b, c, d] (X 1 * X 3) = x3; simpa using h3
  have h2I : (2 * Complex.I : ℂ) ≠ 0 := mul_ne_zero two_ne_zero Complex.I_ne_zero
  have hI2 := Complex.I_sq
  have h00 : G 0 0 = 0 := by
    have := hev 1 0 1 0 1 0 0 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four] using this
  have h33 : G 3 3 = 0 := by
    have := hev 0 1 0 1 0 0 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four] using this
  have hp1 := hev 1 1 1 1 1 1 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hm1 := hev 1 (-1) 1 (-1) 1 (-1) 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hp2 := hev 2 1 2 1 4 2 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hm2 := hev 2 (-1) 2 (-1) 4 (-2) 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have hq1 := hev 1 (-Complex.I) 1 Complex.I 1 0 1 1 (by norm_num) (by push_cast; ring)
    (by push_cast; field_simp [h2I]; ring) (by push_cast; linear_combination -hI2)
  have hn1 := hev 1 Complex.I 1 (-Complex.I) 1 0 (-1) 1 (by norm_num) (by push_cast; ring)
    (by push_cast; field_simp [h2I]; ring) (by push_cast; linear_combination -hI2)
  have hq2 := hev 2 (-Complex.I) 2 Complex.I 4 0 2 1 (by norm_num) (by push_cast; ring)
    (by push_cast; field_simp [h2I]; ring) (by push_cast; linear_combination -hI2)
  have hn2 := hev 2 Complex.I 2 (-Complex.I) 4 0 (-2) 1 (by norm_num) (by push_cast; ring)
    (by push_cast; field_simp [h2I]; ring) (by push_cast; linear_combination -hI2)
  have h12 := hev 1 (1 - Complex.I) 1 (1 + Complex.I) 1 1 1 2 (by norm_num) (by push_cast; ring)
    (by push_cast; field_simp [h2I]; ring) (by push_cast; linear_combination -hI2)
  simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons,
    h00, h33, hsym 0 1, hsym 0 2, hsym 0 3, hsym 1 2, hsym 1 3, hsym 2 3]
    at hp1 hm1 hp2 hm2 hq1 hn1 hq2 hn2 h12
  refine ⟨2 * G 0 3, fun x => ?_⟩
  simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four, h00, h33,
    hsym 0 1, hsym 0 2, hsym 0 3, hsym 1 2, hsym 1 3, hsym 2 3]
  have e11 : G 1 1 = -2 * G 0 3 := by linarith
  have e22 : G 2 2 = -2 * G 0 3 := by linarith
  have e01 : G 0 1 = 0 := by linarith
  have e13 : G 1 3 = 0 := by linarith
  have e02 : G 0 2 = 0 := by linarith
  have e23 : G 2 3 = 0 := by linarith
  have e12 : G 1 2 = 0 := by linarith
  rw [e11, e22, e01, e13, e02, e23, e12]; ring

private theorem sig31_std_extract (T : Tensor3 ℝ 4 4 4) (H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q31Std *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hH0 : H ≠ 0) :
    (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q31Std *ᵥ x)) • τ) ∨
    (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix (tensorT T) x = (x ⬝ᵥ (Q31Std *ᵥ x)) • τ) := by
  let _ : GCDMonoid (MvPolynomial (Fin 4) ℂ) :=
    UniqueFactorizationMonoid.toGCDMonoid (MvPolynomial (Fin 4) ℂ)
  have hQsym : Q31Std.IsSymm := by ext i j; fin_cases i <;> fin_cases j <;> simp [Q31Std]
  have hQ0 : Q31Std ≠ 0 := fun h => by have := congrFun (congrFun h 1) 1; norm_num [Q31Std] at this
  let A : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 4) ℂ) :=
    ∑ i : Fin 4, param31 i • (T i).map ((C (σ := Fin 4)).comp Complex.ofRealHom)
  have hAdet : A.det = 0 :=
    leafMatrix_det_poly_zero_of_quad_zero Complex.ofRealHom T Q31Std H hdet param31 param31_on_quad
  let Bmat : Matrix (Fin 4) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 0, 0, 1; 1, 1, 0, 1; 1, 0, 1, 1]
  have hBdet : Bmat.det ≠ 0 := by rw [det_fin4]; norm_num [Bmat]
  let zBasis : Fin 4 → Fin 4 → ℂ :=
    ![![1, 0, 1, 0], ![0, 1, 0, 1], ![1, 1, 1, 1], ![1, -Complex.I, 1, Complex.I]]
  have hzBasis (s j : Fin 4) : MvPolynomial.eval (zBasis s) (param31 j) = ((Bmatᵀ *ᵥ Pi.single s 1) j : ℂ) := by
    fin_cases s <;> fin_cases j <;> simp [zBasis, param31, Bmat, Matrix.mulVec_single] <;> ring_nf
    simp [Complex.I_sq]
  obtain ⟨r, hrH⟩ := exists_psd_nonzero_on_basis H hH hHpsd hH0 Bmat hBdet
  let pr : Fin 4 → ℝ := Bmatᵀ *ᵥ Pi.single r 1
  have hprQ : pr ⬝ᵥ (Q31Std *ᵥ pr) = 0 := by
    rw [Q31Std_eval]; fin_cases r <;> simp [pr, Bmat, Matrix.mulVec_single]
  have hprSmooth : Q31Std *ᵥ pr ≠ 0 := fun h0 => by
    fin_cases r
    · have := congrFun h0 3; simp [pr, Bmat, Q31Std, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at this
    · have := congrFun h0 0; simp [pr, Bmat, Q31Std, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at this
    · have := congrFun h0 1; simp [pr, Bmat, Q31Std, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at this
    · have := congrFun h0 2; simp [pr, Bmat, Q31Std, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at this
  have hprAdj := adjugate_ne_zero_of_smooth_quad_nonzero_psd T Q31Std H pr hdet hQsym hprQ hprSmooth hrH
  have hAadj : A.adjugate ≠ 0 := fun h0 => hprAdj <| by
    have hev := congrArg (MvPolynomial.eval (zBasis r)).mapMatrix h0
    rw [RingHom.map_adjugate, map_zero, leafMatrix_poly_eval] at hev
    have hmat : (∑ i : Fin 4, MvPolynomial.eval (zBasis r) (param31 i) • (T i).map Complex.ofRealHom) =
        Complex.ofRealHom.mapMatrix (leafMatrix T pr) := by
      ext a b; simp [hzBasis, pr, leafMatrix, Matrix.sum_apply, RingHom.mapMatrix_apply]
    rw [hmat, ← RingHom.map_adjugate] at hev
    ext a b; exact Complex.ofReal_injective (by simpa [RingHom.mapMatrix_apply] using congrFun (congrFun hev a) b)
  obtain ⟨c, k, l, hc0, hk_prim, hl_prim, hfac, hAk, hlA⟩ := factor_rankOne_adjugate_ufd A hAdet hAadj
  have hw_p (w : Fin 4 → ℕ) (h02 : w 0 + w 2 = 1) (h03 : w 0 + w 3 = 1)
      (h12 : w 1 + w 2 = 1) (h13 : w 1 + w 3 = 1) (j : Fin 4) : IsWeightedHomogeneous w (param31 j) 1 := by
    have h02' : IsWeightedHomogeneous w ((X 0 : MvPolynomial (Fin 4) ℂ) * X 2) 1 := by
      simpa [h02] using (isWeightedHomogeneous_X ℂ w 0).mul (isWeightedHomogeneous_X ℂ w 2)
    have h03' : IsWeightedHomogeneous w ((X 0 : MvPolynomial (Fin 4) ℂ) * X 3) 1 := by
      simpa [h03] using (isWeightedHomogeneous_X ℂ w 0).mul (isWeightedHomogeneous_X ℂ w 3)
    have h12' : IsWeightedHomogeneous w ((X 1 : MvPolynomial (Fin 4) ℂ) * X 2) 1 := by
      simpa [h12] using (isWeightedHomogeneous_X ℂ w 1).mul (isWeightedHomogeneous_X ℂ w 2)
    have h13' : IsWeightedHomogeneous w ((X 1 : MvPolynomial (Fin 4) ℂ) * X 3) 1 := by
      simpa [h13] using (isWeightedHomogeneous_X ℂ w 1).mul (isWeightedHomogeneous_X ℂ w 3)
    fin_cases j
    · exact h02'
    · exact (h03'.add h12').C_mul _
    · have hsub : IsWeightedHomogeneous w ((X 0 * X 3 : MvPolynomial (Fin 4) ℂ) - X 1 * X 2) 1 := by
        rw [sub_eq_add_neg, ← neg_one_mul, ← map_one C, ← map_neg C]; exact h03'.add (h12'.C_mul (-1))
      exact hsub.C_mul _
    · exact h13'
  have hA_bideg (w : Fin 4 → ℕ) (hw : ∀ j, IsWeightedHomogeneous w (param31 j) 1) (i j : Fin 4) :
      IsWeightedHomogeneous w (A i j) 1 := by
    simp only [A, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
    exact IsWeightedHomogeneous.sum _ _ _ fun m _ => by simpa [mul_comm] using (hw m).C_mul ((T m i j : ℝ) : ℂ)
  obtain ⟨a₁, b₁, e₁, hsum1, _, hka1, hlb1⟩ := weighted_degrees_of_factorization bidegW1 3 A.adjugate
    (isWeightedHomogeneous_adjugate bidegW1 1 A (hA_bideg bidegW1 (hw_p bidegW1 rfl rfl rfl rfl)))
    c k l hc0 (primitive4_ne_zero hk_prim) (primitive4_ne_zero hl_prim) hfac
  obtain ⟨a₂, b₂, _, _, _, hka2, hlb2⟩ := weighted_degrees_of_factorization bidegW2 3 A.adjugate
    (isWeightedHomogeneous_adjugate bidegW2 1 A (hA_bideg bidegW2 (hw_p bidegW2 rfl rfl rfl rfl)))
    c k l hc0 (primitive4_ne_zero hk_prim) (primitive4_ne_zero hl_prim) hfac
  have hconjA : conjSwap.mapMatrix A = A := by
    refine Matrix.ext fun i j => ?_
    simp only [A, RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.sum_apply,
      Matrix.smul_apply, smul_eq_mul, map_sum, map_mul, conjSwap_param31]
    refine Finset.sum_congr rfl fun m _ => ?_
    congr 1; simp [conjSwap]
  have hconjAdj (i j : Fin 4) : conjSwap (A.adjugate i j) = A.adjugate i j := by
    have h := congrArg Matrix.adjugate hconjA; rw [← RingHom.map_adjugate] at h
    exact congrFun (congrFun h i) j
  obtain ⟨i₀, hi₀⟩ := primitive4_ne_zero hk_prim; obtain ⟨j₀, hj₀⟩ := primitive4_ne_zero hl_prim
  have hprop_of_conj (v : Fin 4 → MvPolynomial (Fin 4) ℂ) (hv : Primitive4 v)
      (s : MvPolynomial (Fin 4) ℂ) (hs0 : s ≠ 0)
      (heq : ∀ i, s * v i = conjSwap s * conjSwap (v i)) :
      ∃ α : ℂ, α ≠ 0 ∧ ∀ i, conjSwap (v i) = C α * v i := by
    have hv_cs : Primitive4 (fun i => conjSwap (v i)) := fun p hp => by
      have h1 : IsUnit (conjSwap p) := hv (conjSwap p) fun i =>
        let ⟨q, hq⟩ := hp i; ⟨conjSwap q, by rw [← map_mul, ← hq, conjSwap_invol]⟩
      obtain ⟨u, hu⟩ := h1.exists_right_inv
      exact isUnit_iff_exists_inv.mpr ⟨conjSwap u, by rw [← conjSwap_invol p, ← map_mul, hu, map_one]⟩
    obtain ⟨u1, hu1⟩ := hv (gcd4 v) (gcd4_dvd v)
    obtain ⟨u2, hu2⟩ := hv_cs (gcd4 (fun i => conjSwap (v i))) (gcd4_dvd _)
    have hge : gcd4 (fun i => s * v i) = gcd4 (fun i => conjSwap s * conjSwap (v i)) := by
      congr 1; funext i; exact heq i
    have hass1 : Associated s (s * gcd4 v) := ⟨u1, by rw [← hu1]⟩
    have hass2 : Associated (conjSwap s * gcd4 (fun i => conjSwap (v i))) (conjSwap s) :=
      ⟨u2⁻¹, by rw [← hu2, mul_assoc, Units.mul_inv, mul_one]⟩
    have hass : Associated s (conjSwap s) :=
      (hass1.trans (gcd4_mul_left s v).symm).trans
        (hge ▸ (gcd4_mul_left (conjSwap s) (fun i => conjSwap (v i))).trans hass2)
    obtain ⟨u, hu⟩ := hass; obtain ⟨α, hα0, hαC⟩ := isUnit_mvPolynomial_eq_C u.isUnit
    have hcs0 : conjSwap s ≠ 0 := by rw [← hu]; exact mul_ne_zero hs0 u.ne_zero
    refine ⟨α⁻¹, inv_ne_zero hα0, fun i => ?_⟩
    apply mul_left_cancel₀ hcs0; have h := heq i; rw [← hu, hαC] at h
    calc conjSwap s * conjSwap (v i) = s * v i := by rw [← hu, hαC]; exact h.symm
      _ = (s * C α) * (C α⁻¹ * v i) := by rw [mul_assoc, ← mul_assoc (C α), ← map_mul, mul_inv_cancel₀ hα0, map_one, one_mul]
      _ = conjSwap s * (C α⁻¹ * v i) := by rw [← hαC, hu]
  obtain ⟨α, hα0, hαk⟩ := hprop_of_conj k hk_prim (c * l j₀) (mul_ne_zero hc0 hj₀) fun i => by
    have h := hconjAdj i j₀; rw [hfac i j₀, map_mul, map_mul] at h; rw [map_mul]; linear_combination -h
  obtain ⟨β, hβ0, hβl⟩ := hprop_of_conj l hl_prim (c * k i₀) (mul_ne_zero hc0 hi₀) fun j => by
    have h := hconjAdj i₀ j; rw [hfac i₀ j, map_mul, map_mul] at h; rw [map_mul]; linear_combination -h
  have ha_eq : a₁ = a₂ := by
    have hc1 := (eval2_swap_bideg (starRingEnd ℂ) (hka1 i₀) (hka2 i₀)).1
    change IsWeightedHomogeneous bidegW1 (conjSwap (k i₀)) a₂ at hc1; rw [hαk i₀] at hc1
    exact isWeightedHomogeneous_unique (mul_ne_zero (by simpa using hα0) hi₀) ((hka1 i₀).C_mul α) hc1
  have hb_eq : b₁ = b₂ := by
    have hc1 := (eval2_swap_bideg (starRingEnd ℂ) (hlb1 j₀) (hlb2 j₀)).1
    change IsWeightedHomogeneous bidegW1 (conjSwap (l j₀)) b₂ at hc1; rw [hβl j₀] at hc1
    exact isWeightedHomogeneous_unique (mul_ne_zero (by simpa using hβ0) hj₀) ((hlb1 j₀).C_mul β) hc1
  have hno_const (U : Tensor3 ℝ 4 4 4) (hUdet : ∀ x, (leafMatrix U x).det = (x ⬝ᵥ (Q31Std *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
      (v : Fin 4 → MvPolynomial (Fin 4) ℂ) (hv0 : ∃ i, v i ≠ 0)
      (hv1 : ∀ i, IsWeightedHomogeneous bidegW1 (v i) 0) (hv2 : ∀ i, IsWeightedHomogeneous bidegW2 (v i) 0)
      (hvconj : ∀ i, conjSwap (v i) = v i)
      (hvU : (∑ m : Fin 4, param31 m • (U m).map ((C (σ := Fin 4)).comp Complex.ofRealHom)) *ᵥ v = 0) : False := by
    have hcr (i : Fin 4) : ∃ r : ℝ, v i = C (r : ℂ) := by
      have hC := eq_C_of_bideg00 (hv1 i) (hv2 i)
      have hcc : (starRingEnd ℂ) ((v i).coeff 0) = (v i).coeff 0 := by
        have h := hvconj i; rw [hC] at h
        simp only [conjSwap, eval₂Hom_C, RingHom.comp_apply] at h; exact C_injective _ _ h
      refine ⟨((v i).coeff 0).re, ?_⟩
      conv_lhs => rw [hC]
      congr 1
      exact Complex.ext rfl (by have hi := congrArg Complex.im hcc; simp only [Complex.conj_im] at hi; simp only [Complex.ofReal_im]; linarith)
    choose w hw using hcr; obtain ⟨idx, hidx⟩ := hv0
    have hw_ne : w ≠ 0 := fun hz => hidx (by simpa [hz] using hw idx)
    refine not_const_kernel_on_basis U Q31Std H hUdet hQsym hQ0 hH hH0 Bmat hBdet w hw_ne fun s => ?_
    ext m; have hev := congrArg (MvPolynomial.eval (zBasis s)) (congrFun hvU m)
    have hlhs : MvPolynomial.eval (zBasis s)
        (((∑ a : Fin 4, param31 a • (U a).map ((C (σ := Fin 4)).comp Complex.ofRealHom)) *ᵥ v) m) =
        (((leafMatrix U (Bmatᵀ *ᵥ Pi.single s 1) *ᵥ w) m : ℝ) : ℂ) := by
      simp only [Matrix.mulVec, dotProduct, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
        map_sum, map_mul, hw, hzBasis, eval_C, Matrix.map_apply, RingHom.comp_apply,
        Complex.ofRealHom_eq_coe, leafMatrix, Finset.sum_mul, Complex.ofReal_sum,
        Complex.ofReal_mul]
    rw [hlhs, Pi.zero_apply, map_zero] at hev; exact Complex.ofReal_injective (by simpa using hev)
  have ha_ne0 : a₁ ≠ 0 := fun ha0 => by
    obtain ⟨γ, hγ0, hγk⟩ := conjSwap_phase_rescale ⟨i₀, hi₀⟩ hαk
    exact hno_const T hdet (fun i => C γ * k i) ⟨i₀, mul_ne_zero (by simpa using hγ0) hi₀⟩
      (fun i => (ha0 ▸ hka1 i).C_mul γ) (fun i => ((ha_eq.symm.trans ha0) ▸ hka2 i).C_mul γ) hγk (by
        funext m; simpa [A, Matrix.mulVec, dotProduct, Finset.mul_sum, mul_left_comm] using
          congrArg (C γ * ·) (congrFun hAk m))
  have hb_ne0 : b₁ ≠ 0 := fun hb0 => by
    obtain ⟨γ, hγ0, hγl⟩ := conjSwap_phase_rescale ⟨j₀, hj₀⟩ hβl
    exact hno_const (tensorT T) (fun x => by rw [leafMatrix_tensorT, Matrix.det_transpose, hdet])
      (fun j => C γ * l j) ⟨j₀, mul_ne_zero (by simpa using hγ0) hj₀⟩
      (fun j => (hb0 ▸ hlb1 j).C_mul γ) (fun j => ((hb_eq.symm.trans hb0) ▸ hlb2 j).C_mul γ) hγl (by
        funext m; simpa [tensorT, A, Matrix.mulVec, Matrix.vecMul, dotProduct, Matrix.sum_apply,
          Matrix.smul_apply, Finset.mul_sum, mul_left_comm, mul_comm] using
          congrArg (C γ * ·) (congrFun hlA m))
  have hdesc_finish (U : Tensor3 ℝ 4 4 4) (hUdet : ∀ x, (leafMatrix U x).det = (x ⬝ᵥ (Q31Std *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
      (v : Fin 4 → MvPolynomial (Fin 4) ℂ) (hv0 : ∃ i, v i ≠ 0)
      (hv1 : ∀ i, IsWeightedHomogeneous bidegW1 (v i) 1) (hv2 : ∀ i, IsWeightedHomogeneous bidegW2 (v i) 1)
      (hvconj : ∀ i, conjSwap (v i) = v i)
      (hvU : v ᵥ* (∑ m : Fin 4, param31 m • (U m).map ((C (σ := Fin 4)).comp Complex.ofRealHom)) = 0) :
      ∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
        τ ≠ 0 ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix U x = (x ⬝ᵥ (Q31Std *ᵥ x)) • τ := by
    choose Λ_row hΛ_row using fun i => bideg11_real_descent_sig31 (v i) (hv1 i) (hv2 i) (hvconj i)
    let Λ : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of Λ_row; obtain ⟨idx, hidx⟩ := hv0
    have hΛ_ne : Λ ≠ 0 := fun h0 => hidx (by
      have hr : ∀ m, Λ_row idx m = 0 := fun m => congrFun (congrFun h0 idx) m
      simpa [hr] using hΛ_row idx)
    have hvan (z : Fin 4 → ℂ) (x : Fin 4 → ℝ) (hz : ∀ m, MvPolynomial.eval z (param31 m) = (x m : ℂ))
        (j : Fin 4) : ((Λ *ᵥ x) ᵥ* leafMatrix U x) j = 0 := by
      have hev := congrArg (MvPolynomial.eval z) (congrFun hvU j)
      have hlhs : MvPolynomial.eval z
          ((v ᵥ* (∑ m : Fin 4, param31 m • (U m).map ((C (σ := Fin 4)).comp Complex.ofRealHom))) j) =
          ((((Λ *ᵥ x) ᵥ* leafMatrix U x) j : ℝ) : ℂ) := by
        simp only [Matrix.vecMul, Matrix.mulVec, dotProduct, Matrix.sum_apply, Matrix.smul_apply,
          smul_eq_mul, map_sum, map_mul, hΛ_row, hz, eval_C, Matrix.map_apply, RingHom.comp_apply,
          Complex.ofRealHom_eq_coe, leafMatrix, Λ, Matrix.of_apply, Finset.sum_mul, Finset.mul_sum,
          Complex.ofReal_sum, Complex.ofReal_mul]
      rw [hlhs, Pi.zero_apply, map_zero] at hev; exact Complex.ofReal_injective (by simpa using hev)
    have hcol (j : Fin 4) : ∃ c : ℝ, ∀ x, ((Λ *ᵥ x) ᵥ* leafMatrix U x) j = c * (x ⬝ᵥ (Q31Std *ᵥ x)) := by
      obtain ⟨c, hc⟩ := quad_dvd_Q31Std (quadOfCokernelCol U Λ j) (quadOfCokernelCol_isSymm U Λ j)
        fun z x hz => by rw [quadOfCokernelCol_eval]; exact hvan z x hz j
      exact ⟨c, fun x => by rw [← quadOfCokernelCol_eval, hc x, Q31Std_eval]⟩
    choose τ hτ using hcol
    have hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix U x = (x ⬝ᵥ (Q31Std *ᵥ x)) • τ := fun x => by
      ext j; simp [hτ j x, mul_comm]
    exact ⟨Λ, τ, tau_ne_zero_of_linear_cokernel U Λ Q31Std H τ hUdet hQsym hQ0 hH hH0 hΛ_ne hcok, hcok⟩
  rcases (show b₁ = 1 ∨ a₁ = 1 by omega) with hb1 | ha1
  · left; obtain ⟨γ, hγ0, hγl⟩ := conjSwap_phase_rescale ⟨j₀, hj₀⟩ hβl
    exact hdesc_finish T hdet (fun j => C γ * l j) ⟨j₀, mul_ne_zero (by simpa using hγ0) hj₀⟩
      (fun j => (hb1 ▸ hlb1 j).C_mul γ) (fun j => ((hb_eq.symm.trans hb1) ▸ hlb2 j).C_mul γ) hγl (by
        funext n; have hn := congrArg (C γ * ·) (congrFun hlA n)
        simp only [A, Matrix.vecMul, dotProduct, Pi.zero_apply, mul_zero, Finset.mul_sum] at hn ⊢
        simpa only [mul_assoc, mul_left_comm] using hn)
  · right; obtain ⟨γ, hγ0, hγk⟩ := conjSwap_phase_rescale ⟨i₀, hi₀⟩ hαk
    exact hdesc_finish (tensorT T) (fun x => by rw [leafMatrix_tensorT, Matrix.det_transpose, hdet])
      (fun i => C γ * k i) ⟨i₀, mul_ne_zero (by simpa using hγ0) hi₀⟩
      (fun i => (ha1 ▸ hka1 i).C_mul γ) (fun i => ((ha_eq.symm.trans ha1) ▸ hka2 i).C_mul γ) hγk (by
        funext n; have hn := congrArg (C γ * ·) (congrFun hAk n)
        simp only [tensorT, A, Matrix.vecMul, Matrix.mulVec, dotProduct, Matrix.sum_apply,
          Matrix.smul_apply, smul_eq_mul, Matrix.transpose_apply, Matrix.map_apply, Pi.zero_apply,
          mul_zero, Finset.sum_mul, Finset.mul_sum] at hn ⊢
        refine (Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun m _ => by ring).trans hn)

/-- **Signature `(3, 1)` Linear-Cokernel Extraction (R61 §4.4):**
If `det(leafMatrix T x) = (x ⬝ᵥ Q *ᵥ x) * (x ⬝ᵥ H *ᵥ x)` with `Q` symmetric of
signature `(3, 1)` and `H` nonzero symmetric PSD, then either `HasRankLe T 8` or
(for `T` or `Tᵀ`) there exist `Λ : Matrix (Fin 4) (Fin 4) ℝ`, `τ : Fin 4 → ℝ` with
`τ ≠ 0`, `2 ≤ Λ.rank`, and `∀ x, (Λ *ᵥ x) ᵥ* leafMatrix _ x = (x ⬝ᵥ Q *ᵥ x) • τ`. -/
theorem extract_linear_cokernel_or_kernel_sig31
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (h31 : IsSignature31 Q)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hH0 : H ≠ 0) :
    HasRankLe T 8 ∨
    (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ 2 ≤ Λ.rank ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) ∨
    (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ 2 ≤ Λ.rank ∧
        ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix (fun k => (T k)ᵀ) x = (x ⬝ᵥ (Q *ᵥ x)) • τ) := by
  let _ := hQ; obtain ⟨P, hPdet, hPQ⟩ := h31
  let Cmat : Matrix (Fin 4) (Fin 4) ℝ :=
    !![0, 1, 0, 0; 0, 0, 1, 0; (2 : ℝ)⁻¹, 0, 0, -(2 : ℝ)⁻¹; (2 : ℝ)⁻¹, 0, 0, (2 : ℝ)⁻¹]
  have hCdet : Cmat.det ≠ 0 := by rw [det_fin4]; norm_num [Cmat]
  let S := P * Cmat
  have hSdet : S.det ≠ 0 := by rw [Matrix.det_mul]; exact mul_ne_zero hPdet hCdet
  have hSQ (u : Fin 4 → ℝ) : (S *ᵥ u) ⬝ᵥ (Q *ᵥ (S *ᵥ u)) = -(u ⬝ᵥ (Q31Std *ᵥ u)) := by
    have h1 : (S *ᵥ u) ⬝ᵥ (Q *ᵥ (S *ᵥ u)) = (Cmat *ᵥ u) ⬝ᵥ (Matrix.diagonal ![1, 1, 1, -1] *ᵥ (Cmat *ᵥ u)) := by
      rw [← hPQ, congr_quad, ← Matrix.mulVec_mulVec]
    rw [h1, Q31Std_eval]; simp [Cmat, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
  let T'' := rowSignFlip (sliceChange T S); let H' := Sᵀ * H * S
  have hT''det (u : Fin 4 → ℝ) : (leafMatrix T'' u).det = (u ⬝ᵥ (Q31Std *ᵥ u)) * (u ⬝ᵥ (H' *ᵥ u)) := by
    rw [leafMatrix_rowSignFlip, Matrix.det_mul, Matrix.det_diagonal, Fin.prod_univ_four,
      leafMatrix_sliceChange, hdet, hSQ u, congr_quad H S u]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]; ring
  have hstd := sig31_std_extract T'' H' hT''det (congr_isSymm hH S)
    (fun u => by rw [congr_quad H S u]; exact hHpsd _) (congr_ne_zero hH0 hSdet)
  right
  rcases transfer_cokernel_negSign T Q S (fun u => u ⬝ᵥ (Q31Std *ᵥ u)) hSdet hSQ hstd with
    ⟨Λ, τ, hτ, hcok⟩ | ⟨Λ, τ, hτ, hcok⟩
  · exact Or.inl ⟨Λ, τ, hτ, rank_ge_two_of_cokernel_diag_pos2 T Λ Q P τ 1 (-1) hPdet hPQ hτ hcok, hcok⟩
  · exact Or.inr ⟨Λ, τ, hτ, rank_ge_two_of_cokernel_diag_pos2 (tensorT T) Λ Q P τ 1 (-1) hPdet hPQ hτ hcok, hcok⟩

/-- **Unconditional R1 `rank Φ = 3` Closure (R61 §4.4):**
Whenever `det(leafMatrix T x) = (x ⬝ᵥ Q *ᵥ x) * (x ⬝ᵥ H *ᵥ x)` with `Q` symmetric of
signature `(3, 1)` and `H` symmetric PSD of rank `3`, `HasRankLe T 8` holds unconditionally. -/
theorem r1_rankThree_cofactor_unconditional_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (h31 : IsSignature31 Q)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : H.rank = 3) : HasRankLe T 8 := by
  have hQdet : Q.det ≠ 0 := by
    obtain ⟨P, _, hPQ⟩ := h31; intro h0
    have h1 := congrArg Matrix.det hPQ
    simp [Matrix.det_mul, Matrix.det_transpose, h0, Matrix.det_diagonal, Fin.prod_univ_four] at h1
  have hH0 : H ≠ 0 := fun h0 => by rw [h0, Matrix.rank_zero] at hHrank; omega
  rcases extract_linear_cokernel_or_kernel_sig31 T Q H hdet hQ h31 hH hHpsd hH0 with
    hr8 | ⟨Λ, τ, hτ, hΛge, hcok⟩ | ⟨Λ, τ, hτ, hΛge, hcok⟩
  · exact hr8
  · exact theorem_R1_rankThree_cofactor_hasRankLe_eight T Q H hdet hQ hQdet hH hHpsd hHrank ⟨Λ, τ, hτ, hΛge, hcok⟩
  · simpa [tensorT] using hasRankLe_transpose
      (theorem_R1_rankThree_cofactor_hasRankLe_eight (tensorT T) Q H
        (fun x => by rw [leafMatrix_tensorT, Matrix.det_transpose, hdet]) hQ hQdet hH hHpsd hHrank
        ⟨Λ, τ, hτ, hΛge, hcok⟩)

/-! ### Section 4: Signature `(2, 2)` Real Segre Bidegree Extraction (R62 §§5.2–5.4) -/

private def Q22Std : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, 0, (2 : ℝ)⁻¹; 0, 0, -(2 : ℝ)⁻¹, 0; 0, -(2 : ℝ)⁻¹, 0, 0; (2 : ℝ)⁻¹, 0, 0, 0]

private theorem Q22Std_eval (x : Fin 4 → ℝ) : x ⬝ᵥ (Q22Std *ᵥ x) = x 0 * x 3 - x 1 * x 2 := by
  simp [Q22Std, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring

private theorem segreParam_on_quad :
    ∑ a : Fin 4, ∑ b : Fin 4, C (Q22Std a b) * segreParam a * segreParam b = 0 := by
  simp only [Fin.sum_univ_four, Q22Std, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, segreParam,
    map_zero, zero_mul, add_zero, zero_add, map_neg]; ring

private theorem quad_dvd_Q22Std (G : Matrix (Fin 4) (Fin 4) ℝ) (hG : G.IsSymm)
    (hvan : ∀ z : Fin 4 → ℝ, (fun j => MvPolynomial.eval z (segreParam j)) ⬝ᵥ
      (G *ᵥ fun j => MvPolynomial.eval z (segreParam j)) = 0) :
    ∃ c : ℝ, ∀ x : Fin 4 → ℝ, x ⬝ᵥ (G *ᵥ x) = c * (x 0 * x 3 - x 1 * x 2) := by
  have hsym (i j : Fin 4) : G j i = G i j := congrFun (congrFun hG.eq i) j
  have h00 := hvan ![1, 0, 1, 0]; have h11 := hvan ![1, 0, 0, 1]
  have h22 := hvan ![0, 1, 1, 0]; have h33 := hvan ![0, 1, 0, 1]
  have h01 := hvan ![1, 0, 1, 1]; have h02 := hvan ![1, 1, 1, 0]
  have h13 := hvan ![1, 1, 0, 1]; have h23 := hvan ![0, 1, 1, 1]; have h1111 := hvan ![1, 1, 1, 1]
  simp only [segreParam, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons,
    Matrix.tail_cons, map_mul, eval_X, hsym 0 1, hsym 0 2, hsym 0 3, hsym 1 2, hsym 1 3, hsym 2 3]
    at h00 h11 h22 h33 h01 h02 h13 h23 h1111
  refine ⟨2 * G 0 3, fun x => ?_⟩
  simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four,
    hsym 0 1, hsym 0 2, hsym 0 3, hsym 1 2, hsym 1 3, hsym 2 3]
  have e00 : G 0 0 = 0 := by linarith
  have e11 : G 1 1 = 0 := by linarith
  have e22 : G 2 2 = 0 := by linarith
  have e33 : G 3 3 = 0 := by linarith
  have e01 : G 0 1 = 0 := by linarith
  have e02 : G 0 2 = 0 := by linarith
  have e13 : G 1 3 = 0 := by linarith
  have e23 : G 2 3 = 0 := by linarith
  have e12 : G 1 2 = -G 0 3 := by linarith
  rw [e00, e11, e22, e33, e01, e02, e13, e23, e12]; ring

/-- **Signature `(2, 2)` Raw UFD Bidegree Factorization (R62 §5.2):**
In standard Segre coordinates `q(x) = x₀ x₃ - x₁ x₂`, whenever
`det(leafMatrix T x) = (x₀ x₃ - x₁ x₂) * (x ⬝ᵥ H *ᵥ x)` with nonzero symmetric PSD `H`,
`adj(M(ψ₂₂))` factors over `ℝ[s₀, s₁, t₀, t₁]` as `c · k · lᵀ` with `k, l` primitive
bihomogeneous of nonzero bidegrees summing with `e` to `(3, 3)`. Every real zero of `c`
yields a rank-≤-2 slice, and every complex zero of `c` annihilates the complexified adjugate. -/
theorem sig22_adjugate_bidegree_factorization
    (T : Tensor3 ℝ 4 4 4) (H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x 0 * x 3 - x 1 * x 2) * (x ⬝ᵥ (H *ᵥ x)))
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hH0 : H ≠ 0) :
    let A : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 4) ℝ) :=
      ∑ i : Fin 4, segreParam i • (T i).map C
    ∃ (c : MvPolynomial (Fin 4) ℝ) (k l : Fin 4 → MvPolynomial (Fin 4) ℝ)
      (a₁ a₂ b₁ b₂ e₁ e₂ : ℕ),
      c ≠ 0 ∧ Primitive4 k ∧ Primitive4 l ∧
      a₁ + b₁ + e₁ = 3 ∧ a₂ + b₂ + e₂ = 3 ∧ 0 < a₁ + a₂ ∧ 0 < b₁ + b₂ ∧
      IsWeightedHomogeneous bidegW1 c e₁ ∧ IsWeightedHomogeneous bidegW2 c e₂ ∧
      (∀ i, IsWeightedHomogeneous bidegW1 (k i) a₁ ∧ IsWeightedHomogeneous bidegW2 (k i) a₂) ∧
      (∀ j, IsWeightedHomogeneous bidegW1 (l j) b₁ ∧ IsWeightedHomogeneous bidegW2 (l j) b₂) ∧
      (∀ i j, A.adjugate i j = c * k i * l j) ∧ A *ᵥ k = 0 ∧ l ᵥ* A = 0 ∧
      (∀ z : Fin 4 → ℝ, MvPolynomial.eval z c = 0 →
        (leafMatrix T (fun j => MvPolynomial.eval z (segreParam j))).rank ≤ 2) ∧
      (∀ z : Fin 4 → ℂ, MvPolynomial.aeval z c = 0 →
        (∑ i : Fin 4, MvPolynomial.aeval z (segreParam i) • (T i).map Complex.ofRealHom).adjugate = 0) := by
  intro A
  let _ : GCDMonoid (MvPolynomial (Fin 4) ℝ) :=
    UniqueFactorizationMonoid.toGCDMonoid (MvPolynomial (Fin 4) ℝ)
  have hQsym : Q22Std.IsSymm := by ext i j; fin_cases i <;> fin_cases j <;> simp [Q22Std]
  have hQ0 : Q22Std ≠ 0 := fun h => by have := congrFun (congrFun h 0) 3; norm_num [Q22Std] at this
  have hdet' (x : Fin 4 → ℝ) : (leafMatrix T x).det = (x ⬝ᵥ (Q22Std *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)) := by
    rw [Q22Std_eval]; exact hdet x
  have hAdet : A.det = 0 :=
    leafMatrix_det_poly_zero_of_quad_zero (RingHom.id ℝ) T Q22Std H hdet' segreParam segreParam_on_quad
  let zBasis : Fin 4 → Fin 4 → ℝ := ![![1, 0, 1, 0], ![1, 0, 0, 1], ![0, 1, 1, 0], ![0, 1, 0, 1]]
  have hzBasis (r j : Fin 4) : MvPolynomial.eval (zBasis r) (segreParam j) = (Pi.single r (1 : ℝ) : Fin 4 → ℝ) j := by
    fin_cases r <;> fin_cases j <;> simp [zBasis, segreParam]
  obtain ⟨r, hrH⟩ := exists_psd_nonzero_on_basis H hH hHpsd hH0 1 (by simp)
  let pr : Fin 4 → ℝ := Pi.single r 1
  have hrH' : pr ⬝ᵥ (H *ᵥ pr) ≠ 0 := by
    rw [Matrix.transpose_one, Matrix.one_mulVec] at hrH; exact hrH
  have hprQ : pr ⬝ᵥ (Q22Std *ᵥ pr) = 0 := by rw [Q22Std_eval]; fin_cases r <;> simp [pr]
  have hprSmooth : Q22Std *ᵥ pr ≠ 0 := fun h0 => by
    fin_cases r
    · have := congrFun h0 3; simp [pr, Q22Std, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at this
    · have := congrFun h0 2; simp [pr, Q22Std, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at this
    · have := congrFun h0 1; simp [pr, Q22Std, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at this
    · have := congrFun h0 0; simp [pr, Q22Std, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at this
  have hprAdj := adjugate_ne_zero_of_smooth_quad_nonzero_psd T Q22Std H pr hdet' hQsym hprQ hprSmooth hrH'
  have hAadj : A.adjugate ≠ 0 := fun h0 => hprAdj <| by
    have hev := congrArg (MvPolynomial.eval (zBasis r)).mapMatrix h0
    rw [RingHom.map_adjugate, map_zero, leafMatrix_poly_eval_real] at hev
    rwa [show (fun i => MvPolynomial.eval (zBasis r) (segreParam i)) = pr from funext (hzBasis r)] at hev
  obtain ⟨c, k, l, hc0, hk_prim, hl_prim, hfac, hAk, hlA⟩ := factor_rankOne_adjugate_ufd A hAdet hAadj
  have hw_s (w : Fin 4 → ℕ) (h02 : w 0 + w 2 = 1) (h03 : w 0 + w 3 = 1)
      (h12 : w 1 + w 2 = 1) (h13 : w 1 + w 3 = 1) (j : Fin 4) : IsWeightedHomogeneous w (segreParam j) 1 := by
    fin_cases j
    · simpa [segreParam, h02] using (isWeightedHomogeneous_X ℝ w 0).mul (isWeightedHomogeneous_X ℝ w 2)
    · simpa [segreParam, h03] using (isWeightedHomogeneous_X ℝ w 0).mul (isWeightedHomogeneous_X ℝ w 3)
    · simpa [segreParam, h12] using (isWeightedHomogeneous_X ℝ w 1).mul (isWeightedHomogeneous_X ℝ w 2)
    · simpa [segreParam, h13] using (isWeightedHomogeneous_X ℝ w 1).mul (isWeightedHomogeneous_X ℝ w 3)
  have hA_bideg (w : Fin 4 → ℕ) (hw : ∀ j, IsWeightedHomogeneous w (segreParam j) 1) (i j : Fin 4) :
      IsWeightedHomogeneous w (A i j) 1 := by
    simp only [A, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
    exact IsWeightedHomogeneous.sum _ _ _ fun m _ => by simpa [mul_comm] using (hw m).C_mul (T m i j)
  obtain ⟨a₁, b₁, e₁, hsum1, hce1, hka1, hlb1⟩ := weighted_degrees_of_factorization bidegW1 3 A.adjugate
    (isWeightedHomogeneous_adjugate bidegW1 1 A (hA_bideg bidegW1 (hw_s bidegW1 rfl rfl rfl rfl)))
    c k l hc0 (primitive4_ne_zero hk_prim) (primitive4_ne_zero hl_prim) hfac
  obtain ⟨a₂, b₂, e₂, hsum2, hce2, hka2, hlb2⟩ := weighted_degrees_of_factorization bidegW2 3 A.adjugate
    (isWeightedHomogeneous_adjugate bidegW2 1 A (hA_bideg bidegW2 (hw_s bidegW2 rfl rfl rfl rfl)))
    c k l hc0 (primitive4_ne_zero hk_prim) (primitive4_ne_zero hl_prim) hfac
  have hno_const (U : Tensor3 ℝ 4 4 4) (hUdet : ∀ x, (leafMatrix U x).det = (x ⬝ᵥ (Q22Std *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
      (v : Fin 4 → MvPolynomial (Fin 4) ℝ) (hv0 : ∃ i, v i ≠ 0)
      (hv1 : ∀ i, IsWeightedHomogeneous bidegW1 (v i) 0) (hv2 : ∀ i, IsWeightedHomogeneous bidegW2 (v i) 0)
      (hvU : (∑ m : Fin 4, segreParam m • (U m).map C) *ᵥ v = 0) : False := by
    have hC (i : Fin 4) : v i = C ((v i).coeff 0) := eq_C_of_bideg00 (hv1 i) (hv2 i)
    let w : Fin 4 → ℝ := fun i => (v i).coeff 0; obtain ⟨idx, hidx⟩ := hv0
    have hw_ne : w ≠ 0 := fun hz => hidx (by
      have h0 : (v idx).coeff 0 = 0 := congrFun hz idx
      rw [hC idx, h0, map_zero])
    have hv_ev (s i : Fin 4) : MvPolynomial.eval (zBasis s) (v i) = w i := by rw [hC i, eval_C]
    refine not_const_kernel_on_basis U Q22Std H hUdet hQsym hQ0 hH hH0 1 (by simp) w hw_ne fun s => ?_
    ext m; have hev := congrArg (MvPolynomial.eval (zBasis s)) (congrFun hvU m)
    rw [Matrix.transpose_one, Matrix.one_mulVec]
    simp only [Matrix.mulVec, dotProduct, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
      map_sum, map_mul, hv_ev, hzBasis, eval_C, Matrix.map_apply, Pi.zero_apply, map_zero,
      leafMatrix, Finset.sum_mul] at hev ⊢
    exact hev
  have ha_pos : 0 < a₁ + a₂ := by
    by_contra h0; exact hno_const T hdet' k (primitive4_ne_zero hk_prim)
      ((show a₁ = 0 by omega) ▸ hka1) ((show a₂ = 0 by omega) ▸ hka2) hAk
  have hb_pos : 0 < b₁ + b₂ := by
    by_contra h0; exact hno_const (tensorT T) (fun x => by rw [leafMatrix_tensorT, Matrix.det_transpose, hdet'])
      l (primitive4_ne_zero hl_prim) ((show b₁ = 0 by omega) ▸ hlb1) ((show b₂ = 0 by omega) ▸ hlb2) (by
        funext m; simpa [tensorT, A, Matrix.mulVec, Matrix.vecMul, dotProduct, Matrix.sum_apply,
          Matrix.smul_apply, mul_comm] using congrFun hlA m)
  refine ⟨c, k, l, a₁, a₂, b₁, b₂, e₁, e₂, hc0, hk_prim, hl_prim, hsum1, hsum2, ha_pos, hb_pos,
    hce1, hce2, fun i => ⟨hka1 i, hka2 i⟩, fun j => ⟨hlb1 j, hlb2 j⟩, hfac, hAk, hlA, ?_, ?_⟩
  · intro z hzc; apply rank_le_two_of_adjugate_eq_zero
    rw [← leafMatrix_poly_eval_real T segreParam z, ← RingHom.map_adjugate]
    ext i j; simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.zero_apply]
    change MvPolynomial.eval z (A.adjugate i j) = 0
    rw [hfac i j, map_mul, map_mul, hzc, zero_mul, zero_mul]
  · intro z hzc
    let fz : MvPolynomial (Fin 4) ℝ →+* ℂ := (MvPolynomial.aeval z).toRingHom
    have hmat : fz.mapMatrix A =
        ∑ i : Fin 4, MvPolynomial.aeval z (segreParam i) • (T i).map Complex.ofRealHom := by
      ext a b; simp [A, fz, RingHom.mapMatrix_apply, Matrix.sum_apply]
    rw [← hmat, ← RingHom.map_adjugate]; ext i j
    simp only [RingHom.mapMatrix_apply, Matrix.map_apply, hfac i j, map_mul, fz,
      AlgHom.toRingHom_eq_coe, RingHom.coe_coe, hzc, zero_mul, Matrix.zero_apply]

private theorem odd_bideg1_real_root (c : MvPolynomial (Fin 4) ℝ) (e₁ e₂ : ℕ)
    (hc0 : c ≠ 0) (he1 : IsWeightedHomogeneous bidegW1 c e₁)
    (he2 : IsWeightedHomogeneous bidegW2 c e₂) (hodd : e₁ % 2 = 1) :
    ∃ z : Fin 4 → ℝ, (z 0 ≠ 0 ∨ z 1 ≠ 0) ∧ (z 2 ≠ 0 ∨ z 3 ≠ 0) ∧ MvPolynomial.eval z c = 0 := by
  obtain ⟨z₀, hz₀⟩ : ∃ z₀ : Fin 4 → ℝ, MvPolynomial.eval z₀ c ≠ 0 := by
    by_contra h; push Not at h; exact hc0 (MvPolynomial.funext fun z => by simpa using h z)
  let t₀ : ℝ := if e₂ = 0 then 1 else z₀ 2; let t₁ : ℝ := if e₂ = 0 then 0 else z₀ 3
  have ht_ne : t₀ ≠ 0 ∨ t₁ ≠ 0 := by
    by_cases h2 : e₂ = 0
    · left; simp [t₀, h2]
    · by_contra ht; push Not at ht; apply hz₀; rw [c.as_sum, map_sum]
      refine Finset.sum_eq_zero fun d hd => ?_
      have hw : d 2 + d 3 = e₂ := by
        simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW2, Fin.sum_univ_four] using he2 (mem_support_iff.mp hd)
      rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_four]
      have h20 : z₀ 2 = 0 := by simpa [t₀, h2] using ht.1
      have h30 : z₀ 3 = 0 := by simpa [t₁, h2] using ht.2
      rcases (show 0 < d 2 ∨ 0 < d 3 by omega) with h | h <;> simp [h20, h30, zero_pow (Nat.ne_of_gt h)]
  by_cases h01 : MvPolynomial.eval ![0, 1, t₀, t₁] c = 0
  · exact ⟨![0, 1, t₀, t₁], Or.inr one_ne_zero, ht_ne, h01⟩
  · let P : Polynomial ℝ := MvPolynomial.eval₂Hom Polynomial.C ![1, Polynomial.X, Polynomial.C t₀, Polynomial.C t₁] c
    have hP_eval (u : ℝ) : Polynomial.eval u P = MvPolynomial.eval ![1, u, t₀, t₁] c := by
      have hcomp : (Polynomial.evalRingHom u).comp
          (MvPolynomial.eval₂Hom Polynomial.C ![1, Polynomial.X, Polynomial.C t₀, Polynomial.C t₁]) =
          MvPolynomial.eval ![1, u, t₀, t₁] :=
        MvPolynomial.ringHom_ext (fun r => by simp) (fun i => by fin_cases i <;> simp)
      exact congrArg (fun f => f c) hcomp
    have hP_coeff (m : ℕ) : P.coeff m =
        ∑ d ∈ c.support, if d 1 = m then c.coeff d * t₀ ^ d 2 * t₁ ^ d 3 else 0 := by
      have hP_eq : P = ∑ d ∈ c.support, Polynomial.C (c.coeff d * t₀ ^ d 2 * t₁ ^ d 3) * Polynomial.X ^ d 1 := by
        conv_lhs => rw [show P = MvPolynomial.eval₂Hom Polynomial.C
          ![1, Polynomial.X, Polynomial.C t₀, Polynomial.C t₁] c from rfl, c.as_sum, map_sum]
        refine Finset.sum_congr rfl fun d _ => ?_
        rw [monomial_eq, map_mul, eval₂Hom_C, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_four]
        simp [map_mul, map_pow]; ring
      rw [hP_eq]
      change (Polynomial.lcoeff ℝ m) (∑ d ∈ c.support, Polynomial.C (c.coeff d * t₀ ^ d 2 * t₁ ^ d 3) * Polynomial.X ^ d 1) = _
      rw [map_sum]
      refine Finset.sum_congr rfl fun d _ => by
        change (Polynomial.C (c.coeff d * t₀ ^ d 2 * t₁ ^ d 3) * Polynomial.X ^ d 1).coeff m = _
        rw [Polynomial.coeff_C_mul_X_pow]; by_cases h : d 1 = m <;> [simp [h]; simp [h, Ne.symm h]]
    have hP_top : P.coeff e₁ ≠ 0 := by
      rw [hP_coeff e₁]
      have heq : (∑ d ∈ c.support, if d 1 = e₁ then c.coeff d * t₀ ^ d 2 * t₁ ^ d 3 else 0) =
          MvPolynomial.eval ![0, 1, t₀, t₁] c := by
        conv_rhs => rw [c.as_sum, map_sum]
        refine Finset.sum_congr rfl fun d hd => ?_
        have hw : d 0 + d 1 = e₁ := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW1, Fin.sum_univ_four] using he1 (mem_support_iff.mp hd)
        rw [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_four]
        by_cases h1 : d 1 = e₁
        · have h0 : d 0 = 0 := by omega
          simp [h1, h0]; ring
        · simp [h1, zero_pow (Nat.ne_of_gt (show 0 < d 0 by omega))]
      rwa [heq]
    have hP_deg : P.natDegree = e₁ := le_antisymm
      (Polynomial.natDegree_le_iff_coeff_eq_zero.mpr fun m hm => by
        rw [hP_coeff m]; refine Finset.sum_eq_zero fun d hd => ?_
        have hw : d 0 + d 1 = e₁ := by
          simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW1, Fin.sum_univ_four] using he1 (mem_support_iff.mp hd)
        simp [show d 1 ≠ m by omega])
      (Polynomial.le_natDegree_of_ne_zero hP_top)
    obtain ⟨u, hu⟩ := IsRealClosed.exists_isRoot_of_odd_natDegree (f := P) (by rw [hP_deg]; exact Nat.odd_iff.mpr hodd)
    exact ⟨![1, u, t₀, t₁], Or.inl one_ne_zero, ht_ne, by rw [← hP_eval u]; exact hu⟩

private theorem ruling_constant_kernel_of_bideg_d0 (T : Tensor3 ℝ 4 4 4)
    (k : Fin 4 → MvPolynomial (Fin 4) ℝ) (d : ℕ) (hd : 1 ≤ d) (hk_prim : Primitive4 k)
    (hk1 : ∀ i, IsWeightedHomogeneous bidegW1 (k i) d)
    (hk2 : ∀ i, IsWeightedHomogeneous bidegW2 (k i) 0)
    (hAk : (∑ i : Fin 4, segreParam i • (T i).map C) *ᵥ k = 0) : HasRankLe T 8 := by
  let eval1 (p : MvPolynomial (Fin 4) ℝ) : Polynomial ℝ :=
    MvPolynomial.eval₂Hom Polynomial.C ![1, Polynomial.X, 0, 0] p
  have heval1 (p : MvPolynomial (Fin 4) ℝ) (t : ℝ) :
      Polynomial.eval t (eval1 p) = MvPolynomial.eval ![1, t, 0, 0] p := by
    have hcomp : (Polynomial.evalRingHom t).comp
        (MvPolynomial.eval₂Hom Polynomial.C ![1, Polynomial.X, 0, 0]) =
        MvPolynomial.eval ![1, t, 0, 0] :=
      MvPolynomial.ringHom_ext (fun r => by simp) (fun i => by fin_cases i <;> simp)
    exact congrArg (fun f => f p) hcomp
  have hindep (p : MvPolynomial (Fin 4) ℝ) (hp2 : IsWeightedHomogeneous bidegW2 p 0) (s₀ s₁ t₀ t₁ : ℝ) :
      MvPolynomial.eval ![s₀, s₁, t₀, t₁] p = MvPolynomial.eval ![s₀, s₁, 0, 0] p := by
    conv_lhs => rw [p.as_sum, map_sum]
    conv_rhs => rw [p.as_sum, map_sum]
    refine Finset.sum_congr rfl fun m hm => ?_
    have hw : m 2 + m 3 = 0 := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW2, Fin.sum_univ_four] using hp2 (mem_support_iff.mp hm)
    simp [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_four,
      show m 2 = 0 by omega, show m 3 = 0 by omega]
  have hscale (p : MvPolynomial (Fin 4) ℝ) (hp1 : IsWeightedHomogeneous bidegW1 p d)
      (hp2 : IsWeightedHomogeneous bidegW2 p 0) (s₀ s₁ t₀ t₁ : ℝ) (hs0 : s₀ ≠ 0) :
      MvPolynomial.eval ![s₀, s₁, t₀, t₁] p = s₀ ^ d * MvPolynomial.eval ![1, s₁ / s₀, 0, 0] p := by
    rw [hindep p hp2 s₀ s₁ t₀ t₁]
    conv_lhs => rw [p.as_sum, map_sum]
    conv_rhs => rw [p.as_sum, map_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun m hm => ?_
    have hw1 : m 0 + m 1 = d := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW1, Fin.sum_univ_four] using hp1 (mem_support_iff.mp hm)
    have hw2 : m 2 + m 3 = 0 := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype, bidegW2, Fin.sum_univ_four] using hp2 (mem_support_iff.mp hm)
    simp only [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_four,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, show m 2 = 0 by omega, show m 3 = 0 by omega,
      pow_zero, mul_one, one_pow, one_mul]
    rw [div_pow, ← hw1, pow_add]; field_simp [hs0]
  have heval1_inj (p : MvPolynomial (Fin 4) ℝ) (hp1 : IsWeightedHomogeneous bidegW1 p d)
      (hp2 : IsWeightedHomogeneous bidegW2 p 0) (h0 : eval1 p = 0) : p = 0 := by
    have hXp : (X 0 : MvPolynomial (Fin 4) ℝ) * p = 0 := MvPolynomial.funext fun z => by
      simp only [map_mul, eval_X, map_zero]
      by_cases hz0 : z 0 = 0
      · simp [hz0]
      · have hz_eq : z = ![z 0, z 1, z 2, z 3] := by ext i; fin_cases i <;> rfl
        rw [hz_eq, hscale p hp1 hp2 (z 0) (z 1) (z 2) (z 3) hz0, ← heval1, h0, Polynomial.eval_zero, mul_zero, mul_zero]
    exact (mul_eq_zero.mp hXp).resolve_left (X_ne_zero 0)
  let f (t : ℝ) : Fin 4 → ℝ := fun i => MvPolynomial.eval ![1, t, 0, 0] (k i)
  obtain ⟨i₀, hi₀⟩ := primitive4_ne_zero hk_prim
  have hki0_ne : eval1 (k i₀) ≠ 0 := fun hz => hi₀ (heval1_inj (k i₀) (hk1 i₀) (hk2 i₀) hz)
  let zeroSet : Finset ℝ := (eval1 (k i₀)).roots.toFinset
  have hnot_zero (t : ℝ) (ht : t ∉ zeroSet) : f t ≠ 0 := fun h0 => ht <|
    Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hki0_ne).mpr (by rw [Polynomial.IsRoot.def, heval1]; exact congrFun h0 i₀))
  have hbad_fin (t₁ : ℝ) : ∃ F : Finset ℝ, ∀ t₂ : ℝ, (∃ c : ℝ, f t₂ = c • f t₁) → f t₁ ≠ 0 → t₂ ∈ F := by
    by_cases hf1 : f t₁ = 0
    · exact ⟨∅, fun _ _ h => absurd hf1 h⟩
    · obtain ⟨j₀, hj₀⟩ : ∃ j₀, f t₁ j₀ ≠ 0 := Function.ne_iff.mp hf1
      have hex_i : ∃ i, eval1 (C (f t₁ j₀) * k i - C (f t₁ i) * k j₀) ≠ 0 := by
        by_contra hall; push Not at hall
        have hlin (i : Fin 4) : C (f t₁ j₀) * k i = C (f t₁ i) * k j₀ := sub_eq_zero.mp <| by
          refine heval1_inj _ ?_ ?_ (hall i)
          · rw [sub_eq_add_neg, ← neg_mul, ← map_neg C]; exact ((hk1 i).C_mul _).add ((hk1 j₀).C_mul _)
          · rw [sub_eq_add_neg, ← neg_mul, ← map_neg C]; exact ((hk2 i).C_mul _).add ((hk2 j₀).C_mul _)
        have hdvd (i : Fin 4) : k j₀ ∣ k i := ⟨C (f t₁ i / f t₁ j₀), by
          apply mul_left_cancel₀ (show C (f t₁ j₀) ≠ 0 by simpa using hj₀)
          rw [hlin i, ← mul_assoc, mul_comm (C (f t₁ j₀)), mul_assoc, ← map_mul, mul_div_cancel₀ _ hj₀, mul_comm]⟩
        obtain ⟨α, hα0, hαC⟩ := isUnit_mvPolynomial_eq_C (hk_prim (k j₀) hdvd)
        have hd0 : d = 0 := isWeightedHomogeneous_unique (by rw [hαC]; simpa using hα0)
          (hk1 j₀) (by rw [hαC]; exact isWeightedHomogeneous_C bidegW1 α)
        omega
      obtain ⟨i₁, hi₁⟩ := hex_i
      refine ⟨(eval1 (C (f t₁ j₀) * k i₁ - C (f t₁ i₁) * k j₀)).roots.toFinset, fun t₂ ⟨c, hc⟩ _ => ?_⟩
      refine Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hi₁).mpr ?_)
      rw [Polynomial.IsRoot.def, heval1]; simp only [map_sub, map_mul, eval_C]
      have hc1 := congrFun hc i₁; have hc2 := congrFun hc j₀
      simp only [Pi.smul_apply, smul_eq_mul] at hc1 hc2
      change f t₁ j₀ * f t₂ i₁ - f t₁ i₁ * f t₂ j₀ = 0; rw [hc1, hc2]; ring
  choose badSet hbadSet using hbad_fin
  have hpick (F : Finset ℝ) : ∃ x : ℝ, x ∉ F := by
    obtain ⟨x, hx⟩ := Set.Infinite.nonempty (Set.infinite_univ.sdiff (Finset.finite_toSet F))
    exact ⟨x, by simpa using hx.2⟩
  let pick (F : Finset ℝ) : ℝ := Classical.choose (hpick F)
  have hpick_spec (F : Finset ℝ) : pick F ∉ F := Classical.choose_spec (hpick F)
  let seqList : ℕ → List ℝ := Nat.rec [] fun _ L => pick (zeroSet ∪ L.toFinset.biUnion badSet) :: L
  let t : ℕ → ℝ := fun n => pick (zeroSet ∪ (seqList n).toFinset.biUnion badSet)
  have ht_ne0 (n : ℕ) : f (t n) ≠ 0 := hnot_zero (t n) fun h => hpick_spec _ (Finset.mem_union_left _ h)
  have ht_mem (m n : ℕ) (hmn : m < n) : t m ∈ seqList n := by
    induction n with
    | zero => omega
    | succ n ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hmn with hlt | rfl
      · exact List.mem_cons_of_mem _ (ih hlt)
      · exact List.mem_cons_self
  have ht_nonprop (m n : ℕ) (hmn : m ≠ n) (c : ℝ) : f (t n) ≠ c • f (t m) := fun h => by
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · exact hpick_spec (zeroSet ∪ (seqList n).toFinset.biUnion badSet)
        (Finset.mem_union_right _ (Finset.mem_biUnion.mpr
          ⟨t m, List.mem_toFinset.mpr (ht_mem m n hlt), hbadSet (t m) (t n) ⟨c, h⟩ (ht_ne0 m)⟩))
    · have hc0 : c ≠ 0 := fun hc => ht_ne0 n (by simpa [hc] using h)
      exact hpick_spec (zeroSet ∪ (seqList m).toFinset.biUnion badSet)
        (Finset.mem_union_right _ (Finset.mem_biUnion.mpr
          ⟨t n, List.mem_toFinset.mpr (ht_mem n m hgt),
           hbadSet (t n) (t m) ⟨c⁻¹, by rw [h, inv_smul_smul₀ hc0]⟩ (ht_ne0 n)⟩))
  have hinj : Function.Injective (fun n => f (t n)) := fun m n h => by
    by_contra hne; exact ht_nonprop m n hne 1 (by simpa using h.symm)
  refine r2_ruling_constant_kernel_hasRankLe_eight T (Set.range (fun n => f (t n)))
    (Set.infinite_range_of_injective hinj)
    (by rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne c; exact ht_nonprop m n (fun h => hne (by rw [h])) c) ?_
  rintro _ ⟨n, rfl⟩
  refine ⟨![1, 0, t n, 0], ![0, 1, 0, t n], ?_, ?_, ?_⟩
  · rw [Fintype.linearIndependent_iff]; intro g hg
    have h0 := congrFun hg 0; have h1 := congrFun hg 1
    simp [Fin.sum_univ_two] at h0 h1; intro i; fin_cases i <;> assumption
  · ext m; have hev := congrArg (MvPolynomial.eval ![1, t n, 1, 0]) (congrFun hAk m)
    simp only [Matrix.mulVec, dotProduct, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
      map_add, map_mul, eval_C, eval_X, segreParam, leafMatrix, Matrix.map_apply, Pi.zero_apply,
      map_zero, hindep _ (hk2 _), f, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] at hev ⊢
    linarith
  · ext m; have hev := congrArg (MvPolynomial.eval ![1, t n, 0, 1]) (congrFun hAk m)
    simp only [Matrix.mulVec, dotProduct, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
      map_add, map_mul, eval_C, eval_X, segreParam, leafMatrix, Matrix.map_apply, Pi.zero_apply,
      map_zero, hindep _ (hk2 _), f, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] at hev ⊢
    linarith

private def swapST : MvPolynomial (Fin 4) ℝ →+* MvPolynomial (Fin 4) ℝ :=
  MvPolynomial.eval₂Hom ((C (σ := Fin 4)).comp (RingHom.id ℝ)) ![X 2, X 3, X 0, X 1]

private theorem swapST_invol (p : MvPolynomial (Fin 4) ℝ) : swapST (swapST p) = p := by
  have hcomp : swapST.comp swapST = RingHom.id _ :=
    MvPolynomial.ringHom_ext (fun r => by simp [swapST]) (fun i => by fin_cases i <;> simp [swapST])
  exact congrArg (fun f => f p) hcomp

private theorem ruling_constant_kernel_of_bideg_0d (T : Tensor3 ℝ 4 4 4)
    (k : Fin 4 → MvPolynomial (Fin 4) ℝ) (d : ℕ) (hd : 1 ≤ d) (hk_prim : Primitive4 k)
    (hk1 : ∀ i, IsWeightedHomogeneous bidegW1 (k i) 0)
    (hk2 : ∀ i, IsWeightedHomogeneous bidegW2 (k i) d)
    (hAk : (∑ i : Fin 4, segreParam i • (T i).map C) *ᵥ k = 0) : HasRankLe T 8 := by
  let Pswap : Matrix (Fin 4) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 0, 1, 0; 0, 1, 0, 0; 0, 0, 0, 1]
  have hPdet : Pswap.det ≠ 0 := by rw [det_fin4]; norm_num [Pswap]
  apply hasRankLe_of_sliceChange T Pswap hPdet
  refine ruling_constant_kernel_of_bideg_d0 (sliceChange T Pswap) (fun i => swapST (k i)) d hd ?_
    (fun i => (eval2_swap_bideg (RingHom.id ℝ) (hk1 i) (hk2 i)).1)
    (fun i => (eval2_swap_bideg (RingHom.id ℝ) (hk1 i) (hk2 i)).2) ?_
  · intro p hp
    have h1 : IsUnit (swapST p) := hk_prim (swapST p) fun i =>
      let ⟨q, hq⟩ := hp i; ⟨swapST q, by rw [← map_mul, ← hq, swapST_invol]⟩
    obtain ⟨u, hu⟩ := h1.exists_right_inv
    exact isUnit_iff_exists_inv.mpr ⟨swapST u, by rw [← swapST_invol p, ← map_mul, hu, map_one]⟩
  · funext m
    have hm := congrArg swapST (congrFun hAk m)
    have hTswap (i : Fin 4) : sliceChange T Pswap i = T (![0, 2, 1, 3] i) := by
      fin_cases i <;> simp [sliceChange, Pswap, leafMatrix, Matrix.mulVec_single, Fin.sum_univ_four]
    have hseg (i : Fin 4) : swapST (segreParam i) = segreParam (![0, 2, 1, 3] i) := by
      fin_cases i <;> simp [swapST, segreParam, mul_comm]
    simp only [Matrix.mulVec, dotProduct, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
      map_add, map_mul, Matrix.map_apply, hTswap, Pi.zero_apply, map_zero, Fin.sum_univ_four] at hm ⊢
    rw [hseg 0, hseg 1, hseg 2, hseg 3] at hm
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] at hm ⊢
    have hCswap (r : ℝ) : swapST (C r) = C r := by simp [swapST]
    simp only [hCswap] at hm
    linear_combination hm

/-- **Signature `(2, 2)` Bidegree & Rank-≤-2 Extraction (R62 §§5.2–5.4):**
For any real quadric `Q` of split signature `(2, 2)` and nonzero symmetric PSD `H`,
UFD factorization in real Segre coordinates extracts one of:
1. `HasRankLe T 8` (from any ruling-constant `(d, 0)` or `(0, d)` kernel/cokernel, or `(0, 0)`),
2. a real nonzero point `p` on `Q` with `(leafMatrix T p).rank ≤ 2` (including whenever
   `e₁` or `e₂` is odd),
3. a real linear cokernel `(Λ, τ)` for `T` (`τ ≠ 0, 2 ≤ Λ.rank`, from `b = (1, 1)`),
4. a real linear cokernel `(Λ, τ)` for `Tᵀ` (`τ ≠ 0, 2 ≤ Λ.rank`, from `a = (1, 1)`), or
5. `Sig22OddBidegree T Q` (`e = (0, 0)` and `{(a₁, a₂), (b₁, b₂)} = {(1, 2), (2, 1)}`). -/
theorem extract_bidegree_or_rank2_sig22
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (h22 : IsSignature22 Q)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hH0 : H ≠ 0) :
    HasRankLe T 8 ∨
    (∃ p : Fin 4 → ℝ, p ≠ 0 ∧ p ⬝ᵥ (Q *ᵥ p) = 0 ∧ (leafMatrix T p).rank ≤ 2) ∨
    (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ 2 ≤ Λ.rank ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) ∨
    (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ 2 ≤ Λ.rank ∧
        ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix (fun k => (T k)ᵀ) x = (x ⬝ᵥ (Q *ᵥ x)) • τ) ∨
    Sig22OddBidegree T Q := by
  let _ := hQ; obtain ⟨P, hPdet, hPQ⟩ := h22
  let Cmat : Matrix (Fin 4) (Fin 4) ℝ :=
    !![(2 : ℝ)⁻¹, 0, 0, (2 : ℝ)⁻¹; 0, -(2 : ℝ)⁻¹, (2 : ℝ)⁻¹, 0;
       -(2 : ℝ)⁻¹, 0, 0, (2 : ℝ)⁻¹; 0, (2 : ℝ)⁻¹, (2 : ℝ)⁻¹, 0]
  have hCdet : Cmat.det ≠ 0 := by rw [det_fin4]; norm_num [Cmat]
  let S := P * Cmat
  have hSdet : S.det ≠ 0 := by rw [Matrix.det_mul]; exact mul_ne_zero hPdet hCdet
  have hSQ (u : Fin 4 → ℝ) : (S *ᵥ u) ⬝ᵥ (Q *ᵥ (S *ᵥ u)) = u 0 * u 3 - u 1 * u 2 := by
    have h1 : (S *ᵥ u) ⬝ᵥ (Q *ᵥ (S *ᵥ u)) = (Cmat *ᵥ u) ⬝ᵥ (Matrix.diagonal ![1, 1, -1, -1] *ᵥ (Cmat *ᵥ u)) := by
      rw [← hPQ, congr_quad, ← Matrix.mulVec_mulVec]
    rw [h1]; simp [Cmat, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
  let T' := sliceChange T S; let H' := Sᵀ * H * S
  have hT'det (u : Fin 4 → ℝ) : (leafMatrix T' u).det = (u 0 * u 3 - u 1 * u 2) * (u ⬝ᵥ (H' *ᵥ u)) := by
    rw [leafMatrix_sliceChange, hdet, hSQ u, congr_quad H S u]
  obtain ⟨c, k, l, a₁, a₂, b₁, b₂, e₁, e₂, hc0, hk_prim, hl_prim, hsum1, hsum2, ha_pos, hb_pos,
    hce1, hce2, hka, hlb, hfac, hAk, hlA, hc_real, _⟩ :=
    sig22_adjugate_bidegree_factorization T' H' hT'det (congr_isSymm hH S)
      (fun u => by rw [congr_quad H S u]; exact hHpsd _) (congr_ne_zero hH0 hSdet)
  have hrank2_of_root (z : Fin 4 → ℝ) (hs : z 0 ≠ 0 ∨ z 1 ≠ 0) (ht : z 2 ≠ 0 ∨ z 3 ≠ 0)
      (hzc : MvPolynomial.eval z c = 0) :
      ∃ p : Fin 4 → ℝ, p ≠ 0 ∧ p ⬝ᵥ (Q *ᵥ p) = 0 ∧ (leafMatrix T p).rank ≤ 2 := by
    let u : Fin 4 → ℝ := fun j => MvPolynomial.eval z (segreParam j)
    have hu_ne : u ≠ 0 := fun hz => by
      rcases hs with h0 | h1 <;> rcases ht with h2 | h3
      · exact mul_ne_zero h0 h2 (by simpa [u, segreParam] using congrFun hz 0)
      · exact mul_ne_zero h0 h3 (by simpa [u, segreParam] using congrFun hz 1)
      · exact mul_ne_zero h1 h2 (by simpa [u, segreParam] using congrFun hz 2)
      · exact mul_ne_zero h1 h3 (by simpa [u, segreParam] using congrFun hz 3)
    refine ⟨S *ᵥ u, fun h0 => hSdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨u, hu_ne, h0⟩), ?_, ?_⟩
    · rw [hSQ u]; simp [u, segreParam]; ring
    · rw [← leafMatrix_sliceChange]; exact hc_real z hzc
  by_cases he1_odd : e₁ % 2 = 1
  · obtain ⟨z, hs, ht, hzc⟩ := odd_bideg1_real_root c e₁ e₂ hc0 hce1 hce2 he1_odd
    exact Or.inr (Or.inl (hrank2_of_root z hs ht hzc))
  by_cases he2_odd : e₂ % 2 = 1
  · have hcs0 : swapST c ≠ 0 := fun h0 => hc0 (by rw [← swapST_invol c, h0, map_zero])
    obtain ⟨z, hs, ht, hzc⟩ := odd_bideg1_real_root (swapST c) e₂ e₁ hcs0
      (eval2_swap_bideg (RingHom.id ℝ) hce1 hce2).1 (eval2_swap_bideg (RingHom.id ℝ) hce1 hce2).2 he2_odd
    have hzc' : MvPolynomial.eval ![z 2, z 3, z 0, z 1] c = 0 := by
      have hcomp : (MvPolynomial.eval z).comp swapST = MvPolynomial.eval ![z 2, z 3, z 0, z 1] :=
        MvPolynomial.ringHom_ext (fun r => by simp [swapST]) (fun i => by fin_cases i <;> simp [swapST])
      exact (congrArg (fun f => f c) hcomp).symm.trans hzc
    exact Or.inr (Or.inl (hrank2_of_root ![z 2, z 3, z 0, z 1] ht hs hzc'))
  by_cases ha2 : a₂ = 0
  · exact Or.inl (hasRankLe_of_sliceChange T S hSdet
      (ruling_constant_kernel_of_bideg_d0 T' k a₁ (by omega) hk_prim (fun i => (hka i).1) (fun i => ha2 ▸ (hka i).2) hAk))
  by_cases ha1 : a₁ = 0
  · exact Or.inl (hasRankLe_of_sliceChange T S hSdet
      (ruling_constant_kernel_of_bideg_0d T' k a₂ (by omega) hk_prim (fun i => ha1 ▸ (hka i).1) (fun i => (hka i).2) hAk))
  have hUT'l : (∑ i : Fin 4, segreParam i • (tensorT T' i).map C) *ᵥ l = 0 := by
    funext m; simpa [tensorT, Matrix.mulVec, Matrix.vecMul, dotProduct, Matrix.sum_apply,
      Matrix.smul_apply, mul_comm] using congrFun hlA m
  by_cases hb2 : b₂ = 0
  · exact Or.inl (hasRankLe_of_sliceChange T S hSdet (by
      simpa [tensorT] using hasRankLe_transpose
        (ruling_constant_kernel_of_bideg_d0 (tensorT T') l b₁ (by omega) hl_prim (fun j => (hlb j).1) (fun j => hb2 ▸ (hlb j).2) hUT'l)))
  by_cases hb1 : b₁ = 0
  · exact Or.inl (hasRankLe_of_sliceChange T S hSdet (by
      simpa [tensorT] using hasRankLe_transpose
        (ruling_constant_kernel_of_bideg_0d (tensorT T') l b₂ (by omega) hl_prim (fun j => hb1 ▸ (hlb j).1) (fun j => (hlb j).2) hUT'l)))
  have hQsym22 : Q22Std.IsSymm := by ext i j; fin_cases i <;> fin_cases j <;> simp [Q22Std]
  have hQ022 : Q22Std ≠ 0 := fun h => by have := congrFun (congrFun h 0) 3; norm_num [Q22Std] at this
  have hdesc22 (U : Tensor3 ℝ 4 4 4) (hUdet : ∀ u, (leafMatrix U u).det = (u ⬝ᵥ (Q22Std *ᵥ u)) * (u ⬝ᵥ (H' *ᵥ u)))
      (v : Fin 4 → MvPolynomial (Fin 4) ℝ) (hv0 : ∃ i, v i ≠ 0)
      (hv1 : ∀ i, IsWeightedHomogeneous bidegW1 (v i) 1) (hv2 : ∀ i, IsWeightedHomogeneous bidegW2 (v i) 1)
      (hvU : v ᵥ* (∑ m : Fin 4, segreParam m • (U m).map C) = 0) :
      ∃ (Λ' : Matrix (Fin 4) (Fin 4) ℝ) (τ' : Fin 4 → ℝ),
        τ' ≠ 0 ∧ ∀ u, (Λ' *ᵥ u) ᵥ* leafMatrix U u = (u 0 * u 3 - u 1 * u 2) • τ' := by
    let d02 : Fin 4 →₀ ℕ := Finsupp.single 0 1 + Finsupp.single 2 1
    let d03 : Fin 4 →₀ ℕ := Finsupp.single 0 1 + Finsupp.single 3 1
    let d12 : Fin 4 →₀ ℕ := Finsupp.single 1 1 + Finsupp.single 2 1
    let d13 : Fin 4 →₀ ℕ := Finsupp.single 1 1 + Finsupp.single 3 1
    let Λ' : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of fun i => ![(v i).coeff d02, (v i).coeff d03, (v i).coeff d12, (v i).coeff d13]
    have hv_eq (i : Fin 4) : v i = ∑ m : Fin 4, C (Λ' i m) * segreParam m := by
      rw [Fin.sum_univ_four]; simpa [Λ', segreParam, d02, d03, d12, d13] using bideg11_expand (v i) (hv1 i) (hv2 i)
    obtain ⟨idx, hidx⟩ := hv0
    have hΛ'_ne : Λ' ≠ 0 := fun h0 => hidx (by rw [hv_eq idx]; simp [h0])
    have hvan (z : Fin 4 → ℝ) (j : Fin 4) :
        ((Λ' *ᵥ fun m => MvPolynomial.eval z (segreParam m)) ᵥ*
          leafMatrix U (fun m => MvPolynomial.eval z (segreParam m))) j = 0 := by
      have hev := congrArg (MvPolynomial.eval z) (congrFun hvU j)
      simpa [Matrix.vecMul, Matrix.mulVec, dotProduct, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
        map_sum, map_mul, hv_eq, eval_C, leafMatrix, Finset.sum_mul, Finset.mul_sum,
        mul_comm, mul_left_comm, mul_assoc] using hev
    have hcol (j : Fin 4) : ∃ r : ℝ, ∀ u, ((Λ' *ᵥ u) ᵥ* leafMatrix U u) j = r * (u 0 * u 3 - u 1 * u 2) := by
      obtain ⟨r, hr⟩ := quad_dvd_Q22Std (quadOfCokernelCol U Λ' j) (quadOfCokernelCol_isSymm U Λ' j)
        fun z => by rw [quadOfCokernelCol_eval]; exact hvan z j
      exact ⟨r, fun u => by rw [← quadOfCokernelCol_eval, hr u]⟩
    choose τ' hτ' using hcol
    have hcok : ∀ u, (Λ' *ᵥ u) ᵥ* leafMatrix U u = (u 0 * u 3 - u 1 * u 2) • τ' := fun u => by
      ext j; simp [hτ' j u, mul_comm]
    refine ⟨Λ', τ', tau_ne_zero_of_linear_cokernel U Λ' Q22Std H' τ' hUdet hQsym22 hQ022
      (congr_isSymm hH S) (congr_ne_zero hH0 hSdet) hΛ'_ne (fun u => by rw [Q22Std_eval]; exact hcok u), hcok⟩
  have hcases : (b₁ = 1 ∧ b₂ = 1) ∨ (a₁ = 1 ∧ a₂ = 1) ∨
      (e₁ = 0 ∧ e₂ = 0 ∧ ((a₁ = 1 ∧ a₂ = 2 ∧ b₁ = 2 ∧ b₂ = 1) ∨ (a₁ = 2 ∧ a₂ = 1 ∧ b₁ = 1 ∧ b₂ = 2))) := by
    omega
  rcases hcases with ⟨hb1', hb2'⟩ | ⟨ha1', ha2'⟩ | ⟨he10, he20, hodd_bi⟩
  · obtain ⟨Λ', τ', hτ', hcok'⟩ := hdesc22 T' (fun u => by rw [Q22Std_eval]; exact hT'det u) l
      (primitive4_ne_zero hl_prim) (fun j => hb1' ▸ (hlb j).1) (fun j => hb2' ▸ (hlb j).2) hlA
    obtain ⟨Λ, τ, hτ, hcok⟩ := transfer_cokernel_from_sliceChange T Q S Λ' τ' 1 hSdet one_ne_zero hτ'
      (fun u => u 0 * u 3 - u 1 * u 2) (fun u => by rw [one_mul]; exact hSQ u) hcok'
    exact Or.inr (Or.inr (Or.inl ⟨Λ, τ, hτ,
      rank_ge_two_of_cokernel_diag_pos2 T Λ Q P τ (-1) (-1) hPdet hPQ hτ hcok, hcok⟩))
  · have hUT_sc (u : Fin 4 → ℝ) : leafMatrix (sliceChange (tensorT T) S) u = (leafMatrix T' u)ᵀ := by
      rw [leafMatrix_sliceChange, leafMatrix_sliceChange, leafMatrix_tensorT]
    obtain ⟨Λ', τ', hτ', hcok'⟩ := hdesc22 (sliceChange (tensorT T) S)
      (fun u => by rw [hUT_sc, Matrix.det_transpose, Q22Std_eval]; exact hT'det u) k
      (primitive4_ne_zero hk_prim) (fun i => ha1' ▸ (hka i).1) (fun i => ha2' ▸ (hka i).2) (by
        funext m; have hU_eq (i : Fin 4) : sliceChange (tensorT T) S i = (T' i)ᵀ := by
          simp [sliceChange, tensorT, T', leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]
        simpa [hU_eq, Matrix.vecMul, Matrix.mulVec, dotProduct, Matrix.sum_apply, Matrix.smul_apply,
          mul_comm] using congrFun hAk m)
    obtain ⟨Λ, τ, hτ, hcok⟩ := transfer_cokernel_from_sliceChange (tensorT T) Q S Λ' τ' 1 hSdet one_ne_zero hτ'
      (fun u => u 0 * u 3 - u 1 * u 2) (fun u => by rw [one_mul]; exact hSQ u) hcok'
    exact Or.inr (Or.inr (Or.inr (Or.inl ⟨Λ, τ, hτ,
      rank_ge_two_of_cokernel_diag_pos2 (tensorT T) Λ Q P τ (-1) (-1) hPdet hPQ hτ hcok, hcok⟩)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨S, hSdet, hSQ, c, k, l, a₁, a₂, b₁, b₂, hc0, hk_prim, hl_prim,
      hodd_bi, he10 ▸ hce1, he20 ▸ hce2, hka, hlb, hfac⟩)))

/-- **R2 `rank Φ = 3` Closure Modulo Parity (R62 §§5.2–5.3):**
Combining `extract_bidegree_or_rank2_sig22` with `r2_rankThree_cofactor_cases_hasRankLe_eight`,
if there is no real rank-2 point on `Q` and `Sig22OddBidegree T Q` is excluded, then `HasRankLe T 8`. -/
theorem r2_rankThree_cofactor_of_no_odd_bidegree_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (h22 : IsSignature22 Q)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : H.rank = 3)
    (hno_r2 : ∀ p : Fin 4 → ℝ, p ≠ 0 → p ⬝ᵥ (Q *ᵥ p) = 0 → (leafMatrix T p).rank ≠ 2)
    (hno_odd : ¬ Sig22OddBidegree T Q) : HasRankLe T 8 := by
  have hQdet : Q.det ≠ 0 := by
    obtain ⟨P, _, hPQ⟩ := h22; intro h0
    have h1 := congrArg Matrix.det hPQ
    simp [Matrix.det_mul, Matrix.det_transpose, h0, Matrix.det_diagonal, Fin.prod_univ_four] at h1
  have hH0 : H ≠ 0 := fun h0 => by rw [h0, Matrix.rank_zero] at hHrank; omega
  rcases extract_bidegree_or_rank2_sig22 T Q H hdet hQ h22 hH hHpsd hH0 with
    hr8 | ⟨p, hp0, hpQ, hpr⟩ | ⟨Λ, τ, hτ, _, hcok⟩ | ⟨Λ, τ, hτ, _, hcok⟩ | hodd
  · exact hr8
  · exact r2_rankThree_cofactor_cases_hasRankLe_eight T Q H hdet hQ hQdet hH hHpsd hHrank
      (Or.inr (Or.inr (Or.inr (Or.inr ⟨p, hp0, by have := hno_r2 p hp0 hpQ; omega⟩))))
  · exact r2_rankThree_cofactor_cases_hasRankLe_eight T Q H hdet hQ hQdet hH hHpsd hHrank
      (Or.inl ⟨Λ, τ, hτ, hcok⟩)
  · exact r2_rankThree_cofactor_cases_hasRankLe_eight T Q H hdet hQ hQdet hH hHpsd hHrank
      (Or.inr (Or.inl ⟨Λ, τ, hτ, fun x => by
        have h1 := hcok x; rw [show leafMatrix (fun k => (T k)ᵀ) x = (leafMatrix T x)ᵀ from
          leafMatrix_tensorT T x, Matrix.vecMul_transpose] at h1; exact h1⟩))
  · exact absurd hodd hno_odd

/-! ### Section 5: Signature `(2, 1, 0)` Real Cone Extraction (R62 §6.3) -/

private def coneW : Fin 3 → ℕ := ![1, 1, 2]

private def coneParam : Fin 4 → MvPolynomial (Fin 3) ℝ :=
  ![X 0 ^ 2, X 0 * X 1, X 1 ^ 2, X 2]

private def Q210Std : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, (2 : ℝ)⁻¹, 0; 0, -1, 0, 0; (2 : ℝ)⁻¹, 0, 0, 0; 0, 0, 0, 0]

private theorem Q210Std_eval (x : Fin 4 → ℝ) : x ⬝ᵥ (Q210Std *ᵥ x) = x 0 * x 2 - x 1 ^ 2 := by
  simp [Q210Std, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring

private theorem coneParam_on_quad :
    ∑ a : Fin 4, ∑ b : Fin 4, C (Q210Std a b) * coneParam a * coneParam b = 0 := by
  apply MvPolynomial.funext; intro z
  simp [Fin.sum_univ_four, Q210Std, coneParam]; ring

private theorem coneW_even_of_eval_vertex {f : MvPolynomial (Fin 3) ℝ} {d : ℕ}
    (hf : IsWeightedHomogeneous coneW f d) (hv : MvPolynomial.eval ![0, 0, 1] f ≠ 0) : d % 2 = 0 := by
  have hex : ∃ m ∈ f.support, MvPolynomial.eval ![0, 0, 1] (monomial m (f.coeff m)) ≠ 0 := by
    by_contra hall; push Not at hall
    exact hv (by rw [f.as_sum, map_sum]; exact Finset.sum_eq_zero hall)
  obtain ⟨m, hm, hm0⟩ := hex
  have hm00 : m 0 = 0 := by
    by_contra h; apply hm0
    simp [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three, zero_pow h]
  have hm01 : m 1 = 0 := by
    by_contra h; apply hm0
    simp [eval_monomial, Finsupp.prod_fintype _ _ (fun _ => pow_zero _), Fin.prod_univ_three, zero_pow h]
  have hwd : m 0 + m 1 + m 2 * 2 = d := by
    simpa [Finsupp.weight_apply, Finsupp.sum_fintype, coneW, Fin.sum_univ_three] using hf (mem_support_iff.mp hm)
  omega

private theorem coneW2_expand (f : MvPolynomial (Fin 3) ℝ) (hf : IsWeightedHomogeneous coneW f 2) :
    ∃ a : Fin 4 → ℝ, f = ∑ j : Fin 4, C (a j) * coneParam j := by
  let d0 : Fin 3 →₀ ℕ := Finsupp.single 0 2
  let d1 : Fin 3 →₀ ℕ := Finsupp.single 0 1 + Finsupp.single 1 1
  let d2 : Fin 3 →₀ ℕ := Finsupp.single 1 2
  let d3 : Fin 3 →₀ ℕ := Finsupp.single 2 1
  refine ⟨![f.coeff d0, f.coeff d1, f.coeff d2, f.coeff d3], ?_⟩
  rw [Fin.sum_univ_four]
  simp only [coneParam, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
  have hm0 : C (f.coeff d0) * (X 0 : MvPolynomial (Fin 3) ℝ) ^ 2 = monomial d0 (f.coeff d0) := by
    rw [X, monomial_pow, C_mul_monomial, one_pow, mul_one]; simp [d0]
  have hm1 : C (f.coeff d1) * (X 0 * X 1 : MvPolynomial (Fin 3) ℝ) = monomial d1 (f.coeff d1) := by
    rw [X, X, monomial_mul_monomial, C_mul_monomial, mul_one, mul_one]
  have hm2 : C (f.coeff d2) * (X 1 : MvPolynomial (Fin 3) ℝ) ^ 2 = monomial d2 (f.coeff d2) := by
    rw [X, monomial_pow, C_mul_monomial, one_pow, mul_one]; simp [d2]
  have hm3 : C (f.coeff d3) * (X 2 : MvPolynomial (Fin 3) ℝ) = monomial d3 (f.coeff d3) := by
    rw [X, C_mul_monomial, mul_one]
  rw [hm0, hm1, hm2, hm3]
  have h01 : d1 ≠ d0 := fun e => by have := congrArg (· 1) e; simp [d0, d1] at this
  have h02 : d2 ≠ d0 := fun e => by have := congrArg (· 1) e; simp [d0, d2] at this
  have h03 : d3 ≠ d0 := fun e => by have := congrArg (· 2) e; simp [d0, d3] at this
  have h12 : d2 ≠ d1 := fun e => by have := congrArg (· 0) e; simp [d1, d2] at this
  have h13 : d3 ≠ d1 := fun e => by have := congrArg (· 2) e; simp [d1, d3] at this
  have h23 : d3 ≠ d2 := fun e => by have := congrArg (· 2) e; simp [d2, d3] at this
  apply MvPolynomial.ext; intro m
  simp only [coeff_add_apply, coeff_monomial]
  by_cases e0 : d0 = m
  · subst e0; simp [h01, h02, h03]
  · by_cases e1 : d1 = m
    · subst e1; simp [e0, h12, h13]
    · by_cases e2 : d2 = m
      · subst e2; simp [e0, e1, h23]
      · by_cases e3 : d3 = m
        · subst e3; simp [e0, e1, e2]
        · simp only [e0, e1, e2, e3, ↓reduceIte, add_zero]
          by_contra hnz
          have hw : m 0 + m 1 + m 2 * 2 = 2 := by
            simpa [Finsupp.weight_apply, Finsupp.sum_fintype, coneW, Fin.sum_univ_three] using hf hnz
          rcases (show (m 0 = 2 ∧ m 1 = 0 ∧ m 2 = 0) ∨ (m 0 = 1 ∧ m 1 = 1 ∧ m 2 = 0) ∨
              (m 0 = 0 ∧ m 1 = 2 ∧ m 2 = 0) ∨ (m 0 = 0 ∧ m 1 = 0 ∧ m 2 = 1) by omega) with
            ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩ | ⟨a, b, c⟩
          · exact e0 (Finsupp.ext fun k => by fin_cases k <;> simp [d0, a, b, c])
          · exact e1 (Finsupp.ext fun k => by fin_cases k <;> simp [d1, a, b, c])
          · exact e2 (Finsupp.ext fun k => by fin_cases k <;> simp [d2, a, b, c])
          · exact e3 (Finsupp.ext fun k => by fin_cases k <;> simp [d3, a, b, c])

private theorem quad_dvd_Q210Std (G : Matrix (Fin 4) (Fin 4) ℝ) (hG : G.IsSymm)
    (hvan : ∀ z : Fin 3 → ℝ, (fun j => MvPolynomial.eval z (coneParam j)) ⬝ᵥ
      (G *ᵥ fun j => MvPolynomial.eval z (coneParam j)) = 0) :
    ∃ c : ℝ, ∀ x : Fin 4 → ℝ, x ⬝ᵥ (G *ᵥ x) = c * (x 0 * x 2 - x 1 ^ 2) := by
  have hsym (i j : Fin 4) : G j i = G i j := congrFun (congrFun hG.eq i) j
  have h00 := hvan ![1, 0, 0]; have h22 := hvan ![0, 1, 0]; have h33 := hvan ![0, 0, 1]
  have h03 := hvan ![1, 0, 1]; have h23 := hvan ![0, 1, 1]
  have hp1 := hvan ![1, 1, 0]; have hm1 := hvan ![1, -1, 0]
  have hp2 := hvan ![2, 1, 0]; have hm2 := hvan ![2, -1, 0]; have h111 := hvan ![1, 1, 1]
  simp only [coneParam, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons,
    Matrix.tail_cons, map_mul, map_pow, eval_X, hsym 0 1, hsym 0 2, hsym 0 3, hsym 1 2, hsym 1 3, hsym 2 3]
    at h00 h22 h33 h03 h23 hp1 hm1 hp2 hm2 h111
  refine ⟨2 * G 0 2, fun x => ?_⟩
  simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four,
    hsym 0 1, hsym 0 2, hsym 0 3, hsym 1 2, hsym 1 3, hsym 2 3]
  have e00 : G 0 0 = 0 := by linarith
  have e22 : G 2 2 = 0 := by linarith
  have e33 : G 3 3 = 0 := by linarith
  have e03 : G 0 3 = 0 := by linarith
  have e23 : G 2 3 = 0 := by linarith
  have e11 : G 1 1 = -2 * G 0 2 := by linarith
  have e01 : G 0 1 = 0 := by linarith
  have e12 : G 1 2 = 0 := by linarith
  have e13 : G 1 3 = 0 := by linarith
  rw [e00, e22, e33, e03, e23, e11, e01, e12, e13]; ring

private theorem sig210_std_extract (T : Tensor3 ℝ 4 4 4) (H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q210Std *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hH : H.IsSymm) (_hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hH0 : H ≠ 0) :
    (leafMatrix T ![0, 0, 0, 1]).rank ≤ 2 ∨
    (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q210Std *ᵥ x)) • τ) ∨
    (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix (tensorT T) x = (x ⬝ᵥ (Q210Std *ᵥ x)) • τ) := by
  by_cases hv_adj : (leafMatrix T ![0, 0, 0, 1]).adjugate = 0
  · exact Or.inl (rank_le_two_of_adjugate_eq_zero _ hv_adj)
  right
  let _ : GCDMonoid (MvPolynomial (Fin 3) ℝ) :=
    UniqueFactorizationMonoid.toGCDMonoid (MvPolynomial (Fin 3) ℝ)
  have hQsym : Q210Std.IsSymm := by ext i j; fin_cases i <;> fin_cases j <;> simp [Q210Std]
  have hQ0 : Q210Std ≠ 0 := fun h => by have := congrFun (congrFun h 1) 1; norm_num [Q210Std] at this
  let A : Matrix (Fin 4) (Fin 4) (MvPolynomial (Fin 3) ℝ) :=
    ∑ i : Fin 4, coneParam i • (T i).map C
  have hAdet : A.det = 0 :=
    leafMatrix_det_poly_zero_of_quad_zero (RingHom.id ℝ) T Q210Std H hdet coneParam coneParam_on_quad
  have hAadj_v : (MvPolynomial.eval ![0, 0, 1]).mapMatrix A.adjugate = (leafMatrix T ![0, 0, 0, 1]).adjugate := by
    rw [RingHom.map_adjugate, leafMatrix_poly_eval_real]; congr 1
    rw [show (fun i => MvPolynomial.eval ![0, 0, 1] (coneParam i)) = ![0, 0, 0, 1] by
      ext a; fin_cases a <;> simp [coneParam]]
  have hAadj : A.adjugate ≠ 0 := fun h0 => hv_adj (by rw [← hAadj_v, h0, map_zero])
  obtain ⟨c, k, l, hc0, hk_prim, hl_prim, hfac, hAk, hlA⟩ := factor_rankOne_adjugate_ufd A hAdet hAadj
  have hw_c (j : Fin 4) : IsWeightedHomogeneous coneW (coneParam j) 2 := by
    fin_cases j
    · change IsWeightedHomogeneous coneW ((X 0 : MvPolynomial (Fin 3) ℝ) ^ 2) 2
      rw [sq]; exact (isWeightedHomogeneous_X ℝ coneW 0).mul (isWeightedHomogeneous_X ℝ coneW 0)
    · change IsWeightedHomogeneous coneW ((X 0 : MvPolynomial (Fin 3) ℝ) * X 1) 2
      exact (isWeightedHomogeneous_X ℝ coneW 0).mul (isWeightedHomogeneous_X ℝ coneW 1)
    · change IsWeightedHomogeneous coneW ((X 1 : MvPolynomial (Fin 3) ℝ) ^ 2) 2
      rw [sq]; exact (isWeightedHomogeneous_X ℝ coneW 1).mul (isWeightedHomogeneous_X ℝ coneW 1)
    · exact isWeightedHomogeneous_X ℝ coneW 2
  have hA_wt (i j : Fin 4) : IsWeightedHomogeneous coneW (A i j) 2 := by
    simp only [A, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]
    exact IsWeightedHomogeneous.sum _ _ _ fun m _ => by simpa [mul_comm] using (hw_c m).C_mul (T m i j)
  obtain ⟨a, b, e, hsum, hce, hka, hlb⟩ := weighted_degrees_of_factorization coneW 6 A.adjugate
    (isWeightedHomogeneous_adjugate coneW 2 A hA_wt) c k l hc0
    (primitive4_ne_zero hk_prim) (primitive4_ne_zero hl_prim) hfac
  obtain ⟨i₀, j₀, hv0⟩ : ∃ i₀ j₀, (leafMatrix T ![0, 0, 0, 1]).adjugate i₀ j₀ ≠ 0 := by
    by_contra h; push Not at h; exact hv_adj (Matrix.ext h)
  rw [← hAadj_v] at hv0
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, hfac i₀ j₀, map_mul] at hv0
  have ha_even : a % 2 = 0 := coneW_even_of_eval_vertex (hka i₀) (right_ne_zero_of_mul (left_ne_zero_of_mul hv0))
  have hb_even : b % 2 = 0 := coneW_even_of_eval_vertex (hlb j₀) (right_ne_zero_of_mul hv0)
  have he_even : e % 2 = 0 := coneW_even_of_eval_vertex hce (left_ne_zero_of_mul (left_ne_zero_of_mul hv0))
  let Bmat : Matrix (Fin 4) (Fin 4) ℝ := !![1, 0, 0, 0; 0, 0, 1, 0; 1, 1, 1, 0; 1, 0, 0, 1]
  have hBdet : Bmat.det ≠ 0 := by rw [det_fin4]; norm_num [Bmat]
  let zB : Fin 4 → Fin 3 → ℝ := ![![1, 0, 0], ![0, 1, 0], ![1, 1, 0], ![1, 0, 1]]
  have hzB (s j : Fin 4) : MvPolynomial.eval (zB s) (coneParam j) = (Bmatᵀ *ᵥ Pi.single s 1) j := by
    fin_cases s <;> fin_cases j <;> simp [zB, coneParam, Bmat, Matrix.mulVec_single]
  have hno_const (U : Tensor3 ℝ 4 4 4) (hUdet : ∀ x, (leafMatrix U x).det = (x ⬝ᵥ (Q210Std *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
      (v : Fin 4 → MvPolynomial (Fin 3) ℝ) (hv_ne : ∃ i, v i ≠ 0)
      (hv0' : ∀ i, IsWeightedHomogeneous coneW (v i) 0)
      (hvU : (∑ m : Fin 4, coneParam m • (U m).map C) *ᵥ v = 0) : False := by
    have hC (i : Fin 4) : v i = C ((v i).coeff 0) :=
      eq_C_of_pos_weight_zero (fun s => by fin_cases s <;> decide) (hv0' i)
    let w : Fin 4 → ℝ := fun i => (v i).coeff 0; obtain ⟨idx, hidx⟩ := hv_ne
    have hw_ne : w ≠ 0 := fun hz => hidx (by
      have h0 : (v idx).coeff 0 = 0 := congrFun hz idx
      rw [hC idx, h0, map_zero])
    have hv_ev (s i : Fin 4) : MvPolynomial.eval (zB s) (v i) = w i := by rw [hC i, eval_C]
    refine not_const_kernel_on_basis U Q210Std H hUdet hQsym hQ0 hH hH0 Bmat hBdet w hw_ne fun s => ?_
    ext m; have hev := congrArg (MvPolynomial.eval (zB s)) (congrFun hvU m)
    simp only [Matrix.mulVec, dotProduct, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
      map_sum, map_mul, hv_ev, hzB, eval_C, Matrix.map_apply, Pi.zero_apply, map_zero,
      leafMatrix, Finset.sum_mul] at hev ⊢
    exact hev
  have ha_ne0 : a ≠ 0 := fun ha0 => hno_const T hdet k (primitive4_ne_zero hk_prim) (ha0 ▸ hka) hAk
  have hb_ne0 : b ≠ 0 := fun hb0 => hno_const (tensorT T) (fun x => by rw [leafMatrix_tensorT, Matrix.det_transpose, hdet])
    l (primitive4_ne_zero hl_prim) (hb0 ▸ hlb) (by
      funext m; simpa [tensorT, A, Matrix.mulVec, Matrix.vecMul, dotProduct, Matrix.sum_apply,
        Matrix.smul_apply, mul_comm] using congrFun hlA m)
  have hdesc (U : Tensor3 ℝ 4 4 4) (hUdet : ∀ x, (leafMatrix U x).det = (x ⬝ᵥ (Q210Std *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
      (v : Fin 4 → MvPolynomial (Fin 3) ℝ) (hv_ne : ∃ i, v i ≠ 0)
      (hv2 : ∀ i, IsWeightedHomogeneous coneW (v i) 2)
      (hvU : v ᵥ* (∑ m : Fin 4, coneParam m • (U m).map C) = 0) :
      ∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
        τ ≠ 0 ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix U x = (x ⬝ᵥ (Q210Std *ᵥ x)) • τ := by
    choose Λ_row hΛ_row using fun i => coneW2_expand (v i) (hv2 i)
    let Λ : Matrix (Fin 4) (Fin 4) ℝ := Matrix.of Λ_row; obtain ⟨idx, hidx⟩ := hv_ne
    have hΛ_ne : Λ ≠ 0 := fun h0 => hidx (by
      have hr : ∀ m, Λ_row idx m = 0 := fun m => congrFun (congrFun h0 idx) m
      simpa [hr] using hΛ_row idx)
    have hvan (z : Fin 3 → ℝ) (j : Fin 4) :
        ((Λ *ᵥ fun m => MvPolynomial.eval z (coneParam m)) ᵥ*
          leafMatrix U (fun m => MvPolynomial.eval z (coneParam m))) j = 0 := by
      have hev := congrArg (MvPolynomial.eval z) (congrFun hvU j)
      simpa [Matrix.vecMul, Matrix.mulVec, dotProduct, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul,
        map_sum, map_mul, hΛ_row, eval_C, leafMatrix, Λ, Matrix.of_apply, Finset.sum_mul,
        Finset.mul_sum, mul_comm, mul_left_comm, mul_assoc] using hev
    have hcol (j : Fin 4) : ∃ r : ℝ, ∀ x, ((Λ *ᵥ x) ᵥ* leafMatrix U x) j = r * (x ⬝ᵥ (Q210Std *ᵥ x)) := by
      obtain ⟨r, hr⟩ := quad_dvd_Q210Std (quadOfCokernelCol U Λ j) (quadOfCokernelCol_isSymm U Λ j)
        fun z => by rw [quadOfCokernelCol_eval]; exact hvan z j
      exact ⟨r, fun x => by rw [← quadOfCokernelCol_eval, hr x, Q210Std_eval]⟩
    choose τ hτ using hcol
    have hcok : ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix U x = (x ⬝ᵥ (Q210Std *ᵥ x)) • τ := fun x => by
      ext j; simp [hτ j x, mul_comm]
    exact ⟨Λ, τ, tau_ne_zero_of_linear_cokernel U Λ Q210Std H τ hUdet hQsym hQ0 hH hH0 hΛ_ne hcok, hcok⟩
  rcases (show b = 2 ∨ a = 2 by omega) with hb2 | ha2
  · exact Or.inl (hdesc T hdet l (primitive4_ne_zero hl_prim) (hb2 ▸ hlb) hlA)
  · exact Or.inr (hdesc (tensorT T) (fun x => by rw [leafMatrix_tensorT, Matrix.det_transpose, hdet]) k
      (primitive4_ne_zero hk_prim) (ha2 ▸ hka) (by
        funext m; simpa [tensorT, A, Matrix.vecMul, Matrix.mulVec, dotProduct, Matrix.sum_apply,
          Matrix.smul_apply, mul_comm] using congrFun hAk m))

/-- **Signature `(2, 1, 0)` Real Cone Linear-Cokernel / Rank-≤-2 Vertex Extraction (R62 §6.3):**
If `det(leafMatrix T x) = (x ⬝ᵥ Q *ᵥ x) * (x ⬝ᵥ H *ᵥ x)` with `Q` symmetric of cone
signature `(2, 1, 0)` and `H` nonzero symmetric PSD, then EITHER:
1. the cone vertex `v₀` (`v₀ ≠ 0`, `Q *ᵥ v₀ = 0`) has `(leafMatrix T v₀).rank ≤ 2`, OR
2. (for `T` or `Tᵀ`) there exist `Λ : Matrix (Fin 4) (Fin 4) ℝ`, `τ : Fin 4 → ℝ` with
   `τ ≠ 0`, `2 ≤ Λ.rank`, and `∀ x, (Λ *ᵥ x) ᵥ* leafMatrix _ x = (x ⬝ᵥ Q *ᵥ x) • τ`. -/
theorem extract_linear_or_rank2_sig210
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (h210 : IsSignature210 Q)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hH0 : H ≠ 0) :
    (∃ v₀ : Fin 4 → ℝ, v₀ ≠ 0 ∧ Q *ᵥ v₀ = 0 ∧ (leafMatrix T v₀).rank ≤ 2) ∨
    (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ 2 ≤ Λ.rank ∧ ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix T x = (x ⬝ᵥ (Q *ᵥ x)) • τ) ∨
    (∃ (Λ : Matrix (Fin 4) (Fin 4) ℝ) (τ : Fin 4 → ℝ),
      τ ≠ 0 ∧ 2 ≤ Λ.rank ∧
        ∀ x, (Λ *ᵥ x) ᵥ* leafMatrix (fun k => (T k)ᵀ) x = (x ⬝ᵥ (Q *ᵥ x)) • τ) := by
  let _ := hQ; obtain ⟨P, hPdet, hPQ⟩ := h210
  let Cmat : Matrix (Fin 4) (Fin 4) ℝ :=
    !![0, 1, 0, 0; (2 : ℝ)⁻¹, 0, -(2 : ℝ)⁻¹, 0; (2 : ℝ)⁻¹, 0, (2 : ℝ)⁻¹, 0; 0, 0, 0, 1]
  have hCdet : Cmat.det ≠ 0 := by rw [det_fin4]; norm_num [Cmat]
  let S := P * Cmat
  have hSdet : S.det ≠ 0 := by rw [Matrix.det_mul]; exact mul_ne_zero hPdet hCdet
  have hSQ (u : Fin 4 → ℝ) : (S *ᵥ u) ⬝ᵥ (Q *ᵥ (S *ᵥ u)) = -(u ⬝ᵥ (Q210Std *ᵥ u)) := by
    have h1 : (S *ᵥ u) ⬝ᵥ (Q *ᵥ (S *ᵥ u)) = (Cmat *ᵥ u) ⬝ᵥ (Matrix.diagonal ![1, 1, -1, 0] *ᵥ (Cmat *ᵥ u)) := by
      rw [← hPQ, congr_quad, ← Matrix.mulVec_mulVec]
    rw [h1, Q210Std_eval]; simp [Cmat, Matrix.mulVec, dotProduct, Fin.sum_univ_four]; ring
  let T'' := rowSignFlip (sliceChange T S); let H' := Sᵀ * H * S
  have hT''det (u : Fin 4 → ℝ) : (leafMatrix T'' u).det = (u ⬝ᵥ (Q210Std *ᵥ u)) * (u ⬝ᵥ (H' *ᵥ u)) := by
    rw [leafMatrix_rowSignFlip, Matrix.det_mul, Matrix.det_diagonal, Fin.prod_univ_four,
      leafMatrix_sliceChange, hdet, hSQ u, congr_quad H S u]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]; ring
  rcases sig210_std_extract T'' H' hT''det (congr_isSymm hH S)
    (fun u => by rw [congr_quad H S u]; exact hHpsd _) (congr_ne_zero hH0 hSdet) with
    hv_rk | hstd
  · left
    let e₃ : Fin 4 → ℝ := ![0, 0, 0, 1]
    have he₃ : e₃ ≠ 0 := fun h0 => by have := congrFun h0 3; norm_num [e₃] at this
    have hCe₃ : Cmat *ᵥ e₃ = e₃ := by ext i; fin_cases i <;> simp [Cmat, e₃, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
    have hSe₃ : S *ᵥ e₃ = P *ᵥ e₃ := by rw [← Matrix.mulVec_mulVec, hCe₃]
    have hPu : IsUnit Pᵀ.det := isUnit_iff_ne_zero.mpr (by rw [Matrix.det_transpose]; exact hPdet)
    have hQv : Q *ᵥ (S *ᵥ e₃) = 0 := by
      have h1 : Pᵀ *ᵥ (Q *ᵥ (P *ᵥ e₃)) = 0 := by
        rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, hPQ]
        ext i; fin_cases i <;> simp [e₃, Matrix.mulVec_diagonal]
      rw [hSe₃, ← Matrix.one_mulVec (Q *ᵥ (P *ᵥ e₃)), ← Matrix.nonsing_inv_mul Pᵀ hPu,
        ← Matrix.mulVec_mulVec, h1, Matrix.mulVec_zero]
    have hrk : (leafMatrix T (S *ᵥ e₃)).rank ≤ 2 := by
      have hD : (Matrix.diagonal (![-1, 1, 1, 1] : Fin 4 → ℝ)) *
          Matrix.diagonal (![-1, 1, 1, 1] : Fin 4 → ℝ) = 1 := by
        ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_four]
      have heq : leafMatrix T (S *ᵥ e₃) = Matrix.diagonal ![-1, 1, 1, 1] * leafMatrix T'' e₃ := by
        rw [leafMatrix_rowSignFlip, leafMatrix_sliceChange, ← Matrix.mul_assoc, hD, Matrix.one_mul]
      rw [heq]; exact (Matrix.rank_mul_le_right _ _).trans hv_rk
    exact ⟨S *ᵥ e₃, fun h0 => hSdet (Matrix.exists_mulVec_eq_zero_iff.mp ⟨e₃, he₃, h0⟩), hQv, hrk⟩
  · right
    rcases transfer_cokernel_negSign T Q S (fun u => u ⬝ᵥ (Q210Std *ᵥ u)) hSdet hSQ hstd with
      ⟨Λ, τ, hτ, hcok⟩ | ⟨Λ, τ, hτ, hcok⟩
    · exact Or.inl ⟨Λ, τ, hτ, rank_ge_two_of_cokernel_diag_pos2 T Λ Q P τ (-1) 0 hPdet hPQ hτ hcok, hcok⟩
    · exact Or.inr ⟨Λ, τ, hτ, rank_ge_two_of_cokernel_diag_pos2 (tensorT T) Λ Q P τ (-1) 0 hPdet hPQ hτ hcok, hcok⟩

/-- **Unconditional R3 Rank-3-Vertex + Rank-3-Cofactor Closure (R62 §6.3):**
For a signature `(2, 1, 0)` cone `Q` and PSD `H` of rank `3`, if the cone vertex slice
has rank `> 2` (i.e. rank `3`), then `HasRankLe T 8` holds unconditionally. -/
theorem r3_rankThreeVertex_rankThreeCofactor_unconditional_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (Q H : Matrix (Fin 4) (Fin 4) ℝ)
    (hdet : ∀ x, (leafMatrix T x).det = (x ⬝ᵥ (Q *ᵥ x)) * (x ⬝ᵥ (H *ᵥ x)))
    (hQ : Q.IsSymm) (h210 : IsSignature210 Q)
    (hH : H.IsSymm) (hHpsd : ∀ x, 0 ≤ x ⬝ᵥ (H *ᵥ x)) (hHrank : H.rank = 3)
    (hvertex : ∀ v₀ : Fin 4 → ℝ, v₀ ≠ 0 → Q *ᵥ v₀ = 0 → ¬ (leafMatrix T v₀).rank ≤ 2) : HasRankLe T 8 := by
  have hH0 : H ≠ 0 := fun h0 => by rw [h0, Matrix.rank_zero] at hHrank; omega
  rcases extract_linear_or_rank2_sig210 T Q H hdet hQ h210 hH hHpsd hH0 with
    ⟨v₀, hv₀, hQv₀, hrk⟩ | ⟨Λ, τ, hτ, _, hcok⟩ | ⟨Λ, τ, hτ, _, hcok⟩
  · exact absurd hrk (hvertex v₀ hv₀ hQv₀)
  · exact r3_rankThree_cofactor_hasRankLe_eight T Q H hdet hQ h210 hH hHpsd hHrank (Or.inl ⟨Λ, τ, hτ, hcok⟩)
  · exact r3_rankThree_cofactor_hasRankLe_eight T Q H hdet hQ h210 hH hHpsd hHrank
      (Or.inr ⟨Λ, τ, hτ, fun x => by
        have h1 := hcok x; rw [show leafMatrix (fun k => (T k)ᵀ) x = (leafMatrix T x)ᵀ from
          leafMatrix_tensorT T x, Matrix.vecMul_transpose] at h1; exact h1⟩)

end Maxrank444.Real
