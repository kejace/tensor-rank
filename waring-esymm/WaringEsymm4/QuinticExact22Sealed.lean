module

public import WaringEsymm4.QuinticExact22Endpoint

/-!
Finite-degree bridges for the quintic endpoint.

This module retains the initial-index identity omitted by `ExactExtractedData`
and proves the degree-five colon transfer at cutoff twelve once the five
complementary cubic rows are removed. The sextic count comparison and the
lower-degree colon Hilbert inequalities are not established here; consequently
neither unconditional rank landmark is asserted.
-/

set_option maxHeartbeats 0
set_option maxRecDepth 16384

@[expose] public section
namespace WaringEsymm4.QuinticEndpoint
open MvPolynomial BorderApolarity

/-- Extraction retaining the actual initial subspaces, rather than just their
cardinalities. -/
structure InitialExactData (r D : ℕ) extends ExactExtractedData r D where
  initial_eq : ∀ m, L m = leadingIndices (I m ⊓ Q (K := ℂ) 6 m.val)

/-- The stronger interface follows directly from exact border-apolar extraction. -/
public theorem exists_initialExactData {r D : ℕ}
    (hb : HasBorderWaringDecompℂ 5 r (esymm (Fin 6) ℂ 5)) :
    Nonempty (InitialExactData r D) := by
  classical
  obtain ⟨I, hg, he, ha⟩ := exists_exactHilbert_borderApolar_ideal (D := D) hb
  let L := fun m => leadingIndices (I m ⊓ Q (K := ℂ) 6 m.val)
  have hc : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 6 m.val ⧸ I m) ≤ r :=
    fun m => (he m).le.trans (Nat.min_le_left _ _)
  refine ⟨{
    I := I
    L := L
    graded := hg
    codim_le := hc
    apolar := ha
    subset_Q := fun m => leadingIndices_intersection_subset _ _
    multiply := (initial_monomial_ideal _ (gradedIdeal_inter_Q I hg)).2
    initial_card := fun m => leadingMonomials_card_eq_finrank _
    quotient_card := fun m => initial_intersection_survivors _ _
    survivors_le := fun m => (initial_intersection_survivors_le _ _).trans (hc m)
    hilbert_eq := he
    initial_eq := fun _ => rfl }⟩

public theorem exists_twenty_one_initialExactData {r D : ℕ} (hr : r < 22)
    (hb : HasBorderWaringDecompℂ 5 r (esymm (Fin 6) ℂ 5)) :
    Nonempty (InitialExactData 21 D) :=
  exists_initialExactData (hb.pad (by decide) (by omega))

/-- In degrees above six the retained initial space is that of the whole ideal. -/
public theorem initial_eq_of_seven_le {r D : ℕ} (E : InitialExactData r D)
    (m : Fin (D + 1)) (hm : 7 ≤ m.val) :
    E.L m = leadingIndices (E.I m) := by
  rw [E.initial_eq, Q_eq_top_of_seven_le hm, inf_top_eq]

/-- A degree-m survivor has at least m-5 copies of the remaining variable. -/
public theorem survivor_remaining_exponent_ge {r D m : ℕ} (E : ExtractedData r D)
    (hm : 3 ≤ m) (hD : m ≤ D) (a : Fin 6)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩)
    (b : OrderedExp 6 m) (hb : b ∉ E.L ⟨m, by omega⟩) :
    m - 5 ≤ (b.1 a : ℕ) := by
  have h := QuinticAlgebraic.degree_le_remaining_plus_five
    (fun i => (b.1 i : ℕ)) a
    (survivor_other_exponents_le_one E hm hD a hrows b hb)
  change (∑ i, (b.1 i : ℕ)) ≤ (b.1 a : ℕ) + 5 at h
  rw [b.2] at h
  omega

/-- Add a power of one coordinate to a homogeneous exponent. -/
def addCoordinatePower {m : ℕ} (a : Fin 6) (k : ℕ)
    (u : OrderedExp 6 m) : OrderedExp 6 (m + k) :=
  ⟨fun i => ⟨(u.1 i : ℕ) + if i = a then k else 0, by
    have := (u.1 i).isLt
    split_ifs <;> omega⟩, by
      simp only [Finset.sum_add_distrib]
      simp [u.2]⟩

