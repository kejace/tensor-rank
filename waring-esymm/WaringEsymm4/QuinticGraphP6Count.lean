module

public import WaringEsymm4.QuinticExact22Endpoint

@[expose] public section
namespace WaringEsymm4.QuinticEndpoint
open Finset QuinticGraph BorderApolarity
set_option maxHeartbeats 100000
set_option maxRecDepth 100000

private def rowExp (i : Fin 6) (s : Finset (Fin 6)) (k : Fin 6) : ℕ :=
  (if k = i then 6 - s.card else 0) + if k ∈ s then 1 else 0
private def pairExp (i j : Fin 6) (a : ℕ) (s : Finset (Fin 6)) (k : Fin 6) : ℕ :=
  (if k = i then 2 + a else 0) + (if k = j then 4 - a - s.card else 0) +
    if k ∈ s then 1 else 0
private def triExp (s : Finset (Fin 6)) (k : Fin 6) : ℕ := if k ∈ s then 2 else 0

private def rowCodes (G : Finset Arc) (i : Fin 6) : Finset (Fin 6 → ℕ) :=
  (if (i,i) ∈ G then (range 4).biUnion (fun n =>
    ((neighbors G i).powersetCard n).image (rowExp i)) else ∅) ∪
    ((neighbors G i).powersetCard 4).image (rowExp i)
private def pairCodes (G : Finset Arc) (i j : Fin 6) : Finset (Fin 6 → ℕ) :=
  if (i,j) ∈ G ∧ (j,i) ∈ G then
    (if (i,i) ∈ G then {pairExp i j 2 ∅} else ∅) ∪
    (if (j,j) ∈ G then {pairExp i j 0 ∅} else ∅) ∪
    (if (i,i) ∈ G ∧ (j,j) ∈ G then {pairExp i j 1 ∅} else ∅) ∪
    (if (i,i) ∈ G then ((common G i j).powersetCard 1).image (pairExp i j 1) else ∅) ∪
    (if (j,j) ∈ G then ((common G i j).powersetCard 1).image (pairExp i j 0) else ∅) ∪
    ((common G i j).powersetCard 2).image (pairExp i j 0)
  else ∅

private theorem rowCodes_card (G : Finset Arc) (i : Fin 6) :
    (rowCodes G i).card ≤ rowContribution G i := by
  have h (n : ℕ) : (((neighbors G i).powersetCard n).image (rowExp i)).card ≤
      Nat.choose (neighbors G i).card n := by
    simpa using (card_image_le (s := (neighbors G i).powersetCard n) (f := rowExp i))
  unfold rowCodes rowContribution loop
  split_ifs with hi
  · simp only [one_mul]
    exact (card_union_le _ _).trans (Nat.add_le_add
      (card_biUnion_le.trans (sum_le_sum fun n _ => h n)) (h 4))
  · simpa using h 4

private theorem pairCodes_card (G : Finset Arc) (i j : Fin 6) :
    (pairCodes G i j).card ≤ pairContribution G i j := by
  have h (a n : ℕ) : (((common G i j).powersetCard n).image (pairExp i j a)).card ≤
      Nat.choose (common G i j).card n := by
    simpa using (card_image_le (s := (common G i j).powersetCard n) (f := pairExp i j a))
  have h1 := h 1 1; have h0 := h 0 1
  simp only [Nat.choose_one_right] at h1 h0
  by_cases hm : (i,j) ∈ G ∧ (j,i) ∈ G
  · unfold pairCodes pairContribution
    rw [ite_eq_left hm, ite_eq_left hm]
    calc
      _ ≤ (if (i,i) ∈ G then 1 else 0) + (if (j,j) ∈ G then 1 else 0) +
          (if (i,i) ∈ G ∧ (j,j) ∈ G then 1 else 0) +
          (if (i,i) ∈ G then (common G i j).card else 0) +
          (if (j,j) ∈ G then (common G i j).card else 0) +
          Nat.choose (common G i j).card 2 := by
        repeat' (apply le_trans (card_union_le _ _); apply Nat.add_le_add)
        all_goals first | exact h _ _ | split_ifs <;> simp_all only [card_singleton, card_empty, le_refl]
      _ = _ := by
        by_cases hi : (i,i) ∈ G <;> by_cases hj : (j,j) ∈ G <;> simp [loop, hi, hj]; omega
  · simp [pairCodes, pairContribution, hm]

