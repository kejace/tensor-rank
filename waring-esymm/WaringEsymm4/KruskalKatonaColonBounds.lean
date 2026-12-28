module

public import WaringEsymm4.DerivativeTransferBounds

import Mathlib.Combinatorics.SetFamily.KruskalKatona

/-!
# Kruskal–Katona Colon Bounds & W28 Theorem K

We formalize W28 Lemmas 1, 2, 3, Theorem K (§3.4), and the §4 threshold kill unconditionally
over `ℂ`:

1. **Exact Kruskal–Katona Bound `kk2` (`kk2`, `kk2_table_le_21`, `card_triangles_le_kk2`):**
   Writing `u = C(a, 2) + b` (`0 ≤ b < a`), `kk2 u = C(a, 3) + C(b, 2)`. Using Mathlib's
   `Finset.kruskal_katona`, any family `𝒯` of 3-subsets whose 2-element faces lie in a family `ℰ`
   of 2-subsets satisfies `𝒯.card ≤ kk2 ℰ.card`.

2. **Simplicial Complex Extraction for `P ⊇ Q` (W28 Lemma 2):**
   For any graded ideal `P ⊇ Q` through degree `D`, the standard monomials of `S / P` form a
   simplicial complex `sqfreeFacesOf P`, yielding `H(S/P, 3) ≤ kk2 (H(S/P, 2))` and
   `H(S/P, e) ≥ 1 ⇒ C(e, k) ≤ H(S/P, k)`. Applied to `𝔅 = (F^⊥ : J)` for `F = σ_{6, n}`,
   `x_3 ≤ kk2 x_4` and `x_1 ≥ 1 ⇒ x_4 ≥ 10`.

3. **Elementary Small-Value Macaulay Growth (`hilbert_succ_le_of_le_deg`,
   `hilbert_succ_le_add_one_of_le_two_mul_deg`, `hilbert_strict_lt_of_lt_top`):**
   For any graded ideal `W` and `1 ≤ d`, `H_W(d) ≤ d ⇒ H_W(d+1) ≤ H_W(d)` and
   `H_W(d) ≤ 2*d ⇒ H_W(d+1) ≤ H_W(d) + 1`, proved unconditionally by variable-splitting induction.

4. **W28 Lemma 1 (Exact Colon Duality) & Lemma 3 (Exact `Q`-Chain):**
   `H(S/𝔅, e) = x_{6-e}`, `h_J(d - 2) ≤ s_d(J)`, `k_d(J) + h_J(d - 2) ≤ h_J(d)`,
   `h_F(d) - x_d ≤ k_d(J)`, `x_3 + ε_3 = δ_3`, `ε_3 + h_J(1) ≤ M_3`, `x_6 = 1`, and
   `(★) n ≤ δ_3`.

5. **W28 Theorem K (`sigma68_rank66_theoremK`, `sigma67_rank45_theoremK`, `satAt` packages) &
   W28 §4 Threshold Kill (`w26_threshold_impossible`):**
   - `σ_{6,8}`, `r = 66`: `δ_4 ≥ 10, δ_3 ≥ 11, δ_5 ≥ 7` (`h_J(4) ≤ 56, h_J(3) ≤ 55, h_J(5) ≤ 59`);
     and when `ε_3 = 0` (`s_3 = 10`), `δ_4 ≥ 14, δ_3 ≥ 15` (`h_J(4) ≤ 52, h_J(3) ≤ 51`).
   - `σ_{6,7}`, `r = 45`: `δ_4 ≥ 6, δ_3 ≥ 7, δ_5 ≥ 5` (`h_J(4) ≤ 39, h_J(3) ≤ 38, h_J(5) ≤ 40`);
     and when `s_3 ≥ 9` (`ε_3 ≤ 1`), `δ_4 ≥ 10, δ_3 ≥ 11` (`h_J(4) ≤ 35, h_J(3) ≤ 34`).
   - Threshold kill: `ε_3 = 0 ∧ x_5 = 5 ∧ δ_4 ≤ 6` is impossible (`x_3 ≥ 8 ⇒ x_4 = 10 > 6`).
-/

@[expose] public section

namespace WaringEsymm4

open Finset MvPolynomial BorderApolarity

/-! ### 1. Exact Kruskal–Katona Bound `kk2` for Triangles from Edges -/

section KruskalKatonaTwo

/-- Largest `a` with `Nat.choose a 2 ≤ u` (always `1 ≤ a` and `u - C(a, 2) < a`). -/
def kk2Top (u : ℕ) : ℕ :=
  ((Finset.range (u + 2)).filter fun a => Nat.choose a 2 ≤ u).max'
    ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), by simp⟩⟩

/-- Exact Kruskal–Katona upper bound `KK_2(u)` on the number of triangles in a graph with `u` edges:
writing `u = C(a, 2) + b` with `0 ≤ b < a`, `kk2 u = C(a, 3) + C(b, 2)`. -/
def kk2 (u : ℕ) : ℕ :=
  let a := kk2Top u
  Nat.choose a 3 + Nat.choose (u - Nat.choose a 2) 2

private theorem choose_two_eq (a : ℕ) : 2 * Nat.choose a 2 = a * (a - 1) := by
  cases a with
  | zero => rfl
  | succ k =>
    rw [Nat.choose_two_right]
    have heven : 2 ∣ (k + 1) * k := by
      rcases Nat.even_or_odd k with ⟨m, rfl⟩ | ⟨m, rfl⟩
      · exact ⟨(m + m + 1) * m, by ring⟩
      · exact ⟨(m + 1) * (2 * m + 1), by ring⟩
    have hdiv := Nat.mul_div_cancel' heven
    simpa [Nat.add_sub_cancel] using hdiv

private theorem choose_two_succ (a : ℕ) : Nat.choose (a + 1) 2 = Nat.choose a 2 + a := by
  rw [Nat.choose_succ_succ, Nat.choose_one_right, add_comm]

private theorem kk2Top_spec (u : ℕ) :
    1 ≤ kk2Top u ∧ Nat.choose (kk2Top u) 2 ≤ u ∧ u < Nat.choose (kk2Top u + 1) 2 := by
  let S := (Finset.range (u + 2)).filter fun a => Nat.choose a 2 ≤ u
  have hmem : kk2Top u ∈ S := Finset.max'_mem S _
  have h1mem : 1 ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), by simp⟩
  have hge1 : 1 ≤ kk2Top u := Finset.le_max' S 1 h1mem
  have hle : Nat.choose (kk2Top u) 2 ≤ u := (Finset.mem_filter.mp hmem).2
  have hlt : u < Nat.choose (kk2Top u + 1) 2 := by
    by_contra hnot
    have hle' : Nat.choose (kk2Top u + 1) 2 ≤ u := Nat.le_of_not_lt hnot
    have hlt_range : kk2Top u + 1 < u + 2 := by
      have h2 := choose_two_eq (kk2Top u + 1)
      have hsub : kk2Top u + 1 - 1 = kk2Top u := Nat.add_sub_cancel _ 1
      rw [hsub] at h2
      by_contra hbig
      have hge : u + 2 ≤ kk2Top u + 1 := by omega
      have hprod : (u + 2) * (u + 1) ≤ (kk2Top u + 1) * kk2Top u :=
        Nat.mul_le_mul hge (by omega)
      nlinarith
    have hmem' : kk2Top u + 1 ∈ S :=
      Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hlt_range, hle'⟩
    have hmax := Finset.le_max' S (kk2Top u + 1) hmem'
    change kk2Top u + 1 ≤ kk2Top u at hmax
    omega
  exact ⟨hge1, hle, hlt⟩

public theorem kk2Top_eq_of_decomp {u a b : ℕ} (hb : b < a) (hu : u = Nat.choose a 2 + b) :
    kk2Top u = a := by
  have ⟨_, hle, hlt⟩ := kk2Top_spec u
  have hpas := choose_two_succ a
  apply le_antisymm
  · by_contra hgt
    have hge : a + 1 ≤ kk2Top u := by omega
    have hm := Nat.choose_le_choose 2 hge
    omega
  · by_contra hlt'
    have hle' : kk2Top u + 1 ≤ a := by omega
    have hm := Nat.choose_le_choose 2 hle'
    omega

public theorem kk2_eq_of_decomp {u a b : ℕ} (hb : b < a) (hu : u = Nat.choose a 2 + b) :
    kk2 u = Nat.choose a 3 + Nat.choose b 2 := by
  unfold kk2
  dsimp only
  rw [kk2Top_eq_of_decomp hb hu, hu, Nat.add_sub_cancel_left]

public theorem kk2_choose_two (a : ℕ) : kk2 (Nat.choose a 2) = Nat.choose a 3 := by
  cases a with
  | zero => decide
  | succ k =>
    simpa using kk2_eq_of_decomp (u := Nat.choose (k + 1) 2) (a := k + 1) (b := 0)
      (by omega) (by simp)

public theorem kk2_mono : Monotone kk2 := by
  intro u v huv
  have ⟨ha1, hale, halt⟩ := kk2Top_spec u
  have ⟨hc1, hcle, hclt⟩ := kk2Top_spec v
  set a := kk2Top u
  set c := kk2Top v
  have hba : u - Nat.choose a 2 < a := by
    have := choose_two_succ a; omega
  have hdc : v - Nat.choose c 2 < c := by
    have := choose_two_succ c; omega
  have hac : a ≤ c := by
    by_contra hlt
    have hge : c + 1 ≤ a := by omega
    have hm := Nat.choose_le_choose 2 hge
    omega
  unfold kk2
  change Nat.choose a 3 + Nat.choose (u - Nat.choose a 2) 2 ≤
    Nat.choose c 3 + Nat.choose (v - Nat.choose c 2) 2
  rcases hac.eq_or_lt with heq | hlt
  · rw [heq]
    exact Nat.add_le_add_left (Nat.choose_le_choose 2 (by omega)) _
  · have hb2 : Nat.choose (u - Nat.choose a 2) 2 ≤ Nat.choose a 2 :=
      Nat.choose_le_choose 2 (by omega)
    have hpas : Nat.choose a 3 + Nat.choose a 2 = Nat.choose (a + 1) 3 := by
      rw [Nat.choose_succ_succ, add_comm]
    have h3 : Nat.choose (a + 1) 3 ≤ Nat.choose c 3 := Nat.choose_le_choose 3 (by omega)
    omega

/-- Exact Kruskal–Katona table `KK_2(u)` for `u = 0, …, 21`. -/
public theorem kk2_table_le_21 :
    (List.range 22).map kk2 =
      [0, 0, 0, 1, 1, 2, 4, 4, 5, 7, 10, 10, 11, 13, 16, 20, 20, 21, 23, 26, 30, 35] := by
  decide

private theorem card_filter_lt_fin {n : ℕ} (z : Fin n) :
    (Finset.univ.filter fun w : Fin n => w < z).card = z.val := by
  rw [← Finset.card_range z.val]
  refine Finset.card_bij (fun w _ => w.val) ?_ ?_ ?_
  · intro w hw
    exact Finset.mem_range.mpr (Finset.mem_filter.mp hw).2
  · intro w₁ _ w₂ _ h; exact Fin.ext h
  · intro m hm
    have hmz : m < z.val := Finset.mem_range.mp hm
    exact ⟨⟨m, hmz.trans z.isLt⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hmz⟩, rfl⟩

private theorem card_filter_le_fin {n : ℕ} (y : Fin n) :
    (Finset.univ.filter fun w : Fin n => w ≤ y).card = y.val + 1 := by
  rw [← Finset.card_range (y.val + 1)]
  refine Finset.card_bij (fun w _ => w.val) ?_ ?_ ?_
  · intro w hw
    have hle : w.val ≤ y.val := (Finset.mem_filter.mp hw).2
    exact Finset.mem_range.mpr (by omega)
  · intro w₁ _ w₂ _ h; exact Fin.ext h
  · intro m hm
    have hmy : m ≤ y.val := Nat.lt_succ_iff.mp (Finset.mem_range.mp hm)
    exact ⟨⟨m, Nat.lt_of_le_of_lt hmy y.isLt⟩,
      Finset.mem_filter.mpr ⟨Finset.mem_univ _, hmy⟩, rfl⟩

private theorem card_initSeg_pair {n : ℕ} {y z : Fin n} (hyz : y < z) :
    (Finset.Colex.initSeg ({y, z} : Finset (Fin n))).card = Nat.choose z.val 2 + y.val + 1 := by
  classical
  let I := Finset.Colex.initSeg ({y, z} : Finset (Fin n))
  have hp_card : ({y, z} : Finset (Fin n)).card = 2 := Finset.card_pair hyz.ne
  rw [← Finset.card_filter_add_card_filter_not (s := I) (p := fun t => z ∈ t)]
  let A := Finset.powersetCard 2 (Finset.univ.filter fun w : Fin n => w < z)
  let B := (Finset.univ.filter fun w : Fin n => w ≤ y).image fun w => ({w, z} : Finset (Fin n))
  have hA : I.filter (fun t => z ∉ t) = A := by
    ext t
    simp only [I, A, Finset.mem_filter, Finset.Colex.mem_initSeg, hp_card, Finset.mem_powersetCard,
      Finset.subset_iff, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨⟨ht2, hle⟩, hzt⟩
      refine ⟨fun w hwt => ?_, ht2.symm⟩
      have hwle : w ≤ z := Finset.Colex.forall_le_mono hle
        (by intro b hb; simp only [Finset.mem_insert, Finset.mem_singleton] at hb
            rcases hb with rfl | rfl; exact hyz.le; exact le_rfl) w hwt
      exact lt_of_le_of_ne hwle (fun h => hzt (h ▸ hwt))
    · rintro ⟨hsub, ht2⟩
      refine ⟨⟨ht2.symm, ?_⟩, fun hzt => lt_irrefl z (hsub hzt)⟩
      exact (Finset.Colex.toColex_lt_toColex_iff_exists_forall_lt.mpr
        ⟨z, by simp, fun hzt => lt_irrefl z (hsub hzt), fun w hwt _ => hsub hwt⟩).le
  have hB : I.filter (fun t => z ∈ t) = B := by
    ext t
    simp only [I, B, Finset.mem_filter, Finset.Colex.mem_initSeg, hp_card, Finset.mem_image,
      Finset.mem_univ, true_and]
    constructor
    · rintro ⟨⟨ht2, hle⟩, hzt⟩
      have hcard_er : (t.erase z).card = 1 := by
        rw [Finset.card_erase_of_mem hzt, ← ht2]
      obtain ⟨w, hw⟩ := Finset.card_eq_one.mp hcard_er
      have hwne : w ≠ z := by
        have hmem : w ∈ t.erase z := hw ▸ Finset.mem_singleton_self w
        exact (Finset.mem_erase.mp hmem).1
      have ht_eq : t = {w, z} := by
        rw [← Finset.insert_erase hzt, hw, Finset.pair_comm]
      have hwy : w ≤ y := by
        rw [ht_eq] at hle
        have hle' := (Finset.Colex.insert_le_insert (s := {z}) (a := w) (b := y)
          (by simp [hwne]) (by simp [hyz.ne])).mp hle
        exact hle'
      exact ⟨w, hwy, ht_eq.symm⟩
    · rintro ⟨w, hwy, rfl⟩
      have hwz : w < z := lt_of_le_of_lt hwy hyz
      refine ⟨⟨(Finset.card_pair hwz.ne).symm, ?_⟩, by simp⟩
      exact (Finset.Colex.insert_le_insert (s := {z}) (a := w) (b := y)
        (by simp [hwz.ne]) (by simp [hyz.ne])).mpr hwy
  have hAcard : A.card = Nat.choose z.val 2 := by
    rw [Finset.card_powersetCard, card_filter_lt_fin]
  have hBcard : B.card = y.val + 1 := by
    rw [Finset.card_image_of_injOn, card_filter_le_fin]
    intro w₁ hw₁ w₂ hw₂ heq
    have hw₁z : w₁ ≠ z := (lt_of_le_of_lt (Finset.mem_filter.mp hw₁).2 hyz).ne
    dsimp only at heq
    have hmem : w₁ ∈ ({w₂, z} : Finset (Fin n)) := by
      rw [← heq]; exact Finset.mem_insert_self w₁ {z}
    simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
    exact hmem.resolve_right hw₁z
  rw [hB, hA, hBcard, hAcard]
  omega

