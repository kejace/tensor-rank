module

public import MaxrankRdzAsymptotics.MaxRank889Le37Arithmetic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

set_option maxRecDepth 16384
set_option maxHeartbeats 0

theorem residual_bound_4 : ∀ q : Fin 16, (residual (64 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_5 : ∀ q : Fin 16, (residual (80 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_6 : ∀ q : Fin 16, (residual (96 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_7 : ∀ q : Fin 16, (residual (112 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel


end MaxrankRdzAsymptotics.Cert889
