module

public import MaxrankLinearErrorFull.MixSpec
public import MaxrankLinearErrorFull.Main10

/-!
# The bound `(n² + 10 n + c)/3` for `n` not divisible by `3`

Every cell of the mixed family is surjective at one of the specializations of
`MixSpec*`; a generic point serves all cells at once. With one block of size `2`
(`n = 3m + 2`) the length is `3m² + 14m + 10 = (n² + 10n + 6)/3`, with two
(`n = 3m + 4`) it is `3m² + 18m + 24 = (n² + 10n + 16)/3`.
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
namespace Mix
open TensorRankCore BMAsymptotics MvPolynomial MaxrankLinearError

variable {m : ℕ} {K : Type*} [Field K] [CharZero K]

/-- Either the complement of `S` can be paired, or that of `S` plus one block. -/
theorem pairing_or (S : Finset (Fin m)) :
    (∃ (r : Fin m → Fin 2) (pt : Fin m → Fin m),
      ∀ κ ∉ S, pt κ ∉ S ∧ pt (pt κ) = κ ∧ r (pt κ) ≠ r κ) ∨
    (∃ ks ∉ S, ∃ (r : Fin m → Fin 2) (pt : Fin m → Fin m),
      ∀ κ ∉ insert ks S, pt κ ∉ insert ks S ∧ pt (pt κ) = κ ∧ r (pt κ) ≠ r κ) := by
  classical
  by_cases he : Even Sᶜ.card
  · exact Or.inl (Ten.exists_pairing S he)
  · obtain ⟨ks, hks⟩ := Ten.exists_out S he
    exact Or.inr ⟨ks, hks, Ten.exists_pairing _ (Ten.card_compl_erase_even S ks hks he)⟩

theorem fin2_rev_ne (u : Fin 2) : u ≠ u.rev := by fin_cases u <;> decide
theorem fin2_or_rev (u w : Fin 2) : w = u ∨ w = u.rev := by fin_cases u <;> fin_cases w <;> decide
theorem fin2_or_of_ne (u v w : Fin 2) (h : u ≠ v) : w = u ∨ w = v := by
  fin_cases u <;> fin_cases v <;> fin_cases w <;> simp_all

/-- Every cell is surjective at some specialization: one block of size `2`. -/
theorem cell_surj_t1 (i0 j0 : Blk m 1) :
    ∃ θ : PM m 1 → K, Function.Surjective (JM i0 j0 θ).mulVec := by
  classical
  have hsm : ∀ u w : Fin 1, w = u := fun u w => Subsingleton.elim _ _
  rcases i0 with i | u <;> rcases j0 with j | v
  · by_cases hd : i = j
    · subst hd
      rcases pairing_or ({i} : Finset (Fin m)) with ⟨r, pt, hp⟩ | ⟨ks, hks, r, pt, hp⟩
      · exact ⟨_, cs_ssd_t1_even i 0 r pt hp (hsm 0)⟩
      · have h1 : i ≠ ks := fun h => hks (by simp [h])
        have hS : ({i, ks} : Finset (Fin m)) = insert ks {i} := by
          ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto
        exact ⟨_, cs_ssd_t1_odd i ks 0 h1 r pt (by rw [hS]; exact hp) (hsm 0)⟩
    · rcases pairing_or ({i, j} : Finset (Fin m)) with ⟨r, pt, hp⟩ | ⟨ks, hks, r, pt, hp⟩
      · exact ⟨_, cs_sso_t1_even i j 0 hd r pt hp (hsm 0)⟩
      · have h1 : i ≠ ks := fun h => hks (by simp [h])
        have h2 : j ≠ ks := fun h => hks (by simp [h])
        have hS : ({i, j, ks} : Finset (Fin m)) = insert ks {i, j} := by
          ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto
        exact ⟨_, cs_sso_t1_odd i j ks 0 hd h1 h2 r pt (by rw [hS]; exact hp) (hsm 0)⟩
  · rcases pairing_or ({i} : Finset (Fin m)) with ⟨r, pt, hp⟩ | ⟨ks, hks, r, pt, hp⟩
    · exact ⟨_, cs_sxo_t1_even i v r pt hp (hsm v)⟩
    · have h1 : i ≠ ks := fun h => hks (by simp [h])
      have hS : ({i, ks} : Finset (Fin m)) = insert ks {i} := by
        ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto
      exact ⟨_, cs_sxo_t1_odd i ks v h1 r pt (by rw [hS]; exact hp) (hsm v)⟩
  · rcases pairing_or ({j} : Finset (Fin m)) with ⟨r, pt, hp⟩ | ⟨ks, hks, r, pt, hp⟩
    · exact ⟨_, cs_xso_t1_even j u r pt hp (hsm u)⟩
    · have h1 : j ≠ ks := fun h => hks (by simp [h])
      have hS : ({j, ks} : Finset (Fin m)) = insert ks {j} := by
        ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto
      exact ⟨_, cs_xso_t1_odd j ks u h1 r pt (by rw [hS]; exact hp) (hsm u)⟩
  · obtain rfl : v = u := hsm u v
    rcases pairing_or (∅ : Finset (Fin m)) with ⟨r, pt, hp⟩ | ⟨ks, hks, r, pt, hp⟩
    · exact ⟨_, cs_xxd_t1_even v r pt hp (hsm v)⟩
    · have hS : ({ks} : Finset (Fin m)) = insert ks ∅ := by simp
      exact ⟨_, cs_xxd_t1_odd ks v r pt (by rw [hS]; exact hp) (hsm v)⟩