private theorem card_initSeg_triple {n : ℕ} (hn : 0 < n) {y z : Fin n}
    (hy0 : (⟨0, hn⟩ : Fin n) < y) (hyz : y < z) :
    (Finset.Colex.initSeg ({⟨0, hn⟩, y, z} : Finset (Fin n))).card =
      Nat.choose z.val 3 + Nat.choose y.val 2 + 1 := by
  classical
  let z0 : Fin n := ⟨0, hn⟩
  let s : Finset (Fin n) := {z0, y, z}
  let I := Finset.Colex.initSeg s
  have hz0y : z0 ≠ y := hy0.ne
  have hz0z : z0 ≠ z := (hy0.trans hyz).ne
  have hs_card : s.card = 3 := by
    rw [Finset.card_insert_of_notMem (by simp [hz0y, hz0z]), Finset.card_pair hyz.ne]
  rw [← Finset.card_filter_add_card_filter_not (s := I) (p := fun t => z ∈ t)]
  let A := Finset.powersetCard 3 (Finset.univ.filter fun w : Fin n => w < z)
  let B := (Finset.powersetCard 2 (Finset.univ.filter fun w : Fin n => w < y)).image
    (fun u => insert z u)
  have hA : I.filter (fun t => z ∉ t) = A := by
    ext t
    simp only [I, A, Finset.mem_filter, Finset.Colex.mem_initSeg, hs_card, Finset.mem_powersetCard,
      Finset.subset_iff, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨⟨ht3, hle⟩, hzt⟩
      refine ⟨fun w hwt => ?_, ht3.symm⟩
      have hwle : w ≤ z := Finset.Colex.forall_le_mono hle
        (by intro b hb; simp only [s, Finset.mem_insert, Finset.mem_singleton] at hb
            rcases hb with rfl | rfl | rfl
            · exact (hy0.trans hyz).le
            · exact hyz.le
            · exact le_rfl) w hwt
      exact lt_of_le_of_ne hwle (fun h => hzt (h ▸ hwt))
    · rintro ⟨hsub, ht3⟩
      refine ⟨⟨ht3.symm, ?_⟩, fun hzt => lt_irrefl z (hsub hzt)⟩
      exact (Finset.Colex.toColex_lt_toColex_iff_exists_forall_lt.mpr
        ⟨z, by simp [s], fun hzt => lt_irrefl z (hsub hzt), fun w hwt _ => hsub hwt⟩).le
  have hB : I.filter (fun t => z ∈ t) = insert s B := by
    ext t
    simp only [I, B, Finset.mem_filter, Finset.Colex.mem_initSeg, hs_card, Finset.mem_insert,
      Finset.mem_image, Finset.mem_powersetCard, Finset.subset_iff, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨⟨ht3, hle⟩, hzt⟩
      have hser : s.erase z = {z0, y} := by
        ext w
        simp only [s, Finset.mem_erase, Finset.mem_insert, Finset.mem_singleton]
        constructor
        · rintro ⟨hne, rfl | rfl | rfl⟩
          · exact Or.inl rfl
          · exact Or.inr rfl
          · exact (hne rfl).elim
        · rintro (rfl | rfl)
          · exact ⟨hz0z, Or.inl rfl⟩
          · exact ⟨hyz.ne, Or.inr (Or.inl rfl)⟩
      have her_le : toColex (t.erase z) ≤ toColex ({z0, y} : Finset (Fin n)) := by
        rw [← hser, ← Finset.sdiff_singleton_eq_erase, ← Finset.sdiff_singleton_eq_erase]
        exact (Finset.Colex.toColex_sdiff_le_toColex_sdiff
          (Finset.singleton_subset_iff.mpr hzt)
          (Finset.singleton_subset_iff.mpr (by simp [s]))).mpr hle
      have her_card : (t.erase z).card = 2 := by
        rw [Finset.card_erase_of_mem hzt, ← ht3]
      by_cases hy_mem : y ∈ t.erase z
      · left
        have h1 : ((t.erase z).erase y).card = 1 := by
          rw [Finset.card_erase_of_mem hy_mem, her_card]
        obtain ⟨w, hw⟩ := Finset.card_eq_one.mp h1
        have hwne : w ≠ y := (Finset.mem_erase.mp (hw ▸ Finset.mem_singleton_self w)).1
        have her_eq : t.erase z = {w, y} := by
          rw [← Finset.insert_erase hy_mem, hw, Finset.pair_comm]
        rw [her_eq] at her_le
        have hwle0 : w ≤ z0 :=
          (Finset.Colex.insert_le_insert (s := {y}) (a := w) (b := z0)
            (by simp [hwne]) (by simp [hz0y])).mp her_le
        have hw0 : w = z0 := Fin.ext (Nat.eq_zero_of_le_zero hwle0)
        rw [← Finset.insert_erase hzt, her_eq, hw0]
        ext x; simp [s]; tauto
      · right
        refine ⟨t.erase z, ⟨fun w hw => ?_, her_card⟩, Finset.insert_erase hzt⟩
        have hwle : w ≤ y := Finset.Colex.forall_le_mono her_le
          (by intro b hb; simp only [Finset.mem_insert, Finset.mem_singleton] at hb
              rcases hb with rfl | rfl; exact hy0.le; exact le_rfl) w hw
        exact lt_of_le_of_ne hwle (fun h => hy_mem (h ▸ hw))
    · rintro (rfl | ⟨u, ⟨hsub, hu2⟩, rfl⟩)
      · exact ⟨⟨hs_card.symm, le_rfl⟩, by simp [s]⟩
      · have hzu : z ∉ u := fun h => not_lt_of_gt hyz (hsub h)
        have hcard : (insert z u).card = 3 := by
          rw [Finset.card_insert_of_notMem hzu, hu2]
        refine ⟨⟨hcard.symm, ?_⟩, Finset.mem_insert_self z u⟩
        have hyu : y ∉ u := fun h => lt_irrefl y (hsub h)
        exact (Finset.Colex.toColex_lt_toColex_iff_exists_forall_lt.mpr
          ⟨y, by simp [s], fun h => by
            simp only [Finset.mem_insert] at h
            rcases h with h | h
            · exact hyz.ne h
            · exact hyu h,
            fun w hw _ => by
              simp only [Finset.mem_insert] at hw
              rcases hw with rfl | hw
              · exfalso; simp [s] at *
              · exact hsub hw⟩).le
  have hs_not_B : s ∉ B := by
    intro hsB
    obtain ⟨u, hu, heq⟩ := Finset.mem_image.mp hsB
    have hsub := (Finset.mem_powersetCard.mp hu).1
    have hy_in : y ∈ insert z u := heq ▸ (by simp [s] : y ∈ s)
    simp only [Finset.mem_insert] at hy_in
    rcases hy_in with h | h
    · exact hyz.ne h
    · exact lt_irrefl y (Finset.mem_filter.mp (hsub h)).2
  have hAcard : A.card = Nat.choose z.val 3 := by
    rw [Finset.card_powersetCard, card_filter_lt_fin]
  have hBcard : B.card = Nat.choose y.val 2 := by
    rw [Finset.card_image_of_injOn, Finset.card_powersetCard, card_filter_lt_fin]
    intro u₁ hu₁ u₂ hu₂ heq
    have hz1 : z ∉ u₁ := fun h => not_lt_of_gt hyz (Finset.mem_filter.mp
      ((Finset.mem_powersetCard.mp hu₁).1 h)).2
    have hz2 : z ∉ u₂ := fun h => not_lt_of_gt hyz (Finset.mem_filter.mp
      ((Finset.mem_powersetCard.mp hu₂).1 h)).2
    have := congrArg (fun t => t.erase z) heq
    simpa [Finset.erase_insert hz1, Finset.erase_insert hz2] using this
  rw [hB, Finset.card_insert_of_notMem hs_not_B, hA, hBcard, hAcard]
  omega

/-- **Exact Kruskal–Katona Theorem for Triangles from Edges:**
if `𝒯` is a family of 3-subsets of `Fin n` every 2-subset of which belongs to `ℰ` (a family of
2-subsets), then `𝒯.card ≤ kk2 ℰ.card`. -/
public theorem card_triangles_le_kk2 {n : ℕ}
    (ℰ 𝒯 : Finset (Finset (Fin n)))
    (h𝒯 : ∀ t ∈ 𝒯, t.card = 3)
    (hdown : ∀ t ∈ 𝒯, ∀ e ⊆ t, e.card = 2 → e ∈ ℰ) :
    𝒯.card ≤ kk2 ℰ.card := by
  classical
  by_cases hn3 : n < 3
  · have hTe : 𝒯 = ∅ := by
      rw [Finset.eq_empty_iff_forall_notMem]
      intro t ht
      have hc := (Finset.card_le_univ t).trans_eq (Fintype.card_fin n)
      have := h𝒯 t ht
      omega
    rw [hTe, Finset.card_empty]
    exact Nat.zero_le _
  by_cases hfull : Nat.choose n 2 ≤ ℰ.card
  · have hTle : 𝒯.card ≤ Nat.choose n 3 := by
      have hsub : 𝒯 ⊆ (Finset.univ : Finset (Fin n)).powersetCard 3 := fun t ht =>
        Finset.mem_powersetCard.mpr ⟨Finset.subset_univ t, h𝒯 t ht⟩
      exact (Finset.card_le_card hsub).trans (by rw [Finset.card_powersetCard, Finset.card_univ,
        Fintype.card_fin])
    exact hTle.trans ((kk2_choose_two n).symm.le.trans (kk2_mono hfull))
  · have hn0 : 0 < n := by omega
    have ⟨ha1, hale, halt⟩ := kk2Top_spec ℰ.card
    set a := kk2Top ℰ.card
    set b := ℰ.card - Nat.choose a 2
    have hba : b < a := by have := choose_two_succ a; omega
    have han : a < n := by
      by_contra hge
      have := Nat.choose_le_choose 2 (show n ≤ a by omega)
      omega
    let m1 : ℕ := max b 1
    let m2 : ℕ := max a 2
    have hm1_pos : 0 < m1 := by omega
    have hm1_lt_m2 : m1 < m2 := by omega
    have hm2_lt_n : m2 < n := by omega
    let z0 : Fin n := ⟨0, hn0⟩
    let y : Fin n := ⟨m1, hm1_lt_m2.trans hm2_lt_n⟩
    let z : Fin n := ⟨m2, hm2_lt_n⟩
    let s : Finset (Fin n) := {z0, y, z}
    have hCcard : (Finset.Colex.initSeg s).card = kk2 ℰ.card + 1 := by
      rw [card_initSeg_triple hn0 (show z0 < y from hm1_pos) (show y < z from hm1_lt_m2)]
      change Nat.choose m2 3 + Nat.choose m1 2 + 1 = Nat.choose a 3 + Nat.choose b 2 + 1
      by_cases ha2 : a ≤ 2
      · have hm2e : m2 = 2 := by omega
        have hm1e : m1 = 1 := by omega
        have hc3 : Nat.choose a 3 = 0 := Nat.choose_eq_zero_of_lt (by omega)
        have hc2 : Nat.choose b 2 = 0 := Nat.choose_eq_zero_of_lt (by omega)
        rw [hm2e, hm1e, hc3, hc2]; decide
      · have hm2e : m2 = a := by omega
        rw [hm2e]
        by_cases hb1 : b ≤ 1
        · have hm1e : m1 = 1 := by omega
          have hc2 : Nat.choose b 2 = 0 := Nat.choose_eq_zero_of_lt (by omega)
          have h12 : Nat.choose 1 2 = 0 := by decide
          rw [hm1e, hc2, h12]
        · have hm1e : m1 = b := by omega
          rw [hm1e]
    by_contra hgt
    have hCleT : (Finset.Colex.initSeg s).card ≤ 𝒯.card := by omega
    have hs_card : s.card = 3 := by
      rw [Finset.card_insert_of_notMem (by simp [z0, y, z, Fin.ext_iff]; omega),
        Finset.card_pair (show y ≠ z from (show y < z from hm1_lt_m2).ne)]
    have hkk := Finset.kruskal_katona (r := 3) (𝒜 := 𝒯) (𝒞 := Finset.Colex.initSeg s)
      (fun t ht => h𝒯 t ht) hCleT (hs_card ▸ Finset.Colex.isInitSeg_initSeg)
    have hmin : s.min' ⟨z0, by simp [s]⟩ = z0 := by
      apply le_antisymm
      · exact Finset.min'_le s z0 (by simp [s])
      · exact Finset.le_min' s _ _ fun w _ => Nat.zero_le w.val
    have her : s.erase z0 = ({y, z} : Finset (Fin n)) := by
      ext w
      simp only [s, Finset.mem_erase, Finset.mem_insert, Finset.mem_singleton]
      have hyne : y ≠ z0 := (show z0 < y from hm1_pos).ne'
      have hzne : z ≠ z0 := (show z0 < z from hm1_pos.trans hm1_lt_m2).ne'
      constructor
      · rintro ⟨hne, rfl | rfl | rfl⟩
        · exact (hne rfl).elim
        · exact Or.inl rfl
        · exact Or.inr rfl
      · rintro (rfl | rfl)
        · exact ⟨hyne, Or.inr (Or.inl rfl)⟩
        · exact ⟨hzne, Or.inr (Or.inr rfl)⟩
    have hsh_C : (Finset.shadow (Finset.Colex.initSeg s)).card =
        Nat.choose m2 2 + m1 + 1 := by
      rw [Finset.Colex.shadow_initSeg ⟨z0, by simp [s]⟩, hmin, her,
        card_initSeg_pair (show y < z from hm1_lt_m2)]
    have hsh_sub : Finset.shadow 𝒯 ⊆ ℰ := by
      intro e he
      obtain ⟨t, ht, het, hcard⟩ := Finset.mem_shadow_iff_exists_mem_card_add_one.mp he
      have ht3 := h𝒯 t ht
      exact hdown t ht e het (by omega)
    have hsh_le : (Finset.shadow 𝒯).card ≤ ℰ.card := Finset.card_le_card hsh_sub
    have hm2_ge : Nat.choose a 2 ≤ Nat.choose m2 2 := Nat.choose_le_choose 2 (le_max_left a 2)
    have hm1_ge : b ≤ m1 := le_max_left b 1
    omega

end KruskalKatonaTwo

/-! ### 2. Simplicial Complex Extraction for `P ⊇ Q` (W28 Lemma 2) -/

section SimplicialComplexOfIdeal

private def expSupport {n m : ℕ} (α : OrderedExp n m) : Finset (Fin n) :=
  Finset.univ.filter fun i => (α.1 i : ℕ) = 1

private theorem expSupport_card {n m : ℕ} (α : OrderedExp n m) (hα : isSquarefreeExp α) :
    (expSupport α).card = m := by
  have hsum : (∑ i : Fin n, if (α.1 i : ℕ) = 1 then 1 else 0) = ∑ i : Fin n, (α.1 i : ℕ) :=
    Finset.sum_congr rfl fun i _ => by have := hα i; split_ifs <;> omega
  unfold expSupport
  rw [Finset.card_eq_sum_ones, Finset.sum_filter, hsum]
  exact α.2

private theorem expSupport_inj {n m : ℕ} {α β : OrderedExp n m}
    (hα : isSquarefreeExp α) (hβ : isSquarefreeExp β) (heq : expSupport α = expSupport β) :
    α = β := by
  apply Subtype.ext; funext i; apply Fin.ext
  have hi : ((α.1 i : ℕ) = 1) ↔ ((β.1 i : ℕ) = 1) := by
    simpa [expSupport] using Finset.ext_iff.mp heq i
  have := hα i; have := hβ i; omega

/-- Surviving squarefree faces of degree `d` for a graded ideal `P ⊇ Q`. -/
private noncomputable def sqfreeFacesOf {n D : ℕ}
    (P : (e : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n e.val))
    (d : ℕ) (hd : d ≤ D) : Finset (Finset (Fin n)) := by
  classical
  exact (Finset.univ \ leadingIndices (degPiece P d hd)).image expSupport

private theorem std_squarefree_of_Q_le {n D : ℕ}
    {P : (e : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n e.val)}
    (hQ : ∀ e : Fin (D + 1), Q (K := ℂ) n e.val ≤ P e)
    (d : ℕ) (hd : d ≤ D) {α : OrderedExp n d}
    (hα : α ∈ Finset.univ \ leadingIndices (degPiece P d hd)) :
    isSquarefreeExp α := by
  classical
  by_contra h
  have hmemQ : α ∈ Q_monoms n d := by simp [Q_monoms, h]
  have hleadQ : α ∈ leadingIndices (Q (K := ℂ) n d) := by
    rw [Q, leadingIndices_coordinateSpace]; exact hmemQ
  exact (Finset.mem_sdiff.mp hα).2 (leadingIndices_mono (hQ ⟨d, by omega⟩) hleadQ)

private theorem sqfreeFacesOf_sized {n D : ℕ}
    {P : (e : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n e.val)}
    (hQ : ∀ e : Fin (D + 1), Q (K := ℂ) n e.val ≤ P e)
    (d : ℕ) (hd : d ≤ D) {s : Finset (Fin n)} (hs : s ∈ sqfreeFacesOf P d hd) :
    s.card = d := by
  classical
  obtain ⟨α, hα, rfl⟩ := Finset.mem_image.mp hs
  exact expSupport_card α (std_squarefree_of_Q_le hQ d hd hα)

private theorem sqfreeFacesOf_card {n D : ℕ}
    {P : (e : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n e.val)}
    (hQ : ∀ e : Fin (D + 1), Q (K := ℂ) n e.val ≤ P e)
    (d : ℕ) (hd : d ≤ D) :
    (sqfreeFacesOf P d hd).card =
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece P d hd) := by
  classical
  rw [sqfreeFacesOf, Finset.card_image_of_injOn]
  · have hfq := (degPiece P d hd).finrank_quotient_add_finrank
    have hv : Module.finrank ℂ (HomogPoly (K := ℂ) n d) = Fintype.card (OrderedExp n d) := by
      simp [HomogPoly]
    have hl := leadingMonomials_card_eq_finrank (degPiece P d hd)
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, hl, ← hv, ← hfq,
      Nat.add_sub_cancel]
  · intro α hα β hβ heq
    exact expSupport_inj (std_squarefree_of_Q_le hQ d hd hα)
      (std_squarefree_of_Q_le hQ d hd hβ) heq

