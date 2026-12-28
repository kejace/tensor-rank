module

public import Maxrank444.Real.SemidefiniteLocalCollision
public import Maxrank444.Real.UniversalSimpleRootRank8
public import Maxrank444.Real.LeafRSkewAndLinearLemmas
public import Maxrank444.Real.TheoremKSealed
import Maxrank444.Real.SemidefiniteTripleTransferCore
import Maxrank444.Real.SemidefiniteOrientationAndBeta
import Maxrank444.Real.OvaloidCorollaryDSealed
import Maxrank444.Real.TheoremKAlgebraicClosure
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.MetricSpace.ProperSpace.Real
import Mathlib.Tactic

/-!
# Audited Astra R63: Semidefinite Triple Transfer (Theorem 5.1) & Global Leaf S Closure (§7)

Seals both top-level theorems of audited Astra R63 in Lean 4:

1. **Theorem 5.1 (`finite_rank3_triple_transfer_hasRankLe_eight`)**:
   Semidefinite Triple Transfer with finitely many rank-3 real projective zeros and nonzero
   spectral cross blocks (`HasFiniteRank3SingularLocus M A`, `(cross12 A).det ≠ 0`,
   `(cross21 A).det ≠ 0`, `Q_A(Ω) = 0`, `B_{AD}(Ω) ≠ 0` ⇒ `HasRankLe T 8`), without any
   division hypothesis on the three-space or invertibility assumption on the fourth slice `D`.
2. **Unconditional Generic Cross-Negativity (`exists_finite_cross_neg_along_perturbation`,
   `nonpositive_pfaffians_impossible_at_rank3_double_zero_unconditional`)**:
   Combines R63 §§2.1–2.3 (`finite_rank3_generic_spectral_kernel_avoidance`,
   `cross12_det_eq_zero_iff_pencil_spectral_kernel`, `finite_rank3_cross_det_neg`) to supply
   negative cross determinants outside a finite set of slices unconditionally, closing R63
   Lemma 6.1 with zero extra cross-block hypothesis.
3. **R63 §§7.1–7.3 Global Leaf S Closure (`leafS_exterior_double_point_hasRankLe_eight_or_persistent_pfaffian_net`,
   `leafS_hasRankLe_eight_or_persistent_pfaffian_net`, `leafS_hasRankLe_eight_of_theoremK`,
   `leafS_hasRankLe_eight_of_theoremK_regime`)**:
   For any `T : Tensor3 ℝ 4 4 4` admitting an exterior hyperplane `H = ker φ₀` (with an open
   neighborhood of nearby finite-rank-3 hyperplanes and nonnegative determinant on `H`)
   containing an ordinary rank-3 double zero, EITHER `HasRankLe T 8` OR after invertible
   left normalization `L * T ·` (`1 ∈ span`), the Pfaffian net has rank ≤ 1 on an open box
   (`PersistentPfaffianNet.PfaffianNetRankLeOneOnBox`), closing unconditionally via Theorem K.
-/

noncomputable section
namespace Maxrank444.Real.Div443

open Matrix Filter Topology
open Maxrank444.Real.OvaloidCorollaryD
  (quadForm_proportional_of_indefinite_zero_vanish quadForm_shift_proportional_imp_QD_proportional)
open Maxrank444.Real.PersistentPfaffianNet
  (charpolyCoeffs krylovMatrix hankelNumerator hankel_symmetrizer_parametrization
   pfaffianBilin pfaffianMinorEq TheoremKRegime theoremK_persistent_pfaffian_net_hasRankLe_eight)

set_option maxRecDepth 4096
set_option maxHeartbeats 1600000

/-! ### Part 1: R63 Theorem 5.1 — Semidefinite Triple Transfer -/

private theorem spectralBlocks_det_eq (α β γ δ : ℝ) :
    (spectralBlocks α β γ δ).det = (α ^ 2 + β ^ 2) * (γ ^ 2 + δ ^ 2) := by
  rw [Matrix.det_succ_row_zero]
  simp [spectralBlocks, Fin.sum_univ_succ, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove]; ring

