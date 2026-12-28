module

public import Maxrank444.Real.Div443CyclicComplete
public import Mathlib.LinearAlgebra.Matrix.Symmetric
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.FieldTheory.IsRealClosed.Real
import Mathlib.LinearAlgebra.Matrix.Nonsingular
import Mathlib.Tactic

/-!
# R6 Lemma 2.1: cyclic symmetrizers and division

The cyclic pairing is `φ(Jₓ y)`, where `Jₓ` is the polynomial in `A` sending
the cyclic generator to `x`. In the Krylov basis its entries are
`φ(A^(i+j)u)`: these are precisely the Hankel entries, with higher entries
determined by the characteristic recurrence. Evaluation on `u` gives an
explicit linear equivalence with four real parameters.

For the singular exclusion, odd-dimensional invariant kernels give a real
eigenvalue. On a two-dimensional kernel `K`, division forces `K ⊕ BK = ℝ⁴`.
Pairing a vector in the skew kernel against both summands first puts it in
`K`, then forces it to vanish. This proves the block nondegeneracy argument
without choosing an additional basis or transporting a Pfaffian.
-/

@[expose] public section
noncomputable section

namespace Maxrank444.Real.Div443
open Matrix

/-- Four-dimensional Pfaffian, using the convention of `Div443Pfaffian`. -/
abbrev pfaffian4 (S : Matrix (Fin 4) (Fin 4) ℝ) : ℝ := pfaffian S

/-- The space of symmetric forms for which `A` is self-adjoint. -/
def symmetrizerSpace (A : Matrix (Fin 4) (Fin 4) ℝ) :
    Submodule ℝ (Matrix (Fin 4) (Fin 4) ℝ) where
  carrier := {Ω | Ω.IsSymm ∧ Ω * A = A.transpose * Ω}
  zero_mem' := by simp [Matrix.IsSymm]
  add_mem' := by
    rintro Ω Ψ ⟨hΩ, hA⟩ ⟨hΨ, hB⟩
    exact ⟨by simp [Matrix.IsSymm, Matrix.transpose_add, hΩ.eq, hΨ.eq],
      by simp [Matrix.add_mul, Matrix.mul_add, hA, hB]⟩
  smul_mem' := by
    rintro t Ω ⟨hΩ, hA⟩
    exact ⟨by simp [Matrix.IsSymm, Matrix.transpose_smul, hΩ.eq],
      by simp only [Matrix.smul_mul, Matrix.mul_smul, hA]⟩

