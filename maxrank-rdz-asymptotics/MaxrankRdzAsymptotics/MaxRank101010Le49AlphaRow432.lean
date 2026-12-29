module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized432 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1217216496658565294267567 * (r4 col / rDen col % 65536) + 1253586224408928461049041 * (r493 col / rDen col % 65536) + 1215934168577107020065111 * (r982 col / rDen col % 65536))) + (1391851128081325349165921 * (r14 col / rDen col % 65536) + 1039742296930383728816761 * (r503 col / rDen col % 65536) + 1022931390149971346931289 * (r992 col / rDen col % 65536))) + (1118154826897175892271053 * (r24 col / rDen col % 65536) + 1262904131398415792897464 * (r513 col / rDen col % 65536) + 1123780825044777046130200 * (r1002 col / rDen col % 65536))) + (1198722867202114904686888 * (r34 col / rDen col % 65536) + 1196399123305918112997926 * (r523 col / rDen col % 65536) + 1254635491597044048999676 * (r1012 col / rDen col % 65536))) + (1375793215501325561537944 * (r44 col / rDen col % 65536) + 1168799359703057328400438 * (r533 col / rDen col % 65536) + 1160211532664928373425220 * (r1022 col / rDen col % 65536))) + (1206197194404571851338104 * (r54 col / rDen col % 65536) + 1289251171752799709583748 * (r543 col / rDen col % 65536) + 1207283116653282994146382 * (r1032 col / rDen col % 65536))) + (1319194576638729731739674 * (r64 col / rDen col % 65536) + 1159184756671907270610568 * (r553 col / rDen col % 65536) + 1084907845174040673419092 * (r1042 col / rDen col % 65536))) + (1294985835153675168120384 * (r74 col / rDen col % 65536) + 1205615971423311640504768 * (r563 col / rDen col % 65536) + 1206228938128607723094367 * (r1052 col / rDen col % 65536))) + (1189004561441979018634636 * (r84 col / rDen col % 65536) + 1236603297452693152859778 * (r573 col / rDen col % 65536) + 1199903821904023455776806 * (r1062 col / rDen col % 65536))) + (1468455885577571228846091 * (r94 col / rDen col % 65536) + 1466062047183466615373134 * (r583 col / rDen col % 65536) + 1445649248842473785809546 * (r1072 col / rDen col % 65536))) + (1230631405543610129428240 * (r104 col / rDen col % 65536) + 1343024797973130880792384 * (r593 col / rDen col % 65536) + 1238289362007220403616464 * (r1082 col / rDen col % 65536))) + (1138165184505801105171388 * (r114 col / rDen col % 65536) + 1253054294099428990270924 * (r603 col / rDen col % 65536) + 1174705792158241188200912 * (r1092 col / rDen col % 65536))) + (1287744733752809602837574 * (r124 col / rDen col % 65536) + 1329675367142262921910467 * (r613 col / rDen col % 65536) + 1307916841047710580181314 * (r1102 col / rDen col % 65536))) + (1246179307125752456405248 * (r134 col / rDen col % 65536) + 1272955426442072629782700 * (r623 col / rDen col % 65536) + 1326601050660842563334848 * (r1112 col / rDen col % 65536))) + (1074519036132231902278920 * (r144 col / rDen col % 65536) + 1334559440667734559341176 * (r633 col / rDen col % 65536) + 1121661194158595122383676 * (r1122 col / rDen col % 65536))) + (1198590410701625380670998 * (r154 col / rDen col % 65536) + 1223231063578614475659054 * (r643 col / rDen col % 65536) + 1186629654831189875877652 * (r1132 col / rDen col % 65536))) + (1237766920716343228609129 * (r164 col / rDen col % 65536) + 1202600171803193766466100 * (r653 col / rDen col % 65536) + 1194675457495344618375124 * (r1142 col / rDen col % 65536))) + (1240376698144183028136532 * (r174 col / rDen col % 65536) + 1122477475751613848167336 * (r663 col / rDen col % 65536) + 1168895945680025714855986 * (r1152 col / rDen col % 65536))) + (1155125796982539597203881 * (r184 col / rDen col % 65536) + 1221472608713742650085076 * (r673 col / rDen col % 65536) + 1192377240183756770032756 * (r1162 col / rDen col % 65536))) + (1150880759141300932968756 * (r194 col / rDen col % 65536) + 1313695238077010644252176 * (r683 col / rDen col % 65536) + 1055811907256161802213876 * (r1172 col / rDen col % 65536))) + (1197816963134509444653418 * (r204 col / rDen col % 65536) + 1175555410461684020194144 * (r693 col / rDen col % 65536) + 1210678582907854029004912 * (r1182 col / rDen col % 65536))) + (1204807131433632088588584 * (r214 col / rDen col % 65536) + 1175784333492975003820694 * (r703 col / rDen col % 65536) + 1247661539125718579883120 * (r1192 col / rDen col % 65536))) + (1100446036705144023125046 * (r224 col / rDen col % 65536) + 1226429865594296206125356 * (r713 col / rDen col % 65536) + 1175633177578636830610722 * (r1202 col / rDen col % 65536))) + (1005160633816893810844310 * (r234 col / rDen col % 65536) + 1101941881243214180376794 * (r723 col / rDen col % 65536) + 1326607009055674155159023 * (r1212 col / rDen col % 65536))) + (1325257183740417409601608 * (r244 col / rDen col % 65536) + 1248317345270708748357619 * (r733 col / rDen col % 65536) + 1257268032194804646024792 * (r1222 col / rDen col % 65536))) + (1079090684516425832210098 * (r254 col / rDen col % 65536) + 1179599597996420782751917 * (r743 col / rDen col % 65536) + 1230187496642043734215978 * (r1232 col / rDen col % 65536))) + (1134854024107225809173446 * (r264 col / rDen col % 65536) + 1172742557161550373447376 * (r753 col / rDen col % 65536) + 1258408540717050185538016 * (r1242 col / rDen col % 65536))) + (1096932720257250924713252 * (r274 col / rDen col % 65536) + 1275147909020397311782253 * (r763 col / rDen col % 65536) + 1006128762047915898529364 * (r1252 col / rDen col % 65536))) + (1230793271584219386674440 * (r284 col / rDen col % 65536) + 1370620698120118912758256 * (r773 col / rDen col % 65536) + 1244388793040721928822656 * (r1262 col / rDen col % 65536))) + (1235896199753582090600405 * (r294 col / rDen col % 65536) + 1199512618836595310520450 * (r783 col / rDen col % 65536) + 1208134856172973866530922 * (r1272 col / rDen col % 65536))) + (1116725859326620762096936 * (r304 col / rDen col % 65536) + 1347819997426885649077936 * (r793 col / rDen col % 65536) + 1056453462654478828378510 * (r1282 col / rDen col % 65536))) + (1209839781935960769809645 * (r314 col / rDen col % 65536) + 1332668446935795607100508 * (r803 col / rDen col % 65536) + 1209655045712701559737548 * (r1292 col / rDen col % 65536))) + (1348127147722642701932578 * (r324 col / rDen col % 65536) + 1108736855914830931990786 * (r813 col / rDen col % 65536) + 1150378193184758682058756 * (r1302 col / rDen col % 65536))) + (1207393001371570075025476 * (r334 col / rDen col % 65536) + 1171872051162625184498176 * (r823 col / rDen col % 65536) + 1211363997004462634974336 * (r1312 col / rDen col % 65536))) + (1222598963074163106643808 * (r344 col / rDen col % 65536) + 1219217632736167767399424 * (r833 col / rDen col % 65536) + 1211236112108612833275040 * (r1322 col / rDen col % 65536))) + (1351792699746686371496466 * (r354 col / rDen col % 65536) + 1287593806064779604764266 * (r843 col / rDen col % 65536) + 1298048243335185793904597 * (r1332 col / rDen col % 65536))) + (1405763262881192530002788 * (r364 col / rDen col % 65536) + 1339496047183264304126214 * (r853 col / rDen col % 65536) + 1403659338127022859181542 * (r1342 col / rDen col % 65536))) + (1299664979471393140972636 * (r374 col / rDen col % 65536) + 1234194421638421239792373 * (r863 col / rDen col % 65536) + 1251941500469103989584396 * (r1352 col / rDen col % 65536))) + (1214905271611631420831851 * (r384 col / rDen col % 65536) + 1180320270401334351849101 * (r873 col / rDen col % 65536) + 1123484678432732777988295 * (r1362 col / rDen col % 65536))) + (1202479813344941111076443 * (r394 col / rDen col % 65536) + 1265482343705392724418448 * (r883 col / rDen col % 65536) + 1145216677203513749945392 * (r1372 col / rDen col % 65536))) + (1410550522492432695552598 * (r404 col / rDen col % 65536) + 1292301812992895148481330 * (r893 col / rDen col % 65536) + 1369738087871171951082124 * (r1382 col / rDen col % 65536))) + (1154619135004800136839796 * (r414 col / rDen col % 65536) + 1121786751814111120776940 * (r903 col / rDen col % 65536) + 1230105119064525053397671 * (r1392 col / rDen col % 65536))) + (1183832367463752476793651 * (r424 col / rDen col % 65536) + 1176421101663632723093778 * (r913 col / rDen col % 65536) + 1247318288343925558751126 * (r1402 col / rDen col % 65536))) + (1221271585250095629149528 * (r434 col / rDen col % 65536) + 1201174794644269003915116 * (r923 col / rDen col % 65536) + 1159554199352537559288306 * (r1412 col / rDen col % 65536))) + (1497449768348043575782258 * (r444 col / rDen col % 65536) + 1140073324273199958945110 * (r933 col / rDen col % 65536) + 1130786666351398591450483 * (r1422 col / rDen col % 65536))) + (1347490812342058039843261 * (r454 col / rDen col % 65536) + 1375613933213422959921341 * (r943 col / rDen col % 65536) + 1401014550879572732942857 * (r1432 col / rDen col % 65536))) + (1429542523079469144722176 * (r464 col / rDen col % 65536) + 981921795076783270674176 * (r953 col / rDen col % 65536) + 1052103142046245887303028 * (r1442 col / rDen col % 65536))) + (1200989413784208710424780 * (r474 col / rDen col % 65536) + 1222614002372505676083104 * (r963 col / rDen col % 65536) + 1144163669811432141581688 * (r1452 col / rDen col % 65536))) + (1240779597463923916510783 * (r484 col / rDen col % 65536) + 1177532320402133908532464 * (r973 col / rDen col % 65536) + 1155401846387281926945040 * (r1462 col / rDen col % 65536))) : Nat) - 32768 * 179819566818407621738367999 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r493 col / rDen col % 65536) + (r982 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r503 col / rDen col % 65536) + (r992 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r513 col / rDen col % 65536) + (r1002 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r523 col / rDen col % 65536) + (r1012 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r533 col / rDen col % 65536) + (r1022 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r543 col / rDen col % 65536) + (r1032 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r553 col / rDen col % 65536) + (r1042 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r563 col / rDen col % 65536) + (r1052 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r573 col / rDen col % 65536) + (r1062 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r583 col / rDen col % 65536) + (r1072 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r593 col / rDen col % 65536) + (r1082 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r603 col / rDen col % 65536) + (r1092 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r613 col / rDen col % 65536) + (r1102 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r623 col / rDen col % 65536) + (r1112 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r633 col / rDen col % 65536) + (r1122 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r643 col / rDen col % 65536) + (r1132 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r653 col / rDen col % 65536) + (r1142 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r663 col / rDen col % 65536) + (r1152 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r673 col / rDen col % 65536) + (r1162 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r683 col / rDen col % 65536) + (r1172 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r693 col / rDen col % 65536) + (r1182 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r703 col / rDen col % 65536) + (r1192 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r713 col / rDen col % 65536) + (r1202 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r723 col / rDen col % 65536) + (r1212 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r733 col / rDen col % 65536) + (r1222 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r743 col / rDen col % 65536) + (r1232 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r753 col / rDen col % 65536) + (r1242 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r763 col / rDen col % 65536) + (r1252 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r773 col / rDen col % 65536) + (r1262 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r783 col / rDen col % 65536) + (r1272 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r793 col / rDen col % 65536) + (r1282 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r803 col / rDen col % 65536) + (r1292 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r813 col / rDen col % 65536) + (r1302 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r823 col / rDen col % 65536) + (r1312 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r833 col / rDen col % 65536) + (r1322 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r843 col / rDen col % 65536) + (r1332 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r853 col / rDen col % 65536) + (r1342 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r863 col / rDen col % 65536) + (r1352 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r873 col / rDen col % 65536) + (r1362 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r883 col / rDen col % 65536) + (r1372 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r893 col / rDen col % 65536) + (r1382 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r903 col / rDen col % 65536) + (r1392 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r913 col / rDen col % 65536) + (r1402 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r923 col / rDen col % 65536) + (r1412 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r933 col / rDen col % 65536) + (r1422 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r943 col / rDen col % 65536) + (r1432 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r953 col / rDen col % 65536) + (r1442 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r963 col / rDen col % 65536) + (r1452 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r973 col / rDen col % 65536) + (r1462 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_432 (col : Nat) : specialized432 col = jrNat 432 col := by
  rfl

def alphaSpecial432 (b : Nat) : Nat :=
  sumNat (fun j => (specialized432 (20*b+j) - if 432 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_432 (b : Nat) : alphaPart 432 b = alphaSpecial432 b := by
  unfold alphaPart alphaSpecial432
  simp only [specialized_correct_432]

theorem alpha_part_432_0 : alphaPart 432 0 = 5529152534837376646914883 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_1 : alphaPart 432 1 = 5962716373400495772423475 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_2 : alphaPart 432 2 = 4881562781559260089124641 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_3 : alphaPart 432 3 = 5931479304781124535094784 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_4 : alphaPart 432 4 = 4780207000181700818108442 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_5 : alphaPart 432 5 = 4674105352219200507763557 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_6 : alphaPart 432 6 = 6141366143750825623982560 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_7 : alphaPart 432 7 = 3835380216958449471147993 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_8 : alphaPart 432 8 = 5175097815068308933597634 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_9 : alphaPart 432 9 = 6635836018061458129303945 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_10 : alphaPart 432 10 = 4787633659771329401403794 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_11 : alphaPart 432 11 = 5641668266107132949236365 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_12 : alphaPart 432 12 = 6968678746561352323256532 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_13 : alphaPart 432 13 = 6906877662727929663000477 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_14 : alphaPart 432 14 = 5816712989603006812867629 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_15 : alphaPart 432 15 = 4037059728479067163558823 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_16 : alphaPart 432 16 = 5147517473511952325034475 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_17 : alphaPart 432 17 = 6862098287340623666197104 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_18 : alphaPart 432 18 = 5446660583340590498934517 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_19 : alphaPart 432 19 = 5668384589858312397971882 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_20 : alphaPart 432 20 = 4665787634248969846293466 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_21 : alphaPart 432 21 = 5529087857334400911922562 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_22 : alphaPart 432 22 = 4747992244242129834104052 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_23 : alphaPart 432 23 = 6110952990384387480449028 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_24 : alphaPart 432 24 = 4425706706686375154184602 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_25 : alphaPart 432 25 = 4992697779950928824993301 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_26 : alphaPart 432 26 = 5261646222155397240955899 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_27 : alphaPart 432 27 = 5341430215918948366596648 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_28 : alphaPart 432 28 = 5984574253899394923407682 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_29 : alphaPart 432 29 = 4749828741270240915931494 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_30 : alphaPart 432 30 = 5591186840586670212680198 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_31 : alphaPart 432 31 = 4424677686723561736974613 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_32 : alphaPart 432 32 = 5712947639283644159860152 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_33 : alphaPart 432 33 = 3787723802982191385609878 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_34 : alphaPart 432 34 = 4245386343213737521024701 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_35 : alphaPart 432 35 = 6332808643007444101216363 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_36 : alphaPart 432 36 = 6505693940726773131649821 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_37 : alphaPart 432 37 = 7068765238695460045470350 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_38 : alphaPart 432 38 = 4797503100184890057432449 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_39 : alphaPart 432 39 = 5937638373391380490926208 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_40 : alphaPart 432 40 = 6270696109451349946627199 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_41 : alphaPart 432 41 = 4337779837867226766986215 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_42 : alphaPart 432 42 = 5037301821321453173350584 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_43 : alphaPart 432 43 = 4553493323790590981895804 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_44 : alphaPart 432 44 = 4012600234527478435470621 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_45 : alphaPart 432 45 = 5167180085889089358957290 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_46 : alphaPart 432 46 = 6240917395470509659534712 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_47 : alphaPart 432 47 = 5613480186018151325399993 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_48 : alphaPart 432 48 = 7940687649859338741261591 := by
  rw [alpha_special_eq_432]
  decide +kernel
theorem alpha_part_432_49 : alphaPart 432 49 = 6156894739847277492490121 := by
  rw [alpha_special_eq_432]
  decide +kernel

def alphaValues432 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5529152534837376646914883 else (if b < 2 then 5962716373400495772423475 else 4881562781559260089124641)) else (if b < 4 then 5931479304781124535094784 else (if b < 5 then 4780207000181700818108442 else 4674105352219200507763557))) else (if b < 9 then (if b < 7 then 6141366143750825623982560 else (if b < 8 then 3835380216958449471147993 else 5175097815068308933597634)) else (if b < 10 then 6635836018061458129303945 else (if b < 11 then 4787633659771329401403794 else 5641668266107132949236365)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6968678746561352323256532 else (if b < 14 then 6906877662727929663000477 else 5816712989603006812867629)) else (if b < 16 then 4037059728479067163558823 else (if b < 17 then 5147517473511952325034475 else 6862098287340623666197104))) else (if b < 21 then (if b < 19 then 5446660583340590498934517 else (if b < 20 then 5668384589858312397971882 else 4665787634248969846293466)) else (if b < 23 then (if b < 22 then 5529087857334400911922562 else 4747992244242129834104052) else (if b < 24 then 6110952990384387480449028 else 4425706706686375154184602))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4992697779950928824993301 else (if b < 27 then 5261646222155397240955899 else 5341430215918948366596648)) else (if b < 29 then 5984574253899394923407682 else (if b < 30 then 4749828741270240915931494 else 5591186840586670212680198))) else (if b < 34 then (if b < 32 then 4424677686723561736974613 else (if b < 33 then 5712947639283644159860152 else 3787723802982191385609878)) else (if b < 35 then 4245386343213737521024701 else (if b < 36 then 6332808643007444101216363 else 6505693940726773131649821)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7068765238695460045470350 else (if b < 39 then 4797503100184890057432449 else 5937638373391380490926208)) else (if b < 41 then 6270696109451349946627199 else (if b < 42 then 4337779837867226766986215 else 5037301821321453173350584))) else (if b < 46 then (if b < 44 then 4553493323790590981895804 else (if b < 45 then 4012600234527478435470621 else 5167180085889089358957290)) else (if b < 48 then (if b < 47 then 6240917395470509659534712 else 5613480186018151325399993) else (if b < 49 then 7940687649859338741261591 else 6156894739847277492490121))))))

