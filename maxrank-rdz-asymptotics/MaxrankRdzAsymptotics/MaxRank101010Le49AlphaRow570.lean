module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized570 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1247204186813122085068600 * (r5 col / rDen col % 65536) + 1279809058518494661047408 * (r497 col / rDen col % 65536) + 1250831897277689706745954 * (r980 col / rDen col % 65536))) + (1186442153325433678403470 * (r15 col / rDen col % 65536) + 1221703992967556643302164 * (r507 col / rDen col % 65536) + 1191050652188922468919974 * (r990 col / rDen col % 65536))) + (1231399188840836934060709 * (r25 col / rDen col % 65536) + 1190439885830070412263757 * (r517 col / rDen col % 65536) + 1044490680012200263693849 * (r1000 col / rDen col % 65536))) + (1441949595651447828109705 * (r35 col / rDen col % 65536) + 1158935599109057742197185 * (r527 col / rDen col % 65536) + 1152122959688133886626937 * (r1010 col / rDen col % 65536))) + (1263995983188089298621980 * (r45 col / rDen col % 65536) + 1188452677628906035759507 * (r537 col / rDen col % 65536) + 1143804257008553833393972 * (r1020 col / rDen col % 65536))) + (1223507481743795042206571 * (r55 col / rDen col % 65536) + 1248599591099580489677476 * (r547 col / rDen col % 65536) + 1311972014779679678672716 * (r1030 col / rDen col % 65536))) + (1228072149761224577790522 * (r65 col / rDen col % 65536) + 1153043046226173496817939 * (r557 col / rDen col % 65536) + 1177748695051554642607038 * (r1040 col / rDen col % 65536))) + (1204848665583831210157888 * (r75 col / rDen col % 65536) + 1273882112278779858670976 * (r567 col / rDen col % 65536) + 1185216648437779716683776 * (r1050 col / rDen col % 65536))) + (1164031063491766404489566 * (r85 col / rDen col % 65536) + 1280668985855585712549256 * (r577 col / rDen col % 65536) + 1168574402224916722233328 * (r1060 col / rDen col % 65536))) + (1233151360420419179792928 * (r95 col / rDen col % 65536) + 1206936478188043469952496 * (r587 col / rDen col % 65536) + 1202396987180955677274766 * (r1070 col / rDen col % 65536))) + (1189935269397882960354966 * (r105 col / rDen col % 65536) + 1172795920127755818949856 * (r597 col / rDen col % 65536) + 1232646718079720719040976 * (r1080 col / rDen col % 65536))) + (1181315459145054495721676 * (r115 col / rDen col % 65536) + 1152369908235564289785811 * (r607 col / rDen col % 65536) + 1300176398172702196145476 * (r1090 col / rDen col % 65536))) + (1329929685881803392341411 * (r125 col / rDen col % 65536) + 1195930552005223654602011 * (r617 col / rDen col % 65536) + 1151224910820888839874497 * (r1100 col / rDen col % 65536))) + (1169776894139354947425837 * (r135 col / rDen col % 65536) + 1287252891215818023565485 * (r627 col / rDen col % 65536) + 1162494168199815187023857 * (r1110 col / rDen col % 65536))) + (1400140400790046511336098 * (r145 col / rDen col % 65536) + 1135668168572910463633414 * (r637 col / rDen col % 65536) + 1143522413733937370079395 * (r1120 col / rDen col % 65536))) + (1257961063730209215658160 * (r155 col / rDen col % 65536) + 1321174661527555409986784 * (r647 col / rDen col % 65536) + 1430047567544171524962464 * (r1130 col / rDen col % 65536))) + (1326132956460676941863734 * (r165 col / rDen col % 65536) + 1316615740638096201458800 * (r657 col / rDen col % 65536) + 1430748438287295039707944 * (r1140 col / rDen col % 65536))) + (1164366646607881565709880 * (r175 col / rDen col % 65536) + 1204135360856056848487864 * (r667 col / rDen col % 65536) + 1266509011942124951488528 * (r1150 col / rDen col % 65536))) + (1378017886556048120066503 * (r185 col / rDen col % 65536) + 1054948941240693992652877 * (r677 col / rDen col % 65536) + 1113892426901457529491099 * (r1160 col / rDen col % 65536))) + (1093182199085324666283793 * (r195 col / rDen col % 65536) + 1227224126516382206068294 * (r687 col / rDen col % 65536) + 1199946170537069494430742 * (r1170 col / rDen col % 65536))) + (1220916433165029493582957 * (r205 col / rDen col % 65536) + 1208446664169901755220690 * (r697 col / rDen col % 65536) + 1207074903600380284694650 * (r1180 col / rDen col % 65536))) + (1249338265096470122191233 * (r215 col / rDen col % 65536) + 975804210012594099734689 * (r707 col / rDen col % 65536) + 1190731350376223331261385 * (r1190 col / rDen col % 65536))) + (1244229698106032632664785 * (r225 col / rDen col % 65536) + 1189319613135551681052822 * (r717 col / rDen col % 65536) + 1181598183797049164477350 * (r1200 col / rDen col % 65536))) + (1293857571801631773158616 * (r235 col / rDen col % 65536) + 1258243936687065582684048 * (r727 col / rDen col % 65536) + 1274517758551059019208006 * (r1210 col / rDen col % 65536))) + (1313799158472586100334247 * (r245 col / rDen col % 65536) + 1120337726910520636169836 * (r737 col / rDen col % 65536) + 1031045919806898001580116 * (r1220 col / rDen col % 65536))) + (1210465570877803491888649 * (r255 col / rDen col % 65536) + 1280868388225801045826089 * (r747 col / rDen col % 65536) + 1217009403533453950399585 * (r1230 col / rDen col % 65536))) + (1228977933787021916307988 * (r265 col / rDen col % 65536) + 1208709031631761353821164 * (r757 col / rDen col % 65536) + 1208575450694480633004847 * (r1240 col / rDen col % 65536))) + (1237256595888089117917834 * (r275 col / rDen col % 65536) + 1171499455230046582691710 * (r767 col / rDen col % 65536) + 1142564598634872966856364 * (r1250 col / rDen col % 65536))) + (1187721417532736629005871 * (r285 col / rDen col % 65536) + 1139746443421043302353371 * (r777 col / rDen col % 65536) + 1232887961811177390979525 * (r1260 col / rDen col % 65536))) + (1223049532108562191671985 * (r295 col / rDen col % 65536) + 1201218834812133520220730 * (r787 col / rDen col % 65536) + 1160708007486567850511002 * (r1270 col / rDen col % 65536))) + (1015950410628296734535972 * (r305 col / rDen col % 65536) + 1199484885541073086088209 * (r797 col / rDen col % 65536) + 1214278569627731815534948 * (r1280 col / rDen col % 65536))) + (1215330871674877182453728 * (r315 col / rDen col % 65536) + 1223056984149444311203063 * (r807 col / rDen col % 65536) + 1345549616725185296541472 * (r1290 col / rDen col % 65536))) + (1189471155829161566080138 * (r325 col / rDen col % 65536) + 1239357998987724897852154 * (r817 col / rDen col % 65536) + 1194475893940492323494897 * (r1300 col / rDen col % 65536))) + (1554682649339077751258488 * (r335 col / rDen col % 65536) + 1160486730799307815681932 * (r827 col / rDen col % 65536) + 1143579004613316745106848 * (r1310 col / rDen col % 65536))) + (1305897812846433584631893 * (r345 col / rDen col % 65536) + 1307524528200002965080758 * (r837 col / rDen col % 65536) + 1332183149049732267406430 * (r1320 col / rDen col % 65536))) + (1189745270954937908839400 * (r355 col / rDen col % 65536) + 1162335308369281881960366 * (r847 col / rDen col % 65536) + 1258274581011645170034636 * (r1330 col / rDen col % 65536))) + (1203776616692802175289984 * (r365 col / rDen col % 65536) + 1210356269114891916835584 * (r857 col / rDen col % 65536) + 1202556149990583847340430 * (r1340 col / rDen col % 65536))) + (970829729519802351363642 * (r375 col / rDen col % 65536) + 1059684317856607958442507 * (r867 col / rDen col % 65536) + 1297819126450638033358622 * (r1350 col / rDen col % 65536))) + (1322263930956511777099786 * (r385 col / rDen col % 65536) + 1302141979552966112026990 * (r877 col / rDen col % 65536) + 1235559786405891740659436 * (r1360 col / rDen col % 65536))) + (1124886468045264539821240 * (r395 col / rDen col % 65536) + 1094435152854687630641524 * (r887 col / rDen col % 65536) + 1228743957349502449251718 * (r1370 col / rDen col % 65536))) + (1227097302069465803272307 * (r405 col / rDen col % 65536) + 1241950484145298008393771 * (r897 col / rDen col % 65536) + 1258867887276661464345681 * (r1380 col / rDen col % 65536))) + (1211141057438100265721728 * (r415 col / rDen col % 65536) + 1202779488047217252489248 * (r907 col / rDen col % 65536) + 1191213747057707205150652 * (r1390 col / rDen col % 65536))) + (1301331321968735101519679 * (r425 col / rDen col % 65536) + 1000508049051236557875566 * (r917 col / rDen col % 65536) + 1170180040227496697733746 * (r1400 col / rDen col % 65536))) + (1191033711557172648841126 * (r435 col / rDen col % 65536) + 1229851538547415462906486 * (r927 col / rDen col % 65536) + 971366001724061200207921 * (r1410 col / rDen col % 65536))) + (1277857955603364761164036 * (r445 col / rDen col % 65536) + 1209204301543382313561460 * (r937 col / rDen col % 65536) + 1209505389052444848352336 * (r1420 col / rDen col % 65536))) + (1128864969454515695689277 * (r455 col / rDen col % 65536) + 1212765080960024424099785 * (r947 col / rDen col % 65536) + 1205728396905320132901725 * (r1430 col / rDen col % 65536))) + (1231526378788187804685031 * (r465 col / rDen col % 65536) + 1202164952684943121330423 * (r957 col / rDen col % 65536) + 1193683541166493797957961 * (r1440 col / rDen col % 65536))) + (1219683744463907882663480 * (r475 col / rDen col % 65536) + 1236386607804457647582741 * (r967 col / rDen col % 65536) + 1252077764574010547526936 * (r1450 col / rDen col % 65536))) + (1130501508466878064185722 * (r485 col / rDen col % 65536) + 1032257900801595983234460 * (r977 col / rDen col % 65536) + 1423198646161231449993942 * (r1460 col / rDen col % 65536))) : Nat) - 32768 * 178323332101305869536766810 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r980 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r990 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1000 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1010 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1020 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1030 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1040 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1050 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1060 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1070 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1080 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1090 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1100 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1110 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1120 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1130 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1140 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1150 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1160 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1170 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1180 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1190 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1200 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1210 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1220 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1230 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1240 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1250 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1260 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1270 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1280 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1290 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1300 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1310 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1320 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1330 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1340 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1350 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1360 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1370 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1380 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1390 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1400 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1410 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1420 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1430 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1440 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1450 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1460 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_570 (col : Nat) : specialized570 col = jrNat 570 col := by
  rfl

