module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized632 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1217216496658565294267567 * (r6 col / rDen col % 65536) + 1327690566122362071933342 * (r493 col / rDen col % 65536) + 1227563017190425878746130 * (r982 col / rDen col % 65536))) + (1391851128081325349165921 * (r16 col / rDen col % 65536) + 1392104294584655809116936 * (r503 col / rDen col % 65536) + 1410305808644901684752904 * (r992 col / rDen col % 65536))) + (1118154826897175892271053 * (r26 col / rDen col % 65536) + 1266264866873480559250135 * (r513 col / rDen col % 65536) + 1118479625464447649507683 * (r1002 col / rDen col % 65536))) + (1198722867202114904686888 * (r36 col / rDen col % 65536) + 1184676992175473965693940 * (r523 col / rDen col % 65536) + 1297409320841619138766984 * (r1012 col / rDen col % 65536))) + (1375793215501325561537944 * (r46 col / rDen col % 65536) + 1471371233077921333710136 * (r533 col / rDen col % 65536) + 1527539552504550397135696 * (r1022 col / rDen col % 65536))) + (1206197194404571851338104 * (r56 col / rDen col % 65536) + 1333781286025230158379384 * (r543 col / rDen col % 65536) + 1206372448369394517754660 * (r1032 col / rDen col % 65536))) + (1319194576638729731739674 * (r66 col / rDen col % 65536) + 1179408712067416191554774 * (r553 col / rDen col % 65536) + 1135331656708104736045655 * (r1042 col / rDen col % 65536))) + (1294985835153675168120384 * (r76 col / rDen col % 65536) + 1220411196569181899292032 * (r563 col / rDen col % 65536) + 1218284164371939855746214 * (r1052 col / rDen col % 65536))) + (1189004561441979018634636 * (r86 col / rDen col % 65536) + 1306267917523308563543996 * (r573 col / rDen col % 65536) + 1177195320556298282879476 * (r1062 col / rDen col % 65536))) + (1468455885577571228846091 * (r96 col / rDen col % 65536) + 1155380367815706895584077 * (r583 col / rDen col % 65536) + 1159631081610425471215191 * (r1072 col / rDen col % 65536))) + (1230631405543610129428240 * (r106 col / rDen col % 65536) + 1167122254281723466035376 * (r593 col / rDen col % 65536) + 1199772127484830694064876 * (r1082 col / rDen col % 65536))) + (1138165184505801105171388 * (r116 col / rDen col % 65536) + 1025159251993871194752292 * (r603 col / rDen col % 65536) + 1351430111071942278309488 * (r1092 col / rDen col % 65536))) + (1287744733752809602837574 * (r126 col / rDen col % 65536) + 1304253686898431848333386 * (r613 col / rDen col % 65536) + 1287076033397428376644956 * (r1102 col / rDen col % 65536))) + (1246179307125752456405248 * (r136 col / rDen col % 65536) + 1136043471037595529718188 * (r623 col / rDen col % 65536) + 1074980795852322055160512 * (r1112 col / rDen col % 65536))) + (1074519036132231902278920 * (r146 col / rDen col % 65536) + 1120104738518919200907284 * (r633 col / rDen col % 65536) + 1270620597727733409713418 * (r1122 col / rDen col % 65536))) + (1198590410701625380670998 * (r156 col / rDen col % 65536) + 1219380345616843910122431 * (r643 col / rDen col % 65536) + 1192631386953084239627386 * (r1132 col / rDen col % 65536))) + (1237766920716343228609129 * (r166 col / rDen col % 65536) + 1190480847289693780331650 * (r653 col / rDen col % 65536) + 1167373152955676137507474 * (r1142 col / rDen col % 65536))) + (1240376698144183028136532 * (r176 col / rDen col % 65536) + 1115086709124977477484240 * (r663 col / rDen col % 65536) + 1165473653902948644213700 * (r1152 col / rDen col % 65536))) + (1155125796982539597203881 * (r186 col / rDen col % 65536) + 1256130418041318061833301 * (r673 col / rDen col % 65536) + 1146665344811423067047101 * (r1162 col / rDen col % 65536))) + (1150880759141300932968756 * (r196 col / rDen col % 65536) + 1215078205974358089815936 * (r683 col / rDen col % 65536) + 1199934494095177105992288 * (r1172 col / rDen col % 65536))) + (1197816963134509444653418 * (r206 col / rDen col % 65536) + 1123048051225252773090922 * (r693 col / rDen col % 65536) + 1213436504498565637000393 * (r1182 col / rDen col % 65536))) + (1204807131433632088588584 * (r216 col / rDen col % 65536) + 1201037257214687567316972 * (r703 col / rDen col % 65536) + 1218145959572994225170144 * (r1192 col / rDen col % 65536))) + (1100446036705144023125046 * (r226 col / rDen col % 65536) + 1210740548630262717030296 * (r713 col / rDen col % 65536) + 1205474210564927309359140 * (r1202 col / rDen col % 65536))) + (1005160633816893810844310 * (r236 col / rDen col % 65536) + 1285150077348591786218930 * (r723 col / rDen col % 65536) + 1125079950309912806962067 * (r1212 col / rDen col % 65536))) + (1325257183740417409601608 * (r246 col / rDen col % 65536) + 1229549377809382893745402 * (r733 col / rDen col % 65536) + 1234235538337253259473488 * (r1222 col / rDen col % 65536))) + (1079090684516425832210098 * (r256 col / rDen col % 65536) + 1332699128466233431327186 * (r743 col / rDen col % 65536) + 1119189468587966854003396 * (r1232 col / rDen col % 65536))) + (1134854024107225809173446 * (r266 col / rDen col % 65536) + 1205610139575712029766141 * (r753 col / rDen col % 65536) + 1213460205391571216418814 * (r1242 col / rDen col % 65536))) + (1096932720257250924713252 * (r276 col / rDen col % 65536) + 1202185630230632007451626 * (r763 col / rDen col % 65536) + 1229566826064026451935976 * (r1252 col / rDen col % 65536))) + (1230793271584219386674440 * (r286 col / rDen col % 65536) + 1174467293853146765656987 * (r773 col / rDen col % 65536) + 1201368364519721547141592 * (r1262 col / rDen col % 65536))) + (1235896199753582090600405 * (r296 col / rDen col % 65536) + 980733700908795897400283 * (r783 col / rDen col % 65536) + 1189751510277536525014679 * (r1272 col / rDen col % 65536))) + (1116725859326620762096936 * (r306 col / rDen col % 65536) + 1221165931572865406951776 * (r793 col / rDen col % 65536) + 1195489124505270075554716 * (r1282 col / rDen col % 65536))) + (1209839781935960769809645 * (r316 col / rDen col % 65536) + 1333707348014885146609285 * (r803 col / rDen col % 65536) + 1209661168047394045026265 * (r1292 col / rDen col % 65536))) + (1348127147722642701932578 * (r326 col / rDen col % 65536) + 1233762734894842115742244 * (r813 col / rDen col % 65536) + 1223439817801628865015880 * (r1302 col / rDen col % 65536))) + (1207393001371570075025476 * (r336 col / rDen col % 65536) + 1129017389580128644397176 * (r823 col / rDen col % 65536) + 1214183879334508249090606 * (r1312 col / rDen col % 65536))) + (1222598963074163106643808 * (r346 col / rDen col % 65536) + 1286821886466116738259040 * (r833 col / rDen col % 65536) + 1226411824892087725920553 * (r1322 col / rDen col % 65536))) + (1351792699746686371496466 * (r356 col / rDen col % 65536) + 1242753321862555469508736 * (r843 col / rDen col % 65536) + 1247248765514079024562240 * (r1332 col / rDen col % 65536))) + (1405763262881192530002788 * (r366 col / rDen col % 65536) + 962612526406983885539854 * (r853 col / rDen col % 65536) + 841572134660022813255022 * (r1342 col / rDen col % 65536))) + (1299664979471393140972636 * (r376 col / rDen col % 65536) + 1267449260066179837888756 * (r863 col / rDen col % 65536) + 1308552448527437312556976 * (r1352 col / rDen col % 65536))) + (1214905271611631420831851 * (r386 col / rDen col % 65536) + 1202012855534658263994751 * (r873 col / rDen col % 65536) + 1188277674195779475462877 * (r1362 col / rDen col % 65536))) + (1202479813344941111076443 * (r396 col / rDen col % 65536) + 1220319790799115916787434 * (r883 col / rDen col % 65536) + 1196090870075374149573550 * (r1372 col / rDen col % 65536))) + (1410550522492432695552598 * (r406 col / rDen col % 65536) + 1221100920216479130100087 * (r893 col / rDen col % 65536) + 1232408664792285159391258 * (r1382 col / rDen col % 65536))) + (1154619135004800136839796 * (r416 col / rDen col % 65536) + 1160248015556963831648092 * (r903 col / rDen col % 65536) + 1220757043137248976705331 * (r1392 col / rDen col % 65536))) + (1183832367463752476793651 * (r426 col / rDen col % 65536) + 1170063323192624515160668 * (r913 col / rDen col % 65536) + 1254827684718444589153876 * (r1402 col / rDen col % 65536))) + (1221271585250095629149528 * (r436 col / rDen col % 65536) + 1195858626376089856781456 * (r923 col / rDen col % 65536) + 1125691859598815175427736 * (r1412 col / rDen col % 65536))) + (1497449768348043575782258 * (r446 col / rDen col % 65536) + 1560597855508402728101384 * (r933 col / rDen col % 65536) + 1608030528526483288181860 * (r1422 col / rDen col % 65536))) + (1347490812342058039843261 * (r456 col / rDen col % 65536) + 1192632760472936736990851 * (r943 col / rDen col % 65536) + 1190149957368774120892471 * (r1432 col / rDen col % 65536))) + (1429542523079469144722176 * (r466 col / rDen col % 65536) + 1265021248650709524466176 * (r953 col / rDen col % 65536) + 1247678592384605861533816 * (r1442 col / rDen col % 65536))) + (1200989413784208710424780 * (r476 col / rDen col % 65536) + 1188110901503073359351268 * (r963 col / rDen col % 65536) + 1307406302285433314167619 * (r1452 col / rDen col % 65536))) + (1240779597463923916510783 * (r486 col / rDen col % 65536) + 1223147633666605056517642 * (r973 col / rDen col % 65536) + 1233173132391386833835574 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 180179080797681711049824957 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_632 (col : Nat) : specialized632 col = jrNat 632 col := by
  rfl

def alphaSpecial632 (b : Nat) : Nat :=
  sumNat (fun j => (specialized632 (20*b+j) - if 632 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_632 (b : Nat) : alphaPart 632 b = alphaSpecial632 b := by
  unfold alphaPart alphaSpecial632
  simp only [specialized_correct_632]

theorem alpha_part_632_0 : alphaPart 632 0 = 3984813753921454494330200 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_1 : alphaPart 632 1 = 5327858432968802585643299 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_2 : alphaPart 632 2 = 5123577005860904979498648 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_3 : alphaPart 632 3 = 5440372305520430781213088 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_4 : alphaPart 632 4 = 5239118301672620436310069 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_5 : alphaPart 632 5 = 5628065484335667599999742 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_6 : alphaPart 632 6 = 5032694729920858117684543 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_7 : alphaPart 632 7 = 6006911049356163738341009 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_8 : alphaPart 632 8 = 6610770884131181346604824 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_9 : alphaPart 632 9 = 5570111484114386402512187 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_10 : alphaPart 632 10 = 4667730265827309017548247 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_11 : alphaPart 632 11 = 6525925647504258328472519 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_12 : alphaPart 632 12 = 6350247188660675385205048 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_13 : alphaPart 632 13 = 7119013365084445657111055 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_14 : alphaPart 632 14 = 5510009286031120355986223 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_15 : alphaPart 632 15 = 7545318092827026967310314 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_16 : alphaPart 632 16 = 5566682979558586230341704 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_17 : alphaPart 632 17 = 6364113145318060840591543 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_18 : alphaPart 632 18 = 5722638341139280044163356 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_19 : alphaPart 632 19 = 5717404718974658135101304 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_20 : alphaPart 632 20 = 5935883226978369878617908 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_21 : alphaPart 632 21 = 6237928547475819599722273 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_22 : alphaPart 632 22 = 5361106603815753069791837 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_23 : alphaPart 632 23 = 6962362149773798772572382 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_24 : alphaPart 632 24 = 6026964715702866188016931 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_25 : alphaPart 632 25 = 5323246674537658279242938 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_26 : alphaPart 632 26 = 6299143981862046567173241 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_27 : alphaPart 632 27 = 6171490530141537476420145 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_28 : alphaPart 632 28 = 6224828810934249021785307 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_29 : alphaPart 632 29 = 5842136700253349244755473 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_30 : alphaPart 632 30 = 6401973494300671218139038 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_31 : alphaPart 632 31 = 5913192491695017847040413 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_32 : alphaPart 632 32 = 5521948474315154534791907 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_33 : alphaPart 632 33 = 7372708673842224436413926 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_34 : alphaPart 632 34 = 5641738406661903881386162 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_35 : alphaPart 632 35 = 6533998003522752080049757 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_36 : alphaPart 632 36 = 7127932882385009910739731 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_37 : alphaPart 632 37 = 6016633214435894765529486 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_38 : alphaPart 632 38 = 5144844156930636694255510 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_39 : alphaPart 632 39 = 6023462916806117492870083 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_40 : alphaPart 632 40 = 5499197040508916932149868 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_41 : alphaPart 632 41 = 5653350480945005330569942 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_42 : alphaPart 632 42 = 5458672246196844866558473 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_43 : alphaPart 632 43 = 6060032319021421925752601 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_44 : alphaPart 632 44 = 5915768955923189890129787 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_45 : alphaPart 632 45 = 6503668764107101244555112 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_46 : alphaPart 632 46 = 5599816294186725671885830 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_47 : alphaPart 632 47 = 7275478683931364425323173 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_48 : alphaPart 632 48 = 7314101503513738020648927 := by
  rw [alpha_special_eq_632]
  decide +kernel
theorem alpha_part_632_49 : alphaPart 632 49 = 6561331871390677724607315 := by
  rw [alpha_special_eq_632]
  decide +kernel

def alphaValues632 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3984813753921454494330200 else (if b < 2 then 5327858432968802585643299 else 5123577005860904979498648)) else (if b < 4 then 5440372305520430781213088 else (if b < 5 then 5239118301672620436310069 else 5628065484335667599999742))) else (if b < 9 then (if b < 7 then 5032694729920858117684543 else (if b < 8 then 6006911049356163738341009 else 6610770884131181346604824)) else (if b < 10 then 5570111484114386402512187 else (if b < 11 then 4667730265827309017548247 else 6525925647504258328472519)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6350247188660675385205048 else (if b < 14 then 7119013365084445657111055 else 5510009286031120355986223)) else (if b < 16 then 7545318092827026967310314 else (if b < 17 then 5566682979558586230341704 else 6364113145318060840591543))) else (if b < 21 then (if b < 19 then 5722638341139280044163356 else (if b < 20 then 5717404718974658135101304 else 5935883226978369878617908)) else (if b < 23 then (if b < 22 then 6237928547475819599722273 else 5361106603815753069791837) else (if b < 24 then 6962362149773798772572382 else 6026964715702866188016931))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5323246674537658279242938 else (if b < 27 then 6299143981862046567173241 else 6171490530141537476420145)) else (if b < 29 then 6224828810934249021785307 else (if b < 30 then 5842136700253349244755473 else 6401973494300671218139038))) else (if b < 34 then (if b < 32 then 5913192491695017847040413 else (if b < 33 then 5521948474315154534791907 else 7372708673842224436413926)) else (if b < 35 then 5641738406661903881386162 else (if b < 36 then 6533998003522752080049757 else 7127932882385009910739731)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6016633214435894765529486 else (if b < 39 then 5144844156930636694255510 else 6023462916806117492870083)) else (if b < 41 then 5499197040508916932149868 else (if b < 42 then 5653350480945005330569942 else 5458672246196844866558473))) else (if b < 46 then (if b < 44 then 6060032319021421925752601 else (if b < 45 then 5915768955923189890129787 else 6503668764107101244555112)) else (if b < 48 then (if b < 47 then 5599816294186725671885830 else 7275478683931364425323173) else (if b < 49 then 7314101503513738020648927 else 6561331871390677724607315))))))

