module

public import MaxrankRdzAsymptotics.MaxRank888Le35Data0
public import MaxrankRdzAsymptotics.MaxRank888Le35Data1
public import MaxrankRdzAsymptotics.MaxRank888Le35Data2
public import MaxrankRdzAsymptotics.MaxRank888Le35Data3
public import MaxrankRdzAsymptotics.MaxRank888Le35Data4
public import MaxrankRdzAsymptotics.MaxRank888Le35Data5
public import MaxrankRdzAsymptotics.MaxRank888Le35Data6
public import MaxrankRdzAsymptotics.MaxRank888Le35Data7
public import MaxrankRdzAsymptotics.MaxRank888Le35Data8
public import MaxrankRdzAsymptotics.MaxRank888Le35Data9
public import MaxrankRdzAsymptotics.MaxRank888Le35Data10
public import MaxrankRdzAsymptotics.MaxRank888Le35Data11
public import MaxrankRdzAsymptotics.MaxRank888Le35Data12
public import MaxrankRdzAsymptotics.MaxRank888Le35Data13
public import MaxrankRdzAsymptotics.MaxRank888Le35Data14
public import MaxrankRdzAsymptotics.MaxRank888Le35Data15
public import MaxrankRdzAsymptotics.MaxRank888Le35Data16
public import MaxrankRdzAsymptotics.MaxRank888Le35Data17
public import MaxrankRdzAsymptotics.MaxRank888Le35Data18
public import MaxrankRdzAsymptotics.MaxRank888Le35Data19
public import MaxrankRdzAsymptotics.MaxRank888Le35Data20
public import MaxrankRdzAsymptotics.MaxRank888Le35Data21
public import MaxrankRdzAsymptotics.MaxRank888Le35Data22
public import MaxrankRdzAsymptotics.MaxRank888Le35Data23
public import MaxrankRdzAsymptotics.MaxRank888Le35Data24
public import MaxrankRdzAsymptotics.MaxRank888Le35Data25
public import MaxrankRdzAsymptotics.MaxRank888Le35Data26
public import MaxrankRdzAsymptotics.MaxRank888Le35Data27
public import MaxrankRdzAsymptotics.MaxRank888Le35Data28
public import MaxrankRdzAsymptotics.MaxRank888Le35Data29
public import MaxrankRdzAsymptotics.MaxRank888Le35Data30
public import MaxrankRdzAsymptotics.MaxRank888Le35Data31

public import MaxrankRdzAsymptotics.MaxRank888Le35X
public import MaxrankRdzAsymptotics.MaxRank888Le35CoeffBounds

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888

set_option maxRecDepth 2048

def rDen (q : Nat) : Nat :=
  (if q % 16 < 8 then (if q % 16 < 4 then (if q % 16 < 2 then (if q % 16 < 1 then 1 else 65536) else (if q % 16 < 3 then 4294967296 else 281474976710656)) else (if q % 16 < 6 then (if q % 16 < 5 then 18446744073709551616 else 1208925819614629174706176) else (if q % 16 < 7 then 79228162514264337593543950336 else 5192296858534827628530496329220096))) else (if q % 16 < 12 then (if q % 16 < 10 then (if q % 16 < 9 then 340282366920938463463374607431768211456 else 22300745198530623141535718272648361505980416) else (if q % 16 < 11 then 1461501637330902918203684832716283019655932542976 else 95780971304118053647396689196894323976171195136475136)) else (if q % 16 < 14 then (if q % 16 < 13 then 6277101735386680763835789423207666416102355444464034512896 else 411376139330301510538742295639337626245683966408394965837152256) else (if q % 16 < 15 then 26959946667150639794667015087019630673637144422540572481103610249216 else 1766847064778384329583297500742918515827483896875618958121606201292619776))))

def rPacked (p : Nat) : Nat → Nat :=
  (if p < 432 then (if p < 216 then (if p < 108 then (if p < 54 then (if p < 27 then rBlock0 else rBlock1) else (if p < 81 then rBlock2 else rBlock3)) else (if p < 162 then (if p < 135 then rBlock4 else rBlock5) else (if p < 189 then rBlock6 else rBlock7))) else (if p < 324 then (if p < 270 then (if p < 243 then rBlock8 else rBlock9) else (if p < 297 then rBlock10 else rBlock11)) else (if p < 378 then (if p < 351 then rBlock12 else rBlock13) else (if p < 405 then rBlock14 else rBlock15)))) else (if p < 648 then (if p < 540 then (if p < 486 then (if p < 459 then rBlock16 else rBlock17) else (if p < 513 then rBlock18 else rBlock19)) else (if p < 594 then (if p < 567 then rBlock20 else rBlock21) else (if p < 621 then rBlock22 else rBlock23))) else (if p < 756 then (if p < 702 then (if p < 675 then rBlock24 else rBlock25) else (if p < 729 then rBlock26 else rBlock27)) else (if p < 810 then (if p < 783 then rBlock28 else rBlock29) else (if p < 837 then rBlock30 else rBlock31))))) p

def RCode (p q : Nat) : Nat := rPacked p q / rDen q % 65536

def R (p q : Nat) : Int := (RCode p q : Int) - 32768

def jr (q col : Nat) : Int :=
  sumInt (fun t =>
    X (280+t*8+q/8%8) * X (560+t*8+q%8) * R (t*8+q/64) col +
    X (t*8+q/64) * X (560+t*8+q%8) * R (280+t*8+q/8%8) col +
    X (t*8+q/64) * X (280+t*8+q/8%8) * R (560+t*8+q%8) col) 35

def jrFast (q col : Nat) : Int :=
  sumInt (fun t =>
    coeff q (3*t) * R (t*8+q/64) col +
    coeff q (3*t+1) * R (280+t*8+q/8%8) col +
    coeff q (3*t+2) * R (560+t*8+q%8) col) 35

def codeProducts (q col : Nat) : Nat :=
  sumNat (fun t =>
    coefCode q (3*t) * RCode (t*8+q/64) col +
    coefCode q (3*t+1) * RCode (280+t*8+q/8%8) col +
    coefCode q (3*t+2) * RCode (560+t*8+q%8) col) 35

def codeRSum (q col : Nat) : Nat :=
  sumNat (fun t => RCode (t*8+q/64) col + RCode (280+t*8+q/8%8) col +
    RCode (560+t*8+q%8) col) 35

def codeJSum (q : Nat) : Nat :=
  sumNat (fun t => coefCode q (3*t) + coefCode q (3*t+1) + coefCode q (3*t+2)) 35

def jrNat (q col : Nat) : Int :=
  (codeProducts q col : Int) - 32768 * (codeJSum q : Int) -
    1208925819614629174706176 * (codeRSum q col : Int) +
    105 * 1208925819614629174706176 * 32768

def alphaPart (q b : Nat) : Nat :=
  sumNat (fun j => (jrNat q (16*b+j) - if q = 16*b+j then 10^27 else 0).natAbs) 16

def alphaRow (q : Nat) : Nat := sumNat (alphaPart q) 32

def rRow (p : Nat) : Nat := sumNat (fun q => (R p q).natAbs) 512

end MaxrankRdzAsymptotics.Cert888
