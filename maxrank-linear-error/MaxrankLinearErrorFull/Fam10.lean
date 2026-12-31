module

public import MaxrankLinearErrorFull.Columns

/-!
# The bilinear block family with shared vectors, and its `10 m` cancellation terms

Ordinary points `((i, j), s)` as in `Family.lean`, but the third factors use
`p₀ j` for the labels `0, 1` and `p₂ j` for label `2`, and `q₀ i` for label `0`
and `q₁ i` for the labels `1, 2`. There are no diagonal points (their local
parameters are zero). The sum is the sum of `10 m` cancellation terms.
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
namespace Ten
open TensorRankCore BMAsymptotics

/-- Scalar parameters. -/
inductive P10 (m : ℕ) where
  | lam (j : Fin m)
  | mu (i : Fin m)
  | f (i : Fin m) (s a : Fin 3)
  | f' (i : Fin m) (s a : Fin 3)
  | g (j : Fin m) (s b : Fin 3)
  | g' (j : Fin m) (s b : Fin 3)
  | p0 (j : Fin m) (k : Fin (3 * m))
  | p2 (j : Fin m) (k : Fin (3 * m))
  | q0 (i : Fin m) (k : Fin (3 * m))
  | q1 (i : Fin m) (k : Fin (3 * m))
  deriving DecidableEq, Fintype

variable {m : ℕ} {R : Type*} [CommRing R]

/-- The `p` vector of label `s`. -/
def Pv (θ : P10 m → R) (s : Fin 3) (j : Fin m) (k : Fin (3 * m)) : R :=
  ![θ (.p0 j k), θ (.p0 j k), θ (.p2 j k)] s

/-- The `q` vector of label `s`. -/
def Qv (θ : P10 m → R) (s : Fin 3) (i : Fin m) (k : Fin (3 * m)) : R :=
  ![θ (.q0 i k), θ (.q1 i k), θ (.q1 i k)] s