/-- Associative pairing in the cyclic algebra, in standard coordinates. -/
def cyclicPairing (A : Matrix (Fin 4) (Fin 4) ℝ) (u φ : Fin 4 → ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ :=
  fun i j => φ ⬝ᵥ (krylovOperator A u (Pi.single i 1) *ᵥ Pi.single j 1)

theorem cyclicPairing_mulVec (A : Matrix (Fin 4) (Fin 4) ℝ)
    (u φ y : Fin 4 → ℝ) (i : Fin 4) :
    (cyclicPairing A u φ *ᵥ y) i =
      φ ⬝ᵥ (krylovOperator A u (Pi.single i 1) *ᵥ y) := by
  change (fun j => φ ⬝ᵥ (krylovOperator A u (Pi.single i 1) *ᵥ Pi.single j 1)) ⬝ᵥ y = _
  simp_rw [Matrix.mulVec_single_one]
  exact (Matrix.dotProduct_mulVec _ _ _).symm

theorem cyclicPairing_isSymm (A : Matrix (Fin 4) (Fin 4) ℝ)
    (u φ : Fin 4 → ℝ) (hu : (realKrylov A u).det ≠ 0) :
    (cyclicPairing A u φ).IsSymm := by
  apply Matrix.IsSymm.ext
  intro i j
  exact congrArg (fun y => φ ⬝ᵥ y)
    (krylovOperator_exchange A u (Pi.single j 1) (Pi.single i 1) hu)

theorem cyclicPairing_generator (A : Matrix (Fin 4) (Fin 4) ℝ)
    (u φ : Fin 4 → ℝ) (hu : (realKrylov A u).det ≠ 0) :
    cyclicPairing A u φ *ᵥ u = φ := by
  ext i
  rw [cyclicPairing_mulVec, krylovOperator_apply A u _ hu, dotProduct_single_one]

theorem cyclicPairing_selfAdjoint (A : Matrix (Fin 4) (Fin 4) ℝ)
    (u φ : Fin 4 → ℝ) (hu : (realKrylov A u).det ≠ 0) :
    cyclicPairing A u φ * A = A.transpose * cyclicPairing A u φ := by
  have he (i j : Fin 4) : (cyclicPairing A u φ * A) i j =
      φ ⬝ᵥ (krylovOperator A u (Pi.single i 1) *ᵥ (A *ᵥ Pi.single j 1)) := by
    change ((cyclicPairing A u φ * A).col j) i = _
    rw [← Matrix.mulVec_single_one, ← Matrix.mulVec_mulVec, cyclicPairing_mulVec]
  have hs : (cyclicPairing A u φ * A).IsSymm := by
    apply Matrix.IsSymm.ext
    intro i j
    rw [he, he, Matrix.mulVec_mulVec, Matrix.mulVec_mulVec,
      ← krylovOperator_commutes A A u (Pi.single j 1) rfl,
      ← krylovOperator_commutes A A u (Pi.single i 1) rfl,
      ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec,
      krylovOperator_exchange A u (Pi.single j 1) (Pi.single i 1) hu]
  simpa only [Matrix.transpose_mul, (cyclicPairing_isSymm A u φ hu).eq] using hs.eq.symm

/-- Evaluation on the generator determines every intertwiner. -/
theorem symmetrizer_generator_injective (A : Matrix (Fin 4) (Fin 4) ℝ)
    (u : Fin 4 → ℝ) (hu : (realKrylov A u).det ≠ 0)
    (Ω Ψ : symmetrizerSpace A)
    (h : (Ω : Matrix (Fin 4) (Fin 4) ℝ) *ᵥ u = (Ψ : Matrix (Fin 4) (Fin 4) ℝ) *ᵥ u) :
    Ω = Ψ := by
  have he : (Ω : Matrix (Fin 4) (Fin 4) ℝ) * realKrylov A u =
      (Ψ : Matrix (Fin 4) (Fin 4) ℝ) * realKrylov A u := by
    ext i j
    change ((Ω : Matrix (Fin 4) (Fin 4) ℝ) *ᵥ ((A ^ j.val) *ᵥ u)) i =
      ((Ψ : Matrix (Fin 4) (Fin 4) ℝ) *ᵥ ((A ^ j.val) *ᵥ u)) i
    rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec,
      SemiconjBy.pow_right Ω.property.2 j.val,
      SemiconjBy.pow_right Ψ.property.2 j.val,
      ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, h]
  apply Subtype.ext
  have hh := congrArg (fun M => M * (realKrylov A u)⁻¹) he
  simpa only [Matrix.mul_assoc, Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr hu),
    Matrix.mul_one] using hh

/-- Coordinates of a symmetrizer are its value on a cyclic generator. -/
def symmetrizerEvaluation (A : Matrix (Fin 4) (Fin 4) ℝ) (u : Fin 4 → ℝ) :
    symmetrizerSpace A →ₗ[ℝ] (Fin 4 → ℝ) where
  toFun Ω := (Ω : Matrix (Fin 4) (Fin 4) ℝ) *ᵥ u
  map_add' _ _ := Matrix.add_mulVec _ _ _
  map_smul' _ _ := Matrix.smul_mulVec _ _ _

