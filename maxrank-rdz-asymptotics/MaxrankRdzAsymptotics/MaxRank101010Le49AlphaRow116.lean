module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized116 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1216435108431161853885976 * (r1 col / rDen col % 65536) + 1198288252555574650245376 * (r491 col / rDen col % 65536) + 1011663966643295164822912 * (r986 col / rDen col % 65536))) + (1199840360696705564068765 * (r11 col / rDen col % 65536) + 1204994837010798352311556 * (r501 col / rDen col % 65536) + 1214467085013062970894356 * (r996 col / rDen col % 65536))) + (1231284649838184580009969 * (r21 col / rDen col % 65536) + 1191750216353233620544479 * (r511 col / rDen col % 65536) + 1205728636505990530107535 * (r1006 col / rDen col % 65536))) + (1196435163275900980527858 * (r31 col / rDen col % 65536) + 1187420675680860503380910 * (r521 col / rDen col % 65536) + 1293145361307016543709103 * (r1016 col / rDen col % 65536))) + (1125902880023855619686066 * (r41 col / rDen col % 65536) + 1143352474694432858218916 * (r531 col / rDen col % 65536) + 1398535075937706582508802 * (r1026 col / rDen col % 65536))) + (1141019259954419640320389 * (r51 col / rDen col % 65536) + 1243026767641352100701849 * (r541 col / rDen col % 65536) + 1157905063504735645180285 * (r1036 col / rDen col % 65536))) + (1210548284478354330929664 * (r61 col / rDen col % 65536) + 1214513429273906247078112 * (r551 col / rDen col % 65536) + 1224296980342972051317424 * (r1046 col / rDen col % 65536))) + (1369677840383836551341704 * (r71 col / rDen col % 65536) + 1136012483632626554209216 * (r561 col / rDen col % 65536) + 1105695277515342438196096 * (r1056 col / rDen col % 65536))) + (1171620610787511430070257 * (r81 col / rDen col % 65536) + 1154992776820387167511912 * (r571 col / rDen col % 65536) + 1401137193568167563828392 * (r1066 col / rDen col % 65536))) + (840689317347740787285643 * (r91 col / rDen col % 65536) + 1062809376729080824271383 * (r581 col / rDen col % 65536) + 1425298497700533782390005 * (r1076 col / rDen col % 65536))) + (1231888300741860228247894 * (r101 col / rDen col % 65536) + 1174906554000994454127624 * (r591 col / rDen col % 65536) + 1206006951865555456399792 * (r1086 col / rDen col % 65536))) + (1302391517191840175604452 * (r111 col / rDen col % 65536) + 1190327001503412239302056 * (r601 col / rDen col % 65536) + 1203045372931898943343656 * (r1096 col / rDen col % 65536))) + (1233152758615817464484743 * (r121 col / rDen col % 65536) + 1288303136597753373275243 * (r611 col / rDen col % 65536) + 1331068296236840473723525 * (r1106 col / rDen col % 65536))) + (1206687458648698748714116 * (r131 col / rDen col % 65536) + 1215196316562411240100756 * (r621 col / rDen col % 65536) + 1196830459084712814645876 * (r1116 col / rDen col % 65536))) + (1432061599690445732615083 * (r141 col / rDen col % 65536) + 1206850396797212947366648 * (r631 col / rDen col % 65536) + 1206374700496029973625512 * (r1126 col / rDen col % 65536))) + (1169384363282131588213414 * (r151 col / rDen col % 65536) + 1319059328843226884254552 * (r641 col / rDen col % 65536) + 1177357766453839872599908 * (r1136 col / rDen col % 65536))) + (1290443793697640920648870 * (r161 col / rDen col % 65536) + 1049021160751812288448018 * (r651 col / rDen col % 65536) + 1102237619395150149736763 * (r1146 col / rDen col % 65536))) + (1234264633802608650094673 * (r171 col / rDen col % 65536) + 961779168112233964187370 * (r661 col / rDen col % 65536) + 1179866131058226433722954 * (r1156 col / rDen col % 65536))) + (1203364260749072628373111 * (r181 col / rDen col % 65536) + 1274778515375654634196380 * (r671 col / rDen col % 65536) + 1199630802940404754873636 * (r1166 col / rDen col % 65536))) + (1228319721332047817842614 * (r191 col / rDen col % 65536) + 1133632549432075484193274 * (r681 col / rDen col % 65536) + 1158014065125836571311932 * (r1176 col / rDen col % 65536))) + (1182560265168183076699867 * (r201 col / rDen col % 65536) + 1219202385373985550155122 * (r691 col / rDen col % 65536) + 1207786083776629341102870 * (r1186 col / rDen col % 65536))) + (1208008141687108798377303 * (r211 col / rDen col % 65536) + 1209275831733849372912227 * (r701 col / rDen col % 65536) + 1111446180647397837537789 * (r1196 col / rDen col % 65536))) + (1085560800364209054086446 * (r221 col / rDen col % 65536) + 1494035654412788232260161 * (r711 col / rDen col % 65536) + 1075494565923890202448126 * (r1206 col / rDen col % 65536))) + (1319967153591846127099096 * (r231 col / rDen col % 65536) + 1234531860162282593793310 * (r721 col / rDen col % 65536) + 1228750421540716963783156 * (r1216 col / rDen col % 65536))) + (1202407590284287961190538 * (r241 col / rDen col % 65536) + 1200096839071919306421540 * (r731 col / rDen col % 65536) + 1425943198320319874124058 * (r1226 col / rDen col % 65536))) + (1168711447212477918002189 * (r251 col / rDen col % 65536) + 1186224716763277032739399 * (r741 col / rDen col % 65536) + 1343226158680862825680795 * (r1236 col / rDen col % 65536))) + (1241902166384467787627515 * (r261 col / rDen col % 65536) + 1216841665205725286118400 * (r751 col / rDen col % 65536) + 1295220340777201206541312 * (r1246 col / rDen col % 65536))) + (1244329432844941594097908 * (r271 col / rDen col % 65536) + 1201077065596070562728940 * (r761 col / rDen col % 65536) + 1199238818746476498182479 * (r1256 col / rDen col % 65536))) + (1274915721443003085930823 * (r281 col / rDen col % 65536) + 1223352066543271784858623 * (r771 col / rDen col % 65536) + 1212866291126557759649977 * (r1266 col / rDen col % 65536))) + (1202196088091717877450536 * (r291 col / rDen col % 65536) + 1209539162357664951186906 * (r781 col / rDen col % 65536) + 1208280451053160633727376 * (r1276 col / rDen col % 65536))) + (1220175891526519831517716 * (r301 col / rDen col % 65536) + 1152041739681497936853712 * (r791 col / rDen col % 65536) + 1155007008251796022335236 * (r1286 col / rDen col % 65536))) + (1173855483246538324641820 * (r311 col / rDen col % 65536) + 1227712572394635650360440 * (r801 col / rDen col % 65536) + 1106828617495996180453000 * (r1296 col / rDen col % 65536))) + (1374542522044222815565345 * (r321 col / rDen col % 65536) + 973776283341546735085681 * (r811 col / rDen col % 65536) + 998420283952988082344921 * (r1306 col / rDen col % 65536))) + (1241770136353229051818451 * (r331 col / rDen col % 65536) + 1360924669630902366436322 * (r821 col / rDen col % 65536) + 1241892734096798008878326 * (r1316 col / rDen col % 65536))) + (1104973162356992613002144 * (r341 col / rDen col % 65536) + 1037552548337130681483640 * (r831 col / rDen col % 65536) + 1259625933983844840826348 * (r1326 col / rDen col % 65536))) + (1200337221678877567641388 * (r351 col / rDen col % 65536) + 1212089156774837377814884 * (r841 col / rDen col % 65536) + 1187075795984352025903792 * (r1336 col / rDen col % 65536))) + (1080878944056964017774518 * (r361 col / rDen col % 65536) + 1185132046366578014790947 * (r851 col / rDen col % 65536) + 1230056339883633804257138 * (r1346 col / rDen col % 65536))) + (1199053188913635772880832 * (r371 col / rDen col % 65536) + 1269619757519186602921168 * (r861 col / rDen col % 65536) + 1201993617252061330505008 * (r1356 col / rDen col % 65536))) + (1252148960771114340904067 * (r381 col / rDen col % 65536) + 1297344828710635273082166 * (r871 col / rDen col % 65536) + 1344913830510048417115986 * (r1366 col / rDen col % 65536))) + (1184279719344336284012534 * (r391 col / rDen col % 65536) + 1151939393877384043407732 * (r881 col / rDen col % 65536) + 1291124372309286587608974 * (r1376 col / rDen col % 65536))) + (1221788302965761410514086 * (r401 col / rDen col % 65536) + 1163475687432353636939698 * (r891 col / rDen col % 65536) + 1191204497955329614471971 * (r1386 col / rDen col % 65536))) + (1061943898912589610862438 * (r411 col / rDen col % 65536) + 1296187854688576153589870 * (r901 col / rDen col % 65536) + 1174420635606746310525844 * (r1396 col / rDen col % 65536))) + (1196368823728589214685298 * (r421 col / rDen col % 65536) + 1210134714365059236519594 * (r911 col / rDen col % 65536) + 1186857739415225681447565 * (r1406 col / rDen col % 65536))) + (1119554683538070073246676 * (r431 col / rDen col % 65536) + 1162055639749084881157964 * (r921 col / rDen col % 65536) + 1237577208821610769509551 * (r1416 col / rDen col % 65536))) + (1162726332296193668793892 * (r441 col / rDen col % 65536) + 1184899661170060253431540 * (r931 col / rDen col % 65536) + 1310139879565838692654525 * (r1426 col / rDen col % 65536))) + (1109524185793381247798430 * (r451 col / rDen col % 65536) + 1134266690688836105799881 * (r941 col / rDen col % 65536) + 1388732585037119997466446 * (r1436 col / rDen col % 65536))) + (824797525754520466437405 * (r461 col / rDen col % 65536) + 1250553300846922163993346 * (r951 col / rDen col % 65536) + 1173197389943097129929306 * (r1446 col / rDen col % 65536))) + (1223232072033074084212579 * (r471 col / rDen col % 65536) + 1239655066698827406145927 * (r961 col / rDen col % 65536) + 1225580455833421228770733 * (r1456 col / rDen col % 65536))) + (1201519847310441791411797 * (r481 col / rDen col % 65536) + 1174926476294911302256339 * (r971 col / rDen col % 65536) + 1219160650346624542712639 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 176979289737292322771853718 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r1 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r11 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r21 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r31 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r41 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r51 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r61 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r71 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r81 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r91 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r101 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r111 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r121 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r131 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r141 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r151 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r161 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r171 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r181 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r191 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r201 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r211 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r221 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r231 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r241 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r251 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r261 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r271 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r281 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r291 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r301 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r311 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r321 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r331 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r341 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r351 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r361 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r371 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r381 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r391 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r401 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r411 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r421 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r431 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r441 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r451 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r461 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r471 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r481 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_116 (col : Nat) : specialized116 col = jrNat 116 col := by
  rfl

def alphaSpecial116 (b : Nat) : Nat :=
  sumNat (fun j => (specialized116 (20*b+j) - if 116 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_116 (b : Nat) : alphaPart 116 b = alphaSpecial116 b := by
  unfold alphaPart alphaSpecial116
  simp only [specialized_correct_116]

theorem alpha_part_116_0 : alphaPart 116 0 = 5429435676240778480665210 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_1 : alphaPart 116 1 = 4397670633459806785149688 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_2 : alphaPart 116 2 = 4953490859075267766524759 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_3 : alphaPart 116 3 = 5817096504229667922898183 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_4 : alphaPart 116 4 = 5575536439032706063555383 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_5 : alphaPart 116 5 = 6356252943499792644653688 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_6 : alphaPart 116 6 = 6013406852464951111294039 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_7 : alphaPart 116 7 = 4670464011033738957864139 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_8 : alphaPart 116 8 = 4274827679852308996239282 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_9 : alphaPart 116 9 = 6104355590478322167751562 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_10 : alphaPart 116 10 = 4377163492742490116667058 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_11 : alphaPart 116 11 = 4875850967189411781271638 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_12 : alphaPart 116 12 = 3130260442236024075136347 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_13 : alphaPart 116 13 = 6105089050106710168123746 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_14 : alphaPart 116 14 = 3695047434032794758020263 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_15 : alphaPart 116 15 = 4104827046396257437876235 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_16 : alphaPart 116 16 = 4714242927240766072376653 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_17 : alphaPart 116 17 = 5887882509169033214153816 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_18 : alphaPart 116 18 = 4970730753162850985392773 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_19 : alphaPart 116 19 = 6486648633556686328243235 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_20 : alphaPart 116 20 = 4537243922335726548602912 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_21 : alphaPart 116 21 = 6286760262494174555842070 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_22 : alphaPart 116 22 = 5054136546819387546544176 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_23 : alphaPart 116 23 = 5312657163902131335148834 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_24 : alphaPart 116 24 = 4743119990250903024526488 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_25 : alphaPart 116 25 = 5248754350641536775512512 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_26 : alphaPart 116 26 = 4445163144467935540057020 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_27 : alphaPart 116 27 = 6897431095265742044126299 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_28 : alphaPart 116 28 = 6665330680176986974193267 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_29 : alphaPart 116 29 = 4292114643609175384242041 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_30 : alphaPart 116 30 = 8011228944065321572851334 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_31 : alphaPart 116 31 = 3472580936614736941555756 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_32 : alphaPart 116 32 = 4535186905625156927138679 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_33 : alphaPart 116 33 = 5715463772760555897662446 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_34 : alphaPart 116 34 = 5450937783149583093737893 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_35 : alphaPart 116 35 = 5849118174769247312893133 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_36 : alphaPart 116 36 = 6642486194012597623951376 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_37 : alphaPart 116 37 = 4625813962292246277827270 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_38 : alphaPart 116 38 = 6803268346385321343183457 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_39 : alphaPart 116 39 = 4716463169647709494664952 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_40 : alphaPart 116 40 = 4189110781718316364990746 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_41 : alphaPart 116 41 = 6903896610390018545457862 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_42 : alphaPart 116 42 = 5612917457190062719886622 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_43 : alphaPart 116 43 = 5719572070937143214890724 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_44 : alphaPart 116 44 = 5158513277679959095830886 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_45 : alphaPart 116 45 = 4493636953853723249563034 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_46 : alphaPart 116 46 = 3471700531583496536216003 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_47 : alphaPart 116 47 = 4339716433209168469758877 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_48 : alphaPart 116 48 = 5939364473123159178710766 := by
  rw [alpha_special_eq_116]
  decide +kernel
theorem alpha_part_116_49 : alphaPart 116 49 = 5484115078597703490181104 := by
  rw [alpha_special_eq_116]
  decide +kernel

def alphaValues116 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5429435676240778480665210 else (if b < 2 then 4397670633459806785149688 else 4953490859075267766524759)) else (if b < 4 then 5817096504229667922898183 else (if b < 5 then 5575536439032706063555383 else 6356252943499792644653688))) else (if b < 9 then (if b < 7 then 6013406852464951111294039 else (if b < 8 then 4670464011033738957864139 else 4274827679852308996239282)) else (if b < 10 then 6104355590478322167751562 else (if b < 11 then 4377163492742490116667058 else 4875850967189411781271638)))) else (if b < 18 then (if b < 15 then (if b < 13 then 3130260442236024075136347 else (if b < 14 then 6105089050106710168123746 else 3695047434032794758020263)) else (if b < 16 then 4104827046396257437876235 else (if b < 17 then 4714242927240766072376653 else 5887882509169033214153816))) else (if b < 21 then (if b < 19 then 4970730753162850985392773 else (if b < 20 then 6486648633556686328243235 else 4537243922335726548602912)) else (if b < 23 then (if b < 22 then 6286760262494174555842070 else 5054136546819387546544176) else (if b < 24 then 5312657163902131335148834 else 4743119990250903024526488))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5248754350641536775512512 else (if b < 27 then 4445163144467935540057020 else 6897431095265742044126299)) else (if b < 29 then 6665330680176986974193267 else (if b < 30 then 4292114643609175384242041 else 8011228944065321572851334))) else (if b < 34 then (if b < 32 then 3472580936614736941555756 else (if b < 33 then 4535186905625156927138679 else 5715463772760555897662446)) else (if b < 35 then 5450937783149583093737893 else (if b < 36 then 5849118174769247312893133 else 6642486194012597623951376)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4625813962292246277827270 else (if b < 39 then 6803268346385321343183457 else 4716463169647709494664952)) else (if b < 41 then 4189110781718316364990746 else (if b < 42 then 6903896610390018545457862 else 5612917457190062719886622))) else (if b < 46 then (if b < 44 then 5719572070937143214890724 else (if b < 45 then 5158513277679959095830886 else 4493636953853723249563034)) else (if b < 48 then (if b < 47 then 3471700531583496536216003 else 4339716433209168469758877) else (if b < 49 then 5939364473123159178710766 else 5484115078597703490181104))))))

