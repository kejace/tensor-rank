module

public import WaringEsymm4.QuinticExact78910
public import WaringEsymm4.BorderApolarityExactHilbert
public import WaringEsymm4.BallotLeadingFamilyTheorem

/-!
The fixed-cutoff colon obstruction for the five small quintic endpoints.
The degree-six bound gives degree-five preimages at cutoff `n + 6`.
Exact Hilbert values identify the fifth colon piece with the apolar ideal;
the regular coordinate square then forces the odd Hilbert sum above its length.
-/

set_option maxHeartbeats 0
set_option maxRecDepth 16384

@[expose] public section
namespace WaringEsymm4.QuinticExact78910Colon
open MvPolynomial BorderApolarity


/-- Exact apolar data, retaining the actual initial intersection. -/
structure InitialExactData (n r D : ℕ) where
  I : (m : Fin (D + 1)) → Submodule ℂ (HomogPoly (K := ℂ) n m.val)
  graded : IsGradedIdeal I
  hilbert_eq : ∀ m, Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ I m) =
    min r (Fintype.card (OrderedExp n m.val))
  apolar : ∀ m (_hm : m.val ≤ 5) p, p ∈ I m →
    ∀ β : OrderedExp n (5 - m.val), apolarPair p (esymm (Fin n) ℂ 5) β = 0

noncomputable def InitialExactData.L {n r D : ℕ} (E : InitialExactData n r D)
    (m : Fin (D + 1)) := leadingIndices (E.I m ⊓ Q (K := ℂ) n m.val)

public theorem exists_initialExactData {n r D : ℕ}
    (hb : HasBorderWaringDecompℂ 5 r (esymm (Fin n) ℂ 5)) :
    Nonempty (InitialExactData n r D) := by
  obtain ⟨I, hg, he, ha⟩ := exists_exactHilbert_borderApolar_ideal (D := D) hb
  exact ⟨⟨I, hg, he, ha⟩⟩

variable {n : ℕ}

/-- Add a power of one coordinate to a homogeneous exponent. -/
def addCoordinatePower {n m : ℕ} (a : Fin n) (k : ℕ)
    (u : OrderedExp n m) : OrderedExp n (m + k) :=
  ⟨fun i => ⟨(u.1 i : ℕ) + if i = a then k else 0, by
    have := (u.1 i).isLt
    split_ifs <;> omega⟩, by
      simp only [Finset.sum_add_distrib]
      simp [u.2]⟩

public theorem addCoordinatePower_strictMono {n m : ℕ} (a : Fin n) (k : ℕ) :
    StrictMono (addCoordinatePower (m := m) a k) := by
  intro u v huv
  change toLex (fun i => (u.1 i : ℕ)) < toLex (fun i => (v.1 i : ℕ)) at huv
  change toLex (fun i => (u.1 i : ℕ) + if i = a then k else 0) <
    toLex (fun i => (v.1 i : ℕ) + if i = a then k else 0)
  exact add_lt_add_left huv (toLex (fun i => if i = a then k else 0))

/-- Multiplication by a coordinate power on homogeneous coefficient spaces. -/
noncomputable def mulCoordinatePower {n m : ℕ} (a : Fin n) (k : ℕ) :
    HomogPoly (K := ℂ) n m →ₗ[ℂ] HomogPoly (K := ℂ) n (m + k) := by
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

public theorem mulCoordinatePower_image {n m : ℕ} (a : Fin n) (k : ℕ)
    (p : HomogPoly (K := ℂ) n m) (u : OrderedExp n m) :
    mulCoordinatePower a k p (addCoordinatePower a k u) = p u := by
  classical
  simp [mulCoordinatePower, (addCoordinatePower_strictMono a k).injective.eq_iff]

public theorem mulCoordinatePower_injective {n m : ℕ} (a : Fin n) (k : ℕ) :
    Function.Injective (mulCoordinatePower (m := m) a k) := by
  intro p q hpq
  funext u
  have h := congrFun hpq (addCoordinatePower a k u)
  simpa only [mulCoordinatePower_image] using h

/-- Leading indices are preserved by multiplication by any coordinate power. -/
public theorem leadingIndices_mulCoordinatePower {n m : ℕ} (a : Fin n) (k : ℕ)
    (U : Submodule ℂ (HomogPoly (K := ℂ) n m))
    (V : Submodule ℂ (HomogPoly (K := ℂ) n (m + k)))
    (hUV : ∀ p ∈ U, mulCoordinatePower a k p ∈ V)
    {u : OrderedExp n m} (hu : u ∈ leadingIndices U) :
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

public theorem addCoordinatePower_succ {n m : ℕ} (a : Fin n) (k : ℕ)
    (u : OrderedExp n m) :
    addCoordinatePower a (k + 1) u = mulExponent a (addCoordinatePower a k u) := by
  apply Subtype.ext
  funext j
  apply Fin.ext
  change (u.1 j : ℕ) + (if j = a then k + 1 else 0) =
    (u.1 j : ℕ) + (if j = a then k else 0) + (if j = a then 1 else 0)
  split_ifs <;> omega