private theorem spectralBlocks_no_real_eig (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (r : ℝ) :
    (spectralBlocks a b c d - r • (1 : Mat)).det ≠ 0 := by
  have heq : spectralBlocks a b c d - r • (1 : Mat) = spectralBlocks (a - r) b (c - r) d := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [spectralBlocks]
  rw [heq, spectralBlocks_det_eq]; positivity

private def mobiusDen (a b c_m d_m : ℝ) : ℝ :=
  (c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2

private theorem mobiusDen_pos (a b c_m d_m : ℝ) (hb : 0 < b) (hcd : c_m ≠ 0 ∨ d_m ≠ 0) :
    0 < mobiusDen a b c_m d_m := by
  unfold mobiusDen
  rcases hcd with hc | hd
  · positivity
  · by_cases hc : c_m = 0
    · simp only [hc, zero_mul, zero_add, zero_pow two_ne_zero, add_zero]; positivity
    · positivity

private theorem etaInfinity_eq_realC3Eta_aux (M Ω A : Mat) (w x : Vec)
    (hΩ : Ω.transpose = Ω) (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0) (h1 : (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = 0) :
    etaInfinity M Ω A w x = realC3Eta M Ω A w x := by
  have hrow : w ᵥ* Ω = Ω *ᵥ w := by rw [← Matrix.mulVec_transpose, hΩ]
  have hR (y : Vec) : recurrenceColumns M Ω w y = realC3R M Ω w y := by
    ext i j; fin_cases j <;> simp [recurrenceColumns, realC3R, hrow, h0, h1]
  simp only [etaInfinity, realC3Eta, TInfinity, Rw, realC3Leading, hR]

private theorem skew_mul_volumeDual_aux (S : Mat) (hS : S.transpose = -S) :
    S * volumeDual S = -(pfaffian4 S) • (1 : Mat) := by
  have hs (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
  have hd (i : Fin 4) : S i i = 0 := by linarith [hs i i]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [volumeDual, pfaffian4, pfaffian, Matrix.mul_apply, Fin.sum_univ_four,
      hd, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3] <;> ring

private theorem trace_volumeDual_mul_aux (S T : Mat) (hT : T.transpose = -T) :
    (volumeDual S * T).trace = -4 * pfaffianBilinear S T := by
  have h2 (i j : Fin 4) : T j i = -T i j := congrFun (congrFun hT i) j
  have hd2 (i : Fin 4) : T i i = 0 := by linarith [h2 i i]
  simp [volumeDual, pfaffianBilinear, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Fin.sum_univ_four, hd2, h2 0 1, h2 0 2, h2 0 3, h2 1 2, h2 1 3, h2 2 3]; ring

set_option maxHeartbeats 6400000 in
private theorem volumeDual_plucker_aux (S : Mat) (hpf : pfaffian4 S = 0) (i j a b : Fin 4) :
    volumeDual S i j * volumeDual S a b =
      volumeDual S i a * volumeDual S j b - volumeDual S i b * volumeDual S j a := by
  change S 0 1 * S 2 3 - S 0 2 * S 1 3 + S 0 3 * S 1 2 = 0 at hpf
  fin_cases i <;> fin_cases j <;> fin_cases a <;> fin_cases b <;>
    simp [volumeDual] <;> first | linear_combination hpf | linear_combination -hpf | ring

private theorem volumeDual_rank2_factor_aux (S : Mat)
    (hS : S.transpose = -S) (hSne : S ≠ 0) (hpf : pfaffian4 S = 0) :
    ∃ (e₁ e₂ : Vec) (ρ : ℝ), ρ ≠ 0 ∧ S *ᵥ e₁ = 0 ∧ S *ᵥ e₂ = 0 ∧
      volumeDual S = ρ • (vecMulVec e₁ e₂ - vecMulVec e₂ e₁) := by
  have hVne : volumeDual S ≠ 0 := by
    intro h0; apply hSne
    have hs (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
    have hd (i : Fin 4) : S i i = 0 := by linarith [hs i i]
    have h01 : S 0 1 = 0 := by simpa [volumeDual] using congrFun (congrFun h0 2) 3
    have h02 : S 0 2 = 0 := by have := congrFun (congrFun h0 1) 3; simp [volumeDual] at this; exact this
    have h03 : S 0 3 = 0 := by simpa [volumeDual] using congrFun (congrFun h0 1) 2
    have h12 : S 1 2 = 0 := by simpa [volumeDual] using congrFun (congrFun h0 0) 3
    have h13 : S 1 3 = 0 := by have := congrFun (congrFun h0 0) 2; simp [volumeDual] at this; exact this
    have h23 : S 2 3 = 0 := by simpa [volumeDual] using congrFun (congrFun h0 0) 1
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [hd, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3, h01, h02, h03, h12, h13, h23]
  obtain ⟨a, b, hab⟩ : ∃ a b : Fin 4, volumeDual S a b ≠ 0 := by
    by_contra! hall; exact hVne (Matrix.ext hall)
  let e₁ : Vec := fun i => volumeDual S i a
  let e₂ : Vec := fun i => volumeDual S i b
  have hSV : S * volumeDual S = 0 := by rw [skew_mul_volumeDual_aux S hS, hpf, neg_zero, zero_smul]
  refine ⟨e₁, e₂, (volumeDual S a b)⁻¹, inv_ne_zero hab, ?_, ?_, ?_⟩
  · ext i; simpa [e₁, Matrix.mul_apply, mulVec, dotProduct] using congrFun (congrFun hSV i) a
  · ext i; simpa [e₂, Matrix.mul_apply, mulVec, dotProduct] using congrFun (congrFun hSV i) b
  · ext i j
    simp only [Matrix.smul_apply, Matrix.sub_apply, vecMulVec_apply, smul_eq_mul, e₁, e₂]
    rw [← volumeDual_plucker_aux S hpf i j a b, mul_comm (volumeDual S i j), inv_mul_cancel_left₀ hab]

private theorem pfaffianBilinear_of_factor_aux (S T : Mat) (e₁ e₂ : Vec) (ρ : ℝ)
    (hT : T.transpose = -T) (hV : volumeDual S = ρ • (vecMulVec e₁ e₂ - vecMulVec e₂ e₁)) :
    2 * pfaffianBilinear S T = ρ * (e₁ ⬝ᵥ (T *ᵥ e₂)) := by
  have htr1 := trace_volumeDual_mul_aux S T hT
  have h2 (i j : Fin 4) : T j i = -T i j := congrFun (congrFun hT i) j
  have hd2 (i : Fin 4) : T i i = 0 := by linarith [h2 i i]
  have htr2 : (volumeDual S * T).trace = -2 * ρ * (e₁ ⬝ᵥ (T *ᵥ e₂)) := by
    rw [hV]
    simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, vecMulVec_apply, mulVec, dotProduct,
      Fin.sum_univ_four, hd2, h2 0 1, h2 0 2, h2 0 3, h2 1 2, h2 1 3, h2 2 3]; ring
  linarith

private theorem slice_undo_left2_aux (M A D N : Mat) (a_m b_m c_m d_m : ℝ)
    (hdet : a_m * d_m - b_m * c_m = 1) (hNdet : N.det ≠ 0) (hN : N = c_m • M + d_m • 1)
    (h : HasRankLe (fun i : Fin 4 => ![1, (a_m • M + b_m • 1) * N⁻¹, A * N⁻¹, D * N⁻¹] i) 8) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  have hrank_N := hasRankLe_mul_right N h
  let R : Mat := !![a_m, -c_m, 0, 0; -b_m, d_m, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]
  convert hasRankLe_slice_map R hrank_N using 1
  have hNinvN : N⁻¹ * N = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hNdet)
  have hMN : (a_m • M + b_m • 1) * N⁻¹ * N = a_m • M + b_m • 1 := by rw [Matrix.mul_assoc, hNinvN, Matrix.mul_one]
  have hAN : A * N⁻¹ * N = A := by rw [Matrix.mul_assoc, hNinvN, Matrix.mul_one]
  have hDN : D * N⁻¹ * N = D := by rw [Matrix.mul_assoc, hNinvN, Matrix.mul_one]
  ext k i j; fin_cases k
  · simp [Fin.sum_univ_four, R, hMN, hAN, hDN]; rw [hN]
    simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; linear_combination ((1 : Mat) i j) * (-hdet)
  · simp [Fin.sum_univ_four, R, hMN, hAN, hDN]; rw [hN]
    simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; linear_combination (M i j) * (-hdet)
  · simp [Fin.sum_univ_four, R, hAN]
  · simp [Fin.sum_univ_four, R, hDN]

private theorem rank_mul_right_eq (A B : Mat) (hB : B.det ≠ 0) : (A * B).rank = A.rank := by
  have hBinv : B * B⁻¹ = 1 := Matrix.mul_nonsing_inv B (isUnit_iff_ne_zero.mpr hB)
  have hrange : LinearMap.range (A * B).mulVecLin = LinearMap.range A.mulVecLin := by
    ext y; constructor
    · rintro ⟨x, rfl⟩; exact ⟨B *ᵥ x, by simp [Matrix.mulVec_mulVec]⟩
    · rintro ⟨x, rfl⟩; exact ⟨B⁻¹ *ᵥ x, by simp [Matrix.mulVec_mulVec, hBinv]⟩
  rw [Matrix.rank, Matrix.rank, hrange]

private theorem rank_mul_left_eq (A B : Mat) (hA : A.det ≠ 0) : (A * B).rank = B.rank := by
  have hAinvL : A⁻¹ * A = 1 := Matrix.nonsing_inv_mul A (isUnit_iff_ne_zero.mpr hA)
  have hAinvR : A * A⁻¹ = 1 := Matrix.mul_nonsing_inv A (isUnit_iff_ne_zero.mpr hA)
  let e : Vec ≃ₗ[ℝ] Vec := LinearEquiv.ofLinearMap A.mulVecLin A⁻¹.mulVecLin
    (LinearMap.ext fun v => by simp [Matrix.mulVec_mulVec, hAinvR])
    (LinearMap.ext fun v => by simp [Matrix.mulVec_mulVec, hAinvL])
  rw [Matrix.rank, Matrix.rank, Matrix.mulVecLin_mul, LinearMap.range_comp]
  exact e.finrank_map_eq _

/-- **R63 §4.1**: right-multiplication Möbius transformation preserves `HasFiniteRank3SingularLocus`. -/
public theorem mobius_hasFiniteRank3SingularLocus (M A : Mat) (a_m b_m c_m d_m : ℝ)
    (hdet : a_m * d_m - b_m * c_m = 1)
    (hNdet : (c_m • M + d_m • (1 : Mat)).det ≠ 0)
    (hfin : HasFiniteRank3SingularLocus M A) :
    let N := c_m • M + d_m • (1 : Mat)
    HasFiniteRank3SingularLocus ((a_m • M + b_m • (1 : Mat)) * N⁻¹) (A * N⁻¹) := by
  classical
  intro N
  have hNinv : N⁻¹.det ≠ 0 := by rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hNdet
  have hcomb (c : Fin 3 → ℝ) :
      c 0 • (1 : Mat) + c 1 • ((a_m • M + b_m • (1 : Mat)) * N⁻¹) + c 2 • (A * N⁻¹) =
        ((c 0 * d_m + c 1 * b_m) • (1 : Mat) + (c 0 * c_m + c 1 * a_m) • M + c 2 • A) * N⁻¹ := by
    have h1 : c 0 • (1 : Mat) = (c 0 • N) * N⁻¹ := by
      rw [Matrix.smul_mul, Matrix.mul_nonsing_inv N (isUnit_iff_ne_zero.mpr hNdet)]
    rw [h1]
    simp only [N, Matrix.add_mul, Matrix.smul_mul]
    ext i j; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring
  let fwd : (Fin 3 → ℝ) → (Fin 3 → ℝ) := fun c => ![c 0 * d_m + c 1 * b_m, c 0 * c_m + c 1 * a_m, c 2]
  let bwd : (Fin 3 → ℝ) → (Fin 3 → ℝ) := fun p => ![a_m * p 0 - b_m * p 1, -c_m * p 0 + d_m * p 1, p 2]
  have hbwd_fwd (c : Fin 3 → ℝ) : bwd (fwd c) = c := by
    ext i; fin_cases i
    · simp [fwd, bwd]; linear_combination c 0 * hdet
    · simp [fwd, bwd]; linear_combination c 1 * hdet
    · simp [fwd, bwd]
  have hfwd_ne (c : Fin 3 → ℝ) (hc : c ≠ 0) : fwd c ≠ 0 := fun h0 =>
    hc (by rw [← hbwd_fwd c, h0]; ext i; fin_cases i <;> simp [bwd])
  refine ⟨?_, ?_⟩
  · obtain ⟨S, hS⟩ := hfin.1
    refine ⟨S.image bwd, fun c hc hd => ?_⟩
    rw [hcomb c, Matrix.det_mul] at hd
    obtain ⟨p, hpS, t, ht⟩ := hS (fwd c) (hfwd_ne c hc) ((mul_eq_zero.mp hd).resolve_right hNinv)
    refine ⟨bwd p, Finset.mem_image.mpr ⟨p, hpS, rfl⟩, t, ?_⟩
    rw [← hbwd_fwd c, ht]
    ext i; fin_cases i <;> simp [bwd] <;> ring
  · intro c hc hd
    rw [hcomb c, Matrix.det_mul] at hd
    rw [hcomb c, rank_mul_right_eq _ _ hNinv]
    exact hfin.2 (fwd c) (hfwd_ne c hc) ((mul_eq_zero.mp hd).resolve_right hNinv)

set_option maxHeartbeats 3200000 in
/-- **R63 Theorem 5.1 (canonical 4-slice form)**: Semidefinite Triple Transfer with finitely
many real projective singular points all of rank 3 and nonzero spectral cross blocks. -/
public theorem finite_rank3_triple_transfer_hasRankLe_eight_canonical
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat)
    (hfin : HasFiniteRank3SingularLocus (spectralBlocks a b c d) A)
    (hc12 : (cross12 A).det ≠ 0) (hc21 : (cross21 A).det ≠ 0)
    (X Y Z T : ℝ)
    (hpfA : pfaffian4 (skewForm (quadricOmega X Y Z T) A) = 0)
    (hB : pfaffianBilinear (skewForm (quadricOmega X Y Z T) A)
      (skewForm (quadricOmega X Y Z T) D) ≠ 0) :
    HasRankLe (fun i : Fin 4 => ![1, spectralBlocks a b c d, A, D] i) 8 := by
  classical
  let M := spectralBlocks a b c d
  let Ω := quadricOmega X Y Z T
  change pfaffianBilinear (skewForm Ω A) (skewForm Ω D) ≠ 0 at hB
  have hS_ne : skewForm Ω A ≠ 0 := fun h0 => hB (by simp [pfaffianBilinear, h0])
  have hXYZT : X ≠ 0 ∨ Y ≠ 0 ∨ Z ≠ 0 ∨ T ≠ 0 := by
    by_contra! hz; apply hS_ne
    have hΩ0 : Ω = 0 := by ext i j; fin_cases i <;> fin_cases j <;> simp [Ω, quadricOmega, hz]
    simp [skewForm, hΩ0]
  obtain ⟨hXY, hZT, _, _⟩ := division_quadric_zero_det_pos A hc12 hc21 X Y Z T hXYZT hpfA
  have hΩ_symm : Ω.transpose = Ω := (quadricOmega_symmetrizes a b c d X Y Z T).1
  have hMΩ : Ω * M = M.transpose * Ω := (quadricOmega_symmetrizes a b c d X Y Z T).2
  obtain ⟨K, hK⟩ := hasFiniteKernelLines_of_hasFiniteRank3SingularLocus M A hfin
  let ks : Finset Vec := K.filter (· ≠ 0)
  obtain ⟨w, hw1, hw2, hw0, hw1_null, hUw, hav_w⟩ :=
    exists_real_null_uFactor_ne_zero_avoiding_kernels a b c d X Y Z T
      hb hd hne hXY hZT (skewForm Ω A) (skewForm_transpose Ω A hΩ_symm) hS_ne ks
      (fun k hk => (Finset.mem_filter.mp hk).2)
  have hwc : (realKrylov M w).det ≠ 0 := by
    rw [spectral_realKrylov_det]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero hb.ne' hd.ne') hw1.ne') hw2.ne')
      (spectralDiscriminant_pos a b c d hb hd hne).ne'
  have hp23 : divisionCoefficients M A w 2 ≠ 0 ∨ divisionCoefficients M A w 3 ≠ 0 := by
    by_contra! h0
    obtain ⟨r, s, t, hne_rst, hker⟩ :=
      (spectral_tail_zero_iff_pencil_kernel a b c d hb hd A w hwc).mp h0
    have hw_ne : w ≠ 0 := division_cyclic_ne_zero M w hwc
    obtain ⟨k, hkK, μ, hμ⟩ := hK r s t w hne_rst hw_ne hker
    have hk_ne : k ≠ 0 := fun hk0 => hw_ne (by simpa [hk0] using hμ)
    have hk_ks : k ∈ ks := Finset.mem_filter.mpr ⟨hkK, hk_ne⟩
    exact hav_w k hk_ks (avoidanceQuadric_eq_zero_of_common_span M k w w hw_ne
      (by rw [hμ]; exact Submodule.smul_mem _ μ (Submodule.subset_span (by simp)))
      (Submodule.subset_span (by simp)))
  let p₂ := divisionCoefficients M A w 2
  let p₃ := divisionCoefficients M A w 3
  let α := p₂ + M.trace * p₃
  let β := p₃
  have hαβ_pos : 0 < α ^ 2 + β ^ 2 := by
    rcases hp23 with h2 | h3
    · by_cases h3' : p₃ = 0
      · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (by simpa [α, h3'] using h2)) (sq_nonneg _)
      · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero h3')
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero h3)
  let c_m := -β; let d_m := α; let a_m := α / (α ^ 2 + β ^ 2); let b_m := β / (α ^ 2 + β ^ 2)
  have hdet_m : a_m * d_m - b_m * c_m = 1 := by
    dsimp [a_m, b_m, c_m, d_m]; field_simp [hαβ_pos.ne']; ring
  have hcd : c_m ≠ 0 ∨ d_m ≠ 0 := by
    by_contra! h; rw [h.1, h.2] at hdet_m; norm_num at hdet_m
  let N := c_m • M + d_m • (1 : Mat)
  let M' := (a_m • M + b_m • (1 : Mat)) * N⁻¹
  let Ω' := Ω * N⁻¹; let A' := A * N⁻¹; let D' := D * N⁻¹; let u := N *ᵥ w
  obtain ⟨_, hNdet_pos, hNinv⟩ := mobiusN_det_and_inv a b c d c_m d_m hb hd hcd
  have hNdet : N.det ≠ 0 := hNdet_pos.ne'
  change N⁻¹ = _ at hNinv
  obtain ⟨hΩ'_eq, hX'Y', hZ'T'⟩ := mobius_omega_covariance a b c d X Y Z T c_m d_m hb hd hcd hXY hZT
  change Ω' = _ at hΩ'_eq
  obtain ⟨hM'_eq, hb', hd', hne'⟩ := mobius_M_covariance a b c d a_m b_m c_m d_m hb hd hne hdet_m
  change M' = _ at hM'_eq
  have hNΩ : N.transpose * Ω = Ω * N := by
    simp only [N, Matrix.transpose_add, Matrix.transpose_smul, Matrix.transpose_one,
      Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul,
      Matrix.mul_one, hMΩ]
  have hSA' : skewForm Ω' A' = N⁻¹.transpose * skewForm Ω A * N⁻¹ :=
    mobius_skewForm_covariance Ω N A hNdet hNΩ
  have hSD' : skewForm Ω' D' = N⁻¹.transpose * skewForm Ω D * N⁻¹ :=
    mobius_skewForm_covariance Ω N D hNdet hNΩ
  have hpfA' : pfaffian4 (skewForm Ω' A') = 0 := by
    rw [hSA', hNinv, spectralBlocks_congruence_pfaffian4 _ _ _ _ _
      (skewForm_transpose Ω A hΩ_symm), hpfA, mul_zero]
  have hB' : pfaffianBilinear (skewForm Ω' A') (skewForm Ω' D') ≠ 0 := by
    rw [hSA', hSD', hNinv, spectralBlocks_congruence_pfaffianBilinear _ _ _ _ _ _
      (skewForm_transpose Ω A hΩ_symm) (skewForm_transpose Ω D hΩ_symm), ← hNinv,
      Matrix.det_nonsing_inv, Ring.inverse_eq_inv']
    exact mul_ne_zero (inv_ne_zero hNdet) hB
  obtain ⟨hu0, hu1⟩ := mobius_null_covariance M Ω a_m b_m c_m d_m w hNdet hw0 hw1_null
  change (Ω' *ᵥ u) ⬝ᵥ u = 0 at hu0; change (Ω' *ᵥ u) ⬝ᵥ (M' *ᵥ u) = 0 at hu1
  have hUu : uFactor M' Ω' u (incidenceVector Ω' A' u) ≠ 0 := by
    rw [mobius_uFactor_covariance M Ω A a_m b_m c_m d_m w hdet_m hΩ_symm hMΩ hNdet]
    exact mul_ne_zero (inv_ne_zero hNdet) hUw
  have hp3' : divisionCoefficients M' A' u 3 = 0 := by
    rw [mobius_divisionCoefficients_3 a b c d a_m b_m c_m d_m hb hd hdet_m A w hwc]
    change N.det * (c_m * p₂ + (d_m + c_m * M.trace) * p₃) = 0
    rw [show c_m * p₂ + (d_m + c_m * M.trace) * p₃ = 0 by dsimp [c_m, d_m, α, β]; ring, mul_zero]
  have hfin' : HasFiniteRank3SingularLocus M' A' :=
    mobius_hasFiniteRank3SingularLocus M A a_m b_m c_m d_m hdet_m hNdet hfin
  have hc12' : (cross12 A').det ≠ 0 := by
    dsimp only [A']; rw [mobius_cross12_det a b c d c_m d_m hb hd hcd A]
    exact div_ne_zero hc12 (mobiusDen_pos c d c_m d_m hd hcd).ne'
  have hc21' : (cross21 A').det ≠ 0 := by
    dsimp only [A']; rw [mobius_cross21_det a b c d c_m d_m hb hd hcd A]
    exact div_ne_zero hc21 (mobiusDen_pos a b c_m d_m hb hcd).ne'
  have huc : (realKrylov M' u).det ≠ 0 := by
    rw [hM'_eq, spectral_realKrylov_det]
    have hu1_norm : u 0 ^ 2 + u 1 ^ 2 = mobiusDen a b c_m d_m * (w 0 ^ 2 + w 1 ^ 2) := by
      simp [u, N, M, spectralBlocks, mobiusDen, mulVec, dotProduct, Fin.sum_univ_four]; ring
    have hu2_norm : u 2 ^ 2 + u 3 ^ 2 = mobiusDen c d c_m d_m * (w 2 ^ 2 + w 3 ^ 2) := by
      simp [u, N, M, spectralBlocks, mobiusDen, mulVec, dotProduct, Fin.sum_univ_four]; ring
    rw [hu1_norm, hu2_norm]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero hb'.ne' hd'.ne')
      (mul_pos (mobiusDen_pos a b c_m d_m hb hcd) hw1).ne')
      (mul_pos (mobiusDen_pos c d c_m d_m hd hcd) hw2).ne')
      (spectralDiscriminant_pos _ _ _ _ hb' hd' hne').ne'
  have havoid' : ∀ (r s t : ℝ) (v : Vec), (r ≠ 0 ∨ s ≠ 0 ∨ t ≠ 0) → v ≠ 0 →
      (r • (1 : Mat) + s • M' + t • A') *ᵥ v = 0 →
      v ∉ Submodule.span ℝ ({u, M' *ᵥ u} : Set Vec) := by
    intro r s t v hne_rst hv hker hmem
    let P := (r * d_m + s * b_m) • (1 : Mat) + (r * c_m + s * a_m) • M + t • A
    have hPN : r • (1 : Mat) + s • M' + t • A' = P * N⁻¹ := by
      have h1 : r • (1 : Mat) = (r • N) * N⁻¹ := by
        rw [Matrix.smul_mul, Matrix.mul_nonsing_inv N (isUnit_iff_ne_zero.mpr hNdet)]
      dsimp only [M', A', P]
      rw [h1]
      simp only [N, Matrix.add_mul, Matrix.smul_mul]
      ext i j; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring
    let v₀ : Vec := N⁻¹ *ᵥ v
    have hNv₀ : N *ᵥ v₀ = v := by
      simp [v₀, Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv N (isUnit_iff_ne_zero.mpr hNdet)]
    have hv₀_ne : v₀ ≠ 0 := fun h0 => hv (by rw [← hNv₀, h0, Matrix.mulVec_zero])
    have hPv₀ : P *ᵥ v₀ = 0 := by
      rw [← mobius_right_kernel_correspondence P N hNdet v₀, ← hPN, hNv₀]; exact hker
    have hne_P : r * d_m + s * b_m ≠ 0 ∨ r * c_m + s * a_m ≠ 0 ∨ t ≠ 0 := by
      by_contra! h0
      have hr : r = 0 := by linear_combination a_m * h0.1 - b_m * h0.2.1 - r * hdet_m
      have hs : s = 0 := by linear_combination -c_m * h0.1 + d_m * h0.2.1 - s * hdet_m
      rcases hne_rst with h | h | h <;> [exact h hr; exact h hs; exact h h0.2.2]
    obtain ⟨k, hkK, μ, hμ⟩ := hK _ _ _ v₀ hne_P hv₀_ne hPv₀
    have hμ_ne : μ ≠ 0 := fun h0 => hv₀_ne (by simpa [h0] using hμ)
    have hk_ne : k ≠ 0 := fun h0 => hv₀_ne (by simpa [h0] using hμ)
    have hNk_mem : N *ᵥ k ∈ Submodule.span ℝ ({u, M' *ᵥ u} : Set Vec) := by
      have heq : N *ᵥ k = μ⁻¹ • v := by
        rw [← hNv₀, hμ, Matrix.mulVec_smul, smul_smul, inv_mul_cancel₀ hμ_ne, one_smul]
      rw [heq]; exact Submodule.smul_mem _ _ hmem
    exact mobius_kernel_not_mem_span M a_m b_m c_m d_m hdet_m hNdet k w
      (hav_w k (Finset.mem_filter.mpr ⟨hkK, hk_ne⟩)) hNk_mem
  have hη_inf : etaInfinity M' Ω' A' u (incidenceVector Ω' A' u) < 0 := by
    have h := finite_rank3_eta_neg_of_krylov_line_avoids _ _ _ _ hb' hd' hne' Ω' A'
      (by rwa [← hM'_eq]) hc12' hc21' u (incidenceVector Ω' A' u)
      (by rwa [← hM'_eq]) hu0 (by rwa [← hM'_eq]) (incidenceVector_null Ω' A' u)
      (by rwa [← hM'_eq]) (by rwa [← hM'_eq]) (by rwa [← hM'_eq])
    rwa [← hM'_eq] at h
  have hΩ'_symm : Ω'.transpose = Ω' := by rw [hΩ'_eq]; exact (quadricOmega_symmetrizes 0 0 0 0 _ _ _ _).1
  have hΩ'_det : Ω'.det ≠ 0 := by rw [hΩ'_eq, quadricOmega_det]; exact (mul_pos hX'Y' hZ'T').ne'
  have hM'_self : M'.transpose * Ω' = Ω' * M' := by
    rw [hΩ'_eq, hM'_eq]; exact (quadricOmega_symmetrizes _ _ _ _ _ _ _ _).2.symm
  have hM'_no_real : ∀ r : ℝ, (M' - r • 1).det ≠ 0 := by
    rw [hM'_eq]; exact spectralBlocks_no_real_eig _ _ _ _ hb' hd'
  have hη_c3 : realC3Eta M' Ω' A' u (incidenceVector Ω' A' u) < 0 := by
    rwa [← etaInfinity_eq_realC3Eta_aux M' Ω' A' u (incidenceVector Ω' A' u) hΩ'_symm hu0 hu1]
  have hSA'_ne : skewForm Ω' A' ≠ 0 := fun h0 => hB' (by simp [pfaffianBilinear, h0])
  obtain ⟨e₁, e₂, ρ, _, he₁, he₂, hV_fact⟩ :=
    volumeDual_rank2_factor_aux (skewForm Ω' A') (skewForm_transpose Ω' A' hΩ'_symm) hSA'_ne hpfA'
  have htrans : e₁ ⬝ᵥ (skewForm Ω' D' *ᵥ e₂) ≠ 0 := by
    have hp := pfaffianBilinear_of_factor_aux (skewForm Ω' A') (skewForm Ω' D')
      e₁ e₂ ρ (skewForm_transpose Ω' D' hΩ'_symm) hV_fact
    intro hz; rw [hz, mul_zero] at hp; exact hB' (by linarith)
  have hinc_eq : incidenceVector Ω' A' u =
      ρ • (((Ω' *ᵥ u) ⬝ᵥ e₂) • e₁ - ((Ω' *ᵥ u) ⬝ᵥ e₁) • e₂) := by
    unfold incidenceVector
    rw [hV_fact, Matrix.smul_mulVec, Matrix.sub_mulVec, vecMulVec_mulVec, vecMulVec_mulVec]
    simp only [op_smul_eq_smul, dotProduct_comm (Ω' *ᵥ u)]
  have hη_e : realC3Eta M' Ω' A' u (((Ω' *ᵥ u) ⬝ᵥ e₂) • e₁ - ((Ω' *ᵥ u) ⬝ᵥ e₁) • e₂) < 0 := by
    rw [hinc_eq, FourSlice.realC3Eta_smul_right] at hη_c3
    exact neg_of_mul_neg_right hη_c3 (sq_nonneg ρ)
  have hnull0 : FourSlice.nullMoment Ω' M' u 0 = 0 := by
    simpa [FourSlice.nullMoment, dotProduct_comm] using hu0
  have hnull1 : FourSlice.nullMoment Ω' M' u 1 = 0 := by
    have hsym : u ⬝ᵥ (Ω' *ᵥ (M' *ᵥ u)) = (Ω' *ᵥ u) ⬝ᵥ (M' *ᵥ u) := by
      have := Matrix.dotProduct_transpose_mulVec Ω' u (M' *ᵥ u)
      rw [hΩ'_symm] at this; rw [this, dotProduct_comm]
    simp only [FourSlice.nullMoment, pow_one, hsym, hu1]
  have hrank' : HasRankLe (fun i : Fin 4 => ![1, M', A', D'] i) 8 :=
    FourSlice.hasRankLe_eight_of_null_eta_neg Ω' M' A' D' u e₁ e₂
      hΩ'_symm hΩ'_det hM'_self hM'_no_real he₁ he₂ hSA'_ne htrans hnull0 hnull1 hη_e
  exact slice_undo_left2_aux M A D N a_m b_m c_m d_m hdet_m hNdet rfl hrank'

/-- **R63 Theorem 5.1 (general tensor form)**: if the slice space of `T : Tensor3 ℝ 4 4 4`
lies in `span {1, M, A, D}` with `M = spectralBlocks a b c d` (`b, d > 0`, `(a,b) ≠ (c,d)`),
`HasFiniteRank3SingularLocus M A`, nonzero spectral cross blocks, `Q_A(Ω) = 0`, and
`B_{AD}(Ω) ≠ 0`, then `HasRankLe T 8`. -/
public theorem finite_rank3_triple_transfer_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat)
    (hspan : ∀ k : Fin 4, T k ∈ Submodule.span ℝ ({(1 : Mat), spectralBlocks a b c d, A, D} : Set Mat))
    (hfin : HasFiniteRank3SingularLocus (spectralBlocks a b c d) A)
    (hc12 : (cross12 A).det ≠ 0) (hc21 : (cross21 A).det ≠ 0)
    (X Y Z U : ℝ)
    (hpfA : pfaffian4 (skewForm (quadricOmega X Y Z U) A) = 0)
    (hB : pfaffianBilinear (skewForm (quadricOmega X Y Z U) A)
      (skewForm (quadricOmega X Y Z U) D) ≠ 0) :
    HasRankLe T 8 := by
  have h8 := finite_rank3_triple_transfer_hasRankLe_eight_canonical
    a b c d hb hd hne A D hfin hc12 hc21 X Y Z U hpfA hB
  let S : Tensor3 ℝ 4 4 4 := fun i => ![1, spectralBlocks a b c d, A, D] i
  have hset : ({(1 : Mat), spectralBlocks a b c d, A, D} : Set Mat) = Set.range S := by
    ext X; constructor
    · rintro (rfl | rfl | rfl | rfl)
      · exact ⟨0, rfl⟩
      · exact ⟨1, rfl⟩
      · exact ⟨2, rfl⟩
      · exact ⟨3, rfl⟩
    · rintro ⟨i, rfl⟩; fin_cases i <;> simp [S]
  have hcoeff (k : Fin 4) : ∃ f : Fin 4 → ℝ, ∑ j, f j • S j = T k := by
    have hk := hspan k; rw [hset, Submodule.mem_span_range_iff_exists_fun] at hk; exact hk
  choose R hR using hcoeff
  convert hasRankLe_slice_map (Matrix.of R) h8 using 1
  funext k; exact (hR k).symm

/-! ### Part 2: Generic Spectral-Kernel Avoidance → Unconditional Cross-Block Negativity -/

private theorem hasFiniteRank3SingularLocus_conj (M A P : Mat) (hP : P.det ≠ 0)
    (hfin : HasFiniteRank3SingularLocus M A) :
    HasFiniteRank3SingularLocus (P⁻¹ * M * P) (P⁻¹ * A * P) := by
  have hPinv : P⁻¹.det ≠ 0 := by rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hP
  have hcomb (c : Fin 3 → ℝ) :
      c 0 • (1 : Mat) + c 1 • (P⁻¹ * M * P) + c 2 • (P⁻¹ * A * P) =
        P⁻¹ * (c 0 • (1 : Mat) + c 1 • M + c 2 • A) * P := by
    rw [Matrix.mul_add, Matrix.mul_add, Matrix.add_mul, Matrix.add_mul,
      Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_smul, Matrix.smul_mul,
      Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one,
      Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP)]
  refine ⟨?_, ?_⟩
  · obtain ⟨S, hS⟩ := hfin.1
    refine ⟨S, fun c hc hd => ?_⟩
    rw [hcomb c, Matrix.det_mul, Matrix.det_mul] at hd
    exact hS c hc ((mul_eq_zero.mp ((mul_eq_zero.mp hd).resolve_right hP)).resolve_left hPinv)
  · intro c hc hd
    rw [hcomb c, Matrix.det_mul, Matrix.det_mul] at hd
    have hd' := (mul_eq_zero.mp ((mul_eq_zero.mp hd).resolve_right hP)).resolve_left hPinv
    rw [hcomb c, rank_mul_right_eq _ _ hP, rank_mul_left_eq _ _ hPinv]
    exact hfin.2 c hc hd'

private theorem hasFiniteRank3SingularLocus_shear (P Y : Mat) (s : ℝ)
    (hfin : HasFiniteRank3SingularLocus P Y) :
    HasFiniteRank3SingularLocus (P + s • Y) Y := by
  classical
  let fwd : (Fin 3 → ℝ) → (Fin 3 → ℝ) := fun c => ![c 0, c 1, c 1 * s + c 2]
  let bwd : (Fin 3 → ℝ) → (Fin 3 → ℝ) := fun p => ![p 0, p 1, p 2 - p 1 * s]
  have hbwd_fwd (c : Fin 3 → ℝ) : bwd (fwd c) = c := by ext i; fin_cases i <;> simp [fwd, bwd]
  have hfwd_ne (c : Fin 3 → ℝ) (hc : c ≠ 0) : fwd c ≠ 0 := fun h0 =>
    hc (by rw [← hbwd_fwd c, h0]; ext i; fin_cases i <;> simp [bwd])
  have hcomb (c : Fin 3 → ℝ) :
      c 0 • (1 : Mat) + c 1 • (P + s • Y) + c 2 • Y =
        (fwd c) 0 • (1 : Mat) + (fwd c) 1 • P + (fwd c) 2 • Y := by
    simp only [fwd, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons]; module
  refine ⟨?_, ?_⟩
  · obtain ⟨S, hS⟩ := hfin.1
    refine ⟨S.image bwd, fun c hc hd => ?_⟩
    rw [hcomb c] at hd
    obtain ⟨p, hpS, t, ht⟩ := hS (fwd c) (hfwd_ne c hc) hd
    refine ⟨bwd p, Finset.mem_image.mpr ⟨p, hpS, rfl⟩, t, ?_⟩
    rw [← hbwd_fwd c, ht]; ext i; fin_cases i <;> simp [bwd, mul_sub]; ring
  · intro c hc hd; rw [hcomb c] at hd ⊢; exact hfin.2 (fwd c) (hfwd_ne c hc) hd

private theorem exists_det_ne_zero_completion (v₀ v₁ v₂ : Vec)
    (hli : LinearIndependent ℝ (![v₀, v₁, v₂] : Fin 3 → Vec)) :
    ∃ u : Vec, (Matrix.of ![v₀, v₁, v₂, u]).det ≠ 0 := by
  let W : Submodule ℝ Vec := Submodule.span ℝ (Set.range (![v₀, v₁, v₂] : Fin 3 → Vec))
  have hW : Module.finrank ℝ W = 3 := by rw [finrank_span_eq_card hli]; rfl
  have hlt : W ≠ ⊤ := fun htop => by
    have h := congrArg (fun S : Submodule ℝ Vec => Module.finrank ℝ S) htop
    simp only [hW, finrank_top, Module.finrank_pi, Fintype.card_fin] at h; omega
  obtain ⟨u, hu⟩ : ∃ u : Vec, u ∉ W := by by_contra! h; exact hlt (Submodule.eq_top_iff'.mpr h)
  refine ⟨u, fun hdet => ?_⟩
  rw [← Matrix.det_transpose] at hdet
  obtain ⟨c, hc_ne, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
  have hcomb : c 0 • v₀ + c 1 • v₁ + c 2 • v₂ + c 3 • u = 0 := by
    ext i; have hi := congrFun hker i
    simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm, add_assoc] using hi
  have hc3 : c 3 = 0 := by
    by_contra h3; apply hu
    have hu_eq : u = (-(c 0 / c 3)) • v₀ + (-(c 1 / c 3)) • v₁ + (-(c 2 / c 3)) • v₂ := by
      have h' := congrArg (fun x => (c 3)⁻¹ • x) (eq_neg_of_add_eq_zero_right hcomb)
      simp only [smul_smul, inv_mul_cancel₀ h3, one_smul, smul_neg, smul_add] at h'
      rw [h']; ext i; simp [div_eq_inv_mul]; ring
    rw [hu_eq, Submodule.mem_span_range_iff_exists_fun]
    exact ⟨![-(c 0 / c 3), -(c 1 / c 3), -(c 2 / c 3)], by simp [Fin.sum_univ_three]⟩
  have h012 := (Fintype.linearIndependent_iff.mp hli) ![c 0, c 1, c 2]
    (by simpa [Fin.sum_univ_three, hc3, add_assoc] using hcomb)
  exact hc_ne (funext fun i => by fin_cases i; exact h012 0; exact h012 1; exact h012 2; exact hc3)

private theorem spectralBlocks_plane_quad_kill (a b c d : ℝ) (v : Vec) :
    (v 0 = 0 ∧ v 1 = 0 →
      (spectralBlocks a b c d ^ 2 - (2 * c) • spectralBlocks a b c d +
        (c ^ 2 + d ^ 2) • (1 : Mat)) *ᵥ v = 0) ∧
    (v 2 = 0 ∧ v 3 = 0 →
      (spectralBlocks a b c d ^ 2 - (2 * a) • spectralBlocks a b c d +
        (a ^ 2 + b ^ 2) • (1 : Mat)) *ᵥ v = 0) := by
  constructor <;> (rintro ⟨h1, h2⟩; ext i; fin_cases i <;>
    simp [spectralBlocks, sq, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four, h1, h2] <;> ring)

/-- **R63 §§2.1–2.3 (unconditional generic cross-negativity)**: if `span(1, P, Y)` has
finitely many real projective singular points all of rank 3, then outside a finite set
`B ⊂ ℝ` of perturbation parameters `s`, every simple `0R+2C` spectral presentation of
`P + s • Y` has strictly negative cross-block determinants (`0 < betaVal ∧ 0 < deltaVal`). -/
public theorem exists_finite_cross_neg_along_perturbation (P Y : Mat)
    (hfin : HasFiniteRank3SingularLocus P Y) :
    ∃ B : Set ℝ, B.Finite ∧ ∀ s : ℝ, s ∉ B →
      ∀ (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ),
        0 < m₁.im → 0 < m₂.im → m₁ ≠ m₂ → f₁ ≠ 0 → f₂ ≠ 0 →
        cMat (P + s • Y) *ᵥ f₁ = m₁ • f₁ → cMat (P + s • Y) *ᵥ f₂ = m₂ • f₂ →
        0 < betaVal ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂) ∧
        0 < deltaVal ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂) := by
  classical
  have hli_H : LinearIndependent ℝ (![(1 : Mat), P, Y] : Fin 3 → Mat) := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    by_contra hne
    have hc_ne : c ≠ 0 := fun h0 => hne (fun i => congrFun h0 i)
    have hcomb : c 0 • (1 : Mat) + c 1 • P + c 2 • Y = 0 := by simpa [Fin.sum_univ_three, add_assoc] using hc
    have hrk := hfin.2 c hc_ne (by rw [hcomb, Matrix.det_zero])
    rw [hcomb, Matrix.rank_zero] at hrk; omega
  let H : Submodule ℝ Mat := Submodule.span ℝ (Set.range (![(1 : Mat), P, Y] : Fin 3 → Mat))
  have hH_dim : Module.finrank ℝ H = 3 := by rw [finrank_span_eq_card hli_H]; rfl
  have hH_fin : ∃ S' : Finset Mat, ∀ Q ∈ H, Q ≠ 0 → Q.det = 0 → ∃ Q₀ ∈ S', ∃ c : ℝ, Q = c • Q₀ := by
    obtain ⟨S, hS⟩ := hfin.1
    refine ⟨S.image (fun p => p 0 • (1 : Mat) + p 1 • P + p 2 • Y), fun Q hQH hQne hQdet => ?_⟩
    rw [Submodule.mem_span_range_iff_exists_fun] at hQH
    obtain ⟨c, rfl⟩ := hQH
    have hc_ne : c ≠ 0 := fun h0 => hQne (by simp [h0])
    have hQeq : (∑ i : Fin 3, c i • (![(1 : Mat), P, Y] : Fin 3 → Mat) i) =
        c 0 • (1 : Mat) + c 1 • P + c 2 • Y := by simp [Fin.sum_univ_three, add_assoc]
    rw [hQeq] at hQdet ⊢
    obtain ⟨p, hpS, t, ht⟩ := hS c hc_ne hQdet
    refine ⟨p 0 • (1 : Mat) + p 1 • P + p 2 • Y, Finset.mem_image.mpr ⟨p, hpS, rfl⟩, t, ?_⟩
    rw [ht]; simp only [Pi.smul_apply, smul_eq_mul]; module
  have hH_rk3 : ∀ Q ∈ H, Q ≠ 0 → Q.det = 0 →
      Module.finrank ℝ (LinearMap.ker (Matrix.mulVecLin Q)) ≤ 1 := by
    intro Q hQH hQne hQdet
    rw [Submodule.mem_span_range_iff_exists_fun] at hQH; obtain ⟨c, rfl⟩ := hQH
    have hc_ne : c ≠ 0 := fun h0 => hQne (by simp [h0])
    have hQeq : (∑ i : Fin 3, c i • (![(1 : Mat), P, Y] : Fin 3 → Mat) i) =
        c 0 • (1 : Mat) + c 1 • P + c 2 • Y := by simp [Fin.sum_univ_three, add_assoc]
    rw [hQeq] at hQdet ⊢
    have hrk := hfin.2 c hc_ne hQdet
    have hrn := (c 0 • (1 : Mat) + c 1 • P + c 2 • Y).mulVecLin.finrank_range_add_finrank_ker
    change (c 0 • (1 : Mat) + c 1 • P + c 2 • Y).rank + _ = _ at hrn
    simp only [hrk, Module.finrank_pi, Fintype.card_fin] at hrn; omega
  obtain ⟨S, hS⟩ := hfin.1
  let Qmat : (Fin 3 → ℝ) → Mat := fun p => p 0 • (1 : Mat) + p 1 • P + p 2 • Y
  have hbad_poly (p : Fin 3 → ℝ) (hgood : Qmat p ≠ 0 ∧ (Qmat p).det = 0) :
      ∃ (k : Vec) (B_p : Finset ℝ), k ≠ 0 ∧ Qmat p *ᵥ k = 0 ∧
        ∀ s : ℝ, s ∉ B_p → LinearIndependent ℝ (![k, (P + s • Y) *ᵥ k, ((P + s • Y) ^ 2) *ᵥ k] : Fin 3 → Vec) := by
    obtain ⟨k, hk_ne, hk_ker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hgood.2
    have hQpH : Qmat p ∈ H := by
      rw [Submodule.mem_span_range_iff_exists_fun]
      exact ⟨p, by simp [Qmat, Fin.sum_univ_three, add_assoc]⟩
    obtain ⟨M₀, hM₀H, hM₀_li⟩ := finite_rank3_generic_spectral_kernel_avoidance H
      (Submodule.subset_span ⟨0, rfl⟩) hH_dim hH_fin hH_rk3 (Qmat p) hQpH hgood.1 k hk_ne hk_ker
    rw [Submodule.mem_span_range_iff_exists_fun] at hM₀H
    obtain ⟨c, hc_eq⟩ := hM₀H
    have hM₀_eq : M₀ = c 0 • (1 : Mat) + c 1 • P + c 2 • Y := by
      rw [← hc_eq]; simp [Fin.sum_univ_three, add_assoc]
    have hshift_li : LinearIndependent ℝ (![k, (c 1 • P + c 2 • Y) *ᵥ k, ((c 1 • P + c 2 • Y) ^ 2) *ᵥ k] : Fin 3 → Vec) := by
      let N := c 1 • P + c 2 • Y
      have hM0N : M₀ = N + c 0 • (1 : Mat) := by rw [hM₀_eq]; dsimp [N]; module
      rw [Fintype.linearIndependent_iff]; intro d hd
      have hd0 : d 0 • k + d 1 • (N *ᵥ k) + d 2 • ((N ^ 2) *ᵥ k) = 0 := by
        simpa [Fin.sum_univ_three, add_assoc] using hd
      have hM1 : M₀ *ᵥ k = N *ᵥ k + c 0 • k := by rw [hM0N, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec]
      have hM2 : (M₀ ^ 2) *ᵥ k = (N ^ 2) *ᵥ k + (2 * c 0) • (N *ᵥ k) + (c 0 ^ 2) • k := by
        have hM2_mat : M₀ ^ 2 = N ^ 2 + (2 * c 0) • N + (c 0 ^ 2) • (1 : Mat) := by
          rw [sq, sq, hM0N]
          simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
            Matrix.mul_one, Matrix.one_mul]; module
        rw [hM2_mat, Matrix.add_mulVec, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
          Matrix.one_mulVec]
      have hcomb : (d 0 - c 0 * d 1 + c 0 ^ 2 * d 2) • k + (d 1 - 2 * c 0 * d 2) • (M₀ *ᵥ k) +
          d 2 • ((M₀ ^ 2) *ᵥ k) = 0 := by
        rw [hM1, hM2]; ext i; have hi := congrFun hd0 i
        simp only [Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at hi ⊢
        linear_combination hi
      have h0 := (Fintype.linearIndependent_iff.mp hM₀_li)
        ![d 0 - c 0 * d 1 + c 0 ^ 2 * d 2, d 1 - 2 * c 0 * d 2, d 2]
        (by simpa [Fin.sum_univ_three, add_assoc] using hcomb)
      have hd2 : d 2 = 0 := h0 2
      have hd1 : d 1 = 0 := by have h := h0 1; simp [hd2] at h; exact h
      have hd0' : d 0 = 0 := by have h := h0 0; simp [hd1, hd2] at h; exact h
      intro i; fin_cases i <;> assumption
    let Mp : Matrix (Fin 4) (Fin 4) (Polynomial ℝ) :=
      P.map Polynomial.C + (Polynomial.X : Polynomial ℝ) • Y.map Polynomial.C
    have hGeval (u : Vec) (s : ℝ) :
        (Matrix.of ![fun i => Polynomial.C (k i), Mp *ᵥ (fun i => Polynomial.C (k i)),
          (Mp ^ 2) *ᵥ (fun i => Polynomial.C (k i)), fun i => Polynomial.C (u i)]).det.eval s =
        (Matrix.of ![k, (P + s • Y) *ᵥ k, ((P + s • Y) ^ 2) *ᵥ k, u]).det := by
      change (Polynomial.evalRingHom s) (Matrix.of _).det = _
      rw [RingHom.map_det]; congr 1
      have hMp : Mp.map (Polynomial.evalRingHom s) = P + s • Y := by ext i j; simp [Mp]; ring
      have hMp2 : (Mp ^ 2).map (Polynomial.evalRingHom s) = (P + s • Y) ^ 2 := by
        rw [sq, sq, Matrix.map_mul, hMp]
      have hkv : (Polynomial.evalRingHom s) ∘ (fun i => Polynomial.C (k i)) = k := by funext i; simp
      ext r j; fin_cases r
      · simp
      · change (Polynomial.evalRingHom s) ((Mp *ᵥ fun i => Polynomial.C (k i)) j) = _
        rw [RingHom.map_mulVec, hMp, hkv]; rfl
      · change (Polynomial.evalRingHom s) (((Mp ^ 2) *ᵥ fun i => Polynomial.C (k i)) j) = _
        rw [RingHom.map_mulVec, hMp2, hkv]; rfl
      · simp
    have hpoly_of_u (u : Vec) (hGne : (Matrix.of ![fun i => Polynomial.C (k i),
        Mp *ᵥ (fun i => Polynomial.C (k i)), (Mp ^ 2) *ᵥ (fun i => Polynomial.C (k i)),
        fun i => Polynomial.C (u i)]).det ≠ 0) :
        ∃ B_p : Finset ℝ, ∀ s : ℝ, s ∉ B_p →
          LinearIndependent ℝ (![k, (P + s • Y) *ᵥ k, ((P + s • Y) ^ 2) *ᵥ k] : Fin 3 → Vec) := by
      let G : Polynomial ℝ := (Matrix.of ![fun i => Polynomial.C (k i), Mp *ᵥ (fun i => Polynomial.C (k i)),
        (Mp ^ 2) *ᵥ (fun i => Polynomial.C (k i)), fun i => Polynomial.C (u i)]).det
      refine ⟨G.roots.toFinset, fun s hs => ?_⟩
      have hdet_ne : (Matrix.of ![k, (P + s • Y) *ᵥ k, ((P + s • Y) ^ 2) *ᵥ k, u]).det ≠ 0 := by
        rw [← hGeval u s]; intro h0
        exact hs (Multiset.mem_toFinset.mpr ((Polynomial.mem_roots hGne).mpr h0))
      rw [Fintype.linearIndependent_iff]; intro d hd
      by_contra hne_d
      have hdet0 : (Matrix.of ![k, (P + s • Y) *ᵥ k, ((P + s • Y) ^ 2) *ᵥ k, u]).det = 0 := by
        rw [← Matrix.det_transpose]; apply Matrix.exists_mulVec_eq_zero_iff.mp
        refine ⟨![d 0, d 1, d 2, 0], fun h0 => hne_d (fun i => by
          fin_cases i; exact congrFun h0 0; exact congrFun h0 1; exact congrFun h0 2), ?_⟩
        ext i; have hi := congrFun hd i
        simpa [Matrix.mulVec, dotProduct, Fin.sum_univ_four, Fin.sum_univ_three, mul_comm, add_assoc] using hi
      exact hdet_ne hdet0
    by_cases hc1 : c 1 ≠ 0
    · let s₀ : ℝ := c 2 / c 1
      have hs₀_li : LinearIndependent ℝ (![k, (P + s₀ • Y) *ᵥ k, ((P + s₀ • Y) ^ 2) *ᵥ k] : Fin 3 → Vec) := by
        have hscale : c 1 • P + c 2 • Y = c 1 • (P + s₀ • Y) := by
          dsimp [s₀]; rw [smul_add, smul_smul, mul_div_cancel₀ _ hc1]
        rw [hscale, smul_pow, Matrix.smul_mulVec, Matrix.smul_mulVec] at hshift_li
        rw [Fintype.linearIndependent_iff]; intro d hd
        have h0 := (Fintype.linearIndependent_iff.mp hshift_li) ![d 0, d 1 / c 1, d 2 / c 1 ^ 2] (by
          ext i; have hi := congrFun hd i
          simp only [Fin.sum_univ_three, Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul,
            Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
            Matrix.tail_cons] at hi ⊢
          field_simp [hc1] at hi ⊢; linear_combination hi)
        intro i; fin_cases i
        · exact h0 0
        · exact (div_eq_zero_iff.mp (h0 1)).resolve_right hc1
        · exact (div_eq_zero_iff.mp (h0 2)).resolve_right (pow_ne_zero 2 hc1)
      obtain ⟨u, hu⟩ := exists_det_ne_zero_completion _ _ _ hs₀_li
      obtain ⟨B_p, hBp⟩ := hpoly_of_u u (fun hG0 => hu (by rw [← hGeval u s₀, hG0, Polynomial.eval_zero]))
      exact ⟨k, B_p, hk_ne, hk_ker, hBp⟩
    · push Not at hc1
      have hc2 : c 2 ≠ 0 := by
        intro hc2; rw [hc1, hc2] at hshift_li
        have := (Fintype.linearIndependent_iff.mp hshift_li) ![0, 1, 0] (by simp [Fin.sum_univ_three]) 1
        norm_num at this
      have hY_li : LinearIndependent ℝ (![k, Y *ᵥ k, (Y ^ 2) *ᵥ k] : Fin 3 → Vec) := by
        rw [hc1, zero_smul, zero_add, smul_pow, Matrix.smul_mulVec, Matrix.smul_mulVec] at hshift_li
        rw [Fintype.linearIndependent_iff]; intro d hd
        have h0 := (Fintype.linearIndependent_iff.mp hshift_li) ![d 0, d 1 / c 2, d 2 / c 2 ^ 2] (by
          ext i; have hi := congrFun hd i
          simp only [Fin.sum_univ_three, Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul,
            Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
            Matrix.tail_cons] at hi ⊢
          field_simp [hc2] at hi ⊢; linear_combination hi)
        intro i; fin_cases i
        · exact h0 0
        · exact (div_eq_zero_iff.mp (h0 1)).resolve_right hc2
        · exact (div_eq_zero_iff.mp (h0 2)).resolve_right (pow_ne_zero 2 hc2)
      obtain ⟨u, hu⟩ := exists_det_ne_zero_completion _ _ _ hY_li
      obtain ⟨B_p, hBp⟩ := hpoly_of_u u (fun hG0 => hu (by
        let f : ℝ → ℝ := fun ε => (Matrix.of ![k, (ε • P + Y) *ᵥ k, ((ε • P + Y) ^ 2) *ᵥ k, u]).det
        have hf_cont : Continuous f := by
          apply Continuous.matrix_det; refine continuous_pi fun r => continuous_pi fun j => ?_
          fin_cases r <;> simp [sq, Matrix.mulVec, dotProduct, Matrix.mul_apply, Fin.sum_univ_four] <;> fun_prop
        have hf_nz (ε : ℝ) (hε : ε ≠ 0) : f ε = 0 := by
          have h0 : (Matrix.of ![k, (P + ε⁻¹ • Y) *ᵥ k, ((P + ε⁻¹ • Y) ^ 2) *ᵥ k, u]).det = 0 := by
            rw [← hGeval u ε⁻¹, hG0, Polynomial.eval_zero]
          have hmat : Matrix.of ![k, (ε • P + Y) *ᵥ k, ((ε • P + Y) ^ 2) *ᵥ k, u] =
              Matrix.diagonal ![1, ε, ε ^ 2, 1] *
                Matrix.of ![k, (P + ε⁻¹ • Y) *ᵥ k, ((P + ε⁻¹ • Y) ^ 2) *ᵥ k, u] := by
            have h1 : ε • P + Y = ε • (P + ε⁻¹ • Y) := by rw [smul_add, smul_smul, mul_inv_cancel₀ hε, one_smul]
            rw [h1, smul_pow, Matrix.smul_mulVec, Matrix.smul_mulVec]
            ext r j; fin_cases r <;> simp [Matrix.mul_apply, Matrix.diagonal_apply]
          dsimp [f]; rw [hmat, Matrix.det_mul, h0, mul_zero]
        have hlim : Tendsto (fun n : ℕ => f (1 / ((n : ℝ) + 1))) atTop (𝓝 (f 0)) :=
          (hf_cont.tendsto 0).comp tendsto_one_div_add_atTop_nhds_zero_nat
        have h0' : f 0 = 0 := tendsto_nhds_unique hlim (tendsto_const_nhds.congr fun n => (hf_nz _ (by positivity)).symm)
        simpa [f] using h0'))
      exact ⟨k, B_p, hk_ne, hk_ker, hBp⟩
  let goodS : Finset (Fin 3 → ℝ) := S.filter (fun p => Qmat p ≠ 0 ∧ (Qmat p).det = 0)
  let Bset : Finset ℝ := goodS.biUnion fun p =>
    if h : Qmat p ≠ 0 ∧ (Qmat p).det = 0 then (Classical.choose_spec (hbad_poly p h)).choose else ∅
  refine ⟨(Bset : Set ℝ), Bset.finite_toSet, fun s hs m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂ => ?_⟩
  let R := realBasisOfEigenpairs f₁ f₂
  let M_s := P + s • Y
  let M' := spectralBlocks m₁.re m₁.im m₂.re m₂.im
  let A' := R⁻¹ * Y * R
  obtain ⟨hRdet, hRMR⟩ := realBasisOfEigenpairs_spec M_s m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂
  have hfin_s : HasFiniteRank3SingularLocus M_s Y := hasFiniteRank3SingularLocus_shear P Y s hfin
  have hfin' : HasFiniteRank3SingularLocus M' A' := by
    dsimp only [M', A']; rw [← hRMR]; exact hasFiniteRank3SingularLocus_conj M_s Y R hRdet hfin_s
  have hno_spectral_ker (v : Vec) (hv : v ≠ 0)
      (hplane : (v 0 = 0 ∧ v 1 = 0) ∨ (v 2 = 0 ∧ v 3 = 0))
      (r s' t : ℝ) (hne_rst : r ≠ 0 ∨ s' ≠ 0 ∨ t ≠ 0)
      (hker : (r • (1 : Mat) + s' • M' + t • A') *ᵥ v = 0) : False := by
    let w := R *ᵥ v
    have hw_ne : w ≠ 0 := fun h0 => hv (Matrix.mulVec_injective_of_det_ne_zero hRdet (by simpa [w] using h0))
    have hconj_comb : R * (r • (1 : Mat) + s' • M' + t • A') * R⁻¹ =
        r • (1 : Mat) + s' • P + (s' * s + t) • Y := by
      have hRR : R * R⁻¹ = 1 := Matrix.mul_nonsing_inv R (isUnit_iff_ne_zero.mpr hRdet)
      have hM_eq : R * M' * R⁻¹ = M_s := by
        dsimp only [M']; rw [← hRMR]; simp only [Matrix.mul_assoc]
        rw [← Matrix.mul_assoc R R⁻¹, hRR, Matrix.one_mul, Matrix.mul_one]
      have hA_eq : R * A' * R⁻¹ = Y := by
        dsimp [A']; simp only [Matrix.mul_assoc]
        rw [← Matrix.mul_assoc R R⁻¹, hRR, Matrix.one_mul, Matrix.mul_one]
      simp only [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one,
        hRR, hM_eq, hA_eq, M_s]; module
    have hw_ker : (r • (1 : Mat) + s' • P + (s' * s + t) • Y) *ᵥ w = 0 := by
      rw [← hconj_comb]; dsimp [w]
      rw [Matrix.mulVec_mulVec, Matrix.mul_assoc, Matrix.mul_assoc,
        Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hRdet), Matrix.mul_one,
        ← Matrix.mulVec_mulVec, hker, Matrix.mulVec_zero]
    let c : Fin 3 → ℝ := ![r, s', s' * s + t]
    have hc_ne : c ≠ 0 := by
      intro h0
      have hr0 : r = 0 := congrFun h0 0; have hs0 : s' = 0 := congrFun h0 1
      have ht0 : s' * s + t = 0 := congrFun h0 2
      rcases hne_rst with h | h | h
      · exact h hr0
      · exact h hs0
      · rw [hs0, zero_mul, zero_add] at ht0; exact h ht0
    have hdet0 : (Qmat c).det = 0 := Matrix.exists_mulVec_eq_zero_iff.mp ⟨w, hw_ne, hw_ker⟩
    obtain ⟨p, hpS, α, hα⟩ := hS c hc_ne hdet0
    have hα_ne : α ≠ 0 := fun h0 => hc_ne (by simpa [h0] using hα)
    have hp_ne : p ≠ 0 := fun h0 => hc_ne (by simpa [h0] using hα)
    have hQc_eq : Qmat c = α • Qmat p := by
      simp only [Qmat, show c 0 = α * p 0 from congrFun hα 0,
        show c 1 = α * p 1 from congrFun hα 1, show c 2 = α * p 2 from congrFun hα 2]; module
    have hQpw : Qmat p *ᵥ w = 0 := (smul_eq_zero.mp (by
      rw [← Matrix.smul_mulVec, ← hQc_eq]; exact hw_ker)).resolve_left hα_ne
    have hQp_det : (Qmat p).det = 0 := Matrix.exists_mulVec_eq_zero_iff.mp ⟨w, hw_ne, hQpw⟩
    have hQp_rk : (Qmat p).rank = 3 := hfin.2 p hp_ne hQp_det
    have hQp_ne : Qmat p ≠ 0 := fun h0 => by rw [h0, Matrix.rank_zero] at hQp_rk; omega
    have hgood : Qmat p ≠ 0 ∧ (Qmat p).det = 0 := ⟨hQp_ne, hQp_det⟩
    let k_p := Classical.choose (hbad_poly p hgood)
    let hspec := Classical.choose_spec (hbad_poly p hgood)
    let B_p := hspec.choose
    have hBspec := hspec.choose_spec
    have hs_not_Bp : s ∉ B_p := fun hmem => hs (Finset.mem_coe.mpr (Finset.mem_biUnion.mpr
      ⟨p, Finset.mem_filter.mpr ⟨hpS, hgood⟩, by split_ifs; exact hmem⟩))
    have hli_k := hBspec.2.2 s hs_not_Bp
    have hker_dim : Module.finrank ℝ (LinearMap.ker (Qmat p).mulVecLin) = 1 := by
      have hrn := (Qmat p).mulVecLin.finrank_range_add_finrank_ker
      change (Qmat p).rank + _ = _ at hrn; simp only [hQp_rk, Module.finrank_pi, Fintype.card_fin] at hrn; omega
    have hker_eq : LinearMap.ker (Qmat p).mulVecLin = Submodule.span ℝ ({k_p} : Set Vec) :=
      (Submodule.eq_of_le_of_finrank_le ((Submodule.span_singleton_le_iff_mem k_p _).mpr hBspec.2.1)
        (by rw [finrank_span_singleton hBspec.1, hker_dim])).symm
    have hw_mem_ker : w ∈ LinearMap.ker (Qmat p).mulVecLin := hQpw
    obtain ⟨μ, hμ⟩ := Submodule.mem_span_singleton.mp (hker_eq ▸ hw_mem_ker)
    have hμ_ne : μ ≠ 0 := fun h0 => hw_ne (by simpa [h0] using hμ.symm)
    have hkill_R (α₀ α₁ : ℝ) (hk : (M' ^ 2 - α₁ • M' + α₀ • (1 : Mat)) *ᵥ v = 0) : False := by
      have hM_conj : M_s * R = R * M' := by
        dsimp only [M']; rw [← hRMR, ← Matrix.mul_assoc, ← Matrix.mul_assoc,
          Matrix.mul_nonsing_inv R (isUnit_iff_ne_zero.mpr hRdet), Matrix.one_mul]
      have hM2_conj : M_s ^ 2 * R = R * M' ^ 2 := by
        rw [sq, sq, Matrix.mul_assoc, hM_conj, ← Matrix.mul_assoc, hM_conj, Matrix.mul_assoc]
      have hkill_w : (M_s ^ 2 - α₁ • M_s + α₀ • (1 : Mat)) *ᵥ w = 0 := by
        dsimp [w]
        rw [Matrix.add_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
          Matrix.one_mulVec, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, hM2_conj, hM_conj,
          ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec]
        calc R *ᵥ (M' ^ 2 *ᵥ v) - α₁ • (R *ᵥ (M' *ᵥ v)) + α₀ • (R *ᵥ v)
            = R *ᵥ ((M' ^ 2 - α₁ • M' + α₀ • (1 : Mat)) *ᵥ v) := by
              simp only [Matrix.add_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec,
                Matrix.mulVec_add, Matrix.mulVec_sub, Matrix.mulVec_smul]
          _ = 0 := by rw [hk, Matrix.mulVec_zero]
      rw [← hμ, Matrix.mulVec_smul] at hkill_w
      have hkill_k : (M_s ^ 2 - α₁ • M_s + α₀ • (1 : Mat)) *ᵥ k_p = 0 :=
        (smul_eq_zero.mp hkill_w).resolve_left hμ_ne
      have hlin0 : ∑ i : Fin 3, (![α₀, -α₁, 1] : Fin 3 → ℝ) i •
          (![k_p, (P + s • Y) *ᵥ k_p, ((P + s • Y) ^ 2) *ᵥ k_p] : Fin 3 → Vec) i = 0 := by
        ext j
        have hj := congrFun hkill_k j
        simp only [M_s, Matrix.add_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec,
          Pi.add_apply, Pi.sub_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at hj
        simp only [Fin.sum_univ_three, Matrix.add_mulVec, Matrix.smul_mulVec,
          Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul,
          Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
          Matrix.tail_cons]
        linarith
      have hdep := (Fintype.linearIndependent_iff.mp hli_k) ![α₀, -α₁, 1] hlin0 2
      norm_num at hdep
    rcases hplane with h12 | h34
    · exact hkill_R (m₂.re ^ 2 + m₂.im ^ 2) (2 * m₂.re)
        ((spectralBlocks_plane_quad_kill m₁.re m₁.im m₂.re m₂.im v).1 h12)
    · exact hkill_R (m₁.re ^ 2 + m₁.im ^ 2) (2 * m₁.re)
        ((spectralBlocks_plane_quad_kill m₁.re m₁.im m₂.re m₂.im v).2 h34)
  have hc12 : (cross12 A').det ≠ 0 := fun h0 => by
    obtain ⟨v, r, s', t, hv, hv0, hv1, hne_rst, hker⟩ :=
      (cross12_det_eq_zero_iff_pencil_spectral_kernel m₁.re m₁.im m₂.re m₂.im hm₁ hm₂ A').mp h0
    exact hno_spectral_ker v hv (Or.inl ⟨hv0, hv1⟩) r s' t hne_rst hker
  have hc21 : (cross21 A').det ≠ 0 := fun h0 => by
    obtain ⟨v, r, s', t, hv, hv2, hv3, hne_rst, hker⟩ :=
      (cross21_det_eq_zero_iff_pencil_spectral_kernel m₁.re m₁.im m₂.re m₂.im hm₁ hm₂ A').mp h0
    exact hno_spectral_ker v hv (Or.inr ⟨hv2, hv3⟩) r s' t hne_rst hker
  obtain ⟨hneg12, hneg21⟩ := finite_rank3_cross_det_neg m₁.re m₁.im m₂.re m₂.im hm₁ hm₂ A' hfin' hc12 hc21
  exact ⟨by simpa [betaVal] using hneg12, by simpa [deltaVal] using hneg21⟩

/-- **Unconditional R63 Lemma 6.1**: eliminates the `hcross_neg` hypothesis from
`nonpositive_pfaffians_impossible_at_rank3_double_zero`. -/
public theorem nonpositive_pfaffians_impossible_at_rank3_double_zero_unconditional (P Y : Mat)
    (hdet : ∀ x y z : ℝ, 0 ≤ (x • (1 : Mat) + y • P + z • Y).det)
    (hfin : HasFiniteRank3SingularLocus P Y)
    (hchar : HasDoubleZeroCharpoly P)
    (hQ : ∀ (s : ℝ) (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ),
      s ≠ 0 → 0 < m₁.im → 0 < m₂.im → m₁ ≠ m₂ → f₁ ≠ 0 → f₂ ≠ 0 →
      cMat (P + s • Y) *ᵥ f₁ = m₁ • f₁ → cMat (P + s • Y) *ᵥ f₂ = m₂ • f₂ →
      (cross12 ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂)).det ≠ 0 →
      (cross21 ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂)).det ≠ 0 →
      ∀ X' Y' Z' T' : ℝ,
        pfaffian (skewForm (quadricOmega X' Y' Z' T')
          ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y * realBasisOfEigenpairs f₁ f₂)) ≤ 0) :
    False :=
  nonpositive_pfaffians_impossible_at_rank3_double_zero P Y hdet hfin hchar
    (exists_finite_cross_neg_along_perturbation P Y hfin) hQ

/-! ### Part 3: R63 §7.1 — Semidefinite Indefinite Pfaffian → Persistent Rank-≤-1 Net -/

private def bQ' (A D : Mat) (x y : Vec) : ℝ :=
  (pfaffianBilinear (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) A)
     (skewForm (quadricOmega (y 0) (y 1) (y 2) (y 3)) D) +
   pfaffianBilinear (skewForm (quadricOmega (y 0) (y 1) (y 2) (y 3)) A)
     (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) D)) / 2

private theorem bQ'_lin (A D : Mat) (t : ℝ) (x y z : Vec) :
    bQ' A D (t • x + y) z = t * bQ' A D x z + bQ' A D y z := by
  have hsk (B : Mat) :
      skewForm (quadricOmega ((t • x + y) 0) ((t • x + y) 1) ((t • x + y) 2) ((t • x + y) 3)) B =
        t • skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) B +
          skewForm (quadricOmega (y 0) (y 1) (y 2) (y 3)) B := by
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [skewForm, quadricOmega, Matrix.mul_apply, Matrix.vecMul, dotProduct,
        Fin.sum_univ_four] <;> ring
  simp only [bQ', hsk A, hsk D, pfaffianBilinear, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring

private theorem bQ'_diag_self (A : Mat) (x : Vec) :
    bQ' A A x x = pfaffian (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) A) := by
  simp [bQ', pfaffianBilinear, pfaffian]; ring

private theorem bQ'_diag_cross (A D : Mat) (x : Vec) :
    bQ' A D x x = pfaffianBilinear (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) A)
      (skewForm (quadricOmega (x 0) (x 1) (x 2) (x 3)) D) := by
  simp [bQ']

private theorem skewForm_linearComb' (Ω M A D : Mat) (hΩM : Ω * M = M.transpose * Ω)
    (r s x y : ℝ) :
    skewForm Ω (r • (1 : Mat) + s • M + x • A + y • D) =
      x • skewForm Ω A + y • skewForm Ω D := by
  ext i j
  have hMij := congrFun (congrFun hΩM i) j
  simp only [skewForm, Matrix.mul_add, Matrix.mul_smul, Matrix.transpose_add,
    Matrix.transpose_smul, Matrix.add_mul, Matrix.smul_mul, Matrix.transpose_one,
    Matrix.mul_one, Matrix.one_mul, Matrix.add_apply, Matrix.sub_apply,
    Matrix.smul_apply, smul_eq_mul]
  linear_combination s * hMij

/-- **R63 §7.1 (pointwise proportionality under finite rank-3 zeros)**:
at a simple `M = spectralBlocks a b c d`, if `A + s • D` has finite rank-3 singular locus
for `|s| < ε`, `(cross12 A).det ≠ 0`, `(cross21 A).det ≠ 0`, `Q_A` takes a positive value,
and `¬ HasRankLe (![1, M, A, D]) 8`, then the Pfaffian net at `M` has rank ≤ 1. -/
public theorem semidefinite_indefinite_pfaffian_imp_net_rank_le_one
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat) (hc12 : (cross12 A).det ≠ 0) (hc21 : (cross21 A).det ≠ 0)
    (ε₀ : ℝ) (hε₀ : 0 < ε₀)
    (hfin_s : ∀ s : ℝ, |s| < ε₀ → HasFiniteRank3SingularLocus (spectralBlocks a b c d) (A + s • D))
    (X₁ Y₁ Z₁ T₁ : ℝ)
    (hpos : 0 < pfaffian (skewForm (quadricOmega X₁ Y₁ Z₁ T₁) A))
    (hnot8 : ¬ HasRankLe (fun i : Fin 4 => ![1, spectralBlocks a b c d, A, D] i) 8) :
    PersistentPfaffianNet.PfaffianNetRankLeOneAt
      (Submodule.span ℝ (Set.range (fun i : Fin 4 => ![1, spectralBlocks a b c d, A, D] i)))
      (spectralBlocks a b c d) := by
  let M := spectralBlocks a b c d
  have hc12_ev : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), (cross12 (A + s • D)).det ≠ 0 :=
    (isOpen_ne_fun (by simp only [cross12, Matrix.det_fin_two]; fun_prop) continuous_const).mem_nhds
      (by simpa using hc12)
  have hc21_ev : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), (cross21 (A + s • D)).det ≠ 0 :=
    (isOpen_ne_fun (by simp only [cross21, Matrix.det_fin_two]; fun_prop) continuous_const).mem_nhds
      (by simpa using hc21)
  have hpos_ev : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ),
      0 < pfaffian (skewForm (quadricOmega X₁ Y₁ Z₁ T₁) (A + s • D)) :=
    (isOpen_lt continuous_const (by
      simp only [pfaffian, skewForm, Matrix.sub_apply, Matrix.mul_apply, Matrix.transpose_apply,
        Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_four]; fun_prop)).mem_nhds
      (by simpa using hpos)
  obtain ⟨ε₁, hε₁, hball⟩ := Metric.eventually_nhds_iff.mp (hc12_ev.and (hc21_ev.and hpos_ev))
  let ε := min ε₀ ε₁
  have hε : 0 < ε := lt_min hε₀ hε₁
  have hprop_s (s : ℝ) (hs : |s| < ε) :
      ∃ c_s : ℝ, ∀ v : Vec,
        pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) (A + s • D))
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) =
        c_s * pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) (A + s • D)) := by
    have hs0 : |s| < ε₀ := lt_of_lt_of_le hs (min_le_left _ _)
    have hs1 : |s| < ε₁ := lt_of_lt_of_le hs (min_le_right _ _)
    obtain ⟨hc12_s, hc21_s, hpos_s⟩ := hball (y := s) (by simpa [Real.dist_eq] using hs1)
    have hfin_cur := hfin_s s hs0
    have hneg_s : pfaffian (skewForm (quadricOmega 1 0 0 0) (A + s • D)) < 0 := by
      rw [pfaffianQuadric_block_form]; simp
      exact (finite_rank3_cross_det_neg a b c d hb hd _ hfin_cur hc12_s hc21_s).1
    have hvan (v : Vec) (h0 : bQ' (A + s • D) (A + s • D) v v = 0) :
        bQ' (A + s • D) D v v = 0 := by
      by_contra hB
      have hpf0 : pfaffian4 (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) (A + s • D)) = 0 := by
        rw [bQ'_diag_self] at h0; exact h0
      have hB' : pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) (A + s • D))
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) ≠ 0 := by
        rwa [bQ'_diag_cross] at hB
      have hr8 := finite_rank3_triple_transfer_hasRankLe_eight_canonical
        a b c d hb hd hne (A + s • D) D hfin_cur hc12_s hc21_s (v 0) (v 1) (v 2) (v 3) hpf0 hB'
      apply hnot8
      let R : Mat := !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, -s; 0, 0, 0, 1]
      convert hasRankLe_slice_map R hr8 using 1
      ext k i j; fin_cases k <;> simp [Fin.sum_univ_four, R]
    obtain ⟨c_s, hc_s⟩ := quadForm_proportional_of_indefinite_zero_vanish
      (bQ' (A + s • D) (A + s • D)) (bQ' (A + s • D) D)
      (fun x y => by simp [bQ']; ring) (fun x y => by simp [bQ']; ring)
      (bQ'_lin _ _) (bQ'_lin _ _) ![1, 0, 0, 0] ![X₁, Y₁, Z₁, T₁]
      (by rw [bQ'_diag_self]; simpa using hneg_s)
      (by rw [bQ'_diag_self]; simpa using hpos_s) hvan
    exact ⟨c_s, fun v => by have := hc_s v; rwa [bQ'_diag_cross, bQ'_diag_self] at this⟩
  obtain ⟨c₀, hc₀⟩ := hprop_s 0 (by simpa using hε)
  have hc₀' (v : Vec) :
      pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
        (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) =
      c₀ * pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A) := by simpa using hc₀ v
  have hshift (s : ℝ) (hs : |s| < ε) :
      ∃ c_s : ℝ, ∀ v : Vec,
        pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) +
        s * pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) =
        c_s * (pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A) +
          2 * s * pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
            (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) +
          s ^ 2 * pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D)) := by
    obtain ⟨c_s, hc_s⟩ := hprop_s s hs
    refine ⟨c_s, fun v => ?_⟩
    have hv := hc_s v
    have hsk : skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) (A + s • D) =
        skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A +
          s • skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D := by
      simp [skewForm, Matrix.mul_add, Matrix.add_mul]; module
    rw [hsk] at hv
    have hlhs : pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A +
          s • skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D)
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) =
        pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) +
        s * pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) := by
      simp [pfaffianBilinear, pfaffian]; ring
    have hrhs : pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A +
          s • skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) =
        pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A) +
        2 * s * pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
          (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) +
        s ^ 2 * pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D) := by
      simp [pfaffianBilinear, pfaffian]; ring
    rw [hlhs, hrhs] at hv; exact hv
  obtain ⟨d₀, hd₀⟩ := quadForm_shift_proportional_imp_QD_proportional
    (fun v : Vec => pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A))
    (fun v : Vec => pfaffianBilinear (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) A)
      (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D))
    (fun v : Vec => pfaffian (skewForm (quadricOmega (v 0) (v 1) (v 2) (v 3)) D))
    ⟨![X₁, Y₁, Z₁, T₁], by simpa using hpos.ne'⟩ c₀ hc₀' ε hε hshift
  intro Ω₁ Ω₂ hΩ₁ hM₁ hΩ₂ hM₂ X₁' Y₁' X₂' Y₂' hX₁ hY₁ hX₂ hY₂
  have hmem (X : Mat) (hX : X ∈ Submodule.span ℝ (Set.range (fun i : Fin 4 => ![1, M, A, D] i))) :
      ∃ r s x y : ℝ, X = r • (1 : Mat) + s • M + x • A + y • D := by
    rw [Submodule.mem_span_range_iff_exists_fun] at hX
    obtain ⟨f, rfl⟩ := hX; exact ⟨f 0, f 1, f 2, f 3, by simp [Fin.sum_univ_four]⟩
  obtain ⟨r₁, s₁, x₁, y₁, rfl⟩ := hmem X₁' hX₁
  obtain ⟨r₂, s₂, x₂, y₂, rfl⟩ := hmem Y₁' hY₁
  obtain ⟨r₃, s₃, x₃, y₃, rfl⟩ := hmem X₂' hX₂
  obtain ⟨r₄, s₄, x₄, y₄, rfl⟩ := hmem Y₂' hY₂
  have hfact (Ω : Mat) (hΩ : Ω.IsSymm) (hΩM : Ω * M = M.transpose * Ω)
      (r s x y r' s' x' y' : ℝ) :
      pfaffianBilin (Ω * (r • 1 + s • M + x • A + y • D) - (r • 1 + s • M + x • A + y • D).transpose * Ω)
        (Ω * (r' • 1 + s' • M + x' • A + y' • D) - (r' • 1 + s' • M + x' • A + y' • D).transpose * Ω) =
      2 * (x * x' + c₀ * (x * y' + y * x') + d₀ * (y * y')) * pfaffian (skewForm Ω A) := by
    change pfaffianBilin (skewForm Ω _) (skewForm Ω _) = _
    rw [skewForm_linearComb' Ω M A D hΩM, skewForm_linearComb' Ω M A D hΩM]
    have hΩq : Ω = quadricOmega (Ω 0 0) (Ω 0 1) (Ω 2 2) (Ω 2 3) :=
      spectral_symmetrizer_eq_quadricOmega a b c d hb hd hne Ω hΩ hΩM
    have hbil : pfaffianBilin (x • skewForm Ω A + y • skewForm Ω D)
        (x' • skewForm Ω A + y' • skewForm Ω D) =
        2 * (x * x' * pfaffian (skewForm Ω A) +
          (x * y' + y * x') * pfaffianBilinear (skewForm Ω A) (skewForm Ω D) +
          y * y' * pfaffian (skewForm Ω D)) := by
      simp [pfaffianBilin, pfaffianBilinear, pfaffian]; ring
    have hc0 := hc₀' ![Ω 0 0, Ω 0 1, Ω 2 2, Ω 2 3]
    have hd0 := hd₀ ![Ω 0 0, Ω 0 1, Ω 2 2, Ω 2 3]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons] at hc0 hd0
    rw [hbil, hΩq, hc0, hd0]; ring
  unfold pfaffianMinorEq
  rw [hfact Ω₁ hΩ₁ hM₁, hfact Ω₂ hΩ₂ hM₂, hfact Ω₁ hΩ₁ hM₁, hfact Ω₂ hΩ₂ hM₂]; ring

