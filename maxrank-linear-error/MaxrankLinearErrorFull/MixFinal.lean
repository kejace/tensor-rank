module

public import MaxrankLinearErrorFull.MixMain

/-!
# Theorem 1.2(i): `MaxR(n,n,n) ≤ L(n)` for every `n ≥ 2`

`L(n) = (n² + 10n)/3`, `(n² + 10n + 16)/3`, `(n² + 10n + 6)/3` for
`n ≡ 0, 1, 2 (mod 3)`. The case `n ≡ 0` is `Main10`; the others use the mixed
family. Over ℝ, ℂ, real closed fields and algebraically closed fields of
characteristic `0`.
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
namespace Mix
open TensorRankCore BMAsymptotics MaxrankLinearError

/-- The bound of Theorem 1.2(i). -/
def Lnat (n : ℕ) : ℕ :=
  if n % 3 = 0 then (n ^ 2 + 10 * n) / 3
  else if n % 3 = 2 then (n ^ 2 + 10 * n + 6) / 3
  else (n ^ 2 + 10 * n + 16) / 3

theorem Lnat_le (n : ℕ) : 3 * Lnat n ≤ n ^ 2 + 10 * n + 16 := by
  unfold Lnat
  split_ifs <;> omega

theorem Lnat_le_real (n : ℕ) :
    (Lnat n : ℝ) ≤ (n : ℝ) ^ 2 / 3 + 10 * n / 3 + 16 / 3 := by
  have h : ((3 * Lnat n : ℕ) : ℝ) ≤ ((n ^ 2 + 10 * n + 16 : ℕ) : ℝ) := by
    exact_mod_cast Lnat_le n
  push_cast at h
  linarith

theorem Lnat_three_mul (m : ℕ) : Lnat (3 * m) = 3 * ((3 * m + 2) / 3) ^ 2 + 10 * ((3 * m + 2) / 3) := by
  have h1 : (3 * m + 2) / 3 = m := by omega
  have h2 : (3 * m) % 3 = 0 := by omega
  rw [h1, Lnat, if_pos h2]
  apply Nat.div_eq_of_eq_mul_left (by norm_num)
  ring

theorem Lnat_t1 (m : ℕ) :
    Lnat (3 * m + 2 * 1) = 3 * m ^ 2 + 4 * m * 1 + 2 * 1 ^ 2 + 10 * m + 8 * 1 := by
  have h2 : (3 * m + 2 * 1) % 3 = 2 := by omega
  have h0 : ¬ (3 * m + 2 * 1) % 3 = 0 := by omega
  rw [Lnat, if_neg h0, if_pos h2]
  apply Nat.div_eq_of_eq_mul_left (by norm_num)
  ring

theorem Lnat_t2 (m : ℕ) :
    Lnat (3 * m + 2 * 2) = 3 * m ^ 2 + 4 * m * 2 + 2 * 2 ^ 2 + 10 * m + 8 * 2 := by
  have h2 : ¬ (3 * m + 2 * 2) % 3 = 2 := by omega
  have h0 : ¬ (3 * m + 2 * 2) % 3 = 0 := by omega
  rw [Lnat, if_neg h0, if_neg h2]
  apply Nat.div_eq_of_eq_mul_left (by norm_num)
  ring

theorem formats (n : ℕ) (hn : 2 ≤ n) :
    (∃ m, n = 3 * m) ∨ (∃ m, n = 3 * m + 2 * 1) ∨ (∃ m, n = 3 * m + 2 * 2) := by
  rcases Nat.lt_or_ge (n % 3) 1 with h | h
  · exact Or.inl ⟨n / 3, by omega⟩
  · rcases Nat.lt_or_ge (n % 3) 2 with h' | h'
    · exact Or.inr (Or.inr ⟨(n - 4) / 3, by omega⟩)
    · exact Or.inr (Or.inl ⟨n / 3, by omega⟩)

variable {t : ℕ}

theorem exists_real_rdzM (ht : t = 1 ∨ t = 2) (m : ℕ) :
    ∃ x : FactorSpace ℝ (3 * m + 2 * t) (3 * m + 2 * t) (3 * m + 2 * t)
        (3 * m ^ 2 + 4 * m * t + 2 * t ^ 2 + 10 * m + 8 * t),
      addMap x = 0 ∧ Function.Surjective (addMapDeriv x) := by
  obtain ⟨x, h0, hs⟩ := exists_rdzM (K := ℚ) ht m
  refine ⟨mapFactors (Rat.castHom ℝ) x, ?_, surjective_addMapDerivLin_map_rat_to_real x hs⟩
  rw [addMap_mapFactors, h0]
  funext k i j
  simp [mapTensor]

theorem maxRankLeM_real (ht : t = 1 ∨ t = 2) (m : ℕ) :
    MaxRankLe ℝ (3 * m + 2 * t) (3 * m + 2 * t) (3 * m + 2 * t)
      (3 * m ^ 2 + 4 * m * t + 2 * t ^ 2 + 10 * m + 8 * t) := by
  obtain ⟨x, h0, hs⟩ := exists_real_rdzM ht m
  exact maxRankLe_real_of_regularZeroDecomp x h0 hs

