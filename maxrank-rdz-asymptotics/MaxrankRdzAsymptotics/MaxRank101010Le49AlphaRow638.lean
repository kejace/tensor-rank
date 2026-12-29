module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized638 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199130428546223082366856 * (r6 col / rDen col % 65536) + 1068605899900202029763856 * (r493 col / rDen col % 65536) + 1227563017190425878746130 * (r988 col / rDen col % 65536))) + (989118411885569738583654 * (r16 col / rDen col % 65536) + 988814200985025978774320 * (r503 col / rDen col % 65536) + 1410305808644901684752904 * (r998 col / rDen col % 65536))) + (1056167199058172591190648 * (r26 col / rDen col % 65536) + 1305421776098747690305000 * (r513 col / rDen col % 65536) + 1118479625464447649507683 * (r1008 col / rDen col % 65536))) + (1236278317827590937998008 * (r36 col / rDen col % 65536) + 1273933082451844075859580 * (r523 col / rDen col % 65536) + 1297409320841619138766984 * (r1018 col / rDen col % 65536))) + (1075073915966605047038308 * (r46 col / rDen col % 65536) + 998406454767544002197716 * (r533 col / rDen col % 65536) + 1527539552504550397135696 * (r1028 col / rDen col % 65536))) + (1205322199758578350136344 * (r56 col / rDen col % 65536) + 1373818981282763233920024 * (r543 col / rDen col % 65536) + 1206372448369394517754660 * (r1038 col / rDen col % 65536))) + (1163256268163485061412407 * (r66 col / rDen col % 65536) + 1221150797008015125255857 * (r553 col / rDen col % 65536) + 1135331656708104736045655 * (r1048 col / rDen col % 65536))) + (1138236993308048596093675 * (r76 col / rDen col % 65536) + 1199491847153427118080994 * (r563 col / rDen col % 65536) + 1218284164371939855746214 * (r1058 col / rDen col % 65536))) + (1232181855532151820305986 * (r86 col / rDen col % 65536) + 1095288854236648825071946 * (r573 col / rDen col % 65536) + 1177195320556298282879476 * (r1068 col / rDen col % 65536))) + (1441721712415821542620641 * (r96 col / rDen col % 65536) + 1160896080899295871543847 * (r583 col / rDen col % 65536) + 1159631081610425471215191 * (r1078 col / rDen col % 65536))) + (1187896522015837084946436 * (r106 col / rDen col % 65536) + 1249426897030948186621676 * (r593 col / rDen col % 65536) + 1199772127484830694064876 * (r1088 col / rDen col % 65536))) + (1166580068599066624248816 * (r116 col / rDen col % 65536) + 1098953187154716300279696 * (r603 col / rDen col % 65536) + 1351430111071942278309488 * (r1098 col / rDen col % 65536))) + (1157201070167220355282314 * (r126 col / rDen col % 65536) + 1146367103797177750755686 * (r613 col / rDen col % 65536) + 1287076033397428376644956 * (r1108 col / rDen col % 65536))) + (1280827060722336928034176 * (r136 col / rDen col % 65536) + 1068258954103886857625426 * (r623 col / rDen col % 65536) + 1074980795852322055160512 * (r1118 col / rDen col % 65536))) + (1220318532121745914848762 * (r146 col / rDen col % 65536) + 1216454554513840951004753 * (r633 col / rDen col % 65536) + 1270620597727733409713418 * (r1128 col / rDen col % 65536))) + (1133916934010975344629886 * (r156 col / rDen col % 65536) + 1284799193521868371596451 * (r643 col / rDen col % 65536) + 1192631386953084239627386 * (r1138 col / rDen col % 65536))) + (1120270222278080940721309 * (r166 col / rDen col % 65536) + 1265624419073651347090090 * (r653 col / rDen col % 65536) + 1167373152955676137507474 * (r1148 col / rDen col % 65536))) + (1201394256798450285987949 * (r176 col / rDen col % 65536) + 1231397533865887284538388 * (r663 col / rDen col % 65536) + 1165473653902948644213700 * (r1158 col / rDen col % 65536))) + (1225555326605372213263315 * (r186 col / rDen col % 65536) + 1194334948437864542709751 * (r673 col / rDen col % 65536) + 1146665344811423067047101 * (r1168 col / rDen col % 65536))) + (1228586603450867855573692 * (r196 col / rDen col % 65536) + 1206841908644267878208128 * (r683 col / rDen col % 65536) + 1199934494095177105992288 * (r1178 col / rDen col % 65536))) + (1196855152538997667334803 * (r206 col / rDen col % 65536) + 1115612709189497318929427 * (r693 col / rDen col % 65536) + 1213436504498565637000393 * (r1188 col / rDen col % 65536))) + (1208428420523555976839704 * (r216 col / rDen col % 65536) + 1207973146434438276471412 * (r703 col / rDen col % 65536) + 1218145959572994225170144 * (r1198 col / rDen col % 65536))) + (1122731330057101219576482 * (r226 col / rDen col % 65536) + 1210367743971338884511432 * (r713 col / rDen col % 65536) + 1205474210564927309359140 * (r1208 col / rDen col % 65536))) + (1202766601404999920437855 * (r236 col / rDen col % 65536) + 1211229853222786951734325 * (r723 col / rDen col % 65536) + 1125079950309912806962067 * (r1218 col / rDen col % 65536))) + (1025255666540001866288344 * (r246 col / rDen col % 65536) + 1176364247599724945248750 * (r733 col / rDen col % 65536) + 1234235538337253259473488 * (r1228 col / rDen col % 65536))) + (1306152444970295200114784 * (r256 col / rDen col % 65536) + 1116238573441673979358816 * (r743 col / rDen col % 65536) + 1119189468587966854003396 * (r1238 col / rDen col % 65536))) + (1127567361841674711298978 * (r266 col / rDen col % 65536) + 1205283966293982902845135 * (r753 col / rDen col % 65536) + 1213460205391571216418814 * (r1248 col / rDen col % 65536))) + (1426951004967172983062664 * (r276 col / rDen col % 65536) + 1222047440930491220828276 * (r763 col / rDen col % 65536) + 1229566826064026451935976 * (r1258 col / rDen col % 65536))) + (1189515119370562212909352 * (r286 col / rDen col % 65536) + 1239513019044116640327175 * (r773 col / rDen col % 65536) + 1201368364519721547141592 * (r1268 col / rDen col % 65536))) + (1233058340113008631598723 * (r296 col / rDen col % 65536) + 1004744382279836198860877 * (r783 col / rDen col % 65536) + 1189751510277536525014679 * (r1278 col / rDen col % 65536))) + (1234254330833761729152067 * (r306 col / rDen col % 65536) + 1205563303924934817539636 * (r793 col / rDen col % 65536) + 1195489124505270075554716 * (r1288 col / rDen col % 65536))) + (1210062502656877717094429 * (r316 col / rDen col % 65536) + 1364114982239820026925109 * (r803 col / rDen col % 65536) + 1209661168047394045026265 * (r1298 col / rDen col % 65536))) + (1207575982892765517377182 * (r326 col / rDen col % 65536) + 1208684975789654792095580 * (r813 col / rDen col % 65536) + 1223439817801628865015880 * (r1308 col / rDen col % 65536))) + (1211550201039252049753090 * (r336 col / rDen col % 65536) + 1345739300536407455583356 * (r823 col / rDen col % 65536) + 1214183879334508249090606 * (r1318 col / rDen col % 65536))) + (1211346556192805892415155 * (r346 col / rDen col % 65536) + 1222716785743344274294459 * (r833 col / rDen col % 65536) + 1226411824892087725920553 * (r1328 col / rDen col % 65536))) + (987699847015407288854004 * (r356 col / rDen col % 65536) + 1156544735359954052723968 * (r843 col / rDen col % 65536) + 1247248765514079024562240 * (r1338 col / rDen col % 65536))) + (1039587686934241954389838 * (r366 col / rDen col % 65536) + 1420827744542876033591929 * (r853 col / rDen col % 65536) + 841572134660022813255022 * (r1348 col / rDen col % 65536))) + (1209890935352224880596996 * (r376 col / rDen col % 65536) + 1209548283978275433013036 * (r863 col / rDen col % 65536) + 1308552448527437312556976 * (r1358 col / rDen col % 65536))) + (1191595645486025210713405 * (r386 col / rDen col % 65536) + 1228961580635997464211337 * (r873 col / rDen col % 65536) + 1188277674195779475462877 * (r1368 col / rDen col % 65536))) + (1219026103155702831847867 * (r396 col / rDen col % 65536) + 1191072541971492775840810 * (r883 col / rDen col % 65536) + 1196090870075374149573550 * (r1378 col / rDen col % 65536))) + (1130645304490923460397536 * (r406 col / rDen col % 65536) + 1204198853458238245767856 * (r893 col / rDen col % 65536) + 1232408664792285159391258 * (r1388 col / rDen col % 65536))) + (1217441495504048438419091 * (r416 col / rDen col % 65536) + 1216558846844001056684473 * (r903 col / rDen col % 65536) + 1220757043137248976705331 * (r1398 col / rDen col % 65536))) + (1217267788138989767182426 * (r426 col / rDen col % 65536) + 1221845115053981973973576 * (r913 col / rDen col % 65536) + 1254827684718444589153876 * (r1408 col / rDen col % 65536))) + (1369098365786749520845514 * (r436 col / rDen col % 65536) + 1039393554533616350339996 * (r923 col / rDen col % 65536) + 1125691859598815175427736 * (r1418 col / rDen col % 65536))) + (987048254062536565786519 * (r446 col / rDen col % 65536) + 938486795265375741508668 * (r933 col / rDen col % 65536) + 1608030528526483288181860 * (r1428 col / rDen col % 65536))) + (1322834228347616551509835 * (r456 col / rDen col % 65536) + 1195531986123991239330421 * (r943 col / rDen col % 65536) + 1190149957368774120892471 * (r1438 col / rDen col % 65536))) + (1363391385311404592056450 * (r466 col / rDen col % 65536) + 1248201232776817038208316 * (r953 col / rDen col % 65536) + 1247678592384605861533816 * (r1448 col / rDen col % 65536))) + (1147428144152459112327998 * (r476 col / rDen col % 65536) + 1047635040621250976002682 * (r963 col / rDen col % 65536) + 1307406302285433314167619 * (r1458 col / rDen col % 65536))) + (1317725015269152164442582 * (r486 col / rDen col % 65536) + 1257501594109064120240804 * (r973 col / rDen col % 65536) + 1233173132391386833835574 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176529403830423329066721384 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_638 (col : Nat) : specialized638 col = jrNat 638 col := by
  rfl

def alphaSpecial638 (b : Nat) : Nat :=
  sumNat (fun j => (specialized638 (20*b+j) - if 638 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_638 (b : Nat) : alphaPart 638 b = alphaSpecial638 b := by
  unfold alphaPart alphaSpecial638
  simp only [specialized_correct_638]

theorem alpha_part_638_0 : alphaPart 638 0 = 4196255570427676701243172 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_1 : alphaPart 638 1 = 5431331098831934118690780 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_2 : alphaPart 638 2 = 7461129459841654494568932 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_3 : alphaPart 638 3 = 3931358800986421378815383 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_4 : alphaPart 638 4 = 6307094579036827472201251 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_5 : alphaPart 638 5 = 5397044218118991449664282 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_6 : alphaPart 638 6 = 6793609154324440080608493 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_7 : alphaPart 638 7 = 5711792362542205978308745 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_8 : alphaPart 638 8 = 5386071813045008015230369 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_9 : alphaPart 638 9 = 5606097534163994011492816 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_10 : alphaPart 638 10 = 5145300327028688445796423 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_11 : alphaPart 638 11 = 6523467499909570995339750 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_12 : alphaPart 638 12 = 6665197259459970810809785 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_13 : alphaPart 638 13 = 6619422526786083312431625 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_14 : alphaPart 638 14 = 5582599958465001172938370 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_15 : alphaPart 638 15 = 4960899896937340650038662 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_16 : alphaPart 638 16 = 5242581009056996031130058 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_17 : alphaPart 638 17 = 5567895901796583443631766 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_18 : alphaPart 638 18 = 4632612127634804568460818 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_19 : alphaPart 638 19 = 5013992179827927554914463 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_20 : alphaPart 638 20 = 5470299427662170468535842 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_21 : alphaPart 638 21 = 5264863996452693411147892 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_22 : alphaPart 638 22 = 4435652452201930705388790 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_23 : alphaPart 638 23 = 5393769854339477019803142 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_24 : alphaPart 638 24 = 6116267268909664914331846 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_25 : alphaPart 638 25 = 4854428872134629710339474 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_26 : alphaPart 638 26 = 5986285396456897059767006 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_27 : alphaPart 638 27 = 6183736208980210539811906 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_28 : alphaPart 638 28 = 4874136045322783428597522 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_29 : alphaPart 638 29 = 6649843665113903371862000 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_30 : alphaPart 638 30 = 7268021865295623784161875 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_31 : alphaPart 638 31 = 5877429627718291706266486 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_32 : alphaPart 638 32 = 4279139627612277625466395 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_33 : alphaPart 638 33 = 6701945990081909155927448 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_34 : alphaPart 638 34 = 5943456559772979798276585 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_35 : alphaPart 638 35 = 6551457597812417034562863 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_36 : alphaPart 638 36 = 6151683811203057592197118 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_37 : alphaPart 638 37 = 5414100972739092753674864 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_38 : alphaPart 638 38 = 6001246663428897847293758 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_39 : alphaPart 638 39 = 7608047854795961230730224 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_40 : alphaPart 638 40 = 5467021316521591085877746 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_41 : alphaPart 638 41 = 5238834793370012781630302 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_42 : alphaPart 638 42 = 6494010040013277721668851 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_43 : alphaPart 638 43 = 7296357248765656817665525 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_44 : alphaPart 638 44 = 5339071141518611028019550 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_45 : alphaPart 638 45 = 5376449093526866178305754 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_46 : alphaPart 638 46 = 5948425182960251914079530 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_47 : alphaPart 638 47 = 6069219028495171951584405 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_48 : alphaPart 638 48 = 5696897773855179772526636 := by
  rw [alpha_special_eq_638]
  decide +kernel
theorem alpha_part_638_49 : alphaPart 638 49 = 6030689705349916173466029 := by
  rw [alpha_special_eq_638]
  decide +kernel

def alphaValues638 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4196255570427676701243172 else (if b < 2 then 5431331098831934118690780 else 7461129459841654494568932)) else (if b < 4 then 3931358800986421378815383 else (if b < 5 then 6307094579036827472201251 else 5397044218118991449664282))) else (if b < 9 then (if b < 7 then 6793609154324440080608493 else (if b < 8 then 5711792362542205978308745 else 5386071813045008015230369)) else (if b < 10 then 5606097534163994011492816 else (if b < 11 then 5145300327028688445796423 else 6523467499909570995339750)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6665197259459970810809785 else (if b < 14 then 6619422526786083312431625 else 5582599958465001172938370)) else (if b < 16 then 4960899896937340650038662 else (if b < 17 then 5242581009056996031130058 else 5567895901796583443631766))) else (if b < 21 then (if b < 19 then 4632612127634804568460818 else (if b < 20 then 5013992179827927554914463 else 5470299427662170468535842)) else (if b < 23 then (if b < 22 then 5264863996452693411147892 else 4435652452201930705388790) else (if b < 24 then 5393769854339477019803142 else 6116267268909664914331846))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4854428872134629710339474 else (if b < 27 then 5986285396456897059767006 else 6183736208980210539811906)) else (if b < 29 then 4874136045322783428597522 else (if b < 30 then 6649843665113903371862000 else 7268021865295623784161875))) else (if b < 34 then (if b < 32 then 5877429627718291706266486 else (if b < 33 then 4279139627612277625466395 else 6701945990081909155927448)) else (if b < 35 then 5943456559772979798276585 else (if b < 36 then 6551457597812417034562863 else 6151683811203057592197118)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5414100972739092753674864 else (if b < 39 then 6001246663428897847293758 else 7608047854795961230730224)) else (if b < 41 then 5467021316521591085877746 else (if b < 42 then 5238834793370012781630302 else 6494010040013277721668851))) else (if b < 46 then (if b < 44 then 7296357248765656817665525 else (if b < 45 then 5339071141518611028019550 else 5376449093526866178305754)) else (if b < 48 then (if b < 47 then 5948425182960251914079530 else 6069219028495171951584405) else (if b < 49 then 5696897773855179772526636 else 6030689705349916173466029))))))

