module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized373 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1195673928096789195949174 * (r3 col / rDen col % 65536) + 1188330930875314531544624 * (r497 col / rDen col % 65536) + 1244095501660196618214472 * (r983 col / rDen col % 65536))) + (1202243829807637476500059 * (r13 col / rDen col % 65536) + 1205131583483373478640698 * (r507 col / rDen col % 65536) + 1226785226011711412900942 * (r993 col / rDen col % 65536))) + (971443754825132017750468 * (r23 col / rDen col % 65536) + 1108926916144880268443512 * (r517 col / rDen col % 65536) + 1293101347167021770132638 * (r1003 col / rDen col % 65536))) + (1307899283240639459275433 * (r33 col / rDen col % 65536) + 1182530826989484593812099 * (r527 col / rDen col % 65536) + 1138312250780227045369675 * (r1013 col / rDen col % 65536))) + (1185440881756262245964076 * (r43 col / rDen col % 65536) + 1210838411303358015668351 * (r537 col / rDen col % 65536) + 1194660236450933107722324 * (r1023 col / rDen col % 65536))) + (1305192116933805290367853 * (r53 col / rDen col % 65536) + 1044727679716414110659701 * (r547 col / rDen col % 65536) + 1144326273108941065390001 * (r1033 col / rDen col % 65536))) + (1236915400376118207137474 * (r63 col / rDen col % 65536) + 1107471234652794912389248 * (r557 col / rDen col % 65536) + 1170207282954874071884032 * (r1043 col / rDen col % 65536))) + (1232187128129281392099616 * (r73 col / rDen col % 65536) + 1001142521435739278803911 * (r567 col / rDen col % 65536) + 1195632643591625585209312 * (r1053 col / rDen col % 65536))) + (1215113200183305115586100 * (r83 col / rDen col % 65536) + 1198297787215966888607186 * (r577 col / rDen col % 65536) + 1165552774674067927906266 * (r1063 col / rDen col % 65536))) + (1253726655490050023256700 * (r93 col / rDen col % 65536) + 1113674810722079113284268 * (r587 col / rDen col % 65536) + 1039888287290080155220468 * (r1073 col / rDen col % 65536))) + (1236573033874649888257201 * (r103 col / rDen col % 65536) + 1115372526780666242630596 * (r597 col / rDen col % 65536) + 1166735809554809591973796 * (r1083 col / rDen col % 65536))) + (1274187129196095634496076 * (r113 col / rDen col % 65536) + 1394509461030801285941519 * (r607 col / rDen col % 65536) + 1335607438776173829811476 * (r1093 col / rDen col % 65536))) + (1443230734250791366396106 * (r123 col / rDen col % 65536) + 1251913852176051431051126 * (r617 col / rDen col % 65536) + 1307499924935225282286791 * (r1103 col / rDen col % 65536))) + (1323807637827067067198990 * (r133 col / rDen col % 65536) + 1447339868239643794410698 * (r627 col / rDen col % 65536) + 1257087610655211755081603 * (r1113 col / rDen col % 65536))) + (1143977534478899699055979 * (r143 col / rDen col % 65536) + 1185314721600539271010639 * (r637 col / rDen col % 65536) + 1270986549304037851228957 * (r1123 col / rDen col % 65536))) + (1059060871721501191535144 * (r153 col / rDen col % 65536) + 1417584310142788656992002 * (r647 col / rDen col % 65536) + 1074434601933133234579444 * (r1133 col / rDen col % 65536))) + (1232495310902803331904040 * (r163 col / rDen col % 65536) + 1222320570019737487728736 * (r657 col / rDen col % 65536) + 1346130599994358212453916 * (r1143 col / rDen col % 65536))) + (1415216667794007284864680 * (r173 col / rDen col % 65536) + 1165160966165741019842766 * (r667 col / rDen col % 65536) + 1095293657237114302141036 * (r1153 col / rDen col % 65536))) + (1225552140054566322677335 * (r183 col / rDen col % 65536) + 1201969406003811794070199 * (r677 col / rDen col % 65536) + 1165260845626531935431313 * (r1163 col / rDen col % 65536))) + (1193270985776909506125049 * (r193 col / rDen col % 65536) + 1208271950188685772504694 * (r687 col / rDen col % 65536) + 1211298220564404280658390 * (r1173 col / rDen col % 65536))) + (1265233042663780170952447 * (r203 col / rDen col % 65536) + 1423035867374921852633923 * (r697 col / rDen col % 65536) + 1385052289519223953791373 * (r1183 col / rDen col % 65536))) + (1219783183965580324898534 * (r213 col / rDen col % 65536) + 1175266964046129502365478 * (r707 col / rDen col % 65536) + 1199147889630818871963145 * (r1193 col / rDen col % 65536))) + (1227895051219385641449130 * (r223 col / rDen col % 65536) + 1210545413138137382132124 * (r717 col / rDen col % 65536) + 1213127153544335823897478 * (r1203 col / rDen col % 65536))) + (1152117683823058155736606 * (r233 col / rDen col % 65536) + 1213442189888323188299770 * (r727 col / rDen col % 65536) + 1199945473644831576082331 * (r1213 col / rDen col % 65536))) + (1283846433533041991895643 * (r243 col / rDen col % 65536) + 1180012891885632030102553 * (r737 col / rDen col % 65536) + 1127660104234612304819635 * (r1223 col / rDen col % 65536))) + (1199630167843059748366429 * (r253 col / rDen col % 65536) + 991913495226552985331848 * (r747 col / rDen col % 65536) + 1212964812919209438876712 * (r1233 col / rDen col % 65536))) + (1179472913173041755587471 * (r263 col / rDen col % 65536) + 1129746383095062611662921 * (r757 col / rDen col % 65536) + 1296049214076770954439895 * (r1243 col / rDen col % 65536))) + (1268526875738484079693150 * (r273 col / rDen col % 65536) + 1233795212391398561871559 * (r767 col / rDen col % 65536) + 1229886550732721809404578 * (r1253 col / rDen col % 65536))) + (1231070191125638490577930 * (r283 col / rDen col % 65536) + 1125876207994292513681230 * (r777 col / rDen col % 65536) + 1181380407319332398296075 * (r1263 col / rDen col % 65536))) + (1081088261014368459083149 * (r293 col / rDen col % 65536) + 1549976599995478841207388 * (r787 col / rDen col % 65536) + 973186271980306240295500 * (r1273 col / rDen col % 65536))) + (1178237312324537897857664 * (r303 col / rDen col % 65536) + 1204436347361093731792864 * (r797 col / rDen col % 65536) + 1224931844712714473168140 * (r1283 col / rDen col % 65536))) + (1344030003340670634849920 * (r313 col / rDen col % 65536) + 1078449924815911576273040 * (r807 col / rDen col % 65536) + 1149121500768401537785472 * (r1293 col / rDen col % 65536))) + (1201127476147426525521997 * (r323 col / rDen col % 65536) + 1212212774166388326808546 * (r817 col / rDen col % 65536) + 1205032252833919162450906 * (r1303 col / rDen col % 65536))) + (1282688955792459888114520 * (r333 col / rDen col % 65536) + 1191805337971974732299525 * (r827 col / rDen col % 65536) + 1100663872824754088731000 * (r1313 col / rDen col % 65536))) + (1239873098455971158386204 * (r343 col / rDen col % 65536) + 1242035818864635974270140 * (r837 col / rDen col % 65536) + 1338621213512485384151513 * (r1323 col / rDen col % 65536))) + (1169108875905071209437916 * (r353 col / rDen col % 65536) + 1243048006021394403880831 * (r847 col / rDen col % 65536) + 1191515420107872136856228 * (r1333 col / rDen col % 65536))) + (1221812956614271379324274 * (r363 col / rDen col % 65536) + 1199593844833361070202404 * (r857 col / rDen col % 65536) + 1192322248940814911560370 * (r1343 col / rDen col % 65536))) + (1182363823494122909757102 * (r373 col / rDen col % 65536) + 1195734361445488830060521 * (r867 col / rDen col % 65536) + 1279356812552735757423246 * (r1353 col / rDen col % 65536))) + (1232042917404907680469296 * (r383 col / rDen col % 65536) + 1174744867071960444851448 * (r877 col / rDen col % 65536) + 1161043909364292625197866 * (r1363 col / rDen col % 65536))) + (1191425991222792160548346 * (r393 col / rDen col % 65536) + 1233878699759313256931286 * (r887 col / rDen col % 65536) + 1188183260268371832662524 * (r1373 col / rDen col % 65536))) + (1275949465225156372678182 * (r403 col / rDen col % 65536) + 1329357104214459140807526 * (r897 col / rDen col % 65536) + 1258303392109884075032201 * (r1383 col / rDen col % 65536))) + (1225074062221219976761840 * (r413 col / rDen col % 65536) + 1186859545109036868649588 * (r907 col / rDen col % 65536) + 1200202585929797581062604 * (r1393 col / rDen col % 65536))) + (1219978995807748517496268 * (r423 col / rDen col % 65536) + 1203740601702097454568916 * (r917 col / rDen col % 65536) + 1200867074731788352978631 * (r1403 col / rDen col % 65536))) + (1382941912348015119454441 * (r433 col / rDen col % 65536) + 1278532264829445773594300 * (r927 col / rDen col % 65536) + 1290174094837841732155516 * (r1413 col / rDen col % 65536))) + (1184886230438528101754056 * (r443 col / rDen col % 65536) + 1214497706584575453375310 * (r937 col / rDen col % 65536) + 1175674763015738192031196 * (r1423 col / rDen col % 65536))) + (1263515696933363672206398 * (r453 col / rDen col % 65536) + 1242166538349022303717690 * (r947 col / rDen col % 65536) + 1249526271155026525216483 * (r1433 col / rDen col % 65536))) + (1246369914588204245629381 * (r463 col / rDen col % 65536) + 1314207855605767469321547 * (r957 col / rDen col % 65536) + 1352190001571679479203831 * (r1443 col / rDen col % 65536))) + (1129060276522793449523856 * (r473 col / rDen col % 65536) + 1330244114063362000018096 * (r967 col / rDen col % 65536) + 1183246546289364753753280 * (r1453 col / rDen col % 65536))) + (1403505771594575861910065 * (r483 col / rDen col % 65536) + 910164960577344627652230 * (r977 col / rDen col % 65536) + 1062881144841923466717270 * (r1463 col / rDen col % 65536))) : Nat) - 32768 * 178591173458710270628322794 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r983 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r993 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1003 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1013 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1023 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1033 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1043 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1053 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1063 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1073 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1083 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1093 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1103 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1113 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1123 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1133 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1143 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1153 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1163 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1173 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1183 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1193 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1203 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1213 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1223 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1233 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1243 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1253 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1263 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1273 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1283 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1293 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1303 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1313 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1323 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1333 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1343 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1353 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1363 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1373 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1383 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1393 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1403 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1413 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1423 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1433 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1443 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1453 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1463 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_373 (col : Nat) : specialized373 col = jrNat 373 col := by
  rfl

