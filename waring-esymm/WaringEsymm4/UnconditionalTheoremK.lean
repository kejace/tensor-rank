module

public import WaringEsymm4.BorderApolarityFullIdeal
public import WaringEsymm4.KruskalKatonaColonBounds

/-!
# Unconditional Theorem K from border Waring decompositions

Associated-prime avoidance supplies a regular linear form on a genuine
coordinate-saturated polynomial ideal. Finite homogeneous generation and a
uniform saturation exponent give agreement in every sufficiently high degree.
Together these discharge all geometric inputs of the two existing Theorem K
statements directly from `HasBorderWaringDecompℂ`.

`SaturatedTheoremKData` retains the full border-apolar family, the cutoff,
the regular forms, and agreement with its actual coordinate saturation.
Its `I` and `J` are the finite families occurring in the conclusions.

The eight-variable sharpening below uses the condition of the checked-in
`sigma68_rank66_theoremK`: cubic saturation gain zero, or cubic Q quotient
dimension ten. The seven-variable statement uses Q quotient dimension at
least nine, or saturation gain at most one.
-/

@[expose] public section
namespace WaringEsymm4
open MvPolynomial BorderApolarity

set_option allowUnsafeReducibility true in
attribute [local reducible] BorderApolarity.OrderedExp

private noncomputable def linearFormMap {n : ℕ} :
    (Fin n → ℂ) →ₗ[ℂ] MvPolynomial (Fin n) ℂ where
  toFun := linearForm
  map_add' c d := by
    simp [linearForm, Pi.add_apply, map_add, add_mul, Finset.sum_add_distrib]
  map_smul' a c := by
    simp [linearForm, Pi.smul_apply, smul_eq_mul, map_mul, Finset.mul_sum,
      MvPolynomial.smul_eq_C_mul, mul_assoc]

/-- A coordinate-saturated ideal admits a linear nonzerodivisor. -/
theorem exists_regular_linear_of_saturated {n : ℕ}
    (I : Ideal (MvPolynomial (Fin n) ℂ)) (hI : IsCoordinateSaturated I) :
    ∃ ℓ : Fin n → ℂ, ∀ f, linearForm ℓ * f ∈ I → f ∈ I := by
  classical
  let A := associatedPrimes (MvPolynomial (Fin n) ℂ) (MvPolynomial (Fin n) ℂ ⧸ I)
  have : Finite A := (associatedPrimes.finite _ _).to_subtype
  let V : A → Submodule ℂ (Fin n → ℂ) := fun P =>
    (P.val.restrictScalars ℂ).comap linearFormMap
  have hV : ∀ P, V P ≠ ⊤ := by
    intro P htop
    obtain ⟨i, hi⟩ := associatedPrime_exists_coordinate_notMem I hI P.val P.property
    have hm : Pi.single i (1 : ℂ) ∈ V P := by rw [htop]; trivial
    change linearForm (Pi.single i (1 : ℂ)) ∈ P.val at hm
    apply hi
    simpa [V, linearFormMap, linearForm, Pi.single_apply] using hm
  obtain ⟨ℓ, hℓ⟩ := Submodule.exists_forall_notMem_of_forall_ne_top V hV
  refine ⟨ℓ, fun f hf => ?_⟩
  by_contra hnot
  have hz : linearForm ℓ ∈ {r : MvPolynomial (Fin n) ℂ |
      ∃ x : MvPolynomial (Fin n) ℂ ⧸ I, x ≠ 0 ∧ r • x = 0} := by
    refine ⟨Ideal.Quotient.mk I f, mt Ideal.Quotient.eq_zero_iff_mem.mp hnot, ?_⟩
    exact (I.mkQ.map_smul (linearForm ℓ) f).symm.trans
      (Ideal.Quotient.eq_zero_iff_mem.mpr hf)
  rw [← biUnion_associatedPrimes_eq_zero_divisors] at hz
  obtain ⟨P, hP, hmem⟩ := Set.mem_iUnion₂.mp hz
  exact hℓ ⟨P, hP⟩ hmem

