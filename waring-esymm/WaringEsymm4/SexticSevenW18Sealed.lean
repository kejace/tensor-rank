module

public import WaringEsymm4.SexticSevenW18Final

/-!
Coordinate transport for the homogeneous spaces in the W18 extraction.

The full saturated-data transport and the exceptional-profile exclusion
remain to be established.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenW18Sealed

open BorderApolarity QModule InitialIdealAndLocalSaturationBridge
open SexticSevenGe46Theorem SexticSevenGrowthBounds
open SexticSevenW18Unconditional SexticSevenW18Complete SexticSevenW18Final

/-- Relabel a homogeneous exponent without changing its degree. -/
def permuteExponent {n : ℕ} (σ : Equiv.Perm (Fin n)) (d : ℕ) :
    OrderedExp n d ≃ OrderedExp n d where
  toFun a := ⟨fun i => a.1 (σ.symm i), by
    exact (Equiv.sum_comp σ.symm (fun i => (a.1 i : ℕ))).trans a.2⟩
  invFun a := ⟨fun i => a.1 (σ i), by
    exact (Equiv.sum_comp σ (fun i => (a.1 i : ℕ))).trans a.2⟩
  left_inv a := by
    apply Subtype.ext
    funext i
    simp
  right_inv a := by
    apply Subtype.ext
    funext i
    simp

/-- The associated change of homogeneous coefficient coordinates. -/
noncomputable def permuteCoefficients {n : ℕ} (σ : Equiv.Perm (Fin n)) (d : ℕ) :
    HomogPoly (K := ℂ) n d ≃ₗ[ℂ] HomogPoly (K := ℂ) n d where
  toFun p a := p ((permuteExponent σ d).symm a)
  invFun p a := p (permuteExponent σ d a)
  left_inv p := by funext a; simp
  right_inv p := by funext a; simp
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- Coordinate relabeling sends supported vectors to the relabeled support. -/
theorem permuteCoefficients_coordinateSpace {n d : ℕ}
    (σ : Equiv.Perm (Fin n)) (U : Finset (OrderedExp n d)) :
    (coordinateSpace (K := ℂ) U).map (permuteCoefficients σ d).toLinearMap =
      coordinateSpace (U.image (permuteExponent σ d)) := by
  classical
  ext p
  constructor
  · rintro ⟨q, hq, rfl⟩ a ha
    apply hq
    intro hb
    exact ha (Finset.mem_image.mpr
      ⟨(permuteExponent σ d).symm a, hb, (permuteExponent σ d).apply_symm_apply a⟩)
  · intro hp
    refine ⟨(permuteCoefficients σ d).symm p, ?_,
      (permuteCoefficients σ d).apply_symm_apply p⟩
    intro a ha
    apply hp
    intro hb
    obtain ⟨b, hb, he⟩ := Finset.mem_image.mp hb
    exact ha ((permuteExponent σ d).injective he ▸ hb)

/-- Squarefreeness is invariant under variable relabeling. -/
theorem permuteExponent_squarefree {n d : ℕ} (σ : Equiv.Perm (Fin n))
    (a : OrderedExp n d) :
    isSquarefreeExp (permuteExponent σ d a) ↔ isSquarefreeExp a := by
  constructor
  · intro h i
    have hi : (a.1 (σ.symm (σ i)) : ℕ) ≤ 1 := h (σ i)
    simpa only [Equiv.symm_apply_apply] using hi
  · intro h i
    exact h (σ.symm i)

/-- The set of square-ideal monomials is invariant under relabeling. -/
theorem permuteExponent_Q_monoms {n d : ℕ} (σ : Equiv.Perm (Fin n)) :
    (Q_monoms n d).image (permuteExponent σ d) = Q_monoms n d := by
  classical
  ext a
  constructor
  · rintro ha
    obtain ⟨b, hb, rfl⟩ := Finset.mem_image.mp ha
    simpa only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and,
      permuteExponent_squarefree] using hb
  · intro ha
    refine Finset.mem_image.mpr ⟨(permuteExponent σ d).symm a, ?_,
      (permuteExponent σ d).apply_symm_apply a⟩
    have he := permuteExponent_squarefree σ ((permuteExponent σ d).symm a)
    rw [Equiv.apply_symm_apply] at he
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,
      (not_congr he).mp (Finset.mem_filter.mp ha).2⟩

/-- The coefficient equivalence preserves the homogeneous square ideal. -/
theorem permuteCoefficients_Q {n d : ℕ} (σ : Equiv.Perm (Fin n)) :
    (Q (K := ℂ) n d).map (permuteCoefficients σ d).toLinearMap = Q n d := by
  change (coordinateSpace (K := ℂ) (Q_monoms n d)).map _ = _
  rw [permuteCoefficients_coordinateSpace, permuteExponent_Q_monoms]
  rfl

