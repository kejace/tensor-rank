module

public import TensorRankCore.Tensor3.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.LinearAlgebra.Matrix.Rank

/-!
# Foundations for Real Symmetric Order-3 Tensor Rank and Real Comon's Conjecture

Defines `IsSymmetric`, `HasSymRankLe`, `HasWeightedSymRankLe`, symmetric linear change of
coordinates `symAction`, contraction matrix `contractionMat`, symmetric products `symCube` /
`symProd3`, and proves basic invariance and real-cube-root equivalence lemmas.
-/

@[expose] public section

namespace RealComon444

open TensorRankCore

/-- Symmetry of a cubic `n × n × n` tensor `T : Tensor3 K n n n` (where `T k i j` is entry `(i,j,k)`). -/
def IsSymmetric {K : Type*} {n : ℕ} (T : Tensor3 K n n n) : Prop :=
  (∀ k i j, T k i j = T k j i) ∧ (∀ k i j, T k i j = T i k j)

theorem IsSymmetric.swap12 {K : Type*} {n : ℕ} {T : Tensor3 K n n n} (h : IsSymmetric T)
    (k i j : Fin n) : T k i j = T k j i := h.1 k i j

theorem IsSymmetric.swap01 {K : Type*} {n : ℕ} {T : Tensor3 K n n n} (h : IsSymmetric T)
    (k i j : Fin n) : T k i j = T i k j := h.2 k i j

theorem IsSymmetric.swap02 {K : Type*} {n : ℕ} {T : Tensor3 K n n n} (h : IsSymmetric T)
    (k i j : Fin n) : T k i j = T j i k := by
  calc T k i j = T k j i := h.1 k i j
    _ = T j k i := h.2 k j i
    _ = T j i k := h.1 j k i

theorem isSymmetric_zero {K : Type*} [Zero K] {n : ℕ} :
    IsSymmetric (0 : Tensor3 K n n n) := ⟨fun _ _ _ => rfl, fun _ _ _ => rfl⟩

theorem isSymmetric_add {K : Type*} [Add K] {n : ℕ} {T₁ T₂ : Tensor3 K n n n}
    (h₁ : IsSymmetric T₁) (h₂ : IsSymmetric T₂) : IsSymmetric (T₁ + T₂) :=
  ⟨fun k i j => congrArg₂ (· + ·) (h₁.1 k i j) (h₂.1 k i j),
   fun k i j => congrArg₂ (· + ·) (h₁.2 k i j) (h₂.2 k i j)⟩

theorem isSymmetric_sub {K : Type*} [Sub K] {n : ℕ} {T₁ T₂ : Tensor3 K n n n}
    (h₁ : IsSymmetric T₁) (h₂ : IsSymmetric T₂) : IsSymmetric (T₁ - T₂) :=
  ⟨fun k i j => congrArg₂ (· - ·) (h₁.1 k i j) (h₂.1 k i j),
   fun k i j => congrArg₂ (· - ·) (h₁.2 k i j) (h₂.2 k i j)⟩

theorem isSymmetric_smul {K : Type*} [SMul K K] {n : ℕ} (c : K) {T : Tensor3 K n n n}
    (h : IsSymmetric T) : IsSymmetric (c • T) :=
  ⟨fun k i j => congrArg (c • ·) (h.1 k i j),
   fun k i j => congrArg (c • ·) (h.2 k i j)⟩

/-- Symmetric rank-1 cube `v^{\otimes 3}`. -/
def symCube {K : Type*} [Mul K] {n : ℕ} (v : Fin n → K) : Tensor3 K n n n :=
  rankOne v v v

theorem isSymmetric_symCube {K : Type*} [CommSemiring K] {n : ℕ} (v : Fin n → K) :
    IsSymmetric (symCube v) := by
  constructor <;> intro k i j <;> simp only [symCube, rankOne, Matrix.of_apply] <;> ring

/-- Unweighted symmetric (Waring) rank at most `r`: `T = ∑ l, L l ⊗ L l ⊗ L l`. -/
def HasSymRankLe {K : Type*} [CommSemiring K] {n : ℕ}
    (T : Tensor3 K n n n) (r : ℕ) : Prop :=
  ∃ L : Fin r → Fin n → K,
    ∀ k i j : Fin n, T k i j = ∑ l : Fin r, L l i * L l j * L l k

/-- Weighted symmetric (Waring) rank at most `r`: `T = ∑ l, c l • (L l)^{\otimes 3}`. -/
def HasWeightedSymRankLe {K : Type*} [CommSemiring K] {n : ℕ}
    (T : Tensor3 K n n n) (r : ℕ) : Prop :=
  ∃ (c : Fin r → K) (L : Fin r → Fin n → K),
    ∀ k i j : Fin n, T k i j = ∑ l : Fin r, c l * (L l i * L l j * L l k)

theorem hasSymRankLe_imp_hasRankLe {K : Type*} [CommSemiring K] {n r : ℕ}
    {T : Tensor3 K n n n} (h : HasSymRankLe T r) : HasRankLe T r := by
  rcases h with ⟨L, hL⟩
  exact ⟨L, L, L, hL⟩

