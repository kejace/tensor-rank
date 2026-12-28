module

public import WaringEsymm4.SexticSevenCellSwitchingCore

/-!
# Descent from the five open cells to their restricted cells

The verified switch table gives an actual basis exchange for every forbidden
tail. The induction here needs no new exhaustive finite check. Restricted-cell
exclusion remains an explicit premise: the degree-four chain and binary-node
certificates have not yet been replayed in Lean.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenFiveCellsKill
open SexticSevenCellSwitchingCore

section Cells
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V]

/-- The entire coordinate-permutation orbit of an open cell. -/
def PermutedCell (e : Module.Basis W44Arc K V) (I : Submodule K V)
    (t : Fin 5) : Prop :=
  ∃ p : Equiv.Perm (Fin 7), IsCompl I
    (Submodule.span K (e '' (↑((w44Stratum t).image
      (fun a => (p a.1, p a.2))) : Set W44Arc)))

/-- A nonzero covered coefficient puts the very same subspace in a
permuted earlier cell, using the audited exchange witness. -/
theorem earlier_cell_of_covered_tail
    (e : Module.Basis W44Arc K V) (I : Submodule K V)
    (t : Fin 5) (τ : W44Arc → W44Arc → K)
    (hI : I = cellGraph e (w44Stratum t) τ)
    (c s : W44Arc) (hcov : w44Covered t c s) (hne : τ c s ≠ 0) :
    ∃ u : Fin 5, u < t ∧ PermutedCell e I u := by
  obtain ⟨i, ht, hc, hs⟩ :=
    w44_all_46_covered_switches_verified.2.2.2 t c s |>.mp hcov
  have hv := w44_all_46_covered_switches_verified.2.1 i
  obtain ⟨hlead, hstd, _, hlt, hexchange⟩ := hv
  simp only [ht, hc, hs] at hlead hstd hexchange
  have hcomp := cell_switching_isCompl e (w44Stratum t) I τ hI c s hlead hstd hne
  rw [hexchange] at hcomp
  exact ⟨(w44SwitchWitnesses i).target, ht ▸ hlt,
    (w44SwitchWitnesses i).permutation, hcomp⟩

/-- Once all earlier whole cells have been excluded, every covered tail
vanishes. This is a universal field statement, not a generic-point test. -/
theorem covered_tails_vanish_of_earlier_excluded
    (e : Module.Basis W44Arc K V) (I : Submodule K V)
    (t : Fin 5) (τ : W44Arc → W44Arc → K)
    (hI : I = cellGraph e (w44Stratum t) τ)
    (hearlier : ∀ u : Fin 5, u < t → ¬ PermutedCell e I u) :
    ∀ c s, w44Covered t c s → τ c s = 0 := by
  intro c s hcov
  by_contra hne
  obtain ⟨u, hlt, hu⟩ := earlier_cell_of_covered_tail e I t τ hI c s hcov hne
  exact hearlier u hlt hu

/-- The remaining tails obey the exact weighted order, including the
lexicographic ties in orbit three. -/
theorem remaining_tail_lt
    (t : Fin 5) (τ : W44Arc → W44Arc → K)
    (hzero : ∀ c s, w44Covered t c s → τ c s = 0)
    (c s : W44Arc) (hc : c ∉ w44Stratum t) (hs : s ∈ w44Stratum t)
    (hne : τ c s ≠ 0) : w44CubicLT t s c := by
  exact w44_five_strata_sep_star_verified.1 t c s hc hs
    (fun h => hne (hzero c s h))

/-- All surviving equal-weight tails are the three explicitly permitted
orbit-three ties; this avoids assuming strict weight domination. -/
theorem remaining_equal_weight_tail
    (t : Fin 5) (τ : W44Arc → W44Arc → K)
    (hzero : ∀ c s, w44Covered t c s → τ c s = 0)
    (c s : W44Arc) (hc : c ∉ w44Stratum t) (hs : s ∈ w44Stratum t)
    (hne : τ c s ≠ 0) (heq : w44Weight t c = w44Weight t s) :
    t = 4 ∧ s = (2,6) ∧ c.1 = 2 ∧ 3 ≤ c.2 ∧ c.2 < 6 := by
  exact w44_five_strata_sep_star_verified.2.2 t c s hc hs
    (fun h => hne (hzero c s h)) heq
end Cells

/-- The final algebraic step of W44 Theorem 6.1. The filtered syzygies
must supply the rank bound on `g + ℓν`; injectivity of `ℓ²` then rules out
the nonzero harmonic quadric `g`. -/
theorem syzygy_contradiction {K : Type*} [Field K]
    (L : (Fin 4 → K) →ₗ[K] (Fin 6 → K))
    (D : (Fin 6 → K) →ₗ[K] (Fin 4 → K))
    (hinj : Function.Injective (D.comp L))
    (g : Fin 6 → K) (ν : Fin 4 → K) (hgne : g ≠ 0) (hg : D g = 0)
    (hrank : (w44Lemma611Matrix (g + L ν)).rank ≤ 1) : False := by
  have hphi := w44_lemma611_phi_eq_zero (g + L ν) hrank
  have hν : ν = 0 := by
    apply hinj
    have he := congrArg D hphi
    simpa only [LinearMap.comp_apply, map_add, hg, zero_add, map_zero] using he
  apply hgne
  simpa only [hν, map_zero, add_zero] using hphi

/-- Well-founded switching induction. `Occurs` must describe whole cells,
including all coordinate permutations. The second premise is the remaining
restricted-cell theorem, rather than a claim that the certificates are done. -/
theorem five_cells_excluded_of_restricted
    {K : Type*} [Zero K] (Occurs : Fin 5 → Prop)
    (τ : Fin 5 → W44Arc → W44Arc → K)
    (hswitch : ∀ t, Occurs t → ∀ c s, w44Covered t c s → τ t c s ≠ 0 →
      ∃ u : Fin 5, u < t ∧ Occurs u)
    (hrestricted : ∀ t, Occurs t →
      (∀ c s, w44Covered t c s → τ t c s = 0) → False) :
    ∀ t, ¬ Occurs t := by
  have aux : ∀ n : ℕ, ∀ t : Fin 5, t.val = n → ¬ Occurs t := by
    intro n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      intro t ht ho
      apply hrestricted t ho
      intro c s hc
      by_contra hne
      obtain ⟨u, hu, hou⟩ := hswitch t ho c s hc hne
      exact ih u.val (by omega) u rfl hou
  exact fun t => aux t.val t rfl

end WaringEsymm4.SexticSevenFiveCellsKill
