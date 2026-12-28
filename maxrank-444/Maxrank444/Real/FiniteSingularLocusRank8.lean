module

public import Maxrank444.Real.DivisionDeltaDichotomy
import Mathlib.Tactic

/-!
# R35 Theorems: Finite Singular Locus and Triple Transfer

Formalizes key results from the R35 programme:

- **Theorem 3 Step 0 (Skew-Border Lemma)**: a 3×3 skew-symmetric real matrix has
  determinant zero; consequently `V.det * U.det = 0` whenever `Vᵀ U` is
  skew-symmetric, so at least one of `V`, `U` has a nontrivial kernel.

- **Theorem 1 (Rotation Identity)**: the Möbius covariance passes from
  `UniversalSimpleRootRank8` require no division hypothesis on the four-space;
  `IsDivisionTriple` is preserved, `uFactor` transforms covariantly, and
  `etaInfinity` is strictly negative at f₃-zeros where `U ≠ 0`.

- **Theorem 2 (Triple Transfer)**: if `V = ⟨1, M, A, D⟩` with
  `M = spectralBlocks a b c d` (`0 < b`, `0 < d`, `a ≠ c ∨ b ≠ d`),
  `IsDivisionTriple M A`, `pfaffian4 (skewForm Ω A) = 0`, and
  `pfaffianBilinear (skewForm Ω A) (skewForm Ω D) ≠ 0`, then `HasRankLe 8`.
  Division of the **three-space** `⟨1, M, A⟩` suffices — no invertibility
  assumption on the fourth direction `D` is needed.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.Div443
open Matrix

set_option maxRecDepth 4096
set_option maxHeartbeats 800000

/-! ### Part 1: Skew-Border Lemma (R35 Theorem 3, Step 0) -/

/-- A 3×3 skew-symmetric real matrix has determinant zero. This follows from
`det(A) = det(Aᵀ) = det(-A) = (-1)³ det(A) = -det(A)`. -/
public theorem det_skewSymm_fin3 (A : Matrix (Fin 3) (Fin 3) ℝ)
    (hA : A.transpose = -A) : A.det = 0 := by
  have h : (-A).det = A.det := by rw [← hA]; exact Matrix.det_transpose A
  rw [Matrix.det_neg, show Fintype.card (Fin 3) = 3 from rfl] at h
  linarith

/-- If the product `Vᵀ U` of two 3×3 real matrices is skew-symmetric,
then `det(V) * det(U) = 0`. -/
public theorem skewBorder_det_eq_zero (V U : Matrix (Fin 3) (Fin 3) ℝ)
    (hskew : (V.transpose * U).transpose = -(V.transpose * U)) :
    V.det * U.det = 0 := by
  have h := det_skewSymm_fin3 (V.transpose * U) hskew
  rw [Matrix.det_mul, Matrix.det_transpose] at h
  exact h

/-- Corollary: at least one of `V`, `U` has a nontrivial kernel when
their product `Vᵀ U` is skew-symmetric. -/
public theorem skewBorder_singular (V U : Matrix (Fin 3) (Fin 3) ℝ)
    (hskew : (V.transpose * U).transpose = -(V.transpose * U)) :
    V.det = 0 ∨ U.det = 0 :=
  mul_eq_zero.mp (skewBorder_det_eq_zero V U hskew)

/-! ### Part 2: Rotation Identity (R35 Theorem 1) -/

/-- **Rotation Identity, part (a)**: The division-triple property is preserved
under Möbius slice change. This is `mobius_isDivisionTriple` from
`UniversalSimpleRootRank8`, stated as a named corollary. -/
public theorem rotation_preserves_divisionTriple
    (M A : Mat) (a_m b_m c_m d_m : ℝ) (hdet : a_m * d_m - b_m * c_m = 1)
    (hNdet : (c_m • M + d_m • (1 : Mat)).det ≠ 0)
    (hdiv : IsDivisionTriple M A) :
    IsDivisionTriple ((a_m • M + b_m • 1) * (c_m • M + d_m • 1)⁻¹)
      (A * (c_m • M + d_m • 1)⁻¹) :=
  mobius_isDivisionTriple M A a_m b_m c_m d_m hdet hNdet hdiv

