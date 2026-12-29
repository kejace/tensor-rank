module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized878 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1249778793912223143334936 * (r8 col / rDen col % 65536) + 1228903362544240903296016 * (r497 col / rDen col % 65536) + 1219992191377619715521590 * (r988 col / rDen col % 65536))) + (1121998012060392856583142 * (r18 col / rDen col % 65536) + 1419396611140494324508426 * (r507 col / rDen col % 65536) + 1132773772683294061784551 * (r998 col / rDen col % 65536))) + (1389424065518828744803960 * (r28 col / rDen col % 65536) + 1495436534715555516193088 * (r517 col / rDen col % 65536) + 1526239874032644404730328 * (r1008 col / rDen col % 65536))) + (1135981583195881607326742 * (r38 col / rDen col % 65536) + 1176082761827107643007932 * (r527 col / rDen col % 65536) + 1328142764268844202389082 * (r1018 col / rDen col % 65536))) + (1084458769535216135664740 * (r48 col / rDen col % 65536) + 1130483702841253368622069 * (r537 col / rDen col % 65536) + 1319321375085340442489044 * (r1028 col / rDen col % 65536))) + (1302807656568844481919732 * (r58 col / rDen col % 65536) + 1037462016752933198016168 * (r547 col / rDen col % 65536) + 1139754449653020958926338 * (r1038 col / rDen col % 65536))) + (1217927789288317852128482 * (r68 col / rDen col % 65536) + 1249562849813512843947951 * (r557 col / rDen col % 65536) + 1257145915116117056426526 * (r1048 col / rDen col % 65536))) + (1198627904729098671871072 * (r78 col / rDen col % 65536) + 1274414907746261318512522 * (r567 col / rDen col % 65536) + 1199461881174064954755520 * (r1058 col / rDen col % 65536))) + (1163066654600946596946694 * (r88 col / rDen col % 65536) + 1245521507335561057787581 * (r577 col / rDen col % 65536) + 1188775699390109316404286 * (r1068 col / rDen col % 65536))) + (1074636236410441354757994 * (r98 col / rDen col % 65536) + 1112700314927243378327675 * (r587 col / rDen col % 65536) + 1265895993934612397983758 * (r1078 col / rDen col % 65536))) + (1174865518307792238476826 * (r108 col / rDen col % 65536) + 1199880786680463231009096 * (r597 col / rDen col % 65536) + 1212236853276076209600596 * (r1088 col / rDen col % 65536))) + (1170771113935482213880176 * (r118 col / rDen col % 65536) + 1223822501711979894121896 * (r607 col / rDen col % 65536) + 1191532954053959888452376 * (r1098 col / rDen col % 65536))) + (1059774753602403946480935 * (r128 col / rDen col % 65536) + 1265728827814791155056286 * (r617 col / rDen col % 65536) + 1004308850578830877696866 * (r1108 col / rDen col % 65536))) + (1250787036615736380225926 * (r138 col / rDen col % 65536) + 1138824362798375684894176 * (r627 col / rDen col % 65536) + 1170062733938310875902288 * (r1118 col / rDen col % 65536))) + (1193520008833674548493627 * (r148 col / rDen col % 65536) + 1213888338299983794228379 * (r637 col / rDen col % 65536) + 1153935533695335857686609 * (r1128 col / rDen col % 65536))) + (1025246442189301986074716 * (r158 col / rDen col % 65536) + 1416797275052404176138826 * (r647 col / rDen col % 65536) + 1099607640394686512837016 * (r1138 col / rDen col % 65536))) + (1038029697104657776876459 * (r168 col / rDen col % 65536) + 1124461597358100769292585 * (r657 col / rDen col % 65536) + 1328249160621591738277339 * (r1148 col / rDen col % 65536))) + (1163250371510800444117948 * (r178 col / rDen col % 65536) + 1193010457128892003591243 * (r667 col / rDen col % 65536) + 1395559264323499549908052 * (r1158 col / rDen col % 65536))) + (1188758598385429170813747 * (r188 col / rDen col % 65536) + 1223077039114486603699258 * (r677 col / rDen col % 65536) + 1135695359813951844399358 * (r1168 col / rDen col % 65536))) + (1192837862701122054910564 * (r198 col / rDen col % 65536) + 1201575516675353565704752 * (r687 col / rDen col % 65536) + 1234876566692687649435084 * (r1178 col / rDen col % 65536))) + (1101380486142021123496825 * (r208 col / rDen col % 65536) + 1255830841568449501146473 * (r697 col / rDen col % 65536) + 1188724512799346757890689 * (r1188 col / rDen col % 65536))) + (1209328436237140021999267 * (r218 col / rDen col % 65536) + 1208464016334243270263011 * (r707 col / rDen col % 65536) + 1205308080028829499424361 * (r1198 col / rDen col % 65536))) + (1166832260781919743302278 * (r228 col / rDen col % 65536) + 1235273425966466844951244 * (r717 col / rDen col % 65536) + 1178125414396283521586290 * (r1208 col / rDen col % 65536))) + (1213298254968079326913441 * (r238 col / rDen col % 65536) + 1211426974682952201787450 * (r727 col / rDen col % 65536) + 1273540512861735000146986 * (r1218 col / rDen col % 65536))) + (985858152038636566140553 * (r248 col / rDen col % 65536) + 1301578071154057217899102 * (r737 col / rDen col % 65536) + 1121460483202038918612958 * (r1228 col / rDen col % 65536))) + (1213094059289132847106864 * (r258 col / rDen col % 65536) + 1252819896208232597724816 * (r747 col / rDen col % 65536) + 1210747708199556001697971 * (r1238 col / rDen col % 65536))) + (1254943912371650315650039 * (r268 col / rDen col % 65536) + 1202222511523144837262386 * (r757 col / rDen col % 65536) + 1204205068500675323692606 * (r1248 col / rDen col % 65536))) + (1292366771130988160865492 * (r278 col / rDen col % 65536) + 906608408792695394054952 * (r767 col / rDen col % 65536) + 1026922582486739896814792 * (r1258 col / rDen col % 65536))) + (1184904869225401828649245 * (r288 col / rDen col % 65536) + 1132411305398571864192913 * (r777 col / rDen col % 65536) + 1232321122348191282588853 * (r1268 col / rDen col % 65536))) + (1359616203272808814562953 * (r298 col / rDen col % 65536) + 1164677121483737941950042 * (r787 col / rDen col % 65536) + 1182978839127822321777994 * (r1278 col / rDen col % 65536))) + (1182591461137700355918300 * (r308 col / rDen col % 65536) + 1212244941160210785641219 * (r797 col / rDen col % 65536) + 1195135816010973645829524 * (r1288 col / rDen col % 65536))) + (1330807751927249529707360 * (r318 col / rDen col % 65536) + 1066100304320871913072873 * (r807 col / rDen col % 65536) + 1136359093360609223281504 * (r1298 col / rDen col % 65536))) + (1208470943650572667201203 * (r328 col / rDen col % 65536) + 1209840284387567290939856 * (r817 col / rDen col % 65536) + 1190355033886704605114736 * (r1308 col / rDen col % 65536))) + (1030456001758363817595472 * (r338 col / rDen col % 65536) + 1161520994854677548547094 * (r827 col / rDen col % 65536) + 1332821736050625374007928 * (r1318 col / rDen col % 65536))) + (1193712649050534825205179 * (r348 col / rDen col % 65536) + 1196216257964394527215027 * (r837 col / rDen col % 65536) + 1310199988374513518644009 * (r1328 col / rDen col % 65536))) + (1130547534186611146833264 * (r358 col / rDen col % 65536) + 763906650175623456695432 * (r847 col / rDen col % 65536) + 1324277192246372640378168 * (r1338 col / rDen col % 65536))) + (1161600361589686290572809 * (r368 col / rDen col % 65536) + 1174546678037662662263449 * (r857 col / rDen col % 65536) + 1225582351734886001100825 * (r1348 col / rDen col % 65536))) + (1208001068027636267735334 * (r378 col / rDen col % 65536) + 1208389996420826865898627 * (r867 col / rDen col % 65536) + 1291098629682647915597458 * (r1358 col / rDen col % 65536))) + (1232261698825376902028266 * (r388 col / rDen col % 65536) + 1169557227423290274415438 * (r877 col / rDen col % 65536) + 1154293915963341883525996 * (r1368 col / rDen col % 65536))) + (1194629758211191132871482 * (r398 col / rDen col % 65536) + 1239294620612447559993997 * (r887 col / rDen col % 65536) + 1178023812263533744321522 * (r1378 col / rDen col % 65536))) + (1229734855446886472601616 * (r408 col / rDen col % 65536) + 1135998537509251144365376 * (r897 col / rDen col % 65536) + 1112619112599166446394996 * (r1388 col / rDen col % 65536))) + (1214847977967937243313332 * (r418 col / rDen col % 65536) + 1191993095092623167700969 * (r907 col / rDen col % 65536) + 1190673394181680953934324 * (r1398 col / rDen col % 65536))) + (1202574963608274321317326 * (r428 col / rDen col % 65536) + 1215571540054363511045926 * (r917 col / rDen col % 65536) + 1190949644508102578197861 * (r1408 col / rDen col % 65536))) + (951503027003290846322221 * (r438 col / rDen col % 65536) + 852678748499989357066376 * (r927 col / rDen col % 65536) + 1490024245385511419075176 * (r1418 col / rDen col % 65536))) + (1062062599164933625671436 * (r448 col / rDen col % 65536) + 1082631900618156673879393 * (r937 col / rDen col % 65536) + 1332292985138776939260556 * (r1428 col / rDen col % 65536))) + (1135319232187188673202743 * (r458 col / rDen col % 65536) + 1173992280414292197756439 * (r947 col / rDen col % 65536) + 1240570337274635040786305 * (r1438 col / rDen col % 65536))) + (1119614157119178943317211 * (r468 col / rDen col % 65536) + 1262661735135405092640104 * (r957 col / rDen col % 65536) + 1178269277565726375112696 * (r1448 col / rDen col % 65536))) + (1167662232704451724863504 * (r478 col / rDen col % 65536) + 1069027806843937132754178 * (r967 col / rDen col % 65536) + 1266239784239947604320520 * (r1458 col / rDen col % 65536))) + (1352912049719616273115134 * (r488 col / rDen col % 65536) + 1127567225675244910021212 * (r977 col / rDen col % 65536) + 1155180259701832292613794 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 175466437036568839428207871 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_878 (col : Nat) : specialized878 col = jrNat 878 col := by
  rfl

def alphaSpecial878 (b : Nat) : Nat :=
  sumNat (fun j => (specialized878 (20*b+j) - if 878 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_878 (b : Nat) : alphaPart 878 b = alphaSpecial878 b := by
  unfold alphaPart alphaSpecial878
  simp only [specialized_correct_878]

theorem alpha_part_878_0 : alphaPart 878 0 = 4727213766376871595089570 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_1 : alphaPart 878 1 = 4262674924970210306688692 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_2 : alphaPart 878 2 = 5557689902561663724869167 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_3 : alphaPart 878 3 = 7063710940358916346835169 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_4 : alphaPart 878 4 = 6645599092620409474367951 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_5 : alphaPart 878 5 = 6298032619190772977162722 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_6 : alphaPart 878 6 = 5787060747953810379145538 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_7 : alphaPart 878 7 = 5465837553788195662126901 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_8 : alphaPart 878 8 = 5674289184265565654896547 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_9 : alphaPart 878 9 = 6714006339507635203673994 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_10 : alphaPart 878 10 = 6321623376150222646110721 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_11 : alphaPart 878 11 = 6814361442894988158591252 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_12 : alphaPart 878 12 = 5828644903175516061899829 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_13 : alphaPart 878 13 = 3817098927134737655753722 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_14 : alphaPart 878 14 = 4399241776759053311375201 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_15 : alphaPart 878 15 = 4796748842918044664838821 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_16 : alphaPart 878 16 = 5829423426420041299685530 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_17 : alphaPart 878 17 = 5120431637329978971140512 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_18 : alphaPart 878 18 = 8164754434276326727028853 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_19 : alphaPart 878 19 = 5918411227233155167819409 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_20 : alphaPart 878 20 = 5588570676631348984370834 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_21 : alphaPart 878 21 = 8313785996685028190583163 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_22 : alphaPart 878 22 = 4746248093665033845335480 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_23 : alphaPart 878 23 = 5335859969528705677298622 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_24 : alphaPart 878 24 = 5488670481966041448598913 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_25 : alphaPart 878 25 = 7163124367650465300834020 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_26 : alphaPart 878 26 = 6292603686932562212663760 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_27 : alphaPart 878 27 = 7109694673679361884633904 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_28 : alphaPart 878 28 = 7133360597950705762979701 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_29 : alphaPart 878 29 = 5569407217790108589817711 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_30 : alphaPart 878 30 = 6092663318875909394513819 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_31 : alphaPart 878 31 = 6195581013837094578523959 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_32 : alphaPart 878 32 = 6112069693237440572917028 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_33 : alphaPart 878 33 = 6590764735503197465042465 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_34 : alphaPart 878 34 = 5540162778637622155962553 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_35 : alphaPart 878 35 = 7938654791354187017171782 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_36 : alphaPart 878 36 = 6517077672297896179213804 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_37 : alphaPart 878 37 = 7415774862853216568989048 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_38 : alphaPart 878 38 = 6284123583705512197711017 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_39 : alphaPart 878 39 = 6054473836001580945395786 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_40 : alphaPart 878 40 = 6251699560928079687757147 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_41 : alphaPart 878 41 = 5181749956901692183083348 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_42 : alphaPart 878 42 = 6389618823974529622682619 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_43 : alphaPart 878 43 = 6886504770635514960175571 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_44 : alphaPart 878 44 = 8878803889336666904122138 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_45 : alphaPart 878 45 = 7293764265826468762578164 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_46 : alphaPart 878 46 = 5548057126218273659395883 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_47 : alphaPart 878 47 = 5072835121027147500206644 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_48 : alphaPart 878 48 = 5533697026177485931174716 := by
  rw [alpha_special_eq_878]
  decide +kernel
theorem alpha_part_878_49 : alphaPart 878 49 = 5886146698568461113483419 := by
  rw [alpha_special_eq_878]
  decide +kernel

def alphaValues878 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4727213766376871595089570 else (if b < 2 then 4262674924970210306688692 else 5557689902561663724869167)) else (if b < 4 then 7063710940358916346835169 else (if b < 5 then 6645599092620409474367951 else 6298032619190772977162722))) else (if b < 9 then (if b < 7 then 5787060747953810379145538 else (if b < 8 then 5465837553788195662126901 else 5674289184265565654896547)) else (if b < 10 then 6714006339507635203673994 else (if b < 11 then 6321623376150222646110721 else 6814361442894988158591252)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5828644903175516061899829 else (if b < 14 then 3817098927134737655753722 else 4399241776759053311375201)) else (if b < 16 then 4796748842918044664838821 else (if b < 17 then 5829423426420041299685530 else 5120431637329978971140512))) else (if b < 21 then (if b < 19 then 8164754434276326727028853 else (if b < 20 then 5918411227233155167819409 else 5588570676631348984370834)) else (if b < 23 then (if b < 22 then 8313785996685028190583163 else 4746248093665033845335480) else (if b < 24 then 5335859969528705677298622 else 5488670481966041448598913))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7163124367650465300834020 else (if b < 27 then 6292603686932562212663760 else 7109694673679361884633904)) else (if b < 29 then 7133360597950705762979701 else (if b < 30 then 5569407217790108589817711 else 6092663318875909394513819))) else (if b < 34 then (if b < 32 then 6195581013837094578523959 else (if b < 33 then 6112069693237440572917028 else 6590764735503197465042465)) else (if b < 35 then 5540162778637622155962553 else (if b < 36 then 7938654791354187017171782 else 6517077672297896179213804)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7415774862853216568989048 else (if b < 39 then 6284123583705512197711017 else 6054473836001580945395786)) else (if b < 41 then 6251699560928079687757147 else (if b < 42 then 5181749956901692183083348 else 6389618823974529622682619))) else (if b < 46 then (if b < 44 then 6886504770635514960175571 else (if b < 45 then 8878803889336666904122138 else 7293764265826468762578164)) else (if b < 48 then (if b < 47 then 5548057126218273659395883 else 5072835121027147500206644) else (if b < 49 then 5533697026177485931174716 else 5886146698568461113483419))))))

