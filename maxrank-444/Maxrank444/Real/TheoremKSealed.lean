module

public import Maxrank444.Real.TheoremKStep3Sealed
public import Maxrank444.Real.FullModeInvariantPlaneSealedFinal
import Maxrank444.Real.MaxRankReal443
import Maxrank444.Real.MaxRankReal443Theorem
import Maxrank444.Real.SplitRegularPencilRank8
import Mathlib.Algebra.MvPolynomial.Equiv
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.Tactic

/-!
# Unified Theorem K assembly: persistent Pfaffian nets

Seals the unified Theorem K rank bound (`HasRankLe T 8`) from R57 §2 and
Audit #81 §§3, 6 by connecting the already-sealed components:
- Lemma Z (Zariski propagation on the cyclic Hankel chart via
  `hankel_symmetrizer_parametrization`);
- Six-minor extraction (`six_minor_formula` + `sixMinorConj` reality descent);
- Exhaustive four-way `κ` case split (zero, hyperbolic, definite, parabolic);
- Non-generic regimes (4R lines, low adjoint rank / central elements,
  real-index `Block` persistence via `modeB` rank-≤-2 locus closure, infinite
  projective rank-≤-2 loci, and singular planes).
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.PersistentPfaffianNet
open Matrix Polynomial

/-! ## 1. Simple `2R+1C` frame, six-minor net, and Pfaffian persistence -/

/-- A simple `2R+1C` eigenframe for a real slice `M`, with real indices `0, 1`
and conjugate pair indices `2, 3` swapped by `sigma`. -/
structure Simple2R1CFrame (M : Mat ℝ) where
  R : Mat ℂ
  hR : IsUnit R.det
  hr : ∀ i j, R i (sigma j) = star (R i j)
  lam1 : ℝ
  lam2 : ℝ
  z : ℂ
  hlam : lam1 ≠ lam2
  hz : z.im ≠ 0
  hM : eigenCoord R M = diagonal ![↑lam1, ↑lam2, z, star z]

/-- Off-diagonal coordinates of a real matrix in a complex eigenframe. -/
abbrev offEig (R : Mat ℂ) (X : Mat ℝ) : Mat ℂ := offdiag (eigenCoord R X)

/-- The six complementary 2×2 minors ordered `(01|23),(02|13),(03|12),(12|03),(13|02),(23|01)`. -/
def sixMinorVec {K : Type*} [CommRing K] (p : Mat K) : Fin 6 → K :=
  ![complementaryMinor p 0 1 2 3, complementaryMinor p 0 2 1 3,
    complementaryMinor p 0 3 1 2, complementaryMinor p 1 2 0 3,
    complementaryMinor p 1 3 0 2, complementaryMinor p 2 3 0 1]

/-- Bilinear polarization of `sixMinorVec`. -/
def sixMinorBilin (p d : Mat ℂ) : Fin 6 → ℂ :=
  ![polarMinor p d 0 1 2 3, polarMinor p d 0 2 1 3,
    polarMinor p d 0 3 1 2, polarMinor p d 1 2 0 3,
    polarMinor p d 1 3 0 2, polarMinor p d 2 3 0 1]

/-- Polarized four-dimensional Pfaffian, valid over any commutative ring. -/
def pfaffianBilin {K : Type*} [CommRing K] (S T : Mat K) : K :=
  S 0 1 * T 2 3 + T 0 1 * S 2 3 - (S 0 2 * T 1 3 + T 0 2 * S 1 3) +
    (S 0 3 * T 1 2 + T 0 3 * S 1 2)

/-- Vanishing of a single 2×2 minor of the polarized Pfaffian net. -/
def pfaffianMinorEq {K : Type*} [CommRing K] (H₁ H₂ X₁ Y₁ X₂ Y₂ : Mat K) : Prop :=
  pfaffianBilin (H₁ * X₁ - X₁.transpose * H₁) (H₁ * Y₁ - Y₁.transpose * H₁) *
  pfaffianBilin (H₂ * X₂ - X₂.transpose * H₂) (H₂ * Y₂ - Y₂.transpose * H₂) =
  pfaffianBilin (H₁ * X₂ - X₂.transpose * H₁) (H₁ * Y₂ - Y₂.transpose * H₁) *
  pfaffianBilin (H₂ * X₁ - X₁.transpose * H₂) (H₂ * Y₁ - Y₁.transpose * H₂)

/-- Physical persistence of the Pfaffian net on `Sym_M`: all 2×2 minors of the
polarized Pfaffian forms `{B^M_{X,Y} : X, Y ∈ V}` on `Sym_M` vanish. -/
def PfaffianNetRankLeOneAt (V : Submodule ℝ (Mat ℝ)) (M : Mat ℝ) : Prop :=
  ∀ Ω₁ Ω₂ : Mat ℝ, Ω₁.IsSymm → Ω₁ * M = M.transpose * Ω₁ →
    Ω₂.IsSymm → Ω₂ * M = M.transpose * Ω₂ →
    ∀ X₁ Y₁ X₂ Y₂ : Mat ℝ, X₁ ∈ V → Y₁ ∈ V → X₂ ∈ V → Y₂ ∈ V →
      pfaffianMinorEq Ω₁ Ω₂ X₁ Y₁ X₂ Y₂

/-- Open-box persistence in the slice space of `T`. -/
def PfaffianNetRankLeOneOnBox (T : Tensor3 ℝ 4 4 4) : Prop :=
  ∃ (t₀ : Fin 4 → ℝ) (ε : ℝ), 0 < ε ∧
    ∀ t : Fin 4 → ℝ, (∀ i, |t i - t₀ i| < ε) →
      PfaffianNetRankLeOneAt (Submodule.span ℝ (Set.range T)) (∑ k, t k • T k)

/-- Eigenframe rank-≤-1 Pfaffian net persistence on `L_M` (R57 Lemma 2.1). -/
def EigenPfaffianNetRankLeOne {M : Mat ℝ} (F : Simple2R1CFrame M) (A D : Mat ℝ) : Prop :=
  ∃ (qA qB qD : ℂ) (τ : (Fin 4 → ℂ) → ℂ), ∀ x y : ℂ, ∀ w : Fin 4 → ℂ,
    pfaffian (diagonal w * (x • eigenCoord F.R A + y • eigenCoord F.R D) -
      (x • eigenCoord F.R A + y • eigenCoord F.R D).transpose * diagonal w) =
      (qA * x ^ 2 + qB * x * y + qD * y ^ 2) * τ w

/-- Step 2 monodromy non-degeneracy at a simple `2R+1C` slice `M` for a
rank-≤-1 six-minor net with real quadratic form `κ(x, y) = a x² + b x y + c y²`. -/
def SixMinorNetNonDegenerate {M : Mat ℝ} (F : Simple2R1CFrame M)
    (A D : Mat ℝ) (a b c : ℝ) (m₀ : Fin 6 → ℂ) : Prop :=
  (m₀ = 0 ∨ (a = 0 ∧ b = 0 ∧ c = 0) →
    ¬ (InCross 0 (offEig F.R A) ∧ InCross 0 (offEig F.R D)) ∧
    ¬ (InCross 1 (offEig F.R A) ∧ InCross 1 (offEig F.R D))) ∧
  (m₀ ≠ 0 → 0 < b ^ 2 - 4 * a * c →
    ∀ x y : ℝ, (x ≠ 0 ∨ y ≠ 0) → a * x ^ 2 + b * x * y + c * y ^ 2 = 0 →
      ∀ idx : Fin 4, idx = 0 ∨ idx = 1 →
        ¬ InBlock idx (offEig F.R (x • A + y • D)) ∧ ¬ InCross idx (offEig F.R (x • A + y • D))) ∧
  (m₀ ≠ 0 → b ^ 2 - 4 * a * c < 0 →
    ∀ x y : ℂ, (x ≠ 0 ∨ y ≠ 0) → (a : ℂ) * x ^ 2 + (b : ℂ) * x * y + (c : ℂ) * y ^ 2 = 0 →
      (¬ InBlock 2 (x • offEig F.R A + y • offEig F.R D) ∧
       ¬ InBlock 3 (x • offEig F.R A + y • offEig F.R D)) ∧
      ∀ idx : Fin 4, ¬ InCross idx (x • offEig F.R A + y • offEig F.R D)) ∧
  (m₀ ≠ 0 → (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) → b ^ 2 - 4 * a * c = 0 →
    ∀ x y : ℝ, (x ≠ 0 ∨ y ≠ 0) → a * x ^ 2 + b * x * y + c * y ^ 2 = 0 →
      ∃ u v : Fin 4 → ℂ, (∀ i, u i ≠ 0) ∧ (∀ j, v j ≠ 0) ∧
        offdiag (vecMulVec u v) = offEig F.R (x • A + y • D))

/-- Real eigenvector corresponding to a real eigen-index (`0` or `1`) of `F`. -/
def realEigenvec {M : Mat ℝ} (F : Simple2R1CFrame M) (c : Fin 4) : Fin 4 → ℝ :=
  fun i => (F.R i c).re

/-! ## 2. Variety, conjugation symmetry, and six-minor extraction -/

private theorem frame_inv_reality {M : Mat ℝ} (F : Simple2R1CFrame M) :
    ∀ i j, F.R⁻¹ (sigma i) j = star (F.R⁻¹ i j) := by
  let S : Mat ℂ := fun i j => star (F.R⁻¹ (sigma i) j)
  have hS : S * F.R = 1 := by
    ext i j
    have he := congrArg (fun A : Mat ℂ => star (A (sigma i) (sigma j)))
      (Matrix.nonsing_inv_mul F.R F.hR)
    change (∑ k, star (F.R⁻¹ (sigma i) k) * F.R k j) = _
    simpa [Matrix.mul_apply, F.hr, star_sum, star_mul,
      Matrix.one_apply, sigma.injective.eq_iff, mul_comm] using he
  have he : S = F.R⁻¹ := by
    calc S = S * (F.R * F.R⁻¹) := by rw [Matrix.mul_nonsing_inv F.R F.hR, mul_one]
      _ = F.R⁻¹ := by rw [← mul_assoc, hS, one_mul]
  intro i j; exact (star_eq_iff_star_eq.mp (congrArg (fun A : Mat ℂ => A i j) he)).symm

private theorem frame_coord_reality {M : Mat ℝ} (F : Simple2R1CFrame M) (X : Mat ℝ) :
    ∀ i j, eigenCoord F.R X (sigma i) (sigma j) = star (eigenCoord F.R X i j) := fun i j => by
  simp only [eigenCoord, Matrix.mul_apply, Matrix.map_apply, frame_inv_reality F, F.hr,
    star_sum, star_mul, Complex.star_def, Complex.conj_ofReal, mul_comm]

private theorem frame_offdiag_reality {M : Mat ℝ} (F : Simple2R1CFrame M) (X : Mat ℝ) (i j : Fin 4) :
    offEig F.R X (sigma i) (sigma j) = star (offEig F.R X i j) := by
  by_cases hij : i = j
  · subst j; simp [offdiag]
  · simp only [offEig, offdiag, hij, sigma.injective.ne hij, ↓reduceIte]
    exact frame_coord_reality F X i j

