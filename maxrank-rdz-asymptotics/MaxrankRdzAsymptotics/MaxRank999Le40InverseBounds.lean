module

public import MaxrankRdzAsymptotics.MaxRank999Le40InverseBoundsPart0
public import MaxrankRdzAsymptotics.MaxRank999Le40InverseBoundsPart1
public import MaxrankRdzAsymptotics.MaxRank999Le40InverseBoundsPart2
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999Le40
set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem inverse_bounds (p : Fin 1080) : rRow p ≤ 109000 := by
  by_cases h0 : p.val < 360
  · simpa only [Nat.zero_add, Fin.val_mk] using inverse_chunk_0 ⟨p, h0⟩
  · by_cases h1 : p.val < 720
    · have h := inverse_chunk_1 ⟨p.val-360, by omega⟩
      have he : 360 + (p.val - 360) = p.val := by omega
      simpa only [Fin.val_mk, he] using h
    · have h := inverse_chunk_2 ⟨p.val-720, by omega⟩
      have he : 720 + (p.val - 720) = p.val := by omega
      simpa only [Fin.val_mk, he] using h

end MaxrankRdzAsymptotics.Cert999Le40