public theorem mulCoordinatePower_succ {n m : ℕ} (a : Fin n) (k : ℕ)
    (p : HomogPoly (K := ℂ) n m) :
    mulCoordinatePower a (k + 1) p = mulCoordinate a (mulCoordinatePower a k p) := by
  classical
  funext v
  simp only [mulCoordinatePower, mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  have hs (P : Prop) [Decidable P] (f : OrderedExp n m → ℂ) :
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

public theorem mulCoordinatePower_zero {n m : ℕ} (a : Fin n)
    (p : HomogPoly (K := ℂ) n m) : mulCoordinatePower a 0 p = p := by
  have hz (u : OrderedExp n m) : addCoordinatePower a 0 u = u := by
    apply Subtype.ext
    funext j
    apply Fin.ext
    simp [addCoordinatePower]
  funext u
  simpa only [hz] using mulCoordinatePower_image a 0 p u


public theorem mulCoordinatePower_mem {r D m : ℕ} (E : InitialExactData n r D)
    (hm : m ≤ D) (a : Fin n) (p : HomogPoly (K := ℂ) n m)
    (hp : p ∈ E.I ⟨m, by omega⟩) (k : ℕ) :
    ∀ hk : m + k ≤ D, mulCoordinatePower a k p ∈ E.I ⟨m + k, by omega⟩ := by
  induction k with
  | zero => intro hk; simpa [mulCoordinatePower_zero] using hp
  | succ k ih =>
    intro hk
    rw [mulCoordinatePower_succ]
    exact E.graded ⟨m + k, by omega⟩ (by omega) a _ (ih (by omega))


private theorem leading_divides {r D m l : ℕ} (E : InitialExactData n r D)
    (hl : l ≤ D) (u : OrderedExp n m) (v : OrderedExp n l)
    (huv : ∀ i, (u.1 i : ℕ) ≤ (v.1 i : ℕ))
    (hu : u ∈ leadingIndices (E.I ⟨m, by
      have := Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => (huv i))
      rw [u.2, v.2] at this; omega⟩))
    :
    v ∈ leadingIndices (E.I ⟨l, by omega⟩) := by
  have hm : m ≤ l := by
    have := Finset.sum_le_sum (fun i (_ : i ∈ Finset.univ) => huv i)
    simpa only [u.2, v.2] using this
  induction l using Nat.strong_induction_on with
  | ind l ih =>
    by_cases he : m = l
    · subst l
      have heq : u = v := by
        apply Subtype.ext; funext i; apply Fin.ext
        have hh := (Finset.sum_eq_sum_iff_of_le (fun j (_ : j ∈ Finset.univ) => huv j)).mp
          (u.2.trans v.2.symm)
        exact hh i (Finset.mem_univ i)
      simpa [heq] using hu
    · obtain ⟨i, hi⟩ : ∃ i, (u.1 i : ℕ) < (v.1 i : ℕ) := by
        by_contra hh
        have heq : ∀ i, (u.1 i : ℕ) = (v.1 i : ℕ) := by intro i; have := huv i; have := not_exists.mp hh i; omega
        have := u.2; have := v.2; simp_rw [heq] at *; omega
      cases l with
      | zero => omega
      | succ l =>
        have hd : (∑ j, ((v.1 j : ℕ) - if j = i then 1 else 0)) = l := by
          rw [Finset.sum_tsub_distrib _ (by intro j _; split_ifs with hj; subst j; omega; omega)]
          simp [v.2]
        let w : OrderedExp n l := ⟨fun j => ⟨(v.1 j : ℕ) - if j = i then 1 else 0, by
          have := Finset.single_le_sum (fun t (_ : t ∈ Finset.univ) =>
            Nat.zero_le ((v.1 t : ℕ) - if t = i then 1 else 0)) (Finset.mem_univ j)
          rw [hd] at this; omega⟩, hd⟩
        have hw : mulExponent i w = v := by
          apply Subtype.ext; funext j; apply Fin.ext
          change (v.1 j : ℕ) - (if j = i then 1 else 0) + (if j = i then 1 else 0) = _
          split_ifs with hj; subst j; omega; omega
        rw [← hw]
        apply (initial_monomial_ideal E.I E.graded).2 ⟨l, by omega⟩ (by omega) i w
        apply ih l (by omega) (by omega) w ?_ hu (by omega)
        intro j
        change (u.1 j : ℕ) ≤ (v.1 j : ℕ) - if j = i then 1 else 0
        split_ifs with hj; subst j; omega; exact huv j

/-- The global monomial ideal generated by the retained initial pieces. -/
def removed {r D : ℕ} (E : InitialExactData n r D) : Set (QModule.Monomial n) :=
  {v | ∃ (m : Fin (D + 1)) (u : OrderedExp n m.val),
    u ∈ leadingIndices (E.I m) ∧ ∀ i, (u.1 i : ℕ) ≤ v i}

private theorem removed_upper {r D : ℕ} (E : InitialExactData n r D) :
    QModule.UpperClosed (removed E) := by
  rintro u v ⟨m, w, hw, hwu⟩ huv
  exact ⟨m, w, hw, fun i => (hwu i).trans (huv i)⟩

private theorem removed_iff {r D m : ℕ} (E : InitialExactData n r D)
    (hm : m ≤ D) (v : OrderedExp n m) :
    (fun i => (v.1 i : ℕ)) ∈ removed E ↔ v ∈ leadingIndices (E.I ⟨m, by omega⟩) := by
  constructor
  · rintro ⟨l, u, hu, huv⟩
    exact leading_divides E hm u v huv hu
  · intro hv; exact ⟨⟨m, by omega⟩, v, hv, fun _ => le_rfl⟩


private theorem survivor_card {r D m : ℕ} (E : InitialExactData n r D) (hm : m ≤ D) :
    (QModule.survivors (QuinticExact78910.fullLayer n m) (removed E)).card =
      Module.finrank ℂ (HomogPoly (K := ℂ) n m ⧸ E.I ⟨m, by omega⟩) := by
  classical
  have he : QModule.survivors (QuinticExact78910.fullLayer n m) (removed E) =
      (Finset.univ \ leadingIndices (E.I ⟨m, by omega⟩)).image (fun u => fun i => (u.1 i : ℕ)) := by
    ext u
    constructor
    · intro hu
      obtain ⟨hd, hn⟩ := Finset.mem_filter.mp hu
      have hd := QuinticExact78910.mem_fullLayer.mp hd
      let v : OrderedExp n m := ⟨fun i => ⟨u i, by
        have := Finset.single_le_sum (fun j (_ : j ∈ Finset.univ) => Nat.zero_le (u j)) (Finset.mem_univ i)
        change u i ≤ QModule.degree u at this; omega⟩, hd⟩
      exact Finset.mem_image.mpr ⟨v, Finset.mem_sdiff.mpr ⟨Finset.mem_univ _,
        fun hv => hn ((removed_iff E hm v).mpr hv)⟩, rfl⟩
    · intro hu
      obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hu
      exact Finset.mem_filter.mpr ⟨QuinticExact78910.mem_fullLayer.mpr v.2,
        fun h => (Finset.mem_sdiff.mp hv).2 ((removed_iff E hm v).mp h)⟩
  rw [he, Finset.card_image_of_injective]
  · rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
      leadingMonomials_card_eq_finrank]
    have ht := (E.I ⟨m, by omega⟩).finrank_quotient_add_finrank
    have hv : Module.finrank ℂ (HomogPoly (K := ℂ) n m) = Fintype.card (OrderedExp n m) := by simp [HomogPoly]
    rw [hv] at ht
    exact (Nat.eq_sub_of_add_eq ht).symm
  · intro u v h; apply Subtype.ext; funext i; apply Fin.ext; exact congrFun h i

