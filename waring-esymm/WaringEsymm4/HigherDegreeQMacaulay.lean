module

public import WaringEsymm4.MacaulayDownsetTheorem

/-!
Numerical carry bounds and the cyclic filtration in every positive degree.
The general ordinary downset Macaulay bound remains an explicit premise of
`higherDegreeQModule_growth_of_downset_bound`.
-/

@[expose] public section
namespace WaringEsymm4.LogBorder
open QModule
open scoped Classical

/-- The cap-bounded carry inequality, with both boundary alternatives explicit. -/
theorem higherDegreeMacaulay_pair {q a b c e : ℕ} (hq : 1 ≤ q)
    (ha : a ≤ c) (hb : b ≤ c) (he : a + b = c + e)
    (hcap : c = a + b ∨ ∃ K, q ≤ K ∧ c = K.choose q) :
    macaulayUp a q + macaulayUp b q ≤ macaulayUp c q + macaulayUp e q := by
  apply macaulayUp_pair_bound hq ha hb he
  rcases hcap with hc | hc
  · exact Or.inl (by omega)
  · exact Or.inr hc

/-- The exact last inequality in the higher-degree cyclic filtration. -/
theorem higherDegreeQModule_filtration_sum {n d : ℕ} (hd : 3 ≤ d)
    (L : Set (Monomial n)) :
    (∑ i : Fin n, macaulayUp (cyclicLayer L i (d - 2)).card (d - 2)) ≤
      macaulayUp (survivors (layer n d) L).card (d - 2) := by
  have he : d = (d - 2) + 2 := by omega
  conv_rhs => rw [he, survivors_card_eq_sum_cyclicLayer]
  exact sum_macaulayUp_le Finset.univ _ (by omega)

/-- Transfer ordinary Macaulay growth in degree `d - 2` through the
actual Q-module filtration. The ordinary compression premise is explicit. -/
theorem higherDegreeQModule_growth_of_downset_bound {n d : ℕ} (hd : 3 ≤ d)
    (hdown : ∀ D : Set (Monomial n),
      (∀ ⦃u v⦄, v ∈ D → u ≤ v → u ∈ D) →
      ((ordinaryLayer n (d - 2 + 1)).filter (· ∈ D)).card ≤
        macaulayUp ((ordinaryLayer n (d - 2)).filter (· ∈ D)).card (d - 2))
    (L : Set (Monomial n)) (hL : UpperClosed L) :
    (survivors (layer n (d + 1)) L).card ≤
      macaulayUp (survivors (layer n d) L).card (d - 2) := by
  simpa only [show d - 2 + 3 = d + 1 by omega,
    show d - 2 + 2 = d by omega] using
      q_module_macaulayUp_step_of_downset_bound (by omega) hdown L hL

end WaringEsymm4.LogBorder
