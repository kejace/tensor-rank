module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized428 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1223133741075022824788056 * (r4 col / rDen col % 65536) + 1156159787610831998176376 * (r492 col / rDen col % 65536) + 1198760419281907261189261 * (r988 col / rDen col % 65536))) + (1470400781997810578952936 * (r14 col / rDen col % 65536) + 1412220770233586389314550 * (r502 col / rDen col % 65536) + 1430178082903675854604636 * (r998 col / rDen col % 65536))) + (1034613944298694070148256 * (r24 col / rDen col % 65536) + 1299765990039162936334144 * (r512 col / rDen col % 65536) + 1111767416225206027541536 * (r1008 col / rDen col % 65536))) + (1221008514558566088087446 * (r34 col / rDen col % 65536) + 1242507906891452961915426 * (r522 col / rDen col % 65536) + 1229117614099025401788051 * (r1018 col / rDen col % 65536))) + (1169906696313009079613476 * (r44 col / rDen col % 65536) + 1241113072356722360863889 * (r532 col / rDen col % 65536) + 1194725134250906766550276 * (r1028 col / rDen col % 65536))) + (1002754738872034401947972 * (r54 col / rDen col % 65536) + 1315009290822939543795508 * (r542 col / rDen col % 65536) + 1114943141527446855941533 * (r1038 col / rDen col % 65536))) + (1232981347440079102590237 * (r64 col / rDen col % 65536) + 1229526868312409807749900 * (r552 col / rDen col % 65536) + 1274249820841200814018972 * (r1048 col / rDen col % 65536))) + (1178417536751211388364731 * (r74 col / rDen col % 65536) + 1211644495441396155257077 * (r562 col / rDen col % 65536) + 1207761884272601893394671 * (r1058 col / rDen col % 65536))) + (1187572356902301084118192 * (r84 col / rDen col % 65536) + 1176615188773443470460523 * (r572 col / rDen col % 65536) + 1217209728892520021622544 * (r1068 col / rDen col % 65536))) + (1246761506203882095486235 * (r94 col / rDen col % 65536) + 1439574463140059678738794 * (r582 col / rDen col % 65536) + 1247399838072707607209038 * (r1078 col / rDen col % 65536))) + (1317487970831195714049076 * (r104 col / rDen col % 65536) + 1079005008777190172338896 * (r592 col / rDen col % 65536) + 1057338762819082442263696 * (r1088 col / rDen col % 65536))) + (1225210240756662751809856 * (r114 col / rDen col % 65536) + 1235333912056931256434736 * (r602 col / rDen col % 65536) + 1222085424184801445583808 * (r1098 col / rDen col % 65536))) + (1117853592636690471723635 * (r124 col / rDen col % 65536) + 1129684178695735078101797 * (r612 col / rDen col % 65536) + 1383220192599421137518135 * (r1108 col / rDen col % 65536))) + (1223494730217878108056176 * (r134 col / rDen col % 65536) + 1332506415851615593513426 * (r622 col / rDen col % 65536) + 1232769635033069344891576 * (r1118 col / rDen col % 65536))) + (1190276416826281395684104 * (r144 col / rDen col % 65536) + 1198276746042583374989926 * (r632 col / rDen col % 65536) + 1351774429924708498976176 * (r1128 col / rDen col % 65536))) + (1414022776723576183008541 * (r154 col / rDen col % 65536) + 1312745650746504488230966 * (r642 col / rDen col % 65536) + 1269890270899055547893470 * (r1138 col / rDen col % 65536))) + (1118880480891269034359229 * (r164 col / rDen col % 65536) + 1228370433857533584041540 * (r652 col / rDen col % 65536) + 1194452072637431512258644 * (r1148 col / rDen col % 65536))) + (1191496317411959907355305 * (r174 col / rDen col % 65536) + 1229627662062276970839706 * (r662 col / rDen col % 65536) + 1116288900432732199951306 * (r1158 col / rDen col % 65536))) + (1245809226824912098414335 * (r184 col / rDen col % 65536) + 1205047625762148590664796 * (r672 col / rDen col % 65536) + 1172221905647706063337156 * (r1168 col / rDen col % 65536))) + (1234748967683187705186352 * (r194 col / rDen col % 65536) + 1173438753665515064115376 * (r682 col / rDen col % 65536) + 1007820753655803335103376 * (r1178 col / rDen col % 65536))) + (1169597331800445414141525 * (r204 col / rDen col % 65536) + 1172666183009938247327184 * (r692 col / rDen col % 65536) + 1214636649793841606382608 * (r1188 col / rDen col % 65536))) + (1211409230543174548497586 * (r214 col / rDen col % 65536) + 1204923442073696937634714 * (r702 col / rDen col % 65536) + 1015526372600458283678356 * (r1198 col / rDen col % 65536))) + (1130650723201289012006834 * (r224 col / rDen col % 65536) + 1222833962385045599299460 * (r712 col / rDen col % 65536) + 1178692045058973444079154 * (r1208 col / rDen col % 65536))) + (1216602091385267557707514 * (r234 col / rDen col % 65536) + 1205692011941471709670009 * (r722 col / rDen col % 65536) + 1062259024950795138898010 * (r1218 col / rDen col % 65536))) + (953128017389940513079375 * (r244 col / rDen col % 65536) + 1146732381056889566764633 * (r732 col / rDen col % 65536) + 1276252119101422768578239 * (r1228 col / rDen col % 65536))) + (1300144423111685450114000 * (r254 col / rDen col % 65536) + 1230886666809143607036400 * (r742 col / rDen col % 65536) + 1228873652621806296521707 * (r1238 col / rDen col % 65536))) + (1212539081726308609922812 * (r264 col / rDen col % 65536) + 1169183102292726122957296 * (r752 col / rDen col % 65536) + 1206728211077835919583296 * (r1248 col / rDen col % 65536))) + (979801320571691428528834 * (r274 col / rDen col % 65536) + 1080006418330338115589802 * (r762 col / rDen col % 65536) + 1422046951227109869007909 * (r1258 col / rDen col % 65536))) + (1364064243474900196414714 * (r284 col / rDen col % 65536) + 1065396942906196472510896 * (r772 col / rDen col % 65536) + 925490923730111285000416 * (r1268 col / rDen col % 65536))) + (1196120291498175914541011 * (r294 col / rDen col % 65536) + 1200503088471764275234158 * (r782 col / rDen col % 65536) + 1209345531455001747797706 * (r1278 col / rDen col % 65536))) + (1231355649717711342218067 * (r304 col / rDen col % 65536) + 1170769808158651561086042 * (r792 col / rDen col % 65536) + 1073902918645647741662510 * (r1288 col / rDen col % 65536))) + (1029722884020173534580953 * (r314 col / rDen col % 65536) + 1362822914490840747093660 * (r802 col / rDen col % 65536) + 1093960211235219587170524 * (r1298 col / rDen col % 65536))) + (1207431144625395393761817 * (r324 col / rDen col % 65536) + 1209897353034357137859006 * (r812 col / rDen col % 65536) + 1144095998728655990901806 * (r1308 col / rDen col % 65536))) + (1168770992792288021118480 * (r334 col / rDen col % 65536) + 1272366623557335801262336 * (r822 col / rDen col % 65536) + 1171620041600680873255936 * (r1318 col / rDen col % 65536))) + (1208843647524836482009713 * (r344 col / rDen col % 65536) + 1210747914771664614526432 * (r832 col / rDen col % 65536) + 1208847396557790005318368 * (r1328 col / rDen col % 65536))) + (1353762548910880130614504 * (r354 col / rDen col % 65536) + 1087110309968374403108964 * (r842 col / rDen col % 65536) + 1150577334547621107743722 * (r1338 col / rDen col % 65536))) + (1300405088498782151620432 * (r364 col / rDen col % 65536) + 1096596995620592935489789 * (r852 col / rDen col % 65536) + 1103727541950996511274384 * (r1348 col / rDen col % 65536))) + (1209886136892101509197520 * (r374 col / rDen col % 65536) + 1209194580373696160235475 * (r862 col / rDen col % 65536) + 1251727630752530852287600 * (r1358 col / rDen col % 65536))) + (1211016375413203110892753 * (r384 col / rDen col % 65536) + 1291832940394139497217035 * (r872 col / rDen col % 65536) + 1219232667763360186832323 * (r1368 col / rDen col % 65536))) + (1223390571984181342074130 * (r394 col / rDen col % 65536) + 1120307083374721938297232 * (r882 col / rDen col % 65536) + 1117687096968298474216480 * (r1378 col / rDen col % 65536))) + (1224664226047767796433296 * (r404 col / rDen col % 65536) + 1176555204221549526721696 * (r892 col / rDen col % 65536) + 1176594289434267030119242 * (r1388 col / rDen col % 65536))) + (1194197086044311616338202 * (r414 col / rDen col % 65536) + 1222589847607253822135189 * (r902 col / rDen col % 65536) + 1172294052171356621754354 * (r1398 col / rDen col % 65536))) + (1193344457104584487221376 * (r424 col / rDen col % 65536) + 1219731560188309379178076 * (r912 col / rDen col % 65536) + 1137215290957057437889408 * (r1408 col / rDen col % 65536))) + (1485916534258351138579101 * (r434 col / rDen col % 65536) + 1108364911396856651684661 * (r922 col / rDen col % 65536) + 1123546141846257806294801 * (r1418 col / rDen col % 65536))) + (1180803817521384603724720 * (r444 col / rDen col % 65536) + 1261874020675950221883717 * (r932 col / rDen col % 65536) + 1199022026835196436574832 * (r1428 col / rDen col % 65536))) + (1214357589495888155256064 * (r454 col / rDen col % 65536) + 1345953054279099606894667 * (r942 col / rDen col % 65536) + 1218085650715948140775168 * (r1438 col / rDen col % 65536))) + (1199331214375987737442995 * (r464 col / rDen col % 65536) + 1049988148463762265528378 * (r952 col / rDen col % 65536) + 1218666836500483871159438 * (r1448 col / rDen col % 65536))) + (1214535521782192531042082 * (r474 col / rDen col % 65536) + 1314992903241344825003280 * (r962 col / rDen col % 65536) + 1214833300985214260306952 * (r1458 col / rDen col % 65536))) + (1144956608777726524056696 * (r484 col / rDen col % 65536) + 1101698743464978415523680 * (r972 col / rDen col % 65536) + 1240395595724748527669056 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176767833007147277831884637 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r492 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r502 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r512 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r522 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r532 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r542 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r552 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r562 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r572 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r582 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r592 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r602 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r612 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r622 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r632 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r642 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r652 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r662 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r672 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r682 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r692 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r702 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r712 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r722 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r732 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r742 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r752 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r762 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r772 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r782 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r792 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r802 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r812 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r822 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r832 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r842 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r852 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r862 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r872 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r882 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r892 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r902 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r912 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r922 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r932 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r942 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r952 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r962 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r972 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_428 (col : Nat) : specialized428 col = jrNat 428 col := by
  rfl

def alphaSpecial428 (b : Nat) : Nat :=
  sumNat (fun j => (specialized428 (20*b+j) - if 428 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_428 (b : Nat) : alphaPart 428 b = alphaSpecial428 b := by
  unfold alphaPart alphaSpecial428
  simp only [specialized_correct_428]

theorem alpha_part_428_0 : alphaPart 428 0 = 6853080120223334926872743 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_1 : alphaPart 428 1 = 2894111675443776198380230 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_2 : alphaPart 428 2 = 6655221343865446868477408 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_3 : alphaPart 428 3 = 6380559047860239503565661 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_4 : alphaPart 428 4 = 5618577842740497007956879 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_5 : alphaPart 428 5 = 6212298485971615252654186 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_6 : alphaPart 428 6 = 5114740953072389662691105 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_7 : alphaPart 428 7 = 5475374784111399872614971 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_8 : alphaPart 428 8 = 5804053542884788810441398 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_9 : alphaPart 428 9 = 5310283000118223693573875 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_10 : alphaPart 428 10 = 4477335470530513142598903 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_11 : alphaPart 428 11 = 5374862548527745912225242 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_12 : alphaPart 428 12 = 6164921352410213837904299 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_13 : alphaPart 428 13 = 5559778604134545205646722 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_14 : alphaPart 428 14 = 5173514656371117548986365 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_15 : alphaPart 428 15 = 4939281560256325689291070 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_16 : alphaPart 428 16 = 6865627267511944727851194 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_17 : alphaPart 428 17 = 6377222534665142315594388 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_18 : alphaPart 428 18 = 4872997597881207876953737 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_19 : alphaPart 428 19 = 5756096961739811150185883 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_20 : alphaPart 428 20 = 4872661043616556788291916 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_21 : alphaPart 428 21 = 4752080351687994639589979 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_22 : alphaPart 428 22 = 6043159572995668973492435 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_23 : alphaPart 428 23 = 4757522310165547327523640 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_24 : alphaPart 428 24 = 5652381563932728696796155 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_25 : alphaPart 428 25 = 5394987064367991083825094 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_26 : alphaPart 428 26 = 3731739178497644730846530 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_27 : alphaPart 428 27 = 6403738804253392443797069 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_28 : alphaPart 428 28 = 5356704894058176477970534 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_29 : alphaPart 428 29 = 3972303048154667309833573 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_30 : alphaPart 428 30 = 6343012724797985320748390 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_31 : alphaPart 428 31 = 5489632767467939259657018 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_32 : alphaPart 428 32 = 6270713397495490342737182 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_33 : alphaPart 428 33 = 4813354294893701993717345 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_34 : alphaPart 428 34 = 6529291292286069672691222 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_35 : alphaPart 428 35 = 5991821756199433429185689 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_36 : alphaPart 428 36 = 6064333457800716562464416 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_37 : alphaPart 428 37 = 7805893480567654424924076 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_38 : alphaPart 428 38 = 5539596828018423629542223 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_39 : alphaPart 428 39 = 4980794925280535007474165 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_40 : alphaPart 428 40 = 4357251530623001641185242 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_41 : alphaPart 428 41 = 7567795515287297630328596 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_42 : alphaPart 428 42 = 4330944568271774988177315 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_43 : alphaPart 428 43 = 5492693946471378892249250 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_44 : alphaPart 428 44 = 4679193100303027754218553 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_45 : alphaPart 428 45 = 4867706581335797008013159 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_46 : alphaPart 428 46 = 5728409370198647202021241 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_47 : alphaPart 428 47 = 3761349302535130633053753 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_48 : alphaPart 428 48 = 6566274963529925140588961 := by
  rw [alpha_special_eq_428]
  decide +kernel
theorem alpha_part_428_49 : alphaPart 428 49 = 5226672747070459757757476 := by
  rw [alpha_special_eq_428]
  decide +kernel

def alphaValues428 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6853080120223334926872743 else (if b < 2 then 2894111675443776198380230 else 6655221343865446868477408)) else (if b < 4 then 6380559047860239503565661 else (if b < 5 then 5618577842740497007956879 else 6212298485971615252654186))) else (if b < 9 then (if b < 7 then 5114740953072389662691105 else (if b < 8 then 5475374784111399872614971 else 5804053542884788810441398)) else (if b < 10 then 5310283000118223693573875 else (if b < 11 then 4477335470530513142598903 else 5374862548527745912225242)))) else (if b < 18 then (if b < 15 then (if b < 13 then 6164921352410213837904299 else (if b < 14 then 5559778604134545205646722 else 5173514656371117548986365)) else (if b < 16 then 4939281560256325689291070 else (if b < 17 then 6865627267511944727851194 else 6377222534665142315594388))) else (if b < 21 then (if b < 19 then 4872997597881207876953737 else (if b < 20 then 5756096961739811150185883 else 4872661043616556788291916)) else (if b < 23 then (if b < 22 then 4752080351687994639589979 else 6043159572995668973492435) else (if b < 24 then 4757522310165547327523640 else 5652381563932728696796155))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 5394987064367991083825094 else (if b < 27 then 3731739178497644730846530 else 6403738804253392443797069)) else (if b < 29 then 5356704894058176477970534 else (if b < 30 then 3972303048154667309833573 else 6343012724797985320748390))) else (if b < 34 then (if b < 32 then 5489632767467939259657018 else (if b < 33 then 6270713397495490342737182 else 4813354294893701993717345)) else (if b < 35 then 6529291292286069672691222 else (if b < 36 then 5991821756199433429185689 else 6064333457800716562464416)))) else (if b < 43 then (if b < 40 then (if b < 38 then 7805893480567654424924076 else (if b < 39 then 5539596828018423629542223 else 4980794925280535007474165)) else (if b < 41 then 4357251530623001641185242 else (if b < 42 then 7567795515287297630328596 else 4330944568271774988177315))) else (if b < 46 then (if b < 44 then 5492693946471378892249250 else (if b < 45 then 4679193100303027754218553 else 4867706581335797008013159)) else (if b < 48 then (if b < 47 then 5728409370198647202021241 else 3761349302535130633053753) else (if b < 49 then 6566274963529925140588961 else 5226672747070459757757476))))))

