module

public import MaxrankLinearErrorFull.Family

/-!
# Column equations of a cell Jacobian

For an annihilator `X` of the block Jacobian of cell `(i0, j0)`, each column
gives one scalar equation. We record these equations for the bilinear family
in terms of the contraction `Xc X W a b = ∑ k, X (k, a, b) * W k`.
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
open TensorRankCore BMAsymptotics

variable {m : ℕ} {K : Type*} [Field K]

/-- Contraction of an annihilator with a third factor. -/
def Xc (X : BlockRow m → K) (W : Fin (3 * m) → K) (a b : Fin 3) : K :=
  ∑ k, X (k, a, b) * W k

theorem colA_eq (X : BlockRow m → K) (i j : Fin m) (p : LocalParams m K)
    (q : BlockPoint m) (a : Fin 3) :
    (∑ r, X r * blockJac i j p r (q, .inl a)) =
      if pointCol q = j then ∑ b, localV p q b * Xc X (localW p q) a b else 0 := by
  classical
  simp only [blockJac, Xc, Fintype.sum_prod_type]
  split_ifs with h
  · have e : ∀ k : Fin (3 * m), (∑ a', ∑ b, X (k, a', b) *
        (if pointCol q = j ∧ a' = a then localV p q b * localW p q k else 0)) =
        ∑ b, X (k, a, b) * (localV p q b * localW p q k) := by
      intro k
      rw [Fintype.sum_eq_single a (fun a' ha' => by simp [ha'])]
      simp [h]
    rw [Finset.sum_congr rfl fun k _ => e k, Finset.sum_comm]
    refine Finset.sum_congr rfl fun b _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => by ring
  · simp [h]

theorem colB_eq (X : BlockRow m → K) (i j : Fin m) (p : LocalParams m K)
    (q : BlockPoint m) (b : Fin 3) :
    (∑ r, X r * blockJac i j p r (q, .inr (.inl b))) =
      if pointRow q = i then ∑ a, localU p q a * Xc X (localW p q) a b else 0 := by
  classical
  simp only [blockJac, Xc, Fintype.sum_prod_type]
  split_ifs with h
  · have e : ∀ k : Fin (3 * m), (∑ a, ∑ b', X (k, a, b') *
        (if pointRow q = i ∧ b' = b then localU p q a * localW p q k else 0)) =
        ∑ a, X (k, a, b) * (localU p q a * localW p q k) := by
      intro k
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [Fintype.sum_eq_single b (fun b' hb' => by simp [hb'])]
      simp [h]
    rw [Finset.sum_congr rfl fun k _ => e k, Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => by ring
  · simp [h]

theorem colC_eq (X : BlockRow m → K) (i j : Fin m) (p : LocalParams m K)
    (q : BlockPoint m) (k : Fin (3 * m)) :
    (∑ r, X r * blockJac i j p r (q, .inr (.inr k))) =
      if pointRow q = i ∧ pointCol q = j then
        ∑ a, ∑ b, X (k, a, b) * (localU p q a * localV p q b) else 0 := by
  classical
  simp only [blockJac, Fintype.sum_prod_type]
  split_ifs with h
  · rw [Fintype.sum_eq_single k (fun k' hk' => by simp [hk'])]
    simp [h]
  · refine Finset.sum_eq_zero fun k' _ => ?_
    have hn : ¬(pointRow q = i ∧ pointCol q = j ∧ k' = k) := fun h' => h ⟨h'.1, h'.2.1⟩
    simp [hn]

theorem Xc_add (X : BlockRow m → K) (W W' : Fin (3 * m) → K) (a b : Fin 3) :
    Xc X (fun k => W k + W' k) a b = Xc X W a b + Xc X W' a b := by
  simp [Xc, mul_add, Finset.sum_add_distrib]

theorem Xc_zero (X : BlockRow m → K) (a b : Fin 3) :
    Xc X (fun _ => 0) a b = 0 := by
  simp [Xc]

theorem Xc_extendBlock (X : BlockRow m → K) (i : Fin m) (v : Fin 3 → K) (a b : Fin 3) :
    Xc X (extendBlock i v) a b = ∑ c, X (blockCoordEquiv m (i, c), a, b) * v c := by
  classical
  unfold Xc
  rw [← (blockCoordEquiv m).sum_comp, Fintype.sum_prod_type]
  simp only [extendBlock_apply, mul_ite, mul_zero]
  rw [Finset.sum_comm]
  simp

theorem localW_bilin_ord (θ : BIdx m → K) (i j : Fin m) (s : Fin 3) :
    localW (bilinLocal θ) (Sum.inl ((i, j), s)) = fun k => θ (.p s j k) + θ (.q s i k) := rfl

theorem localW_bilin_diag (θ : BIdx m → K) (i : Fin m) (t : Fin 2) :
    localW (bilinLocal θ) (Sum.inr (i, t)) = fun k => θ (.w i t k) := rfl

end MaxrankLinearErrorFull
