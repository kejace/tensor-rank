module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized870 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247204186813122085068600 * (r8 col / rDen col % 65536) + 1227644352038065745117392 * (r497 col / rDen col % 65536) + 1219992191377619715521590 * (r980 col / rDen col % 65536))) + (1186442153325433678403470 * (r18 col / rDen col % 65536) + 1263363578640564388651426 * (r507 col / rDen col % 65536) + 1132773772683294061784551 * (r990 col / rDen col % 65536))) + (1231399188840836934060709 * (r28 col / rDen col % 65536) + 1244598526878196697128120 * (r517 col / rDen col % 65536) + 1526239874032644404730328 * (r1000 col / rDen col % 65536))) + (1441949595651447828109705 * (r38 col / rDen col % 65536) + 1313844504324813351067690 * (r527 col / rDen col % 65536) + 1328142764268844202389082 * (r1010 col / rDen col % 65536))) + (1263995983188089298621980 * (r48 col / rDen col % 65536) + 1243632355995158111302699 * (r537 col / rDen col % 65536) + 1319321375085340442489044 * (r1020 col / rDen col % 65536))) + (1223507481743795042206571 * (r58 col / rDen col % 65536) + 1182294180078959716566566 * (r547 col / rDen col % 65536) + 1139754449653020958926338 * (r1030 col / rDen col % 65536))) + (1228072149761224577790522 * (r68 col / rDen col % 65536) + 1295356903540529337976451 * (r557 col / rDen col % 65536) + 1257145915116117056426526 * (r1040 col / rDen col % 65536))) + (1204848665583831210157888 * (r78 col / rDen col % 65536) + 1234854282086613571319788 * (r567 col / rDen col % 65536) + 1199461881174064954755520 * (r1050 col / rDen col % 65536))) + (1164031063491766404489566 * (r88 col / rDen col % 65536) + 1244751907483640468781201 * (r577 col / rDen col % 65536) + 1188775699390109316404286 * (r1060 col / rDen col % 65536))) + (1233151360420419179792928 * (r98 col / rDen col % 65536) + 1226284685691512688419312 * (r587 col / rDen col % 65536) + 1265895993934612397983758 * (r1070 col / rDen col % 65536))) + (1189935269397882960354966 * (r108 col / rDen col % 65536) + 1203882700629832577315448 * (r597 col / rDen col % 65536) + 1212236853276076209600596 * (r1080 col / rDen col % 65536))) + (1181315459145054495721676 * (r118 col / rDen col % 65536) + 1219705689494042401893266 * (r607 col / rDen col % 65536) + 1191532954053959888452376 * (r1090 col / rDen col % 65536))) + (1329929685881803392341411 * (r128 col / rDen col % 65536) + 1162842450641173624474326 * (r617 col / rDen col % 65536) + 1004308850578830877696866 * (r1100 col / rDen col % 65536))) + (1169776894139354947425837 * (r138 col / rDen col % 65536) + 1274485230095578035606544 * (r627 col / rDen col % 65536) + 1170062733938310875902288 * (r1110 col / rDen col % 65536))) + (1400140400790046511336098 * (r148 col / rDen col % 65536) + 1147331792173480313212642 * (r637 col / rDen col % 65536) + 1153935533695335857686609 * (r1120 col / rDen col % 65536))) + (1257961063730209215658160 * (r158 col / rDen col % 65536) + 1153432232338093040324616 * (r647 col / rDen col % 65536) + 1099607640394686512837016 * (r1130 col / rDen col % 65536))) + (1326132956460676941863734 * (r168 col / rDen col % 65536) + 1266854633394697748807410 * (r657 col / rDen col % 65536) + 1328249160621591738277339 * (r1140 col / rDen col % 65536))) + (1164366646607881565709880 * (r178 col / rDen col % 65536) + 1193399417140044215544070 * (r667 col / rDen col % 65536) + 1395559264323499549908052 * (r1150 col / rDen col % 65536))) + (1378017886556048120066503 * (r188 col / rDen col % 65536) + 1090274919335516911038610 * (r677 col / rDen col % 65536) + 1135695359813951844399358 * (r1160 col / rDen col % 65536))) + (1093182199085324666283793 * (r198 col / rDen col % 65536) + 1156044606745102232450860 * (r687 col / rDen col % 65536) + 1234876566692687649435084 * (r1170 col / rDen col % 65536))) + (1220916433165029493582957 * (r208 col / rDen col % 65536) + 1203696211098286142352669 * (r697 col / rDen col % 65536) + 1188724512799346757890689 * (r1180 col / rDen col % 65536))) + (1249338265096470122191233 * (r218 col / rDen col % 65536) + 1162572542455964756486721 * (r707 col / rDen col % 65536) + 1205308080028829499424361 * (r1190 col / rDen col % 65536))) + (1244229698106032632664785 * (r228 col / rDen col % 65536) + 1186828075470890907318082 * (r717 col / rDen col % 65536) + 1178125414396283521586290 * (r1200 col / rDen col % 65536))) + (1293857571801631773158616 * (r238 col / rDen col % 65536) + 1257509152533767017546480 * (r727 col / rDen col % 65536) + 1273540512861735000146986 * (r1210 col / rDen col % 65536))) + (1313799158472586100334247 * (r248 col / rDen col % 65536) + 1165366163133544185284674 * (r737 col / rDen col % 65536) + 1121460483202038918612958 * (r1220 col / rDen col % 65536))) + (1210465570877803491888649 * (r258 col / rDen col % 65536) + 1225140328654088094116491 * (r747 col / rDen col % 65536) + 1210747708199556001697971 * (r1230 col / rDen col % 65536))) + (1228977933787021916307988 * (r268 col / rDen col % 65536) + 1206004892406870009552216 * (r757 col / rDen col % 65536) + 1204205068500675323692606 * (r1240 col / rDen col % 65536))) + (1237256595888089117917834 * (r278 col / rDen col % 65536) + 1106279735480644940932564 * (r767 col / rDen col % 65536) + 1026922582486739896814792 * (r1250 col / rDen col % 65536))) + (1187721417532736629005871 * (r288 col / rDen col % 65536) + 1141382924839509092402411 * (r777 col / rDen col % 65536) + 1232321122348191282588853 * (r1260 col / rDen col % 65536))) + (1223049532108562191671985 * (r298 col / rDen col % 65536) + 1204778535126661015326698 * (r787 col / rDen col % 65536) + 1182978839127822321777994 * (r1270 col / rDen col % 65536))) + (1015950410628296734535972 * (r308 col / rDen col % 65536) + 1233247993184761915728573 * (r797 col / rDen col % 65536) + 1195135816010973645829524 * (r1280 col / rDen col % 65536))) + (1215330871674877182453728 * (r318 col / rDen col % 65536) + 1201420155373584490014517 * (r807 col / rDen col % 65536) + 1136359093360609223281504 * (r1290 col / rDen col % 65536))) + (1189471155829161566080138 * (r328 col / rDen col % 65536) + 1248036711609254264700256 * (r817 col / rDen col % 65536) + 1190355033886704605114736 * (r1300 col / rDen col % 65536))) + (1554682649339077751258488 * (r338 col / rDen col % 65536) + 1300765112776481372476897 * (r827 col / rDen col % 65536) + 1332821736050625374007928 * (r1310 col / rDen col % 65536))) + (1305897812846433584631893 * (r348 col / rDen col % 65536) + 1289939275759963926009565 * (r837 col / rDen col % 65536) + 1310199988374513518644009 * (r1320 col / rDen col % 65536))) + (1189745270954937908839400 * (r358 col / rDen col % 65536) + 1100021780858137506473964 * (r847 col / rDen col % 65536) + 1324277192246372640378168 * (r1330 col / rDen col % 65536))) + (1203776616692802175289984 * (r368 col / rDen col % 65536) + 1205185228743544125354624 * (r857 col / rDen col % 65536) + 1225582351734886001100825 * (r1340 col / rDen col % 65536))) + (970829729519802351363642 * (r378 col / rDen col % 65536) + 1070967248663367951774253 * (r867 col / rDen col % 65536) + 1291098629682647915597458 * (r1350 col / rDen col % 65536))) + (1322263930956511777099786 * (r388 col / rDen col % 65536) + 1017719743989241659520174 * (r877 col / rDen col % 65536) + 1154293915963341883525996 * (r1360 col / rDen col % 65536))) + (1124886468045264539821240 * (r398 col / rDen col % 65536) + 1387448719857766183615900 * (r887 col / rDen col % 65536) + 1178023812263533744321522 * (r1370 col / rDen col % 65536))) + (1227097302069465803272307 * (r408 col / rDen col % 65536) + 1145242098853163938861756 * (r897 col / rDen col % 65536) + 1112619112599166446394996 * (r1380 col / rDen col % 65536))) + (1211141057438100265721728 * (r418 col / rDen col % 65536) + 1202591978204493396251232 * (r907 col / rDen col % 65536) + 1190673394181680953934324 * (r1390 col / rDen col % 65536))) + (1301331321968735101519679 * (r428 col / rDen col % 65536) + 1112230014336708619444171 * (r917 col / rDen col % 65536) + 1190949644508102578197861 * (r1400 col / rDen col % 65536))) + (1191033711557172648841126 * (r438 col / rDen col % 65536) + 1184164954320314951528176 * (r927 col / rDen col % 65536) + 1490024245385511419075176 * (r1410 col / rDen col % 65536))) + (1277857955603364761164036 * (r448 col / rDen col % 65536) + 1268203490172024650639563 * (r937 col / rDen col % 65536) + 1332292985138776939260556 * (r1420 col / rDen col % 65536))) + (1128864969454515695689277 * (r458 col / rDen col % 65536) + 1170929100228098015929565 * (r947 col / rDen col % 65536) + 1240570337274635040786305 * (r1430 col / rDen col % 65536))) + (1231526378788187804685031 * (r468 col / rDen col % 65536) + 1195327799999503192919560 * (r957 col / rDen col % 65536) + 1178269277565726375112696 * (r1440 col / rDen col % 65536))) + (1219683744463907882663480 * (r478 col / rDen col % 65536) + 1245398952966478779935687 * (r967 col / rDen col % 65536) + 1266239784239947604320520 * (r1450 col / rDen col % 65536))) + (1130501508466878064185722 * (r488 col / rDen col % 65536) + 1253239027071991550642708 * (r977 col / rDen col % 65536) + 1155180259701832292613794 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 179196231998887833194781408 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r8 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r18 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r28 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r38 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r48 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r58 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r68 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r78 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r88 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r98 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r108 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r118 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r128 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r138 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r148 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r158 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r168 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r178 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r188 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r198 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r208 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r218 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r228 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r238 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r248 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r258 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r268 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r278 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r288 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r298 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r308 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r318 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r328 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r338 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r348 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r358 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r368 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r378 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r388 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r398 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r408 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r418 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r428 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r438 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r448 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r458 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r468 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r478 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r488 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_870 (col : Nat) : specialized870 col = jrNat 870 col := by
  rfl

def alphaSpecial870 (b : Nat) : Nat :=
  sumNat (fun j => (specialized870 (20*b+j) - if 870 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_870 (b : Nat) : alphaPart 870 b = alphaSpecial870 b := by
  unfold alphaPart alphaSpecial870
  simp only [specialized_correct_870]

theorem alpha_part_870_0 : alphaPart 870 0 = 3935325569952639654747250 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_1 : alphaPart 870 1 = 5566962215569251181244511 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_2 : alphaPart 870 2 = 4168933317949050373837051 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_3 : alphaPart 870 3 = 6807966547111670650728925 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_4 : alphaPart 870 4 = 3978491291929788604045883 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_5 : alphaPart 870 5 = 4986741564184924203401990 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_6 : alphaPart 870 6 = 4409413266039600331205381 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_7 : alphaPart 870 7 = 4833311335467580486891445 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_8 : alphaPart 870 8 = 5419803598311036268015636 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_9 : alphaPart 870 9 = 5909563784680926948319261 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_10 : alphaPart 870 10 = 6204556161541038927911548 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_11 : alphaPart 870 11 = 6060821095317777150465586 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_12 : alphaPart 870 12 = 4097744475085287997064837 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_13 : alphaPart 870 13 = 4279630604303388832208600 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_14 : alphaPart 870 14 = 5143500510157355002136881 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_15 : alphaPart 870 15 = 5556019007197556161173474 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_16 : alphaPart 870 16 = 4350586688025888401875856 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_17 : alphaPart 870 17 = 5414909105433810524244696 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_18 : alphaPart 870 18 = 4554809319766773039440518 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_19 : alphaPart 870 19 = 4996208817601247935431180 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_20 : alphaPart 870 20 = 4409623232455450945846929 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_21 : alphaPart 870 21 = 6759684714830191381789022 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_22 : alphaPart 870 22 = 5315314210138877171688481 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_23 : alphaPart 870 23 = 5675316239953253539304717 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_24 : alphaPart 870 24 = 3543089069543331147635956 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_25 : alphaPart 870 25 = 4681516172893789743993233 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_26 : alphaPart 870 26 = 5823851502920377743325510 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_27 : alphaPart 870 27 = 4522050973122711186200743 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_28 : alphaPart 870 28 = 4295927497952746679885789 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_29 : alphaPart 870 29 = 3794817757882949124977855 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_30 : alphaPart 870 30 = 4400296318192429591269881 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_31 : alphaPart 870 31 = 7020498828746068382385845 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_32 : alphaPart 870 32 = 5833396891922771946324516 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_33 : alphaPart 870 33 = 5168202130625024613314807 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_34 : alphaPart 870 34 = 5251280484310994247568628 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_35 : alphaPart 870 35 = 4616118747386086045646168 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_36 : alphaPart 870 36 = 4335963168660760629176816 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_37 : alphaPart 870 37 = 4471432265336943521857834 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_38 : alphaPart 870 38 = 5425138798490915424401384 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_39 : alphaPart 870 39 = 5473391937993820558460609 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_40 : alphaPart 870 40 = 4362498740886773315886738 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_41 : alphaPart 870 41 = 5118743631184834263967512 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_42 : alphaPart 870 42 = 6818053239127364529817488 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_43 : alphaPart 870 43 = 6094483086446086030520267 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_44 : alphaPart 870 44 = 6655632758277148323594873 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_45 : alphaPart 870 45 = 5477268516902035938413511 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_46 : alphaPart 870 46 = 5625904489028060446795502 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_47 : alphaPart 870 47 = 5093972507833549022278754 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_48 : alphaPart 870 48 = 6540675875582348186065235 := by
  rw [alpha_special_eq_870]
  decide +kernel
theorem alpha_part_870_49 : alphaPart 870 49 = 5121100906664435783176702 := by
  rw [alpha_special_eq_870]
  decide +kernel

def alphaValues870 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3935325569952639654747250 else (if b < 2 then 5566962215569251181244511 else 4168933317949050373837051)) else (if b < 4 then 6807966547111670650728925 else (if b < 5 then 3978491291929788604045883 else 4986741564184924203401990))) else (if b < 9 then (if b < 7 then 4409413266039600331205381 else (if b < 8 then 4833311335467580486891445 else 5419803598311036268015636)) else (if b < 10 then 5909563784680926948319261 else (if b < 11 then 6204556161541038927911548 else 6060821095317777150465586)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4097744475085287997064837 else (if b < 14 then 4279630604303388832208600 else 5143500510157355002136881)) else (if b < 16 then 5556019007197556161173474 else (if b < 17 then 4350586688025888401875856 else 5414909105433810524244696))) else (if b < 21 then (if b < 19 then 4554809319766773039440518 else (if b < 20 then 4996208817601247935431180 else 4409623232455450945846929)) else (if b < 23 then (if b < 22 then 6759684714830191381789022 else 5315314210138877171688481) else (if b < 24 then 5675316239953253539304717 else 3543089069543331147635956))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4681516172893789743993233 else (if b < 27 then 5823851502920377743325510 else 4522050973122711186200743)) else (if b < 29 then 4295927497952746679885789 else (if b < 30 then 3794817757882949124977855 else 4400296318192429591269881))) else (if b < 34 then (if b < 32 then 7020498828746068382385845 else (if b < 33 then 5833396891922771946324516 else 5168202130625024613314807)) else (if b < 35 then 5251280484310994247568628 else (if b < 36 then 4616118747386086045646168 else 4335963168660760629176816)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4471432265336943521857834 else (if b < 39 then 5425138798490915424401384 else 5473391937993820558460609)) else (if b < 41 then 4362498740886773315886738 else (if b < 42 then 5118743631184834263967512 else 6818053239127364529817488))) else (if b < 46 then (if b < 44 then 6094483086446086030520267 else (if b < 45 then 6655632758277148323594873 else 5477268516902035938413511)) else (if b < 48 then (if b < 47 then 5625904489028060446795502 else 5093972507833549022278754) else (if b < 49 then 6540675875582348186065235 else 5121100906664435783176702))))))

