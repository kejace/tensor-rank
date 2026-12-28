module

public import WaringEsymm4.LogBorderMacaulayAndSquarefree

/-!
The numerical Macaulay operator, with a bounded search for its leading
binomial coefficient. General numerical superadditivity and the ordinary
shadow/compression theorem remain unproved here. The final reduction states
both missing inputs explicitly and does not assert unconditional Q growth.
-/

@[expose] public section
namespace WaringEsymm4.LogBorder
open QModule

private theorem choose_step {q k : ℕ} (hq : 1 ≤ q) (hk : q ≤ k) :
    Nat.choose k q < Nat.choose (k + 1) q := by
  have hp := Nat.choose_pos (show q - 1 ≤ k by omega)
  have he := Nat.choose_succ_succ' k (q - 1)
  rw [show q - 1 + 1 = q by omega] at he
  omega

private theorem choose_lower (a q : ℕ) (hq : 1 ≤ q) :
    a + 1 ≤ Nat.choose (a + q) q := by
  induction a with
  | zero => simp
  | succ a ih =>
    have hs := choose_step hq (show q ≤ a + q by omega)
    have he : a + 1 + q = (a + q) + 1 := by omega
    rw [he]
    omega

/-- Leading index in the greedy binomial expansion. The cutoff `a + q`
is beyond every admissible index when `q` is positive. -/
def macaulayTop (a q : ℕ) : ℕ :=
  Nat.findGreatest (fun k => Nat.choose k q ≤ a) (a + q)

private theorem top_le_cutoff (a q : ℕ) : macaulayTop a q ≤ a + q :=
  Nat.findGreatest_le _

private theorem top_ge {a q : ℕ} (ha : 0 < a) : q ≤ macaulayTop a q := by
  apply Nat.le_findGreatest (show q ≤ a + q by omega)
  simpa using (show 1 ≤ a by omega)

private theorem top_spec {a q : ℕ} (ha : 0 < a) :
    Nat.choose (macaulayTop a q) q ≤ a := by
  unfold macaulayTop
  apply Nat.findGreatest_spec (P := fun k => Nat.choose k q ≤ a) (show q ≤ a + q by omega)
  simpa using (show 1 ≤ a by omega)

private theorem top_next {a q : ℕ} (ha : 0 < a) (hq : 1 ≤ q) :
    a < Nat.choose (macaulayTop a q + 1) q := by
  have hc := choose_lower a q hq
  have ht := top_spec (q := q) ha
  have hb := top_le_cutoff a q
  have hlt : macaulayTop a q < a + q := by
    by_contra hn
    have he : macaulayTop a q = a + q := by omega
    rw [he] at ht
    omega
  exact Nat.lt_of_not_ge (Nat.findGreatest_is_greatest (P := fun k => Nat.choose k q ≤ a)
    (show macaulayTop a q < macaulayTop a q + 1 by omega)
    (show macaulayTop a q + 1 ≤ a + q by omega))

/-- Greedy Macaulay raising. Degree zero is assigned zero so that the
recursive clause includes the degree-one endpoint without a separate term. -/
def macaulayUp (a : ℕ) : ℕ → ℕ
  | 0 => 0
  | q + 1 => if a = 0 then 0 else
      Nat.choose (macaulayTop a (q + 1) + 1) (q + 2) +
        macaulayUp (a - Nat.choose (macaulayTop a (q + 1)) (q + 1)) q

@[simp] theorem macaulayUp_zero (q : ℕ) : macaulayUp 0 q = 0 := by
  cases q <;> simp [macaulayUp]

/-- The defining recurrence in positive degree. -/
theorem macaulayUp_rec {a q : ℕ} (ha : 0 < a) (hq : 1 ≤ q) :
    macaulayUp a q = Nat.choose (macaulayTop a q + 1) (q + 1) +
      (if q = 1 then 0 else
        macaulayUp (a - Nat.choose (macaulayTop a q) q) (q - 1)) := by
  obtain ⟨r, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : q ≠ 0)
  cases r <;> simp [macaulayUp, Nat.ne_of_gt ha]

private theorem top_eq_of_interval {a q k : ℕ} (ha : 0 < a) (hq : 1 ≤ q)
    (_hk : q ≤ k) (hlo : Nat.choose k q ≤ a)
    (hhi : a < Nat.choose (k + 1) q) : macaulayTop a q = k := by
  have ht := top_spec (q := q) ha
  have hn := top_next ha hq
  have hg := top_ge (q := q) ha
  apply le_antisymm
  · by_contra h
    have hh := Nat.choose_le_choose q (show k + 1 ≤ macaulayTop a q by omega)
    omega
  · by_contra h
    have hh := Nat.choose_le_choose q (show macaulayTop a q + 1 ≤ k by omega)
    omega

