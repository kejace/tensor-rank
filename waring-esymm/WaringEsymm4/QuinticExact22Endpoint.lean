module

public import WaringEsymm4.QuinticExact22Complete

/-!
Finite graph encoding for the quintic endpoint.

The divisor-test set below is a set of sextics. `QuinticGraph.P6`, in
contrast, is a natural number defined by the ten-partition expression.
Identifying their cardinalities and transferring saturation to the original
apolar ideal are not established here. No unconditional rank landmark is
asserted by this module.
-/

set_option maxHeartbeats 0
set_option maxRecDepth 16384

@[expose] public section
namespace WaringEsymm4.QuinticEndpoint
open MvPolynomial BorderApolarity

/-- The homogeneous cubic corresponding to an arc, including loops. -/
def orderedArc (i j : Fin 6) : OrderedExp 6 3 :=
  ⟨fun k => ⟨QuinticAlgebraic.arcExponent i j k, by
      have h := QuinticAlgebraic.coordinate_le_degree
        (QuinticAlgebraic.arcExponent i j) k
      rw [QuinticAlgebraic.degree_arcExponent] at h
      omega⟩,
    QuinticAlgebraic.degree_arcExponent i j⟩

public theorem orderedArc_apply (i j k : Fin 6) :
    ((orderedArc i j).1 k : ℕ) =
      (if k = i then 1 else 0) + (if k = i then 1 else 0) +
        (if k = j then 1 else 0) := rfl

public theorem orderedArc_mem_Q (i j : Fin 6) :
    orderedArc i j ∈ Q_monoms 6 3 := by
  classical
  simp only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and]
  intro h
  have hi := h i
  rw [orderedArc_apply] at hi
  simp only [ite_true] at hi
  omega

public theorem orderedArc_injective :
    Function.Injective (fun p : QuinticGraph.Arc => orderedArc p.1 p.2) := by
  intro p q h
  have hp := congrArg (fun a : OrderedExp 6 3 => (a.1 p.1 : ℕ)) h
  simp only [orderedArc_apply, ite_true] at hp
  have hi : p.1 = q.1 := by
    by_contra hn
    simp only [hn, ite_false] at hp
    split_ifs at hp <;> omega
  apply Prod.ext hi
  have hj := congrArg (fun a : OrderedExp 6 3 => (a.1 p.2 : ℕ)) h
  simp only [orderedArc_apply, hi, ite_true] at hj
  by_contra hn
  simp only [hn, ite_false] at hj
  omega

/-- Surviving nonsquarefree cubics as a directed graph. -/
noncomputable def extractedGraph {r D : ℕ} (E : ExtractedData r D) (hD : 3 ≤ D) :
    Finset QuinticGraph.Arc := by
  classical
  exact Finset.univ.filter (fun p => orderedArc p.1 p.2 ∉ E.L ⟨3, by omega⟩)

public theorem mem_extractedGraph {r D : ℕ} (E : ExtractedData r D) (hD : 3 ≤ D)
    (i j : Fin 6) :
    (i, j) ∈ extractedGraph E hD ↔ orderedArc i j ∉ E.L ⟨3, by omega⟩ := by
  classical
  simp [extractedGraph]

public theorem extractedGraph_card_le {r D : ℕ} (E : ExtractedData r D)
    (hD : 3 ≤ D) :
    (extractedGraph E hD).card ≤ (Q_monoms 6 3 \ E.L ⟨3, by omega⟩).card := by
  classical
  calc
    (extractedGraph E hD).card =
        ((extractedGraph E hD).image (fun p => orderedArc p.1 p.2)).card :=
      (Finset.card_image_of_injective _ orderedArc_injective).symm
    _ ≤ (Q_monoms 6 3 \ E.L ⟨3, by omega⟩).card := by
      apply Finset.card_le_card
      intro a ha
      obtain ⟨⟨i, j⟩, hp, rfl⟩ := Finset.mem_image.mp ha
      exact Finset.mem_sdiff.mpr ⟨orderedArc_mem_Q i j,
        (mem_extractedGraph E hD i j).mp hp⟩

