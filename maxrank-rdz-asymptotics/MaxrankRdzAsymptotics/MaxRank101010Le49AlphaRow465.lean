module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized465 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1124374134793553583535576 * (r4 col / rDen col % 65536) + 1170873957400475781090126 * (r496 col / rDen col % 65536) + 1292812831727597471003476 * (r985 col / rDen col % 65536))) + (1210230943562502751205912 * (r14 col / rDen col % 65536) + 1194585290362536783870520 * (r506 col / rDen col % 65536) + 1193270181149102901801877 * (r995 col / rDen col % 65536))) + (1121133664110289251956370 * (r24 col / rDen col % 65536) + 1303190796025771743891472 * (r516 col / rDen col % 65536) + 1161769849539735414628360 * (r1005 col / rDen col % 65536))) + (1129868890761855305117914 * (r34 col / rDen col % 65536) + 1268990215772446542433426 * (r526 col / rDen col % 65536) + 1135060323989091510556301 * (r1015 col / rDen col % 65536))) + (1072116673722858855849743 * (r44 col / rDen col % 65536) + 1160159454025661557231979 * (r536 col / rDen col % 65536) + 1241789064990744235423445 * (r1025 col / rDen col % 65536))) + (1314805127981952963588544 * (r54 col / rDen col % 65536) + 1145579550550003717670764 * (r546 col / rDen col % 65536) + 1128098561706156483121360 * (r1035 col / rDen col % 65536))) + (1286657229078029018616534 * (r64 col / rDen col % 65536) + 1131977946958401457385608 * (r556 col / rDen col % 65536) + 1152412978506660847089292 * (r1045 col / rDen col % 65536))) + (1204126858831839548909436 * (r74 col / rDen col % 65536) + 1209480918103745968916518 * (r566 col / rDen col % 65536) + 1208029122706409606151946 * (r1055 col / rDen col % 65536))) + (1199473012000358062785606 * (r84 col / rDen col % 65536) + 1211222764364294915474705 * (r576 col / rDen col % 65536) + 1157340903258203700853446 * (r1065 col / rDen col % 65536))) + (1170060558055296636327727 * (r94 col / rDen col % 65536) + 1010442179313984706435390 * (r586 col / rDen col % 65536) + 1254851300525767774059442 * (r1075 col / rDen col % 65536))) + (1236618946812808676155837 * (r104 col / rDen col % 65536) + 1240403005701136092132232 * (r596 col / rDen col % 65536) + 1368527882937986756621992 * (r1085 col / rDen col % 65536))) + (1200056464786642299822976 * (r114 col / rDen col % 65536) + 1216330378798496148293376 * (r606 col / rDen col % 65536) + 1183363493769315176055112 * (r1095 col / rDen col % 65536))) + (1112706268915257953155531 * (r124 col / rDen col % 65536) + 1042423345721061526890431 * (r616 col / rDen col % 65536) + 1296564030730676993305717 * (r1105 col / rDen col % 65536))) + (1013275230012864832927104 * (r134 col / rDen col % 65536) + 1422794899329589666368832 * (r626 col / rDen col % 65536) + 1023900092608724588959438 * (r1115 col / rDen col % 65536))) + (1214948586085345340288224 * (r144 col / rDen col % 65536) + 1185681175264493542736176 * (r636 col / rDen col % 65536) + 1187791122095592148691176 * (r1125 col / rDen col % 65536))) + (1366401184064554448249968 * (r154 col / rDen col % 65536) + 1257875771197362107860332 * (r646 col / rDen col % 65536) + 1308204986914197680123344 * (r1135 col / rDen col % 65536))) + (1374795847758470287238266 * (r164 col / rDen col % 65536) + 1180869228380818490209016 * (r656 col / rDen col % 65536) + 1190447942039423244890860 * (r1145 col / rDen col % 65536))) + (1052328399069818407207144 * (r174 col / rDen col % 65536) + 1365028440363220504646056 * (r666 col / rDen col % 65536) + 1098547817575289924178436 * (r1155 col / rDen col % 65536))) + (1272018818566918875932752 * (r184 col / rDen col % 65536) + 1226946986775394554041896 * (r676 col / rDen col % 65536) + 1222437492241111484267296 * (r1165 col / rDen col % 65536))) + (1284548041969193167173786 * (r194 col / rDen col % 65536) + 1293317269662206679481676 * (r686 col / rDen col % 65536) + 1456573865770889255033976 * (r1175 col / rDen col % 65536))) + (1208598376250776113902938 * (r204 col / rDen col % 65536) + 1188983689759460085402528 * (r696 col / rDen col % 65536) + 1209012272620631554890640 * (r1185 col / rDen col % 65536))) + (1302779581343527062356336 * (r214 col / rDen col % 65536) + 1077807289658542733157968 * (r706 col / rDen col % 65536) + 985819277314841556397196 * (r1195 col / rDen col % 65536))) + (1244435678973609762261250 * (r224 col / rDen col % 65536) + 1225448030441850219940308 * (r716 col / rDen col % 65536) + 1220471477696473255114234 * (r1205 col / rDen col % 65536))) + (1275062047323381334274368 * (r234 col / rDen col % 65536) + 1268859219915270088158472 * (r726 col / rDen col % 65536) + 1277107256240400115785064 * (r1215 col / rDen col % 65536))) + (1226633132908476765477321 * (r244 col / rDen col % 65536) + 1236538382019845992056011 * (r736 col / rDen col % 65536) + 1219423140318454748452659 * (r1225 col / rDen col % 65536))) + (1217097022878789746131629 * (r254 col / rDen col % 65536) + 1218816384552521280469969 * (r746 col / rDen col % 65536) + 1212893405257854811512277 * (r1235 col / rDen col % 65536))) + (1212744040292201860092144 * (r264 col / rDen col % 65536) + 1328607225117235578347536 * (r756 col / rDen col % 65536) + 1209696976549633255165696 * (r1245 col / rDen col % 65536))) + (1217276822403353946825676 * (r274 col / rDen col % 65536) + 1135278151182629675285526 * (r766 col / rDen col % 65536) + 1195328512983856025534146 * (r1255 col / rDen col % 65536))) + (1266143778250934238289201 * (r284 col / rDen col % 65536) + 1281369604142515841403376 * (r776 col / rDen col % 65536) + 1416037436404852889371376 * (r1265 col / rDen col % 65536))) + (1221974974279003993154932 * (r294 col / rDen col % 65536) + 1205036492822849827259604 * (r786 col / rDen col % 65536) + 1207999598646500751102628 * (r1275 col / rDen col % 65536))) + (1258034418869215061090416 * (r304 col / rDen col % 65536) + 1257357391535081907829096 * (r796 col / rDen col % 65536) + 1441827918774224641124824 * (r1285 col / rDen col % 65536))) + (1328775003201413159690998 * (r314 col / rDen col % 65536) + 1117955171219790008937748 * (r806 col / rDen col % 65536) + 1078852856532975406859192 * (r1295 col / rDen col % 65536))) + (1185595510921769747224640 * (r324 col / rDen col % 65536) + 1173564698241752006745536 * (r816 col / rDen col % 65536) + 1236728089509540821814236 * (r1305 col / rDen col % 65536))) + (1176650874326738016661422 * (r334 col / rDen col % 65536) + 1240478833856843195466496 * (r826 col / rDen col % 65536) + 1148637707622641900999296 * (r1315 col / rDen col % 65536))) + (1413619221727024385418276 * (r344 col / rDen col % 65536) + 1188492101591839599587776 * (r836 col / rDen col % 65536) + 1191505868311659515849152 * (r1325 col / rDen col % 65536))) + (1203041872093462196511964 * (r354 col / rDen col % 65536) + 1171669327767216904401932 * (r846 col / rDen col % 65536) + 1216676151395809483597069 * (r1335 col / rDen col % 65536))) + (1215941402885477794244104 * (r364 col / rDen col % 65536) + 1238781689010854263961932 * (r856 col / rDen col % 65536) + 1239279490308971977540918 * (r1345 col / rDen col % 65536))) + (1170443307532265649486778 * (r374 col / rDen col % 65536) + 1245164144377856514375877 * (r866 col / rDen col % 65536) + 1196205191259292083998434 * (r1355 col / rDen col % 65536))) + (1332519899495031506057757 * (r384 col / rDen col % 65536) + 1068982416408406594676129 * (r876 col / rDen col % 65536) + 847930821342074942889549 * (r1365 col / rDen col % 65536))) + (1197112551063150543841376 * (r394 col / rDen col % 65536) + 1223247692948890184360704 * (r886 col / rDen col % 65536) + 747858867651548446636576 * (r1375 col / rDen col % 65536))) + (1291814064610044713591968 * (r404 col / rDen col % 65536) + 1312462373659774407591232 * (r896 col / rDen col % 65536) + 1262163079769910420121378 * (r1385 col / rDen col % 65536))) + (1332033858880363426284268 * (r414 col / rDen col % 65536) + 1269799134120815890934932 * (r906 col / rDen col % 65536) + 1277653339982507588111999 * (r1395 col / rDen col % 65536))) + (1325569839241537547617984 * (r424 col / rDen col % 65536) + 1134321023073707942667290 * (r916 col / rDen col % 65536) + 1131170921606184484027264 * (r1405 col / rDen col % 65536))) + (1353773631396079843131269 * (r434 col / rDen col % 65536) + 1139613373355322621565091 * (r926 col / rDen col % 65536) + 1144149062913224284386671 * (r1415 col / rDen col % 65536))) + (1088487988543049687925037 * (r444 col / rDen col % 65536) + 1147725315376752136252357 * (r936 col / rDen col % 65536) + 1245621457665484072308705 * (r1425 col / rDen col % 65536))) + (1193996006391800989936360 * (r454 col / rDen col % 65536) + 903736881519744731982877 * (r946 col / rDen col % 65536) + 1220229987086174640704072 * (r1435 col / rDen col % 65536))) + (1207763221293243963237284 * (r464 col / rDen col % 65536) + 1214697361036711912260354 * (r956 col / rDen col % 65536) + 1176421438217384910692232 * (r1445 col / rDen col % 65536))) + (1315227421792000798529290 * (r474 col / rDen col % 65536) + 1350926235945274322061232 * (r966 col / rDen col % 65536) + 1292542587626764524474872 * (r1455 col / rDen col % 65536))) + (1046957679629905277726966 * (r484 col / rDen col % 65536) + 1153540017335323206439456 * (r976 col / rDen col % 65536) + 1363187574603619417760944 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 177822306946799991281698369 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_465 (col : Nat) : specialized465 col = jrNat 465 col := by
  rfl

def alphaSpecial465 (b : Nat) : Nat :=
  sumNat (fun j => (specialized465 (20*b+j) - if 465 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_465 (b : Nat) : alphaPart 465 b = alphaSpecial465 b := by
  unfold alphaPart alphaSpecial465
  simp only [specialized_correct_465]

theorem alpha_part_465_0 : alphaPart 465 0 = 6147357346170589624111416 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_1 : alphaPart 465 1 = 6415514149231885059885037 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_2 : alphaPart 465 2 = 4857211965424780633590473 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_3 : alphaPart 465 3 = 6296578114440485414699949 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_4 : alphaPart 465 4 = 6189945464515140002377437 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_5 : alphaPart 465 5 = 5075500070421509409523350 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_6 : alphaPart 465 6 = 5308690662186981510244754 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_7 : alphaPart 465 7 = 6771275022606190942261017 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_8 : alphaPart 465 8 = 5084857988996769387820557 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_9 : alphaPart 465 9 = 4864506124608277318424163 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_10 : alphaPart 465 10 = 5510935195376810786361701 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_11 : alphaPart 465 11 = 5146795774025674197906081 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_12 : alphaPart 465 12 = 5998058337107689790696171 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_13 : alphaPart 465 13 = 5332763898640224175389937 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_14 : alphaPart 465 14 = 5282998580055384038684692 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_15 : alphaPart 465 15 = 5660337599567689531777250 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_16 : alphaPart 465 16 = 4786452890540135354699684 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_17 : alphaPart 465 17 = 6598254897716345873103061 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_18 : alphaPart 465 18 = 5404075753599452664793574 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_19 : alphaPart 465 19 = 4368148285533356887461521 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_20 : alphaPart 465 20 = 5312119800122364207881544 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_21 : alphaPart 465 21 = 5656908777866685202649713 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_22 : alphaPart 465 22 = 4778347340578576467421366 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_23 : alphaPart 465 23 = 4568284512053890968643696 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_24 : alphaPart 465 24 = 6023932872199045211290467 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_25 : alphaPart 465 25 = 5000538772250818577673484 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_26 : alphaPart 465 26 = 4980248549710176648846210 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_27 : alphaPart 465 27 = 6502642807005334672147909 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_28 : alphaPart 465 28 = 4501477007271021855313799 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_29 : alphaPart 465 29 = 5359256112875688536933067 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_30 : alphaPart 465 30 = 5168056572278032959305351 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_31 : alphaPart 465 31 = 6138671793834662781844610 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_32 : alphaPart 465 32 = 6954030003335946415667711 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_33 : alphaPart 465 33 = 4827864285198281062295170 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_34 : alphaPart 465 34 = 4891284929294683399446459 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_35 : alphaPart 465 35 = 6447961118767374836911018 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_36 : alphaPart 465 36 = 6172214364936656543193071 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_37 : alphaPart 465 37 = 5474160035420356254048985 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_38 : alphaPart 465 38 = 6307119262919097651003073 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_39 : alphaPart 465 39 = 3732341465645459598348716 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_40 : alphaPart 465 40 = 5812342538767924203116033 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_41 : alphaPart 465 41 = 5039439018755314726833916 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_42 : alphaPart 465 42 = 4522430009087336654205183 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_43 : alphaPart 465 43 = 6347814897889993204816972 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_44 : alphaPart 465 44 = 5665084130228633127505703 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_45 : alphaPart 465 45 = 6498358600786063222207534 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_46 : alphaPart 465 46 = 7484171253949910706759459 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_47 : alphaPart 465 47 = 7009222528936890213924029 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_48 : alphaPart 465 48 = 6771174622396741650992497 := by
  rw [alpha_special_eq_465]
  decide +kernel
theorem alpha_part_465_49 : alphaPart 465 49 = 5982341168143968241138718 := by
  rw [alpha_special_eq_465]
  decide +kernel

def alphaValues465 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6147357346170589624111416 else (if b < 2 then 6415514149231885059885037 else 4857211965424780633590473)) else (if b < 4 then 6296578114440485414699949 else (if b < 5 then 6189945464515140002377437 else 5075500070421509409523350))) else (if b < 9 then (if b < 7 then 5308690662186981510244754 else (if b < 8 then 6771275022606190942261017 else 5084857988996769387820557)) else (if b < 10 then 4864506124608277318424163 else (if b < 11 then 5510935195376810786361701 else 5146795774025674197906081)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5998058337107689790696171 else (if b < 14 then 5332763898640224175389937 else 5282998580055384038684692)) else (if b < 16 then 5660337599567689531777250 else (if b < 17 then 4786452890540135354699684 else 6598254897716345873103061))) else (if b < 21 then (if b < 19 then 5404075753599452664793574 else (if b < 20 then 4368148285533356887461521 else 5312119800122364207881544)) else (if b < 23 then (if b < 22 then 5656908777866685202649713 else 4778347340578576467421366) else (if b < 24 then 4568284512053890968643696 else 6023932872199045211290467))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5000538772250818577673484 else (if b < 27 then 4980248549710176648846210 else 6502642807005334672147909)) else (if b < 29 then 4501477007271021855313799 else (if b < 30 then 5359256112875688536933067 else 5168056572278032959305351))) else (if b < 34 then (if b < 32 then 6138671793834662781844610 else (if b < 33 then 6954030003335946415667711 else 4827864285198281062295170)) else (if b < 35 then 4891284929294683399446459 else (if b < 36 then 6447961118767374836911018 else 6172214364936656543193071)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5474160035420356254048985 else (if b < 39 then 6307119262919097651003073 else 3732341465645459598348716)) else (if b < 41 then 5812342538767924203116033 else (if b < 42 then 5039439018755314726833916 else 4522430009087336654205183))) else (if b < 46 then (if b < 44 then 6347814897889993204816972 else (if b < 45 then 5665084130228633127505703 else 6498358600786063222207534)) else (if b < 48 then (if b < 47 then 7484171253949910706759459 else 7009222528936890213924029) else (if b < 49 then 6771174622396741650992497 else 5982341168143968241138718))))))