/-- Relabeling preserves the dimension of every homogeneous ideal piece. -/
theorem permuteCoefficients_finrank {n d : ℕ} (σ : Equiv.Perm (Fin n))
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) :
    Module.finrank ℂ (I.map (permuteCoefficients σ d).toLinearMap) =
      Module.finrank ℂ I :=
  (permuteCoefficients σ d).finrank_map_eq I

/-- Relabeling preserves the dimension of every homogeneous quotient. -/
theorem permuteCoefficients_quotient_finrank {n d : ℕ} (σ : Equiv.Perm (Fin n))
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸
      I.map (permuteCoefficients σ d).toLinearMap) =
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ I) := by
  exact (Submodule.Quotient.equiv I _ (permuteCoefficients σ d) rfl).finrank_eq.symm

/-- Intersection with Q commutes with relabeling. -/
theorem permuteCoefficients_inf_Q {n d : ℕ} (σ : Equiv.Perm (Fin n))
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) :
    (I ⊓ Q (K := ℂ) n d).map (permuteCoefficients σ d).toLinearMap =
      I.map (permuteCoefficients σ d).toLinearMap ⊓ Q n d := by
  rw [Submodule.map_inf _ (permuteCoefficients σ d).injective,
    permuteCoefficients_Q]

/-- Sum with Q commutes with relabeling. -/
theorem permuteCoefficients_sup_Q {n d : ℕ} (σ : Equiv.Perm (Fin n))
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) :
    (I ⊔ Q (K := ℂ) n d).map (permuteCoefficients σ d).toLinearMap =
      I.map (permuteCoefficients σ d).toLinearMap ⊔ Q n d := by
  rw [Submodule.map_sup, permuteCoefficients_Q]

/-- The squarefree quotient dimension is independent of the labeling. -/
theorem permuteCoefficients_squarefree_finrank {n d : ℕ} (σ : Equiv.Perm (Fin n))
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸
      (I.map (permuteCoefficients σ d).toLinearMap ⊔ Q n d)) =
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ (I ⊔ Q n d)) := by
  rw [← permuteCoefficients_sup_Q]
  exact permuteCoefficients_quotient_finrank σ (I ⊔ Q n d)

/-- The Q quotient dimension is also independent of the labeling. -/
theorem permuteCoefficients_module_finrank {n d : ℕ} (σ : Equiv.Perm (Fin n))
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) :
    Module.finrank ℂ (Q (K := ℂ) n d ⧸
      (I.map (permuteCoefficients σ d).toLinearMap).comap (Q n d).subtype) =
      Module.finrank ℂ (Q (K := ℂ) n d ⧸ I.comap (Q n d).subtype) := by
  have hleft := (I.comap (Q (K := ℂ) n d).subtype).finrank_quotient_add_finrank
  have hright := ((I.map (permuteCoefficients σ d).toLinearMap).comap
    (Q (K := ℂ) n d).subtype).finrank_quotient_add_finrank
  have dimension (J : Submodule ℂ (HomogPoly (K := ℂ) n d)) :
      Module.finrank ℂ (J.comap (Q (K := ℂ) n d).subtype) =
        Module.finrank ℂ (J ⊓ Q (K := ℂ) n d :
          Submodule ℂ (HomogPoly (K := ℂ) n d)) := by
    have he : J.comap (Q (K := ℂ) n d).subtype =
        (J ⊓ Q (K := ℂ) n d).comap (Q n d).subtype := by
      ext p
      exact (and_iff_left p.property).symm
    rw [he]
    exact (Submodule.comapSubtypeEquivOfLe inf_le_right).finrank_eq
  rw [dimension] at hleft hright
  have he := permuteCoefficients_finrank σ (I ⊓ Q (K := ℂ) n d)
  rw [permuteCoefficients_inf_Q] at he
  omega

/-- Transporting a genuine complement requires no claim about the new
leading coordinates in the fixed lexicographic order. -/
theorem permuteCoefficients_complement {n d : ℕ} (σ : Equiv.Perm (Fin n))
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d))
    (U : Finset (OrderedExp n d)) (h : IsCompl I (coordinateSpace U)) :
    IsCompl (I.map (permuteCoefficients σ d).toLinearMap)
      (coordinateSpace (U.image (permuteExponent σ d))) := by
  have hc := Submodule.isCompl_map (permuteCoefficients σ d) h
  rwa [permuteCoefficients_coordinateSpace] at hc

/-- In particular the initial complement can be transported even though
variable permutations need not preserve the chosen monomial order. -/
theorem permuteCoefficients_leading_complement {n d : ℕ}
    (σ : Equiv.Perm (Fin n)) (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) :
    IsCompl (I.map (permuteCoefficients σ d).toLinearMap)
      (coordinateSpace (((leadingIndices I)ᶜ).image (permuteExponent σ d))) :=
  permuteCoefficients_complement σ I _ (leading_complement I)

end WaringEsymm4.SexticSevenW18Sealed
