module

public import MaxrankRdzAsymptotics.MaxRank889Le37Arithmetic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

set_option maxRecDepth 16384
set_option maxHeartbeats 0

theorem residual_bound_20 : ∀ q : Fin 16, (residual (320 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_21 : ∀ q : Fin 16, (residual (336 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_22 : ∀ q : Fin 16, (residual (352 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_23 : ∀ q : Fin 16, (residual (368 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel


end MaxrankRdzAsymptotics.Cert889
