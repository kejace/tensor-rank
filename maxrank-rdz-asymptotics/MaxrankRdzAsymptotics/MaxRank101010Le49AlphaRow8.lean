module

public import MaxrankRdzAsymptotics.MaxRank101010Le49AlphaAggregate
import Mathlib.Tactic

@[expose] public section
namespace MaxrankRdzAsymptotics.Cert101010

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def specialized8 (col : Nat) : Int :=
  ((((((((((((((((((((((((((((((((((((((((((((((((((0 + (1352058430855332519676776 * (r0 col / rDen col % 65536) + 1282064526254560773850896 * (r490 col / rDen col % 65536) + 1350872543319142277931146 * (r988 col / rDen col % 65536))) + (1385702196963004084719160 * (r10 col / rDen col % 65536) + 1090793913461962923839616 * (r500 col / rDen col % 65536) + 1122005270289229225398016 * (r998 col / rDen col % 65536))) + (1148944982992036238506840 * (r20 col / rDen col % 65536) + 1261940895250334199166784 * (r510 col / rDen col % 65536) + 1189414467872065241699704 * (r1008 col / rDen col % 65536))) + (1186388451826872331278610 * (r30 col / rDen col % 65536) + 1130250420096808856780332 * (r520 col / rDen col % 65536) + 1297161770324095582378870 * (r1018 col / rDen col % 65536))) + (1082316874361075323557319 * (r40 col / rDen col % 65536) + 1285522143943220070662816 * (r530 col / rDen col % 65536) + 1099272897932938385301856 * (r1028 col / rDen col % 65536))) + (1101459580020772230659840 * (r50 col / rDen col % 65536) + 1360476984391573866033508 * (r540 col / rDen col % 65536) + 1138941027342654545443264 * (r1038 col / rDen col % 65536))) + (1187118851557362574222345 * (r60 col / rDen col % 65536) + 1235671648858035611711453 * (r550 col / rDen col % 65536) + 1132044662004877521610933 * (r1048 col / rDen col % 65536))) + (1135326124740980385358582 * (r70 col / rDen col % 65536) + 1132348001282990904185248 * (r560 col / rDen col % 65536) + 1288017839806216984329664 * (r1058 col / rDen col % 65536))) + (1070563149605510551188292 * (r80 col / rDen col % 65536) + 1302731885166516460525234 * (r570 col / rDen col % 65536) + 1053088510412422140408328 * (r1068 col / rDen col % 65536))) + (1175721705791051955742169 * (r90 col / rDen col % 65536) + 1434747434952969169771544 * (r580 col / rDen col % 65536) + 1175868135268441257373400 * (r1078 col / rDen col % 65536))) + (1147780752671815797615126 * (r100 col / rDen col % 65536) + 1238289447879712313765236 * (r590 col / rDen col % 65536) + 1189629428190033812433406 * (r1088 col / rDen col % 65536))) + (1186134658529126207132496 * (r110 col / rDen col % 65536) + 1175747918968598472189436 * (r600 col / rDen col % 65536) + 1232065046018185177804204 * (r1098 col / rDen col % 65536))) + (1185159160471612805078975 * (r120 col / rDen col % 65536) + 1302211946451037861698823 * (r610 col / rDen col % 65536) + 1155379558780892575759969 * (r1108 col / rDen col % 65536))) + (1036909489586835615373926 * (r130 col / rDen col % 65536) + 1126915303720769213289176 * (r620 col / rDen col % 65536) + 1395751945498132387170084 * (r1118 col / rDen col % 65536))) + (1217675757258622788982396 * (r140 col / rDen col % 65536) + 1208945550679401940069354 * (r630 col / rDen col % 65536) + 1209050000497646242006936 * (r1128 col / rDen col % 65536))) + (1537461583400824937034856 * (r150 col / rDen col % 65536) + 1119615816911725570832776 * (r640 col / rDen col % 65536) + 1124917965846090321266496 * (r1138 col / rDen col % 65536))) + (1265047232358860056867415 * (r160 col / rDen col % 65536) + 1282055170849265489865416 * (r650 col / rDen col % 65536) + 1242852449738253379858616 * (r1148 col / rDen col % 65536))) + (1199193540987081870371824 * (r170 col / rDen col % 65536) + 1176182354662360769519488 * (r660 col / rDen col % 65536) + 1290740132951978134374400 * (r1158 col / rDen col % 65536))) + (1195719447312302186476880 * (r180 col / rDen col % 65536) + 1173931928492809596367330 * (r670 col / rDen col % 65536) + 1327510231432599780832672 * (r1168 col / rDen col % 65536))) + (1204870885567440445944112 * (r190 col / rDen col % 65536) + 1207972958197476513017560 * (r680 col / rDen col % 65536) + 1209773744280068437890760 * (r1178 col / rDen col % 65536))) + (1227391509499417108940098 * (r200 col / rDen col % 65536) + 959777955261409682322769 * (r690 col / rDen col % 65536) + 1190501508561093140558242 * (r1188 col / rDen col % 65536))) + (1204788895439342514939352 * (r210 col / rDen col % 65536) + 1210443181355917812659446 * (r700 col / rDen col % 65536) + 1086786561529579613150096 * (r1198 col / rDen col % 65536))) + (1192975342652991122605818 * (r220 col / rDen col % 65536) + 1288712160610751095847810 * (r710 col / rDen col % 65536) + 1173582947286760922374173 * (r1208 col / rDen col % 65536))) + (1207570949611089779693269 * (r230 col / rDen col % 65536) + 1210008791197117934410006 * (r720 col / rDen col % 65536) + 1200256560974461603363166 * (r1218 col / rDen col % 65536))) + (1270059922543760229141271 * (r240 col / rDen col % 65536) + 1110535372755460201724080 * (r730 col / rDen col % 65536) + 1183470424416898334546256 * (r1228 col / rDen col % 65536))) + (1295976402383987781357024 * (r250 col / rDen col % 65536) + 1111030044084513559236400 * (r740 col / rDen col % 65536) + 1124066636118754746618538 * (r1238 col / rDen col % 65536))) + (1283014985721392289443254 * (r260 col / rDen col % 65536) + 1159421748881915233945840 * (r750 col / rDen col % 65536) + 1152796609850247772850848 * (r1248 col / rDen col % 65536))) + (1185738015074364817740014 * (r270 col / rDen col % 65536) + 1222334789873822701477076 * (r760 col / rDen col % 65536) + 1206682496849854989569126 * (r1258 col / rDen col % 65536))) + (1150345009342191486443434 * (r280 col / rDen col % 65536) + 1218899557513277312036893 * (r770 col / rDen col % 65536) + 1201488644913506018892050 * (r1268 col / rDen col % 65536))) + (1217902220934368610003912 * (r290 col / rDen col % 65536) + 1025460430072967982925943 * (r780 col / rDen col % 65536) + 1202517307681857458175864 * (r1278 col / rDen col % 65536))) + (1201189892982664663046683 * (r300 col / rDen col % 65536) + 1219077952604653494018983 * (r790 col / rDen col % 65536) + 1196535339913219746075037 * (r1288 col / rDen col % 65536))) + (1118320701272133309277142 * (r310 col / rDen col % 65536) + 1365426911619871539144869 * (r800 col / rDen col % 65536) + 1149815609294145071452094 * (r1298 col / rDen col % 65536))) + (1208663876104171932596372 * (r320 col / rDen col % 65536) + 1211042317267265044065186 * (r810 col / rDen col % 65536) + 1184174648967520100823336 * (r1308 col / rDen col % 65536))) + (1171215257285738301988300 * (r330 col / rDen col % 65536) + 1068158005604374323554492 * (r820 col / rDen col % 65536) + 1286664299045739399206932 * (r1318 col / rDen col % 65536))) + (1221115766389044256575712 * (r340 col / rDen col % 65536) + 1209674430234707758684623 * (r830 col / rDen col % 65536) + 1213705580533328560134688 * (r1328 col / rDen col % 65536))) + (1057443484763207471586320 * (r350 col / rDen col % 65536) + 1148468866411506684352952 * (r840 col / rDen col % 65536) + 1239212839048857148830392 * (r1338 col / rDen col % 65536))) + (1266064618992982010421928 * (r360 col / rDen col % 65536) + 1270703296369478985826627 * (r850 col / rDen col % 65536) + 1245063145224843932449848 * (r1348 col / rDen col % 65536))) + (1208500313088248781030255 * (r370 col / rDen col % 65536) + 1210395577153540409402451 * (r860 col / rDen col % 65536) + 1105212755095999046394701 * (r1358 col / rDen col % 65536))) + (1273877080467452260111309 * (r380 col / rDen col % 65536) + 1223100024416649276680899 * (r870 col / rDen col % 65536) + 1263672598329648329942287 * (r1368 col / rDen col % 65536))) + (1136654726415704520082840 * (r390 col / rDen col % 65536) + 1184958651582609597170008 * (r880 col / rDen col % 65536) + 1332214721866429001016384 * (r1378 col / rDen col % 65536))) + (1182509697233337381330976 * (r400 col / rDen col % 65536) + 1183190762861401999198096 * (r890 col / rDen col % 65536) + 1252068661098566981436866 * (r1388 col / rDen col % 65536))) + (1190542113036931754862652 * (r410 col / rDen col % 65536) + 1198482765803581106542996 * (r900 col / rDen col % 65536) + 1243869956632502783170096 * (r1398 col / rDen col % 65536))) + (1236247949103292430039326 * (r420 col / rDen col % 65536) + 1190131017214601744209876 * (r910 col / rDen col % 65536) + 990212483529206922609718 * (r1408 col / rDen col % 65536))) + (1362431598422043333743829 * (r430 col / rDen col % 65536) + 1151684280159345829595066 * (r920 col / rDen col % 65536) + 1181992111571501361106146 * (r1418 col / rDen col % 65536))) + (1066193312949719641028954 * (r440 col / rDen col % 65536) + 1296673004281764050579395 * (r930 col / rDen col % 65536) + 1125622907571568364360974 * (r1428 col / rDen col % 65536))) + (1137115826833401641833174 * (r450 col / rDen col % 65536) + 1324254829896452934018340 * (r940 col / rDen col % 65536) + 1107005058566377905924504 * (r1438 col / rDen col % 65536))) + (1225071025977419075824415 * (r460 col / rDen col % 65536) + 987564245515511639533316 * (r950 col / rDen col % 65536) + 1186096331435795899278716 * (r1448 col / rDen col % 65536))) + (1407403199435895902364952 * (r470 col / rDen col % 65536) + 1106558353372302047945262 * (r960 col / rDen col % 65536) + 1007203060033627604337940 * (r1458 col / rDen col % 65536))) + (934471846477081987379336 * (r480 col / rDen col % 65536) + 1326253280058643639410726 * (r970 col / rDen col % 65536) + 1061189461490326378301676 * (r1468 col / rDen col % 65536))) : Nat) - 32768 * 176081226147037626047105730 -
    1208925819614629174706176 * ((((((((((((((((((((((((((((((((((((((((((((((((((0 + ((r0 col / rDen col % 65536) + (r490 col / rDen col % 65536) + (r988 col / rDen col % 65536))) + ((r10 col / rDen col % 65536) + (r500 col / rDen col % 65536) + (r998 col / rDen col % 65536))) + ((r20 col / rDen col % 65536) + (r510 col / rDen col % 65536) + (r1008 col / rDen col % 65536))) + ((r30 col / rDen col % 65536) + (r520 col / rDen col % 65536) + (r1018 col / rDen col % 65536))) + ((r40 col / rDen col % 65536) + (r530 col / rDen col % 65536) + (r1028 col / rDen col % 65536))) + ((r50 col / rDen col % 65536) + (r540 col / rDen col % 65536) + (r1038 col / rDen col % 65536))) + ((r60 col / rDen col % 65536) + (r550 col / rDen col % 65536) + (r1048 col / rDen col % 65536))) + ((r70 col / rDen col % 65536) + (r560 col / rDen col % 65536) + (r1058 col / rDen col % 65536))) + ((r80 col / rDen col % 65536) + (r570 col / rDen col % 65536) + (r1068 col / rDen col % 65536))) + ((r90 col / rDen col % 65536) + (r580 col / rDen col % 65536) + (r1078 col / rDen col % 65536))) + ((r100 col / rDen col % 65536) + (r590 col / rDen col % 65536) + (r1088 col / rDen col % 65536))) + ((r110 col / rDen col % 65536) + (r600 col / rDen col % 65536) + (r1098 col / rDen col % 65536))) + ((r120 col / rDen col % 65536) + (r610 col / rDen col % 65536) + (r1108 col / rDen col % 65536))) + ((r130 col / rDen col % 65536) + (r620 col / rDen col % 65536) + (r1118 col / rDen col % 65536))) + ((r140 col / rDen col % 65536) + (r630 col / rDen col % 65536) + (r1128 col / rDen col % 65536))) + ((r150 col / rDen col % 65536) + (r640 col / rDen col % 65536) + (r1138 col / rDen col % 65536))) + ((r160 col / rDen col % 65536) + (r650 col / rDen col % 65536) + (r1148 col / rDen col % 65536))) + ((r170 col / rDen col % 65536) + (r660 col / rDen col % 65536) + (r1158 col / rDen col % 65536))) + ((r180 col / rDen col % 65536) + (r670 col / rDen col % 65536) + (r1168 col / rDen col % 65536))) + ((r190 col / rDen col % 65536) + (r680 col / rDen col % 65536) + (r1178 col / rDen col % 65536))) + ((r200 col / rDen col % 65536) + (r690 col / rDen col % 65536) + (r1188 col / rDen col % 65536))) + ((r210 col / rDen col % 65536) + (r700 col / rDen col % 65536) + (r1198 col / rDen col % 65536))) + ((r220 col / rDen col % 65536) + (r710 col / rDen col % 65536) + (r1208 col / rDen col % 65536))) + ((r230 col / rDen col % 65536) + (r720 col / rDen col % 65536) + (r1218 col / rDen col % 65536))) + ((r240 col / rDen col % 65536) + (r730 col / rDen col % 65536) + (r1228 col / rDen col % 65536))) + ((r250 col / rDen col % 65536) + (r740 col / rDen col % 65536) + (r1238 col / rDen col % 65536))) + ((r260 col / rDen col % 65536) + (r750 col / rDen col % 65536) + (r1248 col / rDen col % 65536))) + ((r270 col / rDen col % 65536) + (r760 col / rDen col % 65536) + (r1258 col / rDen col % 65536))) + ((r280 col / rDen col % 65536) + (r770 col / rDen col % 65536) + (r1268 col / rDen col % 65536))) + ((r290 col / rDen col % 65536) + (r780 col / rDen col % 65536) + (r1278 col / rDen col % 65536))) + ((r300 col / rDen col % 65536) + (r790 col / rDen col % 65536) + (r1288 col / rDen col % 65536))) + ((r310 col / rDen col % 65536) + (r800 col / rDen col % 65536) + (r1298 col / rDen col % 65536))) + ((r320 col / rDen col % 65536) + (r810 col / rDen col % 65536) + (r1308 col / rDen col % 65536))) + ((r330 col / rDen col % 65536) + (r820 col / rDen col % 65536) + (r1318 col / rDen col % 65536))) + ((r340 col / rDen col % 65536) + (r830 col / rDen col % 65536) + (r1328 col / rDen col % 65536))) + ((r350 col / rDen col % 65536) + (r840 col / rDen col % 65536) + (r1338 col / rDen col % 65536))) + ((r360 col / rDen col % 65536) + (r850 col / rDen col % 65536) + (r1348 col / rDen col % 65536))) + ((r370 col / rDen col % 65536) + (r860 col / rDen col % 65536) + (r1358 col / rDen col % 65536))) + ((r380 col / rDen col % 65536) + (r870 col / rDen col % 65536) + (r1368 col / rDen col % 65536))) + ((r390 col / rDen col % 65536) + (r880 col / rDen col % 65536) + (r1378 col / rDen col % 65536))) + ((r400 col / rDen col % 65536) + (r890 col / rDen col % 65536) + (r1388 col / rDen col % 65536))) + ((r410 col / rDen col % 65536) + (r900 col / rDen col % 65536) + (r1398 col / rDen col % 65536))) + ((r420 col / rDen col % 65536) + (r910 col / rDen col % 65536) + (r1408 col / rDen col % 65536))) + ((r430 col / rDen col % 65536) + (r920 col / rDen col % 65536) + (r1418 col / rDen col % 65536))) + ((r440 col / rDen col % 65536) + (r930 col / rDen col % 65536) + (r1428 col / rDen col % 65536))) + ((r450 col / rDen col % 65536) + (r940 col / rDen col % 65536) + (r1438 col / rDen col % 65536))) + ((r460 col / rDen col % 65536) + (r950 col / rDen col % 65536) + (r1448 col / rDen col % 65536))) + ((r470 col / rDen col % 65536) + (r960 col / rDen col % 65536) + (r1458 col / rDen col % 65536))) + ((r480 col / rDen col % 65536) + (r970 col / rDen col % 65536) + (r1468 col / rDen col % 65536))) : Nat) + 5823269944798428813125480349696

