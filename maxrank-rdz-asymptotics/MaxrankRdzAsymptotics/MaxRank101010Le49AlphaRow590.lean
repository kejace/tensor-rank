module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized590 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1074687362689651683363880 * (r5 col / rDen col % 65536) + 1279809058518494661047408 * (r499 col / rDen col % 65536) + 1061965340028420616148614 * (r980 col / rDen col % 65536))) + (1237080431082594730388872 * (r15 col / rDen col % 65536) + 1221703992967556643302164 * (r509 col / rDen col % 65536) + 1231309553091293142535208 * (r990 col / rDen col % 65536))) + (1203497936385997329758902 * (r25 col / rDen col % 65536) + 1190439885830070412263757 * (r519 col / rDen col % 65536) + 1248641036654934512427982 * (r1000 col / rDen col % 65536))) + (1293747995027736039931024 * (r35 col / rDen col % 65536) + 1158935599109057742197185 * (r529 col / rDen col % 65536) + 1188249207851673119697808 * (r1010 col / rDen col % 65536))) + (1196793800485789231143377 * (r45 col / rDen col % 65536) + 1188452677628906035759507 * (r539 col / rDen col % 65536) + 1223272173283671197594875 * (r1020 col / rDen col % 65536))) + (1213937468597506406197031 * (r55 col / rDen col % 65536) + 1248599591099580489677476 * (r549 col / rDen col % 65536) + 1244342314292238063784636 * (r1030 col / rDen col % 65536))) + (1091743135780163864682603 * (r65 col / rDen col % 65536) + 1153043046226173496817939 * (r559 col / rDen col % 65536) + 1399741453867763352189945 * (r1040 col / rDen col % 65536))) + (1270295242049967450264430 * (r75 col / rDen col % 65536) + 1273882112278779858670976 * (r569 col / rDen col % 65536) + 1565796845470635475245376 * (r1050 col / rDen col % 65536))) + (1342431682021364384943961 * (r85 col / rDen col % 65536) + 1280668985855585712549256 * (r579 col / rDen col % 65536) + 1328920920227376967816264 * (r1060 col / rDen col % 65536))) + (1232576630001076825118608 * (r95 col / rDen col % 65536) + 1206936478188043469952496 * (r589 col / rDen col % 65536) + 1202551878195876768960991 * (r1070 col / rDen col % 65536))) + (1273478970071446080059240 * (r105 col / rDen col % 65536) + 1172795920127755818949856 * (r599 col / rDen col % 65536) + 1128293151781885723441856 * (r1080 col / rDen col % 65536))) + (1202705311163939736723371 * (r115 col / rDen col % 65536) + 1152369908235564289785811 * (r609 col / rDen col % 65536) + 1229484225423067994499193 * (r1090 col / rDen col % 65536))) + (1185009870408785537827281 * (r125 col / rDen col % 65536) + 1195930552005223654602011 * (r619 col / rDen col % 65536) + 1220330182519820638155579 * (r1100 col / rDen col % 65536))) + (1350994427260437668193692 * (r135 col / rDen col % 65536) + 1287252891215818023565485 * (r629 col / rDen col % 65536) + 1377422910840399292612812 * (r1110 col / rDen col % 65536))) + (1331394264006477154773790 * (r145 col / rDen col % 65536) + 1135668168572910463633414 * (r639 col / rDen col % 65536) + 1167036475575594566380029 * (r1120 col / rDen col % 65536))) + (1259358620237119734185444 * (r155 col / rDen col % 65536) + 1321174661527555409986784 * (r649 col / rDen col % 65536) + 1436349772075058540263352 * (r1130 col / rDen col % 65536))) + (1217181938858304988009072 * (r165 col / rDen col % 65536) + 1316615740638096201458800 * (r659 col / rDen col % 65536) + 1224551096709414833878592 * (r1140 col / rDen col % 65536))) + (1215427806701437780139492 * (r175 col / rDen col % 65536) + 1204135360856056848487864 * (r669 col / rDen col % 65536) + 1200523393185532350638584 * (r1150 col / rDen col % 65536))) + (1198267179931050937609372 * (r185 col / rDen col % 65536) + 1054948941240693992652877 * (r679 col / rDen col % 65536) + 1214916205261689774399980 * (r1160 col / rDen col % 65536))) + (1468876632757554840462886 * (r195 col / rDen col % 65536) + 1227224126516382206068294 * (r689 col / rDen col % 65536) + 1229093385384344842666756 * (r1170 col / rDen col % 65536))) + (1195093381211425618815433 * (r205 col / rDen col % 65536) + 1208446664169901755220690 * (r699 col / rDen col % 65536) + 1211061046611061399359154 * (r1180 col / rDen col % 65536))) + (1195129802920149726754409 * (r215 col / rDen col % 65536) + 975804210012594099734689 * (r709 col / rDen col % 65536) + 1215137054751909593139697 * (r1190 col / rDen col % 65536))) + (1232317164476884361104044 * (r225 col / rDen col % 65536) + 1189319613135551681052822 * (r719 col / rDen col % 65536) + 1190819306081426742364424 * (r1200 col / rDen col % 65536))) + (1274994062584615784816632 * (r235 col / rDen col % 65536) + 1258243936687065582684048 * (r729 col / rDen col % 65536) + 1259949659897389164941518 * (r1210 col / rDen col % 65536))) + (1217252194070945323445470 * (r245 col / rDen col % 65536) + 1120337726910520636169836 * (r739 col / rDen col % 65536) + 1194803120078408626623336 * (r1220 col / rDen col % 65536))) + (1133986674603106646048371 * (r255 col / rDen col % 65536) + 1280868388225801045826089 * (r749 col / rDen col % 65536) + 815500672323783497735611 * (r1230 col / rDen col % 65536))) + (1261293796781388566819604 * (r265 col / rDen col % 65536) + 1208709031631761353821164 * (r759 col / rDen col % 65536) + 1208010798313007911944175 * (r1240 col / rDen col % 65536))) + (1235233985600565982243138 * (r275 col / rDen col % 65536) + 1171499455230046582691710 * (r769 col / rDen col % 65536) + 1147302304617606310901308 * (r1250 col / rDen col % 65536))) + (1274985024167267921781091 * (r285 col / rDen col % 65536) + 1139746443421043302353371 * (r779 col / rDen col % 65536) + 1134275280223427656892929 * (r1260 col / rDen col % 65536))) + (1206133883328390643518329 * (r295 col / rDen col % 65536) + 1201218834812133520220730 * (r789 col / rDen col % 65536) + 1218457382890304360995818 * (r1270 col / rDen col % 65536))) + (1454599135160140670426867 * (r305 col / rDen col % 65536) + 1199484885541073086088209 * (r799 col / rDen col % 65536) + 1202111335583151654988963 * (r1280 col / rDen col % 65536))) + (1211399179612170565443397 * (r315 col / rDen col % 65536) + 1223056984149444311203063 * (r809 col / rDen col % 65536) + 1261684147151529176489059 * (r1290 col / rDen col % 65536))) + (1179578428000734334444312 * (r325 col / rDen col % 65536) + 1239357998987724897852154 * (r819 col / rDen col % 65536) + 1187128083491975602767964 * (r1300 col / rDen col % 65536))) + (1316748766769196494802971 * (r335 col / rDen col % 65536) + 1160486730799307815681932 * (r829 col / rDen col % 65536) + 1188547664868644759456196 * (r1310 col / rDen col % 65536))) + (1244717337399847926291141 * (r345 col / rDen col % 65536) + 1307524528200002965080758 * (r839 col / rDen col % 65536) + 1254419025968442416715006 * (r1320 col / rDen col % 65536))) + (1141449888986005210188026 * (r355 col / rDen col % 65536) + 1162335308369281881960366 * (r849 col / rDen col % 65536) + 1382531573011631612952051 * (r1330 col / rDen col % 65536))) + (1216188381136231734456320 * (r365 col / rDen col % 65536) + 1210356269114891916835584 * (r859 col / rDen col % 65536) + 1217909757171414874026048 * (r1340 col / rDen col % 65536))) + (1144480488448408041165725 * (r375 col / rDen col % 65536) + 1059684317856607958442507 * (r869 col / rDen col % 65536) + 1232986519625391636583695 * (r1350 col / rDen col % 65536))) + (1152402229250311784563984 * (r385 col / rDen col % 65536) + 1302141979552966112026990 * (r879 col / rDen col % 65536) + 1195643019937960838401504 * (r1360 col / rDen col % 65536))) + (1319234631514950935944732 * (r395 col / rDen col % 65536) + 1094435152854687630641524 * (r889 col / rDen col % 65536) + 1182912824668964667477619 * (r1370 col / rDen col % 65536))) + (1143679487777106743088980 * (r405 col / rDen col % 65536) + 1241950484145298008393771 * (r899 col / rDen col % 65536) + 1029604362082052047693596 * (r1380 col / rDen col % 65536))) + (1208368223764271967606880 * (r415 col / rDen col % 65536) + 1202779488047217252489248 * (r909 col / rDen col % 65536) + 1213384112107798290986803 * (r1390 col / rDen col % 65536))) + (1203164173790818964460325 * (r425 col / rDen col % 65536) + 1000508049051236557875566 * (r919 col / rDen col % 65536) + 1211341687201611933940486 * (r1400 col / rDen col % 65536))) + (1202601208744718154705316 * (r435 col / rDen col % 65536) + 1229851538547415462906486 * (r929 col / rDen col % 65536) + 1124951734411258537153990 * (r1410 col / rDen col % 65536))) + (1236474706674234905277793 * (r445 col / rDen col % 65536) + 1209204301543382313561460 * (r939 col / rDen col % 65536) + 1209157445876554270337428 * (r1420 col / rDen col % 65536))) + (1067854036929876930760863 * (r455 col / rDen col % 65536) + 1212765080960024424099785 * (r949 col / rDen col % 65536) + 1203291778498442537079039 * (r1430 col / rDen col % 65536))) + (1202038681572450179011714 * (r465 col / rDen col % 65536) + 1202164952684943121330423 * (r959 col / rDen col % 65536) + 1213570646096287812385822 * (r1440 col / rDen col % 65536))) + (1157718379001661019921613 * (r475 col / rDen col % 65536) + 1236386607804457647582741 * (r969 col / rDen col % 65536) + 1003523691434699837910081 * (r1450 col / rDen col % 65536))) + (1171559685547169067877920 * (r485 col / rDen col % 65536) + 1032257900801595983234460 * (r979 col / rDen col % 65536) + 1311018487648010565260000 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178155504331574573058895016 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r499 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r509 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r519 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r529 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r539 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r549 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r559 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r569 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r579 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r589 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r599 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r609 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r619 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r629 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r639 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r649 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r659 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r669 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r679 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r689 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r699 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r709 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r719 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r729 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r739 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r749 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r759 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r769 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r779 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r789 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r799 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r809 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r819 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r829 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r839 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r849 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r859 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r869 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r879 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r889 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r899 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r909 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r919 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r929 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r939 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r949 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r959 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r969 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r979 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_590 (col : Nat) : specialized590 col = jrNat 590 col := by
  rfl

def alphaSpecial590 (b : Nat) : Nat :=
  sumNat (fun j => (specialized590 (20*b+j) - if 590 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_590 (b : Nat) : alphaPart 590 b = alphaSpecial590 b := by
  unfold alphaPart alphaSpecial590
  simp only [specialized_correct_590]

theorem alpha_part_590_0 : alphaPart 590 0 = 4841764237743961218701891 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_1 : alphaPart 590 1 = 5978199761326751095858563 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_2 : alphaPart 590 2 = 3872719772678682353118603 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_3 : alphaPart 590 3 = 4142403582611005109455020 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_4 : alphaPart 590 4 = 5611469546264464099171378 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_5 : alphaPart 590 5 = 6695302840708805022558205 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_6 : alphaPart 590 6 = 5198320992594026377549008 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_7 : alphaPart 590 7 = 5706096302801186558579058 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_8 : alphaPart 590 8 = 4116310920891227244722701 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_9 : alphaPart 590 9 = 4596932466154843594240080 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_10 : alphaPart 590 10 = 3914067626884945988247463 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_11 : alphaPart 590 11 = 3675437191056370243295328 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_12 : alphaPart 590 12 = 5400357917947906319544317 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_13 : alphaPart 590 13 = 5401711802477746641895931 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_14 : alphaPart 590 14 = 5211744386851114999336223 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_15 : alphaPart 590 15 = 4165802943420689097161210 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_16 : alphaPart 590 16 = 4517035267849483172999705 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_17 : alphaPart 590 17 = 6457396580204994060708046 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_18 : alphaPart 590 18 = 4866302002769786027171411 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_19 : alphaPart 590 19 = 3997026838703901096584165 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_20 : alphaPart 590 20 = 5441754911652815955546033 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_21 : alphaPart 590 21 = 3881206925253863051429919 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_22 : alphaPart 590 22 = 4518671479315030029883593 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_23 : alphaPart 590 23 = 5308311427621318013631987 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_24 : alphaPart 590 24 = 4485390198158608702301037 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_25 : alphaPart 590 25 = 6207343664129956560746968 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_26 : alphaPart 590 26 = 4356242723003555083265908 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_27 : alphaPart 590 27 = 5375575249655167599072949 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_28 : alphaPart 590 28 = 5348822443435855681633705 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_29 : alphaPart 590 29 = 6146779412509594072422761 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_30 : alphaPart 590 30 = 4506509304445765016130092 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_31 : alphaPart 590 31 = 4315719334490284573972293 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_32 : alphaPart 590 32 = 4139100939141516593736928 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_33 : alphaPart 590 33 = 6370766366583914451043969 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_34 : alphaPart 590 34 = 3613980594743187316118975 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_35 : alphaPart 590 35 = 4683975750874308689047162 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_36 : alphaPart 590 36 = 4457808892498902887098165 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_37 : alphaPart 590 37 = 4128286952519014759955288 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_38 : alphaPart 590 38 = 4843207226690545400709621 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_39 : alphaPart 590 39 = 4697140274777518769676425 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_40 : alphaPart 590 40 = 4245795818951440527769965 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_41 : alphaPart 590 41 = 5720391206452002376742069 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_42 : alphaPart 590 42 = 3929427144008133642092130 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_43 : alphaPart 590 43 = 4533561068487352002648250 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_44 : alphaPart 590 44 = 4267603152141155877900246 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_45 : alphaPart 590 45 = 6092771812929866933923132 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_46 : alphaPart 590 46 = 5257225631936474726739122 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_47 : alphaPart 590 47 = 3788816079359019368113587 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_48 : alphaPart 590 48 = 5240730479092712465325577 := by
  rw [alpha_special_eq_590]
  decide +kernel
theorem alpha_part_590_49 : alphaPart 590 49 = 5422109237307794856730897 := by
  rw [alpha_special_eq_590]
  decide +kernel

def alphaValues590 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4841764237743961218701891 else (if b < 2 then 5978199761326751095858563 else 3872719772678682353118603)) else (if b < 4 then 4142403582611005109455020 else (if b < 5 then 5611469546264464099171378 else 6695302840708805022558205))) else (if b < 9 then (if b < 7 then 5198320992594026377549008 else (if b < 8 then 5706096302801186558579058 else 4116310920891227244722701)) else (if b < 10 then 4596932466154843594240080 else (if b < 11 then 3914067626884945988247463 else 3675437191056370243295328)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5400357917947906319544317 else (if b < 14 then 5401711802477746641895931 else 5211744386851114999336223)) else (if b < 16 then 4165802943420689097161210 else (if b < 17 then 4517035267849483172999705 else 6457396580204994060708046))) else (if b < 21 then (if b < 19 then 4866302002769786027171411 else (if b < 20 then 3997026838703901096584165 else 5441754911652815955546033)) else (if b < 23 then (if b < 22 then 3881206925253863051429919 else 4518671479315030029883593) else (if b < 24 then 5308311427621318013631987 else 4485390198158608702301037))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6207343664129956560746968 else (if b < 27 then 4356242723003555083265908 else 5375575249655167599072949)) else (if b < 29 then 5348822443435855681633705 else (if b < 30 then 6146779412509594072422761 else 4506509304445765016130092))) else (if b < 34 then (if b < 32 then 4315719334490284573972293 else (if b < 33 then 4139100939141516593736928 else 6370766366583914451043969)) else (if b < 35 then 3613980594743187316118975 else (if b < 36 then 4683975750874308689047162 else 4457808892498902887098165)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4128286952519014759955288 else (if b < 39 then 4843207226690545400709621 else 4697140274777518769676425)) else (if b < 41 then 4245795818951440527769965 else (if b < 42 then 5720391206452002376742069 else 3929427144008133642092130))) else (if b < 46 then (if b < 44 then 4533561068487352002648250 else (if b < 45 then 4267603152141155877900246 else 6092771812929866933923132)) else (if b < 48 then (if b < 47 then 5257225631936474726739122 else 3788816079359019368113587) else (if b < 49 then 5240730479092712465325577 else 5422109237307794856730897))))))

