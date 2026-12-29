module

public import MaxrankRdzAsymptotics.MaxRank889Le37Arithmetic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

set_option maxRecDepth 16384
set_option maxHeartbeats 0

theorem residual_bound_12 : ∀ q : Fin 16, (residual (192 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_13 : ∀ q : Fin 16, (residual (208 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_14 : ∀ q : Fin 16, (residual (224 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_15 : ∀ q : Fin 16, (residual (240 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel


end MaxrankRdzAsymptotics.Cert889
