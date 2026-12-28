module

public import WaringEsymm4.BorderApolarityFromDecomp

import WaringEsymm4.OddBorderRankComplete
import WaringEsymm4.OddBorderRankTheorem
import all WaringEsymm4.OddBorderRankComplete
import all WaringEsymm4.OddBorderRankTheorem

/-!
# W24 Nonmonomial Full-Row Obstruction via Weight Filtration

This file formalizes W24 §§2–3: given a graded border-apolar ideal `I` for `esymm (Fin n) ℂ 5`
at candidate border rank `r = Nat.choose n 2 + n` (`n ≥ 6`) whose cubic `Q`-intersection has a
full surviving row `y_a^2 S_1` (`M_3 = n`) and quartic survivor count `M_4 = Nat.choose n 2`,
no such ideal can exist.

Key steps (valid for arbitrary nonmonomial cubic tails, with zero saturation or monomiality
assumptions on `I`):
1. `A_1 E_4 = E_5` via `y_T (y_a - y_d)(y_b - y_c)` and Johnson graph connectivity, forcing
   `B_5 = E_5` and `M_5 = Nat.choose n 2 + n - 1`.
2. Weight filtration `w_a(u) = 2 d - u_a` (`w(y_a) = 1`, `w(z_i) = 2`) on `K = I ∩ Q`,
   giving `G = in_w(K)` with `C ≤ G ≤ Q` and `dim G_d = dim K_d`.
3. Weight-decreasing `Q_4` reduction modulo `S_1 K_3` leaves remainders in `(Q/C)_4` of weight
   `≤ 6`, forcing `y_a^2 W ⊆ G_5` at weight `8` where `dim W = Nat.choose (n - 1) 3 - (n - 1)`.
4. The degree-5 weight-split budget matches `M_5 = Nat.choose n 2 + n - 1` with equality,
   killing `e = 0`, `e = 1`, and (via injectivity of the quadratic catalecticant of `σ_{4,n-1}`)
   `e = 2`.
-/

set_option maxHeartbeats 0
set_option maxRecDepth 16384

@[expose] public section
namespace WaringEsymm4.QuinticWeightFiltration

open BorderApolarity MvPolynomial
open scoped Classical

section WeightFiltration

variable {n : ℕ}

/-- Weight `w_a(u) = 2 d - u(a)`, corresponding to `w(y_a) = 1` and `w(y_i) = 2` (`i ≠ a`). -/
private def wt (a : Fin n) {d : ℕ} (u : OrderedExp n d) : ℕ :=
  2 * d - (u.1 a : ℕ)

private theorem exp_le_deg {d : ℕ} (u : OrderedExp n d) (i : Fin n) :
    (u.1 i : ℕ) ≤ d := by
  have h := Finset.single_le_sum (f := fun j : Fin n => (u.1 j : ℕ))
    (fun j _ => Nat.zero_le _) (Finset.mem_univ i)
  simpa [u.2] using h

private theorem wt_le_two_mul {d : ℕ} (a : Fin n) (u : OrderedExp n d) :
    wt a u ≤ 2 * d := Nat.sub_le _ _

private theorem deg_le_wt {d : ℕ} (a : Fin n) (u : OrderedExp n d) :
    d ≤ wt a u := by
  have h := exp_le_deg u a
  unfold wt
  omega

private theorem wt_mulExponent {d : ℕ} (a j : Fin n) (u : OrderedExp n d) :
    wt a (mulExponent j u) = wt a u + if j = a then 1 else 2 := by
  have h := exp_le_deg u a
  unfold wt
  change 2 * (d + 1) - ((u.1 a : ℕ) + if a = j then 1 else 0) = _
  by_cases hj : j = a
  · subst hj; simp; omega
  · have h' : a ≠ j := Ne.symm hj
    simp [hj, h']; omega

/-- Subspace of homogeneous degree-`d` polynomials of weight `< k`. -/
private noncomputable def filtLt (a : Fin n) (d k : ℕ) :
    Submodule ℂ (HomogPoly (K := ℂ) n d) :=
  coordinateSpace (Finset.univ.filter fun u => wt a u < k)

/-- Subspace of homogeneous degree-`d` polynomials of weight `≤ w`. -/
private noncomputable def filtLe (a : Fin n) (d w : ℕ) :
    Submodule ℂ (HomogPoly (K := ℂ) n d) :=
  coordinateSpace (Finset.univ.filter fun u => wt a u ≤ w)

private theorem filtLt_succ (a : Fin n) (d w : ℕ) :
    filtLt a d (w + 1) = filtLe a d w := by
  simp only [filtLt, filtLe, Nat.lt_succ_iff]

private theorem filtLt_zero (a : Fin n) (d : ℕ) :
    filtLt a d 0 = ⊥ := by
  apply le_antisymm ?_ bot_le
  intro p hp
  funext u
  exact hp u (by simp)

private theorem filtLt_top (a : Fin n) (d : ℕ) :
    filtLt a d (2 * d + 1) = ⊤ := by
  apply le_antisymm le_top
  intro p _ u hu
  exfalso
  apply hu
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  have := wt_le_two_mul a u
  omega

/-- Projection onto the weight-`w` homogeneous slice. -/
private noncomputable def wtProj (a : Fin n) (d w : ℕ) :
    HomogPoly (K := ℂ) n d →ₗ[ℂ] HomogPoly (K := ℂ) n d where
  toFun p u := if wt a u = w then p u else 0
  map_add' p q := by ext u; by_cases h : wt a u = w <;> simp [h]
  map_smul' c p := by ext u; by_cases h : wt a u = w <;> simp [h]

/-- Weight-`w` graded piece of the weight-initial subspace `in_w(U)`. -/
private noncomputable def wtInit (a : Fin n) (d : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n d)) (w : ℕ) :
    Submodule ℂ (HomogPoly (K := ℂ) n d) :=
  (U ⊓ filtLe a d w).map (wtProj a d w)

private theorem wtInit_step_finrank (a : Fin n) (d : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n d)) (w : ℕ) :
    Module.finrank ℂ (wtInit a d U w) +
      Module.finrank ℂ (U ⊓ filtLt a d w : Submodule ℂ (HomogPoly (K := ℂ) n d)) =
      Module.finrank ℂ (U ⊓ filtLe a d w : Submodule ℂ (HomogPoly (K := ℂ) n d)) := by
  let V := U ⊓ filtLe a d w
  let f := (wtProj a d w).domRestrict V
  have hr : f.range = wtInit a d U w := LinearMap.range_domRestrict _ _
  have hk : f.ker.map V.subtype = U ⊓ filtLt a d w := by
    ext p
    constructor
    · rintro ⟨⟨p, hpV⟩, hker, rfl⟩
      refine ⟨hpV.1, fun u hu => ?_⟩
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, not_lt] at hu
      by_cases hwu : wt a u = w
      · have h0 := congrFun hker u
        simpa [f, wtProj, hwu] using h0
      · exact hpV.2 u (by simp only [Finset.mem_filter, Finset.mem_univ, true_and]; omega)
    · rintro ⟨hpU, hpLt⟩
      have hpLe : p ∈ filtLe a d w := by
        intro u hu
        apply hpLt u
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hu ⊢
        omega
      refine ⟨⟨p, ⟨hpU, hpLe⟩⟩, ?_, rfl⟩
      ext u
      change (if wt a u = w then p u else 0) = 0
      split_ifs with hwu
      · exact hpLt u (by simp [hwu])
      · rfl
  have hkd := Submodule.finrank_map_subtype_eq V f.ker
  rw [hk] at hkd
  have hfn := f.finrank_range_add_finrank_ker
  rw [hr, ← hkd] at hfn
  exact hfn

private theorem sum_wtInit_finrank_aux (a : Fin n) (d : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n d)) (k : ℕ) :
    (∑ w ∈ Finset.range k, Module.finrank ℂ (wtInit a d U w)) =
      Module.finrank ℂ (U ⊓ filtLt a d k : Submodule ℂ (HomogPoly (K := ℂ) n d)) := by
  induction k with
  | zero =>
    rw [Finset.sum_range_zero, filtLt_zero, inf_bot_eq, finrank_bot]
  | succ k ih =>
    rw [Finset.sum_range_succ, ih, filtLt_succ, Nat.add_comm]
    exact wtInit_step_finrank a d U k

/-- Taking the weight-initial space preserves exact total dimension. -/
private theorem sum_wtInit_finrank (a : Fin n) (d : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n d)) :
    (∑ w ∈ Finset.range (2 * d + 1), Module.finrank ℂ (wtInit a d U w)) =
      Module.finrank ℂ U := by
  rw [sum_wtInit_finrank_aux, filtLt_top, inf_top_eq]

private theorem wtProj_mulCoordinate (a j : Fin n) (d w : ℕ)
    (p : HomogPoly (K := ℂ) n d) :
    wtProj a (d + 1) (w + if j = a then 1 else 2) (mulCoordinate j p) =
      mulCoordinate j (wtProj a d w p) := by
  ext v
  simp only [wtProj, LinearMap.coe_mk, AddHom.coe_mk, mulCoordinate]
  by_cases hv : wt a v = w + if j = a then 1 else 2
  · simp only [hv, ite_true]
    apply Finset.sum_congr rfl
    intro u _
    by_cases huv : mulExponent j u = v
    · have hw : wt a u = w := by
        have h1 := wt_mulExponent a j u
        rw [huv, hv] at h1
        omega
      simp [huv, hw]
    · simp [huv]
  · simp only [hv, ite_false]
    symm
    apply Finset.sum_eq_zero
    intro u _
    by_cases huv : mulExponent j u = v
    · have hwu : wt a u ≠ w := by
        intro h
        apply hv
        rw [← huv, wt_mulExponent, h]
      simp [huv, hwu]
    · simp [huv]

private theorem mulCoordinate_filtLe (a j : Fin n) (d w : ℕ)
    (p : HomogPoly (K := ℂ) n d) (hp : p ∈ filtLe a d w) :
    mulCoordinate j p ∈ filtLe a (d + 1) (w + if j = a then 1 else 2) := by
  intro v hv
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, not_le] at hv
  simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  apply Finset.sum_eq_zero
  intro u _
  split_ifs with huv
  · apply hp u
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, not_le]
    have := wt_mulExponent a j u
    rw [huv] at this
    omega
  · rfl

/-- Variable multiplication maps `wtInit a d U w` into `wtInit a (d+1) V (w + δ_j)`. -/
private theorem mulCoordinate_mem_wtInit (a j : Fin n) (d w : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n d))
    (V : Submodule ℂ (HomogPoly (K := ℂ) n (d + 1)))
    (hUV : ∀ q ∈ U, mulCoordinate j q ∈ V)
    {p : HomogPoly (K := ℂ) n d} (hp : p ∈ wtInit a d U w) :
    mulCoordinate j p ∈ wtInit a (d + 1) V (w + if j = a then 1 else 2) := by
  obtain ⟨q, ⟨hqU, hqLe⟩, rfl⟩ := hp
  refine ⟨mulCoordinate j q, ⟨hUV q hqU, mulCoordinate_filtLe a j d w q hqLe⟩, ?_⟩
  exact wtProj_mulCoordinate a j d w q

private theorem wtInit_le_Q (a : Fin n) (d w : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n d)) (hUQ : U ≤ Q (K := ℂ) n d) :
    wtInit a d U w ≤ Q (K := ℂ) n d := by
  rintro p ⟨q, ⟨hqU, _⟩, rfl⟩ u hu
  change (if wt a u = w then q u else 0) = 0
  split_ifs
  · exact hUQ hqU u hu
  · rfl

private theorem wtInit_le_wtSlice (a : Fin n) (d w : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n d)) :
    wtInit a d U w ≤ coordinateSpace (Finset.univ.filter fun u => wt a u = w) := by
  rintro p ⟨q, _, rfl⟩ u hu
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hu
  change (if wt a u = w then q u else 0) = 0
  simp [hu]

/-- Monomials in `C_d`: divisible by `y_i^2` for some transverse variable `i ≠ a`. -/
private noncomputable def C_monoms (a : Fin n) (d : ℕ) : Finset (OrderedExp n d) :=
  Finset.univ.filter fun u => ∃ i, i ≠ a ∧ 2 ≤ (u.1 i : ℕ)

/-- Monomials in `(Q/C)_d`: `y_a^2` divides `u` and all transverse exponents are `≤ 1`. -/
private noncomputable def QC_monoms (a : Fin n) (d : ℕ) : Finset (OrderedExp n d) :=
  Finset.univ.filter fun u => 2 ≤ (u.1 a : ℕ) ∧ ∀ i, i ≠ a → (u.1 i : ℕ) ≤ 1

private noncomputable def C_monoms_wt (a : Fin n) (d w : ℕ) : Finset (OrderedExp n d) :=
  (C_monoms a d).filter fun u => wt a u = w

private noncomputable def QC_monoms_wt (a : Fin n) (d w : ℕ) : Finset (OrderedExp n d) :=
  (QC_monoms a d).filter fun u => wt a u = w

private theorem disjoint_C_QC (a : Fin n) (d : ℕ) :
    Disjoint (C_monoms a d) (QC_monoms a d) := by
  apply Finset.disjoint_left.mpr
  intro u hC hQC
  obtain ⟨i, hia, hi2⟩ := (Finset.mem_filter.mp hC).2
  have hi1 := (Finset.mem_filter.mp hQC).2.2 i hia
  omega

private theorem union_C_QC (a : Fin n) (d : ℕ) :
    C_monoms a d ∪ QC_monoms a d = Q_monoms n d := by
  ext u
  simp only [Finset.mem_union, C_monoms, QC_monoms, Q_monoms, Finset.mem_filter,
    Finset.mem_univ, true_and, isSquarefreeExp, not_forall, not_le]
  constructor
  · rintro (⟨i, _, hi⟩ | ⟨ha, _⟩)
    · exact ⟨i, by omega⟩
    · exact ⟨a, by omega⟩
  · rintro ⟨i, hi⟩
    by_cases htr : ∃ j, j ≠ a ∧ 2 ≤ (u.1 j : ℕ)
    · exact Or.inl htr
    · right
      push Not at htr
      have hle : ∀ j, j ≠ a → (u.1 j : ℕ) ≤ 1 := fun j hj => by have := htr j hj; omega
      refine ⟨?_, hle⟩
      by_cases hia : i = a
      · subst hia; omega
      · have := hle i hia; omega

/-- Projection onto `QC_monoms a d`. -/
private noncomputable def projQC (a : Fin n) (d : ℕ) :
    HomogPoly (K := ℂ) n d →ₗ[ℂ] HomogPoly (K := ℂ) n d where
  toFun p u := if u ∈ QC_monoms a d then p u else 0
  map_add' p q := by ext u; by_cases h : u ∈ QC_monoms a d <;> simp [h]
  map_smul' c p := by ext u; by_cases h : u ∈ QC_monoms a d <;> simp [h]

/-- Weight-`w` slice of `(G/C)_d`, realized inside `coordinateSpace (QC_monoms a d)`. -/
private noncomputable def G_QC (a : Fin n) (d : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n d)) (w : ℕ) :
    Submodule ℂ (HomogPoly (K := ℂ) n d) :=
  wtInit a d U w ⊓ coordinateSpace (QC_monoms a d)

private theorem wtInit_split_C_QC (a : Fin n) (d w : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n d)) (hUQ : U ≤ Q (K := ℂ) n d)
    (hC : ∀ u ∈ C_monoms a d, Pi.single u (1 : ℂ) ∈ wtInit a d U (wt a u)) :
    wtInit a d U w = coordinateSpace (C_monoms_wt a d w) ⊔ G_QC a d U w ∧
      Disjoint (coordinateSpace (K := ℂ) (C_monoms_wt a d w)) (G_QC a d U w) := by
  have hCle : coordinateSpace (K := ℂ) (C_monoms_wt a d w) ≤ wtInit a d U w := by
    intro p hp
    have hsum : p = ∑ u ∈ C_monoms_wt a d w, p u • Pi.single u (1 : ℂ) := by
      ext v
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.single_apply]
      by_cases hv : v ∈ C_monoms_wt a d w
      · rw [Finset.sum_eq_single v]
        · simp
        · intro u _ huv; simp [huv.symm]
        · intro h; exact (h hv).elim
      · rw [hp v hv]
        symm
        apply Finset.sum_eq_zero
        intro u hu
        have huv : v ≠ u := fun h => hv (h ▸ hu)
        simp [huv]
    rw [hsum]
    apply Submodule.sum_mem
    intro u hu
    obtain ⟨huC, hwu⟩ := Finset.mem_filter.mp hu
    exact Submodule.smul_mem _ _ (hwu ▸ hC u huC)
  have hdis : Disjoint (coordinateSpace (K := ℂ) (C_monoms_wt a d w)) (G_QC a d U w) := by
    rw [Submodule.disjoint_def]
    intro p hpC hpQC
    ext u
    by_cases hu : u ∈ C_monoms_wt a d w
    · apply hpQC.2 u
      intro hmem
      exact Finset.disjoint_left.mp (disjoint_C_QC a d) (Finset.mem_filter.mp hu).1 hmem
    · exact hpC u hu
  refine ⟨le_antisymm ?_ (sup_le hCle inf_le_left), hdis⟩
  intro p hp
  let pC : HomogPoly (K := ℂ) n d := fun u => if u ∈ C_monoms_wt a d w then p u else 0
  have hpC_mem : pC ∈ coordinateSpace (K := ℂ) (C_monoms_wt a d w) := by
    intro u hu; simp [pC, hu]
  have hpQC_mem : p - pC ∈ G_QC a d U w := by
    refine ⟨Submodule.sub_mem _ hp (hCle hpC_mem), ?_⟩
    intro u hu
    change p u - (if u ∈ C_monoms_wt a d w then p u else 0) = 0
    by_cases huC : u ∈ C_monoms_wt a d w
    · simp [huC]
    · simp only [huC, ite_false, sub_zero]
      by_cases hwu : wt a u = w
      · apply wtInit_le_Q a d w U hUQ hp u
        rw [← union_C_QC a d, Finset.mem_union]
        rintro (hC' | hQC')
        · exact huC (Finset.mem_filter.mpr ⟨hC', hwu⟩)
        · exact hu hQC'
      · exact wtInit_le_wtSlice a d w U hp u (by simp [hwu])
  exact Submodule.mem_sup.mpr ⟨pC, hpC_mem, p - pC, hpQC_mem, by simp⟩

private theorem projQC_mem_G_QC (a : Fin n) (d w : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n d)) (hUQ : U ≤ Q (K := ℂ) n d)
    (hC : ∀ u ∈ C_monoms a d, Pi.single u (1 : ℂ) ∈ wtInit a d U (wt a u))
    {p : HomogPoly (K := ℂ) n d} (hp : p ∈ wtInit a d U w) :
    projQC a d p ∈ G_QC a d U w := by
  have ⟨hsplit, _⟩ := wtInit_split_C_QC a d w U hUQ hC
  rw [hsplit] at hp
  obtain ⟨pC, hpC, pQC, hpQC, rfl⟩ := Submodule.mem_sup.mp hp
  have heq : projQC a d (pC + pQC) = pQC := by
    ext u
    simp only [projQC, LinearMap.coe_mk, AddHom.coe_mk, Pi.add_apply]
    by_cases hu : u ∈ QC_monoms a d
    · have huC : u ∉ C_monoms_wt a d w := fun h =>
        Finset.disjoint_left.mp (disjoint_C_QC a d) (Finset.mem_filter.mp h).1 hu
      simp [hu, hpC u huC]
    · simp [hu, hpQC.2 u hu]
  rwa [heq]

