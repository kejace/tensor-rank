module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized636 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1209651659009628431151876 * (r6 col / rDen col % 65536) + 1219323538799151435994376 * (r493 col / rDen col % 65536) + 1227563017190425878746130 * (r986 col / rDen col % 65536))) + (1172923759329288683519659 * (r16 col / rDen col % 65536) + 1172873932895803174409560 * (r503 col / rDen col % 65536) + 1410305808644901684752904 * (r996 col / rDen col % 65536))) + (1340067347438337447897927 * (r26 col / rDen col % 65536) + 1126085145117568829677093 * (r513 col / rDen col % 65536) + 1118479625464447649507683 * (r1006 col / rDen col % 65536))) + (1198028841509555657106280 * (r36 col / rDen col % 65536) + 1183027537333700161414164 * (r523 col / rDen col % 65536) + 1297409320841619138766984 * (r1016 col / rDen col % 65536))) + (1285191904166614364080936 * (r46 col / rDen col % 65536) + 1328875459789171597578376 * (r533 col / rDen col % 65536) + 1527539552504550397135696 * (r1026 col / rDen col % 65536))) + (1210517261521607803273798 * (r56 col / rDen col % 65536) + 1136105184215963115240518 * (r543 col / rDen col % 65536) + 1206372448369394517754660 * (r1036 col / rDen col % 65536))) + (1196192009374955283852384 * (r66 col / rDen col % 65536) + 1212334448282204581581984 * (r553 col / rDen col % 65536) + 1135331656708104736045655 * (r1046 col / rDen col % 65536))) + (1298154650861367403812358 * (r76 col / rDen col % 65536) + 1220834099617413867331300 * (r563 col / rDen col % 65536) + 1218284164371939855746214 * (r1056 col / rDen col % 65536))) + (1200681228157412331061246 * (r86 col / rDen col % 65536) + 1249211720328835909285366 * (r573 col / rDen col % 65536) + 1177195320556298282879476 * (r1066 col / rDen col % 65536))) + (1452675794653334934550011 * (r96 col / rDen col % 65536) + 1158636068055412282850525 * (r583 col / rDen col % 65536) + 1159631081610425471215191 * (r1076 col / rDen col % 65536))) + (1173260845738894720814222 * (r106 col / rDen col % 65536) + 1277614270153989353591226 * (r593 col / rDen col % 65536) + 1199772127484830694064876 * (r1086 col / rDen col % 65536))) + (1336287922750198334451224 * (r116 col / rDen col % 65536) + 1539687358176124308611240 * (r603 col / rDen col % 65536) + 1351430111071942278309488 * (r1096 col / rDen col % 65536))) + (1240821692376111657149574 * (r126 col / rDen col % 65536) + 1247502417107169201573386 * (r613 col / rDen col % 65536) + 1287076033397428376644956 * (r1106 col / rDen col % 65536))) + (1200012443895358925099392 * (r136 col / rDen col % 65536) + 1226363858294254917176962 * (r623 col / rDen col % 65536) + 1074980795852322055160512 * (r1116 col / rDen col % 65536))) + (1339107328930271118881854 * (r146 col / rDen col % 65536) + 1294954679888641305404347 * (r633 col / rDen col % 65536) + 1270620597727733409713418 * (r1126 col / rDen col % 65536))) + (1256066239845619224997972 * (r156 col / rDen col % 65536) + 1161242099192097487011266 * (r643 col / rDen col % 65536) + 1192631386953084239627386 * (r1136 col / rDen col % 65536))) + (1298023298969586839359294 * (r166 col / rDen col % 65536) + 1151944619932692345672220 * (r653 col / rDen col % 65536) + 1167373152955676137507474 * (r1146 col / rDen col % 65536))) + (1264947379074713117939077 * (r176 col / rDen col % 65536) + 1041775852626028719439220 * (r663 col / rDen col % 65536) + 1165473653902948644213700 * (r1156 col / rDen col % 65536))) + (1156049009071021774033789 * (r186 col / rDen col % 65536) + 1255320383885803185298201 * (r673 col / rDen col % 65536) + 1146665344811423067047101 * (r1166 col / rDen col % 65536))) + (1258251642322483209704379 * (r196 col / rDen col % 65536) + 1203697613866619774588192 * (r683 col / rDen col % 65536) + 1199934494095177105992288 * (r1176 col / rDen col % 65536))) + (1197148243981661369695687 * (r206 col / rDen col % 65536) + 1117878472463604389282119 * (r693 col / rDen col % 65536) + 1213436504498565637000393 * (r1186 col / rDen col % 65536))) + (1208799875171955629268792 * (r216 col / rDen col % 65536) + 1208684597033240259728868 * (r703 col / rDen col % 65536) + 1218145959572994225170144 * (r1196 col / rDen col % 65536))) + (975712880130356713501363 * (r226 col / rDen col % 65536) + 1212827175948061638489388 * (r713 col / rDen col % 65536) + 1205474210564927309359140 * (r1206 col / rDen col % 65536))) + (1388221793798740997630962 * (r236 col / rDen col % 65536) + 1141854977785752156571942 * (r723 col / rDen col % 65536) + 1125079950309912806962067 * (r1216 col / rDen col % 65536))) + (1202772873486158322217872 * (r246 col / rDen col % 65536) + 1207835007661177894714804 * (r733 col / rDen col % 65536) + 1234235538337253259473488 * (r1226 col / rDen col % 65536))) + (1183630370730173952961118 * (r256 col / rDen col % 65536) + 1233040258321436280756286 * (r743 col / rDen col % 65536) + 1119189468587966854003396 * (r1236 col / rDen col % 65536))) + (1191420998459825020212334 * (r266 col / rDen col % 65536) + 1208142250299342391210537 * (r753 col / rDen col % 65536) + 1213460205391571216418814 * (r1246 col / rDen col % 65536))) + (1109738877673142431069328 * (r276 col / rDen col % 65536) + 1202956355630318893809576 * (r763 col / rDen col % 65536) + 1229566826064026451935976 * (r1256 col / rDen col % 65536))) + (1174886579402030665731592 * (r286 col / rDen col % 65536) + 1262564535153973019869435 * (r773 col / rDen col % 65536) + 1201368364519721547141592 * (r1266 col / rDen col % 65536))) + (1205118672486399800140449 * (r296 col / rDen col % 65536) + 1241137489043817206675535 * (r783 col / rDen col % 65536) + 1189751510277536525014679 * (r1276 col / rDen col % 65536))) + (1243585277591400465745972 * (r306 col / rDen col % 65536) + 1204324563337270009573936 * (r793 col / rDen col % 65536) + 1195489124505270075554716 * (r1286 col / rDen col % 65536))) + (1208739385885483803897322 * (r316 col / rDen col % 65536) + 1183472379002082871677082 * (r803 col / rDen col % 65536) + 1209661168047394045026265 * (r1296 col / rDen col % 65536))) + (1331601581299664018843770 * (r326 col / rDen col % 65536) + 1230814170403513639929172 * (r813 col / rDen col % 65536) + 1223439817801628865015880 * (r1306 col / rDen col % 65536))) + (1212833984736579947469409 * (r336 col / rDen col % 65536) + 1412665134843171655957886 * (r823 col / rDen col % 65536) + 1214183879334508249090606 * (r1316 col / rDen col % 65536))) + (1176085559030706097178072 * (r346 col / rDen col % 65536) + 1021834450213262463007768 * (r833 col / rDen col % 65536) + 1226411824892087725920553 * (r1326 col / rDen col % 65536))) + (1223112088262065038691567 * (r356 col / rDen col % 65536) + 1212284792905830371300800 * (r843 col / rDen col % 65536) + 1247248765514079024562240 * (r1336 col / rDen col % 65536))) + (1003188446866318632056094 * (r366 col / rDen col % 65536) + 1466376073877983035714193 * (r853 col / rDen col % 65536) + 841572134660022813255022 * (r1346 col / rDen col % 65536))) + (1324476806199184147554016 * (r376 col / rDen col % 65536) + 1283451981121678218222496 * (r863 col / rDen col % 65536) + 1308552448527437312556976 * (r1356 col / rDen col % 65536))) + (1231329519197016008133565 * (r386 col / rDen col % 65536) + 1183024454314072302496777 * (r873 col / rDen col % 65536) + 1188277674195779475462877 * (r1366 col / rDen col % 65536))) + (1197787168133215297004402 * (r396 col / rDen col % 65536) + 1228614518120876812231900 * (r883 col / rDen col % 65536) + 1196090870075374149573550 * (r1376 col / rDen col % 65536))) + (1095661562135216495314204 * (r406 col / rDen col % 65536) + 1202086361404781528521990 * (r893 col / rDen col % 65536) + 1232408664792285159391258 * (r1386 col / rDen col % 65536))) + (1278971029268131609826511 * (r416 col / rDen col % 65536) + 1271710852713006976005229 * (r903 col / rDen col % 65536) + 1220757043137248976705331 * (r1396 col / rDen col % 65536))) + (1204410537713055889934726 * (r426 col / rDen col % 65536) + 1201932954476378216896312 * (r913 col / rDen col % 65536) + 1254827684718444589153876 * (r1406 col / rDen col % 65536))) + (1101701760642037324400744 * (r436 col / rDen col % 65536) + 1322415540688736987699696 * (r923 col / rDen col % 65536) + 1125691859598815175427736 * (r1416 col / rDen col % 65536))) + (1268850505377660522887020 * (r446 col / rDen col % 65536) + 1281965982606614692382512 * (r933 col / rDen col % 65536) + 1608030528526483288181860 * (r1426 col / rDen col % 65536))) + (1290107978473774274534899 * (r456 col / rDen col % 65536) + 1199380077291788544916941 * (r943 col / rDen col % 65536) + 1190149957368774120892471 * (r1436 col / rDen col % 65536))) + (1470098713111578061592434 * (r466 col / rDen col % 65536) + 1275333327673694871518556 * (r953 col / rDen col % 65536) + 1247678592384605861533816 * (r1446 col / rDen col % 65536))) + (1240408448546521412005693 * (r476 col / rDen col % 65536) + 1291495733144254857278167 * (r963 col / rDen col % 65536) + 1307406302285433314167619 * (r1456 col / rDen col % 65536))) + (1172373010640695473321097 * (r486 col / rDen col % 65536) + 1192606020601646791502374 * (r973 col / rDen col % 65536) + 1233173132391386833835574 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 180064637268463333725849772 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_636 (col : Nat) : specialized636 col = jrNat 636 col := by
  rfl

def alphaSpecial636 (b : Nat) : Nat :=
  sumNat (fun j => (specialized636 (20*b+j) - if 636 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_636 (b : Nat) : alphaPart 636 b = alphaSpecial636 b := by
  unfold alphaPart alphaSpecial636
  simp only [specialized_correct_636]

theorem alpha_part_636_0 : alphaPart 636 0 = 6102806226632512030044084 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_1 : alphaPart 636 1 = 3383310950990311470428644 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_2 : alphaPart 636 2 = 8334782833483442216858030 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_3 : alphaPart 636 3 = 4531739194237714823965876 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_4 : alphaPart 636 4 = 5929214546231793926756188 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_5 : alphaPart 636 5 = 5413252680287900081718385 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_6 : alphaPart 636 6 = 5628160982610483826152395 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_7 : alphaPart 636 7 = 4795409883914533160065815 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_8 : alphaPart 636 8 = 3573414451655244063354679 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_9 : alphaPart 636 9 = 6841423042331144691489332 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_10 : alphaPart 636 10 = 5908353032613763329909794 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_11 : alphaPart 636 11 = 5795014209464863424775032 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_12 : alphaPart 636 12 = 5602618254629044349117499 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_13 : alphaPart 636 13 = 4186980300166631159859743 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_14 : alphaPart 636 14 = 5750737799028699444382286 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_15 : alphaPart 636 15 = 5419900685250344888149697 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_16 : alphaPart 636 16 = 5598666828626622004013800 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_17 : alphaPart 636 17 = 5670457360313193232032304 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_18 : alphaPart 636 18 = 4647670458954918726556749 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_19 : alphaPart 636 19 = 5088620763794602048411628 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_20 : alphaPart 636 20 = 4514382088756489998768769 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_21 : alphaPart 636 21 = 5029910902121122914235532 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_22 : alphaPart 636 22 = 4743514286374463126599218 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_23 : alphaPart 636 23 = 4647587525283484294424571 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_24 : alphaPart 636 24 = 5882512671288481832236188 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_25 : alphaPart 636 25 = 5950359780683882002453896 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_26 : alphaPart 636 26 = 5650787533152905978442236 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_27 : alphaPart 636 27 = 6095155943973352469825623 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_28 : alphaPart 636 28 = 4781152625982453672819113 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_29 : alphaPart 636 29 = 5362425982448549041079707 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_30 : alphaPart 636 30 = 2956879683570420564770438 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_31 : alphaPart 636 31 = 4783186970489123986589197 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_32 : alphaPart 636 32 = 7509308647845045410689252 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_33 : alphaPart 636 33 = 7560096795008051060728218 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_34 : alphaPart 636 34 = 5783468213988138592715335 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_35 : alphaPart 636 35 = 3373905221285120800779582 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_36 : alphaPart 636 36 = 5087524735380065533627642 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_37 : alphaPart 636 37 = 5453812383620963823265318 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_38 : alphaPart 636 38 = 4894677866123386292384232 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_39 : alphaPart 636 39 = 6441441943599167619440502 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_40 : alphaPart 636 40 = 4952568561941818259028153 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_41 : alphaPart 636 41 = 4737530309189562298002270 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_42 : alphaPart 636 42 = 5431743131261959831769352 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_43 : alphaPart 636 43 = 5049693875676993469442058 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_44 : alphaPart 636 44 = 5815241582172836105753825 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_45 : alphaPart 636 45 = 5039608622232497133604392 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_46 : alphaPart 636 46 = 5726463409646834565693912 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_47 : alphaPart 636 47 = 8049015189540243404483051 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_48 : alphaPart 636 48 = 4783454318944234572764541 := by
  rw [alpha_special_eq_636]
  decide +kernel
theorem alpha_part_636_49 : alphaPart 636 49 = 5479859785547885594083519 := by
  rw [alpha_special_eq_636]
  decide +kernel

def alphaValues636 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6102806226632512030044084 else (if b < 2 then 3383310950990311470428644 else 8334782833483442216858030)) else (if b < 4 then 4531739194237714823965876 else (if b < 5 then 5929214546231793926756188 else 5413252680287900081718385))) else (if b < 9 then (if b < 7 then 5628160982610483826152395 else (if b < 8 then 4795409883914533160065815 else 3573414451655244063354679)) else (if b < 10 then 6841423042331144691489332 else (if b < 11 then 5908353032613763329909794 else 5795014209464863424775032)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5602618254629044349117499 else (if b < 14 then 4186980300166631159859743 else 5750737799028699444382286)) else (if b < 16 then 5419900685250344888149697 else (if b < 17 then 5598666828626622004013800 else 5670457360313193232032304))) else (if b < 21 then (if b < 19 then 4647670458954918726556749 else (if b < 20 then 5088620763794602048411628 else 4514382088756489998768769)) else (if b < 23 then (if b < 22 then 5029910902121122914235532 else 4743514286374463126599218) else (if b < 24 then 4647587525283484294424571 else 5882512671288481832236188))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5950359780683882002453896 else (if b < 27 then 5650787533152905978442236 else 6095155943973352469825623)) else (if b < 29 then 4781152625982453672819113 else (if b < 30 then 5362425982448549041079707 else 2956879683570420564770438))) else (if b < 34 then (if b < 32 then 4783186970489123986589197 else (if b < 33 then 7509308647845045410689252 else 7560096795008051060728218)) else (if b < 35 then 5783468213988138592715335 else (if b < 36 then 3373905221285120800779582 else 5087524735380065533627642)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5453812383620963823265318 else (if b < 39 then 4894677866123386292384232 else 6441441943599167619440502)) else (if b < 41 then 4952568561941818259028153 else (if b < 42 then 4737530309189562298002270 else 5431743131261959831769352))) else (if b < 46 then (if b < 44 then 5049693875676993469442058 else (if b < 45 then 5815241582172836105753825 else 5039608622232497133604392)) else (if b < 48 then (if b < 47 then 5726463409646834565693912 else 8049015189540243404483051) else (if b < 49 then 4783454318944234572764541 else 5479859785547885594083519))))))

