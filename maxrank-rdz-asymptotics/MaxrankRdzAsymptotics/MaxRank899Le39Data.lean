module

public import MaxrankRdzAsymptotics.MaxRank899Le39Data0
public import MaxrankRdzAsymptotics.MaxRank899Le39Data1
public import MaxrankRdzAsymptotics.MaxRank899Le39Data2
public import MaxrankRdzAsymptotics.MaxRank899Le39Data3
public import MaxrankRdzAsymptotics.MaxRank899Le39Data4
public import MaxrankRdzAsymptotics.MaxRank899Le39Data5
public import MaxrankRdzAsymptotics.MaxRank899Le39Data6
public import MaxrankRdzAsymptotics.MaxRank899Le39Data7
public import MaxrankRdzAsymptotics.MaxRank899Le39Data8
public import MaxrankRdzAsymptotics.MaxRank899Le39Data9
public import MaxrankRdzAsymptotics.MaxRank899Le39Data10
public import MaxrankRdzAsymptotics.MaxRank899Le39Data11
public import MaxrankRdzAsymptotics.MaxRank899Le39Data12
public import MaxrankRdzAsymptotics.MaxRank899Le39Data13
public import MaxrankRdzAsymptotics.MaxRank899Le39Data14
public import MaxrankRdzAsymptotics.MaxRank899Le39Data15
public import MaxrankRdzAsymptotics.MaxRank899Le39Data16
public import MaxrankRdzAsymptotics.MaxRank899Le39Data17
public import MaxrankRdzAsymptotics.MaxRank899Le39Data18
public import MaxrankRdzAsymptotics.MaxRank899Le39Data19
public import MaxrankRdzAsymptotics.MaxRank899Le39Data20
public import MaxrankRdzAsymptotics.MaxRank899Le39Data21
public import MaxrankRdzAsymptotics.MaxRank899Le39Data22
public import MaxrankRdzAsymptotics.MaxRank899Le39Data23
public import MaxrankRdzAsymptotics.MaxRank899Le39Data24
public import MaxrankRdzAsymptotics.MaxRank899Le39Data25
public import MaxrankRdzAsymptotics.MaxRank899Le39Data26
public import MaxrankRdzAsymptotics.MaxRank899Le39Data27
public import MaxrankRdzAsymptotics.MaxRank899Le39Data28
public import MaxrankRdzAsymptotics.MaxRank899Le39Data29
public import MaxrankRdzAsymptotics.MaxRank899Le39Data30
public import MaxrankRdzAsymptotics.MaxRank899Le39Data31
public import MaxrankRdzAsymptotics.MaxRank899Le39Data32
public import MaxrankRdzAsymptotics.MaxRank899Le39Data33
public import MaxrankRdzAsymptotics.MaxRank899Le39Data34
public import MaxrankRdzAsymptotics.MaxRank899Le39Data35
public import MaxrankRdzAsymptotics.MaxRank899Le39Data36
public import MaxrankRdzAsymptotics.MaxRank899Le39Data37
public import MaxrankRdzAsymptotics.MaxRank899Le39Data38
public import MaxrankRdzAsymptotics.MaxRank899Le39X
public import MaxrankRdzAsymptotics.MaxRank899Le39CoeffBounds

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert899

set_option maxRecDepth 2048

def rDen (q : Nat) : Nat :=
  (if q % 16 < 8 then (if q % 16 < 4 then (if q % 16 < 2 then (if q % 16 < 1 then 1 else 65536) else (if q % 16 < 3 then 4294967296 else 281474976710656)) else (if q % 16 < 6 then (if q % 16 < 5 then 18446744073709551616 else 1208925819614629174706176) else (if q % 16 < 7 then 79228162514264337593543950336 else 5192296858534827628530496329220096))) else (if q % 16 < 12 then (if q % 16 < 10 then (if q % 16 < 9 then 340282366920938463463374607431768211456 else 22300745198530623141535718272648361505980416) else (if q % 16 < 11 then 1461501637330902918203684832716283019655932542976 else 95780971304118053647396689196894323976171195136475136)) else (if q % 16 < 14 then (if q % 16 < 13 then 6277101735386680763835789423207666416102355444464034512896 else 411376139330301510538742295639337626245683966408394965837152256) else (if q % 16 < 15 then 26959946667150639794667015087019630673637144422540572481103610249216 else 1766847064778384329583297500742918515827483896875618958121606201292619776))))

