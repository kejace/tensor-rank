module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized635 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201861940503122085661106 * (r6 col / rDen col % 65536) + 1107735071549847479664356 * (r493 col / rDen col % 65536) + 1227563017190425878746130 * (r985 col / rDen col % 65536))) + (1224431145992721903018744 * (r16 col / rDen col % 65536) + 1224452605184427210184640 * (r503 col / rDen col % 65536) + 1410305808644901684752904 * (r995 col / rDen col % 65536))) + (1050407977826608714688310 * (r26 col / rDen col % 65536) + 1309059813410939889071554 * (r513 col / rDen col % 65536) + 1118479625464447649507683 * (r1005 col / rDen col % 65536))) + (1257848070189064416599800 * (r36 col / rDen col % 65536) + 1325196793363320349512604 * (r523 col / rDen col % 65536) + 1297409320841619138766984 * (r1015 col / rDen col % 65536))) + (1411722588894116353901068 * (r46 col / rDen col % 65536) + 1527880170641438262429916 * (r533 col / rDen col % 65536) + 1527539552504550397135696 * (r1025 col / rDen col % 65536))) + (1211077671080346858642088 * (r56 col / rDen col % 65536) + 1110462162015836956439208 * (r543 col / rDen col % 65536) + 1206372448369394517754660 * (r1035 col / rDen col % 65536))) + (1379508146800150645921434 * (r66 col / rDen col % 65536) + 1163263775051195585448534 * (r553 col / rDen col % 65536) + 1135331656708104736045655 * (r1045 col / rDen col % 65536))) + (1194492594331243595908634 * (r76 col / rDen col % 65536) + 1206999593689484494253532 * (r563 col / rDen col % 65536) + 1218284164371939855746214 * (r1055 col / rDen col % 65536))) + (1207272560974729736167846 * (r86 col / rDen col % 65536) + 1217004208188218564437566 * (r573 col / rDen col % 65536) + 1177195320556298282879476 * (r1065 col / rDen col % 65536))) + (1008594373723750890446371 * (r96 col / rDen col % 65536) + 1250257592640456943173109 * (r583 col / rDen col % 65536) + 1159631081610425471215191 * (r1075 col / rDen col % 65536))) + (1214020793310675112277674 * (r106 col / rDen col % 65536) + 1199113227295353695969326 * (r593 col / rDen col % 65536) + 1199772127484830694064876 * (r1085 col / rDen col % 65536))) + (1197052503877602976862976 * (r116 col / rDen col % 65536) + 1178090617585773736248576 * (r603 col / rDen col % 65536) + 1351430111071942278309488 * (r1095 col / rDen col % 65536))) + (1100241816549455034421566 * (r126 col / rDen col % 65536) + 1077477494890112700910226 * (r613 col / rDen col % 65536) + 1287076033397428376644956 * (r1105 col / rDen col % 65536))) + (1333358398306676528902144 * (r136 col / rDen col % 65536) + 965487173182798385757504 * (r623 col / rDen col % 65536) + 1074980795852322055160512 * (r1115 col / rDen col % 65536))) + (1233793668317114572857808 * (r146 col / rDen col % 65536) + 1225359433670787121745800 * (r633 col / rDen col % 65536) + 1270620597727733409713418 * (r1125 col / rDen col % 65536))) + (1173559923922603633447420 * (r156 col / rDen col % 65536) + 1244699312392327015327686 * (r643 col / rDen col % 65536) + 1192631386953084239627386 * (r1135 col / rDen col % 65536))) + (1336846786520337981402406 * (r166 col / rDen col % 65536) + 1127115534839664457009516 * (r653 col / rDen col % 65536) + 1167373152955676137507474 * (r1145 col / rDen col % 65536))) + (1152133932761497817862484 * (r176 col / rDen col % 65536) + 1378374190995382138206928 * (r663 col / rDen col % 65536) + 1165473653902948644213700 * (r1155 col / rDen col % 65536))) + (1131651929582130574093810 * (r186 col / rDen col % 65536) + 1276726589380040304167626 * (r673 col / rDen col % 65536) + 1146665344811423067047101 * (r1165 col / rDen col % 65536))) + (1162170698766054886536791 * (r196 col / rDen col % 65536) + 1213881548240123905047456 * (r683 col / rDen col % 65536) + 1199934494095177105992288 * (r1175 col / rDen col % 65536))) + (1202287175855314271615014 * (r206 col / rDen col % 65536) + 1157605333820048119794470 * (r693 col / rDen col % 65536) + 1213436504498565637000393 * (r1185 col / rDen col % 65536))) + (1192630945641340643560128 * (r216 col / rDen col % 65536) + 1177716093486162652567200 * (r703 col / rDen col % 65536) + 1218145959572994225170144 * (r1195 col / rDen col % 65536))) + (1106530873565945499383114 * (r226 col / rDen col % 65536) + 1210638757036377369679464 * (r713 col / rDen col % 65536) + 1205474210564927309359140 * (r1205 col / rDen col % 65536))) + (1323076977570253247543224 * (r236 col / rDen col % 65536) + 1166224279356045564517864 * (r723 col / rDen col % 65536) + 1125079950309912806962067 * (r1215 col / rDen col % 65536))) + (1290471456603979087278216 * (r246 col / rDen col % 65536) + 1223382464240231979203146 * (r733 col / rDen col % 65536) + 1234235538337253259473488 * (r1225 col / rDen col % 65536))) + (1252714032485238519089882 * (r256 col / rDen col % 65536) + 1167182018973960204406906 * (r743 col / rDen col % 65536) + 1119189468587966854003396 * (r1235 col / rDen col % 65536))) + (1453929061263265121604382 * (r266 col / rDen col % 65536) + 1219892913799934599027153 * (r753 col / rDen col % 65536) + 1213460205391571216418814 * (r1245 col / rDen col % 65536))) + (1333476867794418893753976 * (r276 col / rDen col % 65536) + 1216421796219654091153676 * (r763 col / rDen col % 65536) + 1229566826064026451935976 * (r1255 col / rDen col % 65536))) + (1218723043826681877532936 * (r286 col / rDen col % 65536) + 1193487445570341118699291 * (r773 col / rDen col % 65536) + 1201368364519721547141592 * (r1265 col / rDen col % 65536))) + (1220069385393411271304114 * (r296 col / rDen col % 65536) + 1114641872859074513853230 * (r783 col / rDen col % 65536) + 1189751510277536525014679 * (r1275 col / rDen col % 65536))) + (1176776243022675549539596 * (r306 col / rDen col % 65536) + 1213193873696932114311376 * (r793 col / rDen col % 65536) + 1195489124505270075554716 * (r1285 col / rDen col % 65536))) + (1208253910937886817867975 * (r316 col / rDen col % 65536) + 1117191412547222148822415 * (r803 col / rDen col % 65536) + 1209661168047394045026265 * (r1295 col / rDen col % 65536))) + (1258056131744038661806528 * (r326 col / rDen col % 65536) + 1217691866725197760796544 * (r813 col / rDen col % 65536) + 1223439817801628865015880 * (r1305 col / rDen col % 65536))) + (1210231085930972054100454 * (r336 col / rDen col % 65536) + 1276971579500495650202036 * (r823 col / rDen col % 65536) + 1214183879334508249090606 * (r1315 col / rDen col % 65536))) + (1181778692608158857514326 * (r346 col / rDen col % 65536) + 1054268302388965821898726 * (r833 col / rDen col % 65536) + 1226411824892087725920553 * (r1325 col / rDen col % 65536))) + (1141265275661618962276412 * (r356 col / rDen col % 65536) + 1192905401162495571162880 * (r843 col / rDen col % 65536) + 1247248765514079024562240 * (r1335 col / rDen col % 65536))) + (1253934188734337003227720 * (r366 col / rDen col % 65536) + 1152604423462539849259612 * (r853 col / rDen col % 65536) + 841572134660022813255022 * (r1345 col / rDen col % 65536))) + (1339057084515462321635356 * (r376 col / rDen col % 65536) + 1292855727543363149259316 * (r863 col / rDen col % 65536) + 1308552448527437312556976 * (r1355 col / rDen col % 65536))) + (1238178355740725675364919 * (r386 col / rDen col % 65536) + 1175106377366553784481563 * (r873 col / rDen col % 65536) + 1188277674195779475462877 * (r1365 col / rDen col % 65536))) + (1207293490068383214877584 * (r396 col / rDen col % 65536) + 1211811127980054146246368 * (r883 col / rDen col % 65536) + 1196090870075374149573550 * (r1375 col / rDen col % 65536))) + (1459303969253392927950784 * (r406 col / rDen col % 65536) + 1224044895386830007613280 * (r893 col / rDen col % 65536) + 1232408664792285159391258 * (r1385 col / rDen col % 65536))) + (1246863199202051835334156 * (r416 col / rDen col % 65536) + 1242930994912765400687140 * (r903 col / rDen col % 65536) + 1220757043137248976705331 * (r1395 col / rDen col % 65536))) + (1151331353019108132094751 * (r426 col / rDen col % 65536) + 1119728656205707599251020 * (r913 col / rDen col % 65536) + 1254827684718444589153876 * (r1405 col / rDen col % 65536))) + (1319326085438892064438758 * (r436 col / rDen col % 65536) + 1092074289324159226401156 * (r923 col / rDen col % 65536) + 1125691859598815175427736 * (r1415 col / rDen col % 65536))) + (1465384370021929646441239 * (r446 col / rDen col % 65536) + 1521514431201367604812348 * (r933 col / rDen col % 65536) + 1608030528526483288181860 * (r1425 col / rDen col % 65536))) + (955227447999513508388125 * (r456 col / rDen col % 65536) + 1238756749429688566766371 * (r943 col / rDen col % 65536) + 1190149957368774120892471 * (r1435 col / rDen col % 65536))) + (1203316674820641678953962 * (r466 col / rDen col % 65536) + 1207499602203152119670636 * (r953 col / rDen col % 65536) + 1247678592384605861533816 * (r1445 col / rDen col % 65536))) + (1126594004499128996056234 * (r476 col / rDen col % 65536) + 992993062870245615246910 * (r963 col / rDen col % 65536) + 1307406302285433314167619 * (r1455 col / rDen col % 65536))) + (1265123665858789418785346 * (r486 col / rDen col % 65536) + 1234016574098674578198636 * (r973 col / rDen col % 65536) + 1233173132391386833835574 * (r1465 col / rDen col % 65536))) : Nat) - 32768 * 178892071508279538710555794 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r985 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r995 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1005 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1015 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1025 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1035 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1045 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1055 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1065 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1075 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1085 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1095 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1105 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1115 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1125 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1135 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1145 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1155 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1165 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1175 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1185 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1195 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1205 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1215 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1225 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1235 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1245 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1255 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1265 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1275 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1285 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1295 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1305 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1315 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1325 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1335 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1345 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1355 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1365 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1375 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1385 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1395 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1405 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1415 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1425 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1435 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1445 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1455 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1465 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_635 (col : Nat) : specialized635 col = jrNat 635 col := by
  rfl

