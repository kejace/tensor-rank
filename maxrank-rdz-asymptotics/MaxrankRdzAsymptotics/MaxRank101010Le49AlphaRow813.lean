module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized813 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1241798433816913023062572 * (r8 col / rDen col % 65536) + 1202445502422355672300708 * (r491 col / rDen col % 65536) + 1181474601115435557964204 * (r983 col / rDen col % 65536))) + (1204661900857469491917613 * (r18 col / rDen col % 65536) + 1225104344337777656382301 * (r501 col / rDen col % 65536) + 1160331590846595427012801 * (r993 col / rDen col % 65536))) + (1243192528712825498680924 * (r28 col / rDen col % 65536) + 831962842131753434196832 * (r511 col / rDen col % 65536) + 1163140010883559698604264 * (r1003 col / rDen col % 65536))) + (1166385184832944340374713 * (r38 col / rDen col % 65536) + 1253488506742364658840938 * (r521 col / rDen col % 65536) + 1157684160320102014787322 * (r1013 col / rDen col % 65536))) + (1236419078817560586363351 * (r48 col / rDen col % 65536) + 1194125049155892354160351 * (r531 col / rDen col % 65536) + 1079688363688104884279977 * (r1023 col / rDen col % 65536))) + (1366597101622957081136725 * (r58 col / rDen col % 65536) + 1033107088736893665876490 * (r541 col / rDen col % 65536) + 1095632394149655120593170 * (r1033 col / rDen col % 65536))) + (1227018483736235525068304 * (r68 col / rDen col % 65536) + 1335277438192416808514751 * (r551 col / rDen col % 65536) + 1240095632383692912193776 * (r1043 col / rDen col % 65536))) + (1496590704368613802235116 * (r78 col / rDen col % 65536) + 1060996661109580273846366 * (r561 col / rDen col % 65536) + 1091888432869646445425320 * (r1053 col / rDen col % 65536))) + (1194728161596242012829890 * (r88 col / rDen col % 65536) + 1203988279931247054884966 * (r571 col / rDen col % 65536) + 1255162593448364749638011 * (r1063 col / rDen col % 65536))) + (1326253736958452914958950 * (r98 col / rDen col % 65536) + 1241027959927137588441058 * (r581 col / rDen col % 65536) + 1358123748025276975989883 * (r1073 col / rDen col % 65536))) + (1197935645779608185952706 * (r108 col / rDen col % 65536) + 1216267797046567894609396 * (r591 col / rDen col % 65536) + 1207609635091636235642920 * (r1083 col / rDen col % 65536))) + (1262079035560842081371394 * (r118 col / rDen col % 65536) + 1183445948526979109753298 * (r601 col / rDen col % 65536) + 1194759895807727072453060 * (r1093 col / rDen col % 65536))) + (1270644621648741157540966 * (r128 col / rDen col % 65536) + 1119692639167060145685876 * (r611 col / rDen col % 65536) + 1155027188318948431423246 * (r1103 col / rDen col % 65536))) + (1258478111650249851375956 * (r138 col / rDen col % 65536) + 1016542907809200986048608 * (r621 col / rDen col % 65536) + 1192162897502122290536416 * (r1113 col / rDen col % 65536))) + (1291250524109236569823153 * (r148 col / rDen col % 65536) + 1229846956655092380242635 * (r631 col / rDen col % 65536) + 1278628337993969075936323 * (r1123 col / rDen col % 65536))) + (1260260586293242488676822 * (r158 col / rDen col % 65536) + 1378529208271124311130556 * (r641 col / rDen col % 65536) + 1246371688731325538638906 * (r1133 col / rDen col % 65536))) + (1220112780523765093346488 * (r168 col / rDen col % 65536) + 1220574877073621520296248 * (r651 col / rDen col % 65536) + 1265561134101121527976905 * (r1143 col / rDen col % 65536))) + (1224311380746854435565318 * (r178 col / rDen col % 65536) + 1280806748265874609764370 * (r661 col / rDen col % 65536) + 1222845294463989720344899 * (r1153 col / rDen col % 65536))) + (1207483834606674963634021 * (r188 col / rDen col % 65536) + 1197259229193146009232754 * (r671 col / rDen col % 65536) + 1215277027961637878252986 * (r1163 col / rDen col % 65536))) + (1216447922147615057378782 * (r198 col / rDen col % 65536) + 1201773402947311176520972 * (r681 col / rDen col % 65536) + 1196456560448274861632552 * (r1173 col / rDen col % 65536))) + (1223073486231346229175249 * (r208 col / rDen col % 65536) + 1184367882528946371594639 * (r691 col / rDen col % 65536) + 1203850070206863999992495 * (r1183 col / rDen col % 65536))) + (1111191076643085757478534 * (r218 col / rDen col % 65536) + 1196472368382671827522406 * (r701 col / rDen col % 65536) + 1241491628141183248774361 * (r1193 col / rDen col % 65536))) + (1229473035501325785873196 * (r228 col / rDen col % 65536) + 1197052415203629621521812 * (r711 col / rDen col % 65536) + 1175563236005264787523996 * (r1203 col / rDen col % 65536))) + (1258485313595691692787736 * (r238 col / rDen col % 65536) + 1176429980277643890233164 * (r721 col / rDen col % 65536) + 1152555874421967469954696 * (r1213 col / rDen col % 65536))) + (1274276454717743973862717 * (r248 col / rDen col % 65536) + 1177807174578847057114522 * (r731 col / rDen col % 65536) + 1132632861173379702626962 * (r1223 col / rDen col % 65536))) + (864217885371992854248423 * (r258 col / rDen col % 65536) + 1111037002581256766392391 * (r741 col / rDen col % 65536) + 1276486380827900085751881 * (r1233 col / rDen col % 65536))) + (1110830764932055783594741 * (r268 col / rDen col % 65536) + 1213216130104246353293826 * (r751 col / rDen col % 65536) + 1193203013460182857114186 * (r1243 col / rDen col % 65536))) + (1153338663093321885016063 * (r278 col / rDen col % 65536) + 992983447887432640857340 * (r761 col / rDen col % 65536) + 1378671845735184984418084 * (r1253 col / rDen col % 65536))) + (1174235204534756041222198 * (r288 col / rDen col % 65536) + 1279462821745262920122418 * (r771 col / rDen col % 65536) + 1172275538462887646196587 * (r1263 col / rDen col % 65536))) + (1172737060529406616738136 * (r298 col / rDen col % 65536) + 1246464018157705256519810 * (r781 col / rDen col % 65536) + 1201580646286013143647536 * (r1273 col / rDen col % 65536))) + (1218506497006061247028256 * (r308 col / rDen col % 65536) + 1212793727991342338556192 * (r791 col / rDen col % 65536) + 1213230935354030664896481 * (r1283 col / rDen col % 65536))) + (1445945436950904780127048 * (r318 col / rDen col % 65536) + 1050606007211915296279228 * (r801 col / rDen col % 65536) + 1081618602223412239550590 * (r1293 col / rDen col % 65536))) + (1177684024568104248721189 * (r328 col / rDen col % 65536) + 1224603303042052078048816 * (r811 col / rDen col % 65536) + 1134527367686367520399856 * (r1303 col / rDen col % 65536))) + (1199810143729893843159101 * (r338 col / rDen col % 65536) + 1228518648173857498545253 * (r821 col / rDen col % 65536) + 1193614716044547638470201 * (r1313 col / rDen col % 65536))) + (1193338219101331424529808 * (r348 col / rDen col % 65536) + 1234780150681511103107452 * (r831 col / rDen col % 65536) + 1157915800509604638667228 * (r1323 col / rDen col % 65536))) + (1276965516138144818338756 * (r358 col / rDen col % 65536) + 982851682850047979134306 * (r841 col / rDen col % 65536) + 1011811936522924529554440 * (r1333 col / rDen col % 65536))) + (1237625177643466171036044 * (r368 col / rDen col % 65536) + 1218287561178735198932114 * (r851 col / rDen col % 65536) + 1246019533978909311400710 * (r1343 col / rDen col % 65536))) + (1206557314891078151996712 * (r378 col / rDen col % 65536) + 1193535163577654599103623 * (r861 col / rDen col % 65536) + 1216253081011347347552728 * (r1353 col / rDen col % 65536))) + (1175804422089091191403944 * (r388 col / rDen col % 65536) + 1169926320717085166635792 * (r871 col / rDen col % 65536) + 1287200567371768650506074 * (r1363 col / rDen col % 65536))) + (1236282698412606261285761 * (r398 col / rDen col % 65536) + 1246100310611139791895021 * (r881 col / rDen col % 65536) + 1257233863030212182671149 * (r1373 col / rDen col % 65536))) + (1237558480315977093405506 * (r408 col / rDen col % 65536) + 974034960154775947419256 * (r891 col / rDen col % 65536) + 1167783365483415028921276 * (r1383 col / rDen col % 65536))) + (1160201043525862234012648 * (r418 col / rDen col % 65536) + 1162754520696358194859468 * (r901 col / rDen col % 65536) + 1263999635630641742093230 * (r1393 col / rDen col % 65536))) + (1168549729965589421746060 * (r428 col / rDen col % 65536) + 1197359454564453950711356 * (r911 col / rDen col % 65536) + 1274590895875674707682421 * (r1403 col / rDen col % 65536))) + (1118678246854674440937801 * (r438 col / rDen col % 65536) + 1449746466202361811609576 * (r921 col / rDen col % 65536) + 1063143609280013648931176 * (r1413 col / rDen col % 65536))) + (1236925867703122148645902 * (r448 col / rDen col % 65536) + 1188253156174330226634022 * (r931 col / rDen col % 65536) + 1065234238951042605014077 * (r1423 col / rDen col % 65536))) + (1312364779872825260102588 * (r458 col / rDen col % 65536) + 1234834066225511487028734 * (r941 col / rDen col % 65536) + 1268887046226504844103010 * (r1433 col / rDen col % 65536))) + (1304173638741593131985307 * (r468 col / rDen col % 65536) + 1186396928448210215366040 * (r951 col / rDen col % 65536) + 1130943729936864761164040 * (r1443 col / rDen col % 65536))) + (1154837179175000244164306 * (r478 col / rDen col % 65536) + 938153654516104505694546 * (r961 col / rDen col % 65536) + 1247741487858740347361505 * (r1453 col / rDen col % 65536))) + (1238715383298552953730849 * (r488 col / rDen col % 65536) + 1098979533151413697764914 * (r971 col / rDen col % 65536) + 1200697547567797711926402 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 176147784992197385417070173 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_813 (col : Nat) : specialized813 col = jrNat 813 col := by
  rfl

def alphaSpecial813 (b : Nat) : Nat :=
  sumNat (fun j => (specialized813 (20*b+j) - if 813 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_813 (b : Nat) : alphaPart 813 b = alphaSpecial813 b := by
  unfold alphaPart alphaSpecial813
  simp only [specialized_correct_813]

theorem alpha_part_813_0 : alphaPart 813 0 = 4852328736917511889424493 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_1 : alphaPart 813 1 = 4460248718733931606946922 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_2 : alphaPart 813 2 = 7414457988853030863945344 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_3 : alphaPart 813 3 = 5095312918698025630655453 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_4 : alphaPart 813 4 = 4025194055885875612192943 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_5 : alphaPart 813 5 = 3645384761274443773581362 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_6 : alphaPart 813 6 = 5669985368885825926633961 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_7 : alphaPart 813 7 = 6821940243334508886115362 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_8 : alphaPart 813 8 = 6028937337489196571423870 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_9 : alphaPart 813 9 = 7147126537047763485581040 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_10 : alphaPart 813 10 = 4458605638536004447063814 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_11 : alphaPart 813 11 = 4363872121974064407489067 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_12 : alphaPart 813 12 = 5027328904185421331698292 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_13 : alphaPart 813 13 = 5012820332477894812134183 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_14 : alphaPart 813 14 = 5415684065277424871739794 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_15 : alphaPart 813 15 = 5440408908217879435651458 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_16 : alphaPart 813 16 = 4099016747037497485528701 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_17 : alphaPart 813 17 = 5399784728949959323208661 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_18 : alphaPart 813 18 = 5361837549094938706745406 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_19 : alphaPart 813 19 = 5549668741887548267784373 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_20 : alphaPart 813 20 = 5095173494570250873871025 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_21 : alphaPart 813 21 = 5666212331719608139427845 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_22 : alphaPart 813 22 = 4525158909550556112030858 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_23 : alphaPart 813 23 = 5920388524332597602273619 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_24 : alphaPart 813 24 = 4984218772121425738212402 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_25 : alphaPart 813 25 = 5062384816514442491666029 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_26 : alphaPart 813 26 = 5577940738945261712021716 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_27 : alphaPart 813 27 = 4629928320406067686049339 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_28 : alphaPart 813 28 = 3944898551009690106164444 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_29 : alphaPart 813 29 = 4231370412735786070261560 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_30 : alphaPart 813 30 = 4906709060640284120393901 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_31 : alphaPart 813 31 = 4921919326919174163474467 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_32 : alphaPart 813 32 = 5700087076270591814700838 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_33 : alphaPart 813 33 = 4745452446124836656989607 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_34 : alphaPart 813 34 = 4977857569607127045897446 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_35 : alphaPart 813 35 = 6194090198173394219438545 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_36 : alphaPart 813 36 = 4667581546035149335897255 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_37 : alphaPart 813 37 = 6835492585477843987332364 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_38 : alphaPart 813 38 = 5081476608941663278007979 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_39 : alphaPart 813 39 = 6256114073755678604010034 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_40 : alphaPart 813 40 = 5759307611435135355820246 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_41 : alphaPart 813 41 = 4475321779346868147423557 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_42 : alphaPart 813 42 = 4968761100589040823906217 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_43 : alphaPart 813 43 = 3491395155017780682003354 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_44 : alphaPart 813 44 = 6636965877143025368994973 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_45 : alphaPart 813 45 = 6254358941823253022436956 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_46 : alphaPart 813 46 = 4413495259063237983127604 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_47 : alphaPart 813 47 = 5261474678463995109251461 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_48 : alphaPart 813 48 = 5023783462226497060020195 := by
  rw [alpha_special_eq_813]
  decide +kernel
theorem alpha_part_813_49 : alphaPart 813 49 = 5587147236490137742152428 := by
  rw [alpha_special_eq_813]
  decide +kernel

def alphaValues813 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4852328736917511889424493 else (if b < 2 then 4460248718733931606946922 else 7414457988853030863945344)) else (if b < 4 then 5095312918698025630655453 else (if b < 5 then 4025194055885875612192943 else 3645384761274443773581362))) else (if b < 9 then (if b < 7 then 5669985368885825926633961 else (if b < 8 then 6821940243334508886115362 else 6028937337489196571423870)) else (if b < 10 then 7147126537047763485581040 else (if b < 11 then 4458605638536004447063814 else 4363872121974064407489067)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5027328904185421331698292 else (if b < 14 then 5012820332477894812134183 else 5415684065277424871739794)) else (if b < 16 then 5440408908217879435651458 else (if b < 17 then 4099016747037497485528701 else 5399784728949959323208661))) else (if b < 21 then (if b < 19 then 5361837549094938706745406 else (if b < 20 then 5549668741887548267784373 else 5095173494570250873871025)) else (if b < 23 then (if b < 22 then 5666212331719608139427845 else 4525158909550556112030858) else (if b < 24 then 5920388524332597602273619 else 4984218772121425738212402))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5062384816514442491666029 else (if b < 27 then 5577940738945261712021716 else 4629928320406067686049339)) else (if b < 29 then 3944898551009690106164444 else (if b < 30 then 4231370412735786070261560 else 4906709060640284120393901))) else (if b < 34 then (if b < 32 then 4921919326919174163474467 else (if b < 33 then 5700087076270591814700838 else 4745452446124836656989607)) else (if b < 35 then 4977857569607127045897446 else (if b < 36 then 6194090198173394219438545 else 4667581546035149335897255)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6835492585477843987332364 else (if b < 39 then 5081476608941663278007979 else 6256114073755678604010034)) else (if b < 41 then 5759307611435135355820246 else (if b < 42 then 4475321779346868147423557 else 4968761100589040823906217))) else (if b < 46 then (if b < 44 then 3491395155017780682003354 else (if b < 45 then 6636965877143025368994973 else 6254358941823253022436956)) else (if b < 48 then (if b < 47 then 4413495259063237983127604 else 5261474678463995109251461) else (if b < 49 then 5023783462226497060020195 else 5587147236490137742152428))))))

