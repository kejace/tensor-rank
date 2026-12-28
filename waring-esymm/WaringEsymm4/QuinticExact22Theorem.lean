module

public import WaringEsymm4.BorderApolarityFromDecomp
public import WaringEsymm4.QuinticExact22Unconditional
public import WaringEsymm4.QuinticGraphLemma
public import WaringEsymm4.UpperBounds22And49

/-!
# Verified bridges toward the quintic endpoint

This module does not establish the unconditional lower bound 22.
The extracted data below retain the actual codimension bound furnished by
`exists_initial_Q_monomial_ideal`. In particular, they do not replace that
bound with the generic 21-point Hilbert function.

The W6 proof requires three further bridges:
* a generic-Hilbert-function extraction, including equality in degree six;
* the sextic survivor bound by `QuinticGraph.P6`;
* saturation transfer and regular diagonal-quadric Hilbert inequalities.

The results below isolate the exact dimension calculations at the first
bridge. All numerical dimension and regularity premises remain explicit.
Neither requested landmark name is assigned to a conditional statement.
-/

@[expose] public section

namespace WaringEsymm4.QuinticEndpoint

open MvPolynomial BorderApolarity

/-- The actual output of extraction, through an arbitrary finite degree. -/
structure ExtractedData (r D : ℕ) where
  I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 6 m.val)
  L : (m : Fin (D + 1)) → Finset (OrderedExp 6 m.val)
  graded : IsGradedIdeal I
  codim_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 6 m.val ⧸ I m) ≤ r
  apolar : ∀ m (_hm : m.val ≤ 5) p, p ∈ I m →
    ∀ β : OrderedExp 6 (5 - m.val), apolarPair p (esymm (Fin 6) ℂ 5) β = 0
  subset_Q : ∀ m, L m ⊆ Q_monoms 6 m.val
  multiply : ∀ (m : Fin (D + 1)) (hm : m.val + 1 ≤ D) (i : Fin 6)
    (a : OrderedExp 6 m.val), a ∈ L m →
    mulExponent i a ∈ L ⟨m.val + 1, by omega⟩
  initial_card : ∀ m, (L m).card =
    Module.finrank ℂ (I m ⊓ Q (K := ℂ) 6 m.val :
      Submodule ℂ (HomogPoly (K := ℂ) 6 m.val))
  quotient_card : ∀ m, (Q_monoms 6 m.val \ L m).card =
    Module.finrank ℂ (Q (K := ℂ) 6 m.val ⧸
      coordinateIntersection (I m) (Q_monoms 6 m.val))
  survivors_le : ∀ m, (Q_monoms 6 m.val \ L m).card ≤ r

/-- No equality of Hilbert values is added to the extraction theorem. -/
public theorem exists_extractedData {r D : ℕ}
    (hb : HasBorderWaringDecompℂ 5 r (esymm (Fin 6) ℂ 5)) :
    Nonempty (ExtractedData r D) := by
  obtain ⟨I, L, hg, hc, ha, hs, hm, hi, hq, hr⟩ :=
    exists_initial_Q_monomial_ideal (D := D) hb
  exact ⟨⟨I, L, hg, hc, ha, hs, hm, hi, hq, hr⟩⟩

/-- A candidate below 22 gives upper bounds of 21 in every extracted degree. -/
public theorem extracted_codim_le_twenty_one {r D : ℕ}
    (E : ExtractedData r D) (hr : r < 22) (m : Fin (D + 1)) :
    Module.finrank ℂ (HomogPoly (K := ℂ) 6 m.val ⧸ E.I m) ≤ 21 := by
  exact (E.codim_le m).trans (by omega)

private theorem Q_finrank (n m : ℕ) :
    Module.finrank ℂ (Q (K := ℂ) n m) = (Q_monoms n m).card := by
  rw [Q, ← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]

/-- Dimension preservation supplies the exact difference, with no assumption
that the extracted ideal is contained in the square ideal. -/
public theorem survivors_eq_dimension_difference {r D : ℕ}
    (E : ExtractedData r D) (m : Fin (D + 1)) :
    (Q_monoms 6 m.val \ E.L m).card =
      Module.finrank ℂ (Q (K := ℂ) 6 m.val) -
        Module.finrank ℂ (E.I m ⊓ Q (K := ℂ) 6 m.val :
          Submodule ℂ (HomogPoly (K := ℂ) 6 m.val)) := by
  classical
  rw [Finset.card_sdiff_of_subset (E.subset_Q m), E.initial_card m, Q_finrank]