-- Three repeated coordinates exhaust degree six; otherwise there are one or two.
private theorem shapes : ∀ u : Fin 6 → Fin 7,
    (∑ k, (u k : ℕ)) = 6 → (∃ i, 2 ≤ (u i : ℕ)) →
    (∃ i, 2 ≤ (u i : ℕ) ∧ ∀ k, k ≠ i → (u k : ℕ) ≤ 1) ∨
    (∃ i j, i < j ∧ 2 ≤ (u i : ℕ) ∧ 2 ≤ (u j : ℕ) ∧
      ∀ k, k ≠ i → k ≠ j → (u k : ℕ) ≤ 1) ∨
    (∀ k, (u k : ℕ) = 0 ∨ (u k : ℕ) = 2) := by
  classical
  intro u hs ⟨i, hi⟩
  by_cases hrow : ∀ k, k ≠ i → (u k : ℕ) ≤ 1
  · exact Or.inl ⟨i, hi, hrow⟩
  push Not at hrow; obtain ⟨j, hji, hj⟩ := hrow
  by_cases hpair : ∀ k, k ≠ i → k ≠ j → (u k : ℕ) ≤ 1
  · right; left
    rcases lt_or_gt_of_ne hji with hij | hij
    · exact ⟨j, i, hij, by omega, hi, fun k hk hj => hpair k hj hk⟩
    · exact ⟨i, j, hij, hi, by omega, hpair⟩
  push Not at hpair; obtain ⟨k, hki, hkj, hk⟩ := hpair
  let v : Fin 6 → ℕ := fun t => if t ∈ ({i,j,k} : Finset (Fin 6)) then 2 else 0
  have hle : ∀ t, v t ≤ (u t : ℕ) := by
    intro t; simp only [v, mem_insert, mem_singleton]
    split_ifs with ht
    · rcases ht with rfl | rfl | rfl <;> omega
    · omega
  have hv : ∑ t, v t = 6 := by
    have hf : univ.filter (fun t => t ∈ ({i,j,k} : Finset (Fin 6))) = {i,j,k} := by ext; simp
    simp only [v, sum_ite, sum_const_zero, add_zero, sum_const, smul_eq_mul, hf]
    simp [Ne.symm hji, Ne.symm hki, Ne.symm hkj]
  have he := QModule.eq_of_le_of_degree_eq hle (show
    QModule.degree v = QModule.degree (fun t => (u t : ℕ)) from hv.trans hs.symm)
  right; right; intro t
  have ht := congrFun he t; dsimp [v] at ht
  split_ifs at ht <;> omega

private theorem arc_mem (G : Finset Arc) (b : OrderedExp 6 6)
    (hb : b ∈ graphSextics G) (i j : Fin 6) (hi : 2 ≤ (b.1 i : ℕ))
    (hj : if i = j then 3 ≤ (b.1 i : ℕ) else 1 ≤ (b.1 j : ℕ)) : (i,j) ∈ G := by
  rw [graphSextics, mem_filter] at hb
  apply hb.2 i j
  intro k; rw [orderedArc_apply]
  by_cases hki : k = i <;> by_cases hkj : k = j
  all_goals subst_vars; simp_all only [ite_true, ite_false, eq_comm]
  omega

