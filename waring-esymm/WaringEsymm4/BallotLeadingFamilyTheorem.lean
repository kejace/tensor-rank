module

public import WaringEsymm4.BallotLeadingFamily
public import WaringEsymm4.BorderApolarityExactHilbert
public import WaringEsymm4.KneserDisjointness

/-!
# Ballot families in the strictly high-degree range

Ranks are zero-based, as in `BallotLeadingFamily`. The shadow statement uses
exactly the audited strict inequality `D < 2 * d`.
-/

@[expose] public section
namespace WaringEsymm4

private def ballotSets (n k d : ℕ) : Finset (Finset (Fin n)) :=
  (Finset.univ.powersetCard d).filter fun S =>
    ∀ a ∈ S, a.val + 1 ≤ k + 2 * (S.filter fun b => b < a).card

private theorem mem_ballotSets {n k d : ℕ} {S : Finset (Fin n)} :
    S ∈ ballotSets n k d ↔ S.card = d ∧
      ∀ a ∈ S, a.val + 1 ≤ k + 2 * (S.filter fun b => b < a).card := by
  simp [ballotSets]

private theorem succ_rank {n : ℕ} (T : Finset (Fin n)) (a : Fin n) :
    ((T.image Fin.succ).filter fun b => b < a.succ).card =
      (T.filter fun b => b < a).card := by
  classical
  rw [Finset.filter_image]
  simp only [Fin.succ_lt_succ_iff]
  exact Finset.card_image_of_injective _ (Fin.succ_injective _)

private theorem insert_succ_rank {n : ℕ} (T : Finset (Fin n)) (a : Fin n) :
    ((insert 0 (T.image Fin.succ)).filter fun b => b < a.succ).card =
      (T.filter fun b => b < a).card + 1 := by
  classical
  rw [Finset.filter_insert]
  simp only [Fin.succ_pos, ↓reduceIte]
  rw [Finset.card_insert_of_notMem]
  · rw [succ_rank]
  · simp

private theorem ballotSets_succ {n k d : ℕ} (T : Finset (Fin n)) :
    T.image Fin.succ ∈ ballotSets (n + 1) (k + 1) d ↔
      T ∈ ballotSets n k d := by
  classical
  rw [mem_ballotSets, mem_ballotSets, Finset.card_image_of_injective _ (Fin.succ_injective _)]
  simp only [Finset.forall_mem_image, succ_rank, Fin.val_succ]
  constructor <;> rintro ⟨hc, hb⟩ <;> refine ⟨hc, fun a ha => ?_⟩
  · have := @hb a ha
    omega
  · have := hb a ha
    omega

private theorem ballotSets_insert_succ {n k d : ℕ} (T : Finset (Fin n)) :
    insert 0 (T.image Fin.succ) ∈ ballotSets (n + 1) (k + 1) (d + 1) ↔
      T ∈ ballotSets n (k + 2) d := by
  classical
  have hz : (0 : Fin (n + 1)) ∉ T.image Fin.succ := by simp
  rw [mem_ballotSets, mem_ballotSets, Finset.card_insert_of_notMem hz,
    Finset.card_image_of_injective _ (Fin.succ_injective _)]
  constructor
  · rintro ⟨hc, hb⟩
    refine ⟨by omega, fun a ha => ?_⟩
    have := hb a.succ (Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨a, ha, rfl⟩))
    rw [insert_succ_rank] at this
    simp only [Fin.val_succ] at this
    omega
  · rintro ⟨hc, hb⟩
    refine ⟨by omega, ?_⟩
    intro a ha
    rcases Finset.mem_insert.mp ha with rfl | ha
    · simp
    · obtain ⟨a, haT, rfl⟩ := Finset.mem_image.mp ha
      rw [insert_succ_rank]
      have := hb a haT
      simp only [Fin.val_succ]
      omega

private def dropZero {n : ℕ} (S : Finset (Fin (n + 1))) : Finset (Fin n) :=
  Finset.univ.filter fun a => a.succ ∈ S