def alphaSpecial373 (b : Nat) : Nat :=
  sumNat (fun j => (specialized373 (20*b+j) - if 373 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_373 (b : Nat) : alphaPart 373 b = alphaSpecial373 b := by
  unfold alphaPart alphaSpecial373
  simp only [specialized_correct_373]

theorem alpha_part_373_0 : alphaPart 373 0 = 6893519352669015155783986 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_1 : alphaPart 373 1 = 4788027078038388026958701 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_2 : alphaPart 373 2 = 6031548125942154288603039 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_3 : alphaPart 373 3 = 4709433531002750208071144 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_4 : alphaPart 373 4 = 4380622407627998096287856 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_5 : alphaPart 373 5 = 4580195739497340030498801 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_6 : alphaPart 373 6 = 5615173635454798398802812 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_7 : alphaPart 373 7 = 6186386473229943461430808 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_8 : alphaPart 373 8 = 5918329010517430850679652 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_9 : alphaPart 373 9 = 5070427388743210906758897 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_10 : alphaPart 373 10 = 5054572563797301087762200 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_11 : alphaPart 373 11 = 4720545811614925405937227 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_12 : alphaPart 373 12 = 5905641441478839864122309 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_13 : alphaPart 373 13 = 6922140723490868116843596 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_14 : alphaPart 373 14 = 6196150123591637540229577 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_15 : alphaPart 373 15 = 4908190312715871772620356 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_16 : alphaPart 373 16 = 6673146118281349583676583 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_17 : alphaPart 373 17 = 4677992598685846260390037 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_18 : alphaPart 373 18 = 6628985178764258398329719 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_19 : alphaPart 373 19 = 6137315129999540962040638 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_20 : alphaPart 373 20 = 4619645575780148515281906 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_21 : alphaPart 373 21 = 5057881728988327354614285 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_22 : alphaPart 373 22 = 6281959260633668640795823 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_23 : alphaPart 373 23 = 4559505801465922648640428 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_24 : alphaPart 373 24 = 7624410402285483756636662 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_25 : alphaPart 373 25 = 3806897370615427372719556 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_26 : alphaPart 373 26 = 5199569892146920632695156 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_27 : alphaPart 373 27 = 6390801754349918064412929 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_28 : alphaPart 373 28 = 4727630747076673261038251 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_29 : alphaPart 373 29 = 5346660399187687535450187 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_30 : alphaPart 373 30 = 7140425325584245653885873 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_31 : alphaPart 373 31 = 5529583213676696432594084 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_32 : alphaPart 373 32 = 5566536198990999504718612 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_33 : alphaPart 373 33 = 5895252408260409013710047 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_34 : alphaPart 373 34 = 6384484090265637904183485 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_35 : alphaPart 373 35 = 5363699925866727439293493 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_36 : alphaPart 373 36 = 4737759504798741582277446 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_37 : alphaPart 373 37 = 5050665787259787834747545 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_38 : alphaPart 373 38 = 5223625565613687896303527 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_39 : alphaPart 373 39 = 6208941425682230482864205 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_40 : alphaPart 373 40 = 4652344086536246091919859 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_41 : alphaPart 373 41 = 6188360335745592503810029 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_42 : alphaPart 373 42 = 4671159670920131428245051 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_43 : alphaPart 373 43 = 4028906080444847425608562 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_44 : alphaPart 373 44 = 6878364593316862091413089 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_45 : alphaPart 373 45 = 6916576153554141658521038 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_46 : alphaPart 373 46 = 3909928130864583158700654 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_47 : alphaPart 373 47 = 5485819208706570408785513 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_48 : alphaPart 373 48 = 5342902005080207470232800 := by
  rw [alpha_special_eq_373]
  decide +kernel
theorem alpha_part_373_49 : alphaPart 373 49 = 6504425717693979657659322 := by
  rw [alpha_special_eq_373]
  decide +kernel

def alphaValues373 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6893519352669015155783986 else (if b < 2 then 4788027078038388026958701 else 6031548125942154288603039)) else (if b < 4 then 4709433531002750208071144 else (if b < 5 then 4380622407627998096287856 else 4580195739497340030498801))) else (if b < 9 then (if b < 7 then 5615173635454798398802812 else (if b < 8 then 6186386473229943461430808 else 5918329010517430850679652)) else (if b < 10 then 5070427388743210906758897 else (if b < 11 then 5054572563797301087762200 else 4720545811614925405937227)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5905641441478839864122309 else (if b < 14 then 6922140723490868116843596 else 6196150123591637540229577)) else (if b < 16 then 4908190312715871772620356 else (if b < 17 then 6673146118281349583676583 else 4677992598685846260390037))) else (if b < 21 then (if b < 19 then 6628985178764258398329719 else (if b < 20 then 6137315129999540962040638 else 4619645575780148515281906)) else (if b < 23 then (if b < 22 then 5057881728988327354614285 else 6281959260633668640795823) else (if b < 24 then 4559505801465922648640428 else 7624410402285483756636662))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 3806897370615427372719556 else (if b < 27 then 5199569892146920632695156 else 6390801754349918064412929)) else (if b < 29 then 4727630747076673261038251 else (if b < 30 then 5346660399187687535450187 else 7140425325584245653885873))) else (if b < 34 then (if b < 32 then 5529583213676696432594084 else (if b < 33 then 5566536198990999504718612 else 5895252408260409013710047)) else (if b < 35 then 6384484090265637904183485 else (if b < 36 then 5363699925866727439293493 else 4737759504798741582277446)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5050665787259787834747545 else (if b < 39 then 5223625565613687896303527 else 6208941425682230482864205)) else (if b < 41 then 4652344086536246091919859 else (if b < 42 then 6188360335745592503810029 else 4671159670920131428245051))) else (if b < 46 then (if b < 44 then 4028906080444847425608562 else (if b < 45 then 6878364593316862091413089 else 6916576153554141658521038)) else (if b < 48 then (if b < 47 then 3909928130864583158700654 else 5485819208706570408785513) else (if b < 49 then 5342902005080207470232800 else 6504425717693979657659322))))))

