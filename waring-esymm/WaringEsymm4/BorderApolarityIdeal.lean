module

public import TensorRankCore.SymmetricTensor.LeadingIndices
public import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

/-!
# An obstruction to the proposed border-apolarity interface

Re-exports `leadingIndices` from `TensorRankCore.SymmetricTensor.LeadingIndices` and certifies
why the intersection assertion `card(in(W) ∩ Q) = finrank(W ∩ Q)` is false in general.
-/

@[expose] public section

namespace WaringEsymm4.BorderApolarity

export TensorRankCore
  (leadingIndices mem_leadingIndices leadingIndices_mono leadingIndices_bot
    leadingIndices_inf_subset)

namespace IntersectionObstruction

/-- Coordinates in the basis `(y², xy, x²)` of binary quadrics. -/
abbrev V := Fin 3 → ℂ

/-- The degree-two piece of `(x² + xy)`. -/
def W : Submodule ℂ V where
  carrier := {p | p 0 = 0 ∧ p 1 = p 2}
  zero_mem' := by simp
  add_mem' := by
    intro p q hp hq
    exact ⟨by simp [hp.1, hq.1], by simp [hp.2, hq.2]⟩
  smul_mem' := by
    intro c p hp
    exact ⟨by simp [hp.1], by simp [hp.2]⟩

/-- The degree-two piece of `(x²,y²)`. -/
def Q : Submodule ℂ V where
  carrier := {p | p 1 = 0}
  zero_mem' := rfl
  add_mem' := by intro p q hp hq; simp_all
  smul_mem' := by intro c p hp; simp_all

/-- The square monomial coordinates. -/
def squareIndices : Finset (Fin 3) := {0, 2}

/-- The generator `x² + xy` as a coefficient vector. -/
def generator : V := ![0, 1, 1]

/-- The actual intersection vanishes. -/
theorem intersection_eq_bot : W ⊓ Q = ⊥ := by
  apply le_antisymm ?_ bot_le
  intro p hp
  change p = 0
  have h0 : p 0 = 0 := hp.1.1
  have h1 : p 1 = 0 := hp.2
  have h2 : p 2 = 0 := hp.1.2.symm.trans h1
  funext i
  fin_cases i <;> assumption

/-- Every nonzero vector on the line has greatest nonzero coordinate 2. -/
theorem leadingIndices_W : leadingIndices W = {2} := by
  classical
  ext i
  rw [mem_leadingIndices, Finset.mem_singleton]
  constructor
  · rintro ⟨p, hp, hpi, hmax⟩
    fin_cases i
    · exact (hpi hp.1).elim
    · exact (hpi (hp.2.trans (hmax 2 (by decide)))).elim
    · rfl
  · intro hi
    subst i
    refine ⟨generator, ?_, ?_, ?_⟩
    · constructor <;> rfl
    · norm_num [generator]
    · intro j hj
      exact (by omega : False).elim

/-- The square ideal is already a coordinate subspace, so its initial
indices are precisely its two square monomials. -/
theorem leadingIndices_Q : leadingIndices Q = squareIndices := by
  classical
  ext i
  rw [mem_leadingIndices]
  fin_cases i
  · constructor
    · intro _; decide
    · intro _
      refine ⟨![1, 0, 0], rfl, by norm_num, ?_⟩
      intro j hj
      fin_cases j <;> simp_all
  · constructor
    · rintro ⟨p, hp, hpi, _⟩
      exact (hpi hp).elim
    · intro h
      exact (by decide : (1 : Fin 3) ∉ squareIndices) h |>.elim
  · constructor
    · intro _; decide
    · intro _
      refine ⟨![0, 0, 1], rfl, by norm_num, ?_⟩
      intro j hj
      fin_cases j <;> norm_num at hj

/-- The erroneous intersection formula gives one on its left side. -/
theorem initial_intersection_card :
    (leadingIndices W ∩ squareIndices).card = 1 := by
  rw [leadingIndices_W]
  decide

/-- The actual intersection has dimension zero. -/
theorem intersection_finrank : Module.finrank ℂ (W ⊓ Q : Submodule ℂ V) = 0 := by
  rw [intersection_eq_bot]
  exact finrank_bot ℂ V

/-- Counterexample to the intersection Hilbert-preservation requirement. -/
theorem initial_intersection_not_hilbert_preserving :
    (leadingIndices W ∩ squareIndices).card ≠
      Module.finrank ℂ (W ⊓ Q : Submodule ℂ V) := by
  rw [initial_intersection_card, intersection_finrank]
  decide

/-- Taking initial indices after intersection gives the correct empty set. -/
theorem initial_of_intersection_empty : leadingIndices (W ⊓ Q) = ∅ := by
  rw [intersection_eq_bot, leadingIndices_bot]

/-- In particular, taking initial indices does not commute with intersection. -/
theorem initial_does_not_commute_with_intersection :
    leadingIndices (W ⊓ Q) ≠ leadingIndices W ∩ leadingIndices Q := by
  intro h
  have hc := congrArg Finset.card h
  rw [initial_of_intersection_empty, leadingIndices_Q,
    initial_intersection_card] at hc
  exact Nat.zero_ne_one hc

end IntersectionObstruction


end WaringEsymm4.BorderApolarity