private theorem image_dropZero {n : ℕ} (S : Finset (Fin (n + 1))) :
    (dropZero S).image Fin.succ = S.erase 0 := by
  classical
  ext a
  refine Fin.cases ?_ (fun b => ?_) a
  · simp
  · simp [dropZero]

private theorem ballotSets_recurrence (n k d : ℕ) :
    (ballotSets (n + 1) (k + 1) (d + 1)).card =
      (ballotSets n (k + 2) d).card + (ballotSets n k (d + 1)).card := by
  classical
  let f : Finset (Fin n) → Finset (Fin (n + 1)) := fun T => insert 0 (T.image Fin.succ)
  let g : Finset (Fin n) → Finset (Fin (n + 1)) := fun T => T.image Fin.succ
  have hg : Function.Injective g := Finset.image_injective (Fin.succ_injective n)
  have hf : Function.Injective f := by
    intro A B h
    apply hg
    have he := congrArg (fun S => S.erase 0) h
    simpa [f, g] using he
  have heq : ballotSets (n + 1) (k + 1) (d + 1) =
      ((ballotSets n (k + 2) d).image f) ∪ ((ballotSets n k (d + 1)).image g) := by
    ext S
    constructor
    · intro hS
      by_cases hz : 0 ∈ S
      · have he : f (dropZero S) = S := by
          simp [f, image_dropZero, Finset.insert_erase hz]
        apply Finset.mem_union_left
        exact Finset.mem_image.mpr ⟨dropZero S,
          (ballotSets_insert_succ _).mp (by change f (dropZero S) ∈ _; rw [he]; exact hS), he⟩
      · have he : g (dropZero S) = S := by
          simp [g, image_dropZero, Finset.erase_eq_of_notMem hz]
        apply Finset.mem_union_right
        exact Finset.mem_image.mpr ⟨dropZero S,
          (ballotSets_succ _).mp (by change g (dropZero S) ∈ _; rw [he]; exact hS), he⟩
    · intro hS
      rcases Finset.mem_union.mp hS with hS | hS
      · obtain ⟨T, hT, rfl⟩ := Finset.mem_image.mp hS
        exact (ballotSets_insert_succ _).mpr hT
      · obtain ⟨T, hT, rfl⟩ := Finset.mem_image.mp hS
        exact (ballotSets_succ _).mpr hT
  have hdisj : Disjoint ((ballotSets n (k + 2) d).image f)
      ((ballotSets n k (d + 1)).image g) := by
    apply Finset.disjoint_left.mpr
    intro S hS hS'
    obtain ⟨A, _, hA⟩ := Finset.mem_image.mp hS
    obtain ⟨B, _, hB⟩ := Finset.mem_image.mp hS'
    have hz : (0 : Fin (n + 1)) ∈ f A := by simp [f]
    rw [hA, ← hB] at hz
    simp [g] at hz
  rw [heq, Finset.card_union_of_disjoint hdisj,
    Finset.card_image_of_injective _ hf, Finset.card_image_of_injective _ hg]

