module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized156 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1207158496739256829453276 * (r1 col / rDen col % 65536) + 1198288252555574650245376 * (r495 col / rDen col % 65536) + 1255351705435804484083648 * (r986 col / rDen col % 65536))) + (1169889438072879679729990 * (r11 col / rDen col % 65536) + 1204994837010798352311556 * (r505 col / rDen col % 65536) + 1232734297785238950928856 * (r996 col / rDen col % 65536))) + (1302813815835392120709881 * (r21 col / rDen col % 65536) + 1191750216353233620544479 * (r515 col / rDen col % 65536) + 1195500380420376940083591 * (r1006 col / rDen col % 65536))) + (1214256836183905402433060 * (r31 col / rDen col % 65536) + 1187420675680860503380910 * (r525 col / rDen col % 65536) + 1172980889256815638898750 * (r1016 col / rDen col % 65536))) + (1200022935877824646462376 * (r41 col / rDen col % 65536) + 1143352474694432858218916 * (r535 col / rDen col % 65536) + 1229258382792793541857256 * (r1026 col / rDen col % 65536))) + (1257321728458248243100851 * (r51 col / rDen col % 65536) + 1243026767641352100701849 * (r545 col / rDen col % 65536) + 1245287488858105451603451 * (r1036 col / rDen col % 65536))) + (1203575215028181489975072 * (r61 col / rDen col % 65536) + 1214513429273906247078112 * (r555 col / rDen col % 65536) + 1158234427196267291793367 * (r1046 col / rDen col % 65536))) + (1305157683867467759815654 * (r71 col / rDen col % 65536) + 1136012483632626554209216 * (r565 col / rDen col % 65536) + 1147128353763124270824096 * (r1056 col / rDen col % 65536))) + (1227987009323343840214663 * (r81 col / rDen col % 65536) + 1154992776820387167511912 * (r575 col / rDen col % 65536) + 1110714937587939260214808 * (r1066 col / rDen col % 65536))) + (1202148761960434797037680 * (r91 col / rDen col % 65536) + 1062809376729080824271383 * (r585 col / rDen col % 65536) + 1212907961811705086529424 * (r1076 col / rDen col % 65536))) + (1535567711578556590885476 * (r101 col / rDen col % 65536) + 1174906554000994454127624 * (r595 col / rDen col % 65536) + 1167404849878511689407776 * (r1086 col / rDen col % 65536))) + (1351095554217469731252880 * (r111 col / rDen col % 65536) + 1190327001503412239302056 * (r605 col / rDen col % 65536) + 1199981131179181690984096 * (r1096 col / rDen col % 65536))) + (1212632979779729566781330 * (r121 col / rDen col % 65536) + 1288303136597753373275243 * (r615 col / rDen col % 65536) + 1227615829267865122969814 * (r1106 col / rDen col % 65536))) + (1206047792897197598596822 * (r131 col / rDen col % 65536) + 1215196316562411240100756 * (r625 col / rDen col % 65536) + 1193373917445178709569406 * (r1116 col / rDen col % 65536))) + (1153211855648770580580472 * (r141 col / rDen col % 65536) + 1206850396797212947366648 * (r635 col / rDen col % 65536) + 1209562799298469907102784 * (r1126 col / rDen col % 65536))) + (1234058046663750467427300 * (r151 col / rDen col % 65536) + 1319059328843226884254552 * (r645 col / rDen col % 65536) + 1228990216658185796097112 * (r1136 col / rDen col % 65536))) + (1225240320204920286086122 * (r161 col / rDen col % 65536) + 1049021160751812288448018 * (r655 col / rDen col % 65536) + 1187573906431834331951309 * (r1146 col / rDen col % 65536))) + (1234176123682211905859682 * (r171 col / rDen col % 65536) + 961779168112233964187370 * (r665 col / rDen col % 65536) + 1179967638433975661529620 * (r1156 col / rDen col % 65536))) + (1231402746129430497816176 * (r181 col / rDen col % 65536) + 1274778515375654634196380 * (r675 col / rDen col % 65536) + 1246491439576738173466176 * (r1166 col / rDen col % 65536))) + (1217889142686405350006624 * (r191 col / rDen col % 65536) + 1133632549432075484193274 * (r685 col / rDen col % 65536) + 1185395819809373983087552 * (r1176 col / rDen col % 65536))) + (1506154927478603766603601 * (r201 col / rDen col % 65536) + 1219202385373985550155122 * (r695 col / rDen col % 65536) + 1221774503188395360978626 * (r1186 col / rDen col % 65536))) + (1209055349820851545491578 * (r211 col / rDen col % 65536) + 1209275831733849372912227 * (r705 col / rDen col % 65536) + 1222685067123202778574014 * (r1196 col / rDen col % 65536))) + (1505783510201513598106549 * (r221 col / rDen col % 65536) + 1494035654412788232260161 * (r715 col / rDen col % 65536) + 1530006252815393074175981 * (r1206 col / rDen col % 65536))) + (1268606326802030439360520 * (r231 col / rDen col % 65536) + 1234531860162282593793310 * (r725 col / rDen col % 65536) + 1219580791554897867658012 * (r1216 col / rDen col % 65536))) + (1209493348889362622874950 * (r241 col / rDen col % 65536) + 1200096839071919306421540 * (r735 col / rDen col % 65536) + 1190030547708792842439990 * (r1226 col / rDen col % 65536))) + (1195190572177725810204028 * (r251 col / rDen col % 65536) + 1186224716763277032739399 * (r745 col / rDen col % 65536) + 1254796195745031239454052 * (r1236 col / rDen col % 65536))) + (1232999283053998856668606 * (r261 col / rDen col % 65536) + 1216841665205725286118400 * (r755 col / rDen col % 65536) + 1271922731150177598314496 * (r1246 col / rDen col % 65536))) + (1260731334307240024145032 * (r271 col / rDen col % 65536) + 1201077065596070562728940 * (r765 col / rDen col % 65536) + 1194750993374782438955350 * (r1256 col / rDen col % 65536))) + (1480986785289962341319683 * (r281 col / rDen col % 65536) + 1223352066543271784858623 * (r775 col / rDen col % 65536) + 1225171464100350753103357 * (r1266 col / rDen col % 65536))) + (1223738179958866119172550 * (r291 col / rDen col % 65536) + 1209539162357664951186906 * (r785 col / rDen col % 65536) + 1210346297037059605821756 * (r1276 col / rDen col % 65536))) + (1206132911775943008207592 * (r301 col / rDen col % 65536) + 1152041739681497936853712 * (r795 col / rDen col % 65536) + 1222311535909360810733000 * (r1286 col / rDen col % 65536))) + (1221485486414768058054544 * (r311 col / rDen col % 65536) + 1227712572394635650360440 * (r805 col / rDen col % 65536) + 1245489678779754997249504 * (r1296 col / rDen col % 65536))) + (923291836938504064527157 * (r321 col / rDen col % 65536) + 973776283341546735085681 * (r815 col / rDen col % 65536) + 1571978178732616221583181 * (r1306 col / rDen col % 65536))) + (1176747503914516995260174 * (r331 col / rDen col % 65536) + 1360924669630902366436322 * (r825 col / rDen col % 65536) + 1176627392148208061863484 * (r1316 col / rDen col % 65536))) + (1376522920596318067967456 * (r341 col / rDen col % 65536) + 1037552548337130681483640 * (r835 col / rDen col % 65536) + 1127184838557635616861796 * (r1326 col / rDen col % 65536))) + (1188963289767629896560976 * (r351 col / rDen col % 65536) + 1212089156774837377814884 * (r845 col / rDen col % 65536) + 1158139678251396774112576 * (r1336 col / rDen col % 65536))) + (993739042445219641926128 * (r361 col / rDen col % 65536) + 1185132046366578014790947 * (r855 col / rDen col % 65536) + 1244436319474910984160848 * (r1346 col / rDen col % 65536))) + (1133125319360498072537832 * (r371 col / rDen col % 65536) + 1269619757519186602921168 * (r865 col / rDen col % 65536) + 1155701464034040210790258 * (r1356 col / rDen col % 65536))) + (1138048869221612089240943 * (r381 col / rDen col % 65536) + 1297344828710635273082166 * (r875 col / rDen col % 65536) + 985933800885940450717146 * (r1366 col / rDen col % 65536))) + (1244246194061109778694112 * (r391 col / rDen col % 65536) + 1151939393877384043407732 * (r885 col / rDen col % 65536) + 1091126913163147596106592 * (r1376 col / rDen col % 65536))) + (1148239297502172139401160 * (r401 col / rDen col % 65536) + 1163475687432353636939698 * (r895 col / rDen col % 65536) + 1292536841637400474866084 * (r1386 col / rDen col % 65536))) + (1454077240193440840950452 * (r411 col / rDen col % 65536) + 1296187854688576153589870 * (r905 col / rDen col % 65536) + 1266477080589193367662040 * (r1396 col / rDen col % 65536))) + (1210423047093851232495740 * (r421 col / rDen col % 65536) + 1210134714365059236519594 * (r915 col / rDen col % 65536) + 1211557096743974724030294 * (r1406 col / rDen col % 65536))) + (1143025409108358896173192 * (r431 col / rDen col % 65536) + 1162055639749084881157964 * (r925 col / rDen col % 65536) + 1230052756041816913314694 * (r1416 col / rDen col % 65536))) + (1209056191404305642216932 * (r441 col / rDen col % 65536) + 1184899661170060253431540 * (r935 col / rDen col % 65536) + 1208640200468137154495085 * (r1426 col / rDen col % 65536))) + (1108583583123127606404967 * (r451 col / rDen col % 65536) + 1134266690688836105799881 * (r945 col / rDen col % 65536) + 1390434033164121635733631 * (r1436 col / rDen col % 65536))) + (1569677211033420974758207 * (r461 col / rDen col % 65536) + 1250553300846922163993346 * (r955 col / rDen col % 65536) + 1242479923603406316385246 * (r1446 col / rDen col % 65536))) + (1255821715752031928609953 * (r471 col / rDen col % 65536) + 1239655066698827406145927 * (r965 col / rDen col % 65536) + 1263519717966074363809039 * (r1456 col / rDen col % 65536))) + (1194074754659975832227497 * (r481 col / rDen col % 65536) + 1174926476294911302256339 * (r975 col / rDen col % 65536) + 1229449544219270853479739 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 179350754602397155227971370 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_156 (col : Nat) : specialized156 col = jrNat 156 col := by
  rfl

def alphaSpecial156 (b : Nat) : Nat :=
  sumNat (fun j => (specialized156 (20*b+j) - if 156 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_156 (b : Nat) : alphaPart 156 b = alphaSpecial156 b := by
  unfold alphaPart alphaSpecial156
  simp only [specialized_correct_156]

theorem alpha_part_156_0 : alphaPart 156 0 = 4770247031144349427459208 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_1 : alphaPart 156 1 = 6835166797999206725173350 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_2 : alphaPart 156 2 = 5508180594382709271852332 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_3 : alphaPart 156 3 = 6298351031719342187204717 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_4 : alphaPart 156 4 = 4809587951287945820394437 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_5 : alphaPart 156 5 = 4055045787005448403487884 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_6 : alphaPart 156 6 = 4920896915911032999105586 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_7 : alphaPart 156 7 = 5263713262796191230018154 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_8 : alphaPart 156 8 = 5583413632573375157853711 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_9 : alphaPart 156 9 = 6614388200731684947033514 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_10 : alphaPart 156 10 = 5854688127201838412603148 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_11 : alphaPart 156 11 = 5647299824870703116744294 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_12 : alphaPart 156 12 = 5208190365950819431713282 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_13 : alphaPart 156 13 = 6012283958276948960048893 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_14 : alphaPart 156 14 = 4946024561839550382602200 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_15 : alphaPart 156 15 = 6802558234481794162774711 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_16 : alphaPart 156 16 = 6296062491474044718560382 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_17 : alphaPart 156 17 = 7548409111896926150072058 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_18 : alphaPart 156 18 = 5379738380117970396414092 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_19 : alphaPart 156 19 = 5278031604115222124268058 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_20 : alphaPart 156 20 = 4215146773668517619697832 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_21 : alphaPart 156 21 = 6799501907194145162465657 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_22 : alphaPart 156 22 = 5503298700181045535671171 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_23 : alphaPart 156 23 = 6524186368414807899283491 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_24 : alphaPart 156 24 = 6389857577061157122065971 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_25 : alphaPart 156 25 = 6314608914632995796967294 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_26 : alphaPart 156 26 = 5062899081050272003199028 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_27 : alphaPart 156 27 = 6035925778240824743670285 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_28 : alphaPart 156 28 = 5863016678935308790500141 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_29 : alphaPart 156 29 = 3635591631132118756164179 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_30 : alphaPart 156 30 = 8329989102240487462798088 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_31 : alphaPart 156 31 = 3757885044690799409819258 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_32 : alphaPart 156 32 = 7951450570632988449419147 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_33 : alphaPart 156 33 = 5297809483780940740915229 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_34 : alphaPart 156 34 = 5472081241273208110769458 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_35 : alphaPart 156 35 = 5878565072180353172044918 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_36 : alphaPart 156 36 = 7289679316230646374762945 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_37 : alphaPart 156 37 = 5933647641994337404956575 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_38 : alphaPart 156 38 = 5308068857513680326172795 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_39 : alphaPart 156 39 = 6119875006350822064567297 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_40 : alphaPart 156 40 = 5105936934063036856055346 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_41 : alphaPart 156 41 = 8154685809845934081818515 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_42 : alphaPart 156 42 = 7625485971005873650056885 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_43 : alphaPart 156 43 = 6832523752030741163037024 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_44 : alphaPart 156 44 = 6975535604591179015487355 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_45 : alphaPart 156 45 = 5156572518017590917996906 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_46 : alphaPart 156 46 = 5538080338941324597082828 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_47 : alphaPart 156 47 = 5293303043612467639793203 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_48 : alphaPart 156 48 = 6176758007333335626374420 := by
  rw [alpha_special_eq_156]
  decide +kernel
theorem alpha_part_156_49 : alphaPart 156 49 = 6025117141803147351315565 := by
  rw [alpha_special_eq_156]
  decide +kernel

def alphaValues156 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4770247031144349427459208 else (if b < 2 then 6835166797999206725173350 else 5508180594382709271852332)) else (if b < 4 then 6298351031719342187204717 else (if b < 5 then 4809587951287945820394437 else 4055045787005448403487884))) else (if b < 9 then (if b < 7 then 4920896915911032999105586 else (if b < 8 then 5263713262796191230018154 else 5583413632573375157853711)) else (if b < 10 then 6614388200731684947033514 else (if b < 11 then 5854688127201838412603148 else 5647299824870703116744294)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5208190365950819431713282 else (if b < 14 then 6012283958276948960048893 else 4946024561839550382602200)) else (if b < 16 then 6802558234481794162774711 else (if b < 17 then 6296062491474044718560382 else 7548409111896926150072058))) else (if b < 21 then (if b < 19 then 5379738380117970396414092 else (if b < 20 then 5278031604115222124268058 else 4215146773668517619697832)) else (if b < 23 then (if b < 22 then 6799501907194145162465657 else 5503298700181045535671171) else (if b < 24 then 6524186368414807899283491 else 6389857577061157122065971))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6314608914632995796967294 else (if b < 27 then 5062899081050272003199028 else 6035925778240824743670285)) else (if b < 29 then 5863016678935308790500141 else (if b < 30 then 3635591631132118756164179 else 8329989102240487462798088))) else (if b < 34 then (if b < 32 then 3757885044690799409819258 else (if b < 33 then 7951450570632988449419147 else 5297809483780940740915229)) else (if b < 35 then 5472081241273208110769458 else (if b < 36 then 5878565072180353172044918 else 7289679316230646374762945)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5933647641994337404956575 else (if b < 39 then 5308068857513680326172795 else 6119875006350822064567297)) else (if b < 41 then 5105936934063036856055346 else (if b < 42 then 8154685809845934081818515 else 7625485971005873650056885))) else (if b < 46 then (if b < 44 then 6832523752030741163037024 else (if b < 45 then 6975535604591179015487355 else 5156572518017590917996906)) else (if b < 48 then (if b < 47 then 5538080338941324597082828 else 5293303043612467639793203) else (if b < 49 then 6176758007333335626374420 else 6025117141803147351315565))))))

