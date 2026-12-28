module

public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Nat.Choose.Basic

/-!
# Ballot indexing and counterexamples to the requested boundary hypotheses

W17 §2 explicitly uses one-based supports and assumes `D < 2*d` and `d ≤ D`.
Its inequality in zero-based coordinates is `s_j + 1 ≤ n - D + 2*j`.
Writing `s_j ≤ n - D - 1 + 2*j` with natural subtraction would lose the
empty-family boundary `n = D`.

The rank of an element `a` of a finite set is the number of its elements
strictly smaller than `a`. Thus the definition below states the audited
sorted-element condition without choosing a sorted-list representation.

The requested cardinality theorem with `D ≤ 2*d` is false at equality.
It is also false above degree `D`. The last theorem shows that the requested
cardinality and full upper-shadow assertions cannot simultaneously hold for
*any* definition of the family. These are obstructions to the requested
signatures, not counterexamples to W17's strictly high-degree theorem.
-/

@[expose] public section

namespace WaringEsymm4

/-- The sorted-element ballot condition of W17, converted to zero-based indices.
This raw condition describes the apolar leading family in the audited range
`D < 2*d` and `d ≤ D`, not in every degree. -/
def ballotFamily (n D d : ℕ) : Finset (Finset (Fin n)) :=
  (Finset.univ.powersetCard d).filter fun S =>
    ∀ a ∈ S, a.val + 1 ≤ n - D + 2 * (S.filter fun b => b < a).card

/-- Membership expressed using the zero-based rank of each selected index. -/
public theorem mem_ballotFamily {n D d : ℕ} {S : Finset (Fin n)} :
    S ∈ ballotFamily n D d ↔ S.card = d ∧
      ∀ a ∈ S, a.val + 1 ≤ n - D + 2 * (S.filter fun b => b < a).card := by
  simp [ballotFamily]

set_option maxRecDepth 10000
set_option maxHeartbeats 0

/-- First indexing check requested in the mission. -/
public theorem ballotFamily_card_7_6_4 : (ballotFamily 7 6 4).card = 14 := by
  decide

/-- Second indexing check requested in the mission. -/
public theorem ballotFamily_card_8_7_4 : (ballotFamily 8 7 4).card = 14 := by
  decide

/-- Third indexing check requested in the mission. -/
public theorem ballotFamily_card_8_7_5 : (ballotFamily 8 7 5).card = 28 := by
  decide

/-- At the middle degree the raw sorted-element family need not be empty. -/
public theorem ballotFamily_middle_counterexample :
    (ballotFamily 3 2 1).card = 1 ∧
      Nat.choose 3 1 - Nat.choose 3 (2 - 1) = 0 := by
  decide

/-- Natural subtraction of degrees does not extend the dimension formula
above the degree of the elementary symmetric polynomial. -/
public theorem ballotFamily_above_degree_counterexample :
    (ballotFamily 1 0 1).card = 1 ∧
      Nat.choose 1 1 - Nat.choose 1 (0 - 1) = 0 := by
  decide

/-- The cardinality theorem with the mission's exact hypotheses is false. -/
public theorem requested_ballotFamily_card_false :
    ¬ (∀ n D d : ℕ, d ≤ n → D ≤ n → D ≤ 2 * d →
      (ballotFamily n D d).card = Nat.choose n d - Nat.choose n (D - d)) := by
  intro h
  have hc := h 3 2 1 (by decide) (by decide) (by decide)
  have hn : (ballotFamily 3 2 1).card ≠
      Nat.choose 3 1 - Nat.choose 3 (2 - 1) := by decide
  exact hn hc

/-- Even changing the family at middle degree cannot repair both requested
signatures: an empty degree-one family cannot cover a nonempty degree-two
family by deletion. This uses only the existence part of the shadow identity. -/
public theorem requested_card_and_shadow_incompatible :
    ¬ ∃ F : (n : ℕ) → ℕ → ℕ → Finset (Finset (Fin n)),
      (∀ n D d : ℕ, d ≤ n → D ≤ n → D ≤ 2 * d →
        (F n D d).card = Nat.choose n d - Nat.choose n (D - d)) ∧
      (∀ n D d : ℕ, D ≤ 2 * d → d + 1 ≤ n →
        ∀ T ∈ F n D (d + 1), ∃ S ∈ F n D d, S ⊆ T) := by
  rintro ⟨F, hc, hs⟩
  have hzero : (F 3 2 1).card = 0 :=
    hc 3 2 1 (by decide) (by decide) (by decide)
  have hempty : F 3 2 1 = ∅ := Finset.card_eq_zero.mp hzero
  have htwo : (F 3 2 2).card = 2 :=
    hc 3 2 2 (by decide) (by decide) (by decide)
  have hpos : 0 < (F 3 2 2).card := by rw [htwo]; decide
  obtain ⟨T, hT⟩ := Finset.card_pos.mp hpos
  obtain ⟨S, hS, _⟩ := hs 3 2 1 (by decide) (by decide) T hT
  simp [hempty] at hS

end WaringEsymm4