private theorem survivors_add_sum_G_QC (a : Fin n) (d : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n d)) (hUQ : U ≤ Q (K := ℂ) n d)
    (hC : ∀ u ∈ C_monoms a d, Pi.single u (1 : ℂ) ∈ wtInit a d U (wt a u)) :
    (Q_monoms n d \ leadingIndices U).card +
      (∑ w ∈ Finset.range (2 * d + 1), Module.finrank ℂ (G_QC a d U w)) =
      (QC_monoms a d).card := by
  have hwt (w : ℕ) : Module.finrank ℂ (wtInit a d U w) =
      (C_monoms_wt a d w).card + Module.finrank ℂ (G_QC a d U w) := by
    obtain ⟨hsplit, hdis⟩ := wtInit_split_C_QC a d w U hUQ hC
    have hdim := Submodule.finrank_sup_add_finrank_inf_eq
      (coordinateSpace (K := ℂ) (C_monoms_wt a d w)) (G_QC a d U w)
    rw [← hsplit, hdis.eq_bot, finrank_bot, add_zero] at hdim
    have hcs : Module.finrank ℂ (coordinateSpace (K := ℂ) (C_monoms_wt a d w)) =
        (C_monoms_wt a d w).card := by
      rw [← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]
    rw [hcs] at hdim
    exact hdim
  have hsum : Module.finrank ℂ U =
      (∑ w ∈ Finset.range (2 * d + 1), (C_monoms_wt a d w).card) +
      (∑ w ∈ Finset.range (2 * d + 1), Module.finrank ℂ (G_QC a d U w)) := by
    rw [← sum_wtInit_finrank a d U, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun w _ => hwt w
  have hCsum : (∑ w ∈ Finset.range (2 * d + 1), (C_monoms_wt a d w).card) =
      (C_monoms a d).card := by
    have hbij : (C_monoms a d).card =
        ∑ w ∈ Finset.range (2 * d + 1), ((C_monoms a d).filter fun u => wt a u = w).card := by
      rw [← Finset.card_biUnion]
      · congr 1
        ext u
        simp only [Finset.mem_biUnion, Finset.mem_range, Finset.mem_filter]
        constructor
        · intro hu; exact ⟨wt a u, by have := wt_le_two_mul a u; omega, hu, rfl⟩
        · rintro ⟨_, _, hu, _⟩; exact hu
      · intro w1 _ w2 _ hne
        apply Finset.disjoint_left.mpr
        intro u h1 h2
        exact hne ((Finset.mem_filter.mp h1).2.symm.trans (Finset.mem_filter.mp h2).2)
    exact hbij.symm
  rw [hCsum] at hsum
  have hsub : leadingIndices U ⊆ Q_monoms n d := by
    simpa [Q] using leadingIndices_mono hUQ
  have hQcard : (Q_monoms n d).card = (C_monoms a d).card + (QC_monoms a d).card := by
    rw [← union_C_QC a d, Finset.card_union_of_disjoint (disjoint_C_QC a d)]
  have hlead : (leadingIndices U).card = Module.finrank ℂ U :=
    leadingMonomials_card_eq_finrank U
  have hle := Finset.card_le_card hsub
  rw [Finset.card_sdiff_of_subset hsub, hlead]
  omega

end WeightFiltration

section CountingQC

variable {n : ℕ}

/-- Build the monomial in `QC_monoms a d` with transverse support `S ⊆ univ.erase a`. -/
private def qcExp (a : Fin n) (d : ℕ) (S : Finset (Fin n))
    (hS : S.card ≤ d - 2) (ha : a ∉ S) : OrderedExp n d :=
  ⟨fun i => ⟨if i = a then d - S.card else if i ∈ S then 1 else 0, by
    split_ifs with h1 h2
    · omega
    · have := Finset.card_pos.mpr ⟨i, h2⟩; omega
    · omega⟩, by
    have hsplit : (∑ i : Fin n, (if i = a then d - S.card else if i ∈ S then 1 else 0)) =
        (d - S.card) + ∑ i ∈ Finset.univ.erase a, (if i ∈ S then 1 else 0) := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ a)]
      simp only [ite_true]
      congr 1
      apply Finset.sum_congr rfl
      intro i hi
      simp [(Finset.mem_erase.mp hi).1]
    have hsub : S ⊆ Finset.univ.erase a := fun i hi =>
      Finset.mem_erase.mpr ⟨fun h => ha (h ▸ hi), Finset.mem_univ i⟩
    have hsum : (∑ i ∈ Finset.univ.erase a, (if i ∈ S then 1 else 0)) = S.card := by
      rw [← Finset.sum_filter, Finset.sum_const, smul_eq_mul, mul_one]
      congr 1
      ext i
      simp only [Finset.mem_filter, Finset.mem_erase, Finset.mem_univ, and_true]
      exact ⟨fun h => h.2, fun h => ⟨fun h' => ha (h' ▸ h), h⟩⟩
    change (∑ i : Fin n, (if i = a then d - S.card else if i ∈ S then 1 else 0)) = d
    rw [hsplit, hsum]
    omega⟩

private theorem qcExp_apply (a : Fin n) (d : ℕ) (S : Finset (Fin n))
    (hS : S.card ≤ d - 2) (ha : a ∉ S) (i : Fin n) :
    ((qcExp a d S hS ha).1 i : ℕ) = if i = a then d - S.card else if i ∈ S then 1 else 0 := rfl

private theorem qcExp_mem_QC_wt (a : Fin n) (d : ℕ) (hd : 2 ≤ d) (S : Finset (Fin n))
    (hS : S.card ≤ d - 2) (ha : a ∉ S) :
    qcExp a d S hS ha ∈ QC_monoms_wt a d (d + S.card) := by
  simp only [QC_monoms_wt, QC_monoms, Finset.mem_filter, Finset.mem_univ, true_and]
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · simp [qcExp_apply]; omega
  · intro i hi; simp [qcExp_apply, hi]; split_ifs <;> omega
  · unfold wt; simp [qcExp_apply]; omega

private theorem card_QC_monoms_wt (a : Fin n) (d e : ℕ) (hd : 2 ≤ d) (he : e ≤ d - 2) :
    (QC_monoms_wt a d (d + e)).card = Nat.choose (n - 1) e := by
  have hcard : ((Finset.univ.erase a).powersetCard e).card = Nat.choose (n - 1) e := by
    rw [Finset.card_powersetCard, Finset.card_erase_of_mem (Finset.mem_univ a),
      Finset.card_univ, Fintype.card_fin]
  rw [← hcard]
  symm
  apply Finset.card_bij (fun S hS =>
    qcExp a d S (by rw [(Finset.mem_powersetCard.mp hS).2]; exact he)
      (fun ha => (Finset.mem_erase.mp ((Finset.mem_powersetCard.mp hS).1 ha)).1 rfl))
  · intro S hS
    have hc := (Finset.mem_powersetCard.mp hS).2
    simpa [hc] using qcExp_mem_QC_wt a d hd S (by omega)
      (fun ha => (Finset.mem_erase.mp ((Finset.mem_powersetCard.mp hS).1 ha)).1 rfl)
  · intro S hS T hT heq
    ext i
    by_cases hia : i = a
    · subst i
      have h1 : a ∉ S := fun ha => (Finset.mem_erase.mp ((Finset.mem_powersetCard.mp hS).1 ha)).1 rfl
      have h2 : a ∉ T := fun ha => (Finset.mem_erase.mp ((Finset.mem_powersetCard.mp hT).1 ha)).1 rfl
      simp [h1, h2]
    · have hi := congrArg (fun u : OrderedExp n d => (u.1 i : ℕ)) heq
      simp only [qcExp_apply, hia, ite_false] at hi
      by_cases hiS : i ∈ S <;> by_cases hiT : i ∈ T <;> simp_all
  · intro u hu
    obtain ⟨huQC, hwu⟩ := Finset.mem_filter.mp hu
    obtain ⟨hua, htr⟩ := (Finset.mem_filter.mp huQC).2
    let S : Finset (Fin n) := (Finset.univ.erase a).filter fun i => (u.1 i : ℕ) = 1
    have hSc : S.card = e := by
      have hsum : (∑ i : Fin n, (u.1 i : ℕ)) = (u.1 a : ℕ) + S.card := by
        rw [← Finset.add_sum_erase _ _ (Finset.mem_univ a)]
        congr 1
        have h1 : (∑ i ∈ Finset.univ.erase a, (u.1 i : ℕ)) =
            ∑ i ∈ Finset.univ.erase a, if (u.1 i : ℕ) = 1 then 1 else 0 := by
          apply Finset.sum_congr rfl
          intro i hi
          have hle := htr i (Finset.mem_erase.mp hi).1
          split_ifs <;> omega
        rw [h1, ← Finset.sum_filter, Finset.sum_const, smul_eq_mul, mul_one]
      rw [u.2] at hsum
      unfold wt at hwu
      omega
    refine ⟨S, Finset.mem_powersetCard.mpr ⟨Finset.filter_subset _ _, hSc⟩, ?_⟩
    apply Subtype.ext; funext i; apply Fin.ext
    rw [qcExp_apply]
    by_cases hia : i = a
    · subst hia; simp only [ite_true]; unfold wt at hwu; omega
    · simp only [hia, ite_false, S, Finset.mem_filter, Finset.mem_erase, Finset.mem_univ,
        and_true]
      have hle := htr i hia
      split_ifs <;> omega

private theorem QC_monoms_wt_empty_of_out (a : Fin n) (d w : ℕ)
    (hw : w < d ∨ 2 * d - 2 < w) : QC_monoms_wt a d w = ∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro u hu
  obtain ⟨huQC, hwu⟩ := Finset.mem_filter.mp hu
  have hua := (Finset.mem_filter.mp huQC).2.1
  have h1 := deg_le_wt a u
  unfold wt at hwu
  omega

private theorem card_QC_monoms_eq_sum (a : Fin n) (d : ℕ) (hd : 2 ≤ d) :
    (QC_monoms a d).card = ∑ e ∈ Finset.range (d - 1), Nat.choose (n - 1) e := by
  have hbij : (QC_monoms a d).card =
      ∑ e ∈ Finset.range (d - 1), (QC_monoms_wt a d (d + e)).card := by
    rw [← Finset.card_biUnion]
    · congr 1
      ext u
      simp only [Finset.mem_biUnion, Finset.mem_range, QC_monoms_wt, Finset.mem_filter]
      constructor
      · intro hu
        have hua := (Finset.mem_filter.mp hu).2.1
        have hle := exp_le_deg u a
        refine ⟨d - (u.1 a : ℕ), by omega, hu, ?_⟩
        unfold wt; omega
      · rintro ⟨_, _, hu, _⟩; exact hu
    · intro e1 _ e2 _ hne
      apply Finset.disjoint_left.mpr
      intro u h1 h2
      have := (Finset.mem_filter.mp h1).2.symm.trans (Finset.mem_filter.mp h2).2
      omega
  rw [hbij]
  apply Finset.sum_congr rfl
  intro e he
  exact card_QC_monoms_wt a d e hd (by have := Finset.mem_range.mp he; omega)

private theorem card_QC_monoms_four (a : Fin n) (hn : 2 ≤ n) :
    (QC_monoms a 4).card = Nat.choose n 2 + 1 := by
  rw [card_QC_monoms_eq_sum a 4 (by decide)]
  simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
    Nat.choose_zero_right, Nat.choose_one_right]
  have hp := Nat.choose_succ_succ (n - 1) 1
  rw [show (n - 1).succ = n by omega, Nat.choose_one_right] at hp
  change Nat.choose n 2 = (n - 1) + Nat.choose (n - 1) 2 at hp
  omega

private theorem card_QC_monoms_five (a : Fin n) (hn : 2 ≤ n) :
    (QC_monoms a 5).card = Nat.choose n 2 + 1 + Nat.choose (n - 1) 3 := by
  rw [card_QC_monoms_eq_sum a 5 (by decide)]
  simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty, zero_add,
    Nat.choose_zero_right, Nat.choose_one_right]
  have hp := Nat.choose_succ_succ (n - 1) 1
  rw [show (n - 1).succ = n by omega, Nat.choose_one_right] at hp
  change Nat.choose n 2 = (n - 1) + Nat.choose (n - 1) 2 at hp
  omega

private theorem G_QC_eq_bot_of_out (a : Fin n) (d w : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n d))
    (hw : w < d ∨ 2 * d - 2 < w) : G_QC a d U w = ⊥ := by
  apply le_antisymm ?_ bot_le
  intro p hp
  ext u
  by_cases hu : u ∈ QC_monoms a d
  · by_cases hwu : wt a u = w
    · exfalso
      have hmem : u ∈ QC_monoms_wt a d w := Finset.mem_filter.mpr ⟨hu, hwu⟩
      rw [QC_monoms_wt_empty_of_out a d w hw] at hmem
      exact Finset.notMem_empty u hmem
    · exact wtInit_le_wtSlice a d w U hp.1 u (by simp [hwu])
  · exact hp.2 u hu

end CountingQC

section CubicBasisAndReduction

variable {n : ℕ}

/-- Every monomial in `C_monoms a (d + 1)` (`d ≥ 3`) is `mulExponent j u` for some `u ∈ C_monoms a d`. -/
private theorem exists_C_preimage (a : Fin n) {d : ℕ} (hd : 3 ≤ d)
    {v : OrderedExp n (d + 1)} (hv : v ∈ C_monoms a (d + 1)) :
    ∃ (j : Fin n) (u : OrderedExp n d), u ∈ C_monoms a d ∧ mulExponent j u = v := by
  obtain ⟨i, hia, hi2⟩ := (Finset.mem_filter.mp hv).2
  have hex : ∃ j : Fin n, 1 ≤ (v.1 j : ℕ) ∧ (j = i → 3 ≤ (v.1 i : ℕ)) := by
    by_cases hi3 : 3 ≤ (v.1 i : ℕ)
    · exact ⟨i, by omega, fun _ => hi3⟩
    · by_contra hno
      push Not at hno
      have hz : ∀ j : Fin n, j ≠ i → (v.1 j : ℕ) = 0 := by
        intro j hji
        by_contra hpos
        have := hno j (by omega)
        exact hji this.1
      have hsum : (∑ j : Fin n, (v.1 j : ℕ)) = (v.1 i : ℕ) :=
        Finset.sum_eq_single i (fun j _ hji => hz j hji) (by simp)
      rw [v.2] at hsum
      omega
  obtain ⟨j, hj1, hji⟩ := hex
  have hsum : (∑ k : Fin n, ((v.1 k : ℕ) - if k = j then 1 else 0)) = d := by
    rw [Finset.sum_tsub_distrib _ (fun k _ => by split_ifs with h; subst h; exact hj1; exact Nat.zero_le _)]
    simp [v.2]
  let u : OrderedExp n d := ⟨fun k => ⟨(v.1 k : ℕ) - if k = j then 1 else 0, by
    have := Finset.single_le_sum (f := fun t : Fin n => (v.1 t : ℕ) - if t = j then 1 else 0)
      (fun t _ => Nat.zero_le _) (Finset.mem_univ k)
    rw [hsum] at this; omega⟩, hsum⟩
  refine ⟨j, u, ?_, ?_⟩
  · simp only [C_monoms, Finset.mem_filter, Finset.mem_univ, true_and]
    refine ⟨i, hia, ?_⟩
    change 2 ≤ (v.1 i : ℕ) - if i = j then 1 else 0
    by_cases he : i = j
    · subst he; have := hji rfl; simp; omega
    · simp [he]; omega
  · apply Subtype.ext; funext k; apply Fin.ext
    change (v.1 k : ℕ) - (if k = j then 1 else 0) + (if k = j then 1 else 0) = (v.1 k : ℕ)
    split_ifs with hk
    · subst hk; omega
    · omega

