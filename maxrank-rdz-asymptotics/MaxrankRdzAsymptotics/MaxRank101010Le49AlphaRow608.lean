module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized608 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352058430855332519676776 * (r6 col / rDen col % 65536) + 1068605899900202029763856 * (r490 col / rDen col % 65536) + 936594604188560508076106 * (r988 col / rDen col % 65536))) + (1385702196963004084719160 * (r16 col / rDen col % 65536) + 988814200985025978774320 * (r500 col / rDen col % 65536) + 1046969381025864131808160 * (r998 col / rDen col % 65536))) + (1148944982992036238506840 * (r26 col / rDen col % 65536) + 1305421776098747690305000 * (r510 col / rDen col % 65536) + 1173412024224912550093135 * (r1008 col / rDen col % 65536))) + (1186388451826872331278610 * (r36 col / rDen col % 65536) + 1273933082451844075859580 * (r520 col / rDen col % 65536) + 1136018943073600645499422 * (r1018 col / rDen col % 65536))) + (1082316874361075323557319 * (r46 col / rDen col % 65536) + 998406454767544002197716 * (r530 col / rDen col % 65536) + 1510298811444214862218156 * (r1028 col / rDen col % 65536))) + (1101459580020772230659840 * (r56 col / rDen col % 65536) + 1373818981282763233920024 * (r540 col / rDen col % 65536) + 1132779828368713913966208 * (r1038 col / rDen col % 65536))) + (1187118851557362574222345 * (r66 col / rDen col % 65536) + 1221150797008015125255857 * (r550 col / rDen col % 65536) + 1173784998023230604728297 * (r1048 col / rDen col % 65536))) + (1135326124740980385358582 * (r76 col / rDen col % 65536) + 1199491847153427118080994 * (r560 col / rDen col % 65536) + 1218669528127672596324748 * (r1058 col / rDen col % 65536))) + (1070563149605510551188292 * (r86 col / rDen col % 65536) + 1095288854236648825071946 * (r570 col / rDen col % 65536) + 1397707630324017082334056 * (r1068 col / rDen col % 65536))) + (1175721705791051955742169 * (r96 col / rDen col % 65536) + 1160896080899295871543847 * (r580 col / rDen col % 65536) + 1215956820341917839058079 * (r1078 col / rDen col % 65536))) + (1147780752671815797615126 * (r106 col / rDen col % 65536) + 1249426897030948186621676 * (r590 col / rDen col % 65536) + 1182310421957097281361426 * (r1088 col / rDen col % 65536))) + (1186134658529126207132496 * (r116 col / rDen col % 65536) + 1098953187154716300279696 * (r600 col / rDen col % 65536) + 1285623910546715122906832 * (r1098 col / rDen col % 65536))) + (1185159160471612805078975 * (r126 col / rDen col % 65536) + 1146367103797177750755686 * (r610 col / rDen col % 65536) + 1244834538608389221501866 * (r1108 col / rDen col % 65536))) + (1036909489586835615373926 * (r136 col / rDen col % 65536) + 1068258954103886857625426 * (r620 col / rDen col % 65536) + 1529375523376526057063139 * (r1118 col / rDen col % 65536))) + (1217675757258622788982396 * (r146 col / rDen col % 65536) + 1216454554513840951004753 * (r630 col / rDen col % 65536) + 1256309220285230554327516 * (r1128 col / rDen col % 65536))) + (1537461583400824937034856 * (r156 col / rDen col % 65536) + 1284799193521868371596451 * (r640 col / rDen col % 65536) + 1280294749266646694764856 * (r1138 col / rDen col % 65536))) + (1265047232358860056867415 * (r166 col / rDen col % 65536) + 1265624419073651347090090 * (r650 col / rDen col % 65536) + 1235229791684638350845110 * (r1148 col / rDen col % 65536))) + (1199193540987081870371824 * (r176 col / rDen col % 65536) + 1231397533865887284538388 * (r660 col / rDen col % 65536) + 1152776970564601171307200 * (r1158 col / rDen col % 65536))) + (1195719447312302186476880 * (r186 col / rDen col % 65536) + 1194334948437864542709751 * (r670 col / rDen col % 65536) + 1258370160353563458156976 * (r1168 col / rDen col % 65536))) + (1204870885567440445944112 * (r196 col / rDen col % 65536) + 1206841908644267878208128 * (r680 col / rDen col % 65536) + 1210780233572987313017728 * (r1178 col / rDen col % 65536))) + (1227391509499417108940098 * (r206 col / rDen col % 65536) + 1115612709189497318929427 * (r690 col / rDen col % 65536) + 1202025380085241053420838 * (r1188 col / rDen col % 65536))) + (1204788895439342514939352 * (r216 col / rDen col % 65536) + 1207973146434438276471412 * (r700 col / rDen col % 65536) + 1285610760495781166692832 * (r1198 col / rDen col % 65536))) + (1192975342652991122605818 * (r226 col / rDen col % 65536) + 1210367743971338884511432 * (r710 col / rDen col % 65536) + 1208287091884927772931924 * (r1208 col / rDen col % 65536))) + (1207570949611089779693269 * (r236 col / rDen col % 65536) + 1211229853222786951734325 * (r720 col / rDen col % 65536) + 1190481879267777471104273 * (r1218 col / rDen col % 65536))) + (1270059922543760229141271 * (r246 col / rDen col % 65536) + 1176364247599724945248750 * (r730 col / rDen col % 65536) + 1200501549674223693805906 * (r1228 col / rDen col % 65536))) + (1295976402383987781357024 * (r256 col / rDen col % 65536) + 1116238573441673979358816 * (r740 col / rDen col % 65536) + 1128581555644847630854996 * (r1238 col / rDen col % 65536))) + (1283014985721392289443254 * (r266 col / rDen col % 65536) + 1205283966293982902845135 * (r750 col / rDen col % 65536) + 1204796576383918861897258 * (r1248 col / rDen col % 65536))) + (1185738015074364817740014 * (r276 col / rDen col % 65536) + 1222047440930491220828276 * (r760 col / rDen col % 65536) + 1206730570371799551464726 * (r1258 col / rDen col % 65536))) + (1150345009342191486443434 * (r286 col / rDen col % 65536) + 1239513019044116640327175 * (r770 col / rDen col % 65536) + 1186117686085671463832854 * (r1268 col / rDen col % 65536))) + (1217902220934368610003912 * (r296 col / rDen col % 65536) + 1004744382279836198860877 * (r780 col / rDen col % 65536) + 1201793688694026473340840 * (r1278 col / rDen col % 65536))) + (1201189892982664663046683 * (r306 col / rDen col % 65536) + 1205563303924934817539636 * (r790 col / rDen col % 65536) + 1213029704230775131429756 * (r1288 col / rDen col % 65536))) + (1118320701272133309277142 * (r316 col / rDen col % 65536) + 1364114982239820026925109 * (r800 col / rDen col % 65536) + 1150311122907416661570334 * (r1298 col / rDen col % 65536))) + (1208663876104171932596372 * (r326 col / rDen col % 65536) + 1208684975789654792095580 * (r810 col / rDen col % 65536) + 1211742343698092921825840 * (r1308 col / rDen col % 65536))) + (1171215257285738301988300 * (r336 col / rDen col % 65536) + 1345739300536407455583356 * (r820 col / rDen col % 65536) + 1133371105297893037449556 * (r1318 col / rDen col % 65536))) + (1221115766389044256575712 * (r346 col / rDen col % 65536) + 1222716785743344274294459 * (r830 col / rDen col % 65536) + 1296978966557989161667744 * (r1328 col / rDen col % 65536))) + (1057443484763207471586320 * (r356 col / rDen col % 65536) + 1156544735359954052723968 * (r840 col / rDen col % 65536) + 1235167084394828853384448 * (r1338 col / rDen col % 65536))) + (1266064618992982010421928 * (r366 col / rDen col % 65536) + 1420827744542876033591929 * (r850 col / rDen col % 65536) + 1332879876348780046973992 * (r1348 col / rDen col % 65536))) + (1208500313088248781030255 * (r376 col / rDen col % 65536) + 1209548283978275433013036 * (r860 col / rDen col % 65536) + 1165001781126474588996436 * (r1358 col / rDen col % 65536))) + (1273877080467452260111309 * (r386 col / rDen col % 65536) + 1228961580635997464211337 * (r870 col / rDen col % 65536) + 1286312409574690081868653 * (r1368 col / rDen col % 65536))) + (1136654726415704520082840 * (r396 col / rDen col % 65536) + 1191072541971492775840810 * (r880 col / rDen col % 65536) + 1300764413113796606444272 * (r1378 col / rDen col % 65536))) + (1182509697233337381330976 * (r406 col / rDen col % 65536) + 1204198853458238245767856 * (r890 col / rDen col % 65536) + 1216850214479604135455686 * (r1388 col / rDen col % 65536))) + (1190542113036931754862652 * (r416 col / rDen col % 65536) + 1216558846844001056684473 * (r900 col / rDen col % 65536) + 1183384483316797520952508 * (r1398 col / rDen col % 65536))) + (1236247949103292430039326 * (r426 col / rDen col % 65536) + 1221845115053981973973576 * (r910 col / rDen col % 65536) + 1359266437476613603064860 * (r1408 col / rDen col % 65536))) + (1362431598422043333743829 * (r436 col / rDen col % 65536) + 1039393554533616350339996 * (r920 col / rDen col % 65536) + 1129156257596661791793036 * (r1418 col / rDen col % 65536))) + (1066193312949719641028954 * (r446 col / rDen col % 65536) + 938486795265375741508668 * (r930 col / rDen col % 65536) + 1465667484248513277263640 * (r1428 col / rDen col % 65536))) + (1137115826833401641833174 * (r456 col / rDen col % 65536) + 1195531986123991239330421 * (r940 col / rDen col % 65536) + 1220762474584471746037166 * (r1438 col / rDen col % 65536))) + (1225071025977419075824415 * (r466 col / rDen col % 65536) + 1248201232776817038208316 * (r950 col / rDen col % 65536) + 1212976376194532602203716 * (r1448 col / rDen col % 65536))) + (1407403199435895902364952 * (r476 col / rDen col % 65536) + 1047635040621250976002682 * (r960 col / rDen col % 65536) + 891090258885857099405020 * (r1458 col / rDen col % 65536))) + (934471846477081987379336 * (r486 col / rDen col % 65536) + 1257501594109064120240804 * (r970 col / rDen col % 65536) + 1147760189763639557000456 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176868635219881245432907264 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_608 (col : Nat) : specialized608 col = jrNat 608 col := by
  rfl

def alphaSpecial608 (b : Nat) : Nat :=
  sumNat (fun j => (specialized608 (20*b+j) - if 608 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_608 (b : Nat) : alphaPart 608 b = alphaSpecial608 b := by
  unfold alphaPart alphaSpecial608
  simp only [specialized_correct_608]

theorem alpha_part_608_0 : alphaPart 608 0 = 6994070103167304800431610 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_1 : alphaPart 608 1 = 5506486917605448802453298 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_2 : alphaPart 608 2 = 7610994953930692996978934 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_3 : alphaPart 608 3 = 4059378264015570992616290 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_4 : alphaPart 608 4 = 4870277223842668237821033 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_5 : alphaPart 608 5 = 5106618294984794987382392 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_6 : alphaPart 608 6 = 5770417254905520902520211 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_7 : alphaPart 608 7 = 8359914585426609527642004 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_8 : alphaPart 608 8 = 6593506250879254613190227 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_9 : alphaPart 608 9 = 5566763443910326840183430 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_10 : alphaPart 608 10 = 6573841929415573454872168 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_11 : alphaPart 608 11 = 6256829224163210025846638 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_12 : alphaPart 608 12 = 5275252237134585142758631 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_13 : alphaPart 608 13 = 5258284337711583427550656 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_14 : alphaPart 608 14 = 6341126922238196793677646 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_15 : alphaPart 608 15 = 6151603316731893868129818 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_16 : alphaPart 608 16 = 5726450134512523907924977 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_17 : alphaPart 608 17 = 4852196862761683099713501 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_18 : alphaPart 608 18 = 6802706874455507352490259 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_19 : alphaPart 608 19 = 4443220164180397835298361 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_20 : alphaPart 608 20 = 5666076805148008053840773 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_21 : alphaPart 608 21 = 4404913830758877998401660 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_22 : alphaPart 608 22 = 6271890516804579261518851 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_23 : alphaPart 608 23 = 5996767272930113662494198 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_24 : alphaPart 608 24 = 5903832345749826236960097 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_25 : alphaPart 608 25 = 7638235709412322023245203 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_26 : alphaPart 608 26 = 5293293576527945484116035 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_27 : alphaPart 608 27 = 6489681646160052371807710 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_28 : alphaPart 608 28 = 5669693303046502060981849 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_29 : alphaPart 608 29 = 8539429122273409595800598 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_30 : alphaPart 608 30 = 5550210685057440029044297 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_31 : alphaPart 608 31 = 7657076088726428487759554 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_32 : alphaPart 608 32 = 6090491812305062680376278 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_33 : alphaPart 608 33 = 6684206052240081333730108 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_34 : alphaPart 608 34 = 6789568063899066901311088 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_35 : alphaPart 608 35 = 6795042203867917720827207 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_36 : alphaPart 608 36 = 8218142143564905053393993 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_37 : alphaPart 608 37 = 7105513793569299744374971 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_38 : alphaPart 608 38 = 7391933253828971160605572 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_39 : alphaPart 608 39 = 5279088805921086347554597 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_40 : alphaPart 608 40 = 3970298509593069313118501 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_41 : alphaPart 608 41 = 3573750269007295489996475 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_42 : alphaPart 608 42 = 6200247077402305733751716 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_43 : alphaPart 608 43 = 5512640604732751041633200 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_44 : alphaPart 608 44 = 6162627695177210823668501 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_45 : alphaPart 608 45 = 4065548040869724049944245 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_46 : alphaPart 608 46 = 5776589728442257031951347 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_47 : alphaPart 608 47 = 4767358253950430918773629 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_48 : alphaPart 608 48 = 6232520461408208328738007 := by
  rw [alpha_special_eq_608]
  decide +kernel
theorem alpha_part_608_49 : alphaPart 608 49 = 7214576148592601878476233 := by
  rw [alpha_special_eq_608]
  decide +kernel

def alphaValues608 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6994070103167304800431610 else (if b < 2 then 5506486917605448802453298 else 7610994953930692996978934)) else (if b < 4 then 4059378264015570992616290 else (if b < 5 then 4870277223842668237821033 else 5106618294984794987382392))) else (if b < 9 then (if b < 7 then 5770417254905520902520211 else (if b < 8 then 8359914585426609527642004 else 6593506250879254613190227)) else (if b < 10 then 5566763443910326840183430 else (if b < 11 then 6573841929415573454872168 else 6256829224163210025846638)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5275252237134585142758631 else (if b < 14 then 5258284337711583427550656 else 6341126922238196793677646)) else (if b < 16 then 6151603316731893868129818 else (if b < 17 then 5726450134512523907924977 else 4852196862761683099713501))) else (if b < 21 then (if b < 19 then 6802706874455507352490259 else (if b < 20 then 4443220164180397835298361 else 5666076805148008053840773)) else (if b < 23 then (if b < 22 then 4404913830758877998401660 else 6271890516804579261518851) else (if b < 24 then 5996767272930113662494198 else 5903832345749826236960097))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7638235709412322023245203 else (if b < 27 then 5293293576527945484116035 else 6489681646160052371807710)) else (if b < 29 then 5669693303046502060981849 else (if b < 30 then 8539429122273409595800598 else 5550210685057440029044297))) else (if b < 34 then (if b < 32 then 7657076088726428487759554 else (if b < 33 then 6090491812305062680376278 else 6684206052240081333730108)) else (if b < 35 then 6789568063899066901311088 else (if b < 36 then 6795042203867917720827207 else 8218142143564905053393993)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7105513793569299744374971 else (if b < 39 then 7391933253828971160605572 else 5279088805921086347554597)) else (if b < 41 then 3970298509593069313118501 else (if b < 42 then 3573750269007295489996475 else 6200247077402305733751716))) else (if b < 46 then (if b < 44 then 5512640604732751041633200 else (if b < 45 then 6162627695177210823668501 else 4065548040869724049944245)) else (if b < 48 then (if b < 47 then 5776589728442257031951347 else 4767358253950430918773629) else (if b < 49 then 6232520461408208328738007 else 7214576148592601878476233))))))

