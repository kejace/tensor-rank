module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized916 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1216435108431161853885976 * (r9 col / rDen col % 65536) + 1209055915234820290490976 * (r491 col / rDen col % 65536) + 1211338298234964690937360 * (r986 col / rDen col % 65536))) + (1199840360696705564068765 * (r19 col / rDen col % 65536) + 1252312149260219285067520 * (r501 col / rDen col % 65536) + 1147766768186657592636160 * (r996 col / rDen col % 65536))) + (1231284649838184580009969 * (r29 col / rDen col % 65536) + 1176824304131670653087205 * (r511 col / rDen col % 65536) + 1202950226122987377066613 * (r1006 col / rDen col % 65536))) + (1196435163275900980527858 * (r39 col / rDen col % 65536) + 1221586691321046999598490 * (r521 col / rDen col % 65536) + 1159342667982415894515093 * (r1016 col / rDen col % 65536))) + (1125902880023855619686066 * (r49 col / rDen col % 65536) + 1246261666388417829727506 * (r531 col / rDen col % 65536) + 1100966981315531443186593 * (r1026 col / rDen col % 65536))) + (1141019259954419640320389 * (r59 col / rDen col % 65536) + 1190933485361742409343427 * (r541 col / rDen col % 65536) + 1235845379066315083015759 * (r1036 col / rDen col % 65536))) + (1210548284478354330929664 * (r69 col / rDen col % 65536) + 1199562575742857333228736 * (r551 col / rDen col % 65536) + 1183168127995508918956256 * (r1046 col / rDen col % 65536))) + (1369677840383836551341704 * (r79 col / rDen col % 65536) + 1061097088956810220579144 * (r561 col / rDen col % 65536) + 999630225082747220423440 * (r1056 col / rDen col % 65536))) + (1171620610787511430070257 * (r89 col / rDen col % 65536) + 1198459495868041404465232 * (r571 col / rDen col % 65536) + 1246226634909792878959312 * (r1066 col / rDen col % 65536))) + (840689317347740787285643 * (r99 col / rDen col % 65536) + 1124139903580352531908480 * (r581 col / rDen col % 65536) + 1334478805671597617409664 * (r1076 col / rDen col % 65536))) + (1231888300741860228247894 * (r109 col / rDen col % 65536) + 1592886463787328762877562 * (r591 col / rDen col % 65536) + 1241869809467839893228988 * (r1086 col / rDen col % 65536))) + (1302391517191840175604452 * (r119 col / rDen col % 65536) + 1263449940026743990365086 * (r601 col / rDen col % 65536) + 1226164881854440790236286 * (r1096 col / rDen col % 65536))) + (1233152758615817464484743 * (r129 col / rDen col % 65536) + 1213814832305982600252774 * (r611 col / rDen col % 65536) + 1216448826703496727369082 * (r1106 col / rDen col % 65536))) + (1206687458648698748714116 * (r139 col / rDen col % 65536) + 1203712958199400394565088 * (r621 col / rDen col % 65536) + 1218981073406273873644256 * (r1116 col / rDen col % 65536))) + (1432061599690445732615083 * (r149 col / rDen col % 65536) + 1096830067215924984425323 * (r631 col / rDen col % 65536) + 1071137213525142817624537 * (r1126 col / rDen col % 65536))) + (1169384363282131588213414 * (r159 col / rDen col % 65536) + 1235199527006290535438382 * (r641 col / rDen col % 65536) + 1201394871064270799404093 * (r1136 col / rDen col % 65536))) + (1290443793697640920648870 * (r169 col / rDen col % 65536) + 1030515878835715652195440 * (r651 col / rDen col % 65536) + 1089890917077513604525480 * (r1146 col / rDen col % 65536))) + (1234264633802608650094673 * (r179 col / rDen col % 65536) + 1280313150908903180666264 * (r661 col / rDen col % 65536) + 1217319595543510172484632 * (r1156 col / rDen col % 65536))) + (1203364260749072628373111 * (r189 col / rDen col % 65536) + 1259448102723896176162925 * (r671 col / rDen col % 65536) + 1201794669424139071083811 * (r1166 col / rDen col % 65536))) + (1228319721332047817842614 * (r199 col / rDen col % 65536) + 1307419340307214745760719 * (r681 col / rDen col % 65536) + 1275525104412324710959722 * (r1176 col / rDen col % 65536))) + (1182560265168183076699867 * (r209 col / rDen col % 65536) + 1221964322941243131334105 * (r691 col / rDen col % 65536) + 1207479767512866271120107 * (r1186 col / rDen col % 65536))) + (1208008141687108798377303 * (r219 col / rDen col % 65536) + 1208473712501749481550755 * (r701 col / rDen col % 65536) + 1334839282943320016216253 * (r1196 col / rDen col % 65536))) + (1085560800364209054086446 * (r229 col / rDen col % 65536) + 1337692607374955157901687 * (r711 col / rDen col % 65536) + 1148663030234693907065746 * (r1206 col / rDen col % 65536))) + (1319967153591846127099096 * (r239 col / rDen col % 65536) + 1326251947299252201265486 * (r721 col / rDen col % 65536) + 1299761564897011497241876 * (r1216 col / rDen col % 65536))) + (1202407590284287961190538 * (r249 col / rDen col % 65536) + 1200967693182461980460154 * (r731 col / rDen col % 65536) + 1404537502001156811866065 * (r1226 col / rDen col % 65536))) + (1168711447212477918002189 * (r259 col / rDen col % 65536) + 1172526972691715224184287 * (r741 col / rDen col % 65536) + 1424262383453690118872659 * (r1236 col / rDen col % 65536))) + (1241902166384467787627515 * (r269 col / rDen col % 65536) + 1195017988632994621431046 * (r751 col / rDen col % 65536) + 1057309722362794102143106 * (r1246 col / rDen col % 65536))) + (1244329432844941594097908 * (r279 col / rDen col % 65536) + 1263903670360215143389184 * (r761 col / rDen col % 65536) + 1276779963933890654612992 * (r1256 col / rDen col % 65536))) + (1274915721443003085930823 * (r289 col / rDen col % 65536) + 1534494010319901520820827 * (r771 col / rDen col % 65536) + 1297853465662135716405309 * (r1266 col / rDen col % 65536))) + (1202196088091717877450536 * (r299 col / rDen col % 65536) + 1217917741143478243356029 * (r781 col / rDen col % 65536) + 1199464383039724056391496 * (r1276 col / rDen col % 65536))) + (1220175891526519831517716 * (r309 col / rDen col % 65536) + 1271774511476991654359728 * (r791 col / rDen col % 65536) + 1268498318016837468677596 * (r1286 col / rDen col % 65536))) + (1173855483246538324641820 * (r319 col / rDen col % 65536) + 1202310225656561285400160 * (r801 col / rDen col % 65536) + 1244878474199538857391520 * (r1296 col / rDen col % 65536))) + (1374542522044222815565345 * (r329 col / rDen col % 65536) + 1184466866514762334325335 * (r811 col / rDen col % 65536) + 1187030199042232567352367 * (r1306 col / rDen col % 65536))) + (1241770136353229051818451 * (r339 col / rDen col % 65536) + 1218286387731279692195024 * (r821 col / rDen col % 65536) + 1210956026083777433755376 * (r1316 col / rDen col % 65536))) + (1104973162356992613002144 * (r349 col / rDen col % 65536) + 934100691072904126218696 * (r831 col / rDen col % 65536) + 1290231762745268140611636 * (r1326 col / rDen col % 65536))) + (1200337221678877567641388 * (r359 col / rDen col % 65536) + 1219911561163834812271021 * (r841 col / rDen col % 65536) + 1133044337404727175785116 * (r1336 col / rDen col % 65536))) + (1080878944056964017774518 * (r369 col / rDen col % 65536) + 995154571928286551434144 * (r851 col / rDen col % 65536) + 1398769508342588571009472 * (r1346 col / rDen col % 65536))) + (1199053188913635772880832 * (r379 col / rDen col % 65536) + 1270940950709511300700512 * (r861 col / rDen col % 65536) + 1201842716208702110659232 * (r1356 col / rDen col % 65536))) + (1252148960771114340904067 * (r389 col / rDen col % 65536) + 1194924672544881161228198 * (r871 col / rDen col % 65536) + 1187392122735014816719394 * (r1366 col / rDen col % 65536))) + (1184279719344336284012534 * (r399 col / rDen col % 65536) + 1234847789200697505059404 * (r881 col / rDen col % 65536) + 1171535364687796800044050 * (r1376 col / rDen col % 65536))) + (1221788302965761410514086 * (r409 col / rDen col % 65536) + 1245646222430741783453968 * (r891 col / rDen col % 65536) + 1223243359267839504222296 * (r1386 col / rDen col % 65536))) + (1061943898912589610862438 * (r419 col / rDen col % 65536) + 1452282232860907254772326 * (r901 col / rDen col % 65536) + 1112697742748837167301476 * (r1396 col / rDen col % 65536))) + (1196368823728589214685298 * (r429 col / rDen col % 65536) + 1204006323141992741838856 * (r911 col / rDen col % 65536) + 1298730033472123410729316 * (r1406 col / rDen col % 65536))) + (1119554683538070073246676 * (r439 col / rDen col % 65536) + 1225489594441799648211584 * (r921 col / rDen col % 65536) + 1198800508368300028710176 * (r1416 col / rDen col % 65536))) + (1162726332296193668793892 * (r449 col / rDen col % 65536) + 1240954438390973870777716 * (r931 col / rDen col % 65536) + 1074000107355531879662941 * (r1426 col / rDen col % 65536))) + (1109524185793381247798430 * (r459 col / rDen col % 65536) + 1238271560718031474619699 * (r941 col / rDen col % 65536) + 1138250433193054287668538 * (r1436 col / rDen col % 65536))) + (824797525754520466437405 * (r469 col / rDen col % 65536) + 1345623388677466608653276 * (r951 col / rDen col % 65536) + 1091599732665554489948076 * (r1446 col / rDen col % 65536))) + (1223232072033074084212579 * (r479 col / rDen col % 65536) + 1180099253519436699793438 * (r961 col / rDen col % 65536) + 1193302398369164513977610 * (r1456 col / rDen col % 65536))) + (1201519847310441791411797 * (r489 col / rDen col % 65536) + 1202754155774194879464247 * (r971 col / rDen col % 65536) + 1210783677107570471751347 * (r1466 col / rDen col % 65536))) : Nat) - 32768 * 177893100159336946857506350 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r986 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r996 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1006 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1016 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1026 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1036 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1046 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1056 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1066 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1076 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1086 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1096 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1106 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1116 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1126 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1136 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1146 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1156 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1166 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1176 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1186 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1196 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1206 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1216 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1226 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1236 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1246 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1256 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1266 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1276 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1286 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1296 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1306 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1316 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1326 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1336 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1346 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1356 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1366 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1376 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1386 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1396 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1406 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1416 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1426 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1436 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1446 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1456 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1466 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_916 (col : Nat) : specialized916 col = jrNat 916 col := by
  rfl

