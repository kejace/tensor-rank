module

public import MaxrankRdzAsymptotics.MaxRank101010Le49CoeffBoundsPart0
public import MaxrankRdzAsymptotics.MaxRank101010Le49CoeffBoundsPart1
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem coeff_eq_code (q : Fin 1000) (s : Nat) : coeff q s = (coefCode q s : Int) - 1208925819614629174706176 := by
  by_cases h : q.val < 500
  · simpa only [Nat.zero_add, Fin.val_mk] using coeff_eq_code_0 ⟨q,h⟩ s
  · have he : 500 + (q.val - 500) = q.val := by omega
    simpa only [Fin.val_mk, he] using coeff_eq_code_1 ⟨q.val-500, by omega⟩ s

theorem coef_correct (q : Fin 1000) (s : Fin 147) : coeff q s = coefSpec q s := by
  by_cases h : q.val < 500
  · simpa only [Nat.zero_add, Fin.val_mk] using coef_correct_0 ⟨q,h⟩ s
  · have he : 500 + (q.val - 500) = q.val := by omega
    simpa only [Fin.val_mk, he] using coef_correct_1 ⟨q.val-500, by omega⟩ s


end MaxrankRdzAsymptotics.Cert101010
