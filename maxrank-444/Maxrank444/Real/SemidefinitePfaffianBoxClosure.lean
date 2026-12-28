module

public import Maxrank444.Real.SemidefiniteFourSpaceDispatch
import Maxrank444.Real.RealInvariantPlaneFinal
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic

/-!
# Supporting reductions for the semidefinite Pfaffian-box closure

The finite-cover argument is independent of the local Pfaffian classification.
The results below establish that argument and the elementary consequences of
nondegeneracy. They do not assert the missing local classification.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real.SemidefinitePfaffianBoxClosure

open Matrix Set

private abbrev Vec := Fin 4 → ℝ
private abbrev Mat := Matrix (Fin 4) (Fin 4) ℝ

/-- Nondegeneracy rules out a nontrivial zero frontal contraction. -/
theorem leaf_ne_zero (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T) (x : Vec) (hx : x ≠ 0) :
    leafMatrix T x ≠ 0 := by
  intro hzero
  exact hnd (Or.inl ⟨x, hx, by rw [hzero]; simp⟩)

/-- In particular the four frontal generators are linearly independent. -/
theorem linearIndependent (T : Tensor3 ℝ 4 4 4)
    (hnd : ¬ IsDegenerateSemidefinite T) : LinearIndependent ℝ T := by
  classical
  rw [Fintype.linearIndependent_iff]
  intro c hc
  have hz : c = 0 := by
    by_contra hne
    exact leaf_ne_zero T hnd c hne hc
  exact congrFun hz

/-- Persistence already propagates to every cyclic slice, regardless of its
position relative to the original box. -/
theorem netAt_of_cyclic (T : Tensor3 ℝ 4 4 4)
    (hbox : PersistentPfaffianNet.PfaffianNetRankLeOneOnBox T)
    (t c : Vec) (hcyc : (Div443.realKrylov (leafMatrix T t) c).det ≠ 0) :
    PersistentPfaffianNet.PfaffianNetRankLeOneAt
      (Submodule.span ℝ (Set.range T)) (leafMatrix T t) := by
  exact PersistentPfaffianNet.zariski_propagation_pfaffianNetRankLeOne T hbox t c hcyc

