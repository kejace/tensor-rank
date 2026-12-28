module

public import WaringEsymm4.SexticNineGe94
public import WaringEsymm4.ExactCactusRankAllDN

/-!
# Polynomial-ideal realization and cutoff saturation

The associated-prime regularity theorem applies to a coordinate-saturated
polynomial ideal. A cutoff saturation is a family of vector spaces, and
is not automatically the truncation of such an ideal. This file makes
the realization hypothesis explicit. No unconditional border-rank claim
is made here.
-/

@[expose] public section
namespace WaringEsymm4.SexticEightAndNineBridge
open MvPolynomial BorderApolarity

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp

/-- Decoding commutes with multiplication by a coordinate. -/
public theorem homogeneousDecode_mulCoordinate {n d : ℕ} (i : Fin n)
    (p : HomogPoly (K := ℂ) n d) :
    homogeneousDecode n (d + 1) (mulCoordinate i p) =
      X i * homogeneousDecode n d p := by
  classical
  simp only [homogeneousDecode, LinearMap.coe_mk, AddHom.coe_mk, mulCoordinate,
    map_sum, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun α _ => ?_
  simp only [apply_ite (monomial _) _, map_zero]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  have he : expDegToFinsupp (mulExponent i α) =
      Finsupp.single i 1 + expDegToFinsupp α := by
    ext j
    simp [expDegToFinsupp, mulExponent, Finsupp.single_apply, add_comm, eq_comm]
  rw [he, X, monomial_mul_monomial, one_mul]

/-- Decoding identifies the two diagonal-quadric multiplication operations. -/
public theorem homogeneousDecode_mulDiagQuadric {n d : ℕ} (c : Fin n → ℂ)
    (p : HomogPoly (K := ℂ) n d) :
    homogeneousDecode n (d + 2) (mulDiagQuadric c p) =
      diagonalQuadric c * homogeneousDecode n d p := by
  simp only [mulDiagQuadric, LinearMap.sum_apply, LinearMap.smul_apply, map_sum,
    map_smul, LinearMap.comp_apply, homogeneousDecode_mulCoordinate]
  simp [diagonalQuadric, Finset.sum_mul, MvPolynomial.smul_eq_C_mul, pow_two, mul_assoc]

set_option allowUnsafeReducibility true in
attribute [local semireducible] BorderApolarity.OrderedExp

/-- A family is realized by a polynomial ideal if its pieces are exactly
membership of decoded homogeneous coefficient vectors in that ideal. -/
def Realizes {n N : ℕ}
    (A : Ideal (MvPolynomial (Fin n) ℂ))
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)) : Prop :=
  ∀ m p, p ∈ J m ↔ homogeneousDecode n m.val p ∈ A

/-- Polynomial-ideal regularity implies the finite-degree regularity predicate.
The same coefficient vector works at every requested degree bound. -/
public theorem isRegularQuadric_of_realizes {n N : ℕ}
    (A : Ideal (MvPolynomial (Fin n) ℂ))
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hAJ : Realizes A J) (c : Fin n → ℂ)
    (hc : ∀ f, diagonalQuadric c * f ∈ A → f ∈ A) (M : ℕ) :
    IsRegularQuadric J M c := by
  intro m _hm hN p hp
  apply (hAJ ⟨m, by omega⟩ p).mpr
  apply hc
  rw [← homogeneousDecode_mulDiagQuadric]
  exact (hAJ ⟨m + 2, by omega⟩ _).mp hp

/-- Associated-prime avoidance supplies one quadric for all degree bounds
whenever the family has a coordinate-saturated polynomial realization. -/
public theorem exists_regularQuadric_all_degrees_of_realizes {n N : ℕ}
    (A : Ideal (MvPolynomial (Fin n) ℂ)) (hA : IsCoordinateSaturated A)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hAJ : Realizes A J) :
    ∃ c : Fin n → ℂ, ∀ M, IsRegularQuadric J M c := by
  obtain ⟨c, hc⟩ := exists_regular_diagQuadric_of_saturated A hA
  exact ⟨c, isRegularQuadric_of_realizes A J hAJ c hc⟩

