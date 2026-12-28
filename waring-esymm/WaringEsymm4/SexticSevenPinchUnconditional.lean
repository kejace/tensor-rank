module

public import WaringEsymm4.SexticSevenGrowthBounds
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
Algebraic reductions for the seven-variable contraction problem.

The full-shadow argument is independent of coordinates. The octahedral
identities below record the harmonic test and its contraction signs.
The minimum nonzero contraction rank and the refined survivor bound are
not established in this module. The unconditional pinch is not asserted.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenPinchUnconditional

section Duality
variable {K V W ι : Type*} [Field K]
variable [AddCommGroup V] [Module K V]
variable [AddCommGroup W] [Module K W]

/-- The span of all variable contractions of a functional. -/
def contractionSpan (μ : ι → V →ₗ[K] W) (α : Module.Dual K W) :
    Submodule K (Module.Dual K V) :=
  Submodule.span K (Set.range fun i => α.comp (μ i))

/-- An annihilator of the shadow contracts into the source annihilator. -/
theorem contractionSpan_le_annihilator
    (μ : ι → V →ₗ[K] W) (B : Submodule K V) (C : Submodule K W)
    (hμ : ∀ i, ∀ v ∈ B, μ i v ∈ C)
    (α : Module.Dual K W) (hα : α ∈ C.dualAnnihilator) :
    contractionSpan μ α ≤ B.dualAnnihilator := by
  apply Submodule.span_le.mpr
  rintro _ ⟨i, rfl⟩
  apply (Submodule.mem_dualAnnihilator _).mpr
  intro v hv
  exact (Submodule.mem_dualAnnihilator α).mp hα _ (hμ i v hv)

variable [FiniteDimensional K V]

/-- The codimension budget needed for the full-shadow contradiction. -/
theorem contractionSpan_finrank_add_le
    (μ : ι → V →ₗ[K] W) (B : Submodule K V) (C : Submodule K W)
    (hμ : ∀ i, ∀ v ∈ B, μ i v ∈ C)
    (α : Module.Dual K W) (hα : α ∈ C.dualAnnihilator) :
    Module.finrank K (contractionSpan μ α) + Module.finrank K B ≤
      Module.finrank K V := by
  have hle := Submodule.finrank_mono
    (contractionSpan_le_annihilator μ B C hμ α hα)
  have he := Subspace.finrank_add_finrank_dualAnnihilator_eq B
  omega

/-- A minimum contraction rank forces full shadow above the dual budget. -/
theorem shadow_eq_top_of_min_contraction_rank
    (μ : ι → V →ₗ[K] W) (B : Submodule K V) (C : Submodule K W)
    (hμ : ∀ i, ∀ v ∈ B, μ i v ∈ C) (r : ℕ)
    (hmin : ∀ α : Module.Dual K W, α ≠ 0 →
      r ≤ Module.finrank K (contractionSpan μ α))
    (hbudget : Module.finrank K V < Module.finrank K B + r) :
    C = ⊤ := by
  apply Submodule.dualAnnihilator_eq_bot_iff.mp
  apply le_antisymm _ bot_le
  intro α hα
  change α = 0
  by_contra hn
  have hl := contractionSpan_finrank_add_le μ B C hμ α hα
  have hr := hmin α hn
  omega

/-- The exact dimensions of the quartic full-shadow application. -/
theorem shadow_eq_top_of_eleven_le
    (μ : ι → V →ₗ[K] W) (B : Submodule K V) (C : Submodule K W)
    (hμ : ∀ i, ∀ v ∈ B, μ i v ∈ C)
    (hV : Module.finrank K V = 14) (hB : 11 ≤ Module.finrank K B)
    (hmin : ∀ α : Module.Dual K W, α ≠ 0 →
      4 ≤ Module.finrank K (contractionSpan μ α)) :
    C = ⊤ := by
  apply shadow_eq_top_of_min_contraction_rank μ B C hμ 4 hmin
  omega
end Duality

section Octahedron
variable {K V W : Type*} [CommRing K]
variable [AddCommGroup V] [Module K V]
variable [AddCommGroup W] [Module K W]

/-- Suspension of a four-cycle at two vertices. -/
def octahedron {ι : Type*} (t : ι → ι → ι → V)
    (k l a b c d : ι) : V :=
  (t k a b - t k b c + t k c d - t k d a) -
    (t l a b - t l b c + t l c d - t l d a)

/-- Pair boundaries cancel on the suspension of a four-cycle. -/
theorem octahedron_mem_ker {ι : Type*}
    (t : ι → ι → ι → V) (e : ι → ι → W)
    (D : V →ₗ[K] W)
    (ht : ∀ x y z, D (t x y z) = e x y + e x z + e y z)
    (k l a b c d : ι) :
    octahedron t k l a b c d ∈ LinearMap.ker D := by
  change D (octahedron t k l a b c d) = 0
  simp only [octahedron, map_sub, map_add, ht]
  abel

/-- Alternating four-cycle evaluation of an edge weighting. -/
def cycleDifference {ι : Type*} (w : ι → ι → K) (a b c d : ι) : K :=
  w a b - w b c + w c d - w d a

