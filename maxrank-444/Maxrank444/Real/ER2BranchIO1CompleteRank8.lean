module
public import Maxrank444.Real.ER2BranchIO1NilpotentBoundaryTheorem
public import Maxrank444.Real.ER2BranchIO1NonzeroHClosureRank8
/-! The two half charts, including their nilpotent boundaries. -/
@[expose] public section
noncomputable section
namespace Maxrank444.Real.ER2.O1.NilpotentBoundary
open Matrix Polynomial Filter
open scoped Topology
set_option backward.isDefEq.respectTransparency false
set_option maxRecDepth 8000
set_option maxHeartbeats 4000000
private theorem continuing_interpolant
    (G : ℝ → Matrix (Fin 4) (Fin 4) ℝ) (u v : ℝ → Fin 4 → ℝ)
    (hG : ContinuousAt G 0) (hu : ContinuousAt u 0) (hv : ContinuousAt v 0)
    (hk : (Div443.realKrylov (G 0) (u 0)).det ≠ 0) :
    ContinuousAt (fun e => Div443.krylovOperator (G e) (u e) (v e)) 0 := by
  have hK : ContinuousAt (fun e => Div443.realKrylov (G e) (u e)) 0 := by
    unfold Div443.realKrylov
    fun_prop
  have hi : ContinuousAt (fun e => (Div443.realKrylov (G e) (u e))⁻¹) 0 :=
    (continuousAt_matrix_inv _ (by
      rw [show (Ring.inverse : ℝ → ℝ) = Inv.inv from funext Ring.inverse_eq_inv]
      exact continuousAt_inv₀ hk)).comp hK
  unfold Div443.krylovOperator
  fun_prop
