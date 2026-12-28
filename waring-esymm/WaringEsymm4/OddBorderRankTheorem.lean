module

public import WaringEsymm4.BallotLeadingFamilyTheorem
public import WaringEsymm4.OddBorderRankNormalizedGrowth

/-!
# Squarefree projection of an extracted border-apolar ideal

These bridge lemmas use the actual squarefree projection of the ideal. In
particular, they do not identify initial indices of an intersection with an
intersection of initial indices.

This is a partial bridge, not a proof of the general odd border-rank bound.
The explicit ballot witnesses, the identification of the apolar leading family
with `ballotFamily`, and the final lower-bound theorem remain unproved here.
-/

@[expose] public section
namespace WaringEsymm4
open BorderApolarity
open scoped Classical

/-- Erase precisely the nonsquarefree coefficients. -/
noncomputable def squarefreeProjection (n d : ℕ) :
    HomogPoly (K := ℂ) n d →ₗ[ℂ] HomogPoly (K := ℂ) n d where
  toFun p α := if isSquarefreeExp α then p α else 0
  map_add' p q := by ext α; split_ifs with h <;> simp [h]
  map_smul' c p := by ext α; split_ifs with h <;> simp [h]

/-- The squarefree image of an ideal piece, representing `(I + Q) / Q`. -/
noncomputable def squarefreeImage {n d : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) :=
  I.map (squarefreeProjection n d)

/-- Projection is the identity on squarefree coordinates. -/
public theorem squarefreeProjection_apply {n d : ℕ}
    (p : HomogPoly (K := ℂ) n d) (α : OrderedExp n d)
    (hα : isSquarefreeExp α) : squarefreeProjection n d p α = p α := by
  simp [squarefreeProjection, hα]

/-- The kernel of squarefree projection is the square ideal. -/
public theorem squarefreeProjection_ker (n d : ℕ) :
    (squarefreeProjection n d).ker = Q (K := ℂ) n d := by
  ext p
  simp only [LinearMap.mem_ker, Q, coordinateSpace, Submodule.mem_mk]
  constructor
  · intro hp α hα
    have hs : isSquarefreeExp α := by simpa [Q_monoms] using hα
    have he := congrFun hp α
    simpa [squarefreeProjection, hs] using he
  · intro hp
    ext α
    by_cases hs : isSquarefreeExp α
    · simpa [squarefreeProjection, hs] using hp α (by simp [Q_monoms, hs])
    · simp [squarefreeProjection, hs]

/-- A nonsquarefree operator cannot contribute to contraction of an elementary
symmetric polynomial. No relation between the two operator degrees is needed. -/
public theorem esymm_coeff_nonsquarefree {n D d q : ℕ}
    (α : OrderedExp n d) (β : OrderedExp n q) (hα : ¬ isSquarefreeExp α) :
    (MvPolynomial.esymm (Fin n) ℂ D).coeff
      (expDegToFinsupp α + expDegToFinsupp β) = 0 := by
  rw [coeff_esymm_eq]
  have hn : ¬ ∀ i : Fin n, (expDegToFinsupp α) i + (expDegToFinsupp β) i ≤ 1 := by
    intro h
    apply hα
    intro i
    have := h i
    change (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 at this
    omega
  simp [hn]

/-- Squarefree projection preserves contraction against an elementary symmetric
polynomial. -/
public theorem apolarPair_squarefreeProjection {n D d q : ℕ}
    (p : HomogPoly (K := ℂ) n d) (β : OrderedExp n q) :
    apolarPair (squarefreeProjection n d p) (MvPolynomial.esymm (Fin n) ℂ D) β =
      apolarPair p (MvPolynomial.esymm (Fin n) ℂ D) β := by
  unfold apolarPair
  apply Finset.sum_congr rfl
  intro α _
  by_cases hs : isSquarefreeExp α
  · rw [squarefreeProjection_apply p α hs]
  · rw [esymm_coeff_nonsquarefree α β hs]
    simp

/-- Projecting an apolar ideal piece gives a subspace of the actual squarefree
apolar space. -/
public theorem squarefreeImage_le_apolar {n D d : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d))
    (ha : ∀ p ∈ I, ∀ β : OrderedExp n (D - d),
      apolarPair p (MvPolynomial.esymm (Fin n) ℂ D) β = 0) :
    squarefreeImage I ≤ squarefreeApolar n D d := by
  rintro p ⟨v, hv, rfl⟩
  refine ⟨?_, ?_⟩
  · intro α hα
    have hn : ¬ isSquarefreeExp α := by
      rintro hs
      obtain ⟨i, hi⟩ := hα
      have := hs i
      omega
    simp [squarefreeProjection, hn]
  · intro β
    rw [apolarPair_squarefreeProjection]
    exact ha v hv β

