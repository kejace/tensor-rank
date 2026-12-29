module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized38 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1199130428546223082366856 * (r0 col / rDen col % 65536) + 1282064526254560773850896 * (r493 col / rDen col % 65536) + 1199211585677916831791442 * (r988 col / rDen col % 65536))) + (989118411885569738583654 * (r10 col / rDen col % 65536) + 1090793913461962923839616 * (r503 col / rDen col % 65536) + 1317004630325576502347456 * (r998 col / rDen col % 65536))) + (1056167199058172591190648 * (r20 col / rDen col % 65536) + 1261940895250334199166784 * (r513 col / rDen col % 65536) + 1159234495764984688605720 * (r1008 col / rDen col % 65536))) + (1236278317827590937998008 * (r30 col / rDen col % 65536) + 1130250420096808856780332 * (r523 col / rDen col % 65536) + 1101838172697372361160488 * (r1018 col / rDen col % 65536))) + (1075073915966605047038308 * (r40 col / rDen col % 65536) + 1285522143943220070662816 * (r533 col / rDen col % 65536) + 1092999948197972474874496 * (r1028 col / rDen col % 65536))) + (1205322199758578350136344 * (r50 col / rDen col % 65536) + 1360476984391573866033508 * (r543 col / rDen col % 65536) + 1206579049242780261375382 * (r1038 col / rDen col % 65536))) + (1163256268163485061412407 * (r60 col / rDen col % 65536) + 1235671648858035611711453 * (r553 col / rDen col % 65536) + 1047916367321141656468619 * (r1048 col / rDen col % 65536))) + (1138236993308048596093675 * (r70 col / rDen col % 65536) + 1132348001282990904185248 * (r563 col / rDen col % 65536) + 1284889749725451633788128 * (r1058 col / rDen col % 65536))) + (1232181855532151820305986 * (r80 col / rDen col % 65536) + 1302731885166516460525234 * (r573 col / rDen col % 65536) + 1235118997730213120572996 * (r1068 col / rDen col % 65536))) + (1441721712415821542620641 * (r90 col / rDen col % 65536) + 1434747434952969169771544 * (r583 col / rDen col % 65536) + 1440695087187924344038296 * (r1078 col / rDen col % 65536))) + (1187896522015837084946436 * (r100 col / rDen col % 65536) + 1238289447879712313765236 * (r593 col / rDen col % 65536) + 1202289314363435078422900 * (r1088 col / rDen col % 65536))) + (1166580068599066624248816 * (r110 col / rDen col % 65536) + 1175747918968598472189436 * (r603 col / rDen col % 65536) + 1251918272535379069465732 * (r1098 col / rDen col % 65536))) + (1157201070167220355282314 * (r120 col / rDen col % 65536) + 1302211946451037861698823 * (r613 col / rDen col % 65536) + 1092390007458444459359542 * (r1108 col / rDen col % 65536))) + (1280827060722336928034176 * (r130 col / rDen col % 65536) + 1126915303720769213289176 * (r623 col / rDen col % 65536) + 1130834220286831161655552 * (r1118 col / rDen col % 65536))) + (1220318532121745914848762 * (r140 col / rDen col % 65536) + 1208945550679401940069354 * (r633 col / rDen col % 65536) + 1209087507292491028040164 * (r1128 col / rDen col % 65536))) + (1133916934010975344629886 * (r150 col / rDen col % 65536) + 1119615816911725570832776 * (r643 col / rDen col % 65536) + 1228105879101953629759216 * (r1138 col / rDen col % 65536))) + (1120270222278080940721309 * (r160 col / rDen col % 65536) + 1282055170849265489865416 * (r653 col / rDen col % 65536) + 1155331558313086533594856 * (r1148 col / rDen col % 65536))) + (1201394256798450285987949 * (r170 col / rDen col % 65536) + 1176182354662360769519488 * (r663 col / rDen col % 65536) + 1272239835144214968918400 * (r1158 col / rDen col % 65536))) + (1225555326605372213263315 * (r180 col / rDen col % 65536) + 1173931928492809596367330 * (r673 col / rDen col % 65536) + 1059603942252999490719862 * (r1168 col / rDen col % 65536))) + (1228586603450867855573692 * (r190 col / rDen col % 65536) + 1207972958197476513017560 * (r683 col / rDen col % 65536) + 1204814565679889050685530 * (r1178 col / rDen col % 65536))) + (1196855152538997667334803 * (r200 col / rDen col % 65536) + 959777955261409682322769 * (r693 col / rDen col % 65536) + 1220969438142432968003107 * (r1188 col / rDen col % 65536))) + (1208428420523555976839704 * (r210 col / rDen col % 65536) + 1210443181355917812659446 * (r703 col / rDen col % 65536) + 1194240523635848344817936 * (r1198 col / rDen col % 65536))) + (1122731330057101219576482 * (r220 col / rDen col % 65536) + 1288712160610751095847810 * (r713 col / rDen col % 65536) + 1017937120836267730192497 * (r1208 col / rDen col % 65536))) + (1202766601404999920437855 * (r230 col / rDen col % 65536) + 1210008791197117934410006 * (r723 col / rDen col % 65536) + 1169515503096426561549146 * (r1218 col / rDen col % 65536))) + (1025255666540001866288344 * (r240 col / rDen col % 65536) + 1110535372755460201724080 * (r733 col / rDen col % 65536) + 1285403531865715137638528 * (r1228 col / rDen col % 65536))) + (1306152444970295200114784 * (r250 col / rDen col % 65536) + 1111030044084513559236400 * (r743 col / rDen col % 65536) + 1114146763814381701690978 * (r1238 col / rDen col % 65536))) + (1127567361841674711298978 * (r260 col / rDen col % 65536) + 1159421748881915233945840 * (r753 col / rDen col % 65536) + 1270562171896746086086624 * (r1248 col / rDen col % 65536))) + (1426951004967172983062664 * (r270 col / rDen col % 65536) + 1222334789873822701477076 * (r763 col / rDen col % 65536) + 1230018841196132322110376 * (r1258 col / rDen col % 65536))) + (1189515119370562212909352 * (r280 col / rDen col % 65536) + 1218899557513277312036893 * (r773 col / rDen col % 65536) + 1206461518282590725320904 * (r1268 col / rDen col % 65536))) + (1233058340113008631598723 * (r290 col / rDen col % 65536) + 1025460430072967982925943 * (r783 col / rDen col % 65536) + 1191696916842464344060277 * (r1278 col / rDen col % 65536))) + (1234254330833761729152067 * (r300 col / rDen col % 65536) + 1219077952604653494018983 * (r793 col / rDen col % 65536) + 1249493991865751759225269 * (r1288 col / rDen col % 65536))) + (1210062502656877717094429 * (r310 col / rDen col % 65536) + 1365426911619871539144869 * (r803 col / rDen col % 65536) + 1209667384494452587694345 * (r1298 col / rDen col % 65536))) + (1207575982892765517377182 * (r320 col / rDen col % 65536) + 1211042317267265044065186 * (r813 col / rDen col % 65536) + 1081379086388591419653436 * (r1308 col / rDen col % 65536))) + (1211550201039252049753090 * (r330 col / rDen col % 65536) + 1068158005604374323554492 * (r823 col / rDen col % 65536) + 1203515785693147910596942 * (r1318 col / rDen col % 65536))) + (1211346556192805892415155 * (r340 col / rDen col % 65536) + 1209674430234707758684623 * (r833 col / rDen col % 65536) + 1209875006867449673729669 * (r1328 col / rDen col % 65536))) + (987699847015407288854004 * (r350 col / rDen col % 65536) + 1148468866411506684352952 * (r843 col / rDen col % 65536) + 1253157216879798372300918 * (r1338 col / rDen col % 65536))) + (1039587686934241954389838 * (r360 col / rDen col % 65536) + 1270703296369478985826627 * (r853 col / rDen col % 65536) + 1101828237840531543528858 * (r1348 col / rDen col % 65536))) + (1209890935352224880596996 * (r370 col / rDen col % 65536) + 1210395577153540409402451 * (r863 col / rDen col % 65536) + 1444163364882562093425676 * (r1358 col / rDen col % 65536))) + (1191595645486025210713405 * (r380 col / rDen col % 65536) + 1223100024416649276680899 * (r873 col / rDen col % 65536) + 1194318386353844475089119 * (r1368 col / rDen col % 65536))) + (1219026103155702831847867 * (r390 col / rDen col % 65536) + 1184958651582609597170008 * (r883 col / rDen col % 65536) + 1191695516113015319795528 * (r1378 col / rDen col % 65536))) + (1130645304490923460397536 * (r400 col / rDen col % 65536) + 1183190762861401999198096 * (r893 col / rDen col % 65536) + 1336773647032889295040734 * (r1388 col / rDen col % 65536))) + (1217441495504048438419091 * (r410 col / rDen col % 65536) + 1198482765803581106542996 * (r903 col / rDen col % 65536) + 1192739043361320370640476 * (r1398 col / rDen col % 65536))) + (1217267788138989767182426 * (r420 col / rDen col % 65536) + 1190131017214601744209876 * (r913 col / rDen col % 65536) + 1142148456369954922565026 * (r1408 col / rDen col % 65536))) + (1369098365786749520845514 * (r430 col / rDen col % 65536) + 1151684280159345829595066 * (r923 col / rDen col % 65536) + 1180822378632536743681796 * (r1418 col / rDen col % 65536))) + (987048254062536565786519 * (r440 col / rDen col % 65536) + 1296673004281764050579395 * (r933 col / rDen col % 65536) + 1079431510578869449784389 * (r1428 col / rDen col % 65536))) + (1322834228347616551509835 * (r450 col / rDen col % 65536) + 1324254829896452934018340 * (r943 col / rDen col % 65536) + 1370597353870740645249100 * (r1438 col / rDen col % 65536))) + (1363391385311404592056450 * (r460 col / rDen col % 65536) + 987564245515511639533316 * (r953 col / rDen col % 65536) + 990509917899144980983816 * (r1448 col / rDen col % 65536))) + (1147428144152459112327998 * (r470 col / rDen col % 65536) + 1106558353372302047945262 * (r963 col / rDen col % 65536) + 1271429067154561438485609 * (r1458 col / rDen col % 65536))) + (1317725015269152164442582 * (r480 col / rDen col % 65536) + 1326253280058643639410726 * (r973 col / rDen col % 65536) + 1267491548319883318504601 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176178716385198172734659764 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_38 (col : Nat) : specialized38 col = jrNat 38 col := by
  rfl

def alphaSpecial38 (b : Nat) : Nat :=
  sumNat (fun j => (specialized38 (20*b+j) - if 38 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_38 (b : Nat) : alphaPart 38 b = alphaSpecial38 b := by
  unfold alphaPart alphaSpecial38
  simp only [specialized_correct_38]

theorem alpha_part_38_0 : alphaPart 38 0 = 5529011868348581056127089 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_1 : alphaPart 38 1 = 5589316070846810091639301 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_2 : alphaPart 38 2 = 4688712382722926519051614 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_3 : alphaPart 38 3 = 4689374166087087214744111 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_4 : alphaPart 38 4 = 4200940689232071606782702 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_5 : alphaPart 38 5 = 4817743701746495557337117 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_6 : alphaPart 38 6 = 5703285463965296205199233 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_7 : alphaPart 38 7 = 5213426993347493243521954 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_8 : alphaPart 38 8 = 4184973351128932637186680 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_9 : alphaPart 38 9 = 5656099129654313074111487 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_10 : alphaPart 38 10 = 4152460629291604118410767 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_11 : alphaPart 38 11 = 6487693586214504404569451 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_12 : alphaPart 38 12 = 4199031563205741198804372 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_13 : alphaPart 38 13 = 5271188364543978909326709 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_14 : alphaPart 38 14 = 4216381806769851288805281 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_15 : alphaPart 38 15 = 4510746394953488024464303 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_16 : alphaPart 38 16 = 5577608211315018533419350 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_17 : alphaPart 38 17 = 6988454295903289021044011 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_18 : alphaPart 38 18 = 3059045060792053136043065 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_19 : alphaPart 38 19 = 4711180998001479933523715 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_20 : alphaPart 38 20 = 6486128443103738089412393 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_21 : alphaPart 38 21 = 4163996258957768450123420 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_22 : alphaPart 38 22 = 6235725200092036625260509 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_23 : alphaPart 38 23 = 6720759414634270751675822 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_24 : alphaPart 38 24 = 6816878674609456881090995 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_25 : alphaPart 38 25 = 6129237319449056169806869 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_26 : alphaPart 38 26 = 4236160622909151395526113 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_27 : alphaPart 38 27 = 4068028828397540890256903 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_28 : alphaPart 38 28 = 7710015771856053845280076 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_29 : alphaPart 38 29 = 5296934571893531436232828 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_30 : alphaPart 38 30 = 4204590226286146012938484 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_31 : alphaPart 38 31 = 4586096945268916606257336 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_32 : alphaPart 38 32 = 5836898008241323738929690 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_33 : alphaPart 38 33 = 6269735039798875760215463 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_34 : alphaPart 38 34 = 3882792212875440718288029 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_35 : alphaPart 38 35 = 6353324060003007934157780 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_36 : alphaPart 38 36 = 5328468224571033676047680 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_37 : alphaPart 38 37 = 5749477039502134893508252 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_38 : alphaPart 38 38 = 5335356603633488895097132 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_39 : alphaPart 38 39 = 6203293878381307045515513 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_40 : alphaPart 38 40 = 4990987745520252336993560 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_41 : alphaPart 38 41 = 4356763269243213722106327 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_42 : alphaPart 38 42 = 5191538123073856102198313 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_43 : alphaPart 38 43 = 4127813068038437658369150 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_44 : alphaPart 38 44 = 5157801294526605396317958 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_45 : alphaPart 38 45 = 5869316434120797584799234 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_46 : alphaPart 38 46 = 6014343869393505476685739 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_47 : alphaPart 38 47 = 5494768896369919806897652 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_48 : alphaPart 38 48 = 5059418021670860344161847 := by
  rw [alpha_special_eq_38]
  decide +kernel
theorem alpha_part_38_49 : alphaPart 38 49 = 5784248973280943126690619 := by
  rw [alpha_special_eq_38]
  decide +kernel

def alphaValues38 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5529011868348581056127089 else (if b < 2 then 5589316070846810091639301 else 4688712382722926519051614)) else (if b < 4 then 4689374166087087214744111 else (if b < 5 then 4200940689232071606782702 else 4817743701746495557337117))) else (if b < 9 then (if b < 7 then 5703285463965296205199233 else (if b < 8 then 5213426993347493243521954 else 4184973351128932637186680)) else (if b < 10 then 5656099129654313074111487 else (if b < 11 then 4152460629291604118410767 else 6487693586214504404569451)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4199031563205741198804372 else (if b < 14 then 5271188364543978909326709 else 4216381806769851288805281)) else (if b < 16 then 4510746394953488024464303 else (if b < 17 then 5577608211315018533419350 else 6988454295903289021044011))) else (if b < 21 then (if b < 19 then 3059045060792053136043065 else (if b < 20 then 4711180998001479933523715 else 6486128443103738089412393)) else (if b < 23 then (if b < 22 then 4163996258957768450123420 else 6235725200092036625260509) else (if b < 24 then 6720759414634270751675822 else 6816878674609456881090995))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6129237319449056169806869 else (if b < 27 then 4236160622909151395526113 else 4068028828397540890256903)) else (if b < 29 then 7710015771856053845280076 else (if b < 30 then 5296934571893531436232828 else 4204590226286146012938484))) else (if b < 34 then (if b < 32 then 4586096945268916606257336 else (if b < 33 then 5836898008241323738929690 else 6269735039798875760215463)) else (if b < 35 then 3882792212875440718288029 else (if b < 36 then 6353324060003007934157780 else 5328468224571033676047680)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5749477039502134893508252 else (if b < 39 then 5335356603633488895097132 else 6203293878381307045515513)) else (if b < 41 then 4990987745520252336993560 else (if b < 42 then 4356763269243213722106327 else 5191538123073856102198313))) else (if b < 46 then (if b < 44 then 4127813068038437658369150 else (if b < 45 then 5157801294526605396317958 else 5869316434120797584799234)) else (if b < 48 then (if b < 47 then 6014343869393505476685739 else 5494768896369919806897652) else (if b < 49 then 5059418021670860344161847 else 5784248973280943126690619))))))

