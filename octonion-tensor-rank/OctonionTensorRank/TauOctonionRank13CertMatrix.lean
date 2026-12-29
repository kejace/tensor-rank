module

public import OctonionTensorRank.TauOctonionRank13Interval
public import TensorRankCore.ForMathlib.KrawczykCert

@[expose] public section

namespace OctonionTensorRank.Rank13Interval

open TensorRankCore.Krawczyk

set_option maxHeartbeats 0

def iabs (a : Iv) : Iv := ⟨0, max (-a.lo) a.hi⟩

theorem iabs_sound {a : Iv} {x : ℝ} (hx : Contains a x) : Contains (iabs a) |x| := by
  simp only [Contains, iabs, Int.cast_zero, Int.cast_max, Int.cast_neg]
  constructor
  · exact mul_nonneg (abs_nonneg _) grid_real_pos.le
  · rw [← abs_of_pos grid_real_pos, ← abs_mul, abs_le]
    constructor
    · have hm : -(a.lo : ℝ) ≤ max (-(a.lo : ℝ)) (a.hi : ℝ) := le_max_left _ _
      linarith [hx.1]
    · exact hx.2.trans (le_max_right _ _)

def isum {n : ℕ} (a : Fin n → Iv) : Iv :=
  (List.finRange n).foldr (fun i acc => iadd (a i) acc) (point 0)

theorem isum_sound {n : ℕ} (a : Fin n → Iv) (x : Fin n → ℝ)
    (hx : ∀ i, Contains (a i) (x i)) : Contains (isum a) (∑ i, x i) := by
  have h (l : List (Fin n)) : Contains
      (l.foldr (fun i acc => iadd (a i) acc) (point 0)) ((l.map x).sum) := by
    induction l with
    | nil => simpa using point_sound 0
    | cons i l ih => exact iadd_sound (hx i) ih
  simpa [isum, ← List.ofFn_eq_map, List.sum_ofFn] using h (List.finRange n)

def imatmul {m n k : ℕ} (a : Matrix (Fin m) (Fin k) Iv)
    (b : Matrix (Fin k) (Fin n) Iv) : Matrix (Fin m) (Fin n) Iv :=
  fun i j => isum (fun k => imul (a i k) (b k j))

theorem imatmul_sound {m n k : ℕ} (a : Matrix (Fin m) (Fin k) Iv)
    (b : Matrix (Fin k) (Fin n) Iv) (A : Matrix (Fin m) (Fin k) ℝ)
    (B : Matrix (Fin k) (Fin n) ℝ)
    (ha : ∀ i j, Contains (a i j) (A i j))
    (hb : ∀ i j, Contains (b i j) (B i j)) :
    ∀ i j, Contains (imatmul a b i j) ((A * B) i j) := by
  intro i j
  exact isum_sound _ _ (fun k => imul_sound (ha i k) (hb k j))

def iresidual {n : ℕ} (a b : Matrix (Fin n) (Fin n) Iv) :
    Matrix (Fin n) (Fin n) Iv :=
  fun i j => isub (point (if i = j then 1 else 0)) (imatmul a b i j)

theorem iresidual_sound {n : ℕ} (a b : Matrix (Fin n) (Fin n) Iv)
    (A B : Matrix (Fin n) (Fin n) ℝ)
    (ha : ∀ i j, Contains (a i j) (A i j))
    (hb : ∀ i j, Contains (b i j) (B i j)) :
    ∀ i j, Contains (iresidual a b i j) ((1 - A * B) i j) := by
  intro i j
  have hp : Contains (point (if i = j then 1 else 0)) ((1 : Matrix (Fin n) (Fin n) ℝ) i j) := by
    simp only [Matrix.one_apply]
    by_cases h : i = j
    · simp only [h, ite_true]
      simpa using point_sound 1
    · simp only [h, ite_false]
      simpa using point_sound 0
  exact isub_sound hp (imatmul_sound a b A B ha hb i j)

/-- Integer row bounds imply the real induced infinity-norm bound. -/
theorem matInfNorm_le_of_intervals {m n : ℕ}
    (a : Matrix (Fin m) (Fin n) Iv) (A : Matrix (Fin m) (Fin n) ℝ)
    (ha : ∀ i j, Contains (a i j) (A i j)) (e : ℝ) (he : 0 ≤ e)
    (hb : ∀ i, ((isum (fun j => iabs (a i j))).hi : ℝ) ≤ e * grid) :
    matInfNorm A ≤ e := by
  apply (matInfNorm_le_iff A he).mpr
  intro i
  exact le_of_upper (isum_sound _ _ (fun j => iabs_sound (ha i j))) (hb i)

end OctonionTensorRank.Rank13Interval
