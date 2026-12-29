module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized434 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1198161845778221915752690 * (r4 col / rDen col % 65536) + 1150942204261911926991886 * (r493 col / rDen col % 65536) + 1215934168577107020065111 * (r984 col / rDen col % 65536))) + (932642536989099790731372 * (r14 col / rDen col % 65536) + 1464454042609885807368844 * (r503 col / rDen col % 65536) + 1022931390149971346931289 * (r994 col / rDen col % 65536))) + (1265375352954503778751699 * (r24 col / rDen col % 65536) + 1175357270682332133212488 * (r513 col / rDen col % 65536) + 1123780825044777046130200 * (r1004 col / rDen col % 65536))) + (1181906860183379065523920 * (r34 col / rDen col % 65536) + 1175753235279380880069676 * (r523 col / rDen col % 65536) + 1254635491597044048999676 * (r1014 col / rDen col % 65536))) + (1289420453276864621558140 * (r44 col / rDen col % 65536) + 1189569343931761138791527 * (r533 col / rDen col % 65536) + 1160211532664928373425220 * (r1024 col / rDen col % 65536))) + (1210078678255379123612890 * (r54 col / rDen col % 65536) + 1174987931793887809163587 * (r543 col / rDen col % 65536) + 1207283116653282994146382 * (r1034 col / rDen col % 65536))) + (1419187312603080109144505 * (r64 col / rDen col % 65536) + 1114079097483868605728692 * (r553 col / rDen col % 65536) + 1084907845174040673419092 * (r1044 col / rDen col % 65536))) + (1104365092968658814139624 * (r74 col / rDen col % 65536) + 1212947200854271099669528 * (r563 col / rDen col % 65536) + 1206228938128607723094367 * (r1054 col / rDen col % 65536))) + (1240835229763940697315706 * (r84 col / rDen col % 65536) + 1164592676367393516077087 * (r573 col / rDen col % 65536) + 1199903821904023455776806 * (r1064 col / rDen col % 65536))) + (1295199305581505290567316 * (r94 col / rDen col % 65536) + 1294403541197388642514504 * (r583 col / rDen col % 65536) + 1445649248842473785809546 * (r1074 col / rDen col % 65536))) + (1249075661778358421743336 * (r104 col / rDen col % 65536) + 1456975000734521705425696 * (r593 col / rDen col % 65536) + 1238289362007220403616464 * (r1084 col / rDen col % 65536))) + (1205238463741718825013224 * (r114 col / rDen col % 65536) + 1211225366379632709264968 * (r603 col / rDen col % 65536) + 1174705792158241188200912 * (r1094 col / rDen col % 65536))) + (1269739450971071261042968 * (r124 col / rDen col % 65536) + 1302091508968443752873740 * (r613 col / rDen col % 65536) + 1307916841047710580181314 * (r1104 col / rDen col % 65536))) + (1250277262752803013697408 * (r134 col / rDen col % 65536) + 1279998806944851361112170 * (r623 col / rDen col % 65536) + 1326601050660842563334848 * (r1114 col / rDen col % 65536))) + (1239593216023164760481326 * (r144 col / rDen col % 65536) + 1180260182663500750237426 * (r633 col / rDen col % 65536) + 1121661194158595122383676 * (r1124 col / rDen col % 65536))) + (1258231080764936533743772 * (r154 col / rDen col % 65536) + 1140682386248801746967180 * (r643 col / rDen col % 65536) + 1186629654831189875877652 * (r1134 col / rDen col % 65536))) + (1248753218497382685843256 * (r164 col / rDen col % 65536) + 1200190574115875242270816 * (r653 col / rDen col % 65536) + 1194675457495344618375124 * (r1144 col / rDen col % 65536))) + (1234940906243925299712922 * (r174 col / rDen col % 65536) + 1137418718391933174125236 * (r663 col / rDen col % 65536) + 1168895945680025714855986 * (r1154 col / rDen col % 65536))) + (1260400545237015966515611 * (r184 col / rDen col % 65536) + 1196921316740431492148476 * (r673 col / rDen col % 65536) + 1192377240183756770032756 * (r1164 col / rDen col % 65536))) + (1127676350981709308718709 * (r194 col / rDen col % 65536) + 1355578428977660188378276 * (r683 col / rDen col % 65536) + 1055811907256161802213876 * (r1174 col / rDen col % 65536))) + (1216721530263300701068579 * (r204 col / rDen col % 65536) + 1232343716357619276334288 * (r693 col / rDen col % 65536) + 1210678582907854029004912 * (r1184 col / rDen col % 65536))) + (1214486897733574187452696 * (r214 col / rDen col % 65536) + 1253673658052797459152346 * (r703 col / rDen col % 65536) + 1247661539125718579883120 * (r1194 col / rDen col % 65536))) + (1000506824719766110663844 * (r224 col / rDen col % 65536) + 1242555824873025443715528 * (r713 col / rDen col % 65536) + 1175633177578636830610722 * (r1204 col / rDen col % 65536))) + (1258510437957815929480617 * (r234 col / rDen col % 65536) + 1234959500158386625787583 * (r723 col / rDen col % 65536) + 1326607009055674155159023 * (r1214 col / rDen col % 65536))) + (1254367685790242360042864 * (r244 col / rDen col % 65536) + 1224313109626815925275738 * (r733 col / rDen col % 65536) + 1257268032194804646024792 * (r1224 col / rDen col % 65536))) + (1311173505568319096796046 * (r254 col / rDen col % 65536) + 1232020787675153630407411 * (r743 col / rDen col % 65536) + 1230187496642043734215978 * (r1234 col / rDen col % 65536))) + (1090085028097545971075182 * (r264 col / rDen col % 65536) + 1150873391964695144795536 * (r753 col / rDen col % 65536) + 1258408540717050185538016 * (r1244 col / rDen col % 65536))) + (1581304495626106716163336 * (r274 col / rDen col % 65536) + 988736414042927582684746 * (r763 col / rDen col % 65536) + 1006128762047915898529364 * (r1254 col / rDen col % 65536))) + (1253474583569636074863352 * (r284 col / rDen col % 65536) + 1538333515824128088890896 * (r773 col / rDen col % 65536) + 1244388793040721928822656 * (r1264 col / rDen col % 65536))) + (1196537139555917252796322 * (r294 col / rDen col % 65536) + 1213249716132463244985652 * (r783 col / rDen col % 65536) + 1208134856172973866530922 * (r1274 col / rDen col % 65536))) + (1105501970527931372289286 * (r304 col / rDen col % 65536) + 1364728169639546717274036 * (r793 col / rDen col % 65536) + 1056453462654478828378510 * (r1284 col / rDen col % 65536))) + (1208542654527821311168753 * (r314 col / rDen col % 65536) + 1157048566654935665345932 * (r803 col / rDen col % 65536) + 1209655045712701559737548 * (r1294 col / rDen col % 65536))) + (1342267582043491920243160 * (r324 col / rDen col % 65536) + 1112954228127468788830296 * (r813 col / rDen col % 65536) + 1150378193184758682058756 * (r1304 col / rDen col % 65536))) + (1206986341030086785761759 * (r334 col / rDen col % 65536) + 1162041597878182055245696 * (r823 col / rDen col % 65536) + 1211363997004462634974336 * (r1314 col / rDen col % 65536))) + (1206713876972608877185357 * (r344 col / rDen col % 65536) + 1207260884234216570352160 * (r833 col / rDen col % 65536) + 1211236112108612833275040 * (r1324 col / rDen col % 65536))) + (1034103321569334976793593 * (r354 col / rDen col % 65536) + 1112661843704353096754533 * (r843 col / rDen col % 65536) + 1298048243335185793904597 * (r1334 col / rDen col % 65536))) + (1035631630059001297348126 * (r364 col / rDen col % 65536) + 1093972783286280518426101 * (r853 col / rDen col % 65536) + 1403659338127022859181542 * (r1344 col / rDen col % 65536))) + (1113752719171576257542656 * (r374 col / rDen col % 65536) + 1182422475278378691978112 * (r863 col / rDen col % 65536) + 1251941500469103989584396 * (r1354 col / rDen col % 65536))) + (1166148705289209336007549 * (r384 col / rDen col % 65536) + 1413570467594412347174859 * (r873 col / rDen col % 65536) + 1123484678432732777988295 * (r1364 col / rDen col % 65536))) + (1229385290649072214716028 * (r394 col / rDen col % 65536) + 1029416753375425494591808 * (r883 col / rDen col % 65536) + 1145216677203513749945392 * (r1374 col / rDen col % 65536))) + (1471691800465596994972686 * (r404 col / rDen col % 65536) + 1317584998607897800862746 * (r893 col / rDen col % 65536) + 1369738087871171951082124 * (r1384 col / rDen col % 65536))) + (1208303991741048090845391 * (r414 col / rDen col % 65536) + 1207928051077928134205049 * (r903 col / rDen col % 65536) + 1230105119064525053397671 * (r1394 col / rDen col % 65536))) + (1227199278124090084985426 * (r424 col / rDen col % 65536) + 1232596281983375480001836 * (r913 col / rDen col % 65536) + 1247318288343925558751126 * (r1404 col / rDen col % 65536))) + (1107835690725591307610984 * (r434 col / rDen col % 65536) + 1272393095473560218312436 * (r923 col / rDen col % 65536) + 1159554199352537559288306 * (r1414 col / rDen col % 65536))) + (1315216478282265943623157 * (r444 col / rDen col % 65536) + 1183560933570064406659423 * (r933 col / rDen col % 65536) + 1130786666351398591450483 * (r1424 col / rDen col % 65536))) + (1339783613025099728033230 * (r454 col / rDen col % 65536) + 1366342482394666574467022 * (r943 col / rDen col % 65536) + 1401014550879572732942857 * (r1434 col / rDen col % 65536))) + (1240713944914672077450790 * (r464 col / rDen col % 65536) + 1176217360725100487317198 * (r953 col / rDen col % 65536) + 1052103142046245887303028 * (r1444 col / rDen col % 65536))) + (1135714341832382902144625 * (r474 col / rDen col % 65536) + 1335196087198023388881144 * (r963 col / rDen col % 65536) + 1144163669811432141581688 * (r1454 col / rDen col % 65536))) + (1148460151519403829662084 * (r484 col / rDen col % 65536) + 1268517774851815734211648 * (r973 col / rDen col % 65536) + 1155401846387281926945040 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 178793874073730011340671971 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_434 (col : Nat) : specialized434 col = jrNat 434 col := by
  rfl

def alphaSpecial434 (b : Nat) : Nat :=
  sumNat (fun j => (specialized434 (20*b+j) - if 434 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_434 (b : Nat) : alphaPart 434 b = alphaSpecial434 b := by
  unfold alphaPart alphaSpecial434
  simp only [specialized_correct_434]

theorem alpha_part_434_0 : alphaPart 434 0 = 6078761843634700168316118 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_1 : alphaPart 434 1 = 6440803335712396922174439 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_2 : alphaPart 434 2 = 4028639579713949356674164 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_3 : alphaPart 434 3 = 7928824978797053931824618 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_4 : alphaPart 434 4 = 6819999741788134280499351 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_5 : alphaPart 434 5 = 4524762692638617570952125 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_6 : alphaPart 434 6 = 6568012960792125652286629 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_7 : alphaPart 434 7 = 5794036759791670565788339 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_8 : alphaPart 434 8 = 4939375908599047697086276 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_9 : alphaPart 434 9 = 6090836439250322925590194 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_10 : alphaPart 434 10 = 5404567236668996379446937 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_11 : alphaPart 434 11 = 4205253403385579449827742 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_12 : alphaPart 434 12 = 6609821901535491936555991 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_13 : alphaPart 434 13 = 4728199565548568941567715 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_14 : alphaPart 434 14 = 5129626737808622090357827 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_15 : alphaPart 434 15 = 6546120429776684385887303 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_16 : alphaPart 434 16 = 4640337812158563896920950 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_17 : alphaPart 434 17 = 7133446939775003415525261 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_18 : alphaPart 434 18 = 3755232639146683212308865 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_19 : alphaPart 434 19 = 5429984837710420157519946 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_20 : alphaPart 434 20 = 4991752394517115036281638 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_21 : alphaPart 434 21 = 5459785629846869027482091 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_22 : alphaPart 434 22 = 6014570567125975440647083 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_23 : alphaPart 434 23 = 6269993836507003622271472 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_24 : alphaPart 434 24 = 5002608313465866092962322 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_25 : alphaPart 434 25 = 5478658708211359177147124 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_26 : alphaPart 434 26 = 4463933514555265365590154 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_27 : alphaPart 434 27 = 5040182785951868667305189 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_28 : alphaPart 434 28 = 6126089768810158399781688 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_29 : alphaPart 434 29 = 5105102759959560883959787 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_30 : alphaPart 434 30 = 7855456272471788287078678 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_31 : alphaPart 434 31 = 4944611140871385040212841 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_32 : alphaPart 434 32 = 6039971472624738185778074 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_33 : alphaPart 434 33 = 6815916056144146091233496 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_34 : alphaPart 434 34 = 5360268467034206570597588 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_35 : alphaPart 434 35 = 7626368549789842784175147 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_36 : alphaPart 434 36 = 5305184021022661715541851 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_37 : alphaPart 434 37 = 6477161316217841216389638 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_38 : alphaPart 434 38 = 5794339366877565152297647 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_39 : alphaPart 434 39 = 4541021947556307077112575 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_40 : alphaPart 434 40 = 6277866308039437484962627 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_41 : alphaPart 434 41 = 4442227007105990273362575 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_42 : alphaPart 434 42 = 4924911358636471105112971 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_43 : alphaPart 434 43 = 5919169609828072870300602 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_44 : alphaPart 434 44 = 4371213164820331097592360 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_45 : alphaPart 434 45 = 6601079869170769685636582 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_46 : alphaPart 434 46 = 6571157562274699210017833 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_47 : alphaPart 434 47 = 6119771258495490388727696 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_48 : alphaPart 434 48 = 3830621925816155399559712 := by
  rw [alpha_special_eq_434]
  decide +kernel
theorem alpha_part_434_49 : alphaPart 434 49 = 4398632039648741625540976 := by
  rw [alpha_special_eq_434]
  decide +kernel

def alphaValues434 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6078761843634700168316118 else (if b < 2 then 6440803335712396922174439 else 4028639579713949356674164)) else (if b < 4 then 7928824978797053931824618 else (if b < 5 then 6819999741788134280499351 else 4524762692638617570952125))) else (if b < 9 then (if b < 7 then 6568012960792125652286629 else (if b < 8 then 5794036759791670565788339 else 4939375908599047697086276)) else (if b < 10 then 6090836439250322925590194 else (if b < 11 then 5404567236668996379446937 else 4205253403385579449827742)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6609821901535491936555991 else (if b < 14 then 4728199565548568941567715 else 5129626737808622090357827)) else (if b < 16 then 6546120429776684385887303 else (if b < 17 then 4640337812158563896920950 else 7133446939775003415525261))) else (if b < 21 then (if b < 19 then 3755232639146683212308865 else (if b < 20 then 5429984837710420157519946 else 4991752394517115036281638)) else (if b < 23 then (if b < 22 then 5459785629846869027482091 else 6014570567125975440647083) else (if b < 24 then 6269993836507003622271472 else 5002608313465866092962322))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5478658708211359177147124 else (if b < 27 then 4463933514555265365590154 else 5040182785951868667305189)) else (if b < 29 then 6126089768810158399781688 else (if b < 30 then 5105102759959560883959787 else 7855456272471788287078678))) else (if b < 34 then (if b < 32 then 4944611140871385040212841 else (if b < 33 then 6039971472624738185778074 else 6815916056144146091233496)) else (if b < 35 then 5360268467034206570597588 else (if b < 36 then 7626368549789842784175147 else 5305184021022661715541851)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6477161316217841216389638 else (if b < 39 then 5794339366877565152297647 else 4541021947556307077112575)) else (if b < 41 then 6277866308039437484962627 else (if b < 42 then 4442227007105990273362575 else 4924911358636471105112971))) else (if b < 46 then (if b < 44 then 5919169609828072870300602 else (if b < 45 then 4371213164820331097592360 else 6601079869170769685636582)) else (if b < 48 then (if b < 47 then 6571157562274699210017833 else 6119771258495490388727696) else (if b < 49 then 3830621925816155399559712 else 4398632039648741625540976))))))

