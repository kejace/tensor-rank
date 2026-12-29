module

public import MaxrankRdzAsymptotics.MaxRank889Le37Arithmetic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

set_option maxRecDepth 16384
set_option maxHeartbeats 0

theorem residual_bound_32 : ∀ q : Fin 16, (residual (512 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_33 : ∀ q : Fin 16, (residual (528 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_34 : ∀ q : Fin 16, (residual (544 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_35 : ∀ q : Fin 16, (residual (560 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel


end MaxrankRdzAsymptotics.Cert889
