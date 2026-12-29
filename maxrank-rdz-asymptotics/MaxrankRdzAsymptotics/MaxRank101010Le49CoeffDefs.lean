module

public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff0
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff1
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff2
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff3
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff4
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff5
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff6
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff7
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff8
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff9
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff10
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff11
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff12
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff13
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff14
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff15
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff16
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff17
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff18
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff19
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff20
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff21
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff22
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff23
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff24
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff25
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff26
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff27
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff28
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff29
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff30
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff31
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff32
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff33
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff34
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff35
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff36
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff37
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff38
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff39
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff40
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff41
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff42
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff43
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff44
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff45
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff46
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff47
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff48
public import MaxrankRdzAsymptotics.MaxRank101010Le49Coeff49

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

def coefCodeRow (q : Nat) : Nat → Nat :=
  (if q / 20 < 25 then (if q / 20 < 12 then (if q / 20 < 6 then (if q / 20 < 3 then (if q / 20 < 1 then coefPackedBlock0 else (if q / 20 < 2 then coefPackedBlock1 else coefPackedBlock2)) else (if q / 20 < 4 then coefPackedBlock3 else (if q / 20 < 5 then coefPackedBlock4 else coefPackedBlock5))) else (if q / 20 < 9 then (if q / 20 < 7 then coefPackedBlock6 else (if q / 20 < 8 then coefPackedBlock7 else coefPackedBlock8)) else (if q / 20 < 10 then coefPackedBlock9 else (if q / 20 < 11 then coefPackedBlock10 else coefPackedBlock11)))) else (if q / 20 < 18 then (if q / 20 < 15 then (if q / 20 < 13 then coefPackedBlock12 else (if q / 20 < 14 then coefPackedBlock13 else coefPackedBlock14)) else (if q / 20 < 16 then coefPackedBlock15 else (if q / 20 < 17 then coefPackedBlock16 else coefPackedBlock17))) else (if q / 20 < 21 then (if q / 20 < 19 then coefPackedBlock18 else (if q / 20 < 20 then coefPackedBlock19 else coefPackedBlock20)) else (if q / 20 < 23 then (if q / 20 < 22 then coefPackedBlock21 else coefPackedBlock22) else (if q / 20 < 24 then coefPackedBlock23 else coefPackedBlock24))))) else (if q / 20 < 37 then (if q / 20 < 31 then (if q / 20 < 28 then (if q / 20 < 26 then coefPackedBlock25 else (if q / 20 < 27 then coefPackedBlock26 else coefPackedBlock27)) else (if q / 20 < 29 then coefPackedBlock28 else (if q / 20 < 30 then coefPackedBlock29 else coefPackedBlock30))) else (if q / 20 < 34 then (if q / 20 < 32 then coefPackedBlock31 else (if q / 20 < 33 then coefPackedBlock32 else coefPackedBlock33)) else (if q / 20 < 35 then coefPackedBlock34 else (if q / 20 < 36 then coefPackedBlock35 else coefPackedBlock36)))) else (if q / 20 < 43 then (if q / 20 < 40 then (if q / 20 < 38 then coefPackedBlock37 else (if q / 20 < 39 then coefPackedBlock38 else coefPackedBlock39)) else (if q / 20 < 41 then coefPackedBlock40 else (if q / 20 < 42 then coefPackedBlock41 else coefPackedBlock42))) else (if q / 20 < 46 then (if q / 20 < 44 then coefPackedBlock43 else (if q / 20 < 45 then coefPackedBlock44 else coefPackedBlock45)) else (if q / 20 < 48 then (if q / 20 < 47 then coefPackedBlock46 else coefPackedBlock47) else (if q / 20 < 49 then coefPackedBlock48 else coefPackedBlock49)))))) q

def coefCode (q s : Nat) : Nat := coefCodeRow q s / coefDen s % 4835703278458516698824704

def coefRow (q : Nat) : Nat → Int :=
  (if q / 20 < 25 then (if q / 20 < 12 then (if q / 20 < 6 then (if q / 20 < 3 then (if q / 20 < 1 then coefBlock0 else (if q / 20 < 2 then coefBlock1 else coefBlock2)) else (if q / 20 < 4 then coefBlock3 else (if q / 20 < 5 then coefBlock4 else coefBlock5))) else (if q / 20 < 9 then (if q / 20 < 7 then coefBlock6 else (if q / 20 < 8 then coefBlock7 else coefBlock8)) else (if q / 20 < 10 then coefBlock9 else (if q / 20 < 11 then coefBlock10 else coefBlock11)))) else (if q / 20 < 18 then (if q / 20 < 15 then (if q / 20 < 13 then coefBlock12 else (if q / 20 < 14 then coefBlock13 else coefBlock14)) else (if q / 20 < 16 then coefBlock15 else (if q / 20 < 17 then coefBlock16 else coefBlock17))) else (if q / 20 < 21 then (if q / 20 < 19 then coefBlock18 else (if q / 20 < 20 then coefBlock19 else coefBlock20)) else (if q / 20 < 23 then (if q / 20 < 22 then coefBlock21 else coefBlock22) else (if q / 20 < 24 then coefBlock23 else coefBlock24))))) else (if q / 20 < 37 then (if q / 20 < 31 then (if q / 20 < 28 then (if q / 20 < 26 then coefBlock25 else (if q / 20 < 27 then coefBlock26 else coefBlock27)) else (if q / 20 < 29 then coefBlock28 else (if q / 20 < 30 then coefBlock29 else coefBlock30))) else (if q / 20 < 34 then (if q / 20 < 32 then coefBlock31 else (if q / 20 < 33 then coefBlock32 else coefBlock33)) else (if q / 20 < 35 then coefBlock34 else (if q / 20 < 36 then coefBlock35 else coefBlock36)))) else (if q / 20 < 43 then (if q / 20 < 40 then (if q / 20 < 38 then coefBlock37 else (if q / 20 < 39 then coefBlock38 else coefBlock39)) else (if q / 20 < 41 then coefBlock40 else (if q / 20 < 42 then coefBlock41 else coefBlock42))) else (if q / 20 < 46 then (if q / 20 < 44 then coefBlock43 else (if q / 20 < 45 then coefBlock44 else coefBlock45)) else (if q / 20 < 48 then (if q / 20 < 47 then coefBlock46 else coefBlock47) else (if q / 20 < 49 then coefBlock48 else coefBlock49)))))) q

def coeff (q s : Nat) : Int := coefRow q s

end MaxrankRdzAsymptotics.Cert101010