def alphaSpecial916 (b : Nat) : Nat :=
  sumNat (fun j => (specialized916 (20*b+j) - if 916 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_916 (b : Nat) : alphaPart 916 b = alphaSpecial916 b := by
  unfold alphaPart alphaSpecial916
  simp only [specialized_correct_916]

theorem alpha_part_916_0 : alphaPart 916 0 = 6036741480918875895567438 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_1 : alphaPart 916 1 = 5307159893175871438908970 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_2 : alphaPart 916 2 = 4028970039686326771825770 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_3 : alphaPart 916 3 = 5637696396418507221357209 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_4 : alphaPart 916 4 = 5274128087594888379458497 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_5 : alphaPart 916 5 = 5189379692275762776349153 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_6 : alphaPart 916 6 = 6011572169323367199305795 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_7 : alphaPart 916 7 = 4803226785020912378984059 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_8 : alphaPart 916 8 = 6042635370370768192838264 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_9 : alphaPart 916 9 = 4004009923980572807594151 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_10 : alphaPart 916 10 = 6506741515170647920397751 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_11 : alphaPart 916 11 = 4877385829041734183480705 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_12 : alphaPart 916 12 = 4647608238222029936124269 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_13 : alphaPart 916 13 = 5607388626945393557535133 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_14 : alphaPart 916 14 = 5701490260888839811744402 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_15 : alphaPart 916 15 = 4672904916208546466508393 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_16 : alphaPart 916 16 = 4503390762543984367885725 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_17 : alphaPart 916 17 = 6585959466292209101320538 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_18 : alphaPart 916 18 = 5618749487534874259574239 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_19 : alphaPart 916 19 = 6478736329986354253179198 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_20 : alphaPart 916 20 = 4472863956546119150532910 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_21 : alphaPart 916 21 = 5897598668114566140319588 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_22 : alphaPart 916 22 = 5386922463652747722843598 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_23 : alphaPart 916 23 = 5928620437518639580539776 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_24 : alphaPart 916 24 = 6365074436469042437535565 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_25 : alphaPart 916 25 = 4400214996946712612510394 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_26 : alphaPart 916 26 = 4775031940770141541006161 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_27 : alphaPart 916 27 = 4931892319201912079461091 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_28 : alphaPart 916 28 = 6721326556714669531963369 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_29 : alphaPart 916 29 = 5974941053507132401696731 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_30 : alphaPart 916 30 = 4652719700353878823820291 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_31 : alphaPart 916 31 = 6154036749007955185456936 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_32 : alphaPart 916 32 = 3804470267488701074646479 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_33 : alphaPart 916 33 = 5079695992239022486634544 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_34 : alphaPart 916 34 = 5178086495102516033113690 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_35 : alphaPart 916 35 = 6654324772687287506938023 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_36 : alphaPart 916 36 = 6064957347558178413190910 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_37 : alphaPart 916 37 = 5367868738229138256796403 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_38 : alphaPart 916 38 = 6143371589040831439903616 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_39 : alphaPart 916 39 = 3610215872467560648811267 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_40 : alphaPart 916 40 = 6150028663614688715493908 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_41 : alphaPart 916 41 = 4905524715391307710044517 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_42 : alphaPart 916 42 = 5270711672666408311072487 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_43 : alphaPart 916 43 = 4921225633879960060874279 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_44 : alphaPart 916 44 = 4632412273408025534152295 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_45 : alphaPart 916 45 = 6336461821179904323347925 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_46 : alphaPart 916 46 = 5603099440775243972363769 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_47 : alphaPart 916 47 = 4285839997745746872831314 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_48 : alphaPart 916 48 = 5297214148969265275556479 := by
  rw [alpha_special_eq_916]
  decide +kernel
theorem alpha_part_916_49 : alphaPart 916 49 = 4426267915675893842874428 := by
  rw [alpha_special_eq_916]
  decide +kernel

def alphaValues916 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6036741480918875895567438 else (if b < 2 then 5307159893175871438908970 else 4028970039686326771825770)) else (if b < 4 then 5637696396418507221357209 else (if b < 5 then 5274128087594888379458497 else 5189379692275762776349153))) else (if b < 9 then (if b < 7 then 6011572169323367199305795 else (if b < 8 then 4803226785020912378984059 else 6042635370370768192838264)) else (if b < 10 then 4004009923980572807594151 else (if b < 11 then 6506741515170647920397751 else 4877385829041734183480705)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4647608238222029936124269 else (if b < 14 then 5607388626945393557535133 else 5701490260888839811744402)) else (if b < 16 then 4672904916208546466508393 else (if b < 17 then 4503390762543984367885725 else 6585959466292209101320538))) else (if b < 21 then (if b < 19 then 5618749487534874259574239 else (if b < 20 then 6478736329986354253179198 else 4472863956546119150532910)) else (if b < 23 then (if b < 22 then 5897598668114566140319588 else 5386922463652747722843598) else (if b < 24 then 5928620437518639580539776 else 6365074436469042437535565))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4400214996946712612510394 else (if b < 27 then 4775031940770141541006161 else 4931892319201912079461091)) else (if b < 29 then 6721326556714669531963369 else (if b < 30 then 5974941053507132401696731 else 4652719700353878823820291))) else (if b < 34 then (if b < 32 then 6154036749007955185456936 else (if b < 33 then 3804470267488701074646479 else 5079695992239022486634544)) else (if b < 35 then 5178086495102516033113690 else (if b < 36 then 6654324772687287506938023 else 6064957347558178413190910)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5367868738229138256796403 else (if b < 39 then 6143371589040831439903616 else 3610215872467560648811267)) else (if b < 41 then 6150028663614688715493908 else (if b < 42 then 4905524715391307710044517 else 5270711672666408311072487))) else (if b < 46 then (if b < 44 then 4921225633879960060874279 else (if b < 45 then 4632412273408025534152295 else 6336461821179904323347925)) else (if b < 48 then (if b < 47 then 5603099440775243972363769 else 4285839997745746872831314) else (if b < 49 then 5297214148969265275556479 else 4426267915675893842874428))))))