theorem alpha_row_116 : alphaRow 116 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 116 380000000000000000000000000 alphaValues116
  · intro b
    fin_cases b
    · exact alpha_part_116_0
    · exact alpha_part_116_1
    · exact alpha_part_116_2
    · exact alpha_part_116_3
    · exact alpha_part_116_4
    · exact alpha_part_116_5
    · exact alpha_part_116_6
    · exact alpha_part_116_7
    · exact alpha_part_116_8
    · exact alpha_part_116_9
    · exact alpha_part_116_10
    · exact alpha_part_116_11
    · exact alpha_part_116_12
    · exact alpha_part_116_13
    · exact alpha_part_116_14
    · exact alpha_part_116_15
    · exact alpha_part_116_16
    · exact alpha_part_116_17
    · exact alpha_part_116_18
    · exact alpha_part_116_19
    · exact alpha_part_116_20
    · exact alpha_part_116_21
    · exact alpha_part_116_22
    · exact alpha_part_116_23
    · exact alpha_part_116_24
    · exact alpha_part_116_25
    · exact alpha_part_116_26
    · exact alpha_part_116_27
    · exact alpha_part_116_28
    · exact alpha_part_116_29
    · exact alpha_part_116_30
    · exact alpha_part_116_31
    · exact alpha_part_116_32
    · exact alpha_part_116_33
    · exact alpha_part_116_34
    · exact alpha_part_116_35
    · exact alpha_part_116_36
    · exact alpha_part_116_37
    · exact alpha_part_116_38
    · exact alpha_part_116_39
    · exact alpha_part_116_40
    · exact alpha_part_116_41
    · exact alpha_part_116_42
    · exact alpha_part_116_43
    · exact alpha_part_116_44
    · exact alpha_part_116_45
    · exact alpha_part_116_46
    · exact alpha_part_116_47
    · exact alpha_part_116_48
    · exact alpha_part_116_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
