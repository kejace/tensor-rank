module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized378 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1249778793912223143334936 * (r3 col / rDen col % 65536) + 1272415809643325719263936 * (r497 col / rDen col % 65536) + 1244095501660196618214472 * (r988 col / rDen col % 65536))) + (1121998012060392856583142 * (r13 col / rDen col % 65536) + 1159565578464902581408020 * (r507 col / rDen col % 65536) + 1226785226011711412900942 * (r998 col / rDen col % 65536))) + (1389424065518828744803960 * (r23 col / rDen col % 65536) + 1284929987275172917554448 * (r517 col / rDen col % 65536) + 1293101347167021770132638 * (r1008 col / rDen col % 65536))) + (1135981583195881607326742 * (r33 col / rDen col % 65536) + 1228379140856320653454450 * (r527 col / rDen col % 65536) + 1138312250780227045369675 * (r1018 col / rDen col % 65536))) + (1084458769535216135664740 * (r43 col / rDen col % 65536) + 1219062301428553608059349 * (r537 col / rDen col % 65536) + 1194660236450933107722324 * (r1028 col / rDen col % 65536))) + (1302807656568844481919732 * (r53 col / rDen col % 65536) + 1048794772432045053849876 * (r547 col / rDen col % 65536) + 1144326273108941065390001 * (r1038 col / rDen col % 65536))) + (1217927789288317852128482 * (r63 col / rDen col % 65536) + 1176296138417699495493760 * (r557 col / rDen col % 65536) + 1170207282954874071884032 * (r1048 col / rDen col % 65536))) + (1198627904729098671871072 * (r73 col / rDen col % 65536) + 1300912679164391898376525 * (r567 col / rDen col % 65536) + 1195632643591625585209312 * (r1058 col / rDen col % 65536))) + (1163066654600946596946694 * (r83 col / rDen col % 65536) + 1287697876082026540080871 * (r577 col / rDen col % 65536) + 1165552774674067927906266 * (r1068 col / rDen col % 65536))) + (1074636236410441354757994 * (r93 col / rDen col % 65536) + 1494438757800155332646770 * (r587 col / rDen col % 65536) + 1039888287290080155220468 * (r1078 col / rDen col % 65536))) + (1174865518307792238476826 * (r103 col / rDen col % 65536) + 1324179866991811070792296 * (r597 col / rDen col % 65536) + 1166735809554809591973796 * (r1088 col / rDen col % 65536))) + (1170771113935482213880176 * (r113 col / rDen col % 65536) + 1100425250709262083561356 * (r607 col / rDen col % 65536) + 1335607438776173829811476 * (r1098 col / rDen col % 65536))) + (1059774753602403946480935 * (r123 col / rDen col % 65536) + 1181561003591624564642361 * (r617 col / rDen col % 65536) + 1307499924935225282286791 * (r1108 col / rDen col % 65536))) + (1250787036615736380225926 * (r133 col / rDen col % 65536) + 1295800334493465990485426 * (r627 col / rDen col % 65536) + 1257087610655211755081603 * (r1118 col / rDen col % 65536))) + (1193520008833674548493627 * (r143 col / rDen col % 65536) + 1203325238974578729498847 * (r637 col / rDen col % 65536) + 1270986549304037851228957 * (r1128 col / rDen col % 65536))) + (1025246442189301986074716 * (r153 col / rDen col % 65536) + 1464664484149128400524331 * (r647 col / rDen col % 65536) + 1074434601933133234579444 * (r1138 col / rDen col % 65536))) + (1038029697104657776876459 * (r163 col / rDen col % 65536) + 1111804041370292346130996 * (r657 col / rDen col % 65536) + 1346130599994358212453916 * (r1148 col / rDen col % 65536))) + (1163250371510800444117948 * (r173 col / rDen col % 65536) + 1218615921284763220732421 * (r667 col / rDen col % 65536) + 1095293657237114302141036 * (r1158 col / rDen col % 65536))) + (1188758598385429170813747 * (r183 col / rDen col % 65536) + 1217363737839408828530963 * (r677 col / rDen col % 65536) + 1165260845626531935431313 * (r1168 col / rDen col % 65536))) + (1192837862701122054910564 * (r193 col / rDen col % 65536) + 1208253859550365127508184 * (r687 col / rDen col % 65536) + 1211298220564404280658390 * (r1178 col / rDen col % 65536))) + (1101380486142021123496825 * (r203 col / rDen col % 65536) + 799981189791263943638869 * (r697 col / rDen col % 65536) + 1385052289519223953791373 * (r1188 col / rDen col % 65536))) + (1209328436237140021999267 * (r213 col / rDen col % 65536) + 1207677670035363873065155 * (r707 col / rDen col % 65536) + 1199147889630818871963145 * (r1198 col / rDen col % 65536))) + (1166832260781919743302278 * (r223 col / rDen col % 65536) + 1205331870387409375520900 * (r717 col / rDen col % 65536) + 1213127153544335823897478 * (r1208 col / rDen col % 65536))) + (1213298254968079326913441 * (r233 col / rDen col % 65536) + 1208578201500096694105363 * (r727 col / rDen col % 65536) + 1199945473644831576082331 * (r1218 col / rDen col % 65536))) + (985858152038636566140553 * (r243 col / rDen col % 65536) + 1295010796952429219211763 * (r737 col / rDen col % 65536) + 1127660104234612304819635 * (r1228 col / rDen col % 65536))) + (1213094059289132847106864 * (r253 col / rDen col % 65536) + 1306235766523055507644288 * (r747 col / rDen col % 65536) + 1212964812919209438876712 * (r1238 col / rDen col % 65536))) + (1254943912371650315650039 * (r263 col / rDen col % 65536) + 1332638114746942711131169 * (r757 col / rDen col % 65536) + 1296049214076770954439895 * (r1248 col / rDen col % 65536))) + (1292366771130988160865492 * (r273 col / rDen col % 65536) + 1243742749580021990239098 * (r767 col / rDen col % 65536) + 1229886550732721809404578 * (r1258 col / rDen col % 65536))) + (1184904869225401828649245 * (r283 col / rDen col % 65536) + 1299013298484142555509295 * (r777 col / rDen col % 65536) + 1181380407319332398296075 * (r1268 col / rDen col % 65536))) + (1359616203272808814562953 * (r293 col / rDen col % 65536) + 806907246159120541489964 * (r787 col / rDen col % 65536) + 973186271980306240295500 * (r1278 col / rDen col % 65536))) + (1182591461137700355918300 * (r303 col / rDen col % 65536) + 1205073322959146646853525 * (r797 col / rDen col % 65536) + 1224931844712714473168140 * (r1288 col / rDen col % 65536))) + (1330807751927249529707360 * (r313 col / rDen col % 65536) + 1091219219125242399149180 * (r807 col / rDen col % 65536) + 1149121500768401537785472 * (r1298 col / rDen col % 65536))) + (1208470943650572667201203 * (r323 col / rDen col % 65536) + 1209117547079164370254366 * (r817 col / rDen col % 65536) + 1205032252833919162450906 * (r1308 col / rDen col % 65536))) + (1030456001758363817595472 * (r333 col / rDen col % 65536) + 1250348804030717370685142 * (r827 col / rDen col % 65536) + 1100663872824754088731000 * (r1318 col / rDen col % 65536))) + (1193712649050534825205179 * (r343 col / rDen col % 65536) + 1192649491458290797749315 * (r837 col / rDen col % 65536) + 1338621213512485384151513 * (r1328 col / rDen col % 65536))) + (1130547534186611146833264 * (r353 col / rDen col % 65536) + 1276094170985994958950012 * (r847 col / rDen col % 65536) + 1191515420107872136856228 * (r1338 col / rDen col % 65536))) + (1161600361589686290572809 * (r363 col / rDen col % 65536) + 1243195648577647944404914 * (r857 col / rDen col % 65536) + 1192322248940814911560370 * (r1348 col / rDen col % 65536))) + (1208001068027636267735334 * (r373 col / rDen col % 65536) + 1208466561137919835654061 * (r867 col / rDen col % 65536) + 1279356812552735757423246 * (r1358 col / rDen col % 65536))) + (1232261698825376902028266 * (r383 col / rDen col % 65536) + 1174421376752452391188105 * (r877 col / rDen col % 65536) + 1161043909364292625197866 * (r1368 col / rDen col % 65536))) + (1194629758211191132871482 * (r393 col / rDen col % 65536) + 1229310471323981547111574 * (r887 col / rDen col % 65536) + 1188183260268371832662524 * (r1378 col / rDen col % 65536))) + (1229734855446886472601616 * (r403 col / rDen col % 65536) + 1246316488142648177180176 * (r897 col / rDen col % 65536) + 1258303392109884075032201 * (r1388 col / rDen col % 65536))) + (1214847977967937243313332 * (r413 col / rDen col % 65536) + 1200833299885185293840199 * (r907 col / rDen col % 65536) + 1200202585929797581062604 * (r1398 col / rDen col % 65536))) + (1202574963608274321317326 * (r423 col / rDen col % 65536) + 1211905105545541982815426 * (r917 col / rDen col % 65536) + 1200867074731788352978631 * (r1408 col / rDen col % 65536))) + (951503027003290846322221 * (r433 col / rDen col % 65536) + 1105956690555978067189548 * (r927 col / rDen col % 65536) + 1290174094837841732155516 * (r1418 col / rDen col % 65536))) + (1062062599164933625671436 * (r443 col / rDen col % 65536) + 1242965721810691810492669 * (r937 col / rDen col % 65536) + 1175674763015738192031196 * (r1428 col / rDen col % 65536))) + (1135319232187188673202743 * (r453 col / rDen col % 65536) + 1164105497792173255359205 * (r947 col / rDen col % 65536) + 1249526271155026525216483 * (r1438 col / rDen col % 65536))) + (1119614157119178943317211 * (r463 col / rDen col % 65536) + 957807087224109864515093 * (r957 col / rDen col % 65536) + 1352190001571679479203831 * (r1448 col / rDen col % 65536))) + (1167662232704451724863504 * (r473 col / rDen col % 65536) + 1271606517610052032265008 * (r967 col / rDen col % 65536) + 1183246546289364753753280 * (r1458 col / rDen col % 65536))) + (1352912049719616273115134 * (r483 col / rDen col % 65536) + 987847289385885855891764 * (r977 col / rDen col % 65536) + 1062881144841923466717270 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 175725482054055265665070750 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r3 col / rDen col % 65536) + (r497 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r13 col / rDen col % 65536) + (r507 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r23 col / rDen col % 65536) + (r517 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r33 col / rDen col % 65536) + (r527 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r43 col / rDen col % 65536) + (r537 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r53 col / rDen col % 65536) + (r547 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r63 col / rDen col % 65536) + (r557 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r73 col / rDen col % 65536) + (r567 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r83 col / rDen col % 65536) + (r577 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r93 col / rDen col % 65536) + (r587 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r103 col / rDen col % 65536) + (r597 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r113 col / rDen col % 65536) + (r607 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r123 col / rDen col % 65536) + (r617 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r133 col / rDen col % 65536) + (r627 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r143 col / rDen col % 65536) + (r637 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r153 col / rDen col % 65536) + (r647 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r163 col / rDen col % 65536) + (r657 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r173 col / rDen col % 65536) + (r667 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r183 col / rDen col % 65536) + (r677 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r193 col / rDen col % 65536) + (r687 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r203 col / rDen col % 65536) + (r697 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r213 col / rDen col % 65536) + (r707 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r223 col / rDen col % 65536) + (r717 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r233 col / rDen col % 65536) + (r727 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r243 col / rDen col % 65536) + (r737 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r253 col / rDen col % 65536) + (r747 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r263 col / rDen col % 65536) + (r757 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r273 col / rDen col % 65536) + (r767 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r283 col / rDen col % 65536) + (r777 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r293 col / rDen col % 65536) + (r787 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r303 col / rDen col % 65536) + (r797 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r313 col / rDen col % 65536) + (r807 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r323 col / rDen col % 65536) + (r817 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r333 col / rDen col % 65536) + (r827 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r343 col / rDen col % 65536) + (r837 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r353 col / rDen col % 65536) + (r847 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r363 col / rDen col % 65536) + (r857 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r373 col / rDen col % 65536) + (r867 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r383 col / rDen col % 65536) + (r877 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r393 col / rDen col % 65536) + (r887 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r403 col / rDen col % 65536) + (r897 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r413 col / rDen col % 65536) + (r907 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r423 col / rDen col % 65536) + (r917 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r433 col / rDen col % 65536) + (r927 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r443 col / rDen col % 65536) + (r937 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r453 col / rDen col % 65536) + (r947 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r463 col / rDen col % 65536) + (r957 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r473 col / rDen col % 65536) + (r967 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r483 col / rDen col % 65536) + (r977 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_378 (col : Nat) : specialized378 col = jrNat 378 col := by
  rfl

def alphaSpecial378 (b : Nat) : Nat :=
  sumNat (fun j => (specialized378 (20*b+j) - if 378 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_378 (b : Nat) : alphaPart 378 b = alphaSpecial378 b := by
  unfold alphaPart alphaSpecial378
  simp only [specialized_correct_378]

theorem alpha_part_378_0 : alphaPart 378 0 = 6922844802040492155924098 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_1 : alphaPart 378 1 = 5758686814396387716484991 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_2 : alphaPart 378 2 = 7318112419267296112516146 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_3 : alphaPart 378 3 = 8025583101390960471643849 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_4 : alphaPart 378 4 = 7764225708396370366542706 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_5 : alphaPart 378 5 = 4296594372446256742963149 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_6 : alphaPart 378 6 = 6199291804444709101533920 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_7 : alphaPart 378 7 = 6457489596597735249777829 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_8 : alphaPart 378 8 = 6421952237938653120967017 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_9 : alphaPart 378 9 = 5324896848682542554856138 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_10 : alphaPart 378 10 = 4759605399658602594327865 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_11 : alphaPart 378 11 = 4788569083895356560195825 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_12 : alphaPart 378 12 = 7380472187179925530760222 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_13 : alphaPart 378 13 = 6239228038696587110560452 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_14 : alphaPart 378 14 = 5444755269344125776650568 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_15 : alphaPart 378 15 = 5234580994475583476598082 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_16 : alphaPart 378 16 = 5878027695320985591946075 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_17 : alphaPart 378 17 = 6445632149325763805155045 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_18 : alphaPart 378 18 = 5918378824097861908720992 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_19 : alphaPart 378 19 = 6144555989911734985072436 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_20 : alphaPart 378 20 = 7272466818573413027716339 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_21 : alphaPart 378 21 = 5662423157456305105928506 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_22 : alphaPart 378 22 = 5379450105338065955581322 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_23 : alphaPart 378 23 = 5362650538617186073372877 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_24 : alphaPart 378 24 = 6208620172784066507319464 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_25 : alphaPart 378 25 = 7533362959933647250577477 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_26 : alphaPart 378 26 = 9152032023505337349366491 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_27 : alphaPart 378 27 = 6153444918254580164600807 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_28 : alphaPart 378 28 = 6906717914460997222424167 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_29 : alphaPart 378 29 = 5709547438678964021004437 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_30 : alphaPart 378 30 = 5751425240690009601330387 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_31 : alphaPart 378 31 = 5877835200501975771604537 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_32 : alphaPart 378 32 = 6736336661023730776138617 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_33 : alphaPart 378 33 = 5790750693857284352918835 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_34 : alphaPart 378 34 = 6397100309900253927530060 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_35 : alphaPart 378 35 = 5979544622744780527683189 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_36 : alphaPart 378 36 = 4898452456100385394859548 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_37 : alphaPart 378 37 = 4971513053639741303917381 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_38 : alphaPart 378 38 = 5698659681279116720579269 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_39 : alphaPart 378 39 = 4930260452381695882460480 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_40 : alphaPart 378 40 = 5888384721063098350533509 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_41 : alphaPart 378 41 = 6695145356650843783484136 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_42 : alphaPart 378 42 = 4808448681244332480635005 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_43 : alphaPart 378 43 = 5651435443635169123945558 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_44 : alphaPart 378 44 = 5604930293868321787721392 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_45 : alphaPart 378 45 = 5830838185807470285140177 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_46 : alphaPart 378 46 = 6500416981269900543949792 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_47 : alphaPart 378 47 = 4132457937296815475072466 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_48 : alphaPart 378 48 = 5066600899442704194381828 := by
  rw [alpha_special_eq_378]
  decide +kernel
theorem alpha_part_378_49 : alphaPart 378 49 = 5174054436833721655945915 := by
  rw [alpha_special_eq_378]
  decide +kernel

def alphaValues378 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 6922844802040492155924098 else (if b < 2 then 5758686814396387716484991 else 7318112419267296112516146)) else (if b < 4 then 8025583101390960471643849 else (if b < 5 then 7764225708396370366542706 else 4296594372446256742963149))) else (if b < 9 then (if b < 7 then 6199291804444709101533920 else (if b < 8 then 6457489596597735249777829 else 6421952237938653120967017)) else (if b < 10 then 5324896848682542554856138 else (if b < 11 then 4759605399658602594327865 else 4788569083895356560195825)))) else (if b < 18 then (if b < 15 then (if b < 13 then 7380472187179925530760222 else (if b < 14 then 6239228038696587110560452 else 5444755269344125776650568)) else (if b < 16 then 5234580994475583476598082 else (if b < 17 then 5878027695320985591946075 else 6445632149325763805155045))) else (if b < 21 then (if b < 19 then 5918378824097861908720992 else (if b < 20 then 6144555989911734985072436 else 7272466818573413027716339)) else (if b < 23 then (if b < 22 then 5662423157456305105928506 else 5379450105338065955581322) else (if b < 24 then 5362650538617186073372877 else 6208620172784066507319464))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7533362959933647250577477 else (if b < 27 then 9152032023505337349366491 else 6153444918254580164600807)) else (if b < 29 then 6906717914460997222424167 else (if b < 30 then 5709547438678964021004437 else 5751425240690009601330387))) else (if b < 34 then (if b < 32 then 5877835200501975771604537 else (if b < 33 then 6736336661023730776138617 else 5790750693857284352918835)) else (if b < 35 then 6397100309900253927530060 else (if b < 36 then 5979544622744780527683189 else 4898452456100385394859548)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4971513053639741303917381 else (if b < 39 then 5698659681279116720579269 else 4930260452381695882460480)) else (if b < 41 then 5888384721063098350533509 else (if b < 42 then 6695145356650843783484136 else 4808448681244332480635005))) else (if b < 46 then (if b < 44 then 5651435443635169123945558 else (if b < 45 then 5604930293868321787721392 else 5830838185807470285140177)) else (if b < 48 then (if b < 47 then 6500416981269900543949792 else 4132457937296815475072466) else (if b < 49 then 5066600899442704194381828 else 5174054436833721655945915))))))

