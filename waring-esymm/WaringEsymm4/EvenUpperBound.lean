module

public import WaringEsymm4.Basic
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
# Exact all-even-degree Waring decomposition of `σ_{2k, n}` via Pascal recurrence

We prove that over any field `K` of characteristic zero, for all `k ≥ 2` and `n ≥ 2 * k`,
the elementary symmetric polynomial `σ_{2k, n}` admits a weighted Waring decomposition of
length `evenEsymmRank n k = Nat.choose n k + 2 * ∑ i ∈ Finset.range (k - 1), Nat.choose (n - 1) i`.

## Construction and proof outline
Writing `n = m + 1` (with `m ≥ 2k - 1`), we form the asymmetric rational linear combination
adapted from Open Math Results (`targets/lee-1508.05235-even-elem-sym-waring`, Theorem 1):
`2^(2k) * (2k)! * σ_{2k, m+1} = ∑_{s : Fin m → Bool} W_{k, m}(w(s)) * (2 x₀ + ∑_{i} s_i x_{i+1})^(2k)`,
where `w(s)` counts the negative signs of `s` and `W_{k, m}` is supported on
`w(s) ≤ k` or `m - w(s) ≤ k - 2` (exact support size `evenEsymmRank (m + 1) k`).

Rather than using formal power series, we verify the identity via the elementary Pascal
pushforward recurrence `W_{k, m+1}(w) + W_{k, m+1}(w + 1) = W_{k, m}(w)`, which reduces every
character moment `∑_s W_{k, m}(w(s)) ∏_{i ∈ S} s_i` (with `|S| ≤ 2k`) to the two base cases
`m = 2k - 1` (product orthogonality) and `m = 2k, S = univ` (a single coordinate double sum).
-/

@[expose] public section

namespace WaringEsymm4

open Finset MvPolynomial

/-- Sign map `Bool → R` sending `true ↦ 1` and `false ↦ -1`. -/
def boolSign (R : Type*) [Ring R] (b : Bool) : R :=
  if b then 1 else -1

/-- Number of `false` (negative) coordinates in a tail sign vector `s : Fin m → Bool`. -/
def negCount {m : ℕ} (s : Fin m → Bool) : ℕ :=
  (Finset.univ.filter (fun i : Fin m => s i = false)).card

/-- Integer-scaled OMR weight `W_{k, m}(w)` for `n = m + 1` variables and `w` negative tail signs. -/
def omrWeight (k m w : ℕ) : ℤ :=
  if w ≤ k then
    (-1 : ℤ) ^ w * (Nat.choose (m + 1 - k - w) (k - w) : ℤ)
  else if m - w ≤ k - 2 then
    (-1 : ℤ) ^ (m - w + 1) * (Nat.choose (w - k - 1) (k - 2 - (m - w)) : ℤ)
  else
    0

/-- Support predicate for `omrWeight k m`: either at most `k` negatives or at most `k - 2` positives. -/
def omrActive (k m : ℕ) (s : Fin m → Bool) : Prop :=
  negCount s ≤ k ∨ m - negCount s ≤ k - 2

instance instDecidablePredOmrActive (k m : ℕ) : DecidablePred (omrActive k m) := fun _ =>
  inferInstanceAs (Decidable (_ ∨ _))

lemma omrWeight_eq_zero_of_not_active {k m : ℕ} {s : Fin m → Bool} (h : ¬ omrActive k m s) :
    omrWeight k m (negCount s) = 0 := by
  unfold omrActive at h
  push Not at h
  unfold omrWeight
  have h1 : ¬ negCount s ≤ k := by omega
  have h2 : ¬ m - negCount s ≤ k - 2 := by omega
  simp [h1, h2]

/-! ### Pascal pushforward and base values of `omrWeight` -/

private lemma neg_one_pow_succ_add_neg_one_pow (a : ℕ) :
    (-1 : ℤ) ^ (a + 1) = -((-1 : ℤ) ^ a) := by
  rw [pow_succ]; ring

/-- Pascal pushforward identity: deleting one tail coordinate sums adjacent weights exactly. -/
lemma omrWeight_pushforward {k m w : ℕ} (hk : 2 ≤ k) (hm : 2 * k - 1 ≤ m) (hw : w ≤ m) :
    omrWeight k (m + 1) w + omrWeight k (m + 1) (w + 1) = omrWeight k m w := by
  by_cases hwk : w < k
  · -- Case 1: w < k, both w and w + 1 lie in the first branch.
    have hw1 : w ≤ k := by omega
    have hw2 : w + 1 ≤ k := by omega
    simp only [omrWeight, hw1, hw2, ↓reduceIte]
    have ha : m + 1 + 1 - k - w = (m + 1 - k - w) + 1 := by omega
    have hb : k - w = (k - (w + 1)) + 1 := by omega
    have hc : m + 1 + 1 - k - (w + 1) = m + 1 - k - w := by omega
    rw [ha, hb, hc, Nat.choose_succ_succ, Nat.cast_add, neg_one_pow_succ_add_neg_one_pow]
    ring
  · by_cases hweq : w = k
    · -- Case 2: w = k; w + 1 falls outside both branches for m ≥ 2k - 1.
      subst hweq
      have hnot1 : ¬ w + 1 ≤ w := by omega
      have hnot2 : ¬ m + 1 - (w + 1) ≤ w - 2 := by omega
      simp only [omrWeight, le_refl, ↓reduceIte, hnot1, hnot2, Nat.sub_self, Nat.choose_zero_right,
        add_zero]
    · -- Now w > k.
      have hwgt : k < w := by omega
      have hnot_w : ¬ w ≤ k := by omega
      have hnot_w1 : ¬ w + 1 ≤ k := by omega
      by_cases hj : m - w < k - 2
      · -- Case 5: interior of the second branch.
        have hj1 : m + 1 - w ≤ k - 2 := by omega
        have hj2 : m + 1 - (w + 1) ≤ k - 2 := by omega
        have hj0 : m - w ≤ k - 2 := by omega
        simp only [omrWeight, hnot_w, hnot_w1, ↓reduceIte, hj1, hj2, hj0]
        have hm1 : m + 1 - w = (m - w) + 1 := by omega
        have hm2 : m + 1 - (w + 1) = m - w := by omega
        have ha : w + 1 - k - 1 = (w - k - 1) + 1 := by omega
        have hb : k - 2 - (m - w) = (k - 2 - ((m - w) + 1)) + 1 := by omega
        rw [hm1, hm2, ha, hb, Nat.choose_succ_succ, Nat.cast_add,
          neg_one_pow_succ_add_neg_one_pow]
        ring
      · by_cases hjeq : m - w = k - 2
        · -- Case 4: boundary of the second branch.
          have hnot_j1 : ¬ m + 1 - w ≤ k - 2 := by omega
          have hj2 : m + 1 - (w + 1) ≤ k - 2 := by omega
          have hj0 : m - w ≤ k - 2 := by omega
          simp only [omrWeight, hnot_w, hnot_w1, ↓reduceIte, hnot_j1, hj2, hj0, zero_add]
          have hm2 : m + 1 - (w + 1) = m - w := by omega
          simp only [hm2, hjeq, Nat.sub_self, Nat.choose_zero_right]
        · -- Case 3: outside both branches for m and m + 1.
          have hnot_j1 : ¬ m + 1 - w ≤ k - 2 := by omega
          have hnot_j2 : ¬ m + 1 - (w + 1) ≤ k - 2 := by omega
          have hnot_j0 : ¬ m - w ≤ k - 2 := by omega
          simp only [omrWeight, hnot_w, hnot_w1, ↓reduceIte, hnot_j1, hnot_j2, hnot_j0, add_zero]

