module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized431 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1182677570252194914285332 * (r4 col / rDen col % 65536) + 1067531162042552774945516 * (r493 col / rDen col % 65536) + 1215934168577107020065111 * (r981 col / rDen col % 65536))) + (1290030498926431028890756 * (r14 col / rDen col % 65536) + 1133913917395287750873316 * (r503 col / rDen col % 65536) + 1022931390149971346931289 * (r991 col / rDen col % 65536))) + (1345093452560664438118739 * (r24 col / rDen col % 65536) + 1127951725072110830546248 * (r513 col / rDen col % 65536) + 1123780825044777046130200 * (r1001 col / rDen col % 65536))) + (1311146286529942311332428 * (r34 col / rDen col % 65536) + 1334427213114437715517301 * (r523 col / rDen col % 65536) + 1254635491597044048999676 * (r1011 col / rDen col % 65536))) + (1485517377181032699277900 * (r44 col / rDen col % 65536) + 1142414084427585640303867 * (r533 col / rDen col % 65536) + 1160211532664928373425220 * (r1021 col / rDen col % 65536))) + (1208361162330052318293124 * (r54 col / rDen col % 65536) + 1225548217976207864952478 * (r543 col / rDen col % 65536) + 1207283116653282994146382 * (r1031 col / rDen col % 65536))) + (884668946422327574882261 * (r64 col / rDen col % 65536) + 1355194644750141571468516 * (r553 col / rDen col % 65536) + 1084907845174040673419092 * (r1041 col / rDen col % 65536))) + (1248486754418164149176333 * (r74 col / rDen col % 65536) + 1207404315258789237907219 * (r563 col / rDen col % 65536) + 1206228938128607723094367 * (r1051 col / rDen col % 65536))) + (1258023414751622132814946 * (r84 col / rDen col % 65536) + 1140712376993219481064475 * (r573 col / rDen col % 65536) + 1199903821904023455776806 * (r1061 col / rDen col % 65536))) + (1226782336272973680635711 * (r94 col / rDen col % 65536) + 1226617632368618270502358 * (r583 col / rDen col % 65536) + 1445649248842473785809546 * (r1071 col / rDen col % 65536))) + (1226229837659140403908790 * (r104 col / rDen col % 65536) + 1315831532681227607636984 * (r593 col / rDen col % 65536) + 1238289362007220403616464 * (r1081 col / rDen col % 65536))) + (1185729740572462800139620 * (r114 col / rDen col % 65536) + 1223391596816675990679252 * (r603 col / rDen col % 65536) + 1174705792158241188200912 * (r1091 col / rDen col % 65536))) + (1060665032415602866450566 * (r124 col / rDen col % 65536) + 981792229078380432520931 * (r613 col / rDen col % 65536) + 1307916841047710580181314 * (r1101 col / rDen col % 65536))) + (1186323459262867242961984 * (r134 col / rDen col % 65536) + 1170077906482646652088987 * (r623 col / rDen col % 65536) + 1326601050660842563334848 * (r1111 col / rDen col % 65536))) + (1205329257521037186965128 * (r144 col / rDen col % 65536) + 1212287622549370753661176 * (r633 col / rDen col % 65536) + 1121661194158595122383676 * (r1121 col / rDen col % 65536))) + (1218940356962331615001282 * (r154 col / rDen col % 65536) + 1195064694123495632988170 * (r643 col / rDen col % 65536) + 1186629654831189875877652 * (r1131 col / rDen col % 65536))) + (1123229670038118480387526 * (r164 col / rDen col % 65536) + 1227721345454829489241976 * (r653 col / rDen col % 65536) + 1194675457495344618375124 * (r1141 col / rDen col % 65536))) + (1139528814458632525071655 * (r174 col / rDen col % 65536) + 1399675854121666788244366 * (r663 col / rDen col % 65536) + 1168895945680025714855986 * (r1151 col / rDen col % 65536))) + (1162031542254867324333172 * (r184 col / rDen col % 65536) + 1219862108842829664915856 * (r673 col / rDen col % 65536) + 1192377240183756770032756 * (r1161 col / rDen col % 65536))) + (1315201118895586139898576 * (r194 col / rDen col % 65536) + 1017102411872678826586176 * (r683 col / rDen col % 65536) + 1055811907256161802213876 * (r1171 col / rDen col % 65536))) + (1212215928473048807430502 * (r204 col / rDen col % 65536) + 1218809130192965957400480 * (r693 col / rDen col % 65536) + 1210678582907854029004912 * (r1181 col / rDen col % 65536))) + (1221458495593210322141952 * (r214 col / rDen col % 65536) + 1309771401692849034711872 * (r703 col / rDen col % 65536) + 1247661539125718579883120 * (r1191 col / rDen col % 65536))) + (1024978094234952830347890 * (r224 col / rDen col % 65536) + 1238607197623908786811172 * (r713 col / rDen col % 65536) + 1175633177578636830610722 * (r1201 col / rDen col % 65536))) + (1156377775595589654185860 * (r234 col / rDen col % 65536) + 1181336235648839633423644 * (r723 col / rDen col % 65536) + 1326607009055674155159023 * (r1211 col / rDen col % 65536))) + (1079979971174579270952616 * (r244 col / rDen col % 65536) + 1165262842435242838069111 * (r733 col / rDen col % 65536) + 1257268032194804646024792 * (r1221 col / rDen col % 65536))) + (1133730263975281756270446 * (r254 col / rDen col % 65536) + 1191941191164742517000611 * (r743 col / rDen col % 65536) + 1230187496642043734215978 * (r1231 col / rDen col % 65536))) + (1196848521085737287294944 * (r264 col / rDen col % 65536) + 1203026191295893461504256 * (r753 col / rDen col % 65536) + 1258408540717050185538016 * (r1241 col / rDen col % 65536))) + (1195111882298944781839812 * (r274 col / rDen col % 65536) + 1217094071026671743288373 * (r763 col / rDen col % 65536) + 1006128762047915898529364 * (r1251 col / rDen col % 65536))) + (1208269748153186323703208 * (r284 col / rDen col % 65536) + 1204074619054250907095216 * (r773 col / rDen col % 65536) + 1244388793040721928822656 * (r1261 col / rDen col % 65536))) + (1205037579820621570221636 * (r294 col / rDen col % 65536) + 1210282892880395742584936 * (r783 col / rDen col % 65536) + 1208134856172973866530922 * (r1271 col / rDen col % 65536))) + (1257471411931827372300142 * (r304 col / rDen col % 65536) + 1135794550249178067563492 * (r793 col / rDen col % 65536) + 1056453462654478828378510 * (r1281 col / rDen col % 65536))) + (1208794626220062846707465 * (r314 col / rDen col % 65536) + 1191163363819769417655468 * (r803 col / rDen col % 65536) + 1209655045712701559737548 * (r1291 col / rDen col % 65536))) + (1340711120572776366977938 * (r324 col / rDen col % 65536) + 1114074477940521240585586 * (r813 col / rDen col % 65536) + 1150378193184758682058756 * (r1301 col / rDen col % 65536))) + (1212671135773501034141137 * (r334 col / rDen col % 65536) + 1299463675853489264550016 * (r823 col / rDen col % 65536) + 1211363997004462634974336 * (r1311 col / rDen col % 65536))) + (1227258473113966440645718 * (r344 col / rDen col % 65536) + 1222724858906178519945664 * (r833 col / rDen col % 65536) + 1211236112108612833275040 * (r1321 col / rDen col % 65536))) + (1216208884991769477935578 * (r354 col / rDen col % 65536) + 1212936154885301002019218 * (r843 col / rDen col % 65536) + 1298048243335185793904597 * (r1331 col / rDen col % 65536))) + (1388429011434698727219540 * (r364 col / rDen col % 65536) + 1327997537963981480482862 * (r853 col / rDen col % 65536) + 1403659338127022859181542 * (r1341 col / rDen col % 65536))) + (1246238018112082122888196 * (r374 col / rDen col % 65536) + 1219316340046526139055315 * (r863 col / rDen col % 65536) + 1251941500469103989584396 * (r1351 col / rDen col % 65536))) + (1207496848584517776072166 * (r384 col / rDen col % 65536) + 1215761981381078230947466 * (r873 col / rDen col % 65536) + 1123484678432732777988295 * (r1361 col / rDen col % 65536))) + (1212488244585277562368852 * (r394 col / rDen col % 65536) + 1177669509079926088172992 * (r883 col / rDen col % 65536) + 1145216677203513749945392 * (r1371 col / rDen col % 65536))) + (860982874733621981840470 * (r404 col / rDen col % 65536) + 1065044200674339672291634 * (r893 col / rDen col % 65536) + 1369738087871171951082124 * (r1381 col / rDen col % 65536))) + (1183521236366758820380221 * (r414 col / rDen col % 65536) + 1168162298181037300462875 * (r903 col / rDen col % 65536) + 1230105119064525053397671 * (r1391 col / rDen col % 65536))) + (1237083668904067287309651 * (r424 col / rDen col % 65536) + 1245399993983175547308498 * (r913 col / rDen col % 65536) + 1247318288343925558751126 * (r1401 col / rDen col % 65536))) + (1137691780976530599892260 * (r434 col / rDen col % 65536) + 1253648587608648537353906 * (r923 col / rDen col % 65536) + 1159554199352537559288306 * (r1411 col / rDen col % 65536))) + (1464645299603644611803983 * (r444 col / rDen col % 65536) + 1147901684938985516312685 * (r933 col / rDen col % 65536) + 1130786666351398591450483 * (r1421 col / rDen col % 65536))) + (1233114757342171002157387 * (r454 col / rDen col % 65536) + 1238024138897148121162315 * (r943 col / rDen col % 65536) + 1401014550879572732942857 * (r1431 col / rDen col % 65536))) + (1210113468242359381305442 * (r464 col / rDen col % 65536) + 1207703786042386202762394 * (r953 col / rDen col % 65536) + 1052103142046245887303028 * (r1441 col / rDen col % 65536))) + (1188224877423357796394252 * (r474 col / rDen col % 65536) + 1244629422231350072815008 * (r963 col / rDen col % 65536) + 1144163669811432141581688 * (r1451 col / rDen col % 65536))) + (1160230307129363304478172 * (r484 col / rDen col % 65536) + 1256917694866942273954240 * (r973 col / rDen col % 65536) + 1155401846387281926945040 * (r1461 col / rDen col % 65536))) : Nat) - 32768 * 177106193990161439316930275 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r981 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r991 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1001 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1011 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1021 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1031 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1041 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1051 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1061 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1071 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1081 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1091 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1101 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1111 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1121 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1131 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1141 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1151 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1161 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1171 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1181 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1191 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1201 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1211 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1221 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1231 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1241 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1251 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1261 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1271 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1281 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1291 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1301 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1311 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1321 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1331 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1341 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1351 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1361 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1371 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1381 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1391 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1401 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1411 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1421 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1431 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1441 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1451 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1461 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_431 (col : Nat) : specialized431 col = jrNat 431 col := by
  rfl

