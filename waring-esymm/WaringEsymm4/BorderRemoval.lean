module

public import WaringEsymm4.BorderRank
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.LinearAlgebra.Dimension.LinearMap
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Topology.Instances.Matrix
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.MetricSpace.Sequences

/-!
# Matrix tools for squarefree border removal

All matrices here are full matrices: repeated symmetric coordinates must
be retained until after the projections have been applied.
-/

@[expose] public section

namespace WaringEsymm4

open Filter Matrix Topology

section Matrices

variable {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]

omit [DecidableEq I] in
/-- Matrix rank cannot increase in an entrywise limit with a uniform rank bound. -/
theorem matrix_rank_le_of_tendsto (M : ℕ → Matrix I J ℂ) (M₀ : Matrix I J ℂ)
    (k : ℕ) (hM : Tendsto M atTop (nhds M₀))
    (hk : ∀ᶠ t in atTop, (M t).rank ≤ k) : M₀.rank ≤ k := by
  let T : Matrix I J ℂ →ₗ[ℂ] ((J → ℂ) →L[ℂ] (I → ℂ)) :=
    LinearMap.toContinuousLinearMap.toLinearMap.comp Matrix.toLin'.toLinearMap
  have hT : Tendsto (fun t => T (M t)) atTop (nhds (T M₀)) :=
    T.continuous_of_finiteDimensional.continuousAt.tendsto.comp hM
  by_contra h
  have hopen := isOpen_setOfPred_nat_le_rank (𝕜 := ℂ) (E := J → ℂ) (F := I → ℂ) (k + 1)
  have hmem : T M₀ ∈ {f : (J → ℂ) →L[ℂ] (I → ℂ) |
      ((k + 1 : ℕ) : Cardinal) ≤ (f : (J → ℂ) →ₗ[ℂ] (I → ℂ)).rank} := by
    change ((k + 1 : ℕ) : Cardinal) ≤ Module.rank ℂ M₀.mulVecLin.range
    rw [← Module.finrank_eq_rank]
    exact_mod_cast (show k + 1 ≤ M₀.rank by omega)
  have hev := hT.eventually (hopen.mem_nhds hmem)
  obtain ⟨t, ht, hkt⟩ := (hev.and hk).exists
  change ((k + 1 : ℕ) : Cardinal) ≤ Module.rank ℂ (M t).mulVecLin.range at ht
  rw [← Module.finrank_eq_rank] at ht
  have hlt : k + 1 ≤ (M t).rank := by exact_mod_cast ht
  omega

