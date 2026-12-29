module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized913 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1241798433816913023062572 * (r9 col / rDen col % 65536) + 1209495325360970152074672 * (r491 col / rDen col % 65536) + 1211338298234964690937360 * (r983 col / rDen col % 65536))) + (1204661900857469491917613 * (r19 col / rDen col % 65536) + 1229287563193171907446528 * (r501 col / rDen col % 65536) + 1147766768186657592636160 * (r993 col / rDen col % 65536))) + (1243192528712825498680924 * (r29 col / rDen col % 65536) + 1159727660244605319447820 * (r511 col / rDen col % 65536) + 1202950226122987377066613 * (r1003 col / rDen col % 65536))) + (1166385184832944340374713 * (r39 col / rDen col % 65536) + 1252046173315380200173325 * (r521 col / rDen col % 65536) + 1159342667982415894515093 * (r1013 col / rDen col % 65536))) + (1236419078817560586363351 * (r49 col / rDen col % 65536) + 1196561958277361173642151 * (r531 col / rDen col % 65536) + 1100966981315531443186593 * (r1023 col / rDen col % 65536))) + (1366597101622957081136725 * (r59 col / rDen col % 65536) + 1250701966457734514736499 * (r541 col / rDen col % 65536) + 1235845379066315083015759 * (r1033 col / rDen col % 65536))) + (1227018483736235525068304 * (r69 col / rDen col % 65536) + 1104513064523154895954286 * (r551 col / rDen col % 65536) + 1183168127995508918956256 * (r1043 col / rDen col % 65536))) + (1496590704368613802235116 * (r79 col / rDen col % 65536) + 944387093665653950946316 * (r561 col / rDen col % 65536) + 999630225082747220423440 * (r1053 col / rDen col % 65536))) + (1194728161596242012829890 * (r89 col / rDen col % 65536) + 1204942534439831812155040 * (r571 col / rDen col % 65536) + 1246226634909792878959312 * (r1063 col / rDen col % 65536))) + (1326253736958452914958950 * (r99 col / rDen col % 65536) + 1235940400969684822660864 * (r581 col / rDen col % 65536) + 1334478805671597617409664 * (r1073 col / rDen col % 65536))) + (1197935645779608185952706 * (r109 col / rDen col % 65536) + 1025156731166239283437486 * (r591 col / rDen col % 65536) + 1241869809467839893228988 * (r1083 col / rDen col % 65536))) + (1262079035560842081371394 * (r119 col / rDen col % 65536) + 1239933263218720805263431 * (r601 col / rDen col % 65536) + 1226164881854440790236286 * (r1093 col / rDen col % 65536))) + (1270644621648741157540966 * (r129 col / rDen col % 65536) + 1221380715646897348357436 * (r611 col / rDen col % 65536) + 1216448826703496727369082 * (r1103 col / rDen col % 65536))) + (1258478111650249851375956 * (r139 col / rDen col % 65536) + 1324326880980646726010720 * (r621 col / rDen col % 65536) + 1218981073406273873644256 * (r1113 col / rDen col % 65536))) + (1291250524109236569823153 * (r149 col / rDen col % 65536) + 1167568715486423257815793 * (r631 col / rDen col % 65536) + 1071137213525142817624537 * (r1123 col / rDen col % 65536))) + (1260260586293242488676822 * (r159 col / rDen col % 65536) + 1174815931820117040894878 * (r641 col / rDen col % 65536) + 1201394871064270799404093 * (r1133 col / rDen col % 65536))) + (1220112780523765093346488 * (r169 col / rDen col % 65536) + 1184442077768168151686848 * (r651 col / rDen col % 65536) + 1089890917077513604525480 * (r1143 col / rDen col % 65536))) + (1224311380746854435565318 * (r179 col / rDen col % 65536) + 1252271737128618871987344 * (r661 col / rDen col % 65536) + 1217319595543510172484632 * (r1153 col / rDen col % 65536))) + (1207483834606674963634021 * (r189 col / rDen col % 65536) + 1222025092061849946637639 * (r671 col / rDen col % 65536) + 1201794669424139071083811 * (r1163 col / rDen col % 65536))) + (1216447922147615057378782 * (r199 col / rDen col % 65536) + 1247127434342777202747667 * (r681 col / rDen col % 65536) + 1275525104412324710959722 * (r1173 col / rDen col % 65536))) + (1223073486231346229175249 * (r209 col / rDen col % 65536) + 1201929403187257016261963 * (r691 col / rDen col % 65536) + 1207479767512866271120107 * (r1183 col / rDen col % 65536))) + (1111191076643085757478534 * (r219 col / rDen col % 65536) + 1160775405239622592338942 * (r701 col / rDen col % 65536) + 1334839282943320016216253 * (r1193 col / rDen col % 65536))) + (1229473035501325785873196 * (r229 col / rDen col % 65536) + 1187478905382182763493462 * (r711 col / rDen col % 65536) + 1148663030234693907065746 * (r1203 col / rDen col % 65536))) + (1258485313595691692787736 * (r239 col / rDen col % 65536) + 1261290315884103658567006 * (r721 col / rDen col % 65536) + 1299761564897011497241876 * (r1213 col / rDen col % 65536))) + (1274276454717743973862717 * (r249 col / rDen col % 65536) + 1288712612962353693414005 * (r731 col / rDen col % 65536) + 1404537502001156811866065 * (r1223 col / rDen col % 65536))) + (864217885371992854248423 * (r259 col / rDen col % 65536) + 896923652674423222936285 * (r741 col / rDen col % 65536) + 1424262383453690118872659 * (r1233 col / rDen col % 65536))) + (1110830764932055783594741 * (r269 col / rDen col % 65536) + 1250297577686607586737626 * (r751 col / rDen col % 65536) + 1057309722362794102143106 * (r1243 col / rDen col % 65536))) + (1153338663093321885016063 * (r279 col / rDen col % 65536) + 1122605184070475997397504 * (r761 col / rDen col % 65536) + 1276779963933890654612992 * (r1253 col / rDen col % 65536))) + (1174235204534756041222198 * (r289 col / rDen col % 65536) + 1037775984972033256048702 * (r771 col / rDen col % 65536) + 1297853465662135716405309 * (r1263 col / rDen col % 65536))) + (1172737060529406616738136 * (r299 col / rDen col % 65536) + 1257279380349244254538259 * (r781 col / rDen col % 65536) + 1199464383039724056391496 * (r1273 col / rDen col % 65536))) + (1218506497006061247028256 * (r309 col / rDen col % 65536) + 1262448414485369357764480 * (r791 col / rDen col % 65536) + 1268498318016837468677596 * (r1283 col / rDen col % 65536))) + (1445945436950904780127048 * (r319 col / rDen col % 65536) + 1253636698117069606747968 * (r801 col / rDen col % 65536) + 1244878474199538857391520 * (r1293 col / rDen col % 65536))) + (1177684024568104248721189 * (r329 col / rDen col % 65536) + 1213539735895950223130419 * (r811 col / rDen col % 65536) + 1187030199042232567352367 * (r1303 col / rDen col % 65536))) + (1199810143729893843159101 * (r339 col / rDen col % 65536) + 1206327869237780781423152 * (r821 col / rDen col % 65536) + 1210956026083777433755376 * (r1313 col / rDen col % 65536))) + (1193338219101331424529808 * (r349 col / rDen col % 65536) + 1167716057134897925275156 * (r831 col / rDen col % 65536) + 1290231762745268140611636 * (r1323 col / rDen col % 65536))) + (1276965516138144818338756 * (r359 col / rDen col % 65536) + 1121895721490899071055351 * (r841 col / rDen col % 65536) + 1133044337404727175785116 * (r1333 col / rDen col % 65536))) + (1237625177643466171036044 * (r369 col / rDen col % 65536) + 1256838722970546158794048 * (r851 col / rDen col % 65536) + 1398769508342588571009472 * (r1343 col / rDen col % 65536))) + (1206557314891078151996712 * (r379 col / rDen col % 65536) + 1223803630339898638880292 * (r861 col / rDen col % 65536) + 1201842716208702110659232 * (r1353 col / rDen col % 65536))) + (1175804422089091191403944 * (r389 col / rDen col % 65536) + 1219654738094471457521232 * (r871 col / rDen col % 65536) + 1187392122735014816719394 * (r1363 col / rDen col % 65536))) + (1236282698412606261285761 * (r399 col / rDen col % 65536) + 1180152741018268655440786 * (r881 col / rDen col % 65536) + 1171535364687796800044050 * (r1373 col / rDen col % 65536))) + (1237558480315977093405506 * (r409 col / rDen col % 65536) + 1290667642398642490308272 * (r891 col / rDen col % 65536) + 1223243359267839504222296 * (r1383 col / rDen col % 65536))) + (1160201043525862234012648 * (r419 col / rDen col % 65536) + 1289598916608835201945576 * (r901 col / rDen col % 65536) + 1112697742748837167301476 * (r1393 col / rDen col % 65536))) + (1168549729965589421746060 * (r429 col / rDen col % 65536) + 1193107543299979169673136 * (r911 col / rDen col % 65536) + 1298730033472123410729316 * (r1403 col / rDen col % 65536))) + (1118678246854674440937801 * (r439 col / rDen col % 65536) + 1225652030553852664856352 * (r921 col / rDen col % 65536) + 1198800508368300028710176 * (r1413 col / rDen col % 65536))) + (1236925867703122148645902 * (r449 col / rDen col % 65536) + 1189514286760068707483366 * (r931 col / rDen col % 65536) + 1074000107355531879662941 * (r1423 col / rDen col % 65536))) + (1312364779872825260102588 * (r459 col / rDen col % 65536) + 1178388163129014348245670 * (r941 col / rDen col % 65536) + 1138250433193054287668538 * (r1433 col / rDen col % 65536))) + (1304173638741593131985307 * (r469 col / rDen col % 65536) + 1175030515516216518523076 * (r951 col / rDen col % 65536) + 1091599732665554489948076 * (r1443 col / rDen col % 65536))) + (1154837179175000244164306 * (r479 col / rDen col % 65536) + 1317912416735047377910196 * (r961 col / rDen col % 65536) + 1193302398369164513977610 * (r1453 col / rDen col % 65536))) + (1238715383298552953730849 * (r489 col / rDen col % 65536) + 1233750537485426022432699 * (r971 col / rDen col % 65536) + 1210783677107570471751347 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 177965168592373409676450348 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_913 (col : Nat) : specialized913 col = jrNat 913 col := by
  rfl

def alphaSpecial913 (b : Nat) : Nat :=
  sumNat (fun j => (specialized913 (20*b+j) - if 913 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_913 (b : Nat) : alphaPart 913 b = alphaSpecial913 b := by
  unfold alphaPart alphaSpecial913
  simp only [specialized_correct_913]

theorem alpha_part_913_0 : alphaPart 913 0 = 4784863174205339557341384 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_1 : alphaPart 913 1 = 6244249172491747900231707 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_2 : alphaPart 913 2 = 4280824583749789011093162 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_3 : alphaPart 913 3 = 5133325187738849387156989 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_4 : alphaPart 913 4 = 3746102587580433896598901 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_5 : alphaPart 913 5 = 5264925842157634950234036 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_6 : alphaPart 913 6 = 5652171347950779804391788 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_7 : alphaPart 913 7 = 5448414394277960798495758 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_8 : alphaPart 913 8 = 3531428832951091609418276 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_9 : alphaPart 913 9 = 4326305824248622428496482 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_10 : alphaPart 913 10 = 5720720996460212533970350 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_11 : alphaPart 913 11 = 5856090818585284051416229 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_12 : alphaPart 913 12 = 4925577468204256305765807 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_13 : alphaPart 913 13 = 5144263826911606575004780 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_14 : alphaPart 913 14 = 4317699822188532026499931 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_15 : alphaPart 913 15 = 4916311753061908058468316 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_16 : alphaPart 913 16 = 4712121666523093706236116 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_17 : alphaPart 913 17 = 5147483711161405944702990 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_18 : alphaPart 913 18 = 4502255933143777068481993 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_19 : alphaPart 913 19 = 5199909704591449174478364 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_20 : alphaPart 913 20 = 5936065058969964117181541 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_21 : alphaPart 913 21 = 4845358628523533033376955 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_22 : alphaPart 913 22 = 4183474577024105827270920 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_23 : alphaPart 913 23 = 4600235615331362286863855 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_24 : alphaPart 913 24 = 3885320041646394615221565 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_25 : alphaPart 913 25 = 4760011394602484033322497 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_26 : alphaPart 913 26 = 3894612535005684353617805 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_27 : alphaPart 913 27 = 5779818443015637669305125 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_28 : alphaPart 913 28 = 3416058726285353416941636 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_29 : alphaPart 913 29 = 4738501751334854978146893 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_30 : alphaPart 913 30 = 4856286649047523749442794 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_31 : alphaPart 913 31 = 5520275672445423437310600 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_32 : alphaPart 913 32 = 4327583991472940832547514 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_33 : alphaPart 913 33 = 3712180124967196282787669 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_34 : alphaPart 913 34 = 3895158745955333571252738 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_35 : alphaPart 913 35 = 5054734706840973490798395 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_36 : alphaPart 913 36 = 5164948465287559426893170 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_37 : alphaPart 913 37 = 5772545190784357142160635 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_38 : alphaPart 913 38 = 4694019839671193797322314 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_39 : alphaPart 913 39 = 5081275006038836374258303 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_40 : alphaPart 913 40 = 4071165744275330316450463 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_41 : alphaPart 913 41 = 5671052906461773370567399 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_42 : alphaPart 913 42 = 4370361080206849894340253 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_43 : alphaPart 913 43 = 3633206856886689783115964 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_44 : alphaPart 913 44 = 5617258733430028198326291 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_45 : alphaPart 913 45 = 5144301265072366128699811 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_46 : alphaPart 913 46 = 4730847382721771050109514 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_47 : alphaPart 913 47 = 4701839148433096514478761 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_48 : alphaPart 913 48 = 4968675895915289181257910 := by
  rw [alpha_special_eq_913]
  decide +kernel
theorem alpha_part_913_49 : alphaPart 913 49 = 5523933918065267318924031 := by
  rw [alpha_special_eq_913]
  decide +kernel

def alphaValues913 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4784863174205339557341384 else (if b < 2 then 6244249172491747900231707 else 4280824583749789011093162)) else (if b < 4 then 5133325187738849387156989 else (if b < 5 then 3746102587580433896598901 else 5264925842157634950234036))) else (if b < 9 then (if b < 7 then 5652171347950779804391788 else (if b < 8 then 5448414394277960798495758 else 3531428832951091609418276)) else (if b < 10 then 4326305824248622428496482 else (if b < 11 then 5720720996460212533970350 else 5856090818585284051416229)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4925577468204256305765807 else (if b < 14 then 5144263826911606575004780 else 4317699822188532026499931)) else (if b < 16 then 4916311753061908058468316 else (if b < 17 then 4712121666523093706236116 else 5147483711161405944702990))) else (if b < 21 then (if b < 19 then 4502255933143777068481993 else (if b < 20 then 5199909704591449174478364 else 5936065058969964117181541)) else (if b < 23 then (if b < 22 then 4845358628523533033376955 else 4183474577024105827270920) else (if b < 24 then 4600235615331362286863855 else 3885320041646394615221565))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4760011394602484033322497 else (if b < 27 then 3894612535005684353617805 else 5779818443015637669305125)) else (if b < 29 then 3416058726285353416941636 else (if b < 30 then 4738501751334854978146893 else 4856286649047523749442794))) else (if b < 34 then (if b < 32 then 5520275672445423437310600 else (if b < 33 then 4327583991472940832547514 else 3712180124967196282787669)) else (if b < 35 then 3895158745955333571252738 else (if b < 36 then 5054734706840973490798395 else 5164948465287559426893170)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5772545190784357142160635 else (if b < 39 then 4694019839671193797322314 else 5081275006038836374258303)) else (if b < 41 then 4071165744275330316450463 else (if b < 42 then 5671052906461773370567399 else 4370361080206849894340253))) else (if b < 46 then (if b < 44 then 3633206856886689783115964 else (if b < 45 then 5617258733430028198326291 else 5144301265072366128699811)) else (if b < 48 then (if b < 47 then 4730847382721771050109514 else 4701839148433096514478761) else (if b < 49 then 4968675895915289181257910 else 5523933918065267318924031))))))