/-- Decoding commutes with multiplication by a linear form. -/
theorem homogeneousDecode_mulLinear {n d : ℕ} (ℓ : Fin n → ℂ)
    (p : HomogPoly (K := ℂ) n d) :
    homogeneousDecode n (d + 1) (mulLinear ℓ p) =
      linearForm ℓ * homogeneousDecode n d p := by
  simp only [mulLinear, LinearMap.sum_apply, LinearMap.smul_apply, map_sum,
    map_smul, SexticEightAndNineBridge.homogeneousDecode_mulCoordinate]
  simp [linearForm, Finset.sum_mul, MvPolynomial.smul_eq_C_mul, mul_assoc]

/-- Polynomial regularity supplies regularity in every finite restriction. -/
theorem isRegularLinear_polyIdealPiece {n N : ℕ}
    (A : Ideal (MvPolynomial (Fin n) ℂ)) (ℓ : Fin n → ℂ)
    (hℓ : ∀ f, linearForm ℓ * f ∈ A → f ∈ A) (M : ℕ) :
    IsRegularLinear (fun m : Fin (N + 1) => polyIdealPiece A m.val) M ℓ := by
  intro m _hm _hN p hp
  apply hℓ
  rw [← homogeneousDecode_mulLinear]
  exact hp

/-- One linear form works simultaneously for every cutoff and degree bound. -/
theorem exists_regularLinear_all_degrees_of_saturated {n : ℕ}
    (A : Ideal (MvPolynomial (Fin n) ℂ)) (hA : IsCoordinateSaturated A) :
    ∃ ℓ : Fin n → ℂ, ∀ N M,
      IsRegularLinear (fun m : Fin (N + 1) => polyIdealPiece A m.val) M ℓ := by
  obtain ⟨ℓ, hℓ⟩ := exists_regular_linear_of_saturated A hA
  exact ⟨ℓ, fun _ M => isRegularLinear_polyIdealPiece A ℓ hℓ M⟩

private theorem monomial_mul_mem {n k : ℕ} (hn : 0 < n)
    (A : Ideal (MvPolynomial (Fin n) ℂ)) (g : MvPolynomial (Fin n) ℂ)
    (hg : ∀ i : Fin n, X i ^ k * g ∈ A) (β : Fin n →₀ ℕ)
    (hβ : n * k ≤ β.degree) (c : ℂ) : monomial β c * g ∈ A := by
  classical
  have hex : ∃ i, k ≤ β i := by
    by_contra! h
    have hs : ∑ i : Fin n, β i < ∑ _i : Fin n, k :=
      Finset.sum_lt_sum (fun i _ => (h i).le)
        ⟨⟨0, hn⟩, Finset.mem_univ _, h _⟩
    rw [← Finsupp.degree_eq_sum] at hs
    have hs' : β.degree < n * k := by simpa using hs
    exact not_lt_of_ge hβ hs'
  obtain ⟨i, hi⟩ := hex
  have hle : Finsupp.single i k ≤ β := by
    intro j
    by_cases hj : i = j
    · subst j; simpa using hi
    · simp [hj]
  have he : monomial β c = monomial (β - Finsupp.single i k) c * X i ^ k := by
    rw [X_pow_eq_monomial, monomial_mul_monomial, mul_one,
      tsub_add_cancel_of_le hle]
  rw [he, mul_assoc]
  exact A.mul_mem_left _ (hg i)

private theorem homogeneous_mul_mem {n k d : ℕ} (hn : 0 < n)
    (A : Ideal (MvPolynomial (Fin n) ℂ)) (g : MvPolynomial (Fin n) ℂ)
    (hg : ∀ i : Fin n, X i ^ k * g ∈ A) (p : MvPolynomial (Fin n) ℂ)
    (hp : p.IsHomogeneous d) (hd : n * k ≤ d) : p * g ∈ A := by
  classical
  rw [p.as_sum, Finset.sum_mul]
  apply A.sum_mem
  intro β hβ
  apply monomial_mul_mem hn A g hg β _ (p.coeff β)
  have he := hp.degree_eq_sum_deg_support hβ
  change d = β.degree at he
  omega

