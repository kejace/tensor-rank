module

public import WaringEsymm4.SexticEightW54ChartSealed
public import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Tactic.Tauto

/-!
# W54 polynomial-ideal congruence bridge and quotient chart exclusion

This module establishes:
1. The realization identity
   `toPoly 5 (multVar lam u v j p) = normalProduct lam u v j p`.
2. The ideal congruence
   `X j * toPoly 4 p - toPoly 5 (multVar lam u v j p) ∈ familyIdeal lam u v`
   under the diagonal parameter condition `∀ i, u i * v i = 0`.
3. Injectivity of `toPoly 5` modulo `familyIdeal lam u v` (when `∀ i, u i * v i = 0`).
4. Exclusion of the `M₄ = 32` chart in `S ℂ ⧸ familyIdeal lam u v` for any ideal
   `I ⊇ familyIdeal lam u v`.
-/

namespace WaringEsymm4.SexticEightW54ChartCongruence

open Finset MvPolynomial
open SexticEightCubicRigidity SexticEightW54Lefschetz
  SexticEightW54ChartClosure SexticEightW54ChartSealed
open scoped BigOperators

noncomputable section

/-! ### Part 1: Standard exponents, extraction, and injectivity of `toPoly 5` -/

private def binaryExponent (d b : ℕ) : Fin 8 →₀ ℕ :=
  Finsupp.single 0 (d - (b + 2)) + Finsupp.single 1 (b + 2)

private def extractStd5 : S ℂ →ₗ[ℂ] StdPoly 5 where
  toFun p := (fun k => extractLayer k p,
    fun b => lcoeff ℂ (binaryExponent 5 b.val) p)
  map_add' p q := Prod.ext (funext fun _ => map_add _ p q) (funext fun _ => map_add _ p q)
  map_smul' c p := Prod.ext (funext fun _ => map_smul _ c p) (funext fun _ => map_smul _ c p)

private theorem poly_coeff_add (p q : S ℂ) (e : Fin 8 →₀ ℕ) :
    (p + q).coeff e = p.coeff e + q.coeff e := map_add (lcoeff ℂ e) p q

private theorem poly_coeff_sub (p q : S ℂ) (e : Fin 8 →₀ ℕ) :
    (p - q).coeff e = p.coeff e - q.coeff e := map_sub (lcoeff ℂ e) p q

private theorem poly_coeff_zero {n : ℕ} (e : Fin n →₀ ℕ) :
    (0 : MvPolynomial (Fin n) ℂ).coeff e = 0 := map_zero (lcoeff ℂ e)

private theorem finsupp_sum_apply {α : Type*} (s : Finset α) (f : α → Fin 8 →₀ ℕ) (x : Fin 8) :
    (∑ j ∈ s, f j) x = ∑ j ∈ s, f j x := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih => rw [sum_insert ha, sum_insert ha, Finsupp.add_apply, ih]