private lemma neg_one_pow_eq_of_even_add {a b : ℕ} (h : Even (a + b)) :
    (-1 : ℤ) ^ a = (-1 : ℤ) ^ b := by
  have hmul : (-1 : ℤ) ^ a * (-1 : ℤ) ^ b = 1 := by
    rw [← pow_add]
    exact Even.neg_one_pow h
  have hb2 : (-1 : ℤ) ^ b * (-1 : ℤ) ^ b = 1 := by
    rw [← pow_add, ← two_mul]
    exact Even.neg_one_pow (even_two_mul b)
  calc
    (-1 : ℤ) ^ a = (-1 : ℤ) ^ a * ((-1 : ℤ) ^ b * (-1 : ℤ) ^ b) := by rw [hb2, mul_one]
    _ = ((-1 : ℤ) ^ a * (-1 : ℤ) ^ b) * (-1 : ℤ) ^ b := by ring
    _ = (-1 : ℤ) ^ b := by rw [hmul, one_mul]

/-- Base value at `n = 2k` (`m = 2k - 1`): `W_{k, 2k - 1}(w) = (-1)^w`. -/
lemma omrWeight_base_eq {k w : ℕ} (hk : 2 ≤ k) (hw : w ≤ 2 * k - 1) :
    omrWeight k (2 * k - 1) w = (-1 : ℤ) ^ w := by
  unfold omrWeight
  by_cases hwk : w ≤ k
  · simp only [hwk, ↓reduceIte]
    have heq : 2 * k - 1 + 1 - k - w = k - w := by omega
    rw [heq, Nat.choose_self]
    ring
  · have hj : 2 * k - 1 - w ≤ k - 2 := by omega
    simp only [hwk, hj, ↓reduceIte]
    have heq : w - k - 1 = k - 2 - (2 * k - 1 - w) := by omega
    rw [heq, Nat.choose_self]
    have heven : Even ((2 * k - 1 - w + 1) + w) := ⟨k, by omega⟩
    rw [neg_one_pow_eq_of_even_add heven]
    ring

/-- Base value at `n = 2k + 1` (`m = 2k`): `W_{k, 2k}(w) = (-1)^w * (k + 1 - w)`. -/
lemma omrWeight_base_succ {k w : ℕ} (hk : 2 ≤ k) (hw : w ≤ 2 * k) :
    omrWeight k (2 * k) w = (-1 : ℤ) ^ w * ((k + 1 : ℤ) - (w : ℤ)) := by
  unfold omrWeight
  by_cases hwk : w ≤ k
  · simp only [hwk, ↓reduceIte]
    have heq : 2 * k + 1 - k - w = (k - w) + 1 := by omega
    rw [heq, Nat.choose_succ_self_right]
    have hcast : ((k - w + 1 : ℕ) : ℤ) = (k + 1 : ℤ) - (w : ℤ) := by omega
    rw [hcast]
  · by_cases hw1 : w = k + 1
    · subst hw1
      have hnot : ¬ 2 * k - (k + 1) ≤ k - 2 := by omega
      simp only [hwk, hnot, ↓reduceIte]
      push_cast
      ring
    · have hj : 2 * k - w ≤ k - 2 := by omega
      simp only [hwk, hj, ↓reduceIte]
      have heq : w - k - 1 = (k - 2 - (2 * k - w)) + 1 := by omega
      rw [heq, Nat.choose_succ_self_right]
      have hcast : ((k - 2 - (2 * k - w) + 1 : ℕ) : ℤ) = (w : ℤ) - (k + 1 : ℤ) := by omega
      rw [hcast]
      have hneg : (-1 : ℤ) ^ (2 * k - w + 1) = -((-1 : ℤ) ^ w) := by
        rw [neg_one_pow_succ_add_neg_one_pow]
        congr 1
        exact neg_one_pow_eq_of_even_add ⟨k, by omega⟩
      rw [hneg]
      ring

/-! ### Character-moment theorem via coordinate deletion -/

/-- Character moment of `omrWeight k m` on a subset `S ⊆ Fin m`. -/
def omrMoment (k m : ℕ) (S : Finset (Fin m)) : ℤ :=
  ∑ s : Fin m → Bool, omrWeight k m (negCount s) * ∏ i ∈ S, boolSign ℤ (s i)