private theorem offEig_linearComb {M : Mat ℝ} (F : Simple2R1CFrame M) (A D : Mat ℝ) (x y : ℝ) :
    offEig F.R (x • A + y • D) = (x : ℂ) • offEig F.R A + (y : ℂ) • offEig F.R D := by
  have hm : (x • A + y • D).map Complex.ofReal =
      (x : ℂ) • A.map Complex.ofReal + (y : ℂ) • D.map Complex.ofReal := by ext i j; simp
  have he : eigenCoord F.R (x • A + y • D) =
      (x : ℂ) • eigenCoord F.R A + (y : ℂ) • eigenCoord F.R D := by
    simp only [eigenCoord, hm, mul_add, add_mul, Matrix.mul_smul, Matrix.smul_mul]
  ext i j; by_cases h : i = j <;> simp [offEig, offdiag, h, he]

/-- Vanishing of the six canonical complementary minors gives membership in
the Lemma V union `Image ∪ Cross ∪ Block`. -/
public theorem sixMinorVec_zero_mem_variety (p : Mat ℂ)
    (hd : ∀ i, p i i = 0) (hz : sixMinorVec p = 0) :
    InImage p ∨ (∃ c, InCross c p) ∨ (∃ c, InBlock c p) := by
  have h0 : p 0 2 * p 1 3 - p 0 3 * p 1 2 = 0 := congrFun hz 0
  have h1 : p 0 1 * p 2 3 - p 0 3 * p 2 1 = 0 := congrFun hz 1
  have h2 : p 0 1 * p 3 2 - p 0 2 * p 3 1 = 0 := congrFun hz 2
  have h3 : p 1 0 * p 2 3 - p 1 3 * p 2 0 = 0 := congrFun hz 3
  have h4 : p 1 0 * p 3 2 - p 1 2 * p 3 0 = 0 := congrFun hz 4
  have h5 : p 2 0 * p 3 1 - p 2 1 * p 3 0 = 0 := congrFun hz 5
  apply sixMinorVariety_classification p hd
  intro i j k l hij hik hil hjk hjl hkl
  fin_cases i <;> fin_cases j <;> fin_cases k <;> fin_cases l <;>
    simp_all [complementaryMinor] <;> grind

/-- Quadratic expansion of the six-minor vector on a complex 2-plane. -/
public theorem sixMinorVec_linearComb (p d : Mat ℂ) (x y : ℂ) :
    sixMinorVec (x • p + y • d) =
      (x ^ 2) • sixMinorVec p + (x * y) • sixMinorBilin p d + (y ^ 2) • sixMinorVec d := by
  ext m; fin_cases m <;> simp [sixMinorVec, sixMinorBilin, complementaryMinor, polarMinor] <;> ring

/-- Vanishing of `sixMinorBilin` is identical to `PolarSystem`. -/
public theorem sixMinorBilin_eq_zero_iff_polarSystem (p d : Mat ℂ) :
    sixMinorBilin p d = 0 ↔ PolarSystem p d :=
  ⟨fun h => ⟨congrFun h 0, congrFun h 1, congrFun h 2, congrFun h 3, congrFun h 4, congrFun h 5⟩,
   fun ⟨h0, h1, h2, h3, h4, h5⟩ => by ext m; fin_cases m <;> simp [sixMinorBilin, h0, h1, h2, h3, h4, h5]⟩

/-- For a real slice at a `2R+1C` frame, `Block 2` or `Block 3` forces both,
hence `Image` via `block_pair_inImage`. -/
public theorem sigmaReal_inBlock_complex_pair_inImage {M : Mat ℝ}
    (F : Simple2R1CFrame M) (X : Mat ℝ) {c : Fin 4} (hc : c = 2 ∨ c = 3)
    (hb : InBlock c (offEig F.R X)) : InImage (offEig F.R X) := by
  have hother : InBlock (sigma c) (offEig F.R X) := fun i => by
    have hsi : sigma (sigma i) = i := Equiv.swap_apply_self 2 3 i
    have h1 := frame_offdiag_reality F X c (sigma i)
    have h2 := frame_offdiag_reality F X (sigma i) c
    rw [hsi] at h1 h2
    exact ⟨by rw [h1, (hb (sigma i)).1, star_zero], by rw [h2, (hb (sigma i)).2, star_zero]⟩
  exact block_pair_inImage _ (fun i => by simp [offdiag]) hb hother (by rcases hc with rfl | rfl <;> decide)

/-- For a real slice at a `2R+1C` frame, `Cross 2` or `Cross 3` forces both,
hence `Image` via `cross_pair_inImage`. -/
public theorem sigmaReal_inCross_complex_pair_inImage {M : Mat ℝ}
    (F : Simple2R1CFrame M) (X : Mat ℝ) {c : Fin 4} (hc : c = 2 ∨ c = 3)
    (hb : InCross c (offEig F.R X)) : InImage (offEig F.R X) := by
  have hother : InCross (sigma c) (offEig F.R X) := fun i j hi hj => by
    have hsi : sigma (sigma i) = i := Equiv.swap_apply_self 2 3 i
    have hsj : sigma (sigma j) = j := Equiv.swap_apply_self 2 3 j
    have h1 := frame_offdiag_reality F X (sigma i) (sigma j)
    rw [hsi, hsj] at h1
    rw [h1, hb (sigma i) (sigma j) (fun h => hi (by rw [← h, hsi]))
      (fun h => hj (by rw [← h, hsj])), star_zero]
  exact cross_pair_inImage _ (fun i => by simp [offdiag]) hb hother (by rcases hc with rfl | rfl <;> decide)

private def sixMinorConj (v : Fin 6 → ℂ) : Fin 6 → ℂ :=
  ![-star (v 0), star (v 2), star (v 1), star (v 4), star (v 3), -star (v 5)]

private theorem sixMinorConj_smul (z : ℂ) (v : Fin 6 → ℂ) :
    sixMinorConj (z • v) = star z • sixMinorConj v := by
  ext m; fin_cases m <;> simp [sixMinorConj, star_mul, mul_comm]

private theorem sixMinorVec_conj_fixed {M : Mat ℝ} (F : Simple2R1CFrame M) (X : Mat ℝ) :
    sixMinorConj (sixMinorVec (offEig F.R X)) = sixMinorVec (offEig F.R X) := by
  have hx := frame_coord_reality F X
  ext m; fin_cases m <;>
    simp [sixMinorConj, sixMinorVec, complementaryMinor, offEig, offdiag, ← hx,
      sigma, Equiv.swap_apply_def, neg_sub]
  ring

private theorem sixMinorBilin_conj_fixed {M : Mat ℝ} (F : Simple2R1CFrame M) (X Y : Mat ℝ) :
    sixMinorConj (sixMinorBilin (offEig F.R X) (offEig F.R Y)) =
      sixMinorBilin (offEig F.R X) (offEig F.R Y) := by
  have hx := frame_coord_reality F X; have hy := frame_coord_reality F Y
  ext m; fin_cases m <;>
    simp [sixMinorConj, sixMinorBilin, polarMinor, offEig, offdiag, ← hx, ← hy,
      sigma, Equiv.swap_apply_def] <;> ring

/-- Using R57 Lemma 2.1 (`six_minor_formula`) and `sixMinorConj` reality
descent, eigenframe Pfaffian net persistence produces a real binary quadratic
form `κ(x, y) = a x² + b x y + c y²` for `sixMinorVec` on `L_M`. -/
public theorem eigenPfaffian_to_sixMinorProportional {M : Mat ℝ}
    (F : Simple2R1CFrame M) {A D : Mat ℝ} (h : EigenPfaffianNetRankLeOne F A D) :
    ∃ (a b c : ℝ) (m₀ : Fin 6 → ℂ), ∀ x y : ℂ,
      sixMinorVec (x • offEig F.R A + y • offEig F.R D) =
        ((a : ℂ) * x ^ 2 + (b : ℂ) * x * y + (c : ℂ) * y ^ 2) • m₀ := by
  obtain ⟨qA, qB, qD, τ, hτ⟩ := h
  let mC : Fin 6 → ℂ :=
    ![-τ ![1, 1, 0, 0], τ ![1, 0, 1, 0], -τ ![1, 0, 0, 1],
      -τ ![0, 1, 1, 0], τ ![0, 1, 0, 1], -τ ![0, 0, 1, 1]]
  have hC (x y : ℂ) : sixMinorVec (x • offEig F.R A + y • offEig F.R D) =
      (qA * x ^ 2 + qB * x * y + qD * y ^ 2) • mC := by
    have heval (w : Fin 4 → ℂ) := (six_minor_formula w _).symm.trans (hτ x y w)
    ext k; fin_cases k
    · have hw := heval ![1, 1, 0, 0]; simp [sixMinorVec, mC, offEig, complementaryMinor, offdiag] at hw ⊢; linear_combination -hw
    · have hw := heval ![1, 0, 1, 0]; simp [sixMinorVec, mC, offEig, complementaryMinor, offdiag] at hw ⊢; linear_combination hw
    · have hw := heval ![1, 0, 0, 1]; simp [sixMinorVec, mC, offEig, complementaryMinor, offdiag] at hw ⊢; linear_combination -hw
    · have hw := heval ![0, 1, 1, 0]; simp [sixMinorVec, mC, offEig, complementaryMinor, offdiag] at hw ⊢; linear_combination -hw
    · have hw := heval ![0, 1, 0, 1]; simp [sixMinorVec, mC, offEig, complementaryMinor, offdiag] at hw ⊢; linear_combination hw
    · have hw := heval ![0, 0, 1, 1]; simp [sixMinorVec, mC, offEig, complementaryMinor, offdiag] at hw ⊢; linear_combination -hw
  have hVA : sixMinorVec (offEig F.R A) = qA • mC := by simpa using hC 1 0
  have hVD : sixMinorVec (offEig F.R D) = qD • mC := by simpa using hC 0 1
  have hVB : sixMinorBilin (offEig F.R A) (offEig F.R D) = qB • mC := by
    have h11 := hC 1 1; rw [sixMinorVec_linearComb, hVA, hVD] at h11
    ext k; have hk := congrFun h11 k
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, one_pow, one_mul, mul_one] at hk ⊢
    linear_combination hk
  by_cases hm : mC = 0
  · exact ⟨0, 0, 0, 0, fun x y => by rw [hC x y, hm, smul_zero, smul_zero]⟩
  by_cases hq : qA = 0 ∧ qB = 0 ∧ qD = 0
  · exact ⟨0, 0, 0, 0, fun x y => by rw [hC x y, hq.1, hq.2.1, hq.2.2]; simp⟩
  obtain ⟨k₀, hk₀⟩ : ∃ k₀, mC k₀ ≠ 0 := Function.ne_iff.mp hm
  have hdesc (c₀ : ℂ) (hc₀ : c₀ ≠ 0) (hfix : sixMinorConj (c₀ • mC) = c₀ • mC) :
      ∃ (a b c : ℝ) (m₀ : Fin 6 → ℂ), ∀ x y : ℂ,
        sixMinorVec (x • offEig F.R A + y • offEig F.R D) =
          ((a : ℂ) * x ^ 2 + (b : ℂ) * x * y + (c : ℂ) * y ^ 2) • m₀ := by
    let w₀ := c₀ • mC
    have hw₀ : w₀ k₀ ≠ 0 := mul_ne_zero hc₀ hk₀
    have hinv : c₀⁻¹ * c₀ = 1 := inv_mul_cancel₀ hc₀
    have hreal (q : ℂ) (hqf : sixMinorConj (q • mC) = q • mC) : star (q / c₀) = q / c₀ := by
      have heq : q • mC = (q / c₀) • w₀ := by
        ext k; simp only [w₀, Pi.smul_apply, smul_eq_mul, div_eq_mul_inv]
        linear_combination -q * mC k * hinv
      rw [heq, sixMinorConj_smul, hfix] at hqf
      exact mul_right_cancel₀ hw₀ (congrFun hqf k₀)
    have hrA := hreal qA (hVA ▸ sixMinorVec_conj_fixed F A)
    have hrB := hreal qB (hVB ▸ sixMinorBilin_conj_fixed F A D)
    have hrD := hreal qD (hVD ▸ sixMinorVec_conj_fixed F D)
    refine ⟨(qA / c₀).re, (qB / c₀).re, (qD / c₀).re, w₀, fun x y => ?_⟩
    rw [hC x y, Complex.conj_eq_iff_re.mp hrA, Complex.conj_eq_iff_re.mp hrB,
      Complex.conj_eq_iff_re.mp hrD]
    ext k; simp only [w₀, Pi.smul_apply, smul_eq_mul, div_eq_mul_inv]
    linear_combination -(qA * x ^ 2 + qB * x * y + qD * y ^ 2) * mC k * hinv
  by_cases hqA : qA ≠ 0; · exact hdesc qA hqA (hVA ▸ sixMinorVec_conj_fixed F A)
  by_cases hqB : qB ≠ 0; · exact hdesc qB hqB (hVB ▸ sixMinorBilin_conj_fixed F A D)
  exact hdesc qD (by tauto) (hVD ▸ sixMinorVec_conj_fixed F D)

