module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized903 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1162496450163830720243306 * (r9 col / rDen col % 65536) + 1209495325360970152074672 * (r490 col / rDen col % 65536) + 1205518428268554597672696 * (r983 col / rDen col % 65536))) + (1222514313156488831262268 * (r19 col / rDen col % 65536) + 1229287563193171907446528 * (r500 col / rDen col % 65536) + 1403830887625082232325120 * (r993 col / rDen col % 65536))) + (1287842780040356182829908 * (r29 col / rDen col % 65536) + 1159727660244605319447820 * (r510 col / rDen col % 65536) + 1195163900611880537225359 * (r1003 col / rDen col % 65536))) + (1239505361748190748210419 * (r39 col / rDen col % 65536) + 1252046173315380200173325 * (r520 col / rDen col % 65536) + 1244567743676957131547239 * (r1013 col / rDen col % 65536))) + (1185036740459174069654101 * (r49 col / rDen col % 65536) + 1196561958277361173642151 * (r530 col / rDen col % 65536) + 1302731985505035481931923 * (r1023 col / rDen col % 65536))) + (1098730095839418787324864 * (r59 col / rDen col % 65536) + 1250701966457734514736499 * (r540 col / rDen col % 65536) + 1190111865039618783831872 * (r1033 col / rDen col % 65536))) + (1141122003813506985714553 * (r69 col / rDen col % 65536) + 1104513064523154895954286 * (r550 col / rDen col % 65536) + 1305454985594076922071646 * (r1043 col / rDen col % 65536))) + (1375175514632575111487266 * (r79 col / rDen col % 65536) + 944387093665653950946316 * (r560 col / rDen col % 65536) + 1087967959953438546307480 * (r1053 col / rDen col % 65536))) + (1227593898189306984521464 * (r89 col / rDen col % 65536) + 1204942534439831812155040 * (r570 col / rDen col % 65536) + 1159880086161418226001088 * (r1063 col / rDen col % 65536))) + (1220003164694604712739350 * (r99 col / rDen col % 65536) + 1235940400969684822660864 * (r580 col / rDen col % 65536) + 1220779722623055919694464 * (r1073 col / rDen col % 65536))) + (1258558110048065191623751 * (r109 col / rDen col % 65536) + 1025156731166239283437486 * (r590 col / rDen col % 65536) + 1060148766860431232458706 * (r1083 col / rDen col % 65536))) + (1247908718128638476787108 * (r119 col / rDen col % 65536) + 1239933263218720805263431 * (r600 col / rDen col % 65536) + 1221569054869694624980316 * (r1093 col / rDen col % 65536))) + (1246261422976892625666906 * (r129 col / rDen col % 65536) + 1221380715646897348357436 * (r610 col / rDen col % 65536) + 1213476718198276585766598 * (r1103 col / rDen col % 65536))) + (736852856344091209706862 * (r139 col / rDen col % 65536) + 1324326880980646726010720 * (r620 col / rDen col % 65536) + 1113131795587510961637072 * (r1113 col / rDen col % 65536))) + (1245814072566852942923836 * (r149 col / rDen col % 65536) + 1167568715486423257815793 * (r630 col / rDen col % 65536) + 1147185167321170460358556 * (r1123 col / rDen col % 65536))) + (1476979837496215138142832 * (r159 col / rDen col % 65536) + 1174815931820117040894878 * (r640 col / rDen col % 65536) + 1169601573143979817780488 * (r1133 col / rDen col % 65536))) + (1201185719199665129650888 * (r169 col / rDen col % 65536) + 1184442077768168151686848 * (r650 col / rDen col % 65536) + 1291284389203471815000280 * (r1143 col / rDen col % 65536))) + (1252881163155669862398112 * (r179 col / rDen col % 65536) + 1252271737128618871987344 * (r660 col / rDen col % 65536) + 1232906180252091320132224 * (r1153 col / rDen col % 65536))) + (1219813456302507620894992 * (r189 col / rDen col % 65536) + 1222025092061849946637639 * (r670 col / rDen col % 65536) + 1262769217439481493749104 * (r1163 col / rDen col % 65536))) + (1204980053283147037539532 * (r199 col / rDen col % 65536) + 1247127434342777202747667 * (r680 col / rDen col % 65536) + 1173990744680038360387972 * (r1173 col / rDen col % 65536))) + (1199257787673810172916014 * (r209 col / rDen col % 65536) + 1201929403187257016261963 * (r690 col / rDen col % 65536) + 1209914002209447510273562 * (r1183 col / rDen col % 65536))) + (1097365365942264372953264 * (r219 col / rDen col % 65536) + 1160775405239622592338942 * (r700 col / rDen col % 65536) + 1352651199815376744718248 * (r1193 col / rDen col % 65536))) + (1216113814644798237258710 * (r229 col / rDen col % 65536) + 1187478905382182763493462 * (r710 col / rDen col % 65536) + 1187844197999529647957545 * (r1203 col / rDen col % 65536))) + (1226528741766527772421942 * (r239 col / rDen col % 65536) + 1261290315884103658567006 * (r720 col / rDen col % 65536) + 1241189558090781903235821 * (r1213 col / rDen col % 65536))) + (1188393016395885711692421 * (r249 col / rDen col % 65536) + 1288712612962353693414005 * (r730 col / rDen col % 65536) + 1147465725533026549396281 * (r1223 col / rDen col % 65536))) + (1014793052037512160280514 * (r259 col / rDen col % 65536) + 896923652674423222936285 * (r740 col / rDen col % 65536) + 1330199161321925419273258 * (r1233 col / rDen col % 65536))) + (1161506616711119299857446 * (r269 col / rDen col % 65536) + 1250297577686607586737626 * (r750 col / rDen col % 65536) + 1135634515559723824617116 * (r1243 col / rDen col % 65536))) + (1192362997467013533670933 * (r279 col / rDen col % 65536) + 1122605184070475997397504 * (r760 col / rDen col % 65536) + 1229143729554091237489152 * (r1253 col / rDen col % 65536))) + (1262930145216607893039604 * (r289 col / rDen col % 65536) + 1037775984972033256048702 * (r770 col / rDen col % 65536) + 1070488448553042849653718 * (r1263 col / rDen col % 65536))) + (1201310726986458279678440 * (r299 col / rDen col % 65536) + 1257279380349244254538259 * (r780 col / rDen col % 65536) + 1206934877738346727737464 * (r1273 col / rDen col % 65536))) + (1199910827240744665737760 * (r309 col / rDen col % 65536) + 1262448414485369357764480 * (r790 col / rDen col % 65536) + 1152870741581271040740892 * (r1283 col / rDen col % 65536))) + (1108491486791069455321832 * (r319 col / rDen col % 65536) + 1253636698117069606747968 * (r800 col / rDen col % 65536) + 1193691296341611225120288 * (r1293 col / rDen col % 65536))) + (1204435088899087117970284 * (r329 col / rDen col % 65536) + 1213539735895950223130419 * (r810 col / rDen col % 65536) + 1205778518517048576542532 * (r1303 col / rDen col % 65536))) + (1224511924748937170867962 * (r339 col / rDen col % 65536) + 1206327869237780781423152 * (r820 col / rDen col % 65536) + 1205454545309507725604320 * (r1313 col / rDen col % 65536))) + (1184128511236367491760512 * (r349 col / rDen col % 65536) + 1167716057134897925275156 * (r830 col / rDen col % 65536) + 1338270200943613856268256 * (r1323 col / rDen col % 65536))) + (1131971296217829342033796 * (r359 col / rDen col % 65536) + 1121895721490899071055351 * (r840 col / rDen col % 65536) + 1294749590096726378735836 * (r1333 col / rDen col % 65536))) + (1193366423756361778295888 * (r369 col / rDen col % 65536) + 1256838722970546158794048 * (r850 col / rDen col % 65536) + 1106001806431337867280640 * (r1343 col / rDen col % 65536))) + (1196703831718702693403139 * (r379 col / rDen col % 65536) + 1223803630339898638880292 * (r860 col / rDen col % 65536) + 1172375500237159157774924 * (r1353 col / rDen col % 65536))) + (1273268141374893756200920 * (r389 col / rDen col % 65536) + 1219654738094471457521232 * (r870 col / rDen col % 65536) + 1250757630976086743758270 * (r1363 col / rDen col % 65536))) + (1120458675204666940885656 * (r399 col / rDen col % 65536) + 1180152741018268655440786 * (r880 col / rDen col % 65536) + 1329839714799589453133488 * (r1373 col / rDen col % 65536))) + (1123842356874685482757196 * (r409 col / rDen col % 65536) + 1290667642398642490308272 * (r890 col / rDen col % 65536) + 1166380494738333631517456 * (r1383 col / rDen col % 65536))) + (1158798056033432299907920 * (r419 col / rDen col % 65536) + 1289598916608835201945576 * (r900 col / rDen col % 65536) + 1109926939081780048016776 * (r1393 col / rDen col % 65536))) + (1161373755624006452130028 * (r429 col / rDen col % 65536) + 1193107543299979169673136 * (r910 col / rDen col % 65536) + 1314690784996329882782596 * (r1403 col / rDen col % 65536))) + (1105156935868609835172977 * (r439 col / rDen col % 65536) + 1225652030553852664856352 * (r920 col / rDen col % 65536) + 1197283487156477883109920 * (r1413 col / rDen col % 65536))) + (1185562374282345869842140 * (r449 col / rDen col % 65536) + 1189514286760068707483366 * (r930 col / rDen col % 65536) + 1321508822769552416935386 * (r1423 col / rDen col % 65536))) + (1262183263454839187287244 * (r459 col / rDen col % 65536) + 1178388163129014348245670 * (r940 col / rDen col % 65536) + 1172537302040237542771794 * (r1433 col / rDen col % 65536))) + (1202156909222360185586433 * (r469 col / rDen col % 65536) + 1175030515516216518523076 * (r950 col / rDen col % 65536) + 1217263750881855670465476 * (r1443 col / rDen col % 65536))) + (1593078165976945365483736 * (r479 col / rDen col % 65536) + 1317912416735047377910196 * (r960 col / rDen col % 65536) + 1319887638600465829867384 * (r1453 col / rDen col % 65536))) + (838034513724679089160956 * (r489 col / rDen col % 65536) + 1233750537485426022432699 * (r970 col / rDen col % 65536) + 1185794792956246598925236 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 176759207806526094780683547 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_903 (col : Nat) : specialized903 col = jrNat 903 col := by
  rfl

def alphaSpecial903 (b : Nat) : Nat :=
  sumNat (fun j => (specialized903 (20*b+j) - if 903 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_903 (b : Nat) : alphaPart 903 b = alphaSpecial903 b := by
  unfold alphaPart alphaSpecial903
  simp only [specialized_correct_903]

theorem alpha_part_903_0 : alphaPart 903 0 = 4041066200569420269614907 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_1 : alphaPart 903 1 = 4842676343671959003967666 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_2 : alphaPart 903 2 = 4867481405188738928353406 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_3 : alphaPart 903 3 = 6065016424204575710404861 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_4 : alphaPart 903 4 = 6203028941631281664786196 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_5 : alphaPart 903 5 = 6559002324996116620422046 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_6 : alphaPart 903 6 = 3929417183263379455358100 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_7 : alphaPart 903 7 = 5812858970956961731274856 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_8 : alphaPart 903 8 = 6182919923063992125616117 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_9 : alphaPart 903 9 = 5041487190446033454158490 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_10 : alphaPart 903 10 = 6106698568899555870878122 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_11 : alphaPart 903 11 = 5261110231154059871199931 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_12 : alphaPart 903 12 = 4703161443528354370803978 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_13 : alphaPart 903 13 = 5876398883901510411037667 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_14 : alphaPart 903 14 = 5739656177839777847140833 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_15 : alphaPart 903 15 = 4754710474986971121392015 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_16 : alphaPart 903 16 = 5175156963499904322090200 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_17 : alphaPart 903 17 = 6131816738945541047533252 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_18 : alphaPart 903 18 = 7769835753580176712284507 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_19 : alphaPart 903 19 = 5831361104785862711058888 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_20 : alphaPart 903 20 = 4526254595831597419585856 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_21 : alphaPart 903 21 = 4530173386245865064093382 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_22 : alphaPart 903 22 = 4332992827007661848838400 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_23 : alphaPart 903 23 = 5398786322433948624755564 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_24 : alphaPart 903 24 = 4454177188551562067534049 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_25 : alphaPart 903 25 = 6477283063004316923800705 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_26 : alphaPart 903 26 = 4571552049580491100330895 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_27 : alphaPart 903 27 = 6810146297151335951121961 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_28 : alphaPart 903 28 = 4369275392370826975137824 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_29 : alphaPart 903 29 = 4057721003501303716097778 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_30 : alphaPart 903 30 = 5002686620234247880562450 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_31 : alphaPart 903 31 = 6669045321073840990710068 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_32 : alphaPart 903 32 = 6055114906514919350744030 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_33 : alphaPart 903 33 = 6579836032806268827694899 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_34 : alphaPart 903 34 = 5166715824416972785192434 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_35 : alphaPart 903 35 = 4172314125023681795260873 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_36 : alphaPart 903 36 = 4714305069308660504893961 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_37 : alphaPart 903 37 = 5778488522425247000957384 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_38 : alphaPart 903 38 = 4025365086131151667767417 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_39 : alphaPart 903 39 = 4879335928452737179688565 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_40 : alphaPart 903 40 = 5692630636384733193333294 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_41 : alphaPart 903 41 = 6390639145996300631537027 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_42 : alphaPart 903 42 = 5507870392539570118232002 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_43 : alphaPart 903 43 = 5147578244295391286413627 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_44 : alphaPart 903 44 = 7588318397846503518084195 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_45 : alphaPart 903 45 = 4445222123059587586866904 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_46 : alphaPart 903 46 = 5873220993376669285119655 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_47 : alphaPart 903 47 = 5052124138659249228365472 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_48 : alphaPart 903 48 = 6101718080408068238733739 := by
  rw [alpha_special_eq_903]
  decide +kernel
theorem alpha_part_903_49 : alphaPart 903 49 = 6147964239525505099832750 := by
  rw [alpha_special_eq_903]
  decide +kernel

def alphaValues903 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4041066200569420269614907 else (if b < 2 then 4842676343671959003967666 else 4867481405188738928353406)) else (if b < 4 then 6065016424204575710404861 else (if b < 5 then 6203028941631281664786196 else 6559002324996116620422046))) else (if b < 9 then (if b < 7 then 3929417183263379455358100 else (if b < 8 then 5812858970956961731274856 else 6182919923063992125616117)) else (if b < 10 then 5041487190446033454158490 else (if b < 11 then 6106698568899555870878122 else 5261110231154059871199931)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4703161443528354370803978 else (if b < 14 then 5876398883901510411037667 else 5739656177839777847140833)) else (if b < 16 then 4754710474986971121392015 else (if b < 17 then 5175156963499904322090200 else 6131816738945541047533252))) else (if b < 21 then (if b < 19 then 7769835753580176712284507 else (if b < 20 then 5831361104785862711058888 else 4526254595831597419585856)) else (if b < 23 then (if b < 22 then 4530173386245865064093382 else 4332992827007661848838400) else (if b < 24 then 5398786322433948624755564 else 4454177188551562067534049))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6477283063004316923800705 else (if b < 27 then 4571552049580491100330895 else 6810146297151335951121961)) else (if b < 29 then 4369275392370826975137824 else (if b < 30 then 4057721003501303716097778 else 5002686620234247880562450))) else (if b < 34 then (if b < 32 then 6669045321073840990710068 else (if b < 33 then 6055114906514919350744030 else 6579836032806268827694899)) else (if b < 35 then 5166715824416972785192434 else (if b < 36 then 4172314125023681795260873 else 4714305069308660504893961)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5778488522425247000957384 else (if b < 39 then 4025365086131151667767417 else 4879335928452737179688565)) else (if b < 41 then 5692630636384733193333294 else (if b < 42 then 6390639145996300631537027 else 5507870392539570118232002))) else (if b < 46 then (if b < 44 then 5147578244295391286413627 else (if b < 45 then 7588318397846503518084195 else 4445222123059587586866904)) else (if b < 48 then (if b < 47 then 5873220993376669285119655 else 5052124138659249228365472) else (if b < 49 then 6101718080408068238733739 else 6147964239525505099832750))))))

