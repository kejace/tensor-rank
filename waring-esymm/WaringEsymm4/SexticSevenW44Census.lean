module

public import WaringEsymm4.SexticSevenGe46Theorem
public import WaringEsymm4.InitialIdealAndLocalSaturationBridge
public import WaringEsymm4.SexticSevenFiveCellsKill

/-!
# W44: full-row census to the five open cells

Arcs represent cubics with a distinguished square. Removing a full row
leaves three arcs. In the absence of coordinate lines, local standards have
degree at most six, and at most two away from the full-row point. Compressing
high-degree survivors injectively into degree six gives the sealed saturation
contradiction. A surviving line fixes two extra arcs; the remaining arc has
precisely five types up to permutation. The monomial complement then puts the
actual cubic ideal into one of the five open cells. No graph census is needed.
-/

@[expose] public section
namespace WaringEsymm4.SexticSevenW44Census
open Finset BorderApolarity QModule QuinticExact78910
open FormulaFourProfileCapacity InitialIdealAndLocalSaturationBridge
open SexticSevenGe46Theorem SexticSevenCellSwitchingCore

/-- The arcs outside the distinguished full row. -/
def extras (G : Finset W44Arc) (o : Fin 7) : Finset W44Arc :=
  G.filter fun e => e.1 ≠ o

/-- All four binary cubics survive along a coordinate line. -/
def HasLine (G : Finset W44Arc) (a b : Fin 7) : Prop :=
  a ≠ b ∧ (a,a) ∈ G ∧ (a,b) ∈ G ∧ (b,a) ∈ G ∧ (b,b) ∈ G

/-- Dehomogenized cubic at a coordinate point. -/
def localCubic (a i j : Fin 7) : Monomial 7 :=
  fun k => if k = a then 0 else (if k = i then 2 else 0) + if k = j then 1 else 0

/-- A standard local monomial requires every dividing cubic to survive. -/
def LocalStandard (G : Finset W44Arc) (a : Fin 7) (u : Monomial 7) : Prop :=
  u a = 0 ∧ ∀ i j, localCubic a i j ≤ u → (i,j) ∈ G

/-- Four distinct arcs cannot fit outside a full row. -/
theorem line_meets_full_row (G : Finset W44Arc) (o a b : Fin 7)
    (hthree : (extras G o).card = 3) (hline : HasLine G a b) :
    a = o ∨ b = o := by
  classical
  by_contra! hn
  have hsub : ({(a,a), (a,b), (b,a), (b,b)} : Finset W44Arc) ⊆ extras G o := by
    intro e he
    simp only [mem_insert, mem_singleton] at he
    rcases he with rfl | rfl | rfl | rfl <;>
      simp [extras, hn, hline.2.1, hline.2.2.1, hline.2.2.2.1, hline.2.2.2.2]
  have hc := card_le_card hsub
  have hf : ({(a,a), (a,b), (b,a), (b,b)} : Finset W44Arc).card = 4 := by
    simp [hline.1, Ne.symm hline.1]
  omega

/-- With a full row, a line is precisely a return arc and a loop. -/
theorem line_at_full_row_iff (G : Finset W44Arc) (o a : Fin 7)
    (hrow : ∀ j, (o,j) ∈ G) (ha : o ≠ a) :
    HasLine G o a ↔ (a,o) ∈ G ∧ (a,a) ∈ G := by
  simp [HasLine, ha, hrow]

/-- Absence of the return-and-loop pattern excludes every coordinate line. -/
theorem no_line_of_no_return_loop (G : Finset W44Arc) (o : Fin 7)
    (hthree : (extras G o).card = 3)
    (hno : ∀ a, a ≠ o → ¬ ((a,o) ∈ G ∧ (a,a) ∈ G)) :
    ∀ a b, ¬ HasLine G a b := by
  intro a b hl
  rcases line_meets_full_row G o a b hthree hl with rfl | rfl
  · exact hno b hl.1.symm ⟨hl.2.2.2.1, hl.2.2.2.2⟩
  · exact hno a hl.1 ⟨hl.2.2.1, hl.2.1⟩

/-- The homogenizing coordinate forces its loop and all support arcs. -/
theorem local_support_arcs (G : Finset W44Arc) (a : Fin 7)
    (u : Monomial 7) (hu : LocalStandard G a u) :
    (a,a) ∈ G ∧ ∀ j, 0 < u j → (a,j) ∈ G := by
  refine ⟨hu.2 a a ?_, ?_⟩
  · intro k
    by_cases hk : k = a <;> simp [localCubic, hk]
  · intro j hj
    apply hu.2 a j
    intro k
    by_cases hk : k = a
    · simp [localCubic, hk]
    · simp only [localCubic, hk, ite_false]
      split_ifs with hkj
      · subst k; omega
      · omega

/-- A doubled local coordinate forces its return arc. -/
theorem local_square_return (G : Finset W44Arc) (a j : Fin 7)
    (u : Monomial 7) (hu : LocalStandard G a u) (hj : 2 ≤ u j) :
    (j,a) ∈ G := by
  apply hu.2 j a
  intro k
  by_cases hk : k = a
  · simp [localCubic, hk]
  · simp only [localCubic, hk, ite_false]
    split_ifs with hkj
    · subst k; omega
    · omega

/-- A cubed local coordinate forces its loop. -/
theorem local_cube_loop (G : Finset W44Arc) (a j : Fin 7)
    (u : Monomial 7) (hu : LocalStandard G a u) (hj : 3 ≤ u j) :
    (j,j) ∈ G := by
  apply hu.2 j j
  intro k
  by_cases hk : k = a
  · simp [localCubic, hk]
  · simp only [localCubic, hk, ite_false]
    split_ifs with hkj
    · subst k; omega
    · omega