theorem alpha_row_870 : alphaRow 870 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 870 380000000000000000000000000 alphaValues870
  · intro b
    fin_cases b
    · exact alpha_part_870_0
    · exact alpha_part_870_1
    · exact alpha_part_870_2
    · exact alpha_part_870_3
    · exact alpha_part_870_4
    · exact alpha_part_870_5
    · exact alpha_part_870_6
    · exact alpha_part_870_7
    · exact alpha_part_870_8
    · exact alpha_part_870_9
    · exact alpha_part_870_10
    · exact alpha_part_870_11
    · exact alpha_part_870_12
    · exact alpha_part_870_13
    · exact alpha_part_870_14
    · exact alpha_part_870_15
    · exact alpha_part_870_16
    · exact alpha_part_870_17
    · exact alpha_part_870_18
    · exact alpha_part_870_19
    · exact alpha_part_870_20
    · exact alpha_part_870_21
    · exact alpha_part_870_22
    · exact alpha_part_870_23
    · exact alpha_part_870_24
    · exact alpha_part_870_25
    · exact alpha_part_870_26
    · exact alpha_part_870_27
    · exact alpha_part_870_28
    · exact alpha_part_870_29
    · exact alpha_part_870_30
    · exact alpha_part_870_31
    · exact alpha_part_870_32
    · exact alpha_part_870_33
    · exact alpha_part_870_34
    · exact alpha_part_870_35
    · exact alpha_part_870_36
    · exact alpha_part_870_37
    · exact alpha_part_870_38
    · exact alpha_part_870_39
    · exact alpha_part_870_40
    · exact alpha_part_870_41
    · exact alpha_part_870_42
    · exact alpha_part_870_43
    · exact alpha_part_870_44
    · exact alpha_part_870_45
    · exact alpha_part_870_46
    · exact alpha_part_870_47
    · exact alpha_part_870_48
    · exact alpha_part_870_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
