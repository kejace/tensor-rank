module

public import MaxrankRdzAsymptotics.MaxRank999Le42Data0
public import MaxrankRdzAsymptotics.MaxRank999Le42Data1
public import MaxrankRdzAsymptotics.MaxRank999Le42Data2
public import MaxrankRdzAsymptotics.MaxRank999Le42Data3
public import MaxrankRdzAsymptotics.MaxRank999Le42Data4
public import MaxrankRdzAsymptotics.MaxRank999Le42Data5
public import MaxrankRdzAsymptotics.MaxRank999Le42Data6
public import MaxrankRdzAsymptotics.MaxRank999Le42Data7
public import MaxrankRdzAsymptotics.MaxRank999Le42Data8
public import MaxrankRdzAsymptotics.MaxRank999Le42Data9
public import MaxrankRdzAsymptotics.MaxRank999Le42Data10
public import MaxrankRdzAsymptotics.MaxRank999Le42Data11
public import MaxrankRdzAsymptotics.MaxRank999Le42Data12
public import MaxrankRdzAsymptotics.MaxRank999Le42Data13
public import MaxrankRdzAsymptotics.MaxRank999Le42Data14
public import MaxrankRdzAsymptotics.MaxRank999Le42Data15
public import MaxrankRdzAsymptotics.MaxRank999Le42Data16
public import MaxrankRdzAsymptotics.MaxRank999Le42Data17
public import MaxrankRdzAsymptotics.MaxRank999Le42Data18
public import MaxrankRdzAsymptotics.MaxRank999Le42Data19
public import MaxrankRdzAsymptotics.MaxRank999Le42Data20
public import MaxrankRdzAsymptotics.MaxRank999Le42Data21
public import MaxrankRdzAsymptotics.MaxRank999Le42Data22
public import MaxrankRdzAsymptotics.MaxRank999Le42Data23
public import MaxrankRdzAsymptotics.MaxRank999Le42Data24
public import MaxrankRdzAsymptotics.MaxRank999Le42Data25
public import MaxrankRdzAsymptotics.MaxRank999Le42Data26
public import MaxrankRdzAsymptotics.MaxRank999Le42Data27
public import MaxrankRdzAsymptotics.MaxRank999Le42Data28
public import MaxrankRdzAsymptotics.MaxRank999Le42Data29
public import MaxrankRdzAsymptotics.MaxRank999Le42Data30
public import MaxrankRdzAsymptotics.MaxRank999Le42Data31
public import MaxrankRdzAsymptotics.MaxRank999Le42Data32
public import MaxrankRdzAsymptotics.MaxRank999Le42Data33
public import MaxrankRdzAsymptotics.MaxRank999Le42Data34
public import MaxrankRdzAsymptotics.MaxRank999Le42Data35
public import MaxrankRdzAsymptotics.MaxRank999Le42Data36
public import MaxrankRdzAsymptotics.MaxRank999Le42Data37
public import MaxrankRdzAsymptotics.MaxRank999Le42Data38
public import MaxrankRdzAsymptotics.MaxRank999Le42Data39
public import MaxrankRdzAsymptotics.MaxRank999Le42Data40
public import MaxrankRdzAsymptotics.MaxRank999Le42Data41
public import MaxrankRdzAsymptotics.MaxRank999Le42X
public import MaxrankRdzAsymptotics.MaxRank999Le42CoeffBounds

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999

set_option maxRecDepth 2048

def rDen (q : Nat) : Nat :=
  (if q % 16 < 8 then (if q % 16 < 4 then (if q % 16 < 2 then (if q % 16 < 1 then 1 else 131072) else (if q % 16 < 3 then 17179869184 else 2251799813685248)) else (if q % 16 < 6 then (if q % 16 < 5 then 295147905179352825856 else 38685626227668133590597632) else (if q % 16 < 7 then 5070602400912917605986812821504 else 664613997892457936451903530140172288))) else (if q % 16 < 12 then (if q % 16 < 10 then (if q % 16 < 9 then 87112285931760246646623899502532662132736 else 11417981541647679048466287755595961091061972992) else (if q % 16 < 11 then 1496577676626844588240573268701473812127674924007424 else 196159429230833773869868419475239575503198607639501078528)) else (if q % 16 < 14 then (if q % 16 < 13 then 25711008708143844408671393477458601640355247900524685364822016 else 3369993333393829974333376885877453834204643052817571560137951281152) else (if q % 16 < 15 then 441711766194596082395824375185729628956870974218904739530401550323154944 else 57896044618658097711785492504343953926634992332820282019728792003956564819968))))

