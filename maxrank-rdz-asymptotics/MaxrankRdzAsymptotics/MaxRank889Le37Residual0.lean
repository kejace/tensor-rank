module

public import MaxrankRdzAsymptotics.MaxRank889Le37Arithmetic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

set_option maxRecDepth 16384
set_option maxHeartbeats 0

theorem residual_bound_0 : ∀ q : Fin 16, (residual (0 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_1 : ∀ q : Fin 16, (residual (16 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_2 : ∀ q : Fin 16, (residual (32 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_3 : ∀ q : Fin 16, (residual (48 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel


end MaxrankRdzAsymptotics.Cert889