/-- The regularity bridge for cutoff saturation, with the necessary
polynomial realization specified. There are no restrictions on `n` or `M`. -/
public theorem exists_regularQuadric_satAt_of_realizes {n N M : ℕ}
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (A : Ideal (MvPolynomial (Fin n) ℂ)) (hA : IsCoordinateSaturated A)
    (hAJ : Realizes A (satAt I)) :
    ∃ c : Fin n → ℂ, IsRegularQuadric (satAt I) M c := by
  obtain ⟨c, hc⟩ := exists_regularQuadric_all_degrees_of_realizes A hA (satAt I) hAJ
  exact ⟨c, hc M⟩

/-- The square ideal restricted to degrees at most two. -/
noncomputable def squareCutoff :
    (m : Fin 3) → Submodule ℂ (HomogPoly (K := ℂ) 2 m.val) :=
  fun m => Q (K := ℂ) 2 m.val

/-- The counterexample is a graded ideal, not just an arbitrary family. -/
public theorem squareCutoff_graded : IsGradedIdeal squareCutoff := by
  intro m hm i p hp
  exact Q_mulCoordinate i p hp

private def zeroExponent : OrderedExp 2 0 :=
  ⟨fun _ => ⟨0, by decide⟩, by simp⟩

private def mixedExponent : OrderedExp 2 2 :=
  ⟨fun _ => ⟨1, by decide⟩, by decide⟩

private theorem degree_zero_unique (u : OrderedExp 2 0) : u = zeroExponent := by
  apply Subtype.ext
  funext i
  apply Fin.ext
  have := (u.1 i).isLt
  change (u.1 i : ℕ) = 0
  omega

/-- The constant survives cutoff saturation of `(x²,y²)` because `xy`
is still standard at the cutoff. -/
public theorem constant_not_mem_squareCutoff_satAt :
    (fun _ : OrderedExp 2 0 => (1 : ℂ)) ∉ satAt squareCutoff ⟨0, by decide⟩ := by
  classical
  intro hp
  have h := (mem_satAt squareCutoff ⟨0, by decide⟩ _).mp hp mixedExponent
  have hnot : mixedExponent ∉ Q_monoms 2 2 := by
    simp only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and, not_not]
    intro i
    exact Nat.le_refl 1
  have hz := h mixedExponent hnot
  simp only [mulMonomialTo, LinearMap.coe_mk, AddHom.coe_mk] at hz
  have hadd : addExpTo (by decide : 0 + (2 - 0) = 2)
      mixedExponent zeroExponent = mixedExponent := by
    apply Subtype.ext
    funext i
    apply Fin.ext
    rfl
  rw [Finset.sum_eq_single zeroExponent] at hz
  · rw [ite_eq_left hadd] at hz
    exact one_ne_zero hz
  · intro u _ hne
    exact (hne (degree_zero_unique u)).elim
  · simp

/-- No diagonal quadric is regular on this cutoff saturation. Thus finite
cutoff saturation alone cannot discharge the regularity hypothesis. -/
public theorem squareCutoff_no_regularQuadric (c : Fin 2 → ℂ) :
    ¬ IsRegularQuadric (satAt squareCutoff) 2 c := by
  intro hc
  apply constant_not_mem_squareCutoff_satAt
  apply hc 0 (by decide) (by decide)
  apply le_satAt squareCutoff_graded ⟨2, by decide⟩
  exact mulDiagQuadric_mem_Q c _

/-- The unrestricted regularity statement for arbitrary cutoff saturations
is false even for a graded ideal in two variables. -/
public theorem not_every_cutoff_has_regularQuadric :
    ¬ (∀ (n N M : ℕ)
      (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)),
      IsGradedIdeal I → ∃ c, IsRegularQuadric (satAt I) M c) := by
  intro h
  obtain ⟨c, hc⟩ := h 2 2 2 squareCutoff squareCutoff_graded
  exact squareCutoff_no_regularQuadric c hc

/-- The counterexample has no coordinate-saturated realization. -/
public theorem squareCutoff_no_saturated_realization
    (A : Ideal (MvPolynomial (Fin 2) ℂ)) (hA : IsCoordinateSaturated A) :
    ¬ Realizes A (satAt squareCutoff) := by
  intro hAJ
  obtain ⟨c, hc⟩ := exists_regularQuadric_satAt_of_realizes (M := 2)
    squareCutoff A hA hAJ
  exact squareCutoff_no_regularQuadric c hc