/-! ### Part 4: Openness Helpers (Simple `0R+2C`, Cross Nonvanishing, Hankel Continuity) -/

private def wedgeMat' (P : Mat) (a b : Fin 4) : Mat :=
  fun i j => P a i * P b j - P b i * P a j

private theorem pfaffian_congruence_aux (P S : Mat) (hS : S.transpose = -S) :
    pfaffian (P.transpose * S * P) = P.det * pfaffian S := by
  have hs (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
  have hd (i : Fin 4) : S i i = 0 := by linarith [hs i i]
  have hdec : P.transpose * S * P =
      S 0 1 • wedgeMat' P 0 1 + S 0 2 • wedgeMat' P 0 2 + S 0 3 • wedgeMat' P 0 3 +
      S 1 2 • wedgeMat' P 1 2 + S 1 3 • wedgeMat' P 1 3 + S 2 3 • wedgeMat' P 2 3 := by
    ext i j
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_four,
      Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, wedgeMat',
      hd 0, hd 1, hd 2, hd 3, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3]; ring
  have hsum6 (c0 c1 c2 c3 c4 c5 : ℝ) (W0 W1 W2 W3 W4 W5 : Mat) :
      pfaffian (c0 • W0 + c1 • W1 + c2 • W2 + c3 • W3 + c4 • W4 + c5 • W5) =
        c0^2 * pfaffian W0 + c1^2 * pfaffian W1 + c2^2 * pfaffian W2 +
        c3^2 * pfaffian W3 + c4^2 * pfaffian W4 + c5^2 * pfaffian W5 +
        2 * (c0 * c1 * pfaffianBilinear W0 W1 + c0 * c2 * pfaffianBilinear W0 W2 +
             c0 * c3 * pfaffianBilinear W0 W3 + c0 * c4 * pfaffianBilinear W0 W4 +
             c0 * c5 * pfaffianBilinear W0 W5 + c1 * c2 * pfaffianBilinear W1 W2 +
             c1 * c3 * pfaffianBilinear W1 W3 + c1 * c4 * pfaffianBilinear W1 W4 +
             c1 * c5 * pfaffianBilinear W1 W5 + c2 * c3 * pfaffianBilinear W2 W3 +
             c2 * c4 * pfaffianBilinear W2 W4 + c2 * c5 * pfaffianBilinear W2 W5 +
             c3 * c4 * pfaffianBilinear W3 W4 + c3 * c5 * pfaffianBilinear W3 W5 +
             c4 * c5 * pfaffianBilinear W4 W5) := by
    simp only [pfaffian, pfaffianBilinear, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; ring
  have hw0 (a b : Fin 4) : pfaffian (wedgeMat' P a b) = 0 := by simp [pfaffian, wedgeMat']; ring
  have hbz (a b c d : Fin 4) (h : a = c ∨ a = d ∨ b = c ∨ b = d) :
      pfaffianBilinear (wedgeMat' P a b) (wedgeMat' P c d) = 0 := by
    rcases h with rfl | rfl | rfl | rfl <;> simp [pfaffianBilinear, wedgeMat'] <;> ring
  have hb05 : 2 * pfaffianBilinear (wedgeMat' P 0 1) (wedgeMat' P 2 3) = P.det := by
    rw [Matrix.det_succ_row_zero]
    simp [pfaffianBilinear, wedgeMat', Fin.sum_univ_succ, Matrix.det_fin_three,
      Matrix.submatrix_apply, Fin.succAbove]; ring
  have hb14 : 2 * pfaffianBilinear (wedgeMat' P 0 2) (wedgeMat' P 1 3) = -P.det := by
    rw [Matrix.det_succ_row_zero]
    simp [pfaffianBilinear, wedgeMat', Fin.sum_univ_succ, Matrix.det_fin_three,
      Matrix.submatrix_apply, Fin.succAbove]; ring
  have hb23 : 2 * pfaffianBilinear (wedgeMat' P 0 3) (wedgeMat' P 1 2) = P.det := by
    rw [Matrix.det_succ_row_zero]
    simp [pfaffianBilinear, wedgeMat', Fin.sum_univ_succ, Matrix.det_fin_three,
      Matrix.submatrix_apply, Fin.succAbove]; ring
  rw [hdec, hsum6]
  simp only [hw0, hbz 0 1 0 2 (by decide), hbz 0 1 0 3 (by decide), hbz 0 1 1 2 (by decide),
    hbz 0 1 1 3 (by decide), hbz 0 2 0 3 (by decide), hbz 0 2 1 2 (by decide),
    hbz 0 2 2 3 (by decide), hbz 0 3 1 3 (by decide), hbz 0 3 2 3 (by decide),
    hbz 1 2 1 3 (by decide), hbz 1 2 2 3 (by decide), hbz 1 3 2 3 (by decide)]
  unfold pfaffian
  linear_combination S 0 1 * S 2 3 * hb05 + S 0 2 * S 1 3 * hb14 + S 0 3 * S 1 2 * hb23

private theorem pfaffianBilin_congruence_aux (P S₁ S₂ : Mat)
    (h₁ : S₁.transpose = -S₁) (h₂ : S₂.transpose = -S₂) :
    pfaffianBilin (P.transpose * S₁ * P) (P.transpose * S₂ * P) = P.det * pfaffianBilin S₁ S₂ := by
  have hpol (A B : Mat) : pfaffianBilin A B = pfaffian (A + B) - pfaffian A - pfaffian B := by
    simp [pfaffianBilin, pfaffian]; ring
  have hadd : P.transpose * (S₁ + S₂) * P = P.transpose * S₁ * P + P.transpose * S₂ * P := by
    simp [Matrix.mul_add, Matrix.add_mul]
  have hsum : (S₁ + S₂).transpose = -(S₁ + S₂) := by simp [Matrix.transpose_add, h₁, h₂]; abel
  have h := pfaffian_congruence_aux P (S₁ + S₂) hsum
  rw [hadd] at h
  linear_combination hpol (P.transpose * S₁ * P) (P.transpose * S₂ * P) - P.det * hpol S₁ S₂ + h -
    pfaffian_congruence_aux P S₁ h₁ - pfaffian_congruence_aux P S₂ h₂

private def conjLin (P : Mat) : Mat →ₗ[ℝ] Mat where
  toFun X := P⁻¹ * X * P
  map_add' X Y := by simp [Matrix.mul_add, Matrix.add_mul]
  map_smul' r X := by simp

private theorem persistentNetAt_conj {V : Submodule ℝ Mat} {M P : Mat} (hP : P.det ≠ 0)
    (hnet : PersistentPfaffianNet.PfaffianNetRankLeOneAt (V.map (conjLin P)) (P⁻¹ * M * P)) :
    PersistentPfaffianNet.PfaffianNetRankLeOneAt V M := by
  intro Ω₁ Ω₂ hΩ₁ hM₁ hΩ₂ hM₂ X₁ Y₁ X₂ Y₂ hX₁ hY₁ hX₂ hY₂
  have hPinv : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
  have hΩ_tr (Ω : Mat) (hΩ : Ω.IsSymm) (hM : Ω * M = M.transpose * Ω) :
      (P.transpose * Ω * P).IsSymm ∧
      (P.transpose * Ω * P) * (P⁻¹ * M * P) = (P⁻¹ * M * P).transpose * (P.transpose * Ω * P) := by
    refine ⟨by change (P.transpose * Ω * P).transpose = _; simp [Matrix.transpose_mul, hΩ.eq, Matrix.mul_assoc], ?_⟩
    simp only [Matrix.transpose_mul, Matrix.mul_assoc]
    rw [← Matrix.mul_assoc P P⁻¹, hPinv, Matrix.one_mul, ← Matrix.mul_assoc Ω M, hM,
      Matrix.mul_assoc, ← Matrix.mul_assoc (P⁻¹)ᵀ Pᵀ, ← Matrix.transpose_mul, hPinv,
      Matrix.transpose_one, Matrix.one_mul]
  have hsk (Ω X : Mat) :
      (P.transpose * Ω * P) * (P⁻¹ * X * P) - (P⁻¹ * X * P).transpose * (P.transpose * Ω * P) =
        P.transpose * (Ω * X - X.transpose * Ω) * P := by
    simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.transpose_mul, Matrix.mul_assoc]
    congr 1
    · rw [← Matrix.mul_assoc P P⁻¹, hPinv, Matrix.one_mul]
    · rw [← Matrix.mul_assoc (P⁻¹)ᵀ Pᵀ, ← Matrix.transpose_mul, hPinv, Matrix.transpose_one, Matrix.one_mul]
  have h1 := hΩ_tr Ω₁ hΩ₁ hM₁; have h2 := hΩ_tr Ω₂ hΩ₂ hM₂
  have hbase := hnet _ _ h1.1 h1.2 h2.1 h2.2 _ _ _ _
    ⟨X₁, hX₁, rfl⟩ ⟨Y₁, hY₁, rfl⟩ ⟨X₂, hX₂, rfl⟩ ⟨Y₂, hY₂, rfl⟩
  unfold pfaffianMinorEq at hbase ⊢
  change pfaffianBilin ((P.transpose * Ω₁ * P) * (P⁻¹ * X₁ * P) - (P⁻¹ * X₁ * P).transpose * (P.transpose * Ω₁ * P))
      ((P.transpose * Ω₁ * P) * (P⁻¹ * Y₁ * P) - (P⁻¹ * Y₁ * P).transpose * (P.transpose * Ω₁ * P)) *
    pfaffianBilin ((P.transpose * Ω₂ * P) * (P⁻¹ * X₂ * P) - (P⁻¹ * X₂ * P).transpose * (P.transpose * Ω₂ * P))
      ((P.transpose * Ω₂ * P) * (P⁻¹ * Y₂ * P) - (P⁻¹ * Y₂ * P).transpose * (P.transpose * Ω₂ * P)) =
    pfaffianBilin ((P.transpose * Ω₁ * P) * (P⁻¹ * X₂ * P) - (P⁻¹ * X₂ * P).transpose * (P.transpose * Ω₁ * P))
      ((P.transpose * Ω₁ * P) * (P⁻¹ * Y₂ * P) - (P⁻¹ * Y₂ * P).transpose * (P.transpose * Ω₁ * P)) *
    pfaffianBilin ((P.transpose * Ω₂ * P) * (P⁻¹ * X₁ * P) - (P⁻¹ * X₁ * P).transpose * (P.transpose * Ω₂ * P))
      ((P.transpose * Ω₂ * P) * (P⁻¹ * Y₁ * P) - (P⁻¹ * Y₁ * P).transpose * (P.transpose * Ω₂ * P)) at hbase
  have hskew (Ω X : Mat) (hΩ : Ω.IsSymm) : (Ω * X - X.transpose * Ω).transpose = -(Ω * X - X.transpose * Ω) := by
    simp [Matrix.transpose_sub, Matrix.transpose_mul, hΩ.eq]
  have htr_bil (Ω X Y : Mat) (hΩ : Ω.IsSymm) :
      pfaffianBilin ((P.transpose * Ω * P) * (P⁻¹ * X * P) - (P⁻¹ * X * P).transpose * (P.transpose * Ω * P))
        ((P.transpose * Ω * P) * (P⁻¹ * Y * P) - (P⁻¹ * Y * P).transpose * (P.transpose * Ω * P)) =
      P.det * pfaffianBilin (Ω * X - X.transpose * Ω) (Ω * Y - Y.transpose * Ω) := by
    rw [hsk Ω X, hsk Ω Y]
    exact pfaffianBilin_congruence_aux P _ _ (hskew Ω X hΩ) (hskew Ω Y hΩ)
  have hbase' :
      (P.det * pfaffianBilin (Ω₁ * X₁ - X₁.transpose * Ω₁) (Ω₁ * Y₁ - Y₁.transpose * Ω₁)) *
      (P.det * pfaffianBilin (Ω₂ * X₂ - X₂.transpose * Ω₂) (Ω₂ * Y₂ - Y₂.transpose * Ω₂)) =
      (P.det * pfaffianBilin (Ω₁ * X₂ - X₂.transpose * Ω₁) (Ω₁ * Y₂ - Y₂.transpose * Ω₁)) *
      (P.det * pfaffianBilin (Ω₂ * X₁ - X₁.transpose * Ω₂) (Ω₂ * Y₁ - Y₁.transpose * Ω₂)) := by
    rw [← htr_bil Ω₁ X₁ Y₁ hΩ₁, ← htr_bil Ω₂ X₂ Y₂ hΩ₂, ← htr_bil Ω₁ X₂ Y₂ hΩ₁, ← htr_bil Ω₂ X₁ Y₁ hΩ₂]
    exact hbase
  have hmul : (P.det * P.det) *
      (pfaffianBilin (Ω₁ * X₁ - X₁.transpose * Ω₁) (Ω₁ * Y₁ - Y₁.transpose * Ω₁) *
       pfaffianBilin (Ω₂ * X₂ - X₂.transpose * Ω₂) (Ω₂ * Y₂ - Y₂.transpose * Ω₂)) =
      (P.det * P.det) *
      (pfaffianBilin (Ω₁ * X₂ - X₂.transpose * Ω₁) (Ω₁ * Y₂ - Y₂.transpose * Ω₁) *
       pfaffianBilin (Ω₂ * X₁ - X₁.transpose * Ω₂) (Ω₂ * Y₁ - Y₁.transpose * Ω₂)) := by
    calc _ = (P.det * pfaffianBilin (Ω₁ * X₁ - X₁.transpose * Ω₁) (Ω₁ * Y₁ - Y₁.transpose * Ω₁)) *
             (P.det * pfaffianBilin (Ω₂ * X₂ - X₂.transpose * Ω₂) (Ω₂ * Y₂ - Y₂.transpose * Ω₂)) := by ring
      _ = (P.det * pfaffianBilin (Ω₁ * X₂ - X₂.transpose * Ω₁) (Ω₁ * Y₂ - Y₂.transpose * Ω₁)) *
          (P.det * pfaffianBilin (Ω₂ * X₁ - X₁.transpose * Ω₂) (Ω₂ * Y₁ - Y₁.transpose * Ω₂)) := hbase'
      _ = _ := by ring
  exact mul_left_cancel₀ (mul_ne_zero hP hP) hmul

private theorem slice_equiv_inv_sum' (T T' : Tensor3 ℝ 4 4 4) (R : Mat) (hR : R.det ≠ 0)
    (hrel : ∀ k : Fin 4, T' k = ∑ j, R k j • T j) (k : Fin 4) :
    ∑ j, R⁻¹ k j • T' j = T k := by
  have hinv : R⁻¹ * R = 1 := Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR)
  simp_rw [hrel, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]
  have hrow (l : Fin 4) : ∑ j, (R⁻¹ k j * R j l) • T l = (R⁻¹ * R) k l • T l := by
    rw [← Finset.sum_smul, Matrix.mul_apply]
  simp [hrow, hinv, Matrix.one_apply]

