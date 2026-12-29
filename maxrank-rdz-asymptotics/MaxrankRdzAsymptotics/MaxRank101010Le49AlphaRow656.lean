module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized656 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207158496739256829453276 * (r6 col / rDen col % 65536) + 1219323538799151435994376 * (r495 col / rDen col % 65536) + 1163546709806772472086238 * (r986 col / rDen col % 65536))) + (1169889438072879679729990 * (r16 col / rDen col % 65536) + 1172873932895803174409560 * (r505 col / rDen col % 65536) + 1427278492332639941485200 * (r996 col / rDen col % 65536))) + (1302813815835392120709881 * (r26 col / rDen col % 65536) + 1126085145117568829677093 * (r515 col / rDen col % 65536) + 1144172784664708055440861 * (r1006 col / rDen col % 65536))) + (1214256836183905402433060 * (r36 col / rDen col % 65536) + 1183027537333700161414164 * (r525 col / rDen col % 65536) + 1165637945985789346525044 * (r1016 col / rDen col % 65536))) + (1200022935877824646462376 * (r46 col / rDen col % 65536) + 1328875459789171597578376 * (r535 col / rDen col % 65536) + 1171732602766912739818576 * (r1026 col / rDen col % 65536))) + (1257321728458248243100851 * (r56 col / rDen col % 65536) + 1136105184215963115240518 * (r545 col / rDen col % 65536) + 1131277542610978533559026 * (r1036 col / rDen col % 65536))) + (1203575215028181489975072 * (r66 col / rDen col % 65536) + 1212334448282204581581984 * (r555 col / rDen col % 65536) + 1178002375792875462777749 * (r1046 col / rDen col % 65536))) + (1305157683867467759815654 * (r76 col / rDen col % 65536) + 1220834099617413867331300 * (r565 col / rDen col % 65536) + 1219018644430707952979078 * (r1056 col / rDen col % 65536))) + (1227987009323343840214663 * (r86 col / rDen col % 65536) + 1249211720328835909285366 * (r575 col / rDen col % 65536) + 1282285556751587177329706 * (r1066 col / rDen col % 65536))) + (1202148761960434797037680 * (r96 col / rDen col % 65536) + 1158636068055412282850525 * (r585 col / rDen col % 65536) + 1210296376807301078494512 * (r1076 col / rDen col % 65536))) + (1535567711578556590885476 * (r106 col / rDen col % 65536) + 1277614270153989353591226 * (r595 col / rDen col % 65536) + 1292760994319944023291176 * (r1086 col / rDen col % 65536))) + (1351095554217469731252880 * (r116 col / rDen col % 65536) + 1539687358176124308611240 * (r605 col / rDen col % 65536) + 1367998234386916101038752 * (r1096 col / rDen col % 65536))) + (1212632979779729566781330 * (r126 col / rDen col % 65536) + 1247502417107169201573386 * (r615 col / rDen col % 65536) + 1218008980987768763268116 * (r1106 col / rDen col % 65536))) + (1206047792897197598596822 * (r136 col / rDen col % 65536) + 1226363858294254917176962 * (r625 col / rDen col % 65536) + 1165676508781528960523667 * (r1116 col / rDen col % 65536))) + (1153211855648770580580472 * (r146 col / rDen col % 65536) + 1294954679888641305404347 * (r635 col / rDen col % 65536) + 1182522218498428817649320 * (r1126 col / rDen col % 65536))) + (1234058046663750467427300 * (r156 col / rDen col % 65536) + 1161242099192097487011266 * (r645 col / rDen col % 65536) + 1200238680652355983041666 * (r1136 col / rDen col % 65536))) + (1225240320204920286086122 * (r166 col / rDen col % 65536) + 1151944619932692345672220 * (r655 col / rDen col % 65536) + 1201317175580661472984582 * (r1146 col / rDen col % 65536))) + (1234176123682211905859682 * (r176 col / rDen col % 65536) + 1041775852626028719439220 * (r665 col / rDen col % 65536) + 1189340852555711787087720 * (r1156 col / rDen col % 65536))) + (1231402746129430497816176 * (r186 col / rDen col % 65536) + 1255320383885803185298201 * (r675 col / rDen col % 65536) + 1235391563341252034456176 * (r1166 col / rDen col % 65536))) + (1217889142686405350006624 * (r196 col / rDen col % 65536) + 1203697613866619774588192 * (r685 col / rDen col % 65536) + 1207291946096661026720768 * (r1176 col / rDen col % 65536))) + (1506154927478603766603601 * (r206 col / rDen col % 65536) + 1117878472463604389282119 * (r695 col / rDen col % 65536) + 1095090265873412508245151 * (r1186 col / rDen col % 65536))) + (1209055349820851545491578 * (r216 col / rDen col % 65536) + 1208684597033240259728868 * (r705 col / rDen col % 65536) + 1199443173101183564455272 * (r1196 col / rDen col % 65536))) + (1505783510201513598106549 * (r226 col / rDen col % 65536) + 1212827175948061638489388 * (r715 col / rDen col % 65536) + 1213319386685003443193532 * (r1206 col / rDen col % 65536))) + (1268606326802030439360520 * (r236 col / rDen col % 65536) + 1141854977785752156571942 * (r725 col / rDen col % 65536) + 1181016860540424513920940 * (r1216 col / rDen col % 65536))) + (1209493348889362622874950 * (r246 col / rDen col % 65536) + 1207835007661177894714804 * (r735 col / rDen col % 65536) + 1206591327160048200765454 * (r1226 col / rDen col % 65536))) + (1195190572177725810204028 * (r256 col / rDen col % 65536) + 1233040258321436280756286 * (r745 col / rDen col % 65536) + 1160199624200344111551496 * (r1236 col / rDen col % 65536))) + (1232999283053998856668606 * (r266 col / rDen col % 65536) + 1208142250299342391210537 * (r755 col / rDen col % 65536) + 1202689916416540579059406 * (r1246 col / rDen col % 65536))) + (1260731334307240024145032 * (r276 col / rDen col % 65536) + 1202956355630318893809576 * (r765 col / rDen col % 65536) + 1198144985545610818893076 * (r1256 col / rDen col % 65536))) + (1480986785289962341319683 * (r286 col / rDen col % 65536) + 1262564535153973019869435 * (r775 col / rDen col % 65536) + 1269329298609073417608433 * (r1266 col / rDen col % 65536))) + (1223738179958866119172550 * (r296 col / rDen col % 65536) + 1241137489043817206675535 * (r785 col / rDen col % 65536) + 1283526766120464286033290 * (r1276 col / rDen col % 65536))) + (1206132911775943008207592 * (r306 col / rDen col % 65536) + 1204324563337270009573936 * (r795 col / rDen col % 65536) + 1210008567392223271481016 * (r1286 col / rDen col % 65536))) + (1221485486414768058054544 * (r316 col / rDen col % 65536) + 1183472379002082871677082 * (r805 col / rDen col % 65536) + 1159386869018787237219688 * (r1296 col / rDen col % 65536))) + (923291836938504064527157 * (r326 col / rDen col % 65536) + 1230814170403513639929172 * (r815 col / rDen col % 65536) + 1175131930342918937431172 * (r1306 col / rDen col % 65536))) + (1176747503914516995260174 * (r336 col / rDen col % 65536) + 1412665134843171655957886 * (r825 col / rDen col % 65536) + 1165632995397453364778756 * (r1316 col / rDen col % 65536))) + (1376522920596318067967456 * (r346 col / rDen col % 65536) + 1021834450213262463007768 * (r835 col / rDen col % 65536) + 1119687678986499068134036 * (r1326 col / rDen col % 65536))) + (1188963289767629896560976 * (r356 col / rDen col % 65536) + 1212284792905830371300800 * (r845 col / rDen col % 65536) + 1154998816654553242725376 * (r1336 col / rDen col % 65536))) + (993739042445219641926128 * (r366 col / rDen col % 65536) + 1466376073877983035714193 * (r855 col / rDen col % 65536) + 824699781871870627396720 * (r1346 col / rDen col % 65536))) + (1133125319360498072537832 * (r376 col / rDen col % 65536) + 1283451981121678218222496 * (r865 col / rDen col % 65536) + 1143571567492363552591396 * (r1356 col / rDen col % 65536))) + (1138048869221612089240943 * (r386 col / rDen col % 65536) + 1183024454314072302496777 * (r875 col / rDen col % 65536) + 1274248851338825233929679 * (r1366 col / rDen col % 65536))) + (1244246194061109778694112 * (r396 col / rDen col % 65536) + 1228614518120876812231900 * (r885 col / rDen col % 65536) + 1249625111129819608759840 * (r1376 col / rDen col % 65536))) + (1148239297502172139401160 * (r406 col / rDen col % 65536) + 1202086361404781528521990 * (r895 col / rDen col % 65536) + 1221507831229336973229772 * (r1386 col / rDen col % 65536))) + (1454077240193440840950452 * (r416 col / rDen col % 65536) + 1271710852713006976005229 * (r905 col / rDen col % 65536) + 1250333951135735521868644 * (r1396 col / rDen col % 65536))) + (1210423047093851232495740 * (r426 col / rDen col % 65536) + 1201932954476378216896312 * (r915 col / rDen col % 65536) + 1193705167775143787712712 * (r1406 col / rDen col % 65536))) + (1143025409108358896173192 * (r436 col / rDen col % 65536) + 1322415540688736987699696 * (r925 col / rDen col % 65536) + 1157769836660218541963896 * (r1416 col / rDen col % 65536))) + (1209056191404305642216932 * (r446 col / rDen col % 65536) + 1281965982606614692382512 * (r935 col / rDen col % 65536) + 1209794109443880870798092 * (r1426 col / rDen col % 65536))) + (1108583583123127606404967 * (r456 col / rDen col % 65536) + 1199380077291788544916941 * (r945 col / rDen col % 65536) + 1232133037016599155105691 * (r1436 col / rDen col % 65536))) + (1569677211033420974758207 * (r466 col / rDen col % 65536) + 1275333327673694871518556 * (r955 col / rDen col % 65536) + 1262454026584808784445156 * (r1446 col / rDen col % 65536))) + (1255821715752031928609953 * (r476 col / rDen col % 65536) + 1291495733144254857278167 * (r965 col / rDen col % 65536) + 1355620382412493392392159 * (r1456 col / rDen col % 65536))) + (1194074754659975832227497 * (r486 col / rDen col % 65536) + 1192606020601646791502374 * (r975 col / rDen col % 65536) + 1218777276373539684438774 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 179932031992483029836745855 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r6 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r16 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r26 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r36 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r46 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r56 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r66 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r76 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r86 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r96 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r106 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r116 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r126 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r136 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r146 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r156 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r166 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r176 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r186 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r196 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r206 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r216 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r226 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r236 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r246 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r256 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r266 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r276 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r286 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r296 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r306 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r316 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r326 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r336 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r346 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r356 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r366 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r376 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r386 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r396 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r406 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r416 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r426 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r436 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r446 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r456 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r466 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r476 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r486 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_656 (col : Nat) : specialized656 col = jrNat 656 col := by
  rfl

def alphaSpecial656 (b : Nat) : Nat :=
  sumNat (fun j => (specialized656 (20*b+j) - if 656 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_656 (b : Nat) : alphaPart 656 b = alphaSpecial656 b := by
  unfold alphaPart alphaSpecial656
  simp only [specialized_correct_656]

theorem alpha_part_656_0 : alphaPart 656 0 = 5248422988422282621978544 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_1 : alphaPart 656 1 = 6106123179656079856259668 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_2 : alphaPart 656 2 = 6000784495814435816358166 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_3 : alphaPart 656 3 = 6206630332147987413445339 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_4 : alphaPart 656 4 = 3690656197779334462370474 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_5 : alphaPart 656 5 = 4943156587437891056142640 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_6 : alphaPart 656 6 = 5650810325765100751397907 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_7 : alphaPart 656 7 = 6727897046435907269986305 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_8 : alphaPart 656 8 = 4530260905088971313056362 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_9 : alphaPart 656 9 = 6378127003759108542922782 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_10 : alphaPart 656 10 = 6080711047182570502210909 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_11 : alphaPart 656 11 = 5562326700701838002216947 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_12 : alphaPart 656 12 = 5864693203133644733908734 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_13 : alphaPart 656 13 = 8096676595753199443319851 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_14 : alphaPart 656 14 = 7164336540393605567578857 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_15 : alphaPart 656 15 = 5971820368211796861585517 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_16 : alphaPart 656 16 = 5394465722879072067585170 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_17 : alphaPart 656 17 = 3665282047227459678035537 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_18 : alphaPart 656 18 = 6004639854942467007151917 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_19 : alphaPart 656 19 = 4861013623567627666852436 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_20 : alphaPart 656 20 = 7290275158600167330761427 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_21 : alphaPart 656 21 = 4319683350767073052421798 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_22 : alphaPart 656 22 = 4540003755445906747079847 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_23 : alphaPart 656 23 = 5337449131151141509728437 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_24 : alphaPart 656 24 = 5515599649639828717460028 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_25 : alphaPart 656 25 = 5025373943604282639279533 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_26 : alphaPart 656 26 = 5104314141300858193232027 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_27 : alphaPart 656 27 = 8086433756355368392101681 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_28 : alphaPart 656 28 = 5663773181014128987271021 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_29 : alphaPart 656 29 = 5851081103408484179779420 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_30 : alphaPart 656 30 = 4758970456550072874568965 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_31 : alphaPart 656 31 = 4264348565270221410482956 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_32 : alphaPart 656 32 = 6513139728707340866318554 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_33 : alphaPart 656 33 = 6433608999689167727343396 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_34 : alphaPart 656 34 = 4502698972470101756877772 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_35 : alphaPart 656 35 = 7245187973115375597671950 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_36 : alphaPart 656 36 = 5583112716209301780418889 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_37 : alphaPart 656 37 = 6262285674129897546650350 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_38 : alphaPart 656 38 = 6093046528880549863904239 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_39 : alphaPart 656 39 = 5214884718580969084242147 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_40 : alphaPart 656 40 = 4553399222812432850372976 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_41 : alphaPart 656 41 = 4926072255942791837756438 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_42 : alphaPart 656 42 = 4646179602825777366217510 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_43 : alphaPart 656 43 = 7748084360134755429629584 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_44 : alphaPart 656 44 = 4438845643860583372688625 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_45 : alphaPart 656 45 = 7330178433018777291421480 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_46 : alphaPart 656 46 = 6992773389405618982428372 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_47 : alphaPart 656 47 = 4965434264612936451075859 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_48 : alphaPart 656 48 = 5356258773802689881469322 := by
  rw [alpha_special_eq_656]
  decide +kernel
theorem alpha_part_656_49 : alphaPart 656 49 = 4898869801584417995969304 := by
  rw [alpha_special_eq_656]
  decide +kernel

def alphaValues656 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5248422988422282621978544 else (if b < 2 then 6106123179656079856259668 else 6000784495814435816358166)) else (if b < 4 then 6206630332147987413445339 else (if b < 5 then 3690656197779334462370474 else 4943156587437891056142640))) else (if b < 9 then (if b < 7 then 5650810325765100751397907 else (if b < 8 then 6727897046435907269986305 else 4530260905088971313056362)) else (if b < 10 then 6378127003759108542922782 else (if b < 11 then 6080711047182570502210909 else 5562326700701838002216947)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5864693203133644733908734 else (if b < 14 then 8096676595753199443319851 else 7164336540393605567578857)) else (if b < 16 then 5971820368211796861585517 else (if b < 17 then 5394465722879072067585170 else 3665282047227459678035537))) else (if b < 21 then (if b < 19 then 6004639854942467007151917 else (if b < 20 then 4861013623567627666852436 else 7290275158600167330761427)) else (if b < 23 then (if b < 22 then 4319683350767073052421798 else 4540003755445906747079847) else (if b < 24 then 5337449131151141509728437 else 5515599649639828717460028))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5025373943604282639279533 else (if b < 27 then 5104314141300858193232027 else 8086433756355368392101681)) else (if b < 29 then 5663773181014128987271021 else (if b < 30 then 5851081103408484179779420 else 4758970456550072874568965))) else (if b < 34 then (if b < 32 then 4264348565270221410482956 else (if b < 33 then 6513139728707340866318554 else 6433608999689167727343396)) else (if b < 35 then 4502698972470101756877772 else (if b < 36 then 7245187973115375597671950 else 5583112716209301780418889)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6262285674129897546650350 else (if b < 39 then 6093046528880549863904239 else 5214884718580969084242147)) else (if b < 41 then 4553399222812432850372976 else (if b < 42 then 4926072255942791837756438 else 4646179602825777366217510))) else (if b < 46 then (if b < 44 then 7748084360134755429629584 else (if b < 45 then 4438845643860583372688625 else 7330178433018777291421480)) else (if b < 48 then (if b < 47 then 6992773389405618982428372 else 4965434264612936451075859) else (if b < 49 then 5356258773802689881469322 else 4898869801584417995969304))))))

