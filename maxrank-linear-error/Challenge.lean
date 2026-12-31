module

public import Mathlib.Analysis.Asymptotics.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsRealClosed.Basic
public import Mathlib.LinearAlgebra.Matrix.Notation

/-!
# The maximal rank of an `n × n × n` tensor is `n²/3 + O(n)`

The rank of a tensor `T ∈ K^n ⊗ K^n ⊗ K^n` is the least number of decomposable
tensors `u ⊗ v ⊗ w` with sum `T`, and `MaxR_K(n, n, n)` is the largest rank that
occurs. The results stated here are Theorem 1.1 of the companion manuscript
`paper/maxrank-linear-error.tex`:

* `maxRank_real_isBigO`, `maxRank_complex_isBigO`: over `ℝ` and over `ℂ`,
  `MaxR(n, n, n) = n²/3 + O(n)`.
* `linearError_realClosed`, `linearError_algClosed_charZero`: the explicit form
  `2n/9 ≤ MaxR(n, n, n) - n²/3 ≤ 14n/3 + 8` for every `n`, over every real closed
  field (in particular `ℝ`) and every algebraically closed field of
  characteristic zero (in particular `ℂ`).
* `maxRank_upper_realClosed`, `maxRank_upper_algClosed`: with `m = ⌈n/3⌉`, the
  sharper `MaxR(n, n, n) ≤ 3m² + 10m`, over every real closed field and over every
  algebraically closed field of characteristic different from two.
* `linearError_upper_algClosed`: `MaxR(n, n, n) ≤ n²/3 + 14n/3 + 8` over every
  algebraically closed field of characteristic different from two.
* `maxRank_lower_realClosed`, `maxRank_lower_algClosed_charZero`: the known
  parameter count `n³ ≤ MaxR(n, n, n) · (3n - 2)` for `n ≥ 1`.

The upper bounds are the new content. The lower bound is not claimed in positive
characteristic. The ceiling `⌈n/3⌉` is written `(n + 2) / 3` with division of
natural numbers. For `n = 0` the maximal rank is `0` and every statement that
allows `n = 0` is trivial there.
-/
set_option warn.sorry false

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

/-- The maximal rank is the least upper bound for the rank: `MaxR_K(m, n, p) ≤ r`
if and only if every tensor of format `(m, n, p)` has rank at most `r`. -/
theorem maxRank_le_iff (K : Type*) [Field K] (m n p r : ℕ) :
    maxRank K m n p ≤ r ↔ MaxRankLe K m n p r := by sorry

/-- **Upper bound, real closed fields.** With `m = ⌈n/3⌉`, `MaxR_R(n, n, n) ≤ 3m² + 10m`. -/
theorem maxRank_upper_realClosed (R : Type*) [Field R] [IsRealClosed R] (n : ℕ) :
    maxRank R n n n ≤ 3 * ((n + 2) / 3) ^ 2 + 10 * ((n + 2) / 3) := by sorry

/-- **Upper bound, algebraically closed fields of characteristic different from two.**
With `m = ⌈n/3⌉`, `MaxR_K(n, n, n) ≤ 3m² + 10m`. -/
theorem maxRank_upper_algClosed (K : Type*) [Field K] [IsAlgClosed K]
    (h2 : (2 : K) ≠ 0) (n : ℕ) :
    maxRank K n n n ≤ 3 * ((n + 2) / 3) ^ 2 + 10 * ((n + 2) / 3) := by sorry

/-- **Lower bound, real closed fields** (parameter count): `n³ ≤ MaxR_R(n, n, n) · (3n - 2)`
for `n ≥ 1`, that is, `MaxR_R(n, n, n) ≥ ⌈n³ / (3n - 2)⌉`. -/
theorem maxRank_lower_realClosed (R : Type*) [Field R] [IsRealClosed R] {n : ℕ}
    (hn : 1 ≤ n) : n ^ 3 ≤ maxRank R n n n * (3 * n - 2) := by sorry

/-- **Lower bound, algebraically closed fields of characteristic zero** (parameter count):
`n³ ≤ MaxR_K(n, n, n) · (3n - 2)` for `n ≥ 1`. -/
theorem maxRank_lower_algClosed_charZero (K : Type*) [Field K] [CharZero K]
    [IsAlgClosed K] {n : ℕ} (hn : 1 ≤ n) :
    n ^ 3 ≤ maxRank K n n n * (3 * n - 2) := by sorry

/-- **Linear error term, real closed fields.**
`2n/9 ≤ MaxR_R(n, n, n) - n²/3 ≤ 14n/3 + 8` for every `n`. -/
theorem linearError_realClosed (R : Type*) [Field R] [IsRealClosed R] (n : ℕ) :
    2 * (n : ℝ) / 9 ≤ (maxRank R n n n : ℝ) - (n : ℝ) ^ 2 / 3 ∧
      (maxRank R n n n : ℝ) - (n : ℝ) ^ 2 / 3 ≤ 14 * (n : ℝ) / 3 + 8 := by sorry

/-- **Linear error term, algebraically closed fields of characteristic zero.**
`2n/9 ≤ MaxR_K(n, n, n) - n²/3 ≤ 14n/3 + 8` for every `n`. -/
theorem linearError_algClosed_charZero (K : Type*) [Field K] [CharZero K]
    [IsAlgClosed K] (n : ℕ) :
    2 * (n : ℝ) / 9 ≤ (maxRank K n n n : ℝ) - (n : ℝ) ^ 2 / 3 ∧
      (maxRank K n n n : ℝ) - (n : ℝ) ^ 2 / 3 ≤ 14 * (n : ℝ) / 3 + 8 := by sorry

/-- **Explicit upper bound in characteristic different from two.**
`MaxR_K(n, n, n) ≤ n²/3 + 14n/3 + 8` for every `n`. -/
theorem linearError_upper_algClosed (K : Type*) [Field K] [IsAlgClosed K]
    (h2 : (2 : K) ≠ 0) (n : ℕ) :
    (maxRank K n n n : ℝ) ≤ (n : ℝ) ^ 2 / 3 + 14 * (n : ℝ) / 3 + 8 := by sorry

/-- **Main theorem over `ℝ`.** `MaxR(n, n, n) = n²/3 + O(n)` as `n → ∞`. -/
theorem maxRank_real_isBigO :
    (fun n : ℕ => (maxRank ℝ n n n : ℝ) - (n : ℝ) ^ 2 / 3)
      =O[Filter.atTop] (fun n : ℕ => (n : ℝ)) := by sorry

/-- **Main theorem over `ℂ`.** `MaxR(n, n, n) = n²/3 + O(n)` as `n → ∞`. -/
theorem maxRank_complex_isBigO :
    (fun n : ℕ => (maxRank ℂ n n n : ℝ) - (n : ℝ) ^ 2 / 3)
      =O[Filter.atTop] (fun n : ℕ => (n : ℝ)) := by sorry

end MaxrankLinearErrorChallenge
