module

public import Mathlib.Data.Matrix.Mul
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.Instances.Matrix
import OctonionTensorRank
import TensorRankCore.Tensor3.PencilBorderRankGap

/-!
# Real octonion tensor ranks and rotation pencils

All ranks and border ranks below are over the real numbers. Tensors are stored
as frontal slices, and rank means an exact sum of decomposable tensors.
Border rank uses closure in the finite product topology, so the approximating
rank decompositions also have real coefficients.

The Cayley–Dickson convention is `(a,b)(c,d) = (ac - conj(d)b, da + b conj(c))`.
The octonion tensor has output slices; `L_oct` instead contracts the left input
and has output rows. The quaternion block tensor uses input rows and output
columns, sharing its four-dimensional slice mode between the two blocks.
-/

@[expose] public section

namespace OctonionTensorRankChallenge

open scoped BigOperators Matrix

/-- A three-way tensor represented by `p` frontal `m × n` slices. -/
abbrev Tensor3 (K : Type*) (m n p : ℕ) := Fin p → Matrix (Fin m) (Fin n) K

/-- A decomposition into `r` decomposable tensors; zero summands are allowed. -/
def HasRankLe {K : Type*} [CommSemiring K] {m n p : ℕ}
    (T : Tensor3 K m n p) (r : ℕ) : Prop :=
  ∃ (u : Fin r → Fin m → K) (v : Fin r → Fin n → K) (w : Fin r → Fin p → K),
    ∀ (k : Fin p) (i : Fin m) (j : Fin n),
      T k i j = ∑ l : Fin r, u l i * v l j * w l k

/-- Border rank at most `r`: membership in the closure of the rank locus. -/
def HasBorderRankLe {𝕜 : Type*} [CommSemiring 𝕜] [TopologicalSpace 𝕜]
    {m n p : ℕ} (T : Tensor3 𝕜 m n p) (r : ℕ) : Prop :=
  T ∈ closure {S : Tensor3 𝕜 m n p | HasRankLe S r}

/-- Basis multiplication after `n` Cayley–Dickson doublings.
The pair records the output basis index and its integer sign.
At each doubling the first half is `(a,0)` and the second half is `(0,b)`;
conjugation fixes basis index zero and negates every imaginary basis vector. -/
def basisMul : Nat → Nat → Nat → Nat × Int
  | 0, _, _ => (0, 1)
  | n + 1, i, j =>
    let h := 2 ^ n
    if i < h then
      if j < h then basisMul n i j
      else let z := basisMul n (j - h) i; (z.1 + h, z.2)
    else if j < h then
      let z := basisMul n (i - h) j
      (z.1 + h, z.2 * (if j = 0 then 1 else -1))
    else
      let z := basisMul n (j - h) (i - h)
      (z.1, -z.2 * (if j - h = 0 then 1 else -1))

/-- Coordinate `k` of the octonion basis product `e_i * e_j`. -/
def tensorEntry (i j k : Nat) : Int :=
  let z := basisMul 3 i j
  if k = z.1 then z.2 else 0

/-- Real octonion multiplication in the ordered Cayley–Dickson basis.
Its `(k,i,j)` entry is the output coordinate `k` of `e_i * e_j`. -/
noncomputable def octonionMulTensor : Tensor3 ℝ 8 8 8 :=
  fun k i j => (tensorEntry i.val j.val k.val : ℝ)

/-- Left multiplication by `a`, with output rows and right-input columns. -/
noncomputable def L_oct (a : Fin 8 → ℝ) : Matrix (Fin 8) (Fin 8) ℝ :=
  fun k j => ∑ i, a i * octonionMulTensor k i j

/-- Restriction to left parameters in the span of the first three basis vectors.
The slices are left multiplication by `1`, `i`, and `j`. -/
noncomputable def tauOctonion : Tensor3 ℝ 8 8 3 :=
  fun k => L_oct (Pi.single (k.castLE (by decide)) 1)

/-- Restriction to the quaternionic span of the first four basis vectors.
The slices are left multiplication by `1`, `i`, `j`, and `k`. -/
noncomputable def octonionW4 : Tensor3 ℝ 8 8 4 :=
  fun k => L_oct (Pi.single (k.castLE (by decide)) 1)

