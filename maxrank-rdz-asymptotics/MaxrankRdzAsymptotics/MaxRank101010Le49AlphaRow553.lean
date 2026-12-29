module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized553 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1201189198414885331046718 * (r5 col / rDen col % 65536) + 1184386188978969687775340 * (r495 col / rDen col % 65536) + 1233391115637441140849338 * (r983 col / rDen col % 65536))) + (1190605560729396365888038 * (r15 col / rDen col % 65536) + 1212723404181042406586242 * (r505 col / rDen col % 65536) + 1159916811173285676354348 * (r993 col / rDen col % 65536))) + (1352816739763037957706556 * (r25 col / rDen col % 65536) + 1404271594452848062811620 * (r515 col / rDen col % 65536) + 1308557442588340006655271 * (r1003 col / rDen col % 65536))) + (1227082177674495692039570 * (r35 col / rDen col % 65536) + 1187693199686254779298273 * (r525 col / rDen col % 65536) + 1198505520820732498373938 * (r1013 col / rDen col % 65536))) + (1211874032378908735517676 * (r45 col / rDen col % 65536) + 1217656690127822039946151 * (r535 col / rDen col % 65536) + 1217100941186716332792436 * (r1023 col / rDen col % 65536))) + (1096556042239457002692451 * (r55 col / rDen col % 65536) + 1470847063414690506642556 * (r545 col / rDen col % 65536) + 1088641999290019143906676 * (r1033 col / rDen col % 65536))) + (1149259386279451965423077 * (r65 col / rDen col % 65536) + 1127232075332761948068495 * (r555 col / rDen col % 65536) + 1275387258968686838319195 * (r1043 col / rDen col % 65536))) + (1381132228016162573384241 * (r75 col / rDen col % 65536) + 838331931766558620682176 * (r565 col / rDen col % 65536) + 1033403827291170001443776 * (r1053 col / rDen col % 65536))) + (1216180148471547691236654 * (r85 col / rDen col % 65536) + 1199038199966584715213104 * (r575 col / rDen col % 65536) + 1161616227398872615471720 * (r1063 col / rDen col % 65536))) + (1211085133141101219703264 * (r95 col / rDen col % 65536) + 1205246885903009383463266 * (r585 col / rDen col % 65536) + 1208611142535270593382256 * (r1073 col / rDen col % 65536))) + (1052590310634002205621676 * (r105 col / rDen col % 65536) + 1261525194614609938512976 * (r595 col / rDen col % 65536) + 1074792279065467125642176 * (r1083 col / rDen col % 65536))) + (1289776642967421128531848 * (r115 col / rDen col % 65536) + 1342604365580675066411059 * (r605 col / rDen col % 65536) + 1321974185563050372350680 * (r1093 col / rDen col % 65536))) + (1218369913411511837943156 * (r125 col / rDen col % 65536) + 1183762532177409092258906 * (r615 col / rDen col % 65536) + 1206600077554716994440882 * (r1103 col / rDen col % 65536))) + (1272638876873563246598478 * (r135 col / rDen col % 65536) + 979076435715610348240142 * (r625 col / rDen col % 65536) + 1183174987052522103875409 * (r1113 col / rDen col % 65536))) + (1188370462611130779955432 * (r145 col / rDen col % 65536) + 1233808643816547320009713 * (r635 col / rDen col % 65536) + 1188226422327806157857064 * (r1123 col / rDen col % 65536))) + (1176297860724297509390084 * (r155 col / rDen col % 65536) + 865863046139015568117392 * (r645 col / rDen col % 65536) + 1257067505863693818815504 * (r1133 col / rDen col % 65536))) + (1211164708429135377512584 * (r165 col / rDen col % 65536) + 1230581468952098314274368 * (r655 col / rDen col % 65536) + 1229996965091574212500872 * (r1143 col / rDen col % 65536))) + (1224257637984541953610892 * (r175 col / rDen col % 65536) + 1231103695319920389383464 * (r665 col / rDen col % 65536) + 1213205481333588431232184 * (r1153 col / rDen col % 65536))) + (1214753572559933762276176 * (r185 col / rDen col % 65536) + 1193785730747697309152893 * (r675 col / rDen col % 65536) + 1175615314365605643996176 * (r1163 col / rDen col % 65536))) + (1212402326620005113885152 * (r195 col / rDen col % 65536) + 1211400746118125030030518 * (r685 col / rDen col % 65536) + 1210919952113738542555968 * (r1173 col / rDen col % 65536))) + (1049433693803841787798451 * (r205 col / rDen col % 65536) + 1206675733546216003411750 * (r695 col / rDen col % 65536) + 1214168602224456995855026 * (r1183 col / rDen col % 65536))) + (1222721075044169105386884 * (r215 col / rDen col % 65536) + 1146294463769885429759398 * (r705 col / rDen col % 65536) + 1185808114208829925710310 * (r1193 col / rDen col % 65536))) + (1159482313723115065987874 * (r225 col / rDen col % 65536) + 1198391150691982063148252 * (r715 col / rDen col % 65536) + 1280155595849153463564014 * (r1203 col / rDen col % 65536))) + (1235562168718176764788168 * (r235 col / rDen col % 65536) + 1175938506631060306562260 * (r725 col / rDen col % 65536) + 1178170897638320386700328 * (r1213 col / rDen col % 65536))) + (1203235869681324285458283 * (r245 col / rDen col % 65536) + 1145639245891230336287996 * (r735 col / rDen col % 65536) + 1222435155311603962064916 * (r1223 col / rDen col % 65536))) + (1091190580010761943637364 * (r255 col / rDen col % 65536) + 774600431250921477782269 * (r745 col / rDen col % 65536) + 1311309462303529021259140 * (r1233 col / rDen col % 65536))) + (1137314257273715040920226 * (r265 col / rDen col % 65536) + 1209244241708288363312881 * (r755 col / rDen col % 65536) + 1208073935410355589172066 * (r1243 col / rDen col % 65536))) + (1127586063834576787284022 * (r275 col / rDen col % 65536) + 1130189860434894017358778 * (r765 col / rDen col % 65536) + 1299491421280184643628828 * (r1253 col / rDen col % 65536))) + (1065904509126128254708558 * (r285 col / rDen col % 65536) + 1281171846709108330654930 * (r775 col / rDen col % 65536) + 1054164282247975385139943 * (r1263 col / rDen col % 65536))) + (1288578468187035005700890 * (r295 col / rDen col % 65536) + 1278683832725104035328914 * (r785 col / rDen col % 65536) + 1238969231632346819163444 * (r1273 col / rDen col % 65536))) + (1206547350463852244268608 * (r305 col / rDen col % 65536) + 1207424446068313139831200 * (r795 col / rDen col % 65536) + 1209340676898420757080634 * (r1283 col / rDen col % 65536))) + (1124042475822449337524960 * (r315 col / rDen col % 65536) + 1506999813645625504339540 * (r805 col / rDen col % 65536) + 1123087732143966988047832 * (r1293 col / rDen col % 65536))) + (1262807573170758394712713 * (r325 col / rDen col % 65536) + 1221124467189520485101125 * (r815 col / rDen col % 65536) + 1308765912238494325394013 * (r1303 col / rDen col % 65536))) + (1217856652268979504301202 * (r335 col / rDen col % 65536) + 1198591912089325599535548 * (r825 col / rDen col % 65536) + 1201013988590192463299064 * (r1313 col / rDen col % 65536))) + (1234056842968988632910896 * (r345 col / rDen col % 65536) + 1240392242303226767521864 * (r835 col / rDen col % 65536) + 1309018071360250863106136 * (r1323 col / rDen col % 65536))) + (1367070895538781293288176 * (r355 col / rDen col % 65536) + 1112208473486044525733701 * (r845 col / rDen col % 65536) + 1012922236948374297984176 * (r1333 col / rDen col % 65536))) + (1257155987935099055349984 * (r365 col / rDen col % 65536) + 1205345770632132493804124 * (r855 col / rDen col % 65536) + 1185087302330144688041760 * (r1343 col / rDen col % 65536))) + (1190740814185288543623087 * (r375 col / rDen col % 65536) + 1192276439991737086531617 * (r865 col / rDen col % 65536) + 1269784395909536530736807 * (r1353 col / rDen col % 65536))) + (1263238014114003981937992 * (r385 col / rDen col % 65536) + 1227938727624262352008464 * (r875 col / rDen col % 65536) + 1271500680774980504419394 * (r1363 col / rDen col % 65536))) + (1169720623164292162700496 * (r395 col / rDen col % 65536) + 1185085000006302406788991 * (r885 col / rDen col % 65536) + 1253324768323061749077808 * (r1373 col / rDen col % 65536))) + (1073833975422825092812568 * (r405 col / rDen col % 65536) + 1330733900898660845770646 * (r895 col / rDen col % 65536) + 1108263345024376366488836 * (r1383 col / rDen col % 65536))) + (1290193964829307804394032 * (r415 col / rDen col % 65536) + 1164121396252267567214980 * (r905 col / rDen col % 65536) + 1119787495421916972658380 * (r1393 col / rDen col % 65536))) + (1213740043611730453426984 * (r425 col / rDen col % 65536) + 1183995720420033546114136 * (r915 col / rDen col % 65536) + 1192050049460160666711356 * (r1403 col / rDen col % 65536))) + (1142379142989854498379178 * (r435 col / rDen col % 65536) + 1005405259900428679740833 * (r925 col / rDen col % 65536) + 1299772684015986810696442 * (r1413 col / rDen col % 65536))) + (1208846805396242657783342 * (r445 col / rDen col % 65536) + 1208828701034678486817448 * (r935 col / rDen col % 65536) + 1208927724565075467887788 * (r1423 col / rDen col % 65536))) + (1313343586341963214261774 * (r455 col / rDen col % 65536) + 1206308000725365094613574 * (r945 col / rDen col % 65536) + 1202809891992371392247317 * (r1433 col / rDen col % 65536))) + (1119474498717733410902185 * (r465 col / rDen col % 65536) + 1197724568288288368737013 * (r955 col / rDen col % 65536) + 1245338555497982742815869 * (r1443 col / rDen col % 65536))) + (1031623253570161025195846 * (r475 col / rDen col % 65536) + 1005060223485505248644726 * (r965 col / rDen col % 65536) + 1304723710355950517086241 * (r1453 col / rDen col % 65536))) + (1268662303504880128054949 * (r485 col / rDen col % 65536) + 1647259732350857051141382 * (r975 col / rDen col % 65536) + 1274708060389561607036238 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 176649019403657399221830384 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r495 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r505 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r515 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r525 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r535 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r545 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r555 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r565 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r575 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r585 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r595 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r605 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r615 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r625 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r635 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r645 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r655 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r665 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r675 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r685 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r695 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r705 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r715 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r725 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r735 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r745 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r755 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r765 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r775 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r785 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r795 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r805 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r815 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r825 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r835 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r845 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r855 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r865 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r875 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r885 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r895 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r905 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r915 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r925 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r935 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r945 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r955 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r965 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r975 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_553 (col : Nat) : specialized553 col = jrNat 553 col := by
  rfl

def alphaSpecial553 (b : Nat) : Nat :=
  sumNat (fun j => (specialized553 (20*b+j) - if 553 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_553 (b : Nat) : alphaPart 553 b = alphaSpecial553 b := by
  unfold alphaPart alphaSpecial553
  simp only [specialized_correct_553]

theorem alpha_part_553_0 : alphaPart 553 0 = 4563375763967724023917864 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_1 : alphaPart 553 1 = 6612102381718698798258318 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_2 : alphaPart 553 2 = 5511056230543870833240254 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_3 : alphaPart 553 3 = 5171842210273733910362484 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_4 : alphaPart 553 4 = 6601492559344229866458039 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_5 : alphaPart 553 5 = 4791055510165951296863249 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_6 : alphaPart 553 6 = 6356988387611646616875856 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_7 : alphaPart 553 7 = 8351047746012029799833563 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_8 : alphaPart 553 8 = 5139039012307511378159533 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_9 : alphaPart 553 9 = 5681792673513100623102618 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_10 : alphaPart 553 10 = 7353900287880341173119974 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_11 : alphaPart 553 11 = 5561540457167171779685081 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_12 : alphaPart 553 12 = 6224356037491088530093576 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_13 : alphaPart 553 13 = 5118439196625784423298601 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_14 : alphaPart 553 14 = 4814533772424171817569922 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_15 : alphaPart 553 15 = 6166385031843872294817913 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_16 : alphaPart 553 16 = 5769062768620769860853638 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_17 : alphaPart 553 17 = 6678075528226370414916966 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_18 : alphaPart 553 18 = 9000332850587207297101057 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_19 : alphaPart 553 19 = 6168147088668433934186902 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_20 : alphaPart 553 20 = 5872265534781855422667208 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_21 : alphaPart 553 21 = 5922672774474841552477328 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_22 : alphaPart 553 22 = 4703966622006995898222065 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_23 : alphaPart 553 23 = 5632390127367384968259890 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_24 : alphaPart 553 24 = 7823666155076355439340439 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_25 : alphaPart 553 25 = 6318850507589688499770439 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_26 : alphaPart 553 26 = 4660552304286434315800099 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_27 : alphaPart 553 27 = 6341113509821841780096098 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_28 : alphaPart 553 28 = 6695851904609145606167901 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_29 : alphaPart 553 29 = 7100457985594141813911994 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_30 : alphaPart 553 30 = 6289008339207409190302034 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_31 : alphaPart 553 31 = 5784102331268295274980050 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_32 : alphaPart 553 32 = 6586735746585321538035430 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_33 : alphaPart 553 33 = 4944030158876800322667067 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_34 : alphaPart 553 34 = 3740937775185924956476141 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_35 : alphaPart 553 35 = 6571001112688136980522332 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_36 : alphaPart 553 36 = 6947948891768379488932716 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_37 : alphaPart 553 37 = 4731850888835889639910280 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_38 : alphaPart 553 38 = 5570723948349730434308025 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_39 : alphaPart 553 39 = 5690031321986349945123645 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_40 : alphaPart 553 40 = 4694434771646473192291061 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_41 : alphaPart 553 41 = 5518750688310493466348600 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_42 : alphaPart 553 42 = 5982520886629906627826288 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_43 : alphaPart 553 43 = 7225308720532748475987043 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_44 : alphaPart 553 44 = 5805331668400188467751090 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_45 : alphaPart 553 45 = 5633973471292281576464207 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_46 : alphaPart 553 46 = 5951440590527212239485770 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_47 : alphaPart 553 47 = 6034281028191489157802441 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_48 : alphaPart 553 48 = 5886124314764097468882631 := by
  rw [alpha_special_eq_553]
  decide +kernel
theorem alpha_part_553_49 : alphaPart 553 49 = 6089013481857728110321410 := by
  rw [alpha_special_eq_553]
  decide +kernel

def alphaValues553 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4563375763967724023917864 else (if b < 2 then 6612102381718698798258318 else 5511056230543870833240254)) else (if b < 4 then 5171842210273733910362484 else (if b < 5 then 6601492559344229866458039 else 4791055510165951296863249))) else (if b < 9 then (if b < 7 then 6356988387611646616875856 else (if b < 8 then 8351047746012029799833563 else 5139039012307511378159533)) else (if b < 10 then 5681792673513100623102618 else (if b < 11 then 7353900287880341173119974 else 5561540457167171779685081)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6224356037491088530093576 else (if b < 14 then 5118439196625784423298601 else 4814533772424171817569922)) else (if b < 16 then 6166385031843872294817913 else (if b < 17 then 5769062768620769860853638 else 6678075528226370414916966))) else (if b < 21 then (if b < 19 then 9000332850587207297101057 else (if b < 20 then 6168147088668433934186902 else 5872265534781855422667208)) else (if b < 23 then (if b < 22 then 5922672774474841552477328 else 4703966622006995898222065) else (if b < 24 then 5632390127367384968259890 else 7823666155076355439340439))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6318850507589688499770439 else (if b < 27 then 4660552304286434315800099 else 6341113509821841780096098)) else (if b < 29 then 6695851904609145606167901 else (if b < 30 then 7100457985594141813911994 else 6289008339207409190302034))) else (if b < 34 then (if b < 32 then 5784102331268295274980050 else (if b < 33 then 6586735746585321538035430 else 4944030158876800322667067)) else (if b < 35 then 3740937775185924956476141 else (if b < 36 then 6571001112688136980522332 else 6947948891768379488932716)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4731850888835889639910280 else (if b < 39 then 5570723948349730434308025 else 5690031321986349945123645)) else (if b < 41 then 4694434771646473192291061 else (if b < 42 then 5518750688310493466348600 else 5982520886629906627826288))) else (if b < 46 then (if b < 44 then 7225308720532748475987043 else (if b < 45 then 5805331668400188467751090 else 5633973471292281576464207)) else (if b < 48 then (if b < 47 then 5951440590527212239485770 else 6034281028191489157802441) else (if b < 49 then 5886124314764097468882631 else 6089013481857728110321410))))))

