module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized908 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352058430855332519676776 * (r9 col / rDen col % 65536) + 1207170145446433726613696 * (r490 col / rDen col % 65536) + 1205518428268554597672696 * (r988 col / rDen col % 65536))) + (1385702196963004084719160 * (r19 col / rDen col % 65536) + 1473817233458485832711680 * (r500 col / rDen col % 65536) + 1403830887625082232325120 * (r998 col / rDen col % 65536))) + (1148944982992036238506840 * (r29 col / rDen col % 65536) + 1246318881174355429413864 * (r510 col / rDen col % 65536) + 1195163900611880537225359 * (r1008 col / rDen col % 65536))) + (1186388451826872331278610 * (r39 col / rDen col % 65536) + 1177145773129714693619438 * (r520 col / rDen col % 65536) + 1244567743676957131547239 * (r1018 col / rDen col % 65536))) + (1082316874361075323557319 * (r49 col / rDen col % 65536) + 1143398997379824039695757 * (r530 col / rDen col % 65536) + 1302731985505035481931923 * (r1028 col / rDen col % 65536))) + (1101459580020772230659840 * (r59 col / rDen col % 65536) + 1249667195524165800468620 * (r540 col / rDen col % 65536) + 1190111865039618783831872 * (r1038 col / rDen col % 65536))) + (1187118851557362574222345 * (r69 col / rDen col % 65536) + 1175344735893183281120846 * (r550 col / rDen col % 65536) + 1305454985594076922071646 * (r1048 col / rDen col % 65536))) + (1135326124740980385358582 * (r79 col / rDen col % 65536) + 1326038633024642796670852 * (r560 col / rDen col % 65536) + 1087967959953438546307480 * (r1058 col / rDen col % 65536))) + (1070563149605510551188292 * (r89 col / rDen col % 65536) + 1238448835065201001711024 * (r570 col / rDen col % 65536) + 1159880086161418226001088 * (r1068 col / rDen col % 65536))) + (1175721705791051955742169 * (r99 col / rDen col % 65536) + 1127950168162635637681792 * (r580 col / rDen col % 65536) + 1220779722623055919694464 * (r1078 col / rDen col % 65536))) + (1147780752671815797615126 * (r109 col / rDen col % 65536) + 1435322246559028210921836 * (r590 col / rDen col % 65536) + 1060148766860431232458706 * (r1088 col / rDen col % 65536))) + (1186134658529126207132496 * (r119 col / rDen col % 65536) + 1190797469261806243402476 * (r600 col / rDen col % 65536) + 1221569054869694624980316 * (r1098 col / rDen col % 65536))) + (1185159160471612805078975 * (r129 col / rDen col % 65536) + 1200997428427577546201514 * (r610 col / rDen col % 65536) + 1213476718198276585766598 * (r1108 col / rDen col % 65536))) + (1036909489586835615373926 * (r139 col / rDen col % 65536) + 1250976241057888776702176 * (r620 col / rDen col % 65536) + 1113131795587510961637072 * (r1118 col / rDen col % 65536))) + (1217675757258622788982396 * (r149 col / rDen col % 65536) + 1199115865135987008640865 * (r630 col / rDen col % 65536) + 1147185167321170460358556 * (r1128 col / rDen col % 65536))) + (1537461583400824937034856 * (r159 col / rDen col % 65536) + 1167119626490592808225861 * (r640 col / rDen col % 65536) + 1169601573143979817780488 * (r1138 col / rDen col % 65536))) + (1265047232358860056867415 * (r169 col / rDen col % 65536) + 1386450930145746168405160 * (r650 col / rDen col % 65536) + 1291284389203471815000280 * (r1148 col / rDen col % 65536))) + (1199193540987081870371824 * (r179 col / rDen col % 65536) + 1199328475750874618432600 * (r660 col / rDen col % 65536) + 1232906180252091320132224 * (r1158 col / rDen col % 65536))) + (1195719447312302186476880 * (r189 col / rDen col % 65536) + 1193036800373179736100323 * (r670 col / rDen col % 65536) + 1262769217439481493749104 * (r1168 col / rDen col % 65536))) + (1204870885567440445944112 * (r199 col / rDen col % 65536) + 1248184360340371362612172 * (r680 col / rDen col % 65536) + 1173990744680038360387972 * (r1178 col / rDen col % 65536))) + (1227391509499417108940098 * (r209 col / rDen col % 65536) + 1222288793262577828831629 * (r690 col / rDen col % 65536) + 1209914002209447510273562 * (r1188 col / rDen col % 65536))) + (1204788895439342514939352 * (r219 col / rDen col % 65536) + 1207140288929508103641583 * (r700 col / rDen col % 65536) + 1352651199815376744718248 * (r1198 col / rDen col % 65536))) + (1192975342652991122605818 * (r229 col / rDen col % 65536) + 1256517465118983086915194 * (r710 col / rDen col % 65536) + 1187844197999529647957545 * (r1208 col / rDen col % 65536))) + (1207570949611089779693269 * (r239 col / rDen col % 65536) + 1204895404400964811952641 * (r720 col / rDen col % 65536) + 1241189558090781903235821 * (r1218 col / rDen col % 65536))) + (1270059922543760229141271 * (r249 col / rDen col % 65536) + 971369652298299254787175 * (r730 col / rDen col % 65536) + 1147465725533026549396281 * (r1228 col / rDen col % 65536))) + (1295976402383987781357024 * (r259 col / rDen col % 65536) + 1348829921309664522625840 * (r740 col / rDen col % 65536) + 1330199161321925419273258 * (r1238 col / rDen col % 65536))) + (1283014985721392289443254 * (r269 col / rDen col % 65536) + 1144285360301958055365706 * (r750 col / rDen col % 65536) + 1135634515559723824617116 * (r1248 col / rDen col % 65536))) + (1185738015074364817740014 * (r279 col / rDen col % 65536) + 1088077693193289488329728 * (r760 col / rDen col % 65536) + 1229143729554091237489152 * (r1258 col / rDen col % 65536))) + (1150345009342191486443434 * (r289 col / rDen col % 65536) + 1394579392353432871315687 * (r770 col / rDen col % 65536) + 1070488448553042849653718 * (r1268 col / rDen col % 65536))) + (1217902220934368610003912 * (r299 col / rDen col % 65536) + 1151928355816666931720343 * (r780 col / rDen col % 65536) + 1206934877738346727737464 * (r1278 col / rDen col % 65536))) + (1201189892982664663046683 * (r309 col / rDen col % 65536) + 1254854518153726852302868 * (r790 col / rDen col % 65536) + 1152870741581271040740892 * (r1288 col / rDen col % 65536))) + (1118320701272133309277142 * (r319 col / rDen col % 65536) + 1249260975173707919475888 * (r800 col / rDen col % 65536) + 1193691296341611225120288 * (r1298 col / rDen col % 65536))) + (1208663876104171932596372 * (r329 col / rDen col % 65536) + 1209194948516859326919117 * (r810 col / rDen col % 65536) + 1205778518517048576542532 * (r1308 col / rDen col % 65536))) + (1171215257285738301988300 * (r339 col / rDen col % 65536) + 1215211557377160738745760 * (r820 col / rDen col % 65536) + 1205454545309507725604320 * (r1318 col / rDen col % 65536))) + (1221115766389044256575712 * (r349 col / rDen col % 65536) + 1229183857444839297789281 * (r830 col / rDen col % 65536) + 1338270200943613856268256 * (r1328 col / rDen col % 65536))) + (1057443484763207471586320 * (r359 col / rDen col % 65536) + 1037610062148977579961436 * (r840 col / rDen col % 65536) + 1294749590096726378735836 * (r1338 col / rDen col % 65536))) + (1266064618992982010421928 * (r369 col / rDen col % 65536) + 1032975172338469341232288 * (r850 col / rDen col % 65536) + 1106001806431337867280640 * (r1348 col / rDen col % 65536))) + (1208500313088248781030255 * (r379 col / rDen col % 65536) + 1209443788182080000759604 * (r860 col / rDen col % 65536) + 1172375500237159157774924 * (r1358 col / rDen col % 65536))) + (1273877080467452260111309 * (r389 col / rDen col % 65536) + 1219756277139139317476518 * (r870 col / rDen col % 65536) + 1250757630976086743758270 * (r1368 col / rDen col % 65536))) + (1136654726415704520082840 * (r399 col / rDen col % 65536) + 1185420349208336866718674 * (r880 col / rDen col % 65536) + 1329839714799589453133488 * (r1378 col / rDen col % 65536))) + (1182509697233337381330976 * (r409 col / rDen col % 65536) + 1234304452838951923033216 * (r890 col / rDen col % 65536) + 1166380494738333631517456 * (r1388 col / rDen col % 65536))) + (1190542113036931754862652 * (r419 col / rDen col % 65536) + 1238511630708182787832526 * (r900 col / rDen col % 65536) + 1109926939081780048016776 * (r1398 col / rDen col % 65536))) + (1236247949103292430039326 * (r429 col / rDen col % 65536) + 1218014573235114506093176 * (r910 col / rDen col % 65536) + 1314690784996329882782596 * (r1408 col / rDen col % 65536))) + (1362431598422043333743829 * (r439 col / rDen col % 65536) + 1184182660162255416012704 * (r920 col / rDen col % 65536) + 1197283487156477883109920 * (r1418 col / rDen col % 65536))) + (1066193312949719641028954 * (r449 col / rDen col % 65536) + 1090336429088771893479681 * (r930 col / rDen col % 65536) + 1321508822769552416935386 * (r1428 col / rDen col % 65536))) + (1137115826833401641833174 * (r459 col / rDen col % 65536) + 1250101451294719952388235 * (r940 col / rDen col % 65536) + 1172537302040237542771794 * (r1438 col / rDen col % 65536))) + (1225071025977419075824415 * (r469 col / rDen col % 65536) + 1289772905435623396972476 * (r950 col / rDen col % 65536) + 1217263750881855670465476 * (r1448 col / rDen col % 65536))) + (1407403199435895902364952 * (r479 col / rDen col % 65536) + 1265235183430657579563668 * (r960 col / rDen col % 65536) + 1319887638600465829867384 * (r1458 col / rDen col % 65536))) + (934471846477081987379336 * (r489 col / rDen col % 65536) + 1227295736470217246733482 * (r970 col / rDen col % 65536) + 1185794792956246598925236 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 178078157441872517914112374 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r9 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r19 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r29 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r39 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r49 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r59 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r69 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r79 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r89 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r99 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r109 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r119 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r129 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r139 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r149 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r159 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r169 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r179 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r189 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r199 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r209 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r219 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r229 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r239 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r249 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r259 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r269 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r279 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r289 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r299 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r309 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r319 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r329 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r339 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r349 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r359 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r369 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r379 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r389 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r399 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r409 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r419 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r429 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r439 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r449 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r459 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r469 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r479 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r489 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_908 (col : Nat) : specialized908 col = jrNat 908 col := by
  rfl

def alphaSpecial908 (b : Nat) : Nat :=
  sumNat (fun j => (specialized908 (20*b+j) - if 908 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_908 (b : Nat) : alphaPart 908 b = alphaSpecial908 b := by
  unfold alphaPart alphaSpecial908
  simp only [specialized_correct_908]

theorem alpha_part_908_0 : alphaPart 908 0 = 5315419260708980361314035 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_1 : alphaPart 908 1 = 4538731751593530957334978 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_2 : alphaPart 908 2 = 3459747748835018863856679 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_3 : alphaPart 908 3 = 3629070608571636066328386 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_4 : alphaPart 908 4 = 6653495956470699903755582 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_5 : alphaPart 908 5 = 5675279732325062474250302 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_6 : alphaPart 908 6 = 4879829241487272257418962 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_7 : alphaPart 908 7 = 3899729713130634263872085 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_8 : alphaPart 908 8 = 4877068005733793098735090 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_9 : alphaPart 908 9 = 5986542956247775066553815 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_10 : alphaPart 908 10 = 5632982755820788551227412 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_11 : alphaPart 908 11 = 3395532037128161989752884 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_12 : alphaPart 908 12 = 4054975699554635536856315 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_13 : alphaPart 908 13 = 6132504283259780256208408 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_14 : alphaPart 908 14 = 5972655922970463359139944 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_15 : alphaPart 908 15 = 4740254286907899167306468 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_16 : alphaPart 908 16 = 5082480062933551244780790 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_17 : alphaPart 908 17 = 5544499707092417078367281 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_18 : alphaPart 908 18 = 7125064408917051839380120 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_19 : alphaPart 908 19 = 3685480228134274485425085 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_20 : alphaPart 908 20 = 5024256109506493716474054 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_21 : alphaPart 908 21 = 5769656604589872156297490 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_22 : alphaPart 908 22 = 5364289520839845449336878 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_23 : alphaPart 908 23 = 5379047091180127672517513 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_24 : alphaPart 908 24 = 5793421518268301046967009 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_25 : alphaPart 908 25 = 6278471153825065180464926 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_26 : alphaPart 908 26 = 2789055568452304549287139 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_27 : alphaPart 908 27 = 5256167870446762122427631 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_28 : alphaPart 908 28 = 5607448975484470176765714 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_29 : alphaPart 908 29 = 4516691143678591699557021 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_30 : alphaPart 908 30 = 6218543500200847950568297 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_31 : alphaPart 908 31 = 5069406966178428764645021 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_32 : alphaPart 908 32 = 5174749351191859716881668 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_33 : alphaPart 908 33 = 5160835902698376231957234 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_34 : alphaPart 908 34 = 6658264957063597167221314 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_35 : alphaPart 908 35 = 5064548689019906469139343 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_36 : alphaPart 908 36 = 4536883662021860365570184 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_37 : alphaPart 908 37 = 5553817476941700594820349 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_38 : alphaPart 908 38 = 5229985057674596352119633 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_39 : alphaPart 908 39 = 4496731082102835660182245 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_40 : alphaPart 908 40 = 4060265931469608907023469 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_41 : alphaPart 908 41 = 3953418649298388853084455 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_42 : alphaPart 908 42 = 5405431648960963934769430 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_43 : alphaPart 908 43 = 3798402034830957242214671 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_44 : alphaPart 908 44 = 5741816699093737983685401 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_45 : alphaPart 908 45 = 5938431592591076186232984 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_46 : alphaPart 908 46 = 7878622348153678297054218 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_47 : alphaPart 908 47 = 5193494497789710727727635 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_48 : alphaPart 908 48 = 5042942305905558386967328 := by
  rw [alpha_special_eq_908]
  decide +kernel
theorem alpha_part_908_49 : alphaPart 908 49 = 6611519275796272252073438 := by
  rw [alpha_special_eq_908]
  decide +kernel

def alphaValues908 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 5315419260708980361314035 else (if b < 2 then 4538731751593530957334978 else 3459747748835018863856679)) else (if b < 4 then 3629070608571636066328386 else (if b < 5 then 6653495956470699903755582 else 5675279732325062474250302))) else (if b < 9 then (if b < 7 then 4879829241487272257418962 else (if b < 8 then 3899729713130634263872085 else 4877068005733793098735090)) else (if b < 10 then 5986542956247775066553815 else (if b < 11 then 5632982755820788551227412 else 3395532037128161989752884)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4054975699554635536856315 else (if b < 14 then 6132504283259780256208408 else 5972655922970463359139944)) else (if b < 16 then 4740254286907899167306468 else (if b < 17 then 5082480062933551244780790 else 5544499707092417078367281))) else (if b < 21 then (if b < 19 then 7125064408917051839380120 else (if b < 20 then 3685480228134274485425085 else 5024256109506493716474054)) else (if b < 23 then (if b < 22 then 5769656604589872156297490 else 5364289520839845449336878) else (if b < 24 then 5379047091180127672517513 else 5793421518268301046967009))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 6278471153825065180464926 else (if b < 27 then 2789055568452304549287139 else 5256167870446762122427631)) else (if b < 29 then 5607448975484470176765714 else (if b < 30 then 4516691143678591699557021 else 6218543500200847950568297))) else (if b < 34 then (if b < 32 then 5069406966178428764645021 else (if b < 33 then 5174749351191859716881668 else 5160835902698376231957234)) else (if b < 35 then 6658264957063597167221314 else (if b < 36 then 5064548689019906469139343 else 4536883662021860365570184)))) else (if b < 43 then (if b < 40 then (if b < 38 then 5553817476941700594820349 else (if b < 39 then 5229985057674596352119633 else 4496731082102835660182245)) else (if b < 41 then 4060265931469608907023469 else (if b < 42 then 3953418649298388853084455 else 5405431648960963934769430))) else (if b < 46 then (if b < 44 then 3798402034830957242214671 else (if b < 45 then 5741816699093737983685401 else 5938431592591076186232984)) else (if b < 48 then (if b < 47 then 7878622348153678297054218 else 5193494497789710727727635) else (if b < 49 then 5042942305905558386967328 else 6611519275796272252073438))))))

