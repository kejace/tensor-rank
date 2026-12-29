module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized578 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1249778793912223143334936 * (r5 col / rDen col % 65536) + 1284576672798979269047856 * (r497 col / rDen col % 65536) + 1250831897277689706745954 * (r988 col / rDen col % 65536))) + (1121998012060392856583142 * (r15 col / rDen col % 65536) + 1258329621460404353564708 * (r507 col / rDen col % 65536) + 1191050652188922468919974 * (r998 col / rDen col % 65536))) + (1389424065518828744803960 * (r25 col / rDen col % 65536) + 1060453261342284989521464 * (r517 col / rDen col % 65536) + 1044490680012200263693849 * (r1008 col / rDen col % 65536))) + (1135981583195881607326742 * (r35 col / rDen col % 65536) + 1224574430778700107650662 * (r527 col / rDen col % 65536) + 1152122959688133886626937 * (r1018 col / rDen col % 65536))) + (1084458769535216135664740 * (r45 col / rDen col % 65536) + 1255198273216855277952397 * (r537 col / rDen col % 65536) + 1143804257008553833393972 * (r1028 col / rDen col % 65536))) + (1302807656568844481919732 * (r55 col / rDen col % 65536) + 1464359426079769602328816 * (r547 col / rDen col % 65536) + 1311972014779679678672716 * (r1038 col / rDen col % 65536))) + (1217927789288317852128482 * (r65 col / rDen col % 65536) + 1182651592257594499400319 * (r557 col / rDen col % 65536) + 1177748695051554642607038 * (r1048 col / rDen col % 65536))) + (1198627904729098671871072 * (r75 col / rDen col % 65536) + 1372989862346935719904576 * (r567 col / rDen col % 65536) + 1185216648437779716683776 * (r1058 col / rDen col % 65536))) + (1163066654600946596946694 * (r85 col / rDen col % 65536) + 1282210140176348508695272 * (r577 col / rDen col % 65536) + 1168574402224916722233328 * (r1068 col / rDen col % 65536))) + (1074636236410441354757994 * (r95 col / rDen col % 65536) + 1219953347675557715487931 * (r587 col / rDen col % 65536) + 1202396987180955677274766 * (r1078 col / rDen col % 65536))) + (1174865518307792238476826 * (r105 col / rDen col % 65536) + 1144125418959387584530976 * (r597 col / rDen col % 65536) + 1232646718079720719040976 * (r1088 col / rDen col % 65536))) + (1170771113935482213880176 * (r115 col / rDen col % 65536) + 1130771311075632909121756 * (r607 col / rDen col % 65536) + 1300176398172702196145476 * (r1098 col / rDen col % 65536))) + (1059774753602403946480935 * (r125 col / rDen col % 65536) + 1224943969090756974688575 * (r617 col / rDen col % 65536) + 1151224910820888839874497 * (r1108 col / rDen col % 65536))) + (1250787036615736380225926 * (r135 col / rDen col % 65536) + 1125172140514815759393926 * (r627 col / rDen col % 65536) + 1162494168199815187023857 * (r1118 col / rDen col % 65536))) + (1193520008833674548493627 * (r145 col / rDen col % 65536) + 1214828055224844316049505 * (r637 col / rDen col % 65536) + 1143522413733937370079395 * (r1128 col / rDen col % 65536))) + (1025246442189301986074716 * (r155 col / rDen col % 65536) + 788456873835906313061656 * (r647 col / rDen col % 65536) + 1430047567544171524962464 * (r1138 col / rDen col % 65536))) + (1038029697104657776876459 * (r165 col / rDen col % 65536) + 1051906456873185819452600 * (r657 col / rDen col % 65536) + 1430748438287295039707944 * (r1148 col / rDen col % 65536))) + (1163250371510800444117948 * (r175 col / rDen col % 65536) + 1204015352573699842811260 * (r667 col / rDen col % 65536) + 1266509011942124951488528 * (r1158 col / rDen col % 65536))) + (1188758598385429170813747 * (r185 col / rDen col % 65536) + 1227290287129385987358449 * (r677 col / rDen col % 65536) + 1113892426901457529491099 * (r1168 col / rDen col % 65536))) + (1192837862701122054910564 * (r195 col / rDen col % 65536) + 1211469220034274762234328 * (r687 col / rDen col % 65536) + 1199946170537069494430742 * (r1178 col / rDen col % 65536))) + (1101380486142021123496825 * (r205 col / rDen col % 65536) + 1213223425560465510243082 * (r697 col / rDen col % 65536) + 1207074903600380284694650 * (r1188 col / rDen col % 65536))) + (1209328436237140021999267 * (r215 col / rDen col % 65536) + 1206603301539487238612995 * (r707 col / rDen col % 65536) + 1190731350376223331261385 * (r1198 col / rDen col % 65536))) + (1166832260781919743302278 * (r225 col / rDen col % 65536) + 1232302713065989136816964 * (r717 col / rDen col % 65536) + 1181598183797049164477350 * (r1208 col / rDen col % 65536))) + (1213298254968079326913441 * (r235 col / rDen col % 65536) + 1211464802658077024984758 * (r727 col / rDen col % 65536) + 1274517758551059019208006 * (r1218 col / rDen col % 65536))) + (985858152038636566140553 * (r245 col / rDen col % 65536) + 1397354446277086074656596 * (r737 col / rDen col % 65536) + 1031045919806898001580116 * (r1228 col / rDen col % 65536))) + (1213094059289132847106864 * (r255 col / rDen col % 65536) + 1403680567308471501619504 * (r747 col / rDen col % 65536) + 1217009403533453950399585 * (r1238 col / rDen col % 65536))) + (1254943912371650315650039 * (r265 col / rDen col % 65536) + 1208428307510995043365513 * (r757 col / rDen col % 65536) + 1208575450694480633004847 * (r1248 col / rDen col % 65536))) + (1292366771130988160865492 * (r275 col / rDen col % 65536) + 1098696173031558245405244 * (r767 col / rDen col % 65536) + 1142564598634872966856364 * (r1258 col / rDen col % 65536))) + (1184904869225401828649245 * (r285 col / rDen col % 65536) + 1130557452655446053883745 * (r777 col / rDen col % 65536) + 1232887961811177390979525 * (r1268 col / rDen col % 65536))) + (1359616203272808814562953 * (r295 col / rDen col % 65536) + 1126697545905807393360938 * (r787 col / rDen col % 65536) + 1160708007486567850511002 * (r1278 col / rDen col % 65536))) + (1182591461137700355918300 * (r305 col / rDen col % 65536) + 1207637464048725507760303 * (r797 col / rDen col % 65536) + 1214278569627731815534948 * (r1288 col / rDen col % 65536))) + (1330807751927249529707360 * (r315 col / rDen col % 65536) + 1477828183425259919677555 * (r807 col / rDen col % 65536) + 1345549616725185296541472 * (r1298 col / rDen col % 65536))) + (1208470943650572667201203 * (r325 col / rDen col % 65536) + 1209637364521461125630139 * (r817 col / rDen col % 65536) + 1194475893940492323494897 * (r1308 col / rDen col % 65536))) + (1030456001758363817595472 * (r335 col / rDen col % 65536) + 1233928696245825271887624 * (r827 col / rDen col % 65536) + 1143579004613316745106848 * (r1318 col / rDen col % 65536))) + (1193712649050534825205179 * (r345 col / rDen col % 65536) + 1193457446519285158524714 * (r837 col / rDen col % 65536) + 1332183149049732267406430 * (r1328 col / rDen col % 65536))) + (1130547534186611146833264 * (r355 col / rDen col % 65536) + 1018541047342745057847956 * (r847 col / rDen col % 65536) + 1258274581011645170034636 * (r1338 col / rDen col % 65536))) + (1161600361589686290572809 * (r365 col / rDen col % 65536) + 1222072840388373575611534 * (r857 col / rDen col % 65536) + 1202556149990583847340430 * (r1348 col / rDen col % 65536))) + (1208001068027636267735334 * (r375 col / rDen col % 65536) + 1208346174163328530085829 * (r867 col / rDen col % 65536) + 1297819126450638033358622 * (r1358 col / rDen col % 65536))) + (1232261698825376902028266 * (r385 col / rDen col % 65536) + 1228118666778360989078542 * (r877 col / rDen col % 65536) + 1235559786405891740659436 * (r1368 col / rDen col % 65536))) + (1194629758211191132871482 * (r395 col / rDen col % 65536) + 1189449638854598810728543 * (r887 col / rDen col % 65536) + 1228743957349502449251718 * (r1378 col / rDen col % 65536))) + (1229734855446886472601616 * (r405 col / rDen col % 65536) + 1246743946411656247608976 * (r897 col / rDen col % 65536) + 1258867887276661464345681 * (r1388 col / rDen col % 65536))) + (1214847977967937243313332 * (r415 col / rDen col % 65536) + 1192494378959144806205267 * (r907 col / rDen col % 65536) + 1191213747057707205150652 * (r1398 col / rDen col % 65536))) + (1202574963608274321317326 * (r425 col / rDen col % 65536) + 1223249980149370272855676 * (r917 col / rDen col % 65536) + 1170180040227496697733746 * (r1408 col / rDen col % 65536))) + (951503027003290846322221 * (r435 col / rDen col % 65536) + 1509994703604119320883397 * (r927 col / rDen col % 65536) + 971366001724061200207921 * (r1418 col / rDen col % 65536))) + (1062062599164933625671436 * (r445 col / rDen col % 65536) + 1208332500514515810557020 * (r937 col / rDen col % 65536) + 1209505389052444848352336 * (r1428 col / rDen col % 65536))) + (1135319232187188673202743 * (r455 col / rDen col % 65536) + 1212455571363598457897179 * (r947 col / rDen col % 65536) + 1205728396905320132901725 * (r1438 col / rDen col % 65536))) + (1119614157119178943317211 * (r465 col / rDen col % 65536) + 1235643046421442509212075 * (r957 col / rDen col % 65536) + 1193683541166493797957961 * (r1448 col / rDen col % 65536))) + (1167662232704451724863504 * (r475 col / rDen col % 65536) + 1103595968740188899696006 * (r967 col / rDen col % 65536) + 1252077764574010547526936 * (r1458 col / rDen col % 65536))) + (1352912049719616273115134 * (r485 col / rDen col % 65536) + 1533286304751157239264308 * (r977 col / rDen col % 65536) + 1423198646161231449993942 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176934553175584792134958036 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r5 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r15 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r25 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r35 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r45 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r55 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r65 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r75 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r85 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r95 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r105 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r115 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r125 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r135 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r145 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r155 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r165 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r175 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r185 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r195 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r205 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r215 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r225 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r235 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r245 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r255 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r265 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r275 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r285 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r295 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r305 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r315 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r325 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r335 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r345 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r355 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r365 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r375 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r385 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r395 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r405 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r415 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r425 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r435 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r445 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r455 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r465 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r475 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r485 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_578 (col : Nat) : specialized578 col = jrNat 578 col := by
  rfl

def alphaSpecial578 (b : Nat) : Nat :=
  sumNat (fun j => (specialized578 (20*b+j) - if 578 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_578 (b : Nat) : alphaPart 578 b = alphaSpecial578 b := by
  unfold alphaPart alphaSpecial578
  simp only [specialized_correct_578]

theorem alpha_part_578_0 : alphaPart 578 0 = 5426828946949275666639344 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_1 : alphaPart 578 1 = 5454806216406060832650981 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_2 : alphaPart 578 2 = 6352013915719639836275778 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_3 : alphaPart 578 3 = 8243496760342396700650634 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_4 : alphaPart 578 4 = 6197294377016124039472697 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_5 : alphaPart 578 5 = 5417661502033758885372572 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_6 : alphaPart 578 6 = 5598063455479620162798681 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_7 : alphaPart 578 7 = 4608481230221699108737716 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_8 : alphaPart 578 8 = 5624521794351859536726451 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_9 : alphaPart 578 9 = 6535610683496187451292054 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_10 : alphaPart 578 10 = 5934767761408723598102845 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_11 : alphaPart 578 11 = 5901454742067427598830505 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_12 : alphaPart 578 12 = 5099378811919236203564458 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_13 : alphaPart 578 13 = 7273581419712187005890522 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_14 : alphaPart 578 14 = 3889161079327436135665920 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_15 : alphaPart 578 15 = 6237297401633635927323519 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_16 : alphaPart 578 16 = 6311500015404588649466983 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_17 : alphaPart 578 17 = 4885065992699823453061031 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_18 : alphaPart 578 18 = 8313864425799253459117539 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_19 : alphaPart 578 19 = 8020600899595370729841493 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_20 : alphaPart 578 20 = 5948938813719029745873082 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_21 : alphaPart 578 21 = 6573298910639571103825793 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_22 : alphaPart 578 22 = 5662206117226384470118024 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_23 : alphaPart 578 23 = 5887623888042904192325701 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_24 : alphaPart 578 24 = 5258577488057503943625791 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_25 : alphaPart 578 25 = 7113615696973908091027128 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_26 : alphaPart 578 26 = 6464813739066345138415756 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_27 : alphaPart 578 27 = 4120746574688309466693564 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_28 : alphaPart 578 28 = 4658381854957129495827604 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_29 : alphaPart 578 29 = 4287677824156984534425579 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_30 : alphaPart 578 30 = 7928571112378901673492759 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_31 : alphaPart 578 31 = 6423012458907961520235114 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_32 : alphaPart 578 32 = 5760573884160240252087038 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_33 : alphaPart 578 33 = 5736647116759865668048580 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_34 : alphaPart 578 34 = 5483572099553142163822445 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_35 : alphaPart 578 35 = 5132358850763396242347917 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_36 : alphaPart 578 36 = 4062659720485469223489668 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_37 : alphaPart 578 37 = 5707517760253313847883025 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_38 : alphaPart 578 38 = 5128104547158206399273906 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_39 : alphaPart 578 39 = 5075340404079604866189261 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_40 : alphaPart 578 40 = 4123616878688683792208432 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_41 : alphaPart 578 41 = 8168090825896010750374716 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_42 : alphaPart 578 42 = 4811735201082641505731858 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_43 : alphaPart 578 43 = 6435481356530512905070002 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_44 : alphaPart 578 44 = 7554178448529476283881496 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_45 : alphaPart 578 45 = 5548836515817445310354939 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_46 : alphaPart 578 46 = 5018141534925595627026934 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_47 : alphaPart 578 47 = 7411222987003378544957489 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_48 : alphaPart 578 48 = 4978704665565466000209576 := by
  rw [alpha_special_eq_578]
  decide +kernel
theorem alpha_part_578_49 : alphaPart 578 49 = 6136661052613899903926388 := by
  rw [alpha_special_eq_578]
  decide +kernel

def alphaValues578 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5426828946949275666639344 else (if b < 2 then 5454806216406060832650981 else 6352013915719639836275778)) else (if b < 4 then 8243496760342396700650634 else (if b < 5 then 6197294377016124039472697 else 5417661502033758885372572))) else (if b < 9 then (if b < 7 then 5598063455479620162798681 else (if b < 8 then 4608481230221699108737716 else 5624521794351859536726451)) else (if b < 10 then 6535610683496187451292054 else (if b < 11 then 5934767761408723598102845 else 5901454742067427598830505)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5099378811919236203564458 else (if b < 14 then 7273581419712187005890522 else 3889161079327436135665920)) else (if b < 16 then 6237297401633635927323519 else (if b < 17 then 6311500015404588649466983 else 4885065992699823453061031))) else (if b < 21 then (if b < 19 then 8313864425799253459117539 else (if b < 20 then 8020600899595370729841493 else 5948938813719029745873082)) else (if b < 23 then (if b < 22 then 6573298910639571103825793 else 5662206117226384470118024) else (if b < 24 then 5887623888042904192325701 else 5258577488057503943625791))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7113615696973908091027128 else (if b < 27 then 6464813739066345138415756 else 4120746574688309466693564)) else (if b < 29 then 4658381854957129495827604 else (if b < 30 then 4287677824156984534425579 else 7928571112378901673492759))) else (if b < 34 then (if b < 32 then 6423012458907961520235114 else (if b < 33 then 5760573884160240252087038 else 5736647116759865668048580)) else (if b < 35 then 5483572099553142163822445 else (if b < 36 then 5132358850763396242347917 else 4062659720485469223489668)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5707517760253313847883025 else (if b < 39 then 5128104547158206399273906 else 5075340404079604866189261)) else (if b < 41 then 4123616878688683792208432 else (if b < 42 then 8168090825896010750374716 else 4811735201082641505731858))) else (if b < 46 then (if b < 44 then 6435481356530512905070002 else (if b < 45 then 7554178448529476283881496 else 5548836515817445310354939)) else (if b < 48 then (if b < 47 then 5018141534925595627026934 else 7411222987003378544957489) else (if b < 49 then 4978704665565466000209576 else 6136661052613899903926388))))))