/-- In the absence of coordinate lines, every local exponent is at most two. -/
theorem local_exponent_le_two (G : Finset W44Arc)
    (hno : ∀ a b, ¬ HasLine G a b) (a : Fin 7) (u : Monomial 7)
    (hu : LocalStandard G a u) : ∀ j, u j ≤ 2 := by
  intro j
  by_contra! hj
  have hja : j ≠ a := by intro he; subst j; have := hu.1; omega
  have hs := local_support_arcs G a u hu
  exact hno a j ⟨hja.symm, hs.1, hs.2 j (by omega),
    local_square_return G a j u hu (by omega), local_cube_loop G a j u hu hj⟩

/-- At another point the full-row coordinate is killed. -/
theorem local_full_row_coordinate_zero (G : Finset W44Arc) (o a : Fin 7)
    (hrow : ∀ j, (o,j) ∈ G) (hno : ∀ a b, ¬ HasLine G a b)
    (ha : a ≠ o) (u : Monomial 7) (hu : LocalStandard G a u) : u o = 0 := by
  by_contra! hz
  have hs := local_support_arcs G a u hu
  exact hno o a ⟨ha.symm, hrow o, hrow a, hs.2 o (by omega), hs.1⟩

/-- The support of a local monomial. -/
def localSupport (u : Monomial 7) : Finset (Fin 7) := univ.filter fun j => 0 < u j

/-- Bounded exponents convert a support bound to a degree bound. -/
theorem degree_le_twice_support (u : Monomial 7) (hu : ∀ j, u j ≤ 2) :
    degree u ≤ 2 * (localSupport u).card := by
  have he : degree u = ∑ j ∈ localSupport u, u j := by
    apply (sum_subset (subset_univ _) ?_).symm
    intro j _ hj
    simp only [localSupport, mem_filter, mem_univ, true_and, not_lt] at hj
    omega
  rw [he]
  calc
    _ ≤ ∑ _j ∈ localSupport u, 2 := sum_le_sum fun j _ => hu j
    _ = _ := by simp [Nat.mul_comm]

/-- A square in the full-row chart limits support to three vertices. -/
theorem local_support_le_three_of_square (G : Finset W44Arc) (o j : Fin 7)
    (hthree : (extras G o).card = 3) (u : Monomial 7)
    (hu : LocalStandard G o u) (hj : 2 ≤ u j) : (localSupport u).card ≤ 3 := by
  classical
  have hjo : j ≠ o := by intro he; subst j; have := hu.1; omega
  let f : Fin 7 → W44Arc := fun k => if k = j then (j,o) else (j,k)
  have hf : Set.InjOn f (localSupport u) := by
    intro x hxmem y hymem he
    have hxo : x ≠ o := by
      intro h; subst x; have := (mem_filter.mp hxmem).2; have := hu.1; omega
    have hyo : y ≠ o := by
      intro h; subst y; have := (mem_filter.mp hymem).2; have := hu.1; omega
    dsimp [f] at he
    split_ifs at he with hx hy hy
    · exact hx.trans hy.symm
    · exact (hyo (congrArg Prod.snd he).symm).elim
    · exact (hxo (congrArg Prod.snd he)).elim
    · exact congrArg Prod.snd he
  have hs : (localSupport u).image f ⊆ extras G o := by
    intro e he
    obtain ⟨k, hk, rfl⟩ := mem_image.mp he
    have hko : k ≠ o := by
      intro he; subst k; have := (mem_filter.mp hk).2; have := hu.1; omega
    simp only [extras, mem_filter]
    by_cases hkj : k = j
    · simp only [f, hkj, ite_true, ne_eq, hjo, not_false_eq_true, and_true]
      exact local_square_return G o j u hu hj
    · simp only [f, hkj, ite_false, ne_eq, hjo, not_false_eq_true, and_true]
      apply hu.2 j k
      intro l
      by_cases hlo : l = o
      · simp [localCubic, hlo]
      · simp only [localCubic, hlo, ite_false]
        by_cases hlj : l = j
        · subst l; simp [Ne.symm hkj]; omega
        · by_cases hlk : l = k
          · subst l; have := (mem_filter.mp hk).2; simp [hkj]; omega
          · simp [hlj, hlk]
  have hc := card_le_card hs
  rw [card_image_of_injOn hf, hthree] at hc
  exact hc

/-- Other charts have support in the three extra outgoing arcs. -/
theorem local_support_le_three_off_full_row (G : Finset W44Arc) (o a : Fin 7)
    (hthree : (extras G o).card = 3) (ha : a ≠ o)
    (u : Monomial 7) (hu : LocalStandard G a u) : (localSupport u).card ≤ 3 := by
  have hs : (localSupport u).image (fun j => (a,j)) ⊆ extras G o := by
    intro e he
    obtain ⟨j, hj, rfl⟩ := mem_image.mp he
    exact mem_filter.mpr ⟨(local_support_arcs G a u hu).2 j (mem_filter.mp hj).2, ha⟩
  have hc := card_le_card hs
  rw [card_image_of_injective _ (fun _ _ h => congrArg Prod.snd h), hthree] at hc
  exact hc