theorem alpha_row_903 : alphaRow 903 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 903 380000000000000000000000000 alphaValues903
  · intro b
    fin_cases b
    · exact alpha_part_903_0
    · exact alpha_part_903_1
    · exact alpha_part_903_2
    · exact alpha_part_903_3
    · exact alpha_part_903_4
    · exact alpha_part_903_5
    · exact alpha_part_903_6
    · exact alpha_part_903_7
    · exact alpha_part_903_8
    · exact alpha_part_903_9
    · exact alpha_part_903_10
    · exact alpha_part_903_11
    · exact alpha_part_903_12
    · exact alpha_part_903_13
    · exact alpha_part_903_14
    · exact alpha_part_903_15
    · exact alpha_part_903_16
    · exact alpha_part_903_17
    · exact alpha_part_903_18
    · exact alpha_part_903_19
    · exact alpha_part_903_20
    · exact alpha_part_903_21
    · exact alpha_part_903_22
    · exact alpha_part_903_23
    · exact alpha_part_903_24
    · exact alpha_part_903_25
    · exact alpha_part_903_26
    · exact alpha_part_903_27
    · exact alpha_part_903_28
    · exact alpha_part_903_29
    · exact alpha_part_903_30
    · exact alpha_part_903_31
    · exact alpha_part_903_32
    · exact alpha_part_903_33
    · exact alpha_part_903_34
    · exact alpha_part_903_35
    · exact alpha_part_903_36
    · exact alpha_part_903_37
    · exact alpha_part_903_38
    · exact alpha_part_903_39
    · exact alpha_part_903_40
    · exact alpha_part_903_41
    · exact alpha_part_903_42
    · exact alpha_part_903_43
    · exact alpha_part_903_44
    · exact alpha_part_903_45
    · exact alpha_part_903_46
    · exact alpha_part_903_47
    · exact alpha_part_903_48
    · exact alpha_part_903_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