theorem alpha_row_578 : alphaRow 578 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 578 380000000000000000000000000 alphaValues578
  · intro b
    fin_cases b
    · exact alpha_part_578_0
    · exact alpha_part_578_1
    · exact alpha_part_578_2
    · exact alpha_part_578_3
    · exact alpha_part_578_4
    · exact alpha_part_578_5
    · exact alpha_part_578_6
    · exact alpha_part_578_7
    · exact alpha_part_578_8
    · exact alpha_part_578_9
    · exact alpha_part_578_10
    · exact alpha_part_578_11
    · exact alpha_part_578_12
    · exact alpha_part_578_13
    · exact alpha_part_578_14
    · exact alpha_part_578_15
    · exact alpha_part_578_16
    · exact alpha_part_578_17
    · exact alpha_part_578_18
    · exact alpha_part_578_19
    · exact alpha_part_578_20
    · exact alpha_part_578_21
    · exact alpha_part_578_22
    · exact alpha_part_578_23
    · exact alpha_part_578_24
    · exact alpha_part_578_25
    · exact alpha_part_578_26
    · exact alpha_part_578_27
    · exact alpha_part_578_28
    · exact alpha_part_578_29
    · exact alpha_part_578_30
    · exact alpha_part_578_31
    · exact alpha_part_578_32
    · exact alpha_part_578_33
    · exact alpha_part_578_34
    · exact alpha_part_578_35
    · exact alpha_part_578_36
    · exact alpha_part_578_37
    · exact alpha_part_578_38
    · exact alpha_part_578_39
    · exact alpha_part_578_40
    · exact alpha_part_578_41
    · exact alpha_part_578_42
    · exact alpha_part_578_43
    · exact alpha_part_578_44
    · exact alpha_part_578_45
    · exact alpha_part_578_46
    · exact alpha_part_578_47
    · exact alpha_part_578_48
    · exact alpha_part_578_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