/-- Every local standard has degree at most six, without a graph census. -/
theorem local_degree_le_six (G : Finset W44Arc) (o : Fin 7)
    (hthree : (extras G o).card = 3) (hno : ∀ a b, ¬ HasLine G a b)
    (a : Fin 7) (u : Monomial 7) (hu : LocalStandard G a u) : degree u ≤ 6 := by
  have ht := local_exponent_le_two G hno a u hu
  by_cases ha : a = o
  · subst a
    by_cases hs : ∀ j, u j ≤ 1
    · calc
        degree u = ∑ j ∈ univ.erase o, u j := by
          exact (sum_erase_add _ _ (mem_univ o)).symm.trans (by simp [hu.1])
        _ ≤ ∑ _j ∈ univ.erase o, 1 := sum_le_sum fun j _ => hs j
        _ = 6 := by simp
    · push Not at hs
      obtain ⟨j, hj⟩ := hs
      have hc := local_support_le_three_of_square G o j hthree u hu hj
      have hd := degree_le_twice_support u ht
      omega
  · have hc := local_support_le_three_off_full_row G o a hthree ha u hu
    have hd := degree_le_twice_support u ht
    omega

/-- Away from the full row, the local degree is at most two. -/
theorem local_degree_le_two_off_full_row (G : Finset W44Arc) (o a : Fin 7)
    (hthree : (extras G o).card = 3) (hrow : ∀ j, (o,j) ∈ G)
    (hno : ∀ a b, ¬ HasLine G a b) (ha : a ≠ o)
    (u : Monomial 7) (hu : LocalStandard G a u) : degree u ≤ 2 := by
  classical
  let T := (localSupport u).image (fun j => (a,j))
  have hT : T ⊆ extras G o := by
    intro e he
    obtain ⟨j, hj, rfl⟩ := mem_image.mp he
    exact mem_filter.mpr ⟨(local_support_arcs G a u hu).2 j (mem_filter.mp hj).2, ha⟩
  have hcT : T.card = (localSupport u).card :=
    card_image_of_injective _ (fun _ _ h => congrArg Prod.snd h)
  have haa : (a,a) ∉ T := by
    intro h
    obtain ⟨j, hj, he⟩ := mem_image.mp h
    have he' : j = a := congrArg Prod.snd he
    subst j
    have := (mem_filter.mp hj).2
    have := hu.1
    omega
  have hin : insert (a,a) T ⊆ extras G o :=
    insert_subset (mem_filter.mpr ⟨(local_support_arcs G a u hu).1, ha⟩) hT
  have hc : (localSupport u).card + 1 ≤ 3 := by
    have := card_le_card hin
    rw [card_insert_of_notMem haa, hcT, hthree] at this
    exact this
  by_cases hs : ∀ j, u j ≤ 1
  · calc
      degree u = ∑ j ∈ localSupport u, u j := by
        apply (sum_subset (subset_univ _) ?_).symm
        intro j _ hj
        simp only [localSupport, mem_filter, mem_univ, true_and, not_lt] at hj
        omega
      _ ≤ ∑ _j ∈ localSupport u, 1 := sum_le_sum fun j _ => hs j
      _ ≤ 2 := by simp; omega
  · push Not at hs
    obtain ⟨j, hj⟩ := hs
    have hja : j ≠ a := by intro he; subst j; have := hu.1; omega
    have hjo : j ≠ o := by
      intro he; subst j
      have := local_full_row_coordinate_zero G o a hrow hno ha u hu
      omega
    have hnot : (j,a) ∉ insert (a,a) T := by
      simp only [mem_insert, Prod.mk.injEq, and_true]
      rintro (h | h)
      · exact hja h
      · obtain ⟨k, _, he⟩ := mem_image.mp h
        exact hja (congrArg Prod.fst he).symm
    have hsub : insert (j,a) (insert (a,a) T) ⊆ extras G o :=
      insert_subset (mem_filter.mpr ⟨local_square_return G a j u hu hj, hjo⟩) hin
    have hc' := card_le_card hsub
    rw [card_insert_of_notMem hnot, card_insert_of_notMem haa, hcT, hthree] at hc'
    have hd := degree_le_twice_support u (local_exponent_le_two G hno a u hu)
    omega

/-- Set the homogenizing coordinate to zero. -/
def dehom (a : Fin 7) (u : Monomial 7) : Monomial 7 :=
  fun i => if i = a then 0 else u i

/-- Degree separates into the local degree and the homogenizing exponent. -/
theorem degree_dehom (a : Fin 7) (u : Monomial 7) :
    degree (dehom a u) + u a = degree u := by
  classical
  have he : u = fun i => dehom a u i + if i = a then u a else 0 := by
    funext i
    by_cases hi : i = a <;> simp [dehom, hi]
  conv_rhs => rw [he]
  simp [degree, sum_add_distrib]

/-- A surviving ray gives a local standard of the cubic graph. -/
theorem dehom_localStandard (L : Set (Monomial 7)) (hL : UpperClosed L)
    (G : Finset W44Arc) (hG : ∀ i j, (i,j) ∈ G ↔ rowCubic i j ∉ L)
    (a : Fin 7) (u : Monomial 7) (hu : u ∉ L) (ha : 3 ≤ u a) :
    LocalStandard G a (dehom a u) := by
  refine ⟨by simp [dehom], ?_⟩
  intro i j hdiv
  apply (hG i j).mpr
  intro hc
  apply hu (hL hc ?_)
  intro k
  by_cases hk : k = a
  · subst k
    dsimp [rowCubic]
    split_ifs <;> omega
  · simpa [rowCubic, localCubic, dehom, hk] using hdiv k

