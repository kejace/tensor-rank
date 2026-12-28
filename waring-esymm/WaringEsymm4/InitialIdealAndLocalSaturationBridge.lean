module

public import WaringEsymm4.SexticNineUnconditional94

/-!
# Global initial exponents and local saturation

The exponent set below uses the existing ordered homogeneous coefficient
spaces, degree by degree. In particular no new monomial order is chosen.
The Q survivor layers retain their exact quotient dimensions. For the two
surviving profiles, high survivors compress injectively into the degree-six
cutoff saturation complement, giving the unconditional profile exclusions.
-/

@[expose] public section
namespace WaringEsymm4.InitialIdealAndLocalSaturationBridge
open MvPolynomial BorderApolarity QModule QuinticExact78910
open FormulaFourProfileCapacity SexticNineUnconditional94

/-- Forget the bounded coordinates of an ordered homogeneous exponent. -/
def exponentVector {n d : ℕ} (a : OrderedExp n d) : Monomial n :=
  fun i => (a.val i).val

/-- The degree of a homogeneous exponent is preserved on forgetting bounds. -/
theorem exponentVector_degree {n d : ℕ} (a : OrderedExp n d) :
    degree (exponentVector a) = d := a.property

/-- Forgetting coordinate bounds is injective within a degree. -/
theorem exponentVector_injective {n d : ℕ} :
    Function.Injective (exponentVector (n := n) (d := d)) := by
  intro a b h
  apply Subtype.ext
  funext i
  exact Fin.ext (congrFun h i)

/-- Global initial exponents of a full homogeneous family. -/
def initialExponents {n : ℕ}
    (I : (d : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n d)) : Set (Monomial n) :=
  {u | ∃ d, ∃ a ∈ leadingIndices (I d), exponentVector a = u}

/-- Membership in a fixed degree recovers precisely the original leading set. -/
theorem exponentVector_mem_initialExponents {n d : ℕ}
    (I : (d : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n d))
    (a : OrderedExp n d) :
    exponentVector a ∈ initialExponents I ↔ a ∈ leadingIndices (I d) := by
  constructor
  · rintro ⟨e, b, hb, he⟩
    have hed : e = d := by
      simpa only [exponentVector_degree] using congrArg degree he
    subst e
    exact exponentVector_injective he ▸ hb
  · intro ha
    exact ⟨d, a, ha, rfl⟩

/-- Encode an unbounded exponent vector in its own degree. -/
def orderedVector {n : ℕ} (u : Monomial n) : OrderedExp n (degree u) :=
  ⟨fun i => ⟨u i, by
    have hi : u i ≤ degree u :=
      Finset.single_le_sum (fun j _ => Nat.zero_le (u j)) (Finset.mem_univ i)
    omega⟩, rfl⟩

/-- Multiplication compatibility for the actual full graded family. -/
theorem full_leading_mul {n m k : ℕ}
    (I : (d : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n d))
    (hI : IsFullGradedIdeal I) (a : OrderedExp n k)
    {b : OrderedExp n m} (hb : b ∈ leadingIndices (I m)) :
    addExpTo rfl a b ∈ leadingIndices (I (m + k)) := by
  apply leadingIndices_mulMonomialTo rfl a (I m) (I (m + k)) _ hb
  intro p hp
  exact mulMonomialTo_mem_of_isGradedIdeal
    (I := fun j : Fin (m + k + 1) => I j.val)
    (fun j _ i q hq => hI j.val i q hq) rfl le_rfl a hp

/-- The degreewise initial exponent set is closed under monomial divisibility. -/
theorem globalInitialExponents_upperClosed {n : ℕ}
    (I : (d : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n d))
    (hI : IsFullGradedIdeal I) : UpperClosed (initialExponents I) := by
  rintro u v ⟨d, a, ha, rfl⟩ huv
  let w : Monomial n := fun i => v i - exponentVector a i
  have hm := full_leading_mul I hI (orderedVector w) ha
  refine ⟨d + degree w, addExpTo rfl (orderedVector w) a, hm, ?_⟩
  funext i
  change exponentVector a i + (v i - exponentVector a i) = v i
  exact Nat.add_sub_of_le (huv i)

/-- The homogeneous intersection with the square ideal. -/
noncomputable def qIntersection {n : ℕ}
    (I : (d : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n d))
    (d : ℕ) : Submodule ℂ (HomogPoly (K := ℂ) n d) := I d ⊓ Q n d