public theorem exact_extractedGraph_card_le_six {D : ℕ} (E : ExactExtractedData 21 D)
    (hD : 3 ≤ D) : (extractedGraph E.toExtractedData hD).card ≤ 6 :=
  (extractedGraph_card_le E.toExtractedData hD).trans (exact_cubic_survivors_le_six E hD)

/-- The actual finite divisor-test set. Its cardinality has not yet been
identified with the numerical partition expression `QuinticGraph.P6`. -/
noncomputable def graphSextics (G : Finset QuinticGraph.Arc) :
    Finset (OrderedExp 6 6) := by
  classical
  exact (Q_monoms 6 6).filter (fun b => ∀ i j : Fin 6,
    (∀ k, ((orderedArc i j).1 k : ℕ) ≤ (b.1 k : ℕ)) → (i, j) ∈ G)

public theorem sextic_survivor_mem_graphSextics {r D : ℕ} (E : ExtractedData r D)
    (hD : 6 ≤ D) (b : OrderedExp 6 6)
    (hb : b ∈ Q_monoms 6 6 \ E.L ⟨6, by omega⟩) :
    b ∈ graphSextics (extractedGraph E (by omega)) := by
  classical
  refine Finset.mem_filter.mpr ⟨(Finset.mem_sdiff.mp hb).1, ?_⟩
  intro i j hab
  apply (mem_extractedGraph E (by omega) i j).mpr
  exact (Finset.mem_sdiff.mp (sextic_survivor_cubic_divisors E hD
    (orderedArc i j) b (orderedArc_mem_Q i j) hb hab)).2

public theorem sextic_survivors_le_graph_divisor_count {r D : ℕ}
    (E : ExtractedData r D) (hD : 6 ≤ D) :
    (Q_monoms 6 6 \ E.L ⟨6, by omega⟩).card ≤
      (graphSextics (extractedGraph E (by omega))).card := by
  classical
  exact Finset.card_le_card (fun b hb => sextic_survivor_mem_graphSextics E hD b hb)

/-- At cutoff twenty, the candidate supplies both unconditional finite
graph bounds. The second bound concerns `graphSextics`, not `P6`. -/
public theorem exists_exact_graph_data_twenty {r : ℕ} (hr : r < 22)
    (hb : HasBorderWaringDecompℂ 5 r (esymm (Fin 6) ℂ 5)) :
    ∃ E : ExactExtractedData 21 20,
      (extractedGraph E.toExtractedData (by decide)).card ≤ 6 ∧
      20 ≤ (graphSextics (extractedGraph E.toExtractedData (by decide))).card := by
  obtain ⟨E⟩ := exists_twenty_one_exactExtractedData (D := 20) hr hb
  refine ⟨E, exact_extractedGraph_card_le_six E (by decide), ?_⟩
  exact (exact_sextic_survivors_ge_twenty E ⟨6, by decide⟩ rfl).trans
    (sextic_survivors_le_graph_divisor_count E.toExtractedData (by decide))

/-- The graph lemma's precise consequence in the finite extracted data. -/
public theorem other_rows_removed {r D : ℕ} (E : ExtractedData r D) (hD : 3 ≤ D)
    (a : Fin 6)
    (hrow : extractedGraph E hD = Finset.univ.image (fun j : Fin 6 => (a, j))) :
    ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩ := by
  classical
  intro i hi j
  by_contra hn
  have hp := (mem_extractedGraph E hD i j).mpr hn
  rw [hrow] at hp
  obtain ⟨k, _, hk⟩ := Finset.mem_image.mp hp
  exact hi (Prod.mk.inj hk).1.symm