def alphaSpecial431 (b : Nat) : Nat :=
  sumNat (fun j => (specialized431 (20*b+j) - if 431 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_431 (b : Nat) : alphaPart 431 b = alphaSpecial431 b := by
  unfold alphaPart alphaSpecial431
  simp only [specialized_correct_431]

theorem alpha_part_431_0 : alphaPart 431 0 = 6604974928674602785934474 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_1 : alphaPart 431 1 = 5341436143277136675053161 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_2 : alphaPart 431 2 = 6156314677415221717324568 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_3 : alphaPart 431 3 = 6356407281076348333133361 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_4 : alphaPart 431 4 = 4846575870913292332362994 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_5 : alphaPart 431 5 = 7506796048002182950618515 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_6 : alphaPart 431 6 = 5556508936879859096336121 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_7 : alphaPart 431 7 = 6552802243066469037786310 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_8 : alphaPart 431 8 = 5372814693714445050211879 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_9 : alphaPart 431 9 = 5008354661229518556099694 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_10 : alphaPart 431 10 = 5220791740366635746734828 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_11 : alphaPart 431 11 = 4576023255907073859971653 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_12 : alphaPart 431 12 = 4819960766819603413521938 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_13 : alphaPart 431 13 = 3615988453824907853754062 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_14 : alphaPart 431 14 = 5105082889440389254929718 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_15 : alphaPart 431 15 = 6070810192676608145784963 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_16 : alphaPart 431 16 = 5478472848347317226663947 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_17 : alphaPart 431 17 = 5695531024431795336863364 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_18 : alphaPart 431 18 = 5763570572046326683258770 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_19 : alphaPart 431 19 = 6286117342812686626409998 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_20 : alphaPart 431 20 = 5624690806854734541793300 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_21 : alphaPart 431 21 = 4818140074947450255701607 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_22 : alphaPart 431 22 = 3998936262554309004265493 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_23 : alphaPart 431 23 = 6108131673830794834788969 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_24 : alphaPart 431 24 = 5368789696708458248366836 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_25 : alphaPart 431 25 = 7160949406767252032322576 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_26 : alphaPart 431 26 = 6194517418744841789498448 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_27 : alphaPart 431 27 = 5821193117811339141655702 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_28 : alphaPart 431 28 = 5358873802749325186701113 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_29 : alphaPart 431 29 = 4884071430681620922681118 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_30 : alphaPart 431 30 = 6334465350450351126263532 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_31 : alphaPart 431 31 = 7303491787969514839718912 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_32 : alphaPart 431 32 = 5245318912242739536229032 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_33 : alphaPart 431 33 = 5808256202581635236743148 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_34 : alphaPart 431 34 = 3774257121970788748990392 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_35 : alphaPart 431 35 = 4097851271002625396243729 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_36 : alphaPart 431 36 = 5430975131564925979674040 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_37 : alphaPart 431 37 = 5694692820921184300089104 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_38 : alphaPart 431 38 = 6068269081583306659883758 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_39 : alphaPart 431 39 = 4954071876132684211623709 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_40 : alphaPart 431 40 = 5327033871620108452515456 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_41 : alphaPart 431 41 = 4177933975696733554221393 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_42 : alphaPart 431 42 = 3842459069156190850917800 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_43 : alphaPart 431 43 = 5641576017467313570035538 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_44 : alphaPart 431 44 = 5344847832616802639469893 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_45 : alphaPart 431 45 = 4780300802738408460513127 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_46 : alphaPart 431 46 = 4153440969453154106581063 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_47 : alphaPart 431 47 = 5118519293208615586038112 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_48 : alphaPart 431 48 = 5308058106056451476727004 := by
  rw [alpha_special_eq_431]
  decide +kernel
theorem alpha_part_431_49 : alphaPart 431 49 = 5252648100632944652763933 := by
  rw [alpha_special_eq_431]
  decide +kernel

def alphaValues431 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6604974928674602785934474 else (if b < 2 then 5341436143277136675053161 else 6156314677415221717324568)) else (if b < 4 then 6356407281076348333133361 else (if b < 5 then 4846575870913292332362994 else 7506796048002182950618515))) else (if b < 9 then (if b < 7 then 5556508936879859096336121 else (if b < 8 then 6552802243066469037786310 else 5372814693714445050211879)) else (if b < 10 then 5008354661229518556099694 else (if b < 11 then 5220791740366635746734828 else 4576023255907073859971653)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4819960766819603413521938 else (if b < 14 then 3615988453824907853754062 else 5105082889440389254929718)) else (if b < 16 then 6070810192676608145784963 else (if b < 17 then 5478472848347317226663947 else 5695531024431795336863364))) else (if b < 21 then (if b < 19 then 5763570572046326683258770 else (if b < 20 then 6286117342812686626409998 else 5624690806854734541793300)) else (if b < 23 then (if b < 22 then 4818140074947450255701607 else 3998936262554309004265493) else (if b < 24 then 6108131673830794834788969 else 5368789696708458248366836))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7160949406767252032322576 else (if b < 27 then 6194517418744841789498448 else 5821193117811339141655702)) else (if b < 29 then 5358873802749325186701113 else (if b < 30 then 4884071430681620922681118 else 6334465350450351126263532))) else (if b < 34 then (if b < 32 then 7303491787969514839718912 else (if b < 33 then 5245318912242739536229032 else 5808256202581635236743148)) else (if b < 35 then 3774257121970788748990392 else (if b < 36 then 4097851271002625396243729 else 5430975131564925979674040)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5694692820921184300089104 else (if b < 39 then 6068269081583306659883758 else 4954071876132684211623709)) else (if b < 41 then 5327033871620108452515456 else (if b < 42 then 4177933975696733554221393 else 3842459069156190850917800))) else (if b < 46 then (if b < 44 then 5641576017467313570035538 else (if b < 45 then 5344847832616802639469893 else 4780300802738408460513127)) else (if b < 48 then (if b < 47 then 4153440969453154106581063 else 5118519293208615586038112) else (if b < 49 then 5308058106056451476727004 else 5252648100632944652763933))))))