/-- The cyclic-algebra pairing identifies the full symmetrizer space with four parameters. -/
def symmetrizerEquiv (A : Matrix (Fin 4) (Fin 4) ℝ) (u : Fin 4 → ℝ)
    (hu : (realKrylov A u).det ≠ 0) : symmetrizerSpace A ≃ₗ[ℝ] (Fin 4 → ℝ) :=
  LinearEquiv.ofBijective (symmetrizerEvaluation A u) ⟨
    fun Ω Ψ h => symmetrizer_generator_injective A u hu Ω Ψ h,
    fun φ => ⟨⟨cyclicPairing A u φ,
      cyclicPairing_isSymm A u φ hu, cyclicPairing_selfAdjoint A u φ hu⟩,
      cyclicPairing_generator A u φ hu⟩⟩

theorem symmetrizerSpace_finrank_of_krylov (A : Matrix (Fin 4) (Fin 4) ℝ)
    (u : Fin 4 → ℝ) (hu : (realKrylov A u).det ≠ 0) :
    Module.finrank ℝ (symmetrizerSpace A) = 4 := by
  simpa using (symmetrizerEquiv A u hu).finrank_eq

/-- Division makes evaluation at every nonzero vector injective on the three slices. -/
theorem division_vector_independent (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0)
    (x : Fin 4 → ℝ) (hx : x ≠ 0) :
    LinearIndependent ℝ (![x, A *ᵥ x, B *ᵥ x] : Fin 3 → Fin 4 → ℝ) := by
  apply Fintype.linearIndependent_iff.mpr
  intro c hc i
  have hz : c 0 = 0 ∧ c 1 = 0 ∧ c 2 = 0 := by
    by_contra hh
    have hn : c 0 ≠ 0 ∨ c 1 ≠ 0 ∨ c 2 ≠ 0 := by tauto
    have he : (c 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + c 1 • A + c 2 • B) *ᵥ x = 0 := by
      simpa [Fin.sum_univ_succ, Matrix.add_mulVec, Matrix.smul_mulVec, add_assoc] using hc
    exact hx (Matrix.mulVec_injective_of_det_ne_zero (hdiv _ _ _ hn)
      (he.trans (Matrix.mulVec_zero _).symm))
  fin_cases i <;> tauto

/-- An invariant subspace of odd real dimension would supply a forbidden eigenvector. -/
theorem division_invariant_not_odd (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0)
    (K : Submodule ℝ (Fin 4 → ℝ)) (hK : ∀ x ∈ K, A *ᵥ x ∈ K) :
    ¬ Odd (Module.finrank ℝ K) := by
  intro ho
  let f : K →ₗ[ℝ] K := (Matrix.mulVecLin A).restrict hK
  obtain ⟨t, ht⟩ := IsRealClosed.exists_isRoot_of_odd_natDegree
    (f := f.charpoly) (by simpa only [LinearMap.charpoly_natDegree] using ho)
  have he := (Module.End.hasEigenvalue_iff_isRoot_charpoly f t).mpr ht
  obtain ⟨x, hx, hne⟩ := he.exists_hasEigenvector
  have hx' : (x : Fin 4 → ℝ) ≠ 0 := by
    intro h
    exact hne (Subtype.ext h)
  have hz : (A - t • (1 : Matrix (Fin 4) (Fin 4) ℝ)) *ᵥ (x : Fin 4 → ℝ) = 0 := by
    have hh := congrArg Subtype.val (Module.End.mem_eigenspace_iff.mp hx)
    change A *ᵥ (x : Fin 4 → ℝ) = t • (x : Fin 4 → ℝ) at hh
    simpa [Matrix.sub_mulVec, Matrix.smul_mulVec, sub_eq_zero] using hh
  exact hx' (Matrix.mulVec_injective_of_det_ne_zero (division_shift_det_ne_zero A B hdiv t)
    (hz.trans (Matrix.mulVec_zero _).symm))

