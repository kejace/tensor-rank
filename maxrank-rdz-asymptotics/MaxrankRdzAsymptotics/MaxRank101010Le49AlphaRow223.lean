module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized223 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204317052759232404908550 * (r2 col / rDen col % 65536) + 1183706559096482263183854 * (r492 col / rDen col % 65536) + 1223903625814503084226429 * (r983 col / rDen col % 65536))) + (1229024946494573238873556 * (r12 col / rDen col % 65536) + 1217210858252933788711303 * (r502 col / rDen col % 65536) + 1326228675490980854641836 * (r993 col / rDen col % 65536))) + (1438268458707802269175216 * (r22 col / rDen col % 65536) + 1106377844743860840275260 * (r512 col / rDen col % 65536) + 1125563136024678847126036 * (r1003 col / rDen col % 65536))) + (1192531567960901997796841 * (r32 col / rDen col % 65536) + 1145764513623722718540851 * (r522 col / rDen col % 65536) + 1236915023530858459061051 * (r1013 col / rDen col % 65536))) + (1201563536299953976173676 * (r42 col / rDen col % 65536) + 1197375534830341933411676 * (r532 col / rDen col % 65536) + 1235933237766345260372176 * (r1023 col / rDen col % 65536))) + (997518297123758846634433 * (r52 col / rDen col % 65536) + 1369088833909129294218814 * (r542 col / rDen col % 65536) + 1070546994564928753524990 * (r1033 col / rDen col % 65536))) + (1283721021469023117421389 * (r62 col / rDen col % 65536) + 1206483319783075792418034 * (r552 col / rDen col % 65536) + 1206434903260297874775530 * (r1043 col / rDen col % 65536))) + (1277839049897332159122001 * (r72 col / rDen col % 65536) + 1006279651224732333589466 * (r562 col / rDen col % 65536) + 1170517528658370180074746 * (r1053 col / rDen col % 65536))) + (1211806857684571901589664 * (r82 col / rDen col % 65536) + 1193632442299527036296184 * (r572 col / rDen col % 65536) + 1179864681796800167323840 * (r1063 col / rDen col % 65536))) + (1196303318712667026271138 * (r92 col / rDen col % 65536) + 1228265379296727103813450 * (r582 col / rDen col % 65536) + 1199255976343336830505213 * (r1073 col / rDen col % 65536))) + (1120804430782091067753826 * (r102 col / rDen col % 65536) + 1155400272837796077432121 * (r592 col / rDen col % 65536) + 1285863948147313281227746 * (r1083 col / rDen col % 65536))) + (1181072305071963961465744 * (r112 col / rDen col % 65536) + 1235630938189276658120840 * (r602 col / rDen col % 65536) + 1201145585922899260614784 * (r1093 col / rDen col % 65536))) + (1351993321163978358425106 * (r122 col / rDen col % 65536) + 1272619750930276885766416 * (r612 col / rDen col % 65536) + 1298106940150754647706824 * (r1103 col / rDen col % 65536))) + (1248908005021026564870576 * (r132 col / rDen col % 65536) + 1334704082801403945542916 * (r622 col / rDen col % 65536) + 1217768656377540489120176 * (r1113 col / rDen col % 65536))) + (1130303100750258922823560 * (r142 col / rDen col % 65536) + 1214293520794117771255126 * (r632 col / rDen col % 65536) + 1191846546097148795043376 * (r1123 col / rDen col % 65536))) + (1376265480827642438748334 * (r152 col / rDen col % 65536) + 1267114542650289130983220 * (r642 col / rDen col % 65536) + 1250804743095453309640678 * (r1133 col / rDen col % 65536))) + (1221344608264775963330200 * (r162 col / rDen col % 65536) + 1222896879436671907019008 * (r652 col / rDen col % 65536) + 1284329578631770113417824 * (r1143 col / rDen col % 65536))) + (1287645283615499843159654 * (r172 col / rDen col % 65536) + 1128873434277179263698788 * (r662 col / rDen col % 65536) + 1129611384272998244613062 * (r1153 col / rDen col % 65536))) + (1178518291466579099499187 * (r182 col / rDen col % 65536) + 1231025375540548107311164 * (r672 col / rDen col % 65536) + 955228237836990563208564 * (r1163 col / rDen col % 65536))) + (1234053751915386979154572 * (r192 col / rDen col % 65536) + 1201312751299275494301364 * (r682 col / rDen col % 65536) + 1164588944931046835728624 * (r1173 col / rDen col % 65536))) + (1229516930953765917383747 * (r202 col / rDen col % 65536) + 1163533599657264673515774 * (r692 col / rDen col % 65536) + 1195271040389909514408474 * (r1183 col / rDen col % 65536))) + (1275895973793061265278756 * (r212 col / rDen col % 65536) + 1325258063838405167209058 * (r702 col / rDen col % 65536) + 1417377101722080662580466 * (r1193 col / rDen col % 65536))) + (1244200062846244253291742 * (r222 col / rDen col % 65536) + 1247554064156363273197892 * (r712 col / rDen col % 65536) + 1395260678263057558276062 * (r1203 col / rDen col % 65536))) + (1109193141171405161245132 * (r232 col / rDen col % 65536) + 1158682342219377202722244 * (r722 col / rDen col % 65536) + 1384317973988498436475948 * (r1213 col / rDen col % 65536))) + (1294839338996032245980205 * (r242 col / rDen col % 65536) + 1166551920062547612945602 * (r732 col / rDen col % 65536) + 1072349971088336210487930 * (r1223 col / rDen col % 65536))) + (1005497888542391316418995 * (r252 col / rDen col % 65536) + 1079112249894451998594002 * (r742 col / rDen col % 65536) + 1261799502673218143869350 * (r1233 col / rDen col % 65536))) + (1206613227663325630861916 * (r262 col / rDen col % 65536) + 1337041277748131326171121 * (r752 col / rDen col % 65536) + 1197857166758114533832924 * (r1243 col / rDen col % 65536))) + (1045264429390298647314163 * (r272 col / rDen col % 65536) + 1194448057520121748051693 * (r762 col / rDen col % 65536) + 1242432774569456071545775 * (r1253 col / rDen col % 65536))) + (1065907211361103807048084 * (r282 col / rDen col % 65536) + 1166371106337778104312634 * (r772 col / rDen col % 65536) + 1300082505753638803861522 * (r1263 col / rDen col % 65536))) + (1219789335993403224102591 * (r292 col / rDen col % 65536) + 1177410440443328909447255 * (r782 col / rDen col % 65536) + 1207074642851020426876641 * (r1273 col / rDen col % 65536))) + (1235064219957169876590368 * (r302 col / rDen col % 65536) + 1195437008704122830196832 * (r792 col / rDen col % 65536) + 1167965332828594476279763 * (r1283 col / rDen col % 65536))) + (1010282215305015215584508 * (r312 col / rDen col % 65536) + 1353152740547089010032492 * (r802 col / rDen col % 65536) + 1111728478407837366778573 * (r1293 col / rDen col % 65536))) + (1183301276093058387532519 * (r322 col / rDen col % 65536) + 1173735334100716998531433 * (r812 col / rDen col % 65536) + 1345898188202016647276175 * (r1303 col / rDen col % 65536))) + (1225522160635602418490232 * (r332 col / rDen col % 65536) + 1176204142781983901468532 * (r822 col / rDen col % 65536) + 1162370599747013046151520 * (r1313 col / rDen col % 65536))) + (1209092977575888885263188 * (r342 col / rDen col % 65536) + 1250058364057689579470848 * (r832 col / rDen col % 65536) + 1209796092704727044116480 * (r1323 col / rDen col % 65536))) + (1282504309702443537311866 * (r352 col / rDen col % 65536) + 1241334095947327855001446 * (r842 col / rDen col % 65536) + 1239482823475246709465884 * (r1333 col / rDen col % 65536))) + (1184015212936172025777312 * (r362 col / rDen col % 65536) + 1217935796067898130216938 * (r852 col / rDen col % 65536) + 1177938825206892254702608 * (r1343 col / rDen col % 65536))) + (1236509382765487479923344 * (r372 col / rDen col % 65536) + 1243525488631443187812344 * (r862 col / rDen col % 65536) + 1400762922908175586203520 * (r1353 col / rDen col % 65536))) + (1210996775775964179606712 * (r382 col / rDen col % 65536) + 1184462991648338393881064 * (r872 col / rDen col % 65536) + 1205855867766516634520179 * (r1363 col / rDen col % 65536))) + (1226632142849692061674706 * (r392 col / rDen col % 65536) + 1227626014577463065399251 * (r882 col / rDen col % 65536) + 1224654141675048447337366 * (r1373 col / rDen col % 65536))) + (1259617518343598979826614 * (r402 col / rDen col % 65536) + 1209992407514999244561008 * (r892 col / rDen col % 65536) + 1209256566579476934514920 * (r1383 col / rDen col % 65536))) + (1168764252025260505072120 * (r412 col / rDen col % 65536) + 1122367317670715873875552 * (r902 col / rDen col % 65536) + 1294028573183472681282000 * (r1393 col / rDen col % 65536))) + (1236043982108009002484992 * (r422 col / rDen col % 65536) + 1272732821327445706868440 * (r912 col / rDen col % 65536) + 1452225701561389023510400 * (r1403 col / rDen col % 65536))) + (1021681941958064070453401 * (r432 col / rDen col % 65536) + 1301596137889542583372007 * (r922 col / rDen col % 65536) + 1092533703713253815942951 * (r1413 col / rDen col % 65536))) + (1204322615524040574550048 * (r442 col / rDen col % 65536) + 1202469470712795222668662 * (r932 col / rDen col % 65536) + 1216303559390833639598128 * (r1423 col / rDen col % 65536))) + (1204897380560396069353984 * (r452 col / rDen col % 65536) + 1074035842946242318824606 * (r942 col / rDen col % 65536) + 1221083894582182813831936 * (r1433 col / rDen col % 65536))) + (1212948377248778607220973 * (r462 col / rDen col % 65536) + 1177686170694903215176322 * (r952 col / rDen col % 65536) + 1204359057063818562466778 * (r1443 col / rDen col % 65536))) + (1219783380571972735772786 * (r472 col / rDen col % 65536) + 1386703226214191954829316 * (r962 col / rDen col % 65536) + 1214041528555021910038162 * (r1453 col / rDen col % 65536))) + (1122479178406203751176836 * (r482 col / rDen col % 65536) + 1159814593811908050956524 * (r972 col / rDen col % 65536) + 1219591604801164879944496 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178218028269709854143120246 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r2 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r12 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r22 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r32 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r42 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r52 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r62 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r72 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r82 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r92 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r102 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r112 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r122 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r132 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r142 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r152 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r162 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r172 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r182 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r192 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r202 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r212 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r222 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r232 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r242 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r252 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r262 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r272 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r282 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r292 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r302 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r312 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r322 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r332 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r342 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r352 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r362 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r372 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r382 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r392 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r402 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r412 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r422 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r432 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r442 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r452 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r462 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r472 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r482 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_223 (col : Nat) : specialized223 col = jrNat 223 col := by
  rfl

def alphaSpecial223 (b : Nat) : Nat :=
  sumNat (fun j => (specialized223 (20*b+j) - if 223 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_223 (b : Nat) : alphaPart 223 b = alphaSpecial223 b := by
  unfold alphaPart alphaSpecial223
  simp only [specialized_correct_223]

theorem alpha_part_223_0 : alphaPart 223 0 = 4356850462646999983672980 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_1 : alphaPart 223 1 = 7318678026950158351638365 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_2 : alphaPart 223 2 = 5264711609683955498799256 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_3 : alphaPart 223 3 = 5109690454358020776445590 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_4 : alphaPart 223 4 = 4497295059687898441864320 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_5 : alphaPart 223 5 = 5730247960932810080968348 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_6 : alphaPart 223 6 = 4710660195488607403030983 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_7 : alphaPart 223 7 = 5192015486311919024589858 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_8 : alphaPart 223 8 = 5173932385164621248593765 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_9 : alphaPart 223 9 = 3375491129860103738680460 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_10 : alphaPart 223 10 = 3302797142281898317331292 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_11 : alphaPart 223 11 = 3418630997009956232301445 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_12 : alphaPart 223 12 = 4067693650705386427343047 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_13 : alphaPart 223 13 = 3076127142406819810823567 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_14 : alphaPart 223 14 = 4567406014009112040652986 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_15 : alphaPart 223 15 = 6450322062274395733143991 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_16 : alphaPart 223 16 = 5992701555125153979247729 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_17 : alphaPart 223 17 = 6441449041830157380117491 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_18 : alphaPart 223 18 = 5697836490937354833481934 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_19 : alphaPart 223 19 = 6118816260666904025331241 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_20 : alphaPart 223 20 = 4345106069772628095489463 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_21 : alphaPart 223 21 = 4878453900918962345683938 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_22 : alphaPart 223 22 = 4703992766372262775232688 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_23 : alphaPart 223 23 = 4339609212181068683780877 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_24 : alphaPart 223 24 = 5024229282229053732249684 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_25 : alphaPart 223 25 = 4643850325240895008441402 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_26 : alphaPart 223 26 = 4502419588135188986891464 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_27 : alphaPart 223 27 = 4801947281409164852245120 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_28 : alphaPart 223 28 = 4618047374800265843026529 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_29 : alphaPart 223 29 = 5693803897542126116633331 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_30 : alphaPart 223 30 = 5646106499274100810912364 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_31 : alphaPart 223 31 = 4549992951455348158582892 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_32 : alphaPart 223 32 = 5748760655319717254225144 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_33 : alphaPart 223 33 = 6636615303826786819403369 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_34 : alphaPart 223 34 = 3995798530033147623996213 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_35 : alphaPart 223 35 = 4496985500507879930149361 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_36 : alphaPart 223 36 = 4192170450040554345436882 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_37 : alphaPart 223 37 = 4997617710888753796624733 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_38 : alphaPart 223 38 = 5094298887288120231867270 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_39 : alphaPart 223 39 = 4882733066541820626711179 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_40 : alphaPart 223 40 = 3120571918988383062593153 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_41 : alphaPart 223 41 = 5302485291679689122599459 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_42 : alphaPart 223 42 = 5338205203449019752992589 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_43 : alphaPart 223 43 = 3432535353356653291081855 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_44 : alphaPart 223 44 = 7067893979891157255038270 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_45 : alphaPart 223 45 = 3927455923449562816178984 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_46 : alphaPart 223 46 = 4460019315545475266694549 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_47 : alphaPart 223 47 = 5697279963413567301451266 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_48 : alphaPart 223 48 = 4347399139588701859942340 := by
  rw [alpha_special_eq_223]
  decide +kernel
theorem alpha_part_223_49 : alphaPart 223 49 = 4901061671341618478483622 := by
  rw [alpha_special_eq_223]
  decide +kernel

def alphaValues223 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4356850462646999983672980 else (if b < 2 then 7318678026950158351638365 else 5264711609683955498799256)) else (if b < 4 then 5109690454358020776445590 else (if b < 5 then 4497295059687898441864320 else 5730247960932810080968348))) else (if b < 9 then (if b < 7 then 4710660195488607403030983 else (if b < 8 then 5192015486311919024589858 else 5173932385164621248593765)) else (if b < 10 then 3375491129860103738680460 else (if b < 11 then 3302797142281898317331292 else 3418630997009956232301445)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4067693650705386427343047 else (if b < 14 then 3076127142406819810823567 else 4567406014009112040652986)) else (if b < 16 then 6450322062274395733143991 else (if b < 17 then 5992701555125153979247729 else 6441449041830157380117491))) else (if b < 21 then (if b < 19 then 5697836490937354833481934 else (if b < 20 then 6118816260666904025331241 else 4345106069772628095489463)) else (if b < 23 then (if b < 22 then 4878453900918962345683938 else 4703992766372262775232688) else (if b < 24 then 4339609212181068683780877 else 5024229282229053732249684))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4643850325240895008441402 else (if b < 27 then 4502419588135188986891464 else 4801947281409164852245120)) else (if b < 29 then 4618047374800265843026529 else (if b < 30 then 5693803897542126116633331 else 5646106499274100810912364))) else (if b < 34 then (if b < 32 then 4549992951455348158582892 else (if b < 33 then 5748760655319717254225144 else 6636615303826786819403369)) else (if b < 35 then 3995798530033147623996213 else (if b < 36 then 4496985500507879930149361 else 4192170450040554345436882)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4997617710888753796624733 else (if b < 39 then 5094298887288120231867270 else 4882733066541820626711179)) else (if b < 41 then 3120571918988383062593153 else (if b < 42 then 5302485291679689122599459 else 5338205203449019752992589))) else (if b < 46 then (if b < 44 then 3432535353356653291081855 else (if b < 45 then 7067893979891157255038270 else 3927455923449562816178984)) else (if b < 48 then (if b < 47 then 4460019315545475266694549 else 5697279963413567301451266) else (if b < 49 then 4347399139588701859942340 else 4901061671341618478483622))))))