theorem alpha_row_632 : alphaRow 632 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 632 380000000000000000000000000 alphaValues632
  · intro b
    fin_cases b
    · exact alpha_part_632_0
    · exact alpha_part_632_1
    · exact alpha_part_632_2
    · exact alpha_part_632_3
    · exact alpha_part_632_4
    · exact alpha_part_632_5
    · exact alpha_part_632_6
    · exact alpha_part_632_7
    · exact alpha_part_632_8
    · exact alpha_part_632_9
    · exact alpha_part_632_10
    · exact alpha_part_632_11
    · exact alpha_part_632_12
    · exact alpha_part_632_13
    · exact alpha_part_632_14
    · exact alpha_part_632_15
    · exact alpha_part_632_16
    · exact alpha_part_632_17
    · exact alpha_part_632_18
    · exact alpha_part_632_19
    · exact alpha_part_632_20
    · exact alpha_part_632_21
    · exact alpha_part_632_22
    · exact alpha_part_632_23
    · exact alpha_part_632_24
    · exact alpha_part_632_25
    · exact alpha_part_632_26
    · exact alpha_part_632_27
    · exact alpha_part_632_28
    · exact alpha_part_632_29
    · exact alpha_part_632_30
    · exact alpha_part_632_31
    · exact alpha_part_632_32
    · exact alpha_part_632_33
    · exact alpha_part_632_34
    · exact alpha_part_632_35
    · exact alpha_part_632_36
    · exact alpha_part_632_37
    · exact alpha_part_632_38
    · exact alpha_part_632_39
    · exact alpha_part_632_40
    · exact alpha_part_632_41
    · exact alpha_part_632_42
    · exact alpha_part_632_43
    · exact alpha_part_632_44
    · exact alpha_part_632_45
    · exact alpha_part_632_46
    · exact alpha_part_632_47
    · exact alpha_part_632_48
    · exact alpha_part_632_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