private theorem continuing_frame (x g t z e : ℝ) (ell : Fin 4 → ℝ)
    (hk : kappa x g t e ≠ 0)
    (hs : ell ⬝ᵥ vectorEps x g t z e ≠ 0)
    (hp : polarization (omegaEps x g t e) ≠ 0) :
    ∃ k a b : Fin 4 → ℝ,
      skew A (omegaEps x g t e) *ᵥ k = 0 ∧ ell ⬝ᵥ a = 0 ∧ ell ⬝ᵥ b = 0 ∧
      Matrix.det (![vectorEps x g t z e,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) ≠ 0 ∧
      a ⬝ᵥ (skew A (omegaEps x g t e) *ᵥ b) ≠ 0 ∧
      k ⬝ᵥ (skew D (omegaEps x g t e) *ᵥ vectorEps x g t z e) ≠ 0 := by
  let v := vectorEps x g t z e
  let K := skew A (omegaEps x g t e)
  let L := skew D (omegaEps x g t e)
  let k : Fin 4 → ℝ := ![0,1,0,0]
  let a : Fin 4 → ℝ := ![0,0,1,0]
  let b : Fin 4 → ℝ := ![0,0,0,1]
  have hK : K.transpose = -K := by
    simp [K, skew, Matrix.transpose_sub, Matrix.transpose_mul, omegaEps_symmetric]
  have hL : L.transpose = -L := by
    simp [L, skew, Matrix.transpose_sub, Matrix.transpose_mul, omegaEps_symmetric]
  have hv : K *ᵥ v = 0 := vectorEps_kernel x g t z e hk
  have hkk : K *ᵥ k = 0 := by
    rw [show K = _ from omegaEps_skew_shape x g t e]
    ext i
    fin_cases i <;> simp [k, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  refine ⟨DoubleJordan.projectToHyperplane ell v k,
    DoubleJordan.projectToHyperplane ell v a, DoubleJordan.projectToHyperplane ell v b,
    DoubleJordan.projectToHyperplane_kernel K ell v k hv hkk,
    DoubleJordan.projectToHyperplane_pairing ell v a hs,
    DoubleJordan.projectToHyperplane_pairing ell v b hs, ?_, ?_, ?_⟩
  · rw [DoubleJordan.projected_frame_det]
    rw [Matrix.det_succ_row_zero (n := 3)]
    norm_num [v, vectorEps, k, a, b, Matrix.det_fin_three, Fin.sum_univ_succ,
      Matrix.submatrix_apply, Fin.succAbove]
  · rw [DoubleJordan.projected_skew_pairing K ell v a b hK hv]
    simpa [K, a, b, Matrix.mulVec, dotProduct, Fin.sum_univ_four] using (show skew A (omegaEps x g t e) 2 3 ≠ 0 from hk)
  · change DoubleJordan.projectToHyperplane ell v k ⬝ᵥ (L *ᵥ v) ≠ 0
    have hz := DoubleJordan.skew_self_pairing_zero L hL v
    simp only [DoubleJordan.projectToHyperplane, sub_dotProduct, smul_dotProduct,
      hz, smul_zero, sub_zero]
    have he : k ⬝ᵥ (L *ᵥ v) = -polarization (omegaEps x g t e)/kappa x g t e := by
      have hdiag : L 1 1 = 0 := by
        have hh := congrFun (congrFun hL 1) 1
        change L 1 1 = -L 1 1 at hh
        linarith
      have hl (i j) : L j i = -L i j := congrFun (congrFun hL i) j
      change _ = -(Div443.pfaffian (K+L)-Div443.pfaffian K-Div443.pfaffian L)/_
      rw [show K = _ from omegaEps_skew_shape x g t e]
      simp [v, vectorEps, k, Div443.pfaffian, Matrix.mulVec, dotProduct,
        Fin.sum_univ_four, hl 0 1, hdiag]
      field_simp
      ring
    rw [he]; exact div_ne_zero (neg_ne_zero.mpr hp) hk
/-- Positive-discriminant normal forms have rank at most eight. -/
private theorem positive_hasRankLe_eight (x g : ℝ) (hpos : 0 < discriminant x g) :
    HasRankLe (tensor x g) 8 := by
  obtain ⟨t, _, hr, ht, hd⟩ := exists_shift x g hpos
  obtain ⟨z, _, hz, hf, hs⟩ := exists_vector_chart x g t ht
  let Om := omegaEps x g t
  let u := uStarEps x g t z
  let v := vectorEps x g t z
  let G (h e : ℝ) := DoubleJordan.feedbackPath (shifted x g t) (Om e) (u e) h
  let Q (h e : ℝ) := DoubleJordan.residualPath (shifted x g t) A (Om e) (u e) (v e) h
  let lam := Real.sqrt (d x g t)
  have hlam : 0 < lam := Real.sqrt_pos.mpr hd
  have hu0 : (Div443.realKrylov (shifted x g t) (u 0)).det ≠ 0 := by
    rw [show u 0 = uStar x g t z from uStarEps_zero x g t z, uStar_krylov_det]
    exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ hr) (pow_ne_zero _ ht)) (pow_ne_zero _ hf)
  have hsign (a : ℝ) (ha : a^2-d x g t ≠ 0) :
      ∀ᶠ h in 𝓝 (0 : ℝ), 0 < (G h 0).charpoly.eval a := by
    have hc : Continuous (fun h => (G h 0).charpoly.eval a) := by
      simp only [Matrix.eval_charpoly]
      exact (continuous_const.sub (DoubleJordan.continuous_feedbackPath _ _ _)).matrix_det
    apply hc.continuousAt.eventually (isOpen_Ioi.mem_nhds _)
    simpa [G, DoubleJordan.feedbackPath_zero, shifted_charpoly] using sq_pos_of_ne_zero ha
  have hall := (hsign (-2*lam) (by nlinarith [Real.sq_sqrt hd.le])).and
    ((hsign 0 (by linarith)).and (hsign (2*lam) (by nlinarith [Real.sq_sqrt hd.le])))
  have hcyu := DoubleJordan.eventually_feedbackPath_cyclic (shifted x g t) (Om 0) (u 0) (u 0) hu0
  have hcyv := DoubleJordan.eventually_feedbackPath_cyclic (shifted x g t) (Om 0) (u 0) (v 0)
    (by simpa [v, vectorEps_zero] using vector_cyclic x g t z hr ht hf)
  have hres := eventually_uStar_residual_roots x g t z hr ht hf
  have hpick : ∀ᶠ h in 𝓝[>] (0 : ℝ), 0 < h ∧
      (Div443.realKrylov (G h 0) (u 0)).det ≠ 0 ∧
      (Div443.realKrylov (G h 0) (v 0)).det ≠ 0 ∧
      (0 < (G h 0).charpoly.eval (-2*lam) ∧ 0 < (G h 0).charpoly.eval 0 ∧
        0 < (G h 0).charpoly.eval (2*lam)) ∧
      ∃ a b c : ℝ, a < b ∧ b < c ∧ (Q h 0).charpoly / X = (X-C a)*(X-C b)*(X-C c) := by
    filter_upwards [self_mem_nhdsWithin, hcyu.filter_mono nhdsWithin_le_nhds,
      hcyv.filter_mono nhdsWithin_le_nhds, hall.filter_mono nhdsWithin_le_nhds,
      hres.filter_mono nhdsWithin_le_nhds] with h hh hu hv hsg hrs
    exact ⟨hh, hu, hv, hsg, by simpa [Q, u, v, uStarEps_zero, vectorEps_zero] using hrs⟩
  obtain ⟨h, hh, hku, hkv, hsg, a, b, c, hab, hbc, hfac⟩ := hpick.exists
  have hOm : Continuous (Om) := by unfold Om omegaEps; fun_prop
  have hU : ContinuousAt u 0 := continuousAt_uStarEps x g t z hr
  have hV : ContinuousAt v 0 := continuousAt_vectorEps x g t z hr
  have hG : ContinuousAt (G h) 0 := by unfold G DoubleJordan.feedbackPath; fun_prop
  have hK (w : ℝ → Fin 4 → ℝ) (hw : ContinuousAt w 0) :
      ContinuousAt (fun e => (Div443.realKrylov (G h e) (w e)).det) 0 := by
    unfold Div443.realKrylov
    fun_prop
  have hQ : ContinuousAt (Q h) 0 := by
    have hi := continuing_interpolant (G h) u v hG hU hV hku
    have hiA := continuing_interpolant (G h) u (fun e => A *ᵥ v e) hG hU (by fun_prop) hku
    change ContinuousAt (fun e => Div443.krylovOperator (G h e) (u e) (v e)*A -
      Div443.krylovOperator (G h e) (u e) (A *ᵥ v e)) 0
    fun_prop
  have hvne (e : ℝ) : v e ≠ 0 := by
    intro he
    have he0 := congrFun he 0
    norm_num [v, vectorEps] at he0
  have hdet (e : ℝ) : (Q h e).det = 0 :=
    DoubleJordan.residualPath_det_eq_zero _ _ _ _ _ (hvne e) h
  have hcoeff (k : ℕ) (hk : k ≤ 4) :=
    (DoubleJordan.continuous_charpoly_coeff_four k hk).continuousAt.comp hQ
  have hdisc : 0 < DoubleJordan.cubicDiscriminant
      ((Q h 0).charpoly.coeff 3) ((Q h 0).charpoly.coeff 2) ((Q h 0).charpoly.coeff 1) := by
    have he := DoubleJordan.charpoly_div_X_cubic (Q h 0) (hdet 0)
    rw [hfac] at he
    have hexp : (X-C a)*(X-C b)*(X-C c) =
        (X^3-C (a+b+c)*X^2+C (a*b+a*c+b*c)*X-C (a*b*c) : ℝ[X]) := by
      simp only [map_add, map_mul]; ring
    rw [hexp] at he
    have h0 := congrArg (fun p : ℝ[X] => p.coeff 0) he
    have h1 := congrArg (fun p : ℝ[X] => p.coeff 1) he
    have h2 := congrArg (fun p : ℝ[X] => p.coeff 2) he
    simp only [coeff_add, coeff_sub, coeff_C_mul_X_pow, coeff_C_mul_X, coeff_X_pow, coeff_C] at h0 h1 h2
    norm_num at h0 h1 h2
    have hdid : DoubleJordan.cubicDiscriminant
        ((Q h 0).charpoly.coeff 3) ((Q h 0).charpoly.coeff 2) ((Q h 0).charpoly.coeff 1) =
        (b-a)^2*(c-b)^2*(c-a)^2 := by
      rw [← h0, ← h1, ← h2]
      unfold DoubleJordan.cubicDiscriminant
      ring
    rw [hdid]; exact mul_pos (mul_pos (sq_pos_of_pos (sub_pos.mpr hab))
      (sq_pos_of_pos (sub_pos.mpr hbc))) (sq_pos_of_pos (sub_pos.mpr (hab.trans hbc)))
  have hQR := eventually_residual_factorization_allow_zero (Q h)
    (fun e => (Q h e).charpoly.coeff 3) (fun e => (Q h e).charpoly.coeff 2)
    (fun e => (Q h e).charpoly.coeff 1) hdet
    (fun e => DoubleJordan.charpoly_div_X_cubic _ (hdet e))
    (hcoeff 3 (by omega)) (hcoeff 2 (by omega)) (hcoeff 1 (by omega)) hdisc
  have hE (a : ℝ) : ContinuousAt (fun e => (G h e).charpoly.eval a) 0 := by
    simp only [Matrix.eval_charpoly]
    exact (continuous_id.matrix_det).continuousAt.comp (continuousAt_const.sub hG)
  obtain ⟨hnm, hnp⟩ := uStar_secular_neg x g t z hr ht hd hf
  have hn (a : ℝ) (ha : a^2 = d x g t)
      (hq : (Div443.secularPolynomial (shifted x g t) (uStar x g t z)
        (Om 0 *ᵥ uStar x g t z)).eval a < 0) : (G h 0).charpoly.eval a < 0 := by
    dsimp only [G]
    rw [DoubleJordan.feedbackPath_charpoly _ _ _ _ _ (shifted_charpoly x g t)]
    simpa [DoubleJordan.feedbackPolynomial, u, uStarEps_zero, ha] using mul_neg_of_pos_of_neg hh hq
  have hev : ∀ᶠ e in 𝓝[>] (0 : ℝ), HasRankLe
      (fun i : Fin 4 => ![1,shifted x g t,A,D] i) 8 := by
    filter_upwards [(hK u hU).eventually_ne hku |>.filter_mono nhdsWithin_le_nhds,
      (hK v hV).eventually_ne hkv |>.filter_mono nhdsWithin_le_nhds,
      hQR.filter_mono nhdsWithin_le_nhds,
      (eventually_sigmaEps_ne_zero x g t z hr hz hs).filter_mono nhdsWithin_le_nhds,
      (eventually_kappa_ne_zero x g t hr).filter_mono nhdsWithin_le_nhds,
      (eventually_omegaEps_det_ne_zero x g t hr).filter_mono nhdsWithin_le_nhds,
      eventually_polarization_ne_zero x g t hr ht,
      ((hE (-2*lam)).eventually (isOpen_Ioi.mem_nhds hsg.1)).filter_mono nhdsWithin_le_nhds,
      ((hE 0).eventually (isOpen_Ioi.mem_nhds hsg.2.1)).filter_mono nhdsWithin_le_nhds,
      ((hE (2*lam)).eventually (isOpen_Ioi.mem_nhds hsg.2.2)).filter_mono nhdsWithin_le_nhds,
      ((hE (-lam)).eventually (isOpen_Iio.mem_nhds (hn _ (by simpa using Real.sq_sqrt hd.le) hnm))).filter_mono nhdsWithin_le_nhds,
      ((hE lam).eventually (isOpen_Iio.mem_nhds (hn _ (Real.sq_sqrt hd.le) hnp))).filter_mono nhdsWithin_le_nhds]
      with e hu hv hqr hsig hkap hOm0 hpol hl hm hrp hmn hpl
    obtain ⟨r0,r1,r2,r3,_,h0,h1,h1',h2,h2',h3,_,he0,he1,he2,he3⟩ :=
      DoubleJordan.four_roots_of_alternating_signs (G h e).charpoly
        (-2*lam) (-lam) 0 lam (2*lam) (by linarith) (by linarith)
        hlam (by linarith) hl hmn hm hpl hrp
    let mu : Fin 4 → ℝ := ![r0,r1,r2,r3]
    have hmu : Function.Injective mu := by
      intro i j hij
      fin_cases i <;> fin_cases j <;> simp [mu] at hij ⊢ <;> linarith only [h0,h1,h1',h2,h2',h3,hij]
    let delta := Real.sqrt h
    let scale := 1/(delta*sigmaEps x g t z e)
    have hd0 : delta ≠ 0 := ne_of_gt (Real.sqrt_pos.mpr hh)
    have hsc : scale ≠ 0 := one_div_ne_zero (mul_ne_zero hd0 hsig)
    have hF : shifted x g t - vecMulVec (delta • u e) (Om e *ᵥ (delta • u e)) = G h e :=
      DoubleJordan.sqrt_feedback_identity _ _ _ h hh
    have hnorm : (Om e *ᵥ (delta • u e)) ⬝ᵥ (scale • v e) = 1 :=
      DoubleJordan.sqrt_feedback_normalization _ _ _ h hh hsig
    obtain ⟨k,a,b,hker,ha,hb,hframe,hab,htv⟩ := continuing_frame x g t z e
      (Om e *ᵥ (delta • u e)) hkap (by
        rw [Matrix.mulVec_smul, smul_dotProduct]
        exact mul_ne_zero hd0 hsig) hpol
    have hframe' : Matrix.det (![scale • v e,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) ≠ 0 := by
      have he : Matrix.det (![scale • v e,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) =
          scale * Matrix.det (![v e,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) := by
        simp only [Matrix.det_succ_row_zero (n := 3), Matrix.cons_val_zero,
          Pi.smul_apply, smul_eq_mul]
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro i hi
        have hsub : Matrix.submatrix (![scale • v e,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) Fin.succ i.succAbove =
            Matrix.submatrix (![v e,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) Fin.succ i.succAbove := by
          ext j k; fin_cases j <;> rfl
        rw [hsub]; ring
      rw [he]; exact mul_ne_zero hsc hframe
    apply DoubleJordan.hasRankLe_eight_of_root_and_frame_data (Om e) (shifted x g t) A D
      (delta • u e) (scale • v e) k mu (omegaEps_symmetric x g t e) hOm0
      (omegaEps_symmetrizes x g t e hr ht).symm hmu
    · rw [hF]
      intro i; fin_cases i <;> assumption
    · rw [hF]; exact DoubleJordan.realKrylov_smul_det_ne_zero _ _ _ hd0 hu
    · rw [hF]; exact DoubleJordan.realKrylov_smul_det_ne_zero _ _ _ hsc hv
    · exact hnorm
    · change skew A (Om e) *ᵥ (scale • v e) = 0
      rw [Matrix.mulVec_smul, vectorEps_kernel x g t z e hkap, smul_zero]
    · exact hker
    · rw [Matrix.mulVec_smul, dotProduct_smul]
      exact mul_ne_zero hsc htv
    · exact ⟨a,b,ha,hb,hframe',hab⟩
    · have he := DoubleJordan.sqrt_feedback_residual_scale (G h e) A (Om e) (u e) (v e) h hh hsig hu
      change Div443.krylovOperator (G h e) (delta • u e) (scale • v e)*A -
        Div443.krylovOperator (G h e) (delta • u e) (A *ᵥ (scale • v e)) =
          (1/(h*sigmaEps x g t z e)) • Q h e at he
      rw [hF, he]
      exact DoubleJordan.residual_factorization_smul (Q h e) _
        (one_div_ne_zero (mul_ne_zero hh.ne' hsig)) (hdet e) hqr
  obtain ⟨_, hfinal⟩ := hev.exists
  convert hasRankLe_slice_map
    (!![1,0,0,0; 0,0,0,1; 0,0,1,0; 0,1,0,-t] : Matrix (Fin 4) (Fin 4) ℝ) hfinal using 1
  funext i
  fin_cases i <;> simp [tensor, shifted, Fin.sum_univ_four]
/-- Every nilpotent normal form, including the two zero-discriminant endpoints. -/
public theorem er2_branchI_o1_nilpotent_normalForm_hasRankLe_eight (x g : ℝ) :
    HasRankLe (tensor x g) 8 := by
  by_cases h0 : x = 0 ∧ g = 0
  · obtain ⟨rfl,rfl⟩ := h0; exact zero_endpoint_hasRankLe_eight
  by_cases h1 : x = 1/2 ∧ g = 0
  · obtain ⟨rfl,rfl⟩ := h1; exact half_endpoint_hasRankLe_eight
  exact positive_hasRankLe_eight x g (discriminant_pos x g h0 h1)
/-- The positive-half nilpotent chart in the original ER2 coordinates. -/
public theorem er2_branchI_o1_nilpotent_hasRankLe_eight (x g : ℝ) :
    HasRankLe (ER2.O1.er2Tensor x g (1/2) (-g)) 8 := by
  let C := S x g * P
  have hc : IsUnit C.det := by norm_num [C, Matrix.det_mul, S_det, P_det]
  have hi := Matrix.mul_nonsing_inv C hc
  have hC : C = !![1-8*x*g+4*(x^2-g^2),1-8*x*g-4*(x^2-g^2),4,-4;
      1+4*(x^2-g^2)+8*x*g,-1+4*(x^2-g^2)-8*x*g,4,4; 2,2,0,0; -2,2,0,0] := by
    ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [C, S, P, Matrix.mul_apply, Fin.sum_univ_four] <;> ring
  have he (i : Fin 4) : ER2.O1.er2Tensor x g (1/2) (-g) i * C = C * tensor x g i := by
    rw [hC]
    fin_cases i <;> simp [ER2.O1.er2Tensor, tensor]
    all_goals ext a b; fin_cases a <;> fin_cases b <;>
      norm_num [ER2.O1.er2Tensor, ER2.O1.er2M, ER2.O1.er2Z, ER2.er2X,
        C, S, P, tensor, A, B, D, Matrix.mul_apply, Fin.sum_univ_four] <;> ring
  have back (i : Fin 4) : C * tensor x g i * C⁻¹ = ER2.O1.er2Tensor x g (1/2) (-g) i := by
    rw [← he, Matrix.mul_assoc, hi, Matrix.mul_one]
  convert hasRankLe_mul_right C⁻¹ (hasRankLe_mul_left C
    (er2_branchI_o1_nilpotent_normalForm_hasRankLe_eight x g)) using 1
  funext i; exact (back i).symm
/-- Reflection carries the positive-half nilpotent chart to the negative half. -/
public theorem er2_branchI_o1_nilpotent_reflected_hasRankLe_eight (x g : ℝ) :
    HasRankLe (ER2.O1.er2Tensor x g (-1/2) g) 8 := by
  let J : Matrix (Fin 4) (Fin 4) ℝ := !![0,-1,0,0; 1,0,0,0; 0,0,0,-1; 0,0,1,0]
  let L : Matrix (Fin 4) (Fin 4) ℝ := !![-1,0,0,0; 0,-1,0,0; 0,0,1,0; 0,0,0,1]
  have hJ (U : Matrix (Fin 4) (Fin 4) ℝ) : J*U*J =
      !![-U 1 1,U 1 0,-U 1 3,U 1 2; U 0 1,-U 0 0,U 0 3,-U 0 2;
        -U 3 1,U 3 0,-U 3 3,U 3 2; U 2 1,-U 2 0,U 2 3,-U 2 2] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [J, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
  have hconst : J*J = -1 ∧ J*ER2.er2X*J = -ER2.er2X := by
    constructor <;> ext i j
    all_goals fin_cases i <;> fin_cases j <;> norm_num [J, ER2.er2X, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four]
  have hslice : J*ER2.O1.er2M (-x) (-g) (1/2) g*J = ER2.O1.er2M x g (-1/2) g ∧
      J*ER2.O1.er2Z (-x) (-g) (1/2) g*J = ER2.O1.er2Z x g (-1/2) g := by
    constructor <;> rw [hJ] <;> ext i j
    all_goals fin_cases i <;> fin_cases j <;> norm_num [ER2.O1.er2M, ER2.O1.er2Z] <;> ring
  have he : ER2.O1.er2Tensor x g (-1/2) g = fun i : Fin 4 =>
      ∑ k : Fin 4, L i k • (J * ER2.O1.er2Tensor (-x) (-g) (1/2) (-(-g)) k * J) := by
    funext i
    fin_cases i <;> simp [ER2.O1.er2Tensor, L, Fin.sum_univ_four, hconst.1, hconst.2]
    · simpa only [one_div] using hslice.1.symm
    · simpa only [one_div] using hslice.2.symm
  rw [he]
  exact hasRankLe_slice_map L (hasRankLe_mul_right J (hasRankLe_mul_left J
    (er2_branchI_o1_nilpotent_hasRankLe_eight (-x) (-g))))
/-- All of Branch I O1: both half charts and every value of the feedback parameter. -/
public theorem er2_branchI_o1_all_hasRankLe_eight (x g e w : ℝ) (he : |e| = 1/2) :
    HasRankLe (ER2.O1.er2Tensor x g e w) 8 := by
  by_cases hh : w+2*g*e ≠ 0
  · exact ER2.O1.abs_half_hasRankLe_eight x g e w he hh
  have hw : w+2*g*e = 0 := not_ne_iff.mp hh
  rcases le_total 0 e with hp | hn
  · rw [abs_of_nonneg hp] at he
    subst e
    have hw' : w = -g := by linarith
    subst w; exact er2_branchI_o1_nilpotent_hasRankLe_eight x g
  · rw [abs_of_nonpos hn] at he
    have he' : e = -1/2 := by linarith
    subst e
    have hw' : w = g := by linarith
    subst w; exact er2_branchI_o1_nilpotent_reflected_hasRankLe_eight x g
end Maxrank444.Real.ER2.O1.NilpotentBoundary