theorem alpha_row_223 : alphaRow 223 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 223 380000000000000000000000000 alphaValues223
  · intro b
    fin_cases b
    · exact alpha_part_223_0
    · exact alpha_part_223_1
    · exact alpha_part_223_2
    · exact alpha_part_223_3
    · exact alpha_part_223_4
    · exact alpha_part_223_5
    · exact alpha_part_223_6
    · exact alpha_part_223_7
    · exact alpha_part_223_8
    · exact alpha_part_223_9
    · exact alpha_part_223_10
    · exact alpha_part_223_11
    · exact alpha_part_223_12
    · exact alpha_part_223_13
    · exact alpha_part_223_14
    · exact alpha_part_223_15
    · exact alpha_part_223_16
    · exact alpha_part_223_17
    · exact alpha_part_223_18
    · exact alpha_part_223_19
    · exact alpha_part_223_20
    · exact alpha_part_223_21
    · exact alpha_part_223_22
    · exact alpha_part_223_23
    · exact alpha_part_223_24
    · exact alpha_part_223_25
    · exact alpha_part_223_26
    · exact alpha_part_223_27
    · exact alpha_part_223_28
    · exact alpha_part_223_29
    · exact alpha_part_223_30
    · exact alpha_part_223_31
    · exact alpha_part_223_32
    · exact alpha_part_223_33
    · exact alpha_part_223_34
    · exact alpha_part_223_35
    · exact alpha_part_223_36
    · exact alpha_part_223_37
    · exact alpha_part_223_38
    · exact alpha_part_223_39
    · exact alpha_part_223_40
    · exact alpha_part_223_41
    · exact alpha_part_223_42
    · exact alpha_part_223_43
    · exact alpha_part_223_44
    · exact alpha_part_223_45
    · exact alpha_part_223_46
    · exact alpha_part_223_47
    · exact alpha_part_223_48
    · exact alpha_part_223_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
