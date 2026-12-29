module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized574 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1253818396481422336625974 * (r5 col / rDen col % 65536) + 1292057141140389844277740 * (r497 col / rDen col % 65536) + 1250831897277689706745954 * (r984 col / rDen col % 65536))) + (1099663350844111960001388 * (r15 col / rDen col % 65536) + 1271023110552870114273800 * (r507 col / rDen col % 65536) + 1191050652188922468919974 * (r994 col / rDen col % 65536))) + (1142225546249746773357907 * (r25 col / rDen col % 65536) + 1263791506393684886299243 * (r517 col / rDen col % 65536) + 1044490680012200263693849 * (r1004 col / rDen col % 65536))) + (1280980567564770733885348 * (r35 col / rDen col % 65536) + 1193468028998740207737988 * (r527 col / rDen col % 65536) + 1152122959688133886626937 * (r1014 col / rDen col % 65536))) + (1283776675867724845166204 * (r45 col / rDen col % 65536) + 1181098914655859396584843 * (r537 col / rDen col % 65536) + 1143804257008553833393972 * (r1024 col / rDen col % 65536))) + (1178891439944861227379539 * (r55 col / rDen col % 65536) + 1127208309967544496907396 * (r547 col / rDen col % 65536) + 1311972014779679678672716 * (r1034 col / rDen col % 65536))) + (1167480972374310544570430 * (r65 col / rDen col % 65536) + 1329891716928466563337713 * (r557 col / rDen col % 65536) + 1177748695051554642607038 * (r1044 col / rDen col % 65536))) + (1193693462258751187264768 * (r75 col / rDen col % 65536) + 1451604279859038978622976 * (r567 col / rDen col % 65536) + 1185216648437779716683776 * (r1054 col / rDen col % 65536))) + (1146002847242369558766510 * (r85 col / rDen col % 65536) + 1309478615912796869143624 * (r577 col / rDen col % 65536) + 1168574402224916722233328 * (r1064 col / rDen col % 65536))) + (1159158487671370769157704 * (r95 col / rDen col % 65536) + 1213012589685896420512156 * (r587 col / rDen col % 65536) + 1202396987180955677274766 * (r1074 col / rDen col % 65536))) + (1273954892273580621519076 * (r105 col / rDen col % 65536) + 1332644923699389889542976 * (r597 col / rDen col % 65536) + 1232646718079720719040976 * (r1084 col / rDen col % 65536))) + (1205603408872322036647976 * (r115 col / rDen col % 65536) + 1202120331953074200545482 * (r607 col / rDen col % 65536) + 1300176398172702196145476 * (r1094 col / rDen col % 65536))) + (1384285160003704976862532 * (r125 col / rDen col % 65536) + 1190093020081321408440292 * (r617 col / rDen col % 65536) + 1151224910820888839874497 * (r1104 col / rDen col % 65536))) + (1233000810641876915936270 * (r135 col / rDen col % 65536) + 1160757868052837198408462 * (r627 col / rDen col % 65536) + 1162494168199815187023857 * (r1114 col / rDen col % 65536))) + (1167455791654273350829201 * (r145 col / rDen col % 65536) + 1224813712778085433267651 * (r637 col / rDen col % 65536) + 1143522413733937370079395 * (r1124 col / rDen col % 65536))) + (1329662977605954859954680 * (r155 col / rDen col % 65536) + 1485310824009421728399024 * (r647 col / rDen col % 65536) + 1430047567544171524962464 * (r1134 col / rDen col % 65536))) + (1285698727848305107557256 * (r165 col / rDen col % 65536) + 1279464770116304440196416 * (r657 col / rDen col % 65536) + 1430748438287295039707944 * (r1144 col / rDen col % 65536))) + (1366695298307748352614520 * (r175 col / rDen col % 65536) + 1225887269525882993021944 * (r667 col / rDen col % 65536) + 1266509011942124951488528 * (r1154 col / rDen col % 65536))) + (1146500506590201390608891 * (r185 col / rDen col % 65536) + 1265770915927439606051721 * (r677 col / rDen col % 65536) + 1113892426901457529491099 * (r1164 col / rDen col % 65536))) + (1275410348486893738588195 * (r195 col / rDen col % 65536) + 1198415051868123919410802 * (r687 col / rDen col % 65536) + 1199946170537069494430742 * (r1174 col / rDen col % 65536))) + (1278382817816485249124137 * (r205 col / rDen col % 65536) + 1206150256986165445029610 * (r697 col / rDen col % 65536) + 1207074903600380284694650 * (r1184 col / rDen col % 65536))) + (1204424439274472651375491 * (r215 col / rDen col % 65536) + 1234892301420333597815011 * (r707 col / rDen col % 65536) + 1190731350376223331261385 * (r1194 col / rDen col % 65536))) + (1107143243158790411026732 * (r225 col / rDen col % 65536) + 1265451343019985058420040 * (r717 col / rDen col % 65536) + 1181598183797049164477350 * (r1204 col / rDen col % 65536))) + (1173725647961004161793111 * (r235 col / rDen col % 65536) + 1188485805816715290118554 * (r727 col / rDen col % 65536) + 1274517758551059019208006 * (r1214 col / rDen col % 65536))) + (1264115032061007450470458 * (r245 col / rDen col % 65536) + 1162306658618063322717896 * (r737 col / rDen col % 65536) + 1031045919806898001580116 * (r1224 col / rDen col % 65536))) + (1213309319089791460362871 * (r255 col / rDen col % 65536) + 1413738258669726280912471 * (r747 col / rDen col % 65536) + 1217009403533453950399585 * (r1234 col / rDen col % 65536))) + (1276144726130933831321665 * (r265 col / rDen col % 65536) + 1208199100674722427860287 * (r757 col / rDen col % 65536) + 1208575450694480633004847 * (r1244 col / rDen col % 65536))) + (1351439772764386790091796 * (r275 col / rDen col % 65536) + 1020657800094570896061436 * (r767 col / rDen col % 65536) + 1142564598634872966856364 * (r1254 col / rDen col % 65536))) + (1264055394303296371831495 * (r285 col / rDen col % 65536) + 1388786094478805113190995 * (r777 col / rDen col % 65536) + 1232887961811177390979525 * (r1264 col / rDen col % 65536))) + (1131567345965301839839462 * (r295 col / rDen col % 65536) + 1251138558015791779049692 * (r787 col / rDen col % 65536) + 1160708007486567850511002 * (r1274 col / rDen col % 65536))) + (1316456842395610632396216 * (r305 col / rDen col % 65536) + 1214186558805544455034846 * (r797 col / rDen col % 65536) + 1214278569627731815534948 * (r1284 col / rDen col % 65536))) + (1167840574705464864939232 * (r315 col / rDen col % 65536) + 1118281379834369792235487 * (r807 col / rDen col % 65536) + 1345549616725185296541472 * (r1294 col / rDen col % 65536))) + (1253860115556793648604604 * (r325 col / rDen col % 65536) + 1138636835482341903702108 * (r817 col / rDen col % 65536) + 1194475893940492323494897 * (r1304 col / rDen col % 65536))) + (1340819143683994499568088 * (r335 col / rDen col % 65536) + 1190448115374237142516732 * (r827 col / rDen col % 65536) + 1143579004613316745106848 * (r1314 col / rDen col % 65536))) + (1222826820241634085620293 * (r345 col / rDen col % 65536) + 1223060010984613574867158 * (r837 col / rDen col % 65536) + 1332183149049732267406430 * (r1324 col / rDen col % 65536))) + (1146987849628362800824108 * (r355 col / rDen col % 65536) + 1058475395158127950878721 * (r847 col / rDen col % 65536) + 1258274581011645170034636 * (r1334 col / rDen col % 65536))) + (1160494749990987159885601 * (r365 col / rDen col % 65536) + 1222379979489872166373726 * (r857 col / rDen col % 65536) + 1202556149990583847340430 * (r1344 col / rDen col % 65536))) + (1300118484126558602757888 * (r375 col / rDen col % 65536) + 1266086481915532102973568 * (r867 col / rDen col % 65536) + 1297819126450638033358622 * (r1354 col / rDen col % 65536))) + (1266527178116544999142506 * (r385 col / rDen col % 65536) + 1256300682167115410514318 * (r877 col / rDen col % 65536) + 1235559786405891740659436 * (r1364 col / rDen col % 65536))) + (1179967241075638164612808 * (r395 col / rDen col % 65536) + 1169474218627290895396300 * (r887 col / rDen col % 65536) + 1228743957349502449251718 * (r1374 col / rDen col % 65536))) + (1139075656999000494992841 * (r405 col / rDen col % 65536) + 1081980855518988371071601 * (r897 col / rDen col % 65536) + 1258867887276661464345681 * (r1384 col / rDen col % 65536))) + (1208493374417833510131652 * (r415 col / rDen col % 65536) + 1210125668920233783814287 * (r907 col / rDen col % 65536) + 1191213747057707205150652 * (r1394 col / rDen col % 65536))) + (1195013982930903331759286 * (r425 col / rDen col % 65536) + 1240303539687543500790476 * (r917 col / rDen col % 65536) + 1170180040227496697733746 * (r1404 col / rDen col % 65536))) + (1371393757510129809661396 * (r435 col / rDen col % 65536) + 1018911406943240399241012 * (r927 col / rDen col % 65536) + 971366001724061200207921 * (r1414 col / rDen col % 65536))) + (1279280784961423139258596 * (r445 col / rDen col % 65536) + 1209210049693475666784724 * (r937 col / rDen col % 65536) + 1209505389052444848352336 * (r1424 col / rDen col % 65536))) + (1124366692519735744351878 * (r455 col / rDen col % 65536) + 1212980792643350860758894 * (r947 col / rDen col % 65536) + 1205728396905320132901725 * (r1434 col / rDen col % 65536))) + (1190545992982370373346561 * (r465 col / rDen col % 65536) + 1214424071277215595287665 * (r957 col / rDen col % 65536) + 1193683541166493797957961 * (r1444 col / rDen col % 65536))) + (1159802529122965379980152 * (r475 col / rDen col % 65536) + 1083533209582645251451661 * (r967 col / rDen col % 65536) + 1252077764574010547526936 * (r1454 col / rDen col % 65536))) + (1128904790530403962543220 * (r485 col / rDen col % 65536) + 1028660944313997817885752 * (r977 col / rDen col % 65536) + 1423198646161231449993942 * (r1464 col / rDen col % 65536))) : Nat) - 32768 * 179121195450799790231616245 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r984 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r994 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1004 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1014 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1024 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1034 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1044 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1054 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1064 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1074 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1084 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1094 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1104 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1114 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1124 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1134 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1144 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1154 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1164 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1174 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1184 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1194 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1204 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1214 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1224 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1234 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1244 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1254 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1264 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1274 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1284 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1294 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1304 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1314 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1324 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1334 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1344 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1354 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1364 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1374 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1384 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1394 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1404 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1414 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1424 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1434 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1444 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1454 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1464 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_574 (col : Nat) : specialized574 col = jrNat 574 col := by
  rfl

