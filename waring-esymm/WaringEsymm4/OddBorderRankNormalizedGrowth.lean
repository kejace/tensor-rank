module

public import WaringEsymm4.GeneralLogBorderBoundFinal
public import WaringEsymm4.BallotLeadingFamily

/-!
# Normalized growth and the odd-degree numerical endgame

The counting and arithmetic lemmas here do not assume ballot identities.
-/

@[expose] public section
namespace WaringEsymm4
open QModule LogBorder BorderApolarity
open scoped Classical

/-- The closed-form bonus in W18's odd-degree bound. -/
def oddBorderBonus (k n : ℕ) : ℕ :=
  (Nat.choose n k - Nat.choose n (k - 1) + (n - k - 2) - 1) / (n - k - 2)

private theorem ceil_bound {a d c : ℕ} (hd : 0 < d) (h : a ≤ d * c) :
    (a + d - 1) / d ≤ c := by
  apply (Nat.div_le_iff_le_mul_add_pred hd).mpr
  omega

/-- Equations (15) and (16) imply the unrounded odd-degree lower bound. -/
public theorem odd_theorem_ceiling_bound {k n c m M_next : ℕ}
    (hk : 3 ≤ k) (hn : 2 * k + 1 ≤ n) (_hm : m ≤ c)
    (h15 : Nat.choose n k - Nat.choose n (k - 1) + (n - k - 1) * m ≤
      M_next + (n - k - 2) * c)
    (h16 : k * M_next ≤ (n + k - 1) * m) :
    (n - k - 2) * c ≥ Nat.choose n k - Nat.choose n (k - 1) ∧
      oddBorderBonus k n ≤ c := by
  have hd : 0 < n - k - 2 := by omega
  have he : n + k - 1 ≤ k * (n - k - 1) := by
    have hkn : k * (n - (2 * k + 1)) ≥ 3 * (n - (2 * k + 1)) :=
      Nat.mul_le_mul_right _ hk
    have hkk : k * (k - 3) ≥ 0 := Nat.zero_le _
    have hs : n - (2 * k + 1) + (2 * k + 1) = n := by omega
    have hs' : k - 3 + 3 = k := by omega
    have hs'' : n - k - 1 + k + 1 = n := by omega
    have hs''' : n + k - 1 + 1 = n + k := by omega
    nlinarith
  have hM : M_next ≤ (n - k - 1) * m := by
    have := Nat.mul_le_mul_right m he
    nlinarith
  have hbound : Nat.choose n k - Nat.choose n (k - 1) ≤ (n - k - 2) * c := by
    omega
  exact ⟨hbound, ceil_bound hd hbound⟩

/-- The unified numerical bound, including k = 2. -/
public theorem odd_theorem_unified_k2 {k n c m M_next : ℕ}
    (hk : 2 ≤ k) (hn : 2 * k + 1 ≤ n) (hm : m ≤ c)
    (h15 : Nat.choose n k - Nat.choose n (k - 1) + (n - k - 1) * m ≤
      M_next + (n - k - 2) * c)
    (h16 : k * M_next ≤ (n + k - 1) * m) :
    (k * (Nat.choose n k - Nat.choose n (k - 1)) +
      max (k * (n - k - 2)) (n - 1) - 1) /
        max (k * (n - k - 2)) (n - 1) ≤ c := by
  apply ceil_bound (by omega)
  have h15' := Nat.mul_le_mul_left k h15
  have ha : n - k - 2 + 1 = n - k - 1 := by omega
  have hb : n + k - 1 = (n - 1) + k := by omega
  by_cases h : k * (n - k - 1) ≤ n + k - 1
  · have hc := Nat.mul_le_mul_right (c - m) h
    have hs : c - m + m = c := Nat.sub_add_cancel hm
    have hid : k * (n - k - 1) * (c - m) + k * (n - k - 1) * m =
        k * (n - k - 1) * c := by rw [← Nat.mul_add, hs]
    have hid' : (n + k - 1) * (c - m) + (n + k - 1) * m =
        (n + k - 1) * c := by rw [← Nat.mul_add, hs]
    have hid'' : k * (n - k - 1) * c = k * (n - k - 2) * c + k * c := by
      rw [← ha]; ring
    have hmax := le_max_right (k * (n - k - 2)) (n - 1)
    have hmax' := Nat.mul_le_mul_right c hmax
    nlinarith
  · have h' : n + k - 1 ≤ k * (n - k - 1) := by omega
    have hc := Nat.mul_le_mul_right m h'
    have hmax := le_max_left (k * (n - k - 2)) (n - 1)
    have hmax' := Nat.mul_le_mul_right c hmax
    nlinarith

/-- Normalized growth for an arbitrary ordinary monomial downset.
The finite layer is written as a filter because D need not be finite. -/
public theorem ordinary_downset_normalized_growth (n q : ℕ)
    (D : Set (Monomial n))
    (hD : ∀ ⦃u v⦄, v ∈ D → u ≤ v → u ∈ D) :
    (q + 1) * ((ordinaryLayer n (q + 1)).filter (· ∈ D)).card ≤
      (n + q) * ((ordinaryLayer n q).filter (· ∈ D)).card := by
  classical
  let A := (ordinaryLayer n (q + 1)).filter (· ∈ D)
  let B := (ordinaryLayer n q).filter (· ∈ D)
  have hA (v) (hv : v ∈ A) : degree v = q + 1 ∧ v ∈ D := by
    simpa only [A, Finset.mem_filter, mem_ordinaryLayer] using hv
  have hB (u) (hu : u ∈ B) : degree u = q :=
    mem_ordinaryLayer.mp (Finset.mem_filter.mp hu).1
  have hedge (i : Fin n) : (∑ v ∈ A, v i) ≤ ∑ u ∈ B, (u i + 1) := by
    let C := A.filter (fun v => 0 < v i)
    let f : Monomial n → Monomial n := fun v => Function.update v i (v i - 1)
    have hf (v) (hv : v ∈ C) : f v ∈ B := by
      obtain ⟨hvA, hpos⟩ := Finset.mem_filter.mp hv
      have hvD := hA v hvA
      have hle : f v ≤ v := by
        intro j
        by_cases h : j = i <;> simp [f, h]
      have heq : degree (f v) + 1 = degree v := by
        have hh : ∀ j, f v j + (if j = i then 1 else 0) = v j := by
          intro j
          by_cases h : j = i
          · subst j; simp [f]; omega
          · simp [f, h]
        simpa [degree, Finset.sum_add_distrib] using
          congrArg (fun w : Monomial n => ∑ j, w j) (funext hh)
      exact Finset.mem_filter.mpr ⟨mem_ordinaryLayer.mpr (by omega), hD hvD.2 hle⟩
    have hinj : Set.InjOn f ↑C := by
      intro v hv w hw heq
      have hvpos := (Finset.mem_filter.mp hv).2
      have hwpos := (Finset.mem_filter.mp hw).2
      funext j
      have hh := congrFun heq j
      by_cases h : j = i
      · subst j; simp [f] at hh; omega
      · simpa [f, h] using hh
    calc
      (∑ v ∈ A, v i) = ∑ v ∈ C, v i := by
        symm
        apply Finset.sum_subset (Finset.filter_subset _ _)
        intro v hv hn
        have : ¬ 0 < v i := by simpa [C, hv] using hn
        omega
      _ ≤ ∑ u ∈ B, (u i + 1) :=
        Finset.sum_le_sum_of_injOn f hinj
          (by intro u hu; obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hu; exact hf v hv)
          (by intro v hv; simp [f]; omega) (by intros; omega)
  calc
    (q + 1) * A.card = ∑ v ∈ A, ∑ i : Fin n, v i := by
      change (q + 1) * A.card = ∑ v ∈ A, degree v
      rw [Finset.sum_congr rfl (fun v hv => (hA v hv).1)]
      simp [Nat.mul_comm]
    _ = ∑ i : Fin n, ∑ v ∈ A, v i := Finset.sum_comm
    _ ≤ ∑ i : Fin n, ∑ u ∈ B, (u i + 1) := Finset.sum_le_sum (fun i _ => hedge i)
    _ = ∑ u ∈ B, ∑ i : Fin n, (u i + 1) := Finset.sum_comm
    _ = (n + q) * B.card := by
      simp_rw [show ∀ u : Monomial n, (∑ i : Fin n, (u i + 1)) = degree u + n by
        intro u; simp [degree, Finset.sum_add_distrib]]
      change (∑ u ∈ B, (degree u + n)) = (n + q) * B.card
      rw [Finset.sum_congr rfl (fun u hu => congrArg (· + n) (hB u hu))]
      simp [Nat.add_comm, Nat.mul_comm]

/-- Normalized growth of the square-ideal quotient, W18 equation (16). -/
public theorem q_module_normalized_growth (n k : ℕ) (hk : 1 ≤ k)
    (L : Set (Monomial n)) (hL : UpperClosed L) :
    k * (survivors (layer n (k + 2)) L).card ≤
      (n + k - 1) * (survivors (layer n (k + 1)) L).card := by
  classical
  have he : k + 1 = (k - 1) + 2 := by omega
  rw [survivors_card_eq_sum_cyclicLayer, he, survivors_card_eq_sum_cyclicLayer,
    Finset.mul_sum, Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  have h := ordinary_downset_normalized_growth n (k - 1) (cyclicStandard L i)
    (fun {_ _} hv huv => cyclicStandard_downward L hL i hv huv)
  have he' : k - 1 + 1 = k := by omega
  simpa only [he', show n + (k - 1) = n + k - 1 by omega, cyclicLayer] using h

/-- All degree-(d+1) subsets containing a member of F. -/
noncomputable def upperShadow {n : ℕ} (d : ℕ)
    (F : Finset (Finset (Fin n))) : Finset (Finset (Fin n)) :=
  (Finset.univ.powersetCard (d + 1)).filter (fun S => ∃ T ∈ F, T ⊆ S)

/-- Deleting members of a uniform family deletes at most n-d extensions per member. -/
public theorem upperShadow_deletion_bound {n d : ℕ}
    (B L : Finset (Finset (Fin n))) (_hBL : B ⊆ L)
    (hL : L ⊆ Finset.univ.powersetCard d) :
    (upperShadow d L \ upperShadow d B).card ≤ (n - d) * (L \ B).card := by
  classical
  let ext (T : Finset (Fin n)) := (Finset.univ \ T).image (fun x => insert x T)
  have hsub : upperShadow d L \ upperShadow d B ⊆ (L \ B).biUnion ext := by
    intro S hS
    obtain ⟨hSL, hSB⟩ := Finset.mem_sdiff.mp hS
    obtain ⟨hScard, T, hT, hTS⟩ := Finset.mem_filter.mp hSL
    have hTcard : T.card = d := (Finset.mem_powersetCard.mp (hL hT)).2
    have hScard' : S.card = d + 1 := (Finset.mem_powersetCard.mp hScard).2
    have hTB : T ∉ B := by
      intro h
      exact hSB (Finset.mem_filter.mpr ⟨hScard, T, h, hTS⟩)
    have hne : (S \ T).Nonempty := by
      apply Finset.card_pos.mp
      rw [Finset.card_sdiff_of_subset hTS, hTcard, hScard']
      omega
    obtain ⟨x, hx⟩ := hne
    obtain ⟨hxS, hxT⟩ := Finset.mem_sdiff.mp hx
    have heq : insert x T = S := by
      apply Finset.eq_of_subset_of_card_le (Finset.insert_subset hxS hTS)
      simp [hxT, hTcard, hScard']
    apply Finset.mem_biUnion.mpr
    refine ⟨T, Finset.mem_sdiff.mpr ⟨hT, hTB⟩, ?_⟩
    exact Finset.mem_image.mpr ⟨x, by simp [hxT], heq⟩
  calc
    _ ≤ ((L \ B).biUnion ext).card := Finset.card_le_card hsub
    _ ≤ ∑ T ∈ L \ B, (ext T).card := Finset.card_biUnion_le
    _ ≤ ∑ T ∈ L \ B, (n - d) := by
      apply Finset.sum_le_sum
      intro T hT
      have hTc := (Finset.mem_powersetCard.mp (hL (Finset.mem_sdiff.mp hT).1)).2
      exact (Finset.card_image_le).trans (by simp [Finset.card_sdiff, hTc])
    _ = (n - d) * (L \ B).card := by simp [Nat.mul_comm]

private theorem squarefree_prev_le_nonsquarefree {n k : ℕ} (hk : 2 ≤ k) :
    Nat.choose n (k - 1) ≤ Fintype.card {a : ExpDeg n k // ¬ isSquarefreeExp a} := by
  classical
  let A := {a : ExpDeg n (k - 1) // isSquarefreeExp a}
  have hex (a : A) : ∃ i : Fin n, 0 < (a.val.val i : ℕ) := by
    by_contra! h
    have hz : ∑ i : Fin n, (a.val.val i : ℕ) = 0 :=
      Finset.sum_eq_zero (fun i _ => Nat.eq_zero_of_le_zero (h i))
    have := a.val.property
    omega
  let idx (a : A) := Classical.choose (hex a)
  have hidx (a : A) : 0 < (a.val.val (idx a) : ℕ) := Classical.choose_spec (hex a)
  let f (a : A) : ExpDeg n k :=
    ⟨fun j => ⟨(a.val.val j : ℕ) + if j = idx a then 1 else 0, by
      have := a.property j
      split_ifs <;> omega⟩, by
      simp only [Finset.sum_add_distrib]
      have := a.val.property
      simp only [Finset.sum_ite_eq', Finset.mem_univ, ite_true]
      omega⟩
  have hns (a : A) : ¬ isSquarefreeExp (f a) := by
    intro h
    have := h (idx a)
    have := hidx a
    simp [f] at *
    omega
  let g (a : A) : {a : ExpDeg n k // ¬ isSquarefreeExp a} := ⟨f a, hns a⟩
  have hinj : Function.Injective g := by
    intro a b hab
    apply Subtype.ext
    apply Subtype.ext
    funext j
    apply Fin.ext
    have heq := congrArg (fun x : {a : ExpDeg n k // ¬ isSquarefreeExp a} =>
      (x.val.val j : ℕ)) hab
    have ha := a.property j
    have hb := b.property j
    have hai := hidx a
    have hbi := hidx b
    change (a.val.val j : ℕ) + (if j = idx a then 1 else 0) =
      (b.val.val j : ℕ) + (if j = idx b then 1 else 0) at heq
    split_ifs at heq with hja hjb hjb
    · omega
    · rw [← hja] at hai
      omega
    · rw [← hjb] at hbi
      omega
    · omega
  have hc : Fintype.card A = Nat.choose n (k - 1) :=
    (Fintype.card_congr (squarefreeExpEquivKSub (by omega))).trans (card_kSub _ _)
  rw [← hc]
  exact Fintype.card_le_of_injective g hinj

/-- The proposed threshold is below the dimension of the degree-k polynomial space. -/
public theorem odd_theorem_le_dim_Sk {k n : ℕ} (hk : 3 ≤ k)
    (hn : 2 * k + 1 ≤ n) :
    Nat.choose n k + oddBorderBonus k n ≤ Fintype.card (OrderedExp n k) := by
  have hd : 0 < n - k - 2 := by omega
  have hchoose := Nat.choose_succ_right_eq n (k - 1)
  rw [show k - 1 + 1 = k by omega] at hchoose
  have he : n - (k - 1) ≤ k * (n - k - 1) := by
    have ha : n - (k - 1) = n - k - 1 + 2 := by omega
    have hb : 2 ≤ n - k - 1 := by omega
    nlinarith
  have he' := Nat.mul_le_mul_left (Nat.choose n (k - 1)) he
  have hN : Nat.choose n k ≤ (n - k - 1) * Nat.choose n (k - 1) := by
    nlinarith
  have hdelta : Nat.choose n k - Nat.choose n (k - 1) ≤
      (n - k - 2) * Nat.choose n (k - 1) := by
    have heq : n - k - 1 = n - k - 2 + 1 := by omega
    rw [heq, Nat.add_mul, Nat.one_mul] at hN
    omega
  have hbonus : oddBorderBonus k n ≤ Nat.choose n (k - 1) := ceil_bound hd hdelta
  have hsf : Fintype.card {a : ExpDeg n k // isSquarefreeExp a} = Nat.choose n k :=
    (Fintype.card_congr (squarefreeExpEquivKSub (by omega))).trans (card_kSub _ _)
  have hdim := Fintype.card_subtype_compl (@isSquarefreeExp n k)
  have hle := Fintype.card_subtype_le (@isSquarefreeExp n k)
  rw [hsf] at hdim hle
  have hprev := squarefree_prev_le_nonsquarefree (n := n) (k := k) (by omega)
  change Nat.choose n k + oddBorderBonus k n ≤ Fintype.card (ExpDeg n k)
  omega

/-- The shadow estimate gives equation (15) from the two plateau identities.
The hypotheses explicitly record the squarefree leading-family compatibility. -/
public theorem odd_equation15_of_shadow {n k c m M_next : ℕ}
    (hk : 3 ≤ k) (hn : 2 * k + 1 ≤ n)
    (B E B_next E_next : Finset (Finset (Fin n)))
    (hBE : B ⊆ E) (hE : E ⊆ Finset.univ.powersetCard (k + 1))
    (hshadow : upperShadow (k + 1) E = E_next)
    (hBshadow : upperShadow (k + 1) B ⊆ B_next)
    (hcard : E.card + Nat.choose n k = Nat.choose n (k + 1))
    (hcard_next : E_next.card + Nat.choose n (k - 1) = Nat.choose n (k + 2))
    (hplateau : m + Nat.choose n (k + 1) = Nat.choose n k + c + B.card)
    (hplateau_next : M_next + Nat.choose n (k + 2) =
      Nat.choose n k + c + B_next.card) :
    m ≤ c ∧ Nat.choose n k - Nat.choose n (k - 1) + (n - k - 1) * m ≤
      M_next + (n - k - 2) * c := by
  have hBC := Finset.card_le_card hBE
  have hm : m ≤ c := by omega
  have hmissing : (E \ B).card + m = c := by
    rw [Finset.card_sdiff_of_subset hBE]
    omega
  have hdel := upperShadow_deletion_bound B E hBE hE
  rw [hshadow] at hdel
  have hcover : E_next ⊆ B_next ∪ (E_next \ upperShadow (k + 1) B) := by
    intro S hS
    by_cases h : S ∈ upperShadow (k + 1) B
    · exact Finset.mem_union_left _ (hBshadow h)
    · exact Finset.mem_union_right _ (Finset.mem_sdiff.mpr ⟨hS, h⟩)
  have hloss := (Finset.card_le_card hcover).trans (Finset.card_union_le _ _)
  have he : n - (k + 1) = n - k - 1 := by omega
  have he' : n - k - 1 = n - k - 2 + 1 := by omega
  rw [he] at hdel
  have hmul := congrArg (fun t => (n - k - 1) * t) hmissing
  have hchoose : Nat.choose n (k - 1) ≤ Nat.choose n k := by
    have hc := Nat.choose_succ_right_eq n (k - 1)
    rw [show k - 1 + 1 = k by omega] at hc
    have ha : k ≤ n - (k - 1) := by omega
    have hb := Nat.mul_le_mul_left (Nat.choose n (k - 1)) ha
    nlinarith
  have hdelta := Nat.sub_add_cancel hchoose
  refine ⟨hm, ?_⟩
  rw [he'] at hmul hdel
  nlinarith

/-- The combinatorial engine closes the odd bound once the squarefree
leading families and their plateau identities have been supplied. This is
an explicit interface, not an extraction of those families from apolarity. -/
public theorem odd_bound_of_compatible_layers {n k c : ℕ}
    (hk : 3 ≤ k) (hn : 2 * k + 1 ≤ n)
    (L : Set (Monomial n)) (hL : UpperClosed L)
    (B E B_next E_next : Finset (Finset (Fin n)))
    (hBE : B ⊆ E) (hE : E ⊆ Finset.univ.powersetCard (k + 1))
    (hshadow : upperShadow (k + 1) E = E_next)
    (hBshadow : upperShadow (k + 1) B ⊆ B_next)
    (hcard : E.card + Nat.choose n k = Nat.choose n (k + 1))
    (hcard_next : E_next.card + Nat.choose n (k - 1) = Nat.choose n (k + 2))
    (hplateau : (survivors (layer n (k + 1)) L).card + Nat.choose n (k + 1) =
      Nat.choose n k + c + B.card)
    (hplateau_next : (survivors (layer n (k + 2)) L).card + Nat.choose n (k + 2) =
      Nat.choose n k + c + B_next.card) :
    Nat.choose n k + oddBorderBonus k n ≤ Nat.choose n k + c := by
  obtain ⟨hm, h15⟩ := odd_equation15_of_shadow hk hn B E B_next E_next
    hBE hE hshadow hBshadow hcard hcard_next hplateau hplateau_next
  have h16 := q_module_normalized_growth n k (by omega) L hL
  exact Nat.add_le_add_left (odd_theorem_ceiling_bound hk hn hm h15 h16).2 _

end WaringEsymm4