/-- Supports of the actual leading coefficients after squarefree projection. -/
noncomputable def squarefreeLeadingFamily {n d : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) : Finset (Finset (Fin n)) :=
  (leadingIndices (squarefreeImage I)).image exponentSupport

/-- Extracted leading supports lie in the actual apolar leading family. -/
public theorem squarefreeLeadingFamily_subset_apolar {n D d : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d))
    (ha : ∀ p ∈ I, ∀ β : OrderedExp n (D - d),
      apolarPair p (MvPolynomial.esymm (Fin n) ℂ D) β = 0) :
    squarefreeLeadingFamily I ⊆ leadingSquarefreeApolar n D d := by
  exact Finset.image_subset_image (leadingIndices_mono (squarefreeImage_le_apolar I ha))


private theorem projected_leading_squarefree {n d : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) {α : OrderedExp n d}
    (hα : α ∈ leadingIndices (squarefreeImage I)) : isSquarefreeExp α := by
  obtain ⟨p, ⟨v, hv, rfl⟩, hpa, _⟩ := (mem_leadingIndices _ _).mp hα
  by_contra hs
  exact hpa (by simp [squarefreeProjection, hs])

private theorem support_injective {n d : ℕ} {α β : OrderedExp n d}
    (hα : isSquarefreeExp α) (hβ : isSquarefreeExp β)
    (h : exponentSupport α = exponentSupport β) : α = β := by
  apply Subtype.ext
  funext i
  apply Fin.ext
  have hi := Finset.ext_iff.mp h i
  simp only [exponentSupport, Finset.mem_filter, Finset.mem_univ, true_and] at hi
  have := hα i
  have := hβ i
  omega

/-- The squarefree leading family has the dimension of the projected space. -/
public theorem squarefreeLeadingFamily_card {n d : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) :
    (squarefreeLeadingFamily I).card = Module.finrank ℂ (squarefreeImage I) := by
  rw [squarefreeLeadingFamily, Finset.card_image_iff.mpr ?_,
    leadingMonomials_card_eq_finrank]
  intro α hα β hβ heq
  exact support_injective (projected_leading_squarefree I hα)
    (projected_leading_squarefree I hβ) heq

/-- All supports in the projected leading family have the prescribed degree. -/
public theorem squarefreeLeadingFamily_degree {n d : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) {S : Finset (Fin n)}
    (hS : S ∈ squarefreeLeadingFamily I) : S.card = d := by
  obtain ⟨α, hα, rfl⟩ := Finset.mem_image.mp hS
  have hs := projected_leading_squarefree I hα
  have he : (∑ i : Fin n, (α.1 i : ℕ)) = d := α.2
  have hv (i : Fin n) : (α.1 i : ℕ) = if (α.1 i : ℕ) = 1 then 1 else 0 := by
    have := hs i
    split_ifs <;> omega
  have heq : (∑ i : Fin n, (α.1 i : ℕ)) =
      ∑ i : Fin n, if (α.1 i : ℕ) = 1 then 1 else 0 :=
    Finset.sum_congr rfl (fun i _ => hv i)
  rw [heq] at he
  simpa [exponentSupport, Finset.sum_boole] using he