private theorem persistentBox_of_slice_equiv (T T' : Tensor3 ℝ 4 4 4) (R : Mat) (hR : R.det ≠ 0)
    (hrel : ∀ k : Fin 4, T' k = ∑ j, R k j • T j)
    (hbox : PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T') :
    PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T := by
  obtain ⟨t₀', ε', hε', hnet'⟩ := hbox
  have hspan : Submodule.span ℝ (Set.range T') = Submodule.span ℝ (Set.range T) := by
    apply le_antisymm
    · refine Submodule.span_le.mpr ?_; rintro _ ⟨k, rfl⟩
      rw [hrel k]; exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)
    · refine Submodule.span_le.mpr ?_; rintro _ ⟨k, rfl⟩
      rw [← slice_equiv_inv_sum' T T' R hR hrel k]
      exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)
  let t₀ : Fin 4 → ℝ := t₀' ᵥ* R
  have hcont : Continuous (fun t : Fin 4 → ℝ => t ᵥ* R⁻¹) :=
    continuous_pi fun j => by simp only [Matrix.vecMul, dotProduct, Fin.sum_univ_four]; fun_prop
  have hmap0 : t₀ ᵥ* R⁻¹ = t₀' := by
    simp [t₀, Matrix.vecMul_vecMul, Matrix.mul_nonsing_inv R (isUnit_iff_ne_zero.mpr hR)]
  have hmem : Metric.ball t₀' ε' ∈ 𝓝 (t₀ ᵥ* R⁻¹) := by rw [hmap0]; exact Metric.ball_mem_nhds t₀' hε'
  obtain ⟨δ, hδ, hball⟩ := Metric.eventually_nhds_iff.mp ((hcont.tendsto t₀).eventually hmem)
  refine ⟨t₀, δ, hδ, fun t ht => ?_⟩
  have hdist : dist t t₀ < δ := by rw [dist_pi_lt_iff hδ]; intro i; simpa [Real.dist_eq] using ht i
  have hdist' : dist (t ᵥ* R⁻¹) t₀' < ε' := by simpa [Metric.mem_ball] using hball hdist
  have hcomb : ∑ k, t k • T k = ∑ k, (t ᵥ* R⁻¹) k • T' k := by
    simp_rw [hrel, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [← Finset.sum_smul]; congr 1
    have h1 : (t ᵥ* R⁻¹) ᵥ* R = t := by
      simp [Matrix.vecMul_vecMul, Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR)]
    exact (congrFun h1 j).symm
  rw [← hspan, hcomb]
  exact hnet' (t ᵥ* R⁻¹) (fun i => by simpa [Real.dist_eq] using (dist_pi_lt_iff hε').mp hdist' i)

private theorem charpoly_eval_real_aux (M : Mat) (r : ℝ) :
    M.charpoly.eval r = (r • (1 : Mat) - M).det := by
  rw [Matrix.eval_charpoly]; congr 1; ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h]

private theorem charpoly_eval_complex_aux (M : Matrix (Fin 4) (Fin 4) ℂ) (z : ℂ) :
    M.charpoly.eval z = (z • (1 : Matrix (Fin 4) (Fin 4) ℂ) - M).det := by
  rw [Matrix.eval_charpoly]; congr 1; ext i j; by_cases h : i = j <;> simp [Matrix.scalar_apply, h]

