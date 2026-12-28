module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
import Maxrank444.Real.ER2MasterClosure
import Mathlib.Tactic

/-!
# Foundations for the normalized everywhere-repeated classification

Trace identities and determinant quadrics are established directly from the
normalized ER hypothesis, without a division assumption. The gamma family
is treated separately from alpha.
-/

@[expose] public section
noncomputable section
namespace Maxrank444.Real
open Matrix Polynomial

set_option maxHeartbeats 1600000

/-- Quadratic norm on traceless real four-by-four matrices. -/
def erTraceNorm (X : Matrix (Fin 4) (Fin 4) ℝ) : ℝ := -(X * X).trace / 4

private theorem eval_charpoly_newton (X : Matrix (Fin 4) (Fin 4) ℝ) (t : ℝ) :
    X.charpoly.eval t =
      t ^ 4 - X.trace * t ^ 3 +
      ((X.trace ^ 2 - (X * X).trace) / 2) * t ^ 2 -
      ((X.trace ^ 3 - 3 * X.trace * (X * X).trace + 2 * (X * X * X).trace) / 6) * t +
      X.det := by
  rw [Matrix.eval_charpoly]
  rw [Matrix.det_succ_row_zero, Matrix.det_succ_row_zero]
  simp only [Matrix.scalar_apply, Matrix.diagonal_apply, Matrix.sub_apply,
    Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.det_fin_three,
    Matrix.submatrix_apply, Fin.succAbove, Fin.sum_univ_four]
  norm_num
  ring

private theorem repeated_charpoly_invariants (X : Matrix (Fin 4) (Fin 4) ℝ)
    (α β : ℝ)
    (hchar : X.charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * α) * Polynomial.X + Polynomial.C β) ^ 2) :
    X.trace = 4 * α ∧
    (X.trace ^ 2 - (X * X).trace) / 2 = 4 * α ^ 2 + 2 * β ∧
    (X.trace ^ 3 - 3 * X.trace * (X * X).trace + 2 * (X * X * X).trace) / 6 = 4 * α * β ∧
    X.det = β ^ 2 := by
  have hev (t : ℝ) :
      t ^ 4 - X.trace * t ^ 3 +
        ((X.trace ^ 2 - (X * X).trace) / 2) * t ^ 2 -
        ((X.trace ^ 3 - 3 * X.trace * (X * X).trace + 2 * (X * X * X).trace) / 6) * t +
        X.det = (t ^ 2 - 2 * α * t + β) ^ 2 := by
    rw [← eval_charpoly_newton X t, hchar]
    simp [Polynomial.eval_pow, Polynomial.eval_add, Polynomial.eval_sub,
      Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_C]
  have h0 := hev 0
  have h1 := hev 1
  have hm1 := hev (-1)
  have h2 := hev 2
  have hm2 := hev (-2)
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

