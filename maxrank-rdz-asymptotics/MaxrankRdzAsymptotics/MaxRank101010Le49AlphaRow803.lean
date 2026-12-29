module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized803 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1162496450163830720243306 * (r8 col / rDen col % 65536) + 1202445502422355672300708 * (r490 col / rDen col % 65536) + 1247697995071399014980266 * (r983 col / rDen col % 65536))) + (1222514313156488831262268 * (r18 col / rDen col % 65536) + 1225104344337777656382301 * (r500 col / rDen col % 65536) + 1363788611659460903349676 * (r993 col / rDen col % 65536))) + (1287842780040356182829908 * (r28 col / rDen col % 65536) + 831962842131753434196832 * (r510 col / rDen col % 65536) + 1103480127548450989094968 * (r1003 col / rDen col % 65536))) + (1239505361748190748210419 * (r38 col / rDen col % 65536) + 1253488506742364658840938 * (r520 col / rDen col % 65536) + 1245759930986780658286270 * (r1013 col / rDen col % 65536))) + (1185036740459174069654101 * (r48 col / rDen col % 65536) + 1194125049155892354160351 * (r530 col / rDen col % 65536) + 1321221120498752636615467 * (r1023 col / rDen col % 65536))) + (1098730095839418787324864 * (r58 col / rDen col % 65536) + 1033107088736893665876490 * (r540 col / rDen col % 65536) + 1288106066385415636792704 * (r1033 col / rDen col % 65536))) + (1141122003813506985714553 * (r68 col / rDen col % 65536) + 1335277438192416808514751 * (r550 col / rDen col % 65536) + 1092114263873360943448951 * (r1043 col / rDen col % 65536))) + (1375175514632575111487266 * (r78 col / rDen col % 65536) + 1060996661109580273846366 * (r560 col / rDen col % 65536) + 1141286594657815081153660 * (r1053 col / rDen col % 65536))) + (1227593898189306984521464 * (r88 col / rDen col % 65536) + 1203988279931247054884966 * (r570 col / rDen col % 65536) + 1148130459855299252638996 * (r1063 col / rDen col % 65536))) + (1220003164694604712739350 * (r98 col / rDen col % 65536) + 1241027959927137588441058 * (r580 col / rDen col % 65536) + 1223012125547930842152083 * (r1073 col / rDen col % 65536))) + (1258558110048065191623751 * (r108 col / rDen col % 65536) + 1216267797046567894609396 * (r590 col / rDen col % 65536) + 1214869788608187340769036 * (r1083 col / rDen col % 65536))) + (1247908718128638476787108 * (r118 col / rDen col % 65536) + 1183445948526979109753298 * (r600 col / rDen col % 65536) + 1198536443162215320417992 * (r1093 col / rDen col % 65536))) + (1246261422976892625666906 * (r128 col / rDen col % 65536) + 1119692639167060145685876 * (r610 col / rDen col % 65536) + 1176320878275809979513266 * (r1103 col / rDen col % 65536))) + (736852856344091209706862 * (r138 col / rDen col % 65536) + 1016542907809200986048608 * (r620 col / rDen col % 65536) + 1368622212851815002858064 * (r1113 col / rDen col % 65536))) + (1245814072566852942923836 * (r148 col / rDen col % 65536) + 1229846956655092380242635 * (r630 col / rDen col % 65536) + 1240158292845705770472436 * (r1123 col / rDen col % 65536))) + (1476979837496215138142832 * (r158 col / rDen col % 65536) + 1378529208271124311130556 * (r640 col / rDen col % 65536) + 1404456379491123274301456 * (r1133 col / rDen col % 65536))) + (1201185719199665129650888 * (r168 col / rDen col % 65536) + 1220574877073621520296248 * (r650 col / rDen col % 65536) + 1169740644595332728880455 * (r1143 col / rDen col % 65536))) + (1252881163155669862398112 * (r178 col / rDen col % 65536) + 1280806748265874609764370 * (r660 col / rDen col % 65536) + 1248692669432866954158160 * (r1153 col / rDen col % 65536))) + (1219813456302507620894992 * (r188 col / rDen col % 65536) + 1197259229193146009232754 * (r670 col / rDen col % 65536) + 1160971334214426202080544 * (r1163 col / rDen col % 65536))) + (1204980053283147037539532 * (r198 col / rDen col % 65536) + 1201773402947311176520972 * (r680 col / rDen col % 65536) + 1215466648163744381089552 * (r1173 col / rDen col % 65536))) + (1199257787673810172916014 * (r208 col / rDen col % 65536) + 1184367882528946371594639 * (r690 col / rDen col % 65536) + 1212394413321797971790290 * (r1183 col / rDen col % 65536))) + (1097365365942264372953264 * (r218 col / rDen col % 65536) + 1196472368382671827522406 * (r700 col / rDen col % 65536) + 1246098438715776697427336 * (r1193 col / rDen col % 65536))) + (1216113814644798237258710 * (r228 col / rDen col % 65536) + 1197052415203629621521812 * (r710 col / rDen col % 65536) + 1197254647885082244909070 * (r1203 col / rDen col % 65536))) + (1226528741766527772421942 * (r238 col / rDen col % 65536) + 1176429980277643890233164 * (r720 col / rDen col % 65536) + 1188903909033532863294898 * (r1213 col / rDen col % 65536))) + (1188393016395885711692421 * (r248 col / rDen col % 65536) + 1177807174578847057114522 * (r730 col / rDen col % 65536) + 1232896639487736790878946 * (r1223 col / rDen col % 65536))) + (1014793052037512160280514 * (r258 col / rDen col % 65536) + 1111037002581256766392391 * (r740 col / rDen col % 65536) + 1246974606499132653569246 * (r1233 col / rDen col % 65536))) + (1161506616711119299857446 * (r268 col / rDen col % 65536) + 1213216130104246353293826 * (r750 col / rDen col % 65536) + 1201325406549334322703756 * (r1243 col / rDen col % 65536))) + (1192362997467013533670933 * (r278 col / rDen col % 65536) + 992983447887432640857340 * (r760 col / rDen col % 65536) + 1259503568448059971441164 * (r1253 col / rDen col % 65536))) + (1262930145216607893039604 * (r288 col / rDen col % 65536) + 1279462821745262920122418 * (r770 col / rDen col % 65536) + 1265980839024505589830490 * (r1263 col / rDen col % 65536))) + (1201310726986458279678440 * (r298 col / rDen col % 65536) + 1246464018157705256519810 * (r780 col / rDen col % 65536) + 1207380196700738718424400 * (r1273 col / rDen col % 65536))) + (1199910827240744665737760 * (r308 col / rDen col % 65536) + 1212793727991342338556192 * (r790 col / rDen col % 65536) + 1204874896702424384502865 * (r1283 col / rDen col % 65536))) + (1108491486791069455321832 * (r318 col / rDen col % 65536) + 1050606007211915296279228 * (r800 col / rDen col % 65536) + 1262870786643119374877398 * (r1293 col / rDen col % 65536))) + (1204435088899087117970284 * (r328 col / rDen col % 65536) + 1224603303042052078048816 * (r810 col / rDen col % 65536) + 1198231702558759601109056 * (r1303 col / rDen col % 65536))) + (1224511924748937170867962 * (r338 col / rDen col % 65536) + 1228518648173857498545253 * (r820 col / rDen col % 65536) + 1235104950266387545321714 * (r1313 col / rDen col % 65536))) + (1184128511236367491760512 * (r348 col / rDen col % 65536) + 1234780150681511103107452 * (r830 col / rDen col % 65536) + 1127777269967798009056672 * (r1323 col / rDen col % 65536))) + (1131971296217829342033796 * (r358 col / rDen col % 65536) + 982851682850047979134306 * (r840 col / rDen col % 65536) + 1431866333803607991944072 * (r1333 col / rDen col % 65536))) + (1193366423756361778295888 * (r368 col / rDen col % 65536) + 1218287561178735198932114 * (r850 col / rDen col % 65536) + 1188815412090272342747432 * (r1343 col / rDen col % 65536))) + (1196703831718702693403139 * (r378 col / rDen col % 65536) + 1193535163577654599103623 * (r860 col / rDen col % 65536) + 1246736046130333099052317 * (r1353 col / rDen col % 65536))) + (1273268141374893756200920 * (r388 col / rDen col % 65536) + 1169926320717085166635792 * (r870 col / rDen col % 65536) + 1056867652322317381352710 * (r1363 col / rDen col % 65536))) + (1120458675204666940885656 * (r398 col / rDen col % 65536) + 1246100310611139791895021 * (r880 col / rDen col % 65536) + 1052706439305603370172600 * (r1373 col / rDen col % 65536))) + (1123842356874685482757196 * (r408 col / rDen col % 65536) + 974034960154775947419256 * (r890 col / rDen col % 65536) + 1331182793900578392505576 * (r1383 col / rDen col % 65536))) + (1158798056033432299907920 * (r418 col / rDen col % 65536) + 1162754520696358194859468 * (r900 col / rDen col % 65536) + 1265585438198314627301884 * (r1393 col / rDen col % 65536))) + (1161373755624006452130028 * (r428 col / rDen col % 65536) + 1197359454564453950711356 * (r910 col / rDen col % 65536) + 1286261439172047597309661 * (r1403 col / rDen col % 65536))) + (1105156935868609835172977 * (r438 col / rDen col % 65536) + 1449746466202361811609576 * (r920 col / rDen col % 65536) + 1041301840666322162980776 * (r1413 col / rDen col % 65536))) + (1185562374282345869842140 * (r448 col / rDen col % 65536) + 1188253156174330226634022 * (r930 col / rDen col % 65536) + 1328823127609708764424090 * (r1423 col / rDen col % 65536))) + (1262183263454839187287244 * (r458 col / rDen col % 65536) + 1234834066225511487028734 * (r940 col / rDen col % 65536) + 1239797955712101634442202 * (r1433 col / rDen col % 65536))) + (1202156909222360185586433 * (r468 col / rDen col % 65536) + 1186396928448210215366040 * (r950 col / rDen col % 65536) + 1214467718443063770124184 * (r1443 col / rDen col % 65536))) + (1593078165976945365483736 * (r478 col / rDen col % 65536) + 938153654516104505694546 * (r960 col / rDen col % 65536) + 933246307051550061594124 * (r1453 col / rDen col % 65536))) + (838034513724679089160956 * (r488 col / rDen col % 65536) + 1098979533151413697764914 * (r970 col / rDen col % 65536) + 1311370910689058830732536 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 175862357055216620765000963 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_803 (col : Nat) : specialized803 col = jrNat 803 col := by
  rfl

def alphaSpecial803 (b : Nat) : Nat :=
  sumNat (fun j => (specialized803 (20*b+j) - if 803 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_803 (b : Nat) : alphaPart 803 b = alphaSpecial803 b := by
  unfold alphaPart alphaSpecial803
  simp only [specialized_correct_803]

theorem alpha_part_803_0 : alphaPart 803 0 = 6595298127310534967108475 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_1 : alphaPart 803 1 = 6591689895231706975636334 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_2 : alphaPart 803 2 = 7433658354146873461091453 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_3 : alphaPart 803 3 = 6499929969331349248978036 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_4 : alphaPart 803 4 = 7780850846193800418616293 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_5 : alphaPart 803 5 = 7767576019382085630591240 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_6 : alphaPart 803 6 = 5721049135666749563170251 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_7 : alphaPart 803 7 = 4781293330757101364897328 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_8 : alphaPart 803 8 = 4493723537446074678158745 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_9 : alphaPart 803 9 = 6027728546644444576981992 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_10 : alphaPart 803 10 = 6438462046872508389863633 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_11 : alphaPart 803 11 = 7272037897519816196671430 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_12 : alphaPart 803 12 = 7966628828079935580625624 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_13 : alphaPart 803 13 = 7389911997542807939139762 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_14 : alphaPart 803 14 = 6741620513015242672882895 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_15 : alphaPart 803 15 = 5188779542889781894842451 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_16 : alphaPart 803 16 = 5942256635792636423690672 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_17 : alphaPart 803 17 = 8202432875158748472798273 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_18 : alphaPart 803 18 = 9239064018744898572649736 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_19 : alphaPart 803 19 = 5424209865091687663126396 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_20 : alphaPart 803 20 = 6722112984001499486967787 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_21 : alphaPart 803 21 = 6228662822198502215480663 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_22 : alphaPart 803 22 = 5248128907642776131974548 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_23 : alphaPart 803 23 = 7420520690301175006528347 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_24 : alphaPart 803 24 = 6406226709540987363670997 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_25 : alphaPart 803 25 = 7378992989879620018302877 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_26 : alphaPart 803 26 = 5836978416797189419329872 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_27 : alphaPart 803 27 = 7473740219133994741359910 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_28 : alphaPart 803 28 = 5095095632033821296984633 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_29 : alphaPart 803 29 = 7635546527906658859293718 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_30 : alphaPart 803 30 = 6066257219894897552662257 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_31 : alphaPart 803 31 = 5738355545456090592260908 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_32 : alphaPart 803 32 = 6123628933634272279804465 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_33 : alphaPart 803 33 = 5195206078908260391115780 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_34 : alphaPart 803 34 = 4573619896583134214398502 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_35 : alphaPart 803 35 = 6865856769363511100255808 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_36 : alphaPart 803 36 = 6624874536072497605276602 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_37 : alphaPart 803 37 = 5103640376644566094602686 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_38 : alphaPart 803 38 = 4222296002027332955516649 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_39 : alphaPart 803 39 = 6791711537524036934154173 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_40 : alphaPart 803 40 = 4532079376385751930136322 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_41 : alphaPart 803 41 = 6653807938847380736717909 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_42 : alphaPart 803 42 = 6137411916848737668512985 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_43 : alphaPart 803 43 = 5593931658266612327473417 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_44 : alphaPart 803 44 = 6896012793887476515524940 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_45 : alphaPart 803 45 = 4717865043381556381328234 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_46 : alphaPart 803 46 = 7030856399440260670923252 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_47 : alphaPart 803 47 = 7383398778831583001883955 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_48 : alphaPart 803 48 = 6115791906848209906464190 := by
  rw [alpha_special_eq_803]
  decide +kernel
theorem alpha_part_803_49 : alphaPart 803 49 = 6204598231708432117439022 := by
  rw [alpha_special_eq_803]
  decide +kernel

def alphaValues803 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6595298127310534967108475 else (if b < 2 then 6591689895231706975636334 else 7433658354146873461091453)) else (if b < 4 then 6499929969331349248978036 else (if b < 5 then 7780850846193800418616293 else 7767576019382085630591240))) else (if b < 9 then (if b < 7 then 5721049135666749563170251 else (if b < 8 then 4781293330757101364897328 else 4493723537446074678158745)) else (if b < 10 then 6027728546644444576981992 else (if b < 11 then 6438462046872508389863633 else 7272037897519816196671430)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7966628828079935580625624 else (if b < 14 then 7389911997542807939139762 else 6741620513015242672882895)) else (if b < 16 then 5188779542889781894842451 else (if b < 17 then 5942256635792636423690672 else 8202432875158748472798273))) else (if b < 21 then (if b < 19 then 9239064018744898572649736 else (if b < 20 then 5424209865091687663126396 else 6722112984001499486967787)) else (if b < 23 then (if b < 22 then 6228662822198502215480663 else 5248128907642776131974548) else (if b < 24 then 7420520690301175006528347 else 6406226709540987363670997))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7378992989879620018302877 else (if b < 27 then 5836978416797189419329872 else 7473740219133994741359910)) else (if b < 29 then 5095095632033821296984633 else (if b < 30 then 7635546527906658859293718 else 6066257219894897552662257))) else (if b < 34 then (if b < 32 then 5738355545456090592260908 else (if b < 33 then 6123628933634272279804465 else 5195206078908260391115780)) else (if b < 35 then 4573619896583134214398502 else (if b < 36 then 6865856769363511100255808 else 6624874536072497605276602)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5103640376644566094602686 else (if b < 39 then 4222296002027332955516649 else 6791711537524036934154173)) else (if b < 41 then 4532079376385751930136322 else (if b < 42 then 6653807938847380736717909 else 6137411916848737668512985))) else (if b < 46 then (if b < 44 then 5593931658266612327473417 else (if b < 45 then 6896012793887476515524940 else 4717865043381556381328234)) else (if b < 48 then (if b < 47 then 7030856399440260670923252 else 7383398778831583001883955) else (if b < 49 then 6115791906848209906464190 else 6204598231708432117439022))))))

