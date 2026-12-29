module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized439 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198279604458046323097907 * (r4 col / rDen col % 65536) + 1151576549355940997784141 * (r493 col / rDen col % 65536) + 1215934168577107020065111 * (r989 col / rDen col % 65536))) + (1380426930791857906377866 * (r14 col / rDen col % 65536) + 1050308281251923348589946 * (r503 col / rDen col % 65536) + 1022931390149971346931289 * (r999 col / rDen col % 65536))) + (1240034558863149947699241 * (r24 col / rDen col % 65536) + 1190426548249556827112536 * (r513 col / rDen col % 65536) + 1123780825044777046130200 * (r1009 col / rDen col % 65536))) + (1325774085969388251299788 * (r34 col / rDen col % 65536) + 1352386524677816715457301 * (r523 col / rDen col % 65536) + 1254635491597044048999676 * (r1019 col / rDen col % 65536))) + (1109178203744325108101548 * (r44 col / rDen col % 65536) + 1232912043455578605217299 * (r533 col / rDen col % 65536) + 1160211532664928373425220 * (r1029 col / rDen col % 65536))) + (1205624099861923795592854 * (r54 col / rDen col % 65536) + 1306121946374757328938373 * (r543 col / rDen col % 65536) + 1207283116653282994146382 * (r1039 col / rDen col % 65536))) + (1245594643317426764784530 * (r64 col / rDen col % 65536) + 1192384903428934050658792 * (r553 col / rDen col % 65536) + 1084907845174040673419092 * (r1049 col / rDen col % 65536))) + (1167704233349935575945685 * (r74 col / rDen col % 65536) + 1210511192239614739221067 * (r563 col / rDen col % 65536) + 1206228938128607723094367 * (r1059 col / rDen col % 65536))) + (1247301343159463059835056 * (r84 col / rDen col % 65536) + 1155609021386771841855432 * (r573 col / rDen col % 65536) + 1199903821904023455776806 * (r1069 col / rDen col % 65536))) + (1255848980300355997385226 * (r94 col / rDen col % 65536) + 1255416173167951260995236 * (r583 col / rDen col % 65536) + 1445649248842473785809546 * (r1079 col / rDen col % 65536))) + (1212118109776247225867540 * (r104 col / rDen col % 65536) + 1228648063036093670291984 * (r593 col / rDen col % 65536) + 1238289362007220403616464 * (r1089 col / rDen col % 65536))) + (1181138388071519851638156 * (r114 col / rDen col % 65536) + 1226254903249369459477596 * (r603 col / rDen col % 65536) + 1174705792158241188200912 * (r1099 col / rDen col % 65536))) + (1150106839242689149252140 * (r124 col / rDen col % 65536) + 1118815909530139775997014 * (r613 col / rDen col % 65536) + 1307916841047710580181314 * (r1109 col / rDen col % 65536))) + (1193431822874572518679360 * (r134 col / rDen col % 65536) + 1182295439864134644955279 * (r623 col / rDen col % 65536) + 1326601050660842563334848 * (r1119 col / rDen col % 65536))) + (1302815726760452777497126 * (r144 col / rDen col % 65536) + 1121164408252422935362426 * (r633 col / rDen col % 65536) + 1121661194158595122383676 * (r1129 col / rDen col % 65536))) + (1215791236801770740097760 * (r154 col / rDen col % 65536) + 1199423392705033926928992 * (r643 col / rDen col % 65536) + 1186629654831189875877652 * (r1139 col / rDen col % 65536))) + (1325154122529495180421510 * (r164 col / rDen col % 65536) + 1183433751632641515760248 * (r653 col / rDen col % 65536) + 1194675457495344618375124 * (r1149 col / rDen col % 65536))) + (1193422001772334421950768 * (r174 col / rDen col % 65536) + 1251540825575776220915296 * (r663 col / rDen col % 65536) + 1168895945680025714855986 * (r1159 col / rDen col % 65536))) + (1214150958484730524980211 * (r184 col / rDen col % 65536) + 1207707256643660486816476 * (r673 col / rDen col % 65536) + 1192377240183756770032756 * (r1169 col / rDen col % 65536))) + (1046991448540041007196344 * (r194 col / rDen col % 65536) + 1501212014998160149127776 * (r683 col / rDen col % 65536) + 1055811907256161802213876 * (r1179 col / rDen col % 65536))) + (1210529941935354579167545 * (r204 col / rDen col % 65536) + 1213744517044898047607152 * (r693 col / rDen col % 65536) + 1210678582907854029004912 * (r1189 col / rDen col % 65536))) + (1194832420242477607393928 * (r214 col / rDen col % 65536) + 1095521701804958741731518 * (r703 col / rDen col % 65536) + 1247661539125718579883120 * (r1199 col / rDen col % 65536))) + (1402620182555273471689750 * (r224 col / rDen col % 65536) + 1177671746791268997887212 * (r713 col / rDen col % 65536) + 1175633177578636830610722 * (r1209 col / rDen col % 65536))) + (1406079326599590720946538 * (r234 col / rDen col % 65536) + 1312438392473490327558950 * (r723 col / rDen col % 65536) + 1326607009055674155159023 * (r1219 col / rDen col % 65536))) + (1369977706293183569905624 * (r244 col / rDen col % 65536) + 1263460377631145595647353 * (r733 col / rDen col % 65536) + 1257268032194804646024792 * (r1229 col / rDen col % 65536))) + (1227819506473628958055484 * (r254 col / rDen col % 65536) + 1213193389002476075149750 * (r743 col / rDen col % 65536) + 1230187496642043734215978 * (r1239 col / rDen col % 65536))) + (1114647725598430688431222 * (r264 col / rDen col % 65536) + 1162872001207821489817936 * (r753 col / rDen col % 65536) + 1258408540717050185538016 * (r1249 col / rDen col % 65536))) + (963146650465742487990260 * (r274 col / rDen col % 65536) + 1354256292713824633789169 * (r763 col / rDen col % 65536) + 1006128762047915898529364 * (r1259 col / rDen col % 65536))) + (1217967853012017086572072 * (r284 col / rDen col % 65536) + 1275785483633391270629296 * (r773 col / rDen col % 65536) + 1244388793040721928822656 * (r1269 col / rDen col % 65536))) + (1212900795606885681225094 * (r294 col / rDen col % 65536) + 1207538473685124321003484 * (r783 col / rDen col % 65536) + 1208134856172973866530922 * (r1279 col / rDen col % 65536))) + (1012808107859609932243465 * (r304 col / rDen col % 65536) + 1504366384269376707854990 * (r793 col / rDen col % 65536) + 1056453462654478828378510 * (r1289 col / rDen col % 65536))) + (1209933730413532415964740 * (r314 col / rDen col % 65536) + 1345388261720503066629168 * (r803 col / rDen col % 65536) + 1209655045712701559737548 * (r1299 col / rDen col % 65536))) + (1146889889800262940542764 * (r324 col / rDen col % 65536) + 1253575648784592155473516 * (r813 col / rDen col % 65536) + 1150378193184758682058756 * (r1309 col / rDen col % 65536))) + (1214031757522033570624933 * (r334 col / rDen col % 65536) + 1332354831376448127216256 * (r823 col / rDen col % 65536) + 1211363997004462634974336 * (r1319 col / rDen col % 65536))) + (1187556321993174669261643 * (r344 col / rDen col % 65536) + 1192840939303670316784864 * (r833 col / rDen col % 65536) + 1211236112108612833275040 * (r1329 col / rDen col % 65536))) + (1391053821239972019208222 * (r354 col / rDen col % 65536) + 1309212486131122502887942 * (r843 col / rDen col % 65536) + 1298048243335185793904597 * (r1339 col / rDen col % 65536))) + (1348369961494384049515680 * (r364 col / rDen col % 65536) + 1301424751912260233743472 * (r853 col / rDen col % 65536) + 1403659338127022859181542 * (r1349 col / rDen col % 65536))) + (1203608412906424722701656 * (r374 col / rDen col % 65536) + 1207445053932862233928162 * (r863 col / rDen col % 65536) + 1251941500469103989584396 * (r1359 col / rDen col % 65536))) + (1133331999241240639592302 * (r384 col / rDen col % 65536) + 1570564770808825420435522 * (r873 col / rDen col % 65536) + 1123484678432732777988295 * (r1369 col / rDen col % 65536))) + (1251167220038924982895604 * (r394 col / rDen col % 65536) + 838304588301448067929024 * (r883 col / rDen col % 65536) + 1145216677203513749945392 * (r1379 col / rDen col % 65536))) + (1236062783399001349941868 * (r404 col / rDen col % 65536) + 1220147516561968558413220 * (r893 col / rDen col % 65536) + 1369738087871171951082124 * (r1389 col / rDen col % 65536))) + (1255911996424243755991281 * (r414 col / rDen col % 65536) + 1284318594484172502065607 * (r903 col / rDen col % 65536) + 1230105119064525053397671 * (r1399 col / rDen col % 65536))) + (1200925864831015970428051 * (r424 col / rDen col % 65536) + 1198563105377521424473426 * (r913 col / rDen col % 65536) + 1247318288343925558751126 * (r1409 col / rDen col % 65536))) + (1176895365404691831808498 * (r434 col / rDen col % 65536) + 1229035455397766424581641 * (r923 col / rDen col % 65536) + 1159554199352537559288306 * (r1419 col / rDen col % 65536))) + (1066703224881100738453024 * (r444 col / rDen col % 65536) + 1242865395806912762989152 * (r933 col / rDen col % 65536) + 1130786666351398591450483 * (r1429 col / rDen col % 65536))) + (1305033855454990787507854 * (r454 col / rDen col % 65536) + 1324539921564810834374798 * (r943 col / rDen col % 65536) + 1401014550879572732942857 * (r1439 col / rDen col % 65536))) + (1180802094119226533374288 * (r464 col / rDen col % 65536) + 1237863786559962864871952 * (r953 col / rDen col % 65536) + 1052103142046245887303028 * (r1449 col / rDen col % 65536))) + (1245018276517586862931401 * (r474 col / rDen col % 65536) + 1146675960317515547128376 * (r963 col / rDen col % 65536) + 1144163669811432141581688 * (r1459 col / rDen col % 65536))) + (1203261178791338496726139 * (r484 col / rDen col % 65536) + 1214508607881264296686768 * (r973 col / rDen col % 65536) + 1155401846387281926945040 * (r1469 col / rDen col % 65536))) : Nat) - 32768 * 179255153327382153372504969 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r989 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r999 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1009 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1019 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1029 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1039 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1049 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1059 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1069 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1079 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1089 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1099 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1109 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1119 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1129 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1139 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1149 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1159 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1169 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1179 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1189 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1199 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1209 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1219 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1229 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1239 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1249 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1259 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1269 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1279 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1289 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1299 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1309 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1319 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1329 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1339 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1349 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1359 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1369 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1379 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1389 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1399 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1409 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1419 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1429 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1439 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1449 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1459 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1469 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_439 (col : Nat) : specialized439 col = jrNat 439 col := by
  rfl

