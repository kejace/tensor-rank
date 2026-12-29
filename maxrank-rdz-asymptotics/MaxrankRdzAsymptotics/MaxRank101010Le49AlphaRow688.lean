module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized688 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1266340717295218290184456 * (r6 col / rDen col % 65536) + 1068605899900202029763856 * (r498 col / rDen col % 65536) + 1099685383536622700951410 * (r988 col / rDen col % 65536))) + (1278331236386133036162430 * (r16 col / rDen col % 65536) + 988814200985025978774320 * (r508 col / rDen col % 65536) + 1145338963227535987952680 * (r998 col / rDen col % 65536))) + (1077172597022768205732048 * (r26 col / rDen col % 65536) + 1305421776098747690305000 * (r518 col / rDen col % 65536) + 1130916621135048723725458 * (r1008 col / rDen col % 65536))) + (1297852619159269952011836 * (r36 col / rDen col % 65536) + 1273933082451844075859580 * (r528 col / rDen col % 65536) + 1496598064956071999343716 * (r1018 col / rDen col % 65536))) + (1191430689623046064450436 * (r46 col / rDen col % 65536) + 998406454767544002197716 * (r538 col / rDen col % 65536) + 1250570267859986609549776 * (r1028 col / rDen col % 65536))) + (1259002921529186330456212 * (r56 col / rDen col % 65536) + 1373818981282763233920024 * (r548 col / rDen col % 65536) + 1244408316986991373670494 * (r1038 col / rDen col % 65536))) + (1220178432845514544539161 * (r66 col / rDen col % 65536) + 1221150797008015125255857 * (r558 col / rDen col % 65536) + 1227058834389775252482041 * (r1048 col / rDen col % 65536))) + (1249571843551437615759664 * (r76 col / rDen col % 65536) + 1199491847153427118080994 * (r568 col / rDen col % 65536) + 1203544778156042312353632 * (r1058 col / rDen col % 65536))) + (1146007649875841037548194 * (r86 col / rDen col % 65536) + 1095288854236648825071946 * (r578 col / rDen col % 65536) + 1294771272069588653012916 * (r1068 col / rDen col % 65536))) + (1127782069829879578879908 * (r96 col / rDen col % 65536) + 1160896080899295871543847 * (r588 col / rDen col % 65536) + 1226108081029068546674748 * (r1078 col / rDen col % 65536))) + (1109094219491285282495706 * (r106 col / rDen col % 65536) + 1249426897030948186621676 * (r598 col / rDen col % 65536) + 1165470838388497697438526 * (r1088 col / rDen col % 65536))) + (1300945598429239414376296 * (r116 col / rDen col % 65536) + 1098953187154716300279696 * (r608 col / rDen col % 65536) + 899255709496250436440872 * (r1098 col / rDen col % 65536))) + (1238691498868374362205065 * (r126 col / rDen col % 65536) + 1146367103797177750755686 * (r618 col / rDen col % 65536) + 1163953263499387336069766 * (r1108 col / rDen col % 65536))) + (1234636209020282562050926 * (r136 col / rDen col % 65536) + 1068258954103886857625426 * (r628 col / rDen col % 65536) + 1161029863066123338557863 * (r1118 col / rDen col % 65536))) + (1202501123651361654913074 * (r146 col / rDen col % 65536) + 1216454554513840951004753 * (r638 col / rDen col % 65536) + 1174134263902998283540482 * (r1128 col / rDen col % 65536))) + (1291095063084001550732911 * (r156 col / rDen col % 65536) + 1284799193521868371596451 * (r648 col / rDen col % 65536) + 1226775720913476875411661 * (r1138 col / rDen col % 65536))) + (986778732174547575574763 * (r166 col / rDen col % 65536) + 1265624419073651347090090 * (r658 col / rDen col % 65536) + 1104806010477100432027198 * (r1148 col / rDen col % 65536))) + (1229100663110579015393817 * (r176 col / rDen col % 65536) + 1231397533865887284538388 * (r668 col / rDen col % 65536) + 1325321402336196795564084 * (r1158 col / rDen col % 65536))) + (1176247937464435205280829 * (r186 col / rDen col % 65536) + 1194334948437864542709751 * (r678 col / rDen col % 65536) + 1331271025601002379353651 * (r1168 col / rDen col % 65536))) + (1217155632197733793157764 * (r196 col / rDen col % 65536) + 1206841908644267878208128 * (r688 col / rDen col % 65536) + 1205162138343570924197792 * (r1178 col / rDen col % 65536))) + (1324880086139197252368023 * (r206 col / rDen col % 65536) + 1115612709189497318929427 * (r698 col / rDen col % 65536) + 1165594895651344802821013 * (r1188 col / rDen col % 65536))) + (1210220755170146649677047 * (r216 col / rDen col % 65536) + 1207973146434438276471412 * (r708 col / rDen col % 65536) + 1184921981905208661382252 * (r1198 col / rDen col % 65536))) + (1146528567074731908561874 * (r226 col / rDen col % 65536) + 1210367743971338884511432 * (r718 col / rDen col % 65536) + 1206427157314419145920388 * (r1208 col / rDen col % 65536))) + (1206052333013918191735321 * (r236 col / rDen col % 65536) + 1211229853222786951734325 * (r728 col / rDen col % 65536) + 1169808845061690054837381 * (r1218 col / rDen col % 65536))) + (1013546688519759064965088 * (r246 col / rDen col % 65536) + 1176364247599724945248750 * (r738 col / rDen col % 65536) + 1235849033699786780651584 * (r1228 col / rDen col % 65536))) + (1190317936566803131763216 * (r256 col / rDen col % 65536) + 1116238573441673979358816 * (r748 col / rDen col % 65536) + 1226100163771226878233526 * (r1238 col / rDen col % 65536))) + (1232773263749542179664522 * (r266 col / rDen col % 65536) + 1205283966293982902845135 * (r758 col / rDen col % 65536) + 1207596719795609305580950 * (r1248 col / rDen col % 65536))) + (1250017608844622030903872 * (r276 col / rDen col % 65536) + 1222047440930491220828276 * (r768 col / rDen col % 65536) + 1212816085251335627027776 * (r1258 col / rDen col % 65536))) + (1134775759853592890555908 * (r286 col / rDen col % 65536) + 1239513019044116640327175 * (r778 col / rDen col % 65536) + 1180055879845195293406588 * (r1268 col / rDen col % 65536))) + (969592328104039376949789 * (r296 col / rDen col % 65536) + 1004744382279836198860877 * (r788 col / rDen col % 65536) + 1399086412299452536005513 * (r1278 col / rDen col % 65536))) + (1229999786474438335527706 * (r306 col / rDen col % 65536) + 1205563303924934817539636 * (r798 col / rDen col % 65536) + 1197746146834410739074376 * (r1288 col / rDen col % 65536))) + (1275960182915465909574899 * (r316 col / rDen col % 65536) + 1364114982239820026925109 * (r808 col / rDen col % 65536) + 1252292010683293763344375 * (r1298 col / rDen col % 65536))) + (1207492127009807059717517 * (r326 col / rDen col % 65536) + 1208684975789654792095580 * (r818 col / rDen col % 65536) + 1224341470656018498711020 * (r1308 col / rDen col % 65536))) + (1358992887786370310668750 * (r336 col / rDen col % 65536) + 1345739300536407455583356 * (r828 col / rDen col % 65536) + 1509591568514893439122306 * (r1318 col / rDen col % 65536))) + (1178306461688147742612532 * (r346 col / rDen col % 65536) + 1222716785743344274294459 * (r838 col / rDen col % 65536) + 987749232652773953933404 * (r1328 col / rDen col % 65536))) + (1122464777173620694387824 * (r356 col / rDen col % 65536) + 1156544735359954052723968 * (r848 col / rDen col % 65536) + 1223903454532205121606400 * (r1338 col / rDen col % 65536))) + (1251649450813588605102427 * (r366 col / rDen col % 65536) + 1420827744542876033591929 * (r858 col / rDen col % 65536) + 1301608330677874739356459 * (r1348 col / rDen col % 65536))) + (1207559240957331618766023 * (r376 col / rDen col % 65536) + 1209548283978275433013036 * (r868 col / rDen col % 65536) + 1067857117212243880970356 * (r1358 col / rDen col % 65536))) + (1253465710821473723332735 * (r386 col / rDen col % 65536) + 1228961580635997464211337 * (r878 col / rDen col % 65536) + 1261993154296554565079647 * (r1368 col / rDen col % 65536))) + (1176017017451906873514775 * (r396 col / rDen col % 65536) + 1191072541971492775840810 * (r888 col / rDen col % 65536) + 1250744726325338031345862 * (r1378 col / rDen col % 65536))) + (1216829012844794217621376 * (r406 col / rDen col % 65536) + 1204198853458238245767856 * (r898 col / rDen col % 65536) + 1206554993838383580173416 * (r1388 col / rDen col % 65536))) + (1260424675064060251235880 * (r416 col / rDen col % 65536) + 1216558846844001056684473 * (r908 col / rDen col % 65536) + 1280475568324341688568104 * (r1398 col / rDen col % 65536))) + (1196739079387625464405726 * (r426 col / rDen col % 65536) + 1221845115053981973973576 * (r918 col / rDen col % 65536) + 1141868013735645422756764 * (r1408 col / rDen col % 65536))) + (1363504861348056796695820 * (r436 col / rDen col % 65536) + 1039393554533616350339996 * (r928 col / rDen col % 65536) + 1128598534531098080101456 * (r1418 col / rDen col % 65536))) + (1210396187837701618362401 * (r446 col / rDen col % 65536) + 938486795265375741508668 * (r938 col / rDen col % 65536) + 1206280978617738071116476 * (r1428 col / rDen col % 65536))) + (1169790892644902443817989 * (r456 col / rDen col % 65536) + 1195531986123991239330421 * (r948 col / rDen col % 65536) + 1215376546176068657841241 * (r1438 col / rDen col % 65536))) + (1128605979244252461783276 * (r466 col / rDen col % 65536) + 1248201232776817038208316 * (r958 col / rDen col % 65536) + 1188774943212154787812176 * (r1448 col / rDen col % 65536))) + (1201407009030344739802558 * (r476 col / rDen col % 65536) + 1047635040621250976002682 * (r968 col / rDen col % 65536) + 1220966211221075654160259 * (r1458 col / rDen col % 65536))) + (1186741114694078615522094 * (r486 col / rDen col % 65536) + 1257501594109064120240804 * (r978 col / rDen col % 65536) + 1203981670204032849715470 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176590900913891811108672590 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_688 (col : Nat) : specialized688 col = jrNat 688 col := by
  rfl

def alphaSpecial688 (b : Nat) : Nat :=
  sumNat (fun j => (specialized688 (20*b+j) - if 688 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_688 (b : Nat) : alphaPart 688 b = alphaSpecial688 b := by
  unfold alphaPart alphaSpecial688
  simp only [specialized_correct_688]

theorem alpha_part_688_0 : alphaPart 688 0 = 6617305317685505257884925 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_1 : alphaPart 688 1 = 6272395662165697929960119 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_2 : alphaPart 688 2 = 5907531615673179942286964 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_3 : alphaPart 688 3 = 3986387643918285105558146 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_4 : alphaPart 688 4 = 4670306741710393373452946 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_5 : alphaPart 688 5 = 4853654785944538860287770 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_6 : alphaPart 688 6 = 6383343732182226754362291 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_7 : alphaPart 688 7 = 5657104335508524989314664 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_8 : alphaPart 688 8 = 7716831164985556771577309 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_9 : alphaPart 688 9 = 6716828104040917447287815 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_10 : alphaPart 688 10 = 4653211152511342386238749 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_11 : alphaPart 688 11 = 7067097121980995079350912 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_12 : alphaPart 688 12 = 2727031701141169995515060 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_13 : alphaPart 688 13 = 5042048761541848470731487 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_14 : alphaPart 688 14 = 3918499060935956242782479 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_15 : alphaPart 688 15 = 6570808949237253116661731 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_16 : alphaPart 688 16 = 4774779210847876486073787 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_17 : alphaPart 688 17 = 5570256731083840555223655 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_18 : alphaPart 688 18 = 5636571134003908374274545 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_19 : alphaPart 688 19 = 5949751569123464994336959 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_20 : alphaPart 688 20 = 6270453920336983470841348 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_21 : alphaPart 688 21 = 6320867134637720658898955 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_22 : alphaPart 688 22 = 4729496729106927047150962 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_23 : alphaPart 688 23 = 4046401169638931378173133 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_24 : alphaPart 688 24 = 5327007273481894363663341 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_25 : alphaPart 688 25 = 4851928738868016733571002 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_26 : alphaPart 688 26 = 4844125152277866625140858 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_27 : alphaPart 688 27 = 4640365349438690470425120 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_28 : alphaPart 688 28 = 4631930733797853877494788 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_29 : alphaPart 688 29 = 4708735725448815865460310 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_30 : alphaPart 688 30 = 4317839567674979639541991 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_31 : alphaPart 688 31 = 4875673723798212239256390 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_32 : alphaPart 688 32 = 4986632541555229993192138 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_33 : alphaPart 688 33 = 4841862594396568712597716 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_34 : alphaPart 688 34 = 5459678057812914239553688 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_35 : alphaPart 688 35 = 6607957259526346976598938 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_36 : alphaPart 688 36 = 6619013259712655455692392 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_37 : alphaPart 688 37 = 6242724302456043975783920 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_38 : alphaPart 688 38 = 5524389537129813555465209 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_39 : alphaPart 688 39 = 5308648222302719688399200 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_40 : alphaPart 688 40 = 4601019116166367367585154 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_41 : alphaPart 688 41 = 7073432514686745419778153 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_42 : alphaPart 688 42 = 4351657412336256999970118 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_43 : alphaPart 688 43 = 6004244355819838770560583 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_44 : alphaPart 688 44 = 4698323518567188012065804 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_45 : alphaPart 688 45 = 6312901940218523447619932 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_46 : alphaPart 688 46 = 4712477620722492486405335 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_47 : alphaPart 688 47 = 5583542200029193400495279 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_48 : alphaPart 688 48 = 7347812448399633796817604 := by
  rw [alpha_special_eq_688]
  decide +kernel
theorem alpha_part_688_49 : alphaPart 688 49 = 4349796237604941369031669 := by
  rw [alpha_special_eq_688]
  decide +kernel

def alphaValues688 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6617305317685505257884925 else (if b < 2 then 6272395662165697929960119 else 5907531615673179942286964)) else (if b < 4 then 3986387643918285105558146 else (if b < 5 then 4670306741710393373452946 else 4853654785944538860287770))) else (if b < 9 then (if b < 7 then 6383343732182226754362291 else (if b < 8 then 5657104335508524989314664 else 7716831164985556771577309)) else (if b < 10 then 6716828104040917447287815 else (if b < 11 then 4653211152511342386238749 else 7067097121980995079350912)))) else (if b < 18 then (if b < 15 then (if b < 13 then 2727031701141169995515060 else (if b < 14 then 5042048761541848470731487 else 3918499060935956242782479)) else (if b < 16 then 6570808949237253116661731 else (if b < 17 then 4774779210847876486073787 else 5570256731083840555223655))) else (if b < 21 then (if b < 19 then 5636571134003908374274545 else (if b < 20 then 5949751569123464994336959 else 6270453920336983470841348)) else (if b < 23 then (if b < 22 then 6320867134637720658898955 else 4729496729106927047150962) else (if b < 24 then 4046401169638931378173133 else 5327007273481894363663341))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4851928738868016733571002 else (if b < 27 then 4844125152277866625140858 else 4640365349438690470425120)) else (if b < 29 then 4631930733797853877494788 else (if b < 30 then 4708735725448815865460310 else 4317839567674979639541991))) else (if b < 34 then (if b < 32 then 4875673723798212239256390 else (if b < 33 then 4986632541555229993192138 else 4841862594396568712597716)) else (if b < 35 then 5459678057812914239553688 else (if b < 36 then 6607957259526346976598938 else 6619013259712655455692392)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6242724302456043975783920 else (if b < 39 then 5524389537129813555465209 else 5308648222302719688399200)) else (if b < 41 then 4601019116166367367585154 else (if b < 42 then 7073432514686745419778153 else 4351657412336256999970118))) else (if b < 46 then (if b < 44 then 6004244355819838770560583 else (if b < 45 then 4698323518567188012065804 else 6312901940218523447619932)) else (if b < 48 then (if b < 47 then 4712477620722492486405335 else 5583542200029193400495279) else (if b < 49 then 7347812448399633796817604 else 4349796237604941369031669))))))

