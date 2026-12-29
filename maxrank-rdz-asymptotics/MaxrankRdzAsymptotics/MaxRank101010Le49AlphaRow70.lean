module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized70 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247204186813122085068600 * (r0 col / rDen col % 65536) + 1277455230687424363108304 * (r497 col / rDen col % 65536) + 1249440317358097092042838 * (r980 col / rDen col % 65536))) + (1186442153325433678403470 * (r10 col / rDen col % 65536) + 1178371289013061396971136 * (r507 col / rDen col % 65536) + 1251668028147257712326336 * (r990 col / rDen col % 65536))) + (1231399188840836934060709 * (r20 col / rDen col % 65536) + 1215526589407976012244472 * (r517 col / rDen col % 65536) + 1267640651935359044369944 * (r1000 col / rDen col % 65536))) + (1441949595651447828109705 * (r30 col / rDen col % 65536) + 1460258064311839053878290 * (r527 col / rDen col % 65536) + 1494509482702415330996482 * (r1010 col / rDen col % 65536))) + (1263995983188089298621980 * (r40 col / rDen col % 65536) + 1175035949908469943845216 * (r537 col / rDen col % 65536) + 1101127941139483551410816 * (r1020 col / rDen col % 65536))) + (1223507481743795042206571 * (r50 col / rDen col % 65536) + 1232464641944412392514991 * (r547 col / rDen col % 65536) + 1270064097851432069806453 * (r1030 col / rDen col % 65536))) + (1228072149761224577790522 * (r60 col / rDen col % 65536) + 1265811645195164831556633 * (r557 col / rDen col % 65536) + 1240662549244516706585594 * (r1040 col / rDen col % 65536))) + (1204848665583831210157888 * (r70 col / rDen col % 65536) + 1178607103238438319213760 * (r567 col / rDen col % 65536) + 1219992209135073286749184 * (r1050 col / rDen col % 65536))) + (1164031063491766404489566 * (r80 col / rDen col % 65536) + 1300759162732427792606266 * (r577 col / rDen col % 65536) + 1157274829665379851031372 * (r1060 col / rDen col % 65536))) + (1233151360420419179792928 * (r90 col / rDen col % 65536) + 1168188104695295301600128 * (r587 col / rDen col % 65536) + 1075228450784596812342000 * (r1070 col / rDen col % 65536))) + (1189935269397882960354966 * (r100 col / rDen col % 65536) + 1225297708168709473300972 * (r597 col / rDen col % 65536) + 1198176940941046651055986 * (r1080 col / rDen col % 65536))) + (1181315459145054495721676 * (r110 col / rDen col % 65536) + 1184916885981017068339771 * (r607 col / rDen col % 65536) + 1247663221792546424938276 * (r1090 col / rDen col % 65536))) + (1329929685881803392341411 * (r120 col / rDen col % 65536) + 1133244281975667716892931 * (r617 col / rDen col % 65536) + 872888607305500845341689 * (r1100 col / rDen col % 65536))) + (1169776894139354947425837 * (r130 col / rDen col % 65536) + 1285622671854558008647764 * (r627 col / rDen col % 65536) + 1163460548986998310135268 * (r1110 col / rDen col % 65536))) + (1400140400790046511336098 * (r140 col / rDen col % 65536) + 1208680920638501702564092 * (r637 col / rDen col % 65536) + 1208707177235196213702334 * (r1120 col / rDen col % 65536))) + (1257961063730209215658160 * (r150 col / rDen col % 65536) + 1232768113974976528581536 * (r647 col / rDen col % 65536) + 1255893340292484502567136 * (r1130 col / rDen col % 65536))) + (1326132956460676941863734 * (r160 col / rDen col % 65536) + 1158770896543623885302416 * (r657 col / rDen col % 65536) + 1105615349431332185088856 * (r1140 col / rDen col % 65536))) + (1164366646607881565709880 * (r170 col / rDen col % 65536) + 1176982581393257403324160 * (r667 col / rDen col % 65536) + 1592896066049325354598912 * (r1150 col / rDen col % 65536))) + (1378017886556048120066503 * (r180 col / rDen col % 65536) + 1502332100671534411883674 * (r677 col / rDen col % 65536) + 1390014010430375187487030 * (r1160 col / rDen col % 65536))) + (1093182199085324666283793 * (r190 col / rDen col % 65536) + 1202070528363113094357382 * (r687 col / rDen col % 65536) + 1212289961996413244026198 * (r1170 col / rDen col % 65536))) + (1220916433165029493582957 * (r200 col / rDen col % 65536) + 1236704205360468331405093 * (r697 col / rDen col % 65536) + 1316230160184537263954473 * (r1180 col / rDen col % 65536))) + (1249338265096470122191233 * (r210 col / rDen col % 65536) + 1361230258173686031896466 * (r707 col / rDen col % 65536) + 1220812741753533461058146 * (r1190 col / rDen col % 65536))) + (1244229698106032632664785 * (r220 col / rDen col % 65536) + 1142008995142853712455579 * (r717 col / rDen col % 65536) + 1115655425304283821189283 * (r1200 col / rDen col % 65536))) + (1293857571801631773158616 * (r230 col / rDen col % 65536) + 1229961847968238538483856 * (r727 col / rDen col % 65536) + 1236903243919137153065126 * (r1210 col / rDen col % 65536))) + (1313799158472586100334247 * (r240 col / rDen col % 65536) + 1255183239105206891122768 * (r737 col / rDen col % 65536) + 1301808112179965609366704 * (r1220 col / rDen col % 65536))) + (1210465570877803491888649 * (r250 col / rDen col % 65536) + 1172763037288568829781705 * (r747 col / rDen col % 65536) + 1204862510626444014799873 * (r1230 col / rDen col % 65536))) + (1228977933787021916307988 * (r260 col / rDen col % 65536) + 1187354710973253937582912 * (r757 col / rDen col % 65536) + 1174062973708204285644688 * (r1240 col / rDen col % 65536))) + (1237256595888089117917834 * (r270 col / rDen col % 65536) + 1213478578536562267391626 * (r767 col / rDen col % 65536) + 1216998381453160746983076 * (r1250 col / rDen col % 65536))) + (1187721417532736629005871 * (r280 col / rDen col % 65536) + 1217730098597578600299311 * (r777 col / rDen col % 65536) + 1205876220203134689960433 * (r1260 col / rDen col % 65536))) + (1223049532108562191671985 * (r290 col / rDen col % 65536) + 1191730213952414814964815 * (r787 col / rDen col % 65536) + 1101343606272208738134367 * (r1270 col / rDen col % 65536))) + (1015950410628296734535972 * (r300 col / rDen col % 65536) + 1283319582331497065563929 * (r797 col / rDen col % 65536) + 1166746601832264519415428 * (r1280 col / rDen col % 65536))) + (1215330871674877182453728 * (r310 col / rDen col % 65536) + 1217150152973638831741505 * (r807 col / rDen col % 65536) + 1288440826990177599562208 * (r1290 col / rDen col % 65536))) + (1189471155829161566080138 * (r320 col / rDen col % 65536) + 1299446650540853150054236 * (r817 col / rDen col % 65536) + 1165944366896148229823846 * (r1300 col / rDen col % 65536))) + (1554682649339077751258488 * (r330 col / rDen col % 65536) + 1481641025379142006849178 * (r827 col / rDen col % 65536) + 1576832618338341767844400 * (r1310 col / rDen col % 65536))) + (1305897812846433584631893 * (r340 col / rDen col % 65536) + 1204154015888530680491009 * (r837 col / rDen col % 65536) + 1202960632115666103807677 * (r1320 col / rDen col % 65536))) + (1189745270954937908839400 * (r350 col / rDen col % 65536) + 1194130936996354327479924 * (r847 col / rDen col % 65536) + 1224596588462417171804808 * (r1330 col / rDen col % 65536))) + (1203776616692802175289984 * (r360 col / rDen col % 65536) + 1215647461138764346516352 * (r857 col / rDen col % 65536) + 1178994923185121223820739 * (r1340 col / rDen col % 65536))) + (970829729519802351363642 * (r370 col / rDen col % 65536) + 1587344768361828689803101 * (r867 col / rDen col % 65536) + 983526642259214088058226 * (r1350 col / rDen col % 65536))) + (1322263930956511777099786 * (r380 col / rDen col % 65536) + 1277767348469222807752243 * (r877 col / rDen col % 65536) + 1228595402598801417592206 * (r1360 col / rDen col % 65536))) + (1124886468045264539821240 * (r390 col / rDen col % 65536) + 1068034898435419528189984 * (r887 col / rDen col % 65536) + 1233313796036998090509808 * (r1370 col / rDen col % 65536))) + (1227097302069465803272307 * (r400 col / rDen col % 65536) + 1186452691304639428967259 * (r897 col / rDen col % 65536) + 1174940478337573946424033 * (r1380 col / rDen col % 65536))) + (1211141057438100265721728 * (r410 col / rDen col % 65536) + 1205019499247181514527616 * (r907 col / rDen col % 65536) + 1197668856169041916375696 * (r1390 col / rDen col % 65536))) + (1301331321968735101519679 * (r420 col / rDen col % 65536) + 1482391814699835664400890 * (r917 col / rDen col % 65536) + 1259764349778405575918758 * (r1400 col / rDen col % 65536))) + (1191033711557172648841126 * (r430 col / rDen col % 65536) + 1204947260455513050024076 * (r927 col / rDen col % 65536) + 1254092525348482323318226 * (r1410 col / rDen col % 65536))) + (1277857955603364761164036 * (r440 col / rDen col % 65536) + 1167740553163418283307585 * (r937 col / rDen col % 65536) + 1123212100845550957484836 * (r1420 col / rDen col % 65536))) + (1128864969454515695689277 * (r450 col / rDen col % 65536) + 1334367562453057443635468 * (r947 col / rDen col % 65536) + 1104455130811962256728188 * (r1430 col / rDen col % 65536))) + (1231526378788187804685031 * (r460 col / rDen col % 65536) + 1264941968171197022120596 * (r957 col / rDen col % 65536) + 1335213430770284809351276 * (r1440 col / rDen col % 65536))) + (1219683744463907882663480 * (r470 col / rDen col % 65536) + 1235614277679199655287649 * (r967 col / rDen col % 65536) + 1250864123260249947222968 * (r1450 col / rDen col % 65536))) + (1130501508466878064185722 * (r480 col / rDen col % 65536) + 1145021616710450530647026 * (r977 col / rDen col % 65536) + 1286432444906214311619701 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 181269652070918107224224371 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_70 (col : Nat) : specialized70 col = jrNat 70 col := by
  rfl

def alphaSpecial70 (b : Nat) : Nat :=
  sumNat (fun j => (specialized70 (20*b+j) - if 70 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_70 (b : Nat) : alphaPart 70 b = alphaSpecial70 b := by
  unfold alphaPart alphaSpecial70
  simp only [specialized_correct_70]

theorem alpha_part_70_0 : alphaPart 70 0 = 5426326684990831640057327 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_1 : alphaPart 70 1 = 5950731502286864640824713 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_2 : alphaPart 70 2 = 4968570580121317241458186 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_3 : alphaPart 70 3 = 4903849328270646677938967 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_4 : alphaPart 70 4 = 6002868043384068973900903 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_5 : alphaPart 70 5 = 5986146056444169909351020 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_6 : alphaPart 70 6 = 4025835689809947205814139 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_7 : alphaPart 70 7 = 7549757121181571511921605 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_8 : alphaPart 70 8 = 5746355776220083200969224 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_9 : alphaPart 70 9 = 4828341183181204628798777 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_10 : alphaPart 70 10 = 7171388411860961959410206 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_11 : alphaPart 70 11 = 6393444619914190277758820 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_12 : alphaPart 70 12 = 4843978176345185264625137 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_13 : alphaPart 70 13 = 8501115178715316038238522 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_14 : alphaPart 70 14 = 5592693115870290825231713 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_15 : alphaPart 70 15 = 6458923299122100918811346 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_16 : alphaPart 70 16 = 6276751245769648029513450 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_17 : alphaPart 70 17 = 5523228967652414136968216 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_18 : alphaPart 70 18 = 6431753938992143294640751 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_19 : alphaPart 70 19 = 4043756039057632982535695 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_20 : alphaPart 70 20 = 6613529320875986155816587 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_21 : alphaPart 70 21 = 5768652063981627839629960 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_22 : alphaPart 70 22 = 5523128341599946033178678 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_23 : alphaPart 70 23 = 6177080225003606189405050 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_24 : alphaPart 70 24 = 7344517245486810806853244 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_25 : alphaPart 70 25 = 4568835216062659172256397 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_26 : alphaPart 70 26 = 4534905619734240241163362 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_27 : alphaPart 70 27 = 5582957117042330489538645 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_28 : alphaPart 70 28 = 4811405868486308151068341 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_29 : alphaPart 70 29 = 6809250239104693778454629 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_30 : alphaPart 70 30 = 8564379190024425213962721 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_31 : alphaPart 70 31 = 7072423937076503639160772 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_32 : alphaPart 70 32 = 5798958901651662166494062 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_33 : alphaPart 70 33 = 5760972882680370002911872 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_34 : alphaPart 70 34 = 6421568091956219179159723 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_35 : alphaPart 70 35 = 4528305644922148341598047 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_36 : alphaPart 70 36 = 6557265546199088259834313 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_37 : alphaPart 70 37 = 6390278596355631989361944 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_38 : alphaPart 70 38 = 5372409486234144658740816 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_39 : alphaPart 70 39 = 7687922803997553904736425 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_40 : alphaPart 70 40 = 4942345348593316175895766 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_41 : alphaPart 70 41 = 5176044039598474684823896 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_42 : alphaPart 70 42 = 5742831318480659924095699 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_43 : alphaPart 70 43 = 5238124511878314884543432 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_44 : alphaPart 70 44 = 6114161118529243636192256 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_45 : alphaPart 70 45 = 5510523302834734666121358 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_46 : alphaPart 70 46 = 6020090455153511221306480 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_47 : alphaPart 70 47 = 6548065093717943546834686 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_48 : alphaPart 70 48 = 8936076959401657207692469 := by
  rw [alpha_special_eq_70]
  decide +kernel
theorem alpha_part_70_49 : alphaPart 70 49 = 4627796344120642946223530 := by
  rw [alpha_special_eq_70]
  decide +kernel

def alphaValues70 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5426326684990831640057327 else (if b < 2 then 5950731502286864640824713 else 4968570580121317241458186)) else (if b < 4 then 4903849328270646677938967 else (if b < 5 then 6002868043384068973900903 else 5986146056444169909351020))) else (if b < 9 then (if b < 7 then 4025835689809947205814139 else (if b < 8 then 7549757121181571511921605 else 5746355776220083200969224)) else (if b < 10 then 4828341183181204628798777 else (if b < 11 then 7171388411860961959410206 else 6393444619914190277758820)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4843978176345185264625137 else (if b < 14 then 8501115178715316038238522 else 5592693115870290825231713)) else (if b < 16 then 6458923299122100918811346 else (if b < 17 then 6276751245769648029513450 else 5523228967652414136968216))) else (if b < 21 then (if b < 19 then 6431753938992143294640751 else (if b < 20 then 4043756039057632982535695 else 6613529320875986155816587)) else (if b < 23 then (if b < 22 then 5768652063981627839629960 else 5523128341599946033178678) else (if b < 24 then 6177080225003606189405050 else 7344517245486810806853244))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4568835216062659172256397 else (if b < 27 then 4534905619734240241163362 else 5582957117042330489538645)) else (if b < 29 then 4811405868486308151068341 else (if b < 30 then 6809250239104693778454629 else 8564379190024425213962721))) else (if b < 34 then (if b < 32 then 7072423937076503639160772 else (if b < 33 then 5798958901651662166494062 else 5760972882680370002911872)) else (if b < 35 then 6421568091956219179159723 else (if b < 36 then 4528305644922148341598047 else 6557265546199088259834313)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6390278596355631989361944 else (if b < 39 then 5372409486234144658740816 else 7687922803997553904736425)) else (if b < 41 then 4942345348593316175895766 else (if b < 42 then 5176044039598474684823896 else 5742831318480659924095699))) else (if b < 46 then (if b < 44 then 5238124511878314884543432 else (if b < 45 then 6114161118529243636192256 else 5510523302834734666121358)) else (if b < 48 then (if b < 47 then 6020090455153511221306480 else 6548065093717943546834686) else (if b < 49 then 8936076959401657207692469 else 4627796344120642946223530))))))

