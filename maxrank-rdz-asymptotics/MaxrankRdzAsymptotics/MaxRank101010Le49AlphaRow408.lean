module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized408 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352058430855332519676776 * (r4 col / rDen col % 65536) + 1156159787610831998176376 * (r490 col / rDen col % 65536) + 1106518138238743437688251 * (r988 col / rDen col % 65536))) + (1385702196963004084719160 * (r14 col / rDen col % 65536) + 1412220770233586389314550 * (r500 col / rDen col % 65536) + 1358508683028714464889940 * (r998 col / rDen col % 65536))) + (1148944982992036238506840 * (r24 col / rDen col % 65536) + 1299765990039162936334144 * (r510 col / rDen col % 65536) + 1175493545940500314073464 * (r1008 col / rDen col % 65536))) + (1186388451826872331278610 * (r34 col / rDen col % 65536) + 1242507906891452961915426 * (r520 col / rDen col % 65536) + 1171262872672648193968801 * (r1018 col / rDen col % 65536))) + (1082316874361075323557319 * (r44 col / rDen col % 65536) + 1241113072356722360863889 * (r530 col / rDen col % 65536) + 1162847547125512981537807 * (r1028 col / rDen col % 65536))) + (1101459580020772230659840 * (r54 col / rDen col % 65536) + 1315009290822939543795508 * (r540 col / rDen col % 65536) + 1159937547522291931651264 * (r1038 col / rDen col % 65536))) + (1187118851557362574222345 * (r64 col / rDen col % 65536) + 1229526868312409807749900 * (r550 col / rDen col % 65536) + 1149707896048071633439660 * (r1048 col / rDen col % 65536))) + (1135326124740980385358582 * (r74 col / rDen col % 65536) + 1211644495441396155257077 * (r560 col / rDen col % 65536) + 1206117884261158840993630 * (r1058 col / rDen col % 65536))) + (1070563149605510551188292 * (r84 col / rDen col % 65536) + 1176615188773443470460523 * (r570 col / rDen col % 65536) + 1262602538058076566984844 * (r1068 col / rDen col % 65536))) + (1175721705791051955742169 * (r94 col / rDen col % 65536) + 1439574463140059678738794 * (r580 col / rDen col % 65536) + 1175161513920879326702650 * (r1078 col / rDen col % 65536))) + (1147780752671815797615126 * (r104 col / rDen col % 65536) + 1079005008777190172338896 * (r590 col / rDen col % 65536) + 1294303648181583209474936 * (r1088 col / rDen col % 65536))) + (1186134658529126207132496 * (r114 col / rDen col % 65536) + 1235333912056931256434736 * (r600 col / rDen col % 65536) + 1190508053028738525250544 * (r1098 col / rDen col % 65536))) + (1185159160471612805078975 * (r124 col / rDen col % 65536) + 1129684178695735078101797 * (r610 col / rDen col % 65536) + 1254410541913983545443475 * (r1108 col / rDen col % 65536))) + (1036909489586835615373926 * (r134 col / rDen col % 65536) + 1332506415851615593513426 * (r620 col / rDen col % 65536) + 927399922872182418008227 * (r1118 col / rDen col % 65536))) + (1217675757258622788982396 * (r144 col / rDen col % 65536) + 1198276746042583374989926 * (r630 col / rDen col % 65536) + 1141904025569551755131176 * (r1128 col / rDen col % 65536))) + (1537461583400824937034856 * (r154 col / rDen col % 65536) + 1312745650746504488230966 * (r640 col / rDen col % 65536) + 1306582083504960731366384 * (r1138 col / rDen col % 65536))) + (1265047232358860056867415 * (r164 col / rDen col % 65536) + 1228370433857533584041540 * (r650 col / rDen col % 65536) + 1217946687763711336520060 * (r1148 col / rDen col % 65536))) + (1199193540987081870371824 * (r174 col / rDen col % 65536) + 1229627662062276970839706 * (r660 col / rDen col % 65536) + 1157199252889290868464736 * (r1158 col / rDen col % 65536))) + (1195719447312302186476880 * (r184 col / rDen col % 65536) + 1205047625762148590664796 * (r670 col / rDen col % 65536) + 1222067923055241538277056 * (r1168 col / rDen col % 65536))) + (1204870885567440445944112 * (r194 col / rDen col % 65536) + 1173438753665515064115376 * (r680 col / rDen col % 65536) + 1240504764863813039775376 * (r1178 col / rDen col % 65536))) + (1227391509499417108940098 * (r204 col / rDen col % 65536) + 1172666183009938247327184 * (r690 col / rDen col % 65536) + 1206244444740205635693472 * (r1188 col / rDen col % 65536))) + (1204788895439342514939352 * (r214 col / rDen col % 65536) + 1204923442073696937634714 * (r700 col / rDen col % 65536) + 1531095154799374828387824 * (r1198 col / rDen col % 65536))) + (1192975342652991122605818 * (r224 col / rDen col % 65536) + 1222833962385045599299460 * (r710 col / rDen col % 65536) + 1202764944104916504645498 * (r1208 col / rDen col % 65536))) + (1207570949611089779693269 * (r234 col / rDen col % 65536) + 1205692011941471709670009 * (r720 col / rDen col % 65536) + 1234812662413158026334725 * (r1218 col / rDen col % 65536))) + (1270059922543760229141271 * (r244 col / rDen col % 65536) + 1146732381056889566764633 * (r730 col / rDen col % 65536) + 1192835247737675463453191 * (r1228 col / rDen col % 65536))) + (1295976402383987781357024 * (r254 col / rDen col % 65536) + 1230886666809143607036400 * (r740 col / rDen col % 65536) + 1227962183050259423643538 * (r1238 col / rDen col % 65536))) + (1283014985721392289443254 * (r264 col / rDen col % 65536) + 1169183102292726122957296 * (r750 col / rDen col % 65536) + 1163864327011083106123936 * (r1248 col / rDen col % 65536))) + (1185738015074364817740014 * (r274 col / rDen col % 65536) + 1080006418330338115589802 * (r760 col / rDen col % 65536) + 1230494055066849698712339 * (r1258 col / rDen col % 65536))) + (1150345009342191486443434 * (r284 col / rDen col % 65536) + 1065396942906196472510896 * (r770 col / rDen col % 65536) + 1315951825469592009026016 * (r1268 col / rDen col % 65536))) + (1217902220934368610003912 * (r294 col / rDen col % 65536) + 1200503088471764275234158 * (r780 col / rDen col % 65536) + 1208631610591497209168624 * (r1278 col / rDen col % 65536))) + (1201189892982664663046683 * (r304 col / rDen col % 65536) + 1170769808158651561086042 * (r790 col / rDen col % 65536) + 1255494485125275102746494 * (r1288 col / rDen col % 65536))) + (1118320701272133309277142 * (r314 col / rDen col % 65536) + 1362822914490840747093660 * (r800 col / rDen col % 65536) + 1150799134814630199441960 * (r1298 col / rDen col % 65536))) + (1208663876104171932596372 * (r324 col / rDen col % 65536) + 1209897353034357137859006 * (r810 col / rDen col % 65536) + 1197564318962309135610456 * (r1308 col / rDen col % 65536))) + (1171215257285738301988300 * (r334 col / rDen col % 65536) + 1272366623557335801262336 * (r820 col / rDen col % 65536) + 1173890881641990646356736 * (r1318 col / rDen col % 65536))) + (1221115766389044256575712 * (r344 col / rDen col % 65536) + 1210747914771664614526432 * (r830 col / rDen col % 65536) + 1220559610250454225175552 * (r1328 col / rDen col % 65536))) + (1057443484763207471586320 * (r354 col / rDen col % 65536) + 1087110309968374403108964 * (r840 col / rDen col % 65536) + 1269951533160775117683684 * (r1338 col / rDen col % 65536))) + (1266064618992982010421928 * (r364 col / rDen col % 65536) + 1096596995620592935489789 * (r850 col / rDen col % 65536) + 1143218000174329336851912 * (r1348 col / rDen col % 65536))) + (1208500313088248781030255 * (r374 col / rDen col % 65536) + 1209194580373696160235475 * (r860 col / rDen col % 65536) + 1189960785445905843214285 * (r1358 col / rDen col % 65536))) + (1273877080467452260111309 * (r384 col / rDen col % 65536) + 1291832940394139497217035 * (r870 col / rDen col % 65536) + 1529148213647508969662839 * (r1368 col / rDen col % 65536))) + (1136654726415704520082840 * (r394 col / rDen col % 65536) + 1120307083374721938297232 * (r880 col / rDen col % 65536) + 1664787216979702294445440 * (r1378 col / rDen col % 65536))) + (1182509697233337381330976 * (r404 col / rDen col % 65536) + 1176555204221549526721696 * (r890 col / rDen col % 65536) + 1263192664332817866363316 * (r1388 col / rDen col % 65536))) + (1190542113036931754862652 * (r414 col / rDen col % 65536) + 1222589847607253822135189 * (r900 col / rDen col % 65536) + 1163203785137971015360204 * (r1398 col / rDen col % 65536))) + (1236247949103292430039326 * (r424 col / rDen col % 65536) + 1219731560188309379178076 * (r910 col / rDen col % 65536) + 1334671199610736649313330 * (r1408 col / rDen col % 65536))) + (1362431598422043333743829 * (r434 col / rDen col % 65536) + 1108364911396856651684661 * (r920 col / rDen col % 65536) + 1161609165166418532887081 * (r1418 col / rDen col % 65536))) + (1066193312949719641028954 * (r444 col / rDen col % 65536) + 1261874020675950221883717 * (r930 col / rDen col % 65536) + 1158659371151564817167298 * (r1428 col / rDen col % 65536))) + (1137115826833401641833174 * (r454 col / rDen col % 65536) + 1345953054279099606894667 * (r940 col / rDen col % 65536) + 1087829488282102166056658 * (r1438 col / rDen col % 65536))) + (1225071025977419075824415 * (r464 col / rDen col % 65536) + 1049988148463762265528378 * (r950 col / rDen col % 65536) + 1192534240816561386638598 * (r1448 col / rDen col % 65536))) + (1407403199435895902364952 * (r474 col / rDen col % 65536) + 1314992903241344825003280 * (r960 col / rDen col % 65536) + 1417938952353896134053472 * (r1458 col / rDen col % 65536))) + (934471846477081987379336 * (r484 col / rDen col % 65536) + 1101698743464978415523680 * (r970 col / rDen col % 65536) + 1343943978728588310145216 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178537340286220431255857054 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r4 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r14 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r24 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r34 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r44 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r54 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r64 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r74 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r84 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r94 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r104 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r114 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r124 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r134 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r144 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r154 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r164 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r174 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r184 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r194 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r204 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r214 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r224 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r234 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r244 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r254 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r264 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r274 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r284 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r294 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r304 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r314 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r324 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r334 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r344 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r354 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r364 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r374 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r384 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r394 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r404 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r414 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r424 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r434 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r444 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r454 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r464 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r474 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r484 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_408 (col : Nat) : specialized408 col = jrNat 408 col := by
  rfl

def alphaSpecial408 (b : Nat) : Nat :=
  sumNat (fun j => (specialized408 (20*b+j) - if 408 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_408 (b : Nat) : alphaPart 408 b = alphaSpecial408 b := by
  unfold alphaPart alphaSpecial408
  simp only [specialized_correct_408]

theorem alpha_part_408_0 : alphaPart 408 0 = 4990146581643969440505480 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_1 : alphaPart 408 1 = 6327417850952179325301168 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_2 : alphaPart 408 2 = 5850944473854266957404622 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_3 : alphaPart 408 3 = 7408860881522891007652397 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_4 : alphaPart 408 4 = 6908807540185617158858616 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_5 : alphaPart 408 5 = 4145615803008777749403060 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_6 : alphaPart 408 6 = 5725241407608977671462850 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_7 : alphaPart 408 7 = 7866262215018556253439405 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_8 : alphaPart 408 8 = 6518760694341977544768655 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_9 : alphaPart 408 9 = 6598957818139963911387529 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_10 : alphaPart 408 10 = 7477431846380739711127511 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_11 : alphaPart 408 11 = 7190324836916205193447042 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_12 : alphaPart 408 12 = 5281363358566530578745229 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_13 : alphaPart 408 13 = 4702092245924216373123913 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_14 : alphaPart 408 14 = 4812483062371710408323795 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_15 : alphaPart 408 15 = 5204723974078337851340005 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_16 : alphaPart 408 16 = 5507156744965629332288477 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_17 : alphaPart 408 17 = 6357325400257734838755322 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_18 : alphaPart 408 18 = 7321234992027816105078969 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_19 : alphaPart 408 19 = 6592647886602136674580598 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_20 : alphaPart 408 20 = 4667850111295451859636733 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_21 : alphaPart 408 21 = 5112947519392753237089573 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_22 : alphaPart 408 22 = 6262966524485711114585429 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_23 : alphaPart 408 23 = 6916262161688963567681761 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_24 : alphaPart 408 24 = 6928897646443318797540820 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_25 : alphaPart 408 25 = 7863694836847886377361135 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_26 : alphaPart 408 26 = 5851013271305245083321492 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_27 : alphaPart 408 27 = 6452274279357766969972788 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_28 : alphaPart 408 28 = 6457945807252378461918940 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_29 : alphaPart 408 29 = 4840986931858100768309591 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_30 : alphaPart 408 30 = 6395830367864097422251089 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_31 : alphaPart 408 31 = 6639082898226680313202190 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_32 : alphaPart 408 32 = 6291863656230066653748083 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_33 : alphaPart 408 33 = 5691154253751076721550430 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_34 : alphaPart 408 34 = 7061560496398350963012696 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_35 : alphaPart 408 35 = 4783621956772447033566893 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_36 : alphaPart 408 36 = 3495659569116964561933947 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_37 : alphaPart 408 37 = 8537941316715217700194212 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_38 : alphaPart 408 38 = 7264748238796056121566146 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_39 : alphaPart 408 39 = 6246617262233926862883977 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_40 : alphaPart 408 40 = 7639857741465001715285735 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_41 : alphaPart 408 41 = 6094703659768392891004138 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_42 : alphaPart 408 42 = 3876615987575608268016646 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_43 : alphaPart 408 43 = 5518350571728663351380183 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_44 : alphaPart 408 44 = 5538809048690670431169647 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_45 : alphaPart 408 45 = 5143988585895251970749581 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_46 : alphaPart 408 46 = 7013046549072608491183346 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_47 : alphaPart 408 47 = 4627308079736409247743912 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_48 : alphaPart 408 48 = 5624809664511156041514619 := by
  rw [alpha_special_eq_408]
  decide +kernel
theorem alpha_part_408_49 : alphaPart 408 49 = 6562440848231813112034814 := by
  rw [alpha_special_eq_408]
  decide +kernel

def alphaValues408 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 4990146581643969440505480 else (if b < 2 then 6327417850952179325301168 else 5850944473854266957404622)) else (if b < 4 then 7408860881522891007652397 else (if b < 5 then 6908807540185617158858616 else 4145615803008777749403060))) else (if b < 9 then (if b < 7 then 5725241407608977671462850 else (if b < 8 then 7866262215018556253439405 else 6518760694341977544768655)) else (if b < 10 then 6598957818139963911387529 else (if b < 11 then 7477431846380739711127511 else 7190324836916205193447042)))) else (if b < 18 then (if b < 15 then (if b < 13 then 5281363358566530578745229 else (if b < 14 then 4702092245924216373123913 else 4812483062371710408323795)) else (if b < 16 then 5204723974078337851340005 else (if b < 17 then 5507156744965629332288477 else 6357325400257734838755322))) else (if b < 21 then (if b < 19 then 7321234992027816105078969 else (if b < 20 then 6592647886602136674580598 else 4667850111295451859636733)) else (if b < 23 then (if b < 22 then 5112947519392753237089573 else 6262966524485711114585429) else (if b < 24 then 6916262161688963567681761 else 6928897646443318797540820))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 7863694836847886377361135 else (if b < 27 then 5851013271305245083321492 else 6452274279357766969972788)) else (if b < 29 then 6457945807252378461918940 else (if b < 30 then 4840986931858100768309591 else 6395830367864097422251089))) else (if b < 34 then (if b < 32 then 6639082898226680313202190 else (if b < 33 then 6291863656230066653748083 else 5691154253751076721550430)) else (if b < 35 then 7061560496398350963012696 else (if b < 36 then 4783621956772447033566893 else 3495659569116964561933947)))) else (if b < 43 then (if b < 40 then (if b < 38 then 8537941316715217700194212 else (if b < 39 then 7264748238796056121566146 else 6246617262233926862883977)) else (if b < 41 then 7639857741465001715285735 else (if b < 42 then 6094703659768392891004138 else 3876615987575608268016646))) else (if b < 46 then (if b < 44 then 5518350571728663351380183 else (if b < 45 then 5538809048690670431169647 else 5143988585895251970749581)) else (if b < 48 then (if b < 47 then 7013046549072608491183346 else 4627308079736409247743912) else (if b < 49 then 5624809664511156041514619 else 6562440848231813112034814))))))