private theorem subsetPoly_eq_monomial (F : Finset (Fin 7)) :
    subsetPoly F = monomial (∑ j ∈ F, Finsupp.single j.succ 1) (1 : ℂ) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp [subsetPoly, monomial_zero']
  | @insert j F hj ih =>
    rw [subsetPoly, prod_insert hj, ← subsetPoly, ih, sum_insert hj,
      X, monomial_mul_monomial, one_mul]

private theorem adic_monomial (k : ℕ) (F : Finset (Fin 7)) :
    y0 ^ k * subsetPoly F = monomial (adicExponent k F) (1 : ℂ) := by
  rw [subsetPoly_eq_monomial, y0, X_pow_eq_monomial, monomial_mul_monomial, one_mul, adicExponent]

private theorem binary_monomial (a c : ℕ) :
    (y0 : S ℂ) ^ a * y1 ^ c =
      monomial (Finsupp.single 0 a + Finsupp.single 1 c) (1 : ℂ) := by
  rw [y0, y1, X_pow_eq_monomial, X_pow_eq_monomial, monomial_mul_monomial, one_mul]

private theorem adicExponent_apply_zero (k : ℕ) (F : Finset (Fin 7)) :
    adicExponent k F 0 = k := by
  simp only [adicExponent, Finsupp.add_apply, Finsupp.single_eq_same]
  rw [finsupp_sum_apply, sum_eq_zero (fun j _ => Finsupp.single_eq_of_ne (Fin.succ_ne_zero j).symm),
    add_zero]

private theorem adicExponent_apply_succ (k : ℕ) (F : Finset (Fin 7)) (r : Fin 7) :
    adicExponent k F r.succ = if r ∈ F then 1 else 0 := by
  classical
  simp only [adicExponent, Finsupp.add_apply,
    Finsupp.single_eq_of_ne (Fin.succ_ne_zero r), zero_add]
  rw [finsupp_sum_apply]
  have h : ∀ j ∈ F, Finsupp.single j.succ (1 : ℕ) r.succ = if j = r then 1 else 0 := by
    intro j _
    by_cases hj : j = r
    · subst hj; simp
    · rw [ite_eq_right hj, Finsupp.single_eq_of_ne (fun h => hj (Fin.succ_injective _ h.symm))]
  rw [sum_congr rfl h, sum_ite_eq']

private theorem binaryExponent_apply_one (d b : ℕ) :
    binaryExponent d b 1 = b + 2 := by
  simp [binaryExponent, Finsupp.single_eq_of_ne]

private theorem adicExponent_inj {k₁ k₂ : ℕ} {F₁ F₂ : Finset (Fin 7)} :
    adicExponent k₁ F₁ = adicExponent k₂ F₂ ↔ k₁ = k₂ ∧ F₁ = F₂ := by
  refine ⟨fun h => ⟨?_, ?_⟩, fun ⟨hk, hF⟩ => by subst hk; subst hF; rfl⟩
  · simpa only [adicExponent_apply_zero] using congrArg (fun e : Fin 8 →₀ ℕ => e 0) h
  · ext r
    have hr := congrArg (fun e : Fin 8 →₀ ℕ => e r.succ) h
    simp only [adicExponent_apply_succ] at hr
    by_cases h1 : r ∈ F₁ <;> by_cases h2 : r ∈ F₂ <;> simp_all

private theorem binaryExponent_inj {d b₁ b₂ : ℕ} :
    binaryExponent d b₁ = binaryExponent d b₂ ↔ b₁ = b₂ := by
  refine ⟨fun h => ?_, fun h => by subst h; rfl⟩
  have h1 := congrArg (fun e : Fin 8 →₀ ℕ => e 1) h
  simp only [binaryExponent_apply_one] at h1
  omega

private theorem adicExponent_ne_binaryExponent (k : ℕ) (F : Finset (Fin 7)) (d b : ℕ) :
    adicExponent k F ≠ binaryExponent d b := by
  intro h
  have h1 := congrArg (fun e : Fin 8 →₀ ℕ => e 1) h
  have ha : adicExponent k F 1 = if (0 : Fin 7) ∈ F then 1 else 0 := adicExponent_apply_succ k F 0
  rw [ha, binaryExponent_apply_one] at h1
  by_cases h0 : (0 : Fin 7) ∈ F
  · rw [ite_eq_left h0] at h1; omega
  · rw [ite_eq_right h0] at h1; omega

private theorem toPoly_eq_sum_monomial (d : ℕ) (p : StdPoly d) :
    toPoly d p =
      (∑ k : Fin (d + 1), ∑ M : Mon7 (d - k.val),
        p.1 k M • monomial (adicExponent k.val M.val) (1 : ℂ)) +
      ∑ b : Fin (d - 1), p.2 b • monomial (binaryExponent d b.val) (1 : ℂ) := by
  simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk, squarefreePoly,
    mul_sum, mul_smul_comm, adic_monomial, binary_monomial, binaryExponent]

private theorem extractStd5_toPoly5 (q : StdPoly 5) :
    extractStd5 (toPoly 5 q) = q := by
  apply Prod.ext
  · funext k M
    change (toPoly 5 q).coeff (adicExponent k.val M.val) = q.1 k M
    rw [toPoly_eq_sum_monomial, poly_coeff_add, coeff_sum, coeff_sum]
    have hbin : ∑ b : Fin 4,
        (q.2 b • monomial (binaryExponent 5 b.val) (1 : ℂ)).coeff (adicExponent k.val M.val) = 0 :=
      sum_eq_zero fun b _ => by
        rw [coeff_smul, coeff_monomial,
          ite_eq_right (adicExponent_ne_binaryExponent k.val M.val 5 b.val).symm, smul_zero]
    rw [hbin, add_zero, sum_eq_single k]
    · rw [coeff_sum, sum_eq_single M]
      · simp [coeff_monomial]
      · intro M' _ hM'
        rw [coeff_smul, coeff_monomial,
          ite_eq_right (fun heq => hM' (Subtype.ext (adicExponent_inj.mp heq).2)), smul_zero]
      · intro h; exact absurd (mem_univ M) h
    · intro k' _ hk'
      rw [coeff_sum]
      exact sum_eq_zero fun M' _ => by
        rw [coeff_smul, coeff_monomial,
          ite_eq_right (fun heq => hk' (Fin.ext (adicExponent_inj.mp heq).1)), smul_zero]
    · intro h; exact absurd (mem_univ k) h
  · funext b
    change (toPoly 5 q).coeff (binaryExponent 5 b.val) = q.2 b
    rw [toPoly_eq_sum_monomial, poly_coeff_add, coeff_sum, coeff_sum]
    have hadic : ∑ k : Fin 6,
        (∑ M : Mon7 (5 - k.val), q.1 k M • monomial (adicExponent k.val M.val) (1 : ℂ)).coeff
          (binaryExponent 5 b.val) = 0 :=
      sum_eq_zero fun k _ => by
        rw [coeff_sum]
        exact sum_eq_zero fun M _ => by
          rw [coeff_smul, coeff_monomial,
            ite_eq_right (adicExponent_ne_binaryExponent k.val M.val 5 b.val), smul_zero]
    rw [hadic, zero_add, sum_eq_single b]
    · simp [coeff_monomial]
    · intro b' _ hb'
      rw [coeff_smul, coeff_monomial,
        ite_eq_right (fun heq => hb' (Fin.ext (binaryExponent_inj.mp heq))), smul_zero]
    · intro h; exact absurd (mem_univ b) h

/-- The standard quintic realization map `toPoly 5` is injective. -/
public theorem toPoly5_injective : Function.Injective (toPoly 5) :=
  Function.LeftInverse.injective extractStd5_toPoly5

/-! ### Part 2A: `normalProduct` lands in `LinearMap.range (toPoly 5)` -/

private def join7 (r : ℕ) (F : Finset (Fin 6)) : Finset (Fin 7) :=
  (if r = 1 then {0} else ∅) ∪ F.map ⟨Fin.succ, Fin.succ_injective _⟩

private theorem mem_join7_zero (r : ℕ) (F : Finset (Fin 6)) :
    (0 : Fin 7) ∈ join7 r F ↔ r = 1 := by
  by_cases hr : r = 1 <;> simp [join7, hr]

private theorem mem_join7_succ (r : ℕ) (F : Finset (Fin 6)) (i : Fin 6) :
    i.succ ∈ join7 r F ↔ i ∈ F := by
  by_cases hr : r = 1 <;> simp [join7, hr]

private theorem card_join7 {r : ℕ} (hr : r < 2) (F : Finset (Fin 6)) :
    (join7 r F).card = r + F.card := by
  have hdisj : Disjoint (if r = 1 then ({0} : Finset (Fin 7)) else ∅)
      (F.map ⟨Fin.succ, Fin.succ_injective _⟩) := by
    rw [disjoint_left]; intro x hx hmap
    rcases mem_map.mp hmap with ⟨i, _, rfl⟩
    by_cases hr1 : r = 1 <;> simp [hr1] at hx
  rw [join7, card_union_of_disjoint hdisj, card_map]
  interval_cases r <;> simp

private theorem join7_yPart_zPart (M : Finset (Fin 7)) :
    join7 (yPart M) (zPart M) = M := by
  ext j; induction j using Fin.cases with
  | zero => simp [mem_join7_zero, yPart]
  | succ i => simp [mem_join7_succ, zPart]

private theorem yPart_add_card_zPart (M : Finset (Fin 7)) :
    yPart M + (zPart M).card = M.card := by
  have hy : yPart M < 2 := by unfold yPart; split_ifs <;> omega
  rw [← card_join7 hy (zPart M), join7_yPart_zPart]

private theorem adic_std_monomial (k : ℕ) {r : ℕ} (hr : r < 2) (F : Finset (Fin 6)) :
    y0 ^ k * y1 ^ r * zSupport F = monomial (adicExponent k (join7 r F)) (1 : ℂ) := by
  have hy : yPart (join7 r F) = r := by
    simp only [yPart, mem_join7_zero]; interval_cases r <;> simp
  have hz : zPart (join7 r F) = F := by ext i; simp [zPart, mem_join7_succ]
  rw [← adic_monomial, subsetPoly_split, hy, hz, mul_assoc]

private theorem adic_monomial_mem_range5 (k : Fin 6) (M : Mon7 (5 - k.val)) :
    monomial (adicExponent k.val M.val) (1 : ℂ) ∈ LinearMap.range (toPoly 5) := by
  refine ⟨(fun k' => if hk : k' = k then fun M' => if M' = hk ▸ M then 1 else 0 else 0, 0), ?_⟩
  rw [toPoly_eq_sum_monomial]
  simp only [Pi.zero_apply, zero_smul, sum_const_zero, add_zero]
  rw [sum_eq_single k]
  · rw [sum_eq_single M]
    · simp
    · intro M' _ hM'; simp [hM']
    · intro hM; exact absurd (mem_univ M) hM
  · intro k' _ hk'; simp [hk']
  · intro hk; exact absurd (mem_univ k) hk

private theorem monomial_binary_mem_range5 {a c : ℕ} (h : a + c = 5) :
    (y0 : S ℂ) ^ a * y1 ^ c ∈ LinearMap.range (toPoly 5) := by
  by_cases hc : c < 2
  · have hcard : (join7 c ∅).card = 5 - a := by rw [card_join7 hc]; simp; omega
    have hmem := adic_monomial_mem_range5 ⟨a, by omega⟩ ⟨join7 c ∅, hcard⟩
    simpa [← adic_std_monomial a hc ∅, zSupport] using hmem
  · let b : Fin 4 := ⟨c - 2, by omega⟩
    refine ⟨(0, fun b' => if b' = b then 1 else 0), ?_⟩
    rw [toPoly_eq_sum_monomial]
    simp only [Pi.zero_apply, zero_smul, sum_const_zero, zero_add]
    rw [sum_eq_single b]
    · have h1 : 5 - (b.val + 2) = a := by dsimp [b]; omega
      have h2 : b.val + 2 = c := by dsimp [b]; omega
      rw [ite_eq_left rfl, one_smul, binaryExponent, h1, h2, binary_monomial]
    · intro b' _ hb'; simp [hb']
    · intro hb; exact absurd (mem_univ b) hb

private theorem monomial_std_mem_range5 {k b : ℕ} {F : Finset (Fin 6)}
    (hdeg : k + b + F.card = 5) (hstd : F = ∅ ∨ b < 2) :
    y0 ^ k * y1 ^ b * zSupport F ∈ LinearMap.range (toPoly 5) := by
  rcases hstd with rfl | hb
  · simp only [zSupport, prod_empty, mul_one]
    exact monomial_binary_mem_range5 (by simp at hdeg; omega)
  · have hcard : (join7 b F).card = 5 - k := by rw [card_join7 hb]; omega
    rw [adic_std_monomial k hb F]
    exact adic_monomial_mem_range5 ⟨k, by omega⟩ ⟨join7 b F, hcard⟩

private theorem binary_prod_mem_range5 (u v : Fin 6 → ℂ) (F : Finset (Fin 6)) :
    ∀ a c : ℕ, a + c + F.card = 5 →
      (y0 : S ℂ) ^ a * y1 ^ c * ∏ i ∈ F, s u v i ∈ LinearMap.range (toPoly 5) := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    intro a c h; simp only [prod_empty, mul_one]
    exact monomial_binary_mem_range5 (by simpa using h)
  | @insert i F hi ih =>
    intro a c h
    rw [card_insert_of_notMem hi] at h
    rw [prod_insert hi]
    have h1 := (LinearMap.range (toPoly 5)).smul_mem (u i) (ih (a + 1) c (by omega))
    have h2 := (LinearMap.range (toPoly 5)).smul_mem (v i) (ih a (c + 1) (by omega))
    convert (LinearMap.range (toPoly 5)).add_mem h1 h2 using 1
    simp only [s, smul_eq_C_mul, pow_succ]; ring

private theorem reduceSupport_mem_range5 (lam : ℂ) (u v : Fin 6 → ℂ)
    (k b : ℕ) (F : Finset (Fin 6)) (hdeg : k + b + F.card = 5) :
    reduceSupport lam u v k b F ∈ LinearMap.range (toPoly 5) := by
  rw [reduceSupport]
  split_ifs with h
  · exact monomial_std_mem_range5 hdeg h
  · have hb : 2 ≤ b := by omega
    have h1 : C lam * reduceSupport lam u v (k + 2) (b - 2) F ∈ LinearMap.range (toPoly 5) := by
      rw [← smul_eq_C_mul]
      exact (LinearMap.range (toPoly 5)).smul_mem lam
        (reduceSupport_mem_range5 lam u v (k + 2) (b - 2) F (by omega))
    have h2 : (y0 : S ℂ) ^ k * y1 ^ (b - 2) * T lam * ∏ i ∈ F, s u v i ∈
        LinearMap.range (toPoly 5) := by
      have ha := binary_prod_mem_range5 u v F k b hdeg
      have hb' := (LinearMap.range (toPoly 5)).smul_mem lam
        (binary_prod_mem_range5 u v F (k + 2) (b - 2) (by omega))
      convert (LinearMap.range (toPoly 5)).sub_mem ha hb' using 1
      have hp : (y1 : S ℂ) ^ b = y1 ^ (b - 2) * y1 ^ 2 := by
        rw [← pow_add, Nat.sub_add_cancel hb]
      simp only [T, hp, pow_add, smul_eq_C_mul]; ring
    exact (LinearMap.range (toPoly 5)).add_mem h1 h2
termination_by b

private theorem supportProduct_mem_range5 (lam : ℂ) (u v : Fin 6 → ℂ)
    (j : Fin 8) (k b : ℕ) (F : Finset (Fin 6)) (hdeg : k + b + F.card = 4) :
    supportProduct lam u v j k b F ∈ LinearMap.range (toPoly 5) := by
  induction j using Fin.cases with
  | zero => exact reduceSupport_mem_range5 lam u v (k + 1) b F (by omega)
  | succ j =>
    induction j using Fin.cases with
    | zero => exact reduceSupport_mem_range5 lam u v k (b + 1) F (by omega)
    | succ i =>
      simp only [supportProduct, Fin.cases_succ]
      split_ifs with hi
      · have hcard : (F.erase i).card + 1 = F.card := card_erase_add_one hi
        refine (LinearMap.range (toPoly 5)).add_mem ?_ ?_
        · rw [← smul_eq_C_mul]
          exact (LinearMap.range (toPoly 5)).smul_mem _
            (reduceSupport_mem_range5 lam u v (k + 2) b (F.erase i) (by omega))
        · rw [← smul_eq_C_mul]
          exact (LinearMap.range (toPoly 5)).smul_mem _
            (reduceSupport_mem_range5 lam u v k (b + 2) (F.erase i) (by omega))
      · exact reduceSupport_mem_range5 lam u v k b (insert i F)
          (by rw [card_insert_of_notMem hi]; omega)

private theorem normalProduct_mem_range5 (lam : ℂ) (u v : Fin 6 → ℂ)
    (j : Fin 8) (p : StdPoly 4) :
    normalProduct lam u v j p ∈ LinearMap.range (toPoly 5) := by
  refine (LinearMap.range (toPoly 5)).add_mem
    (Submodule.sum_mem _ fun k _ => Submodule.sum_mem _ fun M _ =>
      (LinearMap.range (toPoly 5)).smul_mem _ (supportProduct_mem_range5 lam u v j _ _ _ ?_))
    (Submodule.sum_mem _ fun b _ =>
      (LinearMap.range (toPoly 5)).smul_mem _ (supportProduct_mem_range5 lam u v j _ _ _ ?_))
  · have := M.property; have := yPart_add_card_zPart M.val; omega
  · simp; omega

/-! ### Part 2B: Exact low-layer identification `multVar = extractStd5 ∘ normalProduct` -/

private theorem coeff_binary_eq_zero {e : Fin 8 →₀ ℕ} (he : ∃ i : Fin 6, e (zIndex i) ≠ 0)
    (a c : ℕ) : ((y0 : S ℂ) ^ a * y1 ^ c).coeff e = 0 := by
  rw [binary_monomial, coeff_monomial, ite_eq_right]
  intro h
  rcases he with ⟨i, hi⟩
  have hval := congrArg (fun f : Fin 8 →₀ ℕ => f (zIndex i)) h
  simp only [Finsupp.add_apply, Finsupp.single_apply, (zIndex_ne_zero i).symm,
    (zIndex_ne_one i).symm, ite_false, add_zero] at hval
  exact hi hval.symm

private theorem coeff_binary_prod_eq_zero {e : Fin 8 →₀ ℕ} (he : ∃ i : Fin 6, e (zIndex i) ≠ 0)
    (u v : Fin 6 → ℂ) (F : Finset (Fin 6)) :
    ∀ a c : ℕ, ((y0 : S ℂ) ^ a * y1 ^ c * ∏ r ∈ F, s u v r).coeff e = 0 := by
  classical
  induction F using Finset.induction_on with
  | empty => intro a c; simp only [prod_empty, mul_one]; exact coeff_binary_eq_zero he a c
  | @insert r F hr ih =>
    intro a c; rw [prod_insert hr]
    have hrew : (y0 : S ℂ) ^ a * y1 ^ c * (s u v r * ∏ t ∈ F, s u v t) =
        u r • ((y0 : S ℂ) ^ (a + 1) * y1 ^ c * ∏ t ∈ F, s u v t) +
        v r • ((y0 : S ℂ) ^ a * y1 ^ (c + 1) * ∏ t ∈ F, s u v t) := by
      simp only [s, smul_eq_C_mul, pow_succ]; ring
    rw [hrew, poly_coeff_add, coeff_smul, coeff_smul, ih (a + 1) c, ih a (c + 1)]
    simp

private theorem coeff_reduceSupport_of_zPos (lam : ℂ) (u v : Fin 6 → ℂ)
    {e : Fin 8 →₀ ℕ} (he : ∃ i : Fin 6, e (zIndex i) ≠ 0)
    (k b : ℕ) (F : Finset (Fin 6)) :
    (reduceSupport lam u v k b F).coeff e =
      lam ^ (b / 2) *
        (y0 ^ (k + 2 * (b / 2)) * y1 ^ (b % 2) * zSupport F).coeff e := by
  rw [reduceSupport]
  split_ifs with h
  · rcases h with rfl | hb
    · simp only [zSupport, prod_empty, mul_one, coeff_binary_eq_zero he, mul_zero]
    · simp [Nat.div_eq_of_lt hb, Nat.mod_eq_of_lt hb]
  · have hb : 2 ≤ b := by omega
    have hbin :
        ((y0 : S ℂ) ^ k * y1 ^ (b - 2) * T lam * ∏ i ∈ F, s u v i).coeff e = 0 := by
      have hrew : (y0 : S ℂ) ^ k * y1 ^ (b - 2) * T lam * ∏ i ∈ F, s u v i =
          ((y0 : S ℂ) ^ k * y1 ^ b * ∏ i ∈ F, s u v i) -
            lam • ((y0 : S ℂ) ^ (k + 2) * y1 ^ (b - 2) * ∏ i ∈ F, s u v i) := by
        have hp : (y1 : S ℂ) ^ b = y1 ^ (b - 2) * y1 ^ 2 := by
          rw [← pow_add, Nat.sub_add_cancel hb]
        simp only [T, hp, pow_add, smul_eq_C_mul]; ring
      rw [hrew, poly_coeff_sub, coeff_smul,
        coeff_binary_prod_eq_zero he u v F k b,
        coeff_binary_prod_eq_zero he u v F (k + 2) (b - 2)]
      simp
    rw [poly_coeff_add, hbin, add_zero, coeff_C_mul,
      coeff_reduceSupport_of_zPos lam u v he (k + 2) (b - 2) F]
    have hdiv : b / 2 = (b - 2) / 2 + 1 := by omega
    have hmod : (b - 2) % 2 = b % 2 := by omega
    have hpow : k + 2 + 2 * ((b - 2) / 2) = k + 2 * (b / 2) := by omega
    rw [hmod, hpow, hdiv, pow_succ']; ring
termination_by b

private theorem adicExponent_has_zPos {k : ℕ} (hk : k ≤ 2) (S : Mon7 (5 - k)) :
    ∃ i : Fin 6, adicExponent k S.val (zIndex i) ≠ 0 := by
  have hcard : 3 ≤ S.val.card := by rw [S.property]; omega
  have hne : (S.val.erase 0).Nonempty := by
    rw [← card_pos]
    by_cases h0 : (0 : Fin 7) ∈ S.val
    · rw [card_erase_of_mem h0]; omega
    · rw [erase_eq_of_notMem h0]; omega
  rcases hne with ⟨j, hj⟩
  rcases mem_erase.mp hj with ⟨hj0, hjS⟩
  obtain ⟨i, rfl⟩ := Fin.exists_succ_eq.mpr hj0
  refine ⟨i, ?_⟩
  change adicExponent k S.val i.succ.succ ≠ 0
  rw [adicExponent_apply_succ, ite_eq_left hjS]
  omega

private theorem coeff_supportProduct_zero_low (lam : ℂ) (u v : Fin 6 → ℂ)
    {k : ℕ} (hk : k ≤ 2) (S : Mon7 (5 - k)) (k₀ : ℕ) (M : Finset (Fin 7)) :
    (supportProduct lam u v 0 k₀ (yPart M) (zPart M)).coeff (adicExponent k S.val) =
      if k₀ + 1 = k ∧ M = S.val then 1 else 0 := by
  have he := adicExponent_has_zPos hk S
  have hy : yPart M < 2 := by unfold yPart; split_ifs <;> omega
  simp only [supportProduct, Fin.cases_zero, coeff_reduceSupport_of_zPos lam u v he,
    Nat.div_eq_of_lt hy, Nat.mod_eq_of_lt hy, pow_zero, one_mul, mul_zero, add_zero,
    adic_std_monomial _ hy, join7_yPart_zPart, coeff_monomial, adicExponent_inj]

private theorem coeff_supportProduct_succ_low (lam : ℂ) (u v : Fin 6 → ℂ)
    {k : ℕ} (hk : k ≤ 2) (S : Mon7 (5 - k)) (r : Fin 7) (k₀ : ℕ) (M : Finset (Fin 7)) :
    (supportProduct lam u v r.succ k₀ (yPart M) (zPart M)).coeff (adicExponent k S.val) =
      (if k₀ = k ∧ r ∉ M ∧ insert r M = S.val then 1 else 0) +
      (if k₀ + 2 = k ∧ r ∈ M ∧ M.erase r = S.val then parameters lam u v r else 0) := by
  have he := adicExponent_has_zPos hk S
  have hy : yPart M < 2 := by unfold yPart; split_ifs <;> omega
  induction r using Fin.cases with
  | zero =>
    simp only [supportProduct, Fin.cases_succ, Fin.cases_zero,
      coeff_reduceSupport_of_zPos lam u v he, parameters_zero]
    by_cases h0 : (0 : Fin 7) ∈ M
    · have hj0 : join7 0 (zPart M) = M.erase 0 := by
        ext j; induction j using Fin.cases with
        | zero => simp [mem_join7_zero]
        | succ i => simp [mem_join7_succ, zPart]
      rw [show yPart M = 1 from ite_eq_left h0,
        show (1 + 1) / 2 = 1 from rfl, show (1 + 1) % 2 = 0 from rfl,
        pow_one, mul_one, adic_std_monomial _ (by omega), hj0, coeff_monomial]
      simp [adicExponent_inj, h0]
    · have hj1 : join7 1 (zPart M) = insert 0 M := by
        ext j; induction j using Fin.cases with
        | zero => simp [mem_join7_zero]
        | succ i => simp [mem_join7_succ, zPart]
      rw [show yPart M = 0 from ite_eq_right h0,
        show (0 + 1) / 2 = 0 from rfl, show (0 + 1) % 2 = 1 from rfl,
        pow_zero, one_mul, mul_zero, add_zero, adic_std_monomial _ (by omega), hj1,
        coeff_monomial]
      simp [adicExponent_inj, h0]
  | succ i =>
    have hmem : i ∈ zPart M ↔ i.succ ∈ M := by simp [zPart]
    simp only [supportProduct, Fin.cases_succ, parameters_succ]
    by_cases hi : i.succ ∈ M
    · have hje : join7 (yPart M) ((zPart M).erase i) = M.erase i.succ := by
        ext j; induction j using Fin.cases with
        | zero => simp [mem_join7_zero, yPart, (Fin.succ_ne_zero i).symm]
        | succ t => simp [mem_join7_succ, zPart]
      rw [ite_eq_left (hmem.mpr hi), poly_coeff_add, coeff_C_mul, coeff_C_mul,
        coeff_reduceSupport_of_zPos lam u v he, coeff_reduceSupport_of_zPos lam u v he,
        Nat.div_eq_of_lt hy, Nat.mod_eq_of_lt hy,
        show (yPart M + 2) / 2 = 1 by omega, show (yPart M + 2) % 2 = yPart M by omega,
        pow_zero, one_mul, mul_zero, add_zero, pow_one, mul_one,
        adic_std_monomial _ hy, hje, coeff_monomial]
      simp only [adicExponent_inj, hi, not_true_eq_false, false_and, and_false, ite_false,
        zero_add, true_and]
      split_ifs <;> ring
    · have hji : join7 (yPart M) (insert i (zPart M)) = insert i.succ M := by
        ext j; induction j using Fin.cases with
        | zero => simp [mem_join7_zero, yPart, (Fin.succ_ne_zero i).symm]
        | succ t => simp [mem_join7_succ, zPart]
      rw [ite_eq_right (fun h => hi (hmem.mp h)), coeff_reduceSupport_of_zPos lam u v he,
        Nat.div_eq_of_lt hy, Nat.mod_eq_of_lt hy, pow_zero, one_mul, mul_zero, add_zero,
        adic_std_monomial _ hy, hji, coeff_monomial]
      simp [adicExponent_inj, hi]

private theorem coeff_supportProduct_binary_low (lam : ℂ) (u v : Fin 6 → ℂ)
    {k : ℕ} (hk : k ≤ 2) (S : Mon7 (5 - k)) (j : Fin 8) (b : Fin 3) :
    (supportProduct lam u v j (4 - (b.val + 2)) (b.val + 2) ∅).coeff (adicExponent k S.val) = 0 := by
  have he := adicExponent_has_zPos hk S
  induction j using Fin.cases with
  | zero =>
    simp only [supportProduct, Fin.cases_zero, coeff_reduceSupport_of_zPos lam u v he,
      zSupport, prod_empty, mul_one, coeff_binary_eq_zero he, mul_zero]
  | succ j =>
    induction j using Fin.cases with
    | zero =>
      simp only [supportProduct, Fin.cases_succ, Fin.cases_zero,
        coeff_reduceSupport_of_zPos lam u v he, zSupport, prod_empty, mul_one,
        coeff_binary_eq_zero he, mul_zero]
    | succ i =>
      simp only [supportProduct, Fin.cases_succ, notMem_empty, ite_false,
        coeff_reduceSupport_of_zPos lam u v he]
      have hmod : (b.val + 2) % 2 < 2 := Nat.mod_lt _ (by omega)
      rw [adic_std_monomial _ hmod, coeff_monomial, ite_eq_right, mul_zero]
      intro h; have := (adicExponent_inj.mp h).1; omega

private theorem sum_mon7_mulVar {n : ℕ} (r : Fin 7) (f : SqFree7 n) (S : Mon7 (n + 1)) :
    (∑ M : Mon7 n, f M * if r ∉ M.val ∧ insert r M.val = S.val then (1 : ℂ) else 0) =
      SexticEightW54Lefschetz.mulVar r f S := by
  rw [mulVar_apply]
  by_cases hr : r ∈ S.val
  · rw [dite_eq_left hr]
    let M₀ : Mon7 n := ⟨S.val.erase r, by rw [card_erase_of_mem hr, S.property]; omega⟩
    rw [sum_eq_single M₀]
    · simp [M₀, Finset.insert_erase hr]
    · intro M _ hM
      rw [ite_eq_right, mul_zero]
      rintro ⟨hnot, hins⟩
      exact hM (Subtype.ext (by dsimp only [M₀]; rw [← hins, Finset.erase_insert hnot]))
    · intro h; exact absurd (mem_univ M₀) h
  · rw [dite_eq_right hr]
    exact sum_eq_zero fun M _ => by
      rw [ite_eq_right (fun ⟨_, hins⟩ => hr (hins ▸ mem_insert_self r M.val)), mul_zero]

private theorem sum_mon7_delVar {n : ℕ} (r : Fin 7) (c : ℂ) (f : SqFree7 (n + 1)) (S : Mon7 n) :
    (∑ M : Mon7 (n + 1), f M * if r ∈ M.val ∧ M.val.erase r = S.val then c else 0) =
      c * delVar r f S := by
  rw [delVar_apply]
  by_cases hr : r ∉ S.val
  · rw [dite_eq_left hr]
    let M₀ : Mon7 (n + 1) := ⟨insert r S.val, by rw [card_insert_of_notMem hr, S.property]⟩
    rw [sum_eq_single M₀]
    · simp [M₀, Finset.erase_insert hr, mul_comm]
    · intro M _ hM
      rw [ite_eq_right, mul_zero]
      rintro ⟨hmem, her⟩
      exact hM (Subtype.ext (by dsimp only [M₀]; rw [← her, Finset.insert_erase hmem]))
    · intro h; exact absurd (mem_univ M₀) h
  · rw [dite_eq_right hr, mul_zero]
    exact sum_eq_zero fun M _ => by
      rw [ite_eq_right (fun ⟨_, her⟩ => notMem_erase r M.val (her.symm ▸ not_not.mp hr)), mul_zero]

private theorem multVar_eq_extractStd5_normalProduct (lam : ℂ) (u v : Fin 6 → ℂ)
    (j : Fin 8) (p : StdPoly 4) :
    multVar lam u v j p = extractStd5 (normalProduct lam u v j p) := by
  apply Prod.ext
  · funext k
    rcases k with ⟨k, hk⟩
    match k with
    | 0 =>
      funext S
      change productLayer lam u v j ⟨0, hk⟩ p S =
        (normalProduct lam u v j p).coeff (adicExponent 0 S.val)
      simp only [normalProduct, LinearMap.coe_mk, AddHom.coe_mk, poly_coeff_add, coeff_sum,
        coeff_smul, smul_eq_mul, coeff_supportProduct_binary_low lam u v (by omega : 0 ≤ 2),
        mul_zero, sum_const_zero, add_zero]
      induction j using Fin.cases with
      | zero =>
        simp only [productLayer, Fin.cases_zero, LinearMap.zero_apply, Pi.zero_apply,
          coeff_supportProduct_zero_low lam u v (by omega : 0 ≤ 2)]
        exact (sum_eq_zero fun _ _ => sum_eq_zero fun _ _ => by simp).symm
      | succ r =>
        simp only [productLayer, Fin.cases_succ, LinearMap.comp_apply, layer,
          LinearMap.coe_mk, AddHom.coe_mk,
          coeff_supportProduct_succ_low lam u v (by omega : 0 ≤ 2)]
        symm
        rw [sum_eq_single (0 : Fin 5)]
        · simpa using sum_mon7_mulVar r (p.1 0) S
        · intro k₀ _ hk₀
          exact sum_eq_zero fun _ _ => by simp [show k₀.val ≠ 0 from fun h => hk₀ (Fin.ext h)]
        · intro h; exact absurd (mem_univ 0) h
    | 1 =>
      funext S
      change productLayer lam u v j ⟨1, hk⟩ p S =
        (normalProduct lam u v j p).coeff (adicExponent 1 S.val)
      simp only [normalProduct, LinearMap.coe_mk, AddHom.coe_mk, poly_coeff_add, coeff_sum,
        coeff_smul, smul_eq_mul, coeff_supportProduct_binary_low lam u v (by omega : 1 ≤ 2),
        mul_zero, sum_const_zero, add_zero]
      induction j using Fin.cases with
      | zero =>
        simp only [productLayer, Fin.cases_zero, layer, LinearMap.coe_mk, AddHom.coe_mk,
          coeff_supportProduct_zero_low lam u v (by omega : 1 ≤ 2)]
        symm
        rw [sum_eq_single (0 : Fin 5)]
        · refine (sum_eq_single S ?_ ?_).trans (by simp)
          · intro M _ hM; rw [ite_eq_right (fun ⟨_, heq⟩ => hM (Subtype.ext heq)), mul_zero]
          · intro h; exact absurd (mem_univ _) h
        · intro k₀ _ hk₀
          exact sum_eq_zero fun _ _ => by simp [hk₀]
        · intro h; exact absurd (mem_univ 0) h
      | succ r =>
        simp only [productLayer, Fin.cases_succ, LinearMap.comp_apply, layer,
          LinearMap.coe_mk, AddHom.coe_mk,
          coeff_supportProduct_succ_low lam u v (by omega : 1 ≤ 2)]
        symm
        rw [sum_eq_single (1 : Fin 5)]
        · simpa using sum_mon7_mulVar r (p.1 1) S
        · intro k₀ _ hk₀
          exact sum_eq_zero fun _ _ => by
            simp [show k₀.val ≠ 1 from fun h => hk₀ (Fin.ext h), show k₀.val + 2 ≠ 1 by omega]
        · intro h; exact absurd (mem_univ 1) h
    | 2 =>
      funext S
      change productLayer lam u v j ⟨2, hk⟩ p S =
        (normalProduct lam u v j p).coeff (adicExponent 2 S.val)
      simp only [normalProduct, LinearMap.coe_mk, AddHom.coe_mk, poly_coeff_add, coeff_sum,
        coeff_smul, smul_eq_mul, coeff_supportProduct_binary_low lam u v (by omega : 2 ≤ 2),
        mul_zero, sum_const_zero, add_zero]
      induction j using Fin.cases with
      | zero =>
        simp only [productLayer, Fin.cases_zero, layer, LinearMap.coe_mk, AddHom.coe_mk,
          coeff_supportProduct_zero_low lam u v (by omega : 2 ≤ 2)]
        symm
        rw [sum_eq_single (1 : Fin 5)]
        · refine (sum_eq_single S ?_ ?_).trans (by simp)
          · intro M _ hM; rw [ite_eq_right (fun ⟨_, heq⟩ => hM (Subtype.ext heq)), mul_zero]
          · intro h; exact absurd (mem_univ _) h
        · intro k₀ _ hk₀
          exact sum_eq_zero fun _ _ => by simp [show k₀.val + 1 ≠ 2 from fun h => hk₀ (Fin.ext (by omega))]
        · intro h; exact absurd (mem_univ 1) h
      | succ r =>
        simp only [productLayer, Fin.cases_succ, LinearMap.add_apply, LinearMap.smul_apply,
          LinearMap.comp_apply, layer, LinearMap.coe_mk, AddHom.coe_mk, Pi.add_apply,
          Pi.smul_apply, smul_eq_mul,
          coeff_supportProduct_succ_low lam u v (by omega : 2 ≤ 2)]
        symm
        simp only [mul_add, sum_add_distrib]
        congr 1
        · rw [sum_eq_single (2 : Fin 5)]
          · simpa using sum_mon7_mulVar r (p.1 2) S
          · intro k₀ _ hk₀
            exact sum_eq_zero fun _ _ => by simp [show k₀.val ≠ 2 from fun h => hk₀ (Fin.ext h)]
          · intro h; exact absurd (mem_univ 2) h
        · rw [sum_eq_single (0 : Fin 5)]
          · simpa using sum_mon7_delVar r (parameters lam u v r) (p.1 0) S
          · intro k₀ _ hk₀
            exact sum_eq_zero fun _ _ => by simp [hk₀]
          · intro h; exact absurd (mem_univ 0) h
    | k + 3 => rfl
  · rfl

/-- Exact polynomial realization of the coordinate multiplication maps `multVar`. -/
public theorem toPoly_multVar_eq_normalProduct (lam : ℂ) (u v : Fin 6 → ℂ)
    (j : Fin 8) (p : StdPoly 4) :
    toPoly 5 (multVar lam u v j p) = normalProduct lam u v j p := by
  rw [multVar_eq_extractStd5_normalProduct]
  obtain ⟨q, hq⟩ := normalProduct_mem_range5 lam u v j p
  rw [← hq, extractStd5_toPoly5]

/-! ### Part 3: Congruence modulo `familyIdeal lam u v` -/

/-- Under `∀ i, u i * v i = 0`, `multVar` matches multiplication by `X j` modulo `familyIdeal`. -/
public theorem multVar_congruence (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (j : Fin 8) (p : StdPoly 4) :
    MvPolynomial.X j * toPoly 4 p - toPoly 5 (multVar lam u v j p) ∈
      familyIdeal lam u v := by
  rw [toPoly_multVar_eq_normalProduct]
  simpa only [neg_sub] using (familyIdeal lam u v).neg_mem (normalProduct_congr lam u v huv p j)

/-- Congruence for eight-slot multiplication `slotMult (multVar lam u v)`. -/
public theorem slotMult_congruence (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (g : Fin 8 → StdPoly 4) :
    (∑ j : Fin 8, MvPolynomial.X j * toPoly 4 (g j)) -
        toPoly 5 (slotMult (multVar lam u v) g) ∈ familyIdeal lam u v := by
  have hsum : ∑ j : Fin 8,
      (MvPolynomial.X j * toPoly 4 (g j) - toPoly 5 (multVar lam u v j (g j))) ∈
        familyIdeal lam u v :=
    Submodule.sum_mem _ fun j _ => multVar_congruence lam u v huv j (g j)
  simpa only [slotMult, LinearMap.coe_mk, AddHom.coe_mk, map_sum, sum_sub_distrib] using hsum

/-! ### Part 4A: Injectivity of `toPoly 5` modulo `familyIdeal lam u v` -/

private structure QuadAlg (R : Type*) (c : Fin 7 → R) where
  coeff : Finset (Fin 7) → R

namespace QuadAlg

variable {R : Type*} {c : Fin 7 → R}

@[ext]
private theorem ext {f g : QuadAlg R c} (h : ∀ F, f.coeff F = g.coeff F) : f = g := by
  cases f; cases g; congr; funext F; exact h F

variable [CommRing R]

private instance : Zero (QuadAlg R c) := ⟨⟨0⟩⟩
private instance : One (QuadAlg R c) := ⟨⟨fun F => if F = ∅ then 1 else 0⟩⟩
private instance : Add (QuadAlg R c) := ⟨fun f g => ⟨f.coeff + g.coeff⟩⟩
private instance : Neg (QuadAlg R c) := ⟨fun f => ⟨-f.coeff⟩⟩
private instance : Sub (QuadAlg R c) := ⟨fun f g => ⟨f.coeff - g.coeff⟩⟩
private instance : Mul (QuadAlg R c) :=
  ⟨fun f g => ⟨fun H => ∑ F : Finset (Fin 7),
    f.coeff F * g.coeff (symmDiff F H) * ∏ i ∈ F \ H, c i⟩⟩

private theorem add_coeff (f g : QuadAlg R c) (H : Finset (Fin 7)) :
    (f + g).coeff H = f.coeff H + g.coeff H := rfl

private theorem mul_coeff (f g : QuadAlg R c) (H : Finset (Fin 7)) :
    (f * g).coeff H = ∑ F : Finset (Fin 7),
      f.coeff F * g.coeff (symmDiff F H) * ∏ i ∈ F \ H, c i := rfl

private theorem symmDiff_empty_left (H : Finset (Fin 7)) : symmDiff ∅ H = H := by
  ext x; simp [symmDiff_def]

private theorem mul_comm' (f g : QuadAlg R c) : f * g = g * f := by
  apply QuadAlg.ext; intro H; simp only [mul_coeff]
  refine Fintype.sum_equiv ⟨fun F => symmDiff F H, fun F => symmDiff F H,
    fun F => symmDiff_symmDiff_cancel_right H F,
    fun F => symmDiff_symmDiff_cancel_right H F⟩ _ _ fun F => ?_
  have hs : (symmDiff F H) \ H = F \ H := by ext i; simp [symmDiff_def]; tauto
  simp only [Equiv.coe_fn_mk, symmDiff_symmDiff_cancel_right, hs]; ring

private theorem one_mul' (f : QuadAlg R c) : 1 * f = f := by
  apply QuadAlg.ext; intro H; simp only [mul_coeff]
  rw [sum_eq_single (∅ : Finset (Fin 7))]
  · change (if (∅ : Finset (Fin 7)) = ∅ then 1 else 0) * f.coeff (symmDiff ∅ H) *
      ∏ i ∈ ∅ \ H, c i = f.coeff H
    simp [symmDiff_empty_left]
  · intro F _ hF; change (if F = ∅ then 1 else 0) * _ * _ = 0; simp [hF]
  · intro h; exact absurd (mem_univ ∅) h

private theorem mul_assoc' (f g h : QuadAlg R c) : f * g * h = f * (g * h) := by
  apply QuadAlg.ext; intro K; simp only [mul_coeff, sum_mul, mul_sum]; rw [sum_comm]
  refine sum_congr rfl fun F _ =>
    Fintype.sum_equiv ⟨fun G => symmDiff F G, fun G => symmDiff F G,
      fun G => symmDiff_symmDiff_cancel_left F G,
      fun G => symmDiff_symmDiff_cancel_left F G⟩ _ _ fun G => ?_
  simp only [Equiv.coe_fn_mk]
  have h1 : symmDiff (symmDiff F G) (symmDiff F K) = symmDiff G K := by
    rw [symmDiff_comm F G, symmDiff_assoc, symmDiff_symmDiff_cancel_left]
  have hd1 : Disjoint (F \ G) (G \ K) :=
    disjoint_left.mpr fun i h1 h2 => (mem_sdiff.mp h1).2 (mem_sdiff.mp h2).1
  have hd2 : Disjoint ((symmDiff F G) \ symmDiff F K) (F \ K) :=
    disjoint_left.mpr fun i h1 h2 => by simp only [mem_sdiff, mem_symmDiff] at h1 h2; tauto
  have hu : (F \ G) ∪ (G \ K) = ((symmDiff F G) \ symmDiff F K) ∪ (F \ K) := by
    ext i; simp only [mem_union, mem_sdiff, mem_symmDiff]; tauto
  have hprod : (∏ i ∈ F \ G, c i) * (∏ i ∈ G \ K, c i) =
      (∏ i ∈ (symmDiff F G) \ symmDiff F K, c i) * (∏ i ∈ F \ K, c i) := by
    rw [← prod_union hd1, hu, prod_union hd2]
  rw [h1]
  calc
    f.coeff F * g.coeff (symmDiff F G) * (∏ i ∈ F \ G, c i) * h.coeff (symmDiff G K) *
        (∏ i ∈ G \ K, c i)
      = f.coeff F * g.coeff (symmDiff F G) * h.coeff (symmDiff G K) *
          ((∏ i ∈ F \ G, c i) * (∏ i ∈ G \ K, c i)) := by ring
    _ = f.coeff F * g.coeff (symmDiff F G) * h.coeff (symmDiff G K) *
          ((∏ i ∈ (symmDiff F G) \ symmDiff F K, c i) * (∏ i ∈ F \ K, c i)) := by rw [hprod]
    _ = f.coeff F * (g.coeff (symmDiff F G) * h.coeff (symmDiff G K) *
          (∏ i ∈ (symmDiff F G) \ symmDiff F K, c i)) * (∏ i ∈ F \ K, c i) := by ring

private instance : CommRing (QuadAlg R c) where
  add_assoc a b d := by apply QuadAlg.ext; intro H; exact add_assoc _ _ _
  zero_add a := by apply QuadAlg.ext; intro H; exact zero_add _
  add_zero a := by apply QuadAlg.ext; intro H; exact add_zero _
  nsmul := nsmulRec
  zsmul := zsmulRec
  neg_add_cancel a := by apply QuadAlg.ext; intro H; exact neg_add_cancel _
  add_comm a b := by apply QuadAlg.ext; intro H; exact add_comm _ _
  sub_eq_add_neg a b := by apply QuadAlg.ext; intro H; exact sub_eq_add_neg _ _
  left_distrib a b d := by
    apply QuadAlg.ext; intro H; simp only [mul_coeff, add_coeff, mul_add, add_mul, sum_add_distrib]
  right_distrib a b d := by
    apply QuadAlg.ext; intro H; simp only [mul_coeff, add_coeff, add_mul, sum_add_distrib]
  zero_mul a := by
    apply QuadAlg.ext; intro H; simp only [mul_coeff]
    exact sum_eq_zero fun _ _ => by change (0 : R) * _ * _ = 0; simp
  mul_zero a := by
    apply QuadAlg.ext; intro H; simp only [mul_coeff]
    exact sum_eq_zero fun _ _ => by change _ * (0 : R) * _ = 0; simp
  mul_assoc := mul_assoc'
  one_mul := one_mul'
  mul_one a := (mul_comm' a 1).trans (one_mul' a)
  mul_comm := mul_comm'

private theorem sum_coeff {ι : Type*} (s : Finset ι) (f : ι → QuadAlg R c) (H : Finset (Fin 7)) :
    (∑ x ∈ s, f x).coeff H = ∑ x ∈ s, (f x).coeff H := by
  classical
  induction s using Finset.induction_on with
  | empty => rfl
  | @insert x s hx ih => rw [sum_insert hx, sum_insert hx, add_coeff, ih]

private def ofBase : R →+* QuadAlg R c where
  toFun r := ⟨fun F => if F = ∅ then r else 0⟩
  map_one' := rfl
  map_mul' r s := by
    apply QuadAlg.ext; intro H; simp only [mul_coeff]; rw [sum_eq_single (∅ : Finset (Fin 7))]
    · simp [symmDiff_empty_left]
    · intro F _ hF; simp [hF]
    · intro h; exact absurd (mem_univ ∅) h
  map_zero' := by apply QuadAlg.ext; intro H; simp; rfl
  map_add' r s := by apply QuadAlg.ext; intro H; simp only [add_coeff]; split_ifs <;> simp

private def basis (F : Finset (Fin 7)) : QuadAlg R c :=
  ⟨fun H => if H = F then 1 else 0⟩

private def zeta (j : Fin 7) : QuadAlg R c := basis {j}

private theorem basis_empty : basis (c := c) ∅ = 1 := rfl

private theorem zeta_sq (j : Fin 7) : zeta (c := c) j ^ 2 = ofBase (c j) := by
  rw [sq]; apply QuadAlg.ext; intro H
  simp only [mul_coeff, zeta, basis, ofBase, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk]
  rw [sum_eq_single ({j} : Finset (Fin 7))]
  · by_cases hH : H = ∅
    · subst hH; simp
    · have hne : symmDiff ({j} : Finset (Fin 7)) H ≠ {j} := fun h => hH (by
        simpa [symmDiff_symmDiff_cancel_left] using congrArg (symmDiff ({j} : Finset (Fin 7))) h)
      simp [hne, hH]
  · intro F _ hF; simp [hF]
  · intro h; exact absurd (mem_univ {j}) h

private theorem prod_zeta (F : Finset (Fin 7)) :
    ∏ j ∈ F, zeta (c := c) j = basis F := by
  classical
  induction F using Finset.induction_on with
  | empty => rfl
  | @insert j F hj ih =>
    rw [prod_insert hj, ih]; apply QuadAlg.ext; intro H; simp only [mul_coeff, zeta, basis]
    rw [sum_eq_single ({j} : Finset (Fin 7))]
    · by_cases hH : H = insert j F
      · subst hH
        have hsd : symmDiff ({j} : Finset (Fin 7)) (insert j F) = F := by
          ext x; simp only [mem_symmDiff, mem_singleton, mem_insert]
          by_cases hx : x = j <;> simp [hx, hj]
        have hsdiff : ({j} : Finset (Fin 7)) \ insert j F = ∅ := by ext x; simp; tauto
        simp [hsd, hsdiff]
      · have hne : symmDiff ({j} : Finset (Fin 7)) H ≠ F := fun h => hH (by
          have := congrArg (symmDiff ({j} : Finset (Fin 7))) h
          rw [symmDiff_symmDiff_cancel_left] at this; rw [this]
          ext x; simp only [mem_symmDiff, mem_singleton, mem_insert]
          by_cases hx : x = j <;> simp [hx, hj])
        simp [hne, hH]
    · intro G _ hG; simp [hG]
    · intro h; exact absurd (mem_univ {j}) h

private theorem ofBase_mul_basis (r : R) (F H : Finset (Fin 7)) :
    (ofBase (c := c) r * basis F).coeff H = if H = F then r else 0 := by
  simp only [mul_coeff, ofBase, basis, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk]
  rw [sum_eq_single (∅ : Finset (Fin 7))]
  · simp [symmDiff_empty_left]
  · intro G _ hG; simp [hG]
  · intro h; exact absurd (mem_univ ∅) h

end QuadAlg

private def diagParams (lam : ℂ) (u v : Fin 6 → ℂ) : Fin 7 → Polynomial ℂ :=
  fun r => Polynomial.C (parameters lam u v r) * Polynomial.X ^ 2

private instance (lam : ℂ) (u v : Fin 6 → ℂ) :
    SMul ℂ (QuadAlg (Polynomial ℂ) (diagParams lam u v)) :=
  ⟨fun z f => ⟨fun H => Polynomial.C z * f.coeff H⟩⟩

private instance (lam : ℂ) (u v : Fin 6 → ℂ) :
    Algebra ℂ (QuadAlg (Polynomial ℂ) (diagParams lam u v)) where
  algebraMap := (QuadAlg.ofBase (c := diagParams lam u v)).comp Polynomial.C
  commutes' _ _ := mul_comm _ _
  smul_def' z f := by
    apply QuadAlg.ext; intro H
    change Polynomial.C z * f.coeff H =
      (QuadAlg.ofBase (c := diagParams lam u v) (Polynomial.C z) * f).coeff H
    simp only [QuadAlg.mul_coeff, QuadAlg.ofBase, RingHom.coe_mk, MonoidHom.coe_mk, OneHom.coe_mk]
    rw [sum_eq_single (∅ : Finset (Fin 7))]
    · simp [QuadAlg.symmDiff_empty_left]
    · intro F _ hF; simp [hF]
    · intro h; exact absurd (mem_univ ∅) h

private def evalQuad (lam : ℂ) (u v : Fin 6 → ℂ) :
    S ℂ →ₐ[ℂ] QuadAlg (Polynomial ℂ) (diagParams lam u v) :=
  MvPolynomial.aeval (Fin.cases (QuadAlg.ofBase Polynomial.X) QuadAlg.zeta)

private theorem evalQuad_y0 (lam : ℂ) (u v : Fin 6 → ℂ) :
    evalQuad lam u v y0 = QuadAlg.ofBase Polynomial.X := by
  simp [evalQuad, y0]

private theorem evalQuad_y1 (lam : ℂ) (u v : Fin 6 → ℂ) :
    evalQuad lam u v y1 = QuadAlg.zeta 0 := by
  rw [y1, evalQuad, aeval_X]
  exact Fin.cases_succ (0 : Fin 7)

private theorem evalQuad_z (lam : ℂ) (u v : Fin 6 → ℂ) (i : Fin 6) :
    evalQuad lam u v (z i) = QuadAlg.zeta i.succ := by
  rw [z, evalQuad, aeval_X]
  exact Fin.cases_succ i.succ

private theorem evalQuad_C (lam : ℂ) (u v : Fin 6 → ℂ) (a : ℂ) :
    evalQuad lam u v (C a) = QuadAlg.ofBase (Polynomial.C a) := by
  rw [evalQuad, aeval_C]; rfl

private theorem evalQuad_kills_familyIdeal (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) {p : S ℂ} (hp : p ∈ familyIdeal lam u v) :
    evalQuad lam u v p = 0 := by
  have hT : evalQuad lam u v (T lam) = 0 := by
    rw [T, map_sub, map_mul, map_pow, map_pow, evalQuad_y1, evalQuad_y0, evalQuad_C,
      QuadAlg.zeta_sq, diagParams, parameters_zero, ← map_pow, ← map_mul, sub_self]
  have hker : familyIdeal lam u v ≤ RingHom.ker (evalQuad lam u v).toRingHom := by
    refine Ideal.span_le.mpr ?_
    rintro _ (⟨i, rfl⟩ | ⟨i, rfl⟩)
    · change evalQuad lam u v (q u v i) = 0
      rw [q_diagonal u v i (huv i), map_sub, map_sub, map_mul, map_mul,
        evalQuad_C, evalQuad_C,
        map_pow (evalQuad lam u v), evalQuad_z,
        map_pow (evalQuad lam u v), evalQuad_y0,
        map_pow (evalQuad lam u v), evalQuad_y1,
        QuadAlg.zeta_sq, QuadAlg.zeta_sq, diagParams, diagParams, parameters_zero, parameters_succ,
        ← map_pow, ← map_mul, ← map_mul, ← map_sub, ← map_sub]
      rw [show Polynomial.C (u i ^ 2 + lam * v i ^ 2) * Polynomial.X ^ 2 -
            Polynomial.C (u i ^ 2) * Polynomial.X ^ 2 -
            Polynomial.C (v i ^ 2) * (Polynomial.C lam * Polynomial.X ^ 2) = 0 by
        simp only [map_add, map_mul]; ring, map_zero]
    · change evalQuad lam u v (g lam u v i) = 0
      rw [g, map_mul, hT, zero_mul]
  exact hker hp

private theorem evalQuad_binary_coeff_zero (lam : ℂ) (u v : Fin 6 → ℂ)
    {M : Finset (Fin 7)} (hM0 : M ≠ ∅) (hM1 : M ≠ {0}) (a c : ℕ) :
    (evalQuad lam u v ((y0 : S ℂ) ^ a * y1 ^ c)).coeff M = 0 := by
  have hy1 : ∀ c : ℕ, ∃ r : Polynomial ℂ,
      evalQuad lam u v ((y1 : S ℂ) ^ c) =
        QuadAlg.ofBase r * QuadAlg.basis (if c % 2 = 0 then ∅ else {0}) := by
    intro c; induction c with
    | zero => exact ⟨1, by simp [QuadAlg.basis_empty]⟩
    | succ c ih =>
      rcases ih with ⟨r, hr⟩
      rw [pow_succ, map_mul, hr, evalQuad_y1]
      by_cases hpar : c % 2 = 0
      · refine ⟨r, ?_⟩
        rw [ite_eq_left hpar, ite_eq_right (by omega : (c + 1) % 2 ≠ 0),
          QuadAlg.basis_empty, mul_one]; rfl
      · refine ⟨r * diagParams lam u v 0, ?_⟩
        rw [ite_eq_right hpar, ite_eq_left (by omega : (c + 1) % 2 = 0),
          QuadAlg.basis_empty, mul_one, mul_assoc,
          show QuadAlg.basis (c := diagParams lam u v) {0} * QuadAlg.zeta 0 =
            QuadAlg.ofBase (diagParams lam u v 0) by
            simpa [sq, QuadAlg.zeta] using QuadAlg.zeta_sq (c := diagParams lam u v) 0,
          map_mul]
  rcases hy1 c with ⟨r, hr⟩
  rw [map_mul, hr, map_pow, evalQuad_y0, ← map_pow, ← mul_assoc, ← map_mul,
    QuadAlg.ofBase_mul_basis]
  split_ifs <;> simp_all

private def evalBin (u v : Fin 6 → ℂ) : S ℂ →ₐ[ℂ] MvPolynomial (Fin 2) ℂ :=
  MvPolynomial.aeval (Fin.cases (X 0) (Fin.cases (X 1)
    fun i => C (u i) * X 0 + C (v i) * X 1))

private theorem evalBin_y0 (u v : Fin 6 → ℂ) : evalBin u v y0 = X 0 := by
  rw [y0, evalBin, aeval_X]; rfl

private theorem evalBin_y1 (u v : Fin 6 → ℂ) : evalBin u v y1 = X 1 := by
  rw [y1, evalBin, aeval_X]; rfl

private theorem evalBin_z (u v : Fin 6 → ℂ) (i : Fin 6) :
    evalBin u v (z i) = C (u i) * X 0 + C (v i) * X 1 := by
  rw [z, evalBin, aeval_X]; rfl

private theorem evalBin_C (u v : Fin 6 → ℂ) (a : ℂ) : evalBin u v (C a) = C a := by
  rw [evalBin, aeval_C]; rfl

private theorem evalBin_kills_familyIdeal (lam : ℂ) (u v : Fin 6 → ℂ)
    {p : S ℂ} (hp : p ∈ familyIdeal lam u v) :
    evalBin u v p = 0 := by
  have hker : familyIdeal lam u v ≤ RingHom.ker (evalBin u v).toRingHom := by
    refine Ideal.span_le.mpr ?_
    rintro _ (⟨i, rfl⟩ | ⟨i, rfl⟩)
    · change evalBin u v (q u v i) = 0
      simp only [q, s, map_sub, map_pow, map_add, map_mul, evalBin_C, evalBin_z, evalBin_y0,
        evalBin_y1, sub_self]
    · change evalBin u v (g lam u v i) = 0
      simp only [g, s, map_mul, map_sub, map_add, evalBin_C, evalBin_z, evalBin_y0,
        evalBin_y1, sub_self, mul_zero]
  exact hker hp

/-- Under `∀ i, u i * v i = 0`, `toPoly 5` is injective modulo `familyIdeal lam u v`. -/
public theorem toPoly5_mem_familyIdeal_iff (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (p : StdPoly 5) :
    toPoly 5 p ∈ familyIdeal lam u v ↔ p = 0 := by
  refine ⟨fun hp => ?_, fun hp => by subst hp; simp⟩
  have hq0 := evalQuad_kills_familyIdeal lam u v huv hp
  have hnonbin : ∀ (k : Fin 6) (M : Mon7 (5 - k.val)),
      M.val ≠ ∅ → M.val ≠ {0} → p.1 k M = 0 := by
    intro k M hM0 hM1
    have hcoeff : (evalQuad lam u v (toPoly 5 p)).coeff M.val = 0 := by rw [hq0]; rfl
    have hsub : ∀ F : Finset (Fin 7), evalQuad lam u v (subsetPoly F) = QuadAlg.basis F :=
      fun F => by simp only [subsetPoly, map_prod, evalQuad, aeval_X, Fin.cases_succ, QuadAlg.prod_zeta]
    simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk, squarefreePoly,
      map_add, map_sum, map_smul, QuadAlg.add_coeff, QuadAlg.sum_coeff] at hcoeff
    have hbin : ∑ b : Fin 4, (p.2 b • evalQuad lam u v
        (y0 ^ (5 - (b.val + 2)) * y1 ^ (b.val + 2))).coeff M.val = 0 :=
      sum_eq_zero fun b _ => by
        change Polynomial.C (p.2 b) * _ = 0
        rw [evalQuad_binary_coeff_zero lam u v hM0 hM1, mul_zero]
    rw [hbin, add_zero] at hcoeff
    have hterm : ∀ k' : Fin 6,
        (evalQuad lam u v (y0 ^ k'.val * ∑ M' : Mon7 (5 - k'.val),
          p.1 k' M' • subsetPoly M'.val)).coeff M.val =
        if k' = k then Polynomial.C (p.1 k M) * Polynomial.X ^ k.val else 0 := by
      intro k'
      rw [map_mul, map_pow, evalQuad_y0, ← map_pow, map_sum, mul_sum, QuadAlg.sum_coeff]
      by_cases hk' : k' = k
      · subst k'
        rw [ite_eq_left rfl, sum_eq_single M]
        · rw [map_smul, hsub, mul_smul_comm]
          change Polynomial.C (p.1 k M) *
            (QuadAlg.ofBase (c := diagParams lam u v) (Polynomial.X ^ k.val) *
              QuadAlg.basis M.val).coeff M.val = _
          rw [QuadAlg.ofBase_mul_basis, ite_eq_left rfl]
        · intro M' _ hM'
          rw [map_smul, hsub, mul_smul_comm]
          change Polynomial.C (p.1 k M') *
            (QuadAlg.ofBase (c := diagParams lam u v) (Polynomial.X ^ k.val) *
              QuadAlg.basis M'.val).coeff M.val = 0
          rw [QuadAlg.ofBase_mul_basis, ite_eq_right (fun h => hM' (Subtype.ext h.symm)), mul_zero]
        · intro h; exact absurd (mem_univ M) h
      · rw [ite_eq_right hk']
        exact sum_eq_zero fun M' _ => by
          rw [map_smul, hsub, mul_smul_comm]
          change Polynomial.C (p.1 k' M') *
            (QuadAlg.ofBase (c := diagParams lam u v) (Polynomial.X ^ k'.val) *
              QuadAlg.basis M'.val).coeff M.val = 0
          have hne : M.val ≠ M'.val := fun heq => hk' (Fin.ext (by
            have h1 := M.property; have h2 := M'.property; rw [heq] at h1; omega))
          rw [QuadAlg.ofBase_mul_basis, ite_eq_right hne, mul_zero]
    simp only [hterm, sum_ite_eq', mem_univ, ite_true] at hcoeff
    simpa [Polynomial.coeff_C_mul, Polynomial.coeff_X_pow] using
      congrArg (fun f : Polynomial ℂ => f.coeff k.val) hcoeff
  have hM5 : ∀ M : Mon7 (5 - (5 : Fin 6).val), M = ⟨∅, rfl⟩ :=
    fun M => Subtype.ext (card_eq_zero.mp M.property)
  let M40 : Mon7 (5 - (4 : Fin 6).val) := ⟨{0}, rfl⟩
  let c : Fin 6 → ℂ := fun i =>
    if hi : i.val = 0 then p.1 5 ⟨∅, rfl⟩
    else if hi1 : i.val = 1 then p.1 4 M40
    else p.2 ⟨i.val - 2, by omega⟩
  have hbin_sum : ∑ i : Fin 6,
      c i • monomial (Finsupp.single (0 : Fin 2) (5 - i.val) + Finsupp.single 1 i.val) (1 : ℂ) = 0 := by
    have h0 := evalBin_kills_familyIdeal lam u v hp
    rw [← h0]
    simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk, squarefreePoly,
      map_add, map_sum, map_mul, map_smul, map_pow, evalBin_y0, evalBin_y1]
    have hadic_split : ∑ k : Fin 6, (X 0 : MvPolynomial (Fin 2) ℂ) ^ k.val *
        ∑ M : Mon7 (5 - k.val), p.1 k M • evalBin u v (subsetPoly M.val) =
        p.1 5 ⟨∅, rfl⟩ • monomial (Finsupp.single 0 5 + Finsupp.single 1 0) (1 : ℂ) +
        p.1 4 M40 • monomial (Finsupp.single 0 4 + Finsupp.single 1 1) (1 : ℂ) := by
      have hz : ∀ k : Fin 6, k.val ≤ 3 →
          ∑ M : Mon7 (5 - k.val), p.1 k M • evalBin u v (subsetPoly M.val) = 0 :=
        fun k hk => sum_eq_zero fun M _ => by
          have hM0 : M.val ≠ ∅ := fun h => by have := M.property; rw [h] at this; simp at this; omega
          have hM1 : M.val ≠ {0} := fun h => by have := M.property; rw [h] at this; simp at this; omega
          rw [hnonbin k M hM0 hM1, zero_smul]
      rw [Fin.sum_univ_six, hz 0 (by decide), hz 1 (by decide), hz 2 (by decide), hz 3 (by decide)]
      simp only [mul_zero, zero_add]
      rw [add_comm]
      congr 1
      · rw [sum_eq_single ⟨∅, rfl⟩]
        · simp only [subsetPoly, prod_empty, map_one, mul_smul_comm, mul_one,
            X_pow_eq_monomial, Finsupp.single_zero, add_zero]; rfl
        · intro M _ hM; exact absurd (hM5 M) hM
        · intro h; exact absurd (mem_univ _) h
      · rw [sum_eq_single M40]
        · have hs0 : evalBin u v (subsetPoly M40.val) = X 1 := by
            simp only [M40, subsetPoly, prod_singleton]; exact evalBin_y1 u v
          rw [hs0, mul_smul_comm, X_pow_eq_monomial, X, monomial_mul_monomial, one_mul]; rfl
        · intro M _ hM
          have hM0 : M.val ≠ ∅ := fun h => by have := M.property; rw [h] at this; simp at this
          rw [hnonbin 4 M hM0 (fun h => hM (Subtype.ext h)), zero_smul]
        · intro h; exact absurd (mem_univ M40) h
    rw [hadic_split, Fin.sum_univ_six, Fin.sum_univ_four]
    simp only [c, Fin.val_zero, Fin.val_one, Fin.val_two, ↓reduceDIte,
      show (3 : Fin 6).val = 3 from rfl, show (4 : Fin 6).val = 4 from rfl,
      show (5 : Fin 6).val = 5 from rfl, show (3 : Fin 4).val = 3 from rfl,
      X_pow_eq_monomial, monomial_mul_monomial, one_mul]
    abel
  have hc0 : ∀ i : Fin 6, c i = 0 := fun i => by
    have h := congrArg (fun f : MvPolynomial (Fin 2) ℂ =>
      f.coeff (Finsupp.single (0 : Fin 2) (5 - i.val) + Finsupp.single 1 i.val)) hbin_sum
    rw [coeff_sum, poly_coeff_zero, sum_eq_single i] at h
    · simpa [coeff_smul, coeff_monomial] using h
    · intro j _ hj
      rw [coeff_smul, coeff_monomial, ite_eq_right, smul_zero]
      intro heq
      have h1 := congrArg (fun f : Fin 2 →₀ ℕ => f 1) heq
      simp only [Finsupp.add_apply, Finsupp.single_eq_same,
        Finsupp.single_eq_of_ne (by decide : (1 : Fin 2) ≠ 0), zero_add] at h1
      exact hj (Fin.ext h1)
    · intro h; exact absurd (mem_univ i) h
  apply Prod.ext
  · funext k M
    by_cases hM0 : M.val = ∅
    · have hk : k = 5 := Fin.ext (by
        change k.val = 5; have := M.property; rw [hM0] at this; simp at this; omega)
      subst hk; rw [hM5 M]; exact hc0 0
    · by_cases hM1 : M.val = {0}
      · have hk : k = 4 := Fin.ext (by
          change k.val = 4; have := M.property; rw [hM1] at this; simp at this; omega)
        subst hk; rw [show M = M40 from Subtype.ext hM1]; exact hc0 1
      · exact hnonbin k M hM0 hM1
  · funext b
    have hb := hc0 ⟨b.val + 2, by omega⟩
    dsimp only [c] at hb
    rw [dite_eq_right (by omega), dite_eq_right (by omega)] at hb
    simpa [Nat.add_sub_cancel] using hb

/-- The composite `StdPoly 5 → S ℂ → S ℂ ⧸ familyIdeal lam u v` is injective when `u_i v_i = 0`. -/
public theorem quotient_toPoly5_injective (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) :
    Function.Injective
      ((Ideal.Quotient.mkₐ ℂ (familyIdeal lam u v)).toLinearMap.comp (toPoly 5)) := by
  rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
  intro p hp
  change Ideal.Quotient.mk (familyIdeal lam u v) (toPoly 5 p) = 0 at hp
  exact (toPoly5_mem_familyIdeal_iff lam u v huv p).mp (Ideal.Quotient.eq_zero_iff_mem.mp hp)

/-! ### Part 4B: Consequences for graded ideals `I ⊇ familyIdeal lam u v` -/

private theorem subsetPoly_isHomogeneous (F : Finset (Fin 7)) :
    (subsetPoly F).IsHomogeneous F.card := by
  classical
  induction F using Finset.induction_on with
  | empty => simpa [subsetPoly] using isHomogeneous_one (Fin 8) ℂ
  | @insert j F hj ih =>
    rw [subsetPoly, prod_insert hj, ← subsetPoly, card_insert_of_notMem hj, add_comm]
    exact (isHomogeneous_X ℂ j.succ).mul ih

/-- Every standard coordinate vector realizes a homogeneous polynomial of degree `d`. -/
public theorem toPoly_isHomogeneous (d : ℕ) (p : StdPoly d) :
    (toPoly d p).IsHomogeneous d := by
  change toPoly d p ∈ homogeneousSubmodule (Fin 8) ℂ d
  simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk, squarefreePoly]
  refine Submodule.add_mem _ (Submodule.sum_mem _ fun k _ => ?_) (Submodule.sum_mem _ fun b _ => ?_)
  · rw [mul_sum]
    refine Submodule.sum_mem _ fun M _ => ?_
    rw [mul_smul_comm]
    refine Submodule.smul_mem _ _ ?_
    have hdeg : k.val + M.val.card = d := by rw [M.property]; omega
    have hm := (isHomogeneous_X_pow (0 : Fin 8) k.val).mul (subsetPoly_isHomogeneous M.val)
    rw [hdeg] at hm
    exact hm
  · refine Submodule.smul_mem _ _ ?_
    have hdeg : (d - (b.val + 2)) + (b.val + 2) = d := by omega
    have hm : ((y0 : S ℂ) ^ (d - (b.val + 2)) * y1 ^ (b.val + 2)).IsHomogeneous
        ((d - (b.val + 2)) + (b.val + 2)) :=
      (isHomogeneous_X_pow (R := ℂ) (0 : Fin 8) (d - (b.val + 2))).mul
        (isHomogeneous_X_pow (R := ℂ) (1 : Fin 8) (b.val + 2))
    rw [hdeg] at hm
    exact hm

/-- Any quintic with vanishing squarefree part lies in the square ideal `Q`. -/
public theorem toPoly5_mem_squareIdeal_of_sf_eq_zero (q : StdPoly 5) (hq : sf 4 q = 0) :
    toPoly 5 q ∈ squareIdeal ℂ := by
  have hq0 : q.1 0 = 0 := congrArg Prod.fst hq
  have hq1 : q.1 1 = 0 := congrArg Prod.snd hq
  simp only [toPoly, LinearMap.coe_mk, AddHom.coe_mk]
  refine (squareIdeal ℂ).add_mem (Submodule.sum_mem _ fun k _ => ?_)
    (Submodule.sum_mem _ fun b _ => ?_)
  · by_cases hk : k.val < 2
    · rcases k with ⟨v, hv⟩
      interval_cases v <;> simp [hq0, hq1]
    · have hp : (y0 : S ℂ) ^ k.val = (X 0 : S ℂ) ^ 2 * (y0 : S ℂ) ^ (k.val - 2) := by
        rw [y0, ← pow_add, Nat.add_sub_of_le (by omega)]
      have hy0 : (y0 : S ℂ) ^ k.val ∈ squareIdeal ℂ := by
        rw [hp]
        exact (squareIdeal ℂ).mul_mem_right ((y0 : S ℂ) ^ (k.val - 2)) (square_mem_Q (K := ℂ) 0)
      exact (squareIdeal ℂ).mul_mem_right _ hy0
  · rw [smul_eq_C_mul, pow_add]
    exact (squareIdeal ℂ).mul_mem_left _
      ((squareIdeal ℂ).mul_mem_left _ ((squareIdeal ℂ).mul_mem_left _ (square_mem_Q (K := ℂ) 1)))

/-- Every element of `syzygyImage lam u v F` realizes a homogeneous degree-5 element of `I ∩ Q`
whenever `familyIdeal lam u v ≤ I`, `u_i v_i = 0`, and `toPoly 4 '' F ⊆ I`. -/
public theorem syzygyImage_toPoly5_mem_ideal (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (I : Ideal (S ℂ)) (hJ : familyIdeal lam u v ≤ I)
    (F : Submodule ℂ (StdPoly 4)) (hF : ∀ f ∈ F, toPoly 4 f ∈ I)
    {q : StdPoly 5} (hq : q ∈ syzygyImage lam u v F) :
    toPoly 5 q ∈ I ∧ (toPoly 5 q).IsHomogeneous 5 ∧ toPoly 5 q ∈ squareIdeal ℂ := by
  rcases hq with ⟨g, hgker, rfl⟩
  have hsf : sf 4 (slotMult (fun j => (multVar lam u v j).comp F.subtype) g) = 0 := hgker
  have hcongr := hJ (slotMult_congruence lam u v huv (fun j => (g j : StdPoly 4)))
  have hsumI : ∑ j : Fin 8, MvPolynomial.X j * toPoly 4 (g j : StdPoly 4) ∈ I :=
    Submodule.sum_mem _ fun j _ => I.mul_mem_left _ (hF (g j) (g j).property)
  have hmemI : toPoly 5 (slotMult (multVar lam u v) (fun j => (g j : StdPoly 4))) ∈ I := by
    simpa only [sub_sub_cancel] using I.sub_mem hsumI hcongr
  exact ⟨hmemI, toPoly_isHomogeneous 5 _, toPoly5_mem_squareIdeal_of_sf_eq_zero _ hsf⟩

private theorem finiteDimensional_homogeneousSubmodule5 :
    FiniteDimensional ℂ (homogeneousSubmodule (Fin 8) ℂ 5) := by
  let S5 : Submodule ℂ (S ℂ) := Submodule.span ℂ
    (Set.range fun a : degreeMonomials 5 =>
      monomial (Finsupp.equivFunOnFinite.symm a.val) (1 : ℂ))
  have hfin : FiniteDimensional ℂ S5 :=
    FiniteDimensional.span_of_finite ℂ (Set.finite_range _)
  have hle : homogeneousSubmodule (Fin 8) ℂ 5 ≤ S5 := by
    intro p hp
    rw [p.as_sum]
    refine Submodule.sum_mem _ fun e he => ?_
    have hdeg : ∑ i : Fin 8, e i = 5 := by
      simpa [Finsupp.weight_apply, Finsupp.sum_fintype] using hp (mem_support_iff.mp he)
    have ha : (fun i => e i) ∈ degreeMonomials 5 :=
      Finset.Nat.mem_antidiagonalTuple.mpr hdeg
    have hmon : monomial e (p.coeff e) =
        p.coeff e • monomial (Finsupp.equivFunOnFinite.symm (fun i => e i)) (1 : ℂ) := by
      rw [smul_monomial, smul_eq_mul, mul_one]
      congr 2
      exact (Finsupp.equivFunOnFinite.symm_apply_apply e).symm
    rw [hmon]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨⟨fun i => e i, ha⟩, rfl⟩)
  exact Submodule.finiteDimensional_of_le hle

/-- In the quotient `S ℂ ⧸ familyIdeal lam u v`, the nonsquarefree degree-5 image of a chart
ideal `I ⊇ familyIdeal lam u v` has dimension at least 18 under the `M₄ = 32` chart hypotheses. -/
public theorem w54_m4_32_chart_finrank_ge_18_in_quotient (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (I : Ideal (S ℂ)) (hJ : familyIdeal lam u v ≤ I)
    (F : Submodule ℂ (StdPoly 4)) (hF : ∀ f ∈ F, toPoly 4 f ∈ I)
    (hH1 : Module.finrank ℂ F = 36)
    (hH2 : Function.Injective ((sf 3).comp F.subtype))
    (hH3 : ∀ f : F, raiseSquare8 3 (sf 3 f) = 0) :
    18 ≤ Module.finrank ℂ
      (((I.restrictScalars ℂ ⊓ homogeneousSubmodule (Fin 8) ℂ 5) ⊓
        (squareIdeal ℂ).restrictScalars ℂ).map
        (Ideal.Quotient.mkₐ ℂ (familyIdeal lam u v)).toLinearMap) := by
  let π := (Ideal.Quotient.mkₐ ℂ (familyIdeal lam u v)).toLinearMap
  let W0 : Submodule ℂ (S ℂ) :=
    (I.restrictScalars ℂ ⊓ homogeneousSubmodule (Fin 8) ℂ 5) ⊓ (squareIdeal ℂ).restrictScalars ℂ
  let W := W0.map π
  have : FiniteDimensional ℂ (homogeneousSubmodule (Fin 8) ℂ 5) :=
    finiteDimensional_homogeneousSubmodule5
  have : FiniteDimensional ℂ W0 := Submodule.finiteDimensional_of_le (inf_le_left.trans inf_le_right)
  have : FiniteDimensional ℂ W := Module.Finite.map _ _
  have hle : (syzygyImage lam u v F).map (π.comp (toPoly 5)) ≤ W := by
    rintro _ ⟨q, hq, rfl⟩
    obtain ⟨hI, hhom, hQ⟩ := syzygyImage_toPoly5_mem_ideal lam u v huv I hJ F hF hq
    exact ⟨toPoly 5 q, ⟨⟨hI, hhom⟩, hQ⟩, rfl⟩
  have h18 := w54_m4_32_chart_finrank_ge_18 lam u v F hH1 hH2 hH3
  have hinj := quotient_toPoly5_injective lam u v huv
  have hrange : LinearMap.range ((π.comp (toPoly 5)).comp (syzygyImage lam u v F).subtype) =
      (syzygyImage lam u v F).map (π.comp (toPoly 5)) := by
    ext x; simp [LinearMap.mem_range]
  have hfin : Module.finrank ℂ ((syzygyImage lam u v F).map (π.comp (toPoly 5))) =
      Module.finrank ℂ (syzygyImage lam u v F) := by
    rw [← hrange]
    have hinj' : Function.Injective ((π.comp (toPoly 5)).comp (syzygyImage lam u v F).subtype) :=
      fun x y hxy => Subtype.ext (hinj hxy)
    exact (LinearEquiv.ofInjective _ hinj').finrank_eq.symm
  exact h18.trans (hfin ▸ Submodule.finrank_mono hle)

/-- Exclusion of the `M₄ = 32` chart in `S ℂ ⧸ familyIdeal lam u v` for any ideal
`I ⊇ familyIdeal lam u v` with at most 17 nonsquarefree degree-5 relations modulo
`familyIdeal lam u v`. -/
public theorem w54_m4_32_chart_excluded_in_quotient (lam : ℂ) (u v : Fin 6 → ℂ)
    (huv : ∀ i, u i * v i = 0) (I : Ideal (S ℂ)) (hJ : familyIdeal lam u v ≤ I)
    (F : Submodule ℂ (StdPoly 4)) (hF : ∀ f ∈ F, toPoly 4 f ∈ I)
    (hH1 : Module.finrank ℂ F = 36)
    (hH2 : Function.Injective ((sf 3).comp F.subtype))
    (hH3 : ∀ f : F, raiseSquare8 3 (sf 3 f) = 0)
    (hH4 : Module.finrank ℂ
      (((I.restrictScalars ℂ ⊓ homogeneousSubmodule (Fin 8) ℂ 5) ⊓
        (squareIdeal ℂ).restrictScalars ℂ).map
        (Ideal.Quotient.mkₐ ℂ (familyIdeal lam u v)).toLinearMap) ≤ 17) :
    False := by
  have h := w54_m4_32_chart_finrank_ge_18_in_quotient lam u v huv I hJ F hF hH1 hH2 hH3
  omega

end

end WaringEsymm4.SexticEightW54ChartCongruence