theorem alpha_row_373 : alphaRow 373 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 373 380000000000000000000000000 alphaValues373
  · intro b
    fin_cases b
    · exact alpha_part_373_0
    · exact alpha_part_373_1
    · exact alpha_part_373_2
    · exact alpha_part_373_3
    · exact alpha_part_373_4
    · exact alpha_part_373_5
    · exact alpha_part_373_6
    · exact alpha_part_373_7
    · exact alpha_part_373_8
    · exact alpha_part_373_9
    · exact alpha_part_373_10
    · exact alpha_part_373_11
    · exact alpha_part_373_12
    · exact alpha_part_373_13
    · exact alpha_part_373_14
    · exact alpha_part_373_15
    · exact alpha_part_373_16
    · exact alpha_part_373_17
    · exact alpha_part_373_18
    · exact alpha_part_373_19
    · exact alpha_part_373_20
    · exact alpha_part_373_21
    · exact alpha_part_373_22
    · exact alpha_part_373_23
    · exact alpha_part_373_24
    · exact alpha_part_373_25
    · exact alpha_part_373_26
    · exact alpha_part_373_27
    · exact alpha_part_373_28
    · exact alpha_part_373_29
    · exact alpha_part_373_30
    · exact alpha_part_373_31
    · exact alpha_part_373_32
    · exact alpha_part_373_33
    · exact alpha_part_373_34
    · exact alpha_part_373_35
    · exact alpha_part_373_36
    · exact alpha_part_373_37
    · exact alpha_part_373_38
    · exact alpha_part_373_39
    · exact alpha_part_373_40
    · exact alpha_part_373_41
    · exact alpha_part_373_42
    · exact alpha_part_373_43
    · exact alpha_part_373_44
    · exact alpha_part_373_45
    · exact alpha_part_373_46
    · exact alpha_part_373_47
    · exact alpha_part_373_48
    · exact alpha_part_373_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
