module

public import TensorRankCore.Tensor3.Basic

/-!
# Format monotonicity for maximal tensor rank

If `MaxRankLe K N N N r` and `n ≤ N`, then `MaxRankLe K n n n r`, proved by
restricting a rank decomposition in the larger cube to the smaller cube.
-/

@[expose] public section

noncomputable section

namespace MaxrankLinearError

open TensorRankCore

/-- Restricting a rank bound to a smaller cube format. -/
theorem maxRankLe_format_le {K : Type*} [CommSemiring K] {n N r : ℕ}
    (hle : n ≤ N) (hN : MaxRankLe K N N N r) : MaxRankLe K n n n r := by
  intro T
  let ι : Fin n → Fin N := fun i => ⟨i.val, Nat.lt_of_lt_of_le i.isLt hle⟩
  -- Pad T into the larger cube
  let T' : Tensor3 K N N N := fun k i j =>
    if h : i.val < n ∧ j.val < n ∧ k.val < n then
      T ⟨k.val, h.2.2⟩ ⟨i.val, h.1⟩ ⟨j.val, h.2.1⟩
    else 0
  obtain ⟨u, v, w, hT'⟩ := hN T'
  -- Restrict the decomposition to Fin n
  refine ⟨fun l i => u l (ι i), fun l j => v l (ι j), fun l k => w l (ι k), ?_⟩
  intro k i j
  have heq : T' (ι k) (ι i) (ι j) = T k i j := by
    simp only [T', ι]
    have : ↑i < n ∧ ↑j < n ∧ ↑k < n := ⟨i.isLt, j.isLt, k.isLt⟩
    simp [this]
  rw [← heq]
  exact hT' (ι k) (ι i) (ι j)

/-- For the special case where n ≤ N and N = 3 * m with n ≤ 3 * m. -/
theorem maxRankLe_format_le_trilinear {K : Type*} [CommSemiring K] {n m r : ℕ}
    (hn : n ≤ 3 * m) (hm : MaxRankLe K (3 * m) (3 * m) (3 * m) r) :
    MaxRankLe K n n n r :=
  maxRankLe_format_le hn hm

/-- Ceil of n/3 is an upper bound: 3 * ⌈n/3⌉ ≥ n. -/
theorem three_mul_ceil_div_three_ge (n : ℕ) : n ≤ 3 * ((n + 2) / 3) := by omega

end MaxrankLinearError