private theorem endpoint_card (hn₀ : 6 ≤ n) (hn : n ≤ 10) (m : ℕ) (hm : 2 ≤ m) :
    Nat.choose n 2 + n ≤ Fintype.card (OrderedExp n m) := by
  classical
  let diag (i : Fin n) : OrderedExp n 2 := addCoordinatePower i 2 ⟨fun _ => 0, by simp⟩
  let f : {u : ExpDeg n 2 // isSquarefreeExp u} ⊕ Fin n → OrderedExp n 2 :=
    Sum.elim (fun u => u.val) diag
  have hf : Function.Injective f := by
    intro x y h
    cases x with
    | inl u =>
      cases y with
      | inl v => exact congrArg Sum.inl (Subtype.ext h)
      | inr i =>
        have hh := u.property i
        have hv := congrArg (fun w : OrderedExp n 2 => (w.1 i : ℕ)) h
        simp [f, Sum.elim, diag, addCoordinatePower] at hv
        dsimp [isSquarefreeExp] at hh
        omega
    | inr i =>
      cases y with
      | inl u =>
        have hh := u.property i
        have hv := congrArg (fun w : OrderedExp n 2 => (w.1 i : ℕ)) h
        simp [f, Sum.elim, diag, addCoordinatePower] at hv
        dsimp [isSquarefreeExp] at hh
        omega
      | inr j =>
        have hv := congrArg (fun w : OrderedExp n 2 => (w.1 i : ℕ)) h
        by_cases hij : i = j
        · exact congrArg Sum.inr hij
        · simp [f, Sum.elim, diag, addCoordinatePower, hij] at hv
  have hq : Nat.choose n 2 + n ≤ Fintype.card (OrderedExp n 2) := by
    have hh := Fintype.card_le_of_injective f hf
    rw [Fintype.card_sum, Fintype.card_fin, Fintype.card_congr (squarefreeExpEquivKSub (by decide : 1 ≤ 2)), card_kSub] at hh
    exact hh
  exact hq.trans (Fintype.card_le_of_injective
    (fun u => (show 2 + (m - 2) = m by omega) ▸ addCoordinatePower ⟨0, by omega⟩ (m - 2) u)
    (by
      intro u v h
      have hh : addCoordinatePower (m := 2) ⟨0, by omega⟩ (m - 2) u =
          addCoordinatePower ⟨0, by omega⟩ (m - 2) v := by simpa using h
      exact (addCoordinatePower_strictMono _ _).injective hh))

/-- Cubic row generators in homogeneous coordinates. -/
def orderedArc (i j : Fin n) : OrderedExp n 3 :=
  mulExponent j (mulExponent i (mulExponent i ⟨fun _ => 0, by simp⟩))

private theorem row_removed (hn₀ : 6 ≤ n)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩) :
    ∀ i, i ≠ a → ∀ j, QuinticExact78910.arc i j ∈ removed E := by
  intro i hi j
  refine ⟨⟨3, by omega⟩, orderedArc i j, leadingIndices_mono inf_le_left (hrows i hi j), ?_⟩
  intro k
  simp only [orderedArc, mulExponent, Fin.val_zero, zero_add, QuinticExact78910.arc]
  split_ifs <;> omega

/-- Uniform degree-five preimages of the high-degree initial survivors. -/
public theorem survivor_degree_five_preimage (hn₀ : 6 ≤ n) (hn : n ≤ 10)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩)
    (v : OrderedExp n (5 + (n + 1))) (hv : v ∉ leadingIndices (E.I ⟨5 + (n + 1), by omega⟩)) :
    ∃ u : OrderedExp n 5, addCoordinatePower a (n + 1) u = v := by
  classical
  obtain ⟨w, hw, he⟩ := QuinticExact78910.small_endpoint_degree_five_preimage hn
    (removed E) (removed_upper E) a (row_removed hn₀ E a hrows)
    (by rw [survivor_card E (by omega)]; exact (E.hilbert_eq ⟨6, by omega⟩).le.trans (Nat.min_le_left _ _))
    (fun i => (v.1 i : ℕ)) (fun h => hv ((removed_iff E (by omega) v).mp h)) (by have := v.2; dsimp [QModule.degree]; omega)
  let u : OrderedExp n 5 := ⟨fun i => ⟨w i, by
    have := Finset.single_le_sum (fun j (_ : j ∈ Finset.univ) => Nat.zero_le (w j)) (Finset.mem_univ i)
    change w i ≤ QModule.degree w at this; omega⟩, hw⟩
  refine ⟨u, ?_⟩
  apply Subtype.ext; funext i; apply Fin.ext
  exact (he i).symm

/-- Fixed-cutoff colon pieces in all degrees through five. -/
noncomputable def colonFive (E : InitialExactData n (Nat.choose n 2 + n) (n + 6))
    (a : Fin n) (m : Fin 6) : Submodule ℂ (HomogPoly (K := ℂ) n m.val) :=
  (E.I ⟨m.val + (n + 6 - m.val), by omega⟩).comap
    (mulCoordinatePower a (n + 6 - m.val))

public theorem ideal_le_colonFive
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n) (m : Fin 6) :
    E.I ⟨m.val, by omega⟩ ≤ colonFive E a m := by
  intro p hp
  exact mulCoordinatePower_mem (m := m.val) E (by omega) a p hp (n + 6 - m.val) (by omega)