/-- Hamilton left multiplication in the basis `(1,i,j,k)`. -/
def quatLeft (a : Fin 4 → ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![a 0, -a 1, -a 2, -a 3;
     a 1, a 0, -a 3, a 2;
     a 2, a 3, a 0, -a 1;
     a 3, -a 2, a 1, a 0]

/-- Quaternion slices in the input-row, output-column convention.
Slice `k` is the transpose of left multiplication by the basis vector `e_k`. -/
def quatMulTensor : Tensor3 ℝ 4 4 4 :=
  fun k => (quatLeft (fun i => if i = k then 1 else 0))ᵀ

/-- Coordinate signs of quaternion conjugation. -/
def quatSign : Fin 4 → ℝ := ![1, -1, -1, -1]

/-- Quaternion conjugation as a diagonal matrix. -/
def quatConj : Matrix (Fin 4) (Fin 4) ℝ := Matrix.diagonal quatSign

/-- Opposite quaternion multiplication, in the same slice convention. -/
def quatMulTensorOp : Tensor3 ℝ 4 4 4 :=
  fun k => quatConj * (quatMulTensor k)ᵀ * quatConj

/-- The amalgamated direct sum `T_ℍ ⊕_A T_ℍᵒᵖ`.
The two diagonal blocks share the slice index; both off-diagonal blocks vanish. -/
def quatDirectSum : Tensor3 ℝ 8 8 4 := fun k =>
  Fin.addCases (m := 4) (n := 4)
    (fun i => Fin.addCases (m := 4) (n := 4) (fun j => quatMulTensor k i j) (fun _ => 0))
    (fun i => Fin.addCases (m := 4) (n := 4) (fun _ => 0) (fun j => quatMulTensorOp k i j))

/-- `m` consecutive rotation blocks `[[0,-1],[1,0]]`.
Coordinates `2q` and `2q+1` belong to block `q`. -/
def rotMatrix (m : ℕ) : Matrix (Fin (2 * m)) (Fin (2 * m)) ℝ :=
  fun i j => if i.val / 2 = j.val / 2 then
    if i.val % 2 = 0 ∧ j.val % 2 = 1 then -1
    else if i.val % 2 = 1 ∧ j.val % 2 = 0 then 1 else 0
  else 0

/-- The real two-slice pencil `P_m = (I_{2m}, J_m)`. -/
def rotPencil (m : ℕ) : Tensor3 ℝ (2 * m) (2 * m) 2 :=
  fun k => if k = 0 then 1 else rotMatrix m

/-- Real octonion multiplication has rank between eighteen and twenty-five. -/
theorem octonionMulTensor_exact_bounds :
    HasRankLe octonionMulTensor 25 ∧ ¬ HasRankLe octonionMulTensor 17 := OctonionTensorRank.octonionMulTensor_exact_bounds

/-- The three-slice octonion restriction has real rank exactly thirteen. -/
theorem tauOctonion_exact_rank_13 :
    HasRankLe tauOctonion 13 ∧ ¬ HasRankLe tauOctonion 12 := OctonionTensorRank.tauOctonion_exact_rank_13

/-- Two rank-eight quaternion tensors share a fifteen-term block decomposition. -/
theorem real_quaternion_directSum_nonadditive :
    HasRankLe quatMulTensor 8 ∧ ¬ HasRankLe quatMulTensor 7 ∧
    HasRankLe quatMulTensorOp 8 ∧ ¬ HasRankLe quatMulTensorOp 7 ∧
    HasRankLe quatDirectSum 15 := by
  have h := OctonionTensorRank.real_quaternion_directSum_nonadditive
  exact ⟨h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2, h.1⟩

/-- The quaternionic four-slice octonion restriction has rank at most fifteen. -/
theorem octonionW4_hasRankLe_15 : HasRankLe octonionW4 15 := OctonionTensorRank.octonionW4_hasRankLe_15

/-- The rotation pencil has real border rank `2m+1` and real rank `3m`. -/
theorem rotPencil_exact_border_and_rank_gap :
    ∀ m : ℕ, 2 ≤ m →
      HasBorderRankLe (rotPencil m) (2 * m + 1) ∧
      ¬ HasBorderRankLe (rotPencil m) (2 * m) ∧
      HasRankLe (rotPencil m) (3 * m) ∧
      ¬ HasRankLe (rotPencil m) (3 * m - 1) := by
  intro m hm
  have h := TensorRankCore.rotPencil_exact_border_and_rank_gap m hm
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

end OctonionTensorRankChallenge