/-- High-degree monomials have a coordinate with exponent at least three. -/
theorem exists_long_coordinate (u : Monomial 7) (hu : 14 < degree u) :
    ∃ a, 3 ≤ u a := by
  by_contra! hn
  have hd : degree u ≤ 14 := by
    calc
      _ ≤ ∑ _i : Fin 7, 2 := sum_le_sum fun i _ => by have := hn i; omega
      _ = 14 := by simp
  omega

/-- Select the homogenizing coordinate of a high-degree survivor. -/
noncomputable def ray (u : Monomial 7) : Fin 7 :=
  if h : ∃ a, 3 ≤ u a then Classical.choose h else 0

/-- The selected coordinate really has exponent at least three. -/
theorem ray_long (u : Monomial 7) (hu : 14 < degree u) : 3 ≤ u (ray u) := by
  have h := exists_long_coordinate u hu
  simp only [ray, dite_eq_left h]
  exact Classical.choose_spec h

/-- Compress a ray to total degree six. -/
noncomputable def compress (u : Monomial 7) : Monomial 7 :=
  fun i => if i = ray u then 6 - degree (dehom (ray u) u) else u i

/-- Compression preserves the local coordinates and the ray direction. -/
theorem compress_spec (u : Monomial 7) (hd : 6 ≤ degree u)
    (hloc : degree (dehom (ray u) u) ≤ 6) :
    degree (compress u) = 6 ∧
      ∀ i, u i = compress u i + if i = ray u then degree u - 6 else 0 := by
  have he := degree_dehom (ray u) u
  have heq : compress u = fun i => dehom (ray u) u i +
      if i = ray u then 6 - degree (dehom (ray u) u) else 0 := by
    funext i
    by_cases hi : i = ray u <;> simp [compress, dehom, hi]
  constructor
  · rw [heq]
    simp only [degree, sum_add_distrib, sum_ite_eq', mem_univ, ite_true]
    change degree (dehom (ray u) u) + (6 - degree (dehom (ray u) u)) = 6
    omega
  · intro i
    by_cases hi : i = ray u
    · subst i; simp only [compress, ite_true]; omega
    · simp [compress, hi]

/-- Distinct rays are distinguished by a coordinate of size at least four. -/
theorem compress_injOn (L : Set (Monomial 7)) (hL : UpperClosed L)
    (G : Finset W44Arc) (o : Fin 7)
    (hG : ∀ i j, (i,j) ∈ G ↔ rowCubic i j ∉ L)
    (hthree : (extras G o).card = 3) (hrow : ∀ j, (o,j) ∈ G)
    (hno : ∀ a b, ¬ HasLine G a b) (D : ℕ) (hD : 14 < D) :
    Set.InjOn compress (survivors (fullLayer 7 D) L) := by
  classical
  intro u hu v hv he
  have hdu : degree u = D := mem_fullLayer.mp (mem_filter.mp hu).1
  have hdv : degree v = D := mem_fullLayer.mp (mem_filter.mp hv).1
  have hlu := dehom_localStandard L hL G hG (ray u) u (mem_filter.mp hu).2
    (ray_long u (by omega))
  have hlv := dehom_localStandard L hL G hG (ray v) v (mem_filter.mp hv).2
    (ray_long v (by omega))
  have h6u := local_degree_le_six G o hthree hno (ray u) _ hlu
  have h6v := local_degree_le_six G o hthree hno (ray v) _ hlv
  have hcu := compress_spec u (by omega) h6u
  have hcv := compress_spec v (by omega) h6v
  have hruv : ray u = ray v := by
    by_contra hn
    have hcross (x y : Monomial 7)
        (hx : LocalStandard G (ray x) (dehom (ray x) x))
        (hy : LocalStandard G (ray y) (dehom (ray y) y))
        (heq : compress x = compress y) (hxy : ray x ≠ ray y)
        (hyo : ray y ≠ o) : False := by
      have h2 := local_degree_le_two_off_full_row G o (ray y) hthree hrow hno hyo _ hy
      have hx2 := local_exponent_le_two G hno (ray x) _ hx (ray y)
      have hh := congrFun heq (ray y)
      simp only [compress, hxy.symm, ite_false, ite_true] at hh
      simp only [dehom, hxy.symm, ite_false] at hx2
      omega
    by_cases hvo : ray v = o
    · exact hcross v u hlv hlu he.symm (Ne.symm hn) (by intro h; exact hn (h.trans hvo.symm))
    · exact hcross u v hlu hlv he hn hvo
  funext i
  have hu' := hcu.2 i
  have hv' := hcv.2 i
  rw [hruv, hdu] at hu'
  rw [hdv] at hv'
  have hh := congrFun he i
  omega

/-- The actual cubic graph, indexed by arcs. -/
noncomputable def cubicGraph (S : SaturatedTheoremKData 7 45) : Finset W44Arc :=
  univ.filter fun e => e.2 ∈ rowSet (initialQExponents S) e.1

/-- Cubic intersection with Q changes no leading indices. -/
theorem cubic_initialQ_iff (S : SaturatedTheoremKData 7 45)
    (u : Monomial 7) (hd : degree u = 3) :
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

/-- The cubic graph agrees with the full initial ideal. -/
theorem mem_cubicGraph (S : SaturatedTheoremKData 7 45) (i j : Fin 7) :
    (i,j) ∈ cubicGraph S ↔ rowCubic i j ∉ initialExponents S.fullI := by
  classical
  simp only [cubicGraph, mem_filter, mem_univ, true_and, rowSet]
  simp only [
    cubic_initialQ_iff S _ (rowCubic_degree i j)]

/-- Local compression provides the sufficient degree-six saturation bound. -/
theorem monomSatAt_six_ge_rank_of_no_line (S : SaturatedTheoremKData 7 45)
    (o : Fin 7) (hthree : (extras (cubicGraph S) o).card = 3)
    (hrow : ∀ j, (o,j) ∈ cubicGraph S)
    (hno : ∀ a b, ¬ HasLine (cubicGraph S) a b) :
    45 ≤ (univ \ monomSatAt (leadingIndices (degPiece S.I S.N le_rfl))
      ⟨6, by have := S.hN; omega⟩).card := by
  classical
  let L := initialExponents S.fullI
  have hL : UpperClosed L := globalInitialExponents_upperClosed _ S.fullGraded
  let D := S.N + 21
  let T := survivors (fullLayer 7 D) L
  have hD : 14 < D := by dsimp [D]; omega
  have hdata : ∀ u ∈ T, degree (compress u) = 6 ∧
      ∀ i, u i = compress u i + if i = ray u then D - 6 else 0 := by
    intro u hu
    have hd : degree u = D := mem_fullLayer.mp (mem_filter.mp hu).1
    have hloc := dehom_localStandard L hL (cubicGraph S) (mem_cubicGraph S)
      (ray u) u (mem_filter.mp hu).2 (ray_long u (by omega))
    have h6 := local_degree_le_six _ o hthree hno (ray u) _ hloc
    simpa only [hd] using compress_spec u (by omega) h6
  have hsub := compression_image_subset S.hN
    (show S.N ≤ D by dsimp [D]; omega)
    (leadingIndices (degPiece S.I S.N le_rfl)) T compress
    (fun u hu => ⟨ray u, hdata u hu⟩) (by
      intro u hu v hdiv hv
      exact (mem_filter.mp hu).2 (hL ⟨S.N, v, hv, rfl⟩ hdiv))
  have hc := card_le_card hsub
  rw [card_image_of_injOn (compress_injOn L hL _ o (mem_cubicGraph S)
    hthree hrow hno D hD), card_image_of_injective _ exponentVector_injective] at hc
  have ht : T.card = 45 := by
    rw [initial_survivors_eq_hilbert]
    exact extracted_hilbert_eq_rank S le_rfl (by dsimp [D]; omega)
  change T.card ≤ _ at hc
  rwa [ht] at hc

/-- A full-row graph without a coordinate line contradicts saturation. -/
theorem extracted_exclusion_of_no_line (S : SaturatedTheoremKData 7 45)
    (o : Fin 7) (hthree : (extras (cubicGraph S) o).card = 3)
    (hrow : ∀ j, (o,j) ∈ cubicGraph S)
    (hno : ∀ a b, ¬ HasLine (cubicGraph S) a b) : False := by
  have hb := monomSatAt_six_ge_rank_of_no_line S o hthree hrow hno
  have ht := hilbert_monomSatAt_le_satAt S.I ⟨6, by have := S.hN; omega⟩
  have he := SexticNineUnconditional94.extracted_satAt_eq S
  rw [he] at ht
  exact extracted_exclusion_of_saturated_six_bound S le_rfl (hb.trans ht)

/-- The actual graph has ten arcs. -/
theorem cubicGraph_card (S : SaturatedTheoremKData 7 45) : (cubicGraph S).card = 10 := by
  classical
  have he : (cubicGraph S).card = (univ.sigma (rowSet (initialQExponents S))).card := by
    apply card_bij (fun e _ => ⟨e.1, e.2⟩)
    · intro e he
      simpa [cubicGraph] using he
    · intro e _ f _ he
      exact Prod.ext (congrArg Sigma.fst he) (by cases e; cases f; cases he; rfl)
    · intro e he
      exact ⟨(e.1,e.2), by simpa [cubicGraph] using he, rfl⟩
  rw [he, card_sigma]
  change (∑ i, rowSize (initialQExponents S) i) = 10
  rw [← rowProfile_sum_eq]
  rw [rowProfile_sum_eq_cubic_survivors, initialQ_survivors_eq_finrank]
  exact (extracted_rank45_dimensions S).1

/-- Removing any full row leaves exactly three arcs. -/
theorem extras_card_of_full_row (G : Finset W44Arc) (o : Fin 7)
    (hcard : G.card = 10) (hrow : ∀ j, (o,j) ∈ G) : (extras G o).card = 3 := by
  classical
  have he : G.filter (fun e => e.1 = o) = univ.image (fun j => (o,j)) := by
    ext e
    simp only [mem_filter, mem_image, mem_univ, true_and]
    constructor
    · rintro ⟨_, he⟩; exact ⟨e.2, Prod.ext he.symm rfl⟩
    · rintro ⟨j, rfl⟩; exact ⟨hrow j, rfl⟩
  have hc := card_filter_add_card_filter_not (s := G) (fun e : W44Arc => e.1 = o)
  rw [he, card_image_of_injective _ (fun _ _ h => congrArg Prod.snd h)] at hc
  simp only [card_univ, Fintype.card_fin] at hc
  change 7 + (extras G o).card = G.card at hc
  omega

/-- A full row forces a return arc and loop at a second vertex. -/
theorem fullRow_implies_return_loop (S : SaturatedTheoremKData 7 45)
    (o : Fin 7) (hfr : rowSet (initialQExponents S) o = univ) :
    ∃ a, a ≠ o ∧ (a,o) ∈ cubicGraph S ∧ (a,a) ∈ cubicGraph S := by
  classical
  have hrow : ∀ j, (o,j) ∈ cubicGraph S := by simp [cubicGraph, hfr]
  have hthree := extras_card_of_full_row _ o (cubicGraph_card S) hrow
  by_contra! hn
  apply extracted_exclusion_of_no_line S o hthree hrow
  apply no_line_of_no_return_loop _ o hthree
  intro a ha h
  exact hn a ha h.1 h.2

/-- A full row as an arc set. -/
def fullRow (o : Fin 7) : Finset W44Arc := univ.image fun j => (o,j)

/-- Once a line is fixed, just one extra arc remains to classify. -/
theorem graph_eq_row_pair_singleton (G : Finset W44Arc) (o a : Fin 7)
    (hrow : ∀ j, (o,j) ∈ G) (hthree : (extras G o).card = 3)
    (ha : a ≠ o) (hao : (a,o) ∈ G) (haa : (a,a) ∈ G) :
    ∃ u v, u ≠ o ∧ (u,v) ≠ (a,o) ∧ (u,v) ≠ (a,a) ∧
      G = fullRow o ∪ {(a,o), (a,a), (u,v)} := by
  classical
  have heo : (a,o) ∈ extras G o := mem_filter.mpr ⟨hao, ha⟩
  have hea : (a,a) ∈ (extras G o).erase (a,o) := by simp [extras, haa, ha]
  have hc : (((extras G o).erase (a,o)).erase (a,a)).card = 1 := by
    rw [card_erase_of_mem hea, card_erase_of_mem heo, hthree]
  obtain ⟨e, he⟩ := card_eq_one.mp hc
  have hem : e ∈ (((extras G o).erase (a,o)).erase (a,a)) := by rw [he]; simp
  have he' := mem_erase.mp hem
  have he'' := mem_erase.mp he'.2
  refine ⟨e.1, e.2, (mem_filter.mp he''.2).2, he''.1, he'.1, ?_⟩
  have hE : extras G o = insert (a,o) (insert (a,a) {e}) := by
    rw [← he, insert_erase hea, insert_erase heo]
  have hG : G = fullRow o ∪ extras G o := by
    ext e
    simp only [mem_union, fullRow, mem_image, mem_univ, true_and, extras, mem_filter]
    constructor
    · intro he
      by_cases ho : e.1 = o
      · exact Or.inl ⟨e.2, Prod.ext ho.symm rfl⟩
      · exact Or.inr ⟨he, ho⟩
    · rintro (⟨j, rfl⟩ | ⟨he, _⟩)
      · exact hrow j
      · exact he
  rw [hG, hE]

/-- Extend the images of three distinct labels to a permutation. -/
theorem perm_three (o a b : Fin 7) (hoa : o ≠ a) (hob : o ≠ b) (hab : a ≠ b) :
    ∃ p : Equiv.Perm (Fin 7), p 0 = o ∧ p 1 = a ∧ p 2 = b := by
  have hf : Function.Injective (![0,1,2] : Fin 3 → Fin 7) := by decide
  have hg : Function.Injective (![o,a,b] : Fin 3 → Fin 7) := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp_all
  obtain ⟨p, hp⟩ := Equiv.Perm.exists_extending_pair _ _ hf hg
  exact ⟨p, hp 0, hp 1, hp 2⟩

/-- Extend the images of the four labels needed in the last cell. -/
theorem perm_four (o a b c : Fin 7) (hoa : o ≠ a) (hob : o ≠ b) (hoc : o ≠ c)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ p : Equiv.Perm (Fin 7), p 0 = o ∧ p 1 = a ∧ p 2 = b ∧ p 6 = c := by
  have hf : Function.Injective (![0,1,2,6] : Fin 4 → Fin 7) := by decide
  have hg : Function.Injective (![o,a,b,c] : Fin 4 → Fin 7) := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp_all
  obtain ⟨p, hp⟩ := Equiv.Perm.exists_extending_pair _ _ hf hg
  exact ⟨p, hp 0, hp 1, hp 2, hp 3⟩

/-- Permuting a full row permutes its distinguished vertex. -/
theorem image_fullRow (p : Equiv.Perm (Fin 7)) (o : Fin 7) :
    (fullRow o).image (fun e => (p e.1, p e.2)) = fullRow (p o) := by
  ext e
  simp only [fullRow, image_image, mem_image, mem_univ, true_and]
  constructor
  · rintro ⟨j, rfl⟩; exact ⟨p j, rfl⟩
  · rintro ⟨j, rfl⟩; exact ⟨p.symm j, by simp⟩

/-- The small displayed W44 representatives use the full row at zero. -/
theorem w44Stratum_eq (t : Fin 5) : w44Stratum t = fullRow 0 ∪
    (![{(1,0), (1,1), (1,2)}, {(1,0), (1,1), (2,0)},
       {(1,0), (1,1), (2,1)}, {(1,0), (1,1), (2,2)},
       {(1,0), (1,1), (2,6)}] t) := by
  have hr : fullRow 0 = {(0,0), (0,1), (0,2), (0,3), (0,4), (0,5), (0,6)} := by decide
  rw [hr]
  rfl

/-- Five cases for the remaining arc give the five open-cell graphs. -/
theorem graph_in_five_orbits (G : Finset W44Arc) (o a : Fin 7)
    (hrow : ∀ j, (o,j) ∈ G) (hthree : (extras G o).card = 3)
    (ha : a ≠ o) (hao : (a,o) ∈ G) (haa : (a,a) ∈ G) :
    ∃ t : Fin 5, ∃ p : Equiv.Perm (Fin 7),
      G = (w44Stratum t).image (fun e => (p e.1, p e.2)) := by
  classical
  obtain ⟨u,v,huo,hne0,hne1,hG⟩ := graph_eq_row_pair_singleton G o a hrow hthree ha hao haa
  have hp (t : Fin 5) (p : Equiv.Perm (Fin 7)) (h0 : p 0 = o)
      (hrest : ((![{(1,0), (1,1), (1,2)}, {(1,0), (1,1), (2,0)},
       {(1,0), (1,1), (2,1)}, {(1,0), (1,1), (2,2)},
       {(1,0), (1,1), (2,6)}] : Fin 5 → Finset W44Arc) t).image (fun e => (p e.1, p e.2)) =
        {(a,o), (a,a), (u,v)}) :
      G = (w44Stratum t).image (fun e => (p e.1, p e.2)) := by
    rw [w44Stratum_eq, image_union, image_fullRow, h0, hrest, hG]
  by_cases hua : u = a
  · subst u
    have hvo : v ≠ o := by intro h; exact hne0 (by rw [h])
    have hva : v ≠ a := by intro h; exact hne1 (by rw [h])
    obtain ⟨p,h0,h1,h2⟩ := perm_three o a v ha.symm (Ne.symm hvo) (Ne.symm hva)
    exact ⟨0,p,hp 0 p h0 (by simp [h0,h1,h2])⟩
  · obtain ⟨p,h0,h1,h2⟩ := perm_three o a u ha.symm huo.symm (Ne.symm hua)
    by_cases hvo : v = o
    · exact ⟨1,p,hp 1 p h0 (by simp [h0,h1,h2,hvo])⟩
    by_cases hva : v = a
    · exact ⟨2,p,hp 2 p h0 (by simp [h0,h1,h2,hva])⟩
    by_cases hvu : v = u
    · exact ⟨3,p,hp 3 p h0 (by simp [h0,h1,h2,hvu])⟩
    obtain ⟨q,hq0,hq1,hq2,hq6⟩ := perm_four o a u v ha.symm huo.symm (Ne.symm hvo)
      (Ne.symm hua) (Ne.symm hva) (Ne.symm hvu)
    exact ⟨4,q,hp 4 q hq0 (by simp [hq0,hq1,hq2,hq6])⟩

/-- Unconditional algebraic replacement for the 71-orbit census. -/
theorem fullRow_implies_five_graphs (S : SaturatedTheoremKData 7 45)
    (hfr : ∃ o : Fin 7, rowSet (initialQExponents S) o = univ) :
    ∃ t : Fin 5, ∃ p : Equiv.Perm (Fin 7),
      cubicGraph S = (w44Stratum t).image (fun e => (p e.1, p e.2)) := by
  obtain ⟨o,ho⟩ := hfr
  obtain ⟨a,ha,hao,haa⟩ := fullRow_implies_return_loop S o ho
  have hrow : ∀ j, (o,j) ∈ cubicGraph S := by simp [cubicGraph, ho]
  exact graph_in_five_orbits _ o a hrow
    (extras_card_of_full_row _ o (cubicGraph_card S) hrow) ha hao haa

/-- Ordered exponent of the cubic represented by an arc. -/
def arcIndex (e : W44Arc) : OrderedExp 7 3 :=
  ⟨fun k => ⟨rowCubic e.1 e.2 k, by dsimp [rowCubic]; split_ifs <;> omega⟩,
    rowCubic_degree e.1 e.2⟩

/-- Arc indices have the expected exponent vectors. -/
theorem arcIndex_vector (e : W44Arc) : exponentVector (arcIndex e) = rowCubic e.1 e.2 := rfl

/-- Arcs give distinct cubic coordinates. -/
theorem arcIndex_injective : Function.Injective arcIndex := by
  intro e f h
  exact rowCubic_injective (congrArg exponentVector h)

/-- Every nonsquarefree cubic is represented by exactly one arc. -/
theorem Q_monoms_eq_arcs : Q_monoms 7 3 = univ.image arcIndex := by
  classical
  ext c
  constructor
  · intro hc
    have hn := (exponentVector_inQ c).mpr (mem_filter.mp hc).2
    obtain ⟨i,hi⟩ := hn
    obtain ⟨j,hj⟩ := exists_arc_divisor (exponentVector c)
      (by rw [exponentVector_degree]) i hi
    have he := eq_of_le_of_degree_eq hj ((rowCubic_degree i j).trans (exponentVector_degree c).symm)
    exact mem_image.mpr ⟨(i,j), mem_univ _, exponentVector_injective he⟩
  · intro hc
    obtain ⟨e,_,rfl⟩ := mem_image.mp hc
    apply mem_filter.mpr
    refine ⟨mem_univ _, (exponentVector_inQ _).mp ?_⟩
    exact ⟨e.1, by simp only [arcIndex_vector, rowCubic, ite_true]; omega⟩

/-- The monomial vector of an arc, inside the cubic square ideal. -/
noncomputable def arcVector (e : W44Arc) : Q (K := ℂ) 7 3 := by
  classical
  refine ⟨Pi.single (arcIndex e) 1, ?_⟩
  intro c hc
  have he : c ≠ arcIndex e := by
    intro h; subst c
    apply hc
    rw [Q_monoms_eq_arcs]
    exact mem_image.mpr ⟨e, mem_univ _, rfl⟩
  simp [he]

/-- The 49 arc monomials form a basis of Q in degree three. -/
noncomputable def cubicArcBasis : Module.Basis W44Arc ℂ (Q (K := ℂ) 7 3) := by
  classical
  have hi : LinearIndependent ℂ arcVector := by
    exact ((Pi.linearIndependent_single_one (OrderedExp 7 3) ℂ).comp arcIndex
      arcIndex_injective).codRestrict _ (fun e => (arcVector e).property)
  have hQ : Module.finrank ℂ (Q (K := ℂ) 7 3) = (Q_monoms 7 3).card := by
    rw [Q, ← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]
  have hc : Fintype.card W44Arc = Module.finrank ℂ (Q (K := ℂ) 7 3) := by
    rw [hQ, Q_monoms_eq_arcs, card_image_of_injective _ arcIndex_injective, card_univ]
  exact Module.Basis.mk hi (hi.span_eq_top_of_card_eq_finrank' hc).ge

/-- The chosen basis vectors are the actual cubic monomials. -/
theorem cubicArcBasis_apply (e : W44Arc) : cubicArcBasis e = arcVector e := by
  classical
  unfold cubicArcBasis
  exact Module.Basis.mk_apply _ _ e

/-- The actual extracted cubic intersection, considered inside Q. -/
noncomputable def cubicK (S : SaturatedTheoremKData 7 45) :
    Submodule ℂ (Q (K := ℂ) 7 3) :=
  (S.fullI 3 ⊓ Q (K := ℂ) 7 3).comap (Q (K := ℂ) 7 3).subtype

/-- Standard arc coordinates complement the actual cubic ideal. -/
theorem cubicGraph_isCompl (S : SaturatedTheoremKData 7 45) :
    IsCompl (cubicK S) (Submodule.span ℂ (cubicArcBasis '' (↑(cubicGraph S) : Set W44Arc))) := by
  classical
  let N := Submodule.span ℂ (cubicArcBasis '' (↑(cubicGraph S) : Set W44Arc))
  have hN : ∀ p ∈ N, ∀ c ∈ leadingIndices (S.fullI 3), (p : HomogPoly (K := ℂ) 7 3) c = 0 := by
    intro p hp
    induction hp using Submodule.span_induction with
    | mem v hv =>
      obtain ⟨e,he,rfl⟩ := hv
      intro c hc
      rw [cubicArcBasis_apply]
      have hne : c ≠ arcIndex e := by
        intro h; subst c
        exact (mem_cubicGraph S e.1 e.2).mp he ⟨3, arcIndex e, hc, rfl⟩
      exact Pi.single_eq_of_ne hne 1
    | zero => intro c _; rfl
    | add x y _ _ hx hy =>
      intro c hc
      change (x : HomogPoly (K := ℂ) 7 3) c + (y : HomogPoly (K := ℂ) 7 3) c = 0
      rw [hx c hc, hy c hc, add_zero]
    | smul r x _ hx => intro c hc; change r * (x : HomogPoly (K := ℂ) 7 3) c = 0; rw [hx c hc, mul_zero]
  have hd : Disjoint (cubicK S) N := by
    apply disjoint_iff.mpr
    apply le_antisymm ?_ bot_le
    intro p hp
    change p = 0
    apply Subtype.ext
    by_contra hn
    obtain ⟨c,hc,hm⟩ := exists_leading_coordinate (p : HomogPoly (K := ℂ) 7 3) hn
    have hlead : c ∈ leadingIndices (S.fullI 3) :=
      (mem_leadingIndices _ _).mpr ⟨p, hp.1.1, hc, hm⟩
    exact hc (hN p hp.2 c hlead)
  have hdim : Module.finrank ℂ (cubicK S) + Module.finrank ℂ N =
      Module.finrank ℂ (Q (K := ℂ) 7 3) := by
    have hq := (cubicK S).finrank_quotient_add_finrank
    have hquot : Module.finrank ℂ (Q (K := ℂ) 7 3 ⧸ cubicK S) = 10 := by
      have he : cubicK S = (S.fullI 3).comap (Q (K := ℂ) 7 3).subtype := by
        ext p; exact and_iff_left p.property
      rw [he]
      exact (extracted_rank45_dimensions S).1
    have hrange : Set.range (cubicArcBasis ∘ fun e : cubicGraph S => (e : W44Arc)) =
        cubicArcBasis '' (↑(cubicGraph S) : Set W44Arc) := by ext x; simp
    have hdimN := finrank_span_eq_card
      (cubicArcBasis.linearIndependent.comp (fun e : cubicGraph S => (e : W44Arc)) Subtype.val_injective)
    rw [hrange, Fintype.card_coe, cubicGraph_card S] at hdimN
    change Module.finrank ℂ N = 10 at hdimN
    omega
  refine ⟨hd, codisjoint_iff.mpr ?_⟩
  apply Submodule.eq_top_of_finrank_eq
  have hsup := Submodule.finrank_sup_add_finrank_inf_eq (cubicK S) N
  rw [hd.eq_bot, finrank_bot, add_zero, hdim] at hsup
  exact hsup

/-- W44 Corollary 3.1, with no finite graph enumeration or extra premises. -/
public theorem fullRow_implies_five_open_cells (S : SaturatedTheoremKData 7 45)
    (hfr : ∃ i : Fin 7, rowSet (initialQExponents S) i = univ) :
    ∃ t : Fin 5, SexticSevenFiveCellsKill.PermutedCell cubicArcBasis (cubicK S) t := by
  obtain ⟨t,p,hp⟩ := fullRow_implies_five_graphs S hfr
  exact ⟨t,p,hp ▸ cubicGraph_isCompl S⟩

end WaringEsymm4.SexticSevenW44Census
