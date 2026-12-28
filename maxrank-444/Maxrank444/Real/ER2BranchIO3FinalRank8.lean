module

public import Maxrank444.Real.ER2BranchIO3Theorem
public import Maxrank444.Real.ER2BranchIO1NonzeroHClosureRank8

@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2.O3
open Matrix Polynomial Filter
open scoped Topology
set_option backward.isDefEq.respectTransparency false
set_option maxRecDepth 4000
set_option maxHeartbeats 8000000

private theorem shifted_characteristic (t z : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    (shifted t z).charpoly = (X^2-C ((lam t)^2-z^2))^2 := by
  apply Polynomial.funext
  intro q
  rw [Matrix.eval_charpoly]
  simp [shifted, Me, A, ER2.eigenX, Matrix.scalar_apply, smul_eq_mul,
    Matrix.det_succ_row_zero, Fin.sum_univ_succ, Matrix.submatrix, Fin.succAbove]
  simp only [lam, u11, u12, j11, j21, x21, beta, chartN]
  field_simp [ht.ne', sq_sub_one_ne t ht ht1, (chartN_pos t).ne']
  ring

private theorem second_coefficient (B : Matrix (Fin 4) (Fin 4) ℝ) :
    B.charpoly.coeff 2 = (B.trace^2-(B*B).trace)/2 := by
  simp [Matrix.charpoly, Matrix.charmatrix, Matrix.trace, Matrix.diag,
    Matrix.mul_apply, Matrix.det_succ_row_zero, Fin.sum_univ_succ,
    Matrix.submatrix, Fin.succAbove, Matrix.scalar_apply, Polynomial.coeff_mul,
    Finset.Nat.antidiagonal_eq_map, Finset.sum_range_succ]
  norm_num [Polynomial.coeff_X, Polynomial.coeff_neg, Polynomial.coeff_one]
  ring

private theorem shifted_second_coefficient (t z : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    (shiftedN t z*A t).charpoly.coeff 2 = shiftedCoefficient (e t) (h t) z := by
  rw [o3_shifted_coefficient t z ht, second_coefficient]
  simp [shiftedN, shifted, Me, A, ER2.eigenX, pow_two, Matrix.trace,
    Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply, smul_eq_mul]
  simp only [lam, u11, u12, j11, j21, x21, e, h, beta, chartN]
  field_simp [ht.ne', sq_sub_one_ne t ht ht1, (chartN_pos t).ne']
  ring

private theorem krylov_companion (M : Matrix (Fin 4) (Fin 4) ℝ)
    (u : Fin 4 → ℝ) (d : ℝ) (hc : M.charpoly = (X^2-C d)^2) :
    M*Div443.realKrylov M u = Div443.realKrylov M u*companion d := by
  have hh := Matrix.aeval_self_charpoly M
  rw [hc] at hh
  simp only [map_pow, map_sub, aeval_X, aeval_C, Algebra.algebraMap_eq_smul_one] at hh
  have hi (i : Fin 4) := congrArg (fun B : Matrix (Fin 4) (Fin 4) ℝ => (B *ᵥ u) i) hh
  simp [pow_two, Matrix.mulVec, Matrix.mul_apply, dotProduct, Fin.sum_univ_four] at hi
  ext i j
  fin_cases j <;>
    simp [Div443.realKrylov, companion, pow_succ, Matrix.mul_apply,
      Matrix.mulVec, dotProduct, Fin.sum_univ_four, Matrix.one_apply]
  all_goals first | (solve | ring) |
    (have h := hi i; fin_cases i <;> norm_num [Matrix.one_apply] at h ⊢ <;> linear_combination h)

private theorem inverse_continuous {C : ℝ → Matrix (Fin 4) (Fin 4) ℝ}
    (hC : ContinuousAt C 0) (hc : (C 0).det ≠ 0) :
    ContinuousAt (fun z => (C z)⁻¹) 0 := by
  exact (continuousAt_matrix_inv _ (by
    rw [show (Ring.inverse : ℝ → ℝ) = Inv.inv from funext Ring.inverse_eq_inv]
    exact continuousAt_inv₀ hc)).comp hC

/-- The audited O3 family has real tensor rank at most eight. -/
public theorem er2_branchI_o3_hasRankLe_eight (t x : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    HasRankLe (o3Tensor t x) 8 := by
  obtain ⟨mu, hmu, hpolar, hslope⟩ := exists_base_transverse_weight t x ht ht1
  have hm0 : mu ≠ 0 := by rcases hmu with rfl | rfl <;> norm_num
  have hmp : 0 < mu := by rcases hmu with rfl | rfl <;> norm_num
  let d := fun z : ℝ => (lam t)^2-z^2
  let C := fun z => Div443.realKrylov (shifted t z) (v t mu)
  have hC : ContinuousAt C 0 := by
    dsimp only [C, shifted]
    unfold Div443.realKrylov
    fun_prop
  have hc : (C 0).det ≠ 0 := by simpa [C, shifted] using base_cyclic t mu ht ht1
  have hi := inverse_continuous hC hc
  let U := fun z => transportedHankel (C z) (d z) (((C 0).transpose*Omega t mu*C 0) 0)
  let V := fun z => transportedHankel (C z) (d z) (((C 0).transpose*OmegaDir*C 0) 0)
  have hU : ContinuousAt U 0 := by
    dsimp only [U, transportedHankel]
    unfold hankel moments
    dsimp only [d]
    fun_prop
  have hV : ContinuousAt V 0 := by
    dsimp only [V, transportedHankel]
    unfold hankel moments
    dsimp only [d]
    fun_prop
  have hU0 : U 0 = Omega t mu := by simpa [U, C, d, shifted] using base_moment_matching t mu ht ht1
  have hV0 : V 0 = OmegaDir := by simpa [V, C, d, shifted] using direction_moment_matching t mu ht ht1
  let F := fun z => U z*A t-(A t).transpose*U z
  let G := fun z => V z*A t-(A t).transpose*V z
  have hF : ContinuousAt F 0 := by dsimp [F]; fun_prop
  have hG : ContinuousAt G 0 := by dsimp [G]; fun_prop
  have hsk (z r : ℝ) : (F z+r • G z).transpose = -(F z+r • G z) := by
    have hf := Div443.skewForm_transpose (U z) (A t) (transportedHankel_transpose _ _ _)
    have hg := Div443.skewForm_transpose (V z) (A t) (transportedHankel_transpose _ _ _)
    simpa only [F, G, Div443.skewForm, transpose_add, transpose_smul, smul_neg, neg_add] using congrArg₂ (· + ·) hf (congrArg (r • ·) hg)
  have hF0 : F 0 = K t mu := by simp [F, hU0, K]
  have hlin : Div443.pfaffian (F 0+G 0)-Div443.pfaffian (F 0)-Div443.pfaffian (G 0) ≠ 0 := by
    have he := pfaffian_direction t mu 1
    have hg : Div443.pfaffian (G 0) = 0 := by
      simp [G, hV0, Div443.pfaffian, OmegaDir, A, ER2.eigenX,
        Matrix.mul_apply, Fin.sum_univ_four]
    have hsum : F 0+G 0 = (Omega t mu+(1 : ℝ) • OmegaDir)*A t-
        (A t).transpose*(Omega t mu+(1 : ℝ) • OmegaDir) := by
      simp [F, G, hU0, hV0, Matrix.add_mul, Matrix.mul_add]; abel
    rw [hsum, he, hg, hF0, base_pfaffian t mu ht ht1 hm0]
    simpa using pfaffian_linear_ne t mu ht ht1 hm0
  obtain ⟨rho, u, hr, hr0, hu, hu0, he⟩ := local_skew_kernel_continuation
    hF hG hsk (by rw [hF0]; exact base_pfaffian t mu ht ht1 hm0)
    hlin (by rw [hF0]; exact skew_pivot_ne t mu ht ht1)
  have hu0' : u 0 = v t mu := by simpa [hF0, v] using hu0
  let Om := fun z => U z+rho z • V z
  have hOm : ContinuousAt Om 0 := hU.add (hr.smul hV)
  have hOm0 : Om 0 = Omega t mu := by simp [Om, hr0, hU0]
  have hskew (z : ℝ) : Om z*A t-(A t).transpose*Om z = F z+rho z • G z := by
    simp [Om, F, G, Matrix.add_mul, Matrix.mul_add, smul_sub, sub_add_sub_comm]
  let Cy := fun z => Div443.realKrylov (shifted t z) (u z)
  have hCy : ContinuousAt Cy 0 := by unfold Cy Div443.realKrylov; dsimp [shifted]; fun_prop
  have hcy : (Cy 0).det ≠ 0 := by simpa [Cy, shifted, hu0'] using base_cyclic t mu ht ht1
  have hiu := inverse_continuous hCy hcy
  let B := fun z => DoubleJordan.interpolationResidual (shifted t z) (A t) (u z)
  have hB : ContinuousAt B 0 := by
    unfold B DoubleJordan.interpolationResidual Div443.krylovOperator
    change ContinuousAt (fun z => A t-∑ i : Fin 4, ((Cy z)⁻¹ *ᵥ (A t *ᵥ u z)) i •
      (shifted t z)^i.val) 0
    dsimp [shifted]; fun_prop
  let slope := fun z => ((B z).adjugate*shiftedN t z).trace
  have hsl : ContinuousAt slope 0 := by
    have ha := continuous_id.matrix_adjugate.continuousAt.comp hB
    dsimp [slope, shiftedN, shifted]; unfold Matrix.trace; fun_prop
  have hsl0 : slope 0 ≠ 0 := by simpa [slope, B, shiftedN, shifted, hu0'] using hslope
  let pol := fun z => Div443.pfaffian ((F z+rho z • G z)+
      (Om z*D t x-(D t x).transpose*Om z))-Div443.pfaffian (F z+rho z • G z)-
      Div443.pfaffian (Om z*D t x-(D t x).transpose*Om z)
  have hpol : ContinuousAt pol 0 := by unfold pol Div443.pfaffian; fun_prop
  have hpol0 : pol 0 ≠ 0 := by simpa [pol, hr0, hOm0, hF0] using hpolar
  let sec := fun a z : ℝ =>
    (Div443.secularPolynomial (shifted t z) (u z) (Om z *ᵥ u z)).eval (a*Real.sqrt (d z))
  have hsec (a : ℝ) : ContinuousAt (sec a) 0 := by
    dsimp only [sec]; simp_rw [Div443.eval_secularPolynomial]
    dsimp [shifted, d]; fun_prop
  have hsign : sec (-1) 0 < 0 ∧ sec 1 0 < 0 := by
    obtain ⟨hp, hm⟩ := base_jordan_signs t mu ht ht1 hmp
    rcases le_total 0 (lam t) with hl | hl
    · simpa [sec, shifted, hu0', hOm0, d, Real.sqrt_sq_eq_abs, abs_of_nonneg hl] using And.intro hm hp
    · simpa [sec, shifted, hu0', hOm0, d, Real.sqrt_sq_eq_abs, abs_of_nonpos hl] using And.intro hp hm
  have hev : ∀ᶠ z in 𝓝 (0 : ℝ), (C z).det ≠ 0 ∧ (Om z).det ≠ 0 ∧
      (Cy z).det ≠ 0 ∧ sec (-1) z < 0 ∧ sec 1 z < 0 ∧ pol z ≠ 0 ∧ slope z ≠ 0 ∧
      (F z+rho z • G z) 0 1 ≠ 0 ∧ Div443.pfaffian (F z+rho z • G z) = 0 ∧
      (F z+rho z • G z) *ᵥ u z = 0 := by
    filter_upwards [(continuous_id.matrix_det.continuousAt.comp hC).eventually_ne hc,
      (continuous_id.matrix_det.continuousAt.comp hOm).eventually_ne
        (by change (Om 0).det ≠ (0 : ℝ); rw [hOm0]; exact omega_det_ne t mu ht ht1 hm0),
      (continuous_id.matrix_det.continuousAt.comp hCy).eventually_ne hcy,
      (hsec (-1)).eventually_lt_const hsign.1, (hsec 1).eventually_lt_const hsign.2,
      hpol.eventually_ne hpol0, hsl.eventually_ne hsl0, he] with z hc ho hv hm hp hpz hs hk
    exact ⟨hc, ho, hv, hm, hp, hpz, hs, hk⟩
  obtain ⟨z, ⟨hcz, ho, hv, hm, hp, hpz, hs, hk⟩, _, _, hd, hn⟩ :=
    exists_good_shift_of_eventually t ht ht1 hev
  have hchi := shifted_characteristic t z ht ht1
  have hN : shiftedN t z*shiftedN t z = 0 := DoubleJordan.nilpotentPart_sq_zero _ _ hchi
  have hQ := Div443.krylovOperator_commutes (shifted t z) (shiftedN t z)
    (u z) (A t *ᵥ u z) (DoubleJordan.nilpotentPart_commutes _ _)
  have hcoeff : (shiftedN t z*B z).charpoly.coeff 2 = 16*e t*h t*z-4*z^2 := by
    rw [second_coefficient]
    change (((shiftedN t z*(A t-Div443.krylovOperator _ _ _)).trace)^2-
      ((shiftedN t z*(A t-Div443.krylovOperator _ _ _))*
        (shiftedN t z*(A t-Div443.krylovOperator _ _ _))).trace)/2 = _
    rw [residual_second_trace (shiftedN t z) (A t) _ hN hQ, ← second_coefficient,
      shifted_second_coefficient t z ht ht1, o3_shifted_coefficient t z ht]
  have hsym : (Om z).transpose = Om z := by
    simp only [Om, transpose_add, transpose_smul, transportedHankel_transpose, U, V]
  have hM : Om z*shifted t z = (shifted t z).transpose*Om z :=
    affine_symmetrizes _ _ _ _
      (transportedHankel_symmetrizes _ _ _ _ hcz (krylov_companion _ _ _ hchi))
      (transportedHankel_symmetrizes _ _ _ _ hcz (krylov_companion _ _ _ hchi))
  have hrank := DoubleJordan.doubleJordan_absorption_hasRankLe_eight_q1
    (shifted t z) (A t) (D t x) (Om z) (u z) (d z) hsym ho hM hd hchi
    ⟨0, 1, by decide, by rw [hskew]; exact hk.1⟩
    (by rw [hskew]; exact hk.2.1) (by rw [hskew]; exact hk.2.2)
    (by simpa only [hskew] using hpz) hv
    (by simpa [sec] using hm) (by simpa [sec] using hp)
    (by change (shiftedN t z*B z).charpoly.coeff 2 ≠ 0; rw [hcoeff]; exact hn.ne)
    (by change 0 < (shiftedN t z*B z).trace^2-4*(shiftedN t z*B z).charpoly.coeff 2
        rw [hcoeff]; nlinarith [sq_nonneg (shiftedN t z*B z).trace]) hs
  have hr : HasRankLe (![1, A t, Me t, D t x] : Tensor3 ℝ 4 4 4) 8 := by
    convert hasRankLe_slice_map
      (!![1,0,0,0; 0,0,1,0; 0,1,-z,0; 0,0,0,1] : Matrix (Fin 4) (Fin 4) ℝ) hrank using 1
    funext i; fin_cases i <;> simp [Fin.sum_univ_four, shifted]
  let Q := S t x*P t
  have hq : Q.det ≠ 0 := by simp [Q, Matrix.det_mul, shear_det, frame_det_ne t ht ht1]
  have hinv := Matrix.mul_nonsing_inv Q (isUnit_iff_ne_zero.mpr hq)
  have hX : ER2.er2X*Q = Q*A t := by
    dsimp [Q]
    rw [← Matrix.mul_assoc, shear_intertwines_X, Matrix.mul_assoc, frame_intertwines_A t ht ht1]
    simp only [Matrix.mul_assoc]
  have hY : er2M x (g t) (e t) (w t)*Q = Q*Me t := by
    dsimp [Q]
    rw [← Matrix.mul_assoc, shear_intertwines_M t x ht, Matrix.mul_assoc, frame_intertwines_Me t ht ht1]
    simp only [Matrix.mul_assoc]
  have hZ : er2Z x (g t) (e t) (w t)*Q = Q*D t x := by
    rw [D_eq_fourthSlice t x ht ht1]
    simpa only [Q, Matrix.mul_assoc] using fourthSlice_intertwines t x ht ht1
  have back (E H : Matrix (Fin 4) (Fin 4) ℝ) (hh : E*Q = Q*H) : Q*H*Q⁻¹ = E := by
    rw [← hh, Matrix.mul_assoc, hinv, Matrix.mul_one]
  convert hasRankLe_mul_right Q⁻¹ (hasRankLe_mul_left Q hr) using 1
  funext i; fin_cases i <;> simp [o3Tensor, hinv, back _ _ hX, back _ _ hY, back _ _ hZ]

/-- The same bound in the shared normalized O1 coordinates. -/
public theorem er2_branchI_o3_er2Tensor_hasRankLe_eight
    (t x : ℝ) (ht : 0 < t) (ht1 : t ≠ 1) :
    HasRankLe (O1.er2Tensor x (g t) (e t) (w t)) 8 :=
  er2_branchI_o3_hasRankLe_eight t x ht ht1

end Maxrank444.Real.ER2.O3
