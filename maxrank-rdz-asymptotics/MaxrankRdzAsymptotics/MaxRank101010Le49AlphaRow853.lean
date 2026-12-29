module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized853 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201189198414885331046718 * (r8 col / rDen col % 65536) + 1202445502422355672300708 * (r495 col / rDen col % 65536) + 1215386506850903388777982 * (r983 col / rDen col % 65536))) + (1190605560729396365888038 * (r18 col / rDen col % 65536) + 1225104344337777656382301 * (r505 col / rDen col % 65536) + 1000136932663220019740926 * (r993 col / rDen col % 65536))) + (1352816739763037957706556 * (r28 col / rDen col % 65536) + 831962842131753434196832 * (r515 col / rDen col % 65536) + 1016664516401260116284456 * (r1003 col / rDen col % 65536))) + (1227082177674495692039570 * (r38 col / rDen col % 65536) + 1253488506742364658840938 * (r525 col / rDen col % 65536) + 1230795778032214286815028 * (r1013 col / rDen col % 65536))) + (1211874032378908735517676 * (r48 col / rDen col % 65536) + 1194125049155892354160351 * (r535 col / rDen col % 65536) + 1195067167412893460788756 * (r1023 col / rDen col % 65536))) + (1096556042239457002692451 * (r58 col / rDen col % 65536) + 1033107088736893665876490 * (r545 col / rDen col % 65536) + 1289668215030031335031326 * (r1033 col / rDen col % 65536))) + (1149259386279451965423077 * (r68 col / rDen col % 65536) + 1335277438192416808514751 * (r555 col / rDen col % 65536) + 1106133243399481046962251 * (r1043 col / rDen col % 65536))) + (1381132228016162573384241 * (r78 col / rDen col % 65536) + 1060996661109580273846366 * (r565 col / rDen col % 65536) + 1138863086593561216188670 * (r1053 col / rDen col % 65536))) + (1216180148471547691236654 * (r88 col / rDen col % 65536) + 1203988279931247054884966 * (r575 col / rDen col % 65536) + 1185301024437953554306221 * (r1063 col / rDen col % 65536))) + (1211085133141101219703264 * (r98 col / rDen col % 65536) + 1241027959927137588441058 * (r585 col / rDen col % 65536) + 1211671671686601359176560 * (r1073 col / rDen col % 65536))) + (1052590310634002205621676 * (r108 col / rDen col % 65536) + 1216267797046567894609396 * (r595 col / rDen col % 65536) + 1190203060502408828190576 * (r1083 col / rDen col % 65536))) + (1289776642967421128531848 * (r118 col / rDen col % 65536) + 1183445948526979109753298 * (r605 col / rDen col % 65536) + 1187378175075116510916112 * (r1093 col / rDen col % 65536))) + (1218369913411511837943156 * (r128 col / rDen col % 65536) + 1119692639167060145685876 * (r615 col / rDen col % 65536) + 1200678353482693126004516 * (r1103 col / rDen col % 65536))) + (1272638876873563246598478 * (r138 col / rDen col % 65536) + 1016542907809200986048608 * (r625 col / rDen col % 65536) + 1187372487316428741869392 * (r1113 col / rDen col % 65536))) + (1188370462611130779955432 * (r148 col / rDen col % 65536) + 1229846956655092380242635 * (r635 col / rDen col % 65536) + 1191522050501506009243192 * (r1123 col / rDen col % 65536))) + (1176297860724297509390084 * (r158 col / rDen col % 65536) + 1378529208271124311130556 * (r645 col / rDen col % 65536) + 1185125530703190167866716 * (r1133 col / rDen col % 65536))) + (1211164708429135377512584 * (r168 col / rDen col % 65536) + 1220574877073621520296248 * (r655 col / rDen col % 65536) + 1220260459392113021292687 * (r1143 col / rDen col % 65536))) + (1224257637984541953610892 * (r178 col / rDen col % 65536) + 1280806748265874609764370 * (r665 col / rDen col % 65536) + 1222796672836093620428230 * (r1153 col / rDen col % 65536))) + (1214753572559933762276176 * (r188 col / rDen col % 65536) + 1197259229193146009232754 * (r675 col / rDen col % 65536) + 1183257540855590664566176 * (r1163 col / rDen col % 65536))) + (1212402326620005113885152 * (r198 col / rDen col % 65536) + 1201773402947311176520972 * (r685 col / rDen col % 65536) + 1203162874127834349843072 * (r1173 col / rDen col % 65536))) + (1049433693803841787798451 * (r208 col / rDen col % 65536) + 1184367882528946371594639 * (r695 col / rDen col % 65536) + 1266146708759044557975501 * (r1183 col / rDen col % 65536))) + (1222721075044169105386884 * (r218 col / rDen col % 65536) + 1196472368382671827522406 * (r705 col / rDen col % 65536) + 1204329156920953209624486 * (r1193 col / rDen col % 65536))) + (1159482313723115065987874 * (r228 col / rDen col % 65536) + 1197052415203629621521812 * (r715 col / rDen col % 65536) + 1289207406586894224158794 * (r1203 col / rDen col % 65536))) + (1235562168718176764788168 * (r238 col / rDen col % 65536) + 1176429980277643890233164 * (r725 col / rDen col % 65536) + 1178629111184286347708440 * (r1213 col / rDen col % 65536))) + (1203235869681324285458283 * (r248 col / rDen col % 65536) + 1177807174578847057114522 * (r735 col / rDen col % 65536) + 1215568495896343375190398 * (r1223 col / rDen col % 65536))) + (1091190580010761943637364 * (r258 col / rDen col % 65536) + 1111037002581256766392391 * (r745 col / rDen col % 65536) + 1232001177249470471521996 * (r1233 col / rDen col % 65536))) + (1137314257273715040920226 * (r268 col / rDen col % 65536) + 1213216130104246353293826 * (r755 col / rDen col % 65536) + 1197447822923086849199876 * (r1243 col / rDen col % 65536))) + (1127586063834576787284022 * (r278 col / rDen col % 65536) + 992983447887432640857340 * (r765 col / rDen col % 65536) + 1457312338611836010446440 * (r1253 col / rDen col % 65536))) + (1065904509126128254708558 * (r288 col / rDen col % 65536) + 1279462821745262920122418 * (r775 col / rDen col % 65536) + 1057825263224227812851767 * (r1263 col / rDen col % 65536))) + (1288578468187035005700890 * (r298 col / rDen col % 65536) + 1246464018157705256519810 * (r785 col / rDen col % 65536) + 1225092787607918768446100 * (r1273 col / rDen col % 65536))) + (1206547350463852244268608 * (r308 col / rDen col % 65536) + 1212793727991342338556192 * (r795 col / rDen col % 65536) + 1207857044980191755582898 * (r1283 col / rDen col % 65536))) + (1124042475822449337524960 * (r318 col / rDen col % 65536) + 1050606007211915296279228 * (r805 col / rDen col % 65536) + 1254518089243994388670984 * (r1293 col / rDen col % 65536))) + (1262807573170758394712713 * (r328 col / rDen col % 65536) + 1224603303042052078048816 * (r815 col / rDen col % 65536) + 1337238518862107828920496 * (r1303 col / rDen col % 65536))) + (1217856652268979504301202 * (r338 col / rDen col % 65536) + 1228518648173857498545253 * (r825 col / rDen col % 65536) + 1223926452092886083262634 * (r1313 col / rDen col % 65536))) + (1234056842968988632910896 * (r348 col / rDen col % 65536) + 1234780150681511103107452 * (r835 col / rDen col % 65536) + 1291166442880607700476596 * (r1323 col / rDen col % 65536))) + (1367070895538781293288176 * (r358 col / rDen col % 65536) + 982851682850047979134306 * (r845 col / rDen col % 65536) + 750772835400945720951776 * (r1333 col / rDen col % 65536))) + (1257155987935099055349984 * (r368 col / rDen col % 65536) + 1218287561178735198932114 * (r855 col / rDen col % 65536) + 1271262966167630337325680 * (r1343 col / rDen col % 65536))) + (1190740814185288543623087 * (r378 col / rDen col % 65536) + 1193535163577654599103623 * (r865 col / rDen col % 65536) + 1265183376104424191162353 * (r1353 col / rDen col % 65536))) + (1263238014114003981937992 * (r388 col / rDen col % 65536) + 1169926320717085166635792 * (r875 col / rDen col % 65536) + 1080571533799927317420802 * (r1363 col / rDen col % 65536))) + (1169720623164292162700496 * (r398 col / rDen col % 65536) + 1246100310611139791895021 * (r885 col / rDen col % 65536) + 1139695468220178861314192 * (r1373 col / rDen col % 65536))) + (1073833975422825092812568 * (r408 col / rDen col % 65536) + 974034960154775947419256 * (r895 col / rDen col % 65536) + 1403040158520645589982416 * (r1383 col / rDen col % 65536))) + (1290193964829307804394032 * (r418 col / rDen col % 65536) + 1162754520696358194859468 * (r905 col / rDen col % 65536) + 1117068098824658295237668 * (r1393 col / rDen col % 65536))) + (1213740043611730453426984 * (r428 col / rDen col % 65536) + 1197359454564453950711356 * (r915 col / rDen col % 65536) + 1201096275231919760623366 * (r1403 col / rDen col % 65536))) + (1142379142989854498379178 * (r438 col / rDen col % 65536) + 1449746466202361811609576 * (r925 col / rDen col % 65536) + 1101429060288074958495376 * (r1413 col / rDen col % 65536))) + (1208846805396242657783342 * (r448 col / rDen col % 65536) + 1188253156174330226634022 * (r935 col / rDen col % 65536) + 1209331307415899144673517 * (r1423 col / rDen col % 65536))) + (1313343586341963214261774 * (r458 col / rDen col % 65536) + 1234834066225511487028734 * (r945 col / rDen col % 65536) + 1269454438206844286512537 * (r1433 col / rDen col % 65536))) + (1119474498717733410902185 * (r468 col / rDen col % 65536) + 1186396928448210215366040 * (r955 col / rDen col % 65536) + 1282162151867841531888472 * (r1443 col / rDen col % 65536))) + (1031623253570161025195846 * (r478 col / rDen col % 65536) + 938153654516104505694546 * (r965 col / rDen col % 65536) + 1336163582044490321488587 * (r1453 col / rDen col % 65536))) + (1268662303504880128054949 * (r488 col / rDen col % 65536) + 1098979533151413697764914 * (r975 col / rDen col % 65536) + 1192425811565320023870602 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 175248188236587668579968521 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_853 (col : Nat) : specialized853 col = jrNat 853 col := by
  rfl

def alphaSpecial853 (b : Nat) : Nat :=
  sumNat (fun j => (specialized853 (20*b+j) - if 853 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_853 (b : Nat) : alphaPart 853 b = alphaSpecial853 b := by
  unfold alphaPart alphaSpecial853
  simp only [specialized_correct_853]

theorem alpha_part_853_0 : alphaPart 853 0 = 5574345865526600530765666 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_1 : alphaPart 853 1 = 3880996690737343536757330 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_2 : alphaPart 853 2 = 5512258586841793203463764 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_3 : alphaPart 853 3 = 3622902034488301505766140 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_4 : alphaPart 853 4 = 5729180710206215002729050 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_5 : alphaPart 853 5 = 4419240762902777177196667 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_6 : alphaPart 853 6 = 6331404310153271414331061 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_7 : alphaPart 853 7 = 7073917750672593676791616 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_8 : alphaPart 853 8 = 6138613580713406380616582 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_9 : alphaPart 853 9 = 5124416111229493281461991 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_10 : alphaPart 853 10 = 7699041963562535715025484 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_11 : alphaPart 853 11 = 4909743451012132239796305 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_12 : alphaPart 853 12 = 6487858206364074862254775 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_13 : alphaPart 853 13 = 5306679112945842348868699 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_14 : alphaPart 853 14 = 6177462710873426557134867 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_15 : alphaPart 853 15 = 5577934424455369027158931 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_16 : alphaPart 853 16 = 4363288692605319086889691 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_17 : alphaPart 853 17 = 3998808363342418702507127 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_18 : alphaPart 853 18 = 5100009116112315119372007 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_19 : alphaPart 853 19 = 6406041675025557786139425 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_20 : alphaPart 853 20 = 6520448563999600364512833 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_21 : alphaPart 853 21 = 7758734950338193163682324 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_22 : alphaPart 853 22 = 6103080665400861386870424 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_23 : alphaPart 853 23 = 7014128327679454270595947 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_24 : alphaPart 853 24 = 5715346621800131652723645 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_25 : alphaPart 853 25 = 4353080243981868493103233 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_26 : alphaPart 853 26 = 6649627977634826374162268 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_27 : alphaPart 853 27 = 5245717545103803634695440 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_28 : alphaPart 853 28 = 6406126216111843170497883 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_29 : alphaPart 853 29 = 5236991214141022083406590 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_30 : alphaPart 853 30 = 6379819522886023504582660 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_31 : alphaPart 853 31 = 5370935298201655313715483 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_32 : alphaPart 853 32 = 4352740064946903826968922 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_33 : alphaPart 853 33 = 6295246610021282431706780 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_34 : alphaPart 853 34 = 6195431323912551594789231 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_35 : alphaPart 853 35 = 4158808084504624849822651 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_36 : alphaPart 853 36 = 7836578797786281782117676 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_37 : alphaPart 853 37 = 5809404061615752294775235 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_38 : alphaPart 853 38 = 6055077743573000558243217 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_39 : alphaPart 853 39 = 3536387001386782137285439 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_40 : alphaPart 853 40 = 6526379859587415849190730 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_41 : alphaPart 853 41 = 5330821127252740855445440 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_42 : alphaPart 853 42 = 5936971712133545345182372 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_43 : alphaPart 853 43 = 5034364972757071767643707 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_44 : alphaPart 853 44 = 4046660542549399399217867 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_45 : alphaPart 853 45 = 6229053273919125977071508 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_46 : alphaPart 853 46 = 4593642186276880641699728 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_47 : alphaPart 853 47 = 4356655039468785881998529 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_48 : alphaPart 853 48 = 6405971908256834552161068 := by
  rw [alpha_special_eq_853]
  decide +kernel
theorem alpha_part_853_49 : alphaPart 853 49 = 5283672608871525793257966 := by
  rw [alpha_special_eq_853]
  decide +kernel

def alphaValues853 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5574345865526600530765666 else (if b < 2 then 3880996690737343536757330 else 5512258586841793203463764)) else (if b < 4 then 3622902034488301505766140 else (if b < 5 then 5729180710206215002729050 else 4419240762902777177196667))) else (if b < 9 then (if b < 7 then 6331404310153271414331061 else (if b < 8 then 7073917750672593676791616 else 6138613580713406380616582)) else (if b < 10 then 5124416111229493281461991 else (if b < 11 then 7699041963562535715025484 else 4909743451012132239796305)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6487858206364074862254775 else (if b < 14 then 5306679112945842348868699 else 6177462710873426557134867)) else (if b < 16 then 5577934424455369027158931 else (if b < 17 then 4363288692605319086889691 else 3998808363342418702507127))) else (if b < 21 then (if b < 19 then 5100009116112315119372007 else (if b < 20 then 6406041675025557786139425 else 6520448563999600364512833)) else (if b < 23 then (if b < 22 then 7758734950338193163682324 else 6103080665400861386870424) else (if b < 24 then 7014128327679454270595947 else 5715346621800131652723645))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4353080243981868493103233 else (if b < 27 then 6649627977634826374162268 else 5245717545103803634695440)) else (if b < 29 then 6406126216111843170497883 else (if b < 30 then 5236991214141022083406590 else 6379819522886023504582660))) else (if b < 34 then (if b < 32 then 5370935298201655313715483 else (if b < 33 then 4352740064946903826968922 else 6295246610021282431706780)) else (if b < 35 then 6195431323912551594789231 else (if b < 36 then 4158808084504624849822651 else 7836578797786281782117676)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5809404061615752294775235 else (if b < 39 then 6055077743573000558243217 else 3536387001386782137285439)) else (if b < 41 then 6526379859587415849190730 else (if b < 42 then 5330821127252740855445440 else 5936971712133545345182372))) else (if b < 46 then (if b < 44 then 5034364972757071767643707 else (if b < 45 then 4046660542549399399217867 else 6229053273919125977071508)) else (if b < 48 then (if b < 47 then 4593642186276880641699728 else 4356655039468785881998529) else (if b < 49 then 6405971908256834552161068 else 5283672608871525793257966))))))

