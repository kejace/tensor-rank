module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized884 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1272017987363519688857170 * (r8 col / rDen col % 65536) + 1230878771559919343471908 * (r498 col / rDen col % 65536) + 1224478533055737985211218 * (r984 col / rDen col % 65536))) + (1296163809342711354015004 * (r18 col / rDen col % 65536) + 1473473597054578787490676 * (r508 col / rDen col % 65536) + 1269727589542793658514051 * (r994 col / rDen col % 65536))) + (1257613140200811450938674 * (r28 col / rDen col % 65536) + 1103050314157680600219784 * (r518 col / rDen col % 65536) + 977305013363403786450192 * (r1004 col / rDen col % 65536))) + (1121083401326526802697896 * (r38 col / rDen col % 65536) + 1241368386251512615356328 * (r528 col / rDen col % 65536) + 1063587656380869191635236 * (r1014 col / rDen col % 65536))) + (1219446880885814607343196 * (r48 col / rDen col % 65536) + 1256098622400959867068387 * (r538 col / rDen col % 65536) + 1224443055639913350183796 * (r1024 col / rDen col % 65536))) + (1192905311916244800169579 * (r58 col / rDen col % 65536) + 1263779975880040784865142 * (r548 col / rDen col % 65536) + 1172029420316154833793298 * (r1034 col / rDen col % 65536))) + (1157119064725025773356791 * (r68 col / rDen col % 65536) + 1021833930845487493438401 * (r558 col / rDen col % 65536) + 1269201748583878876936551 * (r1044 col / rDen col % 65536))) + (1269048161718172569639552 * (r78 col / rDen col % 65536) + 1305795254293416499045168 * (r568 col / rDen col % 65536) + 1246280126060893637917408 * (r1054 col / rDen col % 65536))) + (1122596331168738434386010 * (r88 col / rDen col % 65536) + 1259138453157368103470441 * (r578 col / rDen col % 65536) + 1181280120348952101371786 * (r1064 col / rDen col % 65536))) + (1178854180144886585482448 * (r98 col / rDen col % 65536) + 1173264925307561616743580 * (r588 col / rDen col % 65536) + 1243349737389288888268044 * (r1074 col / rDen col % 65536))) + (1399527667777880258605156 * (r108 col / rDen col % 65536) + 1226194900665313196258896 * (r598 col / rDen col % 65536) + 1218630542585419835789780 * (r1084 col / rDen col % 65536))) + (1216938658298521313912860 * (r118 col / rDen col % 65536) + 1210222983247371394022780 * (r608 col / rDen col % 65536) + 1250873139436827901268932 * (r1094 col / rDen col % 65536))) + (1173929825152600186451452 * (r128 col / rDen col % 65536) + 1142141596635765474329416 * (r618 col / rDen col % 65536) + 1249760680759328383855166 * (r1104 col / rDen col % 65536))) + (1223712236221479832794070 * (r138 col / rDen col % 65536) + 1168609458439471288625248 * (r628 col / rDen col % 65536) + 1185056827315217859996688 * (r1114 col / rDen col % 65536))) + (1191631545069672075655126 * (r148 col / rDen col % 65536) + 1222284142104858545934001 * (r638 col / rDen col % 65536) + 1185993182508546374234710 * (r1124 col / rDen col % 65536))) + (1154913871894354791545262 * (r158 col / rDen col % 65536) + 1072286589294498693235316 * (r648 col / rDen col % 65536) + 1257829470148852732950486 * (r1134 col / rDen col % 65536))) + (1308722571629413213436296 * (r168 col / rDen col % 65536) + 1246870296581629430205016 * (r658 col / rDen col % 65536) + 1364033684433327707277083 * (r1144 col / rDen col % 65536))) + (1139239047547592561615858 * (r178 col / rDen col % 65536) + 1263899739889672925489110 * (r668 col / rDen col % 65536) + 1126489834979027044259779 * (r1154 col / rDen col % 65536))) + (1107775195092911667474421 * (r188 col / rDen col % 65536) + 1252729291442315819361706 * (r678 col / rDen col % 65536) + 1090267115573329913295202 * (r1164 col / rDen col % 65536))) + (1174915583558156094316795 * (r198 col / rDen col % 65536) + 1239301424833702913991364 * (r688 col / rDen col % 65536) + 1195650685550547848170284 * (r1174 col / rDen col % 65536))) + (1134038002343173242781159 * (r208 col / rDen col % 65536) + 1178632715113406857373209 * (r698 col / rDen col % 65536) + 1230706659740067537536015 * (r1184 col / rDen col % 65536))) + (1194448033240523413103191 * (r218 col / rDen col % 65536) + 1214088925386033074304451 * (r708 col / rDen col % 65536) + 1197290086367850854946661 * (r1194 col / rDen col % 65536))) + (1058048742375408679766020 * (r228 col / rDen col % 65536) + 1272634551598829672337880 * (r718 col / rDen col % 65536) + 1163268937278349433648662 * (r1204 col / rDen col % 65536))) + (1232058745184267597017631 * (r238 col / rDen col % 65536) + 1188790338899554844997622 * (r728 col / rDen col % 65536) + 1166462194598857802540506 * (r1214 col / rDen col % 65536))) + (1257264606184449687896768 * (r248 col / rDen col % 65536) + 1186002709110043000384492 * (r738 col / rDen col % 65536) + 1132317220910423418376768 * (r1224 col / rDen col % 65536))) + (1189356972344890730349901 * (r258 col / rDen col % 65536) + 1255086711678424593798901 * (r748 col / rDen col % 65536) + 1200792532576972335370401 * (r1234 col / rDen col % 65536))) + (1243759925548168540835014 * (r268 col / rDen col % 65536) + 1199134256927956847987806 * (r758 col / rDen col % 65536) + 1206479437295847255957236 * (r1244 col / rDen col % 65536))) + (1279109023649817944120896 * (r278 col / rDen col % 65536) + 692579247107169330051496 * (r768 col / rDen col % 65536) + 1119295505921845176364672 * (r1254 col / rDen col % 65536))) + (1379104817178291993608908 * (r288 col / rDen col % 65536) + 1384531387166733921672163 * (r778 col / rDen col % 65536) + 1281144573149008625346532 * (r1264 col / rDen col % 65536))) + (1331790153402649776570910 * (r298 col / rDen col % 65536) + 1231641348404709232871164 * (r788 col / rDen col % 65536) + 1250136023499643588145618 * (r1274 col / rDen col % 65536))) + (1122874541301808614407476 * (r308 col / rDen col % 65536) + 1195372858571607549123206 * (r798 col / rDen col % 65536) + 1219961215794668462257486 * (r1284 col / rDen col % 65536))) + (1186329170699672683109983 * (r318 col / rDen col % 65536) + 1257070947967783788983149 * (r808 col / rDen col % 65536) + 1169014536629820063178867 * (r1294 col / rDen col % 65536))) + (1350551170008317334028100 * (r328 col / rDen col % 65536) + 1118591675841798398789696 * (r818 col / rDen col % 65536) + 1150393823493255665664656 * (r1304 col / rDen col % 65536))) + (1098022784623829776041529 * (r338 col / rDen col % 65536) + 1243959081762917276546197 * (r828 col / rDen col % 65536) + 1104747437178137715323989 * (r1314 col / rDen col % 65536))) + (1236904189537009966810060 * (r348 col / rDen col % 65536) + 1220539153187964223052365 * (r838 col / rDen col % 65536) + 1412759071131873607733692 * (r1324 col / rDen col % 65536))) + (1140600499375126389331948 * (r358 col / rDen col % 65536) + 857252089964846331356410 * (r848 col / rDen col % 65536) + 1336172797145175492353208 * (r1334 col / rDen col % 65536))) + (1252647555093260193151651 * (r368 col / rDen col % 65536) + 1173743516710396045239601 * (r858 col / rDen col % 65536) + 1193888933231312797623179 * (r1344 col / rDen col % 65536))) + (1343688442114518836966784 * (r378 col / rDen col % 65536) + 1261765031179560807226240 * (r868 col / rDen col % 65536) + 1330359088860785620666789 * (r1354 col / rDen col % 65536))) + (1318866320157680091325759 * (r388 col / rDen col % 65536) + 1111749948414343901733070 * (r878 col / rDen col % 65536) + 1104652951938383530559458 * (r1364 col / rDen col % 65536))) + (1142264652936642810556204 * (r398 col / rDen col % 65536) + 1270441875261873211620388 * (r888 col / rDen col % 65536) + 1137790979210010795547435 * (r1374 col / rDen col % 65536))) + (1182396991620877746744376 * (r408 col / rDen col % 65536) + 1453722481758869612485876 * (r898 col / rDen col % 65536) + 1172348895962826886151776 * (r1384 col / rDen col % 65536))) + (1205165293240466851666760 * (r418 col / rDen col % 65536) + 1210162273446383840462429 * (r908 col / rDen col % 65536) + 1050203447990125861514408 * (r1394 col / rDen col % 65536))) + (1182230215183443682343046 * (r428 col / rDen col % 65536) + 1223483570146332367169326 * (r918 col / rDen col % 65536) + 1174431103299354270653821 * (r1404 col / rDen col % 65536))) + (1111365934192166573045680 * (r438 col / rDen col % 65536) + 1433764989597116575129376 * (r928 col / rDen col % 65536) + 1040129867835632938746976 * (r1414 col / rDen col % 65536))) + (1208221438319812598723251 * (r448 col / rDen col % 65536) + 1269427041549573108057715 * (r938 col / rDen col % 65536) + 1207690689679429655409601 * (r1424 col / rDen col % 65536))) + (1163967679601078956092754 * (r458 col / rDen col % 65536) + 1168794226990155658928454 * (r948 col / rDen col % 65536) + 1225750480706781373187107 * (r1434 col / rDen col % 65536))) + (1192396458276030978694276 * (r468 col / rDen col % 65536) + 1219984362066997924454584 * (r958 col / rDen col % 65536) + 1181355752113074696977376 * (r1444 col / rDen col % 65536))) + (1199974859600232008100145 * (r478 col / rDen col % 65536) + 1042380658732209825709935 * (r968 col / rDen col % 65536) + 1219369236586357838036287 * (r1454 col / rDen col % 65536))) + (1221255074407798756164500 * (r488 col / rDen col % 65536) + 1254141243389028304240424 * (r978 col / rDen col % 65536) + 1217206676656207294499954 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 177091936955506588540457415 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r498 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r508 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r518 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r528 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r538 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r548 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r558 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r568 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r578 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r588 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r598 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r608 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r618 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r628 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r638 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r648 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r658 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r668 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r678 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r688 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r698 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r708 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r718 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r728 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r738 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r748 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r758 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r768 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r778 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r788 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r798 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r808 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r818 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r828 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r838 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r848 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r858 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r868 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r878 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r888 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r898 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r908 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r918 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r928 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r938 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r948 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r958 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r968 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r978 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_884 (col : Nat) : specialized884 col = jrNat 884 col := by
  rfl

def alphaSpecial884 (b : Nat) : Nat :=
  sumNat (fun j => (specialized884 (20*b+j) - if 884 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_884 (b : Nat) : alphaPart 884 b = alphaSpecial884 b := by
  unfold alphaPart alphaSpecial884
  simp only [specialized_correct_884]

theorem alpha_part_884_0 : alphaPart 884 0 = 5652942909740663571640997 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_1 : alphaPart 884 1 = 5553474533269643641063779 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_2 : alphaPart 884 2 = 6227005141358756600180855 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_3 : alphaPart 884 3 = 5811156603931126756302683 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_4 : alphaPart 884 4 = 7114070372021383530213966 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_5 : alphaPart 884 5 = 5865474003566886019062548 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_6 : alphaPart 884 6 = 5307872387552635224244159 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_7 : alphaPart 884 7 = 6578542936549916502533984 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_8 : alphaPart 884 8 = 5611381208419320605725520 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_9 : alphaPart 884 9 = 5669774567748786921757104 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_10 : alphaPart 884 10 = 5108885927152689247297067 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_11 : alphaPart 884 11 = 6457370496308617147956647 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_12 : alphaPart 884 12 = 6225496084348819220958978 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_13 : alphaPart 884 13 = 6037806689862029675173026 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_14 : alphaPart 884 14 = 6358634399918248550779967 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_15 : alphaPart 884 15 = 5604144309724726854585019 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_16 : alphaPart 884 16 = 6995654842756429294793494 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_17 : alphaPart 884 17 = 3375198384254139763227928 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_18 : alphaPart 884 18 = 4459105561216143063572622 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_19 : alphaPart 884 19 = 5855881905361988920854263 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_20 : alphaPart 884 20 = 4769124030080426272094658 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_21 : alphaPart 884 21 = 4471841345649262295908030 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_22 : alphaPart 884 22 = 4515406962148797206533609 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_23 : alphaPart 884 23 = 4557639609314026663710374 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_24 : alphaPart 884 24 = 5913256732514500199645839 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_25 : alphaPart 884 25 = 5557903269762791970177874 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_26 : alphaPart 884 26 = 5343704519619131179030394 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_27 : alphaPart 884 27 = 4399713069530166054942373 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_28 : alphaPart 884 28 = 5530548538781002558286899 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_29 : alphaPart 884 29 = 5400253052216439629322222 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_30 : alphaPart 884 30 = 6391396862043905344943471 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_31 : alphaPart 884 31 = 6431521773035431688624413 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_32 : alphaPart 884 32 = 5732101730662319475622453 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_33 : alphaPart 884 33 = 5932463418378537352205124 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_34 : alphaPart 884 34 = 4919287010703896493872556 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_35 : alphaPart 884 35 = 6256633548368318623872401 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_36 : alphaPart 884 36 = 4741781290976851072342005 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_37 : alphaPart 884 37 = 5633322467289902373818473 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_38 : alphaPart 884 38 = 4637632067496383573430045 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_39 : alphaPart 884 39 = 5993252951829927882388065 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_40 : alphaPart 884 40 = 5714748006336887463893515 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_41 : alphaPart 884 41 = 4126934510602152983681135 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_42 : alphaPart 884 42 = 5227999884553252090009397 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_43 : alphaPart 884 43 = 4786532817256161852577847 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_44 : alphaPart 884 44 = 4333044979389170143130827 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_45 : alphaPart 884 45 = 6806716351147170024342370 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_46 : alphaPart 884 46 = 6726935594389844618556306 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_47 : alphaPart 884 47 = 7045510843552941270449894 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_48 : alphaPart 884 48 = 4187262913839677464918490 := by
  rw [alpha_special_eq_884]
  decide +kernel
theorem alpha_part_884_49 : alphaPart 884 49 = 4700753777222858207743680 := by
  rw [alpha_special_eq_884]
  decide +kernel

def alphaValues884 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5652942909740663571640997 else (if b < 2 then 5553474533269643641063779 else 6227005141358756600180855)) else (if b < 4 then 5811156603931126756302683 else (if b < 5 then 7114070372021383530213966 else 5865474003566886019062548))) else (if b < 9 then (if b < 7 then 5307872387552635224244159 else (if b < 8 then 6578542936549916502533984 else 5611381208419320605725520)) else (if b < 10 then 5669774567748786921757104 else (if b < 11 then 5108885927152689247297067 else 6457370496308617147956647)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6225496084348819220958978 else (if b < 14 then 6037806689862029675173026 else 6358634399918248550779967)) else (if b < 16 then 5604144309724726854585019 else (if b < 17 then 6995654842756429294793494 else 3375198384254139763227928))) else (if b < 21 then (if b < 19 then 4459105561216143063572622 else (if b < 20 then 5855881905361988920854263 else 4769124030080426272094658)) else (if b < 23 then (if b < 22 then 4471841345649262295908030 else 4515406962148797206533609) else (if b < 24 then 4557639609314026663710374 else 5913256732514500199645839))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5557903269762791970177874 else (if b < 27 then 5343704519619131179030394 else 4399713069530166054942373)) else (if b < 29 then 5530548538781002558286899 else (if b < 30 then 5400253052216439629322222 else 6391396862043905344943471))) else (if b < 34 then (if b < 32 then 6431521773035431688624413 else (if b < 33 then 5732101730662319475622453 else 5932463418378537352205124)) else (if b < 35 then 4919287010703896493872556 else (if b < 36 then 6256633548368318623872401 else 4741781290976851072342005)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5633322467289902373818473 else (if b < 39 then 4637632067496383573430045 else 5993252951829927882388065)) else (if b < 41 then 5714748006336887463893515 else (if b < 42 then 4126934510602152983681135 else 5227999884553252090009397))) else (if b < 46 then (if b < 44 then 4786532817256161852577847 else (if b < 45 then 4333044979389170143130827 else 6806716351147170024342370)) else (if b < 48 then (if b < 47 then 6726935594389844618556306 else 7045510843552941270449894) else (if b < 49 then 4187262913839677464918490 else 4700753777222858207743680))))))