/-! ## 3. Zariski propagation on the cyclic Hankel chart (Lemma Z) -/

private theorem mvPoly_eval_finSucc {n : ℕ} (P : MvPolynomial (Fin (n + 1)) ℝ)
    (x : ℝ) (y : Fin n → ℝ) :
    Polynomial.eval x ((MvPolynomial.finSuccEquiv ℝ n P).map (MvPolynomial.eval y)) =
      MvPolynomial.eval (Fin.cons x y) P := by
  induction P using MvPolynomial.induction_on with
  | C a =>
    have hC : MvPolynomial.finSuccEquiv ℝ n (MvPolynomial.C a) = Polynomial.C (MvPolynomial.C a) := by
      rw [← MvPolynomial.algebraMap_eq, AlgEquiv.commutes]; rfl
    simp [hC]
  | add p q hp hq => simp [hp, hq]
  | mul_X p i ih =>
    refine Fin.cases ?_ (fun j => ?_) i
    · simp [ih, MvPolynomial.finSuccEquiv_X_zero]
    · simp [ih, MvPolynomial.finSuccEquiv_X_succ]

private theorem mvPoly_eq_zero_of_box : ∀ {n : ℕ} (P : MvPolynomial (Fin n) ℝ)
    (t₀ : Fin n → ℝ) (ε : ℝ), 0 < ε →
    (∀ t : Fin n → ℝ, (∀ i, |t i - t₀ i| < ε) → MvPolynomial.eval t P = 0) → P = 0
  | 0, P, _, _, _, h => by
    have hC : P = MvPolynomial.C (MvPolynomial.eval Fin.elim0 P) := by
      clear h
      induction P using MvPolynomial.induction_on with
      | C a => simp
      | add p q hp hq =>
        calc p + q = MvPolynomial.C (MvPolynomial.eval Fin.elim0 p) +
              MvPolynomial.C (MvPolynomial.eval Fin.elim0 q) := by rw [← hp, ← hq]
          _ = MvPolynomial.C (MvPolynomial.eval Fin.elim0 (p + q)) := by rw [map_add, map_add]
      | mul_X _ i => exact Fin.elim0 i
    rw [hC, h Fin.elim0 (fun i => Fin.elim0 i), map_zero]
  | n + 1, P, t₀, ε, hε, h => by
    apply (MvPolynomial.finSuccEquiv ℝ n).injective
    rw [map_zero]
    apply AddMonoidAlgebra.ext; apply Finsupp.ext; intro d
    change (MvPolynomial.finSuccEquiv ℝ n P).coeff d = 0
    exact mvPoly_eq_zero_of_box ((MvPolynomial.finSuccEquiv ℝ n P).coeff d)
      (fun i => t₀ i.succ) ε hε fun y hy => by
        let q : Polynomial ℝ := (MvPolynomial.finSuccEquiv ℝ n P).map (MvPolynomial.eval y)
        have hq : q = 0 := Polynomial.eq_zero_of_infinite_isRoot _ <|
          (Set.Ioo_infinite (show t₀ 0 - ε < t₀ 0 + ε by linarith)).mono fun x hx => by
            change Polynomial.eval x q = 0; rw [mvPoly_eval_finSucc]
            exact h (Fin.cons x y) fun i => Fin.cases
              (by simpa using abs_sub_lt_iff.mpr ⟨by linarith [hx.2], by linarith [hx.1]⟩) hy i
        simpa [q] using congrArg (fun p : Polynomial ℝ => p.coeff d) hq

private theorem map_hankelNumerator_aux {A B : Type*} [CommRing A] [CommRing B]
    (f : A →+* B) (M : Mat A) (c h : Fin 4 → A) :
    (hankelNumerator M c h).map f = hankelNumerator (M.map f) (f ∘ c) (f ∘ h) := by
  have hseq : ∀ n, f (hankelSequence (charpolyCoeffs M) h n) =
      hankelSequence (f ∘ charpolyCoeffs M) (f ∘ h) n := fun n => by
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      rw [hankelSequence, hankelSequence]; split_ifs with hn
      · rfl
      · simp only [map_neg, map_sum, map_mul]; congr 1
        exact Finset.sum_congr rfl fun k _ => by rw [ih _ (by omega)]; rfl
  have hk : (krylovMatrix M c).map f = krylovMatrix (M.map f) (f ∘ c) := by
    ext i j; change f ((M ^ j.val *ᵥ c) i) = ((M.map f) ^ j.val *ᵥ (f ∘ c)) i
    rw [RingHom.map_mulVec, ← Matrix.map_pow]
  have hh : (hankelMatrix (charpolyCoeffs M) h).map f =
      hankelMatrix (charpolyCoeffs (M.map f)) (f ∘ h) := by
    ext i j; change f (hankelSequence _ _ _) = _
    rw [hseq]; congr 1; funext k; simp [charpolyCoeffs, Matrix.charpoly_map]
  have ha : (krylovMatrix M c).adjugate.map f = ((krylovMatrix M c).map f).adjugate :=
    f.map_adjugate _
  have ht : (krylovMatrix M c).adjugate.transpose.map f =
      ((krylovMatrix M c).adjugate.map f).transpose := rfl
  simp only [hankelNumerator, Matrix.map_mul (f := f), ht, ha, hk, hh]

private theorem hankel_minor_propagate (T : Tensor3 ℝ 4 4 4)
    (t₀ : Fin 4 → ℝ) (ε : ℝ) (hε : 0 < ε) (c m₁ m₂ : Fin 4 → ℝ) (X₁ Y₁ X₂ Y₂ : Mat ℝ)
    (hU : ∀ t : Fin 4 → ℝ, (∀ i, |t i - t₀ i| < ε) →
      pfaffianMinorEq (hankelNumerator (∑ k, t k • T k) c m₁)
        (hankelNumerator (∑ k, t k • T k) c m₂) X₁ Y₁ X₂ Y₂)
    (t₁ : Fin 4 → ℝ) :
    pfaffianMinorEq (hankelNumerator (∑ k, t₁ k • T k) c m₁)
      (hankelNumerator (∑ k, t₁ k • T k) c m₂) X₁ Y₁ X₂ Y₂ := by
  let R := MvPolynomial (Fin 4) ℝ
  let Mpoly : Mat R := ∑ k : Fin 4, (MvPolynomial.X k : R) • (T k).map MvPolynomial.C
  let H₁ : Mat R := hankelNumerator Mpoly (MvPolynomial.C ∘ c) (MvPolynomial.C ∘ m₁)
  let H₂ : Mat R := hankelNumerator Mpoly (MvPolynomial.C ∘ c) (MvPolynomial.C ∘ m₂)
  let sk (H : Mat R) (X : Mat ℝ) : Mat R :=
    H * X.map MvPolynomial.C - (X.map MvPolynomial.C).transpose * H
  let P : R :=
    pfaffianBilin (sk H₁ X₁) (sk H₁ Y₁) * pfaffianBilin (sk H₂ X₂) (sk H₂ Y₂) -
    pfaffianBilin (sk H₁ X₂) (sk H₁ Y₂) * pfaffianBilin (sk H₂ X₁) (sk H₂ Y₁)
  have heval (t : Fin 4 → ℝ) :
      MvPolynomial.eval t P =
        let K₁ := hankelNumerator (∑ k, t k • T k) c m₁
        let K₂ := hankelNumerator (∑ k, t k • T k) c m₂
        pfaffianBilin (K₁ * X₁ - X₁.transpose * K₁) (K₁ * Y₁ - Y₁.transpose * K₁) *
        pfaffianBilin (K₂ * X₂ - X₂.transpose * K₂) (K₂ * Y₂ - Y₂.transpose * K₂) -
        pfaffianBilin (K₁ * X₂ - X₂.transpose * K₁) (K₁ * Y₂ - Y₂.transpose * K₁) *
        pfaffianBilin (K₂ * X₁ - X₁.transpose * K₂) (K₂ * Y₁ - Y₁.transpose * K₂) := by
    have hMev : Mpoly.map (MvPolynomial.eval t) = ∑ k, t k • T k := by
      ext i j; simp [Mpoly, Matrix.sum_apply, Matrix.smul_apply, map_sum, map_mul]
    have hcomp (v : Fin 4 → ℝ) : (MvPolynomial.eval t) ∘ (MvPolynomial.C ∘ v) = v := by funext i; simp
    have hH (m : Fin 4 → ℝ) :
        (hankelNumerator Mpoly (MvPolynomial.C ∘ c) (MvPolynomial.C ∘ m)).map (MvPolynomial.eval t) =
          hankelNumerator (∑ k, t k • T k) c m := by rw [map_hankelNumerator_aux, hMev, hcomp, hcomp]
    have hsk (H : Mat R) (H' : Mat ℝ) (hHe : H.map (MvPolynomial.eval t) = H') (X : Mat ℝ) :
        (sk H X).map (MvPolynomial.eval t) = H' * X - X.transpose * H' := by
      ext i j
      have h1 := fun a b => congrFun (congrFun hHe a) b
      simp [sk, Matrix.mul_apply, map_sub, map_sum, map_mul, ← h1]
    have hpb (S U : Mat R) :
        MvPolynomial.eval t (pfaffianBilin S U) =
          pfaffianBilin (S.map (MvPolynomial.eval t)) (U.map (MvPolynomial.eval t)) := by
      simp [pfaffianBilin]
    simp only [P, map_sub, map_mul, hpb, hsk H₁ _ (hH m₁), hsk H₂ _ (hH m₂)]
  have hP0 : P = 0 := mvPoly_eq_zero_of_box P t₀ ε hε fun t ht => by
    rw [heval t]; exact sub_eq_zero.mpr (hU t ht)
  have he1 := heval t₁; rw [hP0, map_zero] at he1; exact sub_eq_zero.mp he1.symm