/-- Intersecting a full ideal with Q preserves gradedness. -/
theorem qIntersection_graded {n : ℕ}
    (I : (d : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n d))
    (hI : IsFullGradedIdeal I) : IsFullGradedIdeal (qIntersection I) := by
  intro d i p hp
  exact ⟨hI d i p hp.1, Q_mulCoordinate i p hp.2⟩

/-- The initial exponents used for the Q-module dimensions. -/
noncomputable def initialQExponents {n r : ℕ} (S : SaturatedTheoremKData n r) : Set (Monomial n) :=
  initialExponents (qIntersection S.fullI)

/-- The Q initial exponents form one global monomial ideal. -/
theorem initialQExponents_upperClosed {n r : ℕ} (S : SaturatedTheoremKData n r) :
    UpperClosed (initialQExponents S) :=
  globalInitialExponents_upperClosed _ (qIntersection_graded _ S.fullGraded)

/-- Nonsquarefreeness is unchanged on forgetting coordinate bounds. -/
theorem exponentVector_inQ {n d : ℕ} (a : OrderedExp n d) :
    (∃ i, 2 ≤ exponentVector a i) ↔ ¬ isSquarefreeExp a := by
  simp only [isSquarefreeExp, exponentVector, not_forall, not_le]
  exact exists_congr (fun i => by omega)

/-- The finite global survivor layer is the image of the sealed leading-index layer. -/
theorem initialQ_survivor_layer {n r : ℕ} (S : SaturatedTheoremKData n r) (d : ℕ) :
    ((survivors (fullLayer n d) (initialQExponents S)).filter
      (fun m => ∃ i, 2 ≤ m i)) =
    (Q_monoms n d \ leadingIndices (S.fullI d ⊓ Q n d)).image exponentVector := by
  classical
  ext u
  constructor
  · intro hu
    obtain ⟨hu, hQ⟩ := Finset.mem_filter.mp hu
    obtain ⟨hd, hnot⟩ := Finset.mem_filter.mp hu
    have hd' := mem_fullLayer.mp hd
    let a : OrderedExp n d := ⟨fun i => ⟨u i, by
      have hi : u i ≤ degree u :=
        Finset.single_le_sum (fun j _ => Nat.zero_le (u j)) (Finset.mem_univ i)
      omega⟩, hd'⟩
    have ha : exponentVector a = u := rfl
    apply Finset.mem_image.mpr
    refine ⟨a, Finset.mem_sdiff.mpr ⟨?_, ?_⟩, ha⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, (exponentVector_inQ a).mp hQ⟩
    · intro hm
      exact hnot ⟨d, a, hm, ha⟩
  · intro hu
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨hQ, hnot⟩ := Finset.mem_sdiff.mp ha
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_filter.mpr ⟨mem_fullLayer.mpr (exponentVector_degree a), ?_⟩, ?_⟩
    · exact fun h => hnot ((exponentVector_mem_initialExponents _ a).mp h)
    · exact (exponentVector_inQ a).mpr (Finset.mem_filter.mp hQ).2

/-- Exact Q-module dimensions in every degree for the global initial ideal. -/
theorem initialQ_survivors_eq_moduleDimension {r : ℕ}
    (S : SaturatedTheoremKData 9 r) (d : ℕ) :
    ((survivors (fullLayer 9 d) (initialQExponents S)).filter
      (fun m => ∃ i, 2 ≤ m i)).card = moduleDimension S d := by
  rw [initialQ_survivor_layer, Finset.card_image_of_injective _ exponentVector_injective]
  exact extracted_initial_survivors S d

/-- Formula (4) for the actual extracted module, with no capacity premise. -/
theorem extracted_profileCapacity_bound {r : ℕ}
    (S : SaturatedTheoremKData 9 r) (d : ℕ) :
    moduleDimension S d ≤
      SexticNineGe94.profileCapacity d (rowProfile (initialQExponents S)) := by
  rw [← initialQ_survivors_eq_moduleDimension S d]
  exact card_nonSquarefree_survivors_le_profileCapacity_nine _
    (initialQExponents_upperClosed S)