attribute [local instance] MvPolynomial.gradedAlgebra

private theorem finite_homogeneous_generators {n : ℕ}
    (B : Ideal (MvPolynomial (Fin n) ℂ))
    (hB : B.IsHomogeneous (homogeneousSubmodule (Fin n) ℂ)) :
    ∃ (s : Finset (MvPolynomial (Fin n) ℂ)) (d : s → ℕ),
      Ideal.span (s : Set (MvPolynomial (Fin n) ℂ)) = B ∧
      ∀ g : s, g.val.IsHomogeneous (d g) := by
  classical
  obtain ⟨S, hS⟩ := (Ideal.IsHomogeneous.iff_exists _ _).mp hB
  have hfg : (Ideal.span (Subtype.val '' S)).FG := hS ▸ IsNoetherian.noetherian B
  obtain ⟨s, hs, hspan⟩ := Submodule.fg_span_iff_fg_span_finset_subset _ |>.mp hfg
  have hh (g : s) : ∃ d, g.val.IsHomogeneous d := by
    obtain ⟨x, _hx, he⟩ := hs g.property
    rw [← he]
    exact x.property
  choose d hd using hh
  exact ⟨s, d, hspan.symm.trans hS.symm, hd⟩

private theorem decode_isHomogeneous {n m : ℕ} (p : HomogPoly (K := ℂ) n m) :
    (homogeneousDecode n m p).IsHomogeneous m := by
  classical
  apply IsHomogeneous.sum
  intro α _
  apply isHomogeneous_monomial
  rw [Finsupp.degree_eq_sum]
  exact α.property

/-- An explicit degree cutoff from homogeneous generators and a uniform exponent. -/
theorem polyIdealPiece_sat_eq_of_ge {n k m : ℕ} (hn : 0 < n)
    (A B : Ideal (MvPolynomial (Fin n) ℂ)) (hAB : A ≤ B)
    (s : Finset (MvPolynomial (Fin n) ℂ)) (d : s → ℕ)
    (hs : Ideal.span (s : Set (MvPolynomial (Fin n) ℂ)) = B)
    (hd : ∀ g : s, g.val.IsHomogeneous (d g))
    (hk : ∀ f ∈ B, ∀ i : Fin n, X i ^ k * f ∈ A)
    (hm : (Finset.univ.sup d) + n * k ≤ m) :
    polyIdealPiece B m = polyIdealPiece A m := by
  classical
  apply le_antisymm
  · intro p hp
    have hf : homogeneousDecode n m p ∈ Ideal.span (s : Set _) := by
      rw [hs]; exact hp
    have hcomp : ∀ f ∈ Ideal.span (s : Set _), ∀ a : MvPolynomial (Fin n) ℂ,
        homogeneousComponent m (a * f) ∈ A := by
      intro f hf
      induction hf using Submodule.span_induction with
      | mem g hg =>
        intro a
        let j : s := ⟨g, hg⟩
        have hj : d j ≤ m := (Finset.le_sup (f := d) (Finset.mem_univ j)).trans
          (by omega)
        change weightedHomogeneousComponent (1 : Fin n → ℕ) m (a * g) ∈ A
        rw [weightedHomogeneousComponent_mul_of_isWeightedHomogeneous_right (hd j) hj]
        apply homogeneous_mul_mem hn A g (hk g (hs ▸ Ideal.subset_span hg))
          (homogeneousComponent (m - d j) a) (homogeneousComponent_isHomogeneous _ _) (by
            have := Finset.le_sup (f := d) (Finset.mem_univ j)
            omega)
      | zero => intro a; simp
      | add f g _ _ hf hg =>
        intro a
        simpa only [mul_add, map_add] using A.add_mem (hf a) (hg a)
      | smul b f _ hf =>
        intro a
        simpa only [smul_eq_mul, ← mul_assoc] using hf (a * b)
    have h := hcomp _ hf 1
    change homogeneousDecode n m p ∈ A
    simpa only [one_mul, homogeneousComponent_eq_self (decode_isHomogeneous p)] using h
  · intro p hp
    exact hAB hp

