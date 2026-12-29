module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized403 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1162496450163830720243306 * (r4 col / rDen col % 65536) + 1226042069874585764855886 * (r490 col / rDen col % 65536) + 1106518138238743437688251 * (r983 col / rDen col % 65536))) + (1222514313156488831262268 * (r14 col / rDen col % 65536) + 1224552749892391047100963 * (r500 col / rDen col % 65536) + 1358508683028714464889940 * (r993 col / rDen col % 65536))) + (1287842780040356182829908 * (r24 col / rDen col % 65536) + 1089407144348953569700960 * (r510 col / rDen col % 65536) + 1175493545940500314073464 * (r1003 col / rDen col % 65536))) + (1239505361748190748210419 * (r34 col / rDen col % 65536) + 1163360389681305739359051 * (r520 col / rDen col % 65536) + 1171262872672648193968801 * (r1013 col / rDen col % 65536))) + (1185036740459174069654101 * (r44 col / rDen col % 65536) + 1214999038430350413724851 * (r530 col / rDen col % 65536) + 1162847547125512981537807 * (r1023 col / rDen col % 65536))) + (1098730095839418787324864 * (r54 col / rDen col % 65536) + 1317703654724202338443645 * (r540 col / rDen col % 65536) + 1159937547522291931651264 * (r1033 col / rDen col % 65536))) + (1141122003813506985714553 * (r64 col / rDen col % 65536) + 1272980102976997346529868 * (r550 col / rDen col % 65536) + 1149707896048071633439660 * (r1043 col / rDen col % 65536))) + (1375175514632575111487266 * (r74 col / rDen col % 65536) + 1202784774766160699552191 * (r560 col / rDen col % 65536) + 1206117884261158840993630 * (r1053 col / rDen col % 65536))) + (1227593898189306984521464 * (r84 col / rDen col % 65536) + 1213285213628208930229322 * (r570 col / rDen col % 65536) + 1262602538058076566984844 * (r1063 col / rDen col % 65536))) + (1220003164694604712739350 * (r94 col / rDen col % 65536) + 1131978287446333494591100 * (r580 col / rDen col % 65536) + 1175161513920879326702650 * (r1073 col / rDen col % 65536))) + (1258558110048065191623751 * (r104 col / rDen col % 65536) + 1314384325741739805058696 * (r590 col / rDen col % 65536) + 1294303648181583209474936 * (r1083 col / rDen col % 65536))) + (1247908718128638476787108 * (r114 col / rDen col % 65536) + 1163756379419602825567932 * (r600 col / rDen col % 65536) + 1190508053028738525250544 * (r1093 col / rDen col % 65536))) + (1246261422976892625666906 * (r124 col / rDen col % 65536) + 1333408375506043793118846 * (r610 col / rDen col % 65536) + 1254410541913983545443475 * (r1103 col / rDen col % 65536))) + (736852856344091209706862 * (r134 col / rDen col % 65536) + 1548074191509948250166890 * (r620 col / rDen col % 65536) + 927399922872182418008227 * (r1113 col / rDen col % 65536))) + (1245814072566852942923836 * (r144 col / rDen col % 65536) + 1164031131719096411369926 * (r630 col / rDen col % 65536) + 1141904025569551755131176 * (r1123 col / rDen col % 65536))) + (1476979837496215138142832 * (r154 col / rDen col % 65536) + 1293632953321989218872644 * (r640 col / rDen col % 65536) + 1306582083504960731366384 * (r1133 col / rDen col % 65536))) + (1201185719199665129650888 * (r164 col / rDen col % 65536) + 1206244075527818182993888 * (r650 col / rDen col % 65536) + 1217946687763711336520060 * (r1143 col / rDen col % 65536))) + (1252881163155669862398112 * (r174 col / rDen col % 65536) + 1115426996621294708848636 * (r660 col / rDen col % 65536) + 1157199252889290868464736 * (r1153 col / rDen col % 65536))) + (1219813456302507620894992 * (r184 col / rDen col % 65536) + 1212123091712094747658156 * (r670 col / rDen col % 65536) + 1222067923055241538277056 * (r1163 col / rDen col % 65536))) + (1204980053283147037539532 * (r194 col / rDen col % 65536) + 1174394143292500443976876 * (r680 col / rDen col % 65536) + 1240504764863813039775376 * (r1173 col / rDen col % 65536))) + (1199257787673810172916014 * (r204 col / rDen col % 65536) + 1227910180721301560485808 * (r690 col / rDen col % 65536) + 1206244444740205635693472 * (r1183 col / rDen col % 65536))) + (1097365365942264372953264 * (r214 col / rDen col % 65536) + 1100993685663069767288820 * (r700 col / rDen col % 65536) + 1531095154799374828387824 * (r1193 col / rDen col % 65536))) + (1216113814644798237258710 * (r224 col / rDen col % 65536) + 1202658191295233242649244 * (r710 col / rDen col % 65536) + 1202764944104916504645498 * (r1203 col / rDen col % 65536))) + (1226528741766527772421942 * (r234 col / rDen col % 65536) + 1250940525509730963859822 * (r720 col / rDen col % 65536) + 1234812662413158026334725 * (r1213 col / rDen col % 65536))) + (1188393016395885711692421 * (r244 col / rDen col % 65536) + 1229814416555086982053323 * (r730 col / rDen col % 65536) + 1192835247737675463453191 * (r1223 col / rDen col % 65536))) + (1014793052037512160280514 * (r254 col / rDen col % 65536) + 1159950615674812231572145 * (r740 col / rDen col % 65536) + 1227962183050259423643538 * (r1233 col / rDen col % 65536))) + (1161506616711119299857446 * (r264 col / rDen col % 65536) + 1234362304807463967876976 * (r750 col / rDen col % 65536) + 1163864327011083106123936 * (r1243 col / rDen col % 65536))) + (1192362997467013533670933 * (r274 col / rDen col % 65536) + 1116839951323777145209615 * (r760 col / rDen col % 65536) + 1230494055066849698712339 * (r1253 col / rDen col % 65536))) + (1262930145216607893039604 * (r284 col / rDen col % 65536) + 1341241848617993690713696 * (r770 col / rDen col % 65536) + 1315951825469592009026016 * (r1263 col / rDen col % 65536))) + (1201310726986458279678440 * (r294 col / rDen col % 65536) + 1216071208457043113230694 * (r780 col / rDen col % 65536) + 1208631610591497209168624 * (r1273 col / rDen col % 65536))) + (1199910827240744665737760 * (r304 col / rDen col % 65536) + 1164461055578192521093568 * (r790 col / rDen col % 65536) + 1255494485125275102746494 * (r1283 col / rDen col % 65536))) + (1108491486791069455321832 * (r314 col / rDen col % 65536) + 1379518301917330445640720 * (r800 col / rDen col % 65536) + 1150799134814630199441960 * (r1293 col / rDen col % 65536))) + (1204435088899087117970284 * (r324 col / rDen col % 65536) + 1225581681642026668979266 * (r810 col / rDen col % 65536) + 1197564318962309135610456 * (r1303 col / rDen col % 65536))) + (1224511924748937170867962 * (r334 col / rDen col % 65536) + 1182705180647956710764416 * (r820 col / rDen col % 65536) + 1173890881641990646356736 * (r1313 col / rDen col % 65536))) + (1184128511236367491760512 * (r344 col / rDen col % 65536) + 1205219236120895011407232 * (r830 col / rDen col % 65536) + 1220559610250454225175552 * (r1323 col / rDen col % 65536))) + (1131971296217829342033796 * (r354 col / rDen col % 65536) + 1147042336656960539402041 * (r840 col / rDen col % 65536) + 1269951533160775117683684 * (r1333 col / rDen col % 65536))) + (1193366423756361778295888 * (r364 col / rDen col % 65536) + 1239513942883439070824154 * (r850 col / rDen col % 65536) + 1143218000174329336851912 * (r1343 col / rDen col % 65536))) + (1196703831718702693403139 * (r374 col / rDen col % 65536) + 1216645538445169927043479 * (r860 col / rDen col % 65536) + 1189960785445905843214285 * (r1353 col / rDen col % 65536))) + (1273268141374893756200920 * (r384 col / rDen col % 65536) + 1291055659303191761315688 * (r870 col / rDen col % 65536) + 1529148213647508969662839 * (r1363 col / rDen col % 65536))) + (1120458675204666940885656 * (r394 col / rDen col % 65536) + 1100447502913576716382096 * (r880 col / rDen col % 65536) + 1664787216979702294445440 * (r1373 col / rDen col % 65536))) + (1123842356874685482757196 * (r404 col / rDen col % 65536) + 1104663581239450406774524 * (r890 col / rDen col % 65536) + 1263192664332817866363316 * (r1383 col / rDen col % 65536))) + (1158798056033432299907920 * (r414 col / rDen col % 65536) + 1246184201752434969261148 * (r900 col / rDen col % 65536) + 1163203785137971015360204 * (r1393 col / rDen col % 65536))) + (1161373755624006452130028 * (r424 col / rDen col % 65536) + 1190119259626729456271128 * (r910 col / rDen col % 65536) + 1334671199610736649313330 * (r1403 col / rDen col % 65536))) + (1105156935868609835172977 * (r434 col / rDen col % 65536) + 1276904323585713254531921 * (r920 col / rDen col % 65536) + 1161609165166418532887081 * (r1413 col / rDen col % 65536))) + (1185562374282345869842140 * (r444 col / rDen col % 65536) + 1217592747911790831041534 * (r930 col / rDen col % 65536) + 1158659371151564817167298 * (r1423 col / rDen col % 65536))) + (1262183263454839187287244 * (r454 col / rDen col % 65536) + 1107300405489395165842982 * (r940 col / rDen col % 65536) + 1087829488282102166056658 * (r1433 col / rDen col % 65536))) + (1202156909222360185586433 * (r464 col / rDen col % 65536) + 1275560759410482563386502 * (r950 col / rDen col % 65536) + 1192534240816561386638598 * (r1443 col / rDen col % 65536))) + (1593078165976945365483736 * (r474 col / rDen col % 65536) + 1414218327424352523286416 * (r960 col / rDen col % 65536) + 1417938952353896134053472 * (r1453 col / rDen col % 65536))) + (838034513724679089160956 * (r484 col / rDen col % 65536) + 1064021412346406107997008 * (r970 col / rDen col % 65536) + 1343943978728588310145216 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178505956560222189344810253 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_403 (col : Nat) : specialized403 col = jrNat 403 col := by
  rfl

def alphaSpecial403 (b : Nat) : Nat :=
  sumNat (fun j => (specialized403 (20*b+j) - if 403 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_403 (b : Nat) : alphaPart 403 b = alphaSpecial403 b := by
  unfold alphaPart alphaSpecial403
  simp only [specialized_correct_403]

theorem alpha_part_403_0 : alphaPart 403 0 = 5820415756174966373762030 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_1 : alphaPart 403 1 = 5730045563633013407116460 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_2 : alphaPart 403 2 = 6069347619238349002865911 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_3 : alphaPart 403 3 = 6965209120680264144882430 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_4 : alphaPart 403 4 = 5775012677175455171506079 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_5 : alphaPart 403 5 = 6792246777444520610876106 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_6 : alphaPart 403 6 = 5300302944140410144924020 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_7 : alphaPart 403 7 = 5966842109162107192811125 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_8 : alphaPart 403 8 = 5264452610464918216275784 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_9 : alphaPart 403 9 = 6681692696016483480697976 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_10 : alphaPart 403 10 = 5579385545375359112564990 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_11 : alphaPart 403 11 = 7204897872251487774987975 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_12 : alphaPart 403 12 = 4449298221193766007491928 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_13 : alphaPart 403 13 = 6842726878967871631415271 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_14 : alphaPart 403 14 = 8342443187244689185284874 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_15 : alphaPart 403 15 = 7198095955877478023398203 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_16 : alphaPart 403 16 = 6533796213987028973394889 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_17 : alphaPart 403 17 = 5920012958262429781430003 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_18 : alphaPart 403 18 = 6294300819825957721850262 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_19 : alphaPart 403 19 = 4782745621370315319683663 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_20 : alphaPart 403 20 = 6012239304378721115475241 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_21 : alphaPart 403 21 = 7619498522902703043291538 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_22 : alphaPart 403 22 = 6721329954981895062315523 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_23 : alphaPart 403 23 = 6914201232471644355528046 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_24 : alphaPart 403 24 = 5166619914025491806136088 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_25 : alphaPart 403 25 = 7579844528286831840932156 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_26 : alphaPart 403 26 = 5287148916707121558886896 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_27 : alphaPart 403 27 = 6337578199867426665536236 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_28 : alphaPart 403 28 = 5435911735286542764540451 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_29 : alphaPart 403 29 = 6013070169976474685911380 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_30 : alphaPart 403 30 = 5181341668469675085290603 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_31 : alphaPart 403 31 = 6176376894018862642365541 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_32 : alphaPart 403 32 = 8259006754633689951110644 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_33 : alphaPart 403 33 = 6468475503551122999090921 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_34 : alphaPart 403 34 = 5216194995574107243974740 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_35 : alphaPart 403 35 = 4591774454587107657362476 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_36 : alphaPart 403 36 = 5812188393402487621948731 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_37 : alphaPart 403 37 = 6650938208729530462924518 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_38 : alphaPart 403 38 = 5179852080236468240449037 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_39 : alphaPart 403 39 = 6576391451630937679423969 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_40 : alphaPart 403 40 = 4859666396317254962079585 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_41 : alphaPart 403 41 = 5891090966381883641857782 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_42 : alphaPart 403 42 = 7063745678078108698958061 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_43 : alphaPart 403 43 = 5511351120581859093136126 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_44 : alphaPart 403 44 = 4244049006281258528723386 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_45 : alphaPart 403 45 = 6339289182170909162458890 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_46 : alphaPart 403 46 = 7873497070047950547555971 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_47 : alphaPart 403 47 = 7604543299847459885425794 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_48 : alphaPart 403 48 = 5821158490747467623122217 := by
  rw [alpha_special_eq_403]
  decide +kernel
theorem alpha_part_403_49 : alphaPart 403 49 = 6305200283515381157230761 := by
  rw [alpha_special_eq_403]
  decide +kernel

def alphaValues403 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5820415756174966373762030 else (if b < 2 then 5730045563633013407116460 else 6069347619238349002865911)) else (if b < 4 then 6965209120680264144882430 else (if b < 5 then 5775012677175455171506079 else 6792246777444520610876106))) else (if b < 9 then (if b < 7 then 5300302944140410144924020 else (if b < 8 then 5966842109162107192811125 else 5264452610464918216275784)) else (if b < 10 then 6681692696016483480697976 else (if b < 11 then 5579385545375359112564990 else 7204897872251487774987975)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4449298221193766007491928 else (if b < 14 then 6842726878967871631415271 else 8342443187244689185284874)) else (if b < 16 then 7198095955877478023398203 else (if b < 17 then 6533796213987028973394889 else 5920012958262429781430003))) else (if b < 21 then (if b < 19 then 6294300819825957721850262 else (if b < 20 then 4782745621370315319683663 else 6012239304378721115475241)) else (if b < 23 then (if b < 22 then 7619498522902703043291538 else 6721329954981895062315523) else (if b < 24 then 6914201232471644355528046 else 5166619914025491806136088))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7579844528286831840932156 else (if b < 27 then 5287148916707121558886896 else 6337578199867426665536236)) else (if b < 29 then 5435911735286542764540451 else (if b < 30 then 6013070169976474685911380 else 5181341668469675085290603))) else (if b < 34 then (if b < 32 then 6176376894018862642365541 else (if b < 33 then 8259006754633689951110644 else 6468475503551122999090921)) else (if b < 35 then 5216194995574107243974740 else (if b < 36 then 4591774454587107657362476 else 5812188393402487621948731)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6650938208729530462924518 else (if b < 39 then 5179852080236468240449037 else 6576391451630937679423969)) else (if b < 41 then 4859666396317254962079585 else (if b < 42 then 5891090966381883641857782 else 7063745678078108698958061))) else (if b < 46 then (if b < 44 then 5511351120581859093136126 else (if b < 45 then 4244049006281258528723386 else 6339289182170909162458890)) else (if b < 48 then (if b < 47 then 7873497070047950547555971 else 7604543299847459885425794) else (if b < 49 then 5821158490747467623122217 else 6305200283515381157230761))))))