theorem alpha_row_431 : alphaRow 431 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 431 380000000000000000000000000 alphaValues431
  · intro b
    fin_cases b
    · exact alpha_part_431_0
    · exact alpha_part_431_1
    · exact alpha_part_431_2
    · exact alpha_part_431_3
    · exact alpha_part_431_4
    · exact alpha_part_431_5
    · exact alpha_part_431_6
    · exact alpha_part_431_7
    · exact alpha_part_431_8
    · exact alpha_part_431_9
    · exact alpha_part_431_10
    · exact alpha_part_431_11
    · exact alpha_part_431_12
    · exact alpha_part_431_13
    · exact alpha_part_431_14
    · exact alpha_part_431_15
    · exact alpha_part_431_16
    · exact alpha_part_431_17
    · exact alpha_part_431_18
    · exact alpha_part_431_19
    · exact alpha_part_431_20
    · exact alpha_part_431_21
    · exact alpha_part_431_22
    · exact alpha_part_431_23
    · exact alpha_part_431_24
    · exact alpha_part_431_25
    · exact alpha_part_431_26
    · exact alpha_part_431_27
    · exact alpha_part_431_28
    · exact alpha_part_431_29
    · exact alpha_part_431_30
    · exact alpha_part_431_31
    · exact alpha_part_431_32
    · exact alpha_part_431_33
    · exact alpha_part_431_34
    · exact alpha_part_431_35
    · exact alpha_part_431_36
    · exact alpha_part_431_37
    · exact alpha_part_431_38
    · exact alpha_part_431_39
    · exact alpha_part_431_40
    · exact alpha_part_431_41
    · exact alpha_part_431_42
    · exact alpha_part_431_43
    · exact alpha_part_431_44
    · exact alpha_part_431_45
    · exact alpha_part_431_46
    · exact alpha_part_431_47
    · exact alpha_part_431_48
    · exact alpha_part_431_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
