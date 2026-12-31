module

public import MaxrankLinearErrorFull.MixFam

/-!
# The mixed family: regular decomposition of zero, cell lemma, column equations
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
namespace Mix
open TensorRankCore BMAsymptotics

variable {m t : ℕ} {R : Type*} [CommRing R] (θ : PM m t → R)

/-- Enumeration of all terms. -/
def eAll (m t : ℕ) : Ord m t ⊕ (CP m t ⊕ CQ m t) ≃
    Fin (3 * m ^ 2 + 4 * m * t + 2 * t ^ 2 + 10 * m + 8 * t) :=
  Fintype.equivFinOfCardEq (card_terms m t)

/-- The regular decomposition of zero (before genericity). -/
def rdz : FactorSpace R (3 * m + 2 * t) (3 * m + 2 * t) (3 * m + 2 * t)
    (3 * m ^ 2 + 4 * m * t + 2 * t ^ 2 + 10 * m + 8 * t) :=
  famOf (eAll m t)
    (Sum.elim (fun q k => eb (orow q) (qA θ q) ((eO m t).symm k))
      (Sum.elim (fun c k => -cpA θ c ((eO m t).symm k))
        (fun c k => eb (cqB c) (exA θ (cqB c) (cqE c)) ((eO m t).symm k))))
    (Sum.elim (fun q k => eb (ocol q) (qB θ q) ((eO m t).symm k))
      (Sum.elim (fun c k => eb (cpB c) (exB θ (cpB c) (cpE c)) ((eO m t).symm k))
        (fun c k => -cqBv θ c ((eO m t).symm k))))
    (Sum.elim (fun q k => qC θ q ((eO m t).symm k))
      (Sum.elim (fun c k => exC θ (cpB c) (cpE c) ((eO m t).symm k))
        (fun c k => exD θ (cqB c) (cqE c) ((eO m t).symm k))))

theorem addMap_rdz : addMap (rdz θ) = 0 := by
  funext k x y
  rw [rdz, addMap_famOf, Fintype.sum_sum_type, Fintype.sum_sum_type (α₁ := CP m t) (α₂ := CQ m t)]
  simp only [Sum.elim_inl, Sum.elim_inr, neg_mul, mul_neg, Finset.sum_neg_distrib, Pi.zero_apply]
  rw [residual]
  ring_nf
  rfl

section Cell
variable {K : Type*} [Field K] (θ : PM m t → K)

/-- Assemble cell coefficients into a global variation. -/
def assemble (v : Blk m t → Blk m t → Col m t → K) :
    FactorSpace K (3 * m + 2 * t) (3 * m + 2 * t) (3 * m + 2 * t)
      (3 * m ^ 2 + 4 * m * t + 2 * t ^ 2 + 10 * m + 8 * t) :=
  famOf (eAll m t)
    (Sum.elim (fun q xk => v (blk ((eO m t).symm xk)) (ocol q)
        (.inl (q, .inl (loc ((eO m t).symm xk)))))
      (Sum.elim (fun c xk => v (blk ((eO m t).symm xk)) (cpB c)
        (.inr (.inl (.inl (loc ((eO m t).symm xk), cpE c))))) 0))
    (Sum.elim (fun q yk => v (orow q) (blk ((eO m t).symm yk))
        (.inl (q, .inr (.inl (loc ((eO m t).symm yk))))))
      (Sum.elim 0 (fun c yk => v (cqB c) (blk ((eO m t).symm yk))
        (.inr (.inl (.inr (loc ((eO m t).symm yk), cqE c)))))))
    (Sum.elim (fun q k => v (orow q) (ocol q) (.inl (q, .inr (.inr ((eO m t).symm k))))) 0)

theorem loc_ne_two (x : Om m t) (u : Fin t) (h : blk x = .inr u) : loc x ≠ 2 := by
  have := dum_loc x
  rw [h] at this
  simpa [dum] using this

theorem sum_CP (j : Blk m t) (F : Fin 3 ⊕ Fin 2 → K)
    (hF : ∀ u, j = .inr u → F (.inl 2) = 0) :
    (∑ c : CP m t, if cpB c = j then F (cpE c) else 0) = ∑ e, F e := by
  rcases j with j | u
  · simp [Fintype.sum_sum_type, Fintype.sum_prod_type, cpB, cpE]
  · have h2 := hF u rfl
    simp [Fintype.sum_sum_type, Fintype.sum_prod_type, cpB, cpE, Fin.sum_univ_three, h2,
      Finset.sum_add_distrib]