/-- The Hilbert-function part of transfer needs only the monomial lower
bound. It does not require regularity or a polynomial realization. -/
public theorem hilbert_satAt_eq_of_monomial_lower_bound {n D N r : ℕ}
    (hDN : D ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I)
    (hHD : Module.finrank ℂ (HomogPoly (K := ℂ) n D ⧸ degPiece I D hDN) = r)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨D, by omega⟩).card) :
    degPiece (satAt I) D hDN = degPiece I D hDN ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) n D ⧸
        degPiece (satAt I) D hDN) = r := by
  have he := satAt_eq_of_hilbert_ge hDN hI (hHD.le.trans hSatH)
  exact ⟨he, he ▸ hHD⟩

/-- Transfer in arbitrary degree with regularity obtained from the
associated-prime theorem. The realization and monomial bounds are explicit. -/
public theorem saturation_transfer_of_realizes {n D r N M : ℕ}
    (hDn : D ≤ n) (hDN : D ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I)
    (hH : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r)
    (hHD : Module.finrank ℂ (HomogPoly (K := ℂ) n D ⧸ degPiece I D hDN) = r)
    (hAp : ∀ p ∈ degPiece I D hDN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ D) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨D, by omega⟩).card)
    (A : Ideal (MvPolynomial (Fin n) ℂ)) (hA : IsCoordinateSaturated A)
    (hAJ : Realizes A (satAt I)) :
    degPiece (satAt I) D hDN = degPiece I D hDN ∧
      (∀ (m : Fin (N + 1)) (_hm : m.val ≤ D) p, p ∈ satAt I m →
        ∀ β : OrderedExp n (D - m.val), apolarPair p (esymm (Fin n) ℂ D) β = 0) ∧
      (∀ t, t ≤ D → t ≤ M → catalecticantParitySum n D t ≤ r) := by
  obtain ⟨c, hc⟩ := exists_regularQuadric_satAt_of_realizes (M := M) I A hA hAJ
  exact generalized_saturation_transfer_all_deg hDn hDN I hI hH hHD hAp hSatH c hc

/-- Nine-variable specialization: a realized saturation satisfying the
monomial Hilbert bound forces rank at least 102. -/
public theorem sextic_nine_transfer_of_realizes {r N : ℕ} (hN : 6 ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 9 m.val))
    (hI : IsGradedIdeal I)
    (hH : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 9 m.val ⧸ I m) ≤ r)
    (h6 : Module.finrank ℂ (HomogPoly (K := ℂ) 9 6 ⧸ degPiece I 6 hN) = r)
    (hAp : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 9 0,
      apolarPair p (esymm (Fin 9) ℂ 6) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card)
    (A : Ideal (MvPolynomial (Fin 9) ℂ)) (hA : IsCoordinateSaturated A)
    (hAJ : Realizes A (satAt I)) : 102 ≤ r := by
  obtain ⟨c, hc⟩ := exists_regularQuadric_satAt_of_realizes (M := 5) I A hA hAJ
  exact SexticNineGe94.sextic_nine_saturation_transfer_ge_102
    hN I hI hH h6 hAp hSatH c hc

/-- Eight-variable specialization with the quadric supplied by the
polynomial realization. -/
public theorem sextic_eight_transfer_of_realizes {r N : ℕ} (hN : 6 ≤ N)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val))
    (hI : IsGradedIdeal I)
    (hH : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ r)
    (h6 : Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece I 6 hN) = r)
    (hAp : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
      apolarPair p (esymm (Fin 8) ℂ 6) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card)
    (A : Ideal (MvPolynomial (Fin 8) ℂ)) (hA : IsCoordinateSaturated A)
    (hAJ : Realizes A (satAt I)) : 72 ≤ r := by
  obtain ⟨c, hc⟩ := exists_regularQuadric_satAt_of_realizes (M := 5) I A hA hAJ
  exact SexticEightGe66.full_row_sextic_eight_saturation_ge_72
    hN I hI hH h6 hAp hSatH c hc

