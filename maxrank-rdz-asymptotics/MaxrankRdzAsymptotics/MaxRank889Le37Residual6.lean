module

public import MaxrankRdzAsymptotics.MaxRank889Le37Arithmetic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

set_option maxRecDepth 16384
set_option maxHeartbeats 0

theorem residual_bound_24 : ∀ q : Fin 16, (residual (384 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_25 : ∀ q : Fin 16, (residual (400 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_26 : ∀ q : Fin 16, (residual (416 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_27 : ∀ q : Fin 16, (residual (432 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel


end MaxrankRdzAsymptotics.Cert889
