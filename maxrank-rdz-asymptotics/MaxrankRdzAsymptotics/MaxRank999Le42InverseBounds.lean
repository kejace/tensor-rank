module

public import MaxrankRdzAsymptotics.MaxRank999Le42InverseBoundsPart0
public import MaxrankRdzAsymptotics.MaxRank999Le42InverseBoundsPart1
public import MaxrankRdzAsymptotics.MaxRank999Le42InverseBoundsPart2
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999


set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem inverse_bounds (p : Fin 1134) : rRow p ≤ 5306000 := by
  by_cases h0 : p.val < 378
  · simpa only [Nat.zero_add, Fin.val_mk] using inverse_chunk_0 ⟨p, h0⟩
  · by_cases h1 : p.val < 756
    · have h := inverse_chunk_1 ⟨p.val-378, by omega⟩
      have he : 378 + (p.val - 378) = p.val := by omega
      simpa only [Fin.val_mk, he] using h
    · have h := inverse_chunk_2 ⟨p.val-756, by omega⟩
      have he : 756 + (p.val - 756) = p.val := by omega
      simpa only [Fin.val_mk, he] using h


end MaxrankRdzAsymptotics.Cert999