theorem alpha_row_408 : alphaRow 408 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 408 380000000000000000000000000 alphaValues408
  · intro b
    fin_cases b
    · exact alpha_part_408_0
    · exact alpha_part_408_1
    · exact alpha_part_408_2
    · exact alpha_part_408_3
    · exact alpha_part_408_4
    · exact alpha_part_408_5
    · exact alpha_part_408_6
    · exact alpha_part_408_7
    · exact alpha_part_408_8
    · exact alpha_part_408_9
    · exact alpha_part_408_10
    · exact alpha_part_408_11
    · exact alpha_part_408_12
    · exact alpha_part_408_13
    · exact alpha_part_408_14
    · exact alpha_part_408_15
    · exact alpha_part_408_16
    · exact alpha_part_408_17
    · exact alpha_part_408_18
    · exact alpha_part_408_19
    · exact alpha_part_408_20
    · exact alpha_part_408_21
    · exact alpha_part_408_22
    · exact alpha_part_408_23
    · exact alpha_part_408_24
    · exact alpha_part_408_25
    · exact alpha_part_408_26
    · exact alpha_part_408_27
    · exact alpha_part_408_28
    · exact alpha_part_408_29
    · exact alpha_part_408_30
    · exact alpha_part_408_31
    · exact alpha_part_408_32
    · exact alpha_part_408_33
    · exact alpha_part_408_34
    · exact alpha_part_408_35
    · exact alpha_part_408_36
    · exact alpha_part_408_37
    · exact alpha_part_408_38
    · exact alpha_part_408_39
    · exact alpha_part_408_40
    · exact alpha_part_408_41
    · exact alpha_part_408_42
    · exact alpha_part_408_43
    · exact alpha_part_408_44
    · exact alpha_part_408_45
    · exact alpha_part_408_46
    · exact alpha_part_408_47
    · exact alpha_part_408_48
    · exact alpha_part_408_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