theorem alpha_row_403 : alphaRow 403 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 403 380000000000000000000000000 alphaValues403
  · intro b
    fin_cases b
    · exact alpha_part_403_0
    · exact alpha_part_403_1
    · exact alpha_part_403_2
    · exact alpha_part_403_3
    · exact alpha_part_403_4
    · exact alpha_part_403_5
    · exact alpha_part_403_6
    · exact alpha_part_403_7
    · exact alpha_part_403_8
    · exact alpha_part_403_9
    · exact alpha_part_403_10
    · exact alpha_part_403_11
    · exact alpha_part_403_12
    · exact alpha_part_403_13
    · exact alpha_part_403_14
    · exact alpha_part_403_15
    · exact alpha_part_403_16
    · exact alpha_part_403_17
    · exact alpha_part_403_18
    · exact alpha_part_403_19
    · exact alpha_part_403_20
    · exact alpha_part_403_21
    · exact alpha_part_403_22
    · exact alpha_part_403_23
    · exact alpha_part_403_24
    · exact alpha_part_403_25
    · exact alpha_part_403_26
    · exact alpha_part_403_27
    · exact alpha_part_403_28
    · exact alpha_part_403_29
    · exact alpha_part_403_30
    · exact alpha_part_403_31
    · exact alpha_part_403_32
    · exact alpha_part_403_33
    · exact alpha_part_403_34
    · exact alpha_part_403_35
    · exact alpha_part_403_36
    · exact alpha_part_403_37
    · exact alpha_part_403_38
    · exact alpha_part_403_39
    · exact alpha_part_403_40
    · exact alpha_part_403_41
    · exact alpha_part_403_42
    · exact alpha_part_403_43
    · exact alpha_part_403_44
    · exact alpha_part_403_45
    · exact alpha_part_403_46
    · exact alpha_part_403_47
    · exact alpha_part_403_48
    · exact alpha_part_403_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
