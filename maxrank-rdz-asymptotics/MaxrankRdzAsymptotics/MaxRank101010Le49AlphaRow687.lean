module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized687 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1158709385339021856748468 * (r6 col / rDen col % 65536) + 1331652956830799266193128 * (r498 col / rDen col % 65536) + 1099685383536622700951410 * (r987 col / rDen col % 65536))) + (1194991801849742352184642 * (r16 col / rDen col % 65536) + 1253116018981058658527952 * (r508 col / rDen col % 65536) + 1145338963227535987952680 * (r997 col / rDen col % 65536))) + (1143080270698261003425846 * (r26 col / rDen col % 65536) + 1257151047794355434883691 * (r518 col / rDen col % 65536) + 1130916621135048723725458 * (r1007 col / rDen col % 65536))) + (1194029875764588964370136 * (r36 col / rDen col % 65536) + 1198036587774211314528600 * (r528 col / rDen col % 65536) + 1496598064956071999343716 * (r1017 col / rDen col % 65536))) + (1194138754884284536237296 * (r46 col / rDen col % 65536) + 1030992676135127638004656 * (r538 col / rDen col % 65536) + 1250570267859986609549776 * (r1027 col / rDen col % 65536))) + (1226995245922911160548244 * (r56 col / rDen col % 65536) + 1268424566938020981055000 * (r548 col / rDen col % 65536) + 1244408316986991373670494 * (r1037 col / rDen col % 65536))) + (1264639101645662627286051 * (r66 col / rDen col % 65536) + 1269453414348917429239851 * (r558 col / rDen col % 65536) + 1227058834389775252482041 * (r1047 col / rDen col % 65536))) + (1263693842014522196315216 * (r76 col / rDen col % 65536) + 1196214120780854924040366 * (r568 col / rDen col % 65536) + 1203544778156042312353632 * (r1057 col / rDen col % 65536))) + (1229109965455460488616706 * (r86 col / rDen col % 65536) + 1245380552669024476131626 * (r578 col / rDen col % 65536) + 1294771272069588653012916 * (r1067 col / rDen col % 65536))) + (1211875801816599574595948 * (r96 col / rDen col % 65536) + 1210671941463217332597717 * (r588 col / rDen col % 65536) + 1226108081029068546674748 * (r1077 col / rDen col % 65536))) + (1274544325288252911607537 * (r106 col / rDen col % 65536) + 1182304788048000355428526 * (r598 col / rDen col % 65536) + 1165470838388497697438526 * (r1087 col / rDen col % 65536))) + (1546982061271879598573734 * (r116 col / rDen col % 65536) + 804915559065626397942044 * (r608 col / rDen col % 65536) + 899255709496250436440872 * (r1097 col / rDen col % 65536))) + (1166653645787965530991324 * (r126 col / rDen col % 65536) + 1297769513953484979003496 * (r618 col / rDen col % 65536) + 1163953263499387336069766 * (r1107 col / rDen col % 65536))) + (1201541934289304688456694 * (r136 col / rDen col % 65536) + 1249324585561588088382410 * (r628 col / rDen col % 65536) + 1161029863066123338557863 * (r1117 col / rDen col % 65536))) + (1118825783880366816834758 * (r146 col / rDen col % 65536) + 1314508914492752295020619 * (r638 col / rDen col % 65536) + 1174134263902998283540482 * (r1127 col / rDen col % 65536))) + (1194319251098273993970693 * (r156 col / rDen col % 65536) + 1195438417421907127785281 * (r648 col / rDen col % 65536) + 1226775720913476875411661 * (r1137 col / rDen col % 65536))) + (1397997872876836357922720 * (r166 col / rDen col % 65536) + 1160668960880434582270144 * (r658 col / rDen col % 65536) + 1104806010477100432027198 * (r1147 col / rDen col % 65536))) + (1170150592827735095292313 * (r176 col / rDen col % 65536) + 1165736100866241454461460 * (r668 col / rDen col % 65536) + 1325321402336196795564084 * (r1157 col / rDen col % 65536))) + (1574006116367675356629142 * (r186 col / rDen col % 65536) + 1371936370745681617749826 * (r678 col / rDen col % 65536) + 1331271025601002379353651 * (r1167 col / rDen col % 65536))) + (1254707667391015681486412 * (r196 col / rDen col % 65536) + 1197333174720080187240320 * (r688 col / rDen col % 65536) + 1205162138343570924197792 * (r1177 col / rDen col % 65536))) + (1170894111502067101479540 * (r206 col / rDen col % 65536) + 1239531480666453994894788 * (r698 col / rDen col % 65536) + 1165594895651344802821013 * (r1187 col / rDen col % 65536))) + (1109041329425132640415972 * (r216 col / rDen col % 65536) + 1282409997661271824721712 * (r708 col / rDen col % 65536) + 1184921981905208661382252 * (r1197 col / rDen col % 65536))) + (1228488750647908390287412 * (r226 col / rDen col % 65536) + 1208473744153013601545168 * (r718 col / rDen col % 65536) + 1206427157314419145920388 * (r1207 col / rDen col % 65536))) + (1334628287664355102791331 * (r236 col / rDen col % 65536) + 1108134428785353425569687 * (r728 col / rDen col % 65536) + 1169808845061690054837381 * (r1217 col / rDen col % 65536))) + (1401924487927017592204704 * (r246 col / rDen col % 65536) + 1241090667527597769773482 * (r738 col / rDen col % 65536) + 1235849033699786780651584 * (r1227 col / rDen col % 65536))) + (1204671321979879978989431 * (r256 col / rDen col % 65536) + 1187733851210661548174506 * (r748 col / rDen col % 65536) + 1226100163771226878233526 * (r1237 col / rDen col % 65536))) + (1221128145872300861252608 * (r266 col / rDen col % 65536) + 1207062346021832227362304 * (r758 col / rDen col % 65536) + 1207596719795609305580950 * (r1247 col / rDen col % 65536))) + (1240765929982801059881440 * (r276 col / rDen col % 65536) + 1219093151793035682686326 * (r768 col / rDen col % 65536) + 1212816085251335627027776 * (r1257 col / rDen col % 65536))) + (1199745620129981436033028 * (r286 col / rDen col % 65536) + 1212712689016276628827015 * (r778 col / rDen col % 65536) + 1180055879845195293406588 * (r1267 col / rDen col % 65536))) + (1065502191200571219664794 * (r296 col / rDen col % 65536) + 1086567505228621657568762 * (r788 col / rDen col % 65536) + 1399086412299452536005513 * (r1277 col / rDen col % 65536))) + (1254501386147007301822996 * (r306 col / rDen col % 65536) + 1201653882700649503077416 * (r798 col / rDen col % 65536) + 1197746146834410739074376 * (r1287 col / rDen col % 65536))) + (1206720571352522216197078 * (r316 col / rDen col % 65536) + 1203820518179286616570618 * (r808 col / rDen col % 65536) + 1252292010683293763344375 * (r1297 col / rDen col % 65536))) + (1251926863417356574083401 * (r326 col / rDen col % 65536) + 1216149499106667024844076 * (r818 col / rDen col % 65536) + 1224341470656018498711020 * (r1307 col / rDen col % 65536))) + (1098042103543698211500718 * (r336 col / rDen col % 65536) + 1107835104922683844525116 * (r828 col / rDen col % 65536) + 1509591568514893439122306 * (r1317 col / rDen col % 65536))) + (1222115907441685246597372 * (r346 col / rDen col % 65536) + 1202985000904633095770329 * (r838 col / rDen col % 65536) + 987749232652773953933404 * (r1327 col / rDen col % 65536))) + (1173161467634200890540480 * (r356 col / rDen col % 65536) + 1187258540554480706900992 * (r848 col / rDen col % 65536) + 1223903454532205121606400 * (r1337 col / rDen col % 65536))) + (1130094077755926831870902 * (r366 col / rDen col % 65536) + 817933823463503009722354 * (r858 col / rDen col % 65536) + 1301608330677874739356459 * (r1347 col / rDen col % 65536))) + (915458759582536783445953 * (r376 col / rDen col % 65536) + 1342597442392095023736436 * (r868 col / rDen col % 65536) + 1067857117212243880970356 * (r1357 col / rDen col % 65536))) + (1118403804408581791215151 * (r386 col / rDen col % 65536) + 1168205525633257264090201 * (r878 col / rDen col % 65536) + 1261993154296554565079647 * (r1367 col / rDen col % 65536))) + (1316846388162195996955447 * (r396 col / rDen col % 65536) + 1267473555997066359113962 * (r888 col / rDen col % 65536) + 1250744726325338031345862 * (r1377 col / rDen col % 65536))) + (1217667249254929568546656 * (r406 col / rDen col % 65536) + 1203697497230904590561308 * (r898 col / rDen col % 65536) + 1206554993838383580173416 * (r1387 col / rDen col % 65536))) + (1334216843093108131098776 * (r416 col / rDen col % 65536) + 1227496131235363781332351 * (r908 col / rDen col % 65536) + 1280475568324341688568104 * (r1397 col / rDen col % 65536))) + (1066773988307708554109372 * (r426 col / rDen col % 65536) + 1359622517147393357317264 * (r918 col / rDen col % 65536) + 1141868013735645422756764 * (r1407 col / rDen col % 65536))) + (1239119351089300537205284 * (r436 col / rDen col % 65536) + 1175811513015916724840916 * (r928 col / rDen col % 65536) + 1128598534531098080101456 * (r1417 col / rDen col % 65536))) + (1209777577067670572872351 * (r446 col / rDen col % 65536) + 1052265432802548487366852 * (r938 col / rDen col % 65536) + 1206280978617738071116476 * (r1427 col / rDen col % 65536))) + (1179938757330077764112371 * (r456 col / rDen col % 65536) + 1199005068109908952654851 * (r948 col / rDen col % 65536) + 1215376546176068657841241 * (r1437 col / rDen col % 65536))) + (1242267532362059536960476 * (r466 col / rDen col % 65536) + 1192622132534926235890796 * (r958 col / rDen col % 65536) + 1188774943212154787812176 * (r1447 col / rDen col % 65536))) + (1200798889966759737746830 * (r476 col / rDen col % 65536) + 1034589892537409025710058 * (r968 col / rDen col % 65536) + 1220966211221075654160259 * (r1457 col / rDen col % 65536))) + (1224419775643210027904771 * (r486 col / rDen col % 65536) + 1175000152504500387687546 * (r978 col / rDen col % 65536) + 1203981670204032849715470 * (r1467 col / rDen col % 65536))) : Nat) - 32768 * 177625040795084360612179734 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r987 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r997 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1007 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1017 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1027 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1037 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1047 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1057 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1067 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1077 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1087 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1097 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1107 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1117 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1127 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1137 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1147 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1157 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1167 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1177 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1187 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1197 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1207 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1217 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1227 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1237 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1247 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1257 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1267 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1277 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1287 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1297 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1307 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1317 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1327 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1337 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1347 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1357 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1367 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1377 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1387 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1397 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1407 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1417 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1427 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1437 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1447 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1457 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1467 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_687 (col : Nat) : specialized687 col = jrNat 687 col := by
  rfl

