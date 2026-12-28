module

public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Six-variable directed graphs and the ten row-size partitions

Loops are allowed. The arithmetic majorants below are the functions `g`
and `f` in inequality (7) of W6. Their finite verification concerns only
row sizes, rather than subsets of the thirty-six possible arcs.
-/

@[expose] public section

namespace WaringEsymm4.QuinticGraph

open Finset

abbrev Vertex := Fin 6
abbrev Arc := Vertex × Vertex

/-- Outgoing neighbors, including the vertex itself when there is a loop. -/
def row (E : Finset Arc) (i : Vertex) : Finset Vertex :=
  univ.filter (fun j => (i, j) ∈ E)

/-- Nonloop outgoing neighbors. -/
def neighbors (E : Finset Arc) (i : Vertex) : Finset Vertex := (row E i).erase i

/-- A loop has weight one, and an absent loop has weight zero. -/
def loop (E : Finset Arc) (i : Vertex) : ℕ := if (i, i) ∈ E then 1 else 0

/-- Contribution of the five partitions with a unique repeated variable. -/
def rowContribution (E : Finset Arc) (i : Vertex) : ℕ :=
  loop E i * (∑ s ∈ range 4, Nat.choose (neighbors E i).card s) +
    Nat.choose (neighbors E i).card 4

/-- Common neighbors other than the two vertices. -/
def common (E : Finset Arc) (i j : Vertex) : Finset Vertex :=
  neighbors E i ∩ neighbors E j

/-- Contribution of the four partitions with two repeated variables. -/
def pairContribution (E : Finset Arc) (i j : Vertex) : ℕ :=
  if (i, j) ∈ E ∧ (j, i) ∈ E then
    loop E i + loop E j + loop E i * loop E j +
      (loop E i + loop E j) * (common E i j).card +
      Nat.choose (common E i j).card 2
  else 0

/-- Complete directed triangles count the partition `(2,2,2)`. -/
def triangles (E : Finset Arc) : Finset (Finset Vertex) :=
  univ.powersetCard 3 |>.filter (fun s => ∀ i ∈ s, ∀ j ∈ s, i ≠ j → (i, j) ∈ E)

/-- The ten-partition expression (6). -/
def partitionCount (E : Finset Arc) : ℕ :=
  (∑ i, rowContribution E i) +
    (∑ i : Vertex, ∑ j : Vertex, if i < j then pairContribution E i j else 0) +
    (triangles E).card

/-- The one-row bound `g`, with an explicit zero-row case. -/
def rowMajorant (a : ℕ) : ℕ :=
  if a = 0 then 0 else max (∑ s ∈ range 5, Nat.choose (a - 1) s) (Nat.choose a 4)

/-- A candidate in the four-element maximum defining the pair bound. -/
def pairCandidate (a b l h : ℕ) : ℕ :=
  if 1 + l ≤ a ∧ 1 + h ≤ b then
    let c := min (a - 1 - l) (b - 1 - h)
    l + h + l * h + (l + h) * c + Nat.choose c 2
  else 0

/-- The pair bound `f`, including zero rows. -/
def pairMajorant (a b : ℕ) : ℕ :=
  max (max (pairCandidate a b 0 0) (pairCandidate a b 0 1))
    (max (pairCandidate a b 1 0) (pairCandidate a b 1 1))

/-- The right side of inequality (7). -/
def partitionBound (a : Vertex → ℕ) : ℕ :=
  (∑ i, rowMajorant (a i)) +
    (∑ i : Vertex, ∑ j : Vertex, if i < j then pairMajorant (a i) (a j) else 0) +
    Nat.choose (univ.filter (fun i => 2 ≤ a i)).card 3

/-- All ten partitions of six other than a single row of length six, padded by zeros. -/
def tenPartitions : Fin 10 → Vertex → ℕ :=
  ![![5, 1, 0, 0, 0, 0], ![4, 2, 0, 0, 0, 0], ![4, 1, 1, 0, 0, 0],
    ![3, 3, 0, 0, 0, 0], ![3, 2, 1, 0, 0, 0], ![3, 1, 1, 1, 0, 0],
    ![2, 2, 2, 0, 0, 0], ![2, 2, 1, 1, 0, 0], ![2, 1, 1, 1, 1, 0],
    ![1, 1, 1, 1, 1, 1]]

/-- The exact values in the audited ten-row table. -/
def tenBounds : Fin 10 → ℕ := ![18, 13, 12, 13, 12, 10, 16, 13, 10, 6]

/-- Kernel verification of every entry of the ten-row table. -/
theorem ten_partition_table : ∀ t : Fin 10, partitionBound (tenPartitions t) = tenBounds t := by
  decide +kernel