theorem specialized_correct_8 (col : Nat) : specialized8 col = jrNat 8 col := by
  rfl

def alphaSpecial8 (b : Nat) : Nat :=
  sumNat (fun j => (specialized8 (20*b+j) - if 8 = 20*b+j then (2*10^27) else 0).natAbs) 20

theorem alpha_special_eq_8 (b : Nat) : alphaPart 8 b = alphaSpecial8 b := by
  unfold alphaPart alphaSpecial8
  simp only [specialized_correct_8]

theorem alpha_part_8_0 : alphaPart 8 0 = 3877938755596135847247085 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_1 : alphaPart 8 1 = 4878477438663828597768926 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_2 : alphaPart 8 2 = 5021445388736566405447538 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_3 : alphaPart 8 3 = 4568573040111090358628471 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_4 : alphaPart 8 4 = 7228416626931106076069585 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_5 : alphaPart 8 5 = 4403648065617844953595807 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_6 : alphaPart 8 6 = 6040730997887906075262606 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_7 : alphaPart 8 7 = 5534191943010747666216503 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_8 : alphaPart 8 8 = 4815994114090190777548531 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_9 : alphaPart 8 9 = 5092821618129252677825497 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_10 : alphaPart 8 10 = 6254758990892929145319326 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_11 : alphaPart 8 11 = 5605166545309397503456340 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_12 : alphaPart 8 12 = 4471365918083643450191221 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_13 : alphaPart 8 13 = 6013212201652385142966131 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_14 : alphaPart 8 14 = 6046700856598049803538464 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_15 : alphaPart 8 15 = 5005670878430333638302760 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_16 : alphaPart 8 16 = 4424793023456014064593467 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_17 : alphaPart 8 17 = 5381007826283776901744763 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_18 : alphaPart 8 18 = 5750763737916460778244515 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_19 : alphaPart 8 19 = 4939431498325221191785397 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_20 : alphaPart 8 20 = 4625768364084770353776895 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_21 : alphaPart 8 21 = 4218899414066963136388841 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_22 : alphaPart 8 22 = 5652216827592303081471181 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_23 : alphaPart 8 23 = 4983624139142187410573992 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_24 : alphaPart 8 24 = 5088454669530433174805163 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_25 : alphaPart 8 25 = 4638856083539792337538920 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_26 : alphaPart 8 26 = 5379433080445908983661427 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_27 : alphaPart 8 27 = 4814085184811758942775119 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_28 : alphaPart 8 28 = 6710108081645348645333039 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_29 : alphaPart 8 29 = 4741765705514452949030423 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_30 : alphaPart 8 30 = 4940777821798889276696789 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_31 : alphaPart 8 31 = 4351566122885957950942970 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_32 : alphaPart 8 32 = 5636002999013445342842798 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_33 : alphaPart 8 33 = 3668430345611896903949482 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_34 : alphaPart 8 34 = 5311807394135543980023646 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_35 : alphaPart 8 35 = 6570420437810047578797241 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_36 : alphaPart 8 36 = 5861765368889847930586544 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_37 : alphaPart 8 37 = 4900478588349782103633230 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_38 : alphaPart 8 38 = 6352899350020220123564855 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_39 : alphaPart 8 39 = 5345628091777453291437528 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_40 : alphaPart 8 40 = 4466396968456029235223733 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_41 : alphaPart 8 41 = 5617171048748494219182702 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_42 : alphaPart 8 42 = 6477613430561599614839238 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_43 : alphaPart 8 43 = 4508090315648818602858449 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_44 : alphaPart 8 44 = 6480068528997754335259378 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_45 : alphaPart 8 45 = 5532045123874111094933662 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_46 : alphaPart 8 46 = 4221697772749252643846915 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_47 : alphaPart 8 47 = 4850351753274043971597576 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_48 : alphaPart 8 48 = 5217479929181709000817506 := by
  rw [alpha_special_eq_8]
  decide +kernel