/-- Vertex potentials have zero alternating four-cycle evaluation. -/
theorem cycleDifference_potential {ι : Type*} (p : ι → K) (a b c d : ι) :
    cycleDifference (fun x y => p x + p y) a b c d = 0 := by
  unfold cycleDifference
  ring

/-- Subtracting a vertex potential preserves the four-cycle obstruction. -/
theorem cycleDifference_sub_potential {ι : Type*}
    (w : ι → ι → K) (p : ι → K) (a b c d : ι) :
    cycleDifference (fun x y => w x y - (p x + p y)) a b c d =
      cycleDifference w a b c d := by
  unfold cycleDifference
  ring

/-- Exact signs of the six contractions on an octahedral test vector.
The coordinates are ordered as the two suspension vertices followed by
the four cycle vertices. -/
def octahedronContractions (w : Fin 6 → Fin 6 → K) : Fin 6 → K :=
  ![cycleDifference w 2 3 4 5,
    -cycleDifference w 2 3 4 5,
    cycleDifference w 0 3 1 5,
    cycleDifference w 0 2 1 4,
    -cycleDifference w 0 3 1 5,
    -cycleDifference w 0 2 1 4]

/-- The harmonic linear relation is visible already on one octahedron. -/
theorem sum_octahedronContractions (w : Fin 6 → Fin 6 → K) :
    ∑ i, octahedronContractions w i = 0 := by
  simp [Fin.sum_univ_succ, octahedronContractions]

/-- Evaluation of any linear relation on the six-vertex test. -/
theorem octahedron_relation (w : Fin 6 → Fin 6 → K) (coeff : Fin 6 → K) :
    (∑ i, coeff i * octahedronContractions w i) =
      (coeff 0 - coeff 1) * cycleDifference w 2 3 4 5 +
      (coeff 2 - coeff 4) * cycleDifference w 0 3 1 5 +
      (coeff 3 - coeff 5) * cycleDifference w 0 2 1 4 := by
  simp [Fin.sum_univ_succ, octahedronContractions]
  ring

/-- The all-ones relation is compatible with every octahedral test. -/
theorem constant_octahedron_relation
    (w : Fin 6 → Fin 6 → K) (c : K) :
    (∑ i, c * octahedronContractions w i) = 0 := by
  rw [← Finset.mul_sum, sum_octahedronContractions, mul_zero]
end Octahedron

section Potentials
variable {K : Type*} [Field K] [CharZero K]

/-- Vanishing on all alternating four-cycles is exactly the vertex-potential
condition. Three fixed vertices suffice to construct the potential. -/
theorem exists_potential_of_cycle_zero (w : Fin 7 → Fin 7 → K)
    (hs : ∀ i j, w i j = w j i)
    (hc : ∀ a b c d, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
      cycleDifference w a b c d = 0) :
    ∃ p : Fin 7 → K, ∀ i j, i ≠ j → w i j = p i + p j := by
  let q : K := (w 0 1 + w 0 2 - w 1 2) / 2
  let p : Fin 7 → K := fun i => if i = 0 then q else w 0 i - q
  have h0 (i : Fin 7) (hi : i ≠ 0) : w 0 i = p 0 + p i := by
    simp [p, hi]
  have h12 : w 1 2 = p 1 + p 2 := by
    norm_num [p, q]
    ring
  have h1 (j : Fin 7) (hj0 : j ≠ 0) (hj1 : j ≠ 1) :
      w 1 j = p 1 + p j := by
    by_cases hj2 : j = 2
    · subst j
      exact h12
    have he := hc 0 2 1 j (by decide) (by decide) (Ne.symm hj0)
      (by decide) (Ne.symm hj2) (Ne.symm hj1)
    unfold cycleDifference at he
    rw [hs 2 1, hs j 0] at he
    linear_combination he - h0 2 (by decide) + h12 + h0 j hj0
  refine ⟨p, ?_⟩
  intro i j hij
  by_cases hi0 : i = 0
  · subst i
    exact h0 j (Ne.symm hij)
  by_cases hj0 : j = 0
  · subst j
    rw [hs i 0, add_comm]
    exact h0 i hi0
  by_cases hi1 : i = 1
  · subst i
    exact h1 j hj0 (Ne.symm hij)
  by_cases hj1 : j = 1
  · subst j
    rw [hs i 1, add_comm]
    exact h1 i hi0 hi1
  have he := hc 0 i j 1 (Ne.symm hi0) (Ne.symm hj0) (by decide) hij hi1 hj1
  unfold cycleDifference at he
  rw [hs j 1, hs 1 0] at he
  linear_combination -he + h0 i hi0 + h1 j hj0 hj1 - h0 1 (by decide)

/-- A nontrivial edge-weight class has a nonzero four-cycle witness. -/
theorem exists_nonzero_cycle_of_no_potential (w : Fin 7 → Fin 7 → K)
    (hs : ∀ i j, w i j = w j i)
    (hn : ¬ ∃ p : Fin 7 → K, ∀ i j, i ≠ j → w i j = p i + p j) :
    ∃ a b c d, a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d ∧
      cycleDifference w a b c d ≠ 0 := by
  classical
  by_contra he
  apply hn
  apply exists_potential_of_cycle_zero w hs
  intro a b c d hab hac had hbc hbd hcd
  by_contra hne
  exact he ⟨a, b, c, d, hab, hac, had, hbc, hbd, hcd, hne⟩