private theorem pfaffian_minor_unscale {K : Type*} [CommRing K] [IsDomain K] (s : K) (hs : s ≠ 0)
    (H₁ H₂ Ω₁ Ω₂ X₁ Y₁ X₂ Y₂ : Mat K) (h1 : H₁ = s • Ω₁) (h2 : H₂ = s • Ω₂)
    (he : pfaffianMinorEq H₁ H₂ X₁ Y₁ X₂ Y₂) : pfaffianMinorEq Ω₁ Ω₂ X₁ Y₁ X₂ Y₂ := by
  subst h1; subst h2
  have hsc (Ω X Y : Mat K) :
      pfaffianBilin ((s • Ω) * X - X.transpose * (s • Ω))
        ((s • Ω) * Y - Y.transpose * (s • Ω)) =
      s ^ 2 * pfaffianBilin (Ω * X - X.transpose * Ω) (Ω * Y - Y.transpose * Ω) := by
    simp only [pfaffianBilin, Matrix.smul_mul, Matrix.mul_smul,
      Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]; ring
  unfold pfaffianMinorEq at he ⊢
  rw [hsc, hsc, hsc, hsc] at he
  have hmul : s ^ 4 *
      (pfaffianBilin (Ω₁ * X₁ - X₁.transpose * Ω₁) (Ω₁ * Y₁ - Y₁.transpose * Ω₁) *
       pfaffianBilin (Ω₂ * X₂ - X₂.transpose * Ω₂) (Ω₂ * Y₂ - Y₂.transpose * Ω₂) -
       pfaffianBilin (Ω₁ * X₂ - X₂.transpose * Ω₁) (Ω₁ * Y₂ - Y₂.transpose * Ω₁) *
       pfaffianBilin (Ω₂ * X₁ - X₁.transpose * Ω₂) (Ω₂ * Y₁ - Y₁.transpose * Ω₂)) = 0 := by
    linear_combination he
  exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left (pow_ne_zero 4 hs))

/-- Lemma Z (Zariski propagation): rank-≤-1 Pfaffian net persistence on a
nonempty open box in slice space propagates via `hankel_symmetrizer_parametrization`
to every cyclic slice `∑ k, t₁ k • T k`. -/
public theorem zariski_propagation_pfaffianNetRankLeOne
    (T : Tensor3 ℝ 4 4 4) (hbox : PfaffianNetRankLeOneOnBox T)
    (t₁ : Fin 4 → ℝ) (c : Fin 4 → ℝ)
    (hcyc : (Div443.realKrylov (∑ k, t₁ k • T k) c).det ≠ 0) :
    PfaffianNetRankLeOneAt (Submodule.span ℝ (Set.range T)) (∑ k, t₁ k • T k) := by
  obtain ⟨t₀, ε, hε, hU⟩ := hbox
  intro Ω₁ Ω₂ _ hc₁ _ hc₂ X₁ Y₁ X₂ Y₂ hX₁ hY₁ hX₂ hY₂
  let m₁ : Fin 4 → ℝ := fun k => c ⬝ᵥ (Ω₁ *ᵥ ((∑ k, t₁ k • T k) ^ k.val *ᵥ c))
  let m₂ : Fin 4 → ℝ := fun k => c ⬝ᵥ (Ω₂ *ᵥ ((∑ k, t₁ k • T k) ^ k.val *ᵥ c))
  have h1 : hankelNumerator (∑ k, t₁ k • T k) c m₁ =
      (Div443.realKrylov (∑ k, t₁ k • T k) c).det ^ 2 • Ω₁ :=
    hankelNumerator_moments (∑ k, t₁ k • T k) Ω₁ c hc₁
  have h2 : hankelNumerator (∑ k, t₁ k • T k) c m₂ =
      (Div443.realKrylov (∑ k, t₁ k • T k) c).det ^ 2 • Ω₂ :=
    hankelNumerator_moments (∑ k, t₁ k • T k) Ω₂ c hc₂
  have he1 := hankel_minor_propagate T t₀ ε hε c m₁ m₂ X₁ Y₁ X₂ Y₂ (fun t ht => by
    have ha := (hankel_symmetrizer_parametrization (∑ k, t k • T k) c).1 m₁
    have hb := (hankel_symmetrizer_parametrization (∑ k, t k • T k) c).1 m₂
    exact hU t ht (hankelNumerator (∑ k, t k • T k) c m₁)
      (hankelNumerator (∑ k, t k • T k) c m₂) ha.1 ha.2 hb.1 hb.2 X₁ Y₁ X₂ Y₂ hX₁ hY₁ hX₂ hY₂) t₁
  exact pfaffian_minor_unscale ((Div443.realKrylov (∑ k, t₁ k • T k) c).det ^ 2)
    (pow_ne_zero 2 hcyc) _ _ Ω₁ Ω₂ X₁ Y₁ X₂ Y₂ h1 h2 he1

/-! ## 4. Real-index `Block` eigenvectors and mode-B rank-≤-2 closure -/

private theorem realEigenvec_props {M : Mat ℝ} (F : Simple2R1CFrame M)
    {c : Fin 4} (hc : c = 0 ∨ c = 1) :
    realEigenvec F c ≠ 0 ∧
    M *ᵥ realEigenvec F c = (if c = 0 then F.lam1 else F.lam2) • realEigenvec F c ∧
    ∀ X : Mat ℝ, InBlock c (offEig F.R X) →
      X *ᵥ realEigenvec F c = (eigenCoord F.R X c c).re • realEigenvec F c := by
  have hsc : sigma c = c := by rcases hc with rfl | rfl <;> decide
  have hvec : (fun i => (realEigenvec F c i : ℂ)) = F.R *ᵥ Pi.single c 1 := by
    funext i
    have hcolR : star (F.R i c) = F.R i c := by have := F.hr i c; rw [hsc] at this; exact this.symm
    simp only [realEigenvec, mulVec_single_one]
    exact Complex.conj_eq_iff_re.mp hcolR
  have hne : realEigenvec F c ≠ 0 := fun hz => by
    have h1 : F.R *ᵥ Pi.single c 1 = 0 := by rw [← hvec, hz]; funext i; simp
    have h2 : (F.R⁻¹ * F.R) *ᵥ Pi.single c 1 = 0 := by rw [← mulVec_mulVec, h1, mulVec_zero]
    rw [Matrix.nonsing_inv_mul F.R F.hR, one_mulVec] at h2; simpa using congrFun h2 c
  have heig (X : Mat ℝ) (hcol : ∀ i, i ≠ c → eigenCoord F.R X i c = 0) :
      X *ᵥ realEigenvec F c = (eigenCoord F.R X c c).re • realEigenvec F c := by
    have hdiagR : star (eigenCoord F.R X c c) = eigenCoord F.R X c c := by
      have := frame_coord_reality F X c c; rw [hsc] at this; exact this.symm
    funext i; apply Complex.ofReal_injective
    have h1 : ((X *ᵥ realEigenvec F c) i : ℂ) =
        ((X.map Complex.ofReal) *ᵥ (F.R *ᵥ Pi.single c 1)) i := by
      rw [← hvec]; simp [Matrix.mulVec, dotProduct]
    have h2 : X.map Complex.ofReal * F.R = F.R * eigenCoord F.R X := by
      rw [eigenCoord, ← mul_assoc, ← mul_assoc, Matrix.mul_nonsing_inv F.R F.hR, one_mul]
    have h3 : eigenCoord F.R X *ᵥ Pi.single c 1 = eigenCoord F.R X c c • Pi.single c 1 := by
      ext j; simp only [mulVec_single_one, Pi.smul_apply, smul_eq_mul, Pi.single_apply]
      split_ifs with hj
      · subst hj; simp
      · simp [hcol j hj]
    rw [h1, mulVec_mulVec, h2, ← mulVec_mulVec, h3, mulVec_smul, ← hvec]
    simp only [Pi.smul_apply, smul_eq_mul, Complex.ofReal_mul, Complex.conj_eq_iff_re.mp hdiagR]
  have hMeig := heig M (fun i hi => by rw [F.hM, diagonal_apply_ne _ hi])
  have hMd : (eigenCoord F.R M c c).re = if c = 0 then F.lam1 else F.lam2 := by
    rw [F.hM]; rcases hc with rfl | rfl <;> simp
  rw [hMd] at hMeig
  exact ⟨hne, hMeig, fun X hX => heig X fun i hi => by simpa [offEig, offdiag, hi] using (hX i).2⟩