def alphaSpecial574 (b : Nat) : Nat :=
  sumNat (fun j => (specialized574 (20*b+j) - if 574 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_574 (b : Nat) : alphaPart 574 b = alphaSpecial574 b := by
  unfold alphaPart alphaSpecial574
  simp only [specialized_correct_574]

theorem alpha_part_574_0 : alphaPart 574 0 = 4093273511126022057691468 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_1 : alphaPart 574 1 = 4482257551184571931273945 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_2 : alphaPart 574 2 = 5910761226024664022545595 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_3 : alphaPart 574 3 = 3965613039716152601763272 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_4 : alphaPart 574 4 = 5719000952303102699280754 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_5 : alphaPart 574 5 = 4367287484364899148572981 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_6 : alphaPart 574 6 = 5020183694383669819302961 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_7 : alphaPart 574 7 = 6004234801329298956520130 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_8 : alphaPart 574 8 = 3491930297721550681651011 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_9 : alphaPart 574 9 = 4524928701618174345759575 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_10 : alphaPart 574 10 = 4780519218704674186564275 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_11 : alphaPart 574 11 = 4716231293990932512418599 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_12 : alphaPart 574 12 = 6177952600869554887413376 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_13 : alphaPart 574 13 = 6249140040426532960500763 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_14 : alphaPart 574 14 = 4186949485092498743746718 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_15 : alphaPart 574 15 = 3982820717618054527262573 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_16 : alphaPart 574 16 = 5447793964348663083279123 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_17 : alphaPart 574 17 = 5376695826036074125911093 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_18 : alphaPart 574 18 = 4183256285225106700837354 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_19 : alphaPart 574 19 = 5409820955370052142985709 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_20 : alphaPart 574 20 = 7025650704442268736218343 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_21 : alphaPart 574 21 = 5045708122100669255285698 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_22 : alphaPart 574 22 = 5381961096009423486489987 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_23 : alphaPart 574 23 = 3676731690368617137157978 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_24 : alphaPart 574 24 = 5327028927088036499931164 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_25 : alphaPart 574 25 = 5712849710507640174488432 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_26 : alphaPart 574 26 = 6014031079126535634956589 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_27 : alphaPart 574 27 = 3429436749735412144269490 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_28 : alphaPart 574 28 = 5635254289479890707676190 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_29 : alphaPart 574 29 = 6132396897770448241776440 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_30 : alphaPart 574 30 = 4134700921256970822688670 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_31 : alphaPart 574 31 = 2842008720563620323420211 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_32 : alphaPart 574 32 = 4055231243240847511941244 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_33 : alphaPart 574 33 = 4717839299643481967686399 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_34 : alphaPart 574 34 = 6079954428915590437673722 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_35 : alphaPart 574 35 = 5048392397309435306793406 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_36 : alphaPart 574 36 = 3951825734047946250104558 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_37 : alphaPart 574 37 = 4000429552799126063138771 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_38 : alphaPart 574 38 = 5211741991765423158937545 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_39 : alphaPart 574 39 = 3640147384212253415667622 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_40 : alphaPart 574 40 = 6844055465737705113229867 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_41 : alphaPart 574 41 = 4747157625342691900655535 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_42 : alphaPart 574 42 = 5328299830760584795744066 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_43 : alphaPart 574 43 = 3921603618479171156247179 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_44 : alphaPart 574 44 = 3915580223387923887021236 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_45 : alphaPart 574 45 = 5455001804843745117072251 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_46 : alphaPart 574 46 = 4766153928494700454223651 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_47 : alphaPart 574 47 = 5071568857385756996718510 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_48 : alphaPart 574 48 = 5687635047992256685654866 := by
  rw [alpha_special_eq_574]
  decide +kernel
theorem alpha_part_574_49 : alphaPart 574 49 = 4983559492208727838936781 := by
  rw [alpha_special_eq_574]
  decide +kernel

def alphaValues574 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4093273511126022057691468 else (if b < 2 then 4482257551184571931273945 else 5910761226024664022545595)) else (if b < 4 then 3965613039716152601763272 else (if b < 5 then 5719000952303102699280754 else 4367287484364899148572981))) else (if b < 9 then (if b < 7 then 5020183694383669819302961 else (if b < 8 then 6004234801329298956520130 else 3491930297721550681651011)) else (if b < 10 then 4524928701618174345759575 else (if b < 11 then 4780519218704674186564275 else 4716231293990932512418599)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6177952600869554887413376 else (if b < 14 then 6249140040426532960500763 else 4186949485092498743746718)) else (if b < 16 then 3982820717618054527262573 else (if b < 17 then 5447793964348663083279123 else 5376695826036074125911093))) else (if b < 21 then (if b < 19 then 4183256285225106700837354 else (if b < 20 then 5409820955370052142985709 else 7025650704442268736218343)) else (if b < 23 then (if b < 22 then 5045708122100669255285698 else 5381961096009423486489987) else (if b < 24 then 3676731690368617137157978 else 5327028927088036499931164))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5712849710507640174488432 else (if b < 27 then 6014031079126535634956589 else 3429436749735412144269490)) else (if b < 29 then 5635254289479890707676190 else (if b < 30 then 6132396897770448241776440 else 4134700921256970822688670))) else (if b < 34 then (if b < 32 then 2842008720563620323420211 else (if b < 33 then 4055231243240847511941244 else 4717839299643481967686399)) else (if b < 35 then 6079954428915590437673722 else (if b < 36 then 5048392397309435306793406 else 3951825734047946250104558)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4000429552799126063138771 else (if b < 39 then 5211741991765423158937545 else 3640147384212253415667622)) else (if b < 41 then 6844055465737705113229867 else (if b < 42 then 4747157625342691900655535 else 5328299830760584795744066))) else (if b < 46 then (if b < 44 then 3921603618479171156247179 else (if b < 45 then 3915580223387923887021236 else 5455001804843745117072251)) else (if b < 48 then (if b < 47 then 4766153928494700454223651 else 5071568857385756996718510) else (if b < 49 then 5687635047992256685654866 else 4983559492208727838936781))))))