theorem alpha_row_908 : alphaRow 908 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 908 380000000000000000000000000 alphaValues908
  · intro b
    fin_cases b
    · exact alpha_part_908_0
    · exact alpha_part_908_1
    · exact alpha_part_908_2
    · exact alpha_part_908_3
    · exact alpha_part_908_4
    · exact alpha_part_908_5
    · exact alpha_part_908_6
    · exact alpha_part_908_7
    · exact alpha_part_908_8
    · exact alpha_part_908_9
    · exact alpha_part_908_10
    · exact alpha_part_908_11
    · exact alpha_part_908_12
    · exact alpha_part_908_13
    · exact alpha_part_908_14
    · exact alpha_part_908_15
    · exact alpha_part_908_16
    · exact alpha_part_908_17
    · exact alpha_part_908_18
    · exact alpha_part_908_19
    · exact alpha_part_908_20
    · exact alpha_part_908_21
    · exact alpha_part_908_22
    · exact alpha_part_908_23
    · exact alpha_part_908_24
    · exact alpha_part_908_25
    · exact alpha_part_908_26
    · exact alpha_part_908_27
    · exact alpha_part_908_28
    · exact alpha_part_908_29
    · exact alpha_part_908_30
    · exact alpha_part_908_31
    · exact alpha_part_908_32
    · exact alpha_part_908_33
    · exact alpha_part_908_34
    · exact alpha_part_908_35
    · exact alpha_part_908_36
    · exact alpha_part_908_37
    · exact alpha_part_908_38
    · exact alpha_part_908_39
    · exact alpha_part_908_40
    · exact alpha_part_908_41
    · exact alpha_part_908_42
    · exact alpha_part_908_43
    · exact alpha_part_908_44
    · exact alpha_part_908_45
    · exact alpha_part_908_46
    · exact alpha_part_908_47
    · exact alpha_part_908_48
    · exact alpha_part_908_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