private theorem traceless_repeated_props (X : Matrix (Fin 4) (Fin 4) ℝ)
    (htr : X.trace = 0) (α β : ℝ)
    (hchar : X.charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * α) * Polynomial.X + Polynomial.C β) ^ 2) :
    let n := -(X * X).trace / 4
    β = n ∧ (X ^ 2 + n • (1 : Matrix (Fin 4) (Fin 4) ℝ)) ^ 2 = 0 ∧
      (X * X * X).trace = 0 ∧ X.det = n ^ 2 ∧
      X.charpoly = (Polynomial.X ^ 2 + Polynomial.C n) ^ 2 := by
  obtain ⟨h1, h2, h3, h4⟩ := repeated_charpoly_invariants X α β hchar
  have hα : α = 0 := by linarith
  have hβ : β = -(X * X).trace / 4 := by rw [htr, hα] at h2; linarith
  have htr3 : (X * X * X).trace = 0 := by rw [htr, hα] at h3; linarith
  have hchar' : X.charpoly = (Polynomial.X ^ 2 + Polynomial.C (-(X * X).trace / 4)) ^ 2 := by
    rw [hchar, hα, hβ]; simp
  have hch : (X ^ 2 + (-(X * X).trace / 4) • (1 : Matrix (Fin 4) (Fin 4) ℝ)) ^ 2 = 0 := by
    have hae := Matrix.aeval_self_charpoly X
    rw [hchar'] at hae
    simpa [map_pow, map_add, Polynomial.aeval_X, Polynomial.aeval_C,
      Algebra.algebraMap_eq_smul_one] using hae
  exact ⟨hβ, hch, htr3, by rw [← hβ]; exact h4, hchar'⟩


/-- No nonzero rank-one-or-zero contraction implies independence of the slices. -/
theorem er_nondegenerate_linearIndependent (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T) : LinearIndependent ℝ T := by
  classical
  apply Fintype.linearIndependent_iff.mpr
  intro c hc i
  have hz : c = 0 := by
    by_contra hn
    apply hnd
    exact Or.inl ⟨c, hn, by simp [leafMatrix, hc]⟩
  exact congrFun hz i

/-- The ER spectral condition extends to every member of the slice span. -/
theorem er_charpoly_of_mem_span (T : Tensor3 ℝ 4 4 4)
    (hER : IsEverywhereRepeatedNormalized T)
    (X : Matrix (Fin 4) (Fin 4) ℝ) (hX : X ∈ Submodule.span ℝ (Set.range T)) :
    ∃ α β : ℝ, X.charpoly =
      (Polynomial.X ^ 2 + Polynomial.C α * Polynomial.X + Polynomial.C β) ^ 2 := by
  obtain ⟨x, rfl⟩ := (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mp hX
  exact hER.2 x

/-- Newton and Cayley--Hamilton identities on the entire traceless complement. -/
theorem er_traceless_identities (T : Tensor3 ℝ 4 4 4)
    (hER : IsEverywhereRepeatedNormalized T)
    (X : Matrix (Fin 4) (Fin 4) ℝ)
    (hX : X ∈ Submodule.span ℝ (Set.range T)) (htr : X.trace = 0) :
    (X ^ 2 + erTraceNorm X • (1 : Matrix (Fin 4) (Fin 4) ℝ)) ^ 2 = 0 ∧
      (X * X * X).trace = 0 ∧ X.det = erTraceNorm X ^ 2 ∧
      X.charpoly = (Polynomial.X ^ 2 + Polynomial.C (erTraceNorm X)) ^ 2 := by
  obtain ⟨α, β, hcp⟩ := er_charpoly_of_mem_span T hER X hX
  have hcp' : X.charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * (-α / 2)) * Polynomial.X + Polynomial.C β) ^ 2 := by
    rw [hcp]
    congr 1
    apply Polynomial.funext
    intro t
    simp
    ring
  exact (traceless_repeated_props X htr (-α / 2) β hcp').2

/-- Homogeneity of the traceless quadratic norm. -/
theorem erTraceNorm_smul (c : ℝ) (X : Matrix (Fin 4) (Fin 4) ℝ) :
    erTraceNorm (c • X) = c ^ 2 * erTraceNorm X := by
  unfold erTraceNorm
  rw [Matrix.smul_mul, Matrix.mul_smul, Matrix.trace_smul, Matrix.trace_smul]
  simp only [smul_eq_mul]
  ring


/-- The determinant square root recovered canonically from traces. -/
def erCanonicalQuadric (X : Matrix (Fin 4) (Fin 4) ℝ) : ℝ :=
  X.trace ^ 2 / 8 - (X * X).trace / 4

/-- Canonical repeated characteristic polynomial, with no choice of its coefficients. -/
theorem er_canonical_charpoly (T : Tensor3 ℝ 4 4 4)
    (hER : IsEverywhereRepeatedNormalized T)
    (X : Matrix (Fin 4) (Fin 4) ℝ) (hX : X ∈ Submodule.span ℝ (Set.range T)) :
    X.charpoly = (Polynomial.X ^ 2 - Polynomial.C (X.trace / 2) * Polynomial.X +
      Polynomial.C (erCanonicalQuadric X)) ^ 2 := by
  obtain ⟨α, β, hcp⟩ := er_charpoly_of_mem_span T hER X hX
  have hcp' : X.charpoly =
      (Polynomial.X ^ 2 - Polynomial.C (2 * (-α / 2)) * Polynomial.X + Polynomial.C β) ^ 2 := by
    rw [hcp]
    congr 1
    apply Polynomial.funext
    intro t
    simp
    ring
  obtain ⟨htr, hsq, _, _⟩ := repeated_charpoly_invariants X (-α / 2) β hcp'
  have hα : α = -X.trace / 2 := by linarith
  have hβ : β = erCanonicalQuadric X := by
    dsimp [erCanonicalQuadric]
    rw [hα] at hsq
    nlinarith
  rw [hcp, hα, hβ]
  congr 1
  apply Polynomial.funext
  intro t
  simp
  ring

/-- Every determinant in an ER space is the square of the canonical quadric. -/
theorem er_det_eq_canonicalQuadric_sq (T : Tensor3 ℝ 4 4 4)
    (hER : IsEverywhereRepeatedNormalized T)
    (X : Matrix (Fin 4) (Fin 4) ℝ) (hX : X ∈ Submodule.span ℝ (Set.range T)) :
    X.det = erCanonicalQuadric X ^ 2 := by
  have h := congrArg (fun p : Polynomial ℝ => p.eval 0) (er_canonical_charpoly T hER X hX)
  simpa [Matrix.eval_charpoly, Matrix.det_neg, show (-1 : ℝ) ^ 4 = 1 by norm_num] using h

/-- The quadric matrix in the original coefficient coordinates. -/
def erQuadricMatrix (T : Tensor3 ℝ 4 4 4) : Matrix (Fin 4) (Fin 4) ℝ :=
  fun i j => (T i).trace * (T j).trace / 8 - (T i * T j).trace / 4

/-- Coordinate expression for the canonical determinant quadric. -/
theorem erCanonicalQuadric_leafMatrix (T : Tensor3 ℝ 4 4 4) (x : Fin 4 → ℝ) :
    erCanonicalQuadric (leafMatrix T x) = x ⬝ᵥ (erQuadricMatrix T *ᵥ x) := by
  simp [erCanonicalQuadric, erQuadricMatrix, leafMatrix, Matrix.add_mul,
    Matrix.mul_add,
    Matrix.trace_smul, Matrix.trace_add, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  ring

/-- The ER determinant has a single, globally defined quadratic square root. -/
theorem er_det_eq_sq_quadric (T : Tensor3 ℝ 4 4 4)
    (hER : IsEverywhereRepeatedNormalized T) (x : Fin 4 → ℝ) :
    (leafMatrix T x).det = (x ⬝ᵥ (erQuadricMatrix T *ᵥ x)) ^ 2 := by
  rw [← erCanonicalQuadric_leafMatrix]
  apply er_det_eq_canonicalQuadric_sq T hER
  exact (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mpr ⟨x, rfl⟩

/-- Invertible row normalization preserves ER whenever the new space contains identity. -/
theorem er_mul_left_normalized (T : Tensor3 ℝ 4 4 4)
    (hER : IsEverywhereRepeatedNormalized T) (L : Matrix (Fin 4) (Fin 4) ℝ)
    (h1 : (1 : Matrix (Fin 4) (Fin 4) ℝ) ∈
      Submodule.span ℝ (Set.range (fun k => L * T k))) :
    IsEverywhereRepeatedNormalized (fun k => L * T k) := by
  apply isEverywhereRepeatedNormalized_of_det_eq_sq_quadric _ h1 (erQuadricMatrix T) L.det
  intro x
  have he : leafMatrix (fun k => L * T k) x = L * leafMatrix T x := by
    simp [leafMatrix, Matrix.mul_sum]
  rw [he, Matrix.det_mul, er_det_eq_sq_quadric T hER]


/-! ## The entire gamma family -/

/-- The upper off-diagonal generator of gamma, with unrestricted real parameters. -/
def erGammaD (a b m u : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![0,0,2*a*m+u,2*b*m+m; 0,0,-2*b*m+m,2*a*m-u;
    0,0,0,0; 0,0,0,0]

/-- The zero-diagonal-block gamma family from R42 section 5. -/
def erGammaTensor (a b B R m u : ℝ) : Tensor3 ℝ 4 4 4 :=
  ![1,
    !![0,-1,1,0; 1,0,0,1; 0,0,0,-1; 0,0,1,0],
    !![a,-b,b+2*B*a+R,2*B*b+B;
      b,a,-2*B*b+B,b+2*B*a-R;
      1,0,-a+4*b*a,b+4*b^2;
      0,-1,-b+4*b^2,-a-4*b*a], erGammaD a b m u]

private def gammaVectorA (a b x y z : ℝ) : Fin 4 → ℝ :=
  ![x,y,-2*a*z,(1-2*b)*z]

private def gammaVectorB (a b x y z : ℝ) : Fin 4 → ℝ :=
  ![x,y,-(1+2*b)*z,2*a*z]

private def gammaQuotientA (a b B R m u x y z : ℝ) : ℝ :=
  -z^2*(2*b - 1)*(4*B*a^2*u*z^2 + 4*B*b^2*u*z^2 - 4*B*b*u*z^2 + B*u*z^2 - 4*R*a^2*m*z^2 -
    4*R*b^2*m*z^2 + 4*R*b*m*z^2 - R*m*z^2 + 8*a^3*m*y*z + 16*a^2*b^2*m*z^2 - 8*a^2*b*m*x*z -
    8*a^2*b*m*z^2 + 4*a^2*u*y*z + 8*a*b^2*m*y*z + 16*a*b^2*u*z^2 - 8*a*b*u*z^2 - 2*a*u*x*z +
    16*b^4*m*z^2 - 8*b^3*m*x*z - 8*b^3*m*z^2 - 4*b^2*m*z^2 + 4*b^2*u*y*z + 2*b*m*z^2 - 2*b*u*y*z
    + m*x^2 + m*x*z + m*y^2)

private theorem gamma_chartA_det (a b B R m u x y z : ℝ)
    (he : 4*a^2+4*b^2=1) :
    (mode2Slice 1 erDefectiveX (erAlphaY a b B R) (erGammaD a b m u)
      (gammaVectorA a b x y z)).det = 0 := by
  norm_num [mode2Slice, gammaVectorA, erDefectiveX, erAlphaY, erGammaD,
    Matrix.mulVec, dotProduct, Fin.sum_univ_four,
    Matrix.det_succ_row_zero, Matrix.det_fin_three, Matrix.submatrix,
    Fin.succAbove, Fin.sum_univ_three, Matrix.one_apply]
  linear_combination (norm := (simp only [gammaQuotientA]; ring_nf))
    gammaQuotientA a b B R m u x y z * he

private def gammaQuotientB (a b B R m u x y z : ℝ) : ℝ :=
  z^2*(2*b + 1)*(4*B*a^2*u*z^2 + 4*B*b^2*u*z^2 + 4*B*b*u*z^2 + B*u*z^2 - 4*R*a^2*m*z^2 -
    4*R*b^2*m*z^2 - 4*R*b*m*z^2 - R*m*z^2 + 8*a^3*m*x*z + 16*a^2*b^2*m*z^2 + 8*a^2*b*m*y*z +
    8*a^2*b*m*z^2 - 4*a^2*u*x*z + 8*a*b^2*m*x*z - 16*a*b^2*u*z^2 - 8*a*b*u*z^2 + 2*a*u*y*z +
    16*b^4*m*z^2 + 8*b^3*m*y*z + 8*b^3*m*z^2 - 4*b^2*m*z^2 - 4*b^2*u*x*z - 2*b*m*z^2 - 2*b*u*x*z
    + m*x^2 + m*y^2 + m*y*z)

private theorem gamma_chartB_det (a b B R m u x y z : ℝ)
    (he : 4*a^2+4*b^2=1) :
    (mode2Slice 1 erDefectiveX (erAlphaY a b B R) (erGammaD a b m u)
      (gammaVectorB a b x y z)).det = 0 := by
  norm_num [mode2Slice, gammaVectorB, erDefectiveX, erAlphaY, erGammaD,
    Matrix.mulVec, dotProduct, Fin.sum_univ_four,
    Matrix.det_succ_row_zero, Matrix.det_fin_three, Matrix.submatrix,
    Fin.succAbove, Fin.sum_univ_three, Matrix.one_apply]
  linear_combination (norm := (simp only [gammaQuotientB]; ring_nf))
    gammaQuotientB a b B R m u x y z * he

private theorem gamma_kernel_pair_parameter (u v x y : ℝ)
    (hn : (![0,0,v,-u] : Fin 4 → ℝ) ≠ 0) (h : v*x-u*y=0) :
    ∃ z : ℝ, x=u*z ∧ y=v*z := by
  by_cases hu : u=0
  · have hv : v ≠ 0 := by
      intro hv
      apply hn
      ext i
      fin_cases i <;> simp [hu,hv]
    refine ⟨y/v, ?_, ?_⟩
    · have hx : x=0 := (mul_eq_zero.mp (by simpa [hu] using h)).resolve_left hv
      simp [hu,hx]
    · field_simp
  · refine ⟨x/u, ?_, ?_⟩
    · field_simp
    · calc
        y = (v*x)/u := (eq_div_iff hu).mpr (by linarith)
        _ = v*(x/u) := by ring

/-- Gamma chart A supplies the same singular hyperplane as alpha. -/
private theorem er_gamma_chartA_mode2_linearFactor (a b B R m u : ℝ)
    (he : 4*a^2+4*b^2=1) (hn : erAlphaChartA a b ≠ 0)
    (v : Fin 4 → ℝ) (hv : erAlphaChartA a b ⬝ᵥ v = 0) :
    (mode2Slice 1 erDefectiveX (erAlphaY a b B R) (erGammaD a b m u) v).det = 0 := by
  have hn' : (![0,0,1-2*b,-(-2*a)] : Fin 4 → ℝ) ≠ 0 := by
    simpa [erAlphaChartA] using hn
  have hv' : (1-2*b)*v 2-(-2*a)*v 3=0 := by
    simpa [erAlphaChartA, dotProduct, Fin.sum_univ_four] using hv
  obtain ⟨z,hz2,hz3⟩ := gamma_kernel_pair_parameter (-2*a) (1-2*b) (v 2) (v 3) hn' hv'
  have heq : v=gammaVectorA a b (v 0) (v 1) z := by
    ext i
    fin_cases i <;> simp [gammaVectorA,hz2,hz3,mul_assoc]
  rw [heq]
  exact gamma_chartA_det a b B R m u _ _ _ he


/-- Gamma chart B supplies the same singular hyperplane as alpha. -/
private theorem er_gamma_chartB_mode2_linearFactor (a b B R m u : ℝ)
    (he : 4*a^2+4*b^2=1) (hn : erAlphaChartB a b ≠ 0)
    (v : Fin 4 → ℝ) (hv : erAlphaChartB a b ⬝ᵥ v = 0) :
    (mode2Slice 1 erDefectiveX (erAlphaY a b B R) (erGammaD a b m u) v).det = 0 := by
  have hn' : (![0,0,2*a,-(-(1+2*b))] : Fin 4 → ℝ) ≠ 0 := by
    simpa [erAlphaChartB] using hn
  have hv' : (2*a)*v 2-(-(1+2*b))*v 3=0 := by
    have hh : (2*a)*v 2+(1+2*b)*v 3=0 := by
      simpa [erAlphaChartB, dotProduct, Fin.sum_univ_four] using hv
    linarith
  obtain ⟨z,hz2,hz3⟩ := gamma_kernel_pair_parameter (-(1+2*b)) (2*a) (v 2) (v 3) hn' hv'
  have heq : v=gammaVectorB a b (v 0) (v 1) z := by
    ext i
    fin_cases i <;> simp [gammaVectorB,hz2,hz3,mul_assoc]
  rw [heq]
  exact gamma_chartB_det a b B R m u _ _ _ he


private theorem gamma_tensor_coordinates (a b B R m u : ℝ) :
    erGammaTensor a b B R m u =
      ![1, erDefectiveX, erAlphaY a b B R, erGammaD a b m u] := rfl

private theorem gamma_contraction_eq (a b B R m u : ℝ) (v : Fin 4 → ℝ) :
    (∑ i, v i • mode2 (erGammaTensor a b B R m u) i) =
      mode2Slice 1 erDefectiveX (erAlphaY a b B R) (erGammaD a b m u) v := by
  rw [gamma_tensor_coordinates]
  ext i j
  fin_cases j <;>
    simp [mode2Slice, mode2, modeB, Matrix.mulVec,
      dotProduct, Fin.sum_univ_four, Matrix.one_apply] <;> ring

private def gammaChartLinear (u : Fin 4 → ℝ) : (Fin 4 → ℝ) →ₗ[ℝ] ℝ :=
  ∑ i, u i • LinearMap.proj i

/-- The entire gamma family has real tensor rank at most eight, including all
zero and nonzero upper-block determinant strata. -/
theorem er_gamma_hasRankLe_eight (a b B R m u : ℝ)
    (he : 4*a^2+4*b^2=1) : HasRankLe (erGammaTensor a b B R m u) 8 := by
  classical
  rcases er_alpha_two_chart_nonzero a b he with hn | hn
  · apply singularPlane_mode2_linearFactor_hasRankLe_eight_of_plane_bound
      singularThreeSpace_hasRankLe_eight_unconditional _ (gammaChartLinear (erAlphaChartA a b))
    intro v hv
    rw [gamma_contraction_eq]
    apply er_gamma_chartA_mode2_linearFactor a b B R m u he hn v
    simpa [gammaChartLinear, dotProduct] using hv
  · apply singularPlane_mode2_linearFactor_hasRankLe_eight_of_plane_bound
      singularThreeSpace_hasRankLe_eight_unconditional _ (gammaChartLinear (erAlphaChartB a b))
    intro v hv
    rw [gamma_contraction_eq]
    apply er_gamma_chartB_mode2_linearFactor a b B R m u he hn v
    simpa [gammaChartLinear, dotProduct] using hv

/-! ## Zero norm and normalization of a positive defective slice -/

/-- If the norm vanishes on the traceless complement, the determinant vanishes
on a hyperplane, and the singular-plane theorem closes the tensor. -/
theorem er_zero_traceNorm_hasRankLe_eight (T : Tensor3 ℝ 4 4 4)
    (hER : IsEverywhereRepeatedNormalized T)
    (hz : ∀ X ∈ Submodule.span ℝ (Set.range T), X.trace = 0 → erTraceNorm X = 0) :
    HasRankLe T 8 := by
  classical
  let φ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ := ∑ i, (T i).trace • LinearMap.proj i
  apply singular_hyperplane_hasRankLe_eight T φ
  intro x hx
  have htr : (leafMatrix T x).trace = 0 := by
    simpa [φ, leafMatrix, Matrix.trace_sum, Matrix.trace_smul, mul_comm] using hx
  have hmem : leafMatrix T x ∈ Submodule.span ℝ (Set.range T) :=
    (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mpr ⟨x, rfl⟩
  rw [(er_traceless_identities T hER _ hmem htr).2.2.1, hz _ hmem htr]
  norm_num

/-- Nondegeneracy rules out an identically zero norm on the traceless complement. -/
theorem er_nondegenerate_exists_nonzero_traceNorm (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T) (hER : IsEverywhereRepeatedNormalized T) :
    ∃ X ∈ Submodule.span ℝ (Set.range T), X.trace = 0 ∧ erTraceNorm X ≠ 0 := by
  classical
  by_contra! hz
  let φ : (Fin 4 → ℝ) →ₗ[ℝ] ℝ := ∑ i, (T i).trace • LinearMap.proj i
  apply hnd
  refine Or.inr (Or.inr (Or.inr (Or.inl ⟨φ, ?_⟩)))
  intro x hx
  have htr : (leafMatrix T x).trace = 0 := by
    simpa [φ, leafMatrix, Matrix.trace_sum, Matrix.trace_smul, mul_comm] using hx
  have hmem : leafMatrix T x ∈ Submodule.span ℝ (Set.range T) :=
    (Submodule.mem_span_range_iff_exists_fun (R := ℝ)).mpr ⟨x, rfl⟩
  rw [(er_traceless_identities T hER _ hmem htr).2.2.1, hz _ hmem htr]
  norm_num

/-- The elementary defective Jordan-frame construction uses no division assumption. -/
private theorem er_defective_slice_conjugate
    (X : Matrix (Fin 4) (Fin 4) ℝ)
    (hsq2 : (X ^ 2 + 1) ^ 2 = 0) (hne : X ^ 2 + 1 ≠ 0) :
    ∃ P : Matrix (Fin 4) (Fin 4) ℝ, P.det ≠ 0 ∧ P⁻¹ * X * P = erDefectiveX := by
  let N := X ^ 2 + 1
  have hN2 : N * N = 0 := by simpa [N, pow_two] using hsq2
  have hNX : N * X = X * N := by
    dsimp [N]; rw [add_mul, mul_add, one_mul, mul_one, pow_two, mul_assoc]
  have hex : ∃ i j : Fin 4, N i j ≠ 0 := by
    by_contra! hall; apply hne; ext i j; exact hall i j
  obtain ⟨i₀, j₀, hij⟩ := hex
  let v : Fin 4 → ℝ := e j₀
  let w : Fin 4 → ℝ := N *ᵥ v
  have hw : w ≠ 0 := by
    intro h0
    have hi := congrFun h0 i₀
    simp only [w, Matrix.mulVec, dotProduct, v, e, Pi.zero_apply] at hi
    have hcol : ∑ k : Fin 4, N i₀ k * (if k = j₀ then (1 : ℝ) else 0) = N i₀ j₀ := by simp
    rw [hcol] at hi; exact hij hi
  have hNw : N *ᵥ w = 0 := by
    dsimp [w]; rw [Matrix.mulVec_mulVec, hN2, Matrix.zero_mulVec]
  have hNXw : N *ᵥ (X *ᵥ w) = 0 := by
    rw [Matrix.mulVec_mulVec, hNX, ← Matrix.mulVec_mulVec, hNw, Matrix.mulVec_zero]
  have hNXv : N *ᵥ (X *ᵥ v) = X *ᵥ w := by
    dsimp [w]; rw [Matrix.mulVec_mulVec, hNX, ← Matrix.mulVec_mulVec]
  have hX2w : X *ᵥ (X *ᵥ w) = -w := by
    have h1 : (X ^ 2 + 1) *ᵥ w = 0 := hNw
    rw [Matrix.add_mulVec, pow_two, ← Matrix.mulVec_mulVec, Matrix.one_mulVec] at h1
    exact eq_neg_of_add_eq_zero_left h1
  have hX2v : X *ᵥ (X *ᵥ v) = w - v := by
    have h1 : (X ^ 2 + 1) *ᵥ v = w := rfl
    rw [Matrix.add_mulVec, pow_two, ← Matrix.mulVec_mulVec, Matrix.one_mulVec] at h1
    exact eq_sub_of_add_eq h1
  let c₀ : Fin 4 → ℝ := (-(1 / 2 : ℝ)) • (X *ᵥ w)
  let c₁ : Fin 4 → ℝ := (1 / 2 : ℝ) • w
  let c₂ : Fin 4 → ℝ := v
  let c₃ : Fin 4 → ℝ := X *ᵥ v + (1 / 2 : ℝ) • (X *ᵥ w)
  let P : Matrix (Fin 4) (Fin 4) ℝ :=
    fun r c => (![c₀, c₁, c₂, c₃] : Fin 4 → Fin 4 → ℝ) c r
  have hlin_w (a b : ℝ) (hab : a • w + b • (X *ᵥ w) = 0) : a = 0 ∧ b = 0 := by
    have h1 := congrArg (fun u => (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) - b • X) *ᵥ u) hab
    simp only [Matrix.mulVec_zero, Matrix.sub_mulVec, Matrix.mulVec_add,
      Matrix.smul_mulVec, Matrix.mulVec_smul, Matrix.one_mulVec, hX2w, smul_neg] at h1
    have h2 : (a ^ 2 + b ^ 2) • w = 0 := by
      ext i
      have hi := congrFun h1 i
      simp only [Pi.sub_apply, Pi.add_apply, Pi.smul_apply, Pi.neg_apply,
        Pi.zero_apply, smul_eq_mul] at hi ⊢
      linarith
    obtain ⟨idx, hidx⟩ := Function.ne_iff.mp hw
    have hsum : a ^ 2 + b ^ 2 = 0 :=
      (mul_eq_zero.mp (by simpa using congrFun h2 idx)).resolve_right hidx
    exact ⟨by nlinarith [sq_nonneg b], by nlinarith [sq_nonneg a]⟩
  have hPunit : IsUnit P := by
    apply Matrix.linearIndependent_col_iff_isUnit.mp
    apply Fintype.linearIndependent_iff.mpr
    intro a ha j
    change (∑ l : Fin 4, a l • (![c₀, c₁, c₂, c₃] : Fin 4 → _) l) = 0 at ha
    have hsum : a 0 • c₀ + a 1 • c₁ + a 2 • c₂ + a 3 • c₃ = 0 := by
      simpa [Fin.sum_univ_four] using ha
    have hNapp := congrArg (fun u => N *ᵥ u) hsum
    simp only [Matrix.mulVec_zero, Matrix.mulVec_add, Matrix.mulVec_smul,
      c₀, c₁, c₂, c₃, hNw, hNXw, hNXv, smul_zero, add_zero, zero_add] at hNapp
    have h23 : a 2 • w + a 3 • (X *ᵥ w) = 0 := by simpa [w] using hNapp
    obtain ⟨ha2, ha3⟩ := hlin_w (a 2) (a 3) h23
    rw [ha2, ha3, zero_smul, zero_smul, add_zero, add_zero] at hsum
    have h01 : ((1 / 2 : ℝ) * a 1) • w + (-(1 / 2 : ℝ) * a 0) • (X *ᵥ w) = 0 := by
      ext i
      have hi := congrFun hsum i
      simp only [c₀, c₁, Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at hi ⊢
      linarith
    obtain ⟨hb1, hb0⟩ := hlin_w _ _ h01
    fin_cases j
    · change a 0 = 0; linarith
    · change a 1 = 0; linarith
    · exact ha2
    · exact ha3
  have hPdet : P.det ≠ 0 := isUnit_iff_ne_zero.mp ((Matrix.isUnit_iff_isUnit_det P).mp hPunit)
  have hXP : X * P = P * erDefectiveX := by
    ext r c
    change (X *ᵥ (![c₀, c₁, c₂, c₃] : Fin 4 → _) c) r = ∑ k : Fin 4, P r k * erDefectiveX k c
    fin_cases c
    · change (X *ᵥ c₀) r = ∑ k : Fin 4, P r k * erDefectiveX k 0
      simp [c₀, c₁, P, erDefectiveX, Matrix.mulVec_neg, Matrix.mulVec_smul, hX2w, Fin.sum_univ_four]
    · change (X *ᵥ c₁) r = ∑ k : Fin 4, P r k * erDefectiveX k 1
      simp [c₀, c₁, P, erDefectiveX, Matrix.mulVec_smul, Fin.sum_univ_four]
    · change (X *ᵥ c₂) r = ∑ k : Fin 4, P r k * erDefectiveX k 2
      simp [c₀, c₂, c₃, P, erDefectiveX, Fin.sum_univ_four]
    · change (X *ᵥ c₃) r = ∑ k : Fin 4, P r k * erDefectiveX k 3
      simp [c₁, c₂, c₃, P, erDefectiveX, Matrix.mulVec_add, Matrix.mulVec_smul, hX2v, hX2w,
        Fin.sum_univ_four]
      ring
  refine ⟨P, hPdet, ?_⟩
  rw [Matrix.mul_assoc, hXP, ← Matrix.mul_assoc,
    Matrix.nonsing_inv_mul P (isUnit_iff_ne_zero.mpr hPdet), Matrix.one_mul]


/-- A positive-norm defective element can be scaled and conjugated to the
fixed defective generator, while remaining in the original slice span. -/
theorem er_positive_defective_slice_normalization (T : Tensor3 ℝ 4 4 4)
    (hER : IsEverywhereRepeatedNormalized T)
    (X : Matrix (Fin 4) (Fin 4) ℝ)
    (hX : X ∈ Submodule.span ℝ (Set.range T)) (htr : X.trace = 0)
    (hn : 0 < erTraceNorm X)
    (hdef : X ^ 2 + erTraceNorm X • (1 : Matrix (Fin 4) (Fin 4) ℝ) ≠ 0) :
    ∃ (Y P : Matrix (Fin 4) (Fin 4) ℝ),
      Y ∈ Submodule.span ℝ (Set.range T) ∧ Y.trace = 0 ∧ erTraceNorm Y = 1 ∧
      (Y ^ 2 + 1) ^ 2 = 0 ∧ Y ^ 2 + 1 ≠ 0 ∧ P.det ≠ 0 ∧ P⁻¹ * Y * P = !![0,-1,1,0; 1,0,0,1; 0,0,0,-1; 0,0,1,0] := by
  let s := (Real.sqrt (erTraceNorm X))⁻¹
  have hs : s ^ 2 * erTraceNorm X = 1 := by
    dsimp [s]
    rw [inv_pow, Real.sq_sqrt hn.le, inv_mul_cancel₀ hn.ne']
  have hs0 : s ≠ 0 := inv_ne_zero (Real.sqrt_pos.mpr hn).ne'
  let Y := s • X
  have hY : Y ∈ Submodule.span ℝ (Set.range T) := Submodule.smul_mem _ s hX
  have hYtr : Y.trace = 0 := by simp [Y, Matrix.trace_smul, htr]
  have hYn : erTraceNorm Y = 1 := by
    dsimp only [Y]
    rw [erTraceNorm_smul, hs]
  have hYpow : Y ^ 2 = s ^ 2 • X ^ 2 := by
    simp [Y, pow_two, smul_smul]
  have hres : Y ^ 2 + 1 = s ^ 2 • (X ^ 2 + erTraceNorm X • (1 : Matrix (Fin 4) (Fin 4) ℝ)) := by
    rw [smul_add, smul_smul, hs, one_smul, hYpow]
  have hYnz : Y ^ 2 + 1 ≠ 0 := by
    rw [hres]
    exact smul_ne_zero (pow_ne_zero 2 hs0) hdef
  have hYnil : (Y ^ 2 + 1) ^ 2 = 0 := by
    simpa [hYn] using (er_traceless_identities T hER Y hY hYtr).1
  obtain ⟨P, hP, hconj⟩ := er_defective_slice_conjugate Y hYnil hYnz
  exact ⟨Y, P, hY, hYtr, hYn, hYnil, hYnz, hP, hconj⟩

/-! ## Detecting a defective element inside the positive cone -/

/-- The quadratic-identity residual on a traceless matrix. -/
def erSquareResidual (X : Matrix (Fin 4) (Fin 4) ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  X ^ 2 + erTraceNorm X • 1

/-- A second difference recovers the quadratic leading coefficient of the residual. -/
theorem erSquareResidual_second_difference
    (X D : Matrix (Fin 4) (Fin 4) ℝ) (t : ℝ) :
    erSquareResidual (X + t • D) + erSquareResidual (X - t • D) =
      (2 : ℝ) • erSquareResidual X + (2 * t ^ 2) • erSquareResidual D := by
  ext i j
  simp [erSquareResidual, erTraceNorm, pow_two, Matrix.mul_apply,
    Matrix.trace, Matrix.diag, Fin.sum_univ_four]
  ring

/-- A nonzero quadratic residual cannot vanish on the positive-norm cone.
The second-difference identity avoids any need to invoke polynomial density. -/
theorem er_exists_positive_defective_in_submodule
    (V : Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ))
    (hpos : ∃ X ∈ V, 0 < erTraceNorm X)
    (hdef : ∃ D ∈ V, erSquareResidual D ≠ 0) :
    ∃ Y ∈ V, 0 < erTraceNorm Y ∧ erSquareResidual Y ≠ 0 := by
  obtain ⟨X, hXV, hXpos⟩ := hpos
  obtain ⟨D, hDV, hDdef⟩ := hdef
  by_contra! hz
  have hcont : Continuous (fun t : ℝ => erTraceNorm (X + t • D)) := by
    change Continuous (fun t : ℝ =>
      -(∑ i : Fin 4, ∑ k : Fin 4, (X i k + t * D i k) * (X k i + t * D k i)) / 4)
    fun_prop
  have hev : ∀ᶠ t : ℝ in nhds 0, 0 < erTraceNorm (X + t • D) :=
    (hcont.tendsto 0).eventually (isOpen_Ioi.mem_nhds (by simpa using hXpos))
  obtain ⟨ε, hε, hball⟩ := Metric.eventually_nhds_iff.mp hev
  have hp : 0 < erTraceNorm (X + (ε / 2) • D) := hball (by
    rw [Real.dist_eq, sub_zero, abs_of_pos (half_pos hε)]
    exact half_lt_self hε)
  have hm : 0 < erTraceNorm (X - (ε / 2) • D) := by
    have hh := hball (y := -(ε / 2)) (by
      rw [Real.dist_eq, sub_zero, abs_neg, abs_of_pos (half_pos hε)]
      exact half_lt_self hε)
    simpa [neg_smul, sub_eq_add_neg] using hh
  have hplus : erSquareResidual (X + (ε / 2) • D) = 0 :=
    hz _ (V.add_mem hXV (V.smul_mem _ hDV)) hp
  have hminus : erSquareResidual (X - (ε / 2) • D) = 0 :=
    hz _ (V.sub_mem hXV (V.smul_mem _ hDV)) hm
  have hsecond := erSquareResidual_second_difference X D (ε / 2)
  rw [hplus, hminus, hz X hXV hXpos, smul_zero, zero_add, zero_add] at hsecond
  exact hDdef ((smul_eq_zero.mp hsecond.symm).resolve_left (by positivity))

end Maxrank444.Real
