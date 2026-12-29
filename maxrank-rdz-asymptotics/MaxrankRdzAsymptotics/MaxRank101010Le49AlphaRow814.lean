module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized814 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1097565387943286521056172 * (r8 col / rDen col % 65536) + 1230878771559919343471908 * (r491 col / rDen col % 65536) + 1181474601115435557964204 * (r984 col / rDen col % 65536))) + (1139203131687643350219444 * (r18 col / rDen col % 65536) + 1473473597054578787490676 * (r501 col / rDen col % 65536) + 1160331590846595427012801 * (r994 col / rDen col % 65536))) + (1218550120574748164884165 * (r28 col / rDen col % 65536) + 1103050314157680600219784 * (r511 col / rDen col % 65536) + 1163140010883559698604264 * (r1004 col / rDen col % 65536))) + (1177955349303354999136228 * (r38 col / rDen col % 65536) + 1241368386251512615356328 * (r521 col / rDen col % 65536) + 1157684160320102014787322 * (r1014 col / rDen col % 65536))) + (1121299699207648526148347 * (r48 col / rDen col % 65536) + 1256098622400959867068387 * (r531 col / rDen col % 65536) + 1079688363688104884279977 * (r1024 col / rDen col % 65536))) + (1159733534477119731392107 * (r58 col / rDen col % 65536) + 1263779975880040784865142 * (r541 col / rDen col % 65536) + 1095632394149655120593170 * (r1034 col / rDen col % 65536))) + (1182135575520580897153520 * (r68 col / rDen col % 65536) + 1021833930845487493438401 * (r551 col / rDen col % 65536) + 1240095632383692912193776 * (r1044 col / rDen col % 65536))) + (1020552309992414171251168 * (r78 col / rDen col % 65536) + 1305795254293416499045168 * (r561 col / rDen col % 65536) + 1091888432869646445425320 * (r1054 col / rDen col % 65536))) + (1353309833710102627008275 * (r88 col / rDen col % 65536) + 1259138453157368103470441 * (r571 col / rDen col % 65536) + 1255162593448364749638011 * (r1064 col / rDen col % 65536))) + (1078591255659210340357204 * (r98 col / rDen col % 65536) + 1173264925307561616743580 * (r581 col / rDen col % 65536) + 1358123748025276975989883 * (r1074 col / rDen col % 65536))) + (1183075807887207075184456 * (r108 col / rDen col % 65536) + 1226194900665313196258896 * (r591 col / rDen col % 65536) + 1207609635091636235642920 * (r1084 col / rDen col % 65536))) + (1206219824028876778023452 * (r118 col / rDen col % 65536) + 1210222983247371394022780 * (r601 col / rDen col % 65536) + 1194759895807727072453060 * (r1094 col / rDen col % 65536))) + (1255117630960593277113244 * (r128 col / rDen col % 65536) + 1142141596635765474329416 * (r611 col / rDen col % 65536) + 1155027188318948431423246 * (r1104 col / rDen col % 65536))) + (1219310152006819397641556 * (r138 col / rDen col % 65536) + 1168609458439471288625248 * (r621 col / rDen col % 65536) + 1192162897502122290536416 * (r1114 col / rDen col % 65536))) + (1261490837922422476219651 * (r148 col / rDen col % 65536) + 1222284142104858545934001 * (r631 col / rDen col % 65536) + 1278628337993969075936323 * (r1124 col / rDen col % 65536))) + (1167568491419756561393314 * (r158 col / rDen col % 65536) + 1072286589294498693235316 * (r641 col / rDen col % 65536) + 1246371688731325538638906 * (r1134 col / rDen col % 65536))) + (1245365109406247930617816 * (r168 col / rDen col % 65536) + 1246870296581629430205016 * (r651 col / rDen col % 65536) + 1265561134101121527976905 * (r1144 col / rDen col % 65536))) + (1220692565355679205457138 * (r178 col / rDen col % 65536) + 1263899739889672925489110 * (r661 col / rDen col % 65536) + 1222845294463989720344899 * (r1154 col / rDen col % 65536))) + (1214339907826345001634001 * (r188 col / rDen col % 65536) + 1252729291442315819361706 * (r671 col / rDen col % 65536) + 1215277027961637878252986 * (r1164 col / rDen col % 65536))) + (1176980195137321983002794 * (r198 col / rDen col % 65536) + 1239301424833702913991364 * (r681 col / rDen col % 65536) + 1196456560448274861632552 * (r1174 col / rDen col % 65536))) + (1226377478594508350051719 * (r208 col / rDen col % 65536) + 1178632715113406857373209 * (r691 col / rDen col % 65536) + 1203850070206863999992495 * (r1184 col / rDen col % 65536))) + (1249445897631889027025491 * (r218 col / rDen col % 65536) + 1214088925386033074304451 * (r701 col / rDen col % 65536) + 1241491628141183248774361 * (r1194 col / rDen col % 65536))) + (1098676305268569708940456 * (r228 col / rDen col % 65536) + 1272634551598829672337880 * (r711 col / rDen col % 65536) + 1175563236005264787523996 * (r1204 col / rDen col % 65536))) + (1239634496653438801473196 * (r238 col / rDen col % 65536) + 1188790338899554844997622 * (r721 col / rDen col % 65536) + 1152555874421967469954696 * (r1214 col / rDen col % 65536))) + (1257065442284287548349462 * (r248 col / rDen col % 65536) + 1186002709110043000384492 * (r731 col / rDen col % 65536) + 1132632861173379702626962 * (r1224 col / rDen col % 65536))) + (1371477847806812470336981 * (r258 col / rDen col % 65536) + 1255086711678424593798901 * (r741 col / rDen col % 65536) + 1276486380827900085751881 * (r1234 col / rDen col % 65536))) + (1432803294100787449941499 * (r268 col / rDen col % 65536) + 1199134256927956847987806 * (r751 col / rDen col % 65536) + 1193203013460182857114186 * (r1244 col / rDen col % 65536))) + (1076009627597100017930986 * (r278 col / rDen col % 65536) + 692579247107169330051496 * (r761 col / rDen col % 65536) + 1378671845735184984418084 * (r1254 col / rDen col % 65536))) + (1122561713318324456803993 * (r288 col / rDen col % 65536) + 1384531387166733921672163 * (r771 col / rDen col % 65536) + 1172275538462887646196587 * (r1264 col / rDen col % 65536))) + (1187026878515089629506896 * (r298 col / rDen col % 65536) + 1231641348404709232871164 * (r781 col / rDen col % 65536) + 1201580646286013143647536 * (r1274 col / rDen col % 65536))) + (1175355596433133663426326 * (r308 col / rDen col % 65536) + 1195372858571607549123206 * (r791 col / rDen col % 65536) + 1213230935354030664896481 * (r1284 col / rDen col % 65536))) + (1136848044093749582742454 * (r318 col / rDen col % 65536) + 1257070947967783788983149 * (r801 col / rDen col % 65536) + 1081618602223412239550590 * (r1294 col / rDen col % 65536))) + (1388942007704965695024860 * (r328 col / rDen col % 65536) + 1118591675841798398789696 * (r811 col / rDen col % 65536) + 1134527367686367520399856 * (r1304 col / rDen col % 65536))) + (1192626393425941142654701 * (r338 col / rDen col % 65536) + 1243959081762917276546197 * (r821 col / rDen col % 65536) + 1193614716044547638470201 * (r1314 col / rDen col % 65536))) + (1201924129882238540290924 * (r348 col / rDen col % 65536) + 1220539153187964223052365 * (r831 col / rDen col % 65536) + 1157915800509604638667228 * (r1324 col / rDen col % 65536))) + (1314766205353139932018420 * (r358 col / rDen col % 65536) + 857252089964846331356410 * (r841 col / rDen col % 65536) + 1011811936522924529554440 * (r1334 col / rDen col % 65536))) + (1101070940219227077100726 * (r368 col / rDen col % 65536) + 1173743516710396045239601 * (r851 col / rDen col % 65536) + 1246019533978909311400710 * (r1344 col / rDen col % 65536))) + (1217057371764166641374208 * (r378 col / rDen col % 65536) + 1261765031179560807226240 * (r861 col / rDen col % 65536) + 1216253081011347347552728 * (r1354 col / rDen col % 65536))) + (1126396537164853450349763 * (r388 col / rDen col % 65536) + 1111749948414343901733070 * (r871 col / rDen col % 65536) + 1287200567371768650506074 * (r1364 col / rDen col % 65536))) + (1254195767725801246871092 * (r398 col / rDen col % 65536) + 1270441875261873211620388 * (r881 col / rDen col % 65536) + 1257233863030212182671149 * (r1374 col / rDen col % 65536))) + (1179085664130858539295251 * (r408 col / rDen col % 65536) + 1453722481758869612485876 * (r891 col / rDen col % 65536) + 1167783365483415028921276 * (r1384 col / rDen col % 65536))) + (1210230654815453541859174 * (r418 col / rDen col % 65536) + 1210162273446383840462429 * (r901 col / rDen col % 65536) + 1263999635630641742093230 * (r1394 col / rDen col % 65536))) + (1259744295255556625194646 * (r428 col / rDen col % 65536) + 1223483570146332367169326 * (r911 col / rDen col % 65536) + 1274590895875674707682421 * (r1404 col / rDen col % 65536))) + (1124667307565122902286676 * (r438 col / rDen col % 65536) + 1433764989597116575129376 * (r921 col / rDen col % 65536) + 1063143609280013648931176 * (r1414 col / rDen col % 65536))) + (1126980059288038256236135 * (r448 col / rDen col % 65536) + 1269427041549573108057715 * (r931 col / rDen col % 65536) + 1065234238951042605014077 * (r1424 col / rDen col % 65536))) + (1048699993570600257102668 * (r458 col / rDen col % 65536) + 1168794226990155658928454 * (r941 col / rDen col % 65536) + 1268887046226504844103010 * (r1434 col / rDen col % 65536))) + (1162172428889341344130783 * (r468 col / rDen col % 65536) + 1219984362066997924454584 * (r951 col / rDen col % 65536) + 1130943729936864761164040 * (r1444 col / rDen col % 65536))) + (1175657254802394655969967 * (r478 col / rDen col % 65536) + 1042380658732209825709935 * (r961 col / rDen col % 65536) + 1247741487858740347361505 * (r1454 col / rDen col % 65536))) + (1196674857900940828005684 * (r488 col / rDen col % 65536) + 1254141243389028304240424 * (r971 col / rDen col % 65536) + 1200697547567797711926402 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 176284603327175290382093801 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_814 (col : Nat) : specialized814 col = jrNat 814 col := by
  rfl

def alphaSpecial814 (b : Nat) : Nat :=
  sumNat (fun j => (specialized814 (20*b+j) - if 814 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_814 (b : Nat) : alphaPart 814 b = alphaSpecial814 b := by
  unfold alphaPart alphaSpecial814
  simp only [specialized_correct_814]

theorem alpha_part_814_0 : alphaPart 814 0 = 5310786284572044683899875 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_1 : alphaPart 814 1 = 4741043033087539064929510 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_2 : alphaPart 814 2 = 6262874500073406898208180 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_3 : alphaPart 814 3 = 5526456889496610363887959 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_4 : alphaPart 814 4 = 4884657266576677690002396 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_5 : alphaPart 814 5 = 4566738958799714915316000 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_6 : alphaPart 814 6 = 5467450908254855527824348 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_7 : alphaPart 814 7 = 4256012019846125463542885 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_8 : alphaPart 814 8 = 4456035567150412993820327 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_9 : alphaPart 814 9 = 4524547939761703342082389 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_10 : alphaPart 814 10 = 5092318922520932653193769 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_11 : alphaPart 814 11 = 4462391024707421268384127 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_12 : alphaPart 814 12 = 6225443140159778901532697 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_13 : alphaPart 814 13 = 5914492649775341029124738 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_14 : alphaPart 814 14 = 6126757746273254292691062 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_15 : alphaPart 814 15 = 6123946057108922195188162 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_16 : alphaPart 814 16 = 7318718595238230673331897 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_17 : alphaPart 814 17 = 6218222628256384237473470 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_18 : alphaPart 814 18 = 4975597660659150576998896 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_19 : alphaPart 814 19 = 5397517343396573837998365 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_20 : alphaPart 814 20 = 6538393317330601536974390 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_21 : alphaPart 814 21 = 6379755892705450439487852 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_22 : alphaPart 814 22 = 6107568495703189721939459 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_23 : alphaPart 814 23 = 5553177046857710322097550 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_24 : alphaPart 814 24 = 5817817090522555422334091 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_25 : alphaPart 814 25 = 6019658935645018839217227 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_26 : alphaPart 814 26 = 5643374294226262746783273 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_27 : alphaPart 814 27 = 6832808264498607828477559 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_28 : alphaPart 814 28 = 6650779373628167607743886 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_29 : alphaPart 814 29 = 7217453628547375765767705 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_30 : alphaPart 814 30 = 5528986728834090246480417 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_31 : alphaPart 814 31 = 6840842542606740160012275 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_32 : alphaPart 814 32 = 5316758885912643378019502 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_33 : alphaPart 814 33 = 6528587982588862069804374 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_34 : alphaPart 814 34 = 5321070368584461330216497 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_35 : alphaPart 814 35 = 6429778352018619282186162 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_36 : alphaPart 814 36 = 6748927837113258820413613 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_37 : alphaPart 814 37 = 6334024698686069431904490 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_38 : alphaPart 814 38 = 7236860170212812245208383 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_39 : alphaPart 814 39 = 5218513784738075687896024 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_40 : alphaPart 814 40 = 6156411609350266610105357 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_41 : alphaPart 814 41 = 7645023752075291430112282 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_42 : alphaPart 814 42 = 5210016560895762724195239 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_43 : alphaPart 814 43 = 6671620006199607200817910 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_44 : alphaPart 814 44 = 5354592965276346400476059 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_45 : alphaPart 814 45 = 5627168902614827233018599 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_46 : alphaPart 814 46 = 6492431859312093373314854 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_47 : alphaPart 814 47 = 5205838579567809244064659 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_48 : alphaPart 814 48 = 5536696272485979617688191 := by
  rw [alpha_special_eq_814]
  decide +kernel
theorem alpha_part_814_49 : alphaPart 814 49 = 4901430323525955649081564 := by
  rw [alpha_special_eq_814]
  decide +kernel

def alphaValues814 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5310786284572044683899875 else (if b < 2 then 4741043033087539064929510 else 6262874500073406898208180)) else (if b < 4 then 5526456889496610363887959 else (if b < 5 then 4884657266576677690002396 else 4566738958799714915316000))) else (if b < 9 then (if b < 7 then 5467450908254855527824348 else (if b < 8 then 4256012019846125463542885 else 4456035567150412993820327)) else (if b < 10 then 4524547939761703342082389 else (if b < 11 then 5092318922520932653193769 else 4462391024707421268384127)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6225443140159778901532697 else (if b < 14 then 5914492649775341029124738 else 6126757746273254292691062)) else (if b < 16 then 6123946057108922195188162 else (if b < 17 then 7318718595238230673331897 else 6218222628256384237473470))) else (if b < 21 then (if b < 19 then 4975597660659150576998896 else (if b < 20 then 5397517343396573837998365 else 6538393317330601536974390)) else (if b < 23 then (if b < 22 then 6379755892705450439487852 else 6107568495703189721939459) else (if b < 24 then 5553177046857710322097550 else 5817817090522555422334091))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6019658935645018839217227 else (if b < 27 then 5643374294226262746783273 else 6832808264498607828477559)) else (if b < 29 then 6650779373628167607743886 else (if b < 30 then 7217453628547375765767705 else 5528986728834090246480417))) else (if b < 34 then (if b < 32 then 6840842542606740160012275 else (if b < 33 then 5316758885912643378019502 else 6528587982588862069804374)) else (if b < 35 then 5321070368584461330216497 else (if b < 36 then 6429778352018619282186162 else 6748927837113258820413613)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6334024698686069431904490 else (if b < 39 then 7236860170212812245208383 else 5218513784738075687896024)) else (if b < 41 then 6156411609350266610105357 else (if b < 42 then 7645023752075291430112282 else 5210016560895762724195239))) else (if b < 46 then (if b < 44 then 6671620006199607200817910 else (if b < 45 then 5354592965276346400476059 else 5627168902614827233018599)) else (if b < 48 then (if b < 47 then 6492431859312093373314854 else 5205838579567809244064659) else (if b < 49 then 5536696272485979617688191 else 4901430323525955649081564))))))