public theorem colonFive_survivors_ge (hn₀ : 6 ≤ n) (hn : n ≤ 10)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩) :
    Nat.choose n 2 + n ≤ (Finset.univ \ leadingIndices (colonFive E a 5)).card := by
  classical
  have hc : (Finset.univ \ leadingIndices (E.I ⟨5 + (n + 1), by omega⟩)).card = Nat.choose n 2 + n := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, leadingMonomials_card_eq_finrank]
    have hh := (E.I ⟨5 + (n + 1), by omega⟩).finrank_quotient_add_finrank
    have he := E.hilbert_eq ⟨5 + (n + 1), by omega⟩
    dsimp only at he hh
    rw [Nat.min_eq_left (endpoint_card hn₀ hn _ (by omega))] at he
    have hv : Module.finrank ℂ (HomogPoly (K := ℂ) n (5 + (n + 1))) = Fintype.card (OrderedExp n (5 + (n + 1))) := by simp [HomogPoly]
    rw [he, hv] at hh
    exact (Nat.eq_sub_of_add_eq hh).symm
  rw [← hc]
  apply Finset.card_le_card_of_surjOn (addCoordinatePower a (n + 1))
  intro v hv
  have hv := (Finset.mem_sdiff.mp hv).2
  obtain ⟨u, hu⟩ := survivor_degree_five_preimage hn₀ hn E a hrows v hv
  refine ⟨u, Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, ?_⟩, hu⟩
  intro hlead
  have h := leadingIndices_mulCoordinatePower a (n + 1) (colonFive E a 5)
    (E.I ⟨5 + (n + 1), by omega⟩) (fun p hp => by
      change mulCoordinatePower a (n + 6 - 5) p ∈ E.I ⟨5 + (n + 6 - 5), by omega⟩ at hp
      exact hp) hlead
  exact hv (hu ▸ h)

public theorem colonFive_eq (hn₀ : 6 ≤ n) (hn : n ≤ 10)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩) :
    colonFive E a 5 = E.I ⟨5, by omega⟩ := by
  have hc := colonFive_survivors_ge hn₀ hn E a hrows
  rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, leadingMonomials_card_eq_finrank] at hc
  have hi := (E.I ⟨5, by omega⟩).finrank_quotient_add_finrank
  have he := E.hilbert_eq ⟨5, by omega⟩
  dsimp only at he hi hc
  rw [Nat.min_eq_left (endpoint_card hn₀ hn _ (by omega))] at he
  have hv : Module.finrank ℂ (HomogPoly (K := ℂ) n 5) = Fintype.card (OrderedExp n 5) := by simp [HomogPoly]
  have hj := Submodule.finrank_le (colonFive E a 5)
  have hle := ideal_le_colonFive E a 5
  have hmono := Submodule.finrank_mono hle
  change Module.finrank ℂ (colonFive E a 5) ≤ Module.finrank ℂ (HomogPoly (K := ℂ) n 5) at hj
  rw [hv] at hj
  rw [he, hv] at hi
  have hc' : Nat.choose n 2 + n ≤ Fintype.card (OrderedExp n 5) - Module.finrank ℂ (colonFive E a 5) := hc
  have hi' : Nat.choose n 2 + n + Module.finrank ℂ (E.I ⟨5, by omega⟩) = Fintype.card (OrderedExp n 5) := hi
  have hm' : Module.finrank ℂ (E.I ⟨5, by omega⟩) ≤ Module.finrank ℂ (colonFive E a 5) := hmono
  have heq : Module.finrank ℂ (E.I ⟨5, by omega⟩) = Module.finrank ℂ (colonFive E a 5) := by omega

  exact (Submodule.eq_of_le_of_finrank_eq hle heq).symm

public theorem colonFive_codim (hn₀ : 6 ≤ n) (hn : n ≤ 10)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩) :
    Module.finrank ℂ (HomogPoly (K := ℂ) n 5 ⧸ colonFive E a 5) = Nat.choose n 2 + n := by
  rw [colonFive_eq hn₀ hn E a hrows]
  exact (E.hilbert_eq ⟨5, by omega⟩).trans (Nat.min_eq_left (endpoint_card hn₀ hn 5 (by omega)))


public theorem colonFive_apolar (hn₀ : 6 ≤ n) (hn : n ≤ 10)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩)
    (p : HomogPoly (K := ℂ) n 5) (hp : p ∈ colonFive E a 5)
    (β : OrderedExp n 0) : apolarPair p (esymm (Fin n) ℂ 5) β = 0 := by
  rw [colonFive_eq hn₀ hn E a hrows] at hp
  exact E.apolar ⟨5, by omega⟩ (by dsimp; omega) p hp β


private theorem colon_square_one (hn₀ : 6 ≤ n) (hn : n ≤ 10)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (p : HomogPoly (K := ℂ) n 1) :
    mulCoordinatePower a 2 p ∈ colonFive E a 3 ↔ p ∈ colonFive E a 1 := by
  interval_cases n
  · change mulCoordinatePower a 9 (mulCoordinatePower a 2 p) ∈ E.I ⟨12, by omega⟩ ↔ mulCoordinatePower a 11 p ∈ E.I ⟨12, by omega⟩
    simp only [mulCoordinatePower_succ, mulCoordinatePower_zero]
  · change mulCoordinatePower a 10 (mulCoordinatePower a 2 p) ∈ E.I ⟨13, by omega⟩ ↔ mulCoordinatePower a 12 p ∈ E.I ⟨13, by omega⟩
    simp only [mulCoordinatePower_succ, mulCoordinatePower_zero]
  · change mulCoordinatePower a 11 (mulCoordinatePower a 2 p) ∈ E.I ⟨14, by omega⟩ ↔ mulCoordinatePower a 13 p ∈ E.I ⟨14, by omega⟩
    simp only [mulCoordinatePower_succ, mulCoordinatePower_zero]
  · change mulCoordinatePower a 12 (mulCoordinatePower a 2 p) ∈ E.I ⟨15, by omega⟩ ↔ mulCoordinatePower a 14 p ∈ E.I ⟨15, by omega⟩
    simp only [mulCoordinatePower_succ, mulCoordinatePower_zero]
  · change mulCoordinatePower a 13 (mulCoordinatePower a 2 p) ∈ E.I ⟨16, by omega⟩ ↔ mulCoordinatePower a 15 p ∈ E.I ⟨16, by omega⟩
    simp only [mulCoordinatePower_succ, mulCoordinatePower_zero]

