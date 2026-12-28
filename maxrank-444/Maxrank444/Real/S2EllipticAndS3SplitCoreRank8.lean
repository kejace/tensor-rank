module

public import Maxrank444.Real.SplitRegularPencilRank8
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.Tactic

/-!
# Elliptic S2 closure and determinant tools for the remaining closures

The elliptic escape proves R18 Theorem 7.1 for arbitrary upper blocks, by
constructing a finite positive-discriminant point.

The rank-one-corner and tangent sections prove determinant identities and local
limits only. The four-root existence arguments for R18 Theorems 6.1 and 3.1,
and the diagonal completion needed for R17 Corollary 7.1, remain unformalized.
No rank conclusion for those three families is asserted here.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Filter Set
open scoped Topology

/-- The elliptic lower block, with determinant `a² + b²`. -/
def s2EllipticBlock (a b : ℝ) : S2Matrix := !![a, -b; b, a]

private theorem elliptic_direction (A : S2Matrix)
    (h : 0 < (A 0 0 - A 1 1)^2 + (A 0 1 + A 1 0)^2) :
    ∃ a b : ℝ, 0 < a^2 + b^2 ∧
      0 < (a * A.trace + b * (A 1 0 - A 0 1))^2 -
        4 * A.det * (a^2 + b^2) := by
  let α := A.trace
  let β := A 1 0 - A 0 1
  have hid : α^2 + β^2 - 4 * A.det =
      (A 0 0 - A 1 1)^2 + (A 0 1 + A 1 0)^2 := by
    simp [α, β, Matrix.trace_fin_two, Matrix.det_fin_two]
    ring
  by_cases hz : α^2 + β^2 = 0
  · refine ⟨1, 0, by norm_num, ?_⟩
    have hα : α = 0 := by nlinarith [sq_nonneg β]
    change 0 < (1 * α + 0 * β)^2 - 4 * A.det * (1^2 + 0^2)
    rw [hα]
    nlinarith
  · have hp : 0 < α^2 + β^2 := lt_of_le_of_ne (by positivity) (Ne.symm hz)
    refine ⟨α, β, hp, ?_⟩
    change 0 < (α * α + β * β)^2 - 4 * A.det * (α^2 + β^2)
    nlinarith [mul_pos hp (show 0 < α^2 + β^2 - 4 * A.det by linarith)]

