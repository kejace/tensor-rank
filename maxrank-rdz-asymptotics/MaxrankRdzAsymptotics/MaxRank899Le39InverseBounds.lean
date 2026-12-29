module

public import MaxrankRdzAsymptotics.MaxRank899Le39InverseBoundsPart0
public import MaxrankRdzAsymptotics.MaxRank899Le39InverseBoundsPart1
public import MaxrankRdzAsymptotics.MaxRank899Le39InverseBoundsPart2
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert899

set_option maxHeartbeats 0
set_option maxRecDepth 8192

theorem inverse_bounds (p : Fin 1014) : rRow p ≤ 3224000 := by
  by_cases h0 : p.val < 338
  · simpa only [Nat.zero_add, Fin.val_mk] using inverse_chunk_0 ⟨p, h0⟩
  · by_cases h1 : p.val < 676
    · have h := inverse_chunk_1 ⟨p.val-338, by omega⟩
      have he : 338 + (p.val - 338) = p.val := by omega
      simpa only [Fin.val_mk, he] using h
    · have h := inverse_chunk_2 ⟨p.val-676, by omega⟩
      have he : 676 + (p.val - 676) = p.val := by omega
      simpa only [Fin.val_mk, he] using h

end MaxrankRdzAsymptotics.Cert899