theorem alpha_row_574 : alphaRow 574 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 574 380000000000000000000000000 alphaValues574
  · intro b
    fin_cases b
    · exact alpha_part_574_0
    · exact alpha_part_574_1
    · exact alpha_part_574_2
    · exact alpha_part_574_3
    · exact alpha_part_574_4
    · exact alpha_part_574_5
    · exact alpha_part_574_6
    · exact alpha_part_574_7
    · exact alpha_part_574_8
    · exact alpha_part_574_9
    · exact alpha_part_574_10
    · exact alpha_part_574_11
    · exact alpha_part_574_12
    · exact alpha_part_574_13
    · exact alpha_part_574_14
    · exact alpha_part_574_15
    · exact alpha_part_574_16
    · exact alpha_part_574_17
    · exact alpha_part_574_18
    · exact alpha_part_574_19
    · exact alpha_part_574_20
    · exact alpha_part_574_21
    · exact alpha_part_574_22
    · exact alpha_part_574_23
    · exact alpha_part_574_24
    · exact alpha_part_574_25
    · exact alpha_part_574_26
    · exact alpha_part_574_27
    · exact alpha_part_574_28
    · exact alpha_part_574_29
    · exact alpha_part_574_30
    · exact alpha_part_574_31
    · exact alpha_part_574_32
    · exact alpha_part_574_33
    · exact alpha_part_574_34
    · exact alpha_part_574_35
    · exact alpha_part_574_36
    · exact alpha_part_574_37
    · exact alpha_part_574_38
    · exact alpha_part_574_39
    · exact alpha_part_574_40
    · exact alpha_part_574_41
    · exact alpha_part_574_42
    · exact alpha_part_574_43
    · exact alpha_part_574_44
    · exact alpha_part_574_45
    · exact alpha_part_574_46
    · exact alpha_part_574_47
    · exact alpha_part_574_48
    · exact alpha_part_574_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