/-- Reduced cubic basis of `K_3` with arbitrary nonmonomial tails in `y_a^2 S_1`. -/
private theorem exists_reduced_K3_basis (a : Fin n)
    (K3 : Submodule ℂ (HomogPoly (K := ℂ) n 3)) (hKQ : K3 ≤ Q (K := ℂ) n 3)
    (hfull : ∀ u ∈ C_monoms a 3, u ∈ leadingIndices K3)
    (hM3 : (Q_monoms n 3 \ leadingIndices K3).card = n) :
    ∀ u ∈ C_monoms a 3, ∃ f ∈ K3,
      f u = 1 ∧ ∀ v, v ≠ u → v ∉ QC_monoms a 3 → f v = 0 := by
  have hQC3_card : (QC_monoms a 3).card = n := by
    rw [card_QC_monoms_eq_sum a 3 (by decide)]
    simp [Finset.sum_range_succ]
    have : 0 < n := Fin.pos a
    omega
  have hsub : leadingIndices K3 ⊆ Q_monoms n 3 := by
    simpa [Q] using leadingIndices_mono hKQ
  have hQcard : (Q_monoms n 3).card = (C_monoms a 3).card + (QC_monoms a 3).card := by
    rw [← union_C_QC a 3, Finset.card_union_of_disjoint (disjoint_C_QC a 3)]
  have hLcard : (leadingIndices K3).card = (C_monoms a 3).card := by
    have := Finset.card_sdiff_of_subset hsub
    have hle := Finset.card_le_card hsub
    omega
  have hLeq : leadingIndices K3 = C_monoms a 3 :=
    (Finset.eq_of_subset_of_card_le hfull hLcard.le).symm
  have hKdisj : K3 ⊓ coordinateSpace (QC_monoms a 3) = ⊥ := by
    apply (leadingIndices_eq_empty_iff _).mp
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro u hu
    have hmem := leadingIndices_inf_subset K3 (coordinateSpace (QC_monoms a 3)) hu
    rw [Finset.mem_inter, hLeq, leadingIndices_coordinateSpace] at hmem
    exact Finset.disjoint_left.mp (disjoint_C_QC a 3) hmem.1 hmem.2
  let projC : HomogPoly (K := ℂ) n 3 →ₗ[ℂ] HomogPoly (K := ℂ) n 3 :=
    { toFun := fun p v => if v ∈ C_monoms a 3 then p v else 0
      map_add' := fun p q => by ext v; by_cases h : v ∈ C_monoms a 3 <;> simp [h]
      map_smul' := fun c p => by ext v; by_cases h : v ∈ C_monoms a 3 <;> simp [h] }
  let g : K3 →ₗ[ℂ] coordinateSpace (K := ℂ) (C_monoms a 3) :=
    (projC.domRestrict K3).codRestrict _ (fun p v hv => by simp [projC, hv])
  have hinj : Function.Injective g := by
    rw [injective_iff_map_eq_zero]
    rintro ⟨p, hpK⟩ hg
    apply Subtype.ext
    change p = 0
    have hpQC : p ∈ coordinateSpace (K := ℂ) (QC_monoms a 3) := by
      intro v hv
      by_cases hvC : v ∈ C_monoms a 3
      · have h0 : (if v ∈ C_monoms a 3 then p v else 0) = 0 := congrArg (fun x => x.val v) hg
        simpa [hvC] using h0
      · apply hKQ hpK v
        rw [← union_C_QC a 3, Finset.mem_union]
        tauto
    have hbot : p ∈ (⊥ : Submodule ℂ (HomogPoly (K := ℂ) n 3)) := hKdisj ▸ ⟨hpK, hpQC⟩
    exact hbot
  have hdim_eq : Module.finrank ℂ K3 =
      Module.finrank ℂ (coordinateSpace (K := ℂ) (C_monoms a 3)) := by
    rw [← leadingMonomials_card_eq_finrank K3, hLeq,
      ← leadingMonomials_card_eq_finrank, leadingIndices_coordinateSpace]
  have hsurj : Function.Surjective g :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank hdim_eq).mp hinj
  intro u hu
  let e : coordinateSpace (K := ℂ) (C_monoms a 3) := ⟨Pi.single u 1, fun v hv => by
    have huv : v ≠ u := fun h => hv (h ▸ hu)
    simp [huv]⟩
  obtain ⟨⟨f, hfK⟩, hgf⟩ := hsurj e
  refine ⟨f, hfK, ?_, ?_⟩
  · have h : (if u ∈ C_monoms a 3 then f u else 0) = e.val u :=
      congrArg (fun x => x.val u) hgf
    simpa [e, hu] using h
  · intro v hvu hvQC
    by_cases hvC : v ∈ C_monoms a 3
    · have h : (if v ∈ C_monoms a 3 then f v else 0) = e.val v :=
        congrArg (fun x => x.val v) hgf
      simpa [e, hvC, hvu] using h
    · apply hKQ hfK v
      rw [← union_C_QC a 3, Finset.mem_union]
      tauto

private theorem C3_wt_ge_five (a : Fin n) {u : OrderedExp n 3} (hu : u ∈ C_monoms a 3) :
    5 ≤ wt a u := by
  obtain ⟨i, hia, hi2⟩ := (Finset.mem_filter.mp hu).2
  have hsum : (u.1 a : ℕ) + (u.1 i : ℕ) ≤ 3 := by
    have h := Finset.add_le_sum (f := fun k : Fin n => (u.1 k : ℕ))
      (fun k _ => Nat.zero_le _) (Finset.mem_univ a) (Finset.mem_univ i) hia.symm
    simpa [u.2] using h
  unfold wt; omega

private theorem QC3_wt_le_four (a : Fin n) {u : OrderedExp n 3} (hu : u ∈ QC_monoms a 3) :
    wt a u ≤ 4 := by
  have hua := (Finset.mem_filter.mp hu).2.1
  unfold wt; omega

private theorem C3_mem_wtInit (a : Fin n)
    (K3 : Submodule ℂ (HomogPoly (K := ℂ) n 3)) (hKQ : K3 ≤ Q (K := ℂ) n 3)
    (hfull : ∀ u ∈ C_monoms a 3, u ∈ leadingIndices K3)
    (hM3 : (Q_monoms n 3 \ leadingIndices K3).card = n) :
    ∀ u ∈ C_monoms a 3, Pi.single u (1 : ℂ) ∈ wtInit a 3 K3 (wt a u) := by
  have hbas := exists_reduced_K3_basis a K3 hKQ hfull hM3
  intro u hu
  obtain ⟨f, hfK, hfu, hf0⟩ := hbas u hu
  have hwu : 5 ≤ wt a u := C3_wt_ge_five a hu
  refine ⟨f, ⟨hfK, ?_⟩, ?_⟩
  · intro v hv
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, not_le] at hv
    have hvu : v ≠ u := fun h => by subst h; omega
    have hvQC : v ∉ QC_monoms a 3 := fun h => by have := QC3_wt_le_four a h; omega
    exact hf0 v hvu hvQC
  · ext v
    simp only [wtProj, LinearMap.coe_mk, AddHom.coe_mk, Pi.single_apply]
    by_cases hvu : v = u
    · subst hvu; simp [hfu]
    · simp only [hvu, ite_false]
      split_ifs with hwv
      · have hvQC : v ∉ QC_monoms a 3 := fun h => by have := QC3_wt_le_four a h; omega
        exact hf0 v hvu hvQC
      · rfl

private theorem C_mem_wtInit_step (a : Fin n) {d : ℕ} (hd : 3 ≤ d)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n d))
    (V : Submodule ℂ (HomogPoly (K := ℂ) n (d + 1)))
    (hUV : ∀ j q, q ∈ U → mulCoordinate j q ∈ V)
    (hC : ∀ u ∈ C_monoms a d, Pi.single u (1 : ℂ) ∈ wtInit a d U (wt a u)) :
    ∀ v ∈ C_monoms a (d + 1), Pi.single v (1 : ℂ) ∈ wtInit a (d + 1) V (wt a v) := by
  intro v hv
  obtain ⟨j, u, hu, rfl⟩ := exists_C_preimage a hd hv
  have hmul := mulCoordinate_mem_wtInit a j d (wt a u) U V (hUV j) (hC u hu)
  rw [← wt_mulExponent a j u] at hmul
  have hsingle : mulCoordinate j (Pi.single u (1 : ℂ)) = Pi.single (mulExponent j u) (1 : ℂ) := by
    ext w
    simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk, Pi.single_apply]
    rw [Finset.sum_eq_single u]
    · simp [eq_comm]
    · intro x _ hxu; simp [hxu]
    · simp
  rwa [hsingle] at hmul

/-- Every `q ∈ Q_4` reduces modulo `S_1 K_3 ≤ K_4` to a remainder in `coordinateSpace (QC_monoms a 4)`. -/
private theorem reduce_Q4_mod_K4 (a : Fin n)
    (K3 : Submodule ℂ (HomogPoly (K := ℂ) n 3)) (hK3Q : K3 ≤ Q (K := ℂ) n 3)
    (K4 : Submodule ℂ (HomogPoly (K := ℂ) n 4))
    (hK34 : ∀ j q, q ∈ K3 → mulCoordinate j q ∈ K4)
    (hfull : ∀ u ∈ C_monoms a 3, u ∈ leadingIndices K3)
    (hM3 : (Q_monoms n 3 \ leadingIndices K3).card = n)
    (q : HomogPoly (K := ℂ) n 4) (hq : q ∈ Q (K := ℂ) n 4) :
    ∃ q' ∈ coordinateSpace (K := ℂ) (QC_monoms a 4), q - q' ∈ K4 := by
  have hbas := exists_reduced_K3_basis a K3 hK3Q hfull hM3
  have hsingle : ∀ (w : ℕ) (v : OrderedExp n 4), v ∈ Q_monoms n 4 → wt a v ≤ w →
      ∃ q' ∈ coordinateSpace (K := ℂ) (QC_monoms a 4), Pi.single v (1 : ℂ) - q' ∈ K4 := by
    intro w
    induction w using Nat.strong_induction_on with
    | ind w ih =>
      intro v hvQ hvw
      by_cases hvQC : v ∈ QC_monoms a 4
      · refine ⟨Pi.single v 1, ?_, by simp⟩
        intro x hx
        have hxv : x ≠ v := fun h => hx (h ▸ hvQC)
        simp [hxv]
      · have hvC : v ∈ C_monoms a 4 := by
          rw [← union_C_QC a 4, Finset.mem_union] at hvQ
          exact hvQ.resolve_right hvQC
        obtain ⟨j, u, huC, rfl⟩ := exists_C_preimage a (by decide : 3 ≤ 3) hvC
        obtain ⟨f, hfK, hfu, hf0⟩ := hbas u huC
        let t : HomogPoly (K := ℂ) n 3 := f - Pi.single u (1 : ℂ)
        have htail_supp : ∀ r : OrderedExp n 3, r ∉ QC_monoms a 3 → t r = 0 := by
          intro r hr
          change f r - (Pi.single u (1 : ℂ) : HomogPoly (K := ℂ) n 3) r = 0
          by_cases hru : r = u
          · subst hru; simp [hfu]
          · simp [hru, hf0 r hru hr]
        have hdecomp : Pi.single (mulExponent j u) (1 : ℂ) =
            mulCoordinate j f - ∑ r ∈ QC_monoms a 3, t r • Pi.single (mulExponent j r) (1 : ℂ) := by
          have ht : t = ∑ r ∈ QC_monoms a 3, t r • Pi.single r (1 : ℂ) := by
            ext x
            simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.single_apply]
            by_cases hx : x ∈ QC_monoms a 3
            · rw [Finset.sum_eq_single x]
              · simp
              · intro r _ hrx; simp [hrx.symm]
              · intro h; exact (h hx).elim
            · rw [htail_supp x hx]
              symm
              apply Finset.sum_eq_zero
              intro r hr
              have hxr : x ≠ r := fun h => hx (h ▸ hr)
              simp [hxr]
          have hmul_single (x : OrderedExp n 3) :
              mulCoordinate j (Pi.single x (1 : ℂ)) = Pi.single (mulExponent j x) (1 : ℂ) := by
            ext y
            simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk, Pi.single_apply]
            rw [Finset.sum_eq_single x]
            · simp [eq_comm]
            · intro z _ hzx; simp [hzx]
            · simp
          have h1 : mulCoordinate j t =
              ∑ r ∈ QC_monoms a 3, t r • Pi.single (mulExponent j r) (1 : ℂ) := by
            conv_lhs => rw [ht]
            rw [map_sum]
            apply Finset.sum_congr rfl
            intro r _
            rw [map_smul, hmul_single]
          have h2 : mulCoordinate j t = mulCoordinate j f - Pi.single (mulExponent j u) (1 : ℂ) := by
            simp only [t, map_sub, hmul_single]
          rw [← h1, h2]
          abel
        have hred : ∀ r ∈ QC_monoms a 3, ∃ qr ∈ coordinateSpace (K := ℂ) (QC_monoms a 4),
            Pi.single (mulExponent j r) (1 : ℂ) - qr ∈ K4 := by
          intro r hr
          have hrQ : mulExponent j r ∈ Q_monoms n 4 := by
            apply mulExponent_mem_Q j
            rw [← union_C_QC a 3, Finset.mem_union]
            exact Or.inr hr
          have hrw : wt a (mulExponent j r) < w := by
            have h1 := QC3_wt_le_four a hr
            have h2 := C3_wt_ge_five a huC
            rw [wt_mulExponent] at hvw ⊢
            omega
          exact ih (wt a (mulExponent j r)) hrw (mulExponent j r) hrQ le_rfl
        choose qr0 hqrQC0 hqrK0 using hred
        let qr (r : OrderedExp n 3) : HomogPoly (K := ℂ) n 4 :=
          if h : r ∈ QC_monoms a 3 then qr0 r h else 0
        have hqrQC (r : OrderedExp n 3) (hr : r ∈ QC_monoms a 3) :
            qr r ∈ coordinateSpace (K := ℂ) (QC_monoms a 4) := by
          simpa [qr, hr] using hqrQC0 r hr
        have hqrK (r : OrderedExp n 3) (hr : r ∈ QC_monoms a 3) :
            Pi.single (mulExponent j r) (1 : ℂ) - qr r ∈ K4 := by
          simpa [qr, hr] using hqrK0 r hr
        refine ⟨- ∑ r ∈ QC_monoms a 3, t r • qr r, ?_, ?_⟩
        · exact Submodule.neg_mem _ (Submodule.sum_mem _ fun r hr =>
            Submodule.smul_mem _ _ (hqrQC r hr))
        · have heq : Pi.single (mulExponent j u) (1 : ℂ) -
              (- ∑ r ∈ QC_monoms a 3, t r • qr r) =
              mulCoordinate j f -
                ∑ r ∈ QC_monoms a 3, t r • (Pi.single (mulExponent j r) (1 : ℂ) - qr r) := by
            rw [hdecomp]
            simp only [smul_sub, Finset.sum_sub_distrib]
            abel
          rw [heq]
          exact Submodule.sub_mem _ (hK34 j f hfK)
            (Submodule.sum_mem _ fun r hr => Submodule.smul_mem _ _ (hqrK r hr))
  have hqsum : q = ∑ v ∈ Q_monoms n 4, q v • Pi.single v (1 : ℂ) := by
    ext x
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.single_apply]
    by_cases hx : x ∈ Q_monoms n 4
    · rw [Finset.sum_eq_single x]
      · simp
      · intro v _ hvx; simp [hvx.symm]
      · intro h; exact (h hx).elim
    · rw [hq x hx]
      symm
      apply Finset.sum_eq_zero
      intro v hv
      have hxv : x ≠ v := fun h => hx (h ▸ hv)
      simp [hxv]
  have hall : ∀ v ∈ Q_monoms n 4, ∃ qv ∈ coordinateSpace (K := ℂ) (QC_monoms a 4),
      Pi.single v (1 : ℂ) - qv ∈ K4 := fun v hv => hsingle (wt a v) v hv le_rfl
  choose qv0 hqvQC0 hqvK0 using hall
  let qv (v : OrderedExp n 4) : HomogPoly (K := ℂ) n 4 :=
    if h : v ∈ Q_monoms n 4 then qv0 v h else 0
  have hqvQC (v : OrderedExp n 4) (hv : v ∈ Q_monoms n 4) :
      qv v ∈ coordinateSpace (K := ℂ) (QC_monoms a 4) := by
    simpa [qv, hv] using hqvQC0 v hv
  have hqvK (v : OrderedExp n 4) (hv : v ∈ Q_monoms n 4) :
      Pi.single v (1 : ℂ) - qv v ∈ K4 := by
    simpa [qv, hv] using hqvK0 v hv
  refine ⟨∑ v ∈ Q_monoms n 4, q v • qv v,
    Submodule.sum_mem _ fun v hv => Submodule.smul_mem _ _ (hqvQC v hv), ?_⟩
  have heq : q - ∑ v ∈ Q_monoms n 4, q v • qv v =
      ∑ v ∈ Q_monoms n 4, q v • (Pi.single v (1 : ℂ) - qv v) := by
    conv_lhs => arg 1; rw [hqsum]
    simp only [smul_sub, Finset.sum_sub_distrib]
  rw [heq]
  exact Submodule.sum_mem _ fun v hv => Submodule.smul_mem _ _ (hqvK v hv)

end CubicBasisAndReduction

section SquarefreeGenerationAndCatalecticant

variable {n : ℕ}

private def sfExp {d : ℕ} (S : Finset (Fin n)) (hc : S.card = d) : OrderedExp n d :=
  ⟨fun i => ⟨if i ∈ S then 1 else 0, by
    split_ifs with h
    · have := Finset.card_pos.mpr ⟨i, h⟩; omega
    · omega⟩, by simp [hc]⟩