/-- Full-row exclusion, conditional on its monomial Hilbert certificate
and a saturated polynomial realization; no separate quadric input remains. -/
public theorem sextic_eight_exclusion_of_realizes {r N : ℕ}
    (hN : 6 ≤ N) (hr : r ≤ 71)
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val))
    (hI : IsGradedIdeal I)
    (hH : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ r)
    (h6 : Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece I 6 hN) = r)
    (hAp : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
      apolarPair p (esymm (Fin 8) ℂ 6) β = 0)
    (hSatH : r ≤ (Finset.univ \
      monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card)
    (A : Ideal (MvPolynomial (Fin 8) ℂ)) (hA : IsCoordinateSaturated A)
    (hAJ : Realizes A (satAt I)) : False := by
  have h := sextic_eight_transfer_of_realizes hN I hI hH h6 hAp hSatH A hA hAJ
  omega

/-- Border-apolar extraction followed by the nine-variable transfer.
The two unresolved geometric certificates remain explicit in `hBridge`.
In particular this theorem is not an unconditional border-rank bound. -/
public theorem esymm_six_nine_borderRank_ge_94_of_realizations
    (N : ℕ) (hN : 6 ≤ N)
    (hBridge : ∀ r < 94,
      ∀ I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 9 m.val),
      IsGradedIdeal I →
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 9 m.val ⧸ I m) ≤ r) →
      Module.finrank ℂ (HomogPoly (K := ℂ) 9 6 ⧸ degPiece I 6 hN) = r →
      (∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 9 0,
        apolarPair p (esymm (Fin 9) ℂ 6) β = 0) →
      (∃ A : Ideal (MvPolynomial (Fin 9) ℂ),
        IsCoordinateSaturated A ∧ Realizes A (satAt I)) ∧
      r ≤ (Finset.univ \
        monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card)
    (r : ℕ) (hr : r < 94) :
    ¬ HasBorderWaringDecompℂ 6 r (esymm (Fin 9) ℂ 6) := by
  intro hb
  obtain ⟨I, hI, hH, h6, hAp⟩ := exists_borderApolar_for_saturation_transfer hN
    ((show r ≤ 93 by omega).trans SexticNineGe94.rank93_le_ambient) hb
  obtain ⟨⟨A, hA, hAJ⟩, hSatH⟩ := hBridge r hr I hI hH h6 hAp
  have h := sextic_nine_transfer_of_realizes hN I hI hH h6 hAp hSatH A hA hAJ
  omega

/-- The eight-variable border-apolar pipeline with the associated-prime
bridge inserted. Both geometric certificates are still explicit. -/
public theorem esymm_six_eight_saturation_pipeline_of_realizations
    {r N : ℕ} (hN : 6 ≤ N)
    (hb : HasBorderWaringDecompℂ 6 r (esymm (Fin 8) ℂ 6))
    (hcard : r ≤ Fintype.card (OrderedExp 8 6))
    (hBridge :
      ∀ I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val),
      IsGradedIdeal I →
      (∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ r) →
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 6 ⧸ degPiece I 6 hN) = r →
      (∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
        apolarPair p (esymm (Fin 8) ℂ 6) β = 0) →
      (∃ A : Ideal (MvPolynomial (Fin 8) ℂ),
        IsCoordinateSaturated A ∧ Realizes A (satAt I)) ∧
      r ≤ (Finset.univ \
        monomSatAt (leadingIndices (degPiece I N le_rfl)) ⟨6, by omega⟩).card) :
    72 ≤ r := by
  obtain ⟨I, hI, hH, h6, hAp⟩ :=
    exists_borderApolar_for_saturation_transfer hN hcard hb
  obtain ⟨⟨A, hA, hAJ⟩, hSatH⟩ := hBridge I hI hH h6 hAp
  exact sextic_eight_transfer_of_realizes hN I hI hH h6 hAp hSatH A hA hAJ

/-!
The unconditional associated-prime theorem has no dimension assumptions.
Its input here is an actual ideal of the whole polynomial ring, together
with `IsCoordinateSaturated`. `satAt_saturated` instead tests simultaneous
multiplication by coordinates only below a specified finite cutoff. The
counterexample above distinguishes these predicates inside Lean.

The local downset degree bound in `SexticNineGe94` does not itself provide
`Realizes`, nor does it identify the monomial complement in `hSatH` with
those local downsets. These identifications and the universal profile
capacity comparison remain unproved in this module. None is introduced
as a global assumption or an axiom.
-/





end WaringEsymm4.SexticEightAndNineBridge
