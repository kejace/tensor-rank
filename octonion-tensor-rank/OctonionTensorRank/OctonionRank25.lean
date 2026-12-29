module

public import OctonionTensorRank.OctonionRank25Map
public import TensorRankCore.Tensor3.Basic

/-!
# A real rank-25 certificate for octonion multiplication

This module proves `octonionMulTensor_hasRankLe_25` over `ℝ`.
Its analytic input is the rational Krawczyk certificate in
`cert_TO_V4_r25_with_R.json`, with 128 equations and 150 variables.

## Tensor convention

A tensor is stored as eight frontal slices.
The entry `(octonionMulTensor k) i j` is coordinate `k` of `e_i * e_j`.
The basis order is the order obtained by three Cayley–Dickson doublings.
The multiplication convention is
`(a,b) * (c,d) = (a*c - conj(d)*b, d*a + b*conj(c))`.
The recursive integer basis-product definition is `Rank25Cert.basisMul`.
Thus the tensor definition uses exact integers, not rounded tensor entries.

## Parameter layout

The first 48 coordinates contain six eight-dimensional left factors.
Coordinates 48 through 95 contain six right factors.
Coordinates 96 through 143 contain six output factors.
The last six coordinates contain three factors of dimension two.
Those last factors are embedded in the first two octonion coordinates.
All 150 factor coordinates are arbitrary reals.
In particular, the fixed factors are not restricted to binary values.

## Symmetry and reconstruction

The first sign involution is positive on indices 0 through 3.
The second is positive on indices 0, 1, 4, and 5.
Together they generate the diagonal action of the Klein four-group.
The six free terms each generate an orbit of four rank-one tensors.
The last term is fixed, giving `6 * 4 + 1 = 25` terms.

A triple is invariant precisely when its three quotient indices,
after division by two, satisfy the exclusive-or relation.
There are 128 invariant triples among the 512 tensor entries.
`v4_orthogonality` proves the character sum exactly over the integers.
`octonion_v4_support` checks that the target vanishes off these triples.
`v4_rows_cover` identifies every invariant triple with a reduced equation.
`orbit_sum` then reconstructs all entries of the tensor over the reals.

## Analytic certificate

The map `Rank25Cert.F` is the reduced tensor addition map minus the target.
Its exact Jacobian is `Rank25Cert.J`.
Strict differentiability is proved by the polynomial derivative rules.
The integer residual and right inverse are scaled by `10^12` and `10^6`.
The integer inequalities are transported to real supremum-norm bounds.
The root theorem applies `Krawczyk.exists_root_and_surjective_rat`.

The Jacobian variation estimate uses the conservative coefficient 1350.
It follows from the coordinate bound 9 and total orbit weight at most 25.
Its quadratic coefficient is 75, exactly three times that total weight.
These bounds give a contraction factor about 0.35049.
The scalar ball-inclusion inequality has margin greater than 4.7.
All inequalities used by the root theorem are checked exactly.

## Reduction and independent checking

The right inverse is stored as directly accessible 16-entry integer arrays.
Balanced dispatch selects its rows without decoding a long packed list.
Each Jacobian row has only 18 or 21 contributions.
Cached sparse coefficients are checked against the source polynomial.
Each alpha-row check is split into eight blocks of sixteen columns.
The block equalities use `decide +kernel`; arithmetic assembles the bounds.
No native evaluation oracle is used as a proof rule.

The final theorem's dependencies can be exported with `leanexport`.
`con-ron` checks that export in its default verified mode.
Its fixed WHNF fuel limit requires no command-line override.
The `#print axioms` command below records the theorem's logical dependencies.
-/

set_option Elab.async false
set_option trace.profiler true
set_option trace.profiler.threshold 2000

@[expose] public section
namespace OctonionTensorRank
open TensorRankCore

/-- Exact Cayley–Dickson multiplication tensor. `(octonionMulTensor k) i j`
is coordinate `k` of `e_i * e_j`, with the doubling convention documented
in `Rank25Cert.basisMul`. -/
noncomputable def octonionMulTensor : Tensor3 ℝ 8 8 8 :=
  fun k i j => (Rank25Cert.tensorEntry i.val j.val k.val : ℝ)

open scoped BigOperators
open Rank25Cert

def admissible (i j k : Fin 8) : Prop := Nat.xor (i.val / 2) (j.val / 2) = k.val / 2
instance (i j k : Fin 8) : Decidable (admissible i j k) := inferInstanceAs
  (Decidable (Nat.xor (i.val / 2) (j.val / 2) = k.val / 2))

def v4Sign (g : Fin 4) (i : Fin 8) : Int :=
  let s1 : Int := if i.val < 4 then 1 else -1
  let s2 : Int := if i.val % 4 < 2 then 1 else -1
  if g = 0 then 1 else if g = 1 then s1 else if g = 2 then s2 else s1*s2

/-- Character orthogonality for the two diagonal sign involutions. -/
theorem v4_orthogonality : ∀ i j k : Fin 8,
    (∑ g : Fin 4, v4Sign g i * v4Sign g j * v4Sign g k) =
      if admissible i j k then 4 else 0 := by
  decide +kernel

theorem octonion_v4_support : ∀ i j k : Fin 8,
    ¬ admissible i j k → tensorEntry i j k = 0 := by
  decide +kernel

theorem v4_rows_cover : ∀ i j k : Fin 8, admissible i j k →
    ∃ q : Fin 128, coord q 0 = i ∧ coord q 1 = j ∧ coord q 2 = k := by
  decide +kernel

