module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized686 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1204671370322570004775876 * (r6 col / rDen col % 65536) + 1219323538799151435994376 * (r498 col / rDen col % 65536) + 1099685383536622700951410 * (r986 col / rDen col % 65536))) + (1220293671246894799503895 * (r16 col / rDen col % 65536) + 1172873932895803174409560 * (r508 col / rDen col % 65536) + 1145338963227535987952680 * (r996 col / rDen col % 65536))) + (1322034453637728628321002 * (r26 col / rDen col % 65536) + 1126085145117568829677093 * (r518 col / rDen col % 65536) + 1130916621135048723725458 * (r1006 col / rDen col % 65536))) + (1173498218813872773242196 * (r36 col / rDen col % 65536) + 1183027537333700161414164 * (r528 col / rDen col % 65536) + 1496598064956071999343716 * (r1016 col / rDen col % 65536))) + (1218894187839668950927976 * (r46 col / rDen col % 65536) + 1328875459789171597578376 * (r538 col / rDen col % 65536) + 1250570267859986609549776 * (r1026 col / rDen col % 65536))) + (1186810612753103330195845 * (r56 col / rDen col % 65536) + 1136105184215963115240518 * (r548 col / rDen col % 65536) + 1244408316986991373670494 * (r1036 col / rDen col % 65536))) + (1212063328896624725386656 * (r66 col / rDen col % 65536) + 1212334448282204581581984 * (r558 col / rDen col % 65536) + 1227058834389775252482041 * (r1046 col / rDen col % 65536))) + (1157619306263017104043360 * (r76 col / rDen col % 65536) + 1220834099617413867331300 * (r568 col / rDen col % 65536) + 1203544778156042312353632 * (r1056 col / rDen col % 65536))) + (1231231194725495890360222 * (r86 col / rDen col % 65536) + 1249211720328835909285366 * (r578 col / rDen col % 65536) + 1294771272069588653012916 * (r1066 col / rDen col % 65536))) + (1123963895473335243838284 * (r96 col / rDen col % 65536) + 1158636068055412282850525 * (r588 col / rDen col % 65536) + 1226108081029068546674748 * (r1076 col / rDen col % 65536))) + (1039614819394805337530939 * (r106 col / rDen col % 65536) + 1277614270153989353591226 * (r598 col / rDen col % 65536) + 1165470838388497697438526 * (r1086 col / rDen col % 65536))) + (932160565041827334341860 * (r116 col / rDen col % 65536) + 1539687358176124308611240 * (r608 col / rDen col % 65536) + 899255709496250436440872 * (r1096 col / rDen col % 65536))) + (1190570925134147235960095 * (r126 col / rDen col % 65536) + 1247502417107169201573386 * (r618 col / rDen col % 65536) + 1163953263499387336069766 * (r1106 col / rDen col % 65536))) + (1205738581715382849691198 * (r136 col / rDen col % 65536) + 1226363858294254917176962 * (r628 col / rDen col % 65536) + 1161029863066123338557863 * (r1116 col / rDen col % 65536))) + (1135512519939963071691430 * (r146 col / rDen col % 65536) + 1294954679888641305404347 * (r638 col / rDen col % 65536) + 1174134263902998283540482 * (r1126 col / rDen col % 65536))) + (1157285368806224374309962 * (r156 col / rDen col % 65536) + 1161242099192097487011266 * (r648 col / rDen col % 65536) + 1226775720913476875411661 * (r1136 col / rDen col % 65536))) + (1432180144570794058584178 * (r166 col / rDen col % 65536) + 1151944619932692345672220 * (r658 col / rDen col % 65536) + 1104806010477100432027198 * (r1146 col / rDen col % 65536))) + (1058860524789184433622993 * (r176 col / rDen col % 65536) + 1041775852626028719439220 * (r668 col / rDen col % 65536) + 1325321402336196795564084 * (r1156 col / rDen col % 65536))) + (1312831616965325651719027 * (r186 col / rDen col % 65536) + 1255320383885803185298201 * (r678 col / rDen col % 65536) + 1331271025601002379353651 * (r1166 col / rDen col % 65536))) + (1229573128479540929883605 * (r196 col / rDen col % 65536) + 1203697613866619774588192 * (r688 col / rDen col % 65536) + 1205162138343570924197792 * (r1176 col / rDen col % 65536))) + (1322064566247400461577147 * (r206 col / rDen col % 65536) + 1117878472463604389282119 * (r698 col / rDen col % 65536) + 1165594895651344802821013 * (r1186 col / rDen col % 65536))) + (1209253705088818362205963 * (r216 col / rDen col % 65536) + 1208684597033240259728868 * (r708 col / rDen col % 65536) + 1184921981905208661382252 * (r1196 col / rDen col % 65536))) + (1040100100531279549863547 * (r226 col / rDen col % 65536) + 1212827175948061638489388 * (r718 col / rDen col % 65536) + 1206427157314419145920388 * (r1206 col / rDen col % 65536))) + (1292573542725656877160606 * (r236 col / rDen col % 65536) + 1141854977785752156571942 * (r728 col / rDen col % 65536) + 1169808845061690054837381 * (r1216 col / rDen col % 65536))) + (1202380622977450297938240 * (r246 col / rDen col % 65536) + 1207835007661177894714804 * (r738 col / rDen col % 65536) + 1235849033699786780651584 * (r1226 col / rDen col % 65536))) + (1213767032119561333976261 * (r256 col / rDen col % 65536) + 1233040258321436280756286 * (r748 col / rDen col % 65536) + 1226100163771226878233526 * (r1236 col / rDen col % 65536))) + (1214056758130521303795910 * (r266 col / rDen col % 65536) + 1208142250299342391210537 * (r758 col / rDen col % 65536) + 1207596719795609305580950 * (r1246 col / rDen col % 65536))) + (1190231791647004022239360 * (r276 col / rDen col % 65536) + 1202956355630318893809576 * (r768 col / rDen col % 65536) + 1212816085251335627027776 * (r1256 col / rDen col % 65536))) + (1078893844248056114161588 * (r286 col / rDen col % 65536) + 1262564535153973019869435 * (r778 col / rDen col % 65536) + 1180055879845195293406588 * (r1266 col / rDen col % 65536))) + (1246683078122079261025343 * (r296 col / rDen col % 65536) + 1241137489043817206675535 * (r788 col / rDen col % 65536) + 1399086412299452536005513 * (r1276 col / rDen col % 65536))) + (1237763371986427893528856 * (r306 col / rDen col % 65536) + 1204324563337270009573936 * (r798 col / rDen col % 65536) + 1197746146834410739074376 * (r1286 col / rDen col % 65536))) + (1197931139596936136151862 * (r316 col / rDen col % 65536) + 1183472379002082871677082 * (r808 col / rDen col % 65536) + 1252292010683293763344375 * (r1296 col / rDen col % 65536))) + (1339222565487660492566935 * (r326 col / rDen col % 65536) + 1230814170403513639929172 * (r818 col / rDen col % 65536) + 1224341470656018498711020 * (r1306 col / rDen col % 65536))) + (1432402055301858248652679 * (r336 col / rDen col % 65536) + 1412665134843171655957886 * (r828 col / rDen col % 65536) + 1509591568514893439122306 * (r1316 col / rDen col % 65536))) + (1624314962854424599388320 * (r346 col / rDen col % 65536) + 1021834450213262463007768 * (r838 col / rDen col % 65536) + 987749232652773953933404 * (r1326 col / rDen col % 65536))) + (1214470193818048607935732 * (r356 col / rDen col % 65536) + 1212284792905830371300800 * (r848 col / rDen col % 65536) + 1223903454532205121606400 * (r1336 col / rDen col % 65536))) + (1260832897471285545364515 * (r366 col / rDen col % 65536) + 1466376073877983035714193 * (r858 col / rDen col % 65536) + 1301608330677874739356459 * (r1346 col / rDen col % 65536))) + (1045308642995467572293640 * (r376 col / rDen col % 65536) + 1283451981121678218222496 * (r868 col / rDen col % 65536) + 1067857117212243880970356 * (r1356 col / rDen col % 65536))) + (1151346574615391483396095 * (r386 col / rDen col % 65536) + 1183024454314072302496777 * (r878 col / rDen col % 65536) + 1261993154296554565079647 * (r1366 col / rDen col % 65536))) + (1245217838197148868764890 * (r396 col / rDen col % 65536) + 1228614518120876812231900 * (r888 col / rDen col % 65536) + 1250744726325338031345862 * (r1376 col / rDen col % 65536))) + (1220360968086970873089136 * (r406 col / rDen col % 65536) + 1202086361404781528521990 * (r898 col / rDen col % 65536) + 1206554993838383580173416 * (r1386 col / rDen col % 65536))) + (1632526737934316016761672 * (r416 col / rDen col % 65536) + 1271710852713006976005229 * (r908 col / rDen col % 65536) + 1280475568324341688568104 * (r1396 col / rDen col % 65536))) + (1215522172432968622323138 * (r426 col / rDen col % 65536) + 1201932954476378216896312 * (r918 col / rDen col % 65536) + 1141868013735645422756764 * (r1406 col / rDen col % 65536))) + (1105446211636487688752560 * (r436 col / rDen col % 65536) + 1322415540688736987699696 * (r928 col / rDen col % 65536) + 1128598534531098080101456 * (r1416 col / rDen col % 65536))) + (1208528702612266553663476 * (r446 col / rDen col % 65536) + 1281965982606614692382512 * (r938 col / rDen col % 65536) + 1206280978617738071116476 * (r1426 col / rDen col % 65536))) + (1181034482236326080508637 * (r456 col / rDen col % 65536) + 1199380077291788544916941 * (r948 col / rDen col % 65536) + 1215376546176068657841241 * (r1436 col / rDen col % 65536))) + (1073119725744335267156876 * (r466 col / rDen col % 65536) + 1275333327673694871518556 * (r958 col / rDen col % 65536) + 1188774943212154787812176 * (r1446 col / rDen col % 65536))) + (1212774939469245837273853 * (r476 col / rDen col % 65536) + 1291495733144254857278167 * (r968 col / rDen col % 65536) + 1220966211221075654160259 * (r1456 col / rDen col % 65536))) + (1216379121784977163049389 * (r486 col / rDen col % 65536) + 1192606020601646791502374 * (r978 col / rDen col % 65536) + 1203981670204032849715470 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 179015180222762643663143928 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_686 (col : Nat) : specialized686 col = jrNat 686 col := by
  rfl

def alphaSpecial686 (b : Nat) : Nat :=
  sumNat (fun j => (specialized686 (20*b+j) - if 686 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_686 (b : Nat) : alphaPart 686 b = alphaSpecial686 b := by
  unfold alphaPart alphaSpecial686
  simp only [specialized_correct_686]

theorem alpha_part_686_0 : alphaPart 686 0 = 5544057421130668067684031 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_1 : alphaPart 686 1 = 6905177236138167538767637 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_2 : alphaPart 686 2 = 5170091335440758434926434 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_3 : alphaPart 686 3 = 5305955098927535866261012 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_4 : alphaPart 686 4 = 6233608064336235149563915 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_5 : alphaPart 686 5 = 6518031369375102998228008 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_6 : alphaPart 686 6 = 5913373606714535531579348 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_7 : alphaPart 686 7 = 4800018885880975795169687 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_8 : alphaPart 686 8 = 5789714894479057451074921 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_9 : alphaPart 686 9 = 6229098115814253046554316 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_10 : alphaPart 686 10 = 6185553240548135798950946 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_11 : alphaPart 686 11 = 6988104304495947709807061 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_12 : alphaPart 686 12 = 6232303435107043625474651 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_13 : alphaPart 686 13 = 6436919913597975735419141 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_14 : alphaPart 686 14 = 4345475317164615800402450 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_15 : alphaPart 686 15 = 5917766957101010487846540 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_16 : alphaPart 686 16 = 8479832900975399674747613 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_17 : alphaPart 686 17 = 4789342113226519393006189 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_18 : alphaPart 686 18 = 5976338142332586229836125 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_19 : alphaPart 686 19 = 6644267459781933854372406 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_20 : alphaPart 686 20 = 6543246891905431286130583 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_21 : alphaPart 686 21 = 7534541249555539401205878 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_22 : alphaPart 686 22 = 6629952694390271299212278 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_23 : alphaPart 686 23 = 5138337639108690449141122 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_24 : alphaPart 686 24 = 8341009524843005136094990 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_25 : alphaPart 686 25 = 6330364004592686299960828 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_26 : alphaPart 686 26 = 5033985216157910737436614 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_27 : alphaPart 686 27 = 6169929797495402766454391 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_28 : alphaPart 686 28 = 6578110134406216366869774 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_29 : alphaPart 686 29 = 5504201202154506859148740 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_30 : alphaPart 686 30 = 5306420262701170788786267 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_31 : alphaPart 686 31 = 6375110031046011195043107 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_32 : alphaPart 686 32 = 7483704499706347516681400 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_33 : alphaPart 686 33 = 5514526222656576821201727 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_34 : alphaPart 686 34 = 8256491458790852067710923 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_35 : alphaPart 686 35 = 5655022900106593285161995 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_36 : alphaPart 686 36 = 5717716890716636014320168 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_37 : alphaPart 686 37 = 4546277073811494362345544 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_38 : alphaPart 686 38 = 6136068200795003406569862 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_39 : alphaPart 686 39 = 4837687731184895495357883 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_40 : alphaPart 686 40 = 5193584729250341310239623 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_41 : alphaPart 686 41 = 5458497252759081910619441 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_42 : alphaPart 686 42 = 6322140037331472549648906 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_43 : alphaPart 686 43 = 6115766691126835454051568 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_44 : alphaPart 686 44 = 6504238558960570740268329 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_45 : alphaPart 686 45 = 5710319993832944237016351 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_46 : alphaPart 686 46 = 4744726336145477634381571 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_47 : alphaPart 686 47 = 5223078432487154168176507 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_48 : alphaPart 686 48 = 7103683449368991107721949 := by
  rw [alpha_special_eq_686]
  decide +kernel
theorem alpha_part_686_49 : alphaPart 686 49 = 5892835432562642044372147 := by
  rw [alpha_special_eq_686]
  decide +kernel

def alphaValues686 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5544057421130668067684031 else (if b < 2 then 6905177236138167538767637 else 5170091335440758434926434)) else (if b < 4 then 5305955098927535866261012 else (if b < 5 then 6233608064336235149563915 else 6518031369375102998228008))) else (if b < 9 then (if b < 7 then 5913373606714535531579348 else (if b < 8 then 4800018885880975795169687 else 5789714894479057451074921)) else (if b < 10 then 6229098115814253046554316 else (if b < 11 then 6185553240548135798950946 else 6988104304495947709807061)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6232303435107043625474651 else (if b < 14 then 6436919913597975735419141 else 4345475317164615800402450)) else (if b < 16 then 5917766957101010487846540 else (if b < 17 then 8479832900975399674747613 else 4789342113226519393006189))) else (if b < 21 then (if b < 19 then 5976338142332586229836125 else (if b < 20 then 6644267459781933854372406 else 6543246891905431286130583)) else (if b < 23 then (if b < 22 then 7534541249555539401205878 else 6629952694390271299212278) else (if b < 24 then 5138337639108690449141122 else 8341009524843005136094990))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6330364004592686299960828 else (if b < 27 then 5033985216157910737436614 else 6169929797495402766454391)) else (if b < 29 then 6578110134406216366869774 else (if b < 30 then 5504201202154506859148740 else 5306420262701170788786267))) else (if b < 34 then (if b < 32 then 6375110031046011195043107 else (if b < 33 then 7483704499706347516681400 else 5514526222656576821201727)) else (if b < 35 then 8256491458790852067710923 else (if b < 36 then 5655022900106593285161995 else 5717716890716636014320168)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4546277073811494362345544 else (if b < 39 then 6136068200795003406569862 else 4837687731184895495357883)) else (if b < 41 then 5193584729250341310239623 else (if b < 42 then 5458497252759081910619441 else 6322140037331472549648906))) else (if b < 46 then (if b < 44 then 6115766691126835454051568 else (if b < 45 then 6504238558960570740268329 else 5710319993832944237016351)) else (if b < 48 then (if b < 47 then 4744726336145477634381571 else 5223078432487154168176507) else (if b < 49 then 7103683449368991107721949 else 5892835432562642044372147))))))