private theorem ballotSets_zero_slack (n d : ℕ) (hd : 0 < d) :
    ballotSets n 0 d = ∅ := by
  classical
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro S hS
  obtain ⟨hc, hb⟩ := mem_ballotSets.mp hS
  have hne : S.Nonempty := Finset.card_pos.mp (by omega)
  let a := S.min' hne
  have ha : a ∈ S := Finset.min'_mem S hne
  have hf : (S.filter fun b => b < a) = ∅ := by
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro b hb
    obtain ⟨hbS, hba⟩ := Finset.mem_filter.mp hb
    exact (not_lt_of_ge (Finset.min'_le S b hbS)) hba
  have := hb a ha
  simp [hf] at this

private theorem ballotSets_card_add (n k d : ℕ) (h : n < 2 * d + k) :
    (ballotSets n k d).card + Nat.choose n (d + k) = Nat.choose n d := by
  classical
  induction n generalizing k d with
  | zero =>
    cases d with
    | zero =>
      have hk : 0 < k := by omega
      simp [ballotSets, Nat.choose_eq_zero_of_lt hk]
    | succ d =>
      have hk : 0 < d + 1 + k := by omega
      simp [ballotSets, Nat.choose_eq_zero_of_lt hk]
  | succ n ih =>
    cases k with
    | zero =>
      have hd : 0 < d := by omega
      rw [ballotSets_zero_slack _ _ hd]
      simp
    | succ k =>
      cases d with
      | zero =>
        have hk : n + 1 < k + 1 := by omega
        simp [ballotSets, Finset.filter_singleton, Nat.choose_eq_zero_of_lt hk]
      | succ d =>
        rw [ballotSets_recurrence]
        have h₁ := ih (k + 2) d (by omega)
        have h₂ := ih k (d + 1) (by omega)
        have he : d + 1 + (k + 1) = (d + k + 1) + 1 := by omega
        rw [he, Nat.choose_succ_succ, Nat.choose_succ_succ]
        have he₁ : d + (k + 2) = d + k + 1 + 1 := by omega
        have he₂ : d + 1 + k = d + k + 1 := by omega
        rw [he₁] at h₁
        rw [he₂] at h₂
        simp only [Nat.succ_eq_add_one] at *
        omega

/-- Exact reflection/Pascal count with the audited strict hypotheses. -/
public theorem ballotFamily_card {n D d : ℕ}
    (hhigh : D < 2 * d) (hdegree : d ≤ D) (hDn : D ≤ n) :
    (ballotFamily n D d).card = Nat.choose n d - Nat.choose n (D - d) := by
  have h := ballotSets_card_add n (n - D) d (by omega)
  have hsym : Nat.choose n (d + (n - D)) = Nat.choose n (D - d) := by
    have hle : d + (n - D) ≤ n := by omega
    rw [← Nat.choose_symm hle]
    congr 1
    omega
  rw [hsym] at h
  change (ballotSets n (n - D) d).card = _
  omega

private theorem ballot_rank_mono {n : ℕ} {T S : Finset (Fin n)}
    (h : T ⊆ S) (a : Fin n) :
    (T.filter fun b => b < a).card ≤ (S.filter fun b => b < a).card :=
  Finset.card_le_card (Finset.filter_subset_filter _ h)

/-- Adding an index preserves the ballot condition in the strictly high-degree range. -/
public theorem ballotFamily_insert {n D d : ℕ} (hhigh : D < 2 * d)
    (hDn : D ≤ n) {T : Finset (Fin n)} (hT : T ∈ ballotFamily n D d)
    {x : Fin n} (hx : x ∉ T) : insert x T ∈ ballotFamily n D (d + 1) := by
  classical
  obtain ⟨hcard, hballot⟩ := mem_ballotFamily.mp hT
  apply mem_ballotFamily.mpr
  refine ⟨by simp [hx, hcard], ?_⟩
  intro a ha
  by_cases haT : a ∈ T
  · have := hballot a haT
    have := ballot_rank_mono (Finset.subset_insert x T) a
    omega
  · have hax : a = x := (Finset.mem_insert.mp ha).resolve_right haT
    subst a
    let U := T.filter fun b => x < b
    by_cases hU : U.Nonempty
    · let b := U.min' hU
      have hbU : b ∈ U := Finset.min'_mem U hU
      obtain ⟨hbT, hxb⟩ := Finset.mem_filter.mp hbU
      have hrank : (T.filter fun c => c < b) ⊆
          ((insert x T).filter fun c => c < x) := by
        intro c hc
        obtain ⟨hcT, hcb⟩ := Finset.mem_filter.mp hc
        have hcx : c < x := by
          by_contra hn
          have hxc : x < c := lt_of_le_of_ne (le_of_not_gt hn) (by
            intro heq
            exact hx (heq ▸ hcT))
          have hbc := Finset.min'_le U c (Finset.mem_filter.mpr ⟨hcT, hxc⟩)
          exact (not_le_of_gt hcb) hbc
        exact Finset.mem_filter.mpr ⟨Finset.mem_insert_of_mem hcT, hcx⟩
      have := Finset.card_le_card hrank
      have := hballot b hbT
      have : x.val < b.val := hxb
      omega
    · have hrank : T ⊆ (insert x T).filter fun c => c < x := by
        intro c hc
        have hcx : c < x := by
          by_contra hn
          have hxc : x < c := lt_of_le_of_ne (le_of_not_gt hn) (by
            intro heq
            exact hx (heq ▸ hc))
          exact hU ⟨c, Finset.mem_filter.mpr ⟨hc, hxc⟩⟩
        exact Finset.mem_filter.mpr ⟨Finset.mem_insert_of_mem hc, hcx⟩
      have := Finset.card_le_card hrank
      have := x.isLt
      omega

/-- Deleting the largest index leaves the ranks of all remaining indices unchanged. -/
public theorem ballotFamily_erase_max {n D d : ℕ} {S : Finset (Fin n)}
    (hS : S ∈ ballotFamily n D (d + 1)) :
    ∃ T ∈ ballotFamily n D d, T ⊆ S := by
  classical
  obtain ⟨hcard, hballot⟩ := mem_ballotFamily.mp hS
  have hne : S.Nonempty := Finset.card_pos.mp (by omega)
  let x := S.max' hne
  have hx : x ∈ S := Finset.max'_mem S hne
  refine ⟨S.erase x, mem_ballotFamily.mpr ⟨?_, ?_⟩, Finset.erase_subset _ _⟩
  · rw [Finset.card_erase_of_mem hx, hcard]
    omega
  · intro a ha
    obtain ⟨hax, haS⟩ := Finset.mem_erase.mp ha
    have hrank : ((S.erase x).filter fun b => b < a) =
        S.filter fun b => b < a := by
      ext b
      simp only [Finset.mem_filter, Finset.mem_erase]
      constructor
      · tauto
      · rintro ⟨hb, hba⟩
        refine ⟨⟨?_, hb⟩, hba⟩
        intro hbx
        have := Finset.le_max' S a haS
        subst b
        exact (not_lt_of_ge this) hba
    rw [hrank]
    exact hballot a haS

/-- The next ballot family is exactly the full upper shadow. -/
public theorem ballotFamily_upperShadow {n D d : ℕ}
    (hhigh : D < 2 * d) (_hdegree : d + 1 ≤ D) (hDn : D ≤ n)
    (S : Finset (Fin n)) :
    S ∈ ballotFamily n D (d + 1) ↔
      S.card = d + 1 ∧ ∃ T ∈ ballotFamily n D d, T ⊆ S := by
  classical
  constructor
  · intro hS
    exact ⟨(mem_ballotFamily.mp hS).1, ballotFamily_erase_max hS⟩
  · rintro ⟨hcard, T, hT, hTS⟩
    have hTcard := (mem_ballotFamily.mp hT).1
    have hdiff : (S \ T).Nonempty := by
      apply Finset.card_pos.mp
      rw [Finset.card_sdiff_of_subset hTS, hcard, hTcard]
      omega
    obtain ⟨x, hx⟩ := hdiff
    obtain ⟨hxS, hxT⟩ := Finset.mem_sdiff.mp hx
    have heq : insert x T = S := by
      apply Finset.eq_of_subset_of_card_le
      · exact Finset.insert_subset hxS hTS
      · simp [hxT, hTcard, hcard]
    rw [← heq]
    exact ballotFamily_insert hhigh hDn hT hxT

private theorem count_superset_disjoint {n d : ℕ} (R U : Finset (Fin n))
    (hR : R.card ≤ d) (hRU : Disjoint R U) :
    (Finset.univ.filter (fun S : KSub n d => R ⊆ S.1 ∧ Disjoint S.1 U)).card =
      Nat.choose (n - U.card - R.card) (d - R.card) := by
  classical
  let C := (Finset.univ : Finset (Fin n)) \ (R ∪ U)
  have hC : C.card = n - U.card - R.card := by
    dsimp [C]
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
      Fintype.card_fin, Finset.card_union_of_disjoint hRU]
    omega
  rw [← hC, ← Finset.card_powersetCard]
  apply Finset.card_bij (fun (S : KSub n d) _ => S.1 \ R)
  · intro S hS
    obtain ⟨hRS, hSU⟩ := (Finset.mem_filter.mp hS).2
    apply Finset.mem_powersetCard.mpr
    constructor
    · intro x hx
      obtain ⟨hxS, hxR⟩ := Finset.mem_sdiff.mp hx
      apply Finset.mem_sdiff.mpr
      refine ⟨Finset.mem_univ _, ?_⟩
      intro hx'
      rcases Finset.mem_union.mp hx' with hx' | hx'
      · exact hxR hx'
      · exact Finset.disjoint_left.mp hSU hxS hx'
    · rw [Finset.card_sdiff_of_subset hRS, S.2]
  · intro S hS T hT heq
    have hRS := (Finset.mem_filter.mp hS).2.1
    have hRT := (Finset.mem_filter.mp hT).2.1
    apply Subtype.ext
    rw [← Finset.sdiff_union_of_subset hRS, ← Finset.sdiff_union_of_subset hRT, heq]
  · intro V hV
    obtain ⟨hVC, hcard⟩ := Finset.mem_powersetCard.mp hV
    have hVR : Disjoint V R := by
      apply Finset.disjoint_left.mpr
      intro x hxV hxR
      exact (Finset.mem_sdiff.mp (hVC hxV)).2 (Finset.mem_union_left _ hxR)
    have hVU : Disjoint V U := by
      apply Finset.disjoint_left.mpr
      intro x hxV hxU
      exact (Finset.mem_sdiff.mp (hVC hxV)).2 (Finset.mem_union_right _ hxU)
    have hc : (R ∪ V).card = d := by
      rw [Finset.card_union_of_disjoint hVR.symm, hcard]
      omega
    refine ⟨⟨R ∪ V, hc⟩, ?_, ?_⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, Finset.subset_union_left,
        Finset.disjoint_union_left.mpr ⟨hRU, hVU⟩⟩
    · simp [Finset.union_sdiff_cancel_left hVR.symm]

/-- The rectangular disjoint-support catalecticant has independent rows.
Summing over degree-`d` supports containing a fixed degree-`t` support reduces
the relation to the already verified square Kneser matrix. -/
public theorem rectangular_disjoint_rows_independent {n d t : ℕ}
    (htd : t ≤ d) (hnt : d + t ≤ n) (v : KSub n t → ℂ)
    (hv : ∀ S : KSub n d,
      ∑ U : KSub n t, (if Disjoint S.1 U.1 then (1 : ℂ) else 0) * v U = 0) :
    v = 0 := by
  classical
  apply kneserDisjointMatrix_mulVec_eq_zero (by omega) v
  ext R
  change (∑ U : KSub n t, (if Disjoint R.1 U.1 then (1 : ℂ) else 0) * v U) = 0
  have hs : (∑ S ∈ Finset.univ.filter (fun S : KSub n d => R.1 ⊆ S.1),
      ∑ U : KSub n t, (if Disjoint S.1 U.1 then (1 : ℂ) else 0) * v U) = 0 :=
    Finset.sum_eq_zero (fun S _ => hv S)
  rw [Finset.sum_comm] at hs
  have hinner (U : KSub n t) :
      (∑ S ∈ Finset.univ.filter (fun S : KSub n d => R.1 ⊆ S.1),
        (if Disjoint S.1 U.1 then (1 : ℂ) else 0) * v U) =
      (Nat.choose (n - t - t) (d - t) : ℂ) *
        ((if Disjoint R.1 U.1 then (1 : ℂ) else 0) * v U) := by
    rw [← Finset.sum_mul]
    by_cases hRU : Disjoint R.1 U.1
    · have hc : (∑ S ∈ Finset.univ.filter (fun S : KSub n d => R.1 ⊆ S.1),
          if Disjoint S.1 U.1 then (1 : ℂ) else 0) =
          ((Finset.univ.filter (fun S : KSub n d => R.1 ⊆ S.1 ∧
            Disjoint S.1 U.1)).card : ℂ) := by
        rw [← Finset.sum_filter, Finset.filter_filter, Finset.sum_const,
          nsmul_eq_mul, mul_one]
      rw [hc, count_superset_disjoint R.1 U.1 (by rw [R.2]; exact htd) hRU,
        R.2, U.2]
      simp [hRU]
    · have hc : (∑ S ∈ Finset.univ.filter (fun S : KSub n d => R.1 ⊆ S.1),
          if Disjoint S.1 U.1 then (1 : ℂ) else 0) = 0 := by
        apply Finset.sum_eq_zero
        intro S hS
        have hRS := (Finset.mem_filter.mp hS).2
        have hSU : ¬ Disjoint S.1 U.1 := fun h =>
          hRU (Finset.disjoint_of_subset_left hRS h)
        simp [hSU]
      simp [hc, hRU]
  simp_rw [hinner, ← Finset.mul_sum] at hs
  have hc : (Nat.choose (n - t - t) (d - t) : ℂ) ≠ 0 := by
    apply Nat.cast_ne_zero.mpr
    exact (Nat.choose_pos (by omega)).ne'
  exact (mul_eq_zero.mp hs).resolve_left hc

/-- The disjoint-support contraction matrix in squarefree support coordinates. -/
noncomputable def squarefreeDisjointMatrix (n d t : ℕ) :
    Matrix (KSub n t) (KSub n d) ℂ :=
  fun U S => if Disjoint S.1 U.1 then 1 else 0

/-- Exact full row rank of the squarefree disjoint-support contraction. -/
public theorem squarefreeDisjointMatrix_rank {n d t : ℕ}
    (htd : t ≤ d) (hnt : d + t ≤ n) :
    (squarefreeDisjointMatrix n d t).rank = Nat.choose n t := by
  classical
  let M := squarefreeDisjointMatrix n d t
  have hinj : Function.Injective M.transpose.mulVecLin := by
    rw [injective_iff_map_eq_zero]
    intro v hv
    apply rectangular_disjoint_rows_independent htd hnt v
    intro S
    have := congrFun hv S
    change (∑ U : KSub n t,
      (if Disjoint S.1 U.1 then (1 : ℂ) else 0) * v U) = 0 at this
    exact this
  have hr := LinearMap.finrank_range_of_inj hinj
  change M.transpose.rank = _ at hr
  rw [Matrix.rank_transpose, Module.finrank_pi, card_kSub] at hr
  exact hr

/-- Nullity of the squarefree contraction in support coordinates. -/
public theorem squarefreeDisjointMatrix_nullity {n d t : ℕ}
    (htd : t ≤ d) (hnt : d + t ≤ n) :
    Module.finrank ℂ (LinearMap.ker (squarefreeDisjointMatrix n d t).mulVecLin) =
      Nat.choose n d - Nat.choose n t := by
  classical
  have h := (squarefreeDisjointMatrix n d t).mulVecLin.finrank_range_add_finrank_ker
  change (squarefreeDisjointMatrix n d t).rank + _ = _ at h
  rw [squarefreeDisjointMatrix_rank htd hnt, Module.finrank_pi, card_kSub] at h
  omega

open BorderApolarity

/-- The squarefree degree-`d` operators annihilating the elementary symmetric form.
The support condition is imposed on coefficients in the existing homogeneous model. -/
noncomputable def squarefreeApolar (n D d : ℕ) :
    Submodule ℂ (HomogPoly (K := ℂ) n d) where
  carrier := {p | (∀ α : OrderedExp n d, (∃ i, 1 < (α.1 i : ℕ)) → p α = 0) ∧
    ∀ β : OrderedExp n (D - d), apolarPair p (MvPolynomial.esymm (Fin n) ℂ D) β = 0}
  zero_mem' := by
    constructor
    · intro α _
      rfl
    · intro β
      simp [apolarPair]
  add_mem' := by
    intro p q hp hq
    constructor
    · intro α hα
      change p α + q α = 0
      rw [hp.1 α hα, hq.1 α hα, add_zero]
    · intro β
      change (∑ α, (p α + q α) * _) = 0
      simp only [add_mul, Finset.sum_add_distrib]
      change apolarPair p _ β + apolarPair q _ β = 0
      rw [hp.2 β, hq.2 β, add_zero]
  smul_mem' := by
    intro c p hp
    constructor
    · intro α hα
      change c * p α = 0
      rw [hp.1 α hα, mul_zero]
    · intro β
      change (∑ α, (c * p α) * _) = 0
      simp only [mul_assoc, ← Finset.mul_sum]
      change c * apolarPair p _ β = 0
      rw [hp.2 β, mul_zero]

/-- The support of a squarefree exponent, retaining the ambient variable order. -/
def exponentSupport {n d : ℕ} (α : OrderedExp n d) : Finset (Fin n) :=
  Finset.univ.filter fun i => (α.1 i : ℕ) = 1

/-- Supports of actual lex-leading coordinates of the squarefree apolar subspace. -/
noncomputable def leadingSquarefreeApolar (n D d : ℕ) : Finset (Finset (Fin n)) :=
  (leadingIndices (squarefreeApolar n D d)).image exponentSupport

private theorem leading_apolar_squarefree {n D d : ℕ} {α : OrderedExp n d}
    (hα : α ∈ leadingIndices (squarefreeApolar n D d)) :
    ∀ i, (α.1 i : ℕ) ≤ 1 := by
  obtain ⟨p, hp, hpa, _⟩ := (mem_leadingIndices _ _).mp hα
  intro i
  by_contra h
  exact hpa (hp.1 α ⟨i, by omega⟩)

private theorem support_injective_squarefree {n d : ℕ} {α β : OrderedExp n d}
    (hα : ∀ i, (α.1 i : ℕ) ≤ 1) (hβ : ∀ i, (β.1 i : ℕ) ≤ 1)
    (h : exponentSupport α = exponentSupport β) : α = β := by
  apply Subtype.ext
  funext i
  apply Fin.ext
  have hi := Finset.ext_iff.mp h i
  simp only [exponentSupport, Finset.mem_filter, Finset.mem_univ, true_and] at hi
  have := hα i
  have := hβ i
  omega

/-- Distinct leading coordinates give distinct squarefree supports, so the leading
family has exactly the dimension of the actual apolar subspace. -/
public theorem leadingSquarefreeApolar_card (n D d : ℕ) :
    (leadingSquarefreeApolar n D d).card = Module.finrank ℂ (squarefreeApolar n D d) := by
  classical
  rw [leadingSquarefreeApolar, Finset.card_image_iff.mpr ?_, leadingMonomials_card_eq_finrank]
  intro α hα β hβ heq
  exact support_injective_squarefree
    (leading_apolar_squarefree hα) (leading_apolar_squarefree hβ) heq

/-- Every lex-leading support in the squarefree apolar subspace has degree `d`. -/
public theorem leadingSquarefreeApolar_degree {n D d : ℕ} {S : Finset (Fin n)}
    (hS : S ∈ leadingSquarefreeApolar n D d) : S.card = d := by
  classical
  obtain ⟨α, hα, rfl⟩ := Finset.mem_image.mp hS
  have hsq := leading_apolar_squarefree hα
  have hsum : (∑ i : Fin n, (α.1 i : ℕ)) = d := α.2
  have hval (i : Fin n) : (α.1 i : ℕ) = if (α.1 i : ℕ) = 1 then 1 else 0 := by
    have := hsq i
    split_ifs <;> omega
  have heq : (∑ i : Fin n, (α.1 i : ℕ)) =
      ∑ i : Fin n, if (α.1 i : ℕ) = 1 then 1 else 0 :=
    Finset.sum_congr rfl (fun i _ => hval i)
  rw [heq] at hsum
  simpa [exponentSupport, Finset.sum_boole] using hsum

end WaringEsymm4