public theorem other_rows_removed_of_P6 {D : ℕ} (E : ExactExtractedData 21 D)
    (hD : 3 ≤ D)
    (hg : 20 ≤ QuinticGraph.P6 (extractedGraph E.toExtractedData hD)) :
    ∃ a : Fin 6, ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩ := by
  obtain ⟨a, ha⟩ := QuinticGraph.directed_graph_lemma _
    (exact_extractedGraph_card_le_six E hD) hg
  exact ⟨a, other_rows_removed E.toExtractedData hD a ha⟩

/-- In degree at least three, a monomial divisible by a square has a
cubic arc divisor in that square's row. -/
public theorem exists_orderedArc_divisor {m : ℕ} (hm : 3 ≤ m)
    (b : OrderedExp 6 m) (i : Fin 6) (hi : 2 ≤ (b.1 i : ℕ)) :
    ∃ j : Fin 6, ∀ k, ((orderedArc i j).1 k : ℕ) ≤ (b.1 k : ℕ) := by
  by_cases hii : 3 ≤ (b.1 i : ℕ)
  · refine ⟨i, fun k => ?_⟩
    rw [orderedArc_apply]
    by_cases hk : k = i
    · subst k; simpa using hii
    · simp [hk]
  · obtain ⟨j, hji, hj⟩ : ∃ j : Fin 6, j ≠ i ∧ 1 ≤ (b.1 j : ℕ) := by
      by_contra hn
      have hz : ∀ j, j ≠ i → (b.1 j : ℕ) = 0 := by
        intro j hji
        apply Nat.eq_zero_of_not_pos
        intro hpos
        exact hn ⟨j, hji, hpos⟩
      have hs : (∑ j : Fin 6, (b.1 j : ℕ)) = (b.1 i : ℕ) := by
        apply Finset.sum_eq_single i
        · intro j _ hji
          exact hz j hji
        · simp
      rw [b.2] at hs
      omega
    refine ⟨j, fun k => ?_⟩
    rw [orderedArc_apply]
    by_cases hki : k = i
    · subst k; simpa [hji.symm] using hi
    · by_cases hkj : k = j
      · subst k; simpa [hji] using hj
      · simp [hki, hkj]

/-- Removal of a row propagates to every square multiple within the cutoff. -/
public theorem square_multiples_removed {r D m : ℕ} (E : ExtractedData r D)
    (hm : 3 ≤ m) (hD : m ≤ D) (i : Fin 6)
    (hi : ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩)
    (b : OrderedExp 6 m) (hb : 2 ≤ (b.1 i : ℕ)) :
    b ∈ E.L ⟨m, by omega⟩ := by
  obtain ⟨j, hj⟩ := exists_orderedArc_divisor hm b i hb
  exact extracted_monomial_upward E hm hD (orderedArc i j) b hj (hi j)

/-- Once the graph is a full row, all complementary exponents of any
survivor are at most one. This applies already in degree three. -/
public theorem survivor_other_exponents_le_one {r D m : ℕ} (E : ExtractedData r D)
    (hm : 3 ≤ m) (hD : m ≤ D) (a : Fin 6)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩)
    (b : OrderedExp 6 m) (hb : b ∉ E.L ⟨m, by omega⟩) :
    ∀ i, i ≠ a → (b.1 i : ℕ) ≤ 1 := by
  intro i hi
  by_contra hn
  exact hb (square_multiples_removed E hm hD i (hrows i hi) b (by omega))

/-- The global monomial ideal generated by the finite extracted pieces.
This construction does not identify it with an initial ideal of `I`. -/
def generatedExponents {r D : ℕ} (E : ExtractedData r D) :
    Set (QModule.Monomial 6) :=
  {u | ∃ (m : Fin (D + 1)) (b : OrderedExp 6 m.val),
    b ∈ E.L m ∧ ∀ i, (b.1 i : ℕ) ≤ u i}