theorem alpha_row_916 : alphaRow 916 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 916 380000000000000000000000000 alphaValues916
  · intro b
    fin_cases b
    · exact alpha_part_916_0
    · exact alpha_part_916_1
    · exact alpha_part_916_2
    · exact alpha_part_916_3
    · exact alpha_part_916_4
    · exact alpha_part_916_5
    · exact alpha_part_916_6
    · exact alpha_part_916_7
    · exact alpha_part_916_8
    · exact alpha_part_916_9
    · exact alpha_part_916_10
    · exact alpha_part_916_11
    · exact alpha_part_916_12
    · exact alpha_part_916_13
    · exact alpha_part_916_14
    · exact alpha_part_916_15
    · exact alpha_part_916_16
    · exact alpha_part_916_17
    · exact alpha_part_916_18
    · exact alpha_part_916_19
    · exact alpha_part_916_20
    · exact alpha_part_916_21
    · exact alpha_part_916_22
    · exact alpha_part_916_23
    · exact alpha_part_916_24
    · exact alpha_part_916_25
    · exact alpha_part_916_26
    · exact alpha_part_916_27
    · exact alpha_part_916_28
    · exact alpha_part_916_29
    · exact alpha_part_916_30
    · exact alpha_part_916_31
    · exact alpha_part_916_32
    · exact alpha_part_916_33
    · exact alpha_part_916_34
    · exact alpha_part_916_35
    · exact alpha_part_916_36
    · exact alpha_part_916_37
    · exact alpha_part_916_38
    · exact alpha_part_916_39
    · exact alpha_part_916_40
    · exact alpha_part_916_41
    · exact alpha_part_916_42
    · exact alpha_part_916_43
    · exact alpha_part_916_44
    · exact alpha_part_916_45
    · exact alpha_part_916_46
    · exact alpha_part_916_47
    · exact alpha_part_916_48
    · exact alpha_part_916_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