private theorem colon_square_three (hn₀ : 6 ≤ n) (hn : n ≤ 10)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (p : HomogPoly (K := ℂ) n 3) :
    mulCoordinatePower a 2 p ∈ colonFive E a 5 ↔ p ∈ colonFive E a 3 := by
  interval_cases n
  · change mulCoordinatePower a 7 (mulCoordinatePower a 2 p) ∈ E.I ⟨12, by omega⟩ ↔ mulCoordinatePower a 9 p ∈ E.I ⟨12, by omega⟩
    simp only [mulCoordinatePower_succ, mulCoordinatePower_zero]
  · change mulCoordinatePower a 8 (mulCoordinatePower a 2 p) ∈ E.I ⟨13, by omega⟩ ↔ mulCoordinatePower a 10 p ∈ E.I ⟨13, by omega⟩
    simp only [mulCoordinatePower_succ, mulCoordinatePower_zero]
  · change mulCoordinatePower a 9 (mulCoordinatePower a 2 p) ∈ E.I ⟨14, by omega⟩ ↔ mulCoordinatePower a 11 p ∈ E.I ⟨14, by omega⟩
    simp only [mulCoordinatePower_succ, mulCoordinatePower_zero]
  · change mulCoordinatePower a 10 (mulCoordinatePower a 2 p) ∈ E.I ⟨15, by omega⟩ ↔ mulCoordinatePower a 12 p ∈ E.I ⟨15, by omega⟩
    simp only [mulCoordinatePower_succ, mulCoordinatePower_zero]
  · change mulCoordinatePower a 11 (mulCoordinatePower a 2 p) ∈ E.I ⟨16, by omega⟩ ↔ mulCoordinatePower a 13 p ∈ E.I ⟨16, by omega⟩
    simp only [mulCoordinatePower_succ, mulCoordinatePower_zero]

private theorem mulCoordinate_commute {m : ℕ} (i j : Fin n) (p : HomogPoly (K := ℂ) n m) : mulCoordinate i (mulCoordinate j p) = mulCoordinate j (mulCoordinate i p) := by
  classical
  have he (u : OrderedExp n m) : mulExponent i (mulExponent j u) = mulExponent j (mulExponent i u) := by
    apply Subtype.ext; funext t; apply Fin.ext; simp only [mulExponent]; omega
  funext v; simp only [mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk]
  have hs (P : Prop) [Decidable P] (f : OrderedExp n m → ℂ) : (if P then ∑ u, f u else 0) = ∑ u, if P then f u else 0 := by
    split_ifs <;> simp
  simp_rw [hs]; rw [Finset.sum_comm]; conv_rhs => rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro u _; simp only [← ite_and]; rw [Finset.sum_eq_single (mulExponent j u), Finset.sum_eq_single (mulExponent i u)]
  · simp [he]
  · intro b _ hb; simp [Ne.symm hb]
  · simp
  · intro b _ hb; simp [Ne.symm hb]
  · simp
private theorem apolarPair_mulCoordinate {m q : ℕ} (i : Fin n) (p : HomogPoly (K := ℂ) n m) (F : MvPolynomial (Fin n) ℂ) (β : OrderedExp n q) : apolarPair (mulCoordinate i p) F β = apolarPair p F (mulExponent i β) := by
  classical
  simp only [apolarPair, mulCoordinate, LinearMap.coe_mk, AddHom.coe_mk, Finset.sum_mul, ite_mul, zero_mul]; rw [Finset.sum_comm]; simp only [Finset.sum_ite_eq, Finset.mem_univ, ite_true]; apply Finset.sum_congr rfl; intro α _
  have he : expDegToFinsupp (mulExponent i α) + expDegToFinsupp β = expDegToFinsupp α + expDegToFinsupp (mulExponent i β) := by
    ext j; change ((α.1 j : ℕ) + if j = i then 1 else 0) + (β.1 j : ℕ) = (α.1 j : ℕ) + ((β.1 j : ℕ) + if j = i then 1 else 0); omega
  rw [he]; congr 2; apply Finset.prod_congr rfl; intro j _; congr 2; simp only [mulExponent]; omega


set_option maxHeartbeats 200000 in
private theorem colonFive_lift
    (hn₀ : 6 ≤ n) (hn : n ≤ 10)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (m : Fin 6) (p : HomogPoly (K := ℂ) n m.val) :
    p ∈ colonFive E a m ↔
      ((show m.val + (5 - m.val) = 5 by omega) ▸ mulCoordinatePower a (5 - m.val) p : HomogPoly (K := ℂ) n 5) ∈ colonFive E a 5 := by
  change mulCoordinatePower a (n + 6 - m.val) p ∈ E.I ⟨m.val + (n + 6 - m.val), by omega⟩ ↔
    mulCoordinatePower a (n + 6 - 5)
      ((show m.val + (5 - m.val) = 5 by omega) ▸ mulCoordinatePower a (5 - m.val) p : HomogPoly (K := ℂ) n 5) ∈
      E.I ⟨5 + (n + 6 - 5), by omega⟩
  interval_cases n <;> fin_cases m <;>
    simp only [Nat.reduceSub, mulCoordinatePower_succ, mulCoordinatePower_zero]