private theorem sqfreeFacesOf_downward {n D : ℕ}
    {P : (e : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n e.val)}
    (hP : IsGradedIdeal P) (hQ : ∀ e : Fin (D + 1), Q (K := ℂ) n e.val ≤ P e)
    (d k : ℕ) (hkd : k ≤ d) (hd : d ≤ D)
    {s u : Finset (Fin n)} (hs : s ∈ sqfreeFacesOf P d hd)
    (hus : u ⊆ s) (hu : u.card = k) :
    u ∈ sqfreeFacesOf P k (by omega) := by
  classical
  obtain ⟨α, hα, hαs⟩ := Finset.mem_image.mp hs
  have hαsf := std_squarefree_of_Q_le hQ d hd hα
  let γ : OrderedExp n (d - k) :=
    ⟨fun i => ⟨if i ∈ s \ u then 1 else 0, by
      split_ifs with hi
      · have hpos : 0 < (s \ u).card := Finset.card_pos.mpr ⟨i, hi⟩
        rw [Finset.card_sdiff_of_subset hus, ← hαs, expSupport_card α hαsf, hu] at hpos
        omega
      · omega⟩, by
        have hs' : (∑ i : Fin n, if i ∈ s \ u then 1 else 0) = (s \ u).card := by
          rw [← Finset.sum_filter, Finset.filter_mem_eq_inter, Finset.univ_inter,
            Finset.sum_const, smul_eq_mul, mul_one]
        rw [hs', Finset.card_sdiff_of_subset hus, ← hαs, expSupport_card α hαsf, hu]⟩
  let β : OrderedExp n k :=
    ⟨fun i => ⟨if i ∈ u then 1 else 0, by
      split_ifs with hi
      · have hpos : 0 < u.card := Finset.card_pos.mpr ⟨i, hi⟩; omega
      · omega⟩, by
        have hs' : (∑ i : Fin n, if i ∈ u then 1 else 0) = u.card := by simp
        rw [hs', hu]⟩
  have hadd : addExpTo (by omega : k + (d - k) = d) γ β = α := by
    apply Subtype.ext; funext i; apply Fin.ext
    change (if i ∈ u then 1 else 0) + (if i ∈ s \ u then 1 else 0) = (α.1 i : ℕ)
    have his : i ∈ s ↔ (α.1 i : ℕ) = 1 := by
      rw [← hαs]; simp [expSupport]
    have hle1 := hαsf i
    by_cases hiu : i ∈ u
    · have : i ∈ s := hus hiu
      simp [hiu, Finset.mem_sdiff]; exact his.mp this |>.symm
    · by_cases hi : i ∈ s
      · simp [hiu, hi, Finset.mem_sdiff]; exact his.mp hi |>.symm
      · simp [hiu, hi, Finset.mem_sdiff]
        have : (α.1 i : ℕ) ≠ 1 := fun h => hi (his.mpr h)
        omega
  have hβstd : β ∈ Finset.univ \ leadingIndices (degPiece P k (by omega)) := by
    refine Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, fun hlead => (Finset.mem_sdiff.mp hα).2 ?_⟩
    rw [← hadd]
    exact leadingIndices_mulMonomialTo (by omega : k + (d - k) = d) γ
      (degPiece P k (by omega)) (degPiece P d hd)
      (fun p hp => mulMonomialTo_mem_of_isGradedIdeal hP (by omega) hd γ hp) hlead
  refine Finset.mem_image.mpr ⟨β, hβstd, ?_⟩
  ext i
  simp [expSupport, β]

/-- **W28 Lemma 2 (Kruskal–Katona for `P ⊇ Q`):**
for any graded ideal `P` containing `Q` through degree `D ≥ 3`,
`H(S/P, 3) ≤ kk2 (H(S/P, 2))`. -/
public theorem quotient_three_le_kk2_of_Q_le {n D : ℕ} (hD3 : 3 ≤ D)
    {P : (e : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n e.val)}
    (hP : IsGradedIdeal P) (hQ : ∀ e : Fin (D + 1), Q (K := ℂ) n e.val ≤ P e) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n 3 ⧸ degPiece P 3 hD3) ≤
      kk2 (Module.finrank ℂ (HomogPoly (K := ℂ) n 2 ⧸ degPiece P 2 (by omega))) := by
  rw [← sqfreeFacesOf_card hQ 3 hD3, ← sqfreeFacesOf_card hQ 2 (by omega)]
  exact card_triangles_le_kk2 (sqfreeFacesOf P 2 (by omega)) (sqfreeFacesOf P 3 hD3)
    (fun t ht => sqfreeFacesOf_sized hQ 3 hD3 ht)
    (fun t ht e het he2 => sqfreeFacesOf_downward hP hQ 3 2 (by omega) hD3 ht het he2)

/-- **Simplicial Face Lower Bound:** if `P ⊇ Q` is a graded ideal through `D` and
`1 ≤ H(S/P, e)` (`k ≤ e ≤ D`), then `C(e, k) ≤ H(S/P, k)`. -/
public theorem choose_le_quotient_of_Q_le_of_pos {n D k e : ℕ} (hke : k ≤ e) (heD : e ≤ D)
    {P : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hP : IsGradedIdeal P) (hQ : ∀ m : Fin (D + 1), Q (K := ℂ) n m.val ≤ P m)
    (hpos : 1 ≤ Module.finrank ℂ (HomogPoly (K := ℂ) n e ⧸ degPiece P e heD)) :
    Nat.choose e k ≤ Module.finrank ℂ (HomogPoly (K := ℂ) n k ⧸ degPiece P k (by omega)) := by
  rw [← sqfreeFacesOf_card hQ e heD] at hpos
  rw [← sqfreeFacesOf_card hQ k (by omega)]
  obtain ⟨s, hs⟩ := Finset.card_pos.mp hpos
  have hscard : s.card = e := sqfreeFacesOf_sized hQ e heD hs
  have hsub : s.powersetCard k ⊆ sqfreeFacesOf P k (by omega) := by
    intro u hu
    obtain ⟨hus, huk⟩ := Finset.mem_powersetCard.mp hu
    exact sqfreeFacesOf_downward hP hQ e k hke heD hs hus huk
  calc
    Nat.choose e k = (s.powersetCard k).card := by rw [Finset.card_powersetCard, hscard]
    _ ≤ (sqfreeFacesOf P k (by omega)).card := Finset.card_le_card hsub

/-- **W28 Lemma 2 for the Colon Ideal `𝔅 = (σ_{6, n}^⊥ : J)`:** `x_3 ≤ kk2 x_4`. -/
public theorem apolarDefect_three_le_kk2_four {n N : ℕ} (hN : 6 ≤ N)
    {J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hJ : IsGradedIdeal J) :
    apolarDefect hN (esymm (Fin n) ℂ 6) J 3 (by decide) ≤
      kk2 (apolarDefect hN (esymm (Fin n) ℂ 6) J 4 (by decide)) := by
  have h3 := gorenstein_colon_hilbert hN (esymm (Fin n) ℂ 6) J 3 (by decide)
  have h2 := gorenstein_colon_hilbert hN (esymm (Fin n) ℂ 6) J 2 (by decide)
  change Module.finrank ℂ (HomogPoly (K := ℂ) n 3 ⧸
    degPiece (apolarColon hN (esymm (Fin n) ℂ 6) J) 3 (by decide)) = _ at h3
  change Module.finrank ℂ (HomogPoly (K := ℂ) n 2 ⧸
    degPiece (apolarColon hN (esymm (Fin n) ℂ 6) J) 2 (by decide)) = _ at h2
  rw [← h3, ← h2]
  exact quotient_three_le_kk2_of_Q_le (by decide)
    (apolarColon_graded hN (esymm (Fin n) ℂ 6) hJ)
    (Q_le_apolarColon_esymm hN J)

/-- **W28 §3.4 (`J_1 ≠ 0 ⇒ x_4 ≥ 10`):** for `σ_{6, n}`, if `1 ≤ x_1`, then `10 ≤ x_4`. -/
public theorem apolarDefect_four_ge_ten_of_one_pos {n N : ℕ} (hN : 6 ≤ N)
    {J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hJ : IsGradedIdeal J)
    (hpos : 1 ≤ apolarDefect hN (esymm (Fin n) ℂ 6) J 1 (by decide)) :
    10 ≤ apolarDefect hN (esymm (Fin n) ℂ 6) J 4 (by decide) := by
  have h5 := gorenstein_colon_hilbert hN (esymm (Fin n) ℂ 6) J 5 (by decide)
  have h2 := gorenstein_colon_hilbert hN (esymm (Fin n) ℂ 6) J 2 (by decide)
  change Module.finrank ℂ (HomogPoly (K := ℂ) n 5 ⧸
    degPiece (apolarColon hN (esymm (Fin n) ℂ 6) J) 5 (by decide)) = _ at h5
  change Module.finrank ℂ (HomogPoly (K := ℂ) n 2 ⧸
    degPiece (apolarColon hN (esymm (Fin n) ℂ 6) J) 2 (by decide)) = _ at h2
  have hch := choose_le_quotient_of_Q_le_of_pos (k := 2) (e := 5) (by decide) (by decide)
    (apolarColon_graded hN (esymm (Fin n) ℂ 6) hJ)
    (Q_le_apolarColon_esymm hN J) (h5.symm ▸ hpos)
  rw [h2] at hch
  exact hch

end SimplicialComplexOfIdeal

/-! ### 3. Elementary Small-Value Macaulay Growth (`a ≤ d ⇒ c ≤ a`, `a ≤ 2d ⇒ c ≤ a + 1`) -/

section SmallValueMacaulay

private def addUnitPair {n : ℕ} (u v : OrderedExp n 1) : OrderedExp n 2 :=
  ⟨fun i => ⟨(u.1 i : ℕ) + (v.1 i : ℕ), by
    have hu := (u.1 i).isLt; have hv := (v.1 i).isLt; omega⟩,
   by rw [Finset.sum_add_distrib, u.2, v.2]⟩

private def sym2ToDegTwo {n : ℕ} : Sym2 (OrderedExp n 1) → OrderedExp n 2 :=
  Sym2.lift ⟨addUnitPair, fun u v => by
    apply Subtype.ext; funext i; apply Fin.ext
    change (u.1 i : ℕ) + (v.1 i : ℕ) = (v.1 i : ℕ) + (u.1 i : ℕ); omega⟩

private theorem degOne_downset_bound {n : ℕ}
    (A : Finset (OrderedExp n 1)) (B : Finset (OrderedExp n 2))
    (hdown : ∀ v ∈ B, ∀ (i : Fin n) (u : OrderedExp n 1), mulExponent i u = v → u ∈ A) :
    B.card ≤ Nat.choose (A.card + 1) 2 := by
  classical
  have hsub : B ⊆ A.sym2.image sym2ToDegTwo := by
    intro v hv
    obtain ⟨i, hi⟩ : ∃ i : Fin n, 1 ≤ (v.1 i : ℕ) := by
      by_contra h
      have hz : ∀ i : Fin n, (v.1 i : ℕ) = 0 := fun i => by have := not_exists.mp h i; omega
      have h2 := v.2; simp [hz] at h2
    have hd1 : (∑ k : Fin n, ((v.1 k : ℕ) - if k = i then 1 else 0)) = 1 := by
      rw [Finset.sum_tsub_distrib _ (fun k _ => by split_ifs with hk; subst hk; exact hi; omega)]
      simp [v.2]
    let u : OrderedExp n 1 := ⟨fun k => ⟨(v.1 k : ℕ) - if k = i then 1 else 0, by
      have := Finset.single_le_sum (fun t (_ : t ∈ Finset.univ) =>
        Nat.zero_le ((v.1 t : ℕ) - if t = i then 1 else 0)) (Finset.mem_univ k)
      rw [hd1] at this; omega⟩, hd1⟩
    have huv : mulExponent i u = v := by
      apply Subtype.ext; funext k; apply Fin.ext
      change (v.1 k : ℕ) - (if k = i then 1 else 0) + (if k = i then 1 else 0) = (v.1 k : ℕ)
      split_ifs with hk
      · subst hk; omega
      · omega
    have huA : u ∈ A := hdown v hv i u huv
    obtain ⟨j, hj⟩ : ∃ j : Fin n, 1 ≤ (u.1 j : ℕ) := by
      by_contra h
      have hz : ∀ j : Fin n, (u.1 j : ℕ) = 0 := fun j => by have := not_exists.mp h j; omega
      have h1 := u.2; simp [hz] at h1
    have hu_eq : u = unitExp j := by
      apply Subtype.ext; funext k; apply Fin.ext
      have hsum := u.2
      by_cases hkj : k = j
      · subst hkj
        have hle := Finset.single_le_sum (fun t (_ : t ∈ Finset.univ) => Nat.zero_le (u.1 t : ℕ))
          (Finset.mem_univ k)
        simp only [unitExp, ite_true]; omega
      · have hsp := Finset.add_sum_erase Finset.univ (fun t : Fin n => (u.1 t : ℕ)) (Finset.mem_univ j)
        have hle := Finset.single_le_sum
          (fun t (_ : t ∈ Finset.univ.erase j) => Nat.zero_le (u.1 t : ℕ))
          (Finset.mem_erase.mpr ⟨hkj, Finset.mem_univ k⟩)
        simp only [unitExp, hkj, ite_false]; omega
    have hv_eq : mulExponent j (unitExp i) = v := by
      rw [← huv, hu_eq]
      apply Subtype.ext; funext k; apply Fin.ext
      simp only [mulExponent, unitExp]; omega
    have hiA : unitExp i ∈ A := hdown v hv j (unitExp i) hv_eq
    refine Finset.mem_image.mpr ⟨s(unitExp i, u), Finset.mk_mem_sym2_iff.mpr ⟨hiA, huA⟩, ?_⟩
    change addUnitPair (unitExp i) u = v
    rw [← huv]
    apply Subtype.ext; funext k; apply Fin.ext
    simp only [addUnitPair, unitExp, mulExponent]; omega
  calc
    B.card ≤ (A.sym2.image sym2ToDegTwo).card := Finset.card_le_card hsub
    _ ≤ A.sym2.card := Finset.card_image_le
    _ = Nat.choose (A.card + 1) 2 := Finset.card_sym2 A

private theorem mulExponent_inj {n d : ℕ} (i : Fin n) :
    Function.Injective (mulExponent (n := n) (m := d) i) := by
  intro u₁ u₂ heq
  apply Subtype.ext; funext k; apply Fin.ext
  have hk := congrArg (fun x : OrderedExp n (d + 1) => (x.1 k : ℕ)) heq
  simp only [mulExponent] at hk
  omega

private theorem exists_div_at {n d : ℕ} (v : OrderedExp n (d + 1)) (i : Fin n)
    (hi : 1 ≤ (v.1 i : ℕ)) :
    ∃ u : OrderedExp n d, mulExponent i u = v := by
  have hd : (∑ k : Fin n, ((v.1 k : ℕ) - if k = i then 1 else 0)) = d := by
    rw [Finset.sum_tsub_distrib _ (fun k _ => by split_ifs with hk; subst hk; exact hi; omega)]
    simp [v.2]
  refine ⟨⟨fun k => ⟨(v.1 k : ℕ) - if k = i then 1 else 0, by
    have := Finset.single_le_sum (fun t (_ : t ∈ Finset.univ) =>
      Nat.zero_le ((v.1 t : ℕ) - if t = i then 1 else 0)) (Finset.mem_univ k)
    rw [hd] at this; omega⟩, hd⟩, ?_⟩
  apply Subtype.ext; funext k; apply Fin.ext
  change (v.1 k : ℕ) - (if k = i then 1 else 0) + (if k = i then 1 else 0) = (v.1 k : ℕ)
  split_ifs with hk
  · subst hk; omega
  · omega

private theorem split_downset_at {n d : ℕ}
    (A : Finset (OrderedExp n (d + 1))) (B : Finset (OrderedExp n (d + 2)))
    (S : Finset (Fin n))
    (hdown : ∀ v ∈ B, ∀ (j : Fin n) (u : OrderedExp n (d + 1)), mulExponent j u = v → u ∈ A)
    (hsupp : ∀ v ∈ B, ∀ k : Fin n, 1 ≤ (v.1 k : ℕ) → k ∈ S)
    (i : Fin n) (hiB : ∃ v ∈ B, 1 ≤ (v.1 i : ℕ)) :
    let A0 := A.filter fun u => (u.1 i : ℕ) = 0
    let B0 := B.filter fun v => (v.1 i : ℕ) = 0
    let Ap := Finset.univ.filter fun u : OrderedExp n d => mulExponent i u ∈ A
    let Bp := Finset.univ.filter fun v : OrderedExp n (d + 1) => mulExponent i v ∈ B
    A0.card + Ap.card = A.card ∧
    B0.card + Bp.card = B.card ∧
    1 ≤ Ap.card ∧
    Bp.card ≤ A.card ∧
    i ∈ S ∧
    (∀ v ∈ B0, ∀ (j : Fin n) (u : OrderedExp n (d + 1)), mulExponent j u = v → u ∈ A0) ∧
    (∀ v ∈ B0, ∀ k : Fin n, 1 ≤ (v.1 k : ℕ) → k ∈ S.erase i) ∧
    (∀ v ∈ Bp, ∀ (j : Fin n) (u : OrderedExp n d), mulExponent j u = v → u ∈ Ap) ∧
    (∀ v ∈ Bp, ∀ k : Fin n, 1 ≤ (v.1 k : ℕ) → k ∈ S) := by
  classical
  intro A0 B0 Ap Bp
  have hApos : (A.filter fun u => (u.1 i : ℕ) ≠ 0).card = Ap.card := by
    refine Finset.card_bij (fun u hu => (exists_div_at u i (by
      have := (Finset.mem_filter.mp hu).2; omega)).choose) ?_ ?_ ?_
    · intro u hu
      have hspec := (exists_div_at u i (by have := (Finset.mem_filter.mp hu).2; omega)).choose_spec
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hspec.symm ▸ (Finset.mem_filter.mp hu).1⟩
    · intro u₁ hu₁ u₂ hu₂ heq
      have hs₁ := (exists_div_at u₁ i (by have := (Finset.mem_filter.mp hu₁).2; omega)).choose_spec
      have hs₂ := (exists_div_at u₂ i (by have := (Finset.mem_filter.mp hu₂).2; omega)).choose_spec
      rw [← hs₁, ← hs₂, heq]
    · intro u hu
      have huA := (Finset.mem_filter.mp hu).2
      have hne : ((mulExponent i u).1 i : ℕ) ≠ 0 := by simp [mulExponent]
      refine ⟨mulExponent i u, Finset.mem_filter.mpr ⟨huA, hne⟩, ?_⟩
      apply mulExponent_inj i
      exact (exists_div_at (mulExponent i u) i (by omega)).choose_spec
  have hBpos : (B.filter fun v => (v.1 i : ℕ) ≠ 0).card = Bp.card := by
    refine Finset.card_bij (fun v hv => (exists_div_at v i (by
      have := (Finset.mem_filter.mp hv).2; omega)).choose) ?_ ?_ ?_
    · intro v hv
      have hspec := (exists_div_at v i (by have := (Finset.mem_filter.mp hv).2; omega)).choose_spec
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hspec.symm ▸ (Finset.mem_filter.mp hv).1⟩
    · intro v₁ hv₁ v₂ hv₂ heq
      have hs₁ := (exists_div_at v₁ i (by have := (Finset.mem_filter.mp hv₁).2; omega)).choose_spec
      have hs₂ := (exists_div_at v₂ i (by have := (Finset.mem_filter.mp hv₂).2; omega)).choose_spec
      rw [← hs₁, ← hs₂, heq]
    · intro v hv
      have hvB := (Finset.mem_filter.mp hv).2
      have hne : ((mulExponent i v).1 i : ℕ) ≠ 0 := by simp [mulExponent]
      refine ⟨mulExponent i v, Finset.mem_filter.mpr ⟨hvB, hne⟩, ?_⟩
      apply mulExponent_inj i
      exact (exists_div_at (mulExponent i v) i (by omega)).choose_spec
  have hAsplit : A0.card + Ap.card = A.card := by
    rw [← hApos]; exact Finset.card_filter_add_card_filter_not _
  have hBsplit : B0.card + Bp.card = B.card := by
    rw [← hBpos]; exact Finset.card_filter_add_card_filter_not _
  obtain ⟨v₀, hv₀B, hv₀i⟩ := hiB
  have hAp_pos : 1 ≤ Ap.card := by
    by_cases hv2 : 2 ≤ (v₀.1 i : ℕ)
    · obtain ⟨u₀, hu₀⟩ := exists_div_at v₀ i hv₀i
      have hu₀A : u₀ ∈ A := hdown v₀ hv₀B i u₀ hu₀
      have hu₀i : 1 ≤ (u₀.1 i : ℕ) := by
        have := congrArg (fun x : OrderedExp n (d + 2) => (x.1 i : ℕ)) hu₀
        simp only [mulExponent, ite_true] at this; omega
      obtain ⟨w₀, hw₀⟩ := exists_div_at u₀ i hu₀i
      exact Finset.card_pos.mpr ⟨w₀, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hw₀.symm ▸ hu₀A⟩⟩
    · have hv1 : (v₀.1 i : ℕ) = 1 := by omega
      have hjex : ∃ j : Fin n, j ≠ i ∧ 1 ≤ (v₀.1 j : ℕ) := by
        by_contra h
        have hz : ∀ j ∈ Finset.univ.erase i, (v₀.1 j : ℕ) = 0 := fun j hj => by
          have := not_exists.mp h j
          have hne := (Finset.mem_erase.mp hj).1
          omega
        have hsum := v₀.2
        rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i), Finset.sum_eq_zero hz, hv1] at hsum
        omega
      obtain ⟨j, hji, hv₀j⟩ := hjex
      obtain ⟨u₀, hu₀⟩ := exists_div_at v₀ j hv₀j
      have hu₀A : u₀ ∈ A := hdown v₀ hv₀B j u₀ hu₀
      have hu₀i : 1 ≤ (u₀.1 i : ℕ) := by
        have := congrArg (fun x : OrderedExp n (d + 2) => (x.1 i : ℕ)) hu₀
        simp only [mulExponent, hji.symm, ite_false, add_zero] at this; omega
      obtain ⟨w₀, hw₀⟩ := exists_div_at u₀ i hu₀i
      exact Finset.card_pos.mpr ⟨w₀, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hw₀.symm ▸ hu₀A⟩⟩
  have hBp_le : Bp.card ≤ A.card := Finset.card_le_card fun v hv =>
    hdown (mulExponent i v) (Finset.mem_filter.mp hv).2 i v rfl
  refine ⟨hAsplit, hBsplit, hAp_pos, hBp_le, hsupp v₀ hv₀B i hv₀i, ?_, ?_, ?_, ?_⟩
  · intro v hv j u huv
    have hvB := (Finset.mem_filter.mp hv).1
    have hvi := (Finset.mem_filter.mp hv).2
    refine Finset.mem_filter.mpr ⟨hdown v hvB j u huv, ?_⟩
    have := congrArg (fun x : OrderedExp n (d + 2) => (x.1 i : ℕ)) huv
    simp only [mulExponent] at this; omega
  · intro v hv k hvk
    have hvB := (Finset.mem_filter.mp hv).1
    have hvi := (Finset.mem_filter.mp hv).2
    refine Finset.mem_erase.mpr ⟨?_, hsupp v hvB k hvk⟩
    rintro rfl; omega
  · intro v hv j u huv
    have hvB := (Finset.mem_filter.mp hv).2
    have hcomm : mulExponent j (mulExponent i u) = mulExponent i v := by
      rw [← huv]
      apply Subtype.ext; funext k; apply Fin.ext
      simp only [mulExponent]; omega
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hdown (mulExponent i v) hvB j _ hcomm⟩
  · intro v hv k hvk
    have hvB := (Finset.mem_filter.mp hv).2
    exact hsupp (mulExponent i v) hvB k (by simp only [mulExponent]; omega)