theorem alpha_row_432 : alphaRow 432 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 432 380000000000000000000000000 alphaValues432
  · intro b
    fin_cases b
    · exact alpha_part_432_0
    · exact alpha_part_432_1
    · exact alpha_part_432_2
    · exact alpha_part_432_3
    · exact alpha_part_432_4
    · exact alpha_part_432_5
    · exact alpha_part_432_6
    · exact alpha_part_432_7
    · exact alpha_part_432_8
    · exact alpha_part_432_9
    · exact alpha_part_432_10
    · exact alpha_part_432_11
    · exact alpha_part_432_12
    · exact alpha_part_432_13
    · exact alpha_part_432_14
    · exact alpha_part_432_15
    · exact alpha_part_432_16
    · exact alpha_part_432_17
    · exact alpha_part_432_18
    · exact alpha_part_432_19
    · exact alpha_part_432_20
    · exact alpha_part_432_21
    · exact alpha_part_432_22
    · exact alpha_part_432_23
    · exact alpha_part_432_24
    · exact alpha_part_432_25
    · exact alpha_part_432_26
    · exact alpha_part_432_27
    · exact alpha_part_432_28
    · exact alpha_part_432_29
    · exact alpha_part_432_30
    · exact alpha_part_432_31
    · exact alpha_part_432_32
    · exact alpha_part_432_33
    · exact alpha_part_432_34
    · exact alpha_part_432_35
    · exact alpha_part_432_36
    · exact alpha_part_432_37
    · exact alpha_part_432_38
    · exact alpha_part_432_39
    · exact alpha_part_432_40
    · exact alpha_part_432_41
    · exact alpha_part_432_42
    · exact alpha_part_432_43
    · exact alpha_part_432_44
    · exact alpha_part_432_45
    · exact alpha_part_432_46
    · exact alpha_part_432_47
    · exact alpha_part_432_48
    · exact alpha_part_432_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