theorem maxRankLeM_complex (ht : t = 1 ∨ t = 2) (m : ℕ) :
    MaxRankLe ℂ (3 * m + 2 * t) (3 * m + 2 * t) (3 * m + 2 * t)
      (3 * m ^ 2 + 4 * m * t + 2 * t ^ 2 + 10 * m + 8 * t) := by
  obtain ⟨x, h0, hs⟩ := exists_real_rdzM ht m
  exact maxRankLe_complex_of_real_regularZeroDecomp x h0 hs

theorem maxRankLeM_realClosed (R : Type*) [Field R] [IsRealClosed R] (ht : t = 1 ∨ t = 2)
    (m : ℕ) : MaxRankLe R (3 * m + 2 * t) (3 * m + 2 * t) (3 * m + 2 * t)
      (3 * m ^ 2 + 4 * m * t + 2 * t ^ 2 + 10 * m + 8 * t) := by
  obtain ⟨x, h0, hs⟩ := exists_real_rdzM ht m
  exact maxRankLe_realClosed_of_regularZeroDecomp R x h0 hs

theorem maxRankLeM_algClosed (K : Type*) [Field K] [IsAlgClosed K] [CharZero K]
    (ht : t = 1 ∨ t = 2) (m : ℕ) :
    MaxRankLe K (3 * m + 2 * t) (3 * m + 2 * t) (3 * m + 2 * t)
      (3 * m ^ 2 + 4 * m * t + 2 * t ^ 2 + 10 * m + 8 * t) := by
  obtain ⟨x, h0, hs⟩ := exists_rdzM (K := K) ht m
  exact BMAlg.maxRankLe_of_rdz_algClosed x h0 hs

/-- **Theorem 1.2(i)** over ℝ: `MaxR(n,n,n) ≤ L(n)` for `n ≥ 2`. -/
theorem mainL_real (n : ℕ) (hn : 2 ≤ n) : MaxRankLe ℝ n n n (Lnat n) := by
  rcases formats n hn with ⟨m, rfl⟩ | ⟨m, rfl⟩ | ⟨m, rfl⟩
  · rw [Lnat_three_mul]; exact Ten.maxRankLe10_real (3 * m)
  · rw [Lnat_t1]; exact maxRankLeM_real (Or.inl rfl) m
  · rw [Lnat_t2]; exact maxRankLeM_real (Or.inr rfl) m

theorem mainL_complex (n : ℕ) (hn : 2 ≤ n) : MaxRankLe ℂ n n n (Lnat n) := by
  rcases formats n hn with ⟨m, rfl⟩ | ⟨m, rfl⟩ | ⟨m, rfl⟩
  · rw [Lnat_three_mul]; exact Ten.maxRankLe10_complex (3 * m)
  · rw [Lnat_t1]; exact maxRankLeM_complex (Or.inl rfl) m
  · rw [Lnat_t2]; exact maxRankLeM_complex (Or.inr rfl) m

theorem mainL_realClosed (R : Type*) [Field R] [IsRealClosed R] (n : ℕ) (hn : 2 ≤ n) :
    MaxRankLe R n n n (Lnat n) := by
  rcases formats n hn with ⟨m, rfl⟩ | ⟨m, rfl⟩ | ⟨m, rfl⟩
  · rw [Lnat_three_mul]; exact Ten.maxRankLe10_realClosed R (3 * m)
  · rw [Lnat_t1]; exact maxRankLeM_realClosed R (Or.inl rfl) m
  · rw [Lnat_t2]; exact maxRankLeM_realClosed R (Or.inr rfl) m

theorem mainL_algClosed (K : Type*) [Field K] [IsAlgClosed K] [CharZero K] (n : ℕ)
    (hn : 2 ≤ n) : MaxRankLe K n n n (Lnat n) := by
  have h2 : (2 : K) ≠ 0 := two_ne_zero
  rcases formats n hn with ⟨m, rfl⟩ | ⟨m, rfl⟩ | ⟨m, rfl⟩
  · rw [Lnat_three_mul]; exact Ten.maxRankLe10_algClosed K h2 (3 * m)
  · rw [Lnat_t1]; exact maxRankLeM_algClosed K (Or.inl rfl) m
  · rw [Lnat_t2]; exact maxRankLeM_algClosed K (Or.inr rfl) m

/-- **Theorem 1.2(i)**, real-number form: `MaxR(n,n,n) ≤ n²/3 + 10n/3 + 16/3`. -/
theorem mainL_real' (n : ℕ) (hn : 2 ≤ n) : ∃ r : ℕ, MaxRankLe ℝ n n n r ∧
    (r : ℝ) ≤ (n : ℝ) ^ 2 / 3 + 10 * n / 3 + 16 / 3 :=
  ⟨_, mainL_real n hn, Lnat_le_real n⟩

end Mix
end MaxrankLinearErrorFull