/-- Saturation agrees with the original homogeneous ideal in every sufficiently high degree. -/
theorem exists_polyIdealPiece_sat_eq {n : ℕ} (hn : 0 < n)
    (A : Ideal (MvPolynomial (Fin n) ℂ))
    (hA : A.IsHomogeneous (homogeneousSubmodule (Fin n) ℂ)) :
    ∃ D, ∀ m, D ≤ m → polyIdealPiece (coordinateSaturation A) m = polyIdealPiece A m := by
  obtain ⟨s, d, hs, hd⟩ := finite_homogeneous_generators (coordinateSaturation A)
    (coordinateSaturation_isHomogeneous A hA)
  obtain ⟨k, hk⟩ := exists_coordinateSaturation_uniform_exponent A
  exact ⟨Finset.univ.sup d + n * k, fun _ hm =>
    polyIdealPiece_sat_eq_of_ge hn A _ (le_coordinateSaturation A) s d hs hd hk hm⟩

private theorem degree_card_lower {n m : ℕ} (hn : 2 ≤ n) :
    m + 1 ≤ Fintype.card (OrderedExp n m) := by
  classical
  let a : Fin n := ⟨0, by omega⟩
  let b : Fin n := ⟨1, by omega⟩
  have hab : a ≠ b := by simp [a, b]
  let v (t : Fin (m + 1)) (i : Fin n) : ℕ :=
    (if i = a then t.val else 0) + (if i = b then m - t.val else 0)
  have hv (t : Fin (m + 1)) (i : Fin n) : v t i < m + 1 := by
    dsimp [v]
    split_ifs with h h' h'
    · exact (hab (h.symm.trans h')).elim
    · omega
    · omega
    · omega
  let f (t : Fin (m + 1)) : OrderedExp n m :=
    ⟨fun i => ⟨v t i, hv t i⟩, by
      change ∑ i, v t i = m
      simp only [v, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
      omega⟩
  have hf : Function.Injective f := by
    intro t u h
    have he := congrArg (fun α : OrderedExp n m => (α.val a).val) h
    simp only [f, v, ite_true, ite_eq_right hab, add_zero] at he
    exact Fin.ext he
  simpa using Fintype.card_le_of_injective f hf

/-- Border-apolar realizations and their saturation have an exact rank piece
at an arbitrarily large cutoff; no Hilbert certificate is required. -/
theorem exists_cutoff_polyIdealPiece_sat_eq {n r : ℕ} (hn : 2 ≤ n)
    (I : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m))
    (A A_sat : Ideal (MvPolynomial (Fin n) ℂ))
    (hA : A.IsHomogeneous (homogeneousSubmodule (Fin n) ℂ))
    (hreal : ∀ m p, homogeneousDecode n m p ∈ A ↔ p ∈ I m)
    (hH : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ I m) =
      min r (Fintype.card (OrderedExp n m)))
    (hsat : A_sat = coordinateSaturation A) :
    ∃ N, 6 ≤ N ∧ polyIdealPiece A_sat N = I N ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) n N ⧸ polyIdealPiece A_sat N) = r := by
  obtain ⟨D, hD⟩ := exists_polyIdealPiece_sat_eq (by omega) A hA
  let N := max 6 (max D r)
  have hN : 6 ≤ N := le_max_left _ _
  have he : polyIdealPiece A_sat N = I N := by
    rw [hsat, hD N (by dsimp [N]; omega)]
    ext p
    exact hreal N p
  refine ⟨N, hN, he, ?_⟩
  rw [he, hH, min_eq_left]
  exact (show r ≤ N + 1 by dsimp [N]; omega).trans (degree_card_lower hn)

