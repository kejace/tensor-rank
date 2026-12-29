module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized464 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1080085545188693158190296 * (r4 col / rDen col % 65536) + 1150942204261911926991886 * (r496 col / rDen col % 65536) + 1292812831727597471003476 * (r984 col / rDen col % 65536))) + (1185670331806183793950268 * (r14 col / rDen col % 65536) + 1464454042609885807368844 * (r506 col / rDen col % 65536) + 1193270181149102901801877 * (r994 col / rDen col % 65536))) + (1240189342718538950670769 * (r24 col / rDen col % 65536) + 1175357270682332133212488 * (r516 col / rDen col % 65536) + 1161769849539735414628360 * (r1004 col / rDen col % 65536))) + (1252587669352763013648604 * (r34 col / rDen col % 65536) + 1175753235279380880069676 * (r526 col / rDen col % 65536) + 1135060323989091510556301 * (r1014 col / rDen col % 65536))) + (1154623169136876835393115 * (r44 col / rDen col % 65536) + 1189569343931761138791527 * (r536 col / rDen col % 65536) + 1241789064990744235423445 * (r1024 col / rDen col % 65536))) + (1265650866613719764933872 * (r54 col / rDen col % 65536) + 1174987931793887809163587 * (r546 col / rDen col % 65536) + 1128098561706156483121360 * (r1034 col / rDen col % 65536))) + (1304738337098317714657055 * (r64 col / rDen col % 65536) + 1114079097483868605728692 * (r556 col / rDen col % 65536) + 1152412978506660847089292 * (r1044 col / rDen col % 65536))) + (1174160005547304119914736 * (r74 col / rDen col % 65536) + 1212947200854271099669528 * (r566 col / rDen col % 65536) + 1208029122706409606151946 * (r1054 col / rDen col % 65536))) + (1391373688294546724451546 * (r84 col / rDen col % 65536) + 1164592676367393516077087 * (r576 col / rDen col % 65536) + 1157340903258203700853446 * (r1064 col / rDen col % 65536))) + (1225663289774778006054628 * (r94 col / rDen col % 65536) + 1294403541197388642514504 * (r586 col / rDen col % 65536) + 1254851300525767774059442 * (r1074 col / rDen col % 65536))) + (1427155540190002993419796 * (r104 col / rDen col % 65536) + 1456975000734521705425696 * (r596 col / rDen col % 65536) + 1368527882937986756621992 * (r1084 col / rDen col % 65536))) + (1206171368512826473036324 * (r114 col / rDen col % 65536) + 1211225366379632709264968 * (r606 col / rDen col % 65536) + 1183363493769315176055112 * (r1094 col / rDen col % 65536))) + (1262765024285855048849020 * (r124 col / rDen col % 65536) + 1302091508968443752873740 * (r616 col / rDen col % 65536) + 1296564030730676993305717 * (r1104 col / rDen col % 65536))) + (1143907202176102892843948 * (r134 col / rDen col % 65536) + 1279998806944851361112170 * (r626 col / rDen col % 65536) + 1023900092608724588959438 * (r1114 col / rDen col % 65536))) + (1216353183720114886648276 * (r144 col / rDen col % 65536) + 1180260182663500750237426 * (r636 col / rDen col % 65536) + 1187791122095592148691176 * (r1124 col / rDen col % 65536))) + (989381995910649401035504 * (r154 col / rDen col % 65536) + 1140682386248801746967180 * (r646 col / rDen col % 65536) + 1308204986914197680123344 * (r1134 col / rDen col % 65536))) + (1260568423117210215103816 * (r164 col / rDen col % 65536) + 1200190574115875242270816 * (r656 col / rDen col % 65536) + 1190447942039423244890860 * (r1144 col / rDen col % 65536))) + (1280659577500381563851092 * (r174 col / rDen col % 65536) + 1137418718391933174125236 * (r666 col / rDen col % 65536) + 1098547817575289924178436 * (r1154 col / rDen col % 65536))) + (1166897460379746773505016 * (r184 col / rDen col % 65536) + 1196921316740431492148476 * (r676 col / rDen col % 65536) + 1222437492241111484267296 * (r1164 col / rDen col % 65536))) + (1340339561502886891075438 * (r194 col / rDen col % 65536) + 1355578428977660188378276 * (r686 col / rDen col % 65536) + 1456573865770889255033976 * (r1174 col / rDen col % 65536))) + (1209310333953848599977373 * (r204 col / rDen col % 65536) + 1232343716357619276334288 * (r696 col / rDen col % 65536) + 1209012272620631554890640 * (r1184 col / rDen col % 65536))) + (1176895617872239105986526 * (r214 col / rDen col % 65536) + 1253673658052797459152346 * (r706 col / rDen col % 65536) + 985819277314841556397196 * (r1194 col / rDen col % 65536))) + (1281204086092135875235540 * (r224 col / rDen col % 65536) + 1242555824873025443715528 * (r716 col / rDen col % 65536) + 1220471477696473255114234 * (r1204 col / rDen col % 65536))) + (1237653864676348146356440 * (r234 col / rDen col % 65536) + 1234959500158386625787583 * (r726 col / rDen col % 65536) + 1277107256240400115785064 * (r1214 col / rDen col % 65536))) + (1218793341541446283348670 * (r244 col / rDen col % 65536) + 1224313109626815925275738 * (r736 col / rDen col % 65536) + 1219423140318454748452659 * (r1224 col / rDen col % 65536))) + (1228005991433617358623111 * (r254 col / rDen col % 65536) + 1232020787675153630407411 * (r746 col / rDen col % 65536) + 1212893405257854811512277 * (r1234 col / rDen col % 65536))) + (1207073760986929960434544 * (r264 col / rDen col % 65536) + 1150873391964695144795536 * (r756 col / rDen col % 65536) + 1209696976549633255165696 * (r1244 col / rDen col % 65536))) + (1233893376349636152249076 * (r274 col / rDen col % 65536) + 988736414042927582684746 * (r766 col / rDen col % 65536) + 1195328512983856025534146 * (r1254 col / rDen col % 65536))) + (1469100464810591425139791 * (r284 col / rDen col % 65536) + 1538333515824128088890896 * (r776 col / rDen col % 65536) + 1416037436404852889371376 * (r1264 col / rDen col % 65536))) + (1194418631755479091337428 * (r294 col / rDen col % 65536) + 1213249716132463244985652 * (r786 col / rDen col % 65536) + 1207999598646500751102628 * (r1274 col / rDen col % 65536))) + (1366906138379902735639096 * (r304 col / rDen col % 65536) + 1364728169639546717274036 * (r796 col / rDen col % 65536) + 1441827918774224641124824 * (r1284 col / rDen col % 65536))) + (1277271451130399053770682 * (r314 col / rDen col % 65536) + 1157048566654935665345932 * (r806 col / rDen col % 65536) + 1078852856532975406859192 * (r1294 col / rDen col % 65536))) + (1145606366831159059337064 * (r324 col / rDen col % 65536) + 1112954228127468788830296 * (r816 col / rDen col % 65536) + 1236728089509540821814236 * (r1304 col / rDen col % 65536))) + (1256882749491228201252307 * (r334 col / rDen col % 65536) + 1162041597878182055245696 * (r826 col / rDen col % 65536) + 1148637707622641900999296 * (r1314 col / rDen col % 65536))) + (1225604198308798182407230 * (r344 col / rDen col % 65536) + 1207260884234216570352160 * (r836 col / rDen col % 65536) + 1191505868311659515849152 * (r1324 col / rDen col % 65536))) + (1193722772995136792001937 * (r354 col / rDen col % 65536) + 1112661843704353096754533 * (r846 col / rDen col % 65536) + 1216676151395809483597069 * (r1334 col / rDen col % 65536))) + (1181913958466134741073326 * (r364 col / rDen col % 65536) + 1093972783286280518426101 * (r856 col / rDen col % 65536) + 1239279490308971977540918 * (r1344 col / rDen col % 65536))) + (1237070477937183700373248 * (r374 col / rDen col % 65536) + 1182422475278378691978112 * (r866 col / rDen col % 65536) + 1196205191259292083998434 * (r1354 col / rDen col % 65536))) + (1028189419112504682391967 * (r384 col / rDen col % 65536) + 1413570467594412347174859 * (r876 col / rDen col % 65536) + 847930821342074942889549 * (r1364 col / rDen col % 65536))) + (1356992260185359088039976 * (r394 col / rDen col % 65536) + 1029416753375425494591808 * (r886 col / rDen col % 65536) + 747858867651548446636576 * (r1374 col / rDen col % 65536))) + (1295915083768307776624541 * (r404 col / rDen col % 65536) + 1317584998607897800862746 * (r896 col / rDen col % 65536) + 1262163079769910420121378 * (r1384 col / rDen col % 65536))) + (1206907967799088195347687 * (r414 col / rDen col % 65536) + 1207928051077928134205049 * (r906 col / rDen col % 65536) + 1277653339982507588111999 * (r1394 col / rDen col % 65536))) + (1171917235647730970797696 * (r424 col / rDen col % 65536) + 1232596281983375480001836 * (r916 col / rDen col % 65536) + 1131170921606184484027264 * (r1404 col / rDen col % 65536))) + (1076293132066662297769068 * (r434 col / rDen col % 65536) + 1272393095473560218312436 * (r926 col / rDen col % 65536) + 1144149062913224284386671 * (r1414 col / rDen col % 65536))) + (1159009697212904245122583 * (r444 col / rDen col % 65536) + 1183560933570064406659423 * (r936 col / rDen col % 65536) + 1245621457665484072308705 * (r1424 col / rDen col % 65536))) + (1216626627475286958013040 * (r454 col / rDen col % 65536) + 1366342482394666574467022 * (r946 col / rDen col % 65536) + 1220229987086174640704072 * (r1434 col / rDen col % 65536))) + (1215514492660371740502268 * (r464 col / rDen col % 65536) + 1176217360725100487317198 * (r956 col / rDen col % 65536) + 1176421438217384910692232 * (r1444 col / rDen col % 65536))) + (1303451822413280636698593 * (r474 col / rDen col % 65536) + 1335196087198023388881144 * (r966 col / rDen col % 65536) + 1292542587626764524474872 * (r1454 col / rDen col % 65536))) + (1383194273814241806299372 * (r484 col / rDen col % 65536) + 1268517774851815734211648 * (r976 col / rDen col % 65536) + 1363187574603619417760944 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 179284410093983000082736452 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r496 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r506 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r516 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r526 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r536 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r546 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r556 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r566 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r576 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r586 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r596 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r606 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r616 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r626 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r636 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r646 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r656 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r666 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r676 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r686 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r696 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r706 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r716 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r726 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r736 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r746 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r756 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r766 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r776 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r786 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r796 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r806 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r816 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r826 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r836 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r846 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r856 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r866 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r876 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r886 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r896 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r906 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r916 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r926 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r936 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r946 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r956 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r966 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r976 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_464 (col : Nat) : specialized464 col = jrNat 464 col := by
  rfl

def alphaSpecial464 (b : Nat) : Nat :=
  sumNat (fun j => (specialized464 (20*b+j) - if 464 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_464 (b : Nat) : alphaPart 464 b = alphaSpecial464 b := by
  unfold alphaPart alphaSpecial464
  simp only [specialized_correct_464]

theorem alpha_part_464_0 : alphaPart 464 0 = 6194056770072067211380374 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_1 : alphaPart 464 1 = 7581142214813522624687623 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_2 : alphaPart 464 2 = 5010193463854274077791987 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_3 : alphaPart 464 3 = 5479130455310074569966589 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_4 : alphaPart 464 4 = 6169360472298379197268679 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_5 : alphaPart 464 5 = 5453270932844983434136666 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_6 : alphaPart 464 6 = 6989312055889853740502783 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_7 : alphaPart 464 7 = 4325037368863172915652427 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_8 : alphaPart 464 8 = 5592612742654994757121881 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_9 : alphaPart 464 9 = 7044644276972436397313807 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_10 : alphaPart 464 10 = 5968227190100502160137657 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_11 : alphaPart 464 11 = 6583134198122689617921738 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_12 : alphaPart 464 12 = 5558947018599346744929339 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_13 : alphaPart 464 13 = 5170522123060431933066519 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_14 : alphaPart 464 14 = 5921269749717267239470049 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_15 : alphaPart 464 15 = 3870251757028700128714858 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_16 : alphaPart 464 16 = 5950069969822422596654576 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_17 : alphaPart 464 17 = 5183418473477794088081099 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_18 : alphaPart 464 18 = 6189170626623154925523045 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_19 : alphaPart 464 19 = 5506077526186372723711098 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_20 : alphaPart 464 20 = 4278395222741497688198546 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_21 : alphaPart 464 21 = 5594503578320136544183195 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_22 : alphaPart 464 22 = 6304196489908415090721979 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_23 : alphaPart 464 23 = 6474356296988176715789718 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_24 : alphaPart 464 24 = 6314609730773967990595933 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_25 : alphaPart 464 25 = 5162654815056475949254229 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_26 : alphaPart 464 26 = 6572881576951804914363154 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_27 : alphaPart 464 27 = 5628709820876447951039140 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_28 : alphaPart 464 28 = 6732075047375267997747010 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_29 : alphaPart 464 29 = 5639204344115792695875875 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_30 : alphaPart 464 30 = 7278354751083258655543095 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_31 : alphaPart 464 31 = 4905490306937838277355262 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_32 : alphaPart 464 32 = 7581709352819811473383639 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_33 : alphaPart 464 33 = 8018645329853666900666081 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_34 : alphaPart 464 34 = 4297573423996009937971664 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_35 : alphaPart 464 35 = 6203601087401362420162121 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_36 : alphaPart 464 36 = 6098295678732208441339683 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_37 : alphaPart 464 37 = 5466296053999260547152513 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_38 : alphaPart 464 38 = 6561695546780128306331571 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_39 : alphaPart 464 39 = 4931210648064102782765914 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_40 : alphaPart 464 40 = 5003734396487986489397731 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_41 : alphaPart 464 41 = 6361419594189206808848071 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_42 : alphaPart 464 42 = 7148782332844466196421922 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_43 : alphaPart 464 43 = 6807952206601668690975702 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_44 : alphaPart 464 44 = 7519363080517239037796818 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_45 : alphaPart 464 45 = 4998041057630779374493636 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_46 : alphaPart 464 46 = 7770953636260528770152224 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_47 : alphaPart 464 47 = 4553861192233930204642904 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_48 : alphaPart 464 48 = 5135760912998518168370339 := by
  rw [alpha_special_eq_464]
  decide +kernel
theorem alpha_part_464_49 : alphaPart 464 49 = 7052818185834677696002636 := by
  rw [alpha_special_eq_464]
  decide +kernel

def alphaValues464 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6194056770072067211380374 else (if b < 2 then 7581142214813522624687623 else 5010193463854274077791987)) else (if b < 4 then 5479130455310074569966589 else (if b < 5 then 6169360472298379197268679 else 5453270932844983434136666))) else (if b < 9 then (if b < 7 then 6989312055889853740502783 else (if b < 8 then 4325037368863172915652427 else 5592612742654994757121881)) else (if b < 10 then 7044644276972436397313807 else (if b < 11 then 5968227190100502160137657 else 6583134198122689617921738)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5558947018599346744929339 else (if b < 14 then 5170522123060431933066519 else 5921269749717267239470049)) else (if b < 16 then 3870251757028700128714858 else (if b < 17 then 5950069969822422596654576 else 5183418473477794088081099))) else (if b < 21 then (if b < 19 then 6189170626623154925523045 else (if b < 20 then 5506077526186372723711098 else 4278395222741497688198546)) else (if b < 23 then (if b < 22 then 5594503578320136544183195 else 6304196489908415090721979) else (if b < 24 then 6474356296988176715789718 else 6314609730773967990595933))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5162654815056475949254229 else (if b < 27 then 6572881576951804914363154 else 5628709820876447951039140)) else (if b < 29 then 6732075047375267997747010 else (if b < 30 then 5639204344115792695875875 else 7278354751083258655543095))) else (if b < 34 then (if b < 32 then 4905490306937838277355262 else (if b < 33 then 7581709352819811473383639 else 8018645329853666900666081)) else (if b < 35 then 4297573423996009937971664 else (if b < 36 then 6203601087401362420162121 else 6098295678732208441339683)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5466296053999260547152513 else (if b < 39 then 6561695546780128306331571 else 4931210648064102782765914)) else (if b < 41 then 5003734396487986489397731 else (if b < 42 then 6361419594189206808848071 else 7148782332844466196421922))) else (if b < 46 then (if b < 44 then 6807952206601668690975702 else (if b < 45 then 7519363080517239037796818 else 4998041057630779374493636)) else (if b < 48 then (if b < 47 then 7770953636260528770152224 else 4553861192233930204642904) else (if b < 49 then 5135760912998518168370339 else 7052818185834677696002636))))))

