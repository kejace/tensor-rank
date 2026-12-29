module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized910 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1113972582522743045306224 * (r9 col / rDen col % 65536) + 1207280790295550882841024 * (r491 col / rDen col % 65536) + 1211338298234964690937360 * (r980 col / rDen col % 65536))) + (1194578517510111219400642 * (r19 col / rDen col % 65536) + 1277439340423520300058112 * (r501 col / rDen col % 65536) + 1147766768186657592636160 * (r990 col / rDen col % 65536))) + (1205683097237200710841603 * (r29 col / rDen col % 65536) + 1213581532886081483803807 * (r511 col / rDen col % 65536) + 1202950226122987377066613 * (r1000 col / rDen col % 65536))) + (1108767868294571625363865 * (r39 col / rDen col % 65536) + 1310448664984179051198829 * (r521 col / rDen col % 65536) + 1159342667982415894515093 * (r1010 col / rDen col % 65536))) + (1144456486521054033262979 * (r49 col / rDen col % 65536) + 1237918013264413631320467 * (r531 col / rDen col % 65536) + 1100966981315531443186593 * (r1020 col / rDen col % 65536))) + (1232808626222377317268291 * (r59 col / rDen col % 65536) + 1215253742005835929625781 * (r541 col / rDen col % 65536) + 1235845379066315083015759 * (r1030 col / rDen col % 65536))) + (1221302143628040655188432 * (r69 col / rDen col % 65536) + 1137502060268880962318646 * (r551 col / rDen col % 65536) + 1183168127995508918956256 * (r1040 col / rDen col % 65536))) + (1158505008435629348623288 * (r79 col / rDen col % 65536) + 1255293165291921490573048 * (r561 col / rDen col % 65536) + 999630225082747220423440 * (r1050 col / rDen col % 65536))) + (1311942013168034322902091 * (r89 col / rDen col % 65536) + 1237827972069203429359216 * (r571 col / rDen col % 65536) + 1246226634909792878959312 * (r1060 col / rDen col % 65536))) + (1272369552164060289150928 * (r99 col / rDen col % 65536) + 1223533646236169565030400 * (r581 col / rDen col % 65536) + 1334478805671597617409664 * (r1070 col / rDen col % 65536))) + (1216474842316946816625004 * (r109 col / rDen col % 65536) + 1335154671087428888084532 * (r591 col / rDen col % 65536) + 1241869809467839893228988 * (r1080 col / rDen col % 65536))) + (1186438078228439450376386 * (r119 col / rDen col % 65536) + 1195807377759271296034151 * (r601 col / rDen col % 65536) + 1226164881854440790236286 * (r1090 col / rDen col % 65536))) + (1240799729212739055829381 * (r129 col / rDen col % 65536) + 1215357996149211925036946 * (r611 col / rDen col % 65536) + 1216448826703496727369082 * (r1100 col / rDen col % 65536))) + (1192039605431943915029646 * (r139 col / rDen col % 65536) + 1169599948719798246809232 * (r621 col / rDen col % 65536) + 1218981073406273873644256 * (r1110 col / rDen col % 65536))) + (966553232602835929187974 * (r149 col / rDen col % 65536) + 1330685483137332544803334 * (r631 col / rDen col % 65536) + 1071137213525142817624537 * (r1120 col / rDen col % 65536))) + (1192129278121169155407124 * (r159 col / rDen col % 65536) + 1220086445886969423403652 * (r641 col / rDen col % 65536) + 1201394871064270799404093 * (r1130 col / rDen col % 65536))) + (1264556704564036744540690 * (r169 col / rDen col % 65536) + 1087172267702318630689360 * (r651 col / rDen col % 65536) + 1089890917077513604525480 * (r1140 col / rDen col % 65536))) + (1205602512321323615932418 * (r179 col / rDen col % 65536) + 1199563027931487718685744 * (r661 col / rDen col % 65536) + 1217319595543510172484632 * (r1150 col / rDen col % 65536))) + (1194260624968925730881461 * (r189 col / rDen col % 65536) + 1342147301874098533081015 * (r671 col / rDen col % 65536) + 1201794669424139071083811 * (r1160 col / rDen col % 65536))) + (1264540295640729090818350 * (r199 col / rDen col % 65536) + 1491368497993483081439515 * (r681 col / rDen col % 65536) + 1275525104412324710959722 * (r1170 col / rDen col % 65536))) + (1211938562809101301637379 * (r209 col / rDen col % 65536) + 1207435933929002969596433 * (r691 col / rDen col % 65536) + 1207479767512866271120107 * (r1180 col / rDen col % 65536))) + (845145085695238696261233 * (r219 col / rDen col % 65536) + 1029704055201101194215365 * (r701 col / rDen col % 65536) + 1334839282943320016216253 * (r1190 col / rDen col % 65536))) + (1247166504747003296530846 * (r229 col / rDen col % 65536) + 1169010694434335388114607 * (r711 col / rDen col % 65536) + 1148663030234693907065746 * (r1200 col / rDen col % 65536))) + (1134831244908704915186656 * (r239 col / rDen col % 65536) + 1130637589265480507321816 * (r721 col / rDen col % 65536) + 1299761564897011497241876 * (r1210 col / rDen col % 65536))) + (1300403170657361319536209 * (r249 col / rDen col % 65536) + 1320610801591121785262953 * (r731 col / rDen col % 65536) + 1404537502001156811866065 * (r1220 col / rDen col % 65536))) + (1266023965093748968076203 * (r259 col / rDen col % 65536) + 1260606513175958361271945 * (r741 col / rDen col % 65536) + 1424262383453690118872659 * (r1230 col / rDen col % 65536))) + (1275710849477239060924060 * (r269 col / rDen col % 65536) + 1180759118375238358155896 * (r751 col / rDen col % 65536) + 1057309722362794102143106 * (r1240 col / rDen col % 65536))) + (1182503011068915449850805 * (r279 col / rDen col % 65536) + 1167894153861889746621952 * (r761 col / rDen col % 65536) + 1276779963933890654612992 * (r1250 col / rDen col % 65536))) + (1242143910733453041728561 * (r289 col / rDen col % 65536) + 1372810800870781073736381 * (r771 col / rDen col % 65536) + 1297853465662135716405309 * (r1260 col / rDen col % 65536))) + (1212924015719344580524856 * (r299 col / rDen col % 65536) + 1203583635382144628789615 * (r781 col / rDen col % 65536) + 1199464383039724056391496 * (r1270 col / rDen col % 65536))) + (1269171015658252506604661 * (r309 col / rDen col % 65536) + 1545486491580767854020844 * (r791 col / rDen col % 65536) + 1268498318016837468677596 * (r1280 col / rDen col % 65536))) + (1220162503383188792065702 * (r319 col / rDen col % 65536) + 1211045483836488170307312 * (r801 col / rDen col % 65536) + 1244878474199538857391520 * (r1290 col / rDen col % 65536))) + (1130986367314171088959162 * (r329 col / rDen col % 65536) + 1220436237226383156079222 * (r811 col / rDen col % 65536) + 1187030199042232567352367 * (r1300 col / rDen col % 65536))) + (1166197061619535112522201 * (r339 col / rDen col % 65536) + 1196748204444973387098224 * (r821 col / rDen col % 65536) + 1210956026083777433755376 * (r1310 col / rDen col % 65536))) + (1160082730720612742081324 * (r349 col / rDen col % 65536) + 1079796766661181298808271 * (r831 col / rDen col % 65536) + 1290231762745268140611636 * (r1320 col / rDen col % 65536))) + (1241701783522844634637784 * (r359 col / rDen col % 65536) + 1167001832577944518774906 * (r841 col / rDen col % 65536) + 1133044337404727175785116 * (r1330 col / rDen col % 65536))) + (1197458663005620555355904 * (r369 col / rDen col % 65536) + 1189781671309202448191488 * (r851 col / rDen col % 65536) + 1398769508342588571009472 * (r1340 col / rDen col % 65536))) + (1187695046464517036020152 * (r379 col / rDen col % 65536) + 1342287354146395489681932 * (r861 col / rDen col % 65536) + 1201842716208702110659232 * (r1350 col / rDen col % 65536))) + (1046538798778180433533555 * (r389 col / rDen col % 65536) + 1261527377486556862127494 * (r871 col / rDen col % 65536) + 1187392122735014816719394 * (r1360 col / rDen col % 65536))) + (1340301642489333063776908 * (r399 col / rDen col % 65536) + 1070748986462343068668888 * (r881 col / rDen col % 65536) + 1171535364687796800044050 * (r1370 col / rDen col % 65536))) + (1216688720107886025394881 * (r409 col / rDen col % 65536) + 1231087701216497164189272 * (r891 col / rDen col % 65536) + 1223243359267839504222296 * (r1380 col / rDen col % 65536))) + (1202241688742831239665472 * (r419 col / rDen col % 65536) + 1219992664481399865325376 * (r901 col / rDen col % 65536) + 1112697742748837167301476 * (r1390 col / rDen col % 65536))) + (871378242164766029578607 * (r429 col / rDen col % 65536) + 1076683670960453015100316 * (r911 col / rDen col % 65536) + 1298730033472123410729316 * (r1400 col / rDen col % 65536))) + (1218204957528719848829926 * (r439 col / rDen col % 65536) + 1207206052386118233432256 * (r921 col / rDen col % 65536) + 1198800508368300028710176 * (r1410 col / rDen col % 65536))) + (1128637296030127025155423 * (r449 col / rDen col % 65536) + 1264587270926393677634731 * (r931 col / rDen col % 65536) + 1074000107355531879662941 * (r1420 col / rDen col % 65536))) + (1057223498512190955800922 * (r459 col / rDen col % 65536) + 1253711975221115216024153 * (r941 col / rDen col % 65536) + 1138250433193054287668538 * (r1430 col / rDen col % 65536))) + (1266415631395379186222137 * (r469 col / rDen col % 65536) + 1188467244597058153740076 * (r951 col / rDen col % 65536) + 1091599732665554489948076 * (r1440 col / rDen col % 65536))) + (1216211583994645871460615 * (r479 col / rDen col % 65536) + 1194245275590131953685382 * (r961 col / rDen col % 65536) + 1193302398369164513977610 * (r1450 col / rDen col % 65536))) + (1196919310272163330382298 * (r489 col / rDen col % 65536) + 1198920362327564205123198 * (r971 col / rDen col % 65536) + 1210783677107570471751347 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 177475404492324380971118615 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r491 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r501 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r511 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r521 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r531 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r541 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r551 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r561 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r571 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r581 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r591 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r601 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r611 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r621 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r631 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r641 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r651 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r661 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r671 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r681 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r691 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r701 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r711 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r721 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r731 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r741 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r751 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r761 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r771 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r781 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r791 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r801 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r811 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r821 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r831 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r841 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r851 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r861 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r871 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r881 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r891 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r901 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r911 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r921 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r931 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r941 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r951 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r961 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r971 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_910 (col : Nat) : specialized910 col = jrNat 910 col := by
  rfl

def alphaSpecial910 (b : Nat) : Nat :=
  sumNat (fun j => (specialized910 (20*b+j) - if 910 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_910 (b : Nat) : alphaPart 910 b = alphaSpecial910 b := by
  unfold alphaPart alphaSpecial910
  simp only [specialized_correct_910]

theorem alpha_part_910_0 : alphaPart 910 0 = 5195659233950762288021917 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_1 : alphaPart 910 1 = 5821686094829256089063303 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_2 : alphaPart 910 2 = 4962618308809025676262265 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_3 : alphaPart 910 3 = 6050013575222215722815190 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_4 : alphaPart 910 4 = 5321197364636396256991516 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_5 : alphaPart 910 5 = 5485844409429425471890147 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_6 : alphaPart 910 6 = 5553504577549528955778125 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_7 : alphaPart 910 7 = 5794204996081818801833779 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_8 : alphaPart 910 8 = 6070455408126105304340275 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_9 : alphaPart 910 9 = 5226271889249778800664780 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_10 : alphaPart 910 10 = 6068290304961618723882132 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_11 : alphaPart 910 11 = 3931981910669458740494403 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_12 : alphaPart 910 12 = 5094065964393284895398635 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_13 : alphaPart 910 13 = 5355007328938827775348078 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_14 : alphaPart 910 14 = 4636278272873506949469818 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_15 : alphaPart 910 15 = 5716567881902691198315838 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_16 : alphaPart 910 16 = 5117295293851465783896092 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_17 : alphaPart 910 17 = 5137482054550779057960891 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_18 : alphaPart 910 18 = 5478914790302748628567297 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_19 : alphaPart 910 19 = 7874723015024230378722483 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_20 : alphaPart 910 20 = 5772122703167201648851714 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_21 : alphaPart 910 21 = 5676596057609813982202842 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_22 : alphaPart 910 22 = 4186364298356985690807980 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_23 : alphaPart 910 23 = 3787441545675674696211692 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_24 : alphaPart 910 24 = 4874696256052423616552797 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_25 : alphaPart 910 25 = 5851701985962731141498771 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_26 : alphaPart 910 26 = 5654403481088842667797828 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_27 : alphaPart 910 27 = 4810698306946381621265524 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_28 : alphaPart 910 28 = 4852184120922241691952403 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_29 : alphaPart 910 29 = 6676116485642253820046854 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_30 : alphaPart 910 30 = 4981590304328878954323438 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_31 : alphaPart 910 31 = 4363938182108184176455662 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_32 : alphaPart 910 32 = 4988056629002351827873653 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_33 : alphaPart 910 33 = 5553564370641922249584215 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_34 : alphaPart 910 34 = 4513011357199444857401456 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_35 : alphaPart 910 35 = 4996188311140568446470331 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_36 : alphaPart 910 36 = 5715094987838802419891090 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_37 : alphaPart 910 37 = 4540283884701777170425365 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_38 : alphaPart 910 38 = 6240012251553454480477862 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_39 : alphaPart 910 39 = 4112564315865327710626328 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_40 : alphaPart 910 40 = 5751208692469407629626146 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_41 : alphaPart 910 41 = 5570252354811466685094577 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_42 : alphaPart 910 42 = 2727805525505394155197724 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_43 : alphaPart 910 43 = 4756370606483717291444161 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_44 : alphaPart 910 44 = 4425372974848057184703870 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_45 : alphaPart 910 45 = 5289319449714640261292392 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_46 : alphaPart 910 46 = 4720421622070066710336264 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_47 : alphaPart 910 47 = 4820952813350641347170908 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_48 : alphaPart 910 48 = 5386051638324291139996660 := by
  rw [alpha_special_eq_910]
  decide +kernel
theorem alpha_part_910_49 : alphaPart 910 49 = 6204964370857856382760466 := by
  rw [alpha_special_eq_910]
  decide +kernel

def alphaValues910 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5195659233950762288021917 else (if b < 2 then 5821686094829256089063303 else 4962618308809025676262265)) else (if b < 4 then 6050013575222215722815190 else (if b < 5 then 5321197364636396256991516 else 5485844409429425471890147))) else (if b < 9 then (if b < 7 then 5553504577549528955778125 else (if b < 8 then 5794204996081818801833779 else 6070455408126105304340275)) else (if b < 10 then 5226271889249778800664780 else (if b < 11 then 6068290304961618723882132 else 3931981910669458740494403)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5094065964393284895398635 else (if b < 14 then 5355007328938827775348078 else 4636278272873506949469818)) else (if b < 16 then 5716567881902691198315838 else (if b < 17 then 5117295293851465783896092 else 5137482054550779057960891))) else (if b < 21 then (if b < 19 then 5478914790302748628567297 else (if b < 20 then 7874723015024230378722483 else 5772122703167201648851714)) else (if b < 23 then (if b < 22 then 5676596057609813982202842 else 4186364298356985690807980) else (if b < 24 then 3787441545675674696211692 else 4874696256052423616552797))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5851701985962731141498771 else (if b < 27 then 5654403481088842667797828 else 4810698306946381621265524)) else (if b < 29 then 4852184120922241691952403 else (if b < 30 then 6676116485642253820046854 else 4981590304328878954323438))) else (if b < 34 then (if b < 32 then 4363938182108184176455662 else (if b < 33 then 4988056629002351827873653 else 5553564370641922249584215)) else (if b < 35 then 4513011357199444857401456 else (if b < 36 then 4996188311140568446470331 else 5715094987838802419891090)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4540283884701777170425365 else (if b < 39 then 6240012251553454480477862 else 4112564315865327710626328)) else (if b < 41 then 5751208692469407629626146 else (if b < 42 then 5570252354811466685094577 else 2727805525505394155197724))) else (if b < 46 then (if b < 44 then 4756370606483717291444161 else (if b < 45 then 4425372974848057184703870 else 5289319449714640261292392)) else (if b < 48 then (if b < 47 then 4720421622070066710336264 else 4820952813350641347170908) else (if b < 49 then 5386051638324291139996660 else 6204964370857856382760466))))))