public theorem addCoordinatePower_strictMono {m : ℕ} (a : Fin 6) (k : ℕ) :
    StrictMono (addCoordinatePower (m := m) a k) := by
  intro u v huv
  change toLex (fun i => (u.1 i : ℕ)) < toLex (fun i => (v.1 i : ℕ)) at huv
  change toLex (fun i => (u.1 i : ℕ) + if i = a then k else 0) <
    toLex (fun i => (v.1 i : ℕ) + if i = a then k else 0)
  exact add_lt_add_left huv (toLex (fun i => if i = a then k else 0))

/-- Multiplication by a coordinate power on homogeneous coefficient spaces. -/
noncomputable def mulCoordinatePower {m : ℕ} (a : Fin 6) (k : ℕ) :
    HomogPoly (K := ℂ) 6 m →ₗ[ℂ] HomogPoly (K := ℂ) 6 (m + k) := by
  classical
  exact {
    toFun := fun p v => ∑ u, if addCoordinatePower a k u = v then p u else 0
    map_add' := by
      intro p q
      funext v
      simp only [Pi.add_apply, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro u _
      split_ifs <;> simp
    map_smul' := by
      intro c p
      funext v
      simp [Finset.mul_sum, mul_ite] }

public theorem mulCoordinatePower_image {m : ℕ} (a : Fin 6) (k : ℕ)
    (p : HomogPoly (K := ℂ) 6 m) (u : OrderedExp 6 m) :
    mulCoordinatePower a k p (addCoordinatePower a k u) = p u := by
  classical
  simp [mulCoordinatePower, (addCoordinatePower_strictMono a k).injective.eq_iff]

public theorem mulCoordinatePower_injective {m : ℕ} (a : Fin 6) (k : ℕ) :
    Function.Injective (mulCoordinatePower (m := m) a k) := by
  intro p q hpq
  funext u
  have h := congrFun hpq (addCoordinatePower a k u)
  simpa only [mulCoordinatePower_image] using h

/-- Leading indices are preserved by multiplication by any coordinate power. -/
public theorem leadingIndices_mulCoordinatePower {m : ℕ} (a : Fin 6) (k : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) 6 m))
    (V : Submodule ℂ (HomogPoly (K := ℂ) 6 (m + k)))
    (hUV : ∀ p ∈ U, mulCoordinatePower a k p ∈ V)
    {u : OrderedExp 6 m} (hu : u ∈ leadingIndices U) :
    addCoordinatePower a k u ∈ leadingIndices V := by
  classical
  obtain ⟨p, hp, hpu, hmax⟩ := (mem_leadingIndices U u).mp hu
  refine (mem_leadingIndices V _).mpr
    ⟨mulCoordinatePower a k p, hUV p hp, by simpa only [mulCoordinatePower_image] using hpu, ?_⟩
  intro v hv
  change (∑ w, if addCoordinatePower a k w = v then p w else 0) = 0
  apply Finset.sum_eq_zero
  intro w _
  split_ifs with hwv
  · exact hmax w ((addCoordinatePower_strictMono a k).lt_iff_lt.mp (hwv.symm ▸ hv))
  · rfl

public theorem addCoordinatePower_succ {m : ℕ} (a : Fin 6) (k : ℕ)
    (u : OrderedExp 6 m) :
    addCoordinatePower a (k + 1) u = mulExponent a (addCoordinatePower a k u) := by
  apply Subtype.ext
  funext j
  apply Fin.ext
  change (u.1 j : ℕ) + (if j = a then k + 1 else 0) =
    (u.1 j : ℕ) + (if j = a then k else 0) + (if j = a then 1 else 0)
  split_ifs <;> omega

