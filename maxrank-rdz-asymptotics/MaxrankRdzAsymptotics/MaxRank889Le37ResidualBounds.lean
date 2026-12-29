module

public import MaxrankRdzAsymptotics.MaxRank889Le37Residual0
public import MaxrankRdzAsymptotics.MaxRank889Le37Residual1
public import MaxrankRdzAsymptotics.MaxRank889Le37Residual2
public import MaxrankRdzAsymptotics.MaxRank889Le37Residual3
public import MaxrankRdzAsymptotics.MaxRank889Le37Residual4
public import MaxrankRdzAsymptotics.MaxRank889Le37Residual5
public import MaxrankRdzAsymptotics.MaxRank889Le37Residual6
public import MaxrankRdzAsymptotics.MaxRank889Le37Residual7
public import MaxrankRdzAsymptotics.MaxRank889Le37Residual8
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

theorem residual_bounds (q : Fin 576) : (residual q).natAbs ≤ 13*10^23 := by
  have h : ∀ (b : Fin 36) (j : Fin 16), (residual (16*b.val+j.val)).natAbs ≤ 13*10^23 := by
    intro b
    fin_cases b
    · exact residual_bound_0
    · exact residual_bound_1
    · exact residual_bound_2
    · exact residual_bound_3
    · exact residual_bound_4
    · exact residual_bound_5
    · exact residual_bound_6
    · exact residual_bound_7
    · exact residual_bound_8
    · exact residual_bound_9
    · exact residual_bound_10
    · exact residual_bound_11
    · exact residual_bound_12
    · exact residual_bound_13
    · exact residual_bound_14
    · exact residual_bound_15
    · exact residual_bound_16
    · exact residual_bound_17
    · exact residual_bound_18
    · exact residual_bound_19
    · exact residual_bound_20
    · exact residual_bound_21
    · exact residual_bound_22
    · exact residual_bound_23
    · exact residual_bound_24
    · exact residual_bound_25
    · exact residual_bound_26
    · exact residual_bound_27
    · exact residual_bound_28
    · exact residual_bound_29
    · exact residual_bound_30
    · exact residual_bound_31
    · exact residual_bound_32
    · exact residual_bound_33
    · exact residual_bound_34
    · exact residual_bound_35
  have he : 16 * (q.val / 16) + q.val % 16 = q.val := by omega
  simpa only [Fin.val_mk, he] using
    h ⟨q.val/16, by omega⟩ ⟨q.val%16, Nat.mod_lt _ (by decide)⟩

end MaxrankRdzAsymptotics.Cert889