private theorem elliptic_leading (Q R : S2Matrix) (a b : ℝ) :
    let C := -(Q * (s2EllipticBlock a b).adjugate * R)
    C.trace^2 - 4 * C.det =
      (a * (R * Q).trace + b * ((R * Q) 1 0 - (R * Q) 0 1))^2 -
        4 * (R * Q).det * (a^2 + b^2) := by
  simp [s2EllipticBlock, Matrix.adjugate_fin_two, Matrix.trace_fin_two,
    Matrix.det_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
  ring

/-- R18 Theorem 7.1, analytic step: a finite elliptic escape point exists. -/
public theorem s2_elliptic_generic_pos_F (D : S2BlockData)
    (hT : ∀ x, D.T x = s2EllipticBlock (x 1) (x 2))
    (h : let A := D.R ![1, 0, 0] * D.Q ![1, 0, 0]
      0 < (A 0 0 - A 1 1)^2 + (A 0 1 + A 1 0)^2) :
    ∃ x, D.q x ≠ 0 ∧ 0 < D.F x := by
  obtain ⟨a, b, hab, hdir⟩ := elliptic_direction
    (D.R ![1, 0, 0] * D.Q ![1, 0, 0]) h
  let x (e : ℝ) : S2Parameters := ![1, e*a, e*b]
  let C (e : ℝ) : S2Matrix :=
    (e * (a^2 + b^2)) • D.P (x e) -
      D.Q (x e) * (s2EllipticBlock a b).adjugate * D.R (x e)
  let f (e : ℝ) := (C e).trace^2 - 4 * (C e).det
  have hx : Continuous x := by
    dsimp [x]
    fun_prop
  have hP : Continuous (fun e ↦ D.P (x e)) := D.P.continuous_of_finiteDimensional.comp hx
  have hQ : Continuous (fun e ↦ D.Q (x e)) := D.Q.continuous_of_finiteDimensional.comp hx
  have hR : Continuous (fun e ↦ D.R (x e)) := D.R.continuous_of_finiteDimensional.comp hx
  have hf : Continuous f := by
    dsimp [f, C]
    simp only [Matrix.trace_fin_two, Matrix.det_fin_two, Matrix.sub_apply,
      Matrix.smul_apply, smul_eq_mul, Matrix.mul_apply, Fin.sum_univ_two]
    fun_prop
  have hf₀ : 0 < f 0 := by
    have heq : C 0 = -(D.Q ![1, 0, 0] * (s2EllipticBlock a b).adjugate *
        D.R ![1, 0, 0]) := by simp [C, x]
    dsimp [f]
    rw [heq, elliptic_leading]
    exact hdir
  have he : ∀ᶠ e in 𝓝 (0 : ℝ), 0 < f e :=
    hf.continuousAt.eventually (isOpen_Ioi.mem_nhds hf₀)
  obtain ⟨δ, hδ, hd⟩ := Metric.eventually_nhds_iff.mp he
  let e := δ / 2
  have hepos : 0 < e := by dsimp [e]; positivity
  have heF : 0 < f e := hd (by
    rw [Real.dist_eq, sub_zero, abs_of_pos hepos]
    dsimp [e]
    linarith)
  have hq : D.q (x e) = e^2 * (a^2 + b^2) := by
    simp [S2BlockData.q, hT, x, s2EllipticBlock, Matrix.det_fin_two]
    ring
  have hn : D.N (x e) = e • C e := by
    ext i j
    simp [S2BlockData.N, S2BlockData.V, hq, hT, x, C,
      s2EllipticBlock, Matrix.adjugate_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
    ring
  have hF : D.F (x e) = e^2 * f e := by
    rw [S2BlockData.F, hn]
    simp [f, Matrix.trace_fin_two, Matrix.det_fin_two]
    ring
  exact ⟨x e, by rw [hq]; positivity, by rw [hF]; positivity⟩

/-- R18 Theorem 7.1: generic elliptic S2 closure, with arbitrary upper blocks. -/
public theorem s2_elliptic_generic_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (D : S2BlockData)
    (hS : s2Slice ∈ Submodule.span ℝ (Set.range T))
    (hA : ∀ x, D.matrix x ∈ Submodule.span ℝ (Set.range T))
    (hT : ∀ x, D.T x = s2EllipticBlock (x 1) (x 2))
    (h : let A := D.R ![1, 0, 0] * D.Q ![1, 0, 0]
      0 < (A 0 0 - A 1 1)^2 + (A 0 1 + A 1 0)^2) : HasRankLe T 8 := by
  exact s2_hasRankLe_eight_of_pos_F T D hS hA
    (s2_elliptic_generic_pos_F D hT h)

/-- The block determinant identity of R18 equation (6.1), without regularity. -/
public theorem s2_block_determinant (P Q R U : S2Matrix) :
    (doubletBlocks P Q R U).det = P.det * U.det + Q.det * R.det -
      (P.adjugate * Q * U.adjugate * R).trace := by
  simp [doubletBlocks, Matrix.det_succ_row_zero, Fin.sum_univ_four,
    Fin.sum_univ_three, Fin.sum_univ_two, Matrix.submatrix, Fin.succAbove,
    Matrix.adjugate_fin_two, Matrix.trace_fin_two, Matrix.mul_apply,
    Matrix.vecMul, dotProduct]
  ring

/-- The quartic family in R18 equation (6.3). -/
def s2CornerQuartic (P Q R U Pm Qm Rm : S2Matrix) (t l : ℝ) : ℝ :=
  (doubletBlocks (l • (P + t • 1) - Pm) (l • Q - Qm)
    (l • R - Rm) (l • U)).det

/-- The quadratic controlling the two roots away from zero. -/
def s2CornerQuadratic (Q R U Qm Rm : S2Matrix) (l : ℝ) : ℝ :=
  ((l • Q - Qm) * U.adjugate * (l • R - Rm)).trace

/-- R18 equation (6.3) holds for every singular lower block, including rank one. -/
public theorem s2_rankOneCorner_quartic_identity
    (P Q R U Pm Qm Rm : S2Matrix) (hU : U.det = 0) (t l : ℝ) :
    s2CornerQuartic P Q R U Pm Qm Rm t l =
      s2CornerQuartic P Q R U Pm Qm Rm 0 l -
        t * l^2 * s2CornerQuadratic Q R U Qm Rm l := by
  simp only [s2CornerQuartic, s2_block_determinant, s2CornerQuadratic]
  have hdet : (l • U).det = 0 := by simp [hU]
  simp only [hdet, mul_zero, zero_smul, add_zero]
  simp [Matrix.adjugate_fin_two, Matrix.trace_fin_two, Matrix.mul_apply,
    Fin.sum_univ_two, Matrix.sub_apply, Matrix.smul_apply, Matrix.add_apply,
    Matrix.vecMul, dotProduct]
  ring

/-- The nonzero constant term controlling the two roots near zero. -/
public theorem s2_rankOneCorner_quartic_zero
    (P Q R U Pm Qm Rm : S2Matrix) (t : ℝ) :
    s2CornerQuartic P Q R U Pm Qm Rm t 0 = Qm.det * Rm.det := by
  simp [s2CornerQuartic, s2_block_determinant, Matrix.adjugate_fin_two,
    Matrix.det_fin_two]

/-- The regularity test for the shifted rank-one-corner member. -/
public theorem s2_rankOneCorner_regular_identity
    (P Q R U : S2Matrix) (hU : U.det = 0) (t : ℝ) :
    (doubletBlocks (P + t • 1) Q R U).det =
      (doubletBlocks P Q R U).det - t * (Q * U.adjugate * R).trace := by
  rw [s2_block_determinant, s2_block_determinant, hU]
  simp [Matrix.adjugate_fin_two, Matrix.trace_fin_two, Matrix.mul_apply,
    Fin.sum_univ_two, Matrix.vecMul, dotProduct]
  ring

/-- The local continuous extension for the rank-one-corner quartic. -/
public theorem s2_rankOneCorner_local_limit
    (P Q R U Pm Qm Rm : S2Matrix) (σ z : ℝ) :
    Tendsto (fun e : ℝ ↦ s2CornerQuartic P Q R U Pm Qm Rm 0 (e*z) -
      σ * z^2 * s2CornerQuadratic Q R U Qm Rm (e*z)) (𝓝 0)
      (𝓝 (Qm.det * Rm.det - σ * z^2 * s2CornerQuadratic Q R U Qm Rm 0)) := by
  have hc : Continuous (fun e : ℝ ↦ s2CornerQuartic P Q R U Pm Qm Rm 0 (e*z) -
      σ * z^2 * s2CornerQuadratic Q R U Qm Rm (e*z)) := by
    unfold s2CornerQuartic s2CornerQuadratic doubletBlocks
    fun_prop
  simpa only [zero_mul, s2_rankOneCorner_quartic_zero] using hc.continuousAt.tendsto (x := 0)

/-- Exact local rescaling, valid at every finite nonzero reciprocal scale. -/
public theorem s2_rankOneCorner_local_rescaling
    (P Q R U Pm Qm Rm : S2Matrix) (hU : U.det = 0)
    (σ z e : ℝ) (he : e ≠ 0) :
    s2CornerQuartic P Q R U Pm Qm Rm (σ / e^2) (e*z) =
      s2CornerQuartic P Q R U Pm Qm Rm 0 (e*z) -
        σ * z^2 * s2CornerQuadratic Q R U Qm Rm (e*z) := by
  rw [s2_rankOneCorner_quartic_identity _ _ _ _ _ _ _ hU]
  field_simp

/-- R18 equation (2.1), with arbitrary tangent upper block and borders. -/
public theorem s3_tangent_determinant (B : Matrix (Fin 3) (Fin 3) ℝ)
    (u v : Fin 3 → ℝ) (t : ℝ) :
    (s3Bordered (B + t • 1) u v).det =
      -(v ⬝ᵥ u) * t^2 - ((v ⬝ᵥ u) * B.trace - v ⬝ᵥ (B *ᵥ u)) * t +
        (s3Bordered B u v).det := by
  have he := s3_bordered_determinant_identity B u v (fun _ ↦ 1) t
  simpa only [Matrix.diagonal_one] using he |>.trans (by
    simp [s3DiagonalLinearCoeff, dotProduct, Fin.sum_univ_three,
      Matrix.trace, Matrix.diag, Matrix.mulVec]
    ring)

/-- The distinguished rank-three slice in the tangent chart. -/
def s3TangentSlice : Matrix (Fin 4) (Fin 4) ℝ := diagonal ![1, 1, 1, 0]

/-- Removing one factor from each border gives the continuous local determinant. -/
public theorem s3_tangent_local_rescaling
    (Bx By : Matrix (Fin 3) (Fin 3) ℝ) (x y v w : Fin 3 → ℝ)
    (t z e : ℝ) :
    ((e*z) • (s3Bordered (Bx + t • 1) x v) -
      (s3TangentSlice + e • s3Bordered By y w)).det =
      e^2 * (s3Bordered ((e*z*t - 1) • 1 + e • (z • Bx - By))
        (z • x - y) (z • v - w)).det := by
  simp [s3Bordered, s3TangentSlice, Matrix.det_succ_row_zero, Fin.sum_univ_four,
    Fin.sum_univ_three, Fin.sum_univ_two, Matrix.submatrix, Fin.succAbove]
  ring

/-- The two small tangent roots are controlled by the border pairing, as in R18 §3.1. -/
public theorem s3_tangent_local_limit
    (Bx By : Matrix (Fin 3) (Fin 3) ℝ) (x y v w : Fin 3 → ℝ) (t z : ℝ) :
    Tendsto (fun e : ℝ ↦
      (s3Bordered ((e*z*t - 1) • 1 + e • (z • Bx - By))
        (z • x - y) (z • v - w)).det) (𝓝 0)
      (𝓝 (-((z • v - w) ⬝ᵥ (z • x - y)))) := by
  have hc : Continuous (fun e : ℝ ↦
      (s3Bordered ((e*z*t - 1) • 1 + e • (z • Bx - By))
        (z • x - y) (z • v - w)).det) := by
    unfold s3Bordered
    fun_prop
  convert hc.continuousAt.tendsto (x := 0) using 1
  simp [s3Bordered, Matrix.det_succ_row_zero, Fin.sum_univ_four,
    Fin.sum_univ_three, Fin.sum_univ_two, Matrix.submatrix, Fin.succAbove, dotProduct]
  ring

/-- The limit for the original tangent pencil on the punctured neighborhood. -/
public theorem s3_tangent_original_local_limit
    (Bx By : Matrix (Fin 3) (Fin 3) ℝ) (x y v w : Fin 3 → ℝ) (t z : ℝ) :
    Tendsto (fun e : ℝ ↦ e⁻¹^2 *
      ((e*z) • (s3Bordered (Bx + t • 1) x v) -
        (s3TangentSlice + e • s3Bordered By y w)).det) (𝓝[≠] 0)
      (𝓝 (-((z • v - w) ⬝ᵥ (z • x - y)))) := by
  have he : (fun e : ℝ ↦ e⁻¹^2 *
      ((e*z) • (s3Bordered (Bx + t • 1) x v) -
        (s3TangentSlice + e • s3Bordered By y w)).det) =ᶠ[𝓝[≠] 0]
      (fun e : ℝ ↦ (s3Bordered ((e*z*t - 1) • 1 + e • (z • Bx - By))
        (z • x - y) (z • v - w)).det) := by
    filter_upwards [self_mem_nhdsWithin] with e he
    rw [s3_tangent_local_rescaling]
    have hn : e ≠ 0 := he
    field_simp [hn]
  exact (Filter.tendsto_congr' he).mpr
    ((s3_tangent_local_limit Bx By x y v w t z).mono_left nhdsWithin_le_nhds)


/-- Four distinct determinant roots give the spectral witness required by the
slice-span rank theorem. -/
public theorem real_four_distinct_pencil_roots_in_span_hasRankLe_eight
    (T : Tensor3 ℝ 4 4 4) (G M : Matrix (Fin 4) (Fin 4) ℝ)
    (hG : G ∈ Submodule.span ℝ (Set.range T))
    (hM : M ∈ Submodule.span ℝ (Set.range T))
    (hli : LinearIndependent ℝ (![G, M] : Fin 2 → Matrix (Fin 4) (Fin 4) ℝ))
    (hg : G.det ≠ 0) (d : Fin 4 → ℝ) (hd : Function.Injective d)
    (hr : ∀ i, (d i • G - M).det = 0) : HasRankLe T 8 := by
  classical
  have hu : IsUnit G.det := isUnit_iff_ne_zero.mpr hg
  have he (i : Fin 4) : Module.End.HasEigenvalue (G⁻¹ * M).toLin' (d i) := by
    rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin',
      Polynomial.IsRoot, Matrix.eval_charpoly]
    have hm : scalar (Fin 4) (d i) - G⁻¹ * M = G⁻¹ * (d i • G - M) := by
      simp [Matrix.mul_sub, Matrix.nonsing_inv_mul G hu,
        Matrix.scalar, Matrix.smul_one_eq_diagonal]
    rw [hm, Matrix.det_mul, hr i, mul_zero]
  choose v hv using fun i ↦ (he i).exists_hasEigenvector
  let β := basisOfPiSpaceOfLinearIndependent
    (Module.End.eigenvectors_linearIndependent' (G⁻¹ * M).toLin' d hd v hv)
  let β₀ := Pi.basisFun ℝ (Fin 4)
  let P := β₀.toMatrix β
  let V := β.toMatrix β₀
  have hPV : P * V = 1 := β₀.toMatrix_mul_toMatrix_flip β
  have hp : P.det ≠ 0 := by
    intro hz
    have hh := congrArg Matrix.det hPV
    simp [Matrix.det_mul, hz] at hh
  have hMP : (G⁻¹ * M) * P = P * diagonal d := by
    ext i j
    rw [Matrix.mul_diagonal]
    have hP (i j : Fin 4) : P i j = v j i := by
      simp [P, β, β₀, Module.Basis.toMatrix_apply]
    simp only [Matrix.mul_apply, hP]
    have hij := congrFun ((hv j).apply_eq_smul) i
    change (∑ k, (G⁻¹ * M) i k * v j k) = v j i * d j
    change (∑ k, (G⁻¹ * M) i k * v j k) = d j * v j i at hij
    simpa only [mul_comm] using hij
  apply real_split_regular_pencil_in_span_hasRankLe_eight T G M P d hG hM hli hg hp
  calc
    P⁻¹ * G⁻¹ * M * P = P⁻¹ * ((G⁻¹ * M) * P) := by simp [Matrix.mul_assoc]
    _ = diagonal d := by rw [hMP, ← Matrix.mul_assoc,
      Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hp), Matrix.one_mul]





end Maxrank444.Real