theorem alpha_row_910 : alphaRow 910 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 910 380000000000000000000000000 alphaValues910
  · intro b
    fin_cases b
    · exact alpha_part_910_0
    · exact alpha_part_910_1
    · exact alpha_part_910_2
    · exact alpha_part_910_3
    · exact alpha_part_910_4
    · exact alpha_part_910_5
    · exact alpha_part_910_6
    · exact alpha_part_910_7
    · exact alpha_part_910_8
    · exact alpha_part_910_9
    · exact alpha_part_910_10
    · exact alpha_part_910_11
    · exact alpha_part_910_12
    · exact alpha_part_910_13
    · exact alpha_part_910_14
    · exact alpha_part_910_15
    · exact alpha_part_910_16
    · exact alpha_part_910_17
    · exact alpha_part_910_18
    · exact alpha_part_910_19
    · exact alpha_part_910_20
    · exact alpha_part_910_21
    · exact alpha_part_910_22
    · exact alpha_part_910_23
    · exact alpha_part_910_24
    · exact alpha_part_910_25
    · exact alpha_part_910_26
    · exact alpha_part_910_27
    · exact alpha_part_910_28
    · exact alpha_part_910_29
    · exact alpha_part_910_30
    · exact alpha_part_910_31
    · exact alpha_part_910_32
    · exact alpha_part_910_33
    · exact alpha_part_910_34
    · exact alpha_part_910_35
    · exact alpha_part_910_36
    · exact alpha_part_910_37
    · exact alpha_part_910_38
    · exact alpha_part_910_39
    · exact alpha_part_910_40
    · exact alpha_part_910_41
    · exact alpha_part_910_42
    · exact alpha_part_910_43
    · exact alpha_part_910_44
    · exact alpha_part_910_45
    · exact alpha_part_910_46
    · exact alpha_part_910_47
    · exact alpha_part_910_48
    · exact alpha_part_910_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
