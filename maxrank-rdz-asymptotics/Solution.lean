module

public import Mathlib.Data.Matrix.Mul
public import Mathlib.Basic.Complex.Basic
public import Mathlib.FieldTheory.IsRealClosed.Basic
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.Calculus.FDeriv.Defs
public import Mathlib.Topology.Algebra.Module.FiniteDimension
public import Mathlib.Topology.Instances.Matrix
public import Mathlib.Analysis.Normed.Module.FiniteDimension
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Tactic

import MaxrankRdzAsymptotics
import TensorRankCore.Tensor3.RDZLowerBound
import TensorRankCore.Tensor3.BMAmplification

@[expose] public section

noncomputable section

namespace MaxrankRdzAsymptoticsChallenge

open Module

abbrev Tensor3 (K : Type*) (m n p : ℕ) := Fin p → Matrix (Fin m) (Fin n) K

def HasRankLe {K : Type*} [CommSemiring K] {m n p : ℕ}
    (T : Tensor3 K m n p) (r : ℕ) : Prop :=
  ∃ (u : Fin r → Fin m → K) (v : Fin r → Fin n → K) (w : Fin r → Fin p → K),
    ∀ (k : Fin p) (i : Fin m) (j : Fin n),
      T k i j = ∑ l : Fin r, u l i * v l j * w l k

def MaxRankLe (K : Type*) [CommSemiring K] (m n p r : ℕ) : Prop :=
  ∀ T : Tensor3 K m n p, HasRankLe T r

abbrev FactorSpace (K : Type*) (m n p r : ℕ) :=
  (Fin r → Fin m → K) × (Fin r → Fin n → K) × (Fin r → Fin p → K)

def addMap {K : Type*} [CommSemiring K] {m n p r : ℕ}
    (x : FactorSpace K m n p r) : Tensor3 K m n p :=
  fun k => Matrix.of fun i j => ∑ l : Fin r, x.1 l i * x.2.1 l j * x.2.2 l k

def addMapDerivLin {K : Type*} [CommSemiring K] {m n p r : ℕ}
    (x : FactorSpace K m n p r) : FactorSpace K m n p r →ₗ[K] Tensor3 K m n p where
  toFun d := fun k i j => ∑ l : Fin r,
    (d.1 l i * x.2.1 l j * x.2.2 l k +
      x.1 l i * d.2.1 l j * x.2.2 l k + x.1 l i * x.2.1 l j * d.2.2 l k)
  map_add' d e := by
    ext k i j
    change (∑ l : Fin r, _) = (∑ l : Fin r,
      (d.1 l i * x.2.1 l j * x.2.2 l k + x.1 l i * d.2.1 l j * x.2.2 l k +
        x.1 l i * x.2.1 l j * d.2.2 l k)) + (∑ l : Fin r,
      (e.1 l i * x.2.1 l j * x.2.2 l k + x.1 l i * e.2.1 l j * x.2.2 l k +
        x.1 l i * x.2.1 l j * e.2.2 l k))
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro l _
    simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply]
    ring
  map_smul' c d := by
    ext k i j
    change (∑ l : Fin r, _) = c * (∑ l : Fin r,
      (d.1 l i * x.2.1 l j * x.2.2 l k + x.1 l i * d.2.1 l j * x.2.2 l k +
        x.1 l i * x.2.1 l j * d.2.2 l k))
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro l _
    simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]
    ring

def rdzTangentSubmodule {K : Type*} [Field K] {m n p r : ℕ}
    (x : FactorSpace K m n p r) : Submodule K (Tensor3 K m n p) :=
  LinearMap.range (addMapDerivLin x)

/-- Continuous realization of the algebraic differential. -/
def addMapDeriv {K : Type*} [NontriviallyNormedField K] [CompleteSpace K]
    {m n p r : ℕ} (x : FactorSpace K m n p r) :
    FactorSpace K m n p r →L[K] Tensor3 K m n p :=
  (addMapDerivLin x).toContinuousLinearMap