/-- Every distinguished-square cubic has degree three. -/
theorem rowCubic_degree {n : ℕ} (i j : Fin n) : degree (rowCubic i j) = 3 := by
  classical
  simp [degree, rowCubic, Finset.sum_add_distrib]

/-- A nonsquarefree cubic has a unique row and target. -/
theorem rowCubic_injective {n : ℕ} :
    Function.Injective (fun p : Fin n × Fin n => rowCubic p.1 p.2) := by
  rintro ⟨i, j⟩ ⟨k, l⟩ h
  have hik : i = k := by
    have he := congrFun h i
    dsimp [rowCubic] at he
    split_ifs at he <;> omega
  subst k
  have hjl : j = l := by
    have he := congrFun h j
    dsimp [rowCubic] at he
    split_ifs at he <;> omega
  exact Prod.ext rfl hjl

/-- Sorting the labels does not change the sum of the row sizes. -/
theorem rowProfile_sum_eq {n : ℕ} (L : Set (Monomial n)) :
    (rowProfile L).sum = ∑ i, rowSize L i := by
  classical
  have h := (List.mergeSort_perm (List.finRange n)
    (fun i j => decide (rowSize L j ≤ rowSize L i))).map (rowSize L)
  change ((rowOrder L).map (rowSize L)).sum = _
  unfold rowOrder
  rw [h.sum_eq, ← List.sum_toFinset _ (List.nodup_finRange n)]
  simp

/-- Cubic row sizes count exactly the nonsquarefree cubic survivors. -/
theorem rowProfile_sum_eq_cubic_survivors {n : ℕ} (L : Set (Monomial n)) :
    (rowProfile L).sum =
      ((survivors (fullLayer n 3) L).filter (fun m => ∃ i, 2 ≤ m i)).card := by
  classical
  rw [rowProfile_sum_eq]
  let T := Finset.univ.sigma (rowSet L)
  have hc : T.card = ∑ i, rowSize L i := by simp [T, rowSize]
  rw [← hc]
  apply Finset.card_bij (fun p _ => rowCubic p.1 p.2)
  · intro p hp
    have hp' := (Finset.mem_filter.mp (Finset.mem_sigma.mp hp).2).2
    exact Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr
      ⟨mem_fullLayer.mpr (rowCubic_degree _ _), hp'⟩,
      ⟨p.1, by simp only [rowCubic, ite_true]; omega⟩⟩
  · intro p _ q _ hpq
    have h := rowCubic_injective (a₁ := (p.1, p.2)) (a₂ := (q.1, q.2)) hpq
    exact Sigma.ext (congrArg Prod.fst h) (by simpa using congrArg Prod.snd h)
  · intro u hu
    obtain ⟨hu, i, hi⟩ := Finset.mem_filter.mp hu
    obtain ⟨hd, hnot⟩ := Finset.mem_filter.mp hu
    have hd' := mem_fullLayer.mp hd
    obtain ⟨j, hj⟩ := exists_arc_divisor u (by omega) i hi
    have he : rowCubic i j = u :=
      eq_of_le_of_degree_eq hj ((rowCubic_degree i j).trans hd'.symm)
    refine ⟨⟨i, j⟩, Finset.mem_sigma.mpr ⟨Finset.mem_univ _, ?_⟩, he⟩
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, he ▸ hnot⟩

/-- The cubic profile has exactly the extracted Q-module dimension. -/
theorem initialQ_rowProfile_sum {r : ℕ} (S : SaturatedTheoremKData 9 r) :
    (rowProfile (initialQExponents S)).sum = moduleDimension S 3 := by
  rw [rowProfile_sum_eq_cubic_survivors, initialQ_survivors_eq_moduleDimension]

/-- Full homogeneous survivor layers retain the Hilbert function. -/
theorem initial_survivors_eq_hilbert {n d : ℕ}
    (I : (e : ℕ) → Submodule ℂ (HomogPoly (K := ℂ) n e)) :
    (survivors (fullLayer n d) (initialExponents I)).card =
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ I d) := by
  classical
  have he : survivors (fullLayer n d) (initialExponents I) =
      (Finset.univ \ leadingIndices (I d)).image exponentVector := by
    ext u
    constructor
    · intro hu
      obtain ⟨hd, hnot⟩ := Finset.mem_filter.mp hu
      obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hd
      exact Finset.mem_image.mpr ⟨a, Finset.mem_sdiff.mpr
        ⟨Finset.mem_univ _, fun h => hnot ⟨d, a, h, rfl⟩⟩, rfl⟩
    · intro hu
      obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hu
      exact Finset.mem_filter.mpr ⟨mem_fullLayer.mpr (exponentVector_degree a),
        fun h => (Finset.mem_sdiff.mp ha).2
          ((exponentVector_mem_initialExponents I a).mp h)⟩
  rw [he, Finset.card_image_of_injective _ exponentVector_injective]
  have hq := (I d).finrank_quotient_add_finrank
  rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
    leadingMonomials_card_eq_finrank]
  have hv : Module.finrank ℂ (HomogPoly (K := ℂ) n d) =
      Fintype.card (OrderedExp n d) := by simp [HomogPoly]
  rw [hv] at hq
  exact Nat.sub_eq_of_eq_add hq.symm