theorem alpha_row_656 : alphaRow 656 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 656 380000000000000000000000000 alphaValues656
  · intro b
    fin_cases b
    · exact alpha_part_656_0
    · exact alpha_part_656_1
    · exact alpha_part_656_2
    · exact alpha_part_656_3
    · exact alpha_part_656_4
    · exact alpha_part_656_5
    · exact alpha_part_656_6
    · exact alpha_part_656_7
    · exact alpha_part_656_8
    · exact alpha_part_656_9
    · exact alpha_part_656_10
    · exact alpha_part_656_11
    · exact alpha_part_656_12
    · exact alpha_part_656_13
    · exact alpha_part_656_14
    · exact alpha_part_656_15
    · exact alpha_part_656_16
    · exact alpha_part_656_17
    · exact alpha_part_656_18
    · exact alpha_part_656_19
    · exact alpha_part_656_20
    · exact alpha_part_656_21
    · exact alpha_part_656_22
    · exact alpha_part_656_23
    · exact alpha_part_656_24
    · exact alpha_part_656_25
    · exact alpha_part_656_26
    · exact alpha_part_656_27
    · exact alpha_part_656_28
    · exact alpha_part_656_29
    · exact alpha_part_656_30
    · exact alpha_part_656_31
    · exact alpha_part_656_32
    · exact alpha_part_656_33
    · exact alpha_part_656_34
    · exact alpha_part_656_35
    · exact alpha_part_656_36
    · exact alpha_part_656_37
    · exact alpha_part_656_38
    · exact alpha_part_656_39
    · exact alpha_part_656_40
    · exact alpha_part_656_41
    · exact alpha_part_656_42
    · exact alpha_part_656_43
    · exact alpha_part_656_44
    · exact alpha_part_656_45
    · exact alpha_part_656_46
    · exact alpha_part_656_47
    · exact alpha_part_656_48
    · exact alpha_part_656_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