/-- Local coordinates; diagonal points are zero. -/
def bilin10 (θ : P10 m → R) : LocalParams m R
  | (.inl ((i, j), s), .inl a) => θ (.f i s a) + θ (.lam j) * θ (.f' i s a)
  | (.inl ((i, j), s), .inr (.inl b)) => θ (.g j s b) + θ (.mu i) * θ (.g' j s b)
  | (.inl ((i, j), s), .inr (.inr k)) => Pv θ s j k + Qv θ s i k
  | (.inr _, _) => 0

theorem map_bilin10 {S : Type*} [CommRing S] (φ : R →+* S) (θ : P10 m → R) :
    (fun c => φ (bilin10 θ c)) = bilin10 (fun x => φ (θ x)) := by
  funext ⟨q, c⟩
  rcases q with ⟨⟨i, j⟩, s⟩ | ⟨i, t⟩ <;> rcases c with a | b | k <;>
    simp [bilin10, Pv, Qv] <;> fin_cases s <;> rfl

/-- Labels of the extra columns: direction `a` and cancellation term `e`. -/
abbrev Ex := Fin 3 × (Fin 3 ⊕ Fin 2)

/-- Second factor (in block `j`) of the `p`-side cancellation term `e`. -/
def exB (θ : P10 m → R) (j : Fin m) : Fin 3 ⊕ Fin 2 → Fin 3 → R
  | .inl c => fun b => if b = c then 1 else 0
  | .inr t => fun b => ![θ (.g j 2 b), θ (.g' j 2 b)] t

/-- Third factor of the `p`-side cancellation term `e`. -/
def exC (θ : P10 m → R) (j : Fin m) : Fin 3 ⊕ Fin 2 → Fin (3 * m) → R
  | .inl _ => fun k => θ (.p0 j k)
  | .inr _ => fun k => θ (.p2 j k)

/-- The cell matrix: block Jacobian and the first-factor variations of the
`p`-side cancellation terms of column `j`. -/
def exM (j : Fin m) (θ : P10 m → R) : Matrix (BlockRow m) Ex R :=
  Matrix.of fun r c => if r.2.1 = c.1 then exB θ j c.2 r.2.2 * exC θ j c.2 r.1 else 0

def J10 (i j : Fin m) (θ : P10 m → R) : Matrix (BlockRow m) (BlockCol m ⊕ Ex) R :=
  Matrix.fromCols (blockJac i j (bilin10 θ)) (exM j θ)

theorem J10_map {S : Type*} [CommRing S] (φ : R →+* S) (i j : Fin m) (θ : P10 m → R) :
    (J10 i j θ).map φ = J10 i j (fun x => φ (θ x)) := by
  ext r (c | ⟨a, e⟩)
  · simp only [J10, Matrix.map_apply, Matrix.fromCols_apply_inl]
    rw [← map_bilin10 φ θ]
    rcases c with ⟨q, a | (b | k)⟩ <;>
      simp only [blockJac, localU, localV, localW] <;> split_ifs <;> simp
  · simp only [J10, Matrix.map_apply, Matrix.fromCols_apply_inr, exM, Matrix.of_apply]
    split_ifs
    · rcases e with c | t
      · simp only [exB, exC]; split_ifs <;> simp
      · simp only [exB, exC, map_mul]; fin_cases t <;> rfl
    · simp

/-! ### Cancellation terms -/

/-- `p`-side terms `(j, e)` and `q`-side terms `(i, e)`. -/
abbrev CI (m : ℕ) := (Fin m × (Fin 3 ⊕ Fin 2)) ⊕ (Fin m × (Fin 3 ⊕ Fin 2))

theorem card_CI (m : ℕ) : Fintype.card (CI m) = 10 * m := by
  simp only [CI, Fintype.card_sum, Fintype.card_prod, Fintype.card_fin]; ring

variable (θ : P10 m → R)

def oA (i j : Fin m) (s : Fin 3) (a : Fin 3) : R := θ (.f i s a) + θ (.lam j) * θ (.f' i s a)
def oB (i j : Fin m) (s : Fin 3) (b : Fin 3) : R := θ (.g j s b) + θ (.mu i) * θ (.g' j s b)

def cA : CI m → Fin (3 * m) → R
  | .inl (j, .inl e) => fun x => ∑ i, (oB θ i j 0 e * extendBlock i (oA θ i j 0) x +
      oB θ i j 1 e * extendBlock i (oA θ i j 1) x)
  | .inl (j, .inr t) => fun x => ∑ i, ![1, θ (.mu i)] t * extendBlock i (oA θ i j 2) x
  | .inr (i, .inl e) => extendBlock i (fun a => if a = e then 1 else 0)
  | .inr (i, .inr t) => extendBlock i (fun a => ![θ (.f i 0 a), θ (.f' i 0 a)] t)

def cB : CI m → Fin (3 * m) → R
  | .inl (j, e) => extendBlock j (exB θ j e)
  | .inr (i, .inl e) => fun y => ∑ j, (oA θ i j 1 e * extendBlock j (oB θ i j 1) y +
      oA θ i j 2 e * extendBlock j (oB θ i j 2) y)
  | .inr (i, .inr t) => fun y => ∑ j, ![1, θ (.lam j)] t * extendBlock j (oB θ i j 0) y

def cC : CI m → Fin (3 * m) → R
  | .inl (j, e) => exC θ j e
  | .inr (i, .inl _) => fun k => θ (.q1 i k)
  | .inr (i, .inr _) => fun k => θ (.q0 i k)

/-- Ordinary points. -/
abbrev Ord (m : ℕ) := (Fin m × Fin m) × Fin 3

theorem extendBlock_apply' (i : Fin m) (v : Fin 3 → R) (x : Fin (3 * m)) :
    extendBlock i v x = if ((blockCoordEquiv m).symm x).1 = i then
      v ((blockCoordEquiv m).symm x).2 else 0 := rfl

set_option maxHeartbeats 4000000 in
/-- The residual identity. -/
theorem residual10 (k x y : Fin (3 * m)) :
    (∑ q : Ord m, extendBlock q.1.1 (oA θ q.1.1 q.1.2 q.2) x *
        extendBlock q.1.2 (oB θ q.1.1 q.1.2 q.2) y *
        (Pv θ q.2 q.1.2 k + Qv θ q.2 q.1.1 k)) =
      ∑ c : CI m, cA θ c x * cB θ c y * cC θ c k := by
  obtain ⟨⟨i', a⟩, rfl⟩ := (blockCoordEquiv m).surjective x
  obtain ⟨⟨j', b⟩, rfl⟩ := (blockCoordEquiv m).surjective y
  simp only [Fintype.sum_sum_type, Fintype.sum_prod_type, Fin.sum_univ_two, Fin.sum_univ_three,
    cA, cB, cC, exB, exC, extendBlock_apply, Pv, Qv, Matrix.cons_val, ite_mul, mul_ite,
    zero_mul, mul_zero, one_mul, mul_one, Finset.sum_ite_eq, Finset.sum_ite_eq',
    Finset.mem_univ, ite_true, Finset.sum_add_distrib, Finset.sum_mul, Finset.mul_sum]
  simp only [oA, oB]
  fin_cases a <;> fin_cases b <;> simp <;> ring

/-! ### The regular decomposition of zero and the cell lemma -/

theorem card_ord_CI (m : ℕ) : Fintype.card (Ord m ⊕ CI m) = 3 * m ^ 2 + 10 * m := by
  simp only [Fintype.card_sum, card_CI, Ord, Fintype.card_prod, Fintype.card_fin]; ring

/-- Enumeration of all terms. -/
def e10 (m : ℕ) : Ord m ⊕ CI m ≃ Fin (3 * m ^ 2 + 10 * m) :=
  Fintype.equivFinOfCardEq (card_ord_CI m)

def ordA (q : Ord m) : Fin (3 * m) → R := extendBlock q.1.1 (oA θ q.1.1 q.1.2 q.2)
def ordB (q : Ord m) : Fin (3 * m) → R := extendBlock q.1.2 (oB θ q.1.1 q.1.2 q.2)
def ordC (q : Ord m) : Fin (3 * m) → R := fun k => Pv θ q.2 q.1.2 k + Qv θ q.2 q.1.1 k

/-- The configuration of length `3 m² + 10 m`. -/
def rdz10 : FactorSpace R (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 10 * m) :=
  famOf (e10 m) (Sum.elim (ordA θ) (fun c x => -cA θ c x)) (Sum.elim (ordB θ) (cB θ))
    (Sum.elim (ordC θ) (cC θ))

theorem addMap_rdz10 : addMap (rdz10 θ) = 0 := by
  funext k x y
  rw [rdz10, addMap_famOf, Fintype.sum_sum_type]
  simp only [Sum.elim_inl, Sum.elim_inr, ordA, ordB, ordC, neg_mul, Finset.sum_neg_distrib]
  rw [residual10, add_neg_cancel]; rfl

section Cell
variable {K : Type*} [Field K] (θ : P10 m → K)

abbrev bce (m : ℕ) := blockCoordEquiv m

/-- Assemble cell coefficients into a global variation. -/
def assemble10 (v : Fin m → Fin m → BlockCol m ⊕ Ex → K) :
    FactorSpace K (3 * m) (3 * m) (3 * m) (3 * m ^ 2 + 10 * m) :=
  famOf (e10 m)
    (Sum.elim (fun q x => v ((bce m).symm x).1 q.1.2 (.inl (.inl q, .inl ((bce m).symm x).2)))
      (fun c x => match c with
        | .inl (j', e) => v ((bce m).symm x).1 j' (.inr (((bce m).symm x).2, e))
        | .inr _ => 0))
    (Sum.elim (fun q y => v q.1.1 ((bce m).symm y).1 (.inl (.inl q, .inr (.inl ((bce m).symm y).2))))
      0)
    (Sum.elim (fun q k => v q.1.1 q.1.2 (.inl (.inl q, .inr (.inr k)))) 0)

set_option maxHeartbeats 4000000 in
theorem deriv_assemble10 (v : Fin m → Fin m → BlockCol m ⊕ Ex → K) (i j : Fin m)
    (k : Fin (3 * m)) (a b : Fin 3) :
    addMapDerivLin (rdz10 θ) (assemble10 v) k (bce m (i, a)) (bce m (j, b)) =
      (J10 i j θ).mulVec (v i j) (k, a, b) := by
  classical
  rw [rdz10, assemble10, addMapDerivLin_famOf, Fintype.sum_sum_type]
  simp only [J10, Matrix.mulVec, dotProduct, Fintype.sum_sum_type, Matrix.fromCols_apply_inl,
    Matrix.fromCols_apply_inr]
  congr 1
  · -- ordinary points
    have hdiag : ∀ (d : Fin m × Fin 2) (fc : FactorCoord m),
        blockJac i j (bilin10 θ) (k, a, b) (.inr d, fc) = 0 := by
      intro d fc
      rcases fc with a' | b' | k' <;> simp [blockJac, localU, localV, localW, bilin10]
    conv_rhs => rw [Fintype.sum_prod_type, Fintype.sum_sum_type]
    simp only [hdiag, zero_mul, Finset.sum_const_zero, add_zero]
    refine Finset.sum_congr rfl fun q _ => ?_
    obtain ⟨⟨i', j'⟩, s⟩ := q
    simp only [Sum.elim_inl, ordA, ordB, ordC, extendBlock_apply, Equiv.symm_apply_apply,
      blockJac, pointRow, pointCol, localU, localV, localW, bilin10, Fintype.sum_sum_type,
      oA, oB, bce]
    by_cases hr : i' = i
    · by_cases hc : j' = j
      · subst hr hc; simp [mul_comm, mul_left_comm, mul_assoc, add_assoc]
      · simp [hr, hc, Ne.symm hc, mul_comm, mul_left_comm, mul_assoc]
    · by_cases hc : j' = j
      · simp [hr, Ne.symm hr, hc, mul_comm, mul_left_comm, mul_assoc]
      · simp [hr, Ne.symm hr, hc, Ne.symm hc]
  · -- cancellation terms
    simp only [Sum.elim_inr, Pi.zero_apply, mul_zero, zero_mul, add_zero, exM, Matrix.of_apply,
      Fintype.sum_sum_type, Fintype.sum_prod_type, cB, Equiv.symm_apply_apply, extendBlock_apply, bce,
      ite_mul, mul_ite, zero_mul, mul_zero, Finset.sum_const_zero, add_zero,
      Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    simp only [cC]
    conv_lhs => rw [Finset.sum_eq_single j (fun x _ hx => by simp [Ne.symm hx]) (by simp)]
    conv_rhs => rw [Finset.sum_eq_single a (fun x _ hx => by simp [Ne.symm hx]) (by simp)]
    simp only [↓reduceIte]
    congr 1 <;> exact Finset.sum_congr rfl fun _ _ => by ring

theorem surj_rdz10 (h : ∀ i j, Function.Surjective (J10 i j θ).mulVec) :
    Function.Surjective (addMapDerivLin (rdz10 θ)) := by
  classical
  intro T
  have hv (i j : Fin m) := h i j (fun r : BlockRow m =>
    T r.1 (bce m (i, r.2.1)) (bce m (j, r.2.2)))
  choose v hv using hv
  refine ⟨assemble10 v, ?_⟩
  funext k x y
  obtain ⟨⟨i, a⟩, rfl⟩ := (bce m).surjective x
  obtain ⟨⟨j, b⟩, rfl⟩ := (bce m).surjective y
  rw [deriv_assemble10]
  exact congrFun (hv i j) (k, a, b)

end Cell

end Ten
end MaxrankLinearErrorFull