/-- The lower filtration estimate uses the full quotient Hilbert value.
An upper bound on that value alone cannot provide a lower survivor bound. -/
public theorem quotient_le_survivors_add_squarefree {r D : ℕ}
    (E : ExtractedData r D) (m : Fin (D + 1)) :
    Module.finrank ℂ (HomogPoly (K := ℂ) 6 m.val ⧸ E.I m) ≤
      (Q_monoms 6 m.val \ E.L m).card +
        Module.finrank ℂ (HomogPoly (K := ℂ) 6 m.val ⧸ Q (K := ℂ) 6 m.val) := by
  have hI := (E.I m).finrank_quotient_add_finrank
  have hQ := (Q (K := ℂ) 6 m.val).finrank_quotient_add_finrank
  have hle := Submodule.finrank_mono
    (show E.I m ⊓ Q (K := ℂ) 6 m.val ≤ E.I m from inf_le_left)
  have hleQ := Submodule.finrank_mono
    (show E.I m ⊓ Q (K := ℂ) 6 m.val ≤ Q (K := ℂ) 6 m.val from inf_le_right)
  rw [survivors_eq_dimension_difference]
  omega

/-- The W6 sextic lower estimate, with its necessary Hilbert lower bound
exposed separately from the extraction's upper bound. -/
public theorem sextic_survivors_ge_twenty {r D : ℕ} (E : ExtractedData r D)
    (m : Fin (D + 1)) (_hm : m.val = 6)
    (hI : 21 ≤ Module.finrank ℂ (HomogPoly (K := ℂ) 6 m.val ⧸ E.I m))
    (hQ : Module.finrank ℂ
      (HomogPoly (K := ℂ) 6 m.val ⧸ Q (K := ℂ) 6 m.val) = 1) :
    20 ≤ (Q_monoms 6 m.val \ E.L m).card := by
  have h := quotient_le_survivors_add_squarefree E m
  omega

/-- The compiled cubic filtration lemma applies once the actual apolar
dimension certificates are supplied. -/
public theorem cubic_survivors_le_six {r D : ℕ} (E : ExtractedData r D)
    (hr : r < 22) (m : Fin (D + 1))
    (P : Submodule ℂ (HomogPoly (K := ℂ) 6 m.val))
    (hIP : E.I m ≤ P) (hQP : Q (K := ℂ) 6 m.val ≤ P)
    (hV : Module.finrank ℂ (HomogPoly (K := ℂ) 6 m.val) = 56)
    (hQ : Module.finrank ℂ (Q (K := ℂ) 6 m.val) = 36)
    (hP : Module.finrank ℂ P = 41) :
    (Q_monoms 6 m.val \ E.L m).card ≤ 6 := by
  have hc := extracted_codim_le_twenty_one E hr m
  have hd := (E.I m).finrank_quotient_add_finrank
  have hI : 35 ≤ Module.finrank ℂ (E.I m) := by omega
  rw [survivors_eq_dimension_difference]
  exact (QuinticAlgebraic.cubic_filtration_bound
    (E.I m) (Q (K := ℂ) 6 m.val) P hIP hQP hI hQ hP).2

/-- The graph-growth conclusion implies regularity of the remaining variable
when saturation is available. The survivor-to-P6 estimate remains an input. -/
public theorem graph_growth_remaining_variable
    (L : Set (QModule.Monomial 6)) (hL : QModule.UpperClosed L)
    (hc : (QuinticAlgebraic.cubicSurvivorGraph L).card ≤ 6)
    (hg : 20 ≤ QuinticGraph.P6 (QuinticAlgebraic.cubicSurvivorGraph L))
    (hsat : QuinticAlgebraic.saturatedExponents
      (QuinticAlgebraic.saturatedExponents L) =
        QuinticAlgebraic.saturatedExponents L) :
    ∃ a : Fin 6, ∀ u : QModule.Monomial 6,
      u + QuinticAlgebraic.variableExponent a ∈ QuinticAlgebraic.saturatedExponents L →
        u ∈ QuinticAlgebraic.saturatedExponents L := by
  obtain ⟨a, ha⟩ := QuinticAlgebraic.five_squares_of_graph_growth L hL hc hg
  exact ⟨a, fun u hu => QuinticAlgebraic.remaining_variable_regular _
    (QuinticAlgebraic.saturatedExponents_upperClosed L hL) hsat a ha u hu⟩

/-- The final numerical contradiction requires all three regular-quadric
inequalities; it is not a consequence of extraction alone. -/
public theorem contradiction_of_odd_hilbert_inequalities (h : ℕ → ℕ)
    (hupper : h 5 ≤ 21) (h1 : 6 ≤ h 1)
    (h3 : h 1 + 15 ≤ h 3) (h5 : h 3 + 1 ≤ h 5) : False := by
  have hlower := QuinticAlgebraic.odd_hilbert_telescope h h1 h3 h5
  omega


end WaringEsymm4.QuinticEndpoint
