module

public import MaxrankRdzAsymptotics.MaxRank889Le37Data0
public import MaxrankRdzAsymptotics.MaxRank889Le37Data1
public import MaxrankRdzAsymptotics.MaxRank889Le37Data2
public import MaxrankRdzAsymptotics.MaxRank889Le37Data3
public import MaxrankRdzAsymptotics.MaxRank889Le37Data4
public import MaxrankRdzAsymptotics.MaxRank889Le37Data5
public import MaxrankRdzAsymptotics.MaxRank889Le37Data6
public import MaxrankRdzAsymptotics.MaxRank889Le37Data7
public import MaxrankRdzAsymptotics.MaxRank889Le37Data8
public import MaxrankRdzAsymptotics.MaxRank889Le37Data9
public import MaxrankRdzAsymptotics.MaxRank889Le37Data10
public import MaxrankRdzAsymptotics.MaxRank889Le37Data11
public import MaxrankRdzAsymptotics.MaxRank889Le37Data12
public import MaxrankRdzAsymptotics.MaxRank889Le37Data13
public import MaxrankRdzAsymptotics.MaxRank889Le37Data14
public import MaxrankRdzAsymptotics.MaxRank889Le37Data15
public import MaxrankRdzAsymptotics.MaxRank889Le37Data16
public import MaxrankRdzAsymptotics.MaxRank889Le37Data17
public import MaxrankRdzAsymptotics.MaxRank889Le37Data18
public import MaxrankRdzAsymptotics.MaxRank889Le37Data19
public import MaxrankRdzAsymptotics.MaxRank889Le37Data20
public import MaxrankRdzAsymptotics.MaxRank889Le37Data21
public import MaxrankRdzAsymptotics.MaxRank889Le37Data22
public import MaxrankRdzAsymptotics.MaxRank889Le37Data23
public import MaxrankRdzAsymptotics.MaxRank889Le37Data24
public import MaxrankRdzAsymptotics.MaxRank889Le37Data25
public import MaxrankRdzAsymptotics.MaxRank889Le37Data26
public import MaxrankRdzAsymptotics.MaxRank889Le37Data27
public import MaxrankRdzAsymptotics.MaxRank889Le37Data28
public import MaxrankRdzAsymptotics.MaxRank889Le37Data29
public import MaxrankRdzAsymptotics.MaxRank889Le37Data30
public import MaxrankRdzAsymptotics.MaxRank889Le37Data31
public import MaxrankRdzAsymptotics.MaxRank889Le37Data32
public import MaxrankRdzAsymptotics.MaxRank889Le37Data33
public import MaxrankRdzAsymptotics.MaxRank889Le37Data34

public import MaxrankRdzAsymptotics.MaxRank889Le37X
public import MaxrankRdzAsymptotics.MaxRank889Le37CoeffBounds

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert889

set_option maxRecDepth 2048

def rDen (q : Nat) : Nat :=
  (if q % 16 < 8 then (if q % 16 < 4 then (if q % 16 < 2 then (if q % 16 < 1 then 1 else 65536) else (if q % 16 < 3 then 4294967296 else 281474976710656)) else (if q % 16 < 6 then (if q % 16 < 5 then 18446744073709551616 else 1208925819614629174706176) else (if q % 16 < 7 then 79228162514264337593543950336 else 5192296858534827628530496329220096))) else (if q % 16 < 12 then (if q % 16 < 10 then (if q % 16 < 9 then 340282366920938463463374607431768211456 else 22300745198530623141535718272648361505980416) else (if q % 16 < 11 then 1461501637330902918203684832716283019655932542976 else 95780971304118053647396689196894323976171195136475136)) else (if q % 16 < 14 then (if q % 16 < 13 then 6277101735386680763835789423207666416102355444464034512896 else 411376139330301510538742295639337626245683966408394965837152256) else (if q % 16 < 15 then 26959946667150639794667015087019630673637144422540572481103610249216 else 1766847064778384329583297500742918515827483896875618958121606201292619776))))

def rPacked (p : Nat) : Nat → Nat :=
  ((if p < 459 then (if p < 216 then (if p < 108 then (if p < 54 then (if p < 27 then rBlock0 else rBlock1) else (if p < 81 then rBlock2 else rBlock3)) else (if p < 162 then (if p < 135 then rBlock4 else rBlock5) else (if p < 189 then rBlock6 else rBlock7))) else (if p < 324 then (if p < 270 then (if p < 243 then rBlock8 else rBlock9) else (if p < 297 then rBlock10 else rBlock11)) else (if p < 378 then (if p < 351 then rBlock12 else rBlock13) else (if p < 405 then rBlock14 else (if p < 432 then rBlock15 else rBlock16))))) else (if p < 702 then (if p < 567 then (if p < 513 then (if p < 486 then rBlock17 else rBlock18) else (if p < 540 then rBlock19 else rBlock20)) else (if p < 621 then (if p < 594 then rBlock21 else rBlock22) else (if p < 648 then rBlock23 else (if p < 675 then rBlock24 else rBlock25)))) else (if p < 810 then (if p < 756 then (if p < 729 then rBlock26 else rBlock27) else (if p < 783 then rBlock28 else rBlock29)) else (if p < 864 then (if p < 837 then rBlock30 else rBlock31) else (if p < 891 then rBlock32 else (if p < 918 then rBlock33 else rBlock34))))))) p

def RCode (p q : Nat) : Nat := rPacked p q / rDen q % 65536

def R (p q : Nat) : Int := (RCode p q : Int) - 32768

def jr (q col : Nat) : Int :=
  sumInt (fun t =>
    X (296+t*8+q/9%8) * X (592+t*9+q%9) * R (t*8+q/72) col +
    X (t*8+q/72) * X (592+t*9+q%9) * R (296+t*8+q/9%8) col +
    X (t*8+q/72) * X (296+t*8+q/9%8) * R (592+t*9+q%9) col) 37

def jrFast (q col : Nat) : Int :=
  sumInt (fun t =>
    coeff q (3*t) * R (t*8+q/72) col +
    coeff q (3*t+1) * R (296+t*8+q/9%8) col +
    coeff q (3*t+2) * R (592+t*9+q%9) col) 37

def codeProducts (q col : Nat) : Nat :=
  sumNat (fun t =>
    coefCode q (3*t) * RCode (t*8+q/72) col +
    coefCode q (3*t+1) * RCode (296+t*8+q/9%8) col +
    coefCode q (3*t+2) * RCode (592+t*9+q%9) col) 37

def codeRSum (q col : Nat) : Nat :=
  sumNat (fun t => RCode (t*8+q/72) col + RCode (296+t*8+q/9%8) col +
    RCode (592+t*9+q%9) col) 37

def codeJSum (q : Nat) : Nat :=
  sumNat (fun t => coefCode q (3*t) + coefCode q (3*t+1) + coefCode q (3*t+2)) 37

def jrNat (q col : Nat) : Int :=
  (codeProducts q col : Int) - 32768 * (codeJSum q : Int) -
    1208925819614629174706176 * (codeRSum q col : Int) +
    111 * 1208925819614629174706176 * 32768

def alphaPart (q b : Nat) : Nat :=
  sumNat (fun j => (jrNat q (16*b+j) - if q = 16*b+j then (2*10^27) else 0).natAbs) 16

def alphaRow (q : Nat) : Nat := sumNat (alphaPart q) 36

def rRow (p : Nat) : Nat := sumNat (fun q => (R p q).natAbs) 576

end MaxrankRdzAsymptotics.Cert889
