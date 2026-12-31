module

public import Mathlib.Analysis.Asymptotics.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsRealClosed.Basic
public import Mathlib.LinearAlgebra.Matrix.Notation
import TensorRankCore.Tensor3.Basic
import MaxrankLinearErrorFull.Main10
import Mathlib.Tactic

/-!
# Proofs of the statements in `Challenge.lean`

The definitions repeat those of `Challenge.lean`. They unfold to the ones of
`TensorRankCore`, so the theorems of the library apply directly.
-/
@[expose] public section

namespace MaxrankLinearErrorChallenge

/-- A tensor in `K^m ⊗ K^n ⊗ K^p`, written as the `p`-tuple of its `m × n` slices:
the coordinate at `(i, j, k)` is `T k i j`. -/
abbrev Tensor3 (K : Type*) (m n p : ℕ) := Fin p → Matrix (Fin m) (Fin n) K

/-- `T` has tensor rank at most `r`: it is a sum of `r` tensors `u ⊗ v ⊗ w`.
Zero factors are allowed, so this is "at most `r`", not "exactly `r`". -/
def HasRankLe {K : Type*} [CommSemiring K] {m n p : ℕ}
    (T : Tensor3 K m n p) (r : ℕ) : Prop :=
  ∃ (u : Fin r → Fin m → K) (v : Fin r → Fin n → K) (w : Fin r → Fin p → K),
    ∀ (k : Fin p) (i : Fin m) (j : Fin n),
      T k i j = ∑ l : Fin r, u l i * v l j * w l k

/-- Every tensor of format `(m, n, p)` over `K` has rank at most `r`. -/
def MaxRankLe (K : Type*) [CommSemiring K] (m n p r : ℕ) : Prop :=
  ∀ T : Tensor3 K m n p, HasRankLe T r

/-- The maximal rank `MaxR_K(m, n, p)`: the least `r` such that every tensor of
format `(m, n, p)` over `K` has rank at most `r`. The set is never empty, so the
infimum is attained; `maxRank_le_iff` states exactly this. -/
noncomputable def maxRank (K : Type*) [CommSemiring K] (m n p : ℕ) : ℕ :=
  sInf {r : ℕ | MaxRankLe K m n p r}

/-! ### Auxiliary lemmas -/

theorem maxRankLe_mono {K : Type*} [Field K] {m n p r s : ℕ} (h : r ≤ s)
    (hr : MaxRankLe K m n p r) : MaxRankLe K m n p s :=
  fun T => TensorRankCore.hasRankLe_mono (hr T) h

/-- The coordinate expansion: every tensor of format `(m, n, p)` has rank at most `mnp`. -/
theorem maxRankLe_mul (K : Type*) [Field K] (m n p : ℕ) :
    MaxRankLe K m n p (Fintype.card (Fin m × Fin n × Fin p)) := by
  intro T
  let e := (Fintype.equivFin (Fin m × Fin n × Fin p)).symm
  refine ⟨fun l i => if (e l).1 = i then 1 else 0,
    fun l j => if (e l).2.1 = j then 1 else 0,
    fun l k => if (e l).2.2 = k then T k (e l).1 (e l).2.1 else 0, fun k i j => ?_⟩
  rw [e.sum_comp (fun q : Fin m × Fin n × Fin p =>
    (if q.1 = i then (1 : K) else 0) * (if q.2.1 = j then 1 else 0) *
      (if q.2.2 = k then T k q.1 q.2.1 else 0))]
  simp [Fintype.sum_prod_type]

theorem maxRankLe_maxRank (K : Type*) [Field K] (m n p : ℕ) :
    MaxRankLe K m n p (maxRank K m n p) :=
  Nat.sInf_mem (s := {r : ℕ | MaxRankLe K m n p r}) ⟨_, maxRankLe_mul K m n p⟩