public theorem generatedExponents_upperClosed {r D : ℕ} (E : ExtractedData r D) :
    QModule.UpperClosed (generatedExponents E) := by
  rintro u v ⟨m, b, hb, hbu⟩ huv
  exact ⟨m, b, hb, fun i => (hbu i).trans (huv i)⟩

/-- Within the finite cutoff, generation adds no new monomials. -/
public theorem mem_generatedExponents_iff {r D : ℕ} (E : ExtractedData r D)
    (m : Fin (D + 1)) (b : OrderedExp 6 m.val) :
    (fun i => (b.1 i : ℕ)) ∈ generatedExponents E ↔ b ∈ E.L m := by
  constructor
  · rintro ⟨n, c, hc, hcb⟩
    have hnm : n.val ≤ m.val := by
      have h := Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => hcb i)
      simpa only [c.2, b.2] using h
    exact extracted_monomial_upward E hnm (by omega) c b hcb hc
  · intro hb
    exact ⟨m, b, hb, fun _ => le_rfl⟩

/-- The generated exponent ideal recovers the finite cubic graph. -/
public theorem cubicSurvivorGraph_generatedExponents {r D : ℕ}
    (E : ExtractedData r D) (hD : 3 ≤ D) :
    QuinticAlgebraic.cubicSurvivorGraph (generatedExponents E) = extractedGraph E hD := by
  classical
  ext p
  simp only [QuinticAlgebraic.cubicSurvivorGraph, extractedGraph,
    Finset.mem_filter, Finset.mem_univ, true_and]
  exact not_congr (mem_generatedExponents_iff E ⟨3, by omega⟩ (orderedArc p.1 p.2))

/-- Five complementary squares belong to the monomial saturation when
the numerical `P6` growth hypothesis is supplied. -/
public theorem five_squares_in_generated_saturation_of_P6 {D : ℕ}
    (E : ExactExtractedData 21 D) (hD : 3 ≤ D)
    (hg : 20 ≤ QuinticGraph.P6 (extractedGraph E.toExtractedData hD)) :
    ∃ a : Fin 6, ∀ i, i ≠ a → QuinticAlgebraic.squareExponent i ∈
      QuinticAlgebraic.saturatedExponents (generatedExponents E.toExtractedData) := by
  apply QuinticAlgebraic.five_squares_of_graph_growth _
    (generatedExponents_upperClosed E.toExtractedData)
  · rw [cubicSurvivorGraph_generatedExponents E.toExtractedData hD]
    exact exact_extractedGraph_card_le_six E hD
  · rwa [cubicSurvivorGraph_generatedExponents E.toExtractedData hD]

/-- Every nonsquarefree cubic is an arc cubic. -/
public theorem exists_orderedArc_of_mem_Q (b : OrderedExp 6 3)
    (hb : b ∈ Q_monoms 6 3) : ∃ p : QuinticGraph.Arc, orderedArc p.1 p.2 = b := by
  classical
  have hns : ¬ isSquarefreeExp b := by simpa [Q_monoms] using hb
  obtain ⟨i, hi⟩ : ∃ i : Fin 6, 2 ≤ (b.1 i : ℕ) := by
    by_contra hn
    apply hns
    intro i
    have hi : ¬ 2 ≤ (b.1 i : ℕ) := fun h => hn ⟨i, h⟩
    omega
  obtain ⟨j, hj⟩ := exists_orderedArc_divisor (by decide) b i hi
  refine ⟨(i, j), ?_⟩
  have he := QModule.eq_of_le_of_degree_eq hj (show
      QModule.degree (fun k => ((orderedArc i j).1 k : ℕ)) =
        QModule.degree (fun k => (b.1 k : ℕ)) from (orderedArc i j).2.trans b.2.symm)
  apply Subtype.ext
  funext k
  exact Fin.ext (congrFun he k)

