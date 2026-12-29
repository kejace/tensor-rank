module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized462 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1308161763676907450051956 * (r4 col / rDen col % 65536) + 1253586224408928461049041 * (r496 col / rDen col % 65536) + 1292812831727597471003476 * (r982 col / rDen col % 65536))) + (1224323122124130630236541 * (r14 col / rDen col % 65536) + 1039742296930383728816761 * (r506 col / rDen col % 65536) + 1193270181149102901801877 * (r992 col / rDen col % 65536))) + (1158653995206430610887983 * (r24 col / rDen col % 65536) + 1262904131398415792897464 * (r516 col / rDen col % 65536) + 1161769849539735414628360 * (r1002 col / rDen col % 65536))) + (1225413492881767901409470 * (r34 col / rDen col % 65536) + 1196399123305918112997926 * (r526 col / rDen col % 65536) + 1135060323989091510556301 * (r1012 col / rDen col % 65536))) + (1096355062252214012368894 * (r44 col / rDen col % 65536) + 1168799359703057328400438 * (r536 col / rDen col % 65536) + 1241789064990744235423445 * (r1022 col / rDen col % 65536))) + (1074667040773610229045568 * (r54 col / rDen col % 65536) + 1289251171752799709583748 * (r546 col / rDen col % 65536) + 1128098561706156483121360 * (r1032 col / rDen col % 65536))) + (1259173380687814127762774 * (r64 col / rDen col % 65536) + 1159184756671907270610568 * (r556 col / rDen col % 65536) + 1152412978506660847089292 * (r1042 col / rDen col % 65536))) + (1237540258274681121431936 * (r74 col / rDen col % 65536) + 1205615971423311640504768 * (r566 col / rDen col % 65536) + 1208029122706409606151946 * (r1052 col / rDen col % 65536))) + (1095022394950390125389516 * (r84 col / rDen col % 65536) + 1236603297452693152859778 * (r576 col / rDen col % 65536) + 1157340903258203700853446 * (r1062 col / rDen col % 65536))) + (1259275897463390156170423 * (r94 col / rDen col % 65536) + 1466062047183466615373134 * (r586 col / rDen col % 65536) + 1254851300525767774059442 * (r1072 col / rDen col % 65536))) + (1326903965901974625262024 * (r104 col / rDen col % 65536) + 1343024797973130880792384 * (r596 col / rDen col % 65536) + 1368527882937986756621992 * (r1082 col / rDen col % 65536))) + (1156067696868279013064038 * (r114 col / rDen col % 65536) + 1253054294099428990270924 * (r606 col / rDen col % 65536) + 1183363493769315176055112 * (r1092 col / rDen col % 65536))) + (1278705366660206957552287 * (r124 col / rDen col % 65536) + 1329675367142262921910467 * (r616 col / rDen col % 65536) + 1296564030730676993305717 * (r1102 col / rDen col % 65536))) + (1150350590579863036274088 * (r134 col / rDen col % 65536) + 1272955426442072629782700 * (r626 col / rDen col % 65536) + 1023900092608724588959438 * (r1112 col / rDen col % 65536))) + (1176373720770884612530992 * (r144 col / rDen col % 65536) + 1334559440667734559341176 * (r636 col / rDen col % 65536) + 1187791122095592148691176 * (r1122 col / rDen col % 65536))) + (1254946774364017034443672 * (r154 col / rDen col % 65536) + 1223231063578614475659054 * (r646 col / rDen col % 65536) + 1308204986914197680123344 * (r1132 col / rDen col % 65536))) + (1246322927900770374720775 * (r164 col / rDen col % 65536) + 1202600171803193766466100 * (r656 col / rDen col % 65536) + 1190447942039423244890860 * (r1142 col / rDen col % 65536))) + (1295648179523767249298152 * (r174 col / rDen col % 65536) + 1122477475751613848167336 * (r666 col / rDen col % 65536) + 1098547817575289924178436 * (r1152 col / rDen col % 65536))) + (1252852749786411987344296 * (r184 col / rDen col % 65536) + 1221472608713742650085076 * (r676 col / rDen col % 65536) + 1222437492241111484267296 * (r1162 col / rDen col % 65536))) + (1302808508612790355170296 * (r194 col / rDen col % 65536) + 1313695238077010644252176 * (r686 col / rDen col % 65536) + 1456573865770889255033976 * (r1172 col / rDen col % 65536))) + (1208377888219860875949334 * (r204 col / rDen col % 65536) + 1175555410461684020194144 * (r696 col / rDen col % 65536) + 1209012272620631554890640 * (r1182 col / rDen col % 65536))) + (1232648272442959724366066 * (r214 col / rDen col % 65536) + 1175784333492975003820694 * (r706 col / rDen col % 65536) + 985819277314841556397196 * (r1192 col / rDen col % 65536))) + (1246545858328034833922686 * (r224 col / rDen col % 65536) + 1226429865594296206125356 * (r716 col / rDen col % 65536) + 1220471477696473255114234 * (r1202 col / rDen col % 65536))) + (1090869542583483556893712 * (r234 col / rDen col % 65536) + 1101941881243214180376794 * (r726 col / rDen col % 65536) + 1277107256240400115785064 * (r1212 col / rDen col % 65536))) + (1234186716291971035247617 * (r244 col / rDen col % 65536) + 1248317345270708748357619 * (r736 col / rDen col % 65536) + 1219423140318454748452659 * (r1222 col / rDen col % 65536))) + (1184697626451047237181337 * (r254 col / rDen col % 65536) + 1179599597996420782751917 * (r746 col / rDen col % 65536) + 1212893405257854811512277 * (r1232 col / rDen col % 65536))) + (1207771457495466260018736 * (r264 col / rDen col % 65536) + 1172742557161550373447376 * (r756 col / rDen col % 65536) + 1209696976549633255165696 * (r1242 col / rDen col % 65536))) + (1201416812675551841513866 * (r274 col / rDen col % 65536) + 1275147909020397311782253 * (r766 col / rDen col % 65536) + 1195328512983856025534146 * (r1252 col / rDen col % 65536))) + (1336636580866590785258161 * (r284 col / rDen col % 65536) + 1370620698120118912758256 * (r776 col / rDen col % 65536) + 1416037436404852889371376 * (r1262 col / rDen col % 65536))) + (1240508229480265892918674 * (r294 col / rDen col % 65536) + 1199512618836595310520450 * (r786 col / rDen col % 65536) + 1207999598646500751102628 * (r1272 col / rDen col % 65536))) + (1349761605993407045924896 * (r304 col / rDen col % 65536) + 1347819997426885649077936 * (r796 col / rDen col % 65536) + 1441827918774224641124824 * (r1282 col / rDen col % 65536))) + (1045901227386188925426258 * (r314 col / rDen col % 65536) + 1332668446935795607100508 * (r806 col / rDen col % 65536) + 1078852856532975406859192 * (r1292 col / rDen col % 65536))) + (1142823859043693974006990 * (r324 col / rDen col % 65536) + 1108736855914830931990786 * (r816 col / rDen col % 65536) + 1236728089509540821814236 * (r1302 col / rDen col % 65536))) + (1246827376033877359996276 * (r334 col / rDen col % 65536) + 1171872051162625184498176 * (r826 col / rDen col % 65536) + 1148637707622641900999296 * (r1312 col / rDen col % 65536))) + (1105828270778769974566464 * (r344 col / rDen col % 65536) + 1219217632736167767399424 * (r836 col / rDen col % 65536) + 1191505868311659515849152 * (r1322 col / rDen col % 65536))) + (1221349917561486998855746 * (r354 col / rDen col % 65536) + 1287593806064779604764266 * (r846 col / rDen col % 65536) + 1216676151395809483597069 * (r1332 col / rDen col % 65536))) + (1239607435080070425489220 * (r364 col / rDen col % 65536) + 1339496047183264304126214 * (r856 col / rDen col % 65536) + 1239279490308971977540918 * (r1342 col / rDen col % 65536))) + (1182092369419609372914970 * (r374 col / rDen col % 65536) + 1234194421638421239792373 * (r866 col / rDen col % 65536) + 1196205191259292083998434 * (r1352 col / rDen col % 65536))) + (1234189436573270748781401 * (r384 col / rDen col % 65536) + 1180320270401334351849101 * (r876 col / rDen col % 65536) + 847930821342074942889549 * (r1362 col / rDen col % 65536))) + (1162275678824451978722226 * (r394 col / rDen col % 65536) + 1265482343705392724418448 * (r886 col / rDen col % 65536) + 747858867651548446636576 * (r1372 col / rDen col % 65536))) + (1275674127297928020202729 * (r404 col / rDen col % 65536) + 1292301812992895148481330 * (r896 col / rDen col % 65536) + 1262163079769910420121378 * (r1382 col / rDen col % 65536))) + (1032698849432557201080724 * (r414 col / rDen col % 65536) + 1121786751814111120776940 * (r906 col / rDen col % 65536) + 1277653339982507588111999 * (r1392 col / rDen col % 65536))) + (1259746693532078949392320 * (r424 col / rDen col % 65536) + 1176421101663632723093778 * (r916 col / rDen col % 65536) + 1131170921606184484027264 * (r1402 col / rDen col % 65536))) + (1225123761926747573699124 * (r434 col / rDen col % 65536) + 1201174794644269003915116 * (r926 col / rDen col % 65536) + 1144149062913224284386671 * (r1412 col / rDen col % 65536))) + (1073429465359829345034630 * (r444 col / rDen col % 65536) + 1140073324273199958945110 * (r936 col / rDen col % 65536) + 1245621457665484072308705 * (r1422 col / rDen col % 65536))) + (1217080185949236740034536 * (r454 col / rDen col % 65536) + 1375613933213422959921341 * (r946 col / rDen col % 65536) + 1220229987086174640704072 * (r1432 col / rDen col % 65536))) + (1254652685034950448754176 * (r464 col / rDen col % 65536) + 981921795076783270674176 * (r956 col / rDen col % 65536) + 1176421438217384910692232 * (r1442 col / rDen col % 65536))) + (1219172801952137470685708 * (r474 col / rDen col % 65536) + 1222614002372505676083104 * (r966 col / rDen col % 65536) + 1292542587626764524474872 * (r1452 col / rDen col % 65536))) + (1117119860942805653701285 * (r484 col / rDen col % 65536) + 1177532320402133908532464 * (r976 col / rDen col % 65536) + 1363187574603619417760944 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 178240195284514900750391609 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_462 (col : Nat) : specialized462 col = jrNat 462 col := by
  rfl

def alphaSpecial462 (b : Nat) : Nat :=
  sumNat (fun j => (specialized462 (20*b+j) - if 462 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_462 (b : Nat) : alphaPart 462 b = alphaSpecial462 b := by
  unfold alphaPart alphaSpecial462
  simp only [specialized_correct_462]

theorem alpha_part_462_0 : alphaPart 462 0 = 6580628770648981216765220 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_1 : alphaPart 462 1 = 4210930760574587659516381 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_2 : alphaPart 462 2 = 5419055102491638405890583 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_3 : alphaPart 462 3 = 6230551705695770003487073 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_4 : alphaPart 462 4 = 7138301999008972123130590 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_5 : alphaPart 462 5 = 3896649754167047769852435 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_6 : alphaPart 462 6 = 5476581280959743239230210 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_7 : alphaPart 462 7 = 3880421008857216019118933 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_8 : alphaPart 462 8 = 6821813196100944023551152 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_9 : alphaPart 462 9 = 3991671805074096530533962 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_10 : alphaPart 462 10 = 5515779770214962031347203 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_11 : alphaPart 462 11 = 4845746818933681773246751 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_12 : alphaPart 462 12 = 4457869743987997697178667 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_13 : alphaPart 462 13 = 6044658329672687709201849 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_14 : alphaPart 462 14 = 5031112214414887557118377 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_15 : alphaPart 462 15 = 5272409524214113644934480 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_16 : alphaPart 462 16 = 4964142013960555247120403 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_17 : alphaPart 462 17 = 7222367350966338350755121 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_18 : alphaPart 462 18 = 3845525907427882157939856 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_19 : alphaPart 462 19 = 6618865270581044099913035 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_20 : alphaPart 462 20 = 8084873700789664513946286 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_21 : alphaPart 462 21 = 5143107453814698372389685 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_22 : alphaPart 462 22 = 5322242674996869335336910 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_23 : alphaPart 462 23 = 5232558923805195986318856 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_24 : alphaPart 462 24 = 5188192905136478448409039 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_25 : alphaPart 462 25 = 5244054777860329996694306 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_26 : alphaPart 462 26 = 5022401987013573792709507 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_27 : alphaPart 462 27 = 6003887531778807264368401 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_28 : alphaPart 462 28 = 6341924364799956371576210 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_29 : alphaPart 462 29 = 5947328400091629081074858 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_30 : alphaPart 462 30 = 7047408120481947368067957 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_31 : alphaPart 462 31 = 5215420648014523035652252 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_32 : alphaPart 462 32 = 5400096148583391801444066 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_33 : alphaPart 462 33 = 4203292632688583712518456 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_34 : alphaPart 462 34 = 5026769425760885105377123 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_35 : alphaPart 462 35 = 5368508852182562919200418 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_36 : alphaPart 462 36 = 4929840915296947664054968 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_37 : alphaPart 462 37 = 7129379539262227158988464 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_38 : alphaPart 462 38 = 4915301800643886106822310 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_39 : alphaPart 462 39 = 4320352732108679231960821 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_40 : alphaPart 462 40 = 5766009270671233365733205 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_41 : alphaPart 462 41 = 5095092317045430097846918 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_42 : alphaPart 462 42 = 6142300848509472004074384 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_43 : alphaPart 462 43 = 7247620845719725091355726 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_44 : alphaPart 462 44 = 5600011130931150674247676 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_45 : alphaPart 462 45 = 6326824013665915139885084 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_46 : alphaPart 462 46 = 6204689402292870604832498 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_47 : alphaPart 462 47 = 6690775976040651528294277 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_48 : alphaPart 462 48 = 5687668721634667272103217 := by
  rw [alpha_special_eq_462]
  decide +kernel
theorem alpha_part_462_49 : alphaPart 462 49 = 6916734249369836603045507 := by
  rw [alpha_special_eq_462]
  decide +kernel

def alphaValues462 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6580628770648981216765220 else (if b < 2 then 4210930760574587659516381 else 5419055102491638405890583)) else (if b < 4 then 6230551705695770003487073 else (if b < 5 then 7138301999008972123130590 else 3896649754167047769852435))) else (if b < 9 then (if b < 7 then 5476581280959743239230210 else (if b < 8 then 3880421008857216019118933 else 6821813196100944023551152)) else (if b < 10 then 3991671805074096530533962 else (if b < 11 then 5515779770214962031347203 else 4845746818933681773246751)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4457869743987997697178667 else (if b < 14 then 6044658329672687709201849 else 5031112214414887557118377)) else (if b < 16 then 5272409524214113644934480 else (if b < 17 then 4964142013960555247120403 else 7222367350966338350755121))) else (if b < 21 then (if b < 19 then 3845525907427882157939856 else (if b < 20 then 6618865270581044099913035 else 8084873700789664513946286)) else (if b < 23 then (if b < 22 then 5143107453814698372389685 else 5322242674996869335336910) else (if b < 24 then 5232558923805195986318856 else 5188192905136478448409039))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5244054777860329996694306 else (if b < 27 then 5022401987013573792709507 else 6003887531778807264368401)) else (if b < 29 then 6341924364799956371576210 else (if b < 30 then 5947328400091629081074858 else 7047408120481947368067957))) else (if b < 34 then (if b < 32 then 5215420648014523035652252 else (if b < 33 then 5400096148583391801444066 else 4203292632688583712518456)) else (if b < 35 then 5026769425760885105377123 else (if b < 36 then 5368508852182562919200418 else 4929840915296947664054968)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7129379539262227158988464 else (if b < 39 then 4915301800643886106822310 else 4320352732108679231960821)) else (if b < 41 then 5766009270671233365733205 else (if b < 42 then 5095092317045430097846918 else 6142300848509472004074384))) else (if b < 46 then (if b < 44 then 7247620845719725091355726 else (if b < 45 then 5600011130931150674247676 else 6326824013665915139885084)) else (if b < 48 then (if b < 47 then 6204689402292870604832498 else 6690775976040651528294277) else (if b < 49 then 5687668721634667272103217 else 6916734249369836603045507))))))