def rdzPairSpan {K : Type*} [Field K] {a b r : ℕ}
    (u : Fin r → Fin a → K) (v : Fin r → Fin b → K) :
    Submodule K (Fin a → Fin b → K) :=
  Submodule.span K (Set.range (fun l i j => u l i * v l j))

/-- Subgroup index for the explicit cyclic/dihedral construction. -/
def dihedralParam (n : ℕ) : ℕ :=
  if Even n then n / 2 + 1 else 2 * ((n + 5) / 4)

def kronFactors {K : Type*} [CommSemiring K] {m n p r k s : ℕ}
    (x : FactorSpace K m n p r) (y : FactorSpace K k k k s) :
    FactorSpace K (k*m) (k*n) (k*p) (r*s) :=
  (fun l i => y.1 (finProdFinEquiv.symm l).2 (finProdFinEquiv.symm i).1 *
      x.1 (finProdFinEquiv.symm l).1 (finProdFinEquiv.symm i).2,
   fun l j => y.2.1 (finProdFinEquiv.symm l).2 (finProdFinEquiv.symm j).1 *
      x.2.1 (finProdFinEquiv.symm l).1 (finProdFinEquiv.symm j).2,
   fun l t => y.2.2 (finProdFinEquiv.symm l).2 (finProdFinEquiv.symm t).1 *
      x.2.2 (finProdFinEquiv.symm l).1 (finProdFinEquiv.symm t).2)

variable {K : Type*} [Field K]

def AllNonzero {n r : ℕ} (P : FactorSpace K n n n r) : Prop :=
  ∀ t, P.1 t ≠ 0 ∧ P.2.1 t ≠ 0 ∧ P.2.2 t ≠ 0

def splitFactorsA {n r : ℕ} (P : FactorSpace K n n n r)
    (t : Fin r) (a b : Fin n → K) : FactorSpace K n n n (r + 1) := by
  classical
  exact (Fin.snoc (Function.update P.1 t a) b,
    Fin.snoc P.2.1 (P.2.1 t), Fin.snoc P.2.2 (P.2.2 t))

def splitFactorsB {n r : ℕ} (P : FactorSpace K n n n r)
    (t : Fin r) (a b : Fin n → K) : FactorSpace K n n n (r + 1) :=
  let Q := splitFactorsA (P.2.1, P.1, P.2.2) t a b
  (Q.2.1, Q.1, Q.2.2)

def splitFactorsC {n r : ℕ} (P : FactorSpace K n n n r)
    (t : Fin r) (a b : Fin n → K) : FactorSpace K n n n (r + 1) :=
  let Q := splitFactorsA (P.2.2, P.1, P.2.1) t a b
  (Q.2.1, Q.2.2, Q.1)

def basisFactors {n r : ℕ} (P : FactorSpace K n n n r)
    (eA eB eC : (Fin n → K) ≃ₗ[K] (Fin n → K))
    (cA cB cC : Fin r → Kˣ) : FactorSpace K n n n r :=
  (fun t => (cA t : K) • eA (P.1 t),
   fun t => (cB t : K) • eB (P.2.1 t),
   fun t => (cC t : K) • eC (P.2.2 t))

def diagonalFactors (K : Type*) [Field K] (n : ℕ) : FactorSpace K n n n n :=
  (fun t => Pi.single t 1, fun t => Pi.single t 1, fun t => Pi.single t 1)

