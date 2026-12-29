module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized713 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1241798433816913023062572 * (r7 col / rDen col % 65536) + 1239899181565738647299092 * (r491 col / rDen col % 65536) + 1340131824096675042316540 * (r983 col / rDen col % 65536))) + (1204661900857469491917613 * (r17 col / rDen col % 65536) + 1214352717945203452677370 * (r501 col / rDen col % 65536) + 1192625449618627123809474 * (r993 col / rDen col % 65536))) + (1243192528712825498680924 * (r27 col / rDen col % 65536) + 1416205622642598410591632 * (r511 col / rDen col % 65536) + 1234101961522844757647164 * (r1003 col / rDen col % 65536))) + (1166385184832944340374713 * (r37 col / rDen col % 65536) + 1246310179031966950110092 * (r521 col / rDen col % 65536) + 1165938362356579485847404 * (r1013 col / rDen col % 65536))) + (1236419078817560586363351 * (r47 col / rDen col % 65536) + 1192545577544885737846751 * (r531 col / rDen col % 65536) + 1065896724037740006584745 * (r1023 col / rDen col % 65536))) + (1366597101622957081136725 * (r57 col / rDen col % 65536) + 1067592177028015939613611 * (r541 col / rDen col % 65536) + 1117853768177660110478311 * (r1033 col / rDen col % 65536))) + (1227018483736235525068304 * (r67 col / rDen col % 65536) + 1094226466733624140007137 * (r551 col / rDen col % 65536) + 1180630516441819610458384 * (r1043 col / rDen col % 65536))) + (1496590704368613802235116 * (r77 col / rDen col % 65536) + 1156837929829364239159686 * (r561 col / rDen col % 65536) + 1167715347229497476150152 * (r1053 col / rDen col % 65536))) + (1194728161596242012829890 * (r87 col / rDen col % 65536) + 1222915608354069260824224 * (r571 col / rDen col % 65536) + 1077920756484856586002128 * (r1063 col / rDen col % 65536))) + (1326253736958452914958950 * (r97 col / rDen col % 65536) + 1210767615301680078536740 * (r581 col / rDen col % 65536) + 1217485750460006156464390 * (r1073 col / rDen col % 65536))) + (1197935645779608185952706 * (r107 col / rDen col % 65536) + 1216757054860460569765921 * (r591 col / rDen col % 65536) + 1207521926627755973256850 * (r1083 col / rDen col % 65536))) + (1262079035560842081371394 * (r117 col / rDen col % 65536) + 1194248238987871960812954 * (r601 col / rDen col % 65536) + 1200765594309208247835092 * (r1093 col / rDen col % 65536))) + (1270644621648741157540966 * (r127 col / rDen col % 65536) + 1207031280167614959628556 * (r611 col / rDen col % 65536) + 1207781479778061980837554 * (r1103 col / rDen col % 65536))) + (1258478111650249851375956 * (r137 col / rDen col % 65536) + 1451627031711811714201362 * (r621 col / rDen col % 65536) + 1230073131903522875117946 * (r1113 col / rDen col % 65536))) + (1291250524109236569823153 * (r147 col / rDen col % 65536) + 1344323648775142778436211 * (r631 col / rDen col % 65536) + 1660027958916636752652331 * (r1123 col / rDen col % 65536))) + (1260260586293242488676822 * (r157 col / rDen col % 65536) + 1243627009582733250305060 * (r641 col / rDen col % 65536) + 1216587318762921572957590 * (r1133 col / rDen col % 65536))) + (1220112780523765093346488 * (r167 col / rDen col % 65536) + 1200520305921638662315480 * (r651 col / rDen col % 65536) + 1168059945864855939136629 * (r1143 col / rDen col % 65536))) + (1224311380746854435565318 * (r177 col / rDen col % 65536) + 1221508380515382146418344 * (r661 col / rDen col % 65536) + 1211362385798245721199132 * (r1153 col / rDen col % 65536))) + (1207483834606674963634021 * (r187 col / rDen col % 65536) + 1226140226935392307563733 * (r671 col / rDen col % 65536) + 1199554419444180814606441 * (r1163 col / rDen col % 65536))) + (1216447922147615057378782 * (r197 col / rDen col % 65536) + 1182668601671365725209164 * (r681 col / rDen col % 65536) + 1163149955210916846996904 * (r1173 col / rDen col % 65536))) + (1223073486231346229175249 * (r207 col / rDen col % 65536) + 1199125606216603023035633 * (r691 col / rDen col % 65536) + 1206900265628663316644817 * (r1183 col / rDen col % 65536))) + (1111191076643085757478534 * (r217 col / rDen col % 65536) + 1239568880212384936063752 * (r701 col / rDen col % 65536) + 1128794133585834871959948 * (r1193 col / rDen col % 65536))) + (1229473035501325785873196 * (r227 col / rDen col % 65536) + 1169959581439649649136016 * (r711 col / rDen col % 65536) + 1099436212922649236796976 * (r1203 col / rDen col % 65536))) + (1258485313595691692787736 * (r237 col / rDen col % 65536) + 1074207996103471705275454 * (r721 col / rDen col % 65536) + 975233245957809279603796 * (r1213 col / rDen col % 65536))) + (1274276454717743973862717 * (r247 col / rDen col % 65536) + 1265503909633104578361789 * (r731 col / rDen col % 65536) + 1347637189132853024479609 * (r1223 col / rDen col % 65536))) + (864217885371992854248423 * (r257 col / rDen col % 65536) + 1112570122091681627338840 * (r741 col / rDen col % 65536) + 1275428257768797158459944 * (r1233 col / rDen col % 65536))) + (1110830764932055783594741 * (r267 col / rDen col % 65536) + 1196947204413965356807631 * (r751 col / rDen col % 65536) + 1252824144748562897638123 * (r1243 col / rDen col % 65536))) + (1153338663093321885016063 * (r277 col / rDen col % 65536) + 1180745469403604832226969 * (r761 col / rDen col % 65536) + 1231077574384878822354847 * (r1253 col / rDen col % 65536))) + (1174235204534756041222198 * (r287 col / rDen col % 65536) + 1197728591815726155064642 * (r771 col / rDen col % 65536) + 1214743780891036549528579 * (r1263 col / rDen col % 65536))) + (1172737060529406616738136 * (r297 col / rDen col % 65536) + 1140125432792782870285312 * (r781 col / rDen col % 65536) + 1222388126968094415855616 * (r1273 col / rDen col % 65536))) + (1218506497006061247028256 * (r307 col / rDen col % 65536) + 1176606224130394635120896 * (r791 col / rDen col % 65536) + 1172952992531143750536776 * (r1283 col / rDen col % 65536))) + (1445945436950904780127048 * (r317 col / rDen col % 65536) + 1018897721626660666959004 * (r801 col / rDen col % 65536) + 1056121517905015173197422 * (r1293 col / rDen col % 65536))) + (1177684024568104248721189 * (r327 col / rDen col % 65536) + 1245526135238195670185395 * (r811 col / rDen col % 65536) + 1035236793880048679240879 * (r1303 col / rDen col % 65536))) + (1199810143729893843159101 * (r337 col / rDen col % 65536) + 1236384610199012053366357 * (r821 col / rDen col % 65536) + 1187467744519665721857001 * (r1313 col / rDen col % 65536))) + (1193338219101331424529808 * (r347 col / rDen col % 65536) + 1226017260987430623734080 * (r831 col / rDen col % 65536) + 1175204786620053488945984 * (r1323 col / rDen col % 65536))) + (1276965516138144818338756 * (r357 col / rDen col % 65536) + 1168003747450277883459496 * (r841 col / rDen col % 65536) + 1173245893268724481933472 * (r1333 col / rDen col % 65536))) + (1237625177643466171036044 * (r367 col / rDen col % 65536) + 1219031129517556799019546 * (r851 col / rDen col % 65536) + 1248965749849289893989086 * (r1343 col / rDen col % 65536))) + (1206557314891078151996712 * (r377 col / rDen col % 65536) + 1231171709143703363611132 * (r861 col / rDen col % 65536) + 1198334883972220757080672 * (r1353 col / rDen col % 65536))) + (1175804422089091191403944 * (r387 col / rDen col % 65536) + 1237403030682321223421504 * (r871 col / rDen col % 65536) + 1151770046433892491835560 * (r1363 col / rDen col % 65536))) + (1236282698412606261285761 * (r397 col / rDen col % 65536) + 1194983309562961772777046 * (r881 col / rDen col % 65536) + 1190807605676975725080534 * (r1373 col / rDen col % 65536))) + (1237558480315977093405506 * (r407 col / rDen col % 65536) + 1418837446152052989459904 * (r891 col / rDen col % 65536) + 1245693020715107066266336 * (r1383 col / rDen col % 65536))) + (1160201043525862234012648 * (r417 col / rDen col % 65536) + 1071984773966326755027964 * (r901 col / rDen col % 65536) + 1372271147334887586244582 * (r1393 col / rDen col % 65536))) + (1168549729965589421746060 * (r427 col / rDen col % 65536) + 1200937575711826335699508 * (r911 col / rDen col % 65536) + 1254277029160054494256639 * (r1403 col / rDen col % 65536))) + (1118678246854674440937801 * (r437 col / rDen col % 65536) + 1088668767250467169925355 * (r921 col / rDen col % 65536) + 1281724141313289467669051 * (r1413 col / rDen col % 65536))) + (1236925867703122148645902 * (r447 col / rDen col % 65536) + 1182499210162704957609094 * (r931 col / rDen col % 65536) + 1025239702211686765120909 * (r1423 col / rDen col % 65536))) + (1312364779872825260102588 * (r457 col / rDen col % 65536) + 1211181535476704010274364 * (r941 col / rDen col % 65536) + 1214146377069144833082500 * (r1433 col / rDen col % 65536))) + (1304173638741593131985307 * (r467 col / rDen col % 65536) + 1224542955388320755666094 * (r951 col / rDen col % 65536) + 1262983379457128157029594 * (r1443 col / rDen col % 65536))) + (1154837179175000244164306 * (r477 col / rDen col % 65536) + 1317922338588086470822506 * (r961 col / rDen col % 65536) + 1193300976054002273709837 * (r1453 col / rDen col % 65536))) + (1238715383298552953730849 * (r487 col / rDen col % 65536) + 1028956342693540748202148 * (r971 col / rDen col % 65536) + 1195457080797987895031620 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177826024354481841752694764 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r7 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r17 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r27 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r37 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r47 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r57 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r67 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r77 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r87 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r97 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r107 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r117 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r127 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r137 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r147 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r157 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r167 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r177 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r187 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r197 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r207 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r217 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r227 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r237 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r247 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r257 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r267 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r277 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r287 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r297 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r307 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r317 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r327 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r337 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r347 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r357 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r367 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r377 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r387 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r397 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r407 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r417 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r427 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r437 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r447 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r457 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r467 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r477 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r487 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_713 (col : Nat) : specialized713 col = jrNat 713 col := by
  rfl

def alphaSpecial713 (b : Nat) : Nat :=
  sumNat (fun j => (specialized713 (20*b+j) - if 713 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_713 (b : Nat) : alphaPart 713 b = alphaSpecial713 b := by
  unfold alphaPart alphaSpecial713
  simp only [specialized_correct_713]

theorem alpha_part_713_0 : alphaPart 713 0 = 5764363734109632568540100 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_1 : alphaPart 713 1 = 5876139540288882827220536 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_2 : alphaPart 713 2 = 4870115224127457755602730 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_3 : alphaPart 713 3 = 5531814338554656034963628 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_4 : alphaPart 713 4 = 4613016993798742928547757 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_5 : alphaPart 713 5 = 4642862601320963792224202 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_6 : alphaPart 713 6 = 4526928762306913231054677 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_7 : alphaPart 713 7 = 5369513546361280995395057 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_8 : alphaPart 713 8 = 6099172226803323291365365 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_9 : alphaPart 713 9 = 5734457308302362616728607 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_10 : alphaPart 713 10 = 5602791877347174081066246 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_11 : alphaPart 713 11 = 3576461421135398185701433 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_12 : alphaPart 713 12 = 5555736466904026067694521 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_13 : alphaPart 713 13 = 5073380331434143695074165 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_14 : alphaPart 713 14 = 5391151417230133991972024 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_15 : alphaPart 713 15 = 5887123547287200094384674 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_16 : alphaPart 713 16 = 4970347907448663319509792 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_17 : alphaPart 713 17 = 6566347957212070425266656 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_18 : alphaPart 713 18 = 4472316506975395907101797 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_19 : alphaPart 713 19 = 4538197470533554936662264 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_20 : alphaPart 713 20 = 4654754600455357575552149 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_21 : alphaPart 713 21 = 6397878420458137849779914 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_22 : alphaPart 713 22 = 3984884868522675969148693 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_23 : alphaPart 713 23 = 4986475330244582511539575 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_24 : alphaPart 713 24 = 5985785073317985715529778 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_25 : alphaPart 713 25 = 4705456340252379166357820 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_26 : alphaPart 713 26 = 6832423154847555166714443 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_27 : alphaPart 713 27 = 6433479299799109190760676 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_28 : alphaPart 713 28 = 6729843962019738725013425 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_29 : alphaPart 713 29 = 5428564495287627597653217 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_30 : alphaPart 713 30 = 6181383244542387680399220 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_31 : alphaPart 713 31 = 5142718967646331472481630 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_32 : alphaPart 713 32 = 6536167396428742406800305 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_33 : alphaPart 713 33 = 5568411413566029144228875 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_34 : alphaPart 713 34 = 5305089176818674399990490 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_35 : alphaPart 713 35 = 5177570213149563401041719 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_36 : alphaPart 713 36 = 5825699450246500640506692 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_37 : alphaPart 713 37 = 3071075057381273841486351 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_38 : alphaPart 713 38 = 5694066196312027713280788 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_39 : alphaPart 713 39 = 4597408746023596510728043 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_40 : alphaPart 713 40 = 5291503845732828681394159 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_41 : alphaPart 713 41 = 4774944170907684185605734 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_42 : alphaPart 713 42 = 5915456485942891461128622 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_43 : alphaPart 713 43 = 5999993311310511075197882 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_44 : alphaPart 713 44 = 5458704502195435062121015 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_45 : alphaPart 713 45 = 5509236405584549972666702 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_46 : alphaPart 713 46 = 4484399405051286853045033 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_47 : alphaPart 713 47 = 3863396984806785886335314 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_48 : alphaPart 713 48 = 5830178826899299915651751 := by
  rw [alpha_special_eq_713]
  decide +kernel
theorem alpha_part_713_49 : alphaPart 713 49 = 5520578870850921925847177 := by
  rw [alpha_special_eq_713]
  decide +kernel

def alphaValues713 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5764363734109632568540100 else (if b < 2 then 5876139540288882827220536 else 4870115224127457755602730)) else (if b < 4 then 5531814338554656034963628 else (if b < 5 then 4613016993798742928547757 else 4642862601320963792224202))) else (if b < 9 then (if b < 7 then 4526928762306913231054677 else (if b < 8 then 5369513546361280995395057 else 6099172226803323291365365)) else (if b < 10 then 5734457308302362616728607 else (if b < 11 then 5602791877347174081066246 else 3576461421135398185701433)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5555736466904026067694521 else (if b < 14 then 5073380331434143695074165 else 5391151417230133991972024)) else (if b < 16 then 5887123547287200094384674 else (if b < 17 then 4970347907448663319509792 else 6566347957212070425266656))) else (if b < 21 then (if b < 19 then 4472316506975395907101797 else (if b < 20 then 4538197470533554936662264 else 4654754600455357575552149)) else (if b < 23 then (if b < 22 then 6397878420458137849779914 else 3984884868522675969148693) else (if b < 24 then 4986475330244582511539575 else 5985785073317985715529778))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4705456340252379166357820 else (if b < 27 then 6832423154847555166714443 else 6433479299799109190760676)) else (if b < 29 then 6729843962019738725013425 else (if b < 30 then 5428564495287627597653217 else 6181383244542387680399220))) else (if b < 34 then (if b < 32 then 5142718967646331472481630 else (if b < 33 then 6536167396428742406800305 else 5568411413566029144228875)) else (if b < 35 then 5305089176818674399990490 else (if b < 36 then 5177570213149563401041719 else 5825699450246500640506692)))) else (if b < 43 then (if b < 40 then (if b < 38 then 3071075057381273841486351 else (if b < 39 then 5694066196312027713280788 else 4597408746023596510728043)) else (if b < 41 then 5291503845732828681394159 else (if b < 42 then 4774944170907684185605734 else 5915456485942891461128622))) else (if b < 46 then (if b < 44 then 5999993311310511075197882 else (if b < 45 then 5458704502195435062121015 else 5509236405584549972666702)) else (if b < 48 then (if b < 47 then 4484399405051286853045033 else 3863396984806785886335314) else (if b < 49 then 5830178826899299915651751 else 5520578870850921925847177))))))