private theorem cubic_card_lower (n : ℕ) :
    n * n + Nat.choose n 3 ≤ Fintype.card (OrderedExp n 3) := by
  classical
  let v (p : Fin n × Fin n) (i : Fin n) : ℕ :=
    (if i = p.1 then 2 else 0) + (if i = p.2 then 1 else 0)
  let f (p : Fin n × Fin n) : OrderedExp n 3 :=
    ⟨fun i => ⟨v p i, by dsimp [v]; split_ifs <;> omega⟩, by
      change ∑ i, v p i = 3
      simp [v, Finset.sum_add_distrib]⟩
  have hns (p) : ¬ isSquarefreeExp (f p) := by
    intro h
    have hi := h p.1
    change v p p.1 ≤ 1 at hi
    simp only [v, ite_true] at hi
    split_ifs at hi <;> omega
  have hf : Function.Injective f := by
    rintro ⟨i, j⟩ ⟨i', j'⟩ h
    have hi : i = i' := by
      have he := congrArg (fun α : OrderedExp n 3 => (α.val i).val) h
      change v (i, j) i = v (i', j') i at he
      dsimp [v] at he
      split_ifs at he <;> omega
    subst i'
    have hj : j = j' := by
      have he := congrArg (fun α : OrderedExp n 3 => (α.val j).val) h
      change v (i, j) j = v (i, j') j at he
      dsimp [v] at he
      split_ifs at he <;> omega
    exact Prod.ext rfl hj
  have hc := Fintype.card_le_of_injective (fun p => (⟨f p, hns p⟩ :
    {α : OrderedExp n 3 // ¬ isSquarefreeExp α})) (fun _ _ h => hf (congrArg Subtype.val h))
  have hs : Fintype.card {α : OrderedExp n 3 // isSquarefreeExp α} = Nat.choose n 3 :=
    (Fintype.card_congr (squarefreeExpEquivKSub (by decide : 1 ≤ 3))).trans (card_kSub _ _)
  have ht := Fintype.card_subtype_compl (fun α : OrderedExp n 3 => isSquarefreeExp α)
  simp only [Fintype.card_prod, Fintype.card_fin] at hc
  rw [hs] at ht
  have hle := Fintype.card_subtype_le (fun α : OrderedExp n 3 => isSquarefreeExp α)
  rw [hs] at hle
  omega

/-- The full border-apolar family, its actual coordinate saturation, and
regular forms. The finite families in Theorem K are their restrictions. -/
structure SaturatedTheoremKData (n r : ℕ) where
  N : ℕ
  hN : 6 ≤ N
  fullI : (m : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n m)
  fullGraded : IsFullGradedIdeal fullI
  hilbert : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ fullI m) =
    min r (Fintype.card (OrderedExp n m))
  apolar : ∀ m, m ≤ 6 → ∀ p ∈ fullI m, ∀ β : OrderedExp n (6 - m),
    apolarPair p (esymm (Fin n) ℂ 6) β = 0
  c : Fin n → ℂ
  ℓ : Fin n → ℂ
  quadric : IsRegularQuadric (fun m : Fin (N + 1) =>
    polyIdealPiece (coordinateSaturation (fullPolyIdeal fullI fullGraded)) m.val) 5 c
  linear : IsRegularLinear (fun m : Fin (N + 1) =>
    polyIdealPiece (coordinateSaturation (fullPolyIdeal fullI fullGraded)) m.val) N ℓ
  topEq : polyIdealPiece (coordinateSaturation (fullPolyIdeal fullI fullGraded)) N = fullI N
  topRank : Module.finrank ℂ (HomogPoly (K := ℂ) n N ⧸
    polyIdealPiece (coordinateSaturation (fullPolyIdeal fullI fullGraded)) N) = r

namespace SaturatedTheoremKData

/-- Restriction of the full border-apolar ideal. -/
noncomputable def I {n r : ℕ} (S : SaturatedTheoremKData n r) :=
  fun m : Fin (S.N + 1) => S.fullI m.val

/-- Restriction of the genuine coordinate saturation. -/
noncomputable def J {n r : ℕ} (S : SaturatedTheoremKData n r) :=
  fun m : Fin (S.N + 1) =>
    polyIdealPiece (coordinateSaturation (fullPolyIdeal S.fullI S.fullGraded)) m.val

private theorem gradedI {n r : ℕ} (S : SaturatedTheoremKData n r) : IsGradedIdeal S.I :=
  fun m _ i p hp => S.fullGraded m.val i p hp

private theorem gradedJ {n r : ℕ} (S : SaturatedTheoremKData n r) : IsGradedIdeal S.J := by
  intro m _ i p hp
  change homogeneousDecode n (m.val + 1) (mulCoordinate i p) ∈
    coordinateSaturation (fullPolyIdeal S.fullI S.fullGraded)
  rw [SexticEightAndNineBridge.homogeneousDecode_mulCoordinate]
  exact Ideal.mul_mem_left _ _ hp

private theorem inclusion {n r : ℕ} (S : SaturatedTheoremKData n r) : ∀ m, S.I m ≤ S.J m := by
  intro m p hp
  exact le_coordinateSaturation _ ((fullPolyIdeal_realizes _ S.fullGraded m.val p).mpr hp)

private theorem hilbert_le {n r : ℕ} (S : SaturatedTheoremKData n r) :
    ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ S.I m) ≤ r := by
  intro m
  exact (S.hilbert m.val).le.trans (min_le_left _ _)

private theorem cubic_rank {n r : ℕ} (S : SaturatedTheoremKData n r)
    (hr : r ≤ n * n + Nat.choose n 3) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n 3 ⧸ degPiece S.I 3 (by have := S.hN; omega)) = r := by
  exact (S.hilbert 3).trans (min_eq_left (hr.trans (cubic_card_lower n)))

private theorem top_apolar {n r : ℕ} (S : SaturatedTheoremKData n r) :
    ∀ p ∈ degPiece S.I 6 S.hN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ 6) β = 0 := S.apolar 6 le_rfl

end SaturatedTheoremKData

/-- Every border decomposition in at least two variables supplies all geometric
inputs of Theorem K, including an exact top Hilbert value. -/
theorem exists_saturated_theoremK_data {n r : ℕ} (hn : 2 ≤ n)
    (hF : HasBorderWaringDecompℂ 6 r (esymm (Fin n) ℂ 6)) :
    Nonempty (SaturatedTheoremKData n r) := by
  obtain ⟨I, hI, hH, hAp⟩ := exists_full_graded_borderApolar_ideal hF
  let A := fullPolyIdeal I hI
  let B := coordinateSaturation A
  obtain ⟨N, hN, he, htop⟩ := exists_cutoff_polyIdealPiece_sat_eq hn I A B
    (fullPolyIdeal_isHomogeneous I hI) (fullPolyIdeal_realizes I hI) hH rfl
  obtain ⟨c, hc⟩ := exists_regular_diagQuadric_of_saturated B (coordinateSaturation_saturated A)
  obtain ⟨ℓ, hℓ⟩ := exists_regular_linear_of_saturated B (coordinateSaturation_saturated A)
  refine ⟨⟨N, hN, I, hI, hH, hAp, c, ℓ, ?_, ?_, he, htop⟩⟩
  · exact SexticEightAndNineBridge.isRegularQuadric_of_realizes B _
      (fun _ _ => Iff.rfl) c hc 5
  · exact isRegularLinear_polyIdealPiece B ℓ hℓ N

/-- All conclusions of `sigma68_rank66_theoremK`, with geometric inputs extracted
solely from the border decomposition. The data records the full ideal and its saturation. -/
theorem sigma68_rank66_theoremK_unconditional
    (hF : HasBorderWaringDecompℂ 6 66 (esymm (Fin 8) ℂ 6)) :
    ∃ S : SaturatedTheoremKData 8 66,
      IsGradedIdeal S.I ∧ IsGradedIdeal S.J ∧ (∀ m, S.I m ≤ S.J m) ∧
      IsRegularQuadric S.J 5 S.c ∧ IsRegularLinear S.J S.N S.ℓ ∧
      (10 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece S.J 4 (by have := S.hN; omega)) ∧
    11 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece S.J 3 (by have := S.hN; omega)) ∧
    7 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 5 ⧸ degPiece S.J 5 (by have := S.hN; omega)) ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece S.J 4 (by have := S.hN; omega)) ≤ 56 ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece S.J 3 (by have := S.hN; omega)) ≤ 55 ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 8 5 ⧸ degPiece S.J 5 (by have := S.hN; omega)) ≤ 59 ∧
    ((cubicQSatGain (by have := S.hN; omega) S.I S.J = 0 ∨ cubicQQuotientDim (by have := S.hN; omega) S.J = 10) →
      14 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece S.J 4 (by have := S.hN; omega)) ∧
      15 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece S.J 3 (by have := S.hN; omega)) ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece S.J 4 (by have := S.hN; omega)) ≤ 52 ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece S.J 3 (by have := S.hN; omega)) ≤ 51)) ∧
      ¬ (cubicQSatGain (by have := S.hN; omega) S.I S.J = 0 ∧
        apolarDefect S.hN (esymm (Fin 8) ℂ 6) S.J 5 (by decide) = 5 ∧
        66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸
          degPiece S.J 4 (by have := S.hN; omega)) ≤ 6) := by
  obtain ⟨S⟩ := exists_saturated_theoremK_data (by decide) hF
  have h3 := S.cubic_rank (by decide)
  have hk := sigma68_rank66_theoremK S.hN S.gradedI S.gradedJ S.inclusion S.hilbert_le
    h3 S.topRank S.top_apolar S.c S.quadric S.ℓ S.linear
  refine ⟨S, S.gradedI, S.gradedJ, S.inclusion, S.quadric, S.linear, hk, ?_⟩
  exact w26_threshold_impossible S.hN S.gradedI S.gradedJ S.inclusion S.hilbert_le
    h3 S.top_apolar S.c S.quadric