private theorem modeB_rank_le_of_mulVec_mem (T : Tensor3 ℝ 4 4 4) (v : Fin 4 → ℝ)
    (W : Submodule ℝ (Fin 4 → ℝ)) (hinv : ∀ k, T k *ᵥ v ∈ W) :
    (∑ j, v j • modeB T j).rank ≤ Module.finrank ℝ W := by
  apply Submodule.finrank_mono
  rintro _ ⟨x, rfl⟩
  have he : (∑ j, v j • modeB T j) *ᵥ x = ∑ k, x k • (T k *ᵥ v) := by
    ext i; simp only [mulVec, dotProduct, Matrix.sum_apply, Matrix.smul_apply, Finset.sum_apply,
      Pi.smul_apply, smul_eq_mul, modeB, of_apply, Finset.sum_mul, Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun j _ => by ring
  change (∑ j, v j • modeB T j) *ᵥ x ∈ W
  rw [he]; exact W.sum_mem fun k _ => W.smul_mem (x k) (hinv k)

private theorem span_mulVec_mem (W : Submodule ℝ (Fin 4 → ℝ)) (v : Fin 4 → ℝ)
    (A B C D : Mat ℝ) (hA : A *ᵥ v ∈ W) (hB : B *ᵥ v ∈ W) (hC : C *ᵥ v ∈ W) (hD : D *ᵥ v ∈ W) :
    ∀ X ∈ Submodule.span ℝ ({A, B, C, D} : Set (Mat ℝ)), X *ᵥ v ∈ W := by
  let S : Submodule ℝ (Mat ℝ) :=
    { carrier := {X | X *ᵥ v ∈ W}
      zero_mem' := by change (0 : Mat ℝ) *ᵥ v ∈ W; simp
      add_mem' := fun {X Y} ha hb => by change (X + Y) *ᵥ v ∈ W; rw [add_mulVec]; exact W.add_mem ha hb
      smul_mem' := fun r {X} ha => by change (r • X) *ᵥ v ∈ W; rw [smul_mulVec]; exact W.smul_mem r ha }
  have hle : Submodule.span ℝ ({A, B, C, D} : Set (Mat ℝ)) ≤ S :=
    Submodule.span_le.mpr fun X hX => by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hX
      rcases hX with hX | hX | hX | hX <;> rw [hX] <;> assumption
  exact fun X hX => hle hX

/-- If both complementary generators `A, D` lie in `Block 0` or `Block 1`,
`realEigenvec F c` is a common eigenvector of all slices, giving `HasRankLe T 8`. -/
public theorem common_inBlock_real_index_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) {M A D : Mat ℝ} (F : Simple2R1CFrame M)
    (hT : ∀ k, T k ∈ Submodule.span ℝ ({1, M, A, D} : Set (Mat ℝ)))
    {c : Fin 4} (hc : c = 0 ∨ c = 1)
    (hA : InBlock c (offEig F.R A)) (hD : InBlock c (offEig F.R D)) : HasRankLe T 8 := by
  obtain ⟨hv, hM, hB⟩ := realEigenvec_props F hc
  let v := realEigenvec F c; let W := Submodule.span ℝ ({v} : Set (Fin 4 → ℝ))
  have hvW : v ∈ W := Submodule.subset_span rfl
  have hinv := span_mulVec_mem W v 1 M A D (by rw [one_mulVec]; exact hvW)
    (by rw [hM]; exact W.smul_mem _ hvW) (by rw [hB A hA]; exact W.smul_mem _ hvW)
    (by rw [hB D hD]; exact W.smul_mem _ hvW)
  exact rank_le_eight_of_modeB_combination_of_bound maxrank_real_443_eq_seven.1 T v hv
    ((modeB_rank_le_of_mulVec_mem T v W fun k => hinv (T k) (hT k)).trans
      ((finrank_span_le_card ({v} : Set (Fin 4 → ℝ))).trans (by simp)))

/-- A single complementary slice `P` in `Block 0` or `Block 1` makes the
corresponding real eigenvector a rank-≤-2 contraction in `modeB T`. -/
public theorem inBlock_real_index_gives_modeB_rankLeTwo
    (T : Tensor3 ℝ 4 4 4) {M P D : Mat ℝ} (F : Simple2R1CFrame M)
    (hT : ∀ k, T k ∈ Submodule.span ℝ ({1, M, P, D} : Set (Mat ℝ)))
    {c : Fin 4} (hc : c = 0 ∨ c = 1) (hP : InBlock c (offEig F.R P)) :
    (∑ j, realEigenvec F c j • modeB T j) ∈ rankLeTwoSliceLocus (modeB T) := by
  obtain ⟨_, hM, hB⟩ := realEigenvec_props F hc
  let v := realEigenvec F c; let W := Submodule.span ℝ ({v, D *ᵥ v} : Set (Fin 4 → ℝ))
  have hvW : v ∈ W := Submodule.subset_span (Set.mem_insert _ _)
  have hinv := span_mulVec_mem W v 1 M P D (by rw [one_mulVec]; exact hvW)
    (by rw [hM]; exact W.smul_mem _ hvW) (by rw [hB P hP]; exact W.smul_mem _ hvW)
    (Submodule.subset_span (Set.mem_insert_of_mem _ (Set.mem_singleton _)))
  refine ⟨Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩),
    (modeB_rank_le_of_mulVec_mem T v W fun k => hinv (T k) (hT k)).trans
      ((finrank_span_le_card ({v, D *ᵥ v} : Set (Fin 4 → ℝ))).trans
        (by simpa [Set.toFinset_insert] using Finset.card_insert_le v {D *ᵥ v}))⟩

/-- Persistence of a real-index `Block` root across infinitely many projectively
distinct real eigenvectors forces `HasRankLe T 8` unconditionally via
`rank_le_eight_of_infinite_rankLeTwo_locus_unconditional`. -/
public theorem block_persistence_infinite_eigenvectors_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (E : Set (Fin 4 → ℝ)) (hinf : E.Infinite)
    (hproj : ∀ u ∈ E, ∀ v ∈ E, u ≠ v → ¬ ∃ t : ℝ, v = t • u)
    (hblock : ∀ v ∈ E, ∃ (M P D : Mat ℝ) (F : Simple2R1CFrame M) (c : Fin 4),
      (c = 0 ∨ c = 1) ∧ v = realEigenvec F c ∧
      (∀ k, T k ∈ Submodule.span ℝ ({1, M, P, D} : Set (Mat ℝ))) ∧
      InBlock c (offEig F.R P)) : HasRankLe T 8 := by
  let L : (Fin 4 → ℝ) →ₗ[ℝ] Mat ℝ :=
    { toFun := fun v => ∑ j, v j • modeB T j
      map_add' := fun _ _ => by simp [add_smul, Finset.sum_add_distrib]
      map_smul' := fun _ _ => by simp [Finset.smul_sum, smul_smul] }
  by_cases hinj : Function.Injective L
  · apply hasRankLe_modeB
    apply rank_le_eight_of_infinite_rankLeTwo_locus_unconditional (modeB T)
    refine ⟨L '' E, hinf.image hinj.injOn, ?_, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩; obtain ⟨M, P, D, F, c, hc, rfl, hT, hP⟩ := hblock v hv
      exact inBlock_real_index_gives_modeB_rankLeTwo T F hT hc hP
    · rintro _ ⟨u, hu, rfl⟩ _ ⟨v, hv, rfl⟩ hne ⟨t, ht⟩
      exact hproj u hu v hv (fun heq => hne (congrArg L heq))
        ⟨t, hinj (by simpa only [map_smul] using ht)⟩
  · have hker : ∃ w : Fin 4 → ℝ, w ≠ 0 ∧ L w = 0 := by
      by_contra! h
      exact hinj fun u v huv => by_contra fun hne => h (u - v) (sub_ne_zero.mpr hne) (by rw [map_sub, huv, sub_self])
    obtain ⟨w, hw, hLw⟩ := hker
    exact rank_le_eight_of_modeB_combination_of_bound maxrank_real_443_eq_seven.1
      T w hw (by change (L w).rank ≤ 1; rw [hLw]; simp)

/-! ## 5. Complete case split of the six-minor net `κ` on `L_M` -/

private theorem span_change_real (M A D : Mat ℝ) (x₁ y₁ x₂ y₂ : ℝ)
    (hdet : x₁ * y₂ - x₂ * y₁ ≠ 0) :
    Submodule.span ℝ ({1, M, A, D} : Set (Mat ℝ)) ≤
      Submodule.span ℝ ({1, M, x₁ • A + y₁ • D, x₂ • A + y₂ • D} : Set (Mat ℝ)) := by
  let S := Submodule.span ℝ ({1, M, x₁ • A + y₁ • D, x₂ • A + y₂ • D} : Set (Mat ℝ))
  have hP1 : x₁ • A + y₁ • D ∈ S := Submodule.subset_span (by simp)
  have hP2 : x₂ • A + y₂ • D ∈ S := Submodule.subset_span (by simp)
  have hinv : (x₁ * y₂ - x₂ * y₁)⁻¹ * (x₁ * y₂ - x₂ * y₁) = 1 := inv_mul_cancel₀ hdet
  have hA : A ∈ S := by
    rw [show A = (y₂ * (x₁ * y₂ - x₂ * y₁)⁻¹) • (x₁ • A + y₁ • D) +
        (-y₁ * (x₁ * y₂ - x₂ * y₁)⁻¹) • (x₂ • A + y₂ • D) by
      ext i j; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
      linear_combination -A i j * hinv]
    exact S.add_mem (S.smul_mem _ hP1) (S.smul_mem _ hP2)
  have hD : D ∈ S := by
    rw [show D = (-x₂ * (x₁ * y₂ - x₂ * y₁)⁻¹) • (x₁ • A + y₁ • D) +
        (x₁ * (x₁ * y₂ - x₂ * y₁)⁻¹) • (x₂ • A + y₂ • D) by
      ext i j; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
      linear_combination -D i j * hinv]
    exact S.add_mem (S.smul_mem _ hP1) (S.smul_mem _ hP2)
  exact Submodule.span_le.mpr fun X hX => by
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hX
    rcases hX with rfl | rfl | rfl | rfl
    · exact Submodule.subset_span (by simp)
    · exact Submodule.subset_span (by simp)
    · exact hA
    · exact hD

private theorem real_slice_inImage_of_no_real_BC {M : Mat ℝ} (F : Simple2R1CFrame M)
    (P : Mat ℝ) (hz : sixMinorVec (offEig F.R P) = 0)
    (hno : ∀ idx : Fin 4, idx = 0 ∨ idx = 1 →
      ¬ InBlock idx (offEig F.R P) ∧ ¬ InCross idx (offEig F.R P)) :
    InImage (offEig F.R P) := by
  rcases sixMinorVec_zero_mem_variety _ (fun i => by simp [offdiag]) hz with hImg | ⟨idx, hC⟩ | ⟨idx, hB⟩
  · exact hImg
  · fin_cases idx
    · exact ((hno 0 (Or.inl rfl)).2 hC).elim
    · exact ((hno 1 (Or.inr rfl)).2 hC).elim
    · exact sigmaReal_inCross_complex_pair_inImage F P (Or.inl rfl) hC
    · exact sigmaReal_inCross_complex_pair_inImage F P (Or.inr rfl) hC
  · fin_cases idx
    · exact ((hno 0 (Or.inl rfl)).1 hB).elim
    · exact ((hno 1 (Or.inr rfl)).1 hB).elim
    · exact sigmaReal_inBlock_complex_pair_inImage F P (Or.inl rfl) hB
    · exact sigmaReal_inBlock_complex_pair_inImage F P (Or.inr rfl) hB

/-- Zero-net branch (`κ ≡ 0` on `L_M`): every `Block` inclusion and complex-pair
`Cross` inclusion closes unconditionally; avoiding `Cross 0` and `Cross 1`
produces two independent real `Image` slices by pigeonhole on `Fin 10`. -/
public theorem theoremK_zeroNet_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) {M A D : Mat ℝ} (F : Simple2R1CFrame M)
    (hT : ∀ k, T k ∈ Submodule.span ℝ ({1, M, A, D} : Set (Mat ℝ)))
    (hzero : ∀ x y : ℝ, sixMinorVec (offEig F.R (x • A + y • D)) = 0)
    (hnoC0 : ¬ (InCross 0 (offEig F.R A) ∧ InCross 0 (offEig F.R D)))
    (hnoC1 : ¬ (InCross 1 (offEig F.R A) ∧ InCross 1 (offEig F.R D))) :
    HasRankLe T 8 := by
  classical
  by_cases hB : ∃ c : Fin 4, InBlock c (offEig F.R A) ∧ InBlock c (offEig F.R D)
  · obtain ⟨c, hA, hD⟩ := hB; fin_cases c
    · exact common_inBlock_real_index_hasRankLe_eight T F hT (Or.inl rfl) hA hD
    · exact common_inBlock_real_index_hasRankLe_eight T F hT (Or.inr rfl) hA hD
    · exact theoremK_step3_twoRealImages T M F.R F.hR F.hr F.lam1 F.lam2 F.z F.hlam F.hz F.hM A D
        (sigmaReal_inBlock_complex_pair_inImage F A (Or.inl rfl) hA)
        (sigmaReal_inBlock_complex_pair_inImage F D (Or.inl rfl) hD) hT
    · exact theoremK_step3_twoRealImages T M F.R F.hR F.hr F.lam1 F.lam2 F.z F.hlam F.hz F.hM A D
        (sigmaReal_inBlock_complex_pair_inImage F A (Or.inr rfl) hA)
        (sigmaReal_inBlock_complex_pair_inImage F D (Or.inr rfl) hD) hT
  by_cases hC : ∃ c : Fin 4, InCross c (offEig F.R A) ∧ InCross c (offEig F.R D)
  · obtain ⟨c, hA, hD⟩ := hC; fin_cases c
    · exact (hnoC0 ⟨hA, hD⟩).elim
    · exact (hnoC1 ⟨hA, hD⟩).elim
    · exact theoremK_step3_twoRealImages T M F.R F.hR F.hr F.lam1 F.lam2 F.z F.hlam F.hz F.hM A D
        (sigmaReal_inCross_complex_pair_inImage F A (Or.inl rfl) hA)
        (sigmaReal_inCross_complex_pair_inImage F D (Or.inl rfl) hD) hT
    · exact theoremK_step3_twoRealImages T M F.R F.hR F.hr F.lam1 F.lam2 F.z F.hlam F.hz F.hM A D
        (sigmaReal_inCross_complex_pair_inImage F A (Or.inr rfl) hA)
        (sigmaReal_inCross_complex_pair_inImage F D (Or.inr rfl) hD) hT
  push Not at hB hC
  have hcard_le (Q : Mat ℂ → Prop)
      (hlin : ∀ (a b : ℂ) (X Y : Mat ℂ), Q X → Q Y → Q (a • X + b • Y))
      (hnot : ¬ (Q (offEig F.R A) ∧ Q (offEig F.R D))) :
      (Finset.univ.filter fun n : Fin 10 => Q (offEig F.R ((1 : ℝ) • A + (n.val : ℝ) • D))).card ≤ 1 := by
    rw [Finset.card_le_one]; intro m hm n hn
    have hmQ := (Finset.mem_filter.mp hm).2; have hnQ := (Finset.mem_filter.mp hn).2
    rw [offEig_linearComb] at hmQ hnQ
    simp only [Complex.ofReal_one, Complex.ofReal_natCast, one_smul] at hmQ hnQ
    by_contra hne
    have hdiff : ((m.val : ℂ) - (n.val : ℂ)) ≠ 0 := fun h => hne (Fin.ext (Nat.cast_injective (sub_eq_zero.mp h)))
    have hinv : ((m.val : ℂ) - (n.val : ℂ))⁻¹ * ((m.val : ℂ) - (n.val : ℂ)) = 1 := inv_mul_cancel₀ hdiff
    have hDmem : Q (offEig F.R D) := by
      have h := hlin ((m.val : ℂ) - (n.val : ℂ))⁻¹ (-((m.val : ℂ) - (n.val : ℂ))⁻¹) _ _ hmQ hnQ
      have heq : ((m.val : ℂ) - (n.val : ℂ))⁻¹ • (offEig F.R A + (m.val : ℂ) • offEig F.R D) +
          (-((m.val : ℂ) - (n.val : ℂ))⁻¹) • (offEig F.R A + (n.val : ℂ) • offEig F.R D) = offEig F.R D := by
        ext i j; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
        linear_combination offEig F.R D i j * hinv
      rwa [heq] at h
    have hAmem : Q (offEig F.R A) := by
      have h := hlin 1 (-(m.val : ℂ)) _ _ hmQ hDmem
      have heq : (1 : ℂ) • (offEig F.R A + (m.val : ℂ) • offEig F.R D) + (-(m.val : ℂ)) • offEig F.R D = offEig F.R A := by
        ext i j; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring
      rwa [heq] at h
    exact hnot ⟨hAmem, hDmem⟩
  let bad : Finset (Fin 10) :=
    (Finset.univ.biUnion fun c : Fin 4 =>
      Finset.univ.filter fun n => InBlock c (offEig F.R ((1 : ℝ) • A + (n.val : ℝ) • D))) ∪
    (Finset.univ.biUnion fun c : Fin 4 =>
      Finset.univ.filter fun n => InCross c (offEig F.R ((1 : ℝ) • A + (n.val : ℝ) • D)))
  have hbad : bad.card ≤ 8 :=
    (Finset.card_union_le _ _).trans <|
      (Nat.add_le_add Finset.card_biUnion_le Finset.card_biUnion_le).trans <|
        (Nat.add_le_add
          (Finset.sum_le_sum fun c _ => hcard_le (InBlock c) (fun _ _ _ _ hX hY i =>
            ⟨by simp [(hX i).1, (hY i).1], by simp [(hX i).2, (hY i).2]⟩) fun ⟨ha, hd⟩ => hB c ha hd)
          (Finset.sum_le_sum fun c _ => hcard_le (InCross c) (fun _ _ _ _ hX hY i j hi hj =>
            by simp [hX i j hi hj, hY i j hi hj]) fun ⟨ha, hd⟩ => hC c ha hd)).trans (by norm_num)
  have hgood : 1 < (Finset.univ \ bad).card := by
    rw [Finset.card_sdiff, Finset.inter_univ]; simp only [Finset.card_univ, Fintype.card_fin]; omega
  obtain ⟨m, hm, n, hn, hmn⟩ := Finset.one_lt_card.mp hgood
  have hgoodImg (k : Fin 10) (hk : k ∈ Finset.univ \ bad) :
      InImage (offEig F.R ((1 : ℝ) • A + (k.val : ℝ) • D)) :=
    real_slice_inImage_of_no_real_BC F _ (hzero 1 k.val) fun idx _ =>
      ⟨fun hBk => (Finset.mem_sdiff.mp hk).2 (Finset.mem_union_left _ (Finset.mem_biUnion.mpr
        ⟨idx, Finset.mem_univ _, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hBk⟩⟩)),
       fun hCk => (Finset.mem_sdiff.mp hk).2 (Finset.mem_union_right _ (Finset.mem_biUnion.mpr
        ⟨idx, Finset.mem_univ _, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hCk⟩⟩))⟩
  have hdet : (1 : ℝ) * (n.val : ℝ) - (1 : ℝ) * (m.val : ℝ) ≠ 0 := fun h =>
    hmn (Fin.ext (Nat.cast_injective (show (m.val : ℝ) = (n.val : ℝ) by linarith)))
  exact theoremK_step3_twoRealImages T M F.R F.hR F.hr F.lam1 F.lam2 F.z F.hlam F.hz F.hM
    ((1 : ℝ) • A + (m.val : ℝ) • D) ((1 : ℝ) • A + (n.val : ℝ) • D)
    (hgoodImg m hm) (hgoodImg n hn) (fun k => span_change_real M A D 1 m.val 1 n.val hdet (hT k))