theorem gap_lower {n r : ℕ} (h : 1 ≤ n → n ^ 3 ≤ r * (3 * n - 2)) :
    2 * (n : ℝ) / 9 ≤ (r : ℝ) - (n : ℝ) ^ 2 / 3 := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp
  have h1 : (n : ℝ) ^ 3 ≤ r * (3 * n - 2) := by
    have h0 : ((n ^ 3 : ℕ) : ℝ) ≤ ((r * (3 * n - 2) : ℕ) : ℝ) := by exact_mod_cast h hn
    rw [Nat.cast_mul, Nat.cast_sub (by omega)] at h0
    push_cast at h0
    exact h0
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hp : (0 : ℝ) < 3 * n - 2 := by linarith
  by_contra hc
  rw [not_le] at hc
  have h2 : (r : ℝ) * (3 * n - 2) < ((n : ℝ) ^ 2 / 3 + 2 * n / 9) * (3 * n - 2) :=
    mul_lt_mul_of_pos_right (by linarith) hp
  nlinarith

theorem gap_upper {n r : ℕ} (h : r ≤ 3 * ((n + 2) / 3) ^ 2 + 10 * ((n + 2) / 3)) :
    (r : ℝ) - (n : ℝ) ^ 2 / 3 ≤ 14 * (n : ℝ) / 3 + 8 := by
  have h1 : (r : ℝ) ≤ ((3 * ((n + 2) / 3) ^ 2 + 10 * ((n + 2) / 3) : ℕ) : ℝ) := by
    exact_mod_cast h
  have h2 := MaxrankLinearErrorFull.Ten.bound10_le_real n
  linarith

theorem isBigO_of_gap {f : ℕ → ℝ}
    (h : ∀ n : ℕ, 2 * (n : ℝ) / 9 ≤ f n ∧ f n ≤ 14 * (n : ℝ) / 3 + 8) :
    f =O[Filter.atTop] (fun n : ℕ => (n : ℝ)) := by
  refine Asymptotics.IsBigO.of_bound 13 ?_
  filter_upwards [Filter.eventually_ge_atTop 1] with n hn
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  obtain ⟨h1, h2⟩ := h n
  rw [Real.norm_of_nonneg (by linarith), Real.norm_of_nonneg (by linarith)]
  linarith

/-- The maximal rank is the least upper bound for the rank: `MaxR_K(m, n, p) ≤ r`
if and only if every tensor of format `(m, n, p)` has rank at most `r`. -/
theorem maxRank_le_iff (K : Type*) [Field K] (m n p r : ℕ) :
    maxRank K m n p ≤ r ↔ MaxRankLe K m n p r :=
  ⟨fun h => maxRankLe_mono h (maxRankLe_maxRank K m n p), fun h => Nat.sInf_le h⟩

/-- **Upper bound, real closed fields.** With `m = ⌈n/3⌉`, `MaxR_R(n, n, n) ≤ 3m² + 10m`. -/
theorem maxRank_upper_realClosed (R : Type*) [Field R] [IsRealClosed R] (n : ℕ) :
    maxRank R n n n ≤ 3 * ((n + 2) / 3) ^ 2 + 10 * ((n + 2) / 3) :=
  (maxRank_le_iff R n n n _).mpr (MaxrankLinearErrorFull.Ten.maxRankLe10_realClosed R n)

/-- **Upper bound, algebraically closed fields of characteristic different from two.**
With `m = ⌈n/3⌉`, `MaxR_K(n, n, n) ≤ 3m² + 10m`. -/
theorem maxRank_upper_algClosed (K : Type*) [Field K] [IsAlgClosed K]
    (h2 : (2 : K) ≠ 0) (n : ℕ) :
    maxRank K n n n ≤ 3 * ((n + 2) / 3) ^ 2 + 10 * ((n + 2) / 3) :=
  (maxRank_le_iff K n n n _).mpr (MaxrankLinearErrorFull.Ten.maxRankLe10_algClosed K h2 n)