def alphaSpecial635 (b : Nat) : Nat :=
  sumNat (fun j => (specialized635 (20*b+j) - if 635 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_635 (b : Nat) : alphaPart 635 b = alphaSpecial635 b := by
  unfold alphaPart alphaSpecial635
  simp only [specialized_correct_635]

theorem alpha_part_635_0 : alphaPart 635 0 = 6395800969468904231020159 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_1 : alphaPart 635 1 = 8013908961099051598365274 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_2 : alphaPart 635 2 = 5305408301005611273554215 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_3 : alphaPart 635 3 = 5488450792025818033904595 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_4 : alphaPart 635 4 = 6340759812312611249443362 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_5 : alphaPart 635 5 = 6985684948096357806692830 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_6 : alphaPart 635 6 = 7791966318906171384495226 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_7 : alphaPart 635 7 = 4601988701592696024388059 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_8 : alphaPart 635 8 = 7688077243213361364807510 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_9 : alphaPart 635 9 = 6092927457155381756384715 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_10 : alphaPart 635 10 = 6260594223232454502384377 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_11 : alphaPart 635 11 = 6153069820629197380947246 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_12 : alphaPart 635 12 = 5594195631428299232771859 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_13 : alphaPart 635 13 = 7187677575926750110204768 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_14 : alphaPart 635 14 = 4570634189699094839278017 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_15 : alphaPart 635 15 = 6347632061531078217715231 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_16 : alphaPart 635 16 = 6775496378005003251510853 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_17 : alphaPart 635 17 = 4291694503853834501608782 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_18 : alphaPart 635 18 = 6778507901730412998637953 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_19 : alphaPart 635 19 = 6791934281953449599892372 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_20 : alphaPart 635 20 = 6660384885792232470802789 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_21 : alphaPart 635 21 = 5009605441983305596899795 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_22 : alphaPart 635 22 = 6369970219231290869885147 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_23 : alphaPart 635 23 = 3951298239333874248517789 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_24 : alphaPart 635 24 = 9115945465135716345239614 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_25 : alphaPart 635 25 = 6125245485220853467107896 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_26 : alphaPart 635 26 = 4543530372875846598460620 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_27 : alphaPart 635 27 = 4794548531811530147279651 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_28 : alphaPart 635 28 = 6058677401531930541493871 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_29 : alphaPart 635 29 = 4598533530911116088916771 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_30 : alphaPart 635 30 = 4944770137890386450626468 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_31 : alphaPart 635 31 = 5749347442826130414013874 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_32 : alphaPart 635 32 = 6117704110208003841579557 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_33 : alphaPart 635 33 = 4771401130775098407777646 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_34 : alphaPart 635 34 = 7578284878303114198947146 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_35 : alphaPart 635 35 = 6207463610222732675567788 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_36 : alphaPart 635 36 = 5243894962735402882125168 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_37 : alphaPart 635 37 = 6544152263238016094000463 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_38 : alphaPart 635 38 = 6092187483835595903182708 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_39 : alphaPart 635 39 = 5043507659499018398160172 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_40 : alphaPart 635 40 = 5997335037400126631809878 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_41 : alphaPart 635 41 = 5025773095712094309584739 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_42 : alphaPart 635 42 = 5081211984732969745381619 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_43 : alphaPart 635 43 = 5747368332679383281081689 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_44 : alphaPart 635 44 = 6892311480781542308096124 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_45 : alphaPart 635 45 = 5748794593394109613008863 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_46 : alphaPart 635 46 = 8866917218201304535340822 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_47 : alphaPart 635 47 = 6005637705657939788542480 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_48 : alphaPart 635 48 = 4140652015872175590199684 := by
  rw [alpha_special_eq_635]
  decide +kernel
theorem alpha_part_635_49 : alphaPart 635 49 = 4773529990679301328718142 := by
  rw [alpha_special_eq_635]
  decide +kernel

def alphaValues635 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6395800969468904231020159 else (if b < 2 then 8013908961099051598365274 else 5305408301005611273554215)) else (if b < 4 then 5488450792025818033904595 else (if b < 5 then 6340759812312611249443362 else 6985684948096357806692830))) else (if b < 9 then (if b < 7 then 7791966318906171384495226 else (if b < 8 then 4601988701592696024388059 else 7688077243213361364807510)) else (if b < 10 then 6092927457155381756384715 else (if b < 11 then 6260594223232454502384377 else 6153069820629197380947246)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5594195631428299232771859 else (if b < 14 then 7187677575926750110204768 else 4570634189699094839278017)) else (if b < 16 then 6347632061531078217715231 else (if b < 17 then 6775496378005003251510853 else 4291694503853834501608782))) else (if b < 21 then (if b < 19 then 6778507901730412998637953 else (if b < 20 then 6791934281953449599892372 else 6660384885792232470802789)) else (if b < 23 then (if b < 22 then 5009605441983305596899795 else 6369970219231290869885147) else (if b < 24 then 3951298239333874248517789 else 9115945465135716345239614))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6125245485220853467107896 else (if b < 27 then 4543530372875846598460620 else 4794548531811530147279651)) else (if b < 29 then 6058677401531930541493871 else (if b < 30 then 4598533530911116088916771 else 4944770137890386450626468))) else (if b < 34 then (if b < 32 then 5749347442826130414013874 else (if b < 33 then 6117704110208003841579557 else 4771401130775098407777646)) else (if b < 35 then 7578284878303114198947146 else (if b < 36 then 6207463610222732675567788 else 5243894962735402882125168)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6544152263238016094000463 else (if b < 39 then 6092187483835595903182708 else 5043507659499018398160172)) else (if b < 41 then 5997335037400126631809878 else (if b < 42 then 5025773095712094309584739 else 5081211984732969745381619))) else (if b < 46 then (if b < 44 then 5747368332679383281081689 else (if b < 45 then 6892311480781542308096124 else 5748794593394109613008863)) else (if b < 48 then (if b < 47 then 8866917218201304535340822 else 6005637705657939788542480) else (if b < 49 then 4140652015872175590199684 else 4773529990679301328718142))))))