/-- Every entry of the ten-row table is at most eighteen. -/
theorem ten_bounds_le_eighteen : ∀ t : Fin 10, tenBounds t ≤ 18 := by
  decide +kernel

private theorem partitionBound_le_eighteen_aux :
    ∀ x0 : Fin 6, ∀ x1 : Fin 6, (x0 : ℕ) + x1 ≤ 6 →
    ∀ x2 : Fin 6, (x0 : ℕ) + x1 + x2 ≤ 6 →
    ∀ x3 : Fin 6, (x0 : ℕ) + x1 + x2 + x3 ≤ 6 →
    ∀ x4 : Fin 6, (x0 : ℕ) + x1 + x2 + x3 + x4 ≤ 6 →
    ∀ x5 : Fin 6, (x0 : ℕ) + x1 + x2 + x3 + x4 + x5 ≤ 6 →
      partitionBound ![(x0 : ℕ), x1, x2, x3, x4, x5] ≤ 18 := by
  decide +kernel

/-- The row-size bound also covers smaller arc sets and every ordering of the rows.
Every nonzero row has size at most five; a sixth arc in one row is the excluded full-row case. -/
theorem partitionBound_le_eighteen :
    ∀ a : Vertex → Fin 6, (∑ i, (a i : ℕ)) ≤ 6 →
      partitionBound (fun i => (a i : ℕ)) ≤ 18 := by
  intro a hsum
  have huniv : (Finset.univ : Finset (Fin 6)) = {0, 1, 2, 3, 4, 5} := by decide
  have hs : (a 0 : ℕ) + a 1 + a 2 + a 3 + a 4 + a 5 ≤ 6 := by
    rw [huniv] at hsum
    simp only [Finset.sum_insert, Finset.mem_insert, Finset.mem_singleton, Finset.sum_singleton,
      Fin.reduceEq, or_self, not_false_eq_true] at hsum
    omega
  have heq : (fun i : Vertex => (a i : ℕ)) =
      ![(a 0 : ℕ), a 1, a 2, a 3, a 4, a 5] := by
    funext i
    rcases i with ⟨i, hi⟩
    match i with
    | 0 => rfl
    | 1 => rfl
    | 2 => rfl
    | 3 => rfl
    | 4 => rfl
    | 5 => rfl
  rw [heq]
  exact partitionBound_le_eighteen_aux (a 0) (a 1) (by omega) (a 2) (by omega)
    (a 3) (by omega) (a 4) (by omega) (a 5) hs

/-- Finite one-row arithmetic, before summing over vertices. -/
theorem row_arithmetic :
    ∀ (e : Fin 6) (l : Fin 2), (e : ℕ) + l ≤ 5 →
      (l : ℕ) * (∑ s ∈ range 4, Nat.choose e s) + Nat.choose e 4 ≤
        rowMajorant ((e : ℕ) + l) := by
  decide +kernel

/-- Finite two-row arithmetic. The common-neighbor count uses a nonloop arc in each row. -/
theorem pair_arithmetic :
    ∀ (a b : Fin 6) (l h : Fin 2) (c : Fin 6),
      1 + (l : ℕ) ≤ a → 1 + (h : ℕ) ≤ b →
      (a : ℕ) + b ≤ 6 →
      (c : ℕ) ≤ min ((a : ℕ) - 1 - l) ((b : ℕ) - 1 - h) →
      (l : ℕ) + h + l * h + ((l : ℕ) + h) * c + Nat.choose c 2 ≤
        pairMajorant a b := by
  decide +kernel

@[simp] theorem mem_row (E : Finset Arc) (i j : Vertex) :
    j ∈ row E i ↔ (i, j) ∈ E := by simp [row]

/-- Removing the possible loop partitions a row into disjoint loop and nonloop parts. -/
theorem neighbors_card_add_loop (E : Finset Arc) (i : Vertex) :
    (neighbors E i).card + loop E i = (row E i).card := by
  by_cases hi : (i, i) ∈ E
  · have hm : i ∈ row E i := (mem_row E i i).mpr hi
    simpa [neighbors, loop, hi] using Finset.card_erase_add_one hm
  · simp [neighbors, loop, hi]

/-- There are at most five possible nonloop neighbors. -/
theorem neighbors_card_le (E : Finset Arc) (i : Vertex) : (neighbors E i).card ≤ 5 := by
  have hsub : neighbors E i ⊆ (univ : Finset Vertex).erase i := by
    intro j hj
    exact Finset.mem_erase.mpr ⟨(Finset.mem_erase.mp hj).1, Finset.mem_univ j⟩
  simpa using Finset.card_le_card hsub