/-- **Lower bound, real closed fields** (parameter count): `n³ ≤ MaxR_R(n, n, n) · (3n - 2)`
for `n ≥ 1`, that is, `MaxR_R(n, n, n) ≥ ⌈n³ / (3n - 2)⌉`. -/
theorem maxRank_lower_realClosed (R : Type*) [Field R] [IsRealClosed R] {n : ℕ}
    (hn : 1 ≤ n) : n ^ 3 ≤ maxRank R n n n * (3 * n - 2) :=
  MaxrankLinearErrorFull.lower_realClosed R hn (maxRankLe_maxRank R n n n)

/-- **Lower bound, algebraically closed fields of characteristic zero** (parameter count):
`n³ ≤ MaxR_K(n, n, n) · (3n - 2)` for `n ≥ 1`. -/
theorem maxRank_lower_algClosed_charZero (K : Type*) [Field K] [CharZero K]
    [IsAlgClosed K] {n : ℕ} (hn : 1 ≤ n) :
    n ^ 3 ≤ maxRank K n n n * (3 * n - 2) :=
  MaxrankLinearErrorFull.lower_algClosed_charZero K hn (maxRankLe_maxRank K n n n)

/-- **Linear error term, real closed fields.**
`2n/9 ≤ MaxR_R(n, n, n) - n²/3 ≤ 14n/3 + 8` for every `n`. -/
theorem linearError_realClosed (R : Type*) [Field R] [IsRealClosed R] (n : ℕ) :
    2 * (n : ℝ) / 9 ≤ (maxRank R n n n : ℝ) - (n : ℝ) ^ 2 / 3 ∧
      (maxRank R n n n : ℝ) - (n : ℝ) ^ 2 / 3 ≤ 14 * (n : ℝ) / 3 + 8 :=
  ⟨gap_lower fun hn => maxRank_lower_realClosed R hn,
    gap_upper (maxRank_upper_realClosed R n)⟩

/-- **Linear error term, algebraically closed fields of characteristic zero.**
`2n/9 ≤ MaxR_K(n, n, n) - n²/3 ≤ 14n/3 + 8` for every `n`. -/
theorem linearError_algClosed_charZero (K : Type*) [Field K] [CharZero K]
    [IsAlgClosed K] (n : ℕ) :
    2 * (n : ℝ) / 9 ≤ (maxRank K n n n : ℝ) - (n : ℝ) ^ 2 / 3 ∧
      (maxRank K n n n : ℝ) - (n : ℝ) ^ 2 / 3 ≤ 14 * (n : ℝ) / 3 + 8 :=
  ⟨gap_lower fun hn => maxRank_lower_algClosed_charZero K hn,
    gap_upper (maxRank_upper_algClosed K two_ne_zero n)⟩

/-- **Explicit upper bound in characteristic different from two.**
`MaxR_K(n, n, n) ≤ n²/3 + 14n/3 + 8` for every `n`. -/
theorem linearError_upper_algClosed (K : Type*) [Field K] [IsAlgClosed K]
    (h2 : (2 : K) ≠ 0) (n : ℕ) :
    (maxRank K n n n : ℝ) ≤ (n : ℝ) ^ 2 / 3 + 14 * (n : ℝ) / 3 + 8 := by
  have h := gap_upper (maxRank_upper_algClosed K h2 n)
  linarith

/-- **Main theorem over `ℝ`.** `MaxR(n, n, n) = n²/3 + O(n)` as `n → ∞`. -/
theorem maxRank_real_isBigO :
    (fun n : ℕ => (maxRank ℝ n n n : ℝ) - (n : ℝ) ^ 2 / 3)
      =O[Filter.atTop] (fun n : ℕ => (n : ℝ)) :=
  isBigO_of_gap (linearError_realClosed ℝ)

/-- **Main theorem over `ℂ`.** `MaxR(n, n, n) = n²/3 + O(n)` as `n → ∞`. -/
theorem maxRank_complex_isBigO :
    (fun n : ℕ => (maxRank ℂ n n n : ℝ) - (n : ℝ) ^ 2 / 3)
      =O[Filter.atTop] (fun n : ℕ => (n : ℝ)) :=
  isBigO_of_gap (linearError_algClosed_charZero ℂ)

end MaxrankLinearErrorChallenge
