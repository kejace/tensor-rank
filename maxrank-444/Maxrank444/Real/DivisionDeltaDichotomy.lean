module

public import Maxrank444.Real.UniversalSimpleRootRank8
import Maxrank444.Real.DivisionTripleLemma
import Maxrank444.Real.RealInvariantPlaneFinal
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic

/-!
# R34 Theorem A ($\Delta$-Dichotomy) and Simple-Spectrum Division Rank-8 Seal

Proves R34 Theorem A (Facts F2–F3, Lemmas 4–5, Corollary 6, and §2.7) and wires it
directly to `hasRankLe_eight_of_simple_division_discriminant_pos` (from
`UniversalSimpleRootRank8.lean`) and `m2c_universal_rank_le_eight` (from
`RealInvariantPlaneFinal.lean`) to seal the unconditional real rank-8 bound for every
simple-spectrum 4-dimensional real division space:

- `simple_division_fourSpace_hasRankLe_eight`: for any `M = spectralBlocks a b c d`
  (`0 < b`, `0 < d`, `a ≠ c ∨ b ≠ d`) and `A, D : Mat` with `IsDivisionFourSpace M A D`,
  `HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8`.
- `simple_division_fourSpace_hasRankLe_eight_of_conj`: basis-free corollary for any
  `M, A, D : Mat` where `M` is conjugate to `spectralBlocks a b c d`.
-/

@[expose] public section
set_option maxHeartbeats 1200000

noncomputable section
namespace Maxrank444.Real.Div443
open Matrix Complex

/-! ### Part 1: Facts (F2) and (F3) -/

private def phi1 (f : Mat → ℂ) (A D : Mat) : ℂ := (f A - I * f D) / 2
private def phi2 (f : Mat → ℂ) (A D : Mat) : ℂ := (f A + I * f D) / 2

private def frakB (A D : Mat) : ℝ :=
  Complex.normSq (phi1 blkB A D) + Complex.normSq (phi1 blkBp A D) -
    Complex.normSq (phi2 blkB A D) - Complex.normSq (phi2 blkBp A D)

private def frakD (A D : Mat) : ℝ :=
  Complex.normSq (phi1 blkD A D) + Complex.normSq (phi1 blkDp A D) -
    Complex.normSq (phi2 blkD A D) - Complex.normSq (phi2 blkDp A D)

private def orientDet (M A D : Mat) (v : Vec) : ℝ :=
  (Matrix.of fun i j => (![v, M *ᵥ v, A *ᵥ v, D *ᵥ v] : Fin 4 → Vec) j i).det

private theorem orientDet_ne_zero (M A D : Mat) (hdiv : IsDivisionFourSpace M A D)
    (v : Vec) (hv : v ≠ 0) : orientDet M A D v ≠ 0 := by
  intro h0
  obtain ⟨c, hc_ne, hc_ker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
  have hcomb : (c 0 • (1 : Mat) + c 1 • M + c 2 • A + c 3 • D) *ᵥ v = 0 := by
    rw [Matrix.add_mulVec, Matrix.add_mulVec, Matrix.add_mulVec,
      Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
      Matrix.one_mulVec]
    ext i
    have hi := congrFun hc_ker i
    simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.of_apply,
      Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
      Matrix.head_cons, Matrix.tail_cons, Pi.add_apply, Pi.smul_apply, Pi.zero_apply,
      smul_eq_mul] at hi ⊢
    linear_combination hi
  have hne4 : c 0 ≠ 0 ∨ c 1 ≠ 0 ∨ c 2 ≠ 0 ∨ c 3 ≠ 0 := by
    by_contra! hz
    apply hc_ne; ext j; fin_cases j <;> tauto
  have hdet := hdiv (c 0) (c 1) (c 2) (c 3) hne4
  exact hv (Matrix.mulVec_injective_of_det_ne_zero hdet (by simpa using hcomb))

private theorem orientDet_same_sign (M A D : Mat) (hdiv : IsDivisionFourSpace M A D)
    (v₁ v₂ : Vec) (hpath : ∀ t ∈ Set.Icc (0 : ℝ) 1, (1 - t) • v₁ + t • v₂ ≠ 0) :
    0 < orientDet M A D v₁ * orientDet M A D v₂ := by
  let g : ℝ → ℝ := fun t => orientDet M A D ((1 - t) • v₁ + t • v₂)
  have hg_cont : Continuous g := by
    dsimp [g, orientDet]
    apply Continuous.matrix_det
    refine continuous_pi fun i => continuous_pi fun j => ?_
    fin_cases j <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> fun_prop
  have hg_ne (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) : g t ≠ 0 :=
    orientDet_ne_zero M A D hdiv _ (hpath t ht)
  have hg0 : g 0 = orientDet M A D v₁ := by simp [g]
  have hg1 : g 1 = orientDet M A D v₂ := by simp [g]
  have hne0 : g 0 ≠ 0 := hg_ne 0 ⟨le_rfl, zero_le_one⟩
  have hne1 : g 1 ≠ 0 := hg_ne 1 ⟨zero_le_one, le_rfl⟩
  rw [← hg0, ← hg1]
  rcases lt_or_gt_of_ne hne0 with h0n | h0p <;> rcases lt_or_gt_of_ne hne1 with h1n | h1p
  · exact mul_pos_of_neg_of_neg h0n h1n
  · exfalso
    obtain ⟨t, ht, hgt⟩ := intermediate_value_Icc zero_le_one hg_cont.continuousOn ⟨h0n.le, h1p.le⟩
    exact hg_ne t ht hgt
  · exfalso
    obtain ⟨t, ht, hgt⟩ := intermediate_value_Icc' zero_le_one hg_cont.continuousOn ⟨h1n.le, h0p.le⟩
    exact hg_ne t ht hgt
  · exact mul_pos h0p h1p

private theorem orientDet_e2_add_e3 (a b c d : ℝ) (A D : Mat) :
    orientDet (spectralBlocks a b c d) A D ![0, 0, 1, 0] +
    orientDet (spectralBlocks a b c d) A D ![0, 0, 0, 1] = 2 * d * frakB A D := by
  simp [orientDet, frakB, phi1, phi2, blkB, blkBp, planarLinear, planarAntilinear,
    cross12, spectralBlocks, Matrix.det_succ_row_zero, 
    Matrix.submatrix_apply, Fin.succAbove, Fin.sum_univ_succ, 
    Matrix.mulVec, dotProduct, Complex.normSq_apply]
  ring

private theorem orientDet_e0_add_e1 (a b c d : ℝ) (A D : Mat) :
    orientDet (spectralBlocks a b c d) A D ![1, 0, 0, 0] +
    orientDet (spectralBlocks a b c d) A D ![0, 1, 0, 0] = 2 * b * frakD A D := by
  simp [orientDet, frakD, phi1, phi2, blkD, blkDp, planarLinear, planarAntilinear,
    cross21, spectralBlocks, Matrix.det_succ_row_zero, 
    Matrix.submatrix_apply, Fin.succAbove, Fin.sum_univ_succ, 
    Matrix.mulVec, dotProduct, Complex.normSq_apply]
  ring