set_option maxHeartbeats 1000000 in
/-- The colon pieces form a graded ideal through degree five. -/
public theorem colonFive_graded (hn₀ : 6 ≤ n) (hn : n ≤ 10)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩) :
    IsGradedIdeal (colonFive E a) := by
  intro m hm i p hp
  fin_cases m
  · have hp5 : mulCoordinatePower a 5 p ∈ E.I ⟨5, by omega⟩ := by
      rw [← colonFive_eq hn₀ hn E a hrows]
      exact (colonFive_lift hn₀ hn E a ⟨0, by decide⟩ p).mp hp
    have h6 := E.graded ⟨5, by omega⟩ (by dsimp; omega) i _ hp5
    have hD := mulCoordinatePower_mem E (by omega : 6 ≤ n + 6) a _ h6 n (by omega)
    change mulCoordinatePower a (n + 6 - 1) (mulCoordinate i p) ∈
      E.I ⟨1 + (n + 6 - 1), by omega⟩
    interval_cases n <;> simpa only [mulCoordinatePower_succ, mulCoordinatePower_zero,
      mulCoordinate_commute a] using hD
  · have hp5 : mulCoordinatePower a 4 p ∈ E.I ⟨5, by omega⟩ := by
      rw [← colonFive_eq hn₀ hn E a hrows]
      exact (colonFive_lift hn₀ hn E a ⟨1, by decide⟩ p).mp hp
    have h6 := E.graded ⟨5, by omega⟩ (by dsimp; omega) i _ hp5
    have hD := mulCoordinatePower_mem E (by omega : 6 ≤ n + 6) a _ h6 n (by omega)
    change mulCoordinatePower a (n + 6 - 2) (mulCoordinate i p) ∈
      E.I ⟨2 + (n + 6 - 2), by omega⟩
    interval_cases n <;> simpa only [mulCoordinatePower_succ, mulCoordinatePower_zero,
      mulCoordinate_commute a] using hD
  · have hp5 : mulCoordinatePower a 3 p ∈ E.I ⟨5, by omega⟩ := by
      rw [← colonFive_eq hn₀ hn E a hrows]
      exact (colonFive_lift hn₀ hn E a ⟨2, by decide⟩ p).mp hp
    have h6 := E.graded ⟨5, by omega⟩ (by dsimp; omega) i _ hp5
    have hD := mulCoordinatePower_mem E (by omega : 6 ≤ n + 6) a _ h6 n (by omega)
    change mulCoordinatePower a (n + 6 - 3) (mulCoordinate i p) ∈
      E.I ⟨3 + (n + 6 - 3), by omega⟩
    interval_cases n <;> simpa only [mulCoordinatePower_succ, mulCoordinatePower_zero,
      mulCoordinate_commute a] using hD
  · have hp5 : mulCoordinatePower a 2 p ∈ E.I ⟨5, by omega⟩ := by
      rw [← colonFive_eq hn₀ hn E a hrows]
      exact (colonFive_lift hn₀ hn E a ⟨3, by decide⟩ p).mp hp
    have h6 := E.graded ⟨5, by omega⟩ (by dsimp; omega) i _ hp5
    have hD := mulCoordinatePower_mem E (by omega : 6 ≤ n + 6) a _ h6 n (by omega)
    change mulCoordinatePower a (n + 6 - 4) (mulCoordinate i p) ∈
      E.I ⟨4 + (n + 6 - 4), by omega⟩
    interval_cases n <;> simpa only [mulCoordinatePower_succ, mulCoordinatePower_zero,
      mulCoordinate_commute a] using hD
  · have hp5 : mulCoordinatePower a 1 p ∈ E.I ⟨5, by omega⟩ := by
      rw [← colonFive_eq hn₀ hn E a hrows]
      exact (colonFive_lift hn₀ hn E a ⟨4, by decide⟩ p).mp hp
    have h6 := E.graded ⟨5, by omega⟩ (by dsimp; omega) i _ hp5
    have hD := mulCoordinatePower_mem E (by omega : 6 ≤ n + 6) a _ h6 n (by omega)
    change mulCoordinatePower a (n + 6 - 5) (mulCoordinate i p) ∈
      E.I ⟨5 + (n + 6 - 5), by omega⟩
    interval_cases n <;> simpa only [mulCoordinatePower_succ, mulCoordinatePower_zero,
      mulCoordinate_commute a] using hD
  · norm_num at hm

private theorem exponent_predecessor {q : ℕ} (β : OrderedExp n (q + 1)) :
    ∃ (i : Fin n) (γ : OrderedExp n q), mulExponent i γ = β := by
  classical
  obtain ⟨i, hi⟩ : ∃ i, 1 ≤ (β.1 i : ℕ) := by
    by_contra h
    have hz : ∀ i, (β.1 i : ℕ) = 0 := by intro i; have := not_exists.mp h i; omega
    have hd := β.2; simp only [hz, Finset.sum_const_zero] at hd; omega
  have hd : (∑ j, ((β.1 j : ℕ) - if j = i then 1 else 0)) = q := by
    rw [Finset.sum_tsub_distrib _ (by intro j _; split_ifs with hj; subst j; exact hi; omega)]
    simp [β.2]
  let γ : OrderedExp n q := ⟨fun j => ⟨(β.1 j : ℕ) - if j = i then 1 else 0, by
    have := Finset.single_le_sum (fun t (_ : t ∈ Finset.univ) =>
      Nat.zero_le ((β.1 t : ℕ) - if t = i then 1 else 0)) (Finset.mem_univ j)
    rw [hd] at this; omega⟩, hd⟩
  refine ⟨i, γ, ?_⟩
  apply Subtype.ext; funext j; apply Fin.ext
  change (β.1 j : ℕ) - (if j = i then 1 else 0) + (if j = i then 1 else 0) = _
  split_ifs with hj; subst j; omega; omega

/-- Every colon piece through degree five annihilates the quintic. -/
public theorem colonFive_apolar_all (hn₀ : 6 ≤ n) (hn : n ≤ 10)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩)
    (m : Fin 6) (p : HomogPoly (K := ℂ) n m.val) (hp : p ∈ colonFive E a m)
    (β : OrderedExp n (5 - m.val)) : apolarPair p (esymm (Fin n) ℂ 5) β = 0 := by
  have aux : ∀ q m (hm : m ≤ 5) (_hmq : m + q = 5)
      (p : HomogPoly (K := ℂ) n m), p ∈ colonFive E a ⟨m, by omega⟩ →
      ∀ β : OrderedExp n q, apolarPair p (esymm (Fin n) ℂ 5) β = 0 := by
    intro q
    induction q with
    | zero =>
      intro m hm hmq p hp β
      have he : m = 5 := by omega
      subst m
      exact colonFive_apolar hn₀ hn E a hrows p hp β
    | succ q ih =>
      intro m hm hmq p hp β
      obtain ⟨i, γ, rfl⟩ := exponent_predecessor β
      have hmul := colonFive_graded hn₀ hn E a hrows ⟨m, by omega⟩ (by dsimp; omega) i p hp
      have hz := ih (m + 1) (by omega) (by omega) (mulCoordinate i p) hmul γ
      simpa only [apolarPair_mulCoordinate] using hz
  exact aux (5 - m.val) m.val (by omega) (by omega) p hp β

