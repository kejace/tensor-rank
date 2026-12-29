module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized132 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1217216496658565294267567 * (r1 col / rDen col % 65536) + 1087421484595826907969472 * (r493 col / rDen col % 65536) + 1189858711195265283841600 * (r982 col / rDen col % 65536))) + (1391851128081325349165921 * (r11 col / rDen col % 65536) + 1228899015584076705236876 * (r503 col / rDen col % 65536) + 1230883650554563448666636 * (r992 col / rDen col % 65536))) + (1118154826897175892271053 * (r21 col / rDen col % 65536) + 1220814094705139079683157 * (r513 col / rDen col % 65536) + 1190173341358530485983289 * (r1002 col / rDen col % 65536))) + (1198722867202114904686888 * (r31 col / rDen col % 65536) + 1188790332687445762561278 * (r523 col / rDen col % 65536) + 1282399821056471428333420 * (r1012 col / rDen col % 65536))) + (1375793215501325561537944 * (r41 col / rDen col % 65536) + 1065453745878434322446908 * (r533 col / rDen col % 65536) + 1034747988212211617344360 * (r1022 col / rDen col % 65536))) + (1206197194404571851338104 * (r51 col / rDen col % 65536) + 1150457643010416967395828 * (r543 col / rDen col % 65536) + 1210121529864203168971222 * (r1032 col / rDen col % 65536))) + (1319194576638729731739674 * (r61 col / rDen col % 65536) + 1160539770170867404969042 * (r553 col / rDen col % 65536) + 1088286261708367645942669 * (r1042 col / rDen col % 65536))) + (1294985835153675168120384 * (r71 col / rDen col % 65536) + 1138601881264890816423936 * (r563 col / rDen col % 65536) + 1151625509631521395050656 * (r1052 col / rDen col % 65536))) + (1189004561441979018634636 * (r81 col / rDen col % 65536) + 1078608377553845969731984 * (r573 col / rDen col % 65536) + 1251405256173239408779696 * (r1062 col / rDen col % 65536))) + (1468455885577571228846091 * (r91 col / rDen col % 65536) + 1053349967537782245647719 * (r583 col / rDen col % 65536) + 1065700380100020820370821 * (r1072 col / rDen col % 65536))) + (1230631405543610129428240 * (r101 col / rDen col % 65536) + 1229629832902017830953408 * (r593 col / rDen col % 65536) + 1213459360282148108623728 * (r1082 col / rDen col % 65536))) + (1138165184505801105171388 * (r111 col / rDen col % 65536) + 1219259067491530317823396 * (r603 col / rDen col % 65536) + 1200912761601870996399216 * (r1092 col / rDen col % 65536))) + (1287744733752809602837574 * (r121 col / rDen col % 65536) + 1405077653383143545127243 * (r613 col / rDen col % 65536) + 1369731973991924463677682 * (r1102 col / rDen col % 65536))) + (1246179307125752456405248 * (r131 col / rDen col % 65536) + 1182718253918984874948536 * (r623 col / rDen col % 65536) + 1160760892462961158032256 * (r1112 col / rDen col % 65536))) + (1074519036132231902278920 * (r141 col / rDen col % 65536) + 1211068603998688950553632 * (r633 col / rDen col % 65536) + 1207437449900052735675920 * (r1122 col / rDen col % 65536))) + (1198590410701625380670998 * (r151 col / rDen col % 65536) + 1184779347281034363428308 * (r643 col / rDen col % 65536) + 1246560530874639194512120 * (r1132 col / rDen col % 65536))) + (1237766920716343228609129 * (r161 col / rDen col % 65536) + 1157164238183975811454383 * (r653 col / rDen col % 65536) + 1092317797599842758207015 * (r1142 col / rDen col % 65536))) + (1240376698144183028136532 * (r171 col / rDen col % 65536) + 1070176034883517674265640 * (r663 col / rDen col % 65536) + 1144677782659279772784850 * (r1152 col / rDen col % 65536))) + (1155125796982539597203881 * (r181 col / rDen col % 65536) + 1275928282242466303238316 * (r673 col / rDen col % 65536) + 1120552964527811207548684 * (r1162 col / rDen col % 65536))) + (1150880759141300932968756 * (r191 col / rDen col % 65536) + 1297528546970357236138456 * (r683 col / rDen col % 65536) + 1079438509002732934176862 * (r1172 col / rDen col % 65536))) + (1197816963134509444653418 * (r201 col / rDen col % 65536) + 1218618892084454227890988 * (r693 col / rDen col % 65536) + 1208416696051120865584750 * (r1182 col / rDen col % 65536))) + (1204807131433632088588584 * (r211 col / rDen col % 65536) + 1220372063276008119878489 * (r703 col / rDen col % 65536) + 1195547467108189739397480 * (r1192 col / rDen col % 65536))) + (1100446036705144023125046 * (r221 col / rDen col % 65536) + 1341545617867072422631026 * (r713 col / rDen col % 65536) + 956683368056117849190971 * (r1202 col / rDen col % 65536))) + (1005160633816893810844310 * (r231 col / rDen col % 65536) + 1179825224169138688378522 * (r723 col / rDen col % 65536) + 1240936163761606217921935 * (r1212 col / rDen col % 65536))) + (1325257183740417409601608 * (r241 col / rDen col % 65536) + 1375851927681942248190514 * (r733 col / rDen col % 65536) + 1413781490141976651414032 * (r1222 col / rDen col % 65536))) + (1079090684516425832210098 * (r251 col / rDen col % 65536) + 1092406805896126764816769 * (r743 col / rDen col % 65536) + 1293402765519501395144722 * (r1232 col / rDen col % 65536))) + (1134854024107225809173446 * (r261 col / rDen col % 65536) + 1242421785709143193076736 * (r753 col / rDen col % 65536) + 1163118132967789656659968 * (r1242 col / rDen col % 65536))) + (1096932720257250924713252 * (r271 col / rDen col % 65536) + 1200063702571534855186683 * (r763 col / rDen col % 65536) + 1236064970255726391646284 * (r1252 col / rDen col % 65536))) + (1230793271584219386674440 * (r281 col / rDen col % 65536) + 1199658125628416713195039 * (r773 col / rDen col % 65536) + 1206893225950612452352504 * (r1262 col / rDen col % 65536))) + (1235896199753582090600405 * (r291 col / rDen col % 65536) + 1204580811035242753522466 * (r783 col / rDen col % 65536) + 1208560721384918285896586 * (r1272 col / rDen col % 65536))) + (1116725859326620762096936 * (r301 col / rDen col % 65536) + 1360246994757344675506336 * (r793 col / rDen col % 65536) + 1042811612414551902342820 * (r1282 col / rDen col % 65536))) + (1209839781935960769809645 * (r311 col / rDen col % 65536) + 1116826690021458879044572 * (r803 col / rDen col % 65536) + 1208383071409236880943692 * (r1292 col / rDen col % 65536))) + (1348127147722642701932578 * (r321 col / rDen col % 65536) + 942099453072576758408341 * (r813 col / rDen col % 65536) + 1052999958591123659029546 * (r1302 col / rDen col % 65536))) + (1207393001371570075025476 * (r331 col / rDen col % 65536) + 1149310475083676631872776 * (r823 col / rDen col % 65536) + 1212848572716267860063794 * (r1312 col / rDen col % 65536))) + (1222598963074163106643808 * (r341 col / rDen col % 65536) + 1280277607987891350621664 * (r833 col / rDen col % 65536) + 1224942773980626690605485 * (r1322 col / rDen col % 65536))) + (1351792699746686371496466 * (r351 col / rDen col % 65536) + 1240783112192155118968696 * (r843 col / rDen col % 65536) + 1245016728455713175490364 * (r1332 col / rDen col % 65536))) + (1405763262881192530002788 * (r361 col / rDen col % 65536) + 1231690305372597534447690 * (r853 col / rDen col % 65536) + 1242876962163141720532074 * (r1342 col / rDen col % 65536))) + (1299664979471393140972636 * (r371 col / rDen col % 65536) + 1256587177571344995933274 * (r863 col / rDen col % 65536) + 1290061521582889458029656 * (r1352 col / rDen col % 65536))) + (1214905271611631420831851 * (r381 col / rDen col % 65536) + 1232524476549295469970426 * (r873 col / rDen col % 65536) + 1279412009682983463621166 * (r1362 col / rDen col % 65536))) + (1202479813344941111076443 * (r391 col / rDen col % 65536) + 1175947423782572139057678 * (r883 col / rDen col % 65536) + 1246074943439545831529082 * (r1372 col / rDen col % 65536))) + (1410550522492432695552598 * (r401 col / rDen col % 65536) + 1289832802990862043603829 * (r893 col / rDen col % 65536) + 1364975960516674546220462 * (r1382 col / rDen col % 65536))) + (1154619135004800136839796 * (r411 col / rDen col % 65536) + 1141270774528534258571944 * (r903 col / rDen col % 65536) + 1225369494023159996950866 * (r1392 col / rDen col % 65536))) + (1183832367463752476793651 * (r421 col / rDen col % 65536) + 1215644191409930121808997 * (r913 col / rDen col % 65536) + 1200990513747593608853151 * (r1402 col / rDen col % 65536))) + (1221271585250095629149528 * (r431 col / rDen col % 65536) + 1214322446653902888689108 * (r923 col / rDen col % 65536) + 1243300656735915957118190 * (r1412 col / rDen col % 65536))) + (1497449768348043575782258 * (r441 col / rDen col % 65536) + 1093245244588597918812318 * (r933 col / rDen col % 65536) + 1077642528621125606882167 * (r1422 col / rDen col % 65536))) + (1347490812342058039843261 * (r451 col / rDen col % 65536) + 1081494598247530492622151 * (r943 col / rDen col % 65536) + 1062076106653900794925291 * (r1432 col / rDen col % 65536))) + (1429542523079469144722176 * (r461 col / rDen col % 65536) + 1244089184235086086546176 * (r953 col / rDen col % 65536) + 1233217957180560534438436 * (r1442 col / rDen col % 65536))) + (1200989413784208710424780 * (r471 col / rDen col % 65536) + 1201179332615368160196388 * (r963 col / rDen col % 65536) + 1245576349518314317810099 * (r1452 col / rDen col % 65536))) + (1240779597463923916510783 * (r481 col / rDen col % 65536) + 1238554391522755401641797 * (r973 col / rDen col % 65536) + 1259440701018607360120539 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 177816441904822273406738718 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_132 (col : Nat) : specialized132 col = jrNat 132 col := by
  rfl

def alphaSpecial132 (b : Nat) : Nat :=
  sumNat (fun j => (specialized132 (20*b+j) - if 132 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_132 (b : Nat) : alphaPart 132 b = alphaSpecial132 b := by
  unfold alphaPart alphaSpecial132
  simp only [specialized_correct_132]

theorem alpha_part_132_0 : alphaPart 132 0 = 5240891536927164236357870 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_1 : alphaPart 132 1 = 6245021872000013753687416 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_2 : alphaPart 132 2 = 4542340530464745956735924 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_3 : alphaPart 132 3 = 5115050259336404897546957 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_4 : alphaPart 132 4 = 4934033432608620793681075 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_5 : alphaPart 132 5 = 4461327117773551747563305 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_6 : alphaPart 132 6 = 6334575355637577181240192 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_7 : alphaPart 132 7 = 6193409567886992390734412 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_8 : alphaPart 132 8 = 4399958520505862515811370 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_9 : alphaPart 132 9 = 5478842973946560169252540 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_10 : alphaPart 132 10 = 5720637408982214483019014 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_11 : alphaPart 132 11 = 5309698760773708583141031 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_12 : alphaPart 132 12 = 5929764228778846228735663 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_13 : alphaPart 132 13 = 5852890858152313447608152 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_14 : alphaPart 132 14 = 6668628397601615594431007 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_15 : alphaPart 132 15 = 5620516561672730239622338 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_16 : alphaPart 132 16 = 5924908728882562966594904 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_17 : alphaPart 132 17 = 4385230276962725009622961 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_18 : alphaPart 132 18 = 5851453536157845475858666 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_19 : alphaPart 132 19 = 4866424520532274699709403 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_20 : alphaPart 132 20 = 5851218615595625145058916 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_21 : alphaPart 132 21 = 4340659778728944072667417 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_22 : alphaPart 132 22 = 6277180844533854213300213 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_23 : alphaPart 132 23 = 4800795565802472482164716 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_24 : alphaPart 132 24 = 6508063803123478796682024 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_25 : alphaPart 132 25 = 5545282858237943228016902 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_26 : alphaPart 132 26 = 5121771100230108118125465 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_27 : alphaPart 132 27 = 4727446321068507059412780 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_28 : alphaPart 132 28 = 5587329727994399313624700 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_29 : alphaPart 132 29 = 4109023806645004457516872 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_30 : alphaPart 132 30 = 5376793603639186690728190 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_31 : alphaPart 132 31 = 7111932640084369446229308 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_32 : alphaPart 132 32 = 4166128012832993935590192 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_33 : alphaPart 132 33 = 6030866657679893558457568 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_34 : alphaPart 132 34 = 6071228186708472224162311 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_35 : alphaPart 132 35 = 4590086779602427358819650 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_36 : alphaPart 132 36 = 7194634262272995612019562 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_37 : alphaPart 132 37 = 6321166458976331506034211 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_38 : alphaPart 132 38 = 4365078358660145070161285 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_39 : alphaPart 132 39 = 4366028006481222975695388 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_40 : alphaPart 132 40 = 5002715100273751476140536 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_41 : alphaPart 132 41 = 5024857716769231107416565 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_42 : alphaPart 132 42 = 5927827910856643955242527 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_43 : alphaPart 132 43 = 6237653500910425323939270 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_44 : alphaPart 132 44 = 4990119862867798126722005 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_45 : alphaPart 132 45 = 4386561479115972767982392 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_46 : alphaPart 132 46 = 4337233929382551757268924 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_47 : alphaPart 132 47 = 5405877874995269952010098 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_48 : alphaPart 132 48 = 6312234693931161616905351 := by
  rw [alpha_special_eq_132]
  decide +kernel
theorem alpha_part_132_49 : alphaPart 132 49 = 4777281729032568037481166 := by
  rw [alpha_special_eq_132]
  decide +kernel

def alphaValues132 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5240891536927164236357870 else (if b < 2 then 6245021872000013753687416 else 4542340530464745956735924)) else (if b < 4 then 5115050259336404897546957 else (if b < 5 then 4934033432608620793681075 else 4461327117773551747563305))) else (if b < 9 then (if b < 7 then 6334575355637577181240192 else (if b < 8 then 6193409567886992390734412 else 4399958520505862515811370)) else (if b < 10 then 5478842973946560169252540 else (if b < 11 then 5720637408982214483019014 else 5309698760773708583141031)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5929764228778846228735663 else (if b < 14 then 5852890858152313447608152 else 6668628397601615594431007)) else (if b < 16 then 5620516561672730239622338 else (if b < 17 then 5924908728882562966594904 else 4385230276962725009622961))) else (if b < 21 then (if b < 19 then 5851453536157845475858666 else (if b < 20 then 4866424520532274699709403 else 5851218615595625145058916)) else (if b < 23 then (if b < 22 then 4340659778728944072667417 else 6277180844533854213300213) else (if b < 24 then 4800795565802472482164716 else 6508063803123478796682024))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5545282858237943228016902 else (if b < 27 then 5121771100230108118125465 else 4727446321068507059412780)) else (if b < 29 then 5587329727994399313624700 else (if b < 30 then 4109023806645004457516872 else 5376793603639186690728190))) else (if b < 34 then (if b < 32 then 7111932640084369446229308 else (if b < 33 then 4166128012832993935590192 else 6030866657679893558457568)) else (if b < 35 then 6071228186708472224162311 else (if b < 36 then 4590086779602427358819650 else 7194634262272995612019562)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6321166458976331506034211 else (if b < 39 then 4365078358660145070161285 else 4366028006481222975695388)) else (if b < 41 then 5002715100273751476140536 else (if b < 42 then 5024857716769231107416565 else 5927827910856643955242527))) else (if b < 46 then (if b < 44 then 6237653500910425323939270 else (if b < 45 then 4990119862867798126722005 else 4386561479115972767982392)) else (if b < 48 then (if b < 47 then 4337233929382551757268924 else 5405877874995269952010098) else (if b < 49 then 6312234693931161616905351 else 4777281729032568037481166))))))