/-- **R34 Fact (F2)**: `𝔟 · 𝔡 > 0` for every division 4-space with positive frequencies. -/
private theorem division_frakB_mul_frakD_pos (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (A D : Mat) (hdiv : IsDivisionFourSpace (spectralBlocks a b c d) A D) :
    0 < frakB A D * frakD A D := by
  let M := spectralBlocks a b c d
  let e₀ : Vec := ![1, 0, 0, 0]
  let e₁ : Vec := ![0, 1, 0, 0]
  let e₂ : Vec := ![0, 0, 1, 0]
  let e₃ : Vec := ![0, 0, 0, 1]
  have hpair (i j : Fin 4) (hij : i ≠ j) (u v : Vec)
      (hu : u i = 1 ∧ u j = 0) (hv : v i = 0 ∧ v j = 1) :
      0 < orientDet M A D u * orientDet M A D v := by
    apply orientDet_same_sign M A D hdiv u v
    intro t _ h0
    have hi := congrFun h0 i
    have hj := congrFun h0 j
    simp [hu.1, hu.2, hv.1, hv.2] at hi hj
    linarith
  have h01 := hpair 0 1 (by decide) e₀ e₁ ⟨rfl, rfl⟩ ⟨rfl, rfl⟩
  have h02 := hpair 0 2 (by decide) e₀ e₂ ⟨rfl, rfl⟩ ⟨rfl, rfl⟩
  have h03 := hpair 0 3 (by decide) e₀ e₃ ⟨rfl, rfl⟩ ⟨rfl, rfl⟩
  have h12 := hpair 1 2 (by decide) e₁ e₂ ⟨rfl, rfl⟩ ⟨rfl, rfl⟩
  have h13 := hpair 1 3 (by decide) e₁ e₃ ⟨rfl, rfl⟩ ⟨rfl, rfl⟩
  have hprod : 0 < (orientDet M A D e₂ + orientDet M A D e₃) *
      (orientDet M A D e₀ + orientDet M A D e₁) := by
    have hsum : (orientDet M A D e₂ + orientDet M A D e₃) *
        (orientDet M A D e₀ + orientDet M A D e₁) =
        orientDet M A D e₀ * orientDet M A D e₂ + orientDet M A D e₀ * orientDet M A D e₃ +
        orientDet M A D e₁ * orientDet M A D e₂ + orientDet M A D e₁ * orientDet M A D e₃ := by ring
    rw [hsum]; linarith
  rw [orientDet_e2_add_e3, orientDet_e0_add_e1] at hprod
  have h4bd : 0 < 4 * b * d := by positivity
  nlinarith

/-- **R34 Fact (F3)** (slice form): `det(λ • 1 + μ • M + A) > 0` in a division 4-space. -/
private theorem division_slice_det_pos (M A D : Mat) (hdiv : IsDivisionFourSpace M A D)
    (lam mu : ℝ) : 0 < (lam • (1 : Mat) + mu • M + A).det := by
  let g : ℝ → ℝ := fun t => (((1 - t) + t * lam) • (1 : Mat) + (t * mu) • M + t • A + (0 : ℝ) • D).det
  have hg_cont : Continuous g := Continuous.matrix_det (by fun_prop)
  have hg_ne (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) : g t ≠ 0 := by
    apply hdiv
    by_cases ht0 : t = 0
    · left; simp [ht0]
    · right; right; left; exact ht0
  have hg0 : g 0 = 1 := by simp [g]
  have hg1 : g 1 = (lam • (1 : Mat) + mu • M + A).det := by simp [g]
  rw [← hg1]
  by_contra hle
  have hlt : g 1 < 0 := lt_of_le_of_ne (le_of_not_gt hle) (hg_ne 1 ⟨zero_le_one, le_rfl⟩)
  obtain ⟨t, ht, hgt⟩ := intermediate_value_Icc' zero_le_one hg_cont.continuousOn
    ⟨hlt.le, by linarith [hg0]⟩
  exact hg_ne t ht hgt

/-! ### Part 2: Lemma 4 (indefinite-cone factorization) -/

private theorem quadForm_multiple_of_indefinite (bT bS : Vec → Vec → ℝ)
    (hTsym : ∀ x y, bT x y = bT y x) (hSsym : ∀ x y, bS x y = bS y x)
    (hTlin : ∀ t x y z, bT (t • x + y) z = t * bT x z + bT y z)
    (hSlin : ∀ t x y z, bS (t • x + y) z = t * bS x z + bS y z)
    (v₀ v₁ : Vec) (hv₀ : bT v₀ v₀ < 0) (hv₁ : 0 < bT v₁ v₁)
    (hvan : ∀ v, bT v v = 0 → bS v v = 0) :
    ∃ c : ℝ, ∀ v, bS v v = c * bT v v := by
  have hT_exp (t : ℝ) (x y : Vec) :
      bT (t • x + y) (t • x + y) = t ^ 2 * bT x x + 2 * t * bT x y + bT y y := by
    rw [hTlin, hTsym x (t • x + y), hTlin, hTsym y (t • x + y), hTlin, hTsym y x]; ring
  have hS_exp (t : ℝ) (x y : Vec) :
      bS (t • x + y) (t • x + y) = t ^ 2 * bS x x + 2 * t * bS x y + bS y y := by
    rw [hSlin, hSsym x (t • x + y), hSlin, hSsym y (t • x + y), hSlin, hSsym y x]; ring
  let c : ℝ := bS v₀ v₀ / bT v₀ v₀
  let bR : Vec → Vec → ℝ := fun x y => bS x y - c * bT x y
  have hR_exp (t : ℝ) (x y : Vec) :
      bR (t • x + y) (t • x + y) = t ^ 2 * bR x x + 2 * t * bR x y + bR y y := by
    dsimp [bR]; rw [hS_exp, hT_exp]; ring
  have hRv₀ : bR v₀ v₀ = 0 := by dsimp [bR, c]; field_simp [hv₀.ne]; ring
  have hRvan (v : Vec) (h : bT v v = 0) : bR v v = 0 := by
    dsimp [bR]; rw [h, hvan v h]; ring
  have hR_pos (w : Vec) (hw : 0 < bT w w) : bR w w = 0 := by
    let a := bT v₀ v₀
    let b := bT v₀ w
    let d := bT w w
    have hdisc : 0 < b ^ 2 - a * d := by nlinarith [sq_nonneg b]
    let s := Real.sqrt (b ^ 2 - a * d)
    have hs_pos : 0 < s := Real.sqrt_pos.mpr hdisc
    have hs_sq : s ^ 2 = b ^ 2 - a * d := Real.sq_sqrt hdisc.le
    let t₁ := (-b + s) / a
    let t₂ := (-b - s) / a
    have ht1 : bT (t₁ • v₀ + w) (t₁ • v₀ + w) = 0 := by
      rw [hT_exp]; dsimp [t₁, a, b, d]; field_simp [hv₀.ne]; linear_combination hs_sq
    have ht2 : bT (t₂ • v₀ + w) (t₂ • v₀ + w) = 0 := by
      rw [hT_exp]; dsimp [t₂, a, b, d]; field_simp [hv₀.ne]; linear_combination hs_sq
    have hr1 : 2 * t₁ * bR v₀ w + bR w w = 0 := by
      have := hRvan _ ht1; rw [hR_exp, hRv₀, mul_zero, zero_add] at this; exact this
    have hr2 : 2 * t₂ * bR v₀ w + bR w w = 0 := by
      have := hRvan _ ht2; rw [hR_exp, hRv₀, mul_zero, zero_add] at this; exact this
    have htne : t₁ - t₂ ≠ 0 := by
      have : t₁ - t₂ = 2 * s / a := by dsimp [t₁, t₂]; ring
      rw [this]; exact div_ne_zero (by linarith) hv₀.ne
    have hcross : bR v₀ w = 0 :=
      (mul_eq_zero.mp (by linear_combination (hr1 - hr2) / 2 : (t₁ - t₂) * bR v₀ w = 0)).resolve_left htne
    rw [hcross, mul_zero, zero_add] at hr1; exact hr1
  refine ⟨c, fun u => ?_⟩
  -- For small ε > 0, bT (ε • u + v₁) > 0 and bT ((-ε) • u + v₁) > 0
  let B := |bT u u| + 2 * |bT u v₁| + 1
  have hB_pos : 0 < B := by positivity
  let ε := min (1 / 2) (bT v₁ v₁ / (2 * B))
  have hε_pos : 0 < ε := lt_min (by norm_num) (div_pos hv₁ (by positivity))
  have hε_le1 : ε ≤ 1 := le_trans (min_le_left _ _) (by norm_num)
  have hpos_s (s : ℝ) (hs : |s| ≤ ε) : 0 < bT (s • u + v₁) (s • u + v₁) := by
    rw [hT_exp]
    have hs1 : |s| ≤ 1 := hs.trans hε_le1
    have hsq : s ^ 2 * |bT u u| ≤ |s| * |bT u u| := by
      have : s ^ 2 ≤ |s| := by rw [← sq_abs]; nlinarith [abs_nonneg s]
      exact mul_le_mul_of_nonneg_right this (abs_nonneg _)
    have h1 : |s ^ 2 * bT u u + 2 * s * bT u v₁| ≤ |s| * B := by
      calc
        |s ^ 2 * bT u u + 2 * s * bT u v₁|
            ≤ |s ^ 2 * bT u u| + |2 * s * bT u v₁| := abs_add_le _ _
        _ = s ^ 2 * |bT u u| + 2 * |s| * |bT u v₁| := by
          rw [abs_mul, abs_mul, abs_mul, abs_pow, sq_abs, abs_of_pos (two_pos (α := ℝ))]
        _ ≤ |s| * |bT u u| + 2 * |s| * |bT u v₁| := by linarith
        _ ≤ |s| * B := by dsimp [B]; nlinarith [abs_nonneg s]
    have h2 : |s| * B ≤ bT v₁ v₁ / 2 := by
      have : ε * B ≤ bT v₁ v₁ / 2 := by
        have hle := min_le_right (1 / 2) (bT v₁ v₁ / (2 * B))
        have := mul_le_mul_of_nonneg_right hle hB_pos.le
        field_simp [hB_pos.ne'] at this ⊢; linarith
      nlinarith
    linarith [neg_abs_le (s ^ 2 * bT u u + 2 * s * bT u v₁)]
  have h0 : bR v₁ v₁ = 0 := hR_pos v₁ hv₁
  have hp : bR (ε • u + v₁) (ε • u + v₁) = 0 :=
    hR_pos _ (hpos_s ε (by rw [abs_of_pos hε_pos]))
  have hm : bR ((-ε) • u + v₁) ((-ε) • u + v₁) = 0 :=
    hR_pos _ (hpos_s (-ε) (by rw [abs_neg, abs_of_pos hε_pos]))
  rw [hR_exp, h0, add_zero] at hp hm
  have hε2 : ε ^ 2 * bR u u = 0 := by linear_combination (hp + hm) / 2
  have hRu : bR u u = 0 := (mul_eq_zero.mp hε2).resolve_left (pow_ne_zero 2 hε_pos.ne')
  dsimp [bR] at hRu; linarith

private def bQ (A D : Mat) (x y : Vec) : ℝ :=
  (pfaffianBilinear (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) A)
     (skewForm (quadricOmega (y 0) (y 1) (y 2) (y 3)) D) +
   pfaffianBilinear (skewForm (quadricOmega (y 0) (y 1) (y 2) (y 3)) A)
     (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) D)) / 2

private theorem bQ_symm (A D : Mat) (x y : Vec) : bQ A D x y = bQ A D y x := by
  dsimp [bQ]; ring

private theorem bQ_lin (A D : Mat) (t : ℝ) (x y z : Vec) :
    bQ A D (t • x + y) z = t * bQ A D x z + bQ A D y z := by
  have hsk (B : Mat) :
      skewForm (quadricOmega ((t • x + y) 0) ((t • x + y) 1) ((t • x + y) 2) ((t • x + y) 3)) B =
        t • skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) B +
          skewForm (quadricOmega (y 0) (y 1) (y 2) (y 3)) B := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [skewForm, quadricOmega, Matrix.mul_apply, Matrix.vecMul, dotProduct,
        Fin.sum_univ_four] <;> ring
  simp only [bQ, hsk A, hsk D, pfaffianBilinear, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  ring

private theorem bQ_diag_self (A : Mat) (x : Vec) :
    bQ A A x x = pfaffian (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) A) := by
  simp [bQ, pfaffianBilinear, pfaffian]; ring

private theorem bQ_diag_cross (A D : Mat) (x : Vec) :
    bQ A D x x = pfaffianBilinear (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) A)
      (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) D) := by
  simp [bQ]