/-- A division triple cannot send a nonzero vector of an invariant plane back into it. -/
theorem division_plane_transverse (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0)
    (K : Submodule ℝ (Fin 4 → ℝ)) (hK : ∀ x ∈ K, A *ᵥ x ∈ K)
    (hd : Module.finrank ℝ K = 2) (x : Fin 4 → ℝ) (hx : x ∈ K)
    (hBx : B *ᵥ x ∈ K) : x = 0 := by
  by_contra hn
  let v : Fin 3 → K := ![⟨x, hx⟩, ⟨A *ᵥ x, hK x hx⟩, ⟨B *ᵥ x, hBx⟩]
  have hi : LinearIndependent ℝ v := by
    apply LinearIndependent.of_comp K.subtype
    convert division_vector_independent A B hdiv x hn using 1
    ext i
    fin_cases i <;> rfl
  have hh := hi.fintype_card_le_finrank
  simp only [Fintype.card_fin, hd] at hh
  omega

/-- The invariant plane and its image under `B` together fill the ambient space. -/
theorem division_plane_sum_surjective (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0)
    (K : Submodule ℝ (Fin 4 → ℝ)) (hK : ∀ x ∈ K, A *ᵥ x ∈ K)
    (hd : Module.finrank ℝ K = 2) (z : Fin 4 → ℝ) :
    ∃ x y : K, z = (x : Fin 4 → ℝ) + B *ᵥ (y : Fin 4 → ℝ) := by
  let F : K × K →ₗ[ℝ] (Fin 4 → ℝ) :=
    K.subtype.comp (LinearMap.fst ℝ K K) +
      (Matrix.mulVecLin B).comp (K.subtype.comp (LinearMap.snd ℝ K K))
  have hi : Function.Injective F := by
    apply LinearMap.ker_eq_bot.mp
    apply eq_bot_iff.mpr
    intro p hp
    change (p.1 : Fin 4 → ℝ) + B *ᵥ (p.2 : Fin 4 → ℝ) = 0 at hp
    have hb : B *ᵥ (p.2 : Fin 4 → ℝ) ∈ K := by
      rw [eq_neg_of_add_eq_zero_right hp]
      exact K.neg_mem p.1.property
    have hy := division_plane_transverse A B hdiv K hK hd p.2 p.2.property hb
    have hx : (p.1 : Fin 4 → ℝ) = 0 := by simpa [hy] using hp
    exact Prod.ext (Subtype.ext hx) (Subtype.ext hy)
  have hs : Function.Surjective F :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (by simp [Module.finrank_prod, hd])).mp hi
  obtain ⟨⟨x, y⟩, hh⟩ := hs z
  exact ⟨x, y, hh.symm⟩