def alphaSpecial439 (b : Nat) : Nat :=
  sumNat (fun j => (specialized439 (20*b+j) - if 439 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_439 (b : Nat) : alphaPart 439 b = alphaSpecial439 b := by
  unfold alphaPart alphaSpecial439
  simp only [specialized_correct_439]

theorem alpha_part_439_0 : alphaPart 439 0 = 5323444636185904269107665 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_1 : alphaPart 439 1 = 7205448973043367438276017 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_2 : alphaPart 439 2 = 5707993344050456698850364 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_3 : alphaPart 439 3 = 5311820495351084932870319 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_4 : alphaPart 439 4 = 4578315913331700271902855 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_5 : alphaPart 439 5 = 4734971901727120552675185 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_6 : alphaPart 439 6 = 5409201250589880818214988 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_7 : alphaPart 439 7 = 5755707648023493574204071 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_8 : alphaPart 439 8 = 5752073640527018037477632 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_9 : alphaPart 439 9 = 6696986535239006523249159 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_10 : alphaPart 439 10 = 6386457984276048422265494 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_11 : alphaPart 439 11 = 5074155909569622051991620 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_12 : alphaPart 439 12 = 6577161531488186630200638 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_13 : alphaPart 439 13 = 5744057965402523009466147 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_14 : alphaPart 439 14 = 3539363911251222944809812 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_15 : alphaPart 439 15 = 4711493281241184447946306 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_16 : alphaPart 439 16 = 6392815996093413047027620 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_17 : alphaPart 439 17 = 4389243737049692958302684 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_18 : alphaPart 439 18 = 6693198475664055472755774 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_19 : alphaPart 439 19 = 5280622093187490685764699 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_20 : alphaPart 439 20 = 6507792557202423649142340 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_21 : alphaPart 439 21 = 4007708377057023894412259 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_22 : alphaPart 439 22 = 6740777401657156375215175 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_23 : alphaPart 439 23 = 5776003111159955039871740 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_24 : alphaPart 439 24 = 4826826783223782321408399 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_25 : alphaPart 439 25 = 3861502459256056501736097 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_26 : alphaPart 439 26 = 6052480103002493740310594 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_27 : alphaPart 439 27 = 5766159032825539905599862 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_28 : alphaPart 439 28 = 5224453933850037252161957 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_29 : alphaPart 439 29 = 6505372850285077303801097 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_30 : alphaPart 439 30 = 3978009688170240290996336 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_31 : alphaPart 439 31 = 5224101634970314186963911 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_32 : alphaPart 439 32 = 6376097764819490179542716 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_33 : alphaPart 439 33 = 6063700688567609673131002 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_34 : alphaPart 439 34 = 5695596223588123429873632 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_35 : alphaPart 439 35 = 6538787880723873808985383 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_36 : alphaPart 439 36 = 5707257828794234379411961 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_37 : alphaPart 439 37 = 6190303671903905073524120 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_38 : alphaPart 439 38 = 5385030553727445691698699 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_39 : alphaPart 439 39 = 4872120171000834268628364 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_40 : alphaPart 439 40 = 5952762136425099314205585 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_41 : alphaPart 439 41 = 5412024827615932673864042 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_42 : alphaPart 439 42 = 6268216261586381386947866 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_43 : alphaPart 439 43 = 5144156107677448553287623 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_44 : alphaPart 439 44 = 7609058471590345023045741 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_45 : alphaPart 439 45 = 5011867324049590922453853 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_46 : alphaPart 439 46 = 5907345409507895342357509 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_47 : alphaPart 439 47 = 3547551869392257462598640 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_48 : alphaPart 439 48 = 4958784651837322046674209 := by
  rw [alpha_special_eq_439]
  decide +kernel
theorem alpha_part_439_49 : alphaPart 439 49 = 4194857055449507624651038 := by
  rw [alpha_special_eq_439]
  decide +kernel

def alphaValues439 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5323444636185904269107665 else (if b < 2 then 7205448973043367438276017 else 5707993344050456698850364)) else (if b < 4 then 5311820495351084932870319 else (if b < 5 then 4578315913331700271902855 else 4734971901727120552675185))) else (if b < 9 then (if b < 7 then 5409201250589880818214988 else (if b < 8 then 5755707648023493574204071 else 5752073640527018037477632)) else (if b < 10 then 6696986535239006523249159 else (if b < 11 then 6386457984276048422265494 else 5074155909569622051991620)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6577161531488186630200638 else (if b < 14 then 5744057965402523009466147 else 3539363911251222944809812)) else (if b < 16 then 4711493281241184447946306 else (if b < 17 then 6392815996093413047027620 else 4389243737049692958302684))) else (if b < 21 then (if b < 19 then 6693198475664055472755774 else (if b < 20 then 5280622093187490685764699 else 6507792557202423649142340)) else (if b < 23 then (if b < 22 then 4007708377057023894412259 else 6740777401657156375215175) else (if b < 24 then 5776003111159955039871740 else 4826826783223782321408399))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3861502459256056501736097 else (if b < 27 then 6052480103002493740310594 else 5766159032825539905599862)) else (if b < 29 then 5224453933850037252161957 else (if b < 30 then 6505372850285077303801097 else 3978009688170240290996336))) else (if b < 34 then (if b < 32 then 5224101634970314186963911 else (if b < 33 then 6376097764819490179542716 else 6063700688567609673131002)) else (if b < 35 then 5695596223588123429873632 else (if b < 36 then 6538787880723873808985383 else 5707257828794234379411961)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6190303671903905073524120 else (if b < 39 then 5385030553727445691698699 else 4872120171000834268628364)) else (if b < 41 then 5952762136425099314205585 else (if b < 42 then 5412024827615932673864042 else 6268216261586381386947866))) else (if b < 46 then (if b < 44 then 5144156107677448553287623 else (if b < 45 then 7609058471590345023045741 else 5011867324049590922453853)) else (if b < 48 then (if b < 47 then 5907345409507895342357509 else 3547551869392257462598640) else (if b < 49 then 4958784651837322046674209 else 4194857055449507624651038))))))