def alphaSpecial687 (b : Nat) : Nat :=
  sumNat (fun j => (specialized687 (20*b+j) - if 687 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_687 (b : Nat) : alphaPart 687 b = alphaSpecial687 b := by
  unfold alphaPart alphaSpecial687
  simp only [specialized_correct_687]

theorem alpha_part_687_0 : alphaPart 687 0 = 8822469444347742411919036 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_1 : alphaPart 687 1 = 5531144990996329577078570 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_2 : alphaPart 687 2 = 6507821289035059625782591 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_3 : alphaPart 687 3 = 4920750079072430902120351 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_4 : alphaPart 687 4 = 5604523348396353925363868 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_5 : alphaPart 687 5 = 6071401716628816709556074 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_6 : alphaPart 687 6 = 7095976723985729602366797 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_7 : alphaPart 687 7 = 5816151714169690009339687 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_8 : alphaPart 687 8 = 4380821252235428724037975 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_9 : alphaPart 687 9 = 5254802390635827965910226 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_10 : alphaPart 687 10 = 4476374870810445236956644 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_11 : alphaPart 687 11 = 6699395193145746620240759 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_12 : alphaPart 687 12 = 6709160889230773585768059 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_13 : alphaPart 687 13 = 8400367597785884115777303 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_14 : alphaPart 687 14 = 4689987954289481832474935 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_15 : alphaPart 687 15 = 4872688633564196565261408 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_16 : alphaPart 687 16 = 5595689526703839572394579 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_17 : alphaPart 687 17 = 3685006805842356181258022 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_18 : alphaPart 687 18 = 6729242231404823777592943 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_19 : alphaPart 687 19 = 4672552702924231231497948 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_20 : alphaPart 687 20 = 4750736095918076178693554 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_21 : alphaPart 687 21 = 6350787211236748011728193 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_22 : alphaPart 687 22 = 5348560118166499656937788 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_23 : alphaPart 687 23 = 6317747966364727732418699 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_24 : alphaPart 687 24 = 5371765806773090480833096 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_25 : alphaPart 687 25 = 5775126986439216834644573 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_26 : alphaPart 687 26 = 5989731409586365522256841 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_27 : alphaPart 687 27 = 5476229950962699796942695 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_28 : alphaPart 687 28 = 7137145385919100261570733 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_29 : alphaPart 687 29 = 7536592015755140092142923 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_30 : alphaPart 687 30 = 5194019671800243018867620 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_31 : alphaPart 687 31 = 6446925884444383876209411 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_32 : alphaPart 687 32 = 4570071171414206222285488 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_33 : alphaPart 687 33 = 6660672477672978322192543 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_34 : alphaPart 687 34 = 4957600919248748441947429 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_35 : alphaPart 687 35 = 5663039684380982478267106 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_36 : alphaPart 687 36 = 8063151468064586648616747 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_37 : alphaPart 687 37 = 6193004707148456927381993 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_38 : alphaPart 687 38 = 6420570147283448705052593 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_39 : alphaPart 687 39 = 7941270442108772404373860 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_40 : alphaPart 687 40 = 5237894688399685617454178 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_41 : alphaPart 687 41 = 4840704464733708224950001 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_42 : alphaPart 687 42 = 6548119400335512233395662 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_43 : alphaPart 687 43 = 5520542288303593840923817 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_44 : alphaPart 687 44 = 6394754313541617164555508 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_45 : alphaPart 687 45 = 5475327045592811201598959 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_46 : alphaPart 687 46 = 8214145313135156919502661 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_47 : alphaPart 687 47 = 5491518740584748425706283 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_48 : alphaPart 687 48 = 4378293225133655640995088 := by
  rw [alpha_special_eq_687]
  decide +kernel
theorem alpha_part_687_49 : alphaPart 687 49 = 6847091218271442819936275 := by
  rw [alpha_special_eq_687]
  decide +kernel

def alphaValues687 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 8822469444347742411919036 else (if b < 2 then 5531144990996329577078570 else 6507821289035059625782591)) else (if b < 4 then 4920750079072430902120351 else (if b < 5 then 5604523348396353925363868 else 6071401716628816709556074))) else (if b < 9 then (if b < 7 then 7095976723985729602366797 else (if b < 8 then 5816151714169690009339687 else 4380821252235428724037975)) else (if b < 10 then 5254802390635827965910226 else (if b < 11 then 4476374870810445236956644 else 6699395193145746620240759)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6709160889230773585768059 else (if b < 14 then 8400367597785884115777303 else 4689987954289481832474935)) else (if b < 16 then 4872688633564196565261408 else (if b < 17 then 5595689526703839572394579 else 3685006805842356181258022))) else (if b < 21 then (if b < 19 then 6729242231404823777592943 else (if b < 20 then 4672552702924231231497948 else 4750736095918076178693554)) else (if b < 23 then (if b < 22 then 6350787211236748011728193 else 5348560118166499656937788) else (if b < 24 then 6317747966364727732418699 else 5371765806773090480833096))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5775126986439216834644573 else (if b < 27 then 5989731409586365522256841 else 5476229950962699796942695)) else (if b < 29 then 7137145385919100261570733 else (if b < 30 then 7536592015755140092142923 else 5194019671800243018867620))) else (if b < 34 then (if b < 32 then 6446925884444383876209411 else (if b < 33 then 4570071171414206222285488 else 6660672477672978322192543)) else (if b < 35 then 4957600919248748441947429 else (if b < 36 then 5663039684380982478267106 else 8063151468064586648616747)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6193004707148456927381993 else (if b < 39 then 6420570147283448705052593 else 7941270442108772404373860)) else (if b < 41 then 5237894688399685617454178 else (if b < 42 then 4840704464733708224950001 else 6548119400335512233395662))) else (if b < 46 then (if b < 44 then 5520542288303593840923817 else (if b < 45 then 6394754313541617164555508 else 5475327045592811201598959)) else (if b < 48 then (if b < 47 then 8214145313135156919502661 else 5491518740584748425706283) else (if b < 49 then 4378293225133655640995088 else 6847091218271442819936275))))))