/-- Elementary Macaulay bound for `|A| ≤ d`: `|B| ≤ |A|`, proved by induction on `d + |S|`. -/
private theorem downset_card_le_of_le_deg {n : ℕ} :
    ∀ (m : ℕ) (d : ℕ) (S : Finset (Fin n)), d + S.card ≤ m → 1 ≤ d →
      ∀ (A : Finset (OrderedExp n d)) (B : Finset (OrderedExp n (d + 1))),
        (∀ v ∈ B, ∀ (j : Fin n) (u : OrderedExp n d), mulExponent j u = v → u ∈ A) →
        (∀ v ∈ B, ∀ k : Fin n, 1 ≤ (v.1 k : ℕ) → k ∈ S) →
        A.card ≤ d → B.card ≤ A.card := by
  intro m
  induction m with
  | zero => intro d S hm hd; omega
  | succ m ih =>
    intro d S hm hd A B hdown hsupp hAd
    rcases d with _ | d
    · omega
    rcases d with _ | d
    · have h1 := degOne_downset_bound A B hdown
      have hk : A.card ≤ 1 := hAd
      have hch : Nat.choose (A.card + 1) 2 ≤ A.card := by
        generalize A.card = k at hk ⊢
        interval_cases k <;> decide
      omega
    · by_cases hBe : B = ∅
      · rw [hBe, Finset.card_empty]; exact Nat.zero_le _
      · obtain ⟨v₀, hv₀⟩ := Finset.nonempty_iff_ne_empty.mpr hBe
        obtain ⟨i, hi⟩ : ∃ i : Fin n, 1 ≤ (v₀.1 i : ℕ) := by
          by_contra h
          have hz : ∀ i : Fin n, (v₀.1 i : ℕ) = 0 := fun i => by have := not_exists.mp h i; omega
          have := v₀.2; simp [hz] at this
        obtain ⟨hAs, hBs, hAp_pos, hBp_le, hiS, hdown0, hsupp0, hdownp, hsuppp⟩ :=
          split_downset_at A B S hdown hsupp i ⟨v₀, hv₀, hi⟩
        set A0 := A.filter fun u => (u.1 i : ℕ) = 0
        set B0 := B.filter fun v => (v.1 i : ℕ) = 0
        set Ap := Finset.univ.filter fun u : OrderedExp n (d + 1) => mulExponent i u ∈ A
        set Bp := Finset.univ.filter fun v : OrderedExp n (d + 2) => mulExponent i v ∈ B
        by_cases hA0 : A0.card = 0
        · have hB0e : B0 = ∅ := by
            rw [Finset.eq_empty_iff_forall_notMem]
            intro v hv
            obtain ⟨j, hj⟩ : ∃ j : Fin n, 1 ≤ (v.1 j : ℕ) := by
              by_contra h
              have hz : ∀ j : Fin n, (v.1 j : ℕ) = 0 := fun j => by have := not_exists.mp h j; omega
              have := v.2; simp [hz] at this
            obtain ⟨u, hu⟩ := exists_div_at v j hj
            have hu0 := hdown0 v hv j u hu
            rw [Finset.card_eq_zero.mp hA0] at hu0
            exact Finset.notMem_empty _ hu0
          rw [← hBs, hB0e, Finset.card_empty, zero_add]
          exact hBp_le
        · have hSlt : (S.erase i).card < S.card := Finset.card_erase_lt_of_mem hiS
          have hB0le : B0.card ≤ A0.card :=
            ih (d + 2) (S.erase i) (by omega) (by omega) A0 B0 hdown0 hsupp0 (by omega)
          have hBple : Bp.card ≤ Ap.card :=
            ih (d + 1) S (by omega) (by omega) Ap Bp hdownp hsuppp (by omega)
          omega