theorem sum_CQ (i : Blk m t) (F : Fin 2 ⊕ Fin 3 → K)
    (hF : ∀ u, i = .inr u → F (.inr 2) = 0) :
    (∑ c : CQ m t, if cqB c = i then F (cqE c) else 0) = ∑ e, F e := by
  rcases i with i | u
  · simp [Fintype.sum_sum_type, Fintype.sum_prod_type, cqB, cqE]
  · have h2 := hF u rfl
    simp [Fintype.sum_sum_type, Fintype.sum_prod_type, cqB, cqE, Fin.sum_univ_three, h2,
      Finset.sum_add_distrib]

set_option maxHeartbeats 4000000 in
theorem deriv_assemble (v : Blk m t → Blk m t → Col m t → K) (k : Fin (3 * m + 2 * t))
    (x y : Om m t) :
    addMapDerivLin (rdz θ) (assemble v) k (eO m t x) (eO m t y) =
      (JM (blk x) (blk y) θ).mulVec (v (blk x) (blk y)) ((eO m t).symm k, loc x, loc y) := by
  classical
  rw [rdz, assemble, addMapDerivLin_famOf, Fintype.sum_sum_type,
    Fintype.sum_sum_type (α₁ := CP m t) (α₂ := CQ m t)]
  simp only [Sum.elim_inl, Sum.elim_inr, Equiv.symm_apply_apply,
    Pi.zero_apply, zero_mul, mul_zero, add_zero, zero_add]
  simp only [JM, Matrix.mulVec, dotProduct]
  rw [Fintype.sum_sum_type (α₁ := Ord m t × (Fin 3 ⊕ (Fin 3 ⊕ Om m t))),
    Fintype.sum_sum_type (α₁ := ExP ⊕ ExQ) (α₂ := Row m t),
    Fintype.sum_sum_type (α₁ := ExP) (α₂ := ExQ)]
  simp only [Matrix.fromCols_apply_inl, Matrix.fromCols_apply_inr]
  have hdum : (∑ c : Row m t, Jdum (R := K) (blk x) (blk y) ((eO m t).symm k, loc x, loc y) c *
      v (blk x) (blk y) (.inr (.inr c))) = 0 := by
    refine Finset.sum_eq_zero fun c _ => ?_
    simp [Jdum, dum_loc]
  rw [hdum, add_zero]
  congr 1
  · -- ordinary points
    rw [Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun q _ => ?_
    rw [Fintype.sum_sum_type (α₁ := Fin 3) (α₂ := Fin 3 ⊕ Om m t),
      Fintype.sum_sum_type (α₁ := Fin 3) (α₂ := Om m t)]
    simp only [Jord, eb_eq]
    by_cases hr : orow q = blk x
    · by_cases hc : ocol q = blk y
      · simp [hr, hc, mul_comm, mul_left_comm, mul_assoc, add_assoc]
      · simp [hr, hc, Ne.symm hc, mul_comm, mul_left_comm, mul_assoc]
    · by_cases hc : ocol q = blk y
      · simp [hr, Ne.symm hr, hc, mul_comm, mul_left_comm, mul_assoc]
      · simp [hr, Ne.symm hr, hc, Ne.symm hc]
  · congr 1
    · -- p-side extras
      rw [Fintype.sum_prod_type, Fintype.sum_eq_single (loc x)
        (fun a ha => Finset.sum_eq_zero fun e _ => by simp [Jex, Ne.symm ha])]
      simp only [Jex, if_true]
      rw [← sum_CP (blk y) (fun e => exB θ (blk y) e (loc y) * exC θ (blk y) e
        ((eO m t).symm k) * v (blk x) (blk y) (.inr (.inl (.inl (loc x, e))))) (by
          intro u hu
          simp only [exB, dl]
          rw [if_neg (loc_ne_two y u hu)]; ring)]
      refine Finset.sum_congr rfl fun c _ => ?_
      rw [eb_eq]
      by_cases hc : blk y = cpB c
      · rw [if_pos hc, if_pos hc.symm, hc]; ring
      · rw [if_neg hc, if_neg (Ne.symm hc)]; ring
    · -- q-side extras
      rw [Fintype.sum_prod_type, Fintype.sum_eq_single (loc y)
        (fun b hb => Finset.sum_eq_zero fun e _ => by simp [Jex, Ne.symm hb])]
      simp only [Jex, if_true]
      rw [← sum_CQ (blk x) (fun e => exA θ (blk x) e (loc x) * exD θ (blk x) e
        ((eO m t).symm k) * v (blk x) (blk y) (.inr (.inl (.inr (loc y, e))))) (by
          intro u hu
          simp only [exA, dl]
          rw [if_neg (loc_ne_two x u hu)]; ring)]
      refine Finset.sum_congr rfl fun c _ => ?_
      rw [eb_eq]
      by_cases hc : blk x = cqB c
      · rw [if_pos hc, if_pos hc.symm, hc]; ring
      · rw [if_neg hc, if_neg (Ne.symm hc)]; ring

theorem surj_rdz (h : ∀ i j, Function.Surjective (JM i j θ).mulVec) :
    Function.Surjective (addMapDerivLin (rdz θ)) := by
  classical
  intro T
  have hv (i j : Blk m t) := h i j (fun r : Row m t =>
    T (eO m t r.1) (eO m t (crd i r.2.1)) (eO m t (crd j r.2.2)))
  choose v hv using hv
  refine ⟨assemble v, ?_⟩
  funext k x y
  obtain ⟨x, rfl⟩ := (eO m t).surjective x
  obtain ⟨y, rfl⟩ := (eO m t).surjective y
  rw [deriv_assemble]
  rw [congrFun (hv (blk x) (blk y)) ((eO m t).symm k, loc x, loc y)]
  simp [crd_blk_loc]

end Cell

/-! ### Column equations -/

section Columns
variable {K : Type*} [Field K]

/-- Contraction of an annihilator with a third factor. -/
def Xc (X : Row m t → K) (W : Om m t → K) (a b : Fin 3) : K :=
  ∑ k, X (k, a, b) * W k

theorem colA_eq (X : Row m t → K) (i j : Blk m t) (θ : PM m t → K) (q : Ord m t) (a : Fin 3) :
    (∑ r, X r * JM i j θ r (.inl (q, .inl a))) =
      if ocol q = j then ∑ b, qB θ q b * Xc X (qC θ q) a b else 0 := by
  classical
  simp only [JM, Matrix.fromCols_apply_inl, Jord, Xc, Fintype.sum_prod_type]
  split_ifs with h
  · have e : ∀ k : Om m t, (∑ a', ∑ b, X (k, a', b) *
        (if ocol q = j ∧ a' = a then qB θ q b * qC θ q k else 0)) =
        ∑ b, X (k, a, b) * (qB θ q b * qC θ q k) := by
      intro k
      rw [Fintype.sum_eq_single a (fun a' ha' => by simp [ha'])]
      simp [h]
    rw [Finset.sum_congr rfl fun k _ => e k, Finset.sum_comm]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => by ring
  · simp [h]

theorem colB_eq (X : Row m t → K) (i j : Blk m t) (θ : PM m t → K) (q : Ord m t) (b : Fin 3) :
    (∑ r, X r * JM i j θ r (.inl (q, .inr (.inl b)))) =
      if orow q = i then ∑ a, qA θ q a * Xc X (qC θ q) a b else 0 := by
  classical
  simp only [JM, Matrix.fromCols_apply_inl, Jord, Xc, Fintype.sum_prod_type]
  split_ifs with h
  · have e : ∀ k : Om m t, (∑ a, ∑ b', X (k, a, b') *
        (if orow q = i ∧ b' = b then qA θ q a * qC θ q k else 0)) =
        ∑ a, X (k, a, b) * (qA θ q a * qC θ q k) := by
      intro k
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [Fintype.sum_eq_single b (fun b' hb' => by simp [hb'])]
      simp [h]
    rw [Finset.sum_congr rfl fun k _ => e k, Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => by ring
  · simp [h]

theorem colC_eq (X : Row m t → K) (i j : Blk m t) (θ : PM m t → K) (q : Ord m t) (k : Om m t) :
    (∑ r, X r * JM i j θ r (.inl (q, .inr (.inr k)))) =
      if orow q = i ∧ ocol q = j then
        ∑ a, ∑ b, X (k, a, b) * (qA θ q a * qB θ q b) else 0 := by
  classical
  simp only [JM, Matrix.fromCols_apply_inl, Jord, Fintype.sum_prod_type]
  split_ifs with h
  · rw [Fintype.sum_eq_single k (fun k' hk' => by simp [hk'])]
    simp [h]
  · refine Finset.sum_eq_zero fun k' _ => ?_
    have hn : ¬(orow q = i ∧ ocol q = j ∧ k' = k) := fun h' => h ⟨h'.1, h'.2.1⟩
    simp [hn]

theorem colP_eq (X : Row m t → K) (i j : Blk m t) (θ : PM m t → K) (a : Fin 3)
    (e : Fin 3 ⊕ Fin 2) :
    (∑ r, X r * JM i j θ r (.inr (.inl (.inl (a, e))))) =
      ∑ b, exB θ j e b * Xc X (exC θ j e) a b := by
  classical
  simp only [JM, Matrix.fromCols_apply_inr, Matrix.fromCols_apply_inl, Jex, Xc,
    Fintype.sum_prod_type, mul_ite, mul_zero]
  have e' : ∀ k : Om m t, (∑ a', ∑ b, if a' = a then
      X (k, a', b) * (exB θ j e b * exC θ j e k) else 0) =
      ∑ b, X (k, a, b) * (exB θ j e b * exC θ j e k) := by
    intro k
    rw [Fintype.sum_eq_single a (fun a' ha => by simp [ha])]
    simp
  rw [Finset.sum_congr rfl fun k _ => e' k, Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun k _ => by ring

theorem colQ_eq (X : Row m t → K) (i j : Blk m t) (θ : PM m t → K) (b : Fin 3)
    (e : Fin 2 ⊕ Fin 3) :
    (∑ r, X r * JM i j θ r (.inr (.inl (.inr (b, e))))) =
      ∑ a, exA θ i e a * Xc X (exD θ i e) a b := by
  classical
  simp only [JM, Matrix.fromCols_apply_inr, Matrix.fromCols_apply_inl, Jex, Xc,
    Fintype.sum_prod_type, mul_ite, mul_zero]
  have e' : ∀ k : Om m t, (∑ a, ∑ b', if b' = b then
      X (k, a, b') * (exA θ i e a * exD θ i e k) else 0) =
      ∑ a, X (k, a, b) * (exA θ i e a * exD θ i e k) := by
    intro k
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Fintype.sum_eq_single b (fun b' hb => by simp [hb])]
    simp
  rw [Finset.sum_congr rfl fun k _ => e' k, Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun k _ => by ring

theorem colD_eq (X : Row m t → K) (i j : Blk m t) (θ : PM m t → K) (c : Row m t) :
    (∑ r, X r * JM i j θ r (.inr (.inr c))) =
      if (dum i c.2.1 || dum j c.2.2) = true then X c else 0 := by
  classical
  simp only [JM, Matrix.fromCols_apply_inr, Jdum]
  rw [Fintype.sum_eq_single c (fun r hr => by simp [hr])]
  split_ifs <;> simp_all

theorem Xc_add (X : Row m t → K) (W W' : Om m t → K) (a b : Fin 3) :
    Xc X (fun k => W k + W' k) a b = Xc X W a b + Xc X W' a b := by
  simp [Xc, mul_add, Finset.sum_add_distrib]

theorem Xc_zero (X : Row m t → K) (a b : Fin 3) : Xc X (fun _ => 0) a b = 0 := by
  simp [Xc]

theorem Xc_ebl (X : Row m t → K) (i : Fin m) (v : Fin 3 → K) (a b : Fin 3) :
    Xc X (eb (.inl i) v) a b = ∑ c, X (.inl (i, c), a, b) * v c := by
  classical
  simp only [Xc, Fintype.sum_sum_type, Fintype.sum_prod_type, eb, mul_ite, mul_zero,
    Finset.sum_const_zero, add_zero]
  rw [Finset.sum_comm]
  simp

theorem Xc_ebr (X : Row m t → K) (u : Fin t) (v : Fin 3 → K) (a b : Fin 3) :
    Xc X (eb (.inr u) v) a b = ∑ c : Fin 2, X (.inr (u, c), a, b) * v c.castSucc := by
  classical
  simp only [Xc, Fintype.sum_sum_type, Fintype.sum_prod_type, eb, mul_ite, mul_zero,
    Finset.sum_const_zero, zero_add]
  rw [Finset.sum_comm]
  simp

end Columns

end Mix
end MaxrankLinearErrorFull