theorem alpha_row_462 : alphaRow 462 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 462 380000000000000000000000000 alphaValues462
  · intro b
    fin_cases b
    · exact alpha_part_462_0
    · exact alpha_part_462_1
    · exact alpha_part_462_2
    · exact alpha_part_462_3
    · exact alpha_part_462_4
    · exact alpha_part_462_5
    · exact alpha_part_462_6
    · exact alpha_part_462_7
    · exact alpha_part_462_8
    · exact alpha_part_462_9
    · exact alpha_part_462_10
    · exact alpha_part_462_11
    · exact alpha_part_462_12
    · exact alpha_part_462_13
    · exact alpha_part_462_14
    · exact alpha_part_462_15
    · exact alpha_part_462_16
    · exact alpha_part_462_17
    · exact alpha_part_462_18
    · exact alpha_part_462_19
    · exact alpha_part_462_20
    · exact alpha_part_462_21
    · exact alpha_part_462_22
    · exact alpha_part_462_23
    · exact alpha_part_462_24
    · exact alpha_part_462_25
    · exact alpha_part_462_26
    · exact alpha_part_462_27
    · exact alpha_part_462_28
    · exact alpha_part_462_29
    · exact alpha_part_462_30
    · exact alpha_part_462_31
    · exact alpha_part_462_32
    · exact alpha_part_462_33
    · exact alpha_part_462_34
    · exact alpha_part_462_35
    · exact alpha_part_462_36
    · exact alpha_part_462_37
    · exact alpha_part_462_38
    · exact alpha_part_462_39
    · exact alpha_part_462_40
    · exact alpha_part_462_41
    · exact alpha_part_462_42
    · exact alpha_part_462_43
    · exact alpha_part_462_44
    · exact alpha_part_462_45
    · exact alpha_part_462_46
    · exact alpha_part_462_47
    · exact alpha_part_462_48
    · exact alpha_part_462_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
