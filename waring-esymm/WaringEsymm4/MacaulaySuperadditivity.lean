module

public import WaringEsymm4.MacaulayDownsetComplete

/-! Numerical Macaulay inequalities, proved by binomial normalization. -/
namespace WaringEsymm4.LogBorder

private theorem up_choose {d k : ℕ} (hd : 1 ≤ d) (hk : d ≤ k) :
    macaulayUp (k.choose d) d = (k + 1).choose (d + 1) := by
  simpa only [Nat.add_sub_of_le hk, show d + 1 + (k - d) = k + 1 by omega]
    using macaulayUp_choose d (k - d) hd

-- The closed interval version permits a positive remainder even at a threshold.
private theorem up_interval {q k r : ℕ} (hq : 1 ≤ q) (hk : q ≤ k)
    (hr : r ≤ k.choose q) :
    macaulayUp (k.choose (q + 1) + r) (q + 1) =
      (k + 1).choose (q + 2) + macaulayUp r q := by
  rcases lt_or_eq_of_le hr with hr | rfl
  · by_cases h : q + 1 ≤ k
    · exact macaulayUp_binomial_add h hr
    · have he : k = q := by omega
      subst k
      have hz : r = 0 := by simpa using hr
      subst r
      simp
  · rw [Nat.add_comm (k.choose (q + 1)), ← Nat.choose_succ_succ' k q, up_choose (by omega) (by omega),
      up_choose hq hk, Nat.choose_succ_succ' (k + 1) (q + 1)]
    simp only [Nat.add_assoc, Nat.reduceAdd]
    omega

private theorem positive_split {b q : ℕ} (hb : 0 < b) (hq : 1 ≤ q) :
    ∃ l s, q ≤ l ∧ 0 < s ∧ s ≤ l.choose q ∧
      b = l.choose (q + 1) + s := by
  by_cases hb1 : b = 1
  · exact ⟨q, 1, le_rfl, by omega, by simp, by simp [hb1]⟩
  · have hp : 0 < b - 1 := by omega
    let l := macaulayTop (b - 1) (q + 1)
    have ht := macaulayTop_maximal hp (show 1 ≤ q + 1 by omega)
    have hr := macaulayTop_remainder_lt (q := q) hp
    refine ⟨l, b - l.choose (q + 1), by dsimp [l]; omega, ?_, ?_, ?_⟩
    · have hlo : l.choose (q + 1) ≤ b - 1 := ht.2.1
      omega
    · change (b - 1) - l.choose (q + 1) < l.choose q at hr
      have hlo : l.choose (q + 1) ≤ b - 1 := ht.2.1
      omega
    · have hlo : l.choose (q + 1) ≤ b - 1 := ht.2.1
      omega

private theorem pair_one {a b c e : ℕ} (ha : a ≤ c) (hb : b ≤ c)
    (he : a + b = c + e) :
    macaulayUp a 1 + macaulayUp b 1 ≤ macaulayUp c 1 + macaulayUp e 1 := by
  simp only [macaulayUp_one]
  have ha' := Nat.add_one_mul_choose_eq a 1
  have hb' := Nat.add_one_mul_choose_eq b 1
  have hc' := Nat.add_one_mul_choose_eq c 1
  have he' := Nat.add_one_mul_choose_eq e 1
  simp only [Nat.choose_one_right] at ha' hb' hc' he'
  have hca := Nat.sub_add_cancel ha
  have hcb := Nat.sub_add_cancel hb
  nlinarith [Nat.zero_le ((c - a) * (c - b))]

-- One statement contains both superadditivity (e = 0) and the carry bound:
-- if a,b ≤ c = choose k d and a+b = c+e, then Up a + Up b ≤ Up c + Up e.
private def PairBound (d : ℕ) : Prop :=
  ∀ b a c e : ℕ, a ≤ c → b ≤ c → a + b = c + e →
    (e = 0 ∨ ∃ k, d ≤ k ∧ c = k.choose d) →
    macaulayUp a d + macaulayUp b d ≤ macaulayUp c d + macaulayUp e d

private theorem pair_step {q : ℕ} (hq : 1 ≤ q) (lower : PairBound q) :
    PairBound (q + 1) := by
  intro b
  induction b using Nat.strong_induction_on with
  | ind b ih =>
    intro a c e hac hbc he hcap
    by_cases hb : b = 0
    · subst b
      have he0 : e = 0 := by omega
      have hac' : a = c := by omega
      simp [he0, hac']
    by_cases hab : b ≤ a
    · by_cases hac' : a = c
      · have hbe : b = e := by omega
        simp [hac', hbe]
      have hap : 0 < a := by omega
      let k := macaulayTop a (q + 1)
      let r := a - k.choose (q + 1)
      have ht := macaulayTop_maximal hap (show 1 ≤ q + 1 by omega)
      have hk : q + 1 ≤ k := ht.1
      have hlo : k.choose (q + 1) ≤ a := ht.2.1
      have hr : r < k.choose q := macaulayTop_remainder_lt hap
      have haeq : a = k.choose (q + 1) + r := by omega
      obtain ⟨l, s, hl, hs, hsle, hbeq⟩ := positive_split (by omega : 0 < b) hq
      have hlk : l ≤ k := ht.2.2 l (by omega)
      have hsK : s ≤ k.choose q := hsle.trans (Nat.choose_le_choose q hlk)
      have hua : macaulayUp a (q + 1) =
          (k + 1).choose (q + 2) + macaulayUp r q := by
        rw [haeq]
        exact macaulayUp_binomial_add hk hr
      have hub : macaulayUp b (q + 1) =
          (l + 1).choose (q + 2) + macaulayUp s q := by
        rw [hbeq]
        exact up_interval hq hl hsle
      have hbound : (k + 1).choose (q + 1) ≤ c ∨ e = 0 := by
        rcases hcap with he0 | ⟨K, hK, hc⟩
        · exact Or.inr he0
        · have hkK : k < K := by
            by_contra hn
            have hm := Nat.choose_le_choose (q + 1) (show K ≤ k by omega)
            omega
          exact Or.inl (hc ▸ Nat.choose_le_choose (q + 1) hkK)
      have hpas := Nat.choose_succ_succ' k q
      -- Normalize the pair while strictly decreasing its second entry.
      by_cases hsmall : r + s < k.choose q
      · -- Move both remainders to the larger leading binomial.
        have hlower := lower s r (r + s) 0 (by omega) (by omega)
          (by omega) (Or.inl rfl)
        simp only [macaulayUp_zero, Nat.add_zero] at hlower
        have hnewa : k.choose (q + 1) + (r + s) ≤ c := by
          rcases hbound with hbound | he0 <;> omega
        have hnewb : l.choose (q + 1) < b := by omega
        have hrec := ih (l.choose (q + 1)) hnewb
          (k.choose (q + 1) + (r + s)) c e hnewa (by omega) (by omega) hcap
        have hnewbval : macaulayUp (l.choose (q + 1)) (q + 1) =
            (l + 1).choose (q + 2) := by
          simpa using up_interval hq hl (r := 0) (Nat.zero_le _)
        rw [macaulayUp_binomial_add hk hsmall, hnewbval] at hrec
        omega
      · -- Carry to the next binomial; the lower-degree cap bounds the tails.
        let u := r + s - k.choose q
        have hu : u < s := by dsimp [u]; omega
        have hsum : r + s = k.choose q + u := by dsimp [u]; omega
        have hlower := lower s r (k.choose q) u hr.le hsK hsum
          (Or.inr ⟨k, by omega, rfl⟩)
        rw [up_choose hq (show q ≤ k by omega)] at hlower
        have hnewa : (k + 1).choose (q + 1) ≤ c := by
          rcases hbound with hbound | he0 <;> omega
        have hnewb : l.choose (q + 1) + u < b := by omega
        have hrec := ih (l.choose (q + 1) + u) hnewb
          ((k + 1).choose (q + 1)) c e hnewa (by omega) (by omega) hcap
        rw [up_choose (show 1 ≤ q + 1 by omega) (show q + 1 ≤ k + 1 by omega),
          up_interval hq hl (show u ≤ l.choose q by omega)] at hrec
        have hpasup := Nat.choose_succ_succ' (k + 1) (q + 1)
        simp only [Nat.add_assoc, Nat.reduceAdd] at hrec hpasup
        omega
    · have h := ih a (by omega) b c e hbc hac (by omega) hcap
      simpa only [Nat.add_comm] using h

private theorem pair_bound (d : ℕ) (hd : 1 ≤ d) : PairBound d := by
  induction d with
  | zero => omega
  | succ d ih =>
    by_cases hd0 : d = 0
    · subst d
      intro b a c e ha hb he _
      exact pair_one ha hb he
    · exact pair_step (by omega) (ih (by omega))

/-- Carry-bound pair inequality, including zero excess and exact binomial caps. -/
public theorem macaulayUp_pair_bound {q a b c e : ℕ} (hq : 1 ≤ q)
    (ha : a ≤ c) (hb : b ≤ c) (he : a + b = c + e)
    (hcap : e = 0 ∨ ∃ K, q ≤ K ∧ c = K.choose q) :
    macaulayUp a q + macaulayUp b q ≤ macaulayUp c q + macaulayUp e q :=
  pair_bound q hq b a c e ha hb he hcap

/-- Macaulay raising is superadditive in every positive degree. -/
public theorem macaulayUp_superadditive (a b : ℕ) {q : ℕ} (hq : 1 ≤ q) :
    macaulayUp a q + macaulayUp b q ≤ macaulayUp (a + b) q := by
  simpa using pair_bound q hq b a (a + b) 0 (by omega) (by omega)
    (by omega) (Or.inl rfl)

/-- Raising a finite sum dominates the sum of the raised terms. -/
public theorem sum_macaulayUp_le {ι : Type*} (s : Finset ι) (f : ι → ℕ)
    {q : ℕ} (hq : 1 ≤ q) :
    ∑ i ∈ s, macaulayUp (f i) q ≤ macaulayUp (∑ i ∈ s, f i) q := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi, Finset.sum_insert hi]
    exact (Nat.add_le_add_left ih _).trans (macaulayUp_superadditive _ _ hq)

private theorem up_binomial_lower {q : ℕ} (hq : 1 ≤ q) (k : ℕ) :
    (k + 1).choose (q + 2) ≤ macaulayUp (k.choose (q + 1)) q := by
  induction k with
  | zero => simp [Nat.choose_eq_zero_of_lt (show 1 < q + 2 by omega)]
  | succ k ih =>
    by_cases hk : q ≤ k
    · have hs := macaulayUp_superadditive (k.choose q) (k.choose (q + 1)) hq
      rw [← Nat.choose_succ_succ' k q, up_choose hq hk] at hs
      have hp := Nat.choose_succ_succ' (k + 1) (q + 1)
      simp only [Nat.add_assoc, Nat.reduceAdd] at *
      omega
    · have h1 : (k + 1).choose (q + 1) = 0 := Nat.choose_eq_zero_of_lt (by omega)
      have h2 : (k + 1 + 1).choose (q + 2) = 0 := Nat.choose_eq_zero_of_lt (by omega)
      simp only [h1, h2, macaulayUp_zero, le_refl]

/-- Increasing a positive degree by one can only decrease Macaulay raising. -/
public theorem macaulayUp_le_pred {a q : ℕ} (hq : 2 ≤ q) :
    macaulayUp a q ≤ macaulayUp a (q - 1) := by
  obtain ⟨d, rfl⟩ : ∃ d, q = d + 1 := ⟨q - 1, by omega⟩
  rw [show d + 1 - 1 = d by omega]
  by_cases ha : a = 0
  · simp [ha]
  have hap : 0 < a := by omega
  let k := macaulayTop a (d + 1)
  let r := a - k.choose (d + 1)
  have ht := macaulayTop_maximal hap (show 1 ≤ d + 1 by omega)
  have hr : r < k.choose d := macaulayTop_remainder_lt hap
  have he : k.choose (d + 1) + r = a := by
    have hlo : k.choose (d + 1) ≤ a := ht.2.1
    omega
  have hrec := macaulayUp_binomial_add ht.1 hr
  change macaulayUp (k.choose (d + 1) + r) (d + 1) = _ at hrec
  rw [he] at hrec
  rw [hrec]
  exact (Nat.add_le_add_right (up_binomial_lower (by omega : 1 ≤ d) k) _).trans
    (he ▸ macaulayUp_superadditive (k.choose (d + 1)) r (by omega))

/-- Macaulay raising is antitone in the positive degree. -/
public theorem macaulayUp_antitone_degree {a p q : ℕ} (hp : 1 ≤ p) (hpq : p ≤ q) :
    macaulayUp a q ≤ macaulayUp a p := by
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le hpq
  induction r with
  | zero => simp
  | succ r ih =>
    have h := macaulayUp_le_pred (a := a) (q := p + r + 1) (by omega)
    simp only [Nat.add_sub_cancel] at h
    exact h.trans (ih (by omega))


end WaringEsymm4.LogBorder