end Potentials

section Quartics
open QModule FormulaFourProfileCapacity Finset

/-- Below degree six, a nonsquarefree monomial has one or two repeated
variables. This is a degree argument, independent of the ideal. -/
theorem repeated_support_one_or_two {n : ℕ} (m : Monomial n)
    (hQ : InQ m) (hd : degree m ≤ 5) :
    (repeatedSet m).card = 1 ∨ (repeatedSet m).card = 2 := by
  obtain ⟨i, hi⟩ := hQ
  have hp : 0 < (repeatedSet m).card :=
    Finset.card_pos.mpr ⟨i, by simp [repeatedSet, hi]⟩
  have hb := two_mul_card_repeated_le_degree m
  omega

/-- The unique-repeat quartic row indexed by its repeated variable. -/
noncomputable def quarticRow (L : Set (Monomial 7)) (i : Fin 7) :
    Finset (Monomial 7) := by
  classical
  exact (survivors (layer 7 4) L).filter (fun m => repeatedSet m = {i})

/-- Quartics with two repeated variables. -/
noncomputable def quarticPairs (L : Set (Monomial 7)) : Finset (Monomial 7) := by
  classical
  exact (survivors (layer 7 4) L).filter (fun m => (repeatedSet m).card = 2)

/-- Fiber counting for any finite monomial family with at most two repeats. -/
theorem repeated_mass_partition {n : ℕ} (T : Finset (Monomial n))
    (hT : ∀ m ∈ T, (repeatedSet m).card = 1 ∨ (repeatedSet m).card = 2) :
    (T.filter (fun m => (repeatedSet m).card = 2)).card +
      (∑ i, (T.filter (fun m => repeatedSet m = {i})).card) = T.card := by
  classical
  have hs : T.filter (fun m => repeatedSet m ∈
      (univ : Finset (Fin n)).image (fun i => ({i} : Finset (Fin n)))) =
      T.filter (fun m => (repeatedSet m).card = 1) := by
    ext m
    simp only [mem_filter, mem_image, mem_univ, true_and]
    constructor
    · rintro ⟨hm, i, hi⟩
      exact ⟨hm, card_eq_one.mpr ⟨i, hi.symm⟩⟩
    · rintro ⟨hm, hc⟩
      obtain ⟨i, hi⟩ := card_eq_one.mp hc
      exact ⟨hm, i, hi.symm⟩
  have hf := sum_card_fiberwise_eq_card_filter T
    ((univ : Finset (Fin n)).image (fun i => ({i} : Finset (Fin n)))) repeatedSet
  rw [sum_image (by intro i _ j _ h; exact singleton_injective h), hs] at hf
  have hn : T.filter (fun m => (repeatedSet m).card ≠ 1) =
      T.filter (fun m => (repeatedSet m).card = 2) := by
    ext m
    simp only [mem_filter]
    constructor
    · rintro ⟨hm, hne⟩
      exact ⟨hm, (hT m hm).resolve_left hne⟩
    · rintro ⟨hm, he⟩
      exact ⟨hm, by omega⟩
  have hc := T.card_filter_add_card_filter_not (fun m => (repeatedSet m).card = 1)
  rw [hn, ← hf] at hc
  simpa only [Nat.add_comm] using hc

/-- The exact quartic mass identity used before applying W15's row bounds.
It holds for every exponent set, without a closure hypothesis. -/
theorem quartic_mass_partition (L : Set (Monomial 7)) :
    (quarticPairs L).card + (∑ i, (quarticRow L i).card) =
      (survivors (layer 7 4) L).card := by
  apply repeated_mass_partition
  intro m hm
  classical
  have hdeg := mem_layer.mp (mem_filter.mp hm).1
  exact repeated_support_one_or_two m hdeg.2 (by omega)
end Quartics

open BorderApolarity SexticSevenGe46Theorem SexticSevenGrowthBounds

/-- Every quartic module dimension occurring in the rank-45 extraction
lies in the interval of the W15 refined table. -/
theorem extracted_quartic_table_range (S : SaturatedTheoremKData 7 45) :
    10 ≤ moduleDimension S 4 ∧ moduleDimension S 4 ≤ 24 := by
  have h4 := (extracted_rank45_dimensions S).2.1
  have hb := (extracted_apolar_bounds S).1
  omega

/-- The quintic module dimension has the exact range used in the pinch. -/
theorem extracted_quintic_table_range (S : SaturatedTheoremKData 7 45) :
    24 ≤ moduleDimension S 5 ∧ moduleDimension S 5 ≤ 38 := by
  have h5 := (extracted_rank45_dimensions S).2.2.1
  have hb := (extracted_apolar_bounds S).2.1
  omega


end WaringEsymm4.SexticSevenPinchUnconditional