/-- Elementary Macaulay bound for `|A| ≤ 2*d`: `|B| ≤ |A| + 1`, proved by induction on `d + |S|`. -/
private theorem downset_card_le_add_one_of_le_two_mul_deg {n : ℕ} :
    ∀ (m : ℕ) (d : ℕ) (S : Finset (Fin n)), d + S.card ≤ m → 1 ≤ d →
      ∀ (A : Finset (OrderedExp n d)) (B : Finset (OrderedExp n (d + 1))),
        (∀ v ∈ B, ∀ (j : Fin n) (u : OrderedExp n d), mulExponent j u = v → u ∈ A) →
        (∀ v ∈ B, ∀ k : Fin n, 1 ≤ (v.1 k : ℕ) → k ∈ S) →
        A.card ≤ 2 * d → B.card ≤ A.card + 1 := by
  intro m
  induction m with
  | zero => intro d S hm hd; omega
  | succ m ih =>
    intro d S hm hd A B hdown hsupp hAd
    rcases d with _ | d
    · omega
    rcases d with _ | d
    · have h1 := degOne_downset_bound A B hdown
      have hk : A.card ≤ 2 := hAd
      have hch : Nat.choose (A.card + 1) 2 ≤ A.card + 1 := by
        generalize A.card = k at hk ⊢
        interval_cases k <;> decide
      omega
    · by_cases hBe : B = ∅
      · rw [hBe, Finset.card_empty]; exact Nat.zero_le _
      · obtain ⟨v₀, hv₀⟩ := Finset.nonempty_iff_ne_empty.mpr hBe
        obtain ⟨i, hi⟩ : ∃ i : Fin n, 1 ≤ (v₀.1 i : ℕ) := by
          by_contra h
          have hz : ∀ i : Fin n, (v₀.1 i : ℕ) = 0 := fun i => by have := not_exists.mp h i; omega
          have := v₀.2; simp [hz] at this
        obtain ⟨hAs, hBs, hAp_pos, hBp_le, hiS, hdown0, hsupp0, hdownp, hsuppp⟩ :=
          split_downset_at A B S hdown hsupp i ⟨v₀, hv₀, hi⟩
        set A0 := A.filter fun u => (u.1 i : ℕ) = 0
        set B0 := B.filter fun v => (v.1 i : ℕ) = 0
        set Ap := Finset.univ.filter fun u : OrderedExp n (d + 1) => mulExponent i u ∈ A
        set Bp := Finset.univ.filter fun v : OrderedExp n (d + 2) => mulExponent i v ∈ B
        have hSlt : (S.erase i).card < S.card := Finset.card_erase_lt_of_mem hiS
        by_cases hA0_le1 : A0.card ≤ 1
        · have hB0le : B0.card ≤ A0.card :=
            downset_card_le_of_le_deg (d + 2 + (S.erase i).card) (d + 2) (S.erase i)
              le_rfl (by omega) A0 B0 hdown0 hsupp0 (by omega)
          omega
        · by_cases hA0_led : A0.card ≤ d + 2
          · have hB0le : B0.card ≤ A0.card :=
              downset_card_le_of_le_deg (d + 2 + (S.erase i).card) (d + 2) (S.erase i)
                le_rfl (by omega) A0 B0 hdown0 hsupp0 hA0_led
            have hBple : Bp.card ≤ Ap.card + 1 :=
              ih (d + 1) S (by omega) (by omega) Ap Bp hdownp hsuppp (by omega)
            omega
          · have hB0le : B0.card ≤ A0.card + 1 :=
              ih (d + 2) (S.erase i) (by omega) (by omega) A0 B0 hdown0 hsupp0 (by omega)
            have hBple : Bp.card ≤ Ap.card :=
              downset_card_le_of_le_deg (d + 1 + S.card) (d + 1) S
                le_rfl (by omega) Ap Bp hdownp hsuppp (by omega)
            omega

private theorem std_card_eq_finrank {n m : ℕ}
    (U : Submodule ℂ (HomogPoly (K := ℂ) n m)) :
    (Finset.univ \ leadingIndices U).card = Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ U) := by
  classical
  have hfq := U.finrank_quotient_add_finrank
  have hv : Module.finrank ℂ (HomogPoly (K := ℂ) n m) = Fintype.card (OrderedExp n m) := by
    simp [HomogPoly]
  have hl := leadingMonomials_card_eq_finrank U
  rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, hl, ← hv, ← hfq,
    Nat.add_sub_cancel]

private theorem std_divisor_mem_local {n N m : ℕ}
    {W : (j : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n j.val)}
    (hW : IsGradedIdeal W) (hm : m + 1 ≤ N)
    {i : Fin n} {u : OrderedExp n m} {v : OrderedExp n (m + 1)}
    (huv : mulExponent i u = v)
    (hv : v ∈ Finset.univ \ leadingIndices (degPiece W (m + 1) hm)) :
    u ∈ Finset.univ \ leadingIndices (degPiece W m (by omega)) := by
  classical
  rw [Finset.mem_sdiff] at hv ⊢
  refine ⟨Finset.mem_univ u, fun hu => hv.2 ?_⟩
  have hmul : addExpTo (by omega : m + 1 = m + 1) (unitExp i) u = v := by
    rw [← huv]; apply Subtype.ext; funext t; apply Fin.ext
    simp only [addExpTo, unitExp, mulExponent]
  rw [← hmul]
  exact leadingIndices_mulMonomialTo (by omega : m + 1 = m + 1) (unitExp i)
    (degPiece W m (by omega)) (degPiece W (m + 1) hm)
    (fun p hp => mulMonomialTo_mem_of_isGradedIdeal hW (by omega) hm (unitExp i) hp) hu

/-- **Elementary Macaulay Bound (`H_W(d) ≤ d ⇒ H_W(d + 1) ≤ H_W(d)`):**
unconditional for all graded ideals `W` and all `1 ≤ d`. -/
public theorem hilbert_succ_le_of_le_deg {n N d : ℕ} (hd1 : 1 ≤ d) (hdN : d + 1 ≤ N)
    {W : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hW : IsGradedIdeal W)
    (hle : Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece W d (by omega)) ≤ d) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n (d + 1) ⧸ degPiece W (d + 1) hdN) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece W d (by omega)) := by
  classical
  rw [← std_card_eq_finrank] at hle ⊢
  rw [← std_card_eq_finrank]
  exact downset_card_le_of_le_deg (d + n) d Finset.univ (by simp) hd1 _ _
    (fun v hv j u huv => std_divisor_mem_local hW hdN huv hv)
    (fun _ _ k _ => Finset.mem_univ k) hle

/-- **Elementary Macaulay Bound (`H_W(d) ≤ 2*d ⇒ H_W(d + 1) ≤ H_W(d) + 1`):**
unconditional for all graded ideals `W` and all `1 ≤ d`. -/
public theorem hilbert_succ_le_add_one_of_le_two_mul_deg {n N d : ℕ} (hd1 : 1 ≤ d) (hdN : d + 1 ≤ N)
    {W : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hW : IsGradedIdeal W)
    (hle : Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece W d (by omega)) ≤ 2 * d) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n (d + 1) ⧸ degPiece W (d + 1) hdN) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece W d (by omega)) + 1 := by
  classical
  rw [← std_card_eq_finrank] at hle ⊢
  rw [← std_card_eq_finrank]
  exact downset_card_le_add_one_of_le_two_mul_deg (d + n) d Finset.univ (by simp) hd1 _ _
    (fun v hv j u huv => std_divisor_mem_local hW hdN huv hv)
    (fun _ _ k _ => Finset.mem_univ k) hle

/-- Monotonicity of `h_J` under a regular linear form `ℓ`. -/
public theorem hilbert_mono_of_regularLinear {n N M : ℕ}
    {J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hJ : IsGradedIdeal J) (ℓ : Fin n → ℂ) (hreg : IsRegularLinear J M ℓ)
    {a b : ℕ} (hab : a ≤ b) (hbM : b ≤ M) (hbN : b ≤ N) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n a ⧸ degPiece J a (by omega)) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n b ⧸ degPiece J b hbN) := by
  obtain ⟨k, rfl⟩ : ∃ k, b = a + k := ⟨b - a, by omega⟩
  induction k with
  | zero => exact le_rfl
  | succ k ih =>
    have hprev := ih (by omega) (by omega) (by omega)
    have hstep := hilbert_diff_eq_addLinear hJ ℓ hreg (a + k) (by omega) (by omega)
    change Module.finrank ℂ (HomogPoly (K := ℂ) n (a + k) ⧸ degPiece J (a + k) (by omega)) +
        Module.finrank ℂ (HomogPoly (K := ℂ) n (a + (k + 1)) ⧸
          degPiece (idealAddLinear J ℓ) (a + (k + 1)) hbN) =
      Module.finrank ℂ (HomogPoly (K := ℂ) n (a + (k + 1)) ⧸ degPiece J (a + (k + 1)) hbN) at hstep
    omega

/-- Strict increase of `h_J` below its terminal value `h_J(N)`: if `ℓ` is regular on `S / J`
through `N` and `h_J(d) < h_J(N)` (`1 ≤ d`, `d + 1 ≤ N`), then `h_J(d) < h_J(d + 1)`. -/
public theorem hilbert_strict_lt_of_lt_top {n N : ℕ}
    {J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hJ : IsGradedIdeal J) (ℓ : Fin n → ℂ) (hreg : IsRegularLinear J N ℓ)
    (d : ℕ) (hd1 : 1 ≤ d) (hdN : d + 1 ≤ N)
    (hlt : Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece J d (by omega)) <
      Module.finrank ℂ (HomogPoly (K := ℂ) n N ⧸ degPiece J N le_rfl)) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece J d (by omega)) <
      Module.finrank ℂ (HomogPoly (K := ℂ) n (d + 1) ⧸ degPiece J (d + 1) hdN) := by
  have hstep := hilbert_diff_eq_addLinear hJ ℓ hreg d hdN hdN
  by_contra hnot
  have h0 : Module.finrank ℂ (HomogPoly (K := ℂ) n (d + 1) ⧸
      degPiece (idealAddLinear J ℓ) (d + 1) hdN) = 0 := by omega
  have hzero : ∀ k, (hk : d + 1 + k ≤ N) →
      Module.finrank ℂ (HomogPoly (K := ℂ) n (d + 1 + k) ⧸
        degPiece (idealAddLinear J ℓ) (d + 1 + k) hk) = 0 ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) n (d + 1 + k) ⧸ degPiece J (d + 1 + k) hk) =
        Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece J d (by omega)) := by
    intro k
    induction k with
    | zero =>
      intro _
      refine ⟨h0, ?_⟩
      change Module.finrank ℂ (HomogPoly (K := ℂ) n (d + 1) ⧸ degPiece J (d + 1) hdN) = _
      omega
    | succ k ih =>
      intro hk
      have ⟨hw, hj⟩ := ih (by omega)
      have hw' : Module.finrank ℂ (HomogPoly (K := ℂ) n (d + 1 + k + 1) ⧸
          degPiece (idealAddLinear J ℓ) (d + 1 + k + 1) hk) ≤ 0 := by
        have := hilbert_succ_le_of_le_one (d := d + 1 + k) (by omega) hk
          (idealAddLinear_graded hJ ℓ) (by omega)
        omega
      have hst := hilbert_diff_eq_addLinear hJ ℓ hreg (d + 1 + k) hk hk
      refine ⟨Nat.eq_zero_of_le_zero hw', ?_⟩
      change Module.finrank ℂ (HomogPoly (K := ℂ) n (d + 1 + k + 1) ⧸
        degPiece J (d + 1 + k + 1) hk) = _
      omega
  have hN_eq := (hzero (N - (d + 1)) (by omega)).2
  have hcast : ∀ {a b : ℕ} (ha : a ≤ N) (hb : b ≤ N), a = b →
      Module.finrank ℂ (HomogPoly (K := ℂ) n a ⧸ degPiece J a ha) =
        Module.finrank ℂ (HomogPoly (K := ℂ) n b ⧸ degPiece J b hb) := by
    rintro a _ ha _ rfl; rfl
  have heq := hcast (by omega : d + 1 + (N - (d + 1)) ≤ N) le_rfl (by omega)
  omega

end SmallValueMacaulay

/-! ### 4. W28 Lemma 1 (Exact Colon Duality) & Lemma 3 (Exact `Q`-Chain) -/

section ColonDualityAndQChain

/-- `s_d(J) = dim (Q_d / (J_d ∩ Q_d))` in any degree `d ≤ N`. -/
noncomputable def qQuotientDim {n N : ℕ} {d : ℕ} (hNd : d ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)) : ℕ :=
  Module.finrank ℂ (Q (K := ℂ) n d ⧸ (degPiece J d hNd).comap (Q (K := ℂ) n d).subtype)

/-- `k_d(J) = H(S / (J + Q), d)` in any degree `d ≤ N`. -/
noncomputable def sqfreeQuotientDim {n N : ℕ} {d : ℕ} (hNd : d ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)) : ℕ :=
  Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ (degPiece J d hNd ⊔ Q (K := ℂ) n d))

/-- **W28 Lemma 1 (Exact Colon Duality):**
for `𝔅 = (F^⊥ : J)` and `0 ≤ e ≤ D`, `H(S / 𝔅, e) = x_{D - e}` and `x_{D - e} ≤ r - h_J(D - e)`. -/
public theorem w28_lemma1_colon_duality {n D N r : ℕ} (hDN : D ≤ N)
    (F : MvPolynomial (Fin n) ℂ)
    (I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (e : ℕ) (he : e ≤ D)
    (hIJ : degPiece I (D - e) (by omega) ≤ degPiece J (D - e) (by omega))
    (hIF : degPiece I (D - e) (by omega) ≤ apolarIdeal D F (D - e))
    (hHr : Module.finrank ℂ (HomogPoly (K := ℂ) n (D - e) ⧸ degPiece I (D - e) (by omega)) ≤ r) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n e ⧸ apolarColon hDN F J ⟨e, by omega⟩) =
        apolarDefect hDN F J (D - e) (by omega) ∧
      apolarDefect hDN F J (D - e) (by omega) ≤
        r - Module.finrank ℂ (HomogPoly (K := ℂ) n (D - e) ⧸ degPiece J (D - e) (by omega)) := by
  have hgor := gorenstein_colon_hilbert hDN F J e he
  have hle := (hilbert_add_apolarDefect_le hDN F I J (D - e) (by omega) hIJ hIF).trans hHr
  exact ⟨hgor, by omega⟩

/-- Exact splitting `k_d(J) + s_d(J) = h_J(d)`. -/
public theorem sqfreeQuotientDim_add_qQuotientDim {n N d : ℕ} (hNd : d ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)) :
    sqfreeQuotientDim hNd J + qQuotientDim hNd J =
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece J d hNd) := by
  have hfq := ((degPiece J d hNd).comap (Q (K := ℂ) n d).subtype).finrank_quotient_add_finrank
  have hcomap : (degPiece J d hNd).comap (Q (K := ℂ) n d).subtype =
      (degPiece J d hNd ⊓ Q (K := ℂ) n d).comap (Q (K := ℂ) n d).subtype := by
    ext ⟨x, hx⟩; simp
  have hfin : Module.finrank ℂ ((degPiece J d hNd).comap (Q (K := ℂ) n d).subtype) =
      Module.finrank ℂ (degPiece J d hNd ⊓ Q (K := ℂ) n d :
        Submodule ℂ (HomogPoly (K := ℂ) n d)) := by
    rw [hcomap]; exact (Submodule.comapSubtypeEquivOfLe inf_le_right).finrank_eq
  rw [hfin] at hfq
  have hmod := Submodule.finrank_sup_add_finrank_inf_eq (degPiece J d hNd) (Q (K := ℂ) n d)
  have hsup := (degPiece J d hNd ⊔ Q (K := ℂ) n d).finrank_quotient_add_finrank
  have hJ := (degPiece J d hNd).finrank_quotient_add_finrank
  unfold sqfreeQuotientDim qQuotientDim
  omega

/-- **W28 Lemma 3(a):** for a regular diagonal quadric `q` on `S / J` through `M` and `2 ≤ d ≤ min M N`,
`h_J(d - 2) + k_d(J) ≤ h_J(d)` and equivalently `h_J(d - 2) ≤ s_d(J)`. -/
public theorem w28_lemma3a_qChain {n N M d : ℕ} (hd2 : 2 ≤ d) (hdM : d ≤ M) (hdN : d ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (c : Fin n → ℂ) (hreg : IsRegularQuadric J M c) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n (d - 2) ⧸ degPiece J (d - 2) (by omega)) +
        sqfreeQuotientDim hdN J ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ degPiece J d hdN) ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) n (d - 2) ⧸ degPiece J (d - 2) (by omega)) ≤
      qQuotientDim hdN J := by
  obtain ⟨m, rfl⟩ : ∃ m, d = m + 2 := ⟨d - 2, by omega⟩
  have hsup : degPiece J (m + 2) hdN ⊔ LinearMap.range (mulDiagQuadric (m := m) c) ≤
      degPiece J (m + 2) hdN ⊔ Q (K := ℂ) n (m + 2) := by
    refine sup_le le_sup_left ?_
    rintro _ ⟨p, rfl⟩
    exact Submodule.mem_sup_right (mulDiagQuadric_mem_Q c p)
  have hcomap : (degPiece J (m + 2) hdN).comap (mulDiagQuadric (m := m) c) ≤
      degPiece J m (by omega) :=
    fun p hp => hreg m hdM hdN p hp
  have hstep := quotient_step_of_sup_le (mulDiagQuadric (m := m) c)
    (degPiece J m (by omega)) (degPiece J (m + 2) hdN)
    (degPiece J (m + 2) hdN ⊔ Q (K := ℂ) n (m + 2)) hsup hcomap
  have hsplit := sqfreeQuotientDim_add_qQuotientDim hdN J
  have hsub : m + 2 - 2 = m := Nat.add_sub_cancel m 2
  have heq : Module.finrank ℂ (HomogPoly (K := ℂ) n (m + 2 - 2) ⧸
      degPiece J (m + 2 - 2) (by omega)) =
      Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ degPiece J m (by omega)) := by
    cases hsub; rfl
  rw [heq]
  unfold sqfreeQuotientDim at hsplit ⊢
  exact ⟨by omega, by omega⟩

