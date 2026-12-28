module

public import Mathlib.Data.Matrix.Mul
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Basic.Complex.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsRealClosed.Basic
import Maxrank444
import Maxrank444.FieldTransfer
import Maxrank444.QuatExactEight
import Maxrank444.RealClosedTransfer
import Maxrank444.Real.MaxRankReal444Theorem
import Maxrank444.Real.MaxRankReal443Theorem
import Maxrank444.Real.RealInvariantPlaneFinal

@[expose] public section

namespace Maxrank444Challenge

/-- A 3-way tensor in `K^m ⊗ K^n ⊗ K^p`, represented as a `p`-tuple of `m × n` frontal slices. -/
abbrev Tensor3 (K : Type*) (m n p : ℕ) := Fin p → Matrix (Fin m) (Fin n) K

/-- `HasRankLe T r` asserts that `T` is a sum of `r` rank-at-most-1 tensors over `K`. -/
def HasRankLe {K : Type*} [CommSemiring K] {m n p : ℕ}
    (T : Tensor3 K m n p) (r : ℕ) : Prop :=
  ∃ (u : Fin r → Fin m → K) (v : Fin r → Fin n → K) (w : Fin r → Fin p → K),
    ∀ (k : Fin p) (i : Fin m) (j : Fin n),
      T k i j = ∑ l : Fin r, u l i * v l j * w l k

/-- Maximal tensor rank over `K` in format `(m, n, p)` is at most `r`. -/
def MaxRankLe (K : Type*) [CommSemiring K] (m n p r : ℕ) : Prop :=
  ∀ T : Tensor3 K m n p, HasRankLe T r

/-- Exact maximal tensor rank over `K` in format `(m, n, p)` equals `r` (for `r ≥ 1`). -/
def ExactMaxRank (K : Type*) [CommSemiring K] (m n p r : ℕ) : Prop :=
  MaxRankLe K m n p r ∧ ∃ T : Tensor3 K m n p, ¬ HasRankLe T (r - 1)

/-- Realification embedding `M₂(ℂ) ↪ M₄(ℝ)`. -/
def realify₂ (X : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![(X 0 0).re, -(X 0 0).im, (X 0 1).re, -(X 0 1).im;
     (X 0 0).im, (X 0 0).re, (X 0 1).im, (X 0 1).re;
     (X 1 0).re, -(X 1 0).im, (X 1 1).re, -(X 1 1).im;
     (X 1 0).im, (X 1 0).re, (X 1 1).im, (X 1 1).re]

theorem exactMaxRank_444_eight : ExactMaxRank ℂ 4 4 4 8 :=
  Maxrank444.exactMaxRank_444_eight

theorem exactMaxRank_real_444_eight : ExactMaxRank ℝ 4 4 4 8 :=
  Maxrank444.Real.maxrank_real_444_eq_eight

theorem exactMaxRank_real_443_seven : ExactMaxRank ℝ 4 4 3 7 :=
  Maxrank444.Real.maxrank_real_443_eq_seven

theorem m2c_universal_real_rank_le_eight : ∀ T : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ, HasRankLe (fun k => realify₂ (T k)) 8 :=
  Maxrank444.Real.m2c_universal_rank_le_eight


/-- Hamilton quaternion multiplication in the real basis `(1,i,j,k)`. -/
def quatMulTensor : Tensor3 ℝ 4 4 4 := fun k =>
  let a : Fin 4 → ℝ := fun i => if i = k then 1 else 0
  !![a 0, -a 1, -a 2, -a 3;
     a 1, a 0, -a 3, a 2;
     a 2, a 3, a 0, -a 1;
     a 3, -a 2, a 1, a 0]

theorem exists_444_not_hasRankLe_seven {K : Type*} [Field K] :
    ∃ T : Tensor3 K 4 4 4, ¬ HasRankLe T 7 :=
  Maxrank444.exists_444_not_hasRankLe_seven

theorem exists_443_exact_rank_seven {K : Type*} [Field K] :
    ∃ T : Tensor3 K 4 4 3, HasRankLe T 7 ∧ ¬ HasRankLe T 6 :=
  Maxrank444.exists_443_exact_rank_seven

theorem maxRankLe_of_complex {K : Type*} [Field K] [CharZero K] [IsAlgClosed K]
    {m n p r : ℕ} : MaxRankLe ℂ m n p r → MaxRankLe K m n p r :=
  Maxrank444.maxRankLe_of_complex

theorem exactMaxRank_444_eight_algClosed {K : Type*} [Field K] [CharZero K]
    [IsAlgClosed K] : ExactMaxRank K 4 4 4 8 :=
  Maxrank444.exactMaxRank_444_eight_algClosed

theorem exactMaxRank_443_seven_algClosed {K : Type*} [Field K] [CharZero K]
    [IsAlgClosed K] : ExactMaxRank K 4 4 3 7 :=
  Maxrank444.exactMaxRank_443_seven_algClosed

theorem quatMulTensor_exact_rank_eight :
    HasRankLe quatMulTensor 8 ∧ ¬ HasRankLe quatMulTensor 7 :=
  Maxrank444.quatMulTensor_exact_rank_eight

/-- Exact maximal rank 4 × 4 × 4 over any real-closed field. -/
theorem exactMaxRank_444_eight_realClosed {R : Type*} [Field R] [IsRealClosed R] :
    ExactMaxRank R 4 4 4 8 :=
  Maxrank444.exactMaxRank_444_eight_realClosed

/-- Exact maximal rank 4 × 4 × 3 over any real-closed field. -/
theorem exactMaxRank_443_seven_realClosed {R : Type*} [Field R] [IsRealClosed R] :
    ExactMaxRank R 4 4 3 7 :=
  Maxrank444.exactMaxRank_443_seven_realClosed

end Maxrank444Challenge
