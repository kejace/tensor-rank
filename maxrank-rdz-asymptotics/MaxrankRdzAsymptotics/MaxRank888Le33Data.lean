module

public import MaxrankRdzAsymptotics.MaxRank888Le33Data0
public import MaxrankRdzAsymptotics.MaxRank888Le33Data1
public import MaxrankRdzAsymptotics.MaxRank888Le33Data2
public import MaxrankRdzAsymptotics.MaxRank888Le33Data3
public import MaxrankRdzAsymptotics.MaxRank888Le33Data4
public import MaxrankRdzAsymptotics.MaxRank888Le33Data5
public import MaxrankRdzAsymptotics.MaxRank888Le33Data6
public import MaxrankRdzAsymptotics.MaxRank888Le33Data7
public import MaxrankRdzAsymptotics.MaxRank888Le33Data8
public import MaxrankRdzAsymptotics.MaxRank888Le33Data9
public import MaxrankRdzAsymptotics.MaxRank888Le33Data10
public import MaxrankRdzAsymptotics.MaxRank888Le33Data11
public import MaxrankRdzAsymptotics.MaxRank888Le33Data12
public import MaxrankRdzAsymptotics.MaxRank888Le33Data13
public import MaxrankRdzAsymptotics.MaxRank888Le33Data14
public import MaxrankRdzAsymptotics.MaxRank888Le33Data15
public import MaxrankRdzAsymptotics.MaxRank888Le33Data16
public import MaxrankRdzAsymptotics.MaxRank888Le33Data17
public import MaxrankRdzAsymptotics.MaxRank888Le33Data18
public import MaxrankRdzAsymptotics.MaxRank888Le33Data19
public import MaxrankRdzAsymptotics.MaxRank888Le33Data20
public import MaxrankRdzAsymptotics.MaxRank888Le33Data21
public import MaxrankRdzAsymptotics.MaxRank888Le33Data22
public import MaxrankRdzAsymptotics.MaxRank888Le33Data23
public import MaxrankRdzAsymptotics.MaxRank888Le33Data24
public import MaxrankRdzAsymptotics.MaxRank888Le33Data25
public import MaxrankRdzAsymptotics.MaxRank888Le33Data26
public import MaxrankRdzAsymptotics.MaxRank888Le33Data27
public import MaxrankRdzAsymptotics.MaxRank888Le33Data28
public import MaxrankRdzAsymptotics.MaxRank888Le33Data29
public import MaxrankRdzAsymptotics.MaxRank888Le33Data30
public import MaxrankRdzAsymptotics.MaxRank888Le33Data31
public import MaxrankRdzAsymptotics.MaxRank888Le33X
public import MaxrankRdzAsymptotics.MaxRank888Le33CoeffBounds

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert888Le33

set_option maxRecDepth 2048

def rDen (q : Nat) : Nat :=
  (if q % 16 < 8 then (if q % 16 < 4 then (if q % 16 < 2 then (if q % 16 < 1 then 1 else 65536) else (if q % 16 < 3 then 4294967296 else 281474976710656)) else (if q % 16 < 6 then (if q % 16 < 5 then 18446744073709551616 else 1208925819614629174706176) else (if q % 16 < 7 then 79228162514264337593543950336 else 5192296858534827628530496329220096))) else (if q % 16 < 12 then (if q % 16 < 10 then (if q % 16 < 9 then 340282366920938463463374607431768211456 else 22300745198530623141535718272648361505980416) else (if q % 16 < 11 then 1461501637330902918203684832716283019655932542976 else 95780971304118053647396689196894323976171195136475136)) else (if q % 16 < 14 then (if q % 16 < 13 then 6277101735386680763835789423207666416102355444464034512896 else 411376139330301510538742295639337626245683966408394965837152256) else (if q % 16 < 15 then 26959946667150639794667015087019630673637144422540572481103610249216 else 1766847064778384329583297500742918515827483896875618958121606201292619776))))