/-- Every cell is surjective at some specialization: two blocks of size `2`. -/
theorem cell_surj_t2 (i0 j0 : Blk m 2) :
    ∃ θ : PM m 2 → K, Function.Surjective (JM i0 j0 θ).mulVec := by
  classical
  have h01 : (0 : Fin 2) ≠ 1 := by decide
  have hsm01 : ∀ w : Fin 2, w = 0 ∨ w = 1 := Ten.fin2_cases
  rcases i0 with i | u <;> rcases j0 with j | v
  · by_cases hd : i = j
    · subst hd
      rcases pairing_or ({i} : Finset (Fin m)) with ⟨r, pt, hp⟩ | ⟨ks, hks, r, pt, hp⟩
      · exact ⟨_, cs_ssd_t2_even i 0 1 h01 r pt hp hsm01⟩
      · have h1 : i ≠ ks := fun h => hks (by simp [h])
        have hS : ({i, ks} : Finset (Fin m)) = insert ks {i} := by
          ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto
        exact ⟨_, cs_ssd_t2_odd i ks 0 1 h1 h01 r pt (by rw [hS]; exact hp) hsm01⟩
    · rcases pairing_or ({i, j} : Finset (Fin m)) with ⟨r, pt, hp⟩ | ⟨ks, hks, r, pt, hp⟩
      · exact ⟨_, cs_sso_t2_even i j 0 1 hd h01 r pt hp hsm01⟩
      · have h1 : i ≠ ks := fun h => hks (by simp [h])
        have h2 : j ≠ ks := fun h => hks (by simp [h])
        have hS : ({i, j, ks} : Finset (Fin m)) = insert ks {i, j} := by
          ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto
        exact ⟨_, cs_sso_t2_odd i j ks 0 1 hd h1 h2 h01 r pt (by rw [hS]; exact hp) hsm01⟩
  · rcases pairing_or ({i} : Finset (Fin m)) with ⟨r, pt, hp⟩ | ⟨ks, hks, r, pt, hp⟩
    · exact ⟨_, cs_sxo_t2_even i v v.rev (fin2_rev_ne v) r pt hp (fun w => fin2_or_rev v w)⟩
    · have h1 : i ≠ ks := fun h => hks (by simp [h])
      have hS : ({i, ks} : Finset (Fin m)) = insert ks {i} := by
        ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto
      exact ⟨_, cs_sxo_t2_odd i ks v v.rev h1 (fin2_rev_ne v) r pt (by rw [hS]; exact hp)
        (fun w => fin2_or_rev v w)⟩
  · rcases pairing_or ({j} : Finset (Fin m)) with ⟨r, pt, hp⟩ | ⟨ks, hks, r, pt, hp⟩
    · exact ⟨_, cs_xso_t2_even j u u.rev (fin2_rev_ne u) r pt hp (fun w => fin2_or_rev u w)⟩
    · have h1 : j ≠ ks := fun h => hks (by simp [h])
      have hS : ({j, ks} : Finset (Fin m)) = insert ks {j} := by
        ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto
      exact ⟨_, cs_xso_t2_odd j ks u u.rev h1 (fin2_rev_ne u) r pt (by rw [hS]; exact hp)
        (fun w => fin2_or_rev u w)⟩
  · by_cases hd : u = v
    · subst hd
      rcases pairing_or (∅ : Finset (Fin m)) with ⟨r, pt, hp⟩ | ⟨ks, hks, r, pt, hp⟩
      · exact ⟨_, cs_xxd_t2_even u u.rev (fin2_rev_ne u) r pt hp (fun w => fin2_or_rev u w)⟩
      · have hS : ({ks} : Finset (Fin m)) = insert ks ∅ := by simp
        exact ⟨_, cs_xxd_t2_odd ks u u.rev (fin2_rev_ne u) r pt (by rw [hS]; exact hp)
          (fun w => fin2_or_rev u w)⟩
    · rcases pairing_or (∅ : Finset (Fin m)) with ⟨r, pt, hp⟩ | ⟨ks, hks, r, pt, hp⟩
      · exact ⟨_, cs_xxo_t2_even u v hd r pt hp (fun w => fin2_or_of_ne u v w hd)⟩
      · have hS : ({ks} : Finset (Fin m)) = insert ks ∅ := by simp
        exact ⟨_, cs_xxo_t2_odd ks u v hd r pt (by rw [hS]; exact hp)
          (fun w => fin2_or_of_ne u v w hd)⟩