theorem alpha_part_8_49 : alphaPart 8 49 = 5752356118884466449782792 := by
  rw [alpha_special_eq_8]
  decide +kernel

def alphaValues8 (b : Nat) : Nat :=
  (if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then 3877938755596135847247085 else (if b < 2 then 4878477438663828597768926 else 5021445388736566405447538)) else (if b < 4 then 4568573040111090358628471 else (if b < 5 then 7228416626931106076069585 else 4403648065617844953595807))) else (if b < 9 then (if b < 7 then 6040730997887906075262606 else (if b < 8 then 5534191943010747666216503 else 4815994114090190777548531)) else (if b < 10 then 5092821618129252677825497 else (if b < 11 then 6254758990892929145319326 else 5605166545309397503456340)))) else (if b < 18 then (if b < 15 then (if b < 13 then 4471365918083643450191221 else (if b < 14 then 6013212201652385142966131 else 6046700856598049803538464)) else (if b < 16 then 5005670878430333638302760 else (if b < 17 then 4424793023456014064593467 else 5381007826283776901744763))) else (if b < 21 then (if b < 19 then 5750763737916460778244515 else (if b < 20 then 4939431498325221191785397 else 4625768364084770353776895)) else (if b < 23 then (if b < 22 then 4218899414066963136388841 else 5652216827592303081471181) else (if b < 24 then 4983624139142187410573992 else 5088454669530433174805163))))) else (if b < 37 then (if b < 31 then (if b < 28 then (if b < 26 then 4638856083539792337538920 else (if b < 27 then 5379433080445908983661427 else 4814085184811758942775119)) else (if b < 29 then 6710108081645348645333039 else (if b < 30 then 4741765705514452949030423 else 4940777821798889276696789))) else (if b < 34 then (if b < 32 then 4351566122885957950942970 else (if b < 33 then 5636002999013445342842798 else 3668430345611896903949482)) else (if b < 35 then 5311807394135543980023646 else (if b < 36 then 6570420437810047578797241 else 5861765368889847930586544)))) else (if b < 43 then (if b < 40 then (if b < 38 then 4900478588349782103633230 else (if b < 39 then 6352899350020220123564855 else 5345628091777453291437528)) else (if b < 41 then 4466396968456029235223733 else (if b < 42 then 5617171048748494219182702 else 6477613430561599614839238))) else (if b < 46 then (if b < 44 then 4508090315648818602858449 else (if b < 45 then 6480068528997754335259378 else 5532045123874111094933662)) else (if b < 48 then (if b < 47 then 4221697772749252643846915 else 4850351753274043971597576) else (if b < 49 then 5217479929181709000817506 else 5752356118884466449782792))))))