def rPacked (p : Nat) : Nat → Nat :=
  (if p / 25 < 16 then (if p / 25 < 8 then (if p / 25 < 4 then (if p / 25 < 2 then (if p / 25 < 1 then rBlock0 else rBlock1) else (if p / 25 < 3 then rBlock2 else rBlock3)) else (if p / 25 < 6 then (if p / 25 < 5 then rBlock4 else rBlock5) else (if p / 25 < 7 then rBlock6 else rBlock7))) else (if p / 25 < 12 then (if p / 25 < 10 then (if p / 25 < 9 then rBlock8 else rBlock9) else (if p / 25 < 11 then rBlock10 else rBlock11)) else (if p / 25 < 14 then (if p / 25 < 13 then rBlock12 else rBlock13) else (if p / 25 < 15 then rBlock14 else rBlock15)))) else (if p / 25 < 24 then (if p / 25 < 20 then (if p / 25 < 18 then (if p / 25 < 17 then rBlock16 else rBlock17) else (if p / 25 < 19 then rBlock18 else rBlock19)) else (if p / 25 < 22 then (if p / 25 < 21 then rBlock20 else rBlock21) else (if p / 25 < 23 then rBlock22 else rBlock23))) else (if p / 25 < 28 then (if p / 25 < 26 then (if p / 25 < 25 then rBlock24 else rBlock25) else (if p / 25 < 27 then rBlock26 else rBlock27)) else (if p / 25 < 30 then (if p / 25 < 29 then rBlock28 else rBlock29) else (if p / 25 < 31 then rBlock30 else rBlock31))))) p

def RCode (p q : Nat) : Nat := rPacked p q / rDen q % 65536

def R (p q : Nat) : Int := (RCode p q : Int) - 32768

def jr (q col : Nat) : Int :=
  sumInt (fun t =>
    X (264+t*8+q/8%8) * X (528+t*8+q%8) * R (t*8+q/64) col +
    X (t*8+q/64) * X (528+t*8+q%8) * R (264+t*8+q/8%8) col +
    X (t*8+q/64) * X (264+t*8+q/8%8) * R (528+t*8+q%8) col) 33

def jrFast (q col : Nat) : Int :=
  sumInt (fun t =>
    coeff q (3*t) * R (t*8+q/64) col +
    coeff q (3*t+1) * R (264+t*8+q/8%8) col +
    coeff q (3*t+2) * R (528+t*8+q%8) col) 33

def codeProducts (q col : Nat) : Nat :=
  sumNat (fun t =>
    coefCode q (3*t) * RCode (t*8+q/64) col +
    coefCode q (3*t+1) * RCode (264+t*8+q/8%8) col +
    coefCode q (3*t+2) * RCode (528+t*8+q%8) col) 33

def codeRSum (q col : Nat) : Nat :=
  sumNat (fun t => RCode (t*8+q/64) col + RCode (264+t*8+q/8%8) col +
    RCode (528+t*8+q%8) col) 33

def codeJSum (q : Nat) : Nat :=
  sumNat (fun t => coefCode q (3*t) + coefCode q (3*t+1) + coefCode q (3*t+2)) 33

def jrNat (q col : Nat) : Int :=
  (codeProducts q col : Int) - 32768 * (codeJSum q : Int) -
    1208925819614629174706176 * (codeRSum q col : Int) +
    99 * 1208925819614629174706176 * 32768

def alphaPart (q b : Nat) : Nat :=
  sumNat (fun j => (jrNat q (16*b+j) - if q = 16*b+j then 10000000000000000000000000 else 0).natAbs) 16

def alphaRow (q : Nat) : Nat := sumNat (alphaPart q) 32

def rRow (p : Nat) : Nat := sumNat (fun q => (R p q).natAbs) 512

end MaxrankRdzAsymptotics.Cert888Le33