/-- All conclusions of `sigma67_rank45_theoremK`, with geometric inputs extracted
solely from the border decomposition. The data records the full ideal and its saturation. -/
theorem sigma67_rank45_theoremK_unconditional
    (hF : HasBorderWaringDecompℂ 6 45 (esymm (Fin 7) ℂ 6)) :
    ∃ S : SaturatedTheoremKData 7 45,
      IsGradedIdeal S.I ∧ IsGradedIdeal S.J ∧ (∀ m, S.I m ≤ S.J m) ∧
      IsRegularQuadric S.J 5 S.c ∧ IsRegularLinear S.J S.N S.ℓ ∧
      (6 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece S.J 4 (by have := S.hN; omega)) ∧
    7 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece S.J 3 (by have := S.hN; omega)) ∧
    5 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece S.J 5 (by have := S.hN; omega)) ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece S.J 4 (by have := S.hN; omega)) ≤ 39 ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece S.J 3 (by have := S.hN; omega)) ≤ 38 ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece S.J 5 (by have := S.hN; omega)) ≤ 40 ∧
    ((9 ≤ cubicQQuotientDim (by have := S.hN; omega) S.J ∨ cubicQSatGain (by have := S.hN; omega) S.I S.J ≤ 1) →
      10 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece S.J 4 (by have := S.hN; omega)) ∧
      11 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece S.J 3 (by have := S.hN; omega)) ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece S.J 4 (by have := S.hN; omega)) ≤ 35 ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece S.J 3 (by have := S.hN; omega)) ≤ 34)) := by
  obtain ⟨S⟩ := exists_saturated_theoremK_data (by decide) hF
  have h3 := S.cubic_rank (by decide)
  have hk := sigma67_rank45_theoremK S.hN S.gradedI S.gradedJ S.inclusion S.hilbert_le
    h3 S.topRank S.top_apolar S.c S.quadric S.ℓ S.linear
  exact ⟨S, S.gradedI, S.gradedJ, S.inclusion, S.quadric, S.linear, hk⟩


end WaringEsymm4
