module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized469 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1081495067439044207509156 * (r4 col / rDen col % 65536) + 1151576549355940997784141 * (r496 col / rDen col % 65536) + 1292812831727597471003476 * (r989 col / rDen col % 65536))) + (1223361517504908780486306 * (r14 col / rDen col % 65536) + 1050308281251923348589946 * (r506 col / rDen col % 65536) + 1193270181149102901801877 * (r999 col / rDen col % 65536))) + (1226154815687527347485091 * (r24 col / rDen col % 65536) + 1190426548249556827112536 * (r516 col / rDen col % 65536) + 1161769849539735414628360 * (r1009 col / rDen col % 65536))) + (1020102432069874983511145 * (r34 col / rDen col % 65536) + 1352386524677816715457301 * (r526 col / rDen col % 65536) + 1135060323989091510556301 * (r1019 col / rDen col % 65536))) + (1276216764043579801667223 * (r44 col / rDen col % 65536) + 1232912043455578605217299 * (r536 col / rDen col % 65536) + 1241789064990744235423445 * (r1029 col / rDen col % 65536))) + (1046468601071162494599568 * (r54 col / rDen col % 65536) + 1306121946374757328938373 * (r546 col / rDen col % 65536) + 1128098561706156483121360 * (r1039 col / rDen col % 65536))) + (1225635166923998675820830 * (r64 col / rDen col % 65536) + 1192384903428934050658792 * (r556 col / rDen col % 65536) + 1152412978506660847089292 * (r1049 col / rDen col % 65536))) + (1195219889581349629479406 * (r74 col / rDen col % 65536) + 1210511192239614739221067 * (r566 col / rDen col % 65536) + 1208029122706409606151946 * (r1059 col / rDen col % 65536))) + (1428344870216603456267696 * (r84 col / rDen col % 65536) + 1155609021386771841855432 * (r576 col / rDen col % 65536) + 1157340903258203700853446 * (r1069 col / rDen col % 65536))) + (1218029137893651291996466 * (r94 col / rDen col % 65536) + 1255416173167951260995236 * (r586 col / rDen col % 65536) + 1254851300525767774059442 * (r1079 col / rDen col % 65536))) + (1226277135396258013110874 * (r104 col / rDen col % 65536) + 1228648063036093670291984 * (r596 col / rDen col % 65536) + 1368527882937986756621992 * (r1089 col / rDen col % 65536))) + (1188168636400367308575406 * (r114 col / rDen col % 65536) + 1226254903249369459477596 * (r606 col / rDen col % 65536) + 1183363493769315176055112 * (r1099 col / rDen col % 65536))) + (1156852508875519107421774 * (r124 col / rDen col % 65536) + 1118815909530139775997014 * (r616 col / rDen col % 65536) + 1296564030730676993305717 * (r1109 col / rDen col % 65536))) + (1233287683921742828317090 * (r134 col / rDen col % 65536) + 1182295439864134644955279 * (r626 col / rDen col % 65536) + 1023900092608724588959438 * (r1119 col / rDen col % 65536))) + (1231665100018888846349476 * (r144 col / rDen col % 65536) + 1121164408252422935362426 * (r636 col / rDen col % 65536) + 1187791122095592148691176 * (r1129 col / rDen col % 65536))) + (1178355858003571272585088 * (r154 col / rDen col % 65536) + 1199423392705033926928992 * (r646 col / rDen col % 65536) + 1308204986914197680123344 * (r1139 col / rDen col % 65536))) + (1359634435582254009999898 * (r164 col / rDen col % 65536) + 1183433751632641515760248 * (r656 col / rDen col % 65536) + 1190447942039423244890860 * (r1149 col / rDen col % 65536))) + (1166175736508945104736608 * (r174 col / rDen col % 65536) + 1251540825575776220915296 * (r666 col / rDen col % 65536) + 1098547817575289924178436 * (r1159 col / rDen col % 65536))) + (1204659570288780229439416 * (r184 col / rDen col % 65536) + 1207707256643660486816476 * (r676 col / rDen col % 65536) + 1222437492241111484267296 * (r1169 col / rDen col % 65536))) + (1470840168117963146373328 * (r194 col / rDen col % 65536) + 1501212014998160149127776 * (r686 col / rDen col % 65536) + 1456573865770889255033976 * (r1179 col / rDen col % 65536))) + (1209004941077954134137607 * (r204 col / rDen col % 65536) + 1213744517044898047607152 * (r696 col / rDen col % 65536) + 1209012272620631554890640 * (r1189 col / rDen col % 65536))) + (1290099724291178776316586 * (r214 col / rDen col % 65536) + 1095521701804958741731518 * (r706 col / rDen col % 65536) + 985819277314841556397196 * (r1199 col / rDen col % 65536))) + (1141753953696760071494878 * (r224 col / rDen col % 65536) + 1177671746791268997887212 * (r716 col / rDen col % 65536) + 1220471477696473255114234 * (r1209 col / rDen col % 65536))) + (1323151460992751199472624 * (r234 col / rDen col % 65536) + 1312438392473490327558950 * (r726 col / rDen col % 65536) + 1277107256240400115785064 * (r1219 col / rDen col % 65536))) + (1243897601297502710728675 * (r244 col / rDen col % 65536) + 1263460377631145595647353 * (r736 col / rDen col % 65536) + 1219423140318454748452659 * (r1229 col / rDen col % 65536))) + (1212451520839076939145630 * (r254 col / rDen col % 65536) + 1213193389002476075149750 * (r746 col / rDen col % 65536) + 1212893405257854811512277 * (r1239 col / rDen col % 65536))) + (1207456555103708794911664 * (r264 col / rDen col % 65536) + 1162872001207821489817936 * (r756 col / rDen col % 65536) + 1209696976549633255165696 * (r1249 col / rDen col % 65536))) + (1192446612438387525026386 * (r274 col / rDen col % 65536) + 1354256292713824633789169 * (r766 col / rDen col % 65536) + 1195328512983856025534146 * (r1259 col / rDen col % 65536))) + (1261733296683833905016341 * (r284 col / rDen col % 65536) + 1275785483633391270629296 * (r776 col / rDen col % 65536) + 1416037436404852889371376 * (r1269 col / rDen col % 65536))) + (1213580530462111685141692 * (r294 col / rDen col % 65536) + 1207538473685124321003484 * (r786 col / rDen col % 65536) + 1207999598646500751102628 * (r1279 col / rDen col % 65536))) + (1508496362503647643936084 * (r304 col / rDen col % 65536) + 1504366384269376707854990 * (r796 col / rDen col % 65536) + 1441827918774224641124824 * (r1289 col / rDen col % 65536))) + (1029143520980649253896168 * (r314 col / rDen col % 65536) + 1345388261720503066629168 * (r806 col / rDen col % 65536) + 1078852856532975406859192 * (r1299 col / rDen col % 65536))) + (1238384565750934693266292 * (r324 col / rDen col % 65536) + 1253575648784592155473516 * (r816 col / rDen col % 65536) + 1236728089509540821814236 * (r1309 col / rDen col % 65536))) + (1082672759575074169939425 * (r334 col / rDen col % 65536) + 1332354831376448127216256 * (r826 col / rDen col % 65536) + 1148637707622641900999296 * (r1319 col / rDen col % 65536))) + (1370055031133980853734354 * (r344 col / rDen col % 65536) + 1192840939303670316784864 * (r836 col / rDen col % 65536) + 1191505868311659515849152 * (r1329 col / rDen col % 65536))) + (1224764172975234319491694 * (r354 col / rDen col % 65536) + 1309212486131122502887942 * (r846 col / rDen col % 65536) + 1216676151395809483597069 * (r1339 col / rDen col % 65536))) + (1230661376981472067870624 * (r364 col / rDen col % 65536) + 1301424751912260233743472 * (r856 col / rDen col % 65536) + 1239279490308971977540918 * (r1349 col / rDen col % 65536))) + (1210498286984797714333348 * (r374 col / rDen col % 65536) + 1207445053932862233928162 * (r866 col / rDen col % 65536) + 1196205191259292083998434 * (r1359 col / rDen col % 65536))) + (889536463648381063292218 * (r384 col / rDen col % 65536) + 1570564770808825420435522 * (r876 col / rDen col % 65536) + 847930821342074942889549 * (r1369 col / rDen col % 65536))) + (1514629412587245111104376 * (r394 col / rDen col % 65536) + 838304588301448067929024 * (r886 col / rDen col % 65536) + 747858867651548446636576 * (r1379 col / rDen col % 65536))) + (1217909572014093811198834 * (r404 col / rDen col % 65536) + 1220147516561968558413220 * (r896 col / rDen col % 65536) + 1262163079769910420121378 * (r1389 col / rDen col % 65536))) + (1361397502227691149963993 * (r414 col / rDen col % 65536) + 1284318594484172502065607 * (r906 col / rDen col % 65536) + 1277653339982507588111999 * (r1399 col / rDen col % 65536))) + (1225127842794174105098176 * (r424 col / rDen col % 65536) + 1198563105377521424473426 * (r916 col / rDen col % 65536) + 1131170921606184484027264 * (r1409 col / rDen col % 65536))) + (1166901091068588508711279 * (r434 col / rDen col % 65536) + 1229035455397766424581641 * (r926 col / rDen col % 65536) + 1144149062913224284386671 * (r1419 col / rDen col % 65536))) + (1275716265134478788654432 * (r444 col / rDen col % 65536) + 1242865395806912762989152 * (r936 col / rDen col % 65536) + 1245621457665484072308705 * (r1429 col / rDen col % 65536))) + (1214581650257824301351024 * (r454 col / rDen col % 65536) + 1324539921564810834374798 * (r946 col / rDen col % 65536) + 1220229987086174640704072 * (r1439 col / rDen col % 65536))) + (1203096660758344803508512 * (r464 col / rDen col % 65536) + 1237863786559962864871952 * (r956 col / rDen col % 65536) + 1176421438217384910692232 * (r1449 col / rDen col % 65536))) + (1162325535266229988828601 * (r474 col / rDen col % 65536) + 1146675960317515547128376 * (r966 col / rDen col % 65536) + 1292542587626764524474872 * (r1459 col / rDen col % 65536))) + (1225251913925143193041657 * (r484 col / rDen col % 65536) + 1214508607881264296686768 * (r976 col / rDen col % 65536) + 1363187574603619417760944 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 179426524475551093593137496 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_469 (col : Nat) : specialized469 col = jrNat 469 col := by
  rfl

def alphaSpecial469 (b : Nat) : Nat :=
  sumNat (fun j => (specialized469 (20*b+j) - if 469 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_469 (b : Nat) : alphaPart 469 b = alphaSpecial469 b := by
  unfold alphaPart alphaSpecial469
  simp only [specialized_correct_469]

theorem alpha_part_469_0 : alphaPart 469 0 = 7527923826205289262334357 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_1 : alphaPart 469 1 = 4717452500261969334353505 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_2 : alphaPart 469 2 = 8096736943170260675244301 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_3 : alphaPart 469 3 = 6288354145771424009645861 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_4 : alphaPart 469 4 = 5584752483068931149563656 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_5 : alphaPart 469 5 = 6854999420187918184424064 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_6 : alphaPart 469 6 = 6844393380349762969578744 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_7 : alphaPart 469 7 = 7281760898047211792920416 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_8 : alphaPart 469 8 = 6079971603739104288822493 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_9 : alphaPart 469 9 = 6522262899424222842400014 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_10 : alphaPart 469 10 = 8221402618002789860425846 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_11 : alphaPart 469 11 = 7019976293421892548798799 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_12 : alphaPart 469 12 = 6283151176221269862920617 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_13 : alphaPart 469 13 = 5525125452436538938806941 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_14 : alphaPart 469 14 = 6491569006158521549521262 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_15 : alphaPart 469 15 = 6156738700381779316048656 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_16 : alphaPart 469 16 = 6915800886844074509562253 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_17 : alphaPart 469 17 = 6177752731207924278884845 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_18 : alphaPart 469 18 = 8466369990127188282579037 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_19 : alphaPart 469 19 = 6453178360841185068318537 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_20 : alphaPart 469 20 = 5757201850719034532717409 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_21 : alphaPart 469 21 = 6467915590737972995774534 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_22 : alphaPart 469 22 = 7832045526286401934203229 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_23 : alphaPart 469 23 = 6811587073162778532157238 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_24 : alphaPart 469 24 = 5720013384824487834623309 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_25 : alphaPart 469 25 = 8253962603864891271534908 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_26 : alphaPart 469 26 = 7383359065195906955295707 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_27 : alphaPart 469 27 = 5451351342531078251587238 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_28 : alphaPart 469 28 = 5671385626257215277738729 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_29 : alphaPart 469 29 = 6496408905958990398273261 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_30 : alphaPart 469 30 = 5668268260886598527561099 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_31 : alphaPart 469 31 = 6871577336193472399758627 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_32 : alphaPart 469 32 = 7073892016241677041503196 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_33 : alphaPart 469 33 = 7007353117135032251256752 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_34 : alphaPart 469 34 = 8470595623542375057036998 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_35 : alphaPart 469 35 = 4689855631773196339770899 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_36 : alphaPart 469 36 = 5532311929420290286187768 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_37 : alphaPart 469 37 = 5602941193652481835266026 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_38 : alphaPart 469 38 = 7514480698474652197525210 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_39 : alphaPart 469 39 = 7355753029497264732455903 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_40 : alphaPart 469 40 = 6321693850772281267425636 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_41 : alphaPart 469 41 = 8090100438851946836965375 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_42 : alphaPart 469 42 = 7120285235185996188182959 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_43 : alphaPart 469 43 = 5192986284612217871745450 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_44 : alphaPart 469 44 = 5758378429103604541037131 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_45 : alphaPart 469 45 = 7690961274270082683297733 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_46 : alphaPart 469 46 = 7863029666510894282764885 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_47 : alphaPart 469 47 = 5975214123592751544155258 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_48 : alphaPart 469 48 = 5395938461964090850509067 := by
  rw [alpha_special_eq_469]
  decide +kernel
theorem alpha_part_469_49 : alphaPart 469 49 = 9801252882618831910662578 := by
  rw [alpha_special_eq_469]
  decide +kernel

def alphaValues469 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 7527923826205289262334357 else (if b < 2 then 4717452500261969334353505 else 8096736943170260675244301)) else (if b < 4 then 6288354145771424009645861 else (if b < 5 then 5584752483068931149563656 else 6854999420187918184424064))) else (if b < 9 then (if b < 7 then 6844393380349762969578744 else (if b < 8 then 7281760898047211792920416 else 6079971603739104288822493)) else (if b < 10 then 6522262899424222842400014 else (if b < 11 then 8221402618002789860425846 else 7019976293421892548798799)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6283151176221269862920617 else (if b < 14 then 5525125452436538938806941 else 6491569006158521549521262)) else (if b < 16 then 6156738700381779316048656 else (if b < 17 then 6915800886844074509562253 else 6177752731207924278884845))) else (if b < 21 then (if b < 19 then 8466369990127188282579037 else (if b < 20 then 6453178360841185068318537 else 5757201850719034532717409)) else (if b < 23 then (if b < 22 then 6467915590737972995774534 else 7832045526286401934203229) else (if b < 24 then 6811587073162778532157238 else 5720013384824487834623309))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 8253962603864891271534908 else (if b < 27 then 7383359065195906955295707 else 5451351342531078251587238)) else (if b < 29 then 5671385626257215277738729 else (if b < 30 then 6496408905958990398273261 else 5668268260886598527561099))) else (if b < 34 then (if b < 32 then 6871577336193472399758627 else (if b < 33 then 7073892016241677041503196 else 7007353117135032251256752)) else (if b < 35 then 8470595623542375057036998 else (if b < 36 then 4689855631773196339770899 else 5532311929420290286187768)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5602941193652481835266026 else (if b < 39 then 7514480698474652197525210 else 7355753029497264732455903)) else (if b < 41 then 6321693850772281267425636 else (if b < 42 then 8090100438851946836965375 else 7120285235185996188182959))) else (if b < 46 then (if b < 44 then 5192986284612217871745450 else (if b < 45 then 5758378429103604541037131 else 7690961274270082683297733)) else (if b < 48 then (if b < 47 then 7863029666510894282764885 else 5975214123592751544155258) else (if b < 49 then 5395938461964090850509067 else 9801252882618831910662578))))))