inductive SplitReachable (n : ℕ) : (Σ r, FactorSpace K n n n r) → Prop
  | base : SplitReachable n ⟨n, diagonalFactors K n⟩
  | basisChange {r : ℕ} {P : FactorSpace K n n n r}
      (h : SplitReachable n ⟨r, P⟩)
      (eA eB eC : (Fin n → K) ≃ₗ[K] (Fin n → K)) (cA cB cC : Fin r → Kˣ) :
      SplitReachable n ⟨r, basisFactors P eA eB eC cA cB cC⟩
  | splitA {r : ℕ} {P : FactorSpace K n n n r}
      (h : SplitReachable n ⟨r, P⟩) (hP : AllNonzero P)
      (t : Fin r) (a b : Fin n → K) (ha : a ≠ 0) (hb : b ≠ 0)
      (hab : a + b = P.1 t) : SplitReachable n ⟨r + 1, splitFactorsA P t a b⟩
  | splitB {r : ℕ} {P : FactorSpace K n n n r}
      (h : SplitReachable n ⟨r, P⟩) (hP : AllNonzero P)
      (t : Fin r) (a b : Fin n → K) (ha : a ≠ 0) (hb : b ≠ 0)
      (hab : a + b = P.2.1 t) : SplitReachable n ⟨r + 1, splitFactorsB P t a b⟩
  | splitC {r : ℕ} {P : FactorSpace K n n n r}
      (h : SplitReachable n ⟨r, P⟩) (hP : AllNonzero P)
      (t : Fin r) (a b : Fin n → K) (ha : a ≠ 0) (hb : b ≠ 0)
      (hab : a + b = P.2.2 t) : SplitReachable n ⟨r + 1, splitFactorsC P t a b⟩

private theorem splitReachable_core {n : ℕ} {x : Σ r, FactorSpace K n n n r}
    (h : SplitReachable n x) : MaxrankRdzAsymptotics.SplitReachable n x := by
  induction h with
  | base => exact .base
  | basisChange _ eA eB eC cA cB cC ih => exact .basisChange ih eA eB eC cA cB cC
  | splitA _ hP t a b ha hb hab ih => exact .splitA ih hP t a b ha hb hab
  | splitB _ hP t a b ha hb hab ih => exact .splitB ih hP t a b ha hb hab
  | splitC _ hP t a b ha hb hab ih => exact .splitC ih hP t a b ha hb hab

theorem maxRankLe_8_8_8_33_real :
    MaxRankLe ℝ 8 8 8 33 := by
  exact MaxrankRdzAsymptotics.maxRankLe_8_8_8_33_real

theorem maxRankLe_8_8_8_33_complex :
    MaxRankLe ℂ 8 8 8 33 := by
  exact MaxrankRdzAsymptotics.maxRankLe_8_8_8_33_complex

theorem maxRankLe_8_8_8_33_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 8 8 8 33 := by
  exact MaxrankRdzAsymptotics.maxRankLe_8_8_8_33_realClosed R

theorem maxRankLe_8_8_9_37_real :
    MaxRankLe ℝ 8 8 9 37 := by
  exact MaxrankRdzAsymptotics.maxRankLe_8_8_9_37_real

theorem maxRankLe_8_8_9_37_complex :
    MaxRankLe ℂ 8 8 9 37 := by
  exact MaxrankRdzAsymptotics.maxRankLe_8_8_9_37_complex

theorem maxRankLe_8_8_9_37_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 8 8 9 37 := by
  exact MaxrankRdzAsymptotics.maxRankLe_8_8_9_37_realClosed R

theorem maxRankLe_8_9_9_39_real :
    MaxRankLe ℝ 8 9 9 39 := by
  exact MaxrankRdzAsymptotics.maxRankLe_8_9_9_39_real

theorem maxRankLe_8_9_9_39_complex :
    MaxRankLe ℂ 8 9 9 39 := by
  exact MaxrankRdzAsymptotics.maxRankLe_8_9_9_39_complex

theorem maxRankLe_8_9_9_39_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 8 9 9 39 := by
  exact MaxrankRdzAsymptotics.maxRankLe_8_9_9_39_realClosed R

theorem maxRankLe_9_9_9_40_real :
    MaxRankLe ℝ 9 9 9 40 := by
  exact MaxrankRdzAsymptotics.maxRankLe_9_9_9_40_real