/-- Cubic initial membership is the same before and after intersection with Q. -/
theorem cubic_initialQ_iff {r : ℕ} (S : SaturatedTheoremKData 9 r)
    (u : Monomial 9) (hd : degree u = 3) :
    u ∈ initialQExponents S ↔ u ∈ initialExponents S.fullI := by
  have he : qIntersection S.fullI 3 = S.fullI 3 :=
    inf_eq_left.mpr (extracted_cubic_le_Q S)
  constructor
  · rintro ⟨d, a, ha, rfl⟩
    exact ⟨d, a, leadingIndices_mono inf_le_left ha, rfl⟩
  · rintro ⟨d, a, ha, rfl⟩
    have hd' : d = 3 := (exponentVector_degree a).symm.trans hd
    subst d
    exact ⟨3, a, he.symm ▸ ha, rfl⟩

/-- In particular the full and Q initial ideals have identical cubic profiles. -/
theorem rowProfile_initialQ_eq {r : ℕ} (S : SaturatedTheoremKData 9 r) :
    rowProfile (initialQExponents S) = rowProfile (initialExponents S.fullI) := by
  have hrow : rowSet (initialQExponents S) = rowSet (initialExponents S.fullI) := by
    funext i
    ext j
    simp only [rowSet, Finset.mem_filter, Finset.mem_univ, true_and]
    exact not_congr (cubic_initialQ_iff S _ (rowCubic_degree i j))
  have hs : rowSize (initialQExponents S) = rowSize (initialExponents S.fullI) := by
    funext i
    simp only [rowSize, hrow]
  simp only [rowProfile, rowOrder, hs]

/-- Dehomogenization at a coordinate point. -/
def dehom (a : Fin 9) (u : Monomial 9) : Monomial 9 :=
  fun i => if i = a then 0 else u i

/-- Splitting off the exponent in the homogenizing variable. -/
theorem degree_dehom (a : Fin 9) (u : Monomial 9) :
    degree (dehom a u) + u a = degree u := by
  classical
  have he : u = fun i => dehom a u i + if i = a then u a else 0 := by
    funext i
    by_cases hi : i = a <;> simp [dehom, hi]
  conv_rhs => rw [he]
  simp [degree, Finset.sum_add_distrib]

/-- A sufficiently long surviving ray avoids every forbidden local cubic. -/
theorem dehom_localStandard (L : Set (Monomial 9)) (hL : UpperClosed L)
    (a : Fin 9) (u : Monomial 9) (hu : u ∉ L) (ha : 3 ≤ u a) :
    SexticNineGe94.LocalStandard (rowSet L) a (dehom a u) := by
  classical
  refine ⟨by simp [dehom], ?_⟩
  intro i j hj hdiv
  have hc : rowCubic i j ∈ L := by simpa [rowSet] using hj
  apply hu (hL hc ?_)
  intro k
  by_cases hk : k = a
  · subst k
    dsimp [rowCubic]
    split_ifs <;> omega
  · simpa [rowCubic, SexticNineGe94.localCubic, dehom, hk] using hdiv k