private theorem sfExp_apply {d : ℕ} (S : Finset (Fin n)) (hc : S.card = d) (i : Fin n) :
    ((sfExp S hc).1 i : ℕ) = if i ∈ S then 1 else 0 := rfl

private theorem sfExp_squarefree {d : ℕ} (S : Finset (Fin n)) (hc : S.card = d) :
    isSquarefreeExp (sfExp S hc) := by
  intro i; rw [sfExp_apply]; split_ifs <;> omega

private theorem sfExp_support {d : ℕ} (S : Finset (Fin n)) (hc : S.card = d) :
    exponentSupport (sfExp S hc) = S := by
  ext i
  simp [exponentSupport, sfExp_apply]

private theorem mulCoordinate_sfExp_notMem {d : ℕ} (i : Fin n) (S : Finset (Fin n))
    (hc : S.card = d) (hi : i ∉ S) :
    squarefreeProjection n (d + 1) (mulCoordinate i (Pi.single (sfExp S hc) (1 : ℂ))) =
      Pi.single (sfExp (insert i S) (by rw [Finset.card_insert_of_notMem hi, hc])) 1 := by
  have heq : mulExponent i (sfExp S hc) =
      sfExp (insert i S) (by rw [Finset.card_insert_of_notMem hi, hc]) := by
    apply Subtype.ext; funext k; apply Fin.ext
    change (if k ∈ S then 1 else 0) + (if k = i then 1 else 0) =
      if k ∈ insert i S then 1 else 0
    by_cases hki : k = i
    · subst hki; simp [hi]
    · simp [hki]
  ext β
  simp only [squarefreeProjection, LinearMap.coe_mk, AddHom.coe_mk, mulCoordinate,
    Pi.single_apply]
  rw [Finset.sum_eq_single (sfExp S hc)]
  · rw [heq]
    by_cases hβ : β = sfExp (insert i S) (by rw [Finset.card_insert_of_notMem hi, hc])
    · subst hβ; simp [sfExp_squarefree]
    · simp [Ne.symm hβ, hβ]
  · intro u _ hu; simp [hu]
  · simp

private theorem mulCoordinate_sfExp_mem {d : ℕ} (i : Fin n) (S : Finset (Fin n))
    (hc : S.card = d) (hi : i ∈ S) :
    squarefreeProjection n (d + 1) (mulCoordinate i (Pi.single (sfExp S hc) (1 : ℂ))) = 0 := by
  ext β
  simp only [squarefreeProjection, LinearMap.coe_mk, AddHom.coe_mk, mulCoordinate,
    Pi.single_apply, Pi.zero_apply]
  split_ifs with hsf
  · rw [Finset.sum_eq_single (sfExp S hc)]
    · by_cases he : mulExponent i (sfExp S hc) = β
      · exfalso
        have h1 := hsf i
        rw [← he] at h1
        change (if i ∈ S then 1 else 0) + (if i = i then 1 else 0) ≤ 1 at h1
        simp [hi] at h1
      · simp [he]
    · intro u _ hu; simp [hu]
    · simp
  · rfl

private theorem apolarPair_single_sf {D d : ℕ} (hdD : d ≤ D) (S : Finset (Fin n))
    (hc : S.card = d) (β : OrderedExp n (D - d)) :
    apolarPair (Pi.single (sfExp S hc) (1 : ℂ)) (esymm (Fin n) ℂ D) β =
      if isSquarefreeExp β ∧ Disjoint S (exponentSupport β) then 1 else 0 := by
  unfold apolarPair
  rw [Finset.sum_eq_single (sfExp S hc)]
  · simp only [Pi.single_eq_same, one_mul]
    rw [contraction_entry (Nat.add_sub_of_le hdD)]
    congr 1
    apply propext
    constructor
    · intro h
      refine ⟨fun i => by have := h i; omega, ?_⟩
      rw [Finset.disjoint_left]
      intro i hiS hiB
      have h1 := h i
      simp only [sfExp_apply, hiS, ite_true] at h1
      simp only [exponentSupport, Finset.mem_filter, Finset.mem_univ, true_and] at hiB
      omega
    · rintro ⟨hβ, hdisj⟩ i
      rw [sfExp_apply]
      by_cases hiS : i ∈ S
      · simp only [hiS, ite_true]
        have hiB : i ∉ exponentSupport β := Finset.disjoint_left.mp hdisj hiS
        simp only [exponentSupport, Finset.mem_filter, Finset.mem_univ, true_and] at hiB
        have := hβ i
        omega
      · simp only [hiS, ite_false, zero_add]
        exact hβ i
  · intro u _ hu; simp [hu]
  · simp

/-- `A_1 E_4 = E_5` for all `n ≥ 6`: every adjacent difference of 5-subsets lies in `squarefreeImage I5`. -/
private theorem adjacent_diff_mem_squarefreeImage (I4 : Submodule ℂ (HomogPoly (K := ℂ) n 4))
    (I5 : Submodule ℂ (HomogPoly (K := ℂ) n 5))
    (hI45 : ∀ i p, p ∈ I4 → mulCoordinate i p ∈ I5)
    (hE4 : squarefreeImage I4 = squarefreeApolar n 5 4)
    (R : Finset (Fin n)) (hR : R.card = 4) (b c : Fin n)
    (hb : b ∉ R) (hc : c ∉ R) :
    Pi.single (sfExp (insert b R) (by rw [Finset.card_insert_of_notMem hb, hR])) (1 : ℂ) -
      Pi.single (sfExp (insert c R) (by rw [Finset.card_insert_of_notMem hc, hR])) (1 : ℂ) ∈
      squarefreeImage I5 := by
  by_cases hbc : b = c
  · subst hbc; simp
  obtain ⟨a, haR⟩ := Finset.card_pos.mp (show 0 < R.card by omega)
  obtain ⟨d, hdR'⟩ := Finset.card_pos.mp
    (show 0 < (R.erase a).card by rw [Finset.card_erase_of_mem haR, hR]; decide)
  obtain ⟨hda, hdR⟩ := Finset.mem_erase.mp hdR'
  let T := (R.erase a).erase d
  have hTcard : T.card = 2 := by
    rw [Finset.card_erase_of_mem hdR', Finset.card_erase_of_mem haR, hR]
  have haT : a ∉ T := fun h => (Finset.mem_erase.mp (Finset.mem_erase.mp h).2).1 rfl
  have hdT : d ∉ T := fun h => (Finset.mem_erase.mp h).1 rfl
  have hbT : b ∉ T := fun h => hb (Finset.erase_subset _ _ (Finset.erase_subset _ _ h))
  have hcT : c ∉ T := fun h => hc (Finset.erase_subset _ _ (Finset.erase_subset _ _ h))
  have hab : a ≠ b := fun h => hb (h ▸ haR)
  have hac : a ≠ c := fun h => hc (h ▸ haR)
  have hdb : d ≠ b := fun h => hb (h ▸ hdR)
  have hdc : d ≠ c := fun h => hc (h ▸ hdR)
  let S1 := insert a (insert b T)
  let S2 := insert a (insert c T)
  let S3 := insert d (insert b T)
  let S4 := insert d (insert c T)
  have hc1 : S1.card = 4 := by
    rw [Finset.card_insert_of_notMem (by simp [hab, haT]),
      Finset.card_insert_of_notMem hbT, hTcard]
  have hc2 : S2.card = 4 := by
    rw [Finset.card_insert_of_notMem (by simp [hac, haT]),
      Finset.card_insert_of_notMem hcT, hTcard]
  have hc3 : S3.card = 4 := by
    rw [Finset.card_insert_of_notMem (by simp [hdb, hdT]),
      Finset.card_insert_of_notMem hbT, hTcard]
  have hc4 : S4.card = 4 := by
    rw [Finset.card_insert_of_notMem (by simp [hdc, hdT]),
      Finset.card_insert_of_notMem hcT, hTcard]
  let f : HomogPoly (K := ℂ) n 4 :=
    Pi.single (sfExp S1 hc1) 1 - Pi.single (sfExp S2 hc2) 1 -
      Pi.single (sfExp S3 hc3) 1 + Pi.single (sfExp S4 hc4) 1
  have hfE4 : f ∈ squarefreeApolar n 5 4 := by
    constructor
    · intro α ⟨i, hi⟩
      have hne (S : Finset (Fin n)) (hSc : S.card = 4) : α ≠ sfExp S hSc := by
        intro h
        have := sfExp_squarefree S hSc i
        rw [← h] at this; omega
      simp [f, hne]
    · intro β
      have hap (p q : HomogPoly (K := ℂ) n 4) :
          apolarPair (p + q) (esymm (Fin n) ℂ 5) β =
            apolarPair p (esymm (Fin n) ℂ 5) β + apolarPair q (esymm (Fin n) ℂ 5) β := by
        simp [apolarPair, add_mul, Finset.sum_add_distrib]
      have hsub (p q : HomogPoly (K := ℂ) n 4) :
          apolarPair (p - q) (esymm (Fin n) ℂ 5) β =
            apolarPair p (esymm (Fin n) ℂ 5) β - apolarPair q (esymm (Fin n) ℂ 5) β := by
        simp [apolarPair, sub_mul, Finset.sum_sub_distrib]
      rw [hap, hsub, hsub,
        apolarPair_single_sf (by decide) S1 hc1 β,
        apolarPair_single_sf (by decide) S2 hc2 β,
        apolarPair_single_sf (by decide) S3 hc3 β,
        apolarPair_single_sf (by decide) S4 hc4 β]
      by_cases hβ : isSquarefreeExp β
      · have hcard1 : (exponentSupport β).card = 1 := by
          have hv (i : Fin n) : (β.1 i : ℕ) = if (β.1 i : ℕ) = 1 then 1 else 0 := by
            have := hβ i; split_ifs <;> omega
          have he := β.2
          have h1 : (∑ i : Fin n, (β.1 i : ℕ)) = ∑ i, if (β.1 i : ℕ) = 1 then 1 else 0 :=
            Finset.sum_congr rfl fun i _ => hv i
          rw [h1] at he
          simpa [exponentSupport, Finset.sum_boole] using he
        obtain ⟨j, hj⟩ := Finset.card_eq_one.mp hcard1
        simp only [hβ, true_and, hj, Finset.disjoint_singleton_right]
        simp only [S1, S2, S3, S4, Finset.mem_insert]
        by_cases hjT : j ∈ T <;> by_cases hja : j = a <;> by_cases hjd : j = d <;>
          by_cases hjb : j = b <;> by_cases hjc : j = c <;> simp_all
      · simp [hβ]
  rw [← hE4] at hfE4
  obtain ⟨v, hvI4, hvproj⟩ := hfE4
  have hmul : squarefreeProjection n 5 (mulCoordinate a f) ∈ squarefreeImage I5 := by
    rw [← hvproj, squarefreeProjection_mul]
    exact ⟨mulCoordinate a v, hI45 a v hvI4, rfl⟩
  have hcomp : squarefreeProjection n 5 (mulCoordinate a f) =
      -(Pi.single (sfExp (insert b R) (by rw [Finset.card_insert_of_notMem hb, hR])) (1 : ℂ) -
        Pi.single (sfExp (insert c R) (by rw [Finset.card_insert_of_notMem hc, hR])) (1 : ℂ)) := by
    simp only [f, map_add, map_sub]
    rw [mulCoordinate_sfExp_mem a S1 hc1 (by simp [S1]),
      mulCoordinate_sfExp_mem a S2 hc2 (by simp [S2]),
      mulCoordinate_sfExp_notMem a S3 hc3 (by simp [S3, hda.symm, hab, haT]),
      mulCoordinate_sfExp_notMem a S4 hc4 (by simp [S4, hda.symm, hac, haT])]
    have hS3 : insert a S3 = insert b R := by
      ext x; simp only [S3, T, Finset.mem_insert, Finset.mem_erase]
      constructor
      · rintro (rfl | rfl | rfl | ⟨_, _, hxR⟩)
        · exact Or.inr haR
        · exact Or.inr hdR
        · exact Or.inl rfl
        · exact Or.inr hxR
      · rintro (rfl | hxR)
        · exact Or.inr (Or.inr (Or.inl rfl))
        · by_cases hxa : x = a
          · exact Or.inl hxa
          · by_cases hxd : x = d
            · exact Or.inr (Or.inl hxd)
            · exact Or.inr (Or.inr (Or.inr ⟨hxd, hxa, hxR⟩))
    have hS4 : insert a S4 = insert c R := by
      ext x; simp only [S4, T, Finset.mem_insert, Finset.mem_erase]
      constructor
      · rintro (rfl | rfl | rfl | ⟨_, _, hxR⟩)
        · exact Or.inr haR
        · exact Or.inr hdR
        · exact Or.inl rfl
        · exact Or.inr hxR
      · rintro (rfl | hxR)
        · exact Or.inr (Or.inr (Or.inl rfl))
        · by_cases hxa : x = a
          · exact Or.inl hxa
          · by_cases hxd : x = d
            · exact Or.inr (Or.inl hxd)
            · exact Or.inr (Or.inr (Or.inr ⟨hxd, hxa, hxR⟩))
    have he3 : sfExp (insert a S3) (by rw [Finset.card_insert_of_notMem
        (by simp [S3, hda.symm, hab, haT]), hc3]) =
        sfExp (insert b R) (by rw [Finset.card_insert_of_notMem hb, hR]) := by
      apply Subtype.ext; funext k; apply Fin.ext; simp [sfExp_apply, hS3]
    have he4 : sfExp (insert a S4) (by rw [Finset.card_insert_of_notMem
        (by simp [S4, hda.symm, hac, haT]), hc4]) =
        sfExp (insert c R) (by rw [Finset.card_insert_of_notMem hc, hR]) := by
      apply Subtype.ext; funext k; apply Fin.ext; simp [sfExp_apply, hS4]
    rw [he3, he4]
    abel
  rw [hcomp] at hmul
  simpa using Submodule.neg_mem _ hmul

/-- Full generation `squarefreeImage I5 = squarefreeApolar n 5 5` for `n ≥ 6`. -/
private theorem squarefreeImage_five_eq_apolar (hn : 6 ≤ n)
    (I4 : Submodule ℂ (HomogPoly (K := ℂ) n 4))
    (I5 : Submodule ℂ (HomogPoly (K := ℂ) n 5))
    (hI45 : ∀ i p, p ∈ I4 → mulCoordinate i p ∈ I5)
    (hE4 : squarefreeImage I4 = squarefreeApolar n 5 4)
    (ha5 : ∀ p ∈ I5, ∀ β : OrderedExp n 0, apolarPair p (esymm (Fin n) ℂ 5) β = 0) :
    squarefreeImage I5 = squarefreeApolar n 5 5 := by
  apply le_antisymm (squarefreeImage_le_apolar I5 ha5)
  have hdiff : ∀ (k : ℕ) (S T : Finset (Fin n)) (hS : S.card = 5) (hT : T.card = 5),
      (S \ T).card = k →
      Pi.single (sfExp S hS) (1 : ℂ) - Pi.single (sfExp T hT) (1 : ℂ) ∈ squarefreeImage I5 := by
    intro k
    induction k with
    | zero =>
      intro S T hS hT h0
      have hsub : S ⊆ T := Finset.sdiff_eq_empty_iff_subset.mp (Finset.card_eq_zero.mp h0)
      have heq : S = T := Finset.eq_of_subset_of_card_le hsub (by omega)
      subst heq; simp
    | succ k ih =>
      intro S T hS hT hk
      obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < (S \ T).card by omega)
      obtain ⟨hxS, hxT⟩ := Finset.mem_sdiff.mp hx
      have hTS : (T \ S).card = k + 1 := by
        have h1 := Finset.card_sdiff_add_card_inter S T
        have h2 := Finset.card_sdiff_add_card_inter T S
        rw [Finset.inter_comm] at h2
        omega
      obtain ⟨y, hy⟩ := Finset.card_pos.mp (show 0 < (T \ S).card by omega)
      obtain ⟨hyT, hyS⟩ := Finset.mem_sdiff.mp hy
      let R := S.erase x
      have hR : R.card = 4 := by rw [Finset.card_erase_of_mem hxS, hS]
      have hxR : x ∉ R := Finset.notMem_erase x S
      have hyR : y ∉ R := fun h => hyS (Finset.erase_subset _ _ h)
      let S' := insert y R
      have hS' : S'.card = 5 := by rw [Finset.card_insert_of_notMem hyR, hR]
      have hstep := adjacent_diff_mem_squarefreeImage I4 I5 hI45 hE4 R hR x y hxR hyR
      have hSR : insert x R = S := Finset.insert_erase hxS
      have hstep' : Pi.single (sfExp S hS) (1 : ℂ) - Pi.single (sfExp S' hS') (1 : ℂ) ∈
          squarefreeImage I5 := by
        convert hstep using 2
        apply congrArg (fun u => Pi.single u (1 : ℂ))
        apply Subtype.ext; funext i; apply Fin.ext; simp [sfExp_apply, hSR]
      have hdiff' : S' \ T = (S \ T).erase x := by
        ext z
        simp only [S', R, Finset.mem_sdiff, Finset.mem_insert, Finset.mem_erase]
        constructor
        · rintro ⟨rfl | ⟨hzx, hzS⟩, hzT⟩
          · exact (hzT hyT).elim
          · exact ⟨hzx, hzS, hzT⟩
        · rintro ⟨hzx, hzS, hzT⟩
          exact ⟨Or.inr ⟨hzx, hzS⟩, hzT⟩
      have hcard' : (S' \ T).card = k := by
        rw [hdiff', Finset.card_erase_of_mem hx, hk]; omega
      have hrest := ih S' T hS' hT hcard'
      have hadd := Submodule.add_mem _ hstep' hrest
      simpa [sub_add_sub_cancel] using hadd
  obtain ⟨S0, _, hS0⟩ := Finset.exists_subset_card_eq
    (show 5 ≤ (Finset.univ : Finset (Fin n)).card by simp; omega)
  intro p hp
  let β0 : OrderedExp n 0 := ⟨fun _ => ⟨0, by omega⟩, by simp⟩
  have hsum0 : (∑ S : KSub n 5, p (sfExp S.1 S.2)) = 0 := by
    classical
    have hap := hp.2 β0
    unfold apolarPair at hap
    let g : OrderedExp n 5 → ℂ := fun α => p α *
      ((∏ i, (((α.1 i : ℕ) + ((β0).1 i : ℕ)).factorial : ℂ)) *
        (esymm (Fin n) ℂ 5).coeff (expDegToFinsupp α + expDegToFinsupp β0))
    have hsplit : (∑ α ∈ Finset.univ.filter (fun α : OrderedExp n 5 => isSquarefreeExp α), g α) +
        (∑ α ∈ Finset.univ.filter (fun α : OrderedExp n 5 => ¬ isSquarefreeExp α), g α) =
        ∑ α : OrderedExp n 5, g α :=
      Finset.sum_filter_add_sum_filter_not Finset.univ (fun α : OrderedExp n 5 => isSquarefreeExp α) g
    have hzero_ns : (∑ α ∈ Finset.univ.filter (fun α : OrderedExp n 5 => ¬ isSquarefreeExp α),
        g α) = 0 := by
      apply Finset.sum_eq_zero
      intro α hα
      have hns := (Finset.mem_filter.mp hα).2
      have hp0 : p α = 0 := hp.1 α (by simpa [isSquarefreeExp, not_forall, not_le] using hns)
      simp [g, hp0]
    rw [hzero_ns, add_zero] at hsplit
    have hbij : (∑ S : KSub n 5, p (sfExp S.1 S.2)) =
        ∑ α ∈ Finset.univ.filter (fun α : OrderedExp n 5 => isSquarefreeExp α), g α := by
      apply Finset.sum_bij (fun S _ => sfExp S.1 S.2)
      · intro S _
        exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, sfExp_squarefree S.1 S.2⟩
      · intro S1 _ S2 _ he
        apply Subtype.ext
        have := congrArg exponentSupport he
        simpa [sfExp_support] using this
      · intro α hα
        have hsf := (Finset.mem_filter.mp hα).2
        let S : KSub n 5 := squarefreeExpEquivKSub (by decide) ⟨α, hsf⟩
        refine ⟨S, Finset.mem_univ _, ?_⟩
        have h1 : sf (by decide) S.1 S.2 = α :=
          congrArg Subtype.val ((squarefreeExpEquivKSub (by decide)).symm_apply_apply ⟨α, hsf⟩)
        rw [← h1]
        apply Subtype.ext; funext i; apply Fin.ext; simp [sf_val, sfExp_apply]
      · intro S _
        dsimp only [g]
        have hcontr := contraction_entry (n := n) (D := 5) (d := 5) (q := 0) (by decide)
          (sfExp S.1 S.2) β0
        rw [hcontr]
        have hle1 : ∀ i, ((sfExp S.1 S.2).1 i : ℕ) + (β0.1 i : ℕ) ≤ 1 := fun i => by
          have := sfExp_squarefree S.1 S.2 i
          change ((sfExp S.1 S.2).1 i : ℕ) + 0 ≤ 1
          omega
        rw [ite_eq_left hle1, mul_one]
    rw [hbij, hsplit]
    exact hap
  have hp_eq : p = ∑ S : KSub n 5, p (sfExp S.1 S.2) •
      (Pi.single (sfExp S.1 S.2) (1 : ℂ) - Pi.single (sfExp S0 hS0) (1 : ℂ)) := by
    ext α
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.sub_apply, Pi.single_apply,
      mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hsum0, zero_mul, sub_zero]
    by_cases hsf : isSquarefreeExp α
    · let S : KSub n 5 := squarefreeExpEquivKSub (by decide) ⟨α, hsf⟩
      have hαS : sfExp S.1 S.2 = α := by
        have h1 : sf (by decide) S.1 S.2 = α :=
          congrArg Subtype.val ((squarefreeExpEquivKSub (by decide)).symm_apply_apply ⟨α, hsf⟩)
        rw [← h1]
        apply Subtype.ext; funext i; apply Fin.ext; simp [sf_val, sfExp_apply]
      rw [Finset.sum_eq_single S]
      · simp [hαS]
      · intro T _ hTS
        have hne : α ≠ sfExp T.1 T.2 := by
          intro h
          apply hTS
          apply Subtype.ext
          have := congrArg exponentSupport (hαS.trans h)
          simpa [sfExp_support] using this.symm
        simp [hne]
      · simp
    · rw [hp.1 α (by simpa [isSquarefreeExp, not_forall, not_le] using hsf)]
      symm
      apply Finset.sum_eq_zero
      intro T _
      have hne : α ≠ sfExp T.1 T.2 := fun h => hsf (h ▸ sfExp_squarefree T.1 T.2)
      simp [hne]
  rw [hp_eq]
  exact Submodule.sum_mem _ fun S _ => Submodule.smul_mem _ _ (hdiff _ S.1 S0 S.2 hS0 rfl)