/-- **W28 Lemma 3(b):** `h_F(d) - x_d ≤ k_d(J)`, with equality `k_d(J) + x_d = C(n, d)` for `2*d ≤ D ≤ n`. -/
public theorem w28_lemma3b_k_ge_apolar {n D N d : ℕ} (hdD : d ≤ D) (hDn : D ≤ n) (hDN : D ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)) :
    catalecticantRankEsymm n D d - apolarDefect hDN (esymm (Fin n) ℂ D) J d hdD ≤
      sqfreeQuotientDim (by omega : d ≤ N) J := by
  have hle : degPiece J d (by omega) ⊔ Q (K := ℂ) n d ≤
      degPiece J d (by omega) ⊔ apolarIdeal D (esymm (Fin n) ℂ D) d :=
    sup_le_sup_left (Q_le_apolarIdeal_esymm hdD) _
  have h1 := (degPiece J d (by omega) ⊔ Q (K := ℂ) n d).finrank_quotient_add_finrank
  have h2 := (degPiece J d (by omega) ⊔ apolarIdeal D (esymm (Fin n) ℂ D) d).finrank_quotient_add_finrank
  have hm := Submodule.finrank_mono hle
  have hsup := finrank_quotient_sup_apolarIdeal hDN (esymm (Fin n) ℂ D) J d hdD
  rw [apolarIdeal_esymm_codim hdD hDn] at hsup
  unfold sqfreeQuotientDim
  omega

public theorem w28_lemma3b_k_eq_below_mid {n D N d : ℕ} (h2d : 2 * d ≤ D) (hDn : D ≤ n) (hDN : D ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)) :
    sqfreeQuotientDim (by omega : d ≤ N) J +
        apolarDefect hDN (esymm (Fin n) ℂ D) J d (by omega) = Nat.choose n d := by
  have hsup := finrank_quotient_sup_apolarIdeal hDN (esymm (Fin n) ℂ D) J d (by omega)
  rw [apolarIdeal_esymm_eq_Q_of_two_mul_le h2d hDn, finrank_quotient_Q_eq_choose] at hsup
  exact hsup

/-- **W28 Lemma 3(c) (Exact Cubic Bookkeeping for `σ_{6, n}`):**
`s_3(J) + ε_3 + C(n, 3) = r`, `x_3 + ε_3 = r - h_J(3)`, and `ε_3 + h_J(1) ≤ r - C(n, 3)`. -/
public theorem w28_lemma3c_cubic_bookkeeping {n N r : ℕ} (hn : 6 ≤ n) (hN : 6 ≤ N)
    {I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hI : IsGradedIdeal I) (hIJ : ∀ m, I m ≤ J m)
    (hH3 : Module.finrank ℂ (HomogPoly (K := ℂ) n 3 ⧸ degPiece I 3 (by omega)) = r)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ 6) β = 0)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric J 5 c) :
    cubicQQuotientDim (by omega) J + cubicQSatGain (by omega) I J + Nat.choose n 3 = r ∧
    apolarDefect hN (esymm (Fin n) ℂ 6) J 3 (by decide) + cubicQSatGain (by omega) I J =
      r - Module.finrank ℂ (HomogPoly (K := ℂ) n 3 ⧸ degPiece J 3 (by omega)) ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) n 3 ⧸ degPiece J 3 (by omega)) ≤ r ∧
    cubicQSatGain (by omega) I J +
      Module.finrank ℂ (HomogPoly (K := ℂ) n 1 ⧸ degPiece J 1 (by omega)) ≤
      r - Nat.choose n 3 := by
  have hIQ3 : degPiece I 3 (by omega) ≤ Q (K := ℂ) n 3 := by
    rw [← apolarIdeal_esymm_eq_Q_of_two_mul_le (D := 6) (d := 3) (by decide) hn]
    intro p hp
    rw [mem_apolarIdeal_iff]
    exact fun β => apolar_all_of_top_degree hN hI (esymm (Fin n) ℂ 6) hApolar ⟨3, by omega⟩
      (by dsimp; omega) p hp β
  have hsumI : cubicQQuotientDim (by omega) J + cubicQSatGain (by omega) I J + Nat.choose n 3 = r := by
    have hfq := ((degPiece J 3 (by omega)).comap (Q (K := ℂ) n 3).subtype).finrank_quotient_add_finrank
    have hcomapQ : (degPiece J 3 (by omega)).comap (Q (K := ℂ) n 3).subtype =
        (degPiece J 3 (by omega) ⊓ Q (K := ℂ) n 3).comap (Q (K := ℂ) n 3).subtype := by
      ext ⟨x, hx⟩; simp
    have hfinQ : Module.finrank ℂ ((degPiece J 3 (by omega)).comap (Q (K := ℂ) n 3).subtype) =
        Module.finrank ℂ (degPiece J 3 (by omega) ⊓ Q (K := ℂ) n 3 :
          Submodule ℂ (HomogPoly (K := ℂ) n 3)) := by
      rw [hcomapQ]; exact (Submodule.comapSubtypeEquivOfLe inf_le_right).finrank_eq
    rw [hfinQ] at hfq
    have heps := ((degPiece I 3 (by omega)).comap
      (degPiece J 3 (by omega) ⊓ Q (K := ℂ) n 3).subtype).finrank_quotient_add_finrank
    have hfinI : Module.finrank ℂ ((degPiece I 3 (by omega)).comap
        (degPiece J 3 (by omega) ⊓ Q (K := ℂ) n 3).subtype) =
        Module.finrank ℂ (degPiece I 3 (by omega)) :=
      (Submodule.comapSubtypeEquivOfLe (le_inf (hIJ ⟨3, by omega⟩) hIQ3)).finrank_eq
    rw [hfinI] at heps
    have hQ := (Q (K := ℂ) n 3).finrank_quotient_add_finrank
    have hI3 := (degPiece I 3 (by omega)).finrank_quotient_add_finrank
    have hQch := finrank_quotient_Q_eq_choose n 3
    unfold cubicQQuotientDim cubicQSatGain
    omega
  have hsplit := sqfreeQuotientDim_add_qQuotientDim (d := 3) (by omega : 3 ≤ N) J
  have hk3 := w28_lemma3b_k_eq_below_mid (n := n) (D := 6) (d := 3) (by decide) hn hN J
  have h3a := (w28_lemma3a_qChain (d := 3) (by decide) (by decide) (by omega) J c hreg).2
  change Module.finrank ℂ (HomogPoly (K := ℂ) n 1 ⧸ degPiece J 1 (by omega)) ≤
    cubicQQuotientDim (by omega) J at h3a
  change sqfreeQuotientDim (by omega : 3 ≤ N) J + cubicQQuotientDim (by omega) J =
    Module.finrank ℂ (HomogPoly (K := ℂ) n 3 ⧸ degPiece J 3 (by omega)) at hsplit
  exact ⟨hsumI, by omega, by omega, by omega⟩

/-- **W28 Lemma 3(d) (`x_6 = 1`):** for `σ_{6, n}` (`6 ≤ n`), if `r < C(n, 3) + 2*n`,
then `x_6 = 1` and `h_J(6) ≤ r - 1`. -/
public theorem w28_lemma3d_x6_eq_one {n N r : ℕ} (hn : 6 ≤ n) (hN : 6 ≤ N)
    {I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hI : IsGradedIdeal I) (hJ : IsGradedIdeal J) (hIJ : ∀ m, I m ≤ J m)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ 6) β = 0)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric J 5 c)
    (hr : r < Nat.choose n 3 + 2 * n) :
    apolarDefect hN (esymm (Fin n) ℂ 6) J 6 le_rfl = 1 ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) n 6 ⧸ degPiece J 6 hN) + 1 ≤ r := by
  have hle1 : apolarDefect hN (esymm (Fin n) ℂ 6) J 6 le_rfl ≤ 1 := by
    have h := apolarDefect_le_apolarCodim hN (esymm (Fin n) ℂ 6) J 6 le_rfl
    rw [apolarIdeal_esymm_codim le_rfl hn] at h
    simpa [catalecticantRankEsymm] using h
  have hne0 : apolarDefect hN (esymm (Fin n) ℂ 6) J 6 le_rfl ≠ 0 := by
    intro h0
    have hinf := apolarDefect_add_finrank_inf hN (esymm (Fin n) ℂ 6) J 6 le_rfl
    rw [h0, zero_add] at hinf
    have heq : degPiece J 6 hN ⊓ apolarIdeal 6 (esymm (Fin n) ℂ 6) 6 = degPiece J 6 hN :=
      Submodule.eq_of_le_of_finrank_eq inf_le_left hinf
    have hJtop : ∀ p ∈ degPiece J 6 hN, ∀ β : OrderedExp n 0,
        apolarPair p (esymm (Fin n) ℂ 6) β = 0 := by
      intro p hp β
      have hp' : p ∈ apolarIdeal 6 (esymm (Fin n) ℂ 6) 6 := by
        rw [← heq] at hp; exact hp.2
      exact (mem_apolarIdeal_iff _ p).mp hp' β
    have hlb := even_apolar_saturated_lower_bound (k := 3) (n := n) (by decide) hn hN J hJ hJtop c hreg
    have hsum_val : (∑ j ∈ Finset.range 3, catalecticantRankEsymm n 6 (2 * j + 1)) =
        Nat.choose n 3 + 2 * n := by
      rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_one]
      simp only [catalecticantRankEsymm]
      have h1 : min (2 * 0 + 1) (6 - (2 * 0 + 1)) = 1 := rfl
      have h3 : min (2 * 1 + 1) (6 - (2 * 1 + 1)) = 3 := rfl
      have h5 : min (2 * 2 + 1) (6 - (2 * 2 + 1)) = 1 := rfl
      rw [h1, h3, h5, Nat.choose_one_right]
      omega
    change (∑ j ∈ Finset.range 3, catalecticantRankEsymm n 6 (2 * j + 1)) ≤
      Module.finrank ℂ (HomogPoly (K := ℂ) n 5 ⧸ degPiece J 5 (by omega)) at hlb
    rw [hsum_val] at hlb
    have hI5 : degPiece I 5 (by omega) ≤ apolarIdeal 6 (esymm (Fin n) ℂ 6) 5 := by
      intro p hp; rw [mem_apolarIdeal_iff]
      exact fun β => apolar_all_of_top_degree hN hI (esymm (Fin n) ℂ 6) hApolar ⟨5, by omega⟩
        (by dsimp; omega) p hp β
    have h5 := (hilbert_add_apolarDefect_le hN (esymm (Fin n) ℂ 6) I J 5 (by decide)
      (hIJ ⟨5, by omega⟩) hI5).trans (hH_le ⟨5, by omega⟩)
    omega
  have hx6 : apolarDefect hN (esymm (Fin n) ℂ 6) J 6 le_rfl = 1 := by omega
  have hI6 : degPiece I 6 hN ≤ apolarIdeal 6 (esymm (Fin n) ℂ 6) 6 := by
    intro p hp; rw [mem_apolarIdeal_iff]; exact hApolar p hp
  have h6 := (hilbert_add_apolarDefect_le hN (esymm (Fin n) ℂ 6) I J 6 le_rfl
    (hIJ ⟨6, by omega⟩) hI6).trans (hH_le ⟨6, by omega⟩)
  exact ⟨hx6, by omega⟩

/-- **W28 Step `(★)`:** for `σ_{6, n}` (`6 ≤ n`),
`n + h_J(3) ≤ r` and `n ≤ x_3 + ε_3`. -/
public theorem w28_star_ineq {n N r : ℕ} (hn : 6 ≤ n) (hN : 6 ≤ N)
    {I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hI : IsGradedIdeal I) (hIJ : ∀ m, I m ≤ J m)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) ≤ r)
    (hH3 : Module.finrank ℂ (HomogPoly (K := ℂ) n 3 ⧸ degPiece I 3 (by omega)) = r)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp n 0,
      apolarPair p (esymm (Fin n) ℂ 6) β = 0)
    (c : Fin n → ℂ) (hreg : IsRegularQuadric J 5 c) :
    n ≤ r - Module.finrank ℂ (HomogPoly (K := ℂ) n 3 ⧸ degPiece J 3 (by omega)) ∧
    n ≤ apolarDefect hN (esymm (Fin n) ℂ 6) J 3 (by decide) + cubicQSatGain (by omega) I J := by
  have hstep := regular_quadric_hilbert_step_ge (n := n) (D := 6) hn hN J c hreg 3
    (by decide) (by decide)
  have hcat5 : catalecticantRankEsymm n 6 5 = n := by
    simp [catalecticantRankEsymm]
  change Module.finrank ℂ (HomogPoly (K := ℂ) n 3 ⧸ degPiece J 3 (by omega)) +
      (catalecticantRankEsymm n 6 5 - apolarDefect hN (esymm (Fin n) ℂ 6) J 5 (by decide)) ≤
    Module.finrank ℂ (HomogPoly (K := ℂ) n 5 ⧸ degPiece J 5 (by omega)) at hstep
  rw [hcat5] at hstep
  have hI5 : degPiece I 5 (by omega) ≤ apolarIdeal 6 (esymm (Fin n) ℂ 6) 5 := by
    intro p hp; rw [mem_apolarIdeal_iff]
    exact fun β => apolar_all_of_top_degree hN hI (esymm (Fin n) ℂ 6) hApolar ⟨5, by omega⟩
      (by dsimp; omega) p hp β
  have h5 := (hilbert_add_apolarDefect_le hN (esymm (Fin n) ℂ 6) I J 5 (by decide)
    (hIJ ⟨5, by omega⟩) hI5).trans (hH_le ⟨5, by omega⟩)
  have h3c := w28_lemma3c_cubic_bookkeeping hn hN hI hIJ hH3 hApolar c hreg
  have hx5_le : apolarDefect hN (esymm (Fin n) ℂ 6) J 5 (by decide) ≤ n := by
    have h := apolarDefect_le_apolarCodim hN (esymm (Fin n) ℂ 6) J 5 (by decide)
    rw [apolarIdeal_esymm_codim (by decide) hn, hcat5] at h
    exact h
  exact ⟨by omega, by omega⟩

/-- Cutoff saturation agrees with `I` at the top degree `N`. -/
public theorem satAt_top_eq {n N : ℕ}
    (I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)) :
    degPiece (satAt I) N le_rfl = degPiece I N le_rfl := by
  ext p
  rw [degPiece, mem_satAt]
  have h0 : ∀ α : OrderedExp n (N - N),
      mulMonomialTo (by omega : N + (N - N) = N) α p = p := by
    intro α
    classical
    funext v
    simp only [mulMonomialTo, LinearMap.coe_mk, AddHom.coe_mk]
    have hα0 : ∀ i : Fin n, (α.1 i : ℕ) = 0 := fun i => by
      have hsum := α.2
      have := Finset.single_le_sum (fun j (_ : j ∈ Finset.univ) => Nat.zero_le (α.1 j : ℕ))
        (Finset.mem_univ i)
      omega
    have hadd : ∀ u : OrderedExp n N, addExpTo (by omega : N + (N - N) = N) α u = u := by
      intro u; apply Subtype.ext; funext i; apply Fin.ext
      change (u.1 i : ℕ) + (α.1 i : ℕ) = (u.1 i : ℕ); rw [hα0 i, add_zero]
    simp_rw [hadd]
    rw [Finset.sum_eq_single v]
    · simp
    · intro u _ huv; simp [huv]
    · simp
  constructor
  · intro hp
    let α₀ : OrderedExp n (N - N) := ⟨fun _ => ⟨0, by omega⟩, by simp⟩
    simpa only [h0 α₀] using hp α₀
  · intro hp α
    simpa only [h0 α] using hp

