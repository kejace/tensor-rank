module

public import MaxrankLinearErrorFull.ExplicitBlockSpecialization
public import Mathlib.Tactic.DeriveFintype

/-!
# The bilinear block family and its residual

Ordinary points `((i, j), s)` have first factor `f i s + λ j • f' i s` in
block `i`, second factor `g j s + μ i • g' j s` in block `j`, and third factor
`p s j + q s i`. Two free diagonal points `(i, t)` sit in each diagonal cell.
The sum of the family is a sum of `14 m` decomposable tensors.
-/

@[expose] public section
noncomputable section
namespace MaxrankLinearErrorFull
open TensorRankCore BMAsymptotics

/-- Scalar parameters of the bilinear block family. -/
inductive BIdx (m : ℕ) where
  | lam (j : Fin m)
  | mu (i : Fin m)
  | f (i : Fin m) (s a : Fin 3)
  | f' (i : Fin m) (s a : Fin 3)
  | g (j : Fin m) (s b : Fin 3)
  | g' (j : Fin m) (s b : Fin 3)
  | p (s : Fin 3) (j : Fin m) (k : Fin (3 * m))
  | q (s : Fin 3) (i : Fin m) (k : Fin (3 * m))
  | u (i : Fin m) (t : Fin 2) (a : Fin 3)
  | v (i : Fin m) (t : Fin 2) (b : Fin 3)
  | w (i : Fin m) (t : Fin 2) (k : Fin (3 * m))
  deriving DecidableEq, Fintype