theorem alpha_row_608 : alphaRow 608 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 608 380000000000000000000000000 alphaValues608
  · intro b
    fin_cases b
    · exact alpha_part_608_0
    · exact alpha_part_608_1
    · exact alpha_part_608_2
    · exact alpha_part_608_3
    · exact alpha_part_608_4
    · exact alpha_part_608_5
    · exact alpha_part_608_6
    · exact alpha_part_608_7
    · exact alpha_part_608_8
    · exact alpha_part_608_9
    · exact alpha_part_608_10
    · exact alpha_part_608_11
    · exact alpha_part_608_12
    · exact alpha_part_608_13
    · exact alpha_part_608_14
    · exact alpha_part_608_15
    · exact alpha_part_608_16
    · exact alpha_part_608_17
    · exact alpha_part_608_18
    · exact alpha_part_608_19
    · exact alpha_part_608_20
    · exact alpha_part_608_21
    · exact alpha_part_608_22
    · exact alpha_part_608_23
    · exact alpha_part_608_24
    · exact alpha_part_608_25
    · exact alpha_part_608_26
    · exact alpha_part_608_27
    · exact alpha_part_608_28
    · exact alpha_part_608_29
    · exact alpha_part_608_30
    · exact alpha_part_608_31
    · exact alpha_part_608_32
    · exact alpha_part_608_33
    · exact alpha_part_608_34
    · exact alpha_part_608_35
    · exact alpha_part_608_36
    · exact alpha_part_608_37
    · exact alpha_part_608_38
    · exact alpha_part_608_39
    · exact alpha_part_608_40
    · exact alpha_part_608_41
    · exact alpha_part_608_42
    · exact alpha_part_608_43
    · exact alpha_part_608_44
    · exact alpha_part_608_45
    · exact alpha_part_608_46
    · exact alpha_part_608_47
    · exact alpha_part_608_48
    · exact alpha_part_608_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
