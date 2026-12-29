module

public import MaxrankRdzAsymptotics.MaxRank101010Le49Data

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

theorem sumNat_congr (n : Nat) (f g : Nat → Nat)
    (h : ∀ j, j < n → f j = g j) : sumNat f n = sumNat g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumNat, sumNat, ih (fun j hj => h j (Nat.lt_succ_of_lt hj)),
      h n (Nat.lt_succ_self n)]

theorem alpha_bound_from_values (q B : Nat) (v : Nat → Nat)
    (h : ∀ b : Fin 50, alphaPart q b = v b) (hv : sumNat v 50 ≤ B) :
    alphaRow q ≤ B := by
  have he := sumNat_congr 50 (alphaPart q) v (fun j hj => h ⟨j,hj⟩)
  change sumNat (alphaPart q) 50 ≤ B
  exact he.symm ▸ hv

end MaxrankRdzAsymptotics.Cert101010