/-- Row sizes partition the set of arcs. -/
theorem card_eq_sum_rows (E : Finset Arc) : E.card = ∑ i, (row E i).card := by
  calc
    E.card = ∑ p : Arc, if p ∈ E then 1 else 0 := by simp
    _ = ∑ i : Vertex, ∑ j : Vertex, if (i, j) ∈ E then 1 else 0 :=
      Fintype.sum_prod_type _
    _ = ∑ i, (row E i).card := by simp [row, Finset.sum_ite]

/-- Loops contribute a Boolean value. -/
theorem loop_lt_two (E : Finset Arc) (i : Vertex) : loop E i < 2 := by
  unfold loop
  split <;> decide

/-- The one-row part of inequality (7). -/
theorem rowContribution_le (E : Finset Arc) (i : Vertex) (ha : (row E i).card ≤ 5) :
    rowContribution E i ≤ rowMajorant (row E i).card := by
  have he := neighbors_card_le E i
  have hl := loop_lt_two E i
  have hrel := neighbors_card_add_loop E i
  have h := row_arithmetic ⟨(neighbors E i).card, by omega⟩ ⟨loop E i, hl⟩ (by simpa [hrel] using ha)
  simpa only [rowContribution, hrel] using h

/-- Two different rows jointly use at most all the available arcs. -/
theorem two_rows_le (E : Finset Arc) (i j : Vertex) (hij : i ≠ j) :
    (row E i).card + (row E j).card ≤ E.card := by
  rw [card_eq_sum_rows]
  calc
    (row E i).card + (row E j).card = ∑ k ∈ ({i, j} : Finset Vertex), (row E k).card := by simp [hij]
    _ ≤ ∑ k, (row E k).card := Finset.sum_le_univ_sum_of_nonneg (fun _ => Nat.zero_le _)