theorem alpha_row_636 : alphaRow 636 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 636 380000000000000000000000000 alphaValues636
  · intro b
    fin_cases b
    · exact alpha_part_636_0
    · exact alpha_part_636_1
    · exact alpha_part_636_2
    · exact alpha_part_636_3
    · exact alpha_part_636_4
    · exact alpha_part_636_5
    · exact alpha_part_636_6
    · exact alpha_part_636_7
    · exact alpha_part_636_8
    · exact alpha_part_636_9
    · exact alpha_part_636_10
    · exact alpha_part_636_11
    · exact alpha_part_636_12
    · exact alpha_part_636_13
    · exact alpha_part_636_14
    · exact alpha_part_636_15
    · exact alpha_part_636_16
    · exact alpha_part_636_17
    · exact alpha_part_636_18
    · exact alpha_part_636_19
    · exact alpha_part_636_20
    · exact alpha_part_636_21
    · exact alpha_part_636_22
    · exact alpha_part_636_23
    · exact alpha_part_636_24
    · exact alpha_part_636_25
    · exact alpha_part_636_26
    · exact alpha_part_636_27
    · exact alpha_part_636_28
    · exact alpha_part_636_29
    · exact alpha_part_636_30
    · exact alpha_part_636_31
    · exact alpha_part_636_32
    · exact alpha_part_636_33
    · exact alpha_part_636_34
    · exact alpha_part_636_35
    · exact alpha_part_636_36
    · exact alpha_part_636_37
    · exact alpha_part_636_38
    · exact alpha_part_636_39
    · exact alpha_part_636_40
    · exact alpha_part_636_41
    · exact alpha_part_636_42
    · exact alpha_part_636_43
    · exact alpha_part_636_44
    · exact alpha_part_636_45
    · exact alpha_part_636_46
    · exact alpha_part_636_47
    · exact alpha_part_636_48
    · exact alpha_part_636_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