theorem cell_surj (t : ℕ) (ht : t = 1 ∨ t = 2) (i0 j0 : Blk m t) :
    ∃ θ : PM m t → K, Function.Surjective (JM i0 j0 θ).mulVec := by
  rcases ht with rfl | rfl
  · exact cell_surj_t1 i0 j0
  · exact cell_surj_t2 i0 j0

/-! ### A generic point -/

variable {t : ℕ}

/-- The cell matrix with indeterminate parameters. -/
def JPoly (K : Type*) [Field K] (i j : Blk m t) :
    Matrix (Row m t) (Col m t) (MvPolynomial (PM m t) K) :=
  JM i j (fun b => X b)

theorem eval_JPoly (i j : Blk m t) (z : PM m t → K) :
    (JPoly K i j).map (eval z) = JM i j z := by
  rw [JPoly, JM_map]; simp

variable (ht : t = 1 ∨ t = 2)
include ht

def specM (i j : Blk m t) : PM m t → K := Classical.choose (cell_surj (K := K) t ht i j)

open Classical in
def colsM (i j : Blk m t) : Row m t → Col m t :=
  Classical.choose (exists_nonsingular_column_selection _
    (Classical.choose_spec (cell_surj (K := K) t ht i j)))

open Classical in
theorem colsM_det (i j : Blk m t) :
    ((JM i j (specM (K := K) ht i j)).submatrix id (colsM (K := K) ht i j)).det ≠ 0 :=
  (Classical.choose_spec (exists_nonsingular_column_selection _
    (Classical.choose_spec (cell_surj (K := K) t ht i j)))).2

def minorM (i j : Blk m t) : MvPolynomial (PM m t) K :=
  ((JPoly K i j).submatrix id (colsM (K := K) ht i j)).det

theorem eval_minorM (i j : Blk m t) (z : PM m t → K) :
    eval z (minorM ht i j) = ((JM i j z).submatrix id (colsM (K := K) ht i j)).det := by
  rw [minorM, RingHom.map_det_submatrix, eval_JPoly]

theorem minorM_ne_zero (i j : Blk m t) : minorM (K := K) ht i j ≠ 0 := by
  intro h
  have he := colsM_det (K := K) ht i j
  rw [← eval_minorM, h, map_zero] at he
  exact he rfl

theorem exists_generic_pointM (m : ℕ) :
    ∃ z : PM m t → K, ∀ i j : Blk m t, Function.Surjective (JM i j z).mulVec := by
  classical
  let P : MvPolynomial (PM m t) K := ∏ p : Blk m t × Blk m t, minorM ht p.1 p.2
  have hP : P ≠ 0 := Finset.prod_ne_zero_iff.mpr fun p _ => minorM_ne_zero ht p.1 p.2
  obtain ⟨S, hS⟩ := Infinite.exists_subset_card_eq K (P.totalDegree + 1)
  have : ∃ z : PM m t → K, eval z P ≠ 0 := by
    by_contra! h
    apply hP
    apply eq_zero_of_eval_zero_at_prod_finset P (fun _ => S)
    · intro c
      rw [hS]
      exact Nat.lt_succ_of_le (P.degreeOf_le_totalDegree c)
    · intro z _
      exact h z
  obtain ⟨z, hz⟩ := this
  refine ⟨z, fun i j => ?_⟩
  have h : eval z (minorM ht i j) ≠ 0 := by
    simp only [P, map_prod] at hz
    exact Finset.prod_ne_zero_iff.mp hz (i, j) (Finset.mem_univ _)
  rw [eval_minorM] at h
  exact matrix_surjective_of_minorK _ _ h

/-- A regular decomposition of zero of length `3m² + 4mt + 2t² + 10m + 8t` in
format `n = 3m + 2t`, `t ∈ {1, 2}`, over every field of characteristic `0`. -/
theorem exists_rdzM (m : ℕ) :
    ∃ x : FactorSpace K (3 * m + 2 * t) (3 * m + 2 * t) (3 * m + 2 * t)
        (3 * m ^ 2 + 4 * m * t + 2 * t ^ 2 + 10 * m + 8 * t),
      addMap x = 0 ∧ Function.Surjective (addMapDerivLin x) := by
  obtain ⟨z, hz⟩ := exists_generic_pointM (K := K) ht m
  exact ⟨rdz z, addMap_rdz z, surj_rdz z hz⟩

end Mix
end MaxrankLinearErrorFull