/-- **Rotation Identity, part (b)**: The uFactor transforms covariantly under
Möbius slice change, by a factor of `det(N)⁻¹`. -/
public theorem rotation_covariance_uFactor
    (M Ω A : Mat) (a_m b_m c_m d_m : ℝ) (w : Vec)
    (hdet : a_m * d_m - b_m * c_m = 1)
    (hΩ : Ω.transpose = Ω)
    (hMΩ : Ω * M = M.transpose * Ω)
    (hNdet : (c_m • M + d_m • (1 : Mat)).det ≠ 0) :
    let N := c_m • M + d_m • 1
    uFactor ((a_m • M + b_m • 1) * N⁻¹) (Ω * N⁻¹) ((c_m • M + d_m • 1) *ᵥ w)
      (incidenceVector (Ω * N⁻¹) (A * N⁻¹) ((c_m • M + d_m • 1) *ᵥ w)) =
      N.det⁻¹ * uFactor M Ω w (incidenceVector Ω A w) :=
  mobius_uFactor_covariance M Ω A a_m b_m c_m d_m w hdet hΩ hMΩ hNdet

/-- **Rotation Identity, part (c)**: At f₃-zeros with nonzero U, the
etaInfinity invariant is strictly negative — using only `IsDivisionTriple`,
not `IsDivisionFourSpace`. -/
public theorem rotation_eta_neg_of_divisionTriple (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (Ω A : Mat) (hdiv : IsDivisionTriple (spectralBlocks a b c d) A)
    (w x : Vec)
    (hc : (realKrylov (spectralBlocks a b c d) w).det ≠ 0)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0)
    (h1 : (Ω *ᵥ w) ⬝ᵥ (spectralBlocks a b c d *ᵥ w) = 0)
    (hx : (Ω *ᵥ w) ⬝ᵥ x = 0)
    (h3 : divisionCoefficients (spectralBlocks a b c d) A w 3 = 0)
    (hU : uFactor (spectralBlocks a b c d) Ω w x ≠ 0) :
    etaInfinity (spectralBlocks a b c d) Ω A w x < 0 :=
  division_eta_neg_of_f3_zero_U_ne_zero a b c d hb hd hne Ω A hdiv w x hc h0 h1 hx h3 hU

/-! ### Part 3: Triple Transfer (R35 Theorem 2) — local helpers -/

private theorem spectralBlocks_det' (α β γ δ : ℝ) :
    (spectralBlocks α β γ δ).det = (α ^ 2 + β ^ 2) * (γ ^ 2 + δ ^ 2) := by
  rw [Matrix.det_succ_row_zero]
  simp [spectralBlocks, Fin.sum_univ_succ, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove]
  ring

