module

public import MaxrankRdzAsymptotics.MaxRank101010Le49ResidualBoundsPart0
public import MaxrankRdzAsymptotics.MaxRank101010Le49ResidualBoundsPart1
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem residual_bounds (q : Fin 1000) : (residual q).natAbs ≤ 12*10^23 := by
  by_cases h : q.val < 500
  · simpa only [Nat.zero_add, Fin.val_mk] using residual_bounds_0 ⟨q,h⟩
  · have he : 500 + (q.val - 500) = q.val := by omega
    simpa only [Fin.val_mk, he] using residual_bounds_1 ⟨q.val-500, by omega⟩

end MaxrankRdzAsymptotics.Cert101010