omit [Fintype I] [DecidableEq I] in
/-- Finite sums of matrices satisfy the usual subadditivity of rank. -/
theorem matrix_rank_sum_le {S : Type*} (s : Finset S) (M : S → Matrix I J ℂ) :
    (∑ j ∈ s, M j).rank ≤ ∑ j ∈ s, (M j).rank := by
  classical
  have h := LinearMap.rank_finsetSum_le s (fun j => Matrix.toLin' (M j))
  simp only [← map_sum] at h
  simp only [LinearMap.rank, ← Module.finrank_eq_rank] at h
  exact_mod_cast h

omit [DecidableEq I] in
/-- Exact annihilation removes summands before a limit is taken. -/
theorem matrix_rank_projected_sum_le {S : Type*} [Fintype S] [DecidableEq S]
    (M : S → Matrix I J ℂ) (P : Matrix I I ℂ) (Q : Matrix J J ℂ)
    (removed : Finset S) (D : ℕ) (hD : ∀ j, (M j).rank ≤ D)
    (hkill : ∀ j ∈ removed, P * M j * Q = 0) :
    (P * (∑ j, M j) * Q).rank ≤ (Fintype.card S - removed.card) * D := by
  classical
  let remaining := Finset.univ \ removed
  have heq : P * (∑ j, M j) * Q = ∑ j ∈ remaining, P * M j * Q := by
    rw [Matrix.mul_sum, Matrix.sum_mul]
    symm
    refine Finset.sum_subset (Finset.subset_univ _) fun j _ hj => ?_
    exact hkill j (by simpa [remaining] using hj)
  rw [heq]
  calc
    (∑ j ∈ remaining, P * M j * Q).rank ≤ ∑ j ∈ remaining, (P * M j * Q).rank :=
      matrix_rank_sum_le _ _
    _ ≤ ∑ _j ∈ remaining, D := Finset.sum_le_sum fun j _ =>
      ((Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)).trans (hD j)
    _ = (Fintype.card S - removed.card) * D := by
      simp [remaining, Finset.card_sdiff_of_subset (Finset.subset_univ removed)]

section CoordinateProjector

variable {S U : Type*} [Fintype S] [Fintype U] [DecidableEq S] [DecidableEq U]

/-- The exact projector on a symmetric factor, extended by the identity on a second factor.
The selected coordinate `p` is a repeated coordinate in applications. -/
noncomputable def factorProjector (u : S → ℂ) (p : S) : Matrix (S × U) (S × U) ℂ :=
  1 - Matrix.of (fun row col => if col.1 = p then
    if row.2 = col.2 then u row.1 / u p else 0 else 0)

omit [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] in
/-- Multiplication by the projector is a single explicit block row operation. -/
theorem factorProjector_mul_apply (u : S → ℂ) (p : S)
    (M : Matrix (S × U) J ℂ) (s : S) (i : U) (j : J) :
    (factorProjector (U := U) u p * M) (s, i) j =
      M (s, i) j - (u s / u p) * M (p, i) j := by
  rw [factorProjector, Matrix.sub_mul, Matrix.one_mul]
  simp [Matrix.sub_apply, Matrix.mul_apply, Fintype.sum_prod_type,
    ite_mul, Finset.sum_ite_eq, Finset.sum_ite_eq']

omit [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] in
/-- The projector fixes every matrix whose selected block row vanishes. -/
theorem factorProjector_mul_eq_self (u : S → ℂ) (p : S)
    (M : Matrix (S × U) J ℂ) (hz : ∀ i j, M (p, i) j = 0) :
    factorProjector (U := U) u p * M = M := by
  ext ⟨s, i⟩ j
  simp [factorProjector_mul_apply, hz]

omit [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] in
/-- Exact annihilation of a summand with a specified symmetric factor.
The scalar `c` may be arbitrarily large, small, or zero. -/
theorem factorProjector_mul_eq_zero (u : S → ℂ) (p : S) (hu : u p ≠ 0)
    (M : Matrix (S × U) J ℂ) (c : ℂ) (W : Matrix U J ℂ)
    (hM : ∀ s i j, M (s, i) j = c * u s * W i j) :
    factorProjector (U := U) u p * M = 0 := by
  ext ⟨s, i⟩ j
  rw [factorProjector_mul_apply, hM, hM]
  simp only [Matrix.zero_apply]
  field_simp
  ring

omit [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] [Fintype S] [Fintype U] in
/-- Convergent symmetric factors give convergent exact projectors on every nonzero chart. -/
theorem tendsto_factorProjector {X : Type*} {l : Filter X}
    (u : X → S → ℂ) (u₀ : S → ℂ) (p : S)
    (h : Tendsto u l (nhds u₀)) (hu : u₀ p ≠ 0) :
    Tendsto (fun t => factorProjector (U := U) (u t) p) l
      (nhds (factorProjector (U := U) u₀ p)) := by
  apply tendsto_pi_nhds.2 fun row => tendsto_pi_nhds.2 fun col => ?_
  simp only [factorProjector, Matrix.sub_apply, Matrix.of_apply]
  split_ifs <;> first
    | exact tendsto_const_nhds.sub ((tendsto_pi_nhds.1 h row.1).div
        (tendsto_pi_nhds.1 h p) hu)
    | exact tendsto_const_nhds

omit [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] in
/-- On a nonzero chart the operator is an exact idempotent projector. -/
theorem factorProjector_idempotent (u : S → ℂ) (p : S) (hu : u p ≠ 0) :
    factorProjector (U := U) u p * factorProjector (U := U) u p =
      factorProjector (U := U) u p := by
  apply factorProjector_mul_eq_self
  intro i ⟨s, k⟩
  by_cases hs : s = p <;> by_cases hik : i = k <;>
    simp [factorProjector, Matrix.sub_apply, Matrix.one_apply, Prod.ext_iff,
      hs, hik, hu, eq_comm]

end CoordinateProjector

section Limits

variable {K : Type*} [Fintype K]

omit [DecidableEq I] [DecidableEq J] [Fintype I] [Fintype K] in
/-- Rectangular matrix multiplication respects entrywise convergence. -/
theorem tendsto_matrix_mul (A : ℕ → Matrix I J ℂ) (B : ℕ → Matrix J K ℂ)
    (A₀ : Matrix I J ℂ) (B₀ : Matrix J K ℂ)
    (hA : Tendsto A atTop (nhds A₀)) (hB : Tendsto B atTop (nhds B₀)) :
    Tendsto (fun t => A t * B t) atTop (nhds (A₀ * B₀)) := by
  have hc : Continuous (fun p : Matrix I J ℂ × Matrix J K ℂ => p.1 * p.2) :=
    continuous_fst.matrix_mul continuous_snd
  exact (hc.tendsto (A₀, B₀)).comp (hA.prodMk_nhds hB)

end Limits

omit [DecidableEq I] in
/-- The complete limiting step of border removal. Projections are applied to the
whole convergent sum, so individual summands need not be bounded or convergent. -/
theorem matrix_border_removal_of_projectors {S : Type*} [Fintype S] [DecidableEq S]
    (M : ℕ → S → Matrix I J ℂ) (M₀ : Matrix I J ℂ)
    (P : ℕ → Matrix I I ℂ) (P₀ : Matrix I I ℂ)
    (Q : ℕ → Matrix J J ℂ) (Q₀ : Matrix J J ℂ)
    (removed : Finset S) (D : ℕ)
    (hM : Tendsto (fun t => ∑ j, M t j) atTop (nhds M₀))
    (hP : Tendsto P atTop (nhds P₀)) (hQ : Tendsto Q atTop (nhds Q₀))
    (hfix : P₀ * M₀ * Q₀ = M₀)
    (hD : ∀ t j, (M t j).rank ≤ D)
    (hkill : ∀ᶠ t in atTop, ∀ j ∈ removed, P t * M t j * Q t = 0) :
    M₀.rank ≤ (Fintype.card S - removed.card) * D := by
  apply matrix_rank_le_of_tendsto (fun t => P t * (∑ j, M t j) * Q t)
    M₀ ((Fintype.card S - removed.card) * D)
  · rw [← hfix]
    exact tendsto_matrix_mul _ _ _ _ (tendsto_matrix_mul _ _ _ _ hP hM) hQ
  · exact hkill.mono fun t ht => matrix_rank_projected_sum_le (M t) (P t) (Q t)
      removed D (hD t) ht

end Matrices

/-- Every vector, including zero, has a unit direction and a scalar amplitude. -/
theorem exists_unit_direction {n : ℕ} (hn : 0 < n) (v : Fin n → ℂ) :
    ∃ (c : ℂ) (u : Fin n → ℂ), ‖u‖ = 1 ∧ v = c • u := by
  classical
  let : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  by_cases hv : v = 0
  · exact ⟨0, 1, norm_one, by simp [hv]⟩
  · have hnorm : ‖v‖ ≠ 0 := norm_ne_zero_iff.mpr hv
    have hc : (‖v‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hnorm
    refine ⟨(‖v‖ : ℂ), (‖v‖ : ℂ)⁻¹ • v, ?_, ?_⟩
    · rw [norm_smul, norm_inv, Complex.norm_real, Real.norm_of_nonneg (norm_nonneg v)]
      exact inv_mul_cancel₀ hnorm
    · rw [smul_smul, mul_inv_cancel₀ hc, one_smul]

/-- A common subsequence of two projective directions, represented on unit spheres.
Amplitudes are kept separately and are not assumed bounded. -/
structure DirectionSubsequence {n : ℕ} (v w : ℕ → Fin n → ℂ) where
  index : ℕ → ℕ
  strictMono : StrictMono index
  first : ℕ → Fin n → ℂ
  second : ℕ → Fin n → ℂ
  firstLimit : Fin n → ℂ
  secondLimit : Fin n → ℂ
  firstTendsto : Tendsto first atTop (nhds firstLimit)
  secondTendsto : Tendsto second atTop (nhds secondLimit)
  firstNorm : ‖firstLimit‖ = 1
  secondNorm : ‖secondLimit‖ = 1
  firstScale : ℕ → ℂ
  secondScale : ℕ → ℂ
  first_eq : ∀ t, v (index t) = firstScale t • first t
  second_eq : ∀ t, w (index t) = secondScale t • second t

/-- Compactness supplies convergent directions even for zero summands and collisions. -/
theorem exists_directionSubsequence {n : ℕ} (hn : 0 < n)
    (v w : ℕ → Fin n → ℂ) : Nonempty (DirectionSubsequence v w) := by
  classical
  choose c u hu hv using fun t => exists_unit_direction hn (v t)
  choose e z hz hw using fun t => exists_unit_direction hn (w t)
  let S : Set ((Fin n → ℂ) × (Fin n → ℂ)) :=
    Metric.sphere 0 1 ×ˢ Metric.sphere 0 1
  have hcompact : IsCompact S := (isCompact_sphere 0 1).prod (isCompact_sphere 0 1)
  have hmem : ∀ t, (u t, z t) ∈ S := fun t => ⟨by simp [hu t], by simp [hz t]⟩
  obtain ⟨⟨u₀, z₀⟩, hlim, φ, hφ, hconv⟩ := hcompact.tendsto_subseq hmem
  exact ⟨{
    index := φ
    strictMono := hφ
    first := fun t => u (φ t)
    second := fun t => z (φ t)
    firstLimit := u₀
    secondLimit := z₀
    firstTendsto := (continuous_fst.tendsto _).comp hconv
    secondTendsto := (continuous_snd.tendsto _).comp hconv
    firstNorm := by simpa [S, Metric.mem_sphere] using hlim.1
    secondNorm := by simpa [S, Metric.mem_sphere] using hlim.2
    firstScale := fun t => c (φ t)
    secondScale := fun t => e (φ t)
    first_eq := fun t => hv (φ t)
    second_eq := fun t => hw (φ t) }⟩

/-- Divided-power evaluation in a symmetric factor. -/
noncomputable def symmetricEval {n k : ℕ} (v : Fin n → ℂ) (α : ExpDeg n k) : ℂ :=
  ∏ i, v i ^ (α.1 i : ℕ)

/-- Rescaling a direction changes every degree-`k` evaluation by the same scalar. -/
theorem symmetricEval_smul {n k : ℕ} (c : ℂ) (v : Fin n → ℂ) (α : ExpDeg n k) :
    symmetricEval (c • v) α = c ^ k * symmetricEval v α := by
  simp [symmetricEval, mul_pow, Finset.prod_mul_distrib, Finset.prod_pow_eq_pow_sum, α.2]

/-- A repeated coordinate evaluates to the corresponding coordinate power. -/
theorem symmetricEval_purePowExp {n k : ℕ} (v : Fin n → ℂ) (i : Fin n) :
    symmetricEval v (purePowExp (k := k) i) = v i ^ k := by
  classical
  unfold symmetricEval
  rw [Finset.prod_eq_single i]
  · simp [purePowExp]
  · intro j _ hj
    simp [purePowExp, hj]
  · intro h
    exact (h (Finset.mem_univ i)).elim

/-- Symmetric monomial evaluations vary continuously with the direction. -/
theorem tendsto_symmetricEval {n k : ℕ} (v : ℕ → Fin n → ℂ) (v₀ : Fin n → ℂ)
    (hv : Tendsto v atTop (nhds v₀)) :
    Tendsto (fun t => symmetricEval (k := k) (v t)) atTop (nhds (symmetricEval (k := k) v₀)) := by
  apply tendsto_pi_nhds.2 fun α => ?_
  exact tendsto_finsetProd _ fun i _ => (tendsto_pi_nhds.1 hv i).pow _

/-- Structural hypotheses for a bilinear flattening with two symmetric factors.
The finite coefficient formula makes coefficientwise continuity explicit.
The factorization is bilinear rather than Hermitian. -/
structure SymmetricFlattening (n d a b D : ℕ) (U W : Type*) [Fintype U] [Fintype W] where
  toLinearMap : MvPolynomial (Fin n) ℂ →ₗ[ℂ]
    Matrix (ExpDeg n b × U) (ExpDeg n a × W) ℂ
  coefficientFormula : ∀ row col, ∃ (s : Finset (Fin n →₀ ℕ)) (c : (Fin n →₀ ℕ) → ℂ),
    ∀ F, toLinearMap F row col = ∑ γ ∈ s, c γ * F.coeff γ
  pureFactor : ∀ v : Fin n → ℂ, ∃ T : Matrix U W ℂ, ∀ α i β j,
    toLinearMap (linearForm v ^ d) (α, i) (β, j) =
      symmetricEval v α * T i j * symmetricEval v β
  pureRank : ∀ v : Fin n → ℂ, (toLinearMap (linearForm v ^ d)).rank ≤ D

namespace SymmetricFlattening

variable {n d a b D : ℕ} {U W : Type*} [Fintype U] [Fintype W]
variable (Φ : SymmetricFlattening n d a b D U W)

/-- The finite coefficient formula sends coefficientwise limits to matrix limits. -/
theorem tendsto_of_coeff (F : ℕ → MvPolynomial (Fin n) ℂ) (F₀ : MvPolynomial (Fin n) ℂ)
    (hF : ∀ γ, Tendsto (fun t => (F t).coeff γ) atTop (nhds (F₀.coeff γ))) :
    Tendsto (fun t => Φ.toLinearMap (F t)) atTop (nhds (Φ.toLinearMap F₀)) := by
  apply tendsto_pi_nhds.2 fun row => tendsto_pi_nhds.2 fun col => ?_
  obtain ⟨s, c, hc⟩ := Φ.coefficientFormula row col
  simp_rw [hc]
  exact tendsto_finsetSum _ fun γ _ => (hF γ).const_mul (c γ)

variable [DecidableEq U] [DecidableEq W]

omit [DecidableEq W] in
/-- A chart projector kills the full pure-power map, including its auxiliary factors. -/
theorem left_kill (v u : Fin n → ℂ) (c : ℂ) (hv : v = c • u)
    (p : ExpDeg n b) (hp : symmetricEval u p ≠ 0) :
    factorProjector (U := U) (symmetricEval u) p *
      Φ.toLinearMap (linearForm v ^ d) = 0 := by
  obtain ⟨T, hT⟩ := Φ.pureFactor v
  apply factorProjector_mul_eq_zero _ p hp _ (c ^ b)
    (Matrix.of fun i col => T i col.2 * symmetricEval v col.1)
  intro α i ⟨β, j⟩
  rw [hT]
  simp only [hv, symmetricEval_smul, Matrix.of_apply]
  ring

omit [DecidableEq U] in
/-- The bilinear transpose construction kills a different selected summand on the right. -/
theorem right_kill (v u : Fin n → ℂ) (c : ℂ) (hv : v = c • u)
    (q : ExpDeg n a) (hq : symmetricEval u q ≠ 0) :
    Φ.toLinearMap (linearForm v ^ d) *
      (factorProjector (U := W) (symmetricEval u) q)ᵀ = 0 := by
  obtain ⟨T, hT⟩ := Φ.pureFactor v
  have hz : factorProjector (U := W) (symmetricEval u) q *
      (Φ.toLinearMap (linearForm v ^ d))ᵀ = 0 := by
    apply factorProjector_mul_eq_zero _ q hq _ (c ^ a)
      (Matrix.of fun j row => T row.2 j * symmetricEval v row.1)
    intro β j ⟨α, i⟩
    simp only [Matrix.transpose_apply, Matrix.of_apply]
    rw [hT]
    simp only [hv, symmetricEval_smul]
    ring
  simpa only [Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.transpose_zero] using
    congrArg Matrix.transpose hz

/-- Two-sided squarefree border removal for a full bilinear flattening.
The repeated-coordinate support hypotheses hold for the squarefree tensor
flattenings in Theorem B. No condition on the amplitudes or on distinct limiting
directions is imposed. -/
theorem border_removal_two {r : ℕ} (hn : 0 < n) (hr : 2 ≤ r)
    (F : MvPolynomial (Fin n) ℂ)
    (hrows : ∀ i u col, Φ.toLinearMap F (purePowExp (k := b) i, u) col = 0)
    (hcols : ∀ j row w, Φ.toLinearMap F row (purePowExp (k := a) j, w) = 0)
    (hborder : HasBorderWaringDecompℂ d r F) :
    (Φ.toLinearMap F).rank ≤ (r - 2) * D := by
  classical
  obtain ⟨A, hA⟩ := hborder
  let j₀ : Fin r := ⟨0, by omega⟩
  let j₁ : Fin r := ⟨1, by omega⟩
  have hj : j₀ ≠ j₁ := by
    intro h
    have hval := congrArg Fin.val h
    change 0 = 1 at hval
    omega
  obtain ⟨s⟩ := exists_directionSubsequence hn (fun t => A t j₀) (fun t => A t j₁)
  have hnz₁ : s.firstLimit ≠ 0 := by
    intro h
    simpa [h] using s.firstNorm
  have hnz₂ : s.secondLimit ≠ 0 := by
    intro h
    simpa [h] using s.secondNorm
  obtain ⟨i, hi⟩ : ∃ i, s.firstLimit i ≠ 0 := by
    by_contra h
    push Not at h
    exact hnz₁ (funext h)
  obtain ⟨j, hjcoord⟩ : ∃ j, s.secondLimit j ≠ 0 := by
    by_contra h
    push Not at h
    exact hnz₂ (funext h)
  let p : ExpDeg n b := purePowExp i
  let q : ExpDeg n a := purePowExp j
  have hp : symmetricEval s.firstLimit p ≠ 0 := by
    rw [symmetricEval_purePowExp]
    exact pow_ne_zero _ hi
  have hq : symmetricEval s.secondLimit q ≠ 0 := by
    rw [symmetricEval_purePowExp]
    exact pow_ne_zero _ hjcoord
  let P := fun t => factorProjector (U := U) (symmetricEval (s.first t)) p
  let P₀ := factorProjector (U := U) (symmetricEval s.firstLimit) p
  let Q := fun t => (factorProjector (U := W) (symmetricEval (s.second t)) q)ᵀ
  let Q₀ := (factorProjector (U := W) (symmetricEval s.secondLimit) q)ᵀ
  have hu := tendsto_symmetricEval (k := b) s.first s.firstLimit s.firstTendsto
  have hv := tendsto_symmetricEval (k := a) s.second s.secondLimit s.secondTendsto
  have hP : Tendsto P atTop (nhds P₀) := tendsto_factorProjector _ _ p hu hp
  have hQt := tendsto_factorProjector (U := W) _ _ q hv hq
  have hQ : Tendsto Q atTop (nhds Q₀) :=
    tendsto_pi_nhds.2 fun row => tendsto_pi_nhds.2 fun col =>
      tendsto_pi_nhds.1 (tendsto_pi_nhds.1 hQt col) row
  have hpfix : P₀ * Φ.toLinearMap F = Φ.toLinearMap F :=
    factorProjector_mul_eq_self _ p _ (hrows i)
  have hqfix : Φ.toLinearMap F * Q₀ = Φ.toLinearMap F := by
    have ht := factorProjector_mul_eq_self (symmetricEval s.secondLimit) q
      (Φ.toLinearMap F)ᵀ (fun w row => hcols j row w)
    simpa only [Matrix.transpose_mul, Matrix.transpose_transpose] using congrArg Matrix.transpose ht
  let M := fun t k => Φ.toLinearMap (linearForm (A (s.index t) k) ^ d)
  let Fseq := fun t => ∑ k : Fin r, linearForm (A t k) ^ d
  have hFseq : ∀ γ, Tendsto (fun t => (Fseq t).coeff γ) atTop (nhds (F.coeff γ)) := by
    intro γ
    simpa only [Fseq, linearForm] using hA γ
  have hM : Tendsto (fun t => ∑ k : Fin r, M t k) atTop (nhds (Φ.toLinearMap F)) := by
    simpa only [M, Fseq, map_sum, Function.comp_def] using
      (Φ.tendsto_of_coeff Fseq F hFseq).comp s.strictMono.tendsto_atTop
  have hevp := (tendsto_pi_nhds.1 hu p).eventually (isOpen_ne.mem_nhds hp)
  have hevq := (tendsto_pi_nhds.1 hv q).eventually (isOpen_ne.mem_nhds hq)
  have hkill : ∀ᶠ t in atTop, ∀ k ∈ ({j₀, j₁} : Finset (Fin r)), P t * M t k * Q t = 0 := by
    filter_upwards [hevp, hevq] with t hpt hqt
    intro k hk
    simp only [Finset.mem_insert, Finset.mem_singleton] at hk
    rcases hk with rfl | rfl
    · change (factorProjector _ p * Φ.toLinearMap (linearForm (A (s.index t) j₀) ^ d)) * Q t = 0
      rw [Φ.left_kill _ _ _ (s.first_eq t) p hpt, Matrix.zero_mul]
    · change P t * Φ.toLinearMap (linearForm (A (s.index t) j₁) ^ d) *
          (factorProjector _ q)ᵀ = 0
      rw [Matrix.mul_assoc, Φ.right_kill _ _ _ (s.second_eq t) q hqt, Matrix.mul_zero]
  have hcard : ({j₀, j₁} : Finset (Fin r)).card = 2 := by simp [hj]
  have hbound := matrix_border_removal_of_projectors M (Φ.toLinearMap F) P P₀ Q Q₀
    {j₀, j₁} D hM hP hQ (by rw [hpfix, hqfix])
    (fun t k => Φ.pureRank (A (s.index t) k)) hkill
  simpa only [Fintype.card_fin, hcard] using hbound

/-- One-sided squarefree border removal on the output symmetric factor. -/
theorem border_removal_left {r : ℕ} (hn : 0 < n) (hr : 1 ≤ r)
    (F : MvPolynomial (Fin n) ℂ)
    (hrows : ∀ i u col, Φ.toLinearMap F (purePowExp (k := b) i, u) col = 0)
    (hborder : HasBorderWaringDecompℂ d r F) :
    (Φ.toLinearMap F).rank ≤ (r - 1) * D := by
  classical
  obtain ⟨A, hA⟩ := hborder
  let j₀ : Fin r := ⟨0, by omega⟩
  obtain ⟨s⟩ := exists_directionSubsequence hn (fun t => A t j₀) (fun t => A t j₀)
  have hnz : s.firstLimit ≠ 0 := by
    intro h
    simpa [h] using s.firstNorm
  obtain ⟨i, hi⟩ : ∃ i, s.firstLimit i ≠ 0 := by
    by_contra h
    push Not at h
    exact hnz (funext h)
  let p : ExpDeg n b := purePowExp i
  have hp : symmetricEval s.firstLimit p ≠ 0 := by
    rw [symmetricEval_purePowExp]
    exact pow_ne_zero _ hi
  let P := fun t => factorProjector (U := U) (symmetricEval (s.first t)) p
  let P₀ := factorProjector (U := U) (symmetricEval s.firstLimit) p
  have hu := tendsto_symmetricEval (k := b) s.first s.firstLimit s.firstTendsto
  have hP : Tendsto P atTop (nhds P₀) := tendsto_factorProjector _ _ p hu hp
  have hpfix : P₀ * Φ.toLinearMap F = Φ.toLinearMap F :=
    factorProjector_mul_eq_self _ p _ (hrows i)
  let M := fun t k => Φ.toLinearMap (linearForm (A (s.index t) k) ^ d)
  let Fseq := fun t => ∑ k : Fin r, linearForm (A t k) ^ d
  have hFseq : ∀ γ, Tendsto (fun t => (Fseq t).coeff γ) atTop (nhds (F.coeff γ)) := by
    intro γ
    simpa only [Fseq, linearForm] using hA γ
  have hM : Tendsto (fun t => ∑ k : Fin r, M t k) atTop (nhds (Φ.toLinearMap F)) := by
    simpa only [M, Fseq, map_sum, Function.comp_def] using
      (Φ.tendsto_of_coeff Fseq F hFseq).comp s.strictMono.tendsto_atTop
  have hevp := (tendsto_pi_nhds.1 hu p).eventually (isOpen_ne.mem_nhds hp)
  have hkill : ∀ᶠ t in atTop, ∀ k ∈ ({j₀} : Finset (Fin r)),
      P t * M t k * (1 : Matrix (ExpDeg n a × W) (ExpDeg n a × W) ℂ) = 0 := by
    filter_upwards [hevp] with t hpt
    intro k hk
    have hk' : k = j₀ := Finset.mem_singleton.mp hk
    subst k
    change (factorProjector _ p * Φ.toLinearMap (linearForm (A (s.index t) j₀) ^ d)) * 1 = 0
    rw [Φ.left_kill _ _ _ (s.first_eq t) p hpt, Matrix.zero_mul]
  have hbound := matrix_border_removal_of_projectors M (Φ.toLinearMap F) P P₀
    (fun _ => 1) 1 {j₀} D hM hP tendsto_const_nhds (by rw [hpfix, Matrix.mul_one])
    (fun t k => Φ.pureRank (A (s.index t) k)) hkill
  simpa only [Fintype.card_fin, Finset.card_singleton] using hbound

omit [DecidableEq U] [DecidableEq W] in
/-- Bilinear transposition exchanges the two symmetric factors. -/
noncomputable def transpose : SymmetricFlattening n d b a D W U where
  toLinearMap := {
    toFun := fun F => (Φ.toLinearMap F)ᵀ
    map_add' := fun F G => by simp
    map_smul' := fun c F => by simp }
  coefficientFormula := fun row col => Φ.coefficientFormula col row
  pureFactor := fun v => by
    obtain ⟨T, hT⟩ := Φ.pureFactor v
    refine ⟨Tᵀ, fun β j α i => ?_⟩
    change Φ.toLinearMap (linearForm v ^ d) (α, i) (β, j) =
      symmetricEval v β * T i j * symmetricEval v α
    rw [hT]
    ring
  pureRank := fun v => by
    change ((Φ.toLinearMap (linearForm v ^ d))ᵀ).rank ≤ D
    rw [Matrix.rank_transpose]
    exact Φ.pureRank v

omit [DecidableEq U] [DecidableEq W] in
/-- Evaluation of the transposed flattening. -/
@[simp] theorem transpose_apply (F : MvPolynomial (Fin n) ℂ) :
    Φ.transpose.toLinearMap F = (Φ.toLinearMap F)ᵀ := rfl

/-- One-sided squarefree border removal on the input symmetric factor. -/
theorem border_removal_right {r : ℕ} (hn : 0 < n) (hr : 1 ≤ r)
    (F : MvPolynomial (Fin n) ℂ)
    (hcols : ∀ j row w, Φ.toLinearMap F row (purePowExp (k := a) j, w) = 0)
    (hborder : HasBorderWaringDecompℂ d r F) :
    (Φ.toLinearMap F).rank ≤ (r - 1) * D := by
  have hrows : ∀ j w row, Φ.transpose.toLinearMap F (purePowExp (k := a) j, w) row = 0 := by
    simpa only [transpose_apply, Matrix.transpose_apply] using (fun j w row => hcols j row w)
  have h := Φ.transpose.border_removal_left hn hr F hrows hborder
  simpa only [transpose_apply, Matrix.rank_transpose] using h

omit [DecidableEq U] in
/-- The ordinary rank inequality for any coefficientwise-continuous flattening. -/
theorem border_rank_bound {r : ℕ} (F : MvPolynomial (Fin n) ℂ)
    (hborder : HasBorderWaringDecompℂ d r F) : (Φ.toLinearMap F).rank ≤ r * D := by
  classical
  obtain ⟨A, hA⟩ := hborder
  let Fseq := fun t => ∑ k : Fin r, linearForm (A t k) ^ d
  have hFseq : ∀ γ, Tendsto (fun t => (Fseq t).coeff γ) atTop (nhds (F.coeff γ)) := by
    intro γ
    simpa only [Fseq, linearForm] using hA γ
  apply matrix_rank_le_of_tendsto _ _ (r * D) (Φ.tendsto_of_coeff Fseq F hFseq)
  apply Filter.Eventually.of_forall
  intro t
  simp only [Fseq, map_sum]
  calc
    (∑ k : Fin r, Φ.toLinearMap (linearForm (A t k) ^ d)).rank ≤
        ∑ k : Fin r, (Φ.toLinearMap (linearForm (A t k) ^ d)).rank := matrix_rank_sum_le _ _
    _ ≤ ∑ _k : Fin r, D := Finset.sum_le_sum fun k _ => Φ.pureRank (A t k)
    _ = r * D := by simp

/-- Theorem B, including one-sided, unbordered, and small-length cases.
Repeated-coordinate support is required precisely on sides of degree at least two. -/
theorem border_removal {r : ℕ} (hn : 0 < n) (F : MvPolynomial (Fin n) ℂ)
    (hrows : 2 ≤ b → ∀ i u col, Φ.toLinearMap F (purePowExp (k := b) i, u) col = 0)
    (hcols : 2 ≤ a → ∀ j row w, Φ.toLinearMap F row (purePowExp (k := a) j, w) = 0)
    (hborder : HasBorderWaringDecompℂ d r F) :
    (Φ.toLinearMap F).rank ≤
      (r - (if 2 ≤ a then 1 else 0) - (if 2 ≤ b then 1 else 0)) * D := by
  by_cases hb : 2 ≤ b
  · by_cases ha : 2 ≤ a
    · by_cases hr : 2 ≤ r
      · simpa [ha, hb, Nat.sub_sub] using Φ.border_removal_two hn hr F (hrows hb) (hcols ha) hborder
      · by_cases hr' : 1 ≤ r
        · have hr1 : r = 1 := by omega
          simpa [ha, hb, hr1] using Φ.border_removal_left hn hr' F (hrows hb) hborder
        · have hr0 : r = 0 := by omega
          simpa [ha, hb, hr0] using Φ.border_rank_bound F hborder
    · by_cases hr : 1 ≤ r
      · simpa [ha, hb] using Φ.border_removal_left hn hr F (hrows hb) hborder
      · have hr0 : r = 0 := by omega
        simpa [ha, hb, hr0] using Φ.border_rank_bound F hborder
  · by_cases ha : 2 ≤ a
    · by_cases hr : 1 ≤ r
      · simpa [ha, hb] using Φ.border_removal_right hn hr F (hcols ha) hborder
      · have hr0 : r = 0 := by omega
        simpa [ha, hb, hr0] using Φ.border_rank_bound F hborder
    · simpa [ha, hb] using Φ.border_rank_bound F hborder


end SymmetricFlattening

end WaringEsymm4