theorem alpha_row_814 : alphaRow 814 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 814 380000000000000000000000000 alphaValues814
  · intro b
    fin_cases b
    · exact alpha_part_814_0
    · exact alpha_part_814_1
    · exact alpha_part_814_2
    · exact alpha_part_814_3
    · exact alpha_part_814_4
    · exact alpha_part_814_5
    · exact alpha_part_814_6
    · exact alpha_part_814_7
    · exact alpha_part_814_8
    · exact alpha_part_814_9
    · exact alpha_part_814_10
    · exact alpha_part_814_11
    · exact alpha_part_814_12
    · exact alpha_part_814_13
    · exact alpha_part_814_14
    · exact alpha_part_814_15
    · exact alpha_part_814_16
    · exact alpha_part_814_17
    · exact alpha_part_814_18
    · exact alpha_part_814_19
    · exact alpha_part_814_20
    · exact alpha_part_814_21
    · exact alpha_part_814_22
    · exact alpha_part_814_23
    · exact alpha_part_814_24
    · exact alpha_part_814_25
    · exact alpha_part_814_26
    · exact alpha_part_814_27
    · exact alpha_part_814_28
    · exact alpha_part_814_29
    · exact alpha_part_814_30
    · exact alpha_part_814_31
    · exact alpha_part_814_32
    · exact alpha_part_814_33
    · exact alpha_part_814_34
    · exact alpha_part_814_35
    · exact alpha_part_814_36
    · exact alpha_part_814_37
    · exact alpha_part_814_38
    · exact alpha_part_814_39
    · exact alpha_part_814_40
    · exact alpha_part_814_41
    · exact alpha_part_814_42
    · exact alpha_part_814_43
    · exact alpha_part_814_44
    · exact alpha_part_814_45
    · exact alpha_part_814_46
    · exact alpha_part_814_47
    · exact alpha_part_814_48
    · exact alpha_part_814_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