theorem alpha_row_439 : alphaRow 439 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 439 380000000000000000000000000 alphaValues439
  · intro b
    fin_cases b
    · exact alpha_part_439_0
    · exact alpha_part_439_1
    · exact alpha_part_439_2
    · exact alpha_part_439_3
    · exact alpha_part_439_4
    · exact alpha_part_439_5
    · exact alpha_part_439_6
    · exact alpha_part_439_7
    · exact alpha_part_439_8
    · exact alpha_part_439_9
    · exact alpha_part_439_10
    · exact alpha_part_439_11
    · exact alpha_part_439_12
    · exact alpha_part_439_13
    · exact alpha_part_439_14
    · exact alpha_part_439_15
    · exact alpha_part_439_16
    · exact alpha_part_439_17
    · exact alpha_part_439_18
    · exact alpha_part_439_19
    · exact alpha_part_439_20
    · exact alpha_part_439_21
    · exact alpha_part_439_22
    · exact alpha_part_439_23
    · exact alpha_part_439_24
    · exact alpha_part_439_25
    · exact alpha_part_439_26
    · exact alpha_part_439_27
    · exact alpha_part_439_28
    · exact alpha_part_439_29
    · exact alpha_part_439_30
    · exact alpha_part_439_31
    · exact alpha_part_439_32
    · exact alpha_part_439_33
    · exact alpha_part_439_34
    · exact alpha_part_439_35
    · exact alpha_part_439_36
    · exact alpha_part_439_37
    · exact alpha_part_439_38
    · exact alpha_part_439_39
    · exact alpha_part_439_40
    · exact alpha_part_439_41
    · exact alpha_part_439_42
    · exact alpha_part_439_43
    · exact alpha_part_439_44
    · exact alpha_part_439_45
    · exact alpha_part_439_46
    · exact alpha_part_439_47
    · exact alpha_part_439_48
    · exact alpha_part_439_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