theorem alpha_row_913 : alphaRow 913 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 913 380000000000000000000000000 alphaValues913
  · intro b
    fin_cases b
    · exact alpha_part_913_0
    · exact alpha_part_913_1
    · exact alpha_part_913_2
    · exact alpha_part_913_3
    · exact alpha_part_913_4
    · exact alpha_part_913_5
    · exact alpha_part_913_6
    · exact alpha_part_913_7
    · exact alpha_part_913_8
    · exact alpha_part_913_9
    · exact alpha_part_913_10
    · exact alpha_part_913_11
    · exact alpha_part_913_12
    · exact alpha_part_913_13
    · exact alpha_part_913_14
    · exact alpha_part_913_15
    · exact alpha_part_913_16
    · exact alpha_part_913_17
    · exact alpha_part_913_18
    · exact alpha_part_913_19
    · exact alpha_part_913_20
    · exact alpha_part_913_21
    · exact alpha_part_913_22
    · exact alpha_part_913_23
    · exact alpha_part_913_24
    · exact alpha_part_913_25
    · exact alpha_part_913_26
    · exact alpha_part_913_27
    · exact alpha_part_913_28
    · exact alpha_part_913_29
    · exact alpha_part_913_30
    · exact alpha_part_913_31
    · exact alpha_part_913_32
    · exact alpha_part_913_33
    · exact alpha_part_913_34
    · exact alpha_part_913_35
    · exact alpha_part_913_36
    · exact alpha_part_913_37
    · exact alpha_part_913_38
    · exact alpha_part_913_39
    · exact alpha_part_913_40
    · exact alpha_part_913_41
    · exact alpha_part_913_42
    · exact alpha_part_913_43
    · exact alpha_part_913_44
    · exact alpha_part_913_45
    · exact alpha_part_913_46
    · exact alpha_part_913_47
    · exact alpha_part_913_48
    · exact alpha_part_913_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