/-- On a two-dimensional invariant kernel, division forces the skew form to be invertible. -/
theorem division_plane_skew_nonsingular (A B Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0)
    (hΩ : Ω.IsSymm) (hA : Ω * A = A.transpose * Ω)
    (hd : Module.finrank ℝ (LinearMap.ker (Matrix.mulVecLin Ω)) = 2) :
    (skewForm Ω B).det ≠ 0 := by
  let K := LinearMap.ker (Matrix.mulVecLin Ω)
  have hK : ∀ x ∈ K, A *ᵥ x ∈ K := fun x hx =>
    symmetrizer_kernel_invariant Ω A hA x hx
  have hs (x y : Fin 4 → ℝ) : x ⬝ᵥ (Ω *ᵥ y) = y ⬝ᵥ (Ω *ᵥ x) := by
    simpa only [hΩ.eq] using Matrix.dotProduct_transpose_mulVec Ω x y
  intro hdet
  obtain ⟨z, hzne, hz⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
  have he : Ω *ᵥ (B *ᵥ z) = B.transpose *ᵥ (Ω *ᵥ z) := by
    simpa only [skewForm, Matrix.sub_mulVec, ← Matrix.mulVec_mulVec, sub_eq_zero] using hz
  have hann (x : K) : (x : Fin 4 → ℝ) ⬝ᵥ (Ω *ᵥ z) = 0 := by
    rw [hs, show Ω *ᵥ (x : Fin 4 → ℝ) = 0 from x.property]
    simp
  have hannB (x : K) : (B *ᵥ (x : Fin 4 → ℝ)) ⬝ᵥ (Ω *ᵥ z) = 0 := by
    rw [dotProduct_comm, ← Matrix.dotProduct_transpose_mulVec, ← he, hs]
    rw [show Ω *ᵥ (x : Fin 4 → ℝ) = 0 from x.property]
    simp
  have hΩz : Ω *ᵥ z = 0 := by
    ext i
    obtain ⟨x, y, hh⟩ := division_plane_sum_surjective A B hdiv K hK hd (Pi.single i 1)
    have hh' : (Pi.single i 1) ⬝ᵥ (Ω *ᵥ z) = 0 := by
      rw [hh, add_dotProduct, hann, hannB, add_zero]
    simpa only [single_one_dotProduct, Pi.zero_apply] using hh'
  have hzK : z ∈ K := hΩz
  have hBzK : B *ᵥ z ∈ K := by
    change Ω *ᵥ (B *ᵥ z) = 0
    rw [he, hΩz, Matrix.mulVec_zero]
  exact hzne (division_plane_transverse A B hdiv K hK hd z hzK hBzK)

/-- The only possible kernel of a nonzero singular symmetrizer has dimension two. -/
theorem division_singular_symmetrizer_kernel_finrank (A B Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0)
    (hA : Ω * A = A.transpose * Ω) (hne : Ω ≠ 0) (hd : Ω.det = 0) :
    Module.finrank ℝ (LinearMap.ker (Matrix.mulVecLin Ω)) = 2 := by
  let K := LinearMap.ker (Matrix.mulVecLin Ω)
  have hK : ∀ x ∈ K, A *ᵥ x ∈ K := fun x hx =>
    symmetrizer_kernel_invariant Ω A hA x hx
  have hle : Module.finrank ℝ K ≤ 4 := by simpa using K.finrank_le
  have hnodd := division_invariant_not_odd A B hdiv K hK
  have hzero : Module.finrank ℝ K ≠ 0 := by
    intro hz
    have hb : K = ⊥ := Submodule.finrank_eq_zero.mp hz
    obtain ⟨x, hx, hΩx⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hd
    have hxK : x ∈ K := hΩx
    rw [hb] at hxK
    exact hx hxK
  have hfour : Module.finrank ℝ K ≠ 4 := by
    intro hh
    have ht : K = ⊤ := Submodule.eq_top_of_finrank_eq (by simpa using hh)
    apply hne
    ext i j
    have hj : Pi.single j 1 ∈ K := by rw [ht]; trivial
    have hz : Ω *ᵥ Pi.single j 1 = 0 := hj
    simpa using congrFun hz i
  have hone : Module.finrank ℝ K ≠ 1 := by
    intro hh
    exact hnodd (hh ▸ (by decide : Odd 1))
  have hthree : Module.finrank ℝ K ≠ 3 := by
    intro hh
    exact hnodd (hh ▸ (by decide : Odd 3))
  change Module.finrank ℝ K = 2
  omega

/-- Division excludes every nonzero singular symmetrizer from the Pfaffian null cone. -/
theorem singular_symmetrizer_pfaffian_ne_zero (A B Ω : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0)
    (hΩ : Ω.IsSymm) (hA : Ω * A = A.transpose * Ω) (hne : Ω ≠ 0)
    (hd : Ω.det = 0) : pfaffian (skewForm Ω B) ≠ 0 := by
  intro hpf
  exact division_plane_skew_nonsingular A B Ω hdiv hΩ hA
    (division_singular_symmetrizer_kernel_finrank A B Ω hdiv hA hne hd)
    (det_skewForm_eq_zero Ω B hΩ.eq hpf)