/-- The two profiles give exactly the local shapes needed for interpolation. -/
theorem profile_local_shapes (L : Set (Monomial 9))
    (hp : rowProfile L = [9, 0, 0, 0, 0, 0, 0, 0, 0] ∨
      rowProfile L = [8, 1, 0, 0, 0, 0, 0, 0, 0]) :
    ∃ a b : Fin 9, a ≠ b ∧ ∀ c u,
      SexticNineGe94.LocalStandard (rowSet L) c u →
      (c = a ∧ ((∀ i, u i ≤ 1) ∨ u = SexticNineGe94.isolatedSquare b)) ∨
      (c = b ∧ u = 0) := by
  classical
  have hsum : ∑ i, rowSize L i = 9 := by
    rw [← rowProfile_sum_eq]
    rcases hp with hp | hp <;> rw [hp] <;> decide
  rcases hp with hp | hp
  · obtain ⟨a, _, ha⟩ := List.mem_map.mp
      (show 9 ∈ rowProfile L by rw [hp]; simp)
    obtain ⟨b, hba⟩ := exists_ne a
    have hempty : ∀ i, i ≠ a → rowSet L i = ∅ := by
      intro i hi
      have hle : rowSize L a + rowSize L i ≤ 9 := by
        calc
          _ = ∑ j ∈ ({a, i} : Finset (Fin 9)), rowSize L j := by simp [Ne.symm hi]
          _ ≤ ∑ j, rowSize L j := Finset.sum_le_sum_of_subset (by simp)
          _ = 9 := hsum
      exact Finset.card_eq_zero.mp (by change rowSize L i = 0; omega)
    refine ⟨a, b, Ne.symm hba, ?_⟩
    intro c u hu
    by_cases hc : c = a
    · subst c
      exact Or.inl ⟨rfl, Or.inl (SexticNineGe94.full_row_local_squarefree _ a hempty u hu)⟩
    · exact (SexticNineGe94.empty_row_no_local_standard _ c (hempty c hc) u hu).elim
  · obtain ⟨a, _, ha⟩ := List.mem_map.mp
      (show 8 ∈ rowProfile L by rw [hp]; simp)
    obtain ⟨b, _, hb⟩ := List.mem_map.mp
      (show 1 ∈ rowProfile L by rw [hp]; simp)
    have hab : a ≠ b := by intro h; subst b; omega
    obtain ⟨j, hj⟩ := Finset.card_eq_one.mp hb
    have hempty : ∀ i, i ≠ a → i ≠ b → rowSet L i = ∅ := by
      intro i hia hib
      have hle : rowSize L a + rowSize L b + rowSize L i ≤ 9 := by
        calc
          _ = ∑ k ∈ ({a, b, i} : Finset (Fin 9)), rowSize L k := by
            simp [hab, Ne.symm hia, Ne.symm hib, Nat.add_assoc]
          _ ≤ ∑ k, rowSize L k := Finset.sum_le_sum_of_subset (by simp)
          _ = 9 := hsum
      exact Finset.card_eq_zero.mp (by change rowSize L i = 0; omega)
    refine ⟨a, b, hab, ?_⟩
    intro c u hu
    by_cases hca : c = a
    · subst c
      exact Or.inl ⟨rfl, SexticNineGe94.eight_one_local_shape _ a b j hab hj hempty u hu⟩
    · by_cases hcb : c = b
      · subst c
        exact Or.inr ⟨rfl, (SexticNineGe94.singleton_row_local_field _ b j hj u hu).2⟩
      · exact (SexticNineGe94.empty_row_no_local_standard _ c (hempty c hca hcb) u hu).elim

/-- A long surviving ray has complementary degree at most six. -/
theorem ray_complement_degree_le_six (L : Set (Monomial 9)) (hL : UpperClosed L)
    (hsmall : (survivors (fullLayer 9 7) L).card ≤ 93)
    (a b : Fin 9) (u : Monomial 9) (hu : u ∉ L) (ha : 7 ≤ u a)
    (hshape : (∀ i, dehom a u i ≤ 1) ∨
      dehom a u = SexticNineGe94.isolatedSquare b) : degree (dehom a u) ≤ 6 := by
  rcases hshape with hs | hs
  · have ho : ∀ i, i ≠ a → u i ≤ 1 := by
      intro i hi
      simpa [dehom, hi] using hs i
    have hc := SexticEightGe66.otherSupport_card_le_six L hL a u hu ha (by omega)
    have hd := degree_eq_remaining_add_support a u ho
    have he := degree_dehom a u
    omega
  · rw [hs]
    simp [degree, SexticNineGe94.isolatedSquare]