private lemma prod_boolSign_eq_neg_one_pow_negCount {m : ℕ} (s : Fin m → Bool) :
    (∏ i : Fin m, boolSign ℤ (s i)) = (-1 : ℤ) ^ negCount s := by
  have h1 : ∀ i : Fin m, boolSign ℤ (s i) = if s i = false then (-1 : ℤ) else 1 := fun i => by
    cases h : s i <;> simp [boolSign]
  simp_rw [h1]
  rw [Finset.prod_ite, Finset.prod_const_one, mul_one, Finset.prod_const]
  rfl

private lemma negCount_le (m : ℕ) (s : Fin m → Bool) : negCount s ≤ m := by
  simpa [negCount] using Finset.card_le_univ (Finset.univ.filter (fun i : Fin m => s i = false))

/-- Base case 1 (`m = 2k - 1`): product orthogonality evaluates `omrMoment k (2k - 1) S`. -/
private lemma omrMoment_base_eq {k : ℕ} (hk : 2 ≤ k) (S : Finset (Fin (2 * k - 1))) :
    omrMoment k (2 * k - 1) S =
      if S.card = 2 * k - 1 then (2 : ℤ) ^ (2 * k - 1) else 0 := by
  unfold omrMoment
  have hterm : ∀ s : Fin (2 * k - 1) → Bool,
      omrWeight k (2 * k - 1) (negCount s) * (∏ i ∈ S, boolSign ℤ (s i)) =
        ∏ i : Fin (2 * k - 1), (boolSign ℤ (s i)) ^ (if i ∈ S then 2 else 1) := by
    intro s
    rw [omrWeight_base_eq hk (negCount_le _ s), ← prod_boolSign_eq_neg_one_pow_negCount]
    have hS : (∏ i ∈ S, boolSign ℤ (s i)) =
        ∏ i : Fin (2 * k - 1), (boolSign ℤ (s i)) ^ (if i ∈ S then 1 else 0) := by
      rw [← Finset.prod_subset (Finset.subset_univ S)]
      · refine Finset.prod_congr rfl fun i hi => by simp [hi]
      · intro i _ hi; simp [hi]
    rw [hS, ← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl fun i _ => ?_
    split_ifs <;> ring
  simp_rw [hterm]
  rw [← Fintype.prod_sum (fun (i : Fin (2 * k - 1)) (b : Bool) =>
    (boolSign ℤ b) ^ (if i ∈ S then 2 else 1))]
  have hinner : ∀ i : Fin (2 * k - 1),
      (∑ b : Bool, (boolSign ℤ b) ^ (if i ∈ S then 2 else 1)) = if i ∈ S then 2 else 0 := by
    intro i
    by_cases hi : i ∈ S <;> simp [hi, boolSign]
  simp_rw [hinner]
  by_cases hcard : S.card = 2 * k - 1
  · have hSuniv : S = Finset.univ :=
      Finset.eq_univ_of_card S (by simpa using hcard)
    simp [hSuniv]
  · simp only [hcard, ↓reduceIte]
    have hnotuniv : S ≠ Finset.univ := by
      intro h; apply hcard; simp [h]
    have hex : ∃ i : Fin (2 * k - 1), i ∉ S := by
      by_contra hall
      push Not at hall
      exact hnotuniv (Finset.eq_univ_iff_forall.2 hall)
    rcases hex with ⟨i, hi⟩
    exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi])

