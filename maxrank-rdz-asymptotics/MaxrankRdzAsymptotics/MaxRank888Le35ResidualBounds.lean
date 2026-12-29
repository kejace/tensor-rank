module

public import MaxrankRdzAsymptotics.MaxRank888Le35Residual0
public import MaxrankRdzAsymptotics.MaxRank888Le35Residual1
public import MaxrankRdzAsymptotics.MaxRank888Le35Residual2
public import MaxrankRdzAsymptotics.MaxRank888Le35Residual3
public import MaxrankRdzAsymptotics.MaxRank888Le35Residual4
public import MaxrankRdzAsymptotics.MaxRank888Le35Residual5
public import MaxrankRdzAsymptotics.MaxRank888Le35Residual6
public import MaxrankRdzAsymptotics.MaxRank888Le35Residual7
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

theorem residual_bounds (q : Fin 512) : (residual q).natAbs ≤ 14*10^23 := by
  have h : ∀ (b : Fin 32) (j : Fin 16), (residual (16*b.val+j.val)).natAbs ≤ 14*10^23 := by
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
  have he : 16 * (q.val / 16) + q.val % 16 = q.val := by omega
  simpa only [Fin.val_mk, he] using
    h ⟨q.val/16, by omega⟩ ⟨q.val%16, Nat.mod_lt _ (by decide)⟩

end MaxrankRdzAsymptotics.Cert888
