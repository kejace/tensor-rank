module

public import MaxrankRdzAsymptotics.MaxRank101010Le49Data0
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data1
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data2
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data3
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data4
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data5
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data6
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data7
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data8
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data9
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data10
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data11
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data12
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data13
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data14
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data15
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data16
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data17
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data18
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data19
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data20
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data21
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data22
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data23
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data24
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data25
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data26
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data27
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data28
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data29
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data30
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data31
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data32
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data33
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data34
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data35
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data36
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data37
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data38
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data39
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data40
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data41
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data42
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data43
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data44
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data45
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data46
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data47
public import MaxrankRdzAsymptotics.MaxRank101010Le49Data48
public import MaxrankRdzAsymptotics.MaxRank101010Le49X
public import MaxrankRdzAsymptotics.MaxRank101010Le49CoeffBounds

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 2048

def rDen (q : Nat) : Nat :=
  (if q % 16 < 8 then (if q % 16 < 4 then (if q % 16 < 2 then (if q % 16 < 1 then 1 else 65536) else (if q % 16 < 3 then 4294967296 else 281474976710656)) else (if q % 16 < 6 then (if q % 16 < 5 then 18446744073709551616 else 1208925819614629174706176) else (if q % 16 < 7 then 79228162514264337593543950336 else 5192296858534827628530496329220096))) else (if q % 16 < 12 then (if q % 16 < 10 then (if q % 16 < 9 then 340282366920938463463374607431768211456 else 22300745198530623141535718272648361505980416) else (if q % 16 < 11 then 1461501637330902918203684832716283019655932542976 else 95780971304118053647396689196894323976171195136475136)) else (if q % 16 < 14 then (if q % 16 < 13 then 6277101735386680763835789423207666416102355444464034512896 else 411376139330301510538742295639337626245683966408394965837152256) else (if q % 16 < 15 then 26959946667150639794667015087019630673637144422540572481103610249216 else 1766847064778384329583297500742918515827483896875618958121606201292619776))))

def rPacked (p : Nat) : Nat → Nat :=
  (if p / 30 < 24 then (if p / 30 < 12 then (if p / 30 < 6 then (if p / 30 < 3 then (if p / 30 < 1 then rBlock0 else (if p / 30 < 2 then rBlock1 else rBlock2)) else (if p / 30 < 4 then rBlock3 else (if p / 30 < 5 then rBlock4 else rBlock5))) else (if p / 30 < 9 then (if p / 30 < 7 then rBlock6 else (if p / 30 < 8 then rBlock7 else rBlock8)) else (if p / 30 < 10 then rBlock9 else (if p / 30 < 11 then rBlock10 else rBlock11)))) else (if p / 30 < 18 then (if p / 30 < 15 then (if p / 30 < 13 then rBlock12 else (if p / 30 < 14 then rBlock13 else rBlock14)) else (if p / 30 < 16 then rBlock15 else (if p / 30 < 17 then rBlock16 else rBlock17))) else (if p / 30 < 21 then (if p / 30 < 19 then rBlock18 else (if p / 30 < 20 then rBlock19 else rBlock20)) else (if p / 30 < 22 then rBlock21 else (if p / 30 < 23 then rBlock22 else rBlock23))))) else (if p / 30 < 36 then (if p / 30 < 30 then (if p / 30 < 27 then (if p / 30 < 25 then rBlock24 else (if p / 30 < 26 then rBlock25 else rBlock26)) else (if p / 30 < 28 then rBlock27 else (if p / 30 < 29 then rBlock28 else rBlock29))) else (if p / 30 < 33 then (if p / 30 < 31 then rBlock30 else (if p / 30 < 32 then rBlock31 else rBlock32)) else (if p / 30 < 34 then rBlock33 else (if p / 30 < 35 then rBlock34 else rBlock35)))) else (if p / 30 < 42 then (if p / 30 < 39 then (if p / 30 < 37 then rBlock36 else (if p / 30 < 38 then rBlock37 else rBlock38)) else (if p / 30 < 40 then rBlock39 else (if p / 30 < 41 then rBlock40 else rBlock41))) else (if p / 30 < 45 then (if p / 30 < 43 then rBlock42 else (if p / 30 < 44 then rBlock43 else rBlock44)) else (if p / 30 < 47 then (if p / 30 < 46 then rBlock45 else rBlock46) else (if p / 30 < 48 then rBlock47 else rBlock48)))))) p

def RCode (p q : Nat) : Nat := rPacked p q / rDen q % 65536

def R (p q : Nat) : Int := (RCode p q : Int) - 32768

def jr (q col : Nat) : Int :=
  sumInt (fun t =>
    X (490+t*10+q/10%10) * X (980+t*10+q%10) * R (t*10+q/100) col +
    X (t*10+q/100) * X (980+t*10+q%10) * R (490+t*10+q/10%10) col +
    X (t*10+q/100) * X (490+t*10+q/10%10) * R (980+t*10+q%10) col) 49

def jrFast (q col : Nat) : Int :=
  sumInt (fun t =>
    coeff q (3*t) * R (t*10+q/100) col +
    coeff q (3*t+1) * R (490+t*10+q/10%10) col +
    coeff q (3*t+2) * R (980+t*10+q%10) col) 49

def codeProducts (q col : Nat) : Nat :=
  sumNat (fun t =>
    coefCode q (3*t) * RCode (t*10+q/100) col +
    coefCode q (3*t+1) * RCode (490+t*10+q/10%10) col +
    coefCode q (3*t+2) * RCode (980+t*10+q%10) col) 49

def codeRSum (q col : Nat) : Nat :=
  sumNat (fun t => RCode (t*10+q/100) col + RCode (490+t*10+q/10%10) col +
    RCode (980+t*10+q%10) col) 49

def codeJSum (q : Nat) : Nat :=
  sumNat (fun t => coefCode q (3*t) + coefCode q (3*t+1) + coefCode q (3*t+2)) 49

def jrNat (q col : Nat) : Int :=
  (codeProducts q col : Int) - 32768 * (codeJSum q : Int) -
    1208925819614629174706176 * (codeRSum q col : Int) +
    147 * 1208925819614629174706176 * 32768

def alphaPart (q b : Nat) : Nat :=
  sumNat (fun j => (jrNat q (20*b+j) - if q = 20*b+j then (2*10^27) else 0).natAbs) 20

def alphaRow (q : Nat) : Nat := sumNat (alphaPart q) 50

def rRow (p : Nat) : Nat := sumNat (fun q => (R p q).natAbs) 1000


end MaxrankRdzAsymptotics.Cert101010