private theorem continuous_charpolyCoeffs' (k : Fin 4) :
    Continuous (fun M : Mat => charpolyCoeffs M k) := by
  have hev (r : ℝ) : Continuous (fun M : Mat => M.charpoly.eval r) := by
    simp_rw [charpoly_eval_real_aux]
    exact Continuous.matrix_det (continuous_pi fun i => continuous_pi fun j => by
      simp only [Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]; fun_prop)
  have hexp (M : Mat) (r : ℝ) :
      M.charpoly.eval r = r ^ 4 + charpolyCoeffs M 3 * r ^ 3 + charpolyCoeffs M 2 * r ^ 2 +
        charpolyCoeffs M 1 * r + charpolyCoeffs M 0 := by
    have hdeg : M.charpoly.natDegree = 4 := by simp
    have hlc : M.charpoly.coeff 4 = 1 := by have := (Matrix.charpoly_monic M).coeff_natDegree; rwa [hdeg] at this
    rw [Polynomial.eval_eq_sum_range' (n := 5) (by omega)]
    simp [Finset.sum_range_succ, charpolyCoeffs, hlc]; ring
  fin_cases k
  · change Continuous (fun M : Mat => charpolyCoeffs M 0)
    have h0 : (fun M : Mat => charpolyCoeffs M 0) = fun M => M.charpoly.eval 0 := by funext M; linarith [hexp M 0]
    rw [h0]; exact hev 0
  · change Continuous (fun M : Mat => charpolyCoeffs M 1)
    have h1 : (fun M : Mat => charpolyCoeffs M 1) = fun M =>
        (8 * (M.charpoly.eval 1 - M.charpoly.eval (-1)) - (M.charpoly.eval 2 - M.charpoly.eval (-2))) / 12 := by
      funext M; linarith [hexp M 1, hexp M (-1), hexp M 2, hexp M (-2)]
    rw [h1]; exact (((hev 1).sub (hev (-1))).const_mul 8 |>.sub ((hev 2).sub (hev (-2)))).div_const 12
  · change Continuous (fun M : Mat => charpolyCoeffs M 2)
    have h2 : (fun M : Mat => charpolyCoeffs M 2) = fun M =>
        (M.charpoly.eval 1 + M.charpoly.eval (-1)) / 2 - 1 - M.charpoly.eval 0 := by
      funext M; linarith [hexp M 0, hexp M 1, hexp M (-1)]
    rw [h2]; exact (((hev 1).add (hev (-1))).div_const 2 |>.sub continuous_const).sub (hev 0)
  · change Continuous (fun M : Mat => charpolyCoeffs M 3)
    have h3 : (fun M : Mat => charpolyCoeffs M 3) = fun M =>
        ((M.charpoly.eval 2 - M.charpoly.eval (-2)) - 2 * (M.charpoly.eval 1 - M.charpoly.eval (-1))) / 12 := by
      funext M; linarith [hexp M 1, hexp M (-1), hexp M 2, hexp M (-2)]
    rw [h3]; exact (((hev 2).sub (hev (-2))).sub (((hev 1).sub (hev (-1))).const_mul 2)).div_const 12

private theorem continuous_hankelNumerator' (c h : Fin 4 → ℝ) :
    Continuous (fun M : Mat => hankelNumerator M c h) := by
  have hseq : ∀ n : ℕ, Continuous (fun M : Mat => PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h n) := by
    intro n; induction n using Nat.strong_induction_on with
    | ind n ih =>
      by_cases hn : n < 4
      · rw [show (fun M : Mat => PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h n) = fun _ => h ⟨n, hn⟩ by
          funext M; rw [PersistentPfaffianNet.hankelSequence.eq_1, dite_eq_left_of_eq_true (eq_true hn)]]
        exact continuous_const
      · rw [show (fun M : Mat => PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h n) =
            fun M => -(charpolyCoeffs M 0 * PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h (n - 4 + 0) +
              charpolyCoeffs M 1 * PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h (n - 4 + 1) +
              charpolyCoeffs M 2 * PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h (n - 4 + 2) +
              charpolyCoeffs M 3 * PersistentPfaffianNet.hankelSequence (charpolyCoeffs M) h (n - 4 + 3)) by
          funext M; rw [PersistentPfaffianNet.hankelSequence.eq_1, dite_eq_right_of_eq_false (eq_false hn), Fin.sum_univ_four]; rfl]
        exact ((((continuous_charpolyCoeffs' 0).mul (ih (n - 4 + 0) (by omega))).add
          ((continuous_charpolyCoeffs' 1).mul (ih (n - 4 + 1) (by omega)))).add
          ((continuous_charpolyCoeffs' 2).mul (ih (n - 4 + 2) (by omega)))).add
          ((continuous_charpolyCoeffs' 3).mul (ih (n - 4 + 3) (by omega))) |>.neg
  have hH : Continuous (fun M : Mat => PersistentPfaffianNet.hankelMatrix (charpolyCoeffs M) h) :=
    continuous_pi fun i => continuous_pi fun j => hseq (i.val + j.val)
  have hK : Continuous (fun M : Mat => krylovMatrix M c) :=
    continuous_pi fun i => continuous_pi fun j => by
      change Continuous (fun M : Mat => ((M ^ j.val) *ᵥ c) i)
      fin_cases j <;> simp [pow_succ, Matrix.mulVec, dotProduct, Matrix.mul_apply, Fin.sum_univ_four] <;> fun_prop
  have hAdj : Continuous (fun A : Mat => A.adjugate) :=
    continuous_pi fun i => continuous_pi fun j => by
      simp_rw [Matrix.adjugate_apply]
      refine Continuous.matrix_det (continuous_pi fun r => continuous_pi fun s => ?_)
      by_cases h : r = j
      · subst h; simp only [Matrix.updateRow_self]; exact continuous_const
      · simp only [Matrix.updateRow_ne h]; exact (continuous_apply s).comp ((continuous_apply r).comp continuous_id)
  have hTr : Continuous (fun A : Mat => A.transpose) :=
    continuous_pi fun i => continuous_pi fun j => (continuous_apply i).comp ((continuous_apply j).comp continuous_id)
  exact ((hTr.comp (hAdj.comp hK)).mul hH).mul (hAdj.comp hK)

private theorem no_real_eig_eventually (M₁ : Mat) (hno : ∀ r : ℝ, (r • (1 : Mat) - M₁).det ≠ 0) :
    ∀ᶠ M : Mat in 𝓝 M₁, ∀ r : ℝ, (r • (1 : Mat) - M).det ≠ 0 := by
  have hev : ∀ᶠ M : Mat in 𝓝 M₁, ∀ u ∈ Metric.sphere (0 : Fin 2 → ℝ) 1,
      (u 0 • (1 : Mat) + u 1 • M).det ≠ 0 := by
    apply (isCompact_sphere (0 : Fin 2 → ℝ) 1).eventually_forall_of_forall_eventually
    intro u hu
    have hdet : (u 0 • (1 : Mat) + u 1 • M₁).det ≠ 0 := by
      by_cases hu1 : u 1 = 0
      · have hu0 : u 0 ≠ 0 := fun h0 => by
          have : u = 0 := by ext i; fin_cases i <;> assumption
          simp [this] at hu
        rw [hu1, zero_smul, add_zero, Matrix.det_smul, Matrix.det_one, mul_one]; exact pow_ne_zero _ hu0
      · have hrew : u 0 • (1 : Mat) + u 1 • M₁ = (-u 1) • (((-u 0 / u 1) • (1 : Mat)) - M₁) := by
          ext i j; simp; field_simp [hu1]; ring
        rw [hrew, Matrix.det_smul]
        exact mul_ne_zero (pow_ne_zero _ (neg_ne_zero.mpr hu1)) (hno _)
    exact (isOpen_ne_fun (Continuous.matrix_det (continuous_pi fun i => continuous_pi fun j => by
      simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]; fun_prop)) continuous_const).mem_nhds hdet
  filter_upwards [hev] with M hM r
  let c : Fin 2 → ℝ := ![r, -1]
  have hc : c ≠ 0 := fun h0 => by have := congrFun h0 1; norm_num [c] at this
  let u : Fin 2 → ℝ := ‖c‖⁻¹ • c
  have hu : u ∈ Metric.sphere (0 : Fin 2 → ℝ) 1 := by simp [u, norm_smul, norm_ne_zero_iff.mpr hc]
  have hsc : r • (1 : Mat) - M = ‖c‖ • (u 0 • (1 : Mat) + u 1 • M) := by
    have hn : ‖c‖ ≠ 0 := norm_ne_zero_iff.mpr hc
    ext i j; simp only [u, c, Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul,
      Pi.smul_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
    field_simp [hn]; ring
  rw [hsc, Matrix.det_smul]
  exact mul_ne_zero (pow_ne_zero _ (norm_ne_zero_iff.mpr hc)) (hM u hu)

private theorem eventually_nhds_mat_iff {P : Mat → Prop} {M₁ : Mat} :
    (∀ᶠ M : Mat in 𝓝 M₁, P M) ↔ ∃ δ > 0, ∀ M : Mat, (∀ i j, |M i j - M₁ i j| < δ) → P M := by
  have h : (∀ᶠ M : Fin 4 → Fin 4 → ℝ in 𝓝 (M₁ : Fin 4 → Fin 4 → ℝ), P (Matrix.of M)) ↔
      ∃ δ > 0, ∀ ⦃M : Fin 4 → Fin 4 → ℝ⦄, dist M (M₁ : Fin 4 → Fin 4 → ℝ) < δ → P (Matrix.of M) :=
    Metric.eventually_nhds_iff
  refine Iff.trans ?_ (h.trans ?_)
  · rfl
  · constructor
    · rintro ⟨δ, hδ, hball⟩
      exact ⟨δ, hδ, fun M hM => hball ((dist_pi_lt_iff hδ).mpr fun i =>
        (dist_pi_lt_iff hδ).mpr fun j => by simpa [Real.dist_eq] using hM i j)⟩
    · rintro ⟨δ, hδ, hball⟩
      exact ⟨δ, hδ, fun M hM => hball (Matrix.of M) fun i j => by
        simpa [Real.dist_eq] using (dist_pi_lt_iff hδ).mp ((dist_pi_lt_iff hδ).mp hM i) j⟩

private theorem spectralBlocks_charpoly_complex (a b c d : ℝ) :
    (cMat (spectralBlocks a b c d)).charpoly =
      (Polynomial.X - Polynomial.C (⟨a, b⟩ : ℂ)) * (Polynomial.X - Polynomial.C (star (⟨a, b⟩ : ℂ))) *
      (Polynomial.X - Polynomial.C (⟨c, d⟩ : ℂ)) * (Polynomial.X - Polynomial.C (star (⟨c, d⟩ : ℂ))) := by
  apply Polynomial.funext; intro z
  rw [charpoly_eval_complex_aux]
  rw [Matrix.det_succ_row_zero]
  simp [cMat, spectralBlocks, Matrix.one_apply, Fin.sum_univ_succ, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove]
  apply Complex.ext <;> simp <;> ring

private theorem conj_cMat_charpoly (M P : Mat) (hP : P.det ≠ 0) :
    (cMat (P⁻¹ * M * P)).charpoly = (cMat M).charpoly := by
  apply Polynomial.funext; intro z
  rw [charpoly_eval_complex_aux, charpoly_eval_complex_aux]
  have hPinv : cMat P⁻¹ * cMat P = 1 := by
    change (RingHom.mapMatrix Complex.ofRealHom P⁻¹) * (RingHom.mapMatrix Complex.ofRealHom P) = 1
    rw [← map_mul, Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hP), map_one]
  have hsub : z • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat (P⁻¹ * M * P) =
      cMat P⁻¹ * (z • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat M) * cMat P := by
    have hmul : cMat (P⁻¹ * M * P) = cMat P⁻¹ * cMat M * cMat P := by
      simp [cMat, Matrix.map_mul]
    rw [hmul, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one, hPinv]
  have hPc : (cMat P).det ≠ 0 := by
    change (RingHom.mapMatrix Complex.ofRealHom P).det ≠ 0
    rw [← RingHom.map_det]; exact Complex.ofReal_ne_zero.mpr hP
  have hPcinv : (cMat P⁻¹).det * (cMat P).det = 1 := by rw [← Matrix.det_mul, hPinv, Matrix.det_one]
  rw [hsub, Matrix.det_mul, Matrix.det_mul]
  linear_combination (z • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat M).det * hPcinv

private theorem eig_norm_le_aux (M : Mat) (m : ℂ)
    (hroot : (cMat M).charpoly.eval m = 0) :
    ‖m‖ ≤ ∑ i : Fin 4, ∑ j : Fin 4, |M i j| := by
  rw [charpoly_eval_complex_aux] at hroot
  obtain ⟨w, hw_ne, hw_ker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hroot
  have hnw : 0 < ‖w‖ := norm_pos_iff.mpr hw_ne
  let v : Fin 4 → ℂ := ((‖w‖⁻¹ : ℝ) : ℂ) • w
  have hv : ‖v‖ = 1 := by
    simp [v, norm_smul, inv_mul_cancel₀ hnw.ne']
  have heig : cMat M *ᵥ v = m • v := by
    dsimp [v]; rw [Matrix.mulVec_smul, smul_comm]; congr 1
    exact (sub_eq_zero.mp (by simpa [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] using hw_ker)).symm
  rw [show ‖m‖ = ‖cMat M *ᵥ v‖ by rw [heig, norm_smul, hv, mul_one]]
  refine (pi_norm_le_iff_of_nonneg (Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => abs_nonneg _)).mpr fun i => ?_
  calc ‖(cMat M *ᵥ v) i‖ = ‖∑ j : Fin 4, (M i j : ℂ) * v j‖ := by simp [cMat, Matrix.mulVec, dotProduct]
    _ ≤ ∑ j : Fin 4, ‖(M i j : ℂ) * v j‖ := norm_sum_le _ _
    _ ≤ ∑ j : Fin 4, |M i j| := Finset.sum_le_sum fun j _ => by
      have hvj : ‖v j‖ ≤ 1 := by rw [← hv]; exact norm_le_pi_norm v j
      rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]; exact mul_le_of_le_one_right (abs_nonneg _) hvj
    _ ≤ ∑ i' : Fin 4, ∑ j : Fin 4, |M i' j| :=
      Finset.single_le_sum (f := fun i' => ∑ j : Fin 4, |M i' j|)
        (fun _ _ => Finset.sum_nonneg fun _ _ => abs_nonneg _) (Finset.mem_univ i)

private theorem real_charpoly_two_uhp_roots (M : Mat) (hno : ∀ r : ℝ, (r • (1 : Mat) - M).det ≠ 0) :
    ∃ m₁ m₂ : ℂ, 0 < m₁.im ∧ 0 < m₂.im ∧
      (cMat M).charpoly =
        (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
        (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by
  have hmap : (cMat M).charpoly = M.charpoly.map Complex.ofRealHom := by simp [cMat, Matrix.charpoly_map]
  have hmon : M.charpoly.Monic := Matrix.charpoly_monic M
  have hdeg : M.charpoly.natDegree = 4 := by simp
  have hno_r (r : ℝ) : M.charpoly.eval r ≠ 0 := by rw [charpoly_eval_real_aux]; exact hno r
  have hno_c (z : ℂ) (hz : (cMat M).charpoly.eval z = 0) : z.im ≠ 0 := fun him => by
    have hzr : z = Complex.ofRealHom z.re := Complex.ext rfl (by simpa using him)
    rw [hzr, hmap, Polynomial.eval_map_apply] at hz
    exact hno_r z.re (Complex.ofReal_eq_zero.mp hz)
  have hev_star (p : Polynomial ℝ) (z : ℂ) :
      (p.map Complex.ofRealHom).eval (star z) = star ((p.map Complex.ofRealHom).eval z) := by
    induction p using Polynomial.induction_on' with
    | add p q hp hq => simp only [Polynomial.map_add, Polynomial.eval_add, star_add, hp, hq]
    | monomial n a => simp [Polynomial.map_monomial]
  have hdeg_c : (cMat M).charpoly.degree ≠ 0 := by
    rw [hmap, Polynomial.degree_map_eq_of_injective Complex.ofReal_injective,
      Polynomial.degree_eq_natDegree hmon.ne_zero, hdeg]; decide
  obtain ⟨z₁, hz₁⟩ := IsAlgClosed.exists_root (cMat M).charpoly hdeg_c
  let m₁ : ℂ := if 0 < z₁.im then z₁ else star z₁
  have hm₁ : 0 < m₁.im := by
    dsimp [m₁]; split_ifs with h
    · exact h
    · simp; exact lt_of_le_of_ne (le_of_not_gt h) (hno_c z₁ hz₁)
  have hm₁_root : (cMat M).charpoly.eval m₁ = 0 := by
    dsimp [m₁]; split_ifs with h
    · exact hz₁
    · rw [hmap, ← Complex.star_def, hev_star, ← hmap, hz₁, star_zero]
  let q₁ : Polynomial ℝ :=
    Polynomial.X ^ 2 - Polynomial.C (2 * m₁.re) * Polynomial.X + Polynomial.C (Complex.normSq m₁)
  have hq₁_map : q₁.map Complex.ofRealHom =
      (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) := by
    apply Polynomial.funext; intro z
    have hsq : m₁ * star m₁ = (Complex.normSq m₁ : ℂ) := by rw [Complex.star_def, Complex.mul_conj]
    have hsum : m₁ + star m₁ = ((2 * m₁.re : ℝ) : ℂ) := Complex.ext (by simp; ring) (by simp)
    simp only [q₁, Polynomial.eval_map, Polynomial.eval₂_add, Polynomial.eval₂_sub,
      Polynomial.eval₂_mul, Polynomial.eval₂_X_pow, Polynomial.eval₂_C, Polynomial.eval₂_X,
      Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C,
      Complex.ofRealHom_eq_coe]
    linear_combination z * hsum - hsq
  have hq₁_deg : q₁.natDegree = 2 := by
    have := congrArg Polynomial.natDegree hq₁_map
    rw [Polynomial.natDegree_map_eq_of_injective Complex.ofReal_injective,
      Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero _) (Polynomial.X_sub_C_ne_zero _),
      Polynomial.natDegree_X_sub_C, Polynomial.natDegree_X_sub_C] at this; exact this
  have hq₁_mon : q₁.Monic := by
    rw [Polynomial.Monic, Polynomial.leadingCoeff, hq₁_deg]
    have h1 : (q₁.map Complex.ofRealHom).coeff 2 = 1 := by
      rw [hq₁_map]
      have hd2 : ((Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁))).natDegree = 2 := by
        rw [Polynomial.natDegree_mul (Polynomial.X_sub_C_ne_zero _) (Polynomial.X_sub_C_ne_zero _),
          Polynomial.natDegree_X_sub_C, Polynomial.natDegree_X_sub_C]
      rw [← hd2]; exact ((Polynomial.monic_X_sub_C m₁).mul (Polynomial.monic_X_sub_C (star m₁))).coeff_natDegree
    rw [Polynomial.coeff_map] at h1; exact Complex.ofReal_injective (by simpa using h1)
  have hq₁_dvd : q₁ ∣ M.charpoly := by
    have hdvd_c : q₁.map Complex.ofRealHom ∣ M.charpoly.map Complex.ofRealHom := by
      rw [hq₁_map]
      have h1 : (Polynomial.X - Polynomial.C m₁) ∣ M.charpoly.map Complex.ofRealHom :=
        Polynomial.dvd_iff_isRoot.mpr (by rwa [← hmap])
      have h2 : (Polynomial.X - Polynomial.C (star m₁)) ∣ M.charpoly.map Complex.ofRealHom :=
        Polynomial.dvd_iff_isRoot.mpr (by rw [Polynomial.IsRoot, hev_star, ← hmap, hm₁_root, star_zero])
      have hne_c : m₁ ≠ star m₁ := fun h => by have := congrArg Complex.im h; simp at this; linarith
      exact (Polynomial.isCoprime_X_sub_C_of_isUnit_sub
        (isUnit_iff_ne_zero.mpr (sub_ne_zero.mpr hne_c))).mul_dvd h1 h2
    have hmod_c : (M.charpoly %ₘ q₁).map Complex.ofRealHom = 0 := by
      rw [Polynomial.map_modByMonic _ hq₁_mon, Polynomial.modByMonic_eq_zero_iff_dvd (hq₁_mon.map _)]
      exact hdvd_c
    exact (Polynomial.modByMonic_eq_zero_iff_dvd hq₁_mon).mp
      (Polynomial.map_injective Complex.ofRealHom Complex.ofReal_injective (by simpa using hmod_c))
  obtain ⟨q₂, hq₂_eq⟩ := hq₁_dvd
  have hq₂_mon : q₂.Monic := hq₁_mon.of_mul_monic_left (hq₂_eq ▸ hmon)
  have hq₂_deg : q₂.natDegree = 2 := by
    have h := congrArg Polynomial.natDegree hq₂_eq
    rw [hdeg, Polynomial.natDegree_mul hq₁_mon.ne_zero hq₂_mon.ne_zero, hq₁_deg] at h; omega
  let b₂ := q₂.coeff 1; let c₂ := q₂.coeff 0
  have hq₂_form : q₂ = Polynomial.X ^ 2 + Polynomial.C b₂ * Polynomial.X + Polynomial.C c₂ := by
    apply Polynomial.funext; intro r; rw [Polynomial.eval_eq_sum_range' (n := 3) (by omega)]
    have hlc : q₂.coeff 2 = 1 := by rw [← hq₂_deg]; exact hq₂_mon.coeff_natDegree
    simp [Finset.sum_range_succ, b₂, c₂, hlc]; ring
  have hdisc : 0 < 4 * c₂ - b₂ ^ 2 := by
    by_contra hle
    let r := (-b₂ + Real.sqrt (b₂ ^ 2 - 4 * c₂)) / 2
    exact hno_r r (by rw [hq₂_eq, Polynomial.eval_mul, hq₂_form]; simp [r]
                      right; linear_combination (Real.sq_sqrt (by linarith : 0 ≤ b₂ ^ 2 - 4 * c₂)) / 4)
  let m₂ : ℂ := ⟨-b₂ / 2, Real.sqrt (4 * c₂ - b₂ ^ 2) / 2⟩
  refine ⟨m₁, m₂, hm₁, div_pos (Real.sqrt_pos.mpr hdisc) two_pos, ?_⟩
  rw [hmap, hq₂_eq, Polynomial.map_mul, hq₁_map]
  have hq₂_map : q₂.map Complex.ofRealHom =
      (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) := by
    apply Polynomial.funext; intro z
    have hsum : m₂ + star m₂ = ((-b₂ : ℝ) : ℂ) := Complex.ext (by simp [m₂]) (by simp)
    have hprod : m₂ * star m₂ = (c₂ : ℂ) := by
      rw [Complex.star_def, Complex.mul_conj]; apply Complex.ext
      · simp [m₂, Complex.normSq_apply]; linear_combination (Real.sq_sqrt hdisc.le) / 4
      · simp
    rw [hq₂_form]; simp only [Polynomial.eval_map, Polynomial.eval₂_add, Polynomial.eval₂_mul,
      Polynomial.eval₂_X_pow, Polynomial.eval₂_C, Polynomial.eval₂_X, Polynomial.eval_mul,
      Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C, Complex.ofRealHom_eq_coe]
    push_cast at hsum; linear_combination z * hsum - hprod
  rw [hq₂_map]; ring

/-- Simple `0R+2C` matrices with distinct UHP conjugate pairs form an open set. -/
private theorem simple_0R2C_eventually (M₁ : Mat) (a₁ b₁ c₁ d₁ : ℝ) (P₁ : Mat)
    (hb₁ : 0 < b₁) (hd₁ : 0 < d₁) (hne₁ : a₁ ≠ c₁ ∨ b₁ ≠ d₁)
    (hP₁ : P₁.det ≠ 0) (hconj₁ : P₁⁻¹ * M₁ * P₁ = spectralBlocks a₁ b₁ c₁ d₁) :
    ∀ᶠ M : Mat in 𝓝 M₁,
      ∃ (a b c d : ℝ) (P : Mat), 0 < b ∧ 0 < d ∧ (a ≠ c ∨ b ≠ d) ∧
        P.det ≠ 0 ∧ P⁻¹ * M * P = spectralBlocks a b c d := by
  have hno₁ : ∀ r : ℝ, (r • (1 : Mat) - M₁).det ≠ 0 := fun r => by
    have h1 : (r • (1 : Mat) - spectralBlocks a₁ b₁ c₁ d₁).det ≠ 0 := by
      have : r • (1 : Mat) - spectralBlocks a₁ b₁ c₁ d₁ = (-1 : ℝ) • (spectralBlocks a₁ b₁ c₁ d₁ - r • (1 : Mat)) := by
        ext i j; simp
      rw [this, Matrix.det_smul]; exact mul_ne_zero (by norm_num) (spectralBlocks_no_real_eig a₁ b₁ c₁ d₁ hb₁ hd₁ r)
    rw [← hconj₁] at h1
    have h2 : r • (1 : Mat) - P₁⁻¹ * M₁ * P₁ = P₁⁻¹ * (r • (1 : Mat) - M₁) * P₁ := by
      rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one,
        Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP₁)]
    rw [h2, Matrix.det_mul, Matrix.det_mul] at h1
    exact right_ne_zero_of_mul (left_ne_zero_of_mul h1)
  have hev_no := no_real_eig_eventually M₁ hno₁
  suffices hev_dist : ∀ᶠ M : Mat in 𝓝 M₁,
      ∃ m₁ m₂ : ℂ, 0 < m₁.im ∧ 0 < m₂.im ∧ m₁ ≠ m₂ ∧
        (cMat M).charpoly =
          (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
          (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) by
    filter_upwards [hev_dist] with M ⟨m₁, m₂, hm₁, hm₂, hne, hcp⟩
    obtain ⟨f₁, hf₁, hker₁⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr
      (by rw [← charpoly_eval_complex_aux (cMat M) m₁, hcp]; simp)
    obtain ⟨f₂, hf₂, hker₂⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr
      (by rw [← charpoly_eval_complex_aux (cMat M) m₂, hcp]; simp)
    have he₁ : cMat M *ᵥ f₁ = m₁ • f₁ :=
      (sub_eq_zero.mp (by simpa [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] using hker₁)).symm
    have he₂ : cMat M *ᵥ f₂ = m₂ • f₂ :=
      (sub_eq_zero.mp (by simpa [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec] using hker₂)).symm
    obtain ⟨hPdet, hPMP⟩ := realBasisOfEigenpairs_spec M m₁ m₂ f₁ f₂ hm₁ hm₂ hne hf₁ hf₂ he₁ he₂
    exact ⟨m₁.re, m₁.im, m₂.re, m₂.im, realBasisOfEigenpairs f₁ f₂, hm₁, hm₂,
      by by_contra! h; exact hne (Complex.ext h.1 h.2), hPdet, hPMP⟩
  obtain ⟨δ₀, hδ₀, hno_ball⟩ := eventually_nhds_mat_iff.mp hev_no
  by_contra hnot
  rw [eventually_nhds_mat_iff] at hnot; push Not at hnot
  have hseq (n : ℕ) : ∃ M : Mat, (∀ i j, |M i j - M₁ i j| < min δ₀ (1 / ((n : ℝ) + 1))) ∧
      ∀ m₁ m₂ : ℂ, 0 < m₁.im → 0 < m₂.im → m₁ ≠ m₂ →
        (cMat M).charpoly ≠
          (Polynomial.X - Polynomial.C m₁) * (Polynomial.X - Polynomial.C (star m₁)) *
          (Polynomial.X - Polynomial.C m₂) * (Polynomial.X - Polynomial.C (star m₂)) :=
    hnot _ (lt_min hδ₀ (by positivity))
  choose Mn hMn_dist hMn_not using hseq
  have hMn_rep (n : ℕ) : ∃ m : ℂ, 0 < m.im ∧
      (cMat (Mn n)).charpoly =
        (Polynomial.X - Polynomial.C m) * (Polynomial.X - Polynomial.C (star m)) *
        (Polynomial.X - Polynomial.C m) * (Polynomial.X - Polynomial.C (star m)) := by
    obtain ⟨m₁, m₂, hm₁, hm₂, hcp⟩ :=
      real_charpoly_two_uhp_roots (Mn n) (hno_ball (Mn n) fun i j => lt_of_lt_of_le (hMn_dist n i j) (min_le_left _ _))
    by_cases h : m₁ = m₂
    · exact ⟨m₁, hm₁, h ▸ hcp⟩
    · exact absurd hcp (hMn_not n m₁ m₂ hm₁ hm₂ h)
  choose mn hmn_im hmn_cp using hMn_rep
  have hMn_lim : Tendsto Mn atTop (𝓝 M₁) := by
    refine tendsto_pi_nhds.mpr fun i => tendsto_pi_nhds.mpr fun j => ?_
    rw [Metric.tendsto_atTop]; intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
    refine ⟨N, fun n hn => ?_⟩
    rw [Real.dist_eq]
    refine (lt_of_lt_of_le (hMn_dist n i j) (min_le_right _ _)).trans ?_
    rw [div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 1)]
    have hN' : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.mpr hn
    rw [div_lt_iff₀ hε] at hN; nlinarith
  let C : ℝ := ∑ i : Fin 4, ∑ j : Fin 4, (|M₁ i j| + δ₀)
  have hmn_bd (n : ℕ) : mn n ∈ Metric.closedBall (0 : ℂ) C := by
    simp only [Metric.mem_closedBall, dist_zero_right]
    refine (eig_norm_le_aux (Mn n) (mn n) (by rw [hmn_cp n]; simp)).trans ?_
    refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
    have hij : |Mn n i j - M₁ i j| < δ₀ := lt_of_lt_of_le (hMn_dist n i j) (min_le_left _ _)
    linarith [abs_sub_abs_le_abs_sub (Mn n i j) (M₁ i j)]
  obtain ⟨m₀, _, σ, hσ, hm₀_lim⟩ := (isCompact_closedBall (0 : ℂ) C).tendsto_subseq hmn_bd
  have hM_sub : Tendsto (fun n => cMat (Mn (σ n))) atTop (𝓝 (cMat M₁)) := by
    have hc : Continuous cMat := continuous_pi fun i => continuous_pi fun j =>
      Complex.continuous_ofReal.comp ((continuous_apply j).comp ((continuous_apply i).comp continuous_id))
    exact (hc.tendsto M₁).comp (hMn_lim.comp hσ.tendsto_atTop)
  have hcp_eq (z : ℂ) : (cMat M₁).charpoly.eval z =
      (z - m₀) * (z - star m₀) * (z - m₀) * (z - star m₀) := by
    have hL : Tendsto (fun n => (cMat (Mn (σ n))).charpoly.eval z) atTop (𝓝 ((cMat M₁).charpoly.eval z)) := by
      simp_rw [charpoly_eval_complex_aux]
      exact ((continuous_const.sub continuous_id).matrix_det.tendsto _).comp hM_sub
    have hms := (continuous_star.tendsto _).comp hm₀_lim
    have hR : Tendsto (fun n => (z - mn (σ n)) * (z - star (mn (σ n))) *
        (z - mn (σ n)) * (z - star (mn (σ n)))) atTop
        (𝓝 ((z - m₀) * (z - star m₀) * (z - m₀) * (z - star m₀))) :=
      (((tendsto_const_nhds.sub hm₀_lim).mul (tendsto_const_nhds.sub hms)).mul
        (tendsto_const_nhds.sub hm₀_lim)).mul (tendsto_const_nhds.sub hms)
    exact tendsto_nhds_unique (hL.congr fun n => by rw [hmn_cp (σ n)]; simp) hR
  have hcp₁ : (cMat M₁).charpoly =
      (Polynomial.X - Polynomial.C (⟨a₁, b₁⟩ : ℂ)) * (Polynomial.X - Polynomial.C (star (⟨a₁, b₁⟩ : ℂ))) *
      (Polynomial.X - Polynomial.C (⟨c₁, d₁⟩ : ℂ)) * (Polynomial.X - Polynomial.C (star (⟨c₁, d₁⟩ : ℂ))) := by
    rw [← conj_cMat_charpoly M₁ P₁ hP₁, hconj₁]; exact spectralBlocks_charpoly_complex a₁ b₁ c₁ d₁
  have hm₀_nn : 0 ≤ m₀.im := ge_of_tendsto ((Complex.continuous_im.tendsto _).comp hm₀_lim)
    (Eventually.of_forall fun n => (hmn_im (σ n)).le)
  have hroot_eq (z : ℂ) (hz_im : 0 < z.im) (hz : (cMat M₁).charpoly.eval z = 0) : z = m₀ := by
    rw [hcp_eq z] at hz
    have hne_s : z - star m₀ ≠ 0 := sub_ne_zero.mpr fun h => by
      have := congrArg Complex.im h; simp at this; linarith
    rcases mul_eq_zero.mp hz with h | h
    · rcases mul_eq_zero.mp h with h' | h'
      · rcases mul_eq_zero.mp h' with h1 | h1
        · exact sub_eq_zero.mp h1
        · exact absurd h1 hne_s
      · exact sub_eq_zero.mp h'
    · exact absurd h hne_s
  have hm1_eq : (⟨a₁, b₁⟩ : ℂ) = m₀ := hroot_eq ⟨a₁, b₁⟩ hb₁ (by rw [hcp₁]; simp)
  have hm2_eq : (⟨c₁, d₁⟩ : ℂ) = m₀ := hroot_eq ⟨c₁, d₁⟩ hd₁ (by rw [hcp₁]; simp)
  have heq : (⟨a₁, b₁⟩ : ℂ) = ⟨c₁, d₁⟩ := hm1_eq.trans hm2_eq.symm
  rcases hne₁ with h | h
  · exact h (congrArg Complex.re heq)
  · exact h (congrArg Complex.im heq)

/-- Nonvanishing of both spectral cross blocks `(cross12 (P⁻¹ * A₁ * P)).det ≠ 0` and
`(cross21 (P⁻¹ * A₁ * P)).det ≠ 0` is open in `M` around a good simple `0R+2C` matrix `M₁`. -/
private theorem cross_det_ne_zero_eventually (M₁ A₁ : Mat) (a₁ b₁ c₁ d₁ : ℝ) (P₁ : Mat)
    (hb₁ : 0 < b₁) (hd₁ : 0 < d₁) (hne₁ : a₁ ≠ c₁ ∨ b₁ ≠ d₁)
    (hP₁ : P₁.det ≠ 0) (hconj₁ : P₁⁻¹ * M₁ * P₁ = spectralBlocks a₁ b₁ c₁ d₁)
    (hc12 : (cross12 (P₁⁻¹ * A₁ * P₁)).det ≠ 0)
    (hc21 : (cross21 (P₁⁻¹ * A₁ * P₁)).det ≠ 0) :
    ∀ᶠ M : Mat in 𝓝 M₁,
      ∀ (a b c d : ℝ) (P : Mat), 0 < b → 0 < d → (a ≠ c ∨ b ≠ d) →
        P.det ≠ 0 → P⁻¹ * M * P = spectralBlocks a b c d →
        (cross12 (P⁻¹ * A₁ * P)).det ≠ 0 ∧ (cross21 (P⁻¹ * A₁ * P)).det ≠ 0 := by
  by_contra hnot
  rw [eventually_nhds_mat_iff] at hnot; push Not at hnot
  have hseq (n : ℕ) : ∃ (M : Mat) (μ : ℂ) (u : Vec),
      (∀ i j, |M i j - M₁ i j| < 1 / ((n : ℝ) + 1)) ∧ 0 < μ.im ∧ ‖u‖ = 1 ∧
      (cMat M).charpoly.eval μ = 0 ∧
      (M ^ 2 - (2 * μ.re) • M + (μ.re ^ 2 + μ.im ^ 2) • (1 : Mat)) *ᵥ u = 0 ∧
      (∀ w : Vec, (Matrix.of ![u, M *ᵥ u, A₁ *ᵥ u, w]).det = 0) := by
    obtain ⟨M, hdist, a, b, c, d, P, hb, hd, _, hP, hconj, hzero⟩ := hnot (1 / ((n : ℝ) + 1)) (by positivity)
    have hPinv : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
    have hM_conj : M * P = P * spectralBlocks a b c d := by
      rw [← hconj, ← Matrix.mul_assoc, ← Matrix.mul_assoc, hPinv, Matrix.one_mul]
    have hM2_conj : M ^ 2 * P = P * spectralBlocks a b c d ^ 2 := by
      rw [sq, sq, Matrix.mul_assoc, hM_conj, ← Matrix.mul_assoc, hM_conj, Matrix.mul_assoc]
    have hA_conj : A₁ * P = P * (P⁻¹ * A₁ * P) := by
      simp only [Matrix.mul_assoc, ← Matrix.mul_assoc P P⁻¹, hPinv, Matrix.one_mul]
    have hcpM : (cMat M).charpoly = (cMat (spectralBlocks a b c d)).charpoly := by
      rw [← hconj, conj_cMat_charpoly M P hP]
    have hfrom_v (μ : ℂ) (hμ_im : 0 < μ.im) (hμ_rt : (cMat M).charpoly.eval μ = 0)
        (v : Vec) (hv : v ≠ 0)
        (hkill : (spectralBlocks a b c d ^ 2 - (2 * μ.re) • spectralBlocks a b c d +
          (μ.re ^ 2 + μ.im ^ 2) • (1 : Mat)) *ᵥ v = 0)
        (α β : ℝ) (hAv : (P⁻¹ * A₁ * P - α • (1 : Mat) - β • spectralBlocks a b c d) *ᵥ v = 0) :
        ∃ u : Vec, ‖u‖ = 1 ∧
          (M ^ 2 - (2 * μ.re) • M + (μ.re ^ 2 + μ.im ^ 2) • (1 : Mat)) *ᵥ u = 0 ∧
          ∀ w : Vec, (Matrix.of ![u, M *ᵥ u, A₁ *ᵥ u, w]).det = 0 := by
      let u₀ := P *ᵥ v
      have hu₀_ne : u₀ ≠ 0 := fun h0 => hv (Matrix.mulVec_injective_of_det_ne_zero hP (by simpa [u₀] using h0))
      have hnu : 0 < ‖u₀‖ := norm_pos_iff.mpr hu₀_ne
      let u := ‖u₀‖⁻¹ • u₀
      have hkill_u₀ : (M ^ 2 - (2 * μ.re) • M + (μ.re ^ 2 + μ.im ^ 2) • (1 : Mat)) *ᵥ u₀ = 0 := by
        have hmat_comm : (M ^ 2 - (2 * μ.re) • M + (μ.re ^ 2 + μ.im ^ 2) • (1 : Mat)) * P =
            P * (spectralBlocks a b c d ^ 2 - (2 * μ.re) • spectralBlocks a b c d +
              (μ.re ^ 2 + μ.im ^ 2) • (1 : Mat)) := by
          simp only [Matrix.add_mul, Matrix.sub_mul, Matrix.mul_add, Matrix.mul_sub,
            Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, Matrix.mul_one, hM2_conj, hM_conj]
        dsimp [u₀]; rw [Matrix.mulVec_mulVec, hmat_comm, ← Matrix.mulVec_mulVec, hkill, Matrix.mulVec_zero]
      have hAu₀ : A₁ *ᵥ u₀ = α • u₀ + β • (M *ᵥ u₀) := by
        have h1 : (P⁻¹ * A₁ * P) *ᵥ v = α • v + β • (spectralBlocks a b c d *ᵥ v) := by
          rw [Matrix.sub_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec,
            Matrix.one_mulVec, sub_sub] at hAv; exact sub_eq_zero.mp hAv
        dsimp [u₀]
        rw [Matrix.mulVec_mulVec, hA_conj, ← Matrix.mulVec_mulVec, h1, Matrix.mulVec_add,
          Matrix.mulVec_smul, Matrix.mulVec_smul, Matrix.mulVec_mulVec, ← hM_conj, ← Matrix.mulVec_mulVec]
      refine ⟨u, by simp [u, norm_smul, inv_mul_cancel₀ hnu.ne'],
        by simp [u, Matrix.mulVec_smul, hkill_u₀], fun w => ?_⟩
      have hAu : A₁ *ᵥ u = α • u + β • (M *ᵥ u) := by
        dsimp [u]; rw [Matrix.mulVec_smul, Matrix.mulVec_smul, hAu₀, smul_add, smul_comm, smul_comm ‖u₀‖⁻¹ β]
      rw [← Matrix.det_transpose]; apply Matrix.exists_mulVec_eq_zero_iff.mp
      refine ⟨![α, β, -1, 0], fun h0 => by have := congrFun h0 2; norm_num at this, ?_⟩
      ext i; have hi := congrFun hAu i
      simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.transpose_apply,
        Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons, Pi.zero_apply]
      simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_four, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at hi
      linear_combination -hi
    by_cases h12 : (cross12 (P⁻¹ * A₁ * P)).det = 0
    · obtain ⟨v, α, β, hv, hv0, hv1, hker⟩ :=
        (cross12_det_eq_zero_iff_spectral_kernel a b c d hd.ne' _).mp h12
      obtain ⟨u, hun, hkill, hdet⟩ := hfrom_v ⟨c, d⟩ hd
        (by rw [hcpM, spectralBlocks_charpoly_complex]; simp) v hv
        ((spectralBlocks_plane_quad_kill a b c d v).1 ⟨hv0, hv1⟩) α β hker
      exact ⟨M, ⟨c, d⟩, u, hdist, hd, hun, by rw [hcpM, spectralBlocks_charpoly_complex]; simp, hkill, hdet⟩
    · have h21 : (cross21 (P⁻¹ * A₁ * P)).det = 0 := hzero h12
      obtain ⟨v, α, β, hv, hv2, hv3, hker⟩ :=
        (cross21_det_eq_zero_iff_spectral_kernel a b c d hb.ne' _).mp h21
      obtain ⟨u, hun, hkill, hdet⟩ := hfrom_v ⟨a, b⟩ hb
        (by rw [hcpM, spectralBlocks_charpoly_complex]; simp) v hv
        ((spectralBlocks_plane_quad_kill a b c d v).2 ⟨hv2, hv3⟩) α β hker
      exact ⟨M, ⟨a, b⟩, u, hdist, hb, hun, by rw [hcpM, spectralBlocks_charpoly_complex]; simp, hkill, hdet⟩
  choose Mn μn un hMn_dist hμn_im hun_norm hμn_rt hkill_n hdet_n using hseq
  have hMn_lim : Tendsto Mn atTop (𝓝 M₁) := by
    refine tendsto_pi_nhds.mpr fun i => tendsto_pi_nhds.mpr fun j => ?_
    rw [Metric.tendsto_atTop]; intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
    refine ⟨N, fun n hn => ?_⟩
    rw [Real.dist_eq]
    refine (hMn_dist n i j).trans ?_
    rw [div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 1)]
    have hN' : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.mpr hn
    rw [div_lt_iff₀ hε] at hN; nlinarith
  let C : ℝ := ∑ i : Fin 4, ∑ j : Fin 4, (|M₁ i j| + 1)
  let K : Set (ℂ × Vec) := Metric.closedBall (0 : ℂ) C ×ˢ Metric.sphere (0 : Vec) 1
  have hK_mem (n : ℕ) : (μn n, un n) ∈ K := by
    refine ⟨?_, by simp [hun_norm n]⟩
    simp only [Metric.mem_closedBall, dist_zero_right]
    refine (eig_norm_le_aux (Mn n) (μn n) (hμn_rt n)).trans ?_
    refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
    have hij : |Mn n i j - M₁ i j| < 1 :=
      (hMn_dist n i j).trans_le (div_le_one_of_le₀ (by linarith [Nat.cast_nonneg (α := ℝ) n]) (by positivity))
    linarith [abs_sub_abs_le_abs_sub (Mn n i j) (M₁ i j)]
  obtain ⟨⟨μ₀, u₀⟩, hlim_mem, σ, hσ, hpair_lim⟩ :=
    ((isCompact_closedBall (0 : ℂ) C).prod (isCompact_sphere (0 : Vec) 1)).tendsto_subseq hK_mem
  have hμ_lim : Tendsto (μn ∘ σ) atTop (𝓝 μ₀) := (continuous_fst.tendsto _).comp hpair_lim
  have hu_lim : Tendsto (un ∘ σ) atTop (𝓝 u₀) := (continuous_snd.tendsto _).comp hpair_lim
  have hM_sub : Tendsto (Mn ∘ σ) atTop (𝓝 M₁) := hMn_lim.comp hσ.tendsto_atTop
  have hu₀_ne : u₀ ≠ 0 := fun h0 => by
    have : ‖u₀‖ = 1 := by simpa [K, Metric.mem_sphere] using hlim_mem.2
    rw [h0, norm_zero] at this; norm_num at this
  have hμ₀_nn : 0 ≤ μ₀.im := ge_of_tendsto ((Complex.continuous_im.tendsto _).comp hμ_lim)
    (Eventually.of_forall fun n => (hμn_im (σ n)).le)
  have hμ₀_rt : (cMat M₁).charpoly.eval μ₀ = 0 := by
    have hcont : Continuous (fun p : Mat × ℂ => (p.2 • (1 : Matrix (Fin 4) (Fin 4) ℂ) - cMat p.1).det) :=
      Continuous.matrix_det (continuous_pi fun i => continuous_pi fun j => by
        simp only [cMat, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul]
        exact (continuous_snd.mul continuous_const).sub
          (Complex.continuous_ofReal.comp ((continuous_apply j).comp ((continuous_apply i).comp continuous_fst))))
    have hlim := (hcont.tendsto (M₁, μ₀)).comp (hM_sub.prodMk_nhds hμ_lim)
    rw [charpoly_eval_complex_aux]
    exact tendsto_nhds_unique hlim (tendsto_const_nhds.congr fun n => by
      simpa [charpoly_eval_complex_aux] using (hμn_rt (σ n)).symm)
  have hkill₀ : (M₁ ^ 2 - (2 * μ₀.re) • M₁ + (μ₀.re ^ 2 + μ₀.im ^ 2) • (1 : Mat)) *ᵥ u₀ = 0 := by
    have hM_cont : Continuous (fun p : (Mat × ℂ) × Vec => p.1.1) := continuous_fst.comp continuous_fst
    have hre_cont : Continuous (fun p : (Mat × ℂ) × Vec => p.1.2.re) :=
      Complex.continuous_re.comp (continuous_snd.comp continuous_fst)
    have him_cont : Continuous (fun p : (Mat × ℂ) × Vec => p.1.2.im) :=
      Complex.continuous_im.comp (continuous_snd.comp continuous_fst)
    have hmat_cont : Continuous (fun p : (Mat × ℂ) × Vec =>
        p.1.1 ^ 2 - (2 * p.1.2.re) • p.1.1 + (p.1.2.re ^ 2 + p.1.2.im ^ 2) • (1 : Mat)) :=
      ((hM_cont.pow 2).sub ((continuous_const.mul hre_cont).smul hM_cont)).add
        (((hre_cont.pow 2).add (him_cont.pow 2)).smul continuous_const)
    have hcont : Continuous (fun p : (Mat × ℂ) × Vec =>
        (p.1.1 ^ 2 - (2 * p.1.2.re) • p.1.1 + (p.1.2.re ^ 2 + p.1.2.im ^ 2) • (1 : Mat)) *ᵥ p.2) :=
      Continuous.matrix_mulVec hmat_cont continuous_snd
    exact tendsto_nhds_unique ((hcont.tendsto ((M₁, μ₀), u₀)).comp ((hM_sub.prodMk_nhds hμ_lim).prodMk_nhds hu_lim))
      (tendsto_const_nhds.congr fun n => (hkill_n (σ n)).symm)
  have hdet₀ (w : Vec) : (Matrix.of ![u₀, M₁ *ᵥ u₀, A₁ *ᵥ u₀, w]).det = 0 := by
    have hcont : Continuous (fun p : Mat × Vec => (Matrix.of ![p.2, p.1 *ᵥ p.2, A₁ *ᵥ p.2, w]).det) :=
      Continuous.matrix_det (continuous_pi fun r => continuous_pi fun j => by
        fin_cases r <;> simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;> fun_prop)
    exact tendsto_nhds_unique ((hcont.tendsto (M₁, u₀)).comp (hM_sub.prodMk_nhds hu_lim))
      (tendsto_const_nhds.congr fun n => (hdet_n (σ n) w).symm)
  have huM_li : LinearIndependent ℝ (![u₀, M₁ *ᵥ u₀] : Fin 2 → Vec) := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    have hcomb : c 0 • u₀ + c 1 • (M₁ *ᵥ u₀) = 0 := by simpa [Fin.sum_univ_two] using hc
    have hc1 : c 1 = 0 := by
      by_contra h1
      have hker : (M₁ - (-(c 0 / c 1)) • (1 : Mat)) *ᵥ u₀ = 0 := by
        rw [Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec]
        ext i; have hi := congrFun hcomb i
        simp only [Pi.add_apply, Pi.sub_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at hi ⊢
        field_simp [h1]; linear_combination hi
      have hdet_eig : (spectralBlocks a₁ b₁ c₁ d₁ - (-(c 0 / c 1)) • (1 : Mat)).det = 0 := by
        rw [← hconj₁]
        have hsub : P₁⁻¹ * M₁ * P₁ - (-(c 0 / c 1)) • (1 : Mat) =
            P₁⁻¹ * (M₁ - (-(c 0 / c 1)) • (1 : Mat)) * P₁ := by
          rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one,
            Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP₁)]
        rw [hsub, Matrix.det_mul, Matrix.det_mul,
          Matrix.exists_mulVec_eq_zero_iff.mp ⟨u₀, hu₀_ne, hker⟩, mul_zero, zero_mul]
      exact spectralBlocks_no_real_eig a₁ b₁ c₁ d₁ hb₁ hd₁ _ hdet_eig
    have hc0 : c 0 = 0 := by
      rw [hc1, zero_smul, add_zero] at hcomb; exact (smul_eq_zero.mp hcomb).resolve_right hu₀_ne
    intro i; fin_cases i <;> assumption
  have hAu₀_mem : A₁ *ᵥ u₀ ∈ Submodule.span ℝ ({u₀, M₁ *ᵥ u₀} : Set Vec) := by
    by_contra hnot_mem
    have hli3 : LinearIndependent ℝ (![u₀, M₁ *ᵥ u₀, A₁ *ᵥ u₀] : Fin 3 → Vec) := by
      rw [Fintype.linearIndependent_iff]; intro c hc
      have hcomb : c 0 • u₀ + c 1 • (M₁ *ᵥ u₀) + c 2 • (A₁ *ᵥ u₀) = 0 := by
        simpa [Fin.sum_univ_three, add_assoc] using hc
      have hc2 : c 2 = 0 := by
        by_contra h2; apply hnot_mem
        have heq : A₁ *ᵥ u₀ = (-(c 0 / c 2)) • u₀ + (-(c 1 / c 2)) • (M₁ *ᵥ u₀) := by
          have h' := congrArg (fun x => (c 2)⁻¹ • x) (eq_neg_of_add_eq_zero_right hcomb)
          simp only [smul_smul, inv_mul_cancel₀ h2, one_smul, smul_neg, smul_add] at h'
          rw [h']; ext i; simp [div_eq_inv_mul]; ring
        rw [heq]; exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
          (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
      have h01 := (Fintype.linearIndependent_iff.mp huM_li) ![c 0, c 1]
        (by simpa [Fin.sum_univ_two, hc2] using hcomb)
      intro i; fin_cases i; exact h01 0; exact h01 1; exact hc2
    obtain ⟨w, hw⟩ := exists_det_ne_zero_completion _ _ _ hli3
    exact hw (hdet₀ w)
  rw [Submodule.mem_span_pair] at hAu₀_mem; obtain ⟨α, β, hαβ⟩ := hAu₀_mem
  let v₀ := P₁⁻¹ *ᵥ u₀
  have hP₁inv : P₁⁻¹.det ≠ 0 := by rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_ne_zero hP₁
  have hv₀_ne : v₀ ≠ 0 := fun h0 => hu₀_ne (Matrix.mulVec_injective_of_det_ne_zero hP₁inv (by simpa [v₀] using h0))
  have hAv₀ : (P₁⁻¹ * A₁ * P₁ - α • (1 : Mat) - β • spectralBlocks a₁ b₁ c₁ d₁) *ᵥ v₀ = 0 := by
    have hP₁R : P₁ * P₁⁻¹ = 1 := Matrix.mul_nonsing_inv P₁ (isUnit_iff_ne_zero.mpr hP₁)
    rw [Matrix.sub_mulVec, Matrix.sub_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec]
    dsimp [v₀]; rw [← hconj₁]
    simp only [Matrix.mulVec_mulVec, Matrix.mul_assoc, hP₁R, Matrix.mul_one]
    rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, ← hαβ, Matrix.mulVec_add,
      Matrix.mulVec_smul, Matrix.mulVec_smul]; abel
  have hkill_v₀ : (spectralBlocks a₁ b₁ c₁ d₁ ^ 2 - (2 * μ₀.re) • spectralBlocks a₁ b₁ c₁ d₁ +
      (μ₀.re ^ 2 + μ₀.im ^ 2) • (1 : Mat)) *ᵥ v₀ = 0 := by
    have hP₁R : P₁ * P₁⁻¹ = 1 := Matrix.mul_nonsing_inv P₁ (isUnit_iff_ne_zero.mpr hP₁)
    have hM2 : spectralBlocks a₁ b₁ c₁ d₁ ^ 2 = P₁⁻¹ * M₁ ^ 2 * P₁ := by
      rw [← hconj₁, sq, sq]; simp only [Matrix.mul_assoc, ← Matrix.mul_assoc P₁ P₁⁻¹, hP₁R, Matrix.one_mul]
    have hmat_eq : spectralBlocks a₁ b₁ c₁ d₁ ^ 2 - (2 * μ₀.re) • spectralBlocks a₁ b₁ c₁ d₁ +
        (μ₀.re ^ 2 + μ₀.im ^ 2) • (1 : Mat) =
        P₁⁻¹ * (M₁ ^ 2 - (2 * μ₀.re) • M₁ + (μ₀.re ^ 2 + μ₀.im ^ 2) • (1 : Mat)) * P₁ := by
      rw [hM2, ← hconj₁, Matrix.mul_add, Matrix.mul_sub, Matrix.add_mul, Matrix.sub_mul,
        Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_one,
        Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP₁)]
    rw [hmat_eq]; dsimp [v₀]
    rw [Matrix.mulVec_mulVec, Matrix.mul_assoc, Matrix.mul_assoc, hP₁R, Matrix.mul_one,
      ← Matrix.mulVec_mulVec, hkill₀, Matrix.mulVec_zero]
  have hcp₁ : (cMat M₁).charpoly =
      (Polynomial.X - Polynomial.C (⟨a₁, b₁⟩ : ℂ)) * (Polynomial.X - Polynomial.C (star (⟨a₁, b₁⟩ : ℂ))) *
      (Polynomial.X - Polynomial.C (⟨c₁, d₁⟩ : ℂ)) * (Polynomial.X - Polynomial.C (star (⟨c₁, d₁⟩ : ℂ))) := by
    rw [← conj_cMat_charpoly M₁ P₁ hP₁, hconj₁]; exact spectralBlocks_charpoly_complex a₁ b₁ c₁ d₁
  rw [hcp₁] at hμ₀_rt
  simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_C] at hμ₀_rt
  have hne1s : μ₀ - star (⟨a₁, b₁⟩ : ℂ) ≠ 0 := sub_ne_zero.mpr fun h => by have := congrArg Complex.im h; simp at this; linarith
  have hne2s : μ₀ - star (⟨c₁, d₁⟩ : ℂ) ≠ 0 := sub_ne_zero.mpr fun h => by have := congrArg Complex.im h; simp at this; linarith
  have hdiff_pos : 0 < ((a₁ - c₁) ^ 2 + (b₁ - d₁) ^ 2) * ((a₁ - c₁) ^ 2 + (b₁ + d₁) ^ 2) := by
    have h1 : 0 < (a₁ - c₁) ^ 2 + (b₁ - d₁) ^ 2 := by
      rcases hne₁ with h | h
      · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero (sub_ne_zero.mpr h)) (sq_nonneg _)
      · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero (sub_ne_zero.mpr h))
    exact mul_pos h1 (by positivity)
  have hμ₀_cases : μ₀ = ⟨a₁, b₁⟩ ∨ μ₀ = ⟨c₁, d₁⟩ := by
    rcases mul_eq_zero.mp hμ₀_rt with h | h
    · rcases mul_eq_zero.mp h with h' | h'
      · rcases mul_eq_zero.mp h' with h1 | h1
        · exact Or.inl (sub_eq_zero.mp h1)
        · exact absurd h1 hne1s
      · exact Or.inr (sub_eq_zero.mp h')
    · exact absurd h hne2s
  rcases hμ₀_cases with rfl | rfl
  · have h2 := congrFun hkill_v₀ 2; have h3 := congrFun hkill_v₀ 3
    simp [spectralBlocks, sq, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at h2 h3
    have hv2 : v₀ 2 = 0 := (mul_eq_zero.mp (show (((a₁ - c₁) ^ 2 + (b₁ - d₁) ^ 2) * ((a₁ - c₁) ^ 2 + (b₁ + d₁) ^ 2)) * v₀ 2 = 0 by
      linear_combination ((c₁ - a₁) ^ 2 + b₁ ^ 2 - d₁ ^ 2) * h2 + (2 * d₁ * (c₁ - a₁)) * h3)).resolve_left hdiff_pos.ne'
    have hv3 : v₀ 3 = 0 := (mul_eq_zero.mp (show (((a₁ - c₁) ^ 2 + (b₁ - d₁) ^ 2) * ((a₁ - c₁) ^ 2 + (b₁ + d₁) ^ 2)) * v₀ 3 = 0 by
      linear_combination (-2 * d₁ * (c₁ - a₁)) * h2 + ((c₁ - a₁) ^ 2 + b₁ ^ 2 - d₁ ^ 2) * h3)).resolve_left hdiff_pos.ne'
    exact hc21 ((cross21_det_eq_zero_iff_spectral_kernel a₁ b₁ c₁ d₁ hb₁.ne' _).mpr ⟨v₀, α, β, hv₀_ne, hv2, hv3, hAv₀⟩)
  · have h0 := congrFun hkill_v₀ 0; have h1 := congrFun hkill_v₀ 1
    simp [spectralBlocks, sq, Matrix.mulVec, dotProduct, Fin.sum_univ_four] at h0 h1
    have hv0 : v₀ 0 = 0 := (mul_eq_zero.mp (show (((a₁ - c₁) ^ 2 + (b₁ - d₁) ^ 2) * ((a₁ - c₁) ^ 2 + (b₁ + d₁) ^ 2)) * v₀ 0 = 0 by
      linear_combination ((a₁ - c₁) ^ 2 + d₁ ^ 2 - b₁ ^ 2) * h0 + (2 * b₁ * (a₁ - c₁)) * h1)).resolve_left hdiff_pos.ne'
    have hv1 : v₀ 1 = 0 := (mul_eq_zero.mp (show (((a₁ - c₁) ^ 2 + (b₁ - d₁) ^ 2) * ((a₁ - c₁) ^ 2 + (b₁ + d₁) ^ 2)) * v₀ 1 = 0 by
      linear_combination (-2 * b₁ * (a₁ - c₁)) * h0 + ((a₁ - c₁) ^ 2 + d₁ ^ 2 - b₁ ^ 2) * h1)).resolve_left hdiff_pos.ne'
    exact hc12 ((cross12_det_eq_zero_iff_spectral_kernel a₁ b₁ c₁ d₁ hd₁.ne' _).mpr ⟨v₀, α, β, hv₀_ne, hv0, hv1, hAv₀⟩)

/-! ### Part 5: R63 §§7.1–7.3 — Global Leaf S Closure -/

/-- The hyperplane `ker φ` in the slice space of `T` has finitely many real projective
singular points, all of rank 3. -/
@[expose] public def HasFiniteRank3Hyperplane (T : Tensor3 ℝ 4 4 4) (φ : (Fin 4 → ℝ) →L[ℝ] ℝ) : Prop :=
  (∃ S : Finset (Fin 4 → ℝ), ∀ x : Fin 4 → ℝ, φ x = 0 → x ≠ 0 → (leafMatrix T x).det = 0 →
    ∃ p ∈ S, ∃ c : ℝ, x = c • p) ∧
  (∀ x : Fin 4 → ℝ, φ x = 0 → x ≠ 0 → (leafMatrix T x).det = 0 → (leafMatrix T x).rank = 3)

/-- Geometric Leaf S premise (R63 §§6.2, 7.1–7.2): `T` admits an exterior hyperplane `ker φ₀`
(with an open neighborhood of nearby finite-rank-3 hyperplanes and nonnegative determinant on
`ker φ₀`) containing an ordinary rank-3 double point `p₀` with invertible transversal `x₀`. -/
@[expose] public def IsLeafSExteriorDoublePoint (T : Tensor3 ℝ 4 4 4) : Prop :=
  ∃ (φ₀ : (Fin 4 → ℝ) →L[ℝ] ℝ) (x₀ p₀ : Fin 4 → ℝ),
    φ₀ ≠ 0 ∧
    (∃ δ > 0, ∀ φ : (Fin 4 → ℝ) →L[ℝ] ℝ, ‖φ - φ₀‖ < δ → HasFiniteRank3Hyperplane T φ) ∧
    (∀ x : Fin 4 → ℝ, φ₀ x = 0 → 0 ≤ (leafMatrix T x).det) ∧
    φ₀ x₀ = 0 ∧ φ₀ p₀ = 0 ∧
    (leafMatrix T x₀).det ≠ 0 ∧ (leafMatrix T p₀).det = 0 ∧
    (∀ t : ℝ, t ≠ 0 → (leafMatrix T (p₀ + t • x₀)).det ≠ 0) ∧
    0 < deriv (deriv (fun t : ℝ => (leafMatrix T (p₀ + t • x₀)).det)) 0

private theorem hankelNumerator_eq_smul' (M Ω : Mat) (w : Vec)
    (hΩ : Ω.IsSymm) (hM : Ω * M = M.transpose * Ω) (hc : (realKrylov M w).det ≠ 0) :
    hankelNumerator M w (fun k => w ⬝ᵥ (Ω *ᵥ (M ^ k.val *ᵥ w))) =
      ((realKrylov M w).det ^ 2) • Ω := by
  have hrec := (hankel_symmetrizer_parametrization M w).2 Ω hΩ hM hc
  have h := congrArg (fun X => ((realKrylov M w).det ^ 2) • X) hrec
  simp only [smul_smul, mul_inv_cancel₀ (pow_ne_zero 2 hc), one_smul] at h; exact h.symm

set_option maxHeartbeats 3200000 in
/-- **R63 §§7.1–7.3 (Global Leaf S Dichotomy)**:
if `T : Tensor3 ℝ 4 4 4` admits an exterior hyperplane `ker φ₀` (in an open neighborhood of
finite-rank-3 hyperplanes, with nonnegative determinant on `ker φ₀`) containing an ordinary
rank-3 double zero `p₀` along invertible `x₀`, then EITHER `HasRankLe T 8` OR after
invertible left normalization `L * T ·` (`1 ∈ span`), the Pfaffian net has rank ≤ 1 on a
nonempty open box (`PersistentPfaffianNet.PfaffianNetRankLeOneOnBox`). -/
public theorem leafS_exterior_double_point_hasRankLe_eight_or_persistent_pfaffian_net
    (T : Tensor3 ℝ 4 4 4) (φ₀ : (Fin 4 → ℝ) →L[ℝ] ℝ) (hφ₀ : φ₀ ≠ 0)
    (hnbhd : ∃ δ > 0, ∀ φ : (Fin 4 → ℝ) →L[ℝ] ℝ, ‖φ - φ₀‖ < δ → HasFiniteRank3Hyperplane T φ)
    (hdet₀ : ∀ x : Fin 4 → ℝ, φ₀ x = 0 → 0 ≤ (leafMatrix T x).det)
    (x₀ p₀ : Fin 4 → ℝ) (hx₀ : φ₀ x₀ = 0) (hp₀ : φ₀ p₀ = 0)
    (hx₀_det : (leafMatrix T x₀).det ≠ 0) (hp₀_det : (leafMatrix T p₀).det = 0)
    (hno_other : ∀ t : ℝ, t ≠ 0 → (leafMatrix T (p₀ + t • x₀)).det ≠ 0)
    (hquad : 0 < deriv (deriv (fun t : ℝ => (leafMatrix T (p₀ + t • x₀)).det)) 0) :
    HasRankLe T 8 ∨
      ∃ L : Mat, L.det ≠ 0 ∧
        (1 : Mat) ∈ Submodule.span ℝ (Set.range (fun k => L * T k)) ∧
        PersistentPfaffianNet.PfaffianNetRankLeOneOnBox (fun k => L * T k) := by
  classical
  have hleaf_add (u v : Fin 4 → ℝ) : leafMatrix T (u + v) = leafMatrix T u + leafMatrix T v := by
    simp [leafMatrix, add_smul, Finset.sum_add_distrib]
  have hleaf_smul (c : ℝ) (u : Fin 4 → ℝ) : leafMatrix T (c • u) = c • leafMatrix T u := by
    simp [leafMatrix, Finset.smul_sum, smul_smul]
  -- 1. Build an invertible basis `R = [x₀, p₀, y₀, d₀]` of `Fin 4 → ℝ` adapted to `ker φ₀`
  have hp₀_ne : p₀ ≠ 0 := by
    intro h0; subst h0
    have hfun : (fun t : ℝ => (leafMatrix T (0 + t • x₀)).det) = fun t => t ^ 4 * (leafMatrix T x₀).det := by
      funext t; rw [zero_add, hleaf_smul, Matrix.det_smul, Fintype.card_fin]
    have hd1 : deriv (fun t : ℝ => t ^ 4 * (leafMatrix T x₀).det) =
        fun t => 4 * t ^ 3 * (leafMatrix T x₀).det := funext fun t => by
      have h := ((hasDerivAt_pow 4 t).mul_const (leafMatrix T x₀).det).deriv
      exact h
    have hd2 : deriv (deriv (fun t : ℝ => t ^ 4 * (leafMatrix T x₀).det)) 0 = 0 := by
      rw [hd1]
      have h := ((((hasDerivAt_pow 3 (0 : ℝ)).const_mul 4).mul_const (leafMatrix T x₀).det)).deriv
      simp [h]
    rw [hfun, hd2] at hquad; linarith
  have hxp_li : LinearIndependent ℝ (![x₀, p₀] : Fin 2 → Fin 4 → ℝ) := by
    rw [Fintype.linearIndependent_iff]; intro c hc
    have hcomb : c 0 • x₀ + c 1 • p₀ = 0 := by simpa [Fin.sum_univ_two] using hc
    have hc0 : c 0 = 0 := by
      by_contra h0
      have hx_eq : x₀ = (-(c 1 / c 0)) • p₀ := by
        have h' := congrArg (fun v => (c 0)⁻¹ • v) (eq_neg_of_add_eq_zero_left hcomb)
        simp only [smul_smul, inv_mul_cancel₀ h0, one_smul, smul_neg] at h'
        rw [h']; ext i; simp [div_eq_inv_mul]
      rw [hx_eq, hleaf_smul, Matrix.det_smul, hp₀_det, mul_zero] at hx₀_det
      exact hx₀_det rfl
    have hc1 : c 1 = 0 := by
      rw [hc0, zero_smul, zero_add] at hcomb; exact (smul_eq_zero.mp hcomb).resolve_right hp₀_ne
    intro i; fin_cases i <;> assumption
  have hker_dim : Module.finrank ℝ (LinearMap.ker φ₀.toLinearMap) = 3 := by
    have hrn := LinearMap.finrank_range_add_finrank_ker φ₀.toLinearMap
    have hrg : Module.finrank ℝ (LinearMap.range φ₀.toLinearMap) = 1 := by
      obtain ⟨v, hv⟩ : ∃ v : Fin 4 → ℝ, φ₀ v ≠ 0 := by by_contra! h; exact hφ₀ (ContinuousLinearMap.ext h)
      have hle : Module.finrank ℝ (LinearMap.range φ₀.toLinearMap) ≤ 1 := by
        simpa [Module.finrank_self] using Submodule.finrank_le (LinearMap.range φ₀.toLinearMap)
      have hpos : 0 < Module.finrank ℝ (LinearMap.range φ₀.toLinearMap) :=
        Module.finrank_pos_iff_exists_ne_zero.mpr ⟨⟨φ₀ v, v, rfl⟩, fun h => hv (congrArg Subtype.val h)⟩
      omega
    simp only [hrg, Module.finrank_pi, Fintype.card_fin] at hrn; omega
  let W2 : Submodule ℝ (Fin 4 → ℝ) := Submodule.span ℝ (Set.range (![x₀, p₀] : Fin 2 → Fin 4 → ℝ))
  have hW2_dim : Module.finrank ℝ W2 = 2 := by rw [finrank_span_eq_card hxp_li]; rfl
  obtain ⟨y₀, hy₀_ker, hy₀_not⟩ : ∃ y₀ : Fin 4 → ℝ, φ₀ y₀ = 0 ∧ y₀ ∉ W2 := by
    by_contra! hall
    have hle : LinearMap.ker φ₀.toLinearMap ≤ W2 := fun v hv => hall v hv
    have := Submodule.finrank_mono hle; omega
  obtain ⟨d_raw, hd_raw⟩ : ∃ v : Fin 4 → ℝ, φ₀ v ≠ 0 := by
    by_contra! h; exact hφ₀ (ContinuousLinearMap.ext h)
  let d₀ : Fin 4 → ℝ := (φ₀ d_raw)⁻¹ • d_raw
  have hd₀_val : φ₀ d₀ = 1 := by simp [d₀, map_smul, inv_mul_cancel₀ hd_raw]
  let R : Mat := Matrix.of ![x₀, p₀, y₀, d₀]
  have hR_det : R.det ≠ 0 := by
    intro h0; rw [← Matrix.det_transpose] at h0
    obtain ⟨c, hc_ne, hker⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
    have hcomb : c 0 • x₀ + c 1 • p₀ + c 2 • y₀ + c 3 • d₀ = 0 := by
      ext i; have hi := congrFun hker i
      simpa [R, Matrix.mulVec, dotProduct, Fin.sum_univ_four, mul_comm, add_assoc] using hi
    have hc3 : c 3 = 0 := by
      have hφ := congrArg φ₀ hcomb
      simp [map_add, map_smul, hx₀, hp₀, hy₀_ker, hd₀_val] at hφ; exact hφ
    have hc2 : c 2 = 0 := by
      by_contra h2; apply hy₀_not
      have hy_eq : y₀ = (-(c 0 / c 2)) • x₀ + (-(c 1 / c 2)) • p₀ := by
        rw [hc3, zero_smul, add_zero] at hcomb
        have h' := congrArg (fun v => (c 2)⁻¹ • v) (eq_neg_of_add_eq_zero_right hcomb)
        simp only [smul_smul, inv_mul_cancel₀ h2, one_smul, smul_neg, smul_add] at h'
        rw [h']; ext i; simp [div_eq_inv_mul]; ring
      rw [hy_eq, Submodule.mem_span_range_iff_exists_fun]
      exact ⟨![-(c 0 / c 2), -(c 1 / c 2)], by simp [Fin.sum_univ_two]⟩
    have h01 := (Fintype.linearIndependent_iff.mp hxp_li) ![c 0, c 1]
      (by simpa [Fin.sum_univ_two, hc2, hc3] using hcomb)
    exact hc_ne (funext fun i => by fin_cases i; exact h01 0; exact h01 1; exact hc2; exact hc3)
  -- 2. Left-normalize by `L = X⁻¹`
  let X := leafMatrix T x₀; let P := leafMatrix T p₀; let Y := leafMatrix T y₀; let D := leafMatrix T d₀
  have hline_eq (t : ℝ) : leafMatrix T (p₀ + t • x₀) = P + t • X := by rw [hleaf_add, hleaf_smul]
  obtain ⟨hXpos, hchar⟩ := left_normalize_double_zero_charpoly P X hx₀_det hp₀_det
    (fun t => by rw [← hline_eq]; exact hdet₀ _ (by simp [map_add, map_smul, hp₀, hx₀]))
    (fun t ht => by rw [← hline_eq]; exact hno_other t ht)
    (by simpa only [hline_eq] using hquad)
  let L : Mat := X⁻¹
  have hL_pos : 0 < L.det := by dsimp [L]; rw [Matrix.det_nonsing_inv, Ring.inverse_eq_inv']; exact inv_pos.mpr hXpos
  have hL_det : L.det ≠ 0 := hL_pos.ne'
  let P' := L * P; let Y' := L * Y; let D' := L * D
  let T' : Tensor3 ℝ 4 4 4 := fun i => ![1, P', Y', D'] i
  have hrel : ∀ k : Fin 4, T' k = ∑ j, R k j • (L * T j) := by
    have hsum (v : Fin 4 → ℝ) : L * leafMatrix T v = ∑ j, v j • (L * T j) := by simp [leafMatrix, Matrix.mul_sum]
    intro k; fin_cases k
    · change (1 : Mat) = ∑ j, x₀ j • (L * T j)
      rw [← hsum x₀]; exact (Matrix.nonsing_inv_mul X (isUnit_iff_ne_zero.mpr hXpos.ne')).symm
    · exact hsum p₀
    · exact hsum y₀
    · exact hsum d₀
  have hleaf_T' (v : Fin 4 → ℝ) : leafMatrix T' v = L * leafMatrix T (v ᵥ* R) := by
    dsimp only [leafMatrix]; simp_rw [hrel, Finset.smul_sum, smul_smul]; rw [Finset.sum_comm]
    rw [Matrix.mul_sum]; refine Finset.sum_congr rfl fun j _ => ?_
    rw [← Finset.sum_smul, Matrix.mul_smul]; rfl
  -- 3. Transfer nonnegativity and finite rank-3 singular locus to `(P', Y')`
  obtain ⟨δ_H, hδ_H, hH_nbhd⟩ := hnbhd
  have hH₀ := hH_nbhd φ₀ (by simpa using hδ_H)
  have hcomb_ker (c : Fin 3 → ℝ) :
      c 0 • X + c 1 • P + c 2 • Y = leafMatrix T (c 0 • x₀ + c 1 • p₀ + c 2 • y₀) := by
    simp [X, P, Y, hleaf_add, hleaf_smul]
  have hcomb_φ₀ (c : Fin 3 → ℝ) : φ₀ (c 0 • x₀ + c 1 • p₀ + c 2 • y₀) = 0 := by
    simp [map_add, map_smul, hx₀, hp₀, hy₀_ker]
  have hcomb_ne (c : Fin 3 → ℝ) (hc : c ≠ 0) : c 0 • x₀ + c 1 • p₀ + c 2 • y₀ ≠ 0 := fun h0 => by
    have hv : ![c 0, c 1, c 2, 0] ᵥ* R = 0 := by
      ext j; have hj := congrFun h0 j
      simpa [R, Matrix.vecMul, dotProduct, Fin.sum_univ_four, mul_comm, add_assoc] using hj
    have hv0 : (![c 0, c 1, c 2, 0] : Vec) = 0 :=
      Matrix.mulVec_injective_of_det_ne_zero (show R.transpose.det ≠ 0 by simpa using hR_det)
        (by rw [Matrix.mulVec_transpose, Matrix.mulVec_zero]; exact hv)
    exact hc (funext fun i => by fin_cases i; exact congrFun hv0 0; exact congrFun hv0 1; exact congrFun hv0 2)
  have hnorm_H : (∀ x y z : ℝ, 0 ≤ (x • (1 : Mat) + y • P' + z • Y').det) ∧
      HasFiniteRank3SingularLocus P' Y' := by
    apply left_normalize_preserves_nonneg_and_finite_rank3 P X Y hXpos
    · intro x y z
      have h := hcomb_ker ![x, y, z]
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons] at h
      rw [h]; exact hdet₀ _ (hcomb_φ₀ ![x, y, z])
    · obtain ⟨S₀, hS₀⟩ := hH₀.1
      let pull : (Fin 4 → ℝ) → (Fin 3 → ℝ) := fun q => fun i => (q ᵥ* R⁻¹) i.castSucc
      refine ⟨S₀.image pull, fun c hc hd => ?_⟩
      rw [hcomb_ker c] at hd
      obtain ⟨q, hqS, t, ht⟩ := hS₀ _ (hcomb_φ₀ c) (hcomb_ne c hc) hd
      refine ⟨pull q, Finset.mem_image.mpr ⟨q, hqS, rfl⟩, t, ?_⟩
      have hvec : c 0 • x₀ + c 1 • p₀ + c 2 • y₀ = ![c 0, c 1, c 2, 0] ᵥ* R := by
        ext j; simp [R, Matrix.vecMul, dotProduct, Fin.sum_univ_four, mul_comm, add_assoc]
      rw [hvec] at ht
      have hinv := congrArg (fun v => v ᵥ* R⁻¹) ht
      rw [Matrix.vecMul_vecMul, Matrix.mul_nonsing_inv R (isUnit_iff_ne_zero.mpr hR_det),
        Matrix.vecMul_one, Matrix.smul_vecMul] at hinv
      ext i; fin_cases i
      · simpa [pull] using congrFun hinv 0
      · simpa [pull] using congrFun hinv 1
      · simpa [pull] using congrFun hinv 2
    · intro c hc hd; rw [hcomb_ker c] at hd ⊢; exact hH₀.2 _ (hcomb_φ₀ c) (hcomb_ne c hc) hd
  -- 4. Case split on `HasRankLe T 8`
  by_cases h8 : HasRankLe T 8
  · exact Or.inl h8
  · right
    have hnot8_T' : ¬ HasRankLe T' 8 := by
      intro h8'; apply h8
      have hLT8 : HasRankLe (fun k => L * T k) 8 := by
        convert hasRankLe_slice_map R⁻¹ h8' using 1
        funext k; exact (slice_equiv_inv_sum' (fun j => L * T j) T' R hR_det hrel k).symm
      convert hasRankLe_mul_left L⁻¹ hLT8 using 1
      funext k; simp [← Matrix.mul_assoc, Matrix.nonsing_inv_mul L (isUnit_iff_ne_zero.mpr hL_det)]
    -- 5. Unconditional Lemma 6.1 forces a good simple `M₁ = P' + s₀ • Y'` with `Q_{A₁}(Ω₁) > 0`
    have hex_pos : ∃ (s₀ : ℝ) (m₁ m₂ : ℂ) (f₁ f₂ : Fin 4 → ℂ),
        s₀ ≠ 0 ∧ 0 < m₁.im ∧ 0 < m₂.im ∧ m₁ ≠ m₂ ∧ f₁ ≠ 0 ∧ f₂ ≠ 0 ∧
        cMat (P' + s₀ • Y') *ᵥ f₁ = m₁ • f₁ ∧ cMat (P' + s₀ • Y') *ᵥ f₂ = m₂ • f₂ ∧
        (cross12 ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y' * realBasisOfEigenpairs f₁ f₂)).det ≠ 0 ∧
        (cross21 ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y' * realBasisOfEigenpairs f₁ f₂)).det ≠ 0 ∧
        ∃ X₁ Y₁ Z₁ T₁ : ℝ,
          0 < pfaffian (skewForm (quadricOmega X₁ Y₁ Z₁ T₁)
            ((realBasisOfEigenpairs f₁ f₂)⁻¹ * Y' * realBasisOfEigenpairs f₁ f₂)) := by
      by_contra! hall
      exact nonpositive_pfaffians_impossible_at_rank3_double_zero_unconditional P' Y'
        hnorm_H.1 hnorm_H.2 hchar hall
    obtain ⟨s₀, m₁, m₂, f₁, f₂, _, hm₁, hm₂, hne_m, hf₁, hf₂, he₁, he₂, hc12₁, hc21₁,
      X₁, Y₁, Z₁, T₁, hpf₁_pos⟩ := hex_pos
    let M₁ := P' + s₀ • Y'
    let P₁ := realBasisOfEigenpairs f₁ f₂
    let a₁ := m₁.re; let b₁ := m₁.im; let c₁ := m₂.re; let d₁ := m₂.im
    have hne₁ : a₁ ≠ c₁ ∨ b₁ ≠ d₁ := by by_contra! h; exact hne_m (Complex.ext h.1 h.2)
    obtain ⟨hP₁, hconj₁⟩ := realBasisOfEigenpairs_spec M₁ m₁ m₂ f₁ f₂ hm₁ hm₂ hne_m hf₁ hf₂ he₁ he₂
    let t₁ : Fin 4 → ℝ := ![0, 1, s₀, 0]
    have ht₁_eq : leafMatrix T' t₁ = M₁ := by simp [leafMatrix, T', t₁, M₁, Fin.sum_univ_four]
    -- 6. Build the continuous family of hyperplanes `Φ(t, s)` around `φ₀`
    let Φ : (Fin 4 → ℝ) × ℝ → (Fin 4 → ℝ) →L[ℝ] ℝ := fun p =>
      (LinearMap.toContinuousLinearMap
        { toFun := fun x =>
            let w := x ᵥ* R⁻¹
            (p.2 * p.1 2 - p.1 3) * w 1 - (p.2 * p.1 1) * w 2 + p.1 1 * w 3
          map_add' := fun x y => by simp [Matrix.add_vecMul]; ring
          map_smul' := fun r x => by simp [Matrix.smul_vecMul]; ring })
    have hΦ_at : Φ (t₁, 0) = φ₀ := by
      ext x
      have hx : x = (x ᵥ* R⁻¹) ᵥ* R := by
        rw [Matrix.vecMul_vecMul, Matrix.nonsing_inv_mul R (isUnit_iff_ne_zero.mpr hR_det), Matrix.vecMul_one]
      have hφ_eval : φ₀ x = (x ᵥ* R⁻¹) 3 := by
        conv_lhs => rw [hx]
        have hsum : (x ᵥ* R⁻¹) ᵥ* R = (x ᵥ* R⁻¹) 0 • x₀ + (x ᵥ* R⁻¹) 1 • p₀ +
            (x ᵥ* R⁻¹) 2 • y₀ + (x ᵥ* R⁻¹) 3 • d₀ := by
          ext j; simp [R, Matrix.vecMul, dotProduct, Fin.sum_univ_four, mul_comm, add_assoc]
        rw [hsum]; simp [map_add, map_smul, hx₀, hp₀, hy₀_ker, hd₀_val]
      simp [Φ, t₁, hφ_eval]
    have hΦ_cont : Continuous Φ := by
      -- Continuity into `Fin 4 → ℝ →L[ℝ] ℝ` via finite-dimensional dual basis evaluation
      have hlin : Continuous (fun p : (Fin 4 → ℝ) × ℝ => fun j : Fin 4 => Φ p (Pi.single j 1)) :=
        continuous_pi fun j => by
          simp only [Φ, LinearMap.coe_toContinuousLinearMap', LinearMap.coe_mk, AddHom.coe_mk,
            Matrix.vecMul, dotProduct, Fin.sum_univ_four]
          fun_prop
      let eLin : ((Fin 4 → ℝ) →L[ℝ] ℝ) ≃ₗ[ℝ] (Fin 4 → ℝ) :=
        { toFun := fun f j => f (Pi.single j 1)
          invFun := fun v => LinearMap.toContinuousLinearMap
            { toFun := fun x => ∑ j, x j * v j
              map_add' := fun x y => by simp [add_mul, Finset.sum_add_distrib]
              map_smul' := fun r x => by simp [Finset.mul_sum, mul_assoc] }
          map_add' := fun f g => by ext j; simp
          map_smul' := fun r f => by ext j; simp
          left_inv := fun f => by
            ext x; simp only [LinearMap.coe_toContinuousLinearMap', LinearMap.coe_mk, AddHom.coe_mk]
            have hx : x = ∑ j : Fin 4, x j • Pi.single j (1 : ℝ) := by ext i; simp [Pi.single_apply]
            conv_rhs => rw [hx]
            simp [map_sum, map_smul]
          right_inv := fun v => by ext j; simp [Pi.single_apply] }
      let e := eLin.toContinuousLinearEquiv
      have hcomp : Φ = e.symm ∘ (fun p => fun j => Φ p (Pi.single j 1)) := by
        funext p; exact (e.symm_apply_apply (Φ p)).symm
      rw [hcomp]; exact e.symm.continuous.comp hlin
    have hev_H : ∀ᶠ p : (Fin 4 → ℝ) × ℝ in 𝓝 (t₁, (0 : ℝ)), HasFiniteRank3Hyperplane T (Φ p) := by
      have hopen : ∀ᶠ p : (Fin 4 → ℝ) × ℝ in 𝓝 (t₁, (0 : ℝ)), ‖Φ p - φ₀‖ < δ_H :=
        (isOpen_lt (continuous_norm.comp (hΦ_cont.sub continuous_const)) continuous_const).mem_nhds
          (show ‖Φ (t₁, (0 : ℝ)) - φ₀‖ < δ_H by simpa [hΦ_at] using hδ_H)
      exact hopen.mono fun p hp => hH_nbhd (Φ p) hp
    -- 7. Hankel sign pair at `M₁` (exact same continuity engine as OvaloidCorollaryDSealed)
    let w₁ : Vec := P₁ *ᵥ divisionVector 1 1
    have hP₁inv : P₁ * P₁⁻¹ = 1 := Matrix.mul_nonsing_inv P₁ (isUnit_iff_ne_zero.mpr hP₁)
    have hP₁invL : P₁⁻¹ * P₁ = 1 := Matrix.nonsing_inv_mul P₁ (isUnit_iff_ne_zero.mpr hP₁)
    have hM₁_eq : M₁ = P₁ * spectralBlocks a₁ b₁ c₁ d₁ * P₁⁻¹ := by
      rw [← hconj₁]; simp only [Matrix.mul_assoc]
      rw [← Matrix.mul_assoc P₁ P₁⁻¹, hP₁inv, Matrix.one_mul, Matrix.mul_one]
    have hkryl_det : (realKrylov M₁ w₁).det ≠ 0 := by
      have hpow (k : ℕ) : M₁ ^ k *ᵥ w₁ = P₁ *ᵥ (spectralBlocks a₁ b₁ c₁ d₁ ^ k *ᵥ divisionVector 1 1) := by
        have hMp : M₁ ^ k = P₁ * spectralBlocks a₁ b₁ c₁ d₁ ^ k * P₁⁻¹ := by
          induction k with
          | zero => simp [hP₁inv]
          | succ k ih =>
            rw [pow_succ, pow_succ, ih, hM₁_eq]
            simp only [Matrix.mul_assoc, ← Matrix.mul_assoc P₁⁻¹ P₁, hP₁invL, Matrix.one_mul]
        change M₁ ^ k *ᵥ (P₁ *ᵥ divisionVector 1 1) = _
        rw [hMp, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec]
        simp only [Matrix.mul_assoc, hP₁invL, Matrix.mul_one]
      have hK : realKrylov M₁ w₁ = P₁ * realKrylov (spectralBlocks a₁ b₁ c₁ d₁) (divisionVector 1 1) := by
        ext i j; simpa [realKrylov, Matrix.mul_apply, Matrix.mulVec, dotProduct] using congrFun (hpow j.val) i
      rw [hK, Matrix.det_mul]
      exact mul_ne_zero hP₁ (divisionVector_cyclic a₁ b₁ c₁ d₁ hm₁ hm₂ hne₁ 1 1 one_ne_zero one_ne_zero)
    set Ω_pos : Mat := (P₁⁻¹).transpose * quadricOmega X₁ Y₁ Z₁ T₁ * P₁⁻¹
    set Ω_neg : Mat := (P₁⁻¹).transpose * quadricOmega 1 0 0 0 * P₁⁻¹
    have hΩ_sym (X Y Z U : ℝ) :
        let Ω := (P₁⁻¹).transpose * quadricOmega X Y Z U * P₁⁻¹
        Ω.IsSymm ∧ Ω * M₁ = M₁.transpose * Ω ∧
        P₁.det * pfaffian (skewForm Ω Y') = pfaffian (skewForm (quadricOmega X Y Z U) (P₁⁻¹ * Y' * P₁)) := by
      dsimp only
      have hq := quadricOmega_symmetrizes a₁ b₁ c₁ d₁ X Y Z U
      have hPt : P₁ᵀ * (P₁⁻¹)ᵀ = 1 := by rw [← Matrix.transpose_mul, hP₁invL, Matrix.transpose_one]
      refine ⟨by change ((P₁⁻¹)ᵀ * quadricOmega X Y Z U * P₁⁻¹)ᵀ = _
                 simp [Matrix.transpose_mul, hq.1.eq, Matrix.mul_assoc], ?_, ?_⟩
      · rw [hM₁_eq]; simp only [Matrix.transpose_mul, Matrix.mul_assoc]
        rw [← Matrix.mul_assoc P₁⁻¹ P₁, hP₁invL, Matrix.one_mul,
          ← Matrix.mul_assoc (quadricOmega X Y Z U) (spectralBlocks a₁ b₁ c₁ d₁), hq.2,
          Matrix.mul_assoc, ← Matrix.mul_assoc P₁ᵀ (P₁⁻¹)ᵀ, hPt, Matrix.one_mul]
      · have hsk : P₁.transpose * skewForm ((P₁⁻¹)ᵀ * quadricOmega X Y Z U * P₁⁻¹) Y' * P₁ =
            skewForm (quadricOmega X Y Z U) (P₁⁻¹ * Y' * P₁) := by
          simp only [skewForm, Matrix.mul_sub, Matrix.sub_mul, Matrix.transpose_mul, Matrix.mul_assoc]
          congr 1
          · rw [← Matrix.mul_assoc P₁ᵀ (P₁⁻¹)ᵀ, hPt, Matrix.one_mul]
          · rw [hP₁invL, Matrix.mul_one]
        rw [← hsk]
        exact (pfaffian_congruence_aux P₁ _
          (skewForm_transpose _ Y' (by simp [Matrix.transpose_mul, hq.1.eq, Matrix.mul_assoc]))).symm
    have hΩpos := hΩ_sym X₁ Y₁ Z₁ T₁
    have hΩneg := hΩ_sym 1 0 0 0
    have hpf₁_neg : pfaffian (skewForm (quadricOmega 1 0 0 0) (P₁⁻¹ * Y' * P₁)) < 0 := by
      rw [pfaffianQuadric_block_form]; simp
      have hfin₁' : HasFiniteRank3SingularLocus (spectralBlocks a₁ b₁ c₁ d₁) (P₁⁻¹ * Y' * P₁) := by
        rw [← hconj₁]; exact hasFiniteRank3SingularLocus_conj M₁ Y' P₁ hP₁
          (hasFiniteRank3SingularLocus_shear P' Y' s₀ hnorm_H.2)
      exact (finite_rank3_cross_det_neg a₁ b₁ c₁ d₁ hm₁ hm₂ _ hfin₁' hc12₁ hc21₁).1
    have hprod_neg : pfaffian (skewForm Ω_pos Y') * pfaffian (skewForm Ω_neg Y') < 0 := by
      have hmul : P₁.det ^ 2 * (pfaffian (skewForm Ω_pos Y') * pfaffian (skewForm Ω_neg Y')) =
          pfaffian (skewForm (quadricOmega X₁ Y₁ Z₁ T₁) (P₁⁻¹ * Y' * P₁)) *
          pfaffian (skewForm (quadricOmega 1 0 0 0) (P₁⁻¹ * Y' * P₁)) := by
        linear_combination (pfaffian (skewForm Ω_neg Y') * P₁.det) * hΩpos.2.2 +
          pfaffian (skewForm (quadricOmega X₁ Y₁ Z₁ T₁) (P₁⁻¹ * Y' * P₁)) * hΩneg.2.2
      nlinarith [sq_pos_of_ne_zero hP₁, mul_neg_of_pos_of_neg hpf₁_pos hpf₁_neg]
    set h_pos : Fin 4 → ℝ := fun k => w₁ ⬝ᵥ (Ω_pos *ᵥ (M₁ ^ k.val *ᵥ w₁))
    set h_neg : Fin 4 → ℝ := fun k => w₁ ⬝ᵥ (Ω_neg *ᵥ (M₁ ^ k.val *ᵥ w₁))
    have hpf_smul (c : ℝ) (Ω A : Mat) : pfaffian (skewForm (c • Ω) A) = c ^ 2 * pfaffian (skewForm Ω A) := by
      rw [show skewForm (c • Ω) A = c • skewForm Ω A by simp [skewForm, smul_sub]]; simp [pfaffian]; ring
    have hH_prod_neg :
        pfaffian (skewForm (hankelNumerator M₁ w₁ h_pos) Y') *
        pfaffian (skewForm (hankelNumerator M₁ w₁ h_neg) Y') < 0 := by
      rw [hankelNumerator_eq_smul' M₁ Ω_pos w₁ hΩpos.1 hΩpos.2.1 hkryl_det,
        hankelNumerator_eq_smul' M₁ Ω_neg w₁ hΩneg.1 hΩneg.2.1 hkryl_det, hpf_smul, hpf_smul]
      rw [show ((realKrylov M₁ w₁).det ^ 2) ^ 2 * pfaffian (skewForm Ω_pos Y') *
          (((realKrylov M₁ w₁).det ^ 2) ^ 2 * pfaffian (skewForm Ω_neg Y')) =
          (((realKrylov M₁ w₁).det ^ 2) ^ 2) ^ 2 *
            (pfaffian (skewForm Ω_pos Y') * pfaffian (skewForm Ω_neg Y')) by ring]
      exact mul_neg_of_pos_of_neg (by positivity) hprod_neg
    -- 8. Intersect all open conditions into a 4D box around `t₁`
    have hleaf_cont : Continuous (fun t : Fin 4 → ℝ => leafMatrix T' t) :=
      continuous_pi fun i => continuous_pi fun j => by
        simp only [leafMatrix, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul]; fun_prop
    have hev_simp : ∀ᶠ t : Fin 4 → ℝ in 𝓝 t₁,
        ∃ (a b c d : ℝ) (P : Mat), 0 < b ∧ 0 < d ∧ (a ≠ c ∨ b ≠ d) ∧
          P.det ≠ 0 ∧ P⁻¹ * leafMatrix T' t * P = spectralBlocks a b c d :=
      (hleaf_cont.tendsto t₁).eventually (by rw [ht₁_eq]; exact simple_0R2C_eventually M₁ a₁ b₁ c₁ d₁ P₁ hm₁ hm₂ hne₁ hP₁ hconj₁)
    have hev_cross : ∀ᶠ t : Fin 4 → ℝ in 𝓝 t₁,
        ∀ (a b c d : ℝ) (P : Mat), 0 < b → 0 < d → (a ≠ c ∨ b ≠ d) →
          P.det ≠ 0 → P⁻¹ * leafMatrix T' t * P = spectralBlocks a b c d →
          (cross12 (P⁻¹ * Y' * P)).det ≠ 0 ∧ (cross21 (P⁻¹ * Y' * P)).det ≠ 0 :=
      (hleaf_cont.tendsto t₁).eventually (by rw [ht₁_eq]; exact cross_det_ne_zero_eventually M₁ Y' a₁ b₁ c₁ d₁ P₁ hm₁ hm₂ hne₁ hP₁ hconj₁ hc12₁ hc21₁)
    have hpf_cont (h : Fin 4 → ℝ) :
        Continuous (fun t : Fin 4 → ℝ => pfaffian (skewForm (hankelNumerator (leafMatrix T' t) w₁ h) Y')) :=
      (by simp only [pfaffian, skewForm, Matrix.sub_apply, Matrix.mul_apply, Matrix.transpose_apply,
            Fin.sum_univ_four]; fun_prop : Continuous fun Ω : Mat => pfaffian (skewForm Ω Y')).comp
        ((continuous_hankelNumerator' w₁ h).comp hleaf_cont)
    have hev_prod : ∀ᶠ t : Fin 4 → ℝ in 𝓝 t₁,
        pfaffian (skewForm (hankelNumerator (leafMatrix T' t) w₁ h_pos) Y') *
        pfaffian (skewForm (hankelNumerator (leafMatrix T' t) w₁ h_neg) Y') < 0 :=
      (isOpen_lt ((hpf_cont h_pos).mul (hpf_cont h_neg)) continuous_const).mem_nhds
        (show pfaffian (skewForm (hankelNumerator (leafMatrix T' t₁) w₁ h_pos) Y') *
          pfaffian (skewForm (hankelNumerator (leafMatrix T' t₁) w₁ h_neg) Y') < 0 by
            rw [ht₁_eq]; exact hH_prod_neg)
    obtain ⟨ε₁, hε₁, hball_H⟩ := Metric.eventually_nhds_iff.mp hev_H
    obtain ⟨ε₂, hε₂, hball_t⟩ := Metric.eventually_nhds_iff.mp (hev_simp.and (hev_cross.and hev_prod))
    let ε := min (min ε₁ ε₂) (1 / 2)
    have hε : 0 < ε := lt_min (lt_min hε₁ hε₂) (by norm_num)
    -- 9. Prove `PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T'` on `(t₁, ε)`
    have hbox_T' : PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T' := by
      refine ⟨t₁, ε, hε, fun t ht => ?_⟩
      have hdist2 : dist t t₁ < ε₂ := (dist_pi_lt_iff hε).mpr (fun i => by simpa [Real.dist_eq] using ht i) |>.trans_le
        ((min_le_left _ _).trans (min_le_right _ _))
      obtain ⟨⟨a', b', c', d', P, hb', hd', hne', hP, hconj⟩, hcross_t, hprod_t⟩ := hball_t hdist2
      have ht1_pos : 0 < t 1 := by
        have h1 : |t 1 - 1| < 1 / 2 := (ht 1).trans_le (min_le_right _ _)
        linarith [(abs_sub_lt_iff.mp h1).2]
      let M := leafMatrix T' t
      have hfin_ts (s : ℝ) (hs : |s| < ε) : HasFiniteRank3SingularLocus M (Y' + s • D') := by
        have hdistH : dist (t, s) (t₁, (0 : ℝ)) < ε₁ := by
          rw [Prod.dist_eq, max_lt_iff]
          exact ⟨(dist_pi_lt_iff hε).mpr (fun i => by simpa [Real.dist_eq] using ht i) |>.trans_le
              ((min_le_left _ _).trans (min_le_left _ _)),
            by simpa [Real.dist_eq] using hs.trans_le ((min_le_left _ _).trans (min_le_left _ _))⟩
        have hHts := hball_H hdistH
        let emb : (Fin 3 → ℝ) → (Fin 4 → ℝ) := fun c => ![c 0 + c 1 * t 0, c 1 * t 1, c 1 * t 2 + c 2, c 1 * t 3 + c 2 * s]
        let ret : (Fin 4 → ℝ) → (Fin 3 → ℝ) := fun v => ![v 0 - (v 1 / t 1) * t 0, v 1 / t 1, v 2 - (v 1 / t 1) * t 2]
        have hret_emb (c : Fin 3 → ℝ) : ret (emb c) = c := by
          ext i; fin_cases i <;> simp [emb, ret, mul_div_cancel_right₀ _ ht1_pos.ne']
        have hemb_eq (c : Fin 3 → ℝ) :
            c 0 • (1 : Mat) + c 1 • M + c 2 • (Y' + s • D') = L * leafMatrix T (emb c ᵥ* R) := by
          rw [← hleaf_T']
          simp only [leafMatrix, T', M, emb, Fin.sum_univ_four, Matrix.cons_val_zero,
            Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons,
            Matrix.tail_cons]; module
        have hemb_ker (c : Fin 3 → ℝ) : Φ (t, s) (emb c ᵥ* R) = 0 := by
          simp only [Φ, LinearMap.coe_toContinuousLinearMap', LinearMap.coe_mk, AddHom.coe_mk,
            Matrix.vecMul_vecMul, Matrix.mul_nonsing_inv R (isUnit_iff_ne_zero.mpr hR_det),
            Matrix.vecMul_one, emb, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
            Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]; ring
        have hemb_ne (c : Fin 3 → ℝ) (hc : c ≠ 0) : emb c ᵥ* R ≠ 0 := fun h0 => by
          have hv : emb c = 0 := Matrix.mulVec_injective_of_det_ne_zero
            (show R.transpose.det ≠ 0 by simpa using hR_det)
            (by rw [Matrix.mulVec_transpose, Matrix.mulVec_zero]; exact h0)
          exact hc (by rw [← hret_emb c, hv]; ext i; fin_cases i <;> simp [ret])
        refine ⟨?_, ?_⟩
        · obtain ⟨S_ts, hSts⟩ := hHts.1
          refine ⟨S_ts.image (fun q => ret (q ᵥ* R⁻¹)), fun c hc hd => ?_⟩
          rw [hemb_eq c, Matrix.det_mul] at hd
          obtain ⟨q, hqS, α, hα⟩ := hSts _ (hemb_ker c) (hemb_ne c hc) ((mul_eq_zero.mp hd).resolve_left hL_det)
          refine ⟨ret (q ᵥ* R⁻¹), Finset.mem_image.mpr ⟨q, hqS, rfl⟩, α, ?_⟩
          have hinv := congrArg (fun v => v ᵥ* R⁻¹) hα
          rw [Matrix.vecMul_vecMul, Matrix.mul_nonsing_inv R (isUnit_iff_ne_zero.mpr hR_det),
            Matrix.vecMul_one, Matrix.smul_vecMul] at hinv
          rw [← hret_emb c, hinv]; ext i; fin_cases i <;> simp [ret] <;> ring
        · intro c hc hd
          rw [hemb_eq c, Matrix.det_mul] at hd
          rw [hemb_eq c, rank_mul_left_eq _ _ hL_det]
          exact hHts.2 _ (hemb_ker c) (hemb_ne c hc) ((mul_eq_zero.mp hd).resolve_left hL_det)
      let M' := spectralBlocks a' b' c' d'; let A' := P⁻¹ * Y' * P; let D_P := P⁻¹ * D' * P
      let S4 : Tensor3 ℝ 4 4 4 := fun i => ![1, M, Y', D'] i
      let R_t : Mat := !![1, 0, 0, 0; t 0, t 1, t 2, t 3; 0, 0, 1, 0; 0, 0, 0, 1]
      have hRt_det : R_t.det ≠ 0 := by
        rw [Matrix.det_succ_row_zero]
        simp [R_t, Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove]
        exact ht1_pos.ne'
      have hrel_t : ∀ k : Fin 4, S4 k = ∑ j, R_t k j • T' j := by
        intro k; fin_cases k <;> simp [S4, M, leafMatrix, T', R_t, Fin.sum_univ_four]
      have hspan_S4 : Submodule.span ℝ (Set.range S4) = Submodule.span ℝ (Set.range T') := by
        apply le_antisymm
        · refine Submodule.span_le.mpr ?_; rintro _ ⟨k, rfl⟩
          rw [hrel_t k]; exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)
        · refine Submodule.span_le.mpr ?_; rintro _ ⟨k, rfl⟩
          rw [← slice_equiv_inv_sum' T' S4 R_t hRt_det hrel_t k]
          exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)
      have hnot8' : ¬ HasRankLe (fun i : Fin 4 => ![1, M', A', D_P] i) 8 := by
        intro h8'; apply hnot8_T'
        have hPP : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
        have hundo (B : Mat) : P * (P⁻¹ * B * P) * P⁻¹ = B := by
          simp only [Matrix.mul_assoc, hPP, Matrix.mul_one]
          rw [← Matrix.mul_assoc P P⁻¹, hPP, Matrix.one_mul]
        have h8_S4 : HasRankLe S4 8 := by
          convert hasRankLe_mul_right P⁻¹ (hasRankLe_mul_left P h8') using 1
          funext i; fin_cases i
          · simp [S4, hPP]
          · simpa [S4, M', ← hconj] using (hundo M).symm
          · simpa [S4, A'] using (hundo Y').symm
          · simpa [S4, D_P] using (hundo D').symm
        convert hasRankLe_slice_map R_t⁻¹ h8_S4 using 1
        funext k; exact (slice_equiv_inv_sum' T' S4 R_t hRt_det hrel_t k).symm
      have hex_pos' : ∃ X Y Z U : ℝ, 0 < pfaffian (skewForm (quadricOmega X Y Z U) A') := by
        have htr (h : Fin 4 → ℝ) :
            ∃ X Y Z U : ℝ, pfaffian (skewForm (quadricOmega X Y Z U) A') =
              P.det * pfaffian (skewForm (hankelNumerator M w₁ h) Y') := by
          have hH := (hankel_symmetrizer_parametrization M w₁).1 h
          let Ω' := P.transpose * hankelNumerator M w₁ h * P
          have hPinv : P * P⁻¹ = 1 := Matrix.mul_nonsing_inv P (isUnit_iff_ne_zero.mpr hP)
          have hΩ'_symm : Ω'.IsSymm := by
            dsimp only [Ω']; change (P.transpose * hankelNumerator M w₁ h * P).transpose =
              P.transpose * hankelNumerator M w₁ h * P
            simp [Matrix.transpose_mul, hH.1.eq, Matrix.mul_assoc]
          have hΩ'_M' : Ω' * M' = M'.transpose * Ω' := by
            dsimp only [Ω', M']; rw [← hconj]; simp only [Matrix.transpose_mul, Matrix.mul_assoc]
            rw [← Matrix.mul_assoc P P⁻¹, hPinv, Matrix.one_mul, ← Matrix.mul_assoc (hankelNumerator M w₁ h),
              hH.2, Matrix.mul_assoc, ← Matrix.mul_assoc (P⁻¹)ᵀ Pᵀ, ← Matrix.transpose_mul, hPinv,
              Matrix.transpose_one, Matrix.one_mul]
          have hq := spectral_symmetrizer_eq_quadricOmega a' b' c' d' hb' hd' hne' Ω' hΩ'_symm hΩ'_M'
          have hsk : skewForm Ω' A' = P.transpose * skewForm (hankelNumerator M w₁ h) Y' * P := by
            dsimp [Ω', A', skewForm]
            simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.transpose_mul, Matrix.mul_assoc]
            congr 1
            · rw [← Matrix.mul_assoc P P⁻¹, hPinv, Matrix.one_mul]
            · rw [← Matrix.mul_assoc (P⁻¹)ᵀ Pᵀ, ← Matrix.transpose_mul, hPinv, Matrix.transpose_one, Matrix.one_mul]
          refine ⟨Ω' 0 0, Ω' 0 1, Ω' 2 2, Ω' 2 3, ?_⟩
          rw [← hq, hsk]; exact pfaffian_congruence_aux P _ (skewForm_transpose _ Y' hH.1.eq)
        obtain ⟨Xa, Ya, Za, Ta, ha⟩ := htr h_pos
        obtain ⟨Xb, Yb, Zb, Tb, hb_eq⟩ := htr h_neg
        have hmul_neg : pfaffian (skewForm (quadricOmega Xa Ya Za Ta) A') *
            pfaffian (skewForm (quadricOmega Xb Yb Zb Tb) A') < 0 := by
          rw [ha, hb_eq]
          rw [show P.det * pfaffian (skewForm (hankelNumerator M w₁ h_pos) Y') *
              (P.det * pfaffian (skewForm (hankelNumerator M w₁ h_neg) Y')) =
              P.det ^ 2 * (pfaffian (skewForm (hankelNumerator M w₁ h_pos) Y') *
                pfaffian (skewForm (hankelNumerator M w₁ h_neg) Y')) by ring]
          exact mul_neg_of_pos_of_neg (sq_pos_of_ne_zero hP) hprod_t
        by_cases hpa : 0 < pfaffian (skewForm (quadricOmega Xa Ya Za Ta) A')
        · exact ⟨Xa, Ya, Za, Ta, hpa⟩
        · exact ⟨Xb, Yb, Zb, Tb, by nlinarith⟩
      obtain ⟨Xp, Yp, Zp, Tp, hpos'⟩ := hex_pos'
      obtain ⟨hc12_t, hc21_t⟩ := hcross_t a' b' c' d' P hb' hd' hne' hP hconj
      have hfin_s' (s : ℝ) (hs : |s| < ε) : HasFiniteRank3SingularLocus M' (A' + s • D_P) := by
        have hA_eq : A' + s • D_P = P⁻¹ * (Y' + s • D') * P := by
          dsimp [A', D_P]; simp [Matrix.mul_add, Matrix.add_mul]
        dsimp only [M']; rw [hA_eq, ← hconj]; exact hasFiniteRank3SingularLocus_conj M (Y' + s • D') P hP (hfin_ts s hs)
      have hnet' := semidefinite_indefinite_pfaffian_imp_net_rank_le_one
        a' b' c' d' hb' hd' hne' A' D_P hc12_t hc21_t ε hε hfin_s' Xp Yp Zp Tp hpos' hnot8'
      change PersistentPfaffianNet.PfaffianNetRankLeOneAt (Submodule.span ℝ (Set.range T')) M
      apply persistentNetAt_conj hP
      have hconj_M : P⁻¹ * M * P = M' := hconj
      have hmap_eq : (Submodule.span ℝ (Set.range T')).map (conjLin P) =
          Submodule.span ℝ (Set.range (fun i : Fin 4 => ![1, M', A', D_P] i)) := by
        rw [← hspan_S4, Submodule.map_span]; congr 1; ext Z
        simp only [Set.mem_image, Set.mem_range, exists_exists_eq_and]
        constructor <;> (rintro ⟨i, rfl⟩; refine ⟨i, ?_⟩; fin_cases i <;>
          simp [S4, conjLin, M', A', D_P, hconj_M, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hP)])
      rw [hmap_eq, hconj_M]; exact hnet'
    refine ⟨L, hL_det, ?_, persistentBox_of_slice_equiv (fun k => L * T k) T' R hR_det hrel hbox_T'⟩
    have h1 : (1 : Mat) = ∑ j, R 0 j • (L * T j) := hrel 0
    rw [h1]; exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)

/-- **R63 §§7.1–7.3 (packaged Leaf S dichotomy)**: any tensor satisfying
`IsLeafSExteriorDoublePoint T` either has `HasRankLe T 8` or admits a normalized
open-box rank-≤-1 Pfaffian net (`PersistentPfaffianNet.PfaffianNetRankLeOneOnBox`). -/
public theorem leafS_hasRankLe_eight_or_persistent_pfaffian_net
    (T : Tensor3 ℝ 4 4 4) (hS : IsLeafSExteriorDoublePoint T) :
    HasRankLe T 8 ∨
      ∃ L : Mat, L.det ≠ 0 ∧
        (1 : Mat) ∈ Submodule.span ℝ (Set.range (fun k => L * T k)) ∧
        PersistentPfaffianNet.PfaffianNetRankLeOneOnBox (fun k => L * T k) := by
  obtain ⟨φ₀, x₀, p₀, hφ₀, hnbhd, hdet₀, hx₀, hp₀, hx₀_det, hp₀_det, hno_other, hquad⟩ := hS
  exact leafS_exterior_double_point_hasRankLe_eight_or_persistent_pfaffian_net
    T φ₀ hφ₀ hnbhd hdet₀ x₀ p₀ hx₀ hp₀ hx₀_det hp₀_det hno_other hquad

/-- **R63 §§7.1–7.3 Global Leaf S Closure (via Theorem K)**:
composing `leafS_hasRankLe_eight_or_persistent_pfaffian_net` with any Theorem K closure
sending normalized open-box Pfaffian-net persistence to `HasRankLe · 8` yields
`HasRankLe T 8` unconditionally. -/
public theorem leafS_hasRankLe_eight_of_theoremK
    (T : Tensor3 ℝ 4 4 4) (hS : IsLeafSExteriorDoublePoint T)
    (hK : ∀ T' : Tensor3 ℝ 4 4 4,
      (1 : Mat) ∈ Submodule.span ℝ (Set.range T') →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T' → HasRankLe T' 8) :
    HasRankLe T 8 := by
  rcases leafS_hasRankLe_eight_or_persistent_pfaffian_net T hS with h8 | ⟨L, hL, h1, hbox⟩
  · exact h8
  · have hLT8 := hK (fun k => L * T k) h1 hbox
    convert hasRankLe_mul_left L⁻¹ hLT8 using 1
    funext k; simp [← Matrix.mul_assoc, Matrix.nonsing_inv_mul L (isUnit_iff_ne_zero.mpr hL)]

/-- **Direct composition with `TheoremKSealed.theoremK_persistent_pfaffian_net_hasRankLe_eight`**:
any `IsLeafSExteriorDoublePoint T` whose persistent Pfaffian net branch enters a
`TheoremKRegime` satisfies `HasRankLe T 8`. -/
public theorem leafS_hasRankLe_eight_of_theoremK_regime
    (T : Tensor3 ℝ 4 4 4) (hS : IsLeafSExteriorDoublePoint T)
    (hreg : ∀ T' : Tensor3 ℝ 4 4 4,
      (1 : Mat) ∈ Submodule.span ℝ (Set.range T') →
      PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T' → TheoremKRegime T') :
    HasRankLe T 8 :=
  leafS_hasRankLe_eight_of_theoremK T hS fun T' h1 hbox =>
    theoremK_persistent_pfaffian_net_hasRankLe_eight T' (hreg T' h1 hbox)

end Maxrank444.Real.Div443