theorem alpha_row_590 : alphaRow 590 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 590 380000000000000000000000000 alphaValues590
  · intro b
    fin_cases b
    · exact alpha_part_590_0
    · exact alpha_part_590_1
    · exact alpha_part_590_2
    · exact alpha_part_590_3
    · exact alpha_part_590_4
    · exact alpha_part_590_5
    · exact alpha_part_590_6
    · exact alpha_part_590_7
    · exact alpha_part_590_8
    · exact alpha_part_590_9
    · exact alpha_part_590_10
    · exact alpha_part_590_11
    · exact alpha_part_590_12
    · exact alpha_part_590_13
    · exact alpha_part_590_14
    · exact alpha_part_590_15
    · exact alpha_part_590_16
    · exact alpha_part_590_17
    · exact alpha_part_590_18
    · exact alpha_part_590_19
    · exact alpha_part_590_20
    · exact alpha_part_590_21
    · exact alpha_part_590_22
    · exact alpha_part_590_23
    · exact alpha_part_590_24
    · exact alpha_part_590_25
    · exact alpha_part_590_26
    · exact alpha_part_590_27
    · exact alpha_part_590_28
    · exact alpha_part_590_29
    · exact alpha_part_590_30
    · exact alpha_part_590_31
    · exact alpha_part_590_32
    · exact alpha_part_590_33
    · exact alpha_part_590_34
    · exact alpha_part_590_35
    · exact alpha_part_590_36
    · exact alpha_part_590_37
    · exact alpha_part_590_38
    · exact alpha_part_590_39
    · exact alpha_part_590_40
    · exact alpha_part_590_41
    · exact alpha_part_590_42
    · exact alpha_part_590_43
    · exact alpha_part_590_44
    · exact alpha_part_590_45
    · exact alpha_part_590_46
    · exact alpha_part_590_47
    · exact alpha_part_590_48
    · exact alpha_part_590_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