/-- A single binomial term raises to the next binomial term. -/
theorem macaulayUp_choose (q s : ℕ) (hq : 1 ≤ q) :
    macaulayUp (Nat.choose (q + s) q) q =
      Nat.choose (q + 1 + s) (q + 1) := by
  have hp := Nat.choose_pos (show q ≤ q + s by omega)
  have ht := top_eq_of_interval hp hq (show q ≤ q + s by omega) le_rfl
    (choose_step hq (show q ≤ q + s by omega))
  rw [macaulayUp_rec hp hq, ht]
  simp [show q + s + 1 = q + 1 + s by omega]

/-- Strict preservation of every binomial threshold. -/
theorem macaulayUp_lt_choose {a q s : ℕ} (hq : 1 ≤ q)
    (ha : a < Nat.choose (q + s) q) :
    macaulayUp a q < Nat.choose (q + 1 + s) (q + 1) := by
  induction q generalizing a s with
  | zero => omega
  | succ q ih =>
    by_cases haz : a = 0
    · subst a
      rw [macaulayUp_zero]
      exact Nat.choose_pos (by omega)
    have hap : 0 < a := by omega
    let k := macaulayTop a (q + 1)
    have hkg : q + 1 ≤ k := top_ge hap
    have hks : k < q + 1 + s := by
      have ht := top_spec (q := q + 1) hap
      change Nat.choose k (q + 1) ≤ a at ht
      by_contra hn
      have hh := Nat.choose_le_choose (q + 1) (show q + 1 + s ≤ k by omega)
      omega
    rw [macaulayUp, ite_eq_right haz]
    change Nat.choose (k + 1) (q + 2) +
      macaulayUp (a - Nat.choose k (q + 1)) q < _
    cases q with
    | zero =>
      simp only [macaulayUp, Nat.add_zero]
      exact (choose_step (by omega : 1 ≤ 2) (by omega : 2 ≤ k + 1)).trans_le
        (Nat.choose_le_choose 2 (by omega))
    | succ q =>
      have hr : a - Nat.choose k (q + 1 + 1) < Nat.choose k (q + 1) := by
        have hn := top_next hap (by omega : 1 ≤ q + 1 + 1)
        have ht := top_spec (q := q + 1 + 1) hap
        change Nat.choose k (q + 1 + 1) ≤ a at ht
        have he := Nat.choose_succ_succ' k (q + 1)
        change a < Nat.choose (k + 1) (q + 1 + 1) at hn
        omega
      have he : q + 1 + (k - (q + 1)) = k := by omega
      have hi := ih (s := k - (q + 1)) (by omega : 1 ≤ q + 1)
        (he.symm ▸ hr)
      have he' : q + 1 + 1 + (k - (q + 1)) = k + 1 := by omega
      simp only [he, he'] at hi
      have hp := Nat.choose_succ_succ' (k + 1) (q + 1 + 1)
      have hm := Nat.choose_le_choose (q + 1 + 1 + 1)
        (show k + 1 + 1 ≤ q + 1 + 1 + 1 + s by omega)
      simp only [Nat.add_assoc, Nat.reduceAdd] at hi hp hm ⊢
      omega

/-- The bounded search computes the maximal admissible binomial index. -/
theorem macaulayTop_maximal {a q : ℕ} (ha : 0 < a) (hq : 1 ≤ q) :
    q ≤ macaulayTop a q ∧ Nat.choose (macaulayTop a q) q ≤ a ∧
      ∀ k, Nat.choose k q ≤ a → k ≤ macaulayTop a q := by
  refine ⟨top_ge ha, top_spec ha, ?_⟩
  intro k hk
  have hn := top_next ha hq
  by_contra h
  have hm := Nat.choose_le_choose q (show macaulayTop a q + 1 ≤ k by omega)
  omega

/-- Macaulay raising is monotone in the layer size. -/
theorem macaulayUp_mono (q : ℕ) : Monotone (fun a => macaulayUp a q) := by
  induction q with
  | zero => intro a b hab; simp [macaulayUp]
  | succ q ih =>
    intro a b hab
    by_cases haz : a = 0
    · subst a; simp
    have hap : 0 < a := by omega
    have hbp : 0 < b := by omega
    let k := macaulayTop a (q + 1)
    let l := macaulayTop b (q + 1)
    have hkg : q + 1 ≤ k := top_ge hap
    have hkl : k ≤ l :=
      (macaulayTop_maximal hbp (by omega)).2.2 k ((top_spec hap).trans hab)
    by_cases he : k = l
    · have he' : macaulayTop a (q + 1) = macaulayTop b (q + 1) := he
      simp only [macaulayUp, ite_eq_right (Nat.ne_of_gt hap),
        ite_eq_right (Nat.ne_of_gt hbp)]
      rw [he']
      exact Nat.add_le_add_left (ih (Nat.sub_le_sub_right hab _)) _
    · have hn := top_next hap (by omega : 1 ≤ q + 1)
      have heq : q + 1 + (k + 1 - (q + 1)) = k + 1 := by omega
      have hn' : a < Nat.choose (q + 1 + (k + 1 - (q + 1))) (q + 1) := by
        simpa only [heq] using hn
      have hu := macaulayUp_lt_choose (by omega : 1 ≤ q + 1) hn'
      have heq' : q + 1 + 1 + (k + 1 - (q + 1)) = k + 2 := by omega
      rw [heq'] at hu
      have hm := Nat.choose_le_choose (q + 1 + 1) (show k + 2 ≤ l + 1 by omega)
      have hb : Nat.choose (l + 1) (q + 1 + 1) ≤ macaulayUp b (q + 1) := by
        rw [macaulayUp, ite_eq_right (Nat.ne_of_gt hbp)]
        exact Nat.le_add_right _ _
      exact (hu.trans_le (hm.trans hb)).le

/-- The endpoint of the recursive definition is the triangular number. -/
theorem macaulayUp_one (a : ℕ) : macaulayUp a 1 = Nat.choose (a + 1) 2 := by
  by_cases ha : a = 0
  · subst a; simp
  have hap : 0 < a := by omega
  have ht : macaulayTop a 1 = a :=
    top_eq_of_interval hap le_rfl hap (by simp) (by simp)
  simp [macaulayUp, ha, ht]

/-- Superadditivity at the degree-one endpoint. -/
theorem macaulayUp_superadditive_one (a b : ℕ) :
    macaulayUp a 1 + macaulayUp b 1 ≤ macaulayUp (a + b) 1 := by
  simp only [macaulayUp_one]
  have ha := Nat.add_one_mul_choose_eq a 1
  have hb := Nat.add_one_mul_choose_eq b 1
  have hab := Nat.add_one_mul_choose_eq (a + b) 1
  simp only [Nat.choose_one_right] at ha hb hab
  nlinarith

private theorem sum_macaulayUp_le {ι : Type*} (t : Finset ι) (f : ι → ℕ)
    (q : ℕ) (hsuper : ∀ a b, macaulayUp a q + macaulayUp b q ≤
      macaulayUp (a + b) q) :
    (∑ i ∈ t, macaulayUp (f i) q) ≤ macaulayUp (∑ i ∈ t, f i) q := by
  classical
  induction t using Finset.induction_on with
  | empty => simp
  | @insert i t hi ih =>
    rw [Finset.sum_insert hi, Finset.sum_insert hi]
    exact (Nat.add_le_add_left ih _).trans (hsuper _ _)

open scoped Classical in
/-- The cyclic decomposition reduces strict Q growth to the ordinary downset
bound and numerical superadditivity. Both inputs are explicit hypotheses;
this is not the unconditional strict-growth theorem. -/
theorem q_module_strict_subbinomial_step_of_growth {n d s : ℕ}
    (L : Set (Monomial n)) (hL : UpperClosed L) (hd : 3 ≤ d)
    (hdown : ∀ (D : Set (Monomial n)) (q : ℕ), 1 ≤ q →
      (∀ ⦃u v⦄, v ∈ D → u ≤ v → u ∈ D) →
      ((ordinaryLayer n (q + 1)).filter (fun u => u ∈ D)).card ≤
        macaulayUp ((ordinaryLayer n q).filter (fun u => u ∈ D)).card q)
    (hsuper : ∀ a b q, 1 ≤ q → macaulayUp a q + macaulayUp b q ≤
      macaulayUp (a + b) q)
    (hstart : (survivors (layer n d) L).card <
      Nat.choose (d - 2 + s) (d - 2)) :
    (survivors (layer n (d + 1)) L).card <
      Nat.choose (d - 1 + s) (d - 1) := by
  classical
  obtain ⟨q, rfl⟩ : ∃ q, d = q + 2 := ⟨d - 2, by omega⟩
  have hq : 1 ≤ q := by omega
  have hcur : (∑ i : Fin n, (cyclicLayer L i q).card) <
      Nat.choose (q + s) q := by
    simpa only [Nat.add_sub_cancel, survivors_card_eq_sum_cyclicLayer] using hstart
  have hcyc (i : Fin n) : (cyclicLayer L i (q + 1)).card ≤
      macaulayUp (cyclicLayer L i q).card q :=
    hdown (cyclicStandard L i) q hq (fun _ _ hv huv => cyclicStandard_downward L hL i hv huv)
  have hsum := Finset.sum_le_sum (fun (i : Fin n) (_ : i ∈ Finset.univ) => hcyc i)
  have hnum := sum_macaulayUp_le Finset.univ
    (fun i : Fin n => (cyclicLayer L i q).card) q (fun a b => hsuper a b q hq)
  have hstrict := macaulayUp_lt_choose hq hcur
  rw [show q + 2 + 1 = (q + 1) + 2 by omega,
    survivors_card_eq_sum_cyclicLayer,
    show q + 2 - 1 = q + 1 by omega]
  exact (hsum.trans hnum).trans_lt hstrict





end WaringEsymm4.LogBorder