theorem alpha_row_469 : alphaRow 469 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 469 380000000000000000000000000 alphaValues469
  · intro b
    fin_cases b
    · exact alpha_part_469_0
    · exact alpha_part_469_1
    · exact alpha_part_469_2
    · exact alpha_part_469_3
    · exact alpha_part_469_4
    · exact alpha_part_469_5
    · exact alpha_part_469_6
    · exact alpha_part_469_7
    · exact alpha_part_469_8
    · exact alpha_part_469_9
    · exact alpha_part_469_10
    · exact alpha_part_469_11
    · exact alpha_part_469_12
    · exact alpha_part_469_13
    · exact alpha_part_469_14
    · exact alpha_part_469_15
    · exact alpha_part_469_16
    · exact alpha_part_469_17
    · exact alpha_part_469_18
    · exact alpha_part_469_19
    · exact alpha_part_469_20
    · exact alpha_part_469_21
    · exact alpha_part_469_22
    · exact alpha_part_469_23
    · exact alpha_part_469_24
    · exact alpha_part_469_25
    · exact alpha_part_469_26
    · exact alpha_part_469_27
    · exact alpha_part_469_28
    · exact alpha_part_469_29
    · exact alpha_part_469_30
    · exact alpha_part_469_31
    · exact alpha_part_469_32
    · exact alpha_part_469_33
    · exact alpha_part_469_34
    · exact alpha_part_469_35
    · exact alpha_part_469_36
    · exact alpha_part_469_37
    · exact alpha_part_469_38
    · exact alpha_part_469_39
    · exact alpha_part_469_40
    · exact alpha_part_469_41
    · exact alpha_part_469_42
    · exact alpha_part_469_43
    · exact alpha_part_469_44
    · exact alpha_part_469_45
    · exact alpha_part_469_46
    · exact alpha_part_469_47
    · exact alpha_part_469_48
    · exact alpha_part_469_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