/-- Projecting before multiplication has the same squarefree result as
projecting after multiplication. -/
public theorem squarefreeProjection_mul {n d : ℕ} (i : Fin n)
    (p : HomogPoly (K := ℂ) n d) :
    squarefreeProjection n (d + 1) (mulCoordinate i (squarefreeProjection n d p)) =
      squarefreeProjection n (d + 1) (mulCoordinate i p) := by
  ext β
  by_cases hs : isSquarefreeExp β
  · simp only [squarefreeProjection, LinearMap.coe_mk, AddHom.coe_mk, hs, ite_true,
      mulCoordinate]
    apply Finset.sum_congr rfl
    intro α _
    by_cases he : mulExponent i α = β
    · have hα : isSquarefreeExp α := by
        intro j
        have hj := hs j
        rw [← he] at hj
        change (α.1 j : ℕ) + (if j = i then 1 else 0) ≤ 1 at hj
        omega
      simp [he, hα]
    · simp [he]
  · simp [squarefreeProjection, hs]

private theorem projected_leading_mul {n d : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d))
    (J : Submodule ℂ (HomogPoly (K := ℂ) n (d + 1))) (i : Fin n)
    (hIJ : ∀ p ∈ I, mulCoordinate i p ∈ J)
    {α : OrderedExp n d} (hα : α ∈ leadingIndices (squarefreeImage I))
    (hs : isSquarefreeExp (mulExponent i α)) :
    mulExponent i α ∈ leadingIndices (squarefreeImage J) := by
  obtain ⟨p, hp, hpa, hmax⟩ := (mem_leadingIndices _ _).mp hα
  have hmem : squarefreeProjection n (d + 1) (mulCoordinate i p) ∈ squarefreeImage J := by
    obtain ⟨v, hv, rfl⟩ := hp
    rw [squarefreeProjection_mul]
    exact ⟨mulCoordinate i v, hIJ v hv, rfl⟩
  refine (mem_leadingIndices _ _).mpr ⟨_, hmem, ?_, ?_⟩
  · rw [squarefreeProjection_apply _ _ hs, mulCoordinate_image]
    exact hpa
  · intro β hβ
    by_cases hsf : isSquarefreeExp β
    · rw [squarefreeProjection_apply _ _ hsf]
      change (∑ γ, if mulExponent i γ = β then p γ else 0) = 0
      apply Finset.sum_eq_zero
      intro γ _
      split_ifs with he
      · exact hmax γ ((mulExponent_strictMono i).lt_iff_lt.mp (he.symm ▸ hβ))
      · rfl
    · simp [squarefreeProjection, hsf]

/-- Ideal multiplication gives compatibility of the actual projected leading
families in two successive degrees. -/
public theorem squarefreeLeadingFamily_upperShadow {n d : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d))
    (J : Submodule ℂ (HomogPoly (K := ℂ) n (d + 1)))
    (hIJ : ∀ i p, p ∈ I → mulCoordinate i p ∈ J) :
    upperShadow d (squarefreeLeadingFamily I) ⊆ squarefreeLeadingFamily J := by
  intro S hS
  obtain ⟨hc, T, hT, hTS⟩ := Finset.mem_filter.mp hS
  have hSc := (Finset.mem_powersetCard.mp hc).2
  have hTc := squarefreeLeadingFamily_degree I hT
  have hne : (S \ T).Nonempty := by
    apply Finset.card_pos.mp
    rw [Finset.card_sdiff_of_subset hTS, hSc, hTc]
    omega
  obtain ⟨i, hi⟩ := hne
  obtain ⟨hiS, hiT⟩ := Finset.mem_sdiff.mp hi
  have heq : insert i T = S := by
    apply Finset.eq_of_subset_of_card_le (Finset.insert_subset hiS hTS)
    simp [hiT, hTc, hSc]
  obtain ⟨α, hα, rfl⟩ := Finset.mem_image.mp hT
  have hsf := projected_leading_squarefree I hα
  have hz : (α.1 i : ℕ) = 0 := by
    have := hsf i
    simp only [exponentSupport, Finset.mem_filter, Finset.mem_univ, true_and] at hiT
    omega
  have hmul : isSquarefreeExp (mulExponent i α) := by
    intro j
    change (α.1 j : ℕ) + (if j = i then 1 else 0) ≤ 1
    by_cases hji : j = i
    · subst j; simp [hz]
    · simp [hji, hsf j]
  have hsupp : exponentSupport (mulExponent i α) = insert i (exponentSupport α) := by
    ext j
    simp only [exponentSupport, Finset.mem_filter, Finset.mem_univ, true_and,
      Finset.mem_insert]
    change (α.1 j : ℕ) + (if j = i then 1 else 0) = 1 ↔ j = i ∨ (α.1 j : ℕ) = 1
    by_cases hji : j = i
    · subst j; simp [hz]
    · simp [hji]
  rw [← heq, ← hsupp]
  exact Finset.mem_image.mpr ⟨mulExponent i α,
    projected_leading_mul I J i (fun p hp => hIJ i p hp) hα hmul, rfl⟩


