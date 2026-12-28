module

public import WaringEsymm4.SexticSevenFullRowPinchCore

/-!
# The lifting obstruction for the exceptional (6,4) profile

The linear obstruction below is independent of normal-form implementation.
Its hypotheses are the exact outputs required of the W18 elimination replay.
This file does not yet prove those outputs for an extracted apolar ideal.
In particular, `fullRow_of_profile64_excluded` retains that exclusion as a
hypothesis; it is not the unconditional full-row theorem.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenProfile64Kill
open SexticSevenFullRowPinchCore FormulaFourProfileCapacity QModule QuinticExact78910

section Lifting
variable {K V W : Type*} [Field K]
  [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]

/-- A functional vanishing on the ideal and on all correction columns
vanishes on a lifted squarefree element. -/
theorem functional_vanishes_of_lift
    (I : Submodule K W) (Q : Submodule K V)
    (μ : V →ₗ[K] W) (ell : W →ₗ[K] K) (f q : V)
    (hq : q ∈ Q) (hlift : μ (f + q) ∈ I)
    (hI : ∀ w ∈ I, ell w = 0)
    (hQ : ∀ v ∈ Q, ell (μ v) = 0) : ell (μ f) = 0 := by
  have h := hI _ hlift
  simpa only [map_add, hQ q hq, add_zero] using h

/-- Checking corrections on a spanning set suffices. The kernel subspace
allows correction vectors to be replaced by their standard normal forms. -/
theorem corrections_vanish_of_span
    (Q K4 : Submodule K V) (T : Set V)
    (μ : V →ₗ[K] W) (ell : W →ₗ[K] K)
    (hspan : Q ≤ K4 ⊔ Submodule.span K T)
    (hK : ∀ v ∈ K4, ell (μ v) = 0)
    (hT : ∀ v ∈ T, ell (μ v) = 0) :
    ∀ v ∈ Q, ell (μ v) = 0 := by
  have hk : K4 ≤ LinearMap.ker (ell.comp μ) := hK
  have ht : Submodule.span K T ≤ LinearMap.ker (ell.comp μ) :=
    Submodule.span_le.mpr hT
  exact hspan.trans (sup_le hk ht)

/-- W18's two lifting functionals and its residual equation give the unit
contradiction. None of the elimination identities is assumed implicitly. -/
theorem profile64_lifting_contradiction
    (I : Submodule K W) (Q : Submodule K V)
    (μ : V →ₗ[K] W) (ella ellb : W →ₗ[K] K)
    (fa fb qa qb : V) (a b : K)
    (hqa : qa ∈ Q) (hqb : qb ∈ Q)
    (hla : μ (fa + qa) ∈ I) (hlb : μ (fb + qb) ∈ I)
    (hIa : ∀ w ∈ I, ella w = 0) (hIb : ∀ w ∈ I, ellb w = 0)
    (hQa : ∀ v ∈ Q, ella (μ v) = 0)
    (hQb : ∀ v ∈ Q, ellb (μ v) = 0)
    (hea : ella (μ fa) = 1 + a) (heb : ellb (μ fb) = 1 + b)
    (hab : a * b = 0) : False := by
  have ha := functional_vanishes_of_lift I Q μ ella fa qa hqa hla hIa hQa
  have hb := functional_vanishes_of_lift I Q μ ellb fb qb hqb hlb hIb hQb
  exact one_ne_zero (w18_unit_certificate a b hab (hea.symm.trans ha) (heb.symm.trans hb))

/-- An image equality supplies the correction needed for a lift. This is
the linear algebra behind the use of `B₄ = E₄`. -/
theorem exists_correction_of_image_eq {U : Type*} [AddCommGroup U] [Module K U]
    (I Q : Submodule K V) (E : Submodule K U) (π : V →ₗ[K] U)
    (himage : I.map π = E) (hker : LinearMap.ker π ≤ Q)
    (f : V) (hf : π f ∈ E) : ∃ q ∈ Q, f + q ∈ I := by
  rw [← himage] at hf
  obtain ⟨v, hv, he⟩ := hf
  refine ⟨v - f, hker ?_, ?_⟩
  · change π (v - f) = 0
    rw [map_sub, he, sub_self]
  · rw [← add_sub_assoc, add_sub_cancel_left]
    exact hv
end Lifting

/-- Any surviving labelled graph attains the bound and hence belongs to
the unique orbit. This applies to actual standard subsets, not just to the
whole cubic monomial quotient. -/
theorem graph64_attains_of_survivors
    (R0 R1 : Finset (Fin 7)) (h0 : R0.card = 6) (h1 : R1.card = 4)
    (U5 : Finset (Sym (Fin 7) 5))
    (hsub : U5 ⊆ graphStandards 5 R0 R1) (hcard : 38 ≤ U5.card) :
    U5 = graphStandards 5 R0 R1 ∧ Attaining R0 R1 ∧
      ∃ p : Equiv.Perm (Fin 7), Relabels64 p R0 R1 := by
  have hg : (R0, R1) ∈ graphs64 := by simp [graphs64, h0, h1]
  obtain ⟨hle, he, _⟩ := graph64_census (R0, R1) hg
  have hge := hcard.trans (Finset.card_le_card hsub)
  have hc : (graphStandards 5 R0 R1).card = 38 := le_antisymm hle hge
  exact ⟨Finset.eq_of_subset_of_card_le hsub (by omega), he.mp hc,
    graph64_single_orbit R0 R1 hg (he.mp hc)⟩

/-- The numerical profile sieve reduces full-row forcing to precisely the
exceptional profile. The final premise still needs the W18 chart replay. -/
theorem fullRow_of_profile64_excluded (L : Set (Monomial 7)) (hL : UpperClosed L)
    (hsum : (rowProfile L).sum = 10)
    (h5 : 38 ≤ ((survivors (fullLayer 7 5) L).filter
      (fun m => ∃ i, 2 ≤ m i)).card)
    (hexclude : rowProfile L ≠ [6, 4, 0, 0, 0, 0, 0]) :
    7 ∈ rowProfile L := by
  exact (sigma67_fullRow_or_profile64 L hL hsum h5).resolve_right hexclude

/-- A full entry in the sorted profile supplies an actual row containing
all seven targets, before any relabeling of the variables. -/
theorem exists_full_row (L : Set (Monomial 7)) (hfull : 7 ∈ rowProfile L) :
    ∃ i : Fin 7, rowSet L i = Finset.univ := by
  classical
  obtain ⟨i, _, hi⟩ := List.mem_map.mp hfull
  refine ⟨i, Finset.eq_of_subset_of_card_le (Finset.subset_univ _) ?_⟩
  simpa only [Finset.card_univ, Fintype.card_fin, rowSize] using hi.ge

end WaringEsymm4.SexticSevenProfile64Kill