theorem alpha_row_553 : alphaRow 553 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 553 380000000000000000000000000 alphaValues553
  · intro b
    fin_cases b
    · exact alpha_part_553_0
    · exact alpha_part_553_1
    · exact alpha_part_553_2
    · exact alpha_part_553_3
    · exact alpha_part_553_4
    · exact alpha_part_553_5
    · exact alpha_part_553_6
    · exact alpha_part_553_7
    · exact alpha_part_553_8
    · exact alpha_part_553_9
    · exact alpha_part_553_10
    · exact alpha_part_553_11
    · exact alpha_part_553_12
    · exact alpha_part_553_13
    · exact alpha_part_553_14
    · exact alpha_part_553_15
    · exact alpha_part_553_16
    · exact alpha_part_553_17
    · exact alpha_part_553_18
    · exact alpha_part_553_19
    · exact alpha_part_553_20
    · exact alpha_part_553_21
    · exact alpha_part_553_22
    · exact alpha_part_553_23
    · exact alpha_part_553_24
    · exact alpha_part_553_25
    · exact alpha_part_553_26
    · exact alpha_part_553_27
    · exact alpha_part_553_28
    · exact alpha_part_553_29
    · exact alpha_part_553_30
    · exact alpha_part_553_31
    · exact alpha_part_553_32
    · exact alpha_part_553_33
    · exact alpha_part_553_34
    · exact alpha_part_553_35
    · exact alpha_part_553_36
    · exact alpha_part_553_37
    · exact alpha_part_553_38
    · exact alpha_part_553_39
    · exact alpha_part_553_40
    · exact alpha_part_553_41
    · exact alpha_part_553_42
    · exact alpha_part_553_43
    · exact alpha_part_553_44
    · exact alpha_part_553_45
    · exact alpha_part_553_46
    · exact alpha_part_553_47
    · exact alpha_part_553_48
    · exact alpha_part_553_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