end ColonDualityAndQChain

/-! ### 5. W28 Theorem K (`σ_{6,8}` r=66, `σ_{6,7}` r=45) & §4 Threshold Kill -/

section TheoremKAndThreshold

private theorem h1_add_x1_eq {n N : ℕ} (hn : 6 ≤ n) (hN : 6 ≤ N)
    (J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n 1 ⧸ degPiece J 1 (by omega)) +
      apolarDefect hN (esymm (Fin n) ℂ 6) J 1 (by decide) = n := by
  have hinf := finrank_quotient_inf_apolarIdeal hN (esymm (Fin n) ℂ 6) J 1 (by decide)
  rw [apolarIdeal_esymm_one_eq_bot (by decide) hn, inf_bot_eq] at hinf
  have hfq := (⊥ : Submodule ℂ (HomogPoly (K := ℂ) n 1)).finrank_quotient_add_finrank
  rw [finrank_bot, add_zero] at hfq
  have hcard : Fintype.card (OrderedExp n 1) = n := by
    have hQ1 : Q (K := ℂ) n 1 = ⊥ := by
      rw [← apolarIdeal_esymm_eq_Q_of_two_mul_le (D := 6) (d := 1) (by decide) hn]
      exact apolarIdeal_esymm_one_eq_bot (by decide) hn
    have hq := finrank_quotient_Q_eq_choose n 1
    rw [hQ1, Nat.choose_one_right] at hq
    have hbot := (⊥ : Submodule ℂ (HomogPoly (K := ℂ) n 1)).finrank_quotient_add_finrank
    rw [finrank_bot, add_zero] at hbot
    have hdim : Module.finrank ℂ (HomogPoly (K := ℂ) n 1) = Fintype.card (OrderedExp n 1) := by
      simp [HomogPoly]
    omega
  have hdim : Module.finrank ℂ (HomogPoly (K := ℂ) n 1) = n := by
    simp [HomogPoly, hcard]
  omega

private theorem k3_le_choose_h1 {n N : ℕ} (hn : 6 ≤ n) (hN : 6 ≤ N)
    {J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)}
    (hJ : IsGradedIdeal J) :
    sqfreeQuotientDim (by omega : 3 ≤ N) J ≤
      Nat.choose (Module.finrank ℂ (HomogPoly (K := ℂ) n 1 ⧸ degPiece J 1 (by omega))) 3 := by
  let P : (e : Fin (6 + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n e.val) :=
    fun e => degPiece J e.val (by omega) ⊔ Q (K := ℂ) n e.val
  have hP : IsGradedIdeal P := by
    intro e he i p hp
    rcases Submodule.mem_sup.mp hp with ⟨a, ha, b, hb, rfl⟩
    rw [map_add]
    exact Submodule.add_mem _
      (Submodule.mem_sup_left (hJ ⟨e.val, by omega⟩ (by dsimp; omega) i a ha))
      (Submodule.mem_sup_right (Q_mulCoordinate i b hb))
  have hle := quotient_le_choose_of_Q_le hP (fun _ => le_sup_right) (by decide : 1 ≤ 6) 3 (by decide)
  have hQ1 : Q (K := ℂ) n 1 = ⊥ := by
    rw [← apolarIdeal_esymm_eq_Q_of_two_mul_le (D := 6) (d := 1) (by decide) hn]
    exact apolarIdeal_esymm_one_eq_bot (by decide) hn
  change sqfreeQuotientDim (by omega : 3 ≤ N) J ≤
    Nat.choose (Module.finrank ℂ (HomogPoly (K := ℂ) n 1 ⧸
      (degPiece J 1 (by omega) ⊔ Q (K := ℂ) n 1))) 3 at hle
  rw [hQ1, sup_bot_eq] at hle
  exact hle

/-- **W28 Theorem K(a) for `σ_{6,8}` at border rank `r = 66`:**
proves unconditionally `δ_4 ≥ 10` (`h_J(4) ≤ 56`), `δ_3 ≥ 11` (`h_J(3) ≤ 55`),
`δ_5 ≥ 7` (`h_J(5) ≤ 59`); and when `ε_3 = 0` (equivalently `s_3 = 10`),
`δ_4 ≥ 14` (`h_J(4) ≤ 52`) and `δ_3 ≥ 15` (`h_J(3) ≤ 51`). -/
public theorem sigma68_rank66_theoremK {N : ℕ} (hN : 6 ≤ N)
    {I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val)}
    (hI : IsGradedIdeal I) (hJ : IsGradedIdeal J) (hIJ : ∀ m, I m ≤ J m)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ 66)
    (hH3 : Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece I 3 (by omega)) = 66)
    (hHN : Module.finrank ℂ (HomogPoly (K := ℂ) 8 N ⧸ degPiece J N le_rfl) = 66)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
      apolarPair p (esymm (Fin 8) ℂ 6) β = 0)
    (c : Fin 8 → ℂ) (hreg_q : IsRegularQuadric J 5 c)
    (ℓ : Fin 8 → ℂ) (hreg_l : IsRegularLinear J N ℓ) :
    10 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece J 4 (by omega)) ∧
    11 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece J 3 (by omega)) ∧
    7 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 5 ⧸ degPiece J 5 (by omega)) ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece J 4 (by omega)) ≤ 56 ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece J 3 (by omega)) ≤ 55 ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 8 5 ⧸ degPiece J 5 (by omega)) ≤ 59 ∧
    ((cubicQSatGain (by omega) I J = 0 ∨ cubicQQuotientDim (by omega) J = 10) →
      14 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece J 4 (by omega)) ∧
      15 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece J 3 (by omega)) ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece J 4 (by omega)) ≤ 52 ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece J 3 (by omega)) ≤ 51) := by
  have hx6 := w28_lemma3d_x6_eq_one (n := 8) (by decide) hN hI hJ hIJ hH_le hApolar c hreg_q
    (by decide)
  have hmono36 := hilbert_mono_of_regularLinear hJ ℓ hreg_l (show 3 ≤ 6 by decide) hN hN
  have hh3_lt_h4 := hilbert_strict_lt_of_lt_top hJ ℓ hreg_l 3 (by decide) (by omega) (by omega)
  have hIap : ∀ (d : ℕ) (hd : d ≤ 6),
      degPiece I d (by omega) ≤ apolarIdeal 6 (esymm (Fin 8) ℂ 6) d := fun d hd p hp =>
    (mem_apolarIdeal_iff _ p).mpr fun β =>
      apolar_all_of_top_degree hN hI (esymm (Fin 8) ℂ 6) hApolar ⟨d, by omega⟩ hd p hp β
  have hx4_le : Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece J 4 (by omega)) +
      apolarDefect hN (esymm (Fin 8) ℂ 6) J 4 (by decide) ≤ 66 :=
    (hilbert_add_apolarDefect_le hN (esymm (Fin 8) ℂ 6) I J 4 (by decide)
      (hIJ ⟨4, by omega⟩) (hIap 4 (by decide))).trans (hH_le ⟨4, by omega⟩)
  have hx5_le : Module.finrank ℂ (HomogPoly (K := ℂ) 8 5 ⧸ degPiece J 5 (by omega)) +
      apolarDefect hN (esymm (Fin 8) ℂ 6) J 5 (by decide) ≤ 66 :=
    (hilbert_add_apolarDefect_le hN (esymm (Fin 8) ℂ 6) I J 5 (by decide)
      (hIJ ⟨5, by omega⟩) (hIap 5 (by decide))).trans (hH_le ⟨5, by omega⟩)
  have hkk : apolarDefect hN (esymm (Fin 8) ℂ 6) J 3 (by decide) ≤
      kk2 (apolarDefect hN (esymm (Fin 8) ℂ 6) J 4 (by decide)) :=
    apolarDefect_three_le_kk2_four hN hJ
  have h3c := w28_lemma3c_cubic_bookkeeping (n := 8) (by decide) hN hI hIJ hH3 hApolar c hreg_q
  have hstar := w28_star_ineq (n := 8) (by decide) hN hI hIJ hH_le hH3 hApolar c hreg_q
  have hh1x1 := h1_add_x1_eq (n := 8) (by decide) hN J
  set h3 := Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece J 3 (by omega))
  set h4 := Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece J 4 (by omega))
  set h5 := Module.finrank ℂ (HomogPoly (K := ℂ) 8 5 ⧸ degPiece J 5 (by omega))
  set δ3 := 66 - h3
  set δ4 := 66 - h4
  set δ5 := 66 - h5
  set x1 := apolarDefect hN (esymm (Fin 8) ℂ 6) J 1 (by decide)
  set x3 := apolarDefect hN (esymm (Fin 8) ℂ 6) J 3 (by decide)
  set x4 := apolarDefect hN (esymm (Fin 8) ℂ 6) J 4 (by decide)
  set x5 := apolarDefect hN (esymm (Fin 8) ℂ 6) J 5 (by decide)
  set ε3 := cubicQSatGain (by omega) I J
  have hδ3_gt : δ4 + 1 ≤ δ3 := by omega
  have hkk_δ4 : x3 ≤ kk2 δ4 := hkk.trans (kk2_mono (by omega))
  -- Prove δ4 ≥ 10
  have hδ4_ge10 : 10 ≤ δ4 := by
    by_cases hx1 : 1 ≤ x1
    · have := apolarDefect_four_ge_ten_of_one_pos hN hJ hx1; omega
    · have hx1_0 : x1 = 0 := by omega
      have hε3_le2 : ε3 ≤ 2 := by
        have h56 : Nat.choose 8 3 = 56 := by decide
        omega
      have hx3_ge6 : 6 ≤ x3 := by omega
      have hx4_ge9 : 9 ≤ x4 := by
        by_contra hlt
        have := (kk2_mono (show x4 ≤ 8 by omega)).trans_eq (by decide : kk2 8 = 5)
        omega
      by_contra hlt10
      have hδ4_eq9 : δ4 = 9 := by omega
      rw [hδ4_eq9] at hkk_δ4
      have hkk9 : kk2 9 = 7 := by decide
      omega
  -- Prove δ5 ≥ 7
  have hδ5_ge7 : 7 ≤ δ5 := by
    by_cases hx1 : 1 ≤ x1
    · have hk3_le := k3_le_choose_h1 (n := 8) (by decide) hN hJ
      have hk3_35 : sqfreeQuotientDim (by omega : 3 ≤ N) J ≤ 35 :=
        hk3_le.trans ((Nat.choose_le_choose 3 (by omega : _ ≤ 7)).trans_eq (by decide))
      have hk3_eq := w28_lemma3b_k_eq_below_mid (n := 8) (D := 6) (d := 3) (by decide) (by decide) hN J
      have h56 : Nat.choose 8 3 = 56 := by decide
      have hx3_ge21 : 21 ≤ x3 := by omega
      have hx3_ch : x3 ≤ Nat.choose x5 3 := apolarDefect_le_choose (by decide) hN hJ 3 (by decide)
      by_contra hlt
      have hx5_le6 : x5 ≤ 6 := by omega
      have hch20 : Nat.choose x5 3 ≤ 20 :=
        (Nat.choose_le_choose 3 hx5_le6).trans_eq (by decide)
      omega
    · have hx1_0 : x1 = 0 := by omega
      have hε3_le2 : ε3 ≤ 2 := by
        have h56 : Nat.choose 8 3 = 56 := by decide
        omega
      by_contra hlt7
      have hδ5_le6 : δ5 ≤ 6 := by omega
      have hx5_le6 : x5 ≤ 6 := by omega
      have hx4_le15 : x4 ≤ 15 :=
        (apolarDefect_le_choose (by decide) hN hJ 2 (by decide)).trans
          ((Nat.choose_le_choose 2 hx5_le6).trans_eq (by decide))
      have hx3_le20 : x3 ≤ 20 :=
        (apolarDefect_le_choose (by decide) hN hJ 3 (by decide)).trans
          ((Nat.choose_le_choose 3 hx5_le6).trans_eq (by decide))
      have hstep4 := hilbert_diff_eq_addLinear hJ ℓ hreg_l 3 (by omega) (by omega)
      have hstep5 := hilbert_diff_eq_addLinear hJ ℓ hreg_l 4 (by omega) (by omega)
      set a := Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸
        degPiece (idealAddLinear J ℓ) 4 (by omega))
      set c5 := Module.finrank ℂ (HomogPoly (K := ℂ) 8 5 ⧸
        degPiece (idealAddLinear J ℓ) 5 (by omega))
      change h3 + a = h4 at hstep4
      change h4 + c5 = h5 at hstep5
      have hmac4 : a ≤ 4 → c5 ≤ a := fun ha =>
        hilbert_succ_le_of_le_deg (d := 4) (by decide) (by omega) (idealAddLinear_graded hJ ℓ) ha
      have hmac8 : a ≤ 8 → c5 ≤ a + 1 := fun ha =>
        hilbert_succ_le_add_one_of_le_two_mul_deg (d := 4) (by decide) (by omega)
          (idealAddLinear_graded hJ ℓ) ha
      have ha_eq : δ4 + a = δ3 := by omega
      have hc5_ge : δ4 - 6 ≤ c5 := by omega
      by_cases hδ4_17 : 17 ≤ δ4
      · by_cases ha8 : a ≤ 8
        · have := hmac8 ha8; omega
        · omega
      · have hkk_min : x3 ≤ kk2 (min δ4 15) := hkk.trans (kk2_mono (by omega))
        have hδ4_range : 10 ≤ δ4 ∧ δ4 ≤ 16 := ⟨hδ4_ge10, by omega⟩
        have hcase : ∀ d, 10 ≤ d → d ≤ 16 →
            (∀ a', d + a' ≤ kk2 (min d 15) + 2 →
              (a' ≤ 4 → d - 6 ≤ a') → (a' ≤ 8 → d - 6 ≤ a' + 1) → False) := by
          intro d hd1 hd2 a' ha' h4' h8'
          interval_cases d
          · have : kk2 (min 10 15) = 10 := by decide
            have := h4' (by omega); omega
          · have : kk2 (min 11 15) = 10 := by decide
            have := h4' (by omega); omega
          · have : kk2 (min 12 15) = 11 := by decide
            have := h4' (by omega); omega
          · have : kk2 (min 13 15) = 13 := by decide
            have := h4' (by omega); omega
          · have : kk2 (min 14 15) = 16 := by decide
            have := h4' (by omega); omega
          · have : kk2 (min 15 15) = 20 := by decide
            have := h8' (by omega); omega
          · have : kk2 (min 16 15) = 20 := by decide
            have := h8' (by omega); omega
        exact hcase δ4 hδ4_range.1 hδ4_range.2 a (by omega) (fun h => (hc5_ge.trans (hmac4 h)))
          (fun h => (hc5_ge.trans (hmac8 h)))
  -- Conditional ε3 = 0 (equivalently s3 = 10) ⇒ δ4 ≥ 14, δ3 ≥ 15
  have hcond : (ε3 = 0 ∨ cubicQQuotientDim (by omega) J = 10) →
      14 ≤ δ4 ∧ 15 ≤ δ3 ∧ h4 ≤ 52 ∧ h3 ≤ 51 := by
    intro h
    have hε3_0 : ε3 = 0 := by
      have h56 : Nat.choose 8 3 = 56 := by decide
      rcases h with h0 | hs10 <;> omega
    have hδ4_ge14 : 14 ≤ δ4 := by
      by_contra hlt
      have hle13 : δ4 ≤ 13 := by omega
      have hbad : kk2 δ4 ≤ δ4 := by
        generalize δ4 = u at hle13 ⊢
        interval_cases u <;> decide
      omega
    exact ⟨hδ4_ge14, by omega, by omega, by omega⟩
  exact ⟨hδ4_ge10, by omega, hδ5_ge7, by omega, by omega, by omega, hcond⟩