theorem alpha_row_38 : alphaRow 38 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 38 380000000000000000000000000 alphaValues38
  · intro b
    fin_cases b
    · exact alpha_part_38_0
    · exact alpha_part_38_1
    · exact alpha_part_38_2
    · exact alpha_part_38_3
    · exact alpha_part_38_4
    · exact alpha_part_38_5
    · exact alpha_part_38_6
    · exact alpha_part_38_7
    · exact alpha_part_38_8
    · exact alpha_part_38_9
    · exact alpha_part_38_10
    · exact alpha_part_38_11
    · exact alpha_part_38_12
    · exact alpha_part_38_13
    · exact alpha_part_38_14
    · exact alpha_part_38_15
    · exact alpha_part_38_16
    · exact alpha_part_38_17
    · exact alpha_part_38_18
    · exact alpha_part_38_19
    · exact alpha_part_38_20
    · exact alpha_part_38_21
    · exact alpha_part_38_22
    · exact alpha_part_38_23
    · exact alpha_part_38_24
    · exact alpha_part_38_25
    · exact alpha_part_38_26
    · exact alpha_part_38_27
    · exact alpha_part_38_28
    · exact alpha_part_38_29
    · exact alpha_part_38_30
    · exact alpha_part_38_31
    · exact alpha_part_38_32
    · exact alpha_part_38_33
    · exact alpha_part_38_34
    · exact alpha_part_38_35
    · exact alpha_part_38_36
    · exact alpha_part_38_37
    · exact alpha_part_38_38
    · exact alpha_part_38_39
    · exact alpha_part_38_40
    · exact alpha_part_38_41
    · exact alpha_part_38_42
    · exact alpha_part_38_43
    · exact alpha_part_38_44
    · exact alpha_part_38_45
    · exact alpha_part_38_46
    · exact alpha_part_38_47
    · exact alpha_part_38_48
    · exact alpha_part_38_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