theorem alpha_row_638 : alphaRow 638 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 638 380000000000000000000000000 alphaValues638
  · intro b
    fin_cases b
    · exact alpha_part_638_0
    · exact alpha_part_638_1
    · exact alpha_part_638_2
    · exact alpha_part_638_3
    · exact alpha_part_638_4
    · exact alpha_part_638_5
    · exact alpha_part_638_6
    · exact alpha_part_638_7
    · exact alpha_part_638_8
    · exact alpha_part_638_9
    · exact alpha_part_638_10
    · exact alpha_part_638_11
    · exact alpha_part_638_12
    · exact alpha_part_638_13
    · exact alpha_part_638_14
    · exact alpha_part_638_15
    · exact alpha_part_638_16
    · exact alpha_part_638_17
    · exact alpha_part_638_18
    · exact alpha_part_638_19
    · exact alpha_part_638_20
    · exact alpha_part_638_21
    · exact alpha_part_638_22
    · exact alpha_part_638_23
    · exact alpha_part_638_24
    · exact alpha_part_638_25
    · exact alpha_part_638_26
    · exact alpha_part_638_27
    · exact alpha_part_638_28
    · exact alpha_part_638_29
    · exact alpha_part_638_30
    · exact alpha_part_638_31
    · exact alpha_part_638_32
    · exact alpha_part_638_33
    · exact alpha_part_638_34
    · exact alpha_part_638_35
    · exact alpha_part_638_36
    · exact alpha_part_638_37
    · exact alpha_part_638_38
    · exact alpha_part_638_39
    · exact alpha_part_638_40
    · exact alpha_part_638_41
    · exact alpha_part_638_42
    · exact alpha_part_638_43
    · exact alpha_part_638_44
    · exact alpha_part_638_45
    · exact alpha_part_638_46
    · exact alpha_part_638_47
    · exact alpha_part_638_48
    · exact alpha_part_638_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
