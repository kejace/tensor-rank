module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
public import MaxrankRdzAsymptotics.MaxRank101010Le49SpecialSpot
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def valuesSpot (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5763206809822362327488550 else (if b < 2 then 7979649384899990644634467 else 7148107162411468104304882)) else (if b < 4 then 5407782278007842116297437 else (if b < 5 then 5859327984946825226498366 else 6487875362864192798553932))) else (if b < 9 then (if b < 7 then 6722495576883218684272526 else (if b < 8 then 4839018671908771883451303 else 6703461556015561531279399)) else (if b < 10 then 6814913716776646839964844 else (if b < 11 then 4937296937271952559588749 else 5680037236736207183814704)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6681685114073687576259567 else (if b < 14 then 7649649965688867354118036 else 4688197421827383043370501)) else (if b < 16 then 6476078979319890469119630 else (if b < 17 then 4734789928934081416378209 else 6422999996710450196884620))) else (if b < 21 then (if b < 19 then 4298907722869926342847564 else (if b < 20 then 6881001689063051758142414 else 5191237889508934004527587)) else (if b < 23 then (if b < 22 then 5109391497373385305532602 else 6021758480950040544496846) else (if b < 24 then 6987625825343660427338308 else 6450416141497070246249578))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6291788292839277584899723 else (if b < 27 then 5426482878942552895508472 else 7408298363382203575718057)) else (if b < 29 then 7090337562882120375308411 else (if b < 30 then 7176116122365320447901967 else 3884157167560375916313244))) else (if b < 34 then (if b < 32 then 7533402753863957540373961 else (if b < 33 then 5237718259720621206683009 else 3233786365178589195237680)) else (if b < 35 then 5876915491483204317551633 else (if b < 36 then 6549012885930380902456519 else 3813317905803358140561212)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5859921404382686353446177 else (if b < 39 then 6091423890775425488049920 else 4343205782559700957007154)) else (if b < 41 then 5590397308662620641001135 else (if b < 42 then 6336881542449302900213419 else 5102384154597200862854392))) else (if b < 46 then (if b < 44 then 5249060667051938284195024 else (if b < 45 then 6024511483023206467352410 else 6192109475410437701361445)) else (if b < 48 then (if b < 47 then 5529874783141815169275350 else 5390872391769611414700460) else (if b < 49 then 6060010650386957947733928 else 9155592441909067215513884))))))

theorem row_bound_abstract_spot : alphaRow 0 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 0 380000000000000000000000000 valuesSpot
  · intro b
    fin_cases b
    · exact special_spot
    · exact special_part_1
    · exact special_part_2
    · exact special_part_3
    · exact special_part_4
    · exact special_part_5
    · exact special_part_6
    · exact special_part_7
    · exact special_part_8
    · exact special_part_9
    · exact special_part_10
    · exact special_part_11
    · exact special_part_12
    · exact special_part_13
    · exact special_part_14
    · exact special_part_15
    · exact special_part_16
    · exact special_part_17
    · exact special_part_18
    · exact special_part_19
    · exact special_part_20
    · exact special_part_21
    · exact special_part_22
    · exact special_part_23
    · exact special_part_24
    · exact special_part_25
    · exact special_part_26
    · exact special_part_27
    · exact special_part_28
    · exact special_part_29
    · exact special_part_30
    · exact special_part_31
    · exact special_part_32
    · exact special_part_33
    · exact special_part_34
    · exact special_part_35
    · exact special_part_36
    · exact special_part_37
    · exact special_part_38
    · exact special_part_39
    · exact special_part_40
    · exact special_part_41
    · exact special_part_42
    · exact special_part_43
    · exact special_part_44
    · exact special_part_45
    · exact special_part_46
    · exact special_part_47
    · exact special_part_48
    · exact special_part_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