theorem alpha_row_688 : alphaRow 688 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 688 380000000000000000000000000 alphaValues688
  · intro b
    fin_cases b
    · exact alpha_part_688_0
    · exact alpha_part_688_1
    · exact alpha_part_688_2
    · exact alpha_part_688_3
    · exact alpha_part_688_4
    · exact alpha_part_688_5
    · exact alpha_part_688_6
    · exact alpha_part_688_7
    · exact alpha_part_688_8
    · exact alpha_part_688_9
    · exact alpha_part_688_10
    · exact alpha_part_688_11
    · exact alpha_part_688_12
    · exact alpha_part_688_13
    · exact alpha_part_688_14
    · exact alpha_part_688_15
    · exact alpha_part_688_16
    · exact alpha_part_688_17
    · exact alpha_part_688_18
    · exact alpha_part_688_19
    · exact alpha_part_688_20
    · exact alpha_part_688_21
    · exact alpha_part_688_22
    · exact alpha_part_688_23
    · exact alpha_part_688_24
    · exact alpha_part_688_25
    · exact alpha_part_688_26
    · exact alpha_part_688_27
    · exact alpha_part_688_28
    · exact alpha_part_688_29
    · exact alpha_part_688_30
    · exact alpha_part_688_31
    · exact alpha_part_688_32
    · exact alpha_part_688_33
    · exact alpha_part_688_34
    · exact alpha_part_688_35
    · exact alpha_part_688_36
    · exact alpha_part_688_37
    · exact alpha_part_688_38
    · exact alpha_part_688_39
    · exact alpha_part_688_40
    · exact alpha_part_688_41
    · exact alpha_part_688_42
    · exact alpha_part_688_43
    · exact alpha_part_688_44
    · exact alpha_part_688_45
    · exact alpha_part_688_46
    · exact alpha_part_688_47
    · exact alpha_part_688_48
    · exact alpha_part_688_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