theorem alpha_row_713 : alphaRow 713 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 713 380000000000000000000000000 alphaValues713
  · intro b
    fin_cases b
    · exact alpha_part_713_0
    · exact alpha_part_713_1
    · exact alpha_part_713_2
    · exact alpha_part_713_3
    · exact alpha_part_713_4
    · exact alpha_part_713_5
    · exact alpha_part_713_6
    · exact alpha_part_713_7
    · exact alpha_part_713_8
    · exact alpha_part_713_9
    · exact alpha_part_713_10
    · exact alpha_part_713_11
    · exact alpha_part_713_12
    · exact alpha_part_713_13
    · exact alpha_part_713_14
    · exact alpha_part_713_15
    · exact alpha_part_713_16
    · exact alpha_part_713_17
    · exact alpha_part_713_18
    · exact alpha_part_713_19
    · exact alpha_part_713_20
    · exact alpha_part_713_21
    · exact alpha_part_713_22
    · exact alpha_part_713_23
    · exact alpha_part_713_24
    · exact alpha_part_713_25
    · exact alpha_part_713_26
    · exact alpha_part_713_27
    · exact alpha_part_713_28
    · exact alpha_part_713_29
    · exact alpha_part_713_30
    · exact alpha_part_713_31
    · exact alpha_part_713_32
    · exact alpha_part_713_33
    · exact alpha_part_713_34
    · exact alpha_part_713_35
    · exact alpha_part_713_36
    · exact alpha_part_713_37
    · exact alpha_part_713_38
    · exact alpha_part_713_39
    · exact alpha_part_713_40
    · exact alpha_part_713_41
    · exact alpha_part_713_42
    · exact alpha_part_713_43
    · exact alpha_part_713_44
    · exact alpha_part_713_45
    · exact alpha_part_713_46
    · exact alpha_part_713_47
    · exact alpha_part_713_48
    · exact alpha_part_713_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