theorem alpha_row_853 : alphaRow 853 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 853 380000000000000000000000000 alphaValues853
  · intro b
    fin_cases b
    · exact alpha_part_853_0
    · exact alpha_part_853_1
    · exact alpha_part_853_2
    · exact alpha_part_853_3
    · exact alpha_part_853_4
    · exact alpha_part_853_5
    · exact alpha_part_853_6
    · exact alpha_part_853_7
    · exact alpha_part_853_8
    · exact alpha_part_853_9
    · exact alpha_part_853_10
    · exact alpha_part_853_11
    · exact alpha_part_853_12
    · exact alpha_part_853_13
    · exact alpha_part_853_14
    · exact alpha_part_853_15
    · exact alpha_part_853_16
    · exact alpha_part_853_17
    · exact alpha_part_853_18
    · exact alpha_part_853_19
    · exact alpha_part_853_20
    · exact alpha_part_853_21
    · exact alpha_part_853_22
    · exact alpha_part_853_23
    · exact alpha_part_853_24
    · exact alpha_part_853_25
    · exact alpha_part_853_26
    · exact alpha_part_853_27
    · exact alpha_part_853_28
    · exact alpha_part_853_29
    · exact alpha_part_853_30
    · exact alpha_part_853_31
    · exact alpha_part_853_32
    · exact alpha_part_853_33
    · exact alpha_part_853_34
    · exact alpha_part_853_35
    · exact alpha_part_853_36
    · exact alpha_part_853_37
    · exact alpha_part_853_38
    · exact alpha_part_853_39
    · exact alpha_part_853_40
    · exact alpha_part_853_41
    · exact alpha_part_853_42
    · exact alpha_part_853_43
    · exact alpha_part_853_44
    · exact alpha_part_853_45
    · exact alpha_part_853_46
    · exact alpha_part_853_47
    · exact alpha_part_853_48
    · exact alpha_part_853_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
