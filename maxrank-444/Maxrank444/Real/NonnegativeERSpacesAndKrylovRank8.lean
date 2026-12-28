module

public import Maxrank444.Real.SingularPlaneTypeIRank8
import all Maxrank444.Real.SingularPlaneTypeIRank8
public import Maxrank444.Real.MaxRankReal443Theorem
public import Maxrank444.Real.RealInvariantPlaneFinal
import Mathlib.Tactic

/-!
Exact certificates from Astra R46, §§2–4, audited in Neon audit 60.
The slice convention is `T k i j`; `mode2 T` evaluates the last coordinate.
All statements include degenerate parameter values.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix
open scoped BigOperators

abbrev V4 := Fin 4 → ℝ
abbrev M4 := Matrix (Fin 4) (Fin 4) ℝ

/-- Equation (14), with frontal coordinates ordered `r,x,y,z`. -/
def nilpotentCompressionTensor (μ ν : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![1, !![0,0,0,0; 0,0,-ν,-μ; 1,0,0,0; 0,0,1,0],
    !![0,0,ν,μ; 0,0,0,0; 0,1,0,0; 0,0,0,0],
    !![0,0,-1,0; 0,0,0,0; 0,0,0,1; 0,0,0,0]]

/-- Mode-2 evaluation in the convention of the report. -/
def nilpotentCompressionMode2 (μ ν : ℝ) (w : V4) : M4 :=
  ∑ j, w j • mode2 (nilpotentCompressionTensor μ ν) j

/-- The nilpotent intertwiner in R46 §3.2. -/
def nilpotentCompressionR (μ ν : ℝ) : M4 :=
  !![0,0,0,0; 0,0,0,0; 1,0,0,0; ν,-μ,0,0]

/-- The companion left intertwiner in R46 §3.2. -/
def nilpotentCompressionL (μ ν : ℝ) : M4 :=
  !![0,0,0,μ; 0,0,0,0; 0,1,0,ν; 0,0,0,0]

/-- The intertwining identity holds at every evaluation vector. -/
public theorem nilpotent_compression_intertwines (μ ν : ℝ) (w : V4) :
    nilpotentCompressionMode2 μ ν w * nilpotentCompressionR μ ν =
      nilpotentCompressionL μ ν * nilpotentCompressionMode2 μ ν w := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [nilpotentCompressionMode2, nilpotentCompressionTensor,
      nilpotentCompressionR, nilpotentCompressionL, mode2, modeB,
      Matrix.mul_apply, Fin.sum_univ_four] <;> ring

/-- Square-zero identity for the intertwiner, including `μ = 0`. -/
public theorem nilpotent_compression_R_square (μ ν : ℝ) :
    nilpotentCompressionR μ ν * nilpotentCompressionR μ ν = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [nilpotentCompressionR, Matrix.mul_apply, Fin.sum_univ_four]

private def inputPlane : (Fin 2 → ℝ) →ₗ[ℝ] V4 where
  toFun x := ![0,0,x 0,x 1]
  map_add' _ _ := by ext i; fin_cases i <;> simp
  map_smul' _ _ := by ext i; fin_cases i <;> simp

private def outputPlane : (Fin 2 → ℝ) →ₗ[ℝ] V4 where
  toFun x := ![x 0,0,x 1,0]
  map_add' _ _ := by ext i; fin_cases i <;> simp
  map_smul' _ _ := by ext i; fin_cases i <;> simp

private theorem inputPlane_injective : Function.Injective inputPlane := by
  intro x y h
  ext i
  fin_cases i
  · exact congrFun h 2
  · exact congrFun h 3

private theorem outputPlane_injective : Function.Injective outputPlane := by
  intro x y h
  ext i
  fin_cases i
  · exact congrFun h 0
  · exact congrFun h 2

/-- R46 (14): a uniform mode-2 invariant-plane certificate. -/
public theorem nilpotent_compression_family14_hasRankLe_eight (μ ν : ℝ) :
    HasRankLe (nilpotentCompressionTensor μ ν) 8 := by
  apply (hasRankLe_mode2_iff _).mp
  apply real_invariant_plane_rank_le_eight
  · refine ⟨![0,1,1,0], (Matrix.isUnit_iff_isUnit_det _).mpr ?_⟩
    apply isUnit_iff_ne_zero.mpr
    norm_num [nilpotentCompressionTensor, mode2, modeB, Fin.sum_univ_four,
      Matrix.det_succ_row_zero, Matrix.det_fin_three, Matrix.submatrix, Fin.succAbove,
      Fin.sum_univ_three, Fin.sum_univ_two]
  · refine ⟨LinearMap.range inputPlane, LinearMap.range outputPlane, ?_, ?_, ?_⟩
    · simpa using (LinearEquiv.ofInjective inputPlane inputPlane_injective).finrank_eq.symm
    · simpa using (LinearEquiv.ofInjective outputPlane outputPlane_injective).finrank_eq.symm
    · intro k _ hv
      obtain ⟨v, rfl⟩ := hv
      refine ⟨![(mode2 (nilpotentCompressionTensor μ ν) k *ᵥ inputPlane v) 0,
        (mode2 (nilpotentCompressionTensor μ ν) k *ᵥ inputPlane v) 2], ?_⟩
      ext i
      fin_cases i <;> fin_cases k <;>
        simp [inputPlane, outputPlane, nilpotentCompressionTensor, mode2, modeB,
          Matrix.mulVec, dotProduct, Fin.sum_univ_four]

/-- The defective complex Jordan generator. -/
def fixedTripleX : M4 :=
  !![0,-1,1,0; 1,0,0,1; 0,0,0,-1; 0,0,1,0]

/-- The fixed second generator. -/
def fixedTripleB : M4 :=
  !![1/2,0,-1,0; 0,1/2,0,1; 1,0,-1/2,0; 0,-1,0,-1/2]

/-- R46 (5), including the previously sealed `v = 0` subfamily. -/
def fixedTripleERD4 (v z k g : ℝ) : M4 :=
  !![-v+z,k,g-v,g+k-v+z; k,-z,g-k-v+z,g;
    -v,0,v-z,k; 0,v,k,z]

/-- The four frontal generators `I,X,B,D(v,z,k,g)`. -/
def fixedTripleERFamily4 (v z k g : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![1, fixedTripleX, fixedTripleB, fixedTripleERD4 v z k g]

private def certificateQ : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, 0, -1, 1; 0, 0, 1, 0; 0, 1, 1, 0; 1, 0, 1, 0]

private def certificateQinv : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0, -1, 0, 1; 0, -1, 1, 0; 0, 1, 0, 0; 1, 1, 0, 0]