theorem alpha_row_465 : alphaRow 465 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 465 380000000000000000000000000 alphaValues465
  · intro b
    fin_cases b
    · exact alpha_part_465_0
    · exact alpha_part_465_1
    · exact alpha_part_465_2
    · exact alpha_part_465_3
    · exact alpha_part_465_4
    · exact alpha_part_465_5
    · exact alpha_part_465_6
    · exact alpha_part_465_7
    · exact alpha_part_465_8
    · exact alpha_part_465_9
    · exact alpha_part_465_10
    · exact alpha_part_465_11
    · exact alpha_part_465_12
    · exact alpha_part_465_13
    · exact alpha_part_465_14
    · exact alpha_part_465_15
    · exact alpha_part_465_16
    · exact alpha_part_465_17
    · exact alpha_part_465_18
    · exact alpha_part_465_19
    · exact alpha_part_465_20
    · exact alpha_part_465_21
    · exact alpha_part_465_22
    · exact alpha_part_465_23
    · exact alpha_part_465_24
    · exact alpha_part_465_25
    · exact alpha_part_465_26
    · exact alpha_part_465_27
    · exact alpha_part_465_28
    · exact alpha_part_465_29
    · exact alpha_part_465_30
    · exact alpha_part_465_31
    · exact alpha_part_465_32
    · exact alpha_part_465_33
    · exact alpha_part_465_34
    · exact alpha_part_465_35
    · exact alpha_part_465_36
    · exact alpha_part_465_37
    · exact alpha_part_465_38
    · exact alpha_part_465_39
    · exact alpha_part_465_40
    · exact alpha_part_465_41
    · exact alpha_part_465_42
    · exact alpha_part_465_43
    · exact alpha_part_465_44
    · exact alpha_part_465_45
    · exact alpha_part_465_46
    · exact alpha_part_465_47
    · exact alpha_part_465_48
    · exact alpha_part_465_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