theorem hasSymRankLe_imp_isSymmetric {K : Type*} [CommSemiring K] {n r : ℕ}
    {T : Tensor3 K n n n} (h : HasSymRankLe T r) : IsSymmetric T := by
  rcases h with ⟨L, hL⟩
  constructor <;> intro k i j <;> rw [hL, hL] <;> refine Finset.sum_congr rfl fun l _ => by ring

theorem hasSymRankLe_zero {K : Type*} [CommSemiring K] {n : ℕ} :
    HasSymRankLe (0 : Tensor3 K n n n) 0 :=
  ⟨fun l => Fin.elim0 l, fun _ _ _ => by simp⟩

theorem hasSymRankLe_symCube {K : Type*} [CommSemiring K] {n : ℕ} (v : Fin n → K) :
    HasSymRankLe (symCube v) 1 :=
  ⟨fun _ => v, fun k i j => by simp [symCube, rankOne]⟩

theorem hasSymRankLe_mono {K : Type*} [CommSemiring K] {n r₁ r₂ : ℕ}
    {T : Tensor3 K n n n} (h : HasSymRankLe T r₁) (hle : r₁ ≤ r₂) :
    HasSymRankLe T r₂ := by
  rcases h with ⟨L, hL⟩
  refine ⟨fun l => if hl : l.1 < r₁ then L ⟨l.1, hl⟩ else 0, fun k i j => ?_⟩
  rw [hL k i j]
  symm
  rw [← Finset.sum_subset (s₁ := Finset.univ.filter (fun l : Fin r₂ => l.1 < r₁))
        (Finset.subset_univ _)]
  · refine Finset.sum_bij (fun l hl => ⟨l.1, (Finset.mem_filter.mp hl).2⟩)
      (fun _ _ => Finset.mem_univ _)
      (fun _ _ _ _ heq => Fin.ext (by simpa using congrArg Fin.val heq))
      (fun l _ => ⟨⟨l.1, lt_of_lt_of_le l.2 hle⟩, by simp [l.2], by simp⟩)
      (fun l hl => by have hlt : l.1 < r₁ := (Finset.mem_filter.mp hl).2; simp [hlt])
  · intro l _ hl
    have hge : ¬ l.1 < r₁ := by simpa using hl
    simp [hge]

theorem hasSymRankLe_add {K : Type*} [CommSemiring K] {n r₁ r₂ : ℕ}
    {T₁ T₂ : Tensor3 K n n n} (h₁ : HasSymRankLe T₁ r₁) (h₂ : HasSymRankLe T₂ r₂) :
    HasSymRankLe (T₁ + T₂) (r₁ + r₂) := by
  rcases h₁ with ⟨L₁, hL₁⟩
  rcases h₂ with ⟨L₂, hL₂⟩
  refine ⟨Fin.addCases L₁ L₂, fun k i j => ?_⟩
  change T₁ k i j + T₂ k i j = _
  rw [hL₁ k i j, hL₂ k i j, Fin.sum_univ_add]
  congr 1
  · refine Finset.sum_congr rfl fun l _ => by simp [Fin.addCases_left]
  · refine Finset.sum_congr rfl fun l _ => by simp [Fin.addCases_right]

/-- Every real number has a real cube root. -/
noncomputable def realCubeRoot (a : ℝ) : ℝ :=
  if 0 ≤ a then a ^ (1 / 3 : ℝ) else -((-a) ^ (1 / 3 : ℝ))

theorem realCubeRoot_pow_three (a : ℝ) : (realCubeRoot a) ^ 3 = a := by
  unfold realCubeRoot
  split_ifs with ha
  · rw [← Real.rpow_natCast, ← Real.rpow_mul ha]
    norm_num
  · have hneg : 0 ≤ -a := by linarith
    have h3 : (-((-a) ^ (1 / 3 : ℝ))) ^ 3 = -(((-a) ^ (1 / 3 : ℝ)) ^ 3) := by ring
    rw [h3, ← Real.rpow_natCast, ← Real.rpow_mul hneg]
    norm_num

/-- Over `ℝ`, weighted symmetric rank ≤ `r` is equivalent to unweighted symmetric rank ≤ `r`. -/
theorem hasSymRankLe_iff_weighted_real {n r : ℕ} {T : Tensor3 ℝ n n n} :
    HasSymRankLe T r ↔ HasWeightedSymRankLe T r := by
  constructor
  · rintro ⟨L, hL⟩
    exact ⟨fun _ => 1, L, fun k i j => by simpa using hL k i j⟩
  · rintro ⟨c, L, hL⟩
    refine ⟨fun l i => realCubeRoot (c l) * L l i, fun k i j => ?_⟩
    rw [hL k i j]
    refine Finset.sum_congr rfl fun l _ => ?_
    have hcube : realCubeRoot (c l) * realCubeRoot (c l) * realCubeRoot (c l) = c l := by
      have h := realCubeRoot_pow_three (c l)
      linarith [show (realCubeRoot (c l)) ^ 3 =
          realCubeRoot (c l) * realCubeRoot (c l) * realCubeRoot (c l) by ring]
    calc c l * (L l i * L l j * L l k)
        = (realCubeRoot (c l) * realCubeRoot (c l) * realCubeRoot (c l)) *
            (L l i * L l j * L l k) := by rw [hcube]
      _ = (realCubeRoot (c l) * L l i) * (realCubeRoot (c l) * L l j) *
            (realCubeRoot (c l) * L l k) := by ring