private theorem regular_quadric_dimension {V W : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (f : V →ₗ[ℂ] W) (hf : Function.Injective f) (T P : Submodule ℂ W) (hP : T ⊔ LinearMap.range f ≤ P) : Module.finrank ℂ (V ⧸ T.comap f) + Module.finrank ℂ (W ⧸ P) ≤ Module.finrank ℂ (W ⧸ T) := by
  have hm := LinearMap.finrank_range_of_inj (f := f.comp (T.comap f).subtype) (hf.comp (T.comap f).injective_subtype); rw [LinearMap.range_comp, Submodule.range_subtype, Submodule.map_comap_eq] at hm; have hr := LinearMap.finrank_range_of_inj hf; have hs := Submodule.finrank_sup_add_finrank_inf_eq T (LinearMap.range f); have hp := Submodule.finrank_mono hP
  have ht := T.finrank_quotient_add_finrank; have hq := P.finrank_quotient_add_finrank; have hu := (T.comap f).finrank_quotient_add_finrank; rw [inf_comm] at hm; omega
section
set_option allowUnsafeReducibility true in
attribute [local reducible] OrderedExp
private theorem quintic_entry {m q : ℕ} (hmq : m + q = 5) (α : OrderedExp n m) (β : OrderedExp n q) : (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) * (esymm (Fin n) ℂ 5).coeff (expDegToFinsupp α + expDegToFinsupp β) = if ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1 then 1 else 0 := by
  rw [coeff_esymm_eq]
  have hs : (∑ i : Fin n, ((α.1 i : ℕ) + (β.1 i : ℕ))) = 5 := by
    rw [Finset.sum_add_distrib, α.2, β.2, hmq]
  simp only [Finsupp.add_apply, expDegToFinsupp_apply, hs, true_and]; by_cases h : ∀ i, (α.1 i : ℕ) + (β.1 i : ℕ) ≤ 1
  · have hp : (∏ i : Fin n, (((α.1 i : ℕ) + (β.1 i : ℕ)).factorial : ℂ)) = 1 := by
      apply Finset.prod_eq_one; intro i _; rcases Nat.le_one_iff_eq_zero_or_eq_one.mp (h i) with hi | hi <;> simp [hi]
    simp only [ite_eq_left h, hp, mul_one]
  · simp only [ite_eq_right h, mul_zero]
end

private theorem power_square_mem_Q {m : ℕ} (a : Fin n) (p : HomogPoly (K := ℂ) n m) : mulCoordinatePower a 2 p ∈ Q (K := ℂ) n (m + 2) := by
  classical
  intro v hv; simp only [mulCoordinatePower, LinearMap.coe_mk, AddHom.coe_mk]; apply Finset.sum_eq_zero; intro u _; split_ifs with he
  · subst v
    have hs : isSquarefreeExp (addCoordinatePower a 2 u) := by
      simpa only [Q_monoms, Finset.mem_filter, Finset.mem_univ, true_and, not_not] using hv
    have ha := hs a; change (u.1 a : ℕ) + (if a = a then 2 else 0) ≤ 1 at ha; simp at ha
  · rfl
private theorem square_apolar {m q : ℕ} (hmq : m + q = 5) (p : HomogPoly (K := ℂ) n m) (hp : p ∈ Q (K := ℂ) n m) (β : OrderedExp n q) : apolarPair p (esymm (Fin n) ℂ 5) β = 0 := by
  classical
  unfold apolarPair; apply Finset.sum_eq_zero; intro α _; rw [quintic_entry hmq]; split_ifs with h
  · have hs : isSquarefreeExp α := fun i => by have := h i; omega
    have hn : α ∉ Q_monoms n m := by simp [Q_monoms, hs]
    simp [hp α hn]
  · simp


/-- A squarefree test monomial, including degree zero. -/
private def sfExp {d : ℕ} (S : KSub n d) : OrderedExp n d :=
  ⟨fun i => ⟨if i ∈ S.1 then 1 else 0, by
    split_ifs with hi
    · have := Finset.card_pos.mpr ⟨i, hi⟩; rw [S.2] at this; omega
    · omega⟩, by simp [S.2]⟩

private noncomputable def testMatrix (n d t : ℕ) : Matrix (KSub n t) (OrderedExp n d) ℂ :=
  fun U α => (∏ i, (((α.1 i : ℕ) + ((sfExp U).1 i : ℕ)).factorial : ℂ)) *
    (esymm (Fin n) ℂ 5).coeff (expDegToFinsupp α + expDegToFinsupp (sfExp U))

private noncomputable def apolarTests (n d t : ℕ) : Submodule ℂ (HomogPoly (K := ℂ) n d) :=
  (testMatrix n d t).mulVecLin.ker

private theorem mem_apolarTests {d t : ℕ} (p : HomogPoly (K := ℂ) n d) :
    p ∈ apolarTests n d t ↔ ∀ U : KSub n t, apolarPair p (esymm (Fin n) ℂ 5) (sfExp U) = 0 := by
  constructor
  · intro hp U
    have hh := congrFun (show (testMatrix n d t).mulVecLin p = 0 from hp) U
    change (∑ α : OrderedExp n d, testMatrix n d t U α * p α) = 0 at hh
    unfold apolarPair
    convert hh using 1
    apply Finset.sum_congr
    · ext α; simp
    · intro α _; exact mul_comm _ _
  · intro hp
    ext U
    have hh := hp U
    unfold apolarPair at hh
    change (∑ α : OrderedExp n d, testMatrix n d t U α * p α) = 0
    convert hh using 1
    apply Finset.sum_congr
    · ext α; simp
    · intro α _; exact mul_comm _ _

private theorem testMatrix_submatrix {d t : ℕ} (hdt : d + t = 5) :
    (testMatrix n d t).submatrix id sfExp = squarefreeDisjointMatrix n d t := by
  classical
  ext U S
  change testMatrix n d t U (sfExp S) = if Disjoint S.1 U.1 then 1 else 0
  rw [show testMatrix n d t U (sfExp S) =
      if ∀ i, ((sfExp S).1 i : ℕ) + ((sfExp U).1 i : ℕ) ≤ 1 then 1 else 0 from quintic_entry hdt _ _]
  congr 1
  apply propext
  rw [Finset.disjoint_left]
  simp only [sfExp]
  constructor
  · intro h i hi hui; have := h i; simp [hi, hui] at this
  · intro h i; by_cases hi : i ∈ S.1 <;> by_cases hui : i ∈ U.1 <;> simp_all

private theorem apolarTests_codim {d t : ℕ} (hdt : d + t = 5) (hn : 5 ≤ n) :
    Nat.choose n (min d t) ≤ Module.finrank ℂ
      (HomogPoly (K := ℂ) n d ⧸ apolarTests n d t) := by
  classical
  have hr : (squarefreeDisjointMatrix n d t).rank ≤ (testMatrix n d t).rank := by
    rw [← testMatrix_submatrix hdt]
    exact Matrix.rank_submatrix_le _ _ _
  have hq : Module.finrank ℂ (HomogPoly (K := ℂ) n d ⧸ apolarTests n d t) =
      (testMatrix n d t).rank :=
    LinearEquiv.finrank_eq (testMatrix n d t).mulVecLin.quotKerEquivRange
  rw [hq]
  by_cases htd : t ≤ d
  · rw [Nat.min_eq_right htd, squarefreeDisjointMatrix_rank htd (by omega)] at *
    exact hr
  · have he : (squarefreeDisjointMatrix n d t).transpose = squarefreeDisjointMatrix n t d := by
      ext S U; simp [squarefreeDisjointMatrix, disjoint_comm]
    have hh := squarefreeDisjointMatrix_rank (n := n) (d := t) (t := d) (by omega) (by omega)
    rw [← he, Matrix.rank_transpose] at hh
    rw [Nat.min_eq_left (by omega), ← hh]
    exact hr

private theorem colon_three_le_tests (hn₀ : 6 ≤ n) (hn : n ≤ 10)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩) :
    colonFive E a 3 ≤ apolarTests n 3 2 := by
  intro p hp
  exact (mem_apolarTests p).mpr (fun U => colonFive_apolar_all hn₀ hn E a hrows 3 p hp (sfExp U))