private def certificatePsi (v z k : ℝ) : Matrix (Fin 4) (Fin 3) ℝ :=
  !![1, 1, 0; 1, -1, 0; -1/2, -1/2, 1; -k+v-z, -k+z, -v]

private def certificateBeta (v z k : ℝ) : Matrix (Fin 4) (Fin 3) ℝ :=
  !![1, 0, 0; 0, -1, -1; 1/2, 0, 1; -v+z, k, k+z]

private theorem certificate_inverse : certificateQ * certificateQinv = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [certificateQ, certificateQinv, Matrix.mul_apply, Fin.sum_univ_four]

private theorem certificate_inverse_det : certificateQinv.det ≠ 0 := by
  have h := congrArg Matrix.det certificate_inverse
  rw [Matrix.det_mul, Matrix.det_one] at h
  exact fun hz => by rw [hz, mul_zero] at h; norm_num at h

private def planeVector (u : Fin 3 → ℝ) : Fin 4 → ℝ :=
  ![u 0, u 1, -u 2, u 2]

private def mode2Slice (v z k g : ℝ) (y : Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  ∑ j : Fin 4, y j • mode2 (fixedTripleERFamily4 v z k g) j

private theorem certificate_slice (v z k g : ℝ) (u : Fin 3 → ℝ) :
    mode2Slice v z k g (planeVector u) =
      (1 * typeISlice (certificatePsi v z k) (certificateBeta v z k) u *
        certificateQinv)ᵀ := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [mode2Slice, planeVector, fixedTripleERFamily4, fixedTripleX, fixedTripleB,
      fixedTripleERD4, mode2, modeB, typeISlice, crossMat, certificatePsi,
      certificateBeta, certificateQinv, Matrix.mul_apply, Matrix.mulVec,
      dotProduct, Fin.sum_univ_four, Fin.sum_univ_three] <;> ring

/-- R46 §2.3: unrestricted fixed-triple family, including the zero quadruple. -/
public theorem fixedTriple_er_family4_hasRankLe_eight (v z k g : ℝ) :
    HasRankLe (fixedTripleERFamily4 v z k g) 8 := by
  let G := mode2 (fixedTripleERFamily4 v z k g) 2
  let W : Tensor3 ℝ 4 4 4 :=
    ![mode2Slice v z k g (planeVector (Pi.single 0 1)),
      mode2Slice v z k g (planeVector (Pi.single 1 1)),
      mode2Slice v z k g (planeVector (Pi.single 2 1)), G]
  have hW : HasRankLe W 8 := by
    simpa only [W, certificate_slice] using
      singularPlane_typeI_general_transpose_hasRankLe_eight
        1 certificateQinv (by simp) certificate_inverse_det
        (certificatePsi v z k) (certificateBeta v z k) G
  let R : Matrix (Fin 4) (Fin 4) ℝ :=
    !![1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 1; 0, 0, 1, 1]
  apply (hasRankLe_mode2_iff (fixedTripleERFamily4 v z k g)).mp
  convert hasRankLe_slice_map R hW using 1
  ext j i l
  fin_cases j <;>
    simp [R, W, G, mode2Slice, planeVector, Fin.sum_univ_four]

/-- The exceptional generator `C₊` or `C₋` in R46 (6). -/
def fixedTripleERLineC (plus : Bool) : M4 :=
  if plus then
    !![1,-1/2,-1/2,-1; 1/2,-1,-1,-1/2; 0,1,0,1/2; 1,0,-1/2,0]
  else
    !![0,1/2,-1/2,-1; -1/2,0,-1,-1/2; 0,1,-1,-1/2; 1,0,1/2,1]

/-- The two exceptional lines with arbitrary real line coordinate. -/
def fixedTripleERLines (plus : Bool) (u : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![1, fixedTripleX, fixedTripleB, u • fixedTripleERLineC plus]

private def lineComplex (plus : Bool) : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ :=
  let h : ℂ := (Real.sqrt 3 : ℝ) * Complex.I / 2
  if plus then ![1, !![0,1; -1,1+2*h],
    !![1/2+h,0; -1/2+h,-1/2-h], !![0,-1/2-h; -1/2-h,1/2-h]]
  else ![1, !![0,-1; 1,0], !![-1/2-h,1; 0,1/2+h], !![0,1/2+h; 1/2+h,1]]

private def lineLeft (plus : Bool) : M4 :=
  let q := Real.sqrt 3
  if plus then
    !![1,-q/3,0,0; 0,-2*q/3,-1,q/3; 1/2,q/2,0,0; 1,0,-1/2,-q/2]
  else !![1,-q/3,0,0; 0,0,1,-q/3; 0,-2*q/3,0,0; 0,0,0,2*q/3]

private def lineRight (plus : Bool) : M4 :=
  let q := Real.sqrt 3
  if plus then !![1,0,-1/2,0; 0,0,-q/2,0; 0,1,0,1/2; 0,0,0,q/2]
  else !![1,0,0,0; 0,0,-q/2,0; 0,1,0,0; 0,0,0,q/2]

set_option maxHeartbeats 2000000 in
private theorem line_certificate (plus : Bool) :
    (fun k => lineLeft plus * realify₂ (lineComplex plus k) * lineRight plus) =
      if plus then mode3 (fixedTripleERLines true 1)
      else mode2 (fixedTripleERLines false 1) := by
  have hq : Real.sqrt 3 * Real.sqrt 3 = 3 := Real.mul_self_sqrt (by norm_num)
  cases plus <;> ext k i j <;> fin_cases k <;> fin_cases i <;> fin_cases j <;>
    norm_num [lineLeft, lineRight, lineComplex, realify₂, fixedTripleERLines,
      fixedTripleERLineC, fixedTripleX, fixedTripleB, mode2, mode3, modeA, modeB,
      Matrix.mul_apply, Fin.sum_univ_four, Complex.mul_re, Complex.mul_im] <;>
    nlinarith [hq]

/-- R46 §2.4: both exceptional lines, including their common zero endpoint. -/
public theorem fixedTriple_er_lines_hasRankLe_eight (plus : Bool) (u : ℝ) :
    HasRankLe (fixedTripleERLines plus u) 8 := by
  have h := hasRankLe_mul_right (lineRight plus)
    (hasRankLe_mul_left (lineLeft plus) (m2c_universal_rank_le_eight (lineComplex plus)))
  rw [line_certificate] at h
  have hb : HasRankLe (fixedTripleERLines plus 1) 8 := by
    cases plus
    · exact (hasRankLe_mode2_iff _).mp h
    · exact (hasRankLe_mode3_iff _).mp h
  convert hasRankLe_slice_map (diagonal (![1,1,1,u] : V4)) hb using 1
  ext k i j
  fin_cases k <;> simp [fixedTripleERLines, Fin.sum_univ_four]

abbrev M2 := Matrix (Fin 2) (Fin 2) ℝ

/-- Upper block triangular matrix, with the lower-left block zero. -/
def erUpperBlock (P T S : M2) : M4 :=
  !![P 0 0,P 0 1,T 0 0,T 0 1; P 1 0,P 1 1,T 1 0,T 1 1;
    0,0,S 0 0,S 0 1; 0,0,S 1 0,S 1 1]

private theorem quadratic_product_coefficients (a b d e f n : ℝ) (ha : a ≠ 0)
    (h : ∀ r : ℝ, (a*r^2+b*r+d)*(a*r^2+e*r+f) = (a*r^2+n)^2) :
    b+e = 0 ∧ a*(d+f)+b*e = 2*a*n ∧ d*f = n^2 := by
  have h0 := h 0
  have h1 := h 1
  have hm1 := h (-1)
  have h2 := h 2
  have hm2 := h (-2)
  have hb : a*(b+e) = 0 := by
    linear_combination (h2 - hm2 - 2*h1 + 2*hm1) / 12
  refine ⟨(mul_eq_zero.mp hb).resolve_left ha, ?_, ?_⟩
  · linear_combination (16*h1 + 16*hm1 - h2 - hm2 - 30*h0) / 24
  · simpa using h0

private theorem block_factor (r s t : ℝ) (P T S : M2) :
    (r • (1 : M4) + s • fixedTripleX + t • erUpperBlock P T S).det =
      ((r+t*P 0 0)*(r+t*P 1 1)-(-s+t*P 0 1)*(s+t*P 1 0)) *
      ((r+t*S 0 0)*(r+t*S 1 1)-(-s+t*S 0 1)*(s+t*S 1 0)) := by
  norm_num [erUpperBlock, fixedTripleX, Matrix.det_succ_row_zero,
    Matrix.det_fin_three, Matrix.submatrix, Fin.succAbove,
    Fin.sum_univ_four, Fin.sum_univ_three, Fin.sum_univ_two, Matrix.one_apply]
  ring

set_option maxHeartbeats 1000000 in
/-- Nonnegative squared determinant forces both diagonal blocks to vanish.
This is the core of the rank-one-projection argument, with no division assumption. -/
public theorem er_nonnegative_diagonal_blocks_zero (P T S : M2) (n : ℝ) (hn : 0 ≤ n)
    (h : ∀ r s t : ℝ,
      (r • (1 : M4) + s • fixedTripleX + t • erUpperBlock P T S).det =
        (r^2+s^2+n*t^2)^2) : P = 0 ∧ S = 0 := by
  let b := P 0 0 + P 1 1
  let e := S 0 0 + S 1 1
  let c := P 1 0 - P 0 1
  let f := S 1 0 - S 0 1
  let d := P.det
  let g := S.det
  have hh (r s : ℝ) :
      (r^2+s^2+b*r+c*s+d)*(r^2+s^2+e*r+f*s+g) = (r^2+s^2+n)^2 := by
    have ht := h r s 1
    rw [block_factor] at ht
    dsimp [b,e,c,f,d,g]
    simp only [Matrix.det_fin_two]
    convert ht using 1 <;> ring
  have hr := quadratic_product_coefficients 1 b d e g n (by norm_num)
    (fun r => by simpa using hh r 0)
  have hs := quadratic_product_coefficients 1 c d f g n (by norm_num)
    (fun r => by simpa using hh 0 r)
  have hd := quadratic_product_coefficients 2 (b+c) d (e+f) g n (by norm_num)
    (fun r => by convert hh r r using 1 <;> ring)
  have he : e = -b := by linarith [hr.1]
  have hf : f = -c := by linarith [hs.1]
  have hbc : b*c = 0 := by
    simp only [he, hf] at hr hs hd
    nlinarith [hr.2.1, hs.2.1, hd.2.1]
  have hb : b = 0 := by
    rcases mul_eq_zero.mp hbc with hb | hc
    · exact hb
    · simp only [he, hf, hc] at hr hs
      nlinarith [hr.2.1, hs.2.1]
  have hc : c = 0 := by
    simp only [he, hf, hb] at hr hs
    nlinarith [hr.2.1, hs.2.1]
  have hdn : d = n := by
    simp only [he, hb] at hr
    nlinarith [hr.2.1, hr.2.2, sq_nonneg (d-n)]
  have hgn : g = n := by
    simp only [he, hb] at hr
    linarith [hr.2.1]
  have hp00 : P 0 0 = 0 := by
    dsimp [b,c,d] at hb hc hdn
    simp only [Matrix.det_fin_two] at hdn
    have h11 : P 1 1 = -P 0 0 := by linarith
    have h10 : P 1 0 = P 0 1 := by linarith
    rw [h11,h10] at hdn
    nlinarith [sq_nonneg (P 0 1)]
  have hp01 : P 0 1 = 0 := by
    dsimp [b,c,d] at hb hc hdn
    simp only [Matrix.det_fin_two] at hdn
    have h10 : P 1 0 = P 0 1 := by linarith
    rw [hp00,h10] at hdn
    nlinarith
  have hs00 : S 0 0 = 0 := by
    have heb : e = 0 := by rw [he,hb]; ring
    have hfc : f = 0 := by rw [hf,hc]; ring
    dsimp [e,f,g] at heb hfc hgn
    simp only [Matrix.det_fin_two] at hgn
    have h11 : S 1 1 = -S 0 0 := by linarith
    have h10 : S 1 0 = S 0 1 := by linarith
    rw [h11,h10] at hgn
    nlinarith [sq_nonneg (S 0 1)]
  have hs01 : S 0 1 = 0 := by
    have hfc : f = 0 := by rw [hf,hc]; ring
    dsimp [f,g] at hfc hgn
    simp only [Matrix.det_fin_two] at hgn
    have h10 : S 1 0 = S 0 1 := by linarith
    rw [hs00,h10] at hgn
    nlinarith
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;> dsimp [b,c] at hb hc <;> simp_all
  · have heb : e = 0 := by rw [he,hb]; ring
    have hfc : f = 0 := by rw [hf,hc]; ring
    ext i j
    fin_cases i <;> fin_cases j <;> dsimp [e,f] at heb hfc <;> simp_all

private theorem upper_rank_le_one (T : M2) (h : T.det = 0) :
    (erUpperBlock 0 T 0).rank ≤ 1 := by
  simp only [Matrix.det_fin_two] at h
  by_cases ha : T 0 0 = 0
  · by_cases hb : T 0 1 = 0
    · have he : erUpperBlock 0 T 0 =
          vecMulVec (![0,1,0,0] : V4) (![0,0,T 1 0,T 1 1] : V4) := by
        ext i j
        fin_cases i <;> fin_cases j <;> simp [erUpperBlock,vecMulVec,ha,hb]
      rw [he]
      exact Matrix.rank_vecMulVec_le _ _
    · have hc : T 1 0 = 0 := by
        rw [ha, zero_mul, zero_sub, neg_eq_zero] at h
        exact (mul_eq_zero.mp h).resolve_left hb
      have he : erUpperBlock 0 T 0 =
          vecMulVec (![T 0 1,T 1 1,0,0] : V4) (![0,0,0,1] : V4) := by
        ext i j
        fin_cases i <;> fin_cases j <;> simp [erUpperBlock,vecMulVec,ha,hc]
      rw [he]
      exact Matrix.rank_vecMulVec_le _ _
  · have he : erUpperBlock 0 T 0 =
        vecMulVec (![T 0 0,T 1 0,0,0] : V4) (![0,0,1,T 0 1 / T 0 0] : V4) := by
      ext i j
      fin_cases i <;> fin_cases j <;> simp [erUpperBlock,vecMulVec]
      · field_simp
      · field_simp
        linear_combination h
    rw [he]
    exact Matrix.rank_vecMulVec_le _ _

/-- The `t²` coefficient of the constant determinant is `det T det Y₂₁`. -/
public theorem er_constant_det_upper_block (T : M2) (Y : M4)
    (hY : (Y.submatrix (Fin.natAdd 2) (Fin.castAdd 2)).det ≠ 0)
    (h : ∀ t : ℝ, (Y + t • erUpperBlock 0 T 0).det = Y.det) : T.det = 0 := by
  have hp := h 1
  have hm := h (-1)
  have hc : T.det * (Y.submatrix (Fin.natAdd 2) (Fin.castAdd 2)).det = 0 := by
    norm_num [erUpperBlock, Matrix.det_succ_row_zero, Matrix.det_fin_three,
      Matrix.det_fin_two, Matrix.submatrix, Fin.succAbove,
      Fin.sum_univ_four, Fin.sum_univ_three, Fin.sum_univ_two] at hp hm
    simp only [Matrix.det_fin_two, Matrix.submatrix_apply]
    change (T 0 0 * T 1 1 - T 0 1 * T 1 0) *
      (Y 2 0 * Y 3 1 - Y 2 1 * Y 3 0) = 0
    linear_combination (hp + hm) / 2
  exact (mul_eq_zero.mp hc).resolve_right hY

/-- A nonzero anticonformal real block is invertible. -/
public theorem er_anticonformal_det_ne_zero (a b : ℝ) (h : a ≠ 0 ∨ b ≠ 0) :
    ( !![a,b; b,-a] : M2).det ≠ 0 := by
  rw [Matrix.det_fin_two]
  change a * -a - b*b ≠ 0
  intro hz
  rcases h with ha | hb
  · apply ha
    nlinarith [sq_nonneg b]
  · apply hb
    nlinarith [sq_nonneg a]

/-- The literal rank-one-slice conclusion, retaining the nonzero hypothesis. -/
public theorem er_nonnegative_rankOne_pi_structure (P T S : M2) (Y : M4)
    (n : ℝ) (hn : 0 ≤ n) (hN : erUpperBlock P T S ≠ 0)
    (hER : ∀ r s t : ℝ,
      (r • (1 : M4) + s • fixedTripleX + t • erUpperBlock P T S).det =
        (r^2+s^2+n*t^2)^2)
    (hY : (Y.submatrix (Fin.natAdd 2) (Fin.castAdd 2)).det ≠ 0)
    (hconst : ∀ t : ℝ, (Y+t • erUpperBlock P T S).det = Y.det) :
    P = 0 ∧ S = 0 ∧ T.det = 0 ∧ (erUpperBlock P T S).rank = 1 := by
  obtain ⟨rfl,rfl⟩ := er_nonnegative_diagonal_blocks_zero P T S n hn hER
  have hd := er_constant_det_upper_block T Y hY hconst
  refine ⟨rfl,rfl,hd,?_⟩
  have hu := upper_rank_le_one T hd
  obtain ⟨i,j,hij⟩ : ∃ i j, erUpperBlock 0 T 0 i j ≠ 0 := by
    by_contra! hh
    exact hN (by ext i j; exact hh i j)
  have hm : ((erUpperBlock 0 T 0).submatrix (fun _ : Fin 1 => i)
      (fun _ : Fin 1 => j)).det ≠ 0 := by
    simpa [Matrix.det_unique, Matrix.submatrix] using hij
  have hl := Matrix.rank_submatrix_le (erUpperBlock 0 T 0)
    (fun _ : Fin 1 => i) (fun _ : Fin 1 => j)
  have hr := Matrix.rank_of_det_ne_zero hm
  norm_num at hr
  omega

/-- R46 §3.3, rank-one projection: the indicated nonzero contraction has rank
at most one and therefore closes the whole tensor. An invertible anticonformal
lower-left block is covered by the explicitly stated determinant hypothesis. -/
public theorem er_nonnegative_rankOne_pi_hasRankLe_eight
    (U : Tensor3 ℝ 4 4 4) (a : V4) (ha : a ≠ 0)
    (P T S : M2) (Y : M4) (n : ℝ) (hn : 0 ≤ n)
    (hN : ∑ k, a k • U k = erUpperBlock P T S)
    (hER : ∀ r s t : ℝ,
      (r • (1 : M4) + s • fixedTripleX + t • erUpperBlock P T S).det =
        (r^2+s^2+n*t^2)^2)
    (hY : (Y.submatrix (Fin.natAdd 2) (Fin.castAdd 2)).det ≠ 0)
    (hconst : ∀ t : ℝ, (Y+t • erUpperBlock P T S).det = Y.det) :
    HasRankLe U 8 := by
  obtain ⟨rfl,rfl⟩ := er_nonnegative_diagonal_blocks_zero P T S n hn hER
  apply rank_le_eight_of_rankOne_combination_of_bound maxrank_real_443_eq_seven.1 U a ha
  rw [hN]
  exact upper_rank_le_one T (er_constant_det_upper_block T Y hY hconst)

/-- The Krylov cone in cyclic coordinates. -/
def krylovCone (c₂ c₃ : ℝ) (x : V4) : ℝ :=
  x 1 * x 3 - x 2 ^ 2 + c₃ * x 2 * x 3 - c₂ * x 3 ^ 2

/-- Symmetric Gram matrix of the cone. -/
def krylovGram (c₂ c₃ : ℝ) : M4 :=
  !![0,0,0,0; 0,0,0,1/2; 0,0,-1,c₃/2; 0,1/2,c₃/2,-c₂]

/-- The resolvent numerator in a cyclic basis. -/
def krylovResolvent (c₁ c₂ c₃ t : ℝ) : V4 :=
  ![t^3+c₃*t^2+c₂*t+c₁, t^2+c₃*t+c₂, t+c₃, 1]

/-- The companion matrix for the monic characteristic polynomial. -/
def krylovCompanion (c₀ c₁ c₂ c₃ : ℝ) : M4 :=
  !![0,0,0,-c₀; 1,0,0,-c₁; 0,1,0,-c₂; 0,0,1,-c₃]

/-- Gram evaluation is exactly the stated quadratic form. -/
public theorem krylov_cone_gram (c₂ c₃ : ℝ) (x : V4) :
    x ⬝ᵥ (krylovGram c₂ c₃ *ᵥ x) = krylovCone c₂ c₃ x := by
  simp [krylovGram, krylovCone, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  ring

/-- The nonsingular three-coordinate Gram block. -/
public theorem krylov_cone_gram_block_det (c₂ c₃ : ℝ) :
    ((krylovGram c₂ c₃).submatrix Fin.succ Fin.succ).det = 1/4 := by
  norm_num [krylovGram, Matrix.det_fin_three, Matrix.submatrix]

/-- The vertex is the first cyclic basis vector. -/
public theorem krylov_cone_gram_det (c₂ c₃ : ℝ) : (krylovGram c₂ c₃).det = 0 := by
  simp [krylovGram, Matrix.det_succ_row_zero, Fin.sum_univ_four]

/-- The cone has rank exactly three for every pair of coefficients. -/
public theorem krylov_cone_gram_rank (c₂ c₃ : ℝ) : (krylovGram c₂ c₃).rank = 3 := by
  have hl := Matrix.rank_submatrix_le (krylovGram c₂ c₃) Fin.succ Fin.succ
  have hd : ((krylovGram c₂ c₃).submatrix Fin.succ Fin.succ).det ≠ 0 := by
    rw [krylov_cone_gram_block_det]
    norm_num
  have hr := Matrix.rank_of_det_ne_zero hd
  have hu := Matrix.rank_le_card_of_support_subset (krylovGram c₂ c₃)
    ({1,2,3} : Finset (Fin 4)) (by
      intro i hi
      by_cases hi0 : i = 0
      · subst i
        exact False.elim ((Function.mem_support.mp hi) (by
          ext j
          fin_cases j <;> rfl))
      · fin_cases i <;> simp_all)
  norm_num at hr hu
  omega

/-- Resolvent identity before division by the characteristic polynomial. -/
public theorem krylov_resolvent_identity (c₀ c₁ c₂ c₃ t : ℝ) :
    (t • (1 : M4) - krylovCompanion c₀ c₁ c₂ c₃) *ᵥ
      krylovResolvent c₁ c₂ c₃ t =
      (t^4+c₃*t^3+c₂*t^2+c₁*t+c₀) • Pi.single 0 1 := by
  ext i
  fin_cases i <;>
    simp [krylovCompanion, krylovResolvent, Matrix.mulVec, dotProduct,
      Fin.sum_univ_four] <;> ring

/-- The whole plane generated by the vertex and resolvent numerator is null. -/
public theorem krylov_cone_resolvent_vanishes (c₁ c₂ c₃ t a b : ℝ) :
    krylovCone c₂ c₃
      (a • Pi.single 0 1 + b • krylovResolvent c₁ c₂ c₃ t) = 0 := by
  simp [krylovCone, krylovResolvent]
  ring

/-- A rank-three cone cannot belong to an everywhere nonsingular real pencil. -/
public theorem krylov_cone_not_in_null_pencil (c₂ c₃ : ℝ) (Ω M : M4)
    (h : ∀ a b : ℝ, a ≠ 0 ∨ b ≠ 0 → (a • Ω + b • (Ω * M)).det ≠ 0) :
    ¬ ∃ a b : ℝ, krylovGram c₂ c₃ = a • Ω + b • (Ω * M) := by
  rintro ⟨a,b,he⟩
  have hn : a ≠ 0 ∨ b ≠ 0 := by
    by_contra! hz
    have hh := congrArg (fun A : M4 => A 2 2) he
    norm_num [hz.1, hz.2, krylovGram] at hh
  exact h a b hn (by rw [← he, krylov_cone_gram_det])


end Maxrank444.Real