theorem alpha_row_428 : alphaRow 428 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 428 380000000000000000000000000 alphaValues428
  · intro b
    fin_cases b
    · exact alpha_part_428_0
    · exact alpha_part_428_1
    · exact alpha_part_428_2
    · exact alpha_part_428_3
    · exact alpha_part_428_4
    · exact alpha_part_428_5
    · exact alpha_part_428_6
    · exact alpha_part_428_7
    · exact alpha_part_428_8
    · exact alpha_part_428_9
    · exact alpha_part_428_10
    · exact alpha_part_428_11
    · exact alpha_part_428_12
    · exact alpha_part_428_13
    · exact alpha_part_428_14
    · exact alpha_part_428_15
    · exact alpha_part_428_16
    · exact alpha_part_428_17
    · exact alpha_part_428_18
    · exact alpha_part_428_19
    · exact alpha_part_428_20
    · exact alpha_part_428_21
    · exact alpha_part_428_22
    · exact alpha_part_428_23
    · exact alpha_part_428_24
    · exact alpha_part_428_25
    · exact alpha_part_428_26
    · exact alpha_part_428_27
    · exact alpha_part_428_28
    · exact alpha_part_428_29
    · exact alpha_part_428_30
    · exact alpha_part_428_31
    · exact alpha_part_428_32
    · exact alpha_part_428_33
    · exact alpha_part_428_34
    · exact alpha_part_428_35
    · exact alpha_part_428_36
    · exact alpha_part_428_37
    · exact alpha_part_428_38
    · exact alpha_part_428_39
    · exact alpha_part_428_40
    · exact alpha_part_428_41
    · exact alpha_part_428_42
    · exact alpha_part_428_43
    · exact alpha_part_428_44
    · exact alpha_part_428_45
    · exact alpha_part_428_46
    · exact alpha_part_428_47
    · exact alpha_part_428_48
    · exact alpha_part_428_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
