module

public import MaxrankRdzAsymptotics.MaxRank101010Le49InverseBoundsPart0
public import MaxrankRdzAsymptotics.MaxRank101010Le49InverseBoundsPart1
public import MaxrankRdzAsymptotics.MaxRank101010Le49InverseBoundsPart2
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010


set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem inverse_bounds (p : Fin 1470) : rRow p ≤ 1406000 := by
  by_cases h0 : p.val < 490
  · simpa only [Nat.zero_add, Fin.val_mk] using inverse_chunk_0 ⟨p, h0⟩
  · by_cases h1 : p.val < 980
    · have h := inverse_chunk_1 ⟨p.val-490, by omega⟩
      have he : 490 + (p.val - 490) = p.val := by omega
      simpa only [Fin.val_mk, he] using h
    · have h := inverse_chunk_2 ⟨p.val-980, by omega⟩
      have he : 980 + (p.val - 980) = p.val := by omega
      simpa only [Fin.val_mk, he] using h


end MaxrankRdzAsymptotics.Cert101010