theorem maxRankLe_9_9_9_40_complex :
    MaxRankLe ℂ 9 9 9 40 := by
  exact MaxrankRdzAsymptotics.maxRankLe_9_9_9_40_complex

theorem maxRankLe_9_9_9_40_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 9 9 9 40 := by
  exact MaxrankRdzAsymptotics.maxRankLe_9_9_9_40_realClosed R

theorem maxRankLe_10_10_10_49_real :
    MaxRankLe ℝ 10 10 10 49 := by
  exact MaxrankRdzAsymptotics.maxRankLe_10_10_10_49_real

theorem maxRankLe_10_10_10_49_complex :
    MaxRankLe ℂ 10 10 10 49 := by
  exact MaxrankRdzAsymptotics.maxRankLe_10_10_10_49_complex

theorem maxRankLe_10_10_10_49_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 10 10 10 49 := by
  exact MaxrankRdzAsymptotics.maxRankLe_10_10_10_49_realClosed R

theorem maxRankLe_6k_bmSeed_real (k : ℕ) (hk : 1 ≤ k) :
    MaxRankLe ℝ (6 * k) (6 * k) (6 * k) (14 * (k * k + k)) := by
  exact MaxrankRdzAsymptotics.maxRankLe_6k_bmSeed_real k hk

theorem maxRankLe_6k_bmSeed_complex (k : ℕ) (hk : 1 ≤ k) :
    MaxRankLe ℂ (6 * k) (6 * k) (6 * k) (14 * (k * k + k)) := by
  exact MaxrankRdzAsymptotics.maxRankLe_6k_bmSeed_complex k hk

theorem maxRankLe_6k_bmSeed_realClosed (R : Type*) [Field R] [IsRealClosed R]
    (k : ℕ) (hk : 1 ≤ k) :
    MaxRankLe R (6 * k) (6 * k) (6 * k) (14 * (k * k + k)) := by
  exact MaxrankRdzAsymptotics.maxRankLe_6k_bmSeed_realClosed R k hk

theorem maxRankLe_18_18_18_168_real : MaxRankLe ℝ 18 18 18 168 := by
  exact MaxrankRdzAsymptotics.maxRankLe_18_18_18_168_real

theorem maxRankLe_18_18_18_168_complex : MaxRankLe ℂ 18 18 18 168 := by
  exact MaxrankRdzAsymptotics.maxRankLe_18_18_18_168_complex

theorem maxRankLe_18_18_18_168_realClosed (R : Type*) [Field R] [IsRealClosed R] :
    MaxRankLe R 18 18 18 168 := by
  exact MaxrankRdzAsymptotics.maxRankLe_18_18_18_168_realClosed R

theorem maxRankLe_real_dihedralENTF (n : ℕ) (hn : 2 ≤ n) : MaxRankLe ℝ n n n (n * dihedralParam n) := by
  exact MaxrankRdzAsymptotics.maxRankLe_real_dihedralENTF n hn

theorem maxRankLe_complex_dihedralENTF (n : ℕ) (hn : 2 ≤ n) : MaxRankLe ℂ n n n (n * dihedralParam n) := by
  exact MaxrankRdzAsymptotics.maxRankLe_complex_dihedralENTF n hn

theorem maxRankLe_realClosed_dihedralENTF (R : Type*) [Field R] [IsRealClosed R] (n : ℕ) (hn : 2 ≤ n) : MaxRankLe R n n n (n * dihedralParam n) := by
  exact MaxrankRdzAsymptotics.maxRankLe_realClosed_dihedralENTF R n hn

theorem dihedralENTF_length_le (n : ℕ) (_hn : 2 ≤ n) : 2 * (n * dihedralParam n) ≤ n ^ 2 + 5 * n := by
  exact MaxrankRdzAsymptotics.dihedralENTF_length_le n _hn

