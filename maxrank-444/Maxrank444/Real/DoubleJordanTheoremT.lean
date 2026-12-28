module

public import Maxrank444.Real.DoubleJordanTheoremTComplete
import Mathlib.Tactic

/-!
Double-Jordan absorption from H1–H6. Coordinate permutations transport the
transverse frame back to the original matrices before residual assembly.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real.DoubleJordan
open Matrix Polynomial Filter
open scoped Topology

private theorem skew_chart (K : Matrix (Fin 4) (Fin 4) ℝ)
    (hK : K.transpose = -K) :
    K = skewCoordinates (K 0 1) (K 0 2) (K 0 3) (K 1 2) (K 1 3) (K 2 3) := by
  have h (i j) : K j i = -K i j := congrFun (congrFun hK i) j
  ext i j
  fin_cases i <;> fin_cases j <;> simp [skewCoordinates] <;>
    linarith [h 0 0, h 1 1, h 2 2, h 3 3, h 0 1, h 0 2, h 0 3, h 1 2, h 1 3, h 2 3]

private theorem pf_square_permute (K : Matrix (Fin 4) (Fin 4) ℝ)
    (hK : K.transpose = -K) (e : Equiv.Perm (Fin 4)) :
    Div443.pfaffian (K.submatrix e e)^2 = Div443.pfaffian K^2 := by
  rw [← Div443.det_eq_pfaffian_sq K hK,
    ← Div443.det_eq_pfaffian_sq (K.submatrix e e) (by
      simpa only [transpose_submatrix, hK] using
        (show (-K).submatrix e e = -(K.submatrix e e) from rfl)),
    Matrix.det_submatrix_equiv_self]

private theorem polar_permute (K L : Matrix (Fin 4) (Fin 4) ℝ)
    (hK : K.transpose = -K) (hL : L.transpose = -L)
    (hz : Div443.pfaffian K = 0)
    (hn : Div443.pfaffian (K+L)-Div443.pfaffian K-Div443.pfaffian L ≠ 0)
    (e : Equiv.Perm (Fin 4)) :
    Div443.pfaffian (K.submatrix e e+L.submatrix e e)-
      Div443.pfaffian (K.submatrix e e)-Div443.pfaffian (L.submatrix e e) ≠ 0 := by
  have hsum := pf_square_permute (K+L) (by simp only [transpose_add, hK, hL]; abel) e
  have hsub := pf_square_permute (K-L) (by simp only [transpose_sub, hK, hL]; abel) e
  have hk := pf_square_permute K hK e
  have hl := pf_square_permute L hL e
  have hid (S T : Matrix (Fin 4) (Fin 4) ℝ) :
      Div443.pfaffian (S-T) = 2*Div443.pfaffian S+2*Div443.pfaffian T-
        Div443.pfaffian (S+T) := by simp [Div443.pfaffian]; ring
  have hk0 : Div443.pfaffian (K.submatrix e e) = 0 := by nlinarith [sq_nonneg (Div443.pfaffian (K.submatrix e e))]
  change Div443.pfaffian (K.submatrix e e+L.submatrix e e)^2 = _ at hsum
  change Div443.pfaffian (K.submatrix e e-L.submatrix e e)^2 = _ at hsub
  rw [hid, hid, hk0, hz] at hsub
  intro he
  apply hn
  rw [hk0] at he
  rw [hz]
  nlinarith [sq_nonneg (Div443.pfaffian (K+L)-Div443.pfaffian L)]