/-- Rank-nullity for the squarefree image uses the actual intersection `I ∩ Q`. -/
public theorem squarefreeImage_finrank {n d : ℕ}
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) :
    Module.finrank ℂ (squarefreeImage I) +
      Module.finrank ℂ (I ⊓ Q (K := ℂ) n d :
        Submodule ℂ (HomogPoly (K := ℂ) n d)) = Module.finrank ℂ I := by
  let f := (squarefreeProjection n d).domRestrict I
  have hk : f.ker.map I.subtype = I ⊓ Q (K := ℂ) n d := by
    ext p
    constructor
    · rintro ⟨v, hv, rfl⟩
      refine ⟨v.property, ?_⟩
      rw [← squarefreeProjection_ker]
      exact hv
    · rintro ⟨hpI, hpQ⟩
      refine ⟨⟨p, hpI⟩, ?_, rfl⟩
      change squarefreeProjection n d p = 0
      exact show p ∈ (squarefreeProjection n d).ker from
        (squarefreeProjection_ker n d).symm ▸ hpQ
  have hd := Submodule.finrank_map_subtype_eq I f.ker
  rw [hk] at hd
  have hr := f.finrank_range_add_finrank_ker
  have he : f.range = squarefreeImage I := LinearMap.range_domRestrict _ _
  rw [he, ← hd] at hr
  exact hr

