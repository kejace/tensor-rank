module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxHeartbeats 0
set_option maxRecDepth 4096

def alphaSpot16 : Nat := sumNat (fun j => (jrNat 0 j - if 0 = j then (2*10^27) else 0).natAbs) 16

theorem alpha_spot_16 : alphaSpot16 = 6546266068199335670345178 := by decide +kernel

end MaxrankRdzAsymptotics.Cert999