private theorem spectralBlocks_no_real_eigenvalue' (a b c d : ℝ)
    (hb : 0 < b) (hd : 0 < d) (r : ℝ) :
    (spectralBlocks a b c d - r • 1).det ≠ 0 := by
  have heq : spectralBlocks a b c d - r • 1 = spectralBlocks (a - r) b (c - r) d := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [spectralBlocks]
  rw [heq, spectralBlocks_det']; positivity

private def mobiusDenom' (a b c_m d_m : ℝ) : ℝ :=
  (c_m * a + d_m) ^ 2 + c_m ^ 2 * b ^ 2

private theorem mobiusDenom_pos' (a b c_m d_m : ℝ) (hb : 0 < b)
    (hcd : c_m ≠ 0 ∨ d_m ≠ 0) : 0 < mobiusDenom' a b c_m d_m := by
  unfold mobiusDenom'
  rcases hcd with hc | hd
  · positivity
  · by_cases hc : c_m = 0
    · simp only [hc, zero_mul, zero_add, zero_pow two_ne_zero, add_zero]; positivity
    · positivity

private theorem etaInfinity_eq_realC3Eta' (M Ω A : Mat) (w x : Vec)
    (hΩ : Ω.transpose = Ω)
    (h0 : (Ω *ᵥ w) ⬝ᵥ w = 0) (h1 : (Ω *ᵥ w) ⬝ᵥ (M *ᵥ w) = 0) :
    etaInfinity M Ω A w x = realC3Eta M Ω A w x := by
  have hrow : w ᵥ* Ω = Ω *ᵥ w := by rw [← Matrix.mulVec_transpose, hΩ]
  have hR (y : Vec) : recurrenceColumns M Ω w y = realC3R M Ω w y := by
    ext i j
    fin_cases j <;> simp [recurrenceColumns, realC3R, hrow, h0, h1]
  have hT : TInfinity M Ω A w x = realC3Leading M Ω A w x := by
    simp only [TInfinity, Rw, realC3Leading, hR]
  simp only [etaInfinity, realC3Eta, hT]

private theorem skew_mul_volumeDual' (S : Mat) (hS : S.transpose = -S) :
    S * volumeDual S = -(pfaffian4 S) • (1 : Mat) := by
  have hs (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
  have hd (i : Fin 4) : S i i = 0 := by linarith [hs i i]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [volumeDual, pfaffian4, pfaffian, Matrix.mul_apply,
      Fin.sum_univ_four, hd, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3] <;> ring

set_option maxHeartbeats 1600000 in
private theorem trace_volumeDual_mul' (S T : Mat)
    (_hS : S.transpose = -S) (hT : T.transpose = -T) :
    (volumeDual S * T).trace = -4 * pfaffianBilinear S T := by
  have h2 (i j : Fin 4) : T j i = -T i j := congrFun (congrFun hT i) j
  have hd2 (i : Fin 4) : T i i = 0 := by linarith [h2 i i]
  simp [volumeDual, pfaffianBilinear, Matrix.trace, Matrix.diag, Matrix.mul_apply,
    Fin.sum_univ_four, hd2,
    h2 0 1, h2 0 2, h2 0 3, h2 1 2, h2 1 3, h2 2 3]
  ring

set_option maxHeartbeats 6400000 in
private theorem volumeDual_plucker_of_pfaffian_zero' (S : Mat) (hpf : pfaffian4 S = 0)
    (i j a b : Fin 4) :
    volumeDual S i j * volumeDual S a b =
      volumeDual S i a * volumeDual S j b - volumeDual S i b * volumeDual S j a := by
  change S 0 1 * S 2 3 - S 0 2 * S 1 3 + S 0 3 * S 1 2 = 0 at hpf
  fin_cases i <;> fin_cases j <;> fin_cases a <;> fin_cases b <;>
    simp [volumeDual] <;>
    first | linear_combination hpf | linear_combination -hpf | ring

set_option maxHeartbeats 1600000 in
private theorem volumeDual_rank2_factorization' (S : Mat)
    (hS : S.transpose = -S) (hSne : S ≠ 0) (hpf : pfaffian4 S = 0) :
    ∃ (e₁ e₂ : Vec) (ρ : ℝ), ρ ≠ 0 ∧
      S *ᵥ e₁ = 0 ∧ S *ᵥ e₂ = 0 ∧
      volumeDual S = ρ • (vecMulVec e₁ e₂ - vecMulVec e₂ e₁) := by
  have hVne : volumeDual S ≠ 0 := by
    intro h0
    apply hSne
    have hs (i j : Fin 4) : S j i = -S i j := congrFun (congrFun hS i) j
    have hd (i : Fin 4) : S i i = 0 := by linarith [hs i i]
    have h01 : S 0 1 = 0 := by simpa [volumeDual] using congrFun (congrFun h0 2) 3
    have h02 : S 0 2 = 0 := by
      have := congrFun (congrFun h0 1) 3; simp [volumeDual] at this; exact this
    have h03 : S 0 3 = 0 := by simpa [volumeDual] using congrFun (congrFun h0 1) 2
    have h12 : S 1 2 = 0 := by simpa [volumeDual] using congrFun (congrFun h0 0) 3
    have h13 : S 1 3 = 0 := by
      have := congrFun (congrFun h0 0) 2; simp [volumeDual] at this; exact this
    have h23 : S 2 3 = 0 := by simpa [volumeDual] using congrFun (congrFun h0 0) 1
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [hd, hs 0 1, hs 0 2, hs 0 3, hs 1 2, hs 1 3, hs 2 3,
        h01, h02, h03, h12, h13, h23]
  have hex : ∃ a b : Fin 4, volumeDual S a b ≠ 0 := by
    by_contra! hall; apply hVne; ext a b; exact hall a b
  obtain ⟨a, b, hab⟩ := hex
  let e₁ : Vec := fun i => volumeDual S i a
  let e₂ : Vec := fun i => volumeDual S i b
  let ρ : ℝ := (volumeDual S a b)⁻¹
  have hSV : S * volumeDual S = 0 := by
    rw [skew_mul_volumeDual' S hS, hpf, neg_zero, zero_smul]
  refine ⟨e₁, e₂, ρ, inv_ne_zero hab, ?_, ?_, ?_⟩
  · ext i; simpa [e₁, Matrix.mul_apply, mulVec, dotProduct]
      using congrFun (congrFun hSV i) a
  · ext i; simpa [e₂, Matrix.mul_apply, mulVec, dotProduct]
      using congrFun (congrFun hSV i) b
  · ext i j
    simp only [Matrix.smul_apply, Matrix.sub_apply, vecMulVec_apply, smul_eq_mul, e₁, e₂, ρ]
    rw [← volumeDual_plucker_of_pfaffian_zero' S hpf i j a b,
      mul_comm (volumeDual S i j), inv_mul_cancel_left₀ hab]

set_option maxHeartbeats 1600000 in
private theorem pfaffianBilinear_of_volumeDual_factor' (S T : Mat) (e₁ e₂ : Vec) (ρ : ℝ)
    (hS : S.transpose = -S) (hT : T.transpose = -T)
    (hV : volumeDual S = ρ • (vecMulVec e₁ e₂ - vecMulVec e₂ e₁)) :
    2 * pfaffianBilinear S T = ρ * (e₁ ⬝ᵥ (T *ᵥ e₂)) := by
  have htr1 := trace_volumeDual_mul' S T hS hT
  have h2 (i j : Fin 4) : T j i = -T i j := congrFun (congrFun hT i) j
  have hd2 (i : Fin 4) : T i i = 0 := by linarith [h2 i i]
  have htr2 : (volumeDual S * T).trace = -2 * ρ * (e₁ ⬝ᵥ (T *ᵥ e₂)) := by
    rw [hV]
    simp [Matrix.trace, Matrix.diag, Matrix.mul_apply, vecMulVec_apply,
      mulVec, dotProduct, Fin.sum_univ_four, hd2,
      h2 0 1, h2 0 2, h2 0 3, h2 1 2, h2 1 3, h2 2 3]
    ring
  linarith

private theorem slice_undo_left2' (M A D N : Mat) (a_m b_m c_m d_m : ℝ)
    (hdet : a_m * d_m - b_m * c_m = 1) (hNdet : N.det ≠ 0)
    (hN : N = c_m • M + d_m • 1)
    (h : HasRankLe (fun i : Fin 4 =>
      ![1, (a_m • M + b_m • 1) * N⁻¹, A * N⁻¹, D * N⁻¹] i) 8) :
    HasRankLe (fun i : Fin 4 => ![1, M, A, D] i) 8 := by
  have hrank_N := hasRankLe_mul_right N h
  let R : Mat := !![a_m, -c_m, 0, 0; -b_m, d_m, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]
  have hrank_final := hasRankLe_slice_map R hrank_N
  convert hrank_final using 1
  have hNinvN : N⁻¹ * N = 1 := Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr hNdet)
  have hMN : (a_m • M + b_m • 1) * N⁻¹ * N = a_m • M + b_m • 1 := by
    rw [Matrix.mul_assoc, hNinvN, Matrix.mul_one]
  have hAN : A * N⁻¹ * N = A := by rw [Matrix.mul_assoc, hNinvN, Matrix.mul_one]
  have hDN : D * N⁻¹ * N = D := by rw [Matrix.mul_assoc, hNinvN, Matrix.mul_one]
  ext k i j
  fin_cases k
  · simp [Fin.sum_univ_four, R, hMN, hAN, hDN]
    rw [hN]; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
    linear_combination ((1 : Mat) i j) * (-hdet)
  · simp [Fin.sum_univ_four, R, hMN, hAN, hDN]
    rw [hN]; simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
    linear_combination (M i j) * (-hdet)
  · simp [Fin.sum_univ_four, R, hAN]
  · simp [Fin.sum_univ_four, R, hDN]

/-! ### Part 3: Triple Transfer main theorem -/

set_option maxHeartbeats 3200000 in
/-- **R35 Theorem 2 (Triple Transfer)**: if `M = spectralBlocks a b c d` is a
simple 0R + 2C slice and `IsDivisionTriple M A` holds for the **three-space**
`⟨1, M, A⟩`, then at any symmetrizer `Ω` where `A` is a simple root of the
pencil Pfaffian (`pfaffian4 (skewForm Ω A) = 0` and
`pfaffianBilinear (skewForm Ω A) (skewForm Ω D) ≠ 0`), the four-slice tensor
`![1, M, A, D]` has real rank at most 8.

No invertibility assumption on the fourth direction `D` is required. -/
public theorem triple_transfer_hasRankLe_eight
    (a b c d : ℝ) (hb : 0 < b) (hd : 0 < d) (hne : a ≠ c ∨ b ≠ d)
    (A D : Mat) (hdiv : IsDivisionTriple (spectralBlocks a b c d) A)
    (X Y Z T : ℝ)
    (hpfA : pfaffian4 (skewForm (quadricOmega X Y Z T) A) = 0)
    (hB : pfaffianBilinear (skewForm (quadricOmega X Y Z T) A)
      (skewForm (quadricOmega X Y Z T) D) ≠ 0) :
    HasRankLe (fun i : Fin 4 => ![1, spectralBlocks a b c d, A, D] i) 8 := by
  let M := spectralBlocks a b c d
  let Ω := quadricOmega X Y Z T
  change pfaffianBilinear (skewForm Ω A) (skewForm Ω D) ≠ 0 at hB
  have hS_ne : skewForm Ω A ≠ 0 := fun h0 => hB (by simp [pfaffianBilinear, h0])
  have hXYZT : X ≠ 0 ∨ Y ≠ 0 ∨ Z ≠ 0 ∨ T ≠ 0 := by
    by_contra! hz
    apply hS_ne
    have hΩ0 : Ω = 0 := by
      ext i j; fin_cases i <;> fin_cases j <;> simp [Ω, quadricOmega, hz]
    simp [skewForm, hΩ0]
  obtain ⟨hc12, hc21⟩ := division_crossBlocks_det_ne_zero a b c d A hdiv
  obtain ⟨hXY, hZT, _, _⟩ :=
    division_quadric_zero_det_pos A hc12 hc21 X Y Z T hXYZT hpfA
  have hΩ_symm : Ω.transpose = Ω := (quadricOmega_symmetrizes a b c d X Y Z T).1
  have hMΩ : Ω * M = M.transpose * Ω := (quadricOmega_symmetrizes a b c d X Y Z T).2
  obtain ⟨w, hw1, hw2, hw0, hw1_null, hUw⟩ :=
    exists_real_null_uFactor_ne_zero_of_skew_ne_zero a b c d X Y Z T
      hb hd hne hXY hZT (skewForm Ω A) (skewForm_transpose Ω A hΩ_symm) hS_ne
  have hwc : (realKrylov M w).det ≠ 0 := by
    rw [spectral_realKrylov_det]
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero hb.ne' hd.ne') hw1.ne') hw2.ne')
      (spectralDiscriminant_pos a b c d hb hd hne).ne'
  have hp23 := division_p2_p3_ne_zero M A hdiv w hwc
  let p₂ := divisionCoefficients M A w 2
  let p₃ := divisionCoefficients M A w 3
  let α := p₂ + M.trace * p₃
  let β := p₃
  have hαβ_pos : 0 < α ^ 2 + β ^ 2 := by
    rcases hp23 with h2 | h3
    · by_cases h3' : p₃ = 0
      · exact add_pos_of_pos_of_nonneg
          (sq_pos_of_ne_zero (by simpa [α, h3'] using h2)) (sq_nonneg _)
      · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero h3')
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero h3)
  let c_m := -β
  let d_m := α
  let a_m := α / (α ^ 2 + β ^ 2)
  let b_m := β / (α ^ 2 + β ^ 2)
  have hdet_m : a_m * d_m - b_m * c_m = 1 := by
    dsimp [a_m, b_m, c_m, d_m]; field_simp [hαβ_pos.ne']; ring
  have hcd : c_m ≠ 0 ∨ d_m ≠ 0 := by
    by_contra! h; rw [h.1, h.2] at hdet_m; norm_num at hdet_m
  let N := c_m • M + d_m • 1
  let M' := (a_m • M + b_m • 1) * N⁻¹
  let Ω' := Ω * N⁻¹
  let A' := A * N⁻¹
  let D' := D * N⁻¹
  let u := N *ᵥ w
  obtain ⟨_, hNdet_pos, hNinv⟩ := mobiusN_det_and_inv a b c d c_m d_m hb hd hcd
  have hNdet : N.det ≠ 0 := hNdet_pos.ne'
  change N⁻¹ = _ at hNinv
  obtain ⟨hΩ'_eq, hX'Y', hZ'T'⟩ :=
    mobius_omega_covariance a b c d X Y Z T c_m d_m hb hd hcd hXY hZT
  change Ω' = _ at hΩ'_eq
  obtain ⟨hM'_eq, hb', hd', hne'⟩ :=
    mobius_M_covariance a b c d a_m b_m c_m d_m hb hd hne hdet_m
  change M' = _ at hM'_eq
  have hNΩ : N.transpose * Ω = Ω * N := by
    simp only [N, Matrix.transpose_add, Matrix.transpose_smul, Matrix.transpose_one,
      Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
      Matrix.one_mul, Matrix.mul_one, hMΩ]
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
  change (Ω' *ᵥ u) ⬝ᵥ u = 0 at hu0
  change (Ω' *ᵥ u) ⬝ᵥ (M' *ᵥ u) = 0 at hu1
  have hUu : uFactor M' Ω' u (incidenceVector Ω' A' u) ≠ 0 := by
    rw [mobius_uFactor_covariance M Ω A a_m b_m c_m d_m w hdet_m hΩ_symm hMΩ hNdet]
    exact mul_ne_zero (inv_ne_zero hNdet) hUw
  have hp3' : divisionCoefficients M' A' u 3 = 0 := by
    rw [mobius_divisionCoefficients_3 a b c d a_m b_m c_m d_m hb hd hdet_m A w hwc]
    change N.det * (c_m * p₂ + (d_m + c_m * M.trace) * p₃) = 0
    have hkill : c_m * p₂ + (d_m + c_m * M.trace) * p₃ = 0 := by
      dsimp [c_m, d_m, α, β]; ring
    rw [hkill, mul_zero]
  have hdivA' : IsDivisionTriple M' A' :=
    mobius_isDivisionTriple M A a_m b_m c_m d_m hdet_m hNdet hdiv
  have huc : (realKrylov M' u).det ≠ 0 := by
    rw [hM'_eq, spectral_realKrylov_det]
    have hu1_norm : u 0 ^ 2 + u 1 ^ 2 =
        mobiusDenom' a b c_m d_m * (w 0 ^ 2 + w 1 ^ 2) := by
      simp [u, N, M, spectralBlocks, mobiusDenom', mulVec, dotProduct,
        Fin.sum_univ_four]; ring
    have hu2_norm : u 2 ^ 2 + u 3 ^ 2 =
        mobiusDenom' c d c_m d_m * (w 2 ^ 2 + w 3 ^ 2) := by
      simp [u, N, M, spectralBlocks, mobiusDenom', mulVec, dotProduct,
        Fin.sum_univ_four]; ring
    rw [hu1_norm, hu2_norm]
    exact mul_ne_zero
      (mul_ne_zero
        (mul_ne_zero
          (mul_ne_zero hb'.ne' hd'.ne')
          (mul_pos (mobiusDenom_pos' a b c_m d_m hb hcd) hw1).ne')
        (mul_pos (mobiusDenom_pos' c d c_m d_m hd hcd) hw2).ne')
      (spectralDiscriminant_pos _ _ _ _ hb' hd' hne').ne'
  have hη_inf : etaInfinity M' Ω' A' u (incidenceVector Ω' A' u) < 0 := by
    have h := division_eta_neg_of_f3_zero_U_ne_zero _ _ _ _ hb' hd' hne' Ω' A'
      (by rwa [← hM'_eq]) u (incidenceVector Ω' A' u)
      (by rwa [← hM'_eq]) hu0 (by rwa [← hM'_eq])
      (incidenceVector_null Ω' A' u) (by rwa [← hM'_eq]) (by rwa [← hM'_eq])
    rwa [← hM'_eq] at h
  have hΩ'_symm : Ω'.transpose = Ω' := by
    rw [hΩ'_eq]; exact (quadricOmega_symmetrizes 0 0 0 0 _ _ _ _).1
  have hΩ'_det : Ω'.det ≠ 0 := by
    rw [hΩ'_eq, quadricOmega_det]; exact (mul_pos hX'Y' hZ'T').ne'
  have hM'_self : M'.transpose * Ω' = Ω' * M' := by
    rw [hΩ'_eq, hM'_eq]; exact (quadricOmega_symmetrizes _ _ _ _ _ _ _ _).2.symm
  have hM'_no_real : ∀ r : ℝ, (M' - r • 1).det ≠ 0 := by
    rw [hM'_eq]; exact spectralBlocks_no_real_eigenvalue' _ _ _ _ hb' hd'
  have hη_c3 : realC3Eta M' Ω' A' u (incidenceVector Ω' A' u) < 0 := by
    rwa [← etaInfinity_eq_realC3Eta' M' Ω' A' u (incidenceVector Ω' A' u) hΩ'_symm hu0 hu1]
  have hSA'_ne : skewForm Ω' A' ≠ 0 := fun h0 => hB' (by simp [pfaffianBilinear, h0])
  obtain ⟨e₁, e₂, ρ, hρ_ne, he₁, he₂, hV_fact⟩ :=
    volumeDual_rank2_factorization' (skewForm Ω' A')
      (skewForm_transpose Ω' A' hΩ'_symm) hSA'_ne hpfA'
  have htrans : e₁ ⬝ᵥ (skewForm Ω' D' *ᵥ e₂) ≠ 0 := by
    have hp := pfaffianBilinear_of_volumeDual_factor' (skewForm Ω' A') (skewForm Ω' D')
      e₁ e₂ ρ (skewForm_transpose Ω' A' hΩ'_symm) (skewForm_transpose Ω' D' hΩ'_symm) hV_fact
    intro hz; rw [hz, mul_zero] at hp; exact hB' (by linarith)
  have hinc_eq : incidenceVector Ω' A' u =
      ρ • (((Ω' *ᵥ u) ⬝ᵥ e₂) • e₁ - ((Ω' *ᵥ u) ⬝ᵥ e₁) • e₂) := by
    unfold incidenceVector
    rw [hV_fact, Matrix.smul_mulVec, Matrix.sub_mulVec,
      vecMulVec_mulVec, vecMulVec_mulVec]
    simp only [op_smul_eq_smul, dotProduct_comm (Ω' *ᵥ u)]
  have hη_e : realC3Eta M' Ω' A' u
      (((Ω' *ᵥ u) ⬝ᵥ e₂) • e₁ - ((Ω' *ᵥ u) ⬝ᵥ e₁) • e₂) < 0 := by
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
  exact slice_undo_left2' M A D N a_m b_m c_m d_m hdet_m hNdet rfl hrank'

/-! ### Part 4: Axiom verification -/


end Maxrank444.Real.Div443