/-- **W28 Theorem K(b) for `σ_{6,7}` at border rank `r = 45`:**
proves unconditionally `δ_4 ≥ 6` (`h_J(4) ≤ 39`), `δ_3 ≥ 7` (`h_J(3) ≤ 38`),
`δ_5 ≥ 5` (`h_J(5) ≤ 40`); and when `s_3 ≥ 9` (equivalently `ε_3 ≤ 1`),
`δ_4 ≥ 10` (`h_J(4) ≤ 35`) and `δ_3 ≥ 11` (`h_J(3) ≤ 34`). -/
public theorem sigma67_rank45_theoremK {N : ℕ} (hN : 6 ≤ N)
    {I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val)}
    (hI : IsGradedIdeal I) (hJ : IsGradedIdeal J) (hIJ : ∀ m, I m ≤ J m)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 7 m.val ⧸ I m) ≤ 45)
    (hH3 : Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece I 3 (by omega)) = 45)
    (hHN : Module.finrank ℂ (HomogPoly (K := ℂ) 7 N ⧸ degPiece J N le_rfl) = 45)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 7 0,
      apolarPair p (esymm (Fin 7) ℂ 6) β = 0)
    (c : Fin 7 → ℂ) (hreg_q : IsRegularQuadric J 5 c)
    (ℓ : Fin 7 → ℂ) (hreg_l : IsRegularLinear J N ℓ) :
    6 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece J 4 (by omega)) ∧
    7 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece J 3 (by omega)) ∧
    5 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece J 5 (by omega)) ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece J 4 (by omega)) ≤ 39 ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece J 3 (by omega)) ≤ 38 ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece J 5 (by omega)) ≤ 40 ∧
    ((9 ≤ cubicQQuotientDim (by omega) J ∨ cubicQSatGain (by omega) I J ≤ 1) →
      10 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece J 4 (by omega)) ∧
      11 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece J 3 (by omega)) ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece J 4 (by omega)) ≤ 35 ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece J 3 (by omega)) ≤ 34) := by
  have hx6 := w28_lemma3d_x6_eq_one (n := 7) (by decide) hN hI hJ hIJ hH_le hApolar c hreg_q
    (by decide)
  have hmono36 := hilbert_mono_of_regularLinear hJ ℓ hreg_l (show 3 ≤ 6 by decide) hN hN
  have hh3_lt_h4 := hilbert_strict_lt_of_lt_top hJ ℓ hreg_l 3 (by decide) (by omega) (by omega)
  have hreg5 : IsRegularLinear J 5 ℓ := fun m hm hN' p hp => hreg_l m (by omega) hN' p hp
  have hh5_le40 := sigma67_rank45_hJ5_le_40 hN hI hJ hIJ hH_le hApolar c hreg_q ℓ hreg5
  have hIap : ∀ (d : ℕ) (hd : d ≤ 6),
      degPiece I d (by omega) ≤ apolarIdeal 6 (esymm (Fin 7) ℂ 6) d := fun d hd p hp =>
    (mem_apolarIdeal_iff _ p).mpr fun β =>
      apolar_all_of_top_degree hN hI (esymm (Fin 7) ℂ 6) hApolar ⟨d, by omega⟩ hd p hp β
  have hx4_le : Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece J 4 (by omega)) +
      apolarDefect hN (esymm (Fin 7) ℂ 6) J 4 (by decide) ≤ 45 :=
    (hilbert_add_apolarDefect_le hN (esymm (Fin 7) ℂ 6) I J 4 (by decide)
      (hIJ ⟨4, by omega⟩) (hIap 4 (by decide))).trans (hH_le ⟨4, by omega⟩)
  have hkk : apolarDefect hN (esymm (Fin 7) ℂ 6) J 3 (by decide) ≤
      kk2 (apolarDefect hN (esymm (Fin 7) ℂ 6) J 4 (by decide)) :=
    apolarDefect_three_le_kk2_four hN hJ
  have h3c := w28_lemma3c_cubic_bookkeeping (n := 7) (by decide) hN hI hIJ hH3 hApolar c hreg_q
  have hstar := w28_star_ineq (n := 7) (by decide) hN hI hIJ hH_le hH3 hApolar c hreg_q
  have hh1x1 := h1_add_x1_eq (n := 7) (by decide) hN J
  set h3 := Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece J 3 (by omega))
  set h4 := Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece J 4 (by omega))
  set h5 := Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece J 5 (by omega))
  set δ3 := 45 - h3
  set δ4 := 45 - h4
  set δ5 := 45 - h5
  set x1 := apolarDefect hN (esymm (Fin 7) ℂ 6) J 1 (by decide)
  set x3 := apolarDefect hN (esymm (Fin 7) ℂ 6) J 3 (by decide)
  set x4 := apolarDefect hN (esymm (Fin 7) ℂ 6) J 4 (by decide)
  set ε3 := cubicQSatGain (by omega) I J
  have hδ3_gt : δ4 + 1 ≤ δ3 := by omega
  have hkk_δ4 : x3 ≤ kk2 δ4 := hkk.trans (kk2_mono (by omega))
  have hδ4_ge6 : 6 ≤ δ4 := by
    by_cases hx1 : 1 ≤ x1
    · have := apolarDefect_four_ge_ten_of_one_pos hN hJ hx1; omega
    · have hx1_0 : x1 = 0 := by omega
      have hε3_le3 : ε3 ≤ 3 := by
        have h35 : Nat.choose 7 3 = 35 := by decide
        omega
      have hx3_ge4 : 4 ≤ x3 := by omega
      by_contra hlt
      have := (kk2_mono (show x4 ≤ 5 by omega)).trans_eq (by decide : kk2 5 = 2)
      omega
  have hcond : (9 ≤ cubicQQuotientDim (by omega) J ∨ ε3 ≤ 1) →
      10 ≤ δ4 ∧ 11 ≤ δ3 ∧ h4 ≤ 35 ∧ h3 ≤ 34 := by
    intro h
    have hε3_le1 : ε3 ≤ 1 := by
      have h35 : Nat.choose 7 3 = 35 := by decide
      rcases h with hs9 | hle1 <;> omega
    have hδ4_ge10 : 10 ≤ δ4 := by
      by_cases hx1 : 1 ≤ x1
      · have := apolarDefect_four_ge_ten_of_one_pos hN hJ hx1; omega
      · have hx3_ge6 : 6 ≤ x3 := by omega
        have hx4_ge9 : 9 ≤ x4 := by
          by_contra hlt
          have := (kk2_mono (show x4 ≤ 8 by omega)).trans_eq (by decide : kk2 8 = 5)
          omega
        by_contra hlt10
        have hδ4_eq9 : δ4 = 9 := by omega
        rw [hδ4_eq9] at hkk_δ4
        have hkk9 : kk2 9 = 7 := by decide
        omega
    exact ⟨hδ4_ge10, by omega, by omega, by omega⟩
  exact ⟨hδ4_ge6, by omega, by omega, by omega, by omega, hh5_le40, hcond⟩

/-- Packaged W28 Theorem K(a) applied directly to `J = satAt I`. -/
public theorem sigma68_rank66_satAt_theoremK {N : ℕ} (hN : 6 ≤ N)
    {I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val)}
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ 66)
    (hH3 : Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece I 3 (by omega)) = 66)
    (hHN : Module.finrank ℂ (HomogPoly (K := ℂ) 8 N ⧸ degPiece I N le_rfl) = 66)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
      apolarPair p (esymm (Fin 8) ℂ 6) β = 0)
    (c : Fin 8 → ℂ) (hreg_q : IsRegularQuadric (satAt I) 5 c)
    (ℓ : Fin 8 → ℂ) (hreg_l : IsRegularLinear (satAt I) N ℓ) :
    10 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece (satAt I) 4 (by omega)) ∧
    11 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece (satAt I) 3 (by omega)) ∧
    7 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 5 ⧸ degPiece (satAt I) 5 (by omega)) ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece (satAt I) 4 (by omega)) ≤ 56 ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece (satAt I) 3 (by omega)) ≤ 55 ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 8 5 ⧸ degPiece (satAt I) 5 (by omega)) ≤ 59 ∧
    ((cubicQSatGain (by omega) I (satAt I) = 0 ∨ cubicQQuotientDim (by omega) (satAt I) = 10) →
      14 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece (satAt I) 4 (by omega)) ∧
      15 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece (satAt I) 3 (by omega)) ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece (satAt I) 4 (by omega)) ≤ 52 ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece (satAt I) 3 (by omega)) ≤ 51) :=
  sigma68_rank66_theoremK hN hI (satAt_graded I) (le_satAt hI) hH_le hH3
    (by rw [satAt_top_eq]; exact hHN) hApolar c hreg_q ℓ hreg_l

/-- Packaged W28 Theorem K(b) applied directly to `J = satAt I`. -/
public theorem sigma67_rank45_satAt_theoremK {N : ℕ} (hN : 6 ≤ N)
    {I : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 7 m.val)}
    (hI : IsGradedIdeal I)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 7 m.val ⧸ I m) ≤ 45)
    (hH3 : Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece I 3 (by omega)) = 45)
    (hHN : Module.finrank ℂ (HomogPoly (K := ℂ) 7 N ⧸ degPiece I N le_rfl) = 45)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 7 0,
      apolarPair p (esymm (Fin 7) ℂ 6) β = 0)
    (c : Fin 7 → ℂ) (hreg_q : IsRegularQuadric (satAt I) 5 c)
    (ℓ : Fin 7 → ℂ) (hreg_l : IsRegularLinear (satAt I) N ℓ) :
    6 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece (satAt I) 4 (by omega)) ∧
    7 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece (satAt I) 3 (by omega)) ∧
    5 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece (satAt I) 5 (by omega)) ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece (satAt I) 4 (by omega)) ≤ 39 ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece (satAt I) 3 (by omega)) ≤ 38 ∧
    Module.finrank ℂ (HomogPoly (K := ℂ) 7 5 ⧸ degPiece (satAt I) 5 (by omega)) ≤ 40 ∧
    ((9 ≤ cubicQQuotientDim (by omega) (satAt I) ∨ cubicQSatGain (by omega) I (satAt I) ≤ 1) →
      10 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece (satAt I) 4 (by omega)) ∧
      11 ≤ 45 - Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece (satAt I) 3 (by omega)) ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 4 ⧸ degPiece (satAt I) 4 (by omega)) ≤ 35 ∧
      Module.finrank ℂ (HomogPoly (K := ℂ) 7 3 ⧸ degPiece (satAt I) 3 (by omega)) ≤ 34) :=
  sigma67_rank45_theoremK hN hI (satAt_graded I) (le_satAt hI) hH_le hH3
    (by rw [satAt_top_eq]; exact hHN) hApolar c hreg_q ℓ hreg_l

/-- **W28 §4 Threshold Rigidity Step (`ε_3 = 0 ∧ x_5 = 5 ⇒ x_3 ≥ 8 ∧ x_4 = 10 ∧ δ_4 ≥ 10`):**
for `σ_{6,8}` at rank 66 (no regularity of `ℓ` required). -/
public theorem w26_threshold_x4_eq_ten {N : ℕ} (hN : 6 ≤ N)
    {I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val)}
    (hI : IsGradedIdeal I) (hJ : IsGradedIdeal J) (hIJ : ∀ m, I m ≤ J m)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ 66)
    (hH3 : Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece I 3 (by omega)) = 66)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
      apolarPair p (esymm (Fin 8) ℂ 6) β = 0)
    (c : Fin 8 → ℂ) (hreg_q : IsRegularQuadric J 5 c)
    (hε0 : cubicQSatGain (by omega) I J = 0)
    (hx5 : apolarDefect hN (esymm (Fin 8) ℂ 6) J 5 (by decide) = 5) :
    8 ≤ apolarDefect hN (esymm (Fin 8) ℂ 6) J 3 (by decide) ∧
    apolarDefect hN (esymm (Fin 8) ℂ 6) J 4 (by decide) = 10 ∧
    10 ≤ 66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece J 4 (by omega)) := by
  have hstar := (w28_star_ineq (n := 8) (by decide) hN hI hIJ hH_le hH3 hApolar c hreg_q).2
  rw [hε0, add_zero] at hstar
  have hkk := apolarDefect_three_le_kk2_four hN hJ
  have hx4_ge10 : 10 ≤ apolarDefect hN (esymm (Fin 8) ℂ 6) J 4 (by decide) := by
    by_contra hlt
    have := (kk2_mono (show apolarDefect hN (esymm (Fin 8) ℂ 6) J 4 (by decide) ≤ 9 by omega)).trans_eq
      (by decide : kk2 9 = 7)
    omega
  have hx4_le10 : apolarDefect hN (esymm (Fin 8) ℂ 6) J 4 (by decide) ≤ 10 := by
    have hch := apolarDefect_le_choose (n := 8) (D := 6) (by decide) hN hJ 2 (by decide)
    change apolarDefect hN (esymm (Fin 8) ℂ 6) J 4 (by decide) ≤
      Nat.choose (apolarDefect hN (esymm (Fin 8) ℂ 6) J 5 (by decide)) 2 at hch
    rw [hx5] at hch
    exact hch
  have hI4 : degPiece I 4 (by omega) ≤ apolarIdeal 6 (esymm (Fin 8) ℂ 6) 4 := fun p hp =>
    (mem_apolarIdeal_iff _ p).mpr fun β =>
      apolar_all_of_top_degree hN hI (esymm (Fin 8) ℂ 6) hApolar ⟨4, by omega⟩ (by dsimp; omega) p hp β
  have h4 := (hilbert_add_apolarDefect_le hN (esymm (Fin 8) ℂ 6) I J 4 (by decide)
    (hIJ ⟨4, by omega⟩) hI4).trans (hH_le ⟨4, by omega⟩)
  exact ⟨hstar, by omega, by omega⟩

/-- **W28 §4 Threshold Kill (`w26_threshold_impossible`):**
for `σ_{6,8}` at rank 66, the W26 §5.3 threshold configuration `ε_3 = 0 ∧ x_5 = 5 ∧ δ_4 ≤ 6`
is impossible (`x_3 ≥ 8 ⇒ x_4 = 10 > 6`). -/
public theorem w26_threshold_impossible {N : ℕ} (hN : 6 ≤ N)
    {I J : (m : Fin (N + 1)) → Submodule ℂ (HomogPoly (K := ℂ) 8 m.val)}
    (hI : IsGradedIdeal I) (hJ : IsGradedIdeal J) (hIJ : ∀ m, I m ≤ J m)
    (hH_le : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) 8 m.val ⧸ I m) ≤ 66)
    (hH3 : Module.finrank ℂ (HomogPoly (K := ℂ) 8 3 ⧸ degPiece I 3 (by omega)) = 66)
    (hApolar : ∀ p ∈ degPiece I 6 hN, ∀ β : OrderedExp 8 0,
      apolarPair p (esymm (Fin 8) ℂ 6) β = 0)
    (c : Fin 8 → ℂ) (hreg_q : IsRegularQuadric J 5 c) :
    ¬ (cubicQSatGain (by omega) I J = 0 ∧
      apolarDefect hN (esymm (Fin 8) ℂ 6) J 5 (by decide) = 5 ∧
      66 - Module.finrank ℂ (HomogPoly (K := ℂ) 8 4 ⧸ degPiece J 4 (by omega)) ≤ 6) := by
  rintro ⟨hε0, hx5, hδ4⟩
  have h := (w26_threshold_x4_eq_ten hN hI hJ hIJ hH_le hH3 hApolar c hreg_q hε0 hx5).2.2
  omega

end TheoremKAndThreshold

/-! ### Axiom audit -/


end WaringEsymm4
