module

public import MaxrankRdzAsymptotics.MaxRank889Le37Arithmetic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

set_option maxRecDepth 16384
set_option maxHeartbeats 0

theorem residual_bound_8 : ∀ q : Fin 16, (residual (128 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_9 : ∀ q : Fin 16, (residual (144 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_10 : ∀ q : Fin 16, (residual (160 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel

theorem residual_bound_11 : ∀ q : Fin 16, (residual (176 + q)).natAbs ≤ 13*10^23 := by
  decide +kernel


end MaxrankRdzAsymptotics.Cert889