noncomputable def freeFactor (x : Fin 150 → ℝ) (a : Fin 3) (t : Fin 6)
    (i : Fin 8) : ℝ :=
  x ⟨48*a.val + 8*t.val + i.val, by have := a.isLt; have := t.isLt; have := i.isLt; omega⟩

noncomputable def fixedFactor (x : Fin 150 → ℝ) (a : Fin 3) (i : Fin 8) : ℝ :=
  if hi : i.val < 2 then x ⟨144 + 2*a.val + i.val, by have := a.isLt; omega⟩ else 0

noncomputable def orbitFactor (x : Fin 150 → ℝ) (a : Fin 3) (l : Fin 24)
    (i : Fin 8) : ℝ :=
  let tg := (finProdFinEquiv : Fin 6 × Fin 4 ≃ Fin 24).symm l
  (v4Sign tg.2 i : ℝ) * freeFactor x a tg.1 i

noncomputable def rank25Factor (x : Fin 150 → ℝ) (a : Fin 3) : Fin 25 → Fin 8 → ℝ :=
  fun l => Fin.addCases (orbitFactor x a) (fun _ : Fin 1 => fixedFactor x a) l

theorem orbit_sum (x : Fin 150 → ℝ) (i j k : Fin 8) :
    (∑ l : Fin 24, orbitFactor x 0 l i * orbitFactor x 1 l j * orbitFactor x 2 l k) =
      (if admissible i j k then 4 else 0) *
        ∑ t : Fin 6, freeFactor x 0 t i * freeFactor x 1 t j * freeFactor x 2 t k := by
  have hc := congrArg (fun z : Int => (z : ℝ)) (v4_orthogonality i j k)
  push_cast at hc
  rw [← hc, Finset.sum_mul]
  rw [← Equiv.sum_comp (finProdFinEquiv : Fin 6 × Fin 4 ≃ Fin 24)]
  rw [Fintype.sum_prod_type, Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro g _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro t _
  simp only [orbitFactor, Equiv.symm_apply_apply]
  ring

theorem fixed_sum_support (x : Fin 150 → ℝ) (i j k : Fin 8)
    (h : ¬ admissible i j k) :
    fixedFactor x 0 i * fixedFactor x 1 j * fixedFactor x 2 k = 0 := by
  have hh : ¬ (i.val < 2 ∧ j.val < 2 ∧ k.val < 2) := by
    intro hi
    apply h
    simp only [admissible]
    have h1 : i.val / 2 = 0 := Nat.div_eq_of_lt hi.1
    have h2 : j.val / 2 = 0 := Nat.div_eq_of_lt hi.2.1
    have h3 : k.val / 2 = 0 := Nat.div_eq_of_lt hi.2.2
    simp [h1, h2, h3]
  unfold fixedFactor
  split_ifs <;> simp_all

theorem F_expanded (x : Fin 150 → ℝ) (q : Fin 128) :
    F x q = 4 * (∑ t : Fin 6,
      freeFactor x 0 t (coord q 0) * freeFactor x 1 t (coord q 1) *
        freeFactor x 2 t (coord q 2)) +
      fixedFactor x 0 (coord q 0) * fixedFactor x 1 (coord q 1) *
        fixedFactor x 2 (coord q 2) -
      (tensorEntry (coord q 0) (coord q 1) (coord q 2) : ℝ) := by
  unfold F
  congr 1
  rw [Fin.sum_univ_castSucc, Finset.mul_sum]
  congr 1
  simp only [weight, slot, Fin.val_last]
  norm_num only [show ¬ (6 < 6) by decide, ite_false]
  unfold fixedFactor
  split_ifs <;> simp_all [Nat.mod_eq_of_lt]
  intros
  omega

/-- The V₄ reconstruction: a root of the 128-equation map supplies 25 real terms. -/
theorem hasRankLe_of_F_eq_zero (x : Fin 150 → ℝ) (hx : F x = 0) :
    HasRankLe octonionMulTensor 25 := by
  refine ⟨rank25Factor x 0, rank25Factor x 1, rank25Factor x 2, ?_⟩
  intro k i j
  change (tensorEntry i j k : ℝ) = _
  have hs : (∑ l : Fin 25,
      rank25Factor x 0 l i * rank25Factor x 1 l j * rank25Factor x 2 l k) =
      (∑ l : Fin 24, orbitFactor x 0 l i * orbitFactor x 1 l j * orbitFactor x 2 l k) +
        fixedFactor x 0 i * fixedFactor x 1 j * fixedFactor x 2 k := by
    rw [Fin.sum_univ_add (a := 24) (b := 1)]
    simp [rank25Factor]
  rw [hs, orbit_sum]
  by_cases h : admissible i j k
  · obtain ⟨q, hi, hj, hk⟩ := v4_rows_cover i j k h
    have hf := congrFun hx q
    rw [F_expanded, hi, hj, hk] at hf
    simp only [Pi.zero_apply] at hf
    simp only [h, ite_true]
    linarith
  · rw [octonion_v4_support i j k h, fixed_sum_support x i j k h]
    simp [h]

/-- The exact Cayley–Dickson octonion multiplication tensor has real rank at most 25. -/
theorem octonionMulTensor_hasRankLe_25 : HasRankLe octonionMulTensor 25 := by
  obtain ⟨x, hx⟩ := Rank25Cert.exists_root
  exact hasRankLe_of_F_eq_zero x hx

#print axioms octonionMulTensor_hasRankLe_25

end OctonionTensorRank