theorem alpha_row_635 : alphaRow 635 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 635 380000000000000000000000000 alphaValues635
  · intro b
    fin_cases b
    · exact alpha_part_635_0
    · exact alpha_part_635_1
    · exact alpha_part_635_2
    · exact alpha_part_635_3
    · exact alpha_part_635_4
    · exact alpha_part_635_5
    · exact alpha_part_635_6
    · exact alpha_part_635_7
    · exact alpha_part_635_8
    · exact alpha_part_635_9
    · exact alpha_part_635_10
    · exact alpha_part_635_11
    · exact alpha_part_635_12
    · exact alpha_part_635_13
    · exact alpha_part_635_14
    · exact alpha_part_635_15
    · exact alpha_part_635_16
    · exact alpha_part_635_17
    · exact alpha_part_635_18
    · exact alpha_part_635_19
    · exact alpha_part_635_20
    · exact alpha_part_635_21
    · exact alpha_part_635_22
    · exact alpha_part_635_23
    · exact alpha_part_635_24
    · exact alpha_part_635_25
    · exact alpha_part_635_26
    · exact alpha_part_635_27
    · exact alpha_part_635_28
    · exact alpha_part_635_29
    · exact alpha_part_635_30
    · exact alpha_part_635_31
    · exact alpha_part_635_32
    · exact alpha_part_635_33
    · exact alpha_part_635_34
    · exact alpha_part_635_35
    · exact alpha_part_635_36
    · exact alpha_part_635_37
    · exact alpha_part_635_38
    · exact alpha_part_635_39
    · exact alpha_part_635_40
    · exact alpha_part_635_41
    · exact alpha_part_635_42
    · exact alpha_part_635_43
    · exact alpha_part_635_44
    · exact alpha_part_635_45
    · exact alpha_part_635_46
    · exact alpha_part_635_47
    · exact alpha_part_635_48
    · exact alpha_part_635_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