/-- **R34 Lemma 4**: `Δ_M ≤ 0` on `Sym_M` forces either (a) `Q_{xA+yD} ≤ 0` everywhere, or
(b) after a basis change on `span(A, D)`, `Q_{A'} = Q_{D'}` and `B_{A', D'} = 0` everywhere. -/
private theorem delta_nonpos_imp_cases (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (A D : Mat) (hdiv : IsDivisionFourSpace (spectralBlocks a b c d) A D)
    (hΔ : ∀ X Y Z T : ℝ, pencilPfaffianDiscriminant (quadricOmega X Y Z T) A D ≤ 0) :
    (∀ x y X Y Z T : ℝ, pfaffian (skewForm (quadricOmega X Y Z T) (x • A + y • D)) ≤ 0) ∨
    (∃ A' D' : Mat, IsDivisionFourSpace (spectralBlocks a b c d) A' D' ∧
      ∀ X Y Z T : ℝ,
        pfaffian (skewForm (quadricOmega X Y Z T) A') =
          pfaffian (skewForm (quadricOmega X Y Z T) D') ∧
        pfaffianBilinear (skewForm (quadricOmega X Y Z T) A')
          (skewForm (quadricOmega X Y Z T) D') = 0) := by
  let M := spectralBlocks a b c d
  have hskew_lin (Ω : Mat) (x y : ℝ) :
      skewForm Ω (x • A + y • D) = x • skewForm Ω A + y • skewForm Ω D := by
    simp only [skewForm, Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add,
      Matrix.transpose_smul, Matrix.add_mul, Matrix.smul_mul]
    module
  have hpf_lin (Ω : Mat) (x y : ℝ) :
      pfaffian (skewForm Ω (x • A + y • D)) =
        x ^ 2 * pfaffian (skewForm Ω A) +
        2 * x * y * pfaffianBilinear (skewForm Ω A) (skewForm Ω D) +
        y ^ 2 * pfaffian (skewForm Ω D) := by
    rw [hskew_lin]; simp [pfaffian, pfaffianBilinear]; ring
  have hbil_lin (Ω : Mat) (x₀ y₀ x₁ y₁ : ℝ) :
      pfaffianBilinear (skewForm Ω (x₀ • A + y₀ • D)) (skewForm Ω (x₁ • A + y₁ • D)) =
        x₀ * x₁ * pfaffian (skewForm Ω A) +
        (x₀ * y₁ + x₁ * y₀) * pfaffianBilinear (skewForm Ω A) (skewForm Ω D) +
        y₀ * y₁ * pfaffian (skewForm Ω D) := by
    rw [hskew_lin, hskew_lin]; simp [pfaffian, pfaffianBilinear]; ring
  by_cases hτ : ∀ X Y Z T : ℝ,
      pfaffian (skewForm (quadricOmega X Y Z T) A) +
        pfaffian (skewForm (quadricOmega X Y Z T) D) ≤ 0
  · left
    intro x y X Y Z T
    rw [hpf_lin]
    let QA := pfaffian (skewForm (quadricOmega X Y Z T) A)
    let QD := pfaffian (skewForm (quadricOmega X Y Z T) D)
    let B := pfaffianBilinear (skewForm (quadricOmega X Y Z T) A) (skewForm (quadricOmega X Y Z T) D)
    have h1 : B ^ 2 ≤ QA * QD := by
      have := hΔ X Y Z T; unfold pencilPfaffianDiscriminant pfaffian4 at this; linarith
    have h2 : QA + QD ≤ 0 := hτ X Y Z T
    have hQA : QA ≤ 0 := by nlinarith [sq_nonneg B]
    have hQD : QD ≤ 0 := by nlinarith [sq_nonneg B]
    by_cases hQA0 : QA = 0
    · have hB0 : B = 0 := by nlinarith [sq_nonneg B]
      change x ^ 2 * QA + 2 * x * y * B + y ^ 2 * QD ≤ 0
      rw [hQA0, hB0]; nlinarith [sq_nonneg y]
    · have hQA_neg : QA < 0 := lt_of_le_of_ne hQA hQA0
      have hmul : QA * (x ^ 2 * QA + 2 * x * y * B + y ^ 2 * QD) =
          (x * QA + y * B) ^ 2 + y ^ 2 * (QA * QD - B ^ 2) := by ring
      change x ^ 2 * QA + 2 * x * y * B + y ^ 2 * QD ≤ 0
      nlinarith [sq_nonneg (x * QA + y * B), sq_nonneg y]
  · right
    push Not at hτ
    obtain ⟨X₁, Y₁, Z₁, T₁, hτ_pos⟩ := hτ
    let bτ : Vec → Vec → ℝ := fun x y => bQ A A x y + bQ D D x y
    have hbτ_sym : ∀ x y, bτ x y = bτ y x := fun x y => by simp [bτ, bQ_symm]
    have hbτ_lin : ∀ t x y z, bτ (t • x + y) z = t * bτ x z + bτ y z := fun t x y z => by
      dsimp [bτ]; rw [bQ_lin, bQ_lin]; ring
    have hdivA : IsDivisionTriple M A := fun r s t h => by simpa [M] using hdiv r s t 0 (by tauto)
    have hdivD : IsDivisionTriple M D := fun r s t h => by simpa [M] using hdiv r s 0 t (by tauto)
    have hQA0 : pfaffian (skewForm (quadricOmega 1 0 0 0) A) < 0 := by
      rw [pfaffianQuadric_block_form]; simp; exact (division_crossBlocks_det_neg a b c d hb hd A hdivA).1
    have hQD0 : pfaffian (skewForm (quadricOmega 1 0 0 0) D) < 0 := by
      rw [pfaffianQuadric_block_form]; simp; exact (division_crossBlocks_det_neg a b c d hb hd D hdivD).1
    have hv₀ : bτ ![1, 0, 0, 0] ![1, 0, 0, 0] < 0 := by
      dsimp [bτ]; rw [bQ_diag_self, bQ_diag_self]; simpa using add_neg hQA0 hQD0
    have hv₁ : 0 < bτ ![X₁, Y₁, Z₁, T₁] ![X₁, Y₁, Z₁, T₁] := by
      dsimp [bτ]; rw [bQ_diag_self, bQ_diag_self]; simpa using hτ_pos
    have hvan_all (v : Vec) (h0 : bτ v v = 0) :
        bQ A A v v = 0 ∧ bQ D D v v = 0 ∧ bQ A D v v = 0 := by
      dsimp [bτ] at h0
      rw [bQ_diag_self, bQ_diag_self] at h0 ⊢
      rw [bQ_diag_cross]
      have hΔv := hΔ (v 0) (v 1) (v 2) (v 3)
      unfold pencilPfaffianDiscriminant pfaffian4 at hΔv
      have hQA_eq : pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A) = 0 := by
        nlinarith [sq_nonneg (pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)),
          sq_nonneg (pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
            (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D))]
      have hQD_eq : pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) = 0 := by linarith
      have hB_eq : pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) = 0 := by
        rw [hQA_eq, zero_mul] at hΔv; nlinarith [sq_nonneg (pfaffianBilinear
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D))]
      exact ⟨hQA_eq, hQD_eq, hB_eq⟩
    obtain ⟨cA, hcA⟩ := quadForm_multiple_of_indefinite bτ (bQ A A) hbτ_sym (bQ_symm A A)
      hbτ_lin (bQ_lin A A) ![1, 0, 0, 0] ![X₁, Y₁, Z₁, T₁] hv₀ hv₁ (fun v h => (hvan_all v h).1)
    obtain ⟨cD, hcD⟩ := quadForm_multiple_of_indefinite bτ (bQ D D) hbτ_sym (bQ_symm D D)
      hbτ_lin (bQ_lin D D) ![1, 0, 0, 0] ![X₁, Y₁, Z₁, T₁] hv₀ hv₁ (fun v h => (hvan_all v h).2.1)
    obtain ⟨cB, hcB⟩ := quadForm_multiple_of_indefinite bτ (bQ A D) hbτ_sym (bQ_symm A D)
      hbτ_lin (bQ_lin A D) ![1, 0, 0, 0] ![X₁, Y₁, Z₁, T₁] hv₀ hv₁ (fun v h => (hvan_all v h).2.2)
    have hQA_c (X Y Z T : ℝ) : pfaffian (skewForm (quadricOmega X Y Z T) A) =
        cA * bτ ![X, Y, Z, T] ![X, Y, Z, T] := by
      have := hcA ![X, Y, Z, T]; rwa [bQ_diag_self] at this
    have hQD_c (X Y Z T : ℝ) : pfaffian (skewForm (quadricOmega X Y Z T) D) =
        cD * bτ ![X, Y, Z, T] ![X, Y, Z, T] := by
      have := hcD ![X, Y, Z, T]; rwa [bQ_diag_self] at this
    have hB_c (X Y Z T : ℝ) :
        pfaffianBilinear (skewForm (quadricOmega X Y Z T) A) (skewForm (quadricOmega X Y Z T) D) =
        cB * bτ ![X, Y, Z, T] ![X, Y, Z, T] := by
      have := hcB ![X, Y, Z, T]; rwa [bQ_diag_cross] at this
    have hcA_pos : 0 < cA := by
      have h := hQA_c 1 0 0 0; nlinarith
    have hdet_pos : 0 < cA * cD - cB ^ 2 := by
      -- Since cA x^2 + 2 cB x y + cD y^2 > 0 for all (x, y) ≠ 0 (as Q_{xA+yD}(1,0,0,0) < 0!)
      have hneg_xy : pfaffian (skewForm (quadricOmega 1 0 0 0) ((-cB) • A + cA • D)) < 0 := by
        have hdiv' : IsDivisionTriple (spectralBlocks a b c d) ((-cB) • A + cA • D) := by
          intro r s t hne3
          have hcomb : r • (1 : Mat) + s • spectralBlocks a b c d + t • ((-cB) • A + cA • D) =
              r • (1 : Mat) + s • spectralBlocks a b c d + (-(t * cB)) • A + (t * cA) • D := by module
          rw [hcomb]; apply hdiv
          rcases hne3 with hr | hs | ht
          · exact Or.inl hr
          · exact Or.inr (Or.inl hs)
          · exact Or.inr (Or.inr (Or.inr (mul_ne_zero ht hcA_pos.ne')))
        have hneg_det := (division_crossBlocks_det_neg a b c d hb hd _ hdiv').1
        rw [pfaffianQuadric_block_form]
        simpa using hneg_det
      rw [hpf_lin, hQA_c, hQD_c, hB_c] at hneg_xy
      have hfac : (-cB) ^ 2 * (cA * bτ ![1, 0, 0, 0] ![1, 0, 0, 0]) +
          2 * (-cB) * cA * (cB * bτ ![1, 0, 0, 0] ![1, 0, 0, 0]) +
          cA ^ 2 * (cD * bτ ![1, 0, 0, 0] ![1, 0, 0, 0]) =
          (cA * bτ ![1, 0, 0, 0] ![1, 0, 0, 0]) * (cA * cD - cB ^ 2) := by ring
      rw [hfac] at hneg_xy
      have hneg_prod : cA * bτ ![1, 0, 0, 0] ![1, 0, 0, 0] < 0 := mul_neg_of_pos_of_neg hcA_pos hv₀
      nlinarith
    let s := Real.sqrt cA
    let r := Real.sqrt (cA * cD - cB ^ 2)
    have hs_pos : 0 < s := Real.sqrt_pos.mpr hcA_pos
    have hr_pos : 0 < r := Real.sqrt_pos.mpr hdet_pos
    have hs_sq : s ^ 2 = cA := Real.sq_sqrt hcA_pos.le
    have hr_sq : r ^ 2 = cA * cD - cB ^ 2 := Real.sq_sqrt hdet_pos.le
    let A' := s⁻¹ • A
    let D' := (-cB / (s * r)) • A + (s / r) • D
    refine ⟨A', D', ?_, ?_⟩
    · intro r₀ s₀ t₀ u₀ hne4
      have hcomb : r₀ • (1 : Mat) + s₀ • M + t₀ • A' + u₀ • D' =
          r₀ • (1 : Mat) + s₀ • M + (t₀ * s⁻¹ + u₀ * (-cB / (s * r))) • A +
            (u₀ * (s / r)) • D := by dsimp [A', D']; module
      rw [hcomb]; apply hdiv
      by_contra! hz
      have hu0 : u₀ = 0 := (mul_eq_zero.mp hz.2.2.2).resolve_right (div_ne_zero hs_pos.ne' hr_pos.ne')
      have ht0 : t₀ = 0 := by
        rw [hu0, zero_mul, add_zero] at hz
        exact (mul_eq_zero.mp hz.2.2.1).resolve_right (inv_ne_zero hs_pos.ne')
      rcases hne4 with h | h | h | h
      · exact h hz.1
      · exact h hz.2.1
      · exact h ht0
      · exact h hu0
    · intro X Y Z T
      have hA'_eq : A' = s⁻¹ • A + (0 : ℝ) • D := by simp [A']
      rw [hA'_eq, hpf_lin, hpf_lin, hbil_lin, hQA_c, hQD_c, hB_c]
      constructor
      · field_simp [hs_pos.ne', hr_pos.ne']
        rw [hr_sq, show cA = s ^ 2 from hs_sq.symm]; ring
      · field_simp [hs_pos.ne', hr_pos.ne']
        rw [show cA = s ^ 2 from hs_sq.symm]; ring

/-! ### Part 3: Lemma 5 (Case (b) is impossible) and Corollary 6 -/

private theorem case_b_impossible (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (A D : Mat) (hdiv : IsDivisionFourSpace (spectralBlocks a b c d) A D)
    (heq : ∀ X Y Z T : ℝ,
      pfaffian (skewForm (quadricOmega X Y Z T) A) =
        pfaffian (skewForm (quadricOmega X Y Z T) D) ∧
      pfaffianBilinear (skewForm (quadricOmega X Y Z T) A)
        (skewForm (quadricOmega X Y Z T) D) = 0) :
    False := by
  -- WLOG frakB A D > 0 (if < 0, replace D by -D, which preserves all hypotheses and negates frakB!)
  suffices hmain : ∀ A D : Mat,
      IsDivisionFourSpace (spectralBlocks a b c d) A D →
      (∀ X Y Z T : ℝ,
        pfaffian (skewForm (quadricOmega X Y Z T) A) =
          pfaffian (skewForm (quadricOmega X Y Z T) D) ∧
        pfaffianBilinear (skewForm (quadricOmega X Y Z T) A)
          (skewForm (quadricOmega X Y Z T) D) = 0) →
      0 < frakB A D → False by
    have hprod := division_frakB_mul_frakD_pos a b c d hb hd A D hdiv
    rcases lt_or_gt_of_ne (left_ne_zero_of_mul hprod.ne') with hneg | hpos
    · apply hmain A (-D)
      · intro r s t u hne4
        have hcomb : r • (1 : Mat) + s • spectralBlocks a b c d + t • A + u • (-D) =
            r • (1 : Mat) + s • spectralBlocks a b c d + t • A + (-u) • D := by module
        rw [hcomb]; apply hdiv
        rcases hne4 with h | h | h | h
        · exact Or.inl h
        · exact Or.inr (Or.inl h)
        · exact Or.inr (Or.inr (Or.inl h))
        · exact Or.inr (Or.inr (Or.inr (neg_ne_zero.mpr h)))
      · intro X Y Z T
        have hskew_neg : skewForm (quadricOmega X Y Z T) (-D) = -skewForm (quadricOmega X Y Z T) D := by
          simp [skewForm, Matrix.transpose_neg]; abel
        rw [hskew_neg]
        have hpf_neg : pfaffian (-skewForm (quadricOmega X Y Z T) D) =
            pfaffian (skewForm (quadricOmega X Y Z T) D) := by simp [pfaffian]
        have hbil_neg : pfaffianBilinear (skewForm (quadricOmega X Y Z T) A)
            (-skewForm (quadricOmega X Y Z T) D) =
            -pfaffianBilinear (skewForm (quadricOmega X Y Z T) A)
              (skewForm (quadricOmega X Y Z T) D) := by simp [pfaffianBilinear]; ring
        rw [hpf_neg, hbil_neg, (heq X Y Z T).1, (heq X Y Z T).2, neg_zero]; exact ⟨rfl, rfl⟩
      · have hflip : frakB A (-D) = -frakB A D := by
          simp [frakB, phi1, phi2, blkB, blkBp, planarLinear, planarAntilinear, cross12,
            Complex.normSq_apply]
          ring
        linarith
    · exact hmain A D hdiv heq hpos
  clear A D hdiv heq
  intro A D hdiv heq hfb_pos
  have hfd_pos : 0 < frakD A D :=
    pos_of_mul_pos_right (division_frakB_mul_frakD_pos a b c d hb hd A D hdiv) hfb_pos.le
  have hdivA : IsDivisionTriple (spectralBlocks a b c d) A :=
    fun r s t h => by simpa using hdiv r s t 0 (by tauto)
  have hdivD : IsDivisionTriple (spectralBlocks a b c d) D :=
    fun r s t h => by simpa using hdiv r s 0 t (by tauto)
  -- Define the 12 complex Fourier coefficients φ₁, φ₂
  let ep1 := phi1 blkEp A D; let ep2 := phi2 blkEp A D
  let b1 := phi1 blkB A D;   let b2 := phi2 blkB A D
  let bp1 := phi1 blkBp A D; let bp2 := phi2 blkBp A D
  let d1 := phi1 blkD A D;   let d2 := phi2 blkD A D
  let dp1 := phi1 blkDp A D; let dp2 := phi2 blkDp A D
  let gp1 := phi1 blkGp A D; let gp2 := phi2 blkGp A D
  -- Extract Q_A(u,v) = Q_D(u,v) and Q_{A+D}(u,v) = Q_A(u,v) + Q_D(u,v) (= 2 Q_A(u,v))
  have hQ_sum (X Y Z T : ℝ) :
      pfaffian (skewForm (quadricOmega X Y Z T) (A + D)) -
        pfaffian (skewForm (quadricOmega X Y Z T) A) -
        pfaffian (skewForm (quadricOmega X Y Z T) D) = 0 := by
    have hsk : skewForm (quadricOmega X Y Z T) (A + D) =
        skewForm (quadricOmega X Y Z T) A + skewForm (quadricOmega X Y Z T) D := by
      simp [skewForm, Matrix.mul_add, Matrix.transpose_add, Matrix.add_mul]; abel
    have h1 : pfaffian (skewForm (quadricOmega X Y Z T) A + skewForm (quadricOmega X Y Z T) D) -
        pfaffian (skewForm (quadricOmega X Y Z T) A) -
        pfaffian (skewForm (quadricOmega X Y Z T) D) =
        2 * pfaffianBilinear (skewForm (quadricOmega X Y Z T) A)
          (skewForm (quadricOmega X Y Z T) D) := by
      simp [pfaffian, pfaffianBilinear]; ring
    rw [hsk, h1, (heq X Y Z T).2, mul_zero]
  -- Extract β, δ, p, q equalities by evaluating at 6 points (X, Y, Z, T)!
  have hβ_eq : betaVal A = betaVal D := by
    have h := (heq 1 0 0 0).1
    rw [pfaffian_quadricOmega_complex, pfaffian_quadricOmega_complex] at h
    simp [Complex.normSq_apply] at h; linarith
  have hβ_pol : betaVal (A + D) - betaVal A - betaVal D = 0 := by
    have h := hQ_sum 1 0 0 0
    rw [pfaffian_quadricOmega_complex, pfaffian_quadricOmega_complex, pfaffian_quadricOmega_complex] at h
    simp [Complex.normSq_apply] at h; linarith
  have hδ_eq : deltaVal A = deltaVal D := by
    have h := (heq 0 0 1 0).1
    rw [pfaffian_quadricOmega_complex, pfaffian_quadricOmega_complex] at h
    simp [Complex.normSq_apply] at h; linarith
  have hδ_pol : deltaVal (A + D) - deltaVal A - deltaVal D = 0 := by
    have h := hQ_sum 0 0 1 0
    rw [pfaffian_quadricOmega_complex, pfaffian_quadricOmega_complex, pfaffian_quadricOmega_complex] at h
    simp [Complex.normSq_apply] at h; linarith
  have hpq_diff (X Y Z T : ℝ) :
      ((pVal A - pVal D) * ((X : ℂ) - (Y : ℂ) * I) * star ((Z : ℂ) - (T : ℂ) * I)).re +
      ((qVal A - qVal D) * ((X : ℂ) - (Y : ℂ) * I) * ((Z : ℂ) - (T : ℂ) * I)).re = 0 := by
    have h := (heq X Y Z T).1
    rw [pfaffian_quadricOmega_complex, pfaffian_quadricOmega_complex, hβ_eq, hδ_eq] at h
    simp only [sub_mul, Complex.sub_re] at h ⊢; linarith
  have hp_eq : pVal A = pVal D := by
    have h1 := hpq_diff 1 0 1 0
    have h2 := hpq_diff 0 (-1) 0 (-1)
    have h3 := hpq_diff 0 (-1) 1 0
    have h4 := hpq_diff 1 0 0 (-1)
    simp at h1 h2 h3 h4
    apply Complex.ext <;> linarith
  have hq_eq : qVal A = qVal D := by
    have h1 := hpq_diff 1 0 1 0
    have h2 := hpq_diff 0 (-1) 0 (-1)
    have h3 := hpq_diff 0 (-1) 1 0
    have h4 := hpq_diff 1 0 0 (-1)
    simp at h1 h2 h3 h4
    apply Complex.ext <;> linarith
  have hpq_pol (X Y Z T : ℝ) :
      ((pVal (A + D) - pVal A - pVal D) * ((X : ℂ) - (Y : ℂ) * I) * star ((Z : ℂ) - (T : ℂ) * I)).re +
      ((qVal (A + D) - qVal A - qVal D) * ((X : ℂ) - (Y : ℂ) * I) * ((Z : ℂ) - (T : ℂ) * I)).re = 0 := by
    have h := hQ_sum X Y Z T
    rw [pfaffian_quadricOmega_complex, pfaffian_quadricOmega_complex, pfaffian_quadricOmega_complex] at h
    have hβ0 : -(betaVal (A + D) - betaVal A - betaVal D) * Complex.normSq ((X : ℂ) - (Y : ℂ) * I) = 0 := by
      rw [hβ_pol]; ring
    have hδ0 : -(deltaVal (A + D) - deltaVal A - deltaVal D) * Complex.normSq ((Z : ℂ) - (T : ℂ) * I) = 0 := by
      rw [hδ_pol]; ring
    simp only [sub_mul, Complex.sub_re] at h ⊢; linarith
  have hp_pol : pVal (A + D) - pVal A - pVal D = 0 := by
    have h1 := hpq_pol 1 0 1 0
    have h2 := hpq_pol 0 (-1) 0 (-1)
    have h3 := hpq_pol 0 (-1) 1 0
    have h4 := hpq_pol 1 0 0 (-1)
    simp at h1 h2 h3 h4
    apply Complex.ext <;> simp <;> linarith
  have hq_pol : qVal (A + D) - qVal A - qVal D = 0 := by
    have h1 := hpq_pol 1 0 1 0
    have h2 := hpq_pol 0 (-1) 0 (-1)
    have h3 := hpq_pol 0 (-1) 1 0
    have h4 := hpq_pol 1 0 0 (-1)
    simp at h1 h2 h3 h4
    apply Complex.ext <;> simp <;> linarith
  -- Deduce the 6 minor equations!
  have hm12 : bp1 * star bp2 = b1 * star b2 := by
    have h1 : (betaVal A - betaVal D : ℂ) / 2 - I * ((betaVal (A + D) - betaVal A - betaVal D : ℂ) / 2) = 0 := by
      have hp : (betaVal (A + D) : ℂ) - (betaVal A : ℂ) - (betaVal D : ℂ) = 0 := by exact_mod_cast hβ_pol
      rw [hp, hβ_eq]; simp
    have hid : (betaVal A - betaVal D : ℂ) / 2 - I * ((betaVal (A + D) - betaVal A - betaVal D : ℂ) / 2) =
        2 * (bp1 * star bp2 - b1 * star b2) := by
      apply Complex.ext <;>
        simp [bp1, bp2, b1, b2, phi1, phi2, betaVal, blkB, blkBp, planarLinear, planarAntilinear,
          cross12, Matrix.det_fin_two] <;> ring
    rw [hid] at h1
    exact sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left two_ne_zero)
  have hm34 : dp1 * star dp2 = d1 * star d2 := by
    have h1 : (deltaVal A - deltaVal D : ℂ) / 2 - I * ((deltaVal (A + D) - deltaVal A - deltaVal D : ℂ) / 2) = 0 := by
      have hp : (deltaVal (A + D) : ℂ) - (deltaVal A : ℂ) - (deltaVal D : ℂ) = 0 := by exact_mod_cast hδ_pol
      rw [hp, hδ_eq]; simp
    have hid : (deltaVal A - deltaVal D : ℂ) / 2 - I * ((deltaVal (A + D) - deltaVal A - deltaVal D : ℂ) / 2) =
        2 * (dp1 * star dp2 - d1 * star d2) := by
      apply Complex.ext <;>
        simp [dp1, dp2, d1, d2, phi1, phi2, deltaVal, blkD, blkDp, planarLinear, planarAntilinear,
          cross21, Matrix.det_fin_two] <;> ring
    rw [hid] at h1
    exact sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left two_ne_zero)
  have hm14 : ep1 * star gp2 = b1 * star d2 := by
    have h1 : (pVal A - pVal D) / 2 - I * ((pVal (A + D) - pVal A - pVal D) / 2) = 0 := by
      rw [hp_pol, hp_eq]; simp
    have hid : (pVal A - pVal D) / 2 - I * ((pVal (A + D) - pVal A - pVal D) / 2) =
        2 * (ep1 * star gp2 - b1 * star d2) := by
      apply Complex.ext <;>
        simp [ep1, gp2, b1, d2, phi1, phi2, pVal, blkEp, blkGp, blkB, blkD,
          planarLinear, planarAntilinear, diagonal11, diagonal22, cross12, cross21] <;> ring
    rw [hid] at h1
    exact sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left two_ne_zero)
  have hm23c : ep2 * star gp1 = b2 * star d1 := by
    have h1 : (pVal A - pVal D) / 2 + I * ((pVal (A + D) - pVal A - pVal D) / 2) = 0 := by
      rw [hp_pol, hp_eq]; simp
    have hid : (pVal A - pVal D) / 2 + I * ((pVal (A + D) - pVal A - pVal D) / 2) =
        2 * (ep2 * star gp1 - b2 * star d1) := by
      apply Complex.ext <;>
        simp [ep2, gp1, b2, d1, phi1, phi2, pVal, blkEp, blkGp, blkB, blkD,
          planarLinear, planarAntilinear, diagonal11, diagonal22, cross12, cross21] <;> ring
    rw [hid] at h1
    exact sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left two_ne_zero)
  have hm13 : bp1 * dp1 = ep1 * gp1 := by
    have h1 : (qVal A - qVal D) / 2 - I * ((qVal (A + D) - qVal A - qVal D) / 2) = 0 := by
      rw [hq_pol, hq_eq]; simp
    have hid : (qVal A - qVal D) / 2 - I * ((qVal (A + D) - qVal A - qVal D) / 2) =
        2 * (bp1 * dp1 - ep1 * gp1) := by
      apply Complex.ext <;>
        simp [bp1, dp1, ep1, gp1, phi1, qVal, blkEp, blkGp, blkBp, blkDp,
          planarAntilinear, diagonal11, diagonal22, cross12, cross21] <;> ring
    rw [hid] at h1
    exact sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left two_ne_zero)
  -- Nonvanishing of bp1, dp1, ep1, gp1
  let β₀ := Complex.normSq bp1 + Complex.normSq bp2 - Complex.normSq b1 - Complex.normSq b2
  let δ₀ := Complex.normSq dp1 + Complex.normSq dp2 - Complex.normSq d1 - Complex.normSq d2
  have hβ₀_eq : β₀ = (betaVal A + betaVal D) / 2 := by
    simp [β₀, bp1, bp2, b1, b2, phi1, phi2, betaVal, blkB, blkBp, planarLinear, planarAntilinear,
      cross12, Complex.normSq_apply, Matrix.det_fin_two]; ring
  have hδ₀_eq : δ₀ = (deltaVal A + deltaVal D) / 2 := by
    simp [δ₀, dp1, dp2, d1, d2, phi1, phi2, deltaVal, blkD, blkDp, planarLinear, planarAntilinear,
      cross21, Complex.normSq_apply, Matrix.det_fin_two]; ring
  have hβ₀_pos : 0 < β₀ := by
    rw [hβ₀_eq]
    have hA := (division_crossBlocks_det_neg a b c d hb hd A hdivA).1
    have hD := (division_crossBlocks_det_neg a b c d hb hd D hdivD).1
    unfold betaVal; linarith
  have hδ₀_pos : 0 < δ₀ := by
    rw [hδ₀_eq]
    have hA := (division_crossBlocks_det_neg a b c d hb hd A hdivA).2
    have hD := (division_crossBlocks_det_neg a b c d hb hd D hdivD).2
    unfold deltaVal; linarith
  have hbp1_ne : bp1 ≠ 0 := by
    intro h0
    have hsum : β₀ + frakB A D = 2 * (Complex.normSq bp1 - Complex.normSq b2) := by
      dsimp [β₀, frakB, bp1, bp2, b1, b2]; ring
    rw [h0, map_zero] at hsum; linarith [Complex.normSq_nonneg b2]
  have hdp1_ne : dp1 ≠ 0 := by
    intro h0
    have hsum : δ₀ + frakD A D = 2 * (Complex.normSq dp1 - Complex.normSq d2) := by
      dsimp [δ₀, frakD, dp1, dp2, d1, d2]; ring
    rw [h0, map_zero] at hsum; linarith [Complex.normSq_nonneg d2]
  have hep1_ne : ep1 ≠ 0 := by
    intro h0; rw [h0, zero_mul] at hm13; exact mul_ne_zero hbp1_ne hdp1_ne hm13
  have hgp1_ne : gp1 ≠ 0 := by
    intro h0; rw [h0, mul_zero] at hm13; exact mul_ne_zero hbp1_ne hdp1_ne hm13
  -- Rank-one vectors y and ξ
  let y0 : ℂ := 1
  let y1 : ℂ := star b2 / bp1
  let y2 : ℂ := dp1 / ep1
  let y3 : ℂ := star d2 / ep1
  let ξ0 : ℂ := d1 * ep1 / dp1
  let ξ1 : ℂ := ep1
  let ξ2 : ℂ := b1
  let ξ3 : ℂ := bp1
  have h_gp1 : gp1 = y2 * ξ3 := by
    dsimp only [y2, ξ3]; rw [div_mul_eq_mul_div, eq_div_iff hep1_ne]; linear_combination -hm13
  have h_sbp2 : star bp2 = y1 * ξ2 := by
    dsimp only [y1, ξ2]; rw [div_mul_eq_mul_div, eq_div_iff hbp1_ne]; linear_combination hm12
  have h_sdp2 : star dp2 = y3 * ξ0 := by
    dsimp only [y3, ξ0]; rw [div_mul_div_comm, eq_div_iff (mul_ne_zero hep1_ne hdp1_ne)]
    linear_combination ep1 * hm34
  have h_sgp2 : star gp2 = y3 * ξ2 := by
    dsimp only [y3, ξ2]; rw [div_mul_eq_mul_div, eq_div_iff hep1_ne]; linear_combination hm14
  have h_sep2 : star ep2 = y1 * ξ0 := by
    have hst : star ep2 * gp1 = star b2 * d1 := by
      have := congrArg star hm23c; simpa [star_mul, mul_comm] using this
    dsimp [y1, ξ0]
    rw [div_mul_div_comm, eq_div_iff (mul_ne_zero hbp1_ne hdp1_ne)]
    calc
      star ep2 * (bp1 * dp1) = star ep2 * (ep1 * gp1) := by rw [hm13]
      _ = (star ep2 * gp1) * ep1 := by ring
      _ = star b2 * (d1 * ep1) := by rw [hst]; ring
  have h_ep1 : ep1 = y0 * ξ1 := by simp [y0, ξ1]
  have h_b1 : b1 = y0 * ξ2 := by simp [y0, ξ2]
  have h_bp1 : bp1 = y0 * ξ3 := by simp [y0, ξ3]
  have h_sb2 : star b2 = y1 * ξ3 := by dsimp [y1, ξ3]; field_simp [hbp1_ne]
  have h_d1 : d1 = y2 * ξ0 := by dsimp [y2, ξ0]; field_simp [hep1_ne, hdp1_ne]
  have h_dp1 : dp1 = y2 * ξ1 := by dsimp [y2, ξ1]; field_simp [hep1_ne]
  have h_sd2 : star d2 = y3 * ξ1 := by dsimp [y3, ξ1]; field_simp [hep1_ne]
  -- S4.6 sign identities: Y₁, Y₂ > 0 and Ξ₁, Ξ₂ < 0 ⇒ Y₁ * Ξ₁ < 0
  let Y₁ : ℝ := Complex.normSq y0 - Complex.normSq y1
  let Y₂ : ℝ := Complex.normSq y2 - Complex.normSq y3
  let Ξ₁ : ℝ := Complex.normSq ξ0 - Complex.normSq ξ1
  let Ξ₂ : ℝ := Complex.normSq ξ2 - Complex.normSq ξ3
  have hS46_b : frakB A D = Y₁ * (Complex.normSq ξ2 + Complex.normSq ξ3) := by
    have hns1 : Complex.normSq bp2 = Complex.normSq (star bp2) := by simp
    have hns2 : Complex.normSq b2 = Complex.normSq (star b2) := by simp
    dsimp [frakB, Y₁]
    change Complex.normSq b1 + Complex.normSq bp1 - Complex.normSq b2 - Complex.normSq bp2 = _
    rw [hns1, hns2, h_b1, h_bp1, h_sb2, h_sbp2]
    simp only [map_mul]; ring
  have hS46_d : frakD A D = Y₂ * (Complex.normSq ξ0 + Complex.normSq ξ1) := by
    have hns1 : Complex.normSq dp2 = Complex.normSq (star dp2) := by simp
    have hns2 : Complex.normSq d2 = Complex.normSq (star d2) := by simp
    dsimp [frakD, Y₂]
    change Complex.normSq d1 + Complex.normSq dp1 - Complex.normSq d2 - Complex.normSq dp2 = _
    rw [hns1, hns2, h_d1, h_dp1, h_sd2, h_sdp2]
    simp only [map_mul]; ring
  have hS46_β : β₀ = -Y₁ * Ξ₂ := by
    have hns1 : Complex.normSq bp2 = Complex.normSq (star bp2) := by simp
    have hns2 : Complex.normSq b2 = Complex.normSq (star b2) := by simp
    dsimp [β₀, Y₁, Ξ₂]
    rw [hns1, hns2, h_b1, h_bp1, h_sb2, h_sbp2]
    simp only [map_mul]; ring
  have hS46_δ : δ₀ = -Y₂ * Ξ₁ := by
    have hns1 : Complex.normSq dp2 = Complex.normSq (star dp2) := by simp
    have hns2 : Complex.normSq d2 = Complex.normSq (star d2) := by simp
    dsimp [δ₀, Y₂, Ξ₁]
    rw [hns1, hns2, h_d1, h_dp1, h_sd2, h_sdp2]
    simp only [map_mul]; ring
  have hY₁_pos : 0 < Y₁ := by
    have hpos : 0 < Complex.normSq ξ2 + Complex.normSq ξ3 := by
      have : 0 < Complex.normSq ξ3 := Complex.normSq_pos.mpr hbp1_ne
      linarith [Complex.normSq_nonneg ξ2]
    nlinarith
  have hY₂_pos : 0 < Y₂ := by
    have hpos : 0 < Complex.normSq ξ0 + Complex.normSq ξ1 := by
      have : 0 < Complex.normSq ξ1 := Complex.normSq_pos.mpr hep1_ne
      linarith [Complex.normSq_nonneg ξ0]
    nlinarith
  have hΞ₁_neg : Ξ₁ < 0 := by nlinarith
  have hYΞ_neg : Y₁ * Ξ₁ < 0 := mul_neg_of_pos_of_neg hY₁_pos hΞ₁_neg
  -- Choose real λ, μ so H₁ = λ + μ(a + i b) + blkE A - y0 * ξ0 - star y1 * star ξ1 = 0
  let w₁ : ℂ := blkE A - y0 * ξ0 - star y1 * star ξ1
  let μ : ℝ := -w₁.im / b
  let lam : ℝ := -w₁.re - μ * a
  have hH₁ : (lam : ℂ) + (μ : ℂ) * ((a : ℂ) + (b : ℂ) * I) + w₁ = 0 := by
    apply Complex.ext
    · simp [lam, μ]
    · simp [lam, μ, div_mul_cancel₀ _ hb.ne']
  let X : Mat := lam • (1 : Mat) + μ • spectralBlocks a b c d + A
  let H₂ : ℂ := (lam : ℂ) + (μ : ℂ) * ((c : ℂ) + (d : ℂ) * I) + blkG A - y2 * ξ2 - star y3 * star ξ3
  -- Conjugate cMat X by Pc = !![1, I, 0, 0; 1, -I, 0, 0; 0, 0, 1, I; 0, 0, 1, -I]
  let Pc : Matrix (Fin 4) (Fin 4) ℂ :=
    !![1, I, 0, 0; 1, -I, 0, 0; 0, 0, 1, I; 0, 0, 1, -I]
  let PcInv : Matrix (Fin 4) (Fin 4) ℂ :=
    !![1 / 2, 1 / 2, 0, 0; -I / 2, I / 2, 0, 0; 0, 0, 1 / 2, 1 / 2; 0, 0, -I / 2, I / 2]
  have hPc_inv : Pc * PcInv = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      simp [Pc, PcInv, Matrix.mul_apply, Fin.sum_univ_four] <;> norm_num
  let Y_vec : Fin 4 → ℂ := ![y0, y1, y2, y3]
  let Xi_vec : Fin 4 → ℂ := ![ξ0, ξ1, ξ2, ξ3]
  let Yt_vec : Fin 4 → ℂ := ![star y1, star y0, star y3, star y2]
  let Xit_vec : Fin 4 → ℂ := ![star ξ1, star ξ0, star ξ3, star ξ2]
  let Xm : Matrix (Fin 4) (Fin 4) ℂ :=
    Matrix.diagonal ![0, 0, H₂, star H₂] +
      Matrix.vecMulVec Y_vec Xi_vec + Matrix.vecMulVec Yt_vec Xit_vec
  -- Check Pc * cMat X * PcInv = Xm entry by entry!
  have hX_conj : Pc * X.map Complex.ofRealHom * PcInv = Xm := by
    have hE_A : blkE A = y0 * ξ0 + star y1 * star ξ1 + w₁ := by dsimp [w₁]; ring
    have hG_A : blkG A = y2 * ξ2 + star y3 * star ξ3 +
        (H₂ - (lam : ℂ) - (μ : ℂ) * ((c : ℂ) + (d : ℂ) * I)) := by dsimp [H₂]; ring
    have h_epA : blkEp A = y0 * ξ1 + star y1 * star ξ0 := by
      have h1 : blkEp A = ep1 + ep2 := by simp [ep1, ep2, phi1, phi2]; ring
      have h2 : ep2 = star (y1 * ξ0) := by simpa using congrArg star h_sep2
      rw [h1, h_ep1, h2, star_mul, mul_comm (star ξ0)]
    have h_bA : blkB A = y0 * ξ2 + star y1 * star ξ3 := by
      have h1 : blkB A = b1 + b2 := by simp [b1, b2, phi1, phi2]; ring
      have h2 : b2 = star (y1 * ξ3) := by simpa using congrArg star h_sb2
      rw [h1, h_b1, h2, star_mul, mul_comm (star ξ3)]
    have h_bpA : blkBp A = y0 * ξ3 + star y1 * star ξ2 := by
      have h1 : blkBp A = bp1 + bp2 := by simp [bp1, bp2, phi1, phi2]; ring
      have h2 : bp2 = star (y1 * ξ2) := by simpa using congrArg star h_sbp2
      rw [h1, h_bp1, h2, star_mul, mul_comm (star ξ2)]
    have h_dA : blkD A = y2 * ξ0 + star y3 * star ξ1 := by
      have h1 : blkD A = d1 + d2 := by simp [d1, d2, phi1, phi2]; ring
      have h2 : d2 = star (y3 * ξ1) := by simpa using congrArg star h_sd2
      rw [h1, h_d1, h2, star_mul, mul_comm (star ξ1)]
    have h_dpA : blkDp A = y2 * ξ1 + star y3 * star ξ0 := by
      have h1 : blkDp A = dp1 + dp2 := by simp [dp1, dp2, phi1, phi2]; ring
      have h2 : dp2 = star (y3 * ξ0) := by simpa using congrArg star h_sdp2
      rw [h1, h_dp1, h2, star_mul, mul_comm (star ξ0)]
    have h_gpA : blkGp A = y2 * ξ3 + star y3 * star ξ2 := by
      have h1 : blkGp A = gp1 + gp2 := by simp [gp1, gp2, phi1, phi2]; ring
      have h2 : gp2 = star (y3 * ξ2) := by simpa using congrArg star h_sgp2
      rw [h1, h_gp1, h2, star_mul, mul_comm (star ξ2)]
    have hH₁_star : (lam : ℂ) + (μ : ℂ) * ((a : ℂ) - (b : ℂ) * I) + (starRingEnd ℂ) w₁ = 0 := by
      apply Complex.ext
      · have h := congrArg Complex.re hH₁; simp at h ⊢; linarith
      · have h := congrArg Complex.im hH₁; simp at h ⊢; linarith
    have hA_conj (i j : Fin 4) : (Pc * A.map Complex.ofRealHom * PcInv) i j =
        (!![blkE A, blkEp A, blkB A, blkBp A;
            star (blkEp A), star (blkE A), star (blkBp A), star (blkB A);
            blkD A, blkDp A, blkG A, blkGp A;
            star (blkDp A), star (blkD A), star (blkGp A), star (blkG A)] :
          Matrix (Fin 4) (Fin 4) ℂ) i j := by
      fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
        simp [Pc, PcInv, blkE, blkEp, blkB, blkBp, blkD, blkDp, blkG, blkGp,
          planarLinear, planarAntilinear, diagonal11, diagonal22, cross12, cross21,
          Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four,
          Complex.ofRealHom_eq_coe] <;> ring
    have hM_conj : Pc * (lam • (1 : Mat) + μ • spectralBlocks a b c d).map Complex.ofRealHom * PcInv =
        Matrix.diagonal ![(lam : ℂ) + (μ : ℂ) * ((a : ℂ) + (b : ℂ) * I),
                          (lam : ℂ) + (μ : ℂ) * ((a : ℂ) - (b : ℂ) * I),
                          (lam : ℂ) + (μ : ℂ) * ((c : ℂ) + (d : ℂ) * I),
                          (lam : ℂ) + (μ : ℂ) * ((c : ℂ) - (d : ℂ) * I)] := by
      ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
        simp [Pc, PcInv, spectralBlocks, Matrix.mul_apply, Matrix.vecMul, dotProduct,
          Fin.sum_univ_four, Complex.ofRealHom_eq_coe] <;> ring
    have hX_split : Pc * X.map Complex.ofRealHom * PcInv =
        Pc * (lam • (1 : Mat) + μ • spectralBlocks a b c d).map Complex.ofRealHom * PcInv +
        Pc * A.map Complex.ofRealHom * PcInv := by
      have hmap : X.map Complex.ofRealHom =
          (lam • (1 : Mat) + μ • spectralBlocks a b c d).map Complex.ofRealHom +
            A.map Complex.ofRealHom := by ext i j; simp [X]
      rw [hmap, Matrix.mul_add, Matrix.add_mul]
    rw [hX_split, hM_conj]
    ext i j
    simp only [Matrix.add_apply, hA_conj i j]
    fin_cases i <;> fin_cases j <;>
      simp [Xm, Y_vec, Xi_vec, Yt_vec, Xit_vec, 
        hE_A, hG_A, h_epA, h_bA, h_bpA, h_dA, h_dpA, h_gpA,
        star_add, star_mul] <;>
      first | linear_combination hH₁ | linear_combination hH₁_star | ring
  -- S4.7 determinant identity: det Xm = normSq H₂ * Y₁ * Ξ₁
  have hXm_det : Xm.det = ((Complex.normSq H₂ * (Y₁ * Ξ₁) : ℝ) : ℂ) := by
    have hdet_eq : Xm.det = (H₂ * star H₂) * (y0 * star y0 - y1 * star y1) *
        (ξ0 * star ξ0 - ξ1 * star ξ1) := by
      rw [Matrix.det_succ_row_zero]
      simp [Xm, Y_vec, Xi_vec, Yt_vec, Xit_vec, 
        Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
      ring
    rw [hdet_eq]
    have hns (z : ℂ) : z * star z = (Complex.normSq z : ℂ) := Complex.mul_conj z
    rw [hns H₂, hns y0, hns y1, hns ξ0, hns ξ1]
    dsimp [Y₁, Ξ₁]; push_cast; ring
  have hX_det_c : (X.det : ℂ) = Xm.det := by
    have h1 := congrArg Matrix.det hX_conj
    have hmap : (X.map Complex.ofRealHom).det = (X.det : ℂ) := by
      change (RingHom.mapMatrix Complex.ofRealHom X).det = Complex.ofRealHom X.det
      rw [← RingHom.map_det]
    rw [Matrix.det_mul, Matrix.det_mul, hmap] at h1
    have hPc_det : Pc.det * PcInv.det = 1 := by
      rw [← Matrix.det_mul, hPc_inv, Matrix.det_one]
    have h2 : Pc.det * (X.det : ℂ) * PcInv.det = (Pc.det * PcInv.det) * (X.det : ℂ) := by ring
    rw [h2, hPc_det, one_mul] at h1
    exact h1
  have hX_det_real : X.det = Complex.normSq H₂ * (Y₁ * Ξ₁) :=
    Complex.ofReal_injective (hX_det_c.trans hXm_det)
  have hX_det_pos : 0 < X.det := division_slice_det_pos (spectralBlocks a b c d) A D hdiv lam μ
  have hX_det_nonpos : X.det ≤ 0 := by
    rw [hX_det_real]
    exact mul_nonpos_of_nonneg_of_nonpos (Complex.normSq_nonneg H₂) hYΞ_neg.le
  linarith

/-- **R34 Corollary 6**: for a division 4-space at a simple slice `M`, `Δ_M ≤ 0` everywhere
on `Sym_M` forces `Q_{x A + y D} ≤ 0` everywhere on `Sym_M`. -/
public theorem delta_nonpos_imp_pfaffian_nonpos (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d)
    (A D : Mat) (hdiv : IsDivisionFourSpace (spectralBlocks a b c d) A D)
    (hΔ : ∀ X Y Z T : ℝ, pencilPfaffianDiscriminant (quadricOmega X Y Z T) A D ≤ 0) :
    ∀ x y X Y Z T : ℝ, pfaffian (skewForm (quadricOmega X Y Z T) (x • A + y • D)) ≤ 0 := by
  rcases delta_nonpos_imp_cases a b c d hb hd A D hdiv hΔ with hA | ⟨A', D', hdiv', heq'⟩
  · exact hA
  · exact absurd (case_b_impossible a b c d hb hd A' D' hdiv' heq') False.elim

/-! ### Part 4: Commutation with `C_- = diag(J, -J)` implies real tensor rank ≤ 8 -/

private def reflectCminus : Mat := Matrix.diagonal ![1, 1, 1, -1]

private def unRealify2 (B : Mat) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![⟨B 0 0, B 1 0⟩, ⟨B 0 2, B 1 2⟩;
     ⟨B 2 0, B 3 0⟩, ⟨B 2 2, B 3 2⟩]

private theorem realify2_of_comm_J4 (B : Mat)
    (hcomm : B * spectralBlocks 0 1 0 1 = spectralBlocks 0 1 0 1 * B) :
    realify₂ (unRealify2 B) = B := by
  have he (i j : Fin 4) : (B * spectralBlocks 0 1 0 1) i j =
      (spectralBlocks 0 1 0 1 * B) i j := congrFun (congrFun hcomm i) j
  have h00 := he 0 0; have h01 := he 0 1; have h02 := he 0 2; have h03 := he 0 3
  have h20 := he 2 0; have h21 := he 2 1; have h22 := he 2 2; have h23 := he 2 3
  simp [spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four] at h00 h01 h02 h03 h20 h21 h22 h23
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [realify₂, unRealify2] <;> linarith

private theorem hasRankLe_eight_of_commutes_Cminus (M A D : Mat)
    (hM : M * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * M)
    (hA : A * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * A)
    (hD : D * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * D) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  let R := reflectCminus
  have hR_sq : R * R = 1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [R, reflectCminus, Matrix.mul_apply, Fin.sum_univ_four]
  have hR_conj : R * spectralBlocks 0 1 0 (-1) * R = spectralBlocks 0 1 0 1 := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [R, reflectCminus, spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four]
  have hcomm_conj (B : Mat) (hB : B * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * B) :
      (R * B * R) * spectralBlocks 0 1 0 1 = spectralBlocks 0 1 0 1 * (R * B * R) := by
    rw [← hR_conj]
    calc
      R * B * R * (R * spectralBlocks 0 1 0 (-1) * R)
          = R * B * (R * R) * spectralBlocks 0 1 0 (-1) * R := by simp only [Matrix.mul_assoc]
      _ = R * (B * spectralBlocks 0 1 0 (-1)) * R := by rw [hR_sq, Matrix.mul_one]; simp only [Matrix.mul_assoc]
      _ = R * (spectralBlocks 0 1 0 (-1) * B) * R := by rw [hB]
      _ = R * spectralBlocks 0 1 0 (-1) * (R * R) * B * R := by rw [hR_sq, Matrix.mul_one]; simp only [Matrix.mul_assoc]
      _ = R * spectralBlocks 0 1 0 (-1) * R * (R * B * R) := by simp only [Matrix.mul_assoc]
  let slices : Fin 4 → Mat := ![1, M, A, D]
  let T : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ := fun k => unRealify2 (R * slices k * R)
  have hreal (k : Fin 4) : realify₂ (T k) = R * slices k * R := by
    apply realify2_of_comm_J4
    apply hcomm_conj
    fin_cases k
    · simp [slices]
    · exact hM
    · exact hA
    · exact hD
  have hm2c : HasRankLe (fun k => realify₂ (T k)) 8 := m2c_universal_rank_le_eight T
  have hback := hasRankLe_mul_right R (hasRankLe_mul_left R hm2c)
  convert hback using 1
  funext k
  change slices k = R * realify₂ (T k) * R
  rw [hreal k]
  calc
    slices k = (R * R) * slices k * (R * R) := by rw [hR_sq, Matrix.one_mul, Matrix.mul_one]
    _ = R * (R * slices k * R) * R := by simp only [Matrix.mul_assoc]

/-! ### Part 5: Crown-Jewel Theorem — Unconditional Rank ≤ 8 for Every Simple-Spectrum Division 4-Space -/

private theorem isDivisionFourSpace_conj_rot (M A D P : Mat) (φ : ℝ) (hP : P.det ≠ 0)
    (hdiv : IsDivisionFourSpace M A D) :
    IsDivisionFourSpace
      (P⁻¹ * (Real.cos φ • M + Real.sin φ • A) * P)
      (P⁻¹ * (-Real.sin φ • M + Real.cos φ • A) * P)
      (P⁻¹ * D * P) := by
  intro r s t u hne4
  have hcomb :
      r • (1 : Mat) + s • (P⁻¹ * (Real.cos φ • M + Real.sin φ • A) * P) +
        t • (P⁻¹ * (-Real.sin φ • M + Real.cos φ • A) * P) + u • (P⁻¹ * D * P) =
      P⁻¹ * (r • (1 : Mat) + (s * Real.cos φ - t * Real.sin φ) • M +
        (s * Real.sin φ + t * Real.cos φ) • A + u • D) * P := by
    have h1 : r • (1 : Mat) = P⁻¹ * (r • (1 : Mat)) * P := by
      rw [Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one,
        Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP)]
    calc
      r • (1 : Mat) + s • (P⁻¹ * (Real.cos φ • M + Real.sin φ • A) * P) +
          t • (P⁻¹ * (-Real.sin φ • M + Real.cos φ • A) * P) + u • (P⁻¹ * D * P)
          = P⁻¹ * (r • (1 : Mat)) * P + P⁻¹ * (s • (Real.cos φ • M + Real.sin φ • A)) * P +
            P⁻¹ * (t • (-Real.sin φ • M + Real.cos φ • A)) * P + P⁻¹ * (u • D) * P := by
        conv_lhs => rw [h1]
        simp only [Matrix.mul_smul, Matrix.smul_mul]
      _ = P⁻¹ * (r • (1 : Mat) + s • (Real.cos φ • M + Real.sin φ • A) +
            t • (-Real.sin φ • M + Real.cos φ • A) + u • D) * P := by
        simp only [Matrix.mul_add, Matrix.add_mul]
      _ = P⁻¹ * (r • (1 : Mat) + (s * Real.cos φ - t * Real.sin φ) • M +
            (s * Real.sin φ + t * Real.cos φ) • A + u • D) * P := by
        congr 1; congr 1; module
  rw [hcomb, Matrix.det_mul, Matrix.det_mul, Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
  have hdet_inner : (r • (1 : Mat) + (s * Real.cos φ - t * Real.sin φ) • M +
      (s * Real.sin φ + t * Real.cos φ) • A + u • D).det ≠ 0 := by
    apply hdiv
    by_contra! hz
    have hs : s = 0 := by
      linear_combination Real.cos φ * hz.2.1 + Real.sin φ * hz.2.2.1 -
        s * (Real.cos_sq_add_sin_sq φ)
    have ht : t = 0 := by
      linear_combination -Real.sin φ * hz.2.1 + Real.cos φ * hz.2.2.1 -
        t * (Real.cos_sq_add_sin_sq φ)
    rcases hne4 with h | h | h | h
    · exact h hz.1
    · exact h hs
    · exact h ht
    · exact h hz.2.2.2
  exact mul_ne_zero (mul_ne_zero (inv_ne_zero hP) hdet_inner) hP

private theorem hasRankLe_undo_conj_rot (M A D P : Mat) (φ : ℝ) (hP : P.det ≠ 0)
    (h : HasRankLe (fun i : Fin 4 =>
      ![1, P⁻¹ * (Real.cos φ • M + Real.sin φ • A) * P,
           P⁻¹ * (-Real.sin φ • M + Real.cos φ • A) * P,
           P⁻¹ * D * P] i) 8) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  have hconj := hasRankLe_mul_right P⁻¹ (hasRankLe_mul_left P h)
  let R : Mat := !![1, 0, 0, 0; 0, Real.cos φ, -Real.sin φ, 0; 0, Real.sin φ, Real.cos φ, 0; 0, 0, 0, 1]
  have hrot := hasRankLe_slice_map R hconj
  convert hrot using 1
  have hPP : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hP)
  have hundo (B : Mat) : P * (P⁻¹ * B * P) * P⁻¹ = B := by
    calc
      P * (P⁻¹ * B * P) * P⁻¹ = (P * P⁻¹) * B * (P * P⁻¹) := by simp only [Matrix.mul_assoc]
      _ = B := by rw [hPP, Matrix.one_mul, Matrix.mul_one]
  have h1 : P * (1 : Mat) * P⁻¹ = 1 := by rw [Matrix.mul_one, hPP]
  ext k i j
  fin_cases k
  · simp [Fin.sum_univ_four, R, hPP]
  · simp [Fin.sum_univ_four, R, hundo]
    linear_combination M i j * (Real.cos_sq_add_sin_sq φ).symm
  · simp [Fin.sum_univ_four, R, hundo]
    linear_combination A i j * (Real.cos_sq_add_sin_sq φ).symm
  · simp [Fin.sum_univ_four, R, hundo]

private theorem hasRankLe_swap_AD (M A D : Mat)
    (h : HasRankLe (fun i : Fin 4 => ![1, M, D, A] i) 8) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  let R : Mat := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; 0, 0, 1, 0]
  have hr := hasRankLe_slice_map R h
  convert hr using 1
  ext k i j; fin_cases k <;> simp [Fin.sum_univ_four, R]

/-- **Crown-Jewel Theorem (Simple-Spectrum Division 4-Space Rank ≤ 8)**:
every 4-dimensional real division space `⟨1, M, A, D⟩` containing a simple-spectrum
spectral-block slice `M = spectralBlocks a b c d` (`0 < b`, `0 < d`, `a ≠ c ∨ b ≠ d`)
has real tensor rank at most 8. -/
public theorem simple_division_fourSpace_hasRankLe_eight
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat)
    (hdiv : IsDivisionFourSpace (spectralBlocks a b c d) A D) :
    HasRankLe (fun i : Fin 4 => ![1, spectralBlocks a b c d, A, D] i) 8 := by
  let M := spectralBlocks a b c d
  -- Check whether any simple slice on the (M, A)-circle has Δ > 0
  by_cases hposA : ∃ (φ : ℝ) (P : Mat) (a' b' c' d' X Y Z T : ℝ),
      0 < b' ∧ 0 < d' ∧ (a' ≠ c' ∨ b' ≠ d') ∧ P.det ≠ 0 ∧
      P⁻¹ * (Real.cos φ • M + Real.sin φ • A) * P = spectralBlocks a' b' c' d' ∧
      0 < pencilPfaffianDiscriminant (quadricOmega X Y Z T)
        (P⁻¹ * (-Real.sin φ • M + Real.cos φ • A) * P) (P⁻¹ * D * P)
  · obtain ⟨φ, P, a', b', c', d', X, Y, Z, T, hb', hd', hne', hP, hM', hΔ⟩ := hposA
    have hdiv' : IsDivisionFourSpace (spectralBlocks a' b' c' d')
        (P⁻¹ * (-Real.sin φ • M + Real.cos φ • A) * P) (P⁻¹ * D * P) := by
      rw [← hM']; exact isDivisionFourSpace_conj_rot M A D P φ hP hdiv
    have hrank' := hasRankLe_eight_of_simple_division_discriminant_pos
      a' b' c' d' hb' hd' hne' _ _ hdiv' X Y Z T hΔ
    rw [← hM'] at hrank'
    exact hasRankLe_undo_conj_rot M A D P φ hP hrank'
  · -- Check whether any simple slice on the (M, D)-circle has Δ > 0
    by_cases hposD : ∃ (φ : ℝ) (P : Mat) (a' b' c' d' X Y Z T : ℝ),
        0 < b' ∧ 0 < d' ∧ (a' ≠ c' ∨ b' ≠ d') ∧ P.det ≠ 0 ∧
        P⁻¹ * (Real.cos φ • M + Real.sin φ • D) * P = spectralBlocks a' b' c' d' ∧
        0 < pencilPfaffianDiscriminant (quadricOmega X Y Z T)
          (P⁻¹ * (-Real.sin φ • M + Real.cos φ • D) * P) (P⁻¹ * A * P)
    · obtain ⟨φ, P, a', b', c', d', X, Y, Z, T, hb', hd', hne', hP, hM', hΔ⟩ := hposD
      have hdiv_swap : IsDivisionFourSpace M D A := by
        intro r s t u hne4
        have hcomb : r • (1 : Mat) + s • M + t • D + u • A =
            r • (1 : Mat) + s • M + u • A + t • D := by module
        rw [hcomb]; exact hdiv r s u t (by tauto)
      have hdiv' : IsDivisionFourSpace (spectralBlocks a' b' c' d')
          (P⁻¹ * (-Real.sin φ • M + Real.cos φ • D) * P) (P⁻¹ * A * P) := by
        rw [← hM']; exact isDivisionFourSpace_conj_rot M D A P φ hP hdiv_swap
      have hrank' := hasRankLe_eight_of_simple_division_discriminant_pos
        a' b' c' d' hb' hd' hne' _ _ hdiv' X Y Z T hΔ
      rw [← hM'] at hrank'
      exact hasRankLe_swap_AD M A D (hasRankLe_undo_conj_rot M D A P φ hP hrank')
    · -- Otherwise Δ ≤ 0 everywhere on both circles ⇒ Q ≤ 0 by Corollary 6 ⇒ A and D commute with C_- by Lemma 7!
      push Not at hposA hposD
      have hdivA : IsDivisionTriple M A := fun r s t h => by simpa [M] using hdiv r s t 0 (by tauto)
      have hdivD : IsDivisionTriple M D := fun r s t h => by simpa [M] using hdiv r s 0 t (by tauto)
      have hcommA : A * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * A := by
        apply triple_commutes_with_Cminus a b c d hb hd hne A hdivA
        intro φ P a' b' c' d' hb' hd' hne' hP hM' X Y Z T
        have hdiv' : IsDivisionFourSpace (spectralBlocks a' b' c' d')
            (P⁻¹ * (-Real.sin φ • M + Real.cos φ • A) * P) (P⁻¹ * D * P) := by
          rw [← hM']; exact isDivisionFourSpace_conj_rot M A D P φ hP hdiv
        have hΔ' : ∀ X' Y' Z' T' : ℝ,
            pencilPfaffianDiscriminant (quadricOmega X' Y' Z' T')
              (P⁻¹ * (-Real.sin φ • M + Real.cos φ • A) * P) (P⁻¹ * D * P) ≤ 0 :=
          fun X' Y' Z' T' => hposA φ P a' b' c' d' X' Y' Z' T' hb' hd' hne' hP hM'
        simpa using delta_nonpos_imp_pfaffian_nonpos a' b' c' d' hb' hd' _ _ hdiv' hΔ' 1 0 X Y Z T
      have hcommD : D * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * D := by
        apply triple_commutes_with_Cminus a b c d hb hd hne D hdivD
        intro φ P a' b' c' d' hb' hd' hne' hP hM' X Y Z T
        have hdiv_swap : IsDivisionFourSpace M D A := by
          intro r s t u hne4
          have hcomb : r • (1 : Mat) + s • M + t • D + u • A =
              r • (1 : Mat) + s • M + u • A + t • D := by module
          rw [hcomb]; exact hdiv r s u t (by tauto)
        have hdiv' : IsDivisionFourSpace (spectralBlocks a' b' c' d')
            (P⁻¹ * (-Real.sin φ • M + Real.cos φ • D) * P) (P⁻¹ * A * P) := by
          rw [← hM']; exact isDivisionFourSpace_conj_rot M D A P φ hP hdiv_swap
        have hΔ' : ∀ X' Y' Z' T' : ℝ,
            pencilPfaffianDiscriminant (quadricOmega X' Y' Z' T')
              (P⁻¹ * (-Real.sin φ • M + Real.cos φ • D) * P) (P⁻¹ * A * P) ≤ 0 :=
          fun X' Y' Z' T' => hposD φ P a' b' c' d' X' Y' Z' T' hb' hd' hne' hP hM'
        simpa using delta_nonpos_imp_pfaffian_nonpos a' b' c' d' hb' hd' _ _ hdiv' hΔ' 1 0 X Y Z T
      have hcommM : M * spectralBlocks 0 1 0 (-1) = spectralBlocks 0 1 0 (-1) * M := by
        ext i j; fin_cases i <;> fin_cases j <;>
          simp [M, spectralBlocks, Matrix.mul_apply, Fin.sum_univ_four]
      exact hasRankLe_eight_of_commutes_Cminus M A D hcommM hcommA hcommD

/-- **Basis-free corollary**: for ANY 4-dimensional real division space `⟨1, M, A, D⟩`
where `M` is conjugate to a simple-spectrum `spectralBlocks a b c d` (`0 < b`, `0 < d`,
`a ≠ c ∨ b ≠ d`), `HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8`. -/
public theorem simple_division_fourSpace_hasRankLe_eight_of_conj
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (M A D P : Mat) (hP : P.det ≠ 0)
    (hconj : P⁻¹ * M * P = spectralBlocks a b c d)
    (hdiv : IsDivisionFourSpace M A D) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  have hdiv' : IsDivisionFourSpace (spectralBlocks a b c d) (P⁻¹ * A * P) (P⁻¹ * D * P) := by
    have h0 := isDivisionFourSpace_conj_rot M A D P 0 hP hdiv
    simpa [hconj] using h0
  have hrank' := simple_division_fourSpace_hasRankLe_eight a b c d hb hd hne
    (P⁻¹ * A * P) (P⁻¹ * D * P) hdiv'
  rw [← hconj] at hrank'
  have hundo := hasRankLe_undo_conj_rot M A D P 0 hP (by simpa using hrank')
  exact hundo


end Maxrank444.Real.Div443