public theorem mulCoordinatePower_succ {m : ℕ} (a : Fin 6) (k : ℕ)
    (p : HomogPoly (K := ℂ) 6 m) :
    mulCoordinatePower a (k + 1) p = mulCoordinate a (mulCoordinatePower a k p) := by
  classical
  funext v
  simp only [mulCoordinatePower, mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  have hs (P : Prop) [Decidable P] (f : OrderedExp 6 m → ℂ) :
      (if P then ∑ u, f u else 0) = ∑ u, if P then f u else 0 := by
    split_ifs <;> simp
  simp_rw [hs]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro u _
  simp only [← ite_and]
  rw [Finset.sum_eq_single (addCoordinatePower a k u)]
  · simp [addCoordinatePower_succ]
  · intro w _ hw
    simp [Ne.symm hw]
  · simp

public theorem mulCoordinatePower_zero {m : ℕ} (a : Fin 6)
    (p : HomogPoly (K := ℂ) 6 m) : mulCoordinatePower a 0 p = p := by
  have hz (u : OrderedExp 6 m) : addCoordinatePower a 0 u = u := by
    apply Subtype.ext
    funext j
    apply Fin.ext
    simp [addCoordinatePower]
  funext u
  simpa only [hz] using mulCoordinatePower_image a 0 p u

/-- Every coordinate-power multiple inside the truncation remains in the ideal. -/
public theorem mulCoordinatePower_mem {r D m : ℕ} (E : ExtractedData r D)
    (hm : m ≤ D) (a : Fin 6) (p : HomogPoly (K := ℂ) 6 m)
    (hp : p ∈ E.I ⟨m, by omega⟩) (k : ℕ) :
    ∀ hk : m + k ≤ D, mulCoordinatePower a k p ∈ E.I ⟨m + k, by omega⟩ := by
  induction k with
  | zero => intro hk; simpa [mulCoordinatePower_zero] using hp
  | succ k ih =>
    intro hk
    rw [mulCoordinatePower_succ]
    exact E.graded ⟨m + k, by omega⟩ (by dsimp; omega) a _ (ih (by omega))

/-- Removing seven copies of the remaining variable yields a degree-five exponent. -/
public theorem exists_degree_five_preimage (a : Fin 6) (v : OrderedExp 6 12)
    (ha : 7 ≤ (v.1 a : ℕ)) (ho : ∀ i, i ≠ a → (v.1 i : ℕ) ≤ 1) :
    ∃ u : OrderedExp 6 5, addCoordinatePower a 7 u = v := by
  let u : OrderedExp 6 5 := ⟨fun i =>
    ⟨(v.1 i : ℕ) - if i = a then 7 else 0, by
      by_cases hi : i = a
      · subst i
        have := (v.1 a).isLt
        simp only [ite_true]
        omega
      · simp only [hi, ite_false, Nat.sub_zero]
        have := ho i hi
        omega⟩, by
    change (∑ i : Fin 6, ((v.1 i : ℕ) - if i = a then 7 else 0)) = 5
    rw [Finset.sum_tsub_distrib _ (by
      intro i _
      split_ifs with hi
      · subst i; exact ha
      · exact Nat.zero_le _)]
    simp [v.2]⟩
  refine ⟨u, ?_⟩
  apply Subtype.ext
  funext i
  apply Fin.ext
  change (v.1 i : ℕ) - (if i = a then 7 else 0) + (if i = a then 7 else 0) = _
  apply Nat.sub_add_cancel
  split_ifs with hi
  · subst i; exact ha
  · exact Nat.zero_le _

/-- Degree-five part of the colon by the seventh power at cutoff twelve. -/
noncomputable def colonFive (E : InitialExactData 21 12) (a : Fin 6) :
    Submodule ℂ (HomogPoly (K := ℂ) 6 5) :=
  (E.I ⟨12, by decide⟩).comap (mulCoordinatePower a 7)

public theorem ideal_le_colonFive (E : InitialExactData 21 12) (a : Fin 6) :
    E.I ⟨5, by decide⟩ ≤ colonFive E a := by
  intro p hp
  exact mulCoordinatePower_mem E.toExtractedData (by decide) a p hp 7 (by decide)

/-- The high-degree survivor count bounds the quotient by the colon below. -/
public theorem colonFive_survivors_ge_twenty_one (E : InitialExactData 21 12)
    (a : Fin 6)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by decide⟩) :
    21 ≤ (Finset.univ \ leadingIndices (colonFive E a)).card := by
  classical
  have hc : (Finset.univ \ E.L ⟨12, by decide⟩).card = 21 := by
    simpa only [Q_monoms_eq_univ_of_seven_le (by decide : 7 ≤ 12)] using
      exact_survivors_eq_twenty_one_of_seven_le E.toExactExtractedData
        ⟨12, by decide⟩ (by decide)
  rw [← hc]
  apply Finset.card_le_card_of_surjOn (addCoordinatePower a 7)
  intro v hv
  have hn := (Finset.mem_sdiff.mp hv).2
  have ha : 7 ≤ (v.1 a : ℕ) :=
    survivor_remaining_exponent_ge E.toExtractedData (by decide) (by decide) a hrows v hn
  have ho := survivor_other_exponents_le_one E.toExtractedData
    (by decide : 3 ≤ 12) (by decide) a hrows v hn
  obtain ⟨u, hu⟩ := exists_degree_five_preimage a v ha ho
  refine ⟨u, Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, ?_⟩, hu⟩
  intro hlead
  have h := leadingIndices_mulCoordinatePower a 7 (colonFive E a)
    (E.I ⟨12, by decide⟩) (fun _ hp => hp) hlead
  rw [hu, ← initial_eq_of_seven_le E ⟨12, by decide⟩ (by decide)] at h
  exact hn h