/-- A finite family of linear subspaces covering a nonempty open set contains
the entire coefficient space as one of its members. -/
theorem exists_eq_top_of_open_cover {ι : Type*} [Finite ι]
    (W : ι → Submodule ℝ Vec) (U : Set Vec) (hU : IsOpen U)
    (hne : U.Nonempty) (hcover : ∀ x ∈ U, ∃ i, x ∈ W i) :
    ∃ i, W i = ⊤ := by
  by_contra! hproper
  have hempty (i : ι) : interior (W i : Set Vec) = ∅ := by
    by_contra h
    exact hproper i ((W i).eq_top_of_nonempty_interior' (Set.nonempty_iff_ne_empty.mpr h))
  have hclosed (i : ι) : IsClosed (W i : Set Vec) := (W i).isClosed_of_finiteDimensional
  have hnowhere (i : ι) : IsNowhereDense (W i : Set Vec) := by
    simpa only [IsNowhereDense, (hclosed i).closure_eq] using hempty i
  have hi := interior_iUnion_of_isClosed hclosed hnowhere
  have hsub : U ⊆ ⋃ i, (W i : Set Vec) := by
    intro x hx
    obtain ⟨i, hi⟩ := hcover x hx
    exact Set.mem_iUnion.mpr ⟨i, hi⟩
  have hu : U ⊆ interior (⋃ i, (W i : Set Vec)) :=
    hU.subset_interior_iff.mpr hsub
  obtain ⟨x, hx⟩ := hne
  have := hu hx
  simp only [hi, Set.mem_empty_iff_false] at this

/-- Coefficients whose frontal contraction preserves a specified subspace.
Invariance is linear in the coefficients, so this is a linear subspace. -/
def invariantCoefficients (T : Tensor3 ℝ 4 4 4) (K : Submodule ℝ Vec) :
    Submodule ℝ Vec where
  carrier := {x | ∀ v ∈ K, leafMatrix T x *ᵥ v ∈ K}
  zero_mem' := by
    intro v _
    simp [leafMatrix]
  add_mem' := by
    intro x y hx hy v hv
    have he : leafMatrix T (x + y) = leafMatrix T x + leafMatrix T y := by
      simp [leafMatrix, Pi.add_apply, add_smul, Finset.sum_add_distrib]
    rw [he, Matrix.add_mulVec]
    exact K.add_mem (hx v hv) (hy v hv)
  smul_mem' := by
    intro r x hx v hv
    have he : leafMatrix T (r • x) = r • leafMatrix T x := by
      simp [leafMatrix, Pi.smul_apply, Finset.smul_sum, smul_smul]
    rw [he, Matrix.smul_mulVec]
    exact K.smul_mem r (hx v hv)

/-- A full coefficient stabilizer is equivalent to invariance under every
frontal generator. -/
theorem invariantCoefficients_eq_top_iff (T : Tensor3 ℝ 4 4 4)
    (K : Submodule ℝ Vec) :
    invariantCoefficients T K = ⊤ ↔ ∀ k, ∀ v ∈ K, T k *ᵥ v ∈ K := by
  classical
  constructor
  · intro h k v hv
    have hk : Pi.single k (1 : ℝ) ∈ invariantCoefficients T K := by rw [h]; trivial
    have hmem := hk v hv
    simpa [leafMatrix, Pi.single_apply] using hmem
  · intro h
    apply top_unique
    intro x _ v hv
    change (∑ k, x k • T k) *ᵥ v ∈ K
    rw [Matrix.sum_mulVec]
    exact K.sum_mem fun k _ => by
      rw [Matrix.smul_mulVec]
      exact K.smul_mem _ (h k v hv)

/-- The existing invariant-plane theorem closes a normalized tensor once a
two-dimensional stabilizer is all of coefficient space. -/
theorem hasRankLe_of_full_stabilizer (T : Tensor3 ℝ 4 4 4)
    (h1 : (1 : Mat) ∈ Submodule.span ℝ (Set.range T))
    (K : Submodule ℝ Vec) (hK : Module.finrank ℝ K = 2)
    (hfull : invariantCoefficients T K = ⊤) : HasRankLe T 8 := by
  rw [Submodule.mem_span_range_iff_exists_fun] at h1
  obtain ⟨c, hc⟩ := h1
  exact real_invariant_plane_rank_le_eight T
    ⟨c, by rw [hc]; exact isUnit_one⟩
    ⟨K, K, hK, hK, (invariantCoefficients_eq_top_iff T K).mp hfull⟩

/-- Transposition preserves normalization by the identity. -/
theorem one_mem_span_transpose (T : Tensor3 ℝ 4 4 4)
    (h1 : (1 : Mat) ∈ Submodule.span ℝ (Set.range T)) :
    (1 : Mat) ∈ Submodule.span ℝ (Set.range (fun k => (T k).transpose)) := by
  rw [Submodule.mem_span_range_iff_exists_fun] at h1 ⊢
  obtain ⟨c, hc⟩ := h1
  refine ⟨c, ?_⟩
  have he := congrArg Matrix.transpose hc
  simpa only [Matrix.transpose_sum, Matrix.transpose_smul, Matrix.transpose_one] using he

/-- The finite-cover step, allowing a different kernel plane and cokernel
plane family. The local geometric classification must supply `hcover`. -/
theorem hasRankLe_of_finite_invariant_cover {ι κ : Type*} [Finite ι] [Finite κ]
    (T : Tensor3 ℝ 4 4 4)
    (h1 : (1 : Mat) ∈ Submodule.span ℝ (Set.range T))
    (K : ι → Submodule ℝ Vec) (L : κ → Submodule ℝ Vec)
    (hK : ∀ i, Module.finrank ℝ (K i) = 2)
    (hL : ∀ j, Module.finrank ℝ (L j) = 2)
    (U : Set Vec) (hU : IsOpen U) (hne : U.Nonempty)
    (hcover : ∀ x ∈ U,
      (∃ i, ∀ v ∈ K i, leafMatrix T x *ᵥ v ∈ K i) ∨
      (∃ j, ∀ v ∈ L j, (leafMatrix T x).transpose *ᵥ v ∈ L j)) :
    HasRankLe T 8 := by
  let Tt : Tensor3 ℝ 4 4 4 := fun k => (T k).transpose
  let W : ι ⊕ κ → Submodule ℝ Vec :=
    Sum.elim (invariantCoefficients T ∘ K) (invariantCoefficients Tt ∘ L)
  have hWt : ∀ x ∈ U, ∃ i, x ∈ W i := by
    intro x hx
    rcases hcover x hx with ⟨i, hi⟩ | ⟨j, hj⟩
    · exact ⟨Sum.inl i, hi⟩
    · refine ⟨Sum.inr j, ?_⟩
      change ∀ v ∈ L j, leafMatrix Tt x *ᵥ v ∈ L j
      have he : leafMatrix Tt x = (leafMatrix T x).transpose := by
        simp [Tt, leafMatrix, Matrix.transpose_sum, Matrix.transpose_smul]
      rwa [he]
  obtain ⟨i, hi⟩ := exists_eq_top_of_open_cover W U hU hne hWt
  cases i with
  | inl i => exact hasRankLe_of_full_stabilizer T h1 (K i) (hK i) hi
  | inr j =>
    have ht := hasRankLe_of_full_stabilizer Tt (one_mem_span_transpose T h1)
      (L j) (hL j) hi
    simpa only [Tt, Matrix.transpose_transpose] using hasRankLe_transpose ht

end Maxrank444.Real.SemidefinitePfaffianBoxClosure
