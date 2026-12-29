module

public import TensorRankCore.Tensor3.RealClosedTransfer
public import Mathlib.Topology.MetricSpace.HausdorffDimension
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Dimension bounds for maximal tensor rank

Two nonzero factors of each rank-one summand can be normalized at chosen
coordinates. The resulting finite family of polynomial charts has `r * (3*n-2)`
parameters over the ground field. Hausdorff dimension gives the lower bound.
-/

@[expose] public section

noncomputable section

namespace BMAsymptotics

open TensorRankCore

/-- A finite smooth cover cannot increase real dimension. -/
theorem finite_smooth_cover_dimension
    {I E F : Type*} [Fintype I]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (f : I → E → F) (hf : ∀ i, Differentiable ℝ (f i))
    (hcover : (⋃ i, Set.range (f i)) = Set.univ) :
    Module.finrank ℝ F ≤ Module.finrank ℝ E := by
  have hdim := iSup_le (fun i => (hf i).dimH_range_le)
  rw [← dimH_iUnion, hcover, Real.dimH_univ_eq_finrank] at hdim
  exact_mod_cast hdim

/-- Delete a chosen coordinate from an index distinct from it. -/
def omitIndex {n : ℕ} (p i : Fin n) (h : i ≠ p) : Fin (n - 1) :=
  ⟨if i.val < p.val then i.val else i.val - 1, by
    have := p.isLt
    have := i.isLt
    have : i.val ≠ p.val := fun he => h (Fin.ext he)
    split <;> omega⟩

/-- Reinsert the gap in a coordinate index. -/
def skipIndex {n : ℕ} (p : Fin n) (i : Fin (n - 1)) : Fin n :=
  ⟨if i.val < p.val then i.val else i.val + 1, by
    have := p.isLt
    have := i.isLt
    split <;> omega⟩

/-- Reinsertion recovers every coordinate other than the pivot. -/
theorem skipIndex_omitIndex {n : ℕ} (p i : Fin n) (h : i ≠ p) :
    skipIndex p (omitIndex p i h) = i := by
  apply Fin.ext
  have := p.isLt
  have := i.isLt
  have : i.val ≠ p.val := fun he => h (Fin.ext he)
  simp only [skipIndex, omitIndex]
  split
  · rfl
  · split <;> omega

/-- The affine vector with pivot coordinate one. -/
def normalizedVector {K : Type*} [One K] {n : ℕ}
    (p : Fin n) (x : Fin (n - 1) → K) (i : Fin n) : K :=
  if h : i = p then 1 else x (omitIndex p i h)

/-- Chart parameters: two normalized factors and one unrestricted factor per term. -/
abbrev RankChartDomain (K : Type*) (n r : ℕ) :=
  Fin r → (Fin (n - 1) → K) × (Fin (n - 1) → K) × (Fin n → K)

/-- Normalized rank decomposition chart, polynomial in all its parameters. -/
def rankChart {K : Type*} [CommSemiring K] {n r : ℕ}
    (σ : Fin r → Fin n × Fin n) (x : RankChartDomain K n r) : Tensor3 K n n n :=
  fun k i j => ∑ l : Fin r,
    normalizedVector (σ l).1 (x l).1 i *
      normalizedVector (σ l).2 (x l).2.1 j * (x l).2.2 k

/-- Every vector is a scalar multiple of a normalized vector, including zero. -/
theorem exists_normalizedVector {K : Type*} [Field K] {n : ℕ} (hn : 1 ≤ n)
    (u : Fin n → K) :
    ∃ (p : Fin n) (x : Fin (n - 1) → K) (a : K),
      ∀ i, normalizedVector p x i * a = u i := by
  classical
  by_cases hu : ∃ p, u p ≠ 0
  · obtain ⟨p, hp⟩ := hu
    refine ⟨p, fun j => u (skipIndex p j) / u p, u p, ?_⟩
    intro i
    by_cases hi : i = p
    · subst i
      simp [normalizedVector]
    · simp [normalizedVector, hi, skipIndex_omitIndex, hp]
  · refine ⟨⟨0, by omega⟩, fun _ => 0, 0, ?_⟩
    intro i
    have : u i = 0 := by simpa using not_exists.mp hu i
    simp [this]

/-- Every bounded-rank tensor belongs to one of the normalized charts. -/
theorem hasRankLe_mem_rankChart {K : Type*} [Field K] {n r : ℕ}
    (hn : 1 ≤ n) {T : Tensor3 K n n n} (hT : HasRankLe T r) :
    T ∈ ⋃ σ, Set.range (rankChart (K := K) (n := n) (r := r) σ) := by
  classical
  obtain ⟨u, v, w, hT⟩ := hT
  choose p x a ha using fun l => exists_normalizedVector hn (u l)
  choose q y b hb using fun l => exists_normalizedVector hn (v l)
  refine Set.mem_iUnion.mpr ⟨fun l => (p l, q l), ?_⟩
  refine ⟨fun l => (x l, y l, fun k => a l * b l * w l k), ?_⟩
  funext k i j
  dsimp [rankChart]
  rw [hT]
  apply Finset.sum_congr rfl
  intro l _
  rw [← ha l i, ← hb l j]
  ring