theorem alpha_row_686 : alphaRow 686 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 686 380000000000000000000000000 alphaValues686
  · intro b
    fin_cases b
    · exact alpha_part_686_0
    · exact alpha_part_686_1
    · exact alpha_part_686_2
    · exact alpha_part_686_3
    · exact alpha_part_686_4
    · exact alpha_part_686_5
    · exact alpha_part_686_6
    · exact alpha_part_686_7
    · exact alpha_part_686_8
    · exact alpha_part_686_9
    · exact alpha_part_686_10
    · exact alpha_part_686_11
    · exact alpha_part_686_12
    · exact alpha_part_686_13
    · exact alpha_part_686_14
    · exact alpha_part_686_15
    · exact alpha_part_686_16
    · exact alpha_part_686_17
    · exact alpha_part_686_18
    · exact alpha_part_686_19
    · exact alpha_part_686_20
    · exact alpha_part_686_21
    · exact alpha_part_686_22
    · exact alpha_part_686_23
    · exact alpha_part_686_24
    · exact alpha_part_686_25
    · exact alpha_part_686_26
    · exact alpha_part_686_27
    · exact alpha_part_686_28
    · exact alpha_part_686_29
    · exact alpha_part_686_30
    · exact alpha_part_686_31
    · exact alpha_part_686_32
    · exact alpha_part_686_33
    · exact alpha_part_686_34
    · exact alpha_part_686_35
    · exact alpha_part_686_36
    · exact alpha_part_686_37
    · exact alpha_part_686_38
    · exact alpha_part_686_39
    · exact alpha_part_686_40
    · exact alpha_part_686_41
    · exact alpha_part_686_42
    · exact alpha_part_686_43
    · exact alpha_part_686_44
    · exact alpha_part_686_45
    · exact alpha_part_686_46
    · exact alpha_part_686_47
    · exact alpha_part_686_48
    · exact alpha_part_686_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
