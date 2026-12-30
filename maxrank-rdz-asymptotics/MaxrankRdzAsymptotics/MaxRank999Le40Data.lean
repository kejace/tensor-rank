module

public import MaxrankRdzAsymptotics.MaxRank999Le40Data0
public import MaxrankRdzAsymptotics.MaxRank999Le40Data1
public import MaxrankRdzAsymptotics.MaxRank999Le40Data2
public import MaxrankRdzAsymptotics.MaxRank999Le40Data3
public import MaxrankRdzAsymptotics.MaxRank999Le40Data4
public import MaxrankRdzAsymptotics.MaxRank999Le40Data5
public import MaxrankRdzAsymptotics.MaxRank999Le40Data6
public import MaxrankRdzAsymptotics.MaxRank999Le40Data7
public import MaxrankRdzAsymptotics.MaxRank999Le40Data8
public import MaxrankRdzAsymptotics.MaxRank999Le40Data9
public import MaxrankRdzAsymptotics.MaxRank999Le40Data10
public import MaxrankRdzAsymptotics.MaxRank999Le40Data11
public import MaxrankRdzAsymptotics.MaxRank999Le40Data12
public import MaxrankRdzAsymptotics.MaxRank999Le40Data13
public import MaxrankRdzAsymptotics.MaxRank999Le40Data14
public import MaxrankRdzAsymptotics.MaxRank999Le40Data15
public import MaxrankRdzAsymptotics.MaxRank999Le40Data16
public import MaxrankRdzAsymptotics.MaxRank999Le40Data17
public import MaxrankRdzAsymptotics.MaxRank999Le40Data18
public import MaxrankRdzAsymptotics.MaxRank999Le40Data19
public import MaxrankRdzAsymptotics.MaxRank999Le40Data20
public import MaxrankRdzAsymptotics.MaxRank999Le40Data21
public import MaxrankRdzAsymptotics.MaxRank999Le40Data22
public import MaxrankRdzAsymptotics.MaxRank999Le40Data23
public import MaxrankRdzAsymptotics.MaxRank999Le40Data24
public import MaxrankRdzAsymptotics.MaxRank999Le40Data25
public import MaxrankRdzAsymptotics.MaxRank999Le40Data26
public import MaxrankRdzAsymptotics.MaxRank999Le40Data27
public import MaxrankRdzAsymptotics.MaxRank999Le40Data28
public import MaxrankRdzAsymptotics.MaxRank999Le40Data29
public import MaxrankRdzAsymptotics.MaxRank999Le40Data30
public import MaxrankRdzAsymptotics.MaxRank999Le40Data31
public import MaxrankRdzAsymptotics.MaxRank999Le40Data32
public import MaxrankRdzAsymptotics.MaxRank999Le40Data33
public import MaxrankRdzAsymptotics.MaxRank999Le40Data34
public import MaxrankRdzAsymptotics.MaxRank999Le40Data35
public import MaxrankRdzAsymptotics.MaxRank999Le40Data36
public import MaxrankRdzAsymptotics.MaxRank999Le40Data37
public import MaxrankRdzAsymptotics.MaxRank999Le40Data38
public import MaxrankRdzAsymptotics.MaxRank999Le40Data39
public import MaxrankRdzAsymptotics.MaxRank999Le40X
public import MaxrankRdzAsymptotics.MaxRank999Le40CoeffBounds

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert999Le40

set_option maxRecDepth 2048

def rDen (q : Nat) : Nat :=
  (if q % 16 < 8 then (if q % 16 < 4 then (if q % 16 < 2 then (if q % 16 < 1 then 1 else 65536) else (if q % 16 < 3 then 4294967296 else 281474976710656)) else (if q % 16 < 6 then (if q % 16 < 5 then 18446744073709551616 else 1208925819614629174706176) else (if q % 16 < 7 then 79228162514264337593543950336 else 5192296858534827628530496329220096))) else (if q % 16 < 12 then (if q % 16 < 10 then (if q % 16 < 9 then 340282366920938463463374607431768211456 else 22300745198530623141535718272648361505980416) else (if q % 16 < 11 then 1461501637330902918203684832716283019655932542976 else 95780971304118053647396689196894323976171195136475136)) else (if q % 16 < 14 then (if q % 16 < 13 then 6277101735386680763835789423207666416102355444464034512896 else 411376139330301510538742295639337626245683966408394965837152256) else (if q % 16 < 15 then 26959946667150639794667015087019630673637144422540572481103610249216 else 1766847064778384329583297500742918515827483896875618958121606201292619776))))