/-- The arc encoding is a bijection onto the surviving cubic coordinates. -/
public theorem extractedGraph_image {r D : ℕ} (E : ExtractedData r D) (hD : 3 ≤ D) :
    (extractedGraph E hD).image (fun p => orderedArc p.1 p.2) =
      Q_monoms 6 3 \ E.L ⟨3, by omega⟩ := by
  classical
  ext b
  constructor
  · intro hb
    obtain ⟨⟨i, j⟩, hp, rfl⟩ := Finset.mem_image.mp hb
    exact Finset.mem_sdiff.mpr ⟨orderedArc_mem_Q i j,
      (mem_extractedGraph E hD i j).mp hp⟩
  · intro hb
    obtain ⟨p, rfl⟩ := exists_orderedArc_of_mem_Q b (Finset.mem_sdiff.mp hb).1
    exact Finset.mem_image.mpr ⟨p,
      (mem_extractedGraph E hD p.1 p.2).mpr (Finset.mem_sdiff.mp hb).2, rfl⟩

public theorem extractedGraph_card_eq {r D : ℕ} (E : ExtractedData r D) (hD : 3 ≤ D) :
    (extractedGraph E hD).card = (Q_monoms 6 3 \ E.L ⟨3, by omega⟩).card := by
  classical
  rw [← extractedGraph_image E hD, Finset.card_image_of_injective _ orderedArc_injective]

/-- The graph test is exactly the previously compiled cubic-divisor test.
Its comparison with `P6` still requires the ten-pattern counting theorem. -/
public theorem graphSextics_eq_divisor_test {r D : ℕ} (E : ExtractedData r D)
    (hD : 3 ≤ D) :
    graphSextics (extractedGraph E hD) =
      (Q_monoms 6 6).filter (fun b => ∀ c ∈ Q_monoms 6 3,
        (∀ k, (c.1 k : ℕ) ≤ (b.1 k : ℕ)) → c ∉ E.L ⟨3, by omega⟩) := by
  classical
  ext b
  simp only [graphSextics, Finset.mem_filter]
  constructor
  · rintro ⟨hb, htest⟩
    refine ⟨hb, fun c hc hcb => ?_⟩
    obtain ⟨⟨i, j⟩, rfl⟩ := exists_orderedArc_of_mem_Q c hc
    exact (mem_extractedGraph E hD i j).mp (htest i j hcb)
  · rintro ⟨hb, htest⟩
    exact ⟨hb, fun i j hcb => (mem_extractedGraph E hD i j).mpr
      (htest (orderedArc i j) (orderedArc_mem_Q i j) hcb)⟩

/-- There are no squarefree monomials above degree six. -/
public theorem Q_monoms_eq_univ_of_seven_le {m : ℕ} (hm : 7 ≤ m) :
    Q_monoms 6 m = Finset.univ := by
  classical
  apply Finset.eq_univ_of_forall
  intro b
  simp only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and]
  intro hsf
  have hs := Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => hsf i)
  rw [b.2] at hs
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    smul_eq_mul, mul_one] at hs
  omega

public theorem Q_eq_top_of_seven_le {m : ℕ} (hm : 7 ≤ m) :
    Q (K := ℂ) 6 m = ⊤ := by
  classical
  rw [Q, Q_monoms_eq_univ_of_seven_le hm]
  ext p
  simp [coordinateSpace]

/-- The proposed high-degree survivor count really is twenty-one throughout
the finite cutoff. It alone supplies no saturation-transfer statement. -/
public theorem exact_survivors_eq_twenty_one_of_seven_le {D : ℕ}
    (E : ExactExtractedData 21 D) (m : Fin (D + 1)) (hm : 7 ≤ m.val) :
    (Q_monoms 6 m.val \ E.L m).card = 21 := by
  rw [survivors_eq_dimension_difference E.toExtractedData m,
    Q_eq_top_of_seven_le hm, finrank_top, inf_top_eq]
  have hq := exact_hilbert_twenty_one E m (by omega)
  have hd := (E.I m).finrank_quotient_add_finrank
  omega

end WaringEsymm4.QuinticEndpoint