theorem alpha_row_156 : alphaRow 156 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 156 380000000000000000000000000 alphaValues156
  · intro b
    fin_cases b
    · exact alpha_part_156_0
    · exact alpha_part_156_1
    · exact alpha_part_156_2
    · exact alpha_part_156_3
    · exact alpha_part_156_4
    · exact alpha_part_156_5
    · exact alpha_part_156_6
    · exact alpha_part_156_7
    · exact alpha_part_156_8
    · exact alpha_part_156_9
    · exact alpha_part_156_10
    · exact alpha_part_156_11
    · exact alpha_part_156_12
    · exact alpha_part_156_13
    · exact alpha_part_156_14
    · exact alpha_part_156_15
    · exact alpha_part_156_16
    · exact alpha_part_156_17
    · exact alpha_part_156_18
    · exact alpha_part_156_19
    · exact alpha_part_156_20
    · exact alpha_part_156_21
    · exact alpha_part_156_22
    · exact alpha_part_156_23
    · exact alpha_part_156_24
    · exact alpha_part_156_25
    · exact alpha_part_156_26
    · exact alpha_part_156_27
    · exact alpha_part_156_28
    · exact alpha_part_156_29
    · exact alpha_part_156_30
    · exact alpha_part_156_31
    · exact alpha_part_156_32
    · exact alpha_part_156_33
    · exact alpha_part_156_34
    · exact alpha_part_156_35
    · exact alpha_part_156_36
    · exact alpha_part_156_37
    · exact alpha_part_156_38
    · exact alpha_part_156_39
    · exact alpha_part_156_40
    · exact alpha_part_156_41
    · exact alpha_part_156_42
    · exact alpha_part_156_43
    · exact alpha_part_156_44
    · exact alpha_part_156_45
    · exact alpha_part_156_46
    · exact alpha_part_156_47
    · exact alpha_part_156_48
    · exact alpha_part_156_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