def rPacked (p : Nat) : Nat → Nat :=
  (if p / 26 < 19 then (if p / 26 < 9 then (if p / 26 < 4 then (if p / 26 < 2 then (if p / 26 < 1 then rBlock0 else rBlock1) else (if p / 26 < 3 then rBlock2 else rBlock3)) else (if p / 26 < 6 then (if p / 26 < 5 then rBlock4 else rBlock5) else (if p / 26 < 7 then rBlock6 else (if p / 26 < 8 then rBlock7 else rBlock8)))) else (if p / 26 < 14 then (if p / 26 < 11 then (if p / 26 < 10 then rBlock9 else rBlock10) else (if p / 26 < 12 then rBlock11 else (if p / 26 < 13 then rBlock12 else rBlock13))) else (if p / 26 < 16 then (if p / 26 < 15 then rBlock14 else rBlock15) else (if p / 26 < 17 then rBlock16 else (if p / 26 < 18 then rBlock17 else rBlock18))))) else (if p / 26 < 29 then (if p / 26 < 24 then (if p / 26 < 21 then (if p / 26 < 20 then rBlock19 else rBlock20) else (if p / 26 < 22 then rBlock21 else (if p / 26 < 23 then rBlock22 else rBlock23))) else (if p / 26 < 26 then (if p / 26 < 25 then rBlock24 else rBlock25) else (if p / 26 < 27 then rBlock26 else (if p / 26 < 28 then rBlock27 else rBlock28)))) else (if p / 26 < 34 then (if p / 26 < 31 then (if p / 26 < 30 then rBlock29 else rBlock30) else (if p / 26 < 32 then rBlock31 else (if p / 26 < 33 then rBlock32 else rBlock33))) else (if p / 26 < 36 then (if p / 26 < 35 then rBlock34 else rBlock35) else (if p / 26 < 37 then rBlock36 else (if p / 26 < 38 then rBlock37 else rBlock38)))))) p

def RCode (p q : Nat) : Nat := rPacked p q / rDen q % 65536

def R (p q : Nat) : Int := (RCode p q : Int) - 32768

def jr (q col : Nat) : Int :=
  sumInt (fun t =>
    X (312+t*9+q/9%9) * X (663+t*9+q%9) * R (t*8+q/81) col +
    X (t*8+q/81) * X (663+t*9+q%9) * R (312+t*9+q/9%9) col +
    X (t*8+q/81) * X (312+t*9+q/9%9) * R (663+t*9+q%9) col) 39

def jrFast (q col : Nat) : Int :=
  sumInt (fun t =>
    coeff q (3*t) * R (t*8+q/81) col +
    coeff q (3*t+1) * R (312+t*9+q/9%9) col +
    coeff q (3*t+2) * R (663+t*9+q%9) col) 39

def codeProducts (q col : Nat) : Nat :=
  sumNat (fun t =>
    coefCode q (3*t) * RCode (t*8+q/81) col +
    coefCode q (3*t+1) * RCode (312+t*9+q/9%9) col +
    coefCode q (3*t+2) * RCode (663+t*9+q%9) col) 39

def codeRSum (q col : Nat) : Nat :=
  sumNat (fun t => RCode (t*8+q/81) col + RCode (312+t*9+q/9%9) col +
    RCode (663+t*9+q%9) col) 39

def codeJSum (q : Nat) : Nat :=
  sumNat (fun t => coefCode q (3*t) + coefCode q (3*t+1) + coefCode q (3*t+2)) 39

def jrNat (q col : Nat) : Int :=
  (codeProducts q col : Int) - 32768 * (codeJSum q : Int) -
    1208925819614629174706176 * (codeRSum q col : Int) +
    117 * 1208925819614629174706176 * 32768

def alphaPart (q b : Nat) : Nat :=
  sumNat (fun j => (jrNat q (18*b+j) - if q = 18*b+j then (2*10^27) else 0).natAbs) 18

def alphaRow (q : Nat) : Nat := sumNat (alphaPart q) 36

def rRow (p : Nat) : Nat := sumNat (fun q => (R p q).natAbs) 648


end MaxrankRdzAsymptotics.Cert899