private theorem row_cover (G : Finset Arc) (b : OrderedExp 6 6)
    (hb : b ∈ graphSextics G) (i : Fin 6) (hi : 2 ≤ (b.1 i : ℕ))
    (ho : ∀ k, k ≠ i → (b.1 k : ℕ) ≤ 1) : (fun k => (b.1 k : ℕ)) ∈ rowCodes G i := by
  classical
  let u := fun k => (b.1 k : ℕ)
  let s := univ.filter (fun k => u k = 1)
  have hsi : i ∉ s := by simp only [s, mem_filter, mem_univ, true_and]; dsimp [u]; omega
  have he : u = fun k => (if k = i then u i else 0) + if k ∈ s then 1 else 0 := by
    funext k; by_cases hk : k = i
    · subst k; simp [hsi]
    · have := ho k hk
      simp only [hk, ite_false, zero_add, s, mem_filter, mem_univ, true_and]
      dsimp [u] at *; split_ifs <;> omega
  have hs : u i + s.card = 6 := by
    calc
      _ = ∑ k, ((if k = i then u i else 0) + if k ∈ s then 1 else 0) := by simp [sum_add_distrib]
      _ = 6 := by rw [← he]; exact b.2
  have hcard : s.card ≤ 4 := by dsimp [u] at hs; omega
  have hsub : s ⊆ neighbors G i := by
    intro k hk; have hk1 : u k = 1 := (mem_filter.mp hk).2
    have hki : k ≠ i := by intro h; subst k; exact hsi hk
    simp only [neighbors, mem_erase, mem_row]
    exact ⟨hki, arc_mem G b hb i k hi (by simp [hki.symm]; exact hk1.ge)⟩
  have hp : s ∈ (neighbors G i).powersetCard s.card := mem_powersetCard.mpr ⟨hsub, rfl⟩
  have hue : u = rowExp i s := by
    funext k; rw [congrFun he k]
    have hv : u i = 6 - s.card := by omega
    simp only [rowExp, hv]
  change u ∈ rowCodes G i
  rw [hue]; unfold rowCodes
  by_cases hc : s.card = 4
  · exact mem_union_right _ (mem_image.mpr ⟨s, hc ▸ hp, rfl⟩)
  · have hl : (i,i) ∈ G := arc_mem G b hb i i hi (by simp; dsimp [u] at hs; omega)
    rw [ite_eq_left hl]
    exact mem_union_left _ (mem_biUnion.mpr ⟨s.card, mem_range.mpr (by omega),
      mem_image.mpr ⟨s, hp, rfl⟩⟩)