/-- Pure powers used for the possible second coordinate point. -/
def pure (a : Fin 9) (d : ℕ) : Monomial 9 := fun i => if i = a then d else 0

/-- At high degree every survivor belongs to one of the two explicit rays. -/
theorem high_survivor_shape (L : Set (Monomial 9)) (hL : UpperClosed L)
    (hsmall : (survivors (fullLayer 9 7) L).card ≤ 93)
    (a b : Fin 9) (hab : a ≠ b)
    (hloc : ∀ c v, SexticNineGe94.LocalStandard (rowSet L) c v →
      (c = a ∧ ((∀ i, v i ≤ 1) ∨ v = SexticNineGe94.isolatedSquare b)) ∨
      (c = b ∧ v = 0))
    {D : ℕ} (hD : 54 < D) (u : Monomial 9) (hu : u ∉ L) (hd : degree u = D) :
    (degree (dehom a u) ≤ 6 ∧ u b ≤ 2) ∨ u = pure b D := by
  classical
  obtain ⟨c, hc⟩ : ∃ c, 7 ≤ u c := by
    by_contra hn
    have hle : degree u ≤ 9 * 6 := by
      calc
        _ ≤ ∑ _ : Fin 9, 6 := Finset.sum_le_sum (fun i _ => by have := not_exists.mp hn i; omega)
        _ = _ := by simp
    omega
  rcases hloc c (dehom c u) (dehom_localStandard L hL c u hu (by omega)) with
    ⟨hca, hs⟩ | ⟨hcb, hz⟩
  · subst c
    left
    refine ⟨ray_complement_degree_le_six L hL hsmall a b u hu hc hs, ?_⟩
    rcases hs with hs | hs
    · have := hs b
      simp only [dehom, hab.symm, ite_false] at this
      omega
    · have he := congrFun hs b
      simpa [dehom, hab.symm, SexticNineGe94.isolatedSquare] using he.le
  · subst c
    right
    have he := degree_dehom b u
    have hub : u b = D := by simpa [hz, degree] using he.trans hd
    funext i
    by_cases hi : i = b
    · subst i; simp [pure, hub]
    · have hh := congrFun hz i
      simpa [pure, dehom, hi] using hh

/-- Compress a high survivor onto its degree-six local interpolation monomial. -/
noncomputable def compress (a b : Fin 9) (D : ℕ) (u : Monomial 9) : Monomial 9 := by
  classical
  exact if u = pure b D then pure b 6 else
    SexticNineGe94.homogenizeSix a (dehom a u)

/-- Compression preserves the ray, and separates the possible second point. -/
theorem compress_spec (a b : Fin 9) (hab : a ≠ b) {D : ℕ} (hD : 6 ≤ D)
    (u : Monomial 9) (hd : degree u = D)
    (hs : (degree (dehom a u) ≤ 6 ∧ u b ≤ 2) ∨ u = pure b D) :
    ∃ c, degree (compress a b D u) = 6 ∧
      (∀ i, u i = compress a b D u i + if i = c then D - 6 else 0) ∧
      ((c = a ∧ compress a b D u b ≤ 2) ∨
        (c = b ∧ compress a b D u = pure b 6)) := by
  classical
  by_cases hp : u = pure b D
  · refine ⟨b, ?_, ?_, Or.inr ⟨rfl, ?_⟩⟩
    · simp [compress, hp, degree, pure]
    · intro i
      simp only [compress, hp, ite_true, pure]
      split_ifs <;> omega
    · simp [compress, hp]
  · have hh : degree (dehom a u) ≤ 6 ∧ u b ≤ 2 := hs.resolve_right hp
    have he := degree_dehom a u
    refine ⟨a, ?_, ?_, Or.inl ⟨rfl, ?_⟩⟩
    · simpa [compress, hp] using SexticNineGe94.homogenizeSix_degree a (dehom a u) hh.1
    · intro i
      by_cases hi : i = a
      · subst i
        simp only [compress, hp, ite_false, SexticNineGe94.homogenizeSix,
          dehom, ite_true, zero_add]
        omega
      · simp [compress, hp, SexticNineGe94.homogenizeSix, dehom, hi]
    · simpa [compress, hp, SexticNineGe94.homogenizeSix, dehom, hab.symm] using hh.2