theorem alpha_row_803 : alphaRow 803 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 803 380000000000000000000000000 alphaValues803
  · intro b
    fin_cases b
    · exact alpha_part_803_0
    · exact alpha_part_803_1
    · exact alpha_part_803_2
    · exact alpha_part_803_3
    · exact alpha_part_803_4
    · exact alpha_part_803_5
    · exact alpha_part_803_6
    · exact alpha_part_803_7
    · exact alpha_part_803_8
    · exact alpha_part_803_9
    · exact alpha_part_803_10
    · exact alpha_part_803_11
    · exact alpha_part_803_12
    · exact alpha_part_803_13
    · exact alpha_part_803_14
    · exact alpha_part_803_15
    · exact alpha_part_803_16
    · exact alpha_part_803_17
    · exact alpha_part_803_18
    · exact alpha_part_803_19
    · exact alpha_part_803_20
    · exact alpha_part_803_21
    · exact alpha_part_803_22
    · exact alpha_part_803_23
    · exact alpha_part_803_24
    · exact alpha_part_803_25
    · exact alpha_part_803_26
    · exact alpha_part_803_27
    · exact alpha_part_803_28
    · exact alpha_part_803_29
    · exact alpha_part_803_30
    · exact alpha_part_803_31
    · exact alpha_part_803_32
    · exact alpha_part_803_33
    · exact alpha_part_803_34
    · exact alpha_part_803_35
    · exact alpha_part_803_36
    · exact alpha_part_803_37
    · exact alpha_part_803_38
    · exact alpha_part_803_39
    · exact alpha_part_803_40
    · exact alpha_part_803_41
    · exact alpha_part_803_42
    · exact alpha_part_803_43
    · exact alpha_part_803_44
    · exact alpha_part_803_45
    · exact alpha_part_803_46
    · exact alpha_part_803_47
    · exact alpha_part_803_48
    · exact alpha_part_803_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