private theorem pair_cover (G : Finset Arc) (b : OrderedExp 6 6)
    (hb : b ∈ graphSextics G) (i j : Fin 6) (hij : i < j)
    (hi : 2 ≤ (b.1 i : ℕ)) (hj : 2 ≤ (b.1 j : ℕ))
    (ho : ∀ k, k ≠ i → k ≠ j → (b.1 k : ℕ) ≤ 1) : (fun k => (b.1 k : ℕ)) ∈ pairCodes G i j := by
  classical
  let u := fun k => (b.1 k : ℕ)
  let s := univ.filter (fun k => u k = 1)
  have hne := ne_of_lt hij
  have hsi : i ∉ s := by simp only [s, mem_filter, mem_univ, true_and]; dsimp [u]; omega
  have hsj : j ∉ s := by simp only [s, mem_filter, mem_univ, true_and]; dsimp [u]; omega
  have he : u = fun k => (if k = i then u i else 0) +
      (if k = j then u j else 0) + if k ∈ s then 1 else 0 := by
    funext k; by_cases hki : k = i
    · subst k; simp [hsi, hne]
    · by_cases hkj : k = j
      · subst k; simp [hsj, hne.symm]
      · have := ho k hki hkj
        simp only [hki, hkj, ite_false, zero_add, s, mem_filter, mem_univ, true_and]
        dsimp [u] at *; split_ifs <;> omega
  have hs : u i + u j + s.card = 6 := by
    calc
      _ = ∑ k, ((if k = i then u i else 0) + (if k = j then u j else 0) +
          if k ∈ s then 1 else 0) := by simp [sum_add_distrib]
      _ = 6 := by rw [← he]; exact b.2
  have hsub : s ⊆ common G i j := by
    intro k hk; have hk1 : u k = 1 := (mem_filter.mp hk).2
    have hki : k ≠ i := by intro h; subst k; exact hsi hk
    have hkj : k ≠ j := by intro h; subst k; exact hsj hk
    simp only [common, mem_inter, neighbors, mem_erase, mem_row]
    exact ⟨⟨hki, arc_mem G b hb i k hi (by simp [hki.symm]; exact hk1.ge)⟩,
      ⟨hkj, arc_mem G b hb j k hj (by simp [hkj.symm]; exact hk1.ge)⟩⟩
  have hp (n : ℕ) (hc : s.card = n) : s ∈ (common G i j).powersetCard n := mem_powersetCard.mpr ⟨hsub, hc⟩
  have hm : (i,j) ∈ G ∧ (j,i) ∈ G :=
    ⟨arc_mem G b hb i j hi (by simp [hne]; omega),
      arc_mem G b hb j i hj (by simp [hne.symm]; omega)⟩
  have hli : 3 ≤ u i → (i,i) ∈ G := fun h => arc_mem G b hb i i hi (by simpa using h)
  have hlj : 3 ≤ u j → (j,j) ∈ G := fun h => arc_mem G b hb j j hj (by simpa using h)
  have hue (a n : ℕ) (hai : u i = 2+a) (haj : u j = 4-a-n) (hc : s.card = n) :
      u = pairExp i j a s := by funext k; rw [congrFun he k]; simp only [pairExp, hai, haj, hc]
  change u ∈ pairCodes G i j
  unfold pairCodes; rw [ite_eq_left hm]
  have hc : s.card = 0 ∨ s.card = 1 ∨ s.card = 2 := by dsimp [u] at hs; omega
  rcases hc with hc | hc | hc
  · have hempty : s = ∅ := card_eq_zero.mp hc
    have cases : (u i = 4 ∧ u j = 2) ∨ (u i = 2 ∧ u j = 4) ∨ (u i = 3 ∧ u j = 3) := by
      dsimp [u] at *; omega
    rcases cases with ⟨hi4,hj2⟩ | ⟨hi2,hj4⟩ | ⟨hi3,hj3⟩
    · rw [hue 2 0 (by omega) (by omega) hc, hempty]; simp [hli (by omega)]
    · rw [hue 0 0 (by omega) (by omega) hc, hempty]; simp [hlj (by omega)]
    · rw [hue 1 0 (by omega) (by omega) hc, hempty]; simp [hli (by omega), hlj (by omega)]
  · have cases : (u i = 3 ∧ u j = 2) ∨ (u i = 2 ∧ u j = 3) := by dsimp [u] at *; omega
    rcases cases with ⟨hi3,hj2⟩ | ⟨hi2,hj3⟩
    · rw [hue 1 1 (by omega) (by omega) hc]
      have hl := hli (by omega); simp only [mem_union, ite_eq_left hl]
      exact Or.inl (Or.inl (Or.inr (mem_image.mpr ⟨s, hp 1 hc, rfl⟩)))
    · rw [hue 0 1 (by omega) (by omega) hc]
      have hl := hlj (by omega); simp only [mem_union, ite_eq_left hl]
      exact Or.inl (Or.inr (mem_image.mpr ⟨s, hp 1 hc, rfl⟩))
  · rw [hue 0 2 (by dsimp [u] at *; omega) (by dsimp [u] at *; omega) hc]
    exact mem_union_right _ (mem_image.mpr ⟨s, hp 2 hc, rfl⟩)