def alphaSpecial570 (b : Nat) : Nat :=
  sumNat (fun j => (specialized570 (20*b+j) - if 570 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_570 (b : Nat) : alphaPart 570 b = alphaSpecial570 b := by
  unfold alphaPart alphaSpecial570
  simp only [specialized_correct_570]

theorem alpha_part_570_0 : alphaPart 570 0 = 5150007398641560172284255 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_1 : alphaPart 570 1 = 4292495836767389154116261 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_2 : alphaPart 570 2 = 4599628654259896822704857 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_3 : alphaPart 570 3 = 6633285541798482182968307 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_4 : alphaPart 570 4 = 5386529961215789036801671 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_5 : alphaPart 570 5 = 5200683770708638923524477 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_6 : alphaPart 570 6 = 3768851060063687739239926 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_7 : alphaPart 570 7 = 4736278725057845046372384 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_8 : alphaPart 570 8 = 5662320871902619087456528 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_9 : alphaPart 570 9 = 5052747533141576423444580 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_10 : alphaPart 570 10 = 5631266937516267155517310 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_11 : alphaPart 570 11 = 5451441968876941369793809 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_12 : alphaPart 570 12 = 7045104360017262854076836 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_13 : alphaPart 570 13 = 5206752359599377700823382 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_14 : alphaPart 570 14 = 6108406222703625765901634 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_15 : alphaPart 570 15 = 3985587366570336961598244 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_16 : alphaPart 570 16 = 4811989938531110221423872 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_17 : alphaPart 570 17 = 5596926150966942518992224 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_18 : alphaPart 570 18 = 3937922921347783960646153 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_19 : alphaPart 570 19 = 4868121406003372995837576 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_20 : alphaPart 570 20 = 5094741360611890172641792 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_21 : alphaPart 570 21 = 5594716089324633653762981 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_22 : alphaPart 570 22 = 5571003585550892330131825 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_23 : alphaPart 570 23 = 4442840992180410831263154 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_24 : alphaPart 570 24 = 3392952654741970116862236 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_25 : alphaPart 570 25 = 5133158453193780125270760 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_26 : alphaPart 570 26 = 4324497865900940013479251 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_27 : alphaPart 570 27 = 5477225801216251738809701 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_28 : alphaPart 570 28 = 4930993558603441541216266 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_29 : alphaPart 570 29 = 4822530992341274876813480 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_30 : alphaPart 570 30 = 4111441842045892597787532 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_31 : alphaPart 570 31 = 5703246253834373083653706 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_32 : alphaPart 570 32 = 5484830060731922439462016 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_33 : alphaPart 570 33 = 3627871796271145667220806 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_34 : alphaPart 570 34 = 3797943586389383455919701 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_35 : alphaPart 570 35 = 4404110656501396541159893 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_36 : alphaPart 570 36 = 4615961540980837117184137 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_37 : alphaPart 570 37 = 6092421084011454032682151 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_38 : alphaPart 570 38 = 5542876214143349289720191 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_39 : alphaPart 570 39 = 5429683789774878491634463 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_40 : alphaPart 570 40 = 5017384283937738078641008 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_41 : alphaPart 570 41 = 5583105206087908350518501 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_42 : alphaPart 570 42 = 4736585692312649651521126 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_43 : alphaPart 570 43 = 4568812198060707976012511 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_44 : alphaPart 570 44 = 4622875772623950364226156 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_45 : alphaPart 570 45 = 5544816442502013965641107 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_46 : alphaPart 570 46 = 6989404566729118165575091 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_47 : alphaPart 570 47 = 5526382618379813150913224 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_48 : alphaPart 570 48 = 4446974071849000320836955 := by
  rw [alpha_special_eq_570]
  decide +kernel
theorem alpha_part_570_49 : alphaPart 570 49 = 6494494313156849341611124 := by
  rw [alpha_special_eq_570]
  decide +kernel

def alphaValues570 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5150007398641560172284255 else (if b < 2 then 4292495836767389154116261 else 4599628654259896822704857)) else (if b < 4 then 6633285541798482182968307 else (if b < 5 then 5386529961215789036801671 else 5200683770708638923524477))) else (if b < 9 then (if b < 7 then 3768851060063687739239926 else (if b < 8 then 4736278725057845046372384 else 5662320871902619087456528)) else (if b < 10 then 5052747533141576423444580 else (if b < 11 then 5631266937516267155517310 else 5451441968876941369793809)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7045104360017262854076836 else (if b < 14 then 5206752359599377700823382 else 6108406222703625765901634)) else (if b < 16 then 3985587366570336961598244 else (if b < 17 then 4811989938531110221423872 else 5596926150966942518992224))) else (if b < 21 then (if b < 19 then 3937922921347783960646153 else (if b < 20 then 4868121406003372995837576 else 5094741360611890172641792)) else (if b < 23 then (if b < 22 then 5594716089324633653762981 else 5571003585550892330131825) else (if b < 24 then 4442840992180410831263154 else 3392952654741970116862236))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5133158453193780125270760 else (if b < 27 then 4324497865900940013479251 else 5477225801216251738809701)) else (if b < 29 then 4930993558603441541216266 else (if b < 30 then 4822530992341274876813480 else 4111441842045892597787532))) else (if b < 34 then (if b < 32 then 5703246253834373083653706 else (if b < 33 then 5484830060731922439462016 else 3627871796271145667220806)) else (if b < 35 then 3797943586389383455919701 else (if b < 36 then 4404110656501396541159893 else 4615961540980837117184137)))) else (if b < 43 then (if b < 40 then (if b < 38 then 6092421084011454032682151 else (if b < 39 then 5542876214143349289720191 else 5429683789774878491634463)) else (if b < 41 then 5017384283937738078641008 else (if b < 42 then 5583105206087908350518501 else 4736585692312649651521126))) else (if b < 46 then (if b < 44 then 4568812198060707976012511 else (if b < 45 then 4622875772623950364226156 else 5544816442502013965641107)) else (if b < 48 then (if b < 47 then 6989404566729118165575091 else 5526382618379813150913224) else (if b < 49 then 4446974071849000320836955 else 6494494313156849341611124))))))