theorem alpha_row_8 : alphaRow 8 ≤ 380000000000000000000000000 := by
  apply alpha_bound_from_values 8 380000000000000000000000000 alphaValues8
  · intro b
    fin_cases b
    · exact alpha_part_8_0
    · exact alpha_part_8_1
    · exact alpha_part_8_2
    · exact alpha_part_8_3
    · exact alpha_part_8_4
    · exact alpha_part_8_5
    · exact alpha_part_8_6
    · exact alpha_part_8_7
    · exact alpha_part_8_8
    · exact alpha_part_8_9
    · exact alpha_part_8_10
    · exact alpha_part_8_11
    · exact alpha_part_8_12
    · exact alpha_part_8_13
    · exact alpha_part_8_14
    · exact alpha_part_8_15
    · exact alpha_part_8_16
    · exact alpha_part_8_17
    · exact alpha_part_8_18
    · exact alpha_part_8_19
    · exact alpha_part_8_20
    · exact alpha_part_8_21
    · exact alpha_part_8_22
    · exact alpha_part_8_23
    · exact alpha_part_8_24
    · exact alpha_part_8_25
    · exact alpha_part_8_26
    · exact alpha_part_8_27
    · exact alpha_part_8_28
    · exact alpha_part_8_29
    · exact alpha_part_8_30
    · exact alpha_part_8_31
    · exact alpha_part_8_32
    · exact alpha_part_8_33
    · exact alpha_part_8_34
    · exact alpha_part_8_35
    · exact alpha_part_8_36
    · exact alpha_part_8_37
    · exact alpha_part_8_38
    · exact alpha_part_8_39
    · exact alpha_part_8_40
    · exact alpha_part_8_41
    · exact alpha_part_8_42
    · exact alpha_part_8_43
    · exact alpha_part_8_44
    · exact alpha_part_8_45
    · exact alpha_part_8_46
    · exact alpha_part_8_47
    · exact alpha_part_8_48
    · exact alpha_part_8_49
  · decide +kernel

end MaxrankRdzAsymptotics.Cert101010