theorem alpha_row_434 : alphaRow 434 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 434 380000000000000000000000000 alphaValues434
  · intro b
    fin_cases b
    · exact alpha_part_434_0
    · exact alpha_part_434_1
    · exact alpha_part_434_2
    · exact alpha_part_434_3
    · exact alpha_part_434_4
    · exact alpha_part_434_5
    · exact alpha_part_434_6
    · exact alpha_part_434_7
    · exact alpha_part_434_8
    · exact alpha_part_434_9
    · exact alpha_part_434_10
    · exact alpha_part_434_11
    · exact alpha_part_434_12
    · exact alpha_part_434_13
    · exact alpha_part_434_14
    · exact alpha_part_434_15
    · exact alpha_part_434_16
    · exact alpha_part_434_17
    · exact alpha_part_434_18
    · exact alpha_part_434_19
    · exact alpha_part_434_20
    · exact alpha_part_434_21
    · exact alpha_part_434_22
    · exact alpha_part_434_23
    · exact alpha_part_434_24
    · exact alpha_part_434_25
    · exact alpha_part_434_26
    · exact alpha_part_434_27
    · exact alpha_part_434_28
    · exact alpha_part_434_29
    · exact alpha_part_434_30
    · exact alpha_part_434_31
    · exact alpha_part_434_32
    · exact alpha_part_434_33
    · exact alpha_part_434_34
    · exact alpha_part_434_35
    · exact alpha_part_434_36
    · exact alpha_part_434_37
    · exact alpha_part_434_38
    · exact alpha_part_434_39
    · exact alpha_part_434_40
    · exact alpha_part_434_41
    · exact alpha_part_434_42
    · exact alpha_part_434_43
    · exact alpha_part_434_44
    · exact alpha_part_434_45
    · exact alpha_part_434_46
    · exact alpha_part_434_47
    · exact alpha_part_434_48
    · exact alpha_part_434_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