/-- Evaluation of a normalized vector is affine in its free coordinates. -/
theorem differentiable_normalizedVector {K E : Type*}
    [NontriviallyNormedField K] [NormedAlgebra ℝ K]
    [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}
    (p i : Fin n) {f : E → Fin (n - 1) → K} (hf : Differentiable ℝ f) :
    Differentiable ℝ (fun z => normalizedVector p (f z) i) := by
  classical
  by_cases h : i = p
  · simp [normalizedVector, h]
  · simpa only [normalizedVector, dite_eq_right h] using
      (differentiable_pi.mp hf) (omitIndex p i h)

/-- All charts are differentiable over the reals, including complex charts. -/
theorem differentiable_rankChart {K : Type*}
    [NontriviallyNormedField K] [NormedAlgebra ℝ K] {n r : ℕ}
    (σ : Fin r → Fin n × Fin n) :
    Differentiable ℝ (rankChart (K := K) σ) := by
  change Differentiable ℝ (fun (x : RankChartDomain K n r) k i j => rankChart (K := K) σ x k i j)
  apply differentiable_pi.mpr
  intro k
  apply differentiable_pi.mpr
  intro i
  apply differentiable_pi.mpr
  intro j
  apply Differentiable.fun_sum
  intro l _
  exact ((differentiable_normalizedVector _ _ (differentiable_apply l).fst).mul
    (differentiable_normalizedVector _ _ (differentiable_apply l).snd.fst)).mul
      ((differentiable_apply k).comp (differentiable_apply l).snd.snd)

/-- A uniform rank bound makes the chart family cover the whole tensor space. -/
theorem rankChart_cover {K : Type*} [Field K] {n r : ℕ}
    (hn : 1 ≤ n) (h : MaxRankLe K n n n r) :
    (⋃ σ, Set.range (rankChart (K := K) (n := n) (r := r) σ)) = Set.univ := by
  apply Set.eq_univ_of_forall
  intro T
  exact hasRankLe_mem_rankChart hn (h T)

/-- Dimension-count lower bound over the reals. -/
theorem maxRankLe_real_lower {n r : ℕ} (hn : 1 ≤ n)
    (h : MaxRankLe ℝ n n n r) : n ^ 3 ≤ r * (3 * n - 2) := by
  have hd := finite_smooth_cover_dimension
    (F := Fin n → Fin n → Fin n → ℝ)
    (fun σ (x : RankChartDomain ℝ n r) k i j => rankChart σ x k i j)
    (fun σ => differentiable_rankChart σ) (rankChart_cover hn h)
  simp [RankChartDomain, Module.finrank_pi_fintype, Module.finrank_prod] at hd
  have he : n - 1 + (n - 1 + n) = 3 * n - 2 := by omega
  simpa [he, pow_succ, Nat.mul_assoc] using hd

/-- Dimension-count lower bound over the complexes, using real dimensions. -/
theorem maxRankLe_complex_lower {n r : ℕ} (hn : 1 ≤ n)
    (h : MaxRankLe ℂ n n n r) : n ^ 3 ≤ r * (3 * n - 2) := by
  have hd := finite_smooth_cover_dimension
    (F := Fin n → Fin n → Fin n → ℂ)
    (fun σ (x : RankChartDomain ℂ n r) k i j => rankChart σ x k i j)
    (fun σ => differentiable_rankChart σ) (rankChart_cover hn h)
  simp [RankChartDomain, Module.finrank_pi_fintype, Module.finrank_prod] at hd
  have he : (n - 1) * 2 + ((n - 1) * 2 + n * 2) = 2 * (3 * n - 2) := by
    omega
  rw [he] at hd
  nlinarith only [hd]

/-- Transfer the real lower bound to every real-closed field. -/
theorem maxRankLe_realClosed_lower {R : Type*} [Field R] [IsRealClosed R]
    {n r : ℕ} (hn : 1 ≤ n) (h : MaxRankLe R n n n r) :
    n ^ 3 ≤ r * (3 * n - 2) := by
  exact maxRankLe_real_lower hn ((TensorRankCore.maxRankLe_realClosed_iff ℝ R).mpr h)

/-- Decompose a tensor along the pairs of coordinates in its first two modes. -/
theorem maxRankLe_trivial_sq (K : Type*) [CommRing K] (n : ℕ) :
    MaxRankLe K n n n (n ^ 2) := by
  classical
  intro T
  suffices HasRankLe T (n * n) by simpa [pow_two] using this
  let e : Fin (n * n) ≃ Fin n × Fin n := finProdFinEquiv.symm
  refine ⟨fun l i => if i = (e l).1 then 1 else 0,
    fun l j => if j = (e l).2 then 1 else 0,
    fun l k => T k (e l).1 (e l).2, ?_⟩
  intro k i j
  rw [← e.symm.sum_comp]
  simp [Fintype.sum_prod_type]

/-- The family of uniform rank bounds is nonempty, including in dimension zero. -/
theorem exists_maxRankLe (K : Type*) [CommRing K] (n : ℕ) :
    ∃ r, MaxRankLe K n n n r :=
  ⟨n ^ 2, maxRankLe_trivial_sq K n⟩

end BMAsymptotics