def rPacked (p : Nat) : Nat → Nat :=
  (if p / 27 < 20 then (if p / 27 < 10 then (if p / 27 < 5 then (if p / 27 < 2 then (if p / 27 < 1 then rBlock0 else rBlock1) else (if p / 27 < 3 then rBlock2 else (if p / 27 < 4 then rBlock3 else rBlock4))) else (if p / 27 < 7 then (if p / 27 < 6 then rBlock5 else rBlock6) else (if p / 27 < 8 then rBlock7 else (if p / 27 < 9 then rBlock8 else rBlock9)))) else (if p / 27 < 15 then (if p / 27 < 12 then (if p / 27 < 11 then rBlock10 else rBlock11) else (if p / 27 < 13 then rBlock12 else (if p / 27 < 14 then rBlock13 else rBlock14))) else (if p / 27 < 17 then (if p / 27 < 16 then rBlock15 else rBlock16) else (if p / 27 < 18 then rBlock17 else (if p / 27 < 19 then rBlock18 else rBlock19))))) else (if p / 27 < 30 then (if p / 27 < 25 then (if p / 27 < 22 then (if p / 27 < 21 then rBlock20 else rBlock21) else (if p / 27 < 23 then rBlock22 else (if p / 27 < 24 then rBlock23 else rBlock24))) else (if p / 27 < 27 then (if p / 27 < 26 then rBlock25 else rBlock26) else (if p / 27 < 28 then rBlock27 else (if p / 27 < 29 then rBlock28 else rBlock29)))) else (if p / 27 < 35 then (if p / 27 < 32 then (if p / 27 < 31 then rBlock30 else rBlock31) else (if p / 27 < 33 then rBlock32 else (if p / 27 < 34 then rBlock33 else rBlock34))) else (if p / 27 < 37 then (if p / 27 < 36 then rBlock35 else rBlock36) else (if p / 27 < 38 then rBlock37 else (if p / 27 < 39 then rBlock38 else rBlock39)))))) p

def RCode (p q : Nat) : Nat := rPacked p q / rDen q % 65536

def R (p q : Nat) : Int := (RCode p q : Int) - 32768

def jr (q col : Nat) : Int :=
  sumInt (fun t =>
    X (360+t*9+q/9%9) * X (720+t*9+q%9) * R (t*9+q/81) col +
    X (t*9+q/81) * X (720+t*9+q%9) * R (360+t*9+q/9%9) col +
    X (t*9+q/81) * X (360+t*9+q/9%9) * R (720+t*9+q%9) col) 40

def jrFast (q col : Nat) : Int :=
  sumInt (fun t =>
    coeff q (3*t) * R (t*9+q/81) col +
    coeff q (3*t+1) * R (360+t*9+q/9%9) col +
    coeff q (3*t+2) * R (720+t*9+q%9) col) 40

def codeProducts (q col : Nat) : Nat :=
  sumNat (fun t =>
    coefCode q (3*t) * RCode (t*9+q/81) col +
    coefCode q (3*t+1) * RCode (360+t*9+q/9%9) col +
    coefCode q (3*t+2) * RCode (720+t*9+q%9) col) 40

def codeRSum (q col : Nat) : Nat :=
  sumNat (fun t => RCode (t*9+q/81) col + RCode (360+t*9+q/9%9) col +
    RCode (720+t*9+q%9) col) 40

def codeJSum (q : Nat) : Nat :=
  sumNat (fun t => coefCode q (3*t) + coefCode q (3*t+1) + coefCode q (3*t+2)) 40

def jrNat (q col : Nat) : Int :=
  (codeProducts q col : Int) - 32768 * (codeJSum q : Int) -
    1208925819614629174706176 * (codeRSum q col : Int) +
    120 * 1208925819614629174706176 * 32768

def alphaPart (q b : Nat) : Nat :=
  sumNat (fun j => (jrNat q (27*b+j) - if q = 27*b+j then 10000000000000000000000000 else 0).natAbs) 27

def alphaRow (q : Nat) : Nat := sumNat (alphaPart q) 27

def rRow (p : Nat) : Nat := sumNat (fun q => (R p q).natAbs) 729

end MaxrankRdzAsymptotics.Cert999Le40
