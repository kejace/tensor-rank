module

public import WaringEsymm4.EvenUpperBound
public import WaringEsymm4.BorderRank
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.BigOperators.Ring.Nat
import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities

/-!
# W9 §2: closed-form upper bounds
The odd weights obey Pascal pushforward. At the squarefree-monomial endpoint,
complementary sign vectors pair, giving half of character orthogonality.
The even construction is imported from `EvenUpperBound`.
-/
@[expose] public section
namespace WaringEsymm4
open Finset MvPolynomial

/-- Number of summands in W9 (6). -/
def U_odd (n k : ℕ) : ℕ := ∑ j ∈ range k, n.choose j
/-- Number of summands in W9 (4), in the form W9 (2). -/
def U_even (n k : ℕ) : ℕ := U_odd n k + (n - 1).choose k
/-- The half-cube weight, extended by zero. -/
def oddWeight (k n w : ℕ) : ℤ :=
  if w < k then (-1 : ℤ)^w * (n - k - w).choose (k - 1 - w) else 0
/-- Pascal recurrence, including the boundary of the active range. -/
theorem oddWeight_pushforward {k n w : ℕ} (hk : 1 ≤ k) (hn : 2*k-1 ≤ n) :
    oddWeight k (n+1) w + oddWeight k (n+1) (w+1) = oddWeight k n w := by
  by_cases hw : w+1 < k
  · have hw' : w < k := by omega
    have ha : n+1-k-w = (n-k-w)+1 := by omega
    have hb : k-1-w = (k-1-(w+1))+1 := by omega
    have hc : n+1-k-(w+1) = n-k-w := by omega
    simp only [oddWeight, hw, hw', ↓reduceIte]
    rw [ha, hb, hc, Nat.choose_succ_succ, Nat.cast_add, pow_succ]; ring
  · by_cases hw' : w < k
    · have he : k-1-w = 0 := by omega
      simp [oddWeight, hw, hw', he]
    · simp [oddWeight, hw, hw']
/-- Integer sign moment of the half-cube. -/
def oddMoment (k n : ℕ) (S : Finset (Fin n)) : ℤ :=
  ∑ s : Fin n → Bool, oddWeight k n (negCount s) * ∏ i ∈ S, boolSign ℤ (s i)
private lemma sign_product {n : ℕ} (s : Fin n → Bool) : (∏ i, boolSign ℤ (s i)) = (-1 : ℤ)^negCount s := by
  have h : ∀ i, boolSign ℤ (s i) = if s i = false then -1 else 1 := by intro i; cases s i <;> rfl
  simp_rw [h]; rw [prod_ite, prod_const_one, mul_one, prod_const]; rfl
private lemma oddWeight_base {k w : ℕ} (_hk : 1 ≤ k) :
    oddWeight k (2*k-1) w = if w < k then (-1 : ℤ)^w else 0 := by
  by_cases hw : w < k
  · have h : 2*k-1-k-w = k-1-w := by omega
    simp [oddWeight, hw, h]
  · simp [oddWeight, hw]
private lemma character_orthogonality (n : ℕ) (S : Finset (Fin n)) : (∑ s : Fin n → Bool, (-1 : ℤ)^negCount s * ∏ i ∈ S, boolSign ℤ (s i)) =
      if S.card = n then (2 : ℤ)^n else 0 := by
  have ht : ∀ s : Fin n → Bool,
      (-1 : ℤ)^negCount s * (∏ i ∈ S, boolSign ℤ (s i)) =
        ∏ i, (boolSign ℤ (s i))^(if i ∈ S then 2 else 1) := by
    intro s; rw [← sign_product]
    have hS : (∏ i ∈ S, boolSign ℤ (s i)) =
        ∏ i : Fin n, (boolSign ℤ (s i))^(if i ∈ S then 1 else 0) := by
      rw [← prod_subset (subset_univ S)]
      · exact prod_congr rfl fun i hi => by simp [hi]
      · intro i _ hi; simp [hi]
    rw [hS, ← prod_mul_distrib]; exact prod_congr rfl fun i _ => by split_ifs <;> ring
  simp_rw [ht]; rw [← Fintype.prod_sum (fun (i : Fin n) (b : Bool) =>
    (boolSign ℤ b)^(if i ∈ S then 2 else 1))]
  have hi : ∀ i : Fin n,
      (∑ b : Bool, (boolSign ℤ b)^(if i ∈ S then 2 else 1)) = if i ∈ S then 2 else 0 := by
    intro i; by_cases h : i ∈ S <;> simp [h, boolSign]
  simp_rw [hi]
  by_cases h : S.card = n
  · have he : S = univ := eq_univ_of_card S (by simpa using h)
    simp [he]
  · simp only [h, ↓reduceIte]
    obtain ⟨i, hi⟩ : ∃ i, i ∉ S := by
      by_contra hall; push Not at hall
      exact h (by simp [eq_univ_iff_forall.mpr hall])
    exact prod_eq_zero (mem_univ i) (by simp [hi])

private lemma oddMoment_base {k : ℕ} (hk : 1 ≤ k) (S : Finset (Fin (2*k-1))) (hS : Odd S.card) :
    oddMoment k (2*k-1) S = if S.card = 2*k-1 then (2 : ℤ)^(2*k-2) else 0 := by
  let flip (s : Fin (2*k-1) → Bool) := fun i => !(s i)
  have hf (s : Fin (2*k-1) → Bool) : negCount s + negCount (flip s) = 2*k-1 := by
    have h := card_filter_add_card_filter_not (s := (univ : Finset (Fin (2*k-1))))
      (p := fun i => s i = false)
    have he : (univ.filter fun i => ¬ s i = false) =
        (univ.filter fun i => flip s i = false) := by
      ext i; cases h : s i <;> simp [flip, h]
    simpa only [← he, negCount, card_univ, Fintype.card_fin] using h
  have hi (s : Fin (2*k-1) → Bool) (i) : boolSign ℤ (flip s i) = -boolSign ℤ (s i) := by cases h : s i <;> simp [flip, h, boolSign]
  have hp (s : Fin (2*k-1) → Bool) :
      (∏ i ∈ S, boolSign ℤ (flip s i)) = -(∏ i ∈ S, boolSign ℤ (s i)) := by
    simp_rw [hi]; rw [prod_neg, hS.neg_one_pow, neg_one_mul]
  have hw (s : Fin (2*k-1) → Bool) :
      (-1 : ℤ)^negCount (flip s) = -((-1 : ℤ)^negCount s) := by
    rw [← sign_product, ← sign_product]; simp_rw [hi]
    rw [prod_neg, card_univ, Fintype.card_fin,
      (show Odd (2*k-1) from ⟨k-1, by omega⟩).neg_one_pow, neg_one_mul]
  let f := fun s : Fin (2*k-1) → Bool =>
    oddWeight k (2*k-1) (negCount s) * ∏ i ∈ S, boolSign ℤ (s i)
  have ht (s : Fin (2*k-1) → Bool) : f s + f (flip s) =
      (-1 : ℤ)^negCount s * ∏ i ∈ S, boolSign ℤ (s i) := by
    have hh := hf s
    dsimp [f]; rw [oddWeight_base hk, oddWeight_base hk, hp, hw]
    by_cases h : negCount s < k
    · have hn : ¬ negCount (flip s) < k := by omega
      simp [h, hn]
    · have hn : negCount (flip s) < k := by omega
      simp [h, hn]
  have he : (∑ s, f (flip s)) = ∑ s, f s := by
    apply Fintype.sum_equiv
      (show (Fin (2*k-1) → Bool) ≃ (Fin (2*k-1) → Bool) from
        ⟨flip, flip, by intro s; funext i; simp [flip],
          by intro s; funext i; simp [flip]⟩)
    intro s; rfl
  have hs := congrArg (fun g : (Fin (2*k-1) → Bool) → ℤ => ∑ s, g s) (funext ht)
  simp only [sum_add_distrib, he, character_orthogonality] at hs
  change oddMoment k (2*k-1) S + oddMoment k (2*k-1) S = _ at hs
  have hpow : (2 : ℤ)^(2*k-1) = 2 * (2 : ℤ)^(2*k-2) := by
    have h : 2*k-1 = (2*k-2)+1 := by omega
    rw [h, pow_succ']
  split_ifs at hs ⊢ <;> omega
private lemma oddMoment_step {k m : ℕ} (hk : 1 ≤ k) (hm : 2*k-1 ≤ m) (S : Finset (Fin (m+1))) (i₀ : Fin (m+1)) (hi₀ : i₀ ∉ S) :
    ∃ S' : Finset (Fin m), S'.card = S.card ∧ oddMoment k (m+1) S = oddMoment k m S' := by
  classical
  let S' := univ.filter (fun j : Fin m => i₀.succAbove j ∈ S)
  have hc : S'.card = S.card := by
    have h := Fin.sum_univ_succAbove (fun i => if i ∈ S then (1 : ℕ) else 0) i₀
    simpa [S', hi₀] using h.symm
  refine ⟨S', hc, ?_⟩; unfold oddMoment
  let e : ((Fin m → Bool) × Bool) ≃ (Fin (m+1) → Bool) :=
    (Equiv.prodComm _ _).trans (Fin.insertNthEquiv (fun _ => Bool) i₀)
  rw [← Fintype.sum_equiv e _ _ (fun _ => rfl), Fintype.sum_prod_type]
  refine sum_congr rfl fun s _ => ?_
  have hn (b : Bool) : negCount (Fin.insertNth (α := fun _ => Bool) i₀ b s) =
      negCount s + if b = false then 1 else 0 := by
    have h := Fin.sum_univ_succAbove (fun i =>
      if Fin.insertNth (α := fun _ => Bool) i₀ b s i = false then (1 : ℕ) else 0) i₀
    simpa [negCount, add_comm] using h
  have hp (b : Bool) :
      (∏ i ∈ S, boolSign ℤ (Fin.insertNth (α := fun _ => Bool) i₀ b s i)) =
        ∏ j ∈ S', boolSign ℤ (s j) := by
    have h := Fin.prod_univ_succAbove (fun i => if i ∈ S then
      boolSign ℤ (Fin.insertNth (α := fun _ => Bool) i₀ b s i) else 1) i₀
    simpa [S', hi₀, prod_filter] using h
  simp only [Fintype.sum_bool, e, Equiv.trans_apply, Equiv.prodComm_apply,
    Fin.insertNthEquiv_apply, Prod.swap_prod_mk, hn, hp, Bool.true_eq_false, ↓reduceIte, add_zero]
  rw [← add_mul, oddWeight_pushforward hk hm]
/-- All odd-cardinality sign moments, obtained by deleting unused coordinates. -/
theorem oddMoment_eval {k n : ℕ} (hk : 1 ≤ k) (hn : 2*k-1 ≤ n) (S : Finset (Fin n)) (hS : Odd S.card) (hbound : S.card ≤ 2*k-1) :
    oddMoment k n S = if S.card = 2*k-1 then (2 : ℤ)^(2*k-2) else 0 := by
  have aux : ∀ d n : ℕ, n = (2*k-1)+d → ∀ S : Finset (Fin n),
      Odd S.card → S.card ≤ 2*k-1 →
      oddMoment k n S = if S.card = 2*k-1 then (2 : ℤ)^(2*k-2) else 0 := by
    intro d; induction d with
    | zero =>
      intro n hn S hS _
      have he : n = 2*k-1 := by omega
      subst n; exact oddMoment_base hk S hS
    | succ d ih =>
      intro n hn S hS hb
      obtain ⟨m, rfl⟩ : ∃ m, n = m+1 := ⟨(2*k-1)+d, by omega⟩
      obtain ⟨i, hi⟩ : ∃ i, i ∉ S := by
        by_contra hall; push Not at hall
        have he := eq_univ_iff_forall.mpr hall
        have hc : S.card = m+1 := by simp [he]
        omega
      obtain ⟨S', hc, he⟩ := oddMoment_step hk (by omega) S i hi
      rw [he, ih m (by omega) S' (by simpa [hc] using hS) (by omega), hc]
  exact aux (n-(2*k-1)) n (by omega) S hS hbound
private theorem odd_cube_identity (k n : ℕ) (hk : 1 ≤ k) (hn : 2*k-1 ≤ n) :
    C ((2 : ℤ)^(2*k-2) * ((2*k-1).factorial : ℤ)) * esymm (Fin n) ℤ (2*k-1) =
      ∑ s : Fin n → Bool, C (oddWeight k n (negCount s)) *
        linearForm (fun i => boolSign ℤ (s i))^(2*k-1) := by
  classical
  ext γ; rw [coeff_C_mul, coeff_sum]
  by_cases hd : (∑ i, γ i) = 2*k-1
  · let P := univ.filter (fun i : Fin n => Odd (γ i))
    let r := fun i : Fin n => if Odd (γ i) then 1 else 0
    have hr : ∀ i ∈ (univ : Finset (Fin n)), r i ≤ γ i := by
      intro i _; dsimp [r]; split_ifs with ho
      · rcases ho with ⟨t, ht⟩; omega
      · omega
    have hc : P.card = ∑ i, r i := by simp [P, r]
    have hb : P.card ≤ 2*k-1 := by rw [hc, ← hd]; exact sum_le_sum hr
    have ho : Odd P.card := (odd_sum_iff_odd_card_odd γ).mp
      (by rw [hd]; exact ⟨k-1, by omega⟩)
    have hsf : (∀ i, γ i ≤ 1) ↔ P.card = 2*k-1 := by
      constructor
      · intro h; rw [hc, ← hd]
        apply sum_congr rfl; intro i _
        have hi := h i
        dsimp [r]; interval_cases γ i <;> simp
      · intro h i
        have he : (∑ i, r i) = ∑ i, γ i := by omega
        have hi := (sum_eq_sum_iff_of_le hr).mp he i (mem_univ i)
        have hh : r i ≤ 1 := by dsimp [r]; split_ifs <;> omega
        omega
    have hfac : (∏ i : Fin n, ((γ i).factorial : ℤ)) ≠ 0 :=
      prod_ne_zero_iff.mpr fun _ _ => Int.natCast_ne_zero.mpr (Nat.factorial_ne_zero _)
    apply mul_left_cancel₀ hfac; rw [mul_sum]
    have ht (s : Fin n → Bool) :
        (∏ i, ((γ i).factorial : ℤ)) *
            (C (oddWeight k n (negCount s)) *
              linearForm (fun i => boolSign ℤ (s i))^(2*k-1)).coeff γ =
          ((2*k-1).factorial : ℤ) *
            (oddWeight k n (negCount s) * ∏ i ∈ P, boolSign ℤ (s i)) := by
      rw [coeff_C_mul, mul_left_comm _ (oddWeight k n (negCount s)),
        factorial_mul_coeff_linearForm_pow _ _ γ hd]
      have hp : (∏ i, boolSign ℤ (s i)^γ i) = ∏ i ∈ P, boolSign ℤ (s i) := by
        have hi : ∀ i, boolSign ℤ (s i)^γ i = if i ∈ P then boolSign ℤ (s i) else 1 := by
          intro i
          by_cases ho : Odd (γ i)
          · cases h : s i <;> simp [P, ho, boolSign, ho.neg_one_pow]
          · have he := Nat.not_odd_iff_even.mp ho
            cases h : s i <;> simp [P, ho, boolSign, he.neg_one_pow]
        simp_rw [hi]; simp
      rw [hp]; ring
    simp_rw [ht, ← mul_sum]
    change (∏ i, ((γ i).factorial : ℤ)) *
        ((2 : ℤ)^(2*k-2) * ((2*k-1).factorial : ℤ) *
          (esymm (Fin n) ℤ (2*k-1)).coeff γ) =
        ((2*k-1).factorial : ℤ) * oddMoment k n P
    rw [oddMoment_eval hk hn P ho hb, coeff_esymm_eq]
    by_cases hs : ∀ i, γ i ≤ 1
    · have hp := hsf.mp hs
      have hf : (∏ i, ((γ i).factorial : ℤ)) = 1 := by
        apply prod_eq_one; intro i _; have hi := hs i
        interval_cases γ i <;> rfl
      simp [hd, hs, hp, hf, mul_comm]
    · have hp : P.card ≠ 2*k-1 := fun h => hs (hsf.mpr h)
      simp [hd, hs, hp]
  · rw [coeff_esymm_eq]
    simp only [hd, false_and, ↓reduceIte, mul_zero]
    symm; apply sum_eq_zero; intro s _
    rw [coeff_C_mul, coeff_linearForm_pow_eq_zero_of_sum_ne _ _ γ hd, mul_zero]
private noncomputable def signSubsetEquiv (n : ℕ) : (Fin n → Bool) ≃ Finset (Fin n) := by
  classical
  exact
    { toFun := fun s => univ.filter (fun i => s i = false)
      invFun := fun T i => !(decide (i ∈ T))
      left_inv := by intro s; funext i; cases h : s i <;> simp [h]
      right_inv := by intro T; ext i; by_cases h : i ∈ T <;> simp [h] }
private lemma subset_linearForm (K : Type*) [CommRing K] {n : ℕ} (T : Finset (Fin n)) :
    linearForm (fun i => if i ∈ T then (-1 : K) else 1) =
      (∑ i : Fin n, X i) - 2 * ∑ i ∈ T, (X i : MvPolynomial (Fin n) K) := by
  classical
  have ht : ∀ i : Fin n,
      C (if i ∈ T then (-1 : K) else 1) * X i =
        (X i : MvPolynomial (Fin n) K) - 2 * (if i ∈ T then X i else 0) := by
    intro i; by_cases hi : i ∈ T <;> simp [hi]; ring
  simp only [linearForm, ht, sum_sub_distrib, ← mul_sum, ← sum_filter]
  simp
/-- The integral half-cube identity, before grouping subsets by cardinality. -/
theorem odd_identity_subsets (K : Type*) [CommRing K] (k n : ℕ) (hk : 1 ≤ k) (hn : 2*k-1 ≤ n) :
    (2^(2*k-2) * ((2*k-1).factorial : MvPolynomial (Fin n) K)) *
        esymm (Fin n) K (2*k-1) =
      ∑ T : Finset (Fin n), C (oddWeight k n T.card : K) *
        ((∑ i : Fin n, X i) - 2 * ∑ i ∈ T, X i)^(2*k-1) := by
  classical
  have h := congrArg (MvPolynomial.map (Int.castRingHom K)) (odd_cube_identity k n hk hn)
  have hm : (2^(2*k-2) * ((2*k-1).factorial : MvPolynomial (Fin n) K)) *
        esymm (Fin n) K (2*k-1) =
      ∑ s : Fin n → Bool, C (oddWeight k n (negCount s) : K) *
        linearForm (fun i => boolSign K (s i))^(2*k-1) := by
    simpa [linearForm, boolSign, MvPolynomial.map_esymm, MvPolynomial.map_X, apply_ite] using h
  rw [hm]; apply Fintype.sum_equiv (signSubsetEquiv n); intro s
  have hl : (fun i => boolSign K (s i)) =
      (fun i => if i ∈ signSubsetEquiv n s then (-1 : K) else 1) := by
    funext i; cases h : s i <;> simp [signSubsetEquiv, boolSign, h]
  rw [hl, subset_linearForm]; rfl
/-- W9 (6), with its closed binomial coefficients, over any commutative ring. -/
theorem odd_identity (K : Type*) [CommRing K] (k n : ℕ) (hk : 1 ≤ k) (hn : 2*k-1 ≤ n) :
    (2^(2*k-2) * ((2*k-1).factorial : MvPolynomial (Fin n) K)) *
        esymm (Fin n) K (2*k-1) =
      ∑ w ∈ range k, (-1 : MvPolynomial (Fin n) K)^w *
        ((n-k-w).choose (k-1-w) : MvPolynomial (Fin n) K) *
        ∑ T ∈ (univ : Finset (Fin n)).powersetCard w,
          ((∑ i : Fin n, X i) - 2 * ∑ i ∈ T, X i)^(2*k-1) := by
  classical
  rw [odd_identity_subsets K k n hk hn]
  let f := fun T : Finset (Fin n) => C (oddWeight k n T.card : K) *
    ((∑ i : Fin n, X i) - 2 * ∑ i ∈ T, X i)^(2*k-1)
  have hz : (∑ T : Finset (Fin n), f T) = ∑ T ∈ univ.filter (fun T => T.card < k), f T := by
    symm; apply sum_subset (subset_univ _); intro T _ ht
    have hh : ¬ T.card < k := by simpa using ht
    simp [f, oddWeight, hh]
  change (∑ T, f T) = _
  rw [hz]
  have hfib := sum_fiberwise_eq_sum_filter univ (range k) Finset.card f
  simp only [mem_range] at hfib
  rw [← hfib]
  apply sum_congr rfl; intro w hw
  have he : (univ.filter (fun T : Finset (Fin n) => T.card = w)) = univ.powersetCard w := by ext T; simp
  rw [he, mul_sum]; apply sum_congr rfl; intro T ht
  have hc := (mem_powersetCard.mp ht).2
  simp [f, hc, oddWeight, mem_range.mp hw]
private theorem card_odd_support (n k : ℕ) :
    Fintype.card {T : Finset (Fin n) // T.card < k} = U_odd n k := by
  classical
  have he (w : ℕ) : univ.filter (fun T : Finset (Fin n) => T.card = w) =
      (univ : Finset (Fin n)).powersetCard w := by ext T; simp
  have h := sum_fiberwise_eq_sum_filter (univ : Finset (Finset (Fin n)))
    (range k) Finset.card (fun _ => (1 : ℕ))
  simp only [he, mem_range, sum_const, nsmul_eq_mul, mul_one, Nat.cast_id] at h
  rw [Fintype.card_subtype, ← h]; simp [U_odd]

/-- Exact odd-degree decomposition with the closed-form W9 length. -/
theorem hasWaringDecomp_esymm_odd_general (K : Type*) [Field K] [CharZero K] (k n : ℕ) (hk : 1 ≤ k) (hn : 2*k-1 ≤ n) :
    HasWaringDecomp (2*k-1) (U_odd n k) (esymm (Fin n) K (2*k-1)) := by
  classical
  let A := {T : Finset (Fin n) // T.card < k}
  let e : Fin (U_odd n k) ≃ A := (Fintype.equivFinOfCardEq (card_odd_support n k)).symm
  let scale : K := 2^(2*k-2) * ((2*k-1).factorial : K)
  have hs : scale ≠ 0 := mul_ne_zero (pow_ne_zero _ (by norm_num))
    (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _))
  let a := fun T : Finset (Fin n) => fun i => if i ∈ T then (-1 : K) else 1
  let f := fun T : Finset (Fin n) => C ((oddWeight k n T.card : K) / scale) *
    linearForm (a T)^(2*k-1)
  refine ⟨fun j => (oddWeight k n (e j).val.card : K) / scale, fun j => a (e j).val, ?_⟩
  change esymm (Fin n) K (2*k-1) = ∑ j, f (e j).val
  rw [Fintype.sum_equiv e _ (fun T : A => f T.val) (fun _ => rfl)]
  rw [show (∑ T : A, f T.val) = ∑ T ∈ univ.filter (fun T => T.card < k), f T from
    (sum_subtype _ (fun _ => by simp) f).symm]
  have hz : (∑ T ∈ univ.filter (fun T => T.card < k), f T) = ∑ T, f T := by
    apply sum_subset (subset_univ _); intro T _ ht
    have hh : ¬ T.card < k := by simpa using ht
    simp [f, oddWeight, hh]
  rw [hz]; apply mul_left_cancel₀ (C_ne_zero.mpr hs)
  have hi : C scale * esymm (Fin n) K (2*k-1) =
      ∑ T : Finset (Fin n), C (oddWeight k n T.card : K) *
        ((∑ i : Fin n, X i) - 2 * ∑ i ∈ T, X i)^(2*k-1) := by
    simpa [scale, map_ofNat] using odd_identity_subsets K k n hk hn
  rw [hi, mul_sum]; apply sum_congr rfl; intro T _; dsimp [f]
  rw [← mul_assoc, ← map_mul, mul_div_cancel₀ _ hs, subset_linearForm]
/-- Constant sequences give the corresponding odd complex border bound. -/
theorem hasBorderWaringDecompℂ_esymm_odd_general (k n : ℕ) (hk : 1 ≤ k) (hn : 2*k-1 ≤ n) :
    HasBorderWaringDecompℂ (2*k-1) (U_odd n k) (esymm (Fin n) ℂ (2*k-1)) :=
  WaringEsymm4.HasUnweightedWaringDecomp.toBorderℂ
    ((hasWaringDecomp_iff_hasUnweightedWaringDecomp (K := ℂ) (by omega)).mp
      (hasWaringDecomp_esymm_odd_general ℂ k n hk hn))
/-- Pascal summation identifies the imported even rank with W9 (2). -/
theorem evenEsymmRank_eq_U_even {n k : ℕ} (hn : 1 ≤ n) (hk : 1 ≤ k) :
    evenEsymmRank n k = U_even n k := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m+1 := ⟨n-1, by omega⟩
  obtain ⟨t, rfl⟩ : ∃ t, k = t+1 := ⟨k-1, by omega⟩
  have h : ∀ t : ℕ, (∑ j ∈ range (t+1), (m+1).choose j) =
      2 * (∑ j ∈ range t, m.choose j) + m.choose t := by
    intro t; induction t with
    | zero => simp
    | succ t ih =>
      rw [sum_range_succ, ih, sum_range_succ, Nat.choose_succ_succ]
      simp only [Nat.succ_eq_add_one]; omega
  simp only [evenEsymmRank, U_even, U_odd, Nat.add_sub_cancel, h, Nat.choose_succ_succ, Nat.succ_eq_add_one]
  omega
private theorem quadratic_newton (K : Type*) [CommRing K] (n : ℕ) :
    2 * esymm (Fin n) K 2 = (∑ i : Fin n, X i)^2 -
      ∑ i : Fin n, (X i : MvPolynomial (Fin n) K)^2 := by
  have h := mul_esymm_eq_sum (Fin n) K 2
  have ha : Finset.antidiagonal 2 = {(0,2), (1,1), (2,0)} := by decide
  rw [ha] at h; norm_num [sum_filter, sum_insert, esymm_one, psum] at h
  rw [h]; ring
/-- W9 (4) at `k = 1`; the second weight range is empty. -/
theorem quadratic_identity (K : Type*) [CommRing K] (m : ℕ) :
    8 * esymm (Fin (m+1)) K 2 =
      (m : MvPolynomial (Fin (m+1)) K) * (2*X 0 + ∑ i : Fin m, X i.succ)^2 -
      ∑ j : Fin m, (2*X 0 + (∑ i : Fin m, X i.succ) - 2*X j.succ)^2 := by
  let A : MvPolynomial (Fin (m+1)) K := 2*X 0 + ∑ i : Fin m, X i.succ
  change 8 * esymm (Fin (m+1)) K 2 = (m : MvPolynomial (Fin (m+1)) K)*A^2 -
    ∑ j : Fin m, (A - 2*X j.succ)^2
  have ht (j : Fin m) : (A - 2*X j.succ)^2 = A^2 - 4*A*X j.succ + 4*(X j.succ)^2 := by ring
  simp_rw [ht]; rw [sum_add_distrib, sum_sub_distrib, sum_const, card_univ, Fintype.card_fin,
    nsmul_eq_mul, ← mul_sum, ← mul_sum]
  calc
    8 * esymm (Fin (m+1)) K 2 = 4 * (2 * esymm (Fin (m+1)) K 2) := by ring
    _ = _ := by rw [quadratic_newton, Fin.sum_univ_succ, Fin.sum_univ_succ]; dsimp [A]; ring
private theorem hasWaringDecomp_esymm_two_succ (K : Type*) [Field K] [CharZero K] (m : ℕ) :
    HasWaringDecomp 2 (m+1) (esymm (Fin (m+1)) K 2) := by
  classical
  let a : Fin (m+1) → Fin (m+1) → K := Fin.cases (Fin.cases 2 (fun _ => 1))
    (fun j => Fin.cases 2 (fun i => if i = j then -1 else 1))
  let A : MvPolynomial (Fin (m+1)) K := 2*X 0 + ∑ i : Fin m, X i.succ
  have h0 : linearForm (a 0) = A := by simp [a, A, linearForm, Fin.sum_univ_succ, map_ofNat]
  have hj (j : Fin m) : linearForm (a j.succ) = A - 2*X j.succ := by
    simp only [linearForm, a, Fin.cases_succ, Fin.sum_univ_succ, Fin.cases_zero,
      map_ofNat, Fin.cases_succ]
    have ht (i : Fin m) : C (if i = j then (-1 : K) else 1) * X i.succ =
        (X i.succ : MvPolynomial (Fin (m+1)) K) - 2*(if i = j then X i.succ else 0) := by
      by_cases h : i = j <;> simp [h]; ring
    simp_rw [ht]; rw [sum_sub_distrib, ← mul_sum]
    simp [A]; ring
  refine ⟨Fin.cases ((m : K)/8) (fun _ => -1/8), a, ?_⟩
  change esymm (Fin (m+1)) K 2 = ∑ t, C (Fin.cases ((m : K)/8) (fun _ => -1/8) t) *
    linearForm (a t)^2
  apply mul_left_cancel₀ (show (8 : MvPolynomial (Fin (m+1)) K) ≠ 0 by
    rw [← map_ofNat C 8, C_ne_zero]; norm_num)
  rw [Fin.sum_univ_succ, h0]; simp only [Fin.cases_zero, Fin.cases_succ, hj]
  rw [mul_add, mul_sum, quadratic_identity]
  have hc : (8 : MvPolynomial (Fin (m+1)) K)*C ((m : K)/8) = (m : MvPolynomial (Fin (m+1)) K) := by
    rw [← map_ofNat C 8, ← map_mul]
    change C ((8 : K) * ((m : K)/8)) = C (m : K)
    congr 1; field_simp
  have hn : (8 : MvPolynomial (Fin (m+1)) K)*C (-1/8 : K) = -1 := by rw [← map_ofNat C 8, ← map_mul]; norm_num
  simp only [← mul_assoc, hc, hn, neg_one_mul, sum_neg_distrib, sub_eq_add_neg, A]

/-- W9's even length, including the quadratic endpoint `k = 1`. -/
theorem hasWaringDecomp_esymm_even_general (K : Type*) [Field K] [CharZero K] (k n : ℕ) (hk : 1 ≤ k) (hn : 2*k ≤ n) :
    HasWaringDecomp (2*k) (U_even n k) (esymm (Fin n) K (2*k)) := by
  by_cases hk2 : 2 ≤ k
  · simpa only [evenEsymmRank_eq_U_even (n := n) (k := k) (by omega) hk] using
      (hasWaringDecomp_esymm_even (K := K) hk2 hn)
  · have he : k = 1 := by omega
    subst k
    obtain ⟨m, rfl⟩ : ∃ m, n = m+1 := ⟨n-1, by omega⟩
    simpa [U_even, U_odd, Nat.add_comm] using hasWaringDecomp_esymm_two_succ K m
/-- The even complex border bound with W9's closed-form length. -/
theorem hasBorderWaringDecompℂ_esymm_even_general (k n : ℕ) (hk : 1 ≤ k) (hn : 2*k ≤ n) :
    HasBorderWaringDecompℂ (2*k) (U_even n k) (esymm (Fin n) ℂ (2*k)) :=
  WaringEsymm4.HasUnweightedWaringDecomp.toBorderℂ
    ((hasWaringDecomp_iff_hasUnweightedWaringDecomp (K := ℂ) (by omega)).mp
      (hasWaringDecomp_esymm_even_general ℂ k n hk hn))
/-- The 72-term sextic benchmark. -/
theorem hasBorderWaringDecompℂ_esymm_six_eight_72 :
    HasBorderWaringDecompℂ 6 72 (esymm (Fin 8) ℂ 6) := by
  convert hasBorderWaringDecompℂ_esymm_even_general 3 8 (by decide) (by decide) using 1; decide +kernel
/-- The 93-term septic benchmark. -/
theorem hasBorderWaringDecompℂ_esymm_seven_eight_93 :
    HasBorderWaringDecompℂ 7 93 (esymm (Fin 8) ℂ 7) := by
  convert hasBorderWaringDecompℂ_esymm_odd_general 4 8 (by decide) (by decide) using 1; decide +kernel
/-- The 200-term octic benchmark in nine variables. -/
theorem hasBorderWaringDecompℂ_esymm_eight_nine_200 :
    HasBorderWaringDecompℂ 8 200 (esymm (Fin 9) ℂ 8) := by
  convert hasBorderWaringDecompℂ_esymm_even_general 4 9 (by decide) (by decide) using 1; decide +kernel
/-- The 302-term octic benchmark in ten variables. -/
theorem hasBorderWaringDecompℂ_esymm_eight_ten_302 :
    HasBorderWaringDecompℂ 8 302 (esymm (Fin 10) ℂ 8) := by
  convert hasBorderWaringDecompℂ_esymm_even_general 4 10 (by decide) (by decide) using 1; decide +kernel

end WaringEsymm4