theorem alpha_row_878 : alphaRow 878 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 878 380000000000000000000000000 alphaValues878
  · intro b
    fin_cases b
    · exact alpha_part_878_0
    · exact alpha_part_878_1
    · exact alpha_part_878_2
    · exact alpha_part_878_3
    · exact alpha_part_878_4
    · exact alpha_part_878_5
    · exact alpha_part_878_6
    · exact alpha_part_878_7
    · exact alpha_part_878_8
    · exact alpha_part_878_9
    · exact alpha_part_878_10
    · exact alpha_part_878_11
    · exact alpha_part_878_12
    · exact alpha_part_878_13
    · exact alpha_part_878_14
    · exact alpha_part_878_15
    · exact alpha_part_878_16
    · exact alpha_part_878_17
    · exact alpha_part_878_18
    · exact alpha_part_878_19
    · exact alpha_part_878_20
    · exact alpha_part_878_21
    · exact alpha_part_878_22
    · exact alpha_part_878_23
    · exact alpha_part_878_24
    · exact alpha_part_878_25
    · exact alpha_part_878_26
    · exact alpha_part_878_27
    · exact alpha_part_878_28
    · exact alpha_part_878_29
    · exact alpha_part_878_30
    · exact alpha_part_878_31
    · exact alpha_part_878_32
    · exact alpha_part_878_33
    · exact alpha_part_878_34
    · exact alpha_part_878_35
    · exact alpha_part_878_36
    · exact alpha_part_878_37
    · exact alpha_part_878_38
    · exact alpha_part_878_39
    · exact alpha_part_878_40
    · exact alpha_part_878_41
    · exact alpha_part_878_42
    · exact alpha_part_878_43
    · exact alpha_part_878_44
    · exact alpha_part_878_45
    · exact alpha_part_878_46
    · exact alpha_part_878_47
    · exact alpha_part_878_48
    · exact alpha_part_878_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