theorem alpha_row_132 : alphaRow 132 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 132 380000000000000000000000000 alphaValues132
  · intro b
    fin_cases b
    · exact alpha_part_132_0
    · exact alpha_part_132_1
    · exact alpha_part_132_2
    · exact alpha_part_132_3
    · exact alpha_part_132_4
    · exact alpha_part_132_5
    · exact alpha_part_132_6
    · exact alpha_part_132_7
    · exact alpha_part_132_8
    · exact alpha_part_132_9
    · exact alpha_part_132_10
    · exact alpha_part_132_11
    · exact alpha_part_132_12
    · exact alpha_part_132_13
    · exact alpha_part_132_14
    · exact alpha_part_132_15
    · exact alpha_part_132_16
    · exact alpha_part_132_17
    · exact alpha_part_132_18
    · exact alpha_part_132_19
    · exact alpha_part_132_20
    · exact alpha_part_132_21
    · exact alpha_part_132_22
    · exact alpha_part_132_23
    · exact alpha_part_132_24
    · exact alpha_part_132_25
    · exact alpha_part_132_26
    · exact alpha_part_132_27
    · exact alpha_part_132_28
    · exact alpha_part_132_29
    · exact alpha_part_132_30
    · exact alpha_part_132_31
    · exact alpha_part_132_32
    · exact alpha_part_132_33
    · exact alpha_part_132_34
    · exact alpha_part_132_35
    · exact alpha_part_132_36
    · exact alpha_part_132_37
    · exact alpha_part_132_38
    · exact alpha_part_132_39
    · exact alpha_part_132_40
    · exact alpha_part_132_41
    · exact alpha_part_132_42
    · exact alpha_part_132_43
    · exact alpha_part_132_44
    · exact alpha_part_132_45
    · exact alpha_part_132_46
    · exact alpha_part_132_47
    · exact alpha_part_132_48
    · exact alpha_part_132_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