/-- Symmetric congruence action `(A · T)_{ijk} = ∑_{a,b,c} A_{ia} A_{jb} A_{kc} T_{abc}`
    (covariant in all three modes). -/
def symAction {K : Type*} [CommSemiring K] {m n : ℕ}
    (A : Matrix (Fin m) (Fin n) K) (T : Tensor3 K n n n) : Tensor3 K m m m :=
  fun k => Matrix.of fun i j =>
    ∑ c : Fin n, ∑ a : Fin n, ∑ b : Fin n, A i a * A j b * A k c * T c a b

theorem isSymmetric_symAction {K : Type*} [CommSemiring K] {m n : ℕ}
    (A : Matrix (Fin m) (Fin n) K) {T : Tensor3 K n n n} (hT : IsSymmetric T) :
    IsSymmetric (symAction A T) := by
  constructor
  · intro k i j
    simp only [symAction, Matrix.of_apply]
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun a _ => ?_
    rw [hT.1 c a b]; ring
  · intro k i j
    simp only [symAction, Matrix.of_apply]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun c _ =>
      Finset.sum_congr rfl fun b _ => ?_
    rw [hT.2 c a b]; ring

theorem hasSymRankLe_symAction {K : Type*} [CommSemiring K] {m n r : ℕ}
    (A : Matrix (Fin m) (Fin n) K) {T : Tensor3 K n n n} (h : HasSymRankLe T r) :
    HasSymRankLe (symAction A T) r := by
  rcases h with ⟨L, hL⟩
  refine ⟨fun l i => ∑ a : Fin n, A i a * L l a, fun k i j => ?_⟩
  simp only [symAction, Matrix.of_apply]
  have hrhs : ∀ l : Fin r,
      (∑ a : Fin n, A i a * L l a) * (∑ b : Fin n, A j b * L l b) *
        (∑ c : Fin n, A k c * L l c) =
      ∑ c : Fin n, ∑ a : Fin n, ∑ b : Fin n,
        A i a * A j b * A k c * (L l a * L l b * L l c) := by
    intro l
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun c _ => ?_
    rw [Finset.sum_mul, Finset.sum_mul]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Finset.mul_sum, Finset.sum_mul]
    refine Finset.sum_congr rfl fun b _ => by ring
  simp_rw [hrhs]
  symm
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [hL c a b, Finset.mul_sum]

/-- Symmetric product `symProd3 u v w` corresponding to the cubic polynomial `6 u v w`
    (normalized so `(symProd3 u v w) k i j = u i * v j * w k + ...` over all 6 permutations). -/
def symProd3 {K : Type*} [CommSemiring K] {n : ℕ}
    (u v w : Fin n → K) : Tensor3 K n n n :=
  fun k => Matrix.of fun i j =>
    u i * v j * w k + u i * w j * v k +
    v i * u j * w k + v i * w j * u k +
    w i * u j * v k + w i * v j * u k

theorem isSymmetric_symProd3 {K : Type*} [CommSemiring K] {n : ℕ}
    (u v w : Fin n → K) : IsSymmetric (symProd3 u v w) := by
  constructor <;> intro k i j <;> simp only [symProd3, Matrix.of_apply] <;> ring

/-- Contraction matrix `T(p, ·, ·) = ∑ k, p k • T k` for a direction `p : Fin n → K`. -/
def contractionMat {K : Type*} [CommSemiring K] {n : ℕ}
    (T : Tensor3 K n n n) (p : Fin n → K) : Matrix (Fin n) (Fin n) K :=
  Matrix.of fun i j => ∑ k : Fin n, p k * T k i j

/-- Mode-1 flattening matrix `n × (n × n)` of `T`. -/
def flatMat {K : Type*} {n : ℕ} (T : Tensor3 K n n n) :
    Matrix (Fin n) (Fin n × Fin n) K :=
  Matrix.of fun i jk => T jk.2 i jk.1

/-- Essential dimension (flattening rank) of a cubic tensor over a field `K`. -/
noncomputable def essentialDim {K : Type*} [Field K] {n : ℕ}
    (T : Tensor3 K n n n) : ℕ :=
  Matrix.rank (flatMat T)

/-- Maximal real symmetric (Waring) rank in dimension `n` is at most `r`. -/
def MaxSymRankLe (K : Type*) [CommSemiring K] (n r : ℕ) : Prop :=
  ∀ T : Tensor3 K n n n, IsSymmetric T → HasSymRankLe T r

end RealComon444