theorem rdz_lower_bound_universal {a b c r : ℕ} (x : FactorSpace K a b c r)
    (ha : 2 ≤ a) (hab : a ≤ b) (hbc : b ≤ c)
    (hzero : addMap x = 0) (hfull : rdzTangentSubmodule x = ⊤) :
    a * b ≤ r ∨
      a * b * c + a ^ 2 + b ^ 2 + c ^ 2 ≤ (a + b + c - 2) * r + 2 * a := by
  exact TensorRankCore.rdz_lower_bound_universal x ha hab hbc hzero hfull

theorem rdz_lower_bound_cube {n r : ℕ} (x : FactorSpace K n n n r)
    (hn : 2 ≤ n) (hzero : addMap x = 0) (hfull : rdzTangentSubmodule x = ⊤) :
    n ^ 3 + 3 * n ^ 2 ≤ (3 * n - 2) * r + 2 * n := by
  exact TensorRankCore.rdz_lower_bound_cube x hn hzero hfull

theorem no_rdz_555_le_14 {r : ℕ} (hr : r ≤ 14) (x : FactorSpace K 5 5 5 r)
    (hzero : addMap x = 0) : rdzTangentSubmodule x ≠ ⊤ := by
  exact TensorRankCore.no_rdz_555_le_14 hr x hzero

theorem exists_rdz_ab (a b c : ℕ) :
    ∃ x : FactorSpace K a b c (a * b),
      addMap x = 0 ∧ rdzTangentSubmodule x = ⊤ := by
  exact TensorRankCore.exists_rdz_ab a b c

theorem block_rdz_obstruction {n : ℕ} {ι : Type*} [Fintype ι] (hn : 8 ≤ n)
    (r : ι → ℕ) (P : ∀ i, FactorSpace K n n n (r i))
    (U V W : ι → Submodule K (Fin n → K))
    (hu : ∀ i t, (P i).1 t ∈ U i) (hv : ∀ i t, (P i).2.1 t ∈ V i)
    (hw : ∀ i t, (P i).2.2 t ∈ W i)
    (hU : ∀ i, 1 ≤ finrank K (U i)) (hV : ∀ i, 1 ≤ finrank K (V i))
    (hW : ∀ i, 1 ≤ finrank K (W i)) (hzero : ∀ i, addMap (P i) = 0)
    (hBC : ∀ i, finrank K (rdzPairSpan (P i).2.1 (P i).2.2) =
      finrank K (V i) * finrank K (W i))
    (hAC : ∀ i, finrank K (rdzPairSpan (P i).1 (P i).2.2) =
      finrank K (U i) * finrank K (W i))
    (hAB : ∀ i, finrank K (rdzPairSpan (P i).1 (P i).2.1) =
      finrank K (U i) * finrank K (V i))
    (hcover : (⨆ i, rdzTangentSubmodule (P i)) = ⊤) :
    (n : ℝ) ^ 3 ≤ ((3 * n + 4 : ℝ) - 2 * Real.sqrt (6 * n + 4)) *
      (∑ i, (r i : ℝ)) := by
  exact MaxrankRdzAsymptotics.block_rdz_obstruction hn r P U V W hu hv hw hU hV hW hzero hBC hAC hAB hcover

theorem kronFactors_not_surjective_of_efficient {n m r q : ℕ}
    (P : FactorSpace K n n n r) (Q : FactorSpace K m m m q)
    (hr : 2 * r < n ^ 2) (hq : q < m ^ 2) :
    ¬ Function.Surjective (addMapDerivLin (kronFactors P Q)) := by
  exact MaxrankRdzAsymptotics.kronFactors_not_surjective_of_efficient P Q hr hq

theorem diagonal_splitting_lower_bound {n r : ℕ} (hn : 2 ≤ n)
    (P : FactorSpace K n n n r) (hreach : SplitReachable n ⟨r, P⟩)
    (hfull : rdzTangentSubmodule P = ⊤) : n ^ 2 ≤ 2 * r := by
  exact MaxrankRdzAsymptotics.diagonal_splitting_lower_bound hn P
    (splitReachable_core hreach) hfull

end MaxrankRdzAsymptoticsChallenge
