module

public import MaxrankRdzAsymptotics.MaxRank889Le37Arithmetic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

set_option maxRecDepth 16384
set_option maxHeartbeats 0

theorem residual_bound_16 : ∀ q : Fin 16, (residual (256 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_17 : ∀ q : Fin 16, (residual (272 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_18 : ∀ q : Fin 16, (residual (288 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_19 : ∀ q : Fin 16, (residual (304 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel


end MaxrankRdzAsymptotics.Cert889