/-- Surjectivity of the cubic transverse catalecticant map `D_3 → ℂ^{n-1}` for `n ≥ 6`. -/
private theorem transverse_cubic_catalecticant_finrank_ker (hn : 6 ≤ n) (a : Fin n) :
    let T3 := {S : Finset (Fin n) // S ∈ (Finset.univ.erase a).powersetCard 3}
    let Wmap : (T3 → ℂ) →ₗ[ℂ] ({j : Fin n // j ≠ a} → ℂ) :=
      { toFun := fun h j => ∑ S : T3, if j.val ∉ S.val then h S else 0
        map_add' := fun h1 h2 => by ext j; simp [← Finset.sum_add_distrib]; apply Finset.sum_congr rfl; intro S _; split_ifs <;> simp
        map_smul' := fun c h => by ext j; simp [Finset.mul_sum, mul_ite] }
    Module.finrank ℂ (LinearMap.ker Wmap) + (n - 1) = Nat.choose (n - 1) 3 := by
  intro T3 Wmap
  have hsurj : Function.Surjective Wmap := by
    intro y
    suffices hbasis : ∀ j0 : {j : Fin n // j ≠ a},
        ∃ h : T3 → ℂ, Wmap h = Pi.single j0 1 by
      choose h hj using hbasis
      refine ⟨∑ j0, y j0 • h j0, ?_⟩
      rw [map_sum]
      ext j
      simp only [map_smul, hj, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.single_apply]
      rw [Finset.sum_eq_single j]
      · simp
      · intro k _ hkj; simp [hkj.symm]
      · simp
    intro j0
    let c0 : ℂ := (Nat.choose (n - 3) 2 : ℂ)
    let c1 : ℂ := -(Nat.choose (n - 3) 3 : ℂ)
    let h0 : T3 → ℂ := fun S => if j0.val ∈ S.val then c1 else c0
    have hdiag : Wmap h0 j0 = (Nat.choose (n - 2) 3 : ℂ) * c0 := by
      have hcard : (Finset.univ.filter fun S : T3 => j0.val ∉ S.val).card =
          Nat.choose (n - 2) 3 := by
        have heq : (Finset.univ.filter fun S : T3 => j0.val ∉ S.val).card =
            (((Finset.univ.erase a).erase j0.val).powersetCard 3).card := by
          apply Finset.card_bij (fun S _ => S.val)
          · intro S hS
            have hnot : j0.val ∉ S.val := (Finset.mem_filter.mp hS).2
            obtain ⟨hsub, hc⟩ := Finset.mem_powersetCard.mp S.property
            exact Finset.mem_powersetCard.mpr ⟨fun x hx =>
              Finset.mem_erase.mpr ⟨fun h => hnot (h ▸ hx), hsub hx⟩, hc⟩
          · intro S1 _ S2 _ h; exact Subtype.ext h
          · intro U hU
            obtain ⟨hsub, hc⟩ := Finset.mem_powersetCard.mp hU
            have hmem : U ∈ (Finset.univ.erase a).powersetCard 3 :=
              Finset.mem_powersetCard.mpr ⟨hsub.trans (Finset.erase_subset _ _), hc⟩
            refine ⟨⟨U, hmem⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun h =>
              (Finset.mem_erase.mp (hsub h)).1 rfl⟩, rfl⟩
        rw [heq, Finset.card_powersetCard,
          Finset.card_erase_of_mem (Finset.mem_erase.mpr ⟨j0.property, Finset.mem_univ _⟩),
          Finset.card_erase_of_mem (Finset.mem_univ a), Finset.card_univ, Fintype.card_fin]
        congr 1
      have h1 : Wmap h0 j0 =
          ∑ S ∈ Finset.univ.filter (fun S : T3 => j0.val ∉ S.val), c0 := by
        dsimp only [Wmap, LinearMap.coe_mk, AddHom.coe_mk]
        rw [Finset.sum_filter]
        apply Finset.sum_congr (by ext S; simp)
        intro S _
        split_ifs with h <;> simp [h0, h]
      rw [h1, Finset.sum_const, nsmul_eq_mul, hcard]
    have hoff (j : {j : Fin n // j ≠ a}) (hj : j ≠ j0) : Wmap h0 j = 0 := by
      have hjne : j.val ≠ j0.val := fun h => hj (Subtype.ext h)
      have hc1 : (Finset.univ.filter fun S : T3 => j.val ∉ S.val ∧ j0.val ∈ S.val).card =
          Nat.choose (n - 3) 2 := by
        have heq : (Finset.univ.filter fun S : T3 => j.val ∉ S.val ∧ j0.val ∈ S.val).card =
            ((((Finset.univ.erase a).erase j.val).erase j0.val).powersetCard 2).card := by
          apply Finset.card_bij (fun S _ => S.val.erase j0.val)
          · intro S hS
            obtain ⟨hjnot, hj0in⟩ := (Finset.mem_filter.mp hS).2
            obtain ⟨hsub, hc⟩ := Finset.mem_powersetCard.mp S.property
            refine Finset.mem_powersetCard.mpr ⟨fun x hx => ?_, ?_⟩
            · obtain ⟨hxj0, hxS⟩ := Finset.mem_erase.mp hx
              exact Finset.mem_erase.mpr ⟨hxj0, Finset.mem_erase.mpr
                ⟨fun h => hjnot (h ▸ hxS), hsub hxS⟩⟩
            · rw [Finset.card_erase_of_mem hj0in, hc]
          · intro S1 hS1 S2 hS2 he
            have h1 := (Finset.mem_filter.mp hS1).2.2
            have h2 := (Finset.mem_filter.mp hS2).2.2
            exact Subtype.ext (by rw [← Finset.insert_erase h1, ← Finset.insert_erase h2, he])
          · intro U hU
            obtain ⟨hsub, hc⟩ := Finset.mem_powersetCard.mp hU
            have hj0U : j0.val ∉ U := fun h => (Finset.mem_erase.mp (hsub h)).1 rfl
            have hjU : j.val ∉ U := fun h =>
              (Finset.mem_erase.mp (Finset.mem_erase.mp (hsub h)).2).1 rfl
            have hmem : insert j0.val U ∈ (Finset.univ.erase a).powersetCard 3 := by
              refine Finset.mem_powersetCard.mpr ⟨?_, by rw [Finset.card_insert_of_notMem hj0U, hc]⟩
              intro x hx
              rcases Finset.mem_insert.mp hx with rfl | hxU
              · exact Finset.mem_erase.mpr ⟨j0.property, Finset.mem_univ _⟩
              · exact Finset.erase_subset _ _ (Finset.erase_subset _ _ (hsub hxU))
            refine ⟨⟨insert j0.val U, hmem⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _,
              by simp [hjne, hjU], by simp⟩, Finset.erase_insert hj0U⟩
        rw [heq, Finset.card_powersetCard,
          Finset.card_erase_of_mem (Finset.mem_erase.mpr ⟨hjne.symm,
            Finset.mem_erase.mpr ⟨j0.property, Finset.mem_univ _⟩⟩),
          Finset.card_erase_of_mem (Finset.mem_erase.mpr ⟨j.property, Finset.mem_univ _⟩),
          Finset.card_erase_of_mem (Finset.mem_univ a), Finset.card_univ, Fintype.card_fin]
        congr 1
      have hc0 : (Finset.univ.filter fun S : T3 => j.val ∉ S.val ∧ j0.val ∉ S.val).card =
          Nat.choose (n - 3) 3 := by
        have heq : (Finset.univ.filter fun S : T3 => j.val ∉ S.val ∧ j0.val ∉ S.val).card =
            ((((Finset.univ.erase a).erase j.val).erase j0.val).powersetCard 3).card := by
          apply Finset.card_bij (fun S _ => S.val)
          · intro S hS
            obtain ⟨hjnot, hj0not⟩ := (Finset.mem_filter.mp hS).2
            obtain ⟨hsub, hc⟩ := Finset.mem_powersetCard.mp S.property
            exact Finset.mem_powersetCard.mpr ⟨fun x hx =>
              Finset.mem_erase.mpr ⟨fun h => hj0not (h ▸ hx),
                Finset.mem_erase.mpr ⟨fun h => hjnot (h ▸ hx), hsub hx⟩⟩, hc⟩
          · intro S1 _ S2 _ h; exact Subtype.ext h
          · intro U hU
            obtain ⟨hsub, hc⟩ := Finset.mem_powersetCard.mp hU
            have hmem : U ∈ (Finset.univ.erase a).powersetCard 3 :=
              Finset.mem_powersetCard.mpr ⟨hsub.trans ((Finset.erase_subset _ _).trans
                (Finset.erase_subset _ _)), hc⟩
            refine ⟨⟨U, hmem⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _,
              fun h => (Finset.mem_erase.mp (Finset.mem_erase.mp (hsub h)).2).1 rfl,
              fun h => (Finset.mem_erase.mp (hsub h)).1 rfl⟩, rfl⟩
        rw [heq, Finset.card_powersetCard,
          Finset.card_erase_of_mem (Finset.mem_erase.mpr ⟨hjne.symm,
            Finset.mem_erase.mpr ⟨j0.property, Finset.mem_univ _⟩⟩),
          Finset.card_erase_of_mem (Finset.mem_erase.mpr ⟨j.property, Finset.mem_univ _⟩),
          Finset.card_erase_of_mem (Finset.mem_univ a), Finset.card_univ, Fintype.card_fin]
        congr 1
      have hsplit : Wmap h0 j =
          (∑ S ∈ Finset.univ.filter (fun S : T3 => j.val ∉ S.val ∧ j0.val ∈ S.val), c1) +
          (∑ S ∈ Finset.univ.filter (fun S : T3 => j.val ∉ S.val ∧ j0.val ∉ S.val), c0) := by
        dsimp only [Wmap, LinearMap.coe_mk, AddHom.coe_mk]
        rw [Finset.sum_filter, Finset.sum_filter, ← Finset.sum_add_distrib]
        apply Finset.sum_congr (by ext S; simp)
        intro S _
        by_cases h1 : j.val ∉ S.val <;> by_cases h2 : j0.val ∈ S.val <;> simp [h0, h1, h2]
      rw [hsplit, Finset.sum_const, Finset.sum_const, nsmul_eq_mul, nsmul_eq_mul, hc1, hc0]
      simp [c0, c1, mul_comm]
    have hnz : (Nat.choose (n - 2) 3 : ℂ) * c0 ≠ 0 := by
      dsimp only [c0]
      apply mul_ne_zero
      · exact Nat.cast_ne_zero.mpr (Nat.ne_of_gt (Nat.choose_pos (by omega)))
      · exact Nat.cast_ne_zero.mpr (Nat.ne_of_gt (Nat.choose_pos (by omega)))
    refine ⟨((Nat.choose (n - 2) 3 : ℂ) * c0)⁻¹ • h0, ?_⟩
    rw [map_smul]
    ext j
    simp only [Pi.smul_apply, smul_eq_mul, Pi.single_apply]
    by_cases hj : j = j0
    · subst hj; rw [hdiag, inv_mul_cancel₀ hnz]; simp
    · rw [hoff j hj, mul_zero, ite_eq_right (fun h => (hj h).elim)]
  have hrk := Wmap.finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr hsurj, finrank_top] at hrk
  have hcod : Module.finrank ℂ ({j : Fin n // j ≠ a} → ℂ) = n - 1 := by
    rw [Module.finrank_pi, Fintype.card_subtype]
    have he : (Finset.univ.filter fun j : Fin n => j ≠ a) = Finset.univ.erase a := by
      ext j; simp
    rw [he, Finset.card_erase_of_mem (Finset.mem_univ a), Finset.card_univ, Fintype.card_fin]
  have hdom : Module.finrank ℂ (T3 → ℂ) = Nat.choose (n - 1) 3 := by
    rw [Module.finrank_pi, Fintype.card_coe, Finset.card_powersetCard,
      Finset.card_erase_of_mem (Finset.mem_univ a), Finset.card_univ, Fintype.card_fin]
  rw [hcod, hdom] at hrk
  omega

/-- Elementary injectivity of the squarefree quadratic catalecticant of `σ_{4, n-1}` (`n ≥ 5`). -/
private theorem quadratic_catalecticant_injective (hn : 5 ≤ n) (a : Fin n)
    (gP : Finset (Fin n) → ℂ)
    (hzero : ∀ i j : Fin n, i ≠ a → j ≠ a → i ≠ j →
      (∑ P ∈ (Finset.univ.erase a).powersetCard 2, if i ∉ P ∧ j ∉ P then gP P else 0) = 0) :
    ∀ P ∈ (Finset.univ.erase a).powersetCard 2, gP P = 0 := by
  let U := Finset.univ.erase a
  let P2 := U.powersetCard 2
  have hUcard : U.card = n - 1 := by
    rw [Finset.card_erase_of_mem (Finset.mem_univ a), Finset.card_univ, Fintype.card_fin]
  let T : ℂ := ∑ P ∈ P2, gP P
  let s (x : Fin n) : ℂ := ∑ P ∈ P2.filter (x ∈ ·), gP P
  have hsum_s : (∑ x ∈ U, s x) = 2 * T := by
    simp only [s, Finset.sum_filter]
    rw [Finset.sum_comm]
    have hinner (P : Finset (Fin n)) (hP : P ∈ P2) :
        (∑ x ∈ U, if x ∈ P then gP P else 0) = 2 * gP P := by
      rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
      have hsub := (Finset.mem_powersetCard.mp hP).1
      have hc := (Finset.mem_powersetCard.mp hP).2
      have heq : U.filter (· ∈ P) = P := by
        ext x; simp only [Finset.mem_filter]; exact ⟨fun h => h.2, fun h => ⟨hsub h, h⟩⟩
      rw [heq, hc]; norm_num
    rw [Finset.sum_congr rfl hinner, ← Finset.mul_sum]
  have hpair_eq (i j : Fin n) (hi : i ∈ U) (hj : j ∈ U) (hij : i ≠ j) :
      gP {i, j} = s i + s j - T := by
    have h1 : T = (∑ P ∈ P2.filter (fun P => i ∈ P ∨ j ∈ P), gP P) +
        (∑ P ∈ P2.filter (fun P => i ∉ P ∧ j ∉ P), gP P) := by
      dsimp only [T]
      rw [Finset.sum_filter, Finset.sum_filter, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro P _
      by_cases hiP : i ∈ P <;> by_cases hjP : j ∈ P <;> simp [hiP, hjP]
    have h2 : (∑ P ∈ P2.filter (fun P => i ∉ P ∧ j ∉ P), gP P) = 0 := by
      rw [Finset.sum_filter]
      exact hzero i j (Finset.mem_erase.mp hi).1 (Finset.mem_erase.mp hj).1 hij
    rw [h2, add_zero] at h1
    have hunion : P2.filter (fun P => i ∈ P ∨ j ∈ P) =
        P2.filter (i ∈ ·) ∪ P2.filter (j ∈ ·) := by ext P; simp [and_or_left]
    have hinter : P2.filter (i ∈ ·) ∩ P2.filter (j ∈ ·) = {{i, j}} := by
      ext P
      simp only [Finset.mem_inter, Finset.mem_filter, Finset.mem_singleton, P2,
        Finset.mem_powersetCard]
      constructor
      · rintro ⟨⟨⟨_, hPc⟩, hiP⟩, ⟨_, hjP⟩⟩
        exact (Finset.eq_of_subset_of_card_le
          (Finset.insert_subset hiP (Finset.singleton_subset_iff.mpr hjP))
          (by rw [hPc, Finset.card_pair hij])).symm
      · rintro rfl
        refine ⟨⟨⟨?_, Finset.card_pair hij⟩, by simp⟩, ⟨⟨?_, Finset.card_pair hij⟩, by simp⟩⟩ <;>
          exact Finset.insert_subset hi (Finset.singleton_subset_iff.mpr hj)
    have hinc := Finset.sum_union_inter (s₁ := P2.filter (i ∈ ·)) (s₂ := P2.filter (j ∈ ·))
      (f := gP)
    rw [← hunion, hinter, Finset.sum_singleton, ← h1] at hinc
    dsimp only [s] at *
    linear_combination hinc
  have hs_eq (i : Fin n) (hi : i ∈ U) : s i = T := by
    have hsum_ij : (∑ j ∈ U.erase i, gP {i, j}) = s i := by
      apply Finset.sum_bij (fun j _ => ({i, j} : Finset (Fin n)))
      · intro j hj
        obtain ⟨hji, hjU⟩ := Finset.mem_erase.mp hj
        exact Finset.mem_filter.mpr ⟨Finset.mem_powersetCard.mpr
          ⟨Finset.insert_subset hi (Finset.singleton_subset_iff.mpr hjU),
            Finset.card_pair hji.symm⟩, by simp⟩
      · intro j1 hj1 j2 hj2 heq
        have h1 := (Finset.mem_erase.mp hj1).1
        have h2 := (Finset.mem_erase.mp hj2).1
        have hm : j1 ∈ ({i, j2} : Finset (Fin n)) := by rw [← heq]; simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at hm
        exact hm.resolve_left h1
      · intro P hP
        obtain ⟨hPP2, hiP⟩ := Finset.mem_filter.mp hP
        obtain ⟨hPU, hPc⟩ := Finset.mem_powersetCard.mp hPP2
        obtain ⟨j, hj⟩ := Finset.card_eq_one.mp (show (P.erase i).card = 1 by
          rw [Finset.card_erase_of_mem hiP, hPc])
        have hjP : j ∈ P.erase i := by rw [hj]; simp
        obtain ⟨hji, hjP'⟩ := Finset.mem_erase.mp hjP
        refine ⟨j, Finset.mem_erase.mpr ⟨hji, hPU hjP'⟩, ?_⟩
        rw [← Finset.insert_erase hiP, hj]
      · intro _ _; rfl
    have hsum_rhs : (∑ j ∈ U.erase i, gP {i, j}) =
        ((U.erase i).card : ℂ) * s i + (2 * T - s i) - ((U.erase i).card : ℂ) * T := by
      have heq : (∑ j ∈ U.erase i, gP {i, j}) = ∑ j ∈ U.erase i, (s i + s j - T) := by
        apply Finset.sum_congr rfl
        intro j hj
        obtain ⟨hji, hjU⟩ := Finset.mem_erase.mp hj
        exact hpair_eq i j hi hjU hji.symm
      rw [heq]
      simp only [Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul]
      have hsr : (∑ j ∈ U.erase i, s j) = 2 * T - s i := by
        have h := Finset.add_sum_erase U s hi
        rw [hsum_s] at h
        linear_combination h
      rw [hsr]
    rw [hsum_ij] at hsum_rhs
    have hcard : (U.erase i).card = n - 2 := by
      rw [Finset.card_erase_of_mem hi, hUcard]; omega
    rw [hcard] at hsum_rhs
    have hmul : (((n - 2 : ℕ) : ℂ) - 2) * (s i - T) = 0 := by linear_combination -hsum_rhs
    have hnz : (((n - 2 : ℕ) : ℂ) - 2) ≠ 0 := by
      have : (2 : ℂ) = ((2 : ℕ) : ℂ) := by norm_num
      rw [this, sub_ne_zero]
      exact Nat.cast_injective.ne (by omega)
    exact sub_eq_zero.mp ((mul_eq_zero.mp hmul).resolve_left hnz)
  have hT0 : T = 0 := by
    have h1 : (∑ x ∈ U, s x) = (U.card : ℂ) * T := by
      rw [Finset.sum_congr rfl fun x hx => hs_eq x hx, Finset.sum_const, nsmul_eq_mul]
    rw [hsum_s, hUcard] at h1
    have hmul : (((n - 1 : ℕ) : ℂ) - 2) * T = 0 := by linear_combination -h1
    have hnz : (((n - 1 : ℕ) : ℂ) - 2) ≠ 0 := by
      have : (2 : ℂ) = ((2 : ℕ) : ℂ) := by norm_num
      rw [this, sub_ne_zero]
      exact Nat.cast_injective.ne (by omega)
    exact (mul_eq_zero.mp hmul).resolve_left hnz
  intro P hP
  obtain ⟨hPU, hPc⟩ := Finset.mem_powersetCard.mp hP
  obtain ⟨i, j, hij, rfl⟩ := Finset.card_eq_two.mp hPc
  have hiU : i ∈ U := hPU (by simp)
  have hjU : j ∈ U := hPU (by simp)
  rw [hpair_eq i j hiU hjU hij, hs_eq i hiU, hs_eq j hjU, hT0]
  ring

end SquarefreeGenerationAndCatalecticant

section MainObstruction

private theorem card_orderedExp_two_ge (n : ℕ) :
    Nat.choose n 2 + n ≤ Fintype.card (OrderedExp n 2) := by
  classical
  let s1 : Finset (OrderedExp n 2) := Finset.univ.filter fun α => isSquarefreeExp α
  let s2 : Finset (OrderedExp n 2) := Finset.univ.filter fun α => ¬ isSquarefreeExp α
  have hdisj : Disjoint s1 s2 := Finset.disjoint_filter.mpr fun _ _ h hn => hn h
  have hunion : s1 ∪ s2 = Finset.univ :=
    Finset.filter_union_filter_not_eq (fun α : OrderedExp n 2 => isSquarefreeExp α) Finset.univ
  have hsum : s1.card + s2.card = Fintype.card (OrderedExp n 2) := by
    rw [← Finset.card_union_of_disjoint hdisj, hunion, Finset.card_univ]
  have hsf : s1.card = Nat.choose n 2 := by
    rw [← card_kSub n 2]
    symm
    apply Finset.card_bij (fun S _ => sfExp S.1 S.2)
    · intro S _; exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, sfExp_squarefree S.1 S.2⟩
    · intro S1 _ S2 _ he
      apply Subtype.ext
      have := congrArg exponentSupport he
      simpa [sfExp_support] using this
    · intro α hα
      have hsf := (Finset.mem_filter.mp hα).2
      let S : KSub n 2 := squarefreeExpEquivKSub (by decide) ⟨α, hsf⟩
      refine ⟨S, Finset.mem_univ _, ?_⟩
      have h1 : sf (by decide) S.1 S.2 = α :=
        congrArg Subtype.val ((squarefreeExpEquivKSub (by decide)).symm_apply_apply ⟨α, hsf⟩)
      rw [← h1]
      apply Subtype.ext; funext i; apply Fin.ext; simp [sf_val, sfExp_apply]
  let sq : Fin n → OrderedExp n 2 := fun i =>
    ⟨fun j => ⟨if j = i then 2 else 0, by split_ifs <;> omega⟩, by simp⟩
  have hsq_inj : Function.Injective sq := by
    intro i j hij
    have h := congrArg (fun x : OrderedExp n 2 => (x.1 i : ℕ)) hij
    simp only [sq, ite_true] at h
    by_contra hne
    simp [hne] at h
  have hsq_sub : Finset.univ.image sq ⊆ s2 := by
    intro α hα
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hα
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun h => by have := h i; simp [sq] at this⟩
  have hns : n ≤ s2.card := by
    have h := Finset.card_le_card hsq_sub
    rwa [Finset.card_image_of_injective _ hsq_inj, Finset.card_univ, Fintype.card_fin] at h
  omega

/-- W24 §§2–3 nonmonomial full-row obstruction: no border-apolar ideal for `σ_{5, n}` (`n ≥ 6`)
at rank `Nat.choose n 2 + n` can have `M_3 = n` with a full surviving cubic row `y_a^2 S_1`
and `M_4 = Nat.choose n 2`. -/
public theorem false_of_full_row_quintic_endpoint {n : ℕ} (hn : 6 ≤ n)
    (I : (m : Fin 6) → Submodule ℂ (HomogPoly (K := ℂ) n m.val))
    (hI : IsGradedIdeal I)
    (hdim : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) =
      min (Nat.choose n 2 + n) (Fintype.card (OrderedExp n m.val)))
    (ha : ∀ m (_hm : m.val ≤ 5) p, p ∈ I m →
      ∀ β : OrderedExp n (5 - m.val), apolarPair p (esymm (Fin n) ℂ 5) β = 0)
    (a : Fin n)
    (hfull : ∀ u : OrderedExp n 3, (∃ i, i ≠ a ∧ 2 ≤ (u.1 i : ℕ)) →
      u ∈ leadingIndices (I ⟨3, by decide⟩ ⊓ Q (K := ℂ) n 3))
    (hM3 : (Q_monoms n 3 \ leadingIndices (I ⟨3, by decide⟩ ⊓ Q (K := ℂ) n 3)).card = n)
    (hM4 : (Q_monoms n 4 \ leadingIndices (I ⟨4, by decide⟩ ⊓ Q (K := ℂ) n 4)).card =
      Nat.choose n 2) :
    False := by
  let K3 := I ⟨3, by decide⟩ ⊓ Q (K := ℂ) n 3
  let K4 := I ⟨4, by decide⟩ ⊓ Q (K := ℂ) n 4
  let K5 := I ⟨5, by decide⟩ ⊓ Q (K := ℂ) n 5
  have hfull' : ∀ u ∈ C_monoms a 3, u ∈ leadingIndices K3 := fun u hu =>
    hfull u (Finset.mem_filter.mp hu).2
  have hK34 : ∀ j q, q ∈ K3 → mulCoordinate j q ∈ K4 := fun j q hq =>
    ⟨hI ⟨3, by decide⟩ (by decide) j q hq.1, Q_mulCoordinate j q hq.2⟩
  have hK45 : ∀ j q, q ∈ K4 → mulCoordinate j q ∈ K5 := fun j q hq =>
    ⟨hI ⟨4, by decide⟩ (by decide) j q hq.1, Q_mulCoordinate j q hq.2⟩
  have hcard_ge (m : Fin 6) (hm : 2 ≤ m.val) :
      Nat.choose n 2 + n ≤ Fintype.card (OrderedExp n m.val) :=
    (card_orderedExp_two_ge n).trans (orderedExp_card_mono (by omega) hm)
  -- Step 1: Identify B_4 = E_4, B_5 = E_5, and M_5 = Nat.choose n 2 + n - 1.
  have hE4 : squarefreeImage (I ⟨4, by decide⟩) = squarefreeApolar n 5 4 := by
    apply Submodule.eq_of_le_of_finrank_eq
      (squarefreeImage_le_apolar (I ⟨4, by decide⟩) (ha ⟨4, by decide⟩ (by decide)))
    have hpl := squarefreeLeadingFamily_plateau (by decide : 1 ≤ 4) (I ⟨4, by decide⟩)
    dsimp only [Q] at hpl
    rw [← initial_intersection_survivors] at hpl
    change (Q_monoms n 4 \ leadingIndices (I ⟨4, by decide⟩ ⊓ Q (K := ℂ) n 4)).card +
        Nat.choose n 4 = Module.finrank ℂ (HomogPoly (K := ℂ) n 4 ⧸ I ⟨4, by decide⟩) +
        (squarefreeLeadingFamily (I ⟨4, by decide⟩)).card at hpl
    rw [hM4, hdim ⟨4, by decide⟩,
      Nat.min_eq_left (hcard_ge ⟨4, by decide⟩ (by decide)),
      squarefreeLeadingFamily_card] at hpl
    have hE4dim : Module.finrank ℂ (squarefreeApolar n 5 4) + n = Nat.choose n 4 := by
      rw [← leadingSquarefreeApolar_card,
        leadingSquarefreeApolar_eq_ballotFamily (by decide) (by decide) (by omega)]
      simpa using ballot_card_add (n := n) (D := 5) (d := 4) (by decide) (by decide) (by omega)
    change Module.finrank ℂ (squarefreeImage (I ⟨4, by decide⟩)) =
      Module.finrank ℂ (squarefreeApolar n 5 4)
    omega
  have hE5 : squarefreeImage (I ⟨5, by decide⟩) = squarefreeApolar n 5 5 :=
    squarefreeImage_five_eq_apolar hn (I ⟨4, by decide⟩) (I ⟨5, by decide⟩)
      (fun i p hp => hI ⟨4, by decide⟩ (by decide) i p hp) hE4 (ha ⟨5, by decide⟩ (by decide))
  have hM5 : (Q_monoms n 5 \ leadingIndices K5).card = Nat.choose n 2 + n - 1 := by
    have hpl := squarefreeLeadingFamily_plateau (by decide : 1 ≤ 5) (I ⟨5, by decide⟩)
    dsimp only [Q] at hpl
    rw [← initial_intersection_survivors] at hpl
    change (Q_monoms n 5 \ leadingIndices K5).card + Nat.choose n 5 =
        Module.finrank ℂ (HomogPoly (K := ℂ) n 5 ⧸ I ⟨5, by decide⟩) +
        (squarefreeLeadingFamily (I ⟨5, by decide⟩)).card at hpl
    rw [hdim ⟨5, by decide⟩,
      Nat.min_eq_left (hcard_ge ⟨5, by decide⟩ (by decide)),
      squarefreeLeadingFamily_card, hE5] at hpl
    have hE5dim : Module.finrank ℂ (squarefreeApolar n 5 5) + 1 = Nat.choose n 5 := by
      rw [← leadingSquarefreeApolar_card,
        leadingSquarefreeApolar_eq_ballotFamily (by decide) (by decide) (by omega)]
      simpa using ballot_card_add (n := n) (D := 5) (d := 5) (by decide) (by decide) (by omega)
    dsimp only at hpl
    omega
  -- Step 2: C_d ≤ wtInit(K_d) for d = 3, 4, 5.
  have hC3 : ∀ u ∈ C_monoms a 3, Pi.single u (1 : ℂ) ∈ wtInit a 3 K3 (wt a u) :=
    C3_mem_wtInit a K3 inf_le_right hfull' hM3
  have hC4 : ∀ u ∈ C_monoms a 4, Pi.single u (1 : ℂ) ∈ wtInit a 4 K4 (wt a u) :=
    C_mem_wtInit_step a (by decide) K3 K4 hK34 hC3
  have hC5 : ∀ u ∈ C_monoms a 5, Pi.single u (1 : ℂ) ∈ wtInit a 5 K5 (wt a u) :=
    C_mem_wtInit_step a (by decide) K4 K5 hK45 hC4
  -- Step 3: At d = 4, sum of G_QC(4, 4..6) dimensions is 1, giving a weight-homogeneous g ≠ 0.
  have hsum4 := survivors_add_sum_G_QC a 4 K4 inf_le_right hC4
  rw [hM4, card_QC_monoms_four a (by omega)] at hsum4
  have hsum4_split : (∑ w ∈ Finset.range 9, Module.finrank ℂ (G_QC a 4 K4 w)) =
      Module.finrank ℂ (G_QC a 4 K4 4) + Module.finrank ℂ (G_QC a 4 K4 5) +
        Module.finrank ℂ (G_QC a 4 K4 6) := by
    have hz (w : ℕ) (hw : w < 4 ∨ 6 < w) : Module.finrank ℂ (G_QC a 4 K4 w) = 0 := by
      rw [G_QC_eq_bot_of_out a 4 w K4 hw, finrank_bot]
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty,
      hz 0 (by decide), hz 1 (by decide), hz 2 (by decide), hz 3 (by decide),
      hz 7 (by decide), hz 8 (by decide)]
    omega
  rw [hsum4_split] at hsum4
  have hex_g : ∃ e ∈ ({0, 1, 2} : Finset ℕ), ∃ g ∈ G_QC a 4 K4 (4 + e), g ≠ 0 := by
    have h1 : 0 < Module.finrank ℂ (G_QC a 4 K4 4) ∨
        0 < Module.finrank ℂ (G_QC a 4 K4 5) ∨
        0 < Module.finrank ℂ (G_QC a 4 K4 6) := by omega
    rcases h1 with h | h | h
    · obtain ⟨g, hg, hne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
        (Submodule.one_le_finrank_iff.mp h)
      exact ⟨0, by decide, g, hg, hne⟩
    · obtain ⟨g, hg, hne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
        (Submodule.one_le_finrank_iff.mp h)
      exact ⟨1, by decide, g, hg, hne⟩
    · obtain ⟨g, hg, hne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot
        (Submodule.one_le_finrank_iff.mp h)
      exact ⟨2, by decide, g, hg, hne⟩
  obtain ⟨e, he_mem, g, hg_mem, hg_ne⟩ := hex_g
  -- Step 4: y_a^2 W ≤ G_QC(5, 8).
  let T3 := {S : Finset (Fin n) // S ∈ (Finset.univ.erase a).powersetCard 3}
  let Wmap : (T3 → ℂ) →ₗ[ℂ] ({j : Fin n // j ≠ a} → ℂ) :=
    { toFun := fun h j => ∑ S : T3, if j.val ∉ S.val then h S else 0
      map_add' := fun h1 h2 => by
        ext j; simp only [Pi.add_apply, ← Finset.sum_add_distrib]
        apply Finset.sum_congr rfl; intro S _; split_ifs <;> simp
      map_smul' := fun c h => by ext j; simp [Finset.mul_sum, mul_ite] }
  let W := LinearMap.ker Wmap
  have hWdim : Module.finrank ℂ W + (n - 1) = Nat.choose (n - 1) 3 :=
    transverse_cubic_catalecticant_finrank_ker hn a
  have hS_notMem (S : T3) : a ∉ S.val := fun h =>
    (Finset.mem_erase.mp ((Finset.mem_powersetCard.mp S.property).1 h)).1 rfl
  have hS_card (S : T3) : S.val.card = 3 := (Finset.mem_powersetCard.mp S.property).2
  have hS_le (S : T3) : S.val.card ≤ 5 - 2 := (hS_card S).le
  let lift4 : (T3 → ℂ) →ₗ[ℂ] HomogPoly (K := ℂ) n 4 :=
    { toFun := fun h => ∑ S : T3, h S •
        Pi.single (sfExp (insert a S.val) (by rw [Finset.card_insert_of_notMem (hS_notMem S), hS_card S])) 1
      map_add' := fun h1 h2 => by simp [add_smul, Finset.sum_add_distrib]
      map_smul' := fun c h => by simp [Finset.smul_sum, mul_smul] }
  let lift5 : (T3 → ℂ) →ₗ[ℂ] HomogPoly (K := ℂ) n 5 := (mulCoordinate a).comp lift4
  have hlift5_qc (S : T3) :
      mulExponent a (sfExp (insert a S.val)
        (by rw [Finset.card_insert_of_notMem (hS_notMem S), hS_card S])) =
      qcExp a 5 S.val (hS_le S) (hS_notMem S) := by
    apply Subtype.ext; funext i; apply Fin.ext
    rw [qcExp_apply]
    change (if i ∈ insert a S.val then 1 else 0) + (if i = a then 1 else 0) = _
    by_cases hia : i = a
    · subst hia; simp [hS_card S]
    · simp [hia]
  have hlift5_apply (h : T3 → ℂ) (S : T3) :
      lift5 h (qcExp a 5 S.val (hS_le S) (hS_notMem S)) = h S := by
    change mulCoordinate a (lift4 h) _ = h S
    simp only [lift4, LinearMap.coe_mk, AddHom.coe_mk, map_sum, map_smul]
    have hmul_s (U : T3) :
        mulCoordinate a (Pi.single (sfExp (insert a U.val)
          (by rw [Finset.card_insert_of_notMem (hS_notMem U), hS_card U])) (1 : ℂ)) =
        Pi.single (qcExp a 5 U.val (hS_le U) (hS_notMem U)) 1 := by
      ext v
      simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk, Pi.single_apply]
      rw [Finset.sum_eq_single (sfExp (insert a U.val)
        (by rw [Finset.card_insert_of_notMem (hS_notMem U), hS_card U]))]
      · rw [hlift5_qc U]; simp [eq_comm]
      · intro x _ hx; simp [hx]
      · simp
    simp_rw [hmul_s]
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.single_apply]
    rw [Finset.sum_eq_single S]
    · simp
    · intro U _ hUS
      have hne : qcExp a 5 S.val (hS_le S) (hS_notMem S) ≠
          qcExp a 5 U.val (hS_le U) (hS_notMem U) := by
        intro he
        apply hUS; apply Subtype.ext; ext i
        by_cases hia : i = a
        · subst hia; simp [hS_notMem S, hS_notMem U]
        · have hi := congrArg (fun u : OrderedExp n 5 => (u.1 i : ℕ)) he
          simp only [qcExp_apply, hia, ite_false] at hi
          by_cases h1 : i ∈ S.val <;> by_cases h2 : i ∈ U.val <;> simp_all
      simp [hne]
    · simp
  have hlift5_inj : Function.Injective lift5 := by
    intro h1 h2 he
    ext S
    rw [← hlift5_apply h1 S, ← hlift5_apply h2 S, he]
  have hlift5_mem_QC8 (h : T3 → ℂ) :
      lift5 h ∈ coordinateSpace (K := ℂ) (QC_monoms_wt a 5 8) := by
    change mulCoordinate a (lift4 h) ∈ _
    simp only [lift4, LinearMap.coe_mk, AddHom.coe_mk, map_sum, map_smul]
    apply Submodule.sum_mem
    intro S _
    apply Submodule.smul_mem
    intro v hv
    simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk, Pi.single_apply]
    rw [Finset.sum_eq_single (sfExp (insert a S.val)
      (by rw [Finset.card_insert_of_notMem (hS_notMem S), hS_card S]))]
    · rw [hlift5_qc S]
      have hne : qcExp a 5 S.val (hS_le S) (hS_notMem S) ≠ v := by
        intro he
        apply hv
        rw [← he]
        simpa [hS_card S] using qcExp_mem_QC_wt a 5 (by decide) S.val
          (hS_le S) (hS_notMem S)
      simp [hne]
    · intro x _ hx; simp [hx]
    · simp
  have hW_le_G8 : W.map lift5 ≤ G_QC a 5 K5 8 := by
    rintro _ ⟨h, hhW, rfl⟩
    have hlift4_ap : lift4 h ∈ squarefreeApolar n 5 4 := by
      constructor
      · intro α ⟨i, hi⟩
        simp only [lift4, LinearMap.coe_mk, AddHom.coe_mk, Finset.sum_apply, Pi.smul_apply,
          smul_eq_mul, Pi.single_apply]
        apply Finset.sum_eq_zero
        intro S _
        have hne : α ≠ sfExp (insert a S.val)
            (by rw [Finset.card_insert_of_notMem (hS_notMem S), hS_card S]) := by
          intro he
          have := sfExp_squarefree (insert a S.val)
            (by rw [Finset.card_insert_of_notMem (hS_notMem S), hS_card S]) i
          rw [← he] at this; omega
        simp [hne]
      · intro β
        have hlin : apolarPair (lift4 h) (esymm (Fin n) ℂ 5) β =
            ∑ S : T3, h S * apolarPair (Pi.single (sfExp (insert a S.val)
              (by rw [Finset.card_insert_of_notMem (hS_notMem S), hS_card S])) 1)
              (esymm (Fin n) ℂ 5) β := by
          simp only [apolarPair, lift4, LinearMap.coe_mk, AddHom.coe_mk, Finset.sum_apply,
            Pi.smul_apply, smul_eq_mul, Finset.sum_mul, Finset.mul_sum]
          rw [Finset.sum_comm]
          apply Finset.sum_congr rfl
          intro S _
          apply Finset.sum_congr rfl
          intro α _
          ring
        rw [hlin]
        simp_rw [apolarPair_single_sf (by decide : 4 ≤ 5)]
        by_cases hβ : isSquarefreeExp β
        · have hcard1 : (exponentSupport β).card = 1 := by
            have hv (i : Fin n) : (β.1 i : ℕ) = if (β.1 i : ℕ) = 1 then 1 else 0 := by
              have := hβ i; split_ifs <;> omega
            have he := β.2
            have h1 : (∑ i : Fin n, (β.1 i : ℕ)) = ∑ i, if (β.1 i : ℕ) = 1 then 1 else 0 :=
              Finset.sum_congr rfl fun i _ => hv i
            rw [h1] at he
            simpa [exponentSupport, Finset.sum_boole] using he
          obtain ⟨j, hj⟩ := Finset.card_eq_one.mp hcard1
          simp only [hβ, true_and, hj, Finset.disjoint_singleton_right, Finset.mem_insert,
            not_or]
          by_cases hja : j = a
          · subst hja; simp
          · have h0 := congrFun hhW ⟨j, hja⟩
            simpa [Wmap, hja] using h0
        · simp [hβ]
    rw [← hE4] at hlift4_ap
    obtain ⟨p, hpI4, hpproj⟩ := hlift4_ap
    have hqQ : p - lift4 h ∈ Q (K := ℂ) n 4 := by
      rw [← squarefreeProjection_ker]
      change squarefreeProjection n 4 (p - lift4 h) = 0
      rw [map_sub, hpproj]
      have hsf_id : squarefreeProjection n 4 (lift4 h) = lift4 h := by
        ext α
        simp only [squarefreeProjection, LinearMap.coe_mk, AddHom.coe_mk]
        split_ifs with hsf
        · rfl
        · symm
          simp only [lift4, LinearMap.coe_mk, AddHom.coe_mk, Finset.sum_apply, Pi.smul_apply,
            smul_eq_mul, Pi.single_apply]
          apply Finset.sum_eq_zero
          intro S _
          have hne : α ≠ sfExp (insert a S.val)
              (by rw [Finset.card_insert_of_notMem (hS_notMem S), hS_card S]) :=
            fun he => hsf (he ▸ sfExp_squarefree _ _)
          simp [hne]
      rw [hsf_id, sub_self]
    obtain ⟨q', hq'QC, hq'K⟩ := reduce_Q4_mod_K4 a K3 inf_le_right K4 hK34 hfull' hM3
      (p - lift4 h) hqQ
    let p' := lift4 h + q'
    have hp'I4 : p' ∈ I ⟨4, by decide⟩ := by
      have heq : p' = p - ((p - lift4 h) - q') := by dsimp only [p']; abel
      rw [heq]
      exact Submodule.sub_mem _ hpI4 hq'K.1
    have hq'Le6 : q' ∈ filtLe a 4 6 := by
      intro u hu
      apply hq'QC u
      intro hmem
      apply hu
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      have hua := (Finset.mem_filter.mp hmem).2.1
      unfold wt; omega
    have hmulq'Le7 : mulCoordinate a q' ∈ filtLe a 5 7 := by
      simpa using mulCoordinate_filtLe a a 4 6 q' hq'Le6
    have hmulq'Q : mulCoordinate a q' ∈ Q (K := ℂ) n 5 := by
      apply Q_mulCoordinate a q'
      intro u hu
      apply hq'QC u
      intro hmem
      apply hu
      rw [← union_C_QC a 4, Finset.mem_union]
      exact Or.inr hmem
    have hlift5_Q : lift5 h ∈ Q (K := ℂ) n 5 := by
      intro u hu
      apply hlift5_mem_QC8 h u
      intro hmem
      apply hu
      rw [← union_C_QC a 5, Finset.mem_union]
      exact Or.inr (Finset.mem_filter.mp hmem).1
    have hmul_p' : mulCoordinate a p' ∈ K5 := by
      refine ⟨hI ⟨4, by decide⟩ (by decide) a p' hp'I4, ?_⟩
      change mulCoordinate a (lift4 h + q') ∈ Q (K := ℂ) n 5
      rw [map_add]
      exact Submodule.add_mem _ hlift5_Q hmulq'Q
    have hmul_p'_le8 : mulCoordinate a p' ∈ filtLe a 5 8 := by
      change mulCoordinate a (lift4 h + q') ∈ filtLe a 5 8
      rw [map_add]
      refine Submodule.add_mem _ ?_ ?_
      · intro u hu
        apply hlift5_mem_QC8 h u
        intro hmem
        apply hu
        simp only [Finset.mem_filter, Finset.mem_univ, true_and]
        have := (Finset.mem_filter.mp hmem).2
        omega
      · intro u hu
        apply hmulq'Le7 u
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hu ⊢
        omega
    have hproj8 : wtProj a 5 8 (mulCoordinate a p') = lift5 h := by
      change wtProj a 5 8 (mulCoordinate a (lift4 h + q')) = lift5 h
      rw [map_add, map_add]
      have h1 : wtProj a 5 8 (lift5 h) = lift5 h := by
        ext u
        simp only [wtProj, LinearMap.coe_mk, AddHom.coe_mk]
        split_ifs with hwu
        · rfl
        · symm
          apply hlift5_mem_QC8 h u
          intro hmem
          exact hwu (Finset.mem_filter.mp hmem).2
      have h2 : wtProj a 5 8 (mulCoordinate a q') = 0 := by
        ext u
        simp only [wtProj, LinearMap.coe_mk, AddHom.coe_mk, Pi.zero_apply]
        split_ifs with hwu
        · exact hmulq'Le7 u (by simp [hwu])
        · rfl
      change wtProj a 5 8 (lift5 h) + wtProj a 5 8 (mulCoordinate a q') = lift5 h
      rw [h1, h2, add_zero]
    refine ⟨⟨mulCoordinate a p', ⟨hmul_p', hmul_p'_le8⟩, hproj8⟩, ?_⟩
    intro u hu
    apply hlift5_mem_QC8 h u
    intro hmem
    exact hu (Finset.mem_filter.mp hmem).1
  -- Step 5: Degree-5 weight-split budget forces equality on both L_{≤7} and L_8.
  have hmul_ag : mulCoordinate a g ∈ G_QC a 5 K5 (5 + e) := by
    have h1 := mulCoordinate_mem_wtInit a a 4 (4 + e) K4 K5 (hK45 a) hg_mem.1
    simp only [ite_true, show 4 + e + 1 = 5 + e by omega] at h1
    refine ⟨h1, ?_⟩
    intro v hv
    simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
    apply Finset.sum_eq_zero
    intro u _
    split_ifs with huv
    · apply hg_mem.2 u
      intro huQC
      apply hv
      rw [← huv]
      obtain ⟨hua, htr⟩ := (Finset.mem_filter.mp huQC).2
      simp only [QC_monoms, Finset.mem_filter, Finset.mem_univ, true_and]
      refine ⟨?_, fun i hia => ?_⟩
      · change 2 ≤ (u.1 a : ℕ) + (if a = a then 1 else 0); simp; omega
      · change (u.1 i : ℕ) + (if i = a then 1 else 0) ≤ 1; simp [hia]; exact htr i hia
    · rfl
  have hmul_ag_ne : mulCoordinate a g ≠ 0 := by
    intro hz
    apply hg_ne
    ext u
    have h := congrFun hz (mulExponent a u)
    simpa [mulCoordinate_image] using h
  have hge1 : 1 ≤ Module.finrank ℂ (G_QC a 5 K5 (5 + e)) := by
    apply Submodule.one_le_finrank_iff.mpr
    intro hbot
    exact hmul_ag_ne (by rw [hbot] at hmul_ag; exact hmul_ag)
  have hlift5_finrank : Module.finrank ℂ (W.map lift5) = Module.finrank ℂ W :=
    (Submodule.equivMapOfInjective lift5 hlift5_inj W).symm.finrank_eq
  have hgeW : Module.finrank ℂ W ≤ Module.finrank ℂ (G_QC a 5 K5 8) := by
    rw [← hlift5_finrank]
    exact Submodule.finrank_mono hW_le_G8
  have hsum5 := survivors_add_sum_G_QC a 5 K5 inf_le_right hC5
  rw [hM5, card_QC_monoms_five a (by omega)] at hsum5
  have hsum5_split : (∑ w ∈ Finset.range 11, Module.finrank ℂ (G_QC a 5 K5 w)) =
      Module.finrank ℂ (G_QC a 5 K5 5) + Module.finrank ℂ (G_QC a 5 K5 6) +
        Module.finrank ℂ (G_QC a 5 K5 7) + Module.finrank ℂ (G_QC a 5 K5 8) := by
    have hz (w : ℕ) (hw : w < 5 ∨ 8 < w) : Module.finrank ℂ (G_QC a 5 K5 w) = 0 := by
      rw [G_QC_eq_bot_of_out a 5 w K5 hw, finrank_bot]
    simp only [Finset.sum_range_succ, Finset.range_zero, Finset.sum_empty,
      hz 0 (by decide), hz 1 (by decide), hz 2 (by decide), hz 3 (by decide),
      hz 4 (by decide), hz 9 (by decide), hz 10 (by decide)]
    omega
  rw [hsum5_split] at hsum5
  have hlow_ge1 : 1 ≤ Module.finrank ℂ (G_QC a 5 K5 5) +
      Module.finrank ℂ (G_QC a 5 K5 6) + Module.finrank ℂ (G_QC a 5 K5 7) := by
    simp only [Finset.mem_insert, Finset.mem_singleton] at he_mem
    rcases he_mem with rfl | rfl | rfl
    · change 1 ≤ Module.finrank ℂ (G_QC a 5 K5 5) at hge1; omega
    · change 1 ≤ Module.finrank ℂ (G_QC a 5 K5 6) at hge1; omega
    · change 1 ≤ Module.finrank ℂ (G_QC a 5 K5 7) at hge1; omega
  have hlow_eq1 : Module.finrank ℂ (G_QC a 5 K5 5) +
      Module.finrank ℂ (G_QC a 5 K5 6) + Module.finrank ℂ (G_QC a 5 K5 7) = 1 := by omega
  have hG8_eq : G_QC a 5 K5 8 = W.map lift5 := by
    symm
    apply Submodule.eq_of_le_of_finrank_eq hW_le_G8
    rw [hlift5_finrank]
    omega
  -- Step 6: Exclude e = 0, e = 1, and e = 2.
  simp only [Finset.mem_insert, Finset.mem_singleton] at he_mem
  rcases he_mem with rfl | rfl | rfl
  · -- Case e = 0: multiplying g by any transverse z_i produces a nonzero element of G_QC(5, 6).
    change 1 ≤ Module.finrank ℂ (G_QC a 5 K5 5) at hge1
    have hG6_bot : G_QC a 5 K5 6 = ⊥ := by
      apply Submodule.finrank_eq_zero.mp; omega
    obtain ⟨u, hgu⟩ : ∃ u, g u ≠ 0 := Function.ne_iff.mp hg_ne
    have huQC : u ∈ QC_monoms a 4 := by
      by_contra h; exact hgu (hg_mem.2 u h)
    have hwu : wt a u = 4 := by
      by_contra h
      exact hgu (wtInit_le_wtSlice a 4 4 K4 hg_mem.1 u (by simp [h]))
    have hua4 : (u.1 a : ℕ) = 4 := by unfold wt at hwu; omega
    obtain ⟨i, hia⟩ : ∃ i : Fin n, i ≠ a := by
      obtain ⟨i, hi⟩ := Finset.card_pos.mp
        (show 0 < (Finset.univ.erase a).card by
          rw [Finset.card_erase_of_mem (Finset.mem_univ a), Finset.card_univ, Fintype.card_fin]; omega)
      exact ⟨i, (Finset.mem_erase.mp hi).1⟩
    have hmul_ig : projQC a 5 (mulCoordinate i g) ∈ G_QC a 5 K5 6 := by
      have h1 := mulCoordinate_mem_wtInit a i 4 4 K4 K5 (hK45 i) hg_mem.1
      simp only [hia, ite_false] at h1
      exact projQC_mem_G_QC a 5 6 K5 inf_le_right hC5 h1
    rw [hG6_bot] at hmul_ig
    have hvQC : mulExponent i u ∈ QC_monoms a 5 := by
      simp only [QC_monoms, Finset.mem_filter, Finset.mem_univ, true_and]
      refine ⟨?_, fun k hka => ?_⟩
      · change 2 ≤ (u.1 a : ℕ) + (if a = i then 1 else 0); omega
      · change (u.1 k : ℕ) + (if k = i then 1 else 0) ≤ 1
        have huk : (u.1 k : ℕ) = 0 := by
          have h := Finset.add_le_sum (f := fun t : Fin n => (u.1 t : ℕ))
            (fun t _ => Nat.zero_le _) (Finset.mem_univ a) (Finset.mem_univ k) hka.symm
          rw [u.2] at h; omega
        split_ifs <;> omega
    have h0 := congrFun hmul_ig (mulExponent i u)
    simp only [projQC, LinearMap.coe_mk, AddHom.coe_mk, hvQC, ite_true, mulCoordinate_image,
      Pi.zero_apply] at h0
    exact hgu h0
  · -- Case e = 1: multiplying g by a fresh transverse z_i produces a nonzero element of G_QC(5, 7).
    change 1 ≤ Module.finrank ℂ (G_QC a 5 K5 6) at hge1
    have hG7_bot : G_QC a 5 K5 7 = ⊥ := by
      apply Submodule.finrank_eq_zero.mp; omega
    obtain ⟨u, hgu⟩ : ∃ u, g u ≠ 0 := Function.ne_iff.mp hg_ne
    have huQC : u ∈ QC_monoms a 4 := by
      by_contra h; exact hgu (hg_mem.2 u h)
    have hwu : wt a u = 5 := by
      by_contra h
      exact hgu (wtInit_le_wtSlice a 4 5 K4 hg_mem.1 u (by simp [h]))
    have hua3 : (u.1 a : ℕ) = 3 := by unfold wt at hwu; omega
    obtain ⟨j, hja, huj⟩ : ∃ j : Fin n, j ≠ a ∧ (u.1 j : ℕ) = 1 := by
      by_contra hno
      push Not at hno
      have hz : ∀ k : Fin n, k ≠ a → (u.1 k : ℕ) = 0 := by
        intro k hka
        have hle := (Finset.mem_filter.mp huQC).2.2 k hka
        have hne := hno k hka
        omega
      have hsum : (∑ k : Fin n, (u.1 k : ℕ)) = (u.1 a : ℕ) :=
        Finset.sum_eq_single a (fun k _ hka => hz k hka) (by simp)
      rw [u.2] at hsum; omega
    obtain ⟨i, hia, hij⟩ : ∃ i : Fin n, i ≠ a ∧ i ≠ j := by
      obtain ⟨i, hi⟩ := Finset.card_pos.mp
        (show 0 < ((Finset.univ.erase a).erase j).card by
          rw [Finset.card_erase_of_mem (Finset.mem_erase.mpr ⟨hja, Finset.mem_univ _⟩),
            Finset.card_erase_of_mem (Finset.mem_univ a), Finset.card_univ, Fintype.card_fin]; omega)
      obtain ⟨hij, hi'⟩ := Finset.mem_erase.mp hi
      exact ⟨i, (Finset.mem_erase.mp hi').1, hij⟩
    have hmul_ig : projQC a 5 (mulCoordinate i g) ∈ G_QC a 5 K5 7 := by
      have h1 := mulCoordinate_mem_wtInit a i 4 5 K4 K5 (hK45 i) hg_mem.1
      simp only [hia, ite_false] at h1
      exact projQC_mem_G_QC a 5 7 K5 inf_le_right hC5 h1
    rw [hG7_bot] at hmul_ig
    have hvQC : mulExponent i u ∈ QC_monoms a 5 := by
      simp only [QC_monoms, Finset.mem_filter, Finset.mem_univ, true_and]
      refine ⟨?_, fun k hka => ?_⟩
      · change 2 ≤ (u.1 a : ℕ) + (if a = i then 1 else 0); omega
      · change (u.1 k : ℕ) + (if k = i then 1 else 0) ≤ 1
        by_cases hki : k = i
        · subst hki
          have hui : (u.1 k : ℕ) = 0 := by
            have h1 := Finset.sum_le_sum_of_subset_of_nonneg (f := fun t : Fin n => (u.1 t : ℕ))
              (show ({a, j, k} : Finset (Fin n)) ⊆ Finset.univ from Finset.subset_univ _)
              (fun _ _ _ => Nat.zero_le _)
            rw [u.2, Finset.sum_insert (by simp [hja.symm, hia.symm]),
              Finset.sum_pair hij.symm] at h1
            omega
          simp [hui]
        · simp [hki]; exact (Finset.mem_filter.mp huQC).2.2 k hka
    have h0 := congrFun hmul_ig (mulExponent i u)
    simp only [projQC, LinearMap.coe_mk, AddHom.coe_mk, hvQC, ite_true, mulCoordinate_image,
      Pi.zero_apply] at h0
    exact hgu h0
  · -- Case e = 2: every z_i g_2 lies in W, forcing g_2 ⌟ σ_{4, n-1} = 0 hence g = 0.
    let gP : Finset (Fin n) → ℂ := fun P =>
      if h : P ∈ (Finset.univ.erase a).powersetCard 2 then
        g (qcExp a 4 P (Finset.mem_powersetCard.mp h).2.le
          (fun ha => (Finset.mem_erase.mp ((Finset.mem_powersetCard.mp h).1 ha)).1 rfl))
      else 0
    have hzero : ∀ i j : Fin n, i ≠ a → j ≠ a → i ≠ j →
        (∑ P ∈ (Finset.univ.erase a).powersetCard 2,
          if i ∉ P ∧ j ∉ P then gP P else 0) = 0 := by
      intro i j hia hja hij
      have hmul_ig : projQC a 5 (mulCoordinate i g) ∈ G_QC a 5 K5 8 := by
        have h1 := mulCoordinate_mem_wtInit a i 4 6 K4 K5 (hK45 i) hg_mem.1
        simp only [hia, ite_false] at h1
        exact projQC_mem_G_QC a 5 8 K5 inf_le_right hC5 h1
      rw [hG8_eq] at hmul_ig
      obtain ⟨h, hhW, hheq⟩ := hmul_ig
      have hS_val (S : T3) : h S = if i ∈ S.val then gP (S.val.erase i) else 0 := by
        have h1 := congrFun hheq (qcExp a 5 S.val (hS_le S) (hS_notMem S))
        rw [hlift5_apply h S] at h1
        rw [h1]
        have hqc5_wt := qcExp_mem_QC_wt a 5 (by decide) S.val (hS_le S) (hS_notMem S)
        have hqc5 : qcExp a 5 S.val (hS_le S) (hS_notMem S) ∈ QC_monoms a 5 :=
          (Finset.mem_filter.mp hqc5_wt).1
        simp only [projQC, LinearMap.coe_mk, AddHom.coe_mk, hqc5, ite_true, mulCoordinate]
        by_cases hiS : i ∈ S.val
        · simp only [hiS, ite_true]
          have hPmem : S.val.erase i ∈ (Finset.univ.erase a).powersetCard 2 :=
            Finset.mem_powersetCard.mpr
              ⟨(Finset.erase_subset i S.val).trans (Finset.mem_powersetCard.mp S.property).1,
                by rw [Finset.card_erase_of_mem hiS, hS_card S]⟩
          have hPnot : a ∉ S.val.erase i := fun ha => hS_notMem S (Finset.erase_subset _ _ ha)
          let u0 := qcExp a 4 (S.val.erase i) (Finset.mem_powersetCard.mp hPmem).2.le hPnot
          have hu0_eq : mulExponent i u0 =
              qcExp a 5 S.val (hS_le S) (hS_notMem S) := by
            apply Subtype.ext; funext k; apply Fin.ext
            rw [qcExp_apply]
            change ((u0.1 k : ℕ) + if k = i then 1 else 0) = _
            rw [qcExp_apply]
            by_cases hka : k = a
            · subst hka
              have hki : k ≠ i := hia.symm
              rw [Finset.card_erase_of_mem hiS, hS_card S]; simp [hki]
            · by_cases hki : k = i
              · subst hki; simp [hia, hiS]
              · simp [hka, hki]
          rw [Finset.sum_eq_single u0]
          · simp only [hu0_eq, ite_true]
            dsimp only [gP]
            rw [dite_eq_left hPmem]
          · intro u _ huu
            have hne : mulExponent i u ≠
                qcExp a 5 S.val (hS_le S) (hS_notMem S) := fun he =>
              huu ((mulExponent_strictMono i).injective (he.trans hu0_eq.symm))
            simp [hne]
          · simp
        · simp only [hiS, ite_false]
          apply Finset.sum_eq_zero
          intro u _
          split_ifs with he
          · exfalso
            have hi := congrArg (fun x : OrderedExp n 5 => (x.1 i : ℕ)) he
            rw [qcExp_apply] at hi
            simp only [hia, hiS, ite_false] at hi
            simp [mulExponent] at hi
          · rfl
      have hWj : (∑ S : T3, if j ∉ S.val then h S else 0) = 0 := congrFun hhW ⟨j, hja⟩
      simp_rw [hS_val] at hWj
      trans (∑ S : T3, if j ∉ S.val then if i ∈ S.val then gP (S.val.erase i) else 0 else 0)
      swap
      · exact hWj
      symm
      rw [← Finset.sum_filter (p := fun P => i ∉ P ∧ j ∉ P)]
      have hlhs : (∑ S : T3, if j ∉ S.val then if i ∈ S.val then gP (S.val.erase i) else 0 else 0) =
          ∑ S ∈ Finset.univ.filter (fun S : T3 => j ∉ S.val ∧ i ∈ S.val), gP (S.val.erase i) := by
        rw [Finset.sum_filter]
        apply Finset.sum_congr (by ext S; simp)
        intro S _
        by_cases h1 : j ∉ S.val <;> by_cases h2 : i ∈ S.val <;> simp [h1, h2]
      rw [hlhs]
      apply Finset.sum_bij (fun S _ => S.val.erase i)
      · intro S hS
        obtain ⟨hjS, hiS⟩ := (Finset.mem_filter.mp hS).2
        refine Finset.mem_filter.mpr ⟨Finset.mem_powersetCard.mpr
          ⟨(Finset.erase_subset i S.val).trans (Finset.mem_powersetCard.mp S.property).1,
            by rw [Finset.card_erase_of_mem hiS, hS_card S]⟩,
          Finset.notMem_erase i S.val, fun h => hjS (Finset.erase_subset _ _ h)⟩
      · intro S1 hS1 S2 hS2 he
        have h1 := (Finset.mem_filter.mp hS1).2.2
        have h2 := (Finset.mem_filter.mp hS2).2.2
        exact Subtype.ext (by rw [← Finset.insert_erase h1, ← Finset.insert_erase h2, he])
      · intro P hP
        obtain ⟨hPP2, hiP, hjP⟩ := Finset.mem_filter.mp hP
        obtain ⟨hPU, hPc⟩ := Finset.mem_powersetCard.mp hPP2
        have hmem : insert i P ∈ (Finset.univ.erase a).powersetCard 3 :=
          Finset.mem_powersetCard.mpr
            ⟨Finset.insert_subset (Finset.mem_erase.mpr ⟨hia, Finset.mem_univ _⟩) hPU,
              by rw [Finset.card_insert_of_notMem hiP, hPc]⟩
        refine ⟨⟨insert i P, hmem⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _,
          by simp [hij.symm, hjP], by simp⟩, Finset.erase_insert hiP⟩
      · intro _ _; rfl
    have hgP0 := quadratic_catalecticant_injective (by omega) a gP hzero
    apply hg_ne
    ext u
    by_cases hu : u ∈ QC_monoms_wt a 4 6
    · obtain ⟨huQC, hwu⟩ := Finset.mem_filter.mp hu
      obtain ⟨hua, htr⟩ := (Finset.mem_filter.mp huQC).2
      let P : Finset (Fin n) := (Finset.univ.erase a).filter fun k => (u.1 k : ℕ) = 1
      have hPc : P.card = 2 := by
        have hsum : (∑ k : Fin n, (u.1 k : ℕ)) = (u.1 a : ℕ) + P.card := by
          rw [← Finset.add_sum_erase _ _ (Finset.mem_univ a)]
          congr 1
          have h1 : (∑ k ∈ Finset.univ.erase a, (u.1 k : ℕ)) =
              ∑ k ∈ Finset.univ.erase a, if (u.1 k : ℕ) = 1 then 1 else 0 := by
            apply Finset.sum_congr rfl
            intro k hk
            have hle := htr k (Finset.mem_erase.mp hk).1
            split_ifs <;> omega
          rw [h1, ← Finset.sum_filter, Finset.sum_const, smul_eq_mul, mul_one]
        rw [u.2] at hsum
        unfold wt at hwu
        omega
      have hPmem : P ∈ (Finset.univ.erase a).powersetCard 2 :=
        Finset.mem_powersetCard.mpr ⟨Finset.filter_subset _ _, hPc⟩
      have hu_eq : u = qcExp a 4 P hPc.le
          (fun ha => (Finset.mem_erase.mp ((Finset.mem_powersetCard.mp hPmem).1 ha)).1 rfl) := by
        apply Subtype.ext; funext k; apply Fin.ext
        rw [qcExp_apply]
        by_cases hka : k = a
        · subst hka; simp only [ite_true]; unfold wt at hwu; omega
        · simp only [hka, ite_false, P, Finset.mem_filter, Finset.mem_erase, Finset.mem_univ,
            and_true]
          have hle := htr k hka
          split_ifs <;> omega
      have h0 := hgP0 P hPmem
      dsimp only [gP] at h0
      rw [dite_eq_left hPmem] at h0
      rw [hu_eq]
      exact h0
    · by_cases huQC : u ∈ QC_monoms a 4
      · have hwu : wt a u ≠ 6 := fun h => hu (Finset.mem_filter.mpr ⟨huQC, h⟩)
        exact wtInit_le_wtSlice a 4 6 K4 hg_mem.1 u (by simp [hwu])
      · exact hg_mem.2 u huQC

end MainObstruction


end WaringEsymm4.QuinticWeightFiltration