private theorem first_pivot_frame (K L : Matrix (Fin 4) (Fin 4) ℝ)
    (v ell : Fin 4 → ℝ) (hK : K.transpose = -K) (hL : L.transpose = -L)
    (hp : K 0 1 ≠ 0) (hz : Div443.pfaffian K = 0) (hv : K *ᵥ v = 0)
    (hs : ell ⬝ᵥ v ≠ 0)
    (hn : Div443.pfaffian (K+L)-Div443.pfaffian K-Div443.pfaffian L ≠ 0) :
    ∃ k a b : Fin 4 → ℝ, K *ᵥ k = 0 ∧ ell ⬝ᵥ a = 0 ∧ ell ⬝ᵥ b = 0 ∧
      Matrix.det (![v,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) ≠ 0 ∧
      a ⬝ᵥ (K *ᵥ b) ≠ 0 ∧ k ⬝ᵥ (L *ᵥ v) ≠ 0 := by
  have hkc := skew_chart K hK
  have hlc := skew_chart L hL
  have hvc : v = kernelChart (K 0 1) (K 0 2) (K 0 3) (K 1 2) (K 1 3) (v 2) (v 3) := by
    have h0 := congrFun hv 0
    have h1 := congrFun hv 1
    rw [hkc] at h0 h1
    simp [Matrix.mulVec, dotProduct, Fin.sum_univ_four, skewCoordinates] at h0 h1
    ext i
    fin_cases i <;> simp [kernelChart]
    · apply (eq_div_iff hp).mpr; linarith
    · apply (eq_div_iff hp).mpr; linarith
  have ht := kernelChart_transverse_frame_general
    (K 0 1) (K 0 2) (K 0 3) (K 1 2) (K 1 3) (K 2 3) (v 2) (v 3)
    (L 0 1) (L 0 2) (L 0 3) (L 1 2) (L 1 3) (L 2 3) ell hp
    (by simpa [Div443.pfaffian] using hz) (by rwa [← hvc])
    (by rwa [← hkc, ← hlc])
  rw [← hkc, ← hlc, ← hvc] at ht
  obtain ⟨k,a,b,hk,_,ha,hb,hd,hab,ht⟩ := ht
  exact ⟨k,a,b,hk,ha,hb,hd,hab,ht⟩

set_option backward.isDefEq.respectTransparency false in
private theorem permuted_frame (K L : Matrix (Fin 4) (Fin 4) ℝ)
    (v ell : Fin 4 → ℝ) (hK : K.transpose = -K) (hL : L.transpose = -L)
    (e : Equiv.Perm (Fin 4)) (hp : K (e 0) (e 1) ≠ 0)
    (hz : Div443.pfaffian K = 0) (hv : K *ᵥ v = 0) (hs : ell ⬝ᵥ v ≠ 0)
    (hn : Div443.pfaffian (K+L)-Div443.pfaffian K-Div443.pfaffian L ≠ 0) :
    ∃ k a b : Fin 4 → ℝ, K *ᵥ k = 0 ∧ ell ⬝ᵥ a = 0 ∧ ell ⬝ᵥ b = 0 ∧
      Matrix.det (![v,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) ≠ 0 ∧
      a ⬝ᵥ (K *ᵥ b) ≠ 0 ∧ k ⬝ᵥ (L *ᵥ v) ≠ 0 := by
  have sk (S : Matrix (Fin 4) (Fin 4) ℝ) (h : S.transpose = -S) :
      (S.submatrix e e).transpose = -(S.submatrix e e) := by
    ext i j; exact congrFun (congrFun h (e i)) (e j)
  have mv (S : Matrix (Fin 4) (Fin 4) ℝ) (x : Fin 4 → ℝ) :
      S.submatrix e e *ᵥ (x ∘ e) = (S *ᵥ x) ∘ e := by
    simp [submatrix_mulVec_equiv, Function.comp_def]
  have pairing (S : Matrix (Fin 4) (Fin 4) ℝ) (x y : Fin 4 → ℝ) :
      (x ∘ e) ⬝ᵥ (S.submatrix e e *ᵥ (y ∘ e)) = x ⬝ᵥ (S *ᵥ y) := by
    rw [mv, comp_equiv_dotProduct_comp_equiv]
  have hz' : Div443.pfaffian (K.submatrix e e) = 0 := by
    have hh := pf_square_permute K hK e
    rw [hz, zero_pow (by decide : 2 ≠ 0)] at hh
    exact eq_zero_of_pow_eq_zero hh
  obtain ⟨k,a,b,hk,ha,hb,hd,hab,ht⟩ := first_pivot_frame
    (K.submatrix e e) (L.submatrix e e) (v ∘ e) (ell ∘ e) (sk K hK) (sk L hL)
    hp hz' (by rw [mv, hv]; rfl) (by rwa [comp_equiv_dotProduct_comp_equiv])
    (polar_permute K L hK hL hz hn e)
  refine ⟨k ∘ e.symm,a ∘ e.symm,b ∘ e.symm,?_,?_,?_,?_,?_,?_⟩
  · ext i
    have hh := congrFun hk (e.symm i)
    simpa [submatrix_mulVec_equiv, Function.comp_def] using hh
  · exact (dotProduct_comp_equiv_symm ell a e).trans ha
  · exact (dotProduct_comp_equiv_symm ell b e).trans hb
  · have heq : Matrix.submatrix (![v,k ∘ e.symm,a ∘ e.symm,b ∘ e.symm] :
        Matrix (Fin 4) (Fin 4) ℝ) id e = ![v ∘ e,k,a,b] := by
      ext i j; fin_cases i <;> simp [Matrix.submatrix_apply, Function.comp_def]
    intro hh
    apply hd
    rw [← heq, Matrix.det_permute', hh, mul_zero]
  · simpa [Function.comp_def] using
      (show (a ∘ e.symm) ⬝ᵥ (K *ᵥ (b ∘ e.symm)) ≠ 0 by
        rw [← pairing]; simpa [Function.comp_def] using hab)
  · rw [← pairing]
    simpa [Function.comp_def] using ht

/-- Double-Jordan absorption for an arbitrary real polynomial direction.
The nonzero pivot and zero Pfaffian express the rank-two condition in H2. -/
public theorem doubleJordan_absorption_hasRankLe_eight
    (M A D Om : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ) (d : ℝ) (q_W : ℝ[X])
    (hOm : Om.transpose = Om) (hOm0 : Om.det ≠ 0) (hM : Om*M = M.transpose*Om)
    (hd : 0 < d) (hchi : M.charpoly = (X^2-C d)^2)
    (hKA_rank2 : ∃ i j : Fin 4, i < j ∧ (Om*A-A.transpose*Om) i j ≠ 0)
    (hpf : Div443.pfaffian (Om*A-A.transpose*Om) = 0)
    (hker : (Om*A-A.transpose*Om) *ᵥ v = 0)
    (hpol : Div443.pfaffian ((Om*A-A.transpose*Om)+(Om*D-D.transpose*Om))-
      Div443.pfaffian (Om*A-A.transpose*Om)-Div443.pfaffian (Om*D-D.transpose*Om) ≠ 0)
    (hv : (Div443.realKrylov M v).det ≠ 0)
    (hm : (Div443.secularPolynomial M v (Om *ᵥ v)).eval (-Real.sqrt d) < 0)
    (hp : (Div443.secularPolynomial M v (Om *ᵥ v)).eval (Real.sqrt d) < 0) :
    let B := interpolationResidual M A v
    let L := nilpotentPart M d * aeval M q_W
    (L*B).charpoly.coeff 2 ≠ 0 → 0 < (L*B).trace^2-4*(L*B).charpoly.coeff 2 →
    (∃ s : ℝ, (B-s • (L*B)).adjugate.trace ≠ 0) →
    HasRankLe (fun i : Fin 4 => ![1,M,A,D] i) 8 := by
  classical
  intro B L hc hgap he
  have hv0 : v ≠ 0 := by
    intro hz
    have hzero := realKrylov_scale_columns M v 0
    simp only [zero_smul] at hzero
    apply hv
    rw [hz, hzero, Matrix.det_zero]
  have hL : L*L = 0 := polynomial_jordanDirection_sq_zero M d q_W hchi
  have hq : aeval M q_W * M = M * aeval M q_W := by
    calc
      _ = aeval M (q_W*X) := by simp
      _ = aeval M (X*q_W) := by rw [mul_comm]
      _ = _ := by simp
  have hLM : L*M = M*L := by
    dsimp [L]
    rw [Matrix.mul_assoc, hq, ← Matrix.mul_assoc, nilpotentPart_commutes, Matrix.mul_assoc]
  have hBv : B *ᵥ v = 0 := interpolationResidual_apply M A v hv
  have hBl : (Om *ᵥ v) ᵥ* B = 0 := by
    have hs := Div443.krylovOperator_selfAdjoint M Om v (A *ᵥ v) hM
    have hb : B.transpose*Om = Om*B-(Om*A-A.transpose*Om) := by
      dsimp [B, interpolationResidual]
      rw [transpose_sub, Matrix.sub_mul, Matrix.mul_sub, hs]
      abel
    rw [← Matrix.mulVec_transpose, Matrix.mulVec_mulVec, hb,
      Matrix.sub_mulVec, ← Matrix.mulVec_mulVec, hBv, Matrix.mulVec_zero, hker, sub_self]
  obtain ⟨s,_,hdisc,he0,hs⟩ := exists_good_s_with_sigma B L Om v hL hOm0 hv0 hBv hBl hc hgap he 0
  let u := cyclicChange L s *ᵥ v
  have hσ : (Om *ᵥ u) ⬝ᵥ v ≠ 0 := by
    rw [dotProduct_comm (Om *ᵥ u) v, Matrix.dotProduct_mulVec,
      ← Matrix.mulVec_transpose, hOm]
    exact hs
  obtain ⟨e,hep⟩ := exists_nonzero_first_pivot Om A hKA_rank2
  rw [skew_commutator_submatrix] at hep
  obtain ⟨k,a,b,hk,ha,hb,hframe,hab,ht⟩ := permuted_frame
    (Om*A-A.transpose*Om) (Om*D-D.transpose*Om) v (Om *ᵥ u)
    (Div443.skewForm_transpose Om A hOm) (Div443.skewForm_transpose Om D hOm)
    e hep hpf hker hσ hpol
  have hu : (Div443.realKrylov M u).det ≠ 0 := by
    rw [cyclicChange_krylov_det M L hL hLM v s]; exact hv
  let R := residualPath M A Om u v
  let q := Div443.secularPolynomial M u (Om *ᵥ u)
  have hend (x : ℝ) (hx : x^2 = d) : q.eval x =
      (Div443.secularPolynomial M v (Om *ᵥ v)).eval x :=
    secularPolynomial_cyclicChange_eval M Om d x s q_W v hM hchi hx
  have hz : R 0 = B-s • (L*B) := residualPath_zero_cyclicChange M A Om L hL hLM v hv s
  let r := fun h : ℝ => 1/(Real.sqrt h*((Om *ᵥ u) ⬝ᵥ v))
  apply hasRankLe_eight_of_one_sided_residual_data M A D Om d hd q
    (by rw [hend _ (by nlinarith [Real.sq_sqrt hd.le])]; exact hm)
    (by rw [hend _ (Real.sq_sqrt hd.le)]; exact hp)
    (fun h => Real.sqrt h • u) (fun h => r h • v) (fun _ => k) R
    (fun h => 1/(h*((Om *ᵥ u) ⬝ᵥ v)))
    (fun h => (R h).charpoly.coeff 3) (fun h => (R h).charpoly.coeff 2)
    (fun h => (R h).charpoly.coeff 1) hOm hOm0 hM.symm
    (continuousAt_residualPath_coeff M A Om u v hu 3 (by omega))
    (continuousAt_residualPath_coeff M A Om u v hu 2 (by omega))
    (continuousAt_residualPath_coeff M A Om u v hu 1 (by omega))
    (by rw [hz]; exact hdisc)
    (by rw [hz, charpoly_coeff_one_eq_neg_trace_adjugate]; exact neg_ne_zero.mpr he0)
    (residualPath_det_eq_zero M A Om u v hv0) (residualPath_charpoly_div_X M A Om u v hv0)
  · filter_upwards [self_mem_nhdsWithin] with h hh
    rw [sqrt_feedback_identity M Om u h hh]
    exact feedbackPath_charpoly M Om u d h hchi
  · filter_upwards [(eventually_cyclicChange_feedback_cyclic M Om L hL hLM v hv s).filter_mono
      nhdsWithin_le_nhds, self_mem_nhdsWithin] with h hcyc hh
    refine ⟨one_div_ne_zero (mul_ne_zero hh.ne' hσ), ?_⟩
    rw [sqrt_feedback_identity M Om u h hh]
    exact sqrt_feedback_residual_scale (feedbackPath M Om u h) A Om u v h hh hσ hcyc.1
  · filter_upwards [(eventually_cyclicChange_feedback_cyclic M Om L hL hLM v hv s).filter_mono
      nhdsWithin_le_nhds, self_mem_nhdsWithin] with h hcyc hh
    have hr : r h ≠ 0 := one_div_ne_zero (mul_ne_zero (Real.sqrt_pos.mpr hh).ne' hσ)
    rw [sqrt_feedback_identity M Om u h hh]
    refine ⟨realKrylov_smul_det_ne_zero _ u _ (Real.sqrt_pos.mpr hh).ne' hcyc.1,
      realKrylov_smul_det_ne_zero _ v _ hr hcyc.2,
      sqrt_feedback_normalization Om u v h hh hσ, ?_, hk, ?_, a,b,?_,?_,?_,hab⟩
    · rw [Matrix.mulVec_smul, hker, smul_zero]
    · rw [Matrix.mulVec_smul, dotProduct_smul]; exact mul_ne_zero hr ht
    · rw [Matrix.mulVec_smul, smul_dotProduct, ha, smul_zero]
    · rw [Matrix.mulVec_smul, smul_dotProduct, hb, smul_zero]
    · have hdrow := Matrix.det_updateRow_smul (![v,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) 0 (r h) v
      have hrow : Matrix.updateRow (![v,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) 0 (r h • v) =
          ![r h • v,k,a,b] := by ext i j; fin_cases i <;> rfl
      have hrow0 : Matrix.updateRow (![v,k,a,b] : Matrix (Fin 4) (Fin 4) ℝ) 0 v =
          ![v,k,a,b] := by ext i j; fin_cases i <;> rfl
      rw [hrow, hrow0] at hdrow
      rw [hdrow]
      exact mul_ne_zero hr hframe

/-- Coordinate permutation preserves the tensor rank bound. -/
public theorem hasRankLe_permuted_slices_iff
    (T : Fin 4 → Matrix (Fin 4) (Fin 4) ℝ) (e : Equiv.Perm (Fin 4)) :
    HasRankLe (fun i => (T i).submatrix e e) 8 ↔ HasRankLe T 8 := by
  constructor
  · rintro ⟨u,v,w,h⟩
    refine ⟨fun l i => u l (e.symm i),fun l i => v l (e.symm i),w,?_⟩
    intro i j k
    simpa [Matrix.submatrix_apply] using h i (e.symm j) (e.symm k)
  · rintro ⟨u,v,w,h⟩
    exact ⟨(fun l i => u l (e i)),(fun l i => v l (e i)),w,fun i j k => h i (e j) (e k)⟩

/-- The constant direction needs only the nonzero adjugate-trace slope. -/
public theorem doubleJordan_absorption_hasRankLe_eight_q1
    (M A D Om : Matrix (Fin 4) (Fin 4) ℝ) (v : Fin 4 → ℝ) (d : ℝ)
    (hOm : Om.transpose = Om) (hOm0 : Om.det ≠ 0) (hM : Om*M = M.transpose*Om)
    (hd : 0 < d) (hchi : M.charpoly = (X^2-C d)^2)
    (hKA_rank2 : ∃ i j : Fin 4, i < j ∧ (Om*A-A.transpose*Om) i j ≠ 0)
    (hpf : Div443.pfaffian (Om*A-A.transpose*Om) = 0)
    (hker : (Om*A-A.transpose*Om) *ᵥ v = 0)
    (hpol : Div443.pfaffian ((Om*A-A.transpose*Om)+(Om*D-D.transpose*Om))-
      Div443.pfaffian (Om*A-A.transpose*Om)-Div443.pfaffian (Om*D-D.transpose*Om) ≠ 0)
    (hv : (Div443.realKrylov M v).det ≠ 0)
    (hm : (Div443.secularPolynomial M v (Om *ᵥ v)).eval (-Real.sqrt d) < 0)
    (hp : (Div443.secularPolynomial M v (Om *ᵥ v)).eval (Real.sqrt d) < 0) :
    let B := interpolationResidual M A v
    let N := nilpotentPart M d
    (N*B).charpoly.coeff 2 ≠ 0 → 0 < (N*B).trace^2-4*(N*B).charpoly.coeff 2 →
    (B.adjugate*N).trace ≠ 0 → HasRankLe (fun i : Fin 4 => ![1,M,A,D] i) 8 := by
  intro B N hc hgap hslope
  apply doubleJordan_absorption_hasRankLe_eight M A D Om v d 1
    hOm hOm0 hM hd hchi hKA_rank2 hpf hker hpol hv hm hp
  · simpa only [map_one, mul_one] using hc
  · simpa only [map_one, mul_one] using hgap
  · simpa only [map_one, mul_one] using exists_e3_ne_zero_q1 M B d hchi hslope

end Maxrank444.Real.DoubleJordan