theorem alpha_row_378 : alphaRow 378 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 378 380000000000000000000000000 alphaValues378
  · intro b
    fin_cases b
    · exact alpha_part_378_0
    · exact alpha_part_378_1
    · exact alpha_part_378_2
    · exact alpha_part_378_3
    · exact alpha_part_378_4
    · exact alpha_part_378_5
    · exact alpha_part_378_6
    · exact alpha_part_378_7
    · exact alpha_part_378_8
    · exact alpha_part_378_9
    · exact alpha_part_378_10
    · exact alpha_part_378_11
    · exact alpha_part_378_12
    · exact alpha_part_378_13
    · exact alpha_part_378_14
    · exact alpha_part_378_15
    · exact alpha_part_378_16
    · exact alpha_part_378_17
    · exact alpha_part_378_18
    · exact alpha_part_378_19
    · exact alpha_part_378_20
    · exact alpha_part_378_21
    · exact alpha_part_378_22
    · exact alpha_part_378_23
    · exact alpha_part_378_24
    · exact alpha_part_378_25
    · exact alpha_part_378_26
    · exact alpha_part_378_27
    · exact alpha_part_378_28
    · exact alpha_part_378_29
    · exact alpha_part_378_30
    · exact alpha_part_378_31
    · exact alpha_part_378_32
    · exact alpha_part_378_33
    · exact alpha_part_378_34
    · exact alpha_part_378_35
    · exact alpha_part_378_36
    · exact alpha_part_378_37
    · exact alpha_part_378_38
    · exact alpha_part_378_39
    · exact alpha_part_378_40
    · exact alpha_part_378_41
    · exact alpha_part_378_42
    · exact alpha_part_378_43
    · exact alpha_part_378_44
    · exact alpha_part_378_45
    · exact alpha_part_378_46
    · exact alpha_part_378_47
    · exact alpha_part_378_48
    · exact alpha_part_378_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