/-- Hyperbolic branch (`b² - 4ac > 0`): two distinct real null directions
in `Image` close directly via `theoremK_step3_twoRealImages`. -/
public theorem theoremK_hyperbolicNet_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) {M A D : Mat ℝ} (F : Simple2R1CFrame M)
    (hT : ∀ k, T k ∈ Submodule.span ℝ ({1, M, A, D} : Set (Mat ℝ)))
    (a b c : ℝ) (m₀ : Fin 6 → ℂ) (hΔ : 0 < b ^ 2 - 4 * a * c)
    (hnet : ∀ x y : ℂ, sixMinorVec (x • offEig F.R A + y • offEig F.R D) =
      ((a : ℂ) * x ^ 2 + (b : ℂ) * x * y + (c : ℂ) * y ^ 2) • m₀)
    (hnoBC : ∀ x y : ℝ, (x ≠ 0 ∨ y ≠ 0) → a * x ^ 2 + b * x * y + c * y ^ 2 = 0 →
      ∀ idx : Fin 4, idx = 0 ∨ idx = 1 →
        ¬ InBlock idx (offEig F.R (x • A + y • D)) ∧ ¬ InCross idx (offEig F.R (x • A + y • D))) :
    HasRankLe T 8 := by
  have hroots : ∃ x₁ y₁ x₂ y₂ : ℝ, x₁ * y₂ - x₂ * y₁ ≠ 0 ∧
      (x₁ ≠ 0 ∨ y₁ ≠ 0) ∧ (x₂ ≠ 0 ∨ y₂ ≠ 0) ∧
      a * x₁ ^ 2 + b * x₁ * y₁ + c * y₁ ^ 2 = 0 ∧ a * x₂ ^ 2 + b * x₂ * y₂ + c * y₂ ^ 2 = 0 := by
    by_cases ha : a = 0
    · have hb : b ≠ 0 := fun hb => by rw [ha, hb] at hΔ; norm_num at hΔ
      exact ⟨1, 0, -c, b, by simpa using hb, Or.inl one_ne_zero, Or.inr hb,
        by rw [ha]; ring, by rw [ha]; ring⟩
    · let r := Real.sqrt (b ^ 2 - 4 * a * c)
      have hr : 0 < r := Real.sqrt_pos.mpr hΔ
      have hr2 : r ^ 2 = b ^ 2 - 4 * a * c := Real.sq_sqrt hΔ.le
      refine ⟨-b + r, 2 * a, -b - r, 2 * a, ?_, Or.inr (mul_ne_zero two_ne_zero ha),
        Or.inr (mul_ne_zero two_ne_zero ha), by linear_combination a * hr2, by linear_combination a * hr2⟩
      rw [show (-b + r) * (2 * a) - (-b - r) * (2 * a) = 4 * a * r by ring]
      exact mul_ne_zero (mul_ne_zero (by norm_num) ha) hr.ne'
  obtain ⟨x₁, y₁, x₂, y₂, hdet, hne1, hne2, hz1, hz2⟩ := hroots
  have hImg (x y : ℝ) (hne : x ≠ 0 ∨ y ≠ 0) (hz : a * x ^ 2 + b * x * y + c * y ^ 2 = 0) :
      InImage (offEig F.R (x • A + y • D)) :=
    real_slice_inImage_of_no_real_BC F _ (by
      rw [offEig_linearComb, hnet x y,
        show (a : ℂ) * (x : ℂ) ^ 2 + (b : ℂ) * (x : ℂ) * (y : ℂ) + (c : ℂ) * (y : ℂ) ^ 2 = 0 by exact_mod_cast hz,
        zero_smul]) (hnoBC x y hne hz)
  exact theoremK_step3_twoRealImages T M F.R F.hR F.hr F.lam1 F.lam2 F.z F.hlam F.hz F.hM
    (x₁ • A + y₁ • D) (x₂ • A + y₂ • D) (hImg x₁ y₁ hne1 hz1) (hImg x₂ y₂ hne2 hz2)
    (fun k => span_change_real M A D x₁ y₁ x₂ y₂ hdet (hT k))