theorem alpha_row_464 : alphaRow 464 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 464 380000000000000000000000000 alphaValues464
  · intro b
    fin_cases b
    · exact alpha_part_464_0
    · exact alpha_part_464_1
    · exact alpha_part_464_2
    · exact alpha_part_464_3
    · exact alpha_part_464_4
    · exact alpha_part_464_5
    · exact alpha_part_464_6
    · exact alpha_part_464_7
    · exact alpha_part_464_8
    · exact alpha_part_464_9
    · exact alpha_part_464_10
    · exact alpha_part_464_11
    · exact alpha_part_464_12
    · exact alpha_part_464_13
    · exact alpha_part_464_14
    · exact alpha_part_464_15
    · exact alpha_part_464_16
    · exact alpha_part_464_17
    · exact alpha_part_464_18
    · exact alpha_part_464_19
    · exact alpha_part_464_20
    · exact alpha_part_464_21
    · exact alpha_part_464_22
    · exact alpha_part_464_23
    · exact alpha_part_464_24
    · exact alpha_part_464_25
    · exact alpha_part_464_26
    · exact alpha_part_464_27
    · exact alpha_part_464_28
    · exact alpha_part_464_29
    · exact alpha_part_464_30
    · exact alpha_part_464_31
    · exact alpha_part_464_32
    · exact alpha_part_464_33
    · exact alpha_part_464_34
    · exact alpha_part_464_35
    · exact alpha_part_464_36
    · exact alpha_part_464_37
    · exact alpha_part_464_38
    · exact alpha_part_464_39
    · exact alpha_part_464_40
    · exact alpha_part_464_41
    · exact alpha_part_464_42
    · exact alpha_part_464_43
    · exact alpha_part_464_44
    · exact alpha_part_464_45
    · exact alpha_part_464_46
    · exact alpha_part_464_47
    · exact alpha_part_464_48
    · exact alpha_part_464_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
