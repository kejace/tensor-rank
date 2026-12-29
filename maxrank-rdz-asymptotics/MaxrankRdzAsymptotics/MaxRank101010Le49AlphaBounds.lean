module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaBoundsPart0
public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaBoundsPart1
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem alpha_bounds (q : Fin 1000) : alphaRow q ≤ 380000000000000000000000000 := by
  by_cases h : q.val < 500
  · simpa only [Nat.zero_add, Fin.val_mk] using alpha_bounds_0 ⟨q,h⟩
  · have he : 500 + (q.val - 500) = q.val := by omega
    simpa only [Fin.val_mk, he] using alpha_bounds_1 ⟨q.val-500, by omega⟩

end MaxrankRdzAsymptotics.Cert101010