/-- Local point coordinates of the bilinear block family. -/
def bilinLocal {m : ℕ} {R : Type*} [CommRing R] (θ : BIdx m → R) : LocalParams m R
  | (.inl ((i, j), s), .inl a) => θ (.f i s a) + θ (.lam j) * θ (.f' i s a)
  | (.inl ((i, j), s), .inr (.inl b)) => θ (.g j s b) + θ (.mu i) * θ (.g' j s b)
  | (.inl ((i, j), s), .inr (.inr k)) => θ (.p s j k) + θ (.q s i k)
  | (.inr (i, t), .inl a) => θ (.u i t a)
  | (.inr (i, t), .inr (.inl b)) => θ (.v i t b)
  | (.inr (i, t), .inr (.inr k)) => θ (.w i t k)

/-- Ring homomorphisms commute with the family. -/
theorem map_bilinLocal {m : ℕ} {R S : Type*} [CommRing R] [CommRing S]
    (φ : R →+* S) (θ : BIdx m → R) :
    (fun c => φ (bilinLocal θ c)) = bilinLocal (fun x => φ (θ x)) := by
  funext ⟨q, c⟩
  rcases q with ⟨⟨i, j⟩, s⟩ | ⟨i, t⟩ <;> rcases c with a | b | k <;>
    simp [bilinLocal]

/-- A family indexed by a finite type, enumerated by an equivalence. -/
def famOf {ι R : Type*} {n r : ℕ} (e : ι ≃ Fin r)
    (A B C : ι → Fin n → R) : FactorSpace R n n n r :=
  (fun l => A (e.symm l), fun l => B (e.symm l), fun l => C (e.symm l))

theorem addMap_famOf {ι R : Type*} [Fintype ι] [CommSemiring R] {n r : ℕ}
    (e : ι ≃ Fin r) (A B C : ι → Fin n → R) (k i j : Fin n) :
    addMap (famOf e A B C) k i j = ∑ x, A x i * B x j * C x k := by
  change (∑ l : Fin r, A (e.symm l) i * B (e.symm l) j * C (e.symm l) k) = _
  exact e.symm.sum_comp (fun x => A x i * B x j * C x k)

theorem addMapDerivLin_famOf {ι R : Type*} [Fintype ι] [CommSemiring R] {n r : ℕ}
    (e : ι ≃ Fin r) (A B C dA dB dC : ι → Fin n → R) (k i j : Fin n) :
    addMapDerivLin (famOf e A B C) (famOf e dA dB dC) k i j =
      ∑ x, (dA x i * B x j * C x k + A x i * dB x j * C x k +
        A x i * B x j * dC x k) := by
  change (∑ l : Fin r, (dA (e.symm l) i * B (e.symm l) j * C (e.symm l) k +
    A (e.symm l) i * dB (e.symm l) j * C (e.symm l) k +
    A (e.symm l) i * B (e.symm l) j * dC (e.symm l) k)) = _
  exact e.symm.sum_comp (fun x => dA x i * B x j * C x k + A x i * dB x j * C x k +
        A x i * B x j * dC x k)

/-- Every variation of a family indexed by `ι` is of the form `famOf`. -/
theorem eq_famOf {ι R : Type*} {n r : ℕ} (e : ι ≃ Fin r) (d : FactorSpace R n n n r) :
    d = famOf e (fun x => d.1 (e x)) (fun x => d.2.1 (e x)) (fun x => d.2.2 (e x)) := by
  rcases d with ⟨d1, d2, d3⟩
  simp [famOf]

/-- Appending further terms keeps a surjective differential surjective. -/
theorem surjective_append {ι κ R : Type*} [Fintype ι] [Fintype κ] [CommSemiring R]
    {n r r' : ℕ} (e : ι ≃ Fin r) (e' : ι ⊕ κ ≃ Fin r')
    (A B C : ι → Fin n → R) (A' B' C' : κ → Fin n → R)
    (h : Function.Surjective (addMapDerivLin (famOf e A B C))) :
    Function.Surjective (addMapDerivLin
      (famOf e' (Sum.elim A A') (Sum.elim B B') (Sum.elim C C'))) := by
  intro T
  obtain ⟨d, hd⟩ := h T
  rw [eq_famOf e d] at hd
  refine ⟨famOf e' (Sum.elim (fun x => d.1 (e x)) 0) (Sum.elim (fun x => d.2.1 (e x)) 0)
    (Sum.elim (fun x => d.2.2 (e x)) 0), ?_⟩
  funext k i j
  rw [addMapDerivLin_famOf, Fintype.sum_sum_type, ← hd, addMapDerivLin_famOf]
  simp

/-- The regular part, enumerated through the block-point equivalence. -/
theorem embedParams_eq_famOf {m : ℕ} {R : Type*} [Zero R] (p : LocalParams m R) :
    embedParams p = famOf (blockPointEquiv m)
      (fun q => extendBlock (pointRow q) (localU p q))
      (fun q => extendBlock (pointCol q) (localV p q))
      (fun q => localW p q) := rfl

/-! ### The cancellation terms -/

/-- Indices of the `14 m` cancellation terms. -/
abbrev CancelIdx (m : ℕ) :=
  (Fin m × Fin 2) ⊕ (((Fin 3 × Fin m) × Fin 2) ⊕ ((Fin 3 × Fin m) × Fin 2))

theorem card_cancelIdx (m : ℕ) : Fintype.card (CancelIdx m) = 14 * m := by
  simp only [CancelIdx, Fintype.card_sum, Fintype.card_prod, Fintype.card_fin]
  ring

section Cancel
variable {m : ℕ} {R : Type*} [CommRing R] (θ : BIdx m → R)

/-- First factor of the ordinary point `((i, j), s)`, as a global vector. -/
def ordA (i j : Fin m) (s : Fin 3) : Fin (3 * m) → R :=
  extendBlock i (fun a => θ (.f i s a) + θ (.lam j) * θ (.f' i s a))

/-- Second factor of the ordinary point `((i, j), s)`, as a global vector. -/
def ordB (i j : Fin m) (s : Fin 3) : Fin (3 * m) → R :=
  extendBlock j (fun b => θ (.g j s b) + θ (.mu i) * θ (.g' j s b))

def cancelA : CancelIdx m → Fin (3 * m) → R
  | .inl (i, t) => extendBlock i (fun a => θ (.u i t a))
  | .inr (.inl ((s, j), 0)) => fun x => ∑ i, ordA θ i j s x
  | .inr (.inl ((s, j), 1)) => fun x => ∑ i, θ (.mu i) * ordA θ i j s x
  | .inr (.inr ((s, i), 0)) => extendBlock i (fun a => θ (.f i s a))
  | .inr (.inr ((s, i), 1)) => extendBlock i (fun a => θ (.f' i s a))

def cancelB : CancelIdx m → Fin (3 * m) → R
  | .inl (i, t) => extendBlock i (fun b => θ (.v i t b))
  | .inr (.inl ((s, j), 0)) => extendBlock j (fun b => θ (.g j s b))
  | .inr (.inl ((s, j), 1)) => extendBlock j (fun b => θ (.g' j s b))
  | .inr (.inr ((s, i), 0)) => fun y => ∑ j, ordB θ i j s y
  | .inr (.inr ((s, i), 1)) => fun y => ∑ j, θ (.lam j) * ordB θ i j s y

def cancelC : CancelIdx m → Fin (3 * m) → R
  | .inl (i, t) => fun z => θ (.w i t z)
  | .inr (.inl ((s, j), _)) => fun z => θ (.p s j z)
  | .inr (.inr ((s, i), _)) => fun z => θ (.q s i z)

theorem extendBlock_add_mul (i : Fin m) (F G : Fin 3 → R) (c : R) (x : Fin (3 * m)) :
    extendBlock i (fun a => F a + c * G a) x = extendBlock i F x + c * extendBlock i G x := by
  unfold extendBlock; split_ifs <;> simp

theorem localU_eq {R : Type*} (p : LocalParams m R) (q : BlockPoint m) :
    localU p q = fun a => p (q, .inl a) := rfl
theorem localV_eq {R : Type*} (p : LocalParams m R) (q : BlockPoint m) :
    localV p q = fun b => p (q, .inr (.inl b)) := rfl

theorem residual_key (a a' b b' lam mu P Q : Fin m → R) :
    (∑ j, ∑ i, (a j + lam i * a' j) * (b i + mu j * b' i) * (P i + Q j)) =
      (∑ x2, (∑ i, (a i + lam x2 * a' i) * b x2 * P x2 +
          ∑ i, mu i * (a i + lam x2 * a' i) * b' x2 * P x2)) +
      ∑ x2, (∑ i, a x2 * (b i + mu x2 * b' i) * Q x2 +
          ∑ i, a' x2 * (lam i * (b i + mu x2 * b' i)) * Q x2) := by
  have h1 : ∀ j i, (a j + lam i * a' j) * (b i + mu j * b' i) * (P i + Q j) =
      ((a j + lam i * a' j) * b i * P i + mu j * (a j + lam i * a' j) * b' i * P i) +
      (a j * (b i + mu j * b' i) * Q j + a' j * (lam i * (b i + mu j * b' i)) * Q j) := by
    intros; ring
  simp only [h1, Finset.sum_add_distrib]
  congr 1
  congr 1 <;> exact Finset.sum_comm

theorem sum_reorder (F : Fin m → Fin m → Fin 3 → R) :
    (∑ j, ∑ i, ∑ s, F i j s) = ∑ s, ∑ j, ∑ i, F i j s :=
  calc (∑ j, ∑ i, ∑ s, F i j s) = ∑ j, ∑ s, ∑ i, F i j s :=
        Finset.sum_congr rfl (fun _ _ => Finset.sum_comm)
    _ = ∑ s, ∑ j, ∑ i, F i j s := Finset.sum_comm

/-- The residual identity: the regular part and the cancellation terms
have the same sum. -/
theorem residual_identity (k x y : Fin (3 * m)) :
    (∑ q : BlockPoint m, extendBlock (pointRow q) (localU (bilinLocal θ) q) x *
        extendBlock (pointCol q) (localV (bilinLocal θ) q) y * localW (bilinLocal θ) q k) =
      ∑ c : CancelIdx m, cancelA θ c x * cancelB θ c y * cancelC θ c k := by
  simp only [Fintype.sum_sum_type, Fintype.sum_prod_type, Fin.sum_univ_two]
  simp only [pointRow, pointCol, localU_eq, localV_eq, localW, bilinLocal, cancelA, cancelB,
    cancelC]
  rw [add_comm (∑ x_1 : Fin m, _ ) (∑ x_1 : Fin m, _ )]
  congr 1
  simp only [extendBlock_add_mul, ordA, ordB, Finset.sum_mul, Finset.mul_sum]
  rw [sum_reorder]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun s _ => ?_
  exact residual_key (fun i => extendBlock i (fun a => θ (BIdx.f i s a)) x)
    (fun i => extendBlock i (fun a => θ (BIdx.f' i s a)) x)
    (fun i => extendBlock i (fun a => θ (BIdx.g i s a)) y)
    (fun i => extendBlock i (fun a => θ (BIdx.g' i s a)) y)
    (fun i => θ (BIdx.lam i)) (fun i => θ (BIdx.mu i))
    (fun i => θ (BIdx.p s i k)) (fun i => θ (BIdx.q s i k))

end Cancel
end MaxrankLinearErrorFull