theorem alpha_row_687 : alphaRow 687 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 687 380000000000000000000000000 alphaValues687
  · intro b
    fin_cases b
    · exact alpha_part_687_0
    · exact alpha_part_687_1
    · exact alpha_part_687_2
    · exact alpha_part_687_3
    · exact alpha_part_687_4
    · exact alpha_part_687_5
    · exact alpha_part_687_6
    · exact alpha_part_687_7
    · exact alpha_part_687_8
    · exact alpha_part_687_9
    · exact alpha_part_687_10
    · exact alpha_part_687_11
    · exact alpha_part_687_12
    · exact alpha_part_687_13
    · exact alpha_part_687_14
    · exact alpha_part_687_15
    · exact alpha_part_687_16
    · exact alpha_part_687_17
    · exact alpha_part_687_18
    · exact alpha_part_687_19
    · exact alpha_part_687_20
    · exact alpha_part_687_21
    · exact alpha_part_687_22
    · exact alpha_part_687_23
    · exact alpha_part_687_24
    · exact alpha_part_687_25
    · exact alpha_part_687_26
    · exact alpha_part_687_27
    · exact alpha_part_687_28
    · exact alpha_part_687_29
    · exact alpha_part_687_30
    · exact alpha_part_687_31
    · exact alpha_part_687_32
    · exact alpha_part_687_33
    · exact alpha_part_687_34
    · exact alpha_part_687_35
    · exact alpha_part_687_36
    · exact alpha_part_687_37
    · exact alpha_part_687_38
    · exact alpha_part_687_39
    · exact alpha_part_687_40
    · exact alpha_part_687_41
    · exact alpha_part_687_42
    · exact alpha_part_687_43
    · exact alpha_part_687_44
    · exact alpha_part_687_45
    · exact alpha_part_687_46
    · exact alpha_part_687_47
    · exact alpha_part_687_48
    · exact alpha_part_687_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