theorem alpha_row_70 : alphaRow 70 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 70 380000000000000000000000000 alphaValues70
  · intro b
    fin_cases b
    · exact alpha_part_70_0
    · exact alpha_part_70_1
    · exact alpha_part_70_2
    · exact alpha_part_70_3
    · exact alpha_part_70_4
    · exact alpha_part_70_5
    · exact alpha_part_70_6
    · exact alpha_part_70_7
    · exact alpha_part_70_8
    · exact alpha_part_70_9
    · exact alpha_part_70_10
    · exact alpha_part_70_11
    · exact alpha_part_70_12
    · exact alpha_part_70_13
    · exact alpha_part_70_14
    · exact alpha_part_70_15
    · exact alpha_part_70_16
    · exact alpha_part_70_17
    · exact alpha_part_70_18
    · exact alpha_part_70_19
    · exact alpha_part_70_20
    · exact alpha_part_70_21
    · exact alpha_part_70_22
    · exact alpha_part_70_23
    · exact alpha_part_70_24
    · exact alpha_part_70_25
    · exact alpha_part_70_26
    · exact alpha_part_70_27
    · exact alpha_part_70_28
    · exact alpha_part_70_29
    · exact alpha_part_70_30
    · exact alpha_part_70_31
    · exact alpha_part_70_32
    · exact alpha_part_70_33
    · exact alpha_part_70_34
    · exact alpha_part_70_35
    · exact alpha_part_70_36
    · exact alpha_part_70_37
    · exact alpha_part_70_38
    · exact alpha_part_70_39
    · exact alpha_part_70_40
    · exact alpha_part_70_41
    · exact alpha_part_70_42
    · exact alpha_part_70_43
    · exact alpha_part_70_44
    · exact alpha_part_70_45
    · exact alpha_part_70_46
    · exact alpha_part_70_47
    · exact alpha_part_70_48
    · exact alpha_part_70_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