theorem alpha_row_813 : alphaRow 813 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 813 380000000000000000000000000 alphaValues813
  · intro b
    fin_cases b
    · exact alpha_part_813_0
    · exact alpha_part_813_1
    · exact alpha_part_813_2
    · exact alpha_part_813_3
    · exact alpha_part_813_4
    · exact alpha_part_813_5
    · exact alpha_part_813_6
    · exact alpha_part_813_7
    · exact alpha_part_813_8
    · exact alpha_part_813_9
    · exact alpha_part_813_10
    · exact alpha_part_813_11
    · exact alpha_part_813_12
    · exact alpha_part_813_13
    · exact alpha_part_813_14
    · exact alpha_part_813_15
    · exact alpha_part_813_16
    · exact alpha_part_813_17
    · exact alpha_part_813_18
    · exact alpha_part_813_19
    · exact alpha_part_813_20
    · exact alpha_part_813_21
    · exact alpha_part_813_22
    · exact alpha_part_813_23
    · exact alpha_part_813_24
    · exact alpha_part_813_25
    · exact alpha_part_813_26
    · exact alpha_part_813_27
    · exact alpha_part_813_28
    · exact alpha_part_813_29
    · exact alpha_part_813_30
    · exact alpha_part_813_31
    · exact alpha_part_813_32
    · exact alpha_part_813_33
    · exact alpha_part_813_34
    · exact alpha_part_813_35
    · exact alpha_part_813_36
    · exact alpha_part_813_37
    · exact alpha_part_813_38
    · exact alpha_part_813_39
    · exact alpha_part_813_40
    · exact alpha_part_813_41
    · exact alpha_part_813_42
    · exact alpha_part_813_43
    · exact alpha_part_813_44
    · exact alpha_part_813_45
    · exact alpha_part_813_46
    · exact alpha_part_813_47
    · exact alpha_part_813_48
    · exact alpha_part_813_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