theorem alpha_row_570 : alphaRow 570 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 570 380000000000000000000000000 alphaValues570
  · intro b
    fin_cases b
    · exact alpha_part_570_0
    · exact alpha_part_570_1
    · exact alpha_part_570_2
    · exact alpha_part_570_3
    · exact alpha_part_570_4
    · exact alpha_part_570_5
    · exact alpha_part_570_6
    · exact alpha_part_570_7
    · exact alpha_part_570_8
    · exact alpha_part_570_9
    · exact alpha_part_570_10
    · exact alpha_part_570_11
    · exact alpha_part_570_12
    · exact alpha_part_570_13
    · exact alpha_part_570_14
    · exact alpha_part_570_15
    · exact alpha_part_570_16
    · exact alpha_part_570_17
    · exact alpha_part_570_18
    · exact alpha_part_570_19
    · exact alpha_part_570_20
    · exact alpha_part_570_21
    · exact alpha_part_570_22
    · exact alpha_part_570_23
    · exact alpha_part_570_24
    · exact alpha_part_570_25
    · exact alpha_part_570_26
    · exact alpha_part_570_27
    · exact alpha_part_570_28
    · exact alpha_part_570_29
    · exact alpha_part_570_30
    · exact alpha_part_570_31
    · exact alpha_part_570_32
    · exact alpha_part_570_33
    · exact alpha_part_570_34
    · exact alpha_part_570_35
    · exact alpha_part_570_36
    · exact alpha_part_570_37
    · exact alpha_part_570_38
    · exact alpha_part_570_39
    · exact alpha_part_570_40
    · exact alpha_part_570_41
    · exact alpha_part_570_42
    · exact alpha_part_570_43
    · exact alpha_part_570_44
    · exact alpha_part_570_45
    · exact alpha_part_570_46
    · exact alpha_part_570_47
    · exact alpha_part_570_48
    · exact alpha_part_570_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