private theorem colon_one_le_tests (hn₀ : 6 ≤ n) (hn : n ≤ 10)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩) :
    colonFive E a 1 ≤ apolarTests n 1 4 := by
  intro p hp
  exact (mem_apolarTests p).mpr (fun U => colonFive_apolar_all hn₀ hn E a hrows 1 p hp (sfExp U))

private theorem square_le_tests {m t : ℕ} (hmt : m + 2 + t = 5) (a : Fin n) :
    LinearMap.range (mulCoordinatePower (m := m) a 2) ≤ apolarTests n (m + 2) t := by
  rintro _ ⟨p, rfl⟩
  rw [mem_apolarTests]
  intro U
  exact square_apolar hmt _ (power_square_mem_Q a p) _

/-- Full-row removal forces the odd Hilbert sum to exceed the exact length. -/
public theorem false_of_other_rows_removed_small_quintic (hn₀ : 6 ≤ n) (hn : n ≤ 10)
    (E : InitialExactData n (Nat.choose n 2 + n) (n + 6)) (a : Fin n)
    (hrows : ∀ i, i ≠ a → ∀ j, orderedArc i j ∈ E.L ⟨3, by omega⟩) : False := by
  classical
  let J := colonFive E a
  let h (m : Fin 6) := Module.finrank ℂ (HomogPoly (K := ℂ) n m.val ⧸ J m)
  have h5 : h 5 = Nat.choose n 2 + n := colonFive_codim hn₀ hn E a hrows
  have h1 : n ≤ h 1 := by
    have hc := apolarTests_codim (n := n) (d := 1) (t := 4) (by decide) (by omega)
    have hm := Submodule.finrank_mono (colon_one_le_tests hn₀ hn E a hrows)
    have hj := (J 1).finrank_quotient_add_finrank
    have ht := (apolarTests n 1 4).finrank_quotient_add_finrank
    have hc' : n ≤ Module.finrank ℂ (HomogPoly (K := ℂ) n 1 ⧸ apolarTests n 1 4) := by simpa using hc
    change h 1 + Module.finrank ℂ (J 1) = Module.finrank ℂ (HomogPoly (K := ℂ) n 1) at hj
    change Module.finrank ℂ (J 1) ≤ Module.finrank ℂ (apolarTests n 1 4) at hm
    omega
  have hs3 : J 3 ⊔ LinearMap.range (mulCoordinatePower (m := 1) a 2) ≤ apolarTests n 3 2 :=
    sup_le (colon_three_le_tests hn₀ hn E a hrows) (square_le_tests (by decide) a)
  have hd3 := regular_quadric_dimension (mulCoordinatePower (m := 1) a 2)
    (mulCoordinatePower_injective a 2) (J 3) (apolarTests n 3 2) hs3
  have hc3 : (J 3).comap (mulCoordinatePower (m := 1) a 2) = J 1 := by
    ext p; exact colon_square_one hn₀ hn E a p
  rw [hc3] at hd3
  have hr3 := apolarTests_codim (n := n) (d := 3) (t := 2) (by decide) (by omega)
  have h3 : h 1 + Nat.choose n 2 ≤ h 3 := by exact (Nat.add_le_add_left hr3 _).trans hd3
  have hs5 : J 5 ⊔ LinearMap.range (mulCoordinatePower (m := 3) a 2) ≤ apolarTests n 5 0 := by
    apply sup_le
    · intro p hp; rw [mem_apolarTests]; intro U
      exact colonFive_apolar hn₀ hn E a hrows p hp _
    · exact square_le_tests (by decide) a
  have hd5 := regular_quadric_dimension (mulCoordinatePower (m := 3) a 2)
    (mulCoordinatePower_injective a 2) (J 5) (apolarTests n 5 0) hs5
  have hc5 : (J 5).comap (mulCoordinatePower (m := 3) a 2) = J 3 := by
    ext p; exact colon_square_three hn₀ hn E a p
  rw [hc5] at hd5
  have hr5 := apolarTests_codim (n := n) (d := 5) (t := 0) (by decide) (by omega)
  change h 3 + Module.finrank ℂ (HomogPoly (K := ℂ) n 5 ⧸ apolarTests n 5 0) ≤ h 5 at hd5
  have hr5' : 1 ≤ Module.finrank ℂ (HomogPoly (K := ℂ) n 5 ⧸ apolarTests n 5 0) := by simpa using hr5
  have h35 : h 3 + 1 ≤ h 5 := by omega
  omega




end WaringEsymm4.QuinticExact78910Colon