/-- Exact squarefree plateau identity. Its form avoids natural subtraction. -/
public theorem squarefreeLeadingFamily_plateau {n d : ℕ} (hd : 1 ≤ d)
    (I : Submodule ℂ (HomogPoly (K := ℂ) n d)) :
    Module.finrank ℂ (Q (K := ℂ) n d ⧸ coordinateIntersection I (Q_monoms n d)) +
      Nat.choose n d =
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ I) +
        (squarefreeLeadingFamily I).card := by
  classical
  have hproj := squarefreeImage_finrank I
  have hquot := I.finrank_quotient_add_finrank
  have hqquot := (coordinateIntersection I (Q_monoms n d)).finrank_quotient_add_finrank
  have hq : Module.finrank ℂ (Q (K := ℂ) n d) = (Q_monoms n d).card := by
    rw [← leadingMonomials_card_eq_finrank, Q, leadingIndices_coordinateSpace]
  have hi : Module.finrank ℂ (coordinateIntersection I (Q_monoms n d)) =
      Module.finrank ℂ (I ⊓ Q (K := ℂ) n d :
        Submodule ℂ (HomogPoly (K := ℂ) n d)) := by
    exact (Submodule.comapSubtypeEquivOfLe
      (show I ⊓ Q (K := ℂ) n d ≤ Q (K := ℂ) n d from inf_le_right)).finrank_eq
  let : Fintype {α : OrderedExp n d // isSquarefreeExp α} :=
    Fintype.ofEquiv (KSub n d) (squarefreeExpEquivKSub hd).symm
  have e : {α : OrderedExp n d // isSquarefreeExp α} ≃ KSub n d :=
    squarefreeExpEquivKSub hd
  have hsf : Fintype.card {α : OrderedExp n d // isSquarefreeExp α} = Nat.choose n d :=
    (Fintype.card_congr e).trans (card_kSub _ _)
  have hns : (Q_monoms n d).card =
      Fintype.card {α : OrderedExp n d // ¬ isSquarefreeExp α} := by
    simp [Q_monoms, Fintype.card_subtype]
  have htotal := Fintype.card_subtype_compl
    (fun α : OrderedExp n d => isSquarefreeExp α)
  rw [hsf, ← hns] at htotal
  have hle := Fintype.card_subtype_le (fun α : OrderedExp n d => isSquarefreeExp α)
  rw [hsf] at hle
  change Module.finrank ℂ (Q (K := ℂ) n d ⧸ coordinateIntersection I (Q_monoms n d)) +
    Module.finrank ℂ (coordinateIntersection I (Q_monoms n d)) =
      Module.finrank ℂ (Q (K := ℂ) n d) at hqquot
  rw [hq, hi] at hqquot
  rw [squarefreeLeadingFamily_card]
  have hamb : Module.finrank ℂ (HomogPoly (K := ℂ) n d) =
      Fintype.card (OrderedExp n d) := by
    change Module.finrank ℂ (OrderedExp n d → ℂ) = _
    rw [Module.finrank_pi]
  rw [hamb] at hquot
  omega


private theorem orderedExp_card_mono {n a b : ℕ} (hn : 0 < n) (hab : a ≤ b) :
    Fintype.card (OrderedExp n a) ≤ Fintype.card (OrderedExp n b) := by
  induction b with
  | zero =>
    have : a = 0 := by omega
    subst a
    exact le_rfl
  | succ b ih =>
    by_cases h : a ≤ b
    · exact (ih h).trans (Fintype.card_le_of_injective
        (mulExponent (m := b) (⟨0, hn⟩ : Fin n)) (mulExponent_strictMono _).injective)
    · have : a = b + 1 := by omega
      subst a
      exact le_rfl

/-- A hypothetical counterexample to the odd bound supplies compatible actual
squarefree leading families and exact plateau identities in the needed degrees.
The containment is in the actual apolar leading family; identifying that family
with the ballot family is a separate assertion. -/
public theorem exists_odd_squarefree_leading_families {k n r : ℕ}
    (hk : 3 ≤ k) (hn : 2 * k + 1 ≤ n)
    (hb : HasBorderWaringDecompℂ (2 * k + 1) r
      (MvPolynomial.esymm (Fin n) ℂ (2 * k + 1)))
    (hr : r < Nat.choose n k + oddBorderBonus k n) :
    ∃ (F : Fin (k + 3) → Finset (Finset (Fin n)))
      (L : (m : Fin (k + 3)) → Finset (OrderedExp n m.val)),
      (∀ m, L m ⊆ Q_monoms n m.val) ∧
      (∀ (m : Fin (k + 3)) (hm : m.val + 1 ≤ k + 2) (i : Fin n)
        (α : OrderedExp n m.val), α ∈ L m →
          mulExponent i α ∈ L ⟨m.val + 1, by omega⟩) ∧
      (∀ m, F m ⊆ leadingSquarefreeApolar n (2 * k + 1) m.val) ∧
      (∀ m S, S ∈ F m → S.card = m.val) ∧
      (∀ (m : Fin (k + 3)) (hm : m.val + 1 ≤ k + 2),
        upperShadow m.val (F m) ⊆ F ⟨m.val + 1, by omega⟩) ∧
      (∀ (m : Fin (k + 3)), k ≤ m.val →
        (Q_monoms n m.val \ L m).card + Nat.choose n m.val = r + (F m).card) := by
  classical
  obtain ⟨I, L, hI, hdim, ha, hL, hmul, _, hM, _⟩ :=
    exists_exactHilbert_initial_Q_monomial_ideal (D := k + 2) hb
  refine ⟨fun m => squarefreeLeadingFamily (I m), L, hL, hmul, ?_, ?_, ?_, ?_⟩
  · intro m
    exact squarefreeLeadingFamily_subset_apolar (I m) (ha m (by have := m.isLt; omega))
  · intro m S hS
    exact squarefreeLeadingFamily_degree (I m) hS
  · intro m hm
    exact squarefreeLeadingFamily_upperShadow _ _ (fun i p hp => hI m hm i p hp)
  · intro m hm
    have hsmall : r ≤ Fintype.card (OrderedExp n m.val) := by
      exact (Nat.le_of_lt hr).trans ((odd_theorem_le_dim_Sk hk hn).trans
        (orderedExp_card_mono (by omega) hm))
    rw [hM]
    have hid := squarefreeLeadingFamily_plateau (by omega : 1 ≤ m.val) (I m)
    rw [hdim, Nat.min_eq_left hsmall] at hid
    exact hid

end WaringEsymm4