/-- The degree-five colon agrees with the original apolar ideal piece,
provided the complementary rows have been removed. -/
public theorem colonFive_eq (E : InitialExactData 21 12) (a : Fin 6)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by decide⟩) :
    colonFive E a = E.I ⟨5, by decide⟩ := by
  classical
  have hcard := colonFive_survivors_ge_twenty_one E a hrows
  rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
    leadingMonomials_card_eq_finrank] at hcard
  have htotal : Module.finrank ℂ (HomogPoly (K := ℂ) 6 5) =
      Fintype.card (OrderedExp 6 5) := by simp [HomogPoly]
  have hi := (E.I ⟨5, by decide⟩).finrank_quotient_add_finrank
  have he := exact_hilbert_twenty_one E.toExactExtractedData ⟨5, by decide⟩ (by decide)
  have hi' : 21 + Module.finrank ℂ (E.I ⟨5, by decide⟩) =
      Fintype.card (OrderedExp 6 5) := by
    simpa only [he, htotal] using hi
  have hj : Module.finrank ℂ (colonFive E a) ≤
      Fintype.card (OrderedExp 6 5) := by
    simpa only [htotal] using Submodule.finrank_le (colonFive E a)
  have hle := ideal_le_colonFive E a
  have hmono : Module.finrank ℂ (E.I ⟨5, by decide⟩) ≤
      Module.finrank ℂ (colonFive E a) := Submodule.finrank_mono hle
  apply Eq.symm
  apply Submodule.eq_of_le_of_finrank_eq hle
  have squeeze (N x y : ℕ) (hx : 21 + x = N) (hy : y ≤ N)
      (hxy : x ≤ y) (hl : 21 ≤ N - y) : x = y := by omega
  exact squeeze _ _ _ hi' hj hmono hcard

/-- The transferred degree-five colon piece is apolar to the quintic. -/
public theorem colonFive_apolar (E : InitialExactData 21 12) (a : Fin 6)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by decide⟩)
    (p : HomogPoly (K := ℂ) 6 5) (hp : p ∈ colonFive E a)
    (β : OrderedExp 6 0) : apolarPair p (esymm (Fin 6) ℂ 5) β = 0 := by
  rw [colonFive_eq E a hrows] at hp
  exact E.apolar ⟨5, by decide⟩ (by decide) p hp β

/-- A hypothetical decomposition below 22 supplies the stronger extraction
interface together with both unconditional graph-count bounds at cutoff twelve. -/
public theorem exists_initial_graph_data_twelve {r : ℕ} (hr : r < 22)
    (hb : HasBorderWaringDecompℂ 5 r (esymm (Fin 6) ℂ 5)) :
    ∃ E : InitialExactData 21 12,
      (extractedGraph E.toExtractedData (by decide)).card ≤ 6 ∧
      20 ≤ (graphSextics (extractedGraph E.toExtractedData (by decide))).card := by
  obtain ⟨E⟩ := exists_twenty_one_initialExactData (D := 12) hr hb
  refine ⟨E, exact_extractedGraph_card_le_six E.toExactExtractedData (by decide), ?_⟩
  exact (exact_sextic_survivors_ge_twenty E.toExactExtractedData ⟨6, by decide⟩ rfl).trans
    (sextic_survivors_le_graph_divisor_count E.toExtractedData (by decide))

end WaringEsymm4.QuinticEndpoint