/-- Compression is injective on high survivors of either local shape. -/
theorem compress_injOn (a b : Fin 9) (hab : a ≠ b) {D : ℕ} (hD : 6 ≤ D)
    (T : Finset (Monomial 9))
    (hT : ∀ u ∈ T, degree u = D ∧
      ((degree (dehom a u) ≤ 6 ∧ u b ≤ 2) ∨ u = pure b D)) :
    Set.InjOn (compress a b D) T := by
  intro u hu v hv he
  obtain ⟨c, _, hcu, hcl⟩ := compress_spec a b hab hD u (hT u hu).1 (hT u hu).2
  obtain ⟨e, _, hev, hel⟩ := compress_spec a b hab hD v (hT v hv).1 (hT v hv).2
  have hce : c = e := by
    rcases hcl with ⟨hc, hcb⟩ | ⟨hc, hcp⟩ <;>
      rcases hel with ⟨he', heb⟩ | ⟨he', hep⟩
    · exact hc.trans he'.symm
    · have hh := congrFun he b
      rw [hep] at hh
      simp only [pure, ite_true] at hh
      omega
    · have hh := congrFun he b
      rw [hcp] at hh
      simp only [pure, ite_true] at hh
      omega
    · exact hc.trans he'.symm
  subst e
  funext i
  have hh := congrFun he i
  have hu' := hcu i
  have hv' := hev i
  omega

/-- A ray-preserving compression lands in the cutoff saturation complement. -/
theorem compression_image_subset {n N d D : ℕ} (hdN : d ≤ N) (hND : N ≤ D)
    (top : Finset (OrderedExp n N)) (T : Finset (Monomial n))
    (C : Monomial n → Monomial n)
    (hdata : ∀ u ∈ T, ∃ c : Fin n, degree (C u) = d ∧
      ∀ i, u i = C u i + if i = c then D - d else 0)
    (havoid : ∀ u ∈ T, ∀ v : OrderedExp n N,
      exponentVector v ≤ u → v ∉ top) :
    T.image C ⊆ (Finset.univ \ monomSatAt top ⟨d, Nat.lt_succ_of_le hdN⟩).image
      exponentVector := by
  classical
  have hsum : d + (N - d) = N := Nat.add_sub_of_le hdN
  have hsub : N - d ≤ D - d := Nat.sub_le_sub_right hND d
  refine Finset.image_subset_iff.mpr ?_
  intro u hu
  obtain ⟨c, hd, hrec⟩ := hdata u hu
  let v : OrderedExp n d := ⟨fun i => ⟨C u i, by
    have hi : C u i ≤ degree (C u) :=
      Finset.single_le_sum (fun j _ => Nat.zero_le _) (Finset.mem_univ i)
    exact Nat.lt_succ_of_le (hi.trans hd.le)⟩, hd⟩
  refine Finset.mem_image.mpr ⟨v, ?_, rfl⟩
  simp only [Finset.mem_sdiff, Finset.mem_univ, true_and]
  intro hm
  let α : OrderedExp n (N - d) := ⟨fun i => ⟨if i = c then N - d else 0, by
    split_ifs <;> omega⟩, by simp⟩
  have hm' := (mem_monomSatAt top ⟨d, Nat.lt_succ_of_le hdN⟩ v).mp hm α
  apply havoid u hu (addExpTo hsum α v) ?_ hm'
  intro i
  change C u i + (if i = c then N - d else 0) ≤ u i
  rw [hrec i]
  split_ifs
  · exact Nat.add_le_add_left hsub _
  · exact le_rfl