theorem alpha_row_884 : alphaRow 884 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 884 380000000000000000000000000 alphaValues884
  · intro b
    fin_cases b
    · exact alpha_part_884_0
    · exact alpha_part_884_1
    · exact alpha_part_884_2
    · exact alpha_part_884_3
    · exact alpha_part_884_4
    · exact alpha_part_884_5
    · exact alpha_part_884_6
    · exact alpha_part_884_7
    · exact alpha_part_884_8
    · exact alpha_part_884_9
    · exact alpha_part_884_10
    · exact alpha_part_884_11
    · exact alpha_part_884_12
    · exact alpha_part_884_13
    · exact alpha_part_884_14
    · exact alpha_part_884_15
    · exact alpha_part_884_16
    · exact alpha_part_884_17
    · exact alpha_part_884_18
    · exact alpha_part_884_19
    · exact alpha_part_884_20
    · exact alpha_part_884_21
    · exact alpha_part_884_22
    · exact alpha_part_884_23
    · exact alpha_part_884_24
    · exact alpha_part_884_25
    · exact alpha_part_884_26
    · exact alpha_part_884_27
    · exact alpha_part_884_28
    · exact alpha_part_884_29
    · exact alpha_part_884_30
    · exact alpha_part_884_31
    · exact alpha_part_884_32
    · exact alpha_part_884_33
    · exact alpha_part_884_34
    · exact alpha_part_884_35
    · exact alpha_part_884_36
    · exact alpha_part_884_37
    · exact alpha_part_884_38
    · exact alpha_part_884_39
    · exact alpha_part_884_40
    · exact alpha_part_884_41
    · exact alpha_part_884_42
    · exact alpha_part_884_43
    · exact alpha_part_884_44
    · exact alpha_part_884_45
    · exact alpha_part_884_46
    · exact alpha_part_884_47
    · exact alpha_part_884_48
    · exact alpha_part_884_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