def rPacked (p : Nat) : Nat → Nat :=
  (if p / 27 < 21 then (if p / 27 < 10 then (if p / 27 < 5 then (if p / 27 < 2 then (if p / 27 < 1 then rBlock0 else rBlock1) else (if p / 27 < 3 then rBlock2 else (if p / 27 < 4 then rBlock3 else rBlock4))) else (if p / 27 < 7 then (if p / 27 < 6 then rBlock5 else rBlock6) else (if p / 27 < 8 then rBlock7 else (if p / 27 < 9 then rBlock8 else rBlock9)))) else (if p / 27 < 15 then (if p / 27 < 12 then (if p / 27 < 11 then rBlock10 else rBlock11) else (if p / 27 < 13 then rBlock12 else (if p / 27 < 14 then rBlock13 else rBlock14))) else (if p / 27 < 18 then (if p / 27 < 16 then rBlock15 else (if p / 27 < 17 then rBlock16 else rBlock17)) else (if p / 27 < 19 then rBlock18 else (if p / 27 < 20 then rBlock19 else rBlock20))))) else (if p / 27 < 31 then (if p / 27 < 26 then (if p / 27 < 23 then (if p / 27 < 22 then rBlock21 else rBlock22) else (if p / 27 < 24 then rBlock23 else (if p / 27 < 25 then rBlock24 else rBlock25))) else (if p / 27 < 28 then (if p / 27 < 27 then rBlock26 else rBlock27) else (if p / 27 < 29 then rBlock28 else (if p / 27 < 30 then rBlock29 else rBlock30)))) else (if p / 27 < 36 then (if p / 27 < 33 then (if p / 27 < 32 then rBlock31 else rBlock32) else (if p / 27 < 34 then rBlock33 else (if p / 27 < 35 then rBlock34 else rBlock35))) else (if p / 27 < 39 then (if p / 27 < 37 then rBlock36 else (if p / 27 < 38 then rBlock37 else rBlock38)) else (if p / 27 < 40 then rBlock39 else (if p / 27 < 41 then rBlock40 else rBlock41)))))) p

def RCode (p q : Nat) : Nat := rPacked p q / rDen q % 131072

def R (p q : Nat) : Int := (RCode p q : Int) - 65536

def jr (q col : Nat) : Int :=
  sumInt (fun t =>
    X (378+t*9+q/9%9) * X (756+t*9+q%9) * R (t*9+q/81) col +
    X (t*9+q/81) * X (756+t*9+q%9) * R (378+t*9+q/9%9) col +
    X (t*9+q/81) * X (378+t*9+q/9%9) * R (756+t*9+q%9) col) 42

def jrFast (q col : Nat) : Int :=
  sumInt (fun t =>
    coeff q (3*t) * R (t*9+q/81) col +
    coeff q (3*t+1) * R (378+t*9+q/9%9) col +
    coeff q (3*t+2) * R (756+t*9+q%9) col) 42

def codeProducts (q col : Nat) : Nat :=
  sumNat (fun t =>
    coefCode q (3*t) * RCode (t*9+q/81) col +
    coefCode q (3*t+1) * RCode (378+t*9+q/9%9) col +
    coefCode q (3*t+2) * RCode (756+t*9+q%9) col) 42

def codeRSum (q col : Nat) : Nat :=
  sumNat (fun t => RCode (t*9+q/81) col + RCode (378+t*9+q/9%9) col +
    RCode (756+t*9+q%9) col) 42

def codeJSum (q : Nat) : Nat :=
  sumNat (fun t => coefCode q (3*t) + coefCode q (3*t+1) + coefCode q (3*t+2)) 42

def jrNat (q col : Nat) : Int :=
  (codeProducts q col : Int) - 65536 * (codeJSum q : Int) -
    1208925819614629174706176 * (codeRSum q col : Int) +
    126 * 1208925819614629174706176 * 65536

def alphaPart (q b : Nat) : Nat :=
  sumNat (fun j => (jrNat q (27*b+j) - if q = 27*b+j then (2*10^27) else 0).natAbs) 27

def alphaRow (q : Nat) : Nat := sumNat (alphaPart q) 27

def rRow (p : Nat) : Nat := sumNat (fun q => (R p q).natAbs) 729


end MaxrankRdzAsymptotics.Cert999