/-- The tuple convention for cyclicity agrees with the Krylov determinant convention. -/
theorem realKrylov_det_ne_zero_of_independent (A : Matrix (Fin 4) (Fin 4) ℝ)
    (u : Fin 4 → ℝ)
    (hu : LinearIndependent ℝ ![u, A *ᵥ u, (A ^ 2) *ᵥ u, (A ^ 3) *ᵥ u]) :
    (realKrylov A u).det ≠ 0 := by
  apply Matrix.nonsingular_iff_det_ne_zero.mp
  apply Matrix.Nonsingular.of_linearIndependent_col
  convert hu using 1
  ext j i
  fin_cases j <;> simp [Matrix.col, realKrylov]

/-- Cyclicity alone, including defective cyclic matrices, gives four symmetrizer parameters. -/
theorem symmetrizerSpace_finrank (A : Matrix (Fin 4) (Fin 4) ℝ)
    (hcyc : ∃ u : Fin 4 → ℝ,
      LinearIndependent ℝ ![u, A *ᵥ u, (A ^ 2) *ᵥ u, (A ^ 3) *ᵥ u]) :
    Module.finrank ℝ (symmetrizerSpace A) = 4 := by
  obtain ⟨u, hu⟩ := hcyc
  exact symmetrizerSpace_finrank_of_krylov A u (realKrylov_det_ne_zero_of_independent A u hu)

/-- The skew commutator depends linearly on its form. -/
def skewFormLinear (B : Matrix (Fin 4) (Fin 4) ℝ) :
    Matrix (Fin 4) (Fin 4) ℝ →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ where
  toFun Ω := skewForm Ω B
  map_add' Ω Ψ := by simp only [skewForm, Matrix.add_mul, Matrix.mul_add]; abel
  map_smul' t Ω := by simp [skewForm, smul_sub]

/-- R6 Lemma 2.1: a cyclic slice in a real division triple admits a nonsingular
symmetric symmetrizer on the Pfaffian null cone. -/
public theorem exists_nonsingular_symmetrizer_pfaffian_zero
    (A B : Matrix (Fin 4) (Fin 4) ℝ)
    (hdiv : ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) →
      (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • A + c • B).det ≠ 0)
    (hcyc : ∃ u : Fin 4 → ℝ,
      LinearIndependent ℝ ![u, A *ᵥ u, (A ^ 2) *ᵥ u, (A ^ 3) *ᵥ u]) :
    ∃ Ω : Matrix (Fin 4) (Fin 4) ℝ, Ω.IsSymm ∧ Ω * A = A.transpose * Ω ∧
      Ω.det ≠ 0 ∧ pfaffian4 (Ω * B - B.transpose * Ω) = 0 := by
  obtain ⟨u, hu⟩ := hcyc
  let e := symmetrizerEquiv A u (realKrylov_det_ne_zero_of_independent A u hu)
  let Φ : (Fin 4 → ℝ) →ₗ[ℝ] Matrix (Fin 4) (Fin 4) ℝ :=
    (symmetrizerSpace A).subtype.comp e.symm.toLinearMap
  have hinj : Function.Injective Φ := Subtype.val_injective.comp e.symm.injective
  obtain ⟨x, hx, hpf⟩ := pfaffian_has_real_zero_on_four_space ((skewFormLinear B).comp Φ)
  have hne : Φ x ≠ 0 := fun hh => hx (hinj (hh.trans Φ.map_zero.symm))
  have hmem : Φ x ∈ symmetrizerSpace A := (e.symm x).property
  have hdet : (Φ x).det ≠ 0 := by
    intro hd
    exact singular_symmetrizer_pfaffian_ne_zero A B (Φ x) hdiv hmem.1 hmem.2 hne hd hpf
  exact ⟨Φ x, hmem.1, hmem.2, hdet, hpf⟩


end Maxrank444.Real.Div443
