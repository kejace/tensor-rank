module

public import WaringEsymm4.SexticEightW54Lefschetz
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

@[expose] public section

namespace WaringEsymm4.SexticEightW54Lefschetz

set_option maxHeartbeats 200000

open Finset
open scoped BigOperators FinsetFamily

private theorem inner_smul_right {k : ℕ} (x y : SqFree7 k) (c : ℂ) :
    inner x (c • y) = c * inner x y := by
  simp only [inner, Pi.smul_apply, smul_eq_mul]; rw [mul_sum]; apply sum_congr rfl; intro S _; ring
private theorem inner_add_left {k : ℕ} (x y z : SqFree7 k) :
    inner (x + y) z = inner x z + inner y z := by
  simp only [inner, Pi.add_apply, star_add, add_mul, sum_add_distrib]
private theorem inner_smul_left {k : ℕ} (x y : SqFree7 k) (c : ℂ) :
    inner (c • x) y = star c * inner x y := by
  simp only [inner, Pi.smul_apply, smul_eq_mul, star_mul, mul_assoc, mul_sum]; apply sum_congr rfl; intro S _; ring
private theorem comm {k : ℕ} (x : SqFree7 (k + 1)) :
    partial' (L' x) = L' (partial' x) + ((7 - 2 * (k + 1) : ℤ) : ℂ) • x := by
  exact (sub_eq_iff_eq_add.mp (partial'_L'_sub_L'_partial' x)).trans (add_comm _ _)
