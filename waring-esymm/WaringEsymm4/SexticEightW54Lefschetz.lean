module

public import Mathlib.Combinatorics.SetFamily.KruskalKatona
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Algebra.Star.BigOperators
public import Mathlib.Tactic.Module
public import Mathlib.Tactic.Linarith

/-!
# W54 squarefree operators and foundational lemmas

This module constructs the seven-variable homogeneous coefficient spaces and
proves commutation, Hermitian adjointness, positivity, the sl₂ commutator,
injectivity in degree three, the exact combinatorial shadow bound, Lemma E,
and the low-generator inclusions in the chart interface.

The leading-monomial dimension theorem and the final chart obstruction are
not established in this module.
-/

@[expose] public section

namespace WaringEsymm4.SexticEightW54Lefschetz

open Finset
open scoped BigOperators FinsetFamily

/-- The monomial indices in degree `k`. -/
abbrev Mon7 (k : ℕ) := {S : Finset (Fin 7) // S.card = k}

/-- Homogeneous squarefree polynomials on seven variables. -/
abbrev SqFree7 (k : ℕ) := Mon7 k → ℂ

/-- Multiplication by a variable, with its square set to zero. -/
def mulVar {k : ℕ} (j : Fin 7) : SqFree7 k →ₗ[ℂ] SqFree7 (k + 1) where
  toFun f S := if h : j ∈ S.val then
    f ⟨S.val.erase j, by rw [card_erase_of_mem h, S.property]; omega⟩ else 0
  map_add' f g := by ext S; dsimp; split <;> simp_all
  map_smul' c f := by ext S; dsimp; split <;> simp_all

/-- Deletion of a variable. -/
def delVar {k : ℕ} (j : Fin 7) : SqFree7 (k + 1) →ₗ[ℂ] SqFree7 k where
  toFun f S := if h : j ∉ S.val then
    f ⟨insert j S.val, by rw [card_insert_of_notMem h, S.property]⟩ else 0
  map_add' f g := by ext S; dsimp; split <;> simp_all
  map_smul' c f := by ext S; dsimp; split <;> simp_all

/-- The raising operator. -/
def L' {k : ℕ} : SqFree7 k →ₗ[ℂ] SqFree7 (k + 1) := ∑ j : Fin 7, mulVar j

/-- The lowering operator. -/
def partial' {k : ℕ} : SqFree7 (k + 1) →ₗ[ℂ] SqFree7 k := ∑ j : Fin 7, delVar j

/-- The square of the raising operator. -/
def L2 {k : ℕ} : SqFree7 k →ₗ[ℂ] SqFree7 (k + 2) := L'.comp L'

/-- Primitive cubics in the convention of W54. -/
def P₃ : Submodule ℂ (SqFree7 3) := LinearMap.ker L2

/-- The quartic apolar space in seven variables. -/
def E₄' : Submodule ℂ (SqFree7 4) := LinearMap.ker L2

/-- The multiplication shadow of a quartic subspace. -/
def shadowSubspace (N : Submodule ℂ (SqFree7 4)) : Submodule ℂ (SqFree7 5) :=
  ⨆ j : Fin 7, N.map (mulVar j)

/-- Integer order used for squarefree monomials. -/
def bitmask (S : Finset (Fin 7)) : ℕ := ∑ i ∈ S, 2 ^ i.val

/-- The set-theoretic upper shadow. -/
abbrev upperShadow (F : Finset (Finset (Fin 7))) := F.upShadow

@[simp] theorem mulVar_apply {k : ℕ} (j : Fin 7) (f : SqFree7 k)
    (S : Mon7 (k + 1)) :
    mulVar j f S = if h : j ∈ S.val then
      f ⟨S.val.erase j, by rw [card_erase_of_mem h, S.property]; omega⟩ else 0 := rfl

@[simp] theorem delVar_apply {k : ℕ} (j : Fin 7) (f : SqFree7 (k + 1))
    (S : Mon7 k) :
    delVar j f S = if h : j ∉ S.val then
      f ⟨insert j S.val, by rw [card_insert_of_notMem h, S.property]⟩ else 0 := rfl

/-- Multiplication operators commute in the squarefree commutative algebra. -/
theorem mulVar_comm {k : ℕ} (i j : Fin 7) (f : SqFree7 k) :
    mulVar i (mulVar j f) = mulVar j (mulVar i f) := by
  ext S
  simp only [mulVar_apply]
  by_cases hi : i ∈ S.val <;> by_cases hj : j ∈ S.val <;>
    by_cases hij : i = j <;> simp_all only [mem_erase, ne_eq, and_true,
      and_false, dite_false, dite_true, not_true_eq_false, not_false_eq_true]
  simp only [Ne.symm hij]
  apply congrArg f
  exact Subtype.ext Finset.erase_right_comm

/-- The Lefschetz operator commutes with multiplication by each variable. -/
theorem L'_mulVar {k : ℕ} (j : Fin 7) (f : SqFree7 k) :
    L' (mulVar j f) = mulVar j (L' f) := by
  simp only [L', LinearMap.sum_apply, map_sum]
  exact sum_congr rfl fun i _ => mulVar_comm i j f

/-- The square of the Lefschetz operator also commutes with multiplication. -/
theorem L2_mulVar {k : ℕ} (j : Fin 7) (f : SqFree7 k) :
    L2 (mulVar j f) = mulVar j (L2 f) := by
  simp only [L2, LinearMap.comp_apply, L'_mulVar]

/-- The multiplication of a primitive cubic is apolar. -/
theorem mulVar_mem_E₄' (j : Fin 7) {g : SqFree7 3} (hg : g ∈ P₃) :
    mulVar j g ∈ E₄' := by
  change L2 (mulVar j g) = 0
  rw [L2_mulVar, show L2 g = 0 from hg, map_zero]

/-- Adjoining the same absent variable preserves the integer order. -/
theorem bitmask_insert_lt {S T : Finset (Fin 7)} {j : Fin 7}
    (hS : j ∉ S) (hT : j ∉ T) (h : bitmask S < bitmask T) :
    bitmask (insert j S) < bitmask (insert j T) := by
  simpa only [bitmask, sum_insert hS, sum_insert hT] using Nat.add_lt_add_left h (2 ^ j.val)

/-- The dimension of the degree-`k` piece. -/
theorem finrank_SqFree7 (k : ℕ) : Module.finrank ℂ (SqFree7 k) = (7 : ℕ).choose k := by
  rw [Module.finrank_fintype_fun_eq_card]
  calc
    Fintype.card (Mon7 k) = (univ.powersetCard k : Finset (Finset (Fin 7))).card :=
      Fintype.card_of_subtype _ (by simp)
    _ = (7 : ℕ).choose k := by simp

/-- The Hermitian form on coefficients, conjugate-linear in its first argument. -/
def inner {k : ℕ} (f g : SqFree7 k) : ℂ := ∑ S, star (f S) * g S

/-- Its diagonal is a sum of squared absolute values. -/
theorem inner_self_re {k : ℕ} (f : SqFree7 k) :
    (inner f f).re = ∑ S, Complex.normSq (f S) := by
  simp only [inner, Complex.re_sum, Complex.star_def,
    ← Complex.normSq_eq_conj_mul_self, Complex.ofReal_re]

/-- Positivity of the diagonal. -/
theorem inner_self_nonneg {k : ℕ} (f : SqFree7 k) : 0 ≤ (inner f f).re := by
  rw [inner_self_re]
  exact sum_nonneg fun _ _ => Complex.normSq_nonneg _

/-- The coefficient Hermitian form is positive definite. -/
theorem inner_self_eq_zero {k : ℕ} (f : SqFree7 k) : inner f f = 0 ↔ f = 0 := by
  constructor
  · intro h
    have hz : ∑ S, Complex.normSq (f S) = 0 := by
      rw [← inner_self_re, h]; rfl
    have ht := (sum_eq_zero_iff_of_nonneg (fun S _ => Complex.normSq_nonneg (f S))).mp hz
    ext S
    exact Complex.normSq_eq_zero.mp (ht S (mem_univ S))
  · rintro rfl
    simp [inner]

/-- The diagonal coefficient projection at a variable. -/
private def projVar {k : ℕ} (j : Fin 7) (f : SqFree7 k) : SqFree7 k :=
  fun S => if j ∈ S.val then f S else 0

private theorem mulVar_delVar {k : ℕ} (j : Fin 7) (f : SqFree7 (k + 1)) :
    mulVar j (delVar j f) = projVar j f := by
  ext S
  simp only [mulVar_apply, delVar_apply, projVar]
  split <;> simp_all

private theorem delVar_mulVar {k : ℕ} (j : Fin 7) (f : SqFree7 k) :
    delVar j (mulVar j f) = f - projVar j f := by
  ext S
  simp only [delVar_apply, mulVar_apply, projVar, Pi.sub_apply]
  by_cases h : j ∈ S.val <;> simp [h]

private theorem delVar_mulVar_ne {k : ℕ} (i j : Fin 7) (hij : i ≠ j)
    (f : SqFree7 (k + 1)) : delVar i (mulVar j f) = mulVar j (delVar i f) := by
  have hji : j ≠ i := Ne.symm hij
  ext S
  simp only [mulVar_apply, delVar_apply]
  by_cases hi : i ∈ S.val <;> by_cases hj : j ∈ S.val <;>
    simp_all only [mem_insert, mem_erase, ne_eq, and_true, and_false,
      or_false, or_true, not_true_eq_false, not_false_eq_true, dite_false, dite_true]
  apply congrArg f
  apply Subtype.ext
  exact erase_insert_of_ne hij

private theorem mixed_relation {k : ℕ} (i j : Fin 7) (f : SqFree7 (k + 1)) :
    delVar i (mulVar j f) = mulVar j (delVar i f) +
      if i = j then f - (2 : ℂ) • projVar i f else 0 := by
  by_cases h : i = j
  · subst j
    rw [delVar_mulVar, mulVar_delVar, ite_eq_left rfl]
    module
  · rw [delVar_mulVar_ne i j h, ite_eq_right h, add_zero]

private theorem sum_projVar {k : ℕ} (f : SqFree7 k) :
    ∑ j : Fin 7, projVar j f = (k : ℂ) • f := by
  ext S
  simp [projVar, sum_ite_mem, S.property]

/-- The exact squarefree sl₂ commutator in every positive degree. -/
theorem partial'_L'_sub_L'_partial' {k : ℕ} (f : SqFree7 (k + 1)) :
    partial' (L' f) - L' (partial' f) =
      ((7 - 2 * (k + 1) : ℤ) : ℂ) • f := by
  have hr : partial' (L' f) = L' (partial' f) +
      ∑ i : Fin 7, (f - (2 : ℂ) • projVar i f) := by
    simp only [partial', L', LinearMap.sum_apply, map_sum, mixed_relation,
      sum_add_distrib]
    rw [sum_comm]
    simp
  rw [hr, add_sub_cancel_left, sum_sub_distrib, ← Finset.smul_sum, sum_projVar]
  simp only [sum_const, card_univ, Fintype.card_fin, ← Nat.cast_smul_eq_nsmul ℂ,
    Nat.cast_ofNat, sub_smul, smul_smul, Int.cast_sub, Int.cast_ofNat,
    Int.cast_mul, Int.cast_add, Int.cast_natCast, Nat.cast_add, Nat.cast_one]
  module