/-- Base case 2 (`m = 2k`, `S = univ`): swapping sums evaluates `omrMoment k (2k) univ = 2^(2k)`. -/
private lemma omrMoment_base_succ_univ {k : ℕ} (hk : 2 ≤ k) :
    omrMoment k (2 * k) Finset.univ = (2 : ℤ) ^ (2 * k) := by
  unfold omrMoment
  have hterm : ∀ s : Fin (2 * k) → Bool,
      omrWeight k (2 * k) (negCount s) * (∏ i : Fin (2 * k), boolSign ℤ (s i)) =
        (k + 1 : ℤ) - (negCount s : ℤ) := by
    intro s
    rw [omrWeight_base_succ hk (negCount_le _ s), prod_boolSign_eq_neg_one_pow_negCount]
    have hsq : (-1 : ℤ) ^ negCount s * (-1 : ℤ) ^ negCount s = 1 := by
      rw [← pow_add, ← two_mul]
      exact Even.neg_one_pow (even_two_mul _)
    calc
      (-1 : ℤ) ^ negCount s * ((k + 1 : ℤ) - (negCount s : ℤ)) * (-1 : ℤ) ^ negCount s
          = ((-1 : ℤ) ^ negCount s * (-1 : ℤ) ^ negCount s) * ((k + 1 : ℤ) - (negCount s : ℤ)) := by
            ring
      _ = (k + 1 : ℤ) - (negCount s : ℤ) := by rw [hsq, one_mul]
  simp_rw [hterm, Finset.sum_sub_distrib]
  have hconst : (∑ _s : Fin (2 * k) → Bool, (k + 1 : ℤ)) = (2 : ℤ) ^ (2 * k) * (k + 1 : ℤ) := by
    simp
  have hneg : (∑ s : Fin (2 * k) → Bool, (negCount s : ℤ)) = (2 : ℤ) ^ (2 * k) * (k : ℤ) := by
    have hrewrite : ∀ s : Fin (2 * k) → Bool,
        (negCount s : ℤ) = ∑ i : Fin (2 * k), if s i = false then (1 : ℤ) else 0 := by
      intro s
      simp [negCount]
    simp_rw [hrewrite]
    rw [Finset.sum_comm]
    have hcoord : ∀ i : Fin (2 * k),
        (∑ s : Fin (2 * k) → Bool, if s i = false then (1 : ℤ) else 0) =
          (2 : ℤ) ^ (2 * k - 1) := by
      intro i
      let m' := 2 * k - 1
      have hm' : m' + 1 = 2 * k := by omega
      let i' : Fin (m' + 1) := i.cast hm'.symm
      let e : (Bool × (Fin m' → Bool)) ≃ (Fin (2 * k) → Bool) :=
        { toFun := fun p j => Fin.insertNth (α := fun _ => Bool) i' p.1 p.2 (j.cast hm'.symm)
          invFun := fun s =>
            (s i, fun j => s ((Fin.succAbove i' j).cast hm'))
          left_inv := by
            rintro ⟨b, f⟩
            apply Prod.ext
            · simp [i']
            · funext j
              simp
          right_inv := by
            intro s
            funext j
            by_cases hji : j = i
            · subst hji
              simp [i']
            · have hne : j.cast hm'.symm ≠ i' := by
                intro h; apply hji; exact Fin.ext (by simpa [i'] using congrArg Fin.val h)
              obtain ⟨r, hr⟩ := Fin.exists_succAbove_eq hne
              simp only [← hr, Fin.insertNth_apply_succAbove]
              congr 1
              exact Fin.ext (by simpa using congrArg Fin.val hr) }
      rw [← Fintype.sum_equiv e _ _ (fun _ => rfl), Fintype.sum_prod_type]
      simp [e, i', m']
    simp_rw [hcoord, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    have hpow : (2 : ℤ) ^ (2 * k) = 2 * (2 : ℤ) ^ (2 * k - 1) := by
      have hk1 : 2 * k = (2 * k - 1) + 1 := by omega
      conv_lhs => rw [hk1, pow_succ']
    rw [hpow]
    push_cast
    ring
  rw [hconst, hneg]
  ring

/-- Deleting a coordinate `i₀ ∉ S` leaves `omrMoment` invariant by the Pascal pushforward. -/
private lemma omrMoment_step {k m : ℕ} (hk : 2 ≤ k) (hm : 2 * k - 1 ≤ m)
    (S : Finset (Fin (m + 1))) (i₀ : Fin (m + 1)) (hi₀ : i₀ ∉ S) :
    ∃ S' : Finset (Fin m), S'.card = S.card ∧ omrMoment k (m + 1) S = omrMoment k m S' := by
  classical
  let S' : Finset (Fin m) := Finset.univ.filter (fun j : Fin m => Fin.succAbove i₀ j ∈ S)
  have hS'_card : S'.card = S.card := by
    refine Finset.card_bij (fun j _ => Fin.succAbove i₀ j) ?_ ?_ ?_
    · intro j hj; exact (Finset.mem_filter.1 hj).2
    · intro j₁ _ j₂ _ h; exact Fin.succAbove_right_injective h
    · intro i hi
      have hne : i ≠ i₀ := fun h => hi₀ (h ▸ hi)
      obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hne
      exact ⟨j, Finset.mem_filter.2 ⟨Finset.mem_univ _, hi⟩, rfl⟩
  refine ⟨S', hS'_card, ?_⟩
  unfold omrMoment
  let e : ((Fin m → Bool) × Bool) ≃ (Fin (m + 1) → Bool) :=
    { toFun := fun p => Fin.insertNth (α := fun _ => Bool) i₀ p.2 p.1
      invFun := fun s => (fun j => s (Fin.succAbove i₀ j), s i₀)
      left_inv := by
        rintro ⟨f, b⟩
        ext j
        · simp
        · simp
      right_inv := by
        intro s
        funext i
        by_cases hi : i = i₀
        · subst hi; simp
        · obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hi
          simp }
  rw [← Fintype.sum_equiv e _ _ (fun _ => rfl), Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun s _ => ?_
  -- Relate negCount (insertNth i₀ b s) to negCount s.
  have hneg_true : negCount (Fin.insertNth (α := fun _ => Bool) i₀ true s) = negCount s := by
    unfold negCount
    refine (Finset.card_bij (fun j _ => Fin.succAbove i₀ j) ?_ ?_ ?_).symm
    · intro j hj
      have hfalse : s j = false := (Finset.mem_filter.1 hj).2
      exact Finset.mem_filter.2 ⟨Finset.mem_univ _, by simp [hfalse]⟩
    · intro j₁ _ j₂ _ h; exact Fin.succAbove_right_injective h
    · intro i hi
      have hfalse : Fin.insertNth (α := fun _ => Bool) i₀ true s i = false :=
        (Finset.mem_filter.1 hi).2
      have hne : i ≠ i₀ := by
        rintro rfl
        simp at hfalse
      obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hne
      simp only [Fin.insertNth_apply_succAbove] at hfalse
      exact ⟨j, Finset.mem_filter.2 ⟨Finset.mem_univ _, hfalse⟩, rfl⟩
  have hneg_false : negCount (Fin.insertNth (α := fun _ => Bool) i₀ false s) = negCount s + 1 := by
    unfold negCount
    have hmem : i₀ ∈ Finset.univ.filter
        (fun i : Fin (m + 1) => Fin.insertNth (α := fun _ => Bool) i₀ false s i = false) :=
      Finset.mem_filter.2 ⟨Finset.mem_univ _, by simp⟩
    rw [← Finset.card_erase_add_one hmem]
    congr 1
    refine (Finset.card_bij (fun j _ => Fin.succAbove i₀ j) ?_ ?_ ?_).symm
    · intro j hj
      have hfalse : s j = false := (Finset.mem_filter.1 hj).2
      exact Finset.mem_erase.2 ⟨Fin.succAbove_ne i₀ j,
        Finset.mem_filter.2 ⟨Finset.mem_univ _, by simp [hfalse]⟩⟩
    · intro j₁ _ j₂ _ h; exact Fin.succAbove_right_injective h
    · intro i hi
      rcases Finset.mem_erase.1 hi with ⟨hne, hfilt⟩
      have hfalse : Fin.insertNth (α := fun _ => Bool) i₀ false s i = false :=
        (Finset.mem_filter.1 hfilt).2
      obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hne
      simp only [Fin.insertNth_apply_succAbove] at hfalse
      exact ⟨j, Finset.mem_filter.2 ⟨Finset.mem_univ _, hfalse⟩, rfl⟩
  -- Since i₀ ∉ S, the product over S is independent of b and equals the product over S'.
  have hprod : ∀ b : Bool,
      (∏ i ∈ S, boolSign ℤ (Fin.insertNth (α := fun _ => Bool) i₀ b s i)) =
        ∏ j ∈ S', boolSign ℤ (s j) := by
    intro b
    refine (Finset.prod_bij (fun j _ => Fin.succAbove i₀ j) ?_ ?_ ?_ ?_).symm
    · intro j hj; exact (Finset.mem_filter.1 hj).2
    · intro j₁ _ j₂ _ h; exact Fin.succAbove_right_injective h
    · intro i hi
      have hne : i ≠ i₀ := fun h => hi₀ (h ▸ hi)
      obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hne
      exact ⟨j, Finset.mem_filter.2 ⟨Finset.mem_univ _, hi⟩, rfl⟩
    · intro j _; simp
  simp only [Fintype.sum_bool, e, Equiv.coe_fn_mk, hneg_true, hneg_false, hprod]
  rw [← add_mul, omrWeight_pushforward hk hm (negCount_le m s)]

/-- Full character-moment theorem for all `k ≥ 2`, `m ≥ 2k - 1`, and `S ⊆ Fin m` with `|S| ≤ 2k`. -/
theorem omrMoment_eval {k : ℕ} (hk : 2 ≤ k) :
    ∀ {m : ℕ}, 2 * k - 1 ≤ m → ∀ S : Finset (Fin m), S.card ≤ 2 * k →
      omrMoment k m S =
        if S.card = 2 * k - 1 then (2 : ℤ) ^ (2 * k - 1)
        else if S.card = 2 * k then (2 : ℤ) ^ (2 * k)
        else 0 := by
  have haux : ∀ d m : ℕ, m = (2 * k - 1) + d → ∀ S : Finset (Fin m), S.card ≤ 2 * k →
      omrMoment k m S =
        if S.card = 2 * k - 1 then (2 : ℤ) ^ (2 * k - 1)
        else if S.card = 2 * k then (2 : ℤ) ^ (2 * k)
        else 0 := by
    intro d
    induction d with
    | zero =>
      intro m hm S hS
      have hm' : m = 2 * k - 1 := by omega
      subst hm'
      have hne : S.card ≠ 2 * k := by
        have hle : S.card ≤ 2 * k - 1 := by simpa using Finset.card_le_univ S
        omega
      rw [omrMoment_base_eq hk S]
      split_ifs <;> simp_all
    | succ d ih =>
      intro m hm S hS
      by_cases hfull : S.card = m
      · have hm2k : m = 2 * k := by omega
        subst hm2k
        have hSuniv : S = Finset.univ := Finset.eq_univ_of_card S (by simpa using hfull)
        subst hSuniv
        have hcard : (Finset.univ : Finset (Fin (2 * k))).card = 2 * k := by simp
        have hne : 2 * k ≠ 2 * k - 1 := by omega
        simp only [hcard, hne, ↓reduceIte]
        exact omrMoment_base_succ_univ hk
      · obtain ⟨m', rfl⟩ : ∃ m', m = m' + 1 := ⟨(2 * k - 1) + d, by omega⟩
        have hex : ∃ i₀ : Fin (m' + 1), i₀ ∉ S := by
          by_contra hall
          push Not at hall
          have : S = Finset.univ := Finset.eq_univ_iff_forall.2 hall
          apply hfull
          simp [this]
        rcases hex with ⟨i₀, hi₀⟩
        obtain ⟨S', hcard', heq⟩ := omrMoment_step hk (by omega) S i₀ hi₀
        rw [heq, ih m' (by omega) S' (by omega), hcard']
  intro m hm S hS
  exact haux (m - (2 * k - 1)) m (by omega) S hS

/-! ### Exact cardinality of the active support -/

private lemma card_finset_card_le (m t : ℕ) :
    (Finset.univ.filter (fun I : Finset (Fin m) => I.card ≤ t)).card =
      ∑ i ∈ Finset.range (t + 1), Nat.choose m i := by
  classical
  have hpart :
      (Finset.univ.filter (fun I : Finset (Fin m) => I.card ≤ t)) =
        (Finset.range (t + 1)).biUnion (fun i => Finset.powersetCard i (Finset.univ : Finset (Fin m))) := by
    ext I
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_biUnion, Finset.mem_range,
      Finset.mem_powersetCard, Finset.subset_univ]
    constructor
    · intro h; exact ⟨I.card, by omega, rfl⟩
    · rintro ⟨i, hi, hcard⟩; omega
  rw [hpart, Finset.card_biUnion]
  · refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]
  · intro i _ j _ hij
    show Disjoint (Finset.powersetCard i _) (Finset.powersetCard j _)
    rw [Finset.disjoint_left]
    intro I hI hJ
    have hi := (Finset.mem_powersetCard.1 hI).2
    have hj := (Finset.mem_powersetCard.1 hJ).2
    exact hij (hi.symm.trans hj)

/-- The active support of `omrWeight k m` has exact cardinality `evenEsymmRank (m + 1) k`. -/
lemma card_omrActive {k m : ℕ} (hk : 2 ≤ k) (hm : 2 * k - 1 ≤ m) :
    Fintype.card { s : Fin m → Bool // omrActive k m s } = evenEsymmRank (m + 1) k := by
  classical
  let e : (Fin m → Bool) ≃ Finset (Fin m) :=
    { toFun := fun s => Finset.univ.filter (fun i => s i = false)
      invFun := fun I i => !(decide (i ∈ I))
      left_inv := by
        intro s; funext i
        cases h : s i <;> simp [h]
      right_inv := by
        intro I; ext i
        by_cases h : i ∈ I <;> simp [h] }
  let A : Finset (Finset (Fin m)) := Finset.univ.filter (fun I => I.card ≤ k)
  let B : Finset (Finset (Fin m)) := Finset.univ.filter (fun I => m - I.card ≤ k - 2)
  have hdisj : Disjoint A B := by
    rw [Finset.disjoint_left]
    intro I hIA hIB
    have h1 : I.card ≤ k := (Finset.mem_filter.1 hIA).2
    have h2 : m - I.card ≤ k - 2 := (Finset.mem_filter.1 hIB).2
    omega
  have hcard_sub : Fintype.card { s : Fin m → Bool // omrActive k m s } = (A ∪ B).card := by
    rw [Fintype.card_subtype]
    refine Finset.card_bij (fun s _ => e s) ?_ ?_ ?_
    · intro s hs
      have hact : omrActive k m s := (Finset.mem_filter.1 hs).2
      rw [Finset.mem_union]
      rcases hact with h1 | h2
      · left; exact Finset.mem_filter.2 ⟨Finset.mem_univ _, h1⟩
      · right; exact Finset.mem_filter.2 ⟨Finset.mem_univ _, h2⟩
    · intro s₁ _ s₂ _ h; exact e.injective h
    · intro I hI
      refine ⟨e.symm I, ?_, e.apply_symm_apply I⟩
      rw [Finset.mem_filter]
      refine ⟨Finset.mem_univ _, ?_⟩
      have hneg : negCount (e.symm I) = I.card := by
        change (e (e.symm I)).card = I.card
        rw [e.apply_symm_apply]
      unfold omrActive
      rw [hneg]
      rcases Finset.mem_union.1 hI with hA | hB
      · left; exact (Finset.mem_filter.1 hA).2
      · right; exact (Finset.mem_filter.1 hB).2
  have hcardB : B.card = ∑ i ∈ Finset.range (k - 1), Nat.choose m i := by
    have hcomp : B.card = (Finset.univ.filter (fun J : Finset (Fin m) => J.card ≤ k - 2)).card := by
      refine Finset.card_bij (fun I _ => Finset.univ \ I) ?_ ?_ ?_
      · intro I hI
        have hI' : m - I.card ≤ k - 2 := (Finset.mem_filter.1 hI).2
        refine Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩
        rw [Finset.card_sdiff_of_subset (Finset.subset_univ I), Finset.card_univ, Fintype.card_fin]
        exact hI'
      · intro I₁ _ I₂ _ h
        have := congrArg (fun J => Finset.univ \ J) h
        simpa [Finset.sdiff_sdiff_eq_self (Finset.subset_univ _)] using this
      · intro J hJ
        have hJ' : J.card ≤ k - 2 := (Finset.mem_filter.1 hJ).2
        refine ⟨Finset.univ \ J, Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩,
          Finset.sdiff_sdiff_eq_self (Finset.subset_univ J)⟩
        have hle : J.card ≤ m := by simpa using Finset.card_le_univ J
        rw [Finset.card_sdiff_of_subset (Finset.subset_univ J), Finset.card_univ, Fintype.card_fin]
        omega
    have hk1 : k - 2 + 1 = k - 1 := by omega
    rw [hcomp, card_finset_card_le, hk1]
  rw [hcard_sub, Finset.card_union_of_disjoint hdisj, card_finset_card_le, hcardB]
  unfold evenEsymmRank
  obtain ⟨t, rfl⟩ : ∃ t, k = t + 2 := ⟨k - 2, by omega⟩
  have hsub : t + 2 - 1 = t + 1 := by omega
  simp only [Nat.add_sub_cancel, hsub]
  have hsr : ∑ i ∈ Finset.range (t + 2 + 1), Nat.choose m i =
      (∑ i ∈ Finset.range (t + 1), Nat.choose m i) + Nat.choose m (t + 1) +
        Nat.choose m (t + 2) := by
    rw [Finset.sum_range_succ, Finset.sum_range_succ]
  have hch : Nat.choose (m + 1) (t + 2) = Nat.choose m (t + 1) + Nat.choose m (t + 2) := by
    simpa [Nat.succ_eq_add_one] using Nat.choose_succ_succ m (t + 1)
  rw [hsr, hch]
  omega

/-! ### Main all-even-degree upper bound theorem -/

/-- For all `k ≥ 2` and `n ≥ 2 * k` over any field `K` of characteristic zero,
`σ_{2k, n}` admits a weighted Waring decomposition of length `evenEsymmRank n k`. -/
theorem hasWaringDecomp_esymm_even {K : Type*} [Field K] [CharZero K]
    {k n : ℕ} (hk : 2 ≤ k) (hn : 2 * k ≤ n) :
    HasWaringDecomp (2 * k) (evenEsymmRank n k) (esymm (Fin n) K (2 * k)) := by
  classical
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hm : 2 * k - 1 ≤ m := by omega
  let Active := { s : Fin m → Bool // omrActive k m s }
  let e : Fin (evenEsymmRank (m + 1) k) ≃ Active :=
    (Fintype.equivFinOfCardEq (card_omrActive hk hm)).symm
  let scale : K := (2 : K) ^ (2 * k) * (((2 * k).factorial : ℕ) : K)
  have hscale : scale ≠ 0 := by
    apply mul_ne_zero
    · exact pow_ne_zero (2 * k) (by norm_num)
    · exact Nat.cast_ne_zero.2 (Nat.factorial_ne_zero (2 * k))
  let w0 : (Fin m → Bool) → K := fun s => (omrWeight k m (negCount s) : K) / scale
  let a0 : (Fin m → Bool) → Fin (m + 1) → K :=
    fun s => Fin.cases (2 : K) (fun i : Fin m => boolSign K (s i))
  refine ⟨fun t => w0 (e t).1, fun t => a0 (e t).1, ?_⟩
  -- Rewrite the Fin sum as a sum over all tail sign vectors s : Fin m → Bool.
  have hsum_eq :
      (∑ t : Fin (evenEsymmRank (m + 1) k),
        C (w0 (e t).1) * (∑ i : Fin (m + 1), C (a0 (e t).1 i) * X i) ^ (2 * k)) =
      ∑ s : Fin m → Bool, C (w0 s) * (linearForm (a0 s)) ^ (2 * k) := by
    change (∑ t : Fin (evenEsymmRank (m + 1) k),
        C (w0 (e t).1) * (linearForm (a0 (e t).1)) ^ (2 * k)) = _
    rw [Fintype.sum_equiv e _ (fun s : Active => C (w0 s.1) * (linearForm (a0 s.1)) ^ (2 * k))
      (fun _ => rfl)]
    rw [show (∑ s : Active, C (w0 s.1) * (linearForm (a0 s.1)) ^ (2 * k)) =
        ∑ s ∈ Finset.univ.filter (omrActive k m), C (w0 s) * (linearForm (a0 s)) ^ (2 * k) from
      (Finset.sum_subtype (Finset.univ.filter (omrActive k m)) (fun _ => by simp)
        (fun s => C (w0 s) * (linearForm (a0 s)) ^ (2 * k))).symm]
    refine Finset.sum_subset (Finset.subset_univ _) fun s _ hs => ?_
    have hnot : ¬ omrActive k m s := by simpa using hs
    simp [w0, omrWeight_eq_zero_of_not_active hnot]
  rw [hsum_eq]
  ext γ
  rw [coeff_sum]
  by_cases hdeg : (∑ i : Fin (m + 1), γ i) = 2 * k
  · have hfac_ne : (∏ i : Fin (m + 1), ((γ i).factorial : K)) ≠ 0 :=
      Finset.prod_ne_zero_iff.2 fun i _ => Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _)
    apply mul_left_cancel₀ (mul_ne_zero hscale hfac_ne)
    rw [Finset.mul_sum]
    let P : Finset (Fin m) := Finset.univ.filter (fun i : Fin m => Odd (γ i.succ))
    have htail_sum : (∑ i : Fin m, γ i.succ) = 2 * k - γ 0 := by
      rw [Fin.sum_univ_succ] at hdeg
      omega
    have hp_le_tail : P.card ≤ ∑ i : Fin m, γ i.succ := by
      calc
        P.card = ∑ _i ∈ P, 1 := by simp
        _ ≤ ∑ i ∈ P, γ i.succ := by
          refine Finset.sum_le_sum fun i hi => ?_
          rcases (Finset.mem_filter.1 hi).2 with ⟨t, ht⟩
          omega
        _ ≤ ∑ i : Fin m, γ i.succ :=
          Finset.sum_le_univ_sum_of_nonneg (fun _ => Nat.zero_le _)
    have hp_le2k : P.card ≤ 2 * k := by omega
    have hp_parity : P.card % 2 = (∑ i : Fin m, γ i.succ) % 2 := by
      have hmod : ∀ s : Finset (Fin m),
          (s.filter (fun i => Odd (γ i.succ))).card % 2 = (∑ i ∈ s, γ i.succ) % 2 := by
        intro s
        induction s using Finset.induction with
        | empty => simp
        | insert a s ha ih =>
          rw [Finset.filter_insert, Finset.sum_insert ha]
          by_cases ho : Odd (γ a.succ)
          · simp only [ho, ↓reduceIte,
              Finset.card_insert_of_notMem (fun h => ha (Finset.mem_filter.1 h).1)]
            have hmod_a : γ a.succ % 2 = 1 := Nat.odd_iff.1 ho
            omega
          · simp only [ho, ↓reduceIte]
            have hmod_a : γ a.succ % 2 = 0 := Nat.even_iff.1 (Nat.not_odd_iff_even.1 ho)
            omega
      simpa [P] using hmod Finset.univ
    -- Simplify each summand on the RHS using the multinomial identity.
    have hrhs_term : ∀ s : Fin m → Bool,
        (scale * ∏ i : Fin (m + 1), ((γ i).factorial : K)) *
          (C (w0 s) * (linearForm (a0 s)) ^ (2 * k)).coeff γ =
        (((2 * k).factorial : ℕ) : K) * (2 : K) ^ (γ 0) *
          ((omrWeight k m (negCount s) * ∏ i ∈ P, boolSign ℤ (s i) : ℤ) : K) := by
      intro s
      rw [coeff_C_mul]
      have hmul :
          (scale * ∏ i : Fin (m + 1), ((γ i).factorial : K)) *
            (w0 s * ((linearForm (a0 s)) ^ (2 * k)).coeff γ) =
          (scale * w0 s) *
            ((∏ i : Fin (m + 1), ((γ i).factorial : K)) *
              ((linearForm (a0 s)) ^ (2 * k)).coeff γ) := by
        ring
      rw [hmul, factorial_mul_coeff_linearForm_pow (a0 s) (2 * k) γ hdeg]
      have hsw : scale * w0 s = (omrWeight k m (negCount s) : K) := by
        simp only [w0]
        field_simp [hscale]
      have hprod_tail :
          (∏ i : Fin (m + 1), a0 s i ^ γ i) =
            (2 : K) ^ (γ 0) * ((∏ i ∈ P, boolSign ℤ (s i) : ℤ) : K) := by
        rw [Fin.prod_univ_succ]
        simp only [a0, Fin.cases_zero, Fin.cases_succ]
        congr 1
        have hpow_i : ∀ i : Fin m,
            (boolSign K (s i)) ^ (γ i.succ) = if i ∈ P then boolSign K (s i) else 1 := by
          intro i
          by_cases ho : Odd (γ i.succ)
          · have hiP : i ∈ P := Finset.mem_filter.2 ⟨Finset.mem_univ _, ho⟩
            simp only [hiP, ↓reduceIte]
            cases s i
            · simp [boolSign, Odd.neg_one_pow ho]
            · simp [boolSign]
          · have hiP : i ∉ P := by simp [P, ho]
            have he : Even (γ i.succ) := Nat.not_odd_iff_even.1 ho
            simp only [hiP, ↓reduceIte]
            cases s i
            · simp [boolSign, Even.neg_one_pow he]
            · simp [boolSign]
        simp_rw [hpow_i]
        rw [Finset.prod_ite, Finset.prod_const_one, mul_one, Int.cast_prod]
        have hfilt : Finset.univ.filter (fun i : Fin m => i ∈ P) = P := by simp
        rw [hfilt]
        refine Finset.prod_congr rfl fun i _ => ?_
        cases s i <;> simp [boolSign]
      rw [hsw, hprod_tail, Int.cast_mul]
      ring
    simp_rw [hrhs_term, ← Finset.mul_sum, ← Int.cast_sum]
    change (scale * ∏ i : Fin (m + 1), ((γ i).factorial : K)) *
        (esymm (Fin (m + 1)) K (2 * k)).coeff γ =
      (((2 * k).factorial : ℕ) : K) * (2 : K) ^ (γ 0) * ((omrMoment k m P : ℤ) : K)
    rw [omrMoment_eval hk hm P hp_le2k, coeff_esymm_eq]
    by_cases hp_small : P.card ≤ 2 * k - 2
    · -- Non-squarefree case: P.card ≤ 2k - 2.
      have hnot_sf : ¬ ∀ i : Fin (m + 1), γ i ≤ 1 := by
        intro hsf
        have h0 : γ 0 ≤ 1 := hsf 0
        have hp_eq : P.card = ∑ i : Fin m, γ i.succ := by
          have hP : P = Finset.univ.filter (fun i : Fin m => γ i.succ = 1) := by
            ext i
            simp only [P, Finset.mem_filter, Finset.mem_univ, true_and]
            have hi := hsf i.succ
            constructor
            · rintro ⟨t, ht⟩; omega
            · intro h1; rw [h1]; exact odd_one
          rw [hP, Finset.card_eq_sum_ones, Finset.sum_filter]
          refine Finset.sum_congr rfl fun i _ => ?_
          have hi := hsf i.succ
          by_cases h1 : γ i.succ = 1
          · simp [h1]
          · simp [h1]; omega
        omega
      have hne1 : P.card ≠ 2 * k - 1 := by omega
      have hne2 : P.card ≠ 2 * k := by omega
      simp [hdeg, hnot_sf, hne1, hne2]
    · -- Squarefree cases: P.card = 2k - 1 (γ 0 = 1) or P.card = 2k (γ 0 = 0).
      have hp_cases : P.card = 2 * k - 1 ∨ P.card = 2 * k := by omega
      have hγ0_eq : (P.card = 2 * k - 1 ∧ γ 0 = 1) ∨ (P.card = 2 * k ∧ γ 0 = 0) := by
        rcases hp_cases with h1 | h2
        · left; exact ⟨h1, by omega⟩
        · right; exact ⟨h2, by omega⟩
      have hp_eq_tail : P.card = ∑ i : Fin m, γ i.succ := by
        rcases hγ0_eq with ⟨h1, h0⟩ | ⟨h2, h0⟩ <;> omega
      have hsf_tail : ∀ i : Fin m, γ i.succ ≤ 1 := by
        intro i
        by_contra hgt
        have hge2 : 2 ≤ γ i.succ := by omega
        have hstrict : P.card < ∑ j : Fin m, γ j.succ := by
          by_cases ho : Odd (γ i.succ)
          · have hiP : i ∈ P := Finset.mem_filter.2 ⟨Finset.mem_univ _, ho⟩
            have hge3 : 3 ≤ γ i.succ := by rcases ho with ⟨t, ht⟩; omega
            have hsum_P : (∑ _j ∈ P, 1) < ∑ j ∈ P, γ j.succ := by
              refine Finset.sum_lt_sum (fun j hj => ?_) ⟨i, hiP, by omega⟩
              rcases (Finset.mem_filter.1 hj).2 with ⟨t, ht⟩; omega
            have hle_univ : (∑ j ∈ P, γ j.succ) ≤ ∑ j : Fin m, γ j.succ :=
              Finset.sum_le_univ_sum_of_nonneg (fun _ => Nat.zero_le _)
            have hp_card : P.card = ∑ _j ∈ P, 1 := by simp
            omega
          · have hiP : i ∉ P := by simp [P, ho]
            have hsum_P : P.card ≤ ∑ j ∈ Finset.univ.erase i, γ j.succ := by
              have hsub : P ⊆ Finset.univ.erase i := by
                intro j hj
                refine Finset.mem_erase.2 ⟨?_, Finset.mem_univ j⟩
                rintro rfl
                exact hiP hj
              calc
                P.card = ∑ _j ∈ P, 1 := by simp
                _ ≤ ∑ j ∈ P, γ j.succ := by
                  refine Finset.sum_le_sum fun j hj => ?_
                  rcases (Finset.mem_filter.1 hj).2 with ⟨t, ht⟩; omega
                _ ≤ ∑ j ∈ Finset.univ.erase i, γ j.succ :=
                  Finset.sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => Nat.zero_le _)
            have hsplit := Finset.add_sum_erase Finset.univ (fun j : Fin m => γ j.succ)
              (Finset.mem_univ i)
            omega
        omega
      have hγ0_le1 : γ 0 ≤ 1 := by rcases hγ0_eq with ⟨_, h0⟩ | ⟨_, h0⟩ <;> omega
      have hsf : ∀ i : Fin (m + 1), γ i ≤ 1 := fun i => Fin.cases hγ0_le1 hsf_tail i
      have hlhs_fac : (∏ i : Fin (m + 1), ((γ i).factorial : K)) = 1 := by
        refine Finset.prod_eq_one fun i _ => ?_
        have hi := hsf i
        have hfac : (γ i).factorial = 1 := by interval_cases (γ i) <;> rfl
        simp [hfac]
      simp only [hdeg, hsf, implies_true, and_self, ↓reduceIte, mul_one, hlhs_fac]
      rcases hγ0_eq with ⟨h1, h0⟩ | ⟨h2, h0⟩
      · simp only [h1, h0, ↓reduceIte, Int.cast_pow, Int.cast_ofNat, pow_one, scale]
        have hpow : (2 : K) ^ (2 * k) = (2 : K) * (2 : K) ^ (2 * k - 1) := by
          have hk1 : 2 * k = (2 * k - 1) + 1 := by omega
          conv_lhs => rw [hk1, pow_succ']
        rw [hpow]
        ring
      · have hne1 : 2 * k ≠ 2 * k - 1 := by omega
        simp only [h2, hne1, h0, ↓reduceIte, Int.cast_pow, Int.cast_ofNat, pow_zero, mul_one, scale]
        ring
  · rw [coeff_esymm_eq]
    have hcond : ¬ ((∑ i : Fin (m + 1), γ i) = 2 * k ∧ ∀ i : Fin (m + 1), γ i ≤ 1) :=
      fun h => hdeg h.1
    simp only [hcond, ↓reduceIte]
    symm
    refine Finset.sum_eq_zero fun s _ => ?_
    rw [coeff_C_mul, coeff_linearForm_pow_eq_zero_of_sum_ne (a0 s) (2 * k) γ hdeg, mul_zero]

end WaringEsymm4