/-- Local-to-global saturation in degree six for both surviving cubic profiles. -/
theorem monomSatAt_six_ge_rank_of_profile_9_or_81 {r : ℕ}
    (S : SaturatedTheoremKData 9 r) (hr : r ≤ 93)
    (hp : rowProfile (initialQExponents S) = [9, 0, 0, 0, 0, 0, 0, 0, 0] ∨
      rowProfile (initialQExponents S) = [8, 1, 0, 0, 0, 0, 0, 0, 0]) :
    r ≤ (Finset.univ \ monomSatAt (leadingIndices (degPiece S.I S.N le_rfl))
      ⟨6, by have := S.hN; omega⟩).card := by
  classical
  have hN := S.hN
  let L := initialExponents S.fullI
  have hL : UpperClosed L := globalInitialExponents_upperClosed _ S.fullGraded
  have hsmall : (survivors (fullLayer 9 7) L).card ≤ 93 := by
    rw [initial_survivors_eq_hilbert, S.hilbert]
    exact (min_le_left _ _).trans hr
  obtain ⟨a, b, hab, hloc⟩ := profile_local_shapes L (by
    simpa only [rowProfile_initialQ_eq] using hp)
  let D := S.N + 64
  have hD6 : 6 ≤ D := by dsimp [D]; omega
  have hD54 : 54 < D := by dsimp [D]; omega
  let T := survivors (fullLayer 9 D) L
  have hT : ∀ u ∈ T, degree u = D ∧
      ((degree (dehom a u) ≤ 6 ∧ u b ≤ 2) ∨ u = pure b D) := by
    intro u hu
    obtain ⟨hd, hn⟩ := Finset.mem_filter.mp hu
    have hd' := mem_fullLayer.mp hd
    exact ⟨hd', high_survivor_shape L hL hsmall a b hab hloc hD54 u hn hd'⟩
  let K : Finset (OrderedExp 9 6) := Finset.univ \ monomSatAt (leadingIndices (degPiece S.I S.N le_rfl))
    (⟨6, by have := S.hN; omega⟩ : Fin (S.N + 1))
  have hsub : T.image (compress a b D) ⊆ K.image exponentVector := by
    refine compression_image_subset S.hN (show S.N ≤ D by dsimp [D]; omega)
      (leadingIndices (degPiece S.I S.N le_rfl)) T (compress a b D) ?_ ?_
    · intro u hu
      obtain ⟨c, hd, hrec, _⟩ := compress_spec a b hab hD6 u (hT u hu).1 (hT u hu).2
      exact ⟨c, hd, hrec⟩
    · intro u hu v hdiv hv
      exact (Finset.mem_filter.mp hu).2 (hL ⟨S.N, v, hv, rfl⟩ hdiv)
  have hc := Finset.card_le_card hsub
  rw [Finset.card_image_of_injOn (compress_injOn a b hab (D := D) hD6 T hT),
    Finset.card_image_of_injective _ exponentVector_injective] at hc
  have ht : T.card = r := by
    rw [initial_survivors_eq_hilbert]
    exact extracted_hilbert_eq_rank S hr ((by decide : 3 ≤ 6).trans hD6)
  simpa only [ht] using hc

/-- Both surviving profiles are excluded by the sealed saturation transfer. -/
theorem extracted_exclusion_of_profile_9_or_81 {r : ℕ}
    (S : SaturatedTheoremKData 9 r) (hr : r ≤ 93)
    (hp : rowProfile (initialQExponents S) = [9, 0, 0, 0, 0, 0, 0, 0, 0] ∨
      rowProfile (initialQExponents S) = [8, 1, 0, 0, 0, 0, 0, 0, 0]) : False := by
  exact extracted_exclusion_of_monomial_bound S hr
    (monomSatAt_six_ge_rank_of_profile_9_or_81 S hr hp)

/-- Exact Q-module count in arbitrary ambient dimension. -/
theorem initialQ_survivors_eq_finrank {n r : ℕ}
    (S : SaturatedTheoremKData n r) (d : ℕ) :
    ((survivors (fullLayer n d) (initialQExponents S)).filter
      (fun m => ∃ i, 2 ≤ m i)).card =
      Module.finrank ℂ (Q (K := ℂ) n d ⧸ (S.fullI d).comap (Q n d).subtype) := by
  classical
  rw [initialQ_survivor_layer, Finset.card_image_of_injective _ exponentVector_injective]
  have he : coordinateIntersection (S.fullI d) (Q_monoms n d) =
      (S.fullI d).comap (Q (K := ℂ) n d).subtype := by
    change (S.fullI d ⊓ Q (K := ℂ) n d).comap (Q n d).subtype = _
    ext p
    exact and_iff_left p.property
  have h := initial_intersection_survivors (S.fullI d) (Q_monoms n d)
  change (Q_monoms n d \ leadingIndices (S.fullI d ⊓ Q n d)).card =
    Module.finrank ℂ (Q (K := ℂ) n d ⧸ coordinateIntersection (S.fullI d) (Q_monoms n d)) at h
  rw [he] at h
  exact h


end WaringEsymm4.InitialIdealAndLocalSaturationBridge