private theorem tri_cover (G : Finset Arc) (b : OrderedExp 6 6)
    (hb : b ∈ graphSextics G) (ho : ∀ k, (b.1 k : ℕ) = 0 ∨ (b.1 k : ℕ) = 2) :
    (fun k => (b.1 k : ℕ)) ∈ (triangles G).image triExp := by
  classical
  let s := univ.filter (fun k => (b.1 k : ℕ) = 2)
  have he : (fun k => (b.1 k : ℕ)) = triExp s := by
    funext k; have := ho k
    simp only [triExp, s, mem_filter, mem_univ, true_and]
    split_ifs <;> omega
  have hs : s.card = 3 := by
    have hsum : (∑ k, triExp s k) = 6 :=
      (congrArg (fun f : Fin 6 → ℕ => ∑ k, f k) he).symm.trans b.2
    simp only [triExp, sum_ite, sum_const_zero, add_zero, sum_const, smul_eq_mul] at hsum
    have hf : univ.filter (fun k => k ∈ s) = s := by ext; simp
    rw [hf] at hsum; omega
  refine mem_image.mpr ⟨s, mem_filter.mpr ⟨mem_powersetCard.mpr ⟨subset_univ _, hs⟩, ?_⟩, he.symm⟩
  intro i hi j hj hne
  have hi2 := (mem_filter.mp hi).2; have hj2 := (mem_filter.mp hj).2
  exact arc_mem G b hb i j (by omega) (by simp [hne]; omega)

/-- The ten nonsquarefree exponent shapes are bounded by their row, pair,
    and triangle contributions in the partition expression. -/
public theorem graphSextics_card_le_P6 (G : Finset (Fin 6 × Fin 6)) :
    (graphSextics G).card ≤ QuinticGraph.P6 G := by
  classical
  let R := univ.biUnion (rowCodes G)
  let P := univ.biUnion (fun i : Fin 6 => univ.biUnion
    (fun j : Fin 6 => if i < j then pairCodes G i j else ∅))
  let T := (triangles G).image triExp
  have hsub : (graphSextics G).image (fun b k => (b.1 k : ℕ)) ⊆ R ∪ P ∪ T := by
    intro u hu; obtain ⟨b, hb, rfl⟩ := mem_image.mp hu
    have hns : ∃ i, 2 ≤ (b.1 i : ℕ) := by
      have hn : ¬ isSquarefreeExp b := by
        simpa only [Q_monoms, mem_filter, mem_univ, true_and] using (mem_filter.mp hb).1
      simpa only [isSquarefreeExp, not_forall, Nat.not_le, Nat.succ_le_iff] using hn
    rcases shapes b.1 b.2 hns with ⟨i, hi, ho⟩ | ⟨i,j,hij,hi,hj,ho⟩ | ho
    · exact mem_union_left _ (mem_union_left _ (mem_biUnion.mpr
        ⟨i, mem_univ _, row_cover G b hb i hi ho⟩))
    · exact mem_union_left _ (mem_union_right _ (mem_biUnion.mpr ⟨i, mem_univ _,
        mem_biUnion.mpr ⟨j, mem_univ _, by rw [ite_eq_left hij]; exact pair_cover G b hb i j hij hi hj ho⟩⟩))
    · exact mem_union_right _ (tri_cover G b hb ho)
  have hinj : Function.Injective (fun b : OrderedExp 6 6 => fun k => (b.1 k : ℕ)) := by
    intro b c h; apply Subtype.ext; funext k
    exact Fin.ext (congrFun h k)
  calc
    _ = ((graphSextics G).image (fun b k => (b.1 k : ℕ))).card :=
      (card_image_of_injective _ hinj).symm
    _ ≤ (R ∪ P ∪ T).card := card_le_card hsub
    _ ≤ R.card + P.card + T.card := (card_union_le _ _).trans
      (Nat.add_le_add_right (card_union_le _ _) _)
    _ ≤ _ := by
      unfold P6 partitionCount
      apply Nat.add_le_add
      · apply Nat.add_le_add
        · exact card_biUnion_le.trans (sum_le_sum fun i _ => rowCodes_card G i)
        · apply card_biUnion_le.trans; apply sum_le_sum; intro i _
          apply card_biUnion_le.trans; apply sum_le_sum; intro j _
          by_cases hij : i < j
          · simp only [ite_eq_left hij]; exact pairCodes_card G i j
          · simp only [ite_eq_right hij, card_empty, le_refl]
      · exact card_image_le

end WaringEsymm4.QuinticEndpoint