/-- The image of a cubic under multiplication has no squared-variable term. -/
theorem mulVar_sq_zero {k : ℕ} (j : Fin 7) (f : SqFree7 k) :
    mulVar j (mulVar j f) = 0 := by
  ext S
  simp only [mulVar_apply, Pi.zero_apply]
  split <;> simp

/-- Erasure bijects the monomials containing a variable with those not containing it. -/
private def eraseEquiv (k : ℕ) (j : Fin 7) :
    {S : Mon7 (k + 1) // j ∈ S.val} ≃ {S : Mon7 k // j ∉ S.val} where
  toFun S := ⟨⟨S.val.val.erase j, by
    rw [card_erase_of_mem S.property, S.val.property]; omega⟩, by simp⟩
  invFun S := ⟨⟨insert j S.val.val, by
    rw [card_insert_of_notMem S.property, S.val.property]⟩, mem_insert_self _ _⟩
  left_inv S := by
    apply Subtype.ext
    exact Subtype.ext (insert_erase S.property)
  right_inv S := by
    apply Subtype.ext
    exact Subtype.ext (erase_insert S.property)

/-- Multiplication and deletion are exact Hermitian adjoints. -/
theorem mulVar_adjoint {k : ℕ} (j : Fin 7) (f : SqFree7 k) (g : SqFree7 (k + 1)) :
    inner (mulVar j f) g = inner f (delVar j g) := by
  have hl := Finset.sum_congr_set {S : Mon7 (k + 1) | j ∈ S.val}
    (fun S => star (mulVar j f S) * g S)
    (fun S => star (f (eraseEquiv k j S).val) * g S.val)
    (by intro S hS; change j ∈ S.val at hS; simp [hS, eraseEquiv])
    (by intro S hS; change j ∉ S.val at hS; simp [hS])
  have hr := Finset.sum_congr_set {S : Mon7 k | j ∉ S.val}
    (fun S => star (f S) * delVar j g S)
    (fun S => star (f S.val) * g ((eraseEquiv k j).symm S).val)
    (by intro S hS; change j ∉ S.val at hS; simp [hS, eraseEquiv])
    (by intro S hS; change ¬j ∉ S.val at hS; simp [hS])
  rw [inner, hl, inner, hr]
  exact Fintype.sum_equiv (eraseEquiv k j) _ _ (by intro S; simp)

/-- Adjointness for the total raising and lowering operators. -/
theorem L'_adjoint {k : ℕ} (f : SqFree7 k) (g : SqFree7 (k + 1)) :
    inner (L' f) g = inner f (partial' g) := by
  calc
    inner (L' f) g = ∑ j : Fin 7, inner (mulVar j f) g := by
      simp only [inner, L', LinearMap.sum_apply, Finset.sum_apply, star_sum, sum_mul]
      rw [sum_comm]
    _ = ∑ j : Fin 7, inner f (delVar j g) :=
      sum_congr rfl fun j _ => mulVar_adjoint j f g
    _ = inner f (partial' g) := by
      simp only [inner, partial', LinearMap.sum_apply, Finset.sum_apply, mul_sum]
      rw [sum_comm]

@[simp] theorem star_inner {k : ℕ} (f g : SqFree7 k) :
    star (inner f g) = inner g f := by
  simp only [inner, star_sum, star_mul, star_star, mul_comm]

theorem inner_add_right {k : ℕ} (f g h : SqFree7 k) :
    inner f (g + h) = inner f g + inner f h := by
  simp only [inner, Pi.add_apply, mul_add, sum_add_distrib]

theorem inner_L'_right {k : ℕ} (f : SqFree7 (k + 1)) (g : SqFree7 k) :
    inner f (L' g) = inner (partial' f) g := by
  have h := congrArg star (L'_adjoint g f)
  simpa only [star_inner] using h

theorem inner_self_re_eq_zero {k : ℕ} (f : SqFree7 k) :
    (inner f f).re = 0 ↔ f = 0 := by
  rw [inner_self_re]
  constructor
  · intro h
    have ht := (sum_eq_zero_iff_of_nonneg (fun S _ => Complex.normSq_nonneg (f S))).mp h
    ext S
    exact Complex.normSq_eq_zero.mp (ht S (mem_univ S))
  · rintro rfl
    simp

/-- Hard Lefschetz in the middle two degrees, by positivity and the commutator. -/
theorem L'_inj_deg3 : Function.Injective (L' (k := 3)) := by
  suffices hz : ∀ u : SqFree7 3, L' u = 0 → u = 0 by
    intro f g h
    exact sub_eq_zero.mp (hz (f - g) (by rw [map_sub, h, sub_self]))
  intro u hu
  have hc := partial'_L'_sub_L'_partial' (k := 2) u
  norm_num at hc
  have hd : partial' (L' u) = L' (partial' u) + u :=
    (sub_eq_iff_eq_add.mp hc).trans (add_comm _ _)
  have he : 0 = inner (partial' u) (partial' u) + inner u u := by
    calc
      0 = inner (L' u) (L' u) := by simp [hu, inner]
      _ = inner u (partial' (L' u)) := L'_adjoint u (L' u)
      _ = inner (partial' u) (partial' u) + inner u u := by
        rw [hd, inner_add_right, inner_L'_right]
  have hr := congrArg Complex.re he
  simp only [Complex.add_re, Complex.zero_re] at hr
  apply (inner_self_re_eq_zero u).mp
  have h₁ := inner_self_nonneg (partial' u)
  have h₂ := inner_self_nonneg u
  linarith

/-- The commutator's boundary case in degree zero. -/
theorem partial'_L'_degree_zero (f : SqFree7 0) :
    partial' (L' f) = (7 : ℂ) • f := by
  ext S
  have hS : S = ⟨∅, rfl⟩ := Subtype.ext (card_eq_zero.mp S.property)
  subst S
  simp [partial', L', delVar_apply, mulVar_apply]
  change (∑ _ : Fin 7, f ⟨∅, rfl⟩) = 7 * f ⟨∅, rfl⟩
  simp [nsmul_eq_mul]

section Chart

variable {F₄ : Type*} [AddCommGroup F₄] [Module ℂ F₄]

/-- The two apolarity equations in the chart interface. -/
def Apolar (f0 : F₄ →ₗ[ℂ] SqFree7 4) (f1 : F₄ →ₗ[ℂ] SqFree7 3)
    (f : F₄) : Prop := L2 (f0 f) = 0 ∧ L2 (f1 f) + (2 : ℂ) • L' (f0 f) = 0

/-- The tail-dependent quartic map. -/
def kappa (f1 : F₄ →ₗ[ℂ] SqFree7 3) (f2 : F₄ →ₗ[ℂ] SqFree7 2) :
    F₄ →ₗ[ℂ] SqFree7 4 := L2.comp f2 + (2 : ℂ) • L'.comp f1

/-- The joint quintic layer in the chart coordinates. -/
def jointLayer (f0 : F₄ →ₗ[ℂ] SqFree7 4) (f1 : F₄ →ₗ[ℂ] SqFree7 3)
    (f2 : F₄ →ₗ[ℂ] SqFree7 2) (a : Fin 7 → ℂ) (g0 : F₄) (g : Fin 7 → F₄) :
    SqFree7 3 := f1 g0 + ∑ j, (mulVar j (f2 (g j)) + a j • delVar j (f0 (g j)))

/-- Lemma E, including the parameter terms before restriction to low generators.
The first source equation is unnecessary for this identity. -/
theorem lemmaE (f0 : F₄ →ₗ[ℂ] SqFree7 4) (f1 : F₄ →ₗ[ℂ] SqFree7 3)
    (f2 : F₄ →ₗ[ℂ] SqFree7 2) (a : Fin 7 → ℂ) (g0 : F₄) (g : Fin 7 → F₄)
    (hA : Apolar f0 f1 g0)
    (hS1 : f0 g0 + ∑ j, mulVar j (f1 (g j)) = 0) :
    L2 (jointLayer f0 f1 f2 a g0 g) =
      ∑ j, mulVar j (kappa f1 f2 (g j)) +
      ∑ j, a j • L2 (delVar j (f0 (g j))) := by
  have hf0 := eq_neg_of_add_eq_zero_left hS1
  have hf1 := eq_neg_of_add_eq_zero_left hA.2
  simp only [jointLayer, map_add, map_sum, map_smul, L2_mulVar]
  rw [hf1, hf0, map_neg, map_sum]
  simp only [L'_mulVar, kappa, LinearMap.add_apply, LinearMap.smul_apply,
    LinearMap.comp_apply, map_add, map_smul, sum_add_distrib]
  simp only [← Finset.smul_sum]
  module

/-- On low tuples all cubic parameters disappear from Lemma E. -/
theorem lemmaE_low (f0 : F₄ →ₗ[ℂ] SqFree7 4) (f1 : F₄ →ₗ[ℂ] SqFree7 3)
    (f2 : F₄ →ₗ[ℂ] SqFree7 2) (a : Fin 7 → ℂ) (g0 : F₄) (g : Fin 7 → F₄)
    (hA : Apolar f0 f1 g0)
    (hS1 : f0 g0 + ∑ j, mulVar j (f1 (g j)) = 0)
    (hg : ∀ j, f0 (g j) = 0) :
    L2 (jointLayer f0 f1 f2 a g0 g) = ∑ j, mulVar j (kappa f1 f2 (g j)) := by
  simpa only [hg, map_zero, smul_zero, sum_const_zero, add_zero] using
    lemmaE f0 f1 f2 a g0 g hA hS1

/-- The chart's requirement on every squarefree syzygy. -/
def LayerCondition (f0 : F₄ →ₗ[ℂ] SqFree7 4) (f1 : F₄ →ₗ[ℂ] SqFree7 3)
    (f2 : F₄ →ₗ[ℂ] SqFree7 2) (a : Fin 7 → ℂ) (P : Submodule ℂ (SqFree7 3)) :
    Prop := ∀ g0 g,
      (∑ j, mulVar j (f0 (g j)) = 0) →
      (f0 g0 + ∑ j, mulVar j (f1 (g j)) = 0) →
      jointLayer f0 f1 f2 a g0 g ∈ P

/-- Steps 1 and 2: the low-generator cubic image lies in `P ∩ P₃`. -/
theorem low_image_le (f0 : F₄ →ₗ[ℂ] SqFree7 4) (f1 : F₄ →ₗ[ℂ] SqFree7 3)
    (f2 : F₄ →ₗ[ℂ] SqFree7 2) (a : Fin 7 → ℂ) (P : Submodule ℂ (SqFree7 3))
    (hA : ∀ f, Apolar f0 f1 f) (hP : LayerCondition f0 f1 f2 a P) :
    (LinearMap.ker f0).map f1 ≤ P ⊓ P₃ := by
  rintro _ ⟨f, hf, rfl⟩
  have hf0 : f0 f = 0 := hf
  constructor
  · have h := hP f 0 (by simp) (by simp [hf0])
    simpa [jointLayer] using h
  · have h := (hA f).2
    change L2 (f1 f) = 0
    simpa [hf0] using h

/-- Squarefree injectivity restricts to injectivity of the low cubic map. -/
theorem low_f1_injective (f0 : F₄ →ₗ[ℂ] SqFree7 4) (f1 : F₄ →ₗ[ℂ] SqFree7 3)
    (hH2 : ∀ f, f0 f = 0 → f1 f = 0 → f = 0) :
    Function.Injective (fun f : LinearMap.ker f0 => f1 f) := by
  intro f g h
  apply Subtype.ext
  apply sub_eq_zero.mp
  apply hH2
  · simp only [map_sub, show f0 f = 0 from f.property,
      show f0 g = 0 from g.property, sub_self]
  · simpa only [map_sub] using sub_eq_zero.mpr h

end Chart

/-- The eight-triple colex segment used in the exact shadow bound. -/
private def eightTriples : Finset (Finset (Fin 7)) := Colex.initSeg {0, 3, 4}

private theorem eightTriples_card : eightTriples.card = 8 := by
  decide +kernel

private theorem eightTriples_shadow_card : eightTriples.shadow.card = 10 := by
  decide +kernel

/-- Eight quartic monomials have at least ten quintic multiples. This uses
Kruskal–Katona and complementation, with no search over families. -/
theorem upperShadow_card_ge_ten (F : Finset (Finset (Fin 7)))
    (hF : ∀ S ∈ F, S.card = 4) (hcard : 8 ≤ F.card) :
    10 ≤ (upperShadow F).card := by
  have hs : (F : Set (Finset (Fin 7))).Sized 4 := hF
  have hc : (F.compls : Set (Finset (Fin 7))).Sized 3 := by
    simpa using hs.compls
  have hi : Colex.IsInitSeg eightTriples 3 := by
    exact Colex.isInitSeg_initSeg
  have hk := kruskal_katona hc (by simpa only [eightTriples_card, card_compls] using hcard) hi
  simpa only [eightTriples_shadow_card, shadow_compls, card_compls] using hk

end WaringEsymm4.SexticEightW54Lefschetz