/-- Each common neighbor uses a nonloop arc in both rows, in addition to their mutual arcs. -/
theorem common_card_le (E : Finset Arc) (i j : Vertex) (hij : i ≠ j)
    (hmut : (i, j) ∈ E ∧ (j, i) ∈ E) :
    (common E i j).card ≤ min ((neighbors E i).card - 1) ((neighbors E j).card - 1) := by
  have hji : j ∈ neighbors E i := by simp [neighbors, hij.symm, hmut.1]
  have hij' : i ∈ neighbors E j := by simp [neighbors, hij, hmut.2]
  apply le_min
  · have hsub : common E i j ⊆ (neighbors E i).erase j := by
      intro k hk
      obtain ⟨hki, hkj⟩ := Finset.mem_inter.mp hk
      exact Finset.mem_erase.mpr ⟨(Finset.mem_erase.mp hkj).1, hki⟩
    simpa only [Finset.card_erase_of_mem hji] using Finset.card_le_card hsub
  · have hsub : common E i j ⊆ (neighbors E j).erase i := by
      intro k hk
      obtain ⟨hki, hkj⟩ := Finset.mem_inter.mp hk
      exact Finset.mem_erase.mpr ⟨(Finset.mem_erase.mp hki).1, hkj⟩
    simpa only [Finset.card_erase_of_mem hij'] using Finset.card_le_card hsub

/-- The two-row part of inequality (7). -/
theorem pairContribution_le (E : Finset Arc) (hE : E.card ≤ 6)
    (hrows : ∀ i, (row E i).card ≤ 5) (i j : Vertex) (hij : i ≠ j) :
    pairContribution E i j ≤ pairMajorant (row E i).card (row E j).card := by
  by_cases hmut : (i, j) ∈ E ∧ (j, i) ∈ E
  · have hji : j ∈ neighbors E i := by simp [neighbors, hij.symm, hmut.1]
    have hij' : i ∈ neighbors E j := by simp [neighbors, hij, hmut.2]
    have hposi := Finset.card_pos.mpr ⟨j, hji⟩
    have hposj := Finset.card_pos.mpr ⟨i, hij'⟩
    have hri := neighbors_card_add_loop E i
    have hrj := neighbors_card_add_loop E j
    have hcommon := common_card_le E i j hij hmut
    have hci := (le_min_iff.mp hcommon).1
    have hcj := (le_min_iff.mp hcommon).2
    have hei := neighbors_card_le E i
    have hc : (common E i j).card < 6 := by omega
    have hsum := two_rows_le E i j hij
    have hfinite := pair_arithmetic
      ⟨(row E i).card, by have := hrows i; omega⟩
      ⟨(row E j).card, by have := hrows j; omega⟩
      ⟨loop E i, loop_lt_two E i⟩ ⟨loop E j, loop_lt_two E j⟩
      ⟨(common E i j).card, hc⟩
    dsimp only at hfinite
    have h := hfinite (by omega) (by omega) (by omega) (le_min (by omega) (by omega))
    simpa [pairContribution, hmut] using h
  · simp [pairContribution, hmut]

/-- A directed triangle needs at least two outgoing arcs in each of its three rows. -/
theorem triangles_card_le (E : Finset Arc) :
    (triangles E).card ≤ Nat.choose (univ.filter (fun i => 2 ≤ (row E i).card)).card 3 := by
  have hsub : triangles E ⊆ (univ.filter (fun i => 2 ≤ (row E i).card)).powersetCard 3 := by
    intro s hs
    obtain ⟨hs, hcomplete⟩ := Finset.mem_filter.mp hs
    obtain ⟨_, hcard⟩ := Finset.mem_powersetCard.mp hs
    apply Finset.mem_powersetCard.mpr
    refine ⟨?_, hcard⟩
    intro i hi
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _, ?_⟩
    have hsubrow : s.erase i ⊆ row E i := by
      intro j hj
      obtain ⟨hne, hjs⟩ := Finset.mem_erase.mp hj
      exact (mem_row E i j).mpr (hcomplete i hi j hjs hne.symm)
    have hc : (s.erase i).card = 2 := by rw [Finset.card_erase_of_mem hi, hcard]
    have hle := Finset.card_le_card hsubrow
    omega
  simpa only [Finset.card_powersetCard] using Finset.card_le_card hsub

/-- Inequality (7), proved from the one-row, pair, and triangle bounds. -/
theorem partitionCount_le_partitionBound (E : Finset Arc) (hE : E.card ≤ 6)
    (hrows : ∀ i, (row E i).card ≤ 5) :
    partitionCount E ≤ partitionBound (fun i => (row E i).card) := by
  apply Nat.add_le_add
  · apply Nat.add_le_add
    · exact Finset.sum_le_sum fun i _ => rowContribution_le E i (hrows i)
    · apply Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
      split_ifs with hij
      · exact pairContribution_le E hE hrows i j (ne_of_lt hij)
      · exact le_rfl
  · exact triangles_card_le E

/-- Every non-full-row graph with at most six arcs has partition count at most eighteen. -/
theorem partitionCount_le_eighteen (E : Finset Arc) (hE : E.card ≤ 6)
    (hrows : ∀ i, (row E i).card ≤ 5) : partitionCount E ≤ 18 := by
  have hsum : (∑ i, (row E i).card) ≤ 6 := by rwa [← card_eq_sum_rows]
  have harith := partitionBound_le_eighteen
    (fun i => ⟨(row E i).card, by have := hrows i; omega⟩) hsum
  exact (partitionCount_le_partitionBound E hE hrows).trans harith

/-- The graph conclusion from the ten-partition expression (6). -/
theorem full_row_of_partitionCount (E : Finset Arc) (hE : E.card ≤ 6)
    (hP : 20 ≤ partitionCount E) : ∃ a, ∀ j, (a, j) ∈ E := by
  by_contra h
  push Not at h
  have hrows : ∀ i, (row E i).card ≤ 5 := by
    intro i
    by_contra hle
    have hc : 6 ≤ (row E i).card := by omega
    have heq : row E i = univ :=
      Finset.eq_of_subset_of_card_le (Finset.subset_univ _) (by simpa using hc)
    obtain ⟨j, hj⟩ := h i
    exact hj ((mem_row E i j).mp (heq.symm ▸ Finset.mem_univ j))
  have := partitionCount_le_eighteen E hE hrows
  omega

/-- The degree-six growth function encoded by the ten exponent partitions in formula (6). -/
abbrev P6 := partitionCount

/-- Each of the six full rows has thirty-one admissible exponent patterns. -/
theorem P6_full_row : ∀ a : Vertex, P6 (univ.image (fun j : Vertex => (a, j))) = 31 := by
  decide +kernel

/-- Six-variable directed-graph lemma, with equality to the full row as conclusion. -/
theorem directed_graph_lemma (E : Finset Arc) (hE : E.card ≤ 6) (hP : 20 ≤ P6 E) :
    ∃ a : Vertex, E = univ.image (fun j : Vertex => (a, j)) := by
  obtain ⟨a, ha⟩ := full_row_of_partitionCount E hE hP
  let R := univ.image (fun j : Vertex => (a, j))
  have hsub : R ⊆ E := by
    intro p hp
    obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hp
    exact ha j
  have hcard : R.card = 6 := by
    rw [Finset.card_image_of_injective _ (fun j k h => (Prod.mk.inj h).2)]
    decide
  exact ⟨a, (Finset.eq_of_subset_of_card_le hsub (by omega)).symm⟩


end WaringEsymm4.QuinticGraph