/-- Definite branch (`b² - 4ac < 0`): real-index `Block 0/1` closes
unconditionally via common real eigenvector; avoiding `Block 2/3` and `Cross`
closes via `theoremK_step3_conjugatePair`. -/
public theorem theoremK_definiteNet_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) {M A D : Mat ℝ} (F : Simple2R1CFrame M)
    (hT : ∀ k, T k ∈ Submodule.span ℝ ({1, M, A, D} : Set (Mat ℝ)))
    (a b c : ℝ) (m₀ : Fin 6 → ℂ) (hΔ : b ^ 2 - 4 * a * c < 0)
    (hnet : ∀ x y : ℂ, sixMinorVec (x • offEig F.R A + y • offEig F.R D) =
      ((a : ℂ) * x ^ 2 + (b : ℂ) * x * y + (c : ℂ) * y ^ 2) • m₀)
    (hnoBC : ∀ x y : ℂ, (x ≠ 0 ∨ y ≠ 0) →
      (a : ℂ) * x ^ 2 + (b : ℂ) * x * y + (c : ℂ) * y ^ 2 = 0 →
      (¬ InBlock 2 (x • offEig F.R A + y • offEig F.R D) ∧
       ¬ InBlock 3 (x • offEig F.R A + y • offEig F.R D)) ∧
      ∀ idx : Fin 4, ¬ InCross idx (x • offEig F.R A + y • offEig F.R D)) :
    HasRankLe T 8 := by
  have ha : a ≠ 0 := fun ha => by rw [ha] at hΔ; nlinarith [sq_nonneg b]
  let r := Real.sqrt (4 * a * c - b ^ 2)
  have hr : 0 < r := Real.sqrt_pos.mpr (by linarith)
  have hr2C : (r : ℂ) ^ 2 = 4 * (a : ℂ) * (c : ℂ) - (b : ℂ) ^ 2 := by
    exact_mod_cast Real.sq_sqrt (show 0 ≤ 4 * a * c - b ^ 2 by linarith)
  let x₀ : ℂ := -(b : ℂ) + Complex.I * (r : ℂ); let y₀ : ℂ := (2 * a : ℂ)
  have hy0 : y₀ ≠ 0 := by simp [y₀, ha]
  have hroot : (a : ℂ) * x₀ ^ 2 + (b : ℂ) * x₀ * y₀ + (c : ℂ) * y₀ ^ 2 = 0 := by
    dsimp [x₀, y₀]; linear_combination -(a : ℂ) * hr2C + (a : ℂ) * (r : ℂ) ^ 2 * Complex.I_sq
  let P : Mat ℂ := x₀ • A.map Complex.ofReal + y₀ • D.map Complex.ofReal
  have hPoff : offdiag (F.R⁻¹ * P * F.R) = x₀ • offEig F.R A + y₀ • offEig F.R D := by
    ext i j; by_cases h : i = j <;> simp [P, offEig, eigenCoord, offdiag, h, mul_add, add_mul]
  have hPz : sixMinorVec (offdiag (F.R⁻¹ * P * F.R)) = 0 := by
    rw [hPoff, hnet x₀ y₀, hroot, zero_smul]
  have hPstar : P.map star = star x₀ • A.map Complex.ofReal + star y₀ • D.map Complex.ofReal := by
    ext i j; simp [P]
  have hdetC : x₀ * star y₀ - star x₀ * y₀ ≠ 0 := by
    rw [show x₀ * star y₀ - star x₀ * y₀ = (4 * a * r : ℂ) * Complex.I by simp [x₀, y₀]; ring]
    exact mul_ne_zero (by exact_mod_cast mul_ne_zero (mul_ne_zero (by norm_num) ha) hr.ne') Complex.I_ne_zero
  have hinvC : (x₀ * star y₀ - star x₀ * y₀)⁻¹ * (x₀ * star y₀ - star x₀ * y₀) = 1 := inv_mul_cancel₀ hdetC
  have hspanC : ∀ k, (T k).map Complex.ofReal ∈ Submodule.span ℂ
      ({1, M.map Complex.ofReal, P, P.map star} : Set (Mat ℂ)) := by
    let S := Submodule.span ℂ ({1, M.map Complex.ofReal, P, P.map star} : Set (Mat ℂ))
    have hP : P ∈ S := Submodule.subset_span (by simp)
    have hPs : P.map star ∈ S := Submodule.subset_span (by simp)
    have hAC : A.map Complex.ofReal ∈ S := by
      rw [show A.map Complex.ofReal = (star y₀ * (x₀ * star y₀ - star x₀ * y₀)⁻¹) • P +
          (-y₀ * (x₀ * star y₀ - star x₀ * y₀)⁻¹) • P.map star by
        ext i j; simp only [P, hPstar, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
        linear_combination -(A.map Complex.ofReal i j) * hinvC]
      exact S.add_mem (S.smul_mem _ hP) (S.smul_mem _ hPs)
    have hDC : D.map Complex.ofReal ∈ S := by
      rw [show D.map Complex.ofReal = (-star x₀ * (x₀ * star y₀ - star x₀ * y₀)⁻¹) • P +
          (x₀ * (x₀ * star y₀ - star x₀ * y₀)⁻¹) • P.map star by
        ext i j; simp only [P, hPstar, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
        linear_combination -(D.map Complex.ofReal i j) * hinvC]
      exact S.add_mem (S.smul_mem _ hP) (S.smul_mem _ hPs)
    intro k; obtain ⟨α, X, hX, he⟩ := Submodule.mem_span_insert.mp (hT k)
    obtain ⟨β, γ, δ, hδ⟩ := Submodule.mem_span_triple.mp hX
    rw [show (T k).map Complex.ofReal = (α : ℂ) • (1 : Mat ℂ) + (β : ℂ) • M.map Complex.ofReal +
        (γ : ℂ) • A.map Complex.ofReal + (δ : ℂ) • D.map Complex.ofReal by
      rw [he, ← hδ]; ext i j; by_cases hij : i = j <;> simp [hij]; ring]
    exact S.add_mem (S.add_mem (S.add_mem (S.smul_mem _ (Submodule.subset_span (by simp)))
      (S.smul_mem _ (Submodule.subset_span (by simp)))) (S.smul_mem _ hAC)) (S.smul_mem _ hDC)
  have hrealBlock (idx : Fin 4) (hidx : idx = 0 ∨ idx = 1)
      (hB : InBlock idx (x₀ • offEig F.R A + y₀ • offEig F.R D)) : HasRankLe T 8 := by
    have hsi : sigma idx = idx := by rcases hidx with rfl | rfl <;> decide
    have hBstar : InBlock idx (star x₀ • offEig F.R A + star y₀ • offEig F.R D) := fun i => by
      have hsj : sigma (sigma i) = i := Equiv.swap_apply_self 2 3 i
      have h1 := hB (sigma i); have hA1 := frame_offdiag_reality F A idx (sigma i)
      have hA2 := frame_offdiag_reality F A (sigma i) idx; have hD1 := frame_offdiag_reality F D idx (sigma i)
      have hD2 := frame_offdiag_reality F D (sigma i) idx
      rw [hsi, hsj] at hA1 hA2 hD1 hD2
      simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] at h1 ⊢
      exact ⟨by simpa only [star_add, star_mul, star_zero, ← hA1, ← hD1, mul_comm] using congrArg star h1.1,
        by simpa only [star_add, star_mul, star_zero, ← hA2, ← hD2, mul_comm] using congrArg star h1.2⟩
    have hAB : InBlock idx (offEig F.R A) := fun i => by
      have h1 := hB i; have h2 := hBstar i; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] at h1 h2
      exact ⟨(mul_eq_zero.mp (show (x₀ * star y₀ - star x₀ * y₀) * offEig F.R A idx i = 0 by
          linear_combination star y₀ * h1.1 - y₀ * h2.1)).resolve_left hdetC,
        (mul_eq_zero.mp (show (x₀ * star y₀ - star x₀ * y₀) * offEig F.R A i idx = 0 by
          linear_combination star y₀ * h1.2 - y₀ * h2.2)).resolve_left hdetC⟩
    have hDB : InBlock idx (offEig F.R D) := fun i => by
      have h1 := hB i; have h2 := hBstar i; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul] at h1 h2
      exact ⟨(mul_eq_zero.mp (show (x₀ * star y₀ - star x₀ * y₀) * offEig F.R D idx i = 0 by
          linear_combination -star x₀ * h1.1 + x₀ * h2.1)).resolve_left hdetC,
        (mul_eq_zero.mp (show (x₀ * star y₀ - star x₀ * y₀) * offEig F.R D i idx = 0 by
          linear_combination -star x₀ * h1.2 + x₀ * h2.2)).resolve_left hdetC⟩
    exact common_inBlock_real_index_hasRankLe_eight T F hT hidx hAB hDB
  rcases sixMinorVec_zero_mem_variety _ (fun i => by simp [offdiag]) hPz with hImg | ⟨idx, hC⟩ | ⟨idx, hB⟩
  · exact theoremK_step3_conjugatePair T M F.R F.hR F.hr F.lam1 F.lam2 F.z F.hlam F.hz F.hM P hImg hspanC
  · exact ((hnoBC x₀ y₀ (Or.inr hy0) hroot).2 idx (hPoff ▸ hC)).elim
  · have hno := (hnoBC x₀ y₀ (Or.inr hy0) hroot).1
    fin_cases idx
    · exact hrealBlock 0 (Or.inl rfl) (hPoff ▸ hB)
    · exact hrealBlock 1 (Or.inr rfl) (hPoff ▸ hB)
    · exact (hno.1 (hPoff ▸ hB)).elim
    · exact (hno.2 (hPoff ▸ hB)).elim