private theorem inj_low (k : ℕ) (hk : k ≤ 2) :
    Function.Injective (L' (k := k + 1)) := by
  suffices ∀ x : SqFree7 (k + 1), L' x = 0 → x = 0 from fun x y h =>
    sub_eq_zero.mp (this (x - y) (by simp [map_sub, h]))
  intro x hx; have he : 0 = inner (partial' x) (partial' x) +
      ((7 - 2 * (k + 1) : ℤ) : ℂ) * inner x x := by
    calc
      0 = inner (L' x) (L' x) := by simp [hx, inner]
      _ = _ := by rw [L'_adjoint, comm, inner_add_right, inner_L'_right, inner_smul_right]
  have hr := congrArg Complex.re he; have h₁ := inner_self_nonneg (partial' x); have h₂ := inner_self_nonneg x; apply (inner_self_re_eq_zero x).mp
  have hc : (0 : ℝ) < (7 - 2 * (k + 1) : ℤ) := by
    exact_mod_cast (show (0 : ℤ) < 7 - 2 * (k + 1) by omega)
  simp only [Complex.add_re, Complex.mul_re, Complex.intCast_re,
    Complex.intCast_im, zero_mul, sub_zero, Complex.zero_re] at hr
  nlinarith
/-- The third raising power is injective on quadrics. -/
theorem L3_inj_deg2 : Function.Injective (L'.comp (L2 (k := 2))) := by
  suffices ∀ x : SqFree7 2, L' (L2 x) = 0 → x = 0 from fun x y h =>
    sub_eq_zero.mp (this (x - y) (by simpa [map_sub] using sub_eq_zero.mpr h))
  intro x hx; change L' (L' (L' x)) = 0 at hx; have c₂ := comm x; change partial' (L' x) = L' (partial' x) + (3 : ℂ) • x at c₂; have c₃ := comm (L' x)
  norm_num only at c₃
  have h₂ : partial' (L' (L' x)) = L' (L' (partial' x)) + (4 : ℂ) • L' x := by
    rw [c₃, c₂, map_add, map_smul, one_smul]; module
  have c₄ := comm (L' (L' x)); norm_num only at c₄
  have h₃ : partial' (L' (L' (L' x))) = L' (L' (L' (partial' x))) + (3 : ℂ) • L' (L' x) := by
    rw [c₄, h₂, map_add, map_smul]; module
  have cross : inner (L' x) (L' (L' (partial' x))) =
      inner (L' (partial' x)) (L' (partial' x)) +
      (3 : ℂ) * inner (partial' x) (partial' x) := by
    rw [inner_L'_right, c₂, inner_add_left, inner_smul_left, inner_L'_right x (partial' x)]; norm_num only [show star (3 : ℂ) = 3 by norm_num]
  have he : 0 = inner (L' (L' (partial' x))) (L' (L' (partial' x))) +
      (4 : ℂ) * inner (L' (partial' x)) (L' (partial' x)) +
      (12 : ℂ) * inner (partial' x) (partial' x) +
      (3 : ℂ) * inner (L' (L' x)) (L' (L' x)) := by
    calc
      0 = inner (L' (L' (L' x))) (L' (L' (L' x))) := by simp [hx, inner]
      _ = _ := by
        rw [L'_adjoint, h₃, inner_add_right, inner_smul_right, inner_L'_right, h₂,
          inner_add_left, inner_smul_left, cross]
        norm_num only [show star (4 : ℂ) = 4 by norm_num]; ring
  have hr := congrArg Complex.re he; norm_num at hr; have h₁ := inner_self_nonneg (L' (L' (partial' x)))
  have h₄ := inner_self_nonneg (L' (partial' x)); have h₅ := inner_self_nonneg (partial' x); have h₆ := inner_self_nonneg (L' (L' x))
  have hz : L' (L' x) = 0 := (inner_self_re_eq_zero _).mp (by linarith); apply inj_low 1 (by omega); apply inj_low 2 (by omega); simpa [L2] using hz
/-- Lemma C: the primitive cubic and quadratic contributions separate. -/
theorem kappa_inj (g : SqFree7 3) (τ : SqFree7 2) (hg : L2 g = 0)
    (h : (2 : ℂ) • L' g + L2 τ = 0) : g = 0 ∧ τ = 0 := by
  have hc : (2 : ℂ) • g + L' τ = 0 := L'_inj_deg3 (by
    simpa only [map_add, map_smul, map_zero, L2, LinearMap.comp_apply] using h)
  have ht : L' (L2 τ) = 0 := by
    have hh := congrArg L2 hc; rw [map_add, map_smul, hg, smul_zero, zero_add, map_zero] at hh; simpa only [L2, LinearMap.comp_apply] using hh
  have hτ : τ = 0 := L3_inj_deg2 (ht.trans (map_zero _).symm); refine ⟨?_, hτ⟩
  have hh : (2 : ℂ) • g = 0 := by simpa only [hτ, map_zero, add_zero] using hc
  exact (smul_eq_zero.mp hh).resolve_left (by norm_num)
/-- The tail map preserves the dimension of the low space. -/
theorem finrank_low_kappa {F₄ : Type*} [AddCommGroup F₄] [Module ℂ F₄]
    [FiniteDimensional ℂ F₄]
    (f0 : F₄ →ₗ[ℂ] SqFree7 4) (f1 : F₄ →ₗ[ℂ] SqFree7 3)
    (f2 : F₄ →ₗ[ℂ] SqFree7 2)
    (hH2 : ∀ f, f0 f = 0 → f1 f = 0 → f = 0)
    (hH3 : ∀ f, Apolar f0 f1 f) :
    Module.finrank ℂ ((LinearMap.ker f0).map (kappa f1 f2)) =
      Module.finrank ℂ (LinearMap.ker f0) := by
  rw [← LinearMap.range_domRestrict]; apply LinearMap.finrank_range_of_inj
  suffices ∀ f : LinearMap.ker f0, kappa f1 f2 f = 0 → f = 0 from
    fun f g h => sub_eq_zero.mp (this (f - g) (by simpa using sub_eq_zero.mpr h))
  intro f hf; apply Subtype.ext; apply hH2 f f.property; apply (kappa_inj (f1 f) (f2 f) ?_ ?_).1
  · simpa only [show f0 f = 0 from f.property, map_zero, smul_zero, add_zero] using (hH3 f).2
  · change L2 (f2 f) + (2 : ℂ) • L' (f1 f) = 0 at hf
    exact (add_comm _ _).trans hf
set_option maxHeartbeats 1000000 in
private theorem L2_surj_deg4 : Function.Surjective (L2 (k := 4)) := by
  classical
  intro y; let b (i : Fin 7) := y ⟨univ.erase i, by simp⟩ / 2; let B := b 2 + b 3 + b 4 + b 5 + b 6; let d := (B + b 0 - 2 * b 1) / 3
  let e := (B - 2 * b 0 + b 1) / 3; let u : SqFree7 4 := fun S =>
    if S.val = {3, 4, 5, 6} then b 2 - d - e else
    if S.val = {2, 4, 5, 6} then b 3 - d - e else
    if S.val = {2, 3, 5, 6} then b 4 else
    if S.val = {2, 3, 4, 6} then b 5 else
    if S.val = {2, 3, 4, 5} then b 6 else
    if S.val = {1, 4, 5, 6} then d else
    if S.val = {0, 4, 5, 6} then e else 0
  refine ⟨u, ?_⟩
  ext S
  have henum : ∀ T : Mon7 6, ∃ i : Fin 7, T.val = univ.erase i := by decide +kernel
  obtain ⟨i, hi⟩ := henum S; have hS : S = ⟨univ.erase i, by simp⟩ := Subtype.ext hi
  subst S
  have hcases : ∀ i : Fin 7, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 :=
    by decide +kernel
  rcases hcases i with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp +decide [L2, L', mulVar_apply, Fin.univ_succ,
      erase_insert_of_ne, u, d, e, B, b] <;> ring
/-- The quartic apolar space has dimension twenty-eight. -/
theorem finrank_E4' : Module.finrank ℂ E₄' = 28 := by
  have hr := (L2 (k := 4)).finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr L2_surj_deg4, finrank_top,
    finrank_SqFree7, finrank_SqFree7] at hr
  change Module.finrank ℂ (LinearMap.ker (L2 (k := 4))) = 28; norm_num [Nat.choose] at hr; omega
private theorem bitmask_injective : Function.Injective bitmask := by decide +kernel

private def IsLead {k : ℕ} (v : SqFree7 k) (S : Mon7 k) : Prop :=
  v S ≠ 0 ∧ ∀ T, bitmask S.val < bitmask T.val → v T = 0
private noncomputable def leadSet {k : ℕ} (N : Submodule ℂ (SqFree7 k)) : Finset (Mon7 k) :=
  by classical exact univ.filter (fun S => ∃ v ∈ N, IsLead v S)
private theorem exists_lead {k : ℕ} {v : SqFree7 k} (hv : v ≠ 0) :
    ∃ S, IsLead v S := by
  classical
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hv; obtain ⟨S, hS, hmax⟩ := (univ.filter (fun T => v T ≠ 0)).exists_max_image
    (fun T => bitmask T.val) ⟨i, by simpa using hi⟩
  refine ⟨S, (mem_filter.mp hS).2, fun T hT => ?_⟩; by_contra hn; have := hmax T (by simp [hn]); omega
private theorem leadSet_card {k : ℕ} (N : Submodule ℂ (SqFree7 k)) :
    (leadSet N).card = Module.finrank ℂ N := by
  classical
  have hex (i : leadSet N) : ∃ v : N, IsLead v.val i.val := by
    obtain ⟨v, hv, hlead⟩ := (mem_filter.mp i.property).2; exact ⟨⟨v, hv⟩, hlead⟩
  let v (i : leadSet N) : N := Classical.choose (hex i); have hv (i : leadSet N) : IsLead (v i).val i.val := Classical.choose_spec (hex i)
  apply Nat.le_antisymm
  · have hlin : LinearIndependent ℂ v := by
      apply Fintype.linearIndependent_iff.mpr; intro c hc i; by_contra hi; obtain ⟨j, hj, hmax⟩ := (univ.filter (fun r => c r ≠ 0)).exists_max_image
        (fun r => bitmask r.val.val) ⟨i, by simp [hi]⟩
      have hz : ∑ r, c r * (v r).val j.val = 0 := by
        simpa using congrArg (fun z : N => z.val j.val) hc
      rw [sum_eq_single j] at hz
      · exact (mul_ne_zero (mem_filter.mp hj).2 (hv j).1) hz
      · intro r _ hr
        by_cases hcr : c r = 0
        · simp [hcr]
        have hle := hmax r (by simp [hcr])
        have hne : bitmask r.val.val ≠ bitmask j.val.val := by
          intro he; exact hr (Subtype.ext (Subtype.ext (bitmask_injective he)))
        rw [(hv r).2 j.val (lt_of_le_of_ne hle hne), mul_zero]
      · simp
    simpa using hlin.fintype_card_le_finrank
  · let ev : N →ₗ[ℂ] (leadSet N → ℂ) :=
      { toFun := fun v i => v.val i.val
        map_add' := fun _ _ => rfl
        map_smul' := fun _ _ => rfl }
    have hinj : Function.Injective ev := by
      intro x y hxy; by_contra hn; have hz : x.val - y.val ≠ 0 := fun h => hn (Subtype.ext (sub_eq_zero.mp h)); obtain ⟨S, hS⟩ := exists_lead hz
      have hm : S ∈ leadSet N := by
        exact mem_filter.mpr ⟨mem_univ _, x.val - y.val, N.sub_mem x.property y.property, hS⟩
      have he := congrFun hxy ⟨S, hm⟩; exact hS.1 (sub_eq_zero.mpr he)
    have hh := LinearMap.finrank_le_finrank_of_injective hinj; simpa only [Module.finrank_fintype_fun_eq_card, Fintype.card_coe] using hh
private theorem lead_mulVar {k : ℕ} {v : SqFree7 k} {S : Mon7 k}
    (hv : IsLead v S) {j : Fin 7} (hj : j ∉ S.val) :
    IsLead (mulVar j v)
      ⟨insert j S.val, by rw [card_insert_of_notMem hj, S.property]⟩ := by
  constructor
  · simpa [hj] using hv.1
  · intro T hT
    by_cases hjT : j ∈ T.val
    · rw [mulVar_apply, dite_eq_left hjT]
      apply hv.2
      have h₁ : bitmask (insert j S.val) = 2 ^ j.val + bitmask S.val := by
        simp [bitmask, hj]
      have h₂ : bitmask T.val = 2 ^ j.val + bitmask (T.val.erase j) := by
        calc
          _ = bitmask (insert j (T.val.erase j)) := congrArg bitmask (insert_erase hjT).symm
          _ = _ := sum_insert (by simp)
      change bitmask (insert j S.val) < bitmask T.val at hT; change bitmask S.val < bitmask (T.val.erase j); omega
    · simp [hjT]
/-- Eight independent quartics have at least ten independent quintic multiples. -/
theorem shadow_finrank_ge_ten (N : Submodule ℂ (SqFree7 4))
    (hN : 8 ≤ Module.finrank ℂ N) : 10 ≤ Module.finrank ℂ (shadowSubspace N) := by
  classical
  let F := (leadSet N).image Subtype.val; let G := (leadSet (shadowSubspace N)).image Subtype.val
  have hF : ∀ S ∈ F, S.card = 4 := by
    rintro S hS; obtain ⟨T, _, rfl⟩ := mem_image.mp hS; exact T.property
  have hcard : 8 ≤ F.card := by
    dsimp [F]; rw [card_image_of_injective _ Subtype.val_injective, leadSet_card]; exact hN
  have hsub : upperShadow F ⊆ G := by
    intro T hT; obtain ⟨S, hS, j, hj, rfl⟩ := mem_upShadow_iff.mp hT; obtain ⟨s, hs, rfl⟩ := mem_image.mp hS
    obtain ⟨v, hv, hlead⟩ := (mem_filter.mp hs).2; let t : Mon7 5 := ⟨insert j s.val, by rw [card_insert_of_notMem hj, s.property]⟩
    refine mem_image.mpr ⟨t, mem_filter.mpr ⟨mem_univ _, mulVar j v, ?_,
      lead_mulVar hlead hj⟩, rfl⟩
    exact Submodule.mem_iSup_of_mem j ⟨v, hv, rfl⟩
  calc
    10 ≤ (upperShadow F).card := upperShadow_card_ge_ten F hF hcard
    _ ≤ G.card := card_le_card hsub
    _ = Module.finrank ℂ (shadowSubspace N) := by
      dsimp [G]; rw [card_image_of_injective _ Subtype.val_injective, leadSet_card]
section Chart

variable {F₄ : Type*} [AddCommGroup F₄] [Module ℂ F₄] [FiniteDimensional ℂ F₄]

set_option maxHeartbeats 1000000
set_option backward.isDefEq.respectTransparency false

/-- The joint-layer rank estimate, retaining the full shadow dimension. -/
theorem w54_lefschetz_obstruction_sharp
    (f0 : F₄ →ₗ[ℂ] SqFree7 4) (f1 : F₄ →ₗ[ℂ] SqFree7 3)
    (f2 : F₄ →ₗ[ℂ] SqFree7 2) (a : Fin 7 → ℂ) (P : Submodule ℂ (SqFree7 3))
    (hH1 : Module.finrank ℂ F₄ = 36)
    (hH2 : ∀ f, f0 f = 0 → f1 f = 0 → f = 0)
    (hH3 : ∀ f, Apolar f0 f1 f) (hP : LayerCondition f0 f1 f2 a P) :
    8 + Module.finrank ℂ (shadowSubspace ((LinearMap.ker f0).map (kappa f1 f2))) ≤
      Module.finrank ℂ P := by
  classical
  let K := LinearMap.ker f0; let U := F₄ × (Fin 7 → K); let N := K.map (kappa f1 f2)
  have hp3 (f : K) : f1 f ∈ P₃ := by
    change L2 (f1 f) = 0; simpa only [show f0 f = 0 from f.property, map_zero, smul_zero, add_zero] using (hH3 f).2
  let s : U →ₗ[ℂ] SqFree7 4 :=
    { toFun := fun x => f0 x.1 + ∑ j, mulVar j (f1 (x.2 j))
      map_add' := by
        intro x y; change f0 (x.1 + y.1) + ∑ j, mulVar j (f1 (x.2 j + y.2 j)) = _; simp only [map_add, sum_add_distrib]; module
      map_smul' := by
        intro c x; change f0 (c • x.1) + ∑ j, mulVar j (f1 (c • x.2 j)) = _; simp only [map_smul, Finset.smul_sum, smul_add, RingHom.id_apply] }
  let t : U →ₗ[ℂ] SqFree7 3 :=
    { toFun := fun x => f1 x.1 + ∑ j, mulVar j (f2 (x.2 j))
      map_add' := by
        intro x y; change f1 (x.1 + y.1) + ∑ j, mulVar j (f2 (x.2 j + y.2 j)) = _; simp only [map_add, sum_add_distrib]; module
      map_smul' := by
        intro c x; change f1 (c • x.1) + ∑ j, mulVar j (f2 (c • x.2 j)) = _; simp only [map_smul, Finset.smul_sum, smul_add, RingHom.id_apply] }
  have hs (x : U) : s x ∈ E₄' :=
    E₄'.add_mem (hH3 x.1).1 (E₄'.sum_mem fun j _ => mulVar_mem_E₄' j (hp3 (x.2 j)))
  let d := (s.codRestrict E₄' hs).prod t; let R := LinearMap.range d
  let q : R →ₗ[ℂ] SqFree7 5 :=
    { toFun := fun z => L2 z.val.2 + (2 : ℂ) • L' z.val.1.val
      map_add' := by intro x y; simp only [Submodule.coe_add, Prod.fst_add,
        Prod.snd_add, map_add, smul_add]; module
      map_smul' := by
        intro c x; change L2 (c • x.val.2) + (2 : ℂ) • L' (c • x.val.1.val) = _; simp only [map_smul, smul_add, RingHom.id_apply]; module }
  have qd (x : U) : q (d.rangeRestrict x) = ∑ j, mulVar j (kappa f1 f2 (x.2 j)) := by
    change L2 (f1 x.1 + ∑ j, mulVar j (f2 (x.2 j))) +
      (2 : ℂ) • L' (f0 x.1 + ∑ j, mulVar j (f1 (x.2 j))) = _
    simp only [map_add, map_sum, L2_mulVar, L'_mulVar, kappa, LinearMap.add_apply,
      LinearMap.smul_apply, LinearMap.comp_apply, map_smul, sum_add_distrib]
    rw [eq_neg_of_add_eq_zero_left (hH3 x.1).2]; simp only [← Finset.smul_sum]; module
  have hqrange : LinearMap.range q = shadowSubspace N := by
    apply le_antisymm
    · rintro _ ⟨z, rfl⟩
      obtain ⟨x, hx⟩ := z.property; have hz : z = d.rangeRestrict x := Subtype.ext hx.symm; rw [hz, qd]; exact Submodule.sum_mem _ fun j _ =>
        Submodule.mem_iSup_of_mem j ⟨kappa f1 f2 (x.2 j), ⟨x.2 j, (x.2 j).property, rfl⟩, rfl⟩
    · apply iSup_le
      intro j; rintro _ ⟨v, hv, rfl⟩; obtain ⟨f, hf, rfl⟩ := hv; refine ⟨d.rangeRestrict (0, Pi.single j ⟨f, hf⟩), ?_⟩; rw [qd]
      simp only [Pi.single_apply, apply_ite, Submodule.coe_zero, map_zero]; simp
  let e : F₄ →ₗ[ℂ] R := d.rangeRestrict.comp (LinearMap.inl ℂ F₄ (Fin 7 → K))
  have he (f : F₄) : q (e f) = 0 := by
    change q (d.rangeRestrict (f, 0)) = 0; rw [qd]; simp
  let ek := e.codRestrict (LinearMap.ker q) he
  have heinj : Function.Injective ek := by
    intro x y h
    have h0 : f0 x = f0 y := by
      have hh := congrArg (fun z : LinearMap.ker q => z.val.val.1.val) h
      change f0 x + ∑ j, mulVar j (f1 (0 : F₄)) =
        f0 y + ∑ j, mulVar j (f1 (0 : F₄)) at hh
      simpa only [map_zero, sum_const_zero, add_zero] using hh
    have h1 : f1 x = f1 y := by
      have hh := congrArg (fun z : LinearMap.ker q => z.val.val.2) h
      change f1 x + ∑ j, mulVar j (f2 (0 : F₄)) =
        f1 y + ∑ j, mulVar j (f2 (0 : F₄)) at hh
      simpa only [map_zero, sum_const_zero, add_zero] using hh
    exact sub_eq_zero.mp (hH2 (x - y) (by simp [h0]) (by simp [h1]))
  have h36 : 36 ≤ Module.finrank ℂ (LinearMap.ker q) := by
    rw [← hH1]; exact LinearMap.finrank_le_finrank_of_injective heinj
  let pr : R →ₗ[ℂ] E₄' := (LinearMap.fst ℂ E₄' (SqFree7 3)).comp R.subtype
  let tr : R →ₗ[ℂ] SqFree7 3 := (LinearMap.snd ℂ E₄' (SqFree7 3)).comp R.subtype
  have hmem (z : LinearMap.ker pr) : tr z ∈ P := by
    obtain ⟨x, hx⟩ := z.val.property; have hz := congrArg (fun v : E₄' => v.val) z.property; change z.val.val.1.val = 0 at hz; rw [← hx] at hz
    have hlow (j : Fin 7) : f0 (x.2 j) = 0 := (x.2 j).property; have hp := hP x.1 (fun j => x.2 j) (by simp [hlow]) hz; change z.val.val.2 ∈ P
    rw [← hx]; change f1 x.1 + ∑ j, mulVar j (f2 (x.2 j)) ∈ P; simpa only [jointLayer, hlow, map_zero, smul_zero, add_zero] using hp
  let pk := (tr.domRestrict (LinearMap.ker pr)).codRestrict P hmem
  have hpinj : Function.Injective pk := by
    intro x y h; apply Subtype.ext; apply Subtype.ext; apply Prod.ext
    · exact x.property.trans y.property.symm
    · exact congrArg Subtype.val h
  have hpdim := LinearMap.finrank_le_finrank_of_injective hpinj
  have h28 : Module.finrank ℂ (LinearMap.range pr) ≤ 28 := by
    simpa only [finrank_E4'] using (LinearMap.range pr).finrank_le
  have hpr := LinearMap.finrank_range_add_finrank_ker (K := ℂ) (V := R) (V₂ := E₄') pr
  have hqr := LinearMap.finrank_range_add_finrank_ker (K := ℂ) (V := R) (V₂ := SqFree7 5) q; rw [hqrange] at hqr
  change 8 + Module.finrank ℂ (shadowSubspace N) ≤ Module.finrank ℂ P; omega
/-- W54: every chart satisfying the audited hypotheses has at least eighteen cubics. -/
public theorem w54_lefschetz_obstruction_ge_18
    (f0 : F₄ →ₗ[ℂ] SqFree7 4) (f1 : F₄ →ₗ[ℂ] SqFree7 3)
    (f2 : F₄ →ₗ[ℂ] SqFree7 2) (a : Fin 7 → ℂ) (P : Submodule ℂ (SqFree7 3))
    (hH1 : Module.finrank ℂ F₄ = 36)
    (hH2 : ∀ f, f0 f = 0 → f1 f = 0 → f = 0)
    (hH3 : ∀ f, Apolar f0 f1 f) (hP : LayerCondition f0 f1 f2 a P) :
    18 ≤ Module.finrank ℂ P := by
  have hrange : LinearMap.range f0 ≤ E₄' := by
    rintro _ ⟨f, rfl⟩; exact (hH3 f).1
  have hd := Submodule.finrank_mono hrange; rw [finrank_E4'] at hd
  have hk := LinearMap.finrank_range_add_finrank_ker (K := ℂ) (V := F₄) (V₂ := SqFree7 4) f0; rw [hH1] at hk
  have hκ := finrank_low_kappa f0 f1 f2 hH2 hH3; have hshadow := shadow_finrank_ge_ten ((LinearMap.ker f0).map (kappa f1 f2)) (by omega)
  have hsharp := w54_lefschetz_obstruction_sharp f0 f1 f2 a P hH1 hH2 hH3 hP; omega
/-- A chart with at most seventeen cubics contradicts W54. -/
public theorem w54_lefschetz_obstruction_not_le_17
    (f0 : F₄ →ₗ[ℂ] SqFree7 4) (f1 : F₄ →ₗ[ℂ] SqFree7 3)
    (f2 : F₄ →ₗ[ℂ] SqFree7 2) (a : Fin 7 → ℂ) (P : Submodule ℂ (SqFree7 3))
    (hH1 : Module.finrank ℂ F₄ = 36)
    (hH2 : ∀ f, f0 f = 0 → f1 f = 0 → f = 0)
    (hH3 : ∀ f, Apolar f0 f1 f) (hP : LayerCondition f0 f1 f2 a P) :
    Module.finrank ℂ P ≤ 17 → False := by
  have h := w54_lefschetz_obstruction_ge_18 f0 f1 f2 a P hH1 hH2 hH3 hP; omega
end Chart

end WaringEsymm4.SexticEightW54Lefschetz