/-- Parabolic branch (`b² - 4ac = 0`, `(a,b,c) ≠ 0`): the double real root
automatically satisfies `PolarSystem` with its complement, and full support
closes via `theoremK_step3_parabolicFullSupport`. -/
public theorem theoremK_parabolicNet_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) {M A D : Mat ℝ} (F : Simple2R1CFrame M)
    (hT : ∀ k, T k ∈ Submodule.span ℝ ({1, M, A, D} : Set (Mat ℝ)))
    (a b c : ℝ) (m₀ : Fin 6 → ℂ) (_hne : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) (hΔ : b ^ 2 - 4 * a * c = 0)
    (hnet : ∀ x y : ℂ, sixMinorVec (x • offEig F.R A + y • offEig F.R D) =
      ((a : ℂ) * x ^ 2 + (b : ℂ) * x * y + (c : ℂ) * y ^ 2) • m₀)
    (hfull : ∀ x y : ℝ, (x ≠ 0 ∨ y ≠ 0) → a * x ^ 2 + b * x * y + c * y ^ 2 = 0 →
      ∃ u v : Fin 4 → ℂ, (∀ i, u i ≠ 0) ∧ (∀ j, v j ≠ 0) ∧
        offdiag (vecMulVec u v) = offEig F.R (x • A + y • D)) : HasRankLe T 8 := by
  have hbilin_comb (x₁ y₁ x₂ y₂ : ℝ) :
      sixMinorBilin (offEig F.R (x₁ • A + y₁ • D)) (offEig F.R (x₂ • A + y₂ • D)) =
      ((2 * a * x₁ * x₂ + b * (x₁ * y₂ + x₂ * y₁) + 2 * c * y₁ * y₂ : ℝ) : ℂ) • m₀ := by
    rw [offEig_linearComb, offEig_linearComb]
    have h1 := sixMinorVec_linearComb ((x₁ : ℂ) • offEig F.R A + (y₁ : ℂ) • offEig F.R D)
      ((x₂ : ℂ) • offEig F.R A + (y₂ : ℂ) • offEig F.R D) 1 1
    have hsum : (1 : ℂ) • ((x₁ : ℂ) • offEig F.R A + (y₁ : ℂ) • offEig F.R D) +
        (1 : ℂ) • ((x₂ : ℂ) • offEig F.R A + (y₂ : ℂ) • offEig F.R D) =
        (x₁ + x₂ : ℂ) • offEig F.R A + (y₁ + y₂ : ℂ) • offEig F.R D := by ext i j; simp; ring
    rw [hsum, hnet, hnet, hnet] at h1
    ext k; have hk := congrFun h1 k
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, one_pow, one_mul,
      Complex.ofReal_add, Complex.ofReal_mul, Complex.ofReal_ofNat] at hk ⊢
    linear_combination -hk
  by_cases ha : a ≠ 0
  · obtain ⟨u, v, hu, hv, huv⟩ := hfull (-b) (2 * a) (Or.inr (mul_ne_zero two_ne_zero ha))
      (by linear_combination -a * hΔ)
    have hpol : PolarSystem (offEig F.R ((-b) • A + (2 * a) • D)) (offEig F.R ((1 : ℝ) • A + (0 : ℝ) • D)) := by
      rw [← sixMinorBilin_eq_zero_iff_polarSystem, hbilin_comb,
        show (2 * a * (-b) * 1 + b * ((-b) * 0 + 1 * (2 * a)) + 2 * c * (2 * a) * 0 : ℝ) = 0 by ring,
        Complex.ofReal_zero, zero_smul]
    exact theoremK_step3_parabolicFullSupport T M F.R F.hR F.hr F.lam1 F.lam2 F.z F.hlam F.hz F.hM
      ((-b) • A + (2 * a) • D) ((1 : ℝ) • A + (0 : ℝ) • D) u v hu hv huv hpol
      (fun k => span_change_real M A D (-b) (2 * a) 1 0
        (by rw [show (-b) * (0 : ℝ) - 1 * (2 * a) = -(2 * a) by ring]; exact neg_ne_zero.mpr (mul_ne_zero two_ne_zero ha)) (hT k))
  · push Not at ha
    have hb : b = 0 := sq_eq_zero_iff.mp (by linarith [show 4 * a * c = 0 by simp [ha]])
    obtain ⟨u, v, hu, hv, huv⟩ := hfull 1 0 (Or.inl one_ne_zero) (by simp [ha, hb])
    have hpol : PolarSystem (offEig F.R ((1 : ℝ) • A + (0 : ℝ) • D)) (offEig F.R ((0 : ℝ) • A + (1 : ℝ) • D)) := by
      rw [← sixMinorBilin_eq_zero_iff_polarSystem, hbilin_comb,
        show (2 * a * 1 * 0 + b * (1 * 1 + 0 * 0) + 2 * c * 0 * 1 : ℝ) = 0 by simp [ha, hb],
        Complex.ofReal_zero, zero_smul]
    exact theoremK_step3_parabolicFullSupport T M F.R F.hR F.hr F.lam1 F.lam2 F.z F.hlam F.hz F.hM
      ((1 : ℝ) • A + (0 : ℝ) • D) ((0 : ℝ) • A + (1 : ℝ) • D) u v hu hv huv hpol
      (fun k => span_change_real M A D 1 0 0 1 (by norm_num) (hT k))

/-- Unified single-slice six-minor net dispatch across all four `κ` types. -/
public theorem theoremK_sixMinorNet_at_2R1C_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) {M A D : Mat ℝ} (F : Simple2R1CFrame M)
    (hT : ∀ k, T k ∈ Submodule.span ℝ ({1, M, A, D} : Set (Mat ℝ)))
    (a b c : ℝ) (m₀ : Fin 6 → ℂ)
    (hnet : ∀ x y : ℂ, sixMinorVec (x • offEig F.R A + y • offEig F.R D) =
      ((a : ℂ) * x ^ 2 + (b : ℂ) * x * y + (c : ℂ) * y ^ 2) • m₀)
    (hnd : SixMinorNetNonDegenerate F A D a b c m₀) : HasRankLe T 8 := by
  by_cases hm0 : m₀ = 0
  · exact theoremK_zeroNet_hasRankLe_eight T F hT
      (fun x y => by rw [offEig_linearComb, hnet x y, hm0, smul_zero])
      (hnd.1 (Or.inl hm0)).1 (hnd.1 (Or.inl hm0)).2
  by_cases habc : a = 0 ∧ b = 0 ∧ c = 0
  · exact theoremK_zeroNet_hasRankLe_eight T F hT
      (fun x y => by rw [offEig_linearComb, hnet x y, habc.1, habc.2.1, habc.2.2]; simp)
      (hnd.1 (Or.inr habc)).1 (hnd.1 (Or.inr habc)).2
  have hne : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0 := by tauto
  rcases lt_trichotomy (b ^ 2 - 4 * a * c) 0 with hneg | hzero | hpos
  · exact theoremK_definiteNet_hasRankLe_eight T F hT a b c m₀ hneg hnet (hnd.2.2.1 hm0 hneg)
  · exact theoremK_parabolicNet_hasRankLe_eight T F hT a b c m₀ hne hzero hnet (hnd.2.2.2 hm0 hne hzero)
  · exact theoremK_hyperbolicNet_hasRankLe_eight T F hT a b c m₀ hpos hnet (hnd.2.1 hm0 hpos)

/-! ## 6. Top-level unified Theorem K assembly -/

/-- The exhaustive structural regimes of Theorem K (R57 §2.5, Audit #81 §§3, 6). -/
inductive TheoremKRegime (T : Tensor3 ℝ 4 4 4) : Prop where
  | splitPencil (G M P : Mat ℝ) (d : Fin 4 → ℝ)
      (hG : G ∈ Submodule.span ℝ (Set.range T)) (hM : M ∈ Submodule.span ℝ (Set.range T))
      (hli : LinearIndependent ℝ (![G, M] : Fin 2 → Mat ℝ))
      (hg : G.det ≠ 0) (hp : P.det ≠ 0) (hd : P⁻¹ * G⁻¹ * M * P = diagonal d)
  | adjointRankLeOne (h0 : T 0 = 1)
      (hr : ∀ X ∈ Submodule.span ℝ (Set.range T),
        Module.finrank ℝ (LinearMap.range (adjointOn (Submodule.span ℝ (Set.range T)) X)) ≤ 1)
  | centralizerDimThree (h0 : T 0 = 1)
      (hc : ∀ X ∈ Submodule.span ℝ (Set.range T),
        3 ≤ Module.finrank ℝ (LinearMap.ker (adjointOn (Submodule.span ℝ (Set.range T)) X)))
  | centralNonscalar (N : Mat ℝ)
      (hns : ∀ c : ℝ, N ≠ c • (1 : Mat ℝ)) (hcomm : ∀ k : Fin 4, N * T k = T k * N)
  | eigenPfaffian2R1C (M A D : Mat ℝ) (F : Simple2R1CFrame M)
      (hT : ∀ k, T k ∈ Submodule.span ℝ ({1, M, A, D} : Set (Mat ℝ)))
      (hnet : EigenPfaffianNetRankLeOne F A D)
      (hnd : ∀ (a b c : ℝ) (m₀ : Fin 6 → ℂ),
        (∀ x y : ℂ, sixMinorVec (x • offEig F.R A + y • offEig F.R D) =
          ((a : ℂ) * x ^ 2 + (b : ℂ) * x * y + (c : ℂ) * y ^ 2) • m₀) →
        SixMinorNetNonDegenerate F A D a b c m₀)
  | persistentBlockEigenvectors (E : Set (Fin 4 → ℝ)) (hinf : E.Infinite)
      (hproj : ∀ u ∈ E, ∀ v ∈ E, u ≠ v → ¬ ∃ t : ℝ, v = t • u)
      (hblock : ∀ v ∈ E, ∃ (M P D : Mat ℝ) (F : Simple2R1CFrame M) (c : Fin 4),
        (c = 0 ∨ c = 1) ∧ v = realEigenvec F c ∧
        (∀ k, T k ∈ Submodule.span ℝ ({1, M, P, D} : Set (Mat ℝ))) ∧
        InBlock c (offEig F.R P))
  | infiniteRankLeTwoLocus
      (h : HasInfiniteProjectiveRankLeTwoLocus T ∨
        HasInfiniteProjectiveRankLeTwoLocus (modeA T) ∨
        HasInfiniteProjectiveRankLeTwoLocus (modeB T))
  | singularPlane (h : HasSingularPlaneInSomeMode T)

/-- **Theorem K (unified sealed assembly)**: every real `4×4×4` tensor `T`
realizing one of the persistent Pfaffian net regimes of R57 §2 / Audit #81 §§3, 6
satisfies `HasRankLe T 8`. -/
public theorem theoremK_persistent_pfaffian_net_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (h : TheoremKRegime T) : HasRankLe T 8 := by
  cases h with
  | splitPencil G M P d hG hM hli hg hp hd =>
    exact real_split_regular_pencil_in_span_hasRankLe_eight T G M P d hG hM hli hg hp hd
  | adjointRankLeOne h0 hr => exact adjoint_rank_le_one_hasRankLe_eight T h0 hr
  | centralizerDimThree h0 hc => exact centralizer_intersection_hasRankLe_eight T h0 hc
  | centralNonscalar N hns hcomm => exact central_nonscalar_hasRankLe_eight T N hns hcomm
  | eigenPfaffian2R1C M A D F hT hnet hnd =>
    obtain ⟨a, b, c, m₀, hprop⟩ := eigenPfaffian_to_sixMinorProportional F hnet
    exact theoremK_sixMinorNet_at_2R1C_hasRankLe_eight T F hT a b c m₀ hprop (hnd a b c m₀ hprop)
  | persistentBlockEigenvectors E hinf hproj hblock =>
    exact block_persistence_infinite_eigenvectors_hasRankLe_eight T E hinf hproj hblock
  | infiniteRankLeTwoLocus hinf =>
    rcases hinf with h1 | h2 | h3
    · exact rank_le_eight_of_infinite_rankLeTwo_locus_unconditional T h1
    · exact hasRankLe_modeA (hasRankLe_modeA
        (rank_le_eight_of_infinite_rankLeTwo_locus_unconditional (modeA T) h2))
    · exact hasRankLe_modeB
        (rank_le_eight_of_infinite_rankLeTwo_locus_unconditional (modeB T) h3)
  | singularPlane hs =>
    exact full_mode_invariant_plane_hasRankLe_eight_unconditional T hs

end Maxrank444.Real.PersistentPfaffianNet
